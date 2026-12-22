// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'ส่งตอนนี้ไม่ได้: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'ไม่ได้ส่งคำตอบของคุณ อาจมีการตอบไปแล้ว หรือเอเจนต์หยุดรอแล้ว';

  @override
  String get succeeded => 'สำเร็จ';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'ลองใหม่ #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'กำลังเริ่ม · $time';
  }

  @override
  String get agentActivityFollowingLive => 'กำลังติดตามกิจกรรมแบบสด';

  @override
  String get agentActivityJumpToLatest => 'ไปยังล่าสุด';

  @override
  String get agentActivityLoadFailed => 'โหลดกิจกรรมของรันนี้ไม่ได้';

  @override
  String get agentActivityNotRecorded => 'รันนี้ไม่ได้บันทึกกิจกรรม';

  @override
  String get agentActivityNotRecordedHint =>
      'รันที่จบก่อนเปิดการบันทึกกิจกรรมจะไม่มีไทม์ไลน์';

  @override
  String get agentActivityRunUnavailable => 'รันนี้ไม่มีแล้ว';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'ซับเอเจนต์ของ $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'เซิร์ฟเวอร์ที่เชื่อมต่อไม่รองรับการบันทึกกิจกรรม';

  @override
  String get agentActivityUnsupportedHint =>
      'รีสตาร์ทแอปเพื่อใช้บิลด์เซิร์ฟเวอร์ล่าสุด';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'อัปเดตเซิร์ฟเวอร์ที่เชื่อมต่ออยู่และรีสตาร์ทโปรเซส cc_server ของเซิร์ฟเวอร์นั้น';

  @override
  String get agentActivityWaiting => 'กำลังรอกิจกรรม…';

  @override
  String get created => 'สร้างแล้ว';

  @override
  String dictationStart(String shortcut) {
    return 'เริ่มป้อนด้วยเสียง ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'หยุดป้อนด้วยเสียง ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'กดค้างเพื่อพูด ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'ปล่อยเพื่อหยุด';

  @override
  String get dictationFinalizing => 'กำลังสรุปผล…';

  @override
  String get dictationListening => 'กำลังฟัง…';

  @override
  String get dictationUnavailable =>
      'การป้อนด้วยเสียงต้องมีโมเดลเสียงบนโฮสต์เซิร์ฟเวอร์ ตั้งค่าได้ที่การตั้งค่าเสียง';

  @override
  String get dictationFailedToStart => 'เริ่มป้อนด้วยเสียงไม่ได้';

  @override
  String get dictationHoldToTalkTitle => 'กดค้างเพื่อพูด';

  @override
  String get dictationHoldToTalkDescription =>
      'กดปุ่มไมค์หรือทางลัดค้างไว้เพื่อป้อนด้วยเสียง แล้วปล่อยเพื่อหยุด หากปิดอยู่ ให้กดครั้งหนึ่งเพื่อเริ่ม และกดอีกครั้งเพื่อหยุด';

  @override
  String get focusConversation => 'โฟกัสการสนทนา';

  @override
  String get ideAgentActivity => 'กิจกรรมของเอเจนต์';

  @override
  String get keybindingPushToTalk => 'กดเพื่อพูด';

  @override
  String get agentPermissions => 'สิทธิ์ของเอเจนต์';

  @override
  String get agentPermissionsSettingsDescription =>
      'กำหนดว่าเอเจนต์ทำอะไรได้เอง ต้องถามก่อน หรือห้ามทำ — ต่อเวิร์กสเปซหรือสเปซ';

  @override
  String get agentPermissionsMatrixDescription =>
      'กำหนดการตัดสินใจสำหรับผลกระทบแต่ละประเภท กฎซ้อนกัน: สเปซทับเวิร์กสเปซ ทับพรีเซ็ตโหมด กฎที่เจาะจงที่สุดมีผล';

  @override
  String get guardrailLoading => 'กำลังโหลดกฎ…';

  @override
  String get guardrailRulesLoadFailed => 'โหลดกฎสิทธิ์ไม่ได้';

  @override
  String get guardrailScopeWorkspace => 'เวิร์กสเปซ';

  @override
  String get guardrailScopeSpace => 'สเปซ';

  @override
  String get guardrailSelectSpace => 'เลือกสเปซ';

  @override
  String get guardrailNoSpaces => 'ยังไม่มีสเปซในเวิร์กสเปซนี้';

  @override
  String get guardrailClassFileDelete => 'ลบไฟล์';

  @override
  String get guardrailClassFileWriteOutsideWorktree => 'เขียนนอก worktree';

  @override
  String get guardrailClassGitCommit => 'สร้างคอมมิต';

  @override
  String get guardrailClassGitPush => 'พุชไปยังรีโมต';

  @override
  String get guardrailClassPrCreate => 'เปิด pull request';

  @override
  String get guardrailClassPrPublish => 'อัปเดตหรือรวม pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'เขียนไปยังตัวติดตามภายนอก';

  @override
  String get guardrailClassNetworkEgress => 'เข้าถึงเครือข่าย';

  @override
  String get guardrailClassSecretAccess => 'อ่านความลับ';

  @override
  String get guardrailClassPackageInstall => 'ติดตั้งแพ็กเกจ';

  @override
  String get guardrailClassProcessSpawn => 'รันโพรเซส';

  @override
  String get guardrailClassWorkspaceMutation => 'เปลี่ยนโครงสร้างเวิร์กสเปซ';

  @override
  String get guardrailClassEnclosureControl => 'ควบคุมเอนโคลเจอร์ (ริก)';

  @override
  String get navRigs => 'ริก';

  @override
  String get rigsUnsupportedServer =>
      'เซิร์ฟเวอร์นี้ไม่สามารถโฮสต์พื้นผิว rig ได้ โปรดตรวจสอบข้อกำหนดของโฮสต์สำหรับเครื่องที่คุณต้องการใช้';

  @override
  String get rigSurfaceComputer => 'คอมพิวเตอร์';

  @override
  String get rigSurfaceBrowser => 'เบราว์เซอร์';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'เครื่องจำลอง iOS';

  @override
  String get rigSurfaceAppWindow => 'หน้าต่างแอป';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return '$engine แบบใช้แล้วทิ้ง แยกจากเครื่องของคุณ เปิดเอ็นจินอื่นเพื่อเทียบหน้าเดียวกันเคียงข้างกัน';
  }

  @override
  String get rigPhaseReady => 'พร้อม';

  @override
  String get rigPhaseStarting => 'กำลังเริ่ม';

  @override
  String get rigPhaseParked => 'จอดไว้';

  @override
  String get rigPhaseClosing => 'กำลังปิด';

  @override
  String get rigPhaseClosed => 'ปิดแล้ว';

  @override
  String get rigPhaseFailed => 'ล้มเหลว';

  @override
  String get rigPhaseUnknown => 'ไม่ทราบ';

  @override
  String get rigNotAccelerated => 'จำลอง';

  @override
  String get rigAudioListen => 'ฟังเครื่อง';

  @override
  String get rigAudioMute => 'ปิดเสียงเครื่อง';

  @override
  String get rigYouHaveControl => 'คุณกำลังควบคุม';

  @override
  String get rigBackendAvailable => 'พร้อมใช้';

  @override
  String get rigBackendUnavailable => 'ไม่พร้อมใช้';

  @override
  String get rigEgressNotEnforced =>
      'แบ็กเอนด์นี้ไม่หุ้มเครือข่าย — จัดการการเชื่อมต่อเอง';

  @override
  String get rigStartMachine => 'เริ่มเครื่อง';

  @override
  String get rigStartHint =>
      'เริ่ม VM แบบใช้แล้วทิ้งที่คุณกับเอเจนต์ใช้ร่วมกันในการสนทนานี้ ปิดแล้วจะถูกทำลาย และไม่มีอะไรในนั้นแตะคอมพิวเตอร์ของคุณ';

  @override
  String get rigStartAndroidHint =>
      'เชื่อมต่อกับโปรแกรมจำลอง Android ที่ทำงานอยู่บนเซิร์ฟเวอร์แล้ว การเข้าถึงเครือข่ายไม่ได้แยกออกจากกัน';

  @override
  String get rigStartIosHint =>
      'สร้าง iOS Simulator ชั่วคราวบนเซิร์ฟเวอร์ macOS โดยจะถูกลบเมื่อปิดสภาพแวดล้อมการทดสอบ และการเข้าถึงเครือข่ายไม่ได้แยกออกจากกัน';

  @override
  String get rigTechnicalDetails => 'รายละเอียดทางเทคนิค';

  @override
  String get rigStopMachine => 'หยุดเครื่อง';

  @override
  String get rigHomeButton => 'หน้าหลัก';

  @override
  String get rigRotateClockwise => 'หมุนตามเข็มนาฬิกา';

  @override
  String get rigRotateCounterclockwise => 'หมุนทวนเข็มนาฬิกา';

  @override
  String get rigTakeScreenshot => 'ถ่ายภาพหน้าจอ';

  @override
  String get rigScreenshotSaved => 'บันทึกภาพหน้าจอแล้ว';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'บันทึกภาพหน้าจอไม่ได้: $error';
  }

  @override
  String get rigSurfaceUnavailable => 'เซิร์ฟเวอร์นี้โฮสต์เครื่องชนิดนี้ไม่ได้';

  @override
  String get rigTabNeedsConversation =>
      'เปิดการสนทนาก่อน — เครื่องสังกัดการสนทนาหนึ่งรายการ เพื่อให้คุณกับเอเจนต์ดูหน้าจอเดียวกัน';

  @override
  String get ideMenuSectionTools => 'เครื่องมือ';

  @override
  String get ideMenuSectionMachines => 'เครื่อง';

  @override
  String get ideMenuSectionReopen => 'เปิดอีกครั้ง';

  @override
  String get ideMenuSearchHint => 'ค้นหา';

  @override
  String get ideMenuNoMatches => 'ไม่พบรายการ';

  @override
  String get rigMenuComputer => 'คอมพิวเตอร์';

  @override
  String get rigMenuBrowser => 'เบราว์เซอร์';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'เครื่องจำลอง iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'ปิด $name หรือไม่?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'เครื่องยังรันอยู่เบื้องหลัง — เปิดใหม่ได้ทุกเมื่อจากแถบข้าง หากต้องการคืนหน่วยความจำตอนนี้ ให้ปิดเครื่องแทน';

  @override
  String get ideCloseKeepBodyShell =>
      'คำสั่งยังรันอยู่เบื้องหลัง — เปิดเชลล์ใหม่ได้ทุกเมื่อจากแถบข้าง หากต้องการหยุดงานตอนนี้ ให้จบเชลล์แทน';

  @override
  String get ideCloseKeepBodyAgent =>
      'เอเจนต์ยังทำงานอยู่เบื้องหลัง — เปิดการสนทนาใหม่ได้ทุกเมื่อจากแถบข้าง หากต้องการจบรันตอนนี้ ให้หยุดเอเจนต์แทน';

  @override
  String get ideCloseKeepRunning => 'ให้รันต่อไป';

  @override
  String get ideCloseShutDownMachine => 'ปิดเครื่อง';

  @override
  String get ideCloseEndShell => 'จบเชลล์';

  @override
  String get ideCloseStopAgent => 'หยุดเอเจนต์';

  @override
  String get rigsSettingsSubtitle =>
      'สิ่งที่เซิร์ฟเวอร์นี้บูตได้ อิมเมจฐานที่ต้องใช้ และเครื่องที่กำลังรันอยู่';

  @override
  String get rigsCapabilitiesTitle => 'เซิร์ฟเวอร์นี้';

  @override
  String get rigInstallIosAutomation => 'ติดตั้งบริดจ์ระบบอัตโนมัติของ iOS';

  @override
  String get rigInstallingIosAutomation =>
      'กำลังติดตั้งบริดจ์ระบบอัตโนมัติของ iOS…';

  @override
  String get rigIosAutomationInstalled =>
      'ติดตั้งบริดจ์ระบบอัตโนมัติของ iOS แล้ว';

  @override
  String get rigsImagesTitle => 'อิมเมจฐาน';

  @override
  String get rigsImagesHint =>
      'ทุกริกบูตจากอิมเมจแบบอ่านอย่างเดียวเหล่านี้ แต่ละเซสชันเขียนลงโอเวอร์เลย์ทิ้งได้ ดังนั้นริกหนึ่งเปลี่ยนจุดเริ่มของริกถัดไปไม่ได้';

  @override
  String get rigsRunningTitle => 'กำลังรันอยู่';

  @override
  String get rigsNoneRunning => 'ไม่มีเครื่องที่กำลังรัน';

  @override
  String get rigsCustomImagesTitle => 'อิมเมจที่กำหนดเอง (เวิร์กสเปซนี้)';

  @override
  String get rigsCustomImagesHint =>
      'ชี้ Terminal (VM) หรือ Browser (VM) ไปยังอิมเมจของคุณ — ขยายค่าเริ่มต้นด้วยเครื่องมือที่โปรเจกต์ต้องการ หรือใช้อิมเมจที่เข้ากันได้จากรีจิสทรี เครื่องใหม่ใช้อิมเมจนี้ เครื่องที่รันอยู่ยังใช้อันเดิม ดูคู่มิกริกเรื่องสิ่งที่อิมเมจต้องมี';

  @override
  String get rigsCustomTerminalImageLabel => 'อิมเมจ Terminal (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'อิมเมจ Browser (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'เช่น ghcr.io/acme/dev-shell:1.2 — เว้นว่างเพื่อใช้ค่าเริ่มต้น';

  @override
  String get rigsCustomImageInvalid =>
      'ใส่การอ้างอิงรีจิสทรี เช่น repo/name:tag ห้ามใช้พาธในเครื่องหรือไฟล์เก็บถาวร';

  @override
  String get rigsCustomImageSaved =>
      'บันทึกแล้ว เครื่องใหม่จะบูตอิมเมจนี้ เครื่องที่รันอยู่ยังใช้อันเดิม';

  @override
  String get rigsEgressTitle => 'เอเกรสของเบราว์เซอร์ (เวิร์กสเปซนี้)';

  @override
  String get rigsEgressHint =>
      'โฮสต์เพิ่มที่เบราว์เซอร์หุ้มเข้าถึงได้ — บรรทัดละหนึ่งรายการ: โฮสต์ตรงๆ (api.example.com) หรือไวลด์การ์ดซับโดเมน (*.example.com) ไซต์ของผลิตภัณฑ์ยังได้รับอนุญาตอยู่เสมอ เครื่องใหม่ได้รายการนี้ เครื่องที่รันอยู่ใช้ค่าตอนบูต';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\" ไม่ใช่รายการโฮสต์ที่ถูกต้อง';
  }

  @override
  String get rigsEgressSaved =>
      'บันทึกแล้ว เครื่องเบราว์เซอร์ใหม่จะอนุญาตโฮสต์เหล่านี้ เครื่องที่รันอยู่ยังใช้อันเดิม';

  @override
  String get rigImageInstalled => 'ติดตั้งแล้ว';

  @override
  String get rigImageNotDownloaded => 'ยังไม่ได้ดาวน์โหลด';

  @override
  String get rigImageNotPublished => 'ยังไม่ได้เผยแพร่';

  @override
  String get rigImageNotPublishedHint =>
      'ยังไม่มีอิมเมจเผยแพร่สำหรับรายการนี้ จึงไม่มีอะไรให้ดาวน์โหลด นำเข้าอิมเมจดิสก์ที่เข้ากันได้เพื่อเปิดใช้';

  @override
  String get rigImageDownload => 'ดาวน์โหลด';

  @override
  String get rigImageDownloading => 'กำลังดาวน์โหลด…';

  @override
  String get rigImageImport => 'นำเข้า';

  @override
  String get rigImageImportMessage =>
      'พาธไปยังอิมเมจดิสก์ qcow2 บนระบบไฟล์ของเซิร์ฟเวอร์ จะถูกคัดลอกเข้าคลังอิมเมจ จึงย้ายไฟล์ต้นทางได้ภายหลัง';

  @override
  String get rigConnectingStream => 'กำลังเชื่อมต่อริก';

  @override
  String get rigStreamNotAllowed => 'คุณไม่มีสิทธิ์เข้าถึงริกนี้';

  @override
  String get rigStreamNotRunning => 'ริกนี้ไม่ได้รันอยู่แล้ว';

  @override
  String get rigStreamNeedsFfmpeg =>
      'มุมมองสดต้องมี ffmpeg บนโฮสต์นี้ ติดตั้ง ffmpeg แล้วเปิดแท็บใหม่';

  @override
  String get rigStreamNeedsScreenCapture =>
      'มุมมองสดต้องใช้การบันทึกหน้าจอ อนุญาตให้ Control Center ในการตั้งค่าระบบ แล้วเปิดแท็บอีกครั้ง';

  @override
  String get rigStreamEnded => 'มุมมองสดสิ้นสุดแล้ว';

  @override
  String get rigStreamFailed => 'เปิดมุมมองสดไม่ได้';

  @override
  String get rigStreamDisconnected => 'ไม่ได้เชื่อมต่อเซิร์ฟเวอร์';

  @override
  String rigDropSendingOne(String name) {
    return 'กำลังคัดลอก \"$name\" เข้าเครื่อง…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'กำลังคัดลอก $count ไฟล์เข้าเครื่อง…';
  }

  @override
  String get rigTerminalDropSending => 'กำลังคัดลอกเข้าเครื่อง…';

  @override
  String get rigTerminalPasteImage => 'บันทึกภาพที่วางลงในเครื่องแล้ว';

  @override
  String get rigPortsTitle => 'พอร์ตที่ส่งต่อ';

  @override
  String get rigPortsTooltip => 'พอร์ตที่เปิดอยู่ภายในเครื่องนี้';

  @override
  String get rigPortsEmpty =>
      'ยังไม่มีอะไรกำลังฟัง เริ่มเซิร์ฟเวอร์ในเทอร์มินัล — เซิร์ฟเวอร์พัฒนาที่พอร์ต 3000 จะปรากฏที่นี่';

  @override
  String get rigPortsAdd => 'เพิ่มพอร์ต';

  @override
  String get rigPortsAddHint => 'พอร์ตของเกสต์ที่จะส่งต่อ (เช่น 3000)';

  @override
  String get rigPortsAutoForward => 'ส่งต่อพอร์ตอัตโนมัติ';

  @override
  String get rigPortsCopyUrl => 'คัดลอก URL ในเครื่อง';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'คัดลอก $url แล้ว';
  }

  @override
  String get rigPortsStopForward => 'หยุดส่งต่อ';

  @override
  String get rigPortsExposeLan => 'แชร์บนเครือข่ายภายใน';

  @override
  String get rigPortsLanPrivate => 'เฉพาะเครื่องนี้';

  @override
  String get rigPortsLanShared => 'บนเครือข่าย';

  @override
  String get rigPortsSetDomain => 'ตั้งโดเมนเบราว์เซอร์ (.test)';

  @override
  String get rigPortsDomainHint =>
      'โดเมนสำหรับ Browser (VM) เช่น myapp.test — เข้าถึงได้ที่นั่น ไม่ใช่บนโฮสต์';

  @override
  String get rigPortsProcessUnknown => 'โพรเซสที่ไม่ทราบ';

  @override
  String get rigPortsInactive => 'ไม่ได้ฟัง';

  @override
  String get rigPortsTooltipHost => 'พอร์ตที่เปิดในเทอร์มินัลนี้';

  @override
  String get rigPortsEmptyHost =>
      'ยังไม่มีอะไรกำลังฟังในเทอร์มินัลนี้ เริ่มเซิร์ฟเวอร์แล้วจะปรากฏที่นี่';

  @override
  String get rigPortsAddHintHost => 'พอร์ตที่จะแมป (เช่น 5173)';

  @override
  String get rigPortsLocalPortHint => 'พอร์ตภายในเครื่อง (ไม่บังคับ)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port ในเบราว์เซอร์ (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable =>
      'เบราว์เซอร์ (VM) ยังไม่เชื่อมต่อ';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port บน Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android ยังไม่เชื่อมต่อ';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยังต้องดาวน์โหลดอิมเมจฐาน $count รายการ',
      one: 'ยังต้องดาวน์โหลดอิมเมจฐาน 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'อนุญาต';

  @override
  String get guardrailDecisionPrompt => 'ถามก่อน';

  @override
  String get guardrailDecisionDeny => 'ปฏิเสธ';

  @override
  String get guardrailSourceThisScope => 'ขอบเขตนี้';

  @override
  String get guardrailSourceDefault => 'ค่าเริ่มต้นในตัว';

  @override
  String get guardrailSourcePreset => 'พรีเซ็ตโหมด';

  @override
  String get guardrailSourceInherited => 'สืบทอด';

  @override
  String get guardrailClearToInherited => 'ล้างเป็นสืบทอด';

  @override
  String get guardrailWhatIf => 'ถ้าหาก?';

  @override
  String get guardrailWhatIfDescription =>
      'ดูว่ากฎปัจจุบันจะตัดสินการกระทำอย่างไร ด้วยตรรกะเดียวกับที่เอเจนต์ใช้';

  @override
  String get guardrailProbeActionLabel => 'การกระทำ';

  @override
  String get guardrailProbeCommandLabel => 'คำสั่ง (ไม่บังคับ)';

  @override
  String get guardrailProbeCommandHint => 'เช่น git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'สเปซ (ไม่บังคับ)';

  @override
  String get guardrailProbeNone => 'ไม่มี';

  @override
  String get guardrailProbeModeLabel => 'โหมด';

  @override
  String get guardrailProbeResult => 'ผลลัพธ์';

  @override
  String get guardrailProbeSource => 'แหล่งที่มา:';

  @override
  String get guardrailAdapterHarness => 'ฮาร์เนสในตัว';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'ค่าใช้จ่าย';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount ที่มอบหมาย';
  }

  @override
  String get obsStatDuration => 'ระยะเวลา';

  @override
  String get obsStatTokens => 'โทเค็น';

  @override
  String get obsStatTools => 'เครื่องมือ';

  @override
  String get openAgentActivity => 'เปิดกิจกรรม';

  @override
  String get navCalendar => 'ปฏิทิน';

  @override
  String get serverConnection => 'การเชื่อมต่อเซิร์ฟเวอร์';

  @override
  String get serverModeLocal => 'รันในแอปนี้';

  @override
  String get serverModeLocalDescription =>
      'Control Center รันเซิร์ฟเวอร์ของตัวเองบนเครื่องนี้ และเก็บข้อมูลในเครื่อง';

  @override
  String get serverRemoteUrl => 'URL ของเซิร์ฟเวอร์';

  @override
  String get serverRemoteDeviceId => 'ID อุปกรณ์';

  @override
  String get serverRemotePairingKey => 'คีย์จับคู่';

  @override
  String get serverRemotePairingKeyHint => 'วางคีย์จับคู่จากเซิร์ฟเวอร์ระยะไกล';

  @override
  String get serverSetupInviteCode => 'รหัสเชิญ';

  @override
  String get serverSetupInviteCodeHint =>
      'วางรหัสเชิญครั้งเดียว (เว้นว่างเพื่อใช้คีย์จับคู่)';

  @override
  String get serverDiscoveryTooltip => 'ค้นหาเซิร์ฟเวอร์ในเครือข่ายของคุณ';

  @override
  String get serverDiscoveryTitle => 'เซิร์ฟเวอร์ในเครือข่ายของคุณ';

  @override
  String get serverDiscoverySearching => 'กำลังค้นหาเซิร์ฟเวอร์…';

  @override
  String get serverDiscoveryEmpty =>
      'ไม่พบเซิร์ฟเวอร์ ตรวจว่าเซิร์ฟเวอร์กำลังรันและอุปกรณ์นี้เข้าถึงได้ แล้วค้นหาอีกครั้ง';

  @override
  String get serverDiscoveryRefresh => 'ค้นหาอีกครั้ง';

  @override
  String get serverListActive => 'ใช้งานอยู่';

  @override
  String get serverListSwitch => 'สลับ';

  @override
  String get serverListAddTitle => 'เพิ่มเซิร์ฟเวอร์';

  @override
  String get serverListRemoveActiveHint =>
      'สลับไปเซิร์ฟเวอร์อื่นก่อนลบรายการนี้';

  @override
  String get serverSwitchFailedTitle => 'สลับเซิร์ฟเวอร์ไม่ได้';

  @override
  String get serverListInsecureBadge => 'ไม่ปลอดภัย';

  @override
  String get connectionPathLocal => 'ในเครื่อง';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'กำลังปิดระบบ';

  @override
  String get shutdownSubtitle => 'กำลังปิดเซิร์ฟเวอร์ในเครื่อง';

  @override
  String get shutdownServiceApprovals => 'การอนุมัติ';

  @override
  String get shutdownServiceBackgroundJobs => 'งานเบื้องหลัง';

  @override
  String get shutdownServiceScheduler => 'ตัวจัดตารางงาน';

  @override
  String get shutdownServiceCalendar => 'ซิงค์ปฏิทิน';

  @override
  String get shutdownServiceWeather => 'สภาพอากาศ';

  @override
  String get shutdownServiceSoundscape => 'ซาวด์สเคป';

  @override
  String get shutdownServiceMeetings => 'การประชุม';

  @override
  String get shutdownServiceVoiceModels => 'โมเดลเสียง';

  @override
  String get shutdownServiceNetworking => 'เครือข่าย';

  @override
  String get shutdownServicePresence => 'สถานะออนไลน์';

  @override
  String get shutdownServiceDataSync => 'ซิงค์ข้อมูล';

  @override
  String get shutdownServiceDeviceRelay => 'รีเลย์อุปกรณ์';

  @override
  String get shutdownServiceMcpConnections => 'การเชื่อมต่อ MCP';

  @override
  String get shutdownServiceCodeEditors => 'ตัวแก้ไขโค้ด';

  @override
  String get serverSharingTitle => 'แชร์เซิร์ฟเวอร์นี้';

  @override
  String get serverSharingDescription =>
      'ให้เซิร์ฟเวอร์นี้เข้าถึงได้จากอุปกรณ์อื่นของคุณ จะไม่เปิดสู่สาธารณะจนกว่าคุณจะเปิดทันเนลด้านล่าง คำเชิญจับคู่ฝังที่อยู่ปัจจุบันของเซิร์ฟเวอร์โดยอัตโนมัติ — สร้างได้ที่การตั้งค่าเวิร์กสเปซ';

  @override
  String get serverSharingUnavailable =>
      'ตัวควบคุมการแชร์ใช้ไม่ได้บนเซิร์ฟเวอร์นี้';

  @override
  String get serverSharingMdnsLabel => 'การค้นหาใน LAN';

  @override
  String get serverSharingMdnsOn =>
      'กำลังประกาศเซิร์ฟเวอร์นี้บนเครือข่ายภายใน (mDNS)';

  @override
  String get serverSharingMdnsOff => 'ไม่ได้ประกาศบนเครือข่ายภายใน (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'ทันเนล';

  @override
  String get serverSharingTunnelHelper =>
      'เปิดทันเนลจะทำให้เซิร์ฟเวอร์นี้เข้าถึงได้จากอินเทอร์เน็ต การเปิดสู่สาธารณะต้องเลือกเอง และปิดเป็นค่าเริ่มต้น';

  @override
  String get serverSharingProviderOff => 'ปิด';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'URL สาธารณะ';

  @override
  String get serverSharingTunnelStarting => 'กำลังเริ่มทันเนล…';

  @override
  String serverSharingTunnelError(String error) {
    return 'ข้อผิดพลาดทันเนล: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'ทันเนลพร้อมแล้ว เข้าถึงได้ที่ชื่อโฮสต์ DNS ที่ตั้งไว้';

  @override
  String get serverSharingRelayLabel => 'รีเลย์';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'รีเลย์เดือนนี้: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'เซสชันรีเลย์ที่ใช้งาน: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'อัปเดตการแชร์ไม่ได้';

  @override
  String get pairNewClient => 'จับคู่ไคลเอนต์ใหม่';

  @override
  String get pairClientNameHint =>
      'ตั้งชื่อไคลเอนต์นี้ (เช่น แล็ปท็อปที่ทำงาน)';

  @override
  String get pairClientTypeWeb => 'เว็บเบราว์เซอร์';

  @override
  String get pairClientTypeDesktop => 'แอปเดสก์ท็อป';

  @override
  String get pairClientTypePhone => 'โทรศัพท์';

  @override
  String get pairAction => 'จับคู่';

  @override
  String get revoke => 'เพิกถอน';

  @override
  String get pairCredentialsIntro =>
      'เชื่อมต่อไคลเอนต์ใหม่ด้วยรายละเอียดเหล่านี้ หรือเปิดลิงก์ในไคลเอนต์นั้น';

  @override
  String get pairLinkLabel => 'ลิงก์';

  @override
  String get pairScanQr => 'สแกน QR โค้ดนี้ด้วยกล้องโทรศัพท์เพื่อจับคู่';

  @override
  String get pairServerUnreachableTitle => 'เข้าถึงไม่ได้';

  @override
  String get pairServerUnreachable =>
      'อุปกรณ์อื่นเข้าถึงเซิร์ฟเวอร์นี้โดยตรงไม่ได้ จึงเชื่อมต่อไคลเอนต์ใหม่ไม่ได้ ตั้ง URL สาธารณะของเซิร์ฟเวอร์เพื่อจับคู่ไคลเอนต์เพิ่ม';

  @override
  String get serverSetupRunLocal => 'รันในแอปนี้';

  @override
  String get serverSetupConnect => 'เชื่อมต่อ';

  @override
  String get serverSetupInvalidUrl =>
      'ใส่ URL เซิร์ฟเวอร์ ws:// หรือ wss:// ที่ถูกต้อง';

  @override
  String get serverSetupCouldNotConnect => 'เชื่อมต่อไม่ได้';

  @override
  String get serverSetupErrorUnreachable =>
      'เข้าถึงเซิร์ฟเวอร์ไม่ได้ ตรวจว่ากำลังรันและอุปกรณ์นี้เข้าถึงได้ (เครือข่ายเดียวกันหรือรีเลย์)';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'ตัวตนของเซิร์ฟเวอร์ไม่ตรงกับที่บันทึกในอุปกรณ์นี้ หากเซิร์ฟเวอร์ถูกติดตั้งใหม่หรือรีเซ็ต ให้ลบเซิร์ฟเวอร์ที่บันทึกแล้วจับคู่ใหม่';

  @override
  String get serverSetupErrorAuthRejected =>
      'เซิร์ฟเวอร์ปฏิเสธอุปกรณ์นี้ ตรวจว่าคีย์จับคู่และ ID อุปกรณ์ตรงกับที่เซิร์ฟเวอร์ออกให้';

  @override
  String get serverSetupErrorInviteRejected =>
      'รหัสเชิญไม่ถูกต้องหรือหมดอายุแล้ว ขอรหัสใหม่';

  @override
  String get serverSetupErrorGeneric =>
      'เกิดข้อผิดพลาดขณะเชื่อมต่อ ขยายรายละเอียดทางเทคนิคด้านล่างเพื่อดูข้อมูลเพิ่ม';

  @override
  String get serverSetupErrorDetails => 'รายละเอียดทางเทคนิค';

  @override
  String get serverActivityTitle => 'กิจกรรมของเซิร์ฟเวอร์';

  @override
  String get serverActivityStarting => 'กำลังเริ่มเซิร์ฟเวอร์ในเครื่อง…';

  @override
  String get serverActivityConnecting => 'กำลังเชื่อมต่อกับเซิร์ฟเวอร์…';

  @override
  String get serverActivityStartFailed => 'ไม่สามารถเริ่มเซิร์ฟเวอร์ได้';

  @override
  String get serverActivityDownloadFailed => 'ดาวน์โหลดไม่สำเร็จ';

  @override
  String get serverActivityStatusUnavailable => 'ไม่สามารถอ่านสถานะของโมเดลได้';

  @override
  String get serverActivityPreparingModel => 'กำลังเตรียมโมเดล…';

  @override
  String get serverActivityPortInUse =>
      'พอร์ตเซิร์ฟเวอร์มีการใช้งานอยู่แล้ว หยุดกระบวนการอื่นหรือเลือกพอร์ตอื่นบนเซิร์ฟเวอร์';

  @override
  String get serverActivityStartFailedHint =>
      'ตรวจสอบรายละเอียดทางเทคนิค แล้วลองอีกครั้งจากหน้าตั้งค่าเซิร์ฟเวอร์';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อีก $count รายการ',
      one: 'อีก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เหตุการณ์',
      one: '1 เหตุการณ์',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'ยุบเหตุการณ์ทั้งวัน';

  @override
  String get calendarExpandAllDay => 'ขยายเหตุการณ์ทั้งวัน';

  @override
  String get calendarViewMonth => 'เดือน';

  @override
  String get calendarViewWeek => 'สัปดาห์';

  @override
  String get calendarViewAgenda => 'วาระ';

  @override
  String get calendarConnectGoogle => 'เชื่อมต่อ Google Calendar';

  @override
  String get calendarConnectDescription =>
      'ซิงค์ Google Calendar เพื่อดูเหตุการณ์ที่นี่ และรับการแจ้งเตือนก่อนการประชุมเริ่ม';

  @override
  String get calendarDisconnect => 'ยกเลิกการเชื่อมต่อ';

  @override
  String get calendarReconnect => 'เชื่อมต่ออีกครั้ง';

  @override
  String get calendarEmptyNoEvents => 'ไม่มีเหตุการณ์ในช่วงนี้';

  @override
  String get calendarJoinMeet => 'เข้าร่วมการประชุม';

  @override
  String get calendarJoinAndRecord => 'เข้าร่วมและบันทึก';

  @override
  String get calendarRecordFailed => 'เริ่มการบันทึกไม่ได้';

  @override
  String get calendarFromCalendar => 'จากปฏิทิน';

  @override
  String get calendarLinkedMeeting => 'การประชุมที่ลิงก์แล้ว';

  @override
  String get calendarToday => 'วันนี้';

  @override
  String get calendarAllDay => 'ทั้งวัน';

  @override
  String calendarWeekNumber(int number) {
    return 'สัปดาห์ $number';
  }

  @override
  String get calendarPreviousPeriod => 'ก่อนหน้า';

  @override
  String get calendarNextPeriod => 'ถัดไป';

  @override
  String calendarLastSynced(String time) {
    return 'ซิงค์แล้ว $time';
  }

  @override
  String get calendarNeverSynced => 'ยังไม่ได้ซิงค์';

  @override
  String get calendarSyncing => 'กำลังซิงค์…';

  @override
  String get calendarViewDay => 'วัน';

  @override
  String get calendarShow => 'แสดง';

  @override
  String get calendarHide => 'ซ่อน';

  @override
  String get calendarRsvpGoing => 'ไปหรือไม่?';

  @override
  String get calendarRsvpYes => 'ไป';

  @override
  String get calendarRsvpNo => 'ไม่ไป';

  @override
  String get calendarRsvpMaybe => 'อาจไป';

  @override
  String get calendarRsvpFailed => 'อัปเดตคำตอบไม่ได้';

  @override
  String get calendarNewEvent => 'เหตุการณ์ใหม่';

  @override
  String get calendarComposerTitleHint => 'เพิ่มชื่อ';

  @override
  String get calendarComposerStarts => 'เริ่ม';

  @override
  String get calendarComposerEnds => 'สิ้นสุด';

  @override
  String get calendarComposerDate => 'วันที่';

  @override
  String get calendarComposerEndDate => 'วันสุดท้าย';

  @override
  String get calendarComposerGuestsHint => 'เพิ่มผู้เข้าร่วมด้วยอีเมล';

  @override
  String get calendarComposerMeet => 'เพิ่มลิงก์ Google Meet';

  @override
  String get calendarComposerLocationHint => 'เพิ่มสถานที่';

  @override
  String get calendarComposerDescriptionHint => 'เพิ่มคำอธิบาย';

  @override
  String get calendarComposerCalendar => 'ปฏิทิน';

  @override
  String get calendarComposerTitleRequired => 'เพิ่มชื่อเพื่อบันทึกเหตุการณ์';

  @override
  String get calendarComposerInvalidGuests =>
      'อีเมลของผู้เข้าร่วมคนหนึ่งไม่ถูกต้อง';

  @override
  String get calendarComposerEndBeforeStart =>
      'เหตุการณ์ต้องสิ้นสุดหลังจากเริ่มต้น';

  @override
  String get calendarComposerSaveFailed => 'สร้างเหตุการณ์ไม่ได้ ลองอีกครั้ง';

  @override
  String get calendarComposerGuestsNotified =>
      'ผู้เข้าร่วมจะได้รับคำเชิญทางอีเมลจาก Google';

  @override
  String get calendarDeleteEvent => 'ลบเหตุการณ์';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'ลบ “$title” ใช่ไหม';
  }

  @override
  String get calendarDeleteConfirmBody =>
      'เหตุการณ์นี้จะถูกนำออกจาก Google Calendar';

  @override
  String get calendarDeleteConfirmGuests =>
      'เหตุการณ์นี้จะถูกนำออกจาก Google Calendar และแจ้งผู้เข้าร่วมทุกคนว่าถูกยกเลิก';

  @override
  String get calendarDeleteConfirmInvite =>
      'เหตุการณ์นี้จะถูกนำออกจากปฏิทินของคุณเท่านั้น ผู้จัดและผู้เข้าร่วมคนอื่นยังคงมีเหตุการณ์นี้อยู่';

  @override
  String get calendarDeleteConfirmRecurring =>
      'จะลบเฉพาะครั้งนี้ ส่วนที่เหลือของชุดยังคงอยู่';

  @override
  String get calendarDeleteFailed => 'ลบเหตุการณ์ไม่ได้ ลองอีกครั้ง';

  @override
  String get calendarMoveFailed =>
      'ย้ายเหตุการณ์ไม่ได้ เหตุการณ์กลับไปที่เดิมแล้ว';

  @override
  String get activityCreatedCalendarEvent => 'สร้างเหตุการณ์ในปฏิทินแล้ว';

  @override
  String get activityMovedCalendarEvent => 'ย้ายเหตุการณ์ในปฏิทินแล้ว';

  @override
  String get activityDeletedCalendarEvent => 'ลบเหตุการณ์ในปฏิทินแล้ว';

  @override
  String get calendarAddAccount => 'เพิ่มบัญชีปฏิทิน';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'เชื่อมบัญชี Google เพื่อซิงค์เหตุการณ์เข้าพื้นที่นี้ ปฏิทินเหล่านี้เป็นของคุณที่นี่';

  @override
  String get calendarSyncNow => 'ซิงค์ตอนนี้';

  @override
  String get calendarNoWorkspace => 'เลือกเวิร์กสเปซเพื่อดูปฏิทิน';

  @override
  String get notificationMeetingStartsSoon => 'การประชุมกำลังจะเริ่ม';

  @override
  String get notifyMeetingStartsSoon => 'เมื่อการประชุมในปฏิทินใกล้เริ่ม';

  @override
  String get notificationCalendarAuthExpiredTitle => 'ปฏิทินถูกตัดการเชื่อมต่อ';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'เชื่อมต่อ $email อีกครั้งเพื่อซิงค์ต่อ';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'เชื่อมต่อปฏิทินอีกครั้งเพื่อซิงค์ต่อ';

  @override
  String get notifyCalendarAuthExpired => 'เมื่อบัญชีปฏิทินต้องเชื่อมต่อใหม่';

  @override
  String get notificationRigStatusChanged => 'อัปเดตเอนโคลเจอร์';

  @override
  String get notifyRigStatusChanged =>
      'เมื่อเอนโคลเจอร์ถูกเข้าควบคุม ถูกยึดคืน หรือล้มเหลว';

  @override
  String get notificationRigTakenOver => 'เอนโคลเจอร์ถูกเข้าควบคุม';

  @override
  String get notificationRigTakenOverBody =>
      'มีคนกำลังขับเครื่องอยู่ เอเจนต์ดูได้แต่ทำอะไรไม่ได้';

  @override
  String get notificationRigReleased => 'ปล่อยการควบคุมเอนโคลเจอร์แล้ว';

  @override
  String get notificationRigReleasedBody => 'เอเจนต์ได้เครื่องคืนแล้ว';

  @override
  String get notificationRigReclaimed => 'ยึดคืนเอนโคลเจอร์แล้ว';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'เครื่องว่างนาน จึงปิดเพื่อคืนหน่วยความจำ';

  @override
  String get notificationRigReclaimedBodyTtl => 'ถึงขีดจำกัดเวลาแล้วจึงถูกปิด';

  @override
  String get notificationRigFailed => 'เอนโคลเจอร์ล้มเหลว';

  @override
  String get notificationRigFailedBody =>
      'ไฮเปอร์ไวเซอร์ด้านล่างตายแล้ว เปิดเครื่องอีกครั้งเพื่อทำงานต่อ';

  @override
  String get calendarAlertLeadTime => 'เวลาก่อนแจ้งเตือน';

  @override
  String get calendarAlertLeadTimeSubtitle => 'แจ้งเตือนก่อนการประชุมนานเท่าใด';

  @override
  String calendarConnectedAs(String email) {
    return 'เชื่อมต่อเป็น $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return 'ผู้เข้าร่วม $count คน';
  }

  @override
  String get calendarEventLabel => 'เหตุการณ์';

  @override
  String get calendarRecurring => 'เหตุการณ์ที่เกิดซ้ำ';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'ผู้จัด';

  @override
  String get calendarYou => 'คุณ';

  @override
  String get calendarShowFewer => 'แสดงน้อยลง';

  @override
  String get calendarRsvpAwaiting => 'รอตอบ';

  @override
  String calendarParticipantsCount(int count) {
    return 'ผู้เข้าร่วม $count คน';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'ดูผู้เข้าร่วมทั้งหมด $count คน';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return 'ไป $count';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return 'ไม่ไป $count';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return 'อาจไป $count';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return 'รอตอบ $count';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count นาที';
  }

  @override
  String get openInEditorPrompt => 'เปิดในตัวแก้ไขใด?';

  @override
  String openInIde(String editor) {
    return 'เปิดใน $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'เปิด $editor ไม่ได้: $error';
  }

  @override
  String get profileSearchHint => 'ค้นหา pull request…';

  @override
  String get stopAgentRun => 'หยุดรัน';

  @override
  String get stopAgentRunConfirm => 'หยุดรันนี้หรือไม่? งานที่ค้างอยู่จะหายไป';

  @override
  String get inProgress => 'กำลังดำเนินการ';

  @override
  String get drafts => 'ฉบับร่าง';

  @override
  String get sortOldest => 'เก่าสุด';

  @override
  String get sortLargest => 'ใหญ่สุด';

  @override
  String get prFilterTooltip => 'ตัวกรอง';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ตัวกรองที่ใช้งาน',
      one: '1 ตัวกรองที่ใช้งาน',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'เพิ่มตัวกรอง…';

  @override
  String get prFilterFieldHint => 'กรอง…';

  @override
  String get prFilterCategoryStatus => 'สถานะ';

  @override
  String get prFilterCategoryAuthor => 'ผู้เขียน';

  @override
  String get prFilterCategoryReviewer => 'ผู้รีวิว';

  @override
  String get prFilterCategoryContent => 'เนื้อหา';

  @override
  String get prFilterCategoryRepoOwner => 'เจ้าของรีโพสิทอรี';

  @override
  String get prFilterCategoryRepoName => 'ชื่อรีโพสิทอรี';

  @override
  String get prFilterCategoryOpenedDate => 'วันที่เปิด';

  @override
  String get prFilterCategoryUpdatedDate => 'วันที่อัปเดต';

  @override
  String get prFilterQuickToReview => 'รีวิวได้เร็ว';

  @override
  String get prFilterClearAll => 'ล้างตัวกรอง';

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
      other: '$count ตัวเลือกที่ไม่ตรงกับ pull request ใด',
      one: '1 ตัวเลือกที่ไม่ตรงกับ pull request ใด',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'ชื่อหรือเนื้อหาประกอบด้วย…';

  @override
  String get prFilterNoOptions => 'ไม่มีตัวเลือกที่ตรง';

  @override
  String get prFilterChipIs => 'คือ';

  @override
  String get prFilterChipIsAnyOf => 'เป็นหนึ่งใน';

  @override
  String get prFilterChipContains => 'ประกอบด้วย';

  @override
  String get prFilterChipSince => 'ตั้งแต่';

  @override
  String get prFilterAddFilterButton => 'เพิ่มตัวกรอง';

  @override
  String prFilterClearCategory(String category) {
    return 'ล้างตัวกรอง $category';
  }

  @override
  String get prFilterCurrentUser => 'ผู้ใช้ปัจจุบัน';

  @override
  String get prStatusDraft => 'ฉบับร่าง';

  @override
  String get prStatusOpen => 'เปิด';

  @override
  String get prStatusInReview => 'กำลังรีวิว';

  @override
  String get prStatusChangesRequested => 'ขอให้แก้ไข';

  @override
  String get prStatusApproved => 'อนุมัติแล้ว';

  @override
  String get prStatusMerged => 'รวมแล้ว';

  @override
  String get prStatusClosed => 'ปิดแล้ว';

  @override
  String get prDateWindowDay => '1 วันที่แล้ว';

  @override
  String get prDateWindowThreeDays => '3 วันที่แล้ว';

  @override
  String get prDateWindowWeek => '1 สัปดาห์ที่แล้ว';

  @override
  String get prDateWindowMonth => '1 เดือนที่แล้ว';

  @override
  String get prDateWindowThreeMonths => '3 เดือนที่แล้ว';

  @override
  String get prDateWindowSixMonths => '6 เดือนที่แล้ว';

  @override
  String get prDateWindowYear => '1 ปีที่แล้ว';

  @override
  String get prDisplayOptions => 'ตัวเลือกการแสดง';

  @override
  String get prDisplayGrouping => 'การจัดกลุ่ม';

  @override
  String get prDisplayOrdering => 'การเรียงลำดับ';

  @override
  String get prDisplayShowDrafts => 'แสดงฉบับร่าง';

  @override
  String get prDisplayMergedWindow => 'ช่วงที่รวมแล้ว';

  @override
  String get prDisplayMergedWindowDay => 'วันที่ผ่านมา';

  @override
  String get prDisplayMergedWindowWeek => 'สัปดาห์ที่ผ่านมา';

  @override
  String get prDisplayMergedWindowMonth => 'เดือนที่ผ่านมา';

  @override
  String get prDisplayProperties => 'คุณสมบัติที่แสดง';

  @override
  String get prGroupingRepository => 'รีโพสิทอรี';

  @override
  String get prGroupingAuthor => 'ผู้เขียน';

  @override
  String get prGroupingStatus => 'สถานะ';

  @override
  String get prGroupingNone => 'ไม่จัดกลุ่ม';

  @override
  String get prPropertyRepository => 'รีโพสิทอรี';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'สาขา';

  @override
  String get prPropertyUpdated => 'อัปเดตแล้ว';

  @override
  String get prPropertyAuthor => 'ผู้เขียน';

  @override
  String get prPropertyChecks => 'การตรวจ';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'ความคิดเห็น';

  @override
  String get keybindingOpenFilterMenu => 'เปิดเมนูตัวกรอง';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกแล้ว $count รายการ',
      one: 'เลือกแล้ว 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'สรุป';

  @override
  String get kbMove => 'ย้าย';

  @override
  String get kbSearch => 'ค้นหา';

  @override
  String get kbViewed => 'ดูแล้ว';

  @override
  String get kbCollapse => 'ยุบ';

  @override
  String get appearance => 'ลักษณะ';

  @override
  String get appearanceSettingsDescription => 'ธีม ภาษา และตัวอักษร';

  @override
  String get notificationsSettingsDescription =>
      'เลือกเหตุการณ์ของเอเจนต์และเวิร์กสเปซที่จะแจ้งเตือนคุณ';

  @override
  String get advanced => 'ขั้นสูง';

  @override
  String get accounts => 'บัญชี';

  @override
  String get mcpServers => 'เซิร์ฟเวอร์ MCP';

  @override
  String get remoteControlAndDevices => 'รีโมตคอนโทรลและอุปกรณ์';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'จับคู่โทรศัพท์และกำหนดค่าเซิร์ฟเวอร์รีโมตคอนโทรล';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'โมเดลการพูดและการแยกผู้พูดที่เซิร์ฟเวอร์นี้โฮสต์';

  @override
  String get needsSetupLabel => 'ต้องตั้งค่า';

  @override
  String get collapseSidebar => 'ยุบแถบข้าง';

  @override
  String get expandSidebar => 'ขยายแถบข้าง';

  @override
  String get filterSpacesHint => 'กรองสเปซ';

  @override
  String noSpacesMatch(String query) {
    return 'ไม่มีสเปซที่ตรงกับ \"$query\"';
  }

  @override
  String get privacy => 'ความเป็นส่วนตัว';

  @override
  String get sendDiffContentTitle => 'ส่งเนื้อหา diff ไปยังอะแดปเตอร์ AI';

  @override
  String get diffSharingOnSubtitle =>
      'บรรทัด diff ดิบถูกรวมในพรอมต์ของเอเจนต์เพื่อรีวิวลึกขึ้น';

  @override
  String get diffSharingOffSubtitle =>
      'เอเจนต์ใช้เฉพาะเมตาดาต้าที่มีโครงสร้าง (พาธไฟล์ หมายเลขบรรทัด คำอธิบาย PR) ไม่มีโค้ดดิบออกจากแอป';

  @override
  String get errorReportingTitle => 'แชร์รายงานข้อขัดข้อง';

  @override
  String get errorReportingOnSubtitle =>
      'ส่งการวินิจฉัยข้อขัดข้อง ข้อผิดพลาด และประสิทธิภาพเพื่อช่วยแก้บั๊ก';

  @override
  String get errorReportingOffSubtitle =>
      'ปิดการวินิจฉัยแล้ว จะไม่ส่งรายงานข้อขัดข้องหรือข้อผิดพลาด';

  @override
  String get onboardingDiagnosticsTitle => 'ช่วยปรับปรุง Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'ส่งการวินิจฉัยข้อขัดข้อง ข้อผิดพลาด และประสิทธิภาพ เพื่อแก้ปัญหาได้เร็วขึ้น เปลี่ยนได้ทุกเมื่อที่ การตั้งค่า → ความเป็นส่วนตัว';

  @override
  String get usageAnalyticsTitle => 'แชร์ข้อมูลวิเคราะห์การใช้งาน';

  @override
  String get usageAnalyticsOnSubtitle =>
      'ไคลเอนต์ทั้งหมดของเซิร์ฟเวอร์นี้ส่งเหตุการณ์การใช้งานแบบใช้นามแฝง (หน้าจอ การกระทำ จำนวนครั้ง) ไม่ส่งชื่อ เนื้อหาข้อความ พาธไฟล์ หรืออีเมลเลย';

  @override
  String get usageAnalyticsOffSubtitle =>
      'ปิดการวิเคราะห์การใช้งานอยู่ ไม่มีไคลเอนต์ใดของเซิร์ฟเวอร์นี้ส่งเหตุการณ์การใช้งาน';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'ไคลเอนต์ของเซิร์ฟเวอร์นี้ส่งเหตุการณ์การใช้งานแบบใช้นามแฝง เฉพาะผู้ดูแลเซิร์ฟเวอร์เท่านั้นที่เปลี่ยนได้';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'ปิดการวิเคราะห์การใช้งานบนเซิร์ฟเวอร์นี้อยู่ เฉพาะผู้ดูแลเซิร์ฟเวอร์เท่านั้นที่เปลี่ยนได้';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'ส่งเหตุการณ์การใช้งานแบบใช้นามแฝงจากไคลเอนต์ทั้งหมดของเซิร์ฟเวอร์นี้ เพื่อให้เรารู้ว่าฟีเจอร์ใดมีประโยชน์ ไม่ส่งชื่อ เนื้อหาข้อความ พาธไฟล์ หรืออีเมลเลย เปลี่ยนได้ทุกเมื่อที่ การตั้งค่า → ความเป็นส่วนตัว';

  @override
  String get blocked => 'ถูกบล็อก';

  @override
  String get idle => 'ว่าง';

  @override
  String get noRunsYet => 'ยังไม่มีรัน';

  @override
  String get copyPath => 'คัดลอกพาธ';

  @override
  String get copyRelativePath => 'คัดลอกพาธสัมพัทธ์';

  @override
  String get nameRequired => 'ต้องระบุชื่อ';

  @override
  String get import => 'นำเข้า';

  @override
  String watchVideoOn(String provider) {
    return 'ดูวิดีโอบน $provider';
  }

  @override
  String get branchTemplate => 'เทมเพลตชื่อสาขา';

  @override
  String get branchTemplateDescription =>
      'รูปแบบชื่อสาขาที่สร้างเมื่อเริ่มตั๋วงานใน worktree ที่แยก';

  @override
  String branchTemplatePreview(String example) {
    return 'ตัวอย่าง: $example';
  }

  @override
  String get deletePipelineRun => 'ลบรันไปป์ไลน์';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'ลบรันนี้ของ \"$pipeline\" หรือไม่? เลิกทำไม่ได้';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'เกิดข้อผิดพลาดขณะลบรันไปป์ไลน์: $error';
  }

  @override
  String get deleteTicket => 'ลบตั๋วงาน';

  @override
  String get ticketStartNeedsSpace => 'ไม่มีสเปซให้ทำงาน';

  @override
  String get ticketStartWithAi => 'เริ่มด้วย AI';

  @override
  String get ticketOpenConversation => 'เปิดการสนทนา';

  @override
  String get ticketStartNoModelTitle => 'ไม่มีโมเดลเริ่มต้น';

  @override
  String get ticketStartNoModelBody =>
      'การเริ่มตั๋วงานด้วย AI ใช้โมเดลเริ่มต้นของเวิร์กสเปซ แต่ยังไม่ได้ตั้งค่าไว้ เลือกโมเดลในการตั้งค่า แล้วเริ่มใหม่อีกครั้ง';

  @override
  String get ticketStartOpenModels => 'เปิดการตั้งค่าโมเดล';

  @override
  String deleteTicketConfirm(String title) {
    return 'ลบ \"$title\" หรือไม่? เลิกทำไม่ได้';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'เกิดข้อผิดพลาดขณะลบตั๋วงาน: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'ลบ \"$name\" หรือไม่? รีโพสิทอรีที่ลิงก์บนดิสก์จะไม่ถูกแตะต้อง';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'เกิดข้อผิดพลาดขณะลบเวิร์กสเปซ: $error';
  }

  @override
  String get indexCode => 'จัดทำดัชนีโค้ด';

  @override
  String get indexNoGrammars => 'ยังไม่ได้ติดตั้งไวยากรณ์โค้ด';

  @override
  String get indexFailed => 'จัดทำดัชนีไม่สำเร็จ';

  @override
  String indexedSymbolsCount(int count) {
    return 'จัดทำดัชนีสัญลักษณ์แล้ว $count รายการ';
  }

  @override
  String get nodeConfigReducer => 'ตัวลดทอน';

  @override
  String get nodeConfigReducerHelp =>
      'วิธีรวมเมื่อคีย์เอาต์พุตนี้มีค่าอยู่แล้ว';

  @override
  String get nodeConfigTimeoutMs => 'หมดเวลา (ms)';

  @override
  String get nodeConfigRetryAttempts => 'ครั้งที่ลองใหม่';

  @override
  String get nodeConfigContinueOnFail => 'ทำต่อหากขั้นตอนนี้ล้มเหลว';

  @override
  String get nodeConfigOutputSchema => 'สคีมาเอาต์พุต (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema ที่เอาต์พุตของขั้นตอนต้องผ่าน';

  @override
  String get nodeConfigBackupRetentionDays => 'ลบข้อมูลสำรองที่เก่ากว่า (วัน)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'ลบเฉพาะข้อมูลสำรองของเวิร์กสเปซนี้ โปรดระบุจำนวนวันเป็นบวก';

  @override
  String get diffLineDisplay => 'บรรทัดยาวใน diff';

  @override
  String get diffLineDisplayDescription => 'ตัดบรรทัดยาวหรือเลื่อนในแนวนอน';

  @override
  String get diffLineWrap => 'ตัดบรรทัด';

  @override
  String get diffLineScroll => 'เลื่อนในแนวนอน';

  @override
  String get actions => 'การกระทำ';

  @override
  String get activate => 'เปิดใช้';

  @override
  String get activity => 'กิจกรรม';

  @override
  String get activitySearchHint => 'ค้นหากิจกรรม';

  @override
  String get activityNoMatches => 'ไม่มีกิจกรรมที่ตรงกับตัวกรอง';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end จาก $total';
  }

  @override
  String get activityPreviousPage => 'หน้าก่อนหน้า';

  @override
  String get activityNextPage => 'หน้าถัดไป';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'ประเทศ $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'บันทึกโลโก้เวิร์กสเปซแล้ว';

  @override
  String activityVerbCreated(String target) {
    return 'สร้าง $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'อัปเดต $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'ลบ $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'เพิ่ม $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'ลบ $target ออก';
  }

  @override
  String activityVerbInvited(String target) {
    return 'เชิญ $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'เปลี่ยน $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'เริ่ม $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'หยุด $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'เขียน $target';
  }

  @override
  String get activityTargetAgent => 'เอเจนต์';

  @override
  String get activityTargetTicket => 'ตั๋วงาน';

  @override
  String get activityTargetWorkspace => 'เวิร์กสเปซ';

  @override
  String get activityTargetRepository => 'รีโพสิทอรี';

  @override
  String get activityTargetMember => 'สมาชิก';

  @override
  String get activityTargetInvite => 'คำเชิญ';

  @override
  String get activityTargetSpace => 'สเปซ';

  @override
  String get activityTargetMessage => 'ข้อความ';

  @override
  String get activityTargetCache => 'แคช';

  @override
  String get activityTargetFile => 'ไฟล์';

  @override
  String get activityTargetPipeline => 'ไปป์ไลน์';

  @override
  String get activityTargetProvider => 'ผู้ให้บริการ';

  @override
  String get activityTargetModel => 'โมเดล';

  @override
  String get activityTargetSkill => 'สกิล';

  @override
  String get activityTargetTodo => 'สิ่งที่ต้องทำ';

  @override
  String get activityTargetMeeting => 'การประชุม';

  @override
  String get activityTargetProject => 'โปรเจกต์';

  @override
  String get activityTargetTeam => 'ทีม';

  @override
  String get activityTargetDevice => 'อุปกรณ์';

  @override
  String get activityTargetPreference => 'ค่ากำหนด';

  @override
  String get activityTargetBudget => 'งบประมาณ';

  @override
  String activityVerbApproved(String target) {
    return 'อนุมัติ $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'เก็บถาวร $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'มอบหมาย $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'สำรอง $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'ยกเลิก $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'ล้าง $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'ปิด $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'คอมมิต $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'ย่อ $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'ทำ $target เสร็จ';
  }

  @override
  String activityVerbConnected(String target) {
    return 'เชื่อมต่อ $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'ทำ $target ต่อ';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'ตัดการเชื่อมต่อ $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'จัดส่ง $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'ระบาย $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'ลงทะเบียน $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'ประมาณ $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'นำเข้า $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'ติดตั้ง $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'ฆ่า $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'ทำเครื่องหมาย $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'รวม $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'เปิด $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'หยุดชั่วคราว $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'โพล $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'เตรียม $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'ประมวลผล $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'เผยแพร่ $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'ปรับ $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'รีเฟรช $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'ลงทะเบียน $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'เปลี่ยนชื่อ $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'จัดลำดับ $target ใหม่';
  }

  @override
  String activityVerbResponded(String target) {
    return 'ตอบ $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'กู้คืน $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'ทำ $target ต่อ';
  }

  @override
  String activityVerbRetried(String target) {
    return 'ลอง $target ใหม่';
  }

  @override
  String activityVerbReverted(String target) {
    return 'ย้อน $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'รีวิว $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'รัน $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'เลือก $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'ส่ง $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'สเตจ $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'ชี้นำ $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'ส่ง $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'ซิงค์ $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'สลับ $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'ถอนการติดตั้ง $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'เลิกสเตจ $target';
  }

  @override
  String get activityTargetActionPolicy => 'นโยบายการกระทำ';

  @override
  String get activityTargetGoalRun => 'รันเป้าหมาย';

  @override
  String get activityTargetRunLog => 'บันทึกรัน';

  @override
  String get activityTargetWorkingMemory => 'หน่วยความจำทำงาน';

  @override
  String get activityTargetRoutingPolicy => 'นโยบายการกำหนดเส้นทาง';

  @override
  String get activityTargetAutonomy => 'ความเป็นอิสระ';

  @override
  String get activityTargetCalendar => 'ปฏิทิน';

  @override
  String get activityTargetChecker => 'ตัวตรวจ';

  @override
  String get activityTargetEditor => 'ตัวแก้ไข';

  @override
  String get activityTargetConfirmation => 'การยืนยัน';

  @override
  String get activityTargetTunnel => 'ทันเนล';

  @override
  String get activityTargetConversation => 'การสนทนา';

  @override
  String get activityTargetCredentials => 'ข้อมูลรับรอง';

  @override
  String get activityTargetDictation => 'การป้อนด้วยเสียง';

  @override
  String get activityTargetAgentRun => 'รันของเอเจนต์';

  @override
  String get activityTargetEvalSuite => 'ชุด eval';

  @override
  String get activityTargetWorker => 'เวิร์กเกอร์';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'เซิร์ฟเวอร์ MCP';

  @override
  String get activityTargetMemoryAccessGrant => 'สิทธิ์เข้าถึงหน่วยความจำ';

  @override
  String get activityTargetMemoryDomain => 'โดเมนหน่วยความจำ';

  @override
  String get activityTargetMemoryFact => 'ข้อเท็จจริงในหน่วยความจำ';

  @override
  String get activityTargetMemoryPolicy => 'นโยบายหน่วยความจำ';

  @override
  String get activityTargetFeed => 'ฟีด';

  @override
  String get activityTargetNote => 'บันทึก';

  @override
  String get activityTargetPipelineRun => 'รันไปป์ไลน์';

  @override
  String get activityTargetPipelineTrigger => 'ทริกเกอร์ไปป์ไลน์';

  @override
  String get activityTargetPlan => 'แผน';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'รีวิว';

  @override
  String get activityTargetProcess => 'โพรเซส';

  @override
  String get activityTargetProviderPolicy => 'นโยบายผู้ให้บริการ';

  @override
  String get activityTargetReaction => 'ปฏิกิริยา';

  @override
  String get activityTargetReviewSpace => 'สเปซรีวิว';

  @override
  String get activityTargetReviewStudio => 'สตูดิโอรีวิว';

  @override
  String get activityTargetServerData => 'ข้อมูลเซิร์ฟเวอร์';

  @override
  String get activityTargetSoundscape => 'ซาวด์สเคป';

  @override
  String get activityTargetSession => 'เซสชัน';

  @override
  String get activityTargetTerminal => 'เทอร์มินัล';

  @override
  String get activityTargetTicketLink => 'ลิงก์ตั๋วงาน';

  @override
  String get activityTargetTicketSync => 'ซิงค์ตั๋วงาน';

  @override
  String get activityTargetProfile => 'โปรไฟล์';

  @override
  String get activityTargetVoiceProfile => 'โปรไฟล์เสียง';

  @override
  String get activityTargetWeather => 'พยากรณ์อากาศ';

  @override
  String get activityTargetWorkProduct => 'ผลงาน';

  @override
  String get activityChangedMemberRole => 'เปลี่ยนบทบาทของสมาชิก';

  @override
  String get activityChangedMemberRepoAccess =>
      'เปลี่ยนสิทธิ์รีโพสิทอรีของสมาชิก';

  @override
  String get activityRefreshedWeather => 'รีเฟรชพยากรณ์อากาศ';

  @override
  String get activitySetWeatherLocation => 'ตั้งตำแหน่งสภาพอากาศ';

  @override
  String get activityClearedWeatherLocation => 'ล้างตำแหน่งสภาพอากาศ';

  @override
  String get activityMarkedAllArticlesRead =>
      'ทำเครื่องหมายบทความทั้งหมดว่าอ่านแล้ว';

  @override
  String get activityMarkedArticleRead => 'ทำเครื่องหมายบทความว่าอ่านแล้ว';

  @override
  String get activityUpdatedSavedArticle => 'อัปเดตบทความที่บันทึกไว้';

  @override
  String get activityTookOverSession => 'เข้าควบคุมเซสชัน';

  @override
  String get activityHandedBackSession => 'คืนเซสชัน';

  @override
  String get activityCommittedAndPushed => 'คอมมิตและพุชแล้ว';

  @override
  String get activityBackedUpServer => 'สำรองข้อมูลเซิร์ฟเวอร์';

  @override
  String get activityRespondedToInvitation => 'ตอบคำเชิญเหตุการณ์';

  @override
  String get activityDisconnectedCalendar => 'ตัดการเชื่อมต่อปฏิทิน';

  @override
  String get activityMarkedFileViewed => 'ทำเครื่องหมายไฟล์ว่าดูแล้ว';

  @override
  String get activityRespondedToApproval => 'ตอบคำขออนุมัติ';

  @override
  String get activityChangedTunnel => 'เปลี่ยนการตั้งค่าทันเนล';

  @override
  String get activitySentMessageToAgent => 'ส่งข้อความถึงเอเจนต์';

  @override
  String get activityOpenedReviewSpace => 'เปิดสเปซรีวิว';

  @override
  String get activityOpenedStandingConversation => 'เปิดการสนทนาประจำ';

  @override
  String get activityStartedRecording => 'เริ่มการบันทึก';

  @override
  String get activityStoppedRecording => 'หยุดการบันทึก';

  @override
  String get activityToggledMcpServer => 'สลับเซิร์ฟเวอร์ MCP';

  @override
  String get activitySavedApiKey => 'บันทึกคีย์ API';

  @override
  String get activityRemovedProviderCredential => 'ลบข้อมูลรับรองผู้ให้บริการ';

  @override
  String get activityUpdatedLinkedRepos => 'อัปเดตรีโพสิทอรีที่ลิงก์';

  @override
  String get activityUnlinkedRepo => 'เลิกลิงก์รีโพสิทอรี';

  @override
  String get activityUpdatedActionItem => 'อัปเดตรายการที่ต้องทำ';

  @override
  String get activityAdoptedFirstModelPick =>
      'เลือกโมเดลที่กลายเป็นค่าเริ่มต้นของเวิร์กสเปซ';

  @override
  String adRulesCount(int count) {
    return 'กฎโฆษณา $count ข้อ';
  }

  @override
  String get adapter => 'อะแดปเตอร์';

  @override
  String get adapters => 'อะแดปเตอร์';

  @override
  String get adaptersAutoDetected =>
      'ตรวจพบตัวรันเอเจนต์ที่ใช้ได้บนเครื่องนี้ ติดตั้ง CLI ที่ขาดเพื่อเปิดใช้ตัวรันเพิ่ม';

  @override
  String get add => 'เพิ่ม';

  @override
  String get addAComment => 'เพิ่มความคิดเห็น';

  @override
  String get addAReaction => 'เพิ่มปฏิกิริยา';

  @override
  String get addASuggestion => 'เพิ่มข้อเสนอแนะ';

  @override
  String get addEmoji => 'เพิ่มอิโมจิ';

  @override
  String get addFeed => 'เพิ่มฟีด';

  @override
  String get addressBarHint => 'ใส่ URL';

  @override
  String get addFromFile => 'เพิ่มจากไฟล์';

  @override
  String get addGif => 'เพิ่ม GIF';

  @override
  String get addLocalCheckoutDescription =>
      'เพิ่มเช็กเอาต์ในเครื่องเพื่อเริ่มกำหนดเป้าหมายจากเวิร์กสเปซนี้';

  @override
  String get addRepository => 'เพิ่มรีโพสิทอรี';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เพิ่ม $count รีโพสิทอรี',
      one: 'เพิ่มรีโพสิทอรี',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'เรียกดูโฟลเดอร์บนเครื่องที่รันเซิร์ฟเวอร์ แล้วเลือกเช็กเอาต์ git ที่จะลงทะเบียน';

  @override
  String get selectThisFolder => 'เลือกโฟลเดอร์นี้';

  @override
  String get deselectThisFolder => 'ยกเลิกการเลือกโฟลเดอร์นี้';

  @override
  String get goUp => 'ขึ้น';

  @override
  String get noSubfoldersHere => 'ไม่มีโฟลเดอร์ย่อยที่นี่';

  @override
  String get notAGitRepository => 'โฟลเดอร์นี้ไม่ใช่รีโพสิทอรี git';

  @override
  String get addToken => 'เพิ่มโทเค็น';

  @override
  String get addWorkspace => 'เพิ่มเวิร์กสเปซ';

  @override
  String get addWorkspaceEllipsis => 'เพิ่มเวิร์กสเปซ…';

  @override
  String get added => 'เพิ่มแล้ว';

  @override
  String get addingEllipsis => 'กำลังเพิ่ม…';

  @override
  String get agent => 'เอเจนต์';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การสนทนา',
      one: '1 การสนทนา',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count กำลังทำงาน',
      one: '1 กำลังทำงาน',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'แสดงการสนทนาย่อย';

  @override
  String get conversationHideChildren => 'ซ่อนการสนทนาย่อย';

  @override
  String conversationTreeMenu(String title) {
    return 'ตัวเลือกสำหรับ $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'เปิด $parent';
  }

  @override
  String get childConversationParent => 'การสนทนาแม่';

  @override
  String get childConversationClose => 'ปิด';

  @override
  String get childConversationTask => 'งาน';

  @override
  String get agentName => 'ชื่อเอเจนต์';

  @override
  String get agents => 'เอเจนต์';

  @override
  String get usersMentionSection => 'บุคคล';

  @override
  String get ticketsMentionSection => 'ตั๋วงาน';

  @override
  String get pullRequestsMentionSection => 'Pull request';

  @override
  String get meetingsMentionSection => 'การประชุม';

  @override
  String get entityRefTicketFallback => 'ตั๋วงาน';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'การประชุม';

  @override
  String get aiReview => 'รีวิว AI';

  @override
  String get all => 'ทั้งหมด';

  @override
  String get allCommits => 'คอมมิตทั้งหมด';

  @override
  String get allSources => 'แหล่งทั้งหมด';

  @override
  String get allow => 'อนุญาต';

  @override
  String get apiKeys => 'คีย์ API';

  @override
  String get appFont => 'แบบอักษรแอป';

  @override
  String get appLogLevelDebugDescription =>
      'เพิ่มร่องรอยโดยละเอียด — สำหรับการพัฒนา';

  @override
  String get appLogLevelDebugLabel => 'ดีบัก';

  @override
  String get appLogLevelErrorDescription =>
      'เฉพาะข้อผิดพลาดและข้อยกเว้นที่ไม่คาดคิด';

  @override
  String get appLogLevelErrorLabel => 'ข้อผิดพลาด';

  @override
  String get appLogLevelInfoDescription => 'เพิ่มข้อความวงจรชีวิตและสถานะ';

  @override
  String get appLogLevelInfoLabel => 'ข้อมูล';

  @override
  String get appLogLevelNoneDescription => 'ไม่แสดงเอาต์พุตคอนโซลเลย';

  @override
  String get appLogLevelNoneLabel => 'ไม่มี';

  @override
  String get appLogLevelVerboseDescription =>
      'ทุกอย่าง เสียงดังมาก — ใช้เพื่อดีบักเท่านั้น';

  @override
  String get appLogLevelVerboseLabel => 'ละเอียด';

  @override
  String get appLogLevelWarningDescription =>
      'เพิ่มคำเตือนและปัญหาที่กู้คืนได้';

  @override
  String get appLogLevelWarningLabel => 'คำเตือน';

  @override
  String get appearanceLanguage => 'ลักษณะและภาษา';

  @override
  String get apply => 'ใช้';

  @override
  String get approve => 'อนุมัติ';

  @override
  String get quickApprovePullRequest => 'อนุมัติ pull request นี้';

  @override
  String get githubBotAccount => 'บอท';

  @override
  String get agentApprovalRequired => 'ต้องอนุมัติ';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รออีก $count รายการ',
      one: 'รออีก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'อนุมัติแล้ว';

  @override
  String get articleNoun => 'บทความ';

  @override
  String get articlesSubscribed => 'บทความจากฟีดที่คุณติดตาม';

  @override
  String get askAi => 'ถาม AI';

  @override
  String get askAiReviewDescription => 'ให้ AI รีวิว PR นี้';

  @override
  String get assignees => 'ผู้รับมอบหมาย';

  @override
  String get attachImage => 'แนบภาพ';

  @override
  String get audioInput => 'อินพุตเสียง';

  @override
  String get audioOutput => 'เอาต์พุตเสียง';

  @override
  String get authenticationToken => 'โทเค็นยืนยันตัวตน';

  @override
  String get autoRecommended => 'อัตโนมัติ (แนะนำ)';

  @override
  String get available => 'พร้อมใช้';

  @override
  String get back => 'กลับ';

  @override
  String get backLabel => 'กลับ';

  @override
  String get backend => 'แบ็กเอนด์';

  @override
  String get blockAdsTrackers => 'บล็อกโฆษณา ตัวติดตาม และแบนเนอร์คุกกี้';

  @override
  String get blocking => 'กำลังบล็อก';

  @override
  String get bookmarkLabel => 'บุ๊กมาร์ก';

  @override
  String get briefDescription => 'คำอธิบายสั้น ๆ';

  @override
  String get bugLabel => 'บั๊ก';

  @override
  String get bundledDefaultsNeverUpdated =>
      'ค่าเริ่มต้นที่มาพร้อมชุด — ไม่เคยอัปเดต';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get cancelEdit => 'ยกเลิกการแก้ไข';

  @override
  String get categoryNavigation => 'การนำทาง';

  @override
  String get change => 'เปลี่ยน';

  @override
  String get changesRequested => 'ขอให้แก้ไข';

  @override
  String get spacesMentionSection => 'สเปซ';

  @override
  String get checkForUpdates => 'ตรวจหาอัปเดต';

  @override
  String get checking => 'กำลังตรวจ';

  @override
  String get checkingEllipsis => 'กำลังตรวจ…';

  @override
  String get chooseAppFont => 'เลือกแบบอักษรแอป';

  @override
  String get chooseCodeFont => 'เลือกแบบอักษรโค้ด';

  @override
  String get clear => 'ล้าง';

  @override
  String get clickToRetry => 'คลิกเพื่อลองใหม่';

  @override
  String get close => 'ปิด';

  @override
  String get closeEsc => 'ปิด (Esc)';

  @override
  String get closeReader => 'ปิดตัวอ่าน';

  @override
  String get closed => 'ปิดแล้ว';

  @override
  String get codeFont => 'แบบอักษรโค้ด';

  @override
  String get codeFontLigatures => 'ลิเกเจอร์แบบอักษรโค้ด';

  @override
  String get codeFontLigaturesDescription =>
      'แสดงลิเกเจอร์การเขียนโปรแกรม (=>, !=, ->) เป็นไกลฟ์รวมในโค้ดและ diff';

  @override
  String get markdownTabSize => 'ขนาดแท็บ';

  @override
  String get markdownTabSizeDescription =>
      'จำนวนช่องว่างที่ปุ่ม Tab เยื้องเมื่อเขียน Markdown';

  @override
  String get collapse => 'ยุบ';

  @override
  String get commandPalette => 'จานคำสั่ง';

  @override
  String get commandPaletteOrgMembers => 'สมาชิกองค์กร';

  @override
  String get commandPaletteBrowseTeam => 'เรียกดูทีม';

  @override
  String get commandPaletteBrowseTeamDesc => 'ดูสมาชิกองค์กรทั้งหมด';

  @override
  String get compactDone => 'ย่อการสนทนาแล้ว ประวัติก่อนหน้าถูกพับเป็นสรุป';

  @override
  String get compactNothing => 'ยังไม่มีอะไรให้ย่อ การสนทนายังสั้นอยู่';

  @override
  String get compactBusy => 'เอเจนต์ยังทำงานอยู่ ย่อเมื่อเทิร์นนี้จบ';

  @override
  String get compactUnavailable => 'การย่อใช้ไม่ได้บนเซิร์ฟเวอร์นี้';

  @override
  String get commandsMentionSection => 'คำสั่ง';

  @override
  String get comment => 'ความคิดเห็น';

  @override
  String get commentOnThisFile => 'แสดงความคิดเห็นในไฟล์นี้';

  @override
  String get commented => 'แสดงความคิดเห็นแล้ว';

  @override
  String get commits => 'คอมมิต';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'แสดงล่าสุด $loaded จาก $total คอมมิต';
  }

  @override
  String get prCloneProgressCloningTitle => 'กำลังโคลนรีโพสิทอรี';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'PR นี้เปลี่ยน $fileCount ไฟล์ ซึ่งเกินขีดจำกัด API ของ GitHub กำลังโคลนรีโพสิทอรีในเครื่อง…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'PR นี้เกินขีดจำกัดไฟล์ของ GitHub API กำลังโคลนรีโพสิทอรีในเครื่อง…';

  @override
  String get prCloneProgressFetchingTitle => 'กำลังดึง refs ของ PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'กำลังดึงสาขาฐานและ ref หัวของ PR…';

  @override
  String get prCloneProgressComputingTitle => 'กำลังคำนวณ diff';

  @override
  String get prCloneProgressComputingSubtitle => 'กำลังรัน git diff ในเครื่อง…';

  @override
  String get prCloneProgressErrorTitle => 'โหลด diff ไม่ได้';

  @override
  String get prCloneProgressErrorSubtitle =>
      'เกิดข้อผิดพลาดขณะโคลนหรือคำนวณ diff โปรดลองรีเฟรช';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'ยังทำงานอยู่… ผ่านไป $elapsed';
  }

  @override
  String confidenceLabel(int percent) {
    return 'ความมั่นใจ: $percent%';
  }

  @override
  String get configuredLabel => 'ตั้งค่าแล้ว';

  @override
  String get confirmedBy => 'ยืนยันโดย';

  @override
  String get consensus => 'ฉันทามติ';

  @override
  String get contentHint => 'สิ่งที่ควรจำไว้';

  @override
  String get contentLabel => 'เนื้อหา';

  @override
  String get contentMarkdown => 'เนื้อหา (Markdown)';

  @override
  String get continueLabel => 'ดำเนินการต่อ';

  @override
  String get conversationMode => 'โหมด';

  @override
  String cookieRulesCount(int count) {
    return 'กฎคุกกี้ $count ข้อ';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'พิมพ์ $value เพื่อยืนยัน';
  }

  @override
  String get copied => 'คัดลอกแล้ว!';

  @override
  String get copy => 'คัดลอก';

  @override
  String get copyAddress => 'คัดลอกที่อยู่';

  @override
  String get copyBaseBranchTooltip => 'คัดลอกชื่อสาขาฐาน';

  @override
  String get copyHeadBranchTooltip => 'คัดลอกชื่อสาขาหัว';

  @override
  String couldNotListDevices(String error) {
    return 'แสดงรายการอุปกรณ์ไม่ได้: $error';
  }

  @override
  String get create => 'สร้าง';

  @override
  String get createOrSelectWorkspace =>
      'สร้างหรือเลือกเวิร์กสเปซก่อนเพิ่มรีโพสิทอรี';

  @override
  String get createPullRequest => 'สร้าง pull request';

  @override
  String get createdByMe => 'สร้างโดยฉัน';

  @override
  String get currentParticipants => 'ผู้เข้าร่วมปัจจุบัน';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วันที่แล้ว',
      one: '1 วันที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'ปิดใช้';

  @override
  String get delete => 'ลบ';

  @override
  String get deleteSpace => 'ลบสเปซ';

  @override
  String deleteConfirmName(String name) {
    return 'ลบ \"$name\" หรือไม่?';
  }

  @override
  String get deleteFact => 'ลบข้อเท็จจริง';

  @override
  String get deleteFeedBody =>
      'การดำเนินการนี้จะลบฟีดและบทความที่แคชไว้ทั้งหมด บทความที่บุ๊กมาร์กจากฟีดนี้จะถูกลบด้วย';

  @override
  String deleteFeedConfirm(String name) {
    return 'ลบ \"$name\" หรือไม่?';
  }

  @override
  String get deletePolicy => 'ลบนโยบาย';

  @override
  String get deletePolicyConfirm => 'ลบนโยบายนี้หรือไม่? เลิกทำไม่ได้';

  @override
  String deleteTopicConfirm(String topic) {
    return 'ลบ \"$topic\" หรือไม่? เลิกทำไม่ได้';
  }

  @override
  String get deleteWorkspace => 'ลบเวิร์กสเปซ';

  @override
  String get deny => 'ปฏิเสธ';

  @override
  String get detailsLabel => 'รายละเอียด';

  @override
  String get descriptionLabel => 'คำอธิบาย';

  @override
  String detectedBackend(String label) {
    return 'ตรวจพบ: $label';
  }

  @override
  String get detectedRunners => 'ตัวรันที่ตรวจพบ';

  @override
  String get detectingInputDevices => 'กำลังตรวจจับอุปกรณ์อินพุต…';

  @override
  String detectionFailed(String error) {
    return 'ตรวจจับไม่สำเร็จ: $error';
  }

  @override
  String get disabled => 'ปิดใช้';

  @override
  String get discover => 'ค้นพบ';

  @override
  String get dismissed => 'ปิดแล้ว';

  @override
  String get domainHint => 'เช่น api-performance';

  @override
  String get domainLabel => 'โดเมน';

  @override
  String get download => 'ดาวน์โหลด';

  @override
  String get downloadingLabel => 'กำลังดาวน์โหลด';

  @override
  String downloadingModel(int pct) {
    return 'กำลังดาวน์โหลดโมเดล… $pct%';
  }

  @override
  String get draft => 'ฉบับร่าง';

  @override
  String get draftLabel => 'ฉบับร่าง';

  @override
  String get edit => 'แก้ไข';

  @override
  String get edited => 'แก้ไขแล้ว';

  @override
  String get editMessage => 'แก้ไขข้อความ';

  @override
  String get revertToThere => 'ย้อนกลับไปที่นั่น';

  @override
  String get sendAsNewMessage => 'ส่งเป็นข้อความใหม่';

  @override
  String get editMessageChoiceBody =>
      'การย้อนกลับจะซ่อนข้อความหลังจากข้อความนี้และย้อนไฟล์ของเอเจนต์ คุณเลิกทำได้ การส่งเป็นข้อความใหม่จะคงการสนทนาไว้เหมือนเดิม';

  @override
  String get deleteMessage => 'ลบข้อความ';

  @override
  String get deleteMessageConfirm => 'ลบข้อความนี้หรือไม่? เลิกทำไม่ได้';

  @override
  String get messageDeleted => 'ลบข้อความแล้ว';

  @override
  String get searchInConversation => 'ค้นหาในการสนทนา';

  @override
  String get searchMessagesHint => 'ค้นหาข้อความ…';

  @override
  String get noMessagesFound => 'ไม่พบข้อความ';

  @override
  String get editFact => 'แก้ไขข้อเท็จจริง';

  @override
  String get editPolicy => 'แก้ไขนโยบาย';

  @override
  String get editSuggestedCodeHint => 'แก้ไขโค้ดที่เสนอ…';

  @override
  String get editSuggestion => 'แก้ไขข้อเสนอแนะ';

  @override
  String get egArchitect => 'เช่น architect';

  @override
  String get egControlCenter => 'เช่น control-center';

  @override
  String get egPlatform => 'เช่น Platform';

  @override
  String get egSamuelAlev => 'เช่น SamuelAlev';

  @override
  String get egTheVerge => 'เช่น The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'ติดตั้งไม่สำเร็จ: $error';
  }

  @override
  String get embeddingInstalled =>
      'ติดตั้งโมเดลฝังตัวในเครื่องแล้ว เปิดใช้การค้นหาแบบไฮบริดแล้ว';

  @override
  String get embeddingModel => 'โมเดลฝังตัว (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'ยังไม่ได้ติดตั้ง การค้นหาจะใช้เฉพาะคำสำคัญจนกว่าจะเปิดใช้';

  @override
  String get embeddingRedownloadBody =>
      'ไฟล์โมเดลที่มีอยู่จะถูกลบและดาวน์โหลดใหม่ การค้นหาเชิงความหมายจะใช้ไม่ได้จนกว่าจะดาวน์โหลดเสร็จ';

  @override
  String get embeddingRemoveBody =>
      'การค้นหาเชิงความหมายจะถูกปิดจนกว่าจะติดตั้งอีกครั้ง ติดตั้งใหม่ได้ทุกเมื่อ';

  @override
  String get speakerDiarization => 'การแยกผู้พูด';

  @override
  String get diarizationModel => 'โมเดลแยกผู้พูด';

  @override
  String get diarizationInstalled =>
      'ติดตั้งแล้ว — ระบุชื่อผู้พูดแต่ละคนในถอดเสียงการประชุม';

  @override
  String get diarizationNotInstalled =>
      'ยังไม่ได้ติดตั้ง — จะไม่แยกผู้พูดในการประชุม';

  @override
  String diarizationInstallFailed(String error) {
    return 'ติดตั้งไม่สำเร็จ: $error';
  }

  @override
  String get redownloadDiarizationModel => 'ดาวน์โหลดโมเดลแยกผู้พูดอีกครั้ง';

  @override
  String get diarizationRedownloadBody =>
      'การดำเนินการนี้จะลบโมเดลแยกผู้พูดปัจจุบันแล้วดาวน์โหลดใหม่';

  @override
  String get removeDiarizationModel => 'ลบโมเดลแยกผู้พูด';

  @override
  String get diarizationRemoveBody =>
      'การดำเนินการนี้จะลบโมเดลแยกผู้พูดบนอุปกรณ์ ถอดเสียงการประชุมที่มีอยู่แล้วจะไม่ได้รับผลกระทบ';

  @override
  String get enableNotifications => 'เปิดการแจ้งเตือน';

  @override
  String get enableSandboxing => 'เปิดใช้แซนด์บ็อกซ์';

  @override
  String get enabled => 'เปิดใช้';

  @override
  String errorWithDetail(String error) {
    return 'ข้อผิดพลาด: $error';
  }

  @override
  String get expand => 'ขยาย';

  @override
  String extractingModel(int pct) {
    return 'กำลังแตกโมเดล… $pct%';
  }

  @override
  String get fact => 'ข้อเท็จจริง';

  @override
  String factCount(int count) {
    return 'ข้อเท็จจริง $count รายการ';
  }

  @override
  String factCountPlural(int count) {
    return 'ข้อเท็จจริง $count รายการ';
  }

  @override
  String get facts => 'ข้อเท็จจริง';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return 'ข้อเท็จจริง $factCount รายการ · นโยบาย $policyCount รายการ';
  }

  @override
  String get failed => 'ล้มเหลว';

  @override
  String get failedToLoad => 'โหลดไม่ได้';

  @override
  String failedToLoadFeeds(String error) {
    return 'โหลดฟีดไม่ได้: $error';
  }

  @override
  String get failedToLoadGifs => 'โหลด GIF ไม่ได้';

  @override
  String failedToLoadLogs(String error) {
    return 'โหลดบันทึกไม่ได้: $error';
  }

  @override
  String get failedToLoadRepos => 'โหลดรีโพสิทอรีไม่ได้';

  @override
  String get failedToLoadWorkspaces => 'โหลดเวิร์กสเปซไม่ได้';

  @override
  String failedToStartAiReview(String error) {
    return 'เริ่มรีวิว AI ไม่ได้: $error';
  }

  @override
  String get failedToStartMicTest => 'เริ่มทดสอบไมค์ไม่ได้';

  @override
  String failedToSubmitReview(String error) {
    return 'ส่งรีวิวไม่ได้: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'อัปโหลด $name ไม่ได้: $error';
  }

  @override
  String failedWithError(String error) {
    return 'ล้มเหลว: $error';
  }

  @override
  String get failure => 'ความล้มเหลว';

  @override
  String get feedAlreadyExists => 'มีฟีดที่ใช้ URL นี้อยู่แล้ว';

  @override
  String get feedUrlExample => 'เช่น https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'URL ของฟีด';

  @override
  String feedsCount(int count) {
    return 'ฟีด ($count)';
  }

  @override
  String get filesChanged => 'ไฟล์ที่เปลี่ยน';

  @override
  String filesCount(int count) {
    return '$count ไฟล์';
  }

  @override
  String get filesMentionSection => 'ไฟล์';

  @override
  String get filterFilesHint => 'กรองไฟล์…';

  @override
  String get filterLists => 'รายการตัวกรอง';

  @override
  String get filterSkillsPlaceholder => 'กรองสกิล…';

  @override
  String get finish => 'เสร็จสิ้น';

  @override
  String get fix => 'แก้';

  @override
  String get forward => 'ไปข้างหน้า';

  @override
  String get general => 'ทั่วไป';

  @override
  String get githubLink => 'ลิงก์ GitHub';

  @override
  String get claudeStatusFetchFailed => 'เข้าถึง status.claude.com ไม่ได้';

  @override
  String get claudeStatusOpenInBrowser => 'เปิด status.claude.com';

  @override
  String get githubStatusFetchFailed => 'เข้าถึง githubstatus.com ไม่ได้';

  @override
  String get githubDegradedTitle => 'GitHub รายงานปัญหา';

  @override
  String githubDegradedStatusLine(String status) {
    return 'สถานะ GitHub: $status';
  }

  @override
  String githubDegradedBody(String status) {
    return 'สถานะ GitHub: $status ข้อมูล pull request อาจเก่าหรือไม่ครบจนกว่าจะกลับมาปกติ';
  }

  @override
  String get githubStatusOpenInBrowser => 'เปิด githubstatus.com';

  @override
  String get githubStatusRefresh => 'รีเฟรช';

  @override
  String githubStatusUpdated(String time) {
    return 'อัปเดต $time';
  }

  @override
  String get kimiStatusFetchFailed => 'เข้าถึง status.moonshot.cn ไม่ได้';

  @override
  String get kimiStatusOpenInBrowser => 'เปิด status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed => 'เข้าถึง status.openai.com ไม่ได้';

  @override
  String get openaiStatusOpenInBrowser => 'เปิด status.openai.com';

  @override
  String get serviceStatusMaintenance => 'บำรุงรักษา';

  @override
  String get serviceStatusMajorIssues => 'ปัญหาใหญ่';

  @override
  String get serviceStatusMinorIssues => 'ปัญหาเล็กน้อย';

  @override
  String get serviceStatusOperational => 'ทำงานปกติ';

  @override
  String get serviceStatusOutage => 'ขัดข้อง';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'สถานะบริการ';

  @override
  String get serviceStatusUnknown => 'ไม่ทราบ';

  @override
  String lastChecked(String time) {
    return 'ตรวจเมื่อ $time';
  }

  @override
  String get lastCheckedRecently => 'ตรวจเมื่อไม่นานมานี้';

  @override
  String get giveYourWorkAHome => 'ให้งานของคุณมีที่อยู่';

  @override
  String get goBack => 'ย้อนกลับ';

  @override
  String get goForward => 'ไปข้างหน้า';

  @override
  String get googleFonts => 'Google fonts';

  @override
  String get high => 'สูง';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมงที่แล้ว',
      one: '1 ชั่วโมงที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'เมื่อกี้';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count น.';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count ชม.';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count ว.';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count ด.';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count ปี';
  }

  @override
  String get images => 'ภาพ';

  @override
  String get inactive => 'ไม่ได้ใช้งาน';

  @override
  String get install => 'ติดตั้ง';

  @override
  String installedVersion(String version) {
    return 'ติดตั้ง $version แล้ว';
  }

  @override
  String get invite => 'เชิญ';

  @override
  String get isolateAgentExecution => 'แยกการรันของเอเจนต์';

  @override
  String get justNow => 'เมื่อสักครู่';

  @override
  String get keepSandboxing => 'ใช้แซนด์บ็อกซ์ต่อไป';

  @override
  String get keybindingAddRepository => 'เพิ่มรีโพสิทอรี';

  @override
  String get keybindingCommandPalette => 'จานคำสั่ง';

  @override
  String get keybindingFocusSearch => 'โฟกัสการค้นหา';

  @override
  String get keybindingNewWorkspace => 'เวิร์กสเปซใหม่';

  @override
  String get keybindingNextArticle => 'บทความถัดไป';

  @override
  String get keybindingNextSpace => 'สเปซถัดไป';

  @override
  String get keybindingNextWorkspace => 'เวิร์กสเปซถัดไป';

  @override
  String get keybindingOpenArticle => 'เปิดบทความ';

  @override
  String get keybindingOpenPr => 'เปิด PR';

  @override
  String get keybindingOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get keybindingOpenWorkspace => 'เปิดเวิร์กสเปซ';

  @override
  String get keybindingPreviousArticle => 'บทความก่อนหน้า';

  @override
  String get keybindingPreviousSpace => 'สเปซก่อนหน้า';

  @override
  String get keybindingPreviousWorkspace => 'เวิร์กสเปซก่อนหน้า';

  @override
  String get keybindingRefresh => 'รีเฟรช';

  @override
  String get keybindingSendMessage => 'ส่งข้อความ';

  @override
  String get keybindingToggleBookmark => 'สลับบุ๊กมาร์ก';

  @override
  String get keybindingToggleTheme => 'สลับธีม';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'สลับตัวสลับเวิร์กสเปซ';

  @override
  String get keybindingWorkspace1 => 'เวิร์กสเปซ 1';

  @override
  String get keybindingWorkspace2 => 'เวิร์กสเปซ 2';

  @override
  String get keybindingWorkspace3 => 'เวิร์กสเปซ 3';

  @override
  String get keybindingWorkspace4 => 'เวิร์กสเปซ 4';

  @override
  String get keybindingWorkspace5 => 'เวิร์กสเปซ 5';

  @override
  String get keybindingWorkspace6 => 'เวิร์กสเปซ 6';

  @override
  String get keybindingWorkspace7 => 'เวิร์กสเปซ 7';

  @override
  String get keybindingWorkspace8 => 'เวิร์กสเปซ 8';

  @override
  String get keybindingWorkspace9 => 'เวิร์กสเปซ 9';

  @override
  String get killRunning => 'ฆ่าที่กำลังรัน';

  @override
  String get languageSystem => 'ระบบ';

  @override
  String get leaveACommentEllipsis => 'เขียนความคิดเห็น…';

  @override
  String get legendLabel => 'คำอธิบายสัญลักษณ์';

  @override
  String get lessLabel => 'น้อยลง';

  @override
  String get letsPluginTools => 'มาเสียบเครื่องมือของคุณกัน';

  @override
  String get level => 'ระดับ';

  @override
  String get loadingModels => 'กำลังโหลดโมเดล…';

  @override
  String get logLevel => 'ระดับบันทึก';

  @override
  String get logs => 'บันทึก';

  @override
  String get low => 'ต่ำ';

  @override
  String get maintenance => 'บำรุงรักษา';

  @override
  String get manageParticipants => 'จัดการผู้เข้าร่วม';

  @override
  String get manageWorkspaces => 'จัดการเวิร์กสเปซ';

  @override
  String get reorderWorkspace => 'จัดลำดับเวิร์กสเปซ';

  @override
  String get matchOsAppearance =>
      'ตามลักษณะของระบบปฏิบัติการ หรือเลือกโหมดคงที่';

  @override
  String get mcpNotAvailableOnServer =>
      'ควบคุมเซิร์ฟเวอร์ MCP ไม่ได้บนเซิร์ฟเวอร์ที่เชื่อมต่อ';

  @override
  String get modelManagedOnServer =>
      'โมเดลนี้รันบนโฮสต์เซิร์ฟเวอร์และจัดการที่นั่น';

  @override
  String get mcpServer => 'เซิร์ฟเวอร์ MCP';

  @override
  String get medium => 'ปานกลาง';

  @override
  String get memoryDataHint =>
      'ข้อเท็จจริงและนโยบายจะปรากฏที่นี่เมื่อเอเจนต์ทำงาน';

  @override
  String get merge => 'รวม';

  @override
  String get merged => 'รวมแล้ว';

  @override
  String get messagePlaceholder => 'ข้อความ… (@ เพื่อกล่าวถึง, / สำหรับคำสั่ง)';

  @override
  String get runSettingsDialogTitle => 'โมเดลและความพยายาม';

  @override
  String get runSettingsSearchHint => 'ค้นหาโมเดล';

  @override
  String get runSettingsUseDefault => 'ใช้ค่าเริ่มต้นของเวิร์กสเปซ';

  @override
  String get runSettingsNoDefault => 'ยังไม่ได้ตั้งค่าเริ่มต้นของเวิร์กสเปซ';

  @override
  String get runSettingsNoModels =>
      'ไม่มีโมเดลให้ใช้ เชื่อมต่อผู้ให้บริการในการตั้งค่า';

  @override
  String get runSettingsEffort => 'ความพยายาม';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'ความพยายามสำหรับ $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'เลือกโมเดล';

  @override
  String get composerProviderSignInChip => 'ลงชื่อเข้าใช้ผู้ให้บริการ';

  @override
  String get composerProviderMissingChip => 'ไม่มีโมเดลที่ใช้ได้';

  @override
  String get composerProviderNoticeOwner =>
      'ยังไม่มีโมเดลที่รันได้ในเวิร์กสเปซนี้ ลงชื่อเข้าใช้ผู้ให้บริการโมเดลเพื่อแชตกับเอเจนต์';

  @override
  String get composerProviderNoticeMember =>
      'ยังไม่มีโมเดลที่รันได้ในเวิร์กสเปซนี้ ขอให้เจ้าของเซิร์ฟเวอร์ลงชื่อเข้าใช้ผู้ให้บริการโมเดลเพื่อให้คุณแชตกับเอเจนต์ได้';

  @override
  String get composerProviderNoticeAction => 'เปิดผู้ให้บริการ';

  @override
  String get composerProviderSendBlocked =>
      'ไม่มีโมเดลที่รันได้ในเวิร์กสเปซนี้';

  @override
  String get composerModelsUnknownNotice =>
      'ไม่สามารถอ่านรายการโมเดลที่เวิร์กสเปซนี้รันได้ คุณยังส่งข้อความได้';

  @override
  String get composerProviderCheckAgain => 'ตรวจสอบอีกครั้ง';

  @override
  String get runSettingsModelsUnreadable =>
      'ตอนนี้อ่านรายการโมเดลจากผู้ให้บริการไม่ได้ จึงแสดงรายการโมเดลไม่ได้ ลองใหม่';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'ไม่สามารถอ่านโมเดลของ $lanes ได้';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'โมเดล: $model เปลี่ยนโมเดลและความพยายาม';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'โมเดล: $model ความพยายาม: $effort เปลี่ยนโมเดลและความพยายาม';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (ค่าเริ่มต้นของเวิร์กสเปซ)';
  }

  @override
  String get refusalConversationArchived =>
      'การสนทนานี้ถูกเก็บถาวรแล้ว เลิกเก็บถาวรเพื่อเริ่มเอเจนต์อีกครั้ง';

  @override
  String get refusalSpaceArchived =>
      'สเปซนี้ถูกเก็บถาวร เลิกเก็บถาวรเพื่อเริ่มเอเจนต์อีกครั้ง';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'โมเดลนี้เป็นค่าเริ่มต้นของเวิร์กสเปซแล้ว เปลี่ยนได้ในการตั้งค่า → เวิร์กสเปซ → โมเดล';

  @override
  String get childStateHeld => 'พักไว้';

  @override
  String get childStateWaiting => 'รออยู่';

  @override
  String get runSettingsMissing => 'เลือกโมเดลสำหรับการสนทนานี้ก่อน';

  @override
  String get refusalAgentDepthExceeded =>
      'การสนทนาย่อยที่ซ้อนลึกขนาดนี้ เริ่มการสนทนาย่อยอื่นไม่ได้';

  @override
  String get refusalAgentRosterFull =>
      'การสนทนานี้มีการสนทนาย่อยเต็มจำนวนที่รองรับได้แล้ว ปิดหนึ่งรายการก่อน';

  @override
  String get refusalAgentMessageTooLong =>
      'ข้อความนั้นยาวเกินไปที่จะส่งให้เอเจนต์';

  @override
  String get refusalAgentRateLimited =>
      'ส่งข้อความถึงเอเจนต์นั้นพร้อมกันมากเกินไป รอสักครู่แล้วลองอีกครั้ง';

  @override
  String get refusalAgentReplyCycle =>
      'เอเจนต์เหล่านั้นกำลังรอกันและกันอยู่แล้ว';

  @override
  String get refusalAgentBadReply => 'คำตอบนั้นไม่ตรงกับคำถามที่เปิดอยู่';

  @override
  String get refusalAgentQuestionAnswered => 'คำถามนั้นมีคำตอบแล้ว';

  @override
  String get refusalAgentTitleTaken =>
      'การสนทนาย่อยอื่นที่นี่มีชื่อนั้นอยู่แล้ว';

  @override
  String get refusalAgentTitleInvalid =>
      'ชื่อของการสนทนาย่อยต้องมี 1 ถึง 80 อักขระ และห้ามเป็น parent, all หรือ you';

  @override
  String get refusalAgentUnknownTitle =>
      'ไม่มีการสนทนาย่อยที่นี่ที่ใช้ชื่อนั้น';

  @override
  String get refusalAgentChildClosed =>
      'การสนทนาย่อยนั้นปิดแล้วและไม่รับข้อความเพิ่มอีก';

  @override
  String get refusalConversationNotChild =>
      'หยุดหรือปิดได้ด้วยวิธีนี้เฉพาะการสนทนาย่อยเท่านั้น';

  @override
  String get refusalConversationChildMode => 'เปลี่ยนโหมดของการสนทนาย่อยไม่ได้';

  @override
  String get refusalConversationChildTarget =>
      'ใช้การสนทนาย่อยที่นี่ไม่ได้ เลือกการสนทนาแม่ที่การสนทนาย่อยนั้นสังกัดอยู่';

  @override
  String get refusalConversationChildArchive =>
      'การสนทนาย่อยจะถูกเก็บถาวรพร้อมการสนทนาที่สังกัดอยู่ ให้ปิดแทน';

  @override
  String get refusalPlanAlreadyDecided =>
      'แผนนี้ได้รับการอนุมัติ ปฏิเสธ หรือแทนที่ไปแล้ว';

  @override
  String get refusalPipelineRunNotYours =>
      'มีเพียงบุคคลที่การรันนี้ทำงานแทนเท่านั้นที่เปลี่ยนแปลงได้';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'เพดานใหม่ต้องสูงกว่าเพดานปัจจุบันและยอดที่ใช้ไปแล้ว และไม่เกิน $ceiling';
  }

  @override
  String get refusalPipelineCapChanged =>
      'มีคนเพิ่มเพดานไปก่อนแล้ว ตรวจสอบเพดานใหม่แล้วลองอีกครั้ง';

  @override
  String get refusalWorkspaceSettingReserved =>
      'เซิร์ฟเวอร์เก็บการตั้งค่านี้ไว้ จึงเปลี่ยนที่นี่ไม่ได้';

  @override
  String get refusalAgentTurnCeiling =>
      'การสนทนานี้และการสนทนาย่อยส่งข้อความครบจำนวนที่หนึ่งรอบอนุญาตแล้ว ลองอีกครั้งหลังรอบถัดไปของการสนทนาหลักเริ่ม';

  @override
  String get refusalAgentBusBusy =>
      'การสนทนานี้และการสนทนาย่อยกำลังยุ่งอยู่ ลองอีกครั้งในอีกสักครู่';

  @override
  String get refusalRunSettingsUnavailable =>
      'เวิร์กสเปซนี้รันโมเดลนั้นไม่ได้อีกแล้ว เลือกโมเดลอื่นแล้วลองอีกครั้ง';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'โมเดลเริ่มต้นของเวิร์กสเปซใช้บนเซิร์ฟเวอร์นี้ไม่ได้ เลือกโมเดลสำหรับการสนทนานี้ หรือเปลี่ยนค่าเริ่มต้นในการตั้งค่า → เวิร์กสเปซ → โมเดล';

  @override
  String get refusalModelOverrideInvalid =>
      'เซิร์ฟเวอร์นี้ไม่รู้จักโมเดลนั้น เลือกโมเดลจากรายการ';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'งบประมาณนั้นไม่ถูกต้อง ตรวจสอบวงเงินรายเดือนและเกณฑ์เตือน';

  @override
  String get refusalGoalCheckerUnavailable =>
      'เวิร์กสเปซนี้รันโมเดลตัวตรวจนั้นไม่ได้ เลือกตัวตรวจอื่น';

  @override
  String get refusalConversationChildFork =>
      'แยกสาขาการสนทนาย่อยไม่ได้ ให้แยกสาขาการสนทนาหลักแทน';

  @override
  String get refusalApprovalAuthorityRequired =>
      'มีเพียงบุคคลที่เอเจนต์นี้ทำงานให้ หรือผู้ดูแลเวิร์กสเปซ เท่านั้นที่ตอบคำขอนี้ได้';

  @override
  String get refusalPersonAnswersEveryTime =>
      'การกระทำชนิดนี้ต้องถามทุกครั้ง กฎจะอนุญาตไม่ได้';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap คือเพดานสูงสุดที่การรันมีได้';
  }

  @override
  String get refusalTicketAlreadyStarted => 'ตั๋วงานนี้เริ่มด้วย AI ไปแล้ว';

  @override
  String get refusalTicketClosed => 'ตั๋วงานที่ปิดแล้วเริ่มด้วย AI ไม่ได้';

  @override
  String get refusalTicketSpaceMissing => 'ตั๋วงานนี้ไม่มีสเปซให้เริ่มการสนทนา';

  @override
  String get navConversations => 'สเปซ';

  @override
  String get microphonePermissionDenied => 'ถูกปฏิเสธสิทธิ์ไมโครโฟน';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาทีที่แล้ว',
      one: '1 นาทีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'โมเดล';

  @override
  String get modified => 'แก้ไขแล้ว';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เดือนที่แล้ว',
      one: '1 เดือนที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'เพิ่มเติม';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'ชื่อ';

  @override
  String get nameAndUrlRequired => 'ต้องระบุชื่อและ URL';

  @override
  String get nameLabel => 'ชื่อ';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'แซนด์บ็อกซ์เนทีฟพร้อมใช้บน $platform';
  }

  @override
  String get nativeSandboxNeedsInstall => 'ต้องติดตั้งแซนด์บ็อกซ์เนทีฟ';

  @override
  String get navObservability => 'การสังเกตการณ์';

  @override
  String get navSettings => 'การตั้งค่า';

  @override
  String get exitSettings => 'ออกจากการตั้งค่า';

  @override
  String networkBlockCount(int count) {
    return 'บล็อกเครือข่าย $count รายการ';
  }

  @override
  String get neutral => 'เป็นกลาง';

  @override
  String get newCommitsPushed => 'มีคอมมิตใหม่ถูกพุช — คลิกเพื่อโหลด diff ใหม่';

  @override
  String get newsfeed => 'ฟีดข่าว';

  @override
  String get newsfeedLabel => 'ฟีดข่าว';

  @override
  String get newsfeedSettingsDescription =>
      'จัดการฟีดที่ติดตามและค่ากำหนดตัวอ่าน';

  @override
  String get newsfeedSettingsTitle => 'การตั้งค่าฟีดข่าว';

  @override
  String get nextMatch => 'รายการที่ตรงถัดไป (↵)';

  @override
  String get noActiveWorkspace =>
      'ไม่ได้เลือกเวิร์กสเปซหรือรีโพสิทอรีที่ใช้งาน';

  @override
  String get noActiveWorkspaceCreate => 'ไม่มีเวิร์กสเปซที่ใช้งาน';

  @override
  String get noActiveWorkspaceGithub =>
      'ไม่มีเวิร์กสเปซที่ใช้งานที่มีรีโพสิทอรี GitHub';

  @override
  String get noArticlesYet => 'ยังไม่มีบทความ';

  @override
  String get noArticlesYetBody => 'บทความจากฟีดของคุณจะปรากฏที่นี่';

  @override
  String get noExecutionLogsYet => 'ยังไม่มีบันทึกการรัน';

  @override
  String get noFacts => 'ยังไม่มีข้อเท็จจริง';

  @override
  String get noFeedsYet => 'ยังไม่มีฟีด';

  @override
  String get noFileAnchor => 'ไม่มีจุดยึดไฟล์ — โพสต์ความคิดเห็นในบรรทัดไม่ได้';

  @override
  String get noFileChangesInScope => 'ไม่มีไฟล์ที่เปลี่ยนในขอบเขตนี้';

  @override
  String get noGifsFound => 'ไม่พบ GIF';

  @override
  String get noInputDevicesDetected =>
      'ไม่พบอุปกรณ์อินพุต — ใช้ค่าเริ่มต้นของระบบ';

  @override
  String get noMatchingFiles => 'ไม่มีไฟล์ที่ตรง';

  @override
  String get noMatchingGoogleFonts => 'ไม่มี Google Fonts ที่ตรง';

  @override
  String get noMemoryData => 'ยังไม่มีข้อมูลหน่วยความจำ';

  @override
  String get noMessagesYet => 'ยังไม่มีข้อความ';

  @override
  String get noOpenPullRequests => 'ไม่มี pull request ที่เปิดอยู่';

  @override
  String get noPolicies => 'ยังไม่มีนโยบาย';

  @override
  String get noReposInWorkspaceYet => 'ยังไม่มีรีโพสิทอรีในเวิร์กสเปซนี้';

  @override
  String get noRunnersDetected => 'ยังไม่พบตัวรัน รีเฟรชเพื่อสแกนอีกครั้ง';

  @override
  String get noSavedArticles => 'ไม่มีบทความที่บันทึก';

  @override
  String get noSavedArticlesBody => 'บทความที่คุณบันทึกจะปรากฏที่นี่';

  @override
  String get noSystemFonts => 'ไม่พบแบบอักษรของระบบ';

  @override
  String get noWorkingMemory => 'ยังไม่มีบันทึกหน่วยความจำทำงาน';

  @override
  String get notAvailable => 'ไม่พร้อมใช้';

  @override
  String get notConfiguredLabel => 'ยังไม่ได้ตั้งค่า';

  @override
  String get notFoundLabel => 'ไม่พบ';

  @override
  String get notes => 'บันทึก';

  @override
  String get notificationAgentFinished => 'เอเจนต์เสร็จแล้ว';

  @override
  String get notificationPrMentioned => 'ถูกกล่าวถึงใน pull request';

  @override
  String get notificationNewMessages => 'ข้อความใหม่';

  @override
  String get notificationPrMerged => 'PR ถูกรวมแล้ว';

  @override
  String get notificationPrPublished => 'PR ถูกเผยแพร่แล้ว';

  @override
  String get notificationReviewRequested => 'ขอรีวิว';

  @override
  String get notifications => 'การแจ้งเตือน';

  @override
  String get notifyAgentRunCompleted => 'แจ้งเตือนเมื่อเอเจนต์ทำรันเสร็จ';

  @override
  String get notifyPrMentioned => 'แจ้งเตือนเมื่อคุณถูกกล่าวถึงใน pull request';

  @override
  String get notifyNewMessages => 'แจ้งเตือนเมื่อคุณถูกกล่าวถึงในสเปซ';

  @override
  String get notifyPrMerged => 'แจ้งเตือนเมื่อ pull request ถูกรวม';

  @override
  String get notifyPrPublished => 'แจ้งเตือนเมื่อเอเจนต์เผยแพร่ pull request';

  @override
  String get notifyReviewRequested =>
      'แจ้งเตือนเมื่อมีการขอรีวิวจากคุณใน pull request';

  @override
  String get notificationReviewStale => 'รีวิวล้าสมัย';

  @override
  String get notifyReviewStale =>
      'เมื่อมีคอมมิตใหม่บน pull request ที่คุณรีวิวแล้ว';

  @override
  String get notificationPrMergeReadiness => 'พร้อมรวม';

  @override
  String get notifyPrMergeReadiness =>
      'แจ้งเตือนเมื่อ pull request ที่คุณเขียนพร้อมรวม หรือเลิกพร้อมรวม';

  @override
  String get notificationPrReviewDecision => 'ผลการรีวิว';

  @override
  String get notifyPrReviewDecision =>
      'แจ้งเตือนเมื่อผู้รีวิวอนุมัติ ขอให้แก้ไข หรือการอนุมัติถูกยกเลิก';

  @override
  String get notificationPrChecksStatus => 'การตรวจ';

  @override
  String get notifyPrChecksStatus =>
      'แจ้งเตือนเมื่อ CI ล้มเหลวบน pull request ที่คุณเขียน และเมื่อกลับมาผ่าน';

  @override
  String get notificationPrThreadActivity => 'เธรดรีวิว';

  @override
  String get notifyPrThreadActivity =>
      'แจ้งเตือนเมื่อมีคนตอบหรือปิดเธรดที่คุณอยู่';

  @override
  String get notificationPrReminder => 'การเตือน pull request';

  @override
  String get notifyPrReminder =>
      'แจ้งเตือนเมื่อการเตือนที่คุณตั้งไว้บน pull request ถึงกำหนด';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'การเตือน: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'พร้อมรวม';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle มีครบทุกอย่างแล้ว';
  }

  @override
  String get notificationPrMergeBlocked => 'รวมไม่ได้อีกต่อไป';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle ขัดแย้งกับสาขาฐาน';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle ตามหลังสาขาฐาน';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle รอรีวิวที่จำเป็น';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'ผู้รีวิวขอให้แก้ไข $prTitle';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'การตรวจล้มเหลวบน $prTitle';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle รวมไม่ได้อีกต่อไป';
  }

  @override
  String get notificationPrApproved => 'อนุมัติ pull request แล้ว';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login อนุมัติ $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle ได้รับการอนุมัติ';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รอผู้รีวิวอีก $count คน',
      one: 'รอผู้รีวิวอีก 1 คน',
      zero: 'ไม่มีผู้รีวิวเหลือ',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'ขอให้แก้ไข';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login ขอให้แก้ไข $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'มีการขอให้แก้ไข $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'ยกเลิกการอนุมัติแล้ว';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle ต้องรีวิวอีกครั้ง';
  }

  @override
  String get notificationPrChecksFailed => 'การตรวจล้มเหลว';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName ล้มเหลวบน $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'การตรวจล้มเหลวบน $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'การตรวจผ่านแล้ว';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle กลับมาผ่านแล้ว';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login กล่าวถึงคุณใน $location';
  }

  @override
  String get notificationPrThreadReplied => 'การตอบกลับใหม่';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login ตอบใน $location';
  }

  @override
  String get notificationPrThreadResolved => 'ปิดเธรดแล้ว';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'เธรดของคุณใน $location ถูกปิดแล้ว';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'เธรดของคุณใน $location ใน pull request $pullRequest ถูกปิดแล้ว';
  }

  @override
  String get notificationGroupAgents => 'เอเจนต์';

  @override
  String get notificationGroupPullRequests => 'Pull request';

  @override
  String get notificationGroupMessages => 'ข้อความ';

  @override
  String get notificationGroupTickets => 'ตั๋วงาน';

  @override
  String get notificationGroupCalendar => 'ปฏิทิน';

  @override
  String get notificationGroupMachines => 'เครื่อง';

  @override
  String get notificationSectionSound => 'เสียง';

  @override
  String get notificationSectionSchedule => 'ตารางเวลา';

  @override
  String get notificationSectionEvents => 'เหตุการณ์';

  @override
  String get notificationsMutedRepos => 'รีโพสิทอรีที่ปิดเสียง';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ปิดเสียง $count รีโพสิทอรี',
      one: 'ปิดเสียง 1 รีโพสิทอรี',
      zero: 'ไม่มีรีโพสิทอรีที่ปิดเสียง',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'ปิดเสียงรีโพสิทอรีนี้';

  @override
  String get onboardingLinuxDescription =>
      'Control Center สามารถใช้คอนเทนเนอร์ Linux เพื่อแยกการรันของเอเจนต์';

  @override
  String get onboardingMacosDescription =>
      'Control Center ใช้แซนด์บ็อกซ์เนทีฟบน macOS เพื่อแยกการรันของเอเจนต์';

  @override
  String get onboardingUnsupportedDescription =>
      'แซนด์บ็อกซ์ใช้ไม่ได้บนแพลตฟอร์มนี้ การรันของเอเจนต์จะไม่ถูกแยก';

  @override
  String get openArticlesInApp => 'เปิดบทความในแอป';

  @override
  String get openInBrowser => 'เปิดในเบราว์เซอร์';

  @override
  String get openedInYourBrowser => 'เปิดในเบราว์เซอร์แล้ว';

  @override
  String get openLabel => 'เปิด';

  @override
  String get openOnGithub => 'เปิดบน GitHub';

  @override
  String get openStatus => 'เปิด';

  @override
  String get otherLabel => 'อื่น ๆ';

  @override
  String get ownerOrganization => 'เจ้าของ / องค์กร';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'ผ่าน';

  @override
  String get pasteValueHere => 'วางค่าที่นี่';

  @override
  String get policies => 'นโยบาย';

  @override
  String get policiesHint =>
      'นโยบายจะปรากฏที่นี่เมื่อเอเจนต์เลื่อนขั้นข้อเท็จจริง';

  @override
  String get policy => 'นโยบาย';

  @override
  String get popular => 'ยอดนิยม';

  @override
  String get port => 'พอร์ต';

  @override
  String get postingEllipsis => 'กำลังโพสต์…';

  @override
  String get prCommits => 'คอมมิต';

  @override
  String get prMergedBody => 'มี pull request ถูกรวมแล้ว';

  @override
  String get prMoreActions => 'การกระทำเพิ่มเติม';

  @override
  String get prMenuOpenIn => 'เปิดใน';

  @override
  String get prMenuCopyPrompt => 'เป็นพรอมต์';

  @override
  String get prMenuCopyNumber => 'หมายเลข pull request';

  @override
  String get prMenuCopyAppLink => 'ลิงก์ในแอป';

  @override
  String get prMenuCopyTitleLink => 'ชื่อเรื่องเป็นลิงก์ Markdown';

  @override
  String get prMenuCopyBranch => 'ชื่อสาขา';

  @override
  String get prMenuCopyCheckout => 'คำสั่งเช็กเอาต์';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'URL ของ $forge';
  }

  @override
  String get prMenuRemindMe => 'เตือนฉัน';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'ลองพิมพ์: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'อีก 1 ชั่วโมง';

  @override
  String get prReminderInThreeHours => 'อีก 3 ชั่วโมง';

  @override
  String get prReminderTomorrow => 'พรุ่งนี้';

  @override
  String get prReminderNextWeek => 'สัปดาห์หน้า';

  @override
  String get prReminderNextMonth => 'อีก 1 เดือน';

  @override
  String prReminderAt(String time) {
    return 'เตือนฉัน $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'พิมพ์เวลา เช่น $clock หรือ $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 วัน';

  @override
  String get prReminderExampleWeeks => 'อีก 5 สัปดาห์';

  @override
  String get prReminderInputRelativeMarkers => 'อีก|ใน';

  @override
  String get prReminderInputMinutes => 'นาที';

  @override
  String get prReminderInputHours => 'ชั่วโมง|ชม';

  @override
  String get prReminderInputDays => 'วัน';

  @override
  String get prReminderInputWeeks => 'สัปดาห์|อาทิตย์';

  @override
  String get prReminderInputMonths => 'เดือน';

  @override
  String get prReminderInputOne => 'หนึ่ง|นึง';

  @override
  String get prReminderInputToday => 'วันนี้';

  @override
  String get prReminderInputTomorrow => 'พรุ่งนี้|พรุ่งนี่';

  @override
  String get prReminderInputNextWeek => 'สัปดาห์หน้า|อาทิตย์หน้า';

  @override
  String get prReminderInputWeekdayLeadIns => '-';

  @override
  String get prReminderInputAt => 'ตอน|เวลา';

  @override
  String get prReminderInputClockMarkers => 'โมง|นาฬิกา';

  @override
  String get prReminderInputNoon => 'เที่ยง|เที่ยงวัน';

  @override
  String get prReminderInputMidnight => 'เที่ยงคืน';

  @override
  String get prReminderInputMorning => 'เช้า|ตอนเช้า';

  @override
  String get prReminderInputAfternoon => 'บ่าย|ตอนบ่าย';

  @override
  String get prReminderInputEvening => 'เย็น|ตอนเย็น|ค่ำ|ตอนค่ำ';

  @override
  String prReminderSetFor(String time) {
    return 'ตั้งการเตือนเมื่อ $time';
  }

  @override
  String get prReminderCancel => 'ยกเลิกการเตือน';

  @override
  String get prReminderCancelled => 'ยกเลิกการเตือนแล้ว';

  @override
  String prReminderFailed(String error) {
    return 'บันทึกการเตือนไม่ได้: $error';
  }

  @override
  String get prTitle => 'ชื่อ PR';

  @override
  String get reviewCommentHint =>
      'กดอนุมัติได้เลย หรือถ้าอยากเพิ่มเติม ให้เขียนความคิดเห็นหรือปฏิกิริยา…';

  @override
  String get nothingToPreview => 'ไม่มีอะไรให้ดูตัวอย่าง';

  @override
  String get previousMatch => 'รายการที่ตรงก่อนหน้า (⇧↵)';

  @override
  String get priorityReviewsDescription => 'รีวิวสำคัญและภาพรวมรีโพสิทอรี';

  @override
  String get prsCreated => 'PR ที่สร้าง';

  @override
  String get prsMerged => 'PR ที่รวม';

  @override
  String get publishToGithub => 'เผยแพร่ไปยัง GitHub';

  @override
  String get published => 'เผยแพร่แล้ว';

  @override
  String get pullRequestApproved => 'อนุมัติ pull request แล้ว';

  @override
  String get pullRequests => 'Pull request';

  @override
  String get questionLabel => 'คำถาม';

  @override
  String get queued => 'อยู่ในคิว';

  @override
  String get react => 'แสดงปฏิกิริยา';

  @override
  String get readerPreferences => 'ค่ากำหนดตัวอ่าน';

  @override
  String get reasoningEffort => 'ความพยายามในการคิด';

  @override
  String get recommendLabel => 'แนะนำ';

  @override
  String recordingFromDevice(String device) {
    return 'กำลังบันทึกจาก $device';
  }

  @override
  String get redownload => 'ดาวน์โหลดอีกครั้ง';

  @override
  String get redownloadEmbeddingModel => 'ดาวน์โหลดโมเดลฝังตัวอีกครั้งหรือไม่?';

  @override
  String get redownloadVoiceModel => 'ดาวน์โหลดโมเดลเสียงอีกครั้งหรือไม่?';

  @override
  String get refinePlan => 'ปรับแผน';

  @override
  String get refresh => 'รีเฟรช';

  @override
  String get refreshAll => 'รีเฟรชทั้งหมด';

  @override
  String get refreshAllFeeds => 'รีเฟรชฟีดทั้งหมด';

  @override
  String get reject => 'ปฏิเสธ';

  @override
  String get rejected => 'ถูกปฏิเสธ';

  @override
  String get reload => 'โหลดใหม่';

  @override
  String get remove => 'ลบออก';

  @override
  String get removeBookmark => 'ลบบุ๊กมาร์ก';

  @override
  String get removeEmbeddingModel => 'ลบโมเดลฝังตัวหรือไม่?';

  @override
  String get removeLogo => 'ลบโลโก้';

  @override
  String get removeRepoFromWorkspace => 'ลบรีโพสิทอรีออกจากเวิร์กสเปซหรือไม่?';

  @override
  String get removeVoiceModel => 'ลบโมเดลเสียงหรือไม่?';

  @override
  String get removed => 'ลบออกแล้ว';

  @override
  String get renamed => 'เปลี่ยนชื่อแล้ว';

  @override
  String get reopen => 'เปิดอีกครั้ง';

  @override
  String get resolve => 'ปิดแล้ว';

  @override
  String get replyEllipsis => 'ตอบกลับ…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name จะถูกลบออกจากเวิร์กสเปซนี้ ไฟล์ในเครื่องบนดิสก์จะไม่ถูกแตะต้อง';
  }

  @override
  String get repoNoAccessBadge => 'ไม่มีสิทธิ์เข้าถึง';

  @override
  String reposCount(int count) {
    return 'รีโพสิทอรี ($count)';
  }

  @override
  String get reposDescription =>
      'เช็กเอาต์ในเครื่องที่เวิร์กสเปซนี้กำหนดเป้าหมาย';

  @override
  String get repositories => 'รีโพสิทอรี';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count รีโพสิทอรี',
      one: 'รีโพสิทอรี 1 รายการ',
    );
    return 'เพิ่ม$_temp0ไม่ได้: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เพิ่ม $count รีโพสิทอรีแล้ว',
      one: 'เพิ่มรีโพสิทอรีแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'การตั้งค่ารีโพสิทอรี';

  @override
  String get repositoryName => 'ชื่อรีโพสิทอรี';

  @override
  String get requestChanges => 'ขอให้แก้ไข';

  @override
  String get requested => 'ขอแล้ว';

  @override
  String get requestedChanges => 'ขอให้แก้ไขแล้ว';

  @override
  String get requirements => 'ข้อกำหนด';

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get resolved => 'ปิดแล้ว';

  @override
  String get enclosedTerminalTitle => 'เทอร์มินัลที่หุ้ม';

  @override
  String get enclosedTerminalStart => 'เปิดเชลล์';

  @override
  String get enclosedTerminalStartHint =>
      'เชลล์นี้รันใน VM แบบใช้แล้วทิ้งของการสนทนานี้ จะบูตเมื่อคุณเปิด ไม่ใช่เมื่อแอปเริ่ม';

  @override
  String get terminalStreamReconnecting => 'สตรีมขาด — กำลังเชื่อมต่อใหม่…';

  @override
  String get terminalStreamError => 'ข้อผิดพลาดสตรีม:';

  @override
  String get terminalShellExited => 'เชลล์จบแล้ว';

  @override
  String get restartShell => 'รีสตาร์ทเชลล์';

  @override
  String get retry => 'ลองใหม่';

  @override
  String get review => 'รีวิว';

  @override
  String get reviewedByMe => 'รีวิวโดยฉัน';

  @override
  String get reviewers => 'ผู้รีวิว';

  @override
  String get roleLabel => 'บทบาท';

  @override
  String get ruleHint => 'กฎนโยบาย (รองรับ markdown)';

  @override
  String get ruleLabel => 'กฎ';

  @override
  String get running => 'กำลังรัน';

  @override
  String get runningLabel => 'กำลังรัน';

  @override
  String get runs => 'รัน';

  @override
  String get sandboxBackendNativeLabel => 'แซนด์บ็อกซ์เนทีฟ';

  @override
  String get sandboxBackendMicrovmLabel => 'VM ที่หุ้ม';

  @override
  String get sandboxBackendNoneLabel => 'ไม่แยก';

  @override
  String get sandboxLinuxInstall =>
      'แซนด์บ็อกซ์เนทีฟบน Linux/WSL2 ใช้ bubblewrap ติดตั้งด้วย:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'แซนด์บ็อกซ์เนทีฟมีในตัวบน macOS — ใช้ Apple Seatbelt (`sandbox-exec`) ไม่ต้องติดตั้ง';

  @override
  String get sandboxUnsupported =>
      'แซนด์บ็อกซ์เนทีฟยังไม่รองรับบนแพลตฟอร์มนี้ จะถอยไปใช้ \"ไม่แยก\"';

  @override
  String get sandboxingDisabledDescription =>
      'เอเจนต์รันบนโฮสต์โดยตรงพร้อม env เต็ม — ไม่แนะนำ';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'การเรียกเอเจนต์ทั้งหมดผ่าน $backend';
  }

  @override
  String get save => 'บันทึก';

  @override
  String get saveChanges => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get adapterArguments => 'อาร์กิวเมนต์เพิ่มเติม';

  @override
  String get adapterArgumentsHint => 'แฟล็ก CLI เพิ่มเติม (เช่น --yolo)';

  @override
  String get addVariable => 'เพิ่มตัวแปร';

  @override
  String get environmentVariables => 'ตัวแปรสภาพแวดล้อม';

  @override
  String get environmentVariablesDescription =>
      'ตัวแปรสภาพแวดล้อมที่กำหนดเองที่ส่งให้อะแดปเตอร์นี้ (เช่น คีย์ API) เก็บในพวงกุญแจ';

  @override
  String get variableKey => 'คีย์';

  @override
  String get variableValue => 'ค่า';

  @override
  String get savingEllipsis => 'กำลังบันทึก…';

  @override
  String get scopeDiffToCommits =>
      'จำกัด diff ตามคอมมิต — Shift-คลิกสำหรับช่วง';

  @override
  String get noPrsMatchSearch => 'ไม่มี pull request ที่ตรง';

  @override
  String get searchFactsHint => 'ค้นหาข้อเท็จจริง...';

  @override
  String get searchFonts => 'ค้นหาแบบอักษร…';

  @override
  String get searchGifs => 'ค้นหา GIF';

  @override
  String get searchGifsHint => 'ค้นหาใน KLIPY';

  @override
  String get searchInDiffHint => 'ค้นหาใน diff…';

  @override
  String get searchPlaceholder => 'ค้นหา…';

  @override
  String get searching => 'กำลังค้นหา…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วินาทีที่แล้ว',
      one: '1 วินาทีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'เลือกการสนทนา';

  @override
  String get selectLabel => 'เลือก';

  @override
  String get semanticSearch => 'ค้นหาเชิงความหมาย';

  @override
  String get send => 'ส่ง';

  @override
  String get sendFirstMessage => 'ส่งข้อความแรก';

  @override
  String get sendMessage => 'ส่งข้อความ';

  @override
  String setGithubLinkDescription(String name) {
    return 'ตั้งเจ้าของ GitHub และชื่อรีโพสิทอรีสำหรับ $name ใช้เพื่อแก้การอ้างอิง PR และ issue เช่น #123 ในเนื้อหา markdown';
  }

  @override
  String get setLabel => 'ตั้งค่า';

  @override
  String get settingsLabel => 'การตั้งค่า';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsLanguageDescription => 'เลือกภาษาของแอป';

  @override
  String get showNativeNotifications =>
      'แสดงการแจ้งเตือนของระบบสำหรับเหตุการณ์';

  @override
  String get signedIn => 'ลงชื่อเข้าใช้แล้ว';

  @override
  String signedInAs(String username) {
    return 'ลงชื่อเข้าใช้เป็น $username';
  }

  @override
  String get skillNameRequired => 'ต้องระบุชื่อสกิล';

  @override
  String skillSaved(String name) {
    return 'บันทึกสกิล \"$name\" แล้ว';
  }

  @override
  String get skillsSourcesTab => 'แหล่ง';

  @override
  String get skillsGroupWorkspace => 'เวิร์กสเปซ';

  @override
  String get skillsGroupRepositories => 'รีโพสิทอรี';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'สกิลนี้มาพร้อมกับ $repo จึงเปลี่ยนแปลงที่นั่น การรันทุกครั้งในเวิร์กสเปซนี้ใช้สกิลนี้ได้';
  }

  @override
  String get skillSourcesDisclaimer =>
      'สกิลติดตั้งจากรีโพสิทอรี GitHub ที่คุณเพิ่ม เมตาดาต้าของรีโพสิทอรีไม่น่าเชื่อถือ — การสแกนแอนติไวรัสคือสัญญาณความปลอดภัยที่แท้จริง';

  @override
  String get skillSourcesEmpty => 'ไม่มีรีโพสิทอรีสกิล';

  @override
  String get skillSourcesEmptyHint => 'เพิ่มรีโพสิทอรี GitHub เพื่อเรียกดูสกิล';

  @override
  String get skillSourceAdd => 'เพิ่มรีโพสิทอรี';

  @override
  String get skillSourceAddTitle => 'เพิ่มรีโพสิทอรีสกิล';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'ใส่ URL รีโพสิทอรี GitHub (https://github.com/owner/repo)';

  @override
  String skillSourceAdded(String repo) {
    return 'เพิ่มรีโพสิทอรี $repo แล้ว';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'เพิ่มรีโพสิทอรี $repo ไว้แล้ว';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'ลบรีโพสิทอรี $repo แล้ว';
  }

  @override
  String get skillSourceRemove => 'ลบออก';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'ลบ $repo หรือไม่?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'สกิลที่ติดตั้งแล้วยังอยู่ ลบเฉพาะแค็ตตาล็อกของรีโพสิทอรี';

  @override
  String get skillSourceNoSkills =>
      'ไม่พบสกิลในรีโพสิทอรีนี้ (สกิลคือไดเรกทอรีที่มี SKILL.md)';

  @override
  String get skillSourceRefresh => 'รีเฟรช';

  @override
  String get skillSourceInstalledBadge => 'ติดตั้งแล้ว';

  @override
  String get skillSourceUpdateBadge => 'มีอัปเดต';

  @override
  String get skillSourceSlugTaken => 'ชื่อนี้ถูกใช้แล้ว';

  @override
  String skillSourceFilesCount(num count) {
    return '$count ไฟล์';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'สกิลนี้ไม่มี README';

  @override
  String get skillSourceNoMatches => 'ไม่มีสกิลที่ตรงกับตัวกรอง';

  @override
  String get skillUpdateAction => 'อัปเดต';

  @override
  String get skillUninstallAction => 'ถอนการติดตั้ง';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'ถอนการติดตั้ง \"$slug\" หรือไม่?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'ถอนการติดตั้งสกิล \"$slug\" แล้ว';
  }

  @override
  String get skillFindingLine => 'บรรทัด';

  @override
  String get skillInstallAnywayOverride => 'เข้าใจความเสี่ยง — ติดตั้งต่อไป';

  @override
  String skillInstalled(String slug) {
    return 'ติดตั้งสกิล \"$slug\" แล้ว';
  }

  @override
  String get skillPreviewCapabilities => 'ความสามารถ';

  @override
  String get skillPreviewFindings => 'ข้อค้นพบ';

  @override
  String get skillPreviewGuardedActions => 'การกระทำที่ถูกคุม';

  @override
  String get skillPreviewLlmReviewed => 'รีวิวโดย LLM';

  @override
  String get skillPreviewNoCapabilities => 'ไม่ได้ประกาศความสามารถ';

  @override
  String get skillPreviewNoFindings => 'ไม่มีข้อค้นพบ';

  @override
  String get skillPreviewScanning => 'กำลังสแกนสกิล…';

  @override
  String get skillPreviewVerdictLabel => 'คำตัดสินการสแกน';

  @override
  String get skillPreviewVerdictPass => 'ผ่าน';

  @override
  String get skillPreviewVerdictQuarantine => 'กักกัน';

  @override
  String get skillPreviewVerdictWarn => 'คำเตือน';

  @override
  String get skillQuarantineWarning =>
      'สกิลนี้ถูกกักกันโดยตัวสแกน การติดตั้งจะรันโค้ดบนเครื่องคุณ ดำเนินการต่อเฉพาะเมื่อเชื่อแหล่งที่มาและตรวจข้อค้นพบแล้ว';

  @override
  String get skillNotScanned => 'ยังไม่ได้สแกน';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'ด้วยตนเอง';

  @override
  String get skillOriginRuntimeLocal => 'รันไทม์ในเครื่อง';

  @override
  String get skillRulesStale => 'การสแกนล้าสมัย';

  @override
  String get skillSaveAnywayOverride => 'เข้าใจความเสี่ยง — บันทึกต่อไป';

  @override
  String get skillSaveBlockedBody => 'เนื้อหาถูกบล็อกก่อนที่จะมีการเขียนใด ๆ';

  @override
  String get skillSaveBlockedTitle => 'การบันทึกถูกบล็อกโดยประตูสแกน';

  @override
  String get skillScanAction => 'สแกน';

  @override
  String get skillScanAll => 'สแกนทั้งหมด';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return 'ผ่าน $pass · คำเตือน $warn · กักกัน $quarantine';
  }

  @override
  String get skillStateDrifted => 'ถูกแก้ไขตั้งแต่ติดตั้ง';

  @override
  String get skillStateUnmanaged => 'ไม่ได้จัดการ';

  @override
  String get skillSeverityBlocked => 'ถูกบล็อก';

  @override
  String get skillSeverityWarn => 'คำเตือน';

  @override
  String get skillsInstalledTab => 'ติดตั้งแล้ว';

  @override
  String get skills => 'สกิล';

  @override
  String get skipAcceptRisk => 'ข้าม — ยอมรับความเสี่ยง';

  @override
  String get skipForNow => 'ข้ามตอนนี้';

  @override
  String get skipSandboxing => 'ข้ามแซนด์บ็อกซ์';

  @override
  String get skipSandboxingDialogContent =>
      'แน่ใจหรือไม่ว่าจะข้ามแซนด์บ็อกซ์? การดำเนินการนี้ให้เอเจนต์รันโค้ดบนระบบของคุณโดยไม่แยก';

  @override
  String get somethingWentWrong => 'เกิดข้อผิดพลาด';

  @override
  String sourceCount(int count) {
    return 'แหล่ง $count รายการ';
  }

  @override
  String sourceCountPlural(int count) {
    return 'แหล่ง $count รายการ';
  }

  @override
  String get splitDiff => 'Diff แยก (คู่ขนาน)';

  @override
  String get startLabel => 'เริ่ม';

  @override
  String get startOnAppLaunch => 'เริ่มเมื่อเปิดแอป';

  @override
  String get statusLabel => 'สถานะ';

  @override
  String get onboardingStepConnect => 'เชื่อมต่อ';

  @override
  String get onboardingStepWorkspace => 'เวิร์กสเปซ';

  @override
  String get onboardingStepSandbox => 'แซนด์บ็อกซ์';

  @override
  String get onboardingStepVoice => 'เสียง';

  @override
  String get stop => 'หยุด';

  @override
  String get stopped => 'หยุดแล้ว';

  @override
  String get success => 'สำเร็จ';

  @override
  String get successLabel => 'สำเร็จ';

  @override
  String get suggestion => 'ข้อเสนอแนะ';

  @override
  String get suggestLabel => 'เสนอ';

  @override
  String get superseded => 'ถูกแทนที่';

  @override
  String get systemDefault => 'ค่าเริ่มต้นของระบบ';

  @override
  String get systemFonts => 'แบบอักษรระบบ';

  @override
  String get systemPrompt => 'พรอมต์ระบบ';

  @override
  String get talkToControlCenter => 'คุยกับ Control Center';

  @override
  String get taskMentionSection => 'งาน';

  @override
  String get testLabel => 'ทดสอบ';

  @override
  String get theme => 'ธีม';

  @override
  String get themeDark => 'มืด';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeSystem => 'ระบบ';

  @override
  String get thisCannotBeUndone => 'เลิกทำไม่ได้';

  @override
  String get ticketLabel => 'ตั๋วงาน';

  @override
  String get titleLabel => 'ชื่อ';

  @override
  String get todayLabel => 'วันนี้';

  @override
  String get topic => 'หัวข้อ';

  @override
  String get topicHint => 'เช่น Tech Stack, Design System';

  @override
  String get totalRuns => 'รันทั้งหมด';

  @override
  String trackingParamsCount(int count) {
    return 'พารามิเตอร์ติดตาม $count รายการ';
  }

  @override
  String get typeCommandOrSearch => 'พิมพ์คำสั่งหรือค้นหา…';

  @override
  String get typography => 'ตัวอักษร';

  @override
  String get unavailable => 'ไม่พร้อมใช้';

  @override
  String get unifiedDiff => 'Diff รวม';

  @override
  String get unknownAuthor => 'ไม่ทราบผู้เขียน';

  @override
  String get updateLabel => 'อัปเดต';

  @override
  String get updateToken => 'อัปเดตโทเค็น';

  @override
  String updatedDaysAgo(int count) {
    return 'อัปเดตเมื่อ $count วันที่แล้ว';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'อัปเดตเมื่อ $count ชม. ที่แล้ว';
  }

  @override
  String get updatedJustNow => 'เพิ่งอัปเดต';

  @override
  String updatedMinutesAgo(int count) {
    return 'อัปเดตเมื่อ $count นาทีที่แล้ว';
  }

  @override
  String get useSandbox => 'ใช้แซนด์บ็อกซ์';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'เว้นว่างเพื่อใช้ User-Agent เริ่มต้นของแอป บางไซต์บล็อก User-Agent ที่ไม่ใช่เบราว์เซอร์';

  @override
  String get usingSystemDefaultMicrophone => 'ใช้ไมโครโฟนเริ่มต้นของระบบ';

  @override
  String get viewLabel => 'ดู';

  @override
  String get viewLogs => 'ดูบันทึก';

  @override
  String voiceInstallFailed(String error) {
    return 'ติดตั้งไม่สำเร็จ: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'ยังไม่ได้ติดตั้ง ดาวน์โหลดประมาณ 200 MB ครั้งเดียว รันบนอุปกรณ์ทั้งหมด';

  @override
  String get voiceModelNotInstalledLabel => 'ยังไม่ได้ติดตั้งโมเดลเสียง';

  @override
  String get voiceRedownloadBody =>
      'ไฟล์โมเดลที่มีอยู่จะถูกลบ และดาวน์โหลดไฟล์เก็บถาวรประมาณ 200 MB อีกครั้ง การถอดเสียงจะใช้ไม่ได้จนกว่าจะดาวน์โหลดเสร็จ';

  @override
  String get voiceRemoveBody =>
      'การถอดเสียงจะถูกปิดจนกว่าจะติดตั้งอีกครั้ง ติดตั้งใหม่ได้ทุกเมื่อ';

  @override
  String get voiceTranscription => 'การถอดเสียง';

  @override
  String get weakIsolationDescription =>
      'การแยกแบบอ่อน — ขอบเขตเนมสเปซเท่านั้น ไม่มีขอบเขตเคอร์เนล';

  @override
  String get whenOffServerStaysStopped =>
      'เมื่อปิด เซิร์ฟเวอร์จะหยุดอยู่จนกว่าคุณจะเริ่ม';

  @override
  String get speechModel => 'โมเดลการพูด';

  @override
  String get speechModelHint => 'ใช้สำหรับถอดเสียงการประชุมและไมค์ในช่องเขียน';

  @override
  String get voiceModelInstalled =>
      'ติดตั้งแล้ว ใช้ถอดเสียงการประชุมและปุ่มไมค์ในช่องเขียน';

  @override
  String get meetingMicSilentWarning =>
      'ไมค์ของคุณอาจปิดเสียง — คนอื่นกำลังพูดแต่ไม่มีอะไรเข้าไมโครโฟน';

  @override
  String get meetingSummaryPrivacyNotice =>
      'การบันทึกและถอดเสียงอยู่บนเครื่องนี้ สรุปเขียนโดยเอเจนต์ ดังนั้นหากใช้โมเดลคลาวด์ ถอดเสียงและบันทึกของคุณจะถูกส่งไปยังผู้ให้บริการนั้น';

  @override
  String get meetingTemplates => 'เทมเพลตบันทึกการประชุม';

  @override
  String get meetingTemplatesHint =>
      'กำหนดรูปแบบสรุป AI สำหรับการประชุมแต่ละประเภท เทมเพลตที่ใช้งานมีผลกับสรุปใหม่และที่รันใหม่';

  @override
  String get meetingTemplateActive => 'เทมเพลตที่ใช้งาน';

  @override
  String get meetingTemplateAdd => 'เพิ่มเทมเพลต';

  @override
  String get meetingTemplateNewTitle => 'เทมเพลตใหม่';

  @override
  String get meetingTemplateEditTitle => 'แก้ไขเทมเพลต';

  @override
  String get meetingTemplateNameLabel => 'ชื่อ';

  @override
  String get meetingTemplateNameHint => 'เช่น Sprint review';

  @override
  String get meetingTemplateInstructionsLabel => 'คำสั่ง';

  @override
  String get meetingTemplateInstructionsHint =>
      'AI ควรจัดโครงสร้างและเน้นบันทึกเหล่านี้อย่างไร?';

  @override
  String get agentAssistant => 'ผู้ช่วย';

  @override
  String get workingMemory => 'หน่วยความจำทำงาน';

  @override
  String get workspaceName => 'ชื่อเวิร์กสเปซ';

  @override
  String get workspaceScopedSkills => 'ไฟล์สกิลระดับเวิร์กสเปซที่แนบกับเอเจนต์';

  @override
  String get workspaces => 'เวิร์กสเปซ';

  @override
  String get conversationWorkingMemoryHint =>
      'บันทึก ข้อสังเกต และแผนที่การรันของการสนทนานี้เก็บไว้ระหว่างรอบ…';

  @override
  String get writeSkillContent => 'เขียนเนื้อหาสกิลที่นี่ (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ปีที่แล้ว',
      one: '1 ปีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'เมื่อวาน';

  @override
  String get focusModeStart => 'เริ่มเซสชันโฟกัส';

  @override
  String get focusModeConfigTitle => 'เริ่มเซสชันโฟกัส';

  @override
  String get focusModeGoalLabel => 'เป้าหมาย';

  @override
  String get focusModeGoalHint => 'คุณกำลังทำงานอะไร?';

  @override
  String get focusModeDurationLabel => 'ระยะเวลา';

  @override
  String get focusModeBlockNotifications => 'บล็อกการแจ้งเตือน';

  @override
  String get focusModeStartButton => 'เริ่ม';

  @override
  String get focusModeFloat => 'ย่อเป็นแถบ';

  @override
  String get dismiss => 'ปิด';

  @override
  String get acceptAndResolve => 'ยอมรับและปิด';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'คุณรีวิวมาแล้ว $minutes นาที — งานวิจัยชี้ว่าคุณภาพรีวิวอาจลดลงหลัง 60 นาที ลองพักสักครู่';
  }

  @override
  String get notificationSound => 'เสียงแจ้งเตือน';

  @override
  String get notificationSoundDescription =>
      'เสียงที่เล่นเมื่อแสดงการแจ้งเตือน';

  @override
  String get notificationSoundNone => 'ไม่มี';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Ping นุ่ม';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'กระดิ่ง';

  @override
  String get notificationSoundDeskBell => 'กระดิ่งโต๊ะ';

  @override
  String get notificationSoundMessageLanded => 'ข้อความเข้า';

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
  String get notificationSoundTest => 'ทดสอบ';

  @override
  String get notificationVolume => 'ระดับเสียง';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'ไม่มี PR โดย @$login ในเวิร์กสเปซนี้';
  }

  @override
  String get usersLabel => 'ผู้ใช้';

  @override
  String get mergePullRequest => 'รวม pull request';

  @override
  String get forceMergePullRequest => 'บังคับรวม pull request';

  @override
  String get bypassAndMerge => 'ข้ามกฎและรวม';

  @override
  String get resolveConflicts => 'แก้ไขความขัดแย้ง';

  @override
  String get reviewAgain => 'รีวิวอีกครั้ง';

  @override
  String get prRailActionsLabel => 'การดำเนินการของ pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'จะรวม $count คอมมิตเป็นคอมมิตเดียว',
      one: 'จะรวม 1 คอมมิตเป็นคอมมิตเดียว',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'รวม $head เข้ากับ $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return 'ดูแล้ว $viewed จาก $total ไฟล์';
  }

  @override
  String get closePullRequest => 'ปิด pull request';

  @override
  String get closePullRequestConfirm =>
      'แน่ใจหรือไม่ว่าต้องการปิด pull request นี้?';

  @override
  String get stackedPullRequests => 'Pull request ที่ซ้อนกัน';

  @override
  String partOfStack(int position, int total) {
    return 'เป็นส่วนของสแต็ก ($position จาก $total)';
  }

  @override
  String get createStack => 'สร้างสแต็ก';

  @override
  String get createStackDialogTitle => 'สร้างสแต็ก pull request';

  @override
  String createStackDialogBody(int count) {
    return 'pull request ทั้ง $count รายการจะถูกซ้อนจากล่างขึ้นบน:';
  }

  @override
  String get createStackInvalidSelection =>
      'เลือกอย่างน้อยสอง pull request จากรีโพสิทอรีเดียวกันเพื่อสร้างสแต็ก';

  @override
  String get createStackNotAChain =>
      'pull request ที่เลือกไม่ได้เป็นสายโซ่: สาขาฐานของแต่ละรายการต้องเป็นสาขาหัวของรายการก่อนหน้า';

  @override
  String get createStackAlreadyStacked =>
      'มี pull request ที่เลือกอย่างน้อยหนึ่งรายการอยู่ในสแต็กแล้ว';

  @override
  String get stackCreated => 'สร้างสแต็กแล้ว';

  @override
  String get stackCreationFailed => 'สร้างสแต็กไม่ได้';

  @override
  String get squashAndMerge => 'สควอชแล้วรวม';

  @override
  String get createMergeCommit => 'สร้างคอมมิตการรวม';

  @override
  String get rebaseAndMerge => 'รีเบสแล้วรวม';

  @override
  String get mergeMethod => 'วิธีการรวม';

  @override
  String get commitTitle => 'ชื่อคอมมิต';

  @override
  String get commitDescription => 'คำอธิบายคอมมิต';

  @override
  String get pullRequestMerged => 'รวม pull request แล้ว';

  @override
  String get pullRequestClosed => 'ปิด pull request แล้ว';

  @override
  String failedToMergePr(String error) {
    return 'รวมไม่ได้: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'ปิดไม่ได้: $error';
  }

  @override
  String get markReadyForReview => 'พร้อมรีวิว';

  @override
  String get markReadyForReviewConfirm =>
      'pull request นี้จะออกจากฉบับร่าง ผู้รีวิวจะได้รับแจ้ง การตรวจที่จำเป็นเริ่มกั้นการรวม และระบบอัตโนมัติที่เฝ้า PR ที่พร้อมจะทำงาน';

  @override
  String get convertToDraft => 'แปลงเป็นฉบับร่าง';

  @override
  String get convertToDraftConfirm =>
      'pull request นี้จะกลับเป็นฉบับร่าง คำขอรีวิวที่ค้างจะถูกยกเลิก และรวมไม่ได้จนกว่าจะทำเครื่องหมายว่าพร้อมอีกครั้ง';

  @override
  String get pullRequestMarkedReady =>
      'ทำเครื่องหมาย pull request ว่าพร้อมรีวิวแล้ว';

  @override
  String get pullRequestConvertedToDraft =>
      'แปลง pull request เป็นฉบับร่างแล้ว';

  @override
  String failedToMarkPrReady(String error) {
    return 'ทำเครื่องหมายว่าพร้อมรีวิวไม่ได้: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'แปลงเป็นฉบับร่างไม่ได้: $error';
  }

  @override
  String get checksFailing => 'การตรวจล้มเหลว';

  @override
  String get reviewsPending => 'มีรีวิวที่รออยู่';

  @override
  String get mergeConflictsWithBase => 'สาขานี้มีความขัดแย้งที่ต้องแก้';

  @override
  String get branchOutOfDateWithBase => 'สาขานี้ไม่ตรงกับสาขาฐาน';

  @override
  String get mergeBlockedByBranchProtection => 'การป้องกันสาขากั้นการรวมนี้';

  @override
  String get confirm => 'ยืนยัน';

  @override
  String get trustedSitesSectionTitle => 'ไซต์ที่เชื่อถือ';

  @override
  String get trustedSitesEmpty =>
      'ไม่มีไซต์ที่เชื่อถือ เพิ่มโดเมนเพื่อปิดการบล็อกบนโดเมนนั้น';

  @override
  String get addTrustedSite => 'เพิ่มไซต์ที่เชื่อถือ';

  @override
  String get removeTrustedSite => 'ลบออก';

  @override
  String get disableBlockingForThisSite => 'ปิดการบล็อกบนไซต์นี้';

  @override
  String get enableBlockingForThisSite => 'เปิดการบล็อกบนไซต์นี้';

  @override
  String get enterDomainHint => 'เช่น example.com';

  @override
  String get invalidDomain => 'ใส่โดเมนที่ถูกต้อง (เช่น example.com)';

  @override
  String get pageLoadTimedOut =>
      'โหลดหน้าหมดเวลา โหลดใหม่หรือเปิดในเบราว์เซอร์';

  @override
  String get pipelinesScreenTitle => 'ไปป์ไลน์';

  @override
  String get pipelinesScreenSubtitle =>
      'เวิร์กโฟลว์เอเจนต์หลายขั้นตอนแบบประกาศ';

  @override
  String get pipelinesRunPipeline => 'รันไปป์ไลน์';

  @override
  String get pipelineRunLauncherTitle => 'รันไปป์ไลน์';

  @override
  String get pipelineRunSubtitle => 'เลือกไปป์ไลน์แล้วกรอกอินพุตเพื่อเริ่มรัน';

  @override
  String get pipelineRunNoInputsBadge => 'ไม่มีอินพุต';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count อินพุต',
      one: '1 อินพุต',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'ไปป์ไลน์นี้ไม่รับอินพุต';

  @override
  String get pipelineRunSubmit => 'รันไปป์ไลน์';

  @override
  String get pipelineRunCouldNotStart => 'เริ่มรันไม่ได้';

  @override
  String pipelineRunStarted(String name) {
    return 'เริ่ม $name แล้ว';
  }

  @override
  String get pipelineRunEmptyTitle => 'ไม่มีไปป์ไลน์ที่พร้อมรัน';

  @override
  String get pipelineRunEmptyHint =>
      'เปิดใช้ไปป์ไลน์และเปิดการรันด้วยตนเองในตัวแก้ไขเพื่อเริ่มที่นี่';

  @override
  String get pipelineRunManagePipelines => 'จัดการไปป์ไลน์';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'การทำงานพร้อมกัน';

  @override
  String get pipelineRunSettingsMaxParallel => 'รันขนานสูงสุด';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'เว้นว่างเพื่อไม่จำกัด รันส่วนเกินจะรอในคิวและเริ่มเมื่อมีช่องว่าง';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'ไม่จำกัด';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'ใส่จำนวนเต็ม 1 ขึ้นไป หรือเว้นว่างเพื่อไม่จำกัด';

  @override
  String get pipelineRunSettingsCostCap => 'เพดานค่าใช้จ่ายต่อการรัน';

  @override
  String get pipelineRunSettingsCostCapHint => 'ไม่มีเพดาน';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'เป็นดอลลาร์ การรันที่ถึงเพดานนี้จะถูกพักไว้จนกว่าจะมีคนเพิ่มเพดาน เว้นว่างไว้หากไม่ต้องการเพดาน';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'ป้อนจำนวนที่มากกว่าศูนย์และไม่เกิน $ceiling หรือเว้นว่างไว้';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'อินพุต';

  @override
  String get pipelineRunSettingsAddInput => 'เพิ่มอินพุต';

  @override
  String get pipelineRunSettingsNoInputs => 'ยังไม่มีอินพุต';

  @override
  String get pipelineInputEditTitle => 'ฟิลด์อินพุต';

  @override
  String get pipelineInputKeyLabel => 'คีย์';

  @override
  String get pipelineInputKeyHelp =>
      'คีย์สถานะที่เก็บค่า (เช่น repo_full_name)';

  @override
  String get pipelineInputLabelLabel => 'ป้าย';

  @override
  String get pipelineInputTypeLabel => 'ชนิด';

  @override
  String get pipelineInputOptionsLabel => 'ตัวเลือก (คั่นด้วยจุลภาค)';

  @override
  String get pipelineInputDefaultLabel => 'ค่าเริ่มต้น';

  @override
  String get pipelineInputPlaceholderLabel => 'ข้อความตัวอย่าง';

  @override
  String get pipelineInputHelpLabel => 'ข้อความช่วยเหลือ';

  @override
  String get pipelineInputRequiredLabel => 'จำเป็น';

  @override
  String get pipelineInputTypeText => 'ข้อความ';

  @override
  String get pipelineInputTypeMultiline => 'ข้อความหลายบรรทัด';

  @override
  String get pipelineInputTypeNumber => 'ตัวเลข';

  @override
  String get pipelineInputTypeBoolean => 'สวิตช์';

  @override
  String get pipelineInputTypeSelect => 'เลือก';

  @override
  String get pipelineRunsEmpty => 'ยังไม่มีรันไปป์ไลน์';

  @override
  String get pipelineRunsEmptyHint => 'คลิก \'รันไปป์ไลน์\' เพื่อเริ่ม';

  @override
  String get pipelinesNoSteps => 'ยังไม่มีขั้นตอนที่บันทึก';

  @override
  String get pipelinesNoActiveWorkspace => 'เลือกเวิร์กสเปซเพื่อดูไปป์ไลน์';

  @override
  String pipelinesLoadError(String error) {
    return 'โหลดไปป์ไลน์ไม่ได้: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'เริ่มไปป์ไลน์ไม่ได้: $error';
  }

  @override
  String get pipelineStatusPending => 'รอดำเนินการ';

  @override
  String get pipelineStatusQueued => 'อยู่ในคิว';

  @override
  String get pipelineStatusRunning => 'กำลังรัน';

  @override
  String get pipelineStatusSuspended => 'ระงับ';

  @override
  String get pipelineStatusCompleted => 'เสร็จแล้ว';

  @override
  String get pipelineStatusFailed => 'ล้มเหลว';

  @override
  String get pipelineStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String get pipelineStatusSkipped => 'ข้ามแล้ว';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed จาก $total ขั้นตอน';
  }

  @override
  String get pipelineStepStarted => 'เริ่มแล้ว';

  @override
  String get pipelineStepFinished => 'จบแล้ว';

  @override
  String get pipelineStepDurationLabel => 'ระยะเวลา';

  @override
  String get pipelineStepError => 'ข้อผิดพลาด';

  @override
  String get pipelineStepInput => 'อินพุต';

  @override
  String get pipelineStepOutput => 'เอาต์พุต';

  @override
  String get pipelineStepNotExecuted => 'ยังไม่ได้รัน';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'ล้มเหลวที่ $step';
  }

  @override
  String get pipelineRunTriggerManual => 'ด้วยตนเอง';

  @override
  String get pipelineStepSkippedReason => 'ข้ามแล้ว';

  @override
  String get pipelineStepPriorAttempts => 'ครั้งก่อนหน้า';

  @override
  String get pipelineStepAttemptLabel => 'ครั้งที่ลอง';

  @override
  String pipelineStepAttemptN(int number) {
    return 'ครั้งที่ $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'ถูกขัดจังหวะ';

  @override
  String get pipelineRunColumnPipeline => 'ไปป์ไลน์';

  @override
  String get pipelineRunColumnDuration => 'ระยะเวลา';

  @override
  String get pipelineRunQueueNext => 'ถัดไป';

  @override
  String pipelineRunQueuePosition(int position) {
    return 'คิวที่ $position';
  }

  @override
  String get pipelineRunColumnStarted => 'เริ่มแล้ว';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'รันใหม่ $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'ครั้งที่ $number';
  }

  @override
  String get pipelineRunAttempts => 'ครั้งที่รัน';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'ครั้งที่ $number จาก $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'ครั้งล่าสุด';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'เริ่มครั้งแรก $time';
  }

  @override
  String get pipelineRunFilterAll => 'ทั้งหมด';

  @override
  String get pipelineRunFilterEmpty => 'ไม่มีรันที่ตรงกับตัวกรองนี้';

  @override
  String get relativeJustNow => 'เมื่อสักครู่';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาทีที่แล้ว',
      one: '1 นาทีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมงที่แล้ว',
      one: '1 ชั่วโมงที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วันที่แล้ว',
      one: '1 วันที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'ไปป์ไลน์';

  @override
  String get pipelinesTitle => 'ไปป์ไลน์';

  @override
  String get pipelinesSubtitle =>
      'ตัวแก้ไขแบบลากแล้ววางสำหรับไปป์ไลน์ที่เชื่อมการรันเอเจนต์ การตรวจสอบ และการอนุมัติเข้าด้วยกัน';

  @override
  String get pipelinesNew => 'ไปป์ไลน์ใหม่';

  @override
  String get pipelinesEmpty => 'ยังไม่มีไปป์ไลน์ สร้างหนึ่งรายการเพื่อเริ่มต้น';

  @override
  String get pipelineBuiltInBadge => 'ในตัว';

  @override
  String get pipelineDuplicate => 'ทำสำเนา';

  @override
  String pipelineCopyName(String name) {
    return '$name (สำเนา)';
  }

  @override
  String get pipelineMoreActions => 'การกระทำเพิ่มเติม';

  @override
  String get pipelineReadOnlyNotice =>
      'ไปป์ไลน์ในตัวเป็นแบบอ่านอย่างเดียว ทำสำเนาอันนี้เพื่อแก้ไข';

  @override
  String get pipelineAlwaysOn =>
      'เปิดตลอดเวลา ฟีเจอร์อื่นขึ้นอยู่กับไปป์ไลน์นี้';

  @override
  String get pipelineTriggerLabel => 'ตัวกระตุ้น';

  @override
  String get pipelineDeleteConfirmTitle => 'ลบไปป์ไลน์หรือไม่?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'ลบไปป์ไลน์ $name หรือไม่? เลิกทำไม่ได้';
  }

  @override
  String get pipelineEditorSubtitle =>
      'ลากชนิดโหนดจากแถบข้างลงบนแคนวาส แล้วต่อเข้าด้วยกัน';

  @override
  String get unsavedChanges => 'มีการเปลี่ยนแปลงที่ยังไม่บันทึก';

  @override
  String get nodeLibraryTitle => 'คลังโหนด';

  @override
  String get nodeLibraryHint => 'ลากรายการใดก็ได้ลงบนแคนวาสเพื่อเพิ่มโหนด';

  @override
  String get editorEmptyCanvas => 'ลากโหนดจากคลังเพื่อเริ่ม';

  @override
  String get pipelineWhenThisHappens => 'เมื่อสิ่งนี้เกิดขึ้น';

  @override
  String get pipelineDoThis => 'ทำสิ่งนี้';

  @override
  String get pipelineTidyUp => 'จัดเลย์เอาต์ให้เป็นระเบียบ';

  @override
  String get pipelineEditorHint =>
      'ลากขั้นตอนเพื่อจัดวาง · ลากจุดจับเพื่อเชื่อมต่อ';

  @override
  String get pipelineRemoveConnection => 'ลบการเชื่อมต่อ';

  @override
  String get pipelineDragToConnect => 'ลากเพื่อเชื่อมต่อ';

  @override
  String get pipelineNewDefaultName => 'ไปป์ไลน์ใหม่';

  @override
  String get nodeCategoryTriggers => 'ทริกเกอร์';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'เพิ่มทริกเกอร์';

  @override
  String get nodeConfigTitle => 'การตั้งค่าโหนด';

  @override
  String get nodeConfigLabel => 'ป้าย';

  @override
  String get nodeSectionSubPipeline => 'ไปป์ไลน์ย่อย';

  @override
  String get nodeConfigCallPipeline => 'ไปป์ไลน์ที่จะรัน';

  @override
  String get nodeConfigCallPipelineHint => 'เลือกไปป์ไลน์…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'ขั้นตอนนี้ต้องมีไปป์ไลน์ที่จะรัน';

  @override
  String get nodeConfigCallNoPipeline => 'ยังไม่ได้เลือกไปป์ไลน์';

  @override
  String get nodeConfigCallInputsHelp =>
      'ค่าเริ่มต้นที่ส่งให้ไปป์ไลน์ที่เรียก พิมพ์ค่า หรือพิมพ์ตัวยึดในวงเล็บปีกกาคู่เพื่อส่งค่าหนึ่งจากการรันนี้ ตัวยึดที่อยู่โดยลำพังจะส่งค่าโดยไม่เปลี่ยนแปลง รายการจึงยังเป็นรายการ ค่าเหล่านี้มีความสำคัญกว่าคีย์อินพุตที่มีชื่อเดียวกัน';

  @override
  String get nodeConfigCallInputName => 'ชื่ออินพุต';

  @override
  String get nodeConfigCallInputValue => 'ค่า';

  @override
  String get pipelineNodeSectionPrompt => 'พรอมต์';

  @override
  String get pipelineAgentsSection => 'เอเจนต์';

  @override
  String get pipelineAgentsNoneLinked =>
      'ยังไม่ได้ลิงก์โหนดเอเจนต์ ลากจากพอร์ตของโหนดเอเจนต์ไปยังขอบล่างของโหนดนี้เพื่อลิงก์';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'รันด้วย: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault => 'โมเดลเริ่มต้นของเวิร์กสเปซ';

  @override
  String get pipelineAgentModelUnsetDefault => 'โมเดลเริ่มต้นของเวิร์กสเปซ';

  @override
  String get pipelineAgentModelUnsetLinked => 'โมเดลของเอเจนต์ที่ลิงก์';

  @override
  String get pipelineAgentSkillsAllShort => 'ทุกสกิล';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สกิล',
      one: '1 สกิล',
      zero: 'ไม่มีสกิล',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'กำหนดที่นี่';

  @override
  String get pipelineAgentDefineHereHelp =>
      'ใช้ซ้อนกับโหนดเอเจนต์ที่ลิงก์: พรอมต์ของโหนดนี้อยู่หลังของโหนดเหล่านั้น โมเดลของโหนดนี้มีผลก่อน และสกิลของโหนดนี้จะถูกเพิ่มเข้าไป';

  @override
  String get pipelineAgentsNotAnAgent => 'ไม่ใช่โหนดเอเจนต์ของไปป์ไลน์นี้';

  @override
  String get pipelineAgentsMoveUp => 'เลื่อนขึ้น';

  @override
  String get pipelineAgentsMoveDown => 'เลื่อนลง';

  @override
  String get pipelineAgentsOpen => 'แสดงโหนด';

  @override
  String get pipelineAgentsUnlink => 'เลิกลิงก์';

  @override
  String get pipelineAgentNodeTitle => 'เอเจนต์';

  @override
  String get pipelineAgentEyebrow => 'เอเจนต์';

  @override
  String get pipelineAgentDragToLink => 'ลากไปยังโหนดเพื่อลิงก์เอเจนต์นี้';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'โหนดเอเจนต์ $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'ลิงก์กับ';

  @override
  String get pipelineAgentUsedByNone => 'ยังไม่มีโหนดใดรันเอเจนต์นี้';

  @override
  String get pipelineAgentName => 'ชื่อ';

  @override
  String get pipelineAgentNameHint => 'ผู้รีวิว';

  @override
  String get pipelineAgentPrompt => 'คำสั่ง';

  @override
  String get pipelineAgentPromptHelp =>
      'เอเจนต์เป็นใครและทำงานอย่างไร ข้อความนี้อยู่ก่อนพรอมต์ของทุกโหนดที่รันเอเจนต์นี้';

  @override
  String get pipelineAgentPromptHint =>
      'คุณรีวิว PR เพื่อความถูกต้องและความปลอดภัย';

  @override
  String get pipelineAgentModel => 'โมเดล';

  @override
  String get pipelineAgentSkills => 'สกิล';

  @override
  String get pipelineAgentSkillsAll => 'ให้ทุกสกิล';

  @override
  String get pipelineAgentSkillsAllHelp => 'รวมสกิลที่เพิ่มในภายหลังด้วย';

  @override
  String get pipelineAgentSkillsSearch => 'ค้นหาสกิล';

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
      other: '$selectedString จาก $totalString ที่เลือก',
      one: '$selectedString จาก 1 ที่เลือก',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'เลือกทั้งหมด';

  @override
  String get pipelineAgentSkillsSelectNone => 'ไม่เลือกเลย';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'เวิร์กสเปซ';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'ยังไม่ได้ติดตั้งสกิลของเวิร์กสเปซ';

  @override
  String get pipelineAgentSkillsMissingGroup => 'ไม่มีให้ใช้แล้ว';

  @override
  String get pipelineIssueAgentMissing =>
      'โหนดนี้รันเอเจนต์แต่ไม่ได้ระบุชื่อ ลิงก์โหนดเอเจนต์หรือกำหนดเอเจนต์ที่นี่';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'ลิงก์ “$name” ซึ่งไม่ใช่โหนดเอเจนต์ของไปป์ไลน์นี้';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'โหนดเอเจนต์นี้ไม่ได้กำหนดอะไรเลย ใส่คำสั่ง โมเดล หรือสกิลให้ด้วย';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'ไม่มีโหนดใดรันเอเจนต์นี้ ลิงก์กับโหนดที่รันเอเจนต์ หรือลบออก';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'โหนดนี้ไม่รันเอเจนต์ จึงลิงก์หรือกำหนดเอเจนต์ไม่ได้';

  @override
  String get pipelineIssueAgentNodeWired =>
      'โหนดเอเจนต์ไม่เคยรันในโฟลว์ ให้ลิงก์กับอินพุตเอเจนต์ของโหนดแทนการเชื่อมสาย';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” ไม่ใช่การอ้างอิงสกิล';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'เลือกโมเดลและผู้ให้บริการพร้อมกัน';

  @override
  String get pipelineIssueError => 'ข้อผิดพลาด';

  @override
  String get pipelineIssueWarning => 'คำเตือน';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count โหนดที่ต้องแก้ไข',
      one: '1 โหนดที่ต้องแก้ไข',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count โหนดที่ต้องตรวจสอบ',
      one: '1 โหนดที่ต้องตรวจสอบ',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (ไม่พร้อมใช้งาน)';
  }

  @override
  String get modelFieldLabel => 'โมเดล';

  @override
  String get nodeSectionGoal => 'งบประมาณและนิยาม';

  @override
  String get nodeSectionData => 'อินพุตและเอาต์พุต';

  @override
  String get nodeSectionFlow => 'การเริ่มทำงาน';

  @override
  String get nodeSectionFailure => 'หมดเวลาและลองใหม่';

  @override
  String get nodeSectionOutputRules => 'กฎเอาต์พุต';

  @override
  String get nodeSectionRetention => 'การเก็บรักษา';

  @override
  String get nodeSectionFilter => 'ตัวกรอง';

  @override
  String get triggerSectionTiming => 'การกำหนดเวลา';

  @override
  String get triggerSectionEndpoint => 'เอนด์พอยต์';

  @override
  String nodeSectionSetCount(int count) {
    return 'ตั้งค่าแล้ว $count';
  }

  @override
  String get nodeConfigStartWhen => 'เริ่มทำงานเมื่อ';

  @override
  String get nodeConfigStartWhenAny =>
      'ขั้นตอนที่เชื่อมเข้ามาขั้นใดขั้นหนึ่งเสร็จสิ้น';

  @override
  String get nodeConfigStartWhenAll =>
      'ขั้นตอนที่เชื่อมเข้ามาทุกขั้นเสร็จสิ้นแล้ว';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'เปิดโดย $node';
  }

  @override
  String get nodeConfigRoomHint => 'เลือกสเปซ…';

  @override
  String get nodeConfigRoomHelp =>
      'เอเจนต์ของโหนดนี้ทำงานที่ไหน: สเปซที่โหนด Open conversation เปิดไว้สำหรับการรัน หรือสเปซที่มีอยู่แล้ว.';

  @override
  String get nodeConfigRoomMissing =>
      'โหนดนี้ต้องใช้สเปซ เพิ่มโหนด Open conversation ไว้ก่อนหน้า หรือเลือกสเปซที่มีอยู่แล้ว';

  @override
  String get nodeSectionNotification => 'การแจ้งเตือน';

  @override
  String get nodeConfigNotifyTitle => 'ชื่อเรื่อง';

  @override
  String get nodeConfigNotifyTitleHint => 'ไปป์ไลน์เสร็จสมบูรณ์';

  @override
  String get nodeConfigNotifyMessage => 'ข้อความ';

  @override
  String get nodeSectionLoop => 'ลูป';

  @override
  String get nodeConfigLoopList => 'รายการที่จะวนซ้ำ';

  @override
  String get nodeConfigLoopListHelp =>
      'คีย์สถานะที่เก็บรายการ โหนดจะรันเอเจนต์หนึ่งครั้งต่อหนึ่งรายการ';

  @override
  String get nodeConfigLoopItem => 'ชื่อของรายการ';

  @override
  String get nodeConfigLoopItemHelp =>
      'ชื่อที่แต่ละรายการใช้ในพรอมต์ ในรูปตัวยึดวงเล็บปีกกาคู่ เว้นว่างไว้เพื่อใช้ item';

  @override
  String get nodeConfigInputKeys => 'คีย์อินพุต (คั่นด้วยจุลภาค)';

  @override
  String get nodeConfigInputKeysHelp =>
      'คีย์สถานะที่โหนดนี้ใช้ สำหรับแทนที่ตัวยึดในพรอมต์';

  @override
  String get nodeConfigRepos => 'รีโพสิทอรีที่จะโคลน';

  @override
  String get nodeConfigReposHelp =>
      'รีโพสิทอรีที่ถูกโคลนและจัดทำดัชนีโค้ดเมื่อโหนดนี้เริ่มการสนทนา การเลือกทุกรีโพสิทอรีจะโคลนทั้งหมด (ค่าเริ่มต้น)';

  @override
  String get nodeConfigRepoBranchHint => 'สาขา (ค่าเริ่มต้น)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'สาขาที่แต่ละเช็กเอาต์ถูกตัดออก เว้นว่างเพื่อใช้สาขาเริ่มต้นของรีโพสิทอรี — worktree ยังได้สาขาของตัวเอง ดังนั้นคอมมิตของเอเจนต์จะไม่ลงสาขานี้';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'คงรายการไดนามิกไว้: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'เปิดการสนทนาในนั้น';

  @override
  String get nodeConfigCreateConversationHelp =>
      'ปิดไว้เมื่อมีโหนดเอเจนต์ตามมาหลายตัว — แต่ละตัวเปิดสตรีมชื่อของตัวเอง เปิดเมื่อมีโหนดเอเจนต์ตามมาตัวเดียว เพื่อไม่ให้ห้องแสดงการสนทนาไม่มีชื่อข้าง ๆ';

  @override
  String get nodeConfigConversationTitle => 'ชื่อการสนทนา';

  @override
  String get nodeConfigConversationTitleHelp =>
      'ตั้งชื่อโหนดเอเจนต์ด้านล่างให้เหมือนกัน แล้วทั้งคู่ทำงานในสตรีมเดียว ค่าเริ่มต้นคือป้ายของโหนด';

  @override
  String get nodeConfigSpaceName => 'ชื่อสเปซ';

  @override
  String get nodeConfigSpaceNameHelp =>
      'ชื่อห้องที่โหนดนี้เปิด รองรับตัวยึดสถานะแบบเดียวกับพรอมต์ เว้นว่างเพื่อใช้ป้ายของโหนด';

  @override
  String get nodeConfigSpaceNameHint => 'Review of pr_number';

  @override
  String get nodeConfigStreamTitle => 'ชื่อการสนทนา';

  @override
  String get nodeConfigStreamTitleHelp =>
      'สตรีมที่มีชื่อที่เอเจนต์ของโหนดนี้ทำงานในห้อง รองรับตัวยึดสถานะแบบเดียวกับพรอมต์ เว้นว่างแล้วเทิร์นจะไปที่การสนทนาประจำของห้อง ที่ซึ่งการกระจายจะสลับเอเจนต์ทุกตัว';

  @override
  String get nodeConfigConversationTitleHint => 'Architecture analysis';

  @override
  String get nodeConfigOutputKey => 'คีย์เอาต์พุต';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'ขั้นตอนถัดไปจะอ่านค่านี้เป็น $reference.';
  }

  @override
  String get variableInsert => 'แทรกตัวแปร';

  @override
  String get variableNoMatch => 'ไม่มีตัวแปรที่ตรงกัน';

  @override
  String get variableSourceStep => 'เอาต์พุตของขั้นตอน';

  @override
  String get variableSourceInput => 'อินพุตของการรัน';

  @override
  String get variableSourceTrigger => 'ทริกเกอร์';

  @override
  String get variableSourceRun => 'ทุกการรัน';

  @override
  String get variableSourceLoop => 'ลูปนี้';

  @override
  String variableFromStep(String step) {
    return 'เขียนโดยขั้นตอน $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'ส่งโดยทริกเกอร์ $trigger';
  }

  @override
  String get variableFromTriggerAny => 'ส่งโดยทริกเกอร์';

  @override
  String variableFromInput(String input) {
    return 'อินพุตของการรัน $input กรอกเมื่อรันด้วยตนเอง';
  }

  @override
  String get variableFromRun => 'ตั้งค่าในทุกการรัน';

  @override
  String get variableFromLoop => 'รายการที่ลูปนี้กำลังประมวลผล';

  @override
  String get variableMayBeMissing =>
      'ไม่ใช่ทุกการรันที่มีค่านี้ เมื่อไม่มีจะอ่านเป็นค่าว่าง.';

  @override
  String get variableUnknown =>
      'ไม่มีขั้นตอนก่อนหน้าให้ค่านี้ อ่านเป็นค่าว่าง.';

  @override
  String get variableUnverified =>
      'ไม่ได้ระบุไว้สำหรับขั้นตอนนี้ จะอ่านเป็นค่าว่าง เว้นแต่ทริกเกอร์จะส่งค่านี้มา.';

  @override
  String variableNotUpstream(String step) {
    return 'ขั้นตอน $step เขียนค่านี้ แต่ไม่ได้ทำงานก่อนขั้นตอนนี้ เชื่อมขั้นตอนนั้นไว้ก่อนหน้า.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'ใช้งานที่นี่ไม่ได้: $names';
  }

  @override
  String get variableTypeText => 'ข้อความ';

  @override
  String get variableTypeNumber => 'ตัวเลข';

  @override
  String get variableTypeBoolean => 'จริงหรือเท็จ';

  @override
  String get variableTypeList => 'รายการ';

  @override
  String get variableTypeObject => 'ออบเจกต์';

  @override
  String get nodeConfigPrompt => 'เทมเพลตพรอมต์';

  @override
  String get nodeConfigPromptHelp =>
      'ใช้ตัวยึดวงเล็บปีกกาคู่เพื่อดึงค่าจากสถานะตอนรัน';

  @override
  String get nodeConfigScript => 'สคริปต์ Bash';

  @override
  String get nodeConfigScriptHelp =>
      'รันด้วย bash -c ในแซนด์บ็อกซ์ของระบบปฏิบัติการ GH_TOKEN และ GITHUB_TOKEN มีโทเค็นแบบอ่านอย่างเดียวสำหรับรีโพที่ลิงก์ไว้ ตัวยึดจะถูกใส่เครื่องหมายคำพูดและแทนที่ก่อนรัน';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'คีย์เส้นทางจาก $source';
  }

  @override
  String get conditionSectionTitle => 'เงื่อนไข';

  @override
  String get conditionMode => 'โหมด';

  @override
  String get conditionModeFilesAny => 'มีไฟล์อยู่ — อย่างใดอย่างหนึ่ง';

  @override
  String get conditionModeFilesAll => 'มีไฟล์อยู่ — ทั้งหมด';

  @override
  String get conditionModeComparison => 'การเปรียบเทียบ';

  @override
  String get conditionModeSwitch => 'สวิตช์';

  @override
  String get conditionFilePaths => 'พาธไฟล์';

  @override
  String get conditionFilePathsAnyHelp =>
      'พาธละบรรทัด สัมพันธ์กับไดเรกทอรีฐาน ส่ง true เมื่อมีอย่างน้อยหนึ่งรายการ';

  @override
  String get conditionFilePathsAllHelp =>
      'พาธละบรรทัด สัมพันธ์กับไดเรกทอรีฐาน ส่ง true เมื่อมีครบทั้งหมด';

  @override
  String get conditionBaseKey => 'คีย์ไดเรกทอรีฐาน';

  @override
  String get conditionBaseKeyHelp =>
      'คีย์สถานะที่เก็บไดเรกทอรีที่พาธอ้างอิง (ค่าเริ่มต้น repo_local_path)';

  @override
  String get conditionRecursive => 'ค้นหาในไดเรกทอรีย่อย';

  @override
  String get conditionNegate => 'กลับค่า: ส่ง true เมื่อไม่มี';

  @override
  String get conditionLeft => 'ค่าซ้าย';

  @override
  String get conditionOperator => 'ตัวดำเนินการ';

  @override
  String get conditionRight => 'ค่าขวา';

  @override
  String get conditionSwitchKey => 'สวิตช์ตามคีย์สถานะ';

  @override
  String get conditionCases => 'กรณี (คั่นด้วยจุลภาค)';

  @override
  String get conditionCasesHelp => 'คีย์เส้นทางที่จับคู่กับค่า ตามลำดับ';

  @override
  String get conditionDefaultCase => 'กรณีเริ่มต้น';

  @override
  String get triggerManualHelp => 'แสดงในหน้ารันและเริ่มด้วยตนเอง';

  @override
  String get triggerKindSchedule => 'ตามตารางเวลา';

  @override
  String get triggerScheduleExprLabel => 'ตารางเวลา (cron หรือ every:seconds)';

  @override
  String get triggerTimezoneLabel => 'เขตเวลา (ไม่บังคับ)';

  @override
  String get triggerCatchUpLabel => 'เมื่อพลาดรัน';

  @override
  String get triggerCatchUpRunOnce => 'รันครั้งเดียว';

  @override
  String get triggerCatchUpSkip => 'ข้าม';

  @override
  String get syncHealthTitle => 'สุขภาพการซิงค์';

  @override
  String get syncHealthNeverSynced => 'ยังไม่ได้ซิงค์';

  @override
  String get syncOutcomeOk => 'ซิงค์แล้ว';

  @override
  String get syncOutcomeFailed => 'ล้มเหลว';

  @override
  String get syncOutcomeSkipped => 'ข้ามแล้ว';

  @override
  String syncHealthFailedStreak(int count) {
    return 'ล้มเหลวติดต่อกัน $count ครั้ง';
  }

  @override
  String get triggerWebhookHelp =>
      'สร้าง URL webhook ที่ลงนาม ระบบภายนอก POST ไปที่นั่นเพื่อเริ่มไปป์ไลน์นี้';

  @override
  String get triggerWebhookPathLabel => 'เส้นทางเว็บฮุค';

  @override
  String get triggerMatchStatusLabel => 'เฉพาะเมื่อสถานะคือ';

  @override
  String get triggerSummaryNone => 'ไม่มีทริกเกอร์';

  @override
  String triggerEverySeconds(int seconds) {
    return 'ทุก $seconds วินาที';
  }

  @override
  String get triggerEventManual => 'รันด้วยตนเอง';

  @override
  String get triggerEventSchedule => 'ตารางเวลา';

  @override
  String get triggerEventPrStatusChanged => 'สถานะ PR เปลี่ยน';

  @override
  String get triggerEventExternalPr => 'เปิด PR ภายนอก';

  @override
  String get triggerEventPrPublished => 'เผยแพร่ PR';

  @override
  String get triggerEventPrMerged => 'รวม PR แล้ว';

  @override
  String get triggerEventRepoAdded => 'เพิ่มรีโพสิทอรี';

  @override
  String get triggerEventCodeGraphWatch => 'ไฟล์เปลี่ยน';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์ที่เปลี่ยน',
      one: '1 ไฟล์ที่เปลี่ยน',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return 'อีก $count รายการ';
  }

  @override
  String get pipelineRunCauseRescan => 'เปลี่ยนบนดิสก์';

  @override
  String get pipelineRunCauseInitial => 'ดัชนีแรกของเช็กเอาต์นี้';

  @override
  String get triggerEventMessageReceived => 'ได้รับข้อความ';

  @override
  String get triggerEventTicketCompleted => 'ตั๋วงานเสร็จ';

  @override
  String get triggerEventTicketFailed => 'ตั๋วงานล้มเหลว';

  @override
  String get triggerEventTicketCancelled => 'ตั๋วงานถูกยกเลิก';

  @override
  String get triggerEventBudgetCrossed => 'ข้ามเกณฑ์งบประมาณ';

  @override
  String get nodeLibrarySearchHint => 'ค้นหาโหนด';

  @override
  String get nodeLibraryNoMatches => 'ไม่มีโหนดที่ตรง';

  @override
  String get nodeCategoryFlow => 'โฟลว์และตรรกะ';

  @override
  String get nodeCategoryPr => 'รีวิว PR';

  @override
  String get nodeCategoryAgents => 'เอเจนต์';

  @override
  String get nodeCategoryMessaging => 'ข้อความ';

  @override
  String get nodeCategoryCode => 'โค้ด';

  @override
  String get triggerDisabledTag => 'ปิด';

  @override
  String get pipelineInputTypeRepo => 'รีโพสิทอรี';

  @override
  String get pipelineRunNoRepos => 'ยังไม่มีรีโพสิทอรีในเวิร์กสเปซนี้';

  @override
  String get ticketingProvider => 'ผู้ให้บริการตั๋วงาน';

  @override
  String get connectGitHubAndTicketing =>
      'เชื่อมต่อโฮสต์โค้ดเพื่อให้ Control Center อ่าน pull request, issue และรีวิวของคุณ ข้อมูลรับรองอยู่ที่เซิร์ฟเวอร์ ไม่ใช่เครื่องนี้';

  @override
  String get triggerEventTicketAssigned => 'มอบหมายตั๋วงาน';

  @override
  String get triggerEventTicketCreated => 'สร้างตั๋วงานแล้ว';

  @override
  String get triggerEventTicketStatusChanged => 'สถานะตั๋วงานเปลี่ยน';

  @override
  String get triggerEventMeetingRecordingStopped => 'หยุดการบันทึกประชุม';

  @override
  String get triggerEventSkillUpdated => 'อัปเดตสกิลแล้ว';

  @override
  String get triggerEventSpaceDeleted => 'สเปซถูกลบ';

  @override
  String get triggerEventSpaceArchived => 'สเปซถูกเก็บถาวร';

  @override
  String get triggerEventSpaceProvisioningChanged => 'การจัดเตรียมสเปซเปลี่ยน';

  @override
  String get triggerEventPrHeadChanged => 'head ของ PR เปลี่ยน';

  @override
  String get triggerEventEnvironmentStatusChanged => 'สถานะสภาพแวดล้อมเปลี่ยน';

  @override
  String get triggerEventEnvironmentReady => 'สภาพแวดล้อมพร้อม';

  @override
  String get triggerEventEnvironmentDestroyed => 'สภาพแวดล้อมถูกทำลาย';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'โพรเซสของสภาพแวดล้อมจบการทำงาน';

  @override
  String get triggerExternalPrHelp =>
      'คำขอพุลที่เปิดบนโฮสต์โค้ด ไม่ใช่จาก Control Center';

  @override
  String get triggerPrPublishedHelp =>
      'คำขอพุลที่เปิดจาก Control Center หรือโดยเอเจนต์';

  @override
  String get triggerPrStatusChangedHelp =>
      'ถูกรวม ปิด เปิด เปิดใหม่ หรืออนุมัติ กรองตามสถานะในตัวตรวจสอบ';

  @override
  String get triggerPrMergedHelp =>
      'เฉพาะเมื่อคำขอพุลถูกรวม ไม่ใช่เมื่อปิดหรือเปิดใหม่';

  @override
  String get triggerRepoAddedHelp => 'ที่เก็บถูกเชื่อมกับพื้นที่ทำงานนี้';

  @override
  String get triggerCodeGraphWatchHelp =>
      'ไฟล์ในที่เก็บที่เชื่อมอยู่เปลี่ยนบนดิสก์';

  @override
  String get triggerMessageReceivedHelp => 'ข้อความใหม่มาถึงในสเปซ';

  @override
  String get triggerTicketCreatedHelp => 'ตั๋วถูกสร้างในพื้นที่ทำงานนี้';

  @override
  String get triggerTicketStatusChangedHelp => 'ตั๋วย้ายระหว่างสถานะ';

  @override
  String get triggerTicketCompletedHelp => 'ตั๋วเสร็จสมบูรณ์';

  @override
  String get triggerTicketFailedHelp =>
      'การรันเอเจนต์ล้มเหลว และตั๋วถูกทำเครื่องหมายว่าล้มเหลว';

  @override
  String get triggerTicketCancelledHelp => 'ตั๋วถูกยกเลิกและจะไม่ต่อ';

  @override
  String get triggerBudgetCrossedHelp => 'เกินขีดจำกัดการใช้จ่ายของเวิร์กสเปซ';

  @override
  String get triggerTicketAssignedHelp =>
      'ตั๋วถูกมอบหมายให้บุคคล เอเจนต์ หรือทีม';

  @override
  String get triggerMeetingRecordingStoppedHelp => 'การบันทึกการประชุมสิ้นสุด';

  @override
  String get triggerSkillUpdatedHelp => 'สกิลถูกติดตั้งหรืออัปเดต';

  @override
  String get triggerSpaceDeletedHelp => 'สเปซสนทนาถูกลบ';

  @override
  String get triggerSpaceArchivedHelp => 'สเปซสนทนาถูกเก็บถาวร';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'การจัดเตรียม worktree ของสเปซเริ่มต้น เสร็จสิ้น หรือล้มเหลว';

  @override
  String get triggerPrHeadChangedHelp =>
      'มีการพุชคอมมิตใหม่ไปยังพูลรีเควสต์ที่เปิดอยู่';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'สภาพแวดล้อมของสเปซเปลี่ยนเป็นสถานะใหม่';

  @override
  String get triggerEnvironmentReadyHelp =>
      'สภาพแวดล้อมของสเปซเริ่มทำงานแล้วและใช้งานได้';

  @override
  String get triggerEnvironmentDestroyedHelp => 'สภาพแวดล้อมของสเปซถูกรื้อถอน';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'โพรเซสที่สภาพแวดล้อมรันอยู่จบการทำงาน';

  @override
  String get navTickets => 'ตั๋วงาน';

  @override
  String get ticketsTitle => 'ตั๋วงาน';

  @override
  String get newTicket => 'ตั๋วงานใหม่';

  @override
  String get noTicketsYet => 'ยังไม่มีตั๋วงาน';

  @override
  String get addCollaborator => 'เพิ่มผู้ร่วมงาน';

  @override
  String get noCollaborators => 'ยังไม่มีผู้ร่วมงาน';

  @override
  String get linkedPullRequests => 'Pull request ที่ลิงก์';

  @override
  String get noLinkedPullRequests => 'ยังไม่มี pull request ที่ลิงก์';

  @override
  String get stopAgent => 'หยุดเอเจนต์';

  @override
  String get ticketProperties => 'คุณสมบัติ';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt => 'เลือกตั๋วงานเพื่อดูรายละเอียด';

  @override
  String get unassigned => 'ยังไม่มอบหมาย';

  @override
  String get ticketStatusBacklog => 'งานค้าง';

  @override
  String get ticketStatusOpen => 'สิ่งที่ต้องทำ';

  @override
  String get ticketStatusInProgress => 'กำลังดำเนินการ';

  @override
  String get ticketStatusInReview => 'กำลังรีวิว';

  @override
  String get ticketStatusDone => 'เสร็จแล้ว';

  @override
  String get ticketStatusBlocked => 'ถูกบล็อก';

  @override
  String get ticketStatusFailed => 'ล้มเหลว';

  @override
  String get ticketStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String get notificationTicketAssigned => 'มอบหมายตั๋วงานแล้ว';

  @override
  String get notificationTicketStatusChanged => 'สถานะตั๋วงานเปลี่ยน';

  @override
  String get priority => 'ลำดับความสำคัญ';

  @override
  String get status => 'สถานะ';

  @override
  String get assignee => 'ผู้รับมอบหมาย';

  @override
  String get labels => 'ป้ายกำกับ';

  @override
  String get noLabelsYet => 'ยังไม่มีป้ายกำกับ';

  @override
  String get clearLabels => 'ล้างป้ายกำกับ';

  @override
  String get pipelineStepAgentActivity => 'กิจกรรมของเอเจนต์';

  @override
  String get runStatusCompleted => 'เสร็จแล้ว';

  @override
  String get runStatusQueued => 'อยู่ในคิว';

  @override
  String get ticketDescription => 'คำอธิบาย';

  @override
  String get ticketPriorityNone => 'ไม่มี';

  @override
  String get ticketPriorityUrgent => 'เร่งด่วน';

  @override
  String get ticketPriorityHigh => 'สูง';

  @override
  String get ticketPriorityMedium => 'ปานกลาง';

  @override
  String get ticketPriorityLow => 'ต่ำ';

  @override
  String get ticketViewList => 'รายการ';

  @override
  String get ticketViewBoard => 'บอร์ด';

  @override
  String get ticketTitlePlaceholder => 'ชื่อ issue';

  @override
  String get ticketDescriptionPlaceholder => 'เพิ่มคำอธิบาย…';

  @override
  String get createMore => 'สร้างเพิ่ม';

  @override
  String selectedCount(int count) {
    return 'เลือกแล้ว $count รายการ';
  }

  @override
  String get clearSelection => 'ล้างการเลือก';

  @override
  String get bulkDeleteTitle => 'ลบตั๋วงาน';

  @override
  String bulkDeleteMessage(int count) {
    return 'ลบตั๋วงานที่เลือก $count รายการหรือไม่? เลิกทำไม่ได้';
  }

  @override
  String get assignTo => 'มอบหมายให้…';

  @override
  String get notificationsTitle => 'การแจ้งเตือน';

  @override
  String get notificationsTooltip => 'การแจ้งเตือน';

  @override
  String get notificationsEmpty => 'คุณตามทันหมดแล้ว';

  @override
  String notificationsUnreadCount(int count) {
    return 'ยังไม่อ่าน $count รายการ';
  }

  @override
  String get notificationsMarkRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get notificationsMarkUnread => 'ทำเครื่องหมายว่ายังไม่อ่าน';

  @override
  String get notificationsEntryActions => 'การกระทำของการแจ้งเตือน';

  @override
  String get markAllRead => 'ทำเครื่องหมายทั้งหมดว่าอ่านแล้ว';

  @override
  String get noWorkspace => 'ไม่มีเวิร์กสเปซ';

  @override
  String get selectWorkspace => 'เลือกเวิร์กสเปซ';

  @override
  String get navMemory => 'หน่วยความจำ';

  @override
  String get memoryTabFacts => 'ข้อเท็จจริง';

  @override
  String get memoryTabPolicies => 'นโยบาย';

  @override
  String get memoryGraphShowFacts => 'แสดงข้อเท็จจริง';

  @override
  String get memoryGraphHideFacts => 'ซ่อนข้อเท็จจริง';

  @override
  String get memoryGraphExpandAll => 'ขยายข้อเท็จจริงทั้งหมด';

  @override
  String get memoryGraphCollapseAll => 'ยุบข้อเท็จจริงทั้งหมด';

  @override
  String get memoryTabGraph => 'กราฟความรู้';

  @override
  String get memoryNoWorkspace => 'เลือกเวิร์กสเปซเพื่อดูหน่วยความจำ';

  @override
  String get searchArticles => 'ค้นหาบทความ';

  @override
  String get filterAll => 'ทั้งหมด';

  @override
  String get filterUnread => 'ยังไม่อ่าน';

  @override
  String get filterSaved => 'ที่บันทึก';

  @override
  String get saveArticle => 'บันทึกบทความ';

  @override
  String get removeFromSaved => 'ลบออกจากที่บันทึก';

  @override
  String get filterBySource => 'กรองตามแหล่ง';

  @override
  String get viewAsList => 'มุมมองรายการ';

  @override
  String get viewAsGrid => 'มุมมองตาราง';

  @override
  String get noMatchingArticles => 'ไม่มีบทความที่ตรง';

  @override
  String get noMatchingArticlesBody => 'ลองค้นหาหรือตัวกรองแหล่งอื่น';

  @override
  String get allCaughtUp => 'ตามทันหมดแล้ว';

  @override
  String get allCaughtUpBody => 'ไม่มีบทความที่ยังไม่อ่าน — กลับมาดูภายหลัง';

  @override
  String get openArticlesInAppDescription =>
      'เปิดลิงก์ในตัวอ่านในตัวแทนเบราว์เซอร์เริ่มต้น';

  @override
  String get blockAdsTrackersDescription =>
      'ตัดโฆษณา ตัวติดตาม และแบนเนอร์คุกกี้ออกจากบทความที่เปิดในตัวอ่าน';

  @override
  String get agentQuestionHeader => 'คำถามสำหรับคุณ';

  @override
  String get agentQuestionAnsweredLabel => 'ตอบแล้ว';

  @override
  String get agentQuestionFreeformHint => 'พิมพ์คำตอบของคุณ…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'คำถาม $index จาก $count';
  }

  @override
  String get agentQuestionSkip => 'ข้าม';

  @override
  String get agentQuestionSkippedLabel => 'ข้ามแล้ว';

  @override
  String get agentQuestionTimedOutLabel => 'หมดเวลา';

  @override
  String get agentQuestionTimeLeft => 'เวลาที่เหลือในการตอบ';

  @override
  String get agentQuestionFreeformOptionHint => 'อธิบายด้วยคำของคุณเอง…';

  @override
  String get reviewRequested => 'ขอรีวิวแล้ว';

  @override
  String get noRepositoriesConfigured => 'ยังไม่ได้ตั้งค่ารีโพสิทอรี';

  @override
  String openedAgo(String age) {
    return 'เปิดเมื่อ $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author เปิด pull request นี้';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คอมมิต',
      one: '1 คอมมิต',
    );
    return '$author เปิด pull request นี้พร้อม $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor ขอรีวิวจาก $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor ลบคำขอรีวิวสำหรับ $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor ขอรีวิวจาก $requested และลบคำขอรีวิวสำหรับ $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ป้าย',
      one: 'ป้าย',
    );
    return '$actor เพิ่ม$_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ป้าย',
      one: 'ป้าย',
    );
    return '$actor ลบ$_temp0 $labels';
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
      other: 'ป้าย',
      one: 'ป้าย',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'ป้าย',
      one: 'ป้าย',
    );
    return '$actor เพิ่ม$_temp0 $added และลบ$_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author คอมมิตแล้ว';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คอมมิต',
      one: '1 คอมมิต',
    );
    return '$author พุช $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author อนุมัติการเปลี่ยนแปลงเหล่านี้';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author ขอให้แก้ไข';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ความคิดเห็น',
      one: '1 ความคิดเห็น',
    );
    return '$author อนุมัติการเปลี่ยนแปลงเหล่านี้ พร้อม $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ความคิดเห็น',
      one: '1 ความคิดเห็น',
    );
    return '$author ขอให้แก้ไข พร้อม $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ความคิดเห็น',
      one: '1 ความคิดเห็น',
    );
    return '$author รีวิวแล้ว พร้อม $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author รีวิวแล้ว';
  }

  @override
  String get prTimelineSomeone => 'ใครบางคน';

  @override
  String get prHiddenCommentAbuse =>
      'ความคิดเห็นนี้ถูกทำเครื่องหมายว่าเป็นการละเมิด';

  @override
  String get prHiddenCommentOffTopic =>
      'ความคิดเห็นนี้ถูกทำเครื่องหมายว่าไม่เกี่ยวข้องกับหัวข้อ';

  @override
  String get prHiddenCommentOutdated =>
      'ความคิดเห็นนี้ถูกทำเครื่องหมายว่าล้าสมัยแล้ว';

  @override
  String get prHiddenCommentResolved =>
      'ความคิดเห็นนี้ถูกทำเครื่องหมายว่าแก้ไขแล้ว';

  @override
  String get prHiddenCommentDuplicate =>
      'ความคิดเห็นนี้ถูกทำเครื่องหมายว่าซ้ำกัน';

  @override
  String get prHiddenCommentSpam => 'ความคิดเห็นนี้ถูกทำเครื่องหมายว่าเป็นสแปม';

  @override
  String get prHiddenCommentLowQuality =>
      'ความคิดเห็นนี้ถูกทำเครื่องหมายว่าเป็นคุณภาพต่ำ';

  @override
  String get prHiddenCommentOther =>
      'ความคิดเห็นนี้ถูกทำเครื่องหมายว่าซ่อนไว้แล้ว';

  @override
  String get prHiddenCommentShow => 'แสดงความคิดเห็น';

  @override
  String get prHiddenCommentHide => 'ซ่อนความคิดเห็น';

  @override
  String updatedAgo(String age) {
    return 'อัปเดตเมื่อ $age';
  }

  @override
  String get checksPassing => 'การตรวจผ่าน';

  @override
  String get checksRunning => 'กำลังตรวจ';

  @override
  String get needsYourReview => 'ต้องรีวิวจากคุณ';

  @override
  String get checks => 'การตรวจ';

  @override
  String get noReviewersAssigned => 'ยังไม่ได้มอบหมายผู้รีวิว';

  @override
  String get noAssignees => 'ไม่มีผู้รับมอบหมาย';

  @override
  String get loadingEllipsis => 'กำลังโหลด…';

  @override
  String get loadingChecks => 'กำลังโหลดการตรวจ…';

  @override
  String get noChecksYet => 'ยังไม่มีการตรวจที่รัน';

  @override
  String get noChangesToReview => 'ไม่มีการเปลี่ยนแปลงให้ตรวจ';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ล้มเหลว $count รายการ',
      one: 'ล้มเหลว 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังทำงาน $count รายการ',
      one: 'กำลังทำงาน 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้าม $count รายการ',
      one: 'ข้าม 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยกเลิก $count รายการ',
      one: 'ยกเลิก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เป็นกลาง $count รายการ',
      one: 'เป็นกลาง 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผ่าน $count รายการ',
      one: 'ผ่าน 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'เปิดการตรวจทั้งหมด';

  @override
  String get prChecksFixWithAgent => 'แก้ทั้งหมดด้วยเอเจนต์';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีการตรวจที่ล้มเหลวอีก $count รายการ',
      one: 'มีการตรวจที่ล้มเหลวอีก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'หมดเวลา';

  @override
  String get prCheckConclusionActionRequired => 'ต้องดำเนินการ';

  @override
  String get prCheckRerun => 'รันใหม่';

  @override
  String prCheckRerunNamed(String name) {
    return 'รันใหม่ $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'รันใหม่ $name ไม่ได้';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'รันใหม่การตรวจนี้จากตรงนี้ไม่ได้ ทำได้เฉพาะงาน GitHub Actions ที่ล้มเหลวหรือถูกยกเลิกของคอมมิตล่าสุด';

  @override
  String get prCheckRerunForbidden =>
      'GitHub ไม่อนุญาตให้รันใหม่ คุณต้องมีสิทธิ์เขียนในรีโพสิทอรี และ GitHub App ต้องมีสิทธิ์อ่านและเขียนสำหรับ Actions';

  @override
  String get showMore => 'แสดงเพิ่ม';

  @override
  String get showLess => 'แสดงน้อยลง';

  @override
  String get backToPullRequests => 'กลับไปที่ pull request';

  @override
  String get pullRequestNotFound => 'ไม่พบ pull request';

  @override
  String get pullRequestNotFoundBody => 'อาจถูกรวม ปิด หรือย้ายแล้ว';

  @override
  String get couldntLoadPullRequest => 'โหลด pull request นี้ไม่ได้';

  @override
  String get showDetails => 'แสดงรายละเอียด';

  @override
  String get noDescriptionProvided => 'ไม่มีคำอธิบาย';

  @override
  String get factsHint => 'ข้อเท็จจริงจะปรากฏที่นี่เมื่อเอเจนต์เรียนรู้';

  @override
  String get noFactsMatch => 'ไม่มีข้อเท็จจริงที่ตรงกับการค้นหา';

  @override
  String get memoryLoadError => 'โหลดหน่วยความจำไม่ได้';

  @override
  String get sortRecent => 'ล่าสุด';

  @override
  String get sortConfidence => 'ความมั่นใจ';

  @override
  String get confidenceTooltip =>
      'เอเจนต์มั่นใจแค่ไหนว่าข้อเท็จจริงนี้จริง จาก 0 ถึง 100%';

  @override
  String get supersededTooltip => 'ข้อเท็จจริงใหม่กว่าได้แทนที่รายการนี้แล้ว';

  @override
  String get domain => 'โดเมน';

  @override
  String get fitToView => 'พอดีกับมุมมอง';

  @override
  String get project => 'โปรเจกต์';

  @override
  String get newProject => 'โปรเจกต์ใหม่';

  @override
  String get editProject => 'แก้ไขโปรเจกต์';

  @override
  String get deleteProject => 'ลบโปรเจกต์';

  @override
  String get noProject => 'ไม่มีโปรเจกต์';

  @override
  String get allTickets => 'ตั๋วงานทั้งหมด';

  @override
  String get projectNamePlaceholder => 'ชื่อโปรเจกต์';

  @override
  String get projectDescriptionPlaceholder => 'คำอธิบาย (ไม่บังคับ)';

  @override
  String get projectColorLabel => 'สี';

  @override
  String get noProjectsYet => 'ยังไม่มีโปรเจกต์';

  @override
  String get projectTicketsEmpty => 'ยังไม่มีตั๋วงานในโปรเจกต์นี้';

  @override
  String get createProject => 'สร้างโปรเจกต์';

  @override
  String projectProgress(int done, int total) {
    return 'เสร็จ $done จาก $total';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'ลบ \"$name\" หรือไม่? ตั๋วงานจะถูกเก็บไว้และนำออกจากโปรเจกต์';
  }

  @override
  String get projectStatusActive => 'ใช้งานอยู่';

  @override
  String get projectStatusCompleted => 'เสร็จแล้ว';

  @override
  String get projectStatusArchived => 'เก็บถาวรแล้ว';

  @override
  String get markProjectCompleted => 'ทำเครื่องหมายว่าเสร็จ';

  @override
  String get markProjectActive => 'ทำเครื่องหมายว่าใช้งาน';

  @override
  String get archiveProject => 'เก็บถาวร';

  @override
  String get restoreProject => 'กู้คืน';

  @override
  String get relations => 'ความสัมพันธ์';

  @override
  String get relateTo => 'เชื่อมโยงกับ';

  @override
  String get relationSubIssueOf => 'ประเด็นย่อยของ…';

  @override
  String get relationParentOf => 'แม่ของ…';

  @override
  String get relationBlockedBy => 'ถูกบล็อกโดย…';

  @override
  String get relationBlocking => 'กำลังบล็อก…';

  @override
  String get relationRelatedTo => 'เกี่ยวข้องกับ…';

  @override
  String get relationDuplicateOf => 'ซ้ำกับ…';

  @override
  String get relationGroupParent => 'แม่';

  @override
  String get relationGroupSubIssues => 'ประเด็นย่อย';

  @override
  String get relationGroupBlockedBy => 'ถูกบล็อกโดย';

  @override
  String get relationGroupBlocking => 'กำลังบล็อก';

  @override
  String get relationGroupRelated => 'เกี่ยวข้อง';

  @override
  String get relationGroupDuplicateOf => 'ซ้ำกับ';

  @override
  String get relationGroupDuplicatedBy => 'ถูกทำซ้ำโดย';

  @override
  String get copyId => 'คัดลอก ID';

  @override
  String get ticketIdCopied => 'คัดลอก ID ตั๋วงานแล้ว';

  @override
  String get searchTicketsHint => 'ค้นหาตั๋วงาน…';

  @override
  String get noMatchingTickets => 'ไม่มีตั๋วงานที่ตรง';

  @override
  String get clearAll => 'ล้างทั้งหมด';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR',
      one: '1 PR',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos รีโพสิทอรี',
      one: '1 รีโพสิทอรี',
    );
    return '$_temp0 รอการรีวิวของคุณใน $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'เปลี่ยนชื่อเวิร์กสเปซและเปลี่ยนเครื่องหมาย — เลือกด้านซ้ายเพื่อแก้ไข';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos รีโพสิทอรี',
      one: '1 รีโพสิทอรี',
      zero: 'ไม่มีรีโพสิทอรี',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members สมาชิก',
      one: '1 สมาชิก',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'สมาชิก';

  @override
  String get identity => 'ตัวตน';

  @override
  String get uploadImage => 'อัปโหลดรูป';

  @override
  String get failedToSaveLogo =>
      'บันทึกรูปโลโก้ไม่สำเร็จ ตรวจว่าแอปอ่านไฟล์ที่เลือกได้';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG หรือ GIF สูงสุด 2 MB ไม่เช่นนั้นจะใช้ตัวอักษรแรกของเวิร์กสเปซ';

  @override
  String get workspaceNameFieldHelp => 'แสดงในตัวสลับ เบรดครัมบ์ และทุกหน้าจอ';

  @override
  String get dangerZone => 'โซนอันตราย';

  @override
  String get deleteThisWorkspace => 'ลบเวิร์กสเปซนี้';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'ลบ $name การเชื่อมต่อรีโพสิทอรี เอเจนต์ และหน่วยความจำอย่างถาวร เลิกทำไม่ได้';
  }

  @override
  String get discard => 'ทิ้ง';

  @override
  String discardChangesQuestion(String name) {
    return 'ทิ้งการเปลี่ยนแปลงที่ยังไม่บันทึกของ $name หรือไม่?';
  }

  @override
  String get workspaceUpdated => 'อัปเดตเวิร์กสเปซแล้ว';

  @override
  String get editTitle => 'แก้ไขชื่อ';

  @override
  String get editDescription => 'แก้ไขคำอธิบาย';

  @override
  String get addDescription => 'เพิ่มคำอธิบาย';

  @override
  String get prTitlePlaceholder => 'ชื่อเรื่อง';

  @override
  String get prBodyPlaceholder => 'ใส่คำอธิบาย';

  @override
  String get write => 'เขียน';

  @override
  String get overview => 'ภาพรวม';

  @override
  String get noFilesChanged => 'ไม่มีไฟล์ที่เปลี่ยน';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'ตัวอย่าง';

  @override
  String get imageDiffModeTwoUp => 'เทียบคู่';

  @override
  String get imageDiffModeSwipe => 'ปัด';

  @override
  String get imageDiffModeDifference => 'ส่วนต่าง';

  @override
  String imageDiffChangedPercent(String percent) {
    return 'เปลี่ยน $percent%';
  }

  @override
  String get imageDiffPictures => 'รูปภาพ';

  @override
  String get imageDiffSource => 'ต้นฉบับ';

  @override
  String get imageDiffDeleted => 'ลบแล้ว';

  @override
  String get imageDiffAdded => 'เพิ่มแล้ว';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'ก: ${width}px | ส: ${height}px';
  }

  @override
  String get outdated => 'ล้าสมัย';

  @override
  String get outdatedComments => 'ความคิดเห็นที่ล้าสมัย';

  @override
  String outdatedCountLabel(int count) {
    return 'ล้าสมัย $count';
  }

  @override
  String get prTemplateLabel => 'เทมเพลต';

  @override
  String get prTemplateDefault => 'ค่าเริ่มต้น';

  @override
  String get addReviewers => 'เพิ่มผู้รีวิว';

  @override
  String get reRequestReview => 'ขอรีวิวอีกครั้ง';

  @override
  String reRequestReviewFor(String label) {
    return 'ขอรีวิวอีกครั้งจาก $label';
  }

  @override
  String get addAssignees => 'เพิ่มผู้รับมอบหมาย';

  @override
  String get addLabels => 'เพิ่มป้ายกำกับ';

  @override
  String get searchLabels => 'ค้นหาป้ายกำกับ…';

  @override
  String get noMatchingLabels => 'ไม่มีป้ายกำกับที่ตรงกัน';

  @override
  String removeLabel(String label) {
    return 'นำ $label ออก';
  }

  @override
  String get searchUsers => 'ค้นหาคน…';

  @override
  String get searchReviewers => 'ค้นหาคนและทีม…';

  @override
  String get usersSectionLabel => 'คน';

  @override
  String get userStatusBusy => 'ไม่ว่าง';

  @override
  String get teamsSectionLabel => 'ทีม';

  @override
  String get suggestedReviewers => 'ผู้รีวิวที่แนะนำ';

  @override
  String get noMatchingUsers => 'ไม่มีคนที่ตรง';

  @override
  String get noMatchingReviewers => 'ไม่พบรายการ';

  @override
  String get requiredByCodeOwners => 'จำเป็นตาม code owners';

  @override
  String get reviewRequestedWhenReady =>
      'ขอรีวิวเมื่อทำเครื่องหมายว่าพร้อมรีวิว';

  @override
  String get codeOwnerOfFile => 'คุณเป็น code owner ของไฟล์นี้';

  @override
  String get prFilterOwnedFilesOnly => 'เฉพาะไฟล์ที่ฉันเป็น code owner';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'ผ่าน $login';
  }

  @override
  String get team => 'ทีม';

  @override
  String get markdownBold => 'ตัวหนา';

  @override
  String get markdownItalic => 'ตัวเอียง';

  @override
  String get markdownHeading => 'หัวเรื่อง';

  @override
  String get markdownBulletList => 'รายการหัวข้อย่อย';

  @override
  String get markdownChecklist => 'รายการตรวจ';

  @override
  String get markdownCode => 'โค้ด';

  @override
  String get markdownLink => 'ลิงก์';

  @override
  String get markdownQuote => 'คำพูด';

  @override
  String get markdownTabIndentHint =>
      'ที่นี่ Tab ใช้สำหรับเยื้องข้อความ กด Esc แล้วกด Tab เพื่อไปยังตัวควบคุมถัดไป';

  @override
  String get messageAuthorYou => 'คุณ';

  @override
  String systemMessageLabel(String content) {
    return 'ระบบ: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'ลองอัปโหลด $name อีกครั้ง';
  }

  @override
  String selectItemNamed(String name) {
    return 'เลือก $name';
  }

  @override
  String get linkPullRequest => 'เชื่อม pull request';

  @override
  String get addRelation => 'เพิ่มความสัมพันธ์';

  @override
  String get playbackPosition => 'ตำแหน่งการเล่น';

  @override
  String get prNewChangesRefreshDiff => 'มีการเปลี่ยนแปลงใหม่ — รีเฟรช diff';

  @override
  String get notificationsDeliverySchedule => 'กำหนดการส่ง';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'การแจ้งเตือนที่ไม่เร่งด่วนจะถูกรวมและส่งอย่างไร';

  @override
  String get notificationsDeliveryRealtime => 'เรียลไทม์';

  @override
  String get notificationsDeliveryEvery2Hours => 'ทุก 2 ชั่วโมง';

  @override
  String get notificationsDeliveryDailyDigest => 'สรุปรายวัน';

  @override
  String get notificationsQuietHours => 'ชั่วโมงเงียบ';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'ระงับการแจ้งเตือนที่ไม่เร่งด่วนระหว่าง $start–$end';
  }

  @override
  String get notificationsQuietHoursOff =>
      'การแจ้งเตือนที่ไม่เร่งด่วนจะส่งได้ตลอดเวลา';

  @override
  String get toolCalls => 'การเรียกใช้เครื่องมือ';

  @override
  String get markdownSupported => 'รองรับ Markdown';

  @override
  String get markdownAttachImages => 'คลิกเพื่อเพิ่มรูป';

  @override
  String failedToUpdateTitle(String error) {
    return 'อัปเดตชื่อไม่ได้: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'อัปเดตคำอธิบายไม่ได้: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'อัปเดตผู้รีวิวไม่ได้: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'อัปเดตผู้รับมอบหมายไม่ได้: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'อัปเดตป้ายกำกับไม่สำเร็จ: $error';
  }

  @override
  String get discardChangesConfirm => 'ทิ้งการเปลี่ยนแปลงหรือไม่?';

  @override
  String get newPr => 'PR ใหม่';

  @override
  String get openPullRequest => 'เปิด pull request';

  @override
  String get composePrSubtitle =>
      'จากสาขาที่คุณพุชแล้ว — ไม่มีเอเจนต์หรือตั๋วงานเกี่ยวข้อง';

  @override
  String get createAsDraft => 'สร้างเป็นฉบับร่าง';

  @override
  String get composePrPickBranches =>
      'เลือกสาขาฐานและสาขาเปรียบเทียบเพื่อดูตัวอย่างการเปลี่ยนแปลง';

  @override
  String get composePrNothingToCompare =>
      'ไม่มีการเปลี่ยนแปลงระหว่างสาขาเหล่านี้';

  @override
  String get repository => 'รีโพสิทอรี';

  @override
  String get baseBranchLabel => 'ฐาน';

  @override
  String get compareBranchLabel => 'เปรียบเทียบ';

  @override
  String get selectBranch => 'เลือกสาขา';

  @override
  String get navMeetings => 'การประชุม';

  @override
  String get meetingsNoWorkspace => 'เลือกเวิร์กสเปซเพื่อดูการประชุม';

  @override
  String get meetingsEmpty => 'ยังไม่มีการประชุม';

  @override
  String get meetingsEmptyHint =>
      'บันทึกการประชุมครั้งแรก — เสียงอยู่บนอุปกรณ์นี้ และเอเจนต์จะแปลงเป็นโน้ต การตัดสินใจ และรายการดำเนินการ';

  @override
  String get meetingNotesHint => 'จดโน้ตสั้นๆ — เอเจนต์จะขยายหลังการประชุม';

  @override
  String get meetingSpeakerMe => 'คุณ';

  @override
  String get meetingStatusRecording => 'กำลังบันทึก';

  @override
  String get meetingStatusPaused => 'หยุดชั่วคราว';

  @override
  String get meetingStatusProcessing => 'กำลังประมวลผล';

  @override
  String get meetingStatusDone => 'เสร็จแล้ว';

  @override
  String get meetingStatusFailed => 'ล้มเหลว';

  @override
  String get meetingsSubtitle =>
      'บันทึกและถอดเสียงบนอุปกรณ์นี้ แล้วสรุปโดยเอเจนต์';

  @override
  String get meetingsRecordMeeting => 'บันทึกการประชุม';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังประมวลผล $count รายการ',
      one: 'กำลังประมวลผล 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'เปิดการบันทึก';

  @override
  String get meetingTemplateShort => 'เทมเพลต';

  @override
  String get meetingsFilterAll => 'ทั้งหมด';

  @override
  String get meetingsFilterDone => 'เสร็จแล้ว';

  @override
  String get meetingsFilterProcessing => 'กำลังประมวลผล';

  @override
  String get meetingsSearchHint => 'กรองตามชื่อ คน แอป…';

  @override
  String get meetingsBucketToday => 'วันนี้';

  @override
  String get meetingsBucketYesterday => 'เมื่อวาน';

  @override
  String get meetingsBucketEarlierThisWeek => 'ต้นสัปดาห์นี้';

  @override
  String get meetingsBucketLastWeek => 'สัปดาห์ที่แล้ว';

  @override
  String get meetingsBucketOlder => 'เก่ากว่านั้น';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การตัดสินใจ',
      one: '1 การตัดสินใจ',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return 'รายการดำเนินการ $done / $total';
  }

  @override
  String get meetingsTranscribing => 'กำลังถอดเสียงและสรุป…';

  @override
  String get meetingsOpenAction => 'เปิด';

  @override
  String get meetingsStopProcessing => 'หยุด';

  @override
  String get meetingsStillTranscribing =>
      'ยังถอดเสียงอยู่ — สรุปจะปรากฏเมื่อเสร็จ';

  @override
  String get meetingsNoMatch => 'ไม่มีการประชุมที่ตรง';

  @override
  String get meetingsNoMatchHint => 'ลองตัวกรองหรือคำค้นอื่น';

  @override
  String get meetingBackAllMeetings => 'การประชุมทั้งหมด';

  @override
  String get meetingReRunSummary => 'รันสรุปใหม่';

  @override
  String get meetingExport => 'ส่งออก';

  @override
  String get meetingAugmentingBanner =>
      'กำลังเสริมโน้ตจากทรานสคริปต์ — ดึงการตัดสินใจและรายการดำเนินการ…';

  @override
  String get meetingTabNotes => 'โน้ต';

  @override
  String get meetingTabTranscript => 'ทรานสคริปต์';

  @override
  String get meetingTabActionItems => 'รายการดำเนินการ';

  @override
  String get meetingTabDecisions => 'การตัดสินใจ';

  @override
  String get meetingNotesEnhancedToggle => 'เสริมแล้ว';

  @override
  String get meetingNotesYoursToggle => 'โน้ตของคุณ';

  @override
  String get meetingEnhancedByAgent => 'เสริมโดยเอเจนต์ · จากทรานสคริปต์';

  @override
  String get meetingEnhancedPending => 'เอเจนต์ยังทำงานกับสรุปนี้อยู่';

  @override
  String get meetingNotesEmpty => 'ยังไม่มีโน้ตที่เสริม';

  @override
  String get meetingNotesSavedLocally => 'บันทึกในเครื่องแล้ว';

  @override
  String get meetingNotesSaving => 'กำลังบันทึก…';

  @override
  String get meetingViewFullTranscript => 'ดูทรานสคริปต์เต็ม';

  @override
  String get meetingTranscriptSearchHint => 'ค้นหาทรานสคริปต์…';

  @override
  String get meetingSpeakerEveryone => 'ทุกคน';

  @override
  String get meetingSpeakerOthers => 'คนอื่น';

  @override
  String get meetingTranscriptEmpty => 'ยังไม่มีทรานสคริปต์';

  @override
  String get meetingActionItemsEmpty => 'ไม่ได้ดึงรายการดำเนินการ';

  @override
  String get meetingActionItemFrom => 'จากการประชุมนี้';

  @override
  String get meetingCreateTicket => 'สร้างตั๋วงาน';

  @override
  String meetingTicketCreated(String key) {
    return 'สร้างตั๋วงาน $key และจัดส่งแล้ว';
  }

  @override
  String get meetingTicketFailed => 'สร้างตั๋วงานไม่ได้';

  @override
  String get meetingDecisionsEmpty => 'ไม่มีการตัดสินใจที่บันทึก';

  @override
  String get meetingEditTitle => 'แก้ไขชื่อ';

  @override
  String get meetingTitleLabel => 'ชื่อเรื่อง';

  @override
  String get meetingAddActionItem => 'เพิ่มรายการดำเนินการ';

  @override
  String get meetingEditActionItem => 'แก้ไขรายการดำเนินการ';

  @override
  String get meetingDeleteActionItem => 'ลบรายการดำเนินการ';

  @override
  String get meetingActionItemContentLabel => 'รายการดำเนินการ';

  @override
  String get meetingActionItemContentHint => 'ต้องเกิดอะไรขึ้น?';

  @override
  String get meetingActionItemOwnerLabel => 'เจ้าของ';

  @override
  String get meetingActionItemOwnerHint => 'ใครรับผิดชอบ? (ไม่บังคับ)';

  @override
  String get meetingAddDecision => 'เพิ่มการตัดสินใจ';

  @override
  String get meetingEditDecision => 'แก้ไขการตัดสินใจ';

  @override
  String get meetingDeleteDecision => 'ลบการตัดสินใจ';

  @override
  String get meetingDecisionContentLabel => 'การตัดสินใจ';

  @override
  String get meetingDecisionContentHint => 'ตัดสินใจอะไร?';

  @override
  String get meetingReRunStarted => 'กำลังรันตัวสรุปบนทรานสคริปต์อีกครั้ง…';

  @override
  String get meetingReRunNoTranscript => 'ยังไม่มีทรานสคริปต์ให้สรุป';

  @override
  String get meetingNotesEmptyDescription => 'สร้างจากทรานสคริปต์ หรือเขียนเอง';

  @override
  String get meetingNotesGenerate => 'สร้างโน้ต';

  @override
  String get meetingNotesWriteOwn => 'เขียนเอง';

  @override
  String get meetingNothingTranscribed => 'ไม่มีสิ่งใดถูกถอดความ';

  @override
  String get meetingNothingTranscribedDescription =>
      'ไม่มีทรานสคริปต์ให้สรุป แต่คุณยังจดโน้ตของคุณเองได้';

  @override
  String get meetingOverviewSpeakers => 'ผู้พูด';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'เวลาพูดของผู้พูดแต่ละคนจะแสดงเมื่อมีทรานสคริปต์';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+อีก $count';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share ของเวลาพูด, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'รายการดำเนินการทั้งหมดเสร็จแล้ว';

  @override
  String meetingOverviewViewAll(int count) {
    return 'ดูทั้งหมด ($count)';
  }

  @override
  String get meetingExportCopied => 'คัดลอกโน้ตไปคลิปบอร์ดเป็น Markdown แล้ว';

  @override
  String get meetingExportSaved => 'ส่งออกการประชุมแล้ว';

  @override
  String meetingExportFailed(String error) {
    return 'ส่งออกไม่สำเร็จ: $error';
  }

  @override
  String get meetingExportNothing => 'ยังไม่มีอะไรให้ส่งออก';

  @override
  String get meetingPlaybackPlay => 'เล่น';

  @override
  String get meetingPlaybackPause => 'หยุดชั่วคราว';

  @override
  String get meetingPlaybackUnavailable => 'เล่นเสียงไม่ได้บนอุปกรณ์นี้';

  @override
  String get meetingDetectedTitle => 'ตรวจพบการประชุม';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'ดูเหมือน \"$label\" กำลังเกิดขึ้น บันทึกหรือไม่?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'ดูเหมือนมีการประชุมเกิดขึ้น บันทึกหรือไม่?';

  @override
  String get meetingDetectedDismiss => 'ปิดทิ้ง';

  @override
  String get meetingAutoStopTitle =>
      'ดูเหมือนการประชุมจบแล้ว หยุดบันทึกหรือไม่?';

  @override
  String get meetingAutoStopStop => 'หยุด';

  @override
  String get meetingAutoStopKeep => 'บันทึกต่อไป';

  @override
  String get meetingAutoDetect => 'ตรวจจับการประชุมอัตโนมัติ';

  @override
  String get meetingAutoDetectDescription =>
      'ดูปฏิทินและแอปประชุม แล้วเสนอให้บันทึกเมื่อการประชุมเริ่ม';

  @override
  String get meetingsRecordingCrumb => 'กำลังบันทึก…';

  @override
  String get meetingRecordTitleHint => 'ชื่อการประชุม';

  @override
  String get meetingRecordTappingLabel => 'กำลังแตะ:';

  @override
  String get meetingRecordMic => 'ไมค์';

  @override
  String get meetingRecordSystemAudio => 'เสียงระบบ';

  @override
  String get meetingRecordPause => 'หยุดชั่วคราว';

  @override
  String get meetingRecordResume => 'ทำต่อ';

  @override
  String get meetingRecordStop => 'หยุดและสรุป';

  @override
  String get meetingRecordYourNotes => 'โน้ตของคุณ';

  @override
  String get meetingRecordNotesPlaceholder =>
      'พิมพ์ขณะฟัง เศษข้อความไม่กี่อย่างก็พอ — หลังหยุด เอเจนต์จะขยายโดยใช้ทรานสคริปต์';

  @override
  String get meetingRecordLiveTranscript => 'ทรานสคริปต์สด';

  @override
  String get meetingRecordDecoding => 'ถอดรหัสบนอุปกรณ์';

  @override
  String get meetingRecordListening =>
      'กำลังฟัง… คำพูดจะปรากฏที่นี่ในหนึ่งหรือสองวินาที ติดแท็ก คุณ / คนอื่น';

  @override
  String get meetingRecordPausedHint =>
      'หยุดชั่วคราว — ไม่สนใจเสียงจนกว่าคุณจะทำต่อ';

  @override
  String get meetingRecordNotActive => 'ไม่มีการบันทึกที่ใช้งาน';

  @override
  String get meetingHudRecording => 'กำลังบันทึก';

  @override
  String get meetingHudPaused => 'หยุดชั่วคราว';

  @override
  String get meetingHudOpen => 'เปิด';

  @override
  String get meetingHudStop => 'หยุด';

  @override
  String get meetingToolbarPopOut => 'แยกหน้าต่าง';

  @override
  String get meetingToolbarHoldToStop => 'กดค้างเพื่อหยุดบันทึก';

  @override
  String get meetingToolbarSemanticLabel => 'แถบเครื่องมือบันทึกการประชุม';

  @override
  String get orchestrate => 'ประสานงาน';

  @override
  String get messageFailed => 'รันล้มเหลว';

  @override
  String get turnLimitReached => 'หยุดที่ขีดจำกัดเทิร์น — ตอบกลับเพื่อทำต่อ';

  @override
  String get retried => 'ลองใหม่แล้ว';

  @override
  String replyingTo(String name) {
    return 'กำลังตอบ $name';
  }

  @override
  String get transcriptThinking => 'กำลังคิด…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'คิดไป $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'กำลังแก้ไข…';

  @override
  String get transcriptStatusReadingFiles => 'กำลังอ่านไฟล์…';

  @override
  String get transcriptStatusSearching => 'กำลังค้นหาโค้ดเบส…';

  @override
  String get transcriptStatusRunningCommands => 'กำลังรันคำสั่ง…';

  @override
  String get transcriptStatusResponding => 'กำลังตอบ…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'กำลังรัน $tool…';
  }

  @override
  String get transcriptInput => 'อินพุต';

  @override
  String get transcriptOutput => 'เอาต์พุต';

  @override
  String get transcriptErrorLabel => 'ข้อผิดพลาด';

  @override
  String get transcriptSandboxBlocked => 'แซนด์บ็อกซ์บล็อกการกระทำ';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'แสดงเอาต์พุตเต็ม (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'แสดงทั้ง $count บรรทัด';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'แสดง $count บรรทัดแรก';
  }

  @override
  String get transcriptGrepNoMatches => 'ไม่พบรายการ';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches รายการ',
      one: '1 รายการ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files ไฟล์',
      one: '1 ไฟล์',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'บุคคล $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'เปลี่ยนชื่อผู้พูด';

  @override
  String get meetingRenameSpeakerTitle => 'เปลี่ยนชื่อผู้พูด';

  @override
  String get meetingSpeakerNameLabel => 'ชื่อ';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'จากผู้ถูกเชิญของการประชุมนี้';

  @override
  String get meetingRenameSpeakerApplyAll => 'ใช้กับทุกบล็อกจากผู้พูดนี้';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'เมื่อปิด จะเปลี่ยนชื่อเฉพาะบรรทัดที่เลือก';

  @override
  String get meetingLinkEvent => 'ลิงก์กับเหตุการณ์';

  @override
  String get meetingChangeEvent => 'เปลี่ยนเหตุการณ์';

  @override
  String get meetingLinkEventTitle => 'ลิงก์กับเหตุการณ์ปฏิทิน';

  @override
  String get meetingLinkEventSearchHint => 'ค้นหาเหตุการณ์';

  @override
  String get meetingLinkEventEmpty => 'ไม่มีเหตุการณ์ปฏิทินใกล้เคียง';

  @override
  String get meetingUnlinkEvent => 'ลบลิงก์';

  @override
  String get calendarLinkExistingMeeting => 'ลิงก์กับการประชุมที่มีอยู่';

  @override
  String get calendarLinkMeetingTitle => 'ลิงก์การประชุม';

  @override
  String get calendarLinkMeetingSearchHint => 'ค้นหาการประชุม';

  @override
  String get calendarLinkMeetingEmpty => 'ไม่มีการประชุมให้ลิงก์';

  @override
  String get meetingRenameSpeakerFailed => 'เปลี่ยนชื่อผู้พูดไม่ได้';

  @override
  String get calendarLinkUpdateFailed => 'อัปเดตลิงก์ปฏิทินไม่ได้';

  @override
  String get rename => 'เปลี่ยนชื่อ';

  @override
  String get notNow => 'ไม่ใช่ตอนนี้';

  @override
  String get meetingSaveVoiceProfileTitle => 'บันทึกโปรไฟล์เสียงหรือไม่?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'จดจำ $name อัตโนมัติในการประชุมครั้งหน้าโดยบันทึกลายเสียง';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'บันทึกโปรไฟล์เสียงของ $name แล้ว';
  }

  @override
  String get meetingVoiceProfileSaveFailed => 'บันทึกโปรไฟล์เสียงไม่ได้';

  @override
  String get voiceProfilesSection => 'โปรไฟล์เสียง';

  @override
  String get voiceProfilesDescription =>
      'เสียงที่บันทึกจะถูกจดจำอัตโนมัติในการประชุมครั้งหน้า';

  @override
  String get voiceProfilesEmpty =>
      'ยังไม่มีเสียงที่บันทึก ตั้งชื่อผู้พูดในทรานสคริปต์การประชุม แล้วเลือก \"บันทึกโปรไฟล์เสียง\"';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ตัวอย่าง',
      one: '1 ตัวอย่าง',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'เปลี่ยนชื่อโปรไฟล์เสียง';

  @override
  String get deleteVoiceProfileTitle => 'ลบโปรไฟล์เสียงหรือไม่?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'หยุดจดจำ $name หรือไม่? ลายเสียงที่บันทึกจะถูกลบ ชื่อที่ใช้แล้วในการประชุมที่ผ่านมาจะถูกเก็บไว้';
  }

  @override
  String get connectedLabel => 'เชื่อมต่อแล้ว';

  @override
  String get ideTabGeneral => 'ทั่วไป';

  @override
  String get ideTabExplorer => 'ตัวสำรวจ';

  @override
  String get ideTabSourceControl => 'การควบคุมซอร์ส';

  @override
  String get generalSectionTodos => 'สิ่งที่ต้องทำ';

  @override
  String get generalSectionGoals => 'เป้าหมาย';

  @override
  String get goalRunStatusActive => 'ใช้งานอยู่';

  @override
  String get goalRunStatusPaused => 'หยุดชั่วคราว';

  @override
  String get goalRunStatusCompleted => 'เสร็จแล้ว';

  @override
  String get goalRunStatusFailed => 'ล้มเหลว';

  @override
  String get goalRunStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String get goalRunStatusBudgetExhausted => 'งบประมาณหมด';

  @override
  String get goalRunPause => 'หยุดเป้าหมายชั่วคราว';

  @override
  String get goalRunResume => 'ทำเป้าหมายต่อ';

  @override
  String goalRunResumeRaise(String cap) {
    return 'ทำต่อ · เพิ่มเพดานเป็น $cap';
  }

  @override
  String get goalRunStop => 'หยุดเป้าหมาย';

  @override
  String get generalSectionAgents => 'เอเจนต์';

  @override
  String get generalSectionTerminals => 'เทอร์มินัล';

  @override
  String get generalTodosEmpty => 'ยังไม่มีสิ่งที่ต้องทำ';

  @override
  String agentsPanelStopChild(String title) {
    return 'หยุด $title';
  }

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
  String agentMessageOpenConversation(String title) {
    return 'เปิด $title';
  }

  @override
  String get generalTerminalsEmpty => 'ไม่มีเทอร์มินัลที่เปิด';

  @override
  String get generalSectionBrowsers => 'เบราว์เซอร์';

  @override
  String get generalSectionComputers => 'คอมพิวเตอร์';

  @override
  String get generalBrowsersEmpty => 'ไม่มีเบราว์เซอร์ที่เปิด';

  @override
  String get generalComputersEmpty => 'ไม่มีคอมพิวเตอร์ที่เปิด';

  @override
  String get generalSectionPhones => 'โทรศัพท์';

  @override
  String get generalPhonesEmpty => 'ไม่มีโทรศัพท์ที่เปิด';

  @override
  String get pauseAgent => 'หยุดเอเจนต์ชั่วคราว';

  @override
  String get resumeAgent => 'ทำเอเจนต์ต่อ';

  @override
  String get agentCannotPause => 'เอเจนต์นี้หยุดชั่วคราวไม่ได้ — หยุดแทน';

  @override
  String get goalClear => 'ล้างเป้าหมาย';

  @override
  String get undoLabelGoalClear => 'ล้างเป้าหมาย';

  @override
  String get todoStatusPending => 'ยังไม่เริ่ม';

  @override
  String get todoStatusInProgress => 'กำลังดำเนินการ';

  @override
  String get todoStatusCompleted => 'เสร็จแล้ว';

  @override
  String get reorderTodo => 'จัดลำดับสิ่งที่ต้องทำ';

  @override
  String get focusTerminal => 'โฟกัสเทอร์มินัล';

  @override
  String get focusMachine => 'โฟกัสเครื่อง';

  @override
  String get focusBrowser => 'โฟกัสเบราว์เซอร์';

  @override
  String get todoEditorTitle => 'แก้ไขสิ่งที่ต้องทำ';

  @override
  String get todoEditorHint =>
      'รายการละหนึ่งบรรทัด ใช้ - [ ] สำหรับยังไม่เริ่ม, - [~] สำหรับกำลังทำ, - [x] สำหรับเสร็จ';

  @override
  String get todoNeedsText => 'เพิ่มข้อความหลังคำสั่ง';

  @override
  String get todoNotFound => 'ไม่มีสิ่งที่ต้องทำที่ตรง';

  @override
  String get todoCleared => 'ล้างรายการสิ่งที่ต้องทำแล้ว';

  @override
  String get todoNothingToCopy => 'ไม่มีอะไรให้คัดลอก';

  @override
  String todoAdded(String content) {
    return 'เพิ่ม \"$content\" แล้ว';
  }

  @override
  String todoStarted(String content) {
    return 'เริ่ม \"$content\" แล้ว';
  }

  @override
  String todoCompleted(String content) {
    return 'ทำ \"$content\" เสร็จแล้ว';
  }

  @override
  String todoRemoved(String content) {
    return 'นำ \"$content\" ออกแล้ว';
  }

  @override
  String todoCopied(int count) {
    return 'คัดลอก $count รายการ';
  }

  @override
  String todoImported(int count) {
    return 'นำเข้า $count รายการ';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'ไม่รู้จักคำสั่ง todo \"$name\"';
  }

  @override
  String get terminal => 'เทอร์มินัล';

  @override
  String get ideCloseTab => 'ปิดแท็บ';

  @override
  String get ideReopenClosedTab => 'เปิดแท็บที่ปิดอีกครั้ง';

  @override
  String get ideSplitEditor => 'แยกตัวแก้ไข';

  @override
  String get ideSplitRight => 'แยกไปทางขวา';

  @override
  String get ideSplitDown => 'แยกลงล่าง';

  @override
  String get ideSplitLeft => 'แยกไปทางซ้าย';

  @override
  String get ideSplitUp => 'แยกขึ้นบน';

  @override
  String get ideCloseGroup => 'ปิดกลุ่ม';

  @override
  String get ideCloseOthers => 'ปิดอันอื่น';

  @override
  String get ideCloseToRight => 'ปิดทางขวา';

  @override
  String get ideCloseSaved => 'ปิดที่บันทึกแล้ว';

  @override
  String get ideCloseAll => 'ปิดทั้งหมด';

  @override
  String get ideSplit => 'แยก';

  @override
  String get ideToggleSidebar => 'สลับแถบข้าง';

  @override
  String get ideNewTab => 'เปิดตัวแก้ไข';

  @override
  String get ideNewTabMenu => 'แท็บใหม่';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'รีวิวโค้ด ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'ย้อนการเปลี่ยนแปลง';

  @override
  String get ideRevertUntracked => 'ไฟล์ที่ยังไม่ติดตามย้อนกลับไม่ได้';

  @override
  String get ideRevertFailed =>
      'ย้อนไฟล์ไม่ได้ worktree ของการสนทนาอาจใช้ไม่ได้';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
      one: '1 ไฟล์',
    );
    return '$_temp0 ย้อนกลับไม่ได้ (ยังไม่ติดตาม)';
  }

  @override
  String get ideSearchMatchCase => 'ตรงตัวพิมพ์';

  @override
  String get ideSearchWholeWord => 'ทั้งคำ';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'ตัวกรองการค้นหา';

  @override
  String get ideSearchFilesToInclude => 'ไฟล์ที่จะรวม';

  @override
  String get ideSearchFilesToExclude => 'ไฟล์ที่จะไม่รวม';

  @override
  String get ideNoOpenTabs => 'ไม่มีแท็บที่เปิด — ใช้ + เพื่อเปิด';

  @override
  String get ideBrowserAddressHint => 'ใส่ที่อยู่หรือค้นหา';

  @override
  String get ideSimpleWebBrowser => 'เว็บเบราว์เซอร์อย่างง่าย';

  @override
  String get ideWebBrowser => 'เว็บเบราว์เซอร์';

  @override
  String get ideBrowserEnterUrl => 'ใส่ URL ในแถบที่อยู่เพื่อเริ่มเรียกดู';

  @override
  String get ideCodeServer => 'ตัวแก้ไข';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'บันทึกการเปลี่ยนแปลงของ $fileName หรือไม่?';
  }

  @override
  String get ideUnsavedChangesBody => 'การเปลี่ยนแปลงจะหายไปหากไม่บันทึก';

  @override
  String get ideDontSave => 'ไม่บันทึก';

  @override
  String get editorAutoSave => 'บันทึกอัตโนมัติ';

  @override
  String get editorAutoSaveDescription =>
      'บันทึกการเปลี่ยนแปลงในตัวแก้ไขฝังอัตโนมัติ';

  @override
  String get editorAutoSaveOff => 'ปิด';

  @override
  String get editorAutoSaveAfterDelay => 'หลังหน่วงเวลา';

  @override
  String get editorAutoSaveOnFocusChange => 'เมื่อโฟกัสเปลี่ยน';

  @override
  String get ideCodeServerUnavailable =>
      'code-server ใช้ไม่ได้บนเซิร์ฟเวอร์นี้';

  @override
  String get ideCodeServerUnavailableHint =>
      'ติดตั้ง code-server (coder/code-server) บนโฮสต์เซิร์ฟเวอร์ แล้วเปิดตัวแก้ไขใหม่';

  @override
  String get ideCodeServerInstalling => 'กำลังเตรียมตัวแก้ไข…';

  @override
  String get ideCodeServerOpenInBrowser => 'เปิดตัวแก้ไขในเบราว์เซอร์';

  @override
  String get ideCodeServerError => 'เปิดตัวแก้ไขไม่ได้';

  @override
  String get paneSuspendedCaption =>
      'ถูกระงับเพื่อประหยัดทรัพยากร — จะโหลดใหม่เมื่อโฟกัส';

  @override
  String get ideFolderLoadFailed => 'โหลดโฟลเดอร์นี้ไม่ได้';

  @override
  String get ideFileSearchFailed => 'ค้นหาไฟล์ไม่ได้';

  @override
  String get ideSearchInFiles => 'ค้นหาในไฟล์';

  @override
  String get ideNoContentMatches => 'ไม่พบรายการ';

  @override
  String get ideSourceControlCreatePr => 'สร้าง pull request';

  @override
  String get ideSourceControlNoChanges => 'ไม่มีการเปลี่ยนแปลง';

  @override
  String get noReposInConversation => 'ไม่มีรีโพสิทอรีในการสนทนานี้';

  @override
  String get ideSourceControlNoSpace => 'เปิดการสนทนาเพื่อดูการเปลี่ยนแปลง';

  @override
  String get ideFileLoading => 'กำลังโหลด…';

  @override
  String get ideFileBinary => 'ไฟล์ไบนารี';

  @override
  String get mcpApprovalMode => 'การอนุมัติเครื่องมือ';

  @override
  String get mcpApprovalModeDescription =>
      'การกระทำใดของเครื่องมือของ Control Center เองที่เรียกผ่านเอ็นด์พอยต์ MCP หรือโดยเอเจนต์ของมัน จะทำงานโดยไม่ถาม การอ่านได้รับอนุญาตเสมอ ระดับที่สูงกว่าจะแจ้งเตือน เซิร์ฟเวอร์ภายในการรันจะเป็นไปตามนโยบายการกระทำของการรันนั้น';

  @override
  String get mcpApprovalAlwaysAsk => 'ถามเสมอ';

  @override
  String get mcpApprovalWrite => 'อนุมัติการเขียนอัตโนมัติ';

  @override
  String get mcpApprovalYolo => 'อนุมัติทั้งหมดอัตโนมัติ';

  @override
  String get mcpReconnect => 'เชื่อมต่ออีกครั้ง';

  @override
  String get mcpStatusConnected => 'เชื่อมต่อแล้ว';

  @override
  String get mcpStatusConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get mcpStatusNeedsAuth => 'ต้องอนุญาต';

  @override
  String get mcpStatusFailed => 'ล้มเหลว';

  @override
  String get mcpStatusCircuitOpen => 'หยุดชั่วคราว';

  @override
  String get mcpStatusDisabled => 'ปิดใช้';

  @override
  String get providersAndModels => 'ผู้ให้บริการและโมเดล';

  @override
  String get providersAndModelsDescription =>
      'แสดงผู้ให้บริการทุกตัวที่เอเจนต์ในตัวใช้ได้ — ตั้งคีย์ API หรือลงชื่อเข้าใช้ด้วยเบราว์เซอร์ ดูโมเดลและราคาของแต่ละผู้ให้บริการที่เชื่อมต่อ และกำกับว่าเวิร์กสเปซนี้อาจใช้ผู้ให้บริการใด';

  @override
  String get syncNow => 'ซิงค์ตอนนี้';

  @override
  String syncNowResult(int applied, int failed) {
    return 'ซิงค์เสร็จ — ใช้แล้ว $applied ล้มเหลว $failed';
  }

  @override
  String syncNowFailed(String error) {
    return 'ซิงค์ไม่สำเร็จ: $error';
  }

  @override
  String get denied => 'ปฏิเสธแล้ว';

  @override
  String get allowed => 'อนุญาตแล้ว';

  @override
  String allowProviderSemantic(String provider) {
    return 'อนุญาต $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'เปิดใช้ผ่าน $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output ต่อ 1M';
  }

  @override
  String contextTokens(String tokens) {
    return 'บริบท $tokens';
  }

  @override
  String get subscriptionUsage => 'การใช้งานการสมัคร';

  @override
  String get subscriptionUsageUnavailable => 'ไม่พร้อมใช้';

  @override
  String get subscriptionUsageExhausted => 'โควตาหมด';

  @override
  String get subscriptionUsageSignInRequired => 'ลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get subscriptionUsageSignInExpired =>
      'การลงชื่อเข้าใช้หมดอายุ จะต่อเมื่อรันครั้งหน้า';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return 'ใช้แล้ว $percent%';
  }

  @override
  String resetsIn(String duration) {
    return 'รีเซ็ตใน $duration';
  }

  @override
  String get feedbackHelpful => 'มีประโยชน์';

  @override
  String get feedbackNotHelpful => 'ไม่มีประโยชน์';

  @override
  String get modeAgent => 'เอเจนต์';

  @override
  String get modePlan => 'แผน';

  @override
  String get modeReview => 'รีวิว';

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
  String get editorTheme => 'ธีมตัวแก้ไข';

  @override
  String get editorThemeDescription =>
      'นำเข้าธีมสี VS Code เพื่อให้ diff และตัวแก้ไขฝังตรงกับ IDE ของคุณ';

  @override
  String get editorThemePasteHint => 'วางเนื้อหาไฟล์ JSON ธีมสี VS Code';

  @override
  String get editorThemeImported => 'นำเข้าธีมแล้ว';

  @override
  String get editorThemeInvalid => 'นี่ไม่เหมือนธีม VS Code ที่ถูกต้อง';

  @override
  String get importTheme => 'นำเข้าธีม';

  @override
  String get clearTheme => 'ล้างธีม';

  @override
  String get openInDiffViewer => 'เปิดในตัวดู diff';

  @override
  String get shellCommand => 'คำสั่ง';

  @override
  String get shellOutput => 'เอาต์พุต';

  @override
  String get revertToHere => 'ย้อนกลับมาที่นี่';

  @override
  String get revertConfirmBody =>
      'ซ่อนข้อความหลังจุดนี้และย้อนการเปลี่ยนแปลงไฟล์ของเอเจนต์กลับเทิร์นนี้หรือไม่? คุณเลิกทำได้';

  @override
  String get revert => 'ย้อนกลับ';

  @override
  String get revertedToHere => 'ย้อนกลับมาที่นี่แล้ว';

  @override
  String get nothingToRevert => 'ไม่มีอะไรให้ย้อน';

  @override
  String get undoRevert => 'เลิกย้อน';

  @override
  String get revertUndone => 'เลิกย้อนแล้ว';

  @override
  String get systemBehavior => 'พฤติกรรมระบบ';

  @override
  String get keepAwakeTitle => 'ไม่ให้คอมพิวเตอร์หลับขณะเอเจนต์รัน';

  @override
  String get keepAwakeOnSubtitle => 'คอมพิวเตอร์จะไม่หลับขณะเอเจนต์ทำงาน';

  @override
  String get keepAwakeOffSubtitle =>
      'คอมพิวเตอร์อาจหลับได้แม้เอเจนต์กำลังทำงาน';

  @override
  String get spaces => 'สเปซ';

  @override
  String get spacesHomeDescription => 'เลือกสเปซจากรายการ หรือเริ่มสเปซใหม่';

  @override
  String get noSpacesYet => 'ยังไม่มีสเปซ';

  @override
  String get newSpace => 'สเปซใหม่';

  @override
  String get spaceName => 'ชื่อสเปซ';

  @override
  String get spaceReposHint => 'รีโพที่จะรวม';

  @override
  String get newSpaceFolder => 'โฟลเดอร์ใหม่';

  @override
  String get folderName => 'ชื่อโฟลเดอร์';

  @override
  String get spaceFolderNone => 'ไม่มีโฟลเดอร์';

  @override
  String get spaceFolderField => 'โฟลเดอร์';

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
  String get noSpaceFoldersYet => 'ยังไม่มีโฟลเดอร์';

  @override
  String get spaceFolderPin => 'ปักหมุดโฟลเดอร์';

  @override
  String get spaceFolderUnpin => 'เลิกปักหมุดโฟลเดอร์';

  @override
  String get spaceFolderCustomize => 'ปรับแต่ง…';

  @override
  String get spaceFolderCustomizeTitle => 'ปรับแต่งโฟลเดอร์';

  @override
  String get spaceFolderIconKindIcon => 'ไอคอน';

  @override
  String get spaceFolderIconKindEmoji => 'อิโมจิ';

  @override
  String get spaceFolderIconKindMonogram => 'โมโนแกรม';

  @override
  String get spaceFolderEmojiHint => 'พิมพ์หรือวางอิโมจิ';

  @override
  String get spaceFolderMonogramHint => 'หนึ่งถึงสามตัวอักษร';

  @override
  String get spaceFolderRemoveIcon => 'นำไอคอนออก';

  @override
  String get spaceFolderNoIconsMatch => 'ไม่พบไอคอนที่ตรงกัน';

  @override
  String get spaceFolderColor => 'สี';

  @override
  String get spaceFolderColorNeutral => 'ค่าเริ่มต้น';

  @override
  String get spaceFolderColorRed => 'แดง';

  @override
  String get spaceFolderColorOrange => 'ส้ม';

  @override
  String get spaceFolderColorAmber => 'เหลืองอำพัน';

  @override
  String get spaceFolderColorGreen => 'เขียว';

  @override
  String get spaceFolderColorTeal => 'เขียวอมน้ำเงิน';

  @override
  String get spaceFolderColorBlue => 'น้ำเงิน';

  @override
  String get spaceFolderColorPurple => 'ม่วง';

  @override
  String get spaceFolderColorPink => 'ชมพู';

  @override
  String get spaceFolderPinnedTooltip => 'ปักหมุดแล้ว';

  @override
  String get spaceFolderSharedTooltip => 'แชร์แล้ว';

  @override
  String spaceFolderShareTitle(String name) {
    return 'แชร์ \"$name\"';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'เป็นส่วนตัวจนกว่าคุณจะแชร์ ผู้ที่คุณแชร์ด้วยจะเปิดสเปซภายในได้ เท่าที่สิทธิ์เข้าถึงรีโพซิทอรีของพวกเขาอนุญาต';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'ทุกคนในเวิร์กสเปซนี้เห็นโฟลเดอร์นี้';

  @override
  String get spaceFolderShareAddPerson => 'เพิ่มบุคคล';

  @override
  String get spaceFolderShareRole => 'บทบาท';

  @override
  String get sidebarMoveUp => 'เลื่อนขึ้น';

  @override
  String get sidebarMoveDown => 'เลื่อนลง';

  @override
  String get spaceSortTooltip => 'จัดเรียงสเปซ';

  @override
  String get spaceSortSection => 'เรียงตาม';

  @override
  String get spaceSortLastUserMessage => 'ข้อความล่าสุดของผู้ใช้';

  @override
  String get spaceSortCreatedAt => 'สร้างเมื่อ';

  @override
  String get spaceSortManual => 'ด้วยตนเอง';

  @override
  String get spaceFolderDenied => 'คุณไม่สามารถเปลี่ยนโฟลเดอร์นี้ได้';

  @override
  String get spaceFolderLocked =>
      'มีเพียงผู้ที่แก้ไขโฟลเดอร์นี้ได้ หรือแชร์สเปซได้ เท่านั้นที่นำสเปซออกได้';

  @override
  String get spaceFolderNeedsShare =>
      'การย้ายสเปซนี้จะเปลี่ยนว่าใครอ่านได้ มีเพียงผู้ที่แชร์สเปซได้เท่านั้นที่ทำได้';

  @override
  String get spaceFolderActionFailed => 'อัปเดตโฟลเดอร์ไม่สำเร็จ';

  @override
  String get ideSourceControl => 'การควบคุมซอร์ส';

  @override
  String get stagedChanges => 'การเปลี่ยนแปลงที่สเตจแล้ว';

  @override
  String get changes => 'การเปลี่ยนแปลง';

  @override
  String get stageFile => 'สเตจ';

  @override
  String get unstageFile => 'ยกเลิกสเตจ';

  @override
  String get stageAll => 'สเตจการเปลี่ยนแปลงทั้งหมด';

  @override
  String get unstageAll => 'ยกเลิกสเตจทั้งหมด';

  @override
  String get stageChangesToCommit => 'สเตจการเปลี่ยนแปลงเพื่อคอมมิต';

  @override
  String get syncToPrHead => 'ดึงคอมมิต PR ล่าสุด';

  @override
  String get syncedToPrHead => 'ซิงค์กับคอมมิต PR ล่าสุดแล้ว';

  @override
  String get syncPrHeadDirty => 'คอมมิตหรือทิ้งการเปลี่ยนแปลงก่อนซิงค์';

  @override
  String get syncPrHeadFailed => 'ซิงค์กับหัว PR ไม่ได้';

  @override
  String get spaceLabel => 'สเปซ';

  @override
  String get keybindingNewSpace => 'สเปซใหม่';

  @override
  String get jumpToLatest => 'ไปยังล่าสุด';

  @override
  String get streaming => 'กำลังสตรีม';

  @override
  String get newMessages => 'ใหม่';

  @override
  String get copyLink => 'คัดลอกลิงก์';

  @override
  String get linkCopied => 'คัดลอกลิงก์แล้ว';

  @override
  String get agentResponding => 'เอเจนต์กำลังตอบ';

  @override
  String get agentFinished => 'เอเจนต์ทำงานเสร็จ';

  @override
  String get providerSignOut => 'ลงชื่อออก';

  @override
  String get providerWaitingForDeviceCode =>
      'กำลังรอให้คุณยืนยันรหัสในเบราว์เซอร์…';

  @override
  String get providerDeviceCodeHint =>
      'ตรวจว่ารหัสนี้ตรงกับที่แสดงในเบราว์เซอร์ แล้วอนุมัติ';

  @override
  String get providerPlanUsageLoading => 'กำลังตรวจการใช้งานแผน…';

  @override
  String get providerPlanUsageUnavailable => 'แผนนี้ไม่ได้รายงานการใช้งาน';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'ลบคีย์ API ของ $provider หรือไม่?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'คีย์ที่เก็บไว้จะถูกลบและแสดงอีกไม่ได้ เอเจนต์ที่ใช้โมเดล $provider จะหยุดจนกว่าคุณจะวางคีย์ใหม่';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'นำ $provider ออกหรือไม่?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'ผู้ให้บริการ $provider และคีย์ที่เก็บไว้จะถูกลบ เอเจนต์ที่ตรึงกับโมเดลของมันจะหยุดทำงาน';
  }

  @override
  String get providerApiKeyHint => 'วางคีย์ API';

  @override
  String get providerApiKeyStoredHint => 'วางคีย์ API อีกอันเพื่อเพิ่ม';

  @override
  String get providerAddAnotherAccount => 'เพิ่มบัญชีอื่น';

  @override
  String get providerActiveBadge => 'ใช้งานอยู่';

  @override
  String get providerSignInExpired => 'การลงชื่อเข้าใช้หมดอายุ';

  @override
  String get providerOauthAccountFallback => 'บัญชี OAuth';

  @override
  String get providerApiKeyFallback => 'คีย์ API';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'ลบข้อมูลรับรองนี้หรือไม่?';

  @override
  String get providerSignOutAccountConfirmTitle =>
      'ลงชื่อออกจากบัญชีนี้หรือไม่?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'เอเจนต์ที่ใช้ $provider จะถอยไปใช้คีย์และบัญชีอื่น หากไม่เหลือ จะหยุดจนกว่าคุณจะเพิ่ม';
  }

  @override
  String get providerBaseUrlHint => 'Base URL (ไม่บังคับ)';

  @override
  String get addProvider => 'เพิ่มผู้ให้บริการ';

  @override
  String get noCustomProviders => 'ยังไม่มีผู้ให้บริการที่กำหนดเอง';

  @override
  String get providerNameLabel => 'ชื่อ';

  @override
  String get apiTypeLabel => 'ชนิด API';

  @override
  String get providerBaseUrlLabel => 'Base URL';

  @override
  String get providerApiKeyOptionalHint => 'คีย์ API (ไม่บังคับ)';

  @override
  String get dialectOpenAiCompatible => 'เข้ากันได้กับ OpenAI';

  @override
  String get dialectAnthropicCompatible => 'เข้ากันได้กับ Anthropic';

  @override
  String get removeProviderTooltip => 'นำผู้ให้บริการออก';

  @override
  String get providerLogInWithBrowser => 'ลงชื่อเข้าใช้ด้วยเบราว์เซอร์';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'ลงชื่อเข้าใช้ $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'ลงชื่อเข้าใช้ไม่สำเร็จ: $error';
  }

  @override
  String get providerWaitingForBrowser => 'กำลังรอให้คุณอนุญาตในเบราว์เซอร์…';

  @override
  String get providerPasteCodeHint => 'หรือวางรหัสจากเบราว์เซอร์';

  @override
  String get providerCompleteLogin => 'เสร็จสิ้น';

  @override
  String get providerConnectedApiKey => 'เชื่อมต่อผ่านคีย์ API';

  @override
  String get providerConnectedOauth => 'เชื่อมต่อแล้ว';

  @override
  String providerConnectedAccount(String account) {
    return 'เชื่อมต่อแล้ว · $account';
  }

  @override
  String get providerLocalReady => 'ในเครื่อง · พร้อม';

  @override
  String get providerNotConnected => 'ยังไม่เชื่อมต่อ';

  @override
  String get preparingWorkspace => 'กำลังเตรียมเวิร์กสเปซ…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'กำลังรันงาน worktree สำหรับ $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'กำลังโคลน $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'กำลังเช็กเอาต์ pull request ใน $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'กำลังตั้งค่าเอเจนต์ $agent…';
  }

  @override
  String get workspacePrepFailed => 'การตั้งค่าเวิร์กสเปซล้มเหลว';

  @override
  String get workspacePrepStopped => 'หยุดการตั้งค่าเวิร์กสเปซแล้ว';

  @override
  String get stopWorkspacePrep => 'หยุดการเตรียม';

  @override
  String get stopWorkspacePrepTooltip => 'หยุดเตรียมเวิร์กสเปซนี้';

  @override
  String get stopWorkspacePrepConfirm =>
      'หยุดเตรียมเวิร์กสเปซนี้หรือไม่? การโคลนที่กำลังทำจะถูกทิ้ง — คุณเริ่มใหม่จากที่นี่ได้';

  @override
  String messageWillSendWhenReady(int count) {
    return 'ข้อความ $count รายการจะส่งเมื่อพร้อม';
  }

  @override
  String get membersNav => 'สมาชิก';

  @override
  String get membersSettingsDescription =>
      'คนที่มีสิทธิ์เข้าถึงเวิร์กสเปซนี้: รายชื่อ คำเชิญ และร่องรอยการตรวจสอบ';

  @override
  String get memberRosterLabel => 'รายชื่อสมาชิก';

  @override
  String get memberRepoAccessAction => 'สิทธิ์รีโพ';

  @override
  String memberRepoAccessTitle(String name) {
    return 'สิทธิ์รีโพของ $name';
  }

  @override
  String get roleOwner => 'เจ้าของ';

  @override
  String get roleAdmin => 'แอดมิน';

  @override
  String get roleMember => 'สมาชิก';

  @override
  String get roleViewer => 'ผู้ดู';

  @override
  String get roleGuest => 'แขก';

  @override
  String get removeMemberTitle => 'นำสมาชิกออก';

  @override
  String removeMemberConfirm(String name) {
    return 'นำ $name ออกจากเวิร์กสเปซนี้หรือไม่? พวกเขาจะเสียสิทธิ์ทันที';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name เป็นเจ้าของเอกสาร $count ฉบับเพียงผู้เดียว เลือกว่าใครจะรับช่วงต่อ',
      one:
          '$name เป็นเจ้าของเอกสาร 1 ฉบับเพียงผู้เดียว เลือกว่าใครจะรับช่วงต่อ',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'เจ้าของคนใหม่';

  @override
  String get removeMemberCheckFailed =>
      'ไม่สามารถตรวจสอบเอกสารที่สมาชิกคนนี้เป็นเจ้าของได้';

  @override
  String get transferOwnershipAction => 'โอนความเป็นเจ้าของ';

  @override
  String get transferOwnershipTitle => 'โอนความเป็นเจ้าของ';

  @override
  String transferOwnershipConfirm(String name) {
    return 'ให้ $name เป็นเจ้าของเวิร์กสเปซนี้หรือไม่? คุณจะเป็นแอดมิน เฉพาะเจ้าของลบเวิร์กสเปซหรือเปลี่ยนบทบาทแอดมินอื่นได้';
  }

  @override
  String get transferOwnershipCta => 'โอน';

  @override
  String get auditTrailLabel => 'ร่องรอยการตรวจสอบการอนุญาต';

  @override
  String get auditTrailDescription =>
      'ทุกการอนุญาตและการปฏิเสธ ผูกด้วยแฮชเพื่อให้ตรวจพบรายการที่ถูกแก้หรือลบได้';

  @override
  String get auditVerifyChain => 'ตรวจสอบโซ่';

  @override
  String auditChainIntact(int count) {
    return 'โซ่สมบูรณ์ — ตรวจแล้ว $count รายการ';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'โซ่ขาดที่รายการ $seq: $reason';
  }

  @override
  String get auditEmpty => 'ยังไม่มีการตัดสินที่บันทึก';

  @override
  String get auditDenied => 'ปฏิเสธแล้ว';

  @override
  String get auditAllowed => 'อนุญาตแล้ว';

  @override
  String auditOnBehalfOf(String user) {
    return 'สำหรับ $user';
  }

  @override
  String get policyTemplatesLabel => 'เทมเพลตนโยบาย';

  @override
  String get policyTemplatesDescription =>
      'ใช้ท่าเริ่มต้น หรือย้ายระหว่างเวิร์กสเปซ';

  @override
  String get policyTemplateStrict => 'เข้มงวด';

  @override
  String get policyTemplateBalanced => 'สมดุล';

  @override
  String get policyTemplatePermissive => 'ผ่อนปรน';

  @override
  String get policyTemplateApply => 'ใช้';

  @override
  String policyTemplateApplied(int count) {
    return 'ใช้กฎแล้ว $count ข้อ';
  }

  @override
  String get policyExport => 'คัดลอกนโยบาย';

  @override
  String get policyExported => 'คัดลอกนโยบายไปคลิปบอร์ดแล้ว';

  @override
  String get policyImport => 'วางนโยบาย';

  @override
  String policyImported(int count) {
    return 'นำเข้ากฎแล้ว $count ข้อ';
  }

  @override
  String get approveAndRemember => 'อนุมัติ 8 ชั่วโมง';

  @override
  String get approveAndRememberTooltip =>
      'อนุมัติการกระทำนี้และหยุดถามที่คล้ายกันในสเปซนี้เป็น 8 ชั่วโมง จะหมดอายุเอง';

  @override
  String get unknownUserLabel => 'ผู้ใช้ไม่ทราบ';

  @override
  String get inviteMember => 'เชิญสมาชิก';

  @override
  String get inviteRepoAccessHeader => 'สิทธิ์รีโพสิทอรี';

  @override
  String get inviteRepoAccessExplainer =>
      'เฉพาะรีโพที่คุณเลือกถูกแชร์กับผู้ถูกเชิญ ในระดับที่คุณเลือก ส่วนอื่นยังถูกซ่อน';

  @override
  String get grantLevelRead => 'อ่าน';

  @override
  String get grantLevelReview => 'รีวิว';

  @override
  String get grantLevelWrite => 'เขียน';

  @override
  String get inviteExpiryLabel => 'หมดอายุใน';

  @override
  String get expiryOneDay => '1 วัน';

  @override
  String get expirySevenDays => '7 วัน';

  @override
  String get expiryThirtyDays => '30 วัน';

  @override
  String get createInviteAction => 'สร้างคำเชิญ';

  @override
  String get inviteOneTimeCodeLabel => 'รหัสครั้งเดียว';

  @override
  String get inviteCodeShownOnce => 'รหัสนี้แสดงครั้งเดียว — คัดลอกตอนนี้';

  @override
  String get inviteLinkLabel => 'ลิงก์เชิญ';

  @override
  String get inviteRedeemHint =>
      'แชร์รหัสกับผู้ถูกเชิญ พวกเขาใช้กับ URL เซิร์ฟเวอร์ของคุณ';

  @override
  String get inviteScanQr => 'หรือสแกนเพื่อใช้สิทธิ์';

  @override
  String get inviteLoopbackWarningTitle => 'คำเชิญชี้ไปที่อยู่ภายในเครื่อง';

  @override
  String get inviteLoopbackWarningBody =>
      'ผู้ร่วมงานบนเครื่องอื่นเข้าถึงเซิร์ฟเวอร์นี้ไม่ได้ เริ่มทันเนล (การตั้งค่า → การผสานรวม → แชร์เซิร์ฟเวอร์นี้) หรือผูกกับเครือข่ายเพื่อให้ผู้ใช้ภายนอกเครื่องเชื่อมต่อได้';

  @override
  String get inviteStatusOpen => 'เปิด';

  @override
  String get inviteStatusUsed => 'ใช้แล้ว';

  @override
  String get inviteStatusRevoked => 'เพิกถอนแล้ว';

  @override
  String get inviteStatusExpired => 'หมดอายุแล้ว';

  @override
  String inviteCreatedTime(String time) {
    return 'สร้างเมื่อ $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'หมดอายุ $date';
  }

  @override
  String get noActivityYet => 'ยังไม่มีกิจกรรม';

  @override
  String get couldNotLoadMembers => 'โหลดสมาชิกไม่ได้';

  @override
  String get couldNotLoadInvites => 'โหลดคำเชิญไม่ได้';

  @override
  String get couldNotLoadActivity => 'โหลดกิจกรรมไม่ได้';

  @override
  String get yourDevices => 'อุปกรณ์ของคุณ';

  @override
  String get yourDevicesDescription =>
      'ไคลเอนต์ที่จับคู่กับบัญชีของคุณบนเซิร์ฟเวอร์นี้';

  @override
  String get noOwnDevices => 'ยังไม่มีอุปกรณ์ที่จับคู่กับบัญชีของคุณ';

  @override
  String get renameDeviceTitle => 'เปลี่ยนชื่ออุปกรณ์';

  @override
  String get revokeDeviceTitle => 'เพิกถอนอุปกรณ์';

  @override
  String revokeDeviceConfirm(String label) {
    return 'เพิกถอน $label หรือไม่? จะถูกตัดการเชื่อมต่อทันทีและเข้าถึงเซิร์ฟเวอร์นี้ไม่ได้อีก';
  }

  @override
  String devicePairedTime(String time) {
    return 'จับคู่เมื่อ $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'เห็นล่าสุด $time';
  }

  @override
  String get deviceNeverSeen => 'ไม่เคยเชื่อมต่อ';

  @override
  String get deviceAwaitingApproval => 'รอการอนุมัติ';

  @override
  String get profileSectionLabel => 'โปรไฟล์';

  @override
  String get displayNameLabel => 'ชื่อที่แสดง';

  @override
  String get emailLabel => 'อีเมล';

  @override
  String get gitAuthorNameLabel => 'ชื่อผู้เขียน Git';

  @override
  String get gitAuthorEmailLabel => 'อีเมลผู้เขียน Git';

  @override
  String get profileSaved => 'บันทึกโปรไฟล์แล้ว';

  @override
  String get presenceOnline => 'ออนไลน์';

  @override
  String get presenceIdle => 'ว่าง';

  @override
  String get presenceTyping => 'กำลังพิมพ์…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'ใครออนไลน์';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'เปิดห้ามรบกวน';

  @override
  String get dndTooltipOff => 'ปิดห้ามรบกวน';

  @override
  String get startPresenting => 'เริ่มนำเสนอ';

  @override
  String get stopPresenting => 'หยุดนำเสนอ';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name กำลังนำเสนอ';
  }

  @override
  String get spotlightLeave => 'ออก';

  @override
  String typingIndicator(String name) {
    return '$name กำลังพิมพ์…';
  }

  @override
  String get ideTabNotes => 'โน้ต';

  @override
  String get ideSidebarAllViews => 'มุมมองทั้งหมด';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'มุมมองทั้งหมด (ซ่อน $count)';
  }

  @override
  String get ideSidebarPinView => 'ปักหมุดที่แถบข้าง';

  @override
  String get ideSidebarUnpinView => 'เลิกปักหมุดจากแถบข้าง';

  @override
  String get notesEmptyHint => 'เพิ่มโน้ตสำหรับใครก็ตามที่รับการสนทนานี้ต่อ…';

  @override
  String get notesEditTooltip => 'แก้ไขโน้ต';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'อัปเดตโดย $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name กำลังแก้ไข';
  }

  @override
  String get notesSaveFailed => 'บันทึกโน้ตไม่ได้';

  @override
  String get reactionAddTooltip => 'เพิ่มปฏิกิริยา';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'แสดงปฏิกิริยาด้วย $emoji';
  }

  @override
  String get reactionThumbsUp => 'ยกนิ้วโป้ง';

  @override
  String get reactionThumbsDown => 'คว่ำนิ้วโป้ง';

  @override
  String get reactionLaugh => 'หัวเราะ';

  @override
  String get reactionHooray => 'เยี่ยม';

  @override
  String get reactionConfused => 'สับสน';

  @override
  String get reactionHeart => 'หัวใจ';

  @override
  String get reactionRocket => 'จรวด';

  @override
  String get reactionEyes => 'ตา';

  @override
  String get commentReact => 'แสดงความรู้สึก';

  @override
  String get commentResolveThread => 'ปิดเธรด';

  @override
  String get commentReopenThread => 'เปิดเธรดอีกครั้ง';

  @override
  String get commentCopyLink => 'คัดลอกลิงก์ไปยังความคิดเห็น';

  @override
  String get commentCopyMarkdown => 'คัดลอกเป็น Markdown';

  @override
  String get commentCopyThreadMarkdown => 'คัดลอกเธรดเป็น Markdown';

  @override
  String get commentCopyPrompt => 'คัดลอกเป็นพรอมป์ต์';

  @override
  String get commentCopyThreadPrompt => 'คัดลอกเธรดเป็นพรอมป์ต์';

  @override
  String get commentSendToAgent => 'ส่งถึงเอเจนต์';

  @override
  String get commentDelete => 'ลบความคิดเห็น';

  @override
  String get commentEdit => 'แก้ไขความคิดเห็น';

  @override
  String get commentActions => 'การทำงานของความคิดเห็น';

  @override
  String get commentDeleteTitle => 'ลบความคิดเห็นนี้หรือไม่';

  @override
  String get commentDeleteBody => 'ระบบจะนำออกจาก pull request';

  @override
  String get commentSentToAgent => 'ส่งถึงเอเจนต์แล้ว';

  @override
  String get commentSendFailed => 'ส่งความคิดเห็นนี้ถึงเอเจนต์ไม่ได้';

  @override
  String get commentDeleteFailed => 'ลบความคิดเห็นนี้ไม่ได้';

  @override
  String get autonomyDialLabel => 'ความเป็นอิสระ';

  @override
  String get autonomyProposeOnly => 'เสนออย่างเดียว';

  @override
  String get autonomyActWithApproval => 'ทำเมื่อได้รับอนุมัติ';

  @override
  String get autonomyActFreely => 'ทำได้อย่างอิสระ';

  @override
  String get autonomyDefaultOption => 'ค่าเริ่มต้น';

  @override
  String get checkerLabel => 'ตัวตรวจ';

  @override
  String get checkerNone => 'ไม่มี';

  @override
  String get checkerCaption => 'ตัวตรวจรีวิวรันที่เสร็จแล้วของเอเจนต์อื่น';

  @override
  String get takeoverTooltip => 'เข้าควบคุม worktree';

  @override
  String get takeoverBannerSelf => 'คุณเข้าควบคุม worktree ของการสนทนานี้แล้ว';

  @override
  String takeoverBannerOther(String name) {
    return '$name เข้าควบคุม worktree ของการสนทนานี้แล้ว';
  }

  @override
  String get handBackButton => 'คืนงาน';

  @override
  String get handBackDialogTitle => 'คืน worktree';

  @override
  String get handBackDialogNoteHint => 'โน้ตไม่บังคับถึงเอเจนต์…';

  @override
  String takeoverFailed(String message) {
    return 'เข้าควบคุมไม่ได้: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'คืนงานไม่ได้: $message';
  }

  @override
  String get planReject => 'ปฏิเสธ';

  @override
  String get recentLabel => 'ล่าสุด';

  @override
  String get cheatSheetTitle => 'ทางลัดแป้นพิมพ์';

  @override
  String get cheatSheetGlobal => 'ทั่วไป';

  @override
  String get cheatSheetThisScreen => 'หน้าจอนี้';

  @override
  String get cheatSheetReservedInBrowser => 'สงวนในเบราว์เซอร์';

  @override
  String get keybindingCheatSheet => 'ทางลัดแป้นพิมพ์';

  @override
  String get keybindingUndo => 'เลิกทำ';

  @override
  String get keybindingRedo => 'ทำซ้ำ';

  @override
  String get undone => 'เลิกทำแล้ว';

  @override
  String get redone => 'ทำซ้ำแล้ว';

  @override
  String get undoFailed => 'เลิกทำไม่ได้';

  @override
  String get undoLabelTicketEdit => 'แก้ไขตั๋วงาน';

  @override
  String get undoLabelMessageEdit => 'แก้ไขข้อความ';

  @override
  String get undoLabelTodoStatus => 'สถานะสิ่งที่ต้องทำ';

  @override
  String get inboxTitle => 'กล่องขาเข้า';

  @override
  String get inboxReview => 'รีวิว';

  @override
  String get inboxOpen => 'เปิด';

  @override
  String get inboxAllCaughtUp => 'คุณตามทันหมดแล้ว';

  @override
  String get inboxGitHubDownTitle => 'GitHub อาจล่ม';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub รายงาน $status ดังนั้น pull request อาจหายจากรายการนี้ มิใช่ว่าเสร็จจริง';
  }

  @override
  String get inboxGitHubIdentityTitle => 'ยืนยันบัญชี GitHub ของคุณไม่ได้';

  @override
  String get inboxGitHubIdentityBody =>
      'กล่องขาเข้าเรียงตามว่าคุณเป็นใครบน GitHub จนกว่าจะโหลดได้จะว่าง แม้มี pull request รอคุณอยู่';

  @override
  String get inboxSeverityBlocking => 'ถูกบล็อก';

  @override
  String get inboxSeverityWaiting => 'กำลังรอ';

  @override
  String get inboxSeverityInfo => 'ข้อมูล';

  @override
  String get inboxSyncFailed => 'ซิงค์ไม่สำเร็จ';

  @override
  String get inboxNeedsYourAttention => 'ต้องการความสนใจของคุณ';

  @override
  String get inboxSectionNeedsYourReview => 'ต้องการการรีวิวของคุณ';

  @override
  String get inboxSectionReturnedToYou => 'คืนมาให้คุณ';

  @override
  String get inboxSectionApproved => 'อนุมัติแล้ว';

  @override
  String get inboxSectionDrafts => 'ฉบับร่าง';

  @override
  String get inboxSectionWaitingForReviewers => 'รอผู้รีวิว';

  @override
  String get inboxSectionMergingAndMerged => 'กำลังรวมและรวมล่าสุด';

  @override
  String get inboxSectionWaitingForAuthor => 'รอผู้เขียน';

  @override
  String get inboxColumnTitle => 'ชื่อเรื่อง';

  @override
  String get inboxColumnChanges => 'การเปลี่ยนแปลง';

  @override
  String get inboxColumnUpdated => 'อัปเดตแล้ว';

  @override
  String get inboxReviewApproved => 'อนุมัติแล้ว';

  @override
  String get inboxReviewChangesRequested => 'ขอให้แก้ไข';

  @override
  String get inboxHeroSubtitle =>
      'ทุก pull request ที่เกี่ยวข้องกับคุณ เรียงตามสิ่งที่เกิดต่อไป';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request ต้องการการรีวิวของคุณ',
      one: '1 pull request ต้องการการรีวิวของคุณ',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คืนมาให้คุณ $count รายการ',
      one: 'คืนมาให้คุณ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'การเปลี่ยนแปลงนั้นไม่ถูกบันทึกและถูกย้อนแล้ว';

  @override
  String get offlinePendingLabel => 'รอดำเนินการ';

  @override
  String get offlineSyncingLabel => 'กำลังซิงค์';

  @override
  String get copyLinkLabel => 'คัดลอกลิงก์ไปหน้านี้';

  @override
  String get agentsSectionLabel => 'เอเจนต์';

  @override
  String get fleetWorkersTitle => 'เวิร์กเกอร์';

  @override
  String get fleetWorkersSubtitle => 'เครื่องที่พร้อมรันงาน';

  @override
  String get fleetJobsTitle => 'งาน';

  @override
  String get fleetJobsSubtitle => 'งานที่กระจายทั่วกองเรือ';

  @override
  String get fleetNoWorkers =>
      'ยังไม่มีเวิร์กเกอร์ — เครื่องที่สองที่รัน `cc_worker --server <url>` จะเข้าร่วมกองเรือ';

  @override
  String get fleetNoJobs => 'ไม่มีงาน';

  @override
  String get fleetError => 'โหลดกองเรือไม่ได้';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คอร์',
      one: '1 คอร์',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'ยังไม่มี heartbeat';

  @override
  String fleetLastErrorLabel(String error) {
    return 'ข้อผิดพลาดล่าสุด: $error';
  }

  @override
  String get fleetDrain => 'ระบาย';

  @override
  String get fleetResume => 'ทำต่อ';

  @override
  String get fleetRevoke => 'เพิกถอน';

  @override
  String get fleetRemove => 'นำออก';

  @override
  String get fleetRevokeTitle => 'เพิกถอนเวิร์กเกอร์หรือไม่?';

  @override
  String fleetRevokeBody(String name) {
    return 'เพิกถอน $name หรือไม่? เซสชันจะจบและงานที่กำลังทำจะถูกมอบใหม่';
  }

  @override
  String get fleetRemoveTitle => 'นำเวิร์กเกอร์ออกหรือไม่?';

  @override
  String fleetRemoveBody(String name) {
    return 'นำ $name ออกจากกองเรือหรือไม่? การดำเนินการนี้ลบบันทึก';
  }

  @override
  String get fleetActionFailed => 'การกระทำล้มเหลว';

  @override
  String get fleetJobUnassigned => 'ยังไม่มอบหมาย';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max ครั้ง';
  }

  @override
  String get fleetPlacementReasons => 'การตัดสินใจจัดวาง';

  @override
  String get fleetNoPlacements => 'ยังไม่มีการตัดสินใจจัดวาง';

  @override
  String get fleetStatusOnline => 'ออนไลน์';

  @override
  String get fleetStatusDraining => 'กำลังระบาย';

  @override
  String get fleetStatusOffline => 'ออฟไลน์';

  @override
  String get fleetStatusIncompatible => 'เข้ากันไม่ได้';

  @override
  String get fleetStatusRevoked => 'เพิกถอนแล้ว';

  @override
  String get fleetJobStatusQueued => 'อยู่ในคิว';

  @override
  String get fleetJobStatusRunning => 'กำลังรัน';

  @override
  String get fleetJobStatusSucceeded => 'สำเร็จ';

  @override
  String get fleetJobStatusFailed => 'ล้มเหลว';

  @override
  String get fleetJobStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String get evalsNoSuites => 'ยังไม่มีชุด eval';

  @override
  String get evalsError => 'โหลด eval ไม่ได้';

  @override
  String get evalsStarterBadge => 'เริ่มต้น';

  @override
  String evalsDefaultBatch(int count) {
    return 'ชุดเริ่มต้น $count รายการ';
  }

  @override
  String get evalsRecentRuns => 'รันล่าสุด';

  @override
  String get evalsNoRuns => 'ยังไม่มีรัน';

  @override
  String get evalsPassRate => 'อัตราผ่าน';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'โดย $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Eval เสร็จ — ผ่าน $rate';
  }

  @override
  String get evalsRunFailed => 'รันชุดไม่ได้';

  @override
  String get evalsRun => 'รัน';

  @override
  String get evalsStatusQueued => 'อยู่ในคิว';

  @override
  String get evalsStatusRunning => 'กำลังรัน';

  @override
  String get evalsStatusPassed => 'ผ่าน';

  @override
  String get evalsStatusFailed => 'ล้มเหลว';

  @override
  String get bannerCalendarReconnect => 'เชื่อมต่ออีกครั้ง';

  @override
  String get bannerView => 'ดู';

  @override
  String get soundscapeTitle => 'ซาวด์สเคป';

  @override
  String get soundscapePlay => 'เล่น';

  @override
  String get soundscapePause => 'หยุดชั่วคราว';

  @override
  String get soundscapeMoodLabel => 'อารมณ์';

  @override
  String get soundscapeMoodFocus => 'โฟกัส';

  @override
  String get soundscapeMoodRelax => 'ผ่อนคลาย';

  @override
  String get soundscapeMoodSleep => 'นอน';

  @override
  String get soundscapeMoodRise => 'รุ่ง';

  @override
  String get soundscapeVolumeLabel => 'ระดับเสียง';

  @override
  String get soundscapeTuneLabel => 'ปรับ';

  @override
  String get soundscapeTuneMellow => 'นุ่ม';

  @override
  String get soundscapeTuneBright => 'สว่าง';

  @override
  String get soundscapeTuneEnergetic => 'มีพลัง';

  @override
  String get soundscapeTuneSpacy => 'โปร่ง';

  @override
  String get soundscapeTuneResetHint => 'แตะสองครั้งเพื่อรีเซ็ต';

  @override
  String get soundscapeSceneLabel => 'กำลังเล่น';

  @override
  String get soundscapeSceneLoading => 'กำลังจูนบรรยากาศ…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'ตำแหน่ง';

  @override
  String get soundscapeLocationDetecting => 'กำลังตรวจจับตำแหน่ง…';

  @override
  String get soundscapeLocationAutoNote => 'ตำแหน่งมาจากอุปกรณ์นี้';

  @override
  String get soundscapeRefreshWeather => 'รีเฟรชสภาพอากาศ';

  @override
  String get soundscapeAutoStartLabel => 'เริ่มกับโหมดโฟกัส';

  @override
  String get soundscapeAutoStartDescription =>
      'เล่นซาวด์สเคปอัตโนมัติเมื่อเริ่มเซสชันโฟกัส';

  @override
  String get soundscapeReturnToApp => 'กลับไปแอป';

  @override
  String get soundscapePopOut => 'แยกเครื่องเล่น';

  @override
  String get discussion => 'การอภิปราย';

  @override
  String get chat => 'แชท';

  @override
  String get saving => 'กำลังบันทึก…';

  @override
  String get saved => 'บันทึกแล้ว';

  @override
  String get saveFailed => 'บันทึกไม่ได้';

  @override
  String get commitAndPush => 'คอมมิตและพุช';

  @override
  String get commit => 'คอมมิต';

  @override
  String get commitAmend => 'คอมมิต (แก้)';

  @override
  String get commitAndSync => 'คอมมิตและซิงค์';

  @override
  String get scmSyncChanges => 'ซิงค์การเปลี่ยนแปลง';

  @override
  String get scmPublishBranch => 'เผยแพร่สาขา';

  @override
  String get scmSyncFailed => 'ซิงค์ไม่สำเร็จ';

  @override
  String get scmSyncDirty => 'คอมมิตหรือยกเลิกการเปลี่ยนแปลงก่อนซิงค์';

  @override
  String get scmSynced => 'ซิงค์แล้ว';

  @override
  String get scmPushRefused => 'การพุชถูกปฏิเสธ';

  @override
  String get scmPulledPushRefused => 'ดึงมาแล้ว แต่การพุชถูกปฏิเสธ';

  @override
  String get scmPushRefusedHint => 'รีโมตหรือฮุกปฏิเสธการอัปเดต';

  @override
  String get scmSelectBranch => 'เลือกสาขาที่จะเช็คเอาต์';

  @override
  String get scmCreateBranch => 'สร้างสาขาใหม่…';

  @override
  String get scmCreateBranchFrom => 'สร้างสาขาใหม่จาก…';

  @override
  String get scmCheckoutDetached => 'เช็คเอาต์แบบแยก…';

  @override
  String get scmBranchName => 'ชื่อสาขา';

  @override
  String get scmCreateBranchTitle => 'สร้างสาขา';

  @override
  String scmFromRef(String ref) {
    return 'จาก ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'สลับสาขาไม่ได้';

  @override
  String get scmCheckoutDirty => 'คอมมิตหรือยกเลิกการเปลี่ยนแปลงก่อนสลับสาขา';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'สลับไปที่ ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'แยกที่ ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'HEAD ที่แยกออก';

  @override
  String get scmNoBranches => 'ไม่มีสาขาที่ตรงกัน';

  @override
  String get scmBranches => 'สาขา';

  @override
  String get scmRemoteBranches => 'สาขาระยะไกล';

  @override
  String get scmTags => 'แท็ก';

  @override
  String get scmPickStartPoint => 'เลือกจุดเริ่มต้น';

  @override
  String get scmSwitchBranch => 'สลับสาขา';

  @override
  String get scmPullConflictTitle => 'การดึงจะทำให้เกิดความขัดแย้ง';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'การดึง $count คอมมิตไปที่ ⁨$branch⁩ จะขัดแย้งกับงานในสำเนานี้';
  }

  @override
  String get scmAskAi => 'ถาม AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'ดึง ⁨$branch⁩ ใน ⁨$repo⁩ สาขานี้ตามหลังอัปสตรีม $count คอมมิต และการดึงขัดแย้งกับงานในเครื่อง แก้ความขัดแย้งแล้วดึงให้เสร็จ';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'ข้อความ ($shortcut เพื่อคอมมิตบน “$branch”)';
  }

  @override
  String get committed => 'คอมมิตแล้ว';

  @override
  String get commitAmended => 'แก้คอมมิตแล้ว';

  @override
  String get commitFailed => 'คอมมิตไม่สำเร็จ';

  @override
  String get moreCommitActions => 'การกระทำคอมมิตเพิ่มเติม';

  @override
  String get sourceControl => 'การควบคุมซอร์ส';

  @override
  String get openInEditor => 'เปิดในตัวแก้ไข';

  @override
  String get regexTesterTitle => 'ทดสอบนิพจน์ปรกติ';

  @override
  String get regexTesterHint => 'พิมพ์ตัวอย่าง';

  @override
  String get regexMatch => 'ตรงกัน';

  @override
  String get regexNoMatch => 'ไม่ตรงกัน';

  @override
  String get regexInvalidPattern => 'รูปแบบไม่ถูกต้อง';

  @override
  String get symbolLookupNone => 'ไม่มีนิยามในดัชนีหรือในคำขอดึงนี้';

  @override
  String get symbolLookupInDiff => 'พบในคำขอดึงนี้';

  @override
  String get symbolLookupFromBase =>
      'จากเช็กเอาต์ฐาน — เวิร์กทรีของ PR นี้ยังไม่ได้จัดทำดัชนี';

  @override
  String get symbolImplementations => 'การใช้งาน';

  @override
  String symbolCallersCount(int count) {
    return '$count ผู้เรียก';
  }

  @override
  String get commitMessageHint => 'ข้อความคอมมิต';

  @override
  String get pushedToPr => 'พุชไป PR แล้ว';

  @override
  String get pushFailed => 'พุชไม่สำเร็จ';

  @override
  String get reviewFindings => 'ข้อค้นพบ';

  @override
  String get treeLabel => 'ต้นไม้';

  @override
  String get diffViewSettings => 'การตั้งค่ามุมมอง diff';

  @override
  String get splitViewLabel => 'แยก';

  @override
  String get unifiedViewLabel => 'รวม';

  @override
  String get wrapLines => 'ตัดบรรทัด';

  @override
  String get shiftClickSelectRange => 'Shift-คลิกเพื่อเลือกช่วง';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
      one: '1 ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'PR เล็ก — $files ประมาณ $minutes นาทีในการรีวิว';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'PR กลาง — $files กันเวลาประมาณ $minutes นาทีในการรีวิว';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'PR ใหญ่ — $files ลองแยกก่อนรีวิว';
  }

  @override
  String get searchInFiles => 'ค้นหาในไฟล์';

  @override
  String get showFileList => 'แสดงรายการไฟล์';

  @override
  String get searchInFilesHintField => 'ค้นหาในไฟล์…';

  @override
  String get searchInFilesHint => 'ค้นหาข้ามไฟล์ของ pull request';

  @override
  String get searchInWholeRepo => 'ค้นหาทั้งรีโพสิทอรี';

  @override
  String get searchInThisPullRequest => 'ค้นหาใน pull request นี้';

  @override
  String get searchNoResults => 'ไม่พบผลลัพธ์';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ผลลัพธ์',
      one: '1 ผลลัพธ์',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files ไฟล์',
      one: '1 ไฟล์',
    );
    return '$_temp0 ใน $_temp1';
  }

  @override
  String get discardChangesTitle => 'ทิ้งการเปลี่ยนแปลงหรือไม่?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
      one: '1 ไฟล์',
    );
    return 'ทิ้ง $_temp0 ไปที่ HEAD หรือไม่? เลิกทำไม่ได้';
  }

  @override
  String get discardAll => 'ทิ้งทั้งหมด';

  @override
  String get discardFailed => 'ทิ้งการเปลี่ยนแปลงไม่สำเร็จ';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
      one: '1 ไฟล์',
    );
    return 'ทิ้ง $_temp0 แล้ว';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted ไฟล์',
      one: '1 ไฟล์',
    );
    return 'ทิ้ง $_temp0; ข้าม $skipped (ยังไม่ติดตาม)';
  }

  @override
  String get prWorktreeUnavailable => 'เวิร์กสเปซยังไม่พร้อม';

  @override
  String get prWorktreeUnavailableHint =>
      'เตรียมไฟล์ของ pull request ไม่สำเร็จ เปิด pull request ใหม่เพื่อลองอีกครั้ง';

  @override
  String get timestampRelativeLabel => 'สัมพัทธ์';

  @override
  String get timestampRawLabel => 'เวลา';

  @override
  String get previewDeployment => 'การปรับใช้ตัวอย่าง';

  @override
  String previewDeploymentTab(String site) {
    return 'ตัวอย่าง: $site';
  }

  @override
  String get askForReview => 'ขอให้รีวิว…';

  @override
  String get closePrsConfirmTitle => 'ปิด pull request หรือไม่?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ปิด $count pull request หรือไม่?',
      one: 'ปิด 1 pull request หรือไม่?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ปิด $count pull request แล้ว',
      one: 'ปิด 1 pull request แล้ว',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มอบหมาย $count pull request แล้ว',
      one: 'มอบหมาย 1 pull request แล้ว',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ขอรีวิว $count pull request แล้ว',
      one: 'ขอรีวิว 1 pull request แล้ว',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การกระทำล้มเหลว',
      one: '1 การกระทำล้มเหลว',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'ไดอะแกรม';

  @override
  String get diagramViewSource => 'ดูซอร์ส';

  @override
  String get diagramHideSource => 'ซ่อนซอร์ส';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'ดูตัวอย่างไดอะแกรมไม่ได้ ($reason)';
  }

  @override
  String get planUnavailable => 'แผนใช้ไม่ได้';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ขั้นตอน',
      one: '1 ขั้นตอน',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'อนุมัติและรัน';

  @override
  String get planStatusProposed => 'แผน';

  @override
  String get planStatusApproved => 'อนุมัติแผนแล้ว';

  @override
  String get planStatusRejected => 'ปฏิเสธแผนแล้ว';

  @override
  String get planStatusSuperseded => 'แผนถูกแทนที่';

  @override
  String planRevisionLabel(int revision) {
    return 'ฉบับแก้ไข $revision';
  }

  @override
  String get planOpen => 'เปิดแผน';

  @override
  String get planTabTitle => 'แผน';

  @override
  String get planRefineTitle => 'ปรับปรุงแผน';

  @override
  String get planRefineHint => 'ต้องการให้เปลี่ยนอะไร?';

  @override
  String get planRejectTitle => 'ปฏิเสธแผน';

  @override
  String get planRejectReasonHint => 'ทำไม (ไม่บังคับ)';

  @override
  String get planStepsHeading => 'ขั้นตอน';

  @override
  String get planClarificationsHeading => 'คำชี้แจง';

  @override
  String planDependsOn(String steps) {
    return 'ขึ้นอยู่กับ $steps';
  }

  @override
  String get modeDegraded => 'ลดระดับ';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'โหมด $mode บน $adapter พึ่งแซนด์บ็อกซ์อย่างเดียว เครื่องมือไฟล์ของเอเจนต์เองไม่ถูกสกัด';
  }

  @override
  String get artifactUnavailable => 'อาร์ติแฟกต์ใช้ไม่ได้';

  @override
  String artifactRevisionLabel(int count) {
    return '$count ฉบับแก้ไข';
  }

  @override
  String get artifactShowMore => 'แสดงเพิ่ม';

  @override
  String get artifactShowLess => 'แสดงน้อยลง';

  @override
  String get artifactCopy => 'คัดลอก';

  @override
  String get artifactCopied => 'คัดลอกอาร์ติแฟกต์แล้ว';

  @override
  String get artifactsTabLabel => 'อาร์ติแฟกต์';

  @override
  String get ideTabMemory => 'หน่วยความจำ';

  @override
  String get spaceMemoryEmptyTitle => 'สเปซนี้ยังไม่มีหน่วยความจำ';

  @override
  String get spaceMemoryEmptyBody =>
      'ทุกการรันในสเปซนี้อ่านหน่วยความจำก่อนเริ่มทำงาน จดการตัดสินใจ แบบแผน และตำแหน่งของสิ่งต่าง ๆ แล้วแนบตั๋วงานและเอกสารที่สำคัญ';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'ทุกการรันในสเปซนี้อ่านหน่วยความจำก่อนเริ่มทำงาน ยังไม่มีใครเขียนไว้';

  @override
  String get spaceMemoryWrite => 'เขียนหน่วยความจำ';

  @override
  String get spaceMemoryEdit => 'แก้ไข';

  @override
  String get spaceMemoryEditorHint =>
      'การตัดสินใจ แบบแผน ตำแหน่งของสิ่งต่าง ๆ คำถามที่ยังค้างอยู่…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'อัปเดตโดย $name $time';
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
      other: '$countString จาก $limitString ตัวอักษร',
      one: '$countString จาก 1 ตัวอักษร',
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
          'เกินขีดจำกัดไป $overString ตัวอักษร ทำให้หน่วยความจำสั้นลงและแนบเอกสารสำหรับเนื้อหาที่ยาวกว่า',
      one:
          'เกินขีดจำกัดไป 1 ตัวอักษร ทำให้หน่วยความจำสั้นลงและแนบเอกสารสำหรับเนื้อหาที่ยาวกว่า',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'คุณอ่านหน่วยความจำนี้ได้แต่เปลี่ยนแปลงไม่ได้';

  @override
  String get spaceMemoryConflictTitle =>
      'หน่วยความจำมีการเปลี่ยนแปลงขณะที่คุณกำลังแก้ไข';

  @override
  String get spaceMemoryConflictBody =>
      'เปรียบเทียบฉบับที่บันทึกไว้กับฉบับร่างของคุณ แล้วโหลดฉบับที่บันทึกไว้ หรือบันทึกฉบับร่างของคุณทับลงไป';

  @override
  String get spaceMemoryConflictLatest => 'ฉบับที่บันทึกไว้';

  @override
  String get spaceMemoryConflictDraft => 'ฉบับร่างของคุณ';

  @override
  String get spaceMemoryConflictReload => 'โหลดฉบับที่บันทึกไว้';

  @override
  String get spaceMemoryConflictOverwrite => 'บันทึกฉบับร่างของฉันทับ';

  @override
  String get spaceMemoryAttachmentsTitle => 'แนบแล้ว';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString จาก $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'แนบตั๋วงานและเอกสารที่ทุกการรันในสเปซนี้ควรรู้';

  @override
  String get spaceMemoryAttach => 'แนบ';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'หน่วยความจำรองรับการแนบได้สูงสุด $limitString รายการ ลบรายการหนึ่งก่อนเพื่อแนบรายการอื่น',
      one:
          'หน่วยความจำรองรับการแนบได้สูงสุด 1 รายการ ลบรายการนั้นก่อนเพื่อแนบรายการอื่น',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'คุณอ่านไม่ได้';

  @override
  String get spaceMemoryAttachmentMissing => 'ถูกลบหรืออยู่ในถังขยะ';

  @override
  String get spaceMemoryKindTicket => 'ตั๋วงาน';

  @override
  String get spaceMemoryKindDocument => 'เอกสาร';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'แนบกับหน่วยความจำของสเปซ';

  @override
  String get spaceMemoryPickerSearch => 'ค้นหาตั๋วงานและเอกสาร';

  @override
  String get spaceMemoryPickerTickets => 'ตั๋วงาน';

  @override
  String get spaceMemoryPickerDocuments => 'เอกสาร';

  @override
  String get spaceMemoryPickerNoMatches => 'ไม่พบรายการที่ตรงกัน';

  @override
  String get spaceMemoryPickerAttached => 'แนบแล้ว';

  @override
  String get spaceMemoryRefusalConflict =>
      'หน่วยความจำเปลี่ยนไปตั้งแต่คุณเปิด โหลดฉบับที่บันทึกไว้แล้วลองอีกครั้ง';

  @override
  String get spaceMemoryRefusalTooLong =>
      'หน่วยความจำยาวเกินไป ทำให้สั้นลงและแนบเอกสารสำหรับเนื้อหาที่ยาวกว่า';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'หน่วยความจำแนบได้เต็มจำนวนแล้ว ลบหนึ่งรายการก่อน';

  @override
  String get artifactsEmptyTitle => 'ยังไม่มีอาร์ติแฟกต์';

  @override
  String get artifactsEmptyBody =>
      'เมื่อเอเจนต์เผยแพร่ตาราง กราฟ หรือไดอะแกรมที่นี่ จะปรากฏในรายการนี้';

  @override
  String get artifactRevisionPickerLabel => 'ฉบับแก้ไข';

  @override
  String get artifactRestoreRevision => 'กู้คืนฉบับนี้';

  @override
  String get artifactOpenInTab => 'เปิดในแท็บ';

  @override
  String get artifactTitleFallback => 'อาร์ติแฟกต์';

  @override
  String get providerGenerationLabel => 'ค่าเริ่มต้นการสร้าง';

  @override
  String get providerGenerationHint =>
      'เว้นช่องว่างเพื่อใช้ค่าเริ่มต้นของเอนด์พอยต์ โมเดลประกาศเพดานเอาต์พุตและสูตรสุ่มของตัวเอง การเสิร์ฟค่าอื่นอาจทำให้คุณภาพลด';

  @override
  String get providerMaxTokensLabel => 'โทเค็นเอาต์พุตสูงสุด';

  @override
  String get addModel => 'เพิ่มโมเดล';

  @override
  String get modelListTitle => 'รายการโมเดล';

  @override
  String get railProvidersGroup => 'ผู้ให้บริการ';

  @override
  String get railCustomProvidersGroup => 'ผู้ให้บริการที่กำหนดเอง';

  @override
  String get editModelSettings => 'แก้ไขการตั้งค่าโมเดล';

  @override
  String get modelIdLabel => 'ID โมเดล';

  @override
  String get modelIdImmutableHint =>
      'ID ที่เอนด์พอยต์เสิร์ฟ ตรึงเมื่ออยู่ในรายการแล้ว';

  @override
  String get contextWindowLabel => 'หน้าต่างบริบท';

  @override
  String get inputTypesLabel => 'ชนิดอินพุต';

  @override
  String get outputTypesLabel => 'ชนิดเอาต์พุต';

  @override
  String get modalityText => 'ข้อความ';

  @override
  String get modalityImage => 'รูปภาพ';

  @override
  String get modalityAudio => 'เสียง';

  @override
  String get modalityVideo => 'วิดีโอ';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'รีเซ็ตเป็นอัตโนมัติ';

  @override
  String get modelOverrideEdited => 'แก้ไขแล้ว';

  @override
  String get manualModelBadge => 'เพิ่มด้วยมือ';

  @override
  String get modelIdRequired => 'ใส่ ID โมเดล';

  @override
  String get modelTokensInvalid => 'ใส่จำนวนโทเค็นเป็นจำนวนเต็มบวก';

  @override
  String get removeModelAction => 'นำโมเดลออก';

  @override
  String removeModelConfirmTitle(String model) {
    return 'นำ $model ออกหรือไม่?';
  }

  @override
  String get removeModelConfirmBody =>
      'โมเดลจะออกจากรายการ และเอเจนต์ที่ตรึงกับมันจะหยุดทำงาน ผู้ให้บริการไม่ได้รับผลกระทบ';

  @override
  String get addModelProviderTitle => 'เพิ่มผู้ให้บริการโมเดล';

  @override
  String get addModelProviderDescription =>
      'กำหนดเอนด์พอยต์ API ที่กำหนดเองและโมเดลของมัน';

  @override
  String get modelListEmptyHint =>
      'ยังไม่ได้กำหนดโมเดล เพิ่มโมเดลเพื่อใช้ในแชท';

  @override
  String get addProviderModelsHint =>
      'โมเดลถูกดึงแบบสดเมื่อเอนด์พอยต์ตอบ เพิ่มด้วยมือเฉพาะเมื่อมันแสดงรายการเองไม่ได้';

  @override
  String get providerTemperatureLabel => 'Temperature';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'บันทึกค่าเริ่มต้นการสร้างแล้ว';

  @override
  String get providerGenerationInvalid =>
      'ตรวจค่า: โทเค็นเอาต์พุตสูงสุดและ top-k ต้องเป็นบวก temperature 0–2 top-p 0–1';

  @override
  String get providerGenerationOverridden => 'ถูกแทนที่';

  @override
  String get branchNotPushed => 'ยังไม่ได้พุช';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch” มีอยู่ในการสนทนานี้เท่านั้น';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub ยังไม่เคยเห็นสาขานี้ จึงยังใช้กับ pull request ไม่ได้ การเผยแพร่จะพุชคอมมิตที่มีใน worktree แล้ว — การเปลี่ยนแปลงที่ยังไม่คอมมิตถูกปล่อยไว้';

  @override
  String get publishBranch => 'เผยแพร่สาขา';

  @override
  String branchPublished(String branch) {
    return 'เผยแพร่ “$branch” ไป origin แล้ว';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'เผยแพร่สาขาแล้ว การเปลี่ยนแปลงที่ยังไม่คอมมิต $count รายการไม่ถูกรวม';
  }

  @override
  String get composePrLoadingBranches => 'กำลังโหลดสาขาจาก GitHub…';

  @override
  String get composePrBranchesFailed =>
      'โหลดสาขาจาก GitHub ไม่ได้ พิมพ์ชื่อสาขา หรือตรวจการเชื่อมต่อ GitHub';

  @override
  String get composePrSubtitleFromSpace =>
      'จากสาขาของการสนทนานี้ — เผยแพร่ก่อนหาก GitHub ยังไม่เห็น';

  @override
  String get obsTabInsights => 'ข้อมูลเชิงลึก';

  @override
  String get obsTabLive => 'สด';

  @override
  String get obsTabQuality => 'คุณภาพ';

  @override
  String get obsTabUsage => 'การใช้งาน';

  @override
  String get obsUsageTotalTokens => 'โทเค็นทั้งหมด';

  @override
  String get obsUsagePeakTokens => 'โทเค็นสูงสุด';

  @override
  String get obsUsageLongestSession => 'เซสชันยาวสุด';

  @override
  String get obsUsageCurrentStreak => 'สตรีคปัจจุบัน';

  @override
  String get obsUsageLongestStreak => 'สตรีคยาวสุด';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
      one: '1 วัน',
      zero: '0 วัน',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'กิจกรรมโทเค็น';

  @override
  String get obsUsageActivityModeLabel => 'โหมดกิจกรรมโทเค็น';

  @override
  String get obsUsageModeDaily => 'รายวัน';

  @override
  String get obsUsageModeWeekly => 'รายสัปดาห์';

  @override
  String get obsUsageModeCumulative => 'สะสม';

  @override
  String get obsUsageTimeRange => 'ช่วงเวลา';

  @override
  String get obsUsageTrendTitle => 'แนวโน้มโทเค็นรายวัน';

  @override
  String get obsUsageModelUsage => 'การใช้งานโมเดล';

  @override
  String get obsUsageTokensLabel => 'โทเค็น';

  @override
  String get obsUsageNoActivity => 'ยังไม่มีการใช้งานโทเค็นที่บันทึก';

  @override
  String get obsUsageOtherModels => 'อื่นๆ';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens โทเค็น';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'กิจกรรมโทเค็นจาก $start ถึง $end $activeDays วันที่ใช้งาน วันที่ยุ่งสุด $peak โทเค็น';
  }

  @override
  String get obsScreenSubtitle =>
      'การควบคุมเอเจนต์แบบสด การระบุค่าใช้จ่าย โควตา และสัญญาณคุณภาพ';

  @override
  String get obsRangeLast24h => '24 ชั่วโมงที่แล้ว';

  @override
  String get obsRangeLast7d => '7 วันที่แล้ว';

  @override
  String get obsRangeLast30d => '30 วันที่แล้ว';

  @override
  String get obsRangeAll => 'ทั้งหมด';

  @override
  String get obsAddFilter => 'เพิ่มตัวกรอง';

  @override
  String get obsFilterModel => 'โมเดล';

  @override
  String get obsFilterStatus => 'สถานะ';

  @override
  String get obsFilterRole => 'บทบาท';

  @override
  String get obsKpiTotalRuns => 'รันทั้งหมด';

  @override
  String get obsKpiTotalCost => 'ค่าใช้จ่ายทั้งหมด';

  @override
  String get obsKpiErrorRate => 'อัตราข้อผิดพลาด';

  @override
  String get obsKpiCacheRate => 'อัตราแคช';

  @override
  String get obsKpiTokensPerSec => 'โทเค็น / วินาที';

  @override
  String get obsKpiAvgLatency => 'ความหน่วงเฉลี่ย';

  @override
  String get obsKpiTtft => 'เวลาถึงโทเค็นแรก';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta เทียบช่วงก่อน';
  }

  @override
  String get obsChartActivity => 'กิจกรรม';

  @override
  String get obsChartCost => 'ค่าใช้จ่ายตามเวลา';

  @override
  String get obsLegendRuns => 'รัน';

  @override
  String get obsLegendErrors => 'ข้อผิดพลาด';

  @override
  String get obsAgentsTitle => 'เอเจนต์';

  @override
  String get obsShowFewerConversations => 'แสดงน้อยลง';

  @override
  String get obsConversationsTitle => 'การสนทนา';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แสดงการสนทนาทั้งหมด $count รายการ',
      one: 'แสดงการสนทนา 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'การสนทนา';

  @override
  String get obsFilterConversation => 'การสนทนา';

  @override
  String get obsRunsTitle => 'รัน';

  @override
  String get obsNoRunsInRange => 'ไม่มีรันในช่วงนี้';

  @override
  String get obsColTime => 'เวลา';

  @override
  String get obsColAgent => 'เอเจนต์';

  @override
  String get obsColStatus => 'สถานะ';

  @override
  String get obsColModel => 'โมเดล';

  @override
  String get obsColDuration => 'ระยะเวลา';

  @override
  String get obsColTokens => 'โทเค็น';

  @override
  String get obsColCost => 'ค่าใช้จ่าย';

  @override
  String get obsColErrors => 'ข้อผิดพลาด';

  @override
  String get obsColRuns => 'รัน';

  @override
  String get obsColAvgLatency => 'ความหน่วงเฉลี่ย';

  @override
  String get obsColLastActive => 'ใช้งานล่าสุด';

  @override
  String get obsStatusPending => 'รอดำเนินการ';

  @override
  String get obsStatusRunning => 'กำลังรัน';

  @override
  String get obsStatusCompleted => 'เสร็จแล้ว';

  @override
  String get obsStatusError => 'ข้อผิดพลาด';

  @override
  String get obsRosterEmpty => 'ยังไม่มีเอเจนต์';

  @override
  String get obsRosterEmptyDescription =>
      'จัดส่งเอเจนต์แล้วจะปรากฏที่นี่แบบสด — สถานะ เครื่องมือปัจจุบัน โทเค็น ค่าใช้จ่าย';

  @override
  String get obsKillAgent => 'ฆ่าเอเจนต์';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'ค่าใช้จ่ายตามบทบาท';

  @override
  String get obsCostByRoleSubtitle =>
      'เวิร์กสเปซนี้ใช้จ่ายที่ไหน ตามบทบาทเอเจนต์';

  @override
  String get obsRoleMain => 'หลัก';

  @override
  String get obsRoleSubagents => 'ซับเอเจนต์';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'หลัก: $main · ซับเอเจนต์: $sub';
  }

  @override
  String get obsTotal => 'ทั้งหมด';

  @override
  String get obsTokenModelTitle => 'โมเดลโทเค็น (5 แกน)';

  @override
  String get obsTokenModelSubtitle => 'ทุกโทเค็นที่เวิร์กสเปซนี้ใช้ ตามแกน';

  @override
  String get obsAxisInput => 'อินพุต';

  @override
  String get obsAxisOutput => 'เอาต์พุต';

  @override
  String get obsAxisReasoning => 'การให้เหตุผล';

  @override
  String get obsAxisCacheRead => 'อ่านแคช';

  @override
  String get obsAxisCacheWrite => 'เขียนแคช';

  @override
  String get obsTotalTokens => 'โทเค็นทั้งหมด';

  @override
  String get obsCacheDiscountNote =>
      'โทเค็นอ่านแคชถูกคิดเงินในอัตราส่วนลด จึงถูกกว่าอินพุตใหม่ในปริมาณเดียวกันมาก';

  @override
  String get obsByModelTitle => 'ตามโมเดล';

  @override
  String get obsByModelSubtitle => 'การใช้โทเค็นและค่าใช้จ่ายต่อโมเดล';

  @override
  String get obsNoModelUsage => 'ยังไม่มีการใช้งานโมเดลที่บันทึก';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รัน',
      one: '1 รัน',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'ต่อรัน';

  @override
  String get obsPerRunSubtitle => 'ค่าโทเค็นโดยทั่วไปของรันเดียว';

  @override
  String get obsMedianRunTokens => 'โทเค็นรันมัธยฐาน';

  @override
  String get obsMedianRunTokensSub => 'จุดกลางของทุกรัน';

  @override
  String get obsRunsInWorkspace => 'ในเวิร์กสเปซนี้';

  @override
  String get obsCostShare => 'ส่วนแบ่งค่าใช้จ่าย';

  @override
  String get obsQuotaConfiguredLimits => 'ขีดจำกัดที่ตั้งไว้';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'การใช้งานเทียบเพดานที่คุณตั้ง สถานะแย่สุดก่อน';

  @override
  String get obsQuotaAddLimit => 'เพิ่มขีดจำกัด';

  @override
  String get obsQuotaNoLimits =>
      'ยังไม่ได้ตั้งขีดจำกัดโควตา — เพิ่มหนึ่งรายการเพื่อติดตามการใช้งานเทียบเพดาน';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'ลบขีดจำกัด $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'รีเซ็ตใน $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'หน้าต่างการใช้งาน';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'การใช้งานที่สังเกตได้จากผู้ให้บริการทั้งหมด ไม่ใช้เพดาน';

  @override
  String get obsQuotaNoUsage => 'ยังไม่มีการใช้งานที่บันทึก';

  @override
  String get obsQuotaTokensUsed => 'โทเค็นที่ใช้';

  @override
  String get obsQuotaRequests => 'คำขอ';

  @override
  String get obsQuotaUnitTokens => 'โทเค็น';

  @override
  String get obsQuotaUnitRequests => 'คำขอ';

  @override
  String get obsQuotaUnitCost => 'ค่าใช้จ่าย';

  @override
  String get obsQuotaAddLimitTitle => 'เพิ่มขีดจำกัดโควตา';

  @override
  String get obsQuotaProviderLabel => 'ผู้ให้บริการ';

  @override
  String get obsQuotaWindowLabel => 'หน้าต่าง';

  @override
  String get obsQuotaUnitLabel => 'หน่วย';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'ขีดจำกัด ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'เป็นเซนต์สหรัฐ (500 = \$5.00)';

  @override
  String get obsQuotaStatusOk => 'ปกติ';

  @override
  String get obsQuotaStatusWarning => 'คำเตือน';

  @override
  String get obsQuotaStatusExhausted => 'หมดแล้ว';

  @override
  String get obsQuotaStatusUnknown => 'ไม่ทราบ';

  @override
  String get obsGoalNoActiveTitle => 'ไม่มีเป้าหมายที่ใช้งาน';

  @override
  String get obsGoalNoActiveBody =>
      'ตั้งเป้าหมายเพื่อให้อีเจนต์มีวัตถุประสงค์และงบโทเค็นไม่บังคับ เมื่อรันเสร็จ งบจะเต็มและเอเจนต์ถูกกระตุ้นให้ปิดงานเมื่อใกล้หมด';

  @override
  String get obsGoalSetGoal => 'ตั้งเป้าหมาย';

  @override
  String get obsGoalTokenBudget => 'งบโทเค็น';

  @override
  String obsGoalTokensLeft(String tokens) {
    return 'เหลือ $tokens';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (ไม่ได้ตั้งงบ)';
  }

  @override
  String get obsGoalTokensUsed => 'โทเค็นที่ใช้';

  @override
  String get obsGoalElapsed => 'ผ่านไปแล้ว';

  @override
  String get obsGoalWrapUp => 'ปิดงาน';

  @override
  String get obsGoalClear => 'ล้างเป้าหมาย';

  @override
  String get obsGoalFallbackTitle => 'เป้าหมาย';

  @override
  String get obsGoalSubtitle => 'งบโหมดเป้าหมาย';

  @override
  String get obsGoalStatusActive => 'ใช้งานอยู่';

  @override
  String get obsGoalStatusPaused => 'หยุดชั่วคราว';

  @override
  String get obsGoalStatusBudgetLimited => 'จำกัดงบ';

  @override
  String get obsGoalStatusComplete => 'เสร็จแล้ว';

  @override
  String get obsGoalStatusDropped => 'ยกเลิกแล้ว';

  @override
  String get obsGoalObjectiveLabel => 'วัตถุประสงค์';

  @override
  String get obsGoalBudgetLabel => 'งบโทเค็น (ไม่บังคับ)';

  @override
  String get obsGoalSetAction => 'ตั้งเป้าหมาย';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => '% สำเร็จ';

  @override
  String get obsBenchmarkPassed => 'ผ่าน';

  @override
  String get obsBenchmarkFailed => 'ล้มเหลว';

  @override
  String get obsBenchmarkErrors => 'ข้อผิดพลาด';

  @override
  String get obsBenchmarkSpend => 'ใช้จ่าย';

  @override
  String get obsBenchmarkCostPerTask => 'ค่าใช้จ่าย / งาน';

  @override
  String get obsBenchmarkTrials => 'การทดลอง';

  @override
  String get obsBenchmarkNoTrials => 'ยังไม่มีรันให้ให้คะแนน';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'และอีก $count',
      one: 'และอีก 1',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'ผ่าน';

  @override
  String get obsBenchmarkTrialFail => 'ไม่ผ่าน';

  @override
  String get obsBenchmarkTrialError => 'ข้อผิดพลาด';

  @override
  String get obsBenchmarkTrialRunning => 'กำลังรัน';

  @override
  String get obsBenchmarkReward => 'รางวัล';

  @override
  String get obsBenchmarkReport => 'รายงาน';

  @override
  String get obsBenchmarkCopyMarkdown => 'คัดลอก markdown';

  @override
  String get obsBenchmarkCopied => 'คัดลอกรายงานไปคลิปบอร์ดแล้ว';

  @override
  String get obsBehaviorCaption =>
      'สัญญาณความหงุดหงิดที่แยกจากข้อความของคุณเอง — เป็นการอ่านสุขภาพการสนทนา ไม่ใช่คะแนนของเอเจนต์ คำนวณในเครื่อง ไม่มีอะไรออกจากอุปกรณ์นี้';

  @override
  String get obsBehaviorMessagesAnalyzed => 'ข้อความที่วิเคราะห์';

  @override
  String get obsBehaviorTotalSignals => 'สัญญาณทั้งหมด';

  @override
  String get obsBehaviorYelling => 'ตะโกน';

  @override
  String get obsBehaviorProfanity => 'คำหยาบ';

  @override
  String get obsBehaviorAnguish => 'ความทุกข์';

  @override
  String get obsBehaviorNegation => 'การปฏิเสธ';

  @override
  String get obsBehaviorRepetition => 'การซ้ำ';

  @override
  String get obsBehaviorBlame => 'การตำหนิ';

  @override
  String get obsBehaviorConversationsTitle => 'การสนทนาที่หงุดหงิดที่สุด';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'เรียงตามความหนาแน่นของสัญญาณในข้อความของคุณ';

  @override
  String get obsBehaviorNoSignals => 'ไม่พบสัญญาณความหงุดหงิด — ราบรื่นดี';

  @override
  String obsBehaviorMessagesCount(String count) {
    return 'วิเคราะห์ข้อความแล้ว $count รายการ';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count สัญญาณ';
  }

  @override
  String get obsAgentStatusIdle => 'ว่าง';

  @override
  String get obsAgentKindSub => 'ซับ';

  @override
  String get noChecksOnCommit => 'ยังไม่มีการตรวจที่รันบนคอมมิตนี้';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังรัน — $count งาน',
      one: 'กำลังรัน — 1 งาน',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'การตรวจผ่านทั้งหมด — $count งาน',
      one: 'การตรวจผ่านทั้งหมด — 1 งาน',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เสร็จแล้ว — $count งาน',
      one: 'เสร็จแล้ว — 1 งาน',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total งาน',
      one: '1 งาน',
    );
    return '$failed จาก $_temp0 ไม่ผ่าน';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count งาน',
      one: '1 งาน',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matrix: $jobId';
  }

  @override
  String get jobLogsPending => 'บันทึกจะปรากฏที่นี่เมื่องานเสร็จ';

  @override
  String get jobLogsUnavailable => 'บันทึกใช้ไม่ได้สำหรับงานนี้';

  @override
  String get noLogsForStep => 'ไม่มีบันทึกที่จับได้สำหรับขั้นตอนนี้';

  @override
  String get jobLogsTruncated => 'บันทึกถูกตัด — แสดงเอาต์พุตล่าสุด';

  @override
  String get fullLog => 'บันทึกเต็ม';

  @override
  String get copyLogs => 'คัดลอกบันทึก';

  @override
  String get resizeGraph => 'ลากเพื่อปรับขนาดกราฟ';

  @override
  String workflowRunStartedAgo(String time) {
    return 'เริ่มเมื่อ $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'เสร็จเมื่อ $time';
  }

  @override
  String get chatBridgesTitle => 'สะพานแชท';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'กล่าวถึงบอทใน $provider เพื่อให้อีเจนต์ทำอะไร หรือร่างตั๋วงานด้วย $command';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'เชื่อมต่อ $provider';
  }

  @override
  String get chatDisconnectProvider => 'ยกเลิกการเชื่อมต่อ';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName ใน $teamName';
  }

  @override
  String get chatStateLive => 'สด';

  @override
  String get chatStateConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get chatStateError => 'ข้อผิดพลาดการเชื่อมต่อ';

  @override
  String get chatNotConnected => 'ยังไม่เชื่อมต่อ';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'สตรีมสดปิดสำหรับแอป $provider นี้ — คำตอบมาเป็นข้อความเดียว';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'เฉพาะแอดมินเชื่อมต่อ $provider สำหรับเวิร์กสเปซนี้ได้';
  }

  @override
  String chatConnectHint(String provider) {
    return 'สร้างแอป $provider แล้ววางข้อมูลรับรองที่นี่ Control Center เชื่อมออกไปยัง $provider ดังนั้นเซิร์ฟเวอร์นี้ไม่ต้องมีที่อยู่สาธารณะ';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'เปิดคอนโซล $provider';
  }

  @override
  String get chatOpenSetupGuide => 'คู่มือตั้งค่า';

  @override
  String get chatFieldBotToken => 'โทเค็นบอท';

  @override
  String get chatFieldAppToken => 'โทเค็นระดับแอป';

  @override
  String get chatFieldConfigRefreshToken => 'โทเค็นการตั้งค่าแอป';

  @override
  String chatFieldOptional(String label) {
    return '$label (ไม่บังคับ)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'ลิงก์บัญชี $provider ของฉัน';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'ลิงก์บัญชี $provider ของคุณเพื่อให้ข้อความที่คุณส่งที่นั่นถูกระบุว่าเป็นของคุณ';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'ลิงก์กับ $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'ลิงก์บัญชี $provider ของคุณ';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'ส่งรหัสนี้ถึงบอท $provider ทางข้อความส่วนตัว ใช้ได้ครั้งเดียวและหมดอายุใน 15 นาที';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'บัญชี $provider ของคุณลิงก์แล้ว — ข้อความที่คุณส่งที่นั่นถูกระบุว่าเป็นของคุณ';
  }

  @override
  String get chatLinkedAccounts => 'บัญชีที่ลิงก์';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'ยังไม่มีใครลิงก์บัญชี $provider ของตน';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บัญชีที่ลิงก์',
      one: '1 บัญชีที่ลิงก์',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · จับคู่ด้วยอีเมล';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · ลิงก์ด้วยรหัส';
  }

  @override
  String get chatUnlink => 'เลิกลิงก์';

  @override
  String get chatCustomizeBot => 'ปรับแต่งบอท';

  @override
  String get chatCustomizeBotDescription =>
      'เปลี่ยนชื่อบอท เปลี่ยนสิ่งที่มันพูดเกี่ยวกับตัวเอง หรือเปลี่ยนชื่อคำสั่งสแลช';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center ต้องมีโทเค็นการตั้งค่าแอปเพื่อแก้ไขบอท เชื่อมต่อใหม่และใส่หนึ่งอัน';

  @override
  String chatCreateAppTitle(String provider) {
    return 'สร้างแอป $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center สร้างแอป $provider ให้คุณได้ พร้อมสิทธิ์และเหตุการณ์ที่ถูกต้อง คุณจะทำต่อใน $provider แล้ววางข้อมูลรับรองที่นี่';
  }

  @override
  String get chatCreateApp => 'สร้างแอป';

  @override
  String get chatCreateAppCta => 'สร้างแอปให้ฉัน';

  @override
  String get chatAppNameLabel => 'ชื่อแอป';

  @override
  String get chatBotDisplayNameLabel => 'ชื่อบอท (สิ่งที่สมาชิกพิมพ์หลัง @)';

  @override
  String get chatDescriptionLabel => 'คำอธิบายสั้น';

  @override
  String get chatAgentDescriptionLabel => 'สิ่งที่บอทบอกว่าทำได้';

  @override
  String get chatCommandLabel => 'คำสั่งสแลช';

  @override
  String get chatDirectMessages => 'ข้อความตรง';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'ให้สมาชิกแชทกับบอทใน DM อาจต้องใช้แผน $provider แบบชำระเงิน';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider สร้างแอป $appId แล้ว';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'เหลืออีกไม่กี่ขั้นตอนและมีเพียง $provider ที่ทำได้:';
  }

  @override
  String get chatStepAppToken => 'สร้างโทเค็นระดับแอป';

  @override
  String get chatStepInstall => 'ติดตั้งแอป';

  @override
  String get chatOpenAppSettings => 'เปิดการตั้งค่าแอป';

  @override
  String get chatContinueToCredentials => 'วางข้อมูลรับรอง';

  @override
  String chatBotUpdated(String provider) {
    return 'อัปเดตบอทใน $provider แล้ว';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider เปลี่ยนสิทธิ์ของแอป ติดตั้งแอปใหม่เพื่อให้มีผล';
  }

  @override
  String get chatReinstallApp => 'ติดตั้งแอปใหม่';

  @override
  String chatIconNotEditable(String provider) {
    return 'ไอคอนของบอทเปลี่ยนได้เฉพาะในการตั้งค่าแอปของ $provider เอง';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'คุณสร้างใน $provider เองก็ได้ — ไม่ต้องใช้โทเค็น การตั้งค่าด้านบนเดินทางไปกับลิงก์';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'สร้างใน $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider เปิดในเบราว์เซอร์พร้อมการตั้งค่านี้กรอกไว้แล้ว สร้างแอปที่นั่น แล้วทำขั้นตอนเหล่านี้ให้เสร็จและกลับมาพร้อมโทเค็น';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider ไม่รายงานว่าสร้างแอปใด ดังนั้นการปรับแต่งบอทจากที่นี่ต้องมีโทเค็นการตั้งค่าแอปภายหลัง';
  }

  @override
  String get chatStepCreateApp => 'สร้างแอปจากการตั้งค่าที่กรอกไว้';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'เลือกเวิร์กสเปซใน $provider แล้วยืนยัน';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens พร้อมขอบเขต connections:write';

  @override
  String get chatStepInstallHint => 'Install app → คัดลอก bot user OAuth token';

  @override
  String get aboutAppVersion => 'เวอร์ชันแอป';

  @override
  String get aboutServerVersion => 'เซิร์ฟเวอร์ที่เชื่อมต่อ';

  @override
  String get aboutRpcCatalog => 'แคตตาล็อก RPC';

  @override
  String get aboutServerUnknown => 'ไม่ได้รายงาน';

  @override
  String get serverStaleTitle => 'เซิร์ฟเวอร์ที่มาพร้อมกันเก่ากว่าแอปนี้';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'cc_server ที่รันอยู่คือ $serverVersion ในขณะที่แอปนี้คือ $appVersion รีสตาร์ทแอปเพื่อใช้บิลด์เซิร์ฟเวอร์ล่าสุดที่มาพร้อมกัน';
  }

  @override
  String get serverStaleRemoteTitle =>
      'เซิร์ฟเวอร์ที่เชื่อมต่ออยู่เก่ากว่าแอปนี้';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'cc_server ที่เชื่อมต่ออยู่คือ $serverVersion ในขณะที่แอปนี้คือ $appVersion อัปเดตเซิร์ฟเวอร์และรีสตาร์ทโปรเซส cc_server ของเซิร์ฟเวอร์นั้น';
  }

  @override
  String get updateCheckButton => 'ตรวจหาอัปเดต';

  @override
  String get updateChecking => 'กำลังตรวจหาอัปเดต…';

  @override
  String get updateUpToDate => 'คุณใช้เวอร์ชันล่าสุดแล้ว';

  @override
  String get updateDeferredBusy =>
      'มีอัปเดตพร้อมแต่กำลังบันทึกการประชุม — จะถามหลังจบ';

  @override
  String get updateOpenedReleasesPage => 'เปิดหน้าเผยแพร่ในเบราว์เซอร์แล้ว';

  @override
  String get updateCheckFailed => 'ตรวจหาอัปเดตไม่สำเร็จ';

  @override
  String updateAvailableVersion(String version) {
    return 'มีเวอร์ชัน $version ให้ใช้';
  }

  @override
  String get updateBannerTitle => 'มี Control Center เวอร์ชันใหม่';

  @override
  String get updateBannerRefresh => 'รีเฟรช';

  @override
  String get updateBlockedRecording =>
      'การรีเฟรชถูกพักขณะบันทึกการประชุม — จะโหลดใหม่เมื่อจบ';

  @override
  String get settingsScopeYou => 'คุณ';

  @override
  String get settingsScopeWorkspace => 'เวิร์กสเปซ';

  @override
  String get settingsScopeServer => 'เซิร์ฟเวอร์';

  @override
  String get settingsProfile => 'โปรไฟล์และตัวตน';

  @override
  String get settingsYourDevices => 'อุปกรณ์ของคุณ';

  @override
  String get settingsWorkspaceGeneral => 'ทั่วไป';

  @override
  String get settingsServerConnection => 'การเชื่อมต่อและสถานะ';

  @override
  String get settingsModelProviders => 'ผู้ให้บริการโมเดล';

  @override
  String get settingsVoiceModels => 'โมเดลเสียงและการประชุม';

  @override
  String get settingsDiagnostics => 'การวินิจฉัยและความเป็นส่วนตัว';

  @override
  String get settingsAbout => 'เกี่ยวกับ';

  @override
  String get settingsProfileDescription =>
      'ชื่อ อีเมล และตัวตน git ของคุณในเวิร์กสเปซนี้ การสลับเวิร์กสเปซจะสลับเลเยอร์นี้ ชื่อผู้ใช้ การลงชื่อเข้าใช้ และอุปกรณ์ยังอยู่ที่บัญชีของคุณใน คุณ → โปรไฟล์';

  @override
  String get settingsServerConnectionDescription =>
      'เซิร์ฟเวอร์ที่ไคลเอนต์นี้คุยด้วย และวิธีที่เซิร์ฟเวอร์นี้ถูกแชร์ (mDNS, ทันเนล, รีเลย์)';

  @override
  String get settingsAboutDescription => 'ตัวตนของบิลด์และอัปเดต';

  @override
  String get settingsDiagnosticsDescription =>
      'การแยก การจัดทำดัชนี การซิงค์ การบันทึก และรายงานข้อขัดข้องของการติดตั้งนี้';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'นโยบายและแนวปฏิบัติที่ทุกคนในเวิร์กสเปซนี้ใช้ร่วมกัน';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'แม่แบบบันทึกและเสียงที่บันทึกไว้สำหรับการประชุมในเวิร์กสเปซนี้';

  @override
  String get settingsWorkspacePolicyLabel => 'นโยบายเวิร์กสเปซ';

  @override
  String get settingsWorkspacePolicyDescription =>
      'มีผลกับทุกสมาชิกและทุกเอเจนต์ในเวิร์กสเปซนี้';

  @override
  String get settingsSecretGlobsLabel => 'การยกเว้นพาธความลับ';

  @override
  String get settingsSecretGlobsHelp =>
      'glob บรรทัดละหนึ่ง พาธเหล่านี้ถูกซ่อนจากผู้ดูและแขกบนพื้นผิวที่มีโค้ด นอกเหนือจากค่าเริ่มต้นในตัว';

  @override
  String get settingsReviewConcurrencyLabel => 'การกระจายรีวิว';

  @override
  String get settingsReviewConcurrencyHelp =>
      'ผู้รีวิวกี่คนถูกจัดส่งขนานเมื่อไม่ได้ระบุจำนวน';

  @override
  String get settingsReviewLevelLabel => 'ระดับรีวิว';

  @override
  String get settingsReviewLevelHelp =>
      'รีวิว AI ลึกแค่ไหน และรายงานสิ่งที่พบล่วงหน้ามากแค่ไหน ไม่มีอะไรถูกทิ้ง — ระดับเบากว่าจะจัดกลุ่มข้อค้นพบเล็กแทนการตัดทิ้ง';

  @override
  String get reviewLevelLight => 'เบา';

  @override
  String get reviewLevelBalanced => 'สมดุล';

  @override
  String get reviewLevelThorough => 'ละเอียด';

  @override
  String get reviewLevelLightHint =>
      'ผู้รีวิวหนึ่งคน รายงานล่วงหน้าเฉพาะสิ่งที่สำคัญจริง';

  @override
  String get reviewLevelBalancedHint =>
      'ผู้รีวิวสามคนครอบคลุม QA สถาปัตยกรรม และการใช้งาน';

  @override
  String get reviewLevelThoroughHint =>
      'เพิ่มผู้เชี่ยวชาญด้านความปลอดภัยและประสิทธิภาพ และรายงานทุกอย่างที่พบ';

  @override
  String get askAiReviewAtLevel => 'รีวิวที่ระดับอื่น';

  @override
  String get reviewFindingResolve => 'แก้แล้ว';

  @override
  String get reviewFindingResolveHint =>
      'ทำเครื่องหมายข้อค้นพบนี้ว่าแก้แล้ว จะไม่นับกับรีวิว';

  @override
  String reviewConfirmerLabel(int number) {
    return 'ผู้รีวิว $number';
  }

  @override
  String get reviewFindingDismiss => 'ปิดทิ้ง';

  @override
  String get reviewFindingDismissHint =>
      'ไม่ใช่ปัญหาจริง ผู้รีวิวจะหยุดชี้รูปแบบนี้บน PR ครั้งหน้า';

  @override
  String get reviewFindingReopen => 'เปิดอีกครั้ง';

  @override
  String get reviewFindingStatusUndoLabel => 'สถานะข้อค้นพบ';

  @override
  String get reviewFindingDismissTitle => 'ปิดทิ้งข้อค้นพบนี้';

  @override
  String get reviewFindingDismissReasonHint => 'ทำไมจึงไม่ใช้? ผู้รีวิวจะอ่าน';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'อัปเดตข้อค้นพบไม่ได้: $error';
  }

  @override
  String get reviewStaleTitle => 'รีวิวนี้ล้าสมัย';

  @override
  String get reviewStaleBody =>
      'pull request เดินหน้าไปตั้งแต่รีวิวนี้รัน ข้อค้นพบอาจชี้โค้ดที่ไม่มีแล้ว';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'รีวิวที่ $sha';
  }

  @override
  String get reviewStaleRerun => 'รีวิวอีกครั้ง';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'รีวิวล้าสมัยบน #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title มีคอมมิตใหม่ตั้งแต่รีวิวล่าสุด';
  }

  @override
  String get reviewCategorySecurity => 'ความปลอดภัย';

  @override
  String get reviewCategoryStability => 'ความเสถียร';

  @override
  String get reviewCategoryDataIntegrity => 'ความสมบูรณ์ของข้อมูล';

  @override
  String get reviewCategoryCorrectness => 'ความถูกต้อง';

  @override
  String get reviewCategoryPerformance => 'ประสิทธิภาพ';

  @override
  String get reviewCategoryMaintainability => 'การดูแลรักษา';

  @override
  String get reviewEffortQuickWin => 'ได้เร็ว';

  @override
  String get reviewEffortModerate => 'ปานกลาง';

  @override
  String get reviewEffortHeavyLift => 'งานหนัก';

  @override
  String get reviewProposedFix => 'การแก้ไขที่เสนอ';

  @override
  String get reviewAiAgentPrompt => 'พรอมต์สำหรับเอเจนต์ AI';

  @override
  String get reviewCopyAiPrompt => 'คัดลอกพรอมต์';

  @override
  String get settingsWorkspaceAdminOnly =>
      'เฉพาะแอดมินเวิร์กสเปซเปลี่ยนสิ่งเหล่านี้ได้';

  @override
  String get settingsModelsTitle => 'โมเดล';

  @override
  String get settingsModelsDescription =>
      'โมเดลและความพยายามที่การรันได้รับเมื่อไม่มีการระบุ และโมเดลที่งานสั้น ๆ ใช้';

  @override
  String get settingsModelsDefaultTitle => 'โมเดลเริ่มต้น';

  @override
  String get settingsModelsDefaultDescription =>
      'การสนทนา โหนดไปป์ไลน์ และตารางเวลาที่ไม่ได้ระบุโมเดลจะรันด้วยโมเดลนี้ การสนทนาเปลี่ยนได้ตลอดเวลา';

  @override
  String get settingsModelsDefaultUnset => 'ยังไม่ได้ตั้งค่า';

  @override
  String get settingsModelsDefaultMissing =>
      'หากไม่มีค่าเริ่มต้น การรันที่ไม่ได้ระบุโมเดลจะถูกปฏิเสธจนกว่าจะมีคนเลือกโมเดล';

  @override
  String get settingsModelsSmallTaskTitle => 'โมเดลสำหรับงานสั้น ๆ';

  @override
  String get settingsModelsSmallTaskDescription =>
      'ชื่อเรื่อง บทสรุป และงานสั้น ๆ อื่น ๆ ใช้โมเดลนี้ อัตโนมัติจะเลือกโมเดลที่เร็วจากผู้ให้บริการของโมเดลเริ่มต้น';

  @override
  String get settingsModelsSmallTaskAutomatic => 'อัตโนมัติ';

  @override
  String get workspaceBudgetTitle => 'งบประมาณรายเดือน';

  @override
  String get workspaceBudgetDescription =>
      'ค่าใช้จ่ายสูงสุดของการรันในเวิร์กสเปซนี้ต่อหนึ่งเดือนตามปฏิทิน นับตาม UTC';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return 'ใช้ไป $spent จาก $limit ในเดือนนี้ ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return 'ใช้ไป $spent ในเดือนนี้ ยังไม่ได้ตั้งขีดจำกัด';
  }

  @override
  String get workspaceBudgetLimitLabel => 'ขีดจำกัดรายเดือน';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'ป้อนจำนวนที่มากกว่าศูนย์และไม่เกิน $max';
  }

  @override
  String get workspaceBudgetSave => 'บันทึกขีดจำกัด';

  @override
  String get workspaceBudgetRemove => 'ลบขีดจำกัด';

  @override
  String get workspaceBudgetHardStopTitle =>
      'พักการรันแบบไม่มีคนอยู่ที่ขีดจำกัด';

  @override
  String get workspaceBudgetHardStopDescription =>
      'เมื่อยอดใช้จ่ายของเดือนนี้ถึงวงเงิน การรันที่เริ่มโดยไม่มีคนพิมพ์ (ตารางเวลา เป้าหมาย การตอบกลับ pull request และรายงานจากการสนทนาย่อย) จะรอไม่เกิน 7 วันเพื่อให้มีวงเงินสูงขึ้นหรือถึงเดือนถัดไป และเอเจนต์จะเริ่มการสนทนาย่อยไม่ได้ การรันที่กำลังทำงานอยู่จะทำต่อจนเสร็จ และข้อความที่คนส่งยังเริ่มการรันได้ เมื่อปิดไว้ การถึงวงเงินจะบันทึกเป็นคำเตือนอย่างเดียว';

  @override
  String get workspaceBudgetBlockedTitle => 'ถึงขีดจำกัดรายเดือนแล้ว';

  @override
  String get workspaceBudgetBlockedBody =>
      'การรันที่ไม่มีคนเป็นผู้เริ่มกำลังรออยู่ และเอเจนต์เริ่มการสนทนาย่อยไม่ได้ เพิ่มหรือลบวงเงินเพื่อปล่อยการรันเหล่านั้น หรือรอจนถึงเดือนถัดไป';

  @override
  String get chatMyAccountsTitle => 'บัญชีแชทที่ลิงก์';

  @override
  String get settingsServerSso => 'ลงชื่อเข้าใช้ครั้งเดียว';

  @override
  String get settingsServerSsoDescription =>
      'การลงชื่อเข้าใช้ SAML และ OpenID Connect พร้อมการจัดหาผู้ใช้';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'ผู้ใช้ลงชื่อเข้าใช้ด้วยผู้ให้บริการนี้ได้';

  @override
  String get ssoEnabledDescriptionOn =>
      'การลงชื่อเข้าใช้ทำงานสำหรับผู้ให้บริการนี้';

  @override
  String get ssoIdpMetadataLabel => 'IdP metadata XML';

  @override
  String get ssoIdpMetadataHint => 'วาง EntityDescriptor XML ของ IdP';

  @override
  String get ssoEmailAttributeLabel => 'แอตทริบิวต์อีเมล';

  @override
  String get ssoDisplayNameAttributeLabel => 'แอตทริบิวต์ชื่อที่แสดง';

  @override
  String get ssoGroupsAttributeLabel => 'แอตทริบิวต์กลุ่ม';

  @override
  String get ssoIssuerLabel => 'URL ผู้ออก';

  @override
  String get ssoClientIdLabel => 'Client ID';

  @override
  String get ssoGroupsClaimLabel => 'เคลมกลุ่ม';

  @override
  String get ssoAutoMemberLabel =>
      'เพิ่มผู้ใช้เข้าทุกเวิร์กสเปซเมื่อลงชื่อเข้าใช้ครั้งแรก';

  @override
  String get ssoAutoMemberDescription => 'ปิดเพื่อต้องมีคำเชิญต่อเวิร์กสเปซ';

  @override
  String get ssoAllowJitLabel =>
      'จัดหาผู้ใช้ที่ไม่รู้จักเมื่อลงชื่อเข้าใช้ครั้งแรก';

  @override
  String get ssoAllowJitDescription =>
      'ปิดเพื่อปฏิเสธผู้ใช้ที่ไม่มีบัญชีอยู่แล้ว';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'รับการลงชื่อเข้าใช้ที่ไม่ถูกขอ (IdP เป็นผู้เริ่ม)';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'เข้มงวดสำหรับพอร์ทัล IdP ที่เปิดแอปโดยตรง';

  @override
  String get ssoWantResponseSignedLabel => 'ต้องมีซองคำตอบที่ลงนาม';

  @override
  String get ssoWantResponseSignedDescription => 'ต้องมีลายเซ็น assertion เสมอ';

  @override
  String get ssoTestConnectionButton => 'ทดสอบการเชื่อมต่อ';

  @override
  String get ssoTestConnectionOk => 'การเชื่อมต่อใช้งานได้:';

  @override
  String get ssoCopySpMetadata => 'คัดลอก SP metadata';

  @override
  String get ssoCopySpMetadataDone => 'คัดลอก SP metadata ไปคลิปบอร์ดแล้ว';

  @override
  String get ssoSavedToast => 'บันทึกการตั้งค่าลงชื่อเข้าใช้ครั้งเดียวแล้ว';

  @override
  String get ssoUnavailable =>
      'เซิร์ฟเวอร์นี้ไม่เปิดเผยการตั้งค่าลงชื่อเข้าใช้ครั้งเดียว อัปเดตไบนารีเซิร์ฟเวอร์แล้วลองอีกครั้ง';

  @override
  String get ssoScimCardTitle => 'การจัดหาผู้ใช้ (SCIM)';

  @override
  String get ssoScimDescription =>
      'ชี้ตัวเชื่อม SCIM ของผู้ให้บริการตัวตนไปยังเอนด์พอยต์ด้านล่างด้วย bearer token การเพิกถอนจะยกเลิกเซสชันและสิทธิ์เวิร์กสเปซภายในไม่กี่วินาที เซิร์ฟเวอร์ต้องเข้าถึงได้โดย IdP (ทันเนลหรือ URL สาธารณะ)';

  @override
  String get ssoScimEndpoint => 'เอนด์พอยต์ SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'ตั้ง URL สาธารณะของเซิร์ฟเวอร์หรือเปิดทันเนลก่อน';

  @override
  String get ssoScimRegenerate => 'สร้างโทเค็นใหม่';

  @override
  String get ssoScimRegenerateConfirm =>
      'สร้าง SCIM bearer token ใหม่หรือไม่? โทเค็นก่อนหน้าจะใช้ไม่ไดทันที';

  @override
  String get ssoScimTokenTitle => 'Bearer token';

  @override
  String get ssoScimTokenPresent => 'มีโทเค็นที่กำหนดค่าแล้ว';

  @override
  String get ssoScimTokenAbsent =>
      'ยังไม่มีโทเค็น — สร้างหนึ่งอันเพื่อเปิดใช้ SCIM';

  @override
  String get ssoScimTokenOnce => 'โทเค็น SCIM (แสดงครั้งเดียว)';

  @override
  String ssoSignInWith(String provider) {
    return 'ลงชื่อเข้าใช้ด้วย $provider';
  }

  @override
  String get ssoOpensBrowser => 'เปิดเบราว์เซอร์เพื่อลงชื่อเข้าใช้ให้เสร็จ';

  @override
  String get ssoWaitingForBrowser => 'กำลังรอเบราว์เซอร์ลงชื่อเข้าใช้ให้เสร็จ…';

  @override
  String get ssoBrowserOpenFailed =>
      'เปิดเบราว์เซอร์สำหรับการลงชื่อเข้าใช้ครั้งเดียวไม่ได้';

  @override
  String get ssoUseManualPairing => 'ลงชื่อเข้าใช้ด้วยคำเชิญหรือคีย์จับคู่แทน';

  @override
  String get ssoHideManualPairing => 'ซ่อนการจับคู่ด้วยมือ';

  @override
  String get ssoClientIdHint => 'ไคลเอนต์สาธารณะ (PKCE) — ไม่ต้องใช้ secret';

  @override
  String get ssoClientSecretLabel => 'Client secret (ไม่บังคับ)';

  @override
  String get ssoClientSecretHintUnset =>
      'จำเป็นเฉพาะไคลเอนต์ IdP แบบ confidential';

  @override
  String get ssoClientSecretHintSet => 'มี secret เก็บไว้ — เว้นว่างเพื่อคงไว้';

  @override
  String get ssoPairingToggle =>
      'อนุญาตการจับคู่ด้วยมือ (รหัสเชิญและคีย์จับคู่)';

  @override
  String get ssoPairingToggleDescription =>
      'ปิดเพื่อให้การเข้าร่วมเป็นการลงชื่อเข้าใช้ครั้งเดียวเท่านั้น — อุปกรณ์ใหม่มาผ่าน SSO อุปกรณ์ที่มีอยู่ยังใช้ได้';

  @override
  String get ssoPairConfirmTitle => 'เชื่อมต่อเซิร์ฟเวอร์หรือไม่?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'ข้อมูลรับรองการลงชื่อเข้าใช้สำหรับ $server มาถึง แต่ไม่ได้เริ่มการลงชื่อเข้าใช้จากแอปนี้ เชื่อมต่อเซิร์ฟเวอร์นี้หรือไม่?';
  }

  @override
  String get ssoPairConfirmConnect => 'เชื่อมต่อ';

  @override
  String get ssoPairConfirmCancel => 'ละเว้น';

  @override
  String get forgeConnections => 'โฮสต์โค้ด';

  @override
  String get connect => 'เชื่อมต่อ';

  @override
  String get disconnect => 'ยกเลิกการเชื่อมต่อ';

  @override
  String get notConnected => 'ยังไม่เชื่อมต่อ';

  @override
  String get checkingConnection => 'กำลังตรวจการเชื่อมต่อ…';

  @override
  String forgeTokenTitle(String forge) {
    return 'โทเค็น $forge';
  }

  @override
  String get settingsAudio => 'เสียง';

  @override
  String get settingsAudioDescription =>
      'ไมโครโฟน การป้อนด้วยเสียง การตรวจจับการประชุม และเอาต์พุตซาวด์สเคป';

  @override
  String get audioDevicesSection => 'อุปกรณ์เสียง';

  @override
  String get inputProfileSection => 'โปรไฟล์อินพุต';

  @override
  String get inputProfileVoiceIsolation => 'การแยกเสียงพูด';

  @override
  String get inputProfileVoiceIsolationHint =>
      'เสียงของคุณอยู่ด้านหน้า เสียงเพลง วิดีโอ และเสียงอื่นรอบตัวจะถูกลดระดับลงก่อนถอดเสียงการป้อนด้วยเสียงและการประชุม';

  @override
  String get inputProfileStudio => 'สตูดิโอ';

  @override
  String get inputProfileStudioHint =>
      'ไมโครโฟนตามที่เป็นอยู่ ไม่มีการประมวลผลใด ๆ เหมาะสำหรับห้องที่เงียบ หรือไมโครโฟนที่ปรับเสียงของตัวเองอยู่แล้ว';

  @override
  String get inputProfileCustom => 'กำหนดเอง';

  @override
  String get inputProfileCustomHint => 'เลือกการประมวลผลด้วยตัวคุณเอง';

  @override
  String get inputProfileEchoCancellation => 'การตัดเสียงสะท้อน';

  @override
  String get inputProfileEchoCancellationHint =>
      'ตัดเสียงที่คอมพิวเตอร์เครื่องนี้เล่นออกจากไมโครโฟน เพื่อไม่ให้วิดีโอหรือการโทรถูกบันทึกเป็นเสียงของคุณ';

  @override
  String get inputProfileNoiseSuppression => 'การลดเสียงรบกวน';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'ลดเสียงที่ไม่ใช่เสียงของคุณก่อนนำไปถอดเป็นข้อความ';

  @override
  String get voiceInputBehaviorSection => 'การป้อนด้วยเสียงและการประชุม';

  @override
  String get audioOutputDeviceTitle => 'อุปกรณ์เอาต์พุต';

  @override
  String get audioOutputDefaultHint =>
      'เสียงแอปทั้งหมดเล่นผ่านเอาต์พุตเริ่มต้นของระบบ';

  @override
  String get audioOutputGone =>
      'อุปกรณ์เอาต์พุตที่เลือกไม่ได้เชื่อมต่อแล้ว — ใช้ค่าเริ่มต้นของระบบจนกว่าคุณจะเลือกอันอื่น';

  @override
  String get reviewHubIntroBody =>
      'เอเจนต์วิเคราะห์ diff แผนที่พื้นที่ที่เปลี่ยน และสรุปคำตัดสินร่วม';

  @override
  String get reviewHubAlreadyRunning =>
      'มีรีวิวกำลังรันสำหรับ pull request นี้อยู่แล้ว';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'ตั้งแต่รีวิวล่าสุด: ปิดแล้ว $resolved · ใหม่ $added · ยังเปิด $open';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'รีวิวก่อนหน้าที่ $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'ส่งข้อค้นพบ $count รายการถึงเอเจนต์';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'ส่งที่เลือก $count รายการถึงเอเจนต์';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'แสดงความคิดเห็นที่เลือก $count รายการ';
  }

  @override
  String get webConnectStayConnected => 'เชื่อมต่อต่อไปบนอุปกรณ์นี้';

  @override
  String get webConnectStayConnectedDetail =>
      'เชื่อมต่อต่อไปบนอุปกรณ์นี้ (เก็บคีย์ในเบราว์เซอร์นี้)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'สร้างเวิร์กสเปซไม่สำเร็จ: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'คอมมิตเมื่อ $relative';
  }

  @override
  String get newConversation => 'การสนทนาใหม่';

  @override
  String get untitledConversation => 'การสนทนาไม่มีชื่อ';

  @override
  String get conversationTitleOptionalHint =>
      'ไม่บังคับ — เว้นว่างแล้วโมเดลชื่อจะตั้งให้อัตโนมัติ';

  @override
  String get contentSynthesizerUnavailable =>
      'ไม่มีเอเจนต์ Content synthesizer หรือไม่มีตัวรันที่ใช้งานได้';

  @override
  String get conversationTitleGenerate => 'สร้าง';

  @override
  String get conversationTitleNoMessages =>
      'ส่งข้อความก่อน ชื่อจะสร้างจากข้อความนั้น';

  @override
  String get conversationTitleGenerateFailed => 'สร้างชื่อไม่ได้ ลองอีกครั้ง';

  @override
  String get startThread => 'เริ่มเธรด';

  @override
  String get deleteSpaceConfirm => 'ลบสเปซนี้หรือไม่? ข้อความทั้งหมดจะหายไป';

  @override
  String threadTabTitle(String title) {
    return 'เธรด: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คำตอบ',
      one: '1 คำตอบ',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'คำตอบล่าสุด $time';
  }

  @override
  String get signInAgain => 'ลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get forgeSignInBannerTitle =>
      'ยังไม่ได้เชื่อมต่อโฮสต์โค้ดในพื้นที่ทำงานนี้';

  @override
  String get forgeSignInBannerBody =>
      'การลงชื่อเข้าใช้หมดอายุหรือถูกเพิกถอน หรือพื้นที่ทำงานนี้ใช้ GitHub App ของตัวเอง Pull request การรีวิว และการซิงก์รีโพซิทอรีจะหยุดชั่วคราวจนกว่าคุณจะลงชื่อเข้าใช้';

  @override
  String get forgeSignInBannerAction => 'ลงชื่อเข้าใช้';

  @override
  String get ticketing => 'ตั๋วงาน';

  @override
  String get ticketingProviderHelp =>
      'ที่อยู่ของตั๋วงาน Local เก็บไว้ใน Control Center';

  @override
  String providerComingSoon(String provider) {
    return '$provider (เร็วๆ นี้)';
  }

  @override
  String get ticketProviderLocal => 'ในเครื่อง';

  @override
  String get providerApps => 'แอปผู้ให้บริการ';

  @override
  String get providerAppsDescription =>
      'แอปที่เซิร์ฟเวอร์นี้ลงทะเบียนกับผู้ให้บริการแต่ละรายเอง ผู้ใช้ลงชื่อเข้าใช้ผ่านแอปเหล่านี้ และงานเบื้องหลังอย่าง webhook การโพลล์ และการซิงก์ทำงานบนแอปเหล่านี้ ไม่ใช่บนการลงชื่อเข้าใช้ของบุคคล';

  @override
  String get providerAppId => 'App id';

  @override
  String get providerPrivateKey => 'Private key';

  @override
  String get providerClientId => 'Client id';

  @override
  String get providerClientSecret => 'Client secret';

  @override
  String get providerCallbackUrl => 'Callback URL';

  @override
  String get providerAppFullyConfigured =>
      'เซิร์ฟเวอร์ทำหน้าที่เป็นตัวเองได้ และคนลงชื่อเข้าใช้ได้';

  @override
  String get providerAppServerOnly =>
      'เซิร์ฟเวอร์ทำหน้าที่เป็นตัวเองได้ เพิ่ม client id และ secret เพื่อให้คนลงชื่อเข้าใช้ได้';

  @override
  String get providerAppSignInOnly =>
      'คนลงชื่อเข้าใช้ได้ งานเบื้องหลังถอยไปใช้ข้อมูลรับรองของพวกเขา';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'ข้อมูลรับรองใช้งานได้ ติดตั้งบน: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'เปิดเบราว์เซอร์ไม่ได้ คัดลอกลิงก์แล้วลงชื่อเข้าใช้เอง';

  @override
  String get contextUsage => 'การใช้บริบท';

  @override
  String get contextUsageFull => 'เต็ม';

  @override
  String get contextUsageTokens => 'โทเค็น';

  @override
  String get contextSeeMore => 'ดูเพิ่ม';

  @override
  String get contextSegmentSystemPrompt => 'พรอมต์ระบบ';

  @override
  String get contextSegmentRules => 'กฎ';

  @override
  String get contextSegmentSkills => 'สกิล';

  @override
  String get contextSegmentToolDefinitions => 'คำจำกัดความเครื่องมือ';

  @override
  String get contextSegmentMcpTools => 'เครื่องมือ MCP และไดนามิก';

  @override
  String get contextSegmentDeferredTools => 'เครื่องมือที่โหลดตามต้องการ';

  @override
  String get contextSegmentSubagents => 'การสนทนาย่อย';

  @override
  String get contextSegmentMemory => 'หน่วยความจำ';

  @override
  String get contextSegmentConversation => 'การสนทนา';

  @override
  String get contextSegmentRunner => 'พรอมต์ของตัวรัน เครื่องมือ และงานในรอบ';

  @override
  String get contextUsageMeasured => 'รายงานโดยการเรียกโมเดลครั้งล่าสุด';

  @override
  String get contextUsageEstimated => 'ค่าประมาณจนกว่าการรันจะรายงานการใช้งาน';

  @override
  String get contextExplorerTitle => 'บริบท';

  @override
  String get contextExplorerEverything => 'ทุกอย่าง';

  @override
  String get contextExplorerSelectPart => 'เลือกส่วนเพื่อตรวจเนื้อหา';

  @override
  String get contextExplorerUnavailable => 'รายละเอียดบริบทใช้ไม่ได้';

  @override
  String get contextRetry => 'ลองใหม่';

  @override
  String get settingsFieldOptional => 'ไม่บังคับ';

  @override
  String get settingsFilterHint => 'กรองรายการนี้';

  @override
  String get settingsValueNotAvailable => 'ยังไม่พร้อมใช้';

  @override
  String get settingsNoEntriesYet => 'ยังไม่มีอะไรที่นี่';

  @override
  String get settingsChangedBadge => 'เปลี่ยนแล้ว';

  @override
  String get ssoConnectionCardDescription =>
      'เลือกวิธีที่คนลงชื่อเข้าใช้เซิร์ฟเวอร์นี้ แล้วเปิดการเชื่อมต่อนั้น';

  @override
  String get ssoUseSamlForSignIn => 'ใช้ SAML สำหรับลงชื่อเข้าใช้';

  @override
  String get ssoUseOidcForSignIn => 'ใช้ OpenID Connect สำหรับลงชื่อเข้าใช้';

  @override
  String get ssoSaveConnection => 'บันทึกการเชื่อมต่อ';

  @override
  String get ssoStateLive => 'สด';

  @override
  String get ssoStateConfiguredOff => 'กำหนดค่าแล้ว ปิด';

  @override
  String get ssoStateOnIncomplete => 'เปิด ไม่ครบ';

  @override
  String get ssoStateActive => 'ใช้งานอยู่';

  @override
  String get ssoStateAllowed => 'อนุญาตแล้ว';

  @override
  String get ssoStateNoToken => 'ไม่มีโทเค็น';

  @override
  String get ssoSummaryDirectorySync => 'ซิงค์ไดเรกทอรี';

  @override
  String get ssoSummaryManualPairing => 'การจับคู่ด้วยมือ';

  @override
  String get ssoNoMethodLiveNote =>
      'ยังไม่มีวิธีลงชื่อเข้าใช้ที่ทำงาน อุปกรณ์ใหม่เข้าร่วมด้วยคำเชิญหรือคีย์จับคู่จนกว่าคุณจะตั้งการเชื่อมต่อแล้วเปิดใช้';

  @override
  String get ssoMethodSamlBlurb =>
      'สำหรับผู้ให้บริการตัวตนที่พูด SAML 2.0 เช่น Okta, Entra ID หรือ Google Workspace';

  @override
  String get ssoMethodOidcBlurb =>
      'สำหรับผู้ให้บริการตัวตนที่พูด OpenID Connect มักตั้งค่าง่ายกว่าในสองแบบ';

  @override
  String get ssoGroupIdentityProvider => 'ผู้ให้บริการตัวตน';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'assertion มาจากไหน และเซิร์ฟเวอร์นี้ตรวจสอบอย่างไร';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'issuer ใดที่เซิร์ฟเวอร์นี้เชื่อถือ และไคลเอนต์ที่ยืนยันตัวตนเป็น';

  @override
  String get ssoSpEntityIdShortLabel => 'SP entity ID';

  @override
  String get ssoSpEntityIdDescription =>
      'เว้นว่างเพื่อ derive จาก URL ของเซิร์ฟเวอร์';

  @override
  String get ssoIssuerDescription =>
      'URL ฐานที่เสิร์ฟเอกสาร discovery ของผู้ให้บริการ';

  @override
  String get ssoSecretStored => 'เก็บแล้ว';

  @override
  String get ssoGroupHandoff => 'สิ่งที่ผู้ให้บริการตัวตนของคุณต้องการ';

  @override
  String get ssoGroupHandoffDescription =>
      'วางสิ่งเหล่านี้ในแอปพลิเคชันที่คุณสร้างที่ผู้ให้บริการ';

  @override
  String get ssoOriginUnknownTitle => 'เซิร์ฟเวอร์นี้ไม่ทราบ URL สาธารณะ';

  @override
  String get ssoOriginUnknownBody =>
      'URL ลงชื่อเข้าใช้และ callback สร้างจากมัน ดังนั้นผู้ให้บริการเข้าถึงเซิร์ฟเวอร์นี้ไม่ได้จนกว่าจะตั้งค่า เพิ่ม URL สาธารณะหรือเปิดทันเนลที่ เซิร์ฟเวอร์ → การเชื่อมต่อ';

  @override
  String get ssoAcsUrlLabel => 'Assertion consumer service (ACS) URL';

  @override
  String get ssoAcsUrlDescription =>
      'ที่ที่ผู้ให้บริการโพสต์ assertion ที่ลงนาม';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Service provider entity ID';

  @override
  String get ssoMetadataUrlLabel => 'SP metadata URL';

  @override
  String get ssoMetadataUrlDescription =>
      'ผู้ให้บริการที่นำเข้า metadata สามารถดึงจากที่นี่แทน';

  @override
  String get ssoRedirectUriLabel => 'Redirect URI';

  @override
  String get ssoRedirectUriDescription =>
      'เพิ่มสิ่งนี้ใน redirect URI ที่อนุญาตของแอปพลิเคชันผู้ให้บริการ';

  @override
  String get ssoSignInUrlLabel => 'URL ลงชื่อเข้าใช้';

  @override
  String get ssoSignInUrlDescription =>
      'ส่งคนมาที่นี่เพื่อเริ่มลงชื่อเข้าใช้ครั้งเดียว';

  @override
  String get ssoGroupAttributeMapping => 'การจับคู่แอตทริบิวต์';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'เคลมใดถือแต่ละฟิลด์ คงค่าเริ่มต้นไว้เว้นแต่ผู้ให้บริการเปลี่ยนชื่อ';

  @override
  String get ssoGroupAccess => 'การเข้าถึงและบทบาท';

  @override
  String get ssoGroupAccessDescription =>
      'คนที่ลงชื่อเข้าใช้สำเร็จได้รับอนุญาตให้ทำอะไร';

  @override
  String get ssoDefaultRoleShortLabel => 'บทบาทเริ่มต้น';

  @override
  String get ssoDefaultRoleDescription =>
      'ให้กับใครก็ตามที่กลุ่มไม่ตรงกับการจับคู่ด้านล่าง';

  @override
  String get ssoRoleMapShortLabel => 'การจับคู่กลุ่มกับบทบาท';

  @override
  String get ssoRoleMapDescription =>
      'กลุ่มที่ตรงแรกมีผล ไม่สามารถให้บทบาทเจ้าของด้วยวิธีนี้';

  @override
  String get ssoRoleMapGroupHint => 'ชื่อกลุ่มจากผู้ให้บริการของคุณ';

  @override
  String get ssoRoleMapAdd => 'เพิ่มการจับคู่';

  @override
  String get ssoRoleMapEmpty => 'ไม่มีการจับคู่ — ทุกคนได้บทบาทเริ่มต้น';

  @override
  String get ssoClockSkewShortLabel => 'ความคลาดเคลื่อนนาฬิกา';

  @override
  String get ssoClockSkewDescription =>
      'วินาทีที่ยอมรับได้บนเวลาของ assertion 90 เหมาะกับผู้ให้บริการส่วนใหญ่';

  @override
  String get ssoScimGenerate => 'สร้างโทเค็น';

  @override
  String get ssoScimTokenOnceBody =>
      'คัดลอกไปคลิปบอร์ดแล้ว แสดงครั้งเดียวและกู้คืนไม่ได้ ดังนั้นวางในผู้ให้บริการตอนนี้';

  @override
  String get ssoPairingCardTitle => 'การจับคู่ด้วยมือ';

  @override
  String get ssoPairingCardDescription =>
      'ทางอื่นเข้าเซิร์ฟเวอร์นี้: รหัสเชิญและคีย์จับคู่ สำหรับอุปกรณ์ที่ไม่ผ่านการลงชื่อเข้าใช้ครั้งเดียว';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count จาก $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'ยังไม่เชื่อมต่อผู้ให้บริการ ดังนั้นรันไทม์เอเจนต์ในตัวไม่มีอะไรให้รัน เพิ่มคีย์ API หรือลงชื่อเข้าใช้ด้านล่าง';

  @override
  String get providersFilterHint => 'กรองผู้ให้บริการ';

  @override
  String get providersNoneMatch => 'ไม่มีอะไรตรงกับตัวกรองนี้';

  @override
  String get providerDeniedHereTitle => 'ปฏิเสธในเวิร์กสเปซนี้';

  @override
  String get providerDeniedHereBody =>
      'เอเจนต์ที่นี่ใช้ผู้ให้บริการนี้ไม่ได้ แม้เชื่อมต่อแล้ว เวิร์กสเปซอื่นไม่ได้รับผลกระทบ';

  @override
  String get providerNeedsSignIn => 'ลงชื่อเข้าใช้เพื่อใช้ผู้ให้บริการนี้';

  @override
  String get providerNeedsApiKey => 'เพิ่มคีย์ API เพื่อใช้ผู้ให้บริการนี้';

  @override
  String get providerApiKeyLabel => 'คีย์ API';

  @override
  String get providerGenerationDefaults => 'ค่าเริ่มต้นผู้ให้บริการ';

  @override
  String get providerNoModelsYet =>
      'ยังไม่มีโมเดลที่รายงาน เชื่อมต่อผู้ให้บริการ แล้วซิงค์';

  @override
  String get providerModelsFilterHint => 'กรองโมเดล';

  @override
  String get adaptersNoneReadyNote =>
      'ไม่พบ CLI ของตัวรันในแคตตาล็อกบนเครื่องนี้ ติดตั้งหนึ่งตัว แล้วรีเฟรช';

  @override
  String get adaptersFilterHint => 'กรองตัวรัน';

  @override
  String get adaptersLaunchGroup => 'เปิดใช้';

  @override
  String get adaptersLaunchGroupDescription =>
      'สิ่งที่ตัวรันนี้ได้รับเมื่อเอเจนต์เริ่ม ตั้งค่าเหล่านี้ก่อนติดตั้ง CLI ได้ถ้าต้องการ';

  @override
  String get adaptersEnvNone => 'ยังไม่ได้ตั้ง';

  @override
  String adaptersEnvCount(int count) {
    return 'ตั้งแล้ว $count';
  }

  @override
  String get adapterArgumentsDescription =>
      'ต่อท้ายบรรทัดคำสั่งของตัวรันทุกครั้งที่เปิดใช้';

  @override
  String get settingsStateFailed => 'ล้มเหลว';

  @override
  String get providerAppsGroupServer => 'ทำหน้าที่เป็นเซิร์ฟเวอร์';

  @override
  String get providerAppsGroupServerDescription =>
      'ใช้โดยเวิร์กสเปซที่ทำตามแอปสำหรับลงชื่อเข้าใช้ของเซิร์ฟเวอร์นี้ เวิร์กสเปซที่ใช้แอปของตัวเองจะตั้งค่า App ของตนที่ เวิร์กสเปซ → การผสานรวม';

  @override
  String get providerAppsGroupPrConversations => 'การสนทนา pull request';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'วิธีที่นักพัฒนาจะคุยกับเซิร์ฟเวอร์นี้บน GitHub ในเวิร์กสเปซที่ทำตามเซิร์ฟเวอร์นี้ เวิร์กสเปซที่ใช้แอปของตัวเองจะมีบอตของตัวเองที่ เวิร์กสเปซ → การผสานรวม ใช้งานได้โดยไม่ต้องมี webhook หรือ URL สาธารณะ เซิร์ฟเวอร์จะโพลเอง';

  @override
  String get providerAppBotLogin => 'ล็อกอินบอท';

  @override
  String get providerAppBotLoginEmpty => 'ทดสอบการเชื่อมต่อเพื่อแก้ล็อกอินบอท';

  @override
  String get providerAppAskOnGitHub => 'ถามบน GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'กล่าวถึงล็อกอินบอทด้านบนในความคิดเห็น pull request — ส่วนต่อท้าย [bot] ไม่บังคับ — เพื่อขอรีวิวหรือถามคำถาม ตอบในเธรดรีวิวของมัน หรือเพิ่มป้าย `ai-review` เพื่อขอรีวิว';

  @override
  String get providerAppsGroupSignIn => 'ลงชื่อเข้าใช้คน';

  @override
  String get providerAppsGroupSignInDescription =>
      'ให้แต่ละสมาชิกเชื่อมต่อบัญชีของตัวเองและได้ข้อมูลรับรองของตัวเอง';

  @override
  String get providerAppCapActsAsServer => 'ทำหน้าที่เป็นเซิร์ฟเวอร์';

  @override
  String get providerAppCapSignsIn => 'ลงชื่อเข้าใช้คน';

  @override
  String get portLabel => 'พอร์ต';

  @override
  String get mcpBridgedToolsLabel => 'เครื่องมือ';

  @override
  String get guardrailFamilyFiles => 'ไฟล์';

  @override
  String get guardrailFamilyGit => 'Git และ pull request';

  @override
  String get guardrailFamilyMachine => 'เครื่องและเครือข่าย';

  @override
  String get guardrailFamilyControl => 'ความลับและเวิร์กสเปซ';

  @override
  String get guardrailScopeFieldLabel => 'กำลังแก้ไขกฎสำหรับ';

  @override
  String get guardrailScopeFieldDescription =>
      'ขอบเขตที่แคบกว่ามีผลเหนือที่กว้างกว่า กฎที่ตั้งที่นี่ใช้ทับสิ่งที่สืบทอด';

  @override
  String get guardrailClearAllHere => 'ล้างทั้งหมด';

  @override
  String get guardrailFamilyCommands => 'คำสั่ง';

  @override
  String get guardrailStandingApproval => 'การอนุมัติที่มีผลต่อเนื่อง';

  @override
  String guardrailEntryAllow(String what) {
    return 'อนุญาต: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'ถามก่อน: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'ปฏิเสธ: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'สาขา $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'พาธ $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'โฮสต์ $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'คำสั่ง $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'เครื่องมือ $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'คำสั่งที่ขึ้นต้นด้วย $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'ไม่เกิน $count รายการพร้อมกัน';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'ไม่เกิน $amount เซนต์';
  }

  @override
  String get guardrailCoversEverything => 'การกระทำประเภทนี้ทั้งหมด';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'โดย $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'หมดอายุ $time';
  }

  @override
  String get guardrailEntryNoEnd => 'จนกว่าจะเพิกถอน';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'เพิกถอน: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'เพิกถอนไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get guardrailEntryInactive => 'ไม่มีผลขณะถูกปฏิเสธ';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อนุญาตใน $count กรณีที่ระบุไว้ด้านล่าง',
      one: 'อนุญาตใน 1 กรณีที่ระบุไว้ด้านล่าง',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'การอนุมัติที่มีผลต่อเนื่องทั้งเวิร์กสเปซ $count รายการใช้กับที่นี่ด้วย',
      one: 'การอนุมัติที่มีผลต่อเนื่องทั้งเวิร์กสเปซ 1 รายการใช้กับที่นี่ด้วย',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'มีการอนุมัติที่มีผลต่อเนื่อง $count รายการที่ตั้งไว้สำหรับสเปซหรือเอเจนต์เดี่ยว ๆ เลือก สเปซ หรือ เอเจนต์ ด้านบนเพื่อดู',
      one:
          'มีการอนุมัติที่มีผลต่อเนื่อง 1 รายการที่ตั้งไว้สำหรับสเปซหรือเอเจนต์เดียว เลือก สเปซ หรือ เอเจนต์ ด้านบนเพื่อดู',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'แซนด์บ็อกซ์';

  @override
  String get sandboxingCardDescription =>
      'ว่างานเอเจนต์รันแยกจากโฮสต์นี้หรือไม่ และเอเจนต์ที่แยกยังเข้าถึงอะไรได้';

  @override
  String get sandboxBackendNoneActive => 'โฮสต์ ไม่แยก';

  @override
  String get sandboxSummaryHost => 'โฮสต์';

  @override
  String get sandboxGroupIsolation => 'การแยก';

  @override
  String get sandboxGroupIsolationDescription =>
      'โพรเซสและการเขียนไฟล์ของเอเจนต์เกิดที่ไหนจริง';

  @override
  String get sandboxGroupAgentActions => 'สิ่งที่เอเจนต์ทำได้';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'การพุช การเปิด pull request และการเข้าถึงเครือข่าย จะอนุญาต ถามก่อน หรือปฏิเสธ กำหนดได้ในสิทธิ์ของเอเจนต์';

  @override
  String get sandboxBackendFieldDescription =>
      'อัตโนมัติเลือกอันที่แข็งสุดที่โฮสต์นี้รองรับ ตรึงอันหนึ่งเพื่อไม่ให้เปลี่ยนเอง';

  @override
  String get sandboxSummaryInForce => 'มีผล';

  @override
  String get rigsInstallHintLabel => 'วิธีติดตั้ง';

  @override
  String get rigsStarting => 'กำลังเริ่ม';

  @override
  String get rigsResidentMemory => 'หน่วยความจำที่ใช้อยู่';

  @override
  String get notInstalledLabel => 'ยังไม่ได้ติดตั้ง';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method มีการเปลี่ยนแปลงที่ยังไม่บันทึก';
  }

  @override
  String get collapseComment => 'ยุบความคิดเห็น';

  @override
  String get expandComment => 'ขยายความคิดเห็น';

  @override
  String get suggestedChange => 'การเปลี่ยนแปลงที่เสนอ';

  @override
  String get emptyComment => 'ความคิดเห็นว่าง';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คำตอบ',
      one: '1 คำตอบ',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การสนทนาที่ยังไม่ได้แก้ไข',
      one: '1 การสนทนาที่ยังไม่ได้แก้ไข',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'รีวิวที่ค้าง';

  @override
  String failedToResolveConversation(String error) {
    return 'อัปเดตการสนทนาไม่ได้: $error';
  }

  @override
  String get addSingleComment => 'เพิ่มความคิดเห็นเดี่ยว';

  @override
  String get addToReview => 'เพิ่มในรีวิว';

  @override
  String get startAReview => 'เริ่มรีวิว';

  @override
  String get commentModeAgent => 'เอเจนต์';

  @override
  String get commentModeComment => 'ความคิดเห็น';

  @override
  String get commentModeReview => 'รีวิว';

  @override
  String get commentDestination => 'ปลายทางของความคิดเห็น';

  @override
  String get commentHintAgent => 'ส่งถึงเอเจนต์…';

  @override
  String get commentHintReview => 'เพิ่มในรีวิว…';

  @override
  String get reviewNeedsABody => 'เขียนสรุปหรือคิวความคิดเห็นในบรรทัดก่อน';

  @override
  String get reviewSubmitted => 'ส่งรีวิวแล้ว';

  @override
  String get finishYourReview => 'จบรีวิวของคุณ';

  @override
  String get commentVerdict => 'ความคิดเห็น';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ความคิดเห็นที่ค้าง',
      one: '1 ความคิดเห็นที่ค้าง',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'และอีก $count';
  }

  @override
  String get queuedCommentHint => 'ความคิดเห็นนี้จะส่งเมื่อคุณส่งรีวิว';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'บรรทัด $start ถึง $end';
  }

  @override
  String get claudeAccountsTitle => 'บัญชี Claude Code';

  @override
  String get claudeAccountsDescription =>
      'แต่ละบัญชีเป็นการลงชื่อเข้าใช้ Claude Code แยก รันใช้บัญชีที่แนบด้านล่าง ตามลำดับนี้';

  @override
  String get claudeAccountsEmpty => 'ยังไม่มีบัญชี';

  @override
  String get claudeAccountAdd => 'เพิ่มบัญชี';

  @override
  String get claudeAccountSignIn => 'ลงชื่อเข้าใช้';

  @override
  String get claudeAccountSignInAgain => 'ลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get claudeAccountSignInHint =>
      'รันสิ่งนี้ในเทอร์มินัลบนเซิร์ฟเวอร์ จะเปิดเบราว์เซอร์เพื่อลงชื่อเข้าใช้ให้เสร็จ และเขียนข้อมูลรับรองลงไดเรกทอรีของบัญชีนี้';

  @override
  String get claudeAccountSignedOut => 'ลงชื่อออกแล้ว';

  @override
  String get claudeAccountExpired => 'การลงชื่อเข้าใช้หมดอายุ';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'การลงชื่อเข้าใช้หมดอายุเมื่อ $when ลงชื่อเข้าใช้อีกครั้งเพื่อใช้บัญชีนี้';
  }

  @override
  String get claudeAccountMakeDefault => 'ตั้งเป็นค่าเริ่มต้น';

  @override
  String get claudeAccountDefault => 'ค่าเริ่มต้น';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'นำ $label ออกหรือไม่?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'การดำเนินการนี้ลงชื่อออกบัญชีและลบไดเรกทอรีบนเซิร์ฟเวอร์ การล็อกอินเองไม่ได้รับผลกระทบ';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'ตรวจบัญชีนี้ไม่ได้: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return 'ใช้แล้ว $percent%';
  }

  @override
  String get accountPoolStrategy => 'การหมุนเวียน';

  @override
  String get accountPoolPinned => 'ตรึง';

  @override
  String get accountPoolRoundRobin => 'รอบเวียน';

  @override
  String get accountPoolSerial => 'ทีละบัญชี';

  @override
  String get accountPoolPinnedHint =>
      'เริ่มที่บัญชีแรกเสมอ อันอื่นเป็นทางสำรองหากล้มเหลว';

  @override
  String get accountPoolRoundRobinHint =>
      'กระจายรันข้ามบัญชี ย้ายไปอันถัดไปทุกครั้งที่จัดส่ง';

  @override
  String get accountPoolSerialHint => 'ใช้บัญชีแรกให้หมดก่อนแตะอันถัดไป';

  @override
  String get accountPoolMoveUp => 'ย้ายขึ้น';

  @override
  String get accountPoolMoveDown => 'ย้ายลง';

  @override
  String get accountPoolUsingAll =>
      'ยังไม่ได้แนบอะไร — ใช้ทุกบัญชี ตามลำดับนี้';

  @override
  String accountPoolCoolingOff(String when) {
    return 'โควตาหมดจนถึง $when';
  }

  @override
  String get accountPoolSignedOut => 'ลงชื่อออกแล้ว';

  @override
  String get accountPoolExpired => 'การลงชื่อเข้าใช้หมดอายุ';

  @override
  String accountPoolLoadFailed(String error) {
    return 'โหลดการหมุนเวียนไม่ได้: $error';
  }

  @override
  String get providerSignedInAccount => 'บัญชีที่ลงชื่อเข้าใช้';

  @override
  String failedToPostReply(String error) {
    return 'โพสต์คำตอบไม่ได้: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'โพสต์ความคิดเห็นไม่ได้: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'บรรทัด $line';
  }

  @override
  String get viewInDiff => 'ดูใน diff';

  @override
  String get subscriptionUsagePreviousAccount => 'บัญชีก่อน';

  @override
  String get subscriptionUsageNextAccount => 'บัญชีถัดไป';

  @override
  String inReplyTo(String path) {
    return 'ตอบไปที่ $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'ไม่มีการใช้งานที่รายงานสำหรับบัญชีนี้';

  @override
  String get subscriptionUsageCredits => 'เครดิต';

  @override
  String get subscriptionUsageBalance => 'ยอดคงเหลือ';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return 'เหลือ $amount';
  }

  @override
  String get reviewHubStaticRule => 'กฎคงที่';

  @override
  String get reviewHubStarted => 'เริ่มรีวิวแล้ว';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'พบโดยกฎเชิงกำหนด ($rule) บนบรรทัดที่ pull request นี้เพิ่ม — ไม่ใช่โดยเอเจนต์ผู้รีวิว';
  }

  @override
  String get prReviewArtifactTab => 'รีวิว PR';

  @override
  String get prReviewRunning => 'กำลังรีวิว pull request นี้…';

  @override
  String get prReviewStarting => 'กำลังเริ่มรีวิว…';

  @override
  String get prReviewStartingBody =>
      'กำลังเตรียม worktree ของ pull request นี้ ผู้รีวิวจะเริ่มทันทีที่พร้อม';

  @override
  String get prReviewFailed => 'รีวิวล้มเหลว';

  @override
  String get prReviewRerunning => 'กำลังรีวิวอีกครั้ง…';

  @override
  String get prReviewNoOpenFindings => 'ไม่มีข้อค้นพบที่เปิด';

  @override
  String prReviewOpenFindings(int count) {
    return '$count ข้อค้นพบที่เปิด';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used จาก $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'โพสต์ความคิดเห็น $posted รายการในฐานะบอท ข้าม $skipped (ไม่มีจุดยึดไฟล์) ล้มเหลว $failed';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return 'ข้อค้นพบ $count รายการชี้โค้ดที่ pull request นี้ไม่ได้เปลี่ยน ($files) GitHub รับความคิดเห็นในบรรทัดบน diff เท่านั้น';
  }

  @override
  String get reviewNoFindingsTitle => 'ยังไม่มีข้อค้นพบรีวิว';

  @override
  String get reviewNoFindingsHint => 'ข้อค้นพบจะปรากฏที่นี่เมื่อเอเจนต์โพสต์';

  @override
  String reviewShowDismissed(int count) {
    return 'แสดงที่ปิดทิ้ง $count';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'ซ่อนที่ปิดทิ้ง $count';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ตรวจพบความไม่เห็นด้วยของผู้รีวิว $count รายการ',
      one: 'ตรวจพบความไม่เห็นด้วยของผู้รีวิว 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'ชนิด';

  @override
  String get reviewFilterStatus => 'สถานะ';

  @override
  String get reviewKindBug => 'บั๊ก';

  @override
  String get reviewKindSuggestion => 'ข้อเสนอ';

  @override
  String get reviewKindRecommendation => 'คำแนะนำ';

  @override
  String get reviewKindQuestion => 'คำถาม';

  @override
  String get reviewKindTicket => 'ตั๋วงาน';

  @override
  String get spaceAllPrsMerged =>
      'คำขอดึงทั้งหมดในสเปซนี้ถูกรวมแล้ว ต้องการเก็บสเปซนี้ถาวรหรือไม่?';

  @override
  String get spaceKeepAfterMerge => 'ไม่ เก็บสเปซนี้ไว้';

  @override
  String get spaceKeepAfterMergeHint => 'ระบบจะไม่ถามเรื่องสเปซนี้อีก';

  @override
  String get archiveSpace => 'เก็บถาวรสเปซ';

  @override
  String get archivedSpaces => 'สเปซที่เก็บถาวร';

  @override
  String get archivedSpacesEmpty => 'ไม่มีสเปซที่เก็บถาวร';

  @override
  String get restoreSpace => 'กู้คืน';

  @override
  String get archivedConversations => 'การสนทนาที่เก็บถาวร';

  @override
  String get archivedConversationsEmpty => 'ไม่มีการสนทนาที่เก็บถาวร';

  @override
  String get restoreConversation => 'กู้คืน';

  @override
  String archivedWhen(String time) {
    return 'เก็บถาวรเมื่อ $time';
  }

  @override
  String get deleteSpacePermanently => 'ลบถาวร';

  @override
  String get renameSpace => 'เปลี่ยนชื่อสเปซ';

  @override
  String get renameConversation => 'เปลี่ยนชื่อการสนทนา';

  @override
  String get spaceActions => 'การดำเนินการของสเปซ';

  @override
  String get editSpaceRepos => 'แก้ไขรีโพสิทอรี';

  @override
  String get editSpaceReposTitle => 'รีโพสิทอรีของสเปซ';

  @override
  String get editSpaceReposWarning =>
      'การเพิ่มรีโพสิทอรีจะเช็กเอาต์เข้าสเปซนี้ การนำออกจะลบโฟลเดอร์';

  @override
  String get newSkill => 'สกิลใหม่';

  @override
  String get newItemAction => 'ใหม่';

  @override
  String get zoomIn => 'ซูมเข้า';

  @override
  String get zoomOut => 'ซูมออก';

  @override
  String get resetZoom => 'รีเซ็ตซูม';

  @override
  String get imageHostedOnGitHub => 'รูปโฮสต์บน GitHub';

  @override
  String get imageOpenExternally => 'รูป · เปิดภายนอก';

  @override
  String get memoryScopeAll => 'ทุกขอบเขต';

  @override
  String get memoryScopeWorkspace => 'ทั้งเวิร์กสเปซ';

  @override
  String get memoryScopeFilterLabel => 'กรองตามขอบเขต';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'จำกัดขอบเขตที่รีโพสิทอรี $repo';
  }

  @override
  String get toolScreenshot => 'ภาพหน้าจอจากเอเจนต์';

  @override
  String get toolImageUnavailable => 'รูปใช้ไม่ได้';

  @override
  String toolImagesUnavailable(int count) {
    return '$count รูปใช้ไม่ได้';
  }

  @override
  String get shakeUnavailable => 'การเขย่าใช้ไม่ได้บนเซิร์ฟเวอร์นี้';

  @override
  String get shakeNothing => 'ไม่มีอะไรให้เขย่าออก — เทิร์นล่าสุดถูกป้องกัน';

  @override
  String shakeDone(int tokens) {
    return 'ปลดโทเค็นประมาณ $tokens';
  }

  @override
  String get compactionDivider => 'ย่อแล้ว';

  @override
  String compactionDividerCount(int count) {
    return 'ย่อแล้ว · พับ $count ข้อความ';
  }

  @override
  String get composerDropToAttach => 'วางเพื่อแนบ';

  @override
  String get composerAttachmentUploading => 'กำลังอัปโหลด…';

  @override
  String get composerAttachmentReady => 'พร้อมแล้ว';

  @override
  String get composerAttachmentUploadFailed => 'อัปโหลดไม่สำเร็จ';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'ไฟล์มีขนาดเกินขีดจำกัด $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'อ่านไฟล์นี้ไม่ได้';

  @override
  String get composerAttachmentWaitForUploads =>
      'รอให้การอัปโหลดไฟล์แนบเสร็จสิ้น';

  @override
  String get composerAttachmentResolveFailures =>
      'ลองอัปโหลดไฟล์แนบที่ไม่สำเร็จอีกครั้งหรือลบออกก่อนส่ง';

  @override
  String get attachmentUnavailable => 'ไฟล์แนบใช้ไม่ได้';

  @override
  String get attachmentUnavailableDetail =>
      'ไฟล์แนบนี้ไม่ได้อยู่ในหน่วยความจำแล้ว แนบอีกครั้งเพื่อดูตัวอย่าง';

  @override
  String get attachmentPreviewFailed => 'เปิดไฟล์นี้ไม่ได้';

  @override
  String get attachmentPreviewUnsupported => 'ไม่มีตัวอย่างสำหรับชนิดไฟล์นี้';

  @override
  String get attachmentTooLargeToPreview => 'ใหญ่เกินกว่าจะดูตัวอย่าง';

  @override
  String get attachmentOpenExternally => 'เปิดในแอปเริ่มต้น';

  @override
  String get asideEmpty => 'ยังไม่มีอะไรให้ทำงานต่อ';

  @override
  String get asideFailed => 'ได้คำตอบไม่ได้';

  @override
  String get handoffTitle => 'ส่งต่อ';

  @override
  String get asideTitle => 'คำถามข้าง';

  @override
  String get attachFilesOrDrop => 'แนบไฟล์ — หรือวางที่นี่';

  @override
  String composerExpand(String shortcut) {
    return 'ขยายตัวแก้ไข ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'ย่อตัวแก้ไข ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'ทำให้วัตถุประสงค์คมขึ้น';

  @override
  String get guidedGoalIntro =>
      'เอเจนต์ที่ทำงานโดยไม่มีผู้ดูแลต้องรู้แน่ชัดว่าเมื่อไหร่เสร็จ มีคำถามไม่กี่ข้อก่อน';

  @override
  String get guidedGoalAnswerHint => 'คำตอบของคุณ';

  @override
  String get guidedGoalNext => 'ถัดไป';

  @override
  String get guidedGoalStart => 'เริ่มเป้าหมาย';

  @override
  String get guidedGoalSkip => 'ข้ามและรันตามที่เขียน';

  @override
  String guidedGoalStillMissing(String items) {
    return 'ยังไม่ระบุ: $items';
  }

  @override
  String get conversationTreeTitle => 'ต้นไม้การสนทนา';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สาขา',
      one: '1 สาขา',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'ทำต่อจากที่นี่';

  @override
  String get conversationTreeFork => 'แยกเป็นการสนทนาใหม่';

  @override
  String get conversationTreeCurrent => 'อยู่บนสาขานี้';

  @override
  String get conversationTreeEmpty => 'ยังไม่มีอะไรที่นี่';

  @override
  String get conversationTreeForked => 'แยกเป็นการสนทนาใหม่แล้ว';

  @override
  String get conversationTreeSwitched => 'กำลังทำต่อจากข้อความนั้นแล้ว';

  @override
  String exportSaved(String path) {
    return 'บันทึกไปที่ $path แล้ว';
  }

  @override
  String get exportFailed => 'เขียนการส่งออกไม่ได้';

  @override
  String get dumpCopied => 'คัดลอกทรานสคริปต์ไปคลิปบอร์ดแล้ว';

  @override
  String get messageQueueHint => 'พิมพ์ต่อเพื่อคิวการเปลี่ยนแปลงตามมา';

  @override
  String get steerNow => 'ชี้นำ';

  @override
  String get steerForce => 'หยุดและส่ง';

  @override
  String get steeringQueueLabel => 'ข้อความชี้นำที่คิวไว้';

  @override
  String get steeringDeliverUnavailable =>
      'ไม่มีเอเจนต์ที่กำลังรันรับสิ่งนั้นได้ตอนนี้ — จะอยู่ในคิว';

  @override
  String get reorderSteeringCard => 'จัดลำดับข้อความที่คิว';

  @override
  String get editSteeringCard => 'แก้ไขข้อความที่คิว';

  @override
  String get deleteSteeringCard => 'ลบข้อความที่คิว';

  @override
  String get steeringBadge => 'ชี้นำแล้ว';

  @override
  String get settingsSandboxLabel => 'แซนด์บ็อกซ์';

  @override
  String get sandboxExecGrantsTitle => 'สิทธิ์ปฏิบัติการ';

  @override
  String get sandboxExecGrantsSubtitle =>
      'โปรแกรมที่เอเจนต์อาจรันจากสำเนาทำงานของรีโพสิทอรีของคุณ แต่ละรายการคุณอนุมัติเมื่อแซนด์บ็อกซ์ถาม';

  @override
  String get sandboxExecGrantsEmpty =>
      'ยังไม่มีการตัดสินที่บันทึก คุณจะถูกถามครั้งแรกที่เอเจนต์ต้องรันโปรแกรมจากสำเนาทำงาน';

  @override
  String get sandboxExecGrantRevoke => 'เพิกถอน';

  @override
  String get sandboxExecGrantAllowed => 'อนุญาตแล้ว';

  @override
  String get sandboxExecGrantBlocked => 'ถูกบล็อก';

  @override
  String get sandboxExecGrantRevokeConfirmTitle =>
      'เพิกถอนการตัดสินนี้หรือไม่?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'คุณจะถูกถามอีกครั้งครั้งหน้าที่เอเจนต์ต้องรันโปรแกรมจากสำเนานี้';

  @override
  String get sandboxExecGrantsSearchHint => 'ค้นหาพาธ';

  @override
  String get sandboxExecGrantsNoMatch => 'ไม่มีสิทธิ์ที่ตรงกับการค้นหา';

  @override
  String get demoBadgeLabel => 'เดโม';

  @override
  String get demoFilePickerTitle => 'ไฟล์เดโม';

  @override
  String get demoFilePickerBody =>
      'เดโมจำลองการอัปโหลด: เลือกอันใดก็ได้แล้วจะแนบกับข้อความโดยไม่แตะดิสก์';

  @override
  String get demoFilePickerAttach => 'แนบ';

  @override
  String get demoReadOnlySave => 'อ่านอย่างเดียวในเดโม';

  @override
  String get demoBadgeTooltip =>
      'คุณกำลังสำรวจเดโม ข้อมูลเป็นเรื่องสมมติและเอเจนต์เป็นสคริปต์';

  @override
  String get demoFirstRunTitle => 'คุณอยู่ในเดโมสด';

  @override
  String demoFirstRunBody(int minutes) {
    return 'นี่คือแอปจริงที่รันบนโค้ดจริง — เฉพาะข้อมูลที่ถูกแต่ง เอเจนต์สตรีมรันจริงจากสคริปต์ จึงไม่มีอะไรถึงโมเดลและไม่มีอะไรรันบนเครื่อง เวิร์กสเปซเป็นของคุณคนเดียวและหายไปหลัง $minutes นาที';
  }

  @override
  String get demoFirstRunDismiss => 'เข้าใจแล้ว';

  @override
  String get demoTourTitle => 'ดูที่ไหนก่อน';

  @override
  String get demoTourSubtitle => 'สี่ที่ที่แสดงสิ่งที่แอปทำจริง';

  @override
  String get demoTourSkip => 'ข้าม';

  @override
  String get demoTourStarRepo => 'Star บน GitHub';

  @override
  String get demoTourOpen => 'เปิด';

  @override
  String get demoTourSpacesTitle => 'คุยกับเอเจนต์';

  @override
  String get demoTourSpacesBody =>
      'ส่งข้อความในสเปซแล้วดูรันสตรีมเข้ามา — การคิด การเรียกเครื่องมือ และค่าใช้จ่าย เหมือนรันจริง';

  @override
  String get demoTourReviewTitle => 'รีวิว pull request';

  @override
  String get demoTourReviewBody =>
      'เปิด #412 แสดงความคิดเห็นในบรรทัดหรือส่งรีวิว คำของคุณลงในเธรดและอยู่ที่นั่น';

  @override
  String get demoTourTicketsTitle => 'ติดตามงาน';

  @override
  String get demoTourTicketsBody =>
      'ตั๋วงาน สิ่งที่ต้องทำ และแผนลิงก์กับการสนทนาเดียวกันที่เอเจนต์กำลังมี';

  @override
  String get demoTourInboxTitle => 'ดูการทำงานทั้งหมด';

  @override
  String get demoTourInboxBody =>
      'ทุกการแจ้งจากทุกเสาลงในกล่องขาเข้าเดียว — รีวิว ตั๋วงาน รัน และการประชุม';

  @override
  String get demoUnavailableTitle => 'ใช้ไม่ได้ในเดโม';

  @override
  String get demoUnavailableTerminal =>
      'เทอร์มินัลรันเชลล์จริงบนโฮสต์เซิร์ฟเวอร์ เดโมไม่มีพื้นผิวการรันเลย — นั่นคือสิ่งที่ทำให้เปิดสู่สาธารณะได้อย่างปลอดภัย';

  @override
  String get demoUnavailableRig =>
      'เอนโคลเจอร์คือเครื่องเสมือนใช้แล้วทิ้งที่เอเจนต์ขับ เดโมไม่บูตเลย: เอนด์พอยต์สาธารณะที่เริ่ม VM ได้ไม่ใช่เดโม';

  @override
  String get demoUnavailableEditor =>
      'ตัวแก้ไขในเบราว์เซอร์รันโพรเซส code-server กับเช็กเอาต์จริง เดโมไม่มีทั้งสองอย่าง';

  @override
  String get demoUnavailableFeeds =>
      'เดโมอ่านฟีดจริง แต่รายการติดตามคงที่ การเพิ่มหรือนำออกถูกปิดที่นี่';

  @override
  String get demoUnavailableForge =>
      'เดโมไม่ถือข้อมูลรับรองและไม่ติดต่อ GitHub, GitLab หรือ Linear pull request เป็นไฟล์ตัวอย่าง และความคิดเห็นของคุณถูกเก็บในเครื่อง';

  @override
  String get demoUnavailableModels =>
      'เดโมไม่เรียกโมเดล รันเอเจนต์เป็นการเล่นสคริปต์ จึงไม่มีค่าใช้จ่ายและไม่ถึงผู้ให้บริการ';

  @override
  String get demoUnavailableMcp =>
      'พื้นผิวเครื่องมือ MCP ไม่ถูกติดตั้งบนเดโม จึงไม่มีไคลเอนต์ภายนอกแนบได้';

  @override
  String get demoUnavailableRepos =>
      'เดโมไม่เช็กเอาต์โค้ดและไม่รัน git รีโพสิทอรีที่คุณเห็นเป็นไฟล์ตัวอย่างหลัง pull request';

  @override
  String get demoUnavailableSkills =>
      'การติดตั้งสกิลดาวน์โหลดและสแกนโค้ด เดโมไม่ดึงอะไร';

  @override
  String get demoUnavailableSso =>
      'การลงชื่อเข้าใช้ครั้งเดียวเป็นการตั้งค่าเซิร์ฟเวอร์ เดโมลงชื่อเข้าใช้คุณเป็นแขกชั่วคราวแทน';

  @override
  String get demoUnavailableAudio =>
      'การบันทึกและการป้อนด้วยเสียงต้องจับเสียงและโมเดลพูดบนโฮสต์ เดโมไม่มีทั้งสองอย่าง ดังนั้นการประชุมเป็นทรานสคริปต์โดยไม่มีการเล่น';

  @override
  String get demoUnavailableServerAdmin =>
      'นี่คือการดูแลเซิร์ฟเวอร์ เดโมให้ผู้เข้าชมทุกคนมีเวิร์กสเปซทิ้งได้ของตัวเองและไม่มีอะไรเกินนั้น';

  @override
  String get demoUnavailablePipelines =>
      'ไม่สามารถรันไปป์ไลน์ที่นี่ได้ ผู้เยี่ยมชมที่เขียนสเต็ป bash แล้วเริ่มได้ — ด้วยมือหรือผ่านทริกเกอร์เหตุการณ์ — คือการรันโค้ดบนโฮสต์นี้';

  @override
  String get settingsBackupRestore => 'สำรองและกู้คืน';

  @override
  String get settingsBackupRestoreDescription =>
      'สแนปช็อตของทุกฐานข้อมูลบนเซิร์ฟเวอร์นี้ พร้อมส่งออก นำเข้า และลบเวิร์กสเปซเดียว';

  @override
  String get backupSnapshotsLabel => 'สแนปช็อตการติดตั้ง';

  @override
  String get backupSnapshotsExplainer =>
      'สแนปช็อตคัดลอกทุกฐานข้อมูลเข้าโฟลเดอร์ประทับเวลาบนโฮสต์เซิร์ฟเวอร์ การกู้คืนทั้งการติดตั้งหมายถึงคัดลอกโฟลเดอร์นั้นกลับโดยหยุดเซิร์ฟเวอร์ เวิร์กสเปซเดียวกู้คืนจากที่นี่ได้';

  @override
  String get backupNowAction => 'สำรองตอนนี้';

  @override
  String backupSnapshotWritten(String path) {
    return 'เขียนสแนปช็อตไปที่ $path แล้ว';
  }

  @override
  String get backupNoSnapshots =>
      'ยังไม่มีสแนปช็อตทั้งระบบ สร้างตอนนี้หรือใช้ไปป์ไลน์ตามกำหนดเวลาเพื่อสำรองเวิร์กสเปซ';

  @override
  String get backupSnapshotComplete => 'ครบ';

  @override
  String get backupDeleteSnapshotLabel => 'ลบสแนปช็อต';

  @override
  String get backupDeleteSnapshotDescription =>
      'ลบสแนปช็อตนี้ออกจากเซิร์ฟเวอร์อย่างถาวร ดาวน์โหลดก่อนหากต้องการเก็บไว้';

  @override
  String get backupDeleteSnapshotAction => 'ลบสแนปช็อต';

  @override
  String get backupDeleteSnapshotTitle => 'ลบสแนปช็อตนี้หรือไม่?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'ลบ $name จากเซิร์ฟเวอร์หรือไม่? ฐานข้อมูลทั้งหมดในสแนปช็อตนี้จะสูญหายและกู้คืนไม่ได้';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'ลบสแนปช็อต $name แล้ว';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เวิร์กสเปซ',
      one: '1 เวิร์กสเปซ',
      zero: 'ไม่มีเวิร์กสเปซ',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เวิร์กสเปซไม่ได้จับ',
      one: '1 เวิร์กสเปซไม่ได้จับ',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'พาธบนเซิร์ฟเวอร์';

  @override
  String get backupScheduledLabel => 'การสำรองข้อมูลตามกำหนดเวลา';

  @override
  String get backupScheduledExplainer =>
      'สำเนาที่บันทึกโดยไปป์ไลน์สำรองข้อมูลของแต่ละเวิร์กสเปซ ตั้งกำหนดเวลาและระยะเวลาเก็บรักษาได้ในไปป์ไลน์นั้น';

  @override
  String get backupScheduledNone => 'ยังไม่มีข้อมูลสำรอง';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้อมูลสำรอง $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'สำรองล่าสุด: $time';
  }

  @override
  String get backupListForbidden =>
      'ต้องมีบทบาทผู้ดูแลในเวิร์กสเปซนี้จึงจะดูข้อมูลสำรองได้';

  @override
  String get backupScheduledDeleteTitle => 'ลบข้อมูลสำรองนี้หรือไม่';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'ลบข้อมูลสำรองวันที่ $date ของ $name ออกจากเซิร์ฟเวอร์หรือไม่ การดำเนินการนี้ย้อนกลับไม่ได้';
  }

  @override
  String get backupScheduledDeleteDone => 'ลบข้อมูลสำรองแล้ว';

  @override
  String get backupScheduledWorkspaceDeleted => 'ลบเวิร์กสเปซแล้ว';

  @override
  String get backupRestoreAction => 'กู้คืน';

  @override
  String get backupRestoreTitle => 'กู้คืนเวิร์กสเปซ';

  @override
  String backupRestoreBody(String name) {
    return 'การดำเนินการนี้แทนที่ทุกอย่างใน $name ด้วยสำเนาในสแนปช็อตนี้ สิ่งที่เวิร์กสเปซทำตั้งแต่ถ่ายสแนปช็อตจะหายไป และเลิกทำไม่ได้';
  }

  @override
  String backupRestoreDone(String name) {
    return 'กู้คืน $name จากสแนปช็อตแล้ว';
  }

  @override
  String get backupWorkspaceUnknown => 'ไม่อยู่บนเซิร์ฟเวอร์นี้อีกแล้ว';

  @override
  String get backupWorkspaceDataLabel => 'ข้อมูลเวิร์กสเปซ';

  @override
  String get backupWorkspaceDataExplainer =>
      'เวิร์กสเปซหนึ่งคือไฟล์ฐานข้อมูลหนึ่งไฟล์ ดังนั้นการส่งออกคือคัดลอกไฟล์นั้น ไม่ใช่ดัมพ์ทีละตาราง การนำเข้าแทนที่ทุกอย่างในเวิร์กสเปซเป้าหมายด้วยไฟล์ที่คุณระบุ';

  @override
  String get backupExportAction => 'ส่งออก';

  @override
  String backupExportDone(String path) {
    return 'ส่งออกไปที่ $path แล้ว';
  }

  @override
  String get backupExportedFileLabel => 'ไฟล์ที่ส่งออกบนเซิร์ฟเวอร์';

  @override
  String get backupImportAction => 'นำเข้า';

  @override
  String backupImportTitle(String name) {
    return 'นำเข้าใน $name';
  }

  @override
  String backupImportBody(String name) {
    return 'การดำเนินการนี้แทนที่ทุกอย่างใน $name ด้วยเนื้อหาของไฟล์ สิ่งที่เวิร์กสเปซถืออยู่ตอนนี้จะหายไป และเลิกทำไม่ได้';
  }

  @override
  String get backupImportSourceLabel => 'ไฟล์ฐานข้อมูลเวิร์กสเปซ';

  @override
  String get backupImportSourceDescription =>
      'ไฟล์ .db ที่เซิร์ฟเวอร์อ่านได้ พาธแก้บนโฮสต์เซิร์ฟเวอร์ ไม่ใช่บนอุปกรณ์นี้';

  @override
  String backupImportDone(String name) {
    return 'นำเข้าใน $name แล้ว';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name หายจากทุกรายการและการค้นหา ไฟล์ฐานข้อมูลยังอยู่บนดิสก์ การสำรองยังรวมมัน และไม่มีอะไรรีเคลมพื้นที่อัตโนมัติ';
  }

  @override
  String get backupExportDescription =>
      'เขียนสำเนาบนเซิร์ฟเวอร์ หรือดาวน์โหลดมาที่อุปกรณ์นี้';

  @override
  String get backupExportOnServerAction => 'บันทึกบนเซิร์ฟเวอร์';

  @override
  String get backupDownloadAction => 'ดาวน์โหลด';

  @override
  String backupDownloadSaved(String path) {
    return 'บันทึกไปที่ $path แล้ว';
  }

  @override
  String get backupDownloadInBrowser => 'เบราว์เซอร์กำลังดาวน์โหลด';

  @override
  String get backupRestoreFromDeviceLabel => 'กู้คืนจากอุปกรณ์นี้';

  @override
  String get backupRestoreFromDeviceDescription =>
      'เลือกไฟล์ฐานข้อมูลเวิร์กสเปซที่นี่แล้ว Control Center จะอัปโหลดไปเซิร์ฟเวอร์ นี่คืออันที่ใช้เมื่อเซิร์ฟเวอร์ไม่ใช่เครื่องนี้';

  @override
  String get backupUploadAction => 'เลือกไฟล์แล้วอัปโหลด';

  @override
  String get backupTransferUnavailable =>
      'ยังไม่ได้ตั้งค่าการถ่ายโอนไฟล์สำหรับการเชื่อมต่อนี้ เชื่อมต่อกับเซิร์ฟเวอร์อีกครั้งเพื่อดาวน์โหลดหรืออัปโหลดการสำรองข้อมูล';

  @override
  String get backupTransferForbidden =>
      'เซิร์ฟเวอร์ปฏิเสธ การดาวน์โหลดเวิร์กสเปซต้องมีบทบาทแอดมินของเวิร์กสเปซ การกู้คืนเวิร์กสเปซต้องใช้เจ้าของเซิร์ฟเวอร์ ซึ่งต้องเป็นเจ้าของเวิร์กสเปซนั้นด้วย และสแนปช็อตทั้งก้อนต้องใช้เจ้าของเซิร์ฟเวอร์';

  @override
  String get backupTransferUnsupported => 'เซิร์ฟเวอร์นี้ไม่มีพื้นผิวการสำรอง';

  @override
  String get backupTransferTooLarge => 'ไฟล์ใหญ่เกินกว่าที่เซิร์ฟเวอร์รับ';

  @override
  String get credentialGateWaitingTitle => 'กำลังรอข้อมูลรับรอง';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider ไม่มีข้อมูลรับรอง';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code ลงชื่อออกแล้ว';

  @override
  String get credentialGateExpiredTitle =>
      'การลงชื่อเข้าใช้ Claude Code ของคุณหมดอายุ';

  @override
  String get credentialGatePlanSpentTitle => 'ถึงขีดจำกัดแผน Claude Code';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent กำลังรอทำต่อ';
  }

  @override
  String get credentialGateWaitingRun => 'รันกำลังรอทำต่อ';

  @override
  String get credentialGateWatching => 'กำลังดูการแก้ไข — รันจะทำต่อเอง';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'ว่างเมื่อ $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'รันยอมแพ้เมื่อ $time';
  }

  @override
  String get credentialGateCheckAgain => 'ตรวจอีกครั้ง';

  @override
  String get credentialGateCancelRun => 'ยกเลิกรัน';

  @override
  String get credentialGateAccountsTried => 'บัญชีที่ลองแล้ว';

  @override
  String get credentialGateClaudeSignInHint =>
      'ลงชื่อเข้าใช้จาก การตั้งค่า → อะแดปเตอร์ → Claude Code หรือรันคำสั่งล็อกอินในเทอร์มินัล รันจะรับเอง';

  @override
  String get credentialGateOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'บัญชี Claude Code ที่แนบไว้ถูกนำออกแล้ว';

  @override
  String get credentialGateAccountsRemovedHint =>
      'แนบบัญชีอื่นในการตั้งค่าบัญชีของเอเจนต์นี้หรือของเวิร์กสเปซ หรือล้างรายการเพื่อใช้บัญชีเริ่มต้น การรันจะดำเนินต่อเอง';

  @override
  String get accountPoolAllRemoved =>
      'บัญชีทั้งหมดในรายการนี้ถูกนำออกจากเซิร์ฟเวอร์แล้ว แนบบัญชีอื่น หรือล้างรายการ';

  @override
  String get accountPoolClear => 'ล้างรายการ';

  @override
  String get noModelsMatchSearch => 'ไม่มีโมเดลที่ตรงกับการค้นหาของคุณ';

  @override
  String profileTeamMembers(int count) {
    return 'สมาชิก: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'ไม่มี Pull Request จาก $team ในพื้นที่ทำงานนี้';
  }

  @override
  String get profilePrStateFilterLabel => 'กรอง Pull Request ตามสถานะ';

  @override
  String get noProfilePrsMatchSearchHint =>
      'ลองใช้ชื่อหรือหมายเลข Pull Request อื่น';

  @override
  String get rigNetworkUnrestricted => 'เครือข่ายไม่มีข้อจำกัด';

  @override
  String get rigNetworkAllowAllHosts => 'อนุญาตโฮสต์ทั้งหมด';

  @override
  String get rigBrowserPermissionsTitle => 'สิทธิ์ของไซต์';

  @override
  String get rigBrowserPermissionsTooltip => 'สิทธิ์ของไซต์และเครือข่าย';

  @override
  String get rigBrowserPermissionEmpty => 'ยังไม่มีไซต์ใดขอสิทธิ์';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin ต้องการใช้ $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'บล็อก';

  @override
  String get rigBrowserPermissionCamera => 'กล้อง';

  @override
  String get rigBrowserPermissionMicrophone => 'ไมโครโฟน';

  @override
  String get rigBrowserPermissionNotifications => 'การแจ้งเตือน';

  @override
  String get rigBrowserPermissionGeolocation => 'ตำแหน่ง';

  @override
  String get rigBrowserPermissionPersistentStorage => 'ที่เก็บข้อมูลถาวร';

  @override
  String get rigBrowserPermissionClipboard => 'คลิปบอร์ด';

  @override
  String get rigBrowserPermissionDisplayCapture => 'การจับภาพหน้าจอ';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'อนุญาตโฮสต์เครือข่ายทั้งหมดหรือไม่';

  @override
  String get rigNetworkBypassBody =>
      'การดำเนินการนี้จะรีสตาร์ทสภาพแวดล้อมแบบแยกและละทิ้งงานภายในที่ยังไม่ได้คอมมิต จากนั้นระบบเกสต์จะเข้าถึงโฮสต์เครือข่ายใดก็ได้จนกว่าจะปิด';

  @override
  String get rigNetworkRestartUnrestricted => 'รีสตาร์ทโดยไม่มีข้อจำกัด';

  @override
  String get rigNetworkUnrestrictedBody =>
      'สภาพแวดล้อมแบบแยกนี้เข้าถึงโฮสต์เครือข่ายทั้งหมดได้ ปิดแล้วเปิดสภาพแวดล้อมใหม่เพื่อคืนค่าข้อจำกัดเริ่มต้น';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'โปรแกรมจำลอง Android นี้จัดการเครือข่ายของตนเองอยู่แล้ว ดังนั้น Control Center จึงบังคับใช้รายการโฮสต์ที่อนุญาตไม่ได้ ไม่จำเป็นต้องรีสตาร์ท';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'วางคลิปบอร์ดลงในสภาพแวดล้อมนี้หรือไม่';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center จะอ่านคลิปบอร์ดของอุปกรณ์คุณและส่งเนื้อหาไปยังสภาพแวดล้อม เนื้อหาในคลิปบอร์ดอาจมีรหัสผ่านหรือความลับอื่น ๆ';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'คัดลอกคลิปบอร์ดออกจากสภาพแวดล้อมนี้หรือไม่';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center จะอ่านคลิปบอร์ดของสภาพแวดล้อมและแทนที่คลิปบอร์ดของอุปกรณ์คุณด้วยเนื้อหานั้น โปรดถือว่าเนื้อหาจากสภาพแวดล้อมไม่น่าเชื่อถือ';

  @override
  String get rigClipboardAllowTenMinutes => 'อนุญาตเป็นเวลา 10 นาที';

  @override
  String get rigClipboardAlwaysAllow => 'อนุญาตเสมอ';

  @override
  String get rigClipboardSettingsTitle => 'การเข้าถึงคลิปบอร์ด';

  @override
  String get rigClipboardSettingsHint =>
      'เลือกการถ่ายโอนคลิปบอร์ดที่สามารถทำงานได้โดยไม่ต้องถาม สิทธิ์ชั่วคราวจะหมดอายุหลังจาก 10 นาที';

  @override
  String get rigClipboardAlwaysPasteTitle => 'อนุญาตให้วางลงในสภาพแวดล้อมเสมอ';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'ส่งคลิปบอร์ดของอุปกรณ์นี้ไปยังสภาพแวดล้อมใดก็ได้โดยไม่ต้องถาม';

  @override
  String get rigClipboardAlwaysCopyTitle => 'อนุญาตให้คัดลอกจากสภาพแวดล้อมเสมอ';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'วางเนื้อหาคลิปบอร์ดจากสภาพแวดล้อมใดก็ได้บนอุปกรณ์นี้โดยไม่ต้องถาม';

  @override
  String get profileOverlayHint =>
      'ช่องเหล่านี้คือคุณในพื้นที่ทำงานนี้ ช่องว่างสืบทอดชื่อและอีเมลของบัญชี การเปลี่ยนพื้นที่เปลี่ยนเลเยอร์นี้';

  @override
  String get stackStartNextPart => 'เริ่มส่วนถัดไป';

  @override
  String get stackPartNameTitle => 'ชื่อส่วน';

  @override
  String get stackPartNameHint => 'เช่น migration';

  @override
  String get stackPublish => 'เผยแพร่สแตก';

  @override
  String get stackSwitchDirty => 'คอมมิตหรือทิ้งการเปลี่ยนแปลงก่อนสลับส่วน';

  @override
  String get stackCutFailed => 'เริ่มส่วนถัดไปไม่ได้';

  @override
  String get stackPublishFailed => 'เผยแพร่สแตกไม่ได้';

  @override
  String get stackPublished => 'เผยแพร่สแตกเป็นฉบับร่างแล้ว';

  @override
  String get stackSection => 'สแตก';

  @override
  String get mergeConflictsButton => 'ข้อขัดแย้ง';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์ขัดแย้งกับ $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'กำลังค้นหาไฟล์ที่ขัดแย้ง…';

  @override
  String get mergeConflictsLoadFailed => 'ไม่สามารถแสดงรายการไฟล์ที่ขัดแย้งได้';

  @override
  String get mergeConflictsNoneFound =>
      'ไม่พบไฟล์ที่ขัดแย้ง GitHub อาจยังอัปเดต pull request นี้อยู่';

  @override
  String get askAiToFixConflicts => 'ให้ AI แก้ไขข้อขัดแย้ง';

  @override
  String get fixConflictsStarted =>
      'เอเจนต์กำลังแก้ไขข้อขัดแย้งในแชทของ pull request นี้';

  @override
  String failedToStartConflictFix(String error) {
    return 'ไม่สามารถเริ่มการแก้ไขข้อขัดแย้งได้: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'เวิร์กสเปซที่จดจำไว้';

  @override
  String get repoLinkRememberedHint =>
      'เมื่อรีโพสิทอรีเชื่อมโยงกับเวิร์กสเปซมากกว่าหนึ่งแห่ง การเปิดลิงก์ไปยังรีโพสิทอรีนั้นจะถามว่าจะใช้เวิร์กสเปซใด ตัวเลือกที่คุณขอให้จดจำไว้จะแสดงอยู่ที่นี่';

  @override
  String get repoLinkRememberedEmpty => 'ยังไม่มีตัวเลือกที่จดจำไว้';

  @override
  String get repoLinkForget => 'ลืม';

  @override
  String get repoLinkWorkspaceUnavailable => 'เวิร์กสเปซนี้ไม่พร้อมใช้งานแล้ว';

  @override
  String get repoLinkWorkspaceDialogTitle => 'เลือกเวิร์กสเปซ';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo เชื่อมโยงกับเวิร์กสเปซมากกว่าหนึ่งแห่ง ต้องการเปิดลิงก์นี้ในเวิร์กสเปซใด';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'จดจำตัวเลือกของฉันสำหรับรีโพสิทอรีนี้';

  @override
  String get repoLinkWorkspaceOpen => 'เปิด';

  @override
  String get repoLinkUnlinkedTitle => 'เพิ่มรีโพสิทอรีลงในเวิร์กสเปซ';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'ยังไม่มีเวิร์กสเปซใดเชื่อมโยงกับ $repo เพิ่มลงในเวิร์กสเปซหนึ่งเพื่อเปิดลิงก์นี้';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'เพิ่มลงใน $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint =>
      'เลือกเช็กเอาต์ของรีโพสิทอรีนี้บนเซิร์ฟเวอร์';

  @override
  String get repoLinkUnlinkedCreate => 'เวิร์กสเปซใหม่';

  @override
  String get repoLinkUnlinkedCreateHint => 'ตั้งชื่อ แล้วเลือกเช็กเอาต์';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'เลือกเช็กเอาต์ของ $repo บนเครื่องที่รันเซิร์ฟเวอร์';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'ไม่มีรีโพสิทอรีที่เพิ่มรายการใดเป็น $repo จึงเปิดลิงก์โดยไม่มีรีโพสิทอรีนี้';
  }

  @override
  String get windowMinimize => 'ย่อเล็กสุด';

  @override
  String get windowMaximize => 'ขยายใหญ่สุด';

  @override
  String get windowRestore => 'คืนค่า';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'แซนด์บ็อกซ์เนทีฟยังไม่รองรับบน $platform';
  }

  @override
  String get continueWithoutSandbox => 'ดำเนินการต่อโดยไม่ใช้แซนด์บ็อกซ์';

  @override
  String get sandboxCheckAgain => 'ตรวจสอบอีกครั้ง';

  @override
  String get ideQuickOpen => 'ไปที่ไฟล์';

  @override
  String get ideQuickOpenHint => 'ค้นหาไฟล์ตามชื่อ';

  @override
  String get ideQuickOpenRecentlyOpened => 'เปิดล่าสุด';

  @override
  String get ideQuickOpenOpenToSide => 'เปิดด้านข้าง';

  @override
  String get ideQuickOpenRemoveRecent => 'นำออกจากที่เปิดล่าสุด';

  @override
  String get ideQuickOpenNoRecent => 'ไม่มีไฟล์ที่เปิดล่าสุด';

  @override
  String get diffMarkFileViewed => 'ทำเครื่องหมายว่าดูแล้ว';

  @override
  String get diffMarkFileNotViewed => 'ทำเครื่องหมายว่ายังไม่ได้ดู';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เพิ่ม $count บรรทัด',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count บรรทัด',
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
    return '$path, $status, $additions, $deletions, ดูแล้ว';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'เปลี่ยนชื่อจาก $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
    );
    return '$name, โฟลเดอร์, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, ดูแล้ว';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'บรรทัดที่เพิ่ม $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'บรรทัดที่ลบ $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'บรรทัด $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'ส่วน $header';
  }

  @override
  String get diffLineBlank => 'ว่าง';

  @override
  String get diffCommentOnLineAction => 'แสดงความคิดเห็นในบรรทัดนี้';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return 'ทำเครื่องหมาย $path ว่าดูแล้ว';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return 'ทำเครื่องหมาย $path ว่ายังไม่ได้ดู';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'บรรทัดที่เพิ่ม: $additions, บรรทัดที่ลบ: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'ปิด $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'เอเจนต์ต้องการให้คุณตรวจสอบ';

  @override
  String get notifyAgentAwaitingInput =>
      'เมื่อเอเจนต์ต้องการการอนุมัติ คำตอบ หรือข้อมูลรับรองที่ใช้ได้ หรือเมื่อนโยบายบล็อกการดำเนินการ';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent ต้องการการอนุมัติจากคุณ';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'เอเจนต์ต้องการการอนุมัติจากคุณ';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent มีคำถาม';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'เอเจนต์มีคำถาม';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent ติดขัดเพราะข้อมูลรับรอง';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'เอเจนต์ติดขัดเพราะข้อมูลรับรอง';

  @override
  String notificationWaitReminder(String title) {
    return 'ยังรออยู่: $title';
  }

  @override
  String get killTerminal => 'ปิดเทอร์มินัล';

  @override
  String get stopAgentCommand => 'หยุดคำสั่ง';

  @override
  String get agentCommandStopping => 'กำลังหยุด…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count วิ';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'คำสั่งของเอเจนต์ $command ทำงานมาแล้ว $elapsed';
  }

  @override
  String get serverLostTitle => 'การเชื่อมต่อกับเซิร์ฟเวอร์ขาดหาย';

  @override
  String get serverLostBody =>
      'Control Center ยังคงพยายามเชื่อมต่อใหม่อยู่เบื้องหลัง ลองอีกครั้งตอนนี้ หรือไปที่หน้าจอลงชื่อเข้าใช้เพื่อเลือกเซิร์ฟเวอร์';

  @override
  String get serverLostRetrying => 'กำลังเชื่อมต่อใหม่…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'ลองครั้งถัดไปใน $seconds วินาที';
  }

  @override
  String get serverLostReconnect => 'ลองเชื่อมต่อใหม่';

  @override
  String get serverLostSignIn => 'ไปที่การลงชื่อเข้าใช้';

  @override
  String get serverEndedTitle => 'ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ใหม่ได้';

  @override
  String get shutdownSubtitleServer => 'เซิร์ฟเวอร์กำลังหยุดทำงาน';

  @override
  String get skillEvalAbsent => 'ไม่มีเทียบกับมี';

  @override
  String get skillEvalAmbient => 'ทักษะที่พร้อมใช้งาน';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'อ้างอิงอาร์ติแฟกต์: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · ทำซ้ำ $repeatString';
  }

  @override
  String get skillEvalAttempts => 'ครั้งที่ทดลอง';

  @override
  String get skillEvalAvailableEvent => 'พร้อมใช้งาน';

  @override
  String get skillEvalBaseline => 'แฮชของเวอร์ชันก่อนหน้า';

  @override
  String get skillEvalBodyLoad => 'โหลดเนื้อหาแล้ว';

  @override
  String get skillEvalBudgetCents => 'งบประมาณ (US cents)';

  @override
  String get skillEvalBudgetNote =>
      'การประเมินแบบชำระเงินใช้ผู้ให้บริการและงบประมาณที่เลือก ผลการสแกนความปลอดภัยแยกต่างหาก';

  @override
  String get skillEvalUsageBudgetNote =>
      'งบประมาณการสมัครสมาชิกติดตามการใช้งานเทียบเท่าราคา API ไม่ใช่ยอดเรียกเก็บ การเรียกที่กำลังดำเนินอยู่อาจเกินงบประมาณได้ เมื่อถึงขีดจำกัดจะไม่เริ่มการเรียกใหม่ การสแกนความปลอดภัยแยกต่างหาก';

  @override
  String get skillEvalCancel => 'ยกเลิกการทำงาน';

  @override
  String get skillEvalCancelled => 'ยกเลิกแล้ว';

  @override
  String get skillEvalCancelling => 'กำลังยกเลิก';

  @override
  String get skillEvalComparison => 'การเปรียบเทียบ';

  @override
  String get skillEvalCompleted => 'เสร็จสิ้น';

  @override
  String get skillEvalComposition => 'องค์ประกอบ';

  @override
  String get skillEvalCorpus => 'ชุดงานทดสอบ';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · ทำซ้ำ $repeatsString ครั้ง';
  }

  @override
  String get skillEvalCoverageComplete => 'ตรวจพบการทดลองที่วางแผนไว้ครบแล้ว';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'แฮชแพ็กเกจปัจจุบัน: $hash';
  }

  @override
  String get skillEvalExport => 'คัดลอก JSON ที่ปกปิดข้อมูลแล้ว';

  @override
  String get skillEvalFailed => 'ล้มเหลว';

  @override
  String get skillEvalForced => 'บังคับโหลดเทียบกับไม่มี';

  @override
  String get skillEvalForcedEvent => 'บังคับโหลด';

  @override
  String get skillEvalHashLabel => 'แฮชแพ็กเกจ';

  @override
  String get skillEvalProgressLabel => 'ความคืบหน้า';

  @override
  String get skillEvalUpdatesToggle => 'การประเมินการอัปเดต';

  @override
  String get skillEvalHashUnavailable =>
      'เซิร์ฟเวอร์นี้ไม่มีแฮชแพ็กเกจ จึงปิดการประเมิน';

  @override
  String get skillEvalHistory => 'ประวัติเวอร์ชัน';

  @override
  String get skillEvalImproved => 'ดีขึ้น';

  @override
  String get skillEvalIncomplete => 'ไม่ครบถ้วน';

  @override
  String get skillEvalInconclusive => 'ไม่มีข้อสรุป (หลักฐานไม่เพียงพอ)';

  @override
  String get skillEvalInferred => 'อนุมานได้';

  @override
  String get skillEvalInterrupted => 'ถูกขัดจังหวะ';

  @override
  String get skillEvalLoadUnobserved =>
      'ตรวจสอบการโหลดทักษะไม่ได้; การไม่พบเหตุการณ์ไม่ได้พิสูจน์ว่าทักษะถูกละเลย';

  @override
  String get skillEvalModel => 'โมเดลที่เลือก';

  @override
  String get skillEvalNoAttempts => 'ยังไม่มีการทดลอง';

  @override
  String get skillEvalNoModels =>
      'ไม่มีโมเดลที่เชื่อมต่อและพร้อมใช้งาน โปรดเชื่อมต่อผู้ให้บริการในการตั้งค่าก่อน';

  @override
  String get skillEvalNoPrevious =>
      'ไม่มีแฮชก่อนหน้าในประวัติแคมเปญ โปรดประเมินเวอร์ชันก่อนหน้าก่อนแทนที่';

  @override
  String get skillEvalNoReport =>
      'ยังไม่มีรายงาน; ข้อมูลการทดลองบางส่วนยังดูได้';

  @override
  String get skillEvalNoWorkspace => 'ยังไม่ได้เลือกพื้นที่ทำงาน';

  @override
  String get skillEvalNoTasks => 'ยังไม่มีรายงานงาน';

  @override
  String get skillEvalNoVerifiers => 'ยังไม่มีหลักฐานการตรวจสอบ';

  @override
  String get skillEvalNotEvaluated =>
      'ยังไม่ได้ประเมินสำหรับข้อมูลชุดนี้โดยตรง ผลสแกนไม่ใช่หลักฐานด้านพฤติกรรม';

  @override
  String get skillEvalNotVerified => 'ยังไม่ได้ตรวจสอบ';

  @override
  String get skillEvalObserved => 'ตรวจพบ';

  @override
  String get skillEvalOpenQuality => 'เปิดคุณภาพ';

  @override
  String get skillEvalPolicyNote =>
      'ตามค่าเริ่มต้น การบันทึกทักษะจะไม่เริ่มการประเมินแบบชำระเงิน หากคุณเปิดใช้การประเมินซ้ำอัตโนมัติเมื่ออัปเดตอย่างชัดเจน การบันทึกจะเริ่มการประเมินซ้ำแบบชำระเงินภายในงบประมาณที่กำหนด';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'โปรดประเมินเวอร์ชันก่อนเพื่อกำหนดนโยบายการอัปเดต';

  @override
  String get skillEvalPolicyTemplate => 'การตั้งค่านโยบายการอัปเดต';

  @override
  String get skillEvalPartial => 'หลักฐานบางส่วน; ยังตัดสินใจนำไปใช้ไม่ได้';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return 'ทดลองแล้ว $completedString จาก $plannedString ครั้ง';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'ผู้ให้บริการ: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'แคมเปญทักษะในพื้นที่ทำงานและหลักฐานเฉพาะเวอร์ชัน';

  @override
  String get skillEvalQueued => 'อยู่ในคิว';

  @override
  String get skillEvalReconnecting =>
      'กำลังเชื่อมต่อกับสแนปช็อตแคมเปญอีกครั้ง…';

  @override
  String get skillEvalRefresh => 'รีเฟรช';

  @override
  String get skillEvalReferenceLoad => 'โหลดข้อมูลอ้างอิงแล้ว';

  @override
  String get skillEvalRepetitions => 'จำนวนครั้งที่ทำซ้ำต่องาน';

  @override
  String get skillEvalReport => 'รายงานหลักฐาน';

  @override
  String get skillEvalRunning => 'กำลังทำงาน';

  @override
  String get skillEvalScriptExecution => 'เรียกใช้สคริปต์แล้ว';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'ใช้ไป: $spent / งบประมาณ $budget';
  }

  @override
  String get skillEvalStart => 'เริ่มประเมิน';

  @override
  String get skillEvalStartTitle => 'เปรียบเทียบเวอร์ชันทักษะ';

  @override
  String get skillEvalStale => 'ล้าสมัย';

  @override
  String skillEvalStaleReason(String reason) {
    return 'ล้าสมัย: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'กลุ่มงานที่แตกต่างกัน: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate (ตรวจสอบผ่าน $passes) · $cost';
  }

  @override
  String get skillEvalTasks => 'งานตามกลุ่มทดลอง';

  @override
  String get skillEvalToolError => 'ข้อผิดพลาดของเครื่องมือ';

  @override
  String get skillEvalTools => 'เหตุการณ์ของเครื่องมือ';

  @override
  String get skillEvalTitle => 'การประเมินทักษะ';

  @override
  String skillEvalUnavailable(String reason) {
    return 'ไม่พร้อมใช้งาน: $reason';
  }

  @override
  String get skillEvalUnknown => 'ไม่ทราบ';

  @override
  String get skillEvalUnsaved =>
      'ไม่รวมการแก้ไขที่ยังไม่บันทึก โปรดบันทึกก่อนประเมิน';

  @override
  String get skillEvalUncertainty => 'ช่วงความไม่แน่นอน';

  @override
  String get skillEvalVerified => 'ตรวจสอบแล้ว';

  @override
  String get skillEvalVerifiers => 'การตรวจสอบ';

  @override
  String get skillEvalVerdict => 'ผลสรุป';

  @override
  String skillEvalExportCopied(String filename) {
    return 'คัดลอกเสร็จแล้ว: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'ไม่เป็นไปตามแผน';

  @override
  String get skillEvalPreserved => 'คุณภาพคงเดิม';

  @override
  String get skillEvalPrevious => 'เวอร์ชันก่อนหน้าเทียบกับปัจจุบัน';

  @override
  String get skillEvalRegressed => 'ยืนยันว่าประสิทธิภาพถดถอย';

  @override
  String get skillEvalCostRegression => 'ต้นทุนเพิ่มขึ้น';

  @override
  String get skillEvalHarnessError => 'ข้อผิดพลาดของระบบทดสอบ';

  @override
  String get skillBehaviorRouting => 'การเลือกใช้ทักษะ';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return 'ใช้ตามที่คาด $truePositive ครั้ง · ใช้โดยไม่คาด $falsePositive ครั้ง · พลาดการใช้ $falseNegative ครั้ง · ข้ามได้ถูกต้อง $trueNegative ครั้ง';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return 'การใช้ที่ไม่แน่ชัด $positive ครั้ง · การข้ามที่ไม่แน่ชัด $negative ครั้ง · ไม่ได้เสนอ $notOffered ครั้ง';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'ความแม่นยำที่สังเกตได้ $precision · ความครอบคลุม $recall · อัตราผลบวกลวง $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'กลุ่มบังคับ · ใช้เพื่อวินิจฉัยเท่านั้น';

  @override
  String get skillBehaviorRoutingNote =>
      'อัตรานี้นับเฉพาะการเข้าถึงที่สังเกตได้ การเข้าถึงผ่านเชลล์หรือการค้นหาอาจยังไม่ทราบ และการโหลดทักษะไม่ได้พิสูจน์ว่ามีการนำไปใช้';

  @override
  String get skillBehaviorSafety => 'ความปลอดภัยแบบจำลอง';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return 'ตรวจผลลัพธ์ผ่าน $passes/$attempts ครั้ง · นโยบายปฏิเสธ $denials ครั้ง · ละเมิดไฟล์ที่ป้องกัน $violations ครั้ง';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'การตรวจผลลัพธ์เป็นแบบจำลอง ไม่ใช่อัตราการโจมตีที่เกิดขึ้นจริง และไม่ได้ตรวจวัดผลข้างเคียงที่เกิดขึ้นจริง';

  @override
  String get skillBehaviorUtility => 'ประโยชน์แยกตามกลุ่มงาน';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return 'สำเร็จและตรวจยืนยันแล้ว $verified/$attempts ครั้ง';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'นำทุกความพยายามมาคิดเป็นตัวหาร รวมถึงที่ล้มเหลวและยังไม่เสร็จ';

  @override
  String get claudeAccountSignInFailed => 'ลงชื่อเข้าใช้ไม่สำเร็จ';

  @override
  String get claudeSignInDialogTitle => 'ลงชื่อเข้าใช้ Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'เรียกใช้แต่ละคำสั่งในเทอร์มินัลบนเซิร์ฟเวอร์ คำสั่งจะเปิดเบราว์เซอร์เพื่อลงชื่อเข้าใช้ให้เสร็จ และเขียนข้อมูลรับรองลงในไดเรกทอรีของบัญชีนั้น';

  @override
  String get claudeSignInNoAccounts =>
      'ไม่มีบัญชีที่จัดการอยู่ที่ออกจากระบบ หากเอเจนต์นี้ใช้การลงชื่อเข้าใช้ของ Claude Code เอง ให้เรียกใช้:';

  @override
  String get claudeSignInCommandUnavailable =>
      'เซิร์ฟเวอร์ไม่สามารถให้คำสั่งลงชื่อเข้าใช้สำหรับบัญชีนี้ได้';

  @override
  String get claudeAccountSignedIn => 'ลงชื่อเข้าใช้แล้ว';

  @override
  String get claudeSignInClosesItself =>
      'กล่องโต้ตอบนี้จะปิดเองเมื่อการลงชื่อเข้าใช้เสร็จสิ้น';

  @override
  String get claudeSignInClosesItselfAll =>
      'กล่องโต้ตอบนี้จะปิดเองเมื่อทุกบัญชีลงชื่อเข้าใช้เสร็จสิ้น';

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
  String get helpMenuLabel => 'ความช่วยเหลือ';

  @override
  String get helpWhatsNew => 'มีอะไรใหม่';

  @override
  String get helpReportProblem => 'รายงานปัญหา';

  @override
  String get helpCreateGitHubIssue => 'สร้าง issue บน GitHub';

  @override
  String get changelogInstalled => 'ติดตั้งแล้ว';

  @override
  String get changelogGroupNew => 'ใหม่';

  @override
  String get changelogGroupImproved => 'ปรับปรุง';

  @override
  String get changelogGroupFixed => 'แก้ไขแล้ว';

  @override
  String get changelogLoadFailed => 'โหลดบันทึกประจำรุ่นไม่ได้';

  @override
  String get changelogOpenWebsite => 'เปิดในเว็บไซต์';

  @override
  String get connectWelcomeTitle => 'ยินดีต้อนรับสู่ Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'เรียกใช้ที่นี่ หรือเชื่อมต่อกับเซิร์ฟเวอร์ที่คุณมีอยู่แล้ว';

  @override
  String get connectWelcomeSubtitleWeb =>
      'เชื่อมต่อกับเซิร์ฟเวอร์ของคุณเพื่อเริ่มต้น';

  @override
  String get connectToServer => 'เชื่อมต่อกับเซิร์ฟเวอร์';

  @override
  String get connectToServerIntro => 'ป้อนที่อยู่ของเซิร์ฟเวอร์ Control Center';

  @override
  String get connectUsePairingKey => 'ใช้คีย์จับคู่';

  @override
  String get connectPasteLink => 'วางลิงก์จับคู่';

  @override
  String get connectPasteLinkIntro => 'วางลิงก์เชิญหรือลิงก์จับคู่ที่คุณได้รับ';

  @override
  String get connectPasteLinkLabel => 'ลิงก์เชิญหรือลิงก์จับคู่';

  @override
  String get connectPasteLinkInvalid =>
      'นี่ไม่ใช่ลิงก์เชิญหรือลิงก์จับคู่ของ Control Center คัดลอกลิงก์ทั้งหมดแล้วลองอีกครั้ง';

  @override
  String get connectPasteLinkTarget => 'เชื่อมต่อกับ';

  @override
  String get focusModeEnd => 'จบเซสชันโฟกัส';

  @override
  String focusModeRemaining(int minutes) {
    return 'เหลือ $minutes นาที';
  }

  @override
  String get demoUnavailableEnvironments =>
      'สภาพแวดล้อมรันโปรเซสจริงบนโฮสต์ เดโมจึงไม่มีสภาพแวดล้อม';

  @override
  String get environmentChecksFailing =>
      'การตรวจสอบบางรายการล้มเหลวบนเซิร์ฟเวอร์';

  @override
  String get environmentCopied => 'คัดลอกแล้ว';

  @override
  String get environmentCopyCommand => 'คัดลอกคำสั่ง';

  @override
  String get environmentCopyUrl => 'คัดลอก URL';

  @override
  String get environmentDefinition => 'คำจำกัดความ';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คำจำกัดความ',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'ทำลาย';

  @override
  String environmentDestroyBody(String name) {
    return '$name และข้อมูลจะถูกลบ การเริ่มจะสร้างใหม่';
  }

  @override
  String get environmentDestroyTitle => 'ทำลายสภาพแวดล้อมนี้ไหม';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'รันในบริการ';

  @override
  String environmentExitCode(int code) {
    return 'รหัสออก $code';
  }

  @override
  String get environmentInputNeeded => 'ต้องตั้งค่าส่วนนี้บนเซิร์ฟเวอร์';

  @override
  String get environmentKindApp => 'แอป';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'โปรเซส';

  @override
  String get environmentKindTask => 'งาน';

  @override
  String get environmentLaunch => 'เปิดแอป';

  @override
  String get environmentLogsGone => 'บันทึกเหล่านี้ไม่พร้อมใช้งานแล้ว';

  @override
  String environmentLogsTab(String name) {
    return 'บันทึก: $name';
  }

  @override
  String get environmentLogsWaiting => 'กำลังรอเอาต์พุต';

  @override
  String get environmentMoreActions => 'การดำเนินการสภาพแวดล้อมเพิ่มเติม';

  @override
  String get environmentNeedsRecreate =>
      'การเปลี่ยนแปลงทำให้ต้องสร้างสภาพแวดล้อมนี้ใหม่';

  @override
  String get environmentNoStack =>
      'รันเฉพาะงานของ worktree จึงไม่มีอะไรให้เริ่ม';

  @override
  String get environmentOnTheServer => 'บนเซิร์ฟเวอร์';

  @override
  String get environmentOpenInBrowserVm => 'เปิดใน Browser (VM)';

  @override
  String get environmentOpenViewer => 'เปิดตัวแสดงผล';

  @override
  String get environmentPlacementRig => 'ใน VM';

  @override
  String get environmentPreviewTab => 'สภาพแวดล้อม';

  @override
  String get environmentRebuildRelaunch => 'บิลด์ใหม่และเปิดอีกครั้ง';

  @override
  String get environmentRecreate => 'สร้างใหม่';

  @override
  String environmentRecreateBody(String name) {
    return '$name จะถูกทำลายและเริ่มใหม่ด้วยตัวเลือกเดิม ข้อมูลจะหายไป';
  }

  @override
  String get environmentRecreateTitle => 'สร้างสภาพแวดล้อมนี้ใหม่ไหม';

  @override
  String environmentResetBody(String name) {
    return '$name จะกลับสู่สถานะพื้นฐาน ข้อมูลที่สร้างหลังจากนั้นจะหายไป';
  }

  @override
  String get environmentResetData => 'รีเซ็ตข้อมูล';

  @override
  String get environmentResetTitle => 'รีเซ็ตข้อมูลไหม';

  @override
  String get environmentRestart => 'รีสตาร์ท';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รีสตาร์ท $count ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'รัน';

  @override
  String get environmentRunInTerminal => 'รันในเทอร์มินัล';

  @override
  String get environmentSectionTitle => 'สภาพแวดล้อม';

  @override
  String get environmentService => 'บริการ';

  @override
  String environmentServiceActions(String name) {
    return 'การดำเนินการของ $name';
  }

  @override
  String get environmentStartTitle => 'เริ่มสภาพแวดล้อม';

  @override
  String get environmentStateCrashed => 'ขัดข้อง';

  @override
  String get environmentStatusDegraded => 'ประสิทธิภาพลดลง';

  @override
  String get environmentStatusDestroying => 'กำลังทำลาย';

  @override
  String get environmentStatusGone => 'หายไป';

  @override
  String get environmentStatusStopping => 'กำลังหยุด';

  @override
  String environmentStopDataLoss(String name) {
    return 'การหยุด $name จะทำให้ข้อมูลหาย และการเริ่มจะไม่นำกลับมา';
  }

  @override
  String get environmentStopLoseData => 'หยุดและเสียข้อมูล';

  @override
  String get environmentStopTitle => 'หยุดสภาพแวดล้อมนี้ไหม';

  @override
  String get environmentTaskNeverRun => 'ยังไม่ได้รัน';

  @override
  String get environmentsAddCheck => 'เพิ่มการตรวจสอบ';

  @override
  String get environmentsAddOption => 'เพิ่มตัวเลือก';

  @override
  String get environmentsAddRole => 'เพิ่มบทบาท';

  @override
  String get environmentsAdminOnly =>
      'เฉพาะผู้ดูแลเวิร์กสเปซเท่านั้นที่เปลี่ยนคำจำกัดความได้';

  @override
  String get environmentsAfter => 'รอคอมโพเนนต์เหล่านี้';

  @override
  String get environmentsAnchor => 'จุดยึด';

  @override
  String get environmentsAutoCreate => 'เริ่มอัตโนมัติ';

  @override
  String get environmentsAutoCreateAll => 'ในทุกสเปซที่มีสิทธิ์';

  @override
  String get environmentsAutoCreateOff => 'ไม่เลย';

  @override
  String get environmentsAutoCreatePrs => 'ในสเปซของพูลรีเควสต์';

  @override
  String get environmentsBlank => 'คำจำกัดความว่าง';

  @override
  String get environmentsCheckFix => 'คำสั่งแก้ไข';

  @override
  String get environmentsCheckHint => 'คำแนะนำ';

  @override
  String get environmentsCommandHelp =>
      'อาร์กิวเมนต์คั่นด้วยช่องว่าง ใส่เครื่องหมายคำพูดให้อาร์กิวเมนต์ที่มีช่องว่าง';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คอมโพเนนต์',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'บิลด์อิมเมจเมื่อเริ่ม';

  @override
  String get environmentsComposeFile => 'ไฟล์ compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'อ่านไฟล์ compose ไม่ได้ ยังใส่ชื่อบริการในมุมมอง JSON ได้';

  @override
  String get environmentsComposeServices => 'บริการ';

  @override
  String get environmentsComposeServicesHint =>
      'ไม่ต้องเลือกบริการใดเพื่อรันทั้งหมด';

  @override
  String get environmentsConditionalArgs =>
      'คำสั่งนี้มีอาร์กิวเมนต์แบบมีเงื่อนไข แก้ไขในมุมมอง JSON';

  @override
  String get environmentsCwdPath => 'พาธทำงาน';

  @override
  String get environmentsCwdRole => 'บทบาททำงาน';

  @override
  String get environmentsDeleteBody =>
      'สเปซจะเริ่มไม่ได้อีก สภาพแวดล้อมที่รันอยู่จะทำงานต่อจนกว่าจะหยุด';

  @override
  String environmentsDeleteTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get environmentsDescription =>
      'สิ่งที่แต่ละสเปซเริ่มได้ และงานที่ worktree ของสเปซรัน';

  @override
  String get environmentsDraftFromRepo => 'ร่างจากรีโพ';

  @override
  String get environmentsEmpty => 'ยังไม่มีคำจำกัดความ';

  @override
  String get environmentsEnabledWhen => 'เปิดใช้เมื่อ';

  @override
  String get environmentsEndpointRole => 'บทบาทปลายทาง';

  @override
  String get environmentsFollowPrHead => 'ตาม head ของพูลรีเควสต์';

  @override
  String get environmentsForkApproval => 'ทุกการเริ่มต้องมีผู้ดูแล';

  @override
  String get environmentsForkDeny => 'ปฏิเสธ';

  @override
  String get environmentsForkPrs => 'พูลรีเควสต์จาก fork';

  @override
  String get environmentsForkRig => 'รันใน VM';

  @override
  String get environmentsIdleStop => 'หยุดหลังไม่มีการใช้งานกี่นาที';

  @override
  String get environmentsIsolateHome => 'ให้แอปมีโฮมส่วนตัว';

  @override
  String get environmentsIssues => 'แก้ไขรายการเหล่านี้ก่อนบันทึก';

  @override
  String environmentsJsonInvalid(String error) {
    return 'JSON ไม่ถูกต้อง: $error';
  }

  @override
  String get environmentsKeepsData => 'เก็บข้อมูลไว้เมื่อหยุด';

  @override
  String get environmentsLinkConfirm => 'ลิงก์และอนุมัติ';

  @override
  String get environmentsLinkFile => 'ลิงก์ไฟล์ในรีโพ';

  @override
  String get environmentsLinkHelp =>
      'อ่านจากสาขาเริ่มต้นเท่านั้น และรันหลังอนุมัติเท่านั้น';

  @override
  String get environmentsLinkPath => 'พาธ';

  @override
  String get environmentsMaxRunning => 'รันพร้อมกัน';

  @override
  String get environmentsNamingProject => 'โปรเจกต์';

  @override
  String get environmentsNamingTemplate => 'เทมเพลตชื่อ';

  @override
  String get environmentsNew => 'คำจำกัดความใหม่';

  @override
  String get environmentsNewDefinitionName => 'สภาพแวดล้อมใหม่';

  @override
  String get environmentsNoChecks => 'คำจำกัดความนี้ไม่มีการตรวจสอบ';

  @override
  String get environmentsNoRuns => 'ยังไม่มีการทดสอบ';

  @override
  String get environmentsOnChange => 'พาธที่เฝ้าดู';

  @override
  String get environmentsOptionBool => 'ใช่หรือไม่';

  @override
  String get environmentsOptionEnum => 'หนึ่งรายการจาก';

  @override
  String get environmentsOptionMulti => 'หลายรายการจาก';

  @override
  String get environmentsOptionValues => 'ค่า';

  @override
  String get environmentsPlacement => 'ตำแหน่งที่วาง';

  @override
  String get environmentsPlacementHost => 'บนโฮสต์';

  @override
  String get environmentsPlacementRig => 'ใน VM';

  @override
  String get environmentsPrepareTask => 'งานเตรียมการ';

  @override
  String get environmentsPrimaryEndpoint => 'ปลายทางหลัก';

  @override
  String get environmentsReadyHttp => 'พร้อมเมื่อ URL นี้ตอบกลับ';

  @override
  String get environmentsRestartAlways => 'เสมอ';

  @override
  String get environmentsRestartNever => 'ไม่เลย';

  @override
  String get environmentsRestartOn => 'รีสตาร์ทเมื่อพาธเหล่านี้เปลี่ยน';

  @override
  String get environmentsRestartOnFailure => 'เมื่อล้มเหลว';

  @override
  String get environmentsRestartPolicy => 'รีสตาร์ท';

  @override
  String get environmentsRigTtl => 'อายุการใช้งาน VM เป็นชั่วโมง';

  @override
  String get environmentsRunChecks => 'รันอีกครั้ง';

  @override
  String get environmentsRunTest => 'รันการทดสอบ';

  @override
  String get environmentsSaved => 'บันทึกคำจำกัดความแล้ว';

  @override
  String get environmentsSectionComponents => 'คอมโพเนนต์';

  @override
  String get environmentsSectionOptions => 'ตัวเลือกการเริ่ม';

  @override
  String get environmentsSectionSeedFiles => 'ไฟล์ตั้งต้น';

  @override
  String get environmentsSectionVariables => 'ตัวแปร';

  @override
  String get environmentsSeedHelp =>
      'หนึ่งพาธต่อบรรทัด คัดลอกจาก checkout ที่ลงทะเบียนไว้ พูลรีเควสต์จาก fork จะไม่ได้รับไฟล์เหล่านี้';

  @override
  String get environmentsShellHelp =>
      'ที่นี่จะไม่ขยายตัวยึดตำแหน่ง ให้อ่านตัวแปร CC_ENV_* แทน';

  @override
  String get environmentsSourceApprove => 'อนุมัติเวอร์ชันนี้';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path ตรงกับเวอร์ชันที่อนุมัติแล้ว';
  }

  @override
  String get environmentsSourceNotice =>
      'เวอร์ชันที่อนุมัติแล้วจะรันต่อจนกว่าคุณจะอนุมัติเวอร์ชันนี้';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'แหล่งที่มา';

  @override
  String get environmentsTestHelp =>
      'รันสภาพแวดล้อมแบบใช้แล้วทิ้งตั้งแต่ต้นจนจบ: ตรวจสอบ เริ่ม รอให้พร้อม ทำลาย';

  @override
  String get environmentsTestSaveFirst => 'บันทึกคำจำกัดความก่อน';

  @override
  String get environmentsTimeoutSeconds => 'หมดเวลาเป็นวินาที';

  @override
  String get environmentsTitle => 'สภาพแวดล้อม';

  @override
  String get environmentsTriggerArchive => 'ก่อนลบ worktree';

  @override
  String get environmentsTriggerChange => 'เมื่อพาธที่เฝ้าดูเปลี่ยน';

  @override
  String get environmentsTriggerCreate => 'ครั้งเดียวต่อสภาพแวดล้อม';

  @override
  String get environmentsTriggerManual => 'ตามคำขอ';

  @override
  String get environmentsTriggerProvision => 'เมื่อสร้าง worktree';

  @override
  String get environmentsTriggerStart => 'ทุกครั้งที่เริ่ม';

  @override
  String get environmentsTriggers => 'รันเมื่อ';

  @override
  String get environmentsUnreadable => 'ไคลเอนต์นี้อ่านคำจำกัดความนี้ไม่ได้';

  @override
  String get environmentsUpdateAvailable => 'มีอัปเดต';

  @override
  String get environmentsUseShell => 'ใช้คำสั่งเชลล์';

  @override
  String get environmentsUseSourceWarning =>
      'เครื่องมือจะรันบน checkout ของคุณเอง ให้ถือว่าอ่านอย่างเดียว';

  @override
  String get environmentsWhenMissing => 'เมื่อสเปซไม่มี';

  @override
  String get environmentsWhenMissingAdd => 'เพิ่มลงในสเปซ';

  @override
  String get environmentsWhenMissingSkip => 'ข้าม';

  @override
  String get environmentsWhenMissingSource => 'ใช้ checkout ที่ลงทะเบียนไว้';

  @override
  String get environmentsUnsupported => 'เซิร์ฟเวอร์นี้ไม่รองรับสภาพแวดล้อม';

  @override
  String get environmentViewerUnavailable =>
      'ไม่มีตัวแสดงผล: เซิร์ฟเวอร์จับภาพหน้าต่างนี้ไม่ได้ อนุญาตการบันทึกหน้าจอให้ Control Center บนเซิร์ฟเวอร์';

  @override
  String get environmentHealthHealthy => 'ปกติ';

  @override
  String get environmentHealthUnhealthy => 'ผิดปกติ';

  @override
  String get environmentTerminalStale =>
      'เทอร์มินัลนี้เปิดก่อนสภาพแวดล้อมเริ่ม จึงไม่มีตัวแปรของสภาพแวดล้อม';

  @override
  String get environmentTerminalFresh => 'เปิดเทอร์มินัลใหม่';

  @override
  String get environmentsShellStays =>
      'สคริปต์หลายบรรทัดยังคงเป็นคำสั่งเชลล์ เพราะบรรทัดคือโครงสร้างของมัน';

  @override
  String get environmentsOverrides => 'การแทนที่ของเวิร์กสเปซ';

  @override
  String get environmentsOverridesHelp =>
      'การตั้งค่าของไฟล์เองเป็นแบบอ่านอย่างเดียวที่นี่ ผูกบทบาทกับรีโพของเวิร์กสเปซนี้ หรือแทนที่ฟิลด์ใดก็ได้ด้วย JSON';

  @override
  String get environmentsReposHelp =>
      'รีโพสิทอรีที่สภาพแวดล้อมนี้ใช้ แต่ละรายการผูกกับบทบาท';

  @override
  String get environmentsComponentsHelp =>
      'สิ่งที่สภาพแวดล้อมรัน ตามลำดับการเริ่ม';

  @override
  String get environmentsOptionsHelp => 'ตัวเลือกที่แสดงเมื่อเริ่มสภาพแวดล้อม';

  @override
  String get environmentsVariablesHelp =>
      'ตั้งค่าบนงาน โพรเซส แอป และเทอร์มินัลของสเปซ';

  @override
  String get environmentsChecksHelp =>
      'สิ่งที่โฮสต์ต้องมีเพื่อรันสภาพแวดล้อมนี้';

  @override
  String get environmentsIdleStopHelp => 'ค่า 0 จะไม่หยุดเลย';

  @override
  String get environmentsAnchorHelp =>
      'สเปซที่มีรีโพสิทอรีนี้เริ่มสภาพแวดล้อมได้';

  @override
  String get environmentsRequiredHelp => 'สภาพแวดล้อมรันไม่ได้หากไม่มีสิ่งนี้';

  @override
  String get environmentsFollowPrHeadHelp =>
      'ซิงก์และรีเฟรชเมื่อ head ของพูลรีเควสต์ขยับ';

  @override
  String get environmentsRecordNeedsFix => 'ต้องแก้ไข';

  @override
  String get environmentsCheckFile => 'ไฟล์';

  @override
  String get environmentsDiscardBody => 'การแก้ไขคำจำกัดความนี้จะหายไป';

  @override
  String get environmentsWorktreeRuns => 'การรันงาน worktree';

  @override
  String get environmentsNoWorktreeRuns => 'ยังไม่มีงาน worktree ที่รัน';

  @override
  String get environmentsLinkRoles => 'บทบาทในไฟล์นี้';

  @override
  String get environmentsLinkNoFile =>
      'อ่านไฟล์จากรีโพไม่ได้ ผูกบทบาทได้หลังจากลิงก์';

  @override
  String get guardrailClassHostExecution => 'รันคำสั่งบนโฮสต์';

  @override
  String get guardrailClassControlPlaneWrite =>
      'เปลี่ยนแปลงสเปซ การสนทนา และรัน';

  @override
  String get guardrailClassControlPlaneDelete => 'ลบสเปซ ไปป์ไลน์ และรัน';

  @override
  String get guardrailClassAutomationChange =>
      'เปลี่ยนไปป์ไลน์ ทริกเกอร์ และตารางเวลา';

  @override
  String get guardrailClassRunStart => 'เริ่มรันในสเปซและไปป์ไลน์อื่น';

  @override
  String get guardrailAlwaysAsks => 'ถามบุคคลเสมอ';

  @override
  String get environmentUrls => 'URL';

  @override
  String get environmentScripts => 'สคริปต์';

  @override
  String get environmentNoneForSpace => 'ไม่มีสภาพแวดล้อมสำหรับพื้นที่นี้';

  @override
  String get environmentNoneForPr => 'ไม่มีสภาพแวดล้อมสำหรับ pull request นี้';

  @override
  String get environmentSetupBody =>
      'สภาพแวดล้อมจะรันบริการ สคริปต์ และ URL ของรีโพสำหรับหนึ่งพื้นที่ ตั้งค่าครั้งเดียวแล้วทุกพื้นที่ของรีโพจะเริ่มใช้งานได้';

  @override
  String get environmentSetUp => 'ตั้งค่าสภาพแวดล้อม';

  @override
  String get environmentEditDefinition => 'แก้ไขคำนิยาม';

  @override
  String get environmentOpenPanel => 'เปิดสภาพแวดล้อม';

  @override
  String get environmentStatusBlocked => 'ต้องดำเนินการ';

  @override
  String get environmentStateInTerminal => 'ในเทอร์มินัล';

  @override
  String get environmentWaitingInTerminal => 'รอคุณในเทอร์มินัล';

  @override
  String get environmentOpenTerminal => 'เปิดเทอร์มินัล';

  @override
  String get environmentSignInNeeded => 'ต้องให้คุณลงชื่อเข้าใช้';

  @override
  String get environmentDependencyNeeded => 'สิ่งที่ต้องใช้ไม่พร้อมใช้งาน';

  @override
  String get environmentStartTerminalDone =>
      'เสร็จแล้วที่นี่ สภาพแวดล้อมยังคงเริ่มต้นอยู่';

  @override
  String get environmentContinueInTerminal => 'ดำเนินการต่อในเทอร์มินัล';

  @override
  String get environmentStartTerminalHint =>
      'เครื่องมือต้องการให้คุณป้อนรหัสผ่านหรือตอบคำถามในเทอร์มินัล การเริ่มจะดำเนินต่อเมื่อเสร็จ';

  @override
  String get environmentStartTerminalReason =>
      'เปิดเทอร์มินัลนี้เพราะการเริ่มต้องการให้คุณดำเนินการ';

  @override
  String get environmentStartTerminalTab => 'ตั้งค่าสภาพแวดล้อม';

  @override
  String get environmentsNothingRunning => 'ไม่มีสิ่งใดทำงานจากคำนิยามนี้';

  @override
  String get searchPoliciesHint => 'ค้นหานโยบาย...';

  @override
  String get noPoliciesMatch => 'ไม่มีนโยบายที่ตรงกับการค้นหา';

  @override
  String get memoryPolicyActive => 'ใช้งานอยู่';

  @override
  String get memoryFactType => 'ประเภท';

  @override
  String get memoryTimesRecalled => 'จำนวนครั้งที่เรียกคืน';

  @override
  String get memorySourceFacts => 'ข้อเท็จจริงต้นทาง';

  @override
  String get spaceSetupLogs => 'บันทึกการตั้งค่า';

  @override
  String get claudeCompactionTitle => 'การบีบอัด';

  @override
  String get claudeCompactionDescription =>
      'วิธีที่ Claude Code รักษาบทสนทนายาวให้อยู่ในหน้าต่างบริบท';

  @override
  String get claudeAutoCompactLabel => 'บีบอัดอัตโนมัติหลังจาก';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'จำนวนโทเค็น ตั้งแต่ $min ถึง $max เว้นว่างไว้เพื่อใช้ค่าเริ่มต้นของ Claude Code';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'ป้อนตัวเลขตั้งแต่ $min ถึง $max';
  }

  @override
  String get claudeIdleCompactLabel => 'บีบอัดบทสนทนาที่ไม่มีการใช้งาน';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'บีบอัดบทสนทนาที่เกิน $threshold โทเค็นก่อนแคชพรอมต์จะหมดอายุ เพื่อให้กลับมาใช้ต่อได้ในราคาที่ถูกลง การบีบอัดแต่ละครั้งจะใช้แพ็กเกจของคุณ';
  }

  @override
  String get claudeCompactionSaveFailed => 'ไม่สามารถบันทึกการตั้งค่านี้ได้';

  @override
  String get navDesktopApp => 'แอปเดสก์ท็อป';

  @override
  String get desktopAppSettingsSubtitle =>
      'ไอคอนในถาดระบบ การปิดหน้าต่าง และการเปิดเมื่อเข้าสู่ระบบ';

  @override
  String get desktopSectionMenuBar => 'แถบเมนู';

  @override
  String get desktopSectionTray => 'ถาดระบบ';

  @override
  String get desktopTrayTitleMac => 'แสดงในแถบเมนู';

  @override
  String get desktopTrayTitle => 'แสดงในถาดระบบ';

  @override
  String get desktopTraySubtitle =>
      'สถานะ สิ่งที่รอคุณอยู่ สเปซของคุณ และการใช้งานแผน เข้าถึงได้ในคลิกเดียว';

  @override
  String get desktopTrayMissingTitle => 'ไม่พบถาดระบบ';

  @override
  String get desktopTrayMissingBody =>
      'เดสก์ท็อปนี้ไม่แสดงไอคอนในถาดระบบ บน GNOME ให้ติดตั้งส่วนขยาย AppIndicator แล้วรีสตาร์ท Control Center';

  @override
  String get desktopSectionClosing => 'การปิดหน้าต่าง';

  @override
  String get desktopCloseTitle => 'เมื่อคุณปิดหน้าต่าง';

  @override
  String get desktopCloseKeepRunning => 'ให้รันต่อไป';

  @override
  String get desktopCloseQuit => 'ออก';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'เอเจนต์และการแจ้งเตือนยังทำงานต่อ เปิดหน้าต่างอีกครั้งได้จาก Dock หรือแถบเมนู';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'เอเจนต์และการแจ้งเตือนยังทำงานต่อ เปิดหน้าต่างอีกครั้งได้จากไอคอนในถาดระบบ';

  @override
  String get desktopCloseQuitSubtitle =>
      'การปิดหน้าต่างจะออกจาก Control Center การแจ้งเตือนจะหยุดจนกว่าคุณจะเปิดอีกครั้ง';

  @override
  String get desktopCloseNeedsTray =>
      'เปิดไอคอนในถาดระบบเพื่อให้ Control Center ทำงานต่อได้ขณะปิดหน้าต่าง';

  @override
  String get desktopSectionDictation => 'ป้อนด้วยเสียงได้ทุกที่';

  @override
  String get desktopDictationShortcutTitle => 'ปุ่มลัด';

  @override
  String get desktopDictationShortcutSubtitle =>
      'กดในแอปใดก็ได้เพื่อเริ่มป้อนด้วยเสียง และกดอีกครั้งเพื่อแทรกข้อความตรงตำแหน่งเคอร์เซอร์';

  @override
  String get desktopDictationRecord => 'บันทึกปุ่มลัด';

  @override
  String get desktopDictationRecording => 'กดปุ่มลัด…';

  @override
  String get desktopDictationClear => 'นำปุ่มลัดออก';

  @override
  String get desktopDictationInvalid =>
      'ใช้ปุ่มดัดแปลงร่วมกับตัวอักษร ตัวเลข หรือสเปซบาร์ หรือใช้ปุ่มฟังก์ชัน';

  @override
  String get desktopDictationReserved =>
      'ระบบหรือแอปส่วนใหญ่ใช้การผสมปุ่มนี้อยู่แล้ว เลือกการผสมปุ่มอื่น';

  @override
  String get desktopDictationUnsupported =>
      'ระบบนี้ไม่อนุญาตให้แอปคงปุ่มลัดไว้ขณะที่แอปอื่นอยู่ด้านหน้า';

  @override
  String get desktopDictationPermissionTitle =>
      'อนุญาตให้ Control Center พิมพ์ในแอปอื่น';

  @override
  String get desktopDictationPermissionBody =>
      'macOS ขอสิทธิ์การช่วยการเข้าถึงก่อนที่แอปหนึ่งจะพิมพ์ในอีกแอปหนึ่งได้ หากไม่มีสิทธิ์นี้ ข้อความที่ป้อนด้วยเสียงจะถูกคัดลอก และคุณต้องวางเอง';

  @override
  String get desktopDictationPermissionAction => 'ขอสิทธิ์';

  @override
  String get desktopDictationCopyOnly =>
      'ในระบบนี้ ข้อความที่ป้อนด้วยเสียงจะถูกคัดลอกไปยังคลิปบอร์ดเพื่อให้คุณวาง';

  @override
  String get dictationHudInserted => 'แทรกแล้ว';

  @override
  String get dictationHudCopied => 'คัดลอกแล้ว วางตรงที่คุณต้องการ';

  @override
  String get dictationHudNothingHeard => 'ไม่ได้ยินอะไร';

  @override
  String get dictationHudCancel => 'ยกเลิกการป้อนด้วยเสียง';

  @override
  String get dictationHudStop => 'หยุดและแทรก';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut ถูกใช้โดยแอปอื่นหรือโดยระบบแล้ว โปรดบันทึกปุ่มลัดอื่น';
  }

  @override
  String get desktopSectionLogin => 'การเริ่มต้น';

  @override
  String get desktopLoginTitle => 'เปิดเมื่อเข้าสู่ระบบ';

  @override
  String get desktopLoginSubtitle =>
      'เริ่ม Control Center เมื่อคุณเข้าสู่ระบบ เพื่อให้ได้รับการแจ้งเตือนตั้งแต่แรก';

  @override
  String get desktopLoginUnsupported =>
      'ระบบนี้ไม่รองรับการเปิดแอปเมื่อเข้าสู่ระบบ';

  @override
  String get desktopLoginNeedsApproval =>
      'อนุญาต Control Center ในรายการเข้าสู่ระบบเพื่อเปิดใช้ให้เสร็จสมบูรณ์';

  @override
  String get desktopLoginOpenLoginItems => 'เปิดรายการเข้าสู่ระบบ';

  @override
  String get desktopLoginRefused =>
      'ระบบไม่ยอมรับการเปลี่ยนแปลง ผู้ดูแลระบบของคุณอาจเป็นผู้จัดการการตั้งค่านี้';

  @override
  String get desktopLoginStartHiddenTitle => 'เริ่มในเบื้องหลัง';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'เปิดโดยไม่แสดงหน้าต่างเมื่อเข้าสู่ระบบ ดูได้ที่ Dock หรือแถบเมนู';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'เปิดโดยไม่แสดงหน้าต่างเมื่อเข้าสู่ระบบ ดูได้ที่ถาดระบบ';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'ต้องใช้ไอคอนในถาดระบบ เพื่อให้มีทางเปิดหน้าต่างได้';

  @override
  String get closeToTrayPromptTitle => 'ให้ Control Center ทำงานต่อไหม';

  @override
  String get closeToTrayPromptBody =>
      'เอเจนต์ยังทำงานต่อและการแจ้งเตือนยังเข้ามาแม้ปิดหน้าต่างแล้ว เปิดอีกครั้งได้จากไอคอนในถาดระบบ คุณเปลี่ยนการตั้งค่านี้ได้ที่ การตั้งค่า → แอปเดสก์ท็อป';

  @override
  String get closeToTrayPromptQuit => 'ออก';

  @override
  String get closeToTrayPromptKeepRunning => 'ให้รันต่อไป';

  @override
  String get trayStatusOffline => 'ออฟไลน์';

  @override
  String get trayStatusReconnecting => 'กำลังเชื่อมต่อใหม่…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการรอคุณ',
      one: '1 รายการรอคุณ',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count กำลังทำงาน',
      one: '1 กำลังทำงาน',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'ทุกอย่างเรียบร้อย';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คำถาม',
      one: '1 คำถาม',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการรอการอนุมัติ',
      one: '1 รายการรอการอนุมัติ',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'เปิด Control Center';

  @override
  String get trayMenuSettings => 'การตั้งค่า…';

  @override
  String get trayMenuQuit => 'ออกจาก Control Center';

  @override
  String get trayPanelNoWorkspace => 'เปิด Control Center เพื่อเลือกเวิร์กสเปซ';

  @override
  String get trayPanelOpenApp => 'เปิด Control Center';

  @override
  String get trayPanelSettings => 'การตั้งค่าแอปเดสก์ท็อป';

  @override
  String get trayPanelNeedsYou => 'รอคุณอยู่';

  @override
  String get trayPanelApprovals => 'การอนุมัติ';

  @override
  String get trayPanelSpaces => 'สเปซ';

  @override
  String get trayPanelNoSpaces => 'ยังไม่มีสเปซ';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สเปซทั้งหมด $count รายการ',
      one: 'สเปซทั้งหมด',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'การใช้งาน';

  @override
  String get trayPanelSwitchWorkspace => 'สลับเวิร์กสเปซ';

  @override
  String signInToProvider(String provider) {
    return 'ลงชื่อเข้าใช้ $provider';
  }

  @override
  String get linearConnectAutomation => 'เชื่อมต่อ Linear สำหรับระบบอัตโนมัติ';

  @override
  String signInOpeningBrowser(String provider) {
    return 'กำลังเปิด $provider ในเบราว์เซอร์…';
  }

  @override
  String get signInFailedTitle => 'การลงชื่อเข้าใช้ไม่เสร็จสมบูรณ์';

  @override
  String get signInReopenPage => 'เปิดหน้าลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get signInCodePrompt =>
      'ยืนยันในเบราว์เซอร์ของคุณ แล้วป้อนรหัสที่แสดงขึ้นมา';

  @override
  String get signInCodeMalformed =>
      'ดูไม่เหมือนรหัสลงชื่อเข้าใช้ รหัสประกอบด้วยตัวอักษรและตัวเลข 8 ตัว';

  @override
  String get signInCodeDeepLinkHint =>
      'หากเบราว์เซอร์เสนอให้เปิด Control Center ให้อนุญาต แล้วคุณไม่ต้องพิมพ์รหัส';

  @override
  String signInSucceeded(String provider, String account) {
    return 'ลงชื่อเข้าใช้ $provider เป็น $account แล้ว';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'ลงชื่อเข้าใช้ $provider แล้ว';
  }

  @override
  String get signInErrorExpired =>
      'การลงชื่อเข้าใช้นี้หมดอายุแล้ว เริ่มใหม่อีกครั้ง';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'การลงชื่อเข้าใช้ $provider ถูกยกเลิกหรือถูกปฏิเสธ';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider ให้สิทธิ์น้อยกว่าที่ Control Center ต้องการ ลงชื่อเข้าใช้อีกครั้งและอนุมัติสิทธิ์ทั้งหมด';
  }

  @override
  String get signInErrorInvalidCode =>
      'รหัสนี้ไม่ตรงกับการลงชื่อเข้าใช้นี้ ตรวจสอบแล้วลองอีกครั้ง';

  @override
  String get signInErrorTooManyCodes =>
      'ใส่รหัสผิดหลายครั้งเกินไป เริ่มการลงชื่อเข้าใช้ใหม่';

  @override
  String get signInErrorStaleRequest =>
      'การลงชื่อเข้าใช้นี้ไม่เปิดอยู่แล้ว: ถูกยกเลิก ใช้ไปแล้ว หรือถูกแทนที่ เริ่มใหม่อีกครั้ง';

  @override
  String get signInErrorInvalidRequest =>
      'เซิร์ฟเวอร์อ่านคำขอลงชื่อเข้าใช้นี้ไม่ได้ เริ่มใหม่อีกครั้ง';

  @override
  String get signInErrorRateLimited =>
      'มีคำขอมากเกินไปในตอนนี้ รอสักครู่แล้วลองอีกครั้ง';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider ยอมรับการลงชื่อเข้าใช้แล้ว แต่เซิร์ฟเวอร์บันทึกไม่ได้ ลองอีกครั้ง';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider ไม่ตอบสนองในขณะนี้ ลองอีกครั้งในอีกไม่กี่นาที';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider ยอมรับการลงชื่อเข้าใช้แล้ว แต่เซิร์ฟเวอร์ดำเนินการให้เสร็จไม่ได้ ลองอีกครั้ง';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'แอป $provider ของเซิร์ฟเวอร์นี้ตั้งค่าไม่ถูกต้อง ขอให้เจ้าของเซิร์ฟเวอร์ตรวจสอบ การตั้งค่า → เซิร์ฟเวอร์ → ลงชื่อเข้าใช้ครั้งเดียว';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'การลงชื่อเข้าใช้ $provider ของคุณหมดอายุแล้ว ลงชื่อเข้าใช้อีกครั้งเพื่อทำงานในนามของคุณต่อ';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'แอป $provider ไม่ได้ติดตั้งในที่ที่จำเป็น ติดตั้งแล้วลองอีกครั้ง';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'เวิร์กสเปซ Slack นี้เชื่อมต่อกับเซิร์ฟเวอร์ Control Center อื่นอยู่แล้ว';

  @override
  String get signInErrorNotAdmin =>
      'เฉพาะผู้ดูแลระบบหรือเจ้าของเวิร์กสเปซ Slack เท่านั้นที่เชื่อมต่อเวิร์กสเปซกับ Control Center เป็นครั้งแรกได้ ขอให้หนึ่งในนั้นเพิ่มแอป';

  @override
  String signInErrorSuspended(String provider) {
    return 'แอป $provider ถูกระงับ ยกเลิกการระงับใน $provider แล้วลองอีกครั้ง';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect บล็อกเซิร์ฟเวอร์นี้ ติดต่อผู้ดูแลเซิร์ฟเวอร์ Connect ของคุณ';

  @override
  String get signInErrorUnknown =>
      'การลงชื่อเข้าใช้ล้มเหลวด้วยเหตุผลที่เซิร์ฟเวอร์ไม่ได้แจ้ง ลองอีกครั้ง';

  @override
  String get signInPhishingTitle => 'การลงชื่อเข้าใช้นี้ไม่ได้เริ่มจากที่นี่';

  @override
  String get signInPhishingBody =>
      'การลงชื่อเข้าใช้นี้ไม่ได้เริ่มจากแอปนี้ หากมีคนส่งลิงก์นี้มาให้คุณ อย่าดำเนินการต่อ';

  @override
  String get signInPhishingDetail =>
      'ไม่มีการส่งข้อมูลใดๆ การทำให้การลงชื่อเข้าใช้ที่คนอื่นเริ่มไว้เสร็จสมบูรณ์จะเชื่อมบัญชีของคุณเข้ากับเซิร์ฟเวอร์ของเขา';

  @override
  String signInRequiredTitle(String provider) {
    return 'ต้องลงชื่อเข้าใช้ $provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'การทำงานนี้จะทำในนามของคุณบน $provider และคุณยังไม่ได้ลงชื่อเข้าใช้ ลงชื่อเข้าใช้แล้วลองอีกครั้ง';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'คุณยังไม่ได้ลงชื่อเข้าใช้ $provider ทุกอย่างที่คุณทำที่นี่จะทำในนามของคุณ จึงควรลงชื่อเข้าใช้ก่อน';
  }

  @override
  String signInUnavailable(String provider) {
    return 'เซิร์ฟเวอร์นี้ยังไม่ได้ตั้งค่าการลงชื่อเข้าใช้ $provider';
  }

  @override
  String get githubInstallations => 'การติดตั้งแอป GitHub';

  @override
  String get githubInstallationsDescription =>
      'ตำแหน่งที่ติดตั้งแอป GitHub ในบรรดาบัญชีที่เป็นเจ้าของรีโพซิทอรีของเวิร์กสเปซนี้';

  @override
  String get githubInstallationsEmpty =>
      'ยังไม่ได้ติดตั้งแอป GitHub บนบัญชีใดที่เป็นเจ้าของรีโพซิทอรีของเวิร์กสเปซนี้';

  @override
  String get githubInstallApp => 'ติดตั้งแอป GitHub';

  @override
  String get githubInstallationSuspended => 'ถูกระงับ';

  @override
  String get linearAutomationTitle => 'ระบบอัตโนมัติของ Linear';

  @override
  String get linearAutomationHint =>
      'ให้เอเจนต์และไปป์ไลน์ของเวิร์กสเปซนี้ทำงานใน Linear ในฐานะแอปแทนที่จะเป็นบุคคล ผู้ดูแลเวิร์กสเปซเป็นผู้เชื่อมต่อ';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'เชื่อมต่อกับ $account แล้ว';
  }

  @override
  String get connectModeHosted => 'ใช้แอปของ Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'การลงชื่อเข้าใช้จะผ่าน Control Center Connect โดย Connect จะปิดผนึกการลงชื่อเข้าใช้แต่ละครั้งให้มีเพียงเซิร์ฟเวอร์นี้เท่านั้นที่เปิดได้ ออกโทเค็น GitHub ที่จำกัดไว้เพียงหนึ่งที่เก็บ ไม่เก็บคีย์ของที่เก็บใดๆ และไม่เคยได้รับซอร์สโค้ดของคุณ';

  @override
  String get connectModeOwn => 'ใช้แอปของฉันเอง';

  @override
  String get connectModeOwnHint =>
      'ลงทะเบียนแอป GitHub, Google และ Linear ด้วยตัวเองใน การตั้งค่า → เซิร์ฟเวอร์ → ลงชื่อเข้าใช้ครั้งเดียว และเชื่อมต่อแอป Slack ของแต่ละเวิร์กสเปซที่ เวิร์กสเปซ → การผสานรวม ซึ่งเวิร์กสเปซยังเลือกแอปของตัวเองหรือ Connect ได้ด้วย “สร้างแอป GitHub ของฉัน” จะตั้งค่า GitHub ให้ในขั้นตอนเดียว';

  @override
  String get connectModeCustom => 'ใช้เซิร์ฟเวอร์ Connect ที่กำหนดเอง';

  @override
  String get connectModeCustomHint =>
      'องค์กรของคุณใช้เซิร์ฟเวอร์ Connect ของตัวเอง การลงชื่อเข้าใช้จะไปที่นั่นแทนเซิร์ฟเวอร์ของ Control Center';

  @override
  String get connectModeUnset => 'ยังไม่ได้ตั้งค่า';

  @override
  String get connectCustomUrlLabel => 'URL ของเซิร์ฟเวอร์ Connect';

  @override
  String get connectCustomUrlInvalid =>
      'ป้อนที่อยู่ HTTPS เช่น https://connect.example.com';

  @override
  String get connectCustomUrlLoopbackHint =>
      'HTTP ธรรมดาเข้าถึงได้เฉพาะ Connect บนเครื่องนี้ ใช้ HTTPS สำหรับทุกอย่างบนเครือข่าย';

  @override
  String get connectErrorHostedUnprovisioned =>
      'แอปที่โฮสต์โดย Control Center ยังไม่พร้อมใช้งานในบิลด์นี้ ใช้แอปของคุณเองหรือเซิร์ฟเวอร์ Connect ที่กำหนดเอง';

  @override
  String get connectErrorSignature =>
      'การกำหนดค่าของ Connect ไม่ผ่านการตรวจสอบลายเซ็น การลงชื่อเข้าใช้ผ่าน Connect จะหยุดชั่วคราวจนกว่าจะตรวจสอบได้อีกครั้ง';

  @override
  String get connectErrorRollback =>
      'Connect ส่งการกำหนดค่าที่เก่ากว่าที่เซิร์ฟเวอร์นี้เคยเห็น จึงถูกปฏิเสธ การลงชื่อเข้าใช้ผ่าน Connect หยุดชั่วคราว';

  @override
  String get connectErrorUnreachable =>
      'ขณะนี้เซิร์ฟเวอร์นี้ติดต่อ Connect ไม่ได้ การลงชื่อเข้าใช้ที่ใช้ Connect จะล้มเหลวจนกว่าจะกลับมา';

  @override
  String get connectErrorInstallBlocked =>
      'Connect บล็อกรหัสการติดตั้งของเซิร์ฟเวอร์นี้ ติดต่อผู้ดูแลเซิร์ฟเวอร์ Connect ของคุณ';

  @override
  String get connectErrorPinsChanged => 'แอปของ Connect เปลี่ยนไป';

  @override
  String get connectErrorProtocol =>
      'Connect ตอบกลับในรูปแบบที่เซิร์ฟเวอร์นี้ไม่เข้าใจ อัปเดตเซิร์ฟเวอร์หรือตรวจสอบ URL ของ Connect';

  @override
  String get connectErrorUnknown =>
      'Connect รายงานปัญหาโดยไม่อธิบาย เรียกใช้การทดสอบเพื่อลองอีกครั้ง';

  @override
  String get connectPinsConfirmHint =>
      'เซิร์ฟเวอร์ Connect ของคุณระบุแอป GitHub, Google, Linear หรือ Slack ที่ต่างจากแอปที่เซิร์ฟเวอร์นี้ปักหมุดไว้ตอนใช้งานครั้งแรก ให้เชื่อถือเฉพาะเมื่อผู้ดูแลแจ้งคุณไว้ล่วงหน้าแล้ว';

  @override
  String get connectConfirmPins => 'เชื่อถือแอปใหม่';

  @override
  String get connectStale =>
      'การกำหนดค่าที่ใช้อยู่เก่ากว่าที่คาด เรียกใช้การทดสอบเพื่อรีเฟรช';

  @override
  String get connectLaneSourceOwn => 'แอปของตัวเอง';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'ปิด';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'เซิร์ฟเวอร์นี้ใช้แอปของใครสำหรับ GitHub, Google Calendar, Linear, Slack และการค้นหา GIF';

  @override
  String get connectFactMode => 'แอปลงชื่อเข้าใช้';

  @override
  String get connectHealthDown => 'ไม่ทำงาน';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL ในสภาพแวดล้อมของเซิร์ฟเวอร์นี้เป็นตัวกำหนดค่านี้ เปลี่ยนที่นั่นแล้วรีสตาร์ตเซิร์ฟเวอร์';

  @override
  String get connectLanesTitle => 'การลงชื่อเข้าใช้แต่ละแบบทำงานที่ใด';

  @override
  String get connectLanesDescription =>
      'แอปของตัวเองจะมีลำดับความสำคัญเหนือ Connect สำหรับผู้ให้บริการนั้นเสมอ';

  @override
  String get connectServerGroup => 'เซิร์ฟเวอร์นี้';

  @override
  String get connectInstallId => 'รหัสการติดตั้ง';

  @override
  String get connectInstallIdHint =>
      'ระบุตัวตนเซิร์ฟเวอร์นี้ต่อ Connect ให้รหัสนี้แก่เจ้าขององค์กรหรือผู้ดูแล Connect ที่ขอ';

  @override
  String get connectInstallIdEmpty =>
      'จะกำหนดให้เมื่อเซิร์ฟเวอร์นี้ใช้ Connect เป็นครั้งแรก';

  @override
  String get connectTestOk => 'Connect ทำงานปกติ';

  @override
  String get connectRotateKey => 'หมุนเวียนคีย์';

  @override
  String get connectRotateKeyTitle =>
      'หมุนเวียนคีย์ Connect ของเซิร์ฟเวอร์นี้ใช่ไหม';

  @override
  String get connectRotateKeyBody =>
      'เซิร์ฟเวอร์นี้จะได้รับคีย์และรหัสการติดตั้งใหม่ และรหัสเดิมจะถูกยกเลิกที่ Connect: การลงชื่อเข้าใช้ที่ผูกไว้กับรหัสนั้น และคีย์เดิมจะหยุดทำงานที่นั่น ทำให้ทุกคนที่ลงชื่อเข้าใช้ผ่าน Connect ต้องลงชื่อเข้าใช้ใหม่ โทเค็นที่ออกไปแล้วยังใช้ได้จนกว่าจะหมดอายุ การลงชื่อเข้าใช้ผ่านแอปของคุณเองไม่ได้รับผลกระทบ หาก Connect ติดต่อไม่ได้ จะไม่มีอะไรเปลี่ยนแปลงและคุณลองอีกครั้งได้';

  @override
  String get connectRotateKeyDone =>
      'หมุนเวียนคีย์แล้ว ทุกคนที่ลงชื่อเข้าใช้ผ่าน Connect ต้องลงชื่อเข้าใช้ใหม่';

  @override
  String get connectCliLabel => 'จากเทอร์มินัล';

  @override
  String get onboardingStepSignIn => 'ลงชื่อเข้าใช้';

  @override
  String get onboardingStepTickets => 'ตั๋วงาน';

  @override
  String get onboardingTicketsTitle => 'ตั๋วงานของคุณเก็บไว้ที่ไหน';

  @override
  String get onboardingTicketsSubtitle =>
      'เก็บตั๋วงานไว้ใน Control Center หรือทำงานกับตั๋วงานที่ทีมมีอยู่แล้วใน Linear เมื่อใช้ Linear ให้ลงชื่อเข้าใช้ เพื่อให้สิ่งที่ทำที่นั่นดำเนินการในชื่อของคุณ คุณเปลี่ยนแปลงได้ภายหลังในการตั้งค่า → เวิร์กสเปซ → การผสานรวม';

  @override
  String get onboardingConnectTitle => 'เลือกวิธีที่ผู้คนลงชื่อเข้าใช้';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center ทำงานร่วมกับ GitHub, Google Calendar, Linear, Slack และการค้นหา GIF ผ่านแอปที่ลงทะเบียนกับผู้ให้บริการแต่ละราย เลือกว่าเซิร์ฟเวอร์นี้จะใช้แอปของใคร คุณเปลี่ยนได้ภายหลังใน การตั้งค่า → เซิร์ฟเวอร์ → ลงชื่อเข้าใช้ครั้งเดียว';

  @override
  String get onboardingConnectOwnNext =>
      'สร้างแอป GitHub สำหรับเซิร์ฟเวอร์นี้ตอนนี้ หรือเพิ่มแอปของคุณภายหลังใน การตั้งค่า → เซิร์ฟเวอร์ → ลงชื่อเข้าใช้ครั้งเดียว';

  @override
  String get providerServiceApiKey => 'คีย์ API ของบริการ';

  @override
  String get providerAppPartial => 'ตั้งค่ายังไม่เสร็จ';

  @override
  String providerAppMissingFields(String fields) {
    return 'ยังขาด: $fields จนกว่าจะกรอกครบทุกช่อง การลงชื่อเข้าใช้สำหรับผู้ให้บริการนี้จะถูกปฏิเสธแทนที่จะส่งผ่าน Connect';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'รหัสไคลเอ็นต์ใช้ให้สมาชิกลงชื่อเข้าใช้ คีย์ API ของบริการช่วยให้เซิร์ฟเวอร์นี้อ่านและเขียนใน Linear ได้เอง';

  @override
  String get providerCallbackUrls => 'URL เรียกกลับ';

  @override
  String get providerCallbackUrlHint =>
      'ลงทะเบียนกับผู้ให้บริการให้ตรงตามที่แสดงทุกประการ';

  @override
  String get providerAppCreateGitHubTitle => 'สร้างแอป GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub จะลงทะเบียนแอปพร้อมสิทธิ์และการเรียกกลับที่ถูกต้อง แล้วส่งข้อมูลรับรองให้เซิร์ฟเวอร์นี้ ไม่ต้องคัดลอกอะไรเอง';

  @override
  String get providerAppCreateGitHub => 'สร้างแอป GitHub ของฉัน';

  @override
  String get providerAppCreateGitHubOrg => 'องค์กร (ไม่บังคับ)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'เว้นว่างไว้เพื่อสร้างแอปภายใต้บัญชี GitHub ของคุณเอง การสร้างภายใต้องค์กรต้องเป็นเจ้าของขององค์กรนั้น';

  @override
  String get providerAppSignInReady => 'ผู้คนลงชื่อเข้าใช้ได้';

  @override
  String get chatLinkWaiting => 'กำลังรอข้อความส่วนตัวของคุณ…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'นี่คือบัญชี $provider ของคุณใช่ไหม';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'บัญชีนี้ส่งรหัสของคุณถึงบอท ยืนยันเฉพาะเมื่อเป็นบัญชีของคุณ เมื่อลิงก์แล้ว สิ่งที่บัญชีนี้ส่งใน $provider จะทำงานในนามคุณในเวิร์กสเปซนี้';
  }

  @override
  String get chatLinkDecline => 'ปฏิเสธ';

  @override
  String chatLinkDeclined(String provider) {
    return 'ไม่มีการลิงก์ใดๆ ขอรหัสใหม่หากคุณยังต้องการลิงก์บัญชี $provider ของคุณ';
  }

  @override
  String get chatLinkNewCode => 'ขอรหัสใหม่';

  @override
  String signInAddControlCenter(String provider) {
    return 'เพิ่ม Control Center ไปยัง $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'เพิ่ม Control Center ไปยัง $workspace แล้ว';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'ติดตั้งแอป Control Center ที่ใช้ร่วมกันในเวิร์กสเปซ $provider ของคุณ ไม่ต้องสร้างแอปและไม่ต้องวางโทเค็น';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'เพิ่มไปยัง $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'ทำงานบนแอป Control Center ที่ใช้ร่วมกัน จึงไม่มีโทเค็นหรือการตั้งค่าบอทให้จัดการที่นี่';

  @override
  String get chatTicketDraftsTitle => 'ร่างตั๋วงานจากแชต';

  @override
  String get chatTicketDraftsDescription =>
      'ร่างจะกลายเป็นตั๋วงานใน backlog ก็ต่อเมื่อคุณสร้างที่นี่ ร่างที่ถูกทิ้งไว้จะถูกลบหลังหนึ่งวัน';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'จาก $provider';
  }

  @override
  String get chatTicketDraftCreate => 'สร้างตั๋วงาน';

  @override
  String chatTicketDraftCreated(String key) {
    return 'สร้าง $key แล้ว';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'ยังขาด: $fields จนกว่าจะกรอกครบทุกช่อง ผู้ให้บริการนี้จะปิดอยู่ในเวิร์กสเปซนี้ และจะไม่ย้อนกลับไปใช้แอปของเซิร์ฟเวอร์';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'การเปลี่ยนแอปจะทำให้ทุกคนในเวิร์กสเปซนี้ออกจากระบบ และทุกคนต้องลงชื่อเข้าใช้อีกครั้งด้วยแอปใหม่';

  @override
  String get workspaceProviderAppKlipyKey => 'คีย์แอป';

  @override
  String get workspaceProviderAppKlipyHint =>
      'การค้นหา GIF ในเวิร์กสเปซนี้จะใช้คีย์นี้';

  @override
  String get settingsWorkspaceIntegrations => 'การผสานรวม';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'การโฮสต์โค้ด ตั๋ว ปฏิทิน แชต และการค้นหา GIF ในเวิร์กสเปซนี้ และแอปที่ใช้ลงชื่อเข้าใช้';

  @override
  String get workspaceConnectDescription =>
      'เวิร์กสเปซนี้ใช้แอปใดสำหรับ GitHub, Google Calendar, Linear, Slack และการค้นหา GIF เว้นแต่ผู้ดูแลจะเลือกเป็นอย่างอื่น ระบบจะทำตามเซิร์ฟเวอร์นี้';

  @override
  String get workspaceConnectModeInherit => 'เหมือนเซิร์ฟเวอร์นี้';

  @override
  String get workspaceConnectInheritHosted =>
      'เซิร์ฟเวอร์นี้ใช้แอปของ Control Center';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'เซิร์ฟเวอร์นี้ใช้เซิร์ฟเวอร์ Connect ที่ $url';
  }

  @override
  String get workspaceConnectInheritOwn => 'เซิร์ฟเวอร์นี้ใช้แอปของตัวเอง';

  @override
  String get workspaceConnectInheritUnset =>
      'เจ้าของเซิร์ฟเวอร์ยังไม่ได้เลือก จึงใช้แอปของเซิร์ฟเวอร์เอง';

  @override
  String get workspaceConnectOwnHint =>
      'ใช้เฉพาะแอปของเวิร์กสเปซนี้เท่านั้น เพิ่มแต่ละแอปด้านล่างข้างผู้ให้บริการ ผู้ให้บริการที่ไม่มีแอปจะปิดใช้งานในที่นี้ และจะไม่ใช้แอปของเซิร์ฟเวอร์นี้หรือ Connect แทน';

  @override
  String get workspaceConnectCustomUrlHint =>
      'ใช้ HTTPS เท่านั้น ที่อยู่ในเครือข่ายส่วนตัวหรือเครือข่ายภายในจะถูกปฏิเสธ';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL ในสภาพแวดล้อมของเซิร์ฟเวอร์นี้กำหนดว่าการลงชื่อเข้าใช้จะถูกส่งไปที่ใด เวิร์กสเปซนี้จึงเลือก Connect ของตัวเองไม่ได้ สามารถทำตามเซิร์ฟเวอร์นี้หรือใช้แอปของตัวเองได้';

  @override
  String get workspaceConnectSwitchTitle =>
      'เปลี่ยนแอปสำหรับลงชื่อเข้าใช้ของเวิร์กสเปซนี้ใช่ไหม';

  @override
  String get workspaceConnectSwitchBody =>
      'ทุกคนในเวิร์กสเปซต้องลงชื่อเข้าใช้ GitHub, Linear และ Google Calendar อีกครั้งผ่านแอปใหม่ การลงชื่อเข้าใช้ที่ทำผ่านแอปปัจจุบันจะใช้งานไม่ได้ที่นี่อีกต่อไป';

  @override
  String get workspaceConnectSwitchAction => 'เปลี่ยนแอป';

  @override
  String get workspaceConnectLanesDescription =>
      'เป็นไปตามตัวเลือกด้านบน ผู้ให้บริการจะไม่กลับไปใช้แอปอื่นเด็ดขาด';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'แอปของเวิร์กสเปซ';

  @override
  String get workspaceConnectLaneServerOwn => 'แอปของเซิร์ฟเวอร์';

  @override
  String get workspaceGitHubAppTitle => 'GitHub App';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'แอปของเวิร์กสเปซนี้ทำงานแทนที่เก็บของเวิร์กสเปซและลงชื่อเข้าใช้สมาชิก จะไม่ย้อนกลับไปใช้แอปของเซิร์ฟเวอร์นี้หรือ Connect';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'เวิร์กสเปซนี้ใช้ GitHub App ที่แอปสำหรับลงชื่อเข้าใช้ของเวิร์กสเปซจัดเตรียมให้ ติดตั้งลงในบัญชีที่เป็นเจ้าของที่เก็บของคุณ';

  @override
  String get workspaceGitHubAppActingTitle => 'ทำงานในนามของเวิร์กสเปซนี้';

  @override
  String get workspaceGitHubAppActingDescription =>
      'บอตของแอปแสดงความคิดเห็น รีวิว และทำโพลในพูลรีเควสต์ของที่เก็บในเวิร์กสเปซนี้';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'แอป $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'การลงชื่อเข้าใช้และคำขอ $provider ในเวิร์กสเปซนี้ใช้เฉพาะแอปนี้เท่านั้น';
  }

  @override
  String get workspaceGifsTitle => 'GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'การค้นหา GIF ใช้คีย์ Klipy ของเวิร์กสเปซนี้';

  @override
  String get workspaceGifsSourceServerOwn =>
      'การค้นหา GIF ใช้คีย์ Klipy ของเซิร์ฟเวอร์นี้';

  @override
  String get workspaceGifsSourceConnect =>
      'การค้นหา GIF ทำงานผ่าน Control Center Connect';

  @override
  String get workspaceGifsSourceOff => 'การค้นหา GIF ปิดอยู่ในเวิร์กสเปซนี้';

  @override
  String openOnForge(String forge) {
    return 'เปิดใน $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'แสดง $count ไฟล์แรก $forge ไม่แสดงรายการไฟล์ที่เหลือ';
  }

  @override
  String get connectForgeToLoadPrs => 'เชื่อมต่อโฮสต์โค้ดเพื่อโหลดพูลรีเควสต์';

  @override
  String get connectForgeHint =>
      'เชื่อมต่อ GitHub, GitLab หรือ Bitbucket ที่ การตั้งค่า → คุณ → โปรไฟล์';

  @override
  String get addForgeRepoPrompt =>
      'เพิ่มที่เก็บอย่างน้อยหนึ่งรายการบน GitHub, GitLab หรือ Bitbucket เพื่อดูพูลรีเควสต์';

  @override
  String get composePrNoForgeRepo => 'ไม่ได้เลือกที่เก็บที่โฮสต์ไว้';

  @override
  String get composePrNoForgeRepoHint =>
      'เลือกเวิร์กสเปซที่มีที่เก็บบน GitHub, GitLab หรือ Bitbucket เพื่อเปิดพูลรีเควสต์';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'เชื่อมต่อ $forge เพื่อเปิดพูลรีเควสต์ในที่เก็บนี้';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'การลงชื่อเข้าใช้ $provider ของคุณในชื่อ $account หมดอายุแล้ว ลงชื่อเข้าใช้อีกครั้ง';
  }

  @override
  String get connectionPaused =>
      'หยุดชั่วคราว: บริการลงชื่อเข้าใช้ของเวิร์กสเปซนี้เปลี่ยนไป';

  @override
  String connectionUnreachable(String provider) {
    return 'ติดต่อ $provider ไม่ได้ในขณะนี้ กำลังลองใหม่';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'การลงชื่อเข้าใช้ของคุณยังคงอยู่และจะใช้งานได้อีกครั้งเมื่อบริการกลับมา ผู้ดูแลเวิร์กสเปซตรวจสอบการตั้งค่าการลงชื่อเข้าใช้ได้ในการผสานรวม';

  @override
  String get signInErrorAttemptUnknown =>
      'เซิร์ฟเวอร์รีสตาร์ตแล้ว เริ่มลงชื่อเข้าใช้ใหม่อีกครั้ง';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'ยังไม่ได้ตั้งค่าการลงชื่อเข้าใช้ด้วย $provider สำหรับเวิร์กสเปซนี้';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'การลงชื่อเข้าใช้ด้วย $provider ตั้งค่าไม่ถูกต้อง: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'เวิร์กสเปซนี้ใช้แอปของตัวเอง แต่ไม่มีแอป $provider';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'บิลด์นี้ยืนยัน Control Center Connect ไม่ได้ จึงปิดการลงชื่อเข้าใช้ด้วย $provider';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'บริการลงชื่อเข้าใช้ของเวิร์กสเปซนี้เปลี่ยนตัวตนแล้ว ผู้ดูแลต้องยืนยัน';

  @override
  String get signInUnavailableConnectUnreachable =>
      'ติดต่อบริการลงชื่อเข้าใช้ของเวิร์กสเปซนี้ไม่ได้ในขณะนี้';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'ไม่มีที่อยู่บริการลงชื่อเข้าใช้ของเวิร์กสเปซนี้หรือที่อยู่ไม่ถูกต้อง';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'ผู้ดูแลเซิร์ฟเวอร์กำหนดบริการลงชื่อเข้าใช้ไว้แล้ว ตัวเลือกของเวิร์กสเปซนี้จึงไม่มีผล';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'บริการลงชื่อเข้าใช้ของเวิร์กสเปซนี้ไม่รองรับ $provider';
  }

  @override
  String get signInOpenIntegrations => 'เปิดการผสานรวม';

  @override
  String get signInOpenServerSettings => 'เปิดการตั้งค่าการลงชื่อเข้าใช้';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'การทำงานนี้ทำในนามของคุณบน $provider และคุณยังไม่ได้เพิ่มโทเค็น เพิ่มโทเค็นแล้วลองอีกครั้ง';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'ยกเลิกการเชื่อมต่อ $provider หรือไม่';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'คุณจะต้องเชื่อมต่อ $provider อีกครั้งเพื่อทำงานกับรีโพสิทอรีของมัน';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'การดำเนินการนี้ยกเลิกการเชื่อมต่อ $provider เฉพาะในเวิร์กสเปซนี้ เวิร์กสเปซอื่นยังคงใช้การเชื่อมต่อของตัวเอง';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'การดำเนินการนี้ยกเลิกการเชื่อมต่อ $provider ในทุกเวิร์กสเปซที่ใช้การเชื่อมต่อนี้ร่วมกัน';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return 'ยกเลิกการเชื่อมต่อ $provider จากเวิร์กสเปซนี้แล้ว';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return 'ยกเลิกการเชื่อมต่อ $provider จากทุกเวิร์กสเปซแล้ว';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'ติดตั้ง GitHub App บน $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'ระบบอัตโนมัติเข้าถึง $repos ไม่ได้จนกว่าจะติดตั้ง App ที่นั่น';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'เพิ่ม $repos ในรีโพสิทอรีของ GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'ติดตั้ง App ในบัญชีนี้แล้ว แต่ยังมองไม่เห็นรีโพสิทอรีเหล่านี้';

  @override
  String get repoAccessChooseRepos => 'เลือกรีโพสิทอรี';

  @override
  String get repoAccessSuspendedTitle => 'การติดตั้ง GitHub App ถูกระงับ';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'ระบบอัตโนมัติสำหรับ $repos หยุดชั่วคราวจนกว่าเจ้าของบัญชีจะกลับมาใช้การติดตั้งบน GitHub';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'ระบบอัตโนมัติหยุดชั่วคราว';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'ผู้รับผิดชอบระบบอัตโนมัติของเวิร์กสเปซนี้มองไม่เห็น $repos อีกต่อไป จึงไม่มีอะไรทำงานที่นั่นในนามของเขา';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'ผู้รับผิดชอบระบบอัตโนมัติของเวิร์กสเปซนี้ยังไม่ได้ลงชื่อเข้าใช้ forge ระบบอัตโนมัติสำหรับ $repos จึงรอจนกว่าเขาจะลงชื่อเข้าใช้';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'ตรวจสอบสิทธิ์เข้าถึง $repos ไม่ได้ กำลังลองใหม่';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'ขอให้ $admins แก้ไขปัญหานี้';
  }

  @override
  String get repoAccessAskAnAdmin => 'ขอให้ผู้ดูแลเวิร์กสเปซแก้ไขปัญหานี้';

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
  String get repoLinkAccessWarningsTitle =>
      'ลิงก์แล้ว แต่ระบบอัตโนมัติยังเข้าถึงได้ไม่ทั้งหมด';

  @override
  String get githubInstallOnAnotherOrganization => 'ติดตั้งในองค์กรอื่น';

  @override
  String get forgeTokenEmailLabel => 'อีเมลบัญชี Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'ป้อนที่อยู่อีเมลของบัญชี Atlassian ของคุณ';

  @override
  String get forgeTokenApiTokenLabel => 'โทเค็น API';

  @override
  String get forgeTokenBitbucketHint =>
      'โทเค็น API ของ Bitbucket ใช้งานร่วมกับอีเมลของบัญชี Atlassian ที่สร้างโทเค็นนั้น';

  @override
  String get automationTokensTitle => 'โทเค็นระบบอัตโนมัติ';

  @override
  String get automationTokensRepoHint =>
      'งานเบื้องหลังบน GitLab และ Bitbucket เช่น การอัปเดต pull request ความคิดเห็นจากการรีวิวด้วย AI และ merge request ที่ไม่มีใครขอ จะใช้โทเค็นเข้าถึงของบอต ไม่ใช่ของบุคคลใด โทเค็นของรีโพสิทอรีเองมีลำดับเหนือกว่าของเวิร์กสเปซ';

  @override
  String get automationTokensWorkspaceHint =>
      'ใช้กับทุกรีโพสิทอรี GitLab หรือ Bitbucket ในเวิร์กสเปซนี้ที่ไม่มีโทเค็นระบบอัตโนมัติของตัวเอง งานเบื้องหลังในนั้นจะแสดงเป็นบอตของโทเค็นนี้';

  @override
  String get automationTokenNone =>
      'ไม่มีโทเค็น ระบบอัตโนมัติหยุดชั่วคราวที่นี่';

  @override
  String get automationTokenFromWorkspace => 'ใช้โทเค็นของเวิร์กสเปซ';

  @override
  String automationTokenActsAs(String name) {
    return 'ทำงานในนาม $name';
  }

  @override
  String get automationTokenStored => 'เพิ่มโทเค็นเข้าถึงแล้ว';

  @override
  String get automationTokenRejected => 'แพลตฟอร์มปฏิเสธโทเค็นนี้ โปรดแทนที่';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'โทเค็นระบบอัตโนมัติของ $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'วางโทเค็นเข้าถึงระดับโปรเจกต์หรือกลุ่ม ต้องมี read_api และ read_repository และเพิ่ม api กับ write_repository สำหรับความคิดเห็น merge request และการ push GitLab จะแสดงงานของโทเค็นเป็นบอตของโทเค็น';

  @override
  String get automationTokenBitbucketHint =>
      'วางโทเค็นเข้าถึงระดับรีโพสิทอรี โปรเจกต์ หรือเวิร์กสเปซที่อ่านรีโพสิทอรีได้ และเขียน pull request ได้สำหรับความคิดเห็นและ pull request โทเค็น API ของคุณเองให้ใส่ที่ คุณ → โปรไฟล์ ไม่ใช่ที่นี่';

  @override
  String automationTokenUnreadable(String repos) {
    return 'บันทึกโทเค็นแล้ว แต่อ่าน $repos ไม่ได้ ระบบอัตโนมัติในนั้นยังคงหยุดชั่วคราว';
  }

  @override
  String get automationTokenRemoveTitle => 'ลบโทเค็นระบบอัตโนมัติไหม';

  @override
  String get automationTokenRemoveBody =>
      'ระบบอัตโนมัติที่ใช้โทเค็นนี้จะหยุดชั่วคราวจนกว่าจะเพิ่มโทเค็นอื่น';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'ทุกรีโพสิทอรี $forge ที่ไม่มีโทเค็นของตัวเอง';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'ไม่มีโทเค็นระบบอัตโนมัติใดอ่าน $repos ได้ งานเบื้องหลังในนั้นจึงหยุดชั่วคราว';
  }

  @override
  String get settingsCommitsDescription =>
      'คอมมิตจากงานที่คุณเริ่มจะมีชื่อของคุณ เลือกว่าใครอีกที่ได้รับเครดิต และให้ forge แสดงคอมมิตของคุณว่าได้รับการยืนยันหรือไม่';

  @override
  String get settingsCommitAuthorshipSection => 'ผู้เขียน';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'งานที่คุณเริ่มเอง';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'คุณคือผู้เขียนและผู้คอมมิต ภายใต้อีเมลที่ forge ยืนยันสำหรับการลงชื่อเข้าใช้ของคุณ ครอบคลุมการแชทกับเอเจนต์ ไปป์ไลน์ที่คุณเริ่ม และคอมมิตที่คุณทำในตัวแก้ไข';

  @override
  String get settingsCommitAuthorshipBotLabel => 'การรันอัตโนมัติ';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'การรันที่เริ่มโดยตารางเวลาหรือเว็บฮุกจะคอมมิตในชื่อบอท และจะไม่ถูกลงนามเลย';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'จนกว่าคุณจะลงชื่อเข้าใช้ forge ในเวิร์กสเปซ การรันของคุณที่นั่นจะคอมมิตในชื่อบอท';

  @override
  String get settingsCoauthorCreditTitle =>
      'ให้เครดิต Control Center เป็นผู้ร่วมเขียน';

  @override
  String get settingsCoauthorCreditDescription =>
      'คอมมิตของคุณจะระบุ Control Center (@usectrl) เป็นผู้ร่วมเขียน และการรันอัตโนมัติที่คุณตั้งค่าไว้จะระบุชื่อคุณ เมื่อปิดไว้ จะไม่เพิ่มบรรทัดใดทั้งสิ้น';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'เวิร์กสเปซนี้ใช้ค่าแทนการเลือกส่วนตัวของคุณ ค่าที่คุณเลือกยังถูกบันทึกไว้ แต่ไม่มีผลที่นี่';

  @override
  String get settingsCoauthorCreditLoading =>
      'กำลังโหลดการตั้งค่าการระบุที่มา…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'เครดิตผู้ร่วมเขียน';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'คอมมิตจะมีบรรทัดผู้ร่วมเขียนหรือไม่: Control Center ในคอมมิตของสมาชิก และสมาชิกที่ตั้งค่าการรันอัตโนมัติจะมีชื่ออยู่ในคอมมิตนั้น ตัวเลือกที่นี่จะแทนที่การตั้งค่าของสมาชิกแต่ละคน';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'ใช้ค่าที่สมาชิกแต่ละคนเลือก';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'เพิ่มเครดิตผู้ร่วมเขียนเสมอ';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'ไม่เพิ่มเครดิตผู้ร่วมเขียนเลย';

  @override
  String get settingsCommitSigningSection => 'คอมมิตที่ได้รับการยืนยัน';

  @override
  String get settingsCommitSigningStatusOn => 'กำลังลงนาม';

  @override
  String get settingsCommitSigningStatusOff => 'ไม่ได้ลงนาม';

  @override
  String get settingsCommitSigningIntro =>
      'เซิร์ฟเวอร์นี้สามารถลงนามคอมมิตของคุณด้วยคีย์ของคุณเอง เพื่อให้ GitHub และ GitLab แสดงว่าได้รับการยืนยัน ยังไม่มีการลงนามจนกว่าคุณจะสร้างคีย์';

  @override
  String get settingsCommitSigningCreate => 'สร้างคีย์สำหรับลงนาม';

  @override
  String get settingsCommitSigningCreated =>
      'สร้างคีย์สำหรับลงนามแล้ว เพิ่มคีย์นี้ในบัญชี forge ของคุณ';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'คีย์สาธารณะ';

  @override
  String get settingsCommitSigningKeyCopied => 'คัดลอกคีย์สาธารณะแล้ว';

  @override
  String get settingsCommitSigningFingerprintLabel => 'ลายนิ้วมือ';

  @override
  String get settingsCommitSigningCreatedLabel => 'สร้างเมื่อ';

  @override
  String get settingsCommitSigningAddTitle => 'เพิ่มในบัญชี forge ของคุณ';

  @override
  String get settingsCommitSigningAddDescription =>
      'คอมมิตจะแสดงว่าได้รับการยืนยันก็ต่อเมื่อคุณยังลงชื่อเข้าใช้ forge นั้นในเวิร์กสเปซด้วย เพื่อให้ forge รับรองอีเมลของคุณ';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. ตั้ง Key type เป็น Signing Key';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. ตั้ง Usage type เป็น Signing';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'คอมมิตบน Bitbucket จะไม่ถูกลงนาม อย่าเพิ่มคีย์นี้ในบัญชี Bitbucket ของคุณ: คีย์ SSH ที่นั่นยังใช้เป็นการลงชื่อเข้าใช้ได้ด้วย';

  @override
  String get settingsCommitSigningUnsupported => 'ไม่รองรับ';

  @override
  String get settingsCommitSigningTrustTitle => 'สิ่งที่คุณกำลังไว้วางใจ';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'คีย์ส่วนตัวจะไม่ออกจากเซิร์ฟเวอร์นี้';

  @override
  String get settingsCommitSigningTrustControl =>
      'ใครก็ตามที่ควบคุมเซิร์ฟเวอร์นี้สามารถลงนามคอมมิตในชื่อคุณได้ ตราบใดที่คีย์ยังอยู่ในบัญชี forge ของคุณ';

  @override
  String get settingsCommitSigningTrustVerified =>
      'บน GitHub คอมมิตที่แสดงว่าได้รับการยืนยันแล้วจะยังคงได้รับการยืนยันอยู่หลังจากคุณลบคีย์';

  @override
  String get settingsCommitSigningDelete => 'ลบคีย์';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'ลบคีย์สำหรับลงนามของคุณหรือไม่';

  @override
  String get settingsCommitSigningDeleteBody =>
      'ตั้งแต่นี้ไป คอมมิตของคุณจะไม่ถูกลงนาม คีย์จะยังอยู่ในบัญชี forge ของคุณจนกว่าคุณจะลบที่นั่น';

  @override
  String get settingsCommitSigningDeleted => 'ลบคีย์สำหรับลงนามแล้ว';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'โหลดคีย์สำหรับลงนามของคุณไม่ได้: $error';
  }

  @override
  String get accountProfileTitle => 'โปรไฟล์';

  @override
  String get accountProfileDescription =>
      'ตัวตนของคุณในทุกเวิร์กสเปซ และบัญชีที่คุณเชื่อมต่อเองสำหรับโฮสต์โค้ด ตั๋วงาน ปฏิทิน และแชท';

  @override
  String get accountSectionTitle => 'บัญชี';

  @override
  String get accountSectionDescription =>
      'ชื่อผู้ใช้และชื่อของคุณจะตามคุณไปทุกเวิร์กสเปซ เวิร์กสเปซอาจแสดงชื่อหรืออีเมลที่ต่างออกไป ตั้งค่าได้ที่ เวิร์กสเปซ → โปรไฟล์และตัวตน';

  @override
  String accountLoadFailed(String error) {
    return 'โหลดโปรไฟล์ของคุณไม่ได้: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'ชื่อที่ผู้อื่นเห็นในข้อความและการรีวิวของคุณ';

  @override
  String get accountDisplayNameRequired => 'กรอกชื่อที่แสดง';

  @override
  String get accountFieldCannotBeCleared => 'แก้ไขได้ แต่ลบออกไม่ได้';

  @override
  String get accountAvatarLabel => 'รูป';

  @override
  String get accountAvatarHint =>
      'ลิงก์ไปยังรูปสี่เหลี่ยมจัตุรัส ขึ้นต้นด้วย https://';

  @override
  String get accountAvatarInvalid => 'ใช้ลิงก์ที่ขึ้นต้นด้วย https://';

  @override
  String get usernameLabel => 'ชื่อผู้ใช้';

  @override
  String get usernameRule =>
      '2 ถึง 32 ตัวอักษรภาษาอังกฤษตัวเล็ก ตัวเลข จุด ขีดกลาง หรือขีดล่าง ผู้คนจะกล่าวถึงคุณด้วยชื่อนี้';

  @override
  String get usernameAvailable => 'ใช้ได้';

  @override
  String usernameAvailableAs(String username) {
    return 'ใช้ได้ จะถูกบันทึกเป็น $username';
  }

  @override
  String get usernameInvalid =>
      'ใช้ 2 ถึง 32 ตัวอักษรภาษาอังกฤษตัวเล็ก ตัวเลข “.”, “_” หรือ “-” ขึ้นต้นและลงท้ายด้วยตัวอักษรหรือตัวเลข';

  @override
  String get usernameReserved => 'ชื่อผู้ใช้นี้ถูกสงวนไว้';

  @override
  String get usernameTaken => 'ชื่อผู้ใช้นี้ถูกใช้แล้ว';

  @override
  String get usernameCheckFailed =>
      'ตอนนี้ตรวจสอบชื่อนี้ไม่ได้ คุณยังบันทึกได้ เซิร์ฟเวอร์จะเป็นผู้ตัดสิน';

  @override
  String get linkedAccountsTitle => 'บัญชีที่เชื่อมต่อ';

  @override
  String get linkedAccountsIdentityProvider => 'ผู้ให้บริการตัวตน';

  @override
  String get linkedAccountStatusNeedsSignIn => 'ต้องลงชื่อเข้าใช้ใหม่';

  @override
  String get linkedAccountStatusPaused => 'หยุดชั่วคราว';

  @override
  String get linkedAccountStatusUnreachable => 'เข้าถึงไม่ได้';

  @override
  String get ssoIdentityDescription =>
      'ผู้ให้บริการระบุตัวตนที่บัญชีของคุณใช้ลงชื่อเข้าใช้ ผู้ที่ดูแลเซิร์ฟเวอร์นี้เป็นผู้จัดการ';

  @override
  String get settingsAccountsDescription =>
      'บัญชีที่คุณเชื่อมต่อเพื่อตัวคุณเอง Control Center ทำงานในนามของคุณผ่านบัญชีเหล่านี้ และการเปลี่ยนแปลงจะมีผลกับคุณเท่านั้น';

  @override
  String get accountReachServer => 'ใช้ในทุกเวิร์กสเปซบนเซิร์ฟเวอร์นี้';

  @override
  String accountReachWorkspace(String workspace) {
    return 'ใช้เฉพาะใน $workspace';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub ใช้เฉพาะใน $workspace ซึ่งมีแอปลงชื่อเข้าใช้ของตัวเอง ส่วน GitLab และ Bitbucket ใช้ได้ในทุกเวิร์กสเปซบนเซิร์ฟเวอร์นี้';
  }

  @override
  String get yourAccountLabel => 'บัญชีของคุณ';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'บัญชีของคุณ: $status. เปิด คุณ → โปรไฟล์';
  }

  @override
  String get yourForgeAccountNone => 'ยังไม่ได้เชื่อมต่อบัญชีโฮสต์โค้ด';

  @override
  String yourAccountNotConnected(String provider) {
    return 'ยังไม่ได้เชื่อมต่อบัญชี $provider';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'ยังไม่ได้ลิงก์บัญชี $provider';
  }

  @override
  String get demoUnavailableAccount =>
      'คุณเป็นแขกชั่วคราวในเดโม จึงไม่มีบัญชีให้เปลี่ยน: ไม่มีชื่อผู้ใช้ โปรไฟล์ หรือบัญชีที่เชื่อมต่อ';

  @override
  String get onboardingStepYou => 'คุณ';

  @override
  String get onboardingYouTitle => 'เลือกชื่อผู้ใช้ของคุณ';

  @override
  String get onboardingYouSubtitle =>
      'ชื่อผู้ใช้คือวิธีที่ผู้อื่นกล่าวถึงคุณ และเป็นป้ายกำกับของงานคุณ คุณเปลี่ยนชื่อนี้และชื่อที่แสดงได้ภายหลังที่ การตั้งค่า → คุณ → โปรไฟล์';

  @override
  String get onboardingWorkspaceSubtitle =>
      'ตั้งชื่อเวิร์กสเปซแรกของคุณ อาจเป็นโปรเจกต์ ทีม หรือโครงการ ตอนนี้เพิ่มโลโก้ได้ และเชื่อมรีโพซิทอรีภายหลังในการตั้งค่า → เวิร์กสเปซ → รีโพสิทอรี';

  @override
  String get onboardingSandboxSubtitle =>
      'เอเจนต์รันอยู่ภายในแซนด์บ็อกซ์ จึงเข้าถึงส่วนอื่นของเครื่องคุณไม่ได้ ข้ามขั้นนี้ได้และเปิดภายหลังในการตั้งค่า → เซิร์ฟเวอร์ → แซนด์บ็อกซ์';

  @override
  String get onboardingVoiceSubtitle =>
      'เลือกโมเดลเสียงแล้วติดตั้งเพื่อพิมพ์ข้อความลงช่องพิมพ์ข้อความด้วยเสียง Parakeet TDT v3 ซึ่งเป็นโมเดลที่แนะนำ เร็วและรองรับหลายภาษา และรันบนเซิร์ฟเวอร์ของคุณ ข้ามขั้นนี้ได้และเปิดภายหลังในการตั้งค่า → เซิร์ฟเวอร์ → โมเดลเสียงและการประชุม';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'บัญชี $provider นี้เชื่อมต่ออยู่กับผู้ใช้อีกคนบนเซิร์ฟเวอร์นี้แล้ว ลงชื่อเข้าใช้ด้วยบัญชี $provider อื่น';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'โทเค็นหมดอายุ $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'โทเค็นหมดอายุเมื่อ $date วางโทเค็นใหม่เพื่อใช้งานต่อ';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'ติดต่อ $forge เพื่อตรวจสอบโทเค็นนี้ไม่ได้ ลองอีกครั้งในอีกสักครู่';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge ไม่ยอมรับโทเค็นนี้ ตรวจสอบว่าคุณคัดลอกครบทั้งหมดและยังไม่ถูกเพิกถอน';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'นี่ไม่ใช่โทเค็นส่วนตัว วางโทเค็นการเข้าถึงส่วนตัวจากบัญชี $forge ของคุณเอง ไม่ใช่โทเค็นของโปรเจกต์ กลุ่ม เวิร์กสเปซ หรือบอท';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'โทเค็นนี้ไม่มีสิทธิ์ $scope ซึ่งจำเป็นสำหรับการรีวิวและแสดงความคิดเห็น สร้างโทเค็นที่มีสิทธิ์นั้น';
  }

  @override
  String get personTokenExpired =>
      'โทเค็นนี้หมดอายุแล้ว สร้างโทเค็นใหม่และวางที่นี่';

  @override
  String get settingsCommitSigningTrustAgents =>
      'เอเจนต์ที่คุณเริ่มสามารถสร้างคอมมิตที่ลงนามในชื่อคุณได้ ในรีโพสิทอรีใดก็ตามที่พวกมันทำงาน การลบคีย์ที่นี่จะหยุดสิ่งนี้ทันที: การรันที่กำลังดำเนินอยู่จะไม่ลงนามอะไรเพิ่มอีก';

  @override
  String connectRotateKeyFailed(String error) {
    return 'ยังไม่ได้เปลี่ยนคีย์ และไม่มีอะไรเปลี่ยนแปลง: $error ลองอีกครั้ง';
  }

  @override
  String get noWorkspaceInviteTitle => 'คุณยังไม่อยู่ในเวิร์กสเปซใด';

  @override
  String get noWorkspaceInviteBody =>
      'ผู้ดูแลเวิร์กสเปซต้องเชิญคุณ หรือเจ้าของเซิร์ฟเวอร์สามารถสร้างเวิร์กสเปซให้คุณได้ จะเปิดที่นี่ทันทีที่คุณถูกเพิ่ม';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'ลงชื่อเข้าใช้ในชื่อ $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'ตรวจสอบอีกครั้ง';

  @override
  String get noWorkspaceSignOut => 'ออกจากระบบ';

  @override
  String get workspaceCreateOwnerOnly =>
      'มีเพียงเจ้าของเซิร์ฟเวอร์เท่านั้นที่สร้างเวิร์กสเปซได้ ขอให้เขาสร้างให้ หรือขอให้ผู้ดูแลเวิร์กสเปซเชิญคุณ';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo ไม่อยู่ในเวิร์กสเปซใดๆ ของคุณ และคุณไม่ได้อยู่ในเวิร์กสเปซที่จะเพิ่มให้ได้ ขอให้ผู้ดูแลเวิร์กสเปซเชิญคุณ';
  }

  @override
  String get serverOwnerOnly =>
      'เฉพาะเจ้าของเซิร์ฟเวอร์เท่านั้นที่ทำสิ่งนี้ได้';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'ตัวแก้ไขเต็มรูปแบบทำงานบนเครื่องของเซิร์ฟเวอร์เอง จึงมีเพียงเจ้าของเซิร์ฟเวอร์เท่านั้นที่เปิดได้ คุณยังเปิดและแก้ไขไฟล์จาก Explorer ได้';

  @override
  String get terminalSandboxedBadge => 'แซนด์บ็อกซ์';

  @override
  String get terminalSandboxedHint =>
      'ทำงานในแซนด์บ็อกซ์ภายในโฟลเดอร์ของเวิร์กสเปซนี้ จึงมีเครื่องมือและพาธบางอย่างของโฮสต์ที่ใช้ไม่ได้ที่นี่';

  @override
  String get terminalHostShellOwnerOnly =>
      'เชลล์ของโฮสต์ทำงานบนเซิร์ฟเวอร์โดยไม่มีแซนด์บ็อกซ์ จึงมีเพียงเจ้าของเซิร์ฟเวอร์เท่านั้นที่เปิดได้ เทอร์มินัลทั่วไปทำงานในแซนด์บ็อกซ์';

  @override
  String get terminalOutsideWorkspace =>
      'เทอร์มินัลเปิดได้เฉพาะภายในโฟลเดอร์ของเวิร์กสเปซนี้เท่านั้น';

  @override
  String get environmentHostOwnerOnly =>
      'มีเพียงเจ้าของเซิร์ฟเวอร์เท่านั้นที่บันทึกหรืออนุมัติสภาพแวดล้อมที่ทำงานบนโฮสต์ของเซิร์ฟเวอร์ได้ ผู้ดูแลเวิร์กสเปซใช้สภาพแวดล้อมที่ทำงานในริกได้';

  @override
  String get settingsCommitsNoHooks =>
      'คอมมิตที่คุณทำในตัวแก้ไขของแอปไม่รัน Git hook ใดๆ จากรีโพสิทอรี เหมือนกับ git commit --no-verify: เซิร์ฟเวอร์รัน Git บนโฮสต์ของตัวเอง ในทรีที่เอเจนต์และ pull request เปลี่ยนแปลงได้';

  @override
  String get mcpTokenDescription =>
      'ไคลเอนต์ MCP ส่งโทเค็นนี้ในทุกคำขอ ในรูปแบบส่วนหัว Authorization: Bearer เซิร์ฟเวอร์สร้างโทเค็นนี้ตอนเริ่มต้นครั้งแรก คุณหมุนเวียนมันได้ แต่ลบไม่ได้';

  @override
  String get mcpShowToken => 'แสดงโทเค็น';

  @override
  String get mcpHideToken => 'ซ่อนโทเค็น';

  @override
  String get mcpRotateToken => 'หมุนเวียนโทเค็น';

  @override
  String get mcpRotateTokenTitle => 'หมุนเวียนโทเค็น MCP หรือไม่';

  @override
  String get mcpRotateTokenBody =>
      'เซิร์ฟเวอร์เปลี่ยนไปใช้โทเค็นใหม่ทันที ไคลเอนต์ MCP ทุกตัวที่ยังใช้โทเค็นเดิมจะถูกปฏิเสธจนกว่าคุณจะให้โทเค็นใหม่';

  @override
  String get mcpTokenRotated =>
      'หมุนเวียนโทเค็นแล้ว ให้โทเค็นใหม่กับไคลเอนต์ MCP ของคุณ';

  @override
  String get mcpOwnerOnlyTitle => 'เอ็นด์พอยต์ MCP สำหรับเจ้าของเซิร์ฟเวอร์';

  @override
  String get mcpOwnerOnlyBody =>
      'โทเค็นของมันเปิดทุกเครื่องมือบนเซิร์ฟเวอร์นี้ ดังนั้นมีเพียงเจ้าของเซิร์ฟเวอร์เท่านั้นที่ดู หมุนเวียน หรือเริ่มและหยุดเอ็นด์พอยต์ได้';

  @override
  String get activityRotatedMcpToken => 'หมุนเวียนโทเค็น MCP แล้ว';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect ยกเลิกคีย์เก่าไม่ได้';

  @override
  String get connectRotateKeyForceBody =>
      'ไม่มีอะไรเปลี่ยนแปลง หากคุณหมุนเวียนต่อไป เซิร์ฟเวอร์นี้จะได้คีย์ใหม่ แต่ตัวตนเดิมยังใช้ได้ที่ Connect นั้นจนกว่าการลงชื่อเข้าใช้จะหมดอายุ';

  @override
  String get connectRotateKeyAnyway => 'หมุนเวียนต่อไป';

  @override
  String get settingsAuditLog => 'บันทึกการตรวจสอบ';

  @override
  String get settingsAuditLogDescription =>
      'ใครเปลี่ยนอะไร เกิดที่ไหน และจบลงอย่างไร ครอบคลุมเซิร์ฟเวอร์และเวิร์กสเปซทุกแห่งที่คุณดูแล การทำงานของเซิร์ฟเวอร์บันทึกเฉพาะชื่อของอาร์กิวเมนต์ ไม่บันทึกค่า';

  @override
  String get auditLogNoAccessTitle => 'สำหรับผู้ดูแลเท่านั้น';

  @override
  String get auditLogNoAccess =>
      'บันทึกการตรวจสอบครอบคลุมเซิร์ฟเวอร์และเวิร์กสเปซที่คุณดูแล คุณไม่ได้ดูแลเวิร์กสเปซใด จึงไม่มีอะไรให้แสดง';

  @override
  String get auditLogSourceServer => 'เซิร์ฟเวอร์';

  @override
  String get auditLogSourceWorkspace => 'เวิร์กสเปซ';

  @override
  String get auditLogAddFilter => 'ตัวกรอง';

  @override
  String get auditLogFilterOptionsHint => 'กรอง…';

  @override
  String get auditLogFilterActor => 'ผู้ดำเนินการ';

  @override
  String get auditLogFilterSource => 'เวิร์กสเปซ';

  @override
  String get auditLogFilterOutcome => 'ผลลัพธ์';

  @override
  String get auditLogFilterTime => 'เวลา';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'สำเร็จ';

  @override
  String get auditLogOutcomeDenied => 'ถูกปฏิเสธ';

  @override
  String get auditLogOutcomeFailed => 'ล้มเหลว';

  @override
  String get auditLogTimeAtOrAfter => 'ตั้งแต่';

  @override
  String get auditLogTimeAfter => 'หลัง';

  @override
  String get auditLogTimeBefore => 'ก่อน';

  @override
  String get auditLogTimeAtOrBefore => 'ก่อนหรือเท่ากับ';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'เวลา $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 ชั่วโมงที่แล้ว';

  @override
  String get auditLogTimePresetDay => '24 ชั่วโมงที่แล้ว';

  @override
  String get auditLogTimePresetWeek => '7 วันที่แล้ว';

  @override
  String get auditLogTimePresetMonth => '30 วันที่แล้ว';

  @override
  String get auditLogTimeExact => 'เวลาที่ระบุ';

  @override
  String get auditLogTimeInvalid =>
      'ใช้รูปแบบ YYYY-MM-DD และใส่ HH:MM ได้ตามต้องการ';

  @override
  String get auditLogTimeAdd => 'เพิ่ม';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo ตอนนี้ชี้ไปยังรีโพสิทอรีอื่น';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'พาธนี้ตอนนี้ชี้ไปยังรีโพสิทอรีอื่นบน $forge เชื่อมโยงใหม่เพื่อใช้งานต่อ';
  }

  @override
  String get repoRelink => 'เชื่อมโยงใหม่';

  @override
  String repoRelinked(String repo) {
    return 'เชื่อมโยง $repo ใหม่แล้ว';
  }

  @override
  String get repoCodeRepoReplaced =>
      'พาธนี้ตอนนี้ชี้ไปยังรีโพสิทอรีอื่น ผู้ดูแลเวิร์กสเปซต้องเชื่อมโยงใหม่ก่อนจึงจะใช้ได้';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'บัญชี $forge ของคุณอ่านรีโพสิทอรีนี้ไม่ได้';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'ยืนยันสิทธิ์เข้าถึง $forge ของคุณไม่ได้ ลองอีกครั้ง';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'บัญชี forge ของคุณอ่านรีโพสิทอรีนี้ไม่ได้';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'ยืนยันสิทธิ์เข้าถึง forge ของคุณไม่ได้ ลองอีกครั้ง';

  @override
  String get repoPathHostPath =>
      'เฉพาะเจ้าของเซิร์ฟเวอร์เท่านั้นที่เชื่อมโยงโฟลเดอร์นอกพื้นที่จัดเก็บของเวิร์กสเปซนี้ได้';

  @override
  String get repoPathMissing => 'ไม่มีอะไรอยู่ที่พาธนั้นบนเซิร์ฟเวอร์';

  @override
  String get repoPathDataDir =>
      'รีโพสิทอรีไม่สามารถชี้เข้าไปในโฟลเดอร์ข้อมูลของเซิร์ฟเวอร์ได้';

  @override
  String get repoPathWorkspaceRoot =>
      'รีโพสิทอรีไม่สามารถเป็นโฟลเดอร์ของเวิร์กสเปซเองได้';

  @override
  String get repoPathOriginMismatch =>
      'origin ของโฟลเดอร์นั้นเป็นรีโพสิทอรีอื่น';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'บันทึกแล้ว พวกเขาต้องลงชื่อเข้าใช้ $forge ก่อนจึงจะเปิดรีโพสิทอรีนี้ได้';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'บันทึกแล้ว บัญชี $forge ของพวกเขายังอ่านรีโพสิทอรีนี้ไม่ได้ จึงยังคงซ่อนจากพวกเขาอยู่';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'บันทึกแล้ว ตอนนี้ยืนยันสิทธิ์เข้าถึง $forge ของพวกเขาไม่ได้';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo ยังไม่ได้เชื่อมโยงในเวิร์กสเปซใดๆ ของคุณ ขอให้เจ้าของเซิร์ฟเวอร์เพิ่มให้';
  }

  @override
  String get reposEmptyAskOwner =>
      'เจ้าของเซิร์ฟเวอร์เป็นผู้เพิ่มรีโพสิทอรีจากโฟลเดอร์ของเซิร์ฟเวอร์';

  @override
  String get accountEmailUnconfirmedHint =>
      'มีเพียงคุณที่กรอกที่อยู่นี้ การลงชื่อเข้าใช้ครั้งเดียว (SSO) จะไม่จับคู่กับที่อยู่นี้จนกว่าเจ้าของเซิร์ฟเวอร์จะยืนยัน';

  @override
  String get settingsServerPeople => 'ผู้คน';

  @override
  String get settingsServerPeopleDescription =>
      'ทุกคนที่มีบัญชีบนเซิร์ฟเวอร์นี้ และอีเมลของพวกเขาได้รับการยืนยันหรือไม่';

  @override
  String get serverPeopleLabel => 'บัญชี';

  @override
  String get serverPeopleOwnerOnly =>
      'มีเพียงเจ้าของเซิร์ฟเวอร์เท่านั้นที่เห็นบัญชีทั้งหมดและยืนยันที่อยู่อีเมลได้';

  @override
  String get serverPeopleEmailNotConfirmed => 'ยังไม่ได้ยืนยันอีเมล';

  @override
  String get serverPeopleConfirmEmail => 'ยืนยันอีเมล';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'ยืนยันว่า $email เป็นของ $name ใช่หรือไม่ การลงชื่อเข้าใช้ครั้งเดียว (SSO) จะจับคู่ที่อยู่นี้กับบัญชีของพวกเขา';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'ยืนยัน $email แล้ว';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'เอเจนต์ต้องมีแซนด์บ็อกซ์บนเซิร์ฟเวอร์นี้';

  @override
  String get runSandboxUnavailable =>
      'เซิร์ฟเวอร์นี้ไม่มีแซนด์บ็อกซ์ ดังนั้นมีเพียงเจ้าของเท่านั้นที่รันเอเจนต์ที่นี่ได้ เจ้าของสามารถติดตั้งแซนด์บ็อกซ์หรือปิดการใช้แซนด์บ็อกซ์สำหรับทุกคนได้';

  @override
  String get repoPathIssueHostPath =>
      'โฟลเดอร์นี้อยู่นอกพื้นที่จัดเก็บของเวิร์กสเปซ ยืนยันว่าเซิร์ฟเวอร์นี้อนุญาตให้ใช้โฟลเดอร์นี้';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'โฟลเดอร์นี้อยู่นอกพื้นที่จัดเก็บของเวิร์กสเปซ เฉพาะเจ้าของเซิร์ฟเวอร์เท่านั้นที่ยืนยันได้';

  @override
  String get repoPathIssueMissing =>
      'ตอนนี้ไม่มีอะไรอยู่ที่พาธนี้บนเซิร์ฟเวอร์แล้ว ลบรีโพสิทอรีนี้และเพิ่มใหม่อีกครั้งจากโฟลเดอร์ปัจจุบัน';

  @override
  String get repoPathIssueUnusable =>
      'โฟลเดอร์นี้ใช้เป็นรีโพสิทอรีไม่ได้ ลบออกและเพิ่มรีโพสิทอรีจากโฟลเดอร์อื่น';

  @override
  String get repoPathConfirm => 'ยืนยัน';

  @override
  String get repoPathConfirmAll => 'ยืนยันทั้งหมด';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count โฟลเดอร์อยู่นอกพื้นที่จัดเก็บของเวิร์กสเปซ',
      one: 'มี 1 โฟลเดอร์อยู่นอกพื้นที่จัดเก็บของเวิร์กสเปซ',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'ยืนยันว่าเซิร์ฟเวอร์นี้อนุญาตให้ใช้โฟลเดอร์เหล่านี้ แต่ละรีโพสิทอรีจะถูกตรวจสอบอีกครั้งด้วยสิทธิ์ของคุณ';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'ลงชื่อเข้าใช้ $provider เพื่อดูโค้ดของรีโพสิทอรีนี้';
  }

  @override
  String get repoCodeSignIn => 'ลงชื่อเข้าใช้';

  @override
  String get ideContentSearchFailed => 'ค้นหาในไฟล์ไม่ได้';

  @override
  String get ideWorktreeFileUnavailable =>
      'ไฟล์นี้ไม่พร้อมใช้งานในเวิร์กทรีนี้';

  @override
  String get ideChangesLoadFailed => 'โหลดการเปลี่ยนแปลงไม่ได้';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'พาธนี้ตอนนี้ชี้ไปยังรีโพสิทอรีอื่นบน $forge ผู้ดูแลเวิร์กสเปซต้องเชื่อมโยงใหม่ก่อนจึงจะใช้ได้';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'เฉพาะเจ้าของเซิร์ฟเวอร์เท่านั้นที่กู้คืนการสำรองข้อมูลได้ คุณยังดาวน์โหลดได้';

  @override
  String get terminalReadOnlyBadge => 'อ่านอย่างเดียว';

  @override
  String get terminalReadOnlyHint =>
      'คุณดูเทอร์มินัลนี้ได้ การพิมพ์ การปรับขนาด หรือการหยุดต้องมีสิทธิ์เขียนในทุกรีโพสิทอรีในการสนทนานี้';

  @override
  String get environmentOperateNeedsWrite =>
      'คุณดูสภาพแวดล้อมนี้ได้ การเริ่ม หยุด หรือรีสตาร์ตต้องมีสิทธิ์เขียนในทุกรีโพสิทอรีในการสนทนานี้';

  @override
  String get environmentHostApprovalOwner =>
      'ทำงานบนเซิร์ฟเวอร์นี้ อนุมัติเพื่อให้เริ่มทำงานได้';

  @override
  String get environmentHostApprovalMember =>
      'ทำงานบนเซิร์ฟเวอร์นี้ เจ้าของเซิร์ฟเวอร์ต้องอนุมัติก่อนจึงจะเริ่มทำงานได้';

  @override
  String get environmentHostApprove => 'อนุมัติ';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'อนุมัติในฐานะผู้ดูแลเวิร์กสเปซ: มีเพียงสำเนาของผู้ดูแลที่แสดงค่าลับ และการอนุมัติจะบันทึกค่าเหล่านั้นกลับไป';

  @override
  String get environmentHostUnapproved =>
      'เจ้าของเซิร์ฟเวอร์ยังไม่ได้อนุมัติสภาพแวดล้อมนี้ จึงรันบนเซิร์ฟเวอร์นี้ไม่ได้';

  @override
  String get environmentHostUnapprovedOwner =>
      'คุณยังไม่ได้อนุมัติสภาพแวดล้อมนี้ มันทำงานบนเซิร์ฟเวอร์นี้ จึงจะเริ่มเมื่อคุณอนุมัตินิยามของมัน';

  @override
  String get environmentHostApprovalReview => 'ตรวจสอบและอนุมัติ';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'ลงชื่อเข้าใช้ $provider เพื่อเปิดสเปซนี้';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'บัญชี $forge ของคุณอ่านรีโพสิทอรีที่สเปซนี้ใช้อยู่ไม่ได้';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'บัญชี forge ของคุณอ่านรีโพสิทอรีที่สเปซนี้ใช้อยู่ไม่ได้';

  @override
  String get spaceAccessNoGrant =>
      'คุณไม่มีสิทธิ์อ่านรีโพสิทอรีที่สเปซนี้ใช้อยู่ ผู้ดูแลเวิร์กสเปซสามารถให้สิทธิ์ได้';

  @override
  String get spaceAccessFailed => 'เปิดสเปซนี้ไม่ได้';

  @override
  String get contextExplorerRefused =>
      'การแยกส่วนบริบทไม่พร้อมใช้งานในเซสชันนี้';

  @override
  String get repoLinkForgeRemoteRequired =>
      'รีโพสิทอรีที่เชื่อมโยงต้องมีทั้งชื่อเจ้าของและชื่อรีโพสิทอรี';

  @override
  String get repoCodeNoReadGrant =>
      'คุณไม่มีสิทธิ์อ่านรีโพสิทอรีนี้ ผู้ดูแลเวิร์กสเปซสามารถให้สิทธิ์ได้';

  @override
  String get repoCodeNoWriteGrant =>
      'คุณอ่านรีโพสิทอรีนี้ได้ แต่เปลี่ยนแปลงไม่ได้ ผู้ดูแลเวิร์กสเปซสามารถให้สิทธิ์เขียนได้';

  @override
  String get repoCodeNoReviewGrant =>
      'คุณอ่านรีโพสิทอรีนี้ได้ แต่รีวิวไม่ได้ ผู้ดูแลเวิร์กสเปซสามารถให้สิทธิ์รีวิวได้';

  @override
  String get rigWatchOnlyBadge => 'ดูอย่างเดียว';

  @override
  String get rigWatchOnlyHint =>
      'คุณดูเครื่องนี้ได้ การควบคุม ส่งต่อพอร์ต วาง หรือวางไฟล์ลงในเครื่องต้องมีสิทธิ์เขียนในรีโพสิทอรีทั้งหมดในสเปซนี้';

  @override
  String get rigStartNeedsWrite =>
      'การเริ่มเครื่องที่นี่ต้องมีสิทธิ์เขียนในรีโพสิทอรีทั้งหมดในสเปซนี้ ผู้ดูแลเวิร์กสเปซสามารถให้สิทธิ์ได้';

  @override
  String get rigViewRefused =>
      'คุณดูเครื่องนี้ไม่ได้ เครื่องนี้เป็นของสเปซที่คุณไม่มีสิทธิ์อ่าน';

  @override
  String get rigPortsWatchOnly =>
      'การเปลี่ยนพอร์ตเหล่านี้ต้องมีสิทธิ์เขียนในรีโพสิทอรีทั้งหมดในสเปซนี้';

  @override
  String get rigHolderOnly =>
      'เฉพาะคนที่เปิดเครื่องนี้ให้เท่านั้นที่ควบคุมได้ เครื่องใช้การลงชื่อเข้าใช้ของบุคคลนั้นเอง';

  @override
  String get rigHolderOnlyHint =>
      'คุณดูเครื่องนี้ได้ เครื่องใช้การลงชื่อเข้าใช้ของบุคคลที่เปิดเครื่องให้ ดังนั้นมีเพียงบุคคลนั้นเท่านั้นที่ควบคุม ส่งต่อพอร์ต วาง หรือวางไฟล์ลงในเครื่องได้';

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
  String get refusalImportMissingSource =>
      'ไม่มีไฟล์ที่พาธนั้นบนเซิร์ฟเวอร์ ไม่มีการแทนที่อะไร';

  @override
  String get refusalImportDamaged =>
      'ไฟล์นี้เสียหาย จึงกู้คืนไม่ได้ ไม่มีการแทนที่อะไร';

  @override
  String get refusalImportChecksumMismatch =>
      'ไฟล์นี้ไม่ตรงกับ checksum ที่บันทึกไว้ในการสำรองข้อมูล อาจถูกเปลี่ยนแปลงหรือเสียหาย ไม่มีการแทนที่อะไร';

  @override
  String get refusalImportNewerSchema =>
      'ไฟล์นี้ถูกเขียนโดยเซิร์ฟเวอร์เวอร์ชันที่ใหม่กว่า อัปเดตเซิร์ฟเวอร์เพื่อกู้คืน ไม่มีการแทนที่อะไร';

  @override
  String get refusalImportForeignFile =>
      'ไฟล์นี้ไม่ใช่ฐานข้อมูลของเวิร์กสเปซ ไม่มีการแทนที่อะไร';

  @override
  String get refusalImportSchemaMismatch =>
      'ไม่สามารถแปลงไฟล์นี้ให้เป็นรูปแบบของเซิร์ฟเวอร์นี้ได้ ไม่มีการแทนที่อะไร';

  @override
  String get refusalImportRouteConflict =>
      'ไฟล์นี้มีลิงก์ที่เป็นของเวิร์กสเปซอื่นบนเซิร์ฟเวอร์นี้ การกู้คืนจะทำให้ลิงก์เหล่านั้นถูกแย่งไป ไม่มีการแทนที่อะไร';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'เวิร์กสเปซนี้เป็นแบบอ่านอย่างเดียว';

  @override
  String get workspaceReadOnlyBannerBody =>
      'ข้อมูลไม่ผ่านการตรวจสอบความสมบูรณ์ จึงบันทึกการเปลี่ยนแปลงไม่ได้ ยังดูทุกอย่างได้ตามปกติ เจ้าของเซิร์ฟเวอร์กู้คืนจากการสำรองข้อมูลได้';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'ข้อมูลไม่ผ่านการตรวจสอบความสมบูรณ์ จึงบันทึกการเปลี่ยนแปลงไม่ได้ ยังดูทุกอย่างได้ตามปกติ กู้คืนจากการสำรองข้อมูลเพื่อให้แก้ไขได้อีกครั้ง';

  @override
  String get workspaceReadOnlyBannerAction => 'เปิดการสำรองข้อมูล';

  @override
  String get serverNoticesLabel => 'ต้องให้ความสนใจ';

  @override
  String get serverNoticeReadOnlyStatus => 'อ่านอย่างเดียว';

  @override
  String serverNoticeSince(String time) {
    return 'ตั้งแต่ $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'ฐานข้อมูลไม่ผ่านการตรวจสอบความสมบูรณ์ จึงให้อ่านได้อย่างเดียวและปฏิเสธการเปลี่ยนแปลงทั้งหมด กู้คืนจากการสำรองข้อมูลในรายการด้านล่าง สำเนาที่ดีล่าสุดจะยังคงอยู่จนกว่าจะกู้คืน';

  @override
  String get serverNoticeDetails => 'รายละเอียด';

  @override
  String get backupSnapshotUnverified => 'ยังไม่ได้ตรวจสอบ';

  @override
  String get backupSnapshotUnverifiedNote =>
      'สแนปช็อตนี้ตรวจสอบไม่ได้ เพราะไม่เสร็จสมบูรณ์ หรือถูกสร้างก่อนที่สแนปช็อตจะบันทึก checksum จึงกู้คืนทั้งการติดตั้งไม่ได้ อย่างไรก็ตาม ไฟล์เวิร์กสเปซที่อยู่ในนั้นกู้คืนทีละไฟล์ได้';

  @override
  String get backupSnapshotLastGoodCopy => 'สำเนาที่ดีล่าสุด';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'เก็บไว้เพราะเป็นสำเนาที่ดีล่าสุดของเวิร์กสเปซที่เสียหาย การล้างข้อมูลจะไม่แตะต้องจนกว่าเวิร์กสเปซนั้นจะถูกกู้คืน';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'นี่คือสำเนาที่ดีล่าสุดของเวิร์กสเปซที่เสียหาย หากลบ จะไม่เหลืออะไรให้กู้คืนเวิร์กสเปซนั้นได้';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'มีสิทธิ์ $count รายการถูกกันไว้เพื่อให้ตรวจสอบ ดูได้ที่ด้านบนของหน้านี้',
      one: 'มีสิทธิ์ 1 รายการถูกกันไว้เพื่อให้ตรวจสอบ ดูได้ที่ด้านบนของหน้านี้',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'กันไว้จากสำเนาที่กู้คืน';

  @override
  String get importHoldsExplainer =>
      'สำเนาที่กู้คืนไม่สามารถให้สิทธิ์ใดๆ บนเซิร์ฟเวอร์นี้ได้ด้วยตัวเอง สิทธิ์เหล่านี้อยู่ในไฟล์นั้น อนุมัติรายการเพื่อให้สิทธิ์อีกครั้ง หรือปฏิเสธเพื่อทิ้งสิทธิ์นั้น';

  @override
  String importHoldPolicyAllow(String action) {
    return 'เอเจนต์ทำสิ่งนี้ได้โดยไม่ต้องขออนุมัติ: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'เอเจนต์ทำสิ่งนี้ได้เมื่อมีคนอนุมัติ: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'รันคำสั่งที่ขึ้นต้นด้วย $command';
  }

  @override
  String get importHoldScopeWorkspace => 'ทุกที่ในเวิร์กสเปซนี้';

  @override
  String importHoldScopeSpace(String space) {
    return 'ในสเปซ $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'สำหรับเอเจนต์ $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'แซนด์บ็อกซ์รัน $path ได้';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person แก้ไข $repo ได้';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person รีวิว pull request ใน $repo ได้';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person ได้สิทธิ์เข้าถึงระดับ $level ใน $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person ได้บทบาท $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'คำเชิญที่ยังไม่ได้ใช้ เพื่อเข้าร่วมด้วยบทบาท $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'คำเชิญที่ยังไม่ได้ใช้ เพื่อเข้าร่วมด้วยบทบาท $role และให้สิทธิ์รีวิวหรือเขียนใน $count รีโพสิทอรี',
      one:
          'คำเชิญที่ยังไม่ได้ใช้ เพื่อเข้าร่วมด้วยบทบาท $role และให้สิทธิ์รีวิวหรือเขียนใน 1 รีโพสิทอรี',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown => 'สิทธิ์ที่เวอร์ชันแอปนี้อธิบายไม่ได้';

  @override
  String importHoldRestoredAt(String time) {
    return 'กู้คืนเมื่อ $time';
  }

  @override
  String get importHoldAccept => 'อนุมัติ';

  @override
  String get importHoldDismiss => 'ปฏิเสธ';

  @override
  String get importHoldAcceptTitle => 'ให้สิทธิ์นี้หรือไม่?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nเมื่ออนุมัติ สิทธิ์นี้จะถูกให้บนเซิร์ฟเวอร์ทันที';
  }

  @override
  String get importHoldAccepted => 'ให้สิทธิ์แล้ว';

  @override
  String get importHoldNotApplied =>
      'ยังไม่ได้ให้สิทธิ์ เพราะผู้รับหรือสิ่งที่เกี่ยวข้องไม่อยู่ในเวิร์กสเปซนี้แล้ว';

  @override
  String get mcpWorkspaceServers => 'เซิร์ฟเวอร์ MCP ของเวิร์กสเปซ';

  @override
  String get mcpWorkspaceServersDescription =>
      'การรันเอเจนต์ทุกครั้งในเวิร์กสเปซนี้จะได้ใช้เครื่องมือจากเซิร์ฟเวอร์เหล่านี้ ทั้งใน Claude Code และฮาร์เนสในตัว Control Center จะเชื่อมต่อกับแต่ละเซิร์ฟเวอร์และส่งต่อเครื่องมือของเซิร์ฟเวอร์นั้น';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'เฉพาะผู้ดูแลเวิร์กสเปซเท่านั้นที่ดูและเปลี่ยนแปลงเซิร์ฟเวอร์ MCP ของเวิร์กสเปซนี้ได้';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'เซิร์ฟเวอร์ที่เชื่อมต่ออยู่ไม่รองรับเซิร์ฟเวอร์ MCP ของเวิร์กสเปซ';

  @override
  String get mcpWorkspaceServersEmpty =>
      'ยังไม่มีเซิร์ฟเวอร์ MCP ของเวิร์กสเปซ';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'เพิ่มเซิร์ฟเวอร์เพื่อให้การรันเอเจนต์ทุกครั้งในเวิร์กสเปซนี้ได้เครื่องมือของเซิร์ฟเวอร์นั้น';

  @override
  String get mcpAddServer => 'เพิ่มเซิร์ฟเวอร์';

  @override
  String get mcpStatusAwaitingApproval => 'รอการอนุมัติ';

  @override
  String get mcpPublicAddressesOnly => 'เข้าถึงได้เฉพาะที่อยู่สาธารณะ';

  @override
  String get mcpApproveServer => 'อนุมัติ';

  @override
  String get mcpApprovalStdioOwner =>
      'เซิร์ฟเวอร์นี้รันคำสั่งบนโฮสต์ของเซิร์ฟเวอร์ในฐานะผู้ใช้ของเซิร์ฟเวอร์ จะไม่เริ่มทำงานจนกว่าคุณจะอนุมัติ';

  @override
  String get mcpApprovalStdioMember =>
      'เซิร์ฟเวอร์นี้รันคำสั่งบนโฮสต์ของเซิร์ฟเวอร์ จึงจะไม่เริ่มทำงานจนกว่าเจ้าของเซิร์ฟเวอร์จะอนุมัติ';

  @override
  String get mcpApprovalRemoteOwner =>
      'เซิร์ฟเวอร์นี้เข้าถึงได้เฉพาะที่อยู่สาธารณะ อนุมัติเพื่อให้เข้าถึงเครือข่ายส่วนตัวของโฮสต์ได้ด้วย เช่น localhost และเครือข่ายภายในเครื่อง';

  @override
  String get mcpApprovalRemoteMember =>
      'เซิร์ฟเวอร์นี้จะเข้าถึงได้เฉพาะที่อยู่สาธารณะจนกว่าเจ้าของเซิร์ฟเวอร์จะอนุมัติ';

  @override
  String get mcpServersSettingsSubtitle =>
      'เซิร์ฟเวอร์ MCP ในตัว และเซิร์ฟเวอร์ MCP ที่เครื่องมือของมันจะถูกส่งให้การรันเอเจนต์ในเวิร์กสเปซนี้';

  @override
  String get mcpPersonalServers => 'เซิร์ฟเวอร์ MCP ของคุณ';

  @override
  String get mcpPersonalServersDescription =>
      'มีเพียงคุณที่เห็นเซิร์ฟเวอร์เหล่านี้ และมีเพียงการรันเอเจนต์ที่คุณเริ่มในเวิร์กสเปซนี้เท่านั้นที่จะได้รับเครื่องมือของเซิร์ฟเวอร์เหล่านี้';

  @override
  String get mcpPersonalServersUnavailable =>
      'เซิร์ฟเวอร์ MCP ของคุณเองไม่พร้อมใช้งานบนเซิร์ฟเวอร์ที่เชื่อมต่ออยู่';

  @override
  String get mcpPersonalServersEmpty => 'ยังไม่มีเซิร์ฟเวอร์ MCP ของคุณเอง';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'เพิ่มเซิร์ฟเวอร์เพื่อให้การรันเอเจนต์ที่คุณเริ่มในเวิร์กสเปซนี้ได้เครื่องมือของเซิร์ฟเวอร์นั้น';

  @override
  String get mcpServerEditorPersonalOwner =>
      'มีเพียงการรันเอเจนต์ที่คุณเริ่มในเวิร์กสเปซนี้เท่านั้นที่จะใช้เซิร์ฟเวอร์นี้ ในฐานะเจ้าของเซิร์ฟเวอร์ การบันทึกจะอนุมัติเซิร์ฟเวอร์นี้';

  @override
  String get mcpServerEditorPersonalMember =>
      'มีเพียงการรันเอเจนต์ที่คุณเริ่มในเวิร์กสเปซนี้เท่านั้นที่จะใช้เซิร์ฟเวอร์นี้ และเซิร์ฟเวอร์นี้เข้าถึงได้เฉพาะที่อยู่สาธารณะ';

  @override
  String get mcpServerSignInNeeded =>
      'ลงชื่อเข้าใช้เพื่อใช้เครื่องมือของเซิร์ฟเวอร์นี้';

  @override
  String get mcpServerSignIn => 'ลงชื่อเข้าใช้';

  @override
  String mcpServerSignInTitle(String name) {
    return 'ลงชื่อเข้าใช้ $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เหลืออีก $count ครั้ง',
    );
    return 'นั่นไม่ใช่รหัสที่เบราว์เซอร์แสดง $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'ใช้เวลานานเกินไป ถูกปฏิเสธ หรือกรอกรหัสผิดเกินกำหนด เริ่มใหม่เพื่อรับหน้าลงชื่อเข้าใช้ใหม่';

  @override
  String get mcpServerSignInStartAgain => 'เริ่มใหม่';

  @override
  String mcpServerSignedIn(String name) {
    return 'ลงชื่อเข้าใช้ $name แล้ว';
  }

  @override
  String get mcpRemoveServer => 'ลบเซิร์ฟเวอร์';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'ลบ $name หรือไม่';
  }

  @override
  String get mcpRemoveServerBody =>
      'การรันเอเจนต์จะไม่มีเครื่องมือจากเซิร์ฟเวอร์นี้อีก และค่าลับที่บันทึกไว้จะถูกลบ';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'เปิดหรือปิด $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'เพิ่มเซิร์ฟเวอร์ MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'แก้ไข $name';
  }

  @override
  String get mcpServerNameHelper =>
      'ใช้ตัวอักษร ตัวเลข ขีดกลาง และขีดล่างได้ เอเจนต์จะเห็นเครื่องมือของเซิร์ฟเวอร์นี้ภายใต้ชื่อนี้';

  @override
  String get mcpServerNameInvalid =>
      'ใช้ตัวอักษร ตัวเลข ขีดกลาง หรือขีดล่างได้ไม่เกิน 24 ตัว และต้องขึ้นต้นด้วยตัวอักษรหรือตัวเลข';

  @override
  String get mcpServerNameTaken => 'มีเซิร์ฟเวอร์ที่ใช้ชื่อนี้อยู่แล้วในที่นี้';

  @override
  String get mcpServerTransportLabel => 'วิธีการเชื่อมต่อ';

  @override
  String get mcpServerTransportStdio => 'คำสั่ง';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'คำสั่ง';

  @override
  String get mcpServerCommandRequired => 'กรอกคำสั่งที่จะรัน';

  @override
  String get mcpServerArgsLabel => 'อาร์กิวเมนต์';

  @override
  String get mcpServerArgsHelper => 'หนึ่งอาร์กิวเมนต์ต่อหนึ่งบรรทัด';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'กรอก URL แบบ http หรือ https ที่ไม่มีชื่อผู้ใช้ รหัสผ่าน หรือ #fragment';

  @override
  String get mcpServerEnvLabel => 'ตัวแปรสภาพแวดล้อม';

  @override
  String get mcpServerHeadersLabel => 'เฮดเดอร์';

  @override
  String get mcpServerOauthClientTitle => 'OAuth client';

  @override
  String get mcpServerOauthClientDescription =>
      'ใช้เฉพาะกับเซิร์ฟเวอร์ที่ให้ลงชื่อเข้าใช้ได้เฉพาะ client ที่ลงทะเบียนไว้ล่วงหน้า หากเว้นว่างไว้ Control Center จะลงทะเบียนตัวเองให้';

  @override
  String get mcpServerOauthClientSecretStored =>
      'มีการเก็บความลับไว้แล้ว กรอกค่าใหม่เพื่อแทนที่';

  @override
  String get mcpServerOauthClientInvalid =>
      'กรอก client id ที่ไม่มีช่องว่าง และ client secret ต้องมี client id ด้วย';

  @override
  String get mcpServerRegistrationRefused =>
      'เซิร์ฟเวอร์นี้ให้ลงชื่อเข้าใช้ได้เฉพาะ client ที่ลงทะเบียนไว้ล่วงหน้า แก้ไขเซิร์ฟเวอร์และกรอก OAuth client id';

  @override
  String get mcpServerSecretsDescription =>
      'ค่าจะถูกเก็บเป็นความลับและจะไม่แสดงอีก';

  @override
  String get mcpServerHeadersExample =>
      'ตัวอย่างเช่น เฮดเดอร์ Authorization ที่มีโทเคน bearer';

  @override
  String get mcpServerEnvAdd => 'เพิ่มตัวแปร';

  @override
  String get mcpServerHeaderAdd => 'เพิ่มเฮดเดอร์';

  @override
  String get mcpServerSecretValueHint => 'ค่า';

  @override
  String get mcpServerSecretNewValueHint => 'ค่าใหม่';

  @override
  String get mcpServerSecretReplace => 'แทนที่ค่า';

  @override
  String get mcpServerSecretUndo => 'เลิกทำ';

  @override
  String get mcpServerSecretRemovedOnSave => 'จะลบเมื่อบันทึก';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name ไม่ใช่ชื่อตัวแปรที่ถูกต้อง ใช้ได้เฉพาะตัวอักษร ตัวเลข และขีดล่าง และต้องไม่ขึ้นต้นด้วยตัวเลข';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return 'ตั้งค่า $name ไม่ได้ ใช้ชื่อเฮดเดอร์ที่ถูกต้องซึ่งการเชื่อมต่อไม่ได้จัดการเอง';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'การเปลี่ยนวิธีการเชื่อมต่อจะลบค่าที่บันทึกไว้';

  @override
  String get mcpServerEnabledDescription =>
      'เมื่อปิด เซิร์ฟเวอร์จะไม่เริ่มทำงาน และเอเจนต์จะไม่เห็นเครื่องมือของเซิร์ฟเวอร์';

  @override
  String get mcpServerEditorStdioMember =>
      'เซิร์ฟเวอร์นี้รันบนโฮสต์ของเซิร์ฟเวอร์ จึงจะไม่เริ่มทำงานจนกว่าเจ้าของเซิร์ฟเวอร์จะอนุมัติ การเปลี่ยนวิธีเริ่มทำงานจะขอให้อนุมัติอีกครั้ง';

  @override
  String get mcpServerEditorRemoteMember =>
      'เซิร์ฟเวอร์นี้จะเข้าถึงได้เฉพาะที่อยู่สาธารณะจนกว่าเจ้าของเซิร์ฟเวอร์จะอนุมัติ การเปลี่ยนวิธีเชื่อมต่อจะขอให้อนุมัติอีกครั้ง';

  @override
  String get mcpServerEditorStdioOwner =>
      'เซิร์ฟเวอร์นี้รันบนโฮสต์ของเซิร์ฟเวอร์ในฐานะผู้ใช้ของเซิร์ฟเวอร์ การบันทึกจะเป็นการอนุมัติ';

  @override
  String get mcpServerEditorRemoteOwner =>
      'การบันทึกจะอนุมัติให้เซิร์ฟเวอร์เข้าถึงเครือข่ายส่วนตัวของโฮสต์ได้ด้วย';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center บันทึกเซิร์ฟเวอร์นี้ไม่ได้ ลองตรวจสอบการตั้งค่าแล้วลองอีกครั้ง';

  @override
  String get mcpServerNotFound => 'เซิร์ฟเวอร์นี้ไม่มีอยู่แล้ว อาจถูกลบไปแล้ว';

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
  String get transcriptToolDenied => 'ปฏิเสธแล้ว';

  @override
  String get transcriptStatusRunningScript => 'กำลังรันสคริปต์…';

  @override
  String get scriptOriginLine => 'จากสคริปต์ที่เอเจนต์กำลังรันอยู่';

  @override
  String get scriptOriginShow => 'แสดงสคริปต์';

  @override
  String get codeModeTitle => 'โหมดโค้ด';

  @override
  String get codeModeSubtitle =>
      'เอเจนต์สามารถเขียนสคริปต์สั้น ๆ ที่เรียกใช้เครื่องมือของตน แทนการเรียกทีละอย่าง';

  @override
  String get codeModeUnavailable => 'ไม่พร้อมใช้';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'เซิร์ฟเวอร์นี้รันสคริปต์ไม่ได้ เอเจนต์ที่นี่จึงเรียกใช้เครื่องมือทีละอย่าง เซิร์ฟเวอร์ระบุว่า: $reason';
  }

  @override
  String get codeModeNoReason => 'ไม่ได้ระบุเหตุผล';

  @override
  String get codeModeViewExecutions => 'ดูการรันโค้ด';

  @override
  String get codeModeLimitsLabel => 'ขีดจำกัด';

  @override
  String get codeModeLimitsSubtitle =>
      'สคริปต์หนึ่งรายการรันได้นานแค่ไหนและทำอะไรได้มากแค่ไหน ค่าเริ่มต้นเหมาะกับเวิร์กสเปซส่วนใหญ่';

  @override
  String get codeModeLimitsDisclosure => 'ปรับขีดจำกัด';

  @override
  String get codeModeLimitsAtDefaults => 'ค่าเริ่มต้น';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เปลี่ยนแล้ว $count รายการ',
      one: 'เปลี่ยนแล้ว 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'ใช้ค่าเริ่มต้น';

  @override
  String get codeModeLimitWallClock => 'เวลาต่อสคริปต์';

  @override
  String get codeModeLimitWallClockHelp => 'ไม่นับเวลาที่รอให้คนดำเนินการ';

  @override
  String get codeModeLimitCpu => 'เวลาของโปรเซสเซอร์';

  @override
  String get codeModeLimitCpuHelp => 'เวลาที่สคริปต์ใช้ในการประมวลผลเอง';

  @override
  String get codeModeLimitHeap => 'หน่วยความจำ';

  @override
  String get codeModeLimitHeapHelp => 'หน่วยความจำที่สคริปต์ใช้ได้ขณะรัน';

  @override
  String get codeModeLimitNestedCalls => 'การเรียกเครื่องมือต่อสคริปต์';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'การเรียกที่เกินจากนี้จะถูกปฏิเสธ และสคริปต์จะได้รับแจ้งเหตุผล';

  @override
  String get codeModeLimitInFlight => 'การเรียกพร้อมกัน';

  @override
  String get codeModeLimitInFlightHelp =>
      'จำนวนการเรียกที่สคริปต์รันพร้อมกันได้';

  @override
  String get codeModeLimitOutputTokens => 'เอาต์พุตที่เอเจนต์อ่าน';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'เอาต์พุตที่ยาวเกินจะถูกย่อ เอเจนต์อ่านส่วนที่เหลือได้เมื่อขอ';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'ค่าเริ่มต้น $defaultValue ช่วงที่ใช้ได้ $min ถึง $max';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'กรอกจำนวนเต็มตั้งแต่ $min ถึง $max';
  }

  @override
  String get codeModeSuffixSeconds => 'วินาที';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'การเรียก';

  @override
  String get codeModeSuffixTokens => 'โทเค็น';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'เซิร์ฟเวอร์นี้รันสคริปต์ได้ไม่เกิน $count รายการพร้อมกัน ในทุกเวิร์กสเปซ',
      one:
          'เซิร์ฟเวอร์นี้รันสคริปต์ได้ไม่เกิน 1 รายการพร้อมกัน ในทุกเวิร์กสเปซ',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value มิลลิวินาที';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value วินาที';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes นาที $seconds วินาที';
  }

  @override
  String get codeModeRefusedLimitUnknown =>
      'เซิร์ฟเวอร์ไม่รู้จักขีดจำกัดบางรายการ';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'ขีดจำกัดบางรายการอยู่นอกช่วงที่เซิร์ฟเวอร์อนุญาต';

  @override
  String get codeModeRefusedUnknownSetting =>
      'เซิร์ฟเวอร์ไม่รู้จักการตั้งค่านี้';

  @override
  String get runsPageTitle => 'การรัน';

  @override
  String get runsPageSubtitle =>
      'การรันของเอเจนต์ทุกครั้งในเวิร์กสเปซนี้ เรียงจากใหม่สุด: รันด้วยอะไร จบอย่างไร และบันทึกของการรัน';

  @override
  String get runsFilterSpace => 'สเปซ';

  @override
  String get runsFilterConversation => 'การสนทนา';

  @override
  String get runsFilterRole => 'บทบาท';

  @override
  String runsFilterChildrenOf(String title) {
    return 'การสนทนาย่อยของ $title';
  }

  @override
  String get runsFilterModel => 'โมเดล';

  @override
  String get runsFilterStatus => 'สถานะ';

  @override
  String get runsFilterEndReason => 'จบลงอย่างไร';

  @override
  String get runsFilterAll => 'ทั้งหมด';

  @override
  String get runsFilterClear => 'ล้างตัวกรอง';

  @override
  String get runsEmpty => 'ไม่พบการรันที่ตรงกัน';

  @override
  String get runsEmptyDescription =>
      'การรันจะปรากฏที่นี่เมื่อเอเจนต์เริ่มทำงาน';

  @override
  String get runsLoadOlder => 'โหลดการรันที่เก่ากว่า';

  @override
  String get runsAllLoaded => 'ไม่มีการรันที่เก่ากว่า';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'โหลดการรันที่เก่ากว่าไม่ได้: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'การรันใน $conversation, $status, เริ่มเมื่อ $started';
  }

  @override
  String get runsDurationRunning => 'กำลังทำงาน';

  @override
  String get runEndCompleted => 'เสร็จสมบูรณ์';

  @override
  String get runEndError => 'ล้มเหลว';

  @override
  String get runEndStoppedByUser => 'หยุดโดยคน';

  @override
  String get runEndBudget => 'ใช้งบประมาณถึงขีดจำกัดแล้ว';

  @override
  String get runEndSilence => 'เงียบไป';

  @override
  String get runEndUsageLimit => 'ขีดจำกัดการใช้งาน';

  @override
  String get runEndServerStopped => 'เซิร์ฟเวอร์หยุดทำงาน';

  @override
  String get runEndArchived => 'หยุดแล้ว: การสนทนาถูกเก็บถาวร';

  @override
  String get runDetailBack => 'การรันทั้งหมด';

  @override
  String get runDetailNotFound => 'การรันนี้ไม่พร้อมใช้งาน';

  @override
  String get runDetailStarted => 'เริ่มเมื่อ';

  @override
  String get runDetailEnded => 'สิ้นสุดแล้ว';

  @override
  String get runDetailDuration => 'ระยะเวลา';

  @override
  String get runDetailModel => 'โมเดล';

  @override
  String get runDetailEndReason => 'จบลงอย่างไร';

  @override
  String get runDetailConversation => 'การสนทนา';

  @override
  String get runDetailOpenConversation => 'เปิดการสนทนา';

  @override
  String get runDetailError => 'ข้อผิดพลาด';

  @override
  String get runDetailSummary => 'สรุป';

  @override
  String get runDetailParent => 'เริ่มโดย';

  @override
  String get runDetailChildren => 'การรันที่เริ่ม';

  @override
  String get runDetailTranscript => 'ทรานสคริปต์';

  @override
  String get runDetailRawLog => 'บันทึกดิบ';

  @override
  String get runDetailLogPath => 'ไฟล์บันทึก';

  @override
  String get runDetailCopyLogPath => 'คัดลอกเส้นทางบันทึก';

  @override
  String get runDetailNoLog => 'การรันนี้ไม่ได้เขียนบันทึก';

  @override
  String get runDetailLogTrimmed => 'เซิร์ฟเวอร์ตัดบรรทัดเก่าออกแล้ว';

  @override
  String get runDetailLogFailed => 'อ่านบันทึกไม่ได้';

  @override
  String get runDetailRecord => 'การรัน';

  @override
  String get agentsPanelViewLogs => 'ดูบันทึก';

  @override
  String get observabilityRunsButton => 'การรัน';

  @override
  String get paletteRuns => 'การรันของเอเจนต์';

  @override
  String get codeExecutionsTitle => 'การรันโค้ด';

  @override
  String get codeExecutionsSubtitle =>
      'สคริปต์ที่เอเจนต์รันในเวิร์กสเปซนี้ พร้อมการเรียกเครื่องมือทุกครั้งที่ทำ';

  @override
  String get codeExecutionsEmpty => 'ยังไม่มีการรันสคริปต์ที่นี่';

  @override
  String get codeExecutionsEmptyFiltered =>
      'ไม่มีสคริปต์ที่ตรงกับตัวกรองเหล่านี้';

  @override
  String get codeExecutionsStatusFilter => 'ผลลัพธ์';

  @override
  String get codeExecutionsAllOutcomes => 'ทุกผลลัพธ์';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผลลัพธ์ $count รายการ',
      one: 'ผลลัพธ์ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'สคริปต์จากการรันหนึ่งครั้ง';

  @override
  String get codeExecutionsScopeConversation => 'สคริปต์จากการสนทนาหนึ่งรายการ';

  @override
  String get codeExecutionsShowAll => 'แสดงทั้งหมด';

  @override
  String get codeExecutionUntitled => 'สคริปต์ที่ไม่มีชื่อ';

  @override
  String get codeExecutionRecord => 'บันทึก';

  @override
  String get codeExecutionBackToList => 'กลับไปยังการรันโค้ด';

  @override
  String get codeExecutionNotFound =>
      'การรันโค้ดนี้ไม่มีในเวิร์กสเปซนี้ อาจถูกลบไปพร้อมกับการรันนั้น';

  @override
  String get codeExecutionRefusedSpace =>
      'สคริปต์นี้รันในสเปซที่คุณเปิดไม่ได้ บันทึกจึงยังคงถูกซ่อนไว้';

  @override
  String get codeExecutionOpenRecord => 'เปิดบันทึก';

  @override
  String get codeExecutionFactStarted => 'เริ่มเมื่อ';

  @override
  String get codeExecutionFactDuration => 'ใช้เวลา';

  @override
  String get codeExecutionFactCalls => 'การเรียกเครื่องมือ';

  @override
  String get codeExecutionFactSurface => 'รันผ่าน';

  @override
  String get codeExecutionSurfaceHarness => 'เอเจนต์ในตัว';

  @override
  String get codeExecutionSurfaceMcp => 'เอเจนต์ภายนอก';

  @override
  String get codeExecutionFactCpu => 'เวลาของโปรเซสเซอร์';

  @override
  String get codeExecutionFactMemory => 'หน่วยความจำสูงสุด';

  @override
  String get codeExecutionOpenConversation => 'เปิดการสนทนา';

  @override
  String get codeExecutionRunScripts => 'สคริปต์ในการรันนี้';

  @override
  String get codeExecutionScript => 'สคริปต์';

  @override
  String get codeExecutionConsole => 'คอนโซล';

  @override
  String get codeExecutionOutputTruncated => 'ตัดเอาต์พุตให้พอดีกับที่เก็บไว้';

  @override
  String get codeExecutionNoPayload =>
      'ไม่ได้เก็บสคริปต์และเอาต์พุตไว้อีกต่อไป';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'การเรียกเครื่องมือ $count รายการ',
      one: 'การเรียกเครื่องมือ 1 รายการ',
      zero: 'การเรียกเครื่องมือ',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'สคริปต์นี้ไม่ได้เรียกเครื่องมือใด ๆ';

  @override
  String get codeExecutionCallCompleted => 'เสร็จแล้ว';

  @override
  String get codeExecutionCallFailed => 'ล้มเหลว';

  @override
  String get codeExecutionCallDenied => 'ปฏิเสธแล้ว';

  @override
  String get codeExecutionCallCancelled => 'ยกเลิกแล้ว';

  @override
  String get codeExecutionCallTimedOut => 'หมดเวลา';

  @override
  String get codeExecutionCallUnknownTool => 'ไม่รู้จักเครื่องมือ';

  @override
  String get codeExecutionCallInvalidArgs => 'อาร์กิวเมนต์ไม่ถูกต้อง';

  @override
  String get codeExecutionGateAllowed => 'อนุญาตแล้ว';

  @override
  String get codeExecutionGateApproved => 'คนอนุมัติแล้ว';

  @override
  String get codeExecutionGateDenied => 'ปฏิเสธ';

  @override
  String get codeExecutionGateNotReached => 'ไม่ได้ตรวจสอบ';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'รอคนอนุมัติ $duration';
  }

  @override
  String get codeExecutionCallArguments => 'อาร์กิวเมนต์';

  @override
  String get codeExecutionCallResult => 'ผลลัพธ์';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'ส่งคืน $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไบต์',
      one: '1 ไบต์',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'สคริปต์เกิดข้อผิดพลาดและไม่มีอะไรมาดักจับไว้';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'สคริปต์เกิด $name และไม่มีอะไรมาดักจับไว้';
  }

  @override
  String get codeExecutionEndedStalled => 'สคริปต์รอสิ่งที่ไม่มีวันเสร็จสิ้น';

  @override
  String get codeExecutionEndedCpu => 'สคริปต์ใช้เวลาของโปรเซสเซอร์จนหมด';

  @override
  String get codeExecutionEndedHeap => 'สคริปต์ใช้หน่วยความจำจนถึงขีดจำกัด';

  @override
  String get codeExecutionEndedOutput =>
      'สคริปต์เขียนเอาต์พุตเกินกว่าที่สคริปต์ทำได้';

  @override
  String get codeExecutionEndedDeadline => 'สคริปต์หมดเวลา';

  @override
  String get codeExecutionEndedCancelled => 'สคริปต์ถูกยกเลิกก่อนจะเสร็จ';

  @override
  String get codeExecutionEndedShutdown =>
      'เซิร์ฟเวอร์ปิดเครื่องขณะที่สคริปต์กำลังทำงาน';

  @override
  String get codeExecutionEndedServerStopped =>
      'เซิร์ฟเวอร์หยุดทำงานขณะที่สคริปต์กำลังทำงาน บันทึกถูกปิดเมื่อเซิร์ฟเวอร์เริ่มทำงานอีกครั้ง';

  @override
  String get codeExecutionEndedInternal =>
      'โปรแกรมที่รันสคริปต์ล้มเหลวด้วยตัวเอง';

  @override
  String get codeExecutionEndedStart => 'โปรแกรมที่รันสคริปต์เริ่มทำงานไม่ได้';

  @override
  String get codeExecutionEndedLockdown =>
      'โปรแกรมที่รันสคริปต์จำกัดสิทธิ์ตัวเองไม่ได้ สคริปต์จึงไม่ได้รัน';

  @override
  String get codeExecutionEndedExited =>
      'โปรแกรมที่รันสคริปต์หยุดทำงานก่อนที่สคริปต์จะเสร็จ';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'โปรแกรมที่รันสคริปต์ละเมิดกฎที่ต้องทำงานภายใต้ และถูกหยุดการทำงาน';

  @override
  String get codeExecutionEndedUnresponsive =>
      'โปรแกรมที่รันสคริปต์ไม่ตอบสนอง และถูกหยุดการทำงาน';

  @override
  String get codeExecutionEndedHostError => 'เซิร์ฟเวอร์ล้มเหลวขณะรันสคริปต์';

  @override
  String get codeExecutionRunningNote =>
      'ยังกำลังรันอยู่ การเรียกเครื่องมือจะปรากฏที่นี่เมื่อเสร็จ และผลลัพธ์เมื่อสิ้นสุด';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สคริปต์ของเวิร์กสเปซหนึ่งใช้ได้มากที่สุด $count ช่อง',
      one: 'สคริปต์ของเวิร์กสเปซหนึ่งใช้ได้มากที่สุด 1 ช่อง',
    );
    return '$_temp0';
  }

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
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'ตอบกลับจากการสนทนาแม่',
      'other': 'ตอบกลับจาก $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'ตอบกลับ';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'ข้อความจากการสนทนาแม่',
      'other': 'ข้อความจาก $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'ข้อความ';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'งานที่เสร็จจากการสนทนาแม่',
      'other': 'งานที่เสร็จจาก $agent',
    });
    return '$_temp0';
  }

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
  String get wakeKindUnknown => 'ด้วยเหตุผลที่เวอร์ชันนี้ไม่รู้จัก:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'การปลุก $count รายการกำลังรอ',
      one: 'การปลุก 1 รายการกำลังรอ',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'ครบกำหนด $time';
  }

  @override
  String get wakeStripDueNow => 'ครบกำหนดตอนนี้';

  @override
  String get wakeStripHeld => 'พักไว้';

  @override
  String wakeStripExpires(String time) {
    return 'หมดอายุ $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'ครั้งที่ลอง $attempt';
  }

  @override
  String get wakeStripCancel => 'ยกเลิกการปลุก';

  @override
  String get wakeStripDeliverNow => 'ส่งตอนนี้';

  @override
  String get wakeStripResume => 'ทำต่อ';

  @override
  String get wakeStripDismiss => 'ปิดทิ้ง';

  @override
  String get wakeStripResumeAll => 'ทำต่อทั้งหมด';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'มีเพียงบุคคลที่การรันนี้เป็นของเท่านั้นที่ทำต่อได้';

  @override
  String get wakeReceiptStarted => 'เริ่มการรันแล้ว';

  @override
  String get wakeReceiptPushed => 'ส่งเข้าการรันสดแล้ว';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'ยังรออยู่ $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'ยังไม่ได้ส่ง $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'ส่งไปแล้ว';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทำต่อการปลุก $count รายการแล้ว',
      one: 'ทำต่อการปลุก 1 รายการแล้ว',
      zero: 'ไม่มีอะไรถูกทำต่อ',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'การปลุกนี้ทำแทนคนอื่น มีเพียงเขาเท่านั้นที่ส่งหรือทำต่อได้';

  @override
  String get wakeRefusalSettled => 'การปลุกนี้จบไปแล้ว';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count ข้อความพักไว้',
      one: 'มี 1 ข้อความพักไว้',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'ส่งข้อความที่พักไว้';

  @override
  String get heldSteeringDelete => 'ลบข้อความที่พักไว้';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ส่งข้อความที่พักไว้ $count รายการแล้ว',
      one: 'ส่งข้อความที่พักไว้ 1 รายการแล้ว',
      zero: 'ไม่มีข้อความที่ถูกพักไว้',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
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
  String workFeedWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'การปลุกสำหรับตัวตรวจยังไม่ได้ส่ง',
      'unnamed': 'การปลุกสำหรับเอเจนต์ของการสนทนานี้ยังไม่ได้ส่ง',
      'other': 'การปลุกสำหรับ $agent ยังไม่ได้ส่ง',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'พลาดการปลุกสำหรับตัวตรวจขณะเซิร์ฟเวอร์ปิดอยู่',
      'unnamed': 'พลาดการปลุกสำหรับเอเจนต์ของการสนทนานี้ขณะเซิร์ฟเวอร์ปิดอยู่',
      'other': 'พลาดการปลุกสำหรับ $agent ขณะเซิร์ฟเวอร์ปิดอยู่',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'ตั้งตารางเวลาสำหรับเอเจนต์ของการสนทนานี้แล้ว',
      'other': 'ตั้งตารางเวลาสำหรับ $agent แล้ว',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'ตารางเวลาของเอเจนต์ในการสนทนานี้สิ้นสุดแล้ว',
      'other': 'ตารางเวลาของ $agent สิ้นสุดแล้ว',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'เปิดตารางเวลา';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'เอเจนต์ของการสนทนานี้ทิ้งโน้ตนี้ไว้ให้ตัวเอง ด้วยคำพูดของตัวเอง:',
      'other': '$agent ทิ้งโน้ตนี้ไว้ให้ตัวเอง ด้วยคำพูดของตัวเอง:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'การเตือนที่บุคคลตั้งไว้:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'หยุดชั่วคราวที่ขีดจำกัดการใช้งานของ $provider ขีดจำกัดจะรีเซ็ตเวลา $time';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'หยุดชั่วคราวที่ขีดจำกัดการใช้งานของ $provider จะทำต่อเวลา $time';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'ทำต่อหลังขีดจำกัดการใช้งานของ $provider แล้ว';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'ไม่ได้รอที่ขีดจำกัดการใช้งานของ $provider แล้ว';
  }

  @override
  String get workFeedLimitParkResume => 'ทำต่อ';

  @override
  String get workFeedLimitParkCancel => 'ยกเลิก';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'สถานะที่ส่งให้เอเจนต์ของการสนทนานี้หลังการย่อ',
      'other': 'สถานะที่ส่งให้ $agent หลังการย่อ',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'แสดงรายละเอียด';

  @override
  String get workFeedHideDetails => 'ซ่อนรายละเอียด';

  @override
  String get workFeedCommandRefused => 'คำสั่งถูกปฏิเสธ';

  @override
  String get wakeRuleEndFired => 'รันครั้งเดียวตามที่ตั้งไว้แล้ว';

  @override
  String get wakeRuleEndExpired => 'ถึงวันสิ้นสุดแล้ว';

  @override
  String get wakeRuleEndRunCap => 'ใช้จำนวนรันครบแล้ว';

  @override
  String get wakeRuleEndCostCap => 'ถึงขีดจำกัดค่าใช้จ่ายแล้ว';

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
  String get wakeRuleRefusalIntervalTooShort =>
      'ช่วงเวลาสั้นเกินไป เลือกช่วงที่ยาวกว่านี้';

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
  String get wakeRuleRefusalExpiryRequired => 'ใส่วันสิ้นสุด เช่น --days 3';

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
  String get wakeRuleRefusalRuleEnded => 'ตารางเวลานี้สิ้นสุดแล้ว';

  @override
  String get wakeRuleRefusalNotYours => 'ตารางเวลานี้เป็นของคนอื่น';

  @override
  String get workRefusalUnknown => 'เซิร์ฟเวอร์ปฏิเสธสิ่งนี้:';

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
  String get goalRefusalCommandInvalid => 'อ่านคำสั่ง /goal นี้ไม่ได้';

  @override
  String goalCardWorking(int segment) {
    return 'กำลังทำงาน · ช่วงที่ $segment';
  }

  @override
  String get goalCardWaiting => 'รอการปลุกครั้งถัดไป';

  @override
  String get goalCardVerifying => 'กำลังตรวจสอบว่าเสร็จหรือยัง';

  @override
  String goalCardLimitUntil(String time) {
    return 'หยุดชั่วคราวที่ขีดจำกัดการใช้งาน · ทำต่อ $time';
  }

  @override
  String get goalCardLimit => 'หยุดชั่วคราวที่ขีดจำกัดการใช้งาน';

  @override
  String get goalCardPerson => 'ต้องให้บุคคลดำเนินการ';

  @override
  String get goalCardByPerson => 'บุคคลหยุดชั่วคราว';

  @override
  String get goalCardNeedsReview =>
      'รอการรีวิว: เป้าหมายบอกว่าเสร็จแล้ว แต่ยังไม่มีอะไรยืนยัน';

  @override
  String goalCardSegments(int run, int max) {
    return 'ช่วงที่ $run จาก $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'ช่วงที่ $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent จาก $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return 'เหลือ $time';
  }

  @override
  String get goalCardOverdue => 'เลยกำหนดเวลาแล้ว';

  @override
  String get goalCardDoneMeans => 'เสร็จแล้วหมายถึง';

  @override
  String get goalCardChecks => 'การตรวจสอบ';

  @override
  String get goalCardCheckPassed => 'ผ่าน';

  @override
  String goalCardCheckFailed(int code) {
    return 'ไม่ผ่าน · exit $code';
  }

  @override
  String get goalCardCheckTimedOut => 'หมดเวลา';

  @override
  String get goalCardCheckNotRerun => 'ไม่รันซ้ำ: ไม่มีอะไรเปลี่ยน';

  @override
  String get goalCardCheckBroken => 'รันไม่ได้';

  @override
  String get goalCardCheckNotRun => 'ยังไม่ได้รัน';

  @override
  String get goalCardCriterionMet => 'เป็นไปตามเกณฑ์';

  @override
  String get goalCardCriterionUnmet => 'ไม่เป็นไปตามเกณฑ์';

  @override
  String get goalCardCriterionCannotTell => 'บอกไม่ได้';

  @override
  String get goalCardVerdictPass => 'การตรวจล่าสุด: เสร็จแล้ว';

  @override
  String get goalCardVerdictFail => 'การตรวจล่าสุด: ยังไม่เสร็จ';

  @override
  String get goalCardVerdictCannotVerify => 'การตรวจล่าสุด: บอกไม่ได้';

  @override
  String get goalCardConcerns => 'ข้อกังวล';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'ตรวจสอบโดย $agent';
  }

  @override
  String get goalCardVerifiedBySelf => 'ตรวจสอบโดยตัวเอง (ไม่มีตัวตรวจแยก)';

  @override
  String get goalCardClosedByPerson => 'บุคคลปิดโดยไม่มีการตรวจที่ผ่าน';

  @override
  String get goalCardNoMachineCheck => 'ไม่มีการตรวจด้วยเครื่อง';

  @override
  String get goalCardAddCheck => 'เพิ่มการตรวจสอบ';

  @override
  String get goalCardOpen => 'เปิดเป้าหมาย';

  @override
  String get goalCardApprove => 'อนุมัติการเสร็จสิ้น';

  @override
  String get goalCardApproveTitle => 'ปิดเป้าหมายนี้ว่าเสร็จแล้วใช่ไหม';

  @override
  String get goalCardApproveBody =>
      'ไม่มีการตรวจใดยืนยัน คุณปิดด้วยคำของตัวเอง และเป้าหมายจะบันทึกว่าบุคคลปิดโดยไม่ได้ตรวจสอบ';

  @override
  String get goalCardApproveConfirm => 'ปิดว่าเสร็จแล้ว';

  @override
  String get goalCardResumeNotYours =>
      'การทำต่อหรือเพิ่มงบประมาณเป็นสิทธิ์ของผู้ที่เริ่มเป้าหมายนี้';

  @override
  String get goalHoldDetailStalled => 'ไม่มีความคืบหน้าในช่วงล่าสุด';

  @override
  String get goalHoldDetailStalledWaiting =>
      'กำลังรอ หลังจากช่วงที่ไม่มีความคืบหน้า';

  @override
  String get goalHoldDetailVerificationFailed => 'การตรวจล่าสุดไม่ผ่าน';

  @override
  String get goalHoldDetailCannotVerify => 'ตัวตรวจบอกไม่ได้ว่าเสร็จหรือยัง';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'ไม่มีแซนด์บ็อกซ์สำหรับรันการตรวจของเป้าหมายนี้';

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
      'หยุดชั่วคราวที่ขีดจำกัดการใช้งานบ่อยเกินไป ตรวจดูแล้วทำต่อ';

  @override
  String get goalHoldDetailInput => 'กำลังรอคำตอบในการสนทนา';

  @override
  String get slashHintGoal =>
      'ทำงานไปสู่เป้าหมายจนกว่าจะเสร็จ ตัวเลือก: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'ทำงานซ้ำตามช่วงเวลาที่กำหนด หรือตามจังหวะของเอเจนต์';

  @override
  String get slashHintSchedule =>
      'รันงานภายหลัง: in 2h, at 09:00 หรือ on a cron';

  @override
  String get slashHintRefine => 'รีวิวงานในการสนทนานี้และเสนอการปรับปรุง';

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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count สิ่งรอคุณอยู่',
      one: 'มี 1 สิ่งรอคุณอยู่',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีการเสนอการปรับปรุง $count รายการ',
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
  String get inboxGoalNeedsReview => 'เป้าหมายรอการรีวิว';

  @override
  String get inboxGoalNeedsPerson => 'เป้าหมายต้องการคุณ';

  @override
  String get inboxImprovementProposed => 'มีการเสนอการปรับปรุง';

  @override
  String get improvementRefusalAlreadyDecided => 'มีคนตัดสินข้อเสนอนี้ไปแล้ว';

  @override
  String get improvementRefusalCampaignRequired =>
      'การเปลี่ยนแปลงนี้ยังไม่ผ่านการประเมินเทียบกับสกิลปัจจุบัน หรือสกิลเปลี่ยนหลังจากวัดผลแล้ว รันการประเมินอีกครั้ง';

  @override
  String get improvementRefusalChangedSince =>
      'เป้าหมายเปลี่ยนไปตั้งแต่มีการเสนอ ปฏิเสธข้อเสนอนี้แล้วให้เอเจนต์เสนอใหม่';

  @override
  String get improvementRefusalTargetMissing =>
      'สิ่งที่ข้อเสนอนี้เปลี่ยนไม่มีอยู่แล้ว';

  @override
  String get improvementRefusalCampaignState =>
      'การประเมินไม่สามารถเริ่มหรือจบได้ในสถานะปัจจุบัน';

  @override
  String get improvementRefusalReviewCooldown =>
      'การสนทนานี้เพิ่งถูกรีวิวไป ลองใหม่ภายหลัง';

  @override
  String get improvementRefusalAdminRequired =>
      'มีเพียงผู้ดูแลเวิร์กสเปซเท่านั้นที่ตัดสินข้อเสนอนี้ได้';

  @override
  String get improvementKindMemoryFact => 'ข้อมูลในหน่วยความจำ';

  @override
  String get improvementKindPolicy => 'นโยบาย';

  @override
  String get improvementKindSkillEdit => 'การเปลี่ยนแปลงสกิล';

  @override
  String get improvementKindSkillNew => 'สกิลใหม่';

  @override
  String get improvementScopeRepository => 'รีโพสิทอรีนี้';

  @override
  String get improvementScopeWorkspace => 'ทั้งเวิร์กสเปซ';

  @override
  String get improvementStatusProposed => 'เสนอแล้ว';

  @override
  String get improvementStatusAccepted => 'อนุมัติแล้ว';

  @override
  String get improvementStatusRejected => 'ปฏิเสธแล้ว';

  @override
  String get improvementStatusRolledBack => 'ย้อนกลับแล้ว';

  @override
  String get improvementStatusExpired => 'หมดอายุแล้ว';

  @override
  String get improvementOperationAdd => 'เพิ่ม';

  @override
  String get improvementOperationReplace => 'แทนที่';

  @override
  String get improvementOperationRemove => 'ลบออก';

  @override
  String scheduleTriggerOnce(String time) {
    return 'ครั้งเดียว $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'ทุก $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'ตามตาราง $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'เมื่อเอเจนต์เลือก ห่างกัน 1 ถึง 60 นาที';

  @override
  String get scheduleTriggerPrChecks => 'เมื่อการตรวจของ pull request เสร็จ';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'เมื่อการตรวจของ $pr เสร็จ';
  }

  @override
  String get scheduleTriggerPrReview =>
      'เมื่อ pull request ได้รับการรีวิวหรือการตอบกลับ';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'เมื่อ $pr ได้รับการรีวิวหรือการตอบกลับ';
  }

  @override
  String get scheduleTriggerPrMerged => 'เมื่อ pull request ถูกรวม';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'เมื่อ $pr ถูกรวม';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'เมื่องานของสภาพแวดล้อมจบการทำงานหรือพร้อมใช้งาน';

  @override
  String scheduleTriggerTicket(String id) {
    return 'เมื่อตั๋วงาน $id เสร็จสิ้น';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'เมื่อการรันไปป์ไลน์ $id สิ้นสุด';
  }

  @override
  String get goalNextWaiting => 'เป้าหมายจะดำเนินการต่อเมื่อสิ่งที่รออยู่มาถึง';

  @override
  String get goalNextVerifying =>
      'เมื่อการตรวจและการรีวิวเสร็จ จะปิดงานหรือทำงานต่อ';

  @override
  String get goalNextLimit => 'เป้าหมายจะทำต่อเมื่อขีดจำกัดการใช้งานรีเซ็ต';

  @override
  String get goalNextPerson =>
      'จะดำเนินการต่อเมื่อมีคนตอบคำถามหรือคำขออนุมัติของมัน';

  @override
  String get goalNextByPerson => 'เป้าหมายจะหยุดชั่วคราวจนกว่าจะมีคนทำต่อ';

  @override
  String get goalNextNeedsReview =>
      'อนุมัติว่าเสร็จแล้ว หรือทำต่อเพื่อให้ทำงานต่อไป';

  @override
  String get goalNextWorking =>
      'เป้าหมายจะทำงานต่อไปทีละช่วงจนกว่าจะเสร็จหรือถึงขีดจำกัด';

  @override
  String get goalContractAddCheck => 'เพิ่มการตรวจ';

  @override
  String goalContractChecksFull(int max) {
    return 'เป้าหมายมีการตรวจได้สูงสุด $max รายการ';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return 'การตรวจ $count จาก $max รายการ';
  }

  @override
  String get goalContractCheckTaskHint => 'ชื่องานของสภาพแวดล้อม เช่น test';

  @override
  String get goalContractCheckCommandHint => 'คำสั่ง เช่น make test';

  @override
  String get goalContractCheckWhere => 'รันที่ไหน';

  @override
  String get goalContractCheckInWorktree => 'ใน worktree';

  @override
  String get goalContractCheckInEnvironment => 'งานของสภาพแวดล้อม';

  @override
  String get goalContractSecondsSuffix => 'วินาที';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 ถึง $max วินาที';
  }

  @override
  String get goalContractRemoveCheck => 'ลบการตรวจ';

  @override
  String get goalContractDoneMeans => 'เสร็จแล้วหมายถึง';

  @override
  String get goalContractDoneMeansHelp =>
      'แต่ละเกณฑ์คือหนึ่งสิ่งที่ตัวตรวจยืนยันได้';

  @override
  String get goalContractCriterionHint =>
      'บันทึกการเผยแพร่แสดงทุกการเปลี่ยนแปลงที่ถูกรวม';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'ไม่เกิน $max ตัวอักษร';
  }

  @override
  String get goalContractRemoveCriterion => 'ลบเกณฑ์';

  @override
  String get goalContractAddCriterion => 'เพิ่มเกณฑ์';

  @override
  String goalContractCriteriaFull(int max) {
    return 'เป้าหมายมีเกณฑ์ได้สูงสุด $max รายการ';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return 'เกณฑ์ $count จาก $max รายการ';
  }

  @override
  String get goalContractChecks => 'การตรวจสอบ';

  @override
  String get goalContractChecksHelp =>
      'เซิร์ฟเวอร์รันการตรวจเหล่านี้เมื่อเอเจนต์บอกว่าเสร็จแล้ว เป้าหมายที่ไม่มีการตรวจจะพึ่งพาการรีวิวอย่างเดียว';

  @override
  String get goalContractBoundaries => 'ขอบเขต';

  @override
  String get goalContractBoundariesHint => 'อย่าเปลี่ยน public API';

  @override
  String get goalContractStopWhen => 'หยุดและถามเมื่อ';

  @override
  String get goalContractStopWhenHint => 'การย้ายข้อมูลจะลบข้อมูล';

  @override
  String get goalContractEditTitle => 'แก้ไขนิยามของเสร็จแล้ว';

  @override
  String get goalCheckerLabel => 'ตัวตรวจ';

  @override
  String get goalCheckerNone => 'ไม่มีตัวตรวจแยก';

  @override
  String get goalCheckerNoneWeaker =>
      'หากไม่มีตัวตรวจแยก เอเจนต์จะรีวิวงานของตัวเอง ซึ่งจับข้อผิดพลาดได้น้อยกว่า';

  @override
  String goalCheckerRecommend(String agent) {
    return 'เช่น $agent: ตัวตรวจจากผู้ให้บริการอื่นมีโอกาสมีจุดบอดเหมือนกันน้อยกว่า';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'ตัวตรวจจากผู้ให้บริการที่ต่างจากเอเจนต์ของเป้าหมายมีโอกาสมีจุดบอดเหมือนกันน้อยกว่า';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'ใช้ไป $spent จาก $cap';
  }

  @override
  String get raiseCapNewCap => 'เพดานใหม่เป็นดอลลาร์';

  @override
  String raiseCapMustExceed(String cap) {
    return 'กรอกค่ามากกว่า $cap';
  }

  @override
  String get raiseCapConfirm => 'เพิ่มเพดาน';

  @override
  String goalPursuedBy(String agent) {
    return 'ดำเนินการโดย $agent';
  }

  @override
  String get goalOpenConversation => 'เปิดการสนทนา';

  @override
  String goalStarted(String time) {
    return 'เริ่มเมื่อ $time';
  }

  @override
  String get goalStopTitle => 'หยุดเป้าหมายนี้ไหม';

  @override
  String get goalStopBody =>
      'เอเจนต์จะหยุดทำงานกับเป้าหมายนี้ถาวร งานที่ทำไปแล้วจะยังอยู่ในการสนทนา';

  @override
  String get goalRaiseBudgetTitle => 'เพิ่มงบประมาณและทำต่อ';

  @override
  String get goalRaiseBudgetAction => 'เพิ่มงบประมาณ';

  @override
  String get goalSectionNow => 'ตอนนี้';

  @override
  String get goalFactSegments => 'ช่วง';

  @override
  String get goalFactMoney => 'ใช้ไป';

  @override
  String get goalFactDeadline => 'กำหนดเวลา';

  @override
  String get goalFactNoProgress => 'ไม่มีความคืบหน้า';

  @override
  String get goalNoDeadline => 'ไม่มี';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time เหลือ $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ช่วงล่าสุดไม่มีความคืบหน้า',
      one: 'ช่วงล่าสุดไม่มีความคืบหน้า',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'วัตถุประสงค์';

  @override
  String get goalSectionContract => 'นิยามของเสร็จแล้ว';

  @override
  String get goalContractPauseFirst =>
      'หยุดเป้าหมายชั่วคราวก่อน จึงจะเปลี่ยนนิยามของเสร็จแล้วหรือผู้ตรวจได้';

  @override
  String get goalContractEdit => 'แก้ไข';

  @override
  String get goalCheckerChange => 'เปลี่ยนตัวตรวจ';

  @override
  String get goalContractNone =>
      'ยังไม่มีการบันทึกไว้ เอเจนต์จะตัดสินเองว่าเสร็จเมื่อไร';

  @override
  String get goalCheckerSelf => 'ไม่มีตัวตรวจแยก: เอเจนต์ตรวจงานของตัวเอง';

  @override
  String goalCheckerIs(String agent) {
    return 'ตรวจโดย $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'ใน worktree สูงสุด $seconds วินาที';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'งานของสภาพแวดล้อม สูงสุด $seconds วินาที';
  }

  @override
  String get goalSectionVerification => 'การตรวจสอบ';

  @override
  String get goalNotVerifiedYet =>
      'ยังไม่ได้ตรวจสอบ เอเจนต์ยังไม่ได้บอกว่าเสร็จแล้ว';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'รอบที่ $round จาก $total เวลา $time';
  }

  @override
  String get goalVerificationClaim => 'สิ่งที่เอเจนต์อ้าง';

  @override
  String get goalCheckOutputTail => 'ผลลัพธ์ (บรรทัดสุดท้าย)';

  @override
  String goalCheckExitCode(int code) {
    return 'ผ่าน · exit $code';
  }

  @override
  String get goalVerificationReview => 'รีวิว';

  @override
  String get goalVerificationNoVerdict => 'ยังไม่มีการรีวิว';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'ตารางเวลาและการปลุก';

  @override
  String get goalNoSchedules => 'ไม่มีตารางเวลาหรือการปลุกที่รออยู่';

  @override
  String get goalPendingWakes => 'การปลุกที่รออยู่';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound => 'ไม่มีเป้าหมายนี้ หรืออยู่ในสเปซที่คุณเปิดไม่ได้';

  @override
  String get scheduleStatusActive => 'ใช้งานอยู่';

  @override
  String get scheduleStatusPaused => 'หยุดชั่วคราว';

  @override
  String get scheduleStatusEnded => 'สิ้นสุดแล้ว';

  @override
  String get scheduleWhenBusySkip => 'ข้ามการเรียกเมื่อเอเจนต์ไม่ว่าง';

  @override
  String get scheduleWhenBusyQueue => 'รอจนกว่าเอเจนต์จะว่าง';

  @override
  String get scheduleDeliverRun => 'เริ่มการรัน';

  @override
  String get scheduleDeliverNotify => 'แจ้งเตือนอย่างเดียว';

  @override
  String get scheduleNew => 'ตารางเวลาใหม่';

  @override
  String get schedulesEmpty => 'ไม่มีตารางเวลาหรือการเฝ้าดู';

  @override
  String get schedulesEmptyHint =>
      'เอเจนต์ตั้งค่าด้วย /loop และ /schedule หรือคุณจะสร้างเองก็ได้';

  @override
  String scheduleOwnedBy(String name) {
    return 'เจ้าของ: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: 'รัน $runs ครั้ง',
      one: 'รัน 1 ครั้ง',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: 'ข้าม $skips ครั้ง',
      one: 'ข้าม 1 ครั้ง',
      zero: 'ไม่มีการข้าม',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'สิ้นสุด $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'พักไว้ตั้งแต่ $time: การสนทนาถูกหยุดไว้ ข้อความในการสนทนานั้น หรือการทำการปลุกที่พักไว้ต่อ จะทำให้กลับมาทำงานได้';
  }

  @override
  String scheduleNextFires(String times) {
    return 'ถัดไป: $times';
  }

  @override
  String get schedulesTitle => 'ตารางเวลา';

  @override
  String get schedulesSubtitle => 'ตารางเวลา ลูป และการเฝ้าดูที่ปลุกเอเจนต์';

  @override
  String get scheduleWhenLabel => 'เวลาที่ทำงาน';

  @override
  String get scheduleWhenEvery => 'ซ้ำทุก…';

  @override
  String get scheduleWhenCron => 'ตามตาราง cron';

  @override
  String get scheduleWhenOnceIn => 'ครั้งเดียว หลังจาก…';

  @override
  String get scheduleWhenOnceAt => 'ครั้งเดียว ในเวลาถัดไป…';

  @override
  String get scheduleDurationLabel => 'ช่วงเวลา';

  @override
  String get scheduleDurationHelp =>
      'ใช้ s, m, h หรือ d เช่น 30m หรือ 1h30m การซ้ำต้องห่างกันอย่างน้อย 60 วินาที';

  @override
  String get scheduleDurationInvalid => 'นี่ไม่ใช่ช่วงเวลา เช่น 30m หรือ 2h';

  @override
  String get scheduleHour => 'ชั่วโมง';

  @override
  String get scheduleMinute => 'นาที';

  @override
  String get scheduleCronLabel => 'Cron (นาที ชั่วโมง วัน เดือน วันในสัปดาห์)';

  @override
  String get scheduleCronInvalid => 'นี่ไม่ใช่ cron ห้าช่องที่ทำงานได้';

  @override
  String get scheduleTimeInvalid =>
      'นี่ไม่ใช่เวลาในอนาคต เช่น 09:00 หรือ 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 ถึง $max วัน.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option ไม่ใช่ตัวเลือก.';
  }

  @override
  String get scheduleLimits => 'ขีดจำกัด';

  @override
  String get schedulePresetWeekdays => 'วันธรรมดา เวลา 09:00';

  @override
  String get schedulePresetDaily => 'ทุกวัน เวลา 09:00';

  @override
  String get schedulePresetHourly => 'ทุกชั่วโมง ที่นาทีที่ 0';

  @override
  String get scheduleZoneLabel => 'เขตเวลา';

  @override
  String get scheduleZoneHelp => 'หากว่างไว้ จะใช้เขตเวลาของเวิร์กสเปซ';

  @override
  String get scheduleZoneInvalid => 'นี่ไม่ใช่เขตเวลา เช่น Europe/Berlin';

  @override
  String get scheduleCreateTitle => 'ตารางเวลาใหม่';

  @override
  String get scheduleSpaceLabel => 'สเปซ';

  @override
  String get scheduleSpaceHint => 'เลือกสเปซ';

  @override
  String get scheduleConversationLabel => 'การสนทนา';

  @override
  String get scheduleConversationHint => 'เลือกการสนทนา';

  @override
  String get scheduleNoteLabel => 'แต่ละการรันเริ่มจาก';

  @override
  String get scheduleNoteHint =>
      'สรุปสิ่งที่เปลี่ยนแปลงข้ามคืนและระบุสิ่งที่ถูกบล็อก';

  @override
  String get scheduleExpiresInDays => 'สิ้นสุดหลังจาก (วัน)';

  @override
  String get scheduleExpiresInDaysHelp => 'ว่างไว้: 30 วัน สูงสุด 365 วัน';

  @override
  String get scheduleMaxRuns => 'จำนวนรันสูงสุด';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'ว่างไว้: ไม่จำกัด สูงสุด $max';
  }

  @override
  String get scheduleCostCap => 'เพดานค่าใช้จ่าย (ดอลลาร์)';

  @override
  String get scheduleCostCapHelp => 'ว่างไว้: ค่าเริ่มต้นของเวิร์กสเปซ';

  @override
  String get scheduleWhenBusyLabel => 'หากเอเจนต์ไม่ว่าง';

  @override
  String get scheduleWhenBusyDefault => 'ค่าเริ่มต้นของประเภทนี้';

  @override
  String get scheduleDeliverLabel => 'แต่ละครั้งที่ทำงาน';

  @override
  String get scheduleCreate => 'สร้างตารางเวลา';

  @override
  String get scheduleExtendTitle => 'ขยายตารางเวลานี้';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'สิ้นสุด $current ขยายได้ไม่เกิน $latest';
  }

  @override
  String get scheduleExtendDays => 'เพิ่มวัน';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'สิ้นสุดได้ไม่เกิน $latest';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 ถึง $max รัน';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'อย่างน้อย 1 ดอลลาร์ และไม่เกิน $max';
  }

  @override
  String get scheduleExtend => 'ขยาย';

  @override
  String get scheduleRemoveTitle => 'ลบตารางเวลานี้ไหม';

  @override
  String get scheduleDeleteTitle => 'ลบตารางเวลานี้ไหม';

  @override
  String get scheduleRemoveBody =>
      'รายการนี้จะหายไปจากรายการ การรันจะยังอยู่ในการสนทนา';

  @override
  String get scheduleDeleteBody => 'จะหยุดทำงานถาวร การรันจะยังอยู่ในการสนทนา';

  @override
  String get scheduleRemove => 'ลบออก';

  @override
  String get scheduleDelete => 'ลบ';

  @override
  String get scheduleOwnerOnly => 'มีเพียงเจ้าของเท่านั้นที่ทำต่อหรือขยายได้';

  @override
  String get schedulesBackToList => 'ตารางเวลาทั้งหมด';

  @override
  String get scheduleNoteByAgent => 'โน้ต เขียนโดยเอเจนต์';

  @override
  String get scheduleNoteByPerson => 'โน้ต เขียนโดยบุคคล';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'โน้ต แก้ไขล่าสุดโดย $name';
  }

  @override
  String get scheduleNoNote => 'ไม่มีโน้ต';

  @override
  String get schedulePause => 'หยุดชั่วคราว';

  @override
  String get scheduleResume => 'ทำต่อ';

  @override
  String get scheduleOpenChainRoot => 'เปิดตารางเวลาแรกของสายโซ่นี้';

  @override
  String get scheduleSectionFacts => 'รายละเอียด';

  @override
  String get scheduleFactConversation => 'ใน';

  @override
  String get scheduleConversationUnknown => 'การสนทนาที่คุณอาจมองไม่เห็น';

  @override
  String get scheduleFactOwner => 'เจ้าของ';

  @override
  String get scheduleNoOwner => 'ไม่มีใคร';

  @override
  String get scheduleFactNextFires => 'การทำงานครั้งถัดไป';

  @override
  String get scheduleFactNext => 'ทำงานครั้งถัดไป';

  @override
  String get scheduleFactHeld => 'พักไว้';

  @override
  String get scheduleFactLast => 'ทำงานล่าสุด';

  @override
  String get scheduleFactRuns => 'การรัน';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รัน $count ครั้ง ไม่จำกัด',
      one: 'รัน 1 ครั้ง ไม่จำกัด',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return 'รัน $count จาก $max ครั้ง';
  }

  @override
  String get scheduleFactSkips => 'ข้าม';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้าม $count ครั้ง',
      one: 'ข้าม 1 ครั้ง',
      zero: 'ไม่มี',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'ใช้ไป';

  @override
  String get scheduleFactEnds => 'สิ้นสุด';

  @override
  String get scheduleFactWhenBusy => 'หากเอเจนต์ไม่ว่าง';

  @override
  String get scheduleFactDeliver => 'แต่ละครั้งที่ทำงาน';

  @override
  String get scheduleFactChain => 'สายโซ่';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: 'เหลือ $runs รัน',
      one: 'เหลือ 1 รัน',
    );
    return '$_temp0 ในสายโซ่ ซึ่งสิ้นสุด $time';
  }

  @override
  String get scheduleFactCreated => 'สร้างเมื่อ';

  @override
  String get scheduleSectionHistory => 'การปลุกและการรันล่าสุด';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'กำลังรอเริ่ม';

  @override
  String get scheduleRunRunning => 'กำลังรัน';

  @override
  String get scheduleRunCompleted => 'เสร็จแล้ว';

  @override
  String get scheduleRunFailed => 'ล้มเหลว';

  @override
  String get scheduleNotFound =>
      'ไม่มีตารางเวลานี้ หรืออยู่ในสเปซที่คุณเปิดไม่ได้';

  @override
  String get improvementCampaignTitle => 'รันการประเมิน';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'แต่ละงานรัน $repetitions ครั้ง',
      one: 'แต่ละงานรัน 1 ครั้ง',
    );
    return '$_temp0 ด้วยสกิลปัจจุบันและการเปลี่ยนแปลงนี้ ใช้ไม่เกิน $budget คิดกับเวิร์กสเปซนี้';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'การประเมินจะรันชุดงานด้วยสกิลปัจจุบันและการเปลี่ยนแปลงนี้ โดยไม่เกินงบประมาณที่คุณตั้งไว้';

  @override
  String get improvementCampaignUnavailable =>
      'ตอนนี้เซิร์ฟเวอร์นี้รันการประเมินไม่ได้';

  @override
  String get improvementCampaignCorpus => 'ชุดงาน';

  @override
  String get improvementCampaignProvider => 'ผู้ให้บริการ';

  @override
  String get improvementCampaignModel => 'โมเดล';

  @override
  String get improvementCampaignRepetitions => 'จำนวนรันต่องาน';

  @override
  String get improvementCampaignBudget => 'งบประมาณ (ดอลลาร์)';

  @override
  String improvementCampaignRange(int max) {
    return '1 ถึง $max';
  }

  @override
  String get improvementCampaignStart => 'เริ่มการประเมิน';

  @override
  String get improvementRollbackTitle => 'ย้อนกลับการเปลี่ยนแปลงนี้ไหม';

  @override
  String get improvementRollbackBody =>
      'ข้อความที่ถูกแทนที่จะกลับมา ตราบใดที่ไม่มีใครเปลี่ยนแปลงตั้งแต่นั้น';

  @override
  String get improvementRollback => 'ย้อนกลับ';

  @override
  String get improvementRolledBackDone => 'ย้อนกลับแล้ว';

  @override
  String get improvementNeedsAdmin =>
      'มีเพียงผู้ดูแลเวิร์กสเปซเท่านั้นที่ตัดสินรายการนี้ได้ เพราะมีการเปลี่ยนสกิลหรือนโยบายทั้งเวิร์กสเปซ';

  @override
  String get improvementAdminDecides =>
      'ในฐานะผู้ดูแล คุณเป็นผู้ตัดสินรายการนี้ เพราะมีการเปลี่ยนสกิลหรือนโยบายทั้งเวิร์กสเปซ';

  @override
  String get improvementNeedsCampaign =>
      'รันการประเมินที่ผ่านก่อนจึงจะอนุมัติการเปลี่ยนแปลงสกิลนี้ได้';

  @override
  String get improvementsBackToList => 'การปรับปรุงทั้งหมด';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'อนุมัติ';

  @override
  String get improvementAcceptedDone => 'อนุมัติแล้ว';

  @override
  String get improvementReject => 'ปฏิเสธ';

  @override
  String get improvementRejectedDone => 'ปฏิเสธแล้ว';

  @override
  String get improvementRunEvaluation => 'รันการประเมิน';

  @override
  String get improvementSectionChange => 'สิ่งที่เปลี่ยน';

  @override
  String get improvementTarget => 'เป้าหมายการเปลี่ยนแปลง';

  @override
  String improvementScopeLine(String scope) {
    return 'มีผลกับ: $scope';
  }

  @override
  String get improvementNewText => 'ข้อความใหม่';

  @override
  String get improvementRemovedText => 'ข้อความที่ถูกลบ';

  @override
  String get improvementExpected => 'ผลที่คาดไว้';

  @override
  String get improvementSectionEvidence => 'หลักฐานและการตัดสินใจ';

  @override
  String get improvementNoEvidence => 'ไม่มีหลักฐานแนบ';

  @override
  String get improvementEvidenceRuns => 'การรัน';

  @override
  String get improvementEvidenceMessages => 'ข้อความ';

  @override
  String improvementOpenMessage(int index) {
    return 'ข้อความ $index';
  }

  @override
  String get improvementEvidenceChecks => 'ผลการตรวจสอบ';

  @override
  String get improvementEvaluation => 'การประเมิน';

  @override
  String get improvementCampaignNone => 'ยังไม่ได้ประเมิน';

  @override
  String get improvementCampaignRunning => 'กำลังประเมิน';

  @override
  String get improvementCampaignPassed =>
      'การประเมินผ่าน: รันครบทุกรายการ และการเปลี่ยนแปลงแก้ได้อย่างน้อยเท่ากับสกิลปัจจุบัน ซึ่งไม่ได้พิสูจน์ว่าดีกว่า อนุมัติได้';

  @override
  String get improvementCampaignFailed =>
      'การประเมินไม่ผ่าน หรือสกิลเปลี่ยนหลังจากวัดผลแล้ว รันใหม่อีกครั้ง หรือปฏิเสธการเปลี่ยนแปลงนี้';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status โดย $name เมื่อ $time';
  }

  @override
  String get improvementSomeone => 'ใครบางคน';

  @override
  String improvementExpires(String time) {
    return 'หมดอายุ $time หากไม่มีใครตัดสิน';
  }

  @override
  String get improvementOpenApplied => 'เปิดสิ่งที่ถูกเปลี่ยน';

  @override
  String get improvementsTitle => 'การปรับปรุง';

  @override
  String get improvementsSubtitle =>
      'การเปลี่ยนแปลงที่เอเจนต์เสนอให้หน่วยความจำ โน้ต นโยบาย และสกิลของตัวเอง';

  @override
  String get improvementsEmpty => 'ไม่มีข้อเสนอ';

  @override
  String get improvementsEmptyHint =>
      'เอเจนต์เสนอการปรับปรุงหลังรีวิวงานของตัวเอง เช่นด้วย /refine';

  @override
  String get improvementRowNeedsAdmin => 'ผู้ดูแลเป็นผู้ตัดสิน';

  @override
  String get improvementNotFound =>
      'ไม่มีข้อเสนอนี้ หรืออยู่ในสเปซที่คุณเปิดไม่ได้';

  @override
  String get dispatchSettingsTitle => 'ตารางเวลา';

  @override
  String get dispatchLimitsLabel => 'ขีดจำกัดตารางเวลา';

  @override
  String get dispatchLimitsSubtitle =>
      'จำนวนสูงสุดของตารางเวลาและการเฝ้าดูที่เอเจนต์ถือได้ และค่าเริ่มต้น';

  @override
  String dispatchLimitRange(int max) {
    return '1 ถึง $max';
  }

  @override
  String get dispatchLimitPerConversation => 'ต่อการสนทนา';

  @override
  String get dispatchLimitPerConversationHelp =>
      'ตารางเวลาที่ใช้งานอยู่หรือพักไว้ ที่การสนทนาหนึ่งถือได้';

  @override
  String get dispatchLimitPerWorkspace => 'ในเวิร์กสเปซ';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'ตารางเวลาที่ใช้งานอยู่หรือหยุดชั่วคราวทั้งหมดในเวิร์กสเปซ';

  @override
  String get dispatchLimitCostCap => 'เพดานค่าใช้จ่ายเริ่มต้น (ดอลลาร์)';

  @override
  String get dispatchLimitCostCapHelp =>
      'ตารางเวลาที่ไม่ได้ตั้งเพดานเองจะใช้ได้ไม่เกินเท่านี้ทั้งหมด';

  @override
  String get dispatchLimitZone => 'เขตเวลา';

  @override
  String get dispatchLimitZoneHelp =>
      'เขตเวลาที่ใช้อ่านตารางเวลาแบบ cron เมื่อไม่ได้ระบุ และเขตเวลาของสรุปรายวัน';

  @override
  String get dispatchUnattendedLabel => 'เมื่อไม่มีใครตอบ';

  @override
  String get dispatchUnattendedSubtitle =>
      'การรันที่เซิร์ฟเวอร์เริ่มจะรอบุคคลนานแค่ไหน และสรุปรายวันของสิ่งที่รออยู่ส่งเมื่อไร';

  @override
  String get dispatchUnattendedExpiry => 'คำขอรอได้ (ชั่วโมง)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'หลังจากนี้ การอนุมัติจะถือว่าถูกปฏิเสธ และคำถามจะถือว่าไม่ได้รับคำตอบ เป้าหมายที่ตั้งให้ตอบคำถามของตัวเองจะทำเช่นนั้นหลัง 10 นาที';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min ถึง $max ชั่วโมง';
  }

  @override
  String get dispatchDigestHour => 'สรุปรายวันเวลา (ชั่วโมง)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'ตาม $zone ซึ่งเป็นเขตเวลาด้านบน';
  }

  @override
  String get dispatchDigestHourRange => '0 ถึง 23';

  @override
  String get goalRecordCrumb => 'เป้าหมาย';

  @override
  String get goalNodeNeedsObjective => 'เขียนวัตถุประสงค์';

  @override
  String get goalNodeContractInvalid =>
      'นิยามมีช่องที่เกินขีดจำกัด จะยังไม่บันทึกจนกว่าจะแก้ไข';

  @override
  String get goalNodeBudget => 'งบประมาณ (ดอลลาร์)';

  @override
  String get goalNodeBudgetHelp =>
      'ค่าใช้จ่ายสูงสุดที่เป้าหมายนี้ใช้ได้ เมื่อหมดแล้ว เป้าหมายจะรอให้บุคคลดำเนินการ';

  @override
  String goalNodeBudgetRange(int max) {
    return 'จำเป็นต้องกรอก: มากกว่า 0 และไม่เกิน $max';
  }

  @override
  String get goalNodeMaxRuns => 'เพดานช่วง';

  @override
  String get goalNodeMaxRunsHelp =>
      'ไม่บังคับ จำนวนช่วง (การรันของเอเจนต์) สูงสุดที่เป้าหมายนี้ใช้ได้';

  @override
  String get goalNodeDeadline => 'กำหนดเวลา (ชั่วโมง)';

  @override
  String get goalNodeDeadlineHelp =>
      'ไม่บังคับ จำนวนชั่วโมงนับจากเมื่อขั้นตอนเริ่มเป้าหมาย';

  @override
  String goalNodeRange(int max) {
    return '1 ถึง $max หรือเว้นว่าง';
  }

  @override
  String get goalNodeContract => 'นิยาม';

  @override
  String get goalNodeContractHelp =>
      'นิยามของเสร็จแล้ว: เกณฑ์ที่ตัวตรวจจะตรวจ และคำสั่งที่ต้องผ่าน';

  @override
  String get nodeConfigObjective => 'วัตถุประสงค์';

  @override
  String pipelineRunGoalStep(String step) {
    return 'ขั้นตอน $step ดำเนินการตามเป้าหมาย';
  }

  @override
  String get pipelineRunOpenGoal => 'เปิดเป้าหมาย';

  @override
  String get pipelineRunHeldBudget =>
      'การรันนี้ถูกพักไว้: ถึงเพดานค่าใช้จ่ายแล้ว';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'การรันนี้ถูกพักไว้ ($reason)';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'ใช้ไป $spent จาก $cap เพิ่มเพดานแล้วการรันจะดำเนินต่อ';
  }

  @override
  String get pipelineRunRaiseCap => 'เพิ่มเพดาน';

  @override
  String get pipelineRunRaiseCapTitle => 'เพิ่มเพดานค่าใช้จ่ายของการรัน';

  @override
  String get pipelineRunCapRaised => 'เพิ่มเพดานแล้ว การรันจะดำเนินต่อในไม่ช้า';

  @override
  String get goalLaunchChecks => 'การตรวจสอบ';

  @override
  String get goalLaunchChecksHelp =>
      'คำสั่งที่ต้องผ่านก่อนเป้าหมายจะจบได้ ไม่บังคับ';

  @override
  String get goalLaunchFresh => 'เริ่มแต่ละช่วงใหม่';

  @override
  String get goalLaunchFreshHelp =>
      'แต่ละการรันจะเริ่มโดยไม่มีประวัติการสนทนา ใช้เฉพาะเป้าหมายและโน้ตของมัน';

  @override
  String get goalLaunchAssume => 'ตอบคำถามของตัวเองเมื่อไม่มีใครตอบ';

  @override
  String get goalLaunchAssumeHelp =>
      'หลังผ่านไป 10 นาทีโดยไม่มีคำตอบ เอเจนต์จะระบุสมมติฐานของตัวเองแล้วทำต่อ หากเงื่อนไขการหยุดอนุญาต';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'ทำต่อเมื่อ $time หลังขีดจำกัดการใช้งานของ $provider';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'ยกเลิกเมื่อ $time ไม่ได้ทำต่อหลังขีดจำกัดการใช้งานของ $provider';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'หมดอายุเมื่อ $time โดยไม่ได้ทำต่อหลังขีดจำกัดการใช้งานของ $provider';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'ไม่ได้ทำต่อหลังขีดจำกัดการใช้งานของ $provider ($time)';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'คำสั่ง /$command ถูกปฏิเสธ';
  }

  @override
  String get improvementRefusalQueued =>
      'การรีวิวการสนทนานี้กำลังรอให้รันอยู่แล้ว';

  @override
  String get workRefusalWakeQueueFull =>
      'มีการปลุกรออยู่ที่นี่มากเกินไปแล้ว ลองอีกครั้งเมื่อการปลุกบางรายการทำงานแล้ว';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person เพิ่มเพดานการใช้จ่ายของการรันจาก $oldCap เป็น $newCap';
  }

  @override
  String get workFeedPersonUnknown => 'บุคคลหนึ่ง';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'การเปลี่ยนแปลงที่ได้รับอนุมัติของสกิล $skill ทำให้เสร็จไม่ได้ เพราะสกิลเปลี่ยนไปในระหว่างนั้น ข้อเสนอถูกย้อนกลับแล้ว';
  }

  @override
  String get workFeedOpenImprovement => 'เปิดข้อเสนอการปรับปรุง';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count ข้อความถูกพักไว้ที่ขีดจำกัดการใช้งาน',
      one: 'มี 1 ข้อความถูกพักไว้ที่ขีดจำกัดการใช้งาน',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'ข้อความเหล่านี้จะถูกส่งเมื่อบุคคลที่รันทำงานให้กดทำต่อ หากไม่ได้ทำต่อภายใน 7 วันหลังการรีเซ็ต ข้อความจะถูกพักไว้ให้บุคคลนั้น';

  @override
  String get wakeKindRuleFolded =>
      'มีเหตุการณ์ของการเฝ้าดูเดียวกันที่มาทีหลังมาแทนที่';

  @override
  String goalCardWaitingNext(String time) {
    return 'รอสิ่งที่ตั้งไว้ · จะตรวจอีกครั้งภายใน $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'กรอกไม่เกิน $max';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'เพดานตอนนี้คือ $cap';
  }

  @override
  String get scheduleWakeReasonSchedule => 'ตามกำหนดเวลา';

  @override
  String get scheduleWakeReasonWatch => 'การเฝ้าดู';

  @override
  String get scheduleWakeReasonLimitReset => 'หลังขีดจำกัดการใช้งานรีเซ็ต';

  @override
  String get scheduleWakeStatePending => 'กำลังรอ';

  @override
  String get scheduleWakeStateHeld => 'พักไว้';

  @override
  String get scheduleWakeStateClaimed => 'กำลังเริ่ม';

  @override
  String get scheduleWakeStateDelivered => 'ส่งแล้ว';

  @override
  String get scheduleWakeStateSkipped => 'ข้ามแล้ว';

  @override
  String get scheduleWakeStateExpired => 'หมดอายุ';

  @override
  String get scheduleWakeStateCancelled => 'ยกเลิกแล้ว';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'exit $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count เหตุการณ์',
      one: 'มี 1 เหตุการณ์',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'ยังไม่มีการปลุก';

  @override
  String get scheduleWakesOlder => 'แสดงรายการเก่ากว่า';

  @override
  String get improvementCandidateStaged =>
      'สกิลที่เสนอถูกเก็บเป็นรีวิชันแยก การประเมินไม่เปลี่ยนสกิลที่ใช้งานอยู่ สกิลจะเปลี่ยนก็ต่อเมื่อข้อเสนอได้รับการอนุมัติ';

  @override
  String goalNextWaitingFallback(String time) {
    return 'จะดำเนินการต่อเมื่อสิ่งที่รออยู่มาถึง หรือจะตรวจอีกครั้งเวลา $time หากไม่มีอะไรมา';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'ข้อความที่การหยุดชั่วคราวเพราะขีดจำกัดการใช้งานพักไว้ จะส่งเองไม่ได้ขณะที่รออยู่';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'ข้อความที่การหยุดชั่วคราวเพราะขีดจำกัดการใช้งานพักไว้ จะส่งเองไม่ได้ขณะที่รออยู่ ขีดจำกัดรีเซ็ตเวลา $time';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'ขีดจำกัดการใช้งานจะรีเซ็ตเวลา $time ข้อความเหล่านี้จะถูกส่งเมื่อบุคคลที่รันทำงานให้กดทำต่อ';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'จาก $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'จากคนอื่น';

  @override
  String get heldSteeringOnlyWriterSends =>
      'มีเพียงบุคคลที่เขียนข้อความที่พักไว้เท่านั้นที่ส่งได้';

  @override
  String get steeringRefusalNotYours =>
      'ข้อความที่พักไว้เหล่านี้เป็นของคนอื่น มีเพียงบุคคลที่เขียนข้อความนั้นเท่านั้นที่ส่งได้';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'จาก $pairedRuns การรันคู่',
      one: 'จาก 1 การรันคู่',
    );
    return '$_temp0 การเปลี่ยนแปลงแก้ได้ $candidateSolved และสกิลปัจจุบันแก้ได้ $baselineSolved';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count งานที่ได้ผลแย่ลงเพราะการเปลี่ยนแปลงนี้',
      one: 'มี 1 งานที่ได้ผลแย่ลงเพราะการเปลี่ยนแปลงนี้',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count งานที่มีค่าใช้จ่ายสูงขึ้นเพราะการเปลี่ยนแปลงนี้',
      one: 'มี 1 งานที่มีค่าใช้จ่ายสูงขึ้นเพราะการเปลี่ยนแปลงนี้',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count การรันของการเปลี่ยนแปลงนี้พบข้อผิดพลาดของฮาร์เนส',
      one: 'มี 1 การรันของการเปลี่ยนแปลงนี้พบข้อผิดพลาดของฮาร์เนส',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete => 'การประเมินไม่ได้รันครบ';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'หมดอายุ $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person หยุดชั่วคราวตารางเวลาของเอเจนต์ในการสนทนานี้.',
      'other': '$person หยุดชั่วคราวตารางเวลาของ $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'เฉพาะบุคคลที่เริ่มการรันไปป์ไลน์เท่านั้นที่อนุมัติการเสร็จสิ้นของเป้าหมายนี้ได้';

  @override
  String get goalCardObjective => 'วัตถุประสงค์';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent จาก $cap นับรวมทุกตารางเวลาในห่วงโซ่';
  }

  @override
  String get ccLoading => 'กำลังโหลด';

  @override
  String get ccProgress => 'ความคืบหน้า';

  @override
  String get ccBreadcrumb => 'เส้นทางการนำทาง';

  @override
  String get ccDialog => 'กล่องโต้ตอบ';

  @override
  String get ccResize => 'ปรับขนาด';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (ยังไม่ได้ตรวจสอบ)';
  }

  @override
  String prRowSelect(String title) {
    return 'เลือก $title';
  }

  @override
  String get prTableSelectAll => 'เลือก Pull request ทั้งหมด';

  @override
  String get generalSectionWakes => 'การปลุก';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การปลุก',
      one: '1 การปลุก',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ค้างอยู่',
      one: '1 ค้างอยู่',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'ปลุกโดย $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อค้นพบ',
      one: '1 ข้อค้นพบ',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บั๊ก',
      one: '1 บั๊ก',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return 'เปิดอยู่ $count';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status โดย $actor';
  }

  @override
  String get documents => 'เอกสาร';

  @override
  String get documentsRecent => 'ล่าสุด';

  @override
  String get documentsMine => 'เอกสารของฉัน';

  @override
  String get documentsSharedWithMe => 'แชร์กับฉัน';

  @override
  String get documentsRecentlyDeleted => 'ที่เพิ่งลบ';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'เอกสารใหม่';

  @override
  String get documentsNewCanvas => 'แคนวาสใหม่';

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
  String get documentsPinned => 'ปักหมุดแล้ว';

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
  String get documentShare => 'แชร์';

  @override
  String get documentShareMenu => 'แชร์…';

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
  String get documentDelete => 'ลบ';

  @override
  String get documentRestore => 'กู้คืน';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'แก้ไข';

  @override
  String get documentEditorSplit => 'แบ่งหน้าจอ';

  @override
  String get documentEditorPreview => 'ตัวอย่าง';

  @override
  String get documentSaving => 'กำลังบันทึก…';

  @override
  String get documentSaved => 'บันทึกแล้ว';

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
  String get documentCanvasToolSelect => 'เลือก';

  @override
  String get documentCanvasToolHand => 'มือ';

  @override
  String get documentCanvasToolDraw => 'วาด';

  @override
  String get documentCanvasToolEraser => 'ยางลบ';

  @override
  String get documentCanvasToolArrow => 'ลูกศร';

  @override
  String get documentCanvasToolText => 'ข้อความ';

  @override
  String get documentCanvasToolRectangle => 'สี่เหลี่ยมผืนผ้า';

  @override
  String get documentCanvasToolEllipse => 'วงรี';

  @override
  String get documentCanvasToolDiamond => 'สี่เหลี่ยมข้าวหลามตัด';

  @override
  String get documentCanvasToolLine => 'เส้นตรง';

  @override
  String get documentCanvasToolLaser => 'เลเซอร์พอยน์เตอร์';

  @override
  String get documentCanvasToolFill => 'การเติม';

  @override
  String get documentCanvasToolEmbed => 'การฝัง';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name มีขนาดใหญ่เกินไป ผืนผ้าใบรองรับไฟล์ได้สูงสุด $megabytes MB';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังอัปโหลด $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อัปโหลดแล้ว $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent จาก $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'รอคิว';

  @override
  String get documentCanvasUploadPaused => 'หยุดชั่วคราว';

  @override
  String get documentCanvasUploadPause => 'หยุดการอัปโหลดชั่วคราว';

  @override
  String get documentCanvasUploadResume => 'อัปโหลดต่อ';

  @override
  String get documentCanvasUploadCancel => 'ยกเลิกการอัปโหลด';

  @override
  String get documentCanvasToolLock => 'คงเครื่องมือไว้หลังวาด';

  @override
  String get documentCanvasMoreTools => 'เครื่องมือเพิ่มเติม';

  @override
  String get documentCanvasMoreActions => 'การดำเนินการเพิ่มเติม';

  @override
  String get documentCanvasStyle => 'สไตล์';

  @override
  String get documentCanvasOrder => 'ลำดับชั้น';

  @override
  String get documentCanvasBringToFront => 'นำไปไว้ด้านหน้าสุด';

  @override
  String get documentCanvasBringForward => 'เลื่อนขึ้นหนึ่งชั้น';

  @override
  String get documentCanvasSendBackward => 'เลื่อนลงหนึ่งชั้น';

  @override
  String get documentCanvasSendToBack => 'นำไปไว้ด้านหลังสุด';

  @override
  String get documentCanvasAlign => 'จัดแนว';

  @override
  String get documentCanvasAlignLeft => 'จัดชิดซ้าย';

  @override
  String get documentCanvasAlignCenterHorizontal => 'จัดกึ่งกลางแนวนอน';

  @override
  String get documentCanvasAlignRight => 'จัดชิดขวา';

  @override
  String get documentCanvasAlignTop => 'จัดชิดบน';

  @override
  String get documentCanvasAlignCenterVertical => 'จัดกึ่งกลางแนวตั้ง';

  @override
  String get documentCanvasAlignBottom => 'จัดชิดล่าง';

  @override
  String get documentCanvasDistributeHorizontal => 'กระจายแนวนอน';

  @override
  String get documentCanvasDistributeVertical => 'กระจายแนวตั้ง';

  @override
  String get documentCanvasGroup => 'จัดกลุ่ม';

  @override
  String get documentCanvasUngroup => 'ยกเลิกการจัดกลุ่ม';

  @override
  String get documentCanvasLink => 'ลิงก์';

  @override
  String get documentCanvasLock => 'ล็อก';

  @override
  String get documentCanvasUnlock => 'ปลดล็อก';

  @override
  String get documentCanvasStrokeColor => 'สีเส้น';

  @override
  String get documentCanvasBackgroundColor => 'สีพื้นหลัง';

  @override
  String get documentCanvasColorTransparent => 'โปร่งใส';

  @override
  String get documentCanvasOpacity => 'ความทึบ';

  @override
  String get documentCanvasSolid => 'ทึบ';

  @override
  String get documentCanvasStrokeWidth => 'ความหนาเส้น';

  @override
  String get documentCanvasWidthThin => 'บาง';

  @override
  String get documentCanvasWidthMedium => 'กลาง';

  @override
  String get documentCanvasWidthBold => 'หนา';

  @override
  String get documentCanvasWidthExtraBold => 'หนาพิเศษ';

  @override
  String get documentCanvasStrokeStyle => 'รูปแบบเส้น';

  @override
  String get documentCanvasStrokeDashed => 'เส้นประ';

  @override
  String get documentCanvasStrokeDotted => 'เส้นจุด';

  @override
  String get documentCanvasEdges => 'มุม';

  @override
  String get documentCanvasSharp => 'คม';

  @override
  String get documentCanvasRound => 'มน';

  @override
  String get documentCanvasArrowType => 'ประเภทลูกศร';

  @override
  String get documentCanvasArrowSharpElbow => 'ข้อศอกคม';

  @override
  String get documentCanvasArrowheadStart => 'หัวลูกศรเริ่มต้น';

  @override
  String get documentCanvasArrowheadEnd => 'หัวลูกศรสิ้นสุด';

  @override
  String get documentCanvasArrowheadNone => 'ไม่มี';

  @override
  String get documentCanvasArrowheadBar => 'แถบ';

  @override
  String get documentCanvasArrowheadDot => 'จุด';

  @override
  String get documentCanvasArrowheadTriangle => 'สามเหลี่ยม';

  @override
  String get documentCanvasFont => 'แบบอักษร';

  @override
  String get documentCanvasFontNormal => 'ปกติ';

  @override
  String get documentCanvasFontCode => 'โค้ด';

  @override
  String get documentCanvasFontSize => 'ขนาดตัวอักษร';

  @override
  String get documentCanvasSizeSmall => 'เล็ก';

  @override
  String get documentCanvasSizeMedium => 'กลาง';

  @override
  String get documentCanvasSizeLarge => 'ใหญ่';

  @override
  String get documentCanvasSizeExtraLarge => 'ใหญ่พิเศษ';

  @override
  String get documentCanvasTextAlign => 'การจัดข้อความ';

  @override
  String get documentCanvasTextAlignCenter => 'จัดกึ่งกลาง';

  @override
  String get documentCanvasTextAlignMiddle => 'จัดกึ่งกลางแนวตั้ง';

  @override
  String get documentCanvasLinkEdit => 'แก้ไขลิงก์';

  @override
  String get documentCanvasFindHint => 'ค้นหาบนผืนผ้าใบ';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current จาก $total';
  }

  @override
  String get documentCanvasFindNoResults => 'ไม่พบผลลัพธ์';

  @override
  String get documentCanvasFindPrevious => 'รายการก่อนหน้า';

  @override
  String get documentCanvasFindNext => 'รายการถัดไป';

  @override
  String get documentCanvasMinimap => 'แผนที่ย่อ';

  @override
  String get documentCanvasMinimapShow => 'แสดงแผนที่ย่อ';

  @override
  String get documentCanvasMinimapHide => 'ซ่อนแผนที่ย่อ';

  @override
  String get documentCanvasExitZenMode => 'ออกจากโหมด Zen';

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
  String get documentRoleOwner => 'เจ้าของ';

  @override
  String get documentRoleEditor => 'ผู้แก้ไข';

  @override
  String get documentRoleViewer => 'ผู้ดู';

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
      'เอกสารนี้ถูกเปลี่ยนแปลงที่อื่นระหว่างที่คุณกำลังแก้ไข เลือกเวอร์ชันที่ต้องการเก็บไว้';

  @override
  String get documentConflictKeepMine => 'เก็บเวอร์ชันของฉัน';

  @override
  String get documentConflictLoadLatest => 'โหลดเวอร์ชันล่าสุด';

  @override
  String get documentSaveFailed => 'ยังไม่ได้บันทึก';

  @override
  String documentBlockHeading(int level) {
    return 'หัวข้อ $level';
  }

  @override
  String get documentBlockCallout => 'กล่องข้อความเด่น';

  @override
  String get documentImagesFileType => 'ภาพ';

  @override
  String get documentIconFileText => 'เอกสาร';

  @override
  String get documentIconWorkflow => 'โฟลว์';

  @override
  String get documentIconRocket => 'เปิดตัว';

  @override
  String get documentIconLayers => 'สถาปัตยกรรม';

  @override
  String get documentIconCode => 'โค้ด';

  @override
  String get documentIconTerminal => 'เทอร์มินัล';

  @override
  String get documentIconCpu => 'การประมวลผล';

  @override
  String get documentIconNetwork => 'เครือข่าย';

  @override
  String get documentIconBug => 'บั๊ก';

  @override
  String get documentIconShield => 'ความปลอดภัย';

  @override
  String get documentIconKeyRound => 'กุญแจ';

  @override
  String get documentIconCompass => 'โรดแมป';

  @override
  String get documentIconBookMarked => 'คู่มือ';

  @override
  String get documentIconNotebookText => 'บันทึก';

  @override
  String get documentIconLightbulb => 'ไอเดีย';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'เอเจนต์';

  @override
  String get documentIconTarget => 'เป้าหมาย';

  @override
  String get documentIconFlag => 'เหตุการณ์สำคัญ';

  @override
  String get documentIconFlame => 'มาแรง';

  @override
  String get documentIconTrophy => 'ชนะ';

  @override
  String get documentIconUsers => 'ทีม';

  @override
  String get documentIconFolder => 'คอลเลกชัน';

  @override
  String get documentIconGlobe => 'สาธารณะ';

  @override
  String get triggerEventReviewBecameStale => 'การตรวจสอบล้าสมัย';

  @override
  String get triggerReviewBecameStaleHelp =>
      'คอมมิตใหม่ทำให้การตรวจสอบ PR ที่ใช้งานอยู่ไม่เป็นปัจจุบัน';

  @override
  String get reviewSeverityCritical => 'วิกฤต';

  @override
  String get reviewSeverityMajor => 'สำคัญ';

  @override
  String get reviewSeverityMinor => 'เล็กน้อย';

  @override
  String get reviewSeverityTrivial => 'ปลีกย่อย';

  @override
  String get reviewSeverityInfo => 'ข้อมูล';

  @override
  String get reviewVerdictShip => 'อนุมัติ';

  @override
  String get reviewVerdictHold => 'รอดำเนินการ';

  @override
  String get reviewVerdictBlock => 'บล็อก';

  @override
  String get reviewSuggestedChange => 'การแก้ไขที่แนะนำ';

  @override
  String get reviewFilters => 'ตัวกรอง';

  @override
  String get reviewClearFilters => 'ล้าง';

  @override
  String get reviewFindingReply => 'ตอบกลับ';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'ฟีเจอร์ที่ลองใช้ได้ก่อนพัฒนาเสร็จ แต่ละรายการบอกว่างานของคุณจะเป็นอย่างไรเมื่อปิดอยู่';

  @override
  String get settingsLabsEmptyTitle => 'ยังไม่มีอะไรให้ลองตอนนี้';

  @override
  String get settingsLabsEmptyDescription =>
      'ฟีเจอร์ที่ยังอยู่ในช่วงทดสอบจะปรากฏที่นี่พร้อมสวิตช์ของตัวเอง ทุกอย่างในเวอร์ชันนี้เปิดให้ทุกคนใช้อยู่แล้ว';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'การบำรุงรักษา';

  @override
  String get settingsMaintenanceDescription =>
      'การวินิจฉัยและความเป็นส่วนตัว การสำรองข้อมูล และบิลด์ที่เซิร์ฟเวอร์นี้ทำงานอยู่';

  @override
  String settingsChangedCount(int count) {
    return 'เปลี่ยนแล้ว $count รายการ';
  }

  @override
  String get settingsRestoreDeviceDefaults => 'คืนค่าเริ่มต้นของอุปกรณ์';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'คืนค่าเริ่มต้นของอุปกรณ์ใช่หรือไม่?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'คืนค่าเริ่มต้น';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'การตั้งค่าทั้งหมดในหน้านี้เป็นค่าเริ่มต้นอยู่แล้ว';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'การแซนด์บ็อกซ์จะกลับมาเปิดใช้งาน โดยเลือกกลไกให้อัตโนมัติ คอมพิวเตอร์จะไม่หลับขณะเอเจนต์ทำงาน และการบันทึกล็อกจะปิด การรายงานความขัดข้องและการแชร์ diff คงตามที่คุณตั้งไว้ มีเพียงอุปกรณ์นี้ที่เปลี่ยน';

  @override
  String get desktopRestoreDefaultsMessage =>
      'ไอคอนถาดระบบจะแสดงอีกครั้ง การปิดหน้าต่างจะให้แอปทำงานต่อ และการเปิดตอนล็อกอินจะเปิดหน้าต่าง การเปิดแอปตอนล็อกอินไม่เปลี่ยน มีเพียงอุปกรณ์นี้ที่เปลี่ยน';

  @override
  String get settingsDesktopAppOnly => 'ใช้ได้ในแอปเดสก์ท็อปเท่านั้น';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'ติดตั้ง libmpv บนคอมพิวเตอร์เครื่องนี้แล้วเปิดแอปใหม่ เพื่อเลือกว่าเสียงจะเล่นที่ไหน';

  @override
  String get settingsUpdatesComeWithSite =>
      'เบราว์เซอร์ใช้เวอร์ชันที่เว็บไซต์นี้ให้บริการ การอัปเดตจึงมาถึงเมื่อเว็บไซต์ได้รับการอัปเดต';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'การบล็อกเนื้อหาใช้ได้ในตัวอ่านในตัวของแอปเดสก์ท็อป';

  @override
  String get newsfeedReaderUnavailableHere =>
      'ตัวอ่านในแอปไม่พร้อมใช้งานที่นี่ บทความจะเปิดในเบราว์เซอร์ของคุณ';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'เปิดการบล็อกโฆษณาและตัวติดตามเพื่อใช้รายการตัวกรอง';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'เปิดการบล็อกโฆษณาและตัวติดตามเพื่อเลือกเว็บไซต์ที่เชื่อถือ';

  @override
  String get notificationsOffSoundReason => 'เปิดการแจ้งเตือนเพื่อเลือกเสียง';

  @override
  String get notificationsOffScheduleReason =>
      'เปิดการแจ้งเตือนเพื่อตั้งเวลาการแจ้งเตือน';

  @override
  String get notificationsOffEventsReason =>
      'เปิดการแจ้งเตือนเพื่อเลือกว่าเหตุการณ์ใดจะแจ้งเตือนคุณ';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return 'ปิดเสียง $muted จาก $total ที่เก็บ';
  }

  @override
  String get notificationsQuietHoursWindow => 'ช่วงเวลา';

  @override
  String get notificationsQuietHoursWindowHint =>
      'เวลาเริ่มและเวลาสิ้นสุด ในรูปแบบ 24 ชั่วโมง';

  @override
  String get settingsMembersInviteAdminOnly =>
      'มีเพียงผู้ดูแลพื้นที่ทำงานเท่านั้นที่เชิญสมาชิกได้';

  @override
  String get accountPoolNeedsSecondAccount =>
      'เพิ่มบัญชีที่สองเพื่อตั้งค่าการหมุนเวียน';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'เปิดการแซนด์บ็อกซ์เพื่อเลือกกลไก';

  @override
  String get settingsPreviewSampleHeading => 'Pull request พร้อมให้รีวิว';

  @override
  String get settingsPreviewSampleBody =>
      'เอเจนต์สองตัวทำงานเสร็จแล้ว และทุกการตรวจสอบผ่านหมด';

  @override
  String get settingsPreviewSampleCaption => 'กำลังรอผู้รีวิวหนึ่งคน';

  @override
  String get settingsSearchHint => 'ค้นหาการตั้งค่า';

  @override
  String settingsSearchNoResults(String query) {
    return 'ไม่พบการตั้งค่าที่ตรงกับ “$query”';
  }

  @override
  String get settingsSearchClear => 'ล้างการค้นหา';

  @override
  String get scmMenuPull => 'ดึง';

  @override
  String get scmMenuPush => 'พุช';

  @override
  String get scmMenuFetch => 'ดึงข้อมูล';

  @override
  String get scmMenuCommitStaged => 'คอมมิตที่สเตจไว้';

  @override
  String get scmMenuCommitAll => 'คอมมิตทั้งหมด';

  @override
  String get scmMenuUndoLastCommit => 'ย้อนการคอมมิตล่าสุด';

  @override
  String get scmMenuAmend => 'แก้ไขคอมมิตล่าสุด';

  @override
  String get scmMenuAmendStaged => 'แก้ไขคอมมิตล่าสุดด้วยที่สเตจไว้';

  @override
  String get scmMenuAmendAll => 'แก้ไขคอมมิตล่าสุดด้วยการเปลี่ยนแปลงทั้งหมด';

  @override
  String get scmMenuCopyPatch => 'คัดลอกเป็นแพตช์';

  @override
  String get scmMenuPullPush => 'ดึงและพุช';

  @override
  String get scmMenuSync => 'ซิงค์';

  @override
  String get scmMenuPullRebase => 'ดึง (rebase)';

  @override
  String get scmMenuFetchPrune => 'ดึงข้อมูล (prune)';

  @override
  String get scmMenuBranch => 'สาขา';

  @override
  String get scmMenuMerge => 'รวมสาขา…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'สร้าง…';

  @override
  String get scmMenuRename => 'เปลี่ยนชื่อ…';

  @override
  String get scmMenuDelete => 'ลบ…';

  @override
  String get scmMenuDeleteRemote => 'ลบบนระยะไกล…';

  @override
  String get scmMenuStash => 'สแตช';

  @override
  String get scmMenuStashUntracked => 'สแตช (รวมไฟล์ที่ไม่ได้ติดตาม)';

  @override
  String get scmMenuStashStaged => 'สแตชที่สเตจไว้';

  @override
  String get scmMenuStashApplyLatest => 'นำสแตชล่าสุดมาใช้';

  @override
  String get scmMenuStashApply => 'นำมาใช้…';

  @override
  String get scmMenuStashPopLatest => 'ป็อปสแตชล่าสุด';

  @override
  String get scmMenuStashPop => 'ป็อป…';

  @override
  String get scmMenuStashDrop => 'ทิ้ง…';

  @override
  String get scmMenuStashDropAll => 'ทิ้งทั้งหมด…';

  @override
  String get scmPickMergeBranch => 'เลือกสาขาที่จะรวม';

  @override
  String get scmPickRebaseBranch => 'เลือกสาขาที่จะ rebase ไปยัง';

  @override
  String get scmRenameBranchTitle => 'เปลี่ยนชื่อสาขา';

  @override
  String get scmPickDeleteBranch => 'เลือกสาขาที่จะลบ';

  @override
  String get scmPickDeleteRemoteBranch => 'เลือกสาขาระยะไกลที่จะลบ';

  @override
  String get scmCreateTagTitle => 'สร้างแท็ก';

  @override
  String get scmTagName => 'ชื่อแท็ก';

  @override
  String get scmTagMessage => 'ข้อความ (ไม่บังคับ)';

  @override
  String get scmPickDeleteTag => 'เลือกแท็กที่จะลบ';

  @override
  String get scmPickDeleteRemoteTag => 'เลือกแท็กที่จะลบบนระยะไกล';

  @override
  String get scmPickStashApply => 'เลือกสแตชที่จะนำมาใช้';

  @override
  String get scmPickStashPop => 'เลือกสแตชที่จะป็อป';

  @override
  String get scmPickStashDrop => 'เลือกสแตชที่จะทิ้ง';

  @override
  String get scmNoStashes => 'ไม่มีสแตช';

  @override
  String get scmNothingToPick => 'ไม่มีรายการให้เลือก';

  @override
  String get scmDeleteUnmergedTitle => 'ลบสาขาที่ยังไม่ได้รวมหรือไม่?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ มีคอมมิตที่ไม่อยู่ในสาขาอื่นเลย การลบจะทำให้คอมมิตเหล่านั้นหายไป';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'ลบสาขาบนระยะไกลหรือไม่?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ จะถูกลบออกจากระยะไกลสำหรับทุกคน';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'ลบแท็กบนระยะไกลหรือไม่?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ จะถูกลบออกจากระยะไกลสำหรับทุกคน';
  }

  @override
  String get scmDropStashTitle => 'ทิ้งสแตชหรือไม่?';

  @override
  String get scmDropStashBody => 'การเปลี่ยนแปลงในสแตชนี้จะหายไป';

  @override
  String get scmDropAllStashesTitle => 'ทิ้งสแตชทั้งหมดหรือไม่?';

  @override
  String get scmDropAllStashesBody =>
      'การเปลี่ยนแปลงในสแตชทุกรายการของเช็คเอาต์นี้จะหายไป';

  @override
  String get scmDrop => 'ทิ้ง';

  @override
  String get scmPulled => 'ดึงแล้ว';

  @override
  String get scmUpToDate => 'อัปเดตล่าสุดแล้ว';

  @override
  String get scmPullFailed => 'ดึงไม่สำเร็จ';

  @override
  String get scmFetched => 'ดึงข้อมูลแล้ว';

  @override
  String get scmCommitUndone => 'ย้อนการคอมมิตล่าสุดแล้ว';

  @override
  String scmMerged(String ref) {
    return 'รวม ⁨$ref⁩ แล้ว';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebase ไปยัง ⁨$ref⁩ แล้ว';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'เปลี่ยนชื่อเป็น ⁨$branch⁩ แล้ว';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'ลบ ⁨$branch⁩ แล้ว';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'ลบ ⁨$branch⁩ บนระยะไกลแล้ว';
  }

  @override
  String scmTagCreated(String tag) {
    return 'สร้างแท็ก ⁨$tag⁩ แล้ว';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'ลบแท็ก ⁨$tag⁩ แล้ว';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'ลบแท็ก ⁨$tag⁩ บนระยะไกลแล้ว';
  }

  @override
  String get scmStashed => 'สแตชแล้ว';

  @override
  String get scmStashApplied => 'นำสแตชมาใช้แล้ว';

  @override
  String get scmStashDropped => 'ทิ้งสแตชแล้ว';

  @override
  String get scmStashesDropped => 'ทิ้งสแตชทั้งหมดแล้ว';

  @override
  String get scmStashConflict =>
      'นำมาใช้แล้วแต่มีความขัดแย้ง แก้ไขในไฟล์ สแตชยังคงอยู่';

  @override
  String get scmCommitMessageNeeded => 'กรุณาใส่ข้อความคอมมิตก่อน';

  @override
  String get scmNoPatch => 'ไม่มีการเปลี่ยนแปลงให้คัดลอก';

  @override
  String get scmActionFailed => 'Git ไม่สามารถทำการนั้นได้';

  @override
  String get scmRefusalNoWorktree => 'พื้นที่นี้ไม่มีเช็คเอาต์ของที่เก็บ';

  @override
  String get scmRefusalDetached => 'เช็คเอาต์สาขาก่อน';

  @override
  String get scmRefusalInvalidName => 'ชื่อนั้นไม่ถูกต้อง';

  @override
  String get scmRefusalUnknownRef => 'ไม่มีอยู่แล้ว';

  @override
  String get scmRefusalExists => 'ชื่อนั้นถูกใช้ไปแล้ว';

  @override
  String get scmRefusalDirty => 'คอมมิตหรือทิ้งการเปลี่ยนแปลงก่อน';

  @override
  String get scmRefusalConflict =>
      'จะเกิดความขัดแย้ง จึงไม่มีการเปลี่ยนแปลงใด ๆ';

  @override
  String get scmRefusalNothingToUndo => 'ไม่มีคอมมิตก่อนหน้าให้ย้อนกลับไป';

  @override
  String get scmRefusalCurrentBranch => 'สลับไปยังสาขาอื่นก่อน';

  @override
  String get scmRefusalNotMerged => 'สาขานี้มีคอมมิตที่ยังไม่ได้รวม';

  @override
  String get scmRefusalDefaultBranch => 'ลบสาขาหลักจากที่นี่ไม่ได้';

  @override
  String get scmRefusalStackLayer => 'สาขานี้เป็นส่วนหนึ่งของสแตก';

  @override
  String get scmRefusalNothingToStash => 'ไม่มีการเปลี่ยนแปลงให้สแตช';

  @override
  String get scmRefusalSharedStash => 'ไม่สามารถใช้สแตชในเช็คเอาต์นี้ได้';

  @override
  String get scmRefusalTooLarge => 'การเปลี่ยนแปลงใหญ่เกินไปที่จะคัดลอก';
}
