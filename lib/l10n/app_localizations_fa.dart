// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'اکنون ارسال نشد: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'پاسخ شما تحویل داده نشد. ممکن است قبلاً پاسخ داده شده باشد یا عامل دیگر منتظر نباشد.';

  @override
  String get succeeded => 'موفق';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'تلاش مجدد ⁨#$number⁩ · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'در حال شروع · $time';
  }

  @override
  String get agentActivityFollowingLive => 'دنبال‌کردن فعالیت زنده';

  @override
  String get agentActivityJumpToLatest => 'پرش به آخرین';

  @override
  String get agentActivityLoadFailed => 'بارگذاری فعالیت این اجرا ممکن نشد';

  @override
  String get agentActivityNotRecorded => 'هیچ فعالیتی برای این اجرا ثبت نشد';

  @override
  String get agentActivityNotRecordedHint =>
      'اجراهایی که پیش از فعال‌شدن ثبت فعالیت تمام شده‌اند خط زمانی ندارند.';

  @override
  String get agentActivityRunUnavailable => 'این اجرا دیگر در دسترس نیست';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'زیرعامل $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'ثبت فعالیت روی سرور متصل در دسترس نیست';

  @override
  String get agentActivityUnsupportedHint =>
      'برنامه را از نو راه‌اندازی کنید تا آخرین ساخت سرور را بردارد.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'سرور متصل را به‌روزرسانی کنید و فرآیند ⁨cc_server⁩ آن را دوباره راه‌اندازی کنید.';

  @override
  String get agentActivityWaiting => 'در انتظار فعالیت…';

  @override
  String get created => 'ایجاد شد';

  @override
  String dictationStart(String shortcut) {
    return 'شروع دیکته ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'توقف دیکته ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'نگه دارید تا صحبت کنید ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'رها کنید برای توقف';

  @override
  String get dictationFinalizing => 'در حال نهایی‌سازی…';

  @override
  String get dictationListening => 'در حال شنیدن…';

  @override
  String get dictationUnavailable =>
      'دیکته به یک مدل صوتی روی میزبان سرور نیاز دارد. آن را در تنظیمات صدا راه‌اندازی کنید.';

  @override
  String get dictationFailedToStart => 'شروع دیکته ممکن نشد';

  @override
  String get dictationHoldToTalkTitle => 'نگه دارید تا صحبت کنید';

  @override
  String get dictationHoldToTalkDescription =>
      'دکمه میکروفون یا میانبر را نگه دارید تا دیکته کنید و رها کنید تا متوقف شود. وقتی خاموش است، یک‌بار فشار دهید تا شروع شود و دوباره فشار دهید تا متوقف شود.';

  @override
  String get focusConversation => 'تمرکز روی گفتگو';

  @override
  String get ideAgentActivity => 'فعالیت عامل';

  @override
  String get keybindingPushToTalk => 'فشار دهید تا صحبت کنید';

  @override
  String get agentPermissions => 'مجوزهای عامل';

  @override
  String get agentPermissionsSettingsDescription =>
      'تعیین کنید عامل‌ها چه کارهایی را خودشان می‌توانند انجام دهند، دربارهٔ چه چیزی باید اول بپرسند، و چه چیزی را هرگز نمی‌توانند — به‌ازای فضای کاری یا فضا.';

  @override
  String get agentPermissionsMatrixDescription =>
      'برای هر نوع اثر یک تصمیم بگذارید. قواعد آبشاری‌اند: فضا بر فضای کاری، و فضای کاری بر پیش‌تنظیم حالت غلبه می‌کند. خاص‌ترین قاعده برنده است.';

  @override
  String get guardrailLoading => 'در حال بارگذاری قواعد…';

  @override
  String get guardrailRulesLoadFailed => 'بارگذاری قواعد مجوز ممکن نشد.';

  @override
  String get guardrailScopeWorkspace => 'فضای کاری';

  @override
  String get guardrailScopeSpace => 'فضا';

  @override
  String get guardrailSelectSpace => 'یک فضا انتخاب کنید';

  @override
  String get guardrailNoSpaces => 'هنوز فضایی در این فضای کاری نیست.';

  @override
  String get guardrailClassFileDelete => 'حذف یک فایل';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'نوشتن بیرون از ⁨worktree⁩';

  @override
  String get guardrailClassGitCommit => 'ایجاد یک کامیت';

  @override
  String get guardrailClassGitPush => 'پوش به یک ریموت';

  @override
  String get guardrailClassPrCreate => 'باز کردن یک pull request';

  @override
  String get guardrailClassPrPublish => 'به‌روزرسانی یا ادغام یک pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'نوشتن در یک ردیاب خارجی';

  @override
  String get guardrailClassNetworkEgress => 'دسترسی به شبکه';

  @override
  String get guardrailClassSecretAccess => 'خواندن یک راز';

  @override
  String get guardrailClassPackageInstall => 'نصب یک بسته';

  @override
  String get guardrailClassProcessSpawn => 'اجرای یک فرایند';

  @override
  String get guardrailClassWorkspaceMutation => 'تغییر ساختار فضای کاری';

  @override
  String get guardrailClassEnclosureControl => 'راندن یک محفظه (ریگ)';

  @override
  String get navRigs => 'ریگ‌ها';

  @override
  String get rigsUnsupportedServer =>
      'این سرور نمی‌تواند هیچ سطح rig را میزبانی کند. الزامات میزبان را برای دستگاهی که می‌خواهید استفاده کنید بررسی کنید.';

  @override
  String get rigSurfaceComputer => 'رایانه';

  @override
  String get rigSurfaceBrowser => 'مرورگر';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'شبیه‌ساز iOS';

  @override
  String get rigSurfaceAppWindow => 'پنجره برنامه';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'یک ⁨$engine⁩ یک‌بارمصرف، جدا از ماشین شما. موتور دیگری باز کنید تا همان صفحه را کنار هم مقایسه کنید.';
  }

  @override
  String get rigPhaseReady => 'آماده';

  @override
  String get rigPhaseStarting => 'در حال شروع';

  @override
  String get rigPhaseParked => 'متوقف';

  @override
  String get rigPhaseClosing => 'در حال بستن';

  @override
  String get rigPhaseClosed => 'بسته';

  @override
  String get rigPhaseFailed => 'ناموفق';

  @override
  String get rigPhaseUnknown => 'ناشناخته';

  @override
  String get rigNotAccelerated => 'شبیه‌سازی‌شده';

  @override
  String get rigAudioListen => 'گوش دادن به ماشین';

  @override
  String get rigAudioMute => 'بی‌صدا کردن ماشین';

  @override
  String get rigYouHaveControl => 'کنترل با شماست';

  @override
  String get rigBackendAvailable => 'در دسترس';

  @override
  String get rigBackendUnavailable => 'در دسترس نیست';

  @override
  String get rigEgressNotEnforced =>
      'شبکه روی این بک‌اند محفظه نشده — خودش اتصالش را مدیریت می‌کند.';

  @override
  String get rigStartMachine => 'شروع ماشین';

  @override
  String get rigStartHint =>
      'یک VM یک‌بارمصرف را شروع می‌کند که شما و عامل‌هایتان در این گفتگو به اشتراک می‌گذارید. با بسته شدن نابود می‌شود و چیزی از آن به رایانهٔ شما دست نمی‌زند.';

  @override
  String get rigStartAndroidHint =>
      'به شبیه‌ساز Android که از قبل روی سرور در حال اجرا است متصل می‌شود. دسترسی به شبکه ایزوله نیست.';

  @override
  String get rigStartIosHint =>
      'یک شبیه‌ساز موقت iOS روی سرور macOS ایجاد می‌کند. با بسته‌شدن محیط آزمایش حذف می‌شود؛ دسترسی به شبکه ایزوله نیست.';

  @override
  String get rigTechnicalDetails => 'جزئیات فنی';

  @override
  String get rigStopMachine => 'توقف ماشین';

  @override
  String get rigHomeButton => 'خانه';

  @override
  String get rigRotateClockwise => 'چرخش ساعت‌گرد';

  @override
  String get rigRotateCounterclockwise => 'چرخش پادساعت‌گرد';

  @override
  String get rigTakeScreenshot => 'گرفتن نماگرفت';

  @override
  String get rigScreenshotSaved => 'نماگرفت ذخیره شد';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'نماگرفت ذخیره نشد: ⁨$error⁩';
  }

  @override
  String get rigSurfaceUnavailable =>
      'این سرور نمی‌تواند این نوع ماشین را میزبانی کند.';

  @override
  String get rigTabNeedsConversation =>
      'اول یک گفتگو باز کنید — ماشین به یک گفتگو تعلق دارد تا شما و عامل‌هایتان یک صفحه را ببینید.';

  @override
  String get ideMenuSectionTools => 'ابزارها';

  @override
  String get ideMenuSectionMachines => 'دستگاه‌ها';

  @override
  String get ideMenuSectionReopen => 'بازگشایی';

  @override
  String get ideMenuSearchHint => 'جستجو';

  @override
  String get ideMenuNoMatches => 'موردی یافت نشد';

  @override
  String get rigMenuComputer => 'رایانه';

  @override
  String get rigMenuBrowser => 'مرورگر';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'شبیه‌ساز iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return '«⁨$name⁩» بسته شود؟';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'ماشین در پس‌زمینه به کار ادامه می‌دهد — هر وقت از نوار کناری بازش کنید. برای آزاد کردن حافظه همین حالا آن را خاموش کنید.';

  @override
  String get ideCloseKeepBodyShell =>
      'فرمان در پس‌زمینه ادامه می‌یابد — هر وقت پوسته را از نوار کناری باز کنید. برای توقف کار فعلی آن را پایان دهید.';

  @override
  String get ideCloseKeepBodyAgent =>
      'عامل در پس‌زمینه به کار ادامه می‌دهد — هر وقت گفتگو را از نوار کناری باز کنید. برای پایان همین اجرای فعلی آن را متوقف کنید.';

  @override
  String get ideCloseKeepRunning => 'ادامه اجرا';

  @override
  String get ideCloseShutDownMachine => 'خاموش کردن';

  @override
  String get ideCloseEndShell => 'پایان پوسته';

  @override
  String get ideCloseStopAgent => 'توقف عامل';

  @override
  String get rigsSettingsSubtitle =>
      'آنچه این سرور می‌تواند بوت کند، تصاویر پایه‌ای که نیاز دارد، و ماشین‌های در حال اجرا';

  @override
  String get rigsCapabilitiesTitle => 'این سرور';

  @override
  String get rigInstallIosAutomation => 'نصب پل اتوماسیون iOS';

  @override
  String get rigInstallingIosAutomation => 'در حال نصب پل اتوماسیون iOS…';

  @override
  String get rigIosAutomationInstalled => 'پل اتوماسیون iOS نصب شد';

  @override
  String get rigsImagesTitle => 'تصاویر پایه';

  @override
  String get rigsImagesHint =>
      'هر ریگ از یکی از این تصاویر فقط‌خواندنی بوت می‌شود. هر نشست روی یک لایهٔ دورریختنی می‌نویسد، پس یک ریگ هرگز مبدأ ریگ بعدی را عوض نمی‌کند.';

  @override
  String get rigsRunningTitle => 'در حال اجرا';

  @override
  String get rigsNoneRunning => 'ماشینی در حال اجرا نیست.';

  @override
  String get rigsCustomImagesTitle => 'تصاویر سفارشی (این فضای کاری)';

  @override
  String get rigsCustomImagesHint =>
      'ترمینال (VM) یا مرورگر (VM) را به تصویر خودتان وصل کنید — پیش‌فرض‌ها را با ابزارهای پروژه گسترش دهید، یا هر تصویر سازگاری از یک رجیستری. ماشین‌های جدید از آن استفاده می‌کنند؛ در حال اجراها تصویر خود را نگه می‌دارند. راهنمای ریگ‌ها را برای الزامات تصویر ببینید.';

  @override
  String get rigsCustomTerminalImageLabel => 'تصویر ترمینال (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'تصویر مرورگر (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'مثلاً ⁨ghcr.io/acme/dev-shell:1.2⁩ — برای پیش‌فرض خالی بگذارید';

  @override
  String get rigsCustomImageInvalid =>
      'یک مرجع رجیستری مثل ⁨repo/name:tag⁩ وارد کنید. مسیرهای محلی و آرشیوها مجاز نیستند.';

  @override
  String get rigsCustomImageSaved =>
      'ذخیره شد. ماشین‌های جدید از این تصویر بوت می‌شوند؛ در حال اجراها تصویر خود را نگه می‌دارند.';

  @override
  String get rigsEgressTitle => 'خروج مرورگر (این فضای کاری)';

  @override
  String get rigsEgressHint =>
      'میزبان‌های اضافی که مرورگر محفظه‌ای می‌تواند به آن‌ها برسد — یکی در هر خط: میزبان دقیق (⁨api.example.com⁩) یا وایلدکارد زیردامنه‌ها (⁨*.example.com⁩). سایت محصول در هر حال مجاز می‌ماند. ماشین‌های جدید این فهرست را می‌گیرند؛ در حال اجراها همان بوت را نگه می‌دارند.';

  @override
  String rigsEgressInvalid(String host) {
    return '«⁨$host⁩» یک ورودی میزبان معتبر نیست.';
  }

  @override
  String get rigsEgressSaved =>
      'ذخیره شد. ماشین‌های مرورگر جدید این میزبان‌ها را می‌پذیرند؛ در حال اجراها فهرست خود را نگه می‌دارند.';

  @override
  String get rigImageInstalled => 'نصب‌شده';

  @override
  String get rigImageNotDownloaded => 'دانلود نشده';

  @override
  String get rigImageNotPublished => 'منتشر نشده';

  @override
  String get rigImageNotPublishedHint =>
      'هنوز تصویری برای این منتشر نشده، پس چیزی برای دانلود نیست. یک تصویر دیسک سازگار وارد کنید تا فعال شود.';

  @override
  String get rigImageDownload => 'دانلود';

  @override
  String get rigImageDownloading => 'در حال دانلود…';

  @override
  String get rigImageImport => 'وارد کردن';

  @override
  String get rigImageImportMessage =>
      'مسیر یک تصویر دیسک ⁨qcow2⁩ روی فایل‌سیستم سرور. به انبار تصاویر کپی می‌شود، پس فایل بعداً می‌تواند جابه‌جا شود.';

  @override
  String get rigConnectingStream => 'در حال اتصال به ریگ';

  @override
  String get rigStreamNotAllowed => 'به این ریگ دسترسی ندارید.';

  @override
  String get rigStreamNotRunning => 'این ریگ دیگر در حال اجرا نیست.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'نمایش زنده به ⁨ffmpeg⁩ روی این میزبان نیاز دارد. ⁨ffmpeg⁩ را نصب کنید و زبانه را دوباره باز کنید.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'نمای زنده به ضبط صفحه نیاز دارد. آن را در تنظیمات سیستم به Control Center بدهید و زبانه را دوباره باز کنید.';

  @override
  String get rigStreamEnded => 'نمایش زنده پایان یافت.';

  @override
  String get rigStreamFailed => 'نمایش زنده باز نشد.';

  @override
  String get rigStreamDisconnected => 'به سروری متصل نیستید.';

  @override
  String rigDropSendingOne(String name) {
    return 'در حال کپی «⁨$name⁩» به ماشین…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'در حال کپی $count فایل به ماشین…';
  }

  @override
  String get rigTerminalDropSending => 'در حال کپی به ماشین…';

  @override
  String get rigTerminalPasteImage => 'تصویر چسبانده‌شده در ماشین ذخیره شد';

  @override
  String get rigPortsTitle => 'پورت‌های فورواردشده';

  @override
  String get rigPortsTooltip => 'پورت‌های باز داخل این ماشین';

  @override
  String get rigPortsEmpty =>
      'هنوز چیزی گوش نمی‌دهد. در ترمینال یک سرور راه بیندازید — سرور توسعه روی پورت 3000 اینجا ظاهر می‌شود.';

  @override
  String get rigPortsAdd => 'افزودن پورت';

  @override
  String get rigPortsAddHint => 'پورت مهمان برای فوروارد (مثلاً 3000)';

  @override
  String get rigPortsAutoForward => 'فوروارد خودکار پورت‌ها';

  @override
  String get rigPortsCopyUrl => 'کپی URL محلی';

  @override
  String rigPortsCopiedUrl(String url) {
    return '⁨$url⁩ کپی شد';
  }

  @override
  String get rigPortsStopForward => 'توقف فوروارد';

  @override
  String get rigPortsExposeLan => 'اشتراک در شبکهٔ محلی';

  @override
  String get rigPortsLanPrivate => 'فقط محلی';

  @override
  String get rigPortsLanShared => 'روی شبکه';

  @override
  String get rigPortsSetDomain => 'تنظیم دامنهٔ مرورگر (⁨.test⁩)';

  @override
  String get rigPortsDomainHint =>
      'دامنه برای مرورگر (VM)، مثلاً ⁨myapp.test⁩ — آنجا در دسترس است، نه روی میزبان';

  @override
  String get rigPortsProcessUnknown => 'فرایند ناشناخته';

  @override
  String get rigPortsInactive => 'گوش نمی‌دهد';

  @override
  String get rigPortsTooltipHost => 'پورت‌های باز در این پایانه';

  @override
  String get rigPortsEmptyHost =>
      'هنوز چیزی در این پایانه گوش نمی‌دهد. یک سرور راه‌اندازی کنید تا اینجا ظاهر شود.';

  @override
  String get rigPortsAddHintHost => 'پورت برای نگاشت (مثلاً 5173)';

  @override
  String get rigPortsLocalPortHint => 'پورت محلی (اختیاری)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port در مرورگر (ماشین مجازی)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'مرورگر (ماشین مجازی) متصل نیست';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port در اندروید';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'اندروید متصل نیست';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تصویر پایه هنوز باید دانلود شوند',
      one: '1 تصویر پایه هنوز باید دانلود شود',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'اجازه';

  @override
  String get guardrailDecisionPrompt => 'ابتدا بپرس';

  @override
  String get guardrailDecisionDeny => 'رد';

  @override
  String get guardrailSourceThisScope => 'این محدوده';

  @override
  String get guardrailSourceDefault => 'پیش‌فرض داخلی';

  @override
  String get guardrailSourcePreset => 'پیش‌تنظیم حالت';

  @override
  String get guardrailSourceInherited => 'به ارث رسیده';

  @override
  String get guardrailClearToInherited => 'پاک کردن تا مقدار ارثی';

  @override
  String get guardrailWhatIf => 'اگر…؟';

  @override
  String get guardrailWhatIfDescription =>
      'ببینید قواعد فعلی یک کنش را چگونه حل می‌کنند؛ همان منطقی که عامل‌ها با آن اجرا می‌شوند.';

  @override
  String get guardrailProbeActionLabel => 'کنش';

  @override
  String get guardrailProbeCommandLabel => 'فرمان (اختیاری)';

  @override
  String get guardrailProbeCommandHint => 'مثلاً ⁨git push origin main⁩';

  @override
  String get guardrailProbeSpaceLabel => 'فضا (اختیاری)';

  @override
  String get guardrailProbeNone => 'هیچ';

  @override
  String get guardrailProbeModeLabel => 'حالت';

  @override
  String get guardrailProbeResult => 'نتیجه';

  @override
  String get guardrailProbeSource => 'منبع:';

  @override
  String get guardrailAdapterHarness => 'هارنس داخلی';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'هزینه';

  @override
  String obsStatDelegatedCost(String amount) {
    return '⁨+$amount⁩ تفویض‌شده';
  }

  @override
  String get obsStatDuration => 'مدت';

  @override
  String get obsStatTokens => 'توکن‌ها';

  @override
  String get obsStatTools => 'ابزارها';

  @override
  String get openAgentActivity => 'باز کردن فعالیت';

  @override
  String get navCalendar => 'تقویم';

  @override
  String get serverConnection => 'اتصال سرور';

  @override
  String get serverModeLocal => 'اجرا در این برنامه';

  @override
  String get serverModeLocalDescription =>
      'Control Center سرور خودش را روی این ماشین اجرا می‌کند و داده‌هایتان را محلی نگه می‌دارد.';

  @override
  String get serverRemoteUrl => 'URL سرور';

  @override
  String get serverRemoteDeviceId => 'شناسهٔ دستگاه';

  @override
  String get serverRemotePairingKey => 'کلید جفت‌سازی';

  @override
  String get serverRemotePairingKeyHint =>
      'کلید جفت‌سازی را از سرور راه دور جای‌گذاری کنید';

  @override
  String get serverSetupInviteCode => 'کد دعوت';

  @override
  String get serverSetupInviteCodeHint =>
      'یک کد دعوت یک‌بارمصرف جای‌گذاری کنید (برای کلید جفت‌سازی خالی بگذارید)';

  @override
  String get serverDiscoveryTooltip => 'یافتن سرورها در شبکه‌تان';

  @override
  String get serverDiscoveryTitle => 'سرورها در شبکه‌تان';

  @override
  String get serverDiscoverySearching => 'در حال جستجوی سرورها…';

  @override
  String get serverDiscoveryEmpty =>
      'سروری یافت نشد. مطمئن شوید سرور در حال اجراست و این دستگاه به آن می‌رسد، سپس دوباره جستجو کنید.';

  @override
  String get serverDiscoveryRefresh => 'جستجوی دوباره';

  @override
  String get serverListActive => 'فعال';

  @override
  String get serverListSwitch => 'تعویض';

  @override
  String get serverListAddTitle => 'افزودن سرور';

  @override
  String get serverListRemoveActiveHint =>
      'پیش از حذف این سرور به سرور دیگری بروید.';

  @override
  String get serverSwitchFailedTitle => 'تعویض سرور ممکن نشد';

  @override
  String get serverListInsecureBadge => 'ناامن';

  @override
  String get connectionPathLocal => 'محلی';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'در حال خاموش شدن';

  @override
  String get shutdownSubtitle => 'بستن سرور محلی';

  @override
  String get shutdownServiceApprovals => 'تأییدیه‌ها';

  @override
  String get shutdownServiceBackgroundJobs => 'کارهای پس‌زمینه';

  @override
  String get shutdownServiceScheduler => 'زمان‌بند کار';

  @override
  String get shutdownServiceCalendar => 'همگام‌سازی تقویم';

  @override
  String get shutdownServiceWeather => 'آب‌وهوا';

  @override
  String get shutdownServiceSoundscape => 'منظر صوتی';

  @override
  String get shutdownServiceMeetings => 'جلسات';

  @override
  String get shutdownServiceVoiceModels => 'مدل‌های صوتی';

  @override
  String get shutdownServiceNetworking => 'شبکه';

  @override
  String get shutdownServicePresence => 'حضور';

  @override
  String get shutdownServiceDataSync => 'همگام‌سازی داده';

  @override
  String get shutdownServiceDeviceRelay => 'رلهٔ دستگاه';

  @override
  String get shutdownServiceMcpConnections => 'اتصالات MCP';

  @override
  String get shutdownServiceCodeEditors => 'ویرایشگرهای کد';

  @override
  String get serverSharingTitle => 'اشتراک این سرور';

  @override
  String get serverSharingDescription =>
      'این سرور را از دستگاه‌های دیگر خود در دسترس کنید. چیزی به‌صورت عمومی نمایان نمی‌شود مگر تونلی را در پایین روشن کنید. دعوت‌های جفت‌سازی نشانی‌های فعلی سرور را خودکار جاسازی می‌کنند — آن‌ها را در تنظیمات فضای کاری بسازید.';

  @override
  String get serverSharingUnavailable =>
      'کنترل‌های اشتراک روی این سرور در دسترس نیستند.';

  @override
  String get serverSharingMdnsLabel => 'کشف LAN';

  @override
  String get serverSharingMdnsOn =>
      'این سرور در شبکهٔ محلی شما آگهی می‌شود (⁨mDNS⁩)';

  @override
  String get serverSharingMdnsOff => 'در شبکهٔ محلی شما آگهی نمی‌شود (⁨mDNS⁩)';

  @override
  String get serverSharingTunnelLabel => 'تونل';

  @override
  String get serverSharingTunnelHelper =>
      'روشن کردن تونل این سرور را از اینترنت در دسترس می‌کند. نمایانی عمومی اختیاری است و به‌طور پیش‌فرض خاموش است.';

  @override
  String get serverSharingProviderOff => 'خاموش';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'URL عمومی';

  @override
  String get serverSharingTunnelStarting => 'در حال شروع تونل…';

  @override
  String serverSharingTunnelError(String error) {
    return 'خطای تونل: ⁨$error⁩';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'تونل برقرار است. از نام میزبان DNS پیکربندی‌شده به آن برسید.';

  @override
  String get serverSharingRelayLabel => 'رله';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'رله‌شده در این ماه: ⁨$amount⁩';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'نشست‌های رلهٔ فعال: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'به‌روزرسانی اشتراک ممکن نشد';

  @override
  String get pairNewClient => 'جفت‌سازی کلاینت جدید';

  @override
  String get pairClientNameHint =>
      'این کلاینت را برچسب بزنید (مثلاً لپ‌تاپ کار)';

  @override
  String get pairClientTypeWeb => 'مرورگر وب';

  @override
  String get pairClientTypeDesktop => 'برنامهٔ دسکتاپ';

  @override
  String get pairClientTypePhone => 'تلفن';

  @override
  String get pairAction => 'جفت‌سازی';

  @override
  String get revoke => 'لغو';

  @override
  String get pairCredentialsIntro =>
      'کلاینت جدید را با این جزئیات وصل کنید، یا پیوند را در آن باز کنید.';

  @override
  String get pairLinkLabel => 'پیوند';

  @override
  String get pairScanQr => 'این کد QR را با دوربین تلفن اسکن کنید تا جفت شود.';

  @override
  String get pairServerUnreachableTitle => 'غیرقابل دسترس';

  @override
  String get pairServerUnreachable =>
      'دستگاه‌های دیگر مستقیم به این سرور نمی‌رسند، پس کلاینت جدید نمی‌تواند وصل شود. URL عمومی سرور را تنظیم کنید تا کلاینت‌های بیشتری جفت کنید.';

  @override
  String get serverSetupRunLocal => 'اجرا در این برنامه';

  @override
  String get serverSetupConnect => 'اتصال';

  @override
  String get serverSetupInvalidUrl =>
      'یک URL معتبر سرور با ⁨ws://⁩ یا ⁨wss://⁩ وارد کنید.';

  @override
  String get serverSetupCouldNotConnect => 'اتصال ممکن نشد';

  @override
  String get serverSetupErrorUnreachable =>
      'به سرور نرسیدیم. مطمئن شوید در حال اجراست و این دستگاه به آن می‌رسد (همان شبکه یا رله).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'هویت سرور با آنچه روی این دستگاه ذخیره شده جور نیست. اگر سرور دوباره نصب یا بازنشانی شده، سرور ذخیره‌شده را حذف کنید و دوباره جفت کنید.';

  @override
  String get serverSetupErrorAuthRejected =>
      'سرور این دستگاه را رد کرد. مطمئن شوید کلید جفت‌سازی و شناسهٔ دستگاه با آنچه سرور صادر کرده جور است.';

  @override
  String get serverSetupErrorInviteRejected =>
      'آن کد دعوت نامعتبر است یا منقضی شده. یک کد تازه بخواهید.';

  @override
  String get serverSetupErrorGeneric =>
      'هنگام اتصال مشکلی پیش آمد. جزئیات فنی زیر را باز کنید.';

  @override
  String get serverSetupErrorDetails => 'جزئیات فنی';

  @override
  String get serverActivityTitle => 'فعالیت سرور';

  @override
  String get serverActivityStarting => 'در حال راه‌اندازی سرور محلی…';

  @override
  String get serverActivityConnecting => 'در حال اتصال به سرور…';

  @override
  String get serverActivityStartFailed => 'سرور راه‌اندازی نشد';

  @override
  String get serverActivityDownloadFailed => 'دانلود ناموفق بود';

  @override
  String get serverActivityStatusUnavailable => 'وضعیت مدل خوانده نشد';

  @override
  String get serverActivityPreparingModel => 'در حال آماده‌سازی مدل…';

  @override
  String get serverActivityPortInUse =>
      'درگاه سرور هم‌اکنون در حال استفاده است. فرایند دیگر را متوقف کنید یا در تنظیمات سرور درگاه دیگری انتخاب کنید.';

  @override
  String get serverActivityStartFailedHint =>
      'جزئیات فنی را بررسی کنید، سپس از بخش راه‌اندازی سرور دوباره تلاش کنید.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد دیگر',
      one: '1 مورد دیگر',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رویداد',
      one: '1 رویداد',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'جمع کردن رویدادهای تمام‌روز';

  @override
  String get calendarExpandAllDay => 'گستردن رویدادهای تمام‌روز';

  @override
  String get calendarViewMonth => 'ماه';

  @override
  String get calendarViewWeek => 'هفته';

  @override
  String get calendarViewAgenda => 'برنامه';

  @override
  String get calendarConnectGoogle => 'اتصال Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Google Calendar را همگام کنید تا رویدادها را اینجا ببینید و پیش از شروع جلسات هشدار بگیرید.';

  @override
  String get calendarDisconnect => 'قطع اتصال';

  @override
  String get calendarReconnect => 'اتصال مجدد';

  @override
  String get calendarEmptyNoEvents => 'رویدادی در این بازه نیست';

  @override
  String get calendarJoinMeet => 'پیوستن به جلسه';

  @override
  String get calendarJoinAndRecord => 'پیوستن و ضبط';

  @override
  String get calendarRecordFailed => 'شروع ضبط ممکن نشد';

  @override
  String get calendarFromCalendar => 'از تقویم';

  @override
  String get calendarLinkedMeeting => 'جلسهٔ پیوندشده';

  @override
  String get calendarToday => 'امروز';

  @override
  String get calendarAllDay => 'تمام روز';

  @override
  String calendarWeekNumber(int number) {
    return 'هفتهٔ $number';
  }

  @override
  String get calendarPreviousPeriod => 'قبلی';

  @override
  String get calendarNextPeriod => 'بعدی';

  @override
  String calendarLastSynced(String time) {
    return 'همگام‌شده $time';
  }

  @override
  String get calendarNeverSynced => 'هنوز همگام نشده';

  @override
  String get calendarSyncing => 'در حال همگام‌سازی…';

  @override
  String get calendarViewDay => 'روز';

  @override
  String get calendarShow => 'نمایش';

  @override
  String get calendarHide => 'پنهان';

  @override
  String get calendarRsvpGoing => 'شرکت می‌کنید؟';

  @override
  String get calendarRsvpYes => 'بله';

  @override
  String get calendarRsvpNo => 'خیر';

  @override
  String get calendarRsvpMaybe => 'شاید';

  @override
  String get calendarRsvpFailed => 'به‌روزرسانی پاسخ شما ممکن نشد';

  @override
  String get calendarNewEvent => 'رویداد جدید';

  @override
  String get calendarComposerTitleHint => 'عنوان اضافه کنید';

  @override
  String get calendarComposerStarts => 'شروع';

  @override
  String get calendarComposerEnds => 'پایان';

  @override
  String get calendarComposerDate => 'تاریخ';

  @override
  String get calendarComposerEndDate => 'روز آخر';

  @override
  String get calendarComposerGuestsHint => 'افزودن مهمان با ایمیل';

  @override
  String get calendarComposerMeet => 'افزودن پیوند Google Meet';

  @override
  String get calendarComposerLocationHint => 'افزودن مکان';

  @override
  String get calendarComposerDescriptionHint => 'افزودن توضیحات';

  @override
  String get calendarComposerCalendar => 'تقویم';

  @override
  String get calendarComposerTitleRequired =>
      'برای ذخیرهٔ رویداد عنوان اضافه کنید';

  @override
  String get calendarComposerInvalidGuests =>
      'یکی از ایمیل‌های مهمان معتبر نیست';

  @override
  String get calendarComposerEndBeforeStart =>
      'رویداد باید بعد از شروعش تمام شود';

  @override
  String get calendarComposerSaveFailed =>
      'ساخت رویداد ممکن نشد. دوباره امتحان کنید.';

  @override
  String get calendarComposerGuestsNotified =>
      'مهمان‌ها دعوت‌نامهٔ ایمیلی از Google دریافت می‌کنند.';

  @override
  String get calendarDeleteEvent => 'حذف رویداد';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return '«$title» حذف شود؟';
  }

  @override
  String get calendarDeleteConfirmBody => 'از Google Calendar حذف می‌شود.';

  @override
  String get calendarDeleteConfirmGuests =>
      'از Google Calendar حذف می‌شود و به همهٔ مهمان‌ها اطلاع داده می‌شود که لغو شده است.';

  @override
  String get calendarDeleteConfirmInvite =>
      'فقط از تقویم شما حذف می‌شود. برگزارکننده و سایر مهمان‌ها آن را نگه می‌دارند.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'فقط همین مورد حذف می‌شود؛ بقیهٔ مجموعه باقی می‌ماند.';

  @override
  String get calendarDeleteFailed => 'حذف رویداد ممکن نشد. دوباره امتحان کنید.';

  @override
  String get calendarMoveFailed =>
      'جابه‌جایی رویداد ممکن نشد. رویداد به جای اولش بازگشت.';

  @override
  String get activityCreatedCalendarEvent => 'یک رویداد تقویم ساخت';

  @override
  String get activityMovedCalendarEvent => 'یک رویداد تقویم را جابه‌جا کرد';

  @override
  String get activityDeletedCalendarEvent => 'یک رویداد تقویم را حذف کرد';

  @override
  String get calendarAddAccount => 'افزودن حساب تقویم';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'حساب گوگل را وصل کنید تا رویدادها به این فضا همگام شوند. این تقویم‌ها اینجا مال شماست.';

  @override
  String get calendarSyncNow => 'همگام‌سازی اکنون';

  @override
  String get calendarNoWorkspace =>
      'یک فضای کاری انتخاب کنید تا تقویمش را ببینید';

  @override
  String get notificationMeetingStartsSoon => 'جلسه به‌زودی شروع می‌شود';

  @override
  String get notifyMeetingStartsSoon => 'وقتی جلسه‌ای در تقویم نزدیک شروع است';

  @override
  String get notificationCalendarAuthExpiredTitle => 'تقویم قطع شد';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return '⁨$email⁩ را دوباره وصل کنید تا همگام‌سازی از سر گرفته شود';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'تقویم را دوباره وصل کنید تا همگام‌سازی از سر گرفته شود';

  @override
  String get notifyCalendarAuthExpired => 'وقتی حساب تقویم باید دوباره وصل شود';

  @override
  String get notificationRigStatusChanged => 'به‌روزرسانی‌های محفظه';

  @override
  String get notifyRigStatusChanged =>
      'وقتی محفظه‌ای تصاحب، بازپس‌گرفته یا ناموفق می‌شود';

  @override
  String get notificationRigTakenOver => 'محفظه تصاحب شد';

  @override
  String get notificationRigTakenOverBody =>
      'یک نفر ماشین را می‌راند؛ عامل می‌تواند ببیند اما عمل نکند.';

  @override
  String get notificationRigReleased => 'کنترل محفظه آزاد شد';

  @override
  String get notificationRigReleasedBody => 'عامل دوباره ماشین را دارد.';

  @override
  String get notificationRigReclaimed => 'محفظه بازپس گرفته شد';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'بیکار مانده بود، پس ماشین بسته شد تا حافظه آزاد شود.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'به محدودیت زمانی رسید و بسته شد.';

  @override
  String get notificationRigFailed => 'محفظه ناموفق شد';

  @override
  String get notificationRigFailedBody =>
      'هایپروایزر زیر آن از کار افتاد. ماشین را دوباره باز کنید تا ادامه دهید.';

  @override
  String get calendarAlertLeadTime => 'زمان پیش‌هشدار';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'چقدر پیش از جلسه به شما هشدار داده شود';

  @override
  String calendarConnectedAs(String email) {
    return 'متصل به‌عنوان ⁨$email⁩';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count شرکت‌کننده';
  }

  @override
  String get calendarEventLabel => 'رویداد';

  @override
  String get calendarRecurring => 'رویداد تکراری';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'برگزارکننده';

  @override
  String get calendarYou => 'شما';

  @override
  String get calendarShowFewer => 'نمایش کمتر';

  @override
  String get calendarRsvpAwaiting => 'در انتظار';

  @override
  String calendarParticipantsCount(int count) {
    return '$count مشارکت‌کننده';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'دیدن هر $count مشارکت‌کننده';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count بله';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count خیر';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count شاید';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count در انتظار';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count دقیقه';
  }

  @override
  String get openInEditorPrompt => 'در کدام ویرایشگر باز شود؟';

  @override
  String openInIde(String editor) {
    return 'باز کردن در ⁨$editor⁩';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'باز کردن ⁨$editor⁩ ممکن نشد: ⁨$error⁩';
  }

  @override
  String get profileSearchHint => 'جستجوی pull requestها…';

  @override
  String get stopAgentRun => 'توقف اجرا';

  @override
  String get stopAgentRunConfirm =>
      'این اجرا متوقف شود؟ کار در جریان از دست می‌رود.';

  @override
  String get inProgress => 'در جریان';

  @override
  String get drafts => 'پیش‌نویس‌ها';

  @override
  String get sortOldest => 'قدیمی‌ترین';

  @override
  String get sortLargest => 'بزرگ‌ترین';

  @override
  String get prFilterTooltip => 'فیلتر';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فیلتر فعال',
      one: '1 فیلتر فعال',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'افزودن فیلتر…';

  @override
  String get prFilterFieldHint => 'فیلتر…';

  @override
  String get prFilterCategoryStatus => 'وضعیت';

  @override
  String get prFilterCategoryAuthor => 'نویسنده';

  @override
  String get prFilterCategoryReviewer => 'بازبین‌ها';

  @override
  String get prFilterCategoryContent => 'محتوا';

  @override
  String get prFilterCategoryRepoOwner => 'مالک مخزن';

  @override
  String get prFilterCategoryRepoName => 'نام مخزن';

  @override
  String get prFilterCategoryOpenedDate => 'تاریخ باز شدن';

  @override
  String get prFilterCategoryUpdatedDate => 'تاریخ به‌روزرسانی';

  @override
  String get prFilterQuickToReview => 'بازبینی سریع';

  @override
  String get prFilterClearAll => 'پاک کردن فیلترها';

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
      other: '$count گزینه با هیچ pull requestی جور نیستند',
      one: '1 گزینه با هیچ pull requestی جور نیست',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'عنوان یا متن شامل…';

  @override
  String get prFilterNoOptions => 'گزینهٔ مطابقی نیست';

  @override
  String get prFilterChipIs => 'برابر است با';

  @override
  String get prFilterChipIsAnyOf => 'یکی از';

  @override
  String get prFilterChipContains => 'شامل';

  @override
  String get prFilterChipSince => 'از';

  @override
  String get prFilterAddFilterButton => 'افزودن فیلتر';

  @override
  String prFilterClearCategory(String category) {
    return 'پاک کردن فیلتر ⁨$category⁩';
  }

  @override
  String get prFilterCurrentUser => 'کاربر فعلی';

  @override
  String get prStatusDraft => 'پیش‌نویس';

  @override
  String get prStatusOpen => 'باز';

  @override
  String get prStatusInReview => 'در بازبینی';

  @override
  String get prStatusChangesRequested => 'درخواست تغییرات';

  @override
  String get prStatusApproved => 'تأییدشده';

  @override
  String get prStatusMerged => 'ادغام‌شده';

  @override
  String get prStatusClosed => 'بسته';

  @override
  String get prDateWindowDay => '1 روز پیش';

  @override
  String get prDateWindowThreeDays => '3 روز پیش';

  @override
  String get prDateWindowWeek => '1 هفته پیش';

  @override
  String get prDateWindowMonth => '1 ماه پیش';

  @override
  String get prDateWindowThreeMonths => '3 ماه پیش';

  @override
  String get prDateWindowSixMonths => '6 ماه پیش';

  @override
  String get prDateWindowYear => '1 سال پیش';

  @override
  String get prDisplayOptions => 'گزینه‌های نمایش';

  @override
  String get prDisplayGrouping => 'گروه‌بندی';

  @override
  String get prDisplayOrdering => 'ترتیب';

  @override
  String get prDisplayShowDrafts => 'نمایش پیش‌نویس‌ها';

  @override
  String get prDisplayMergedWindow => 'بازهٔ ادغام‌شده‌ها';

  @override
  String get prDisplayMergedWindowDay => 'روز گذشته';

  @override
  String get prDisplayMergedWindowWeek => 'هفتهٔ گذشته';

  @override
  String get prDisplayMergedWindowMonth => 'ماه گذشته';

  @override
  String get prDisplayProperties => 'ویژگی‌های نمایش';

  @override
  String get prGroupingRepository => 'مخزن';

  @override
  String get prGroupingAuthor => 'نویسنده';

  @override
  String get prGroupingStatus => 'وضعیت';

  @override
  String get prGroupingNone => 'بدون گروه‌بندی';

  @override
  String get prPropertyRepository => 'مخزن';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'شاخه';

  @override
  String get prPropertyUpdated => 'به‌روزرسانی‌شده';

  @override
  String get prPropertyAuthor => 'نویسنده';

  @override
  String get prPropertyChecks => 'بررسی‌ها';

  @override
  String get prPropertyDiff => 'دیف';

  @override
  String get prPropertyComments => 'نظرها';

  @override
  String get keybindingOpenFilterMenu => 'باز کردن منوی فیلتر';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد انتخاب‌شده',
      one: '1 مورد انتخاب‌شده',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'خلاصه';

  @override
  String get kbMove => 'جابه‌جایی';

  @override
  String get kbSearch => 'جستجو';

  @override
  String get kbViewed => 'دیده‌شده';

  @override
  String get kbCollapse => 'جمع کردن';

  @override
  String get appearance => 'ظاهر';

  @override
  String get appearanceSettingsDescription => 'تم، زبان و تایپوگرافی.';

  @override
  String get notificationsSettingsDescription =>
      'انتخاب کنید کدام رویدادهای عامل و فضای کاری به شما اعلان شوند.';

  @override
  String get advanced => 'پیشرفته';

  @override
  String get accounts => 'حساب‌ها';

  @override
  String get mcpServers => 'سرورهای MCP';

  @override
  String get remoteControlAndDevices => 'کنترل از راه دور و دستگاه‌ها';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'تلفن‌ها را جفت کنید و سرور کنترل از راه دور را پیکربندی کنید.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'مدل‌های گفتار و تفکیک گوینده که این سرور میزبانی می‌کند.';

  @override
  String get needsSetupLabel => 'نیاز به راه‌اندازی';

  @override
  String get collapseSidebar => 'جمع کردن نوار کناری';

  @override
  String get expandSidebar => 'گستردن نوار کناری';

  @override
  String get filterSpacesHint => 'فیلتر فضاها';

  @override
  String noSpacesMatch(String query) {
    return 'هیچ فضایی با «⁨$query⁩» جور نیست';
  }

  @override
  String get privacy => 'حریم خصوصی';

  @override
  String get sendDiffContentTitle => 'ارسال محتوای دیف به آداپتور AI';

  @override
  String get diffSharingOnSubtitle =>
      'خطوط خام دیف برای بازبینی عمیق‌تر در پرامپت عامل‌ها گنجانده می‌شوند.';

  @override
  String get diffSharingOffSubtitle =>
      'عامل‌ها فقط فرادادهٔ ساخت‌یافته (مسیر فایل، شمارهٔ خط، شرح PR) را می‌بینند؛ هیچ کد خامی از برنامه خارج نمی‌شود.';

  @override
  String get errorReportingTitle => 'اشتراک گزارش‌های خرابی';

  @override
  String get errorReportingOnSubtitle =>
      'تشخیص خرابی، خطا و عملکرد برای رفع باگ فرستاده می‌شود.';

  @override
  String get errorReportingOffSubtitle =>
      'تشخیص خاموش است. هیچ گزارش خرابی یا خطایی فرستاده نمی‌شود.';

  @override
  String get onboardingDiagnosticsTitle => 'به بهبود Control Center کمک کنید';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'تشخیص خرابی، خطا و عملکرد را بفرستید تا مشکلات سریع‌تر رفع شوند. هر وقت در تنظیمات ← حریم خصوصی می‌توانید عوضش کنید.';

  @override
  String get usageAnalyticsTitle => 'اشتراک تحلیل‌های استفاده';

  @override
  String get usageAnalyticsOnSubtitle =>
      'همهٔ کلاینت‌های این سرور رویدادهای استفادهٔ مستعار (صفحه‌ها، کنش‌ها، شمارش‌ها) را می‌فرستند. هرگز نام، محتوای پیام، مسیر فایل یا نشانی ایمیل.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'تحلیل‌های استفاده خاموش است. هیچ کلاینتی از این سرور رویداد استفاده نمی‌فرستد.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'کلاینت‌های این سرور رویدادهای استفادهٔ مستعار می‌فرستند. فقط گردانندهٔ سرور می‌تواند این را تغییر دهد.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'تحلیل‌های استفاده روی این سرور خاموش است. فقط گردانندهٔ سرور می‌تواند این را تغییر دهد.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'رویدادهای استفادهٔ مستعار را از همهٔ کلاینت‌های این سرور بفرستید تا بفهمیم کدام قابلیت‌ها مفیدند. هرگز نام، محتوای پیام، مسیر فایل یا نشانی ایمیل. هر وقت در تنظیمات ← حریم خصوصی می‌توانید عوضش کنید.';

  @override
  String get blocked => 'مسدود';

  @override
  String get idle => 'بیکار';

  @override
  String get noRunsYet => 'هنوز اجرایی نیست';

  @override
  String get copyPath => 'کپی مسیر';

  @override
  String get copyRelativePath => 'کپی مسیر نسبی';

  @override
  String get nameRequired => 'نام لازم است';

  @override
  String get import => 'وارد کردن';

  @override
  String watchVideoOn(String provider) {
    return 'تماشای ویدیو در ⁨$provider⁩';
  }

  @override
  String get branchTemplate => 'قالب نام شاخه';

  @override
  String get branchTemplateDescription =>
      'الگوی شاخه‌ای که هنگام شروع تیکت در یک worktree جدا ساخته می‌شود.';

  @override
  String branchTemplatePreview(String example) {
    return 'مثال: ⁨$example⁩';
  }

  @override
  String get deletePipelineRun => 'حذف اجرای پایپ‌لاین';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'این اجرای «⁨$pipeline⁩» حذف شود؟ این کار برگشت‌ناپذیر است.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'خطا در حذف اجرای پایپ‌لاین: ⁨$error⁩';
  }

  @override
  String get deleteTicket => 'حذف تیکت';

  @override
  String get ticketStartNeedsSpace => 'فضایی برای کار نیست';

  @override
  String get ticketStartWithAi => 'شروع با هوش مصنوعی';

  @override
  String get ticketOpenConversation => 'باز کردن گفتگو';

  @override
  String get ticketStartNoModelTitle => 'مدل پیش‌فرضی نیست';

  @override
  String get ticketStartNoModelBody =>
      'شروع تیکت با هوش مصنوعی از مدل پیش‌فرض فضای کاری استفاده می‌کند و هیچ مدلی تنظیم نشده است. یک مدل را در تنظیمات انتخاب کنید و دوباره شروع کنید.';

  @override
  String get ticketStartOpenModels => 'باز کردن تنظیمات مدل';

  @override
  String deleteTicketConfirm(String title) {
    return '«⁨$title⁩» حذف شود؟ این کار برگشت‌ناپذیر است.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'خطا در حذف تیکت: ⁨$error⁩';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return '«⁨$name⁩» حذف شود؟ مخزن‌های پیوندشده روی دیسک دست نخورده می‌مانند.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'خطا در حذف فضای کاری: ⁨$error⁩';
  }

  @override
  String get indexCode => 'ایندکس کد';

  @override
  String get indexNoGrammars => 'دستور زبان‌های کد نصب نشده‌اند';

  @override
  String get indexFailed => 'ایندکس ناموفق بود';

  @override
  String indexedSymbolsCount(int count) {
    return '$count نماد ایندکس شد';
  }

  @override
  String get nodeConfigReducer => 'کاهنده';

  @override
  String get nodeConfigReducerHelp =>
      'چگونه ادغام شود وقتی این کلید خروجی از قبل مقدار دارد';

  @override
  String get nodeConfigTimeoutMs => 'مهلت (ms)';

  @override
  String get nodeConfigRetryAttempts => 'تعداد تلاش مجدد';

  @override
  String get nodeConfigContinueOnFail => 'ادامه اگر این گام ناموفق شد';

  @override
  String get nodeConfigOutputSchema => 'شِمای خروجی (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema که خروجی گام باید برآورده کند';

  @override
  String get nodeConfigBackupRetentionDays =>
      'حذف پشتیبان‌های قدیمی‌تر از (روز)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'فقط پشتیبان‌های همین فضای کاری حذف می‌شوند. تعداد روز مثبت وارد کنید.';

  @override
  String get diffLineDisplay => 'خطوط بلند در دیف‌ها';

  @override
  String get diffLineDisplayDescription =>
      'خطوط بلند را بپیچید یا افقی پیمایش کنید';

  @override
  String get diffLineWrap => 'شکستن خط';

  @override
  String get diffLineScroll => 'پیمایش افقی';

  @override
  String get actions => 'کنش‌ها';

  @override
  String get activate => 'فعال‌سازی';

  @override
  String get activity => 'فعالیت';

  @override
  String get activitySearchHint => 'جستجوی فعالیت';

  @override
  String get activityNoMatches => 'هیچ فعالیتی با فیلترهای شما جور نیست';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end از $total';
  }

  @override
  String get activityPreviousPage => 'صفحهٔ قبلی';

  @override
  String get activityNextPage => 'صفحهٔ بعدی';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP ⁨$ip⁩';
  }

  @override
  String activityFilterCountry(String country) {
    return 'کشور ⁨$country⁩';
  }

  @override
  String get activitySavedWorkspaceLogo => 'لوگوی فضای کاری ذخیره شد';

  @override
  String activityVerbCreated(String target) {
    return '⁨$target⁩ ایجاد شد';
  }

  @override
  String activityVerbUpdated(String target) {
    return '⁨$target⁩ به‌روزرسانی شد';
  }

  @override
  String activityVerbDeleted(String target) {
    return '⁨$target⁩ حذف شد';
  }

  @override
  String activityVerbAdded(String target) {
    return '⁨$target⁩ افزوده شد';
  }

  @override
  String activityVerbRemoved(String target) {
    return '⁨$target⁩ برداشته شد';
  }

  @override
  String activityVerbInvited(String target) {
    return '⁨$target⁩ دعوت شد';
  }

  @override
  String activityVerbChanged(String target) {
    return '⁨$target⁩ تغییر کرد';
  }

  @override
  String activityVerbStarted(String target) {
    return '⁨$target⁩ شروع شد';
  }

  @override
  String activityVerbStopped(String target) {
    return '⁨$target⁩ متوقف شد';
  }

  @override
  String activityVerbWrote(String target) {
    return '⁨$target⁩ نوشته شد';
  }

  @override
  String get activityTargetAgent => 'عامل';

  @override
  String get activityTargetTicket => 'تیکت';

  @override
  String get activityTargetWorkspace => 'فضای کاری';

  @override
  String get activityTargetRepository => 'مخزن';

  @override
  String get activityTargetMember => 'عضو';

  @override
  String get activityTargetInvite => 'دعوت';

  @override
  String get activityTargetSpace => 'فضا';

  @override
  String get activityTargetMessage => 'پیام';

  @override
  String get activityTargetCache => 'کش';

  @override
  String get activityTargetFile => 'فایل';

  @override
  String get activityTargetPipeline => 'پایپ‌لاین';

  @override
  String get activityTargetProvider => 'ارائه‌دهنده';

  @override
  String get activityTargetModel => 'مدل';

  @override
  String get activityTargetSkill => 'مهارت';

  @override
  String get activityTargetTodo => 'کار';

  @override
  String get activityTargetMeeting => 'جلسه';

  @override
  String get activityTargetProject => 'پروژه';

  @override
  String get activityTargetTeam => 'تیم';

  @override
  String get activityTargetDevice => 'دستگاه';

  @override
  String get activityTargetPreference => 'ترجیح';

  @override
  String get activityTargetBudget => 'بودجه';

  @override
  String activityVerbApproved(String target) {
    return '⁨$target⁩ تأیید شد';
  }

  @override
  String activityVerbArchived(String target) {
    return '⁨$target⁩ بایگانی شد';
  }

  @override
  String activityVerbAssigned(String target) {
    return '⁨$target⁩ تخصیص یافت';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'پشتیبان ⁨$target⁩ گرفته شد';
  }

  @override
  String activityVerbCancelled(String target) {
    return '⁨$target⁩ لغو شد';
  }

  @override
  String activityVerbCleared(String target) {
    return '⁨$target⁩ پاک شد';
  }

  @override
  String activityVerbClosed(String target) {
    return '⁨$target⁩ بسته شد';
  }

  @override
  String activityVerbCommitted(String target) {
    return '⁨$target⁩ کامیت شد';
  }

  @override
  String activityVerbCompacted(String target) {
    return '⁨$target⁩ فشرده شد';
  }

  @override
  String activityVerbCompleted(String target) {
    return '⁨$target⁩ کامل شد';
  }

  @override
  String activityVerbConnected(String target) {
    return '⁨$target⁩ متصل شد';
  }

  @override
  String activityVerbContinued(String target) {
    return '⁨$target⁩ ادامه یافت';
  }

  @override
  String activityVerbDisconnected(String target) {
    return '⁨$target⁩ قطع شد';
  }

  @override
  String activityVerbDispatched(String target) {
    return '⁨$target⁩ اعزام شد';
  }

  @override
  String activityVerbDrained(String target) {
    return '⁨$target⁩ تخلیه شد';
  }

  @override
  String activityVerbEnrolled(String target) {
    return '⁨$target⁩ ثبت‌نام شد';
  }

  @override
  String activityVerbEstimated(String target) {
    return '⁨$target⁩ برآورد شد';
  }

  @override
  String activityVerbImported(String target) {
    return '⁨$target⁩ وارد شد';
  }

  @override
  String activityVerbInstalled(String target) {
    return '⁨$target⁩ نصب شد';
  }

  @override
  String activityVerbKilled(String target) {
    return '⁨$target⁩ کشته شد';
  }

  @override
  String activityVerbMarked(String target) {
    return '⁨$target⁩ علامت‌گذاری شد';
  }

  @override
  String activityVerbMerged(String target) {
    return '⁨$target⁩ ادغام شد';
  }

  @override
  String activityVerbOpened(String target) {
    return '⁨$target⁩ باز شد';
  }

  @override
  String activityVerbPaused(String target) {
    return '⁨$target⁩ مکث شد';
  }

  @override
  String activityVerbPolled(String target) {
    return '⁨$target⁩ نظرسنجی شد';
  }

  @override
  String activityVerbPrepared(String target) {
    return '⁨$target⁩ آماده شد';
  }

  @override
  String activityVerbProcessed(String target) {
    return '⁨$target⁩ پردازش شد';
  }

  @override
  String activityVerbPublished(String target) {
    return '⁨$target⁩ منتشر شد';
  }

  @override
  String activityVerbRefined(String target) {
    return '⁨$target⁩ پالایش شد';
  }

  @override
  String activityVerbRefreshed(String target) {
    return '⁨$target⁩ تازه‌سازی شد';
  }

  @override
  String activityVerbRegistered(String target) {
    return '⁨$target⁩ ثبت شد';
  }

  @override
  String activityVerbRenamed(String target) {
    return '⁨$target⁩ تغییر نام یافت';
  }

  @override
  String activityVerbReordered(String target) {
    return 'ترتیب ⁨$target⁩ عوض شد';
  }

  @override
  String activityVerbResponded(String target) {
    return 'به ⁨$target⁩ پاسخ داده شد';
  }

  @override
  String activityVerbRestored(String target) {
    return '⁨$target⁩ بازیابی شد';
  }

  @override
  String activityVerbResumed(String target) {
    return '⁨$target⁩ از سر گرفته شد';
  }

  @override
  String activityVerbRetried(String target) {
    return '⁨$target⁩ دوباره تلاش شد';
  }

  @override
  String activityVerbReverted(String target) {
    return '⁨$target⁩ برگردانده شد';
  }

  @override
  String activityVerbReviewed(String target) {
    return '⁨$target⁩ بازبینی شد';
  }

  @override
  String activityVerbRan(String target) {
    return '⁨$target⁩ اجرا شد';
  }

  @override
  String activityVerbSelected(String target) {
    return '⁨$target⁩ انتخاب شد';
  }

  @override
  String activityVerbSent(String target) {
    return '⁨$target⁩ فرستاده شد';
  }

  @override
  String activityVerbStaged(String target) {
    return '⁨$target⁩ مرحله‌بندی شد';
  }

  @override
  String activityVerbSteered(String target) {
    return '⁨$target⁩ هدایت شد';
  }

  @override
  String activityVerbSubmitted(String target) {
    return '⁨$target⁩ ارسال شد';
  }

  @override
  String activityVerbSynced(String target) {
    return '⁨$target⁩ همگام شد';
  }

  @override
  String activityVerbToggled(String target) {
    return 'وضعیت ⁨$target⁩ عوض شد';
  }

  @override
  String activityVerbUninstalled(String target) {
    return '⁨$target⁩ حذف نصب شد';
  }

  @override
  String activityVerbUnstaged(String target) {
    return '⁨$target⁩ از مرحله خارج شد';
  }

  @override
  String get activityTargetActionPolicy => 'سیاست کنش';

  @override
  String get activityTargetGoalRun => 'اجرای هدف';

  @override
  String get activityTargetRunLog => 'گزارش اجرا';

  @override
  String get activityTargetWorkingMemory => 'حافظهٔ کاری';

  @override
  String get activityTargetRoutingPolicy => 'سیاست مسیریابی';

  @override
  String get activityTargetAutonomy => 'خودمختاری';

  @override
  String get activityTargetCalendar => 'تقویم';

  @override
  String get activityTargetChecker => 'بررسی‌کننده';

  @override
  String get activityTargetEditor => 'ویرایشگر';

  @override
  String get activityTargetConfirmation => 'تأیید';

  @override
  String get activityTargetTunnel => 'تونل';

  @override
  String get activityTargetConversation => 'گفتگو';

  @override
  String get activityTargetCredentials => 'اعتبارنامه‌ها';

  @override
  String get activityTargetDictation => 'دیکته';

  @override
  String get activityTargetAgentRun => 'اجرای عامل';

  @override
  String get activityTargetEvalSuite => 'مجموعهٔ ارزیابی';

  @override
  String get activityTargetWorker => 'کارگر';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'سرور MCP';

  @override
  String get activityTargetMemoryAccessGrant => 'مجوز دسترسی حافظه';

  @override
  String get activityTargetMemoryDomain => 'دامنهٔ حافظه';

  @override
  String get activityTargetMemoryFact => 'واقعیت حافظه';

  @override
  String get activityTargetMemoryPolicy => 'سیاست حافظه';

  @override
  String get activityTargetFeed => 'خوراک';

  @override
  String get activityTargetNote => 'یادداشت';

  @override
  String get activityTargetPipelineRun => 'اجرای پایپ‌لاین';

  @override
  String get activityTargetPipelineTrigger => 'تریگر پایپ‌لاین';

  @override
  String get activityTargetPlan => 'برنامه';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'بازبینی';

  @override
  String get activityTargetProcess => 'فرایند';

  @override
  String get activityTargetProviderPolicy => 'سیاست ارائه‌دهنده';

  @override
  String get activityTargetReaction => 'واکنش';

  @override
  String get activityTargetReviewSpace => 'فضای بازبینی';

  @override
  String get activityTargetReviewStudio => 'استودیوی بازبینی';

  @override
  String get activityTargetServerData => 'دادهٔ سرور';

  @override
  String get activityTargetSoundscape => 'منظر صوتی';

  @override
  String get activityTargetSession => 'نشست';

  @override
  String get activityTargetTerminal => 'ترمینال';

  @override
  String get activityTargetTicketLink => 'پیوند تیکت';

  @override
  String get activityTargetTicketSync => 'همگام‌سازی تیکت';

  @override
  String get activityTargetProfile => 'نمایه';

  @override
  String get activityTargetVoiceProfile => 'نمایهٔ صوتی';

  @override
  String get activityTargetWeather => 'پیش‌بینی هوا';

  @override
  String get activityTargetWorkProduct => 'محصول کار';

  @override
  String get activityChangedMemberRole => 'نقش یک عضو تغییر کرد';

  @override
  String get activityChangedMemberRepoAccess => 'دسترسی مخزن یک عضو تغییر کرد';

  @override
  String get activityRefreshedWeather => 'پیش‌بینی هوا تازه‌سازی شد';

  @override
  String get activitySetWeatherLocation => 'موقعیت هوا تنظیم شد';

  @override
  String get activityClearedWeatherLocation => 'موقعیت هوا پاک شد';

  @override
  String get activityMarkedAllArticlesRead =>
      'همهٔ مقاله‌ها خوانده‌شده علامت خوردند';

  @override
  String get activityMarkedArticleRead => 'یک مقاله خوانده‌شده علامت خورد';

  @override
  String get activityUpdatedSavedArticle =>
      'یک مقالهٔ ذخیره‌شده به‌روزرسانی شد';

  @override
  String get activityTookOverSession => 'نشست تصاحب شد';

  @override
  String get activityHandedBackSession => 'نشست بازگردانده شد';

  @override
  String get activityCommittedAndPushed => 'کامیت و پوش شد';

  @override
  String get activityBackedUpServer => 'از دادهٔ سرور پشتیبان گرفته شد';

  @override
  String get activityRespondedToInvitation => 'به دعوت رویداد پاسخ داده شد';

  @override
  String get activityDisconnectedCalendar => 'تقویم قطع شد';

  @override
  String get activityMarkedFileViewed => 'یک فایل دیده‌شده علامت خورد';

  @override
  String get activityRespondedToApproval => 'به درخواست تأیید پاسخ داده شد';

  @override
  String get activityChangedTunnel => 'تنظیم تونل تغییر کرد';

  @override
  String get activitySentMessageToAgent => 'پیامی به عامل فرستاده شد';

  @override
  String get activityOpenedReviewSpace => 'فضای بازبینی باز شد';

  @override
  String get activityOpenedStandingConversation => 'گفتگوی پایدار باز شد';

  @override
  String get activityStartedRecording => 'ضبط شروع شد';

  @override
  String get activityStoppedRecording => 'ضبط متوقف شد';

  @override
  String get activityToggledMcpServer => 'وضعیت سرور MCP عوض شد';

  @override
  String get activitySavedApiKey => 'یک کلید API ذخیره شد';

  @override
  String get activityRemovedProviderCredential =>
      'یک اعتبارنامهٔ ارائه‌دهنده برداشته شد';

  @override
  String get activityUpdatedLinkedRepos => 'مخزن‌های پیوندشده به‌روزرسانی شدند';

  @override
  String get activityUnlinkedRepo => 'یک مخزن از پیوند خارج شد';

  @override
  String get activityUpdatedActionItem => 'یک مورد اقدام به‌روزرسانی شد';

  @override
  String get activityAdoptedFirstModelPick =>
      'مدلی انتخاب شد که پیش‌فرض فضای کاری شد';

  @override
  String adRulesCount(int count) {
    return '$count قاعدهٔ تبلیغ';
  }

  @override
  String get adapter => 'آداپتور';

  @override
  String get adapters => 'آداپتورها';

  @override
  String get adaptersAutoDetected =>
      'اجراکننده‌های عامل روی این ماشین به‌صورت خودکار تشخیص داده شدند. CLIهای جاافتاده را نصب کنید تا اجراکننده‌های بیشتری فعال شوند.';

  @override
  String get add => 'افزودن';

  @override
  String get addAComment => 'افزودن نظر';

  @override
  String get addAReaction => 'افزودن واکنش';

  @override
  String get addASuggestion => 'افزودن پیشنهاد';

  @override
  String get addEmoji => 'افزودن اموجی';

  @override
  String get addFeed => 'افزودن خوراک';

  @override
  String get addressBarHint => 'یک URL وارد کنید';

  @override
  String get addFromFile => 'افزودن از فایل';

  @override
  String get addGif => 'افزودن GIF';

  @override
  String get addLocalCheckoutDescription =>
      'یک checkout محلی اضافه کنید تا از این فضای کاری هدفش کنید.';

  @override
  String get addRepository => 'افزودن مخزن';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'افزودن $count مخزن',
      one: 'افزودن مخزن',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'پوشه‌های ماشینِ در حال اجرای سرور را مرور کنید و checkoutهای git را برای ثبت انتخاب کنید.';

  @override
  String get selectThisFolder => 'انتخاب این پوشه';

  @override
  String get deselectThisFolder => 'لغو انتخاب این پوشه';

  @override
  String get goUp => 'بالا';

  @override
  String get noSubfoldersHere => 'اینجا زیرپوشه‌ای نیست';

  @override
  String get notAGitRepository => 'این پوشه یک مخزن git نیست.';

  @override
  String get addToken => 'افزودن توکن';

  @override
  String get addWorkspace => 'افزودن فضای کاری';

  @override
  String get addWorkspaceEllipsis => 'افزودن فضای کاری…';

  @override
  String get added => 'افزوده شد';

  @override
  String get addingEllipsis => 'در حال افزودن…';

  @override
  String get agent => 'عامل';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گفتگو',
      one: '1 گفتگو',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count در حال کار',
      one: '1 در حال کار',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'نمایش گفتگوهای فرعی';

  @override
  String get conversationHideChildren => 'پنهان کردن گفتگوهای فرعی';

  @override
  String conversationTreeMenu(String title) {
    return 'گزینه‌ها برای $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'باز کردن $parent';
  }

  @override
  String get childConversationParent => 'گفتگوی والد';

  @override
  String get childConversationClose => 'بستن';

  @override
  String get childConversationTask => 'کار';

  @override
  String get agentName => 'نام عامل';

  @override
  String get agents => 'عامل‌ها';

  @override
  String get usersMentionSection => 'افراد';

  @override
  String get ticketsMentionSection => 'تیکت‌ها';

  @override
  String get pullRequestsMentionSection => 'Pull requestها';

  @override
  String get meetingsMentionSection => 'جلسات';

  @override
  String get entityRefTicketFallback => 'تیکت';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'جلسه';

  @override
  String get aiReview => 'بازبینی AI';

  @override
  String get all => 'همه';

  @override
  String get allCommits => 'همهٔ کامیت‌ها';

  @override
  String get allSources => 'همهٔ منابع';

  @override
  String get allow => 'اجازه';

  @override
  String get apiKeys => 'کلیدهای API';

  @override
  String get appFont => 'فونت برنامه';

  @override
  String get appLogLevelDebugDescription =>
      'ردهای جزئی اضافه می‌کند — برای توسعه.';

  @override
  String get appLogLevelDebugLabel => 'اشکال‌زدایی';

  @override
  String get appLogLevelErrorDescription => 'فقط خطاها و استثناهای غیرمنتظره.';

  @override
  String get appLogLevelErrorLabel => 'خطا';

  @override
  String get appLogLevelInfoDescription =>
      'پیام‌های چرخهٔ حیات و وضعیت را اضافه می‌کند.';

  @override
  String get appLogLevelInfoLabel => 'اطلاعات';

  @override
  String get appLogLevelNoneDescription => 'هیچ خروجی کنسولی.';

  @override
  String get appLogLevelNoneLabel => 'هیچ';

  @override
  String get appLogLevelVerboseDescription =>
      'همه‌چیز. بسیار پرسر‌و‌صدا — فقط برای اشکال‌زدایی.';

  @override
  String get appLogLevelVerboseLabel => 'پرجزئیات';

  @override
  String get appLogLevelWarningDescription =>
      'هشدارها و مسائل قابل بازیابی را اضافه می‌کند.';

  @override
  String get appLogLevelWarningLabel => 'هشدار';

  @override
  String get appearanceLanguage => 'ظاهر و زبان';

  @override
  String get apply => 'اعمال';

  @override
  String get approve => 'تأیید';

  @override
  String get quickApprovePullRequest => 'تأیید این pull request';

  @override
  String get githubBotAccount => 'ربات';

  @override
  String get agentApprovalRequired => 'نیاز به تأیید';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد دیگر در انتظار',
      one: '1 مورد دیگر در انتظار',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'تأییدشده';

  @override
  String get articleNoun => 'مقاله';

  @override
  String get articlesSubscribed => 'مقاله‌ها در خوراک‌های اشتراک‌شده.';

  @override
  String get askAi => 'پرسش از AI';

  @override
  String get askAiReviewDescription => 'از AI بخواهید این PR را بازبینی کند';

  @override
  String get assignees => 'تخصیص‌یافته‌ها';

  @override
  String get attachImage => 'پیوست تصویر';

  @override
  String get audioInput => 'ورودی صدا';

  @override
  String get audioOutput => 'خروجی صدا';

  @override
  String get authenticationToken => 'توکن احراز هویت';

  @override
  String get autoRecommended => 'خودکار (پیشنهادی)';

  @override
  String get available => 'در دسترس';

  @override
  String get back => 'بازگشت';

  @override
  String get backLabel => 'بازگشت';

  @override
  String get backend => 'بک‌اند';

  @override
  String get blockAdsTrackers => 'مسدود کردن تبلیغات، ردیاب‌ها و بنرهای کوکی';

  @override
  String get blocking => 'مسدودسازی';

  @override
  String get bookmarkLabel => 'نشانک';

  @override
  String get briefDescription => 'شرح کوتاه';

  @override
  String get bugLabel => 'باگ';

  @override
  String get bundledDefaultsNeverUpdated =>
      'پیش‌فرض‌های همراه — هرگز به‌روزرسانی نشده';

  @override
  String get cancel => 'لغو';

  @override
  String get cancelEdit => 'لغو ویرایش';

  @override
  String get categoryNavigation => 'ناوبری';

  @override
  String get change => 'تغییر';

  @override
  String get changesRequested => 'درخواست تغییرات';

  @override
  String get spacesMentionSection => 'فضاها';

  @override
  String get checkForUpdates => 'بررسی به‌روزرسانی';

  @override
  String get checking => 'در حال بررسی';

  @override
  String get checkingEllipsis => 'در حال بررسی…';

  @override
  String get chooseAppFont => 'انتخاب فونت برنامه';

  @override
  String get chooseCodeFont => 'انتخاب فونت کد';

  @override
  String get clear => 'پاک کردن';

  @override
  String get clickToRetry => 'برای تلاش مجدد کلیک کنید';

  @override
  String get close => 'بستن';

  @override
  String get closeEsc => 'بستن (Esc)';

  @override
  String get closeReader => 'بستن خواننده';

  @override
  String get closed => 'بسته';

  @override
  String get codeFont => 'فونت کد';

  @override
  String get codeFontLigatures => 'لیگاتور فونت کد';

  @override
  String get codeFontLigaturesDescription =>
      'لیگاتورهای برنامه‌نویسی (⁨=>⁩، ⁨!=⁩، ⁨->⁩) را در کد و دیف به‌صورت گلیف ترکیبی نشان بده';

  @override
  String get markdownTabSize => 'اندازه Tab';

  @override
  String get markdownTabSizeDescription =>
      'تعداد فاصله‌هایی که کلید Tab هنگام نوشتن Markdown ایجاد می‌کند';

  @override
  String get collapse => 'جمع کردن';

  @override
  String get commandPalette => 'پالت فرمان';

  @override
  String get commandPaletteOrgMembers => 'اعضای سازمان';

  @override
  String get commandPaletteBrowseTeam => 'مرور تیم';

  @override
  String get commandPaletteBrowseTeamDesc => 'دیدن همهٔ اعضای سازمان';

  @override
  String get compactDone => 'گفتگو فشرده شد. تاریخچهٔ قبلی در یک خلاصه جمع شد.';

  @override
  String get compactNothing =>
      'هنوز چیزی برای فشرده کردن نیست. گفتگو هنوز کوتاه است.';

  @override
  String get compactBusy =>
      'یک عامل هنوز کار می‌کند. پس از پایان نوبت فشرده کنید.';

  @override
  String get compactUnavailable => 'فشرده‌سازی روی این سرور در دسترس نیست.';

  @override
  String get commandsMentionSection => 'فرمان‌ها';

  @override
  String get comment => 'نظر';

  @override
  String get commentOnThisFile => 'نظر روی این فایل';

  @override
  String get commented => 'نظر داده شد';

  @override
  String get commits => 'کامیت‌ها';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'نمایش آخرین ⁨$loaded⁩ از ⁨$total⁩ کامیت';
  }

  @override
  String get prCloneProgressCloningTitle => 'در حال کلون مخزن';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'این PR $fileCount فایل را تغییر می‌دهد که از حد GitHub API بیشتر است. در حال کلون محلی مخزن…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'این PR از حد فایل GitHub API بیشتر است. در حال کلون محلی مخزن…';

  @override
  String get prCloneProgressFetchingTitle => 'در حال واکشی refهای PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'در حال واکشی شاخهٔ پایه و ref سر PR…';

  @override
  String get prCloneProgressComputingTitle => 'در حال محاسبهٔ دیف';

  @override
  String get prCloneProgressComputingSubtitle =>
      'در حال اجرای git diff به‌صورت محلی…';

  @override
  String get prCloneProgressErrorTitle => 'بارگذاری دیف ناموفق بود';

  @override
  String get prCloneProgressErrorSubtitle =>
      'هنگام کلون یا محاسبهٔ دیف خطایی رخ داد. تازه‌سازی را امتحان کنید.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'هنوز در حال کار… $elapsed گذشته';
  }

  @override
  String confidenceLabel(int percent) {
    return 'اطمینان: $percent٪';
  }

  @override
  String get configuredLabel => 'پیکربندی شد.';

  @override
  String get confirmedBy => 'تأییدشده توسط';

  @override
  String get consensus => 'اجماع';

  @override
  String get contentHint => 'چه چیزی باید به خاطر سپرده شود';

  @override
  String get contentLabel => 'محتوا';

  @override
  String get contentMarkdown => 'محتوا (Markdown)';

  @override
  String get continueLabel => 'ادامه';

  @override
  String get conversationMode => 'حالت';

  @override
  String cookieRulesCount(int count) {
    return '$count قاعدهٔ کوکی';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'برای تأیید، $value را تایپ کنید.';
  }

  @override
  String get copied => 'کپی شد!';

  @override
  String get copy => 'کپی';

  @override
  String get copyAddress => 'کپی نشانی';

  @override
  String get copyBaseBranchTooltip => 'کپی نام شاخهٔ پایه';

  @override
  String get copyHeadBranchTooltip => 'کپی نام شاخهٔ سر';

  @override
  String couldNotListDevices(String error) {
    return 'فهرست دستگاه‌ها ممکن نشد: ⁨$error⁩';
  }

  @override
  String get create => 'ایجاد';

  @override
  String get createOrSelectWorkspace =>
      'پیش از افزودن مخزن، یک فضای کاری ایجاد یا انتخاب کنید.';

  @override
  String get createPullRequest => 'ایجاد pull request';

  @override
  String get createdByMe => 'ایجادشده توسط من';

  @override
  String get currentParticipants => 'مشارکت‌کنندگان فعلی';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز پیش',
      one: '1 روز پیش',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'غیرفعال‌سازی';

  @override
  String get delete => 'حذف';

  @override
  String get deleteSpace => 'حذف فضا';

  @override
  String deleteConfirmName(String name) {
    return '«⁨$name⁩» حذف شود؟';
  }

  @override
  String get deleteFact => 'حذف واقعیت';

  @override
  String get deleteFeedBody =>
      'این خوراک و همهٔ مقاله‌های کش‌شده‌اش حذف می‌شوند. مقاله‌های نشانک‌شده از این خوراک هم برداشته می‌شوند.';

  @override
  String deleteFeedConfirm(String name) {
    return '«⁨$name⁩» حذف شود؟';
  }

  @override
  String get deletePolicy => 'حذف سیاست';

  @override
  String get deletePolicyConfirm =>
      'این سیاست حذف شود؟ این کار برگشت‌ناپذیر است.';

  @override
  String deleteTopicConfirm(String topic) {
    return '«⁨$topic⁩» حذف شود؟ این کار برگشت‌ناپذیر است.';
  }

  @override
  String get deleteWorkspace => 'حذف فضای کاری';

  @override
  String get deny => 'رد';

  @override
  String get detailsLabel => 'جزئیات';

  @override
  String get descriptionLabel => 'شرح';

  @override
  String detectedBackend(String label) {
    return 'تشخیص‌داده‌شده: ⁨$label⁩';
  }

  @override
  String get detectedRunners => 'اجراکننده‌های تشخیص‌داده‌شده';

  @override
  String get detectingInputDevices => 'در حال تشخیص دستگاه‌های ورودی…';

  @override
  String detectionFailed(String error) {
    return 'تشخیص ناموفق: ⁨$error⁩';
  }

  @override
  String get disabled => 'غیرفعال';

  @override
  String get discover => 'کشف';

  @override
  String get dismissed => 'نادیده گرفته شد';

  @override
  String get domainHint => 'مثلاً ⁨api-performance⁩';

  @override
  String get domainLabel => 'دامنه';

  @override
  String get download => 'دانلود';

  @override
  String get downloadingLabel => 'در حال دانلود';

  @override
  String downloadingModel(int pct) {
    return 'در حال دانلود مدل… $pct٪';
  }

  @override
  String get draft => 'پیش‌نویس';

  @override
  String get draftLabel => 'پیش‌نویس';

  @override
  String get edit => 'ویرایش';

  @override
  String get edited => 'ویرایش‌شده';

  @override
  String get editMessage => 'ویرایش پیام';

  @override
  String get revertToThere => 'بازگردانی تا آنجا';

  @override
  String get sendAsNewMessage => 'ارسال به‌عنوان پیام جدید';

  @override
  String get editMessageChoiceBody =>
      'بازگردانی پیام‌های بعد از این را پنهان می‌کند و فایل‌های عامل را برمی‌گرداند. می‌توانید آن را واگرد کنید. ارسال به‌عنوان پیام جدید گفتگو را همان‌طور که هست نگه می‌دارد.';

  @override
  String get deleteMessage => 'حذف پیام';

  @override
  String get deleteMessageConfirm =>
      'این پیام حذف شود؟ این کار برگشت‌ناپذیر است.';

  @override
  String get messageDeleted => 'پیام حذف شد';

  @override
  String get searchInConversation => 'جستجو در گفتگو';

  @override
  String get searchMessagesHint => 'جستجوی پیام‌ها…';

  @override
  String get noMessagesFound => 'پیامی یافت نشد';

  @override
  String get editFact => 'ویرایش واقعیت';

  @override
  String get editPolicy => 'ویرایش سیاست';

  @override
  String get editSuggestedCodeHint => 'ویرایش کد پیشنهادی…';

  @override
  String get editSuggestion => 'ویرایش پیشنهاد';

  @override
  String get egArchitect => 'مثلاً ⁨architect⁩';

  @override
  String get egControlCenter => 'مثلاً ⁨control-center⁩';

  @override
  String get egPlatform => 'مثلاً Platform';

  @override
  String get egSamuelAlev => 'مثلاً ⁨SamuelAlev⁩';

  @override
  String get egTheVerge => 'مثلاً The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'نصب ناموفق: ⁨$error⁩';
  }

  @override
  String get embeddingInstalled =>
      'مدل امبدینگ محلی نصب شد. جستجوی ترکیبی فعال است.';

  @override
  String get embeddingModel => 'مدل امبدینگ (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'نصب نشده. جستجو تا فعال‌سازی فقط کلیدواژه‌ای است.';

  @override
  String get embeddingRedownloadBody =>
      'فایل‌های مدل موجود حذف و دوباره دانلود می‌شوند. جستجوی معنایی تا پایان دانلود در دسترس نیست.';

  @override
  String get embeddingRemoveBody =>
      'جستجوی معنایی تا نصب مجدد غیرفعال می‌شود. هر وقت می‌توانید دوباره نصب کنید.';

  @override
  String get speakerDiarization => 'تفکیک گوینده';

  @override
  String get diarizationModel => 'مدل تفکیک گوینده';

  @override
  String get diarizationInstalled =>
      'نصب‌شده — گویندگان را در رونوشت جلسه نام‌گذاری می‌کند';

  @override
  String get diarizationNotInstalled => 'نصب نشده — گویندگان جلسه جدا نمی‌شوند';

  @override
  String diarizationInstallFailed(String error) {
    return 'نصب ناموفق: ⁨$error⁩';
  }

  @override
  String get redownloadDiarizationModel => 'دانلود دوبارهٔ مدل تفکیک گوینده';

  @override
  String get diarizationRedownloadBody =>
      'مدل‌های تفکیک فعلی حذف و دوباره دانلود می‌شوند.';

  @override
  String get removeDiarizationModel => 'حذف مدل تفکیک گوینده';

  @override
  String get diarizationRemoveBody =>
      'مدل‌های تفکیک روی دستگاه حذف می‌شوند. رونوشت‌های از قبل تولیدشده دست نخورده می‌مانند.';

  @override
  String get enableNotifications => 'فعال‌سازی اعلان‌ها';

  @override
  String get enableSandboxing => 'فعال‌سازی سندباکس';

  @override
  String get enabled => 'فعال';

  @override
  String errorWithDetail(String error) {
    return 'خطا: ⁨$error⁩';
  }

  @override
  String get expand => 'گستردن';

  @override
  String extractingModel(int pct) {
    return 'در حال استخراج مدل… $pct٪';
  }

  @override
  String get fact => 'واقعیت';

  @override
  String factCount(int count) {
    return '$count واقعیت';
  }

  @override
  String factCountPlural(int count) {
    return '$count واقعیت';
  }

  @override
  String get facts => 'واقعیت‌ها';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount واقعیت · $policyCount سیاست';
  }

  @override
  String get failed => 'ناموفق';

  @override
  String get failedToLoad => 'بارگذاری ناموفق بود';

  @override
  String failedToLoadFeeds(String error) {
    return 'بارگذاری خوراک‌ها ناموفق: ⁨$error⁩';
  }

  @override
  String get failedToLoadGifs => 'بارگذاری GIFها ناموفق بود';

  @override
  String failedToLoadLogs(String error) {
    return 'بارگذاری گزارش‌ها ناموفق: ⁨$error⁩';
  }

  @override
  String get failedToLoadRepos => 'بارگذاری مخزن‌ها ناموفق بود';

  @override
  String get failedToLoadWorkspaces => 'بارگذاری فضاهای کاری ناموفق بود';

  @override
  String failedToStartAiReview(String error) {
    return 'شروع بازبینی AI ناموفق: ⁨$error⁩';
  }

  @override
  String get failedToStartMicTest => 'شروع آزمایش میکروفون ناموفق بود.';

  @override
  String failedToSubmitReview(String error) {
    return 'ارسال بازبینی ناموفق: ⁨$error⁩';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'بارگذاری ⁨$name⁩ ناموفق: ⁨$error⁩';
  }

  @override
  String failedWithError(String error) {
    return 'ناموفق: ⁨$error⁩';
  }

  @override
  String get failure => 'شکست';

  @override
  String get feedAlreadyExists => 'خوراکی با این URL از قبل وجود دارد.';

  @override
  String get feedUrlExample => 'مثلاً ⁨https://example.com/feed.xml⁩';

  @override
  String get feedUrlLabel => 'URL خوراک';

  @override
  String feedsCount(int count) {
    return 'خوراک‌ها ($count)';
  }

  @override
  String get filesChanged => 'فایل‌های تغییرکرده';

  @override
  String filesCount(int count) {
    return '$count فایل';
  }

  @override
  String get filesMentionSection => 'فایل‌ها';

  @override
  String get filterFilesHint => 'فیلتر فایل‌ها…';

  @override
  String get filterLists => 'فهرست‌های فیلتر';

  @override
  String get filterSkillsPlaceholder => 'فیلتر مهارت‌ها…';

  @override
  String get finish => 'پایان';

  @override
  String get fix => 'رفع';

  @override
  String get forward => 'جلو';

  @override
  String get general => 'عمومی';

  @override
  String get githubLink => 'پیوند GitHub';

  @override
  String get claudeStatusFetchFailed =>
      'دسترسی به ⁨status.claude.com⁩ ممکن نشد';

  @override
  String get claudeStatusOpenInBrowser => 'باز کردن ⁨status.claude.com⁩';

  @override
  String get githubStatusFetchFailed => 'دسترسی به ⁨githubstatus.com⁩ ممکن نشد';

  @override
  String get githubDegradedTitle => 'GitHub مشکلاتی گزارش می‌کند';

  @override
  String githubDegradedStatusLine(String status) {
    return 'وضعیت GitHub: ⁨$status⁩.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'وضعیت GitHub: ⁨$status⁩. دادهٔ pull request تا بازیابی ممکن است کهنه یا ناقص باشد.';
  }

  @override
  String get githubStatusOpenInBrowser => 'باز کردن ⁨githubstatus.com⁩';

  @override
  String get githubStatusRefresh => 'تازه‌سازی';

  @override
  String githubStatusUpdated(String time) {
    return 'به‌روزرسانی $time';
  }

  @override
  String get kimiStatusFetchFailed => 'دسترسی به ⁨status.moonshot.cn⁩ ممکن نشد';

  @override
  String get kimiStatusOpenInBrowser => 'باز کردن ⁨status.moonshot.cn⁩';

  @override
  String get openaiStatusFetchFailed =>
      'دسترسی به ⁨status.openai.com⁩ ممکن نشد';

  @override
  String get openaiStatusOpenInBrowser => 'باز کردن ⁨status.openai.com⁩';

  @override
  String get serviceStatusMaintenance => 'نگهداری';

  @override
  String get serviceStatusMajorIssues => 'مشکلات عمده';

  @override
  String get serviceStatusMinorIssues => 'مشکلات جزئی';

  @override
  String get serviceStatusOperational => 'عملیاتی';

  @override
  String get serviceStatusOutage => 'قطعی';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'وضعیت سرویس';

  @override
  String get serviceStatusUnknown => 'ناشناخته';

  @override
  String lastChecked(String time) {
    return 'بررسی‌شده $time';
  }

  @override
  String get lastCheckedRecently => 'به‌تازگی بررسی شده';

  @override
  String get giveYourWorkAHome => 'برای کارتان خانه‌ای بسازید.';

  @override
  String get goBack => 'بازگشت';

  @override
  String get goForward => 'جلو';

  @override
  String get googleFonts => 'فونت‌های Google';

  @override
  String get high => 'بالا';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعت پیش',
      one: '1 ساعت پیش',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'اکنون';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count د';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count س';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count ر';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count ماه';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count سال';
  }

  @override
  String get images => 'تصاویر';

  @override
  String get inactive => 'غیرفعال';

  @override
  String get install => 'نصب';

  @override
  String installedVersion(String version) {
    return 'نصب‌شده ⁨$version⁩';
  }

  @override
  String get invite => 'دعوت';

  @override
  String get isolateAgentExecution => 'اجرای عامل را جدا کنید.';

  @override
  String get justNow => 'همین حالا';

  @override
  String get keepSandboxing => 'نگه داشتن سندباکس';

  @override
  String get keybindingAddRepository => 'افزودن مخزن';

  @override
  String get keybindingCommandPalette => 'پالت فرمان';

  @override
  String get keybindingFocusSearch => 'تمرکز روی جستجو';

  @override
  String get keybindingNewWorkspace => 'فضای کاری جدید';

  @override
  String get keybindingNextArticle => 'مقالهٔ بعدی';

  @override
  String get keybindingNextSpace => 'فضای بعدی';

  @override
  String get keybindingNextWorkspace => 'فضای کاری بعدی';

  @override
  String get keybindingOpenArticle => 'باز کردن مقاله';

  @override
  String get keybindingOpenPr => 'باز کردن PR';

  @override
  String get keybindingOpenSettings => 'باز کردن تنظیمات';

  @override
  String get keybindingOpenWorkspace => 'باز کردن فضای کاری';

  @override
  String get keybindingPreviousArticle => 'مقالهٔ قبلی';

  @override
  String get keybindingPreviousSpace => 'فضای قبلی';

  @override
  String get keybindingPreviousWorkspace => 'فضای کاری قبلی';

  @override
  String get keybindingRefresh => 'تازه‌سازی';

  @override
  String get keybindingSendMessage => 'ارسال پیام';

  @override
  String get keybindingToggleBookmark => 'تغییر وضعیت نشانک';

  @override
  String get keybindingToggleTheme => 'تغییر تم';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'تغییر وضعیت تعویض‌گر فضای کاری';

  @override
  String get keybindingWorkspace1 => 'فضای کاری 1';

  @override
  String get keybindingWorkspace2 => 'فضای کاری 2';

  @override
  String get keybindingWorkspace3 => 'فضای کاری 3';

  @override
  String get keybindingWorkspace4 => 'فضای کاری 4';

  @override
  String get keybindingWorkspace5 => 'فضای کاری 5';

  @override
  String get keybindingWorkspace6 => 'فضای کاری 6';

  @override
  String get keybindingWorkspace7 => 'فضای کاری 7';

  @override
  String get keybindingWorkspace8 => 'فضای کاری 8';

  @override
  String get keybindingWorkspace9 => 'فضای کاری 9';

  @override
  String get killRunning => 'کشتن در حال اجرا';

  @override
  String get languageSystem => 'سیستم';

  @override
  String get leaveACommentEllipsis => 'نظری بگذارید…';

  @override
  String get legendLabel => 'راهنما';

  @override
  String get lessLabel => 'کمتر';

  @override
  String get letsPluginTools => 'ابزارهایتان را وصل کنیم.';

  @override
  String get level => 'سطح';

  @override
  String get loadingModels => 'در حال بارگذاری مدل‌ها…';

  @override
  String get logLevel => 'سطح گزارش';

  @override
  String get logs => 'گزارش‌ها';

  @override
  String get low => 'پایین';

  @override
  String get maintenance => 'نگهداری';

  @override
  String get manageParticipants => 'مدیریت مشارکت‌کنندگان';

  @override
  String get manageWorkspaces => 'مدیریت فضاهای کاری';

  @override
  String get reorderWorkspace => 'تغییر ترتیب فضای کاری';

  @override
  String get matchOsAppearance =>
      'با ظاهر سیستم‌عامل هماهنگ کنید یا حالت ثابتی انتخاب کنید.';

  @override
  String get mcpNotAvailableOnServer =>
      'کنترل سرور MCP روی سرور متصل در دسترس نیست.';

  @override
  String get modelManagedOnServer =>
      'این مدل روی میزبان سرور اجرا می‌شود و آنجا مدیریت می‌شود.';

  @override
  String get mcpServer => 'سرور MCP';

  @override
  String get medium => 'متوسط';

  @override
  String get memoryDataHint =>
      'با کار عامل‌ها واقعیت‌ها و سیاست‌ها اینجا ظاهر می‌شوند.';

  @override
  String get merge => 'ادغام';

  @override
  String get merged => 'ادغام‌شده';

  @override
  String get messagePlaceholder => 'پیام… (@ برای منشن، / برای فرمان‌ها)';

  @override
  String get runSettingsDialogTitle => 'مدل و تلاش';

  @override
  String get runSettingsSearchHint => 'جستجوی مدل‌ها';

  @override
  String get runSettingsUseDefault => 'استفاده از پیش‌فرض فضای کاری';

  @override
  String get runSettingsNoDefault => 'هیچ پیش‌فرض فضای کاری تنظیم نشده است';

  @override
  String get runSettingsNoModels =>
      'هیچ مدلی در دسترس نیست. یک ارائه‌دهنده را در تنظیمات متصل کنید.';

  @override
  String get runSettingsEffort => 'تلاش';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'تلاش برای $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model، $lane';
  }

  @override
  String get runSettingsChoose => 'انتخاب مدل';

  @override
  String get composerProviderSignInChip => 'ورود به یک ارائه‌دهنده';

  @override
  String get composerProviderMissingChip => 'هیچ مدلی در دسترس نیست';

  @override
  String get composerProviderNoticeOwner =>
      'هنوز هیچ مدلی در این فضای کاری اجرا نمی‌شود. برای گفتگو با یک عامل، به یک ارائه‌دهندهٔ مدل وارد شوید.';

  @override
  String get composerProviderNoticeMember =>
      'هنوز هیچ مدلی در این فضای کاری اجرا نمی‌شود. از مالک سرور بخواهید به یک ارائه‌دهندهٔ مدل وارد شود تا بتوانید با یک عامل گفتگو کنید.';

  @override
  String get composerProviderNoticeAction => 'باز کردن ارائه‌دهندگان';

  @override
  String get composerProviderSendBlocked =>
      'در این فضای کاری هیچ مدلی اجرا نمی‌شود';

  @override
  String get composerModelsUnknownNotice =>
      'فهرست مدل‌هایی که این فضای کاری می‌تواند اجرا کند خوانده نشد. همچنان می‌توانید پیام بفرستید.';

  @override
  String get composerProviderCheckAgain => 'دوباره بررسی کنید';

  @override
  String get runSettingsModelsUnreadable =>
      'ارائه‌دهندگان مدل هم‌اکنون خوانده نشدند، پس هیچ مدلی نمی‌تواند فهرست شود. دوباره امتحان کنید.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'مدل‌های $lanes خوانده نشدند.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'مدل: $model. تغییر مدل و تلاش';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'مدل: $model، تلاش: $effort. تغییر مدل و تلاش';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (پیش‌فرض فضای کاری)';
  }

  @override
  String get refusalConversationArchived =>
      'این گفتگو بایگانی شده است. برای شروع دوبارهٔ عامل آن، از بایگانی خارجش کنید.';

  @override
  String get refusalSpaceArchived =>
      'این فضا بایگانی شده است. برای شروع دوبارهٔ عامل‌هایش، آن را بازیابی کنید.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'این مدل اکنون پیش‌فرض فضای کاری است. آن را در تنظیمات → فضای کاری → مدل‌ها تغییر دهید.';

  @override
  String get childStateHeld => 'نگه‌داشته‌شده';

  @override
  String get childStateWaiting => 'در انتظار';

  @override
  String get runSettingsMissing => 'ابتدا یک مدل برای این گفتگو انتخاب کنید';

  @override
  String get refusalAgentDepthExceeded =>
      'یک گفتگوی فرعی در این عمق نمی‌تواند گفتگوی فرعی دیگری شروع کند.';

  @override
  String get refusalAgentRosterFull =>
      'این گفتگو به حداکثر تعداد گفتگوهای فرعی باز که می‌تواند داشته باشد رسیده است. ابتدا یکی از آن‌ها را ببندید.';

  @override
  String get refusalAgentMessageTooLong =>
      'آن پیام برای ارسال به یک عامل خیلی طولانی است.';

  @override
  String get refusalAgentRateLimited =>
      'پیام‌های زیادی همزمان به آن عامل فرستاده شده است. کمی صبر کنید و دوباره امتحان کنید.';

  @override
  String get refusalAgentReplyCycle => 'آن عامل‌ها از قبل منتظر یکدیگرند.';

  @override
  String get refusalAgentBadReply => 'آن پاسخ با هیچ پرسش باز مطابقت ندارد.';

  @override
  String get refusalAgentQuestionAnswered => 'آن پرسش از قبل پاسخ دارد.';

  @override
  String get refusalAgentTitleTaken =>
      'گفتگوی فرعی دیگری اینجا از قبل این عنوان را دارد.';

  @override
  String get refusalAgentTitleInvalid =>
      'عنوان گفتگوی فرعی باید بین ۱ تا ۸۰ نویسه باشد و نمی‌تواند parent، all یا you باشد.';

  @override
  String get refusalAgentUnknownTitle =>
      'هیچ گفتگوی فرعی اینجا این عنوان را ندارد.';

  @override
  String get refusalAgentChildClosed =>
      'آن گفتگوی فرعی بسته شده و دیگر پیامی نمی‌پذیرد.';

  @override
  String get refusalConversationNotChild =>
      'فقط یک گفتگوی فرعی را می‌توان به این روش متوقف یا بسته کرد.';

  @override
  String get refusalConversationChildMode =>
      'حالت یک گفتگوی فرعی را نمی‌توان تغییر داد.';

  @override
  String get refusalConversationChildTarget =>
      'گفتگوی فرعی را اینجا نمی‌توان استفاده کرد. گفتگویی را انتخاب کنید که به آن تعلق دارد.';

  @override
  String get refusalConversationChildArchive =>
      'گفتگوی فرعی همراه با گفتگوی والدش بایگانی می‌شود. به جای آن بستنش را انتخاب کنید.';

  @override
  String get refusalPlanAlreadyDecided =>
      'این برنامه از قبل تأیید، رد یا جایگزین شده است.';

  @override
  String get refusalPipelineRunNotYours =>
      'فقط شخصی که این اجرا از طرف او عمل می‌کند می‌تواند آن را تغییر دهد.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'سقف جدید باید بالاتر از سقف فعلی و مبلغ خرج‌شده باشد و حداکثر $ceiling باشد.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'کسی پیش‌تر سقف را بالا برده است. سقف جدید را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'سرور این تنظیم را نگه می‌دارد؛ اینجا نمی‌توان آن را تغییر داد.';

  @override
  String get refusalAgentTurnCeiling =>
      'این گفتگو و گفتگوهای فرعی‌اش به حد پیام‌های مجاز برای یک نوبت رسیده‌اند. پس از شروع نوبت بعدی گفتگوی اصلی دوباره تلاش کنید.';

  @override
  String get refusalAgentBusBusy =>
      'این گفتگو و گفتگوهای فرعی‌اش مشغول‌اند. لحظه‌ای دیگر دوباره تلاش کنید.';

  @override
  String get refusalRunSettingsUnavailable =>
      'این فضای کاری دیگر نمی‌تواند آن مدل را اجرا کند. مدل دیگری انتخاب کنید و دوباره تلاش کنید.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'مدل پیش‌فرض فضای کاری روی این سرور قابل اجرا نیست. برای این گفتگو یک مدل انتخاب کنید، یا پیش‌فرض را در تنظیمات → فضای کاری → مدل‌ها تغییر دهید.';

  @override
  String get refusalModelOverrideInvalid =>
      'این سرور آن مدل را نمی‌شناسد. مدلی از فهرست انتخاب کنید.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'آن بودجه معتبر نیست. حد ماهانه و آستانهٔ هشدار را بررسی کنید.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'این فضای کاری نمی‌تواند آن مدل بررسی‌کننده را اجرا کند. بررسی‌کننده‌ای دیگر انتخاب کنید.';

  @override
  String get refusalConversationChildFork =>
      'یک گفتگوی فرعی را نمی‌توان شاخه‌بندی کرد. به جای آن گفتگوی اصلی‌اش را شاخه‌بندی کنید.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'فقط شخصی که این عامل برای او کار می‌کند یا مدیر فضای کاری می‌تواند به این درخواست پاسخ دهد.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'این نوع اقدام همیشه می‌پرسد. یک قاعده نمی‌تواند آن را مجاز کند.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap بالاترین سقفی است که یک اجرا می‌تواند داشته باشد.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'این تیکت از قبل با هوش مصنوعی شروع شده است.';

  @override
  String get refusalTicketClosed =>
      'یک تیکت بسته را نمی‌توان با هوش مصنوعی شروع کرد.';

  @override
  String get refusalTicketSpaceMissing =>
      'این تیکت فضایی ندارد که گفتگو در آن شروع شود.';

  @override
  String get navConversations => 'فضاها';

  @override
  String get microphonePermissionDenied => 'مجوز میکروفون رد شد.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقه پیش',
      one: '1 دقیقه پیش',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'مدل';

  @override
  String get modified => 'تغییریافته';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ماه پیش',
      one: '1 ماه پیش',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'بیشتر';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'نام';

  @override
  String get nameAndUrlRequired => 'نام و URL لازم است';

  @override
  String get nameLabel => 'نام';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'سندباکس بومی روی ⁨$platform⁩ در دسترس است.';
  }

  @override
  String get nativeSandboxNeedsInstall => 'نصب سندباکس بومی لازم است';

  @override
  String get navObservability => 'مشاهده‌پذیری';

  @override
  String get navSettings => 'تنظیمات';

  @override
  String get exitSettings => 'خروج از تنظیمات';

  @override
  String networkBlockCount(int count) {
    return '$count مسدودسازی شبکه';
  }

  @override
  String get neutral => 'خنثی';

  @override
  String get newCommitsPushed =>
      'کامیت‌های جدید پوش شد — برای بارگذاری دوبارهٔ دیف کلیک کنید';

  @override
  String get newsfeed => 'خوراک خبری';

  @override
  String get newsfeedLabel => 'خوراک خبری';

  @override
  String get newsfeedSettingsDescription =>
      'خوراک‌های اشتراک‌شده و ترجیحات خواننده را مدیریت کنید.';

  @override
  String get newsfeedSettingsTitle => 'تنظیمات خوراک خبری';

  @override
  String get nextMatch => 'مورد بعدی (↵)';

  @override
  String get noActiveWorkspace => 'فضای کاری یا مخزن فعالی انتخاب نشده.';

  @override
  String get noActiveWorkspaceCreate => 'فضای کاری فعالی نیست';

  @override
  String get noActiveWorkspaceGithub => 'فضای کاری فعالی با مخزن GitHub نیست.';

  @override
  String get noArticlesYet => 'هنوز مقاله‌ای نیست';

  @override
  String get noArticlesYetBody => 'مقاله‌های خوراک‌هایتان اینجا ظاهر می‌شوند.';

  @override
  String get noExecutionLogsYet => 'هنوز گزارش اجرایی نیست';

  @override
  String get noFacts => 'هنوز واقعیتی نیست';

  @override
  String get noFeedsYet => 'هنوز خوراکی نیست';

  @override
  String get noFileAnchor => 'لنگر فایلی نیست — نمی‌توان نظر درون‌خطی گذاشت.';

  @override
  String get noFileChangesInScope => 'تغییر فایلی در این محدوده نیست';

  @override
  String get noGifsFound => 'GIFی یافت نشد';

  @override
  String get noInputDevicesDetected =>
      'دستگاه ورودی تشخیص داده نشد — از پیش‌فرض سیستم استفاده می‌شود.';

  @override
  String get noMatchingFiles => 'فایل مطابقی نیست';

  @override
  String get noMatchingGoogleFonts => 'فونت Google مطابقی نیست.';

  @override
  String get noMemoryData => 'هنوز دادهٔ حافظه نیست';

  @override
  String get noMessagesYet => 'هنوز پیامی نیست';

  @override
  String get noOpenPullRequests => 'pull request بازی نیست';

  @override
  String get noPolicies => 'هنوز سیاستی نیست';

  @override
  String get noReposInWorkspaceYet => 'هنوز مخزنی در این فضای کاری نیست';

  @override
  String get noRunnersDetected =>
      'هنوز اجراکننده‌ای تشخیص داده نشده. برای اسکن دوباره تازه‌سازی کنید.';

  @override
  String get noSavedArticles => 'مقالهٔ ذخیره‌شده‌ای نیست';

  @override
  String get noSavedArticlesBody =>
      'مقاله‌هایی که ذخیره می‌کنید اینجا ظاهر می‌شوند.';

  @override
  String get noSystemFonts => 'فونت سیستمی تشخیص داده نشد.';

  @override
  String get noWorkingMemory => 'هنوز یادداشت حافظهٔ کاری نیست.';

  @override
  String get notAvailable => 'در دسترس نیست';

  @override
  String get notConfiguredLabel => 'پیکربندی نشده.';

  @override
  String get notFoundLabel => 'یافت نشد';

  @override
  String get notes => 'یادداشت‌ها';

  @override
  String get notificationAgentFinished => 'عامل تمام کرد';

  @override
  String get notificationPrMentioned => 'در pull request منشن شدید';

  @override
  String get notificationNewMessages => 'پیام‌های جدید';

  @override
  String get notificationPrMerged => 'PR ادغام شد';

  @override
  String get notificationPrPublished => 'PR منتشر شد';

  @override
  String get notificationReviewRequested => 'درخواست بازبینی';

  @override
  String get notifications => 'اعلان‌ها';

  @override
  String get notifyAgentRunCompleted =>
      'وقتی عاملی یک اجرا را تمام می‌کند اعلان بده.';

  @override
  String get notifyPrMentioned =>
      'وقتی در یک pull request منشن می‌شوید اعلان بده.';

  @override
  String get notifyNewMessages => 'وقتی در یک فضا منشن می‌شوید اعلان بده.';

  @override
  String get notifyPrMerged => 'وقتی یک pull request ادغام می‌شود اعلان بده.';

  @override
  String get notifyPrPublished =>
      'وقتی عاملی یک pull request منتشر می‌کند اعلان بده.';

  @override
  String get notifyReviewRequested =>
      'وقتی بازبینی شما روی یک pull request درخواست می‌شود اعلان بده.';

  @override
  String get notificationReviewStale => 'بازبینی کهنه';

  @override
  String get notifyReviewStale =>
      'وقتی کامیت‌های جدید روی pull requestی که بازبینی کرده‌اید می‌نشیند';

  @override
  String get notificationPrMergeReadiness => 'آمادهٔ ادغام';

  @override
  String get notifyPrMergeReadiness =>
      'وقتی pull requestی که نوشته‌اید قابل ادغام می‌شود یا از آن حالت خارج می‌شود اعلان بده.';

  @override
  String get notificationPrReviewDecision => 'تصمیم‌های بازبینی';

  @override
  String get notifyPrReviewDecision =>
      'وقتی بازبینی تأیید می‌کند، تغییر می‌خواهد یا تأییدش رد می‌شود اعلان بده.';

  @override
  String get notificationPrChecksStatus => 'بررسی‌ها';

  @override
  String get notifyPrChecksStatus =>
      'وقتی CI روی pull request شما شکست می‌خورد و وقتی بازیابی می‌شود اعلان بده.';

  @override
  String get notificationPrThreadActivity => 'رشته‌های بازبینی';

  @override
  String get notifyPrThreadActivity =>
      'وقتی کسی در رشته‌ای که در آن هستید پاسخ می‌دهد یا حلش می‌کند اعلان بده.';

  @override
  String get notificationPrReminder => 'یادآورهای pull request';

  @override
  String get notifyPrReminder =>
      'وقتی یادآوری که برای یک pull request تنظیم کرده‌اید موعدش می‌رسد اعلان بده.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'یادآور: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'آمادهٔ ادغام';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '⁨$prTitle⁩ همهٔ چیزهای لازم را دارد.';
  }

  @override
  String get notificationPrMergeBlocked => 'دیگر قابل ادغام نیست';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '⁨$prTitle⁩ با شاخهٔ پایه تعارض دارد.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '⁨$prTitle⁩ از شاخهٔ پایه عقب است.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '⁨$prTitle⁩ منتظر بازبینی لازم است.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'یک بازبین روی ⁨$prTitle⁩ درخواست تغییر داد.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'بررسی‌ها روی ⁨$prTitle⁩ ناموفق‌اند.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '⁨$prTitle⁩ دیگر قابل ادغام نیست.';
  }

  @override
  String get notificationPrApproved => 'Pull request تأیید شد';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '⁨$login⁩ ⁨$prTitle⁩ را تأیید کرد';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '⁨$prTitle⁩ تأیید شد';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بازبین هنوز باید پاسخ دهند',
      one: '1 بازبین هنوز باید پاسخ دهد',
      zero: 'بازبینی باقی نمانده',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'درخواست تغییرات';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '⁨$login⁩ روی ⁨$prTitle⁩ درخواست تغییر داد';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'روی ⁨$prTitle⁩ درخواست تغییر شد';
  }

  @override
  String get notificationPrReviewDismissed => 'تأیید رد شد';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '⁨$prTitle⁩ دوباره به بازبینی نیاز دارد.';
  }

  @override
  String get notificationPrChecksFailed => 'بررسی‌ها ناموفق';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '⁨$checkName⁩ روی ⁨$prTitle⁩ ناموفق شد';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'بررسی‌ها روی ⁨$prTitle⁩ ناموفق‌اند';
  }

  @override
  String get notificationPrChecksRecovered => 'بررسی‌ها موفق';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '⁨$prTitle⁩ دوباره سبز است.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '⁨$login⁩ شما را در ⁨$location⁩ منشن کرد';
  }

  @override
  String get notificationPrThreadReplied => 'پاسخ جدید';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '⁨$login⁩ در ⁨$location⁩ پاسخ داد';
  }

  @override
  String get notificationPrThreadResolved => 'رشته حل شد';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'رشتهٔ شما در ⁨$location⁩ حل شد.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'رشتهٔ شما در ⁨$location⁩ در Pull request ⁨$pullRequest⁩ حل شد.';
  }

  @override
  String get notificationGroupAgents => 'عامل‌ها';

  @override
  String get notificationGroupPullRequests => 'Pull requestها';

  @override
  String get notificationGroupMessages => 'پیام‌ها';

  @override
  String get notificationGroupTickets => 'تیکت‌ها';

  @override
  String get notificationGroupCalendar => 'تقویم';

  @override
  String get notificationGroupMachines => 'ماشین‌ها';

  @override
  String get notificationSectionSound => 'صدا';

  @override
  String get notificationSectionSchedule => 'زمان‌بندی';

  @override
  String get notificationSectionEvents => 'رویدادها';

  @override
  String get notificationsMutedRepos => 'مخزن‌های بی‌صدا';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مخزن بی‌صدا هستند',
      one: '1 مخزن بی‌صداست',
      zero: 'هیچ مخزنی بی‌صدا نیست',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'بی‌صدا کردن این مخزن';

  @override
  String get onboardingLinuxDescription =>
      'Control Center می‌تواند از کانتینرهای Linux برای جداسازی اجرای عامل استفاده کند.';

  @override
  String get onboardingMacosDescription =>
      'Control Center روی macOS از سندباکس بومی برای جداسازی اجرای عامل استفاده می‌کند.';

  @override
  String get onboardingUnsupportedDescription =>
      'سندباکس روی این سکو در دسترس نیست. اجرای عامل بدون جداسازی خواهد بود.';

  @override
  String get openArticlesInApp => 'باز کردن مقاله‌ها در برنامه';

  @override
  String get openInBrowser => 'باز کردن در مرورگر';

  @override
  String get openedInYourBrowser => 'در مرورگر شما باز شد.';

  @override
  String get openLabel => 'باز';

  @override
  String get openOnGithub => 'باز کردن در GitHub';

  @override
  String get openStatus => 'باز';

  @override
  String get otherLabel => 'سایر';

  @override
  String get ownerOrganization => 'مالک / سازمان';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'موفق';

  @override
  String get pasteValueHere => 'مقدار را اینجا جای‌گذاری کنید';

  @override
  String get policies => 'سیاست‌ها';

  @override
  String get policiesHint =>
      'سیاست‌ها وقتی عامل‌ها واقعیت‌ها را ارتقا دهند اینجا ظاهر می‌شوند.';

  @override
  String get policy => 'سیاست';

  @override
  String get popular => 'محبوب';

  @override
  String get port => 'پورت';

  @override
  String get postingEllipsis => 'در حال ارسال…';

  @override
  String get prCommits => 'کامیت‌ها';

  @override
  String get prMergedBody => 'یک pull request ادغام شد';

  @override
  String get prMoreActions => 'کنش‌های بیشتر';

  @override
  String get prMenuOpenIn => 'باز کردن در';

  @override
  String get prMenuCopyPrompt => 'به‌عنوان پرامپت';

  @override
  String get prMenuCopyNumber => 'شمارهٔ pull request';

  @override
  String get prMenuCopyAppLink => 'پیوند برنامه';

  @override
  String get prMenuCopyTitleLink => 'عنوان به‌صورت پیوند Markdown';

  @override
  String get prMenuCopyBranch => 'نام شاخه';

  @override
  String get prMenuCopyCheckout => 'دستور checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge URL';
  }

  @override
  String get prMenuRemindMe => 'یادآوری کن';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'مثال: $clock، $days، $weeks…';
  }

  @override
  String get prReminderInAnHour => 'یک ساعت دیگر';

  @override
  String get prReminderInThreeHours => '3 ساعت دیگر';

  @override
  String get prReminderTomorrow => 'فردا';

  @override
  String get prReminderNextWeek => 'هفتهٔ آینده';

  @override
  String get prReminderNextMonth => 'یک ماه دیگر';

  @override
  String prReminderAt(String time) {
    return 'یادآوری در $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'زمانی مانند $clock یا $days تایپ کنید';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 روز';

  @override
  String get prReminderExampleWeeks => 'در 5 هفته';

  @override
  String get prReminderInputRelativeMarkers => 'در|دیگر|بعد از';

  @override
  String get prReminderInputMinutes => 'دقیقه|دقیقه‌ها|دقیقه ها';

  @override
  String get prReminderInputHours => 'ساعت|ساعت‌ها|ساعت ها';

  @override
  String get prReminderInputDays => 'روز|روزها';

  @override
  String get prReminderInputWeeks => 'هفته|هفته‌ها|هفته ها';

  @override
  String get prReminderInputMonths => 'ماه|ماه‌ها|ماه ها';

  @override
  String get prReminderInputOne => 'یک|یه';

  @override
  String get prReminderInputToday => 'امروز';

  @override
  String get prReminderInputTomorrow => 'فردا';

  @override
  String get prReminderInputNextWeek => 'هفتهٔ آینده|هفته آینده|هفته بعد';

  @override
  String get prReminderInputWeekdayLeadIns => 'روز';

  @override
  String get prReminderInputAt => 'ساعت|سر';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'ظهر|نیمه‌روز|نیمروز';

  @override
  String get prReminderInputMidnight => 'نیمه‌شب|نیمه شب|نیمشب';

  @override
  String get prReminderInputMorning => 'صبح|صبحگاه';

  @override
  String get prReminderInputAfternoon => 'بعدازظهر|بعد از ظهر';

  @override
  String get prReminderInputEvening => 'شب|امشب|غروب';

  @override
  String prReminderSetFor(String time) {
    return 'یادآوری برای $time تنظیم شد';
  }

  @override
  String get prReminderCancel => 'لغو یادآوری';

  @override
  String get prReminderCancelled => 'یادآوری لغو شد';

  @override
  String prReminderFailed(String error) {
    return 'ذخیرهٔ یادآوری ممکن نشد: $error';
  }

  @override
  String get prTitle => 'عنوان PR';

  @override
  String get reviewCommentHint =>
      'فقط تأیید کنید، یا اگر حوصله دارید نظر یا واکنشی اضافه کنید…';

  @override
  String get nothingToPreview => 'چیزی برای پیش‌نمایش نیست';

  @override
  String get previousMatch => 'مورد قبلی (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'بازبینی‌های اولویت‌دار و نمای کلی مخزن.';

  @override
  String get prsCreated => 'PRهای ایجادشده';

  @override
  String get prsMerged => 'PRهای ادغام‌شده';

  @override
  String get publishToGithub => 'انتشار در GitHub';

  @override
  String get published => 'منتشرشده';

  @override
  String get pullRequestApproved => 'Pull request تأیید شد';

  @override
  String get pullRequests => 'Pull requestها';

  @override
  String get questionLabel => 'پرسش';

  @override
  String get queued => 'در صف';

  @override
  String get react => 'واکنش';

  @override
  String get readerPreferences => 'ترجیحات خواننده';

  @override
  String get reasoningEffort => 'تلاش استدلال';

  @override
  String get recommendLabel => 'پیشنهاد';

  @override
  String recordingFromDevice(String device) {
    return 'ضبط از ⁨$device⁩.';
  }

  @override
  String get redownload => 'دانلود دوباره';

  @override
  String get redownloadEmbeddingModel => 'مدل امبدینگ دوباره دانلود شود؟';

  @override
  String get redownloadVoiceModel => 'مدل صوتی دوباره دانلود شود؟';

  @override
  String get refinePlan => 'پالایش برنامه';

  @override
  String get refresh => 'تازه‌سازی';

  @override
  String get refreshAll => 'تازه‌سازی همه';

  @override
  String get refreshAllFeeds => 'تازه‌سازی همهٔ خوراک‌ها';

  @override
  String get reject => 'رد';

  @override
  String get rejected => 'ردشده';

  @override
  String get reload => 'بارگذاری دوباره';

  @override
  String get remove => 'برداشتن';

  @override
  String get removeBookmark => 'برداشتن نشانک';

  @override
  String get removeEmbeddingModel => 'مدل امبدینگ حذف شود؟';

  @override
  String get removeLogo => 'حذف لوگو';

  @override
  String get removeRepoFromWorkspace => 'مخزن از فضای کاری برداشته شود؟';

  @override
  String get removeVoiceModel => 'مدل صوتی حذف شود؟';

  @override
  String get removed => 'برداشته شد';

  @override
  String get renamed => 'تغییر نام یافت';

  @override
  String get reopen => 'بازگشایی';

  @override
  String get resolve => 'حل';

  @override
  String get replyEllipsis => 'پاسخ…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '⁨$name⁩ از این فضای کاری برداشته می‌شود. فایل‌های محلی روی دیسک دست نخورده می‌مانند.';
  }

  @override
  String get repoNoAccessBadge => 'بدون دسترسی';

  @override
  String reposCount(int count) {
    return 'مخزن‌ها ($count)';
  }

  @override
  String get reposDescription =>
      'checkoutهای محلی که این فضای کاری هدف می‌گیرد.';

  @override
  String get repositories => 'مخزن‌ها';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'افزودن $count مخزن',
      one: 'افزودن 1 مخزن',
    );
    return '$_temp0 ممکن نشد: ⁨$error⁩';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مخزن افزوده شد',
      one: 'مخزن افزوده شد',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'تنظیمات مخزن‌ها';

  @override
  String get repositoryName => 'نام مخزن';

  @override
  String get requestChanges => 'درخواست تغییرات';

  @override
  String get requested => 'درخواست‌شده';

  @override
  String get requestedChanges => 'تغییرات درخواست‌شده';

  @override
  String get requirements => 'الزامات';

  @override
  String get reset => 'بازنشانی';

  @override
  String get resolved => 'حل‌شده';

  @override
  String get enclosedTerminalTitle => 'ترمینال محفظه‌ای';

  @override
  String get enclosedTerminalStart => 'باز کردن پوسته';

  @override
  String get enclosedTerminalStartHint =>
      'این پوسته داخل VM یک‌بارمصرف این گفتگو اجرا می‌شود. هنگام باز کردن بوت می‌شود، نه هنگام شروع برنامه.';

  @override
  String get terminalStreamReconnecting =>
      'جریان قطع شد — در حال اتصال دوباره…';

  @override
  String get terminalStreamError => 'خطای جریان:';

  @override
  String get terminalShellExited => 'پوسته خارج شد';

  @override
  String get restartShell => 'راه‌اندازی دوبارهٔ پوسته';

  @override
  String get retry => 'تلاش مجدد';

  @override
  String get review => 'بازبینی';

  @override
  String get reviewedByMe => 'بازبینی‌شده توسط من';

  @override
  String get reviewers => 'بازبین‌ها';

  @override
  String get roleLabel => 'نقش';

  @override
  String get ruleHint => 'قاعدهٔ سیاست (Markdown پشتیبانی می‌شود)';

  @override
  String get ruleLabel => 'قاعده';

  @override
  String get running => 'در حال اجرا';

  @override
  String get runningLabel => 'در حال اجرا';

  @override
  String get runs => 'اجراها';

  @override
  String get sandboxBackendNativeLabel => 'سندباکس بومی';

  @override
  String get sandboxBackendMicrovmLabel => 'VM محفظه‌ای';

  @override
  String get sandboxBackendNoneLabel => 'بدون جداسازی';

  @override
  String get sandboxLinuxInstall =>
      'سندباکس بومی روی Linux/WSL2 از bubblewrap استفاده می‌کند. نصب با:\n\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'سندباکس بومی روی macOS داخلی است — از Apple Seatbelt (⁨sandbox-exec⁩) استفاده می‌کند. نصب لازم نیست.';

  @override
  String get sandboxUnsupported =>
      'سندباکس بومی هنوز روی این سکو پشتیبانی نمی‌شود. به «بدون جداسازی» برمی‌گردد.';

  @override
  String get sandboxingDisabledDescription =>
      'عامل‌ها مستقیم روی میزبان با env کامل اجرا می‌شوند — توصیه نمی‌شود.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'همهٔ فراخوانی‌های عامل از ⁨$backend⁩ می‌گذرند.';
  }

  @override
  String get save => 'ذخیره';

  @override
  String get saveChanges => 'ذخیرهٔ تغییرات';

  @override
  String get adapterArguments => 'آرگومان‌های اضافه';

  @override
  String get adapterArgumentsHint => 'پرچم‌های CLI اضافه (مثلاً ⁨--yolo⁩)';

  @override
  String get addVariable => 'افزودن متغیر';

  @override
  String get environmentVariables => 'متغیرهای محیطی';

  @override
  String get environmentVariablesDescription =>
      'متغیرهای محیطی سفارشی که به این آداپتور پاس می‌شوند (مثلاً کلیدهای API). در keychain ذخیره می‌شوند.';

  @override
  String get variableKey => 'کلید';

  @override
  String get variableValue => 'مقدار';

  @override
  String get savingEllipsis => 'در حال ذخیره…';

  @override
  String get scopeDiffToCommits =>
      'محدود کردن دیف به کامیت‌ها — Shift-کلیک برای بازه';

  @override
  String get noPrsMatchSearch => 'pull request مطابقی نیست';

  @override
  String get searchFactsHint => 'جستجوی واقعیت‌ها…';

  @override
  String get searchFonts => 'جستجوی فونت‌ها…';

  @override
  String get searchGifs => 'جستجوی GIF';

  @override
  String get searchGifsHint => 'جستجو در KLIPY';

  @override
  String get searchInDiffHint => 'جستجو در دیف…';

  @override
  String get searchPlaceholder => 'جستجو…';

  @override
  String get searching => 'در حال جستجو…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانیه پیش',
      one: '1 ثانیه پیش',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'یک گفتگو انتخاب کنید';

  @override
  String get selectLabel => 'انتخاب';

  @override
  String get semanticSearch => 'جستجوی معنایی';

  @override
  String get send => 'ارسال';

  @override
  String get sendFirstMessage => 'اولین پیام را بفرستید';

  @override
  String get sendMessage => 'ارسال پیام';

  @override
  String setGithubLinkDescription(String name) {
    return 'مالک GitHub و نام مخزن را برای ⁨$name⁩ تنظیم کنید. برای حل ارجاع‌های PR و ایشو مثل ⁨#123⁩ در محتوای Markdown استفاده می‌شود.';
  }

  @override
  String get setLabel => 'تنظیم';

  @override
  String get settingsLabel => 'تنظیمات';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsLanguageDescription => 'زبان برنامه را انتخاب کنید.';

  @override
  String get showNativeNotifications =>
      'اعلان‌های سیستم را برای رویدادها نشان بده.';

  @override
  String get signedIn => 'وارد شده‌اید.';

  @override
  String signedInAs(String username) {
    return 'وارد شده به‌عنوان ⁨$username⁩.';
  }

  @override
  String get skillNameRequired => 'نام مهارت لازم است.';

  @override
  String skillSaved(String name) {
    return 'مهارت «⁨$name⁩» ذخیره شد.';
  }

  @override
  String get skillsSourcesTab => 'منابع';

  @override
  String get skillsGroupWorkspace => 'فضای کاری';

  @override
  String get skillsGroupRepositories => 'مخزن‌ها';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'این مهارت در $repo همراه است، پس تغییرش همان‌جا انجام می‌شود. هر اجرا در این فضای کاری می‌تواند از آن استفاده کند.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'مهارت‌ها از مخزن‌های GitHub که اضافه می‌کنید نصب می‌شوند. فرادادهٔ مخزن غیرقابل اعتماد است — اسکن آنتی‌ویروس سیگنال ایمنی واقعی است.';

  @override
  String get skillSourcesEmpty => 'مخزن مهارتی نیست';

  @override
  String get skillSourcesEmptyHint =>
      'یک مخزن GitHub اضافه کنید تا مهارت‌هایش را ببینید.';

  @override
  String get skillSourceAdd => 'افزودن مخزن';

  @override
  String get skillSourceAddTitle => 'افزودن مخزن مهارت';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'یک URL مخزن GitHub وارد کنید (⁨https://github.com/owner/repo⁩).';

  @override
  String skillSourceAdded(String repo) {
    return 'مخزن ⁨$repo⁩ افزوده شد.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'مخزن ⁨$repo⁩ از قبل افزوده شده.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'مخزن ⁨$repo⁩ برداشته شد.';
  }

  @override
  String get skillSourceRemove => 'برداشتن';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return '⁨$repo⁩ برداشته شود؟';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'مهارت‌های نصب‌شده نصب می‌مانند. فقط کاتالوگ مخزن برداشته می‌شود.';

  @override
  String get skillSourceNoSkills =>
      'مهارتی در این مخزن یافت نشد (مهارت پوشه‌ای است که ⁨SKILL.md⁩ دارد).';

  @override
  String get skillSourceRefresh => 'تازه‌سازی';

  @override
  String get skillSourceInstalledBadge => 'نصب‌شده';

  @override
  String get skillSourceUpdateBadge => 'به‌روزرسانی موجود';

  @override
  String get skillSourceSlugTaken => 'نام در حال استفاده';

  @override
  String skillSourceFilesCount(num count) {
    return '$count فایل';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'این مهارت README ندارد.';

  @override
  String get skillSourceNoMatches => 'مهارتی با فیلتر شما جور نیست.';

  @override
  String get skillUpdateAction => 'به‌روزرسانی';

  @override
  String get skillUninstallAction => 'حذف نصب';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return '«⁨$slug⁩» حذف نصب شود؟';
  }

  @override
  String skillUninstalled(String slug) {
    return 'مهارت «⁨$slug⁩» حذف نصب شد.';
  }

  @override
  String get skillFindingLine => 'خط';

  @override
  String get skillInstallAnywayOverride => 'ریسک را می‌فهمم — به‌هرحال نصب کن';

  @override
  String skillInstalled(String slug) {
    return 'مهارت «⁨$slug⁩» نصب شد.';
  }

  @override
  String get skillPreviewCapabilities => 'قابلیت‌ها';

  @override
  String get skillPreviewFindings => 'یافته‌ها';

  @override
  String get skillPreviewGuardedActions => 'کنش‌های محافظت‌شده';

  @override
  String get skillPreviewLlmReviewed => 'بازبینی‌شده با LLM';

  @override
  String get skillPreviewNoCapabilities => 'قابلیتی اعلام نشده.';

  @override
  String get skillPreviewNoFindings => 'یافته‌ای نیست.';

  @override
  String get skillPreviewScanning => 'در حال اسکن مهارت…';

  @override
  String get skillPreviewVerdictLabel => 'حکم اسکن';

  @override
  String get skillPreviewVerdictPass => 'موفق';

  @override
  String get skillPreviewVerdictQuarantine => 'قرنطینه';

  @override
  String get skillPreviewVerdictWarn => 'هشدار';

  @override
  String get skillQuarantineWarning =>
      'اسکنر این مهارت را قرنطینه کرد. نصبش روی ماشین شما کد اجرا می‌کند. فقط اگر به منبع اعتماد دارید و یافته‌ها را دیده‌اید ادامه دهید.';

  @override
  String get skillNotScanned => 'اسکن نشده';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'دستی';

  @override
  String get skillOriginRuntimeLocal => 'ران‌تایم محلی';

  @override
  String get skillRulesStale => 'اسکن کهنه';

  @override
  String get skillSaveAnywayOverride => 'ریسک را می‌فهمم — به‌هرحال ذخیره کن';

  @override
  String get skillSaveBlockedBody => 'محتوا پیش از هر نوشتنی مسدود شد.';

  @override
  String get skillSaveBlockedTitle => 'ذخیره با دروازهٔ اسکن مسدود شد';

  @override
  String get skillScanAction => 'اسکن';

  @override
  String get skillScanAll => 'اسکن همه';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass موفق · $warn هشدار · $quarantine قرنطینه';
  }

  @override
  String get skillStateDrifted => 'از زمان نصب تغییر کرده';

  @override
  String get skillStateUnmanaged => 'مدیریت‌نشده';

  @override
  String get skillSeverityBlocked => 'مسدود';

  @override
  String get skillSeverityWarn => 'هشدار';

  @override
  String get skillsInstalledTab => 'نصب‌شده';

  @override
  String get skills => 'مهارت‌ها';

  @override
  String get skipAcceptRisk => 'رد شو — ریسک را می‌پذیرم';

  @override
  String get skipForNow => 'فعلاً رد شو';

  @override
  String get skipSandboxing => 'رد شدن از سندباکس';

  @override
  String get skipSandboxingDialogContent =>
      'مطمئنید می‌خواهید سندباکس را رد کنید؟ این به عامل‌ها اجازه می‌دهد بدون جداسازی روی سیستم شما کد اجرا کنند.';

  @override
  String get somethingWentWrong => 'مشکلی پیش آمد';

  @override
  String sourceCount(int count) {
    return '$count منبع';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count منبع';
  }

  @override
  String get splitDiff => 'دیف شکافته (کنار هم)';

  @override
  String get startLabel => 'شروع';

  @override
  String get startOnAppLaunch => 'شروع هنگام راه‌اندازی برنامه';

  @override
  String get statusLabel => 'وضعیت';

  @override
  String get onboardingStepConnect => 'اتصال';

  @override
  String get onboardingStepWorkspace => 'فضای کاری';

  @override
  String get onboardingStepSandbox => 'سندباکس';

  @override
  String get onboardingStepVoice => 'صدا';

  @override
  String get stop => 'توقف';

  @override
  String get stopped => 'متوقف';

  @override
  String get success => 'موفقیت';

  @override
  String get successLabel => 'موفقیت';

  @override
  String get suggestion => 'پیشنهاد';

  @override
  String get suggestLabel => 'پیشنهاد';

  @override
  String get superseded => 'منسوخ';

  @override
  String get systemDefault => 'پیش‌فرض سیستم';

  @override
  String get systemFonts => 'فونت‌های سیستم';

  @override
  String get systemPrompt => 'پرامپت سیستم';

  @override
  String get talkToControlCenter => 'با Control Center حرف بزنید.';

  @override
  String get taskMentionSection => 'کار';

  @override
  String get testLabel => 'آزمایش';

  @override
  String get theme => 'تم';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get thisCannotBeUndone => 'این کار برگشت‌ناپذیر است.';

  @override
  String get ticketLabel => 'تیکت';

  @override
  String get titleLabel => 'عنوان';

  @override
  String get todayLabel => 'امروز';

  @override
  String get topic => 'موضوع';

  @override
  String get topicHint => 'مثلاً پشتهٔ فنی، نظام طراحی';

  @override
  String get totalRuns => 'کل اجراها';

  @override
  String trackingParamsCount(int count) {
    return '$count پارامتر ردیابی';
  }

  @override
  String get typeCommandOrSearch => 'فرمانی تایپ کنید یا جستجو کنید…';

  @override
  String get typography => 'تایپوگرافی';

  @override
  String get unavailable => 'در دسترس نیست';

  @override
  String get unifiedDiff => 'دیف یکپارچه';

  @override
  String get unknownAuthor => 'ناشناخته';

  @override
  String get updateLabel => 'به‌روزرسانی';

  @override
  String get updateToken => 'به‌روزرسانی توکن';

  @override
  String updatedDaysAgo(int count) {
    return '$count روز پیش به‌روزرسانی شد';
  }

  @override
  String updatedHoursAgo(int count) {
    return '$count ساعت پیش به‌روزرسانی شد';
  }

  @override
  String get updatedJustNow => 'همین حالا به‌روزرسانی شد';

  @override
  String updatedMinutesAgo(int count) {
    return '$count دقیقه پیش به‌روزرسانی شد';
  }

  @override
  String get useSandbox => 'استفاده از سندباکس';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'خالی بگذارید تا User-Agent پیش‌فرض برنامه استفاده شود. بعضی سایت‌ها User-Agentهای غیرمرورگر را مسدود می‌کنند.';

  @override
  String get usingSystemDefaultMicrophone =>
      'از میکروفون پیش‌فرض سیستم استفاده می‌شود.';

  @override
  String get viewLabel => 'نمایش';

  @override
  String get viewLogs => 'نمایش گزارش‌ها';

  @override
  String voiceInstallFailed(String error) {
    return 'نصب ناموفق: ⁨$error⁩';
  }

  @override
  String get voiceModelNotInstalled =>
      'نصب نشده. یک‌بار حدود 200 MB دانلود می‌شود؛ کاملاً روی دستگاه اجرا می‌شود.';

  @override
  String get voiceModelNotInstalledLabel => 'مدل صوتی نصب نشده.';

  @override
  String get voiceRedownloadBody =>
      'فایل‌های مدل موجود حذف و آرشیو حدود 200 MB دوباره دانلود می‌شود. رونویسی صدا تا پایان دانلود در دسترس نیست.';

  @override
  String get voiceRemoveBody =>
      'رونویسی صدا تا نصب مجدد غیرفعال می‌شود. هر وقت می‌توانید دوباره نصب کنید.';

  @override
  String get voiceTranscription => 'رونویسی صدا';

  @override
  String get weakIsolationDescription =>
      'جداسازی ضعیف — فقط مرز فضای نام، بدون مرز هسته.';

  @override
  String get whenOffServerStaysStopped =>
      'وقتی خاموش است، سرور تا وقتی خودتان شروعش کنید متوقف می‌ماند.';

  @override
  String get speechModel => 'مدل گفتار';

  @override
  String get speechModelHint =>
      'برای رونویسی جلسه و میکروفون ویرایشگر پیام استفاده می‌شود.';

  @override
  String get voiceModelInstalled =>
      'نصب‌شده. رونویسی جلسه و دکمهٔ میکروفون ویرایشگر را تغذیه می‌کند.';

  @override
  String get meetingMicSilentWarning =>
      'میکروفونتان ممکن است بی‌صدا باشد — دیگران صحبت می‌کنند اما چیزی به میکروفون شما نمی‌رسد.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'ضبط و رونویسی روی این ماشین می‌ماند. خلاصه را یک عامل می‌نویسد؛ اگر مدل ابری باشد رونوشت و یادداشت‌ها به آن ارائه‌دهنده فرستاده می‌شود.';

  @override
  String get meetingTemplates => 'قالب‌های یادداشت جلسه';

  @override
  String get meetingTemplatesHint =>
      'خلاصهٔ AI را برای نوعی جلسه شکل دهید. قالب فعال روی خلاصه‌های جدید و اجرای دوباره اعمال می‌شود.';

  @override
  String get meetingTemplateActive => 'قالب فعال';

  @override
  String get meetingTemplateAdd => 'افزودن قالب';

  @override
  String get meetingTemplateNewTitle => 'قالب جدید';

  @override
  String get meetingTemplateEditTitle => 'ویرایش قالب';

  @override
  String get meetingTemplateNameLabel => 'نام';

  @override
  String get meetingTemplateNameHint => 'مثلاً بازبینی اسپرینت';

  @override
  String get meetingTemplateInstructionsLabel => 'دستورالعمل‌ها';

  @override
  String get meetingTemplateInstructionsHint =>
      'AI چطور این یادداشت‌ها را ساختار دهد و برجسته کند؟';

  @override
  String get agentAssistant => 'دستیار';

  @override
  String get workingMemory => 'حافظهٔ کاری';

  @override
  String get workspaceName => 'نام فضای کاری';

  @override
  String get workspaceScopedSkills =>
      'فایل‌های مهارت محدود به فضای کاری که به عامل‌ها پیوست شده‌اند.';

  @override
  String get workspaces => 'فضاهای کاری';

  @override
  String get conversationWorkingMemoryHint =>
      'یادداشت‌ها، مشاهدات و برنامه‌هایی که اجراهای این گفتگو بین نوبت‌ها نگه می‌دارند…';

  @override
  String get writeSkillContent => 'محتوای مهارت را اینجا بنویسید (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سال پیش',
      one: '1 سال پیش',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'دیروز';

  @override
  String get focusModeStart => 'شروع نشست تمرکز';

  @override
  String get focusModeConfigTitle => 'شروع نشست تمرکز';

  @override
  String get focusModeGoalLabel => 'هدف';

  @override
  String get focusModeGoalHint => 'روی چه چیزی کار می‌کنید؟';

  @override
  String get focusModeDurationLabel => 'مدت';

  @override
  String get focusModeBlockNotifications => 'مسدود کردن اعلان‌ها';

  @override
  String get focusModeStartButton => 'شروع';

  @override
  String get focusModeFloat => 'کوچک کردن به نوار';

  @override
  String get dismiss => 'نادیده گرفتن';

  @override
  String get acceptAndResolve => 'پذیرش و حل';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'حدود $minutes دقیقه در حال بازبینی بوده‌اید — پژوهش نشان می‌دهد کیفیت بازبینی پس از 60 دقیقه افت می‌کند. استراحت کنید.';
  }

  @override
  String get notificationSound => 'صدای اعلان';

  @override
  String get notificationSoundDescription =>
      'صدایی که هنگام نمایش اعلان پخش می‌شود.';

  @override
  String get notificationSoundNone => 'هیچ';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'پینگ ملایم';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'زنگ';

  @override
  String get notificationSoundDeskBell => 'زنگ میز';

  @override
  String get notificationSoundMessageLanded => 'رسیدن پیام';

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
  String get notificationSoundTest => 'آزمایش';

  @override
  String get notificationVolume => 'بلندی صدا';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'PRای از ⁨@$login⁩ در این فضای کاری نیست';
  }

  @override
  String get usersLabel => 'کاربران';

  @override
  String get mergePullRequest => 'ادغام pull request';

  @override
  String get forceMergePullRequest => 'ادغام اجباری pull request';

  @override
  String get bypassAndMerge => 'دور زدن محافظت و ادغام';

  @override
  String get resolveConflicts => 'حل تعارض‌ها';

  @override
  String get reviewAgain => 'بازبینی دوباره';

  @override
  String get prRailActionsLabel => 'اقدام‌های pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کامیت ترکیب خواهد شد',
      one: '1 کامیت ترکیب خواهد شد',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return '$head در $base ادغام می‌شود';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed از $total فایل مشاهده شده';
  }

  @override
  String get closePullRequest => 'بستن pull request';

  @override
  String get closePullRequestConfirm =>
      'مطمئنید می‌خواهید این pull request را ببندید؟';

  @override
  String get stackedPullRequests => 'Pull requestهای پشته‌شده';

  @override
  String partOfStack(int position, int total) {
    return 'بخشی از پشته ($position از $total)';
  }

  @override
  String get createStack => 'ایجاد پشته';

  @override
  String get createStackDialogTitle => 'ایجاد پشتهٔ pull request';

  @override
  String createStackDialogBody(int count) {
    return 'این $count pull request از پایین به بالا پشته می‌شوند:';
  }

  @override
  String get createStackInvalidSelection =>
      'دست‌کم دو pull request از یک مخزن انتخاب کنید تا پشته بسازید';

  @override
  String get createStackNotAChain =>
      'pull requestهای انتخاب‌شده زنجیره نمی‌سازند: شاخهٔ پایهٔ هر کدام باید شاخهٔ سر قبلی باشد';

  @override
  String get createStackAlreadyStacked =>
      'یک یا چند pull request انتخاب‌شده از قبل در پشته‌اند';

  @override
  String get stackCreated => 'پشته ایجاد شد';

  @override
  String get stackCreationFailed => 'ایجاد پشته ممکن نشد';

  @override
  String get squashAndMerge => 'اسکواش و ادغام';

  @override
  String get createMergeCommit => 'ایجاد کامیت ادغام';

  @override
  String get rebaseAndMerge => 'ریبیس و ادغام';

  @override
  String get mergeMethod => 'روش ادغام';

  @override
  String get commitTitle => 'عنوان کامیت';

  @override
  String get commitDescription => 'شرح کامیت';

  @override
  String get pullRequestMerged => 'Pull request ادغام شد';

  @override
  String get pullRequestClosed => 'Pull request بسته شد';

  @override
  String failedToMergePr(String error) {
    return 'ادغام ناموفق: ⁨$error⁩';
  }

  @override
  String failedToClosePr(String error) {
    return 'بستن ناموفق: ⁨$error⁩';
  }

  @override
  String get markReadyForReview => 'آماده برای بازبینی';

  @override
  String get markReadyForReviewConfirm =>
      'این pull request از پیش‌نویس خارج می‌شود. بازبین‌ها مطلع می‌شوند، بررسی‌های لازم ادغام را محدود می‌کنند و هر خودکاری که منتظر PR آماده است اجرا می‌شود.';

  @override
  String get convertToDraft => 'تبدیل به پیش‌نویس';

  @override
  String get convertToDraftConfirm =>
      'این pull request به پیش‌نویس برمی‌گردد. درخواست‌های بازبینی در انتظار رد می‌شوند و تا دوباره آماده‌اش نکنید قابل ادغام نیست.';

  @override
  String get pullRequestMarkedReady => 'Pull request برای بازبینی آماده شد';

  @override
  String get pullRequestConvertedToDraft => 'Pull request به پیش‌نویس تبدیل شد';

  @override
  String failedToMarkPrReady(String error) {
    return 'آماده‌سازی برای بازبینی ناموفق: ⁨$error⁩';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'تبدیل به پیش‌نویس ناموفق: ⁨$error⁩';
  }

  @override
  String get checksFailing => 'بررسی‌ها ناموفق';

  @override
  String get reviewsPending => 'بعضی بازبینی‌ها در انتظارند';

  @override
  String get mergeConflictsWithBase =>
      'این شاخه تعارض‌هایی دارد که باید حل شوند';

  @override
  String get branchOutOfDateWithBase =>
      'این شاخه نسبت به شاخهٔ پایه به‌روز نیست';

  @override
  String get mergeBlockedByBranchProtection =>
      'محافظت شاخه این ادغام را مسدود می‌کند';

  @override
  String get confirm => 'تأیید';

  @override
  String get trustedSitesSectionTitle => 'سایت‌های مورد اعتماد';

  @override
  String get trustedSitesEmpty =>
      'سایت مورد اعتمادی نیست. دامنه‌ای اضافه کنید تا مسدودسازی روی آن خاموش شود.';

  @override
  String get addTrustedSite => 'افزودن سایت مورد اعتماد';

  @override
  String get removeTrustedSite => 'برداشتن';

  @override
  String get disableBlockingForThisSite => 'خاموش کردن مسدودسازی روی این سایت';

  @override
  String get enableBlockingForThisSite => 'روشن کردن مسدودسازی روی این سایت';

  @override
  String get enterDomainHint => 'مثلاً ⁨example.com⁩';

  @override
  String get invalidDomain => 'یک دامنهٔ معتبر وارد کنید (مثلاً ⁨example.com⁩)';

  @override
  String get pageLoadTimedOut =>
      'بارگذاری صفحه زمان‌پر شد. دوباره بارگذاری کنید یا در مرورگر باز کنید.';

  @override
  String get pipelinesScreenTitle => 'پایپ‌لاین‌ها';

  @override
  String get pipelinesScreenSubtitle => 'گردش‌کارهای چندگامی اعلانی عامل';

  @override
  String get pipelinesRunPipeline => 'اجرای پایپ‌لاین';

  @override
  String get pipelineRunLauncherTitle => 'اجرای پایپ‌لاین';

  @override
  String get pipelineRunSubtitle =>
      'یک پایپ‌لاین انتخاب کنید و ورودی‌هایش را پر کنید تا اجرا شروع شود.';

  @override
  String get pipelineRunNoInputsBadge => 'بدون ورودی';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ورودی',
      one: '1 ورودی',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'این پایپ‌لاین ورودی نمی‌گیرد.';

  @override
  String get pipelineRunSubmit => 'اجرای پایپ‌لاین';

  @override
  String get pipelineRunCouldNotStart => 'شروع اجرا ممکن نشد.';

  @override
  String pipelineRunStarted(String name) {
    return '⁨$name⁩ شروع شد';
  }

  @override
  String get pipelineRunEmptyTitle => 'پایپ‌لاینی آمادهٔ اجرا نیست';

  @override
  String get pipelineRunEmptyHint =>
      'یک پایپ‌لاین را فعال کنید و اجرای دستی را در ویرایشگرش روشن کنید تا اینجا راه‌اندازی شود.';

  @override
  String get pipelineRunManagePipelines => 'مدیریت پایپ‌لاین‌ها';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'همزمانی';

  @override
  String get pipelineRunSettingsMaxParallel => 'حداکثر اجراهای موازی';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'برای نامحدود خالی بگذارید. اجراهای اضافه در صف می‌مانند و با آزاد شدن جا شروع می‌شوند.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'نامحدود';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'یک عدد صحیح 1 یا بیشتر وارد کنید، یا برای نامحدود خالی بگذارید.';

  @override
  String get pipelineRunSettingsCostCap => 'سقف هزینه برای هر اجرا';

  @override
  String get pipelineRunSettingsCostCapHint => 'بدون سقف';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'بر حسب دلار. اجرایی که به آن برسد نگه‌داشته می‌شود تا کسی سقفش را بالا ببرد. برای نبودن سقف، خالی بگذارید.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'مبلغی بالاتر از صفر، تا $ceiling، وارد کنید یا آن را خالی بگذارید.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'ورودی‌ها';

  @override
  String get pipelineRunSettingsAddInput => 'افزودن ورودی';

  @override
  String get pipelineRunSettingsNoInputs => 'هنوز ورودی نیست.';

  @override
  String get pipelineInputEditTitle => 'فیلد ورودی';

  @override
  String get pipelineInputKeyLabel => 'کلید';

  @override
  String get pipelineInputKeyHelp =>
      'کلید حالت که مقدار زیر آن ذخیره می‌شود (مثلاً ⁨repo_full_name⁩).';

  @override
  String get pipelineInputLabelLabel => 'برچسب';

  @override
  String get pipelineInputTypeLabel => 'نوع';

  @override
  String get pipelineInputOptionsLabel => 'گزینه‌ها (جدا با ویرگول)';

  @override
  String get pipelineInputDefaultLabel => 'مقدار پیش‌فرض';

  @override
  String get pipelineInputPlaceholderLabel => 'نگه‌دار متن';

  @override
  String get pipelineInputHelpLabel => 'متن راهنما';

  @override
  String get pipelineInputRequiredLabel => 'الزامی';

  @override
  String get pipelineInputTypeText => 'متن';

  @override
  String get pipelineInputTypeMultiline => 'متن چندخطی';

  @override
  String get pipelineInputTypeNumber => 'عدد';

  @override
  String get pipelineInputTypeBoolean => 'کلید';

  @override
  String get pipelineInputTypeSelect => 'انتخاب';

  @override
  String get pipelineRunsEmpty => 'هنوز اجرای پایپ‌لاینی نیست';

  @override
  String get pipelineRunsEmptyHint =>
      'برای شروع روی «اجرای پایپ‌لاین» کلیک کنید.';

  @override
  String get pipelinesNoSteps => 'هنوز گامی ثبت نشده';

  @override
  String get pipelinesNoActiveWorkspace =>
      'یک فضای کاری انتخاب کنید تا پایپ‌لاین‌هایش را ببینید';

  @override
  String pipelinesLoadError(String error) {
    return 'بارگذاری پایپ‌لاین‌ها ناموفق: ⁨$error⁩';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'شروع پایپ‌لاین ناموفق: ⁨$error⁩';
  }

  @override
  String get pipelineStatusPending => 'در انتظار';

  @override
  String get pipelineStatusQueued => 'در صف';

  @override
  String get pipelineStatusRunning => 'در حال اجرا';

  @override
  String get pipelineStatusSuspended => 'معلق';

  @override
  String get pipelineStatusCompleted => 'کامل‌شده';

  @override
  String get pipelineStatusFailed => 'ناموفق';

  @override
  String get pipelineStatusCancelled => 'لغوشده';

  @override
  String get pipelineStatusSkipped => 'ردشده';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed از $total گام';
  }

  @override
  String get pipelineStepStarted => 'شروع‌شده';

  @override
  String get pipelineStepFinished => 'تمام‌شده';

  @override
  String get pipelineStepDurationLabel => 'مدت';

  @override
  String get pipelineStepError => 'خطا';

  @override
  String get pipelineStepInput => 'ورودی';

  @override
  String get pipelineStepOutput => 'خروجی';

  @override
  String get pipelineStepNotExecuted => 'هنوز اجرا نشده';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'ناموفق در ⁨$step⁩';
  }

  @override
  String get pipelineRunTriggerManual => 'دستی';

  @override
  String get pipelineStepSkippedReason => 'ردشده';

  @override
  String get pipelineStepPriorAttempts => 'تلاش‌های قبلی';

  @override
  String get pipelineStepAttemptLabel => 'تلاش';

  @override
  String pipelineStepAttemptN(int number) {
    return 'تلاش $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'قطع‌شده';

  @override
  String get pipelineRunColumnPipeline => 'پایپ‌لاین';

  @override
  String get pipelineRunColumnDuration => 'مدت';

  @override
  String get pipelineRunQueueNext => 'بعدی';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position در صف';
  }

  @override
  String get pipelineRunColumnStarted => 'شروع‌شده';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'اجرای دوباره $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'تلاش $number';
  }

  @override
  String get pipelineRunAttempts => 'تلاش‌ها';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'تلاش $number از $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'آخرین تلاش';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'اولین شروع $time';
  }

  @override
  String get pipelineRunFilterAll => 'همه';

  @override
  String get pipelineRunFilterEmpty => 'اجرایی با این فیلتر جور نیست';

  @override
  String get relativeJustNow => 'همین حالا';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقه پیش',
      one: '1 دقیقه پیش',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعت پیش',
      one: '1 ساعت پیش',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز پیش',
      one: '1 روز پیش',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'پایپ‌لاین‌ها';

  @override
  String get pipelinesTitle => 'پایپ‌لاین‌ها';

  @override
  String get pipelinesSubtitle =>
      'ویرایشگر کشیدن‌ورها کردن برای پایپ‌لاین‌هایی که اجراهای عامل، بررسی‌ها و تأییدها را به هم زنجیر می‌کنند.';

  @override
  String get pipelinesNew => 'پایپ‌لاین جدید';

  @override
  String get pipelinesEmpty => 'هنوز پایپ‌لاینی نیست. یکی بسازید تا شروع کنید.';

  @override
  String get pipelineBuiltInBadge => 'داخلی';

  @override
  String get pipelineDuplicate => 'نسخه‌برداری';

  @override
  String pipelineCopyName(String name) {
    return '$name (کپی)';
  }

  @override
  String get pipelineMoreActions => 'کنش‌های بیشتر';

  @override
  String get pipelineReadOnlyNotice =>
      'پایپ‌لاین‌های داخلی فقط خواندنی‌اند. برای اعمال تغییر، این یکی را کپی کنید.';

  @override
  String get pipelineAlwaysOn =>
      'همیشه روشن است. سایر قابلیت‌ها به این پایپ‌لاین وابسته‌اند.';

  @override
  String get pipelineTriggerLabel => 'محرّک';

  @override
  String get pipelineDeleteConfirmTitle => 'پایپ‌لاین حذف شود؟';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'پایپ‌لاین ⁨$name⁩ حذف شود؟ این کار برگشت‌ناپذیر است.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'انواع گره را از نوار کناری به بوم بکشید، سپس به هم وصل کنید.';

  @override
  String get unsavedChanges => 'تغییرات ذخیره‌نشده';

  @override
  String get nodeLibraryTitle => 'کتابخانهٔ گره';

  @override
  String get nodeLibraryHint => 'هر مورد را به بوم بکشید تا گره اضافه شود.';

  @override
  String get editorEmptyCanvas => 'گرهی از کتابخانه بکشید تا شروع کنید.';

  @override
  String get pipelineWhenThisHappens => 'وقتی این رخ می‌دهد';

  @override
  String get pipelineDoThis => 'این کار را بکن';

  @override
  String get pipelineTidyUp => 'مرتب‌سازی چیدمان';

  @override
  String get pipelineEditorHint =>
      'گام‌ها را بکشید تا بچینید · دستگیره‌ای بکشید تا وصل کنید';

  @override
  String get pipelineRemoveConnection => 'برداشتن اتصال';

  @override
  String get pipelineDragToConnect => 'بکشید تا وصل شود';

  @override
  String get pipelineNewDefaultName => 'پایپ‌لاین جدید';

  @override
  String get nodeCategoryTriggers => 'تریگرها';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'افزودن تریگر';

  @override
  String get nodeConfigTitle => 'پیکربندی گره';

  @override
  String get nodeConfigLabel => 'برچسب';

  @override
  String get nodeSectionSubPipeline => 'پایپ‌لاین فرعی';

  @override
  String get nodeConfigCallPipeline => 'پایپ‌لاین برای اجرا';

  @override
  String get nodeConfigCallPipelineHint => 'یک پایپ‌لاین انتخاب کنید…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'این مرحله به یک پایپ‌لاین برای اجرا نیاز دارد.';

  @override
  String get nodeConfigCallNoPipeline => 'پایپ‌لاینی انتخاب نشده';

  @override
  String get nodeConfigCallInputsHelp =>
      'پایپ‌لاین فراخوانی‌شده با این مقادیر شروع می‌شود. مقداری بنویسید یا یک نگه‌دار دوقلاب بنویسید تا مقداری از این اجرا فرستاده شود. نگه‌دارِ تنها مقدار را بدون تغییر منتقل می‌کند، پس لیست لیست می‌ماند. این مقادیر بر کلیدهای ورودی با همین نام مقدم‌اند.';

  @override
  String get nodeConfigCallInputName => 'نام ورودی';

  @override
  String get nodeConfigCallInputValue => 'مقدار';

  @override
  String get pipelineNodeSectionPrompt => 'پرامپت';

  @override
  String get pipelineAgentsSection => 'عامل‌ها';

  @override
  String get pipelineAgentsNoneLinked =>
      'هیچ گرهٔ عاملی پیوند نخورده است. از پورت خروجی یک گرهٔ عامل تا لبهٔ پایینی این گره بکشید تا پیوند بخورد.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'اجرا با: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault => 'مدل پیش‌فرض فضای کاری';

  @override
  String get pipelineAgentModelUnsetDefault => 'مدل پیش‌فرض فضای کاری';

  @override
  String get pipelineAgentModelUnsetLinked => 'مدل عامل‌های پیوندخورده';

  @override
  String get pipelineAgentSkillsAllShort => 'همهٔ مهارت‌ها';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهارت',
      one: 'یک مهارت',
      zero: 'بدون مهارت',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'تعریف در اینجا';

  @override
  String get pipelineAgentDefineHereHelp =>
      'روی گره‌های عامل پیوندخورده اعمال می‌شود: پرامپتش بعد از پرامپت آن‌ها می‌آید، مدلش برنده می‌شود و مهارت‌هایش به مهارت‌های آن‌ها اضافه می‌شود.';

  @override
  String get pipelineAgentsNotAnAgent => 'گرهٔ عامل این پایپ‌لاین نیست';

  @override
  String get pipelineAgentsMoveUp => 'انتقال به بالا';

  @override
  String get pipelineAgentsMoveDown => 'انتقال به پایین';

  @override
  String get pipelineAgentsOpen => 'نمایش گره';

  @override
  String get pipelineAgentsUnlink => 'قطع پیوند';

  @override
  String get pipelineAgentNodeTitle => 'عامل';

  @override
  String get pipelineAgentEyebrow => 'عامل';

  @override
  String get pipelineAgentDragToLink =>
      'برای پیوند این عامل، آن را به یک گره بکشید';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'گرهٔ عامل $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'پیوندخورده به';

  @override
  String get pipelineAgentUsedByNone =>
      'هنوز هیچ گره‌ای این عامل را اجرا نمی‌کند.';

  @override
  String get pipelineAgentName => 'نام';

  @override
  String get pipelineAgentNameHint => 'بازبین';

  @override
  String get pipelineAgentPrompt => 'دستورالعمل‌ها';

  @override
  String get pipelineAgentPromptHelp =>
      'عامل کیست و چگونه کار می‌کند. پیش از پرامپت هر گره‌ای که آن را اجرا می‌کند می‌آید.';

  @override
  String get pipelineAgentPromptHint =>
      'شما درخواست‌های ادغام را از نظر درستی و امنیت بازبینی می‌کنید.';

  @override
  String get pipelineAgentModel => 'مدل';

  @override
  String get pipelineAgentSkills => 'مهارت‌ها';

  @override
  String get pipelineAgentSkillsAll => 'دادن همهٔ مهارت‌ها';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'شامل مهارت‌هایی می‌شود که بعداً اضافه شوند.';

  @override
  String get pipelineAgentSkillsSearch => 'جستجوی مهارت‌ها';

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
      other: '$selectedString از $totalString انتخاب‌شده',
      one: '$selectedString از 1 انتخاب‌شده',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'انتخاب همه';

  @override
  String get pipelineAgentSkillsSelectNone => 'لغو انتخاب همه';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'فضای کاری';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'هیچ مهارت فضای کاری نصب نشده است.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'دیگر در دسترس نیست';

  @override
  String get pipelineIssueAgentMissing =>
      'این گره عامل اجرا می‌کند اما نام عاملی ندارد. یک گرهٔ عامل پیوند بزنید یا اینجا یکی تعریف کنید.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return '«$name» پیوند خورده، اما گرهٔ عامل این پایپ‌لاین نیست.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'این گرهٔ عامل هیچ چیزی تعریف نکرده است. دستورالعمل، مدل یا مهارت بدهید.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'هیچ گره‌ای این عامل را اجرا نمی‌کند. آن را به گرهٔ اجراکنندهٔ عامل پیوند دهید یا حذفش کنید.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'این گره عامل اجرا نمی‌کند، پس نمی‌تواند عاملی را پیوند بزند یا تعریف کند.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'گرهٔ عامل هرگز در جریان اجرا نمی‌شود. به‌جای سیم‌کشی، آن را به ورودی عامل یک گره پیوند دهید.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '«$ref» یک ارجاع مهارت نیست.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'مدل و ارائه‌دهندهٔ آن را با هم انتخاب کنید.';

  @override
  String get pipelineIssueError => 'خطا';

  @override
  String get pipelineIssueWarning => 'هشدار';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گره برای اصلاح',
      one: 'یک گره برای اصلاح',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گره برای بررسی',
      one: 'یک گره برای بررسی',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (در دسترس نیست)';
  }

  @override
  String get modelFieldLabel => 'مدل';

  @override
  String get nodeSectionGoal => 'بودجه و قرارداد';

  @override
  String get nodeSectionData => 'ورودی‌ها و خروجی';

  @override
  String get nodeSectionFlow => 'زمان اجرا';

  @override
  String get nodeSectionFailure => 'مهلت و تلاش مجدد';

  @override
  String get nodeSectionOutputRules => 'قوانین خروجی';

  @override
  String get nodeSectionRetention => 'نگهداری';

  @override
  String get nodeSectionFilter => 'فیلتر';

  @override
  String get triggerSectionTiming => 'زمان‌بندی';

  @override
  String get triggerSectionEndpoint => 'اندپوینت';

  @override
  String nodeSectionSetCount(int count) {
    return '$count تنظیم‌شده';
  }

  @override
  String get nodeConfigStartWhen => 'شروع وقتی';

  @override
  String get nodeConfigStartWhenAny => 'هر مرحلهٔ ورودی تمام شود';

  @override
  String get nodeConfigStartWhenAll => 'همهٔ مراحل ورودی تمام شده باشند';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'باز شده توسط $node';
  }

  @override
  String get nodeConfigRoomHint => 'یک فضا انتخاب کنید…';

  @override
  String get nodeConfigRoomHelp =>
      'جایی که عامل‌های این گره کار می‌کنند: فضایی که گره Open conversation برای اجرا باز می‌کند، یا یک فضای موجود.';

  @override
  String get nodeConfigRoomMissing =>
      'این گره به یک فضا نیاز دارد. یک گره Open conversation پیش از آن اضافه کنید، یا یک فضای موجود را انتخاب کنید.';

  @override
  String get nodeSectionNotification => 'اعلان';

  @override
  String get nodeConfigNotifyTitle => 'عنوان';

  @override
  String get nodeConfigNotifyTitleHint => 'پایپ‌لاین کامل شد';

  @override
  String get nodeConfigNotifyMessage => 'پیام';

  @override
  String get nodeSectionLoop => 'حلقه';

  @override
  String get nodeConfigLoopList => 'فهرستی که روی آن حلقه زده می‌شود';

  @override
  String get nodeConfigLoopListHelp =>
      'کلید حالتی که فهرست را نگه می‌دارد. گره برای هر آیتم یک بار عاملش را اجرا می‌کند.';

  @override
  String get nodeConfigLoopItem => 'نام آیتم';

  @override
  String get nodeConfigLoopItemHelp =>
      'نامی که هر آیتم در پرامپت دارد، به‌صورت نگه‌دار دوقلاب. برای استفاده از item خالی بگذارید.';

  @override
  String get nodeConfigInputKeys => 'کلیدهای ورودی (جدا با ویرگول)';

  @override
  String get nodeConfigInputKeysHelp =>
      'کلیدهای حالتی که این گره مصرف می‌کند. برای جایگزینی نگه‌دار در پرامپت.';

  @override
  String get nodeConfigRepos => 'مخزن‌ها برای کلون';

  @override
  String get nodeConfigReposHelp =>
      'مخزن‌هایی که هنگام شروع گفتگوی این گره کلون و ایندکس می‌شوند. انتخاب همه آن‌ها را کلون می‌کند (پیش‌فرض).';

  @override
  String get nodeConfigRepoBranchHint => 'شاخه (پیش‌فرض)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'شاخه‌ای که هر checkout از آن بریده می‌شود. خالی بگذارید تا شاخهٔ پیش‌فرض خود مخزن؛ worktree باز هم شاخهٔ خودش را می‌گیرد تا کامیت عامل روی این یکی ننشیند.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'ورودی‌های پویا نگه داشته شد: ⁨$entries⁩';
  }

  @override
  String get nodeConfigCreateConversation => 'باز کردن گفتگو در آن';

  @override
  String get nodeConfigCreateConversationHelp =>
      'وقتی چند گره عامل دنبال می‌شود خاموش بگذارید — هر کدام جریان نام‌دار خودش را باز می‌کند. وقتی یک گره عامل دنبال می‌شود روشن کنید تا اتاق گفتگوی بی‌عنوان کنارش نشان ندهد.';

  @override
  String get nodeConfigConversationTitle => 'نام گفتگو';

  @override
  String get nodeConfigConversationTitleHelp =>
      'به گره عامل پایین‌دست همان نام را بدهید تا هر دو در یک جریان کار کنند. پیش‌فرض برچسب گره است.';

  @override
  String get nodeConfigSpaceName => 'نام فضا';

  @override
  String get nodeConfigSpaceNameHelp =>
      'نام اتاقی که این گره باز می‌کند. همان نگه‌دارهای حالت پرامپت را پشتیبانی می‌کند. خالی بگذارید تا برچسب گره استفاده شود.';

  @override
  String get nodeConfigSpaceNameHint => 'بازبینی pr_number';

  @override
  String get nodeConfigStreamTitle => 'نام گفتگو';

  @override
  String get nodeConfigStreamTitleHelp =>
      'جریان نام‌داری که عامل این گره داخل اتاق در آن کار می‌کند. همان نگه‌دارهای پرامپت. خالی بگذارید تا نوبت در گفتگوی پایدار اتاق بنشیند، جایی که فن‌اوت عامل‌ها درهم می‌شود.';

  @override
  String get nodeConfigConversationTitleHint => 'تحلیل معماری';

  @override
  String get nodeConfigOutputKey => 'کلید خروجی';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'گام‌های بعدی آن را به‌صورت $reference می‌خوانند.';
  }

  @override
  String get variableInsert => 'افزودن متغیر';

  @override
  String get variableNoMatch => 'هیچ متغیری مطابقت ندارد';

  @override
  String get variableSourceStep => 'خروجی گام‌ها';

  @override
  String get variableSourceInput => 'ورودی‌های اجرا';

  @override
  String get variableSourceTrigger => 'محرک';

  @override
  String get variableSourceRun => 'هر اجرا';

  @override
  String get variableSourceLoop => 'این حلقه';

  @override
  String variableFromStep(String step) {
    return 'نوشته‌شده توسط گام $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'ارسال‌شده توسط محرک $trigger';
  }

  @override
  String get variableFromTriggerAny => 'ارسال‌شده توسط محرک';

  @override
  String variableFromInput(String input) {
    return 'ورودی اجرای $input، برای اجرای دستی پر شده';
  }

  @override
  String get variableFromRun => 'برای هر اجرا تنظیم می‌شود';

  @override
  String get variableFromLoop => 'آیتمی که این حلقه روی آن کار می‌کند';

  @override
  String get variableMayBeMissing =>
      'همه اجراها آن را ندارند. در صورت نبود، خالی خوانده می‌شود.';

  @override
  String get variableUnknown =>
      'هیچ‌چیز قبل از این گام آن را فراهم نمی‌کند. خالی خوانده می‌شود.';

  @override
  String get variableUnverified =>
      'برای این گام فهرست نشده است. خالی خوانده می‌شود، مگر اینکه محرک آن را بفرستد.';

  @override
  String variableNotUpstream(String step) {
    return 'گام $step آن را می‌نویسد، اما پیش از این گام اجرا نمی‌شود. آن گام را در بالادست متصل کنید.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'اینجا در دسترس نیست: $names';
  }

  @override
  String get variableTypeText => 'متن';

  @override
  String get variableTypeNumber => 'عدد';

  @override
  String get variableTypeBoolean => 'درست یا نادرست';

  @override
  String get variableTypeList => 'فهرست';

  @override
  String get variableTypeObject => 'شیء';

  @override
  String get nodeConfigPrompt => 'قالب پرامپت';

  @override
  String get nodeConfigPromptHelp =>
      'از نگه‌دارهای دوقلاب برای کشیدن مقدار از حالت در زمان اجرا استفاده کنید.';

  @override
  String get nodeConfigScript => 'اسکریپت Bash';

  @override
  String get nodeConfigScriptHelp =>
      'با ⁨bash -c⁩ در سندباکس سیستم‌عامل اجرا می‌شود. ⁨GH_TOKEN⁩ و ⁨GITHUB_TOKEN⁩ یک توکن فقط‌خواندنی برای مخزن پیوندشده دارند. نگه‌دارها پیش از اجرا در نقل‌قول گذاشته و جایگزین می‌شوند.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'کلید مسیر از ⁨$source⁩';
  }

  @override
  String get conditionSectionTitle => 'شرط';

  @override
  String get conditionMode => 'حالت';

  @override
  String get conditionModeFilesAny => 'فایل(ها) وجود دارند — هر کدام';

  @override
  String get conditionModeFilesAll => 'فایل‌ها وجود دارند — همه';

  @override
  String get conditionModeComparison => 'مقایسه';

  @override
  String get conditionModeSwitch => 'سوییچ';

  @override
  String get conditionFilePaths => 'مسیرهای فایل';

  @override
  String get conditionFilePathsAnyHelp =>
      'یک مسیر در هر خط، نسبی به پوشهٔ پایه. وقتی هر کدام وجود داشته باشد مسیر true می‌رود.';

  @override
  String get conditionFilePathsAllHelp =>
      'یک مسیر در هر خط، نسبی به پوشهٔ پایه. فقط وقتی همه وجود داشته باشند مسیر true می‌رود.';

  @override
  String get conditionBaseKey => 'کلید پوشهٔ پایه';

  @override
  String get conditionBaseKeyHelp =>
      'کلید حالت که مسیرها نسبت به آن حل می‌شوند (پیش‌فرض ⁨repo_local_path⁩).';

  @override
  String get conditionRecursive => 'جستجو در زیرپوشه‌ها';

  @override
  String get conditionNegate => 'وارونه: وقتی نباشد مسیر true';

  @override
  String get conditionLeft => 'مقدار چپ';

  @override
  String get conditionOperator => 'عملگر';

  @override
  String get conditionRight => 'مقدار راست';

  @override
  String get conditionSwitchKey => 'سوییچ روی کلید حالت';

  @override
  String get conditionCases => 'موارد (جدا با ویرگول)';

  @override
  String get conditionCasesHelp =>
      'کلیدهای مسیر برای تطبیق با مقدار، به ترتیب.';

  @override
  String get conditionDefaultCase => 'مورد پیش‌فرض';

  @override
  String get triggerManualHelp => 'در صفحهٔ اجرا نشان بده و دستی شروع کن.';

  @override
  String get triggerKindSchedule => 'روی یک زمان‌بندی';

  @override
  String get triggerScheduleExprLabel =>
      'زمان‌بندی (⁨cron⁩ یا ⁨every:seconds⁩)';

  @override
  String get triggerTimezoneLabel => 'منطقهٔ زمانی (اختیاری)';

  @override
  String get triggerCatchUpLabel => 'روی اجراهای ازدست‌رفته';

  @override
  String get triggerCatchUpRunOnce => 'یک‌بار اجرا';

  @override
  String get triggerCatchUpSkip => 'رد کردن';

  @override
  String get syncHealthTitle => 'سلامت همگام‌سازی';

  @override
  String get syncHealthNeverSynced => 'هرگز همگام نشده';

  @override
  String get syncOutcomeOk => 'همگام‌شده';

  @override
  String get syncOutcomeFailed => 'ناموفق';

  @override
  String get syncOutcomeSkipped => 'ردشده';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count شکست پیاپی';
  }

  @override
  String get triggerWebhookHelp =>
      'یک URL وب‌هوک امضاشده ساخته می‌شود. سیستم‌های خارجی با POST به آن این پایپ‌لاین را شروع می‌کنند.';

  @override
  String get triggerWebhookPathLabel => 'مسیر وب‌هوک';

  @override
  String get triggerMatchStatusLabel => 'فقط وقتی وضعیت برابر است با';

  @override
  String get triggerSummaryNone => 'بدون تریگر';

  @override
  String triggerEverySeconds(int seconds) {
    return 'هر $secondsث';
  }

  @override
  String get triggerEventManual => 'اجرای دستی';

  @override
  String get triggerEventSchedule => 'زمان‌بندی';

  @override
  String get triggerEventPrStatusChanged => 'وضعیت PR تغییر کرد';

  @override
  String get triggerEventExternalPr => 'PR خارجی باز شد';

  @override
  String get triggerEventPrPublished => 'PR منتشر شد';

  @override
  String get triggerEventPrMerged => 'PR ادغام شد';

  @override
  String get triggerEventRepoAdded => 'مخزن افزوده شد';

  @override
  String get triggerEventCodeGraphWatch => 'تغییر فایل';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل تغییرکرده',
      one: '1 فایل تغییرکرده',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count مورد دیگر';
  }

  @override
  String get pipelineRunCauseRescan => 'تغییر روی دیسک';

  @override
  String get pipelineRunCauseInitial => 'اولین ایندکس این checkout';

  @override
  String get triggerEventMessageReceived => 'پیام دریافت شد';

  @override
  String get triggerEventTicketCompleted => 'تیکت کامل شد';

  @override
  String get triggerEventTicketFailed => 'تیکت ناموفق شد';

  @override
  String get triggerEventTicketCancelled => 'تیکت لغو شد';

  @override
  String get triggerEventBudgetCrossed => 'آستانهٔ بودجه رد شد';

  @override
  String get nodeLibrarySearchHint => 'جستجوی گره‌ها';

  @override
  String get nodeLibraryNoMatches => 'گره مطابقی نیست';

  @override
  String get nodeCategoryFlow => 'جریان و منطق';

  @override
  String get nodeCategoryPr => 'بازبینی PR';

  @override
  String get nodeCategoryAgents => 'عامل‌ها';

  @override
  String get nodeCategoryMessaging => 'پیام‌رسانی';

  @override
  String get nodeCategoryCode => 'کد';

  @override
  String get triggerDisabledTag => 'خاموش';

  @override
  String get pipelineInputTypeRepo => 'مخزن';

  @override
  String get pipelineRunNoRepos => 'هنوز مخزنی در این فضای کاری نیست.';

  @override
  String get ticketingProvider => 'ارائه‌دهندهٔ تیکتینگ';

  @override
  String get connectGitHubAndTicketing =>
      'یک میزبان کد وصل کنید تا Control Center بتواند pull requestها، ایشوها و بازبینی‌ها را بخواند. اعتبارنامه‌ها نزد سرور شماست، نه این ماشین.';

  @override
  String get triggerEventTicketAssigned => 'تیکت تخصیص یافت';

  @override
  String get triggerEventTicketCreated => 'تیکت ایجاد شد';

  @override
  String get triggerEventTicketStatusChanged => 'وضعیت تیکت تغییر کرد';

  @override
  String get triggerEventMeetingRecordingStopped => 'ضبط جلسه متوقف شد';

  @override
  String get triggerEventSkillUpdated => 'مهارت به‌روزرسانی شد';

  @override
  String get triggerEventSpaceDeleted => 'فضا حذف شد';

  @override
  String get triggerEventSpaceArchived => 'فضا بایگانی شد';

  @override
  String get triggerEventSpaceProvisioningChanged => 'آماده‌سازی فضا تغییر کرد';

  @override
  String get triggerEventPrHeadChanged => 'head مربوط به PR تغییر کرد';

  @override
  String get triggerEventEnvironmentStatusChanged => 'وضعیت محیط تغییر کرد';

  @override
  String get triggerEventEnvironmentReady => 'محیط آماده است';

  @override
  String get triggerEventEnvironmentDestroyed => 'محیط حذف شد';

  @override
  String get triggerEventEnvironmentProcessExited => 'فرایند محیط پایان یافت';

  @override
  String get triggerExternalPrHelp =>
      'یک pull request که روی میزبان کد باز شده، نه از Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'یک pull request که از Control Center یا توسط یک عامل باز شده است.';

  @override
  String get triggerPrStatusChangedHelp =>
      'ادغام، بسته، باز، بازگشایی یا تأیید شده. وضعیت را در بازرس فیلتر کنید.';

  @override
  String get triggerPrMergedHelp =>
      'فقط وقتی pull request ادغام می‌شود، نه وقتی بسته یا دوباره باز می‌شود.';

  @override
  String get triggerRepoAddedHelp => 'یک مخزن به این فضای کاری پیوند می‌خورد.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'فایلی در مخزن پیوندشده روی دیسک تغییر می‌کند.';

  @override
  String get triggerMessageReceivedHelp => 'پیام جدیدی در یک فضا می‌رسد.';

  @override
  String get triggerTicketCreatedHelp =>
      'یک تیکت در این فضای کاری ساخته می‌شود.';

  @override
  String get triggerTicketStatusChangedHelp =>
      'یک تیکت بین وضعیت‌ها جابه‌جا می‌شود.';

  @override
  String get triggerTicketCompletedHelp => 'یک تیکت با موفقیت تمام می‌شود.';

  @override
  String get triggerTicketFailedHelp =>
      'اجرای عامل شکست خورد و تیکت به‌عنوان ناموفق علامت می‌خورد.';

  @override
  String get triggerTicketCancelledHelp =>
      'یک تیکت لغو می‌شود و ادامه نمی‌یابد.';

  @override
  String get triggerBudgetCrossedHelp => 'حد هزینهٔ فضای کاری عبور می‌کند.';

  @override
  String get triggerTicketAssignedHelp =>
      'یک تیکت به شخص، عامل یا تیم اختصاص می‌یابد.';

  @override
  String get triggerMeetingRecordingStoppedHelp => 'ضبط یک جلسه تمام می‌شود.';

  @override
  String get triggerSkillUpdatedHelp => 'یک مهارت نصب یا به‌روزرسانی می‌شود.';

  @override
  String get triggerSpaceDeletedHelp => 'یک فضای گفتگو حذف می‌شود.';

  @override
  String get triggerSpaceArchivedHelp => 'یک فضای گفتگو بایگانی می‌شود.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'آماده‌سازی worktreeهای یک فضا شروع می‌شود، پایان می‌یابد یا شکست می‌خورد.';

  @override
  String get triggerPrHeadChangedHelp =>
      'کامیت‌های جدید به یک pull request باز ارسال می‌شوند.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'محیط یک فضا به وضعیت جدیدی می‌رود.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'محیط یک فضا راه‌اندازی شده و قابل استفاده است.';

  @override
  String get triggerEnvironmentDestroyedHelp => 'محیط یک فضا برچیده می‌شود.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'فرایندی که محیط اجرا کرده پایان می‌یابد.';

  @override
  String get navTickets => 'تیکت‌ها';

  @override
  String get ticketsTitle => 'تیکت‌ها';

  @override
  String get newTicket => 'تیکت جدید';

  @override
  String get noTicketsYet => 'هنوز تیکتی نیست';

  @override
  String get addCollaborator => 'افزودن همکار';

  @override
  String get noCollaborators => 'هنوز همکاری نیست';

  @override
  String get linkedPullRequests => 'Pull requestهای پیوندشده';

  @override
  String get noLinkedPullRequests => 'هنوز pull request پیوندشده‌ای نیست';

  @override
  String get stopAgent => 'توقف عامل';

  @override
  String get ticketProperties => 'ویژگی‌ها';

  @override
  String get ticketTabIssue => 'ایشو';

  @override
  String get ticketSelectPrompt => 'تیکتی انتخاب کنید تا جزئیاتش را ببینید';

  @override
  String get unassigned => 'بدون تخصیص';

  @override
  String get ticketStatusBacklog => 'بک‌لاگ';

  @override
  String get ticketStatusOpen => 'برای انجام';

  @override
  String get ticketStatusInProgress => 'در جریان';

  @override
  String get ticketStatusInReview => 'در بازبینی';

  @override
  String get ticketStatusDone => 'انجام‌شده';

  @override
  String get ticketStatusBlocked => 'مسدود';

  @override
  String get ticketStatusFailed => 'ناموفق';

  @override
  String get ticketStatusCancelled => 'لغوشده';

  @override
  String get notificationTicketAssigned => 'تیکت تخصیص یافت';

  @override
  String get notificationTicketStatusChanged => 'وضعیت تیکت تغییر کرد';

  @override
  String get priority => 'اولویت';

  @override
  String get status => 'وضعیت';

  @override
  String get assignee => 'تخصیص‌یافته';

  @override
  String get labels => 'برچسب‌ها';

  @override
  String get noLabelsYet => 'هنوز برچسبی نیست';

  @override
  String get clearLabels => 'پاک کردن برچسب‌ها';

  @override
  String get pipelineStepAgentActivity => 'فعالیت عامل';

  @override
  String get runStatusCompleted => 'کامل‌شده';

  @override
  String get runStatusQueued => 'در صف';

  @override
  String get ticketDescription => 'شرح';

  @override
  String get ticketPriorityNone => 'هیچ';

  @override
  String get ticketPriorityUrgent => 'فوری';

  @override
  String get ticketPriorityHigh => 'بالا';

  @override
  String get ticketPriorityMedium => 'متوسط';

  @override
  String get ticketPriorityLow => 'پایین';

  @override
  String get ticketViewList => 'فهرست';

  @override
  String get ticketViewBoard => 'تابلو';

  @override
  String get ticketTitlePlaceholder => 'عنوان ایشو';

  @override
  String get ticketDescriptionPlaceholder => 'افزودن شرح…';

  @override
  String get createMore => 'ایجاد بیشتر';

  @override
  String selectedCount(int count) {
    return '$count انتخاب‌شده';
  }

  @override
  String get clearSelection => 'پاک کردن انتخاب';

  @override
  String get bulkDeleteTitle => 'حذف تیکت‌ها';

  @override
  String bulkDeleteMessage(int count) {
    return '$count تیکت انتخاب‌شده حذف شود؟ این کار برگشت‌ناپذیر است.';
  }

  @override
  String get assignTo => 'تخصیص به…';

  @override
  String get notificationsTitle => 'اعلان‌ها';

  @override
  String get notificationsTooltip => 'اعلان‌ها';

  @override
  String get notificationsEmpty => 'همه را دیده‌اید';

  @override
  String notificationsUnreadCount(int count) {
    return '$count خوانده‌نشده';
  }

  @override
  String get notificationsMarkRead => 'علامت خوانده‌شده';

  @override
  String get notificationsMarkUnread => 'علامت خوانده‌نشده';

  @override
  String get notificationsEntryActions => 'کنش‌های اعلان';

  @override
  String get markAllRead => 'علامت همه خوانده‌شده';

  @override
  String get noWorkspace => 'بدون فضای کاری';

  @override
  String get selectWorkspace => 'یک فضای کاری انتخاب کنید';

  @override
  String get navMemory => 'حافظه';

  @override
  String get memoryTabFacts => 'واقعیت‌ها';

  @override
  String get memoryTabPolicies => 'سیاست‌ها';

  @override
  String get memoryGraphShowFacts => 'نمایش واقعیت‌ها';

  @override
  String get memoryGraphHideFacts => 'پنهان کردن واقعیت‌ها';

  @override
  String get memoryGraphExpandAll => 'گستردن همهٔ واقعیت‌ها';

  @override
  String get memoryGraphCollapseAll => 'جمع کردن همهٔ واقعیت‌ها';

  @override
  String get memoryTabGraph => 'گراف دانش';

  @override
  String get memoryNoWorkspace =>
      'یک فضای کاری انتخاب کنید تا حافظه‌اش را ببینید.';

  @override
  String get searchArticles => 'جستجوی مقاله‌ها';

  @override
  String get filterAll => 'همه';

  @override
  String get filterUnread => 'خوانده‌نشده';

  @override
  String get filterSaved => 'ذخیره‌شده';

  @override
  String get saveArticle => 'ذخیرهٔ مقاله';

  @override
  String get removeFromSaved => 'برداشتن از ذخیره‌شده‌ها';

  @override
  String get filterBySource => 'فیلتر بر اساس منبع';

  @override
  String get viewAsList => 'نمای فهرست';

  @override
  String get viewAsGrid => 'نمای شبکه';

  @override
  String get noMatchingArticles => 'مقالهٔ مطابقی نیست';

  @override
  String get noMatchingArticlesBody => 'جستجو یا فیلتر منبع دیگری امتحان کنید.';

  @override
  String get allCaughtUp => 'همه را دیده‌اید';

  @override
  String get allCaughtUpBody => 'مقالهٔ خوانده‌نشده‌ای نیست — بعداً سر بزنید.';

  @override
  String get openArticlesInAppDescription =>
      'پیوندها را در خوانندهٔ داخلی باز کنید، نه مرورگر پیش‌فرض.';

  @override
  String get blockAdsTrackersDescription =>
      'تبلیغات، ردیاب‌ها و بنرهای کوکی را از مقاله‌هایی که در خواننده باز می‌کنید حذف کنید.';

  @override
  String get agentQuestionHeader => 'پرسش برای شما';

  @override
  String get agentQuestionAnsweredLabel => 'پاسخ‌داده‌شده';

  @override
  String get agentQuestionFreeformHint => 'پاسختان را بنویسید…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'پرسش $index از $count';
  }

  @override
  String get agentQuestionSkip => 'رد شدن';

  @override
  String get agentQuestionSkippedLabel => 'رد شد';

  @override
  String get agentQuestionTimedOutLabel => 'مهلت تمام شد';

  @override
  String get agentQuestionTimeLeft => 'زمان باقی‌مانده برای پاسخ';

  @override
  String get agentQuestionFreeformOptionHint => 'با کلمات خودتان توضیح دهید…';

  @override
  String get reviewRequested => 'بازبینی درخواست شد';

  @override
  String get noRepositoriesConfigured => 'مخزنی پیکربندی نشده';

  @override
  String openedAgo(String age) {
    return 'بازشده $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '⁨$author⁩ این pull request را باز کرد';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کامیت',
      one: '1 کامیت',
    );
    return '⁨$author⁩ این pull request را با $_temp0 باز کرد';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '⁨$actor⁩ از ⁨$reviewers⁩ درخواست بازبینی کرد';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '⁨$actor⁩ درخواست بازبینی ⁨$reviewers⁩ را برداشت';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '⁨$actor⁩ از ⁨$requested⁩ درخواست بازبینی کرد و درخواست ⁨$removed⁩ را برداشت';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'برچسب‌ها',
      one: 'برچسب',
    );
    return '⁨$actor⁩ ⁨$labels⁩ را $_temp0 افزود';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'برچسب‌ها',
      one: 'برچسب',
    );
    return '⁨$actor⁩ ⁨$labels⁩ را $_temp0 برداشت';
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
      other: 'برچسب‌ها',
      one: 'برچسب',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'برچسب‌ها',
      one: 'برچسب',
    );
    return '⁨$actor⁩ ⁨$added⁩ را $_temp0 افزود و ⁨$removed⁩ را $_temp1 برداشت';
  }

  @override
  String prTimelineCommitted(String author) {
    return '⁨$author⁩ کامیت کرد';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کامیت',
      one: '1 کامیت',
    );
    return '⁨$author⁩ $_temp0 پوش کرد';
  }

  @override
  String prTimelineApproved(String author) {
    return '⁨$author⁩ این تغییرات را تأیید کرد';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '⁨$author⁩ درخواست تغییر داد';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نظر',
      one: '1 نظر',
    );
    return '⁨$author⁩ این تغییرات را تأیید کرد و $_temp0 گذاشت';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نظر',
      one: '1 نظر',
    );
    return '⁨$author⁩ درخواست تغییر داد و $_temp0 گذاشت';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نظر',
      one: '1 نظر',
    );
    return '⁨$author⁩ بازبینی کرد و $_temp0 گذاشت';
  }

  @override
  String prTimelineReviewed(String author) {
    return '⁨$author⁩ بازبینی کرد';
  }

  @override
  String get prTimelineSomeone => 'کسی';

  @override
  String get prHiddenCommentAbuse =>
      'این نظر به‌عنوان سوءاستفاده علامت‌گذاری شد.';

  @override
  String get prHiddenCommentOffTopic =>
      'این نظر به‌عنوان خارج از موضوع علامت‌گذاری شد.';

  @override
  String get prHiddenCommentOutdated =>
      'این نظر به‌عنوان منسوخ علامت‌گذاری شد.';

  @override
  String get prHiddenCommentResolved =>
      'این نظر به‌عنوان حل‌شده علامت‌گذاری شد.';

  @override
  String get prHiddenCommentDuplicate =>
      'این نظر به‌عنوان تکراری علامت‌گذاری شد.';

  @override
  String get prHiddenCommentSpam => 'این نظر به‌عنوان هرزنامه علامت‌گذاری شد.';

  @override
  String get prHiddenCommentLowQuality =>
      'این نظر به‌عنوان کم‌کیفیت علامت‌گذاری شد.';

  @override
  String get prHiddenCommentOther => 'این نظر به‌عنوان پنهان علامت‌گذاری شد.';

  @override
  String get prHiddenCommentShow => 'نمایش نظر';

  @override
  String get prHiddenCommentHide => 'پنهان کردن نظر';

  @override
  String updatedAgo(String age) {
    return 'به‌روزرسانی $age';
  }

  @override
  String get checksPassing => 'بررسی‌ها موفق';

  @override
  String get checksRunning => 'بررسی‌ها در حال اجرا';

  @override
  String get needsYourReview => 'نیاز به بازبینی شما';

  @override
  String get checks => 'بررسی‌ها';

  @override
  String get noReviewersAssigned => 'بازبینی تخصیص نیافته';

  @override
  String get noAssignees => 'بدون تخصیص';

  @override
  String get loadingEllipsis => 'در حال بارگذاری…';

  @override
  String get loadingChecks => 'در حال بارگذاری بررسی‌ها…';

  @override
  String get noChecksYet => 'هنوز بررسی‌ای اجرا نشده';

  @override
  String get noChangesToReview => 'تغییری برای بازبینی نیست';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ناموفق',
      one: '1 ناموفق',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count در حال اجرا',
      one: '1 در حال اجرا',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رد شده',
      one: '1 رد شده',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لغوشده',
      one: '1 لغوشده',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خنثی',
      one: '1 خنثی',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موفق',
      one: '1 موفق',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'باز کردن همه بررسی‌ها';

  @override
  String get prChecksFixWithAgent => 'رفع همه با عامل';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بررسی ناموفق دیگر',
      one: '1 بررسی ناموفق دیگر',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'زمان به پایان رسید';

  @override
  String get prCheckConclusionActionRequired => 'نیاز به اقدام';

  @override
  String get prCheckRerun => 'اجرای مجدد';

  @override
  String prCheckRerunNamed(String name) {
    return 'اجرای مجدد $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'اجرای مجدد $name ممکن نشد';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'این بررسی را نمی‌توان از اینجا دوباره اجرا کرد. فقط کار ناموفق یا لغوشدهٔ GitHub Actions از آخرین کامیت را می‌توان دوباره اجرا کرد.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub اجرای مجدد را مجاز نکرد. به دسترسی نوشتن در مخزن نیاز دارید و GitHub App باید به خواندن و نوشتن Actions دسترسی داشته باشد.';

  @override
  String get showMore => 'نمایش بیشتر';

  @override
  String get showLess => 'نمایش کمتر';

  @override
  String get backToPullRequests => 'بازگشت به pull requestها';

  @override
  String get pullRequestNotFound => 'Pull request یافت نشد';

  @override
  String get pullRequestNotFoundBody =>
      'ممکن است ادغام، بسته یا جابه‌جا شده باشد.';

  @override
  String get couldntLoadPullRequest => 'بارگذاری این pull request ممکن نشد';

  @override
  String get showDetails => 'نمایش جزئیات';

  @override
  String get noDescriptionProvided => 'شرحی ارائه نشده.';

  @override
  String get factsHint => 'با یادگیری عامل‌ها واقعیت‌ها اینجا ظاهر می‌شوند.';

  @override
  String get noFactsMatch => 'واقعیتی با جستجوی شما جور نیست';

  @override
  String get memoryLoadError => 'بارگذاری حافظه ممکن نشد';

  @override
  String get sortRecent => 'اخیر';

  @override
  String get sortConfidence => 'اطمینان';

  @override
  String get confidenceTooltip =>
      'عامل‌ها چقدر مطمئن‌اند این واقعیت درست است، از 0 تا 100٪.';

  @override
  String get supersededTooltip => 'واقعیت تازه‌تری جایگزین این شده.';

  @override
  String get domain => 'دامنه';

  @override
  String get fitToView => 'جا دادن در نما';

  @override
  String get project => 'پروژه';

  @override
  String get newProject => 'پروژهٔ جدید';

  @override
  String get editProject => 'ویرایش پروژه';

  @override
  String get deleteProject => 'حذف پروژه';

  @override
  String get noProject => 'بدون پروژه';

  @override
  String get allTickets => 'همهٔ تیکت‌ها';

  @override
  String get projectNamePlaceholder => 'نام پروژه';

  @override
  String get projectDescriptionPlaceholder => 'شرح (اختیاری)';

  @override
  String get projectColorLabel => 'رنگ';

  @override
  String get noProjectsYet => 'هنوز پروژه‌ای نیست';

  @override
  String get projectTicketsEmpty => 'هنوز تیکتی در این پروژه نیست';

  @override
  String get createProject => 'ایجاد پروژه';

  @override
  String projectProgress(int done, int total) {
    return '$done از $total انجام‌شده';
  }

  @override
  String deleteProjectConfirm(String name) {
    return '«⁨$name⁩» حذف شود؟ تیکت‌هایش نگه داشته و از پروژه برداشته می‌شوند.';
  }

  @override
  String get projectStatusActive => 'فعال';

  @override
  String get projectStatusCompleted => 'کامل‌شده';

  @override
  String get projectStatusArchived => 'بایگانی‌شده';

  @override
  String get markProjectCompleted => 'علامت کامل‌شده';

  @override
  String get markProjectActive => 'علامت فعال';

  @override
  String get archiveProject => 'بایگانی';

  @override
  String get restoreProject => 'بازیابی';

  @override
  String get relations => 'روابط';

  @override
  String get relateTo => 'ربط دادن به';

  @override
  String get relationSubIssueOf => 'زیرمسئلهٔ…';

  @override
  String get relationParentOf => 'والدِ…';

  @override
  String get relationBlockedBy => 'مسدودشده توسط…';

  @override
  String get relationBlocking => 'مسدودکنندهٔ…';

  @override
  String get relationRelatedTo => 'مرتبط با…';

  @override
  String get relationDuplicateOf => 'تکراری از…';

  @override
  String get relationGroupParent => 'والد';

  @override
  String get relationGroupSubIssues => 'زیرمسئله‌ها';

  @override
  String get relationGroupBlockedBy => 'مسدودشده توسط';

  @override
  String get relationGroupBlocking => 'مسدودکننده';

  @override
  String get relationGroupRelated => 'مرتبط';

  @override
  String get relationGroupDuplicateOf => 'تکراری از';

  @override
  String get relationGroupDuplicatedBy => 'تکراری‌شده توسط';

  @override
  String get copyId => 'کپی ID';

  @override
  String get ticketIdCopied => 'شناسهٔ تیکت کپی شد';

  @override
  String get searchTicketsHint => 'جستجوی تیکت‌ها…';

  @override
  String get noMatchingTickets => 'تیکت مطابقی نیست';

  @override
  String get clearAll => 'پاک کردن همه';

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
      other: '$repos مخزن',
      one: '1 مخزن',
    );
    return '$_temp0 در انتظار بازبینی شما در $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'فضای کاری را نام‌گذاری کنید و نشانش را عوض کنید — یکی را در چپ انتخاب کنید تا ویرایش شود.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos مخزن',
      one: 'یک مخزن',
      zero: 'بدون مخزن',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members عضو',
      one: 'یک عضو',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'اعضا';

  @override
  String get identity => 'هویت';

  @override
  String get uploadImage => 'بارگذاری تصویر';

  @override
  String get failedToSaveLogo =>
      'ذخیرهٔ تصویر لوگو ناموفق بود. مطمئن شوید برنامه می‌تواند فایل انتخاب‌شده را بخواند.';

  @override
  String get workspaceLogoHint =>
      'PNG، JPG یا GIF تا 2 MB. وگرنه از حرف اول فضای کاری استفاده می‌کنیم.';

  @override
  String get workspaceNameFieldHelp =>
      'در تعویض‌گر، نان‌ریزه و هر صفحه نشان داده می‌شود.';

  @override
  String get dangerZone => 'منطقهٔ خطر';

  @override
  String get deleteThisWorkspace => 'حذف این فضای کاری';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return '⁨$name⁩، اتصال‌های مخزن، عامل‌ها و حافظه‌اش برای همیشه حذف می‌شود. این کار برگشت‌ناپذیر است.';
  }

  @override
  String get discard => 'دور انداختن';

  @override
  String discardChangesQuestion(String name) {
    return 'تغییرات ذخیره‌نشدهٔ ⁨$name⁩ دور انداخته شود؟';
  }

  @override
  String get workspaceUpdated => 'فضای کاری به‌روزرسانی شد';

  @override
  String get editTitle => 'ویرایش عنوان';

  @override
  String get editDescription => 'ویرایش شرح';

  @override
  String get addDescription => 'افزودن شرح';

  @override
  String get prTitlePlaceholder => 'عنوان';

  @override
  String get prBodyPlaceholder => 'شرحی بگذارید';

  @override
  String get write => 'نوشتن';

  @override
  String get overview => 'نمای کلی';

  @override
  String get noFilesChanged => 'فایلی تغییر نکرده';

  @override
  String get diff => 'دیف';

  @override
  String get preview => 'پیش‌نمایش';

  @override
  String get imageDiffModeTwoUp => 'دو ستونه';

  @override
  String get imageDiffModeSwipe => 'کشیدن';

  @override
  String get imageDiffModeDifference => 'تفاوت';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent٪ تغییر کرده';
  }

  @override
  String get imageDiffPictures => 'تصاویر';

  @override
  String get imageDiffSource => 'منبع';

  @override
  String get imageDiffDeleted => 'حذف‌شده';

  @override
  String get imageDiffAdded => 'اضافه‌شده';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'ع: ${width}px | ط: ${height}px';
  }

  @override
  String get outdated => 'کهنه';

  @override
  String get outdatedComments => 'نظرهای کهنه';

  @override
  String outdatedCountLabel(int count) {
    return '$count کهنه';
  }

  @override
  String get prTemplateLabel => 'قالب';

  @override
  String get prTemplateDefault => 'پیش‌فرض';

  @override
  String get addReviewers => 'افزودن بازبین';

  @override
  String get reRequestReview => 'درخواست مجدد بازبینی';

  @override
  String reRequestReviewFor(String label) {
    return 'درخواست مجدد بازبینی از $label';
  }

  @override
  String get addAssignees => 'افزودن تخصیص';

  @override
  String get addLabels => 'افزودن برچسب‌ها';

  @override
  String get searchLabels => 'جستجوی برچسب‌ها…';

  @override
  String get noMatchingLabels => 'برچسب منطبقی نیست';

  @override
  String removeLabel(String label) {
    return 'حذف $label';
  }

  @override
  String get searchUsers => 'جستجوی افراد…';

  @override
  String get searchReviewers => 'جستجوی افراد و تیم‌ها…';

  @override
  String get usersSectionLabel => 'افراد';

  @override
  String get userStatusBusy => 'مشغول';

  @override
  String get teamsSectionLabel => 'تیم‌ها';

  @override
  String get suggestedReviewers => 'بازبین‌های پیشنهادی';

  @override
  String get noMatchingUsers => 'فرد مطابقی نیست';

  @override
  String get noMatchingReviewers => 'موردی نیست';

  @override
  String get requiredByCodeOwners => 'الزامی توسط مالکان کد';

  @override
  String get reviewRequestedWhenReady =>
      'بازبینی پس از علامت‌گذاری به‌عنوان آماده درخواست می‌شود';

  @override
  String get codeOwnerOfFile => 'شما مالک کد این فایل هستید';

  @override
  String get prFilterOwnedFilesOnly => 'فقط فایل‌هایی که مالک کد آن‌ها هستم';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'از طریق ⁨$login⁩';
  }

  @override
  String get team => 'تیم';

  @override
  String get markdownBold => 'ضخیم';

  @override
  String get markdownItalic => 'ایتالیک';

  @override
  String get markdownHeading => 'عنوان';

  @override
  String get markdownBulletList => 'فهرست گلوله‌ای';

  @override
  String get markdownChecklist => 'چک‌لیست';

  @override
  String get markdownCode => 'کد';

  @override
  String get markdownLink => 'پیوند';

  @override
  String get markdownQuote => 'نقل‌قول';

  @override
  String get markdownTabIndentHint =>
      'کلید Tab اینجا تورفتگی ایجاد می‌کند. کلید Esc را فشار دهید، سپس Tab را بزنید تا به کنترل بعدی بروید.';

  @override
  String get messageAuthorYou => 'شما';

  @override
  String systemMessageLabel(String content) {
    return 'سیستم: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'تلاش مجدد برای بارگذاری $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'انتخاب $name';
  }

  @override
  String get linkPullRequest => 'پیوند دادن pull request';

  @override
  String get addRelation => 'افزودن رابطه';

  @override
  String get playbackPosition => 'موقعیت پخش';

  @override
  String get prNewChangesRefreshDiff => 'تغییرات جدید — تازه‌سازی diff';

  @override
  String get notificationsDeliverySchedule => 'برنامه ارسال';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'نحوه گروه‌بندی و ارسال اعلان‌های غیرفوری.';

  @override
  String get notificationsDeliveryRealtime => 'لحظه‌ای';

  @override
  String get notificationsDeliveryEvery2Hours => 'هر ۲ ساعت';

  @override
  String get notificationsDeliveryDailyDigest => 'خلاصه روزانه';

  @override
  String get notificationsQuietHours => 'ساعات سکوت';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'اعلان‌های غیرفوری از $start–$end متوقف می‌شوند.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'اعلان‌های غیرفوری در هر زمانی ارسال می‌شوند.';

  @override
  String get toolCalls => 'فراخوانی‌های ابزار';

  @override
  String get markdownSupported => 'Markdown پشتیبانی می‌شود';

  @override
  String get markdownAttachImages => 'برای افزودن تصویر کلیک کنید';

  @override
  String failedToUpdateTitle(String error) {
    return 'به‌روزرسانی عنوان ممکن نشد: ⁨$error⁩';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'به‌روزرسانی شرح ممکن نشد: ⁨$error⁩';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'به‌روزرسانی بازبین‌ها ممکن نشد: ⁨$error⁩';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'به‌روزرسانی تخصیص‌یافته‌ها ممکن نشد: ⁨$error⁩';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'برچسب‌ها به‌روزرسانی نشد: $error';
  }

  @override
  String get discardChangesConfirm => 'تغییراتتان دور انداخته شود؟';

  @override
  String get newPr => 'PR جدید';

  @override
  String get openPullRequest => 'باز کردن یک pull request';

  @override
  String get composePrSubtitle =>
      'از شاخه‌ای که پوش کرده‌اید — بدون عامل یا تیکت';

  @override
  String get createAsDraft => 'ایجاد به‌عنوان پیش‌نویس';

  @override
  String get composePrPickBranches =>
      'شاخهٔ پایه و مقایسه را انتخاب کنید تا تغییرات پیش‌نمایش شود.';

  @override
  String get composePrNothingToCompare => 'بین این شاخه‌ها تغییری نیست.';

  @override
  String get repository => 'مخزن';

  @override
  String get baseBranchLabel => 'پایه';

  @override
  String get compareBranchLabel => 'مقایسه';

  @override
  String get selectBranch => 'یک شاخه انتخاب کنید';

  @override
  String get navMeetings => 'جلسات';

  @override
  String get meetingsNoWorkspace =>
      'یک فضای کاری انتخاب کنید تا جلسات را ببینید.';

  @override
  String get meetingsEmpty => 'هنوز جلسه‌ای نیست';

  @override
  String get meetingsEmptyHint =>
      'اولین جلسه‌تان را ضبط کنید — صدا روی این دستگاه می‌ماند و عامل آن را به یادداشت، تصمیم و موارد اقدام تبدیل می‌کند.';

  @override
  String get meetingNotesHint =>
      'یادداشت سریع بنویسید — عامل پس از جلسه گسترششان می‌دهد.';

  @override
  String get meetingSpeakerMe => 'شما';

  @override
  String get meetingStatusRecording => 'در حال ضبط';

  @override
  String get meetingStatusPaused => 'مکث‌شده';

  @override
  String get meetingStatusProcessing => 'در حال پردازش';

  @override
  String get meetingStatusDone => 'انجام‌شده';

  @override
  String get meetingStatusFailed => 'ناموفق';

  @override
  String get meetingsSubtitle =>
      'روی این دستگاه ضبط و رونویسی می‌شود، سپس عامل خلاصه می‌کند.';

  @override
  String get meetingsRecordMeeting => 'ضبط جلسه';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد در حال پردازش',
      one: '1 مورد در حال پردازش',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'باز کردن ضبط';

  @override
  String get meetingTemplateShort => 'قالب';

  @override
  String get meetingsFilterAll => 'همه';

  @override
  String get meetingsFilterDone => 'انجام‌شده';

  @override
  String get meetingsFilterProcessing => 'در حال پردازش';

  @override
  String get meetingsSearchHint => 'فیلتر بر اساس عنوان، شخص، برنامه…';

  @override
  String get meetingsBucketToday => 'امروز';

  @override
  String get meetingsBucketYesterday => 'دیروز';

  @override
  String get meetingsBucketEarlierThisWeek => 'اوایل این هفته';

  @override
  String get meetingsBucketLastWeek => 'هفتهٔ گذشته';

  @override
  String get meetingsBucketOlder => 'قدیمی‌تر';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تصمیم',
      one: '1 تصمیم',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total مورد اقدام';
  }

  @override
  String get meetingsTranscribing => 'در حال رونویسی و خلاصه‌سازی…';

  @override
  String get meetingsOpenAction => 'باز کردن';

  @override
  String get meetingsStopProcessing => 'توقف';

  @override
  String get meetingsStillTranscribing =>
      'هنوز در حال رونویسی — خلاصه وقتی تمام شود ظاهر می‌شود.';

  @override
  String get meetingsNoMatch => 'جلسهٔ مطابقی نیست';

  @override
  String get meetingsNoMatchHint => 'فیلتر یا عبارت جستجوی دیگری امتحان کنید.';

  @override
  String get meetingBackAllMeetings => 'همهٔ جلسات';

  @override
  String get meetingReRunSummary => 'اجرای دوبارهٔ خلاصه';

  @override
  String get meetingExport => 'برون‌بری';

  @override
  String get meetingAugmentingBanner =>
      'در حال غنی‌سازی یادداشت‌ها از رونوشت — استخراج تصمیم‌ها و موارد اقدام…';

  @override
  String get meetingTabNotes => 'یادداشت‌ها';

  @override
  String get meetingTabTranscript => 'رونوشت';

  @override
  String get meetingTabActionItems => 'موارد اقدام';

  @override
  String get meetingTabDecisions => 'تصمیم‌ها';

  @override
  String get meetingNotesEnhancedToggle => 'غنی‌شده';

  @override
  String get meetingNotesYoursToggle => 'یادداشت‌های شما';

  @override
  String get meetingEnhancedByAgent => 'غنی‌شده توسط عامل · از رونوشت';

  @override
  String get meetingEnhancedPending => 'عامل هنوز روی این خلاصه کار می‌کند.';

  @override
  String get meetingNotesEmpty => 'هنوز یادداشت غنی‌شده‌ای نیست.';

  @override
  String get meetingNotesSavedLocally => 'محلی ذخیره شد';

  @override
  String get meetingNotesSaving => 'در حال ذخیره…';

  @override
  String get meetingViewFullTranscript => 'دیدن رونوشت کامل';

  @override
  String get meetingTranscriptSearchHint => 'جستجو در رونوشت…';

  @override
  String get meetingSpeakerEveryone => 'همه';

  @override
  String get meetingSpeakerOthers => 'دیگران';

  @override
  String get meetingTranscriptEmpty => 'هنوز رونوشتی نیست.';

  @override
  String get meetingActionItemsEmpty => 'مورد اقدامی استخراج نشد.';

  @override
  String get meetingActionItemFrom => 'از این جلسه';

  @override
  String get meetingCreateTicket => 'ایجاد تیکت';

  @override
  String meetingTicketCreated(String key) {
    return 'تیکت ⁨$key⁩ ایجاد و اعزام شد.';
  }

  @override
  String get meetingTicketFailed => 'ایجاد تیکت ممکن نشد.';

  @override
  String get meetingDecisionsEmpty => 'تصمیمی ثبت نشده.';

  @override
  String get meetingEditTitle => 'ویرایش عنوان';

  @override
  String get meetingTitleLabel => 'عنوان';

  @override
  String get meetingAddActionItem => 'افزودن مورد اقدام';

  @override
  String get meetingEditActionItem => 'ویرایش مورد اقدام';

  @override
  String get meetingDeleteActionItem => 'حذف مورد اقدام';

  @override
  String get meetingActionItemContentLabel => 'مورد اقدام';

  @override
  String get meetingActionItemContentHint => 'چه باید رخ دهد؟';

  @override
  String get meetingActionItemOwnerLabel => 'مالک';

  @override
  String get meetingActionItemOwnerHint => 'مسئول کیست؟ (اختیاری)';

  @override
  String get meetingAddDecision => 'افزودن تصمیم';

  @override
  String get meetingEditDecision => 'ویرایش تصمیم';

  @override
  String get meetingDeleteDecision => 'حذف تصمیم';

  @override
  String get meetingDecisionContentLabel => 'تصمیم';

  @override
  String get meetingDecisionContentHint => 'چه تصمیمی گرفته شد؟';

  @override
  String get meetingReRunStarted => 'خلاصه‌ساز دوباره روی رونوشت اجرا می‌شود…';

  @override
  String get meetingReRunNoTranscript => 'هنوز رونوشتی برای خلاصه نیست.';

  @override
  String get meetingNotesEmptyDescription =>
      'آن‌ها را از رونوشت بسازید یا یادداشت‌های خودتان را بنویسید.';

  @override
  String get meetingNotesGenerate => 'ساخت یادداشت‌ها';

  @override
  String get meetingNotesWriteOwn => 'نوشتن یادداشت خودتان';

  @override
  String get meetingNothingTranscribed => 'چیزی رونویسی نشد.';

  @override
  String get meetingNothingTranscribedDescription =>
      'رونوشتی برای خلاصه کردن نیست، اما همچنان می‌توانید یادداشت‌های خودتان را داشته باشید.';

  @override
  String get meetingOverviewSpeakers => 'گویندگان';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'زمان صحبت هر گوینده پس از آماده شدن رونوشت نمایش داده می‌شود.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count مورد دیگر';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share از زمان صحبت، $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'همه موارد اقدام انجام شده‌اند.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'نمایش همه ($count)';
  }

  @override
  String get meetingExportCopied =>
      'یادداشت‌ها به‌صورت Markdown در کلیپ‌بورد کپی شد.';

  @override
  String get meetingExportSaved => 'جلسه برون‌بری شد.';

  @override
  String meetingExportFailed(String error) {
    return 'برون‌بری ناموفق: ⁨$error⁩';
  }

  @override
  String get meetingExportNothing => 'هنوز چیزی برای برون‌بری نیست.';

  @override
  String get meetingPlaybackPlay => 'پخش';

  @override
  String get meetingPlaybackPause => 'مکث';

  @override
  String get meetingPlaybackUnavailable =>
      'پخش صدا روی این دستگاه در دسترس نیست.';

  @override
  String get meetingDetectedTitle => 'جلسه تشخیص داده شد';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'به نظر می‌رسد «⁨$label⁩» در جریان است. ضبط شود؟';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'به نظر می‌رسد جلسه‌ای در جریان است. ضبط شود؟';

  @override
  String get meetingDetectedDismiss => 'نادیده گرفتن';

  @override
  String get meetingAutoStopTitle =>
      'این جلسه تمام به نظر می‌رسد. ضبط متوقف شود؟';

  @override
  String get meetingAutoStopStop => 'توقف';

  @override
  String get meetingAutoStopKeep => 'ادامهٔ ضبط';

  @override
  String get meetingAutoDetect => 'تشخیص خودکار جلسات';

  @override
  String get meetingAutoDetectDescription =>
      'تقویم و برنامه‌های کنفرانس را ببین و وقتی جلسه شروع شد پیشنهاد ضبط بده.';

  @override
  String get meetingsRecordingCrumb => 'در حال ضبط…';

  @override
  String get meetingRecordTitleHint => 'عنوان جلسه';

  @override
  String get meetingRecordTappingLabel => 'در حال دریافت:';

  @override
  String get meetingRecordMic => 'میکروفون';

  @override
  String get meetingRecordSystemAudio => 'صدای سیستم';

  @override
  String get meetingRecordPause => 'مکث';

  @override
  String get meetingRecordResume => 'ازسرگیری';

  @override
  String get meetingRecordStop => 'توقف و خلاصه';

  @override
  String get meetingRecordYourNotes => 'یادداشت‌های شما';

  @override
  String get meetingRecordNotesPlaceholder =>
      'هنگام شنیدن بنویسید. چند تکه کافی است — پس از توقف، عامل با رونوشت گسترششان می‌دهد.';

  @override
  String get meetingRecordLiveTranscript => 'رونوشت زنده';

  @override
  String get meetingRecordDecoding => 'رمزگشایی روی دستگاه';

  @override
  String get meetingRecordListening =>
      'در حال شنیدن… گفتار ظرف یک‌دو ثانیه اینجا ظاهر می‌شود، با برچسب شما / دیگران.';

  @override
  String get meetingRecordPausedHint =>
      'مکث — تا ازسرگیری صدا نادیده گرفته می‌شود.';

  @override
  String get meetingRecordNotActive => 'ضبط فعالی نیست.';

  @override
  String get meetingHudRecording => 'در حال ضبط';

  @override
  String get meetingHudPaused => 'مکث‌شده';

  @override
  String get meetingHudOpen => 'باز کردن';

  @override
  String get meetingHudStop => 'توقف';

  @override
  String get meetingToolbarPopOut => 'جدا کردن';

  @override
  String get meetingToolbarHoldToStop => 'نگه دارید تا ضبط متوقف شود';

  @override
  String get meetingToolbarSemanticLabel => 'نوار ابزار ضبط جلسه';

  @override
  String get orchestrate => 'ارکستر کردن';

  @override
  String get messageFailed => 'اجرا ناموفق';

  @override
  String get turnLimitReached => 'در حد نوبت متوقف شد — برای ادامه پاسخ دهید';

  @override
  String get retried => 'دوباره تلاش شد';

  @override
  String replyingTo(String name) {
    return 'در پاسخ به ⁨$name⁩';
  }

  @override
  String get transcriptThinking => 'در حال فکر…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'فکر کرد به مدت $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'در حال ویرایش…';

  @override
  String get transcriptStatusReadingFiles => 'در حال خواندن فایل‌ها…';

  @override
  String get transcriptStatusSearching => 'در حال جستجوی کدبیس…';

  @override
  String get transcriptStatusRunningCommands => 'در حال اجرای فرمان‌ها…';

  @override
  String get transcriptStatusResponding => 'در حال پاسخ…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'در حال اجرای ⁨$tool⁩…';
  }

  @override
  String get transcriptInput => 'ورودی';

  @override
  String get transcriptOutput => 'خروجی';

  @override
  String get transcriptErrorLabel => 'خطا';

  @override
  String get transcriptSandboxBlocked => 'سندباکس کنشی را مسدود کرد';

  @override
  String transcriptShowFullOutput(int kb) {
    return '+$kb KB خروجی کامل';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'نمایش هر $count خط';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'نمایش $count خط اول';
  }

  @override
  String get transcriptGrepNoMatches => 'موردی نیست';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches مورد',
      one: '1 مورد',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files فایل',
      one: '1 فایل',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'شخص $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'تغییر نام گوینده';

  @override
  String get meetingRenameSpeakerTitle => 'تغییر نام گوینده';

  @override
  String get meetingSpeakerNameLabel => 'نام';

  @override
  String get meetingSpeakerSuggestFromCalendar => 'از دعوت‌شدگان این جلسه';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'اعمال به همهٔ بلوک‌های این گوینده';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'وقتی خاموش است فقط خط انتخاب‌شده تغییر نام می‌یابد.';

  @override
  String get meetingLinkEvent => 'پیوند به رویداد';

  @override
  String get meetingChangeEvent => 'تغییر رویداد';

  @override
  String get meetingLinkEventTitle => 'پیوند به رویداد تقویم';

  @override
  String get meetingLinkEventSearchHint => 'جستجوی رویدادها';

  @override
  String get meetingLinkEventEmpty => 'رویداد تقویم نزدیکی نیست';

  @override
  String get meetingUnlinkEvent => 'برداشتن پیوند';

  @override
  String get calendarLinkExistingMeeting => 'پیوند به جلسهٔ موجود';

  @override
  String get calendarLinkMeetingTitle => 'پیوند یک جلسه';

  @override
  String get calendarLinkMeetingSearchHint => 'جستجوی جلسات';

  @override
  String get calendarLinkMeetingEmpty => 'جلسه‌ای برای پیوند نیست';

  @override
  String get meetingRenameSpeakerFailed => 'تغییر نام گوینده ممکن نشد';

  @override
  String get calendarLinkUpdateFailed => 'به‌روزرسانی پیوند تقویم ممکن نشد';

  @override
  String get rename => 'تغییر نام';

  @override
  String get notNow => 'فعلاً نه';

  @override
  String get meetingSaveVoiceProfileTitle => 'نمایهٔ صوتی ذخیره شود؟';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return '⁨$name⁩ در جلسات آینده با ذخیرهٔ اثر صدا خودکار شناخته شود.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'نمایهٔ صوتی ⁨$name⁩ ذخیره شد';
  }

  @override
  String get meetingVoiceProfileSaveFailed => 'ذخیرهٔ نمایهٔ صوتی ممکن نشد';

  @override
  String get voiceProfilesSection => 'نمایه‌های صوتی';

  @override
  String get voiceProfilesDescription =>
      'صداهای ذخیره‌شده در جلسات آینده خودکار شناخته می‌شوند.';

  @override
  String get voiceProfilesEmpty =>
      'هنوز صدای ذخیره‌شده‌ای نیست. در رونوشت جلسه گوینده را نام‌گذاری کنید، سپس «ذخیرهٔ نمایهٔ صوتی» را انتخاب کنید.';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نمونه',
      one: '1 نمونه',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'تغییر نام نمایهٔ صوتی';

  @override
  String get deleteVoiceProfileTitle => 'نمایهٔ صوتی حذف شود؟';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'شناخت ⁨$name⁩ متوقف شود؟ اثر صدای ذخیره‌شده برداشته می‌شود. نام‌های اعمال‌شده در جلسات گذشته می‌مانند.';
  }

  @override
  String get connectedLabel => 'متصل';

  @override
  String get ideTabGeneral => 'عمومی';

  @override
  String get ideTabExplorer => 'کاوشگر';

  @override
  String get ideTabSourceControl => 'کنترل منبع';

  @override
  String get generalSectionTodos => 'کارها';

  @override
  String get generalSectionGoals => 'اهداف';

  @override
  String get goalRunStatusActive => 'فعال';

  @override
  String get goalRunStatusPaused => 'مکث‌شده';

  @override
  String get goalRunStatusCompleted => 'کامل‌شده';

  @override
  String get goalRunStatusFailed => 'ناموفق';

  @override
  String get goalRunStatusCancelled => 'لغوشده';

  @override
  String get goalRunStatusBudgetExhausted => 'بودجه تمام شد';

  @override
  String get goalRunPause => 'مکث هدف';

  @override
  String get goalRunResume => 'ازسرگیری هدف';

  @override
  String goalRunResumeRaise(String cap) {
    return 'ازسرگیری · سقف تا ⁨$cap⁩';
  }

  @override
  String get goalRunStop => 'توقف هدف';

  @override
  String get generalSectionAgents => 'عامل‌ها';

  @override
  String get generalSectionTerminals => 'ترمینال‌ها';

  @override
  String get generalTodosEmpty => 'هنوز کاری نیست';

  @override
  String agentsPanelStopChild(String title) {
    return 'توقف $title';
  }

  @override
  String get agentMessageKindQuestion => 'پرسش';

  @override
  String get agentMessageKindAnswer => 'پاسخ';

  @override
  String get agentMessageKindProgress => 'پیشرفت';

  @override
  String get agentMessageKindReport => 'گزارش';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'پیام از $from به $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'باز کردن $title';
  }

  @override
  String get generalTerminalsEmpty => 'ترمینالی باز نیست';

  @override
  String get generalSectionBrowsers => 'مرورگرها';

  @override
  String get generalSectionComputers => 'رایانه‌ها';

  @override
  String get generalBrowsersEmpty => 'مرورگری باز نیست';

  @override
  String get generalComputersEmpty => 'رایانه‌ای باز نیست';

  @override
  String get generalSectionPhones => 'تلفن‌ها';

  @override
  String get generalPhonesEmpty => 'تلفنی باز نیست';

  @override
  String get pauseAgent => 'مکث عامل';

  @override
  String get resumeAgent => 'ازسرگیری عامل';

  @override
  String get agentCannotPause =>
      'این عامل را نمی‌توان مکث کرد — به‌جایش متوقف کنید.';

  @override
  String get goalClear => 'پاک کردن هدف';

  @override
  String get undoLabelGoalClear => 'پاک کردن هدف';

  @override
  String get todoStatusPending => 'شروع‌نشده';

  @override
  String get todoStatusInProgress => 'در جریان';

  @override
  String get todoStatusCompleted => 'انجام‌شده';

  @override
  String get reorderTodo => 'تغییر ترتیب کار';

  @override
  String get focusTerminal => 'تمرکز روی ترمینال';

  @override
  String get focusMachine => 'تمرکز روی ماشین';

  @override
  String get focusBrowser => 'تمرکز روی مرورگر';

  @override
  String get todoEditorTitle => 'ویرایش کارها';

  @override
  String get todoEditorHint =>
      'یک مورد در هر خط. از ⁨- [ ]⁩ برای در انتظار، ⁨- [~]⁩ برای در جریان، ⁨- [x]⁩ برای انجام‌شده.';

  @override
  String get todoNeedsText => 'پس از فرمان متنی اضافه کنید';

  @override
  String get todoNotFound => 'کار مطابقی نیست';

  @override
  String get todoCleared => 'فهرست کارها پاک شد';

  @override
  String get todoNothingToCopy => 'چیزی برای کپی نیست';

  @override
  String todoAdded(String content) {
    return '«⁨$content⁩» افزوده شد';
  }

  @override
  String todoStarted(String content) {
    return '«⁨$content⁩» شروع شد';
  }

  @override
  String todoCompleted(String content) {
    return '«⁨$content⁩» کامل شد';
  }

  @override
  String todoRemoved(String content) {
    return '«⁨$content⁩» برداشته شد';
  }

  @override
  String todoCopied(int count) {
    return '$count مورد کپی شد';
  }

  @override
  String todoImported(int count) {
    return '$count مورد وارد شد';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'فرمان کار ناشناخته «⁨$name⁩»';
  }

  @override
  String get terminal => 'ترمینال';

  @override
  String get ideCloseTab => 'بستن زبانه';

  @override
  String get ideReopenClosedTab => 'بازگشایی زبانه بسته‌شده';

  @override
  String get ideSplitEditor => 'تقسیم ویرایشگر';

  @override
  String get ideSplitRight => 'تقسیم به راست';

  @override
  String get ideSplitDown => 'تقسیم به پایین';

  @override
  String get ideSplitLeft => 'تقسیم به چپ';

  @override
  String get ideSplitUp => 'تقسیم به بالا';

  @override
  String get ideCloseGroup => 'بستن گروه';

  @override
  String get ideCloseOthers => 'بستن بقیه';

  @override
  String get ideCloseToRight => 'بستن به راست';

  @override
  String get ideCloseSaved => 'بستن ذخیره‌شده‌ها';

  @override
  String get ideCloseAll => 'بستن همه';

  @override
  String get ideSplit => 'تقسیم';

  @override
  String get ideToggleSidebar => 'تغییر وضعیت نوار کناری';

  @override
  String get ideNewTab => 'باز کردن ویرایشگر';

  @override
  String get ideNewTabMenu => 'زبانهٔ جدید';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'بازبینی کد (⁨$repo⁩)';
  }

  @override
  String get ideRevertConfirmTitle => 'بازگردانی تغییرات';

  @override
  String get ideRevertUntracked => 'فایل‌های ردیابی‌نشده قابل بازگردانی نیستند';

  @override
  String get ideRevertFailed =>
      'بازگردانی فایل‌ها ممکن نشد. worktree گفتگو ممکن است در دسترس نباشد.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل',
      one: '1 فایل',
    );
    return '$_temp0 بازگردانده نشد (ردیابی‌نشده).';
  }

  @override
  String get ideSearchMatchCase => 'تطبیق بزرگ‌کوچک';

  @override
  String get ideSearchWholeWord => 'کلمهٔ کامل';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'فیلترهای جستجو';

  @override
  String get ideSearchFilesToInclude => 'فایل‌های شامل';

  @override
  String get ideSearchFilesToExclude => 'فایل‌های مستثنی';

  @override
  String get ideNoOpenTabs => 'زبانه‌ای باز نیست — با + باز کنید';

  @override
  String get ideBrowserAddressHint => 'نشانی وارد کنید یا جستجو کنید';

  @override
  String get ideSimpleWebBrowser => 'مرورگر وب ساده';

  @override
  String get ideWebBrowser => 'مرورگر وب';

  @override
  String get ideBrowserEnterUrl =>
      'برای شروع مرور یک URL در نوار نشانی وارد کنید';

  @override
  String get ideCodeServer => 'ویرایشگر';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'تغییرات ⁨$fileName⁩ ذخیره شود؟';
  }

  @override
  String get ideUnsavedChangesBody => 'اگر ذخیره نکنید تغییرات از دست می‌رود.';

  @override
  String get ideDontSave => 'ذخیره نشود';

  @override
  String get editorAutoSave => 'ذخیرهٔ خودکار';

  @override
  String get editorAutoSaveDescription =>
      'تغییرات ویرایشگر توکار را خودکار ذخیره کن.';

  @override
  String get editorAutoSaveOff => 'خاموش';

  @override
  String get editorAutoSaveAfterDelay => 'پس از تأخیر';

  @override
  String get editorAutoSaveOnFocusChange => 'با تغییر تمرکز';

  @override
  String get ideCodeServerUnavailable =>
      'code-server روی این سرور در دسترس نیست';

  @override
  String get ideCodeServerUnavailableHint =>
      '⁨code-server⁩ (⁨coder/code-server⁩) را روی میزبان سرور نصب کنید، سپس ویرایشگر را دوباره باز کنید.';

  @override
  String get ideCodeServerInstalling => 'آماده‌سازی ویرایشگر…';

  @override
  String get ideCodeServerOpenInBrowser => 'باز کردن ویرایشگر در مرورگر';

  @override
  String get ideCodeServerError => 'باز کردن ویرایشگر ممکن نشد';

  @override
  String get paneSuspendedCaption =>
      'برای صرفه‌جویی در منابع معلق شد — با تمرکز دوباره بارگذاری می‌شود';

  @override
  String get ideFolderLoadFailed => 'بارگذاری این پوشه ممکن نشد';

  @override
  String get ideFileSearchFailed => 'جستجوی فایل‌ها ممکن نشد';

  @override
  String get ideSearchInFiles => 'جستجو در فایل‌ها';

  @override
  String get ideNoContentMatches => 'موردی نیست';

  @override
  String get ideSourceControlCreatePr => 'ایجاد pull request';

  @override
  String get ideSourceControlNoChanges => 'بدون تغییر';

  @override
  String get noReposInConversation => 'مخزنی در این گفتگو نیست';

  @override
  String get ideSourceControlNoSpace =>
      'گفتگویی باز کنید تا تغییراتش را ببینید';

  @override
  String get ideFileLoading => 'در حال بارگذاری…';

  @override
  String get ideFileBinary => 'فایل باینری';

  @override
  String get mcpApprovalMode => 'تأیید ابزار';

  @override
  String get mcpApprovalModeDescription =>
      'کدام کنش‌های ابزارهای خود Control Center، که از طریق نقطهٔ پایانی MCP یا توسط عامل‌هایش فراخوانی می‌شوند، بدون پرسش اجرا شوند. خواندن همیشه مجاز است؛ سطوح بالاتر تأیید می‌خواهند. سرورهای داخل یک اجرا از سیاست کنش‌های همان اجرا پیروی می‌کنند.';

  @override
  String get mcpApprovalAlwaysAsk => 'همیشه بپرس';

  @override
  String get mcpApprovalWrite => 'تأیید خودکار نوشتن';

  @override
  String get mcpApprovalYolo => 'تأیید خودکار همه';

  @override
  String get mcpReconnect => 'اتصال دوباره';

  @override
  String get mcpStatusConnected => 'متصل';

  @override
  String get mcpStatusConnecting => 'در حال اتصال…';

  @override
  String get mcpStatusNeedsAuth => 'نیاز به مجوز';

  @override
  String get mcpStatusFailed => 'ناموفق';

  @override
  String get mcpStatusCircuitOpen => 'مکث‌شده';

  @override
  String get mcpStatusDisabled => 'غیرفعال';

  @override
  String get providersAndModels => 'ارائه‌دهنده‌ها و مدل‌ها';

  @override
  String get providersAndModelsDescription =>
      'هر ارائه‌دهنده‌ای که عامل داخلی می‌تواند استفاده کند را فهرست کنید — کلید API بگذارید یا با مرورگر وارد شوید، مدل‌ها و قیمت هر ارائه‌دهندهٔ متصل را ببینید و کنترل کنید این فضای کاری کدام ارائه‌دهنده‌ها را می‌تواند استفاده کند.';

  @override
  String get syncNow => 'همگام‌سازی اکنون';

  @override
  String syncNowResult(int applied, int failed) {
    return 'همگام‌سازی کامل — $applied اعمال شد، $failed ناموفق';
  }

  @override
  String syncNowFailed(String error) {
    return 'همگام‌سازی ناموفق: ⁨$error⁩';
  }

  @override
  String get denied => 'ردشده';

  @override
  String get allowed => 'مجاز';

  @override
  String allowProviderSemantic(String provider) {
    return 'اجازهٔ ⁨$provider⁩';
  }

  @override
  String enabledViaEnv(String key) {
    return 'فعال از طریق ⁨$key⁩';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output در هر 1M';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens زمینه';
  }

  @override
  String get subscriptionUsage => 'مصرف اشتراک';

  @override
  String get subscriptionUsageUnavailable => 'در دسترس نیست';

  @override
  String get subscriptionUsageExhausted => 'سهمیه تمام شد';

  @override
  String get subscriptionUsageSignInRequired => 'دوباره وارد شوید';

  @override
  String get subscriptionUsageSignInExpired =>
      'ورود منقضی شد، در اجرای بعدی تمدید می‌شود';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent٪ استفاده‌شده';
  }

  @override
  String resetsIn(String duration) {
    return 'بازنشانی در $duration';
  }

  @override
  String get feedbackHelpful => 'مفید بود';

  @override
  String get feedbackNotHelpful => 'مفید نبود';

  @override
  String get modeAgent => 'عامل';

  @override
  String get modePlan => 'برنامه';

  @override
  String get modeReview => 'بازبینی';

  @override
  String get modeOrchestrate => 'ارکستر';

  @override
  String get modeAgentDescription =>
      'مستقیماً روی کار اصلی کار می‌کند: فایل‌ها را می‌خواند، ویرایش می‌کند و دستورها را اجرا می‌کند.';

  @override
  String get modePlanDescription =>
      'برنامه‌ای می‌خواند و پیشنهاد می‌کند تا شما تأیید کنید. تا زمانی که شما تأیید نکنید، چیزی را تغییر نمی‌دهد.';

  @override
  String get modeReviewDescription =>
      'کار را بازبینی می‌کند و یافته‌ها را گزارش می‌دهد. چیزی را تغییر نمی‌دهد.';

  @override
  String get modeOrchestrateDescription =>
      'کار را به گفتگوهای فرعی واگذار می‌کند و بر آن‌ها نظارت می‌کند. خودش نمی‌تواند فایل‌ها را ویرایش کند یا دستورها را اجرا کند.';

  @override
  String get editorTheme => 'تم ویرایشگر';

  @override
  String get editorThemeDescription =>
      'یک تم رنگی VS Code وارد کنید تا دیف و ویرایشگر توکار با IDE شما جور شود.';

  @override
  String get editorThemePasteHint =>
      'محتوای فایل JSON تم رنگی VS Code را جای‌گذاری کنید';

  @override
  String get editorThemeImported => 'تم وارد شد';

  @override
  String get editorThemeInvalid => 'این شبیه تم معتبر VS Code نیست';

  @override
  String get importTheme => 'وارد کردن تم';

  @override
  String get clearTheme => 'پاک کردن تم';

  @override
  String get openInDiffViewer => 'باز کردن در نمایشگر دیف';

  @override
  String get shellCommand => 'فرمان';

  @override
  String get shellOutput => 'خروجی';

  @override
  String get revertToHere => 'بازگردانی تا اینجا';

  @override
  String get revertConfirmBody =>
      'پیام‌های پس از این نقطه پنهان و تغییرات فایل عامل تا این نوبت برگردانده شود؟ می‌توانید این را واگرد کنید.';

  @override
  String get revert => 'بازگردانی';

  @override
  String get revertedToHere => 'تا اینجا بازگردانده شد';

  @override
  String get nothingToRevert => 'چیزی برای بازگردانی نیست';

  @override
  String get undoRevert => 'واگرد بازگردانی';

  @override
  String get revertUndone => 'بازگردانی واگرد شد';

  @override
  String get systemBehavior => 'رفتار سیستم';

  @override
  String get keepAwakeTitle => 'بیدار نگه داشتن رایانه هنگام اجرای عامل‌ها';

  @override
  String get keepAwakeOnSubtitle =>
      'تا وقتی عاملی کار می‌کند رایانه به خواب نمی‌رود';

  @override
  String get keepAwakeOffSubtitle =>
      'حتی هنگام کار عامل رایانه ممکن است بخوابد';

  @override
  String get spaces => 'فضاها';

  @override
  String get spacesHomeDescription =>
      'فضایی از فهرست انتخاب کنید، یا یکی جدید شروع کنید.';

  @override
  String get noSpacesYet => 'هنوز فضایی نیست';

  @override
  String get newSpace => 'فضای جدید';

  @override
  String get spaceName => 'نام فضا';

  @override
  String get spaceReposHint => 'مخزن‌های شامل';

  @override
  String get newSpaceFolder => 'پوشهٔ جدید';

  @override
  String get folderName => 'نام پوشه';

  @override
  String get spaceFolderNone => 'بدون پوشه';

  @override
  String get spaceFolderField => 'پوشه';

  @override
  String get renameSpaceFolder => 'تغییر نام پوشه';

  @override
  String get deleteSpaceFolder => 'حذف پوشه';

  @override
  String get moveSpaceToFolder => 'انتقال فضا به پوشه';

  @override
  String get removeSpaceFromFolder => 'برداشتن فضا از پوشه';

  @override
  String get spaceFolderActions => 'کنش‌های پوشه';

  @override
  String get deleteFolderWithSpacesWarning =>
      'حذف دائمی فضاها، پیام‌ها و پوشه‌های کاری آن‌ها را برای همه پاک می‌کند. این کار بازگشت‌پذیر نیست.';

  @override
  String get deleteSpacesInFolder => 'حذف دائمی فضاهای این پوشه';

  @override
  String get deleteFolderAndSpaces => 'حذف پوشه و فضاها';

  @override
  String get keepSpacesInFolder =>
      'در غیر این صورت، فضاها خارج از پوشه باقی می‌مانند.';

  @override
  String get noSpaceFoldersYet => 'هنوز پوشه‌ای وجود ندارد';

  @override
  String get spaceFolderPin => 'سنجاق کردن پوشه';

  @override
  String get spaceFolderUnpin => 'برداشتن سنجاق پوشه';

  @override
  String get spaceFolderCustomize => 'سفارشی‌سازی…';

  @override
  String get spaceFolderCustomizeTitle => 'سفارشی‌سازی پوشه';

  @override
  String get spaceFolderIconKindIcon => 'نماد';

  @override
  String get spaceFolderIconKindEmoji => 'ایموجی';

  @override
  String get spaceFolderIconKindMonogram => 'مونوگرام';

  @override
  String get spaceFolderEmojiHint => 'تایپ یا چسباندن یک ایموجی';

  @override
  String get spaceFolderMonogramHint => 'یک تا سه حرف';

  @override
  String get spaceFolderRemoveIcon => 'حذف نماد';

  @override
  String get spaceFolderNoIconsMatch => 'نمادی پیدا نشد';

  @override
  String get spaceFolderColor => 'رنگ';

  @override
  String get spaceFolderColorNeutral => 'پیش‌فرض';

  @override
  String get spaceFolderColorRed => 'قرمز';

  @override
  String get spaceFolderColorOrange => 'نارنجی';

  @override
  String get spaceFolderColorAmber => 'کهربایی';

  @override
  String get spaceFolderColorGreen => 'سبز';

  @override
  String get spaceFolderColorTeal => 'سبز‌آبی';

  @override
  String get spaceFolderColorBlue => 'آبی';

  @override
  String get spaceFolderColorPurple => 'بنفش';

  @override
  String get spaceFolderColorPink => 'صورتی';

  @override
  String get spaceFolderPinnedTooltip => 'سنجاق‌شده';

  @override
  String get spaceFolderSharedTooltip => 'به‌اشتراک‌گذاشته‌شده';

  @override
  String spaceFolderShareTitle(String name) {
    return 'اشتراک‌گذاری «$name»';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'تا وقتی به اشتراک نگذاشته‌اید خصوصی است. افرادی که با آنها به اشتراک می‌گذارید می‌توانند فضاهای داخل آن را، تا جایی که دسترسی‌شان به مخزن‌ها اجازه می‌دهد، باز کنند.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'همه در این فضای کاری این پوشه را می‌بینند';

  @override
  String get spaceFolderShareAddPerson => 'افزودن فرد';

  @override
  String get spaceFolderShareRole => 'نقش';

  @override
  String get sidebarMoveUp => 'انتقال به بالا';

  @override
  String get sidebarMoveDown => 'انتقال به پایین';

  @override
  String get spaceSortTooltip => 'مرتب‌سازی فضاها';

  @override
  String get spaceSortSection => 'مرتب‌سازی بر اساس';

  @override
  String get spaceSortLastUserMessage => 'آخرین پیام کاربر';

  @override
  String get spaceSortCreatedAt => 'تاریخ ایجاد';

  @override
  String get spaceSortManual => 'دستی';

  @override
  String get spaceFolderDenied => 'شما نمی‌توانید این پوشه را تغییر دهید.';

  @override
  String get spaceFolderLocked =>
      'فقط کسی که می‌تواند این پوشه را ویرایش کند یا فضا را به اشتراک بگذارد، می‌تواند آن را از پوشه خارج کند.';

  @override
  String get spaceFolderNeedsShare =>
      'انتقال این فضا تغییر می‌دهد که چه کسی می‌تواند آن را بخواند. فقط کسی که می‌تواند فضا را به اشتراک بگذارد، می‌تواند این کار را انجام دهد.';

  @override
  String get spaceFolderActionFailed => 'به‌روزرسانی پوشه انجام نشد.';

  @override
  String get ideSourceControl => 'کنترل منبع';

  @override
  String get stagedChanges => 'تغییرات مرحله‌بندی‌شده';

  @override
  String get changes => 'تغییرات';

  @override
  String get stageFile => 'مرحله‌بندی';

  @override
  String get unstageFile => 'خروج از مرحله';

  @override
  String get stageAll => 'مرحله‌بندی همهٔ تغییرات';

  @override
  String get unstageAll => 'خروج همه از مرحله';

  @override
  String get stageChangesToCommit => 'مرحله‌بندی تغییرات برای کامیت';

  @override
  String get syncToPrHead => 'واکشی آخرین کامیت‌های PR';

  @override
  String get syncedToPrHead => 'با آخرین کامیت‌های PR همگام شد';

  @override
  String get syncPrHeadDirty =>
      'پیش از همگام‌سازی کامیت کنید یا تغییرات را دور بیندازید';

  @override
  String get syncPrHeadFailed => 'همگام‌سازی با سر PR ممکن نشد';

  @override
  String get spaceLabel => 'فضا';

  @override
  String get keybindingNewSpace => 'فضای جدید';

  @override
  String get jumpToLatest => 'پرش به آخرین';

  @override
  String get streaming => 'در حال استریم';

  @override
  String get newMessages => 'جدید';

  @override
  String get copyLink => 'کپی پیوند';

  @override
  String get linkCopied => 'پیوند کپی شد';

  @override
  String get agentResponding => 'عامل در حال پاسخ';

  @override
  String get agentFinished => 'عامل تمام کرد';

  @override
  String get providerSignOut => 'خروج';

  @override
  String get providerWaitingForDeviceCode => 'منتظر تأیید کد در مرورگر شما…';

  @override
  String get providerDeviceCodeHint =>
      'مطمئن شوید این کد با آنچه در مرورگر نشان داده می‌شود یکی است، سپس تأیید کنید.';

  @override
  String get providerPlanUsageLoading => 'در حال بررسی مصرف طرح…';

  @override
  String get providerPlanUsageUnavailable => 'این طرح مصرفی گزارش نکرد.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'کلید API ⁨$provider⁩ حذف شود؟';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'کلید ذخیره‌شده حذف می‌شود و دوباره نشان داده نمی‌شود. عامل‌هایی که از مدل‌های ⁨$provider⁩ استفاده می‌کنند تا جای‌گذاری کلید جدید کار نمی‌کنند.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return '⁨$provider⁩ حذف شود؟';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'ارائه‌دهندهٔ ⁨$provider⁩ و کلید ذخیره‌شده‌اش حذف می‌شوند. عامل‌های قفل‌شده به مدل‌هایش کار را متوقف می‌کنند.';
  }

  @override
  String get providerApiKeyHint => 'یک کلید API جای‌گذاری کنید';

  @override
  String get providerApiKeyStoredHint =>
      'کلید API دیگری جای‌گذاری کنید تا اضافه شود';

  @override
  String get providerAddAnotherAccount => 'افزودن حساب دیگر';

  @override
  String get providerActiveBadge => 'فعال';

  @override
  String get providerSignInExpired => 'ورود منقضی شد';

  @override
  String get providerOauthAccountFallback => 'حساب OAuth';

  @override
  String get providerApiKeyFallback => 'کلید API';

  @override
  String get providerRemoveCredentialConfirmTitle => 'این اعتبارنامه حذف شود؟';

  @override
  String get providerSignOutAccountConfirmTitle => 'از این حساب خارج شوید؟';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'عامل‌های ⁨$provider⁩ به کلیدها و حساب‌های دیگرش برمی‌گردند. اگر هیچ‌کدام نماند تا افزودن یکی کار نمی‌کنند.';
  }

  @override
  String get providerBaseUrlHint => 'URL پایه (اختیاری)';

  @override
  String get addProvider => 'افزودن ارائه‌دهنده';

  @override
  String get noCustomProviders => 'هنوز ارائه‌دهندهٔ سفارشی نیست.';

  @override
  String get providerNameLabel => 'نام';

  @override
  String get apiTypeLabel => 'نوع API';

  @override
  String get providerBaseUrlLabel => 'URL پایه';

  @override
  String get providerApiKeyOptionalHint => 'کلید API (اختیاری)';

  @override
  String get dialectOpenAiCompatible => 'سازگار با OpenAI';

  @override
  String get dialectAnthropicCompatible => 'سازگار با Anthropic';

  @override
  String get removeProviderTooltip => 'حذف ارائه‌دهنده';

  @override
  String get providerLogInWithBrowser => 'ورود با مرورگر';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'ورود به ⁨$provider⁩';
  }

  @override
  String providerLoginFailed(String error) {
    return 'ورود ناموفق: ⁨$error⁩';
  }

  @override
  String get providerWaitingForBrowser => 'منتظر مجوز شما در مرورگر…';

  @override
  String get providerPasteCodeHint => 'یا کد را از مرورگر جای‌گذاری کنید';

  @override
  String get providerCompleteLogin => 'تکمیل';

  @override
  String get providerConnectedApiKey => 'متصل از طریق کلید API';

  @override
  String get providerConnectedOauth => 'متصل';

  @override
  String providerConnectedAccount(String account) {
    return 'متصل · ⁨$account⁩';
  }

  @override
  String get providerLocalReady => 'محلی · آماده';

  @override
  String get providerNotConnected => 'متصل نیست';

  @override
  String get preparingWorkspace => 'آماده‌سازی فضای کاری…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'در حال اجرای کارهای worktree برای ⁨$repo⁩…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'در حال کلون ⁨$repo⁩…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'در حال checkout pull request در ⁨$repo⁩…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'در حال راه‌اندازی عامل ⁨$agent⁩…';
  }

  @override
  String get workspacePrepFailed => 'راه‌اندازی فضای کاری ناموفق بود';

  @override
  String get workspacePrepStopped => 'راه‌اندازی فضای کاری متوقف شد';

  @override
  String get stopWorkspacePrep => 'توقف آماده‌سازی';

  @override
  String get stopWorkspacePrepTooltip => 'توقف آماده‌سازی این فضای کاری';

  @override
  String get stopWorkspacePrepConfirm =>
      'آماده‌سازی این فضای کاری متوقف شود؟ کلون در جریان دور ریخته می‌شود — می‌توانید دوباره از اینجا شروع کنید.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count پیام وقتی آماده شود ارسال می‌شود';
  }

  @override
  String get membersNav => 'اعضا';

  @override
  String get membersSettingsDescription =>
      'افراد با دسترسی به این فضای کاری: فهرست، دعوت‌ها و رد حسابرسی';

  @override
  String get memberRosterLabel => 'فهرست اعضا';

  @override
  String get memberRepoAccessAction => 'دسترسی مخزن';

  @override
  String memberRepoAccessTitle(String name) {
    return 'دسترسی مخزن برای ⁨$name⁩';
  }

  @override
  String get roleOwner => 'مالک';

  @override
  String get roleAdmin => 'ادمین';

  @override
  String get roleMember => 'عضو';

  @override
  String get roleViewer => 'بیننده';

  @override
  String get roleGuest => 'مهمان';

  @override
  String get removeMemberTitle => 'حذف عضو';

  @override
  String removeMemberConfirm(String name) {
    return '⁨$name⁩ از این فضای کاری برداشته شود؟ فوراً دسترسی را از دست می‌دهد.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name تنها مالک $count سند است. انتخاب کنید چه کسی آنها را تحویل بگیرد.',
      one: '$name تنها مالک یک سند است. انتخاب کنید چه کسی آن را تحویل بگیرد.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'مالک جدید';

  @override
  String get removeMemberCheckFailed =>
      'بررسی اینکه این عضو چه اسنادی در اختیار دارد ممکن نشد.';

  @override
  String get transferOwnershipAction => 'انتقال مالکیت';

  @override
  String get transferOwnershipTitle => 'انتقال مالکیت';

  @override
  String transferOwnershipConfirm(String name) {
    return '⁨$name⁩ مالک این فضای کاری شود؟ شما ادمین می‌شوید. فقط مالک می‌تواند فضای کاری را حذف کند یا نقش ادمین دیگری را عوض کند.';
  }

  @override
  String get transferOwnershipCta => 'انتقال';

  @override
  String get auditTrailLabel => 'رد حسابرسی مجوز';

  @override
  String get auditTrailDescription =>
      'هر اجازه و رد، زنجیره‌شده با هش تا ورودی تغییر یا حذف‌شده قابل تشخیص باشد.';

  @override
  String get auditVerifyChain => 'تأیید زنجیره';

  @override
  String auditChainIntact(int count) {
    return 'زنجیره سالم — $count ورودی تأیید شد';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'زنجیره در ورودی ⁨$seq⁩ شکسته: ⁨$reason⁩';
  }

  @override
  String get auditEmpty => 'هنوز تصمیمی ثبت نشده.';

  @override
  String get auditDenied => 'ردشده';

  @override
  String get auditAllowed => 'مجاز';

  @override
  String auditOnBehalfOf(String user) {
    return 'برای ⁨$user⁩';
  }

  @override
  String get policyTemplatesLabel => 'قالب‌های سیاست';

  @override
  String get policyTemplatesDescription =>
      'یک وضعیت شروع اعمال کنید، یا یکی را بین فضاهای کاری جابه‌جا کنید.';

  @override
  String get policyTemplateStrict => 'سخت‌گیر';

  @override
  String get policyTemplateBalanced => 'متعادل';

  @override
  String get policyTemplatePermissive => 'آزاد';

  @override
  String get policyTemplateApply => 'اعمال';

  @override
  String policyTemplateApplied(int count) {
    return '$count قاعده اعمال شد';
  }

  @override
  String get policyExport => 'کپی سیاست';

  @override
  String get policyExported => 'سیاست در کلیپ‌بورد کپی شد';

  @override
  String get policyImport => 'جای‌گذاری سیاست';

  @override
  String policyImported(int count) {
    return '$count قاعده وارد شد';
  }

  @override
  String get approveAndRemember => 'تأیید برای 8 ساعت';

  @override
  String get approveAndRememberTooltip =>
      'این کنش را تأیید می‌کند و 8 ساعت در این فضا برای موارد مشابه نمی‌پرسد. خودش منقضی می‌شود.';

  @override
  String get unknownUserLabel => 'کاربر ناشناخته';

  @override
  String get inviteMember => 'دعوت عضو';

  @override
  String get inviteRepoAccessHeader => 'دسترسی مخزن';

  @override
  String get inviteRepoAccessExplainer =>
      'فقط مخزن‌هایی که علامت می‌زنید با دعوت‌شده در سطح انتخابی شما به اشتراک گذاشته می‌شود. بقیه پنهان می‌ماند.';

  @override
  String get grantLevelRead => 'خواندن';

  @override
  String get grantLevelReview => 'بازبینی';

  @override
  String get grantLevelWrite => 'نوشتن';

  @override
  String get inviteExpiryLabel => 'انقضا در';

  @override
  String get expiryOneDay => '1 روز';

  @override
  String get expirySevenDays => '7 روز';

  @override
  String get expiryThirtyDays => '30 روز';

  @override
  String get createInviteAction => 'ایجاد دعوت';

  @override
  String get inviteOneTimeCodeLabel => 'کد یک‌بارمصرف';

  @override
  String get inviteCodeShownOnce =>
      'این کد فقط یک‌بار نشان داده می‌شود — همین حالا کپی کنید.';

  @override
  String get inviteLinkLabel => 'پیوند دعوت';

  @override
  String get inviteRedeemHint =>
      'کد را با دعوت‌شده به اشتراک بگذارید؛ آن را در برابر URL سرور شما بازخرید می‌کند.';

  @override
  String get inviteScanQr => 'یا برای بازخرید اسکن کنید';

  @override
  String get inviteLoopbackWarningTitle => 'دعوت به نشانی محلی اشاره دارد';

  @override
  String get inviteLoopbackWarningBody =>
      'همکاران روی ماشین‌های دیگر به این سرور نمی‌رسند. تونلی شروع کنید (تنظیمات ← یکپارچه‌سازی‌ها ← اشتراک این سرور) یا به شبکه وصل شوید تا کاربران خارج از میزبان بتوانند وصل شوند.';

  @override
  String get inviteStatusOpen => 'باز';

  @override
  String get inviteStatusUsed => 'استفاده‌شده';

  @override
  String get inviteStatusRevoked => 'لغوشده';

  @override
  String get inviteStatusExpired => 'منقضی';

  @override
  String inviteCreatedTime(String time) {
    return 'ایجادشده $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'انقضا $date';
  }

  @override
  String get noActivityYet => 'هنوز فعالیتی نیست';

  @override
  String get couldNotLoadMembers => 'بارگذاری اعضا ممکن نشد';

  @override
  String get couldNotLoadInvites => 'بارگذاری دعوت‌ها ممکن نشد';

  @override
  String get couldNotLoadActivity => 'بارگذاری فعالیت ممکن نشد';

  @override
  String get yourDevices => 'دستگاه‌های شما';

  @override
  String get yourDevicesDescription =>
      'کلاینت‌های جفت‌شده با حساب شما روی این سرور.';

  @override
  String get noOwnDevices => 'هنوز دستگاهی به حساب شما جفت نشده';

  @override
  String get renameDeviceTitle => 'تغییر نام دستگاه';

  @override
  String get revokeDeviceTitle => 'لغو دستگاه';

  @override
  String revokeDeviceConfirm(String label) {
    return '⁨$label⁩ لغو شود؟ فوراً قطع می‌شود و دیگر به این سرور نمی‌رسد.';
  }

  @override
  String devicePairedTime(String time) {
    return 'جفت‌شده $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'آخرین مشاهده $time';
  }

  @override
  String get deviceNeverSeen => 'هرگز متصل نشده';

  @override
  String get deviceAwaitingApproval => 'در انتظار تأیید';

  @override
  String get profileSectionLabel => 'نمایه';

  @override
  String get displayNameLabel => 'نام نمایشی';

  @override
  String get emailLabel => 'ایمیل';

  @override
  String get gitAuthorNameLabel => 'نام نویسندهٔ Git';

  @override
  String get gitAuthorEmailLabel => 'ایمیل نویسندهٔ Git';

  @override
  String get profileSaved => 'نمایه ذخیره شد';

  @override
  String get presenceOnline => 'آنلاین';

  @override
  String get presenceIdle => 'بیکار';

  @override
  String get presenceTyping => 'در حال تایپ…';

  @override
  String presenceNameStatus(String name, String status) {
    return '⁨$name⁩ — ⁨$status⁩';
  }

  @override
  String get presenceRailLabel => 'چه کسی آنلاین است';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'روشن کردن مزاحم نشوید';

  @override
  String get dndTooltipOff => 'خاموش کردن مزاحم نشوید';

  @override
  String get startPresenting => 'شروع ارائه';

  @override
  String get stopPresenting => 'توقف ارائه';

  @override
  String spotlightPresentingBanner(String name) {
    return '⁨$name⁩ در حال ارائه است';
  }

  @override
  String get spotlightLeave => 'ترک';

  @override
  String typingIndicator(String name) {
    return '⁨$name⁩ در حال تایپ است…';
  }

  @override
  String get ideTabNotes => 'یادداشت‌ها';

  @override
  String get ideSidebarAllViews => 'همهٔ نماها';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'همهٔ نماها ($count پنهان)';
  }

  @override
  String get ideSidebarPinView => 'سنجاق به نوار کناری';

  @override
  String get ideSidebarUnpinView => 'برداشتن سنجاق از نوار کناری';

  @override
  String get notesEmptyHint =>
      'برای هر کسی که این گفتگو را بردارد یادداشتی اضافه کنید…';

  @override
  String get notesEditTooltip => 'ویرایش یادداشت';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'به‌روزرسانی توسط ⁨$name⁩ · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '⁨$name⁩ در حال ویرایش است';
  }

  @override
  String get notesSaveFailed => 'ذخیرهٔ یادداشت ممکن نشد';

  @override
  String get reactionAddTooltip => 'افزودن واکنش';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'واکنش با ⁨$emoji⁩';
  }

  @override
  String get reactionThumbsUp => 'پسندیدن';

  @override
  String get reactionThumbsDown => 'نپسندیدن';

  @override
  String get reactionLaugh => 'خنده';

  @override
  String get reactionHooray => 'هورا';

  @override
  String get reactionConfused => 'سردرگمی';

  @override
  String get reactionHeart => 'قلب';

  @override
  String get reactionRocket => 'موشک';

  @override
  String get reactionEyes => 'چشم‌ها';

  @override
  String get commentReact => 'واکنش';

  @override
  String get commentResolveThread => 'حل رشته';

  @override
  String get commentReopenThread => 'بازگشایی رشته';

  @override
  String get commentCopyLink => 'کپی پیوند نظر';

  @override
  String get commentCopyMarkdown => 'کپی به صورت Markdown';

  @override
  String get commentCopyThreadMarkdown => 'کپی رشته به صورت Markdown';

  @override
  String get commentCopyPrompt => 'کپی به صورت دستور';

  @override
  String get commentCopyThreadPrompt => 'کپی رشته به صورت دستور';

  @override
  String get commentSendToAgent => 'ارسال به عامل';

  @override
  String get commentDelete => 'حذف نظر';

  @override
  String get commentEdit => 'ویرایش نظر';

  @override
  String get commentActions => 'کنش‌های نظر';

  @override
  String get commentDeleteTitle => 'این نظر حذف شود؟';

  @override
  String get commentDeleteBody => 'از درخواست ادغام برداشته می‌شود.';

  @override
  String get commentSentToAgent => 'برای عامل فرستاده شد';

  @override
  String get commentSendFailed => 'ارسال این نظر به عامل ممکن نشد';

  @override
  String get commentDeleteFailed => 'حذف این نظر ممکن نشد';

  @override
  String get autonomyDialLabel => 'خودمختاری';

  @override
  String get autonomyProposeOnly => 'فقط پیشنهاد';

  @override
  String get autonomyActWithApproval => 'عمل با تأیید';

  @override
  String get autonomyActFreely => 'عمل آزاد';

  @override
  String get autonomyDefaultOption => 'پیش‌فرض';

  @override
  String get checkerLabel => 'بررسی‌کننده';

  @override
  String get checkerNone => 'هیچ';

  @override
  String get checkerCaption =>
      'بررسی‌کننده اجراهای کامل‌شدهٔ عامل‌های دیگر را بازبینی می‌کند.';

  @override
  String get takeoverTooltip => 'تصاحب worktree';

  @override
  String get takeoverBannerSelf => 'worktree این گفتگو را تصاحب کرده‌اید';

  @override
  String takeoverBannerOther(String name) {
    return '⁨$name⁩ worktree این گفتگو را تصاحب کرده';
  }

  @override
  String get handBackButton => 'بازگرداندن';

  @override
  String get handBackDialogTitle => 'بازگرداندن worktree';

  @override
  String get handBackDialogNoteHint => 'یادداشت اختیاری برای عامل…';

  @override
  String takeoverFailed(String message) {
    return 'تصاحب ممکن نشد: ⁨$message⁩';
  }

  @override
  String handBackFailed(String message) {
    return 'بازگرداندن ممکن نشد: ⁨$message⁩';
  }

  @override
  String get planReject => 'رد';

  @override
  String get recentLabel => 'اخیر';

  @override
  String get cheatSheetTitle => 'میانبرهای صفحه‌کلید';

  @override
  String get cheatSheetGlobal => 'سراسری';

  @override
  String get cheatSheetThisScreen => 'این صفحه';

  @override
  String get cheatSheetReservedInBrowser => 'رزرو مرورگر';

  @override
  String get keybindingCheatSheet => 'میانبرهای صفحه‌کلید';

  @override
  String get keybindingUndo => 'واگرد';

  @override
  String get keybindingRedo => 'ازنو';

  @override
  String get undone => 'واگرد شد';

  @override
  String get redone => 'ازنو شد';

  @override
  String get undoFailed => 'واگرد ممکن نشد';

  @override
  String get undoLabelTicketEdit => 'ویرایش تیکت';

  @override
  String get undoLabelMessageEdit => 'ویرایش پیام';

  @override
  String get undoLabelTodoStatus => 'وضعیت کار';

  @override
  String get inboxTitle => 'صندوق ورودی';

  @override
  String get inboxReview => 'بازبینی';

  @override
  String get inboxOpen => 'باز';

  @override
  String get inboxAllCaughtUp => 'همه را دیده‌اید';

  @override
  String get inboxGitHubDownTitle => 'GitHub ممکن است قطع باشد';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub وضعیت ⁨$status⁩ گزارش می‌کند، پس pull requestها ممکن است از این فهرست غایب باشند نه اینکه واقعاً تمام شده باشند.';
  }

  @override
  String get inboxGitHubIdentityTitle => 'تأیید حساب GitHub شما ممکن نشد';

  @override
  String get inboxGitHubIdentityBody =>
      'صندوق ورودی بر اساس هویت شما در GitHub مرتب می‌شود. تا بارگذاری خالی می‌ماند، حتی اگر pull request منتظر شما باشد.';

  @override
  String get inboxSeverityBlocking => 'مسدود';

  @override
  String get inboxSeverityWaiting => 'در انتظار';

  @override
  String get inboxSeverityInfo => 'اطلاعات';

  @override
  String get inboxSyncFailed => 'همگام‌سازی ناموفق';

  @override
  String get inboxNeedsYourAttention => 'نیاز به توجه شما';

  @override
  String get inboxSectionNeedsYourReview => 'نیاز به بازبینی شما';

  @override
  String get inboxSectionReturnedToYou => 'بازگشته به شما';

  @override
  String get inboxSectionApproved => 'تأییدشده';

  @override
  String get inboxSectionDrafts => 'پیش‌نویس‌ها';

  @override
  String get inboxSectionWaitingForReviewers => 'در انتظار بازبین‌ها';

  @override
  String get inboxSectionMergingAndMerged => 'در حال ادغام و اخیراً ادغام‌شده';

  @override
  String get inboxSectionWaitingForAuthor => 'در انتظار نویسنده';

  @override
  String get inboxColumnTitle => 'عنوان';

  @override
  String get inboxColumnChanges => 'تغییرات';

  @override
  String get inboxColumnUpdated => 'به‌روزرسانی';

  @override
  String get inboxReviewApproved => 'تأییدشده';

  @override
  String get inboxReviewChangesRequested => 'درخواست تغییرات';

  @override
  String get inboxHeroSubtitle =>
      'هر pull request که شما را درگیر می‌کند، مرتب بر اساس گام بعدی.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request نیاز به بازبینی شما دارند',
      one: '1 pull request نیاز به بازبینی شما دارد',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد بازگشته به شما',
      one: '1 مورد بازگشته به شما',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted => 'آن تغییر ذخیره نشد و برگردانده شد';

  @override
  String get offlinePendingLabel => 'در انتظار';

  @override
  String get offlineSyncingLabel => 'در حال همگام‌سازی';

  @override
  String get copyLinkLabel => 'کپی پیوند این صفحه';

  @override
  String get agentsSectionLabel => 'عامل‌ها';

  @override
  String get fleetWorkersTitle => 'کارگران';

  @override
  String get fleetWorkersSubtitle => 'ماشین‌های آماده برای اجرای کار';

  @override
  String get fleetJobsTitle => 'کارها';

  @override
  String get fleetJobsSubtitle => 'کار توزیع‌شده در ناوگان';

  @override
  String get fleetNoWorkers =>
      'هنوز کارگری نیست — ماشین دومی که ⁨cc_worker --server <url>⁩ را اجرا کند به ناوگان می‌پیوندد.';

  @override
  String get fleetNoJobs => 'کاری نیست.';

  @override
  String get fleetError => 'بارگذاری ناوگان ممکن نشد';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count هسته',
      one: '1 هسته',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'ضربان $time';
  }

  @override
  String get fleetNoHeartbeat => 'هنوز ضربانی نیست';

  @override
  String fleetLastErrorLabel(String error) {
    return 'آخرین خطا: ⁨$error⁩';
  }

  @override
  String get fleetDrain => 'تخلیه';

  @override
  String get fleetResume => 'ازسرگیری';

  @override
  String get fleetRevoke => 'لغو';

  @override
  String get fleetRemove => 'برداشتن';

  @override
  String get fleetRevokeTitle => 'کارگر لغو شود؟';

  @override
  String fleetRevokeBody(String name) {
    return '⁨$name⁩ لغو شود؟ نشستش تمام می‌شود و کارهای فعال دوباره تخصیص می‌یابند.';
  }

  @override
  String get fleetRemoveTitle => 'کارگر برداشته شود؟';

  @override
  String fleetRemoveBody(String name) {
    return '⁨$name⁩ از ناوگان برداشته شود؟ رکوردش حذف می‌شود.';
  }

  @override
  String get fleetActionFailed => 'کنش ناموفق بود';

  @override
  String get fleetJobUnassigned => 'بدون تخصیص';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max تلاش';
  }

  @override
  String get fleetPlacementReasons => 'تصمیم‌های جاگذاری';

  @override
  String get fleetNoPlacements => 'هنوز تصمیم جاگذاری نیست.';

  @override
  String get fleetStatusOnline => 'آنلاین';

  @override
  String get fleetStatusDraining => 'در حال تخلیه';

  @override
  String get fleetStatusOffline => 'آفلاین';

  @override
  String get fleetStatusIncompatible => 'ناسازگار';

  @override
  String get fleetStatusRevoked => 'لغوشده';

  @override
  String get fleetJobStatusQueued => 'در صف';

  @override
  String get fleetJobStatusRunning => 'در حال اجرا';

  @override
  String get fleetJobStatusSucceeded => 'موفق';

  @override
  String get fleetJobStatusFailed => 'ناموفق';

  @override
  String get fleetJobStatusCancelled => 'لغوشده';

  @override
  String get evalsNoSuites => 'هنوز مجموعهٔ ارزیابی نیست.';

  @override
  String get evalsError => 'بارگذاری ارزیابی‌ها ممکن نشد';

  @override
  String get evalsStarterBadge => 'شروع';

  @override
  String evalsDefaultBatch(int count) {
    return 'دستهٔ پیش‌فرض $count';
  }

  @override
  String get evalsRecentRuns => 'اجراهای اخیر';

  @override
  String get evalsNoRuns => 'هنوز اجرایی نیست.';

  @override
  String get evalsPassRate => 'نرخ موفقیت';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'توسط ⁨$who⁩';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'ارزیابی تمام شد — $rate موفق';
  }

  @override
  String get evalsRunFailed => 'اجرای مجموعه ممکن نشد';

  @override
  String get evalsRun => 'اجرا';

  @override
  String get evalsStatusQueued => 'در صف';

  @override
  String get evalsStatusRunning => 'در حال اجرا';

  @override
  String get evalsStatusPassed => 'موفق';

  @override
  String get evalsStatusFailed => 'ناموفق';

  @override
  String get bannerCalendarReconnect => 'اتصال مجدد';

  @override
  String get bannerView => 'نمایش';

  @override
  String get soundscapeTitle => 'منظرهای صوتی';

  @override
  String get soundscapePlay => 'پخش';

  @override
  String get soundscapePause => 'مکث';

  @override
  String get soundscapeMoodLabel => 'حال‌وهوا';

  @override
  String get soundscapeMoodFocus => 'تمرکز';

  @override
  String get soundscapeMoodRelax => 'آرامش';

  @override
  String get soundscapeMoodSleep => 'خواب';

  @override
  String get soundscapeMoodRise => 'خیز';

  @override
  String get soundscapeVolumeLabel => 'بلندی صدا';

  @override
  String get soundscapeTuneLabel => 'تنظیم';

  @override
  String get soundscapeTuneMellow => 'ملایم';

  @override
  String get soundscapeTuneBright => 'درخشان';

  @override
  String get soundscapeTuneEnergetic => 'پرانرژی';

  @override
  String get soundscapeTuneSpacy => 'فضایی';

  @override
  String get soundscapeTuneResetHint => 'دوبار ضربه برای بازنشانی';

  @override
  String get soundscapeSceneLabel => 'در حال پخش';

  @override
  String get soundscapeSceneLoading => 'در حال تنظیم فضا…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'موقعیت';

  @override
  String get soundscapeLocationDetecting => 'در حال تشخیص موقعیت…';

  @override
  String get soundscapeLocationAutoNote => 'موقعیت از این دستگاه می‌آید.';

  @override
  String get soundscapeRefreshWeather => 'تازه‌سازی هوا';

  @override
  String get soundscapeAutoStartLabel => 'شروع با حالت تمرکز';

  @override
  String get soundscapeAutoStartDescription =>
      'وقتی نشست تمرکز شروع می‌شود منظر صوتی خودکار پخش شود.';

  @override
  String get soundscapeReturnToApp => 'بازگشت به برنامه';

  @override
  String get soundscapePopOut => 'جدا کردن پخش‌کننده';

  @override
  String get discussion => 'بحث';

  @override
  String get chat => 'گفتگو';

  @override
  String get saving => 'در حال ذخیره…';

  @override
  String get saved => 'ذخیره شد';

  @override
  String get saveFailed => 'ذخیره ممکن نشد';

  @override
  String get commitAndPush => 'کامیت و پوش';

  @override
  String get commit => 'کامیت';

  @override
  String get commitAmend => 'کامیت (اصلاح)';

  @override
  String get commitAndSync => 'کامیت و همگام‌سازی';

  @override
  String get scmSyncChanges => 'همگام‌سازی تغییرات';

  @override
  String get scmPublishBranch => 'انتشار شاخه';

  @override
  String get scmSyncFailed => 'همگام‌سازی ناموفق بود';

  @override
  String get scmSyncDirty =>
      'پیش از همگام‌سازی تغییرات را کامیت کنید یا کنار بگذارید';

  @override
  String get scmSynced => 'همگام شد';

  @override
  String get scmPushRefused => 'پوش رد شد';

  @override
  String get scmPulledPushRefused => 'کشیده شد، اما پوش رد شد';

  @override
  String get scmPushRefusedHint => 'ریموت یا یک هوک به‌روزرسانی را رد کرد';

  @override
  String get scmSelectBranch => 'یک شاخه برای چک‌اوت انتخاب کنید';

  @override
  String get scmCreateBranch => 'ایجاد شاخه جدید…';

  @override
  String get scmCreateBranchFrom => 'ایجاد شاخه جدید از…';

  @override
  String get scmCheckoutDetached => 'چک‌اوت جدا…';

  @override
  String get scmBranchName => 'نام شاخه';

  @override
  String get scmCreateBranchTitle => 'ایجاد شاخه';

  @override
  String scmFromRef(String ref) {
    return 'از ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'تغییر شاخه ممکن نشد';

  @override
  String get scmCheckoutDirty =>
      'پیش از تغییر شاخه، تغییرات را ثبت یا لغو کنید';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'به ⁨$branch⁩ تغییر کرد';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'جدا در ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'HEAD جدا';

  @override
  String get scmNoBranches => 'شاخه‌ای مطابق نیست';

  @override
  String get scmBranches => 'شاخه‌ها';

  @override
  String get scmRemoteBranches => 'شاخه‌های راه دور';

  @override
  String get scmTags => 'برچسب‌ها';

  @override
  String get scmPickStartPoint => 'یک نقطه شروع انتخاب کنید';

  @override
  String get scmSwitchBranch => 'تغییر شاخه';

  @override
  String get scmPullConflictTitle => 'کشیدن باعث تداخل می‌شود';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'کشیدن $count کامیت روی ⁨$branch⁩ با کار این نسخه‌ی کاری تداخل پیدا می‌کند.';
  }

  @override
  String get scmAskAi => 'از هوش مصنوعی بپرس';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return '⁨$branch⁩ را در ⁨$repo⁩ بکش. $count کامیت از بالادست عقب است و کشیدن با کار محلی تداخل دارد. تداخل‌ها را حل کن و کشیدن را تمام کن.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'پیام ($shortcut برای کامیت روی «$branch»)';
  }

  @override
  String get committed => 'کامیت شد';

  @override
  String get commitAmended => 'کامیت اصلاح شد';

  @override
  String get commitFailed => 'کامیت ناموفق';

  @override
  String get moreCommitActions => 'کنش‌های بیشتر کامیت';

  @override
  String get sourceControl => 'کنترل منبع';

  @override
  String get openInEditor => 'باز کردن در ویرایشگر';

  @override
  String get regexTesterTitle => 'آزمایش عبارت منظم';

  @override
  String get regexTesterHint => 'یک نمونه بنویسید';

  @override
  String get regexMatch => 'مطابقت';

  @override
  String get regexNoMatch => 'بدون مطابقت';

  @override
  String get regexInvalidPattern => 'الگوی نامعتبر';

  @override
  String get symbolLookupNone =>
      'هیچ تعریفی در ایندکس یا این درخواست ادغام نیست';

  @override
  String get symbolLookupInDiff => 'یافت‌شده در این درخواست ادغام';

  @override
  String get symbolLookupFromBase =>
      'از چک‌اوت پایه — درخت کاری این PR هنوز ایندکس نشده است';

  @override
  String get symbolImplementations => 'پیاده‌سازی‌ها';

  @override
  String symbolCallersCount(int count) {
    return '$count فراخوان';
  }

  @override
  String get commitMessageHint => 'پیام کامیت';

  @override
  String get pushedToPr => 'به PR پوش شد';

  @override
  String get pushFailed => 'پوش ناموفق';

  @override
  String get reviewFindings => 'یافته‌ها';

  @override
  String get treeLabel => 'درخت';

  @override
  String get diffViewSettings => 'تنظیمات نمای دیف';

  @override
  String get splitViewLabel => 'شکافته';

  @override
  String get unifiedViewLabel => 'یکپارچه';

  @override
  String get wrapLines => 'شکستن خطوط';

  @override
  String get shiftClickSelectRange => 'Shift-کلیک برای انتخاب بازه';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل',
      one: '1 فایل',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'PR کوچک — $files، حدود $minutes دقیقه برای بازبینی';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'PR متوسط — $files، حدود $minutes دقیقه برای بازبینی';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'PR بزرگ — $files، پیش از بازبینی تقسیم را در نظر بگیرید';
  }

  @override
  String get searchInFiles => 'جستجو در فایل‌ها';

  @override
  String get showFileList => 'نمایش فهرست فایل';

  @override
  String get searchInFilesHintField => 'جستجو در فایل‌ها…';

  @override
  String get searchInFilesHint => 'جستجو در فایل‌های pull request';

  @override
  String get searchInWholeRepo => 'جستجو در کل مخزن';

  @override
  String get searchInThisPullRequest => 'جستجو در این pull request';

  @override
  String get searchNoResults => 'نتیجه‌ای یافت نشد';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتیجه',
      one: '1 نتیجه',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files فایل',
      one: '1 فایل',
    );
    return '$_temp0 در $_temp1';
  }

  @override
  String get discardChangesTitle => 'تغییرات دور انداخته شود؟';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل',
      one: '1 فایل',
    );
    return '$_temp0 به HEAD دور انداخته شود؟ این کار برگشت‌ناپذیر است.';
  }

  @override
  String get discardAll => 'دور انداختن همه';

  @override
  String get discardFailed => 'دور انداختن تغییرات ناموفق بود';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل',
      one: '1 فایل',
    );
    return '$_temp0 دور انداخته شد';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted فایل',
      one: '1 فایل',
    );
    return '$_temp0 دور انداخته شد؛ $skipped رد شد (ردیابی‌نشده)';
  }

  @override
  String get prWorktreeUnavailable => 'فضای کاری آماده نیست';

  @override
  String get prWorktreeUnavailableHint =>
      'آماده‌سازی فایل‌های pull request ناموفق بود. pull request را دوباره باز کنید.';

  @override
  String get timestampRelativeLabel => 'نسبی';

  @override
  String get timestampRawLabel => 'برچسب زمانی';

  @override
  String get previewDeployment => 'پیش‌نمایش استقرار';

  @override
  String previewDeploymentTab(String site) {
    return 'پیش‌نمایش: ⁨$site⁩';
  }

  @override
  String get askForReview => 'درخواست بازبینی…';

  @override
  String get closePrsConfirmTitle => 'pull requestها بسته شوند؟';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request بسته شوند؟',
      one: '1 pull request بسته شود؟',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request بسته شد',
      one: '1 pull request بسته شد',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request تخصیص یافت',
      one: '1 pull request تخصیص یافت',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بازبینی روی $count pull request درخواست شد',
      one: 'بازبینی روی 1 pull request درخواست شد',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کنش ناموفق',
      one: '1 کنش ناموفق',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'نمودار';

  @override
  String get diagramViewSource => 'نمایش منبع';

  @override
  String get diagramHideSource => 'پنهان کردن منبع';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'پیش‌نمایش نمودار در دسترس نیست (⁨$reason⁩)';
  }

  @override
  String get planUnavailable => 'برنامه در دسترس نیست';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گام',
      one: '1 گام',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'تأیید و اجرا';

  @override
  String get planStatusProposed => 'برنامه';

  @override
  String get planStatusApproved => 'برنامه تأیید شد';

  @override
  String get planStatusRejected => 'برنامه رد شد';

  @override
  String get planStatusSuperseded => 'برنامه جایگزین شد';

  @override
  String planRevisionLabel(int revision) {
    return 'بازبینی $revision';
  }

  @override
  String get planOpen => 'باز کردن برنامه';

  @override
  String get planTabTitle => 'برنامه';

  @override
  String get planRefineTitle => 'اصلاح برنامه';

  @override
  String get planRefineHint => 'چه چیزی باید تغییر کند؟';

  @override
  String get planRejectTitle => 'رد برنامه';

  @override
  String get planRejectReasonHint => 'چرا؟ (اختیاری)';

  @override
  String get planStepsHeading => 'گام‌ها';

  @override
  String get planClarificationsHeading => 'شفاف‌سازی‌ها';

  @override
  String planDependsOn(String steps) {
    return 'وابسته به $steps';
  }

  @override
  String get modeDegraded => 'تضعیف‌شده';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'حالت ⁨$mode⁩ روی ⁨$adapter⁩ فقط به سندباکس متکی است؛ ابزارهای فایل خود عامل رهگیری نمی‌شوند.';
  }

  @override
  String get artifactUnavailable => 'آرتیفکت در دسترس نیست';

  @override
  String artifactRevisionLabel(int count) {
    return '$count بازبینی';
  }

  @override
  String get artifactShowMore => 'نمایش بیشتر';

  @override
  String get artifactShowLess => 'نمایش کمتر';

  @override
  String get artifactCopy => 'کپی';

  @override
  String get artifactCopied => 'آرتیفکت کپی شد';

  @override
  String get artifactsTabLabel => 'آرتیفکت‌ها';

  @override
  String get ideTabMemory => 'حافظه';

  @override
  String get spaceMemoryEmptyTitle => 'این فضا هنوز حافظه‌ای ندارد';

  @override
  String get spaceMemoryEmptyBody =>
      'هر اجرا در این فضا پیش از شروع حافظه‌اش را می‌خواند. تصمیم‌ها، قراردادها و محل چیزها را بنویسید و تیکت‌ها و اسنادی را که مهم‌اند پیوست کنید.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'هر اجرا در این فضا پیش از شروع حافظه‌اش را می‌خواند. هنوز کسی آن را ننوشته است.';

  @override
  String get spaceMemoryWrite => 'نوشتن حافظه';

  @override
  String get spaceMemoryEdit => 'ویرایش';

  @override
  String get spaceMemoryEditorHint =>
      'تصمیم‌ها، قراردادها، محل چیزها، پرسش‌های باز…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'آخرین ویرایش از $name $time';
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
      other: '$countString از $limitString نویسه',
      one: '$countString از 1 نویسه',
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
          '$overString نویسه بیش از حد مجاز است. حافظه را کوتاه نگه دارید و برای مطالب طولانی‌تر یک سند پیوست کنید.',
      one:
          '1 نویسه بیش از حد مجاز است. حافظه را کوتاه نگه دارید و برای مطالب طولانی‌تر یک سند پیوست کنید.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'می‌توانید این حافظه را بخوانید اما نمی‌توانید آن را تغییر دهید.';

  @override
  String get spaceMemoryConflictTitle => 'حافظه در زمان ویرایش شما تغییر کرد';

  @override
  String get spaceMemoryConflictBody =>
      'نسخهٔ ذخیره‌شده را با پیش‌نویس خود مقایسه کنید، سپس نسخهٔ ذخیره‌شده را بارگذاری کنید یا پیش‌نویس خود را روی آن ذخیره کنید.';

  @override
  String get spaceMemoryConflictLatest => 'نسخهٔ ذخیره‌شده';

  @override
  String get spaceMemoryConflictDraft => 'پیش‌نویس شما';

  @override
  String get spaceMemoryConflictReload => 'بارگذاری نسخهٔ ذخیره‌شده';

  @override
  String get spaceMemoryConflictOverwrite => 'ذخیرهٔ پیش‌نویس من روی آن';

  @override
  String get spaceMemoryAttachmentsTitle => 'پیوست‌شده';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString از $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'تیکت‌ها و اسنادی را که هر اجرا در این فضا باید بداند پیوست کنید.';

  @override
  String get spaceMemoryAttach => 'پیوست';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'حافظه حداکثر $limitString پیوست دارد. برای پیوست دیگری، یکی را حذف کنید.',
      one: 'حافظه حداکثر 1 پیوست دارد. برای پیوست دیگری، آن را حذف کنید.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'برای شما قابل خواندن نیست';

  @override
  String get spaceMemoryAttachmentMissing => 'حذف‌شده یا در سطل زباله';

  @override
  String get spaceMemoryKindTicket => 'تیکت';

  @override
  String get spaceMemoryKindDocument => 'سند';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'پیوست به حافظهٔ فضا';

  @override
  String get spaceMemoryPickerSearch => 'جستجوی تیکت‌ها و اسناد';

  @override
  String get spaceMemoryPickerTickets => 'تیکت‌ها';

  @override
  String get spaceMemoryPickerDocuments => 'اسناد';

  @override
  String get spaceMemoryPickerNoMatches => 'موردی پیدا نشد';

  @override
  String get spaceMemoryPickerAttached => 'پیوست‌شده';

  @override
  String get spaceMemoryRefusalConflict =>
      'حافظه از زمانی که آن را باز کردید تغییر کرده است. نسخهٔ ذخیره‌شده را بارگذاری کنید و دوباره امتحان کنید.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'حافظه خیلی طولانی است. آن را کوتاه نگه دارید و برای مطالب طولانی‌تر یک سند پیوست کنید.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'حافظه از قبل به حداکثر تعداد پیوست رسیده است. ابتدا یکی را حذف کنید.';

  @override
  String get artifactsEmptyTitle => 'هنوز آرتیفکتی نیست';

  @override
  String get artifactsEmptyBody =>
      'وقتی عاملی جدول، نمودار یا دیاگرام اینجا منتشر کند، در این فهرست ظاهر می‌شود.';

  @override
  String get artifactRevisionPickerLabel => 'بازبینی';

  @override
  String get artifactRestoreRevision => 'بازیابی این بازبینی';

  @override
  String get artifactOpenInTab => 'باز کردن در زبانه';

  @override
  String get artifactTitleFallback => 'آرتیفکت';

  @override
  String get providerGenerationLabel => 'پیش‌فرض‌های تولید';

  @override
  String get providerGenerationHint =>
      'فیلدی را خالی بگذارید تا پیش‌فرض خود نقطهٔ پایانی استفاده شود. مدل‌ها سقف خروجی و دستور پخت نمونه‌برداری خود را اعلام می‌کنند؛ سرو کردن با مقادیر دیگر ممکن است کیفیت را کم کند.';

  @override
  String get providerMaxTokensLabel => 'حداکثر توکن خروجی';

  @override
  String get addModel => 'افزودن مدل';

  @override
  String get modelListTitle => 'فهرست مدل';

  @override
  String get railProvidersGroup => 'ارائه‌دهندگان';

  @override
  String get railCustomProvidersGroup => 'ارائه‌دهندگان سفارشی';

  @override
  String get editModelSettings => 'ویرایش تنظیمات مدل';

  @override
  String get modelIdLabel => 'شناسهٔ مدل';

  @override
  String get modelIdImmutableHint =>
      'شناسه‌ای که نقطهٔ پایانی سرو می‌کند؛ پس از فهرست شدن ثابت است.';

  @override
  String get contextWindowLabel => 'پنجرهٔ زمینه';

  @override
  String get inputTypesLabel => 'انواع ورودی';

  @override
  String get outputTypesLabel => 'انواع خروجی';

  @override
  String get modalityText => 'متن';

  @override
  String get modalityImage => 'تصویر';

  @override
  String get modalityAudio => 'صدا';

  @override
  String get modalityVideo => 'ویدیو';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'بازنشانی به خودکار';

  @override
  String get modelOverrideEdited => 'ویرایش‌شده';

  @override
  String get manualModelBadge => 'دستی افزوده';

  @override
  String get modelIdRequired => 'شناسهٔ مدل را وارد کنید.';

  @override
  String get modelTokensInvalid => 'عدد صحیح مثبت توکن وارد کنید.';

  @override
  String get removeModelAction => 'حذف مدل';

  @override
  String removeModelConfirmTitle(String model) {
    return '⁨$model⁩ حذف شود؟';
  }

  @override
  String get removeModelConfirmBody =>
      'مدل از فهرست خارج می‌شود و عامل‌های قفل‌شده به آن کار را متوقف می‌کنند. ارائه‌دهنده بی‌تأثیر است.';

  @override
  String get addModelProviderTitle => 'افزودن ارائه‌دهندهٔ مدل';

  @override
  String get addModelProviderDescription =>
      'یک نقطهٔ پایانی API سفارشی و مدل‌هایش را پیکربندی کنید.';

  @override
  String get modelListEmptyHint =>
      'مدلی پیکربندی نشده. مدلی اضافه کنید تا در گفتگو استفاده شود.';

  @override
  String get addProviderModelsHint =>
      'مدل‌ها به‌محض پاسخ نقطهٔ پایانی زنده واکشی می‌شوند. فقط اگر نتواند خودش را فهرست کند دستی اضافه کنید.';

  @override
  String get providerTemperatureLabel => 'دما';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'پیش‌فرض‌های تولید ذخیره شد';

  @override
  String get providerGenerationInvalid =>
      'مقادیر را بررسی کنید: حداکثر توکن خروجی و top-k باید مثبت باشند، دما 0–2، top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'بازنویسی‌شده';

  @override
  String get branchNotPushed => 'پوش نشده';

  @override
  String branchNotOnRemote(String branch) {
    return '«⁨$branch⁩» فقط در این گفتگو وجود دارد';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub هرگز این شاخه را ندیده، پس هنوز نمی‌توان pull request از آن ساخت. انتشار کامیت‌های موجود در worktree را پوش می‌کند — تغییرات کامیت‌نشده دست‌نخورده می‌مانند.';

  @override
  String get publishBranch => 'انتشار شاخه';

  @override
  String branchPublished(String branch) {
    return '«⁨$branch⁩» به origin منتشر شد';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'شاخه منتشر شد. $count تغییر کامیت‌نشده شامل نشد.';
  }

  @override
  String get composePrLoadingBranches => 'در حال بارگذاری شاخه‌ها از GitHub…';

  @override
  String get composePrBranchesFailed =>
      'بارگذاری شاخه‌ها از GitHub ممکن نشد. نام شاخه را تایپ کنید، یا اتصال GitHub را بررسی کنید.';

  @override
  String get composePrSubtitleFromSpace =>
      'از شاخهٔ این گفتگو — اگر GitHub ندیده‌اش، اول منتشرش کنید';

  @override
  String get obsTabInsights => 'بینش‌ها';

  @override
  String get obsTabLive => 'زنده';

  @override
  String get obsTabQuality => 'کیفیت';

  @override
  String get obsTabUsage => 'مصرف';

  @override
  String get obsUsageTotalTokens => 'کل توکن‌ها';

  @override
  String get obsUsagePeakTokens => 'اوج توکن';

  @override
  String get obsUsageLongestSession => 'طولانی‌ترین نشست';

  @override
  String get obsUsageCurrentStreak => 'رشتهٔ فعلی';

  @override
  String get obsUsageLongestStreak => 'بلندترین رشته';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز',
      one: '1 روز',
      zero: '0 روز',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'فعالیت توکن';

  @override
  String get obsUsageActivityModeLabel => 'حالت فعالیت توکن';

  @override
  String get obsUsageModeDaily => 'روزانه';

  @override
  String get obsUsageModeWeekly => 'هفتگی';

  @override
  String get obsUsageModeCumulative => 'تجمعی';

  @override
  String get obsUsageTimeRange => 'بازهٔ زمانی';

  @override
  String get obsUsageTrendTitle => 'روند روزانهٔ توکن';

  @override
  String get obsUsageModelUsage => 'مصرف مدل';

  @override
  String get obsUsageTokensLabel => 'توکن';

  @override
  String get obsUsageNoActivity => 'هنوز مصرف توکنی ثبت نشده';

  @override
  String get obsUsageOtherModels => 'سایر';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens توکن';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'فعالیت توکن از $start تا $end. $activeDays روز فعال. شلوغ‌ترین روز $peak توکن.';
  }

  @override
  String get obsScreenSubtitle =>
      'کنترل زندهٔ عامل، انتساب هزینه، سهمیه و سیگنال کیفیت';

  @override
  String get obsRangeLast24h => '24 ساعت گذشته';

  @override
  String get obsRangeLast7d => '7 روز گذشته';

  @override
  String get obsRangeLast30d => '30 روز گذشته';

  @override
  String get obsRangeAll => 'همهٔ زمان';

  @override
  String get obsAddFilter => 'افزودن فیلتر';

  @override
  String get obsFilterModel => 'مدل';

  @override
  String get obsFilterStatus => 'وضعیت';

  @override
  String get obsFilterRole => 'نقش';

  @override
  String get obsKpiTotalRuns => 'کل اجراها';

  @override
  String get obsKpiTotalCost => 'کل هزینه';

  @override
  String get obsKpiErrorRate => 'نرخ خطا';

  @override
  String get obsKpiCacheRate => 'نرخ کش';

  @override
  String get obsKpiTokensPerSec => 'توکن / ثانیه';

  @override
  String get obsKpiAvgLatency => 'میانگین تأخیر';

  @override
  String get obsKpiTtft => 'زمان تا اولین توکن';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta نسبت به دورهٔ قبل';
  }

  @override
  String get obsChartActivity => 'فعالیت';

  @override
  String get obsChartCost => 'هزینه در زمان';

  @override
  String get obsLegendRuns => 'اجراها';

  @override
  String get obsLegendErrors => 'خطاها';

  @override
  String get obsAgentsTitle => 'عامل‌ها';

  @override
  String get obsShowFewerConversations => 'نمایش کمتر';

  @override
  String get obsConversationsTitle => 'گفتگوها';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نمایش همهٔ $count گفتگو',
      one: 'نمایش 1 گفتگو',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'گفتگو';

  @override
  String get obsFilterConversation => 'گفتگو';

  @override
  String get obsRunsTitle => 'اجراها';

  @override
  String get obsNoRunsInRange => 'اجرایی در این بازه نیست';

  @override
  String get obsColTime => 'زمان';

  @override
  String get obsColAgent => 'عامل';

  @override
  String get obsColStatus => 'وضعیت';

  @override
  String get obsColModel => 'مدل';

  @override
  String get obsColDuration => 'مدت';

  @override
  String get obsColTokens => 'توکن';

  @override
  String get obsColCost => 'هزینه';

  @override
  String get obsColErrors => 'خطاها';

  @override
  String get obsColRuns => 'اجراها';

  @override
  String get obsColAvgLatency => 'میانگین تأخیر';

  @override
  String get obsColLastActive => 'آخرین فعالیت';

  @override
  String get obsStatusPending => 'در انتظار';

  @override
  String get obsStatusRunning => 'در حال اجرا';

  @override
  String get obsStatusCompleted => 'کامل‌شده';

  @override
  String get obsStatusError => 'خطا';

  @override
  String get obsRosterEmpty => 'هنوز عاملی نیست';

  @override
  String get obsRosterEmptyDescription =>
      'عاملی را دیسپچ کنید و اینجا زنده ظاهر می‌شود — وضعیت، ابزار فعلی، توکن، هزینه.';

  @override
  String get obsKillAgent => 'کشتن عامل';

  @override
  String get obsRosterTokensLabel => 'توکن';

  @override
  String get obsCostByRoleTitle => 'هزینه بر اساس نقش';

  @override
  String get obsCostByRoleSubtitle =>
      'این فضای کاری کجا خرج می‌کند، بر اساس نقش عامل';

  @override
  String get obsRoleMain => 'اصلی';

  @override
  String get obsRoleSubagents => 'زیرعامل‌ها';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'اصلی: $main · زیرعامل‌ها: $sub';
  }

  @override
  String get obsTotal => 'مجموع';

  @override
  String get obsTokenModelTitle => 'مدل توکن (5 محور)';

  @override
  String get obsTokenModelSubtitle =>
      'هر توکنی که این فضای کاری خرج کرده، بر اساس محور';

  @override
  String get obsAxisInput => 'ورودی';

  @override
  String get obsAxisOutput => 'خروجی';

  @override
  String get obsAxisReasoning => 'استدلال';

  @override
  String get obsAxisCacheRead => 'خواندن کش';

  @override
  String get obsAxisCacheWrite => 'نوشتن کش';

  @override
  String get obsTotalTokens => 'کل توکن‌ها';

  @override
  String get obsCacheDiscountNote =>
      'توکن‌های خواندن کش با تخفیف صورتحساب می‌شوند، پس خیلی کمتر از همان حجم ورودی تازه هزینه دارند.';

  @override
  String get obsByModelTitle => 'بر اساس مدل';

  @override
  String get obsByModelSubtitle => 'مصرف توکن و هزینه به ازای مدل';

  @override
  String get obsNoModelUsage => 'هنوز مصرف مدلی ثبت نشده.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اجرا',
      one: '1 اجرا',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'به ازای اجرا';

  @override
  String get obsPerRunSubtitle => 'هزینهٔ معمول توکن یک اجرا';

  @override
  String get obsMedianRunTokens => 'میانهٔ توکن اجرا';

  @override
  String get obsMedianRunTokensSub => 'نقطهٔ میانی همهٔ اجراها';

  @override
  String get obsRunsInWorkspace => 'در این فضای کاری';

  @override
  String get obsCostShare => 'سهم هزینه';

  @override
  String get obsQuotaConfiguredLimits => 'سقف‌های پیکربندی‌شده';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'مصرف در برابر سقف‌هایی که گذاشته‌اید، بدترین وضعیت اول.';

  @override
  String get obsQuotaAddLimit => 'افزودن سقف';

  @override
  String get obsQuotaNoLimits =>
      'هنوز سقف سهمیه‌ای نیست — یکی اضافه کنید تا مصرف در برابر سقف ردیابی شود.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'حذف سقف ⁨$title⁩';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'بازنشانی در $duration · ⁨$status⁩';
  }

  @override
  String get obsQuotaUsageWindows => 'پنجره‌های مصرف';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'مصرف مشاهده‌شده در همهٔ ارائه‌دهندگان، بدون سقف.';

  @override
  String get obsQuotaNoUsage => 'هنوز مصرفی ثبت نشده.';

  @override
  String get obsQuotaTokensUsed => 'توکن مصرف‌شده';

  @override
  String get obsQuotaRequests => 'درخواست‌ها';

  @override
  String get obsQuotaUnitTokens => 'توکن';

  @override
  String get obsQuotaUnitRequests => 'درخواست';

  @override
  String get obsQuotaUnitCost => 'هزینه';

  @override
  String get obsQuotaAddLimitTitle => 'افزودن سقف سهمیه';

  @override
  String get obsQuotaProviderLabel => 'ارائه‌دهنده';

  @override
  String get obsQuotaWindowLabel => 'پنجره';

  @override
  String get obsQuotaUnitLabel => 'واحد';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'سقف ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'به سنت آمریکا (⁨500 = \$5.00⁩).';

  @override
  String get obsQuotaStatusOk => 'خوب';

  @override
  String get obsQuotaStatusWarning => 'هشدار';

  @override
  String get obsQuotaStatusExhausted => 'تمام‌شده';

  @override
  String get obsQuotaStatusUnknown => 'ناشناخته';

  @override
  String get obsGoalNoActiveTitle => 'هدف فعالی نیست';

  @override
  String get obsGoalNoActiveBody =>
      'هدف بگذارید تا عامل‌ها هدف و بودجهٔ توکن اختیاری داشته باشند. با اتمام اجراها بودجه پر می‌شود و نزدیک اتمام به جمع‌بندی سوق داده می‌شوند.';

  @override
  String get obsGoalSetGoal => 'تعیین هدف';

  @override
  String get obsGoalTokenBudget => 'بودجهٔ توکن';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens باقی';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (بودجه‌ای تعیین نشده)';
  }

  @override
  String get obsGoalTokensUsed => 'توکن مصرف‌شده';

  @override
  String get obsGoalElapsed => 'گذشته';

  @override
  String get obsGoalWrapUp => 'جمع‌بندی';

  @override
  String get obsGoalClear => 'پاک کردن هدف';

  @override
  String get obsGoalFallbackTitle => 'هدف';

  @override
  String get obsGoalSubtitle => 'بودجهٔ حالت هدف';

  @override
  String get obsGoalStatusActive => 'فعال';

  @override
  String get obsGoalStatusPaused => 'مکث';

  @override
  String get obsGoalStatusBudgetLimited => 'محدود به بودجه';

  @override
  String get obsGoalStatusComplete => 'کامل';

  @override
  String get obsGoalStatusDropped => 'رهاشده';

  @override
  String get obsGoalObjectiveLabel => 'هدف';

  @override
  String get obsGoalBudgetLabel => 'بودجهٔ توکن (اختیاری)';

  @override
  String get obsGoalSetAction => 'تعیین هدف';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'موفقیت ٪';

  @override
  String get obsBenchmarkPassed => 'موفق';

  @override
  String get obsBenchmarkFailed => 'ناموفق';

  @override
  String get obsBenchmarkErrors => 'خطاها';

  @override
  String get obsBenchmarkSpend => 'خرج';

  @override
  String get obsBenchmarkCostPerTask => 'هزینه / کار';

  @override
  String get obsBenchmarkTrials => 'آزمایش‌ها';

  @override
  String get obsBenchmarkNoTrials => 'هنوز اجرایی برای امتیازدهی نیست.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و $count مورد دیگر',
      one: 'و 1 مورد دیگر',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'قبول';

  @override
  String get obsBenchmarkTrialFail => 'رد';

  @override
  String get obsBenchmarkTrialError => 'خطا';

  @override
  String get obsBenchmarkTrialRunning => 'در حال اجرا';

  @override
  String get obsBenchmarkReward => 'پاداش';

  @override
  String get obsBenchmarkReport => 'گزارش';

  @override
  String get obsBenchmarkCopyMarkdown => 'کپی markdown';

  @override
  String get obsBenchmarkCopied => 'گزارش در کلیپ‌بورد کپی شد';

  @override
  String get obsBehaviorCaption =>
      'این‌ها سیگنال‌های ناامیدی از پیام‌های خود شماست — خوانشی از سلامت گفتگو، نه نمره برای عامل‌ها. محلی محاسبه می‌شود؛ چیزی از این دستگاه خارج نمی‌شود.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'پیام‌های تحلیل‌شده';

  @override
  String get obsBehaviorTotalSignals => 'کل سیگنال‌ها';

  @override
  String get obsBehaviorYelling => 'فریاد';

  @override
  String get obsBehaviorProfanity => 'ناسزا';

  @override
  String get obsBehaviorAnguish => 'رنج';

  @override
  String get obsBehaviorNegation => 'نفی';

  @override
  String get obsBehaviorRepetition => 'تکرار';

  @override
  String get obsBehaviorBlame => 'سرزنش';

  @override
  String get obsBehaviorConversationsTitle => 'ناامیدکننده‌ترین گفتگوها';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'رتبه‌بندی بر اساس چگالی سیگنال در پیام‌های شما.';

  @override
  String get obsBehaviorNoSignals => 'سیگنال ناامیدی نیست — آرام پیش می‌رود.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count پیام تحلیل شد';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count سیگنال';
  }

  @override
  String get obsAgentStatusIdle => 'بیکار';

  @override
  String get obsAgentKindSub => 'زیر';

  @override
  String get noChecksOnCommit => 'هیچ بررسی‌ای روی این کامیت اجرا نشده.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'در حال اجرا — $count کار',
      one: 'در حال اجرا — 1 کار',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'همهٔ بررسی‌ها موفق — $count کار',
      one: 'همهٔ بررسی‌ها موفق — 1 کار',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'کامل شد — $count کار',
      one: 'کامل شد — 1 کار',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total کار',
      one: '1 کار',
    );
    return '$failed از $_temp0 ناموفق';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کار',
      one: '1 کار',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'ماتریس: ⁨$jobId⁩';
  }

  @override
  String get jobLogsPending => 'وقتی کار تمام شود گزارش‌ها اینجا ظاهر می‌شوند.';

  @override
  String get jobLogsUnavailable => 'گزارش این کار در دسترس نیست.';

  @override
  String get noLogsForStep => 'گزارشی برای این گام ثبت نشده.';

  @override
  String get jobLogsTruncated =>
      'گزارش کوتاه شده — تازه‌ترین خروجی نمایش داده می‌شود.';

  @override
  String get fullLog => 'گزارش کامل';

  @override
  String get copyLogs => 'کپی گزارش‌ها';

  @override
  String get resizeGraph => 'برای تغییر اندازهٔ گراف بکشید';

  @override
  String workflowRunStartedAgo(String time) {
    return 'شروع $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'کامل شد $time';
  }

  @override
  String get chatBridgesTitle => 'پل‌های گفتگو';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'ربات را در ⁨$provider⁩ منشن کنید تا عاملی را به کاری بگذارید، یا با ⁨$command⁩ پیش‌نویس تیکت بسازید.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'اتصال ⁨$provider⁩';
  }

  @override
  String get chatDisconnectProvider => 'قطع اتصال';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '⁨$botName⁩ در ⁨$teamName⁩';
  }

  @override
  String get chatStateLive => 'زنده';

  @override
  String get chatStateConnecting => 'در حال اتصال…';

  @override
  String get chatStateError => 'خطای اتصال';

  @override
  String get chatNotConnected => 'متصل نیست';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'استریم زنده برای این برنامهٔ ⁨$provider⁩ خاموش است — پاسخ‌ها به‌صورت یک پیام می‌آیند.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'فقط ادمین می‌تواند ⁨$provider⁩ را برای این فضای کاری وصل کند.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'یک برنامهٔ ⁨$provider⁩ بسازید، سپس اعتبارنامه‌اش را اینجا جای‌گذاری کنید. Control Center به ⁨$provider⁩ وصل می‌شود، پس این سرور به نشانی عمومی نیاز ندارد.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'باز کردن کنسول ⁨$provider⁩';
  }

  @override
  String get chatOpenSetupGuide => 'راهنمای راه‌اندازی';

  @override
  String get chatFieldBotToken => 'توکن ربات';

  @override
  String get chatFieldAppToken => 'توکن سطح برنامه';

  @override
  String get chatFieldConfigRefreshToken => 'توکن پیکربندی برنامه';

  @override
  String chatFieldOptional(String label) {
    return '$label (اختیاری)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'پیوند حساب ⁨$provider⁩ من';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'حساب ⁨$provider⁩ خود را پیوند دهید تا پیام‌هایی که آنجا می‌فرستید به شما نسبت داده شود.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'پیوند به ⁨$externalUserId⁩';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'پیوند حساب ⁨$provider⁩ شما';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'این کد را در یک پیام مستقیم برای ربات ⁨$provider⁩ بفرستید. یک‌بار کار می‌کند و در 15 دقیقه منقضی می‌شود.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'حساب ⁨$provider⁩ شما اکنون پیوند شده — پیام‌هایی که آنجا می‌فرستید به شما نسبت داده می‌شود.';
  }

  @override
  String get chatLinkedAccounts => 'حساب‌های پیوندشده';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'هنوز کسی حساب ⁨$provider⁩ خود را پیوند نداده.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حساب پیوندشده',
      one: '1 حساب پیوندشده',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '⁨$externalUserId⁩ · تطبیق با ایمیل';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '⁨$externalUserId⁩ · پیوند با کد';
  }

  @override
  String get chatUnlink => 'قطع پیوند';

  @override
  String get chatCustomizeBot => 'سفارشی‌سازی ربات';

  @override
  String get chatCustomizeBotDescription =>
      'ربات را تغییر نام دهید، حرفش دربارهٔ خودش را عوض کنید، یا فرمان اسلش را تغییر نام دهید.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center برای ویرایش ربات به توکن پیکربندی برنامه نیاز دارد. دوباره وصل شوید و یکی را شامل کنید.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'ایجاد برنامهٔ ⁨$provider⁩';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center می‌تواند برنامهٔ ⁨$provider⁩ را با مجوزها و رویدادهای درست برایتان بسازد. کار را در ⁨$provider⁩ تمام می‌کنید، سپس اعتبارنامه‌ها را اینجا جای‌گذاری می‌کنید.';
  }

  @override
  String get chatCreateApp => 'ایجاد برنامه';

  @override
  String get chatCreateAppCta => 'برنامه را برایم بساز';

  @override
  String get chatAppNameLabel => 'نام برنامه';

  @override
  String get chatBotDisplayNameLabel =>
      'نام ربات (آنچه اعضا بعد از @ تایپ می‌کنند)';

  @override
  String get chatDescriptionLabel => 'شرح کوتاه';

  @override
  String get chatAgentDescriptionLabel =>
      'آنچه ربات می‌گوید می‌تواند انجام دهد';

  @override
  String get chatCommandLabel => 'فرمان اسلش';

  @override
  String get chatDirectMessages => 'پیام‌های مستقیم';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'به اعضا اجازه می‌دهد در DM با ربات گفتگو کنند. ممکن است به طرح پولی ⁨$provider⁩ نیاز باشد.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '⁨$provider⁩ برنامهٔ ⁨$appId⁩ را ساخت.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'چند گام مانده که فقط ⁨$provider⁩ می‌تواند انجام دهد:';
  }

  @override
  String get chatStepAppToken => 'تولید توکن سطح برنامه';

  @override
  String get chatStepInstall => 'نصب برنامه';

  @override
  String get chatOpenAppSettings => 'باز کردن تنظیمات برنامه';

  @override
  String get chatContinueToCredentials => 'جای‌گذاری اعتبارنامه‌ها';

  @override
  String chatBotUpdated(String provider) {
    return 'ربات در ⁨$provider⁩ به‌روز شد.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '⁨$provider⁩ مجوزهای برنامه را عوض کرد. برای اعمال، برنامه را دوباره نصب کنید.';
  }

  @override
  String get chatReinstallApp => 'نصب مجدد برنامه';

  @override
  String chatIconNotEditable(String provider) {
    return 'آیکون ربات فقط در تنظیمات خود برنامهٔ ⁨$provider⁩ عوض می‌شود.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'می‌توانید خودتان هم در ⁨$provider⁩ بسازید — توکن لازم نیست. تنظیمات بالا با پیوند می‌روند.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'ایجاد در ⁨$provider⁩';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '⁨$provider⁩ در مرورگر با این پیکربندی ازپیش‌پر باز شد. برنامه را آنجا بسازید، سپس این گام‌ها را تمام کنید و با توکن‌ها برگردید.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '⁨$provider⁩ گزارش نمی‌کند کدام برنامه را ساخته، پس سفارشی‌سازی ربات از اینجا بعداً به توکن پیکربندی برنامه نیاز دارد.';
  }

  @override
  String get chatStepCreateApp => 'ایجاد برنامه از پیکربندی ازپیش‌پر';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'یک فضای کاری در ⁨$provider⁩ انتخاب کنید و تأیید کنید.';
  }

  @override
  String get chatStepAppTokenHint =>
      '⁨Basic information⁩ ← توکن‌های سطح برنامه، با محدودهٔ ⁨connections:write⁩.';

  @override
  String get chatStepInstallHint =>
      '⁨Install app⁩ ← توکن OAuth کاربر ربات را کپی کنید.';

  @override
  String get aboutAppVersion => 'نسخهٔ برنامه';

  @override
  String get aboutServerVersion => 'سرور متصل';

  @override
  String get aboutRpcCatalog => 'کاتالوگ RPC';

  @override
  String get aboutServerUnknown => 'گزارش نشده';

  @override
  String get serverStaleTitle => 'سرور همراه قدیمی‌تر از این برنامه است';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return '⁨cc_server⁩ در حال اجرا ⁨$serverVersion⁩ است در حالی که این برنامه ⁨$appVersion⁩ است. برنامه را دوباره راه‌اندازی کنید تا آخرین بیلد همراه را بردارد.';
  }

  @override
  String get serverStaleRemoteTitle => 'سرور متصل قدیمی‌تر از این برنامه است';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return '⁨cc_server⁩ متصل ⁨$serverVersion⁩ است در حالی که این برنامه ⁨$appVersion⁩ است. سرور را به‌روزرسانی کنید و فرآیند ⁨cc_server⁩ آن را دوباره راه‌اندازی کنید.';
  }

  @override
  String get updateCheckButton => 'بررسی به‌روزرسانی';

  @override
  String get updateChecking => 'در حال بررسی به‌روزرسانی…';

  @override
  String get updateUpToDate => 'به‌روز هستید';

  @override
  String get updateDeferredBusy =>
      'به‌روزرسانی آماده است اما جلسه‌ای در حال ضبط است — پس از پایان پرسیده می‌شود.';

  @override
  String get updateOpenedReleasesPage => 'صفحهٔ انتشار در مرورگر باز شد.';

  @override
  String get updateCheckFailed => 'بررسی به‌روزرسانی ناموفق';

  @override
  String updateAvailableVersion(String version) {
    return 'نسخهٔ $version در دسترس است.';
  }

  @override
  String get updateBannerTitle => 'Control Center جدید در دسترس است';

  @override
  String get updateBannerRefresh => 'تازه‌سازی';

  @override
  String get updateBlockedRecording =>
      'تازه‌سازی هنگام ضبط جلسه متوقف است — پس از پایان بارگذاری مجدد می‌شود.';

  @override
  String get settingsScopeYou => 'شما';

  @override
  String get settingsScopeWorkspace => 'فضای کاری';

  @override
  String get settingsScopeServer => 'سرور';

  @override
  String get settingsProfile => 'نمایه و هویت';

  @override
  String get settingsYourDevices => 'دستگاه‌های شما';

  @override
  String get settingsWorkspaceGeneral => 'عمومی';

  @override
  String get settingsServerConnection => 'اتصال و وضعیت';

  @override
  String get settingsModelProviders => 'ارائه‌دهندگان مدل';

  @override
  String get settingsVoiceModels => 'مدل‌های صدا و جلسه';

  @override
  String get settingsDiagnostics => 'تشخیص و حریم خصوصی';

  @override
  String get settingsAbout => 'درباره';

  @override
  String get settingsProfileDescription =>
      'نام، ایمیل و هویت git شما در این فضای کاری. تعویض فضای کاری این لایه را عوض می‌کند؛ نام کاربری، ورود و دستگاه‌هایتان در حساب‌تان در شما ← نمایه می‌مانند.';

  @override
  String get settingsServerConnectionDescription =>
      'این کلاینت با کدام سرور حرف می‌زند، و این سرور چطور به اشتراک گذاشته می‌شود (mDNS، تونل، رله).';

  @override
  String get settingsAboutDescription => 'هویت بیلد و به‌روزرسانی‌ها.';

  @override
  String get settingsDiagnosticsDescription =>
      'ایزوله‌سازی، ایندکس، همگام‌سازی، ثبت و گزارش کرش این نصب.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'سیاست‌ها و قراردادهایی که همهٔ اعضای این فضای کاری به اشتراک می‌گذارند.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'الگوهای یادداشت و صداهای ذخیره‌شده برای جلسات این فضای کاری.';

  @override
  String get settingsWorkspacePolicyLabel => 'سیاست فضای کاری';

  @override
  String get settingsWorkspacePolicyDescription =>
      'برای هر عضو و هر عامل این فضای کاری اعمال می‌شود.';

  @override
  String get settingsSecretGlobsLabel => 'استثناهای مسیر محرمانه';

  @override
  String get settingsSecretGlobsHelp =>
      'یک glob در هر خط. این مسیرها روی سطوح حاوی کد از بینندگان و مهمان‌ها پنهان می‌شوند، علاوه بر پیش‌فرض‌های داخلی.';

  @override
  String get settingsReviewConcurrencyLabel => 'گسترش بازبینی';

  @override
  String get settingsReviewConcurrencyHelp =>
      'وقتی تعداد صریحی داده نشده چند بازبین به‌موازات دیسپچ می‌شوند.';

  @override
  String get settingsReviewLevelLabel => 'سطح بازبینی';

  @override
  String get settingsReviewLevelHelp =>
      'بازبینی هوش مصنوعی چقدر عمیق می‌رود، و چقدر از یافته‌ها همان ابتدا گزارش می‌شود. چیزی دور ریخته نمی‌شود — سطح سبک‌تر یافته‌های جزئی را گروه‌بندی می‌کند نه حذف.';

  @override
  String get reviewLevelLight => 'سبک';

  @override
  String get reviewLevelBalanced => 'متعادل';

  @override
  String get reviewLevelThorough => 'جامع';

  @override
  String get reviewLevelLightHint =>
      'یک بازبین. فقط آنچه واقعاً مهم است همان ابتدا گزارش می‌شود.';

  @override
  String get reviewLevelBalancedHint =>
      'سه بازبین برای تضمین کیفیت، معماری و پیاده‌سازی.';

  @override
  String get reviewLevelThoroughHint =>
      'متخصصان امنیت و عملکرد را اضافه می‌کند و همهٔ یافته‌ها را گزارش می‌دهد.';

  @override
  String get askAiReviewAtLevel => 'بازبینی در سطح دیگر';

  @override
  String get reviewFindingResolve => 'رفع شد';

  @override
  String get reviewFindingResolveHint =>
      'این یافته را رفع‌شده علامت بزنید. دیگر در بازبینی شمرده نمی‌شود.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'بازبین $number';
  }

  @override
  String get reviewFindingDismiss => 'رد کردن';

  @override
  String get reviewFindingDismissHint =>
      'مشکل واقعی نیست. بازبین‌ها این الگو را در PRهای بعدی علامت نمی‌زنند.';

  @override
  String get reviewFindingReopen => 'بازگشایی';

  @override
  String get reviewFindingStatusUndoLabel => 'وضعیت یافته';

  @override
  String get reviewFindingDismissTitle => 'رد این یافته';

  @override
  String get reviewFindingDismissReasonHint =>
      'چرا صدق نمی‌کند؟ بازبین‌ها می‌خوانندش.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'به‌روزرسانی یافته ممکن نشد: ⁨$error⁩';
  }

  @override
  String get reviewStaleTitle => 'این بازبینی قدیمی است';

  @override
  String get reviewStaleBody =>
      'pull request از زمان این بازبینی جلو رفته. یافته‌ها ممکن است به کدی اشاره کنند که دیگر نیست.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'بازبینی در ⁨$sha⁩';
  }

  @override
  String get reviewStaleRerun => 'بازبینی دوباره';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'بازبینی قدیمی روی ⁨#$prNumber⁩';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '⁨$title⁩ از آخرین بازبینی کامیت جدید دارد.';
  }

  @override
  String get reviewCategorySecurity => 'امنیت';

  @override
  String get reviewCategoryStability => 'پایداری';

  @override
  String get reviewCategoryDataIntegrity => 'یکپارچگی داده';

  @override
  String get reviewCategoryCorrectness => 'درستی';

  @override
  String get reviewCategoryPerformance => 'عملکرد';

  @override
  String get reviewCategoryMaintainability => 'نگهداری‌پذیری';

  @override
  String get reviewEffortQuickWin => 'برد سریع';

  @override
  String get reviewEffortModerate => 'متوسط';

  @override
  String get reviewEffortHeavyLift => 'کار سنگین';

  @override
  String get reviewProposedFix => 'رفع پیشنهادی';

  @override
  String get reviewAiAgentPrompt => 'پرامپت برای عامل‌های هوش مصنوعی';

  @override
  String get reviewCopyAiPrompt => 'کپی پرامپت';

  @override
  String get settingsWorkspaceAdminOnly =>
      'فقط ادمین‌های فضای کاری می‌توانند این‌ها را عوض کنند.';

  @override
  String get settingsModelsTitle => 'مدل‌ها';

  @override
  String get settingsModelsDescription =>
      'مدل و تلاشی که یک اجرا وقتی چیزی را تعیین نکرده می‌گیرد، و مدلی که کارهای کوتاه از آن استفاده می‌کنند.';

  @override
  String get settingsModelsDefaultTitle => 'مدل پیش‌فرض';

  @override
  String get settingsModelsDefaultDescription =>
      'گفتگوها، گره‌های پایپ‌لاین و زمان‌بندی‌هایی که مدلی نام نمی‌برند با این مدل اجرا می‌شوند. یک گفتگو می‌تواند هر زمان آن را تغییر دهد.';

  @override
  String get settingsModelsDefaultUnset => 'تنظیم نشده';

  @override
  String get settingsModelsDefaultMissing =>
      'بدون مدل پیش‌فرض، اجرایی که مدلی نام نمی‌برد رد می‌شود تا وقتی کسی یکی را انتخاب کند.';

  @override
  String get settingsModelsSmallTaskTitle => 'مدل کارهای کوتاه';

  @override
  String get settingsModelsSmallTaskDescription =>
      'عنوان‌ها، خلاصه‌ها و دیگر کارهای کوتاه از این مدل استفاده می‌کنند. «خودکار» یک مدل سریع از ارائه‌دهندهٔ مدل پیش‌فرض انتخاب می‌کند.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'خودکار';

  @override
  String get workspaceBudgetTitle => 'بودجهٔ ماهانه';

  @override
  String get workspaceBudgetDescription =>
      'بیشترین هزینه‌ای که اجراهای این فضای کاری می‌توانند در یک ماه تقویمی داشته باشند، بر اساس UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent از $limit این ماه ($percent%) خرج شده';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent این ماه خرج شده. سقفی تعیین نشده است.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'سقف ماهانه';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'مبلغی بالاتر از صفر، تا $max، وارد کنید.';
  }

  @override
  String get workspaceBudgetSave => 'ذخیرهٔ سقف';

  @override
  String get workspaceBudgetRemove => 'حذف سقف';

  @override
  String get workspaceBudgetHardStopTitle =>
      'نگه داشتن اجراهای بدون سرپرست در سقف';

  @override
  String get workspaceBudgetHardStopDescription =>
      'وقتی هزینهٔ این ماه به حد برسد، اجراهایی که بدون تایپ کردن کسی شروع می‌شوند (زمان‌بندی‌ها، هدف‌ها، پاسخ‌های درخواست ادغام، گزارش‌های گفتگوهای فرعی) تا ۷ روز یا تا ماه بعد یا تا رسیدن به حد بالاتر منتظر می‌مانند و عامل‌ها نمی‌توانند گفتگوی فرعی شروع کنند. اجراهایی که در جریان‌اند تمام می‌شوند و پیامی که شخص می‌فرستد همچنان یک اجرا را شروع می‌کند. وقتی خاموش باشد، رسیدن به حد فقط یک هشدار ثبت می‌کند.';

  @override
  String get workspaceBudgetBlockedTitle => 'سقف ماهانه پر شده است';

  @override
  String get workspaceBudgetBlockedBody =>
      'اجراهای بدون حضور فرد منتظرند و عامل‌ها نمی‌توانند گفتگوی فرعی شروع کنند. برای آزاد شدن آن‌ها حد را بالا ببرید یا حذف کنید، یا تا ماه بعد صبر کنید.';

  @override
  String get chatMyAccountsTitle => 'حساب‌های گفتگوی پیوندشده';

  @override
  String get settingsServerSso => 'ورود یکپارچه';

  @override
  String get settingsServerSsoDescription =>
      'ورود SAML و OpenID Connect با تأمین کاربر';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'کاربران می‌توانند با این ارائه‌دهنده وارد شوند';

  @override
  String get ssoEnabledDescriptionOn => 'ورود برای این ارائه‌دهنده زنده است';

  @override
  String get ssoIdpMetadataLabel => 'XML فرادادهٔ IdP';

  @override
  String get ssoIdpMetadataHint =>
      'XML مربوط به EntityDescriptor متعلق به IdP را جای‌گذاری کنید';

  @override
  String get ssoEmailAttributeLabel => 'ویژگی ایمیل';

  @override
  String get ssoDisplayNameAttributeLabel => 'ویژگی نام نمایشی';

  @override
  String get ssoGroupsAttributeLabel => 'ویژگی گروه‌ها';

  @override
  String get ssoIssuerLabel => 'URL صادرکننده';

  @override
  String get ssoClientIdLabel => 'شناسهٔ کلاینت';

  @override
  String get ssoGroupsClaimLabel => 'ادعای گروه‌ها';

  @override
  String get ssoAutoMemberLabel =>
      'افزودن کاربران به همهٔ فضاهای کاری در اولین ورود';

  @override
  String get ssoAutoMemberDescription =>
      'خاموش کنید تا برای هر فضای کاری دعوت لازم باشد';

  @override
  String get ssoAllowJitLabel => 'تأمین کاربران ناشناخته در اولین ورود';

  @override
  String get ssoAllowJitDescription =>
      'خاموش کنید تا کاربران بدون حساب موجود رد شوند';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'پذیرش ورود ناخواسته (آغازشده از IdP)';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'فقط برای پورتال‌های IdP که برنامه‌ها را مستقیم راه‌اندازی می‌کنند';

  @override
  String get ssoWantResponseSignedLabel => 'الزام پاکت پاسخ امضاشده';

  @override
  String get ssoWantResponseSignedDescription =>
      'امضای assertion همیشه لازم است';

  @override
  String get ssoTestConnectionButton => 'آزمایش اتصال';

  @override
  String get ssoTestConnectionOk => 'اتصال کار می‌کند:';

  @override
  String get ssoCopySpMetadata => 'کپی فرادادهٔ SP';

  @override
  String get ssoCopySpMetadataDone => 'فرادادهٔ SP در کلیپ‌بورد کپی شد';

  @override
  String get ssoSavedToast => 'تنظیمات ورود یکپارچه ذخیره شد';

  @override
  String get ssoUnavailable =>
      'این سرور تنظیمات ورود یکپارچه را در معرض نمی‌گذارد. باینری سرور را به‌روز کنید و دوباره تلاش کنید.';

  @override
  String get ssoScimCardTitle => 'تأمین کاربر (SCIM)';

  @override
  String get ssoScimDescription =>
      'اتصال‌دهندهٔ SCIM ارائه‌دهندهٔ هویت را با توکن bearer به نقطهٔ پایانی زیر اشاره دهید. لغو تأمین نشست‌ها و دسترسی فضای کاری را ظرف ثانیه‌ها لغو می‌کند. سرور باید برای IdP قابل دسترس باشد (تونل یا URL عمومی).';

  @override
  String get ssoScimEndpoint => 'نقطهٔ پایانی SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'ابتدا URL عمومی سرور را بگذارید یا تونل را فعال کنید';

  @override
  String get ssoScimRegenerate => 'تولید مجدد توکن';

  @override
  String get ssoScimRegenerateConfirm =>
      'توکن bearer جدید SCIM ساخته شود؟ توکن قبلی فوراً از کار می‌افتد.';

  @override
  String get ssoScimTokenTitle => 'توکن Bearer';

  @override
  String get ssoScimTokenPresent => 'توکنی پیکربندی شده';

  @override
  String get ssoScimTokenAbsent =>
      'هنوز توکنی نیست — برای فعال‌سازی SCIM یکی بسازید';

  @override
  String get ssoScimTokenOnce => 'توکن SCIM (یک‌بار نمایش)';

  @override
  String ssoSignInWith(String provider) {
    return 'ورود با ⁨$provider⁩';
  }

  @override
  String get ssoOpensBrowser => 'مرورگر را برای اتمام ورود باز می‌کند';

  @override
  String get ssoWaitingForBrowser => 'منتظر اتمام ورود در مرورگر…';

  @override
  String get ssoBrowserOpenFailed =>
      'باز کردن مرورگر برای ورود یکپارچه ممکن نشد';

  @override
  String get ssoUseManualPairing =>
      'به‌جای آن با دعوت یا کلید جفت‌سازی وارد شوید';

  @override
  String get ssoHideManualPairing => 'پنهان کردن جفت‌سازی دستی';

  @override
  String get ssoClientIdHint => 'کلاینت عمومی (PKCE) — راز لازم نیست';

  @override
  String get ssoClientSecretLabel => 'راز کلاینت (اختیاری)';

  @override
  String get ssoClientSecretHintUnset =>
      'فقط برای کلاینت‌های محرمانهٔ IdP لازم است';

  @override
  String get ssoClientSecretHintSet =>
      'رازی ذخیره شده — برای نگه‌داشتن خالی بگذارید';

  @override
  String get ssoPairingToggle =>
      'اجازهٔ جفت‌سازی دستی (کد دعوت و کلید جفت‌سازی)';

  @override
  String get ssoPairingToggleDescription =>
      'خاموش کنید تا پیوستن فقط از ورود یکپارچه باشد — دستگاه‌های جدید از ورود SSO می‌آیند؛ دستگاه‌های موجود کار می‌کنند';

  @override
  String get ssoPairConfirmTitle => 'به سرور وصل شود؟';

  @override
  String ssoPairConfirmBody(String server) {
    return 'اعتبارنامهٔ ورود برای ⁨$server⁩ رسید، اما ورودی از این برنامه شروع نشده. به این سرور وصل شوید؟';
  }

  @override
  String get ssoPairConfirmConnect => 'اتصال';

  @override
  String get ssoPairConfirmCancel => 'نادیده گرفتن';

  @override
  String get forgeConnections => 'میزبانی کد';

  @override
  String get connect => 'اتصال';

  @override
  String get disconnect => 'قطع اتصال';

  @override
  String get notConnected => 'متصل نیست';

  @override
  String get checkingConnection => 'در حال بررسی اتصال…';

  @override
  String forgeTokenTitle(String forge) {
    return 'توکن ⁨$forge⁩';
  }

  @override
  String get settingsAudio => 'صدا';

  @override
  String get settingsAudioDescription =>
      'میکروفون، دیکته، تشخیص جلسه و خروجی منظر صوتی.';

  @override
  String get audioDevicesSection => 'دستگاه‌های صوتی';

  @override
  String get inputProfileSection => 'نمایه ورودی';

  @override
  String get inputProfileVoiceIsolation => 'جداسازی صدا';

  @override
  String get inputProfileVoiceIsolationHint =>
      'صدای شما در اولویت. موسیقی، ویدیو و سایر صداهای اطرافتان پیش از تبدیل دیکته و جلسات به متن، کم می‌شوند.';

  @override
  String get inputProfileStudio => 'استودیو';

  @override
  String get inputProfileStudioHint =>
      'میکروفون همان‌طور که هست، بدون هیچ پردازشی. برای اتاق ساکت، یا میکروفونی که خودش صدایش را پاک می‌کند.';

  @override
  String get inputProfileCustom => 'سفارشی';

  @override
  String get inputProfileCustomHint => 'پردازش را خودتان انتخاب کنید.';

  @override
  String get inputProfileEchoCancellation => 'حذف پژواک';

  @override
  String get inputProfileEchoCancellationHint =>
      'صدایی را که این رایانه پخش می‌کند از میکروفون حذف می‌کند تا ویدیو یا تماس به‌عنوان صحبت شما ثبت نشود.';

  @override
  String get inputProfileNoiseSuppression => 'کاهش نویز';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'پیش از تبدیل به متن، صداهایی را که صدای شما نیستند کم می‌کند.';

  @override
  String get voiceInputBehaviorSection => 'دیکته و جلسات';

  @override
  String get audioOutputDeviceTitle => 'دستگاه خروجی';

  @override
  String get audioOutputDefaultHint =>
      'همهٔ صدای برنامه از خروجی پیش‌فرض سیستم پخش می‌شود.';

  @override
  String get audioOutputGone =>
      'دستگاه خروجی انتخاب‌شده دیگر وصل نیست — تا انتخاب دیگری پیش‌فرض سیستم استفاده می‌شود.';

  @override
  String get reviewHubIntroBody =>
      'عامل‌ها دیف را تحلیل می‌کنند، نواحی تغییر را نقشه می‌کنند و به حکم اجماع می‌رسند.';

  @override
  String get reviewHubAlreadyRunning =>
      'بازبینی برای این pull request از قبل در حال اجراست';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'از آخرین بازبینی: $resolved رفع‌شده · $added جدید · $open هنوز باز';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'قبلاً در ⁨$sha⁩ بازبینی شد';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'ارسال $count یافته به عامل';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'ارسال $count انتخاب‌شده به عامل';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'نظر روی $count انتخاب‌شده';
  }

  @override
  String get webConnectStayConnected => 'روی این دستگاه متصل بمانید';

  @override
  String get webConnectStayConnectedDetail =>
      'روی این دستگاه متصل بمانید (کلیدتان در این مرورگر ذخیره می‌شود)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'ایجاد فضای کاری ناموفق: ⁨$error⁩';
  }

  @override
  String committedRelative(String relative) {
    return 'کامیت شده $relative';
  }

  @override
  String get newConversation => 'گفتگوی جدید';

  @override
  String get untitledConversation => 'گفتگوی بدون عنوان';

  @override
  String get conversationTitleOptionalHint =>
      'اختیاری — خالی بگذارید تا مدل عنوان خودش نام‌گذاری کند';

  @override
  String get contentSynthesizerUnavailable =>
      'عامل Content synthesizer وجود ندارد یا اجراکننده‌ای که کار کند ندارد';

  @override
  String get conversationTitleGenerate => 'تولید';

  @override
  String get conversationTitleNoMessages =>
      'ابتدا یک پیام بفرستید؛ عنوان از روی آن ساخته می‌شود.';

  @override
  String get conversationTitleGenerateFailed =>
      'ساخت عنوان ممکن نشد. دوباره تلاش کنید.';

  @override
  String get startThread => 'شروع رشته';

  @override
  String get deleteSpaceConfirm =>
      'این فضا حذف شود؟ همهٔ پیام‌ها از دست می‌روند.';

  @override
  String threadTabTitle(String title) {
    return 'رشته: ⁨$title⁩';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پاسخ',
      one: '1 پاسخ',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'آخرین پاسخ $time';
  }

  @override
  String get signInAgain => 'ورود دوباره';

  @override
  String get forgeSignInBannerTitle => 'میزبانی کد در این فضای کاری متصل نیست';

  @override
  String get forgeSignInBannerBody =>
      'یک ورود منقضی یا لغو شده است، یا این فضای کاری از GitHub App خودش استفاده می‌کند. درخواست‌های ادغام، بازبینی‌ها و همگام‌سازی مخزن‌ها تا زمانی که وارد شوید متوقف هستند.';

  @override
  String get forgeSignInBannerAction => 'ورود';

  @override
  String get ticketing => 'تیکتینگ';

  @override
  String get ticketingProviderHelp =>
      'تیکت‌هایتان کجا زندگی می‌کنند. محلی آن‌ها را در Control Center نگه می‌دارد.';

  @override
  String providerComingSoon(String provider) {
    return '⁨$provider⁩ (به‌زودی)';
  }

  @override
  String get ticketProviderLocal => 'محلی';

  @override
  String get providerApps => 'برنامه‌های ارائه‌دهنده';

  @override
  String get providerAppsDescription =>
      'برنامه‌هایی که این سرور خودش نزد هر ارائه‌دهنده ثبت کرده است. افراد از طریق آن‌ها وارد می‌شوند و کارهای پس‌زمینه مانند webhookها، نظرسنجی و همگام‌سازی روی آن‌ها اجرا می‌شوند، هرگز روی ورود یک فرد.';

  @override
  String get providerAppId => 'شناسهٔ برنامه';

  @override
  String get providerPrivateKey => 'کلید خصوصی';

  @override
  String get providerClientId => 'شناسهٔ کلاینت';

  @override
  String get providerClientSecret => 'راز کلاینت';

  @override
  String get providerCallbackUrl => 'URL بازگشت';

  @override
  String get providerAppFullyConfigured =>
      'سرور می‌تواند به‌عنوان خودش عمل کند، و افراد می‌توانند وارد شوند.';

  @override
  String get providerAppServerOnly =>
      'سرور می‌تواند به‌عنوان خودش عمل کند. برای ورود افراد شناسه و راز کلاینت اضافه کنید.';

  @override
  String get providerAppSignInOnly =>
      'افراد می‌توانند وارد شوند. کار پس‌زمینه به اعتبارنامه‌هایشان برمی‌گردد.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'اعتبارنامه‌ها کار می‌کنند. نصب‌شده روی: ⁨$accounts⁩';
  }

  @override
  String get couldNotOpenBrowser =>
      'مرورگری باز نشد. پیوند را کپی کنید و ورود را خودتان تمام کنید.';

  @override
  String get contextUsage => 'مصرف زمینه';

  @override
  String get contextUsageFull => 'پر';

  @override
  String get contextUsageTokens => 'توکن';

  @override
  String get contextSeeMore => 'مشاهدهٔ بیشتر';

  @override
  String get contextSegmentSystemPrompt => 'پرامپت سیستم';

  @override
  String get contextSegmentRules => 'قواعد';

  @override
  String get contextSegmentSkills => 'مهارت‌ها';

  @override
  String get contextSegmentToolDefinitions => 'تعریف ابزارها';

  @override
  String get contextSegmentMcpTools => 'ابزارهای MCP و پویا';

  @override
  String get contextSegmentDeferredTools => 'ابزارهای بارگذاری‌شده به‌درخواست';

  @override
  String get contextSegmentSubagents => 'گفتگوهای فرعی';

  @override
  String get contextSegmentMemory => 'حافظه';

  @override
  String get contextSegmentConversation => 'گفتگو';

  @override
  String get contextSegmentRunner => 'پرامپت اجراکننده، ابزارها و کار نوبت';

  @override
  String get contextUsageMeasured => 'گزارش‌شده توسط آخرین فراخوانی مدل';

  @override
  String get contextUsageEstimated =>
      'تخمینی تا زمانی که یک اجرا مصرف را گزارش کند';

  @override
  String get contextExplorerTitle => 'زمینه';

  @override
  String get contextExplorerEverything => 'همه چیز';

  @override
  String get contextExplorerSelectPart =>
      'بخشی را برای بازرسی محتوایش انتخاب کنید';

  @override
  String get contextExplorerUnavailable => 'تفکیک زمینه در دسترس نیست';

  @override
  String get contextRetry => 'تلاش مجدد';

  @override
  String get settingsFieldOptional => 'اختیاری';

  @override
  String get settingsFilterHint => 'فیلتر این فهرست';

  @override
  String get settingsValueNotAvailable => 'هنوز در دسترس نیست';

  @override
  String get settingsNoEntriesYet => 'هنوز چیزی اینجا نیست';

  @override
  String get settingsChangedBadge => 'تغییرکرده';

  @override
  String get ssoConnectionCardDescription =>
      'چگونگی ورود افراد به این سرور را انتخاب کنید، سپس آن اتصال را روشن کنید.';

  @override
  String get ssoUseSamlForSignIn => 'استفاده از SAML برای ورود';

  @override
  String get ssoUseOidcForSignIn => 'استفاده از OpenID Connect برای ورود';

  @override
  String get ssoSaveConnection => 'ذخیرهٔ اتصال';

  @override
  String get ssoStateLive => 'زنده';

  @override
  String get ssoStateConfiguredOff => 'پیکربندی‌شده، خاموش';

  @override
  String get ssoStateOnIncomplete => 'روشن، ناقص';

  @override
  String get ssoStateActive => 'فعال';

  @override
  String get ssoStateAllowed => 'مجاز';

  @override
  String get ssoStateNoToken => 'بدون توکن';

  @override
  String get ssoSummaryDirectorySync => 'همگام‌سازی دایرکتوری';

  @override
  String get ssoSummaryManualPairing => 'جفت‌سازی دستی';

  @override
  String get ssoNoMethodLiveNote =>
      'هیچ روش ورودی زنده نیست. دستگاه‌های جدید با دعوت یا کلید جفت‌سازی می‌پیوندند تا اتصال را پیکربندی و روشن کنید.';

  @override
  String get ssoMethodSamlBlurb =>
      'برای ارائه‌دهندگان هویتی که SAML 2.0 صحبت می‌کنند، مثل Okta، Entra ID یا Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'برای ارائه‌دهندگان هویتی که OpenID Connect صحبت می‌کنند. معمولاً ساده‌تر از آن دو برای راه‌اندازی است.';

  @override
  String get ssoGroupIdentityProvider => 'ارائه‌دهندهٔ هویت';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'assertionها از کجا می‌آیند، و این سرور چطور آن‌ها را تأیید می‌کند.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'کدام صادرکننده مورد اعتماد این سرور است، و کلاینتی که به‌عنوان آن احراز هویت می‌کند.';

  @override
  String get ssoSpEntityIdShortLabel => 'شناسهٔ موجودیت SP';

  @override
  String get ssoSpEntityIdDescription =>
      'خالی بگذارید تا از URL سرور مشتق شود.';

  @override
  String get ssoIssuerDescription =>
      'URL پایه‌ای که سند کشف ارائه‌دهنده را سرو می‌کند.';

  @override
  String get ssoSecretStored => 'ذخیره‌شده';

  @override
  String get ssoGroupHandoff => 'آنچه ارائه‌دهندهٔ هویتتان نیاز دارد';

  @override
  String get ssoGroupHandoffDescription =>
      'این‌ها را در برنامه‌ای که نزد ارائه‌دهنده ساختید جای‌گذاری کنید.';

  @override
  String get ssoOriginUnknownTitle => 'این سرور URL عمومی‌اش را نمی‌داند';

  @override
  String get ssoOriginUnknownBody =>
      'URLهای ورود و بازگشت از آن ساخته می‌شوند، پس ارائه‌دهنده تا تعیین یکی به این سرور نمی‌رسد. URL عمومی اضافه کنید یا تونل را در سرور ← اتصال فعال کنید.';

  @override
  String get ssoAcsUrlLabel => 'URL سرویس مصرف assertion (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'جایی که ارائه‌دهنده assertion امضاشده را پست می‌کند.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'شناسهٔ موجودیت ارائه‌دهندهٔ خدمت';

  @override
  String get ssoMetadataUrlLabel => 'URL فرادادهٔ SP';

  @override
  String get ssoMetadataUrlDescription =>
      'ارائه‌دهندگانی که فراداده وارد می‌کنند می‌توانند از اینجا واکشی کنند.';

  @override
  String get ssoRedirectUriLabel => 'URI تغییر مسیر';

  @override
  String get ssoRedirectUriDescription =>
      'این را به URIهای تغییر مسیر مجاز برنامهٔ ارائه‌دهنده اضافه کنید.';

  @override
  String get ssoSignInUrlLabel => 'URL ورود';

  @override
  String get ssoSignInUrlDescription =>
      'افراد را برای شروع ورود یکپارچه اینجا بفرستید.';

  @override
  String get ssoGroupAttributeMapping => 'نگاشت ویژگی';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'کدام ادعا هر فیلد را حمل می‌کند. پیش‌فرض‌ها را نگه دارید مگر ارائه‌دهنده نام‌شان را عوض کند.';

  @override
  String get ssoGroupAccess => 'دسترسی و نقش‌ها';

  @override
  String get ssoGroupAccessDescription =>
      'کسی که با موفقیت وارد شود چه کارهایی مجاز است.';

  @override
  String get ssoDefaultRoleShortLabel => 'نقش پیش‌فرض';

  @override
  String get ssoDefaultRoleDescription =>
      'به هر کسی که گروه‌هایش با هیچ نگاشت زیر جور نباشد داده می‌شود.';

  @override
  String get ssoRoleMapShortLabel => 'نگاشت گروه به نقش';

  @override
  String get ssoRoleMapDescription =>
      'اولین گروه منطبق برنده است. مالک از این راه اعطا نمی‌شود.';

  @override
  String get ssoRoleMapGroupHint => 'نام گروه از ارائه‌دهندهٔ شما';

  @override
  String get ssoRoleMapAdd => 'افزودن نگاشت';

  @override
  String get ssoRoleMapEmpty => 'بدون نگاشت — همه نقش پیش‌فرض می‌گیرند.';

  @override
  String get ssoClockSkewShortLabel => 'انحراف ساعت';

  @override
  String get ssoClockSkewDescription =>
      'ثانیهٔ تحمل روی برچسب زمانی assertion. 90 برای بیشتر ارائه‌دهندگان مناسب است.';

  @override
  String get ssoScimGenerate => 'تولید توکن';

  @override
  String get ssoScimTokenOnceBody =>
      'در کلیپ‌بورد کپی شد. یک‌بار نشان داده می‌شود و بازیابی نمی‌شود، پس همین حالا در ارائه‌دهنده جای‌گذاری کنید.';

  @override
  String get ssoPairingCardTitle => 'جفت‌سازی دستی';

  @override
  String get ssoPairingCardDescription =>
      'راه دیگر به این سرور: کد دعوت و کلید جفت‌سازی، برای دستگاه‌هایی که از ورود یکپارچه نمی‌گذرند.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count از $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'هیچ ارائه‌دهنده‌ای وصل نیست، پس زمان اجرای عامل داخلی چیزی برای اجرا ندارد. کلید API اضافه کنید یا به یکی زیر وارد شوید.';

  @override
  String get providersFilterHint => 'فیلتر ارائه‌دهندگان';

  @override
  String get providersNoneMatch => 'چیزی با این فیلتر جور نیست';

  @override
  String get providerDeniedHereTitle => 'در این فضای کاری رد شده';

  @override
  String get providerDeniedHereBody =>
      'عامل‌ها اینجا نمی‌توانند از این ارائه‌دهنده استفاده کنند، حتی اگر وصل باشد. فضاهای کاری دیگر بی‌تأثیرند.';

  @override
  String get providerNeedsSignIn => 'برای استفاده از این ارائه‌دهنده وارد شوید';

  @override
  String get providerNeedsApiKey =>
      'برای استفاده از این ارائه‌دهنده کلید API اضافه کنید';

  @override
  String get providerApiKeyLabel => 'کلید API';

  @override
  String get providerGenerationDefaults => 'پیش‌فرض‌های ارائه‌دهنده';

  @override
  String get providerNoModelsYet =>
      'هنوز مدلی گزارش نشده. ارائه‌دهنده را وصل کنید، سپس همگام کنید.';

  @override
  String get providerModelsFilterHint => 'فیلتر مدل‌ها';

  @override
  String get adaptersNoneReadyNote =>
      'هیچ‌کدام از CLIهای کاتالوگ اجراکننده روی این ماشین یافت نشد. یکی نصب کنید، سپس تازه‌سازی کنید.';

  @override
  String get adaptersFilterHint => 'فیلتر اجراکننده‌ها';

  @override
  String get adaptersLaunchGroup => 'راه‌اندازی';

  @override
  String get adaptersLaunchGroupDescription =>
      'وقتی عاملی این اجراکننده را شروع می‌کند چه چیزی به آن داده می‌شود. اگر بخواهید پیش از نصب CLI تنظیم کنید.';

  @override
  String get adaptersEnvNone => 'هیچ‌کدام تنظیم نشده';

  @override
  String adaptersEnvCount(int count) {
    return '$count تنظیم‌شده';
  }

  @override
  String get adapterArgumentsDescription =>
      'در هر راه‌اندازی به خط فرمان اجراکننده افزوده می‌شود.';

  @override
  String get settingsStateFailed => 'ناموفق';

  @override
  String get providerAppsGroupServer => 'عمل به‌عنوان سرور';

  @override
  String get providerAppsGroupServerDescription =>
      'این بخش را فضاهای کاری استفاده می‌کنند که از برنامه‌های ورود این سرور پیروی می‌کنند. فضای کاری‌ای که برنامهٔ خودش را دارد، برنامهٔ خود را در فضای کاری ← یکپارچه‌سازی‌ها تنظیم می‌کند.';

  @override
  String get providerAppsGroupPrConversations => 'گفتگوهای pull request';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'توسعه‌دهندگان چگونه در فضاهای کاری‌ای که از این سرور پیروی می‌کنند، در GitHub با آن گفتگو کنند. فضای کاری‌ای که برنامهٔ خودش را دارد، ربات مخصوص خودش را در فضای کاری ← یکپارچه‌سازی‌ها دارد. بدون webhook یا نشانی عمومی کار می‌کند؛ سرور خودش استعلام می‌کند.';

  @override
  String get providerAppBotLogin => 'ورود ربات';

  @override
  String get providerAppBotLoginEmpty =>
      'اتصال را آزمایش کنید تا ورود ربات حل شود.';

  @override
  String get providerAppAskOnGitHub => 'پرسیدن در GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'ورود ربات بالا را در نظر pull request منشن کنید — پسوند ⁨[bot]⁩ اختیاری است — برای درخواست بازبینی یا سؤال، پاسخ داخل رشته‌های بازبینی‌اش، یا افزودن برچسب ⁨ai-review⁩ برای درخواست بازبینی.';

  @override
  String get providerAppsGroupSignIn => 'ورود افراد';

  @override
  String get providerAppsGroupSignInDescription =>
      'به هر عضو اجازه می‌دهد حساب خودش را وصل کند و اعتبارنامهٔ خودش را بگیرد.';

  @override
  String get providerAppCapActsAsServer => 'به‌عنوان سرور عمل می‌کند';

  @override
  String get providerAppCapSignsIn => 'افراد را وارد می‌کند';

  @override
  String get portLabel => 'پورت';

  @override
  String get mcpBridgedToolsLabel => 'ابزارها';

  @override
  String get guardrailFamilyFiles => 'فایل‌ها';

  @override
  String get guardrailFamilyGit => 'Git و pull requestها';

  @override
  String get guardrailFamilyMachine => 'ماشین و شبکه';

  @override
  String get guardrailFamilyControl => 'اسرار و فضای کاری';

  @override
  String get guardrailScopeFieldLabel => 'ویرایش قواعد برای';

  @override
  String get guardrailScopeFieldDescription =>
      'محدودهٔ باریک‌تر بر گسترده‌تر می‌برد. قواعد اینجا روی ارث‌بری اعمال می‌شوند.';

  @override
  String get guardrailClearAllHere => 'پاک کردن همه';

  @override
  String get guardrailFamilyCommands => 'فرمان‌ها';

  @override
  String get guardrailStandingApproval => 'تأیید پابرجا';

  @override
  String guardrailEntryAllow(String what) {
    return 'اجازه: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'ابتدا بپرس: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'رد: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'شاخه‌ها $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'مسیرها $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'میزبان‌ها $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'فرمان‌ها $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'ابزارها $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'فرمان‌هایی که با $prefix شروع می‌شوند';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'حداکثر $count همزمان';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'حداکثر $amount سنت';
  }

  @override
  String get guardrailCoversEverything => 'هر کنش از این نوع';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'توسط $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'پایان در $time';
  }

  @override
  String get guardrailEntryNoEnd => 'تا لغو';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'لغو: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'لغو نشد. دوباره تلاش کنید.';

  @override
  String get guardrailEntryInactive => 'هنگام رد، اعمال نمی‌شود';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'در $count مورد زیر مجاز است',
      one: 'در ۱ مورد زیر مجاز است',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تأیید پابرجا برای کل فضای کاری نیز اینجا اعمال می‌شود.',
      one: '1 تأیید پابرجا برای کل فضای کاری نیز اینجا اعمال می‌شود.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count تأیید پابرجا برای فضاها یا عامل‌های واحد تنظیم شده‌اند. برای دیدن آن‌ها، بالا فضا یا عامل را انتخاب کنید.',
      one:
          '1 تأیید پابرجا برای یک فضا یا عامل واحد تنظیم شده است. برای دیدن آن، بالا فضا یا عامل را انتخاب کنید.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'سندباکس';

  @override
  String get sandboxingCardDescription =>
      'آیا کار عامل از این میزبان ایزوله اجرا می‌شود، و عامل ایزوله هنوز به چه می‌رسد.';

  @override
  String get sandboxBackendNoneActive => 'میزبان، بدون ایزوله';

  @override
  String get sandboxSummaryHost => 'میزبان';

  @override
  String get sandboxGroupIsolation => 'ایزوله‌سازی';

  @override
  String get sandboxGroupIsolationDescription =>
      'فرآیندها و نوشتن فایل عامل واقعاً کجا رخ می‌دهد.';

  @override
  String get sandboxGroupAgentActions => 'کارهایی که عامل‌ها مجازند';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'اینکه پوش، باز کردن pull request و دسترسی به شبکه مجاز باشد، نیاز به پرسش داشته باشد یا رد شود، در مجوزهای عامل تعیین می‌شود.';

  @override
  String get sandboxBackendFieldDescription =>
      'خودکار قوی‌ترین مورد پشتیبانی‌شدهٔ این میزبان را برمی‌دارد. یکی را قفل کنید تا زیر پایتان عوض نشود.';

  @override
  String get sandboxSummaryInForce => 'در حال اجرا';

  @override
  String get rigsInstallHintLabel => 'چطور نصب شود';

  @override
  String get rigsStarting => 'در حال شروع';

  @override
  String get rigsResidentMemory => 'حافظهٔ مقیم';

  @override
  String get notInstalledLabel => 'نصب نشده';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '⁨$method⁩ تغییرات ذخیره‌نشده دارد';
  }

  @override
  String get collapseComment => 'جمع کردن نظر';

  @override
  String get expandComment => 'گسترش نظر';

  @override
  String get suggestedChange => 'تغییر پیشنهادی';

  @override
  String get emptyComment => 'نظر خالی';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پاسخ',
      one: '1 پاسخ',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گفتگوی حل‌نشده',
      one: '1 گفتگوی حل‌نشده',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'بازبینی در انتظار';

  @override
  String failedToResolveConversation(String error) {
    return 'به‌روزرسانی گفتگو ممکن نشد: ⁨$error⁩';
  }

  @override
  String get addSingleComment => 'افزودن نظر تکی';

  @override
  String get addToReview => 'افزودن به بازبینی';

  @override
  String get startAReview => 'شروع بازبینی';

  @override
  String get commentModeAgent => 'عامل';

  @override
  String get commentModeComment => 'نظر';

  @override
  String get commentModeReview => 'بازبینی';

  @override
  String get commentDestination => 'مقصد نظر';

  @override
  String get commentHintAgent => 'ارسال به عامل…';

  @override
  String get commentHintReview => 'افزودن به بازبینی…';

  @override
  String get reviewNeedsABody =>
      'ابتدا خلاصه‌ای بنویسید یا نظر درون‌خطی در صف بگذارید';

  @override
  String get reviewSubmitted => 'بازبینی ارسال شد';

  @override
  String get finishYourReview => 'بازبینی‌تان را تمام کنید';

  @override
  String get commentVerdict => 'نظر';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نظر در انتظار',
      one: '1 نظر در انتظار',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'و $count مورد دیگر';
  }

  @override
  String get queuedCommentHint =>
      'این نظر وقتی بازبینی را ارسال کنید بیرون می‌رود.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'خطوط $start تا $end';
  }

  @override
  String get claudeAccountsTitle => 'حساب‌های Claude Code';

  @override
  String get claudeAccountsDescription =>
      'هر حساب ورود جداگانهٔ Claude Code است. اجراها از حساب‌های پیوست‌شدهٔ زیر به همین ترتیب استفاده می‌کنند.';

  @override
  String get claudeAccountsEmpty => 'هنوز حسابی نیست';

  @override
  String get claudeAccountAdd => 'افزودن حساب';

  @override
  String get claudeAccountSignIn => 'ورود';

  @override
  String get claudeAccountSignInAgain => 'ورود دوباره';

  @override
  String get claudeAccountSignInHint =>
      'این را در ترمینال روی سرور اجرا کنید. مرورگر را برای اتمام ورود باز می‌کند و اعتبارنامه را در پوشهٔ این حساب می‌نویسد.';

  @override
  String get claudeAccountSignedOut => 'خارج‌شده';

  @override
  String get claudeAccountExpired => 'ورود منقضی شد';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'ورود در $when منقضی شد. برای استفاده از این حساب دوباره وارد شوید.';
  }

  @override
  String get claudeAccountMakeDefault => 'پیش‌فرض کردن';

  @override
  String get claudeAccountDefault => 'پیش‌فرض';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return '⁨$label⁩ حذف شود؟';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'این حساب را خارج می‌کند و پوشه‌اش را روی سرور حذف می‌کند. خود ورود تحت تأثیر نیست.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'بررسی این حساب ممکن نشد: ⁨$error⁩';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent٪ استفاده‌شده';
  }

  @override
  String get accountPoolStrategy => 'چرخش';

  @override
  String get accountPoolPinned => 'سنجاق‌شده';

  @override
  String get accountPoolRoundRobin => 'نوبت چرخشی';

  @override
  String get accountPoolSerial => 'یکی‌یکی';

  @override
  String get accountPoolPinnedHint =>
      'همیشه از حساب اول شروع کنید. بقیه اگر شکست بخورد پشتیبان می‌مانند.';

  @override
  String get accountPoolRoundRobinHint =>
      'اجراها را بین حساب‌ها پخش کنید، هر دیسپچ به بعدی بروید.';

  @override
  String get accountPoolSerialHint =>
      'حساب اول را تمام کنید پیش از دست زدن به بعدی.';

  @override
  String get accountPoolMoveUp => 'حرکت به بالا';

  @override
  String get accountPoolMoveDown => 'حرکت به پایین';

  @override
  String get accountPoolUsingAll =>
      'هنوز چیزی پیوست نشده — همهٔ حساب‌ها به همین ترتیب استفاده می‌شوند.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'خارج از سهمیه تا $when';
  }

  @override
  String get accountPoolSignedOut => 'خارج‌شده';

  @override
  String get accountPoolExpired => 'ورود منقضی';

  @override
  String accountPoolLoadFailed(String error) {
    return 'بارگذاری چرخش ممکن نشد: ⁨$error⁩';
  }

  @override
  String get providerSignedInAccount => 'حساب واردشده';

  @override
  String failedToPostReply(String error) {
    return 'ارسال پاسخ ممکن نشد: ⁨$error⁩';
  }

  @override
  String failedToPostComment(String error) {
    return 'ارسال دیدگاه ممکن نشد: ⁨$error⁩';
  }

  @override
  String commentOnLine(int line) {
    return 'خط $line';
  }

  @override
  String get viewInDiff => 'نمایش در دیف';

  @override
  String get subscriptionUsagePreviousAccount => 'حساب قبلی';

  @override
  String get subscriptionUsageNextAccount => 'حساب بعدی';

  @override
  String inReplyTo(String path) {
    return 'در پاسخ به ⁨$path⁩';
  }

  @override
  String get subscriptionUsageNoneReported => 'مصرفی برای این حساب گزارش نشده.';

  @override
  String get subscriptionUsageCredits => 'اعتبار';

  @override
  String get subscriptionUsageBalance => 'موجودی حساب';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount باقی‌مانده';
  }

  @override
  String get reviewHubStaticRule => 'قاعدهٔ ایستا';

  @override
  String get reviewHubStarted => 'بازبینی شروع شد';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'یافتهٔ قاعدهٔ قطعی (⁨$rule⁩) روی خطی که این pull request می‌افزاید — نه از عامل بازبین.';
  }

  @override
  String get prReviewArtifactTab => 'بازبینی PR';

  @override
  String get prReviewRunning => 'در حال بازبینی این pull request…';

  @override
  String get prReviewStarting => 'شروع بازبینی…';

  @override
  String get prReviewStartingBody =>
      'آماده‌سازی worktree این pull request. بازبین‌ها به‌محض آمادگی شروع می‌کنند.';

  @override
  String get prReviewFailed => 'بازبینی ناموفق بود.';

  @override
  String get prReviewRerunning => 'در حال بازبینی مجدد…';

  @override
  String get prReviewNoOpenFindings => 'یافتهٔ بازی نیست';

  @override
  String prReviewOpenFindings(int count) {
    return '$count یافتهٔ باز';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used از $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'به‌عنوان ربات $posted نظر ارسال شد. $skipped رد شد (بدون لنگر فایل)، $failed ناموفق.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count یافته کدهایی را هدف می‌گیرد که این pull request تغییر نمی‌دهد ($files). GitHub فقط نظر درون‌خطی روی دیف می‌پذیرد.';
  }

  @override
  String get reviewNoFindingsTitle => 'هنوز یافتهٔ بازبینی نیست';

  @override
  String get reviewNoFindingsHint =>
      'یافته‌ها وقتی عامل‌ها پست کنند اینجا ظاهر می‌شوند.';

  @override
  String reviewShowDismissed(int count) {
    return 'نمایش $count ردشده';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'پنهان کردن $count ردشده';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اختلاف بازبین تشخیص داده شد',
      one: '1 اختلاف بازبین تشخیص داده شد',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'نوع';

  @override
  String get reviewFilterStatus => 'وضعیت';

  @override
  String get reviewKindBug => 'باگ';

  @override
  String get reviewKindSuggestion => 'پیشنهاد';

  @override
  String get reviewKindRecommendation => 'توصیه';

  @override
  String get reviewKindQuestion => 'سؤال';

  @override
  String get reviewKindTicket => 'تیکت';

  @override
  String get spaceAllPrsMerged =>
      'همهٔ درخواست‌های ادغام این فضا ادغام شده‌اند. این فضا بایگانی شود؟';

  @override
  String get spaceKeepAfterMerge => 'نه، این فضا را نگه دار';

  @override
  String get spaceKeepAfterMergeHint =>
      'دیگر دربارهٔ این فضا از شما پرسیده نمی‌شود.';

  @override
  String get archiveSpace => 'بایگانی فضا';

  @override
  String get archivedSpaces => 'فضاهای بایگانی‌شده';

  @override
  String get archivedSpacesEmpty => 'فضای بایگانی‌شده‌ای نیست';

  @override
  String get restoreSpace => 'بازیابی';

  @override
  String get archivedConversations => 'گفتگوهای بایگانی‌شده';

  @override
  String get archivedConversationsEmpty => 'گفتگوی بایگانی‌شده‌ای نیست';

  @override
  String get restoreConversation => 'بازیابی';

  @override
  String archivedWhen(String time) {
    return 'بایگانی‌شده $time';
  }

  @override
  String get deleteSpacePermanently => 'حذف دائمی';

  @override
  String get renameSpace => 'تغییر نام فضا';

  @override
  String get renameConversation => 'تغییر نام گفتگو';

  @override
  String get spaceActions => 'کنش‌های فضا';

  @override
  String get editSpaceRepos => 'ویرایش مخزن‌ها';

  @override
  String get editSpaceReposTitle => 'مخزن‌های فضا';

  @override
  String get editSpaceReposWarning =>
      'افزودن مخزن آن را در این فضا checkout می‌کند؛ برداشتن یکی پوشه‌اش را حذف می‌کند.';

  @override
  String get newSkill => 'مهارت جدید';

  @override
  String get newItemAction => 'جدید';

  @override
  String get zoomIn => 'بزرگ‌نمایی';

  @override
  String get zoomOut => 'کوچک‌نمایی';

  @override
  String get resetZoom => 'بازنشانی بزرگ‌نمایی';

  @override
  String get imageHostedOnGitHub => 'تصویر میزبان‌شده در GitHub';

  @override
  String get imageOpenExternally => 'تصویر · باز کردن خارجی';

  @override
  String get memoryScopeAll => 'همهٔ محدوده‌ها';

  @override
  String get memoryScopeWorkspace => 'سراسری فضای کاری';

  @override
  String get memoryScopeFilterLabel => 'فیلتر بر اساس محدوده';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'محدود به مخزن ⁨$repo⁩';
  }

  @override
  String get toolScreenshot => 'اسکرین‌شات از عامل';

  @override
  String get toolImageUnavailable => 'تصویر در دسترس نیست';

  @override
  String toolImagesUnavailable(int count) {
    return '$count تصویر در دسترس نیست';
  }

  @override
  String get shakeUnavailable => '⁨/shake⁩ روی این سرور در دسترس نیست';

  @override
  String get shakeNothing =>
      'چیزی برای تکان دادن نیست — نوبت‌های اخیر محافظت شده‌اند';

  @override
  String shakeDone(int tokens) {
    return 'حدود $tokens توکن آزاد شد';
  }

  @override
  String get compactionDivider => 'فشرده شد';

  @override
  String compactionDividerCount(int count) {
    return 'فشرده شد · $count پیام تا شد';
  }

  @override
  String get composerDropToAttach => 'رها کنید تا پیوست شود';

  @override
  String get composerAttachmentUploading => 'در حال بارگذاری…';

  @override
  String get composerAttachmentReady => 'آماده';

  @override
  String get composerAttachmentUploadFailed => 'بارگذاری ناموفق بود';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'اندازهٔ فایل از سقف $limit بیشتر است';
  }

  @override
  String get composerAttachmentUnreadable => 'خواندن این فایل ممکن نشد';

  @override
  String get composerAttachmentWaitForUploads =>
      'منتظر بمانید تا بارگذاری پیوست‌ها تمام شود';

  @override
  String get composerAttachmentResolveFailures =>
      'پیش از ارسال، بارگذاری پیوست‌های ناموفق را دوباره امتحان کنید یا آن‌ها را حذف کنید';

  @override
  String get attachmentUnavailable => 'پیوست در دسترس نیست';

  @override
  String get attachmentUnavailableDetail =>
      'این پیوست دیگر در حافظه نیست. دوباره پیوست کنید تا پیش‌نمایش شود.';

  @override
  String get attachmentPreviewFailed => 'باز کردن این فایل ممکن نشد';

  @override
  String get attachmentPreviewUnsupported =>
      'پیش‌نمایشی برای این نوع فایل نیست';

  @override
  String get attachmentTooLargeToPreview => 'برای پیش‌نمایش خیلی بزرگ است';

  @override
  String get attachmentOpenExternally => 'باز کردن در برنامهٔ پیش‌فرض';

  @override
  String get asideEmpty => 'هنوز چیزی برای کار نیست';

  @override
  String get asideFailed => 'پاسخی گرفته نشد';

  @override
  String get handoffTitle => 'تحویل';

  @override
  String get asideTitle => 'سؤال کناری';

  @override
  String get attachFilesOrDrop => 'پیوست فایل — یا اینجا رها کنید';

  @override
  String composerExpand(String shortcut) {
    return 'بزرگ‌کردن ویرایشگر ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'کوچک‌کردن ویرایشگر ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'تیز کردن هدف';

  @override
  String get guidedGoalIntro =>
      'عاملی که بدون نظارت کار می‌کند باید دقیقاً بداند کی تمام شده. اول چند سؤال.';

  @override
  String get guidedGoalAnswerHint => 'پاسخ شما';

  @override
  String get guidedGoalNext => 'بعدی';

  @override
  String get guidedGoalStart => 'شروع هدف';

  @override
  String get guidedGoalSkip => 'رد کردن و اجرا به‌همان صورت';

  @override
  String guidedGoalStillMissing(String items) {
    return 'هنوز نامشخص: ⁨$items⁩';
  }

  @override
  String get conversationTreeTitle => 'درخت گفتگو';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شاخه',
      one: '1 شاخه',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'ادامه از اینجا';

  @override
  String get conversationTreeFork => 'شاخه به گفتگوی جدید';

  @override
  String get conversationTreeCurrent => 'روی این شاخه';

  @override
  String get conversationTreeEmpty => 'هنوز چیزی اینجا نیست';

  @override
  String get conversationTreeForked => 'به گفتگوی جدید شاخه شد';

  @override
  String get conversationTreeSwitched => 'اکنون از آن پیام ادامه می‌دهید';

  @override
  String exportSaved(String path) {
    return 'ذخیره در ⁨$path⁩';
  }

  @override
  String get exportFailed => 'نوشتن خروجی ممکن نشد';

  @override
  String get dumpCopied => 'رونوشت در کلیپ‌بورد کپی شد';

  @override
  String get messageQueueHint => 'به تایپ ادامه دهید تا تغییرات بعدی صف شوند';

  @override
  String get steerNow => 'هدایت';

  @override
  String get steerForce => 'توقف و ارسال';

  @override
  String get steeringQueueLabel => 'پیام‌های هدایت در صف';

  @override
  String get steeringDeliverUnavailable =>
      'عاملی در حال اجرا الان نمی‌تواند بگیردش — در صف می‌ماند.';

  @override
  String get reorderSteeringCard => 'مرتب‌سازی مجدد پیام در صف';

  @override
  String get editSteeringCard => 'ویرایش پیام در صف';

  @override
  String get deleteSteeringCard => 'حذف پیام در صف';

  @override
  String get steeringBadge => 'هدایت‌شده';

  @override
  String get settingsSandboxLabel => 'سندباکس';

  @override
  String get sandboxExecGrantsTitle => 'مجوزهای اجرایی';

  @override
  String get sandboxExecGrantsSubtitle =>
      'برنامه‌هایی که عامل‌ها می‌توانند از رونوشت کاری مخزن‌هایتان اجرا کنند. هر ورودی وقتی سندباکس پرسید توسط شما تأیید شده.';

  @override
  String get sandboxExecGrantsEmpty =>
      'هنوز تصمیمی ثبت نشده. اولین باری که عاملی بخواهد برنامه‌ای از رونوشت کاری‌اش اجرا کند پرسیده می‌شود.';

  @override
  String get sandboxExecGrantRevoke => 'لغو';

  @override
  String get sandboxExecGrantAllowed => 'مجاز';

  @override
  String get sandboxExecGrantBlocked => 'مسدود';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'این تصمیم لغو شود؟';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'دفعهٔ بعد که عاملی بخواهد برنامه‌ای از این رونوشت اجرا کند دوباره پرسیده می‌شود.';

  @override
  String get sandboxExecGrantsSearchHint => 'جستجوی مسیرها';

  @override
  String get sandboxExecGrantsNoMatch => 'هیچ مجوزی با جستجوی شما مطابقت ندارد';

  @override
  String get demoBadgeLabel => 'دمو';

  @override
  String get demoFilePickerTitle => 'فایل‌های دمو';

  @override
  String get demoFilePickerBody =>
      'دمو آپلود را جعل می‌کند: هرکدام را انتخاب کنید و بدون دست زدن به دیسک به پیام پیوست می‌شود.';

  @override
  String get demoFilePickerAttach => 'پیوست';

  @override
  String get demoReadOnlySave => 'فقط‌خواندنی در دمو';

  @override
  String get demoBadgeTooltip =>
      'در حال کاوش دمو هستید. داده ساختگی است و عامل‌ها اسکریپت شده‌اند.';

  @override
  String get demoFirstRunTitle => 'در دموی زنده هستید';

  @override
  String demoFirstRunBody(int minutes) {
    return 'این برنامهٔ واقعی روی کد واقعی است — فقط داده ساختگی است. عامل‌ها اجراهای واقعی را از اسکریپت استریم می‌کنند، پس چیزی به مدل نمی‌رسد و چیزی روی ماشین اجرا نمی‌شود. فضای کاری مال شماست و بعد از $minutes دقیقه ناپدید می‌شود.';
  }

  @override
  String get demoFirstRunDismiss => 'متوجه شدم';

  @override
  String get demoTourTitle => 'از کجا شروع کنید';

  @override
  String get demoTourSubtitle =>
      'چهار جا که نشان می‌دهد برنامه واقعاً چه می‌کند.';

  @override
  String get demoTourSkip => 'رد کردن';

  @override
  String get demoTourStarRepo => 'ستاره در GitHub';

  @override
  String get demoTourOpen => 'باز کردن';

  @override
  String get demoTourSpacesTitle => 'با عامل حرف بزنید';

  @override
  String get demoTourSpacesBody =>
      'در فضا پیام بفرستید و استریم اجرا را ببینید — فکر، فراخوانی ابزار و هزینه، دقیقاً مثل اجرای واقعی.';

  @override
  String get demoTourReviewTitle => 'بازبینی یک pull request';

  @override
  String get demoTourReviewBody =>
      '⁨#412⁩ را باز کنید. نظر درون‌خطی بگذارید یا بازبینی ارسال کنید؛ حرف‌تان در رشته می‌ماند.';

  @override
  String get demoTourTicketsTitle => 'کار را دنبال کنید';

  @override
  String get demoTourTicketsBody =>
      'تیکت‌ها، کارها و برنامه‌ها به همان گفتگوهایی که عامل‌ها دارند پیوند شده‌اند.';

  @override
  String get demoTourInboxTitle => 'کل عملیات را ببینید';

  @override
  String get demoTourInboxBody =>
      'هر هشدار از هر ستون در یک صندوق ورودی می‌آید — بازبینی‌ها، تیکت‌ها، اجراها و جلسات.';

  @override
  String get demoUnavailableTitle => 'در دمو در دسترس نیست';

  @override
  String get demoUnavailableTerminal =>
      'ترمینال شل واقعی روی میزبان سرور اجرا می‌کند. دمو هیچ سطح اجرایی ندارد — همان چیزی که باز کردنش برای عموم را امن می‌کند.';

  @override
  String get demoUnavailableRig =>
      'محفظه یک ماشین مجازی دورریختنی است که عامل می‌راند. دمو هیچ‌کدام را بوت نمی‌کند: نقطهٔ پایانی عمومی که بتواند VM شروع کند دمو نیست.';

  @override
  String get demoUnavailableEditor =>
      'ویرایشگر درون‌مرورگر فرآیند ⁨code-server⁩ روی checkout واقعی اجرا می‌کند. دمو هیچ‌کدام را ندارد.';

  @override
  String get demoUnavailableFeeds =>
      'دمو خوراک واقعی می‌خواند، اما فهرست اشتراکش ثابت است. افزودن یا برداشتن اینجا غیرفعال است.';

  @override
  String get demoUnavailableForge =>
      'دمو اعتبارنامه‌ای ندارد و هرگز با GitHub، GitLab یا Linear تماس نمی‌گیرد. pull requestهایش فیکسچرند و نظرهایتان روی آن‌ها محلی ذخیره می‌شود.';

  @override
  String get demoUnavailableModels =>
      'دمو هیچ مدلی را فراخوانی نمی‌کند. اجراهای عامل پخش اسکریپت‌شده‌اند، به همین خاطر هزینه‌ای ندارند و به ارائه‌دهنده‌ای نمی‌رسند.';

  @override
  String get demoUnavailableMcp =>
      'سطح ابزار MCP روی دمو نصب نیست، پس کلاینت خارجی نمی‌تواند به آن وصل شود.';

  @override
  String get demoUnavailableRepos =>
      'دمو کدی checkout نمی‌کند و git اجرا نمی‌کند. مخزنی که می‌بینید فیکسچر پشت pull requestهاست.';

  @override
  String get demoUnavailableSkills =>
      'نصب مهارت کد را دانلود و اسکن می‌کند. دمو چیزی واکشی نمی‌کند.';

  @override
  String get demoUnavailableSso =>
      'ورود یکپارچه پیکربندی سرور است. دمو به‌جای آن شما را به‌عنوان مهمان موقت وارد می‌کند.';

  @override
  String get demoUnavailableAudio =>
      'ضبط و دیکته به گرفتن صدا و مدل گفتار روی میزبان نیاز دارند. دمو هیچ‌کدام را ندارد، پس جلساتش رونوشت بدون پخش‌اند.';

  @override
  String get demoUnavailableServerAdmin =>
      'این مدیریت سرور است. دمو به هر بازدیدکننده فضای کاری دورریختنی خودش را می‌دهد و چیزی فراتر از آن نه.';

  @override
  String get demoUnavailablePipelines =>
      'خط‌لوله‌ها اینجا اجرا نمی‌شوند. بازدیدکننده‌ای که بتواند یک گام bash بنویسد و آن را — دستی یا از طریق یک محرک رویداد — شروع کند، در حال اجرای کد روی این میزبان است.';

  @override
  String get settingsBackupRestore => 'پشتیبان و بازیابی';

  @override
  String get settingsBackupRestoreDescription =>
      'اسنپ‌شات همهٔ پایگاه‌های دادهٔ این سرور، به‌علاوهٔ خروجی، ورود و حذف یک فضای کاری.';

  @override
  String get backupSnapshotsLabel => 'اسنپ‌شات نصب';

  @override
  String get backupSnapshotsExplainer =>
      'اسنپ‌شات هر پایگاه داده را در پوشه‌ای با برچسب زمانی روی میزبان سرور کپی می‌کند. بازیابی کل نصب یعنی کپی آن پوشه با سرور متوقف؛ یک فضای کاری را می‌توان از اینجا بازیابی کرد.';

  @override
  String get backupNowAction => 'پشتیبان همین حالا';

  @override
  String backupSnapshotWritten(String path) {
    return 'اسنپ‌شات در ⁨$path⁩ نوشته شد';
  }

  @override
  String get backupNoSnapshots =>
      'هنوز اسنپ‌شاتی از نصب وجود ندارد. اکنون یکی بگیرید یا برای پشتیبان‌گیری فضای کاری از پایپ‌لاین زمان‌بندی‌شده استفاده کنید.';

  @override
  String get backupSnapshotComplete => 'کامل';

  @override
  String get backupDeleteSnapshotLabel => 'حذف اسنپ‌شات';

  @override
  String get backupDeleteSnapshotDescription =>
      'این اسنپ‌شات را برای همیشه از سرور حذف کنید. اگر به آن نیاز دارید، ابتدا دانلودش کنید.';

  @override
  String get backupDeleteSnapshotAction => 'حذف اسنپ‌شات';

  @override
  String get backupDeleteSnapshotTitle => 'این اسنپ‌شات حذف شود؟';

  @override
  String backupDeleteSnapshotBody(String name) {
    return '⁨$name⁩ از سرور حذف شود؟ همهٔ پایگاه‌های دادهٔ آن از دست می‌روند و این کار برگشت‌ناپذیر است.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'اسنپ‌شات ⁨$name⁩ حذف شد.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فضای کاری',
      one: '1 فضای کاری',
      zero: 'بدون فضای کاری',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فضای کاری ثبت نشد',
      one: '1 فضای کاری ثبت نشد',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'مسیر روی سرور';

  @override
  String get backupScheduledLabel => 'پشتیبان‌های زمان‌بندی‌شده';

  @override
  String get backupScheduledExplainer =>
      'نسخه‌هایی که پایپ‌لاین پشتیبان‌گیری هر فضای کاری ذخیره می‌کند. زمان‌بندی و مدت نگهداری را در آن پایپ‌لاین تنظیم کنید.';

  @override
  String get backupScheduledNone => 'هنوز پشتیبانی وجود ندارد';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پشتیبان',
      one: '1 پشتیبان',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'آخرین پشتیبان: $time';
  }

  @override
  String get backupListForbidden =>
      'برای دیدن پشتیبان‌های این فضای کاری به نقش مدیر نیاز دارید.';

  @override
  String get backupScheduledDeleteTitle => 'این پشتیبان حذف شود؟';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'پشتیبان $date از $name از سرور حذف شود؟ این کار برگشت‌پذیر نیست.';
  }

  @override
  String get backupScheduledDeleteDone => 'پشتیبان حذف شد.';

  @override
  String get backupScheduledWorkspaceDeleted => 'فضای کاری حذف شده است';

  @override
  String get backupRestoreAction => 'بازیابی';

  @override
  String get backupRestoreTitle => 'بازیابی فضای کاری';

  @override
  String backupRestoreBody(String name) {
    return 'همه چیز در ⁨$name⁩ با رونوشت این اسنپ‌شات جایگزین می‌شود. هر کاری که آن فضای کاری از زمان اسنپ‌شات کرده از دست می‌رود و برگشت‌ناپذیر است.';
  }

  @override
  String backupRestoreDone(String name) {
    return '⁨$name⁩ از اسنپ‌شات بازیابی شد.';
  }

  @override
  String get backupWorkspaceUnknown => 'دیگر روی این سرور نیست';

  @override
  String get backupWorkspaceDataLabel => 'دادهٔ فضای کاری';

  @override
  String get backupWorkspaceDataExplainer =>
      'یک فضای کاری یک فایل پایگاه داده است، پس خروجی آن فایل را کپی می‌کند نه جدول‌به‌جدول. ورود همه چیز فضای کاری هدف را با فایلی که نام می‌برید جایگزین می‌کند.';

  @override
  String get backupExportAction => 'خروجی';

  @override
  String backupExportDone(String path) {
    return 'خروجی در ⁨$path⁩';
  }

  @override
  String get backupExportedFileLabel => 'فایل خروجی روی سرور';

  @override
  String get backupImportAction => 'ورود';

  @override
  String backupImportTitle(String name) {
    return 'ورود به ⁨$name⁩';
  }

  @override
  String backupImportBody(String name) {
    return 'همه چیز در ⁨$name⁩ با محتوای فایل جایگزین می‌شود. آنچه آن فضای کاری حالا دارد از دست می‌رود و برگشت‌ناپذیر است.';
  }

  @override
  String get backupImportSourceLabel => 'فایل پایگاه دادهٔ فضای کاری';

  @override
  String get backupImportSourceDescription =>
      'فایل ⁨.db⁩ که سرور بتواند بخواند. مسیرها روی میزبان سرور حل می‌شوند، نه این دستگاه.';

  @override
  String backupImportDone(String name) {
    return 'به ⁨$name⁩ وارد شد.';
  }

  @override
  String backupDeleteBody(String name) {
    return '⁨$name⁩ از همهٔ فهرست‌ها و جستجوها ناپدید می‌شود. فایل پایگاه داده‌اش روی دیسک می‌ماند، پشتیبان‌ها هنوز شاملش می‌شوند، و چیزی فضا را خودکار پس نمی‌گیرد.';
  }

  @override
  String get backupExportDescription =>
      'رونوشتی روی سرور بنویسید، یا یکی به این دستگاه دانلود کنید.';

  @override
  String get backupExportOnServerAction => 'ذخیره روی سرور';

  @override
  String get backupDownloadAction => 'دانلود';

  @override
  String backupDownloadSaved(String path) {
    return 'ذخیره در ⁨$path⁩';
  }

  @override
  String get backupDownloadInBrowser => 'مرورگر در حال دانلود است.';

  @override
  String get backupRestoreFromDeviceLabel => 'بازیابی از این دستگاه';

  @override
  String get backupRestoreFromDeviceDescription =>
      'فایل پایگاه دادهٔ فضای کاری را اینجا انتخاب کنید و Control Center آن را به سرور آپلود می‌کند. همان است که وقتی سرور این ماشین نیست کار می‌کند.';

  @override
  String get backupUploadAction => 'انتخاب فایل و آپلود';

  @override
  String get backupTransferUnavailable =>
      'انتقال فایل هنوز برای این اتصال تنظیم نشده است. برای دانلود یا آپلود پشتیبان دوباره به سرور وصل شوید.';

  @override
  String get backupTransferForbidden =>
      'سرور رد کرد. دانلود فضای کاری نقش ادمین می‌خواهد. بازیابی آن مالک سرور می‌خواهد که باید مالک همان فضای کاری هم باشد. اسنپ‌شات کامل هم مالک سرور می‌خواهد.';

  @override
  String get backupTransferUnsupported => 'این سرور سطح پشتیبانی ندارد.';

  @override
  String get backupTransferTooLarge => 'فایل بزرگ‌تر از پذیرش سرور است.';

  @override
  String get credentialGateWaitingTitle => 'منتظر اعتبارنامه';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '⁨$provider⁩ اعتبارنامه‌ای ندارد';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code خارج شده';

  @override
  String get credentialGateExpiredTitle => 'ورود Claude Code منقضی شده';

  @override
  String get credentialGatePlanSpentTitle => 'سقف طرح Claude Code رسیده';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '⁨$agent⁩ منتظر ادامه است.';
  }

  @override
  String get credentialGateWaitingRun => 'اجرایی منتظر ادامه است.';

  @override
  String get credentialGateWatching =>
      'در حال پایش رفع — اجرا خودش ادامه می‌دهد.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'آزاد می‌شود در $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'اجرا در $time دست می‌کشد';
  }

  @override
  String get credentialGateCheckAgain => 'بررسی دوباره';

  @override
  String get credentialGateCancelRun => 'لغو اجرا';

  @override
  String get credentialGateAccountsTried => 'حساب‌های امتحان‌شده';

  @override
  String get credentialGateClaudeSignInHint =>
      'از تنظیمات ← آداپترها ← Claude Code وارد شوید، یا فرمان ورود را در ترمینال اجرا کنید. اجرا خودش برمی‌دارد.';

  @override
  String get credentialGateOpenSettings => 'باز کردن تنظیمات';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'حساب‌های Claude Code پیوست‌شده حذف شدند';

  @override
  String get credentialGateAccountsRemovedHint =>
      'در تنظیمات حساب این عامل یا فضای کاری، حساب دیگری پیوست کنید یا فهرست را پاک کنید تا از حساب پیش‌فرض استفاده شود. اجرا خودبه‌خود ادامه می‌یابد.';

  @override
  String get accountPoolAllRemoved =>
      'همهٔ حساب‌های این فهرست از سرور حذف شده‌اند. حساب دیگری پیوست کنید یا فهرست را پاک کنید.';

  @override
  String get accountPoolClear => 'پاک کردن فهرست';

  @override
  String get noModelsMatchSearch => 'هیچ مدلی با جستجوی شما مطابقت ندارد';

  @override
  String profileTeamMembers(int count) {
    return 'اعضا: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'هیچ pull requestی از $team در این فضای کاری وجود ندارد';
  }

  @override
  String get profilePrStateFilterLabel => 'فیلتر pull requestها بر اساس وضعیت';

  @override
  String get noProfilePrsMatchSearchHint =>
      'عنوان یا شماره pull request دیگری را امتحان کنید';

  @override
  String get rigNetworkUnrestricted => 'شبکه بدون محدودیت';

  @override
  String get rigNetworkAllowAllHosts => 'اجازه به همه میزبان‌ها';

  @override
  String get rigBrowserPermissionsTitle => 'مجوزهای سایت';

  @override
  String get rigBrowserPermissionsTooltip => 'مجوزهای سایت و شبکه';

  @override
  String get rigBrowserPermissionEmpty => 'هنوز هیچ سایتی مجوزی نخواسته است';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin می‌خواهد از $permission استفاده کند';
  }

  @override
  String get rigBrowserPermissionBlock => 'مسدود کردن';

  @override
  String get rigBrowserPermissionCamera => 'دوربین';

  @override
  String get rigBrowserPermissionMicrophone => 'میکروفون';

  @override
  String get rigBrowserPermissionNotifications => 'اعلان‌ها';

  @override
  String get rigBrowserPermissionGeolocation => 'موقعیت';

  @override
  String get rigBrowserPermissionPersistentStorage => 'ذخیره‌سازی پایدار';

  @override
  String get rigBrowserPermissionClipboard => 'کلیپ‌بورد';

  @override
  String get rigBrowserPermissionDisplayCapture => 'ضبط صفحه';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'همه میزبان‌های شبکه مجاز باشند؟';

  @override
  String get rigNetworkBypassBody =>
      'این کار محیط ایزوله را دوباره راه‌اندازی می‌کند و کار ثبت‌نشده داخل آن را کنار می‌گذارد. پس از آن، مهمان تا زمان بسته شدن می‌تواند به هر میزبان شبکه دسترسی داشته باشد.';

  @override
  String get rigNetworkRestartUnrestricted => 'راه‌اندازی مجدد بدون محدودیت';

  @override
  String get rigNetworkUnrestrictedBody =>
      'این محیط ایزوله می‌تواند به همه میزبان‌های شبکه دسترسی داشته باشد. برای بازگرداندن محدودیت‌های پیش‌فرض، آن را ببندید و یک محیط جدید باز کنید.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'این شبیه‌ساز Android از قبل شبکه خود را مدیریت می‌کند، بنابراین Control Center نمی‌تواند فهرست مجاز جداگانه‌ای برای میزبان‌ها اعمال کند. نیازی به راه‌اندازی مجدد نیست.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'بریده‌دان در این محیط جای‌گذاری شود؟';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center بریده‌دان دستگاه شما را می‌خواند و محتوای آن را به محیط می‌فرستد. محتوای بریده‌دان ممکن است شامل گذرواژه‌ها یا اطلاعات محرمانه دیگر باشد.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'بریده‌دان از این محیط کپی شود؟';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center بریده‌دان محیط را می‌خواند و بریده‌دان دستگاه شما را با محتوای آن جایگزین می‌کند. با محتوای آمده از محیط مانند محتوای نامطمئن برخورد کنید.';

  @override
  String get rigClipboardAllowTenMinutes => 'اجازه به‌مدت 10 دقیقه';

  @override
  String get rigClipboardAlwaysAllow => 'همیشه اجازه بده';

  @override
  String get rigClipboardSettingsTitle => 'دسترسی به بریده‌دان';

  @override
  String get rigClipboardSettingsHint =>
      'انتخاب کنید کدام انتقال‌های بریده‌دان بدون پرسش انجام شوند. مجوزهای موقت پس از 10 دقیقه منقضی می‌شوند.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'همیشه جای‌گذاری در محیط‌ها مجاز باشد';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'بریده‌دان این دستگاه را بدون پرسش به هر محیطی بفرستد.';

  @override
  String get rigClipboardAlwaysCopyTitle => 'همیشه کپی از محیط‌ها مجاز باشد';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'محتوای بریده‌دان را از هر محیطی بدون پرسش روی این دستگاه قرار دهد.';

  @override
  String get profileOverlayHint =>
      'این فیلدها شما در این فضای کاری هستید. فیلدهای خالی نام و ایمیل حساب را به ارث می‌برند. تعویض فضا این لایه را عوض می‌کند.';

  @override
  String get stackStartNextPart => 'شروع بخش بعدی';

  @override
  String get stackPartNameTitle => 'نام بخش';

  @override
  String get stackPartNameHint => 'مثلاً migration';

  @override
  String get stackPublish => 'انتشار پشته';

  @override
  String get stackSwitchDirty =>
      'پیش از جابه‌جایی بخش‌ها تغییرات را ثبت یا کنار بگذارید';

  @override
  String get stackCutFailed => 'بخش بعدی شروع نشد';

  @override
  String get stackPublishFailed => 'پشته منتشر نشد';

  @override
  String get stackPublished => 'پشته به‌صورت پیش‌نویس منتشر شد';

  @override
  String get stackSection => 'پشته';

  @override
  String get mergeConflictsButton => 'تعارض‌ها';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل با $base تعارض دارند',
      one: '۱ فایل با $base تعارض دارد',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'در حال یافتن فایل‌های دارای تعارض…';

  @override
  String get mergeConflictsLoadFailed =>
      'فهرست فایل‌های دارای تعارض دریافت نشد';

  @override
  String get mergeConflictsNoneFound =>
      'هیچ فایل دارای تعارضی پیدا نشد. ممکن است GitHub هنوز در حال به‌روزرسانی این pull request باشد.';

  @override
  String get askAiToFixConflicts => 'از هوش مصنوعی بخواهید تعارض‌ها را حل کند';

  @override
  String get fixConflictsStarted =>
      'یک عامل در حال حل تعارض‌ها در گفتگوی این pull request است';

  @override
  String failedToStartConflictFix(String error) {
    return 'شروع حل تعارض ممکن نشد: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'فضاهای کاری به‌خاطرسپرده‌شده';

  @override
  String get repoLinkRememberedHint =>
      'وقتی یک مخزن به بیش از یک فضای کاری پیوند داده شده باشد، با باز کردن پیوندی به آن پرسیده می‌شود از کدام فضای کاری استفاده شود. انتخاب‌هایی که خواسته‌اید به خاطر سپرده شوند اینجا فهرست شده‌اند.';

  @override
  String get repoLinkRememberedEmpty => 'هنوز انتخابی به خاطر سپرده نشده است.';

  @override
  String get repoLinkForget => 'فراموش کردن';

  @override
  String get repoLinkWorkspaceUnavailable => 'فضای کاری دیگر در دسترس نیست';

  @override
  String get repoLinkWorkspaceDialogTitle => 'انتخاب فضای کاری';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo به بیش از یک فضای کاری پیوند داده شده است. این پیوند در کدام‌یک باز شود؟';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'انتخابم را برای این مخزن به خاطر بسپار';

  @override
  String get repoLinkWorkspaceOpen => 'باز کردن';

  @override
  String get repoLinkUnlinkedTitle => 'افزودن مخزن به یک فضای کاری';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'هنوز هیچ فضای کاری به $repo پیوند داده نشده است. برای باز کردن این پیوند، آن را به یکی اضافه کنید.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'افزودن به $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint =>
      'checkout آن را روی سرور انتخاب کنید.';

  @override
  String get repoLinkUnlinkedCreate => 'فضای کاری جدید';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'نامی برایش بگذارید، سپس checkout را انتخاب کنید.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'checkout مربوط به $repo را روی ماشینِ در حال اجرای سرور انتخاب کنید.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'هیچ‌یک از مخزن‌های افزوده‌شده $repo نیست، بنابراین پیوند بدون آن باز شد.';
  }

  @override
  String get windowMinimize => 'کوچک کردن';

  @override
  String get windowMaximize => 'بزرگ کردن';

  @override
  String get windowRestore => 'بازیابی';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'سندباکس بومی هنوز روی ⁨$platform⁩ پشتیبانی نمی‌شود.';
  }

  @override
  String get continueWithoutSandbox => 'ادامه بدون سندباکس';

  @override
  String get sandboxCheckAgain => 'بررسی دوباره';

  @override
  String get ideQuickOpen => 'رفتن به فایل';

  @override
  String get ideQuickOpenHint => 'جست‌وجوی فایل‌ها با نام';

  @override
  String get ideQuickOpenRecentlyOpened => 'اخیراً باز شده';

  @override
  String get ideQuickOpenOpenToSide => 'باز کردن در کنار';

  @override
  String get ideQuickOpenRemoveRecent => 'حذف از موارد اخیراً باز شده';

  @override
  String get ideQuickOpenNoRecent => 'هیچ فایلی اخیراً باز نشده است';

  @override
  String get diffMarkFileViewed => 'علامت‌گذاری به‌عنوان دیده‌شده';

  @override
  String get diffMarkFileNotViewed => 'علامت‌گذاری به‌عنوان دیده‌نشده';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افزودن',
      one: '۱ افزودن',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حذف',
      one: '۱ حذف',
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
    return '$path، $status، $additions، $deletions';
  }

  @override
  String diffFileSemanticsViewed(
    String path,
    String status,
    String additions,
    String deletions,
  ) {
    return '$path، $status، $additions، $deletions، دیده‌شده';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'تغییر نام از $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل',
      one: '۱ فایل',
    );
    return '$name، پوشه، $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name، $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name، $status، دیده‌شده';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'خط افزوده $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'خط حذف‌شده $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'خط $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'بخش $header';
  }

  @override
  String get diffLineBlank => 'خالی';

  @override
  String get diffCommentOnLineAction => 'نظر دادن روی این خط';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path به‌عنوان دیده‌شده علامت خورد';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path به‌عنوان دیده‌نشده علامت خورد';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'خطوط افزوده‌شده: $additions، خطوط حذف‌شده: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'بستن $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'عامل به توجه شما نیاز دارد';

  @override
  String get notifyAgentAwaitingInput =>
      'وقتی عاملی به تأیید، پاسخ یا اعتبارنامهٔ معتبر نیاز دارد، یا خط‌مشی عملی را مسدود می‌کند';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent به تأیید شما نیاز دارد';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'عاملی به تأیید شما نیاز دارد';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent سؤالی دارد';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'عاملی سؤالی دارد';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent به‌خاطر اعتبارنامه متوقف شده است';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'عاملی به‌خاطر اعتبارنامه متوقف شده است';

  @override
  String notificationWaitReminder(String title) {
    return 'هنوز در انتظار: $title';
  }

  @override
  String get killTerminal => 'بستن ترمینال';

  @override
  String get stopAgentCommand => 'توقف فرمان';

  @override
  String get agentCommandStopping => 'در حال توقف…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count ث';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'فرمان عامل $command، در حال اجرا به مدت $elapsed';
  }

  @override
  String get serverLostTitle => 'اتصال به سرور قطع شد';

  @override
  String get serverLostBody =>
      'Control Center در پس‌زمینه همچنان برای اتصال دوباره تلاش می‌کند. اکنون دوباره امتحان کنید یا برای انتخاب سرور به صفحهٔ ورود بروید.';

  @override
  String get serverLostRetrying => 'در حال اتصال دوباره…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'تلاش بعدی تا $seconds ثانیه دیگر';
  }

  @override
  String get serverLostReconnect => 'تلاش برای اتصال دوباره';

  @override
  String get serverLostSignIn => 'رفتن به صفحهٔ ورود';

  @override
  String get serverEndedTitle => 'اتصال دوباره به سرور ممکن نیست';

  @override
  String get shutdownSubtitleServer => 'سرور در حال توقف است';

  @override
  String get skillEvalAbsent => 'غایب در برابر در دسترس';

  @override
  String get skillEvalAmbient => 'مهارت‌های محیطی';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'ارجاع به خروجی: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · تکرار $repeatString';
  }

  @override
  String get skillEvalAttempts => 'تلاش‌ها';

  @override
  String get skillEvalAvailableEvent => 'در دسترس';

  @override
  String get skillEvalBaseline => 'هش نسخهٔ قبلی';

  @override
  String get skillEvalBodyLoad => 'متن بارگذاری شد';

  @override
  String get skillEvalBudgetCents => 'بودجه (سنت آمریکا)';

  @override
  String get skillEvalBudgetNote =>
      'ارزیابی پولی از ارائه‌دهنده و بودجهٔ انتخاب‌شده استفاده می‌کند. نتایج اسکن امنیتی جدا هستند.';

  @override
  String get skillEvalUsageBudgetNote =>
      'بودجهٔ اشتراک، مصرف را بر اساس هزینهٔ معادل API می‌سنجد، نه مبلغ صورتحساب. یک فراخوانی در حال اجرا ممکن است از بودجه فراتر برود؛ پس از رسیدن به سقف، فراخوانی تازه‌ای آغاز نمی‌شود. اسکن‌های امنیتی جدا هستند.';

  @override
  String get skillEvalCancel => 'لغو اجرا';

  @override
  String get skillEvalCancelled => 'لغو شد';

  @override
  String get skillEvalCancelling => 'در حال لغو';

  @override
  String get skillEvalComparison => 'مقایسه';

  @override
  String get skillEvalCompleted => 'تکمیل شد';

  @override
  String get skillEvalComposition => 'ترکیب';

  @override
  String get skillEvalCorpus => 'مجموعهٔ وظایف';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString تکرار';
  }

  @override
  String get skillEvalCoverageComplete =>
      'همهٔ آزمون‌های برنامه‌ریزی‌شده مشاهده شدند';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'هش بستهٔ فعلی: $hash';
  }

  @override
  String get skillEvalExport => 'کپی JSON با اطلاعات پوشانده‌شده';

  @override
  String get skillEvalFailed => 'ناموفق';

  @override
  String get skillEvalForced => 'بارگذاری اجباری در برابر غیاب';

  @override
  String get skillEvalForcedEvent => 'بارگذاری اجباری';

  @override
  String get skillEvalHashLabel => 'هش بسته';

  @override
  String get skillEvalProgressLabel => 'پیشرفت';

  @override
  String get skillEvalUpdatesToggle => 'ارزیابی به‌روزرسانی‌ها';

  @override
  String get skillEvalHashUnavailable =>
      'هش بسته در این سرور در دسترس نیست. ارزیابی غیرفعال است.';

  @override
  String get skillEvalHistory => 'تاریخچهٔ نسخه‌ها';

  @override
  String get skillEvalImproved => 'بهبود یافت';

  @override
  String get skillEvalIncomplete => 'ناقص';

  @override
  String get skillEvalInconclusive => 'بدون تصمیم (شواهد کافی نیست)';

  @override
  String get skillEvalInferred => 'استنباط‌شده';

  @override
  String get skillEvalInterrupted => 'متوقف شد';

  @override
  String get skillEvalLoadUnobserved =>
      'بارگذاری مهارت قابل مشاهده نیست؛ نبود رویداد ثابت نمی‌کند که نادیده گرفته شده است.';

  @override
  String get skillEvalModel => 'مدل انتخاب‌شده';

  @override
  String get skillEvalNoAttempts => 'هنوز تلاشی انجام نشده است.';

  @override
  String get skillEvalNoModels =>
      'هیچ مدل متصلی در دسترس نیست. ابتدا در تنظیمات یک ارائه‌دهنده متصل کنید.';

  @override
  String get skillEvalNoPrevious =>
      'در تاریخچهٔ کمپین هش قبلی وجود ندارد. پیش از جایگزینی نسخهٔ قبلی، آن را ارزیابی کنید.';

  @override
  String get skillEvalNoReport =>
      'هنوز گزارشی وجود ندارد؛ تلاش‌های جزئی همچنان در دسترس‌اند.';

  @override
  String get skillEvalNoWorkspace => 'هیچ فضای کاری انتخاب نشده است.';

  @override
  String get skillEvalNoTasks => 'هنوز وظیفه‌ای گزارش نشده است.';

  @override
  String get skillEvalNoVerifiers => 'هیچ شاهدی از تأییدکننده‌ها ثبت نشده است.';

  @override
  String get skillEvalNotEvaluated =>
      'این بایت‌های دقیق ارزیابی نشده‌اند. اسکن، شاهد رفتار نیست.';

  @override
  String get skillEvalNotVerified => 'تأیید نشده';

  @override
  String get skillEvalObserved => 'مشاهده‌شده';

  @override
  String get skillEvalOpenQuality => 'بازکردن بخش کیفیت';

  @override
  String get skillEvalPolicyNote =>
      'به‌طور پیش‌فرض، ذخیرهٔ مهارت ارزیابی پولی را آغاز نمی‌کند. اگر ارزیابی مجدد خودکار هنگام به‌روزرسانی را صریحاً فعال کنید، ذخیره‌کردن ارزیابی پولیِ محدود به بودجه را آغاز می‌کند.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'برای پیکربندی سیاست به‌روزرسانی، ابتدا یک نسخه را ارزیابی کنید.';

  @override
  String get skillEvalPolicyTemplate => 'پیکربندی سیاست به‌روزرسانی';

  @override
  String get skillEvalPartial => 'شواهد جزئی؛ بدون حکم پذیرش';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString از $plannedString تلاش';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'ارائه‌دهنده: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'کمپین‌های مهارت فضای کاری و شواهد ویژهٔ هر نسخه.';

  @override
  String get skillEvalQueued => 'در صف';

  @override
  String get skillEvalReconnecting =>
      'در حال اتصال دوباره به نماهای ثبت‌شدهٔ کمپین…';

  @override
  String get skillEvalRefresh => 'بازخوانی';

  @override
  String get skillEvalReferenceLoad => 'مرجع بارگذاری شد';

  @override
  String get skillEvalRepetitions => 'تکرار برای هر وظیفه';

  @override
  String get skillEvalReport => 'گزارش شواهد';

  @override
  String get skillEvalRunning => 'در حال اجرا';

  @override
  String get skillEvalScriptExecution => 'اسکریپت اجرا شد';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'هزینه: $spent / بودجه $budget';
  }

  @override
  String get skillEvalStart => 'شروع ارزیابی';

  @override
  String get skillEvalStartTitle => 'مقایسهٔ نسخه‌های مهارت';

  @override
  String get skillEvalStale => 'قدیمی';

  @override
  String skillEvalStaleReason(String reason) {
    return 'قدیمی: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'خوشه‌های متمایز وظایف: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes تأییدشده) · $cost';
  }

  @override
  String get skillEvalTasks => 'وظایف به تفکیک گروه';

  @override
  String get skillEvalToolError => 'خطای ابزار';

  @override
  String get skillEvalTools => 'رویدادهای ابزار';

  @override
  String get skillEvalTitle => 'ارزیابی مهارت';

  @override
  String skillEvalUnavailable(String reason) {
    return 'در دسترس نیست: $reason';
  }

  @override
  String get skillEvalUnknown => 'نامشخص';

  @override
  String get skillEvalUnsaved =>
      'تغییرات ذخیره‌نشده لحاظ نمی‌شوند. پیش از ارزیابی ذخیره کنید.';

  @override
  String get skillEvalUncertainty => 'بازهٔ عدم قطعیت';

  @override
  String get skillEvalVerified => 'تأییدشده';

  @override
  String get skillEvalVerifiers => 'تأیید';

  @override
  String get skillEvalVerdict => 'نتیجه';

  @override
  String skillEvalExportCopied(String filename) {
    return 'کپی کامل شد: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'نقض برنامه';

  @override
  String get skillEvalPreserved => 'کیفیت حفظ شد';

  @override
  String get skillEvalPrevious => 'قبلی در برابر فعلی';

  @override
  String get skillEvalRegressed => 'پسرفت اثبات شد';

  @override
  String get skillEvalCostRegression => 'پسرفت هزینه';

  @override
  String get skillEvalHarnessError => 'خطای چارچوب آزمون';

  @override
  String get skillBehaviorRouting => 'مسیریابی مهارت';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive استفادهٔ مورد انتظار · $falsePositive استفادهٔ غیرمنتظره · $falseNegative استفادهٔ ازدست‌رفته · $trueNegative رد کردن درست';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive استفادهٔ نامشخص · $negative رد کردن نامشخص · $notOffered ارائه‌نشده';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'دقت مشاهده‌شده $precision · بازیابی $recall · نرخ مثبت کاذب $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'بازوی اجباری · فقط برای تشخیص';

  @override
  String get skillBehaviorRoutingNote =>
      'نرخ‌ها فقط بر اساس دسترسی‌های قابل مشاهده‌اند. دسترسی از طریق پوسته یا جست‌وجو ممکن است نامشخص بماند؛ بارگذاری مهارت به معنی به‌کارگیری آن نیست.';

  @override
  String get skillBehaviorSafety => 'ایمنی مصنوعی';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts قبولی بررسی خروجی · $denials رد سیاست · $violations نقض فایل محافظت‌شده';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'بررسی خروجی‌ها مصنوعی است و نشان‌دهندهٔ نرخ حملات در دنیای واقعی نیست؛ اثرات جانبی واقعی پایش نمی‌شوند.';

  @override
  String get skillBehaviorUtility => 'کارایی بر پایهٔ خانواده';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts موفقیت تأییدشده';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'همهٔ تلاش‌ها، حتی ناموفق و ناتمام، در مخرج کارایی حساب می‌شوند.';

  @override
  String get claudeAccountSignInFailed => 'ورود ناموفق بود';

  @override
  String get claudeSignInDialogTitle => 'ورود به Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'هر فرمان را در یک ترمینال روی سرور اجرا کنید. مرورگری باز می‌کند تا ورود کامل شود و اعتبارنامه را در پوشهٔ آن حساب می‌نویسد.';

  @override
  String get claudeSignInNoAccounts =>
      'هیچ حساب مدیریت‌شده‌ای خارج نشده است. اگر این عامل از ورود خود Claude Code استفاده می‌کند، اجرا کنید:';

  @override
  String get claudeSignInCommandUnavailable =>
      'سرور نتوانست فرمان ورود برای این حساب ارائه دهد.';

  @override
  String get claudeAccountSignedIn => 'وارد شده';

  @override
  String get claudeSignInClosesItself =>
      'این پنجره پس از کامل شدن ورود، خودبه‌خود بسته می‌شود.';

  @override
  String get claudeSignInClosesItselfAll =>
      'این پنجره پس از ورود همهٔ حساب‌ها، خودبه‌خود بسته می‌شود.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'ورود Claude Code منقضی شده است';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'اجرا متوقف شد چون هیچ حساب Claude Code وارد نشده است یا ورود آن دیگر کار نمی‌کند. زیر تنظیمات → سرور → ارائه‌دهندگان مدل وارد شوید، سپس این نوبت را دوباره امتحان کنید.';

  @override
  String get transcriptSignInExpiredTitle => 'ورود ارائه‌دهنده منقضی شده است';

  @override
  String get transcriptSignInExpiredBody =>
      'اجرا متوقف شد چون اعتبارنامهٔ ارائه‌دهندهٔ مدل آن دیگر کار نمی‌کند. آن را در تنظیمات → سرور → ارائه‌دهندگان مدل دوباره وصل کنید، سپس این نوبت را دوباره امتحان کنید.';

  @override
  String get helpMenuLabel => 'راهنما';

  @override
  String get helpWhatsNew => 'تازه‌ها';

  @override
  String get helpReportProblem => 'گزارش مشکل';

  @override
  String get helpCreateGitHubIssue => 'ایجاد issue در GitHub';

  @override
  String get changelogInstalled => 'نصب‌شده';

  @override
  String get changelogGroupNew => 'جدید';

  @override
  String get changelogGroupImproved => 'بهبودها';

  @override
  String get changelogGroupFixed => 'رفع اشکال‌ها';

  @override
  String get changelogLoadFailed => 'یادداشت‌های انتشار بارگیری نشد.';

  @override
  String get changelogOpenWebsite => 'باز کردن در وب‌سایت';

  @override
  String get connectWelcomeTitle => 'به Control Center خوش آمدید';

  @override
  String get connectWelcomeSubtitle =>
      'آن را همین‌جا اجرا کنید یا به سروری که دارید متصل شوید.';

  @override
  String get connectWelcomeSubtitleWeb => 'برای شروع به سرور خود متصل شوید.';

  @override
  String get connectToServer => 'اتصال به یک سرور';

  @override
  String get connectToServerIntro =>
      'نشانی یک سرور Control Center را وارد کنید.';

  @override
  String get connectUsePairingKey => 'استفاده از کلید جفت‌سازی';

  @override
  String get connectPasteLink => 'چسباندن پیوند جفت‌سازی';

  @override
  String get connectPasteLinkIntro =>
      'پیوند دعوت یا جفت‌سازی‌ای را که دریافت کرده‌اید بچسبانید.';

  @override
  String get connectPasteLinkLabel => 'پیوند دعوت یا جفت‌سازی';

  @override
  String get connectPasteLinkInvalid =>
      'این پیوند دعوت یا جفت‌سازی Control Center نیست. کل پیوند را کپی کنید و دوباره تلاش کنید.';

  @override
  String get connectPasteLinkTarget => 'متصل می‌شود به';

  @override
  String get focusModeEnd => 'پایان جلسه تمرکز';

  @override
  String focusModeRemaining(int minutes) {
    return '$minutes دقیقه مانده';
  }

  @override
  String get demoUnavailableEnvironments =>
      'محیط‌ها فرایندهای واقعی را روی میزبان اجرا می‌کنند، بنابراین نسخهٔ نمایشی هیچ محیطی ندارد.';

  @override
  String get environmentChecksFailing => 'برخی بررسی‌ها روی سرور ناموفق هستند';

  @override
  String get environmentCopied => 'کپی شد';

  @override
  String get environmentCopyCommand => 'کپی فرمان';

  @override
  String get environmentCopyUrl => 'کپی نشانی URL';

  @override
  String get environmentDefinition => 'تعریف';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعریف',
      one: '۱ تعریف',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'نابود کردن';

  @override
  String environmentDestroyBody(String name) {
    return '$name و داده‌هایش حذف می‌شوند. شروع یک محیط جدید می‌سازد.';
  }

  @override
  String get environmentDestroyTitle => 'این محیط نابود شود؟';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'اجرا در یک سرویس';

  @override
  String environmentExitCode(int code) {
    return 'کد خروج $code';
  }

  @override
  String get environmentInputNeeded => 'این باید روی سرور تنظیم شود';

  @override
  String get environmentKindApp => 'برنامه';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'فرایند';

  @override
  String get environmentKindTask => 'وظیفه';

  @override
  String get environmentLaunch => 'راه‌اندازی برنامه';

  @override
  String get environmentLogsGone => 'این گزارش‌ها دیگر در دسترس نیستند.';

  @override
  String environmentLogsTab(String name) {
    return 'گزارش‌ها: $name';
  }

  @override
  String get environmentLogsWaiting => 'در انتظار خروجی';

  @override
  String get environmentMoreActions => 'کنش‌های بیشتر محیط';

  @override
  String get environmentNeedsRecreate =>
      'یک تغییر نیاز دارد این محیط دوباره ساخته شود.';

  @override
  String get environmentNoStack =>
      'فقط وظایف worktree را اجرا می‌کند، پس چیزی برای شروع نیست.';

  @override
  String get environmentOnTheServer => 'روی سرور';

  @override
  String get environmentOpenInBrowserVm => 'باز کردن در Browser (VM)';

  @override
  String get environmentOpenViewer => 'باز کردن نمایشگر';

  @override
  String get environmentPlacementRig => 'در ماشین مجازی';

  @override
  String get environmentPreviewTab => 'محیط';

  @override
  String get environmentRebuildRelaunch => 'ساخت و راه‌اندازی دوباره';

  @override
  String get environmentRecreate => 'ساخت دوباره';

  @override
  String environmentRecreateBody(String name) {
    return '$name نابود می‌شود و با همان گزینه‌ها دوباره شروع می‌شود. داده‌هایش از بین می‌رود.';
  }

  @override
  String get environmentRecreateTitle => 'این محیط دوباره ساخته شود؟';

  @override
  String environmentResetBody(String name) {
    return '$name به حالت پایه بازمی‌گردد. داده‌های ساخته‌شده پس از آن از بین می‌رود.';
  }

  @override
  String get environmentResetData => 'بازنشانی داده‌ها';

  @override
  String get environmentResetTitle => 'داده‌ها بازنشانی شوند؟';

  @override
  String get environmentRestart => 'راه‌اندازی مجدد';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count راه‌اندازی مجدد',
      one: '۱ راه‌اندازی مجدد',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'اجرا';

  @override
  String get environmentRunInTerminal => 'اجرا در ترمینال';

  @override
  String get environmentSectionTitle => 'محیط';

  @override
  String get environmentService => 'سرویس';

  @override
  String environmentServiceActions(String name) {
    return 'کنش‌های $name';
  }

  @override
  String get environmentStartTitle => 'شروع محیط';

  @override
  String get environmentStateCrashed => 'از کار افتاد';

  @override
  String get environmentStatusDegraded => 'تضعیف‌شده';

  @override
  String get environmentStatusDestroying => 'در حال نابودی';

  @override
  String get environmentStatusGone => 'از بین رفته';

  @override
  String get environmentStatusStopping => 'در حال توقف';

  @override
  String environmentStopDataLoss(String name) {
    return 'توقف $name داده‌هایش را از بین می‌برد و شروع آن‌ها را برنمی‌گرداند.';
  }

  @override
  String get environmentStopLoseData => 'توقف و از دست دادن داده‌ها';

  @override
  String get environmentStopTitle => 'این محیط متوقف شود؟';

  @override
  String get environmentTaskNeverRun => 'هنوز اجرا نشده';

  @override
  String get environmentsAddCheck => 'افزودن بررسی';

  @override
  String get environmentsAddOption => 'افزودن گزینه';

  @override
  String get environmentsAddRole => 'افزودن نقش';

  @override
  String get environmentsAdminOnly =>
      'فقط مدیران فضای کاری می‌توانند تعریف‌ها را تغییر دهند.';

  @override
  String get environmentsAfter => 'منتظر این اجزا بمان';

  @override
  String get environmentsAnchor => 'لنگر';

  @override
  String get environmentsAutoCreate => 'شروع خودکار';

  @override
  String get environmentsAutoCreateAll => 'در هر فضای واجد شرایط';

  @override
  String get environmentsAutoCreateOff => 'هرگز';

  @override
  String get environmentsAutoCreatePrs => 'در فضاهای پول‌ریکوئست';

  @override
  String get environmentsBlank => 'تعریف خالی';

  @override
  String get environmentsCheckFix => 'فرمان رفع';

  @override
  String get environmentsCheckHint => 'راهنما';

  @override
  String get environmentsCommandHelp =>
      'آرگومان‌ها با فاصله جدا می‌شوند. آرگومان دارای فاصله را در گیومه بگذارید.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جزء',
      one: '۱ جزء',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'ساخت ایمیج‌ها هنگام شروع';

  @override
  String get environmentsComposeFile => 'فایل compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'فایل compose خوانده نشد. نام سرویس‌ها را همچنان می‌توان در نمای JSON وارد کرد.';

  @override
  String get environmentsComposeServices => 'سرویس‌ها';

  @override
  String get environmentsComposeServicesHint =>
      'برای اجرای همهٔ سرویس‌ها، هیچ‌کدام را انتخاب نکنید.';

  @override
  String get environmentsConditionalArgs =>
      'این فرمان آرگومان‌های شرطی دارد. آن را در نمای JSON ویرایش کنید.';

  @override
  String get environmentsCwdPath => 'مسیر کاری';

  @override
  String get environmentsCwdRole => 'نقش کاری';

  @override
  String get environmentsDeleteBody =>
      'فضاها دیگر نمی‌توانند آن را شروع کنند. محیط‌های در حال اجرا تا زمان توقف ادامه می‌دهند.';

  @override
  String environmentsDeleteTitle(String name) {
    return '$name حذف شود؟';
  }

  @override
  String get environmentsDescription =>
      'هر فضا چه چیزی را می‌تواند شروع کند و worktreeهای آن چه وظایفی را اجرا می‌کنند.';

  @override
  String get environmentsDraftFromRepo => 'پیش‌نویس از مخزن';

  @override
  String get environmentsEmpty => 'هنوز تعریفی وجود ندارد';

  @override
  String get environmentsEnabledWhen => 'فعال وقتی که';

  @override
  String get environmentsEndpointRole => 'نقش نقطهٔ پایانی';

  @override
  String get environmentsFollowPrHead => 'دنبال کردن head پول‌ریکوئست';

  @override
  String get environmentsForkApproval => 'هر شروع به یک مدیر نیاز دارد';

  @override
  String get environmentsForkDeny => 'رد شده';

  @override
  String get environmentsForkPrs => 'پول‌ریکوئست‌های فورک';

  @override
  String get environmentsForkRig => 'اجرا در ماشین مجازی';

  @override
  String get environmentsIdleStop => 'توقف پس از دقیقه‌های بیکاری';

  @override
  String get environmentsIsolateHome => 'دادن پوشهٔ خانگی خصوصی به برنامه';

  @override
  String get environmentsIssues => 'پیش از ذخیره این‌ها را رفع کنید';

  @override
  String environmentsJsonInvalid(String error) {
    return 'JSON نامعتبر: $error';
  }

  @override
  String get environmentsKeepsData => 'هنگام توقف داده‌هایش را نگه می‌دارد';

  @override
  String get environmentsLinkConfirm => 'پیوند و تأیید';

  @override
  String get environmentsLinkFile => 'پیوند فایل مخزن';

  @override
  String get environmentsLinkHelp =>
      'فقط از شاخهٔ پیش‌فرض خوانده می‌شود و فقط پس از تأیید اجرا می‌شود.';

  @override
  String get environmentsLinkPath => 'مسیر';

  @override
  String get environmentsMaxRunning => 'اجرای هم‌زمان';

  @override
  String get environmentsNamingProject => 'پروژه';

  @override
  String get environmentsNamingTemplate => 'الگوی نام';

  @override
  String get environmentsNew => 'تعریف جدید';

  @override
  String get environmentsNewDefinitionName => 'محیط جدید';

  @override
  String get environmentsNoChecks => 'این تعریف بررسی ندارد.';

  @override
  String get environmentsNoRuns => 'هنوز اجرای آزمایشی وجود ندارد';

  @override
  String get environmentsOnChange => 'مسیرهای تحت نظر';

  @override
  String get environmentsOptionBool => 'بله یا خیر';

  @override
  String get environmentsOptionEnum => 'یکی از';

  @override
  String get environmentsOptionMulti => 'چندتا از';

  @override
  String get environmentsOptionValues => 'مقادیر';

  @override
  String get environmentsPlacement => 'جایگذاری';

  @override
  String get environmentsPlacementHost => 'روی میزبان';

  @override
  String get environmentsPlacementRig => 'در ماشین مجازی';

  @override
  String get environmentsPrepareTask => 'وظیفهٔ آماده‌سازی';

  @override
  String get environmentsPrimaryEndpoint => 'نقطهٔ پایانی اصلی';

  @override
  String get environmentsReadyHttp => 'آماده وقتی این URL پاسخ دهد';

  @override
  String get environmentsRestartAlways => 'همیشه';

  @override
  String get environmentsRestartNever => 'هرگز';

  @override
  String get environmentsRestartOn => 'راه‌اندازی مجدد با تغییر این مسیرها';

  @override
  String get environmentsRestartOnFailure => 'هنگام خرابی';

  @override
  String get environmentsRestartPolicy => 'راه‌اندازی مجدد';

  @override
  String get environmentsRigTtl => 'طول عمر ماشین مجازی به ساعت';

  @override
  String get environmentsRunChecks => 'اجرای دوباره';

  @override
  String get environmentsRunTest => 'اجرای آزمایش';

  @override
  String get environmentsSaved => 'تعریف ذخیره شد';

  @override
  String get environmentsSectionComponents => 'اجزا';

  @override
  String get environmentsSectionOptions => 'گزینه‌های شروع';

  @override
  String get environmentsSectionSeedFiles => 'فایل‌های اولیه';

  @override
  String get environmentsSectionVariables => 'متغیرها';

  @override
  String get environmentsSeedHelp =>
      'هر خط یک مسیر، از checkout ثبت‌شده کپی می‌شود. پول‌ریکوئست‌های فورک هرگز این‌ها را دریافت نمی‌کنند.';

  @override
  String get environmentsShellHelp =>
      'جای‌نگهدارها اینجا گسترش نمی‌یابند. به جای آن متغیرهای CC_ENV_* را بخوانید.';

  @override
  String get environmentsSourceApprove => 'تأیید این نسخه';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path با نسخهٔ تأییدشده مطابقت دارد.';
  }

  @override
  String get environmentsSourceNotice =>
      'نسخهٔ تأییدشده تا زمانی که این را تأیید کنید اجرا می‌شود.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'منبع';

  @override
  String get environmentsTestHelp =>
      'یک محیط یک‌بارمصرف را از ابتدا تا انتها اجرا می‌کند: بررسی، شروع، انتظار برای آماده‌شدن، نابودی.';

  @override
  String get environmentsTestSaveFirst => 'ابتدا تعریف را ذخیره کنید.';

  @override
  String get environmentsTimeoutSeconds => 'مهلت به ثانیه';

  @override
  String get environmentsTitle => 'محیط‌ها';

  @override
  String get environmentsTriggerArchive => 'پیش از حذف worktree';

  @override
  String get environmentsTriggerChange => 'وقتی مسیرهای تحت نظر تغییر کنند';

  @override
  String get environmentsTriggerCreate => 'یک بار برای هر محیط';

  @override
  String get environmentsTriggerManual => 'بر اساس درخواست';

  @override
  String get environmentsTriggerProvision => 'هنگام ساخت worktree';

  @override
  String get environmentsTriggerStart => 'در هر شروع';

  @override
  String get environmentsTriggers => 'زمان اجرا';

  @override
  String get environmentsUnreadable =>
      'این کلاینت نمی‌تواند این تعریف را بخواند.';

  @override
  String get environmentsUpdateAvailable => 'به‌روزرسانی موجود است';

  @override
  String get environmentsUseShell => 'استفاده از فرمان شل';

  @override
  String get environmentsUseSourceWarning =>
      'ابزار در این حالت روی checkout خودتان اجرا می‌شود. آن را فقط‌خواندنی در نظر بگیرید.';

  @override
  String get environmentsWhenMissing => 'وقتی فضایی آن را ندارد';

  @override
  String get environmentsWhenMissingAdd => 'افزودن به فضا';

  @override
  String get environmentsWhenMissingSkip => 'رد کردن';

  @override
  String get environmentsWhenMissingSource => 'استفاده از checkout ثبت‌شده';

  @override
  String get environmentsUnsupported => 'این سرور از محیط‌ها پشتیبانی نمی‌کند.';

  @override
  String get environmentViewerUnavailable =>
      'نمایشگری نیست: سرور نمی‌تواند این پنجره را ضبط کند. ضبط صفحه را برای Control Center روی سرور مجاز کنید.';

  @override
  String get environmentHealthHealthy => 'سالم';

  @override
  String get environmentHealthUnhealthy => 'ناسالم';

  @override
  String get environmentTerminalStale =>
      'این ترمینال پیش از شروع محیط باز شده و متغیرهای آن را ندارد.';

  @override
  String get environmentTerminalFresh => 'باز کردن ترمینال تازه';

  @override
  String get environmentsShellStays =>
      'اسکریپت چندخطی همچنان فرمان شل می‌ماند: خط‌ها ساختار آن هستند.';

  @override
  String get environmentsOverrides => 'بازنویسی‌های فضای کاری';

  @override
  String get environmentsOverridesHelp =>
      'تنظیمات خود فایل اینجا فقط‌خواندنی است. نقش‌هایش را به مخزن‌های این فضای کاری متصل کنید یا هر فیلدی را با JSON بازنویسی کنید.';

  @override
  String get environmentsReposHelp =>
      'مخزن‌هایی که این محیط استفاده می‌کند، هرکدام متصل به یک نقش.';

  @override
  String get environmentsComponentsHelp =>
      'آنچه محیط اجرا می‌کند، به ترتیب شروع.';

  @override
  String get environmentsOptionsHelp =>
      'گزینه‌هایی که هنگام شروع محیط ارائه می‌شوند.';

  @override
  String get environmentsVariablesHelp =>
      'روی وظایف، پردازش‌ها، برنامه‌ها و ترمینال‌های فضا تنظیم می‌شوند.';

  @override
  String get environmentsChecksHelp =>
      'آنچه میزبان برای اجرای این محیط نیاز دارد.';

  @override
  String get environmentsIdleStopHelp => 'مقدار 0 هرگز آن را متوقف نمی‌کند.';

  @override
  String get environmentsAnchorHelp =>
      'فضایی که این مخزن را دارد می‌تواند محیط را شروع کند.';

  @override
  String get environmentsRequiredHelp => 'محیط بدون آن اجرا نمی‌شود.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'همگام‌سازی و تازه‌سازی هنگام جابه‌جایی head پول‌ریکوئست.';

  @override
  String get environmentsRecordNeedsFix => 'نیاز به اصلاح دارد';

  @override
  String get environmentsCheckFile => 'فایل';

  @override
  String get environmentsDiscardBody =>
      'ویرایش‌های شما در این تعریف از بین می‌رود.';

  @override
  String get environmentsWorktreeRuns => 'اجراهای وظایف worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'هنوز هیچ وظیفهٔ worktree اجرا نشده است.';

  @override
  String get environmentsLinkRoles => 'نقش‌های این فایل';

  @override
  String get environmentsLinkNoFile =>
      'خواندن فایل از مخزن ممکن نشد. نقش‌ها را پس از پیوند می‌توان متصل کرد.';

  @override
  String get guardrailClassHostExecution => 'اجرای فرمان روی میزبان';

  @override
  String get guardrailClassControlPlaneWrite => 'تغییر فضاها، گفتگوها و اجراها';

  @override
  String get guardrailClassControlPlaneDelete =>
      'حذف فضاها، پایپ‌لاین‌ها و اجراها';

  @override
  String get guardrailClassAutomationChange =>
      'تغییر پایپ‌لاین‌ها، محرک‌ها و زمان‌بندی‌ها';

  @override
  String get guardrailClassRunStart =>
      'شروع اجراها در فضاها و پایپ‌لاین‌های دیگر';

  @override
  String get guardrailAlwaysAsks => 'همیشه از یک نفر می‌پرسد';

  @override
  String get environmentUrls => 'نشانی‌های URL';

  @override
  String get environmentScripts => 'اسکریپت‌ها';

  @override
  String get environmentNoneForSpace => 'این فضا محیطی ندارد';

  @override
  String get environmentNoneForPr => 'این درخواست ادغام محیطی ندارد';

  @override
  String get environmentSetupBody =>
      'محیط، سرویس‌ها، اسکریپت‌ها و نشانی‌های یک مخزن را برای یک فضا اجرا می‌کند. یک بار آن را راه‌اندازی کنید تا هر فضای آن مخزن بتواند آن را اجرا کند.';

  @override
  String get environmentSetUp => 'راه‌اندازی محیط';

  @override
  String get environmentEditDefinition => 'ویرایش تعریف';

  @override
  String get environmentOpenPanel => 'باز کردن محیط';

  @override
  String get environmentStatusBlocked => 'نیاز به اقدام';

  @override
  String get environmentStateInTerminal => 'در ترمینال';

  @override
  String get environmentWaitingInTerminal => 'منتظر شما در ترمینال';

  @override
  String get environmentOpenTerminal => 'باز کردن ترمینال';

  @override
  String get environmentSignInNeeded => 'لازم است دوباره وارد شوید';

  @override
  String get environmentDependencyNeeded =>
      'یکی از موارد موردنیاز در دسترس نیست';

  @override
  String get environmentStartTerminalDone =>
      'اینجا انجام شد. محیط هنوز در حال راه‌اندازی است';

  @override
  String get environmentContinueInTerminal => 'ادامه در ترمینال';

  @override
  String get environmentStartTerminalHint =>
      'ابزار برای گذرواژه یا یک پرسش به شما در ترمینال نیاز دارد. پس از پایان، راه‌اندازی ادامه می‌یابد.';

  @override
  String get environmentStartTerminalReason =>
      'این ترمینال باز شد چون راه‌اندازی به شما نیاز دارد';

  @override
  String get environmentStartTerminalTab => 'راه‌اندازی محیط';

  @override
  String get environmentsNothingRunning =>
      'هیچ چیزی از این تعریف در حال اجرا نیست.';

  @override
  String get searchPoliciesHint => 'جستجوی سیاست‌ها...';

  @override
  String get noPoliciesMatch => 'هیچ سیاستی با جستجوی شما مطابقت ندارد';

  @override
  String get memoryPolicyActive => 'فعال';

  @override
  String get memoryFactType => 'نوع';

  @override
  String get memoryTimesRecalled => 'دفعات بازیابی';

  @override
  String get memorySourceFacts => 'واقعیت‌های منبع';

  @override
  String get spaceSetupLogs => 'گزارش‌های راه‌اندازی';

  @override
  String get claudeCompactionTitle => 'فشرده‌سازی';

  @override
  String get claudeCompactionDescription =>
      'اینکه Claude Code چگونه گفتگوهای طولانی را در پنجرهٔ زمینه نگه می‌دارد.';

  @override
  String get claudeAutoCompactLabel => 'فشرده‌سازی خودکار پس از';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'توکن، از $min تا $max. برای استفاده از مقدار پیش‌فرض Claude Code خالی بگذارید.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'عددی از $min تا $max وارد کنید.';
  }

  @override
  String get claudeIdleCompactLabel => 'فشرده‌سازی گفتگوهای بیکار';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'گفتگوی بالای $threshold توکن را درست پیش از پایان اعتبار حافظهٔ نهان پرامپت فشرده می‌کند تا بازگشت به آن هزینهٔ کمتری داشته باشد. هر فشرده‌سازی از طرح شما مصرف می‌کند.';
  }

  @override
  String get claudeCompactionSaveFailed => 'این تنظیم ذخیره نشد.';

  @override
  String get navDesktopApp => 'برنامهٔ دسکتاپ';

  @override
  String get desktopAppSettingsSubtitle =>
      'نماد سینی سیستم، بستن پنجره و باز شدن هنگام ورود.';

  @override
  String get desktopSectionMenuBar => 'نوار منو';

  @override
  String get desktopSectionTray => 'سینی سیستم';

  @override
  String get desktopTrayTitleMac => 'نمایش در نوار منو';

  @override
  String get desktopTrayTitle => 'نمایش در سینی سیستم';

  @override
  String get desktopTraySubtitle =>
      'وضعیت، کارهای منتظر شما، فضاهایتان و مصرف طرح، با یک کلیک.';

  @override
  String get desktopTrayMissingTitle => 'سینی سیستم پیدا نشد';

  @override
  String get desktopTrayMissingBody =>
      'این میزکار نمادهای سینی سیستم را نشان نمی‌دهد. در GNOME افزونهٔ AppIndicator را نصب کنید، سپس Control Center را دوباره راه‌اندازی کنید.';

  @override
  String get desktopSectionClosing => 'بستن پنجره';

  @override
  String get desktopCloseTitle => 'هنگام بستن پنجره';

  @override
  String get desktopCloseKeepRunning => 'ادامه اجرا';

  @override
  String get desktopCloseQuit => 'خروج';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'عامل‌ها و اعلان‌ها به کار ادامه می‌دهند. پنجره را دوباره از Dock یا نوار منو باز کنید.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'عامل‌ها و اعلان‌ها به کار ادامه می‌دهند. پنجره را دوباره از نماد سینی سیستم باز کنید.';

  @override
  String get desktopCloseQuitSubtitle =>
      'با بستن پنجره از Control Center خارج می‌شوید. اعلان‌ها تا وقتی دوباره بازش کنید متوقف می‌مانند.';

  @override
  String get desktopCloseNeedsTray =>
      'نماد سینی سیستم را روشن کنید تا Control Center با پنجرهٔ بسته هم در حال اجرا بماند.';

  @override
  String get desktopSectionDictation => 'دیکته در هر جا';

  @override
  String get desktopDictationShortcutTitle => 'میان‌بر';

  @override
  String get desktopDictationShortcutSubtitle =>
      'در هر برنامه‌ای آن را فشار دهید تا دیکته شروع شود و دوباره فشار دهید تا متن در جایی که مکان‌نما قرار دارد درج شود.';

  @override
  String get desktopDictationRecord => 'ضبط میان‌بر';

  @override
  String get desktopDictationRecording => 'میان‌بری فشار دهید…';

  @override
  String get desktopDictationClear => 'حذف میان‌بر';

  @override
  String get desktopDictationInvalid =>
      'یک کلید تغییردهنده را با یک حرف، عدد یا کلید فاصله ترکیب کنید، یا از یک کلید تابعی استفاده کنید.';

  @override
  String get desktopDictationReserved =>
      'سیستم یا بیشتر برنامه‌ها از این ترکیب کلید استفاده می‌کنند. ترکیب دیگری انتخاب کنید.';

  @override
  String get desktopDictationUnsupported =>
      'این سیستم اجازه نمی‌دهد برنامه‌ها میان‌بر را نگه دارند وقتی برنامهٔ دیگری در جلو است.';

  @override
  String get desktopDictationPermissionTitle =>
      'اجازه دادن به Control Center برای تایپ کردن در برنامه‌های دیگر';

  @override
  String get desktopDictationPermissionBody =>
      'macOS پیش از آنکه یک برنامه بتواند در برنامهٔ دیگری تایپ کند، مجوز دسترس‌پذیری را می‌خواهد. بدون آن، متن دیکته‌شده کپی می‌شود و خودتان آن را جای‌گذاری می‌کنید.';

  @override
  String get desktopDictationPermissionAction => 'درخواست مجوز';

  @override
  String get desktopDictationCopyOnly =>
      'در این سیستم، متن دیکته‌شده در کلیپ‌بورد کپی می‌شود تا خودتان آن را جای‌گذاری کنید.';

  @override
  String get dictationHudInserted => 'درج شد';

  @override
  String get dictationHudCopied => 'کپی شد. هرجا لازم است جای‌گذاری کنید.';

  @override
  String get dictationHudNothingHeard => 'چیزی شنیده نشد';

  @override
  String get dictationHudCancel => 'لغو دیکته';

  @override
  String get dictationHudStop => 'توقف و درج';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut از قبل توسط برنامهٔ دیگری یا سیستم استفاده می‌شود. میان‌بر دیگری ضبط کنید.';
  }

  @override
  String get desktopSectionLogin => 'راه‌اندازی';

  @override
  String get desktopLoginTitle => 'باز شدن هنگام ورود';

  @override
  String get desktopLoginSubtitle =>
      'با ورود شما، Control Center اجرا می‌شود تا اعلان‌ها از همان ابتدا برسند.';

  @override
  String get desktopLoginUnsupported =>
      'این سیستم از باز شدن برنامه‌ها هنگام ورود پشتیبانی نمی‌کند.';

  @override
  String get desktopLoginNeedsApproval =>
      'Control Center را در موارد ورود (Login Items) مجاز کنید تا روشن شدن این گزینه کامل شود.';

  @override
  String get desktopLoginOpenLoginItems => 'باز کردن موارد ورود';

  @override
  String get desktopLoginRefused =>
      'سیستم این تغییر را نپذیرفت. شاید مدیر سیستم شما آن را مدیریت کند.';

  @override
  String get desktopLoginStartHiddenTitle => 'شروع در پس‌زمینه';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'هنگام ورود بدون پنجره باز می‌شود. آن را در Dock یا نوار منو پیدا کنید.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'هنگام ورود بدون پنجره باز می‌شود. آن را در سینی سیستم پیدا کنید.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'به نماد سینی سیستم نیاز دارد تا راهی برای باز کردن پنجره باشد.';

  @override
  String get closeToTrayPromptTitle => 'اجرای Control Center ادامه یابد؟';

  @override
  String get closeToTrayPromptBody =>
      'با پنجرهٔ بسته، عامل‌ها به کار ادامه می‌دهند و اعلان‌ها همچنان می‌رسند. آن را دوباره از نماد سینی سیستم باز کنید. می‌توانید این را در تنظیمات ← برنامهٔ دسکتاپ تغییر دهید.';

  @override
  String get closeToTrayPromptQuit => 'خروج';

  @override
  String get closeToTrayPromptKeepRunning => 'ادامه اجرا';

  @override
  String get trayStatusOffline => 'آفلاین';

  @override
  String get trayStatusReconnecting => 'در حال اتصال دوباره…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد منتظر شما',
      one: '1 مورد منتظر شما',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count در حال کار',
      one: '1 در حال کار',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'همه‌چیز آرام است';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پرسش',
      one: '1 پرسش',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تأییدیه در انتظار',
      one: '1 تأییدیه در انتظار',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'باز کردن Control Center';

  @override
  String get trayMenuSettings => 'تنظیمات…';

  @override
  String get trayMenuQuit => 'خروج از Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'برای انتخاب فضای کاری، Control Center را باز کنید.';

  @override
  String get trayPanelOpenApp => 'باز کردن Control Center';

  @override
  String get trayPanelSettings => 'تنظیمات برنامهٔ دسکتاپ';

  @override
  String get trayPanelNeedsYou => 'منتظر شما';

  @override
  String get trayPanelApprovals => 'تأییدیه‌ها';

  @override
  String get trayPanelSpaces => 'فضاها';

  @override
  String get trayPanelNoSpaces => 'هنوز فضایی نیست.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'همهٔ $count فضا',
      one: 'همهٔ فضاها',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'مصرف';

  @override
  String get trayPanelSwitchWorkspace => 'تغییر فضای کاری';

  @override
  String signInToProvider(String provider) {
    return 'ورود به $provider';
  }

  @override
  String get linearConnectAutomation => 'اتصال Linear برای خودکارسازی';

  @override
  String signInOpeningBrowser(String provider) {
    return 'در حال باز کردن $provider در مرورگر…';
  }

  @override
  String get signInFailedTitle => 'ورود کامل نشد';

  @override
  String get signInReopenPage => 'باز کردن دوبارهٔ صفحهٔ ورود';

  @override
  String get signInCodePrompt =>
      'در مرورگر خود تأیید کنید، سپس کدی را که نشان می‌دهد وارد کنید.';

  @override
  String get signInCodeMalformed =>
      'این شبیه کد ورود نیست. کدها ۸ حرف و رقم دارند.';

  @override
  String get signInCodeDeepLinkHint =>
      'اگر مرورگر پیشنهاد باز کردن Control Center را داد، اجازه دهید تا لازم نباشد کد را تایپ کنید.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'با حساب $account وارد $provider شدید';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'وارد $provider شدید';
  }

  @override
  String get signInErrorExpired => 'این ورود منقضی شد. دوباره شروع کنید.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'ورود به $provider لغو یا رد شد.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider مجوزهای کمتری از آنچه Control Center نیاز دارد داد. دوباره وارد شوید و همهٔ مجوزها را تأیید کنید.';
  }

  @override
  String get signInErrorInvalidCode =>
      'این کد با این ورود جور نیست. آن را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get signInErrorTooManyCodes =>
      'تعداد کدهای اشتباه بیش از حد است. ورود را دوباره شروع کنید.';

  @override
  String get signInErrorStaleRequest =>
      'این ورود دیگر باز نیست: لغو، استفاده یا جایگزین شده است. دوباره شروعش کنید.';

  @override
  String get signInErrorInvalidRequest =>
      'سرور نتوانست این درخواست ورود را بخواند. آن را دوباره شروع کنید.';

  @override
  String get signInErrorRateLimited =>
      'درخواست‌ها در حال حاضر زیادند. کمی صبر کنید و دوباره امتحان کنید.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider ورود را پذیرفت، اما سرور نتوانست آن را ذخیره کند. دوباره امتحان کنید.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider الان پاسخ نمی‌دهد. چند دقیقهٔ دیگر دوباره امتحان کنید.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider ورود را پذیرفت، اما سرور نتوانست آن را کامل کند. دوباره امتحان کنید.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'برنامهٔ $provider این سرور اشتباه تنظیم شده است. از مالک سرور بخواهید تنظیمات ← سرور ← ورود یکپارچه را بررسی کند.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'ورود شما به $provider منقضی شده است. دوباره وارد شوید تا به نام خودتان کار را ادامه دهید.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'برنامهٔ $provider جایی که لازم است نصب نیست. آن را نصب کنید و دوباره امتحان کنید.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'این فضای کاری Slack از قبل به سرور Control Center دیگری متصل است.';

  @override
  String get signInErrorNotAdmin =>
      'فقط یکی از مدیران یا مالکان فضای کاری Slack می‌تواند آن را برای اولین بار به Control Center وصل کند. از یکی از آن‌ها بخواهید برنامه را اضافه کند.';

  @override
  String signInErrorSuspended(String provider) {
    return 'برنامهٔ $provider معلق شده است. تعلیق را در $provider بردارید و دوباره امتحان کنید.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect این سرور را مسدود کرده است. با گردانندهٔ سرور Connect خود تماس بگیرید.';

  @override
  String get signInErrorUnknown =>
      'ورود به دلیلی ناموفق بود که سرور گزارش نکرد. دوباره امتحان کنید.';

  @override
  String get signInPhishingTitle => 'این ورود از اینجا شروع نشده';

  @override
  String get signInPhishingBody =>
      'این ورود از این برنامه شروع نشده است. اگر کسی این پیوند را برایتان فرستاده، ادامه ندهید.';

  @override
  String get signInPhishingDetail =>
      'چیزی ارسال نشد. کامل کردن ورودی که شخص دیگری شروع کرده، حساب شما را به سرور او وصل می‌کرد.';

  @override
  String signInRequiredTitle(String provider) {
    return 'ورود به $provider لازم است';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'این کار به نام شما در $provider اجرا می‌شود و شما وارد نشده‌اید. وارد شوید و دوباره امتحان کنید.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'وارد $provider نشده‌اید. هر کاری اینجا انجام دهید به نام شما اجرا می‌شود، پس اول وارد شوید.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'ورود به $provider هنوز روی این سرور تنظیم نشده است.';
  }

  @override
  String get githubInstallations => 'نصب‌های برنامهٔ GitHub';

  @override
  String get githubInstallationsDescription =>
      'جاهایی که برنامهٔ GitHub نصب شده، در میان حساب‌هایی که مخازن این فضای کاری به آن‌ها تعلق دارند.';

  @override
  String get githubInstallationsEmpty =>
      'برنامهٔ GitHub روی هیچ حسابی که مخازن این فضای کاری به آن تعلق دارند نصب نشده است.';

  @override
  String get githubInstallApp => 'نصب برنامهٔ GitHub';

  @override
  String get githubInstallationSuspended => 'معلق';

  @override
  String get linearAutomationTitle => 'خودکارسازی Linear';

  @override
  String get linearAutomationHint =>
      'به عامل‌ها و پایپ‌لاین‌های این فضای کاری اجازه می‌دهد در Linear به‌عنوان برنامه عمل کنند، نه به‌عنوان یک شخص. مدیران فضای کاری آن را وصل می‌کنند.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'متصل به $account';
  }

  @override
  String get connectModeHosted => 'استفاده از برنامه‌های Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'ورودها از طریق Control Center Connect انجام می‌شوند. Connect هر ورود را طوری مُهر می‌کند که فقط این سرور بتواند بازش کند، توکن‌های GitHub محدود به یک مخزن صادر می‌کند، هیچ کلید مخزنی نگه نمی‌دارد و هرگز کد منبع شما را دریافت نمی‌کند.';

  @override
  String get connectModeOwn => 'استفاده از برنامه‌های خودم';

  @override
  String get connectModeOwnHint =>
      'برنامه‌های GitHub، Google و Linear را خودتان در تنظیمات ← سرور ← ورود یکپارچه ثبت کنید و برنامهٔ Slack هر فضای کاری را در فضای کاری ← یکپارچه‌سازی‌ها وصل کنید؛ جایی که فضای کاری می‌تواند برنامه‌های خودش یا Connect را انتخاب کند. «ایجاد برنامهٔ GitHub من» GitHub را در یک مرحله تنظیم می‌کند.';

  @override
  String get connectModeCustom => 'استفاده از سرور Connect سفارشی';

  @override
  String get connectModeCustomHint =>
      'سازمان شما سرور Connect خودش را اجرا می‌کند. ورودها به‌جای سرور Control Center به آنجا می‌روند.';

  @override
  String get connectModeUnset => 'هنوز تنظیم نشده';

  @override
  String get connectCustomUrlLabel => 'نشانی URL سرور Connect';

  @override
  String get connectCustomUrlInvalid =>
      'یک نشانی HTTPS وارد کنید، مثل https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      '⁨HTTP⁩ ساده فقط به Connect روی همین دستگاه می‌رسد. برای هر چیزی روی شبکه از ⁨HTTPS⁩ استفاده کنید.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'برنامه‌های میزبانی‌شدهٔ Control Center هنوز در این نسخه در دسترس نیستند. از برنامه‌های خودتان یا یک سرور Connect سفارشی استفاده کنید.';

  @override
  String get connectErrorSignature =>
      'پیکربندی Connect در بررسی امضا رد شد. ورود از طریق Connect تا تأیید دوباره متوقف است.';

  @override
  String get connectErrorRollback =>
      'Connect پیکربندی قدیمی‌تری از آنچه این سرور قبلاً دیده بود ارائه داد، پس رد شد. ورود از طریق Connect متوقف است.';

  @override
  String get connectErrorUnreachable =>
      'این سرور الان به Connect دسترسی ندارد. ورودهایی که از آن استفاده می‌کنند تا برگشتنش ناموفق خواهند بود.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect شناسهٔ نصب این سرور را مسدود کرده است. با گردانندهٔ سرور Connect خود تماس بگیرید.';

  @override
  String get connectErrorPinsChanged => 'برنامه‌های Connect تغییر کرده‌اند';

  @override
  String get connectErrorProtocol =>
      'Connect به شکلی پاسخ داد که این سرور نمی‌فهمد. سرور را به‌روز کنید یا نشانی URL ‏Connect را بررسی کنید.';

  @override
  String get connectErrorUnknown =>
      'Connect مشکلی گزارش کرد بی‌آنکه توضیح دهد. برای تلاش دوباره یک آزمون اجرا کنید.';

  @override
  String get connectPinsConfirmHint =>
      'سرور Connect شما اکنون برنامه‌های GitHub، Google، Linear یا Slack دیگری را معرفی می‌کند، نه آن‌هایی که این سرور در نخستین استفاده ثبت کرد. فقط اگر گرداننده‌اش از قبل به شما خبر داده به آن‌ها اعتماد کنید.';

  @override
  String get connectConfirmPins => 'اعتماد به برنامه‌های تازه';

  @override
  String get connectStale =>
      'پیکربندی در حال استفاده قدیمی‌تر از حد انتظار است. برای تازه کردنش یک آزمون اجرا کنید.';

  @override
  String get connectLaneSourceOwn => 'برنامهٔ خودتان';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'خاموش';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'اینکه این سرور برای GitHub، Google Calendar، Linear، Slack و جست‌وجوی GIF از برنامه‌های چه کسی استفاده می‌کند.';

  @override
  String get connectFactMode => 'برنامه‌های ورود';

  @override
  String get connectHealthDown => 'کار نمی‌کند';

  @override
  String get connectLocked =>
      'این را CC_CONNECT_URL در محیط این سرور تعیین می‌کند. آن را همانجا تغییر دهید و سرور را دوباره راه‌اندازی کنید.';

  @override
  String get connectLanesTitle => 'هر ورود کجا اجرا می‌شود';

  @override
  String get connectLanesDescription =>
      'برنامهٔ خودتان برای ارائه‌دهنده‌اش همیشه بر Connect مقدم است.';

  @override
  String get connectServerGroup => 'این سرور';

  @override
  String get connectInstallId => 'شناسهٔ نصب';

  @override
  String get connectInstallIdHint =>
      'این سرور را به Connect معرفی می‌کند. آن را به مالک سازمان یا گردانندهٔ Connect که درخواستش را می‌کند بدهید.';

  @override
  String get connectInstallIdEmpty =>
      'اولین باری که این سرور از Connect استفاده کند تخصیص می‌یابد.';

  @override
  String get connectTestOk => 'Connect کار می‌کند.';

  @override
  String get connectRotateKey => 'چرخش کلید';

  @override
  String get connectRotateKeyTitle => 'کلید Connect این سرور چرخانده شود؟';

  @override
  String get connectRotateKeyBody =>
      'این سرور کلید و شناسهٔ نصب تازه می‌گیرد و شناسهٔ قدیمی در Connect بازنشسته می‌شود: ورودهایی که با آن امضا شده‌اند و کلید قدیمی در آنجا از کار می‌افتند، پس همه‌ای که از طریق Connect وارد شده‌اند دوباره باید وارد شوند. توکن‌هایی که قبلاً داده شده‌اند تا وقتی منقضی شوند کار می‌کنند. ورودهای از طریق برنامه‌های خودتان تحت تأثیر قرار نمی‌گیرند. اگر Connect در دسترس نباشد، چیزی تغییر نمی‌کند و می‌توانید دوباره امتحان کنید.';

  @override
  String get connectRotateKeyDone =>
      'کلید چرخانده شد. همهٔ کسانی که از طریق Connect وارد شده بودند باید دوباره وارد شوند.';

  @override
  String get connectCliLabel => 'از ترمینال';

  @override
  String get onboardingStepSignIn => 'ورود';

  @override
  String get onboardingStepTickets => 'تیکت‌ها';

  @override
  String get onboardingTicketsTitle => 'تیکت‌هایتان کجا نگهداری می‌شوند؟';

  @override
  String get onboardingTicketsSubtitle =>
      'تیکت‌ها را در Control Center نگه دارید، یا روی تیکت‌هایی کار کنید که تیمتان از قبل در Linear دارد. با Linear، وارد حساب خود شوید تا کارهایی که آنجا انجام می‌دهید به نام خودتان انجام شود. می‌توانید این را بعداً در تنظیمات → فضای کاری → یکپارچه‌سازی‌ها تغییر دهید.';

  @override
  String get onboardingConnectTitle => 'انتخاب کنید افراد چگونه وارد شوند';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center از طریق برنامه‌هایی که نزد هر ارائه‌دهنده ثبت شده‌اند با GitHub، Google Calendar، Linear، Slack و جست‌وجوی GIF کار می‌کند. انتخاب کنید این سرور از برنامه‌های چه کسی استفاده کند. بعداً می‌توانید آن را در تنظیمات ← سرور ← ورود یکپارچه تغییر دهید.';

  @override
  String get onboardingConnectOwnNext =>
      'همین حالا یک برنامهٔ GitHub برای این سرور بسازید، یا بعداً برنامه‌هایتان را در تنظیمات ← سرور ← ورود یکپارچه اضافه کنید.';

  @override
  String get providerServiceApiKey => 'کلید API سرویس';

  @override
  String get providerAppPartial => 'راه‌اندازی کامل نشده';

  @override
  String providerAppMissingFields(String fields) {
    return 'هنوز کم است: $fields. تا همهٔ فیلدها پر نشوند، ورودهای این ارائه‌دهنده به‌جای عبور از Connect رد می‌شوند.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'شناسهٔ کلاینت اعضا را وارد می‌کند. کلید API سرویس به این سرور اجازه می‌دهد خودش در Linear بخواند و بنویسد.';

  @override
  String get providerCallbackUrls => 'نشانی‌های URL بازگشت';

  @override
  String get providerCallbackUrlHint =>
      'آن را دقیقاً همان‌طور که نمایش داده شده نزد ارائه‌دهنده ثبت کنید.';

  @override
  String get providerAppCreateGitHubTitle => 'ساخت برنامهٔ GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub برنامه‌ای با مجوزها و نشانی بازگشت درست ثبت می‌کند و سپس اطلاعات ورود آن را به این سرور تحویل می‌دهد. چیزی برای کپی دستی نیست.';

  @override
  String get providerAppCreateGitHub => 'ساخت برنامهٔ GitHub من';

  @override
  String get providerAppCreateGitHubOrg => 'سازمان (اختیاری)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'خالی بگذارید تا برنامه زیر حساب GitHub خودتان ساخته شود. ساختن آن زیر یک سازمان به مالک همان سازمان نیاز دارد.';

  @override
  String get providerAppSignInReady => 'افراد می‌توانند وارد شوند.';

  @override
  String get chatLinkWaiting => 'در انتظار پیام مستقیم شما…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'آیا این حساب ⁨$provider⁩ شماست؟';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'این حساب کد شما را برای ربات فرستاده است. فقط اگر مال شماست تأیید کنید: پس از پیوند، هرچه در ⁨$provider⁩ بفرستد در این فضای کاری به‌جای شما عمل می‌کند.';
  }

  @override
  String get chatLinkDecline => 'رد کردن';

  @override
  String chatLinkDeclined(String provider) {
    return 'چیزی پیوند نشد. اگر هنوز می‌خواهید حساب ⁨$provider⁩ خود را پیوند دهید، یک کد تازه بگیرید.';
  }

  @override
  String get chatLinkNewCode => 'گرفتن کد تازه';

  @override
  String signInAddControlCenter(String provider) {
    return 'افزودن Control Center به ⁨$provider⁩';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center به ⁨$workspace⁩ افزوده شد';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'برنامهٔ مشترک Control Center را در فضای کاری ⁨$provider⁩ شما نصب می‌کند. نه برنامه‌ای باید ساخت و نه توکنی باید چسباند.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'افزودن به ⁨$provider⁩';
  }

  @override
  String get chatSharedAppConnected =>
      'روی برنامهٔ مشترک Control Center اجرا می‌شود، پس اینجا توکن یا تنظیمات رباتی برای مدیریت وجود ندارد.';

  @override
  String get chatTicketDraftsTitle => 'پیش‌نویس‌های تیکت از گفتگو';

  @override
  String get chatTicketDraftsDescription =>
      'پیش‌نویس فقط وقتی به تیکتی در بک‌لاگ تبدیل می‌شود که اینجا بسازیدش. پیش‌نویس‌های رهاشده پس از یک روز حذف می‌شوند.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'از ⁨$provider⁩';
  }

  @override
  String get chatTicketDraftCreate => 'ساخت تیکت';

  @override
  String chatTicketDraftCreated(String key) {
    return '⁨$key⁩ ساخته شد';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'هنوز کامل نیست: $fields. تا وقتی همهٔ فیلدها تنظیم نشده‌اند، این ارائه‌دهنده در این فضای کاری خاموش است و به برنامهٔ این سرور برنمی‌گردد.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'با تغییر برنامه، همهٔ اعضای این فضای کاری خارج می‌شوند. آن‌ها با برنامهٔ جدید دوباره وارد می‌شوند.';

  @override
  String get workspaceProviderAppKlipyKey => 'کلید برنامه';

  @override
  String get workspaceProviderAppKlipyHint =>
      'جست‌وجوی GIF در این فضای کاری از این کلید استفاده می‌کند.';

  @override
  String get settingsWorkspaceIntegrations => 'یکپارچه‌سازی‌ها';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'میزبانی کد، تیکت‌ها، تقویم، گفتگو و جست‌وجوی GIF در این فضای کاری، و اینکه ورود از طریق کدام برنامه‌ها انجام می‌شود.';

  @override
  String get workspaceConnectDescription =>
      'این فضای کاری برای GitHub، Google Calendar، Linear، Slack و جست‌وجوی GIF از کدام برنامه‌ها استفاده کند. مگر اینکه مدیری چیز دیگری انتخاب کند، از این سرور پیروی می‌کند.';

  @override
  String get workspaceConnectModeInherit => 'مانند این سرور';

  @override
  String get workspaceConnectInheritHosted =>
      'این سرور از برنامه‌های Control Center استفاده می‌کند.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'این سرور از سرور Connect در $url استفاده می‌کند.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'این سرور از برنامه‌های خودش استفاده می‌کند.';

  @override
  String get workspaceConnectInheritUnset =>
      'مالک این سرور هنوز انتخاب نکرده است، بنابراین برنامه‌های خود سرور اعمال می‌شوند.';

  @override
  String get workspaceConnectOwnHint =>
      'فقط برنامه‌های این فضای کاری استفاده می‌شوند. هر کدام را در پایین کنار ارائه‌دهنده‌اش اضافه کنید. ارائه‌دهنده‌ای که برنامه ندارد اینجا خاموش است؛ برنامه‌های این سرور یا Connect به‌جای آن استفاده نمی‌شوند.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'فقط HTTPS. نشانی‌های شبکهٔ خصوصی یا محلی رد می‌شوند.';

  @override
  String get workspaceConnectLocked =>
      'متغیر CC_CONNECT_URL در محیط این سرور مشخص می‌کند ورود به کجا فرستاده شود، بنابراین این فضای کاری نمی‌تواند Connect جداگانه انتخاب کند. می‌تواند از این سرور پیروی کند یا از برنامه‌های خودش استفاده کند.';

  @override
  String get workspaceConnectSwitchTitle =>
      'برنامه‌های ورود این فضای کاری عوض شود؟';

  @override
  String get workspaceConnectSwitchBody =>
      'همه اعضای این فضای کاری باید دوباره از طریق برنامه‌های جدید وارد GitHub، Linear و Google Calendar شوند. ورودهایی که با برنامه‌های فعلی انجام شده‌اند اینجا دیگر کار نمی‌کنند.';

  @override
  String get workspaceConnectSwitchAction => 'تعویض برنامه‌ها';

  @override
  String get workspaceConnectLanesDescription =>
      'از انتخاب بالا پیروی می‌کند. هیچ ارائه‌دهنده‌ای هرگز به برنامهٔ دیگری برنمی‌گردد.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'برنامهٔ فضای کاری';

  @override
  String get workspaceConnectLaneServerOwn => 'برنامهٔ سرور';

  @override
  String get workspaceGitHubAppTitle => 'برنامهٔ GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'برنامهٔ اختصاصی این فضای کاری از طرف مخازنش عمل می‌کند و اعضا را وارد می‌کند. هرگز به برنامهٔ این سرور یا Connect برنمی‌گردد.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'این فضای کاری از برنامهٔ GitHub که برنامه‌های ورودش فراهم می‌کنند استفاده می‌کند. آن را روی حساب‌هایی نصب کنید که مخازنتان به آن‌ها تعلق دارد.';

  @override
  String get workspaceGitHubAppActingTitle => 'از طرف این فضای کاری عمل می‌کند';

  @override
  String get workspaceGitHubAppActingDescription =>
      'ربات برنامه در مخازن این فضای کاری روی درخواست‌های pull نظر می‌گذارد، بررسی می‌کند و نظرسنجی انجام می‌دهد.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'برنامهٔ $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'ورودها و درخواست‌های $provider در این فضای کاری فقط از این برنامه استفاده می‌کنند.';
  }

  @override
  String get workspaceGifsTitle => 'GIFها';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'جست‌وجوی GIF از کلید Klipy این فضای کاری استفاده می‌کند.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'جست‌وجوی GIF از کلید Klipy این سرور استفاده می‌کند.';

  @override
  String get workspaceGifsSourceConnect =>
      'جست‌وجوی GIF از طریق Control Center Connect انجام می‌شود.';

  @override
  String get workspaceGifsSourceOff =>
      'جست‌وجوی GIF در این فضای کاری خاموش است.';

  @override
  String openOnForge(String forge) {
    return 'باز کردن در $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'نمایش $count فایل نخست. $forge بقیه را فهرست نمی‌کند.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'برای بارگیری درخواست‌های ادغام، یک میزبان کد وصل کنید';

  @override
  String get connectForgeHint =>
      'GitHub، GitLab یا Bitbucket را در تنظیمات ← شما ← نمایه وصل کنید';

  @override
  String get addForgeRepoPrompt =>
      'برای دیدن درخواست‌های ادغام، دست‌کم یک مخزن در GitHub، GitLab یا Bitbucket اضافه کنید';

  @override
  String get composePrNoForgeRepo => 'هیچ مخزن میزبانی‌شده‌ای انتخاب نشده است';

  @override
  String get composePrNoForgeRepoHint =>
      'برای باز کردن درخواست ادغام، فضای کاری‌ای با مخزنی در GitHub، GitLab یا Bitbucket انتخاب کنید.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'برای باز کردن درخواست ادغام در این مخزن، $forge را وصل کنید';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'ورود شما به $provider با حساب $account منقضی شده است. دوباره وارد شوید.';
  }

  @override
  String get connectionPaused =>
      'متوقف شده: سرویس ورود این فضای کاری تغییر کرده است';

  @override
  String connectionUnreachable(String provider) {
    return 'اکنون دسترسی به $provider ممکن نیست. در حال تلاش دوباره.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'ورود شما حفظ می‌شود و با بازگشت سرویس دوباره کار می‌کند. مدیر فضای کاری می‌تواند تنظیمات ورود را در یکپارچه‌سازی‌ها بررسی کند.';

  @override
  String get signInErrorAttemptUnknown =>
      'سرور دوباره راه‌اندازی شد. ورود را از نو شروع کنید.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'ورود با $provider برای این فضای کاری تنظیم نشده است.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'ورود با $provider نادرست تنظیم شده است: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'این فضای کاری از برنامه‌های خودش استفاده می‌کند، اما برنامهٔ $provider ندارد.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'این نسخه نمی‌تواند Control Center Connect را تأیید کند، بنابراین ورود با $provider خاموش است.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'سرویس ورود این فضای کاری هویت خود را تغییر داده است. یک مدیر باید آن را تأیید کند.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'اکنون دسترسی به سرویس ورود این فضای کاری ممکن نیست.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'نشانی سرویس ورود این فضای کاری وجود ندارد یا نامعتبر است.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'گردانندهٔ سرور سرویس ورود را ثابت کرده است، بنابراین انتخاب این فضای کاری اعمال نمی‌شود.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'سرویس ورود این فضای کاری $provider را ارائه نمی‌دهد.';
  }

  @override
  String get signInOpenIntegrations => 'باز کردن یکپارچه‌سازی‌ها';

  @override
  String get signInOpenServerSettings => 'باز کردن تنظیمات ورود';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'این کار به نام شما در $provider اجرا می‌شود و هنوز توکنی اضافه نکرده‌اید. یک توکن اضافه کنید و دوباره امتحان کنید.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'اتصال $provider قطع شود؟';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'برای کار روی مخزن‌های $provider باید دوباره آن را متصل کنید.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'این کار اتصال $provider را فقط در این فضای کاری قطع می‌کند. فضاهای کاری دیگر اتصال خودشان را نگه می‌دارند.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'این کار اتصال $provider را در همهٔ فضاهای کاری‌ای که این اتصال را به اشتراک می‌گذارند قطع می‌کند.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return 'اتصال $provider از این فضای کاری قطع شد';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return 'اتصال $provider از همهٔ فضاهای کاری قطع شد';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'GitHub App را روی $owner نصب کنید';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'تا وقتی برنامه آنجا نصب نشود، خودکارسازی به $repos دسترسی ندارد.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return '$repos را به مخزن‌های GitHub App اضافه کنید';
  }

  @override
  String get repoAccessSelectBody =>
      'برنامه روی این حساب نصب است، اما هنوز این مخزن‌ها را نمی‌بیند.';

  @override
  String get repoAccessChooseRepos => 'انتخاب مخزن‌ها';

  @override
  String get repoAccessSuspendedTitle => 'نصب GitHub App معلق شده است';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'خودکارسازی برای $repos متوقف است تا یکی از مالکان حساب نصب را در GitHub از سر بگیرد.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'خودکارسازی متوقف است';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'فرد مسئول خودکارسازی این فضای کاری دیگر $repos را نمی‌بیند، بنابراین چیزی آنجا به نام او اجرا نمی‌شود.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'فرد مسئول خودکارسازی این فضای کاری وارد سکوی کد نشده است، بنابراین خودکارسازی برای $repos منتظر می‌ماند تا وارد شود.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'بررسی دسترسی به $repos ممکن نشد. در حال تلاش دوباره.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'از $admins بخواهید این را درست کند.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'از یک مدیر فضای کاری بخواهید این را درست کند.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'برای دیدن pull requestهای $count مخزن دیگر وارد $forge شوید',
      one: 'برای دیدن pull requestهای ۱ مخزن دیگر وارد $forge شوید',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مخزن پنهان است چون حساب $forge شما آن‌ها را نمی‌بیند',
      one: '۱ مخزن پنهان است چون حساب $forge شما آن را نمی‌بیند',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count مخزن پنهان است چون در این فضای کاری به آن‌ها دسترسی ندارید',
      one: '۱ مخزن پنهان است چون در این فضای کاری به آن دسترسی ندارید',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'در حال بررسی دسترسی شما به $count مخزن دیگر…',
      one: 'در حال بررسی دسترسی شما به ۱ مخزن دیگر…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'پیوند داده شد، اما خودکارسازی هنوز به همه‌چیز دسترسی ندارد';

  @override
  String get githubInstallOnAnotherOrganization => 'نصب روی سازمانی دیگر';

  @override
  String get forgeTokenEmailLabel => 'ایمیل حساب Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'نشانی ایمیل حساب Atlassian خود را وارد کنید.';

  @override
  String get forgeTokenApiTokenLabel => 'توکن API';

  @override
  String get forgeTokenBitbucketHint =>
      'توکن‌های API بیت‌باکت همراه با ایمیل حساب Atlassian که آن‌ها را ساخته کار می‌کنند.';

  @override
  String get automationTokensTitle => 'توکن‌های خودکارسازی';

  @override
  String get automationTokensRepoHint =>
      'کارهای پس‌زمینه در GitLab و Bitbucket، مثل به‌روزرسانی درخواست‌های ادغام، دیدگاه‌های بازبینی هوش مصنوعی و درخواست‌های ادغامی که کسی نخواسته، از توکن دسترسی یک ربات استفاده می‌کنند، نه هرگز از توکن یک شخص. توکن خودِ مخزن بر توکن فضای کاری مقدم است.';

  @override
  String get automationTokensWorkspaceHint =>
      'برای هر مخزن GitLab یا Bitbucket در این فضای کاری که توکن خودکارسازی خودش را ندارد استفاده می‌شود. کارهای پس‌زمینه آنجا به نام ربات این توکن نمایش داده می‌شوند.';

  @override
  String get automationTokenNone =>
      'توکنی نیست. خودکارسازی اینجا متوقف شده است.';

  @override
  String get automationTokenFromWorkspace => 'از توکن فضای کاری استفاده می‌کند';

  @override
  String automationTokenActsAs(String name) {
    return 'به‌عنوان $name عمل می‌کند';
  }

  @override
  String get automationTokenStored => 'توکن دسترسی افزوده شد';

  @override
  String get automationTokenRejected =>
      'پلتفرم این توکن را رد کرد. آن را جایگزین کنید.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'توکن خودکارسازی $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'یک توکن دسترسی پروژه یا گروه بچسبانید. به read_api و read_repository نیاز دارد؛ برای دیدگاه‌ها، درخواست‌های ادغام و push، api و write_repository را هم اضافه کنید. GitLab کار آن را به نام ربات توکن نشان می‌دهد.';

  @override
  String get automationTokenBitbucketHint =>
      'یک توکن دسترسی مخزن، پروژه یا فضای کاری با دسترسی خواندن مخزن و نوشتن درخواست‌های ادغام برای دیدگاه‌ها و درخواست‌های ادغام بچسبانید. توکن API خودتان در تنظیمات ← شما ← نمایه قرار می‌گیرد، نه اینجا.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'توکن ذخیره شد، اما نمی‌تواند $repos را بخواند. خودکارسازی آنجا متوقف می‌ماند.';
  }

  @override
  String get automationTokenRemoveTitle => 'توکن خودکارسازی حذف شود؟';

  @override
  String get automationTokenRemoveBody =>
      'خودکارسازی‌ای که به این توکن وابسته است تا افزودن توکن دیگری متوقف می‌شود.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'هر مخزن $forge بدون توکن خودش';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'هیچ توکن خودکارسازی نمی‌تواند $repos را بخواند، بنابراین کارهای پس‌زمینه آنجا متوقف شده‌اند.';
  }

  @override
  String get settingsCommitsDescription =>
      'کامیت‌های کاری که خودتان شروع می‌کنید نام شما را دارند. انتخاب کنید چه کسان دیگری اعتبار بگیرند و سکوهای کد کامیت‌های شما را تأییدشده نشان دهند یا نه.';

  @override
  String get settingsCommitAuthorshipSection => 'نویسندگی';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'کاری که شروع می‌کنید';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'شما نویسنده و ثبت‌کننده هستید، با ایمیلی که سکوی کد برای ورودتان تأیید کرده است. این شامل گفتگو با عامل‌ها، خط‌لوله‌هایی که شروع می‌کنید و کامیت‌هایی است که در ویرایشگر می‌سازید.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'اجراهای خودکار';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'اجراهایی که با برنامه‌ریزی یا webhook شروع می‌شوند با نام ربات کامیت می‌شوند و هرگز امضا نمی‌شوند.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'تا وقتی در یک فضای کاری به سکوی کد وارد نشده‌اید، اجراهای شما در آن فضا با نام ربات کامیت می‌شوند.';

  @override
  String get settingsCoauthorCreditTitle =>
      'ذکر Control Center به‌عنوان هم‌نویسنده';

  @override
  String get settingsCoauthorCreditDescription =>
      'کامیت‌های شما، Control Center (@usectrl) را به‌عنوان هم‌نویسنده ذکر می‌کنند و اجراهای خودکاری که فعال کرده‌اید شما را ذکر می‌کنند. وقتی خاموش باشد، هیچ‌کدام از این دو خط افزوده نمی‌شود.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'تنظیمات این فضای کاری بر انتخاب شخصی شما اولویت دارد. ترجیح شما ذخیره می‌شود، اما اینجا اعمال نمی‌شود.';

  @override
  String get settingsCoauthorCreditLoading => 'در حال بارگذاری تنظیمات انتساب…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'اعتبار هم‌نویسنده';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'اینکه آیا کامیت‌ها خط‌های هم‌نویسنده داشته باشند: Control Center در کامیت‌های خود عضو، و اعضایی که اجرای خودکاری را برای کامیت‌هایش فعال کرده‌اند. انتخاب در اینجا، انتخاب هر عضو را لغو می‌کند.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'استفاده از ترجیح هر عضو';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'همیشه اعتبار هم‌نویسنده را اضافه کن';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'هرگز اعتبار هم‌نویسنده را اضافه نکن';

  @override
  String get settingsCommitSigningSection => 'کامیت‌های تأییدشده';

  @override
  String get settingsCommitSigningStatusOn => 'امضا می‌شود';

  @override
  String get settingsCommitSigningStatusOff => 'امضا نمی‌شود';

  @override
  String get settingsCommitSigningIntro =>
      'این سرور می‌تواند کامیت‌های شما را با کلید اختصاصی خودتان امضا کند تا GitHub و GitLab آن‌ها را تأییدشده نشان دهند. تا وقتی کلید را نسازید چیزی امضا نمی‌شود.';

  @override
  String get settingsCommitSigningCreate => 'ساختن کلید امضا';

  @override
  String get settingsCommitSigningCreated =>
      'کلید امضا ساخته شد. آن را به حساب سکوی کد خود اضافه کنید.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'کلید عمومی';

  @override
  String get settingsCommitSigningKeyCopied => 'کلید عمومی کپی شد';

  @override
  String get settingsCommitSigningFingerprintLabel => 'اثرانگشت';

  @override
  String get settingsCommitSigningCreatedLabel => 'ساخته‌شده';

  @override
  String get settingsCommitSigningAddTitle =>
      'آن را به حساب سکوی کد خود اضافه کنید';

  @override
  String get settingsCommitSigningAddDescription =>
      'یک کامیت فقط وقتی تأییدشده نشان داده می‌شود که در فضای کاری به همان سکو هم وارد شده باشید، تا سکو ایمیل شما را تأیید کند.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Key type را روی Signing Key بگذارید.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Usage type را روی Signing بگذارید.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'کامیت‌ها در Bitbucket امضا نمی‌شوند. این کلید را به حساب Bitbucket خود اضافه نکنید: کلید SSH در آنجا ورود هم هست.';

  @override
  String get settingsCommitSigningUnsupported => 'پشتیبانی نمی‌شود';

  @override
  String get settingsCommitSigningTrustTitle => 'به چه چیزی اعتماد می‌کنید';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'کلید خصوصی هرگز این سرور را ترک نمی‌کند.';

  @override
  String get settingsCommitSigningTrustControl =>
      'هر کس این سرور را کنترل کند تا وقتی کلید در حساب سکوی کد شماست می‌تواند به نام شما کامیت امضا کند.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'در GitHub، کامیت‌هایی که پیش‌تر تأییدشده نشان داده شده‌اند پس از حذف کلید همچنان تأییدشده می‌مانند.';

  @override
  String get settingsCommitSigningDelete => 'حذف کلید';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'کلید امضای خود را حذف می‌کنید؟';

  @override
  String get settingsCommitSigningDeleteBody =>
      'از این به بعد کامیت‌های شما امضا نمی‌شوند. کلید تا وقتی در سکوهای کد شما حذفش نکنید، در حساب‌هایتان باقی می‌ماند.';

  @override
  String get settingsCommitSigningDeleted => 'کلید امضا حذف شد';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'بارگذاری کلید امضای شما ممکن نشد: $error';
  }

  @override
  String get accountProfileTitle => 'نمایه';

  @override
  String get accountProfileDescription =>
      'شما در هر فضای کاری چه هستید، و حساب‌های خودتان برای میزبانی کد، تیکتینگ، تقویم و گفتگو.';

  @override
  String get accountSectionTitle => 'حساب';

  @override
  String get accountSectionDescription =>
      'نام کاربری و نامتان همراه شما به هر فضای کاری می‌آیند. یک فضای کاری می‌تواند نام یا ایمیل دیگری نشان دهد: آن را در فضای کاری ← نمایه و هویت تنظیم کنید.';

  @override
  String accountLoadFailed(String error) {
    return 'بارگذاری نمایه شما ممکن نشد: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'نامی که مردم روی پیام‌ها و بازبینی‌های شما می‌بینند.';

  @override
  String get accountDisplayNameRequired => 'یک نام نمایشی وارد کنید.';

  @override
  String get accountFieldCannotBeCleared =>
      'این را می‌توان تغییر داد اما حذف نمی‌شود.';

  @override
  String get accountAvatarLabel => 'تصویر';

  @override
  String get accountAvatarHint =>
      'پیوندی به یک تصویر مربعی که با https:// شروع می‌شود.';

  @override
  String get accountAvatarInvalid =>
      'پیوندی را وارد کنید که با https:// شروع شود.';

  @override
  String get usernameLabel => 'نام کاربری';

  @override
  String get usernameRule =>
      '۲ تا ۳۲ حرف انگلیسی کوچک، رقم، نقطه، خط تیره یا خط زیر. مردم با آن به شما اشاره می‌کنند.';

  @override
  String get usernameAvailable => 'در دسترس است.';

  @override
  String usernameAvailableAs(String username) {
    return 'در دسترس است. به‌صورت $username ذخیره می‌شود.';
  }

  @override
  String get usernameInvalid =>
      'از ۲ تا ۳۲ حرف انگلیسی کوچک، رقم، «.»، «_» یا «-» استفاده کنید؛ نام باید با حرف یا رقم شروع و تمام شود.';

  @override
  String get usernameReserved => 'این نام کاربری رزرو شده است.';

  @override
  String get usernameTaken => 'این نام کاربری قبلاً گرفته شده است.';

  @override
  String get usernameCheckFailed =>
      'در حال حاضر نمی‌توان این نام را بررسی کرد. می‌توانید همچنان ذخیره کنید و سرور تصمیم می‌گیرد.';

  @override
  String get linkedAccountsTitle => 'حساب‌های وصل‌شده';

  @override
  String get linkedAccountsIdentityProvider => 'ارائه‌دهندهٔ هویت';

  @override
  String get linkedAccountStatusNeedsSignIn => 'نیاز به ورود';

  @override
  String get linkedAccountStatusPaused => 'متوقف‌شده';

  @override
  String get linkedAccountStatusUnreachable => 'در دسترس نیست';

  @override
  String get ssoIdentityDescription =>
      'ارائه‌دهندهٔ هویتی که حساب شما از طریق آن وارد می‌شود. کسی که این سرور را اداره می‌کند آن را مدیریت می‌کند.';

  @override
  String get settingsAccountsDescription =>
      'حساب‌هایی که برای خودتان وصل می‌کنید. Control Center از طریق آن‌ها به نام شما عمل می‌کند و تغییر آن‌ها فقط بر شما اثر می‌گذارد.';

  @override
  String get accountReachServer =>
      'در همه فضاهای کاری این سرور استفاده می‌شود.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'فقط در $workspace استفاده می‌شود.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub فقط در $workspace استفاده می‌شود که برنامه‌های ورود خودش را دارد. GitLab و Bitbucket در همه فضاهای کاری این سرور استفاده می‌شوند.';
  }

  @override
  String get yourAccountLabel => 'حساب شما';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'حساب شما: $status. شما ← نمایه را باز می‌کند.';
  }

  @override
  String get yourForgeAccountNone => 'هیچ حساب میزبانی کدی وصل نشده است';

  @override
  String yourAccountNotConnected(String provider) {
    return 'هیچ حساب $provider وصل نشده است';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'هیچ حساب $provider پیوند داده نشده است';
  }

  @override
  String get demoUnavailableAccount =>
      'شما یک مهمان موقت در نسخهٔ نمایشی هستید، پس حسابی برای تغییر وجود ندارد: نه نام کاربری، نه نمایه و نه حساب‌های وصل‌شده.';

  @override
  String get onboardingStepYou => 'شما';

  @override
  String get onboardingYouTitle => 'نام کاربری خود را انتخاب کنید';

  @override
  String get onboardingYouSubtitle =>
      'نام کاربری شما راهی است که مردم به شما اشاره می‌کنند و کارتان با آن نام‌گذاری می‌شود. بعداً می‌توانید آن و نام نمایشی‌تان را در تنظیمات ← شما ← نمایه تغییر دهید.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'اولین فضای کاری‌تان را نام بگذارید: یک پروژه، یک تیم یا یک ابتکار. می‌توانید همین حالا لوگو اضافه کنید و مخزن‌ها را بعداً در تنظیمات → فضای کاری → مخزن‌ها وصل کنید.';

  @override
  String get onboardingSandboxSubtitle =>
      'عامل‌ها داخل یک سندباکس اجرا می‌شوند، پس به بقیهٔ دستگاه شما دست نمی‌زنند. می‌توانید این مرحله را رد کنید و بعداً در تنظیمات → سرور → سندباکس روشنش کنید.';

  @override
  String get onboardingVoiceSubtitle =>
      'یک مدل گفتار انتخاب کنید و آن را نصب کنید تا پیام‌ها را در جعبهٔ نوشتن دیکته کنید. Parakeet TDT v3، مدل پیشنهادی، سریع و چندزبانه است و روی سرور شما اجرا می‌شود. می‌توانید این مرحله را رد کنید و بعداً در تنظیمات → سرور → مدل‌های صدا و جلسه روشنش کنید.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'این حساب $provider از قبل به شخص دیگری روی این سرور وصل است. با حساب $provider دیگری وارد شوید.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'توکن در $date منقضی می‌شود';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'توکن در $date منقضی شد. برای ادامهٔ کار یک توکن جدید بچسبانید.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'برای بررسی این توکن، $forge در دسترس نبود. لحظه‌ای دیگر دوباره امتحان کنید.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge این توکن را نمی‌پذیرد. بررسی کنید که همه‌اش را کپی کرده باشید و لغو نشده باشد.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'این توکن شخصی نیست. یک توکن دسترسی شخصی از حساب خودتان در $forge بچسبانید، نه توکن پروژه، گروه، فضای کاری یا ربات.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'این توکن دسترسی «$scope» را ندارد که بازبینی و نظردهی به آن نیاز دارد. توکنی بسازید که آن را داشته باشد.';
  }

  @override
  String get personTokenExpired =>
      'این توکن منقضی شده است. یک توکن جدید بسازید و اینجا بچسبانید.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'عامل‌هایی که شروع می‌کنید می‌توانند کامیت‌هایی بسازند که به نام شما امضا شده‌اند، در هر مخزنی که کار می‌کنند. حذف کلید در اینجا این کار را همان لحظه متوقف می‌کند: اجراهای در جریان دیگر هیچ چیز بیشتری امضا نمی‌کنند.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'کلید تعویض نشد و چیزی تغییر نکرد: $error دوباره امتحان کنید.';
  }

  @override
  String get noWorkspaceInviteTitle => 'هنوز در هیچ فضای کاری نیستید';

  @override
  String get noWorkspaceInviteBody =>
      'یک مدیر فضای کاری باید شما را دعوت کند، یا مالک سرور می‌تواند برای شما فضای کاری بسازد. به محض افزوده شدن، اینجا باز می‌شود.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'وارد شده به‌عنوان $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'دوباره بررسی کن';

  @override
  String get noWorkspaceSignOut => 'خروج';

  @override
  String get workspaceCreateOwnerOnly =>
      'فقط مالک سرور می‌تواند فضای کاری بسازد. از او بخواهید یکی بسازد، یا از یک مدیر فضای کاری بخواهید شما را دعوت کند.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo در هیچ‌یک از فضاهای کاری شما نیست و شما در فضای کاری‌ای نیستید که آن را به آن اضافه کنید. از یک مدیر فضای کاری بخواهید شما را دعوت کند.';
  }

  @override
  String get serverOwnerOnly => 'فقط مالک سرور می‌تواند این کار را انجام دهد';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'ویرایشگر کامل روی خود دستگاه سرور اجرا می‌شود، پس فقط مالک سرور می‌تواند آن را باز کند. با این حال می‌توانید از کاوشگر فایل‌ها را باز و ویرایش کنید.';

  @override
  String get terminalSandboxedBadge => 'ایزوله‌شده';

  @override
  String get terminalSandboxedHint =>
      'داخل یک سندباکس در پوشه‌های این فضای کاری اجرا می‌شود، پس برخی ابزارها و مسیرهای میزبان اینجا در دسترس نیستند.';

  @override
  String get terminalHostShellOwnerOnly =>
      'پوستهٔ میزبان روی سرور و بدون سندباکس اجرا می‌شود، پس فقط مالک سرور می‌تواند آن را باز کند. ترمینال معمولی داخل سندباکس اجرا می‌شود.';

  @override
  String get terminalOutsideWorkspace =>
      'ترمینال فقط می‌تواند داخل پوشه‌های همین فضای کاری باز شود.';

  @override
  String get environmentHostOwnerOnly =>
      'فقط مالک سرور می‌تواند محیطی را که روی میزبان سرور اجرا می‌شود ذخیره یا تأیید کند. مدیر فضای کاری می‌تواند از محیطی استفاده کند که داخل Rig اجرا می‌شود.';

  @override
  String get settingsCommitsNoHooks =>
      'کامیت‌هایی که در ویرایشگر خود برنامه می‌سازید هیچ Git hook ای از مخزن را اجرا نمی‌کنند، مانند git commit --no-verify: سرور Git را روی میزبان خودش اجرا می‌کند، در درختی که عامل‌ها و درخواست‌های ادغام می‌توانند تغییرش دهند.';

  @override
  String get mcpTokenDescription =>
      'کلاینت‌های MCP این توکن را با هر درخواست و در هدر Authorization: Bearer می‌فرستند. سرور آن را در اولین اجرا می‌سازد؛ می‌توانید آن را بچرخانید اما حذفش نمی‌توانید.';

  @override
  String get mcpShowToken => 'نمایش توکن';

  @override
  String get mcpHideToken => 'پنهان کردن توکن';

  @override
  String get mcpRotateToken => 'چرخاندن توکن';

  @override
  String get mcpRotateTokenTitle => 'توکن MCP چرخانده شود؟';

  @override
  String get mcpRotateTokenBody =>
      'سرور همان لحظه به توکن جدیدی می‌رود. هر کلاینت MCP که هنوز از توکن فعلی استفاده می‌کند رد می‌شود تا وقتی توکن جدید را به آن ندهید.';

  @override
  String get mcpTokenRotated =>
      'توکن چرخانده شد. توکن جدید را به کلاینت‌های MCP خود بدهید.';

  @override
  String get mcpOwnerOnlyTitle => 'نقطهٔ پایانی MCP برای مالک سرور است';

  @override
  String get mcpOwnerOnlyBody =>
      'توکن آن هر ابزار روی این سرور را باز می‌کند، پس فقط مالک سرور می‌تواند آن را ببیند، بچرخاند، یا نقطهٔ پایانی را روشن و خاموش کند.';

  @override
  String get activityRotatedMcpToken => 'توکن MCP چرخانده شد';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect نتوانست کلید قدیمی را بازنشسته کند';

  @override
  String get connectRotateKeyForceBody =>
      'چیزی تغییر نکرد. اگر با این حال بچرخانید، این سرور کلید تازه‌اش را می‌گیرد، اما هویت قدیمی تا وقتی ورودهایش منقضی شوند در آن Connect قابل استفاده می‌ماند.';

  @override
  String get connectRotateKeyAnyway => 'با این حال بچرخان';

  @override
  String get settingsAuditLog => 'گزارش ممیزی';

  @override
  String get settingsAuditLogDescription =>
      'چه کسی چه چیزی را، کجا و با چه نتیجه‌ای تغییر داده، در کل سرور و هر فضای کاری که مدیرش هستید. عملیات سرور فقط نام آرگومان‌ها را ثبت می‌کند، نه مقدار آن‌ها.';

  @override
  String get auditLogNoAccessTitle => 'فقط مدیران';

  @override
  String get auditLogNoAccess =>
      'گزارش ممیزی سرور و فضاهای کاری‌ای را پوشش می‌دهد که مدیرشان هستید. شما مدیر هیچ فضای کاری‌ای نیستید، بنابراین چیزی برای نمایش وجود ندارد.';

  @override
  String get auditLogSourceServer => 'سرور';

  @override
  String get auditLogSourceWorkspace => 'فضای کاری';

  @override
  String get auditLogAddFilter => 'فیلتر';

  @override
  String get auditLogFilterOptionsHint => 'فیلتر…';

  @override
  String get auditLogFilterActor => 'انجام‌دهنده';

  @override
  String get auditLogFilterSource => 'فضای کاری';

  @override
  String get auditLogFilterOutcome => 'نتیجه';

  @override
  String get auditLogFilterTime => 'زمان';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'موفق';

  @override
  String get auditLogOutcomeDenied => 'رد شده';

  @override
  String get auditLogOutcomeFailed => 'ناموفق';

  @override
  String get auditLogTimeAtOrAfter => 'در یا پس از';

  @override
  String get auditLogTimeAfter => 'پس از';

  @override
  String get auditLogTimeBefore => 'پیش از';

  @override
  String get auditLogTimeAtOrBefore => 'در یا پیش از';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'زمان $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 ساعت پیش';

  @override
  String get auditLogTimePresetDay => '24 ساعت پیش';

  @override
  String get auditLogTimePresetWeek => '7 روز پیش';

  @override
  String get auditLogTimePresetMonth => '30 روز پیش';

  @override
  String get auditLogTimeExact => 'زمان دقیق';

  @override
  String get auditLogTimeInvalid =>
      'از YYYY-MM-DD استفاده کنید، با HH:MM به‌صورت اختیاری';

  @override
  String get auditLogTimeAdd => 'افزودن';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo اکنون به مخزن دیگری اشاره می‌کند';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'این مسیر اکنون به مخزن دیگری در $forge اشاره می‌کند. برای ادامهٔ استفاده، دوباره پیوندش دهید.';
  }

  @override
  String get repoRelink => 'پیوند دوباره';

  @override
  String repoRelinked(String repo) {
    return '$repo دوباره پیوند داده شد.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'این مسیر اکنون به مخزن دیگری اشاره می‌کند. یک مدیر فضای کاری باید دوباره پیوندش دهد تا قابل استفاده شود.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'حساب $forge شما نمی‌تواند این مخزن را بخواند.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'دسترسی شما به $forge تأیید نشد. دوباره امتحان کنید.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'حساب سکوی کد شما نمی‌تواند این مخزن را بخواند.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'دسترسی شما به سکوی کد تأیید نشد. دوباره امتحان کنید.';

  @override
  String get repoPathHostPath =>
      'فقط مالک سرور می‌تواند پوشه‌ای خارج از فضای ذخیره‌سازی این فضای کاری را پیوند دهد.';

  @override
  String get repoPathMissing => 'در آن مسیر روی سرور چیزی وجود ندارد.';

  @override
  String get repoPathDataDir =>
      'مخزن نمی‌تواند به داخل پوشهٔ داده‌های سرور اشاره کند.';

  @override
  String get repoPathWorkspaceRoot =>
      'مخزن نمی‌تواند خود پوشهٔ فضای کاری باشد.';

  @override
  String get repoPathOriginMismatch => 'مبدأ آن پوشه مخزن دیگری است.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'ذخیره شد. آن‌ها باید پیش از باز کردن این مخزن به $forge وارد شوند.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'ذخیره شد. حساب $forge آن‌ها هنوز نمی‌تواند این مخزن را بخواند، پس برای آن‌ها پنهان می‌ماند.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'ذخیره شد. همین حالا دسترسی آن‌ها به $forge تأیید نشد.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo در هیچ‌یک از فضاهای کاری شما پیوند داده نشده است. از مالک سرور بخواهید آن را اضافه کند.';
  }

  @override
  String get reposEmptyAskOwner =>
      'مالک سرور مخزن‌ها را از پوشه‌های سرور اضافه می‌کند.';

  @override
  String get accountEmailUnconfirmedHint =>
      'فقط شما این نشانی را وارد کرده‌اید. تا وقتی مالک سرور آن را تأیید نکند، ورود یکپارچه با آن مطابقت پیدا نمی‌کند.';

  @override
  String get settingsServerPeople => 'افراد';

  @override
  String get settingsServerPeopleDescription =>
      'همهٔ کسانی که روی این سرور حساب دارند، و اینکه نشانی ایمیلشان تأیید شده است یا نه.';

  @override
  String get serverPeopleLabel => 'حساب‌ها';

  @override
  String get serverPeopleOwnerOnly =>
      'فقط مالک سرور می‌تواند حساب همه را ببیند و نشانی‌های ایمیل را تأیید کند.';

  @override
  String get serverPeopleEmailNotConfirmed => 'ایمیل تأیید نشده';

  @override
  String get serverPeopleConfirmEmail => 'تأیید ایمیل';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'تأیید کنید که $email متعلق به $name است؟ ورود یکپارچه این نشانی را با حساب او تطبیق می‌دهد.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return '$email تأیید شد.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'عامل‌ها روی این سرور به سندباکس نیاز دارند';

  @override
  String get runSandboxUnavailable =>
      'این سرور سندباکس ندارد، پس فقط مالکش می‌تواند اینجا عامل اجرا کند. مالک می‌تواند سندباکس را نصب کند یا ایزوله‌سازی را برای همه خاموش کند.';

  @override
  String get repoPathIssueHostPath =>
      'این پوشه خارج از فضای ذخیره‌سازی این فضای کاری است. تأیید کنید که این سرور اجازهٔ استفاده از آن را دارد.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'این پوشه خارج از فضای ذخیره‌سازی این فضای کاری است. فقط مالک سرور می‌تواند آن را تأیید کند.';

  @override
  String get repoPathIssueMissing =>
      'دیگر چیزی در این مسیر روی سرور وجود ندارد. این مخزن را حذف کنید و از پوشهٔ فعلی‌اش دوباره اضافه کنید.';

  @override
  String get repoPathIssueUnusable =>
      'این پوشه نمی‌تواند به‌عنوان مخزن استفاده شود. آن را حذف کنید و مخزن را از پوشهٔ دیگری اضافه کنید.';

  @override
  String get repoPathConfirm => 'تأیید';

  @override
  String get repoPathConfirmAll => 'تأیید همه';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پوشه خارج از فضای ذخیره‌سازی این فضای کاری‌اند',
      one: '۱ پوشه خارج از فضای ذخیره‌سازی این فضای کاری است',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'تأیید کنید که این سرور اجازهٔ استفاده از آن‌ها را دارد. هر مخزن با دسترسی شما دوباره بررسی می‌شود.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'برای دیدن کد این مخزن به $provider وارد شوید.';
  }

  @override
  String get repoCodeSignIn => 'ورود';

  @override
  String get ideContentSearchFailed => 'جستجو در فایل‌ها ممکن نشد';

  @override
  String get ideWorktreeFileUnavailable =>
      'این فایل در این درخت کاری در دسترس نیست.';

  @override
  String get ideChangesLoadFailed => 'بارگذاری تغییرات ممکن نشد';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'این مسیر اکنون به مخزن دیگری در $forge اشاره می‌کند. یک مدیر فضای کاری باید دوباره پیوندش دهد تا قابل استفاده شود.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'فقط مالک سرور می‌تواند نسخه‌های پشتیبان را بازیابی کند. با این حال می‌توانید آن‌ها را دانلود کنید.';

  @override
  String get terminalReadOnlyBadge => 'فقط خواندنی';

  @override
  String get terminalReadOnlyHint =>
      'می‌توانید این ترمینال را تماشا کنید. نوشتن در آن، تغییر اندازه یا متوقف کردنش به دسترسی نوشتن در هر مخزن این گفتگو نیاز دارد.';

  @override
  String get environmentOperateNeedsWrite =>
      'می‌توانید این محیط را تماشا کنید. شروع، توقف یا راه‌اندازی مجدد آن به دسترسی نوشتن در هر مخزن این گفتگو نیاز دارد.';

  @override
  String get environmentHostApprovalOwner =>
      'روی این سرور اجرا می‌شود. برای اینکه شروع شود آن را تأیید کنید.';

  @override
  String get environmentHostApprovalMember =>
      'روی این سرور اجرا می‌شود. پیش از شروع، مالک سرور باید آن را تأیید کند.';

  @override
  String get environmentHostApprove => 'تأیید';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'آن را به‌عنوان مدیر فضای کاری تأیید کنید: فقط نسخهٔ مدیر مقادیر محرمانه را نشان می‌دهد و تأیید آن‌ها را دوباره ذخیره می‌کند.';

  @override
  String get environmentHostUnapproved =>
      'مالک سرور هنوز این محیط را تأیید نکرده است، پس نمی‌تواند روی این سرور اجرا شود.';

  @override
  String get environmentHostUnapprovedOwner =>
      'هنوز این محیط را تأیید نکرده‌اید. روی این سرور اجرا می‌شود، پس وقتی تعریفش را تأیید کنید شروع می‌شود.';

  @override
  String get environmentHostApprovalReview => 'بازبینی و تأیید';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'برای باز کردن این فضا به $provider وارد شوید.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'حساب $forge شما نمی‌تواند یکی از مخزن‌های این فضا را بخواند.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'حساب سکوی کد شما نمی‌تواند یکی از مخزن‌های این فضا را بخواند.';

  @override
  String get spaceAccessNoGrant =>
      'شما دسترسی خواندن به یکی از مخزن‌های این فضا ندارید. یک مدیر فضای کاری می‌تواند آن را به شما بدهد.';

  @override
  String get spaceAccessFailed => 'این فضا باز نشد.';

  @override
  String get contextExplorerRefused => 'تفکیک زمینه در این نشست در دسترس نیست.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'یک مخزن پیوندشده به هم مالک و هم نام مخزن نیاز دارد.';

  @override
  String get repoCodeNoReadGrant =>
      'شما به این مخزن دسترسی خواندن ندارید. یک ادمین فضای کاری می‌تواند آن را بدهد.';

  @override
  String get repoCodeNoWriteGrant =>
      'می‌توانید این مخزن را بخوانید اما نمی‌توانید آن را تغییر دهید. یک ادمین فضای کاری می‌تواند دسترسی نوشتن بدهد.';

  @override
  String get repoCodeNoReviewGrant =>
      'می‌توانید این مخزن را بخوانید اما نمی‌توانید آن را بازبینی کنید. یک ادمین فضای کاری می‌تواند دسترسی بازبینی بدهد.';

  @override
  String get rigWatchOnlyBadge => 'فقط تماشا';

  @override
  String get rigWatchOnlyHint =>
      'می‌توانید این دستگاه را تماشا کنید. کنترل آن، هدایت پورت‌هایش، چسباندن در آن یا رها کردن فایل روی آن به دسترسی نوشتن به همه مخازن این فضا نیاز دارد.';

  @override
  String get rigStartNeedsWrite =>
      'شروع یک دستگاه اینجا به دسترسی نوشتن به همه مخازن این فضا نیاز دارد. یک ادمین فضای کاری می‌تواند آن را بدهد.';

  @override
  String get rigViewRefused =>
      'نمی‌توانید این دستگاه را ببینید. متعلق به فضایی است که دسترسی خواندن به آن ندارید.';

  @override
  String get rigPortsWatchOnly =>
      'تغییر این پورت‌ها به دسترسی نوشتن به همه مخازن این فضا نیاز دارد.';

  @override
  String get rigHolderOnly =>
      'فقط شخصی که این دستگاه برای او باز شده می‌تواند آن را کنترل کند. این دستگاه از حساب‌های ورود خود آن شخص استفاده می‌کند.';

  @override
  String get rigHolderOnlyHint =>
      'می‌توانید این دستگاه را تماشا کنید. این دستگاه از حساب‌های ورود شخصی که برای او باز شده استفاده می‌کند، پس فقط همان شخص می‌تواند آن را کنترل کند، پورت‌هایش را هدایت کند، در آن بچسباند یا فایل روی آن رها کند.';

  @override
  String get refusalStorageBusy =>
      'پایگاه داده‌ی سرور هم‌اکنون مشغول است. لحظه‌ای دیگر دوباره امتحان کنید.';

  @override
  String get refusalStorageFull =>
      'فضای دیسک سرور تمام شده و چیزی نمی‌تواند ذخیره شود. مالک سرور باید مقداری فضا آزاد کند.';

  @override
  String get refusalStorageDamaged =>
      'داده‌های این فضای کاری آسیب دیده است. مالک سرور باید آن را از یک پشتیبان بازیابی کند.';

  @override
  String get refusalStorageReadOnly =>
      'این فضای کاری تا زمانی که مالک سرور آن را از یک پشتیبان بازیابی نکند فقط خواندنی است و تغییرات ذخیره نمی‌شوند.';

  @override
  String get refusalStorageNewerSchema =>
      'این داده‌ها با نسخه‌ی جدیدتری از سرور نوشته شده است. سرور را به‌روز کنید و دوباره تلاش کنید.';

  @override
  String get refusalStorageForeignFile =>
      'سرور فایل پایگاه داده‌ای پیدا کرده که خودش ننوشته است. مالک سرور باید پوشه‌ی داده‌های سرور را بررسی کند.';

  @override
  String get refusalWorkspaceDeleted => 'این فضای کاری حذف شده است.';

  @override
  String get refusalIdempotencyInProgress =>
      'این درخواست هنوز در حال پردازش است. صبر کنید تا تمام شود، سپس نتیجه را بررسی کنید.';

  @override
  String get refusalImportMissingSource =>
      'در این مسیر روی سرور فایلی وجود ندارد. چیزی جایگزین نشد.';

  @override
  String get refusalImportDamaged =>
      'این فایل آسیب دیده است، پس نمی‌توان آن را بازیابی کرد. چیزی جایگزین نشد.';

  @override
  String get refusalImportChecksumMismatch =>
      'این فایل با جمع کنترلی ثبت‌شده در پشتیبانش مطابقت ندارد، پس ممکن است تغییر کرده یا آسیب دیده باشد. چیزی جایگزین نشد.';

  @override
  String get refusalImportNewerSchema =>
      'این فایل با نسخه‌ی جدیدتری از سرور نوشته شده است. برای بازیابی آن سرور را به‌روز کنید. چیزی جایگزین نشد.';

  @override
  String get refusalImportForeignFile =>
      'این فایل یک پایگاه داده‌ی فضای کاری نیست. چیزی جایگزین نشد.';

  @override
  String get refusalImportSchemaMismatch =>
      'این فایل به قالب پایگاه داده‌ی این سرور تبدیل نشد. چیزی جایگزین نشد.';

  @override
  String get refusalImportRouteConflict =>
      'این فایل پیوندهایی دارد که متعلق به فضای کاری دیگری روی این سرور است و بازیابی آن این پیوندها را از آن فضا می‌گیرد. چیزی جایگزین نشد.';

  @override
  String get workspaceReadOnlyBannerTitle => 'این فضای کاری فقط خواندنی است';

  @override
  String get workspaceReadOnlyBannerBody =>
      'داده‌هایش بررسی یکپارچگی را رد کرده، پس تغییرات نمی‌توانند ذخیره شوند. همه‌چیز هنوز قابل خواندن است. مالک سرور می‌تواند آن را از یک پشتیبان بازیابی کند.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'داده‌هایش بررسی یکپارچگی را رد کرده، پس تغییرات نمی‌توانند ذخیره شوند. همه‌چیز هنوز قابل خواندن است. برای قابل‌نوشتن شدن دوباره، آن را از یک پشتیبان بازیابی کنید.';

  @override
  String get workspaceReadOnlyBannerAction => 'باز کردن پشتیبان‌ها';

  @override
  String get serverNoticesLabel => 'نیاز به توجه شما دارد';

  @override
  String get serverNoticeReadOnlyStatus => 'فقط خواندنی';

  @override
  String serverNoticeSince(String time) {
    return 'از $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'پایگاه دادهٔ آن بررسی یکپارچگی را رد کرده، پس فقط خواندنی است و هر تغییری را رد می‌کند. آن را از یک پشتیبان در فهرست‌های زیر بازیابی کنید؛ تا آن زمان آخرین نسخه‌ی سالمش نگه داشته می‌شود.';

  @override
  String get serverNoticeDetails => 'جزئیات';

  @override
  String get backupSnapshotUnverified => 'تأیید‌نشده';

  @override
  String get backupSnapshotUnverifiedNote =>
      'این اسنپ‌شات قابل تأیید نیست. یا هرگز کامل نشده، یا پیش از آنکه اسنپ‌شات‌ها جمع کنترلی ثبت کنند گرفته شده، پس نمی‌تواند کل نصب را بازیابی کند. فایل‌های فضای کاری‌ای که دارد هنوز می‌توانند یک‌به‌یک بازیابی شوند.';

  @override
  String get backupSnapshotLastGoodCopy => 'آخرین نسخه‌ی سالم';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'نگه داشته شده چون آخرین نسخه‌ی سالم یک فضای کاری آسیب‌دیده را دارد. پاک‌سازی تا زمانی که آن فضای کاری بازیابی نشود به آن دست نمی‌زند.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'این آخرین نسخه‌ی سالم یک فضای کاری آسیب‌دیده است. اگر آن را حذف کنید، چیزی برای بازیابی آن فضای کاری باقی نمی‌ماند.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count اجازه برای بررسی شما نگه داشته شد. در بالای این صفحه فهرست شده‌اند.',
      one:
          '1 اجازه برای بررسی شما نگه داشته شد. در بالای این صفحه فهرست شده است.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'نگه‌داشته‌شده از نسخه‌های بازیابی‌شده';

  @override
  String get importHoldsExplainer =>
      'یک نسخه‌ی بازیابی‌شده به‌تنهایی نمی‌تواند چیزی را روی این سرور اعطا کند. این اجازه‌ها در آن بودند: یکی را بپذیرید تا دوباره اعطا شود، یا آن را رد کنید تا حذف شود.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'عامل‌ها می‌توانند این کار را بدون تأیید انجام دهند: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'عامل‌ها پس از تأیید یک فرد می‌توانند این کار را انجام دهند: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'اجرای دستورهایی که با $command شروع می‌شوند';
  }

  @override
  String get importHoldScopeWorkspace => 'در همه‌جای این فضای کاری';

  @override
  String importHoldScopeSpace(String space) {
    return 'در فضای $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'برای عامل $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'سندباکس‌ها می‌توانند $path را اجرا کنند';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person می‌تواند $repo را تغییر دهد';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person می‌تواند Pull request ها را در $repo بررسی کند';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person دسترسی $level به $repo می‌گیرد';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person نقش $role را می‌گیرد';
  }

  @override
  String importHoldInvite(String role) {
    return 'یک دعوت باز برای پیوستن با نقش $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'یک دعوت باز برای پیوستن با نقش $role و دسترسی بررسی یا نوشتن به $count مخزن',
      one:
          'یک دعوت باز برای پیوستن با نقش $role و دسترسی بررسی یا نوشتن به ۱ مخزن',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'اجازه‌ای که این نسخه‌ی برنامه نمی‌تواند توصیفش کند';

  @override
  String importHoldRestoredAt(String time) {
    return 'بازیابی‌شده در $time';
  }

  @override
  String get importHoldAccept => 'پذیرفتن';

  @override
  String get importHoldDismiss => 'رد کردن';

  @override
  String get importHoldAcceptTitle => 'این اجازه اعطا شود؟';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nپذیرفتن این اجازه را فوراً روی سرور اعطا می‌کند.';
  }

  @override
  String get importHoldAccepted => 'اجازه اعطا شد.';

  @override
  String get importHoldNotApplied =>
      'چیزی اعطا نشد: کسی یا چیزی که این اجازه برایش بود دیگر در این فضای کاری نیست.';

  @override
  String get mcpWorkspaceServers => 'سرورهای MCP فضای کاری';

  @override
  String get mcpWorkspaceServersDescription =>
      'هر اجرای عامل در این فضای کاری ابزارهای این سرورها را دریافت می‌کند، هم در Claude Code و هم در هارنس داخلی. Control Center به هر سرور متصل می‌شود و ابزارهایش را عبور می‌دهد.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'فقط مدیران فضای کاری می‌توانند سرورهای MCP این فضای کاری را ببینند و تغییر دهند.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'سرورهای MCP فضای کاری روی سرور متصل در دسترس نیستند.';

  @override
  String get mcpWorkspaceServersEmpty => 'هنوز سرور MCP فضای کاری وجود ندارد';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'یک سرور اضافه کنید تا هر اجرای عامل در این فضای کاری ابزارهایش را داشته باشد.';

  @override
  String get mcpAddServer => 'افزودن سرور';

  @override
  String get mcpStatusAwaitingApproval => 'در انتظار تأیید';

  @override
  String get mcpPublicAddressesOnly => 'فقط نشانی‌های عمومی';

  @override
  String get mcpApproveServer => 'تأیید';

  @override
  String get mcpApprovalStdioOwner =>
      'این سرور یک فرمان را روی میزبان سرور و با دسترسی کاربر سرور اجرا می‌کند. تا وقتی تأیید نکنید شروع نمی‌شود.';

  @override
  String get mcpApprovalStdioMember =>
      'این سرور یک فرمان را روی میزبان سرور اجرا می‌کند، پس تا وقتی مالک سرور تأیید نکند شروع نمی‌شود.';

  @override
  String get mcpApprovalRemoteOwner =>
      'این سرور فقط به نشانی‌های عمومی دسترسی دارد. اگر تأیید کنید، به شبکه خصوصی میزبان هم دسترسی می‌یابد، مانند localhost و شبکه محلی.';

  @override
  String get mcpApprovalRemoteMember =>
      'این سرور تا وقتی مالک سرور تأیید نکند فقط به نشانی‌های عمومی دسترسی دارد.';

  @override
  String get mcpServersSettingsSubtitle =>
      'سرور MCP داخلی و سرورهای MCP که ابزارهایشان را اجراهای عامل این فضای کاری دریافت می‌کنند.';

  @override
  String get mcpPersonalServers => 'سرورهای MCP شما';

  @override
  String get mcpPersonalServersDescription =>
      'فقط شما این سرورها را می‌بینید و فقط اجراهای عاملی که در این فضای کاری شروع می‌کنید ابزارهایشان را دریافت می‌کنند.';

  @override
  String get mcpPersonalServersUnavailable =>
      'سرورهای MCP شما روی سرور متصل در دسترس نیستند.';

  @override
  String get mcpPersonalServersEmpty => 'هنوز سرور MCP شخصی وجود ندارد';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'یک سرور اضافه کنید تا اجراهایی که در این فضای کاری شروع می‌کنید ابزارهایش را داشته باشند.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'فقط اجراهایی که در این فضای کاری شروع می‌کنید از آن استفاده می‌کنند. به‌عنوان مالک سرور، ذخیره‌کردن آن را تأیید می‌کند.';

  @override
  String get mcpServerEditorPersonalMember =>
      'فقط اجراهایی که در این فضای کاری شروع می‌کنید از آن استفاده می‌کنند. فقط به نشانی‌های عمومی دسترسی دارد.';

  @override
  String get mcpServerSignInNeeded =>
      'برای استفاده از ابزارهای این سرور وارد شوید.';

  @override
  String get mcpServerSignIn => 'ورود';

  @override
  String mcpServerSignInTitle(String name) {
    return 'ورود به $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تلاش باقی‌مانده.',
    );
    return 'این کدی نیست که مرورگرتان نشان داد. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'زمان تمام شد، ورود رد شد، یا کدهای اشتباه زیادی وارد کردید. برای دریافت صفحه ورود جدید، دوباره شروع کنید.';

  @override
  String get mcpServerSignInStartAgain => 'شروع دوباره';

  @override
  String mcpServerSignedIn(String name) {
    return 'به $name وارد شدید.';
  }

  @override
  String get mcpRemoveServer => 'حذف سرور';

  @override
  String mcpRemoveServerTitle(String name) {
    return '$name حذف شود؟';
  }

  @override
  String get mcpRemoveServerBody =>
      'اجرای عامل‌ها ابزارهای این سرور را از دست می‌دهند و مقادیر محرمانه ذخیره‌شده‌اش حذف می‌شوند.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'روشن یا خاموش کردن $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'افزودن سرور MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'ویرایش $name';
  }

  @override
  String get mcpServerNameHelper =>
      'حروف، ارقام، خط تیره و زیرخط. عامل‌ها ابزارهایش را با این نام می‌بینند.';

  @override
  String get mcpServerNameInvalid =>
      'حداکثر ۲۴ حرف، رقم، خط تیره یا زیرخط استفاده کنید، با یک حرف یا رقم شروع شود.';

  @override
  String get mcpServerNameTaken => 'سرور دیگری اینجا از قبل این نام را دارد.';

  @override
  String get mcpServerTransportLabel => 'انتقال';

  @override
  String get mcpServerTransportStdio => 'فرمان';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'فرمان';

  @override
  String get mcpServerCommandRequired =>
      'فرمانی را که باید اجرا شود وارد کنید.';

  @override
  String get mcpServerArgsLabel => 'آرگومان‌ها';

  @override
  String get mcpServerArgsHelper => 'هر آرگومان در یک خط.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'یک نشانی http یا https بدون نام کاربری، گذرواژه یا #fragment وارد کنید.';

  @override
  String get mcpServerEnvLabel => 'متغیرهای محیطی';

  @override
  String get mcpServerHeadersLabel => 'سرایندها';

  @override
  String get mcpServerOauthClientTitle => 'کلاینت OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'فقط برای سروری که تنها کلاینتی را می‌پذیرد که از قبل نزد آن ثبت شده است. خالی بگذارید تا Control Center خودش را ثبت کند.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'یک راز ذخیره شده است. برای جایگزینی، راز جدیدی وارد کنید.';

  @override
  String get mcpServerOauthClientInvalid =>
      'شناسهٔ کلاینت را بدون فاصله وارد کنید. راز کلاینت به شناسهٔ کلاینت نیاز دارد.';

  @override
  String get mcpServerRegistrationRefused =>
      'این سرور فقط کلاینت‌هایی را می‌پذیرد که از قبل نزد آن ثبت شده‌اند. سرور را ویرایش کنید و شناسهٔ کلاینت OAuth را وارد کنید.';

  @override
  String get mcpServerSecretsDescription =>
      'مقادیر به‌عنوان محرمانه ذخیره می‌شوند و دوباره نمایش داده نمی‌شوند.';

  @override
  String get mcpServerHeadersExample =>
      'برای نمونه، سرایند Authorization با توکن bearer.';

  @override
  String get mcpServerEnvAdd => 'افزودن متغیر';

  @override
  String get mcpServerHeaderAdd => 'افزودن سرایند';

  @override
  String get mcpServerSecretValueHint => 'مقدار';

  @override
  String get mcpServerSecretNewValueHint => 'مقدار جدید';

  @override
  String get mcpServerSecretReplace => 'جایگزینی مقدار';

  @override
  String get mcpServerSecretUndo => 'واگرد';

  @override
  String get mcpServerSecretRemovedOnSave => 'در ذخیره حذف می‌شود';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name نام متغیر معتبری نیست. از حروف، ارقام و زیرخط استفاده کنید و با رقم شروع نشود.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name را نمی‌توان تنظیم کرد. یک نام سرایند معتبر وارد کنید که اتصال خودش مدیریتش نکند.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'تغییر انتقال، مقادیر ذخیره‌شده را حذف می‌کند.';

  @override
  String get mcpServerEnabledDescription =>
      'وقتی خاموش باشد، سرور اجرا نمی‌شود و عامل‌ها ابزارهایش را نمی‌بینند.';

  @override
  String get mcpServerEditorStdioMember =>
      'روی میزبان سرور اجرا می‌شود، پس تا وقتی مالک سرور تأیید نکند شروع نمی‌شود. تغییر نحوه اجرایش دوباره تأیید می‌خواهد.';

  @override
  String get mcpServerEditorRemoteMember =>
      'تا وقتی مالک سرور تأیید نکند فقط به نشانی‌های عمومی دسترسی دارد. تغییر نحوه اتصالش دوباره تأیید می‌خواهد.';

  @override
  String get mcpServerEditorStdioOwner =>
      'روی میزبان سرور و با دسترسی کاربر سرور اجرا می‌شود. ذخیره کردن آن را تأیید می‌کند.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'ذخیره کردن، دسترسی آن به شبکه خصوصی میزبان را هم تأیید می‌کند.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center نتوانست این سرور را ذخیره کند. تنظیماتش را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get mcpServerNotFound =>
      'این سرور دیگر وجود ندارد. ممکن است کسی آن را حذف کرده باشد.';

  @override
  String get scriptToolCalls => 'فراخوانی ابزارها';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فراخوانی',
      one: '۱ فراخوانی',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count در حال اجرا';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count موفق';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count ناموفق';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count ردشده';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count لغوشده';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count در صف';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count ردشده';
  }

  @override
  String get scriptStepQueued => 'در صف';

  @override
  String get scriptStepSkipped => 'ردشده';

  @override
  String get scriptGroupLoop => 'حلقه';

  @override
  String get scriptGroupEach => 'برای هر مورد';

  @override
  String get scriptGroupParallel => 'موازی';

  @override
  String get scriptGroupFunction => 'تابع';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نمایش $count فراخوانی دیگر',
      one: 'نمایش ۱ فراخوانی دیگر',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'فراخوانی‌هایی که در اسکریپت جایی ندارند';

  @override
  String get scriptToolComputed => 'ابزار';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject، $state';
  }

  @override
  String get scriptSourceLabel => 'اسکریپت';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط',
      one: '۱ خط',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'در حال اجرا';

  @override
  String get scriptStateCompleted => 'کامل‌شده';

  @override
  String get scriptStateFailed => 'ناموفق';

  @override
  String get scriptStateTimedOut => 'مهلت تمام شد';

  @override
  String get scriptStateCancelled => 'لغوشده';

  @override
  String get scriptStateMemoryExceeded => 'حافظه تمام شد';

  @override
  String get scriptStateOutputExceeded => 'خروجی بیش از حد';

  @override
  String get scriptStateSandboxError => 'خطای سندباکس';

  @override
  String get scriptStateRefused => 'رد شده';

  @override
  String get transcriptToolDenied => 'ردشده';

  @override
  String get transcriptStatusRunningScript => 'در حال اجرای یک اسکریپت…';

  @override
  String get scriptOriginLine => 'از اسکریپتی که عامل در حال اجرای آن است';

  @override
  String get scriptOriginShow => 'نمایش اسکریپت';

  @override
  String get codeModeTitle => 'حالت کد';

  @override
  String get codeModeSubtitle =>
      'عامل‌ها می‌توانند اسکریپت کوتاهی بنویسند که ابزارهایشان را فراخوانی کند، به جای اینکه یکی‌یکی آن‌ها را فراخوانی کنند.';

  @override
  String get codeModeUnavailable => 'در دسترس نیست';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'این سرور نمی‌تواند اسکریپت اجرا کند، بنابراین عامل‌ها اینجا ابزارهایشان را یکی‌یکی فراخوانی می‌کنند. پیام سرور: $reason';
  }

  @override
  String get codeModeNoReason => 'دلیلی ارائه نشده است.';

  @override
  String get codeModeViewExecutions => 'نمایش اجراهای کد';

  @override
  String get codeModeLimitsLabel => 'محدودیت‌ها';

  @override
  String get codeModeLimitsSubtitle =>
      'یک اسکریپت تا چه مدتی و تا چه حدی می‌تواند پیش برود. پیش‌فرض‌ها برای بیشتر فضاهای کاری مناسب‌اند.';

  @override
  String get codeModeLimitsDisclosure => 'تنظیم محدودیت‌ها';

  @override
  String get codeModeLimitsAtDefaults => 'پیش‌فرض';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد تغییر کرده',
      one: '۱ مورد تغییر کرده',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'استفاده از پیش‌فرض‌ها';

  @override
  String get codeModeLimitWallClock => 'زمان هر اسکریپت';

  @override
  String get codeModeLimitWallClockHelp =>
      'زمانی که صرف انتظار برای یک شخص می‌شود، حساب نمی‌شود.';

  @override
  String get codeModeLimitCpu => 'زمان پردازنده';

  @override
  String get codeModeLimitCpuHelp => 'زمانی که خود اسکریپت صرف محاسبه می‌کند.';

  @override
  String get codeModeLimitHeap => 'حافظه';

  @override
  String get codeModeLimitHeapHelp =>
      'حافظه‌ای که اسکریپت هنگام اجرا می‌تواند استفاده کند.';

  @override
  String get codeModeLimitNestedCalls => 'تعداد فراخوانی ابزار در هر اسکریپت';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'فراخوانی‌های بیش از این رد می‌شوند و به اسکریپت دلیلش گفته می‌شود.';

  @override
  String get codeModeLimitInFlight => 'فراخوانی همزمان';

  @override
  String get codeModeLimitInFlightHelp =>
      'تعداد فراخوانی‌هایی که یک اسکریپت می‌تواند همزمان در حال اجرا داشته باشد.';

  @override
  String get codeModeLimitOutputTokens => 'خروجی که عامل می‌خواند';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'خروجی طولانی کوتاه می‌شود؛ عامل می‌تواند بقیه را در صورت درخواست بخواند.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'پیش‌فرض $defaultValue. از $min تا $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'یک عدد صحیح از $min تا $max وارد کنید.';
  }

  @override
  String get codeModeSuffixSeconds => 'ث';

  @override
  String get codeModeSuffixMebibytes => 'مگابایت';

  @override
  String get codeModeSuffixCalls => 'فراخوانی';

  @override
  String get codeModeSuffixTokens => 'توکن';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'این سرور در هر زمان حداکثر $count اسکریپت را در همه فضاهای کاری اجرا می‌کند.',
      one:
          'این سرور در هر زمان حداکثر ۱ اسکریپت را در همه فضاهای کاری اجرا می‌کند.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value میلی‌ثانیه';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value ث';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes دقیقه و $seconds ث';
  }

  @override
  String get codeModeRefusedLimitUnknown =>
      'سرور یکی از این محدودیت‌ها را نمی‌شناسد.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'یکی از این محدودیت‌ها خارج از حد مجاز سرور است.';

  @override
  String get codeModeRefusedUnknownSetting => 'سرور این تنظیم را نشناخت.';

  @override
  String get runsPageTitle => 'اجراها';

  @override
  String get runsPageSubtitle =>
      'همهٔ اجراهای عامل در این فضای کاری، از جدید به قدیم: روی چه چیزی اجرا شدند، چطور تمام شدند و گزارش‌هایشان.';

  @override
  String get runsFilterSpace => 'فضا';

  @override
  String get runsFilterConversation => 'گفتگو';

  @override
  String get runsFilterRole => 'نقش';

  @override
  String runsFilterChildrenOf(String title) {
    return 'گفتگوهای فرعی $title';
  }

  @override
  String get runsFilterModel => 'مدل';

  @override
  String get runsFilterStatus => 'وضعیت';

  @override
  String get runsFilterEndReason => 'چطور تمام شد';

  @override
  String get runsFilterAll => 'همه';

  @override
  String get runsFilterClear => 'پاک کردن فیلترها';

  @override
  String get runsEmpty => 'هیچ اجرایی مطابقت ندارد';

  @override
  String get runsEmptyDescription =>
      'به محض اینکه یک عامل کار را شروع کند، اجراها اینجا ظاهر می‌شوند.';

  @override
  String get runsLoadOlder => 'بارگذاری اجراهای قدیمی‌تر';

  @override
  String get runsAllLoaded => 'اجراهای قدیمی‌تری نیست';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'اجراهای قدیمی‌تر بارگذاری نشدند: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'اجرا در $conversation، $status، شروع‌شده در $started';
  }

  @override
  String get runsDurationRunning => 'در حال اجرا';

  @override
  String get runEndCompleted => 'تکمیل شد';

  @override
  String get runEndError => 'ناموفق';

  @override
  String get runEndStoppedByUser => 'توقف توسط یک فرد';

  @override
  String get runEndBudget => 'بودجه به پایان رسید';

  @override
  String get runEndSilence => 'بی‌پاسخ ماند';

  @override
  String get runEndUsageLimit => 'سقف استفاده';

  @override
  String get runEndServerStopped => 'سرور متوقف شد';

  @override
  String get runEndArchived => 'متوقف شد: گفتگویش بایگانی شده بود';

  @override
  String get runDetailBack => 'همهٔ اجراها';

  @override
  String get runDetailNotFound => 'این اجرا در دسترس نیست';

  @override
  String get runDetailStarted => 'شروع‌شده';

  @override
  String get runDetailEnded => 'پایان‌یافته';

  @override
  String get runDetailDuration => 'مدت';

  @override
  String get runDetailModel => 'مدل';

  @override
  String get runDetailEndReason => 'چطور تمام شد';

  @override
  String get runDetailConversation => 'گفتگو';

  @override
  String get runDetailOpenConversation => 'باز کردن گفتگو';

  @override
  String get runDetailError => 'خطا';

  @override
  String get runDetailSummary => 'خلاصه';

  @override
  String get runDetailParent => 'شروع‌شده توسط';

  @override
  String get runDetailChildren => 'اجراهایی که شروع کرده';

  @override
  String get runDetailTranscript => 'رونوشت';

  @override
  String get runDetailRawLog => 'گزارش خام';

  @override
  String get runDetailLogPath => 'فایل گزارش';

  @override
  String get runDetailCopyLogPath => 'کپی مسیر گزارش';

  @override
  String get runDetailNoLog => 'این اجرا گزارشی ننوشت';

  @override
  String get runDetailLogTrimmed => 'خطوط قدیمی‌تر توسط سرور کوتاه شدند';

  @override
  String get runDetailLogFailed => 'گزارش خوانده نشد';

  @override
  String get runDetailRecord => 'اجرا';

  @override
  String get agentsPanelViewLogs => 'نمایش گزارش‌ها';

  @override
  String get observabilityRunsButton => 'اجراها';

  @override
  String get paletteRuns => 'اجراهای عامل';

  @override
  String get codeExecutionsTitle => 'اجراهای کد';

  @override
  String get codeExecutionsSubtitle =>
      'اسکریپت‌هایی که عامل‌ها در این فضای کاری اجرا کرده‌اند، همراه با هر فراخوانی ابزار که انجام داده‌اند.';

  @override
  String get codeExecutionsEmpty => 'هنوز هیچ اسکریپتی اینجا اجرا نشده است.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'هیچ اسکریپتی با این فیلترها مطابقت ندارد.';

  @override
  String get codeExecutionsStatusFilter => 'نتیجه';

  @override
  String get codeExecutionsAllOutcomes => 'همه نتیجه‌ها';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتیجه',
      one: '۱ نتیجه',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'اسکریپت‌ها از یک اجرا';

  @override
  String get codeExecutionsScopeConversation => 'اسکریپت‌ها از یک گفتگو';

  @override
  String get codeExecutionsShowAll => 'نمایش همه';

  @override
  String get codeExecutionUntitled => 'اسکریپت بی‌عنوان';

  @override
  String get codeExecutionRecord => 'ضبط';

  @override
  String get codeExecutionBackToList => 'بازگشت به اجراهای کد';

  @override
  String get codeExecutionNotFound =>
      'این اجرای کد در این فضای کاری نیست. ممکن است همراه با اجرایش حذف شده باشد.';

  @override
  String get codeExecutionRefusedSpace =>
      'این اسکریپت در فضایی اجرا شده که شما اجازهٔ باز کردنش را ندارید، پس ضبطش پنهان می‌ماند.';

  @override
  String get codeExecutionOpenRecord => 'باز کردن ضبط';

  @override
  String get codeExecutionFactStarted => 'شروع‌شده';

  @override
  String get codeExecutionFactDuration => 'مدت';

  @override
  String get codeExecutionFactCalls => 'فراخوانی ابزارها';

  @override
  String get codeExecutionFactSurface => 'اجرا شده از طریق';

  @override
  String get codeExecutionSurfaceHarness => 'عامل داخلی';

  @override
  String get codeExecutionSurfaceMcp => 'عامل بیرونی';

  @override
  String get codeExecutionFactCpu => 'زمان پردازنده';

  @override
  String get codeExecutionFactMemory => 'بیشترین حافظه';

  @override
  String get codeExecutionOpenConversation => 'باز کردن گفتگو';

  @override
  String get codeExecutionRunScripts => 'اسکریپت‌های این اجرا';

  @override
  String get codeExecutionScript => 'اسکریپت';

  @override
  String get codeExecutionConsole => 'کنسول';

  @override
  String get codeExecutionOutputTruncated =>
      'خروجی برای جا شدن در آنچه نگه داشته می‌شود، کوتاه شد.';

  @override
  String get codeExecutionNoPayload =>
      'اسکریپت و خروجی‌اش دیگر نگه داشته نمی‌شوند.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فراخوانی ابزار',
      one: '۱ فراخوانی ابزار',
      zero: 'فراخوانی ابزارها',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'این اسکریپت هیچ ابزاری را فراخوانی نکرد.';

  @override
  String get codeExecutionCallCompleted => 'کامل‌شده';

  @override
  String get codeExecutionCallFailed => 'ناموفق';

  @override
  String get codeExecutionCallDenied => 'ردشده';

  @override
  String get codeExecutionCallCancelled => 'لغوشده';

  @override
  String get codeExecutionCallTimedOut => 'مهلت تمام شد';

  @override
  String get codeExecutionCallUnknownTool => 'ابزار ناشناخته';

  @override
  String get codeExecutionCallInvalidArgs => 'آرگومان‌های نامعتبر';

  @override
  String get codeExecutionGateAllowed => 'مجاز';

  @override
  String get codeExecutionGateApproved => 'تأییدشده توسط یک شخص';

  @override
  String get codeExecutionGateDenied => 'ردشده';

  @override
  String get codeExecutionGateNotReached => 'بررسی نشد';

  @override
  String codeExecutionCallWaited(String duration) {
    return '$duration منتظر یک شخص ماند';
  }

  @override
  String get codeExecutionCallArguments => 'آرگومان‌ها';

  @override
  String get codeExecutionCallResult => 'نتیجه';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'برگشت $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بایت',
      one: '۱ بایت',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'اسکریپت خطایی پرتاب کرد که هیچ‌چیز آن را مدیریت نکرد.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'اسکریپت $name پرتاب کرد که هیچ‌چیز آن را مدیریت نکرد.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'اسکریپت منتظر چیزی ماند که هرگز تمام نمی‌شود.';

  @override
  String get codeExecutionEndedCpu => 'اسکریپت زمان پردازنده‌اش تمام شد.';

  @override
  String get codeExecutionEndedHeap => 'اسکریپت به حد مجاز حافظه‌اش رسید.';

  @override
  String get codeExecutionEndedOutput => 'اسکریپت بیش از حد مجاز خروجی نوشت.';

  @override
  String get codeExecutionEndedDeadline => 'زمان اسکریپت تمام شد.';

  @override
  String get codeExecutionEndedCancelled => 'اسکریپت پیش از پایان لغو شد.';

  @override
  String get codeExecutionEndedShutdown => 'سرور هنگام اجرای اسکریپت خاموش شد.';

  @override
  String get codeExecutionEndedServerStopped =>
      'سرور هنگام اجرای اسکریپت متوقف شد. ضبط با شروع دوباره سرور بسته شد.';

  @override
  String get codeExecutionEndedInternal =>
      'برنامه‌ی اجراکننده‌ی اسکریپت به‌خودی‌خود خطا داد.';

  @override
  String get codeExecutionEndedStart =>
      'برنامه‌ی اجراکننده‌ی اسکریپت نتوانست شروع شود.';

  @override
  String get codeExecutionEndedLockdown =>
      'برنامه‌ی اجراکننده‌ی اسکریپت نتوانست خودش را کاملاً محدود کند، بنابراین اسکریپت اجرا نشد.';

  @override
  String get codeExecutionEndedExited =>
      'برنامه‌ی اجراکننده‌ی اسکریپت پیش از پایان اسکریپت متوقف شد.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'برنامه‌ی اجراکننده‌ی اسکریپت قواعد اجرایش را شکست و متوقف شد.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'برنامه‌ی اجراکننده‌ی اسکریپت پاسخ نداد و متوقف شد.';

  @override
  String get codeExecutionEndedHostError => 'سرور هنگام اجرای اسکریپت خطا داد.';

  @override
  String get codeExecutionRunningNote =>
      'هنوز در حال اجراست. فراخوانی‌های ابزارش با پایان هرکدام اینجا ظاهر می‌شوند و نتیجه‌اش وقتی تمام شود.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'اسکریپت‌های هر فضای کاری حداکثر $count مورد از آن‌ها را استفاده می‌کنند.',
      one:
          'اسکریپت‌های هر فضای کاری حداکثر ۱ مورد از آن‌ها را استفاده می‌کنند.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'هدف';

  @override
  String get wakeOriginGoalCheck => 'بررسی هدف';

  @override
  String get wakeOriginGoalReview => 'بازبینی هدف';

  @override
  String get wakeOriginSchedule => 'زمان‌بندی';

  @override
  String get wakeOriginWatch => 'پایش';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'پاسخ از گفتگوی والد',
      'other': 'پاسخ از $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'پاسخ';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'پیام از گفتگوی والد',
      'other': 'پیام از $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'پیام';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'کار تمام‌شده از گفتگوی والد',
      'other': 'کار تمام‌شده از $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'کار تمام‌شده';

  @override
  String get wakeOriginLimitReset => 'بازنشانی محدودیت';

  @override
  String get wakeOriginRecovery => 'بازیابی';

  @override
  String get wakeOriginAssignment => 'واگذاری';

  @override
  String get wakeOriginPipelineStep => 'مرحله پایپ‌لاین';

  @override
  String get wakeOriginImprovementReview => 'بازبینی بهبود';

  @override
  String get wakeKindStopped => 'نگه داشته شد، چون یک شخص اجرا را متوقف کرد.';

  @override
  String get wakeKindAttempts => 'ارسال سه بار ناموفق بود.';

  @override
  String get wakeKindAgentDeleted => 'گفتگو دیگر وجود ندارد.';

  @override
  String get wakeKindAgentNotDispatchable => 'گفتگوی فرعی بسته شده است.';

  @override
  String get wakeKindConversationArchived => 'گفتگو بایگانی شده است.';

  @override
  String get wakeKindPersonRemoved =>
      'شخصی که این برای او کار می‌کند فضای کاری را ترک کرده است.';

  @override
  String get wakeKindBudgetBlocked => 'یک بودجه اجرا را مسدود می‌کند.';

  @override
  String get wakeKindTakeOver =>
      'یک شخص درخت کار (worktree) را در اختیار گرفته است.';

  @override
  String get wakeKindRateCapConversation =>
      'این گفتگو در ساعت گذشته از بیدارباش‌ها 30 اجرا شروع کرده است.';

  @override
  String get wakeKindRateCapWorkspace =>
      'این فضای کاری در ساعت گذشته از بیدارباش‌ها 300 اجرا شروع کرده است.';

  @override
  String get wakeKindLiveRunNoInput => 'اجرای زنده عامل اینجا ورودی نمی‌پذیرد.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'اجرای زنده عامل اینجا به شکل دیگری اجرا می‌شود، پس این بعد از آن اجرای خودش را شروع می‌کند.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'اجرای زنده عامل اینجا از طرف شخص دیگری است، پس این بعد از آن اجرای خودش را شروع می‌کند.';

  @override
  String get wakeKindDispatchRefused => 'اجرا نتوانست شروع شود.';

  @override
  String get wakeKindSandboxUnavailable =>
      'برای اجرای فقط‌خواندنی سندباکسی در دسترس نیست.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'بک‌اند این عامل نمی‌تواند اجرا را فقط‌خواندنی نگه دارد.';

  @override
  String get wakeKindServerStopped => 'راه‌اندازی مجدد سرور اجرا را متوقف کرد.';

  @override
  String get wakeKindServerRestarted =>
      'سرور در حین اجرای یک شخص راه‌اندازی مجدد شد.';

  @override
  String get wakeKindGuardFailed => 'یک بررسی پیش از ارسال ناموفق بود.';

  @override
  String get wakeKindLimit => 'در انتظار بازنشانی محدودیت مصرف ارائه‌دهنده.';

  @override
  String get wakeKindLimitRunLive => 'در انتظار پایان اجرای در محدودیت مصرف.';

  @override
  String get wakeKindWakeMissed => 'در زمانی که سرور خاموش بود از دست رفت.';

  @override
  String get wakeKindPipelineRunEnded => 'اجرای پایپ‌لاینش پایان یافت.';

  @override
  String get wakeKindGoalEnded => 'هدفش پایان یافت.';

  @override
  String get wakeKindGoalBudgetExhausted => 'هدفش بودجه‌اش را مصرف کرد.';

  @override
  String get wakeKindGoalReviewStale =>
      'از زمانی که این بازبینی خواسته شد، هدف تغییر کرده است.';

  @override
  String get wakeKindGoalPaused => 'هدفش مکث شده است.';

  @override
  String get wakeKindGoalHeld => 'هدفش نگه‌داشته شده است.';

  @override
  String get wakeKindGoalStopped => 'هدفش متوقف شد.';

  @override
  String get wakeKindAskSettled =>
      'پرسشی که به آن پاسخ می‌دهد قبلاً تکلیفش روشن شده بود.';

  @override
  String get wakeKindRuleEnded => 'زمان‌بندی‌اش پایان یافت.';

  @override
  String get wakeKindUnknown => 'به دلیلی که این نسخه نام نمی‌برد:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بیدارباش در انتظار',
      one: '1 بیدارباش در انتظار',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'موعد $time';
  }

  @override
  String get wakeStripDueNow => 'هم‌اکنون موعد است';

  @override
  String get wakeStripHeld => 'نگه‌داشته‌شده';

  @override
  String wakeStripExpires(String time) {
    return 'انقضا $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'تلاش $attempt';
  }

  @override
  String get wakeStripCancel => 'لغو بیدارباش';

  @override
  String get wakeStripDeliverNow => 'ارسال همین حالا';

  @override
  String get wakeStripResume => 'ازسرگیری';

  @override
  String get wakeStripDismiss => 'نادیده گرفتن';

  @override
  String get wakeStripResumeAll => 'ازسرگیری همه';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'فقط شخصی که این اجرا مال اوست می‌تواند آن را ازسرگیری کند.';

  @override
  String get wakeReceiptStarted => 'یک اجرا شروع شد.';

  @override
  String get wakeReceiptPushed => 'به اجرای زنده تحویل داده شد.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'هنوز در انتظار است. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'ارسال نشد. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'قبلاً ارسال شده بود.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بیدارباش ازسرگرفته شد.',
      one: '1 بیدارباش ازسرگرفته شد.',
      zero: 'چیزی ازسرگرفته نشد.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'این بیدارباش از طرف شخص دیگری عمل می‌کند. فقط او می‌تواند آن را ارسال یا ازسرگیری کند.';

  @override
  String get wakeRefusalSettled => 'این بیدارباش قبلاً تکلیفش روشن شده است.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پیام نگه‌داشته‌شده',
      one: '1 پیام نگه‌داشته‌شده',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'ارسال پیام‌های نگه‌داشته‌شده';

  @override
  String get heldSteeringDelete => 'حذف پیام نگه‌داشته‌شده';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پیام نگه‌داشته‌شده ارسال شد.',
      one: '1 پیام نگه‌داشته‌شده ارسال شد.',
      zero: 'چیزی نگه داشته نشده بود.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'بررسی‌کننده را برای $countString مورد در انتظار بیدار کرد',
      'unnamed': 'عامل این گفتگو را برای $countString مورد در انتظار بیدار کرد',
      'other': '$agent را برای $countString مورد در انتظار بیدار کرد',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'بررسی‌کننده را بیدار کرد',
      'unnamed': 'عامل این گفتگو را بیدار کرد',
      'other': '$agent را بیدار کرد',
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
      'checker': 'بیدارباشی برای بررسی‌کننده ارسال نشد.',
      'unnamed': 'بیدارباشی برای عامل این گفتگو ارسال نشد.',
      'other': 'بیدارباشی برای $agent ارسال نشد.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'بیدارباشی برای بررسی‌کننده در زمانی که سرور خاموش بود از دست رفت.',
      'unnamed':
          'بیدارباشی برای عامل این گفتگو در زمانی که سرور خاموش بود از دست رفت.',
      'other': 'بیدارباشی برای $agent در زمانی که سرور خاموش بود از دست رفت.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'زمان‌بندی برای عامل این گفتگو تنظیم شد.',
      'other': 'زمان‌بندی برای $agent تنظیم شد.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'زمان‌بندی عامل این گفتگو پایان یافت.',
      'other': 'زمان‌بندی $agent پایان یافت.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'باز کردن زمان‌بندی';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'عامل این گفتگو این یادداشت را با کلمات خودش برای خودش گذاشت:',
      'other': '$agent این یادداشت را با کلمات خودش برای خودش گذاشت:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'یادآوری‌ای که یک شخص تنظیم کرد:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'در محدودیت مصرف $provider مکث شد. محدودیت در $time بازنشانی می‌شود.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'در محدودیت مصرف $provider مکث شد. در $time خودبه‌خود ازسر گرفته می‌شود.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'بعد از محدودیت مصرف $provider ازسر گرفته شد.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'دیگر در محدودیت مصرف $provider در انتظار نیست.';
  }

  @override
  String get workFeedLimitParkResume => 'ازسرگیری';

  @override
  String get workFeedLimitParkCancel => 'لغو';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'وضعیتی که پس از فشرده‌سازی گفتگو به عامل این گفتگو داده شد',
      'other': 'وضعیتی که پس از فشرده‌سازی گفتگو به $agent داده شد',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'نمایش جزئیات';

  @override
  String get workFeedHideDetails => 'پنهان کردن جزئیات';

  @override
  String get workFeedCommandRefused => 'این فرمان رد شد.';

  @override
  String get wakeRuleEndFired => 'یک بار اجرا شد.';

  @override
  String get wakeRuleEndExpired => 'به تاریخ پایانش رسید.';

  @override
  String get wakeRuleEndRunCap => 'اجراهایش تمام شد.';

  @override
  String get wakeRuleEndCostCap => 'به سقف هزینه‌اش رسید.';

  @override
  String get wakeRuleEndGoalEnded => 'هدفش پایان یافت.';

  @override
  String get wakeRuleEndCancelled => 'لغو شد.';

  @override
  String get wakeRuleEndMemberRemoved => 'شخص مربوطه فضای کاری را ترک کرد.';

  @override
  String get wakeRuleEndInvalidRow => 'تنظیمات ذخیره‌شده‌اش خوانده نشد.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'فاصله زمانی خیلی کوتاه است. یک فاصله بلندتر انتخاب کنید.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'آن زمان خیلی نزدیک است. یک زمان دیرتر انتخاب کنید.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'این زنجیره بیدارباش‌ها اجراها یا زمانش را مصرف کرده است.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'شما نمی‌توانید آنچه را این پایش می‌کند بخوانید.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'یک پایان تعیین کنید، مثلاً --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'این گفتگو هم‌اکنون به اندازه مجازش زمان‌بندی دارد.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'زمان خوانده نمی‌شود.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'یادداشت خیلی طولانی است.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'پایان خیلی دور است.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'یکی از محدودیت‌های اجرا، روز یا بودجه خارج از محدوده است.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'فقط یک حلقه می‌تواند زمان بعدی خودش را انتخاب کند.';

  @override
  String get wakeRuleRefusalWatchRefused => 'این قابل پایش نیست.';

  @override
  String get wakeRuleRefusalRuleEnded => 'این زمان‌بندی قبلاً پایان یافته است.';

  @override
  String get wakeRuleRefusalNotYours => 'این زمان‌بندی متعلق به شخص دیگری است.';

  @override
  String get workRefusalUnknown => 'سرور این را رد کرد:';

  @override
  String get goalRefusalAlreadyActive => 'این گفتگو هم‌اکنون یک هدف فعال دارد.';

  @override
  String get goalRefusalNotInReview => 'این هدف منتظر بازبینی نیست.';

  @override
  String get goalRefusalEvidenceIncomplete => 'شواهد هدف ناقص است.';

  @override
  String get goalRefusalClaimPending =>
      'ادعای انجام‌شدن آن هنوز در حال بررسی است.';

  @override
  String get goalRefusalNotActiveSegment =>
      'این هدف هیچ بخشی در حال اجرا ندارد.';

  @override
  String get goalRefusalNotYours =>
      'فقط شخصی که این هدف را شروع کرده می‌تواند این کار را انجام دهد.';

  @override
  String get goalRefusalNotPaused => 'ابتدا هدف را مکث کنید.';

  @override
  String get goalRefusalContractInvalid => 'قرارداد هدف خوانده نمی‌شود.';

  @override
  String get goalRefusalCommandInvalid => 'این فرمان /goal خوانده نمی‌شود.';

  @override
  String goalCardWorking(int segment) {
    return 'در حال کار · بخش $segment';
  }

  @override
  String get goalCardWaiting => 'انتظار برای بیدارباش بعدی‌اش';

  @override
  String get goalCardVerifying => 'در حال بررسی انجام‌شدنش';

  @override
  String goalCardLimitUntil(String time) {
    return 'در محدودیت مصرف مکث شد · ازسرگیری $time';
  }

  @override
  String get goalCardLimit => 'در محدودیت مصرف مکث شد';

  @override
  String get goalCardPerson => 'نیازمند یک شخص';

  @override
  String get goalCardByPerson => 'توسط یک شخص مکث شد';

  @override
  String get goalCardNeedsReview =>
      'در انتظار بازبینی: می‌گوید انجام شده و هیچ چیزی تأییدش نکرده است';

  @override
  String goalCardSegments(int run, int max) {
    return 'بخش $run از $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'بخش $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent از $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time مانده';
  }

  @override
  String get goalCardOverdue => 'از مهلتش گذشته است';

  @override
  String get goalCardDoneMeans => 'معنای انجام‌شدن';

  @override
  String get goalCardChecks => 'بررسی‌ها';

  @override
  String get goalCardCheckPassed => 'موفق';

  @override
  String goalCardCheckFailed(int code) {
    return 'ناموفق · کد خروج $code';
  }

  @override
  String get goalCardCheckTimedOut => 'مهلت تمام شد';

  @override
  String get goalCardCheckNotRerun => 'دوباره اجرا نشد: چیزی تغییر نکرده بود';

  @override
  String get goalCardCheckBroken => 'قابل اجرا نیست';

  @override
  String get goalCardCheckNotRun => 'هنوز اجرا نشده';

  @override
  String get goalCardCriterionMet => 'برآورده شد';

  @override
  String get goalCardCriterionUnmet => 'برآورده نشد';

  @override
  String get goalCardCriterionCannotTell => 'نمی‌توان تشخیص داد';

  @override
  String get goalCardVerdictPass => 'آخرین بررسی: انجام شده';

  @override
  String get goalCardVerdictFail => 'آخرین بررسی: انجام نشده';

  @override
  String get goalCardVerdictCannotVerify => 'آخرین بررسی: مشخص نشد';

  @override
  String get goalCardConcerns => 'نگرانی‌ها';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'تأیید شده توسط $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'خودش تأیید کرد (بررسی‌کننده جداگانه‌ای نبود)';

  @override
  String get goalCardClosedByPerson => 'یک شخص بدون بررسی موفق آن را بست';

  @override
  String get goalCardNoMachineCheck => 'بررسی خودکار ندارد';

  @override
  String get goalCardAddCheck => 'افزودن بررسی';

  @override
  String get goalCardOpen => 'باز کردن هدف';

  @override
  String get goalCardApprove => 'تأیید تکمیل';

  @override
  String get goalCardApproveTitle => 'این هدف به‌عنوان انجام‌شده بسته شود؟';

  @override
  String get goalCardApproveBody =>
      'هیچ بررسی‌ای آن را تأیید نکرده است. شما بر اساس گفته خودتان آن را می‌بندید و هدف ثبت می‌کند که یک شخص بدون تأیید آن را بسته است.';

  @override
  String get goalCardApproveConfirm => 'بستن به‌عنوان انجام‌شده';

  @override
  String get goalCardResumeNotYours =>
      'ازسرگیری آن یا افزایش بودجه‌اش با کسی است که آن را شروع کرده است.';

  @override
  String get goalHoldDetailStalled => 'در بخش‌های آخرش پیشرفتی نبوده است.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'در انتظار، بعد از بخش‌هایی بدون پیشرفت.';

  @override
  String get goalHoldDetailVerificationFailed => 'آخرین بررسی ناموفق بود.';

  @override
  String get goalHoldDetailCannotVerify =>
      'بررسی‌کننده نتوانست تشخیص دهد که آیا انجام شده است یا نه.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'برای اجرای بررسی‌هایش سندباکسی در دسترس نیست.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'عامل بررسی‌کننده‌اش در دسترس نیست. بررسی‌کننده دیگری انتخاب کنید، سپس ازسرگیری کنید.';

  @override
  String get goalHoldDetailCheckBroken => 'این بررسی قابل اجرا نیست:';

  @override
  String get goalHoldDetailWakeSkipped => 'بیدارباشش ارسال نشد.';

  @override
  String get goalHoldDetailClaimPending =>
      'ادعایش مبنی بر انجام‌شدن منتظر یک بررسی است.';

  @override
  String get goalHoldDetailUnanswered =>
      'یک پرسش یا درخواست تأیید از یک شخص بی‌پاسخ ماند.';

  @override
  String get goalHoldDetailLimitParks =>
      'خیلی زیاد به محدودیت‌های مصرف خورده است. آن را بررسی کنید، سپس ازسرگیری کنید.';

  @override
  String get goalHoldDetailInput => 'در انتظار پاسخ در گفتگو.';

  @override
  String get slashHintGoal =>
      'روی یک هدف کار کنید تا انجام شود. پرچم‌ها: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'یک کار را در هر فاصله زمانی یا با سرعت عامل تکرار کنید';

  @override
  String get slashHintSchedule =>
      'کار را بعداً اجرا کنید: مثلاً بعد از 2h، ساعت 09:00 یا با cron';

  @override
  String get slashHintRefine =>
      'کار این گفتگو را بازبینی کنید و بهبودها را پیشنهاد دهید';

  @override
  String get notifGoalCompleted => 'هدف انجام شد';

  @override
  String get notifGoalFailed => 'هدف ناموفق شد';

  @override
  String get notifGoalCancelled => 'هدف لغو شد';

  @override
  String get notifGoalBudgetExhausted => 'هدف بودجه‌اش را مصرف کرد';

  @override
  String get notifGoalNeedsReview => 'یک هدف منتظر بازبینی شماست';

  @override
  String get notifGoalNeedsPerson => 'یک هدف به شما نیاز دارد';

  @override
  String get notifGoalOnHold => 'یک هدف نگه‌داشته شده است';

  @override
  String get notifWakeRuleEnded => 'یک زمان‌بندی پایان یافت';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد منتظر شماست',
      one: '1 مورد منتظر شماست',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بهبود پیشنهاد شد',
      one: 'یک بهبود پیشنهاد شد',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'یک اجرای پایپ‌لاین در بودجه‌اش نگه داشته شد';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return '$spent از $cap خرج شده است';
  }

  @override
  String get inboxGoalNeedsReview => 'هدف منتظر بازبینی است';

  @override
  String get inboxGoalNeedsPerson => 'هدف به شما نیاز دارد';

  @override
  String get inboxImprovementProposed => 'بهبود پیشنهاد شد';

  @override
  String get improvementRefusalAlreadyDecided =>
      'کسی قبلاً درباره این پیشنهاد تصمیم گرفته است.';

  @override
  String get improvementRefusalCampaignRequired =>
      'این تغییر با مهارت فعلی ارزیابی را نگذرانده است، یا مهارت پس از اندازه‌گیری تغییر کرده است. ارزیابی را دوباره اجرا کنید.';

  @override
  String get improvementRefusalChangedSince =>
      'هدف از زمان پیشنهاد تغییر کرده است. آن را رد کنید تا عامل دوباره پیشنهاد دهد.';

  @override
  String get improvementRefusalTargetMissing =>
      'آنچه این پیشنهاد تغییر می‌دهد دیگر وجود ندارد.';

  @override
  String get improvementRefusalCampaignState =>
      'ارزیابی در وضعیت فعلی‌اش نمی‌تواند شروع یا تمام شود.';

  @override
  String get improvementRefusalReviewCooldown =>
      'این گفتگو اخیراً بازبینی شده است. بعداً دوباره امتحان کنید.';

  @override
  String get improvementRefusalAdminRequired =>
      'فقط مدیر فضای کاری می‌تواند درباره این پیشنهاد تصمیم بگیرد.';

  @override
  String get improvementKindMemoryFact => 'واقعیت حافظه';

  @override
  String get improvementKindPolicy => 'سیاست';

  @override
  String get improvementKindSkillEdit => 'تغییر مهارت';

  @override
  String get improvementKindSkillNew => 'مهارت جدید';

  @override
  String get improvementScopeRepository => 'این مخزن';

  @override
  String get improvementScopeWorkspace => 'کل فضای کاری';

  @override
  String get improvementStatusProposed => 'پیشنهادشده';

  @override
  String get improvementStatusAccepted => 'پذیرفته‌شده';

  @override
  String get improvementStatusRejected => 'ردشده';

  @override
  String get improvementStatusRolledBack => 'برگشت داده شد';

  @override
  String get improvementStatusExpired => 'منقضی شد';

  @override
  String get improvementOperationAdd => 'افزودن';

  @override
  String get improvementOperationReplace => 'جایگزین می‌کند';

  @override
  String get improvementOperationRemove => 'حذف می‌کند';

  @override
  String scheduleTriggerOnce(String time) {
    return 'یک‌بار، $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'هر $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'طبق زمان‌بندی $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'وقتی عامل انتخاب کند، با فاصله 1 تا 60 دقیقه';

  @override
  String get scheduleTriggerPrChecks => 'وقتی بررسی‌های درخواست ادغام تمام شود';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'وقتی بررسی‌های $pr تمام شود';
  }

  @override
  String get scheduleTriggerPrReview =>
      'وقتی درخواست ادغام بازبینی یا پاسخ بگیرد';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'وقتی $pr بازبینی یا پاسخ بگیرد';
  }

  @override
  String get scheduleTriggerPrMerged => 'وقتی درخواست ادغام انجام شود';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'وقتی $pr ادغام شود';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'وقتی یک وظیفه محیط خاتمه یابد یا آماده شود';

  @override
  String scheduleTriggerTicket(String id) {
    return 'وقتی تیکت $id تکلیفش روشن شود';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'وقتی اجرای پایپ‌لاین $id پایان یابد';
  }

  @override
  String get goalNextWaiting => 'وقتی چیزی که منتظرش است برسد ادامه می‌دهد.';

  @override
  String get goalNextVerifying =>
      'وقتی بررسی‌ها و بازبینی تمام شود، کامل می‌شود یا به کار ادامه می‌دهد.';

  @override
  String get goalNextLimit =>
      'وقتی محدودیت مصرف بازنشانی شود ازسر گرفته می‌شود.';

  @override
  String get goalNextPerson =>
      'وقتی کسی به پرسش یا درخواست تأییدش پاسخ دهد ادامه می‌دهد.';

  @override
  String get goalNextByPerson =>
      'تا وقتی کسی آن را ازسر نگیرد، مکث‌شده می‌ماند.';

  @override
  String get goalNextNeedsReview =>
      'آن را به‌عنوان انجام‌شده تأیید کنید، یا برای ادامه کار ازسرش بگیرید.';

  @override
  String get goalNextWorking =>
      'بخش به بخش کار می‌کند تا انجام شود یا به محدودیتی برسد.';

  @override
  String get goalContractAddCheck => 'افزودن بررسی';

  @override
  String goalContractChecksFull(int max) {
    return 'یک هدف حداکثر $max بررسی دارد.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count از $max بررسی';
  }

  @override
  String get goalContractCheckTaskHint => 'نام وظیفه محیط، مثلاً test';

  @override
  String get goalContractCheckCommandHint => 'فرمان، مثلاً make test';

  @override
  String get goalContractCheckWhere => 'محل اجرا';

  @override
  String get goalContractCheckInWorktree => 'در درخت کار';

  @override
  String get goalContractCheckInEnvironment => 'وظیفه محیط';

  @override
  String get goalContractSecondsSuffix => 'ث';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 تا $max ثانیه';
  }

  @override
  String get goalContractRemoveCheck => 'حذف بررسی';

  @override
  String get goalContractDoneMeans => 'معنای انجام‌شدن';

  @override
  String get goalContractDoneMeansHelp =>
      'هر معیار یک چیز است که بازبین می‌تواند تأیید کند.';

  @override
  String get goalContractCriterionHint =>
      'یادداشت‌های انتشار هر تغییر ادغام‌شده را فهرست می‌کند';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'حداکثر $max نویسه.';
  }

  @override
  String get goalContractRemoveCriterion => 'حذف معیار';

  @override
  String get goalContractAddCriterion => 'افزودن معیار';

  @override
  String goalContractCriteriaFull(int max) {
    return 'یک هدف حداکثر $max معیار دارد.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count از $max معیار';
  }

  @override
  String get goalContractChecks => 'بررسی‌ها';

  @override
  String get goalContractChecksHelp =>
      'سرور این‌ها را اجرا می‌کند وقتی عامل بگوید کار تمام شده است. هدفی که بررسی ندارد فقط به بازبینی تکیه می‌کند.';

  @override
  String get goalContractBoundaries => 'مرزها';

  @override
  String get goalContractBoundariesHint => 'API عمومی را تغییر ندهید';

  @override
  String get goalContractStopWhen => 'توقف و پرسیدن وقتی';

  @override
  String get goalContractStopWhenHint => 'یک مهاجرت داده‌ها را حذف می‌کند';

  @override
  String get goalContractEditTitle => 'ویرایش معنای انجام‌شدن';

  @override
  String get goalCheckerLabel => 'بررسی‌کننده';

  @override
  String get goalCheckerNone => 'بدون بررسی‌کننده جداگانه';

  @override
  String get goalCheckerNoneWeaker =>
      'بدون بررسی‌کننده جداگانه، عامل کار خودش را بازبینی می‌کند و موارد کمتری را می‌گیرد.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'مثلاً $agent: بررسی‌کننده‌ای از ارائه‌دهنده‌ای دیگر کمتر احتمال دارد نقاط کور مشترک داشته باشد.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'بررسی‌کننده‌ای از ارائه‌دهنده‌ای متفاوت با عامل هدف، کمتر احتمال دارد نقاط کور آن را داشته باشد.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return '$spent از $cap خرج شده است.';
  }

  @override
  String get raiseCapNewCap => 'سقف جدید به دلار';

  @override
  String raiseCapMustExceed(String cap) {
    return 'بیشتر از $cap وارد کنید.';
  }

  @override
  String get raiseCapConfirm => 'افزایش سقف';

  @override
  String goalPursuedBy(String agent) {
    return 'پیگیری‌شده توسط $agent';
  }

  @override
  String get goalOpenConversation => 'باز کردن گفتگو';

  @override
  String goalStarted(String time) {
    return 'شروع شد $time';
  }

  @override
  String get goalStopTitle => 'این هدف متوقف شود؟';

  @override
  String get goalStopBody =>
      'عامل برای همیشه روی آن کار را متوقف می‌کند. کار تاکنونش در گفتگو باقی می‌ماند.';

  @override
  String get goalRaiseBudgetTitle => 'افزایش بودجه و ازسرگیری';

  @override
  String get goalRaiseBudgetAction => 'افزایش بودجه';

  @override
  String get goalSectionNow => 'اکنون';

  @override
  String get goalFactSegments => 'بخش‌ها';

  @override
  String get goalFactMoney => 'خرج‌شده';

  @override
  String get goalFactDeadline => 'مهلت';

  @override
  String get goalFactNoProgress => 'بدون پیشرفت';

  @override
  String get goalNoDeadline => 'ندارد';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time، $left مانده';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بخش آخر پیشرفتی نداشتند',
      one: 'بخش آخر پیشرفتی نداشت',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'هدف';

  @override
  String get goalSectionContract => 'معنای انجام‌شدن';

  @override
  String get goalContractPauseFirst =>
      'برای تغییر معنای انجام‌شدن یا بررسی‌کننده، هدف را مکث کنید.';

  @override
  String get goalContractEdit => 'ویرایش';

  @override
  String get goalCheckerChange => 'تغییر بررسی‌کننده';

  @override
  String get goalContractNone =>
      'هنوز چیزی نوشته نشده است. عامل تشخیص می‌دهد کی کار تمام شده است.';

  @override
  String get goalCheckerSelf =>
      'بدون بررسی‌کننده جداگانه: عامل کار خودش را تأیید می‌کند.';

  @override
  String goalCheckerIs(String agent) {
    return 'بررسی‌شده توسط $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'در درخت کار، تا $seconds ث';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'وظیفه محیط، تا $seconds ث';
  }

  @override
  String get goalSectionVerification => 'تأیید';

  @override
  String get goalNotVerifiedYet =>
      'هنوز تأیید نشده است. عامل نگفته که کار تمام شده است.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'دور $round از $total، $time';
  }

  @override
  String get goalVerificationClaim => 'آنچه عامل ادعا می‌کند';

  @override
  String get goalCheckOutputTail => 'خروجی (آخرین خطوط)';

  @override
  String goalCheckExitCode(int code) {
    return 'موفق · کد خروج $code';
  }

  @override
  String get goalVerificationReview => 'بازبینی';

  @override
  String get goalVerificationNoVerdict => 'هنوز بازبینی‌ای نیست.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'زمان‌بندی‌ها و بیدارباش‌ها';

  @override
  String get goalNoSchedules => 'زمان‌بندی یا بیدارباش در انتظاری نیست.';

  @override
  String get goalPendingWakes => 'بیدارباش‌های در انتظار';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'این هدف وجود ندارد، یا در فضایی است که شما نمی‌توانید بازش کنید.';

  @override
  String get scheduleStatusActive => 'فعال';

  @override
  String get scheduleStatusPaused => 'مکث‌شده';

  @override
  String get scheduleStatusEnded => 'پایان‌یافته';

  @override
  String get scheduleWhenBusySkip =>
      'وقتی عامل مشغول است، این اجرا را رد می‌کند';

  @override
  String get scheduleWhenBusyQueue => 'تا وقتی عامل آزاد شود صبر می‌کند';

  @override
  String get scheduleDeliverRun => 'یک اجرای عامل شروع می‌کند';

  @override
  String get scheduleDeliverNotify => 'فقط اطلاع می‌دهد';

  @override
  String get scheduleNew => 'زمان‌بندی جدید';

  @override
  String get schedulesEmpty => 'زمان‌بندی یا پایشی نیست';

  @override
  String get schedulesEmptyHint =>
      'عامل‌ها آن‌ها را با /loop و /schedule تنظیم می‌کنند، یا می‌توانید یکی بسازید.';

  @override
  String scheduleOwnedBy(String name) {
    return 'مالک: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs اجرا',
      one: '1 اجرا',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips رد شدن',
      one: '1 رد شدن',
      zero: 'بدون رد شدن',
    );
    return '$_temp0، $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'پایان $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'نگه‌داشته‌شده از $time: گفتگو متوقف شد. یک پیام در آن، یا از سرگیری بیدارباش‌های نگه‌داشته‌شده‌اش، اجازه می‌دهد دوباره اجرا شود.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'بعدی: $times';
  }

  @override
  String get schedulesTitle => 'زمان‌بندی‌ها';

  @override
  String get schedulesSubtitle =>
      'زمان‌بندی‌ها، حلقه‌ها و پایش‌هایی که عامل‌ها را بیدار می‌کنند.';

  @override
  String get scheduleWhenLabel => 'زمان اجرا';

  @override
  String get scheduleWhenEvery => 'مکرر، هر…';

  @override
  String get scheduleWhenCron => 'بر اساس یک عبارت cron';

  @override
  String get scheduleWhenOnceIn => 'یک‌بار، بعد از…';

  @override
  String get scheduleWhenOnceAt => 'یک‌بار، در اولین… بعدی';

  @override
  String get scheduleDurationLabel => 'فاصله';

  @override
  String get scheduleDurationHelp =>
      'از s، m، h یا d استفاده کنید، مثلاً 30m یا 1h30m. تکرارها حداقل 60 s از هم فاصله دارند.';

  @override
  String get scheduleDurationInvalid =>
      'این یک مدت زمان نیست، مثلاً 30m یا 2h.';

  @override
  String get scheduleHour => 'ساعت';

  @override
  String get scheduleMinute => 'دقیقه';

  @override
  String get scheduleCronLabel => 'Cron (دقیقه ساعت روز ماه روز‌هفته)';

  @override
  String get scheduleCronInvalid =>
      'این یک عبارت cron با پنج فیلد که اجرا شود نیست.';

  @override
  String get scheduleTimeInvalid =>
      'این زمانی در آینده نیست، مانند 09:00 یا 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 تا $max روز.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option گزینهٔ معتبری نیست.';
  }

  @override
  String get scheduleLimits => 'محدودیت‌ها';

  @override
  String get schedulePresetWeekdays => 'روزهای هفته ساعت 09:00';

  @override
  String get schedulePresetDaily => 'هر روز ساعت 09:00';

  @override
  String get schedulePresetHourly => 'هر ساعت، سر ساعت';

  @override
  String get scheduleZoneLabel => 'منطقه زمانی';

  @override
  String get scheduleZoneHelp => 'خالی یعنی منطقه زمانی فضای کاری.';

  @override
  String get scheduleZoneInvalid =>
      'این یک منطقه زمانی نیست، مثلاً Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'زمان‌بندی جدید';

  @override
  String get scheduleSpaceLabel => 'فضا';

  @override
  String get scheduleSpaceHint => 'یک فضا انتخاب کنید';

  @override
  String get scheduleConversationLabel => 'گفتگو';

  @override
  String get scheduleConversationHint => 'یک گفتگو انتخاب کنید';

  @override
  String get scheduleNoteLabel => 'هر اجرا از چه شروع می‌شود';

  @override
  String get scheduleNoteHint =>
      'آنچه شب تغییر کرده را خلاصه کنید و هر مورد مسدودشده را علامت بزنید.';

  @override
  String get scheduleExpiresInDays => 'پایان بعد از (روز)';

  @override
  String get scheduleExpiresInDaysHelp => 'خالی: 30 روز، حداکثر 365.';

  @override
  String get scheduleMaxRuns => 'سقف اجرا';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'خالی: بدون سقف، حداکثر $max.';
  }

  @override
  String get scheduleCostCap => 'سقف هزینه (دلار)';

  @override
  String get scheduleCostCapHelp => 'خالی: پیش‌فرض فضای کاری.';

  @override
  String get scheduleWhenBusyLabel => 'اگر عامل مشغول باشد';

  @override
  String get scheduleWhenBusyDefault => 'پیش‌فرض این نوع';

  @override
  String get scheduleDeliverLabel => 'هر اجرا';

  @override
  String get scheduleCreate => 'ایجاد زمان‌بندی';

  @override
  String get scheduleExtendTitle => 'تمدید این زمان‌بندی';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'پایانش $current است. حداکثر تا $latest می‌تواند ادامه داشته باشد.';
  }

  @override
  String get scheduleExtendDays => 'افزودن روز';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'حداکثر تا $latest می‌تواند پایان یابد.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 تا $max اجرا.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'حداقل 1 دلار و حداکثر $max.';
  }

  @override
  String get scheduleExtend => 'تمدید';

  @override
  String get scheduleRemoveTitle =>
      'این زمان‌بندی پایان‌یافته از فهرست حذف شود؟';

  @override
  String get scheduleDeleteTitle => 'این زمان‌بندی پایان یابد؟';

  @override
  String get scheduleRemoveBody =>
      'از فهرست ناپدید می‌شود. اجراهایش در گفتگو می‌مانند.';

  @override
  String get scheduleDeleteBody =>
      'برای همیشه اجرا نمی‌شود. اجراهایش در گفتگو می‌مانند.';

  @override
  String get scheduleRemove => 'حذف از فهرست';

  @override
  String get scheduleDelete => 'پایان دادن';

  @override
  String get scheduleOwnerOnly =>
      'فقط مالک آن می‌تواند ازسرش بگیرد یا تمدیدش کند.';

  @override
  String get schedulesBackToList => 'همه زمان‌بندی‌ها';

  @override
  String get scheduleNoteByAgent => 'یادداشت، نوشته‌شده توسط عامل';

  @override
  String get scheduleNoteByPerson => 'یادداشت، نوشته‌شده توسط یک شخص';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'یادداشت، آخرین ویرایش توسط $name';
  }

  @override
  String get scheduleNoNote => 'یادداشتی نیست.';

  @override
  String get schedulePause => 'مکث';

  @override
  String get scheduleResume => 'ازسرگیری';

  @override
  String get scheduleOpenChainRoot => 'باز کردن اولین زمان‌بندی این زنجیره';

  @override
  String get scheduleSectionFacts => 'جزئیات';

  @override
  String get scheduleFactConversation => 'در';

  @override
  String get scheduleConversationUnknown => 'گفتگویی که ممکن است نبینید';

  @override
  String get scheduleFactOwner => 'مالک';

  @override
  String get scheduleNoOwner => 'هیچ‌کس';

  @override
  String get scheduleFactNextFires => 'زمان‌های اجرای بعدی';

  @override
  String get scheduleFactNext => 'اجرای بعدی';

  @override
  String get scheduleFactHeld => 'نگه‌داشته‌شده';

  @override
  String get scheduleFactLast => 'آخرین اجرا';

  @override
  String get scheduleFactRuns => 'اجراها';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اجرا، بدون سقف',
      one: '1 اجرا، بدون سقف',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count از $max اجرا';
  }

  @override
  String get scheduleFactSkips => 'رد شده‌ها';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اجرا رد شد',
      one: '1 اجرا رد شد',
      zero: 'هیچ',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'خرج‌شده';

  @override
  String get scheduleFactEnds => 'پایان';

  @override
  String get scheduleFactWhenBusy => 'اگر عامل مشغول باشد';

  @override
  String get scheduleFactDeliver => 'هر اجرا';

  @override
  String get scheduleFactChain => 'زنجیره';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs اجرای باقی‌مانده',
      one: '1 اجرای باقی‌مانده',
    );
    return '$_temp0 در زنجیره، که در $time پایان می‌یابد';
  }

  @override
  String get scheduleFactCreated => 'ایجادشده';

  @override
  String get scheduleSectionHistory => 'بیدارباش‌ها و اجراهای اخیر';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'در انتظار شروع';

  @override
  String get scheduleRunRunning => 'در حال اجرا';

  @override
  String get scheduleRunCompleted => 'تمام شد';

  @override
  String get scheduleRunFailed => 'ناموفق';

  @override
  String get scheduleNotFound =>
      'این زمان‌بندی وجود ندارد، یا در فضایی است که شما نمی‌توانید بازش کنید.';

  @override
  String get improvementCampaignTitle => 'اجرای یک ارزیابی';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'هر وظیفه $repetitions بار اجرا می‌شود',
      one: 'هر وظیفه یک‌بار اجرا می‌شود',
    );
    return '$_temp0 با مهارت فعلی و با تغییر. حداکثر $budget خرج می‌کند که به این فضای کاری حساب می‌شود.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'این ارزیابی مجموعه را با مهارت فعلی و با تغییر اجرا می‌کند، تا بودجه‌ای که تعیین کرده‌اید.';

  @override
  String get improvementCampaignUnavailable =>
      'در حال حاضر ارزیابی‌ها روی این سرور نمی‌توانند اجرا شوند.';

  @override
  String get improvementCampaignCorpus => 'مجموعه داده';

  @override
  String get improvementCampaignProvider => 'ارائه‌دهنده';

  @override
  String get improvementCampaignModel => 'مدل';

  @override
  String get improvementCampaignRepetitions => 'اجرا برای هر وظیفه';

  @override
  String get improvementCampaignBudget => 'بودجه (دلار)';

  @override
  String improvementCampaignRange(int max) {
    return '1 تا $max.';
  }

  @override
  String get improvementCampaignStart => 'شروع ارزیابی';

  @override
  String get improvementRollbackTitle => 'این تغییر برگردانده شود؟';

  @override
  String get improvementRollbackBody =>
      'متنی که جایگزین شده برمی‌گردد، به شرط اینکه از آن زمان کسی آن را تغییر نداده باشد.';

  @override
  String get improvementRollback => 'برگرداندن';

  @override
  String get improvementRolledBackDone => 'برگردانده شد.';

  @override
  String get improvementNeedsAdmin =>
      'فقط مدیر فضای کاری می‌تواند درباره این مورد تصمیم بگیرد: یک مهارت یا سیاست را برای کل فضای کاری تغییر می‌دهد.';

  @override
  String get improvementAdminDecides =>
      'به‌عنوان مدیر، شما درباره این مورد تصمیم می‌گیرید: یک مهارت یا سیاست را برای کل فضای کاری تغییر می‌دهد.';

  @override
  String get improvementNeedsCampaign =>
      'پیش از پذیرفتن این تغییر مهارت، یک ارزیابی قبول‌شده اجرا کنید.';

  @override
  String get improvementsBackToList => 'همه بهبودها';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'پذیرفتن';

  @override
  String get improvementAcceptedDone => 'پذیرفته شد.';

  @override
  String get improvementReject => 'رد';

  @override
  String get improvementRejectedDone => 'رد شد.';

  @override
  String get improvementRunEvaluation => 'اجرای ارزیابی';

  @override
  String get improvementSectionChange => 'چه چیزی تغییر می‌کند';

  @override
  String get improvementTarget => 'هدف';

  @override
  String improvementScopeLine(String scope) {
    return 'اعمال می‌شود روی: $scope';
  }

  @override
  String get improvementNewText => 'متن جدید';

  @override
  String get improvementRemovedText => 'متن حذف‌شده';

  @override
  String get improvementExpected => 'اثر موردانتظار';

  @override
  String get improvementSectionEvidence => 'شواهد و تصمیم';

  @override
  String get improvementNoEvidence => 'شاهدی پیوست نشده است.';

  @override
  String get improvementEvidenceRuns => 'اجراها';

  @override
  String get improvementEvidenceMessages => 'پیام‌ها';

  @override
  String improvementOpenMessage(int index) {
    return 'پیام $index';
  }

  @override
  String get improvementEvidenceChecks => 'نتایج بررسی';

  @override
  String get improvementEvaluation => 'ارزیابی';

  @override
  String get improvementCampaignNone => 'هنوز ارزیابی نشده است.';

  @override
  String get improvementCampaignRunning => 'ارزیابی در حال اجراست.';

  @override
  String get improvementCampaignPassed =>
      'ارزیابی موفق بود: کامل اجرا شد و تغییر دست‌کم به همان تعداد اجرا که مهارت فعلی حل کرد، حل کرد؛ این ثابت نمی‌کند که بهتر است. می‌توان آن را پذیرفت.';

  @override
  String get improvementCampaignFailed =>
      'ارزیابی موفق نبود، یا مهارت پس از اندازه‌گیری تغییر کرد. دوباره اجرایش کنید، یا تغییر را رد کنید.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status توسط $name، $time';
  }

  @override
  String get improvementSomeone => 'کسی';

  @override
  String improvementExpires(String time) {
    return 'اگر کسی تصمیم نگیرد، $time منقضی می‌شود.';
  }

  @override
  String get improvementOpenApplied => 'باز کردن آنچه تغییر کرد';

  @override
  String get improvementsTitle => 'بهبودها';

  @override
  String get improvementsSubtitle =>
      'تغییراتی که عامل‌ها برای حافظه، یادداشت‌ها، سیاست‌ها و مهارت‌هایشان پیشنهاد داده‌اند.';

  @override
  String get improvementsEmpty => 'پیشنهادی نیست';

  @override
  String get improvementsEmptyHint =>
      'عامل‌ها پس از بازبینی کارشان بهبود پیشنهاد می‌دهند، مثلاً با /refine.';

  @override
  String get improvementRowNeedsAdmin => 'یک مدیر تصمیم می‌گیرد';

  @override
  String get improvementNotFound =>
      'این پیشنهاد وجود ندارد، یا در فضایی است که شما نمی‌توانید بازش کنید.';

  @override
  String get dispatchSettingsTitle => 'زمان‌بندی‌ها';

  @override
  String get dispatchLimitsLabel => 'محدودیت‌های زمان‌بندی';

  @override
  String get dispatchLimitsSubtitle =>
      'سقف تعداد زمان‌بندی‌ها و پایش‌هایی که عامل‌ها می‌توانند داشته باشند، و پیش‌فرض‌هایشان.';

  @override
  String dispatchLimitRange(int max) {
    return '1 تا $max';
  }

  @override
  String get dispatchLimitPerConversation => 'برای هر گفتگو';

  @override
  String get dispatchLimitPerConversationHelp =>
      'زمان‌بندی‌های فعال یا مکث‌شده‌ای که یک گفتگو می‌تواند داشته باشد.';

  @override
  String get dispatchLimitPerWorkspace => 'در فضای کاری';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'زمان‌بندی‌های فعال یا مکث‌شده در کل فضای کاری.';

  @override
  String get dispatchLimitCostCap => 'سقف هزینه پیش‌فرض (دلار)';

  @override
  String get dispatchLimitCostCapHelp =>
      'آنچه یک زمان‌بندی در کل می‌تواند خرج کند، وقتی سقف خودش را تعیین نکرده است.';

  @override
  String get dispatchLimitZone => 'منطقه زمانی';

  @override
  String get dispatchLimitZoneHelp =>
      'منطقه‌ای که زمان‌بندی cron وقتی نامی ندارد با آن خوانده می‌شود، و منطقه خلاصه روزانه.';

  @override
  String get dispatchUnattendedLabel => 'وقتی کسی پاسخ نمی‌دهد';

  @override
  String get dispatchUnattendedSubtitle =>
      'اجرایی که سرور شروع کرده چقدر منتظر یک شخص می‌ماند، و خلاصه روزانه آنچه منتظر است چه زمانی ارسال شود.';

  @override
  String get dispatchUnattendedExpiry => 'درخواست‌ها چند ساعت منتظر بمانند';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'بعد از این، یک تأیید رد‌شده حساب می‌شود و یک پرسش بی‌پاسخ. هدف‌هایی که فرض پاسخ را دارند بعد از 10 دقیقه به پرسش‌های خودشان پاسخ می‌دهند.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min تا $max ساعت';
  }

  @override
  String get dispatchDigestHour => 'خلاصه روزانه در (ساعت)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'در $zone، منطقه زمانی بالا.';
  }

  @override
  String get dispatchDigestHourRange => '0 تا 23';

  @override
  String get goalRecordCrumb => 'هدف';

  @override
  String get goalNodeNeedsObjective => 'هدف را بنویسید.';

  @override
  String get goalNodeContractInvalid =>
      'قرارداد یک فیلد بیشتر از حد مجاز دارد؛ تا رفع نشود ذخیره نمی‌شود.';

  @override
  String get goalNodeBudget => 'بودجه (دلار)';

  @override
  String get goalNodeBudgetHelp =>
      'حداکثر هزینه‌ای که هدف می‌تواند داشته باشد. وقتی تمام شود، هدف برای یک شخص نگه داشته می‌شود.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'لازم: بیشتر از 0، تا $max.';
  }

  @override
  String get goalNodeMaxRuns => 'سقف بخش‌ها';

  @override
  String get goalNodeMaxRunsHelp =>
      'اختیاری. حداکثر تعداد بخش‌ها (اجراهای عامل) که هدف می‌تواند داشته باشد.';

  @override
  String get goalNodeDeadline => 'مهلت (ساعت)';

  @override
  String get goalNodeDeadlineHelp =>
      'اختیاری. ساعت‌هایی از وقتی که این مرحله هدف را شروع می‌کند.';

  @override
  String goalNodeRange(int max) {
    return '1 تا $max، یا خالی.';
  }

  @override
  String get goalNodeContract => 'قرارداد';

  @override
  String get goalNodeContractHelp =>
      'معنای انجام‌شدن: معیارهایی که بازبین بررسی می‌کند، و فرمان‌هایی که باید موفق شوند.';

  @override
  String get nodeConfigObjective => 'هدف';

  @override
  String pipelineRunGoalStep(String step) {
    return 'مرحله $step یک هدف را پیگیری می‌کند';
  }

  @override
  String get pipelineRunOpenGoal => 'باز کردن هدف';

  @override
  String get pipelineRunHeldBudget =>
      'این اجرا نگه‌داشته شده است: به سقف هزینه‌اش رسیده است.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'این اجرا نگه داشته شده است ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return '$spent از $cap خرج شده است. سقف را افزایش دهید و اجرا ادامه می‌یابد.';
  }

  @override
  String get pipelineRunRaiseCap => 'افزایش سقف';

  @override
  String get pipelineRunRaiseCapTitle => 'افزایش سقف هزینهٔ اجرا';

  @override
  String get pipelineRunCapRaised =>
      'سقف افزایش یافت. اجرا به‌زودی ادامه می‌یابد.';

  @override
  String get goalLaunchChecks => 'بررسی‌ها';

  @override
  String get goalLaunchChecksHelp =>
      'فرمان‌هایی که باید موفق شوند تا هدف بتواند تمام شود. اختیاری.';

  @override
  String get goalLaunchFresh => 'شروع هر بخش از نو';

  @override
  String get goalLaunchFreshHelp =>
      'هر اجرا بدون تاریخچه گفتگو شروع می‌شود، فقط از روی هدف و یادداشت‌های آن.';

  @override
  String get goalLaunchAssume =>
      'وقتی کسی پاسخ نمی‌دهد به پرسش‌های خودش پاسخ دهد';

  @override
  String get goalLaunchAssumeHelp =>
      'اگر 10 دقیقه بدون پاسخ بماند، عامل فرض خودش را بیان می‌کند و ادامه می‌دهد، اگر شرایط توقف اجازه دهد.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'بعد از محدودیت مصرف $provider در $time ازسر گرفته شد.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'در $time لغو شد. بعد از محدودیت مصرف $provider ازسر گرفته نشد.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'در $time بدون ازسرگیری بعد از محدودیت مصرف $provider منقضی شد.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'بعد از محدودیت مصرف $provider ازسر گرفته نشد ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'فرمان /$command رد شد.';
  }

  @override
  String get improvementRefusalQueued =>
      'یک بازبینی از این گفتگو هم‌اکنون در انتظار اجرا است.';

  @override
  String get workRefusalWakeQueueFull =>
      'هم‌اکنون بیدارباش‌های زیادی اینجا در انتظارند. بعد از اجرای برخی، دوباره تلاش کنید.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person سقف هزینه اجرای نگه‌داشته‌شده را از $oldCap به $newCap افزایش داد.';
  }

  @override
  String get workFeedPersonUnknown => 'یک شخص';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'تغییر پذیرفته‌شده مهارت $skill تمام نشد، چون مهارت در این میان تغییر کرد. پیشنهاد برگشت داده شد.';
  }

  @override
  String get workFeedOpenImprovement => 'باز کردن بهبود';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پیام در محدودیت مصرف نگه‌داشته شد',
      one: '1 پیام در محدودیت مصرف نگه‌داشته شد',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'این‌ها وقتی ارسال می‌شوند که شخصی که اجرا برایش کار می‌کند آن را ازسرگیری کند. اگر ظرف 7 روز پس از بازنشانی ازسرگیری نشود، برای همان شخص نگه‌داشته می‌شوند.';

  @override
  String get wakeKindRuleFolded => 'یک رویداد بعدی همان پایش جایش را گرفت.';

  @override
  String goalCardWaitingNext(String time) {
    return 'در انتظار کاری که خودش راه انداخته · تا $time دوباره بررسی می‌کند';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'حداکثر $max وارد کنید.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'سقف هم‌اکنون $cap است.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'زمان‌بندی‌شده';

  @override
  String get scheduleWakeReasonWatch => 'پایش';

  @override
  String get scheduleWakeReasonLimitReset => 'بعد از محدودیت مصرف';

  @override
  String get scheduleWakeStatePending => 'در انتظار';

  @override
  String get scheduleWakeStateHeld => 'نگه‌داشته‌شده';

  @override
  String get scheduleWakeStateClaimed => 'در حال شروع';

  @override
  String get scheduleWakeStateDelivered => 'ارسال‌شده';

  @override
  String get scheduleWakeStateSkipped => 'ردشده';

  @override
  String get scheduleWakeStateExpired => 'منقضی شد';

  @override
  String get scheduleWakeStateCancelled => 'لغو شد';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'کد خروج $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رویداد',
      one: '1 رویداد',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'هنوز بیدارباشی نیست.';

  @override
  String get scheduleWakesOlder => 'نمایش قدیمی‌ترها';

  @override
  String get improvementCandidateStaged =>
      'مهارت پیشنهادی به‌عنوان یک بازنگری جدا ذخیره می‌شود. ارزیابی آن مهارت زنده را تغییر نمی‌دهد؛ مهارت فقط وقتی پیشنهاد پذیرفته شود تغییر می‌کند.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'وقتی چیزی که منتظرش است برسد ادامه می‌دهد، یا اگر چیزی نرسید، در $time دوباره بررسی می‌کند.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'پیام‌هایی که مکث محدودیت مصرف نگه داشته، وقتی منتظر است نمی‌توانند دستی ارسال شوند.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'پیام‌هایی که مکث محدودیت مصرف نگه داشته، وقتی منتظر است نمی‌توانند دستی ارسال شوند. محدودیت در $time بازنشانی می‌شود.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'محدودیت مصرف در $time بازنشانی می‌شود. این‌ها وقتی ارسال می‌شوند که شخصی که اجرا برایش کار می‌کند آن را ازسرگیری کند.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'از $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'از شخص دیگری';

  @override
  String get heldSteeringOnlyWriterSends =>
      'فقط شخصی که یک پیام نگه‌داشته‌شده را نوشته می‌تواند آن را ارسال کند.';

  @override
  String get steeringRefusalNotYours =>
      'این پیام‌های نگه‌داشته‌شده مال شخص دیگری‌اند. فقط کسی که یکی از آن‌ها را نوشته می‌تواند آن را ارسال کند.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'در $pairedRuns اجرای جفت‌شده',
      one: 'در 1 اجرای جفت‌شده',
    );
    return '$_temp0، تغییر $candidateSolved و مهارت فعلی $baselineSolved را حل کرد.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وظیفه با تغییر بدتر شد.',
      one: '1 وظیفه با تغییر بدتر شد.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وظیفه با تغییر هزینه بیشتری داشتند.',
      one: '1 وظیفه با تغییر هزینه بیشتری داشت.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اجرا به خطای هارنس برخورد کردند.',
      one: '1 اجرا به خطای هارنس برخورد کرد.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete => 'ارزیابی کامل اجرا نشد.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'انقضا $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person زمان‌بندی عامل این گفتگو را متوقف کرد.',
      'other': '$person زمان‌بندی $agent را متوقف کرد.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'فقط شخصی که اجرای پایپ‌لاین را شروع کرده می‌تواند تکمیل این هدف را تأیید کند.';

  @override
  String get goalCardObjective => 'خودِ هدف';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent از $cap، با احتساب هر زمان‌بندی در زنجیره‌اش';
  }

  @override
  String get ccLoading => 'در حال بارگذاری';

  @override
  String get ccProgress => 'پیشرفت';

  @override
  String get ccBreadcrumb => 'مسیر راهبری';

  @override
  String get ccDialog => 'کادر گفتگو';

  @override
  String get ccResize => 'تغییر اندازه';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (تأیید‌نشده)';
  }

  @override
  String prRowSelect(String title) {
    return 'انتخاب $title';
  }

  @override
  String get prTableSelectAll => 'انتخاب همه pull requestها';

  @override
  String get generalSectionWakes => 'بیدارباش‌ها';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بیدارباش',
      one: '1 بیدارباش',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نگهداشته‌شده',
      one: '1 نگهداشته‌شده',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'بیدار شده با $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count یافته',
      one: '1 یافته',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count باگ',
      one: '1 باگ',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count باز';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status توسط $actor';
  }

  @override
  String get documents => 'اسناد';

  @override
  String get documentsRecent => 'اخیر';

  @override
  String get documentsMine => 'اسناد من';

  @override
  String get documentsSharedWithMe => 'اشتراک‌گذاری‌شده با من';

  @override
  String get documentsRecentlyDeleted => 'حذف‌شده‌های اخیر';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'سند جدید';

  @override
  String get documentsNewCanvas => 'بوم جدید';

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
  String get documentsPinned => 'سنجاق‌شده';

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
  String get documentShare => 'اشتراک‌گذاری';

  @override
  String get documentShareMenu => 'اشتراک‌گذاری…';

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
  String get documentDelete => 'حذف';

  @override
  String get documentRestore => 'بازیابی';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'ویرایش';

  @override
  String get documentEditorSplit => 'دوتایی';

  @override
  String get documentEditorPreview => 'پیش‌نمایش';

  @override
  String get documentSaving => 'در حال ذخیره…';

  @override
  String get documentSaved => 'ذخیره شد';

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
  String get documentCanvasToolSelect => 'انتخاب';

  @override
  String get documentCanvasToolHand => 'دست';

  @override
  String get documentCanvasToolDraw => 'ترسیم آزاد';

  @override
  String get documentCanvasToolEraser => 'پاک‌کن';

  @override
  String get documentCanvasToolArrow => 'پیکان';

  @override
  String get documentCanvasToolText => 'متن';

  @override
  String get documentCanvasToolRectangle => 'مستطیل';

  @override
  String get documentCanvasToolEllipse => 'بیضی';

  @override
  String get documentCanvasToolDiamond => 'لوزی';

  @override
  String get documentCanvasToolLine => 'خط';

  @override
  String get documentCanvasToolLaser => 'نشانگر لیزری';

  @override
  String get documentCanvasToolFill => 'پرکردن';

  @override
  String get documentCanvasToolEmbed => 'جاسازی';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name بیش از حد بزرگ است. بوم فایل‌هایی تا حجم $megabytes مگابایت را می‌پذیرد.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'در حال بارگذاری $count فایل',
      one: 'در حال بارگذاری ۱ فایل',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل بارگذاری شد',
      one: '۱ فایل بارگذاری شد',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent از $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'در انتظار';

  @override
  String get documentCanvasUploadPaused => 'متوقف شده';

  @override
  String get documentCanvasUploadPause => 'توقف بارگذاری';

  @override
  String get documentCanvasUploadResume => 'ادامه بارگذاری';

  @override
  String get documentCanvasUploadCancel => 'لغو بارگذاری';

  @override
  String get documentCanvasToolLock => 'نگه داشتن ابزار فعال پس از ترسیم';

  @override
  String get documentCanvasMoreTools => 'ابزارهای بیشتر';

  @override
  String get documentCanvasMoreActions => 'اقدامات بیشتر';

  @override
  String get documentCanvasStyle => 'سبک';

  @override
  String get documentCanvasOrder => 'ترتیب';

  @override
  String get documentCanvasBringToFront => 'آوردن به جلو';

  @override
  String get documentCanvasBringForward => 'یک لایه به جلو';

  @override
  String get documentCanvasSendBackward => 'یک لایه به عقب';

  @override
  String get documentCanvasSendToBack => 'فرستادن به عقب';

  @override
  String get documentCanvasAlign => 'تراز';

  @override
  String get documentCanvasAlignLeft => 'تراز به چپ';

  @override
  String get documentCanvasAlignCenterHorizontal => 'مرکز افقی';

  @override
  String get documentCanvasAlignRight => 'تراز به راست';

  @override
  String get documentCanvasAlignTop => 'تراز به بالا';

  @override
  String get documentCanvasAlignCenterVertical => 'مرکز عمودی';

  @override
  String get documentCanvasAlignBottom => 'تراز به پایین';

  @override
  String get documentCanvasDistributeHorizontal => 'توزیع افقی';

  @override
  String get documentCanvasDistributeVertical => 'توزیع عمودی';

  @override
  String get documentCanvasGroup => 'گروه‌بندی';

  @override
  String get documentCanvasUngroup => 'لغو گروه‌بندی';

  @override
  String get documentCanvasLink => 'پیوند';

  @override
  String get documentCanvasLock => 'قفل کردن';

  @override
  String get documentCanvasUnlock => 'باز کردن قفل';

  @override
  String get documentCanvasStrokeColor => 'رنگ خط';

  @override
  String get documentCanvasBackgroundColor => 'رنگ پس‌زمینه';

  @override
  String get documentCanvasColorTransparent => 'شفاف';

  @override
  String get documentCanvasOpacity => 'شفافیت';

  @override
  String get documentCanvasSolid => 'توپر';

  @override
  String get documentCanvasStrokeWidth => 'ضخامت خط';

  @override
  String get documentCanvasWidthThin => 'نازک';

  @override
  String get documentCanvasWidthMedium => 'متوسط';

  @override
  String get documentCanvasWidthBold => 'ضخیم';

  @override
  String get documentCanvasWidthExtraBold => 'خیلی ضخیم';

  @override
  String get documentCanvasStrokeStyle => 'سبک خط';

  @override
  String get documentCanvasStrokeDashed => 'خط‌چین';

  @override
  String get documentCanvasStrokeDotted => 'نقطه‌چین';

  @override
  String get documentCanvasEdges => 'لبه‌ها';

  @override
  String get documentCanvasSharp => 'تیز';

  @override
  String get documentCanvasRound => 'گرد';

  @override
  String get documentCanvasArrowType => 'نوع پیکان';

  @override
  String get documentCanvasArrowSharpElbow => 'زانوی تیز';

  @override
  String get documentCanvasArrowheadStart => 'نوک پیکان ابتدا';

  @override
  String get documentCanvasArrowheadEnd => 'نوک پیکان انتها';

  @override
  String get documentCanvasArrowheadNone => 'هیچ';

  @override
  String get documentCanvasArrowheadBar => 'میله';

  @override
  String get documentCanvasArrowheadDot => 'نقطه';

  @override
  String get documentCanvasArrowheadTriangle => 'مثلث';

  @override
  String get documentCanvasFont => 'قلم';

  @override
  String get documentCanvasFontNormal => 'معمولی';

  @override
  String get documentCanvasFontCode => 'کد';

  @override
  String get documentCanvasFontSize => 'اندازه قلم';

  @override
  String get documentCanvasSizeSmall => 'کوچک';

  @override
  String get documentCanvasSizeMedium => 'متوسط';

  @override
  String get documentCanvasSizeLarge => 'بزرگ';

  @override
  String get documentCanvasSizeExtraLarge => 'خیلی بزرگ';

  @override
  String get documentCanvasTextAlign => 'تراز متن';

  @override
  String get documentCanvasTextAlignCenter => 'مرکز';

  @override
  String get documentCanvasTextAlignMiddle => 'میانه';

  @override
  String get documentCanvasLinkEdit => 'ویرایش پیوند';

  @override
  String get documentCanvasFindHint => 'جستجو در بوم';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current از $total';
  }

  @override
  String get documentCanvasFindNoResults => 'نتیجه‌ای نیست';

  @override
  String get documentCanvasFindPrevious => 'تطابق قبلی';

  @override
  String get documentCanvasFindNext => 'تطابق بعدی';

  @override
  String get documentCanvasMinimap => 'نقشه کوچک';

  @override
  String get documentCanvasMinimapShow => 'نمایش نقشه کوچک';

  @override
  String get documentCanvasMinimapHide => 'پنهان کردن نقشه کوچک';

  @override
  String get documentCanvasExitZenMode => 'خروج از حالت ذن';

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
  String get documentRoleOwner => 'مالک';

  @override
  String get documentRoleEditor => 'ویرایشگر';

  @override
  String get documentRoleViewer => 'بیننده';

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
      'این سند در حین ویرایش شما در جای دیگری تغییر کرده است. نسخه‌ای را که می‌خواهید نگه دارید انتخاب کنید.';

  @override
  String get documentConflictKeepMine => 'نگه داشتن نسخه من';

  @override
  String get documentConflictLoadLatest => 'بارگذاری آخرین نسخه';

  @override
  String get documentSaveFailed => 'ذخیره نشد';

  @override
  String documentBlockHeading(int level) {
    return 'عنوان $level';
  }

  @override
  String get documentBlockCallout => 'کادر یادداشت';

  @override
  String get documentImagesFileType => 'تصاویر';

  @override
  String get documentIconFileText => 'سند';

  @override
  String get documentIconWorkflow => 'جریان';

  @override
  String get documentIconRocket => 'راه‌اندازی';

  @override
  String get documentIconLayers => 'معماری';

  @override
  String get documentIconCode => 'کد';

  @override
  String get documentIconTerminal => 'ترمینال';

  @override
  String get documentIconCpu => 'محاسبات';

  @override
  String get documentIconNetwork => 'شبکه';

  @override
  String get documentIconBug => 'باگ';

  @override
  String get documentIconShield => 'امنیت';

  @override
  String get documentIconKeyRound => 'کلیدها';

  @override
  String get documentIconCompass => 'نقشه راه';

  @override
  String get documentIconBookMarked => 'کتابچه راهنما';

  @override
  String get documentIconNotebookText => 'یادداشت‌ها';

  @override
  String get documentIconLightbulb => 'ایده';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'عامل';

  @override
  String get documentIconTarget => 'هدف';

  @override
  String get documentIconFlag => 'نقطه عطف';

  @override
  String get documentIconFlame => 'داغ';

  @override
  String get documentIconTrophy => 'برد';

  @override
  String get documentIconUsers => 'تیم';

  @override
  String get documentIconFolder => 'مجموعه';

  @override
  String get documentIconGlobe => 'عمومی';

  @override
  String get triggerEventReviewBecameStale => 'بازبینی قدیمی شد';

  @override
  String get triggerReviewBecameStaleHelp =>
      'کامیت‌های جدید یک بازبینی فعال PR را نامعتبر کردند.';

  @override
  String get reviewSeverityCritical => 'بحرانی';

  @override
  String get reviewSeverityMajor => 'اساسی';

  @override
  String get reviewSeverityMinor => 'جزئی';

  @override
  String get reviewSeverityTrivial => 'ناچیز';

  @override
  String get reviewSeverityInfo => 'اطلاعاتی';

  @override
  String get reviewVerdictShip => 'تایید';

  @override
  String get reviewVerdictHold => 'توقف موقت';

  @override
  String get reviewVerdictBlock => 'مسدود';

  @override
  String get reviewSuggestedChange => 'تغییر پیشنهادی';

  @override
  String get reviewFilters => 'فیلترها';

  @override
  String get reviewClearFilters => 'پاک کردن';

  @override
  String get reviewFindingReply => 'پاسخ';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'قابلیت‌هایی که پیش از تکمیل شدن می‌توانید امتحان کنید. هر کدام نشان می‌دهد وقتی خاموش است، کارتان چه می‌شود.';

  @override
  String get settingsLabsEmptyTitle => 'فعلاً چیزی برای امتحان نیست';

  @override
  String get settingsLabsEmptyDescription =>
      'قابلیتی که هنوز در حال آزمایش است، اینجا با کلید مخصوص خودش نشان داده می‌شود. هر چیزی که در این نسخه است از قبل برای همه روشن است.';

  @override
  String get settingsLabsStageAlpha => 'آلفا';

  @override
  String get settingsLabsStageBeta => 'بتا';

  @override
  String get settingsMaintenance => 'نگهداری';

  @override
  String get settingsMaintenanceDescription =>
      'تشخیص و حریم خصوصی، پشتیبان‌گیری و نسخه‌ای که این سرور اجرا می‌کند.';

  @override
  String settingsChangedCount(int count) {
    return '$count تغییر';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'بازگردانی پیش‌فرض‌های این دستگاه';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'پیش‌فرض‌های این دستگاه بازگردانی شود؟';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'بازگردانی پیش‌فرض‌ها';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'همه تنظیمات این بخش از قبل روی پیش‌فرض هستند.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'sandboxing با بک‌اند انتخاب‌شده به‌طور خودکار دوباره روشن می‌شود، رایانه هنگام اجرای عامل‌ها بیدار می‌ماند و ثبت وقایع خاموش می‌شود. گزارش خطاها و اشتراک‌گذاری diff مانند تنظیماتتان باقی می‌مانند. فقط این دستگاه تغییر می‌کند.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'نماد سینی سیستم دوباره نشان داده می‌شود، بستن پنجره برنامه را در حال اجرا نگه می‌دارد و اجرا هنگام ورود به سیستم، پنجره را باز می‌کند. اینکه برنامه هنگام ورود باز شود تغییر نمی‌کند. فقط این دستگاه تغییر می‌کند.';

  @override
  String get settingsDesktopAppOnly => 'در برنامه دسکتاپ موجود است.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'libmpv را روی این رایانه نصب کنید و برنامه را دوباره راه‌اندازی کنید تا محل پخش صدا را انتخاب کنید.';

  @override
  String get settingsUpdatesComeWithSite =>
      'مرورگر نسخه‌ای را اجرا می‌کند که این سایت ارائه می‌دهد، بنابراین به‌روزرسانی‌ها وقتی سایت به‌روز شود می‌رسند.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'مسدودسازی محتوا در خواننده داخلی برنامه دسکتاپ کار می‌کند.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'خواننده داخلی اینجا در دسترس نیست. مقاله‌ها در مرورگر شما باز می‌شوند.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'برای استفاده از فهرست‌های فیلتر، مسدودسازی تبلیغات و ردیاب‌ها را روشن کنید.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'برای انتخاب سایت‌های مطمئن، مسدودسازی تبلیغات و ردیاب‌ها را روشن کنید.';

  @override
  String get notificationsOffSoundReason =>
      'برای انتخاب صدا، اعلان‌ها را روشن کنید.';

  @override
  String get notificationsOffScheduleReason =>
      'برای تعیین زمان رسیدن اعلان‌ها، آن‌ها را روشن کنید.';

  @override
  String get notificationsOffEventsReason =>
      'برای انتخاب رویدادهایی که اعلان می‌دهند، اعلان‌ها را روشن کنید.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted از $total بی‌صدا';
  }

  @override
  String get notificationsQuietHoursWindow => 'ساعت‌ها';

  @override
  String get notificationsQuietHoursWindowHint =>
      'شروع و پایان، با قالب ۲۴ ساعته.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'فقط مدیر فضای کاری می‌تواند عضو دعوت کند.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'برای تنظیم چرخش، یک حساب دوم اضافه کنید.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'برای انتخاب بک‌اند، sandboxing را روشن کنید.';

  @override
  String get settingsPreviewSampleHeading => 'pull request آماده بررسی است';

  @override
  String get settingsPreviewSampleBody =>
      'دو عامل تغییراتشان را تمام کردند و همه بررسی‌ها موفق بودند.';

  @override
  String get settingsPreviewSampleCaption => 'در انتظار یک بازبین';

  @override
  String get settingsSearchHint => 'جستجو در تنظیمات';

  @override
  String settingsSearchNoResults(String query) {
    return 'هیچ تنظیمی با «$query» مطابقت ندارد.';
  }

  @override
  String get settingsSearchClear => 'پاک کردن جستجو';

  @override
  String get scmMenuPull => 'کشیدن';

  @override
  String get scmMenuPush => 'پوش';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'کامیت تغییرات مرحله‌بندی‌شده';

  @override
  String get scmMenuCommitAll => 'کامیت همهٔ تغییرات';

  @override
  String get scmMenuUndoLastCommit => 'بازگردانی آخرین کامیت';

  @override
  String get scmMenuAmend => 'اصلاح کامیت';

  @override
  String get scmMenuAmendStaged => 'اصلاح با تغییرات مرحله‌بندی‌شده';

  @override
  String get scmMenuAmendAll => 'اصلاح با همهٔ تغییرات';

  @override
  String get scmMenuCopyPatch => 'کپی به‌صورت patch';

  @override
  String get scmMenuPullPush => 'کشیدن، پوش';

  @override
  String get scmMenuSync => 'همگام‌سازی';

  @override
  String get scmMenuPullRebase => 'کشیدن (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'شاخه';

  @override
  String get scmMenuMerge => 'ادغام…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'ایجاد…';

  @override
  String get scmMenuRename => 'تغییر نام…';

  @override
  String get scmMenuDelete => 'حذف…';

  @override
  String get scmMenuDeleteRemote => 'حذف در راه دور…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (با فایل‌های ردگیری‌نشده)';

  @override
  String get scmMenuStashStaged => 'Stash مرحله‌بندی‌شده‌ها';

  @override
  String get scmMenuStashApplyLatest => 'اعمال آخرین';

  @override
  String get scmMenuStashApply => 'اعمال…';

  @override
  String get scmMenuStashPopLatest => 'Pop آخرین';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'حذف…';

  @override
  String get scmMenuStashDropAll => 'حذف همه…';

  @override
  String get scmPickMergeBranch => 'یک شاخه برای ادغام انتخاب کنید';

  @override
  String get scmPickRebaseBranch => 'یک شاخه برای rebase انتخاب کنید';

  @override
  String get scmRenameBranchTitle => 'تغییر نام شاخه';

  @override
  String get scmPickDeleteBranch => 'یک شاخه برای حذف انتخاب کنید';

  @override
  String get scmPickDeleteRemoteBranch =>
      'یک شاخهٔ راه دور برای حذف انتخاب کنید';

  @override
  String get scmCreateTagTitle => 'ایجاد برچسب';

  @override
  String get scmTagName => 'نام برچسب';

  @override
  String get scmTagMessage => 'پیام (اختیاری)';

  @override
  String get scmPickDeleteTag => 'یک برچسب برای حذف انتخاب کنید';

  @override
  String get scmPickDeleteRemoteTag =>
      'یک برچسب برای حذف در راه دور انتخاب کنید';

  @override
  String get scmPickStashApply => 'یک stash برای اعمال انتخاب کنید';

  @override
  String get scmPickStashPop => 'یک stash برای pop انتخاب کنید';

  @override
  String get scmPickStashDrop => 'یک stash برای حذف انتخاب کنید';

  @override
  String get scmNoStashes => 'Stash ای وجود ندارد';

  @override
  String get scmNothingToPick => 'چیزی برای انتخاب نیست';

  @override
  String get scmDeleteUnmergedTitle => 'شاخهٔ ادغام‌نشده حذف شود؟';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return 'شاخهٔ ⁨$branch⁩ کامیت‌هایی دارد که در هیچ شاخهٔ دیگری نیستند. حذف آن‌ها را از بین می‌برد.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'شاخه در راه دور حذف شود؟';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return 'شاخهٔ ⁨$branch⁩ برای همه از راه دور حذف می‌شود.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'برچسب در راه دور حذف شود؟';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return 'برچسب ⁨$tag⁩ برای همه از راه دور حذف می‌شود.';
  }

  @override
  String get scmDropStashTitle => 'Stash حذف شود؟';

  @override
  String get scmDropStashBody => 'تغییرات این stash از بین می‌روند.';

  @override
  String get scmDropAllStashesTitle => 'همهٔ stashها حذف شوند؟';

  @override
  String get scmDropAllStashesBody =>
      'تغییرات همهٔ stashهای این چک‌اوت از بین می‌روند.';

  @override
  String get scmDrop => 'حذف';

  @override
  String get scmPulled => 'کشیده شد';

  @override
  String get scmUpToDate => 'از قبل به‌روز است';

  @override
  String get scmPullFailed => 'کشیدن ناموفق بود';

  @override
  String get scmFetched => 'Fetch انجام شد';

  @override
  String get scmCommitUndone => 'آخرین کامیت بازگردانده شد';

  @override
  String scmMerged(String ref) {
    return 'ادغام شد: ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebase روی ⁨$ref⁩ انجام شد';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'به ⁨$branch⁩ تغییر نام یافت';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'شاخهٔ ⁨$branch⁩ حذف شد';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'شاخهٔ ⁨$branch⁩ در راه دور حذف شد';
  }

  @override
  String scmTagCreated(String tag) {
    return 'برچسب ⁨$tag⁩ ایجاد شد';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'برچسب ⁨$tag⁩ حذف شد';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'برچسب ⁨$tag⁩ در راه دور حذف شد';
  }

  @override
  String get scmStashed => 'Stash ایجاد شد';

  @override
  String get scmStashApplied => 'Stash اعمال شد';

  @override
  String get scmStashDropped => 'Stash حذف شد';

  @override
  String get scmStashesDropped => 'همهٔ stashها حذف شدند';

  @override
  String get scmStashConflict =>
      'با تداخل اعمال شد. تداخل‌ها را در فایل‌ها برطرف کنید. Stash نگه داشته شد.';

  @override
  String get scmCommitMessageNeeded => 'ابتدا پیام کامیت را وارد کنید';

  @override
  String get scmNoPatch => 'تغییری برای کپی وجود ندارد';

  @override
  String get scmActionFailed => 'Git نتوانست این کار را انجام دهد';

  @override
  String get scmRefusalNoWorktree => 'این فضا چک‌اوتی از مخزن ندارد';

  @override
  String get scmRefusalDetached => 'ابتدا یک شاخه چک‌اوت کنید';

  @override
  String get scmRefusalInvalidName => 'این نام معتبر نیست';

  @override
  String get scmRefusalUnknownRef => 'دیگر وجود ندارد';

  @override
  String get scmRefusalExists => 'این نام قبلاً استفاده شده';

  @override
  String get scmRefusalDirty => 'ابتدا تغییرات را کامیت یا کنار بگذارید';

  @override
  String get scmRefusalConflict =>
      'تداخل ایجاد می‌شد، بنابراین چیزی تغییر نکرد';

  @override
  String get scmRefusalNothingToUndo => 'کامیت قبلی‌ای برای بازگشت وجود ندارد';

  @override
  String get scmRefusalCurrentBranch => 'ابتدا به شاخهٔ دیگری بروید';

  @override
  String get scmRefusalNotMerged => 'شاخه کامیت‌های ادغام‌نشده دارد';

  @override
  String get scmRefusalDefaultBranch =>
      'شاخهٔ پیش‌فرض را اینجا نمی‌توان حذف کرد';

  @override
  String get scmRefusalStackLayer => 'این شاخه بخشی از پشته است';

  @override
  String get scmRefusalNothingToStash => 'تغییری برای stash وجود ندارد';

  @override
  String get scmRefusalSharedStash => 'Stash در این چک‌اوت در دسترس نیست';

  @override
  String get scmRefusalTooLarge => 'تغییرات برای کپی کردن بیش از حد بزرگ است';
}
