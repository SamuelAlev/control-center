// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'Control Center';

  @override
  String get back => 'بازگشت';

  @override
  String get cancel => 'لغو';

  @override
  String get retry => 'تلاش مجدد';

  @override
  String get tryAgain => 'دوباره تلاش کنید';

  @override
  String get settings => 'تنظیمات';

  @override
  String get refresh => 'تازه‌سازی';

  @override
  String get approve => 'تأیید';

  @override
  String get deny => 'رد';

  @override
  String get continueLabel => 'ادامه';

  @override
  String get agentQuestionHeader => 'پرسش برای شما';

  @override
  String get agentQuestionAnsweredLabel => 'پاسخ‌داده‌شده';

  @override
  String get agentQuestionSkip => 'رد شدن';

  @override
  String get agentQuestionSkippedLabel => 'رد شد';

  @override
  String get agentQuestionFreeformHint => 'پاسختان را بنویسید…';

  @override
  String get agentApprovalRequired => 'تأیید لازم است';

  @override
  String get copyCommand => 'رونوشت فرمان';

  @override
  String get approveAndRemember => 'تأیید برای ۸ ساعت';

  @override
  String get decline => 'نپذیرفتن';

  @override
  String get confirm => 'تأیید';

  @override
  String get send => 'ارسال';

  @override
  String get close => 'بستن';

  @override
  String get expand => 'گستردن';

  @override
  String get zoomIn => 'بزرگ‌نمایی';

  @override
  String get zoomOut => 'کوچک‌نمایی';

  @override
  String get resetZoom => 'بازنشانی بزرگ‌نمایی';

  @override
  String get scanQrPrompt =>
      'کد ⁨QR⁩ را از ⁨Control Center⁩ اسکن کنید تا این تلفن جفت شود.';

  @override
  String get scanQrHelp =>
      'دوربین را باز کنید و به‌سمت کد ⁨QR⁩ نشان‌داده‌شده در ⁨Control Center⁩ بگیرید. این تلفن مستقیم از طریق یک پیوند خصوصی وصل می‌شود.';

  @override
  String get connectingToMac => 'در حال اتصال به ⁨Control Center⁩…';

  @override
  String get connectingDetail => 'در حال برقراری پیوند امن و مستقیم.';

  @override
  String get identityChangedTitle => 'هویت سرور تغییر کرد';

  @override
  String get identityChangedBody =>
      'این سرور دیگر با هویت ذخیره‌شده هنگام جفت‌سازی مطابقت ندارد. ممکن است سرور از نو نصب شده باشد — یا چیزی در حال رهگیری اتصال باشد. برای ایمنی، این دستگاه وصل نخواهد شد. جفت‌سازی را بردارید، سپس یک کد ⁨QR⁩ تازه از ⁨Control Center⁩ اسکن کنید تا دوباره جفت شود.';

  @override
  String get removePairing => 'برداشتن جفت‌سازی';

  @override
  String get couldntConnect => 'اتصال ممکن نشد';

  @override
  String get pendingPairingTitle => 'به این سرور وصل شوید؟';

  @override
  String get pendingPairingBody =>
      'یک پیوند از ⁨Control Center⁩ خواست با این سرور جفت شود. فقط اگر خودتان شروعش کرده‌اید ادامه دهید.';

  @override
  String get connect => 'اتصال';

  @override
  String get failureNotPaired =>
      'جفت نشده — کد ⁨QR⁩ را از ⁨Control Center⁩ اسکن کنید';

  @override
  String get failureUnreachable =>
      'از هیچ مسیری به سرور نرسیدیم — مطمئن شوید در حال اجراست، یا همان شبکه را امتحان کنید';

  @override
  String get failureIdentityChanged =>
      'هویت سرور تغییر کرد — اگر از نو نصب شده، این دستگاه را دوباره جفت کنید';

  @override
  String get failureAuthRejected =>
      'سرور این دستگاه را نپذیرفت — دوباره از ⁨Control Center⁩ جفتش کنید';

  @override
  String get failureUnknown => 'اتصال ممکن نشد — برای تلاش مجدد ضربه بزنید';

  @override
  String get statusConnected => 'متصل';

  @override
  String get statusConnecting => 'در حال اتصال';

  @override
  String get statusOffline => 'آفلاین';

  @override
  String get statusIdentityMismatch => 'عدم تطابق هویت';

  @override
  String get statusNotPaired => 'جفت‌نشده';

  @override
  String get statusConfirmPairing => 'تأیید جفت‌سازی';

  @override
  String get connectionFailed => 'اتصال ناموفق بود';

  @override
  String get identityMismatchBanner =>
      'هویت سرور تغییر کرد — اتصال متوقف شد. برای ادامه این دستگاه را دوباره جفت کنید.';

  @override
  String get tabInbox => 'صندوق ورودی';

  @override
  String get tabTickets => 'تیکت‌ها';

  @override
  String get tabChat => 'گفتگو';

  @override
  String get tabPrs => 'PRs';

  @override
  String get tabCalendar => 'تقویم';

  @override
  String get tabNews => 'اخبار';

  @override
  String tabWaitingCount(String label, int count) {
    return '$label، $count در انتظار';
  }

  @override
  String get updateAvailable => 'Control Center جدید در دسترس است';

  @override
  String get appearance => 'ظاهر';

  @override
  String get language => 'زبان';

  @override
  String get device => 'دستگاه';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get languageSystem => 'سیستم';

  @override
  String get disconnectTapAgain =>
      'دوباره ضربه بزنید تا این دستگاه از ⁨Control Center⁩ قطع شود';

  @override
  String get disconnectDevice => 'قطع اتصال این دستگاه';

  @override
  String get disconnect => 'قطع اتصال';

  @override
  String get chooseWorkspace => 'انتخاب فضای کاری';

  @override
  String get workspaces => 'فضاهای کاری';

  @override
  String get workspacesLoadFailed => 'بارگذاری فضاهای کاری ممکن نشد';

  @override
  String get noWorkspacesYet => 'هنوز فضای کاری نیست';

  @override
  String selectWorkspace(String name) {
    return 'انتخاب $name';
  }

  @override
  String get inboxLoadFailed => 'بارگذاری صندوق ورودی ممکن نشد';

  @override
  String get allCaughtUp => 'همه را دیده‌اید';

  @override
  String get inboxNothingWaiting =>
      'چیزی مسدود نیست و هیچ pull requestی منتظر شما نیست.';

  @override
  String get blocked => 'مسدود';

  @override
  String get sectionNeedsYourReview => 'نیاز به بازبینی شما';

  @override
  String get sectionReturnedToYou => 'بازگشته به شما';

  @override
  String get sectionApprovedAndReady => 'تأییدشده و آماده';

  @override
  String get sectionYourDrafts => 'پیش‌نویس‌های شما';

  @override
  String get sectionWaitingForReviewers => 'در انتظار بازبین‌ها';

  @override
  String get sectionMergingAndMerged => 'در حال ادغام و اخیراً ادغام‌شده';

  @override
  String get sectionWaitingForAuthor => 'در انتظار نویسنده';

  @override
  String waitingAgo(String ago) {
    return 'در انتظار $ago';
  }

  @override
  String get openConversation => 'باز کردن گفتگو';

  @override
  String get calendarLoadFailed => 'بارگذاری تقویم ممکن نشد';

  @override
  String get nothingScheduled => 'چیزی زمان‌بندی نشده';

  @override
  String get calendarEmptyDescription =>
      'رویدادهای تقویم‌های وصل‌شده اینجا ظاهر می‌شوند.';

  @override
  String get agenda => 'برنامه';

  @override
  String get syncCalendarsNow => 'همگام‌سازی تقویم‌ها اکنون';

  @override
  String get event => 'رویداد';

  @override
  String get eventNotFound => 'رویداد پیدا نشد';

  @override
  String get eventNotFoundDescription =>
      'ممکن است بیرون از بازهٔ برنامه باشد، یا در مبدأ حذف شده باشد.';

  @override
  String get joinMeeting => 'پیوستن به جلسه';

  @override
  String attendeesCount(int count) {
    return 'شرکت‌کنندگان ($count)';
  }

  @override
  String get details => 'جزئیات';

  @override
  String get allDay => 'تمام روز';

  @override
  String get happeningNow => 'در حال برگزاری';

  @override
  String inDuration(String duration) {
    return 'تا $duration دیگر';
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
  String get attendeeAccepted => 'پذیرفته';

  @override
  String get attendeeDeclined => 'نپذیرفته';

  @override
  String get attendeeMaybe => 'شاید';

  @override
  String get attendeeNoReply => 'بدون پاسخ';

  @override
  String get organizer => 'برگزارکننده';

  @override
  String get calendarNoAccounts =>
      'هیچ تقویمی برای این فضای کاری وصل نیست. یکی را از برنامهٔ دسکتاپ وصل کنید — ورود، توکن را روی سرور ذخیره می‌کند.';

  @override
  String get calendarReauthNeeded =>
      'یک حساب تقویم باید دوباره وصل شود — آنچه پایین می‌بینید ممکن است قدیمی باشد. از برنامهٔ دسکتاپ دوباره وصلش کنید.';

  @override
  String get spacesLoadFailed => 'بارگذاری فضاها ممکن نشد';

  @override
  String get noSpaces => 'فضایی نیست';

  @override
  String get spacesEmptyDescription =>
      'فضاهای این فضای کاری اینجا ظاهر می‌شوند.';

  @override
  String get newSpaceFolder => 'پوشهٔ جدید';

  @override
  String get folderName => 'نام پوشه';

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
  String get create => 'ایجاد';

  @override
  String get otherSpaces => 'فضاهای دیگر';

  @override
  String get folderUpdateFailed => 'به‌روزرسانی پوشه‌ها ممکن نشد';

  @override
  String get thread => 'رشته';

  @override
  String get agentWorking => 'عامل در حال کار است';

  @override
  String get messagesLoadFailed => 'بارگذاری پیام‌ها ممکن نشد';

  @override
  String get noMessagesYet => 'هنوز پیامی نیست';

  @override
  String get noMessagesDescription => 'پیامی بفرستید تا گفتگو شروع شود.';

  @override
  String get agentResponding => 'عامل در حال پاسخ';

  @override
  String get agentFinished => 'عامل تمام کرد';

  @override
  String attachmentsTooLarge(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$names⁩ برای ارسال از اینجا خیلی بزرگ هستند.',
      one: '⁨$names⁩ برای ارسال از اینجا خیلی بزرگ است.',
    );
    return '$_temp0';
  }

  @override
  String get teammate => 'هم‌تیمی';

  @override
  String get systemSender => 'سیستم';

  @override
  String get agent => 'عامل';

  @override
  String get attachFile => 'پیوست کردن فایل';

  @override
  String get messageHint => 'پیام';

  @override
  String get articlesLoadFailed => 'بارگذاری مقاله‌ها ممکن نشد';

  @override
  String get noArticles => 'مقاله‌ای نیست';

  @override
  String get articlesEmptyDescription =>
      'مقاله‌های تازه با به‌روزرسانی خوراک‌ها اینجا ظاهر می‌شوند.';

  @override
  String get unread => 'خوانده‌نشده';

  @override
  String get allFeeds => 'همهٔ خوراک‌ها';

  @override
  String get save => 'ذخیره';

  @override
  String get unsave => 'لغو ذخیره';

  @override
  String get readFullArticle => 'خواندن مقالهٔ کامل';

  @override
  String get ticketsLoadFailed => 'بارگذاری تیکت‌ها ممکن نشد';

  @override
  String get noTickets => 'تیکتی نیست';

  @override
  String get ticketsEmptyDescription =>
      'تیکت‌های این فضای کاری اینجا ظاهر می‌شوند.';

  @override
  String get all => 'همه';

  @override
  String get ticket => 'تیکت';

  @override
  String get ticketLoadFailed => 'بارگذاری تیکت ممکن نشد';

  @override
  String assignedTo(String name) {
    return 'تخصیص به $name';
  }

  @override
  String get openInBrowser => 'باز کردن در مرورگر';

  @override
  String get status => 'وضعیت';

  @override
  String get assign => 'تخصیص';

  @override
  String get reassign => 'تخصیص دوباره';

  @override
  String get statusOpen => 'برای انجام';

  @override
  String get statusInProgress => 'در جریان';

  @override
  String get statusBlocked => 'مسدود';

  @override
  String get statusInReview => 'در بازبینی';

  @override
  String get statusDone => 'انجام‌شده';

  @override
  String get statusBacklog => 'بک‌لاگ';

  @override
  String get lensNeedsMe => 'نیاز به من';

  @override
  String get lensMine => 'مال من';

  @override
  String get prsLoadFailed => 'بارگذاری pull requestها ممکن نشد';

  @override
  String get noOpenPullRequests => 'هیچ pull request بازی نیست';

  @override
  String get nothingWaitingOnReview => 'چیزی منتظر بازبینی شما نیست';

  @override
  String get noOwnOpenPullRequests => 'هیچ pull request بازی ندارید';

  @override
  String get nothingBlocked => 'چیزی مسدود نیست';

  @override
  String get prsEmptyDescription =>
      'pull requestهای مخزن‌های این فضای کاری اینجا ظاهر می‌شوند.';

  @override
  String get refreshPullRequests => 'تازه‌سازی pull requestها';

  @override
  String get noForgeConnected =>
      'هیچ میزبانی کدی روی سرور وصل نیست، بنابراین نمی‌توان pull requestها را گرفت. یکی را از برنامهٔ دسکتاپ وصل کنید.';

  @override
  String get draft => 'پیش‌نویس';

  @override
  String get merged => 'ادغام‌شده';

  @override
  String get closed => 'بسته';

  @override
  String get open => 'باز';

  @override
  String get approved => 'تأییدشده';

  @override
  String get changesRequested => 'درخواست تغییرات';

  @override
  String get reviewRequired => 'نیاز به بازبینی';

  @override
  String get checksPassing => 'بررسی‌ها موفق';

  @override
  String get checksFailing => 'بررسی‌ها ناموفق';

  @override
  String get checksRunning => 'بررسی‌ها در حال اجرا';

  @override
  String prSemanticLabel(String title, String status) {
    return '$title، $status';
  }

  @override
  String get pullRequest => 'Pull request';

  @override
  String get prLoadFailed => 'بارگذاری این pull request ممکن نشد';

  @override
  String get openOnForge => 'باز کردن در میزبانی کد';

  @override
  String get requestChangesNeedsComment =>
      'نظری بنویسید که توضیح دهد چه چیزی باید تغییر کند.';

  @override
  String get conversation => 'گفتگو';

  @override
  String get files => 'فایل‌ها';

  @override
  String get checks => 'بررسی‌ها';

  @override
  String labelWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String filesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل',
      one: '1 فایل',
    );
    return '$_temp0';
  }

  @override
  String commitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کامیت',
      one: '1 کامیت',
    );
    return '$_temp0';
  }

  @override
  String get conflicts => 'تعارض‌ها';

  @override
  String get reviewers => 'بازبین‌ها';

  @override
  String get noDescriptionNoComments => 'هنوز توضیح و نظری نیست.';

  @override
  String get noChangedFiles => 'فایل تغییریافته‌ای نیست.';

  @override
  String get noChecksReported => 'برای کامیت ⁨head⁩ هیچ بررسی‌ای گزارش نشده.';

  @override
  String get reviewCommentHint => 'نظر بازبینی بنویسید…';

  @override
  String get comment => 'نظر';

  @override
  String get commentPosted => 'نظر ثبت شد';

  @override
  String get request => 'درخواست';

  @override
  String get squashAndMerge => 'اسکواش و ادغام';

  @override
  String noActionsAvailable(String status) {
    return '$status — اقدامی در دسترس نیست.';
  }

  @override
  String get reviewApproved => 'تأیید کرد';

  @override
  String get reviewRequestedChanges => 'درخواست تغییرات کرد';

  @override
  String get reviewCommented => 'بازبینی کرد';

  @override
  String get reviewPending => 'در انتظار';

  @override
  String get unknownAuthor => 'ناشناخته';

  @override
  String get githubBotAccount => 'ربات';

  @override
  String hideDiffFor(String file) {
    return 'پنهان کردن دیف ⁨$file⁩';
  }

  @override
  String showDiffFor(String file) {
    return 'نمایش دیف ⁨$file⁩';
  }

  @override
  String get checkRunning => 'در حال اجرا';

  @override
  String get checkPassed => 'موفق';

  @override
  String get checkFailed => 'ناموفق';

  @override
  String get checkCancelled => 'لغوشده';

  @override
  String get checkSkipped => 'ردشده';

  @override
  String labelWithDuration(String label, String duration) {
    return '$label · $duration';
  }

  @override
  String checkSemanticLabel(String name, String state) {
    return '⁨$name⁩، $state';
  }

  @override
  String get noTextDiff =>
      'برای این فایل دیف متنی نیست — باینری است، یا برای میزبانی کد خیلی بزرگ است که برگرداند.';

  @override
  String showRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نمایش $count خط باقی‌مانده',
      one: 'نمایش خط باقی‌مانده',
    );
    return '$_temp0';
  }

  @override
  String unchangedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط بدون تغییر',
      one: '1 خط بدون تغییر',
    );
    return '$_temp0';
  }

  @override
  String get jumpToLatest => 'پرش به آخرین';

  @override
  String get streaming => 'در حال استریم';

  @override
  String get working => 'در حال کار';

  @override
  String get input => 'ورودی';

  @override
  String get output => 'خروجی';

  @override
  String get now => 'الان';

  @override
  String agoMinutes(int count) {
    return '$count د';
  }

  @override
  String agoHours(int count) {
    return '$count س';
  }

  @override
  String agoDays(int count) {
    return '$count ر';
  }

  @override
  String get today => 'امروز';

  @override
  String get tomorrow => 'فردا';

  @override
  String get yesterday => 'دیروز';

  @override
  String durationMinutes(int count) {
    return '$count د';
  }

  @override
  String durationHours(int count) {
    return '$count س';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get mobileConversations => 'گفتگوها';

  @override
  String get mobileNewConversation => 'گفتگوی جدید';

  @override
  String get mobileConversationName => 'نام گفتگو';

  @override
  String get mobileRename => 'تغییر نام';

  @override
  String get mobileManageSpace => 'مدیریت فضا';

  @override
  String get mobileArchived => 'بایگانی‌شده';

  @override
  String get mobileSearchMessages => 'جستجو در همهٔ پیام‌های این فضا';

  @override
  String get mobileSearch => 'جستجو';

  @override
  String get mobileNoResults => 'نتیجه‌ای یافت نشد';

  @override
  String get mobileReopen => 'بازگشایی';

  @override
  String get mobileArchive => 'بایگانی';

  @override
  String get mobileProgress => 'پیشرفت و زمینه';

  @override
  String get mobileReadFailed =>
      'نشان‌گذاری این گفتگو به‌عنوان خوانده‌شده ممکن نبود';

  @override
  String get mobileSendFailed => 'پیام ارسال نشد. پیش‌نویس شما همچنان اینجاست.';

  @override
  String get sentAttachmentUnavailable => 'پیوست در دسترس نیست';

  @override
  String get sentAttachmentLoadFailed => 'بارگذاری پیوست ممکن نشد';

  @override
  String get mobileActionFailed => 'کنش ناموفق بود';

  @override
  String get mobileRemove => 'برداشتن';

  @override
  String get mobileLinkedMessage => 'پیام پیوندشده';

  @override
  String get mobileOlderMessages => 'پیام‌های قدیمی‌تر';

  @override
  String get mobileMessageActions => 'کنش‌های پیام';

  @override
  String get mobileOpenThread => 'باز کردن رشته';

  @override
  String get mobileCopyLink => 'کپی پیوند';

  @override
  String get mobileStopRun => 'توقف اجرا';

  @override
  String get mobileStopRunConfirm =>
      'اجرای این عامل متوقف شود؟ کارهای انجام‌شده حفظ می‌شوند.';

  @override
  String get mobileControlUnsupported =>
      'این اجرا پایان یافته یا از این کنترل پشتیبانی نمی‌کند.';

  @override
  String get mobilePauseRequested => 'درخواست مکث در مرز نوبت بعدی ثبت شد';

  @override
  String get mobileResumed => 'اجرا از سر گرفته شد';

  @override
  String get mobileStopRequested => 'درخواست توقف ثبت شد';

  @override
  String get mobileQueuedMessages => 'پیام‌های در صف';

  @override
  String get mobilePauseRun => 'مکث در نوبت بعدی';

  @override
  String get mobileResumeRun => 'ازسرگیری';

  @override
  String get mobileEditQueued => 'ویرایش پیام در صف';

  @override
  String get mobileSteerNow => 'هدایت همین حالا';

  @override
  String get mobileMoveUp => 'حرکت به بالا';

  @override
  String get mobileMoveDown => 'حرکت به پایین';

  @override
  String get mobileQueueChanged =>
      'صف تغییر کرده یا این اجرا هدایت هم‌زمان را نمی‌پذیرد. صفحه را تازه‌سازی کنید و دوباره تلاش کنید.';

  @override
  String get mobileActivity => 'فعالیت';

  @override
  String get mobilePermissions => 'مجوزها و حسابرسی';

  @override
  String get mobileGoals => 'هدف‌های تحت نظارت';

  @override
  String get mobileCredentials => 'اتصال‌ها و اعتبارنامه‌ها';

  @override
  String get mobileWorkspaceUnavailable =>
      'این فضای کاری در دسترس نیست یا دیگر به آن دسترسی ندارید.';

  @override
  String get mobilePrReviewThreads => 'رشته‌های بازبینی';

  @override
  String get mobilePrThreadsLoadFailed => 'بارگیری رشته‌های بازبینی ممکن نبود';

  @override
  String get mobilePrNoReviewThreads =>
      'هنوز رشتهٔ بازبینی درون‌خطی وجود ندارد';

  @override
  String get mobilePrCommentPermissionDenied =>
      'اجازهٔ ثبت نظر در این مخزن را ندارید.';

  @override
  String get mobilePrPermissionChecking => 'در حال بررسی مجوزهای ثبت نظر…';

  @override
  String get mobilePrPermissionLoadFailed =>
      'بررسی مجوزهای ثبت نظر ممکن نبود. برای ثبت نظر دوباره تلاش کنید.';

  @override
  String mobilePrThreadLine(String side, String line) {
    return 'خط $line در $side';
  }

  @override
  String get mobilePrOriginalSide => 'اصلی';

  @override
  String get mobilePrSelectCommentLine => 'خطی را برای نظر دادن انتخاب کنید';

  @override
  String get mobilePrUpdatedSide => 'به‌روزرسانی‌شده';

  @override
  String get mobilePrThreadResolved => 'حل‌شده';

  @override
  String get mobilePrReplyHint => 'پاسخی بنویسید…';

  @override
  String get mobilePrCommentRequired => 'پیش از انتشار، نظری بنویسید.';

  @override
  String get mobilePrReply => 'پاسخ دادن';

  @override
  String get mobilePrReopenThread => 'بازگشایی رشته';

  @override
  String get mobilePrResolveThread => 'حل رشته';

  @override
  String get mobilePrResolvePermissionDenied =>
      'فقط نویسندهٔ Pull request یا فردی با دسترسی نوشتن می‌تواند این رشته را حل کند.';

  @override
  String mobilePrCommentOnLine(String side, String line) {
    return 'ثبت نظر روی خط $line در $side';
  }

  @override
  String get mobilePrInlineCommentHint => 'نظر درون‌خطی بنویسید…';

  @override
  String get mobilePrPostInlineComment => 'انتشار نظر';

  @override
  String get mobilePrCommentUnavailable =>
      'نظرهای درون‌خطی برای این Pull request در دسترس نیستند.';

  @override
  String get mobilePrPatchUnavailable =>
      'سرویس میزبانی کد وصلهٔ متنی این فایل را ارائه نکرد.';

  @override
  String get mobilePrNoPatchForFile => 'وصلهٔ این فایل در دسترس نیست.';

  @override
  String get mobileTicketNew => 'تیکت جدید';

  @override
  String get mobileTicketCreate => 'ایجاد تیکت';

  @override
  String get mobileTicketEdit => 'ویرایش تیکت';

  @override
  String get mobileTicketTitle => 'عنوان';

  @override
  String get mobileTicketTitleRequired =>
      'برای ذخیرهٔ این تیکت، عنوانی وارد کنید.';

  @override
  String get mobileTicketDescription => 'شرح';

  @override
  String get mobileTicketMarkdownHint => 'جزئیات را با Markdown بنویسید';

  @override
  String get mobileTicketPriority => 'اولویت';

  @override
  String get mobileTicketPriorityNone => 'بدون اولویت';

  @override
  String get mobileTicketPriorityUrgent => 'فوری';

  @override
  String get mobileTicketPriorityHigh => 'بالا';

  @override
  String get mobileTicketPriorityMedium => 'متوسط';

  @override
  String get mobileTicketPriorityLow => 'پایین';

  @override
  String get mobileTicketLabels => 'برچسب‌ها';

  @override
  String get mobileTicketLabelsHint => 'هر برچسب در یک خط';

  @override
  String get mobileTicketLabelsHelp => 'هر برچسب را در خطی جداگانه وارد کنید.';

  @override
  String mobileTicketWorkspaceProvider(String provider) {
    return 'ثبت‌شده در $provider';
  }

  @override
  String get mobileTicketProviderLocal => 'Control Center';

  @override
  String get mobileTicketUnassigned => 'بدون تخصیص';

  @override
  String get mobileTicketAssignedFilter => 'تخصیص‌یافته';

  @override
  String get mobileTicketSearch => 'جستجوی تیکت‌ها';

  @override
  String get mobileTicketSearchHint => 'عنوان، کلید، شرح، برچسب یا فرد مسئول';

  @override
  String get mobileTicketClearSearch => 'پاک کردن جستجوی تیکت‌ها';

  @override
  String get mobileTicketNoMatches => 'تیکت مطابقی یافت نشد';

  @override
  String get mobileTicketAdjustFilters =>
      'جستجوی دیگری انجام دهید یا فیلترها را تغییر دهید.';

  @override
  String get mobileTicketClearFilters => 'پاک کردن فیلترها';

  @override
  String get mobileTicketNotFound => 'تیکت یافت نشد';

  @override
  String get mobileTicketNotFoundDescription =>
      'این تیکت شاید حذف شده یا از این فضای کاری منتقل شده باشد.';

  @override
  String get mobileTicketWorkspaceChanged =>
      'فضای کاری تغییر کرده است. پیش از ذخیره، به فضای کاری فعلی برگردید.';

  @override
  String get mobileTicketOpenLinkedSpace => 'باز کردن فضای پیوندشده';

  @override
  String get mobileTicketReadOnly =>
      'برای تغییر تیکت‌ها باید عضو فضای کاری باشید.';

  @override
  String get permissionTitle => 'مجوزها';

  @override
  String get permissionWorkspaceFailed => 'بارگیری فضای کاری ممکن نبود';

  @override
  String get permissionNoWorkspace =>
      'برای بررسی مجوزها یک فضای کاری انتخاب کنید.';

  @override
  String get permissionLoading => 'در حال بارگیری مجوزها…';

  @override
  String get permissionScopeDescription =>
      'نحوهٔ تصمیم‌گیری برای هر کنش را در این محدوده ببینید. عامل‌ها و فضاها می‌توانند قواعد فضای کاری را به ارث ببرند.';

  @override
  String get permissionScope => 'محدودهٔ سیاست';

  @override
  String get permissionWorkspaceScope => 'فضای کاری';

  @override
  String get permissionSpaceScope => 'فضا';

  @override
  String get permissionTargetsFailed => 'بارگیری هدف‌های محدوده ممکن نبود';

  @override
  String get permissionNoTargets => 'در این محدوده هدفی در دسترس نیست.';

  @override
  String get permissionRoleFailed => 'تأیید نقش شما در فضای کاری ممکن نبود';

  @override
  String get permissionMemberRequired =>
      'برای دیدن قواعد سیاست باید عضو فضای کاری باشید.';

  @override
  String get permissionRulesFailed => 'بارگیری قواعد سیاست ممکن نبود';

  @override
  String get permissionAuditAdminOnly =>
      'تاریخچهٔ مجوزدهی فقط برای مدیران فضای کاری در دسترس است.';

  @override
  String get permissionAllow => 'اجازه';

  @override
  String get permissionAsk => 'ابتدا بپرس';

  @override
  String get permissionDeny => 'رد';

  @override
  String get permissionFileDelete => 'حذف فایل‌ها';

  @override
  String get permissionFileWriteOutsideWorktree => 'نوشتن خارج از درخت کاری';

  @override
  String get permissionGitCommit => 'ثبت تغییرات';

  @override
  String get permissionGitPush => 'ارسال commitها';

  @override
  String get permissionPrCreate => 'ایجاد Pull request';

  @override
  String get permissionPrPublish => 'به‌روزرسانی یا ادغام pull requestها';

  @override
  String get permissionVendorSyncWrite => 'نوشتن در همگام‌سازی ارائه‌دهنده';

  @override
  String get permissionNetworkEgress => 'دسترسی به شبکه';

  @override
  String get permissionSecretAccess => 'دسترسی به اطلاعات محرمانه';

  @override
  String get permissionPackageInstall => 'نصب بسته‌ها';

  @override
  String get permissionProcessSpawn => 'ایجاد فرایندها';

  @override
  String get permissionWorkspaceMutation => 'تغییر فضای کاری';

  @override
  String get permissionEnclosureControl => 'کنترل محیط محصور';

  @override
  String get permissionChangeFailed => 'تغییر قاعده ممکن نبود';

  @override
  String get permissionEffectiveDescription =>
      'قاعدهٔ مؤثر در این محدوده بدون آرگومان کنش. مجوزهای مشروط زیر فقط برای درخواست‌های مطابق اعمال می‌شوند؛ تصمیم نهایی را سرور می‌گیرد.';

  @override
  String get permissionScopedGrants => 'قواعد این محدوده';

  @override
  String get permissionModePreset => 'پیش‌تنظیم حالت';

  @override
  String get permissionBuiltInDefault => 'پیش‌فرض داخلی';

  @override
  String get permissionRemembered => 'تأیید پابرجا';

  @override
  String get permissionSource => 'منبع';

  @override
  String permissionSetAtThisScope(String source) {
    return '$source · تنظیم‌شده در اینجا';
  }

  @override
  String permissionInheritedFrom(String source) {
    return '$source · به‌ارث‌رسیده';
  }

  @override
  String permissionExpiresAt(String date) {
    return 'انقضا: $date';
  }

  @override
  String get permissionSetHere => 'تنظیم قاعده در اینجا';

  @override
  String get permissionConfirmRevoke => 'تأیید لغو';

  @override
  String get permissionRevokeRule => 'لغو قاعده';

  @override
  String permissionCommandPrefix(String prefix) {
    return 'پیشوند فرمان: $prefix';
  }

  @override
  String get permissionNoExpiry => 'بدون انقضا';

  @override
  String get permissionExpired => 'منقضی';

  @override
  String get permissionExplicitRule => 'قاعدهٔ صریح';

  @override
  String get permissionEnforcementAdvisory =>
      'راهنمایی: قواعد «ابتدا بپرس» بدون درخواست تأیید ثبت می‌شوند';

  @override
  String get permissionEnforcementSoft =>
      'اجرای نرم: عبور از قاعده به مجوز نیاز دارد';

  @override
  String get permissionEnforcementHard => 'اجرای سخت: قابل عبور نیست';

  @override
  String permissionPaths(String paths) {
    return 'مسیرها: $paths';
  }

  @override
  String permissionRefs(String refs) {
    return 'ارجاع‌های Git: $refs';
  }

  @override
  String permissionHosts(String hosts) {
    return 'میزبان‌ها: $hosts';
  }

  @override
  String permissionCommands(String commands) {
    return 'فرمان‌ها: $commands';
  }

  @override
  String permissionTools(String tools) {
    return 'ابزارها: $tools';
  }

  @override
  String get permissionNotInEffect => 'هنگام رد این کنش اعمال نمی‌شود';

  @override
  String permissionMaxCount(String count) {
    return 'حداکثر تعداد: $count';
  }

  @override
  String permissionMaxCents(String cents) {
    return 'حداکثر سنت: $cents';
  }

  @override
  String get permissionAuditHeading => 'تاریخچهٔ مجوزدهی';

  @override
  String get permissionAuditDescription =>
      'تصمیم‌های اخیر ثبت‌شده در سرور. فقط مدیران می‌توانند گزارش را بررسی یا زنجیرهٔ هش آن را تأیید کنند.';

  @override
  String permissionOnBehalfOf(String user) {
    return 'از طرف $user';
  }

  @override
  String get permissionPrompted => 'تأیید انسانی درخواست شد';

  @override
  String get permissionVerifyChain => 'تأیید زنجیرهٔ حسابرسی';

  @override
  String get permissionVerifyFailed => 'تأیید زنجیرهٔ حسابرسی ممکن نبود';

  @override
  String permissionChainIntact(String count) {
    return 'زنجیره سالم است · $count ورودی بررسی شد';
  }

  @override
  String permissionChainBroken(String sequence, String reason) {
    return 'زنجیره در ورودی $sequence گسسته است: $reason';
  }

  @override
  String get permissionAuditEmpty =>
      'هنوز تصمیمی دربارهٔ مجوزدهی ثبت نشده است.';

  @override
  String get permissionAuditFailed => 'بارگیری تاریخچهٔ مجوزدهی ممکن نبود';

  @override
  String get mobilePlanMissing =>
      'این برنامه دیگر در این فضای کاری در دسترس نیست.';

  @override
  String get mobilePlanProposed => 'در انتظار بازبینی';

  @override
  String get mobilePlanApproved => 'تأییدشده';

  @override
  String get mobilePlanRejected => 'ردشده';

  @override
  String get mobilePlanSuperseded => 'منسوخ';

  @override
  String get mobilePlanSteps => 'گام‌ها';

  @override
  String get mobilePlanNoSteps => 'برای این برنامه گامی ارسال نشده است.';

  @override
  String get mobilePlanAssumptions => 'شفاف‌سازی‌ها';

  @override
  String mobilePlanDependsOn(String keys) {
    return 'وابسته به $keys';
  }

  @override
  String get mobilePlanReject => 'رد برنامه';

  @override
  String get mobilePlanRejectConfirm => 'این برنامه رد شود؟ اجرا نخواهد شد.';

  @override
  String get mobilePlanApproveAndRun => 'تأیید و اجرا';

  @override
  String get mobilePlanApproveConfirmTitle => 'این برنامه تأیید شود؟';

  @override
  String get mobilePlanApproveConfirm =>
      'عامل گفتگو همین حالا شروع به اجرای آن می‌کند. اجرا ممکن است هزینه‌ای داشته باشد.';

  @override
  String get mobileGoalsTitle => 'هدف‌های تحت نظارت';

  @override
  String get mobileGoalsLoadFailed => 'بارگیری هدف‌های تحت نظارت ممکن نبود';

  @override
  String get mobileGoalsEmpty => 'هنوز هدفی تحت نظارت نیست';

  @override
  String get mobileGoalsEmptyDescription =>
      'در یک فضا هدفی آغاز کنید یا در گفتگو /goal بفرستید.';

  @override
  String get mobileGoalMissing =>
      'این هدف دیگر در این فضای کاری در دسترس نیست.';

  @override
  String get mobileGoalActive => 'فعال';

  @override
  String get mobileGoalPaused => 'مکث‌شده';

  @override
  String get mobileGoalCompleted => 'کامل‌شده';

  @override
  String get mobileGoalFailed => 'ناموفق';

  @override
  String get mobileGoalCancelled => 'لغوشده';

  @override
  String get mobileGoalBudgetExhausted => 'بودجه به پایان رسید';

  @override
  String mobileGoalFailures(String count) {
    return 'اجراهای ناموفق پیاپی: $count';
  }

  @override
  String get mobileGoalFailedDescription =>
      'ناظر پس از چند اجرای ناموفق متوقف شد. جزئیات را در گفتگو ببینید.';

  @override
  String get mobileGoalPause => 'مکث هدف';

  @override
  String get mobileGoalResume => 'ازسرگیری هدف';

  @override
  String get mobileGoalStop => 'لغو هدف';

  @override
  String get mobileGoalStopConfirm =>
      'این هدف تحت نظارت برای همیشه لغو شود؟ از سر گرفته نخواهد شد.';

  @override
  String get mobileGoalRaiseBudget => 'افزایش بودجه و ازسرگیری';

  @override
  String mobileGoalRaiseTo(String amount) {
    return 'افزایش بودجه به $amount و ازسرگیری';
  }

  @override
  String mobileGoalRaiseConfirm(String oldCap, String newCap) {
    return 'سقف هزینهٔ این هدف از $oldCap به $newCap افزایش یابد و هزینه‌کرد از سر گرفته شود؟';
  }

  @override
  String get mobileGoalOpenConversation => 'باز کردن گفتگوی هدف';

  @override
  String get mobileGoalCreate => 'شروع هدف تحت نظارت';

  @override
  String get mobileGoalChooseSpace => 'اجرا در فضا';

  @override
  String get mobileGoalNoSpaces => 'پیش از شروع هدف، فضایی ایجاد کنید.';

  @override
  String get mobileGoalObjectiveHint => 'عامل باید به چه نتیجه‌ای برسد؟';

  @override
  String get mobileGoalBudgetUsd => 'سقف هزینه (USD)';

  @override
  String get mobileGoalCreateInvalid =>
      'فضا و عامل را انتخاب کنید، هدفی بنویسید و سقف هزینهٔ مثبت به دلار آمریکا تعیین کنید.';

  @override
  String mobileGoalCreateConfirm(String cap) {
    return 'هدف تحت نظارت با حداکثر هزینهٔ $cap آغاز شود؟ عامل ممکن است بلافاصله شروع کند.';
  }

  @override
  String get mobileGoalUnavailable =>
      'اتصال به سرور آماده نیست. پس از اتصال دوباره تلاش کنید.';

  @override
  String get mobileGoalConversationMissing =>
      'گفتگوی انتخاب‌شده دیگر در این فضای کاری در دسترس نیست.';

  @override
  String get mobileGoalCreateSent =>
      'هدف آغاز شد. وضعیت ناظر در این فهرست نمایش داده می‌شود.';

  @override
  String get mobileGoalStartRefused =>
      'هیچ اجرایی برای هدف آغاز نشد. دلیل ناظر را در گفتگو ببینید.';

  @override
  String mobileGoalSelectedSpace(String name) {
    return '$name انتخاب شد';
  }

  @override
  String get requestUnavailable =>
      'این درخواست دیگر در فضای کاری فعال در دسترس نیست.';

  @override
  String get requestAlreadyResolved => 'این درخواست قبلاً رسیدگی شده است.';

  @override
  String get inboxCredentialsBlocked => 'اعتبارنامه‌های مانع اجرا';

  @override
  String get inboxSyncFailures => 'همگام‌سازی‌های ناموفق ارائه‌دهندگان';

  @override
  String get inboxConfigureCredentials => 'پیکربندی اعتبارنامه‌ها';

  @override
  String get openTicket => 'باز کردن تیکت';

  @override
  String get activityTitle => 'فعالیت';

  @override
  String get activityClearAll => 'پاک کردن فعالیت‌ها';

  @override
  String get activityClearConfirm =>
      'این کار همهٔ فعالیت‌هایی را که تاکنون برای شما ثبت شده‌اند در تمام دستگاه‌ها پنهان می‌کند. فعالیت‌های جدید همچنان نمایش داده می‌شوند.';

  @override
  String get activityMarkAllRead => 'نشان‌گذاری همه به‌عنوان خوانده‌شده';

  @override
  String get activityMarkAllConfirm =>
      'همهٔ موارد فعالیت این فضای کاری در تمام دستگاه‌هایتان به‌عنوان خوانده‌شده نشان‌گذاری شوند؟';

  @override
  String get activityMarkRead => 'نشان‌گذاری به‌عنوان خوانده‌شده';

  @override
  String get activityMarkUnread => 'نشان‌گذاری به‌عنوان خوانده‌نشده';

  @override
  String get activityDismiss => 'نادیده گرفتن';

  @override
  String get activityResolved => 'حل‌شده';

  @override
  String get activityOpen => 'باز';

  @override
  String get activityEmpty => 'هنوز فعالیتی نیست';

  @override
  String get activityLoadFailed => 'بارگیری فعالیت‌ها ممکن نبود';

  @override
  String get activityAgentWaiting => 'عامل به اطلاعات نیاز دارد';

  @override
  String get activityAgentBlocked => 'کنش عامل مسدود شد';

  @override
  String get activityMessage => 'پیام جدید';

  @override
  String get activityPullRequest => 'به‌روزرسانی Pull request';

  @override
  String get activityRig => 'به‌روزرسانی محیط محصور';

  @override
  String get activityEvent => 'به‌روزرسانی';

  @override
  String get activityPrReady => 'Pull request آمادهٔ ادغام است';

  @override
  String get activityPrBlocked => 'ادغام Pull request مسدود شد';

  @override
  String get activityPrApproved => 'Pull request تأیید شد';

  @override
  String get activityPrChanges => 'درخواست تغییرات';

  @override
  String get activityPrChecksFailed => 'بررسی‌های Pull request ناموفق بودند';

  @override
  String get activityPrChecksRecovered =>
      'بررسی‌های Pull request دوباره موفق شدند';

  @override
  String get activityPrComment => 'نظر در Pull request';

  @override
  String get activityPrPublished => 'Pull request منتشر شد';

  @override
  String get activityPrMerged => 'Pull request ادغام شد';

  @override
  String get activityPrMentioned => 'در یک Pull request به شما اشاره شد';

  @override
  String get activityPrReviewRequested => 'درخواست بازبینی';

  @override
  String get activityPrReviewStale => 'بازبینی نیاز به تازه‌سازی دارد';

  @override
  String get activityTicketAssigned => 'تیکت تخصیص یافت';

  @override
  String get activityTicketChanged => 'وضعیت تیکت تغییر کرد';

  @override
  String get activityMeetingSoon => 'جلسه به‌زودی شروع می‌شود';

  @override
  String get activityCalendarExpired => 'اتصال تقویم منقضی شد';

  @override
  String get activityRigControl => 'کنترل محیط محصور تغییر کرد';

  @override
  String get activityRigClosed => 'محیط محصور متوقف شد';

  @override
  String get mobileSpacesSearch => 'جستجوی فضاها';

  @override
  String get mobileSpacesArchived => 'بایگانی‌شده';

  @override
  String get mobileSpacesActive => 'فعال';

  @override
  String get mobileSpacesNew => 'فضای جدید';

  @override
  String get mobileSpacesManage => 'مدیریت فضا';

  @override
  String get mobileSpacesName => 'نام فضا';

  @override
  String get mobileSpacesMembers => 'افراد';

  @override
  String get mobileSpacesRepos => 'مخزن‌ها';

  @override
  String get mobileSpacesAllRepos => 'همهٔ مخزن‌های پیوندشده';

  @override
  String get mobileSpacesNoRepos => 'مخزنی نیست';

  @override
  String get mobileSpacesBaseBranch => 'شاخهٔ پایه (اختیاری)';

  @override
  String get mobileSpacesDefaultBranch => 'شاخهٔ پیش‌فرض';

  @override
  String get mobileSpacesMode => 'حالت';

  @override
  String get modeAgent => 'عامل';

  @override
  String get modeReview => 'بازبینی';

  @override
  String get modePlan => 'برنامه';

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
  String get mobileSpacesAutonomy => 'جایگزینی سطح خودمختاری';

  @override
  String get mobileSpacesAutonomyInherited => 'به ارث رسیده';

  @override
  String get mobileSpacesAutonomyPropose => 'فقط پیشنهاد';

  @override
  String get mobileSpacesAutonomyApproval => 'عمل با تأیید';

  @override
  String get mobileSpacesAutonomyFreely => 'عمل آزاد';

  @override
  String get mobileSpacesAutonomyNotice =>
      'این جایگزینی نمی‌تواند درخواست‌های تأیید یا ردهای سیاست کنش را دور بزند. فقط مدیران فضای کاری می‌توانند آن را تغییر دهند.';

  @override
  String get mobileSpacesArchive => 'بایگانی فضا';

  @override
  String get mobileSpacesReopen => 'بازگشایی فضا';

  @override
  String get mobileSpacesSave => 'ذخیرهٔ تغییرات';

  @override
  String get mobileSpacesCreate => 'ایجاد فضا';

  @override
  String get mobileSpacesOperationFailed => 'به‌روزرسانی فضا ممکن نبود';

  @override
  String get mobileSpacesMissing => 'فضا در این فضای کاری یافت نشد';

  @override
  String get mobileSpacesEmptyName => 'نامی برای فضا وارد کنید';

  @override
  String get mobileSpacesNoMatches => 'فضای مطابقی یافت نشد';

  @override
  String get mobileSpacesUnread => 'پاسخ خوانده‌نشدهٔ عامل';

  @override
  String get mobileSpacesNeedsInput => 'به پاسخ شما نیاز دارد';

  @override
  String get mobileSpacesRunning => 'عامل در حال اجراست';

  @override
  String get mobileSpacesNoMembers => 'عضو دیگری در فضای کاری نیست';

  @override
  String get mobileSpacesRepoError => 'بارگیری مخزن‌ها ممکن نبود';

  @override
  String get mobileSpacesRetry => 'تلاش مجدد';

  @override
  String get mobileSpacesBranchUnavailable =>
      'هنگام ایجاد فضا، شاخهٔ پایه را انتخاب یا وارد کنید؛ شاخهٔ پایهٔ فضای موجود قابل تغییر نیست.';

  @override
  String get mobileSpacesArchivedEmpty => 'فضای بایگانی‌شده‌ای نیست';

  @override
  String get mobileSpacesAllRepoWarning =>
      'مخزن‌هایی که بعداً به فضای کاری پیوند می‌خورند نیز در این فضا قرار می‌گیرند.';

  @override
  String get mobileSpacesCreatedRetry =>
      'فضا ایجاد شد. افزودن افراد را دوباره امتحان کنید یا صفحهٔ مدیریت فضا را باز کنید.';

  @override
  String get progressTitle => 'پیشرفت';

  @override
  String get progressConversation => 'گفتگو';

  @override
  String get progressLoadFailed => 'بارگیری پیشرفت ممکن نبود';

  @override
  String get progressUnavailable => 'گفتگو در دسترس نیست';

  @override
  String get progressUnavailableDescription =>
      'این گفتگو در فضای کاری و فضای فعال نیست. برای ادامه به فضای آن برگردید.';

  @override
  String get progressSaveFailed => 'به‌روزرسانی پیشرفت ممکن نبود';

  @override
  String get progressGoal => 'هدف';

  @override
  String get progressNoGoal => 'هدف کاری تعیین نشده است';

  @override
  String get progressSetGoal => 'تعیین هدف';

  @override
  String get progressEditGoal => 'ویرایش هدف';

  @override
  String get progressClearGoal => 'پاک کردن هدف';

  @override
  String get progressGoalRequired => 'پیش از ذخیره، هدفی وارد کنید.';

  @override
  String get progressTodos => 'کارها';

  @override
  String get transcriptToolTodos => 'کارها';

  @override
  String get transcriptToolSearchMemory => 'جست‌وجو در حافظه';

  @override
  String get transcriptToolRenderMedia => 'نمایش رسانه';

  @override
  String get progressNoTodos => 'هنوز کاری نیست';

  @override
  String get progressNewTodo => 'کار جدید';

  @override
  String get progressAddTodo => 'افزودن کار';

  @override
  String get progressEditTodo => 'ویرایش کار';

  @override
  String get progressTodoRequired => 'پیش از ذخیره، کاری وارد کنید.';

  @override
  String get progressTodoNoLongerExists =>
      'آن کار حذف شده است. فهرست را دوباره بارگیری و تلاش کنید.';

  @override
  String get progressWorkspaceChanged =>
      'فضای کاری فعال تغییر کرد. به این گفتگو برگردید و دوباره تلاش کنید.';

  @override
  String progressRemoveTodo(String name) {
    return 'حذف کار $name';
  }

  @override
  String get progressPending => 'در انتظار';

  @override
  String get progressInProgress => 'در جریان';

  @override
  String get progressCompleted => 'کامل‌شده';

  @override
  String get progressMoveUp => 'انتقال کار به بالا';

  @override
  String get progressMoveDown => 'انتقال کار به پایین';

  @override
  String get progressRunTree => 'اجراهای عامل';

  @override
  String get progressNoRuns => 'هنوز اجرایی در این گفتگو نیست';

  @override
  String get progressRunning => 'در حال اجرا';

  @override
  String get progressFailed => 'ناموفق';

  @override
  String get progressUnknown => 'ناشناخته';

  @override
  String get progressHealthy => 'فعال';

  @override
  String get progressBlocked => 'مسدود';

  @override
  String get progressLooping => 'در چرخه';

  @override
  String get progressStalled => 'متوقف‌شده در میانهٔ کار';

  @override
  String get progressDead => 'توقف غیرمنتظره';

  @override
  String get progressQuiet => 'هنوز خروجی‌ای نیست';

  @override
  String get progressCostReported => 'هزینهٔ اعلام‌شده توسط ارائه‌دهنده';

  @override
  String get progressCostNotional => 'قیمت اسمی اشتراک؛ صورتحساب نیست';

  @override
  String get progressCostMixed => 'منابع هزینهٔ ترکیبی';

  @override
  String get progressCostEstimated => 'هزینهٔ تخمینی';

  @override
  String progressDurationSeconds(String seconds) {
    return '$seconds ثانیه';
  }

  @override
  String progressRunDetails(String model, String duration, String cost) {
    return 'مدل: $model · زمان: $duration · هزینه: $cost';
  }

  @override
  String progressStartedAt(String time) {
    return 'شروع $time';
  }

  @override
  String progressLiveness(String state) {
    return 'سلامت: $state';
  }

  @override
  String progressRunTokens(String input, String output) {
    return 'ورودی: $input · خروجی: $output توکن';
  }

  @override
  String get progressOutputPreviewLimited =>
      'فقط ۶۰۰۰ نویسهٔ نخست خروجی ساختاریافته نمایش داده می‌شود.';

  @override
  String progressRetryOf(String runId) {
    return 'تلاش دوباره برای اجرای $runId';
  }

  @override
  String get progressContext => 'زمینه و محدودیت‌ها';

  @override
  String progressContextReading(String used, String window) {
    return '$used / $window توکن';
  }

  @override
  String get progressMeasured =>
      'زمینهٔ اعلام‌شده توسط ارائه‌دهنده در آخرین فراخوانی';

  @override
  String get progressEstimated =>
      'برآوردشده از گفتگوی ذخیره‌شده و زمینهٔ پایدار';

  @override
  String get progressContextUnknown =>
      'میزان استفاده از زمینه هنوز اعلام نشده است';

  @override
  String progressContextPercent(String percent) {
    return '$percent٪ از پنجرهٔ زمینه';
  }

  @override
  String progressConversationTokens(String tokens) {
    return 'گفتگوی زندهٔ ذخیره‌شده: حدود $tokens توکن';
  }

  @override
  String progressInspectionFor(String agent, String model) {
    return 'زمینهٔ پایدار $agent · $model';
  }

  @override
  String get progressContextSystem => 'پرامپت سیستم';

  @override
  String get progressContextRules => 'قواعد';

  @override
  String get progressContextSkills => 'مهارت‌ها';

  @override
  String get progressContextTools => 'تعریف ابزارها';

  @override
  String get progressContextMcp => 'ابزارهای MCP';

  @override
  String get progressContextDeferred => 'ابزارهای تعویق‌افتاده';

  @override
  String get progressContextSubagents => 'گفتگوهای فرعی';

  @override
  String get progressContextRunner => 'اجراکنندهٔ خارجی';

  @override
  String get progressContextMemory => 'حافظه';

  @override
  String get progressContextHistory => 'تاریخچهٔ گفتگو';

  @override
  String progressContextSegment(String label, String tokens) {
    return '$label · $tokens توکن';
  }

  @override
  String progressContextPart(String title, String tokens) {
    return '$title · $tokens توکن';
  }

  @override
  String get progressOutputs => 'خروجی‌های اخیر';

  @override
  String get progressNoOutputs => 'خروجی تازه‌ای از عامل نیست';

  @override
  String get progressStructuredOutputsAbove =>
      'خروجی‌های ساختاریافته در اجراهای عامل در بالا نمایش داده می‌شوند.';

  @override
  String get progressRecentOutputsOnly =>
      'فقط پیام‌های اخیر نمایش داده می‌شوند. برای کارهای قدیمی‌تر گفتگو را باز کنید.';

  @override
  String get progressPlan => 'برنامه';

  @override
  String get progressArtifact => 'آرتیفکت';

  @override
  String get progressResult => 'نتیجه';

  @override
  String get progressHideArtifact => 'پنهان کردن آرتیفکت';

  @override
  String get progressReadArtifact => 'خواندن آرتیفکت';

  @override
  String get progressArtifactUnavailable => 'آرتیفکت دیگر در دسترس نیست';

  @override
  String get progressArtifactPreviewLimited =>
      'پیش‌نمایش محدودی از این آرتیفکت نمایش داده می‌شود.';

  @override
  String get progressDiagramSource => 'کد منبع نمودار';

  @override
  String progressOpenAttachment(String name) {
    return 'باز کردن $name';
  }

  @override
  String get progressOpenPlan => 'باز کردن برنامه';

  @override
  String get progressHidePlan => 'پنهان کردن برنامه';

  @override
  String progressOpenDiff(String label) {
    return 'بازبینی فایل‌های تغییرکرده: $label';
  }

  @override
  String get progressViewMessage => 'دیدن پیام';

  @override
  String get pushTitle => 'اعلان‌های پس‌زمینه';

  @override
  String get pushIntro =>
      'وقتی موضوعی به توجه شما نیاز دارد، حتی با برنامهٔ بسته، هشداری خصوصی دریافت کنید. جزئیات در اتصال رمزگذاری‌شدهٔ شما باقی می‌مانند.';

  @override
  String get pushLoading => 'در حال بررسی تنظیمات اعلان‌ها…';

  @override
  String get pushError =>
      'به‌روزرسانی اعلان‌ها ممکن نبود. اتصال خود را بررسی و دوباره تلاش کنید.';

  @override
  String get pushEnable => 'فعال‌سازی اعلان‌ها';

  @override
  String get pushDisable => 'خاموش کردن اعلان‌ها';

  @override
  String get pushQuiet => 'مکث هشدارها در این دستگاه';

  @override
  String get pushCategories => 'دربارهٔ این موارد خبرم کن';

  @override
  String get pushCategoryAgents => 'عامل‌ها';

  @override
  String get pushCategoryMessages => 'پیام‌ها';

  @override
  String get pushCategoryPullRequests => 'Pull requestها';

  @override
  String get pushCategoryTickets => 'تیکت‌ها';

  @override
  String get pushCategoryCalendar => 'تقویم';

  @override
  String get pushCategoryMachines => 'دستگاه‌ها';

  @override
  String get pushSecureOrigin => 'اعلان‌ها به HTTPS نیاز دارند.';

  @override
  String get pushInstallIos =>
      'در iPhone یا iPad، این برنامه را به صفحهٔ اصلی اضافه کنید و برای فعال‌سازی اعلان‌ها آن را از همان‌جا باز کنید.';

  @override
  String get pushUnsupported =>
      'این مرورگر از اعلان‌های پس‌زمینه پشتیبانی نمی‌کند.';

  @override
  String get pushDenied =>
      'مرورگر گزارش می‌دهد که اعلان‌ها مسدود هستند. مجوز این سایت و تنظیمات اعلان مرورگر یا دستگاه را بررسی کنید، سپس صفحه را تازه‌سازی کنید.';

  @override
  String get pushOsHint =>
      'مرورگر شما همچنین باید در تنظیمات سیستم دستگاه اجازهٔ نمایش اعلان را داشته باشد.';

  @override
  String get pushServiceUnavailable =>
      'سرویس پوش مرورگر اشتراک را رد کرد. برخی مرورگرها مانند Brave آن را به‌طور پیش‌فرض خاموش می‌کنند: در تنظیمات حریم خصوصی مرورگر گزینهٔ پیام‌های پوش را پیدا کنید و دوباره تلاش کنید.';

  @override
  String get pushWorkerUnavailable =>
      'سرویس اعلان در این مرورگر راه‌اندازی نشد. صفحه را دوباره بارگذاری کنید و دوباره تلاش کنید.';

  @override
  String get pushResubscribe => 'اتصال دوبارهٔ اعلان‌ها';

  @override
  String get pushStatusEnabled => 'اعلان‌ها برای این دستگاه روشن هستند.';

  @override
  String get pushStatusDisabled => 'اعلان‌ها برای این دستگاه خاموش هستند.';

  @override
  String get credentialsTitle => 'اتصال‌ها و اعتبارنامه‌ها';

  @override
  String get credentialsIntro =>
      'حساب‌هایی را که اجراها و یکپارچه‌سازی‌هایتان استفاده می‌کنند متصل کنید. اطلاعات محرمانه در سرور شما ذخیره می‌شوند، نه در این تلفن.';

  @override
  String get credentialsModelProviders => 'ارائه‌دهندگان مدل';

  @override
  String get credentialsOwnerOnly =>
      'فقط مالک سرور می‌تواند اعتبارنامه‌های ارائه‌دهندگان مدل را اضافه کند، به آن‌ها وارد شود یا حذفشان کند. این کلیدها میان فضاهای کاری مشترک‌اند.';

  @override
  String get credentialsContactOwner =>
      'از مالک سرور بخواهید ارائه‌دهندهٔ موردنیاز اجرای مسدودشدهٔ شما را متصل کند.';

  @override
  String get credentialsClaudeCode => 'Claude Code';

  @override
  String get credentialsClaudeHostOnly =>
      'Claude Code از طریق رابط خط فرمان در میزبان وارد حساب می‌شود. از مالک سرور بخواهید ورود به حساب را در پایانهٔ میزبان تکمیل یا تمدید کند؛ این کار از تلفن ممکن نیست.';

  @override
  String get credentialsYourForgeAccounts => 'حساب‌های میزبانی کد شما';

  @override
  String get credentialsYourTicketingAccount => 'حساب تیکت‌های شما';

  @override
  String get credentialsLocalTicketsNoLogin =>
      'تیکت‌های محلی نیازی به ورود ندارند. اگر فضای کاری‌تان از Linear استفاده می‌کند، آن را اینجا متصل کنید.';

  @override
  String get credentialsMembershipRequired =>
      'برای مدیریت اعتبارنامه‌های میزبانی کد یا تیکت‌ها باید عضو فضای کاری شوید. از مدیر فضای کاری دسترسی بخواهید.';

  @override
  String get credentialsSwitchWorkspace =>
      'این پیوند به فضای کاری دیگری اشاره می‌کند. پیش از تغییر اعتبارنامه‌ها به آن فضا بروید.';

  @override
  String get credentialsReturnToInbox =>
      'پس از اتصال اعتبارنامه، برای تلاش دوبارهٔ اجرای مسدودشده به صندوق ورودی برگردید. میزبان اجراهای در انتظار را هم خودکار بررسی می‌کند.';

  @override
  String get credentialsLoadFailed =>
      'بارگیری اتصال‌ها ممکن نبود. پیوند سرور را بررسی و دوباره تلاش کنید.';

  @override
  String get credentialsOperationFailed =>
      'تغییر این اتصال ممکن نبود. پیوند سرور، دسترسی خود و اعتبارنامه را بررسی و دوباره تلاش کنید.';

  @override
  String get credentialsConnected => 'متصل';

  @override
  String get credentialsNotConnected => 'متصل نیست';

  @override
  String credentialsSignedInAs(String username) {
    return 'واردشده با نام $username';
  }

  @override
  String get credentialsAccount => 'حساب متصل';

  @override
  String get credentialsStoredKey => 'کلید ذخیره‌شده';

  @override
  String get credentialsActive => 'فعال';

  @override
  String get credentialsRemove => 'برداشتن';

  @override
  String get credentialsRemoveConfirm =>
      'اعتبارنامهٔ ذخیره‌شده‌تان حذف شود؟ ممکن است لازم باشد دوباره وارد شوید.';

  @override
  String get credentialsApiKey => 'کلید API';

  @override
  String get credentialsApiKeyHint => 'کلید API ارائه‌دهنده را جای‌گذاری کنید';

  @override
  String get credentialsBrowserLogin => 'ورود با مرورگر';

  @override
  String get credentialsSignInAgain => 'دوباره وارد شوید';

  @override
  String get credentialsWaitingForLogin => 'در انتظار مجوزدهی در مرورگر شما…';

  @override
  String get credentialsConnectCodePrompt => 'کد تأیید';

  @override
  String get credentialsConnectCodeMalformed =>
      'این شبیه کد ورود نیست. کدها ۸ حرف و رقم دارند.';

  @override
  String get credentialsSignInInvalidCode =>
      'این کد با این ورود جور نیست. آن را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get credentialsSignInTooManyCodes =>
      'تعداد کدهای اشتباه بیش از حد است. ورود را دوباره شروع کنید.';

  @override
  String get credentialsSignInRetryLater =>
      'سرویس ورود اکنون پاسخ نمی‌دهد. یک دقیقه صبر کنید و دوباره امتحان کنید.';

  @override
  String get credentialsSignInRefused =>
      'ورود رد شد. آن را دوباره شروع کنید و همهٔ مجوزهای درخواستی را تأیید کنید.';

  @override
  String get credentialsSignInNotSaved =>
      'ورود انجام شد، اما سرور نتوانست آن را ذخیره کند. دوباره امتحان کنید.';

  @override
  String credentialsSignInUnavailable(String provider) {
    return 'ورود به $provider هنوز روی این سرور تنظیم نشده است.';
  }

  @override
  String get credentialsSignInPhoneUnreachable =>
      'نشانی بازگشت ورود این سرور از تلفن به‌صورت امن در دسترس نیست. از برنامهٔ رومیزی وارد شوید یا از مالک سرور بخواهید یک نشانی HTTPS عمومی تنظیم کند.';

  @override
  String get credentialsLoginTimedOut =>
      'مهلت ورود به پایان رسید. دوباره برای ورود تلاش کنید.';

  @override
  String get credentialsCopyCode => 'کپی کد';

  @override
  String get credentialsDeviceCodeHint =>
      'این کد را در صفحهٔ ارائه‌دهنده تأیید کنید. تا زمانی که سرور ورود را کامل می‌کند، این صفحه را باز نگه دارید.';

  @override
  String get credentialsPasteRedirect => 'کد مجوزدهی یا نشانی بازگشت';

  @override
  String get credentialsPasteRedirectHint =>
      'کد یا نشانی بازگشت کامل ارائه‌دهنده را جای‌گذاری کنید';

  @override
  String get credentialsCompleteLogin => 'تکمیل ورود';

  @override
  String get credentialsUpdateToken => 'به‌روزرسانی توکن';

  @override
  String get credentialsAddToken => 'افزودن توکن';

  @override
  String get credentialsPersonalToken => 'توکن دسترسی شخصی';

  @override
  String get credentialsPersonalTokenHint =>
      'توکن دسترسی شخصی را جای‌گذاری کنید';

  @override
  String get credentialsStopWatching => 'توقف انتظار';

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
  String get permissionHostExecution => 'اجرای فرمان روی میزبان';

  @override
  String get permissionControlPlaneWrite => 'تغییر فضاها، گفتگوها و اجراها';

  @override
  String get permissionControlPlaneDelete => 'حذف فضاها، پایپ‌لاین‌ها و اجراها';

  @override
  String get permissionAutomationChange =>
      'تغییر پایپ‌لاین‌ها، محرک‌ها و زمان‌بندی‌ها';

  @override
  String get permissionRunStart => 'شروع اجراها در فضاها و پایپ‌لاین‌های دیگر';

  @override
  String credentialsSignInLapsed(String provider) {
    return 'ورود شما به $provider منقضی شده است. دوباره وارد شوید.';
  }

  @override
  String get credentialsSignInPaused =>
      'متوقف شده: سرویس ورود این فضای کاری تغییر کرده است. با بازگشت سرویس دوباره کار می‌کند.';

  @override
  String credentialsProviderUnreachable(String provider) {
    return 'اکنون دسترسی به $provider ممکن نیست. در حال تلاش دوباره.';
  }

  @override
  String get credentialsScopeWorkspace => 'فقط این فضای کاری';

  @override
  String get credentialsScopeAllWorkspaces => 'همهٔ فضاهای کاری';

  @override
  String get credentialsRemoveConfirmWorkspace =>
      'اعتبارنامهٔ ذخیره‌شده از این فضای کاری حذف شود؟ فضاهای کاری دیگر اعتبارنامهٔ خود را نگه می‌دارند.';

  @override
  String get credentialsRemoveConfirmAllWorkspaces =>
      'اعتبارنامهٔ ذخیره‌شده از همهٔ فضاهای کاری‌ای که آن را به اشتراک می‌گذارند حذف شود؟';

  @override
  String get credentialsSignInServerRestarted =>
      'سرور دوباره راه‌اندازی شد. ورود را از نو شروع کنید.';

  @override
  String repoAccessInstallApp(String owner, String names) {
    return 'GitHub App را روی $owner نصب کنید تا خودکارسازی به $names برسد. برای باز کردن GitHub ضربه بزنید.';
  }

  @override
  String repoAccessAskAdminInstall(String owner, String names) {
    return 'GitHub App روی $owner نصب نیست، بنابراین خودکارسازی به $names نمی‌رسد. از یک مدیر فضای کاری بخواهید آن را نصب کند.';
  }

  @override
  String repoAccessAddToApp(String names) {
    return '$names را به مخزن‌های GitHub App اضافه کنید. برای باز کردن GitHub ضربه بزنید.';
  }

  @override
  String repoAccessAskAdminAdd(String names) {
    return 'GitHub App هنوز $names را نمی‌بیند. از یک مدیر فضای کاری بخواهید آن‌ها را به مخزن‌هایش اضافه کند.';
  }

  @override
  String repoAccessSuspended(String names) {
    return 'نصب GitHub App معلق شده است. خودکارسازی برای $names متوقف است تا یکی از مالکان حساب نصب را در GitHub از سر بگیرد.';
  }

  @override
  String repoAccessOwnerCannotSee(String names) {
    return 'فرد مسئول خودکارسازی این فضای کاری دیگر $names را نمی‌بیند، بنابراین چیزی آنجا به نام او اجرا نمی‌شود.';
  }

  @override
  String repoAccessOwnerNotSignedIn(String names) {
    return 'فرد مسئول خودکارسازی این فضای کاری وارد سکوی کد نشده است، بنابراین خودکارسازی برای $names منتظر می‌ماند تا وارد شود.';
  }

  @override
  String repoAccessRetrying(String names) {
    return 'بررسی دسترسی به $names ممکن نشد. در حال تلاش دوباره.';
  }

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
  String get credentialsAtlassianEmail => 'ایمیل حساب Atlassian';

  @override
  String get credentialsAtlassianEmailInvalid =>
      'نشانی ایمیل حساب Atlassian خود را وارد کنید.';

  @override
  String get credentialsBitbucketApiToken => 'توکن API';

  @override
  String repoAccessAutomationTokenMissing(String names) {
    return 'هیچ توکن خودکارسازی نمی‌تواند $names را بخواند، بنابراین کارهای پس‌زمینه آنجا متوقف شده‌اند. یک مدیر می‌تواند از تنظیمات ← مخزن‌ها یکی اضافه کند.';
  }

  @override
  String get credentialsSignInConfirmInBrowser =>
      'در مرورگر خود تأیید کنید، سپس کدی را که نشان می‌دهد وارد کنید.';

  @override
  String get credentialsSignInAccountAlreadyBound =>
      'این حساب از قبل به شخص دیگری روی این سرور وصل است. با حساب دیگری وارد شوید.';

  @override
  String credentialsTokenUnreachable(String provider) {
    return 'برای بررسی این توکن، $provider در دسترس نبود. لحظه‌ای دیگر دوباره امتحان کنید.';
  }

  @override
  String credentialsTokenRejected(String provider) {
    return '$provider این توکن را نمی‌پذیرد. بررسی کنید که همه‌اش را کپی کرده باشید و لغو نشده باشد.';
  }

  @override
  String credentialsTokenWrongKind(String provider) {
    return 'این توکن شخصی نیست. یک توکن دسترسی شخصی از حساب خودتان در $provider بچسبانید، نه توکن پروژه، گروه، فضای کاری یا ربات.';
  }

  @override
  String credentialsTokenNarrowScope(String scope) {
    return 'این توکن دسترسی «$scope» را ندارد. توکنی بسازید که آن را داشته باشد.';
  }

  @override
  String get credentialsTokenExpired =>
      'این توکن منقضی شده است. یک توکن جدید بسازید و اینجا بچسبانید.';

  @override
  String get credentialsSignInRateLimited =>
      'درخواست‌ها در حال حاضر زیادند. کمی صبر کنید و دوباره امتحان کنید.';

  @override
  String get credentialsSignInCancelled =>
      'ورود لغو یا رد شد. وقتی آماده بودید دوباره شروعش کنید.';

  @override
  String get credentialsSignInNoLongerOpen =>
      'این ورود دیگر باز نیست: لغو، استفاده یا جایگزین شده است. دوباره شروعش کنید.';

  @override
  String get noWorkspacesYetHint =>
      'یک مدیر فضای کاری باید شما را دعوت کند، یا مالک سرور می‌تواند برای شما فضای کاری بسازد.';

  @override
  String repoAccessReplaced(String repos, String forge) {
    return '$repos اکنون به مخزن دیگری در $forge اشاره می‌کند. برای ادامهٔ استفاده، از برنامهٔ دسکتاپ یا وب دوباره پیوندش دهید.';
  }

  @override
  String repoAccessAskAdminRelink(String repos, String forge) {
    return '$repos اکنون به مخزن دیگری در $forge اشاره می‌کند. یک مدیر فضای کاری باید دوباره پیوندش دهد تا دوباره قابل استفاده شود.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'عامل‌ها روی این سرور به سندباکس نیاز دارند';

  @override
  String get runSandboxUnavailable =>
      'این سرور سندباکس ندارد، پس فقط مالکش می‌تواند اینجا عامل اجرا کند. مالک می‌تواند سندباکس را نصب کند یا ایزوله‌سازی را برای همه خاموش کند.';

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
  String get scriptOriginLine => 'از اسکریپتی که عامل در حال اجرای آن است';

  @override
  String get codeModeTitle => 'حالت کد';

  @override
  String get codeModeAvailable => 'در دسترس';

  @override
  String get codeModeUnavailable => 'در دسترس نیست';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'این سرور نمی‌تواند اسکریپت اجرا کند، بنابراین عامل‌ها اینجا ابزارهایشان را یکی‌یکی فراخوانی می‌کنند. پیام سرور: $reason';
  }

  @override
  String get codeModeNoReason => 'دلیلی ارائه نشده است.';

  @override
  String get workKindUnknown => 'به دلیلی که این نسخه نام نمی‌برد:';

  @override
  String get workRefusalUnknown => 'سرور این را رد کرد:';

  @override
  String workActionFailed(String error) {
    return 'کار انجام نشد: $error';
  }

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
      'از زمان درخواست این بازبینی، هدف تغییر کرده است.';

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
  String get wakeRefusalNotYours =>
      'این بیدارباش از طرف شخص دیگری عمل می‌کند. فقط او می‌تواند آن را ارسال، ازسرگیری یا لغو کند.';

  @override
  String get wakeRefusalSettled => 'این بیدارباش قبلاً تکلیفش روشن شده است.';

  @override
  String get goalRefusalAlreadyActive => 'این گفتگو هم‌اکنون یک هدف فعال دارد.';

  @override
  String get goalRefusalNotInReview => 'این هدف منتظر بازبینی نیست.';

  @override
  String get goalRefusalEvidenceIncomplete => 'شواهد هدف ناقص است.';

  @override
  String get goalRefusalClaimPending =>
      'ادعای انجام‌شدنش هنوز در حال بررسی است.';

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
  String get goalRefusalCommandInvalid => 'این هدف خوانده نمی‌شود:';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'فاصله زمانی خیلی کوتاه است. حداقل یک دقیقه انتخاب کنید.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'آن زمان خیلی نزدیک است. زمان دیرتری انتخاب کنید.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'این زنجیره بیدارباش‌ها اجراها یا زمانش را مصرف کرده است.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'شما نمی‌توانید آنچه را این پایش می‌کند بخوانید.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'یک تاریخ پایان یا تعداد اجرا تعیین کنید.';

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
  String get wakeRuleEndFired => 'یک‌بار اجرا شد.';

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
  String goalHoldWorking(int segment) {
    final intl.NumberFormat segmentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String segmentString = segmentNumberFormat.format(segment);

    return 'روی بخش $segmentString کار می‌کند. نیازی به اقدام کسی نیست.';
  }

  @override
  String get goalHoldWaiting =>
      'در انتظار کاری که قرار است برسد. خودبه‌خود ادامه می‌دهد.';

  @override
  String goalHoldWaitingUntil(String time) {
    return 'در انتظار کاری که قرار است برسد. حداکثر تا $time خودبه‌خود ادامه می‌دهد.';
  }

  @override
  String get goalHoldVerifying =>
      'می‌گوید تمام شده است. سرور بررسی‌هایش را اجرا می‌کند، سپس یک بازبین تصمیم می‌گیرد.';

  @override
  String get goalHoldLimit =>
      'در محدودیت مصرف ارائه‌دهنده مکث شده است. بعد از بازنشانی خودبه‌خود ازسر گرفته می‌شود.';

  @override
  String goalHoldLimitUntil(String time) {
    return 'در محدودیت مصرف ارائه‌دهنده مکث شده است. خودبه‌خود در $time ازسر گرفته می‌شود.';
  }

  @override
  String get goalHoldPerson =>
      'در انتظار پاسخ یک شخص در گفتگو. وقتی کسی پاسخ دهد ادامه می‌دهد.';

  @override
  String get goalHoldByPerson =>
      'توسط یک شخص مکث شده است. تا وقتی کسی آن را ازسر نگیرد، مکث‌شده می‌ماند.';

  @override
  String get goalHoldNeedsReview =>
      'در انتظار بازبینی: نمی‌تواند خودبه‌خود ادامه دهد. آن را به‌عنوان انجام‌شده تأیید کنید، ازسرش بگیرید یا لغوش کنید.';

  @override
  String get goalHoldBudget =>
      'بودجه‌اش را مصرف کرده است. برای ادامه، بودجه را افزایش دهید.';

  @override
  String goalHoldLimitParks(int count, int max) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'مکث‌های محدودیت مصرف: $countString از $maxString';
  }

  @override
  String get goalHoldDetailStalled => 'در بخش‌های آخرش پیشرفتی نبوده است.';

  @override
  String get goalHoldDetailStalledWaiting =>
      '24 ساعت روی همان کار بدون پیشرفت منتظر مانده است.';

  @override
  String get goalHoldDetailVerificationFailed => 'آخرین بررسی ناموفق بود.';

  @override
  String get goalHoldDetailCannotVerify =>
      'بررسی‌کننده نتوانست تشخیص دهد که آیا انجام شده است.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'برای اجرای بررسی‌هایش سندباکسی در دسترس نیست.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'عامل بررسی‌کننده‌اش در دسترس نیست. بررسی‌کننده دیگری انتخاب کنید، سپس ازسرگیری کنید.';

  @override
  String get goalHoldDetailCheckBroken => 'این بررسی اجرا نمی‌شود:';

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
  String goalSegments(int run, int max) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'بخش $runString از $maxString';
  }

  @override
  String goalSegmentsNoCap(int run) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);

    return 'بخش $runString، بدون سقف';
  }

  @override
  String goalMoney(String spent, String cap) {
    return '$spent از $cap خرج شده';
  }

  @override
  String goalDeadline(String time) {
    return 'مهلت $time';
  }

  @override
  String get goalPipelineStep => 'یک مرحله پایپ‌لاین این هدف را پیگیری می‌کند.';

  @override
  String get goalSummaryHeading => 'آخرین خلاصه';

  @override
  String get goalDoneMeans => 'معنای انجام‌شدن';

  @override
  String get goalChecks => 'بررسی‌ها';

  @override
  String get goalBoundaries => 'مرزها';

  @override
  String get goalStopWhen => 'توقف و پرسیدن وقتی';

  @override
  String get goalNoMachineCheck =>
      'بررسی خودکار نیست. بازبین بر اساس آنچه می‌تواند بخواند داوری می‌کند.';

  @override
  String get goalCheckEnvironment => 'وظیفه محیط';

  @override
  String goalLastCheck(int round, String time) {
    final intl.NumberFormat roundNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String roundString = roundNumberFormat.format(round);

    return 'آخرین بررسی، دور $roundString، $time';
  }

  @override
  String get goalClaim => 'آنچه ادعا کرد';

  @override
  String get goalCheckPassed => 'موفق';

  @override
  String goalCheckFailed(int code) {
    return 'ناموفق، کد خروج $code';
  }

  @override
  String get goalCheckTimedOut => 'مهلت تمام شد';

  @override
  String get goalCheckNotRerun =>
      'دوباره اجرا نشد: از آخرین موفقیت چیزی تغییر نکرده بود';

  @override
  String get goalCheckBroken => 'قابل اجرا نیست';

  @override
  String get goalCriterionMet => 'برآورده شد';

  @override
  String get goalCriterionUnmet => 'برآورده نشد';

  @override
  String get goalCriterionCannotTell => 'نمی‌توان تشخیص داد';

  @override
  String get goalVerdictPass => 'حکم: انجام شده';

  @override
  String get goalVerdictFail => 'حکم: انجام نشده';

  @override
  String get goalVerdictCannotVerify => 'حکم: مشخص نشد';

  @override
  String get goalConcerns => 'نگرانی‌ها';

  @override
  String goalVerifiedBy(String agent) {
    return 'تأیید شده توسط $agent';
  }

  @override
  String get goalClosedByPerson => 'یک شخص بدون بررسی موفق آن را تأیید کرد';

  @override
  String get goalApprove => 'تأیید تکمیل';

  @override
  String get goalApproveTitle => 'این هدف به‌عنوان انجام‌شده بسته شود؟';

  @override
  String get goalApproveBody =>
      'هیچ بررسی‌ای آن را تأیید نکرده است. شما بر اساس گفته خودتان آن را می‌بندید و هدف ثبت می‌کند که یک شخص بدون تأیید آن را بسته است.';

  @override
  String get goalApproveConfirm => 'بستن به‌عنوان انجام‌شده';

  @override
  String get goalResumeNotYours =>
      'ازسرگیری آن یا افزایش بودجه‌اش با کسی است که آن را شروع کرده است.';

  @override
  String get goalChooseChecker => 'یک بررسی‌کننده دیگر انتخاب کنید';

  @override
  String goalCheckerSet(String agent) {
    return 'حالا $agent آن را بررسی می‌کند. برای تأیید دوباره، ازسرش بگیرید.';
  }

  @override
  String get goalSchedules => 'زمان‌بندی‌ها';

  @override
  String get goalRepeat => 'تکرار';

  @override
  String get goalCreateChecks => 'بررسی‌ها (اختیاری)';

  @override
  String get goalCreateCheckHint => 'فرمانی که وقتی کار تمام شد موفق می‌شود';

  @override
  String get goalCreateAddCheck => 'افزودن بررسی';

  @override
  String get goalCreateRemoveCheck => 'حذف بررسی';

  @override
  String get goalCreateSegmentCap => 'سقف بخش‌ها (اختیاری)';

  @override
  String get goalCreateSegmentInvalid =>
      'سقف بخش‌ها باید یک عدد صحیح و حداقل 1 باشد.';

  @override
  String get scheduleCreateTitle => 'تکرار یک درخواست';

  @override
  String get scheduleCadence => 'هر چند وقت';

  @override
  String get scheduleEveryMinutes => 'هر N دقیقه';

  @override
  String get scheduleEveryHours => 'هر N ساعت';

  @override
  String get scheduleSelfPaced => 'خودتنظیم';

  @override
  String get scheduleSelfPacedHint =>
      'عامل بعد از هر اجرا فاصله تا اجرای بعدی را انتخاب می‌کند، بین 1 دقیقه و 1 ساعت.';

  @override
  String get scheduleInterval => 'فاصله';

  @override
  String get scheduleNote => 'هر اجرا چه کاری باید انجام دهد؟';

  @override
  String get scheduleCostCap => 'سقف هزینه به دلار آمریکا (اختیاری)';

  @override
  String get scheduleExpiryDays => 'پایان بعد از N روز (اختیاری)';

  @override
  String get scheduleCreateInvalid =>
      'یک فضا و یک عامل انتخاب کنید، بنویسید هر اجرا باید چه کار کند، و عددهای صحیح حداقل 1 وارد کنید.';

  @override
  String get scheduleCreateButton => 'شروع زمان‌بندی';

  @override
  String get scheduleCreateConfirmTitle => 'این زمان‌بندی شروع شود؟';

  @override
  String scheduleCreateConfirmEveryMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هر $countString دقیقه اجرا می‌شود، از همین حالا.',
      one: 'هر دقیقه اجرا می‌شود، از همین حالا.',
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
      other: 'هر $countString ساعت اجرا می‌شود، از همین حالا.',
      one: 'هر ساعت اجرا می‌شود، از همین حالا.',
    );
    return '$_temp0';
  }

  @override
  String get scheduleCreateConfirmSelfPaced =>
      'از همین حالا اجرا می‌شود، سپس عامل انتخاب می‌کند کی دوباره اجرا شود.';

  @override
  String get scheduleCreated =>
      'زمان‌بندی شروع شد. زیر زمان‌بندی‌ها فهرست شده است.';

  @override
  String get schedulesTitle => 'زمان‌بندی‌ها';

  @override
  String get schedulesLoadFailed => 'بارگذاری زمان‌بندی‌ها ممکن نشد';

  @override
  String get schedulesEmpty => 'زمان‌بندی یا پایشی نیست';

  @override
  String get schedulesEmptyDescription =>
      'یک درخواست را از صفحه اهداف تکرار کنید، یا /loop یا /schedule را در یک گفتگو بفرستید.';

  @override
  String get scheduleMissing =>
      'این زمان‌بندی دیگر در این فضای کاری در دسترس نیست.';

  @override
  String scheduleEvery(String interval) {
    return 'هر $interval';
  }

  @override
  String get scheduleSelfPacedLoop => 'حلقه خودتنظیم';

  @override
  String get scheduleCron => 'زمان‌بندی cron';

  @override
  String scheduleOnce(String time) {
    return 'یک‌بار در $time';
  }

  @override
  String scheduleWatch(String event) {
    return 'پایش: $event';
  }

  @override
  String get scheduleWatchPrChecks => 'بررسی‌های درخواست ادغام';

  @override
  String get scheduleWatchPrReview => 'بازبینی‌های درخواست ادغام';

  @override
  String get scheduleWatchPrMerged => 'ادغام درخواست ادغام';

  @override
  String get scheduleWatchEnvironment => 'محیط';

  @override
  String get scheduleWatchTicket => 'تیکت';

  @override
  String get scheduleWatchPipelineRun => 'اجرای پایپ‌لاین';

  @override
  String get scheduleStatusActive => 'فعال';

  @override
  String get scheduleStatusPaused => 'مکث‌شده';

  @override
  String get scheduleStatusEnded => 'پایان‌یافته';

  @override
  String scheduleNext(String time) {
    return 'اجرای بعدی $time';
  }

  @override
  String scheduleLast(String time) {
    return 'آخرین اجرا $time';
  }

  @override
  String scheduleRuns(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString اجرا',
      one: '1 اجرا',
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

    return '$countString از $maxString اجرا';
  }

  @override
  String scheduleSkipped(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString رد شده',
      one: '1 رد شده',
    );
    return '$_temp0';
  }

  @override
  String scheduleEnds(String time) {
    return 'پایان $time';
  }

  @override
  String scheduleChain(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'بخشی از یک زنجیره: $countString اجرای باقی‌مانده، پایان $time';
  }

  @override
  String get scheduleNoteAgent => 'یادداشت خود عامل، با کلمات خودش:';

  @override
  String get scheduleNotePerson => 'یادداشت یک شخص:';

  @override
  String scheduleActsFor(String name) {
    return 'به‌نمایندگی از $name';
  }

  @override
  String get scheduleActsForBot => 'به‌نمایندگی از هیچ شخصی نیست';

  @override
  String get scheduleGoalBound => 'با هدفش پایان می‌یابد.';

  @override
  String get schedulePause => 'مکث';

  @override
  String get scheduleResume => 'ازسرگیری';

  @override
  String get scheduleDelete => 'پایان دادن';

  @override
  String get scheduleRemove => 'حذف از فهرست';

  @override
  String get scheduleDeleteTitle => 'این زمان‌بندی پایان یابد؟';

  @override
  String get scheduleDeleteBody =>
      'برای همیشه متوقف می‌شود. کارهایی که تا حالا انجام داده لغو نمی‌شود.';

  @override
  String get scheduleRemoveTitle =>
      'این زمان‌بندی پایان‌یافته از فهرست حذف شود؟';

  @override
  String get scheduleRemoveBody => 'از فهرست ناپدید می‌شود.';

  @override
  String get scheduleResumeNotYours =>
      'فقط شخصی که این زمان‌بندی به‌نمایندگی از اوست می‌تواند آن را ازسر بگیرد.';

  @override
  String get scheduleResumeAdminOnly =>
      'فقط مدیر فضای کاری می‌تواند زمان‌بندی‌ای را ازسر بگیرد که متعلق به هیچ شخصی نیست.';

  @override
  String get scheduleOpenConversation => 'باز کردن گفتگو';

  @override
  String get progressWaiting => 'در انتظار';

  @override
  String get progressNothingWaiting => 'چیزی در انتظار نیست.';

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
  String get wakeOriginReply => 'پاسخ';

  @override
  String get wakeOriginMessage => 'پیام';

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
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'پاسخ از گفتگوی والد',
      'other': 'پاسخ از $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'پیام از گفتگوی والد',
      'other': 'پیام از $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'کار تمام‌شده از گفتگوی والد',
      'other': 'کار تمام‌شده از $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeDue(String time) {
    return 'موعد $time';
  }

  @override
  String get wakeDueNow => 'هم‌اکنون موعد است';

  @override
  String get wakeHeld => 'نگه‌داشته‌شده';

  @override
  String wakeExpires(String time) {
    return 'انقضا $time';
  }

  @override
  String wakeAttempt(int attempt) {
    final intl.NumberFormat attemptNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);

    return 'تلاش $attemptString';
  }

  @override
  String get wakeCancel => 'لغو';

  @override
  String get wakeDeliverNow => 'ارسال همین حالا';

  @override
  String get wakeResume => 'ازسرگیری';

  @override
  String get wakeDismiss => 'نادیده گرفتن';

  @override
  String get wakeResumeOnlyTheirs =>
      'فقط شخصی که این اجرا مال اوست می‌تواند آن را ازسرگیری کند.';

  @override
  String get wakeRecovery =>
      'سرور در حین این اجرا راه‌اندازی مجدد شد. برای ادامه ازسرش بگیرید، یا نادیده بگیرید.';

  @override
  String limitParkTitle(String provider, String time) {
    return 'در محدودیت مصرف $provider متوقف شد که در $time بازنشانی می‌شود. اجرا تا 7 روز پس از بازنشانی منتظر ازسرگیری می‌ماند.';
  }

  @override
  String limitParkTitleUnnamed(String time) {
    return 'در محدودیت مصرف ارائه‌دهنده متوقف شد که در $time بازنشانی می‌شود. اجرا تا 7 روز پس از بازنشانی منتظر ازسرگیری می‌ماند.';
  }

  @override
  String get limitParkResumeNow => 'ازسرگیری فوری';

  @override
  String get limitParkCancel => 'لغو';

  @override
  String limitParkResumed(String provider) {
    return 'بعد از محدودیت مصرف $provider ازسر گرفته شد.';
  }

  @override
  String limitParkGone(String provider) {
    return 'دیگر در محدودیت مصرف $provider در انتظار نیست.';
  }

  @override
  String get limitParkProviderUnknown => 'ارائه‌دهنده';

  @override
  String get mobileHeldMessages => 'پیام‌های نگه‌داشته‌شده';

  @override
  String get heldSteeringTitle =>
      'نگه داشته شد چون اجرا پیش از گرفتنشان پایان یافت. پیام خودتان را هم‌اکنون بفرستید یا حذفشان کنید.';

  @override
  String get heldSteeringRelease => 'ارسال پیام‌های نگه‌داشته‌شده';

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
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مورد منتظر شماست',
      one: '1 مورد منتظر شماست',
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
      other: '$countString بهبود پیشنهاد شد',
      one: 'یک بهبود پیشنهاد شد',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'یک اجرای پایپ‌لاین در بودجه‌اش نگه داشته شد';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return '$spent از $cap خرج شده';
  }

  @override
  String get notifNeedsYou => 'منتظر شما';

  @override
  String get notifDigestGoalReview => 'هدف منتظر بازبینی است';

  @override
  String get notifDigestGoalPerson => 'هدف به یک شخص نیاز دارد';

  @override
  String get notifDigestHeldWake => 'بیدارباش نگه‌داشته‌شده';

  @override
  String get notifDigestImprovement => 'بهبود پیشنهادی';

  @override
  String get wakeKindRulePaused => 'زمان‌بندی‌اش مکث شده بود.';

  @override
  String get wakeKindRuleBusy =>
      'عامل مشغول بود و این زمان‌بندی در زمان مشغول بودن رد می‌کند.';

  @override
  String get wakeKindRuleFolded => 'یک رویداد بعدی همان پایش جایش را گرفت.';

  @override
  String get wakeKindRuleSuperseded =>
      'یک زمان بعدیِ زمان‌بندی‌اش جایش را گرفت.';

  @override
  String get wakeKindRuleNotified =>
      'زمان‌بندی‌اش فقط اعلان می‌فرستد، پس اجرایی شروع نشد.';

  @override
  String get wakeKindRuleLimitParked =>
      'زمان‌بندی‌اش در انتظار بازنشانی محدودیت مصرف ارائه‌دهنده است.';

  @override
  String get improvementRefusalCooldown =>
      'بازبینی بهبود در این گفتگو کمی پیش اجرا شد. بعداً دوباره امتحان کنید.';

  @override
  String get improvementRefusalQueued =>
      'یک بازبینی بهبود از این گفتگو هم‌اکنون در انتظار اجرا است.';

  @override
  String get steeringRefusalHeldByLimit =>
      'پیام‌های نگه‌داشته‌شده در محدودیت مصرف دستی ارسال نمی‌شوند. منتظر ازسرگیری اجرای مکث‌شده می‌مانند.';

  @override
  String limitParkCancelled(String provider) {
    return 'انتظار برای محدودیت مصرف $provider لغو شد.';
  }

  @override
  String limitParkExpired(String provider) {
    return 'انتظار برای محدودیت مصرف $provider پیش از ازسرگیری اجرا منقضی شد.';
  }

  @override
  String limitParkSkipped(String provider) {
    return 'اجرا بعد از محدودیت مصرف $provider ازسر گرفته نشد.';
  }

  @override
  String get heldSteeringLimitTitle =>
      'تا زمانی که اجرا منتظر بازنشانی محدودیت مصرف است نگه‌داشته شده. وقتی شخصی که اجرا برایش است آن را ازسرگیری کند ارسال می‌شوند.';

  @override
  String heldSteeringLimitAt(String time) {
    return 'تا بازنشانی محدودیت مصرف در $time نگه‌داشته شده. وقتی شخصی که اجرا برایش است آن را ازسرگیری کند ارسال می‌شوند.';
  }

  @override
  String get heldSteeringOtherTitle =>
      'توسط سرور نگه داشته شد. می‌توانید حذفشان کنید.';

  @override
  String workRowWoke(int count, String who, String agent) {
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
  String workRowWakeMissed(String who, String agent) {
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
  String workRowWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'بیدارباشی برای بررسی‌کننده ارسال نشد.',
      'unnamed': 'بیدارباشی برای عامل این گفتگو ارسال نشد.',
      'other': 'بیدارباشی برای $agent ارسال نشد.',
    });
    return '$_temp0';
  }

  @override
  String get wakeForChecker => 'برای بررسی‌کننده';

  @override
  String workRowScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'زمان‌بندی برای عامل این گفتگو تنظیم شد.',
      'other': 'زمان‌بندی برای $agent تنظیم شد.',
    });
    return '$_temp0';
  }

  @override
  String workRowScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'زمان‌بندی عامل این گفتگو پایان یافت.',
      'other': 'زمان‌بندی $agent پایان یافت.',
    });
    return '$_temp0';
  }

  @override
  String workRowNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'عامل این گفتگو این یادداشت را با کلمات خودش برای خودش گذاشت:',
      'other': '$agent این یادداشت را با کلمات خودش برای خودش گذاشت:',
    });
    return '$_temp0';
  }

  @override
  String get workRowNoteFromPerson => 'یادداشت زمان‌بندی از یک شخص:';

  @override
  String workRowCommandRefusedNamed(String command) {
    return 'فرمان $command رد شد.';
  }

  @override
  String get workRowCommandRefused => 'یک فرمان رد شد.';

  @override
  String workRowCapRaised(String person, String from, String to) {
    return '$person سقف هزینه پایپ‌لاین را از $from به $to افزایش داد.';
  }

  @override
  String workRowCapRaisedNoAmounts(String person) {
    return '$person سقف هزینه پایپ‌لاین را افزایش داد.';
  }

  @override
  String get workRowApplyIncomplete =>
      'تغییر پذیرفته‌شده این مهارت تمام نشد، چون مهارت در این میان تغییر کرد. پیشنهاد برگشت داده شد.';

  @override
  String get workRowOpenSchedule => 'باز کردن زمان‌بندی';

  @override
  String get heldSteeringOthersTitle =>
      'نگه داشته شد چون اجرا پیش از گرفتنشان پایان یافت. فقط شخصی که یک پیام را نوشته می‌تواند آن را ارسال کند.';

  @override
  String get heldSteeringOnlyYours =>
      'فقط پیام‌های خودتان را ارسال می‌کند. بقیه منتظر نویسندگانشان می‌مانند.';

  @override
  String heldSteeringWrittenBy(String name) {
    return 'نوشته‌شده توسط $name';
  }

  @override
  String get steeringRefusalNotYours =>
      'فقط شخصی که یک پیام نگه‌داشته‌شده را نوشته می‌تواند آن را ارسال کند، و هیچ‌کدام از این‌ها مال شما نیست.';

  @override
  String get steeringRefusalNeedsWrite =>
      'برای هدایت اجرایی که از طرف شخص دیگری کار می‌کند، به دسترسی نوشتن در مخزن‌های این فضا نیاز دارید.';

  @override
  String get refusalPlanAlreadyDecided =>
      'این برنامه از قبل تأیید، رد یا جایگزین شده است.';

  @override
  String get refusalConversationNotChild =>
      'فقط یک گفتگوی فرعی را می‌توان به این روش متوقف یا بسته کرد.';

  @override
  String get refusalAgentChildClosed =>
      'آن گفتگوی فرعی بسته شده و دیگر پیامی نمی‌پذیرد.';

  @override
  String get refusalConversationChildTarget =>
      'گفتگوی فرعی را اینجا نمی‌توان استفاده کرد. گفتگویی را انتخاب کنید که به آن تعلق دارد.';

  @override
  String get refusalConversationChildMode =>
      'حالت یک گفتگوی فرعی را نمی‌توان تغییر داد.';

  @override
  String get refusalConversationChildArchive =>
      'گفتگوی فرعی همراه با گفتگوی والدش بایگانی می‌شود. به جای آن بستنش را انتخاب کنید.';

  @override
  String get refusalConversationChildFork =>
      'یک گفتگوی فرعی را نمی‌توان شاخه‌بندی کرد. به جای آن گفتگوی اصلی‌اش را شاخه‌بندی کنید.';

  @override
  String get refusalAgentTurnCeiling =>
      'این گفتگو و گفتگوهای فرعی‌اش به حد پیام‌های مجاز برای یک نوبت رسیده‌اند. پس از شروع نوبت بعدی گفتگوی اصلی دوباره تلاش کنید.';

  @override
  String get refusalAgentBusBusy =>
      'این گفتگو و گفتگوهای فرعی‌اش مشغول‌اند. لحظه‌ای دیگر دوباره تلاش کنید.';

  @override
  String get refusalAgentRosterFull =>
      'این گفتگو به حداکثر تعداد گفتگوهای فرعی باز که می‌تواند داشته باشد رسیده است. ابتدا یکی از آن‌ها را ببندید.';

  @override
  String get refusalAgentTitleTaken =>
      'گفتگوی فرعی دیگری اینجا از قبل این عنوان را دارد.';

  @override
  String get refusalAgentTitleInvalid =>
      'عنوان گفتگوی فرعی باید بین ۱ تا ۸۰ نویسه باشد و نمی‌تواند parent، all یا you باشد.';

  @override
  String get refusalRunSettingsUnavailable =>
      'این فضای کاری دیگر نمی‌تواند آن مدل را اجرا کند. مدل دیگری انتخاب کنید و دوباره تلاش کنید.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'مدل پیش‌فرض فضای کاری روی این سرور قابل اجرا نیست. برای این گفتگو یک مدل انتخاب کنید، یا پیش‌فرض را در تنظیمات → فضای کاری → مدل‌ها در برنامهٔ دسکتاپ یا وب تغییر دهید.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'این فضای کاری نمی‌تواند آن مدل بررسی‌کننده را اجرا کند. بررسی‌کننده‌ای دیگر انتخاب کنید.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'فقط شخصی که این عامل برای او کار می‌کند یا مدیر فضای کاری می‌تواند به این درخواست پاسخ دهد.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'این نوع اقدام همیشه می‌پرسد. یک قاعده نمی‌تواند آن را مجاز کند.';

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
  String workRowSchedulePaused(String name, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$name زمان‌بندی عامل این گفتگو را متوقف کرد.',
      'other': '$name زمان‌بندی $agent را متوقف کرد.',
    });
    return '$_temp0';
  }

  @override
  String get goalVerdictObjective => 'کل هدف';

  @override
  String get notifDigestRequest => 'منتظر پاسخ شماست';

  @override
  String get mobileTicketAssigneesLoadFailed =>
      'فهرست افراد فضای کاری بارگذاری نشد';

  @override
  String get mobileTicketNoAssignees =>
      'کسی در این فضای کاری برای واگذاری نیست';

  @override
  String get mobileTicketUnassign => 'لغو واگذاری';

  @override
  String get ticketStartWithAi => 'شروع با هوش مصنوعی';

  @override
  String get ticketOpenAiConversation => 'باز کردن گفتگوی هوش مصنوعی';

  @override
  String get ticketStartNoModel =>
      'مدلی برای شروع نیست. ابتدا در برنامهٔ دسکتاپ یک مدل پیش‌فرض برای فضای کاری تنظیم کنید.';

  @override
  String get ticketStartClosed => 'این تیکت بسته است.';

  @override
  String get ticketStartNoSpace => 'این تیکت فضایی ندارد که در آن کار کند.';

  @override
  String get ticketStartAlreadyStarted =>
      'یک گفتگو از قبل روی این تیکت کار می‌کند.';

  @override
  String get runSettingsTitle => 'مدل';

  @override
  String get runSettingsModelsFailed => 'مدل‌ها بارگذاری نشدند';

  @override
  String get runSettingsNoModels =>
      'هیچ مدلی در دسترس نیست. یک ارائه‌دهنده را در برنامهٔ دسکتاپ متصل کنید.';

  @override
  String get runSettingsEffort => 'تلاش';

  @override
  String get runSettingsEffortDefault => 'پیش‌فرض';

  @override
  String get runSettingsWorkspaceDefault => 'استفاده از پیش‌فرض فضای کاری';

  @override
  String get runSettingsNoWorkspaceDefault =>
      'هیچ پیش‌فرض فضای کاری تنظیم نشده است';

  @override
  String get runSettingsPickModel => 'انتخاب مدل';

  @override
  String get runSettingsProviderSignIn => 'ورود به یک ارائه‌دهنده';

  @override
  String get runSettingsProviderMissing => 'هیچ مدلی در دسترس نیست';

  @override
  String get composerProviderNoticeOwner =>
      'هنوز هیچ مدلی در این فضای کاری اجرا نمی‌شود. برای گفتگو با یک عامل، در برنامهٔ دسکتاپ یا وب در تنظیمات → سرور → ارائه‌دهندگان مدل وارد شوید.';

  @override
  String get composerProviderNoticeMember =>
      'هنوز هیچ مدلی در این فضای کاری اجرا نمی‌شود. از مالک سرور بخواهید به یک ارائه‌دهندهٔ مدل وارد شود تا بتوانید با یک عامل گفتگو کنید.';

  @override
  String get composerModelsUnknownNotice =>
      'فهرست مدل‌هایی که این فضای کاری می‌تواند اجرا کند خوانده نشد. همچنان می‌توانید پیام بفرستید.';

  @override
  String get runSettingsModelsUnreadable =>
      'ارائه‌دهندگان مدل هم‌اکنون خوانده نشدند، پس هیچ مدلی نمی‌تواند فهرست شود. دوباره امتحان کنید.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'مدل‌های $lanes خوانده نشدند.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'مدل: $model. تغییر مدل';
  }

  @override
  String get runSettingsDefaultMarker => 'پیش‌فرض';

  @override
  String get agentAssistant => 'دستیار';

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
  String get agentMessageShowMore => 'نمایش بیشتر';

  @override
  String get agentMessageShowLess => 'نمایش کمتر';

  @override
  String get progressSubAgentIdle => 'بیکار';

  @override
  String get progressSubAgentStopped => 'متوقف';

  @override
  String get progressSubAgentReadOnly => 'فقط خواندنی';

  @override
  String get progressStopSubAgent => 'توقف';

  @override
  String get progressChildConversations => 'گفتگوهای فرعی';

  @override
  String get progressNoChildConversations =>
      'عامل این گفتگو هیچ گفتگوی فرعی‌ای شروع نکرده است.';

  @override
  String get progressChildQueued => 'در صف';

  @override
  String progressOpenChild(String title) {
    return 'باز کردن $title';
  }

  @override
  String progressStopChildTitle(String title) {
    return '$title متوقف شود؟';
  }

  @override
  String get progressStopChildBody =>
      'اجرای زنده‌اش متوقف می‌شود. گفتگوی فرعی باز می‌ماند و وقتی در آن بنویسید دوباره اجرا می‌شود.';

  @override
  String get progressCloseChild => 'بستن';

  @override
  String progressCloseChildTitle(String title) {
    return '$title بسته شود؟';
  }

  @override
  String get progressCloseChildBody =>
      'اجرای آن متوقف می‌شود و بیدارباش‌های در انتظارش لغو می‌شوند. گفتگوی والدش دیگر نمی‌تواند در آن بنویسد؛ اگر خودتان در آن بنویسید، دوباره باز می‌شود.';

  @override
  String get progressRunChecker => 'بررسی‌کننده';

  @override
  String get progressRunSubagent => 'زیرعامل';

  @override
  String get goalCheckerDefault => 'بررسی‌کنندهٔ پیش‌فرض';

  @override
  String get goalCheckerDefaultDetail => 'بررسی‌کنندهٔ فضا، یا مدل گفتگو';

  @override
  String goalCheckerModel(String model) {
    return 'بازبینی با $model';
  }

  @override
  String get workModel => 'مدل';

  @override
  String get workModelConversation => 'مدل گفتگو';

  @override
  String get workModelConversationDetail =>
      'آنچه گفتگو روی آن اجرا می‌شود، یا پیش‌فرض فضای کاری';

  @override
  String get refusalConversationArchived =>
      'این گفتگو بایگانی شده است. برای شروع دوبارهٔ عامل آن، از بایگانی خارجش کنید.';

  @override
  String get refusalSpaceArchived =>
      'این فضا بایگانی شده است. برای شروع دوبارهٔ عامل‌هایش، آن را بازیابی کنید.';

  @override
  String get childStateHeld => 'نگه‌داشته‌شده';

  @override
  String get childStateWaiting => 'در انتظار';

  @override
  String get workRunSettingsMissing =>
      'ابتدا یک مدل انتخاب کنید: این گفتگو مدلی ندارد و فضای کاری پیش‌فرضی ندارد.';
}
