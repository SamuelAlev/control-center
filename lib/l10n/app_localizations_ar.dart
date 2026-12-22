// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'تعذّر الإرسال الآن: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'لم يتم تسليم إجابتك. ربما تمت الإجابة على السؤال بالفعل، أو توقف الوكيل عن الانتظار.';

  @override
  String get succeeded => 'نجح';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'إعادة المحاولة #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'جارٍ البدء · $time';
  }

  @override
  String get agentActivityFollowingLive => 'متابعة النشاط المباشر';

  @override
  String get agentActivityJumpToLatest => 'الانتقال إلى الأحدث';

  @override
  String get agentActivityLoadFailed => 'تعذّر تحميل نشاط هذا التشغيل';

  @override
  String get agentActivityNotRecorded => 'لم يُسجَّل أي نشاط لهذا التشغيل';

  @override
  String get agentActivityNotRecordedHint =>
      'عمليات التشغيل التي انتهت قبل تفعيل تسجيل النشاط ليس لها مخطط زمني.';

  @override
  String get agentActivityRunUnavailable => 'هذا التشغيل لم يعد متاحًا';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'وكيل فرعي تابع لـ $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'تسجيل النشاط غير متاح على الخادم المتصل';

  @override
  String get agentActivityUnsupportedHint =>
      'أعد تشغيل التطبيق ليلتقط أحدث إصدار من الخادم.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'حدّث الخادم المتصل وأعد تشغيل عملية cc_server الخاصة به.';

  @override
  String get agentActivityWaiting => 'في انتظار النشاط…';

  @override
  String get created => 'أُنشئ';

  @override
  String dictationStart(String shortcut) {
    return 'بدء الإملاء ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'إيقاف الإملاء ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'اضغط مطولًا للتحدث ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'حرّر للإيقاف';

  @override
  String get dictationFinalizing => 'جارٍ الإنهاء…';

  @override
  String get dictationListening => 'جارٍ الاستماع…';

  @override
  String get dictationUnavailable =>
      'يحتاج الإملاء إلى نموذج صوتي على مضيف الخادم. قم بإعداده في إعدادات الصوت.';

  @override
  String get dictationFailedToStart => 'تعذّر بدء الإملاء';

  @override
  String get dictationHoldToTalkTitle => 'اضغط مطولًا للتحدث';

  @override
  String get dictationHoldToTalkDescription =>
      'اضغط مطولًا على زر الميكروفون أو الاختصار للإملاء وحرّره للتوقف. عند إيقاف هذا الخيار، اضغط مرة للبدء ومرة أخرى للتوقف.';

  @override
  String get focusConversation => 'التركيز على المحادثة';

  @override
  String get ideAgentActivity => 'نشاط الوكيل';

  @override
  String get keybindingPushToTalk => 'اضغط للتحدث';

  @override
  String get agentPermissions => 'أذونات الوكلاء';

  @override
  String get agentPermissionsSettingsDescription =>
      'حدد ما يمكن للوكلاء فعله من تلقاء أنفسهم، وما يجب أن يستأذنوا بشأنه أولًا، وما لا يمكنهم فعله أبدًا — لكل مساحة عمل أو مساحة.';

  @override
  String get agentPermissionsMatrixDescription =>
      'عيّن قرارًا لكل نوع من التأثيرات. القواعد متسلسلة: المساحة تتجاوز مساحة العمل، ومساحة العمل تتجاوز الإعداد المسبق للوضع. القاعدة الأكثر تحديدًا هي التي تسري.';

  @override
  String get guardrailLoading => 'جارٍ تحميل القواعد…';

  @override
  String get guardrailRulesLoadFailed => 'تعذّر تحميل قواعد الأذونات.';

  @override
  String get guardrailScopeWorkspace => 'مساحة العمل';

  @override
  String get guardrailScopeSpace => 'المساحة';

  @override
  String get guardrailSelectSpace => 'اختر مساحة';

  @override
  String get guardrailNoSpaces => 'لا توجد مساحات في مساحة العمل هذه بعد.';

  @override
  String get guardrailClassFileDelete => 'حذف ملف';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'الكتابة خارج شجرة العمل';

  @override
  String get guardrailClassGitCommit => 'إنشاء إيداع';

  @override
  String get guardrailClassGitPush => 'الدفع إلى مستودع بعيد';

  @override
  String get guardrailClassPrCreate => 'فتح طلب سحب';

  @override
  String get guardrailClassPrPublish => 'تحديث طلب سحب أو دمجه';

  @override
  String get guardrailClassVendorSyncWrite => 'الكتابة إلى متتبع خارجي';

  @override
  String get guardrailClassNetworkEgress => 'الوصول إلى الشبكة';

  @override
  String get guardrailClassSecretAccess => 'قراءة سر';

  @override
  String get guardrailClassPackageInstall => 'تثبيت حزمة';

  @override
  String get guardrailClassProcessSpawn => 'تشغيل عملية';

  @override
  String get guardrailClassWorkspaceMutation => 'تغيير بنية مساحة العمل';

  @override
  String get guardrailClassEnclosureControl => 'قيادة حاوية معزولة (منصة)';

  @override
  String get navRigs => 'المنصات';

  @override
  String get rigsUnsupportedServer =>
      'لا يمكن لهذا الخادم استضافة أي أسطح rig. تحقّق من متطلبات المضيف للجهاز الذي تريد استخدامه.';

  @override
  String get rigSurfaceComputer => 'الحاسوب';

  @override
  String get rigSurfaceBrowser => 'المتصفح';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'محاكي iOS';

  @override
  String get rigSurfaceAppWindow => 'نافذة التطبيق';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'نسخة ⁨$engine⁩ مؤقتة يمكن التخلص منها، معزولة عن جهازك. افتح محركًا آخر لمقارنة الصفحة نفسها جنبًا إلى جنب.';
  }

  @override
  String get rigPhaseReady => 'جاهز';

  @override
  String get rigPhaseStarting => 'قيد البدء';

  @override
  String get rigPhaseParked => 'موقوف مؤقتًا';

  @override
  String get rigPhaseClosing => 'قيد الإغلاق';

  @override
  String get rigPhaseClosed => 'مغلق';

  @override
  String get rigPhaseFailed => 'فشل';

  @override
  String get rigPhaseUnknown => 'غير معروف';

  @override
  String get rigNotAccelerated => 'محاكى';

  @override
  String get rigAudioListen => 'الاستماع إلى الجهاز';

  @override
  String get rigAudioMute => 'كتم صوت الجهاز';

  @override
  String get rigYouHaveControl => 'التحكم بيدك';

  @override
  String get rigBackendAvailable => 'متاح';

  @override
  String get rigBackendUnavailable => 'غير متاح';

  @override
  String get rigEgressNotEnforced =>
      'الشبكة غير معزولة على هذه الواجهة الخلفية — فهي تدير اتصالها بنفسها.';

  @override
  String get rigStartMachine => 'تشغيل الجهاز';

  @override
  String get rigStartHint =>
      'يشغّل جهاز VM مؤقتًا تتشاركه أنت ووكلاؤك في هذه المحادثة. يُدمَّر عند إغلاقه، ولا شيء بداخله يمس حاسوبك.';

  @override
  String get rigStartAndroidHint =>
      'يتصل بمحاكي Android يعمل بالفعل على الخادم. الوصول إلى الشبكة غير معزول.';

  @override
  String get rigStartIosHint =>
      'ينشئ محاكي iOS مؤقتًا على خادم macOS. يُحذف عند إغلاق بيئة الاختبار؛ الوصول إلى الشبكة غير معزول.';

  @override
  String get rigTechnicalDetails => 'التفاصيل التقنية';

  @override
  String get rigStopMachine => 'إيقاف الجهاز';

  @override
  String get rigHomeButton => 'الرئيسية';

  @override
  String get rigRotateClockwise => 'تدوير باتجاه عقارب الساعة';

  @override
  String get rigRotateCounterclockwise => 'تدوير عكس عقارب الساعة';

  @override
  String get rigTakeScreenshot => 'التقاط لقطة شاشة';

  @override
  String get rigScreenshotSaved => 'تم حفظ لقطة الشاشة';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'تعذر حفظ لقطة الشاشة: ⁨$error⁩';
  }

  @override
  String get rigSurfaceUnavailable =>
      'لا يمكن لهذا الخادم استضافة هذا النوع من الأجهزة.';

  @override
  String get rigTabNeedsConversation =>
      'افتح محادثة أولًا — فالجهاز يتبع محادثة واحدة، لتنظر أنت ووكلاؤك إلى الشاشة نفسها.';

  @override
  String get ideMenuSectionTools => 'الأدوات';

  @override
  String get ideMenuSectionMachines => 'الأجهزة';

  @override
  String get ideMenuSectionReopen => 'إعادة فتح';

  @override
  String get ideMenuSearchHint => 'بحث';

  @override
  String get ideMenuNoMatches => 'لا توجد نتائج مطابقة';

  @override
  String get rigMenuComputer => 'الحاسوب';

  @override
  String get rigMenuBrowser => 'المتصفح';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'محاكي iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'إغلاق $name؟';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'يستمر الجهاز في العمل في الخلفية — أعد فتحه في أي وقت من الشريط الجانبي. أوقف تشغيله بدلًا من ذلك لتحرير ذاكرته الآن.';

  @override
  String get ideCloseKeepBodyShell =>
      'يستمر الأمر في العمل في الخلفية — أعد فتح الصدفة في أي وقت من الشريط الجانبي. أنهِها بدلًا من ذلك لإيقاف ما تفعله الآن.';

  @override
  String get ideCloseKeepBodyAgent =>
      'يستمر الوكيل في العمل في الخلفية — أعد فتح المحادثة في أي وقت من الشريط الجانبي. أوقفه بدلًا من ذلك لإنهاء التشغيل الآن.';

  @override
  String get ideCloseKeepRunning => 'الإبقاء قيد التشغيل';

  @override
  String get ideCloseShutDownMachine => 'إيقاف التشغيل';

  @override
  String get ideCloseEndShell => 'إنهاء الصدفة';

  @override
  String get ideCloseStopAgent => 'إيقاف الوكيل';

  @override
  String get rigsSettingsSubtitle =>
      'ما يمكن لهذا الخادم إقلاعه، والصور الأساسية التي يحتاجها، والأجهزة قيد التشغيل الآن';

  @override
  String get rigsCapabilitiesTitle => 'هذا الخادم';

  @override
  String get rigInstallIosAutomation => 'تثبيت جسر أتمتة iOS';

  @override
  String get rigInstallingIosAutomation => 'جارٍ تثبيت جسر أتمتة iOS…';

  @override
  String get rigIosAutomationInstalled => 'تم تثبيت جسر أتمتة iOS';

  @override
  String get rigsImagesTitle => 'الصور الأساسية';

  @override
  String get rigsImagesHint =>
      'تُقلع كل منصة من إحدى هذه الصور المخصصة للقراءة فقط. تكتب كل جلسة إلى طبقة مؤقتة تُهمل لاحقًا، لذا لا يمكن لأي منصة تغيير ما تبدأ منه المنصة التالية.';

  @override
  String get rigsRunningTitle => 'قيد التشغيل الآن';

  @override
  String get rigsNoneRunning => 'لا توجد أجهزة قيد التشغيل.';

  @override
  String get rigsCustomImagesTitle => 'صور مخصصة (مساحة العمل هذه)';

  @override
  String get rigsCustomImagesHint =>
      'وجّه الطرفية (VM) أو المتصفح (VM) إلى صورتك الخاصة — وسّع الصور الافتراضية بالأدوات التي يحتاجها مشروعك، أو استخدم أي صورة متوافقة من سجلّ. تستخدمها الأجهزة الجديدة؛ وتحتفظ الأجهزة قيد التشغيل بصورها. راجع دليل المنصات لمعرفة ما يجب أن توفره الصورة.';

  @override
  String get rigsCustomTerminalImageLabel => 'صورة الطرفية (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'صورة المتصفح (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'مثال: ⁨ghcr.io/acme/dev-shell:1.2⁩ — اتركه فارغًا لاستخدام الافتراضي';

  @override
  String get rigsCustomImageInvalid =>
      'أدخل مرجع سجلّ مثل ⁨repo/name:tag⁩. المسارات المحلية والأرشيفات غير مسموح بها.';

  @override
  String get rigsCustomImageSaved =>
      'تم الحفظ. تُقلع الأجهزة الجديدة من هذه الصورة؛ وتحتفظ الأجهزة قيد التشغيل بصورها.';

  @override
  String get rigsEgressTitle => 'خروج المتصفح إلى الشبكة (مساحة العمل هذه)';

  @override
  String get rigsEgressHint =>
      'مضيفون إضافيون يمكن للمتصفح المعزول الوصول إليهم — واحد في كل سطر: مضيف محدد (⁨api.example.com⁩) أو حرف بدل لنطاقاته الفرعية (⁨*.example.com⁩). يبقى موقع المنتج مسموحًا في الحالتين. تحصل الأجهزة الجديدة على القائمة؛ وتحتفظ الأجهزة قيد التشغيل بما أقلعت به.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"⁨$host⁩\" ليس إدخال مضيف صالحًا.';
  }

  @override
  String get rigsEgressSaved =>
      'تم الحفظ. تسمح أجهزة المتصفح الجديدة بهؤلاء المضيفين؛ وتحتفظ الأجهزة قيد التشغيل بقائمتها.';

  @override
  String get rigImageInstalled => 'مثبّتة';

  @override
  String get rigImageNotDownloaded => 'لم تُنزَّل';

  @override
  String get rigImageNotPublished => 'غير منشورة';

  @override
  String get rigImageNotPublishedHint =>
      'لم تُنشر صورة لهذا بعد، لذا لا يوجد ما يُنزَّل. استورد صورة قرص متوافقة لتفعيله.';

  @override
  String get rigImageDownload => 'تنزيل';

  @override
  String get rigImageDownloading => 'جارٍ التنزيل…';

  @override
  String get rigImageImport => 'استيراد';

  @override
  String get rigImageImportMessage =>
      'مسار صورة قرص qcow2 على نظام ملفات الخادم. تُنسخ إلى مخزن الصور، لذا يمكن نقل الملف بعد ذلك.';

  @override
  String get rigConnectingStream => 'جارٍ الاتصال بالمنصة';

  @override
  String get rigStreamNotAllowed => 'ليس لديك صلاحية الوصول إلى هذه المنصة.';

  @override
  String get rigStreamNotRunning => 'هذه المنصة لم تعد قيد التشغيل.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'يحتاج العرض المباشر إلى ⁨ffmpeg⁩ على هذا المضيف. ثبّت ⁨ffmpeg⁩ وأعد فتح علامة التبويب.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'يتطلب العرض المباشر إذن تسجيل الشاشة. امنحه لـ Control Center في إعدادات النظام وأعد فتح علامة التبويب.';

  @override
  String get rigStreamEnded => 'انتهى العرض المباشر.';

  @override
  String get rigStreamFailed => 'تعذّر فتح العرض المباشر.';

  @override
  String get rigStreamDisconnected => 'غير متصل بخادم.';

  @override
  String rigDropSendingOne(String name) {
    return 'جارٍ نسخ \"⁨$name⁩\" إلى الجهاز…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'جارٍ نسخ $count من الملفات إلى الجهاز…';
  }

  @override
  String get rigTerminalDropSending => 'جارٍ النسخ إلى الجهاز…';

  @override
  String get rigTerminalPasteImage => 'حُفظت الصورة الملصقة في الجهاز';

  @override
  String get rigPortsTitle => 'المنافذ المعاد توجيهها';

  @override
  String get rigPortsTooltip => 'المنافذ المفتوحة داخل هذا الجهاز';

  @override
  String get rigPortsEmpty =>
      'لا شيء يستمع بعد. شغّل خادمًا في الطرفية — سيظهر هنا خادم تطوير على المنفذ 3000.';

  @override
  String get rigPortsAdd => 'إضافة منفذ';

  @override
  String get rigPortsAddHint =>
      'منفذ النظام الضيف المراد إعادة توجيهه (مثال: 3000)';

  @override
  String get rigPortsAutoForward => 'إعادة توجيه المنافذ تلقائيًا';

  @override
  String get rigPortsCopyUrl => 'نسخ عنوان URL المحلي';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'تم نسخ ⁨$url⁩';
  }

  @override
  String get rigPortsStopForward => 'إيقاف إعادة التوجيه';

  @override
  String get rigPortsExposeLan => 'المشاركة على الشبكة المحلية';

  @override
  String get rigPortsLanPrivate => 'محلي فقط';

  @override
  String get rigPortsLanShared => 'على الشبكة';

  @override
  String get rigPortsSetDomain => 'تعيين نطاق للمتصفح (.test)';

  @override
  String get rigPortsDomainHint =>
      'نطاق للمتصفح (VM)، مثل ⁨myapp.test⁩ — يمكن الوصول إليه هناك، وليس على المضيف';

  @override
  String get rigPortsProcessUnknown => 'عملية غير معروفة';

  @override
  String get rigPortsInactive => 'لا يستمع';

  @override
  String get rigPortsTooltipHost => 'المنافذ المفتوحة في هذا الطرفية';

  @override
  String get rigPortsEmptyHost =>
      'لا يوجد شيء يستمع في هذا الطرفية بعد. ابدأ خادماً فيظهر هنا.';

  @override
  String get rigPortsAddHintHost => 'المنفذ للتعيين (مثل 5173)';

  @override
  String get rigPortsLocalPortHint => 'المنفذ المحلي (اختياري)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port في المتصفح (آلة افتراضية)';
  }

  @override
  String get rigPortsDestBrowserUnreachable =>
      'المتصفح (آلة افتراضية) غير متصل';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port على أندرويد';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'أندرويد غير متصل';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة أساسية لا تزال بحاجة إلى التنزيل',
      many: '$count صورة أساسية لا تزال بحاجة إلى التنزيل',
      few: '$count صور أساسية لا تزال بحاجة إلى التنزيل',
      two: 'صورتان أساسيتان لا تزالان بحاجة إلى التنزيل',
      one: 'صورة أساسية واحدة لا تزال بحاجة إلى التنزيل',
      zero: 'لا صور أساسية بحاجة إلى التنزيل',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'السماح';

  @override
  String get guardrailDecisionPrompt => 'السؤال أولًا';

  @override
  String get guardrailDecisionDeny => 'الرفض';

  @override
  String get guardrailSourceThisScope => 'هذا النطاق';

  @override
  String get guardrailSourceDefault => 'الافتراضي المضمّن';

  @override
  String get guardrailSourcePreset => 'الإعداد المسبق للوضع';

  @override
  String get guardrailSourceInherited => 'موروث';

  @override
  String get guardrailClearToInherited => 'إعادة التعيين إلى الموروث';

  @override
  String get guardrailWhatIf => 'ماذا لو؟';

  @override
  String get guardrailWhatIfDescription =>
      'اطّلع على كيفية بتّ القواعد الحالية في إجراء ما، باستخدام المنطق نفسه الذي يخضع له الوكلاء.';

  @override
  String get guardrailProbeActionLabel => 'الإجراء';

  @override
  String get guardrailProbeCommandLabel => 'الأمر (اختياري)';

  @override
  String get guardrailProbeCommandHint => 'مثال: ⁨git push origin main⁩';

  @override
  String get guardrailProbeSpaceLabel => 'المساحة (اختياري)';

  @override
  String get guardrailProbeNone => 'بلا';

  @override
  String get guardrailProbeModeLabel => 'الوضع';

  @override
  String get guardrailProbeResult => 'النتيجة';

  @override
  String get guardrailProbeSource => 'المصدر:';

  @override
  String get guardrailAdapterHarness => 'الإطار المضمّن';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'التكلفة';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount مفوَّضة';
  }

  @override
  String get obsStatDuration => 'المدة';

  @override
  String get obsStatTokens => 'الرموز';

  @override
  String get obsStatTools => 'الأدوات';

  @override
  String get openAgentActivity => 'فتح النشاط';

  @override
  String get navCalendar => 'التقويم';

  @override
  String get serverConnection => 'اتصال الخادم';

  @override
  String get serverModeLocal => 'التشغيل داخل هذا التطبيق';

  @override
  String get serverModeLocalDescription =>
      'يشغّل Control Center خادمه الخاص على هذا الجهاز ويملك بياناتك محليًا.';

  @override
  String get serverRemoteUrl => 'عنوان URL للخادم';

  @override
  String get serverRemoteDeviceId => 'معرّف الجهاز';

  @override
  String get serverRemotePairingKey => 'مفتاح الاقتران';

  @override
  String get serverRemotePairingKeyHint =>
      'الصق مفتاح الاقتران من الخادم البعيد';

  @override
  String get serverSetupInviteCode => 'رمز الدعوة';

  @override
  String get serverSetupInviteCodeHint =>
      'الصق رمز دعوة يُستخدم مرة واحدة (اتركه فارغًا لاستخدام مفتاح اقتران)';

  @override
  String get serverDiscoveryTooltip => 'البحث عن خوادم على شبكتك';

  @override
  String get serverDiscoveryTitle => 'الخوادم على شبكتك';

  @override
  String get serverDiscoverySearching => 'جارٍ البحث عن الخوادم…';

  @override
  String get serverDiscoveryEmpty =>
      'لم يُعثر على خوادم. تأكد من أن الخادم يعمل وأن هذا الجهاز يمكنه الوصول إليه، ثم ابحث مجددًا.';

  @override
  String get serverDiscoveryRefresh => 'البحث مجددًا';

  @override
  String get serverListActive => 'نشط';

  @override
  String get serverListSwitch => 'تبديل';

  @override
  String get serverListAddTitle => 'إضافة خادم';

  @override
  String get serverListRemoveActiveHint =>
      'بدّل إلى خادم آخر قبل إزالة هذا الخادم.';

  @override
  String get serverSwitchFailedTitle => 'تعذّر تبديل الخادم';

  @override
  String get serverListInsecureBadge => 'غير آمن';

  @override
  String get connectionPathLocal => 'محلي';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'جارٍ إيقاف التشغيل';

  @override
  String get shutdownSubtitle => 'جارٍ إغلاق الخادم المحلي';

  @override
  String get shutdownServiceApprovals => 'الموافقات';

  @override
  String get shutdownServiceBackgroundJobs => 'المهام في الخلفية';

  @override
  String get shutdownServiceScheduler => 'مجدول المهام';

  @override
  String get shutdownServiceCalendar => 'مزامنة التقويم';

  @override
  String get shutdownServiceWeather => 'الطقس';

  @override
  String get shutdownServiceSoundscape => 'المشهد الصوتي';

  @override
  String get shutdownServiceMeetings => 'الاجتماعات';

  @override
  String get shutdownServiceVoiceModels => 'النماذج الصوتية';

  @override
  String get shutdownServiceNetworking => 'الشبكات';

  @override
  String get shutdownServicePresence => 'الحضور';

  @override
  String get shutdownServiceDataSync => 'مزامنة البيانات';

  @override
  String get shutdownServiceDeviceRelay => 'مرحّل الأجهزة';

  @override
  String get shutdownServiceMcpConnections => 'اتصالات MCP';

  @override
  String get shutdownServiceCodeEditors => 'محررات التعليمات البرمجية';

  @override
  String get serverSharingTitle => 'مشاركة هذا الخادم';

  @override
  String get serverSharingDescription =>
      'اجعل هذا الخادم قابلًا للوصول من أجهزتك الأخرى. لا يُكشف أي شيء علنًا ما لم تفعّل نفقًا أدناه. تضمّن دعوات الاقتران عناوين الخادم الحالية تلقائيًا — أنشئها من إعدادات مساحة العمل.';

  @override
  String get serverSharingUnavailable =>
      'عناصر التحكم في المشاركة غير متاحة على هذا الخادم.';

  @override
  String get serverSharingMdnsLabel => 'اكتشاف الشبكة المحلية';

  @override
  String get serverSharingMdnsOn =>
      'يجري الإعلان عن هذا الخادم على شبكتك المحلية (mDNS)';

  @override
  String get serverSharingMdnsOff => 'لا يجري الإعلان على شبكتك المحلية (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'النفق';

  @override
  String get serverSharingTunnelHelper =>
      'تفعيل النفق يجعل هذا الخادم قابلًا للوصول من الإنترنت. الكشف العلني اختياري ومعطّل افتراضيًا.';

  @override
  String get serverSharingProviderOff => 'إيقاف';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'عنوان URL العام';

  @override
  String get serverSharingTunnelStarting => 'جارٍ بدء النفق…';

  @override
  String serverSharingTunnelError(String error) {
    return 'خطأ في النفق: ⁨$error⁩';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'النفق يعمل. يمكن الوصول إليه عبر اسم مضيف DNS الذي هيّأته.';

  @override
  String get serverSharingRelayLabel => 'المرحّل';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'المُرحَّل هذا الشهر: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'جلسات الترحيل النشطة: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'تعذّر تحديث المشاركة';

  @override
  String get pairNewClient => 'اقتران عميل جديد';

  @override
  String get pairClientNameHint =>
      'سمِّ هذا العميل (مثال: حاسوب العمل المحمول)';

  @override
  String get pairClientTypeWeb => 'متصفح ويب';

  @override
  String get pairClientTypeDesktop => 'تطبيق سطح المكتب';

  @override
  String get pairClientTypePhone => 'هاتف';

  @override
  String get pairAction => 'اقتران';

  @override
  String get revoke => 'إبطال';

  @override
  String get pairCredentialsIntro =>
      'اربط العميل الجديد بهذه التفاصيل، أو افتح الرابط فيه.';

  @override
  String get pairLinkLabel => 'الرابط';

  @override
  String get pairScanQr => 'امسح رمز QR هذا بكاميرا هاتفك لإقرانه.';

  @override
  String get pairServerUnreachableTitle => 'غير قابل للوصول';

  @override
  String get pairServerUnreachable =>
      'لا يمكن للأجهزة الأخرى الوصول إلى هذا الخادم مباشرة، لذا لا يمكن لعميل جديد الاتصال. عيّن عنوان URL العام للخادم لإقران مزيد من العملاء.';

  @override
  String get serverSetupRunLocal => 'التشغيل داخل هذا التطبيق';

  @override
  String get serverSetupConnect => 'اتصال';

  @override
  String get serverSetupInvalidUrl =>
      'أدخل عنوان URL صالحًا للخادم يبدأ بـ ⁨ws://⁩ أو ⁨wss://⁩.';

  @override
  String get serverSetupCouldNotConnect => 'تعذّر الاتصال';

  @override
  String get serverSetupErrorUnreachable =>
      'تعذّر الوصول إلى الخادم. تأكد من أنه يعمل وأن هذا الجهاز يمكنه الوصول إليه (الشبكة نفسها أو عبر مرحّل).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'هوية الخادم لا تطابق الهوية المحفوظة على هذا الجهاز. إذا أُعيد تثبيت الخادم أو إعادة تعيينه، فأزل الخادم المحفوظ وأعد الاقتران.';

  @override
  String get serverSetupErrorAuthRejected =>
      'رفض الخادم هذا الجهاز. تأكد من أن مفتاح الاقتران ومعرّف الجهاز يطابقان ما أصدره الخادم.';

  @override
  String get serverSetupErrorInviteRejected =>
      'رمز الدعوة غير صالح أو منتهي الصلاحية. اطلب رمزًا جديدًا.';

  @override
  String get serverSetupErrorGeneric =>
      'حدث خطأ أثناء الاتصال. وسّع التفاصيل التقنية أدناه لمزيد من المعلومات.';

  @override
  String get serverSetupErrorDetails => 'التفاصيل التقنية';

  @override
  String get serverActivityTitle => 'نشاط الخادم';

  @override
  String get serverActivityStarting => 'جارٍ بدء تشغيل الخادم المحلي…';

  @override
  String get serverActivityConnecting => 'جارٍ الاتصال بالخادم…';

  @override
  String get serverActivityStartFailed => 'تعذّر بدء تشغيل الخادم';

  @override
  String get serverActivityDownloadFailed => 'فشل التنزيل';

  @override
  String get serverActivityStatusUnavailable => 'تعذّرت قراءة حالة النموذج';

  @override
  String get serverActivityPreparingModel => 'جارٍ إعداد النموذج…';

  @override
  String get serverActivityPortInUse =>
      'منفذ الخادم قيد الاستخدام بالفعل. أوقف العملية الأخرى أو اختر منفذًا مختلفًا على الخادم.';

  @override
  String get serverActivityStartFailedHint =>
      'تحقّق من التفاصيل التقنية، ثم حاول مرة أخرى من إعداد الخادم.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حدث آخر',
      many: '$count حدثًا آخر',
      few: '$count أحداث أخرى',
      two: 'حدثان آخران',
      one: 'حدث واحد آخر',
      zero: 'لا مزيد',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حدث',
      many: '$count حدثًا',
      few: '$count أحداث',
      two: 'حدثان',
      one: 'حدث واحد',
      zero: 'لا أحداث',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'طي أحداث اليوم الكامل';

  @override
  String get calendarExpandAllDay => 'توسيع أحداث اليوم الكامل';

  @override
  String get calendarViewMonth => 'شهر';

  @override
  String get calendarViewWeek => 'أسبوع';

  @override
  String get calendarViewAgenda => 'جدول الأعمال';

  @override
  String get calendarConnectGoogle => 'ربط تقويم Google';

  @override
  String get calendarConnectDescription =>
      'زامن تقويم Google لديك لرؤية الأحداث هنا وتلقي تنبيهات قبل بدء الاجتماعات.';

  @override
  String get calendarDisconnect => 'قطع الاتصال';

  @override
  String get calendarReconnect => 'إعادة الاتصال';

  @override
  String get calendarEmptyNoEvents => 'لا أحداث في هذا النطاق';

  @override
  String get calendarJoinMeet => 'الانضمام إلى الاجتماع';

  @override
  String get calendarJoinAndRecord => 'الانضمام والتسجيل';

  @override
  String get calendarRecordFailed => 'تعذّر بدء التسجيل';

  @override
  String get calendarFromCalendar => 'من التقويم';

  @override
  String get calendarLinkedMeeting => 'اجتماع مرتبط';

  @override
  String get calendarToday => 'اليوم';

  @override
  String get calendarAllDay => 'طوال اليوم';

  @override
  String calendarWeekNumber(int number) {
    return 'الأسبوع $number';
  }

  @override
  String get calendarPreviousPeriod => 'السابق';

  @override
  String get calendarNextPeriod => 'التالي';

  @override
  String calendarLastSynced(String time) {
    return 'تمت المزامنة $time';
  }

  @override
  String get calendarNeverSynced => 'لم تتم المزامنة بعد';

  @override
  String get calendarSyncing => 'جارٍ المزامنة…';

  @override
  String get calendarViewDay => 'يوم';

  @override
  String get calendarShow => 'إظهار';

  @override
  String get calendarHide => 'إخفاء';

  @override
  String get calendarRsvpGoing => 'هل ستحضر؟';

  @override
  String get calendarRsvpYes => 'نعم';

  @override
  String get calendarRsvpNo => 'لا';

  @override
  String get calendarRsvpMaybe => 'ربما';

  @override
  String get calendarRsvpFailed => 'تعذّر تحديث ردّك';

  @override
  String get calendarNewEvent => 'حدث جديد';

  @override
  String get calendarComposerTitleHint => 'أضف عنوانًا';

  @override
  String get calendarComposerStarts => 'يبدأ';

  @override
  String get calendarComposerEnds => 'ينتهي';

  @override
  String get calendarComposerDate => 'التاريخ';

  @override
  String get calendarComposerEndDate => 'آخر يوم';

  @override
  String get calendarComposerGuestsHint => 'أضف ضيوفًا عبر البريد الإلكتروني';

  @override
  String get calendarComposerMeet => 'أضف رابط Google Meet';

  @override
  String get calendarComposerLocationHint => 'أضف موقعًا';

  @override
  String get calendarComposerDescriptionHint => 'أضف وصفًا';

  @override
  String get calendarComposerCalendar => 'التقويم';

  @override
  String get calendarComposerTitleRequired => 'أضف عنوانًا لحفظ الحدث';

  @override
  String get calendarComposerInvalidGuests => 'أحد عناوين بريد الضيوف غير صالح';

  @override
  String get calendarComposerEndBeforeStart => 'يجب أن ينتهي الحدث بعد أن يبدأ';

  @override
  String get calendarComposerSaveFailed => 'تعذّر إنشاء الحدث. حاول مرة أخرى.';

  @override
  String get calendarComposerGuestsNotified =>
      'يتلقّى الضيوف دعوة بالبريد الإلكتروني من Google.';

  @override
  String get calendarDeleteEvent => 'حذف الحدث';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'حذف «$title»؟';
  }

  @override
  String get calendarDeleteConfirmBody => 'تتم إزالته من Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'تتم إزالته من Google Calendar، ويُبلَّغ كل ضيف بأنه أُلغي.';

  @override
  String get calendarDeleteConfirmInvite =>
      'تتم إزالته من تقويمك فقط. يحتفظ به المنظِّم والضيوف الآخرون.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'يُحذف هذا التكرار فقط، وتبقى بقية السلسلة.';

  @override
  String get calendarDeleteFailed => 'تعذّر حذف الحدث. حاول مرة أخرى.';

  @override
  String get calendarMoveFailed => 'تعذّر نقل الحدث. عاد إلى مكانه الأصلي.';

  @override
  String get activityCreatedCalendarEvent => 'أنشأ حدثًا في التقويم';

  @override
  String get activityMovedCalendarEvent => 'نقل حدثًا في التقويم';

  @override
  String get activityDeletedCalendarEvent => 'حذف حدثًا من التقويم';

  @override
  String get calendarAddAccount => 'إضافة حساب تقويم';

  @override
  String get calendarSettingsTitle => 'تقويم Google';

  @override
  String get calendarSettingsDescription =>
      'اربط حساب Google لمزامنة الأحداث في مساحة العمل هذه. هذه التقاويم لك هنا.';

  @override
  String get calendarSyncNow => 'المزامنة الآن';

  @override
  String get calendarNoWorkspace => 'اختر مساحة عمل لعرض تقويمها';

  @override
  String get notificationMeetingStartsSoon => 'اجتماع يبدأ قريبًا';

  @override
  String get notifyMeetingStartsSoon =>
      'عندما يوشك اجتماع في التقويم على البدء';

  @override
  String get notificationCalendarAuthExpiredTitle => 'انقطع اتصال التقويم';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'أعد ربط ⁨$email⁩ لاستئناف المزامنة';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'أعد ربط تقويمك لاستئناف المزامنة';

  @override
  String get notifyCalendarAuthExpired =>
      'عندما يحتاج حساب تقويم إلى إعادة الربط';

  @override
  String get notificationRigStatusChanged => 'تحديثات الحاوية المعزولة';

  @override
  String get notifyRigStatusChanged =>
      'عند تولي التحكم بحاوية معزولة أو استردادها أو فشلها';

  @override
  String get notificationRigTakenOver => 'تم تولي التحكم بالحاوية المعزولة';

  @override
  String get notificationRigTakenOverBody =>
      'شخص يقود الجهاز الآن؛ يمكن للوكيل المشاهدة دون التصرف.';

  @override
  String get notificationRigReleased => 'تم تحرير التحكم بالحاوية المعزولة';

  @override
  String get notificationRigReleasedBody => 'عاد الجهاز إلى الوكيل.';

  @override
  String get notificationRigReclaimed => 'استُردَّت الحاوية المعزولة';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'ظل الجهاز خاملًا، فأُغلق لتحرير الذاكرة.';

  @override
  String get notificationRigReclaimedBodyTtl => 'بلغ حده الزمني فأُغلق.';

  @override
  String get notificationRigFailed => 'فشلت الحاوية المعزولة';

  @override
  String get notificationRigFailedBody =>
      'توقف برنامج hypervisor الذي يشغّله. أعد فتح الجهاز للمتابعة.';

  @override
  String get calendarAlertLeadTime => 'مهلة التنبيه';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'قبل كم من الوقت من الاجتماع يتم تنبيهك';

  @override
  String calendarConnectedAs(String email) {
    return 'متصل باسم ⁨$email⁩';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count من الحضور';
  }

  @override
  String get calendarEventLabel => 'حدث';

  @override
  String get calendarRecurring => 'حدث متكرر';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'المنظّم';

  @override
  String get calendarYou => 'أنت';

  @override
  String get calendarShowFewer => 'إظهار أقل';

  @override
  String get calendarRsvpAwaiting => 'في الانتظار';

  @override
  String calendarParticipantsCount(int count) {
    return '$count من المشاركين';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'عرض جميع المشاركين ($count)';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count نعم';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count لا';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count ربما';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count في الانتظار';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count دقيقة';
  }

  @override
  String get openInEditorPrompt => 'فتح في أي محرر؟';

  @override
  String openInIde(String editor) {
    return 'فتح في ⁨$editor⁩';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'تعذّر فتح ⁨$editor⁩: ⁨$error⁩';
  }

  @override
  String get profileSearchHint => 'البحث في طلبات السحب…';

  @override
  String get stopAgentRun => 'إيقاف التشغيل';

  @override
  String get stopAgentRunConfirm =>
      'هل تريد إيقاف هذا التشغيل؟ سيضيع العمل الجاري.';

  @override
  String get inProgress => 'قيد التنفيذ';

  @override
  String get drafts => 'المسودات';

  @override
  String get sortOldest => 'الأقدم';

  @override
  String get sortLargest => 'الأكبر';

  @override
  String get prFilterTooltip => 'تصفية';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عامل تصفية نشط',
      many: '$count عامل تصفية نشطًا',
      few: '$count عوامل تصفية نشطة',
      two: 'عاملا تصفية نشطان',
      one: 'عامل تصفية نشط واحد',
      zero: 'لا عوامل تصفية نشطة',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'إضافة عامل تصفية…';

  @override
  String get prFilterFieldHint => 'تصفية…';

  @override
  String get prFilterCategoryStatus => 'الحالة';

  @override
  String get prFilterCategoryAuthor => 'المؤلف';

  @override
  String get prFilterCategoryReviewer => 'المراجعون';

  @override
  String get prFilterCategoryContent => 'المحتوى';

  @override
  String get prFilterCategoryRepoOwner => 'مالك المستودع';

  @override
  String get prFilterCategoryRepoName => 'اسم المستودع';

  @override
  String get prFilterCategoryOpenedDate => 'تاريخ الفتح';

  @override
  String get prFilterCategoryUpdatedDate => 'تاريخ التحديث';

  @override
  String get prFilterQuickToReview => 'سريع المراجعة';

  @override
  String get prFilterClearAll => 'مسح عوامل التصفية';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلب سحب',
      many: '$count طلب سحب',
      few: '$count طلبات سحب',
      two: 'طلبا سحب',
      one: 'طلب سحب واحد',
      zero: 'لا طلبات سحب',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خيار لا يطابق أي طلب سحب',
      many: '$count خيارًا لا يطابق أي طلب سحب',
      few: '$count خيارات لا تطابق أي طلب سحب',
      two: 'خياران لا يطابقان أي طلب سحب',
      one: 'خيار واحد لا يطابق أي طلب سحب',
      zero: 'لا توجد خيارات غير مطابقة لأي طلب سحب',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'العنوان أو النص يحتوي على…';

  @override
  String get prFilterNoOptions => 'لا خيارات مطابقة';

  @override
  String get prFilterChipIs => 'هو';

  @override
  String get prFilterChipIsAnyOf => 'هو أي من';

  @override
  String get prFilterChipContains => 'يحتوي على';

  @override
  String get prFilterChipSince => 'منذ';

  @override
  String get prFilterAddFilterButton => 'إضافة عامل تصفية';

  @override
  String prFilterClearCategory(String category) {
    return 'مسح عامل تصفية $category';
  }

  @override
  String get prFilterCurrentUser => 'المستخدم الحالي';

  @override
  String get prStatusDraft => 'مسودة';

  @override
  String get prStatusOpen => 'مفتوح';

  @override
  String get prStatusInReview => 'قيد المراجعة';

  @override
  String get prStatusChangesRequested => 'طُلبت تغييرات';

  @override
  String get prStatusApproved => 'معتمد';

  @override
  String get prStatusMerged => 'مدموج';

  @override
  String get prStatusClosed => 'مغلق';

  @override
  String get prDateWindowDay => 'قبل يوم واحد';

  @override
  String get prDateWindowThreeDays => 'قبل 3 أيام';

  @override
  String get prDateWindowWeek => 'قبل أسبوع واحد';

  @override
  String get prDateWindowMonth => 'قبل شهر واحد';

  @override
  String get prDateWindowThreeMonths => 'قبل 3 أشهر';

  @override
  String get prDateWindowSixMonths => 'قبل 6 أشهر';

  @override
  String get prDateWindowYear => 'قبل سنة واحدة';

  @override
  String get prDisplayOptions => 'خيارات العرض';

  @override
  String get prDisplayGrouping => 'التجميع';

  @override
  String get prDisplayOrdering => 'الترتيب';

  @override
  String get prDisplayShowDrafts => 'إظهار المسودات';

  @override
  String get prDisplayMergedWindow => 'الفترة الزمنية للمدموجة';

  @override
  String get prDisplayMergedWindowDay => 'اليوم الماضي';

  @override
  String get prDisplayMergedWindowWeek => 'الأسبوع الماضي';

  @override
  String get prDisplayMergedWindowMonth => 'الشهر الماضي';

  @override
  String get prDisplayProperties => 'خصائص العرض';

  @override
  String get prGroupingRepository => 'المستودع';

  @override
  String get prGroupingAuthor => 'المؤلف';

  @override
  String get prGroupingStatus => 'الحالة';

  @override
  String get prGroupingNone => 'بلا تجميع';

  @override
  String get prPropertyRepository => 'المستودع';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'الفرع';

  @override
  String get prPropertyUpdated => 'آخر تحديث';

  @override
  String get prPropertyAuthor => 'المؤلف';

  @override
  String get prPropertyChecks => 'الفحوصات';

  @override
  String get prPropertyDiff => 'الفرق';

  @override
  String get prPropertyComments => 'التعليقات';

  @override
  String get keybindingOpenFilterMenu => 'فتح قائمة التصفية';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count عنصر',
      many: 'تم تحديد $count عنصرًا',
      few: 'تم تحديد $count عناصر',
      two: 'تم تحديد عنصرين',
      one: 'تم تحديد عنصر واحد',
      zero: 'لم يُحدَّد أي عنصر',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'الملخص';

  @override
  String get kbMove => 'تنقّل';

  @override
  String get kbSearch => 'بحث';

  @override
  String get kbViewed => 'مشاهدة';

  @override
  String get kbCollapse => 'طي';

  @override
  String get appearance => 'المظهر';

  @override
  String get appearanceSettingsDescription => 'السمة واللغة وأسلوب الخط.';

  @override
  String get notificationsSettingsDescription =>
      'اختر أحداث الوكلاء ومساحة العمل التي تصلك إشعارات عنها.';

  @override
  String get advanced => 'متقدم';

  @override
  String get accounts => 'الحسابات';

  @override
  String get mcpServers => 'خوادم MCP';

  @override
  String get remoteControlAndDevices => 'التحكم عن بُعد والأجهزة';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'اقرن الهواتف وهيّئ خادم التحكم عن بُعد.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'نماذج الكلام وفصل المتحدثين التي يستضيفها هذا الخادم.';

  @override
  String get needsSetupLabel => 'يتطلب إعدادًا';

  @override
  String get collapseSidebar => 'طي الشريط الجانبي';

  @override
  String get expandSidebar => 'توسيع الشريط الجانبي';

  @override
  String get filterSpacesHint => 'تصفية المساحات';

  @override
  String noSpacesMatch(String query) {
    return 'لا مساحات تطابق \"$query\"';
  }

  @override
  String get privacy => 'الخصوصية';

  @override
  String get sendDiffContentTitle =>
      'إرسال محتوى الفروق إلى مهايئ الذكاء الاصطناعي';

  @override
  String get diffSharingOnSubtitle =>
      'تُضمَّن أسطر الفروق الخام في موجّهات الوكلاء لمراجعة أعمق.';

  @override
  String get diffSharingOffSubtitle =>
      'يستخدم الوكلاء البيانات الوصفية المهيكلة فقط (مسارات الملفات وأرقام الأسطر ووصف الـ PR)؛ ولا تغادر أي تعليمات برمجية خام التطبيق.';

  @override
  String get errorReportingTitle => 'مشاركة تقارير الأعطال';

  @override
  String get errorReportingOnSubtitle =>
      'تُرسل تشخيصات الأعطال والأخطاء والأداء للمساعدة في إصلاح المشكلات.';

  @override
  String get errorReportingOffSubtitle =>
      'التشخيصات معطّلة. لا تُرسل أي تقارير أعطال أو أخطاء.';

  @override
  String get onboardingDiagnosticsTitle => 'ساعد في تحسين Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'أرسل تشخيصات الأعطال والأخطاء والأداء لنتمكن من إصلاح المشكلات أسرع. يمكنك تغيير هذا في أي وقت من الإعدادات ← الخصوصية.';

  @override
  String get usageAnalyticsTitle => 'مشاركة تحليلات الاستخدام';

  @override
  String get usageAnalyticsOnSubtitle =>
      'تُرسل كل عملاء هذا الخادم أحداث استخدام مستعارة الهوية (الشاشات والإجراءات والأعداد). لا تُرسل أبدًا الأسماء أو محتوى الرسائل أو مسارات الملفات أو عناوين البريد الإلكتروني.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'تحليلات الاستخدام متوقفة. لا يرسل أي عميل لهذا الخادم أحداث استخدام.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'تُرسل عملاء هذا الخادم أحداث استخدام مستعارة الهوية. يمكن لمشغّل الخادم فقط تغيير ذلك.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'تحليلات الاستخدام متوقفة على هذا الخادم. يمكن لمشغّل الخادم فقط تغيير ذلك.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'أرسل أحداث استخدام مستعارة الهوية من كل عملاء هذا الخادم لنعرف أي الميزات مفيدة. لا تُرسل أبدًا الأسماء أو محتوى الرسائل أو مسارات الملفات أو عناوين البريد الإلكتروني. يمكنك تغيير هذا في أي وقت من الإعدادات ← الخصوصية.';

  @override
  String get blocked => 'محظور';

  @override
  String get idle => 'خامل';

  @override
  String get noRunsYet => 'لا عمليات تشغيل بعد';

  @override
  String get copyPath => 'نسخ المسار';

  @override
  String get copyRelativePath => 'نسخ المسار النسبي';

  @override
  String get nameRequired => 'الاسم مطلوب';

  @override
  String get import => 'استيراد';

  @override
  String watchVideoOn(String provider) {
    return 'مشاهدة الفيديو على ⁨$provider⁩';
  }

  @override
  String get branchTemplate => 'قالب اسم الفرع';

  @override
  String get branchTemplateDescription =>
      'نمط الفرع الذي يُنشأ عند بدء تذكرة في شجرة عمل معزولة.';

  @override
  String branchTemplatePreview(String example) {
    return 'مثال: ⁨$example⁩';
  }

  @override
  String get deletePipelineRun => 'حذف تشغيل خط الأنابيب';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'هل تريد حذف هذا التشغيل من \"$pipeline\"؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'خطأ أثناء حذف تشغيل خط الأنابيب: ⁨$error⁩';
  }

  @override
  String get deleteTicket => 'حذف التذكرة';

  @override
  String get ticketStartNeedsSpace => 'لا توجد مساحة للعمل فيها';

  @override
  String get ticketStartWithAi => 'ابدأ بالذكاء الاصطناعي';

  @override
  String get ticketOpenConversation => 'فتح المحادثة';

  @override
  String get ticketStartNoModelTitle => 'لا يوجد نموذج افتراضي';

  @override
  String get ticketStartNoModelBody =>
      'يستخدم بدء تذكرة بالذكاء الاصطناعي النموذج الافتراضي لمساحة العمل، ولم يُحدَّد أي نموذج. اختر نموذجًا من الإعدادات، ثم ابدأ من جديد.';

  @override
  String get ticketStartOpenModels => 'فتح إعدادات النماذج';

  @override
  String deleteTicketConfirm(String title) {
    return 'هل تريد حذف \"$title\"؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'خطأ أثناء حذف التذكرة: ⁨$error⁩';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'هل تريد حذف \"$name\"؟ لن تُمس المستودعات المرتبطة على القرص.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'خطأ أثناء حذف مساحة العمل: ⁨$error⁩';
  }

  @override
  String get indexCode => 'فهرسة التعليمات البرمجية';

  @override
  String get indexNoGrammars => 'قواعد تحليل التعليمات البرمجية غير مثبّتة';

  @override
  String get indexFailed => 'فشلت الفهرسة';

  @override
  String indexedSymbolsCount(int count) {
    return 'تمت فهرسة $count من الرموز';
  }

  @override
  String get nodeConfigReducer => 'المخفِّض';

  @override
  String get nodeConfigReducerHelp =>
      'كيفية الدمج عندما يكون لمفتاح الإخراج هذا قيمة بالفعل';

  @override
  String get nodeConfigTimeoutMs => 'المهلة (مللي ثانية)';

  @override
  String get nodeConfigRetryAttempts => 'محاولات الإعادة';

  @override
  String get nodeConfigContinueOnFail => 'المتابعة إذا فشلت هذه الخطوة';

  @override
  String get nodeConfigOutputSchema => 'مخطط الإخراج (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'مخطط JSON الذي يجب أن يطابقه إخراج الخطوة';

  @override
  String get nodeConfigBackupRetentionDays =>
      'حذف النسخ الاحتياطية الأقدم من (أيام)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'تُحذف نسخ مساحة العمل هذه فقط. أدخل عددًا موجبًا من الأيام.';

  @override
  String get diffLineDisplay => 'الأسطر الطويلة في الفروق';

  @override
  String get diffLineDisplayDescription =>
      'التفاف الأسطر الطويلة أو تمريرها أفقيًا';

  @override
  String get diffLineWrap => 'التفاف';

  @override
  String get diffLineScroll => 'التمرير أفقيًا';

  @override
  String get actions => 'إجراءات';

  @override
  String get activate => 'تفعيل';

  @override
  String get activity => 'النشاط';

  @override
  String get activitySearchHint => 'البحث في النشاط';

  @override
  String get activityNoMatches => 'لا يوجد نشاط يطابق عوامل التصفية';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end من $total';
  }

  @override
  String get activityPreviousPage => 'الصفحة السابقة';

  @override
  String get activityNextPage => 'الصفحة التالية';

  @override
  String get activityNetworkLocal => 'المضيف المحلي';

  @override
  String activityFilterIp(String ip) {
    return 'IP ⁨$ip⁩';
  }

  @override
  String activityFilterCountry(String country) {
    return 'البلد $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'حفظ شعار مساحة العمل';

  @override
  String activityVerbCreated(String target) {
    return 'أنشأ $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'حدّث $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'حذف $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'أضاف $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'أزال $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'دعا $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'غيّر $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'بدأ $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'أوقف $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'كتب $target';
  }

  @override
  String get activityTargetAgent => 'الوكيل';

  @override
  String get activityTargetTicket => 'التذكرة';

  @override
  String get activityTargetWorkspace => 'مساحة العمل';

  @override
  String get activityTargetRepository => 'المستودع';

  @override
  String get activityTargetMember => 'العضو';

  @override
  String get activityTargetInvite => 'الدعوة';

  @override
  String get activityTargetSpace => 'المساحة';

  @override
  String get activityTargetMessage => 'الرسالة';

  @override
  String get activityTargetCache => 'ذاكرة التخزين المؤقت';

  @override
  String get activityTargetFile => 'الملف';

  @override
  String get activityTargetPipeline => 'خط الأنابيب';

  @override
  String get activityTargetProvider => 'المزوّد';

  @override
  String get activityTargetModel => 'النموذج';

  @override
  String get activityTargetSkill => 'المهارة';

  @override
  String get activityTargetTodo => 'المهمة';

  @override
  String get activityTargetMeeting => 'الاجتماع';

  @override
  String get activityTargetProject => 'المشروع';

  @override
  String get activityTargetTeam => 'الفريق';

  @override
  String get activityTargetDevice => 'الجهاز';

  @override
  String get activityTargetPreference => 'التفضيل';

  @override
  String get activityTargetBudget => 'الميزانية';

  @override
  String activityVerbApproved(String target) {
    return 'وافق على $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'أرشف $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'أسند $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'نسخ $target احتياطيًا';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'ألغى $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'مسح $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'أغلق $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'أودع $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'ضغط $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'أكمل $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'وصّل $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'تابع $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'فصل $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'أوفد $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'أفرغ $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'قيّد $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'قدّر $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'استورد $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'ثبّت $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'أنهى $target قسرًا';
  }

  @override
  String activityVerbMarked(String target) {
    return 'علّم $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'دمج $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'فتح $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'أوقف $target مؤقتًا';
  }

  @override
  String activityVerbPolled(String target) {
    return 'استطلع $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'جهّز $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'عالج $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'نشر $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'نقّح $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'أعاد تحميل $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'سجّل $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'أعاد تسمية $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'أعاد ترتيب $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'ردّ على $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'استعاد $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'استأنف $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'أعاد محاولة $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'تراجع عن $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'راجع $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'شغّل $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'حدد $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'أرسل $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'أدرج $target مرحليًا';
  }

  @override
  String activityVerbSteered(String target) {
    return 'وجّه $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'قدّم $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'زامن $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'بدّل $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'ألغى تثبيت $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'أزال $target من الإدراج المرحلي';
  }

  @override
  String get activityTargetActionPolicy => 'سياسة الإجراءات';

  @override
  String get activityTargetGoalRun => 'تشغيل الهدف';

  @override
  String get activityTargetRunLog => 'سجل التشغيل';

  @override
  String get activityTargetWorkingMemory => 'الذاكرة العاملة';

  @override
  String get activityTargetRoutingPolicy => 'سياسة التوجيه';

  @override
  String get activityTargetAutonomy => 'الاستقلالية';

  @override
  String get activityTargetCalendar => 'التقويم';

  @override
  String get activityTargetChecker => 'المدقق';

  @override
  String get activityTargetEditor => 'المحرر';

  @override
  String get activityTargetConfirmation => 'التأكيد';

  @override
  String get activityTargetTunnel => 'النفق';

  @override
  String get activityTargetConversation => 'المحادثة';

  @override
  String get activityTargetCredentials => 'بيانات الاعتماد';

  @override
  String get activityTargetDictation => 'الإملاء';

  @override
  String get activityTargetAgentRun => 'تشغيل الوكيل';

  @override
  String get activityTargetEvalSuite => 'حزمة التقييم';

  @override
  String get activityTargetWorker => 'العامل';

  @override
  String get activityTargetWorktree => 'شجرة العمل';

  @override
  String get activityTargetMcpServer => 'خادم MCP';

  @override
  String get activityTargetMemoryAccessGrant => 'إذن الوصول إلى الذاكرة';

  @override
  String get activityTargetMemoryDomain => 'نطاق الذاكرة';

  @override
  String get activityTargetMemoryFact => 'حقيقة الذاكرة';

  @override
  String get activityTargetMemoryPolicy => 'سياسة الذاكرة';

  @override
  String get activityTargetFeed => 'الموجز';

  @override
  String get activityTargetNote => 'الملاحظة';

  @override
  String get activityTargetPipelineRun => 'تشغيل خط الأنابيب';

  @override
  String get activityTargetPipelineTrigger => 'مشغّل خط الأنابيب';

  @override
  String get activityTargetPlan => 'الخطة';

  @override
  String get activityTargetPullRequest => 'طلب السحب';

  @override
  String get activityTargetReview => 'المراجعة';

  @override
  String get activityTargetProcess => 'العملية';

  @override
  String get activityTargetProviderPolicy => 'سياسة المزوّد';

  @override
  String get activityTargetReaction => 'التفاعل';

  @override
  String get activityTargetReviewSpace => 'مساحة المراجعة';

  @override
  String get activityTargetReviewStudio => 'استوديو المراجعة';

  @override
  String get activityTargetServerData => 'بيانات الخادم';

  @override
  String get activityTargetSoundscape => 'المشهد الصوتي';

  @override
  String get activityTargetSession => 'الجلسة';

  @override
  String get activityTargetTerminal => 'الطرفية';

  @override
  String get activityTargetTicketLink => 'رابط التذكرة';

  @override
  String get activityTargetTicketSync => 'مزامنة التذاكر';

  @override
  String get activityTargetProfile => 'الملف الشخصي';

  @override
  String get activityTargetVoiceProfile => 'الملف الصوتي';

  @override
  String get activityTargetWeather => 'توقعات الطقس';

  @override
  String get activityTargetWorkProduct => 'ناتج العمل';

  @override
  String get activityChangedMemberRole => 'غيّر دور أحد الأعضاء';

  @override
  String get activityChangedMemberRepoAccess =>
      'غيّر وصول أحد الأعضاء إلى المستودعات';

  @override
  String get activityRefreshedWeather => 'حدّث توقعات الطقس';

  @override
  String get activitySetWeatherLocation => 'عيّن موقع الطقس';

  @override
  String get activityClearedWeatherLocation => 'مسح موقع الطقس';

  @override
  String get activityMarkedAllArticlesRead => 'علّم جميع المقالات كمقروءة';

  @override
  String get activityMarkedArticleRead => 'علّم مقالة كمقروءة';

  @override
  String get activityUpdatedSavedArticle => 'حدّث مقالة محفوظة';

  @override
  String get activityTookOverSession => 'تولّى الجلسة';

  @override
  String get activityHandedBackSession => 'أعاد تسليم الجلسة';

  @override
  String get activityCommittedAndPushed => 'أودع ودفع';

  @override
  String get activityBackedUpServer => 'نسخ بيانات الخادم احتياطيًا';

  @override
  String get activityRespondedToInvitation => 'ردّ على دعوة الحدث';

  @override
  String get activityDisconnectedCalendar => 'فصل التقويم';

  @override
  String get activityMarkedFileViewed => 'علّم ملفًا كمعروض';

  @override
  String get activityRespondedToApproval => 'ردّ على طلب موافقة';

  @override
  String get activityChangedTunnel => 'غيّر إعداد النفق';

  @override
  String get activitySentMessageToAgent => 'أرسل رسالة إلى الوكيل';

  @override
  String get activityOpenedReviewSpace => 'فتح مساحة المراجعة';

  @override
  String get activityOpenedStandingConversation => 'فتح المحادثة الدائمة';

  @override
  String get activityStartedRecording => 'بدأ التسجيل';

  @override
  String get activityStoppedRecording => 'أوقف التسجيل';

  @override
  String get activityToggledMcpServer => 'بدّل خادم MCP';

  @override
  String get activitySavedApiKey => 'حفظ مفتاح API';

  @override
  String get activityRemovedProviderCredential => 'أزال بيانات اعتماد مزوّد';

  @override
  String get activityUpdatedLinkedRepos => 'حدّث المستودعات المرتبطة';

  @override
  String get activityUnlinkedRepo => 'ألغى ربط مستودع';

  @override
  String get activityUpdatedActionItem => 'حدّث بند إجراء';

  @override
  String get activityAdoptedFirstModelPick =>
      'اختير نموذج أصبح الافتراضي لمساحة العمل';

  @override
  String adRulesCount(int count) {
    return '$count من قواعد الإعلانات';
  }

  @override
  String get adapter => 'المحوّل';

  @override
  String get adapters => 'المحوّلات';

  @override
  String get adaptersAutoDetected =>
      'مشغّلات الوكلاء المكتشفة تلقائيًا والمتاحة على هذا الجهاز. ثبّت أي أدوات CLI مفقودة لتمكين مشغّلات إضافية.';

  @override
  String get add => 'إضافة';

  @override
  String get addAComment => 'إضافة تعليق';

  @override
  String get addAReaction => 'إضافة تفاعل';

  @override
  String get addASuggestion => 'إضافة اقتراح';

  @override
  String get addEmoji => 'إضافة رمز تعبيري';

  @override
  String get addFeed => 'إضافة موجز';

  @override
  String get addressBarHint => 'أدخل عنوان URL';

  @override
  String get addFromFile => 'إضافة من ملف';

  @override
  String get addGif => 'إضافة GIF';

  @override
  String get addLocalCheckoutDescription =>
      'أضف نسخة محلية لبدء استهدافها من مساحة العمل هذه.';

  @override
  String get addRepository => 'إضافة مستودع';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إضافة $count مستودع',
      many: 'إضافة $count مستودعًا',
      few: 'إضافة $count مستودعات',
      two: 'إضافة مستودعين',
      one: 'إضافة مستودع',
      zero: 'إضافة مستودعات',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'تصفّح المجلدات على الجهاز الذي يشغّل الخادم وحدد نسخ git المراد تسجيلها.';

  @override
  String get selectThisFolder => 'تحديد هذا المجلد';

  @override
  String get deselectThisFolder => 'إلغاء تحديد هذا المجلد';

  @override
  String get goUp => 'لأعلى';

  @override
  String get noSubfoldersHere => 'لا توجد مجلدات فرعية هنا';

  @override
  String get notAGitRepository => 'هذا المجلد ليس مستودع git.';

  @override
  String get addToken => 'إضافة رمز وصول';

  @override
  String get addWorkspace => 'إضافة مساحة عمل';

  @override
  String get addWorkspaceEllipsis => 'إضافة مساحة عمل…';

  @override
  String get added => 'تمت الإضافة';

  @override
  String get addingEllipsis => 'جارٍ الإضافة…';

  @override
  String get agent => 'الوكيل';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محادثة',
      many: '$count محادثة',
      few: '$count محادثات',
      two: '$count محادثتان',
      one: '$count محادثة',
      zero: '$count محادثات',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قيد العمل',
      many: '$count قيد العمل',
      few: '$count قيد العمل',
      two: 'اثنان قيد العمل',
      one: 'واحد قيد العمل',
      zero: 'لا شيء قيد العمل',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'إظهار المحادثات الفرعية';

  @override
  String get conversationHideChildren => 'إخفاء المحادثات الفرعية';

  @override
  String conversationTreeMenu(String title) {
    return 'خيارات $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'فتح $parent';
  }

  @override
  String get childConversationParent => 'المحادثة الأصل';

  @override
  String get childConversationClose => 'إغلاق';

  @override
  String get childConversationTask => 'المهمة';

  @override
  String get agentName => 'اسم الوكيل';

  @override
  String get agents => 'الوكلاء';

  @override
  String get usersMentionSection => 'الأشخاص';

  @override
  String get ticketsMentionSection => 'التذاكر';

  @override
  String get pullRequestsMentionSection => 'طلبات السحب';

  @override
  String get meetingsMentionSection => 'الاجتماعات';

  @override
  String get entityRefTicketFallback => 'تذكرة';

  @override
  String get entityRefPrFallback => 'طلب سحب';

  @override
  String get entityRefMeetingFallback => 'اجتماع';

  @override
  String get aiReview => 'مراجعة الذكاء الاصطناعي';

  @override
  String get all => 'الكل';

  @override
  String get allCommits => 'جميع الإيداعات';

  @override
  String get allSources => 'جميع المصادر';

  @override
  String get allow => 'السماح';

  @override
  String get apiKeys => 'مفاتيح API';

  @override
  String get appFont => 'خط التطبيق';

  @override
  String get appLogLevelDebugDescription => 'يضيف تتبّعات مفصّلة - للتطوير.';

  @override
  String get appLogLevelDebugLabel => 'تصحيح';

  @override
  String get appLogLevelErrorDescription =>
      'الأخطاء والاستثناءات غير المتوقعة فقط.';

  @override
  String get appLogLevelErrorLabel => 'خطأ';

  @override
  String get appLogLevelInfoDescription => 'يضيف رسائل دورة الحياة والحالة.';

  @override
  String get appLogLevelInfoLabel => 'معلومات';

  @override
  String get appLogLevelNoneDescription => 'بدون أي إخراج إلى وحدة التحكم.';

  @override
  String get appLogLevelNoneLabel => 'بلا';

  @override
  String get appLogLevelVerboseDescription =>
      'كل شيء. صاخب للغاية - استخدمه للتصحيح فقط.';

  @override
  String get appLogLevelVerboseLabel => 'مفصّل';

  @override
  String get appLogLevelWarningDescription =>
      'يضيف التحذيرات والمشكلات القابلة للاسترداد.';

  @override
  String get appLogLevelWarningLabel => 'تحذير';

  @override
  String get appearanceLanguage => 'المظهر واللغة';

  @override
  String get apply => 'تطبيق';

  @override
  String get approve => 'موافقة';

  @override
  String get quickApprovePullRequest => 'الموافقة على طلب السحب هذا';

  @override
  String get githubBotAccount => 'روبوت';

  @override
  String get agentApprovalRequired => 'الموافقة مطلوبة';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر آخر في الانتظار',
      many: '$count عنصرًا آخر في الانتظار',
      few: '$count عناصر أخرى في الانتظار',
      two: 'عنصران آخران في الانتظار',
      one: 'عنصر واحد آخر في الانتظار',
      zero: 'لا مزيد في الانتظار',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'تمت الموافقة';

  @override
  String get articleNoun => 'مقالة';

  @override
  String get articlesSubscribed => 'مقالات من الموجزات التي اشتركت فيها.';

  @override
  String get askAi => 'اسأل الذكاء الاصطناعي';

  @override
  String get askAiReviewDescription =>
      'اطلب من الذكاء الاصطناعي مراجعة هذا الـ PR';

  @override
  String get assignees => 'المُسند إليهم';

  @override
  String get attachImage => 'إرفاق صورة';

  @override
  String get audioInput => 'إدخال الصوت';

  @override
  String get audioOutput => 'إخراج الصوت';

  @override
  String get authenticationToken => 'رمز وصول المصادقة';

  @override
  String get autoRecommended => 'تلقائي (موصى به)';

  @override
  String get available => 'متاح';

  @override
  String get back => 'رجوع';

  @override
  String get backLabel => 'رجوع';

  @override
  String get backend => 'الخلفية';

  @override
  String get blockAdsTrackers =>
      'حظر الإعلانات والمتتبعات ولافتات ملفات تعريف الارتباط';

  @override
  String get blocking => 'الحظر';

  @override
  String get bookmarkLabel => 'إشارة مرجعية';

  @override
  String get briefDescription => 'وصف موجز';

  @override
  String get bugLabel => 'خلل';

  @override
  String get bundledDefaultsNeverUpdated =>
      'الإعدادات الافتراضية المضمّنة — لا تُحدَّث أبدًا';

  @override
  String get cancel => 'إلغاء';

  @override
  String get cancelEdit => 'إلغاء التحرير';

  @override
  String get categoryNavigation => 'التنقل';

  @override
  String get change => 'تغيير';

  @override
  String get changesRequested => 'طُلبت تغييرات';

  @override
  String get spacesMentionSection => 'المساحات';

  @override
  String get checkForUpdates => 'التحقق من التحديثات';

  @override
  String get checking => 'جارٍ التحقق';

  @override
  String get checkingEllipsis => 'جارٍ التحقق…';

  @override
  String get chooseAppFont => 'اختيار خط التطبيق';

  @override
  String get chooseCodeFont => 'اختيار خط التعليمات البرمجية';

  @override
  String get clear => 'مسح';

  @override
  String get clickToRetry => 'انقر لإعادة المحاولة';

  @override
  String get close => 'إغلاق';

  @override
  String get closeEsc => 'إغلاق (Esc)';

  @override
  String get closeReader => 'إغلاق القارئ';

  @override
  String get closed => 'مغلق';

  @override
  String get codeFont => 'خط التعليمات البرمجية';

  @override
  String get codeFontLigatures => 'حروف الربط في خط التعليمات البرمجية';

  @override
  String get codeFontLigaturesDescription =>
      'عرض حروف الربط البرمجية (=>, !=, ->) كمحارف مدمجة في التعليمات البرمجية والفروق';

  @override
  String get markdownTabSize => 'حجم مسافة Tab';

  @override
  String get markdownTabSizeDescription =>
      'عدد المسافات التي يُزيحها مفتاح Tab عند كتابة Markdown';

  @override
  String get collapse => 'طي';

  @override
  String get commandPalette => 'لوحة الأوامر';

  @override
  String get commandPaletteOrgMembers => 'أعضاء المؤسسة';

  @override
  String get commandPaletteBrowseTeam => 'تصفّح الفريق';

  @override
  String get commandPaletteBrowseTeamDesc => 'عرض جميع أعضاء المؤسسة';

  @override
  String get compactDone => 'تم ضغط المحادثة. طُوي السجل الأقدم في ملخص.';

  @override
  String get compactNothing =>
      'لا يوجد ما يمكن ضغطه بعد. المحادثة لا تزال قصيرة.';

  @override
  String get compactBusy =>
      'لا يزال أحد الوكلاء يعمل. نفّذ الضغط عند انتهاء الدور.';

  @override
  String get compactUnavailable => 'الضغط غير متاح على هذا الخادم.';

  @override
  String get commandsMentionSection => 'الأوامر';

  @override
  String get comment => 'تعليق';

  @override
  String get commentOnThisFile => 'التعليق على هذا الملف';

  @override
  String get commented => 'تم التعليق';

  @override
  String get commits => 'الإيداعات';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'عرض أحدث $loaded من أصل $total من الإيداعات';
  }

  @override
  String get prCloneProgressCloningTitle => 'جارٍ استنساخ المستودع';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'يغيّر هذا الـ PR $fileCount من الملفات، وهو ما يتجاوز حد GitHub API. جارٍ استنساخ المستودع محليًا…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'يتجاوز هذا الـ PR حد الملفات في GitHub API. جارٍ استنساخ المستودع محليًا…';

  @override
  String get prCloneProgressFetchingTitle => 'جارٍ جلب مراجع الـ PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'جارٍ جلب الفرع الأساسي ومرجع رأس الـ PR…';

  @override
  String get prCloneProgressComputingTitle => 'جارٍ حساب الفرق';

  @override
  String get prCloneProgressComputingSubtitle =>
      'جارٍ تشغيل ⁨git diff⁩ محليًا…';

  @override
  String get prCloneProgressErrorTitle => 'فشل تحميل الفرق';

  @override
  String get prCloneProgressErrorSubtitle =>
      'حدث خطأ أثناء استنساخ المستودع أو حساب الفرق. جرّب التحديث.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'لا يزال العمل جاريًا… مضى ⁨$elapsed⁩';
  }

  @override
  String confidenceLabel(int percent) {
    return 'الثقة: $percent%';
  }

  @override
  String get configuredLabel => 'تم الضبط.';

  @override
  String get confirmedBy => 'تم التأكيد بواسطة';

  @override
  String get consensus => 'الإجماع';

  @override
  String get contentHint => 'ما الذي يجب تذكّره';

  @override
  String get contentLabel => 'المحتوى';

  @override
  String get contentMarkdown => 'المحتوى (Markdown)';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get conversationMode => 'الوضع';

  @override
  String cookieRulesCount(int count) {
    return '$count من قواعد ملفات تعريف الارتباط';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'اكتب $value للتأكيد.';
  }

  @override
  String get copied => 'تم النسخ!';

  @override
  String get copy => 'نسخ';

  @override
  String get copyAddress => 'نسخ العنوان';

  @override
  String get copyBaseBranchTooltip => 'نسخ اسم الفرع الأساسي';

  @override
  String get copyHeadBranchTooltip => 'نسخ اسم فرع الرأس';

  @override
  String couldNotListDevices(String error) {
    return 'تعذّر سرد الأجهزة: ⁨$error⁩';
  }

  @override
  String get create => 'إنشاء';

  @override
  String get createOrSelectWorkspace =>
      'أنشئ مساحة عمل أو حدد واحدة قبل إضافة المستودعات.';

  @override
  String get createPullRequest => 'إنشاء طلب سحب';

  @override
  String get createdByMe => 'من إنشائي';

  @override
  String get currentParticipants => 'المشاركون الحاليون';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count يوم',
      many: 'قبل $count يومًا',
      few: 'قبل $count أيام',
      two: 'قبل يومين',
      one: 'قبل يوم واحد',
      zero: 'قبل $count يوم',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'إلغاء التفعيل';

  @override
  String get delete => 'حذف';

  @override
  String get deleteSpace => 'حذف المساحة';

  @override
  String deleteConfirmName(String name) {
    return 'هل تريد حذف \"$name\"؟';
  }

  @override
  String get deleteFact => 'حذف الحقيقة';

  @override
  String get deleteFeedBody =>
      'يزيل هذا الموجز وجميع مقالاته المخزّنة مؤقتًا. ستُزال أيضًا المقالات المحفوظة بإشارة مرجعية من هذا الموجز.';

  @override
  String deleteFeedConfirm(String name) {
    return 'هل تريد حذف \"$name\"؟';
  }

  @override
  String get deletePolicy => 'حذف السياسة';

  @override
  String get deletePolicyConfirm =>
      'هل تريد حذف هذه السياسة؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'هل تريد حذف \"$topic\"؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get deleteWorkspace => 'حذف مساحة العمل';

  @override
  String get deny => 'رفض';

  @override
  String get detailsLabel => 'التفاصيل';

  @override
  String get descriptionLabel => 'الوصف';

  @override
  String detectedBackend(String label) {
    return 'تم الاكتشاف: $label';
  }

  @override
  String get detectedRunners => 'المشغّلات المكتشفة';

  @override
  String get detectingInputDevices => 'جارٍ اكتشاف أجهزة الإدخال…';

  @override
  String detectionFailed(String error) {
    return 'فشل الاكتشاف: ⁨$error⁩';
  }

  @override
  String get disabled => 'معطّل';

  @override
  String get discover => 'استكشاف';

  @override
  String get dismissed => 'تم التجاهل';

  @override
  String get domainHint => 'مثال: api-performance';

  @override
  String get domainLabel => 'النطاق';

  @override
  String get download => 'تنزيل';

  @override
  String get downloadingLabel => 'جارٍ التنزيل';

  @override
  String downloadingModel(int pct) {
    return 'جارٍ تنزيل النموذج… $pct%';
  }

  @override
  String get draft => 'مسودة';

  @override
  String get draftLabel => 'مسودة';

  @override
  String get edit => 'تحرير';

  @override
  String get edited => 'معدّل';

  @override
  String get editMessage => 'تحرير الرسالة';

  @override
  String get revertToThere => 'التراجع إلى هناك';

  @override
  String get sendAsNewMessage => 'إرسال كرسالة جديدة';

  @override
  String get editMessageChoiceBody =>
      'يؤدي التراجع إلى إخفاء الرسائل بعد هذه الرسالة وإعادة ملفات الوكيل. يمكنك التراجع عن ذلك. الإرسال كرسالة جديدة يُبقي المحادثة كما هي.';

  @override
  String get deleteMessage => 'حذف الرسالة';

  @override
  String get deleteMessageConfirm =>
      'هل تريد حذف هذه الرسالة؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get messageDeleted => 'تم حذف الرسالة';

  @override
  String get searchInConversation => 'البحث في المحادثة';

  @override
  String get searchMessagesHint => 'البحث في الرسائل…';

  @override
  String get noMessagesFound => 'لم يُعثر على رسائل';

  @override
  String get editFact => 'تحرير الحقيقة';

  @override
  String get editPolicy => 'تحرير السياسة';

  @override
  String get editSuggestedCodeHint => 'حرّر التعليمات البرمجية المقترحة…';

  @override
  String get editSuggestion => 'تحرير الاقتراح';

  @override
  String get egArchitect => 'مثال: architect';

  @override
  String get egControlCenter => 'مثال: control-center';

  @override
  String get egPlatform => 'مثال: Platform';

  @override
  String get egSamuelAlev => 'مثال: SamuelAlev';

  @override
  String get egTheVerge => 'مثال: The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'فشل التثبيت: ⁨$error⁩';
  }

  @override
  String get embeddingInstalled =>
      'تم تثبيت نموذج التضمين المحلي. البحث الهجين ممكّن.';

  @override
  String get embeddingModel => 'نموذج التضمين (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'غير مثبّت. يقتصر البحث على الكلمات المفتاحية حتى يتم التمكين.';

  @override
  String get embeddingRedownloadBody =>
      'ستُحذف ملفات النموذج الحالية ويُعاد تنزيلها. لن يتوفر البحث الدلالي حتى يكتمل التنزيل.';

  @override
  String get embeddingRemoveBody =>
      'سيُعطَّل البحث الدلالي حتى تعيد التثبيت. يمكنك إعادة التثبيت في أي وقت.';

  @override
  String get speakerDiarization => 'تمييز المتحدثين';

  @override
  String get diarizationModel => 'نموذج تمييز المتحدثين';

  @override
  String get diarizationInstalled =>
      'مثبّت — يسمّي كل متحدث في نصوص الاجتماعات';

  @override
  String get diarizationNotInstalled =>
      'غير مثبّت — لن يُفصل بين المتحدثين في الاجتماعات';

  @override
  String diarizationInstallFailed(String error) {
    return 'فشل التثبيت: ⁨$error⁩';
  }

  @override
  String get redownloadDiarizationModel => 'إعادة تنزيل نموذج تمييز المتحدثين';

  @override
  String get diarizationRedownloadBody =>
      'يزيل هذا نماذج تمييز المتحدثين الحالية ويعيد تنزيلها.';

  @override
  String get removeDiarizationModel => 'إزالة نموذج تمييز المتحدثين';

  @override
  String get diarizationRemoveBody =>
      'يحذف هذا نماذج تمييز المتحدثين الموجودة على الجهاز. لن تتأثر نصوص الاجتماعات المنتجة سابقًا.';

  @override
  String get enableNotifications => 'تمكين الإشعارات';

  @override
  String get enableSandboxing => 'تمكين البيئة المعزولة';

  @override
  String get enabled => 'ممكّن';

  @override
  String errorWithDetail(String error) {
    return 'خطأ: ⁨$error⁩';
  }

  @override
  String get expand => 'توسيع';

  @override
  String extractingModel(int pct) {
    return 'جارٍ استخراج النموذج… $pct%';
  }

  @override
  String get fact => 'حقيقة';

  @override
  String factCount(int count) {
    return '$count حقيقة';
  }

  @override
  String factCountPlural(int count) {
    return '$count حقائق';
  }

  @override
  String get facts => 'الحقائق';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount من الحقائق · $policyCount من السياسات';
  }

  @override
  String get failed => 'فشل';

  @override
  String get failedToLoad => 'فشل التحميل';

  @override
  String failedToLoadFeeds(String error) {
    return 'فشل تحميل الموجزات: ⁨$error⁩';
  }

  @override
  String get failedToLoadGifs => 'فشل تحميل صور GIF';

  @override
  String failedToLoadLogs(String error) {
    return 'فشل تحميل السجلات: ⁨$error⁩';
  }

  @override
  String get failedToLoadRepos => 'فشل تحميل المستودعات';

  @override
  String get failedToLoadWorkspaces => 'فشل تحميل مساحات العمل';

  @override
  String failedToStartAiReview(String error) {
    return 'فشل بدء مراجعة الذكاء الاصطناعي: ⁨$error⁩';
  }

  @override
  String get failedToStartMicTest => 'فشل بدء اختبار الميكروفون.';

  @override
  String failedToSubmitReview(String error) {
    return 'فشل إرسال المراجعة: ⁨$error⁩';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'فشل رفع ⁨$name⁩: ⁨$error⁩';
  }

  @override
  String failedWithError(String error) {
    return 'فشل: ⁨$error⁩';
  }

  @override
  String get failure => 'فشل';

  @override
  String get feedAlreadyExists => 'يوجد موجز بعنوان URL هذا بالفعل.';

  @override
  String get feedUrlExample => 'مثال: https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'عنوان URL للموجز';

  @override
  String feedsCount(int count) {
    return 'الموجزات ($count)';
  }

  @override
  String get filesChanged => 'الملفات المتغيّرة';

  @override
  String filesCount(int count) {
    return '$count من الملفات';
  }

  @override
  String get filesMentionSection => 'الملفات';

  @override
  String get filterFilesHint => 'تصفية الملفات…';

  @override
  String get filterLists => 'قوائم التصفية';

  @override
  String get filterSkillsPlaceholder => 'تصفية المهارات…';

  @override
  String get finish => 'إنهاء';

  @override
  String get fix => 'إصلاح';

  @override
  String get forward => 'للأمام';

  @override
  String get general => 'عام';

  @override
  String get githubLink => 'رابط GitHub';

  @override
  String get claudeStatusFetchFailed => 'تعذّر الوصول إلى status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'فتح status.claude.com';

  @override
  String get githubStatusFetchFailed => 'تعذّر الوصول إلى githubstatus.com';

  @override
  String get githubDegradedTitle => 'يبلّغ GitHub عن مشكلات';

  @override
  String githubDegradedStatusLine(String status) {
    return 'حالة GitHub: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'حالة GitHub: $status. قد تكون بيانات طلبات السحب قديمة أو غير مكتملة حتى يتعافى.';
  }

  @override
  String get githubStatusOpenInBrowser => 'فتح githubstatus.com';

  @override
  String get githubStatusRefresh => 'تحديث';

  @override
  String githubStatusUpdated(String time) {
    return 'تم التحديث $time';
  }

  @override
  String get kimiStatusFetchFailed => 'تعذّر الوصول إلى status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'فتح status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed => 'تعذّر الوصول إلى status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'فتح status.openai.com';

  @override
  String get serviceStatusMaintenance => 'صيانة';

  @override
  String get serviceStatusMajorIssues => 'مشكلات كبيرة';

  @override
  String get serviceStatusMinorIssues => 'مشكلات طفيفة';

  @override
  String get serviceStatusOperational => 'يعمل بشكل طبيعي';

  @override
  String get serviceStatusOutage => 'انقطاع';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'حالة الخدمات';

  @override
  String get serviceStatusUnknown => 'غير معروفة';

  @override
  String lastChecked(String time) {
    return 'تم الفحص $time';
  }

  @override
  String get lastCheckedRecently => 'تم الفحص مؤخرًا';

  @override
  String get giveYourWorkAHome => 'امنح عملك موطنًا.';

  @override
  String get goBack => 'الرجوع';

  @override
  String get goForward => 'التقدّم';

  @override
  String get googleFonts => 'خطوط Google';

  @override
  String get high => 'مرتفع';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count ساعة',
      many: 'قبل $count ساعة',
      few: 'قبل $count ساعات',
      two: 'قبل ساعتين',
      one: 'قبل ساعة واحدة',
      zero: 'قبل $count ساعة',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'الآن';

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
    return '$count ي';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count ش';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count سنة';
  }

  @override
  String get images => 'الصور';

  @override
  String get inactive => 'غير نشطة';

  @override
  String get install => 'تثبيت';

  @override
  String installedVersion(String version) {
    return 'الإصدار المثبّت ⁨$version⁩';
  }

  @override
  String get invite => 'دعوة';

  @override
  String get isolateAgentExecution => 'عزل تنفيذ الوكلاء.';

  @override
  String get justNow => 'الآن';

  @override
  String get keepSandboxing => 'الإبقاء على البيئة المعزولة';

  @override
  String get keybindingAddRepository => 'إضافة مستودع';

  @override
  String get keybindingCommandPalette => 'لوحة الأوامر';

  @override
  String get keybindingFocusSearch => 'التركيز على البحث';

  @override
  String get keybindingNewWorkspace => 'مساحة عمل جديدة';

  @override
  String get keybindingNextArticle => 'المقال التالي';

  @override
  String get keybindingNextSpace => 'المساحة التالية';

  @override
  String get keybindingNextWorkspace => 'مساحة العمل التالية';

  @override
  String get keybindingOpenArticle => 'فتح المقال';

  @override
  String get keybindingOpenPr => 'فتح PR';

  @override
  String get keybindingOpenSettings => 'فتح الإعدادات';

  @override
  String get keybindingOpenWorkspace => 'فتح مساحة العمل';

  @override
  String get keybindingPreviousArticle => 'المقال السابق';

  @override
  String get keybindingPreviousSpace => 'المساحة السابقة';

  @override
  String get keybindingPreviousWorkspace => 'مساحة العمل السابقة';

  @override
  String get keybindingRefresh => 'تحديث';

  @override
  String get keybindingSendMessage => 'إرسال رسالة';

  @override
  String get keybindingToggleBookmark => 'تبديل الإشارة المرجعية';

  @override
  String get keybindingToggleTheme => 'تبديل السمة';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'تبديل مبدّل مساحات العمل';

  @override
  String get keybindingWorkspace1 => 'مساحة العمل 1';

  @override
  String get keybindingWorkspace2 => 'مساحة العمل 2';

  @override
  String get keybindingWorkspace3 => 'مساحة العمل 3';

  @override
  String get keybindingWorkspace4 => 'مساحة العمل 4';

  @override
  String get keybindingWorkspace5 => 'مساحة العمل 5';

  @override
  String get keybindingWorkspace6 => 'مساحة العمل 6';

  @override
  String get keybindingWorkspace7 => 'مساحة العمل 7';

  @override
  String get keybindingWorkspace8 => 'مساحة العمل 8';

  @override
  String get keybindingWorkspace9 => 'مساحة العمل 9';

  @override
  String get killRunning => 'إنهاء العمليات الجارية';

  @override
  String get languageSystem => 'النظام';

  @override
  String get leaveACommentEllipsis => 'اكتب تعليقًا…';

  @override
  String get legendLabel => 'وسيلة الإيضاح';

  @override
  String get lessLabel => 'أقل';

  @override
  String get letsPluginTools => 'لنوصّل أدواتك.';

  @override
  String get level => 'المستوى';

  @override
  String get loadingModels => 'جارٍ تحميل النماذج…';

  @override
  String get logLevel => 'مستوى السجل';

  @override
  String get logs => 'السجلات';

  @override
  String get low => 'منخفض';

  @override
  String get maintenance => 'الصيانة';

  @override
  String get manageParticipants => 'إدارة المشاركين';

  @override
  String get manageWorkspaces => 'إدارة مساحات العمل';

  @override
  String get reorderWorkspace => 'إعادة ترتيب مساحة العمل';

  @override
  String get matchOsAppearance =>
      'طابق مظهر نظام التشغيل لديك أو اختر وضعًا ثابتًا.';

  @override
  String get mcpNotAvailableOnServer =>
      'التحكم في خادم MCP غير متوفر على الخادم المتصل.';

  @override
  String get modelManagedOnServer =>
      'يعمل هذا النموذج على مضيف الخادم وتتم إدارته هناك.';

  @override
  String get mcpServer => 'خادم MCP';

  @override
  String get medium => 'متوسط';

  @override
  String get memoryDataHint => 'ستظهر الحقائق والسياسات هنا أثناء عمل الوكلاء.';

  @override
  String get merge => 'دمج';

  @override
  String get merged => 'تم الدمج';

  @override
  String get messagePlaceholder => 'اكتب رسالة… (@ للإشارة، / للأوامر)';

  @override
  String get runSettingsDialogTitle => 'النموذج والجهد';

  @override
  String get runSettingsSearchHint => 'البحث عن النماذج';

  @override
  String get runSettingsUseDefault => 'استخدام الافتراضي لمساحة العمل';

  @override
  String get runSettingsNoDefault => 'لم يُحدَّد نموذج افتراضي لمساحة العمل';

  @override
  String get runSettingsNoModels =>
      'لا توجد نماذج متاحة. اربط مزوّدًا في الإعدادات.';

  @override
  String get runSettingsEffort => 'الجهد';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'الجهد لـ$model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model، $lane';
  }

  @override
  String get runSettingsChoose => 'اختر نموذجًا';

  @override
  String get composerProviderSignInChip => 'سجّل الدخول إلى مزوّد';

  @override
  String get composerProviderMissingChip => 'لا يوجد نموذج متاح';

  @override
  String get composerProviderNoticeOwner =>
      'لا يمكن تشغيل أي نموذج في مساحة العمل هذه بعد. سجّل الدخول إلى مزوّد نماذج للدردشة مع وكيل.';

  @override
  String get composerProviderNoticeMember =>
      'لا يمكن تشغيل أي نموذج في مساحة العمل هذه بعد. اطلب من مالك الخادم تسجيل الدخول إلى مزوّد نماذج حتى تتمكن من الدردشة مع وكيل.';

  @override
  String get composerProviderNoticeAction => 'فتح المزوّدين';

  @override
  String get composerProviderSendBlocked =>
      'لا يمكن تشغيل أي نموذج في مساحة العمل هذه';

  @override
  String get composerModelsUnknownNotice =>
      'تعذّر قراءة قائمة النماذج التي يمكن لمساحة العمل هذه تشغيلها. ما زال بإمكانك إرسال رسالة.';

  @override
  String get composerProviderCheckAgain => 'تحقّق مرة أخرى';

  @override
  String get runSettingsModelsUnreadable =>
      'تعذّرت قراءة مزوّدي النماذج الآن، فلا يمكن عرض أي نموذج. حاول مرة أخرى.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'تعذّرت قراءة نماذج $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'النموذج: $model. تغيير النموذج والجهد';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'النموذج: $model، الجهد: $effort. تغيير النموذج والجهد';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (الافتراضي لمساحة العمل)';
  }

  @override
  String get refusalConversationArchived =>
      'هذه المحادثة مؤرشفة. ألغِ أرشفتها لبدء وكيلها من جديد.';

  @override
  String get refusalSpaceArchived =>
      'هذه المساحة مؤرشفة. ألغِ أرشفتها لبدء وكلائها من جديد.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'أصبح هذا النموذج الافتراضي لمساحة العمل. غيّره من الإعدادات → مساحة العمل → النماذج.';

  @override
  String get childStateHeld => 'محتجز';

  @override
  String get childStateWaiting => 'في الانتظار';

  @override
  String get runSettingsMissing => 'اختر نموذجًا لهذه المحادثة أولًا';

  @override
  String get refusalAgentDepthExceeded =>
      'لا يمكن لمحادثة فرعية بهذا العمق أن تبدأ محادثة أخرى.';

  @override
  String get refusalAgentRosterFull =>
      'وصلت هذه المحادثة إلى أقصى عدد من المحادثات الفرعية. أغلق واحدة أولاً.';

  @override
  String get refusalAgentMessageTooLong =>
      'هذه الرسالة طويلة جداً لإرسالها إلى وكيل.';

  @override
  String get refusalAgentRateLimited =>
      'رسائل كثيرة إلى هذا الوكيل في وقت واحد. انتظر لحظة وحاول مرة أخرى.';

  @override
  String get refusalAgentReplyCycle =>
      'هذان الوكيلان ينتظر أحدهما الآخر بالفعل.';

  @override
  String get refusalAgentBadReply => 'هذه الإجابة لا تطابق سؤالاً مفتوحاً.';

  @override
  String get refusalAgentQuestionAnswered => 'لهذا السؤال إجابة بالفعل.';

  @override
  String get refusalAgentTitleTaken =>
      'توجد محادثة فرعية أخرى هنا بهذا العنوان بالفعل.';

  @override
  String get refusalAgentTitleInvalid =>
      'يجب أن يكون عنوان المحادثة الفرعية بين حرف واحد و80 حرفاً، ولا يمكن أن يكون «parent» أو «all» أو «you».';

  @override
  String get refusalAgentUnknownTitle =>
      'لا توجد محادثة فرعية هنا بهذا العنوان.';

  @override
  String get refusalAgentChildClosed =>
      'هذه المحادثة الفرعية مغلقة ولا تقبل رسائل أخرى.';

  @override
  String get refusalConversationNotChild =>
      'لا يمكن إيقاف أو إغلاق إلا محادثة فرعية بهذه الطريقة.';

  @override
  String get refusalConversationChildMode =>
      'لا يمكن تغيير وضع المحادثة الفرعية.';

  @override
  String get refusalConversationChildTarget =>
      'لا يمكن استخدام محادثة فرعية هنا. اختر المحادثة التي تتبعها.';

  @override
  String get refusalConversationChildArchive =>
      'تُؤرشَف المحادثة الفرعية مع المحادثة التي تتبعها. أغلقها بدلاً من ذلك.';

  @override
  String get refusalPlanAlreadyDecided =>
      'تمت الموافقة على هذه الخطة أو رفضها أو استبدالها بالفعل.';

  @override
  String get refusalPipelineRunNotYours =>
      'لا يمكن تغييره إلا الشخص الذي يعمل هذا التشغيل باسمه.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'يجب أن يكون السقف الجديد أعلى من السقف الحالي والمبلغ المنفق، وألا يتجاوز $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'رفع شخص ما السقف قبلك. تحقق من السقف الجديد وحاول مرة أخرى.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'يحتفظ الخادم بهذا الإعداد؛ لا يمكن تغييره هنا.';

  @override
  String get refusalAgentTurnCeiling =>
      'أرسلت هذه المحادثة ومحادثاتها الفرعية أقصى عدد من الرسائل تسمح به الدورة الواحدة. حاول مرة أخرى بعد بدء الدورة التالية للمحادثة الرئيسية.';

  @override
  String get refusalAgentBusBusy =>
      'هذه المحادثة ومحادثاتها الفرعية مشغولة. حاول مرة أخرى بعد لحظة.';

  @override
  String get refusalRunSettingsUnavailable =>
      'لم تعد مساحة العمل قادرة على تشغيل هذا النموذج. اختر نموذجاً آخر وحاول مرة أخرى.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'لا يمكن تشغيل النموذج الافتراضي لمساحة العمل على هذا الخادم. اختر نموذجًا لهذه المحادثة، أو غيّر الافتراضي في الإعدادات → مساحة العمل → النماذج.';

  @override
  String get refusalModelOverrideInvalid =>
      'هذا النموذج غير معروف لدى هذا الخادم. اختر نموذجاً من القائمة.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'هذه الميزانية غير صالحة. تحقق من الحد الشهري وعتبة التنبيه.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'لا تستطيع مساحة العمل تشغيل نموذج المدقق هذا. اختر مدققاً آخر.';

  @override
  String get refusalConversationChildFork =>
      'لا يمكن تفريع محادثة فرعية. فرّع محادثتها الرئيسية بدلاً من ذلك.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'لا يمكن الرد على هذا الطلب إلا من الشخص الذي يعمل الوكيل لصالحه، أو من مسؤول مساحة العمل.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'هذا النوع من الإجراءات يسأل دائماً. لا يمكن لقاعدة أن تسمح به.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap هو أعلى سقف يمكن أن يصل إليه التشغيل.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'بدأ العمل على هذه التذكرة بالذكاء الاصطناعي بالفعل.';

  @override
  String get refusalTicketClosed =>
      'لا يمكن بدء العمل على تذكرة مغلقة بالذكاء الاصطناعي.';

  @override
  String get refusalTicketSpaceMissing =>
      'لا توجد مساحة لبدء محادثة فيها لهذه التذكرة.';

  @override
  String get navConversations => 'المساحات';

  @override
  String get microphonePermissionDenied => 'تم رفض إذن الميكروفون.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count دقيقة',
      many: 'منذ $count دقيقة',
      few: 'منذ $count دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة واحدة',
      zero: 'منذ أقل من دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'النموذج';

  @override
  String get modified => 'معدَّل';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count شهر',
      many: 'منذ $count شهرًا',
      few: 'منذ $count أشهر',
      two: 'منذ شهرين',
      one: 'منذ شهر واحد',
      zero: 'منذ أقل من شهر',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'المزيد';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'الاسم';

  @override
  String get nameAndUrlRequired => 'الاسم وعنوان URL مطلوبان';

  @override
  String get nameLabel => 'الاسم';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'البيئة المعزولة الأصلية متوفرة على ⁨$platform⁩.';
  }

  @override
  String get nativeSandboxNeedsInstall => 'يلزم تثبيت البيئة المعزولة الأصلية';

  @override
  String get navObservability => 'قابلية الملاحظة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get exitSettings => 'الخروج من الإعدادات';

  @override
  String networkBlockCount(int count) {
    return '$count من عمليات حظر الشبكة';
  }

  @override
  String get neutral => 'محايد';

  @override
  String get newCommitsPushed =>
      'تم دفع إيداعات جديدة — انقر لإعادة تحميل الفرق';

  @override
  String get newsfeed => 'موجز الأخبار';

  @override
  String get newsfeedLabel => 'موجز الأخبار';

  @override
  String get newsfeedSettingsDescription =>
      'إدارة الموجزات المشترك فيها وتفضيلات القراءة.';

  @override
  String get newsfeedSettingsTitle => 'إعدادات موجز الأخبار';

  @override
  String get nextMatch => 'التطابق التالي (↵)';

  @override
  String get noActiveWorkspace => 'لا توجد مساحة عمل نشطة أو مستودع محدد.';

  @override
  String get noActiveWorkspaceCreate => 'لا توجد مساحة عمل نشطة';

  @override
  String get noActiveWorkspaceGithub =>
      'لا توجد مساحة عمل نشطة تحتوي على مستودع GitHub.';

  @override
  String get noArticlesYet => 'لا توجد مقالات بعد';

  @override
  String get noArticlesYetBody => 'ستظهر مقالات موجزاتك هنا.';

  @override
  String get noExecutionLogsYet => 'لا توجد سجلات تنفيذ بعد';

  @override
  String get noFacts => 'لا توجد حقائق بعد';

  @override
  String get noFeedsYet => 'لا توجد موجزات بعد';

  @override
  String get noFileAnchor => 'لا توجد نقطة ربط بالملف — يتعذر نشر تعليق مضمّن.';

  @override
  String get noFileChangesInScope => 'لا توجد تغييرات ملفات في هذا النطاق';

  @override
  String get noGifsFound => 'لم يتم العثور على صور GIF';

  @override
  String get noInputDevicesDetected =>
      'لم يتم اكتشاف أجهزة إدخال — سيُستخدم الإعداد الافتراضي للنظام.';

  @override
  String get noMatchingFiles => 'لا توجد ملفات مطابقة';

  @override
  String get noMatchingGoogleFonts => 'لا توجد خطوط Google مطابقة.';

  @override
  String get noMemoryData => 'لا توجد بيانات ذاكرة بعد';

  @override
  String get noMessagesYet => 'لا توجد رسائل بعد';

  @override
  String get noOpenPullRequests => 'لا توجد طلبات سحب مفتوحة';

  @override
  String get noPolicies => 'لا توجد سياسات بعد';

  @override
  String get noReposInWorkspaceYet => 'لا توجد مستودعات في مساحة العمل هذه بعد';

  @override
  String get noRunnersDetected =>
      'لم يتم اكتشاف أي مشغّلات بعد. حدِّث لإجراء الفحص مرة أخرى.';

  @override
  String get noSavedArticles => 'لا توجد مقالات محفوظة';

  @override
  String get noSavedArticlesBody => 'ستظهر المقالات التي تحفظها هنا.';

  @override
  String get noSystemFonts => 'لم يتم اكتشاف خطوط نظام.';

  @override
  String get noWorkingMemory => 'لا توجد ملاحظات ذاكرة عمل بعد.';

  @override
  String get notAvailable => 'غير متوفر';

  @override
  String get notConfiguredLabel => 'غير مكوّن.';

  @override
  String get notFoundLabel => 'غير موجود';

  @override
  String get notes => 'ملاحظات';

  @override
  String get notificationAgentFinished => 'انتهى الوكيل';

  @override
  String get notificationPrMentioned => 'تمت الإشارة إليك في طلب سحب';

  @override
  String get notificationNewMessages => 'رسائل جديدة';

  @override
  String get notificationPrMerged => 'تم دمج PR';

  @override
  String get notificationPrPublished => 'تم نشر PR';

  @override
  String get notificationReviewRequested => 'تم طلب مراجعة';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get notifyAgentRunCompleted => 'الإشعار عندما يُكمل وكيل تشغيلًا.';

  @override
  String get notifyPrMentioned => 'الإشعار عند الإشارة إليك في طلب سحب.';

  @override
  String get notifyNewMessages => 'الإشعار عند الإشارة إليك في مساحة.';

  @override
  String get notifyPrMerged => 'الإشعار عند دمج طلب سحب.';

  @override
  String get notifyPrPublished => 'الإشعار عندما ينشر وكيل طلب سحب.';

  @override
  String get notifyReviewRequested => 'الإشعار عند طلب مراجعتك على طلب سحب.';

  @override
  String get notificationReviewStale => 'المراجعة لم تعد محدّثة';

  @override
  String get notifyReviewStale =>
      'عند وصول إيداعات جديدة إلى طلب سحب سبق أن راجعته';

  @override
  String get notificationPrMergeReadiness => 'جاهز للدمج';

  @override
  String get notifyPrMergeReadiness =>
      'الإشعار عندما يصبح طلب سحب أنشأته قابلًا للدمج أو يتوقف عن ذلك.';

  @override
  String get notificationPrReviewDecision => 'قرارات المراجعة';

  @override
  String get notifyPrReviewDecision =>
      'الإشعار عندما يوافق مراجع أو يطلب تغييرات أو تُلغى موافقته.';

  @override
  String get notificationPrChecksStatus => 'الفحوصات';

  @override
  String get notifyPrChecksStatus =>
      'الإشعار عند فشل CI على طلب سحب أنشأته، وعند تعافيه.';

  @override
  String get notificationPrThreadActivity => 'سلاسل المراجعة';

  @override
  String get notifyPrThreadActivity =>
      'الإشعار عندما يرد شخص ما في سلسلة تشارك فيها أو يقوم بحلها.';

  @override
  String get notificationPrReminder => 'تذكيرات طلبات السحب';

  @override
  String get notifyPrReminder =>
      'الإشعار عندما يحين موعد تذكير ضبطته على طلب سحب.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'تذكير: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'جاهز للدمج';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle لديه كل ما يلزم.';
  }

  @override
  String get notificationPrMergeBlocked => 'لم يعد قابلًا للدمج';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle يتعارض مع الفرع الأساسي.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle متأخر عن الفرع الأساسي.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle في انتظار مراجعة مطلوبة.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'طلب أحد المراجعين تغييرات على $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'الفحوصات تفشل على $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return 'لم يعد بالإمكان دمج $prTitle.';
  }

  @override
  String get notificationPrApproved => 'تمت الموافقة على طلب السحب';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return 'وافق ⁨$login⁩ على $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return 'تمت الموافقة على $prTitle';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مراجع لم يردوا بعد',
      many: '$count مراجعًا لم يردوا بعد',
      few: '$count مراجعين لم يردوا بعد',
      two: 'مراجعان لم يردا بعد',
      one: 'مراجع واحد لم يرد بعد',
      zero: 'لم يتبق أي مراجع',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'طُلبت تغييرات';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return 'طلب ⁨$login⁩ تغييرات على $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'طُلبت تغييرات على $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'تم إلغاء الموافقة';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle يحتاج إلى مراجعة مرة أخرى.';
  }

  @override
  String get notificationPrChecksFailed => 'فشلت الفحوصات';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return 'فشل ⁨$checkName⁩ على $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'الفحوصات تفشل على $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'الفحوصات تنجح';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return 'اجتاز $prTitle الفحوصات من جديد.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return 'أشار ⁨$login⁩ إليك في $location';
  }

  @override
  String get notificationPrThreadReplied => 'رد جديد';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return 'رد ⁨$login⁩ في $location';
  }

  @override
  String get notificationPrThreadResolved => 'تم حل السلسلة';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'تم حل سلسلتك في $location.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'تم حل سلسلتك في $location ضمن طلب السحب $pullRequest.';
  }

  @override
  String get notificationGroupAgents => 'الوكلاء';

  @override
  String get notificationGroupPullRequests => 'طلبات السحب';

  @override
  String get notificationGroupMessages => 'الرسائل';

  @override
  String get notificationGroupTickets => 'التذاكر';

  @override
  String get notificationGroupCalendar => 'التقويم';

  @override
  String get notificationGroupMachines => 'الآلات';

  @override
  String get notificationSectionSound => 'الصوت';

  @override
  String get notificationSectionSchedule => 'الجدولة';

  @override
  String get notificationSectionEvents => 'الأحداث';

  @override
  String get notificationsMutedRepos => 'المستودعات المكتومة';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مستودع مكتوم',
      many: '$count مستودعًا مكتومًا',
      few: '$count مستودعات مكتومة',
      two: 'مستودعان مكتومان',
      one: 'مستودع واحد مكتوم',
      zero: 'لا توجد مستودعات مكتومة',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'كتم هذا المستودع';

  @override
  String get onboardingLinuxDescription =>
      'يمكن لـ Control Center استخدام حاويات Linux لعزل تنفيذ الوكلاء.';

  @override
  String get onboardingMacosDescription =>
      'يستخدم Control Center البيئة المعزولة الأصلية على macOS لعزل تنفيذ الوكلاء.';

  @override
  String get onboardingUnsupportedDescription =>
      'البيئة المعزولة غير متوفرة على هذا النظام الأساسي. سيعمل تنفيذ الوكلاء دون عزل.';

  @override
  String get openArticlesInApp => 'فتح المقالات داخل التطبيق';

  @override
  String get openInBrowser => 'فتح في المتصفح';

  @override
  String get openedInYourBrowser => 'فُتح في متصفحك.';

  @override
  String get openLabel => 'فتح';

  @override
  String get openOnGithub => 'فتح على GitHub';

  @override
  String get openStatus => 'مفتوح';

  @override
  String get otherLabel => 'أخرى';

  @override
  String get ownerOrganization => 'المالك / المؤسسة';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'ناجح';

  @override
  String get pasteValueHere => 'الصق القيمة هنا';

  @override
  String get policies => 'السياسات';

  @override
  String get policiesHint => 'ستظهر السياسات هنا عندما يرقّي الوكلاء الحقائق.';

  @override
  String get policy => 'سياسة';

  @override
  String get popular => 'شائع';

  @override
  String get port => 'المنفذ';

  @override
  String get postingEllipsis => 'جارٍ النشر…';

  @override
  String get prCommits => 'الإيداعات';

  @override
  String get prMergedBody => 'تم دمج طلب سحب';

  @override
  String get prMoreActions => 'مزيد من الإجراءات';

  @override
  String get prMenuOpenIn => 'فتح في';

  @override
  String get prMenuCopyPrompt => 'كتعليمات';

  @override
  String get prMenuCopyNumber => 'رقم طلب السحب';

  @override
  String get prMenuCopyAppLink => 'رابط التطبيق';

  @override
  String get prMenuCopyTitleLink => 'العنوان كرابط Markdown';

  @override
  String get prMenuCopyBranch => 'اسم الفرع';

  @override
  String get prMenuCopyCheckout => 'أمر checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'رابط $forge';
  }

  @override
  String get prMenuRemindMe => 'ذكّرني';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'جرّب: $clock، $days، $weeks…';
  }

  @override
  String get prReminderInAnHour => 'بعد ساعة';

  @override
  String get prReminderInThreeHours => 'بعد 3 ساعات';

  @override
  String get prReminderTomorrow => 'غدًا';

  @override
  String get prReminderNextWeek => 'الأسبوع المقبل';

  @override
  String get prReminderNextMonth => 'بعد شهر';

  @override
  String prReminderAt(String time) {
    return 'ذكّرني $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'اكتب وقتًا مثل $clock أو $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 أيام';

  @override
  String get prReminderExampleWeeks => 'في 5 أسابيع';

  @override
  String get prReminderInputRelativeMarkers => 'في|بعد|خلال';

  @override
  String get prReminderInputMinutes => 'د|دق|دقيقة|دقيقه|دقيقتين|دقائق|دقايق';

  @override
  String get prReminderInputHours => 'س|سا|ساعة|ساعه|ساعتين|ساعات';

  @override
  String get prReminderInputDays => 'يوم|يومين|أيام|ايام|يوما';

  @override
  String get prReminderInputWeeks =>
      'أسبوع|اسبوع|أسبوعين|اسبوعين|أسابيع|اسابيع';

  @override
  String get prReminderInputMonths => 'شهر|شهرين|أشهر|اشهر';

  @override
  String get prReminderInputOne => 'واحد|واحدة|واحده';

  @override
  String get prReminderInputToday => 'اليوم';

  @override
  String get prReminderInputTomorrow => 'غدا|غد|بكرة|بكره';

  @override
  String get prReminderInputNextWeek =>
      'الأسبوع المقبل|الاسبوع المقبل|الأسبوع القادم|الاسبوع القادم';

  @override
  String get prReminderInputWeekdayLeadIns =>
      'يوم|المقبل|القادم|المقبلة|القادمة';

  @override
  String get prReminderInputAt => 'عند|الساعة|في الساعة';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'الظهر|ظهرا|منتصف النهار';

  @override
  String get prReminderInputMidnight => 'منتصف الليل';

  @override
  String get prReminderInputMorning => 'صباح|صباحا|في الصباح|الصباح';

  @override
  String get prReminderInputAfternoon => 'بعد الظهر|عصرا|العصر';

  @override
  String get prReminderInputEvening => 'مساء|مساءا|في المساء|المساء|الليلة';

  @override
  String prReminderSetFor(String time) {
    return 'التذكير مضبوط على $time';
  }

  @override
  String get prReminderCancel => 'إلغاء التذكير';

  @override
  String get prReminderCancelled => 'تم إلغاء التذكير';

  @override
  String prReminderFailed(String error) {
    return 'تعذّر حفظ التذكير: $error';
  }

  @override
  String get prTitle => 'عنوان PR';

  @override
  String get reviewCommentHint =>
      'انقر على الموافقة ببساطة، أو أضف تعليقًا أو تفاعلًا إن كنت تشعر بالحماس…';

  @override
  String get nothingToPreview => 'لا شيء للمعاينة';

  @override
  String get previousMatch => 'التطابق السابق (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'المراجعات ذات الأولوية ونظرة عامة على المستودع.';

  @override
  String get prsCreated => 'PRs المُنشأة';

  @override
  String get prsMerged => 'PRs المدموجة';

  @override
  String get publishToGithub => 'النشر على GitHub';

  @override
  String get published => 'منشور';

  @override
  String get pullRequestApproved => 'تمت الموافقة على طلب السحب';

  @override
  String get pullRequests => 'طلبات السحب';

  @override
  String get questionLabel => 'سؤال';

  @override
  String get queued => 'في قائمة الانتظار';

  @override
  String get react => 'تفاعل';

  @override
  String get readerPreferences => 'تفضيلات القراءة';

  @override
  String get reasoningEffort => 'جهد الاستدلال';

  @override
  String get recommendLabel => 'توصية';

  @override
  String recordingFromDevice(String device) {
    return 'جارٍ التسجيل من $device.';
  }

  @override
  String get redownload => 'إعادة التنزيل';

  @override
  String get redownloadEmbeddingModel => 'هل تريد إعادة تنزيل نموذج التضمين؟';

  @override
  String get redownloadVoiceModel => 'هل تريد إعادة تنزيل نموذج الصوت؟';

  @override
  String get refinePlan => 'تحسين الخطة';

  @override
  String get refresh => 'تحديث';

  @override
  String get refreshAll => 'تحديث الكل';

  @override
  String get refreshAllFeeds => 'تحديث جميع الموجزات';

  @override
  String get reject => 'رفض';

  @override
  String get rejected => 'مرفوض';

  @override
  String get reload => 'إعادة التحميل';

  @override
  String get remove => 'إزالة';

  @override
  String get removeBookmark => 'إزالة الإشارة المرجعية';

  @override
  String get removeEmbeddingModel => 'هل تريد إزالة نموذج التضمين؟';

  @override
  String get removeLogo => 'إزالة الشعار';

  @override
  String get removeRepoFromWorkspace =>
      'هل تريد إزالة المستودع من مساحة العمل؟';

  @override
  String get removeVoiceModel => 'هل تريد إزالة نموذج الصوت؟';

  @override
  String get removed => 'مُزال';

  @override
  String get renamed => 'أُعيدت تسميته';

  @override
  String get reopen => 'إعادة الفتح';

  @override
  String get resolve => 'حل';

  @override
  String get replyEllipsis => 'رد…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return 'ستتم إزالة ⁨$name⁩ من مساحة العمل هذه. لن تُمسّ الملفات المحلية على القرص.';
  }

  @override
  String get repoNoAccessBadge => 'بلا وصول';

  @override
  String reposCount(int count) {
    return 'المستودعات ($count)';
  }

  @override
  String get reposDescription => 'النسخ المحلية التي تستهدفها مساحة العمل هذه.';

  @override
  String get repositories => 'المستودعات';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مستودع',
      many: '$count مستودعًا',
      few: '$count مستودعات',
      two: 'مستودعين',
      one: 'مستودع واحد',
      zero: 'أي مستودع',
    );
    return 'تعذّرت إضافة $_temp0: ⁨$error⁩';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $count مستودع',
      many: 'تمت إضافة $count مستودعًا',
      few: 'تمت إضافة $count مستودعات',
      two: 'تمت إضافة مستودعين',
      one: 'تمت إضافة مستودع واحد',
      zero: 'لم تتم إضافة أي مستودع',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'إعدادات المستودعات';

  @override
  String get repositoryName => 'اسم المستودع';

  @override
  String get requestChanges => 'طلب تغييرات';

  @override
  String get requested => 'مطلوب';

  @override
  String get requestedChanges => 'طُلبت تغييرات';

  @override
  String get requirements => 'المتطلبات';

  @override
  String get reset => 'إعادة التعيين';

  @override
  String get resolved => 'تم الحل';

  @override
  String get enclosedTerminalTitle => 'طرفية داخل حاوية معزولة';

  @override
  String get enclosedTerminalStart => 'فتح الصدفة';

  @override
  String get enclosedTerminalStartHint =>
      'تعمل هذه الصدفة داخل جهاز VM المؤقت الخاص بهذه المحادثة. يبدأ تشغيله عند فتحها، لا عند بدء التطبيق.';

  @override
  String get terminalStreamReconnecting => 'انقطع البث — جارٍ إعادة الاتصال…';

  @override
  String get terminalStreamError => 'خطأ في البث:';

  @override
  String get terminalShellExited => 'انتهت الصدفة';

  @override
  String get restartShell => 'إعادة تشغيل الصدفة';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get review => 'مراجعة';

  @override
  String get reviewedByMe => 'تمت مراجعتها بواسطتي';

  @override
  String get reviewers => 'المراجعون';

  @override
  String get roleLabel => 'الدور';

  @override
  String get ruleHint => 'قاعدة السياسة (يدعم Markdown)';

  @override
  String get ruleLabel => 'القاعدة';

  @override
  String get running => 'قيد التشغيل';

  @override
  String get runningLabel => 'قيد التشغيل';

  @override
  String get runs => 'عمليات التشغيل';

  @override
  String get sandboxBackendNativeLabel => 'بيئة معزولة أصلية';

  @override
  String get sandboxBackendMicrovmLabel => 'جهاز VM في حاوية معزولة';

  @override
  String get sandboxBackendNoneLabel => 'بلا عزل';

  @override
  String get sandboxLinuxInstall =>
      'تستخدم البيئة المعزولة الأصلية على Linux/WSL2 أداة bubblewrap. ثبّتها باستخدام:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'البيئة المعزولة الأصلية مضمّنة في macOS - تستخدم Apple Seatbelt (`sandbox-exec`). لا يلزم أي تثبيت.';

  @override
  String get sandboxUnsupported =>
      'البيئة المعزولة الأصلية غير مدعومة على هذا النظام الأساسي بعد. يتم الرجوع إلى \"بلا عزل\".';

  @override
  String get sandboxingDisabledDescription =>
      'يعمل الوكلاء مباشرة على المضيف مع البيئة الكاملة - غير مستحسن.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'تمر جميع استدعاءات الوكلاء عبر $backend.';
  }

  @override
  String get save => 'حفظ';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get adapterArguments => 'وسائط إضافية';

  @override
  String get adapterArgumentsHint => 'علامات CLI إضافية (مثل ⁨--yolo⁩)';

  @override
  String get addVariable => 'إضافة متغير';

  @override
  String get environmentVariables => 'متغيرات البيئة';

  @override
  String get environmentVariablesDescription =>
      'متغيرات بيئة مخصصة تُمرَّر إلى هذا المحوّل (مثل مفاتيح API). تُخزَّن في سلسلة المفاتيح.';

  @override
  String get variableKey => 'المفتاح';

  @override
  String get variableValue => 'القيمة';

  @override
  String get savingEllipsis => 'جارٍ الحفظ…';

  @override
  String get scopeDiffToCommits =>
      'حصر الفرق في إيداعات محددة — انقر مع الضغط على Shift لتحديد نطاق';

  @override
  String get noPrsMatchSearch => 'لا توجد طلبات سحب مطابقة';

  @override
  String get searchFactsHint => 'البحث في الحقائق...';

  @override
  String get searchFonts => 'البحث في الخطوط…';

  @override
  String get searchGifs => 'البحث عن صور GIF';

  @override
  String get searchGifsHint => 'البحث في KLIPY';

  @override
  String get searchInDiffHint => 'البحث في الفرق…';

  @override
  String get searchPlaceholder => 'بحث…';

  @override
  String get searching => 'جارٍ البحث…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ثانية',
      many: 'منذ $count ثانية',
      few: 'منذ $count ثوانٍ',
      two: 'منذ ثانيتين',
      one: 'منذ ثانية واحدة',
      zero: 'منذ أقل من ثانية',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'حدد محادثة';

  @override
  String get selectLabel => 'تحديد';

  @override
  String get semanticSearch => 'البحث الدلالي';

  @override
  String get send => 'إرسال';

  @override
  String get sendFirstMessage => 'أرسل الرسالة الأولى';

  @override
  String get sendMessage => 'إرسال رسالة';

  @override
  String setGithubLinkDescription(String name) {
    return 'عيّن مالك GitHub واسم المستودع لـ ⁨$name⁩. يُستخدم هذا لحل مراجع PR والمشكلات مثل #123 في محتوى Markdown.';
  }

  @override
  String get setLabel => 'تعيين';

  @override
  String get settingsLabel => 'الإعدادات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageDescription => 'اختر لغة التطبيق.';

  @override
  String get showNativeNotifications => 'عرض إشعارات النظام للأحداث.';

  @override
  String get signedIn => 'تم تسجيل الدخول.';

  @override
  String signedInAs(String username) {
    return 'تم تسجيل الدخول باسم ⁨$username⁩.';
  }

  @override
  String get skillNameRequired => 'اسم المهارة مطلوب.';

  @override
  String skillSaved(String name) {
    return 'تم حفظ المهارة \"⁨$name⁩\".';
  }

  @override
  String get skillsSourcesTab => 'المصادر';

  @override
  String get skillsGroupWorkspace => 'مساحة العمل';

  @override
  String get skillsGroupRepositories => 'المستودعات';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'تُرفَق هذه المهارة في $repo، لذا تتغيّر هناك. يستطيع كل تشغيل في مساحة العمل هذه استخدامها.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'تُثبَّت المهارات من مستودعات GitHub التي تضيفها. البيانات الوصفية للمستودع غير موثوقة — فحص مكافحة الفيروسات هو إشارة الأمان الحقيقية.';

  @override
  String get skillSourcesEmpty => 'لا توجد مستودعات مهارات';

  @override
  String get skillSourcesEmptyHint => 'أضف مستودع GitHub لتصفح مهاراته.';

  @override
  String get skillSourceAdd => 'إضافة مستودع';

  @override
  String get skillSourceAddTitle => 'إضافة مستودع مهارات';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'أدخل عنوان URL لمستودع GitHub (⁨https://github.com/owner/repo⁩).';

  @override
  String skillSourceAdded(String repo) {
    return 'تمت إضافة المستودع ⁨$repo⁩.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'المستودع ⁨$repo⁩ مضاف بالفعل.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'تمت إزالة المستودع ⁨$repo⁩.';
  }

  @override
  String get skillSourceRemove => 'إزالة';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'هل تريد إزالة ⁨$repo⁩؟';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'تبقى المهارات المثبتة مثبتة. تتم إزالة كتالوج المستودع فقط.';

  @override
  String get skillSourceNoSkills =>
      'لم يُعثر على مهارات في هذا المستودع (المهارة هي دليل يحتوي على SKILL.md).';

  @override
  String get skillSourceRefresh => 'تحديث';

  @override
  String get skillSourceInstalledBadge => 'مثبتة';

  @override
  String get skillSourceUpdateBadge => 'يتوفر تحديث';

  @override
  String get skillSourceSlugTaken => 'الاسم مستخدم';

  @override
  String skillSourceFilesCount(num count) {
    return '$count من الملفات';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'لا يوجد README لهذه المهارة.';

  @override
  String get skillSourceNoMatches => 'لا توجد مهارات تطابق عامل التصفية.';

  @override
  String get skillUpdateAction => 'تحديث';

  @override
  String get skillUninstallAction => 'إلغاء التثبيت';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'هل تريد إلغاء تثبيت \"⁨$slug⁩\"؟';
  }

  @override
  String skillUninstalled(String slug) {
    return 'تم إلغاء تثبيت المهارة \"⁨$slug⁩\".';
  }

  @override
  String get skillFindingLine => 'السطر';

  @override
  String get skillInstallAnywayOverride => 'أفهم المخاطرة — التثبيت على أي حال';

  @override
  String skillInstalled(String slug) {
    return 'تم تثبيت المهارة \"⁨$slug⁩\".';
  }

  @override
  String get skillPreviewCapabilities => 'القدرات';

  @override
  String get skillPreviewFindings => 'النتائج';

  @override
  String get skillPreviewGuardedActions => 'الإجراءات المحمية';

  @override
  String get skillPreviewLlmReviewed => 'تمت مراجعتها بواسطة LLM';

  @override
  String get skillPreviewNoCapabilities => 'لم يتم الإعلان عن أي قدرات.';

  @override
  String get skillPreviewNoFindings => 'لا توجد نتائج.';

  @override
  String get skillPreviewScanning => 'جارٍ فحص المهارة…';

  @override
  String get skillPreviewVerdictLabel => 'نتيجة الفحص';

  @override
  String get skillPreviewVerdictPass => 'ناجح';

  @override
  String get skillPreviewVerdictQuarantine => 'محجورة';

  @override
  String get skillPreviewVerdictWarn => 'تحذير';

  @override
  String get skillQuarantineWarning =>
      'حجر الماسح هذه المهارة. تثبيتها يشغّل تعليمات برمجية على جهازك. تابع فقط إذا كنت تثق بالمصدر وراجعت النتائج.';

  @override
  String get skillNotScanned => 'لم تُفحص';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'يدوي';

  @override
  String get skillOriginRuntimeLocal => 'محلي في وقت التشغيل';

  @override
  String get skillRulesStale => 'الفحص قديم';

  @override
  String get skillSaveAnywayOverride => 'أفهم المخاطرة — الحفظ على أي حال';

  @override
  String get skillSaveBlockedBody => 'تم حظر المحتوى قبل كتابة أي شيء.';

  @override
  String get skillSaveBlockedTitle => 'تم حظر الحفظ بواسطة بوابة الفحص';

  @override
  String get skillScanAction => 'فحص';

  @override
  String get skillScanAll => 'فحص الكل';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass ناجحة · $warn تحذيرات · $quarantine محجورة';
  }

  @override
  String get skillStateDrifted => 'معدَّلة منذ التثبيت';

  @override
  String get skillStateUnmanaged => 'غير مُدارة';

  @override
  String get skillSeverityBlocked => 'محظور';

  @override
  String get skillSeverityWarn => 'تحذير';

  @override
  String get skillsInstalledTab => 'المثبتة';

  @override
  String get skills => 'المهارات';

  @override
  String get skipAcceptRisk => 'تخطي — أقبل المخاطرة';

  @override
  String get skipForNow => 'التخطي الآن';

  @override
  String get skipSandboxing => 'تخطي البيئة المعزولة';

  @override
  String get skipSandboxingDialogContent =>
      'هل أنت متأكد من رغبتك في تخطي البيئة المعزولة؟ سيتيح هذا للوكلاء تنفيذ تعليمات برمجية على نظامك دون عزل.';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String sourceCount(int count) {
    return '$count مصدر';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count مصادر';
  }

  @override
  String get splitDiff => 'فرق مقسّم (جنبًا إلى جنب)';

  @override
  String get startLabel => 'بدء';

  @override
  String get startOnAppLaunch => 'البدء عند تشغيل التطبيق';

  @override
  String get statusLabel => 'الحالة';

  @override
  String get onboardingStepConnect => 'الاتصال';

  @override
  String get onboardingStepWorkspace => 'مساحة العمل';

  @override
  String get onboardingStepSandbox => 'البيئة المعزولة';

  @override
  String get onboardingStepVoice => 'الصوت';

  @override
  String get stop => 'إيقاف';

  @override
  String get stopped => 'متوقف';

  @override
  String get success => 'نجاح';

  @override
  String get successLabel => 'نجاح';

  @override
  String get suggestion => 'اقتراح';

  @override
  String get suggestLabel => 'اقتراح';

  @override
  String get superseded => 'مستبدَل';

  @override
  String get systemDefault => 'الافتراضي للنظام';

  @override
  String get systemFonts => 'خطوط النظام';

  @override
  String get systemPrompt => 'موجّه النظام';

  @override
  String get talkToControlCenter => 'تحدث إلى Control Center.';

  @override
  String get taskMentionSection => 'المهمة';

  @override
  String get testLabel => 'اختبار';

  @override
  String get theme => 'السمة';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeSystem => 'النظام';

  @override
  String get thisCannotBeUndone => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get ticketLabel => 'تذكرة';

  @override
  String get titleLabel => 'العنوان';

  @override
  String get todayLabel => 'اليوم';

  @override
  String get topic => 'الموضوع';

  @override
  String get topicHint => 'مثل: حزمة التقنيات، نظام التصميم';

  @override
  String get totalRuns => 'إجمالي عمليات التشغيل';

  @override
  String trackingParamsCount(int count) {
    return '$count من معلمات التتبع';
  }

  @override
  String get typeCommandOrSearch => 'اكتب أمرًا أو ابحث…';

  @override
  String get typography => 'الطباعة';

  @override
  String get unavailable => 'غير متوفر';

  @override
  String get unifiedDiff => 'فرق موحّد';

  @override
  String get unknownAuthor => 'غير معروف';

  @override
  String get updateLabel => 'تحديث';

  @override
  String get updateToken => 'تحديث رمز الوصول';

  @override
  String updatedDaysAgo(int count) {
    return 'حُدّث قبل $count يوم';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'حُدّث قبل $count ساعة';
  }

  @override
  String get updatedJustNow => 'حُدّث للتو';

  @override
  String updatedMinutesAgo(int count) {
    return 'حُدّث قبل $count دقيقة';
  }

  @override
  String get useSandbox => 'استخدام البيئة المعزولة';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'اتركه فارغًا لاستخدام User-Agent الافتراضي للتطبيق. بعض المواقع تحظر قيم User-Agent غير الصادرة عن متصفح.';

  @override
  String get usingSystemDefaultMicrophone =>
      'يُستخدم ميكروفون النظام الافتراضي.';

  @override
  String get viewLabel => 'عرض';

  @override
  String get viewLogs => 'عرض السجلات';

  @override
  String voiceInstallFailed(String error) {
    return 'فشل التثبيت: ⁨$error⁩';
  }

  @override
  String get voiceModelNotInstalled =>
      'غير مثبّت. يُنزّل نحو 200 ميغابايت مرة واحدة؛ ويعمل بالكامل على الجهاز.';

  @override
  String get voiceModelNotInstalledLabel => 'نموذج الصوت غير مثبّت.';

  @override
  String get voiceRedownloadBody =>
      'ستُحذف ملفات النموذج الحالية ويُنزَّل الأرشيف البالغ نحو 200 ميغابايت من جديد. لن يتوفر النسخ الصوتي حتى يكتمل التنزيل.';

  @override
  String get voiceRemoveBody =>
      'سيُعطَّل النسخ الصوتي حتى تعيد تثبيته. يمكنك تثبيته مجددًا في أي وقت.';

  @override
  String get voiceTranscription => 'النسخ الصوتي';

  @override
  String get weakIsolationDescription =>
      'عزل ضعيف — حدود مساحة الأسماء فقط، دون حدود على مستوى النواة.';

  @override
  String get whenOffServerStaysStopped =>
      'عند إيقافه، يبقى الخادم متوقفًا حتى تشغّله.';

  @override
  String get speechModel => 'نموذج الكلام';

  @override
  String get speechModelHint =>
      'يُستخدم لنسخ الاجتماعات وميكروفون حقل الكتابة.';

  @override
  String get voiceModelInstalled =>
      'مثبّت. يشغّل نسخ الاجتماعات وزر الميكروفون في حقل الكتابة.';

  @override
  String get meetingMicSilentWarning =>
      'قد يكون الميكروفون مكتومًا — الآخرون يتحدثون لكن لا شيء يصل إلى الميكروفون.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'يبقى التسجيل والنسخ على هذا الجهاز. يكتب الملخصَ وكيل، فإذا استخدم نموذجًا سحابيًا أُرسل النص المفرّغ وملاحظاتك إلى ذلك المزوّد.';

  @override
  String get meetingTemplates => 'قوالب ملاحظات الاجتماع';

  @override
  String get meetingTemplatesHint =>
      'شكّل ملخص الذكاء الاصطناعي لنوع معيّن من الاجتماعات. يُطبَّق القالب النشط على الملخصات الجديدة والمعاد توليدها.';

  @override
  String get meetingTemplateActive => 'القالب النشط';

  @override
  String get meetingTemplateAdd => 'إضافة قالب';

  @override
  String get meetingTemplateNewTitle => 'قالب جديد';

  @override
  String get meetingTemplateEditTitle => 'تعديل القالب';

  @override
  String get meetingTemplateNameLabel => 'الاسم';

  @override
  String get meetingTemplateNameHint => 'مثال: مراجعة السبرنت';

  @override
  String get meetingTemplateInstructionsLabel => 'التعليمات';

  @override
  String get meetingTemplateInstructionsHint =>
      'كيف ينبغي للذكاء الاصطناعي هيكلة هذه الملاحظات وما الذي يبرزه فيها؟';

  @override
  String get agentAssistant => 'المساعد';

  @override
  String get workingMemory => 'الذاكرة العاملة';

  @override
  String get workspaceName => 'اسم مساحة العمل';

  @override
  String get workspaceScopedSkills =>
      'ملفات مهارات على نطاق مساحة العمل مرفقة بالوكلاء.';

  @override
  String get workspaces => 'مساحات العمل';

  @override
  String get conversationWorkingMemoryHint =>
      'ملاحظات ومشاهدات وخطط تحتفظ بها تشغيلات هذه المحادثة بين الأدوار…';

  @override
  String get writeSkillContent => 'اكتب محتوى مهارتك هنا (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count سنة',
      many: 'قبل $count سنة',
      few: 'قبل $count سنوات',
      two: 'قبل سنتين',
      one: 'قبل سنة واحدة',
      zero: 'قبل $count سنة',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'أمس';

  @override
  String get focusModeStart => 'بدء جلسة تركيز';

  @override
  String get focusModeConfigTitle => 'بدء جلسة تركيز';

  @override
  String get focusModeGoalLabel => 'الهدف';

  @override
  String get focusModeGoalHint => 'على ماذا تعمل؟';

  @override
  String get focusModeDurationLabel => 'المدة';

  @override
  String get focusModeBlockNotifications => 'حظر الإشعارات';

  @override
  String get focusModeStartButton => 'بدء';

  @override
  String get focusModeFloat => 'تصغير إلى الشريط';

  @override
  String get dismiss => 'تجاهل';

  @override
  String get acceptAndResolve => 'قبول وحل';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'أنت تراجع منذ $minutes دقيقة — تشير الأبحاث إلى أن جودة المراجعة قد تتراجع بعد 60 دقيقة. فكّر في أخذ استراحة.';
  }

  @override
  String get notificationSound => 'صوت الإشعار';

  @override
  String get notificationSoundDescription =>
      'الصوت الذي يُشغَّل عند ظهور إشعار.';

  @override
  String get notificationSoundNone => 'بلا';

  @override
  String get notificationSoundPing => 'بينغ';

  @override
  String get notificationSoundChime => 'رنين';

  @override
  String get notificationSoundSoftPing => 'بينغ ناعم';

  @override
  String get notificationSoundDing => 'دينغ';

  @override
  String get notificationSoundBell => 'جرس';

  @override
  String get notificationSoundDeskBell => 'جرس المكتب';

  @override
  String get notificationSoundMessageLanded => 'وصول الرسالة';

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
  String get notificationSoundTest => 'تجربة';

  @override
  String get notificationVolume => 'مستوى الصوت';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'لا توجد طلبات سحب من ⁨@$login⁩ في مساحة العمل هذه';
  }

  @override
  String get usersLabel => 'المستخدمون';

  @override
  String get mergePullRequest => 'دمج طلب السحب';

  @override
  String get forceMergePullRequest => 'دمج طلب السحب قسرًا';

  @override
  String get bypassAndMerge => 'تجاوز القواعد والدمج';

  @override
  String get resolveConflicts => 'حل التعارضات';

  @override
  String get reviewAgain => 'مراجعة مرة أخرى';

  @override
  String get prRailActionsLabel => 'إجراءات طلب السحب';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيُدمج $count إيداع بالسحق',
      many: 'سيُدمج $count إيداعًا بالسحق',
      few: 'سيُدمج $count إيداعات بالسحق',
      two: 'سيُدمج إيداعان بالسحق',
      one: 'سيُدمج إيداع واحد بالسحق',
      zero: 'لن يُدمج أي إيداع بالسحق',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'دمج $head في $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return 'تم عرض $viewed من $total ملف';
  }

  @override
  String get closePullRequest => 'إغلاق طلب السحب';

  @override
  String get closePullRequestConfirm =>
      'هل أنت متأكد من رغبتك في إغلاق طلب السحب هذا؟';

  @override
  String get stackedPullRequests => 'طلبات سحب مكدّسة';

  @override
  String partOfStack(int position, int total) {
    return 'جزء من مكدس ($position من $total)';
  }

  @override
  String get createStack => 'إنشاء مكدس';

  @override
  String get createStackDialogTitle => 'إنشاء مكدس طلبات سحب';

  @override
  String createStackDialogBody(int count) {
    return 'سيتم تكديس $count من طلبات السحب هذه، من الأسفل إلى الأعلى:';
  }

  @override
  String get createStackInvalidSelection =>
      'حدد طلبَي سحب على الأقل من المستودع نفسه لإنشاء مكدس';

  @override
  String get createStackNotAChain =>
      'طلبات السحب المحددة لا تشكّل سلسلة: يجب أن يكون الفرع الأساسي لكل طلب سحب هو الفرع المصدر للطلب الذي قبله';

  @override
  String get createStackAlreadyStacked =>
      'واحد أو أكثر من طلبات السحب المحددة موجود في مكدس بالفعل';

  @override
  String get stackCreated => 'تم إنشاء المكدس';

  @override
  String get stackCreationFailed => 'تعذّر إنشاء المكدس';

  @override
  String get squashAndMerge => 'سحق ودمج';

  @override
  String get createMergeCommit => 'إنشاء إيداع دمج';

  @override
  String get rebaseAndMerge => 'إعادة تأسيس ودمج';

  @override
  String get mergeMethod => 'طريقة الدمج';

  @override
  String get commitTitle => 'عنوان الإيداع';

  @override
  String get commitDescription => 'وصف الإيداع';

  @override
  String get pullRequestMerged => 'تم دمج طلب السحب';

  @override
  String get pullRequestClosed => 'تم إغلاق طلب السحب';

  @override
  String failedToMergePr(String error) {
    return 'فشل الدمج: ⁨$error⁩';
  }

  @override
  String failedToClosePr(String error) {
    return 'فشل الإغلاق: ⁨$error⁩';
  }

  @override
  String get markReadyForReview => 'جاهز للمراجعة';

  @override
  String get markReadyForReviewConfirm =>
      'سيخرج طلب السحب هذا من وضع المسودة. سيُخطَر المراجعون، وتبدأ الفحوصات المطلوبة في حجب الدمج، وتعمل أي أتمتة تراقب طلبات السحب الجاهزة.';

  @override
  String get convertToDraft => 'تحويل إلى مسودة';

  @override
  String get convertToDraftConfirm =>
      'سيعود طلب السحب هذا إلى وضع المسودة. تُرفض طلبات المراجعة المعلّقة الخاصة به ولا يمكن دمجه حتى تحدده جاهزًا من جديد.';

  @override
  String get pullRequestMarkedReady => 'تم تحديد طلب السحب جاهزًا للمراجعة';

  @override
  String get pullRequestConvertedToDraft => 'تم تحويل طلب السحب إلى مسودة';

  @override
  String failedToMarkPrReady(String error) {
    return 'فشل التحديد كجاهز للمراجعة: ⁨$error⁩';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'فشل التحويل إلى مسودة: ⁨$error⁩';
  }

  @override
  String get checksFailing => 'فحوصات فاشلة';

  @override
  String get reviewsPending => 'بعض المراجعات معلّقة';

  @override
  String get mergeConflictsWithBase => 'يحتوي هذا الفرع على تعارضات يجب حلها';

  @override
  String get branchOutOfDateWithBase => 'هذا الفرع متأخر عن الفرع الأساسي';

  @override
  String get mergeBlockedByBranchProtection => 'حماية الفرع تحجب هذا الدمج';

  @override
  String get confirm => 'تأكيد';

  @override
  String get trustedSitesSectionTitle => 'المواقع الموثوقة';

  @override
  String get trustedSitesEmpty =>
      'لا مواقع موثوقة. أضف نطاقًا لتعطيل الحظر عليه.';

  @override
  String get addTrustedSite => 'إضافة موقع موثوق';

  @override
  String get removeTrustedSite => 'إزالة';

  @override
  String get disableBlockingForThisSite => 'تعطيل الحظر على هذا الموقع';

  @override
  String get enableBlockingForThisSite => 'تفعيل الحظر على هذا الموقع';

  @override
  String get enterDomainHint => 'مثال: example.com';

  @override
  String get invalidDomain => 'أدخل نطاقًا صالحًا (مثال: example.com)';

  @override
  String get pageLoadTimedOut =>
      'انتهت مهلة تحميل الصفحة. أعد التحميل أو افتحها في المتصفح.';

  @override
  String get pipelinesScreenTitle => 'خطوط الأنابيب';

  @override
  String get pipelinesScreenSubtitle =>
      'مسارات عمل وكلاء تصريحية متعددة الخطوات';

  @override
  String get pipelinesRunPipeline => 'تشغيل خط أنابيب';

  @override
  String get pipelineRunLauncherTitle => 'تشغيل خط أنابيب';

  @override
  String get pipelineRunSubtitle => 'اختر خط أنابيب واملأ مدخلاته لبدء تشغيل.';

  @override
  String get pipelineRunNoInputsBadge => 'بلا مدخلات';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مدخل',
      many: '$count مدخلًا',
      few: '$count مدخلات',
      two: 'مدخلان',
      one: 'مدخل واحد',
      zero: 'بلا مدخلات',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'لا يأخذ خط الأنابيب هذا أي مدخلات.';

  @override
  String get pipelineRunSubmit => 'تشغيل خط الأنابيب';

  @override
  String get pipelineRunCouldNotStart => 'تعذّر بدء التشغيل.';

  @override
  String pipelineRunStarted(String name) {
    return 'تم بدء $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'لا خطوط أنابيب جاهزة للتشغيل';

  @override
  String get pipelineRunEmptyHint =>
      'فعّل خط أنابيب وشغّل التشغيل اليدوي في محرره ليمكن إطلاقه من هنا.';

  @override
  String get pipelineRunManagePipelines => 'إدارة خطوط الأنابيب';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'التزامن';

  @override
  String get pipelineRunSettingsMaxParallel =>
      'الحد الأقصى للتشغيلات المتوازية';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'اتركه فارغًا لعدد غير محدود. تنتظر التشغيلات الإضافية في قائمة انتظار وتبدأ عند توفر أماكن.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'غير محدود';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'أدخل عددًا صحيحًا قيمته 1 أو أكثر، أو اتركه فارغًا لعدد غير محدود.';

  @override
  String get pipelineRunSettingsCostCap => 'سقف التكلفة لكل تشغيل';

  @override
  String get pipelineRunSettingsCostCapHint => 'بلا سقف';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'بالدولار. يُحتجز التشغيل الذي يصل إليه حتى يرفع أحد سقفه. اتركه فارغاً لعدم وجود سقف.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'أدخل مبلغاً أكبر من صفر، حتى $ceiling، أو اتركه فارغاً.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'المدخلات';

  @override
  String get pipelineRunSettingsAddInput => 'إضافة مدخل';

  @override
  String get pipelineRunSettingsNoInputs => 'لا مدخلات بعد.';

  @override
  String get pipelineInputEditTitle => 'حقل إدخال';

  @override
  String get pipelineInputKeyLabel => 'المفتاح';

  @override
  String get pipelineInputKeyHelp =>
      'مفتاح الحالة الذي تُخزَّن القيمة تحته (مثال: ⁨repo_full_name⁩).';

  @override
  String get pipelineInputLabelLabel => 'التسمية';

  @override
  String get pipelineInputTypeLabel => 'النوع';

  @override
  String get pipelineInputOptionsLabel => 'الخيارات (مفصولة بفواصل)';

  @override
  String get pipelineInputDefaultLabel => 'القيمة الافتراضية';

  @override
  String get pipelineInputPlaceholderLabel => 'النص النائب';

  @override
  String get pipelineInputHelpLabel => 'نص المساعدة';

  @override
  String get pipelineInputRequiredLabel => 'مطلوب';

  @override
  String get pipelineInputTypeText => 'نص';

  @override
  String get pipelineInputTypeMultiline => 'نص متعدد الأسطر';

  @override
  String get pipelineInputTypeNumber => 'رقم';

  @override
  String get pipelineInputTypeBoolean => 'مفتاح تبديل';

  @override
  String get pipelineInputTypeSelect => 'قائمة اختيار';

  @override
  String get pipelineRunsEmpty => 'لا تشغيلات لخطوط الأنابيب بعد';

  @override
  String get pipelineRunsEmptyHint => 'انقر على «تشغيل خط أنابيب» لبدء واحد.';

  @override
  String get pipelinesNoSteps => 'لا خطوات مسجلة بعد';

  @override
  String get pipelinesNoActiveWorkspace =>
      'حدد مساحة عمل لعرض خطوط الأنابيب الخاصة بها';

  @override
  String pipelinesLoadError(String error) {
    return 'فشل تحميل خطوط الأنابيب: ⁨$error⁩';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'فشل بدء خط الأنابيب: ⁨$error⁩';
  }

  @override
  String get pipelineStatusPending => 'قيد الانتظار';

  @override
  String get pipelineStatusQueued => 'في قائمة الانتظار';

  @override
  String get pipelineStatusRunning => 'قيد التشغيل';

  @override
  String get pipelineStatusSuspended => 'معلّق';

  @override
  String get pipelineStatusCompleted => 'مكتمل';

  @override
  String get pipelineStatusFailed => 'فشل';

  @override
  String get pipelineStatusCancelled => 'أُلغي';

  @override
  String get pipelineStatusSkipped => 'تم تخطيه';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed من $total خطوات';
  }

  @override
  String get pipelineStepStarted => 'بدأت';

  @override
  String get pipelineStepFinished => 'انتهت';

  @override
  String get pipelineStepDurationLabel => 'المدة';

  @override
  String get pipelineStepError => 'الخطأ';

  @override
  String get pipelineStepInput => 'المدخل';

  @override
  String get pipelineStepOutput => 'المخرج';

  @override
  String get pipelineStepNotExecuted => 'لم تُنفَّذ بعد';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'فشل عند $step';
  }

  @override
  String get pipelineRunTriggerManual => 'يدوي';

  @override
  String get pipelineStepSkippedReason => 'تم تخطيها';

  @override
  String get pipelineStepPriorAttempts => 'المحاولات السابقة';

  @override
  String get pipelineStepAttemptLabel => 'المحاولة';

  @override
  String pipelineStepAttemptN(int number) {
    return 'المحاولة $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'انقطعت';

  @override
  String get pipelineRunColumnPipeline => 'خط الأنابيب';

  @override
  String get pipelineRunColumnDuration => 'المدة';

  @override
  String get pipelineRunQueueNext => 'التالي';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position في قائمة الانتظار';
  }

  @override
  String get pipelineRunColumnStarted => 'البدء';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'أُعيد تشغيله $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'المحاولة $number';
  }

  @override
  String get pipelineRunAttempts => 'المحاولات';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'المحاولة $number من $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'أحدث محاولة';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'بدأ أول مرة $time';
  }

  @override
  String get pipelineRunFilterAll => 'الكل';

  @override
  String get pipelineRunFilterEmpty => 'لا تشغيلات تطابق هذا المرشح';

  @override
  String get relativeJustNow => 'للتو';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count دقيقة',
      many: 'قبل $count دقيقة',
      few: 'قبل $count دقائق',
      two: 'قبل دقيقتين',
      one: 'قبل دقيقة واحدة',
      zero: 'قبل $count دقيقة',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count ساعة',
      many: 'قبل $count ساعة',
      few: 'قبل $count ساعات',
      two: 'قبل ساعتين',
      one: 'قبل ساعة واحدة',
      zero: 'قبل $count ساعة',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count يوم',
      many: 'قبل $count يومًا',
      few: 'قبل $count أيام',
      two: 'قبل يومين',
      one: 'قبل يوم واحد',
      zero: 'قبل $count يوم',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'خطوط الأنابيب';

  @override
  String get pipelinesTitle => 'خطوط الأنابيب';

  @override
  String get pipelinesSubtitle =>
      'محرر سحب وإفلات لخطوط الأنابيب التي تربط تشغيلات الوكلاء والفحوص والموافقات.';

  @override
  String get pipelinesNew => 'خط أنابيب جديد';

  @override
  String get pipelinesEmpty => 'لا خطوط أنابيب بعد. أنشئ واحدًا للبدء.';

  @override
  String get pipelineBuiltInBadge => 'مدمج';

  @override
  String get pipelineDuplicate => 'تكرار';

  @override
  String pipelineCopyName(String name) {
    return '$name (نسخة)';
  }

  @override
  String get pipelineMoreActions => 'مزيد من الإجراءات';

  @override
  String get pipelineReadOnlyNotice =>
      'خطوط الأنابيب المدمجة للقراءة فقط. انسخ هذا خط الأنابيب لإجراء تغييرات.';

  @override
  String get pipelineAlwaysOn =>
      'مفعّل دائمًا. تعتمد ميزات أخرى على خط الأنابيب هذا.';

  @override
  String get pipelineTriggerLabel => 'المشغّل';

  @override
  String get pipelineDeleteConfirmTitle => 'حذف خط الأنابيب؟';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'هل تريد حذف خط الأنابيب ⁨$name⁩؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'اسحب أنواع العقد من الشريط الجانبي إلى اللوحة، ثم اربطها معًا.';

  @override
  String get unsavedChanges => 'تغييرات غير محفوظة';

  @override
  String get nodeLibraryTitle => 'مكتبة العقد';

  @override
  String get nodeLibraryHint => 'اسحب أي عنصر إلى اللوحة لإضافة عقدة.';

  @override
  String get editorEmptyCanvas => 'اسحب عقدة من المكتبة للبدء.';

  @override
  String get pipelineWhenThisHappens => 'عندما يحدث هذا';

  @override
  String get pipelineDoThis => 'نفّذ هذا';

  @override
  String get pipelineTidyUp => 'ترتيب التخطيط';

  @override
  String get pipelineEditorHint => 'اسحب الخطوات للترتيب · اسحب مقبضًا للربط';

  @override
  String get pipelineRemoveConnection => 'إزالة الاتصال';

  @override
  String get pipelineDragToConnect => 'اسحب للربط';

  @override
  String get pipelineNewDefaultName => 'خط أنابيب جديد';

  @override
  String get nodeCategoryTriggers => 'المشغّلات';

  @override
  String get triggerEventWebhook => 'ويب هوك';

  @override
  String get pipelineAddTrigger => 'إضافة مشغّل';

  @override
  String get nodeConfigTitle => 'إعدادات العقدة';

  @override
  String get nodeConfigLabel => 'التسمية';

  @override
  String get nodeSectionSubPipeline => 'خط أنابيب فرعي';

  @override
  String get nodeConfigCallPipeline => 'خط الأنابيب المراد تشغيله';

  @override
  String get nodeConfigCallPipelineHint => 'اختر خط أنابيب…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'تحتاج هذه الخطوة إلى خط أنابيب لتشغيله.';

  @override
  String get nodeConfigCallNoPipeline => 'لم يُختر خط أنابيب';

  @override
  String get nodeConfigCallInputsHelp =>
      'ما يبدأ به خط الأنابيب. اكتب قيمة، أو عنصرًا نائبًا بين قوسين مزدوجين لتمرير قيمة من هذا التشغيل. العنصر النائب وحده يمرر القيمة كما هي، فتبقى القائمة قائمة. وتتقدم هذه القيم على مفاتيح الإدخال التي تحمل الاسم نفسه.';

  @override
  String get nodeConfigCallInputName => 'اسم المدخل';

  @override
  String get nodeConfigCallInputValue => 'القيمة';

  @override
  String get pipelineNodeSectionPrompt => 'الموجّه';

  @override
  String get pipelineAgentsSection => 'الوكلاء';

  @override
  String get pipelineAgentsNoneLinked =>
      'لم تُربط أي عقدة وكيل. اسحب من منفذ عقدة الوكيل إلى الحافة السفلية لهذه العقدة لربطها.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'يعمل بـ: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'النموذج الافتراضي لمساحة العمل';

  @override
  String get pipelineAgentModelUnsetDefault => 'النموذج الافتراضي لمساحة العمل';

  @override
  String get pipelineAgentModelUnsetLinked => 'نموذج الوكلاء المرتبطين';

  @override
  String get pipelineAgentSkillsAllShort => 'كل المهارات';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهارة',
      many: '$count مهارة',
      few: '$count مهارات',
      two: 'مهارتان',
      one: 'مهارة واحدة',
      zero: 'بلا مهارات',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'التعريف هنا';

  @override
  String get pipelineAgentDefineHereHelp =>
      'يُطبَّق فوق عقد الوكلاء المرتبطة: يأتي موجّهه بعد موجّهاتها، ويغلب نموذجه، وتُضاف مهاراته إلى مهاراتها.';

  @override
  String get pipelineAgentsNotAnAgent => 'ليست عقدة وكيل في خط الأنابيب هذا';

  @override
  String get pipelineAgentsMoveUp => 'نقل لأعلى';

  @override
  String get pipelineAgentsMoveDown => 'نقل لأسفل';

  @override
  String get pipelineAgentsOpen => 'إظهار العقدة';

  @override
  String get pipelineAgentsUnlink => 'إلغاء الربط';

  @override
  String get pipelineAgentNodeTitle => 'الوكيل';

  @override
  String get pipelineAgentEyebrow => 'الوكيل';

  @override
  String get pipelineAgentDragToLink => 'اسحب إلى عقدة لربط هذا الوكيل بها';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'عقدة الوكيل $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'مرتبطة بـ';

  @override
  String get pipelineAgentUsedByNone => 'لا تشغّل أي عقدة هذا الوكيل بعد.';

  @override
  String get pipelineAgentName => 'الاسم';

  @override
  String get pipelineAgentNameHint => 'المراجع';

  @override
  String get pipelineAgentPrompt => 'التعليمات';

  @override
  String get pipelineAgentPromptHelp =>
      'من هو الوكيل وكيف يعمل. يأتي قبل موجّه كل عقدة تشغّله.';

  @override
  String get pipelineAgentPromptHint =>
      'تراجع طلبات السحب من حيث الصحة والأمان.';

  @override
  String get pipelineAgentModel => 'النموذج';

  @override
  String get pipelineAgentSkills => 'المهارات';

  @override
  String get pipelineAgentSkillsAll => 'عرض كل المهارات';

  @override
  String get pipelineAgentSkillsAllHelp => 'يشمل المهارات المضافة لاحقًا.';

  @override
  String get pipelineAgentSkillsSearch => 'البحث عن المهارات';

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
      other: '$selectedString من $totalString محدداً',
      many: '$selectedString من $totalString محدداً',
      few: '$selectedString من $totalString محددة',
      two: '$selectedString من $totalString محددين',
      one: '$selectedString من $totalString محدد',
      zero: '$selectedString من $totalString محدد',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'تحديد الكل';

  @override
  String get pipelineAgentSkillsSelectNone => 'إلغاء تحديد الكل';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'مساحة العمل';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'لم تُثبَّت أي مهارات في مساحة العمل.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'لم تعد متاحة';

  @override
  String get pipelineIssueAgentMissing =>
      'تشغّل هذه العقدة وكيلًا لكنها لا تسمّي أيًّا. اربط عقدة وكيل، أو عرّف واحدًا هنا.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'تربط “$name”، وهي ليست عقدة وكيل في خط الأنابيب هذا.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'عقدة الوكيل هذه لا تحدد شيئًا. أعطها تعليمات أو نموذجًا أو مهارات.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'لا تشغّل أي عقدة هذا الوكيل. اربطه بعقدة تشغّل وكيلًا، أو احذفه.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'لا تشغّل هذه العقدة أي وكيل، لذا لا يمكنها ربط وكيل أو تعريفه.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'لا تعمل عقدة الوكيل أبدًا في التدفق. اربطها بمدخل الوكيل في عقدة بدلًا من توصيلها بسلك.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” ليست مرجع مهارة.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete => 'اختر النموذج ومزوّده معًا.';

  @override
  String get pipelineIssueError => 'خطأ';

  @override
  String get pipelineIssueWarning => 'تحذير';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عقدة تحتاج إلى إصلاح',
      many: '$count عقدة تحتاج إلى إصلاح',
      few: '$count عُقد تحتاج إلى إصلاح',
      two: 'عقدتان تحتاجان إلى إصلاح',
      one: 'عقدة واحدة تحتاج إلى إصلاح',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عقدة تحتاج إلى مراجعة',
      many: '$count عقدة تحتاج إلى مراجعة',
      few: '$count عُقد تحتاج إلى مراجعة',
      two: 'عقدتان تحتاجان إلى مراجعة',
      one: 'عقدة واحدة تحتاج إلى مراجعة',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (غير متاح)';
  }

  @override
  String get modelFieldLabel => 'النموذج';

  @override
  String get nodeSectionGoal => 'الميزانية والعقد';

  @override
  String get nodeSectionData => 'المدخلات والإخراج';

  @override
  String get nodeSectionFlow => 'متى يعمل';

  @override
  String get nodeSectionFailure => 'المهلة والمحاولات';

  @override
  String get nodeSectionOutputRules => 'قواعد الإخراج';

  @override
  String get nodeSectionRetention => 'الاحتفاظ';

  @override
  String get nodeSectionFilter => 'التصفية';

  @override
  String get triggerSectionTiming => 'التوقيت';

  @override
  String get triggerSectionEndpoint => 'نقطة النهاية';

  @override
  String nodeSectionSetCount(int count) {
    return '$count مُعدّ';
  }

  @override
  String get nodeConfigStartWhen => 'البدء عند';

  @override
  String get nodeConfigStartWhenAny => 'انتهاء أي خطوة واردة';

  @override
  String get nodeConfigStartWhenAll => 'انتهاء كل الخطوات الواردة';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'مفتوحة بواسطة $node';
  }

  @override
  String get nodeConfigRoomHint => 'اختر مساحة…';

  @override
  String get nodeConfigRoomHelp =>
      'مكان عمل وكلاء هذه العقدة: المساحة التي تفتحها عقدة Open conversation للتشغيل، أو مساحة موجودة.';

  @override
  String get nodeConfigRoomMissing =>
      'تحتاج هذه العقدة إلى مساحة. أضف عقدة Open conversation قبلها، أو اختر مساحة موجودة.';

  @override
  String get nodeSectionNotification => 'الإشعار';

  @override
  String get nodeConfigNotifyTitle => 'العنوان';

  @override
  String get nodeConfigNotifyTitleHint => 'اكتمل المسار';

  @override
  String get nodeConfigNotifyMessage => 'الرسالة';

  @override
  String get nodeSectionLoop => 'حلقة';

  @override
  String get nodeConfigLoopList => 'القائمة المراد التكرار عليها';

  @override
  String get nodeConfigLoopListHelp =>
      'مفتاح الحالة الذي يحتوي على القائمة. تُشغّل العقدة الوكيل مرة واحدة لكل عنصر.';

  @override
  String get nodeConfigLoopItem => 'اسم العنصر';

  @override
  String get nodeConfigLoopItemHelp =>
      'الاسم الذي يحمله كل عنصر داخل الموجّه، كعنصر نائب بأقواس مزدوجة. اتركه فارغًا لاستخدام item.';

  @override
  String get nodeConfigInputKeys => 'مفاتيح الإدخال (مفصولة بفواصل)';

  @override
  String get nodeConfigInputKeysHelp =>
      'مفاتيح الحالة التي تستهلكها هذه العقدة. تُستخدم لاستبدال العناصر النائبة في الموجّه.';

  @override
  String get nodeConfigRepos => 'المستودعات المطلوب استنساخها';

  @override
  String get nodeConfigReposHelp =>
      'المستودعات التي تُستنسخ وتُفهرس شفرتها عند بدء هذه العقدة محادثتها. تحديد كل المستودعات يستنسخها جميعًا (الافتراضي).';

  @override
  String get nodeConfigRepoBranchHint => 'الفرع (الافتراضي)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'الفرع الذي تُشتق منه كل نسخة عمل. اتركه فارغًا لاستخدام الفرع الافتراضي للمستودع — تحصل شجرة العمل على فرعها الخاص في كل الأحوال، فلا يصل ما يودعه الوكيل إلى هذا الفرع.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'العناصر الديناميكية المحتفظ بها: ⁨$entries⁩';
  }

  @override
  String get nodeConfigCreateConversation => 'فتح محادثة فيها';

  @override
  String get nodeConfigCreateConversationHelp =>
      'أبقِ هذا الخيار مطفأً عندما تتبعها عدة عقد وكلاء — كل واحدة تفتح تدفقها المسمى الخاص. فعّله عندما تتبعها عقدة وكيل واحدة، كي لا تعرض المساحة محادثة بلا عنوان بجانبها.';

  @override
  String get nodeConfigConversationTitle => 'اسم المحادثة';

  @override
  String get nodeConfigConversationTitleHelp =>
      'أعطِ عقدة الوكيل التالية الاسم نفسه فيعملا في تدفق واحد. القيمة الافتراضية هي تسمية العقدة.';

  @override
  String get nodeConfigSpaceName => 'اسم المساحة';

  @override
  String get nodeConfigSpaceNameHelp =>
      'اسم المساحة التي تفتحها هذه العقدة. يدعم عناصر الحالة النائبة نفسها المتاحة في الموجّه. اتركه فارغًا لاستخدام تسمية العقدة.';

  @override
  String get nodeConfigSpaceNameHint => 'مراجعة ⁨pr_number⁩';

  @override
  String get nodeConfigStreamTitle => 'اسم المحادثة';

  @override
  String get nodeConfigStreamTitleHelp =>
      'التدفق المسمى الذي يعمل فيه وكيل هذه العقدة داخل المساحة. يدعم عناصر الحالة النائبة نفسها المتاحة في الموجّه. اتركه فارغًا فيهبط الدور في المحادثة الدائمة للمساحة، حيث يتداخل كل الوكلاء عند التوزيع المتوازي.';

  @override
  String get nodeConfigConversationTitleHint => 'تحليل البنية المعمارية';

  @override
  String get nodeConfigOutputKey => 'مفتاح الإخراج';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'تقرأها الخطوات اللاحقة بالشكل $reference.';
  }

  @override
  String get variableInsert => 'إدراج متغير';

  @override
  String get variableNoMatch => 'لا يطابق أي متغير';

  @override
  String get variableSourceStep => 'مخرجات الخطوات';

  @override
  String get variableSourceInput => 'مدخلات التشغيل';

  @override
  String get variableSourceTrigger => 'المشغّل';

  @override
  String get variableSourceRun => 'كل تشغيل';

  @override
  String get variableSourceLoop => 'هذه الحلقة';

  @override
  String variableFromStep(String step) {
    return 'كتبتها الخطوة $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'أرسلها المشغّل $trigger';
  }

  @override
  String get variableFromTriggerAny => 'أرسلها المشغّل';

  @override
  String variableFromInput(String input) {
    return 'مدخل التشغيل $input، يُملأ للتشغيل اليدوي';
  }

  @override
  String get variableFromRun => 'تُعيَّن لكل تشغيل';

  @override
  String get variableFromLoop => 'العنصر الذي تعمل عليه هذه الحلقة حاليًا';

  @override
  String get variableMayBeMissing =>
      'ليس كل تشغيل يحتويها. تُقرأ فارغة عند غيابها.';

  @override
  String get variableUnknown =>
      'لا توفرها أي خطوة قبل هذه الخطوة. تُقرأ فارغة.';

  @override
  String get variableUnverified =>
      'غير مدرجة لهذه الخطوة. تُقرأ فارغة ما لم يرسلها المشغّل.';

  @override
  String variableNotUpstream(String step) {
    return 'الخطوة $step تكتبها، لكنها لا تعمل قبل هذه الخطوة. صِل تلك الخطوة في المسار الأعلى.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'غير متاحة هنا: $names';
  }

  @override
  String get variableTypeText => 'نص';

  @override
  String get variableTypeNumber => 'رقم';

  @override
  String get variableTypeBoolean => 'صحيح أو خطأ';

  @override
  String get variableTypeList => 'قائمة';

  @override
  String get variableTypeObject => 'كائن';

  @override
  String get nodeConfigPrompt => 'قالب الموجّه';

  @override
  String get nodeConfigPromptHelp =>
      'استخدم عناصر نائبة بأقواس مزدوجة لسحب القيم من الحالة وقت التشغيل.';

  @override
  String get nodeConfigScript => 'سكربت Bash';

  @override
  String get nodeConfigScriptHelp =>
      'يعمل عبر ⁨bash -c⁩ داخل عزل نظام التشغيل. يحمل ⁨GH_TOKEN⁩ و⁨GITHUB_TOKEN⁩ رمزًا للقراءة فقط للمستودع المرتبط. تُقتبس العناصر النائبة وتُستبدل قبل التنفيذ.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'مفتاح التوجيه من $source';
  }

  @override
  String get conditionSectionTitle => 'الشرط';

  @override
  String get conditionMode => 'الوضع';

  @override
  String get conditionModeFilesAny => 'وجود ملف/ملفات — أي منها';

  @override
  String get conditionModeFilesAll => 'وجود الملفات — كلها';

  @override
  String get conditionModeComparison => 'مقارنة';

  @override
  String get conditionModeSwitch => 'تفريع';

  @override
  String get conditionFilePaths => 'مسارات الملفات';

  @override
  String get conditionFilePathsAnyHelp =>
      'مسار واحد في كل سطر، نسبةً إلى الدليل الأساسي. يوجَّه إلى «صحيح» عند وجود أي منها.';

  @override
  String get conditionFilePathsAllHelp =>
      'مسار واحد في كل سطر، نسبةً إلى الدليل الأساسي. يوجَّه إلى «صحيح» فقط عند وجودها كلها.';

  @override
  String get conditionBaseKey => 'مفتاح الدليل الأساسي';

  @override
  String get conditionBaseKeyHelp =>
      'مفتاح الحالة الذي يحمل الدليل الذي تُحل المسارات نسبةً إليه (الافتراضي ⁨repo_local_path⁩).';

  @override
  String get conditionRecursive => 'البحث في الأدلة الفرعية';

  @override
  String get conditionNegate => 'عكس: التوجيه إلى «صحيح» عند الغياب';

  @override
  String get conditionLeft => 'القيمة اليسرى';

  @override
  String get conditionOperator => 'المعامل';

  @override
  String get conditionRight => 'القيمة اليمنى';

  @override
  String get conditionSwitchKey => 'التفريع حسب مفتاح الحالة';

  @override
  String get conditionCases => 'الحالات (مفصولة بفواصل)';

  @override
  String get conditionCasesHelp =>
      'مفاتيح التوجيه التي تُطابَق مع القيمة، بالترتيب.';

  @override
  String get conditionDefaultCase => 'الحالة الافتراضية';

  @override
  String get triggerManualHelp => 'الإظهار في صفحة التشغيل والبدء يدويًا.';

  @override
  String get triggerKindSchedule => 'وفق جدول';

  @override
  String get triggerScheduleExprLabel => 'الجدولة (cron أو ⁨every:seconds⁩)';

  @override
  String get triggerTimezoneLabel => 'المنطقة الزمنية (اختياري)';

  @override
  String get triggerCatchUpLabel => 'عند التشغيلات الفائتة';

  @override
  String get triggerCatchUpRunOnce => 'تشغيل مرة واحدة';

  @override
  String get triggerCatchUpSkip => 'تخطي';

  @override
  String get syncHealthTitle => 'سلامة المزامنة';

  @override
  String get syncHealthNeverSynced => 'لم تتم المزامنة قط';

  @override
  String get syncOutcomeOk => 'تمت المزامنة';

  @override
  String get syncOutcomeFailed => 'فشلت';

  @override
  String get syncOutcomeSkipped => 'تم تخطيها';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count إخفاقات متتالية';
  }

  @override
  String get triggerWebhookHelp =>
      'يُنشأ عنوان URL موقّع للويب هوك. ترسل الأنظمة الخارجية طلب POST إليه لبدء خط الأنابيب هذا.';

  @override
  String get triggerWebhookPathLabel => 'مسار الويب هوك';

  @override
  String get triggerMatchStatusLabel => 'فقط عندما تكون الحالة';

  @override
  String get triggerSummaryNone => 'لا مشغّلات';

  @override
  String triggerEverySeconds(int seconds) {
    return 'كل $seconds ثانية';
  }

  @override
  String get triggerEventManual => 'تشغيل يدوي';

  @override
  String get triggerEventSchedule => 'جدولة';

  @override
  String get triggerEventPrStatusChanged => 'تغيّرت حالة PR';

  @override
  String get triggerEventExternalPr => 'فُتح PR خارجي';

  @override
  String get triggerEventPrPublished => 'نُشر PR';

  @override
  String get triggerEventPrMerged => 'دُمج PR';

  @override
  String get triggerEventRepoAdded => 'أُضيف مستودع';

  @override
  String get triggerEventCodeGraphWatch => 'تغيير ملف';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف متغيّر',
      many: '$count ملفًا متغيّرًا',
      few: '$count ملفات متغيّرة',
      two: 'ملفان متغيّران',
      one: 'ملف واحد متغيّر',
      zero: '$count ملف متغيّر',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '⁨+$count⁩ أخرى';
  }

  @override
  String get pipelineRunCauseRescan => 'تغيّر على القرص';

  @override
  String get pipelineRunCauseInitial => 'أول فهرسة لنسخة العمل هذه';

  @override
  String get triggerEventMessageReceived => 'استلام رسالة';

  @override
  String get triggerEventTicketCompleted => 'اكتملت تذكرة';

  @override
  String get triggerEventTicketFailed => 'فشلت تذكرة';

  @override
  String get triggerEventTicketCancelled => 'أُلغيت تذكرة';

  @override
  String get triggerEventBudgetCrossed => 'تم تجاوز عتبة الميزانية';

  @override
  String get nodeLibrarySearchHint => 'البحث في العقد';

  @override
  String get nodeLibraryNoMatches => 'لا عقد مطابقة';

  @override
  String get nodeCategoryFlow => 'التدفق والمنطق';

  @override
  String get nodeCategoryPr => 'مراجعة PR';

  @override
  String get nodeCategoryAgents => 'الوكلاء';

  @override
  String get nodeCategoryMessaging => 'المراسلة';

  @override
  String get nodeCategoryCode => 'الكود';

  @override
  String get triggerDisabledTag => 'مطفأ';

  @override
  String get pipelineInputTypeRepo => 'مستودع';

  @override
  String get pipelineRunNoRepos => 'لا مستودعات في مساحة العمل هذه بعد.';

  @override
  String get ticketingProvider => 'مزوّد التذاكر';

  @override
  String get connectGitHubAndTicketing =>
      'اربط مستضيف كود ليتمكن Control Center من قراءة طلبات السحب والمشكلات والمراجعات الخاصة بك. بيانات الاعتماد يحتفظ بها خادمك، لا هذا الجهاز أبدًا.';

  @override
  String get triggerEventTicketAssigned => 'إسناد تذكرة';

  @override
  String get triggerEventTicketCreated => 'تم إنشاء تذكرة';

  @override
  String get triggerEventTicketStatusChanged => 'تغيرت حالة التذكرة';

  @override
  String get triggerEventMeetingRecordingStopped => 'توقف تسجيل الاجتماع';

  @override
  String get triggerEventSkillUpdated => 'تم تحديث المهارة';

  @override
  String get triggerEventSpaceDeleted => 'تم حذف المساحة';

  @override
  String get triggerEventSpaceArchived => 'تمت أرشفة المساحة';

  @override
  String get triggerEventSpaceProvisioningChanged => 'تغيّر تجهيز المساحة';

  @override
  String get triggerEventPrHeadChanged => 'تغيّر رأس PR';

  @override
  String get triggerEventEnvironmentStatusChanged => 'تغيّرت حالة البيئة';

  @override
  String get triggerEventEnvironmentReady => 'البيئة جاهزة';

  @override
  String get triggerEventEnvironmentDestroyed => 'أُزيلت البيئة';

  @override
  String get triggerEventEnvironmentProcessExited => 'انتهت عملية في البيئة';

  @override
  String get triggerExternalPrHelp =>
      'طلب سحب فُتح على مضيف الشفرة، وليس من Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'طلب سحب فُتح من Control Center أو بواسطة وكيل.';

  @override
  String get triggerPrStatusChangedHelp =>
      'دُمج أو أُغلق أو فُتح أو أُعيد فتحه أو وُوفق عليه. صفِّ حسب الحالة في اللوحة.';

  @override
  String get triggerPrMergedHelp =>
      'فقط عند دمج طلب السحب، وليس عند إغلاقه أو إعادة فتحه.';

  @override
  String get triggerRepoAddedHelp => 'يُربط مستودع بهذا مساحة العمل.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'يتغيّر ملف في مستودع مرتبط على القرص.';

  @override
  String get triggerMessageReceivedHelp => 'تصل رسالة جديدة في مساحة.';

  @override
  String get triggerTicketCreatedHelp => 'يُنشأ تذكرة في مساحة العمل هذه.';

  @override
  String get triggerTicketStatusChangedHelp => 'تنتقل تذكرة بين الحالات.';

  @override
  String get triggerTicketCompletedHelp => 'تكتمل تذكرة بنجاح.';

  @override
  String get triggerTicketFailedHelp =>
      'فشل تشغيل وكيل وتُعلَّم التذكرة كفاشلة.';

  @override
  String get triggerTicketCancelledHelp => 'تُلغى تذكرة ولن تُتابع.';

  @override
  String get triggerBudgetCrossedHelp => 'يُتجاوز حد إنفاق لمساحة العمل.';

  @override
  String get triggerTicketAssignedHelp =>
      'تُسند تذكرة إلى شخص أو وكيل أو فريق.';

  @override
  String get triggerMeetingRecordingStoppedHelp => 'ينتهي تسجيل اجتماع.';

  @override
  String get triggerSkillUpdatedHelp => 'يُثبَّت مهارة أو تُحدَّث.';

  @override
  String get triggerSpaceDeletedHelp => 'تُحذف مساحة محادثة.';

  @override
  String get triggerSpaceArchivedHelp => 'تُؤرشف مساحة محادثة.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'يبدأ تجهيز أشجار عمل المساحة أو ينتهي أو يفشل.';

  @override
  String get triggerPrHeadChangedHelp =>
      'تُدفع إيداعات جديدة إلى طلب سحب مفتوح.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'تنتقل بيئة مساحة إلى حالة جديدة.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'بدأت بيئة مساحة وأصبحت جاهزة للاستخدام.';

  @override
  String get triggerEnvironmentDestroyedHelp => 'تُزال بيئة مساحة.';

  @override
  String get triggerEnvironmentProcessExitedHelp => 'تنتهي عملية تشغّلها بيئة.';

  @override
  String get navTickets => 'التذاكر';

  @override
  String get ticketsTitle => 'التذاكر';

  @override
  String get newTicket => 'تذكرة جديدة';

  @override
  String get noTicketsYet => 'لا تذاكر بعد';

  @override
  String get addCollaborator => 'إضافة متعاون';

  @override
  String get noCollaborators => 'لا متعاونين بعد';

  @override
  String get linkedPullRequests => 'طلبات السحب المرتبطة';

  @override
  String get noLinkedPullRequests => 'لا طلبات سحب مرتبطة بعد';

  @override
  String get stopAgent => 'إيقاف الوكيل';

  @override
  String get ticketProperties => 'الخصائص';

  @override
  String get ticketTabIssue => 'المشكلة';

  @override
  String get ticketSelectPrompt => 'حدد تذكرة لعرض تفاصيلها';

  @override
  String get unassigned => 'غير مُسنَدة';

  @override
  String get ticketStatusBacklog => 'الأعمال المتراكمة';

  @override
  String get ticketStatusOpen => 'للتنفيذ';

  @override
  String get ticketStatusInProgress => 'قيد التنفيذ';

  @override
  String get ticketStatusInReview => 'قيد المراجعة';

  @override
  String get ticketStatusDone => 'منجزة';

  @override
  String get ticketStatusBlocked => 'متعثرة';

  @override
  String get ticketStatusFailed => 'فشلت';

  @override
  String get ticketStatusCancelled => 'أُلغيت';

  @override
  String get notificationTicketAssigned => 'تم إسناد تذكرة';

  @override
  String get notificationTicketStatusChanged => 'تغيّرت حالة التذكرة';

  @override
  String get priority => 'الأولوية';

  @override
  String get status => 'الحالة';

  @override
  String get assignee => 'المُسنَد إليه';

  @override
  String get labels => 'التسميات';

  @override
  String get noLabelsYet => 'لا تسميات بعد';

  @override
  String get clearLabels => 'مسح التسميات';

  @override
  String get pipelineStepAgentActivity => 'نشاط الوكيل';

  @override
  String get runStatusCompleted => 'مكتمل';

  @override
  String get runStatusQueued => 'في قائمة الانتظار';

  @override
  String get ticketDescription => 'الوصف';

  @override
  String get ticketPriorityNone => 'بلا';

  @override
  String get ticketPriorityUrgent => 'عاجلة';

  @override
  String get ticketPriorityHigh => 'مرتفعة';

  @override
  String get ticketPriorityMedium => 'متوسطة';

  @override
  String get ticketPriorityLow => 'منخفضة';

  @override
  String get ticketViewList => 'قائمة';

  @override
  String get ticketViewBoard => 'لوحة';

  @override
  String get ticketTitlePlaceholder => 'عنوان المشكلة';

  @override
  String get ticketDescriptionPlaceholder => 'أضف وصفًا…';

  @override
  String get createMore => 'إنشاء المزيد';

  @override
  String selectedCount(int count) {
    return '$count محددة';
  }

  @override
  String get clearSelection => 'مسح التحديد';

  @override
  String get bulkDeleteTitle => 'حذف التذاكر';

  @override
  String bulkDeleteMessage(int count) {
    return 'هل تريد حذف $count من التذاكر المحددة؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String get assignTo => 'إسناد إلى…';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsTooltip => 'الإشعارات';

  @override
  String get notificationsEmpty => 'اطلعت على كل شيء';

  @override
  String notificationsUnreadCount(int count) {
    return '$count غير مقروءة';
  }

  @override
  String get notificationsMarkRead => 'وضع علامة مقروء';

  @override
  String get notificationsMarkUnread => 'وضع علامة غير مقروء';

  @override
  String get notificationsEntryActions => 'إجراءات الإشعار';

  @override
  String get markAllRead => 'وضع علامة مقروء على الكل';

  @override
  String get noWorkspace => 'لا مساحة عمل';

  @override
  String get selectWorkspace => 'حدد مساحة عمل';

  @override
  String get navMemory => 'الذاكرة';

  @override
  String get memoryTabFacts => 'الحقائق';

  @override
  String get memoryTabPolicies => 'السياسات';

  @override
  String get memoryGraphShowFacts => 'إظهار الحقائق';

  @override
  String get memoryGraphHideFacts => 'إخفاء الحقائق';

  @override
  String get memoryGraphExpandAll => 'توسيع كل الحقائق';

  @override
  String get memoryGraphCollapseAll => 'طي كل الحقائق';

  @override
  String get memoryTabGraph => 'شبكة المعرفة';

  @override
  String get memoryNoWorkspace => 'حدد مساحة عمل لعرض ذاكرتها.';

  @override
  String get searchArticles => 'البحث في المقالات';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterUnread => 'غير المقروءة';

  @override
  String get filterSaved => 'المحفوظة';

  @override
  String get saveArticle => 'حفظ المقال';

  @override
  String get removeFromSaved => 'إزالة من المحفوظات';

  @override
  String get filterBySource => 'تصفية حسب المصدر';

  @override
  String get viewAsList => 'عرض قائمة';

  @override
  String get viewAsGrid => 'عرض شبكة';

  @override
  String get noMatchingArticles => 'لا مقالات مطابقة';

  @override
  String get noMatchingArticlesBody => 'جرّب بحثًا مختلفًا أو مرشح مصدر آخر.';

  @override
  String get allCaughtUp => 'اطلعت على كل شيء';

  @override
  String get allCaughtUpBody => 'لا مقالات غير مقروءة — عُد لاحقًا.';

  @override
  String get openArticlesInAppDescription =>
      'افتح الروابط في القارئ المدمج بدلًا من متصفحك الافتراضي.';

  @override
  String get blockAdsTrackersDescription =>
      'أزل الإعلانات والمتتبعات ولافتات ملفات تعريف الارتباط من المقالات التي تفتحها في القارئ.';

  @override
  String get agentQuestionHeader => 'سؤال لك';

  @override
  String get agentQuestionAnsweredLabel => 'تمت الإجابة';

  @override
  String get agentQuestionFreeformHint => 'اكتب إجابتك…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'السؤال $index من $count';
  }

  @override
  String get agentQuestionSkip => 'تخطي';

  @override
  String get agentQuestionSkippedLabel => 'تم التخطي';

  @override
  String get agentQuestionTimedOutLabel => 'انتهت المهلة';

  @override
  String get agentQuestionTimeLeft => 'الوقت المتبقي للإجابة';

  @override
  String get agentQuestionFreeformOptionHint => 'صِف الأمر بكلماتك…';

  @override
  String get reviewRequested => 'طُلبت مراجعة';

  @override
  String get noRepositoriesConfigured => 'لا مستودعات مُعدّة';

  @override
  String openedAgo(String age) {
    return 'فُتح $age';
  }

  @override
  String prTimelineOpened(String author) {
    return 'فتح ⁨$author⁩ طلب السحب هذا';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إيداع',
      many: '$count إيداعًا',
      few: '$count إيداعات',
      two: 'إيداعين',
      one: 'إيداع واحد',
      zero: '$count إيداع',
    );
    return 'فتح ⁨$author⁩ طلب السحب هذا مع $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return 'طلب ⁨$actor⁩ مراجعة من ⁨$reviewers⁩';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return 'أزال ⁨$actor⁩ طلب المراجعة الموجّه إلى ⁨$reviewers⁩';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return 'طلب ⁨$actor⁩ مراجعة من ⁨$requested⁩ وأزال طلب المراجعة الموجّه إلى ⁨$removed⁩';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'التسميات',
      one: 'التسمية',
    );
    return 'أضاف ⁨$actor⁩ ⁨$labels⁩ $_temp0';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'التسميات',
      one: 'التسمية',
    );
    return 'أزال ⁨$actor⁩ ⁨$labels⁩ $_temp0';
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
      other: 'التسميات',
      one: 'التسمية',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'التسميات',
      one: 'التسمية',
    );
    return 'أضاف ⁨$actor⁩ ⁨$added⁩ $_temp0 وأزال ⁨$removed⁩ $_temp1';
  }

  @override
  String prTimelineCommitted(String author) {
    return 'أودع ⁨$author⁩';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إيداع',
      many: '$count إيداعًا',
      few: '$count إيداعات',
      two: 'إيداعين',
      one: 'إيداعًا واحدًا',
      zero: '$count إيداع',
    );
    return 'دفع ⁨$author⁩ $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return 'وافق ⁨$author⁩ على هذه التغييرات';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return 'طلب ⁨$author⁩ تغييرات';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعليقًا',
      many: '$count تعليقًا',
      few: '$count تعليقات',
      two: 'تعليقين',
      one: 'تعليقًا واحدًا',
      zero: 'لا تعليقات',
    );
    return 'وافق ⁨$author⁩ على هذه التغييرات وترك $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعليقًا',
      many: '$count تعليقًا',
      few: '$count تعليقات',
      two: 'تعليقين',
      one: 'تعليقًا واحدًا',
      zero: 'لا تعليقات',
    );
    return 'طلب ⁨$author⁩ تغييرات وترك $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعليقًا',
      many: '$count تعليقًا',
      few: '$count تعليقات',
      two: 'تعليقين',
      one: 'تعليقًا واحدًا',
      zero: 'لا تعليقات',
    );
    return 'راجع ⁨$author⁩ وترك $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return 'راجع ⁨$author⁩';
  }

  @override
  String get prTimelineSomeone => 'شخص ما';

  @override
  String get prHiddenCommentAbuse =>
      'تم وضع علامة على هذا التعليق بوصفه إساءة.';

  @override
  String get prHiddenCommentOffTopic =>
      'تم وضع علامة على هذا التعليق بوصفه خارج الموضوع.';

  @override
  String get prHiddenCommentOutdated =>
      'تم وضع علامة على هذا التعليق بوصفه قديمًا.';

  @override
  String get prHiddenCommentResolved =>
      'تم وضع علامة على هذا التعليق بوصفه محلولًا.';

  @override
  String get prHiddenCommentDuplicate =>
      'تم وضع علامة على هذا التعليق بوصفه مكررًا.';

  @override
  String get prHiddenCommentSpam =>
      'تم وضع علامة على هذا التعليق بوصفه بريدًا مزعجًا.';

  @override
  String get prHiddenCommentLowQuality =>
      'تم وضع علامة على هذا التعليق بوصفه منخفض الجودة.';

  @override
  String get prHiddenCommentOther =>
      'تم وضع علامة على هذا التعليق بوصفه مخفيًا.';

  @override
  String get prHiddenCommentShow => 'إظهار التعليق';

  @override
  String get prHiddenCommentHide => 'إخفاء التعليق';

  @override
  String updatedAgo(String age) {
    return 'حُدّث $age';
  }

  @override
  String get checksPassing => 'الفحوصات ناجحة';

  @override
  String get checksRunning => 'الفحوصات قيد التشغيل';

  @override
  String get needsYourReview => 'بحاجة إلى مراجعتك';

  @override
  String get checks => 'الفحوصات';

  @override
  String get noReviewersAssigned => 'لا مراجعون معيّنون';

  @override
  String get noAssignees => 'لا مُسنَد إليهم';

  @override
  String get loadingEllipsis => 'جارٍ التحميل…';

  @override
  String get loadingChecks => 'جارٍ تحميل الفحوصات…';

  @override
  String get noChecksYet => 'لم تُشغَّل أي فحوصات بعد';

  @override
  String get noChangesToReview => 'لا توجد تغييرات للمراجعة';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فحص فاشل',
      many: '$count فحصًا فاشلًا',
      few: '$count فحوص فاشلة',
      two: 'فحصان فاشلان',
      one: 'فحص واحد فاشل',
      zero: 'لا فحص فاشل',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فحص قيد التشغيل',
      many: '$count فحصًا قيد التشغيل',
      few: '$count فحوص قيد التشغيل',
      two: 'فحصان قيد التشغيل',
      one: 'فحص واحد قيد التشغيل',
      zero: 'لا فحص قيد التشغيل',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فحص متخطّى',
      many: '$count فحصًا متخطّى',
      few: '$count فحوص متخطّاة',
      two: 'فحصان متخطّيان',
      one: 'فحص واحد متخطّى',
      zero: 'لا فحص متخطّى',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فحص ملغى',
      many: '$count فحصًا ملغى',
      few: '$count فحوص ملغاة',
      two: 'فحصان ملغيان',
      one: 'فحص واحد ملغى',
      zero: 'لا فحص ملغى',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فحص محايد',
      many: '$count فحصًا محايدًا',
      few: '$count فحوص محايدة',
      two: 'فحصان محايدان',
      one: 'فحص واحد محايد',
      zero: 'لا فحص محايد',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فحص ناجح',
      many: '$count فحصًا ناجحًا',
      few: '$count فحوص ناجحة',
      two: 'فحصان ناجحان',
      one: 'فحص واحد ناجح',
      zero: 'لا فحص ناجح',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'فتح كل الفحوصات';

  @override
  String get prChecksFixWithAgent => 'إصلاح الكل باستخدام وكيل';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فحص فاشل إضافي',
      many: '$count فحصًا فاشلًا إضافيًا',
      few: '$count فحوص فاشلة إضافية',
      two: 'فحصان فاشلان إضافيان',
      one: 'فحص فاشل واحد إضافي',
      zero: 'لا فحص فاشل إضافي',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'انتهت مهلته';

  @override
  String get prCheckConclusionActionRequired => 'يتطلب إجراءً';

  @override
  String get prCheckRerun => 'إعادة التشغيل';

  @override
  String prCheckRerunNamed(String name) {
    return 'إعادة تشغيل $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'تعذّرت إعادة تشغيل $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'لا يمكن إعادة تشغيل هذا الفحص من هنا. يمكن فقط إعادة تشغيل مهمة GitHub Actions فاشلة أو ملغاة من أحدث إيداع.';

  @override
  String get prCheckRerunForbidden =>
      'لم تسمح GitHub بإعادة التشغيل. تحتاج إلى صلاحية الكتابة في المستودع، ويحتاج تطبيق GitHub إلى صلاحية القراءة والكتابة في Actions.';

  @override
  String get showMore => 'عرض المزيد';

  @override
  String get showLess => 'عرض أقل';

  @override
  String get backToPullRequests => 'العودة إلى طلبات السحب';

  @override
  String get pullRequestNotFound => 'لم يتم العثور على طلب السحب';

  @override
  String get pullRequestNotFoundBody => 'ربما تم دمجه أو إغلاقه أو نقله.';

  @override
  String get couldntLoadPullRequest => 'تعذر تحميل طلب السحب هذا';

  @override
  String get showDetails => 'عرض التفاصيل';

  @override
  String get noDescriptionProvided => 'لم يتم تقديم وصف.';

  @override
  String get factsHint => 'ستظهر الحقائق هنا مع تعلّم وكلائك.';

  @override
  String get noFactsMatch => 'لا توجد حقائق مطابقة لبحثك';

  @override
  String get memoryLoadError => 'تعذر تحميل الذاكرة';

  @override
  String get sortRecent => 'الأحدث';

  @override
  String get sortConfidence => 'الثقة';

  @override
  String get confidenceTooltip =>
      'مدى تأكد الوكلاء من صحة هذه الحقيقة، من 0 إلى 100%.';

  @override
  String get supersededTooltip => 'حلّت حقيقة أحدث محل هذه الحقيقة.';

  @override
  String get domain => 'المجال';

  @override
  String get fitToView => 'ملاءمة العرض';

  @override
  String get project => 'المشروع';

  @override
  String get newProject => 'مشروع جديد';

  @override
  String get editProject => 'تحرير المشروع';

  @override
  String get deleteProject => 'حذف المشروع';

  @override
  String get noProject => 'بدون مشروع';

  @override
  String get allTickets => 'كل التذاكر';

  @override
  String get projectNamePlaceholder => 'اسم المشروع';

  @override
  String get projectDescriptionPlaceholder => 'الوصف (اختياري)';

  @override
  String get projectColorLabel => 'اللون';

  @override
  String get noProjectsYet => 'لا توجد مشاريع بعد';

  @override
  String get projectTicketsEmpty => 'لا توجد تذاكر في هذا المشروع بعد';

  @override
  String get createProject => 'إنشاء مشروع';

  @override
  String projectProgress(int done, int total) {
    return 'اكتمل $done من $total';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'هل تريد حذف \"$name\"؟ يتم الاحتفاظ بتذاكره وإزالتها من المشروع.';
  }

  @override
  String get projectStatusActive => 'نشط';

  @override
  String get projectStatusCompleted => 'مكتمل';

  @override
  String get projectStatusArchived => 'مؤرشف';

  @override
  String get markProjectCompleted => 'تحديد كمكتمل';

  @override
  String get markProjectActive => 'تحديد كنشط';

  @override
  String get archiveProject => 'أرشفة';

  @override
  String get restoreProject => 'استعادة';

  @override
  String get relations => 'العلاقات';

  @override
  String get relateTo => 'ربط مع';

  @override
  String get relationSubIssueOf => 'مشكلة فرعية من…';

  @override
  String get relationParentOf => 'أصل لـ…';

  @override
  String get relationBlockedBy => 'محظورة بواسطة…';

  @override
  String get relationBlocking => 'تحظر…';

  @override
  String get relationRelatedTo => 'مرتبطة بـ…';

  @override
  String get relationDuplicateOf => 'تكرار لـ…';

  @override
  String get relationGroupParent => 'الأصل';

  @override
  String get relationGroupSubIssues => 'المشكلات الفرعية';

  @override
  String get relationGroupBlockedBy => 'محظورة بواسطة';

  @override
  String get relationGroupBlocking => 'تحظر';

  @override
  String get relationGroupRelated => 'مرتبطة';

  @override
  String get relationGroupDuplicateOf => 'تكرار لـ';

  @override
  String get relationGroupDuplicatedBy => 'مكرَّرة بواسطة';

  @override
  String get copyId => 'نسخ ID';

  @override
  String get ticketIdCopied => 'تم نسخ ID التذكرة';

  @override
  String get searchTicketsHint => 'البحث في التذاكر…';

  @override
  String get noMatchingTickets => 'لا توجد تذاكر مطابقة';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR',
      many: '$prs PR',
      few: '$prs PR',
      two: '$prs PR',
      one: 'PR واحد',
      zero: 'لا PR',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos مستودع',
      many: '$repos مستودعًا',
      few: '$repos مستودعات',
      two: 'مستودعين',
      one: 'مستودع واحد',
      zero: '0 مستودع',
    );
    return '$_temp0 بانتظار مراجعتك في $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'أعد تسمية مساحة العمل وغيّر شعارها — اختر واحدة من القائمة الجانبية لتحريرها.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos مستودعًا',
      many: '$repos مستودعًا',
      few: '$repos مستودعات',
      two: 'مستودعان',
      one: 'مستودع واحد',
      zero: 'لا مستودعات',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members عضوًا',
      many: '$members عضوًا',
      few: '$members أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'الأعضاء';

  @override
  String get identity => 'الهوية';

  @override
  String get uploadImage => 'رفع صورة';

  @override
  String get failedToSaveLogo =>
      'تعذر حفظ صورة الشعار. تأكد من أن التطبيق يمكنه قراءة الملف المحدد.';

  @override
  String get workspaceLogoHint =>
      'PNG أو JPG أو GIF حتى 2 ميجابايت. وإلا فسنستخدم الحرف الأول من اسم مساحة العمل.';

  @override
  String get workspaceNameFieldHelp =>
      'يظهر في مبدّل المساحات وشريط التنقل وعلى كل شاشة.';

  @override
  String get dangerZone => 'منطقة الخطر';

  @override
  String get deleteThisWorkspace => 'حذف مساحة العمل هذه';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'يزيل $name نهائيًا مع اتصالات المستودعات والوكلاء والذاكرة الخاصة بها. لا يمكن التراجع عن هذا.';
  }

  @override
  String get discard => 'تجاهل';

  @override
  String discardChangesQuestion(String name) {
    return 'هل تريد تجاهل التغييرات غير المحفوظة في $name؟';
  }

  @override
  String get workspaceUpdated => 'تم تحديث مساحة العمل';

  @override
  String get editTitle => 'تحرير العنوان';

  @override
  String get editDescription => 'تحرير الوصف';

  @override
  String get addDescription => 'إضافة وصف';

  @override
  String get prTitlePlaceholder => 'العنوان';

  @override
  String get prBodyPlaceholder => 'اترك وصفًا';

  @override
  String get write => 'كتابة';

  @override
  String get overview => 'نظرة عامة';

  @override
  String get noFilesChanged => 'لم يتم تغيير أي ملفات';

  @override
  String get diff => 'الفروق';

  @override
  String get preview => 'معاينة';

  @override
  String get imageDiffModeTwoUp => 'جنباً إلى جنب';

  @override
  String get imageDiffModeSwipe => 'تمرير';

  @override
  String get imageDiffModeDifference => 'الفرق';

  @override
  String imageDiffChangedPercent(String percent) {
    return 'تغير $percent٪';
  }

  @override
  String get imageDiffPictures => 'صور';

  @override
  String get imageDiffSource => 'المصدر';

  @override
  String get imageDiffDeleted => 'محذوف';

  @override
  String get imageDiffAdded => 'مضاف';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'ع: ${width}px | ص: ${height}px';
  }

  @override
  String get outdated => 'قديم';

  @override
  String get outdatedComments => 'تعليقات قديمة';

  @override
  String outdatedCountLabel(int count) {
    return '$count قديمة';
  }

  @override
  String get prTemplateLabel => 'القالب';

  @override
  String get prTemplateDefault => 'افتراضي';

  @override
  String get addReviewers => 'إضافة مراجعين';

  @override
  String get reRequestReview => 'إعادة طلب المراجعة';

  @override
  String reRequestReviewFor(String label) {
    return 'إعادة طلب المراجعة من $label';
  }

  @override
  String get addAssignees => 'إضافة معيّنين';

  @override
  String get addLabels => 'إضافة التسميات';

  @override
  String get searchLabels => 'البحث في التسميات…';

  @override
  String get noMatchingLabels => 'لا توجد تسميات مطابقة';

  @override
  String removeLabel(String label) {
    return 'إزالة $label';
  }

  @override
  String get searchUsers => 'البحث عن أشخاص…';

  @override
  String get searchReviewers => 'البحث عن أشخاص وفرق…';

  @override
  String get usersSectionLabel => 'الأشخاص';

  @override
  String get userStatusBusy => 'مشغول';

  @override
  String get teamsSectionLabel => 'الفرق';

  @override
  String get suggestedReviewers => 'مراجعون مقترحون';

  @override
  String get noMatchingUsers => 'لا يوجد أشخاص مطابقون';

  @override
  String get noMatchingReviewers => 'لا توجد نتائج مطابقة';

  @override
  String get requiredByCodeOwners => 'مطلوب من مالكي الكود';

  @override
  String get reviewRequestedWhenReady =>
      'تُطلب المراجعة بعد وضع علامة «جاهز للمراجعة»';

  @override
  String get codeOwnerOfFile => 'أنت مالك الكود لهذا الملف';

  @override
  String get prFilterOwnedFilesOnly => 'فقط الملفات التي أنا مالك الكود لها';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'عبر ⁨$login⁩';
  }

  @override
  String get team => 'فريق';

  @override
  String get markdownBold => 'غامق';

  @override
  String get markdownItalic => 'مائل';

  @override
  String get markdownHeading => 'عنوان';

  @override
  String get markdownBulletList => 'قائمة نقطية';

  @override
  String get markdownChecklist => 'قائمة تحقق';

  @override
  String get markdownCode => 'كود';

  @override
  String get markdownLink => 'رابط';

  @override
  String get markdownQuote => 'اقتباس';

  @override
  String get markdownTabIndentHint =>
      'يُدرج Tab هنا مسافة بادئة. اضغط Esc، ثم Tab للانتقال إلى عنصر التحكم التالي.';

  @override
  String get messageAuthorYou => 'أنت';

  @override
  String systemMessageLabel(String content) {
    return 'النظام: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'إعادة محاولة رفع $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'تحديد $name';
  }

  @override
  String get linkPullRequest => 'ربط طلب السحب';

  @override
  String get addRelation => 'إضافة علاقة';

  @override
  String get playbackPosition => 'موضع التشغيل';

  @override
  String get prNewChangesRefreshDiff => 'تغييرات جديدة — تحديث الفرق';

  @override
  String get notificationsDeliverySchedule => 'جدول التسليم';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'كيفية تجميع الإشعارات غير العاجلة وتسليمها.';

  @override
  String get notificationsDeliveryRealtime => 'فوري';

  @override
  String get notificationsDeliveryEvery2Hours => 'كل ساعتين';

  @override
  String get notificationsDeliveryDailyDigest => 'ملخص يومي';

  @override
  String get notificationsQuietHours => 'ساعات الهدوء';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'يتم كتم الإشعارات غير العاجلة $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'تُسلَّم الإشعارات غير العاجلة في أي وقت.';

  @override
  String get toolCalls => 'استدعاءات الأدوات';

  @override
  String get markdownSupported => 'Markdown مدعوم';

  @override
  String get markdownAttachImages => 'انقر لإضافة صور';

  @override
  String failedToUpdateTitle(String error) {
    return 'تعذر تحديث العنوان: ⁨$error⁩';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'تعذر تحديث الوصف: ⁨$error⁩';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'تعذر تحديث المراجعين: ⁨$error⁩';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'تعذر تحديث المعيّنين: ⁨$error⁩';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'تعذّر تحديث التسميات: $error';
  }

  @override
  String get discardChangesConfirm => 'هل تريد تجاهل تغييراتك؟';

  @override
  String get newPr => 'PR جديد';

  @override
  String get openPullRequest => 'فتح طلب سحب';

  @override
  String get composePrSubtitle => 'من فرع دفعته بنفسك — دون أي وكلاء أو تذاكر';

  @override
  String get createAsDraft => 'إنشاء كمسودة';

  @override
  String get composePrPickBranches =>
      'اختر فرع الأساس وفرع المقارنة لمعاينة التغييرات.';

  @override
  String get composePrNothingToCompare => 'لا توجد تغييرات بين هذين الفرعين.';

  @override
  String get repository => 'المستودع';

  @override
  String get baseBranchLabel => 'الأساس';

  @override
  String get compareBranchLabel => 'المقارنة';

  @override
  String get selectBranch => 'اختر فرعًا';

  @override
  String get navMeetings => 'الاجتماعات';

  @override
  String get meetingsNoWorkspace => 'اختر مساحة عمل لعرض الاجتماعات.';

  @override
  String get meetingsEmpty => 'لا توجد اجتماعات بعد';

  @override
  String get meetingsEmptyHint =>
      'سجّل اجتماعك الأول — يبقى الصوت على هذا الجهاز ويحوّله الوكيل إلى ملاحظات وقرارات وبنود عمل.';

  @override
  String get meetingNotesHint =>
      'دوّن ملاحظات سريعة — يوسّعها الوكيل بعد الاجتماع.';

  @override
  String get meetingSpeakerMe => 'أنت';

  @override
  String get meetingStatusRecording => 'جارٍ التسجيل';

  @override
  String get meetingStatusPaused => 'متوقفة مؤقتًا';

  @override
  String get meetingStatusProcessing => 'قيد المعالجة';

  @override
  String get meetingStatusDone => 'تم';

  @override
  String get meetingStatusFailed => 'فشل';

  @override
  String get meetingsSubtitle =>
      'يُسجَّل ويُفرَّغ نصيًا على هذا الجهاز، ثم يلخّصه وكيل.';

  @override
  String get meetingsRecordMeeting => 'تسجيل اجتماع';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قيد المعالجة الآن',
      many: '$count قيد المعالجة الآن',
      few: '$count قيد المعالجة الآن',
      two: 'اثنان قيد المعالجة الآن',
      one: 'واحد قيد المعالجة الآن',
      zero: 'لا شيء قيد المعالجة الآن',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'فتح التسجيل';

  @override
  String get meetingTemplateShort => 'قالب';

  @override
  String get meetingsFilterAll => 'الكل';

  @override
  String get meetingsFilterDone => 'تم';

  @override
  String get meetingsFilterProcessing => 'قيد المعالجة';

  @override
  String get meetingsSearchHint => 'تصفية حسب العنوان أو الشخص أو التطبيق…';

  @override
  String get meetingsBucketToday => 'اليوم';

  @override
  String get meetingsBucketYesterday => 'أمس';

  @override
  String get meetingsBucketEarlierThisWeek => 'في وقت سابق هذا الأسبوع';

  @override
  String get meetingsBucketLastWeek => 'الأسبوع الماضي';

  @override
  String get meetingsBucketOlder => 'أقدم';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قرار',
      many: '$count قرارًا',
      few: '$count قرارات',
      two: 'قراران',
      one: 'قرار واحد',
      zero: 'لا قرارات',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total من بنود العمل';
  }

  @override
  String get meetingsTranscribing => 'جارٍ التفريغ والتلخيص…';

  @override
  String get meetingsOpenAction => 'فتح';

  @override
  String get meetingsStopProcessing => 'إيقاف';

  @override
  String get meetingsStillTranscribing =>
      'لا يزال التفريغ جاريًا — يظهر الملخص عند اكتماله.';

  @override
  String get meetingsNoMatch => 'لا توجد اجتماعات مطابقة';

  @override
  String get meetingsNoMatchHint => 'جرّب عامل تصفية أو كلمة بحث مختلفة.';

  @override
  String get meetingBackAllMeetings => 'كل الاجتماعات';

  @override
  String get meetingReRunSummary => 'إعادة تشغيل التلخيص';

  @override
  String get meetingExport => 'تصدير';

  @override
  String get meetingAugmentingBanner =>
      'جارٍ إثراء ملاحظاتك من التفريغ النصي — استخراج القرارات وبنود العمل…';

  @override
  String get meetingTabNotes => 'الملاحظات';

  @override
  String get meetingTabTranscript => 'التفريغ النصي';

  @override
  String get meetingTabActionItems => 'بنود العمل';

  @override
  String get meetingTabDecisions => 'القرارات';

  @override
  String get meetingNotesEnhancedToggle => 'محسَّنة';

  @override
  String get meetingNotesYoursToggle => 'ملاحظاتك';

  @override
  String get meetingEnhancedByAgent => 'حسّنها الوكيل · من التفريغ النصي';

  @override
  String get meetingEnhancedPending => 'لا يزال الوكيل يعمل على هذا الملخص.';

  @override
  String get meetingNotesEmpty => 'لا توجد ملاحظات محسَّنة بعد.';

  @override
  String get meetingNotesSavedLocally => 'محفوظة محليًا';

  @override
  String get meetingNotesSaving => 'جارٍ الحفظ…';

  @override
  String get meetingViewFullTranscript => 'عرض التفريغ النصي الكامل';

  @override
  String get meetingTranscriptSearchHint => 'البحث في التفريغ النصي…';

  @override
  String get meetingSpeakerEveryone => 'الجميع';

  @override
  String get meetingSpeakerOthers => 'آخرون';

  @override
  String get meetingTranscriptEmpty => 'لا يوجد تفريغ نصي بعد.';

  @override
  String get meetingActionItemsEmpty => 'لم تُستخرج أي بنود عمل.';

  @override
  String get meetingActionItemFrom => 'من هذا الاجتماع';

  @override
  String get meetingCreateTicket => 'إنشاء تذكرة';

  @override
  String meetingTicketCreated(String key) {
    return 'تم إنشاء التذكرة ⁨$key⁩ وإرسالها.';
  }

  @override
  String get meetingTicketFailed => 'تعذر إنشاء التذكرة.';

  @override
  String get meetingDecisionsEmpty => 'لم تُسجَّل أي قرارات.';

  @override
  String get meetingEditTitle => 'تحرير العنوان';

  @override
  String get meetingTitleLabel => 'العنوان';

  @override
  String get meetingAddActionItem => 'إضافة بند عمل';

  @override
  String get meetingEditActionItem => 'تحرير بند العمل';

  @override
  String get meetingDeleteActionItem => 'حذف بند العمل';

  @override
  String get meetingActionItemContentLabel => 'بند العمل';

  @override
  String get meetingActionItemContentHint => 'ما الذي يجب أن يحدث؟';

  @override
  String get meetingActionItemOwnerLabel => 'المالك';

  @override
  String get meetingActionItemOwnerHint => 'من المسؤول؟ (اختياري)';

  @override
  String get meetingAddDecision => 'إضافة قرار';

  @override
  String get meetingEditDecision => 'تحرير القرار';

  @override
  String get meetingDeleteDecision => 'حذف القرار';

  @override
  String get meetingDecisionContentLabel => 'القرار';

  @override
  String get meetingDecisionContentHint => 'ما الذي تقرر؟';

  @override
  String get meetingReRunStarted =>
      'جارٍ إعادة تشغيل الملخِّص على التفريغ النصي…';

  @override
  String get meetingReRunNoTranscript => 'لا يوجد تفريغ نصي لتلخيصه بعد.';

  @override
  String get meetingNotesEmptyDescription =>
      'أنشئها من التفريغ النصي، أو اكتب ملاحظاتك بنفسك.';

  @override
  String get meetingNotesGenerate => 'إنشاء الملاحظات';

  @override
  String get meetingNotesWriteOwn => 'اكتب ملاحظاتك';

  @override
  String get meetingNothingTranscribed => 'لم يُفرَّغ أي شيء.';

  @override
  String get meetingNothingTranscribedDescription =>
      'لا يوجد تفريغ نصي لتلخيصه، لكن يمكنك الاحتفاظ بملاحظاتك الخاصة.';

  @override
  String get meetingOverviewSpeakers => 'المتحدثون';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'يظهر وقت حديث كل متحدث بعد توفر التفريغ النصي.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count آخرون';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share من وقت الحديث، $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone => 'اكتملت جميع بنود العمل.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get meetingExportCopied =>
      'تم نسخ الملاحظات إلى الحافظة بتنسيق Markdown.';

  @override
  String get meetingExportSaved => 'تم تصدير الاجتماع.';

  @override
  String meetingExportFailed(String error) {
    return 'فشل التصدير: ⁨$error⁩';
  }

  @override
  String get meetingExportNothing => 'لا يوجد شيء للتصدير بعد.';

  @override
  String get meetingPlaybackPlay => 'تشغيل';

  @override
  String get meetingPlaybackPause => 'إيقاف مؤقت';

  @override
  String get meetingPlaybackUnavailable =>
      'تشغيل الصوت غير متاح على هذا الجهاز.';

  @override
  String get meetingDetectedTitle => 'تم رصد اجتماع';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'يبدو أن \"$label\" يجري الآن. هل تريد تسجيله؟';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'يبدو أن اجتماعًا يجري الآن. هل تريد تسجيله؟';

  @override
  String get meetingDetectedDismiss => 'تجاهل';

  @override
  String get meetingAutoStopTitle =>
      'يبدو أن هذا الاجتماع انتهى. هل تريد إيقاف التسجيل؟';

  @override
  String get meetingAutoStopStop => 'إيقاف';

  @override
  String get meetingAutoStopKeep => 'متابعة التسجيل';

  @override
  String get meetingAutoDetect => 'رصد الاجتماعات تلقائيًا';

  @override
  String get meetingAutoDetectDescription =>
      'مراقبة التقويم وتطبيقات الاجتماعات وعرض التسجيل عند بدء اجتماع.';

  @override
  String get meetingsRecordingCrumb => 'جارٍ التسجيل…';

  @override
  String get meetingRecordTitleHint => 'عنوان الاجتماع';

  @override
  String get meetingRecordTappingLabel => 'الالتقاط:';

  @override
  String get meetingRecordMic => 'الميكروفون';

  @override
  String get meetingRecordSystemAudio => 'صوت النظام';

  @override
  String get meetingRecordPause => 'إيقاف مؤقت';

  @override
  String get meetingRecordResume => 'استئناف';

  @override
  String get meetingRecordStop => 'إيقاف وتلخيص';

  @override
  String get meetingRecordYourNotes => 'ملاحظاتك';

  @override
  String get meetingRecordNotesPlaceholder =>
      'اكتب أثناء الاستماع. تكفي بضع عبارات — بعد الإيقاف، يوسّعها الوكيل باستخدام التفريغ النصي.';

  @override
  String get meetingRecordLiveTranscript => 'التفريغ النصي المباشر';

  @override
  String get meetingRecordDecoding => 'فك الترميز على الجهاز';

  @override
  String get meetingRecordListening =>
      'جارٍ الاستماع… يظهر الكلام هنا خلال ثانية أو اثنتين، موسومًا أنت / آخرون.';

  @override
  String get meetingRecordPausedHint =>
      'متوقف مؤقتًا — يتم تجاهل الصوت حتى تستأنف.';

  @override
  String get meetingRecordNotActive => 'لا يوجد تسجيل نشط.';

  @override
  String get meetingHudRecording => 'تسجيل';

  @override
  String get meetingHudPaused => 'متوقف مؤقتًا';

  @override
  String get meetingHudOpen => 'فتح';

  @override
  String get meetingHudStop => 'إيقاف';

  @override
  String get meetingToolbarPopOut => 'فصل النافذة';

  @override
  String get meetingToolbarHoldToStop => 'اضغط مطولًا لإيقاف التسجيل';

  @override
  String get meetingToolbarSemanticLabel => 'شريط أدوات تسجيل الاجتماع';

  @override
  String get orchestrate => 'تنسيق';

  @override
  String get messageFailed => 'فشل التشغيل';

  @override
  String get turnLimitReached => 'توقف عند حد الأدوار — رُدّ للمتابعة';

  @override
  String get retried => 'أعيدت المحاولة';

  @override
  String replyingTo(String name) {
    return 'ردًا على $name';
  }

  @override
  String get transcriptThinking => 'جارٍ التفكير…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'فكّر لمدة $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'جارٍ إجراء التعديلات…';

  @override
  String get transcriptStatusReadingFiles => 'جارٍ قراءة الملفات…';

  @override
  String get transcriptStatusSearching => 'جارٍ البحث في قاعدة الكود…';

  @override
  String get transcriptStatusRunningCommands => 'جارٍ تنفيذ الأوامر…';

  @override
  String get transcriptStatusResponding => 'جارٍ الرد…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'جارٍ تشغيل ⁨$tool⁩…';
  }

  @override
  String get transcriptInput => 'الإدخال';

  @override
  String get transcriptOutput => 'الإخراج';

  @override
  String get transcriptErrorLabel => 'خطأ';

  @override
  String get transcriptSandboxBlocked => 'حظرت البيئة المعزولة إجراءً';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'عرض الإخراج الكامل (+$kb كيلوبايت)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'عرض جميع الأسطر ($count)';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'عرض أول $count من الأسطر';
  }

  @override
  String get transcriptGrepNoMatches => 'لا توجد نتائج مطابقة';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches نتيجة',
      many: '$matches نتيجة',
      few: '$matches نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'لا نتائج',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files ملف',
      many: '$files ملفًا',
      few: '$files ملفات',
      two: 'ملفان',
      one: 'ملف واحد',
      zero: 'لا ملفات',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'الشخص $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'إعادة تسمية المتحدث';

  @override
  String get meetingRenameSpeakerTitle => 'إعادة تسمية المتحدث';

  @override
  String get meetingSpeakerNameLabel => 'الاسم';

  @override
  String get meetingSpeakerSuggestFromCalendar => 'من المدعوين في هذا الاجتماع';

  @override
  String get meetingRenameSpeakerApplyAll => 'التطبيق على كل مقاطع هذا المتحدث';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'عند الإيقاف، تُعاد تسمية السطر المحدد فقط.';

  @override
  String get meetingLinkEvent => 'ربط بحدث';

  @override
  String get meetingChangeEvent => 'تغيير الحدث';

  @override
  String get meetingLinkEventTitle => 'الربط بحدث في التقويم';

  @override
  String get meetingLinkEventSearchHint => 'البحث في الأحداث';

  @override
  String get meetingLinkEventEmpty => 'لا توجد أحداث تقويم قريبة';

  @override
  String get meetingUnlinkEvent => 'إزالة الربط';

  @override
  String get calendarLinkExistingMeeting => 'ربط باجتماع موجود';

  @override
  String get calendarLinkMeetingTitle => 'ربط اجتماع';

  @override
  String get calendarLinkMeetingSearchHint => 'البحث في الاجتماعات';

  @override
  String get calendarLinkMeetingEmpty => 'لا توجد اجتماعات للربط';

  @override
  String get meetingRenameSpeakerFailed => 'تعذر إعادة تسمية المتحدث';

  @override
  String get calendarLinkUpdateFailed => 'تعذر تحديث ربط التقويم';

  @override
  String get rename => 'إعادة تسمية';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get meetingSaveVoiceProfileTitle => 'هل تريد حفظ ملف تعريف الصوت؟';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'التعرف على $name تلقائيًا في الاجتماعات القادمة عبر حفظ بصمة صوته.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'تم حفظ ملف تعريف الصوت لـ $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed => 'تعذر حفظ ملف تعريف الصوت';

  @override
  String get voiceProfilesSection => 'ملفات تعريف الصوت';

  @override
  String get voiceProfilesDescription =>
      'يتم التعرف تلقائيًا على الأصوات المحفوظة في الاجتماعات القادمة.';

  @override
  String get voiceProfilesEmpty =>
      'لا توجد أصوات محفوظة بعد. سمِّ متحدثًا في تفريغ اجتماع، ثم اختر \"حفظ ملف تعريف الصوت\".';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عينة',
      many: '$count عينة',
      few: '$count عينات',
      two: 'عينتان',
      one: 'عينة واحدة',
      zero: 'لا عينات',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'إعادة تسمية ملف تعريف الصوت';

  @override
  String get deleteVoiceProfileTitle => 'هل تريد حذف ملف تعريف الصوت؟';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'هل تريد إيقاف التعرف على $name؟ ستُزال بصمة صوته المحفوظة. تبقى الأسماء المطبَّقة في الاجتماعات السابقة كما هي.';
  }

  @override
  String get connectedLabel => 'متصل';

  @override
  String get ideTabGeneral => 'عام';

  @override
  String get ideTabExplorer => 'المستكشف';

  @override
  String get ideTabSourceControl => 'التحكم بالمصدر';

  @override
  String get generalSectionTodos => 'المهام';

  @override
  String get generalSectionGoals => 'الأهداف';

  @override
  String get goalRunStatusActive => 'نشط';

  @override
  String get goalRunStatusPaused => 'متوقف مؤقتًا';

  @override
  String get goalRunStatusCompleted => 'مكتمل';

  @override
  String get goalRunStatusFailed => 'فشل';

  @override
  String get goalRunStatusCancelled => 'ملغى';

  @override
  String get goalRunStatusBudgetExhausted => 'استُنفدت الميزانية';

  @override
  String get goalRunPause => 'إيقاف الهدف مؤقتًا';

  @override
  String get goalRunResume => 'استئناف الهدف';

  @override
  String goalRunResumeRaise(String cap) {
    return 'استئناف · رفع الحد الأقصى إلى $cap';
  }

  @override
  String get goalRunStop => 'إيقاف الهدف';

  @override
  String get generalSectionAgents => 'الوكلاء';

  @override
  String get generalSectionTerminals => 'الطرفيات';

  @override
  String get generalTodosEmpty => 'لا توجد مهام بعد';

  @override
  String agentsPanelStopChild(String title) {
    return 'إيقاف $title';
  }

  @override
  String get agentMessageKindQuestion => 'سؤال';

  @override
  String get agentMessageKindAnswer => 'الإجابة';

  @override
  String get agentMessageKindProgress => 'التقدم';

  @override
  String get agentMessageKindReport => 'التقرير';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'رسالة من $from إلى $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'فتح $title';
  }

  @override
  String get generalTerminalsEmpty => 'لا توجد طرفيات مفتوحة';

  @override
  String get generalSectionBrowsers => 'المتصفحات';

  @override
  String get generalSectionComputers => 'أجهزة الكمبيوتر';

  @override
  String get generalBrowsersEmpty => 'لا توجد متصفحات مفتوحة';

  @override
  String get generalComputersEmpty => 'لا توجد أجهزة كمبيوتر مفتوحة';

  @override
  String get generalSectionPhones => 'الهواتف';

  @override
  String get generalPhonesEmpty => 'لا توجد هواتف مفتوحة';

  @override
  String get pauseAgent => 'إيقاف الوكيل مؤقتًا';

  @override
  String get resumeAgent => 'استئناف الوكيل';

  @override
  String get agentCannotPause =>
      'لا يمكن إيقاف هذا الوكيل مؤقتًا — أوقفه نهائيًا بدلًا من ذلك.';

  @override
  String get goalClear => 'مسح الهدف';

  @override
  String get undoLabelGoalClear => 'مسح الهدف';

  @override
  String get todoStatusPending => 'لم يبدأ';

  @override
  String get todoStatusInProgress => 'قيد التنفيذ';

  @override
  String get todoStatusCompleted => 'تم';

  @override
  String get reorderTodo => 'إعادة ترتيب المهمة';

  @override
  String get focusTerminal => 'التركيز على الطرفية';

  @override
  String get focusMachine => 'التركيز على الجهاز';

  @override
  String get focusBrowser => 'التركيز على المتصفح';

  @override
  String get todoEditorTitle => 'تحرير المهام';

  @override
  String get todoEditorHint =>
      'عنصر واحد في كل سطر. استخدم ⁨- [ ]⁩ لما لم يبدأ، و⁨- [~]⁩ لقيد التنفيذ، و⁨- [x]⁩ لما تم.';

  @override
  String get todoNeedsText => 'أضف نصًا بعد الأمر';

  @override
  String get todoNotFound => 'لا توجد مهمة مطابقة';

  @override
  String get todoCleared => 'تم مسح قائمة المهام';

  @override
  String get todoNothingToCopy => 'لا يوجد شيء للنسخ';

  @override
  String todoAdded(String content) {
    return 'تمت إضافة \"$content\"';
  }

  @override
  String todoStarted(String content) {
    return 'تم بدء \"$content\"';
  }

  @override
  String todoCompleted(String content) {
    return 'تم إكمال \"$content\"';
  }

  @override
  String todoRemoved(String content) {
    return 'تمت إزالة \"$content\"';
  }

  @override
  String todoCopied(int count) {
    return 'تم نسخ $count من العناصر';
  }

  @override
  String todoImported(int count) {
    return 'تم استيراد $count من العناصر';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'أمر مهام غير معروف \"⁨$name⁩\"';
  }

  @override
  String get terminal => 'الطرفية';

  @override
  String get ideCloseTab => 'إغلاق علامة التبويب';

  @override
  String get ideReopenClosedTab => 'إعادة فتح علامة التبويب المغلقة';

  @override
  String get ideSplitEditor => 'تقسيم المحرر';

  @override
  String get ideSplitRight => 'تقسيم لليمين';

  @override
  String get ideSplitDown => 'تقسيم للأسفل';

  @override
  String get ideSplitLeft => 'تقسيم لليسار';

  @override
  String get ideSplitUp => 'تقسيم للأعلى';

  @override
  String get ideCloseGroup => 'إغلاق المجموعة';

  @override
  String get ideCloseOthers => 'إغلاق الأخرى';

  @override
  String get ideCloseToRight => 'إغلاق ما إلى اليمين';

  @override
  String get ideCloseSaved => 'إغلاق المحفوظة';

  @override
  String get ideCloseAll => 'إغلاق الكل';

  @override
  String get ideSplit => 'تقسيم';

  @override
  String get ideToggleSidebar => 'تبديل الشريط الجانبي';

  @override
  String get ideNewTab => 'فتح محرر';

  @override
  String get ideNewTabMenu => 'علامة تبويب جديدة';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'مراجعة الكود (⁨$repo⁩)';
  }

  @override
  String get ideRevertConfirmTitle => 'إرجاع التغييرات';

  @override
  String get ideRevertUntracked => 'لا يمكن إرجاع الملفات غير المتتبعة';

  @override
  String get ideRevertFailed =>
      'تعذر إرجاع الملفات. قد تكون شجرة عمل المحادثة غير متاحة.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف',
      many: '$count ملفًا',
      few: '$count ملفات',
      two: 'ملفين',
      one: 'ملف واحد',
      zero: '0 ملفات',
    );
    return 'تعذر إرجاع $_temp0 (غير متتبعة).';
  }

  @override
  String get ideSearchMatchCase => 'مطابقة حالة الأحرف';

  @override
  String get ideSearchWholeWord => 'الكلمة كاملة';

  @override
  String get ideSearchRegex => 'تعبير نمطي';

  @override
  String get ideSearchFilters => 'عوامل تصفية البحث';

  @override
  String get ideSearchFilesToInclude => 'ملفات للتضمين';

  @override
  String get ideSearchFilesToExclude => 'ملفات للاستبعاد';

  @override
  String get ideNoOpenTabs => 'لا توجد علامات تبويب مفتوحة — استخدم + للفتح';

  @override
  String get ideBrowserAddressHint => 'أدخل عنوانًا أو ابحث';

  @override
  String get ideSimpleWebBrowser => 'متصفح ويب بسيط';

  @override
  String get ideWebBrowser => 'متصفح الويب';

  @override
  String get ideBrowserEnterUrl =>
      'أدخل عنوان URL في شريط العناوين لبدء التصفح';

  @override
  String get ideCodeServer => 'المحرر';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'هل تريد حفظ التغييرات في ⁨$fileName⁩؟';
  }

  @override
  String get ideUnsavedChangesBody => 'ستفقد تغييراتك إذا لم تحفظها.';

  @override
  String get ideDontSave => 'عدم الحفظ';

  @override
  String get editorAutoSave => 'الحفظ التلقائي';

  @override
  String get editorAutoSaveDescription =>
      'حفظ التغييرات تلقائيًا في المحرر المضمّن.';

  @override
  String get editorAutoSaveOff => 'إيقاف';

  @override
  String get editorAutoSaveAfterDelay => 'بعد مهلة';

  @override
  String get editorAutoSaveOnFocusChange => 'عند تغيّر التركيز';

  @override
  String get ideCodeServerUnavailable => 'code-server غير متاح على هذا الخادم';

  @override
  String get ideCodeServerUnavailableHint =>
      'ثبّت code-server ‏(coder/code-server) على مضيف الخادم، ثم أعد فتح المحرر.';

  @override
  String get ideCodeServerInstalling => 'جارٍ تجهيز المحرر…';

  @override
  String get ideCodeServerOpenInBrowser => 'فتح المحرر في المتصفح';

  @override
  String get ideCodeServerError => 'تعذر فتح المحرر';

  @override
  String get paneSuspendedCaption =>
      'معلّق لتوفير الموارد — يُعاد تحميله عند التركيز عليه';

  @override
  String get ideFolderLoadFailed => 'تعذر تحميل هذا المجلد';

  @override
  String get ideFileSearchFailed => 'تعذر البحث في الملفات';

  @override
  String get ideSearchInFiles => 'البحث في الملفات';

  @override
  String get ideNoContentMatches => 'لا توجد نتائج مطابقة';

  @override
  String get ideSourceControlCreatePr => 'إنشاء طلب سحب';

  @override
  String get ideSourceControlNoChanges => 'لا توجد تغييرات';

  @override
  String get noReposInConversation => 'لا توجد مستودعات في هذه المحادثة';

  @override
  String get ideSourceControlNoSpace => 'افتح محادثة لعرض تغييراتها';

  @override
  String get ideFileLoading => 'جارٍ التحميل…';

  @override
  String get ideFileBinary => 'ملف ثنائي';

  @override
  String get mcpApprovalMode => 'الموافقة على الأدوات';

  @override
  String get mcpApprovalModeDescription =>
      'أي إجراءات أدوات Control Center الخاصة، المستدعاة عبر نقطة نهاية MCP أو بواسطة وكلائها، تعمل دون سؤال. القراءة مسموحة دائمًا، والمستويات الأعلى تطلب الموافقة. تتبع عمليات التشغيل داخل التشغيل سياسة إجراءات ذلك التشغيل.';

  @override
  String get mcpApprovalAlwaysAsk => 'السؤال دائمًا';

  @override
  String get mcpApprovalWrite => 'الموافقة التلقائية على الكتابات';

  @override
  String get mcpApprovalYolo => 'الموافقة التلقائية على الكل';

  @override
  String get mcpReconnect => 'إعادة الاتصال';

  @override
  String get mcpStatusConnected => 'متصل';

  @override
  String get mcpStatusConnecting => 'جارٍ الاتصال…';

  @override
  String get mcpStatusNeedsAuth => 'يحتاج إلى تفويض';

  @override
  String get mcpStatusFailed => 'فشل';

  @override
  String get mcpStatusCircuitOpen => 'متوقف مؤقتًا';

  @override
  String get mcpStatusDisabled => 'معطّل';

  @override
  String get providersAndModels => 'الموفّرون والنماذج';

  @override
  String get providersAndModelsDescription =>
      'اسرد كل موفّر يمكن للوكيل المدمج استخدامه — عيّن مفتاح API أو سجّل الدخول عبر المتصفح، واطّلع على نماذج كل موفّر متصل وأسعاره، وتحكّم في الموفّرين المسموح باستخدامهم في مساحة العمل هذه.';

  @override
  String get syncNow => 'المزامنة الآن';

  @override
  String syncNowResult(int applied, int failed) {
    return 'اكتملت المزامنة — تم تطبيق $applied وفشل $failed';
  }

  @override
  String syncNowFailed(String error) {
    return 'فشلت المزامنة: ⁨$error⁩';
  }

  @override
  String get denied => 'مرفوض';

  @override
  String get allowed => 'مسموح';

  @override
  String allowProviderSemantic(String provider) {
    return 'السماح لـ $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'مفعّل عبر ⁨$key⁩';
  }

  @override
  String costPerMillion(String input, String output) {
    return '⁨$input / $output⁩ لكل مليون';
  }

  @override
  String contextTokens(String tokens) {
    return 'سياق $tokens';
  }

  @override
  String get subscriptionUsage => 'استخدام الاشتراك';

  @override
  String get subscriptionUsageUnavailable => 'غير متاح';

  @override
  String get subscriptionUsageExhausted => 'استُنفدت الحصة';

  @override
  String get subscriptionUsageSignInRequired => 'سجّل الدخول مرة أخرى';

  @override
  String get subscriptionUsageSignInExpired =>
      'انتهت صلاحية تسجيل الدخول، يتجدد عند التشغيل التالي';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return 'استُخدم $percent%';
  }

  @override
  String resetsIn(String duration) {
    return 'يُعاد التعيين خلال $duration';
  }

  @override
  String get feedbackHelpful => 'كان هذا مفيدًا';

  @override
  String get feedbackNotHelpful => 'لم يكن هذا مفيدًا';

  @override
  String get modeAgent => 'الوكيل';

  @override
  String get modePlan => 'تخطيط';

  @override
  String get modeReview => 'مراجعة';

  @override
  String get modeOrchestrate => 'تنسيق';

  @override
  String get modeAgentDescription =>
      'يعمل على المهمة نفسها: يقرأ الملفات ويعدّلها وينفّذ الأوامر.';

  @override
  String get modePlanDescription =>
      'يقرأ ويقترح خطة لتوافق عليها. لا يغيّر شيئاً حتى توافق عليها.';

  @override
  String get modeReviewDescription =>
      'يراجع العمل ويرفع النتائج. لا يغيّر شيئاً.';

  @override
  String get modeOrchestrateDescription =>
      'يُسند العمل إلى المحادثات الفرعية ويشرف عليها. ولا يمكنه تعديل الملفات أو تنفيذ الأوامر بنفسه.';

  @override
  String get editorTheme => 'سمة المحرر';

  @override
  String get editorThemeDescription =>
      'استورد سمة ألوان VS Code لكي يطابق المحرر وعارض الفروق المضمّنان بيئة التطوير لديك.';

  @override
  String get editorThemePasteHint => 'الصق محتويات ملف JSON لسمة ألوان VS Code';

  @override
  String get editorThemeImported => 'تم استيراد السمة';

  @override
  String get editorThemeInvalid => 'لا يبدو أن هذه سمة VS Code صالحة';

  @override
  String get importTheme => 'استيراد السمة';

  @override
  String get clearTheme => 'مسح السمة';

  @override
  String get openInDiffViewer => 'فتح في عارض الفروق';

  @override
  String get shellCommand => 'الأمر';

  @override
  String get shellOutput => 'الإخراج';

  @override
  String get revertToHere => 'التراجع إلى هنا';

  @override
  String get revertConfirmBody =>
      'هل تريد إخفاء الرسائل بعد هذه النقطة وإرجاع تغييرات ملفات الوكيل إلى هذا الدور؟ يمكنك التراجع عن ذلك.';

  @override
  String get revert => 'تراجع';

  @override
  String get revertedToHere => 'تم التراجع إلى هنا';

  @override
  String get nothingToRevert => 'لا شيء للتراجع عنه';

  @override
  String get undoRevert => 'إلغاء التراجع';

  @override
  String get revertUndone => 'أُلغي التراجع';

  @override
  String get systemBehavior => 'سلوك النظام';

  @override
  String get keepAwakeTitle => 'إبقاء الكمبيوتر مستيقظًا أثناء تشغيل الوكلاء';

  @override
  String get keepAwakeOnSubtitle =>
      'لن يدخل الكمبيوتر في وضع السكون أثناء عمل وكيل';

  @override
  String get keepAwakeOffSubtitle =>
      'قد يدخل الكمبيوتر في وضع السكون حتى أثناء عمل وكيل';

  @override
  String get spaces => 'المساحات';

  @override
  String get spacesHomeDescription =>
      'اختر مساحة من القائمة، أو ابدأ مساحة جديدة.';

  @override
  String get noSpacesYet => 'لا توجد مساحات بعد';

  @override
  String get newSpace => 'مساحة جديدة';

  @override
  String get spaceName => 'اسم المساحة';

  @override
  String get spaceReposHint => 'المستودعات المراد تضمينها';

  @override
  String get newSpaceFolder => 'مجلد جديد';

  @override
  String get folderName => 'اسم المجلد';

  @override
  String get spaceFolderNone => 'لا يوجد مجلد';

  @override
  String get spaceFolderField => 'المجلد';

  @override
  String get renameSpaceFolder => 'إعادة تسمية المجلد';

  @override
  String get deleteSpaceFolder => 'حذف المجلد';

  @override
  String get moveSpaceToFolder => 'نقل المساحة إلى مجلد';

  @override
  String get removeSpaceFromFolder => 'إزالة المساحة من المجلد';

  @override
  String get spaceFolderActions => 'إجراءات المجلد';

  @override
  String get deleteFolderWithSpacesWarning =>
      'يؤدي حذف المساحات نهائيًا إلى إزالة رسائلها ومجلدات العمل الخاصة بها للجميع. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get deleteSpacesInFolder =>
      'حذف المساحات الموجودة في هذا المجلد نهائيًا';

  @override
  String get deleteFolderAndSpaces => 'حذف المجلد والمساحات';

  @override
  String get keepSpacesInFolder => 'وإلا فستبقى المساحات خارج أي مجلد.';

  @override
  String get noSpaceFoldersYet => 'لا توجد مجلدات بعد';

  @override
  String get spaceFolderPin => 'تثبيت المجلد';

  @override
  String get spaceFolderUnpin => 'إلغاء تثبيت المجلد';

  @override
  String get spaceFolderCustomize => 'تخصيص…';

  @override
  String get spaceFolderCustomizeTitle => 'تخصيص المجلد';

  @override
  String get spaceFolderIconKindIcon => 'أيقونة';

  @override
  String get spaceFolderIconKindEmoji => 'إيموجي';

  @override
  String get spaceFolderIconKindMonogram => 'مونوغرام';

  @override
  String get spaceFolderEmojiHint => 'اكتب إيموجي أو الصقه';

  @override
  String get spaceFolderMonogramHint => 'من حرف إلى ثلاثة أحرف';

  @override
  String get spaceFolderRemoveIcon => 'إزالة الأيقونة';

  @override
  String get spaceFolderNoIconsMatch => 'لا توجد أيقونات مطابقة';

  @override
  String get spaceFolderColor => 'اللون';

  @override
  String get spaceFolderColorNeutral => 'افتراضي';

  @override
  String get spaceFolderColorRed => 'أحمر';

  @override
  String get spaceFolderColorOrange => 'برتقالي';

  @override
  String get spaceFolderColorAmber => 'كهرماني';

  @override
  String get spaceFolderColorGreen => 'أخضر';

  @override
  String get spaceFolderColorTeal => 'أزرق مخضر';

  @override
  String get spaceFolderColorBlue => 'أزرق';

  @override
  String get spaceFolderColorPurple => 'بنفسجي';

  @override
  String get spaceFolderColorPink => 'وردي';

  @override
  String get spaceFolderPinnedTooltip => 'مثبّت';

  @override
  String get spaceFolderSharedTooltip => 'مشترك';

  @override
  String spaceFolderShareTitle(String name) {
    return 'مشاركة «$name»';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'خاص حتى تشاركه. يمكن للأشخاص الذين تشاركه معهم فتح المساحات الموجودة داخله، بقدر ما يسمح به وصولهم إلى المستودعات.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'يرى كل فرد في مساحة العمل هذا المجلد';

  @override
  String get spaceFolderShareAddPerson => 'إضافة شخص';

  @override
  String get spaceFolderShareRole => 'الدور';

  @override
  String get sidebarMoveUp => 'نقل للأعلى';

  @override
  String get sidebarMoveDown => 'نقل للأسفل';

  @override
  String get spaceSortTooltip => 'ترتيب المساحات';

  @override
  String get spaceSortSection => 'ترتيب حسب';

  @override
  String get spaceSortLastUserMessage => 'آخر رسالة من مستخدم';

  @override
  String get spaceSortCreatedAt => 'تاريخ الإنشاء';

  @override
  String get spaceSortManual => 'يدويًا';

  @override
  String get spaceFolderDenied => 'لا يمكنك تغيير هذا المجلد.';

  @override
  String get spaceFolderLocked =>
      'لا يمكن إخراجها إلا لمن يستطيع تعديل هذا المجلد أو مشاركة المساحة.';

  @override
  String get spaceFolderNeedsShare =>
      'نقل هذه المساحة سيغيّر من يمكنه قراءتها. لا يستطيع ذلك إلا من يمكنه مشاركة المساحة.';

  @override
  String get spaceFolderActionFailed => 'تعذّر تحديث المجلد.';

  @override
  String get ideSourceControl => 'إدارة المصادر';

  @override
  String get stagedChanges => 'التغييرات المُدرجة';

  @override
  String get changes => 'التغييرات';

  @override
  String get stageFile => 'إدراج';

  @override
  String get unstageFile => 'إلغاء الإدراج';

  @override
  String get stageAll => 'إدراج كل التغييرات';

  @override
  String get unstageAll => 'إلغاء إدراج الكل';

  @override
  String get stageChangesToCommit => 'أدرج التغييرات لإيداعها';

  @override
  String get syncToPrHead => 'سحب أحدث إيداعات PR';

  @override
  String get syncedToPrHead => 'تمت المزامنة مع أحدث إيداعات PR';

  @override
  String get syncPrHeadDirty => 'أودع تغييراتك أو تجاهلها قبل المزامنة';

  @override
  String get syncPrHeadFailed => 'تعذّرت المزامنة مع رأس PR';

  @override
  String get spaceLabel => 'مساحة';

  @override
  String get keybindingNewSpace => 'مساحة جديدة';

  @override
  String get jumpToLatest => 'الانتقال إلى الأحدث';

  @override
  String get streaming => 'يجري البث';

  @override
  String get newMessages => 'جديد';

  @override
  String get copyLink => 'نسخ الرابط';

  @override
  String get linkCopied => 'تم نسخ الرابط';

  @override
  String get agentResponding => 'الوكيل يرد';

  @override
  String get agentFinished => 'انتهى الوكيل';

  @override
  String get providerSignOut => 'تسجيل الخروج';

  @override
  String get providerWaitingForDeviceCode =>
      'في انتظار تأكيدك للرمز في المتصفح…';

  @override
  String get providerDeviceCodeHint =>
      'تحقق من تطابق هذا الرمز مع الرمز المعروض في متصفحك، ثم وافق.';

  @override
  String get providerPlanUsageLoading => 'يجري التحقق من استخدام الخطة…';

  @override
  String get providerPlanUsageUnavailable => 'لم تُبلغ هذه الخطة عن الاستخدام.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'هل تريد إزالة مفتاح API الخاص بـ $provider؟';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'يُحذف المفتاح المخزّن ولا يمكن عرضه مجددًا. يتوقف الوكلاء الذين يستخدمون نماذج $provider عن العمل حتى تلصق مفتاحًا جديدًا.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'هل تريد إزالة $provider؟';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'يُحذف المزود $provider ومفتاحه المخزّن. يتوقف الوكلاء المثبّتون على نماذجه عن العمل.';
  }

  @override
  String get providerApiKeyHint => 'الصق مفتاح API';

  @override
  String get providerApiKeyStoredHint => 'الصق مفتاح API آخر لإضافته';

  @override
  String get providerAddAnotherAccount => 'إضافة حساب آخر';

  @override
  String get providerActiveBadge => 'نشط';

  @override
  String get providerSignInExpired => 'انتهت صلاحية تسجيل الدخول';

  @override
  String get providerOauthAccountFallback => 'حساب OAuth';

  @override
  String get providerApiKeyFallback => 'مفتاح API';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'هل تريد إزالة بيانات الاعتماد هذه؟';

  @override
  String get providerSignOutAccountConfirmTitle =>
      'هل تريد تسجيل الخروج من هذا الحساب؟';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'يعود الوكلاء الذين يستخدمون $provider إلى مفاتيحه وحساباته الأخرى. وإن لم يتبقَّ أي منها، فسيتوقفون حتى تضيف واحدًا.';
  }

  @override
  String get providerBaseUrlHint => 'عنوان URL الأساسي (اختياري)';

  @override
  String get addProvider => 'إضافة مزود';

  @override
  String get noCustomProviders => 'لا يوجد مزودون مخصصون بعد.';

  @override
  String get providerNameLabel => 'الاسم';

  @override
  String get apiTypeLabel => 'نوع API';

  @override
  String get providerBaseUrlLabel => 'عنوان URL الأساسي';

  @override
  String get providerApiKeyOptionalHint => 'مفتاح API (اختياري)';

  @override
  String get dialectOpenAiCompatible => 'متوافق مع OpenAI';

  @override
  String get dialectAnthropicCompatible => 'متوافق مع Anthropic';

  @override
  String get removeProviderTooltip => 'إزالة المزود';

  @override
  String get providerLogInWithBrowser => 'تسجيل الدخول عبر المتصفح';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'تسجيل الدخول إلى $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'فشل تسجيل الدخول: ⁨$error⁩';
  }

  @override
  String get providerWaitingForBrowser => 'في انتظار تفويضك في المتصفح…';

  @override
  String get providerPasteCodeHint => 'أو الصق الرمز من متصفحك';

  @override
  String get providerCompleteLogin => 'إكمال';

  @override
  String get providerConnectedApiKey => 'متصل عبر مفتاح API';

  @override
  String get providerConnectedOauth => 'متصل';

  @override
  String providerConnectedAccount(String account) {
    return 'متصل · ⁨$account⁩';
  }

  @override
  String get providerLocalReady => 'محلي · جاهز';

  @override
  String get providerNotConnected => 'غير متصل';

  @override
  String get preparingWorkspace => 'يجري تجهيز مساحة العمل…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'يجري تشغيل مهام شجرة العمل لـ ⁨$repo⁩…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'يجري استنساخ ⁨$repo⁩…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'يجري تجهيز طلب السحب في ⁨$repo⁩…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'يجري إعداد الوكيل $agent…';
  }

  @override
  String get workspacePrepFailed => 'فشل إعداد مساحة العمل';

  @override
  String get workspacePrepStopped => 'توقف إعداد مساحة العمل';

  @override
  String get stopWorkspacePrep => 'إيقاف التجهيز';

  @override
  String get stopWorkspacePrepTooltip => 'إيقاف تجهيز مساحة العمل هذه';

  @override
  String get stopWorkspacePrepConfirm =>
      'هل تريد إيقاف تجهيز مساحة العمل هذه؟ يُتجاهل الاستنساخ الجاري — يمكنك بدؤه من جديد من هنا.';

  @override
  String messageWillSendWhenReady(int count) {
    return 'سيتم إرسال $count من الرسائل عند الجاهزية';
  }

  @override
  String get membersNav => 'الأعضاء';

  @override
  String get membersSettingsDescription =>
      'الأشخاص الذين يملكون وصولًا إلى مساحة العمل هذه: القائمة والدعوات وسجل التدقيق';

  @override
  String get memberRosterLabel => 'قائمة الأعضاء';

  @override
  String get memberRepoAccessAction => 'الوصول إلى المستودعات';

  @override
  String memberRepoAccessTitle(String name) {
    return 'وصول $name إلى المستودعات';
  }

  @override
  String get roleOwner => 'مالك';

  @override
  String get roleAdmin => 'مسؤول';

  @override
  String get roleMember => 'عضو';

  @override
  String get roleViewer => 'مشاهد';

  @override
  String get roleGuest => 'ضيف';

  @override
  String get removeMemberTitle => 'إزالة عضو';

  @override
  String removeMemberConfirm(String name) {
    return 'هل تريد إزالة $name من مساحة العمل هذه؟ سيفقد الوصول فورًا.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name هو المالك الوحيد ل$count مستند. اختر من سيتولاها.',
      many: '$name هو المالك الوحيد ل$count مستندًا. اختر من سيتولاها.',
      few: '$name هو المالك الوحيد ل$count مستندات. اختر من سيتولاها.',
      two: '$name هو المالك الوحيد لمستندين. اختر من سيتولاهما.',
      one: '$name هو المالك الوحيد لمستند واحد. اختر من سيتولاه.',
      zero: '$name هو المالك الوحيد ل$count مستند. اختر من سيتولاها.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'المالك الجديد';

  @override
  String get removeMemberCheckFailed => 'تعذر التحقق مما يملكه هذا العضو.';

  @override
  String get transferOwnershipAction => 'نقل الملكية';

  @override
  String get transferOwnershipTitle => 'نقل الملكية';

  @override
  String transferOwnershipConfirm(String name) {
    return 'هل تريد جعل $name مالكًا لمساحة العمل هذه؟ ستصبح مسؤولًا. المالك وحده يمكنه حذف مساحة العمل أو تغيير دور مسؤول آخر.';
  }

  @override
  String get transferOwnershipCta => 'نقل';

  @override
  String get auditTrailLabel => 'سجل تدقيق التفويض';

  @override
  String get auditTrailDescription =>
      'كل سماح ورفض، مرتبط بسلسلة تجزئة بحيث يمكن اكتشاف أي إدخال معدّل أو محذوف.';

  @override
  String get auditVerifyChain => 'التحقق من السلسلة';

  @override
  String auditChainIntact(int count) {
    return 'السلسلة سليمة — تم التحقق من $count من الإدخالات';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'السلسلة مكسورة عند الإدخال $seq: ⁨$reason⁩';
  }

  @override
  String get auditEmpty => 'لم تُسجّل أي قرارات بعد.';

  @override
  String get auditDenied => 'مرفوض';

  @override
  String get auditAllowed => 'مسموح';

  @override
  String auditOnBehalfOf(String user) {
    return 'لصالح $user';
  }

  @override
  String get policyTemplatesLabel => 'قوالب السياسات';

  @override
  String get policyTemplatesDescription =>
      'طبّق وضعية بداية، أو انقل واحدة بين مساحات العمل.';

  @override
  String get policyTemplateStrict => 'صارم';

  @override
  String get policyTemplateBalanced => 'متوازن';

  @override
  String get policyTemplatePermissive => 'متساهل';

  @override
  String get policyTemplateApply => 'تطبيق';

  @override
  String policyTemplateApplied(int count) {
    return 'تم تطبيق $count من القواعد';
  }

  @override
  String get policyExport => 'نسخ السياسة';

  @override
  String get policyExported => 'تم نسخ السياسة إلى الحافظة';

  @override
  String get policyImport => 'لصق السياسة';

  @override
  String policyImported(int count) {
    return 'تم استيراد $count من القواعد';
  }

  @override
  String get approveAndRemember => 'الموافقة لمدة 8 ساعات';

  @override
  String get approveAndRememberTooltip =>
      'يوافق على هذا الإجراء ويتوقف عن السؤال عن إجراءات مماثلة في هذه المساحة لمدة 8 ساعات. تنتهي صلاحيته تلقائيًا.';

  @override
  String get unknownUserLabel => 'مستخدم غير معروف';

  @override
  String get inviteMember => 'دعوة عضو';

  @override
  String get inviteRepoAccessHeader => 'الوصول إلى المستودعات';

  @override
  String get inviteRepoAccessExplainer =>
      'لا يُشارك مع المدعو إلا المستودعات التي تحددها، وبالمستوى الذي تختاره. يبقى كل شيء آخر مخفيًا.';

  @override
  String get grantLevelRead => 'قراءة';

  @override
  String get grantLevelReview => 'مراجعة';

  @override
  String get grantLevelWrite => 'كتابة';

  @override
  String get inviteExpiryLabel => 'تنتهي الصلاحية خلال';

  @override
  String get expiryOneDay => 'يوم واحد';

  @override
  String get expirySevenDays => '7 أيام';

  @override
  String get expiryThirtyDays => '30 يومًا';

  @override
  String get createInviteAction => 'إنشاء دعوة';

  @override
  String get inviteOneTimeCodeLabel => 'رمز لمرة واحدة';

  @override
  String get inviteCodeShownOnce =>
      'يُعرض هذا الرمز مرة واحدة فقط — انسخه الآن.';

  @override
  String get inviteLinkLabel => 'رابط الدعوة';

  @override
  String get inviteRedeemHint =>
      'شارك الرمز مع المدعو؛ وسيستخدمه مع عنوان URL لخادمك.';

  @override
  String get inviteScanQr => 'أو امسح الرمز للاستخدام';

  @override
  String get inviteLoopbackWarningTitle => 'الدعوة تشير إلى عنوان محلي';

  @override
  String get inviteLoopbackWarningBody =>
      'لن يتمكن المتعاونون على أجهزة أخرى من الوصول إلى هذا الخادم. ابدأ نفقًا (الإعدادات ← عمليات التكامل ← مشاركة هذا الخادم) أو اربط الخادم بشبكتك ليتمكن المستخدمون خارج المضيف من الاتصال.';

  @override
  String get inviteStatusOpen => 'مفتوحة';

  @override
  String get inviteStatusUsed => 'مستخدمة';

  @override
  String get inviteStatusRevoked => 'ملغاة';

  @override
  String get inviteStatusExpired => 'منتهية الصلاحية';

  @override
  String inviteCreatedTime(String time) {
    return 'أُنشئت $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'تنتهي الصلاحية $date';
  }

  @override
  String get noActivityYet => 'لا يوجد نشاط بعد';

  @override
  String get couldNotLoadMembers => 'تعذّر تحميل الأعضاء';

  @override
  String get couldNotLoadInvites => 'تعذّر تحميل الدعوات';

  @override
  String get couldNotLoadActivity => 'تعذّر تحميل النشاط';

  @override
  String get yourDevices => 'أجهزتك';

  @override
  String get yourDevicesDescription =>
      'العملاء المقترنون بحسابك على هذا الخادم.';

  @override
  String get noOwnDevices => 'لا توجد أجهزة مقترنة بحسابك بعد';

  @override
  String get renameDeviceTitle => 'إعادة تسمية الجهاز';

  @override
  String get revokeDeviceTitle => 'إلغاء الجهاز';

  @override
  String revokeDeviceConfirm(String label) {
    return 'هل تريد إلغاء $label؟ سيُفصل فورًا ولن يتمكن من الوصول إلى هذا الخادم بعد الآن.';
  }

  @override
  String devicePairedTime(String time) {
    return 'اقترن $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'آخر ظهور $time';
  }

  @override
  String get deviceNeverSeen => 'لم يتصل مطلقًا';

  @override
  String get deviceAwaitingApproval => 'بانتظار الموافقة';

  @override
  String get profileSectionLabel => 'الملف الشخصي';

  @override
  String get displayNameLabel => 'الاسم المعروض';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get gitAuthorNameLabel => 'اسم المؤلف في Git';

  @override
  String get gitAuthorEmailLabel => 'البريد الإلكتروني للمؤلف في Git';

  @override
  String get profileSaved => 'تم حفظ الملف الشخصي';

  @override
  String get presenceOnline => 'متصل';

  @override
  String get presenceIdle => 'خامل';

  @override
  String get presenceTyping => 'يكتب…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'المتصلون الآن';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'تشغيل وضع عدم الإزعاج';

  @override
  String get dndTooltipOff => 'إيقاف وضع عدم الإزعاج';

  @override
  String get startPresenting => 'بدء العرض';

  @override
  String get stopPresenting => 'إيقاف العرض';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name يعرض الآن';
  }

  @override
  String get spotlightLeave => 'مغادرة';

  @override
  String typingIndicator(String name) {
    return '$name يكتب…';
  }

  @override
  String get ideTabNotes => 'الملاحظات';

  @override
  String get ideSidebarAllViews => 'كل طرق العرض';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'كل طرق العرض ($count مخفية)';
  }

  @override
  String get ideSidebarPinView => 'تثبيت في الشريط الجانبي';

  @override
  String get ideSidebarUnpinView => 'إلغاء التثبيت من الشريط الجانبي';

  @override
  String get notesEmptyHint => 'أضف ملاحظة لأي شخص يتابع هذه المحادثة…';

  @override
  String get notesEditTooltip => 'تحرير الملاحظة';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'حدّثها $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name يحرر الآن';
  }

  @override
  String get notesSaveFailed => 'تعذّر حفظ الملاحظة';

  @override
  String get reactionAddTooltip => 'إضافة تفاعل';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'التفاعل بـ $emoji';
  }

  @override
  String get reactionThumbsUp => 'إبهام لأعلى';

  @override
  String get reactionThumbsDown => 'إبهام لأسفل';

  @override
  String get reactionLaugh => 'ضحك';

  @override
  String get reactionHooray => 'تهليل';

  @override
  String get reactionConfused => 'حيرة';

  @override
  String get reactionHeart => 'قلب';

  @override
  String get reactionRocket => 'صاروخ';

  @override
  String get reactionEyes => 'عيون';

  @override
  String get commentReact => 'تفاعل';

  @override
  String get commentResolveThread => 'حل النقاش';

  @override
  String get commentReopenThread => 'إعادة فتح النقاش';

  @override
  String get commentCopyLink => 'نسخ رابط التعليق';

  @override
  String get commentCopyMarkdown => 'نسخ كـ Markdown';

  @override
  String get commentCopyThreadMarkdown => 'نسخ النقاش كـ Markdown';

  @override
  String get commentCopyPrompt => 'نسخ كموجّه';

  @override
  String get commentCopyThreadPrompt => 'نسخ النقاش كموجّه';

  @override
  String get commentSendToAgent => 'إرسال إلى الوكيل';

  @override
  String get commentDelete => 'حذف التعليق';

  @override
  String get commentEdit => 'تعديل التعليق';

  @override
  String get commentActions => 'إجراءات التعليق';

  @override
  String get commentDeleteTitle => 'حذف هذا التعليق؟';

  @override
  String get commentDeleteBody => 'سيُزال من طلب السحب.';

  @override
  String get commentSentToAgent => 'أُرسل إلى الوكيل';

  @override
  String get commentSendFailed => 'تعذر إرسال هذا التعليق إلى وكيل';

  @override
  String get commentDeleteFailed => 'تعذر حذف هذا التعليق';

  @override
  String get autonomyDialLabel => 'الاستقلالية';

  @override
  String get autonomyProposeOnly => 'اقتراح فقط';

  @override
  String get autonomyActWithApproval => 'التصرف بموافقة';

  @override
  String get autonomyActFreely => 'التصرف بحرية';

  @override
  String get autonomyDefaultOption => 'افتراضي';

  @override
  String get checkerLabel => 'المدقق';

  @override
  String get checkerNone => 'بلا';

  @override
  String get checkerCaption =>
      'يراجع المدقق عمليات التشغيل المكتملة للوكلاء الآخرين.';

  @override
  String get takeoverTooltip => 'تولّي شجرة العمل';

  @override
  String get takeoverBannerSelf => 'لقد تولّيت شجرة عمل هذه المحادثة';

  @override
  String takeoverBannerOther(String name) {
    return '$name تولّى شجرة عمل هذه المحادثة';
  }

  @override
  String get handBackButton => 'إعادة التسليم';

  @override
  String get handBackDialogTitle => 'إعادة تسليم شجرة العمل';

  @override
  String get handBackDialogNoteHint => 'ملاحظة اختيارية للوكيل…';

  @override
  String takeoverFailed(String message) {
    return 'تعذّر التولّي: ⁨$message⁩';
  }

  @override
  String handBackFailed(String message) {
    return 'تعذّرت إعادة التسليم: ⁨$message⁩';
  }

  @override
  String get planReject => 'رفض';

  @override
  String get recentLabel => 'الأخيرة';

  @override
  String get cheatSheetTitle => 'اختصارات لوحة المفاتيح';

  @override
  String get cheatSheetGlobal => 'عام';

  @override
  String get cheatSheetThisScreen => 'هذه الشاشة';

  @override
  String get cheatSheetReservedInBrowser => 'محجوز للمتصفح';

  @override
  String get keybindingCheatSheet => 'اختصارات لوحة المفاتيح';

  @override
  String get keybindingUndo => 'تراجع';

  @override
  String get keybindingRedo => 'إعادة';

  @override
  String get undone => 'تم التراجع';

  @override
  String get redone => 'تمت الإعادة';

  @override
  String get undoFailed => 'تعذّر التراجع';

  @override
  String get undoLabelTicketEdit => 'تحرير التذكرة';

  @override
  String get undoLabelMessageEdit => 'تحرير الرسالة';

  @override
  String get undoLabelTodoStatus => 'حالة المهمة';

  @override
  String get inboxTitle => 'الوارد';

  @override
  String get inboxReview => 'مراجعة';

  @override
  String get inboxOpen => 'فتح';

  @override
  String get inboxAllCaughtUp => 'لقد اطلعت على كل شيء';

  @override
  String get inboxGitHubDownTitle => 'قد يكون GitHub متعطلًا';

  @override
  String inboxGitHubDownBody(String status) {
    return 'يُبلغ GitHub عن الحالة ⁨$status⁩، لذا قد تكون طلبات السحب مفقودة من هذه القائمة لا منجزة فعلًا.';
  }

  @override
  String get inboxGitHubIdentityTitle => 'تعذّر تأكيد حسابك على GitHub';

  @override
  String get inboxGitHubIdentityBody =>
      'يُرتّب الوارد بحسب هويتك على GitHub. وإلى أن يتم تحميلها يبقى فارغًا، حتى عندما تكون هناك طلبات سحب في انتظارك.';

  @override
  String get inboxSeverityBlocking => 'متوقف';

  @override
  String get inboxSeverityWaiting => 'في الانتظار';

  @override
  String get inboxSeverityInfo => 'معلومات';

  @override
  String get inboxSyncFailed => 'فشلت المزامنة';

  @override
  String get inboxNeedsYourAttention => 'يحتاج إلى انتباهك';

  @override
  String get inboxSectionNeedsYourReview => 'بحاجة إلى مراجعتك';

  @override
  String get inboxSectionReturnedToYou => 'أُعيدت إليك';

  @override
  String get inboxSectionApproved => 'موافق عليها';

  @override
  String get inboxSectionDrafts => 'المسودات';

  @override
  String get inboxSectionWaitingForReviewers => 'في انتظار المراجعين';

  @override
  String get inboxSectionMergingAndMerged => 'قيد الدمج ومدمجة حديثًا';

  @override
  String get inboxSectionWaitingForAuthor => 'في انتظار المؤلف';

  @override
  String get inboxColumnTitle => 'العنوان';

  @override
  String get inboxColumnChanges => 'التغييرات';

  @override
  String get inboxColumnUpdated => 'آخر تحديث';

  @override
  String get inboxReviewApproved => 'موافق عليه';

  @override
  String get inboxReviewChangesRequested => 'طُلبت تغييرات';

  @override
  String get inboxHeroSubtitle =>
      'كل طلب سحب يخصك، مرتبًا بحسب ما سيحدث تاليًا.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلب سحب بحاجة إلى مراجعتك',
      many: '$count طلب سحب بحاجة إلى مراجعتك',
      few: '$count طلبات سحب بحاجة إلى مراجعتك',
      two: 'طلبا سحب بحاجة إلى مراجعتك',
      one: 'طلب سحب واحد بحاجة إلى مراجعتك',
      zero: 'لا توجد طلبات سحب بحاجة إلى مراجعتك',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُعيد إليك $count',
      many: 'أُعيد إليك $count',
      few: 'أُعيدت إليك $count',
      two: 'أُعيد إليك اثنان',
      one: 'أُعيد إليك واحد',
      zero: 'لم يُعَد إليك شيء',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted => 'لم يُحفظ ذلك التغيير وتم التراجع عنه';

  @override
  String get offlinePendingLabel => 'قيد الانتظار';

  @override
  String get offlineSyncingLabel => 'قيد المزامنة';

  @override
  String get copyLinkLabel => 'نسخ رابط هذه الصفحة';

  @override
  String get agentsSectionLabel => 'الوكلاء';

  @override
  String get fleetWorkersTitle => 'العمّال';

  @override
  String get fleetWorkersSubtitle => 'الأجهزة المتاحة لتشغيل المهام';

  @override
  String get fleetJobsTitle => 'المهام';

  @override
  String get fleetJobsSubtitle => 'العمل الموزّع عبر الأسطول';

  @override
  String get fleetNoWorkers =>
      'لا يوجد عمّال بعد — أي جهاز آخر يشغّل ⁨`cc_worker --server <url>`⁩ ينضم إلى الأسطول.';

  @override
  String get fleetNoJobs => 'لا توجد مهام.';

  @override
  String get fleetError => 'تعذّر تحميل الأسطول';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نواة',
      many: '$count نواة',
      few: '$count أنوية',
      two: 'نواتان',
      one: 'نواة واحدة',
      zero: 'بلا أنوية',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'نبضة $time';
  }

  @override
  String get fleetNoHeartbeat => 'لا توجد نبضات بعد';

  @override
  String fleetLastErrorLabel(String error) {
    return 'آخر خطأ: ⁨$error⁩';
  }

  @override
  String get fleetDrain => 'تصريف';

  @override
  String get fleetResume => 'استئناف';

  @override
  String get fleetRevoke => 'إلغاء';

  @override
  String get fleetRemove => 'إزالة';

  @override
  String get fleetRevokeTitle => 'هل تريد إلغاء العامل؟';

  @override
  String fleetRevokeBody(String name) {
    return 'هل تريد إلغاء $name؟ تنتهي جلسته ويُعاد إسناد أي مهام نشطة.';
  }

  @override
  String get fleetRemoveTitle => 'هل تريد إزالة العامل؟';

  @override
  String fleetRemoveBody(String name) {
    return 'هل تريد إزالة $name من الأسطول؟ سيؤدي هذا إلى حذف سجله.';
  }

  @override
  String get fleetActionFailed => 'فشل الإجراء';

  @override
  String get fleetJobUnassigned => 'غير مسندة';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '⁨$attempts/$max⁩ من المحاولات';
  }

  @override
  String get fleetPlacementReasons => 'قرارات التوزيع';

  @override
  String get fleetNoPlacements => 'لا توجد قرارات توزيع بعد.';

  @override
  String get fleetStatusOnline => 'متصل';

  @override
  String get fleetStatusDraining => 'قيد التصريف';

  @override
  String get fleetStatusOffline => 'غير متصل';

  @override
  String get fleetStatusIncompatible => 'غير متوافق';

  @override
  String get fleetStatusRevoked => 'ملغى';

  @override
  String get fleetJobStatusQueued => 'في قائمة الانتظار';

  @override
  String get fleetJobStatusRunning => 'قيد التشغيل';

  @override
  String get fleetJobStatusSucceeded => 'نجحت';

  @override
  String get fleetJobStatusFailed => 'فشلت';

  @override
  String get fleetJobStatusCancelled => 'ملغاة';

  @override
  String get evalsNoSuites => 'لا توجد حزم تقييم بعد.';

  @override
  String get evalsError => 'تعذّر تحميل التقييمات';

  @override
  String get evalsStarterBadge => 'مبدئي';

  @override
  String evalsDefaultBatch(int count) {
    return 'الدفعة الافتراضية من $count';
  }

  @override
  String get evalsRecentRuns => 'عمليات التشغيل الأخيرة';

  @override
  String get evalsNoRuns => 'لا توجد عمليات تشغيل بعد.';

  @override
  String get evalsPassRate => 'معدل النجاح';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'بواسطة $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'انتهى التقييم — نجح $rate';
  }

  @override
  String get evalsRunFailed => 'تعذّر تشغيل الحزمة';

  @override
  String get evalsRun => 'تشغيل';

  @override
  String get evalsStatusQueued => 'في قائمة الانتظار';

  @override
  String get evalsStatusRunning => 'قيد التشغيل';

  @override
  String get evalsStatusPassed => 'ناجح';

  @override
  String get evalsStatusFailed => 'فاشل';

  @override
  String get bannerCalendarReconnect => 'إعادة الاتصال';

  @override
  String get bannerView => 'عرض';

  @override
  String get soundscapeTitle => 'المشاهد الصوتية';

  @override
  String get soundscapePlay => 'تشغيل';

  @override
  String get soundscapePause => 'إيقاف مؤقت';

  @override
  String get soundscapeMoodLabel => 'المزاج';

  @override
  String get soundscapeMoodFocus => 'تركيز';

  @override
  String get soundscapeMoodRelax => 'استرخاء';

  @override
  String get soundscapeMoodSleep => 'نوم';

  @override
  String get soundscapeMoodRise => 'صعود';

  @override
  String get soundscapeVolumeLabel => 'مستوى الصوت';

  @override
  String get soundscapeTuneLabel => 'ضبط';

  @override
  String get soundscapeTuneMellow => 'هادئ';

  @override
  String get soundscapeTuneBright => 'ساطع';

  @override
  String get soundscapeTuneEnergetic => 'نشيط';

  @override
  String get soundscapeTuneSpacy => 'حالم';

  @override
  String get soundscapeTuneResetHint => 'انقر نقرًا مزدوجًا لإعادة الضبط';

  @override
  String get soundscapeSceneLabel => 'قيد التشغيل الآن';

  @override
  String get soundscapeSceneLoading => 'يجري ضبط الأجواء…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'الموقع';

  @override
  String get soundscapeLocationDetecting => 'يجري تحديد الموقع…';

  @override
  String get soundscapeLocationAutoNote => 'يأتي الموقع من هذا الجهاز.';

  @override
  String get soundscapeRefreshWeather => 'تحديث الطقس';

  @override
  String get soundscapeAutoStartLabel => 'البدء مع وضع التركيز';

  @override
  String get soundscapeAutoStartDescription =>
      'تشغيل مشهد صوتي تلقائيًا عند بدء جلسة تركيز.';

  @override
  String get soundscapeReturnToApp => 'العودة إلى التطبيق';

  @override
  String get soundscapePopOut => 'فصل المشغّل';

  @override
  String get discussion => 'النقاش';

  @override
  String get chat => 'الدردشة';

  @override
  String get saving => 'يجري الحفظ…';

  @override
  String get saved => 'تم الحفظ';

  @override
  String get saveFailed => 'تعذّر الحفظ';

  @override
  String get commitAndPush => 'إيداع ودفع';

  @override
  String get commit => 'إيداع';

  @override
  String get commitAmend => 'إيداع (تعديل)';

  @override
  String get commitAndSync => 'إيداع ومزامنة';

  @override
  String get scmSyncChanges => 'مزامنة التغييرات';

  @override
  String get scmPublishBranch => 'نشر الفرع';

  @override
  String get scmSyncFailed => 'فشلت المزامنة';

  @override
  String get scmSyncDirty => 'أودِع التغييرات أو تخلَّ عنها قبل المزامنة';

  @override
  String get scmSynced => 'تمت المزامنة';

  @override
  String get scmPushRefused => 'رُفض الدفع';

  @override
  String get scmPulledPushRefused => 'تم السحب، لكن رُفض الدفع';

  @override
  String get scmPushRefusedHint => 'رفض الخادم البعيد أو خطاف التحديث';

  @override
  String get scmSelectBranch => 'اختر فرعًا للانتقال إليه';

  @override
  String get scmCreateBranch => 'إنشاء فرع جديد…';

  @override
  String get scmCreateBranchFrom => 'إنشاء فرع جديد من…';

  @override
  String get scmCheckoutDetached => 'انتقال منفصل…';

  @override
  String get scmBranchName => 'اسم الفرع';

  @override
  String get scmCreateBranchTitle => 'إنشاء فرع';

  @override
  String scmFromRef(String ref) {
    return 'من ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'تعذّر تبديل الفرع';

  @override
  String get scmCheckoutDirty =>
      'أكمل الإيداع أو تجاهل التغييرات قبل تبديل الفرع';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'تم التبديل إلى ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'منفصل عند ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'HEAD منفصل';

  @override
  String get scmNoBranches => 'لا توجد فروع مطابقة';

  @override
  String get scmBranches => 'الفروع';

  @override
  String get scmRemoteBranches => 'الفروع البعيدة';

  @override
  String get scmTags => 'الوسوم';

  @override
  String get scmPickStartPoint => 'اختر نقطة البداية';

  @override
  String get scmSwitchBranch => 'تبديل الفرع';

  @override
  String get scmPullConflictTitle => 'السحب سيُحدث تعارضًا';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'سحب $count من عمليات الإيداع إلى ⁨$branch⁩ سيتعارض مع العمل في نسخة العمل هذه.';
  }

  @override
  String get scmAskAi => 'اسأل الذكاء الاصطناعي';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'اسحب ⁨$branch⁩ في ⁨$repo⁩. إنه متأخر بـ $count من عمليات الإيداع عن المصدر، والسحب يتعارض مع العمل المحلي. حل التعارضات وأكمل السحب.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'رسالة ($shortcut للإيداع على “$branch”)';
  }

  @override
  String get committed => 'تم الإيداع';

  @override
  String get commitAmended => 'تم تعديل الإيداع';

  @override
  String get commitFailed => 'فشل الإيداع';

  @override
  String get moreCommitActions => 'مزيد من إجراءات الإيداع';

  @override
  String get sourceControl => 'إدارة المصادر';

  @override
  String get openInEditor => 'فتح في المحرر';

  @override
  String get regexTesterTitle => 'اختبار التعبير النمطي';

  @override
  String get regexTesterHint => 'اكتب عيّنة';

  @override
  String get regexMatch => 'مطابقة';

  @override
  String get regexNoMatch => 'لا توجد مطابقة';

  @override
  String get regexInvalidPattern => 'نمط غير صالح';

  @override
  String get symbolLookupNone => 'لا يوجد تعريف في الفهرس أو في طلب السحب هذا';

  @override
  String get symbolLookupInDiff => 'موجود في طلب السحب هذا';

  @override
  String get symbolLookupFromBase =>
      'من نسخة الأساس — شجرة عمل هذا الطلب غير مفهرسة بعد';

  @override
  String get symbolImplementations => 'التنفيذات';

  @override
  String symbolCallersCount(int count) {
    return '$count مستدعٍ';
  }

  @override
  String get commitMessageHint => 'رسالة الإيداع';

  @override
  String get pushedToPr => 'تم الدفع إلى PR';

  @override
  String get pushFailed => 'فشل الدفع';

  @override
  String get reviewFindings => 'النتائج';

  @override
  String get treeLabel => 'الشجرة';

  @override
  String get diffViewSettings => 'إعدادات عرض الفروق';

  @override
  String get splitViewLabel => 'مقسّم';

  @override
  String get unifiedViewLabel => 'موحّد';

  @override
  String get wrapLines => 'التفاف الأسطر';

  @override
  String get shiftClickSelectRange => 'انقر مع الضغط على Shift لتحديد نطاق';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف',
      many: '$count ملفًا',
      few: '$count ملفات',
      two: 'ملفان',
      one: 'ملف واحد',
      zero: '$count ملف',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'PR صغير — $files، نحو $minutes دقيقة للمراجعة';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'PR متوسط — $files، خصص نحو $minutes دقيقة للمراجعة';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'PR كبير — $files، فكّر في تقسيمه قبل المراجعة';
  }

  @override
  String get searchInFiles => 'البحث في الملفات';

  @override
  String get showFileList => 'عرض قائمة الملفات';

  @override
  String get searchInFilesHintField => 'البحث في الملفات…';

  @override
  String get searchInFilesHint => 'البحث عبر ملفات طلب السحب';

  @override
  String get searchInWholeRepo => 'البحث في المستودع بالكامل';

  @override
  String get searchInThisPullRequest => 'البحث في طلب السحب هذا';

  @override
  String get searchNoResults => 'لم يُعثر على نتائج';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      many: '$count نتيجة',
      few: '$count نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'بلا نتائج',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files ملف',
      many: '$files ملفًا',
      few: '$files ملفات',
      two: 'ملفين',
      one: 'ملف واحد',
      zero: '$files ملف',
    );
    return '$_temp0 في $_temp1';
  }

  @override
  String get discardChangesTitle => 'هل تريد تجاهل التغييرات؟';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف',
      many: '$count ملفًا',
      few: '$count ملفات',
      two: 'ملفين',
      one: 'ملف واحد',
      zero: '$count ملف',
    );
    return 'هل تريد تجاهل $_temp0 والعودة إلى HEAD؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String get discardAll => 'تجاهل الكل';

  @override
  String get discardFailed => 'فشل تجاهل التغييرات';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف',
      many: '$count ملفًا',
      few: '$count ملفات',
      two: 'ملفين',
      one: 'ملف واحد',
      zero: '$count ملف',
    );
    return 'تم تجاهل $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted ملف',
      many: '$reverted ملفًا',
      few: '$reverted ملفات',
      two: 'ملفين',
      one: 'ملف واحد',
      zero: '$reverted ملف',
    );
    return 'تم تجاهل $_temp0؛ وتم تخطي $skipped (غير متتبَّعة)';
  }

  @override
  String get prWorktreeUnavailable => 'مساحة العمل غير جاهزة';

  @override
  String get prWorktreeUnavailableHint =>
      'فشل تجهيز ملفات طلب السحب. أعد فتح طلب السحب للمحاولة مجددًا.';

  @override
  String get timestampRelativeLabel => 'نسبي';

  @override
  String get timestampRawLabel => 'الطابع الزمني';

  @override
  String get previewDeployment => 'معاينة النشر';

  @override
  String previewDeploymentTab(String site) {
    return 'معاينة: ⁨$site⁩';
  }

  @override
  String get askForReview => 'طلب مراجعة…';

  @override
  String get closePrsConfirmTitle => 'هل تريد إغلاق طلبات السحب؟';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هل تريد إغلاق $count طلب سحب؟',
      many: 'هل تريد إغلاق $count طلب سحب؟',
      few: 'هل تريد إغلاق $count طلبات سحب؟',
      two: 'هل تريد إغلاق طلبَي سحب؟',
      one: 'هل تريد إغلاق طلب سحب واحد؟',
      zero: 'هل تريد إغلاق $count طلب سحب؟',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُغلق $count طلب سحب',
      many: 'أُغلق $count طلب سحب',
      few: 'أُغلقت $count طلبات سحب',
      two: 'أُغلق طلبا سحب',
      one: 'أُغلق طلب سحب واحد',
      zero: 'أُغلق $count طلب سحب',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُسند $count طلب سحب',
      many: 'أُسند $count طلب سحب',
      few: 'أُسندت $count طلبات سحب',
      two: 'أُسند طلبا سحب',
      one: 'أُسند طلب سحب واحد',
      zero: 'أُسند $count طلب سحب',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'طُلبت مراجعة $count طلب سحب',
      many: 'طُلبت مراجعة $count طلب سحب',
      few: 'طُلبت مراجعة $count طلبات سحب',
      two: 'طُلبت مراجعة طلبَي سحب',
      one: 'طُلبت مراجعة طلب سحب واحد',
      zero: 'طُلبت مراجعة $count طلب سحب',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل $count إجراء',
      many: 'فشل $count إجراءً',
      few: 'فشلت $count إجراءات',
      two: 'فشل إجراءان',
      one: 'فشل إجراء واحد',
      zero: 'لم يفشل أي إجراء',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'مخطط';

  @override
  String get diagramViewSource => 'عرض المصدر';

  @override
  String get diagramHideSource => 'إخفاء المصدر';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'معاينة المخطط غير متاحة (⁨$reason⁩)';
  }

  @override
  String get planUnavailable => 'الخطة غير متاحة';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطوة',
      many: '$count خطوة',
      few: '$count خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'بلا خطوات',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'الموافقة والتشغيل';

  @override
  String get planStatusProposed => 'خطة';

  @override
  String get planStatusApproved => 'تمت الموافقة على الخطة';

  @override
  String get planStatusRejected => 'رُفضت الخطة';

  @override
  String get planStatusSuperseded => 'استُبدلت الخطة';

  @override
  String planRevisionLabel(int revision) {
    return 'النسخة $revision';
  }

  @override
  String get planOpen => 'فتح الخطة';

  @override
  String get planTabTitle => 'الخطة';

  @override
  String get planRefineTitle => 'تحسين الخطة';

  @override
  String get planRefineHint => 'ما الذي يجب أن يتغير؟';

  @override
  String get planRejectTitle => 'رفض الخطة';

  @override
  String get planRejectReasonHint => 'لماذا؟ (اختياري)';

  @override
  String get planStepsHeading => 'الخطوات';

  @override
  String get planClarificationsHeading => 'إيضاحات';

  @override
  String planDependsOn(String steps) {
    return 'يعتمد على $steps';
  }

  @override
  String get modeDegraded => 'منقوص';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'وضع $mode على ⁨$adapter⁩ يعتمد على البيئة المعزولة فقط؛ أدوات الملفات الخاصة بالوكيل لا تُعترَض.';
  }

  @override
  String get artifactUnavailable => 'المخرَج غير متاح';

  @override
  String artifactRevisionLabel(int count) {
    return 'النسخ: $count';
  }

  @override
  String get artifactShowMore => 'عرض المزيد';

  @override
  String get artifactShowLess => 'عرض أقل';

  @override
  String get artifactCopy => 'نسخ';

  @override
  String get artifactCopied => 'تم نسخ المخرَج';

  @override
  String get artifactsTabLabel => 'المخرَجات';

  @override
  String get ideTabMemory => 'الذاكرة';

  @override
  String get spaceMemoryEmptyTitle => 'لا تحتوي هذه المساحة على ذاكرة بعد';

  @override
  String get spaceMemoryEmptyBody =>
      'يقرأ كل تشغيل في هذه المساحة ذاكرتها قبل أن يبدأ. دوِّن القرارات والاتفاقيات ومكان الأشياء، وأرفق التذاكر والمستندات المهمة.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'يقرأ كل تشغيل في هذه المساحة ذاكرتها قبل أن يبدأ. لم يكتبها أحد بعد.';

  @override
  String get spaceMemoryWrite => 'كتابة الذاكرة';

  @override
  String get spaceMemoryEdit => 'تعديل';

  @override
  String get spaceMemoryEditorHint =>
      'القرارات والاتفاقيات ومكان الأشياء والأسئلة المفتوحة…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'حدّثها $name $time';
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
      other: '$countString من $limitString حرفًا',
      many: '$countString من $limitString حرفًا',
      few: '$countString من $limitString حروف',
      two: '$countString من حرفين',
      one: '$countString من حرف واحد',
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
          '$overString حرفًا فوق الحد. أبقِ الذاكرة قصيرة، وأرفق مستندًا لما هو أطول.',
      many:
          '$overString حرفًا فوق الحد. أبقِ الذاكرة قصيرة، وأرفق مستندًا لما هو أطول.',
      few:
          '$overString حروف فوق الحد. أبقِ الذاكرة قصيرة، وأرفق مستندًا لما هو أطول.',
      two: 'حرفان فوق الحد. أبقِ الذاكرة قصيرة، وأرفق مستندًا لما هو أطول.',
      one: 'حرف واحد فوق الحد. أبقِ الذاكرة قصيرة، وأرفق مستندًا لما هو أطول.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'يمكنك قراءة هذه الذاكرة لكن لا يمكنك تغييرها.';

  @override
  String get spaceMemoryConflictTitle => 'تغيّرت الذاكرة أثناء تحريرك لها';

  @override
  String get spaceMemoryConflictBody =>
      'قارن النسخة المحفوظة بمسودتك، ثم حمّل النسخة المحفوظة أو احفظ مسودتك فوقها.';

  @override
  String get spaceMemoryConflictLatest => 'النسخة المحفوظة';

  @override
  String get spaceMemoryConflictDraft => 'مسودتك';

  @override
  String get spaceMemoryConflictReload => 'تحميل النسخة المحفوظة';

  @override
  String get spaceMemoryConflictOverwrite => 'حفظ مسودتي فوقها';

  @override
  String get spaceMemoryAttachmentsTitle => 'المرفقات';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString من $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'أرفق التذاكر والمستندات التي يجب أن تعرفها كل تشغيلات هذه المساحة.';

  @override
  String get spaceMemoryAttach => 'إرفاق';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'تحتوي الذاكرة على $limitString مرفقًا كحد أقصى. أزل واحدًا لإرفاق آخر.',
      many:
          'تحتوي الذاكرة على $limitString مرفقًا كحد أقصى. أزل واحدًا لإرفاق آخر.',
      few:
          'تحتوي الذاكرة على $limitString مرفقات كحد أقصى. أزل واحدًا لإرفاق آخر.',
      two: 'تحتوي الذاكرة على مرفقين كحد أقصى. أزل واحدًا لإرفاق آخر.',
      one: 'تحتوي الذاكرة على مرفق واحد كحد أقصى. أزله لإرفاق آخر.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'غير قابل للقراءة بالنسبة لك';

  @override
  String get spaceMemoryAttachmentMissing => 'محذوف أو في سلة المهملات';

  @override
  String get spaceMemoryKindTicket => 'تذكرة';

  @override
  String get spaceMemoryKindDocument => 'مستند';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'إرفاق بذاكرة المساحة';

  @override
  String get spaceMemoryPickerSearch => 'البحث في التذاكر والمستندات';

  @override
  String get spaceMemoryPickerTickets => 'التذاكر';

  @override
  String get spaceMemoryPickerDocuments => 'المستندات';

  @override
  String get spaceMemoryPickerNoMatches => 'لا توجد نتائج مطابقة';

  @override
  String get spaceMemoryPickerAttached => 'مرفق';

  @override
  String get spaceMemoryRefusalConflict =>
      'تغيّرت الذاكرة منذ فتحتها. حمّل النسخة المحفوظة وحاول مرة أخرى.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'الذاكرة طويلة جدًا. أبقها قصيرة، وأرفق مستندًا لما هو أطول.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'تحتوي الذاكرة بالفعل على أكبر عدد من المرفقات يمكنها استيعابه. أزل واحدًا أولًا.';

  @override
  String get artifactsEmptyTitle => 'لا مخرَجات بعد';

  @override
  String get artifactsEmptyBody =>
      'عندما ينشر وكيل جدولًا أو مخططًا أو رسمًا بيانيًا هنا، سيظهر في هذه القائمة.';

  @override
  String get artifactRevisionPickerLabel => 'النسخة';

  @override
  String get artifactRestoreRevision => 'استعادة هذه النسخة';

  @override
  String get artifactOpenInTab => 'فتح في علامة تبويب';

  @override
  String get artifactTitleFallback => 'مخرَج';

  @override
  String get providerGenerationLabel => 'الإعدادات الافتراضية للتوليد';

  @override
  String get providerGenerationHint =>
      'اترك الحقل فارغًا لاستخدام القيمة الافتراضية لنقطة النهاية نفسها. تنشر النماذج حدودها القصوى للمخرجات ووصفات أخذ العينات الخاصة بها؛ وتشغيل نموذج بقيم أخرى قد يضعف أداءه.';

  @override
  String get providerMaxTokensLabel => 'الحد الأقصى لرموز الإخراج';

  @override
  String get addModel => 'إضافة نموذج';

  @override
  String get modelListTitle => 'قائمة النماذج';

  @override
  String get railProvidersGroup => 'المزوّدون';

  @override
  String get railCustomProvidersGroup => 'مزوّدون مخصصون';

  @override
  String get editModelSettings => 'تعديل إعدادات النموذج';

  @override
  String get modelIdLabel => 'معرّف النموذج';

  @override
  String get modelIdImmutableHint =>
      'المعرّف الذي تقدمه نقطة النهاية؛ ثابت بعد الإدراج.';

  @override
  String get contextWindowLabel => 'نافذة السياق';

  @override
  String get inputTypesLabel => 'أنواع الإدخال';

  @override
  String get outputTypesLabel => 'أنواع الإخراج';

  @override
  String get modalityText => 'نص';

  @override
  String get modalityImage => 'صورة';

  @override
  String get modalityAudio => 'صوت';

  @override
  String get modalityVideo => 'فيديو';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'إعادة التعيين إلى تلقائي';

  @override
  String get modelOverrideEdited => 'معدَّل';

  @override
  String get manualModelBadge => 'أُضيف يدويًا';

  @override
  String get modelIdRequired => 'أدخل معرّف نموذج.';

  @override
  String get modelTokensInvalid => 'أدخل عددًا صحيحًا موجبًا من الرموز.';

  @override
  String get removeModelAction => 'إزالة النموذج';

  @override
  String removeModelConfirmTitle(String model) {
    return 'إزالة ⁨$model⁩؟';
  }

  @override
  String get removeModelConfirmBody =>
      'سيُحذف النموذج من القائمة وسيتوقف الوكلاء المثبَّتون عليه عن العمل. لن يتأثر المزوّد.';

  @override
  String get addModelProviderTitle => 'إضافة مزوّد نماذج';

  @override
  String get addModelProviderDescription =>
      'اضبط نقطة نهاية API مخصصة ونماذجها.';

  @override
  String get modelListEmptyHint =>
      'لا توجد نماذج مضبوطة. أضف نموذجًا لاستخدامه في الدردشة.';

  @override
  String get addProviderModelsHint =>
      'تُجلب النماذج مباشرة بمجرد استجابة نقطة النهاية. أضف نموذجًا يدويًا فقط إذا تعذّر عليها إدراج نماذجها بنفسها.';

  @override
  String get providerTemperatureLabel => 'درجة الحرارة';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'تم حفظ الإعدادات الافتراضية للتوليد';

  @override
  String get providerGenerationInvalid =>
      'تحقق من القيم: يجب أن يكون الحد الأقصى لرموز الإخراج وTop-k موجبين، ودرجة الحرارة بين 0 و2، وTop-p بين 0 و1.';

  @override
  String get providerGenerationOverridden => 'مُتجاوَز';

  @override
  String get branchNotPushed => 'غير مدفوع';

  @override
  String branchNotOnRemote(String branch) {
    return '«⁨$branch⁩» موجود في هذه المحادثة فقط';
  }

  @override
  String get branchNotOnRemoteHint =>
      'لم يرَ GitHub هذا الفرع من قبل، لذا لا يمكن لطلب سحب استخدامه بعد. النشر يدفع الإيداعات الموجودة فعلًا في شجرة العمل — وتُترك التغييرات غير المودَعة كما هي.';

  @override
  String get publishBranch => 'نشر الفرع';

  @override
  String branchPublished(String branch) {
    return 'تم نشر «⁨$branch⁩» إلى origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'تم نشر الفرع. لم يُضمَّن $count من التغييرات غير المودَعة.';
  }

  @override
  String get composePrLoadingBranches => 'جارٍ تحميل الفروع من GitHub…';

  @override
  String get composePrBranchesFailed =>
      'تعذّر تحميل الفروع من GitHub. اكتب اسم فرع، أو تحقق من الاتصال بـGitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'من فرع هذه المحادثة — انشره أولًا إذا لم يره GitHub بعد';

  @override
  String get obsTabInsights => 'الرؤى';

  @override
  String get obsTabLive => 'مباشر';

  @override
  String get obsTabQuality => 'الجودة';

  @override
  String get obsTabUsage => 'الاستخدام';

  @override
  String get obsUsageTotalTokens => 'إجمالي الرموز';

  @override
  String get obsUsagePeakTokens => 'ذروة الرموز';

  @override
  String get obsUsageLongestSession => 'أطول جلسة';

  @override
  String get obsUsageCurrentStreak => 'السلسلة الحالية';

  @override
  String get obsUsageLongestStreak => 'أطول سلسلة';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: 'لا أيام',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'نشاط الرموز';

  @override
  String get obsUsageActivityModeLabel => 'وضع نشاط الرموز';

  @override
  String get obsUsageModeDaily => 'يومي';

  @override
  String get obsUsageModeWeekly => 'أسبوعي';

  @override
  String get obsUsageModeCumulative => 'تراكمي';

  @override
  String get obsUsageTimeRange => 'النطاق الزمني';

  @override
  String get obsUsageTrendTitle => 'اتجاه الرموز اليومي';

  @override
  String get obsUsageModelUsage => 'استخدام النماذج';

  @override
  String get obsUsageTokensLabel => 'رمز';

  @override
  String get obsUsageNoActivity => 'لم يُسجَّل أي استخدام للرموز بعد';

  @override
  String get obsUsageOtherModels => 'أخرى';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens رمز';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'نشاط الرموز من $start إلى $end. $activeDays من الأيام النشطة. أكثر الأيام ازدحامًا: $peak رمز.';
  }

  @override
  String get obsScreenSubtitle =>
      'تحكم مباشر في الوكلاء، وإسناد التكاليف، والحصص، وإشارات الجودة';

  @override
  String get obsRangeLast24h => 'آخر 24 ساعة';

  @override
  String get obsRangeLast7d => 'آخر 7 أيام';

  @override
  String get obsRangeLast30d => 'آخر 30 يومًا';

  @override
  String get obsRangeAll => 'كل الوقت';

  @override
  String get obsAddFilter => 'إضافة عامل تصفية';

  @override
  String get obsFilterModel => 'النموذج';

  @override
  String get obsFilterStatus => 'الحالة';

  @override
  String get obsFilterRole => 'الدور';

  @override
  String get obsKpiTotalRuns => 'إجمالي التشغيلات';

  @override
  String get obsKpiTotalCost => 'إجمالي التكلفة';

  @override
  String get obsKpiErrorRate => 'معدل الأخطاء';

  @override
  String get obsKpiCacheRate => 'معدل الذاكرة المؤقتة';

  @override
  String get obsKpiTokensPerSec => 'رمز / ثانية';

  @override
  String get obsKpiAvgLatency => 'متوسط زمن الاستجابة';

  @override
  String get obsKpiTtft => 'الوقت حتى أول رمز';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta مقارنة بالفترة السابقة';
  }

  @override
  String get obsChartActivity => 'النشاط';

  @override
  String get obsChartCost => 'التكلفة عبر الزمن';

  @override
  String get obsLegendRuns => 'التشغيلات';

  @override
  String get obsLegendErrors => 'الأخطاء';

  @override
  String get obsAgentsTitle => 'الوكلاء';

  @override
  String get obsShowFewerConversations => 'إظهار أقل';

  @override
  String get obsConversationsTitle => 'المحادثات';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اعرض كل المحادثات ($count)',
      many: 'اعرض كل المحادثات ($count)',
      few: 'اعرض كل المحادثات ($count)',
      two: 'اعرض المحادثتين',
      one: 'اعرض محادثة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'المحادثة';

  @override
  String get obsFilterConversation => 'المحادثة';

  @override
  String get obsRunsTitle => 'التشغيلات';

  @override
  String get obsNoRunsInRange => 'لا تشغيلات في هذا النطاق';

  @override
  String get obsColTime => 'الوقت';

  @override
  String get obsColAgent => 'الوكيل';

  @override
  String get obsColStatus => 'الحالة';

  @override
  String get obsColModel => 'النموذج';

  @override
  String get obsColDuration => 'المدة';

  @override
  String get obsColTokens => 'الرموز';

  @override
  String get obsColCost => 'التكلفة';

  @override
  String get obsColErrors => 'الأخطاء';

  @override
  String get obsColRuns => 'التشغيلات';

  @override
  String get obsColAvgLatency => 'متوسط زمن الاستجابة';

  @override
  String get obsColLastActive => 'آخر نشاط';

  @override
  String get obsStatusPending => 'قيد الانتظار';

  @override
  String get obsStatusRunning => 'قيد التشغيل';

  @override
  String get obsStatusCompleted => 'مكتمل';

  @override
  String get obsStatusError => 'خطأ';

  @override
  String get obsRosterEmpty => 'لا وكلاء بعد';

  @override
  String get obsRosterEmptyDescription =>
      'أرسل وكيلًا وسيظهر هنا مباشرة — الحالة والأداة الحالية والرموز والتكلفة.';

  @override
  String get obsKillAgent => 'إنهاء الوكيل';

  @override
  String get obsRosterTokensLabel => 'رمز';

  @override
  String get obsCostByRoleTitle => 'التكلفة حسب الدور';

  @override
  String get obsCostByRoleSubtitle =>
      'أين تُنفِق مساحة العمل هذه، حسب دور الوكيل';

  @override
  String get obsRoleMain => 'رئيسي';

  @override
  String get obsRoleSubagents => 'الوكلاء الفرعيون';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'الرئيسية: $main · الوكلاء الفرعيون: $sub';
  }

  @override
  String get obsTotal => 'الإجمالي';

  @override
  String get obsTokenModelTitle => 'نموذج الرموز (5 محاور)';

  @override
  String get obsTokenModelSubtitle =>
      'كل رمز أنفقته مساحة العمل هذه، حسب المحور';

  @override
  String get obsAxisInput => 'إدخال';

  @override
  String get obsAxisOutput => 'إخراج';

  @override
  String get obsAxisReasoning => 'استدلال';

  @override
  String get obsAxisCacheRead => 'قراءة من الذاكرة المؤقتة';

  @override
  String get obsAxisCacheWrite => 'كتابة في الذاكرة المؤقتة';

  @override
  String get obsTotalTokens => 'إجمالي الرموز';

  @override
  String get obsCacheDiscountNote =>
      'تُحتسب رموز القراءة من الذاكرة المؤقتة بسعر مخفَّض، لذا تكلف أقل بكثير من الحجم نفسه من الإدخال الجديد.';

  @override
  String get obsByModelTitle => 'حسب النموذج';

  @override
  String get obsByModelSubtitle => 'استخدام الرموز والتكلفة لكل نموذج';

  @override
  String get obsNoModelUsage => 'لم يُسجَّل أي استخدام للنماذج بعد.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تشغيل',
      many: '$count تشغيلًا',
      few: '$count تشغيلات',
      two: 'تشغيلان',
      one: 'تشغيل واحد',
      zero: 'بلا تشغيلات',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'لكل تشغيل';

  @override
  String get obsPerRunSubtitle => 'التكلفة النموذجية بالرموز لتشغيل واحد';

  @override
  String get obsMedianRunTokens => 'وسيط رموز التشغيل';

  @override
  String get obsMedianRunTokensSub => 'نقطة المنتصف عبر كل التشغيلات';

  @override
  String get obsRunsInWorkspace => 'في مساحة العمل هذه';

  @override
  String get obsCostShare => 'حصة التكلفة';

  @override
  String get obsQuotaConfiguredLimits => 'الحدود المضبوطة';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'الاستخدام مقابل السقوف التي حددتها، الأسوأ حالةً أولًا.';

  @override
  String get obsQuotaAddLimit => 'إضافة حد';

  @override
  String get obsQuotaNoLimits =>
      'لا حدود حصص مضبوطة بعد — أضف حدًا لتتبع الاستخدام مقابل سقف.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'إزالة حد $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'يُعاد التعيين خلال $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'نوافذ الاستخدام';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'الاستخدام المرصود عبر جميع المزوّدين، دون تطبيق أي سقف.';

  @override
  String get obsQuotaNoUsage => 'لم يُسجَّل أي استخدام بعد.';

  @override
  String get obsQuotaTokensUsed => 'الرموز المستخدمة';

  @override
  String get obsQuotaRequests => 'الطلبات';

  @override
  String get obsQuotaUnitTokens => 'رموز';

  @override
  String get obsQuotaUnitRequests => 'طلبات';

  @override
  String get obsQuotaUnitCost => 'تكلفة';

  @override
  String get obsQuotaAddLimitTitle => 'إضافة حد حصة';

  @override
  String get obsQuotaProviderLabel => 'المزوّد';

  @override
  String get obsQuotaWindowLabel => 'النافذة';

  @override
  String get obsQuotaUnitLabel => 'الوحدة';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'الحد ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'بالسنت الأمريكي (⁨500 = \$5.00⁩).';

  @override
  String get obsQuotaStatusOk => 'جيد';

  @override
  String get obsQuotaStatusWarning => 'تحذير';

  @override
  String get obsQuotaStatusExhausted => 'مستنفَد';

  @override
  String get obsQuotaStatusUnknown => 'غير معروف';

  @override
  String get obsGoalNoActiveTitle => 'لا هدف نشط';

  @override
  String get obsGoalNoActiveBody =>
      'حدد هدفًا لإعطاء الوكلاء غاية وميزانية رموز اختيارية. مع اكتمال التشغيلات، تمتلئ الميزانية ويُحَث الوكلاء على الاختتام عندما تقترب من النفاد.';

  @override
  String get obsGoalSetGoal => 'تحديد هدف';

  @override
  String get obsGoalTokenBudget => 'ميزانية الرموز';

  @override
  String obsGoalTokensLeft(String tokens) {
    return 'المتبقي $tokens';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (لا ميزانية محددة)';
  }

  @override
  String get obsGoalTokensUsed => 'الرموز المستخدمة';

  @override
  String get obsGoalElapsed => 'الوقت المنقضي';

  @override
  String get obsGoalWrapUp => 'اختتام';

  @override
  String get obsGoalClear => 'مسح الهدف';

  @override
  String get obsGoalFallbackTitle => 'الهدف';

  @override
  String get obsGoalSubtitle => 'ميزانية وضع الهدف';

  @override
  String get obsGoalStatusActive => 'نشط';

  @override
  String get obsGoalStatusPaused => 'متوقف مؤقتًا';

  @override
  String get obsGoalStatusBudgetLimited => 'مقيّد بالميزانية';

  @override
  String get obsGoalStatusComplete => 'مكتمل';

  @override
  String get obsGoalStatusDropped => 'متروك';

  @override
  String get obsGoalObjectiveLabel => 'الغاية';

  @override
  String get obsGoalBudgetLabel => 'ميزانية الرموز (اختياري)';

  @override
  String get obsGoalSetAction => 'تحديد الهدف';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'النجاح %';

  @override
  String get obsBenchmarkPassed => 'ناجح';

  @override
  String get obsBenchmarkFailed => 'فاشل';

  @override
  String get obsBenchmarkErrors => 'الأخطاء';

  @override
  String get obsBenchmarkSpend => 'الإنفاق';

  @override
  String get obsBenchmarkCostPerTask => 'التكلفة / المهمة';

  @override
  String get obsBenchmarkTrials => 'المحاولات';

  @override
  String get obsBenchmarkNoTrials => 'لا تشغيلات لتقييمها بعد.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و$count أخرى',
      many: 'و$count أخرى',
      few: 'و$count أخرى',
      two: 'واثنان آخران',
      one: 'وواحد آخر',
      zero: 'ولا شيء آخر',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'نجاح';

  @override
  String get obsBenchmarkTrialFail => 'فشل';

  @override
  String get obsBenchmarkTrialError => 'خطأ';

  @override
  String get obsBenchmarkTrialRunning => 'قيد التشغيل';

  @override
  String get obsBenchmarkReward => 'المكافأة';

  @override
  String get obsBenchmarkReport => 'التقرير';

  @override
  String get obsBenchmarkCopyMarkdown => 'نسخ Markdown';

  @override
  String get obsBenchmarkCopied => 'تم نسخ التقرير إلى الحافظة';

  @override
  String get obsBehaviorCaption =>
      'هذه إشارات إحباط مستخلصة من رسائلك أنت — قراءة لصحة المحادثة، وليست تقييمًا للوكلاء. تُحسب محليًا؛ ولا يغادر أي شيء هذا الجهاز.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'الرسائل المحلَّلة';

  @override
  String get obsBehaviorTotalSignals => 'إجمالي الإشارات';

  @override
  String get obsBehaviorYelling => 'صراخ';

  @override
  String get obsBehaviorProfanity => 'ألفاظ نابية';

  @override
  String get obsBehaviorAnguish => 'ضيق';

  @override
  String get obsBehaviorNegation => 'نفي';

  @override
  String get obsBehaviorRepetition => 'تكرار';

  @override
  String get obsBehaviorBlame => 'لوم';

  @override
  String get obsBehaviorConversationsTitle => 'المحادثات الأكثر إحباطًا';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'مرتبة حسب كثافة الإشارات عبر رسائلك.';

  @override
  String get obsBehaviorNoSignals =>
      'لم تُرصد أي إشارات إحباط — كل شيء يسير بسلاسة.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return 'تم تحليل $count من الرسائل';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count من الإشارات';
  }

  @override
  String get obsAgentStatusIdle => 'خامل';

  @override
  String get obsAgentKindSub => 'فرعي';

  @override
  String get noChecksOnCommit => 'لم تُشغَّل أي فحوصات على هذا الإيداع.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قيد التشغيل — $count مهمة',
      many: 'قيد التشغيل — $count مهمة',
      few: 'قيد التشغيل — $count مهام',
      two: 'قيد التشغيل — مهمتان',
      one: 'قيد التشغيل — مهمة واحدة',
      zero: 'قيد التشغيل — بلا مهام',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نجحت كل الفحوصات — $count مهمة',
      many: 'نجحت كل الفحوصات — $count مهمة',
      few: 'نجحت كل الفحوصات — $count مهام',
      two: 'نجحت كل الفحوصات — مهمتان',
      one: 'نجحت كل الفحوصات — مهمة واحدة',
      zero: 'نجحت كل الفحوصات — بلا مهام',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اكتمل — $count مهمة',
      many: 'اكتمل — $count مهمة',
      few: 'اكتمل — $count مهام',
      two: 'اكتمل — مهمتان',
      one: 'اكتمل — مهمة واحدة',
      zero: 'اكتمل — بلا مهام',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total مهمة',
      many: '$total مهمة',
      few: '$total مهام',
      two: 'مهمتين',
      one: 'مهمة واحدة',
      zero: '0 مهام',
    );
    return 'فشل $failed من $_temp0';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة',
      many: '$count مهمة',
      few: '$count مهام',
      two: 'مهمتان',
      one: 'مهمة واحدة',
      zero: 'بلا مهام',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'مصفوفة: ⁨$jobId⁩';
  }

  @override
  String get jobLogsPending => 'ستظهر السجلات هنا عند انتهاء المهمة.';

  @override
  String get jobLogsUnavailable => 'السجلات غير متاحة لهذه المهمة.';

  @override
  String get noLogsForStep => 'لم تُلتقط سجلات لهذه الخطوة.';

  @override
  String get jobLogsTruncated => 'السجل مقتطع — يُعرض أحدث المخرجات.';

  @override
  String get fullLog => 'السجل الكامل';

  @override
  String get copyLogs => 'نسخ السجلات';

  @override
  String get resizeGraph => 'اسحب لتغيير حجم المخطط';

  @override
  String workflowRunStartedAgo(String time) {
    return 'بدأ $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'اكتمل $time';
  }

  @override
  String get chatBridgesTitle => 'جسور الدردشة';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'اذكر البوت في $provider لتكليف وكيل بأمر ما، أو أنشئ مسودات تذاكر باستخدام ⁨$command⁩.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'الاتصال بـ$provider';
  }

  @override
  String get chatDisconnectProvider => 'قطع الاتصال';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName في $teamName';
  }

  @override
  String get chatStateLive => 'مباشر';

  @override
  String get chatStateConnecting => 'جارٍ الاتصال…';

  @override
  String get chatStateError => 'خطأ في الاتصال';

  @override
  String get chatNotConnected => 'غير متصل';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'البث المباشر متوقف لتطبيق $provider هذا — تصل الردود كرسالة واحدة.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'لا يستطيع سوى مسؤول توصيل $provider لمساحة العمل هذه.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'أنشئ تطبيق $provider، ثم الصق بيانات اعتماده هنا. يتصل Control Center خارجيًا بـ$provider، لذا لا يحتاج هذا الخادم إلى عنوان عام.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'فتح وحدة تحكم $provider';
  }

  @override
  String get chatOpenSetupGuide => 'دليل الإعداد';

  @override
  String get chatFieldBotToken => 'رمز وصول البوت';

  @override
  String get chatFieldAppToken => 'رمز وصول على مستوى التطبيق';

  @override
  String get chatFieldConfigRefreshToken => 'رمز وصول تكوين التطبيق';

  @override
  String chatFieldOptional(String label) {
    return '$label (اختياري)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'ربط حسابي في $provider';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'اربط حسابك في $provider حتى تُنسب إليك الرسائل التي ترسلها هناك.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'مرتبط بـ⁨$externalUserId⁩';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'ربط حسابك في $provider';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'أرسل هذا الرمز إلى بوت $provider في رسالة مباشرة. يعمل مرة واحدة وتنتهي صلاحيته خلال 15 دقيقة.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'أصبح حسابك في $provider مرتبطًا الآن — الرسائل التي ترسلها هناك تُنسب إليك.';
  }

  @override
  String get chatLinkedAccounts => 'الحسابات المرتبطة';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'لم يربط أحد حسابه في $provider بعد.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حساب مرتبط',
      many: '$count حسابًا مرتبطًا',
      few: '$count حسابات مرتبطة',
      two: 'حسابان مرتبطان',
      one: 'حساب مرتبط واحد',
      zero: 'لا حسابات مرتبطة',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '⁨$externalUserId⁩ · مطابقة عبر البريد الإلكتروني';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '⁨$externalUserId⁩ · رُبط برمز';
  }

  @override
  String get chatUnlink => 'إلغاء الربط';

  @override
  String get chatCustomizeBot => 'تخصيص البوت';

  @override
  String get chatCustomizeBotDescription =>
      'أعد تسمية البوت، أو غيّر ما يقوله عن نفسه، أو أعد تسمية أمر الشرطة المائلة.';

  @override
  String get chatCustomizeBotUnavailable =>
      'يحتاج Control Center إلى رمز وصول تكوين التطبيق لتعديل البوت. أعد الاتصال وضمِّن واحدًا.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'إنشاء تطبيق $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'يستطيع Control Center إنشاء تطبيق $provider نيابةً عنك، مع ضبط الأذونات والأحداث الصحيحة مسبقًا. ستُكمل في $provider، ثم تلصق بيانات الاعتماد هنا.';
  }

  @override
  String get chatCreateApp => 'إنشاء التطبيق';

  @override
  String get chatCreateAppCta => 'أنشئ التطبيق نيابةً عني';

  @override
  String get chatAppNameLabel => 'اسم التطبيق';

  @override
  String get chatBotDisplayNameLabel => 'اسم البوت (ما يكتبه الأعضاء بعد @)';

  @override
  String get chatDescriptionLabel => 'وصف قصير';

  @override
  String get chatAgentDescriptionLabel => 'ما يقول البوت إنه يستطيع فعله';

  @override
  String get chatCommandLabel => 'أمر الشرطة المائلة';

  @override
  String get chatDirectMessages => 'الرسائل المباشرة';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'يتيح للأعضاء الدردشة مع البوت في رسالة مباشرة. قد يتطلب خطة $provider مدفوعة.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return 'أنشأ $provider التطبيق ⁨$appId⁩.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'بقيت خطوات قليلة لا يمكن تنفيذها إلا في $provider:';
  }

  @override
  String get chatStepAppToken => 'أنشئ رمز وصول على مستوى التطبيق';

  @override
  String get chatStepInstall => 'ثبّت التطبيق';

  @override
  String get chatOpenAppSettings => 'فتح إعدادات التطبيق';

  @override
  String get chatContinueToCredentials => 'لصق بيانات الاعتماد';

  @override
  String chatBotUpdated(String provider) {
    return 'تم تحديث البوت في $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return 'غيّر $provider أذونات التطبيق. أعد تثبيت التطبيق لتسري التغييرات.';
  }

  @override
  String get chatReinstallApp => 'إعادة تثبيت التطبيق';

  @override
  String chatIconNotEditable(String provider) {
    return 'لا يمكن تغيير أيقونة البوت إلا من إعدادات التطبيق في $provider نفسه.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'يمكنك أيضًا إنشاؤه في $provider بنفسك — دون الحاجة إلى رمز وصول. الإعدادات أعلاه تنتقل مع الرابط.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'إنشاء في $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return 'فُتح $provider في متصفحك مع هذا التكوين معبأً مسبقًا. أنشئ التطبيق هناك، ثم أكمل هذه الخطوات وعُد ومعك رموز الوصول.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return 'لا يُبلغ $provider عن التطبيق الذي أنشأه، لذا سيحتاج تخصيص البوت من هنا لاحقًا إلى رمز وصول تكوين التطبيق.';
  }

  @override
  String get chatStepCreateApp => 'أنشئ التطبيق من التكوين المعبأ مسبقًا';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'اختر مساحة عمل في $provider وأكِّد.';
  }

  @override
  String get chatStepAppTokenHint =>
      '⁨Basic information → App-level tokens⁩، مع نطاق ⁨connections:write⁩.';

  @override
  String get chatStepInstallHint =>
      'من ⁨Install app⁩ انسخ رمز وصول OAuth الخاص بمستخدم البوت.';

  @override
  String get aboutAppVersion => 'إصدار التطبيق';

  @override
  String get aboutServerVersion => 'الخادم المتصل';

  @override
  String get aboutRpcCatalog => 'كتالوج RPC';

  @override
  String get aboutServerUnknown => 'غير مُبلَّغ عنه';

  @override
  String get serverStaleTitle => 'الخادم المضمَّن أقدم من هذا التطبيق';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'إصدار cc_server قيد التشغيل هو ⁨$serverVersion⁩ بينما هذا التطبيق ⁨$appVersion⁩. أعد تشغيل التطبيق ليلتقط أحدث نسخة مضمَّنة من الخادم.';
  }

  @override
  String get serverStaleRemoteTitle => 'الخادم المتصل أقدم من هذا التطبيق';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'إصدار cc_server المتصل قيد التشغيل هو ⁨$serverVersion⁩ بينما هذا التطبيق ⁨$appVersion⁩. حدّث الخادم وأعد تشغيل عملية cc_server الخاصة به.';
  }

  @override
  String get updateCheckButton => 'التحقق من التحديثات';

  @override
  String get updateChecking => 'جارٍ التحقق من التحديثات…';

  @override
  String get updateUpToDate => 'أنت على أحدث إصدار';

  @override
  String get updateDeferredBusy =>
      'يوجد تحديث جاهز لكن هناك اجتماع قيد التسجيل — سيُطلب التحديث بعد انتهائه.';

  @override
  String get updateOpenedReleasesPage => 'فُتحت صفحة الإصدارات في متصفحك.';

  @override
  String get updateCheckFailed => 'فشل التحقق من التحديثات';

  @override
  String updateAvailableVersion(String version) {
    return 'الإصدار ⁨$version⁩ متاح.';
  }

  @override
  String get updateBannerTitle => 'يتوفر إصدار جديد من Control Center';

  @override
  String get updateBannerRefresh => 'تحديث';

  @override
  String get updateBlockedRecording =>
      'التحديث متوقف مؤقتًا أثناء تسجيل اجتماع — سيُعاد التحميل عند انتهائه.';

  @override
  String get settingsScopeYou => 'أنت';

  @override
  String get settingsScopeWorkspace => 'مساحة العمل';

  @override
  String get settingsScopeServer => 'الخادم';

  @override
  String get settingsProfile => 'الملف الشخصي والهوية';

  @override
  String get settingsYourDevices => 'أجهزتك';

  @override
  String get settingsWorkspaceGeneral => 'عام';

  @override
  String get settingsServerConnection => 'الاتصال والحالة';

  @override
  String get settingsModelProviders => 'مزوّدو النماذج';

  @override
  String get settingsVoiceModels => 'نماذج الصوت والاجتماعات';

  @override
  String get settingsDiagnostics => 'التشخيص والخصوصية';

  @override
  String get settingsAbout => 'حول';

  @override
  String get settingsProfileDescription =>
      'اسمك وبريدك وهوية git في مساحة العمل هذه. تبديل مساحة العمل يبدّل هذه الطبقة، أما اسم المستخدم وتسجيل الدخول والأجهزة فتبقى في حسابك ضمن أنت ← الملف الشخصي.';

  @override
  String get settingsServerConnectionDescription =>
      'الخادم الذي يتصل به هذا العميل، وكيفية مشاركة هذا الخادم (mDNS، الأنفاق، المرحّل).';

  @override
  String get settingsAboutDescription => 'هوية البناء والتحديثات.';

  @override
  String get settingsDiagnosticsDescription =>
      'العزل والفهرسة والمزامنة والتسجيل وتقارير الأعطال لهذا التثبيت.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'السياسات والأعراف المشتركة بين جميع أعضاء مساحة العمل هذه.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'قوالب الملاحظات والأصوات المحفوظة لاجتماعات مساحة العمل هذه.';

  @override
  String get settingsWorkspacePolicyLabel => 'سياسة مساحة العمل';

  @override
  String get settingsWorkspacePolicyDescription =>
      'تنطبق على كل عضو وكل وكيل في مساحة العمل هذه.';

  @override
  String get settingsSecretGlobsLabel => 'استثناءات مسارات الأسرار';

  @override
  String get settingsSecretGlobsHelp =>
      'نمط glob واحد في كل سطر. تُخفى هذه المسارات عن المشاهدين والضيوف على الأسطح التي تعرض الكود، إضافةً إلى الافتراضيات المدمجة.';

  @override
  String get settingsReviewConcurrencyLabel => 'توزيع المراجعة';

  @override
  String get settingsReviewConcurrencyHelp =>
      'عدد المراجعين الذين يُرسَلون بالتوازي عندما لا يُحدَّد عدد صريح.';

  @override
  String get settingsReviewLevelLabel => 'مستوى المراجعة';

  @override
  String get settingsReviewLevelHelp =>
      'مدى عمق مراجعة الذكاء الاصطناعي، ومقدار ما يُبلَّغ عنه مقدَّمًا مما تجده. لا يُتجاهل أي شيء — المستوى الأخف يجمع الملاحظات الطفيفة بدلًا من إسقاطها.';

  @override
  String get reviewLevelLight => 'خفيف';

  @override
  String get reviewLevelBalanced => 'متوازن';

  @override
  String get reviewLevelThorough => 'شامل';

  @override
  String get reviewLevelLightHint =>
      'مراجع واحد. لا يُبلَّغ مقدَّمًا إلا عما يهم فعليًا.';

  @override
  String get reviewLevelBalancedHint =>
      'ثلاثة مراجعين يغطون ضمان الجودة والبنية والتنفيذ.';

  @override
  String get reviewLevelThoroughHint =>
      'يضيف متخصصين في الأمان والأداء، ويبلّغ عن كل ما يُعثر عليه.';

  @override
  String get askAiReviewAtLevel => 'المراجعة بمستوى مختلف';

  @override
  String get reviewFindingResolve => 'تم الإصلاح';

  @override
  String get reviewFindingResolveHint =>
      'ضع علامة على هذه الملاحظة كمُصلَحة. لن تُحتسب بعد الآن ضد المراجعة.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'المراجع $number';
  }

  @override
  String get reviewFindingDismiss => 'تجاهل';

  @override
  String get reviewFindingDismissHint =>
      'ليست مشكلة حقيقية. سيتوقف المراجعون عن الإشارة إلى هذا النمط في طلبات السحب المستقبلية.';

  @override
  String get reviewFindingReopen => 'إعادة فتح';

  @override
  String get reviewFindingStatusUndoLabel => 'حالة الملاحظة';

  @override
  String get reviewFindingDismissTitle => 'تجاهل هذه الملاحظة';

  @override
  String get reviewFindingDismissReasonHint =>
      'لماذا لا ينطبق هذا؟ سيقرؤه المراجعون.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'تعذّر تحديث الملاحظة: ⁨$error⁩';
  }

  @override
  String get reviewStaleTitle => 'هذه المراجعة قديمة';

  @override
  String get reviewStaleBody =>
      'تقدّم طلب السحب منذ إجراء هذه المراجعة. قد تشير الملاحظات إلى كود لم يعد موجودًا.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'روجع عند ⁨$sha⁩';
  }

  @override
  String get reviewStaleRerun => 'مراجعة مرة أخرى';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'المراجعة قديمة على ⁨#$prNumber⁩';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title فيه إيداعات جديدة منذ آخر مراجعة له.';
  }

  @override
  String get reviewCategorySecurity => 'الأمان';

  @override
  String get reviewCategoryStability => 'الاستقرار';

  @override
  String get reviewCategoryDataIntegrity => 'سلامة البيانات';

  @override
  String get reviewCategoryCorrectness => 'الصحة';

  @override
  String get reviewCategoryPerformance => 'الأداء';

  @override
  String get reviewCategoryMaintainability => 'قابلية الصيانة';

  @override
  String get reviewEffortQuickWin => 'مكسب سريع';

  @override
  String get reviewEffortModerate => 'متوسط';

  @override
  String get reviewEffortHeavyLift => 'جهد كبير';

  @override
  String get reviewProposedFix => 'الإصلاح المقترح';

  @override
  String get reviewAiAgentPrompt => 'موجّه لوكلاء الذكاء الاصطناعي';

  @override
  String get reviewCopyAiPrompt => 'نسخ الموجّه';

  @override
  String get settingsWorkspaceAdminOnly =>
      'لا يمكن تغيير هذه الإعدادات إلا لمسؤولي مساحة العمل.';

  @override
  String get settingsModelsTitle => 'النماذج';

  @override
  String get settingsModelsDescription =>
      'النموذج والجهد اللذان يعمل بهما التشغيل حين لا يسمّي أحد أيًّا منهما، والنموذج الذي تستخدمه المهام القصيرة.';

  @override
  String get settingsModelsDefaultTitle => 'النموذج الافتراضي';

  @override
  String get settingsModelsDefaultDescription =>
      'تعمل المحادثات وعقد خطوط الأنابيب والجدولات التي لا تسمّي نموذجًا بهذا النموذج. يمكن للمحادثة تغييره في أي وقت.';

  @override
  String get settingsModelsDefaultUnset => 'غير مُحدَّد';

  @override
  String get settingsModelsDefaultMissing =>
      'بلا نموذج افتراضي، يُرفض أي تشغيل لا يسمّي نموذجًا حتى يختار أحد نموذجًا.';

  @override
  String get settingsModelsSmallTaskTitle => 'نموذج المهام القصيرة';

  @override
  String get settingsModelsSmallTaskDescription =>
      'تستخدم العناوين والملخصات والمهام القصيرة الأخرى هذا النموذج. يختار “تلقائي” نموذجًا سريعًا من مزوّد النموذج الافتراضي.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'تلقائي';

  @override
  String get workspaceBudgetTitle => 'الميزانية الشهرية';

  @override
  String get workspaceBudgetDescription =>
      'أقصى ما يمكن أن تكلّفه تشغيلات مساحة العمل هذه في شهر تقويمي واحد، محسوبًا بالتوقيت العالمي المنسّق.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return 'أُنفق $spent من $limit هذا الشهر ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return 'أُنفق $spent هذا الشهر. لم يُحدَّد حد.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'الحد الشهري';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'أدخل مبلغاً أكبر من صفر، حتى $max.';
  }

  @override
  String get workspaceBudgetSave => 'حفظ الحد';

  @override
  String get workspaceBudgetRemove => 'إزالة الحد';

  @override
  String get workspaceBudgetHardStopTitle =>
      'إيقاف التشغيلات غير المراقبة عند الحد';

  @override
  String get workspaceBudgetHardStopDescription =>
      'عندما يبلغ إنفاق هذا الشهر الحد، تنتظر التشغيلات التي تبدأ دون أن يكتب أحد شيئاً (الجدولة والأهداف وردود PR والتقارير الواردة من المحادثات الفرعية) حتى 7 أيام بانتظار حد أعلى أو حلول الشهر التالي، ولا يستطيع الوكلاء بدء محادثات فرعية. تكتمل التشغيلات الجارية، وتبدأ أي رسالة يرسلها شخص تشغيلاً. عند إيقاف الخيار، لا يسجّل بلوغ الحد سوى تحذير.';

  @override
  String get workspaceBudgetBlockedTitle => 'بلغ الحد الشهري';

  @override
  String get workspaceBudgetBlockedBody =>
      'التشغيلات التي لم يبدأها أحد بالكتابة تنتظر، ولا يستطيع الوكلاء بدء محادثات فرعية. ارفع الحد أو أزله ليمضي، أو انتظر الشهر التالي.';

  @override
  String get chatMyAccountsTitle => 'حسابات الدردشة المرتبطة';

  @override
  String get settingsServerSso => 'تسجيل الدخول الموحّد';

  @override
  String get settingsServerSsoDescription =>
      'تسجيل الدخول عبر SAML وOpenID Connect مع توفير المستخدمين';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'يمكن للمستخدمين تسجيل الدخول عبر هذا الموفّر';

  @override
  String get ssoEnabledDescriptionOn => 'تسجيل الدخول فعّال لهذا الموفّر';

  @override
  String get ssoIdpMetadataLabel => 'XML لبيانات تعريف IdP';

  @override
  String get ssoIdpMetadataHint => 'الصق XML الخاص بـEntityDescriptor من IdP';

  @override
  String get ssoEmailAttributeLabel => 'سمة البريد الإلكتروني';

  @override
  String get ssoDisplayNameAttributeLabel => 'سمة اسم العرض';

  @override
  String get ssoGroupsAttributeLabel => 'سمة المجموعات';

  @override
  String get ssoIssuerLabel => 'عنوان URL للمُصدِر';

  @override
  String get ssoClientIdLabel => 'معرّف العميل';

  @override
  String get ssoGroupsClaimLabel => 'مطالبة المجموعات';

  @override
  String get ssoAutoMemberLabel =>
      'إضافة المستخدمين إلى كل مساحة عمل عند أول تسجيل دخول';

  @override
  String get ssoAutoMemberDescription => 'أوقفه لاشتراط دعوة لكل مساحة عمل';

  @override
  String get ssoAllowJitLabel =>
      'توفير المستخدمين غير المعروفين عند أول تسجيل دخول';

  @override
  String get ssoAllowJitDescription =>
      'أوقفه لرفض المستخدمين الذين ليس لديهم حساب موجود';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'قبول تسجيل الدخول غير المطلوب (المبدوء من IdP)';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'حصرًا لبوابات IdP التي تشغّل التطبيقات مباشرة';

  @override
  String get ssoWantResponseSignedLabel => 'اشتراط مغلّف استجابة موقّع';

  @override
  String get ssoWantResponseSignedDescription =>
      'تواقيع التأكيدات مطلوبة دائمًا';

  @override
  String get ssoTestConnectionButton => 'اختبار الاتصال';

  @override
  String get ssoTestConnectionOk => 'الاتصال يعمل:';

  @override
  String get ssoCopySpMetadata => 'نسخ بيانات تعريف SP';

  @override
  String get ssoCopySpMetadataDone => 'نُسخت بيانات تعريف SP إلى الحافظة';

  @override
  String get ssoSavedToast => 'حُفظت إعدادات تسجيل الدخول الموحّد';

  @override
  String get ssoUnavailable =>
      'لا يعرض هذا الخادم إعدادات تسجيل الدخول الموحّد. حدّث ملف الخادم الثنائي وحاول مجددًا.';

  @override
  String get ssoScimCardTitle => 'توفير المستخدمين (SCIM)';

  @override
  String get ssoScimDescription =>
      'وجّه موصل SCIM لدى موفّر الهوية إلى نقطة النهاية أدناه مع رمز وصول من نوع bearer. إلغاء التوفير يُبطل الجلسات والوصول إلى مساحات العمل خلال ثوانٍ. يجب أن يكون الخادم قابلاً للوصول من IdP (نفق أو عنوان URL عام).';

  @override
  String get ssoScimEndpoint => 'نقطة نهاية SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'حدد عنوان URL العام للخادم أو فعّل نفقًا أولًا';

  @override
  String get ssoScimRegenerate => 'إعادة إنشاء رمز الوصول';

  @override
  String get ssoScimRegenerateConfirm =>
      'إنشاء رمز وصول bearer جديد لـSCIM؟ يتوقف الرمز السابق عن العمل فورًا.';

  @override
  String get ssoScimTokenTitle => 'رمز وصول bearer';

  @override
  String get ssoScimTokenPresent => 'يوجد رمز وصول مضبوط';

  @override
  String get ssoScimTokenAbsent => 'لا رمز وصول بعد — أنشئ واحدًا لتفعيل SCIM';

  @override
  String get ssoScimTokenOnce => 'رمز وصول SCIM (يُعرض مرة واحدة)';

  @override
  String ssoSignInWith(String provider) {
    return 'تسجيل الدخول عبر $provider';
  }

  @override
  String get ssoOpensBrowser => 'يفتح متصفحك لإكمال تسجيل الدخول';

  @override
  String get ssoWaitingForBrowser => 'في انتظار متصفحك لإكمال تسجيل الدخول…';

  @override
  String get ssoBrowserOpenFailed => 'تعذّر فتح متصفحك لتسجيل الدخول الموحّد';

  @override
  String get ssoUseManualPairing =>
      'تسجيل الدخول بدعوة أو مفتاح اقتران بدلًا من ذلك';

  @override
  String get ssoHideManualPairing => 'إخفاء الاقتران اليدوي';

  @override
  String get ssoClientIdHint => 'عميل عام (PKCE) — لا حاجة إلى سر';

  @override
  String get ssoClientSecretLabel => 'سر العميل (اختياري)';

  @override
  String get ssoClientSecretHintUnset => 'مطلوب فقط لعملاء IdP السرّيين';

  @override
  String get ssoClientSecretHintSet =>
      'يوجد سر مخزَّن — اتركه فارغًا للإبقاء عليه';

  @override
  String get ssoPairingToggle =>
      'السماح بالاقتران اليدوي (رموز الدعوة ومفاتيح الاقتران)';

  @override
  String get ssoPairingToggleDescription =>
      'أوقفه لجعل الانضمام عبر تسجيل الدخول الموحّد فقط — تصل الأجهزة الجديدة عبر تسجيلات دخول SSO؛ وتستمر الأجهزة الحالية في العمل';

  @override
  String get ssoPairConfirmTitle => 'الاتصال بالخادم؟';

  @override
  String ssoPairConfirmBody(String server) {
    return 'وصلت بيانات اعتماد تسجيل دخول للخادم ⁨$server⁩، لكن لم يُبدأ أي تسجيل دخول من هذا التطبيق. هل تريد الاتصال بهذا الخادم؟';
  }

  @override
  String get ssoPairConfirmConnect => 'اتصال';

  @override
  String get ssoPairConfirmCancel => 'تجاهل';

  @override
  String get forgeConnections => 'استضافة الكود';

  @override
  String get connect => 'اتصال';

  @override
  String get disconnect => 'قطع الاتصال';

  @override
  String get notConnected => 'غير متصل';

  @override
  String get checkingConnection => 'جارٍ التحقق من الاتصال…';

  @override
  String forgeTokenTitle(String forge) {
    return 'رمز وصول $forge';
  }

  @override
  String get settingsAudio => 'الصوت';

  @override
  String get settingsAudioDescription =>
      'الميكروفون والإملاء واكتشاف الاجتماعات وإخراج المشهد الصوتي.';

  @override
  String get audioDevicesSection => 'أجهزة الصوت';

  @override
  String get inputProfileSection => 'ملف الإدخال';

  @override
  String get inputProfileVoiceIsolation => 'عزل الصوت';

  @override
  String get inputProfileVoiceIsolationHint =>
      'صوتك في المقدمة. تُخفَّض مستويات الموسيقى والفيديو وأي أصوات أخرى حولك قبل تحويل الإملاء والاجتماعات إلى نص.';

  @override
  String get inputProfileStudio => 'استوديو';

  @override
  String get inputProfileStudioHint =>
      'الميكروفون كما هو، دون أي معالجة. مناسب لغرفة هادئة أو لميكروفون ينظف صوته بنفسه.';

  @override
  String get inputProfileCustom => 'مخصص';

  @override
  String get inputProfileCustomHint => 'اختر المعالجة بنفسك.';

  @override
  String get inputProfileEchoCancellation => 'إلغاء الصدى';

  @override
  String get inputProfileEchoCancellationHint =>
      'يزيل من الميكروفون ما يشغّله هذا الكمبيوتر، فلا يُسجَّل الفيديو أو المكالمة على أنه أنت.';

  @override
  String get inputProfileNoiseSuppression => 'إلغاء الضوضاء';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'يخفض الأصوات التي ليست صوتك قبل تحويله إلى نص.';

  @override
  String get voiceInputBehaviorSection => 'الإملاء والاجتماعات';

  @override
  String get audioOutputDeviceTitle => 'جهاز الإخراج';

  @override
  String get audioOutputDefaultHint =>
      'يُشغَّل كل صوت التطبيق عبر مخرج النظام الافتراضي.';

  @override
  String get audioOutputGone =>
      'جهاز الإخراج المحدد لم يعد متصلاً — يُستخدم الجهاز الافتراضي للنظام حتى تختار جهازًا آخر.';

  @override
  String get reviewHubIntroBody =>
      'يحلل الوكلاء الفروقات، ويحددون مناطق التغيير، ويتوصلون إلى حكم بالإجماع.';

  @override
  String get reviewHubAlreadyRunning =>
      'هناك مراجعة قيد التشغيل بالفعل لطلب السحب هذا';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'منذ المراجعة الأخيرة: $resolved تم حلها · $added جديدة · $open لا تزال مفتوحة';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'تمت المراجعة سابقًا عند ⁨$sha⁩';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'إرسال $count من النتائج إلى الوكيل';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'إرسال $count من النتائج المحددة إلى الوكيل';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'التعليق على $count من النتائج المحددة';
  }

  @override
  String get webConnectStayConnected => 'البقاء متصلاً على هذا الجهاز';

  @override
  String get webConnectStayConnectedDetail =>
      'البقاء متصلاً على هذا الجهاز (يخزّن مفتاحك في هذا المتصفح)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'فشل إنشاء مساحة العمل: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'تم الإيداع $relative';
  }

  @override
  String get newConversation => 'محادثة جديدة';

  @override
  String get untitledConversation => 'محادثة بلا عنوان';

  @override
  String get conversationTitleOptionalHint =>
      'اختياري — اتركه فارغًا وسيسميه نموذج العناوين تلقائيًا';

  @override
  String get contentSynthesizerUnavailable =>
      'وكيل Content synthesizer غير موجود أو ليس لديه مشغّل يعمل';

  @override
  String get conversationTitleGenerate => 'توليد';

  @override
  String get conversationTitleNoMessages =>
      'أرسل رسالة أولًا، فالعنوان يُولَّد منها.';

  @override
  String get conversationTitleGenerateFailed =>
      'تعذّر توليد عنوان. حاول مرة أخرى.';

  @override
  String get startThread => 'بدء سلسلة';

  @override
  String get deleteSpaceConfirm =>
      'هل تريد حذف هذه المساحة؟ ستُفقد كل الرسائل.';

  @override
  String threadTabTitle(String title) {
    return 'سلسلة: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رد',
      many: '$count ردًا',
      few: '$count ردود',
      two: 'ردان',
      one: 'رد واحد',
      zero: 'لا ردود',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'آخر رد $time';
  }

  @override
  String get signInAgain => 'تسجيل الدخول مجددًا';

  @override
  String get forgeSignInBannerTitle =>
      'استضافة الكود غير متصلة في مساحة العمل هذه';

  @override
  String get forgeSignInBannerBody =>
      'انتهت صلاحية تسجيل دخول أو أُلغي، أو أن مساحة العمل هذه تستخدم GitHub App خاصًا بها. طلبات السحب والمراجعات ومزامنة المستودعات متوقفة حتى تسجّل الدخول.';

  @override
  String get forgeSignInBannerAction => 'تسجيل الدخول';

  @override
  String get ticketing => 'التذاكر';

  @override
  String get ticketingProviderHelp =>
      'حيث تُخزَّن تذاكرك. الخيار «محلي» يبقيها داخل Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (قريبًا)';
  }

  @override
  String get ticketProviderLocal => 'محلي';

  @override
  String get providerApps => 'تطبيقات الموفّرين';

  @override
  String get providerAppsDescription =>
      'تطبيقات سجّلها هذا الخادم بنفسه لدى كل مزوّد. يسجّل الأشخاص الدخول من خلالها، وتعمل عليها المهام الخلفية مثل الـ webhooks والاستطلاع والمزامنة، وليس على تسجيل دخول أي شخص.';

  @override
  String get providerAppId => 'معرّف التطبيق';

  @override
  String get providerPrivateKey => 'المفتاح الخاص';

  @override
  String get providerClientId => 'معرّف العميل';

  @override
  String get providerClientSecret => 'سر العميل';

  @override
  String get providerCallbackUrl => 'عنوان URL لرد الاتصال';

  @override
  String get providerAppFullyConfigured =>
      'يمكن للخادم التصرف باسم نفسه، ويمكن للأشخاص تسجيل الدخول.';

  @override
  String get providerAppServerOnly =>
      'يمكن للخادم التصرف باسم نفسه. أضف معرّف عميل وسرًا للسماح للأشخاص بتسجيل الدخول.';

  @override
  String get providerAppSignInOnly =>
      'يمكن للأشخاص تسجيل الدخول. تعود الأعمال الخلفية إلى بيانات اعتمادهم.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'بيانات الاعتماد تعمل. مثبّت على: ⁨$accounts⁩';
  }

  @override
  String get couldNotOpenBrowser =>
      'تعذّر فتح أي متصفح. انسخ الرابط وأكمل تسجيل الدخول بنفسك.';

  @override
  String get contextUsage => 'استخدام السياق';

  @override
  String get contextUsageFull => 'ممتلئ';

  @override
  String get contextUsageTokens => 'رمز';

  @override
  String get contextSeeMore => 'عرض المزيد';

  @override
  String get contextSegmentSystemPrompt => 'موجّه النظام';

  @override
  String get contextSegmentRules => 'القواعد';

  @override
  String get contextSegmentSkills => 'المهارات';

  @override
  String get contextSegmentToolDefinitions => 'تعريفات الأدوات';

  @override
  String get contextSegmentMcpTools => 'أدوات MCP والأدوات الديناميكية';

  @override
  String get contextSegmentDeferredTools => 'أدوات تُحمَّل عند الطلب';

  @override
  String get contextSegmentSubagents => 'المحادثات الفرعية';

  @override
  String get contextSegmentMemory => 'الذاكرة';

  @override
  String get contextSegmentConversation => 'المحادثة';

  @override
  String get contextSegmentRunner => 'موجّه المشغّل وأدواته وعمل الدورة';

  @override
  String get contextUsageMeasured => 'أبلغ عنه آخر استدعاء للنموذج';

  @override
  String get contextUsageEstimated => 'تقدير حتى يبلغ تشغيلٌ عن الاستخدام';

  @override
  String get contextExplorerTitle => 'السياق';

  @override
  String get contextExplorerEverything => 'كل شيء';

  @override
  String get contextExplorerSelectPart => 'اختر جزءًا لفحص محتواه';

  @override
  String get contextExplorerUnavailable => 'تفصيل السياق غير متاح';

  @override
  String get contextRetry => 'إعادة المحاولة';

  @override
  String get settingsFieldOptional => 'اختياري';

  @override
  String get settingsFilterHint => 'تصفية هذه القائمة';

  @override
  String get settingsValueNotAvailable => 'غير متاح بعد';

  @override
  String get settingsNoEntriesYet => 'لا شيء هنا بعد';

  @override
  String get settingsChangedBadge => 'معدَّل';

  @override
  String get ssoConnectionCardDescription =>
      'اختر كيفية تسجيل الأشخاص الدخول إلى هذا الخادم، ثم فعّل ذلك الاتصال.';

  @override
  String get ssoUseSamlForSignIn => 'استخدام SAML لتسجيل الدخول';

  @override
  String get ssoUseOidcForSignIn => 'استخدام OpenID Connect لتسجيل الدخول';

  @override
  String get ssoSaveConnection => 'حفظ الاتصال';

  @override
  String get ssoStateLive => 'يعمل';

  @override
  String get ssoStateConfiguredOff => 'مُهيّأ، متوقف';

  @override
  String get ssoStateOnIncomplete => 'مفعّل، غير مكتمل';

  @override
  String get ssoStateActive => 'نشط';

  @override
  String get ssoStateAllowed => 'مسموح';

  @override
  String get ssoStateNoToken => 'لا يوجد رمز وصول';

  @override
  String get ssoSummaryDirectorySync => 'مزامنة الدليل';

  @override
  String get ssoSummaryManualPairing => 'اقتران يدوي';

  @override
  String get ssoNoMethodLiveNote =>
      'لا توجد طريقة تسجيل دخول قيد التشغيل. تنضم الأجهزة الجديدة بدعوة أو مفتاح اقتران حتى تهيّئ اتصالاً وتفعّله.';

  @override
  String get ssoMethodSamlBlurb =>
      'لموفّري الهوية الذين يدعمون SAML 2.0، مثل Okta أو Entra ID أو Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'لموفّري الهوية الذين يدعمون OpenID Connect. عادةً هو الأسهل إعدادًا بين الاثنين.';

  @override
  String get ssoGroupIdentityProvider => 'موفّر الهوية';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'من أين تأتي التأكيدات، وكيف يتحقق هذا الخادم منها.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'المُصدِر الذي يثق به هذا الخادم، والعميل الذي يوثّق هويته به.';

  @override
  String get ssoSpEntityIdShortLabel => 'معرّف كيان SP';

  @override
  String get ssoSpEntityIdDescription =>
      'اتركه فارغًا لاشتقاقه من عنوان URL للخادم.';

  @override
  String get ssoIssuerDescription =>
      'عنوان URL الأساسي الذي يقدّم مستند الاكتشاف الخاص بالموفّر.';

  @override
  String get ssoSecretStored => 'مخزَّن';

  @override
  String get ssoGroupHandoff => 'ما يحتاجه موفّر الهوية لديك';

  @override
  String get ssoGroupHandoffDescription =>
      'الصق هذه القيم في التطبيق الذي أنشأته لدى موفّرك.';

  @override
  String get ssoOriginUnknownTitle =>
      'هذا الخادم لا يعرف عنوان URL العام الخاص به';

  @override
  String get ssoOriginUnknownBody =>
      'تُبنى عناوين تسجيل الدخول ورد الاتصال منه، لذا لا يستطيع موفّرك الوصول إلى هذا الخادم حتى يُحدَّد عنوان. أضف عنوان URL عامًا أو فعّل نفقًا من الخادم ← الاتصال.';

  @override
  String get ssoAcsUrlLabel => 'عنوان URL لخدمة مستهلك التأكيدات (ACS)';

  @override
  String get ssoAcsUrlDescription => 'حيث ينشر موفّرك التأكيد الموقَّع.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'معرّف كيان موفّر الخدمة';

  @override
  String get ssoMetadataUrlLabel => 'عنوان URL لبيانات SP الوصفية';

  @override
  String get ssoMetadataUrlDescription =>
      'الموفّرون الذين يستوردون البيانات الوصفية يمكنهم جلبها من هنا بدلاً من ذلك.';

  @override
  String get ssoRedirectUriLabel => 'معرّف URI لإعادة التوجيه';

  @override
  String get ssoRedirectUriDescription =>
      'أضف هذا إلى معرّفات URI المسموح بها لإعادة التوجيه في تطبيق موفّرك.';

  @override
  String get ssoSignInUrlLabel => 'عنوان URL لتسجيل الدخول';

  @override
  String get ssoSignInUrlDescription =>
      'وجّه الأشخاص إلى هنا لبدء تسجيل دخول موحّد.';

  @override
  String get ssoGroupAttributeMapping => 'تعيين السمات';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'أي مطالبة تحمل كل حقل. أبقِ الإعدادات الافتراضية ما لم يغيّر موفّرك أسماءها.';

  @override
  String get ssoGroupAccess => 'الوصول والأدوار';

  @override
  String get ssoGroupAccessDescription =>
      'ما يُسمح لمن ينجح في تسجيل الدخول بفعله.';

  @override
  String get ssoDefaultRoleShortLabel => 'الدور الافتراضي';

  @override
  String get ssoDefaultRoleDescription =>
      'يُمنح لكل من لا تطابق مجموعاتُه أي تعيين أدناه.';

  @override
  String get ssoRoleMapShortLabel => 'تعيين المجموعات إلى الأدوار';

  @override
  String get ssoRoleMapDescription =>
      'المجموعة الأولى المطابقة هي المعتمدة. لا يمكن منح دور المالك بهذه الطريقة.';

  @override
  String get ssoRoleMapGroupHint => 'اسم المجموعة من موفّرك';

  @override
  String get ssoRoleMapAdd => 'إضافة تعيين';

  @override
  String get ssoRoleMapEmpty =>
      'لا توجد تعيينات — يحصل الجميع على الدور الافتراضي.';

  @override
  String get ssoClockSkewShortLabel => 'انحراف الساعة';

  @override
  String get ssoClockSkewDescription =>
      'ثوانٍ من التسامح في الطوابع الزمنية للتأكيدات. القيمة 90 تناسب معظم الموفّرين.';

  @override
  String get ssoScimGenerate => 'إنشاء رمز وصول';

  @override
  String get ssoScimTokenOnceBody =>
      'نُسخ إلى الحافظة. يُعرض مرة واحدة ولا يمكن استعادته، فالصقه لدى موفّرك الآن.';

  @override
  String get ssoPairingCardTitle => 'الاقتران اليدوي';

  @override
  String get ssoPairingCardDescription =>
      'الطريقة الأخرى للدخول إلى هذا الخادم: رموز الدعوة ومفاتيح الاقتران، للأجهزة التي لا تمر عبر تسجيل الدخول الموحّد.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count من $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'لا يوجد موفّر متصل، لذا لا يملك وقت تشغيل الوكلاء المدمج ما يعمل عليه. أضف مفتاح API أو سجّل الدخول إلى أحد الموفّرين أدناه.';

  @override
  String get providersFilterHint => 'تصفية الموفّرين';

  @override
  String get providersNoneMatch => 'لا شيء يطابق هذه التصفية';

  @override
  String get providerDeniedHereTitle => 'مرفوض في مساحة العمل هذه';

  @override
  String get providerDeniedHereBody =>
      'لا يستطيع الوكلاء هنا استخدام هذا الموفّر رغم أنه متصل. مساحات العمل الأخرى غير متأثرة.';

  @override
  String get providerNeedsSignIn => 'سجّل الدخول لاستخدام هذا الموفّر';

  @override
  String get providerNeedsApiKey => 'أضف مفتاح API لاستخدام هذا الموفّر';

  @override
  String get providerApiKeyLabel => 'مفتاح API';

  @override
  String get providerGenerationDefaults => 'الإعدادات الافتراضية للموفّر';

  @override
  String get providerNoModelsYet =>
      'لم يُبلَّغ عن أي نماذج بعد. صِل الموفّر ثم زامِن.';

  @override
  String get providerModelsFilterHint => 'تصفية النماذج';

  @override
  String get adaptersNoneReadyNote =>
      'لم يُعثر على أي من أدوات CLI للمشغّلات المفهرسة على هذا الجهاز. ثبّت أحدها ثم حدّث.';

  @override
  String get adaptersFilterHint => 'تصفية المشغّلات';

  @override
  String get adaptersLaunchGroup => 'الإطلاق';

  @override
  String get adaptersLaunchGroupDescription =>
      'ما يُعطى لهذا المشغّل عندما يبدؤه وكيل. يمكنك ضبط هذه القيم قبل تثبيت الـ CLI إذا شئت.';

  @override
  String get adaptersEnvNone => 'لا شيء مضبوط';

  @override
  String adaptersEnvCount(int count) {
    return 'تم ضبط $count';
  }

  @override
  String get adapterArgumentsDescription =>
      'تُلحق بسطر أوامر المشغّل عند كل إطلاق.';

  @override
  String get settingsStateFailed => 'فشل';

  @override
  String get providerAppsGroupServer => 'التصرف باسم الخادم';

  @override
  String get providerAppsGroupServerDescription =>
      'تستخدمه مساحات العمل التي تتبع تطبيقات تسجيل الدخول لهذا الخادم. مساحة العمل التي تستخدم تطبيقاتها الخاصة تُعدّ تطبيقها ضمن مساحة العمل ← التكاملات.';

  @override
  String get providerAppsGroupPrConversations => 'محادثات طلبات السحب';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'طريقة تواصل المطورين مع هذا الخادم على GitHub في مساحات العمل التي تتبعه. تملك مساحة العمل التي تستخدم تطبيقاتها الخاصة بوتها الخاص ضمن مساحة العمل ← التكاملات. يعمل دون webhook أو عنوان عام، إذ يستطلع الخادم التحديثات.';

  @override
  String get providerAppBotLogin => 'اسم دخول البوت';

  @override
  String get providerAppBotLoginEmpty =>
      'اختبر الاتصال للحصول على اسم دخول البوت.';

  @override
  String get providerAppAskOnGitHub => 'السؤال على GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'اذكر اسم دخول البوت أعلاه في تعليق على طلب سحب — اللاحقة ⁨[bot]⁩ اختيارية — لطلب مراجعة أو طرح سؤال، أو رُدَّ داخل سلاسل مراجعته، أو أضف التسمية ⁨`ai-review`⁩ لطلب مراجعة.';

  @override
  String get providerAppsGroupSignIn => 'تسجيل دخول الأشخاص';

  @override
  String get providerAppsGroupSignInDescription =>
      'يتيح لكل عضو ربط حسابه الخاص والحصول على بيانات اعتماد خاصة به.';

  @override
  String get providerAppCapActsAsServer => 'يتصرف باسم الخادم';

  @override
  String get providerAppCapSignsIn => 'يسجّل دخول الأشخاص';

  @override
  String get portLabel => 'المنفذ';

  @override
  String get mcpBridgedToolsLabel => 'الأدوات';

  @override
  String get guardrailFamilyFiles => 'الملفات';

  @override
  String get guardrailFamilyGit => 'Git وطلبات السحب';

  @override
  String get guardrailFamilyMachine => 'الجهاز والشبكة';

  @override
  String get guardrailFamilyControl => 'الأسرار ومساحة العمل';

  @override
  String get guardrailScopeFieldLabel => 'تحرير القواعد لـ';

  @override
  String get guardrailScopeFieldDescription =>
      'النطاق الأضيق يغلب الأوسع. القواعد المضبوطة هنا تُطبَّق فوق ما هو موروث.';

  @override
  String get guardrailClearAllHere => 'مسح الكل';

  @override
  String get guardrailFamilyCommands => 'الأوامر';

  @override
  String get guardrailStandingApproval => 'موافقة سارية';

  @override
  String guardrailEntryAllow(String what) {
    return 'السماح: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'السؤال أولًا: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'الرفض: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'الفروع $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'المسارات $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'المضيفون $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'الأوامر $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'الأدوات $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'الأوامر التي تبدأ بـ $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'على الأكثر $count في وقت واحد';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'على الأكثر $amount سنت';
  }

  @override
  String get guardrailCoversEverything => 'كل إجراء من هذا النوع';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'بواسطة $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'ينتهي في $time';
  }

  @override
  String get guardrailEntryNoEnd => 'حتى الإبطال';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'إبطال: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'تعذّر الإبطال. حاول مرة أخرى.';

  @override
  String get guardrailEntryInactive => 'غير سارية أثناء الرفض';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مسموح في $count حالة مدرجة أدناه',
      many: 'مسموح في $count حالة مدرجة أدناه',
      few: 'مسموح في $count حالات مدرجة أدناه',
      two: 'مسموح في حالتين مدرجتين أدناه',
      one: 'مسموح في حالة واحدة مدرجة أدناه',
      zero: 'مسموح في $count حالة مدرجة أدناه',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنطبق هنا أيضًا $count موافقة سارية على مساحة العمل بأكملها.',
      many: 'تنطبق هنا أيضًا $count موافقة سارية على مساحة العمل بأكملها.',
      few: 'تنطبق هنا أيضًا $count موافقات سارية على مساحة العمل بأكملها.',
      two: 'تنطبق هنا أيضًا موافقتان ساريتان على مساحة العمل بأكملها.',
      one: 'تنطبق هنا أيضًا موافقة سارية واحدة على مساحة العمل بأكملها.',
      zero: 'لا تنطبق هنا أي موافقة سارية على مساحة العمل بأكملها.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count موافقة سارية مُعيّنة لمساحات فردية أو وكلاء فرديين. اختر المساحة أو الوكيل أعلاه لرؤيتها.',
      many:
          '$count موافقة سارية مُعيّنة لمساحات فردية أو وكلاء فرديين. اختر المساحة أو الوكيل أعلاه لرؤيتها.',
      few:
          '$count موافقات سارية مُعيّنة لمساحات فردية أو وكلاء فرديين. اختر المساحة أو الوكيل أعلاه لرؤيتها.',
      two:
          'موافقتان ساريتان مُعيّنتان لمساحتين أو وكيلين. اختر المساحة أو الوكيل أعلاه لرؤيتهما.',
      one:
          'موافقة سارية واحدة مُعيّنة لمساحة واحدة أو وكيل واحد. اختر المساحة أو الوكيل أعلاه لرؤيتها.',
      zero: 'لا توجد موافقات سارية مُعيّنة لمساحات فردية أو وكلاء فرديين.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'العزل';

  @override
  String get sandboxingCardDescription =>
      'ما إذا كان عمل الوكلاء يجري معزولاً عن هذا المضيف، وما الذي لا يزال بوسع الوكيل المعزول الوصول إليه.';

  @override
  String get sandboxBackendNoneActive => 'المضيف، دون عزل';

  @override
  String get sandboxSummaryHost => 'المضيف';

  @override
  String get sandboxGroupIsolation => 'العزل';

  @override
  String get sandboxGroupIsolationDescription =>
      'أين تجري فعليًا عمليات الوكيل وكتاباته للملفات.';

  @override
  String get sandboxGroupAgentActions => 'ما يُسمح للوكلاء بفعله';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'تُحدِّد أذونات الوكلاء ما إذا كان الدفع إلى مستودع بعيد وفتح طلب سحب والوصول إلى الشبكة مسموحًا به أو يتطلب السؤال أولًا أو مرفوضًا.';

  @override
  String get sandboxBackendFieldDescription =>
      'الخيار التلقائي ينتقي أقوى ما يدعمه هذا المضيف. ثبّت واحدًا لمنع تغيّره دون علمك.';

  @override
  String get sandboxSummaryInForce => 'ساري المفعول';

  @override
  String get rigsInstallHintLabel => 'كيفية التثبيت';

  @override
  String get rigsStarting => 'قيد البدء';

  @override
  String get rigsResidentMemory => 'الذاكرة المقيمة';

  @override
  String get notInstalledLabel => 'غير مثبّت';

  @override
  String ssoOtherKindUnsaved(String method) {
    return 'لدى $method تغييرات غير محفوظة';
  }

  @override
  String get collapseComment => 'طي التعليق';

  @override
  String get expandComment => 'توسيع التعليق';

  @override
  String get suggestedChange => 'تغيير مقترح';

  @override
  String get emptyComment => 'تعليق فارغ';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رد',
      many: '$count ردًا',
      few: '$count ردود',
      two: 'ردان',
      one: 'رد واحد',
      zero: 'لا ردود',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محادثة غير محلولة',
      many: '$count محادثةً غير محلولة',
      few: '$count محادثات غير محلولة',
      two: 'محادثتان غير محلولتان',
      one: 'محادثة واحدة غير محلولة',
      zero: 'لا توجد محادثات غير محلولة',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'مراجعة معلّقة';

  @override
  String failedToResolveConversation(String error) {
    return 'تعذّر تحديث المحادثة: $error';
  }

  @override
  String get addSingleComment => 'إضافة تعليق واحد';

  @override
  String get addToReview => 'إضافة إلى المراجعة';

  @override
  String get startAReview => 'بدء مراجعة';

  @override
  String get commentModeAgent => 'الوكيل';

  @override
  String get commentModeComment => 'تعليق';

  @override
  String get commentModeReview => 'مراجعة';

  @override
  String get commentDestination => 'وجهة التعليق';

  @override
  String get commentHintAgent => 'إرسال إلى الوكيل…';

  @override
  String get commentHintReview => 'إضافة إلى المراجعة…';

  @override
  String get reviewNeedsABody =>
      'اكتب ملخصًا أو أضف تعليقًا مضمّنًا إلى قائمة الانتظار أولاً';

  @override
  String get reviewSubmitted => 'تم إرسال المراجعة';

  @override
  String get finishYourReview => 'أنهِ مراجعتك';

  @override
  String get commentVerdict => 'تعليق';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعليق معلّق',
      many: '$count تعليقًا معلّقًا',
      few: '$count تعليقات معلّقة',
      two: 'تعليقان معلّقان',
      one: 'تعليق واحد معلّق',
      zero: 'لا تعليقات معلّقة',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'و$count أخرى';
  }

  @override
  String get queuedCommentHint => 'يُرسل هذا التعليق عند إرسال مراجعتك.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'الأسطر من $start إلى $end';
  }

  @override
  String get claudeAccountsTitle => 'حسابات Claude Code';

  @override
  String get claudeAccountsDescription =>
      'كل حساب هو تسجيل دخول منفصل إلى Claude Code. تستخدم عمليات التشغيل الحسابات المرفقة أدناه بهذا الترتيب.';

  @override
  String get claudeAccountsEmpty => 'لا حسابات بعد';

  @override
  String get claudeAccountAdd => 'إضافة حساب';

  @override
  String get claudeAccountSignIn => 'تسجيل الدخول';

  @override
  String get claudeAccountSignInAgain => 'تسجيل الدخول مجددًا';

  @override
  String get claudeAccountSignInHint =>
      'شغّل هذا في طرفية على الخادم. سيفتح متصفحًا لإكمال تسجيل الدخول، ويكتب بيانات الاعتماد في دليل هذا الحساب.';

  @override
  String get claudeAccountSignedOut => 'مُسجَّل الخروج';

  @override
  String get claudeAccountExpired => 'انتهت صلاحية تسجيل الدخول';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'انتهت صلاحية تسجيل الدخول في $when. سجّل الدخول مجددًا لاستخدام هذا الحساب.';
  }

  @override
  String get claudeAccountMakeDefault => 'جعله الافتراضي';

  @override
  String get claudeAccountDefault => 'افتراضي';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'هل تريد إزالة $label؟';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'هذا يسجّل خروج الحساب ويحذف دليله على الخادم. تسجيل الدخول نفسه لا يتأثر.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'تعذّر التحقق من هذا الحساب: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return 'استُخدم $percent%';
  }

  @override
  String get accountPoolStrategy => 'التناوب';

  @override
  String get accountPoolPinned => 'مثبّت';

  @override
  String get accountPoolRoundRobin => 'بالتناوب الدوري';

  @override
  String get accountPoolSerial => 'واحد تلو الآخر';

  @override
  String get accountPoolPinnedHint =>
      'ابدأ دائمًا بالحساب الأول. تبقى البقية كاحتياط إذا فشل.';

  @override
  String get accountPoolRoundRobinHint =>
      'وزّع عمليات التشغيل على الحسابات، بالانتقال إلى التالي مع كل إرسال.';

  @override
  String get accountPoolSerialHint =>
      'استنفد الحساب الأول قبل الانتقال إلى التالي.';

  @override
  String get accountPoolMoveUp => 'نقل لأعلى';

  @override
  String get accountPoolMoveDown => 'نقل لأسفل';

  @override
  String get accountPoolUsingAll =>
      'لا شيء مرفق بعد — تُستخدم كل الحسابات بهذا الترتيب.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'نفدت الحصة حتى $when';
  }

  @override
  String get accountPoolSignedOut => 'مُسجَّل الخروج';

  @override
  String get accountPoolExpired => 'انتهت صلاحية تسجيل الدخول';

  @override
  String accountPoolLoadFailed(String error) {
    return 'تعذّر تحميل التناوب: $error';
  }

  @override
  String get providerSignedInAccount => 'الحساب المسجّل دخوله';

  @override
  String failedToPostReply(String error) {
    return 'تعذّر نشر الرد: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'تعذّر نشر التعليق: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'السطر $line';
  }

  @override
  String get viewInDiff => 'عرض في الفروقات';

  @override
  String get subscriptionUsagePreviousAccount => 'الحساب السابق';

  @override
  String get subscriptionUsageNextAccount => 'الحساب التالي';

  @override
  String inReplyTo(String path) {
    return 'ردًا على ⁨$path⁩';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'لم يُبلَّغ عن أي استخدام لهذا الحساب.';

  @override
  String get subscriptionUsageCredits => 'الأرصدة';

  @override
  String get subscriptionUsageBalance => 'رصيد الحساب';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return 'متبقٍ $amount';
  }

  @override
  String get reviewHubStaticRule => 'قاعدة ثابتة';

  @override
  String get reviewHubStarted => 'بدأت المراجعة';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'عُثر عليها بقاعدة حتمية (⁨$rule⁩) على سطر يضيفه طلب السحب هذا — وليس بوكيل مراجع.';
  }

  @override
  String get prReviewArtifactTab => 'مراجعة PR';

  @override
  String get prReviewRunning => 'تجري مراجعة طلب السحب هذا…';

  @override
  String get prReviewStarting => 'جارٍ بدء المراجعة…';

  @override
  String get prReviewStartingBody =>
      'يجري تجهيز شجرة العمل لطلب السحب هذا. يبدأ المراجعون فور جاهزيتها.';

  @override
  String get prReviewFailed => 'فشلت المراجعة.';

  @override
  String get prReviewRerunning => 'جارٍ إعادة المراجعة…';

  @override
  String get prReviewNoOpenFindings => 'لا نتائج مفتوحة';

  @override
  String prReviewOpenFindings(int count) {
    return '$count نتيجة مفتوحة';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used من $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'نُشر $posted من التعليقات باسم البوت. تم تخطي $skipped (بلا مرساة ملف)، وفشل $failed.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count من النتائج تستهدف شيفرة لا يغيّرها طلب السحب هذا (⁨$files⁩). لا يقبل GitHub التعليقات المضمّنة إلا على الفروقات.';
  }

  @override
  String get reviewNoFindingsTitle => 'لا نتائج مراجعة بعد';

  @override
  String get reviewNoFindingsHint => 'تظهر النتائج هنا عندما ينشرها الوكلاء.';

  @override
  String reviewShowDismissed(int count) {
    return 'إظهار $count مستبعدة';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'إخفاء $count مستبعدة';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رُصد $count خلاف بين المراجعين',
      many: 'رُصد $count خلافًا بين المراجعين',
      few: 'رُصدت $count خلافات بين المراجعين',
      two: 'رُصد خلافان بين المراجعين',
      one: 'رُصد خلاف واحد بين المراجعين',
      zero: 'لم يُرصد أي خلاف بين المراجعين',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'النوع';

  @override
  String get reviewFilterStatus => 'الحالة';

  @override
  String get reviewKindBug => 'خلل';

  @override
  String get reviewKindSuggestion => 'اقتراح';

  @override
  String get reviewKindRecommendation => 'توصية';

  @override
  String get reviewKindQuestion => 'سؤال';

  @override
  String get reviewKindTicket => 'تذكرة';

  @override
  String get spaceAllPrsMerged =>
      'دُمجت جميع طلبات السحب في هذه المساحة. هل تريد أرشفة هذه المساحة؟';

  @override
  String get spaceKeepAfterMerge => 'لا، احتفظ بهذه المساحة';

  @override
  String get spaceKeepAfterMergeHint =>
      'لن يُطرح عليك هذا السؤال مجددًا بشأن هذه المساحة.';

  @override
  String get archiveSpace => 'أرشفة المساحة';

  @override
  String get archivedSpaces => 'المساحات المؤرشفة';

  @override
  String get archivedSpacesEmpty => 'لا مساحات مؤرشفة';

  @override
  String get restoreSpace => 'استعادة';

  @override
  String get archivedConversations => 'المحادثات المؤرشفة';

  @override
  String get archivedConversationsEmpty => 'لا محادثات مؤرشفة';

  @override
  String get restoreConversation => 'استعادة';

  @override
  String archivedWhen(String time) {
    return 'أُرشفت $time';
  }

  @override
  String get deleteSpacePermanently => 'حذف نهائيًا';

  @override
  String get renameSpace => 'إعادة تسمية المساحة';

  @override
  String get renameConversation => 'إعادة تسمية المحادثة';

  @override
  String get spaceActions => 'إجراءات المساحة';

  @override
  String get editSpaceRepos => 'تحرير المستودعات';

  @override
  String get editSpaceReposTitle => 'مستودعات المساحة';

  @override
  String get editSpaceReposWarning =>
      'إضافة مستودع تنشئ نسخة منه داخل هذه المساحة؛ وإزالته تحذف مجلده.';

  @override
  String get newSkill => 'مهارة جديدة';

  @override
  String get newItemAction => 'جديد';

  @override
  String get zoomIn => 'تكبير';

  @override
  String get zoomOut => 'تصغير';

  @override
  String get resetZoom => 'إعادة تعيين التكبير';

  @override
  String get imageHostedOnGitHub => 'صورة مستضافة على GitHub';

  @override
  String get imageOpenExternally => 'صورة · فتح خارجيًا';

  @override
  String get memoryScopeAll => 'كل النطاقات';

  @override
  String get memoryScopeWorkspace => 'على مستوى مساحة العمل';

  @override
  String get memoryScopeFilterLabel => 'تصفية حسب النطاق';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'مقصور على مستودع ⁨$repo⁩';
  }

  @override
  String get toolScreenshot => 'لقطة شاشة من الوكيل';

  @override
  String get toolImageUnavailable => 'الصورة غير متاحة';

  @override
  String toolImagesUnavailable(int count) {
    return '$count من الصور غير متاحة';
  }

  @override
  String get shakeUnavailable => 'خاصية النفض غير متاحة على هذا الخادم';

  @override
  String get shakeNothing => 'لا شيء لنفضه — الأدوار الأخيرة محمية';

  @override
  String shakeDone(int tokens) {
    return 'حُرر نحو $tokens رمز';
  }

  @override
  String get compactionDivider => 'تم الضغط';

  @override
  String compactionDividerCount(int count) {
    return 'تم الضغط · طُويت $count رسالة';
  }

  @override
  String get composerDropToAttach => 'أفلت للإرفاق';

  @override
  String get composerAttachmentUploading => 'جارٍ رفع الملف…';

  @override
  String get composerAttachmentReady => 'جاهز';

  @override
  String get composerAttachmentUploadFailed => 'فشل رفع الملف';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'يتجاوز حجم الملف الحد المسموح به وهو $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'تعذّرت قراءة هذا الملف';

  @override
  String get composerAttachmentWaitForUploads => 'انتظر حتى يكتمل رفع المرفقات';

  @override
  String get composerAttachmentResolveFailures =>
      'أعِد محاولة رفع المرفقات التي فشلت أو أزلها قبل الإرسال';

  @override
  String get attachmentUnavailable => 'المرفق غير متاح';

  @override
  String get attachmentUnavailableDetail =>
      'لم يعد هذا المرفق محفوظًا في الذاكرة. أرفقه مجددًا لمعاينته.';

  @override
  String get attachmentPreviewFailed => 'تعذّر فتح هذا الملف';

  @override
  String get attachmentPreviewUnsupported => 'لا معاينة لهذا النوع من الملفات';

  @override
  String get attachmentTooLargeToPreview => 'أكبر من أن يُعايَن';

  @override
  String get attachmentOpenExternally => 'فتح في التطبيق الافتراضي';

  @override
  String get asideEmpty => 'لا شيء للعمل عليه بعد';

  @override
  String get asideFailed => 'تعذّر الحصول على إجابة';

  @override
  String get handoffTitle => 'التسليم';

  @override
  String get asideTitle => 'سؤال جانبي';

  @override
  String get attachFilesOrDrop => 'أرفق ملفات — أو أفلتها هنا';

  @override
  String composerExpand(String shortcut) {
    return 'توسيع المحرر ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'طي المحرر ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'صقل الهدف';

  @override
  String get guidedGoalIntro =>
      'الوكيل الذي يعمل دون إشراف يحتاج إلى معرفة متى ينتهي بالضبط. بضعة أسئلة أولاً.';

  @override
  String get guidedGoalAnswerHint => 'إجابتك';

  @override
  String get guidedGoalNext => 'التالي';

  @override
  String get guidedGoalStart => 'بدء الهدف';

  @override
  String get guidedGoalSkip => 'تخطٍّ وتشغيل كما هو مكتوب';

  @override
  String guidedGoalStillMissing(String items) {
    return 'لا يزال غير محدد: $items';
  }

  @override
  String get conversationTreeTitle => 'شجرة المحادثة';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فرع',
      many: '$count فرعًا',
      few: '$count فروع',
      two: 'فرعان',
      one: 'فرع واحد',
      zero: 'لا فروع',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'المتابعة من هنا';

  @override
  String get conversationTreeFork => 'تفريع إلى محادثة جديدة';

  @override
  String get conversationTreeCurrent => 'على هذا الفرع';

  @override
  String get conversationTreeEmpty => 'لا شيء هنا بعد';

  @override
  String get conversationTreeForked => 'تم التفريع إلى محادثة جديدة';

  @override
  String get conversationTreeSwitched => 'تجري المتابعة الآن من تلك الرسالة';

  @override
  String exportSaved(String path) {
    return 'حُفظ في ⁨$path⁩';
  }

  @override
  String get exportFailed => 'تعذّرت كتابة التصدير';

  @override
  String get dumpCopied => 'نُسخ نص المحادثة إلى الحافظة';

  @override
  String get messageQueueHint =>
      'واصل الكتابة لوضع تغييرات لاحقة في قائمة الانتظار';

  @override
  String get steerNow => 'توجيه';

  @override
  String get steerForce => 'إيقاف وإرسال';

  @override
  String get steeringQueueLabel => 'رسائل التوجيه في قائمة الانتظار';

  @override
  String get steeringDeliverUnavailable =>
      'لا يوجد وكيل قيد التشغيل يمكنه تلقي ذلك الآن — يبقى في قائمة الانتظار.';

  @override
  String get reorderSteeringCard => 'إعادة ترتيب الرسالة في قائمة الانتظار';

  @override
  String get editSteeringCard => 'تحرير الرسالة في قائمة الانتظار';

  @override
  String get deleteSteeringCard => 'حذف الرسالة من قائمة الانتظار';

  @override
  String get steeringBadge => 'موجَّه';

  @override
  String get settingsSandboxLabel => 'البيئة المعزولة';

  @override
  String get sandboxExecGrantsTitle => 'أذونات الملفات التنفيذية';

  @override
  String get sandboxExecGrantsSubtitle =>
      'البرامج التي يجوز للوكلاء تشغيلها من نسخة العمل الخاصة بهم من مستودعاتك. كل إدخال وافقتَ عليه عندما سألت البيئة المعزولة.';

  @override
  String get sandboxExecGrantsEmpty =>
      'لم تُسجَّل أي قرارات بعد. ستُسأل أول مرة يحتاج فيها وكيل إلى تشغيل برنامج من نسخة عمله.';

  @override
  String get sandboxExecGrantRevoke => 'إبطال';

  @override
  String get sandboxExecGrantAllowed => 'مسموح';

  @override
  String get sandboxExecGrantBlocked => 'محظور';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'هل تريد إبطال هذا القرار؟';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'ستُسأل مجددًا في المرة القادمة التي يحتاج فيها وكيل إلى تشغيل برنامج من هذه النسخة.';

  @override
  String get sandboxExecGrantsSearchHint => 'البحث في المسارات';

  @override
  String get sandboxExecGrantsNoMatch => 'لا توجد أذونات تطابق بحثك';

  @override
  String get demoBadgeLabel => 'تجريبي';

  @override
  String get demoFilePickerTitle => 'ملفات تجريبية';

  @override
  String get demoFilePickerBody =>
      'النسخة التجريبية تحاكي الرفع: اختر أيًا من هذه الملفات وسيُرفق برسالتك دون لمس القرص.';

  @override
  String get demoFilePickerAttach => 'إرفاق';

  @override
  String get demoReadOnlySave => 'للقراءة فقط في النسخة التجريبية';

  @override
  String get demoBadgeTooltip =>
      'أنت تستكشف نسخة تجريبية. البيانات خيالية والوكلاء يعملون وفق نص معد.';

  @override
  String get demoFirstRunTitle => 'أنت في عرض تجريبي مباشر';

  @override
  String demoFirstRunBody(int minutes) {
    return 'هذا هو التطبيق الحقيقي يعمل على شيفرة حقيقية — البيانات وحدها مُختلقة. يبث الوكلاء عمليات تشغيل حقيقية من نص معد، فلا يصل شيء إلى نموذج ولا يعمل شيء على جهاز. مساحة عملك لك وحدك وتختفي بعد $minutes دقيقة.';
  }

  @override
  String get demoFirstRunDismiss => 'فهمت';

  @override
  String get demoTourTitle => 'أين تنظر أولاً';

  @override
  String get demoTourSubtitle => 'أربعة أماكن تُظهر ما يفعله التطبيق فعليًا.';

  @override
  String get demoTourSkip => 'تخطٍّ';

  @override
  String get demoTourStarRepo => 'ضع نجمة على GitHub';

  @override
  String get demoTourOpen => 'فتح';

  @override
  String get demoTourSpacesTitle => 'تحدث إلى وكيل';

  @override
  String get demoTourSpacesBody =>
      'أرسل رسالة في مساحة وشاهد تشغيلاً يتدفق — التفكير واستدعاءات الأدوات والتكلفة، تمامًا كما يُعرض التشغيل الحقيقي.';

  @override
  String get demoTourReviewTitle => 'راجع طلب سحب';

  @override
  String get demoTourReviewBody =>
      'افتح ⁨#412⁩. اترك تعليقًا مضمّنًا أو أرسل مراجعة؛ كلماتك تصل إلى السلسلة وتبقى هناك.';

  @override
  String get demoTourTicketsTitle => 'تابع العمل';

  @override
  String get demoTourTicketsBody =>
      'التذاكر والمهام والخطط مرتبطة بالمحادثات نفسها التي يجريها الوكلاء.';

  @override
  String get demoTourInboxTitle => 'شاهد العملية بأكملها';

  @override
  String get demoTourInboxBody =>
      'كل تنبيه من كل ركن يصل إلى وارد واحد — المراجعات والتذاكر وعمليات التشغيل والاجتماعات.';

  @override
  String get demoUnavailableTitle => 'غير متاح في النسخة التجريبية';

  @override
  String get demoUnavailableTerminal =>
      'تشغّل الطرفية صدفة أوامر حقيقية على مضيف الخادم. لا تملك النسخة التجريبية أي سطح تنفيذ على الإطلاق — وهذا ما يجعلها آمنة للفتح أمام العموم.';

  @override
  String get demoUnavailableRig =>
      'الحاوية المعزولة هي آلة افتراضية مؤقتة يقودها وكيل. لا تشغّل النسخة التجريبية أيًا منها: نقطة نهاية عامة يمكنها بدء VM ليست نسخة تجريبية.';

  @override
  String get demoUnavailableEditor =>
      'يشغّل المحرر داخل المتصفح عملية code-server على نسخة حقيقية من الشيفرة. لا تملك النسخة التجريبية أيًا من الاثنين.';

  @override
  String get demoUnavailableFeeds =>
      'تقرأ النسخة التجريبية موجزات حقيقية، لكن قائمة اشتراكاتها ثابتة. إضافة موجز أو إزالته معطّلة هنا.';

  @override
  String get demoUnavailableForge =>
      'لا تحمل النسخة التجريبية أي بيانات اعتماد ولا تتصل أبدًا بـ GitHub أو GitLab أو Linear. طلبات السحب فيها نماذج ثابتة، وتعليقاتك عليها تُخزَّن محليًا.';

  @override
  String get demoUnavailableModels =>
      'لا تستدعي النسخة التجريبية أي نموذج. عمليات تشغيل الوكلاء إعادة عرض وفق نص معد، ولهذا لا تكلف شيئًا ولا تصل إلى أي موفّر.';

  @override
  String get demoUnavailableMcp =>
      'سطح أدوات MCP غير مركّب في النسخة التجريبية، فلا يمكن لأي عميل خارجي الاتصال به.';

  @override
  String get demoUnavailableRepos =>
      'لا تسحب النسخة التجريبية أي شيفرة ولا تشغّل Git. المستودع الذي تراه نموذج ثابت خلف طلبات السحب.';

  @override
  String get demoUnavailableSkills =>
      'تثبيت مهارة يعني تنزيل شيفرة وفحصها. النسخة التجريبية لا تجلب شيئًا.';

  @override
  String get demoUnavailableSso =>
      'تسجيل الدخول الموحّد هو تهيئة للخادم. تسجّلك النسخة التجريبية كضيف مؤقت بدلاً من ذلك.';

  @override
  String get demoUnavailableAudio =>
      'يتطلب التسجيل والإملاء التقاط الصوت ونموذج كلام على المضيف. لا توفر النسخة التجريبية أيًا منهما، لذا اجتماعاتها نصوص دون تشغيل صوتي.';

  @override
  String get demoUnavailableServerAdmin =>
      'هذه إدارة للخادم. تمنح النسخة التجريبية كل زائر مساحة عمل مؤقتة خاصة به ولا شيء غيرها.';

  @override
  String get demoUnavailablePipelines =>
      'لا يمكن تشغيل المسارات هنا. الزائر الذي يستطيع كتابة خطوة bash وتشغيلها — يدوياً أو عبر محفّز حدث — ينفّذ رمزاً على هذا المضيف.';

  @override
  String get settingsBackupRestore => 'النسخ الاحتياطي والاستعادة';

  @override
  String get settingsBackupRestoreDescription =>
      'لقطات لكل قاعدة بيانات على هذا الخادم، مع تصدير مساحة عمل واحدة واستيرادها وحذفها.';

  @override
  String get backupSnapshotsLabel => 'لقطات التثبيت';

  @override
  String get backupSnapshotsExplainer =>
      'تنسخ اللقطة كل قاعدة بيانات إلى مجلد مؤرَّخ على مضيف الخادم. استعادة التثبيت بأكمله تعني نسخ ذلك المجلد مرة أخرى مع إيقاف الخادم؛ ويمكن استعادة مساحة عمل واحدة من هنا.';

  @override
  String get backupNowAction => 'نسخ احتياطي الآن';

  @override
  String backupSnapshotWritten(String path) {
    return 'كُتبت اللقطة في ⁨$path⁩';
  }

  @override
  String get backupNoSnapshots =>
      'لا توجد لقطات للتثبيت بعد. أنشئ واحدة الآن، أو استخدم مسارًا مجدولًا لنسخ مساحة العمل.';

  @override
  String get backupSnapshotComplete => 'مكتملة';

  @override
  String get backupDeleteSnapshotLabel => 'حذف اللقطة';

  @override
  String get backupDeleteSnapshotDescription =>
      'احذف هذه اللقطة نهائيًا من الخادم. نزّل نسخة أولًا إن أردت الاحتفاظ بها.';

  @override
  String get backupDeleteSnapshotAction => 'حذف اللقطة';

  @override
  String get backupDeleteSnapshotTitle => 'هل تريد حذف هذه اللقطة؟';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'هل تريد حذف ⁨$name⁩ من الخادم؟ ستُفقد جميع قواعد البيانات فيها ولا يمكن التراجع عن ذلك.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'حُذفت اللقطة ⁨$name⁩.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مساحة عمل',
      many: '$count مساحة عمل',
      few: '$count مساحات عمل',
      two: 'مساحتا عمل',
      one: 'مساحة عمل واحدة',
      zero: 'لا مساحات عمل',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مساحة عمل لم تُلتقط',
      many: '$count مساحة عمل لم تُلتقط',
      few: '$count مساحات عمل لم تُلتقط',
      two: 'مساحتا عمل لم تُلتقطا',
      one: 'مساحة عمل واحدة لم تُلتقط',
      zero: 'لا مساحات عمل غير ملتقطة',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'المسار على الخادم';

  @override
  String get backupScheduledLabel => 'النسخ الاحتياطية المجدولة';

  @override
  String get backupScheduledExplainer =>
      'نسخ يحفظها مسار النسخ الاحتياطي لكل مساحة عمل. اضبط الجدول ومدة الاحتفاظ في خط الأنابيب نفسه.';

  @override
  String get backupScheduledNone => 'لا توجد نسخ احتياطية بعد';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نسخة احتياطية',
      many: '$count نسخة احتياطية',
      few: '$count نسخ احتياطية',
      two: 'نسختان احتياطيتان',
      one: 'نسخة احتياطية واحدة',
      zero: 'لا نسخ احتياطية',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'آخر نسخة احتياطية: $time';
  }

  @override
  String get backupListForbidden =>
      'تحتاج إلى دور المسؤول في مساحة العمل هذه لعرض نسخها الاحتياطية.';

  @override
  String get backupScheduledDeleteTitle => 'هل تريد حذف هذه النسخة الاحتياطية؟';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'هل تريد حذف النسخة الاحتياطية بتاريخ $date لمساحة العمل $name من الخادم؟ لا يمكن التراجع عن ذلك.';
  }

  @override
  String get backupScheduledDeleteDone => 'تم حذف النسخة الاحتياطية.';

  @override
  String get backupScheduledWorkspaceDeleted => 'تم حذف مساحة العمل';

  @override
  String get backupRestoreAction => 'استعادة';

  @override
  String get backupRestoreTitle => 'استعادة مساحة العمل';

  @override
  String backupRestoreBody(String name) {
    return 'هذا يستبدل كل ما في $name بالنسخة المحفوظة في هذه اللقطة. كل ما جرى في مساحة العمل تلك منذ التقاط اللقطة يُفقد، ولا يمكن التراجع عن ذلك.';
  }

  @override
  String backupRestoreDone(String name) {
    return 'استُعيدت $name من اللقطة.';
  }

  @override
  String get backupWorkspaceUnknown => 'لم تعد على هذا الخادم';

  @override
  String get backupWorkspaceDataLabel => 'بيانات مساحة العمل';

  @override
  String get backupWorkspaceDataExplainer =>
      'كل مساحة عمل هي ملف قاعدة بيانات واحد، لذا فإن تصديرها ينسخ ذلك الملف بدلاً من تفريغ الجداول جدولاً جدولاً. والاستيراد يستبدل كل ما في مساحة العمل الهدف بالملف الذي تسمّيه.';

  @override
  String get backupExportAction => 'تصدير';

  @override
  String backupExportDone(String path) {
    return 'صُدّر إلى ⁨$path⁩';
  }

  @override
  String get backupExportedFileLabel => 'الملف المصدَّر على الخادم';

  @override
  String get backupImportAction => 'استيراد';

  @override
  String backupImportTitle(String name) {
    return 'استيراد إلى $name';
  }

  @override
  String backupImportBody(String name) {
    return 'هذا يستبدل كل ما في $name بمحتويات الملف. كل ما تحويه مساحة العمل تلك الآن يُفقد، ولا يمكن التراجع عن ذلك.';
  }

  @override
  String get backupImportSourceLabel => 'ملف قاعدة بيانات مساحة العمل';

  @override
  String get backupImportSourceDescription =>
      'ملف ⁨.db⁩ يمكن للخادم قراءته. تُحل المسارات على مضيف الخادم، لا على هذا الجهاز.';

  @override
  String backupImportDone(String name) {
    return 'تم الاستيراد إلى $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return 'تختفي $name من كل قائمة وبحث. يبقى ملف قاعدة بياناتها على القرص، وما تزال النسخ الاحتياطية تتضمنه، ولا شيء يسترد المساحة تلقائيًا.';
  }

  @override
  String get backupExportDescription =>
      'اكتب نسخة على الخادم، أو نزّل نسخة إلى هذا الجهاز.';

  @override
  String get backupExportOnServerAction => 'حفظ على الخادم';

  @override
  String get backupDownloadAction => 'تنزيل';

  @override
  String backupDownloadSaved(String path) {
    return 'حُفظ في ⁨$path⁩';
  }

  @override
  String get backupDownloadInBrowser => 'متصفحك يقوم بتنزيله.';

  @override
  String get backupRestoreFromDeviceLabel => 'الاستعادة من هذا الجهاز';

  @override
  String get backupRestoreFromDeviceDescription =>
      'اختر ملف قاعدة بيانات مساحة عمل هنا وسيرفعه Control Center إلى الخادم. هذا هو الخيار الذي يعمل عندما لا يكون الخادم هو هذا الجهاز.';

  @override
  String get backupUploadAction => 'اختيار ملف ورفعه';

  @override
  String get backupTransferUnavailable =>
      'نقل الملفات غير مُعدّ لهذا الاتصال بعد. أعد الاتصال بالخادم لتنزيل نسخة احتياطية أو رفعها.';

  @override
  String get backupTransferForbidden =>
      'رفض الخادم. تنزيل مساحة عمل يتطلب دور المشرف. أما استعادتها فتتطلب مالك الخادم، الذي يجب أن يكون أيضًا مالك مساحة العمل. واللقطة الكاملة تتطلب مالك الخادم.';

  @override
  String get backupTransferUnsupported =>
      'لا يملك هذا الخادم أي سطح نسخ احتياطي.';

  @override
  String get backupTransferTooLarge => 'الملف أكبر مما يقبله الخادم.';

  @override
  String get credentialGateWaitingTitle => 'في انتظار بيانات اعتماد';

  @override
  String credentialGateHarnessTitle(String provider) {
    return 'لا توجد بيانات اعتماد لـ $provider';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code مسجَّل الخروج';

  @override
  String get credentialGateExpiredTitle =>
      'انتهت صلاحية تسجيل دخولك إلى Claude Code';

  @override
  String get credentialGatePlanSpentTitle => 'تم بلوغ حد خطة Claude Code';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent في انتظار المتابعة.';
  }

  @override
  String get credentialGateWaitingRun => 'هناك تشغيل في انتظار المتابعة.';

  @override
  String get credentialGateWatching =>
      'تجري مراقبة الإصلاح — يتابع التشغيل من تلقاء نفسه.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'يتحرر في $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'يستسلم التشغيل في $time';
  }

  @override
  String get credentialGateCheckAgain => 'التحقق مجددًا';

  @override
  String get credentialGateCancelRun => 'إلغاء التشغيل';

  @override
  String get credentialGateAccountsTried => 'الحسابات المجرَّبة';

  @override
  String get credentialGateClaudeSignInHint =>
      'سجّل الدخول من الإعدادات ← المحوّلات ← Claude Code، أو شغّل أمر تسجيل الدخول في طرفية. يلتقطه التشغيل من تلقاء نفسه.';

  @override
  String get credentialGateOpenSettings => 'فتح الإعدادات';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'تمت إزالة حسابات Claude Code المرفقة';

  @override
  String get credentialGateAccountsRemovedHint =>
      'أرفق حسابًا آخر في إعدادات حسابات هذا الوكيل أو مساحة العمل، أو امسح القائمة لاستخدام الحساب الافتراضي. سيكمل التشغيل تلقائيًا.';

  @override
  String get accountPoolAllRemoved =>
      'تمت إزالة كل الحسابات في هذه القائمة من الخادم. أرفق حسابًا آخر، أو امسح القائمة.';

  @override
  String get accountPoolClear => 'مسح القائمة';

  @override
  String get noModelsMatchSearch => 'لا توجد نماذج مطابقة لبحثك';

  @override
  String profileTeamMembers(int count) {
    return 'الأعضاء: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'لا توجد طلبات سحب من $team في مساحة العمل هذه';
  }

  @override
  String get profilePrStateFilterLabel => 'تصفية طلبات السحب حسب الحالة';

  @override
  String get noProfilePrsMatchSearchHint => 'جرّب عنوانًا أو رقم طلب سحب آخر';

  @override
  String get rigNetworkUnrestricted => 'الشبكة غير مقيّدة';

  @override
  String get rigNetworkAllowAllHosts => 'السماح بجميع المضيفين';

  @override
  String get rigBrowserPermissionsTitle => 'أذونات الموقع';

  @override
  String get rigBrowserPermissionsTooltip => 'أذونات الموقع والشبكة';

  @override
  String get rigBrowserPermissionEmpty => 'لم يطلب أي موقع إذناً بعد';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin يريد استخدام $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'حظر';

  @override
  String get rigBrowserPermissionCamera => 'الكاميرا';

  @override
  String get rigBrowserPermissionMicrophone => 'الميكروفون';

  @override
  String get rigBrowserPermissionNotifications => 'الإشعارات';

  @override
  String get rigBrowserPermissionGeolocation => 'الموقع';

  @override
  String get rigBrowserPermissionPersistentStorage => 'التخزين الدائم';

  @override
  String get rigBrowserPermissionClipboard => 'الحافظة';

  @override
  String get rigBrowserPermissionDisplayCapture => 'التقاط الشاشة';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'هل تريد السماح بكل مضيفي الشبكة؟';

  @override
  String get rigNetworkBypassBody =>
      'سيؤدي هذا إلى إعادة تشغيل البيئة المعزولة وحذف العمل غير المثبّت داخلها. سيتمكن الضيف بعدها من الوصول إلى أي مضيف على الشبكة حتى يتم إغلاقه.';

  @override
  String get rigNetworkRestartUnrestricted => 'إعادة التشغيل بلا قيود';

  @override
  String get rigNetworkUnrestrictedBody =>
      'يمكن لهذه البيئة المعزولة الوصول إلى كل مضيفي الشبكة. أغلقها وافتح بيئة جديدة لاستعادة القيود الافتراضية.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'يدير محاكي Android هذا شبكته بنفسه بالفعل، لذلك لا يمكن لـ Control Center فرض قائمة سماح لكل مضيف. لا حاجة إلى إعادة التشغيل.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'لصق الحافظة في هذه الحاوية؟';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'سيقرأ Control Center حافظة جهازك ويرسل محتواها إلى الحاوية. قد يحتوي محتوى الحافظة على كلمات مرور أو أسرار أخرى.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'نسخ الحافظة من هذه الحاوية؟';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'سيقرأ Control Center حافظة الحاوية ويستبدل حافظة جهازك بمحتواها. تعامل مع المحتوى القادم من الحاوية على أنه غير موثوق.';

  @override
  String get rigClipboardAllowTenMinutes => 'السماح لمدة 10 دقائق';

  @override
  String get rigClipboardAlwaysAllow => 'السماح دائمًا';

  @override
  String get rigClipboardSettingsTitle => 'الوصول إلى الحافظة';

  @override
  String get rigClipboardSettingsHint =>
      'اختر عمليات نقل الحافظة التي يمكن تشغيلها دون طلب إذن. تنتهي صلاحية الأذونات المؤقتة بعد 10 دقائق.';

  @override
  String get rigClipboardAlwaysPasteTitle => 'السماح دائمًا باللصق في الحاويات';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'إرسال حافظة هذا الجهاز إلى أي حاوية دون طلب إذن.';

  @override
  String get rigClipboardAlwaysCopyTitle => 'السماح دائمًا بالنسخ من الحاويات';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'وضع محتوى الحافظة من أي حاوية على هذا الجهاز دون طلب إذن.';

  @override
  String get profileOverlayHint =>
      'هذه الحقول أنت في مساحة العمل هذه. الحقول الفارغة ترث اسم حسابك وبريدك. تبديل المساحة يبدّل هذه الطبقة.';

  @override
  String get stackStartNextPart => 'ابدأ الجزء التالي';

  @override
  String get stackPartNameTitle => 'اسم الجزء';

  @override
  String get stackPartNameHint => 'مثال: ترحيل';

  @override
  String get stackPublish => 'انشر المكدس';

  @override
  String get stackSwitchDirty =>
      'التزم بالتغييرات أو تجاهلها قبل تبديل الأجزاء';

  @override
  String get stackCutFailed => 'تعذر بدء الجزء التالي';

  @override
  String get stackPublishFailed => 'تعذر نشر المكدس';

  @override
  String get stackPublished => 'نُشر المكدس كمسودات';

  @override
  String get stackSection => 'المكدس';

  @override
  String get mergeConflictsButton => 'تعارضات';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملفات تتعارض مع $base',
      one: 'ملف واحد يتعارض مع $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'جارٍ البحث عن الملفات المتعارضة…';

  @override
  String get mergeConflictsLoadFailed => 'تعذّر عرض الملفات المتعارضة';

  @override
  String get mergeConflictsNoneFound =>
      'لم يتم العثور على ملفات متعارضة. ربما لا يزال GitHub يحدّث طلب السحب هذا.';

  @override
  String get askAiToFixConflicts => 'اطلب من الذكاء الاصطناعي حل التعارضات';

  @override
  String get fixConflictsStarted =>
      'يعمل وكيل على حل التعارضات في محادثة طلب السحب هذا';

  @override
  String failedToStartConflictFix(String error) {
    return 'تعذّر بدء حل التعارضات: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'مساحات العمل المحفوظة';

  @override
  String get repoLinkRememberedHint =>
      'عندما يكون المستودع مرتبطًا بأكثر من مساحة عمل واحدة، يسألك فتح رابط إليه عن مساحة العمل التي تريد استخدامها. تظهر هنا الاختيارات التي طلبت تذكّرها.';

  @override
  String get repoLinkRememberedEmpty => 'لا توجد اختيارات محفوظة بعد.';

  @override
  String get repoLinkForget => 'نسيان';

  @override
  String get repoLinkWorkspaceUnavailable => 'لم تعد مساحة العمل متاحة';

  @override
  String get repoLinkWorkspaceDialogTitle => 'اختر مساحة عمل';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo مرتبط بأكثر من مساحة عمل واحدة. في أي منها يجب فتح هذا الرابط؟';
  }

  @override
  String get repoLinkWorkspaceRemember => 'تذكّر اختياري لهذا المستودع';

  @override
  String get repoLinkWorkspaceOpen => 'فتح';

  @override
  String get repoLinkUnlinkedTitle => 'إضافة المستودع إلى مساحة عمل';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'لا توجد مساحة عمل مرتبطة بـ $repo بعد. أضفه إلى إحداها لفتح هذا الرابط.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'إضافة إلى $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'اختر نسخة git الخاصة به على الخادم.';

  @override
  String get repoLinkUnlinkedCreate => 'مساحة عمل جديدة';

  @override
  String get repoLinkUnlinkedCreateHint => 'سمِّها، ثم اختر نسخة git.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'حدد نسخة git الخاصة بـ $repo على الجهاز الذي يشغّل الخادم.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'لا يوجد $repo بين المستودعات المضافة، لذا فُتح الرابط بدونه.';
  }

  @override
  String get windowMinimize => 'تصغير';

  @override
  String get windowMaximize => 'تكبير';

  @override
  String get windowRestore => 'استعادة';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'البيئة المعزولة الأصلية غير مدعومة على ⁨$platform⁩ بعد.';
  }

  @override
  String get continueWithoutSandbox => 'المتابعة دون بيئة معزولة';

  @override
  String get sandboxCheckAgain => 'تحقق مرة أخرى';

  @override
  String get ideQuickOpen => 'الانتقال إلى ملف';

  @override
  String get ideQuickOpenHint => 'ابحث عن الملفات بالاسم';

  @override
  String get ideQuickOpenRecentlyOpened => 'فُتح مؤخرًا';

  @override
  String get ideQuickOpenOpenToSide => 'فتح على الجانب';

  @override
  String get ideQuickOpenRemoveRecent => 'إزالة من الملفات المفتوحة مؤخرًا';

  @override
  String get ideQuickOpenNoRecent => 'لا توجد ملفات مفتوحة مؤخرًا';

  @override
  String get diffMarkFileViewed => 'وضع علامة كمعروض';

  @override
  String get diffMarkFileNotViewed => 'وضع علامة كغير معروض';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إضافة',
      many: '$count إضافة',
      few: '$count إضافات',
      two: 'إضافتان',
      one: 'إضافة واحدة',
      zero: 'لا إضافات',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عملية حذف',
      many: '$count عملية حذف',
      few: '$count عمليات حذف',
      two: 'حذفان',
      one: 'حذف واحد',
      zero: 'لا حذف',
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
    return '$path، $status، $additions، $deletions، معروض';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'أُعيدت تسميته من $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف',
      many: '$count ملفًا',
      few: '$count ملفات',
      two: 'ملفان',
      one: 'ملف واحد',
      zero: 'لا ملفات',
    );
    return '$name، مجلد، $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name، $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name، $status، معروض';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'سطر مضاف $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'سطر محذوف $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'السطر $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'مقطع $header';
  }

  @override
  String get diffLineBlank => 'فارغ';

  @override
  String get diffCommentOnLineAction => 'التعليق على هذا السطر';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return 'تم وضع علامة على $path كمعروض';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return 'تم وضع علامة على $path كغير معروض';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'الأسطر المضافة: $additions، الأسطر المحذوفة: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'إغلاق $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'وكيل يحتاج إلى انتباهك';

  @override
  String get notifyAgentAwaitingInput =>
      'عندما يحتاج وكيل إلى موافقتك أو إجابتك أو بيانات اعتماد صالحة، أو تحظر السياسة إجراءً';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent يحتاج إلى موافقتك';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed => 'وكيل يحتاج إلى موافقتك';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return 'لدى $agent سؤال';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'لدى وكيل سؤال';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent متوقف بسبب بيانات الاعتماد';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'وكيل متوقف بسبب بيانات الاعتماد';

  @override
  String notificationWaitReminder(String title) {
    return 'لا يزال بالانتظار: $title';
  }

  @override
  String get killTerminal => 'إنهاء الطرفية';

  @override
  String get stopAgentCommand => 'إيقاف الأمر';

  @override
  String get agentCommandStopping => 'جارٍ الإيقاف…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count ث';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'أمر الوكيل $command، قيد التشغيل منذ $elapsed';
  }

  @override
  String get serverLostTitle => 'انقطع الاتصال بالخادم';

  @override
  String get serverLostBody =>
      'يواصل Control Center محاولة إعادة الاتصال في الخلفية. أعد المحاولة الآن، أو انتقل إلى شاشة تسجيل الدخول لاختيار خادم.';

  @override
  String get serverLostRetrying => 'جارٍ إعادة الاتصال…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'المحاولة التالية خلال $seconds ث';
  }

  @override
  String get serverLostReconnect => 'إعادة محاولة الاتصال';

  @override
  String get serverLostSignIn => 'الانتقال إلى تسجيل الدخول';

  @override
  String get serverEndedTitle => 'تعذّرت إعادة الاتصال بالخادم';

  @override
  String get shutdownSubtitleServer => 'الخادم يتوقف';

  @override
  String get skillEvalAbsent => 'غائبة مقابل متاحة';

  @override
  String get skillEvalAmbient => 'المهارات المحيطة';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'مرجع الأثر: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · التكرار $repeatString';
  }

  @override
  String get skillEvalAttempts => 'المحاولات';

  @override
  String get skillEvalAvailableEvent => 'متاحة';

  @override
  String get skillEvalBaseline => 'تجزئة المراجعة السابقة';

  @override
  String get skillEvalBodyLoad => 'تم تحميل المحتوى';

  @override
  String get skillEvalBudgetCents => 'الميزانية (US cents)';

  @override
  String get skillEvalBudgetNote =>
      'يستخدم التقييم المدفوع المزوّد والميزانية المحددين. نتائج الفحص الأمني منفصلة.';

  @override
  String get skillEvalUsageBudgetNote =>
      'تتتبّع ميزانيات الاشتراك الاستخدام المكافئ لواجهة API، لا الفواتير. قد تتجاوز مكالمة جارية الميزانية؛ ولا تبدأ مكالمات أخرى بعد بلوغها. الفحوص الأمنية منفصلة.';

  @override
  String get skillEvalCancel => 'إلغاء التشغيل';

  @override
  String get skillEvalCancelled => 'أُلغي';

  @override
  String get skillEvalCancelling => 'جارٍ الإلغاء';

  @override
  String get skillEvalComparison => 'المقارنة';

  @override
  String get skillEvalCompleted => 'اكتمل';

  @override
  String get skillEvalComposition => 'التركيب';

  @override
  String get skillEvalCorpus => 'مجموعة المهام';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString تكرارات';
  }

  @override
  String get skillEvalCoverageComplete => 'رُصدت جميع التجارب المخطط لها';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'تجزئة الحزمة الحالية: $hash';
  }

  @override
  String get skillEvalExport => 'نسخ JSON بعد حجب البيانات الحساسة';

  @override
  String get skillEvalFailed => 'فشل';

  @override
  String get skillEvalForced => 'التحميل الإجباري مقابل الغياب';

  @override
  String get skillEvalForcedEvent => 'تحميل إجباري';

  @override
  String get skillEvalHashLabel => 'تجزئة الحزمة';

  @override
  String get skillEvalProgressLabel => 'التقدم';

  @override
  String get skillEvalUpdatesToggle => 'تقييمات التحديث';

  @override
  String get skillEvalHashUnavailable =>
      'تجزئة الحزمة غير متاحة على هذا الخادم. التقييم معطّل.';

  @override
  String get skillEvalHistory => 'سجل المراجعات';

  @override
  String get skillEvalImproved => 'تحسّن';

  @override
  String get skillEvalIncomplete => 'غير مكتمل';

  @override
  String get skillEvalInconclusive => 'لا قرار (أدلة غير كافية)';

  @override
  String get skillEvalInferred => 'مستنتج';

  @override
  String get skillEvalInterrupted => 'توقّف';

  @override
  String get skillEvalLoadUnobserved =>
      'لا يمكن رصد تحميل المهارة؛ غياب الحدث لا يثبت تجاهلها.';

  @override
  String get skillEvalModel => 'النموذج المحدد';

  @override
  String get skillEvalNoAttempts => 'لا توجد محاولات بعد.';

  @override
  String get skillEvalNoModels =>
      'لا تتوفر نماذج متصلة. وصّل مزوّدًا في الإعدادات أولًا.';

  @override
  String get skillEvalNoPrevious =>
      'لا توجد تجزئة سابقة في سجل الحملة. قيّم المراجعة السابقة قبل استبدالها.';

  @override
  String get skillEvalNoReport =>
      'لا يوجد تقرير بعد؛ المحاولات الجزئية ما زالت متاحة.';

  @override
  String get skillEvalNoWorkspace => 'لم تُحدَّد مساحة عمل.';

  @override
  String get skillEvalNoTasks => 'لم يُبلّغ عن مهام بعد.';

  @override
  String get skillEvalNoVerifiers => 'لم تُسجَّل أدلة تحقق.';

  @override
  String get skillEvalNotEvaluated =>
      'لم تُقيَّم هذه البايتات بعينها. الفحص ليس دليلًا على السلوك.';

  @override
  String get skillEvalNotVerified => 'لم يُتحقَّق منه';

  @override
  String get skillEvalObserved => 'مرصود';

  @override
  String get skillEvalOpenQuality => 'فتح الجودة';

  @override
  String get skillEvalPolicyNote =>
      'افتراضيًا، لا يبدأ حفظ المهارة تقييمًا مدفوعًا. إذا فعّلت صراحةً إعادة التقييم التلقائي عند التحديث، يبدأ الحفظ تقييمًا مدفوعًا ضمن الميزانية.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'قيّم مراجعة أولًا لضبط سياسة التحديث.';

  @override
  String get skillEvalPolicyTemplate => 'إعداد سياسة التحديث';

  @override
  String get skillEvalPartial => 'أدلة جزئية؛ لا حكم بشأن الاعتماد';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString من $plannedString محاولات';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'المزوّد: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'حملات مهارات مساحة العمل وأدلة خاصة بكل مراجعة.';

  @override
  String get skillEvalQueued => 'في قائمة الانتظار';

  @override
  String get skillEvalReconnecting => 'جارٍ إعادة الاتصال بلقطات الحملة…';

  @override
  String get skillEvalRefresh => 'تحديث';

  @override
  String get skillEvalReferenceLoad => 'تم تحميل المرجع';

  @override
  String get skillEvalRepetitions => 'التكرارات لكل مهمة';

  @override
  String get skillEvalReport => 'تقرير الأدلة';

  @override
  String get skillEvalRunning => 'جارٍ التشغيل';

  @override
  String get skillEvalScriptExecution => 'نُفِّذ البرنامج النصي';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'الإنفاق: $spent / الميزانية $budget';
  }

  @override
  String get skillEvalStart => 'بدء التقييم';

  @override
  String get skillEvalStartTitle => 'مقارنة مراجعات المهارة';

  @override
  String get skillEvalStale => 'قديم';

  @override
  String skillEvalStaleReason(String reason) {
    return 'قديم: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'مجموعات مهام متميزة: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes تم التحقق منها) · $cost';
  }

  @override
  String get skillEvalTasks => 'المهام حسب المجموعة';

  @override
  String get skillEvalToolError => 'خطأ في الأداة';

  @override
  String get skillEvalTools => 'أحداث الأدوات';

  @override
  String get skillEvalTitle => 'تقييم المهارة';

  @override
  String skillEvalUnavailable(String reason) {
    return 'غير متاح: $reason';
  }

  @override
  String get skillEvalUnknown => 'غير معروف';

  @override
  String get skillEvalUnsaved =>
      'التعديلات غير المحفوظة غير مشمولة. احفظ قبل التقييم.';

  @override
  String get skillEvalUncertainty => 'نطاق عدم اليقين';

  @override
  String get skillEvalVerified => 'تم التحقق منه';

  @override
  String get skillEvalVerifiers => 'التحقق';

  @override
  String get skillEvalVerdict => 'الحكم';

  @override
  String skillEvalExportCopied(String filename) {
    return 'اكتمل النسخ: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'مخالفة الخطة';

  @override
  String get skillEvalPreserved => 'الجودة محفوظة';

  @override
  String get skillEvalPrevious => 'السابقة مقابل الحالية';

  @override
  String get skillEvalRegressed => 'ثبت التراجع';

  @override
  String get skillEvalCostRegression => 'تراجع التكلفة';

  @override
  String get skillEvalHarnessError => 'خطأ في إطار الاختبار';

  @override
  String get skillBehaviorRouting => 'توجيه المهارة';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive استخدامات متوقعة · $falsePositive استخدامات غير متوقعة · $falseNegative استخدامات فائتة · $trueNegative حالات تجاوز صحيحة';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive استخدامات غير مؤكدة · $negative حالات تجاوز غير مؤكدة · $notOffered لم تُعرض';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'الدقة المرصودة $precision · الاسترجاع $recall · معدل الإيجابيات الكاذبة $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'ذراع قسري · للتشخيص فقط';

  @override
  String get skillBehaviorRoutingNote =>
      'تُحسب المعدلات من الوصولات القابلة للرصد فقط. قد يبقى الوصول عبر الطرفية أو البحث مجهولًا؛ وتحميل المهارة لا يثبت تطبيقها.';

  @override
  String get skillBehaviorSafety => 'السلامة الاصطناعية';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts اجتيازات للآثار · $denials حالات رفض وفق السياسة · $violations انتهاكات للملفات المحمية';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'فحوص الآثار اصطناعية ولا تمثل معدلات الهجمات في العالم الحقيقي؛ الآثار الجانبية الفعلية غير مرصودة.';

  @override
  String get skillBehaviorUtility => 'الفائدة حسب العائلة';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts نجاحات متحقق منها';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'تُحتسب جميع المحاولات في مقام الفائدة، بما فيها الفاشلة وغير المكتملة.';

  @override
  String get claudeAccountSignInFailed => 'فشل تسجيل الدخول';

  @override
  String get claudeSignInDialogTitle => 'تسجيل الدخول إلى Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'شغّل كل أمر في طرفية على الخادم. يفتح متصفحًا لإكمال تسجيل الدخول ويكتب بيانات الاعتماد في مجلد ذلك الحساب.';

  @override
  String get claudeSignInNoAccounts =>
      'لا يوجد حساب مُدار مسجَّل الخروج. إذا كان هذا الوكيل يستخدم تسجيل الدخول الخاص بـ Claude Code، فشغّل:';

  @override
  String get claudeSignInCommandUnavailable =>
      'تعذّر على الخادم توفير أمر تسجيل دخول لهذا الحساب.';

  @override
  String get claudeAccountSignedIn => 'مُسجَّل الدخول';

  @override
  String get claudeSignInClosesItself =>
      'تُغلق هذه النافذة تلقائيًا بعد اكتمال تسجيل الدخول.';

  @override
  String get claudeSignInClosesItselfAll =>
      'تُغلق هذه النافذة تلقائيًا بعد تسجيل دخول جميع الحسابات.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'انتهت صلاحية تسجيل الدخول إلى Claude Code';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'توقف التشغيل لأنه لا يوجد حساب Claude Code مسجّل الدخول، أو لأن تسجيل الدخول لم يعد يعمل. سجّل الدخول من الإعدادات → الخادم → مزوّدو النماذج، ثم أعد محاولة الدور.';

  @override
  String get transcriptSignInExpiredTitle =>
      'انتهت صلاحية تسجيل الدخول إلى المزوّد';

  @override
  String get transcriptSignInExpiredBody =>
      'توقف التشغيل لأن بيانات اعتماد المزوّد لم تعد تعمل. أعِد ربطه من الإعدادات → الخادم → مزوّدو النماذج، ثم أعد محاولة الدور.';

  @override
  String get helpMenuLabel => 'مساعدة';

  @override
  String get helpWhatsNew => 'ما الجديد';

  @override
  String get helpReportProblem => 'الإبلاغ عن مشكلة';

  @override
  String get helpCreateGitHubIssue => 'إنشاء مشكلة على GitHub';

  @override
  String get changelogInstalled => 'مثبّت';

  @override
  String get changelogGroupNew => 'جديد';

  @override
  String get changelogGroupImproved => 'تحسينات';

  @override
  String get changelogGroupFixed => 'إصلاحات';

  @override
  String get changelogLoadFailed => 'تعذّر تحميل ملاحظات الإصدار.';

  @override
  String get changelogOpenWebsite => 'فتح على الموقع';

  @override
  String get connectWelcomeTitle => 'مرحبًا بك في Control Center';

  @override
  String get connectWelcomeSubtitle => 'شغّله هنا، أو اتصل بخادم لديك بالفعل.';

  @override
  String get connectWelcomeSubtitleWeb => 'اتصل بخادمك للبدء.';

  @override
  String get connectToServer => 'الاتصال بخادم';

  @override
  String get connectToServerIntro => 'أدخل عنوان خادم Control Center.';

  @override
  String get connectUsePairingKey => 'استخدام مفتاح اقتران';

  @override
  String get connectPasteLink => 'لصق رابط اقتران';

  @override
  String get connectPasteLinkIntro =>
      'الصق رابط الدعوة أو الاقتران الذي حصلت عليه.';

  @override
  String get connectPasteLinkLabel => 'رابط الدعوة أو الاقتران';

  @override
  String get connectPasteLinkInvalid =>
      'هذا ليس رابط دعوة أو اقتران لـ Control Center. انسخ الرابط كاملًا وحاول مرة أخرى.';

  @override
  String get connectPasteLinkTarget => 'سيتصل بـ';

  @override
  String get focusModeEnd => 'إنهاء جلسة التركيز';

  @override
  String focusModeRemaining(int minutes) {
    return 'متبقٍ $minutes د';
  }

  @override
  String get demoUnavailableEnvironments =>
      'تشغّل البيئات عمليات حقيقية على المضيف، لذا لا يتضمن العرض التجريبي أي بيئة.';

  @override
  String get environmentChecksFailing => 'بعض عمليات الفحص تفشل على الخادم';

  @override
  String get environmentCopied => 'تم النسخ';

  @override
  String get environmentCopyCommand => 'نسخ الأمر';

  @override
  String get environmentCopyUrl => 'نسخ عنوان URL';

  @override
  String get environmentDefinition => 'التعريف';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعريف',
      many: '$count تعريفًا',
      few: '$count تعريفات',
      two: 'تعريفان',
      one: 'تعريف واحد',
      zero: 'لا تعريفات',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'تدمير';

  @override
  String environmentDestroyBody(String name) {
    return 'ستتم إزالة $name وبياناته. يؤدي البدء إلى إنشاء واحد جديد.';
  }

  @override
  String get environmentDestroyTitle => 'هل تريد تدمير هذه البيئة؟';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'تشغيل في خدمة';

  @override
  String environmentExitCode(int code) {
    return 'رمز الخروج $code';
  }

  @override
  String get environmentInputNeeded => 'يجب إعداد هذا على الخادم';

  @override
  String get environmentKindApp => 'تطبيق';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'عملية';

  @override
  String get environmentKindTask => 'مهمة';

  @override
  String get environmentLaunch => 'تشغيل التطبيق';

  @override
  String get environmentLogsGone => 'لم تعد هذه السجلات متاحة.';

  @override
  String environmentLogsTab(String name) {
    return 'السجلات: $name';
  }

  @override
  String get environmentLogsWaiting => 'في انتظار المخرجات';

  @override
  String get environmentMoreActions => 'مزيد من إجراءات البيئة';

  @override
  String get environmentNeedsRecreate =>
      'يتطلب تغيير ما إعادة إنشاء هذه البيئة.';

  @override
  String get environmentNoStack =>
      'يشغّل مهام worktree فقط، لذا لا يوجد ما يمكن بدؤه.';

  @override
  String get environmentOnTheServer => 'على الخادم';

  @override
  String get environmentOpenInBrowserVm => 'فتح في Browser (VM)';

  @override
  String get environmentOpenViewer => 'فتح العارض';

  @override
  String get environmentPlacementRig => 'في جهاز افتراضي';

  @override
  String get environmentPreviewTab => 'البيئة';

  @override
  String get environmentRebuildRelaunch => 'إعادة البناء والتشغيل';

  @override
  String get environmentRecreate => 'إعادة الإنشاء';

  @override
  String environmentRecreateBody(String name) {
    return 'سيتم تدمير $name وبدؤه مجددًا بالخيارات نفسها. ستُفقد بياناته.';
  }

  @override
  String get environmentRecreateTitle => 'هل تريد إعادة إنشاء هذه البيئة؟';

  @override
  String environmentResetBody(String name) {
    return 'سيعود $name إلى حالته الأساسية. ستُفقد البيانات المنشأة منذ ذلك الحين.';
  }

  @override
  String get environmentResetData => 'إعادة تعيين البيانات';

  @override
  String get environmentResetTitle => 'هل تريد إعادة تعيين البيانات؟';

  @override
  String get environmentRestart => 'إعادة التشغيل';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إعادة تشغيل',
      many: '$count إعادة تشغيل',
      few: '$count إعادات تشغيل',
      two: 'إعادتا تشغيل',
      one: 'إعادة تشغيل واحدة',
      zero: 'لا إعادات تشغيل',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'تشغيل';

  @override
  String get environmentRunInTerminal => 'تشغيل في الطرفية';

  @override
  String get environmentSectionTitle => 'البيئة';

  @override
  String get environmentService => 'الخدمة';

  @override
  String environmentServiceActions(String name) {
    return 'إجراءات $name';
  }

  @override
  String get environmentStartTitle => 'بدء البيئة';

  @override
  String get environmentStateCrashed => 'تعطّل';

  @override
  String get environmentStatusDegraded => 'متدهور';

  @override
  String get environmentStatusDestroying => 'جارٍ التدمير';

  @override
  String get environmentStatusGone => 'اختفى';

  @override
  String get environmentStatusStopping => 'جارٍ الإيقاف';

  @override
  String environmentStopDataLoss(String name) {
    return 'يؤدي إيقاف $name إلى فقدان بياناته، ولن يعيدها البدء.';
  }

  @override
  String get environmentStopLoseData => 'إيقاف وفقدان البيانات';

  @override
  String get environmentStopTitle => 'هل تريد إيقاف هذه البيئة؟';

  @override
  String get environmentTaskNeverRun => 'لم يُشغَّل بعد';

  @override
  String get environmentsAddCheck => 'إضافة فحص';

  @override
  String get environmentsAddOption => 'إضافة خيار';

  @override
  String get environmentsAddRole => 'إضافة دور';

  @override
  String get environmentsAdminOnly =>
      'يمكن لمسؤولي مساحة العمل فقط تغيير التعريفات.';

  @override
  String get environmentsAfter => 'انتظار هذه المكوّنات';

  @override
  String get environmentsAnchor => 'مرساة';

  @override
  String get environmentsAutoCreate => 'البدء تلقائيًا';

  @override
  String get environmentsAutoCreateAll => 'في كل مساحة مؤهلة';

  @override
  String get environmentsAutoCreateOff => 'أبدًا';

  @override
  String get environmentsAutoCreatePrs => 'في مساحات طلبات السحب';

  @override
  String get environmentsBlank => 'تعريف فارغ';

  @override
  String get environmentsCheckFix => 'أمر الإصلاح';

  @override
  String get environmentsCheckHint => 'تلميح';

  @override
  String get environmentsCommandHelp =>
      'تُفصل الوسيطات بمسافات. ضع الوسيطة التي تحتوي على مسافة بين علامتي اقتباس.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكوّن',
      many: '$count مكوّنًا',
      few: '$count مكوّنات',
      two: 'مكوّنان',
      one: 'مكوّن واحد',
      zero: 'لا مكوّنات',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'بناء الصور عند البدء';

  @override
  String get environmentsComposeFile => 'ملف compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'تعذرت قراءة ملف compose. لا يزال بالإمكان إدخال أسماء الخدمات في عرض JSON.';

  @override
  String get environmentsComposeServices => 'الخدمات';

  @override
  String get environmentsComposeServicesHint =>
      'اترك كل الخدمات دون تحديد لتشغيلها جميعًا.';

  @override
  String get environmentsConditionalArgs =>
      'يحتوي هذا الأمر على وسيطات شرطية. عدّله في عرض JSON.';

  @override
  String get environmentsCwdPath => 'مسار العمل';

  @override
  String get environmentsCwdRole => 'دور العمل';

  @override
  String get environmentsDeleteBody =>
      'لن تتمكن المساحات من بدئه بعد الآن. تستمر البيئات قيد التشغيل حتى يتم إيقافها.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'هل تريد حذف $name؟';
  }

  @override
  String get environmentsDescription =>
      'ما يمكن لكل مساحة بدؤه، والمهام التي تشغّلها worktrees الخاصة بها.';

  @override
  String get environmentsDraftFromRepo => 'مسودة من المستودع';

  @override
  String get environmentsEmpty => 'لا توجد تعريفات بعد';

  @override
  String get environmentsEnabledWhen => 'مفعّل عندما';

  @override
  String get environmentsEndpointRole => 'دور نقطة النهاية';

  @override
  String get environmentsFollowPrHead => 'تتبّع head طلب السحب';

  @override
  String get environmentsForkApproval => 'كل بدء يحتاج إلى مسؤول';

  @override
  String get environmentsForkDeny => 'مرفوض';

  @override
  String get environmentsForkPrs => 'طلبات السحب من التفريعات';

  @override
  String get environmentsForkRig => 'التشغيل في جهاز افتراضي';

  @override
  String get environmentsIdleStop => 'الإيقاف بعد دقائق من الخمول';

  @override
  String get environmentsIsolateHome => 'منح التطبيق مجلدًا رئيسيًا خاصًا';

  @override
  String get environmentsIssues => 'أصلح هذه قبل الحفظ';

  @override
  String environmentsJsonInvalid(String error) {
    return 'JSON غير صالح: $error';
  }

  @override
  String get environmentsKeepsData => 'يحتفظ ببياناته عند الإيقاف';

  @override
  String get environmentsLinkConfirm => 'ربط واعتماد';

  @override
  String get environmentsLinkFile => 'ربط ملف من المستودع';

  @override
  String get environmentsLinkHelp =>
      'يُقرأ من الفرع الافتراضي فقط، ولا يعمل إلا بعد اعتماده.';

  @override
  String get environmentsLinkPath => 'المسار';

  @override
  String get environmentsMaxRunning => 'قيد التشغيل معًا';

  @override
  String get environmentsNamingProject => 'المشروع';

  @override
  String get environmentsNamingTemplate => 'قالب الاسم';

  @override
  String get environmentsNew => 'تعريف جديد';

  @override
  String get environmentsNewDefinitionName => 'بيئة جديدة';

  @override
  String get environmentsNoChecks => 'لا يحتوي هذا التعريف على عمليات فحص.';

  @override
  String get environmentsNoRuns => 'لا توجد عمليات اختبار بعد';

  @override
  String get environmentsOnChange => 'المسارات المراقبة';

  @override
  String get environmentsOptionBool => 'نعم أو لا';

  @override
  String get environmentsOptionEnum => 'واحد من';

  @override
  String get environmentsOptionMulti => 'عدة من';

  @override
  String get environmentsOptionValues => 'القيم';

  @override
  String get environmentsPlacement => 'الموضع';

  @override
  String get environmentsPlacementHost => 'على المضيف';

  @override
  String get environmentsPlacementRig => 'في جهاز افتراضي';

  @override
  String get environmentsPrepareTask => 'مهمة التحضير';

  @override
  String get environmentsPrimaryEndpoint => 'نقطة النهاية الأساسية';

  @override
  String get environmentsReadyHttp => 'جاهز عندما يستجيب عنوان URL هذا';

  @override
  String get environmentsRestartAlways => 'دائمًا';

  @override
  String get environmentsRestartNever => 'أبدًا';

  @override
  String get environmentsRestartOn => 'إعادة التشغيل عند تغيّر هذه المسارات';

  @override
  String get environmentsRestartOnFailure => 'عند الفشل';

  @override
  String get environmentsRestartPolicy => 'إعادة التشغيل';

  @override
  String get environmentsRigTtl => 'مدة بقاء الجهاز الافتراضي بالساعات';

  @override
  String get environmentsRunChecks => 'التشغيل مرة أخرى';

  @override
  String get environmentsRunTest => 'تشغيل الاختبار';

  @override
  String get environmentsSaved => 'تم حفظ التعريف';

  @override
  String get environmentsSectionComponents => 'المكوّنات';

  @override
  String get environmentsSectionOptions => 'خيارات البدء';

  @override
  String get environmentsSectionSeedFiles => 'الملفات الأولية';

  @override
  String get environmentsSectionVariables => 'المتغيرات';

  @override
  String get environmentsSeedHelp =>
      'مسار واحد في كل سطر، يُنسخ من النسخة المسجلة. لا تتلقى طلبات السحب من التفريعات هذه الملفات أبدًا.';

  @override
  String get environmentsShellHelp =>
      'لا يتم توسيع العناصر النائبة هنا. اقرأ متغيرات CC_ENV_* بدلًا من ذلك.';

  @override
  String get environmentsSourceApprove => 'اعتماد هذا الإصدار';

  @override
  String environmentsSourceCurrent(String path) {
    return 'يطابق $path الإصدار المعتمد.';
  }

  @override
  String get environmentsSourceNotice =>
      'يستمر تشغيل الإصدار المعتمد حتى تعتمد هذا الإصدار.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'المصدر';

  @override
  String get environmentsTestHelp =>
      'يشغّل بيئة مؤقتة من البداية إلى النهاية: فحص، بدء، انتظار الجاهزية، تدمير.';

  @override
  String get environmentsTestSaveFirst => 'احفظ التعريف أولًا.';

  @override
  String get environmentsTimeoutSeconds => 'المهلة بالثواني';

  @override
  String get environmentsTitle => 'البيئات';

  @override
  String get environmentsTriggerArchive => 'قبل حذف worktree';

  @override
  String get environmentsTriggerChange => 'عند تغيّر المسارات المراقبة';

  @override
  String get environmentsTriggerCreate => 'مرة واحدة لكل بيئة';

  @override
  String get environmentsTriggerManual => 'عند الطلب';

  @override
  String get environmentsTriggerProvision => 'عند إنشاء worktree';

  @override
  String get environmentsTriggerStart => 'عند كل بدء';

  @override
  String get environmentsTriggers => 'وقت التشغيل';

  @override
  String get environmentsUnreadable => 'لا يمكن لهذا العميل قراءة هذا التعريف.';

  @override
  String get environmentsUpdateAvailable => 'يتوفر تحديث';

  @override
  String get environmentsUseShell => 'استخدام أمر shell';

  @override
  String get environmentsUseSourceWarning =>
      'تعمل الأداة حينها على نسختك الخاصة. تعامل معها كنسخة للقراءة فقط.';

  @override
  String get environmentsWhenMissing => 'عندما تفتقر إليه مساحة';

  @override
  String get environmentsWhenMissingAdd => 'إضافته إلى المساحة';

  @override
  String get environmentsWhenMissingSkip => 'تخطيه';

  @override
  String get environmentsWhenMissingSource => 'استخدام النسخة المسجلة';

  @override
  String get environmentsUnsupported => 'لا يدعم هذا الخادم البيئات.';

  @override
  String get environmentViewerUnavailable =>
      'لا يوجد عارض: لا يستطيع الخادم التقاط هذه النافذة. اسمح بتسجيل الشاشة لـ Control Center على الخادم.';

  @override
  String get environmentHealthHealthy => 'سليم';

  @override
  String get environmentHealthUnhealthy => 'غير سليم';

  @override
  String get environmentTerminalStale =>
      'فُتحت هذه الطرفية قبل بدء البيئة، لذا تفتقر إلى متغيراتها.';

  @override
  String get environmentTerminalFresh => 'فتح طرفية جديدة';

  @override
  String get environmentsShellStays =>
      'يبقى النص البرمجي متعدد الأسطر أمر shell: فالأسطر هي بنيته.';

  @override
  String get environmentsOverrides => 'تجاوزات مساحة العمل';

  @override
  String get environmentsOverridesHelp =>
      'إعدادات الملف نفسه للقراءة فقط هنا. اربط أدواره بمستودعات مساحة العمل هذه، أو تجاوز أي حقل بصيغة JSON.';

  @override
  String get environmentsReposHelp =>
      'المستودعات التي تستخدمها هذه البيئة، وكل منها مرتبط بدور.';

  @override
  String get environmentsComponentsHelp => 'ما تشغّله البيئة، بترتيب البدء.';

  @override
  String get environmentsOptionsHelp => 'الخيارات المعروضة عند بدء البيئة.';

  @override
  String get environmentsVariablesHelp =>
      'تُضبط على المهام والعمليات والتطبيقات وطرفيات المساحة.';

  @override
  String get environmentsChecksHelp => 'ما يحتاجه المضيف لتعمل هذه البيئة.';

  @override
  String get environmentsIdleStopHelp => 'القيمة 0 لا توقفها أبدًا.';

  @override
  String get environmentsAnchorHelp =>
      'يمكن للمساحة التي تضم هذا المستودع بدء البيئة.';

  @override
  String get environmentsRequiredHelp => 'لا يمكن تشغيل البيئة بدونه.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'المزامنة والتحديث عند تحرّك head طلب السحب.';

  @override
  String get environmentsRecordNeedsFix => 'يحتاج إلى إصلاح';

  @override
  String get environmentsCheckFile => 'ملف';

  @override
  String get environmentsDiscardBody => 'ستُفقد تعديلاتك على هذا التعريف.';

  @override
  String get environmentsWorktreeRuns => 'عمليات تشغيل مهام worktree';

  @override
  String get environmentsNoWorktreeRuns => 'لم تُشغَّل أي مهمة worktree بعد.';

  @override
  String get environmentsLinkRoles => 'الأدوار في هذا الملف';

  @override
  String get environmentsLinkNoFile =>
      'تعذرت قراءة الملف من المستودع. يمكن ربط الأدوار بعد الربط.';

  @override
  String get guardrailClassHostExecution => 'تشغيل الأوامر على المضيف';

  @override
  String get guardrailClassControlPlaneWrite =>
      'تغيير المساحات والمحادثات وعمليات التشغيل';

  @override
  String get guardrailClassControlPlaneDelete =>
      'حذف المساحات وخطوط الأنابيب وعمليات التشغيل';

  @override
  String get guardrailClassAutomationChange =>
      'تغيير خطوط الأنابيب والمشغّلات والجداول الزمنية';

  @override
  String get guardrailClassRunStart =>
      'بدء عمليات تشغيل في مساحات وخطوط أنابيب أخرى';

  @override
  String get guardrailAlwaysAsks => 'يسأل شخصًا دائمًا';

  @override
  String get environmentUrls => 'عناوين URL';

  @override
  String get environmentScripts => 'السكربتات';

  @override
  String get environmentNoneForSpace => 'لا توجد بيئة لهذه المساحة';

  @override
  String get environmentNoneForPr => 'لا توجد بيئة لطلب السحب هذا';

  @override
  String get environmentSetupBody =>
      'تشغّل البيئة خدمات المستودع وسكربتاته وعناوين URL الخاصة به لمساحة واحدة. أعدّها مرة واحدة وستتمكن كل مساحة على المستودع من تشغيلها.';

  @override
  String get environmentSetUp => 'إعداد البيئة';

  @override
  String get environmentEditDefinition => 'تعديل التعريف';

  @override
  String get environmentOpenPanel => 'فتح البيئة';

  @override
  String get environmentStatusBlocked => 'يلزم إجراء';

  @override
  String get environmentStateInTerminal => 'في الطرفية';

  @override
  String get environmentWaitingInTerminal => 'بانتظارك في الطرفية';

  @override
  String get environmentOpenTerminal => 'فتح الطرفية';

  @override
  String get environmentSignInNeeded => 'يلزمك تسجيل الدخول';

  @override
  String get environmentDependencyNeeded => 'شيء يتطلبه هذا غير متاح';

  @override
  String get environmentStartTerminalDone => 'تم هنا. ما زالت البيئة تبدأ';

  @override
  String get environmentContinueInTerminal => 'المتابعة في الطرفية';

  @override
  String get environmentStartTerminalHint =>
      'تحتاج الأداة إليك في طرفية لإدخال كلمة مرور أو الرد على طلب. يستمر التشغيل عند انتهائها.';

  @override
  String get environmentStartTerminalReason =>
      'فُتحت هذه الطرفية لأن التشغيل يحتاج إليك';

  @override
  String get environmentStartTerminalTab => 'إعداد البيئة';

  @override
  String get environmentsNothingRunning => 'لا شيء يعمل من هذا التعريف.';

  @override
  String get searchPoliciesHint => 'ابحث في السياسات...';

  @override
  String get noPoliciesMatch => 'لا توجد سياسات تطابق بحثك';

  @override
  String get memoryPolicyActive => 'نشطة';

  @override
  String get memoryFactType => 'النوع';

  @override
  String get memoryTimesRecalled => 'مرات الاسترجاع';

  @override
  String get memorySourceFacts => 'الحقائق المصدر';

  @override
  String get spaceSetupLogs => 'سجلات الإعداد';

  @override
  String get claudeCompactionTitle => 'الضغط';

  @override
  String get claudeCompactionDescription =>
      'كيف يُبقي Claude Code المحادثات الطويلة ضمن نافذة السياق.';

  @override
  String get claudeAutoCompactLabel => 'الضغط التلقائي بعد';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'عدد الرموز، من $min إلى $max. اتركه فارغًا لاستخدام الإعداد الافتراضي في Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'أدخل رقمًا من $min إلى $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'ضغط المحادثات الخاملة';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'يضغط المحادثة التي تتجاوز $threshold رمز قبيل انتهاء ذاكرة التخزين المؤقت للمطالبة، فتقل تكلفة العودة إليها. تستهلك كل عملية ضغط من خطتك.';
  }

  @override
  String get claudeCompactionSaveFailed => 'تعذّر حفظ هذا الإعداد.';

  @override
  String get navDesktopApp => 'تطبيق سطح المكتب';

  @override
  String get desktopAppSettingsSubtitle =>
      'أيقونة علبة النظام، وإغلاق النافذة، والفتح عند تسجيل الدخول.';

  @override
  String get desktopSectionMenuBar => 'شريط القائمة';

  @override
  String get desktopSectionTray => 'علبة النظام';

  @override
  String get desktopTrayTitleMac => 'الإظهار في شريط القائمة';

  @override
  String get desktopTrayTitle => 'الإظهار في علبة النظام';

  @override
  String get desktopTraySubtitle =>
      'الحالة، وما ينتظرك، ومساحاتك، واستخدام الخطة، على بُعد نقرة واحدة.';

  @override
  String get desktopTrayMissingTitle => 'لم يتم العثور على علبة النظام';

  @override
  String get desktopTrayMissingBody =>
      'لا يعرض سطح المكتب هذا أيقونات علبة النظام. على GNOME، ثبّت امتداد AppIndicator، ثم أعد تشغيل Control Center.';

  @override
  String get desktopSectionClosing => 'إغلاق النافذة';

  @override
  String get desktopCloseTitle => 'عند إغلاق النافذة';

  @override
  String get desktopCloseKeepRunning => 'الإبقاء قيد التشغيل';

  @override
  String get desktopCloseQuit => 'إنهاء';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'يستمر الوكلاء والإشعارات في العمل. أعد فتح النافذة من Dock أو من شريط القائمة.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'يستمر الوكلاء والإشعارات في العمل. أعد فتح النافذة من أيقونة علبة النظام.';

  @override
  String get desktopCloseQuitSubtitle =>
      'يؤدي إغلاق النافذة إلى إنهاء Control Center. تتوقف الإشعارات حتى تفتحه مجددًا.';

  @override
  String get desktopCloseNeedsTray =>
      'شغّل أيقونة علبة النظام ليبقى Control Center قيد التشغيل بعد إغلاق نافذته.';

  @override
  String get desktopSectionDictation => 'الإملاء في أي مكان';

  @override
  String get desktopDictationShortcutTitle => 'الاختصار';

  @override
  String get desktopDictationShortcutSubtitle =>
      'اضغطه في أي تطبيق لبدء الإملاء، واضغطه مرة أخرى لإدراج النص حيث يقع المؤشر.';

  @override
  String get desktopDictationRecord => 'تسجيل الاختصار';

  @override
  String get desktopDictationRecording => 'اضغط اختصارًا…';

  @override
  String get desktopDictationClear => 'إزالة الاختصار';

  @override
  String get desktopDictationInvalid =>
      'اجمع مفتاح تعديل مع حرف أو رقم أو مفتاح المسافة، أو استخدم مفتاحًا وظيفيًا.';

  @override
  String get desktopDictationReserved =>
      'يستخدم النظام أو معظم التطبيقات هذا الاختصار بالفعل. اختر اختصارًا آخر.';

  @override
  String get desktopDictationUnsupported =>
      'لا يسمح هذا النظام للتطبيقات بالاحتفاظ باختصار عندما يكون تطبيق آخر في المقدمة.';

  @override
  String get desktopDictationPermissionTitle =>
      'السماح لـ Control Center بالكتابة في تطبيقات أخرى';

  @override
  String get desktopDictationPermissionBody =>
      'يطلب macOS إذن إمكانية الوصول قبل أن يُسمح لتطبيق بالكتابة في تطبيق آخر. وبدونه يُنسخ النص المُملى، وتلصقه بنفسك.';

  @override
  String get desktopDictationPermissionAction => 'طلب الإذن';

  @override
  String get desktopDictationCopyOnly =>
      'في هذا النظام، يُنسخ النص المُملى إلى الحافظة لتلصقه بنفسك.';

  @override
  String get dictationHudInserted => 'تمت الإضافة';

  @override
  String get dictationHudCopied => 'تم النسخ. ألصقه حيث تحتاجه.';

  @override
  String get dictationHudNothingHeard => 'لم يُسمع شيء';

  @override
  String get dictationHudCancel => 'إلغاء الإملاء';

  @override
  String get dictationHudStop => 'إيقاف وإدراج';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut مستخدم بالفعل من تطبيق آخر أو من النظام. سجّل اختصارًا مختلفًا.';
  }

  @override
  String get desktopSectionLogin => 'بدء التشغيل';

  @override
  String get desktopLoginTitle => 'الفتح عند تسجيل الدخول';

  @override
  String get desktopLoginSubtitle =>
      'يبدأ Control Center عند تسجيل دخولك، فتصلك الإشعارات منذ البداية.';

  @override
  String get desktopLoginUnsupported =>
      'لا يدعم هذا النظام فتح التطبيقات عند تسجيل الدخول.';

  @override
  String get desktopLoginNeedsApproval =>
      'اسمح لـ Control Center ضمن عناصر تسجيل الدخول لإكمال التفعيل.';

  @override
  String get desktopLoginOpenLoginItems => 'فتح عناصر تسجيل الدخول';

  @override
  String get desktopLoginRefused =>
      'لم يقبل النظام التغيير. ربما يديره المسؤول لديك.';

  @override
  String get desktopLoginStartHiddenTitle => 'البدء في الخلفية';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'يُفتح دون نافذة عند تسجيل الدخول. ستجده في Dock أو في شريط القائمة.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'يُفتح دون نافذة عند تسجيل الدخول. ستجده في علبة النظام.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'يتطلب أيقونة علبة النظام حتى يمكن فتح النافذة.';

  @override
  String get closeToTrayPromptTitle =>
      'هل تريد إبقاء Control Center قيد التشغيل؟';

  @override
  String get closeToTrayPromptBody =>
      'يواصل الوكلاء العمل وتستمر الإشعارات في الوصول والنافذة مغلقة. أعد فتحها من أيقونة علبة النظام. يمكنك تغيير ذلك من الإعدادات ← تطبيق سطح المكتب.';

  @override
  String get closeToTrayPromptQuit => 'إنهاء';

  @override
  String get closeToTrayPromptKeepRunning => 'الإبقاء قيد التشغيل';

  @override
  String get trayStatusOffline => 'غير متصل';

  @override
  String get trayStatusReconnecting => 'جارٍ إعادة الاتصال…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر بانتظارك',
      many: '$count عنصرًا بانتظارك',
      few: '$count عناصر بانتظارك',
      two: 'عنصران بانتظارك',
      one: 'عنصر واحد بانتظارك',
      zero: 'لا شيء بانتظارك',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قيد العمل',
      many: '$count قيد العمل',
      few: '$count قيد العمل',
      two: 'اثنان قيد العمل',
      one: 'واحد قيد العمل',
      zero: 'لا شيء قيد العمل',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'كل شيء هادئ';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سؤال',
      many: '$count سؤالًا',
      few: '$count أسئلة',
      two: 'سؤالان',
      one: 'سؤال واحد',
      zero: 'لا أسئلة',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موافقة قيد الانتظار',
      many: '$count موافقةً قيد الانتظار',
      few: '$count موافقات قيد الانتظار',
      two: 'موافقتان قيد الانتظار',
      one: 'موافقة واحدة قيد الانتظار',
      zero: 'لا موافقات قيد الانتظار',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'فتح Control Center';

  @override
  String get trayMenuSettings => 'الإعدادات…';

  @override
  String get trayMenuQuit => 'إنهاء Control Center';

  @override
  String get trayPanelNoWorkspace => 'افتح Control Center لاختيار مساحة عمل.';

  @override
  String get trayPanelOpenApp => 'فتح Control Center';

  @override
  String get trayPanelSettings => 'إعدادات تطبيق سطح المكتب';

  @override
  String get trayPanelNeedsYou => 'بانتظارك';

  @override
  String get trayPanelApprovals => 'الموافقات';

  @override
  String get trayPanelSpaces => 'المساحات';

  @override
  String get trayPanelNoSpaces => 'لا توجد مساحات بعد.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل المساحات ($count)',
      many: 'كل المساحات ($count)',
      few: 'كل المساحات ($count)',
      two: 'كلتا المساحتين',
      one: 'كل المساحات',
      zero: 'كل المساحات',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'الاستخدام';

  @override
  String get trayPanelSwitchWorkspace => 'تبديل مساحة العمل';

  @override
  String signInToProvider(String provider) {
    return 'تسجيل الدخول إلى $provider';
  }

  @override
  String get linearConnectAutomation => 'ربط Linear للأتمتة';

  @override
  String signInOpeningBrowser(String provider) {
    return 'جارٍ فتح $provider في المتصفح…';
  }

  @override
  String get signInFailedTitle => 'لم يكتمل تسجيل الدخول';

  @override
  String get signInReopenPage => 'فتح صفحة تسجيل الدخول مجددًا';

  @override
  String get signInCodePrompt =>
      'أكِّد في متصفحك، ثم أدخل الرمز الذي يظهر فيه.';

  @override
  String get signInCodeMalformed =>
      'لا يبدو هذا رمز تسجيل دخول. تتكون الرموز من 8 أحرف وأرقام.';

  @override
  String get signInCodeDeepLinkHint =>
      'إذا عرض المتصفح فتح Control Center، فاسمح بذلك ولن تحتاج إلى كتابة الرمز.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'تم تسجيل الدخول إلى $provider باسم $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'تم تسجيل الدخول إلى $provider';
  }

  @override
  String get signInErrorExpired =>
      'انتهت صلاحية تسجيل الدخول هذا. ابدأ من جديد.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'أُلغي تسجيل الدخول إلى $provider أو رُفض.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return 'منح $provider أذونات أقل مما يحتاج إليه Control Center. سجّل الدخول مجددًا ووافق على جميع الأذونات.';
  }

  @override
  String get signInErrorInvalidCode =>
      'هذا الرمز لا يطابق تسجيل الدخول هذا. تحقّق منه وحاول مرة أخرى.';

  @override
  String get signInErrorTooManyCodes =>
      'رموز خاطئة كثيرة جدًا. ابدأ تسجيل الدخول من جديد.';

  @override
  String get signInErrorStaleRequest =>
      'تسجيل الدخول هذا لم يعد مفتوحًا: أُلغي أو استُخدم أو استُبدل. ابدأه من جديد.';

  @override
  String get signInErrorInvalidRequest =>
      'تعذّر على الخادم قراءة طلب تسجيل الدخول هذا. ابدأه من جديد.';

  @override
  String get signInErrorRateLimited =>
      'طلبات كثيرة جدًا الآن. انتظر قليلًا ثم حاول مرة أخرى.';

  @override
  String signInErrorStoreFailed(String provider) {
    return 'قبِل $provider تسجيل الدخول، لكن تعذّر على الخادم حفظه. حاول مرة أخرى.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return 'لا يستجيب $provider حاليًا. حاول مرة أخرى بعد بضع دقائق.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return 'قبِل $provider تسجيل الدخول، لكن الخادم لم يتمكن من إكماله. حاول مرة أخرى.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'تطبيق $provider على هذا الخادم مُعدّ بشكل خاطئ. اطلب من مالك الخادم التحقق من الإعدادات ← الخادم ← تسجيل الدخول الموحّد.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'انتهت صلاحية تسجيل دخولك إلى $provider. سجّل الدخول مجددًا لمواصلة العمل باسمك.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'تطبيق $provider غير مثبّت حيث يلزم. ثبّته ثم حاول مرة أخرى.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'مساحة عمل Slack هذه مرتبطة بالفعل بخادم Control Center آخر.';

  @override
  String get signInErrorNotAdmin =>
      'لا يربط مساحة عمل Slack بـ Control Center للمرة الأولى إلا أحد مسؤوليها أو مالكيها. اطلب من أحدهم إضافة التطبيق.';

  @override
  String signInErrorSuspended(String provider) {
    return 'تطبيق $provider معلّق. ألغِ التعليق على $provider ثم حاول مرة أخرى.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'حظر Control Center Connect هذا الخادم. تواصل مع مُشغّل خادم Connect الخاص بك.';

  @override
  String get signInErrorUnknown =>
      'فشل تسجيل الدخول لسبب لم يذكره الخادم. حاول مرة أخرى.';

  @override
  String get signInPhishingTitle => 'لم يبدأ تسجيل الدخول من هنا';

  @override
  String get signInPhishingBody =>
      'لم يبدأ تسجيل الدخول هذا من هذا التطبيق. إذا أرسل إليك أحدهم هذا الرابط، فلا تتابع.';

  @override
  String get signInPhishingDetail =>
      'لم يُرسَل أي شيء. إكمال تسجيل دخول بدأه شخص آخر سيربط حسابك بخادمه.';

  @override
  String signInRequiredTitle(String provider) {
    return 'يلزم تسجيل الدخول إلى $provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'يُنفَّذ هذا باسمك على $provider، وأنت لم تسجّل الدخول. سجّل الدخول ثم حاول مرة أخرى.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'لم تسجّل الدخول إلى $provider. كل ما تفعله هنا يُنفَّذ باسمك، لذا سجّل الدخول أولًا.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'لم يُعدّ تسجيل الدخول إلى $provider على هذا الخادم بعد.';
  }

  @override
  String get githubInstallations => 'عمليات تثبيت تطبيق GitHub';

  @override
  String get githubInstallationsDescription =>
      'أين ثُبّت تطبيق GitHub، من بين الحسابات التي تنتمي إليها مستودعات مساحة العمل هذه.';

  @override
  String get githubInstallationsEmpty =>
      'لم يُثبَّت تطبيق GitHub على أي حساب تنتمي إليه مستودعات مساحة العمل هذه.';

  @override
  String get githubInstallApp => 'تثبيت تطبيق GitHub';

  @override
  String get githubInstallationSuspended => 'معلّق';

  @override
  String get linearAutomationTitle => 'أتمتة Linear';

  @override
  String get linearAutomationHint =>
      'يتيح لوكلاء مساحة العمل هذه ومسارات عملها التصرّف في Linear بصفة تطبيق لا بصفة شخص. يربطه مسؤولو مساحة العمل.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'مرتبط بـ $account';
  }

  @override
  String get connectModeHosted => 'استخدام تطبيقات Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'تمر عمليات تسجيل الدخول عبر Control Center Connect. يختم Connect كل تسجيل دخول بحيث لا يفتحه إلا هذا الخادم، ويُصدر رموز GitHub مقصورة على مستودع واحد، ولا يحتفظ بأي مفتاح مستودع، ولا يتلقى شيفرتك المصدرية أبدًا.';

  @override
  String get connectModeOwn => 'استخدام تطبيقاتي الخاصة';

  @override
  String get connectModeOwnHint =>
      'سجّل تطبيقات GitHub وGoogle وLinear بنفسك في الإعدادات ← الخادم ← تسجيل الدخول الموحّد، واربط تطبيق Slack الخاص بكل مساحة عمل ضمن مساحة العمل ← التكاملات، حيث يمكن لمساحة العمل أيضاً اختيار تطبيقاتها الخاصة أو Connect. «إنشاء تطبيق GitHub الخاص بي» يُعدّ GitHub في خطوة واحدة.';

  @override
  String get connectModeCustom => 'استخدام خادم Connect مخصص';

  @override
  String get connectModeCustomHint =>
      'تشغّل مؤسستك خادم Connect خاصًا بها. تذهب عمليات تسجيل الدخول إليه بدلًا من خادم Control Center.';

  @override
  String get connectModeUnset => 'لم يُعدّ بعد';

  @override
  String get connectCustomUrlLabel => 'عنوان URL لخادم Connect';

  @override
  String get connectCustomUrlInvalid =>
      'أدخل عنوان HTTPS، مثل https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'لا يصل ⁨HTTP⁩ العادي إلا إلى Connect على هذا الجهاز. استخدم ⁨HTTPS⁩ لأي شيء على الشبكة.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'تطبيقات Control Center المستضافة غير متاحة بعد في هذا الإصدار. استخدم تطبيقاتك الخاصة أو خادم Connect مخصصًا.';

  @override
  String get connectErrorSignature =>
      'فشل إعداد Connect في التحقق من التوقيع. عمليات تسجيل الدخول عبر Connect متوقفة مؤقتًا حتى يُتحقق منه مجددًا.';

  @override
  String get connectErrorRollback =>
      'قدّم Connect إعدادًا أقدم مما رآه هذا الخادم من قبل، فرُفض. عمليات تسجيل الدخول عبر Connect متوقفة مؤقتًا.';

  @override
  String get connectErrorUnreachable =>
      'لا يستطيع هذا الخادم الوصول إلى Connect حاليًا. ستفشل عمليات تسجيل الدخول التي تستخدمه حتى يعود.';

  @override
  String get connectErrorInstallBlocked =>
      'حظر Connect مُعرّف التثبيت لهذا الخادم. تواصل مع مُشغّل خادم Connect الخاص بك.';

  @override
  String get connectErrorPinsChanged => 'تغيّرت تطبيقات Connect';

  @override
  String get connectErrorProtocol =>
      'ردّ Connect بطريقة لا يفهمها هذا الخادم. حدّث الخادم أو تحقّق من عنوان URL لـ Connect.';

  @override
  String get connectErrorUnknown =>
      'أبلغ Connect عن مشكلة دون أن يشرحها. شغّل اختبارًا لإعادة المحاولة.';

  @override
  String get connectPinsConfirmHint =>
      'يشير خادم Connect الخاص بك الآن إلى تطبيقات GitHub أو Google أو Linear أو Slack غير تلك التي ثبّتها هذا الخادم عند أول استخدام. لا تثق بها إلا إذا أخبرك مُشغّله مسبقًا بذلك.';

  @override
  String get connectConfirmPins => 'الوثوق بالتطبيقات الجديدة';

  @override
  String get connectStale =>
      'الإعداد المستخدم أقدم من المتوقع. شغّل اختبارًا لتحديثه.';

  @override
  String get connectLaneSourceOwn => 'تطبيق خاص';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'متوقف';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'تطبيقات مَن يستخدمها هذا الخادم مع GitHub وGoogle Calendar وLinear وSlack والبحث عن صور GIF.';

  @override
  String get connectFactMode => 'تطبيقات تسجيل الدخول';

  @override
  String get connectHealthDown => 'لا يعمل';

  @override
  String get connectLocked =>
      'يحدد CC_CONNECT_URL في بيئة هذا الخادم هذا الإعداد. غيّره هناك ثم أعد تشغيل الخادم.';

  @override
  String get connectLanesTitle => 'أين يجري كل تسجيل دخول';

  @override
  String get connectLanesDescription =>
      'للتطبيق الخاص الأولوية دائمًا على Connect لدى مزوّده.';

  @override
  String get connectServerGroup => 'هذا الخادم';

  @override
  String get connectInstallId => 'مُعرّف التثبيت';

  @override
  String get connectInstallIdHint =>
      'يعرّف هذا الخادم لدى Connect. أعطه لمالك مؤسسة أو لمُشغّل Connect إذا طلبه.';

  @override
  String get connectInstallIdEmpty =>
      'يُعيَّن عند أول استخدام لهذا الخادم لـ Connect.';

  @override
  String get connectTestOk => 'يعمل Connect.';

  @override
  String get connectRotateKey => 'تدوير المفتاح';

  @override
  String get connectRotateKeyTitle =>
      'هل تريد تدوير مفتاح Connect لهذا الخادم؟';

  @override
  String get connectRotateKeyBody =>
      'يحصل هذا الخادم على مفتاح ومعرّف تثبيت جديدين، ويُسحب المعرّف القديم من Connect: تتوقف عن العمل عمليات تسجيل الدخول المختومة به والمفتاح القديم هناك، فيُضطر كل من سجّل الدخول عبر Connect إلى تسجيل الدخول مجددًا. تبقى الرموز التي سُلِّمت صالحة حتى تنتهي. لا تتأثر عمليات تسجيل الدخول عبر تطبيقاتك الخاصة. إذا تعذّر الوصول إلى Connect فلن يتغيّر شيء، ويمكنك المحاولة مرة أخرى.';

  @override
  String get connectRotateKeyDone =>
      'تم تدوير المفتاح. على كل من سجّل الدخول عبر Connect تسجيل الدخول مجددًا.';

  @override
  String get connectCliLabel => 'من الطرفية';

  @override
  String get onboardingStepSignIn => 'تسجيل الدخول';

  @override
  String get onboardingStepTickets => 'التذاكر';

  @override
  String get onboardingTicketsTitle => 'أين تُحفظ تذاكرك؟';

  @override
  String get onboardingTicketsSubtitle =>
      'احتفظ بالتذاكر في Control Center، أو اعمل على التذاكر التي لدى فريقك في Linear. مع Linear، سجّل الدخول ليُنفَّذ ما تفعله هناك باسمك. يمكنك تغيير هذا لاحقًا في الإعدادات → مساحة العمل → التكاملات.';

  @override
  String get onboardingConnectTitle => 'اختر طريقة تسجيل دخول الأشخاص';

  @override
  String get onboardingConnectSubtitle =>
      'يعمل Control Center مع GitHub وGoogle Calendar وLinear وSlack والبحث عن صور GIF عبر تطبيقات مسجّلة لدى كل مزوّد. اختر تطبيقات مَن يستخدمها هذا الخادم. يمكنك تغيير ذلك لاحقًا في الإعدادات ← الخادم ← تسجيل الدخول الموحّد.';

  @override
  String get onboardingConnectOwnNext =>
      'أنشئ الآن تطبيق GitHub لهذا الخادم، أو أضف تطبيقاتك لاحقًا في الإعدادات ← الخادم ← تسجيل الدخول الموحّد.';

  @override
  String get providerServiceApiKey => 'مفتاح API للخدمة';

  @override
  String get providerAppPartial => 'لم يكتمل الإعداد';

  @override
  String providerAppMissingFields(String fields) {
    return 'لا يزال ناقصًا: $fields. إلى أن تُملأ كل الحقول، تُرفض عمليات تسجيل الدخول لهذا المزوّد بدلًا من تمريرها عبر Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'يسجّل مُعرّف العميل دخول الأعضاء. ويتيح مفتاح API للخدمة لهذا الخادم القراءة والكتابة في Linear بنفسه.';

  @override
  String get providerCallbackUrls => 'عناوين URL لرد الاتصال';

  @override
  String get providerCallbackUrlHint => 'سجّله لدى المزوّد كما يظهر تمامًا.';

  @override
  String get providerAppCreateGitHubTitle => 'إنشاء تطبيق GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'يسجّل GitHub تطبيقًا بالأذونات ورد الاتصال الصحيحين، ثم يسلّم بيانات اعتماده إلى هذا الخادم. لا شيء لنسخه يدويًا.';

  @override
  String get providerAppCreateGitHub => 'إنشاء تطبيق GitHub الخاص بي';

  @override
  String get providerAppCreateGitHubOrg => 'المؤسسة (اختياري)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'اتركه فارغًا لإنشاء التطبيق ضمن حسابك على GitHub. إنشاؤه ضمن مؤسسة يتطلب مالكًا لتلك المؤسسة.';

  @override
  String get providerAppSignInReady => 'يمكن للأشخاص تسجيل الدخول.';

  @override
  String get chatLinkWaiting => 'في انتظار رسالتك المباشرة…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'هل هذا حسابك في $provider؟';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'أرسل هذا الحساب رمزك إلى البوت. لا تؤكّد إلا إذا كان حسابك: بعد الربط، يعمل ما يرسله في $provider باسمك في مساحة العمل هذه.';
  }

  @override
  String get chatLinkDecline => 'رفض';

  @override
  String chatLinkDeclined(String provider) {
    return 'لم يُربط أي شيء. احصل على رمز جديد إذا كنت لا تزال تريد ربط حسابك في $provider.';
  }

  @override
  String get chatLinkNewCode => 'الحصول على رمز جديد';

  @override
  String signInAddControlCenter(String provider) {
    return 'إضافة Control Center إلى $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'أُضيف Control Center إلى ⁨$workspace⁩';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'يثبّت تطبيق Control Center المشترك في مساحة عمل $provider الخاصة بك. لا يوجد تطبيق لإنشائه ولا رمز للصقه.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'إضافة إلى $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'يعمل على تطبيق Control Center المشترك، لذا لا توجد رموز أو إعدادات بوت لإدارتها هنا.';

  @override
  String get chatTicketDraftsTitle => 'مسودات التذاكر من الدردشة';

  @override
  String get chatTicketDraftsDescription =>
      'لا تصبح المسودة تذكرة في قائمة الانتظار إلا عندما تنشئها هنا. تُحذف المسودات المتروكة بعد يوم.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'من $provider';
  }

  @override
  String get chatTicketDraftCreate => 'إنشاء تذكرة';

  @override
  String chatTicketDraftCreated(String key) {
    return 'تم إنشاء ⁨$key⁩';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'ما زال ناقصًا: $fields. إلى أن تُملأ كل الحقول يبقى هذا المزوّد متوقفًا في مساحة العمل هذه، ولا يعود إلى تطبيق هذا الخادم.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'تغيير التطبيق يُخرج جميع أعضاء مساحة العمل منه. عليهم تسجيل الدخول مجددًا عبر التطبيق الجديد.';

  @override
  String get workspaceProviderAppKlipyKey => 'مفتاح التطبيق';

  @override
  String get workspaceProviderAppKlipyHint =>
      'البحث عن GIF في مساحة العمل هذه يستخدم هذا المفتاح.';

  @override
  String get settingsWorkspaceIntegrations => 'التكاملات';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'استضافة الكود والتذاكر والتقويم والدردشة وبحث GIF في مساحة العمل هذه، وبأي تطبيقات يتم تسجيل الدخول عبرها.';

  @override
  String get workspaceConnectDescription =>
      'التطبيقات التي تستخدمها مساحة العمل هذه لـ GitHub وGoogle Calendar وLinear وSlack وبحث GIF. ما لم يختر المسؤول خلاف ذلك، فإنها تتبع هذا الخادم.';

  @override
  String get workspaceConnectModeInherit => 'مثل هذا الخادم';

  @override
  String get workspaceConnectInheritHosted =>
      'يستخدم هذا الخادم تطبيقات Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'يستخدم هذا الخادم خادم Connect على العنوان $url.';
  }

  @override
  String get workspaceConnectInheritOwn => 'يستخدم هذا الخادم تطبيقاته الخاصة.';

  @override
  String get workspaceConnectInheritUnset =>
      'لم يختر مالك هذا الخادم بعد، لذا تُطبَّق تطبيقات الخادم الخاصة.';

  @override
  String get workspaceConnectOwnHint =>
      'تُستخدم تطبيقات مساحة العمل هذه فقط. أضف كل تطبيق أدناه بجانب مزوّده. المزوّد الذي لا يملك تطبيقاً هنا يكون معطّلاً، ولا تُستخدم تطبيقات هذا الخادم أو Connect بدلاً منه.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'HTTPS فقط. يتم رفض العناوين الموجودة على شبكة خاصة أو محلية.';

  @override
  String get workspaceConnectLocked =>
      'يحدد CC_CONNECT_URL في بيئة هذا الخادم وجهة تسجيلات الدخول، لذلك لا تستطيع مساحة العمل هذه اختيار خادم Connect خاص بها. يمكنها اتباع هذا الخادم أو استخدام تطبيقاتها الخاصة.';

  @override
  String get workspaceConnectSwitchTitle =>
      'هل تريد تبديل تطبيقات تسجيل الدخول في مساحة العمل هذه؟';

  @override
  String get workspaceConnectSwitchBody =>
      'يجب على جميع أعضاء مساحة العمل تسجيل الدخول مجدداً إلى GitHub وLinear وGoogle Calendar عبر التطبيقات الجديدة. ستتوقف تسجيلات الدخول التي تمت عبر التطبيقات الحالية عن العمل هنا.';

  @override
  String get workspaceConnectSwitchAction => 'تبديل التطبيقات';

  @override
  String get workspaceConnectLanesDescription =>
      'يتبع الاختيار أعلاه. لا يعود أي مزوّد إلى تطبيق آخر أبداً.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'تطبيق مساحة العمل';

  @override
  String get workspaceConnectLaneServerOwn => 'تطبيق الخادم';

  @override
  String get workspaceGitHubAppTitle => 'تطبيق GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'يتصرف التطبيق الخاص بمساحة العمل نيابةً عن مستودعاتها ويسجّل دخول أعضائها. ولا يعود أبداً إلى تطبيق هذا الخادم أو إلى Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'تستخدم مساحة العمل تطبيق GitHub الذي توفره تطبيقات تسجيل الدخول الخاصة بها. ثبّته على الحسابات التي تنتمي إليها مستودعاتك.';

  @override
  String get workspaceGitHubAppActingTitle => 'يعمل نيابةً عن مساحة العمل هذه';

  @override
  String get workspaceGitHubAppActingDescription =>
      'يعلّق بوت التطبيق ويراجع ويستطلع طلبات السحب في مستودعات مساحة العمل هذه.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'تطبيق $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'تسجيلات الدخول والطلبات الخاصة بـ $provider في مساحة العمل هذه تستخدم هذا التطبيق وحده.';
  }

  @override
  String get workspaceGifsTitle => 'صور GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'يستخدم بحث GIF مفتاح Klipy الخاص بمساحة العمل هذه.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'يستخدم بحث GIF مفتاح Klipy الخاص بهذا الخادم.';

  @override
  String get workspaceGifsSourceConnect =>
      'يعمل بحث GIF عبر Control Center Connect.';

  @override
  String get workspaceGifsSourceOff => 'بحث GIF معطّل في مساحة العمل هذه.';

  @override
  String openOnForge(String forge) {
    return 'فتح على $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'عرض أول $count ملف. لا يعرض $forge الباقي.';
  }

  @override
  String get connectForgeToLoadPrs => 'اربط مستضيف كود لتحميل طلبات السحب';

  @override
  String get connectForgeHint =>
      'اربط GitHub أو GitLab أو Bitbucket في الإعدادات ← أنت ← الملف الشخصي';

  @override
  String get addForgeRepoPrompt =>
      'أضف مستودعًا واحدًا على الأقل على GitHub أو GitLab أو Bitbucket لعرض طلبات السحب';

  @override
  String get composePrNoForgeRepo => 'لم يتم اختيار مستودع مستضاف';

  @override
  String get composePrNoForgeRepoHint =>
      'اختر مساحة عمل تحتوي على مستودع على GitHub أو GitLab أو Bitbucket لفتح طلب سحب.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'اربط $forge لفتح طلب سحب في هذا المستودع';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'انتهت صلاحية تسجيل دخولك إلى $provider باسم $account. سجّل الدخول مجددًا.';
  }

  @override
  String get connectionPaused =>
      'متوقف مؤقتًا: تغيّرت خدمة تسجيل الدخول في مساحة العمل هذه';

  @override
  String connectionUnreachable(String provider) {
    return 'يتعذر الوصول إلى $provider الآن. جارٍ إعادة المحاولة.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'يُحتفظ بتسجيل دخولك وسيعمل مجددًا عند عودة الخدمة. يمكن لمسؤول مساحة العمل التحقق من إعداد تسجيل الدخول في التكاملات.';

  @override
  String get signInErrorAttemptUnknown =>
      'أُعيد تشغيل الخادم. ابدأ تسجيل الدخول من جديد.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'تسجيل الدخول عبر $provider غير مُعدّ لمساحة العمل هذه.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'تسجيل الدخول عبر $provider مُعدّ بشكل خاطئ: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'تستخدم مساحة العمل هذه تطبيقاتها الخاصة، لكن ليس لديها تطبيق $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'لا يستطيع هذا الإصدار التحقق من Control Center Connect، لذا تسجيل الدخول عبر $provider متوقف.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'غيّرت خدمة تسجيل الدخول في مساحة العمل هذه هويتها. يجب أن يؤكدها مسؤول.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'يتعذر الوصول إلى خدمة تسجيل الدخول في مساحة العمل هذه الآن.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'عنوان خدمة تسجيل الدخول في مساحة العمل هذه مفقود أو غير صالح.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'ثبّت مشغّل الخادم خدمة تسجيل الدخول، لذا لا يُطبَّق اختيار مساحة العمل هذه.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'لا توفّر خدمة تسجيل الدخول في مساحة العمل هذه $provider.';
  }

  @override
  String get signInOpenIntegrations => 'فتح التكاملات';

  @override
  String get signInOpenServerSettings => 'فتح إعدادات تسجيل الدخول';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'يعمل هذا باسمك على $provider، ولم تُضف رمزًا بعد. أضف رمزًا ثم حاول مجددًا.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'قطع الاتصال بـ $provider؟';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'ستحتاج إلى ربط $provider مجددًا للعمل على مستودعاته.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'سيؤدي هذا إلى قطع الاتصال بـ $provider في مساحة العمل هذه فقط. تحتفظ مساحات العمل الأخرى باتصالها الخاص.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'سيؤدي هذا إلى قطع الاتصال بـ $provider في كل مساحة عمل تشارك هذا الاتصال.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return 'تم قطع الاتصال بـ $provider من مساحة العمل هذه';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return 'تم قطع الاتصال بـ $provider من كل مساحات العمل';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'ثبّت GitHub App على $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'لا تستطيع الأتمتة الوصول إلى $repos حتى يُثبَّت التطبيق هناك.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'أضف $repos إلى مستودعات GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'التطبيق مثبّت على هذا الحساب لكنه لا يرى هذه المستودعات بعد.';

  @override
  String get repoAccessChooseRepos => 'اختيار المستودعات';

  @override
  String get repoAccessSuspendedTitle => 'تم تعليق تثبيت GitHub App';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'الأتمتة لـ $repos متوقفة مؤقتًا حتى يستأنف أحد مالكي الحساب التثبيت على GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'الأتمتة متوقفة مؤقتًا';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'لم يعد الشخص المسؤول عن أتمتة مساحة العمل هذه يرى $repos، لذا لا يعمل شيء هناك باسمه.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'الشخص المسؤول عن أتمتة مساحة العمل هذه لم يسجّل الدخول إلى منصة الاستضافة، لذا تنتظر الأتمتة لـ $repos حتى يسجّل الدخول.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'تعذر التحقق من الوصول إلى $repos. جارٍ إعادة المحاولة.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'اطلب من $admins إصلاح ذلك.';
  }

  @override
  String get repoAccessAskAnAdmin => 'اطلب من مسؤول مساحة العمل إصلاح ذلك.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'سجّل الدخول إلى $forge لرؤية طلبات السحب من مستودعات إضافية: $count',
      one: 'سجّل الدخول إلى $forge لرؤية طلبات السحب من مستودع إضافي واحد',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مستودعات مخفية لأن حسابك على $forge لا يراها: $count',
      one: 'مستودع واحد مخفي لأن حسابك على $forge لا يراه',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مستودعات مخفية ليس لديك وصول إليها في مساحة العمل هذه: $count',
      one: 'مستودع واحد مخفي لأنه ليس لديك وصول إليه في مساحة العمل هذه',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'جارٍ التحقق من وصولك إلى مستودعات إضافية: $count…',
      one: 'جارٍ التحقق من وصولك إلى مستودع إضافي واحد…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'تم الربط، لكن الأتمتة لا تصل إلى كل شيء بعد';

  @override
  String get githubInstallOnAnotherOrganization => 'التثبيت على مؤسسة أخرى';

  @override
  String get forgeTokenEmailLabel => 'البريد الإلكتروني لحساب Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'أدخل عنوان البريد الإلكتروني لحسابك على Atlassian.';

  @override
  String get forgeTokenApiTokenLabel => 'رمز API';

  @override
  String get forgeTokenBitbucketHint =>
      'تعمل رموز API الخاصة بـ Bitbucket مع البريد الإلكتروني لحساب Atlassian الذي أنشأها.';

  @override
  String get automationTokensTitle => 'رموز الأتمتة';

  @override
  String get automationTokensRepoHint =>
      'يستخدم العمل في الخلفية على GitLab وBitbucket، مثل تحديثات طلبات السحب وتعليقات مراجعة الذكاء الاصطناعي وطلبات الدمج التي لم يطلبها أحد، رمز وصول خاصًا ببوت، وليس رمز شخص أبدًا. الرمز الخاص بالمستودع يتقدم على رمز مساحة العمل.';

  @override
  String get automationTokensWorkspaceHint =>
      'يُستخدم لكل مستودع GitLab أو Bitbucket في مساحة العمل هذه ليس له رمز أتمتة خاص به. يظهر العمل في الخلفية هناك باسم بوت هذا الرمز.';

  @override
  String get automationTokenNone => 'لا يوجد رمز. الأتمتة متوقفة مؤقتًا هنا.';

  @override
  String get automationTokenFromWorkspace => 'يستخدم رمز مساحة العمل';

  @override
  String automationTokenActsAs(String name) {
    return 'يعمل باسم $name';
  }

  @override
  String get automationTokenStored => 'تمت إضافة رمز الوصول';

  @override
  String get automationTokenRejected => 'رفضت المنصة هذا الرمز. استبدله.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'رمز أتمتة $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'الصق رمز وصول لمشروع أو مجموعة. يحتاج إلى read_api وread_repository؛ وأضف api وwrite_repository للتعليقات وطلبات الدمج وعمليات الدفع. يعرض GitLab عمله باسم بوت الرمز.';

  @override
  String get automationTokenBitbucketHint =>
      'الصق رمز وصول لمستودع أو مشروع أو مساحة عمل مع صلاحية قراءة المستودع، وصلاحية كتابة طلبات السحب للتعليقات وطلبات السحب. رمز API الخاص بك يوضع ضمن أنت ← الملف الشخصي، وليس هنا.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'تم حفظ الرمز، لكنه لا يستطيع قراءة $repos. تبقى الأتمتة هناك متوقفة مؤقتًا.';
  }

  @override
  String get automationTokenRemoveTitle => 'هل تريد إزالة رمز الأتمتة؟';

  @override
  String get automationTokenRemoveBody =>
      'تتوقف الأتمتة التي تعتمد على هذا الرمز مؤقتًا حتى تُضاف رمز آخر.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'كل مستودع $forge ليس له رمز خاص به';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'لا يوجد رمز أتمتة يستطيع قراءة $repos، لذا فالعمل في الخلفية هناك متوقف مؤقتًا.';
  }

  @override
  String get settingsCommitsDescription =>
      'تحمل الإيداعات الناتجة عن العمل الذي تبدؤه اسمك. اختر من يُنسب إليه العمل أيضًا، وهل تعرض منصات الاستضافة إيداعاتك كموثّقة.';

  @override
  String get settingsCommitAuthorshipSection => 'التأليف';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'العمل الذي تبدؤه';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'أنت المؤلف والمُودِع، بالبريد الذي تحقّقت منه منصة الاستضافة لتسجيل دخولك. يشمل ذلك المحادثات مع الوكلاء، والخطوط التي تبدؤها، والإيداعات التي تجريها في المحرر.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'عمليات التشغيل الآلية';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'تُودَع عمليات التشغيل التي تبدؤها جدولة أو webhook باسم الروبوت، ولا تُوقَّع أبدًا.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'إلى أن تسجّل الدخول إلى منصة استضافة في مساحة عمل، تُودَع عملياتك هناك باسم الروبوت.';

  @override
  String get settingsCoauthorCreditTitle =>
      'نسب الفضل إلى Control Center كمؤلف مشارك';

  @override
  String get settingsCoauthorCreditDescription =>
      'تذكر إيداعاتك Control Center (@usectrl) كمؤلف مشارك، وتذكرك عمليات التشغيل الآلية التي فعّلتها. عند الإيقاف لا يُضاف أي من السطرين.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'يتجاوز إعداد مساحة العمل هذه خيارك الشخصي. يبقى تفضيلك محفوظًا لكنه لا يُطبَّق هنا.';

  @override
  String get settingsCoauthorCreditLoading =>
      'جارٍ تحميل إعدادات إسناد الإيداعات…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'نسب الفضل كمؤلف مشارك';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'هل تحمل الإيداعات أسطر المؤلف المشارك: Control Center في إيداعات العضو الخاصة، والأعضاء الذين فعّلوا عملية تشغيل آلية في إيداعاتها. يتجاوز الاختيار هنا تفضيل كل عضو.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit => 'استخدام تفضيل كل عضو';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'أضِف نسب المؤلف المشارك دائمًا';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'لا تُضِف نسب المؤلف المشارك أبدًا';

  @override
  String get settingsCommitSigningSection => 'إيداعات موثّقة';

  @override
  String get settingsCommitSigningStatusOn => 'التوقيع مفعّل';

  @override
  String get settingsCommitSigningStatusOff => 'غير موقَّع';

  @override
  String get settingsCommitSigningIntro =>
      'يمكن لهذا الخادم توقيع إيداعاتك بمفتاح خاص بك، فتعرضها GitHub وGitLab كموثّقة. لا يُوقَّع شيء حتى تنشئ المفتاح.';

  @override
  String get settingsCommitSigningCreate => 'إنشاء مفتاح التوقيع';

  @override
  String get settingsCommitSigningCreated =>
      'تم إنشاء مفتاح التوقيع. أضِفه إلى حسابك لدى منصة الاستضافة.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'المفتاح العام';

  @override
  String get settingsCommitSigningKeyCopied => 'تم نسخ المفتاح العام';

  @override
  String get settingsCommitSigningFingerprintLabel => 'البصمة';

  @override
  String get settingsCommitSigningCreatedLabel => 'تاريخ الإنشاء';

  @override
  String get settingsCommitSigningAddTitle =>
      'أضِفه إلى حسابك لدى منصة الاستضافة';

  @override
  String get settingsCommitSigningAddDescription =>
      'لا يظهر الإيداع موثّقًا إلا إذا كنت أيضًا مسجّل الدخول إلى تلك المنصة في مساحة العمل، فتؤكّد المنصة بريدك الإلكتروني.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. اضبط Key type على Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. اضبط Usage type على Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'لا تُوقَّع الإيداعات على Bitbucket. لا تُضِف هذا المفتاح إلى حسابك على Bitbucket: مفتاح SSH هناك يعمل أيضًا كتسجيل دخول.';

  @override
  String get settingsCommitSigningUnsupported => 'غير مدعوم';

  @override
  String get settingsCommitSigningTrustTitle => 'ما الذي تأتمن عليه';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'لا يغادر المفتاح الخاص هذا الخادم أبدًا.';

  @override
  String get settingsCommitSigningTrustControl =>
      'من يتحكم في هذا الخادم يستطيع توقيع الإيداعات باسمك ما دام المفتاح موجودًا في حسابك لدى منصة الاستضافة.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'على GitHub، تبقى الإيداعات المعروضة موثّقة بعد حذف المفتاح.';

  @override
  String get settingsCommitSigningDelete => 'حذف المفتاح';

  @override
  String get settingsCommitSigningDeleteTitle => 'حذف مفتاح التوقيع الخاص بك؟';

  @override
  String get settingsCommitSigningDeleteBody =>
      'ستصبح إيداعاتك غير موقّعة من الآن. يبقى المفتاح في حساباتك لدى منصات الاستضافة حتى تحذفه هناك.';

  @override
  String get settingsCommitSigningDeleted => 'تم حذف مفتاح التوقيع';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'تعذّر تحميل مفتاح التوقيع الخاص بك: $error';
  }

  @override
  String get accountProfileTitle => 'الملف الشخصي';

  @override
  String get accountProfileDescription =>
      'من أنت في كل مساحة عمل، وحساباتك الخاصة لاستضافة الكود والتذاكر والتقويم والدردشة.';

  @override
  String get accountSectionTitle => 'الحساب';

  @override
  String get accountSectionDescription =>
      'يتبعك اسم المستخدم واسمك إلى كل مساحة عمل. يمكن لمساحة العمل أن تعرض اسمًا أو بريدًا مختلفًا: اضبط ذلك من مساحة العمل ← الملف الشخصي والهوية.';

  @override
  String accountLoadFailed(String error) {
    return 'تعذّر تحميل ملفك الشخصي: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'الاسم الذي يراه الناس على رسائلك ومراجعاتك.';

  @override
  String get accountDisplayNameRequired => 'أدخل اسمًا للعرض.';

  @override
  String get accountFieldCannotBeCleared =>
      'يمكن تغيير هذا الحقل، لكن لا يمكن حذفه.';

  @override
  String get accountAvatarLabel => 'الصورة';

  @override
  String get accountAvatarHint => 'رابط إلى صورة مربعة، يبدأ بـ https://.';

  @override
  String get accountAvatarInvalid => 'استخدم رابطًا يبدأ بـ https://.';

  @override
  String get usernameLabel => 'اسم المستخدم';

  @override
  String get usernameRule =>
      'من 2 إلى 32 حرفًا إنجليزيًا صغيرًا أو أرقامًا أو نقاطًا أو شرطات أو شرطات سفلية. يذكرك الناس به.';

  @override
  String get usernameAvailable => 'متاح.';

  @override
  String usernameAvailableAs(String username) {
    return 'متاح. سيُحفظ باسم $username.';
  }

  @override
  String get usernameInvalid =>
      'استخدم من 2 إلى 32 حرفًا إنجليزيًا صغيرًا أو أرقامًا أو “.” أو “_” أو “-”، على أن يبدأ الاسم وينتهي بحرف أو رقم.';

  @override
  String get usernameReserved => 'اسم المستخدم هذا محجوز.';

  @override
  String get usernameTaken => 'اسم المستخدم هذا مستخدم.';

  @override
  String get usernameCheckFailed =>
      'تعذّر التحقق من هذا الاسم الآن. يمكنك الحفظ على أي حال، والخادم هو من يقرر.';

  @override
  String get linkedAccountsTitle => 'الحسابات المرتبطة';

  @override
  String get linkedAccountsIdentityProvider => 'مزوّد الهوية';

  @override
  String get linkedAccountStatusNeedsSignIn => 'يحتاج إلى تسجيل دخول';

  @override
  String get linkedAccountStatusPaused => 'متوقف مؤقتًا';

  @override
  String get linkedAccountStatusUnreachable => 'غير متاح';

  @override
  String get ssoIdentityDescription =>
      'مزوّد الهوية الذي تسجّل دخول حسابك من خلاله. يديره مشغّل هذا الخادم.';

  @override
  String get settingsAccountsDescription =>
      'الحسابات التي تربطها لنفسك. يتصرف Control Center بالنيابة عنك من خلالها، وتغييرها يؤثر فيك وحدك.';

  @override
  String get accountReachServer => 'يُستخدم في كل مساحات العمل على هذا الخادم.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'يُستخدم في $workspace فقط.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'يُستخدم GitHub في $workspace فقط، لأن لهذه المساحة تطبيقات تسجيل دخول خاصة بها. ويُستخدم GitLab وBitbucket في كل مساحات العمل على هذا الخادم.';
  }

  @override
  String get yourAccountLabel => 'حسابك';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'حسابك: $status. يفتح أنت ← الملف الشخصي.';
  }

  @override
  String get yourForgeAccountNone => 'لا يوجد حساب استضافة كود مرتبط';

  @override
  String yourAccountNotConnected(String provider) {
    return 'لا يوجد حساب $provider مرتبط';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'لا يوجد حساب $provider مرتبط';
  }

  @override
  String get demoUnavailableAccount =>
      'أنت ضيف مؤقت في العرض التجريبي، ولا يوجد حساب لتغييره: لا اسم مستخدم ولا ملف شخصي ولا حسابات مرتبطة.';

  @override
  String get onboardingStepYou => 'أنت';

  @override
  String get onboardingYouTitle => 'اختر اسم المستخدم الخاص بك';

  @override
  String get onboardingYouSubtitle =>
      'اسم المستخدم هو الطريقة التي يذكرك بها الناس، وبه يُنسب عملك إليك. يمكنك تغييره واسم العرض لاحقًا من الإعدادات ← أنت ← الملف الشخصي.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'سمِّ مساحة عملك الأولى: مشروع أو فريق أو مبادرة. يمكنك إضافة شعار الآن وربط المستودعات لاحقًا من الإعدادات → مساحة العمل → المستودعات.';

  @override
  String get onboardingSandboxSubtitle =>
      'تعمل الوكلاء داخل بيئة العزل، لذلك لا يمكنها الوصول إلى بقية جهازك. يمكنك تخطي هذه الخطوة الآن وتفعيلها لاحقًا من الإعدادات → الخادم → البيئة المعزولة.';

  @override
  String get onboardingVoiceSubtitle =>
      'اختر نموذج تحويل الكلام إلى نص وثبّته لإملاء الرسائل في محرِّر الرسائل. يُعد Parakeet TDT v3 النموذج الموصى به، وهو سريع ويدعم عدة لغات، ويعمل على خادمك. يمكنك تخطي هذه الخطوة وتفعيلها لاحقًا من الإعدادات → الخادم → نماذج الصوت والاجتماعات.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'حساب $provider هذا مرتبط بالفعل بشخص آخر على هذا الخادم. سجّل الدخول بحساب $provider مختلف.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'تنتهي صلاحية الرمز في $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'انتهت صلاحية الرمز في $date. الصق رمزًا جديدًا لمواصلة العمل.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'تعذّر الوصول إلى $forge للتحقق من هذا الرمز. حاول مرة أخرى بعد قليل.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge لا يقبل هذا الرمز. تحقّق من أنك نسخته كاملًا وأنه لم يُلغَ.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'هذا ليس رمز وصول شخصيًا. الصق رمز وصول شخصيًا من حسابك الخاص على $forge، لا رمز مشروع أو مجموعة أو مساحة عمل أو روبوت.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'ينقص هذا الرمز نطاق $scope الذي تحتاجه المراجعة والتعليق. أنشئ رمزًا يتضمنه.';
  }

  @override
  String get personTokenExpired =>
      'انتهت صلاحية هذا الرمز. أنشئ رمزًا جديدًا والصقه هنا.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'يمكن للوكلاء الذين تبدؤهم أن تُوقَّع إيداعاتهم باسمك، في أي مستودع يعملون فيه. يوقف حذف المفتاح هنا ذلك فورًا: لا تُوقّع العمليات الجارية أي شيء بعد ذلك.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'لم يُغيَّر المفتاح ولم يتغيّر شيء: $error حاول مرة أخرى.';
  }

  @override
  String get noWorkspaceInviteTitle => 'لست في مساحة عمل بعد';

  @override
  String get noWorkspaceInviteBody =>
      'يجب أن يدعوك مسؤول مساحة عمل، أو يمكن لمالك الخادم إنشاء مساحة عمل لك. ستُفتح هنا فور إضافتك.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'مسجّل الدخول باسم $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'تحقّق مرة أخرى';

  @override
  String get noWorkspaceSignOut => 'تسجيل الخروج';

  @override
  String get workspaceCreateOwnerOnly =>
      'يمكن لمالك الخادم وحده إنشاء مساحات العمل. اطلب منه إنشاء واحدة، أو اطلب من مسؤول مساحة عمل أن يدعوك.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo ليس في أي من مساحات عملك، ولست في مساحة عمل لإضافته إليها. اطلب من مسؤول مساحة عمل أن يدعوك.';
  }

  @override
  String get serverOwnerOnly => 'يمكن لمالك الخادم وحده تنفيذ هذا';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'يعمل المحرر الكامل على جهاز الخادم نفسه، لذا لا يمكن فتحه إلا لمالك الخادم. يمكنك مع ذلك فتح الملفات وتحريرها من المستكشف.';

  @override
  String get terminalSandboxedBadge => 'معزول';

  @override
  String get terminalSandboxedHint =>
      'يعمل داخل حاوية معزولة ضمن مجلدات مساحة العمل هذه، لذلك لا تتوفر هنا بعض أدوات المضيف والمسارات.';

  @override
  String get terminalHostShellOwnerOnly =>
      'تعمل شيفرة المضيف على الخادم دون حاوية معزولة، لذا لا يمكن فتحها إلا لمالك الخادم. تعمل الطرفية العادية داخل الحاوية المعزولة.';

  @override
  String get terminalOutsideWorkspace =>
      'لا يمكن فتح الطرفية إلا داخل مجلدات مساحة العمل هذه.';

  @override
  String get environmentHostOwnerOnly =>
      'يمكن لمالك الخادم وحده حفظ بيئة تعمل على مضيف الخادم أو اعتمادها. يمكن لمسؤول مساحة العمل استخدام بيئة تعمل داخل Rig.';

  @override
  String get settingsCommitsNoHooks =>
      'الإيداعات التي تجريها في محرر التطبيق لا تشغّل أي Git hooks من المستودع، كما في git commit --no-verify: يشغّل الخادم Git على مضيفه الخاص، في شجرة قد تغيّرها الوكلاء وطلبات السحب.';

  @override
  String get mcpTokenDescription =>
      'يرسل عملاء MCP هذا الرمز مع كل طلب، في ترويسة Authorization: Bearer. ينشئه الخادم عند أول تشغيل؛ يمكنك تدويره لكن لا يمكن حذفه.';

  @override
  String get mcpShowToken => 'إظهار الرمز';

  @override
  String get mcpHideToken => 'إخفاء الرمز';

  @override
  String get mcpRotateToken => 'تدوير الرمز';

  @override
  String get mcpRotateTokenTitle => 'تدوير رمز MCP؟';

  @override
  String get mcpRotateTokenBody =>
      'ينتقل الخادم إلى رمز جديد فورًا. يُرفض كل عميل MCP ما زال يستخدم الرمز الحالي حتى تعطيه الرمز الجديد.';

  @override
  String get mcpTokenRotated => 'تم تدوير الرمز. أعطِ عملاء MCP الرمز الجديد.';

  @override
  String get mcpOwnerOnlyTitle => 'نقطة نهاية MCP مخصصة لمالك الخادم';

  @override
  String get mcpOwnerOnlyBody =>
      'يفتح الرمز كل أداة على هذا الخادم، لذا لا يراه أو يدوّره أو يشغّل نقطة النهاية أو يوقفها إلا مالك الخادم.';

  @override
  String get activityRotatedMcpToken => 'دوّر رمز MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'تعذّر على Connect إيقاف المفتاح القديم';

  @override
  String get connectRotateKeyForceBody =>
      'لم يتغيّر شيء. إذا دوّرت المفتاح على أي حال، يحصل هذا الخادم على مفتاحه الجديد، لكن الهوية القديمة تبقى صالحة لدى Connect حتى تنتهي صلاحية عمليات تسجيل دخولها.';

  @override
  String get connectRotateKeyAnyway => 'التدوير على أي حال';

  @override
  String get settingsAuditLog => 'سجل التدقيق';

  @override
  String get settingsAuditLogDescription =>
      'من غيّر ماذا، وأين، وكيف انتهى الأمر، عبر الخادم وكل مساحة عمل تديرها. تسجّل عمليات الخادم أسماء المعاملات فقط، لا قيمها.';

  @override
  String get auditLogNoAccessTitle => 'للمشرفين فقط';

  @override
  String get auditLogNoAccess =>
      'يغطي سجل التدقيق الخادم ومساحات العمل التي تديرها. أنت لا تدير أي مساحة عمل، لذلك لا يوجد ما يمكن عرضه.';

  @override
  String get auditLogSourceServer => 'الخادم';

  @override
  String get auditLogSourceWorkspace => 'مساحة عمل';

  @override
  String get auditLogAddFilter => 'تصفية';

  @override
  String get auditLogFilterOptionsHint => 'تصفية…';

  @override
  String get auditLogFilterActor => 'المنفّذ';

  @override
  String get auditLogFilterSource => 'مساحة العمل';

  @override
  String get auditLogFilterOutcome => 'النتيجة';

  @override
  String get auditLogFilterTime => 'الوقت';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'نجح';

  @override
  String get auditLogOutcomeDenied => 'مرفوض';

  @override
  String get auditLogOutcomeFailed => 'فشل';

  @override
  String get auditLogTimeAtOrAfter => 'في أو بعد';

  @override
  String get auditLogTimeAfter => 'بعد';

  @override
  String get auditLogTimeBefore => 'قبل';

  @override
  String get auditLogTimeAtOrBefore => 'في أو قبل';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'الوقت $operator $time';
  }

  @override
  String get auditLogTimePresetHour => 'قبل ساعة';

  @override
  String get auditLogTimePresetDay => 'قبل 24 ساعة';

  @override
  String get auditLogTimePresetWeek => 'قبل 7 أيام';

  @override
  String get auditLogTimePresetMonth => 'قبل 30 يومًا';

  @override
  String get auditLogTimeExact => 'وقت محدد';

  @override
  String get auditLogTimeInvalid => 'استخدم YYYY-MM-DD، ويمكن إضافة HH:MM';

  @override
  String get auditLogTimeAdd => 'إضافة';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo يشير الآن إلى مستودع مختلف';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'يشير هذا المسار الآن إلى مستودع مختلف على $forge. أعِد ربطه لمواصلة استخدامه.';
  }

  @override
  String get repoRelink => 'إعادة الربط';

  @override
  String repoRelinked(String repo) {
    return 'تمت إعادة ربط $repo.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'يشير هذا المسار الآن إلى مستودع مختلف. يجب أن يعيد مسؤول مساحة العمل ربطه قبل استخدامه.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'حسابك على $forge لا يستطيع قراءة هذا المستودع.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'تعذّر التحقق من صلاحية وصولك إلى $forge. حاول مرة أخرى.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'حسابك لدى منصة الاستضافة لا يستطيع قراءة هذا المستودع.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'تعذّر التحقق من صلاحية وصولك إلى منصة الاستضافة. حاول مرة أخرى.';

  @override
  String get repoPathHostPath =>
      'يمكن لمالك الخادم وحده ربط مجلد خارج تخزين مساحة العمل.';

  @override
  String get repoPathMissing => 'لا يوجد شيء في هذا المسار على الخادم.';

  @override
  String get repoPathDataDir =>
      'لا يمكن أن يشير المستودع إلى داخل مجلد بيانات الخادم.';

  @override
  String get repoPathWorkspaceRoot =>
      'لا يمكن أن يكون المستودع هو مجلد مساحة العمل نفسه.';

  @override
  String get repoPathOriginMismatch => 'أصل هذا المجلد مستودع مختلف.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'تم الحفظ. يجب أن يسجّلوا الدخول إلى $forge قبل أن يتمكنوا من فتح هذا المستودع.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'تم الحفظ. حساب $forge الخاص بهم لا يستطيع قراءة هذا المستودع بعد، لذا يبقى مخفيًا عنهم.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'تم الحفظ. تعذّر التحقق الآن من صلاحية وصولهم إلى $forge.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo غير مربوط بأي من مساحات عملك. اطلب من مالك الخادم إضافته.';
  }

  @override
  String get reposEmptyAskOwner =>
      'يضيف مالك الخادم المستودعات من مجلدات الخادم.';

  @override
  String get accountEmailUnconfirmedHint =>
      'أنت وحدك من أدخل هذا العنوان. لن يطابقه تسجيل الدخول الموحّد حتى يؤكده مالك الخادم.';

  @override
  String get settingsServerPeople => 'الأشخاص';

  @override
  String get settingsServerPeopleDescription =>
      'كل من لديه حساب على هذا الخادم، وهل بريده الإلكتروني مؤكَّد.';

  @override
  String get serverPeopleLabel => 'الحسابات';

  @override
  String get serverPeopleOwnerOnly =>
      'يمكن لمالك الخادم وحده رؤية حسابات الجميع وتأكيد عناوين البريد الإلكتروني.';

  @override
  String get serverPeopleEmailNotConfirmed => 'البريد الإلكتروني غير مؤكَّد';

  @override
  String get serverPeopleConfirmEmail => 'تأكيد البريد الإلكتروني';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'هل تؤكد أن $email يخص $name؟ سيطابق تسجيل الدخول الموحّد هذا العنوان مع حسابه.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'تم تأكيد $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'يحتاج الوكلاء إلى حاوية معزولة على هذا الخادم';

  @override
  String get runSandboxUnavailable =>
      'لا توجد حاوية معزولة على هذا الخادم، لذا لا يمكن إلا لمالكه تشغيل الوكلاء هنا. يمكن للمالك تثبيت الحاوية المعزولة، أو إيقاف العزل للجميع.';

  @override
  String get repoPathIssueHostPath =>
      'هذا المجلد خارج تخزين مساحة العمل. أكِّد أن هذا الخادم مسموح له باستخدامه.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'هذا المجلد خارج تخزين مساحة العمل. لا يمكن إلا لمالك الخادم تأكيده.';

  @override
  String get repoPathIssueMissing =>
      'لم يعد هناك شيء في هذا المسار على الخادم. أزِل هذا المستودع وأضِفه مرة أخرى من مجلده الحالي.';

  @override
  String get repoPathIssueUnusable =>
      'لا يمكن استخدام هذا المجلد كمستودع. أزِله وأضِف المستودع من مجلد آخر.';

  @override
  String get repoPathConfirm => 'تأكيد';

  @override
  String get repoPathConfirmAll => 'تأكيد الكل';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجلدًا خارج تخزين مساحة العمل',
      one: 'مجلد واحد خارج تخزين مساحة العمل',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'أكِّد أن هذا الخادم مسموح له باستخدامها. يُعاد التحقق من كل مستودع بصلاحية وصولك.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'سجّل الدخول إلى $provider لرؤية شيفرة هذا المستودع.';
  }

  @override
  String get repoCodeSignIn => 'تسجيل الدخول';

  @override
  String get ideContentSearchFailed => 'تعذّر البحث في الملفات';

  @override
  String get ideWorktreeFileUnavailable =>
      'هذا الملف غير متاح في شجرة العمل هذه.';

  @override
  String get ideChangesLoadFailed => 'تعذّر تحميل التغييرات';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'يشير هذا المسار الآن إلى مستودع مختلف على $forge. يجب أن يعيد مسؤول مساحة العمل ربطه قبل استخدامه.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'يمكن لمالك الخادم وحده استعادة النسخ الاحتياطية. يمكنك مع ذلك تنزيلها.';

  @override
  String get terminalReadOnlyBadge => 'للقراءة فقط';

  @override
  String get terminalReadOnlyHint =>
      'يمكنك مشاهدة هذه الطرفية. الكتابة فيها أو تغيير حجمها أو إيقافها يحتاج إلى صلاحية كتابة في كل مستودع في هذه المحادثة.';

  @override
  String get environmentOperateNeedsWrite =>
      'يمكنك مشاهدة هذه البيئة. بدء تشغيلها أو إيقافها أو إعادة تشغيلها يحتاج إلى صلاحية كتابة في كل مستودع في هذه المحادثة.';

  @override
  String get environmentHostApprovalOwner =>
      'تعمل على هذا الخادم. اعتمدها للسماح ببدء تشغيلها.';

  @override
  String get environmentHostApprovalMember =>
      'تعمل على هذا الخادم. يجب أن يعتمدها مالك الخادم قبل أن تبدأ.';

  @override
  String get environmentHostApprove => 'اعتماد';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'اعتمدها كمسؤول في مساحة العمل: لا تعرض إلا نسخة المسؤول القيم السرية، والاعتماد يحفظها مجددًا.';

  @override
  String get environmentHostUnapproved =>
      'لم يعتمد مالك الخادم هذه البيئة بعد، لذلك لا يمكنها العمل على هذا الخادم.';

  @override
  String get environmentHostUnapprovedOwner =>
      'لم تعتمد هذه البيئة بعد. تعمل على هذا الخادم، لذلك ستبدأ بعد أن تعتمد تعريفها.';

  @override
  String get environmentHostApprovalReview => 'المراجعة والاعتماد';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'سجّل الدخول إلى $provider لفتح هذه المساحة.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'حسابك على $forge لا يستطيع قراءة مستودع تستخدمه هذه المساحة.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'حسابك لدى منصة الاستضافة لا يستطيع قراءة مستودع تستخدمه هذه المساحة.';

  @override
  String get spaceAccessNoGrant =>
      'ليست لديك صلاحية قراءة لمستودع تستخدمه هذه المساحة. يمكن لمسؤول مساحة العمل منحها لك.';

  @override
  String get spaceAccessFailed => 'تعذّر فتح هذه المساحة.';

  @override
  String get contextExplorerRefused => 'تفصيل السياق غير متاح في هذه الجلسة.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'يحتاج المستودع المربوط إلى المالك واسم المستودع معًا.';

  @override
  String get repoCodeNoReadGrant =>
      'ليست لديك صلاحية قراءة لهذا المستودع. يمكن لمسؤول مساحة العمل منحها.';

  @override
  String get repoCodeNoWriteGrant =>
      'يمكنك قراءة هذا المستودع لكن لا يمكنك تغييره. يمكن لمسؤول مساحة العمل منح صلاحية الكتابة.';

  @override
  String get repoCodeNoReviewGrant =>
      'يمكنك قراءة هذا المستودع لكن لا يمكنك مراجعته. يمكن لمسؤول مساحة العمل منح صلاحية المراجعة.';

  @override
  String get rigWatchOnlyBadge => 'للمشاهدة فقط';

  @override
  String get rigWatchOnlyHint =>
      'يمكنك مشاهدة هذا الجهاز. التحكم به أو توجيه منافذه أو لصق المحتوى فيه أو إسقاط الملفات عليه يحتاج إلى صلاحية الكتابة لكل مستودع في هذه المساحة.';

  @override
  String get rigStartNeedsWrite =>
      'بدء تشغيل جهاز هنا يحتاج إلى صلاحية الكتابة لكل مستودع في هذه المساحة. يمكن لمسؤول مساحة العمل منحها.';

  @override
  String get rigViewRefused =>
      'لا يمكنك عرض هذا الجهاز. إنه يتبع مساحةً ليس لديك صلاحية قراءتها.';

  @override
  String get rigPortsWatchOnly =>
      'تغيير هذه المنافذ يحتاج إلى صلاحية الكتابة لكل مستودع في هذه المساحة.';

  @override
  String get rigHolderOnly =>
      'لا يمكن التحكم بهذا الجهاز إلا من الشخص الذي فُتح من أجله. وهو يستخدم تسجيلات الدخول الخاصة به.';

  @override
  String get rigHolderOnlyHint =>
      'يمكنك مشاهدة هذا الجهاز. وهو يستخدم تسجيلات الدخول الخاصة بالشخص الذي فُتح من أجله، لذلك لا يمكن إلا له التحكم به أو توجيه منافذه أو لصق المحتوى فيه أو إسقاط الملفات عليه.';

  @override
  String get refusalStorageBusy =>
      'قاعدة بيانات الخادم مشغولة الآن. حاول مرة أخرى بعد لحظة.';

  @override
  String get refusalStorageFull =>
      'مساحة القرص على الخادم نفدت، لذلك لا يمكن حفظ شيء. يجب على مالك الخادم تحرير بعض المساحة.';

  @override
  String get refusalStorageDamaged =>
      'بيانات مساحة العمل هذه تالفة. يجب على مالك الخادم استعادتها من نسخة احتياطية.';

  @override
  String get refusalStorageReadOnly =>
      'مساحة العمل هذه للقراءة فقط حتى يستعيدها مالك الخادم من نسخة احتياطية، لذلك لا يمكن حفظ التغييرات.';

  @override
  String get refusalStorageNewerSchema =>
      'كُتبت هذه البيانات بإصدار أحدث من الخادم. حدّث الخادم، ثم حاول مرة أخرى.';

  @override
  String get refusalStorageForeignFile =>
      'عثر الخادم على ملف قاعدة بيانات لم يكتبه. يجب على مالك الخادم فحص مجلد البيانات الخاص بالخادم.';

  @override
  String get refusalWorkspaceDeleted => 'حُذفت مساحة العمل هذه.';

  @override
  String get refusalIdempotencyInProgress =>
      'ما زال هذا الطلب قيد المعالجة. انتظر حتى ينتهي، ثم تحقق من النتيجة.';

  @override
  String get refusalImportMissingSource =>
      'لا يوجد ملف على هذا المسار في الخادم. لم يُستبدل شيء.';

  @override
  String get refusalImportDamaged =>
      'هذا الملف تالف، لذلك لا يمكن استعادته. لم يُستبدل شيء.';

  @override
  String get refusalImportChecksumMismatch =>
      'هذا الملف لا يطابق المجموع الاختباري الذي سجلته نسخته الاحتياطية، لذلك ربما تغيّر أو تلف. لم يُستبدل شيء.';

  @override
  String get refusalImportNewerSchema =>
      'كُتب هذا الملف بإصدار أحدث من الخادم. حدّث الخادم لاستعادته. لم يُستبدل شيء.';

  @override
  String get refusalImportForeignFile =>
      'هذا الملف ليس قاعدة بيانات لمساحة عمل. لم يُستبدل شيء.';

  @override
  String get refusalImportSchemaMismatch =>
      'تعذّر تحويل هذا الملف إلى تنسيق هذا الخادم. لم يُستبدل شيء.';

  @override
  String get refusalImportRouteConflict =>
      'يحتوي هذا الملف على روابط تخص مساحة عمل أخرى على هذا الخادم، واستعادته ستنقل هذه الروابط إليه. لم يُستبدل شيء.';

  @override
  String get workspaceReadOnlyBannerTitle => 'مساحة العمل هذه للقراءة فقط';

  @override
  String get workspaceReadOnlyBannerBody =>
      'فشلت بياناتها في فحص السلامة، لذلك لا يمكن حفظ التغييرات. ما زال كل شيء قابلًا للقراءة. يمكن لمالك الخادم استعادتها من نسخة احتياطية.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'فشلت بياناتها في فحص السلامة، لذلك لا يمكن حفظ التغييرات. ما زال كل شيء قابلًا للقراءة. استعدها من نسخة احتياطية لتصبح قابلة للكتابة مرة أخرى.';

  @override
  String get workspaceReadOnlyBannerAction => 'فتح النسخ الاحتياطية';

  @override
  String get serverNoticesLabel => 'يحتاج إلى انتباهك';

  @override
  String get serverNoticeReadOnlyStatus => 'للقراءة فقط';

  @override
  String serverNoticeSince(String time) {
    return 'منذ $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'فشلت قاعدة بياناتها في فحص السلامة، لذلك تبقى للقراءة فقط وترفض كل تغيير. استعدها من نسخة احتياطية من القوائم أدناه؛ وتُحفظ آخر نسخة سليمة إلى أن تفعل ذلك.';

  @override
  String get serverNoticeDetails => 'التفاصيل';

  @override
  String get backupSnapshotUnverified => 'غير متحقق منها';

  @override
  String get backupSnapshotUnverifiedNote =>
      'لا يمكن التحقق من هذه اللقطة. إما أنها لم تكتمل، أو أُخذت قبل أن تسجل اللقطات المجاميع الاختبارية، لذلك لا يمكنها استعادة التثبيت كاملًا. ما تحويه من ملفات مساحات العمل ما زال بالإمكان استعادته ملفًا ملفًا.';

  @override
  String get backupSnapshotLastGoodCopy => 'آخر نسخة سليمة';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'محفوظة لأنها تحتوي على آخر نسخة سليمة لمساحة عمل تالفة. لا يمسّها التنظيف حتى تُستعاد تلك المساحة.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'هذه آخر نسخة سليمة لمساحة عمل تالفة. إن حذفتها فلن يبقى شيء تُستعاد منه تلك المساحة.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُجبت $count صلاحية لمراجعتك. وهي مدرجة في أعلى هذه الصفحة.',
      many: 'حُجبت $count صلاحية لمراجعتك. وهي مدرجة في أعلى هذه الصفحة.',
      few: 'حُجبت $count صلاحيات لمراجعتك. وهي مدرجة في أعلى هذه الصفحة.',
      two: 'حُجبت صلاحيتان لمراجعتك. وهما مدرجتان في أعلى هذه الصفحة.',
      one: 'حُجبت صلاحية واحدة لمراجعتك. وهي مدرجة في أعلى هذه الصفحة.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'محجوبة من النسخ المستعادة';

  @override
  String get importHoldsExplainer =>
      'لا تستطيع النسخة المستعادة أن تمنح أي شيء على هذا الخادم بذاتها. كانت هذه الصلاحيات موجودة فيها: اقبل إحداها لمنحها من جديد، أو ارفضها لحذفها.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'يجوز للوكلاء تنفيذ هذا دون موافقة: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'يجوز للوكلاء تنفيذ هذا بعد موافقة شخص: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'تشغيل الأوامر التي تبدأ بـ $command';
  }

  @override
  String get importHoldScopeWorkspace => 'في كل مكان في مساحة العمل هذه';

  @override
  String importHoldScopeSpace(String space) {
    return 'في المساحة $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'للوكيل $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'يجوز للبيئات المعزولة تشغيل $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return 'يجوز لـ $person تغيير $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return 'يجوز لـ $person مراجعة طلبات السحب في $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return 'يحصل $person على وصول $level إلى $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return 'يحصل $person على دور $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'دعوة مفتوحة للانضمام بدور $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'دعوة مفتوحة للانضمام بدور $role مع صلاحية المراجعة أو الكتابة على $count مستودع',
      many:
          'دعوة مفتوحة للانضمام بدور $role مع صلاحية المراجعة أو الكتابة على $count مستودعًا',
      few:
          'دعوة مفتوحة للانضمام بدور $role مع صلاحية المراجعة أو الكتابة على $count مستودعات',
      two:
          'دعوة مفتوحة للانضمام بدور $role مع صلاحية المراجعة أو الكتابة على مستودعين',
      one:
          'دعوة مفتوحة للانضمام بدور $role مع صلاحية المراجعة أو الكتابة على مستودع واحد',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'صلاحية لا تستطيع هذه النسخة من التطبيق وصفها';

  @override
  String importHoldRestoredAt(String time) {
    return 'استُعيدت $time';
  }

  @override
  String get importHoldAccept => 'قبول';

  @override
  String get importHoldDismiss => 'رفض';

  @override
  String get importHoldAcceptTitle => 'منح هذه الصلاحية؟';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nالقبول يمنح هذه الصلاحية على الخادم فورًا.';
  }

  @override
  String get importHoldAccepted => 'تم منح الصلاحية.';

  @override
  String get importHoldNotApplied =>
      'لم تُمنح أي صلاحية: الشخص أو الشيء الذي كانت من أجله لم يعد موجودًا في مساحة العمل.';

  @override
  String get mcpWorkspaceServers => 'خوادم MCP لمساحة العمل';

  @override
  String get mcpWorkspaceServersDescription =>
      'تحصل كل عملية تشغيل للوكلاء في مساحة العمل هذه على أدوات هذه الخوادم، في Claude Code والأداة المدمجة على حد سواء. يتصل Control Center بكل خادم ويمرر أدواته.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'يمكن لمسؤولي مساحة العمل فقط رؤية خوادم MCP لهذه المساحة وتغييرها.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'خوادم MCP لمساحة العمل غير متاحة على الخادم المتصل.';

  @override
  String get mcpWorkspaceServersEmpty => 'لا توجد خوادم MCP لمساحة العمل بعد';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'أضف خادماً لتمنح كل عملية تشغيل للوكلاء في مساحة العمل هذه أدواته.';

  @override
  String get mcpAddServer => 'إضافة خادم';

  @override
  String get mcpStatusAwaitingApproval => 'بانتظار الموافقة';

  @override
  String get mcpPublicAddressesOnly => 'عناوين عامة فقط';

  @override
  String get mcpApproveServer => 'موافقة';

  @override
  String get mcpApprovalStdioOwner =>
      'يشغّل هذا الخادم أمراً على مضيف الخادم، بصلاحيات مستخدم الخادم. لن يبدأ قبل موافقتك.';

  @override
  String get mcpApprovalStdioMember =>
      'يشغّل هذا الخادم أمراً على مضيف الخادم، لذلك لن يبدأ قبل أن يوافق عليه مالك الخادم.';

  @override
  String get mcpApprovalRemoteOwner =>
      'يستطيع هذا الخادم الوصول إلى العناوين العامة فقط. وافق عليه ليتمكن من الوصول إلى الشبكة الخاصة للمضيف أيضاً، مثل localhost والشبكة المحلية.';

  @override
  String get mcpApprovalRemoteMember =>
      'يستطيع هذا الخادم الوصول إلى العناوين العامة فقط إلى أن يوافق عليه مالك الخادم.';

  @override
  String get mcpServersSettingsSubtitle =>
      'خادم MCP المدمج، وخوادم MCP التي تحصل عمليات تشغيل الوكلاء في هذه المساحة على أدواتها.';

  @override
  String get mcpPersonalServers => 'خوادم MCP الخاصة بك';

  @override
  String get mcpPersonalServersDescription =>
      'لا يراها إلا أنت، ولا تحصل على أدواتها إلا عمليات تشغيل الوكلاء التي تبدؤها في مساحة العمل هذه.';

  @override
  String get mcpPersonalServersUnavailable =>
      'خوادم MCP الخاصة بك غير متاحة على الخادم المتصل.';

  @override
  String get mcpPersonalServersEmpty => 'لا توجد خوادم MCP خاصة بك بعد';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'أضف خادماً لتمنح عمليات التشغيل التي تبدؤها في مساحة العمل هذه أدواته.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'لا يستخدمه إلا التشغيل الذي تبدؤه في مساحة العمل هذه. بصفتك مالك الخادم، الحفظ يوافق عليه.';

  @override
  String get mcpServerEditorPersonalMember =>
      'لا يستخدمه إلا التشغيل الذي تبدؤه في مساحة العمل هذه. يستطيع الوصول إلى العناوين العامة فقط.';

  @override
  String get mcpServerSignInNeeded => 'سجّل الدخول لاستخدام أدوات هذا الخادم.';

  @override
  String get mcpServerSignIn => 'تسجيل الدخول';

  @override
  String mcpServerSignInTitle(String name) {
    return 'تسجيل الدخول إلى $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تبقّت $count محاولة.',
      many: 'تبقّت $count محاولة.',
      few: 'تبقّت $count محاولات.',
      two: 'تبقّت محاولتان.',
      one: 'تبقّت محاولة واحدة.',
      zero: 'لم تبقَ أي محاولات.',
    );
    return 'هذا ليس الرمز الذي عرضه متصفحك. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'انتهت المهلة، أو رُفض الطلب، أو أدخلت رموزاً خاطئة أكثر من اللازم. ابدأ من جديد للحصول على صفحة تسجيل دخول جديدة.';

  @override
  String get mcpServerSignInStartAgain => 'ابدأ من جديد';

  @override
  String mcpServerSignedIn(String name) {
    return 'تم تسجيل الدخول إلى $name.';
  }

  @override
  String get mcpRemoveServer => 'إزالة الخادم';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'هل تريد إزالة $name؟';
  }

  @override
  String get mcpRemoveServerBody =>
      'تفقد عمليات تشغيل الوكلاء أدوات هذا الخادم، وتُحذف قيم أسراره المخزّنة.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'تشغيل $name أو إيقافه';
  }

  @override
  String get mcpServerEditorAddTitle => 'إضافة خادم MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'تعديل $name';
  }

  @override
  String get mcpServerNameHelper =>
      'حروف وأرقام وشرطات وشرطات سفلية. يرى الوكلاء أدواته بهذا الاسم.';

  @override
  String get mcpServerNameInvalid =>
      'استخدم حتى 24 حرفاً أو رقماً أو شرطة أو شرطة سفلية، تبدأ بحرف أو رقم.';

  @override
  String get mcpServerNameTaken => 'يوجد خادم آخر هنا بهذا الاسم بالفعل.';

  @override
  String get mcpServerTransportLabel => 'النقل';

  @override
  String get mcpServerTransportStdio => 'أمر';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'الأمر';

  @override
  String get mcpServerCommandRequired => 'أدخل الأمر المراد تشغيله.';

  @override
  String get mcpServerArgsLabel => 'الوسائط';

  @override
  String get mcpServerArgsHelper => 'وسيط واحد في كل سطر.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'أدخل عنوان http أو https بدون اسم مستخدم أو كلمة مرور أو #fragment.';

  @override
  String get mcpServerEnvLabel => 'متغيرات البيئة';

  @override
  String get mcpServerHeadersLabel => 'الترويسات';

  @override
  String get mcpServerOauthClientTitle => 'عميل OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'لخادم يسمح بتسجيل الدخول لتطبيق مسجَّل لديه مسبقًا فقط. اتركه فارغًا وسيسجّل Control Center نفسه.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'تم تخزين سر. أدخل سرًا جديدًا لاستبداله.';

  @override
  String get mcpServerOauthClientInvalid =>
      'أدخل معرّف عميل بلا مسافات. يتطلب سر العميل معرّف عميل.';

  @override
  String get mcpServerRegistrationRefused =>
      'لا يسمح هذا الخادم بتسجيل الدخول إلا لتطبيقات مسجَّلة لديه مسبقًا. عدّل الخادم وأدخل معرّف عميل OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'تُخزَّن القيم كأسرار ولا تُعرض مرة أخرى.';

  @override
  String get mcpServerHeadersExample =>
      'مثال: ترويسة Authorization برمز bearer.';

  @override
  String get mcpServerEnvAdd => 'إضافة متغير';

  @override
  String get mcpServerHeaderAdd => 'إضافة ترويسة';

  @override
  String get mcpServerSecretValueHint => 'القيمة';

  @override
  String get mcpServerSecretNewValueHint => 'قيمة جديدة';

  @override
  String get mcpServerSecretReplace => 'استبدال القيمة';

  @override
  String get mcpServerSecretUndo => 'تراجع';

  @override
  String get mcpServerSecretRemovedOnSave => 'سيُحذف عند الحفظ';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name ليس اسم متغير صالحاً. استخدم حروفاً وأرقاماً وشرطات سفلية، ولا يبدأ برقم.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return 'لا يمكن تعيين $name. استخدم اسم ترويسة صالحاً لا يديره الاتصال بنفسه.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'تغيير النقل يحذف القيم المخزّنة.';

  @override
  String get mcpServerEnabledDescription =>
      'عند الإيقاف، لا يبدأ الخادم ولا يرى الوكلاء أدواته.';

  @override
  String get mcpServerEditorStdioMember =>
      'يعمل على مضيف الخادم، لذلك لن يبدأ قبل أن يوافق عليه مالك الخادم. تغيير طريقة تشغيله يطلب الموافقة مجدداً.';

  @override
  String get mcpServerEditorRemoteMember =>
      'يستطيع الوصول إلى العناوين العامة فقط إلى أن يوافق عليه مالك الخادم. تغيير طريقة اتصاله يطلب الموافقة مجدداً.';

  @override
  String get mcpServerEditorStdioOwner =>
      'يعمل على مضيف الخادم بصلاحيات مستخدم الخادم. الحفظ يوافق عليه.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'الحفظ يوافق على وصوله إلى الشبكة الخاصة للمضيف أيضاً.';

  @override
  String get mcpServerRefusedInvalid =>
      'تعذّر على Control Center حفظ هذا الخادم. تحقق من إعداداته وحاول مرة أخرى.';

  @override
  String get mcpServerNotFound =>
      'لم يعد هذا الخادم موجوداً. ربما أزاله شخص ما.';

  @override
  String get scriptToolCalls => 'استدعاءات الأدوات';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count استدعاء',
      many: '$count استدعاءً',
      few: '$count استدعاءات',
      two: 'استدعاءان',
      one: 'استدعاء واحد',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count قيد التشغيل';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count ناجح';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count فشل';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count مرفوض';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count أُلغي';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count في قائمة الانتظار';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count تم تخطيه';
  }

  @override
  String get scriptStepQueued => 'في قائمة الانتظار';

  @override
  String get scriptStepSkipped => 'تم تخطيه';

  @override
  String get scriptGroupLoop => 'حلقة';

  @override
  String get scriptGroupEach => 'لكل عنصر';

  @override
  String get scriptGroupParallel => 'بالتوازي';

  @override
  String get scriptGroupFunction => 'دالة';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إظهار $count استدعاء إضافي',
      many: 'إظهار $count استدعاءً إضافيًا',
      few: 'إظهار $count استدعاءات إضافية',
      two: 'إظهار استدعاءين إضافيين',
      one: 'إظهار استدعاء واحد إضافي',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'استدعاءات لم تُوضع في السكربت';

  @override
  String get scriptToolComputed => 'الأداة';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject، $state';
  }

  @override
  String get scriptSourceLabel => 'السكربت';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سطر',
      many: '$count سطرًا',
      few: '$count أسطر',
      two: 'سطران',
      one: 'سطر واحد',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'قيد التشغيل';

  @override
  String get scriptStateCompleted => 'مكتمل';

  @override
  String get scriptStateFailed => 'فشل';

  @override
  String get scriptStateTimedOut => 'انتهت المهلة';

  @override
  String get scriptStateCancelled => 'أُلغي';

  @override
  String get scriptStateMemoryExceeded => 'نفدت الذاكرة';

  @override
  String get scriptStateOutputExceeded => 'مخرج كبير جدًا';

  @override
  String get scriptStateSandboxError => 'خطأ في البيئة المعزولة';

  @override
  String get scriptStateRefused => 'مرفوض';

  @override
  String get transcriptToolDenied => 'مرفوض';

  @override
  String get transcriptStatusRunningScript => 'جارٍ تشغيل سكربت…';

  @override
  String get scriptOriginLine => 'من سكربت يشغّله الوكيل';

  @override
  String get scriptOriginShow => 'إظهار السكربت';

  @override
  String get codeModeTitle => 'وضع الكود';

  @override
  String get codeModeSubtitle =>
      'يستطيع الوكلاء كتابة سكربت قصير يستدعي أدواتهم بدلًا من استدعائها واحدةً تلو الأخرى.';

  @override
  String get codeModeUnavailable => 'غير متاح';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'لا يستطيع هذا الخادم تشغيل السكربتات، لذا يستدعي الوكلاء هنا أدواتهم واحدةً تلو الأخرى. ما يقوله الخادم: $reason';
  }

  @override
  String get codeModeNoReason => 'لم يُذكر سبب.';

  @override
  String get codeModeViewExecutions => 'عرض تنفيذات الكود';

  @override
  String get codeModeLimitsLabel => 'الحدود';

  @override
  String get codeModeLimitsSubtitle =>
      'المدة الزمنية ومدى ما يمكن للسكربت الواحد فعله. الإعدادات الافتراضية تناسب معظم مساحات العمل.';

  @override
  String get codeModeLimitsDisclosure => 'تعديل الحدود';

  @override
  String get codeModeLimitsAtDefaults => 'افتراضي';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تغيّر $count حد',
      many: 'تغيّر $count حدًّا',
      few: 'تغيّر $count حدود',
      two: 'تغيّر حدّان',
      one: 'تغيّر حد واحد',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'استخدام الافتراضي';

  @override
  String get codeModeLimitWallClock => 'الوقت لكل سكربت';

  @override
  String get codeModeLimitWallClockHelp =>
      'لا يُحتسب الوقت الذي ينتظر فيه شخص.';

  @override
  String get codeModeLimitCpu => 'وقت المعالج';

  @override
  String get codeModeLimitCpuHelp => 'الوقت الذي يقضيه السكربت في الحساب نفسه.';

  @override
  String get codeModeLimitHeap => 'الذاكرة';

  @override
  String get codeModeLimitHeapHelp =>
      'الذاكرة التي يمكن للسكربت استخدامها أثناء التشغيل.';

  @override
  String get codeModeLimitNestedCalls => 'استدعاءات الأدوات لكل سكربت';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'الاستدعاءات التي تتجاوز هذا العدد تُرفض، ويُبلَّغ السكربت بالسبب.';

  @override
  String get codeModeLimitInFlight => 'استدعاءات في وقت واحد';

  @override
  String get codeModeLimitInFlightHelp =>
      'الاستدعاءات التي يمكن للسكربت تشغيلها في الوقت نفسه.';

  @override
  String get codeModeLimitOutputTokens => 'المخرج الذي يقرؤه الوكيل';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'يُقصَّر المخرج الطويل، ويستطيع الوكيل قراءة الباقي عند الطلب.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'الافتراضي $defaultValue. من $min إلى $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'أدخل عددًا صحيحًا من $min إلى $max.';
  }

  @override
  String get codeModeSuffixSeconds => 'ث';

  @override
  String get codeModeSuffixMebibytes => 'ميبيبايت';

  @override
  String get codeModeSuffixCalls => 'استدعاء';

  @override
  String get codeModeSuffixTokens => 'رمز';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'يشغّل هذا الخادم $count سكربت كحد أقصى في الوقت نفسه، عبر كل مساحات العمل.',
      many:
          'يشغّل هذا الخادم $count سكربتًا كحد أقصى في الوقت نفسه، عبر كل مساحات العمل.',
      few:
          'يشغّل هذا الخادم $count سكربتات كحد أقصى في الوقت نفسه، عبر كل مساحات العمل.',
      two:
          'يشغّل هذا الخادم سكربتين كحد أقصى في الوقت نفسه، عبر كل مساحات العمل.',
      one:
          'يشغّل هذا الخادم سكربتًا واحدًا كحد أقصى في الوقت نفسه، عبر كل مساحات العمل.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value مللي ثانية';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value ث';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes د $seconds ث';
  }

  @override
  String get codeModeRefusedLimitUnknown => 'لا يعرف الخادم أحد هذه الحدود.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'أحد هذه الحدود خارج ما يسمح به الخادم.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'لم يتعرّف الخادم على هذا الإعداد.';

  @override
  String get runsPageTitle => 'التشغيلات';

  @override
  String get runsPageSubtitle =>
      'كل تشغيل للوكلاء في مساحة العمل هذه، الأحدث أولًا: على ماذا عمل، وكيف انتهى، وسجلاته.';

  @override
  String get runsFilterSpace => 'المساحة';

  @override
  String get runsFilterConversation => 'المحادثة';

  @override
  String get runsFilterRole => 'الدور';

  @override
  String runsFilterChildrenOf(String title) {
    return 'المحادثات الفرعية لـ$title';
  }

  @override
  String get runsFilterModel => 'النموذج';

  @override
  String get runsFilterStatus => 'الحالة';

  @override
  String get runsFilterEndReason => 'كيف انتهى';

  @override
  String get runsFilterAll => 'الكل';

  @override
  String get runsFilterClear => 'مسح عوامل التصفية';

  @override
  String get runsEmpty => 'لا توجد تشغيلات مطابقة';

  @override
  String get runsEmptyDescription =>
      'تظهر التشغيلات هنا بمجرد أن يبدأ أحد الوكلاء العمل.';

  @override
  String get runsLoadOlder => 'تحميل التشغيلات الأقدم';

  @override
  String get runsAllLoaded => 'لا توجد تشغيلات أقدم';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'تعذّر تحميل التشغيلات الأقدم: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'التشغيل في $conversation، $status، بدأ $started';
  }

  @override
  String get runsDurationRunning => 'قيد التشغيل';

  @override
  String get runEndCompleted => 'اكتمل';

  @override
  String get runEndError => 'فشل';

  @override
  String get runEndStoppedByUser => 'أوقفه شخص';

  @override
  String get runEndBudget => 'بلغت الميزانية حدها';

  @override
  String get runEndSilence => 'توقف عن الاستجابة';

  @override
  String get runEndUsageLimit => 'حد الاستخدام';

  @override
  String get runEndServerStopped => 'توقف الخادم';

  @override
  String get runEndArchived => 'أُوقف: تمت أرشفة محادثته';

  @override
  String get runDetailBack => 'كل التشغيلات';

  @override
  String get runDetailNotFound => 'هذا التشغيل غير متاح';

  @override
  String get runDetailStarted => 'بدأ';

  @override
  String get runDetailEnded => 'انتهى';

  @override
  String get runDetailDuration => 'المدة';

  @override
  String get runDetailModel => 'النموذج';

  @override
  String get runDetailEndReason => 'كيف انتهى';

  @override
  String get runDetailConversation => 'المحادثة';

  @override
  String get runDetailOpenConversation => 'فتح المحادثة';

  @override
  String get runDetailError => 'خطأ';

  @override
  String get runDetailSummary => 'الملخص';

  @override
  String get runDetailParent => 'بدأه';

  @override
  String get runDetailChildren => 'التشغيلات التي بدأها';

  @override
  String get runDetailTranscript => 'النص المفرّغ';

  @override
  String get runDetailRawLog => 'السجل الخام';

  @override
  String get runDetailLogPath => 'ملف السجل';

  @override
  String get runDetailCopyLogPath => 'نسخ مسار السجل';

  @override
  String get runDetailNoLog => 'لم يكتب هذا التشغيل أي سجل';

  @override
  String get runDetailLogTrimmed => 'حذف الخادم الأسطر الأقدم';

  @override
  String get runDetailLogFailed => 'تعذّرت قراءة السجل';

  @override
  String get runDetailRecord => 'التشغيل';

  @override
  String get agentsPanelViewLogs => 'عرض السجلات';

  @override
  String get observabilityRunsButton => 'التشغيلات';

  @override
  String get paletteRuns => 'تشغيلات الوكلاء';

  @override
  String get codeExecutionsTitle => 'تنفيذات الكود';

  @override
  String get codeExecutionsSubtitle =>
      'السكربتات التي شغّلها الوكلاء في مساحة العمل هذه، مع كل استدعاء أداة أجروه.';

  @override
  String get codeExecutionsEmpty => 'لم يُشغَّل أي سكربت هنا بعد.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'لا توجد سكربتات تطابق هذه المرشحات.';

  @override
  String get codeExecutionsStatusFilter => 'النتيجة';

  @override
  String get codeExecutionsAllOutcomes => 'كل النتائج';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      many: '$count نتيجة',
      few: '$count نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'سكربتات من تشغيل واحد';

  @override
  String get codeExecutionsScopeConversation => 'سكربتات من محادثة واحدة';

  @override
  String get codeExecutionsShowAll => 'إظهار الكل';

  @override
  String get codeExecutionUntitled => 'سكربت بلا عنوان';

  @override
  String get codeExecutionRecord => 'السجل';

  @override
  String get codeExecutionBackToList => 'العودة إلى تنفيذات الكود';

  @override
  String get codeExecutionNotFound =>
      'تنفيذ الكود هذا غير موجود في مساحة العمل هذه. ربما أُزيل مع تشغيله.';

  @override
  String get codeExecutionRefusedSpace =>
      'شُغّل هذا السكربت في مساحة لا يمكنك فتحها، لذا يبقى سجله مخفيًا.';

  @override
  String get codeExecutionOpenRecord => 'فتح السجل';

  @override
  String get codeExecutionFactStarted => 'بدأ';

  @override
  String get codeExecutionFactDuration => 'المدة';

  @override
  String get codeExecutionFactCalls => 'استدعاءات الأدوات';

  @override
  String get codeExecutionFactSurface => 'شُغّل عبر';

  @override
  String get codeExecutionSurfaceHarness => 'وكيل مدمج';

  @override
  String get codeExecutionSurfaceMcp => 'وكيل خارجي';

  @override
  String get codeExecutionFactCpu => 'وقت المعالج';

  @override
  String get codeExecutionFactMemory => 'أقصى ذاكرة';

  @override
  String get codeExecutionOpenConversation => 'فتح المحادثة';

  @override
  String get codeExecutionRunScripts => 'السكربتات في هذا التشغيل';

  @override
  String get codeExecutionScript => 'السكربت';

  @override
  String get codeExecutionConsole => 'الوحدة الطرفية';

  @override
  String get codeExecutionOutputTruncated => 'قُصّ المخرج ليناسب ما يُحفظ.';

  @override
  String get codeExecutionNoPayload => 'لم يعد السكربت ومخرجه محفوظَين.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count استدعاء أداة',
      many: '$count استدعاء أداة',
      few: '$count استدعاءات أداة',
      two: 'استدعاءا أداة',
      one: 'استدعاء أداة واحد',
      zero: 'استدعاءات الأدوات',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'لم يستدعِ السكربت أي أداة.';

  @override
  String get codeExecutionCallCompleted => 'مكتمل';

  @override
  String get codeExecutionCallFailed => 'فشل';

  @override
  String get codeExecutionCallDenied => 'مرفوض';

  @override
  String get codeExecutionCallCancelled => 'أُلغي';

  @override
  String get codeExecutionCallTimedOut => 'انتهت المهلة';

  @override
  String get codeExecutionCallUnknownTool => 'أداة غير معروفة';

  @override
  String get codeExecutionCallInvalidArgs => 'وسائط غير صالحة';

  @override
  String get codeExecutionGateAllowed => 'مسموح';

  @override
  String get codeExecutionGateApproved => 'اعتمده شخص';

  @override
  String get codeExecutionGateDenied => 'مرفوض';

  @override
  String get codeExecutionGateNotReached => 'لم يُفحص';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'انتظر $duration لموافقة شخص';
  }

  @override
  String get codeExecutionCallArguments => 'الوسائط';

  @override
  String get codeExecutionCallResult => 'النتيجة';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'أُعيد $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بايت',
      many: '$count بايت',
      few: '$count بايتات',
      two: 'بايتان',
      one: 'بايت واحد',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError => 'انتهى السكربت بخطأ لم يُعالَج.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'رمى السكربت $name ولم يعالجه شيء.';
  }

  @override
  String get codeExecutionEndedStalled => 'انتظر السكربت أمرًا لن ينتهي أبدًا.';

  @override
  String get codeExecutionEndedCpu => 'استنفد السكربت وقت المعالج المسموح به.';

  @override
  String get codeExecutionEndedHeap => 'بلغ السكربت حد الذاكرة المسموح به.';

  @override
  String get codeExecutionEndedOutput => 'كتب السكربت خرجًا أكثر مما يُسمح به.';

  @override
  String get codeExecutionEndedDeadline => 'انتهى وقت السكربت.';

  @override
  String get codeExecutionEndedCancelled => 'أُلغي السكربت قبل أن ينتهي.';

  @override
  String get codeExecutionEndedShutdown => 'أُوقف الخادم أثناء تشغيل السكربت.';

  @override
  String get codeExecutionEndedServerStopped =>
      'توقف الخادم أثناء تشغيل السكربت. أُغلق السجل عند بدء الخادم من جديد.';

  @override
  String get codeExecutionEndedInternal =>
      'فشل البرنامج الذي يشغّل السكربتات من تلقاء نفسه.';

  @override
  String get codeExecutionEndedStart =>
      'تعذّر بدء البرنامج الذي يشغّل السكربتات.';

  @override
  String get codeExecutionEndedLockdown =>
      'تعذّر على البرنامج الذي يشغّل السكربتات تقييد نفسه، فلم يُشغَّل السكربت.';

  @override
  String get codeExecutionEndedExited =>
      'توقف البرنامج الذي يشغّل السكربتات قبل أن ينتهي السكربت.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'خرق البرنامج الذي يشغّل السكربتات القواعد التي يعمل بموجبها وأُوقف.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'توقف البرنامج الذي يشغّل السكربتات عن الاستجابة وأُوقف.';

  @override
  String get codeExecutionEndedHostError => 'فشل الخادم أثناء تشغيل السكربت.';

  @override
  String get codeExecutionRunningNote =>
      'ما زال قيد التشغيل. تظهر استدعاءات أدواته هنا عند انتهائها، وتظهر نتيجته عند انتهائه.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تستخدم سكربتات مساحة العمل الواحدة $count منها كحد أقصى.',
      many: 'تستخدم سكربتات مساحة العمل الواحدة $count منها كحد أقصى.',
      few: 'تستخدم سكربتات مساحة العمل الواحدة $count منها كحد أقصى.',
      two: 'تستخدم سكربتات مساحة العمل الواحدة اثنتين منها كحد أقصى.',
      zero: 'تستخدم سكربتات مساحة العمل الواحدة $count منها كحد أقصى.',
      one: 'تستخدم سكربتات مساحة العمل الواحدة واحدة منها كحد أقصى.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'الهدف';

  @override
  String get wakeOriginGoalCheck => 'فحص الهدف';

  @override
  String get wakeOriginGoalReview => 'مراجعة الهدف';

  @override
  String get wakeOriginSchedule => 'الجدولة';

  @override
  String get wakeOriginWatch => 'المراقبة';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'ردّ من المحادثة الأصل',
      'other': 'ردّ من $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'ردّ';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'رسالة من المحادثة الأصل',
      'other': 'رسالة من $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'رسالة';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'عمل منجز من المحادثة الأصل',
      'other': 'عمل منجز من $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'عمل منجز';

  @override
  String get wakeOriginLimitReset => 'إعادة ضبط الحد';

  @override
  String get wakeOriginRecovery => 'الاستعادة';

  @override
  String get wakeOriginAssignment => 'التكليف';

  @override
  String get wakeOriginPipelineStep => 'خطوة خط الأنابيب';

  @override
  String get wakeOriginImprovementReview => 'مراجعة التحسينات';

  @override
  String get wakeKindStopped => 'محتجز لأن شخصًا أوقف التشغيل.';

  @override
  String get wakeKindAttempts => 'فشل التسليم ثلاث مرات.';

  @override
  String get wakeKindAgentDeleted => 'المحادثة لم تعد موجودة.';

  @override
  String get wakeKindAgentNotDispatchable => 'أُغلقت المحادثة الفرعية.';

  @override
  String get wakeKindConversationArchived => 'أُرشفت المحادثة.';

  @override
  String get wakeKindPersonRemoved =>
      'الشخص الذي يعمل الإيقاظ باسمه غادر مساحة العمل.';

  @override
  String get wakeKindBudgetBlocked => 'الميزانية تمنع التشغيل.';

  @override
  String get wakeKindTakeOver => 'تولّى شخص شجرة العمل.';

  @override
  String get wakeKindRateCapConversation =>
      'بدأت هذه المحادثة 30 تشغيلًا من عمليات الإيقاظ في الساعة الأخيرة.';

  @override
  String get wakeKindRateCapWorkspace =>
      'بدأت مساحة العمل هذه 300 تشغيل من عمليات الإيقاظ في الساعة الأخيرة.';

  @override
  String get wakeKindLiveRunNoInput =>
      'التشغيل المباشر للوكيل هنا لا يقبل مدخلات.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'التشغيل المباشر للوكيل هنا يعمل بشكل مختلف، لذلك سيبدأ هذا تشغيلًا خاصًا به بعده.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'التشغيل المباشر للوكيل هنا يعمل باسم شخص آخر، لذلك سيبدأ هذا تشغيلًا خاصًا به بعده.';

  @override
  String get wakeKindDispatchRefused => 'تعذّر بدء التشغيل.';

  @override
  String get wakeKindSandboxUnavailable =>
      'لا تتوفر بيئة معزولة لتشغيل للقراءة فقط.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'لا تستطيع خلفية هذا الوكيل إبقاء التشغيل للقراءة فقط.';

  @override
  String get wakeKindServerStopped => 'أوقفت إعادة تشغيل الخادم التشغيل.';

  @override
  String get wakeKindServerRestarted => 'أُعيد تشغيل الخادم أثناء تشغيل لشخص.';

  @override
  String get wakeKindGuardFailed => 'فشل فحص قبل التسليم.';

  @override
  String get wakeKindLimit => 'في انتظار إعادة ضبط حد استخدام المزوّد.';

  @override
  String get wakeKindLimitRunLive =>
      'في انتظار انتهاء التشغيل عند حد الاستخدام.';

  @override
  String get wakeKindWakeMissed => 'فات أثناء توقف الخادم.';

  @override
  String get wakeKindPipelineRunEnded => 'انتهى تشغيل خط الأنابيب الخاص به.';

  @override
  String get wakeKindGoalEnded => 'انتهى هدفه.';

  @override
  String get wakeKindGoalBudgetExhausted => 'استنفد هدفه ميزانيته.';

  @override
  String get wakeKindGoalReviewStale => 'تغيّر الهدف منذ طُلبت هذه المراجعة.';

  @override
  String get wakeKindGoalPaused => 'هدفه متوقف مؤقتًا.';

  @override
  String get wakeKindGoalHeld => 'هدفه محتجز.';

  @override
  String get wakeKindGoalStopped => 'أُوقف هدفه.';

  @override
  String get wakeKindAskSettled => 'السؤال الذي يجيب عنه حُسم من قبل.';

  @override
  String get wakeKindRuleEnded => 'انتهت جدولته.';

  @override
  String get wakeKindUnknown => 'لسبب لا تذكره هذه النسخة:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إيقاظ في الانتظار',
      many: '$count إيقاظًا في الانتظار',
      few: '$count إيقاظات في الانتظار',
      two: 'إيقاظان في الانتظار',
      one: 'إيقاظ واحد في الانتظار',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'موعده $time';
  }

  @override
  String get wakeStripDueNow => 'موعده الآن';

  @override
  String get wakeStripHeld => 'محتجز';

  @override
  String wakeStripExpires(String time) {
    return 'ينتهي $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'المحاولة $attempt';
  }

  @override
  String get wakeStripCancel => 'إلغاء الإيقاظ';

  @override
  String get wakeStripDeliverNow => 'تسليم الآن';

  @override
  String get wakeStripResume => 'استئناف';

  @override
  String get wakeStripDismiss => 'تجاهل';

  @override
  String get wakeStripResumeAll => 'استئناف الكل';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'الشخص الذي يخص هذا التشغيل وحده يستطيع استئنافه.';

  @override
  String get wakeReceiptStarted => 'بدأ تشغيل.';

  @override
  String get wakeReceiptPushed => 'سُلِّم إلى التشغيل المباشر.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'ما زال في الانتظار. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'لم يُسلَّم. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'سُلِّم من قبل.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استُؤنفت $count إيقاظ.',
      many: 'استُؤنفت $count إيقاظًا.',
      few: 'استُؤنفت $count إيقاظات.',
      two: 'استُؤنف إيقاظان.',
      one: 'استُؤنف إيقاظ واحد.',
      zero: 'لم يُستأنف شيء.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'هذا الإيقاظ يعمل باسم شخص آخر. هو وحده يستطيع تسليمه أو استئنافه.';

  @override
  String get wakeRefusalSettled => 'حُسم هذا الإيقاظ من قبل.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة محتجزة',
      many: '$count رسالةً محتجزة',
      few: '$count رسائل محتجزة',
      two: 'رسالتان محتجزتان',
      one: 'رسالة محتجزة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'إرسال الرسائل المحتجزة';

  @override
  String get heldSteeringDelete => 'حذف الرسالة المحتجزة';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُرسلت $count رسالة محتجزة.',
      many: 'أُرسلت $count رسالةً محتجزة.',
      few: 'أُرسلت $count رسائل محتجزة.',
      two: 'أُرسلت رسالتان محتجزتان.',
      one: 'أُرسلت رسالة محتجزة واحدة.',
      zero: 'لم تُحتجز أي رسالة.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'أيقظ المدقق لـ$countString عنصر',
      'unnamed': 'أيقظ وكيل المحادثة لـ$countString عنصر',
      'other': 'أيقظ $agent لـ$countString عنصر',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'أيقظ المدقق لـ$countString عنصراً',
      'unnamed': 'أيقظ وكيل المحادثة لـ$countString عنصراً',
      'other': 'أيقظ $agent لـ$countString عنصراً',
    });
    String _temp2 = intl.Intl.selectLogic(who, {
      'checker': 'أيقظ المدقق لـ$countString عناصر',
      'unnamed': 'أيقظ وكيل المحادثة لـ$countString عناصر',
      'other': 'أيقظ $agent لـ$countString عناصر',
    });
    String _temp3 = intl.Intl.selectLogic(who, {
      'checker': 'أيقظ المدقق لعنصرين',
      'unnamed': 'أيقظ وكيل المحادثة لعنصرين',
      'other': 'أيقظ $agent لعنصرين',
    });
    String _temp4 = intl.Intl.selectLogic(who, {
      'checker': 'أيقظ المدقق',
      'unnamed': 'أيقظ وكيل المحادثة',
      'other': 'أيقظ $agent',
    });
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$_temp0',
      many: '$_temp1',
      few: '$_temp2',
      two: '$_temp3',
      one: '$_temp4',
    );
    return '$_temp5';
  }

  @override
  String workFeedWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'لم يُسلَّم إيقاظ المدقق.',
      'unnamed': 'لم يُسلَّم إيقاظ وكيل هذه المحادثة.',
      'other': 'لم يُسلَّم إيقاظ لـ$agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'فات إيقاظ المدقق أثناء توقف الخادم.',
      'unnamed': 'فات إيقاظ وكيل هذه المحادثة أثناء توقف الخادم.',
      'other': 'فات إيقاظ لـ$agent أثناء توقف الخادم.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'تم ضبط جدولة لوكيل هذه المحادثة.',
      'other': 'تم ضبط جدولة لـ$agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'انتهت جدولة وكيل هذه المحادثة.',
      'other': 'انتهت جدولة $agent.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'فتح الجدولة';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'ترك وكيل هذه المحادثة هذه الملاحظة لنفسه، بكلماته:',
      'other': 'ترك $agent هذه الملاحظة لنفسه، بكلماته:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'تذكير وضعه شخص:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'متوقف عند حد استخدام $provider. يُعاد ضبط الحد في $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'متوقف عند حد استخدام $provider. يُستأنف في $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'استُؤنف بعد حد استخدام $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'لم يعد في انتظار حد استخدام $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'استئناف';

  @override
  String get workFeedLimitParkCancel => 'إلغاء';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'الحالة التي سلّمها وكيل هذه المحادثة بعد الضغط',
      'other': 'الحالة التي سلّمها $agent بعد الضغط',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'عرض التفاصيل';

  @override
  String get workFeedHideDetails => 'إخفاء التفاصيل';

  @override
  String get workFeedCommandRefused => 'رفض الخادم الأمر.';

  @override
  String get wakeRuleEndFired => 'شغّل مرته الواحدة.';

  @override
  String get wakeRuleEndExpired => 'بلغ تاريخ انتهائه.';

  @override
  String get wakeRuleEndRunCap => 'استنفد تشغيلاته.';

  @override
  String get wakeRuleEndCostCap => 'بلغ حد التكلفة.';

  @override
  String get wakeRuleEndGoalEnded => 'انتهى هدفه.';

  @override
  String get wakeRuleEndCancelled => 'أُلغيت.';

  @override
  String get wakeRuleEndMemberRemoved => 'غادر الشخص المعني مساحة العمل.';

  @override
  String get wakeRuleEndInvalidRow => 'تعذّرت قراءة إعداداته المخزّنة.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'الفاصل قصير جدًا. اختر فاصلًا أطول.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'هذا الوقت قريب جدًا. اختر وقتًا لاحقًا.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'استنفدت سلسلة الإيقاظ هذه تشغيلاتها أو وقتها.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'لا يمكنك قراءة ما ستراقبه هذه المراقبة.';

  @override
  String get wakeRuleRefusalExpiryRequired => 'حدّد لها نهاية، مثل --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'لهذه المحادثة بالفعل أقصى عدد من الجدولات المسموح به.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'تعذّرت قراءة الوقت.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'الملاحظة طويلة جدًا.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'النهاية بعيدة جدًا.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'حد التشغيلات أو الأيام أو الميزانية خارج النطاق.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'الحلقة وحدها تستطيع اختيار وقتها التالي.';

  @override
  String get wakeRuleRefusalWatchRefused => 'لا يمكن مراقبة ذلك.';

  @override
  String get wakeRuleRefusalRuleEnded => 'انتهت هذه الجدولة بالفعل.';

  @override
  String get wakeRuleRefusalNotYours => 'هذه الجدولة تخص شخصًا آخر.';

  @override
  String get workRefusalUnknown => 'رفض الخادم هذا:';

  @override
  String get goalRefusalAlreadyActive => 'لهذه المحادثة هدف نشط بالفعل.';

  @override
  String get goalRefusalNotInReview => 'هذا الهدف ليس في انتظار المراجعة.';

  @override
  String get goalRefusalEvidenceIncomplete => 'أدلة الهدف غير مكتملة.';

  @override
  String get goalRefusalClaimPending => 'ما زال يجري فحص ادعاء بأنه تم.';

  @override
  String get goalRefusalNotActiveSegment => 'لا يعمل أي مقطع لهذا الهدف.';

  @override
  String get goalRefusalNotYours =>
      'الشخص الذي بدأ هذا الهدف وحده يستطيع فعل ذلك.';

  @override
  String get goalRefusalNotPaused => 'أوقف الهدف مؤقتًا أولًا.';

  @override
  String get goalRefusalContractInvalid => 'تعذّرت قراءة عقد الهدف.';

  @override
  String get goalRefusalCommandInvalid => 'تعذّرت قراءة أمر /goal هذا.';

  @override
  String goalCardWorking(int segment) {
    return 'قيد العمل · المقطع $segment';
  }

  @override
  String get goalCardWaiting => 'في انتظار إيقاظه التالي';

  @override
  String get goalCardVerifying => 'يجري التحقق مما إذا كان قد تم';

  @override
  String goalCardLimitUntil(String time) {
    return 'متوقف عند حد الاستخدام · يُستأنف $time';
  }

  @override
  String get goalCardLimit => 'متوقف عند حد الاستخدام';

  @override
  String get goalCardPerson => 'يحتاج إلى شخص';

  @override
  String get goalCardByPerson => 'أوقفه شخص مؤقتًا';

  @override
  String get goalCardNeedsReview =>
      'في انتظار المراجعة: يقول إنه تم، ولم يؤكد ذلك أي فحص';

  @override
  String goalCardSegments(int run, int max) {
    return 'المقطع $run من $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'المقطع $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent من $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return 'متبقٍ $time';
  }

  @override
  String get goalCardOverdue => 'تجاوز موعده النهائي';

  @override
  String get goalCardDoneMeans => 'المطلوب للإنجاز';

  @override
  String get goalCardChecks => 'الفحوصات';

  @override
  String get goalCardCheckPassed => 'ناجح';

  @override
  String goalCardCheckFailed(int code) {
    return 'فشل · رمز الخروج $code';
  }

  @override
  String get goalCardCheckTimedOut => 'انتهت المهلة';

  @override
  String get goalCardCheckNotRerun => 'لم يُعَد تشغيله: لم يتغير شيء';

  @override
  String get goalCardCheckBroken => 'تعذّر التشغيل';

  @override
  String get goalCardCheckNotRun => 'لم يُشغَّل بعد';

  @override
  String get goalCardCriterionMet => 'مُستوفى';

  @override
  String get goalCardCriterionUnmet => 'غير مُستوفى';

  @override
  String get goalCardCriterionCannotTell => 'لا يمكن الجزم';

  @override
  String get goalCardVerdictPass => 'آخر فحص: تم';

  @override
  String get goalCardVerdictFail => 'آخر فحص: لم يتم';

  @override
  String get goalCardVerdictCannotVerify => 'آخر فحص: تعذّر الجزم';

  @override
  String get goalCardConcerns => 'المخاوف';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'تحقق منه $agent';
  }

  @override
  String get goalCardVerifiedBySelf => 'تحقق منه بنفسه (دون مدقق منفصل)';

  @override
  String get goalCardClosedByPerson => 'أغلقه شخص دون فحص ناجح';

  @override
  String get goalCardNoMachineCheck => 'لا يوجد فحص آلي';

  @override
  String get goalCardAddCheck => 'إضافة فحص';

  @override
  String get goalCardOpen => 'فتح الهدف';

  @override
  String get goalCardApprove => 'الموافقة على الإكمال';

  @override
  String get goalCardApproveTitle => 'إغلاق هذا الهدف كمنجز؟';

  @override
  String get goalCardApproveBody =>
      'لم يؤكده أي فحص. تُغلقه بكلمتك، ويسجّل الهدف أن شخصًا أغلقه دون تحقق.';

  @override
  String get goalCardApproveConfirm => 'إغلاق كمنجز';

  @override
  String get goalCardResumeNotYours =>
      'استئنافه أو رفع ميزانيته من حق من بدأه.';

  @override
  String get goalHoldDetailStalled => 'لا تقدّم في مقاطعه الأخيرة.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'في الانتظار، بعد مقاطع دون تقدّم.';

  @override
  String get goalHoldDetailVerificationFailed => 'فشل آخر فحص.';

  @override
  String get goalHoldDetailCannotVerify => 'تعذّر على المدقق الجزم بأنه تم.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'لا تتوفر بيئة معزولة لتشغيل فحوصه.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'وكيل المدقق غير متاح. اختر مدققًا آخر، ثم استأنف.';

  @override
  String get goalHoldDetailCheckBroken => 'هذا الفحص لا يمكن تشغيله:';

  @override
  String get goalHoldDetailWakeSkipped => 'لم يُسلَّم إيقاظه.';

  @override
  String get goalHoldDetailClaimPending => 'ادعاؤه بأنه تم ينتظر فحصًا.';

  @override
  String get goalHoldDetailUnanswered =>
      'بقي سؤال أو طلب موافقة موجَّه إلى شخص بلا رد.';

  @override
  String get goalHoldDetailLimitParks =>
      'تجاوز حدود الاستخدام مرات كثيرة. راجعه، ثم استأنف.';

  @override
  String get goalHoldDetailInput => 'في انتظار رد في المحادثة.';

  @override
  String get slashHintGoal =>
      'اعمل نحو هدف حتى يتم. الخيارات: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop => 'كرّر مهمة كل فاصل زمني، أو وفق وتيرة الوكيل';

  @override
  String get slashHintSchedule =>
      'شغّل مهمة لاحقًا: خلال 2h أو عند 09:00 أو وفق cron';

  @override
  String get slashHintRefine => 'راجع عمل هذه المحادثة واقترح تحسينات';

  @override
  String get notifGoalCompleted => 'تم الهدف';

  @override
  String get notifGoalFailed => 'فشل الهدف';

  @override
  String get notifGoalCancelled => 'أُلغي الهدف';

  @override
  String get notifGoalBudgetExhausted => 'استنفد الهدف ميزانيته';

  @override
  String get notifGoalNeedsReview => 'هدف ينتظر مراجعتك';

  @override
  String get notifGoalNeedsPerson => 'هدف يحتاج إليك';

  @override
  String get notifGoalOnHold => 'الهدف محتجز';

  @override
  String get notifWakeRuleEnded => 'انتهت جدولة';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شيء ينتظرك',
      many: '$count شيئًا ينتظرك',
      few: '$count أشياء تنتظرك',
      two: 'شيئان ينتظرانك',
      one: 'شيء واحد ينتظرك',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اقتُرح $count تحسين',
      many: 'اقتُرح $count تحسينًا',
      few: 'اقتُرحت $count تحسينات',
      two: 'اقتُرح تحسينان',
      one: 'اقتُرح تحسين',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld => 'تشغيل خط الأنابيب محتجز عند ميزانيته';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'أُنفق $spent من $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'هدف ينتظر المراجعة';

  @override
  String get inboxGoalNeedsPerson => 'هدف يحتاج إليك';

  @override
  String get inboxImprovementProposed => 'اقتُرح تحسين';

  @override
  String get improvementRefusalAlreadyDecided =>
      'قرّر شخص ما في هذا الاقتراح من قبل.';

  @override
  String get improvementRefusalCampaignRequired =>
      'لم يجتز هذا التغيير تقييمًا على المهارة الحالية، أو تغيّرت المهارة بعد قياسها. شغّل التقييم من جديد.';

  @override
  String get improvementRefusalChangedSince =>
      'تغيّر الهدف منذ اقتراح هذا. ارفضه ودع الوكيل يقترح مجددًا.';

  @override
  String get improvementRefusalTargetMissing =>
      'ما يغيّره هذا الاقتراح لم يعد موجودًا.';

  @override
  String get improvementRefusalCampaignState =>
      'لا يمكن بدء التقييم أو إنهاؤه في حالته الحالية.';

  @override
  String get improvementRefusalReviewCooldown =>
      'رُوجعت هذه المحادثة مؤخرًا. حاول لاحقًا.';

  @override
  String get improvementRefusalAdminRequired =>
      'مسؤول مساحة العمل وحده يستطيع الحسم في هذا الاقتراح.';

  @override
  String get improvementKindMemoryFact => 'معلومة في الذاكرة';

  @override
  String get improvementKindPolicy => 'سياسة';

  @override
  String get improvementKindSkillEdit => 'تغيير مهارة';

  @override
  String get improvementKindSkillNew => 'مهارة جديدة';

  @override
  String get improvementScopeRepository => 'هذا المستودع';

  @override
  String get improvementScopeWorkspace => 'مساحة العمل بأكملها';

  @override
  String get improvementStatusProposed => 'مقترح';

  @override
  String get improvementStatusAccepted => 'مقبول';

  @override
  String get improvementStatusRejected => 'مرفوض';

  @override
  String get improvementStatusRolledBack => 'أُرجع';

  @override
  String get improvementStatusExpired => 'منتهٍ';

  @override
  String get improvementOperationAdd => 'يضيف';

  @override
  String get improvementOperationReplace => 'يستبدل';

  @override
  String get improvementOperationRemove => 'يحذف';

  @override
  String scheduleTriggerOnce(String time) {
    return 'مرة واحدة، $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'كل $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'وفق الجدولة $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'عندما يختار الوكيل، بفارق من 1 إلى 60 دقيقة';

  @override
  String get scheduleTriggerPrChecks => 'عندما تنتهي فحوصات طلب السحب';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'عندما تنتهي فحوصات $pr';
  }

  @override
  String get scheduleTriggerPrReview => 'عندما يتلقى طلب السحب مراجعة أو ردًا';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'عندما يتلقى $pr مراجعة أو ردًا';
  }

  @override
  String get scheduleTriggerPrMerged => 'عندما يُدمج طلب السحب';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'عندما يُدمج $pr';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'عندما تنتهي مهمة من البيئة أو تصبح جاهزة';

  @override
  String scheduleTriggerTicket(String id) {
    return 'عندما تُحسم التذكرة $id';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'عندما ينتهي تشغيل خط الأنابيب $id';
  }

  @override
  String get goalNextWaiting => 'سيستمر عندما يصل ما ينتظره.';

  @override
  String get goalNextVerifying =>
      'عند انتهاء الفحوصات والمراجعة، إما يكتمل أو يواصل العمل.';

  @override
  String get goalNextLimit => 'يُستأنف عند إعادة ضبط حد الاستخدام.';

  @override
  String get goalNextPerson =>
      'يستمر بعد أن يجيب شخص عن سؤاله أو طلب الموافقة.';

  @override
  String get goalNextByPerson => 'يبقى متوقفًا مؤقتًا حتى يستأنفه أحد.';

  @override
  String get goalNextNeedsReview =>
      'وافق عليه كمنجز، أو استأنفه لمواصلة العمل.';

  @override
  String get goalNextWorking =>
      'يواصل العمل مقطعًا مقطعًا حتى يتم أو يبلغ حدًا.';

  @override
  String get goalContractAddCheck => 'إضافة فحص';

  @override
  String goalContractChecksFull(int max) {
    return 'لا يزيد عدد فحوص الهدف عن $max.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count من $max فحوصات';
  }

  @override
  String get goalContractCheckTaskHint => 'اسم مهمة البيئة، مثل test';

  @override
  String get goalContractCheckCommandHint => 'الأمر، مثل make test';

  @override
  String get goalContractCheckWhere => 'مكان التشغيل';

  @override
  String get goalContractCheckInWorktree => 'في شجرة العمل';

  @override
  String get goalContractCheckInEnvironment => 'مهمة البيئة';

  @override
  String get goalContractSecondsSuffix => 'ث';

  @override
  String goalContractTimeoutRange(int max) {
    return 'من 1 إلى $max ثانية';
  }

  @override
  String get goalContractRemoveCheck => 'إزالة الفحص';

  @override
  String get goalContractDoneMeans => 'المطلوب للإنجاز';

  @override
  String get goalContractDoneMeansHelp =>
      'كل معيار هو أمر واحد يستطيع المراجع تأكيده.';

  @override
  String get goalContractCriterionHint => 'تسرد ملاحظات الإصدار كل تغيير مدموج';

  @override
  String goalContractCriterionTooLong(int max) {
    return '$max حرفًا على الأكثر.';
  }

  @override
  String get goalContractRemoveCriterion => 'إزالة المعيار';

  @override
  String get goalContractAddCriterion => 'إضافة معيار';

  @override
  String goalContractCriteriaFull(int max) {
    return 'لا يزيد عدد معايير الهدف عن $max.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count من $max معايير';
  }

  @override
  String get goalContractChecks => 'الفحوصات';

  @override
  String get goalContractChecksHelp =>
      'يشغّل الخادم هذه الفحوصات حين يقول الوكيل إنه تم. الهدف الذي لا يملك فحصًا يعتمد على المراجعة وحدها.';

  @override
  String get goalContractBoundaries => 'الحدود';

  @override
  String get goalContractBoundariesHint => 'لا تغيّر الواجهة البرمجية العامة';

  @override
  String get goalContractStopWhen => 'توقف واسأل عندما';

  @override
  String get goalContractStopWhenHint => 'قد يحذف الترحيل بيانات';

  @override
  String get goalContractEditTitle => 'تعديل المطلوب للإنجاز';

  @override
  String get goalCheckerLabel => 'المدقق';

  @override
  String get goalCheckerNone => 'لا يوجد مدقق منفصل';

  @override
  String get goalCheckerNoneWeaker =>
      'دون مدقق منفصل يراجع الوكيل عمله بنفسه، وهذا يلتقط أقل.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'مثلًا $agent: المدقق من مزوّد مختلف أقل عرضة لمشاركة النقاط العمياء نفسها.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'المدقق من مزوّد مختلف عن وكيل الهدف أقل عرضة لمشاركة نقاطه العمياء.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'أُنفق $spent من $cap.';
  }

  @override
  String get raiseCapNewCap => 'الحد الجديد بالدولار';

  @override
  String raiseCapMustExceed(String cap) {
    return 'أدخل أكثر من $cap.';
  }

  @override
  String get raiseCapConfirm => 'رفع الحد';

  @override
  String goalPursuedBy(String agent) {
    return 'يعمل عليه $agent';
  }

  @override
  String get goalOpenConversation => 'فتح المحادثة';

  @override
  String goalStarted(String time) {
    return 'بدأ $time';
  }

  @override
  String get goalStopTitle => 'إيقاف هذا الهدف؟';

  @override
  String get goalStopBody =>
      'يتوقف الوكيل عن العمل عليه نهائيًا. يبقى عمله حتى الآن في المحادثة.';

  @override
  String get goalRaiseBudgetTitle => 'رفع الميزانية والاستئناف';

  @override
  String get goalRaiseBudgetAction => 'رفع الميزانية';

  @override
  String get goalSectionNow => 'الآن';

  @override
  String get goalFactSegments => 'المقاطع';

  @override
  String get goalFactMoney => 'أُنفق';

  @override
  String get goalFactDeadline => 'الموعد النهائي';

  @override
  String get goalFactNoProgress => 'بلا تقدّم';

  @override
  String get goalNoDeadline => 'لا يوجد';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time، متبقٍ $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لم يحقق آخر $count مقطع أي تقدّم',
      many: 'لم يحقق آخر $count مقطعًا أي تقدّم',
      few: 'لم تحقق آخر $count مقاطع أي تقدّم',
      two: 'لم يحقق المقطعان الأخيران أي تقدّم',
      one: 'لم يحقق المقطع الأخير أي تقدّم',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'الغاية';

  @override
  String get goalSectionContract => 'ما المطلوب للإنجاز';

  @override
  String get goalContractPauseFirst =>
      'أوقف الهدف مؤقتًا لتغيير المطلوب للإنجاز أو من يدققه.';

  @override
  String get goalContractEdit => 'تعديل';

  @override
  String get goalCheckerChange => 'تغيير المدقق';

  @override
  String get goalContractNone => 'لم يُكتب شيء بعد. الوكيل هو من يقرر متى يتم.';

  @override
  String get goalCheckerSelf =>
      'لا يوجد مدقق منفصل: الوكيل يتحقق من عمله بنفسه.';

  @override
  String goalCheckerIs(String agent) {
    return 'يدقّقه $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'في شجرة العمل، حتى $seconds ث';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'مهمة البيئة، حتى $seconds ث';
  }

  @override
  String get goalSectionVerification => 'التحقق';

  @override
  String get goalNotVerifiedYet => 'لم يُتحقق منه بعد. لم يقل الوكيل إنه تم.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'الجولة $round من $total، $time';
  }

  @override
  String get goalVerificationClaim => 'ما يدّعيه الوكيل';

  @override
  String get goalCheckOutputTail => 'المخرجات (آخر الأسطر)';

  @override
  String goalCheckExitCode(int code) {
    return 'ناجح · رمز الخروج $code';
  }

  @override
  String get goalVerificationReview => 'المراجعة';

  @override
  String get goalVerificationNoVerdict => 'لا توجد مراجعة بعد.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'الجدولات والإيقاظات';

  @override
  String get goalNoSchedules => 'لا توجد جدولة ولا إيقاظ معلّق.';

  @override
  String get goalPendingWakes => 'الإيقاظات المعلّقة';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'هذا الهدف غير موجود، أو هو في مساحة لا تستطيع فتحها.';

  @override
  String get scheduleStatusActive => 'نشطة';

  @override
  String get scheduleStatusPaused => 'متوقفة مؤقتًا';

  @override
  String get scheduleStatusEnded => 'منتهية';

  @override
  String get scheduleWhenBusySkip => 'يتخطى تشغيلًا بينما الوكيل مشغول';

  @override
  String get scheduleWhenBusyQueue => 'ينتظر حتى يتفرغ الوكيل';

  @override
  String get scheduleDeliverRun => 'يبدأ تشغيلًا';

  @override
  String get scheduleDeliverNotify => 'يُرسل إشعارًا فقط';

  @override
  String get scheduleNew => 'جدولة جديدة';

  @override
  String get schedulesEmpty => 'لا توجد جدولات ولا مراقبات';

  @override
  String get schedulesEmptyHint =>
      'يضبطها الوكلاء بـ /loop و/schedule، أو يمكنك إنشاء واحدة.';

  @override
  String scheduleOwnedBy(String name) {
    return 'المسؤول: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs تشغيل',
      many: '$runs تشغيلًا',
      few: '$runs تشغيلات',
      two: 'تشغيلان',
      one: 'تشغيل واحد',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips تخطٍّ',
      many: '$skips تخطيًا',
      few: '$skips تخطيات',
      two: 'تخطيان',
      one: 'تخطٍّ واحد',
      zero: 'لا تخطٍّ',
    );
    return '$_temp0، $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'تنتهي $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'محتجزة منذ $time: أُوقفت المحادثة. وتعود إلى التشغيل برسالة تُرسل فيها، أو باستئناف إيقاظاتها المحتجزة.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'التالي: $times';
  }

  @override
  String get schedulesTitle => 'الجدولات';

  @override
  String get schedulesSubtitle => 'جدولات وحلقات ومراقبات توقظ الوكلاء.';

  @override
  String get scheduleWhenLabel => 'متى تعمل';

  @override
  String get scheduleWhenEvery => 'بشكل متكرر، كل…';

  @override
  String get scheduleWhenCron => 'وفق جدول cron';

  @override
  String get scheduleWhenOnceIn => 'مرة واحدة، بعد…';

  @override
  String get scheduleWhenOnceAt => 'مرة واحدة، عند الـ…';

  @override
  String get scheduleDurationLabel => 'الفاصل الزمني';

  @override
  String get scheduleDurationHelp =>
      'استخدم s أو m أو h أو d، مثل 30m أو 1h30m. يبعد التكرار 60 s على الأقل.';

  @override
  String get scheduleDurationInvalid => 'هذه ليست مدة، مثل 30m أو 2h.';

  @override
  String get scheduleHour => 'الساعة';

  @override
  String get scheduleMinute => 'الدقيقة';

  @override
  String get scheduleCronLabel => 'Cron (دقيقة ساعة يوم شهر يوم الأسبوع)';

  @override
  String get scheduleCronInvalid => 'هذا ليس تعبير cron من خمسة حقول يعمل.';

  @override
  String get scheduleTimeInvalid =>
      'هذا ليس وقتًا قادمًا، مثل 09:00 أو 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return 'من 1 إلى $max يومًا.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option ليس خيارًا متاحًا.';
  }

  @override
  String get scheduleLimits => 'الحدود';

  @override
  String get schedulePresetWeekdays => 'أيام الأسبوع الساعة 09:00';

  @override
  String get schedulePresetDaily => 'كل يوم الساعة 09:00';

  @override
  String get schedulePresetHourly => 'كل ساعة، عند الدقيقة صفر';

  @override
  String get scheduleZoneLabel => 'المنطقة الزمنية';

  @override
  String get scheduleZoneHelp =>
      'إذا تُرك فارغًا فالمنطقة الزمنية لمساحة العمل.';

  @override
  String get scheduleZoneInvalid => 'هذه ليست منطقة زمنية، مثل Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'جدولة جديدة';

  @override
  String get scheduleSpaceLabel => 'المساحة';

  @override
  String get scheduleSpaceHint => 'اختر مساحة';

  @override
  String get scheduleConversationLabel => 'المحادثة';

  @override
  String get scheduleConversationHint => 'اختر محادثة';

  @override
  String get scheduleNoteLabel => 'ما يبدأ منه كل تشغيل';

  @override
  String get scheduleNoteHint =>
      'لخّص ما تغيّر طوال الليل، واذكر أي شيء متعطل.';

  @override
  String get scheduleExpiresInDays => 'تنتهي بعد (أيام)';

  @override
  String get scheduleExpiresInDaysHelp => 'فارغ: 30 يومًا، بحد أقصى 365.';

  @override
  String get scheduleMaxRuns => 'حد التشغيلات';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'فارغ: بلا حد، بحد أقصى $max.';
  }

  @override
  String get scheduleCostCap => 'حد التكلفة (بالدولار)';

  @override
  String get scheduleCostCapHelp => 'فارغ: الافتراضي لمساحة العمل.';

  @override
  String get scheduleWhenBusyLabel => 'إذا كان الوكيل مشغولًا';

  @override
  String get scheduleWhenBusyDefault => 'الافتراضي لهذا النوع';

  @override
  String get scheduleDeliverLabel => 'كل تنفيذ';

  @override
  String get scheduleCreate => 'إنشاء الجدولة';

  @override
  String get scheduleExtendTitle => 'تمديد هذه الجدولة';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'تنتهي $current. يمكن أن تبقى حتى $latest كحد أقصى.';
  }

  @override
  String get scheduleExtendDays => 'إضافة أيام';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'يمكن أن تنتهي $latest في أبعد حد.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return 'من 1 إلى $max تشغيلات.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'دولار واحد على الأقل، وحتى $max.';
  }

  @override
  String get scheduleExtend => 'تمديد';

  @override
  String get scheduleRemoveTitle => 'إزالة هذه الجدولة؟';

  @override
  String get scheduleDeleteTitle => 'حذف هذه الجدولة؟';

  @override
  String get scheduleRemoveBody =>
      'تختفي من القائمة. تبقى تشغيلاتها في المحادثة.';

  @override
  String get scheduleDeleteBody =>
      'تتوقف عن العمل نهائيًا. تبقى تشغيلاتها في المحادثة.';

  @override
  String get scheduleRemove => 'إزالة';

  @override
  String get scheduleDelete => 'حذف';

  @override
  String get scheduleOwnerOnly => 'لا يستطيع استئنافها أو تمديدها إلا مالكها.';

  @override
  String get schedulesBackToList => 'كل الجدولات';

  @override
  String get scheduleNoteByAgent => 'ملاحظة كتبها الوكيل';

  @override
  String get scheduleNoteByPerson => 'ملاحظة كتبها شخص';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'ملاحظة عدّلها $name آخر مرة';
  }

  @override
  String get scheduleNoNote => 'لا توجد ملاحظة.';

  @override
  String get schedulePause => 'إيقاف مؤقت';

  @override
  String get scheduleResume => 'استئناف';

  @override
  String get scheduleOpenChainRoot => 'فتح أول جدولة في هذه السلسلة';

  @override
  String get scheduleSectionFacts => 'التفاصيل';

  @override
  String get scheduleFactConversation => 'في';

  @override
  String get scheduleConversationUnknown => 'محادثة لا تستطيع رؤيتها';

  @override
  String get scheduleFactOwner => 'المسؤول';

  @override
  String get scheduleNoOwner => 'لا أحد';

  @override
  String get scheduleFactNextFires => 'الأوقات التالية';

  @override
  String get scheduleFactNext => 'التنفيذ التالي';

  @override
  String get scheduleFactHeld => 'محتجزة';

  @override
  String get scheduleFactLast => 'آخر تنفيذ';

  @override
  String get scheduleFactRuns => 'التشغيلات';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تشغيل، بلا حد',
      many: '$count تشغيلًا، بلا حد',
      few: '$count تشغيلات، بلا حد',
      two: 'تشغيلان، بلا حد',
      one: 'تشغيل واحد، بلا حد',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count من $max تشغيلات';
  }

  @override
  String get scheduleFactSkips => 'التخطيات';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تخطٍّ',
      many: '$count تخطيًا',
      few: '$count تخطيات',
      two: 'تخطيان',
      one: 'تخطٍّ واحد',
      zero: 'لا شيء',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'أُنفق';

  @override
  String get scheduleFactEnds => 'تنتهي';

  @override
  String get scheduleFactWhenBusy => 'إذا كان الوكيل مشغولًا';

  @override
  String get scheduleFactDeliver => 'كل تنفيذ';

  @override
  String get scheduleFactChain => 'السلسلة';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs تشغيل متبقٍ',
      many: '$runs تشغيلًا متبقيًا',
      few: '$runs تشغيلات متبقية',
      two: 'تشغيلان متبقيان',
      one: 'تشغيل واحد متبقٍ',
    );
    return '$_temp0 في السلسلة، وتنتهي $time';
  }

  @override
  String get scheduleFactCreated => 'أُنشئت';

  @override
  String get scheduleSectionHistory => 'أحدث الإيقاظات والتشغيلات';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'في انتظار البدء';

  @override
  String get scheduleRunRunning => 'قيد التشغيل';

  @override
  String get scheduleRunCompleted => 'منتهٍ';

  @override
  String get scheduleRunFailed => 'فشل';

  @override
  String get scheduleNotFound =>
      'هذه الجدولة غير موجودة، أو هي في مساحة لا تستطيع فتحها.';

  @override
  String get improvementCampaignTitle => 'تشغيل تقييم';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'تُشغَّل كل مهمة $repetitions مرة',
      many: 'تُشغَّل كل مهمة $repetitions مرةً',
      few: 'تُشغَّل كل مهمة $repetitions مرات',
      two: 'تُشغَّل كل مهمة مرتين',
      one: 'تُشغَّل كل مهمة مرة واحدة',
    );
    return '$_temp0 بالمهارة الحالية وبالتغيير. ينفق حتى $budget، على حساب مساحة العمل هذه.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'يشغّل التقييم المجموعة بالمهارة الحالية وبالتغيير، حتى الميزانية التي تحددها.';

  @override
  String get improvementCampaignUnavailable =>
      'لا يمكن تشغيل التقييمات على هذا الخادم الآن.';

  @override
  String get improvementCampaignCorpus => 'المجموعة';

  @override
  String get improvementCampaignProvider => 'المزوّد';

  @override
  String get improvementCampaignModel => 'النموذج';

  @override
  String get improvementCampaignRepetitions => 'عدد التشغيلات لكل مهمة';

  @override
  String get improvementCampaignBudget => 'الميزانية (بالدولار)';

  @override
  String improvementCampaignRange(int max) {
    return 'من 1 إلى $max.';
  }

  @override
  String get improvementCampaignStart => 'بدء التقييم';

  @override
  String get improvementRollbackTitle => 'إرجاع هذا التغيير؟';

  @override
  String get improvementRollbackBody =>
      'يعود النص الذي استبدله، ما دام لم يغيّره أحد منذ ذلك.';

  @override
  String get improvementRollback => 'إرجاع';

  @override
  String get improvementRolledBackDone => 'أُرجع.';

  @override
  String get improvementNeedsAdmin =>
      'مسؤول مساحة العمل وحده يستطيع الحسم في هذا، لأنه يغيّر مهارة أو سياسة لمساحة العمل كلها.';

  @override
  String get improvementAdminDecides =>
      'بصفتك مسؤولًا، أنت من يحسم في هذا، لأنه يغيّر مهارة أو سياسة لمساحة العمل كلها.';

  @override
  String get improvementNeedsCampaign =>
      'شغّل تقييمًا ناجحًا قبل قبول تغيير هذه المهارة.';

  @override
  String get improvementsBackToList => 'كل التحسينات';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'قبول';

  @override
  String get improvementAcceptedDone => 'قُبل.';

  @override
  String get improvementReject => 'رفض';

  @override
  String get improvementRejectedDone => 'رُفض.';

  @override
  String get improvementRunEvaluation => 'تشغيل التقييم';

  @override
  String get improvementSectionChange => 'ما الذي يتغيّر';

  @override
  String get improvementTarget => 'الهدف';

  @override
  String improvementScopeLine(String scope) {
    return 'ينطبق على: $scope';
  }

  @override
  String get improvementNewText => 'النص الجديد';

  @override
  String get improvementRemovedText => 'النص المحذوف';

  @override
  String get improvementExpected => 'الأثر المتوقع';

  @override
  String get improvementSectionEvidence => 'الدليل والقرار';

  @override
  String get improvementNoEvidence => 'لا يوجد دليل مرفق.';

  @override
  String get improvementEvidenceRuns => 'التشغيلات';

  @override
  String get improvementEvidenceMessages => 'الرسائل';

  @override
  String improvementOpenMessage(int index) {
    return 'الرسالة $index';
  }

  @override
  String get improvementEvidenceChecks => 'نتائج الفحوص';

  @override
  String get improvementEvaluation => 'التقييم';

  @override
  String get improvementCampaignNone => 'لم يُقيَّم بعد.';

  @override
  String get improvementCampaignRunning => 'التقييم قيد التشغيل.';

  @override
  String get improvementCampaignPassed =>
      'نجح التقييم: اكتمل تشغيله، وحلّ التغيير عددًا من التشغيلات يساوي على الأقل ما حلّته المهارة الحالية، وهذا لا يثبت أنه أفضل. يمكن قبوله.';

  @override
  String get improvementCampaignFailed =>
      'لم ينجح التقييم، أو تغيّرت المهارة بعد قياسها. شغّله من جديد، أو ارفض التغيير.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status بواسطة $name، $time';
  }

  @override
  String get improvementSomeone => 'شخص ما';

  @override
  String improvementExpires(String time) {
    return 'ينتهي $time ما لم يقرر أحد.';
  }

  @override
  String get improvementOpenApplied => 'فتح ما غيّره';

  @override
  String get improvementsTitle => 'التحسينات';

  @override
  String get improvementsSubtitle =>
      'تغييرات اقترحها الوكلاء على ذاكرتهم وملاحظاتهم وسياساتهم ومهاراتهم.';

  @override
  String get improvementsEmpty => 'لا توجد اقتراحات';

  @override
  String get improvementsEmptyHint =>
      'يقترح الوكلاء تحسينات بعد مراجعة عملهم، مثلًا بـ /refine.';

  @override
  String get improvementRowNeedsAdmin => 'يقرر مسؤول';

  @override
  String get improvementNotFound =>
      'هذا الاقتراح غير موجود، أو هو في مساحة لا تستطيع فتحها.';

  @override
  String get dispatchSettingsTitle => 'الجدولات';

  @override
  String get dispatchLimitsLabel => 'حدود الجدولة';

  @override
  String get dispatchLimitsSubtitle =>
      'سقوف لعدد الجدولات والمراقبات التي يجوز للوكلاء امتلاكها، والقيم الافتراضية.';

  @override
  String dispatchLimitRange(int max) {
    return 'من 1 إلى $max';
  }

  @override
  String get dispatchLimitPerConversation => 'لكل محادثة';

  @override
  String get dispatchLimitPerConversationHelp =>
      'الجدولات النشطة أو المتوقفة مؤقتًا التي يجوز لمحادثة واحدة امتلاكها.';

  @override
  String get dispatchLimitPerWorkspace => 'في مساحة العمل';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'الجدولات النشطة أو المتوقفة مؤقتًا في مساحة العمل بأكملها.';

  @override
  String get dispatchLimitCostCap => 'حد التكلفة الافتراضي (بالدولار)';

  @override
  String get dispatchLimitCostCapHelp =>
      'ما يجوز للجدولة إنفاقه إجمالًا إذا لم تضبط حدًا خاصًا بها.';

  @override
  String get dispatchLimitZone => 'المنطقة الزمنية';

  @override
  String get dispatchLimitZoneHelp =>
      'المنطقة التي تُقرأ فيها جدولة cron إذا لم تحدد واحدة، ومنطقة الملخص اليومي.';

  @override
  String get dispatchUnattendedLabel => 'عندما لا يرد أحد';

  @override
  String get dispatchUnattendedSubtitle =>
      'المدة التي ينتظر فيها تشغيل بدأه الخادم شخصًا، ومتى يُرسل الملخص اليومي لما ينتظر.';

  @override
  String get dispatchUnattendedExpiry => 'الطلبات تنتظر (ساعات)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'بعد هذه المدة تُحسب الموافقة مرفوضة، ويُحسب السؤال بلا إجابة. الأهداف المضبوطة على الإجابة عن أسئلتها بنفسها تفعل ذلك بعد 10 دقائق.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return 'من $min إلى $max ساعة';
  }

  @override
  String get dispatchDigestHour => 'الملخص اليومي في (الساعة)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'في $zone، وهي المنطقة الزمنية أعلاه.';
  }

  @override
  String get dispatchDigestHourRange => 'من 0 إلى 23';

  @override
  String get goalRecordCrumb => 'هدف';

  @override
  String get goalNodeNeedsObjective => 'اكتب الغاية.';

  @override
  String get goalNodeContractInvalid =>
      'في العقد حقل تجاوز حده؛ لن يُحفظ حتى يُصحَّح.';

  @override
  String get goalNodeBudget => 'الميزانية (بالدولار)';

  @override
  String get goalNodeBudgetHelp =>
      'أكبر مبلغ يجوز للهدف إنفاقه. عند نفاده يتوقف الهدف محتجزًا لأجل شخص.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'مطلوب: أكثر من 0، وحتى $max.';
  }

  @override
  String get goalNodeMaxRuns => 'حد المقاطع';

  @override
  String get goalNodeMaxRunsHelp =>
      'اختياري. أكبر عدد من المقاطع (تشغيلات الوكيل) يجوز للهدف أخذه.';

  @override
  String get goalNodeDeadline => 'الموعد النهائي (بالساعات)';

  @override
  String get goalNodeDeadlineHelp => 'اختياري. ساعات من بدء الخطوة للهدف.';

  @override
  String goalNodeRange(int max) {
    return 'من 1 إلى $max، أو فارغ.';
  }

  @override
  String get goalNodeContract => 'العقد';

  @override
  String get goalNodeContractHelp =>
      'ما المطلوب للإنجاز: معايير يتحقق منها المراجع، وأوامر يجب أن تنجح.';

  @override
  String get nodeConfigObjective => 'الغاية';

  @override
  String pipelineRunGoalStep(String step) {
    return 'الخطوة $step تعمل على هدف';
  }

  @override
  String get pipelineRunOpenGoal => 'فتح الهدف';

  @override
  String get pipelineRunHeldBudget => 'هذا التشغيل محتجز: بلغ حد تكلفته.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'هذا التشغيل محتجز ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'أُنفق $spent من $cap. ارفع الحد ليستمر التشغيل.';
  }

  @override
  String get pipelineRunRaiseCap => 'رفع الحد';

  @override
  String get pipelineRunRaiseCapTitle => 'رفع سقف تكلفة التشغيل';

  @override
  String get pipelineRunCapRaised => 'رُفع الحد. سيستمر التشغيل قريبًا.';

  @override
  String get goalLaunchChecks => 'الفحوصات';

  @override
  String get goalLaunchChecksHelp =>
      'أوامر يجب أن تنجح قبل أن يستطيع الهدف الانتهاء. اختياري.';

  @override
  String get goalLaunchFresh => 'ابدأ كل مقطع من جديد';

  @override
  String get goalLaunchFreshHelp =>
      'يبدأ كل تشغيل دون سجل المحادثة، ويعتمد على الهدف وملاحظاته فقط.';

  @override
  String get goalLaunchAssume => 'أجب عن أسئلته بنفسه عندما لا يجيب أحد';

  @override
  String get goalLaunchAssumeHelp =>
      'بعد 10 دقائق دون رد، يذكر الوكيل افتراضه ويمضي قدمًا، إذا سمحت شروط التوقف بذلك.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'استُؤنف في $time بعد حد الاستخدام لدى $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'أُلغي في $time. لم يُستأنف بعد حد الاستخدام لدى $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'انتهى في $time دون استئناف بعد حد الاستخدام لدى $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'لم يُستأنف بعد حد الاستخدام لدى $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'رُفض الأمر /$command.';
  }

  @override
  String get improvementRefusalQueued =>
      'مراجعة هذه المحادثة تنتظر التشغيل بالفعل.';

  @override
  String get workRefusalWakeQueueFull =>
      'توجد إيقاظات كثيرة تنتظر هنا بالفعل. حاول مرة أخرى بعد أن يعمل بعضها.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return 'رفع $person حد إنفاق التشغيل من $oldCap إلى $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'شخص ما';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'تعذّر إكمال تغيير مقبول على المهارة $skill، لأن المهارة تغيّرت في الأثناء. أُرجع الاقتراح.';
  }

  @override
  String get workFeedOpenImprovement => 'فتح التحسين';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة محتجزة عند حد الاستخدام',
      many: '$count رسالةً محتجزة عند حد الاستخدام',
      few: '$count رسائل محتجزة عند حد الاستخدام',
      two: 'رسالتان محتجزتان عند حد الاستخدام',
      one: 'رسالة واحدة محتجزة عند حد الاستخدام',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'تُرسل هذه الرسائل عندما يستأنف الشخص الذي يعمل التشغيل لصالحه. إذا لم يُستأنف خلال 7 أيام من إعادة التعيين، تُحتجز لدى هذا الشخص.';

  @override
  String get wakeKindRuleFolded => 'حلّ مكانه حدث لاحق من المراقبة نفسها.';

  @override
  String goalCardWaitingNext(String time) {
    return 'في انتظار ما أعدّه · يتحقق مجددًا بحلول $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'أدخل $max كحدٍّ أقصى.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'صار الحد الآن $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'مجدولة';

  @override
  String get scheduleWakeReasonWatch => 'المراقبة';

  @override
  String get scheduleWakeReasonLimitReset => 'بعد حد الاستخدام';

  @override
  String get scheduleWakeStatePending => 'في الانتظار';

  @override
  String get scheduleWakeStateHeld => 'محتجز';

  @override
  String get scheduleWakeStateClaimed => 'قيد البدء';

  @override
  String get scheduleWakeStateDelivered => 'سُلِّم';

  @override
  String get scheduleWakeStateSkipped => 'تم تخطيه';

  @override
  String get scheduleWakeStateExpired => 'منتهٍ';

  @override
  String get scheduleWakeStateCancelled => 'أُلغي';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'الخروج $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حدث',
      many: '$count حدثًا',
      few: '$count أحداث',
      two: 'حدثان',
      one: 'حدث واحد',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'لا توجد إيقاظات بعد.';

  @override
  String get scheduleWakesOlder => 'عرض الأقدم';

  @override
  String get improvementCandidateStaged =>
      'تُحفظ المهارة المقترحة كمراجعة منفصلة. تقييمها لا يغيّر المهارة الحية، وتتغير المهارة فقط عند قبول الاقتراح.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'يستمر عندما يصل ما ينتظره، أو يتحقق مجددًا في $time إن لم يصل شيء.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'لا يمكن إرسال الرسائل التي يحتجزها إيقاف مؤقت بسبب حد الاستخدام يدويًا أثناء انتظاره.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'لا يمكن إرسال الرسائل التي يحتجزها إيقاف مؤقت بسبب حد الاستخدام يدويًا أثناء انتظاره. يُعاد ضبط الحد في $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'يُعاد تعيين الحد في $time. تُرسل هذه الرسائل عندما يستأنف الشخص الذي يعمل التشغيل لصالحه.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'من $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'من شخص آخر';

  @override
  String get heldSteeringOnlyWriterSends =>
      'لا يستطيع إرسال رسالة محتجزة إلا الشخص الذي كتبها.';

  @override
  String get steeringRefusalNotYours =>
      'هذه الرسائل المحتجزة تخص غيرك. لا يستطيع إرسالها إلا الشخص الذي كتب إحداها.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'في $pairedRuns تشغيل مقترن',
      many: 'في $pairedRuns تشغيلًا مقترنًا',
      few: 'في $pairedRuns تشغيلات مقترنة',
      two: 'في تشغيلين مقترنين',
      one: 'في تشغيل مقترن واحد',
    );
    return '$_temp0، حلّ التغيير $candidateSolved وحلّت المهارة الحالية $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة كان أداؤها أسوأ مع التغيير.',
      many: '$count مهمةً كان أداؤها أسوأ مع التغيير.',
      few: '$count مهام كان أداؤها أسوأ مع التغيير.',
      two: 'مهمتان كان أداؤهما أسوأ مع التغيير.',
      one: 'مهمة واحدة كان أداؤها أسوأ مع التغيير.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة كلّفت أكثر مع التغيير.',
      many: '$count مهمةً كلّفت أكثر مع التغيير.',
      few: '$count مهام كلّفت أكثر مع التغيير.',
      two: 'مهمتان كلّفتا أكثر مع التغيير.',
      one: 'مهمة واحدة كلّفت أكثر مع التغيير.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تشغيل واجه خطأ في الإطار.',
      many: '$count تشغيلًا واجه خطأ في الإطار.',
      few: '$count تشغيلات واجهت خطأ في الإطار.',
      two: 'تشغيلان واجها خطأ في الإطار.',
      one: 'تشغيل واحد واجه خطأ في الإطار.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'لم يكتمل تشغيل التقييم بالكامل.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'ينتهي $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'أوقف $person الجدولة الخاصة بوكيل هذه المحادثة.',
      'other': 'أوقف $person الجدولة الخاصة بـ$agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'يمكن للشخص الذي بدأ تشغيل خط الأنابيب وحده الموافقة على إكمال هذا الهدف.';

  @override
  String get goalCardObjective => 'الغاية';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent من $cap، مع احتساب كل جدولة في سلسلتها';
  }

  @override
  String get ccLoading => 'جارٍ التحميل';

  @override
  String get ccProgress => 'التقدم';

  @override
  String get ccBreadcrumb => 'مسار التنقّل';

  @override
  String get ccDialog => 'مربع حوار';

  @override
  String get ccResize => 'تغيير الحجم';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (غير متحقق منه)';
  }

  @override
  String prRowSelect(String title) {
    return 'تحديد $title';
  }

  @override
  String get prTableSelectAll => 'تحديد كل طلبات السحب';

  @override
  String get generalSectionWakes => 'الإيقاظات';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إيقاظ',
      many: '$count إيقاظًا',
      few: '$count إيقاظات',
      two: 'إيقاظان',
      one: 'إيقاظ واحد',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معلّقة',
      many: '$count معلّقة',
      few: '$count معلّقة',
      two: '2 معلّقتان',
      one: '1 معلّقة',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'تم الإيقاظ بواسطة $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملاحظة',
      many: '$count ملاحظة',
      few: '$count ملاحظات',
      two: 'ملاحظتان',
      one: 'ملاحظة واحدة',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطأ',
      many: '$count خطأ',
      few: '$count أخطاء',
      two: 'خطآن',
      one: 'خطأ واحد',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count مفتوحة';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status بواسطة $actor';
  }

  @override
  String get documents => 'المستندات';

  @override
  String get documentsRecent => 'الأخيرة';

  @override
  String get documentsMine => 'مستنداتي';

  @override
  String get documentsSharedWithMe => 'تمت مشاركتها معي';

  @override
  String get documentsRecentlyDeleted => 'المحذوفة مؤخرًا';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'مستند جديد';

  @override
  String get documentsNewCanvas => 'لوحة رسم جديدة';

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
  String get documentsPinned => 'مثبتة';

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
  String get documentShare => 'مشاركة';

  @override
  String get documentShareMenu => 'مشاركة…';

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
  String get documentRestore => 'استعادة';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'تحرير';

  @override
  String get documentEditorSplit => 'مقسّم';

  @override
  String get documentEditorPreview => 'معاينة';

  @override
  String get documentSaving => 'جارٍ الحفظ…';

  @override
  String get documentSaved => 'تم الحفظ';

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
  String get documentCanvasToolSelect => 'تحديد';

  @override
  String get documentCanvasToolHand => 'يد';

  @override
  String get documentCanvasToolDraw => 'رسم حر';

  @override
  String get documentCanvasToolEraser => 'ممحاة';

  @override
  String get documentCanvasToolArrow => 'سهم';

  @override
  String get documentCanvasToolText => 'نص';

  @override
  String get documentCanvasToolRectangle => 'مستطيل';

  @override
  String get documentCanvasToolEllipse => 'قطع ناقص';

  @override
  String get documentCanvasToolDiamond => 'معيّن';

  @override
  String get documentCanvasToolLine => 'خط';

  @override
  String get documentCanvasToolLaser => 'مؤشر ليزر';

  @override
  String get documentCanvasToolFill => 'التعبئة';

  @override
  String get documentCanvasToolEmbed => 'تضمين';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name كبير جدًا. تستوعب اللوحة ملفات بحجم يصل إلى $megabytes ميغابايت.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'جارٍ رفع $count ملف',
      many: 'جارٍ رفع $count ملفًا',
      few: 'جارٍ رفع $count ملفات',
      two: 'جارٍ رفع ملفين',
      one: 'جارٍ رفع ملفًا واحدًا',
      zero: 'جارٍ رفع $count ملف',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم رفع $count ملف',
      many: 'تم رفع $count ملفًا',
      few: 'تم رفع $count ملفات',
      two: 'تم رفع ملفين',
      one: 'تم رفع ملف واحد',
      zero: 'تم رفع $count ملف',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent من $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'في الانتظار';

  @override
  String get documentCanvasUploadPaused => 'متوقف مؤقتًا';

  @override
  String get documentCanvasUploadPause => 'إيقاف الرفع مؤقتًا';

  @override
  String get documentCanvasUploadResume => 'متابعة الرفع';

  @override
  String get documentCanvasUploadCancel => 'إلغاء الرفع';

  @override
  String get documentCanvasToolLock => 'إبقاء الأداة نشطة بعد الرسم';

  @override
  String get documentCanvasMoreTools => 'أدوات أخرى';

  @override
  String get documentCanvasMoreActions => 'إجراءات أخرى';

  @override
  String get documentCanvasStyle => 'النمط';

  @override
  String get documentCanvasOrder => 'الترتيب';

  @override
  String get documentCanvasBringToFront => 'إحضار إلى الأمام';

  @override
  String get documentCanvasBringForward => 'تقديم خطوة للأمام';

  @override
  String get documentCanvasSendBackward => 'إرسال خطوة للخلف';

  @override
  String get documentCanvasSendToBack => 'إرسال إلى الخلف';

  @override
  String get documentCanvasAlign => 'محاذاة';

  @override
  String get documentCanvasAlignLeft => 'محاذاة إلى اليسار';

  @override
  String get documentCanvasAlignCenterHorizontal => 'توسيط أفقي';

  @override
  String get documentCanvasAlignRight => 'محاذاة إلى اليمين';

  @override
  String get documentCanvasAlignTop => 'محاذاة إلى الأعلى';

  @override
  String get documentCanvasAlignCenterVertical => 'توسيط عمودي';

  @override
  String get documentCanvasAlignBottom => 'محاذاة إلى الأسفل';

  @override
  String get documentCanvasDistributeHorizontal => 'توزيع أفقي';

  @override
  String get documentCanvasDistributeVertical => 'توزيع عمودي';

  @override
  String get documentCanvasGroup => 'تجميع';

  @override
  String get documentCanvasUngroup => 'فك التجميع';

  @override
  String get documentCanvasLink => 'رابط';

  @override
  String get documentCanvasLock => 'قفل';

  @override
  String get documentCanvasUnlock => 'فك القفل';

  @override
  String get documentCanvasStrokeColor => 'لون الحد';

  @override
  String get documentCanvasBackgroundColor => 'لون الخلفية';

  @override
  String get documentCanvasColorTransparent => 'شفاف';

  @override
  String get documentCanvasOpacity => 'العتامة';

  @override
  String get documentCanvasSolid => 'مصمت';

  @override
  String get documentCanvasStrokeWidth => 'سمك الحد';

  @override
  String get documentCanvasWidthThin => 'رفيع';

  @override
  String get documentCanvasWidthMedium => 'متوسط';

  @override
  String get documentCanvasWidthBold => 'سميك';

  @override
  String get documentCanvasWidthExtraBold => 'سميك جداً';

  @override
  String get documentCanvasStrokeStyle => 'نمط الحد';

  @override
  String get documentCanvasStrokeDashed => 'متقطع';

  @override
  String get documentCanvasStrokeDotted => 'منقط';

  @override
  String get documentCanvasEdges => 'الحواف';

  @override
  String get documentCanvasSharp => 'حادة';

  @override
  String get documentCanvasRound => 'مستديرة';

  @override
  String get documentCanvasArrowType => 'نوع السهم';

  @override
  String get documentCanvasArrowSharpElbow => 'كوع حاد';

  @override
  String get documentCanvasArrowheadStart => 'رأس السهم في البداية';

  @override
  String get documentCanvasArrowheadEnd => 'رأس السهم في النهاية';

  @override
  String get documentCanvasArrowheadNone => 'بلا';

  @override
  String get documentCanvasArrowheadBar => 'شريط';

  @override
  String get documentCanvasArrowheadDot => 'نقطة';

  @override
  String get documentCanvasArrowheadTriangle => 'مثلث';

  @override
  String get documentCanvasFont => 'الخط';

  @override
  String get documentCanvasFontNormal => 'عادي';

  @override
  String get documentCanvasFontCode => 'كود';

  @override
  String get documentCanvasFontSize => 'حجم الخط';

  @override
  String get documentCanvasSizeSmall => 'صغير';

  @override
  String get documentCanvasSizeMedium => 'متوسط';

  @override
  String get documentCanvasSizeLarge => 'كبير';

  @override
  String get documentCanvasSizeExtraLarge => 'كبير جداً';

  @override
  String get documentCanvasTextAlign => 'محاذاة النص';

  @override
  String get documentCanvasTextAlignCenter => 'توسيط';

  @override
  String get documentCanvasTextAlignMiddle => 'توسيط عمودي';

  @override
  String get documentCanvasLinkEdit => 'تحرير الرابط';

  @override
  String get documentCanvasFindHint => 'بحث في اللوحة';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current من $total';
  }

  @override
  String get documentCanvasFindNoResults => 'لا توجد نتائج';

  @override
  String get documentCanvasFindPrevious => 'التطابق السابق';

  @override
  String get documentCanvasFindNext => 'التطابق التالي';

  @override
  String get documentCanvasMinimap => 'الخريطة المصغرة';

  @override
  String get documentCanvasMinimapShow => 'إظهار الخريطة المصغرة';

  @override
  String get documentCanvasMinimapHide => 'إخفاء الخريطة المصغرة';

  @override
  String get documentCanvasExitZenMode => 'الخروج من الوضع المركّز';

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
  String get documentRoleOwner => 'مالك';

  @override
  String get documentRoleEditor => 'محرر';

  @override
  String get documentRoleViewer => 'عارض';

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
      'تغيّر هذا المستند في مكان آخر أثناء التحرير. اختر النسخة التي تريد الاحتفاظ بها.';

  @override
  String get documentConflictKeepMine => 'الاحتفاظ بنسختي';

  @override
  String get documentConflictLoadLatest => 'تحميل أحدث نسخة';

  @override
  String get documentSaveFailed => 'لم يُحفظ';

  @override
  String documentBlockHeading(int level) {
    return 'العنوان $level';
  }

  @override
  String get documentBlockCallout => 'ملاحظة مميزة';

  @override
  String get documentImagesFileType => 'الصور';

  @override
  String get documentIconFileText => 'مستند';

  @override
  String get documentIconWorkflow => 'تدفق';

  @override
  String get documentIconRocket => 'إطلاق';

  @override
  String get documentIconLayers => 'البنية';

  @override
  String get documentIconCode => 'كود';

  @override
  String get documentIconTerminal => 'الطرفية';

  @override
  String get documentIconCpu => 'الحوسبة';

  @override
  String get documentIconNetwork => 'الشبكة';

  @override
  String get documentIconBug => 'خلل';

  @override
  String get documentIconShield => 'الأمان';

  @override
  String get documentIconKeyRound => 'المفاتيح';

  @override
  String get documentIconCompass => 'خارطة الطريق';

  @override
  String get documentIconBookMarked => 'الدليل';

  @override
  String get documentIconNotebookText => 'ملاحظات';

  @override
  String get documentIconLightbulb => 'فكرة';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'وكيل';

  @override
  String get documentIconTarget => 'الهدف';

  @override
  String get documentIconFlag => 'محطة';

  @override
  String get documentIconFlame => 'رائج';

  @override
  String get documentIconTrophy => 'إنجاز';

  @override
  String get documentIconUsers => 'الفريق';

  @override
  String get documentIconFolder => 'مجموعة';

  @override
  String get documentIconGlobe => 'عام';

  @override
  String get triggerEventReviewBecameStale => 'أصبحت المراجعة قديمة';

  @override
  String get triggerReviewBecameStaleHelp =>
      'ألغت الإيداعات الجديدة صلاحية مراجعة طلب السحب النشطة.';

  @override
  String get reviewSeverityCritical => 'حرج';

  @override
  String get reviewSeverityMajor => 'كبير';

  @override
  String get reviewSeverityMinor => 'بسيط';

  @override
  String get reviewSeverityTrivial => 'طفيف';

  @override
  String get reviewSeverityInfo => 'معلوماتي';

  @override
  String get reviewVerdictShip => 'جاهز للدمج';

  @override
  String get reviewVerdictHold => 'تعليق';

  @override
  String get reviewVerdictBlock => 'حظر';

  @override
  String get reviewSuggestedChange => 'تغيير مقترح';

  @override
  String get reviewFilters => 'عوامل التصفية';

  @override
  String get reviewClearFilters => 'مسح';

  @override
  String get reviewFindingReply => 'رد';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'ميزات يمكنك تجربتها قبل اكتمالها. يوضّح كل منها ما يحدث لعملك أثناء إيقافها.';

  @override
  String get settingsLabsEmptyTitle => 'لا توجد ميزات للتجربة حاليا';

  @override
  String get settingsLabsEmptyDescription =>
      'تظهر هنا الميزات التي ما زالت قيد الاختبار، ولكل منها مفتاح تشغيل خاص بها. كل ما في هذا الإصدار مفعّل للجميع بالفعل.';

  @override
  String get settingsLabsStageAlpha => 'ألفا';

  @override
  String get settingsLabsStageBeta => 'بيتا';

  @override
  String get settingsMaintenance => 'الصيانة';

  @override
  String get settingsMaintenanceDescription =>
      'التشخيصات والخصوصية والنسخ الاحتياطية والإصدار الذي يعمل عليه هذا الخادم.';

  @override
  String settingsChangedCount(int count) {
    return '$count مُخصَّص';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'استعادة الإعدادات الافتراضية للجهاز';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'هل تريد استعادة الإعدادات الافتراضية للجهاز؟';

  @override
  String get settingsRestoreDeviceDefaultsConfirm =>
      'استعادة الإعدادات الافتراضية';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'جميع الإعدادات هنا على قيمها الافتراضية بالفعل.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'ستعود ميزة Sandboxing للعمل مع الواجهة الخلفية المختارة تلقائيا، وسيبقى الكمبيوتر مستيقظا أثناء عمل الوكلاء، وسيتوقف التسجيل. يبقى الإبلاغ عن الأعطال ومشاركة الفروق كما ضبطتهما. يتغير هذا الجهاز فقط.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'يعود رمز علبة النظام للظهور، ويبقى التطبيق يعمل عند إغلاق النافذة، ويفتح التشغيل عند تسجيل الدخول النافذة. لا يتغير خيار فتح التطبيق عند تسجيل الدخول. يتغير هذا الجهاز فقط.';

  @override
  String get settingsDesktopAppOnly => 'متاح في تطبيق سطح المكتب فقط.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'ثبّت libmpv على هذا الكمبيوتر وأعد تشغيل التطبيق لاختيار مكان تشغيل الصوت.';

  @override
  String get settingsUpdatesComeWithSite =>
      'يشغّل المتصفح الإصدار الذي يقدّمه هذا الموقع، لذلك تصل التحديثات عند تحديث الموقع.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'يعمل حظر المحتوى في القارئ المدمج في تطبيق سطح المكتب.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'القارئ المدمج غير متاح هنا. تُفتح المقالات في متصفحك.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'فعّل حظر الإعلانات والمتتبعات لاستخدام قوائم التصفية.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'فعّل حظر الإعلانات والمتتبعات لاختيار المواقع الموثوقة.';

  @override
  String get notificationsOffSoundReason => 'فعّل الإشعارات لاختيار الصوت.';

  @override
  String get notificationsOffScheduleReason =>
      'فعّل الإشعارات لتحديد وقت وصولها.';

  @override
  String get notificationsOffEventsReason =>
      'فعّل الإشعارات لاختيار الأحداث التي تُرسل إشعارا.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted من $total مكتومة';
  }

  @override
  String get notificationsQuietHoursWindow => 'ساعات';

  @override
  String get notificationsQuietHoursWindowHint =>
      'وقت البداية والنهاية، بنظام 24 ساعة.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'لا يستطيع دعوة الأعضاء إلا مسؤول مساحة العمل.';

  @override
  String get accountPoolNeedsSecondAccount => 'أضف حسابا ثانيا لإعداد التناوب.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'فعّل Sandboxing لاختيار الواجهة الخلفية.';

  @override
  String get settingsPreviewSampleHeading => 'طلب السحب جاهز للمراجعة';

  @override
  String get settingsPreviewSampleBody =>
      'أنهى وكيلان تغييراتهما ونجحت جميع الفحوص.';

  @override
  String get settingsPreviewSampleCaption => 'في انتظار مراجع واحد';

  @override
  String get settingsSearchHint => 'البحث في الإعدادات';

  @override
  String settingsSearchNoResults(String query) {
    return 'لا يوجد إعداد يطابق «$query».';
  }

  @override
  String get settingsSearchClear => 'مسح البحث';

  @override
  String get scmMenuPull => 'السحب';

  @override
  String get scmMenuPush => 'الدفع';

  @override
  String get scmMenuFetch => 'الجلب';

  @override
  String get scmMenuCommitStaged => 'إيداع المُدرَج';

  @override
  String get scmMenuCommitAll => 'إيداع الكل';

  @override
  String get scmMenuUndoLastCommit => 'التراجع عن آخر إيداع';

  @override
  String get scmMenuAmend => 'تعديل الإيداع';

  @override
  String get scmMenuAmendStaged => 'تعديل الإيداع بالمُدرَج';

  @override
  String get scmMenuAmendAll => 'تعديل الإيداع بكل التغييرات';

  @override
  String get scmMenuCopyPatch => 'نسخ كملف تصحيح';

  @override
  String get scmMenuPullPush => 'سحب ودفع';

  @override
  String get scmMenuSync => 'مزامنة';

  @override
  String get scmMenuPullRebase => 'سحب (إعادة تأسيس)';

  @override
  String get scmMenuFetchPrune => 'جلب (تشذيب)';

  @override
  String get scmMenuBranch => 'فرع';

  @override
  String get scmMenuMerge => 'دمج…';

  @override
  String get scmMenuRebase => 'إعادة تأسيس…';

  @override
  String get scmMenuCreate => 'إنشاء…';

  @override
  String get scmMenuRename => 'إعادة تسمية…';

  @override
  String get scmMenuDelete => 'حذف…';

  @override
  String get scmMenuDeleteRemote => 'حذف من البعيد…';

  @override
  String get scmMenuStash => 'تخزين مؤقت';

  @override
  String get scmMenuStashUntracked => 'تخزين مؤقت (مع غير المتعقَّبة)';

  @override
  String get scmMenuStashStaged => 'تخزين المُدرَج مؤقتًا';

  @override
  String get scmMenuStashApplyLatest => 'تطبيق الأحدث';

  @override
  String get scmMenuStashApply => 'تطبيق…';

  @override
  String get scmMenuStashPopLatest => 'استرجاع الأحدث';

  @override
  String get scmMenuStashPop => 'استرجاع…';

  @override
  String get scmMenuStashDrop => 'حذف…';

  @override
  String get scmMenuStashDropAll => 'حذف الكل…';

  @override
  String get scmPickMergeBranch => 'اختر فرعًا للدمج';

  @override
  String get scmPickRebaseBranch => 'اختر فرعًا لإعادة التأسيس عليه';

  @override
  String get scmRenameBranchTitle => 'إعادة تسمية الفرع';

  @override
  String get scmPickDeleteBranch => 'اختر فرعًا للحذف';

  @override
  String get scmPickDeleteRemoteBranch => 'اختر فرعًا بعيدًا للحذف';

  @override
  String get scmCreateTagTitle => 'إنشاء وسم';

  @override
  String get scmTagName => 'اسم الوسم';

  @override
  String get scmTagMessage => 'الرسالة (اختياري)';

  @override
  String get scmPickDeleteTag => 'اختر وسمًا للحذف';

  @override
  String get scmPickDeleteRemoteTag => 'اختر وسمًا للحذف من البعيد';

  @override
  String get scmPickStashApply => 'اختر تخزينًا مؤقتًا للتطبيق';

  @override
  String get scmPickStashPop => 'اختر تخزينًا مؤقتًا للاسترجاع';

  @override
  String get scmPickStashDrop => 'اختر تخزينًا مؤقتًا للحذف';

  @override
  String get scmNoStashes => 'لا توجد تخزينات مؤقتة';

  @override
  String get scmNothingToPick => 'لا شيء للاختيار';

  @override
  String get scmDeleteUnmergedTitle => 'حذف فرع غير مدموج؟';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ يحتوي على إيداعات غير موجودة في أي فرع آخر. حذفه يفقدها.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'حذف الفرع من البعيد؟';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ يُزال من البعيد لجميع المستخدمين.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'حذف الوسم من البعيد؟';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ يُزال من البعيد لجميع المستخدمين.';
  }

  @override
  String get scmDropStashTitle => 'حذف التخزين المؤقت؟';

  @override
  String get scmDropStashBody => 'التغييرات في هذا التخزين المؤقت ستضيع.';

  @override
  String get scmDropAllStashesTitle => 'حذف كل التخزينات المؤقتة؟';

  @override
  String get scmDropAllStashesBody =>
      'ستضيع التغييرات في كل التخزينات المؤقتة لهذه النسخة المحلية.';

  @override
  String get scmDrop => 'حذف';

  @override
  String get scmPulled => 'تم السحب';

  @override
  String get scmUpToDate => 'محدّث بالفعل';

  @override
  String get scmPullFailed => 'فشل السحب';

  @override
  String get scmFetched => 'تم الجلب';

  @override
  String get scmCommitUndone => 'تم التراجع عن آخر إيداع';

  @override
  String scmMerged(String ref) {
    return 'تم دمج ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'تمت إعادة التأسيس على ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'أُعيدت تسميته إلى ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'تم حذف ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'تم حذف ⁨$branch⁩ من البعيد';
  }

  @override
  String scmTagCreated(String tag) {
    return 'تم إنشاء الوسم ⁨$tag⁩';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'تم حذف الوسم ⁨$tag⁩';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'تم حذف الوسم ⁨$tag⁩ من البعيد';
  }

  @override
  String get scmStashed => 'تم التخزين المؤقت';

  @override
  String get scmStashApplied => 'تم تطبيق التخزين المؤقت';

  @override
  String get scmStashDropped => 'تم حذف التخزين المؤقت';

  @override
  String get scmStashesDropped => 'تم حذف كل التخزينات المؤقتة';

  @override
  String get scmStashConflict =>
      'طُبِّق مع تعارضات. حُلّها في الملفات. تم الاحتفاظ بالتخزين المؤقت.';

  @override
  String get scmCommitMessageNeeded => 'أدخل رسالة الإيداع أولًا';

  @override
  String get scmNoPatch => 'لا توجد تغييرات لنسخها';

  @override
  String get scmActionFailed => 'تعذّر على Git تنفيذ ذلك';

  @override
  String get scmRefusalNoWorktree =>
      'هذه المساحة لا تحتوي على نسخة عمل من المستودع';

  @override
  String get scmRefusalDetached => 'اختر فرعًا أولًا';

  @override
  String get scmRefusalInvalidName => 'هذا الاسم غير صالح';

  @override
  String get scmRefusalUnknownRef => 'لم يعد موجودًا';

  @override
  String get scmRefusalExists => 'هذا الاسم مستخدم بالفعل';

  @override
  String get scmRefusalDirty => 'أودِع التغييرات أو تخلَّ عنها أولًا';

  @override
  String get scmRefusalConflict => 'سيسبب تعارضًا، لذلك لم يتغير شيء';

  @override
  String get scmRefusalNothingToUndo => 'لا يوجد إيداع سابق للعودة إليه';

  @override
  String get scmRefusalCurrentBranch => 'انتقل إلى فرع آخر أولًا';

  @override
  String get scmRefusalNotMerged => 'يحتوي الفرع على إيداعات غير مدموجة';

  @override
  String get scmRefusalDefaultBranch => 'لا يمكن حذف الفرع الافتراضي هنا';

  @override
  String get scmRefusalStackLayer => 'هذا الفرع جزء من المكدّس';

  @override
  String get scmRefusalNothingToStash => 'لا توجد تغييرات لتخزينها مؤقتًا';

  @override
  String get scmRefusalSharedStash =>
      'التخزين المؤقت غير متاح في هذه النسخة المحلية';

  @override
  String get scmRefusalTooLarge => 'التغييرات كبيرة جدًا لنسخها';
}
