// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'לא ניתן לשלוח את זה עכשיו: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'התשובה שלך לא נמסרה. ייתכן שכבר נענתה, או שהסוכן הפסיק להמתין.';

  @override
  String get succeeded => 'הצליחה';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'ניסיון חוזר ⁨#$number⁩ · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'מתחילה · $time';
  }

  @override
  String get agentActivityFollowingLive => 'מעקב אחר פעילות חיה';

  @override
  String get agentActivityJumpToLatest => 'עבור לאחרון';

  @override
  String get agentActivityLoadFailed => 'לא ניתן לטעון את הפעילות של הרצה זו';

  @override
  String get agentActivityNotRecorded => 'לא נרשמה פעילות עבור הרצה זו';

  @override
  String get agentActivityNotRecordedHint =>
      'להרצות שהסתיימו לפני שהופעל תיעוד הפעילות אין ציר זמן.';

  @override
  String get agentActivityRunUnavailable => 'הרצה זו אינה זמינה עוד';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'תת-סוכן של $agent';
  }

  @override
  String get agentActivityUnsupported => 'תיעוד פעילות אינו זמין בשרת המחובר';

  @override
  String get agentActivityUnsupportedHint =>
      'הפעל מחדש את האפליקציה כדי שתטען את גרסת השרת העדכנית.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'עדכנו את השרת המחובר והפעילו מחדש את תהליך ⁨cc_server⁩ שלו.';

  @override
  String get agentActivityWaiting => 'ממתין לפעילות…';

  @override
  String get created => 'נוצר';

  @override
  String dictationStart(String shortcut) {
    return 'התחל הכתבה ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'עצירת ההכתבה ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'החזק כדי לדבר ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'שחרר לעצירה';

  @override
  String get dictationFinalizing => 'מסיים…';

  @override
  String get dictationListening => 'מאזין…';

  @override
  String get dictationUnavailable =>
      'הכתבה דורשת מודל קול על מארח השרת. הגדר אחד בהגדרות הקול.';

  @override
  String get dictationFailedToStart => 'לא ניתן להתחיל הכתבה';

  @override
  String get dictationHoldToTalkTitle => 'החזק כדי לדבר';

  @override
  String get dictationHoldToTalkDescription =>
      'החזק את כפתור המיקרופון או את קיצור הדרך כדי להכתיב, ושחרר כדי לעצור. כשהאפשרות כבויה, לחץ פעם אחת כדי להתחיל ושוב כדי לעצור.';

  @override
  String get focusConversation => 'התמקד בשיחה';

  @override
  String get ideAgentActivity => 'פעילות סוכן';

  @override
  String get keybindingPushToTalk => 'לחץ ודבר';

  @override
  String get agentPermissions => 'הרשאות סוכנים';

  @override
  String get agentPermissionsSettingsDescription =>
      'קבע מה סוכנים רשאים לעשות בעצמם, על מה עליהם לשאול קודם ומה אסור להם לעולם — לפי סביבת עבודה או מרחב.';

  @override
  String get agentPermissionsMatrixDescription =>
      'קבע החלטה לכל סוג השפעה. הכללים פועלים במדרג: מרחב גובר על סביבת עבודה, וסביבת עבודה על ערכת המצב. הכלל הספציפי ביותר מנצח.';

  @override
  String get guardrailLoading => 'טוען כללים…';

  @override
  String get guardrailRulesLoadFailed => 'לא ניתן לטעון את כללי ההרשאות.';

  @override
  String get guardrailScopeWorkspace => 'סביבת עבודה';

  @override
  String get guardrailScopeSpace => 'מרחב';

  @override
  String get guardrailSelectSpace => 'בחר מרחב';

  @override
  String get guardrailNoSpaces => 'אין עדיין מרחבים בסביבת עבודה זו.';

  @override
  String get guardrailClassFileDelete => 'מחיקת קובץ';

  @override
  String get guardrailClassFileWriteOutsideWorktree => 'כתיבה מחוץ לעץ העבודה';

  @override
  String get guardrailClassGitCommit => 'יצירת קומיט';

  @override
  String get guardrailClassGitPush => 'דחיפה למאגר מרוחק';

  @override
  String get guardrailClassPrCreate => 'פתיחת בקשת משיכה';

  @override
  String get guardrailClassPrPublish => 'עדכון בקשת משיכה או מיזוגה';

  @override
  String get guardrailClassVendorSyncWrite => 'כתיבה למערכת מעקב חיצונית';

  @override
  String get guardrailClassNetworkEgress => 'גישה לרשת';

  @override
  String get guardrailClassSecretAccess => 'קריאת סוד';

  @override
  String get guardrailClassPackageInstall => 'התקנת חבילה';

  @override
  String get guardrailClassProcessSpawn => 'הרצת תהליך';

  @override
  String get guardrailClassWorkspaceMutation => 'שינוי מבנה סביבת העבודה';

  @override
  String get guardrailClassEnclosureControl => 'שליטה במתחם מבודד (תחנה)';

  @override
  String get navRigs => 'תחנות';

  @override
  String get rigsUnsupportedServer =>
      'שרת זה אינו יכול לארח משטחי rig. יש לבדוק את דרישות המארח עבור המחשב שבו ברצונך להשתמש.';

  @override
  String get rigSurfaceComputer => 'מחשב';

  @override
  String get rigSurfaceBrowser => 'דפדפן';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'סימולטור iOS';

  @override
  String get rigSurfaceAppWindow => 'חלון יישום';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return '⁨$engine⁩ חד-פעמי, מבודד מהמחשב שלך. פתח מנוע נוסף כדי להשוות את אותו עמוד זה לצד זה.';
  }

  @override
  String get rigPhaseReady => 'מוכנה';

  @override
  String get rigPhaseStarting => 'בהפעלה';

  @override
  String get rigPhaseParked => 'מושהית';

  @override
  String get rigPhaseClosing => 'נסגרת';

  @override
  String get rigPhaseClosed => 'סגורה';

  @override
  String get rigPhaseFailed => 'נכשלה';

  @override
  String get rigPhaseUnknown => 'לא ידוע';

  @override
  String get rigNotAccelerated => 'באמולציה';

  @override
  String get rigAudioListen => 'האזן למכונה';

  @override
  String get rigAudioMute => 'השתק את המכונה';

  @override
  String get rigYouHaveControl => 'השליטה בידיך';

  @override
  String get rigBackendAvailable => 'זמין';

  @override
  String get rigBackendUnavailable => 'לא זמין';

  @override
  String get rigEgressNotEnforced =>
      'הרשת אינה מבודדת במנגנון הרצה זה — הוא מנהל את הקישוריות שלו בעצמו.';

  @override
  String get rigStartMachine => 'הפעל את המכונה';

  @override
  String get rigStartHint =>
      'מפעיל VM חד-פעמי שאתה והסוכנים שלך חולקים בשיחה זו. הוא מושמד עם סגירתו, ודבר בתוכו אינו נוגע במחשב שלך.';

  @override
  String get rigStartAndroidHint =>
      'מתחבר לאמולטור Android שכבר פועל בשרת. הגישה לרשת אינה מבודדת.';

  @override
  String get rigStartIosHint =>
      'יוצר סימולטור iOS זמני בשרת macOS. הוא נמחק כשסביבת הבדיקה נסגרת; הגישה לרשת אינה מבודדת.';

  @override
  String get rigTechnicalDetails => 'פרטים טכניים';

  @override
  String get rigStopMachine => 'עצור את המכונה';

  @override
  String get rigHomeButton => 'בית';

  @override
  String get rigRotateClockwise => 'סיבוב עם כיוון השעון';

  @override
  String get rigRotateCounterclockwise => 'סיבוב נגד כיוון השעון';

  @override
  String get rigTakeScreenshot => 'צילום מסך';

  @override
  String get rigScreenshotSaved => 'צילום המסך נשמר';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'לא ניתן לשמור את צילום המסך: ⁨$error⁩';
  }

  @override
  String get rigSurfaceUnavailable => 'שרת זה אינו יכול לארח מכונה מסוג זה.';

  @override
  String get rigTabNeedsConversation =>
      'פתח שיחה קודם — מכונה שייכת לשיחה אחת, כך שאתה והסוכנים שלך רואים את אותו מסך.';

  @override
  String get ideMenuSectionTools => 'כלים';

  @override
  String get ideMenuSectionMachines => 'מכונות';

  @override
  String get ideMenuSectionReopen => 'פתח מחדש';

  @override
  String get ideMenuSearchHint => 'חיפוש';

  @override
  String get ideMenuNoMatches => 'אין התאמות';

  @override
  String get rigMenuComputer => 'מחשב';

  @override
  String get rigMenuBrowser => 'דפדפן';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'סימולטור iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'לסגור את $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'המכונה ממשיכה לרוץ ברקע — פתח אותה מחדש בכל עת מסרגל הצד. כבה אותה במקום זאת כדי לפנות את הזיכרון שלה עכשיו.';

  @override
  String get ideCloseKeepBodyShell =>
      'הפקודה ממשיכה לרוץ ברקע — פתח את המעטפת מחדש בכל עת מסרגל הצד. סיים אותה במקום זאת כדי לעצור את מה שהיא עושה עכשיו.';

  @override
  String get ideCloseKeepBodyAgent =>
      'הסוכן ממשיך לעבוד ברקע — פתח את השיחה מחדש בכל עת מסרגל הצד. עצור אותו במקום זאת כדי לסיים את ההרצה עכשיו.';

  @override
  String get ideCloseKeepRunning => 'השאר פועל';

  @override
  String get ideCloseShutDownMachine => 'כבה';

  @override
  String get ideCloseEndShell => 'סיים מעטפת';

  @override
  String get ideCloseStopAgent => 'עצור סוכן';

  @override
  String get rigsSettingsSubtitle =>
      'מה שרת זה מסוגל להפעיל, תמונות הבסיס שהוא צריך והמכונות שרצות כעת';

  @override
  String get rigsCapabilitiesTitle => 'שרת זה';

  @override
  String get rigInstallIosAutomation => 'התקנת גשר האוטומציה של iOS';

  @override
  String get rigInstallingIosAutomation => 'גשר האוטומציה של iOS מותקן…';

  @override
  String get rigIosAutomationInstalled => 'גשר האוטומציה של iOS הותקן';

  @override
  String get rigsImagesTitle => 'תמונות בסיס';

  @override
  String get rigsImagesHint =>
      'כל תחנה מופעלת מאחת מתמונות הבסיס הללו, לקריאה בלבד. כל הפעלה כותבת לשכבת-על זמנית, כך שתחנה אחת לעולם לא תשנה את נקודת ההתחלה של הבאה אחריה.';

  @override
  String get rigsRunningTitle => 'רצות כעת';

  @override
  String get rigsNoneRunning => 'אין מכונות רצות.';

  @override
  String get rigsCustomImagesTitle => 'תמונות מותאמות אישית (סביבת עבודה זו)';

  @override
  String get rigsCustomImagesHint =>
      'הפנה את הטרמינל (VM) או הדפדפן (VM) לתמונה משלך — הרחב את ברירות המחדל עם הכלים שהפרויקט שלך צריך, או השתמש בכל תמונה תואמת מ-registry. מכונות חדשות ישתמשו בה; מכונות רצות שומרות על שלהן. עיין במדריך התחנות כדי לדעת מה תמונה חייבת לספק.';

  @override
  String get rigsCustomTerminalImageLabel => 'תמונת טרמינל (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'תמונת דפדפן (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'לדוגמה ⁨ghcr.io/acme/dev-shell:1.2⁩ — השאר ריק לברירת המחדל';

  @override
  String get rigsCustomImageInvalid =>
      'הזן הפניית registry כגון ⁨repo/name:tag⁩. נתיבים מקומיים וארכיונים אינם מותרים.';

  @override
  String get rigsCustomImageSaved =>
      'נשמר. מכונות חדשות יופעלו מתמונה זו; מכונות רצות שומרות על שלהן.';

  @override
  String get rigsEgressTitle => 'תעבורה יוצאת מהדפדפן (סביבת עבודה זו)';

  @override
  String get rigsEgressHint =>
      'מארחים נוספים שהדפדפן המבודד רשאי לגשת אליהם — אחד בכל שורה: מארח מדויק (⁨api.example.com⁩) או תו כללי לתת-הדומיינים שלו (⁨*.example.com⁩). אתר המוצר נשאר מותר בכל מקרה. מכונות חדשות מקבלות את הרשימה; מכונות רצות שומרות על מה שאיתו הופעלו.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"⁨$host⁩\" אינו ערך מארח חוקי.';
  }

  @override
  String get rigsEgressSaved =>
      'נשמר. מכונות דפדפן חדשות יאפשרו את המארחים האלה; מכונות רצות שומרות על שלהן.';

  @override
  String get rigImageInstalled => 'מותקנת';

  @override
  String get rigImageNotDownloaded => 'לא הורדה';

  @override
  String get rigImageNotPublished => 'לא פורסמה';

  @override
  String get rigImageNotPublishedHint =>
      'טרם פורסמה תמונה עבור זה, כך שאין מה להוריד. ייבא תמונת דיסק תואמת כדי להפעיל זאת.';

  @override
  String get rigImageDownload => 'הורד';

  @override
  String get rigImageDownloading => 'מוריד…';

  @override
  String get rigImageImport => 'ייבא';

  @override
  String get rigImageImportMessage =>
      'נתיב לתמונת דיסק ⁨qcow2⁩ במערכת הקבצים של השרת. היא מועתקת אל מחסן התמונות, כך שהקובץ יכול לזוז לאחר מכן.';

  @override
  String get rigConnectingStream => 'מתחבר לתחנה';

  @override
  String get rigStreamNotAllowed => 'אין לך גישה לתחנה זו.';

  @override
  String get rigStreamNotRunning => 'תחנה זו כבר אינה רצה.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'תצוגה חיה דורשת ⁨ffmpeg⁩ על מארח זה. התקן ⁨ffmpeg⁩ ופתח מחדש את הכרטיסייה.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'תצוגה חיה דורשת הקלטת מסך. אשרו זאת ל-Control Center בהגדרות המערכת ופתחו מחדש את הכרטיסייה.';

  @override
  String get rigStreamEnded => 'התצוגה החיה הסתיימה.';

  @override
  String get rigStreamFailed => 'לא ניתן לפתוח את התצוגה החיה.';

  @override
  String get rigStreamDisconnected => 'אין חיבור לשרת.';

  @override
  String rigDropSendingOne(String name) {
    return 'מעתיק את \"⁨$name⁩\" אל המכונה…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'מעתיק $count קבצים אל המכונה…';
  }

  @override
  String get rigTerminalDropSending => 'מעתיק אל המכונה…';

  @override
  String get rigTerminalPasteImage => 'התמונה שהודבקה נשמרה במכונה';

  @override
  String get rigPortsTitle => 'פורטים מועברים';

  @override
  String get rigPortsTooltip => 'פורטים פתוחים בתוך מכונה זו';

  @override
  String get rigPortsEmpty =>
      'שום דבר לא מאזין עדיין. הפעל שרת בטרמינל — שרת פיתוח בפורט 3000 יופיע כאן.';

  @override
  String get rigPortsAdd => 'הוסף פורט';

  @override
  String get rigPortsAddHint => 'פורט אורח להעברה (לדוגמה 3000)';

  @override
  String get rigPortsAutoForward => 'העברת פורטים אוטומטית';

  @override
  String get rigPortsCopyUrl => 'העתק URL מקומי';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'הועתק ⁨$url⁩';
  }

  @override
  String get rigPortsStopForward => 'הפסק העברה';

  @override
  String get rigPortsExposeLan => 'שתף ברשת המקומית';

  @override
  String get rigPortsLanPrivate => 'מקומי בלבד';

  @override
  String get rigPortsLanShared => 'ברשת';

  @override
  String get rigPortsSetDomain => 'הגדר דומיין דפדפן (⁨.test⁩)';

  @override
  String get rigPortsDomainHint =>
      'דומיין עבור הדפדפן (VM), לדוגמה ⁨myapp.test⁩ — נגיש שם, לא על המארח';

  @override
  String get rigPortsProcessUnknown => 'תהליך לא ידוע';

  @override
  String get rigPortsInactive => 'לא מאזין';

  @override
  String get rigPortsTooltipHost => 'פורטים פתוחים במסוף הזה';

  @override
  String get rigPortsEmptyHost =>
      'עדיין אין האזנה במסוף הזה. הפעילו שרת והוא יופיע כאן.';

  @override
  String get rigPortsAddHintHost => 'פורט למיפוי (למשל 5173)';

  @override
  String get rigPortsLocalPortHint => 'פורט מקומי (אופציונלי)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port בדפדפן (מכונה וירטואלית)';
  }

  @override
  String get rigPortsDestBrowserUnreachable =>
      'דפדפן (מכונה וירטואלית) לא מחובר';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port ב-Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android לא מחובר';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נותרו $count תמונות בסיס להורדה',
      many: 'נותרו $count תמונות בסיס להורדה',
      two: 'נותרו שתי תמונות בסיס להורדה',
      one: 'נותרה תמונת בסיס אחת להורדה',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'אפשר';

  @override
  String get guardrailDecisionPrompt => 'שאל קודם';

  @override
  String get guardrailDecisionDeny => 'חסום';

  @override
  String get guardrailSourceThisScope => 'טווח זה';

  @override
  String get guardrailSourceDefault => 'ברירת מחדל מובנית';

  @override
  String get guardrailSourcePreset => 'ערכת מצב';

  @override
  String get guardrailSourceInherited => 'בירושה';

  @override
  String get guardrailClearToInherited => 'נקה לערך שבירושה';

  @override
  String get guardrailWhatIf => 'מה אם?';

  @override
  String get guardrailWhatIfDescription =>
      'בדוק כיצד הכללים הנוכחיים יכריעו פעולה, לפי אותו היגיון שהסוכנים כפופים לו.';

  @override
  String get guardrailProbeActionLabel => 'פעולה';

  @override
  String get guardrailProbeCommandLabel => 'פקודה (אופציונלי)';

  @override
  String get guardrailProbeCommandHint => 'לדוגמה ⁨git push origin main⁩';

  @override
  String get guardrailProbeSpaceLabel => 'מרחב (אופציונלי)';

  @override
  String get guardrailProbeNone => 'ללא';

  @override
  String get guardrailProbeModeLabel => 'מצב';

  @override
  String get guardrailProbeResult => 'תוצאה';

  @override
  String get guardrailProbeSource => 'מקור:';

  @override
  String get guardrailAdapterHarness => 'מנגנון הרצה מובנה';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'עלות';

  @override
  String obsStatDelegatedCost(String amount) {
    return '⁨+$amount⁩ בהאצלה';
  }

  @override
  String get obsStatDuration => 'משך';

  @override
  String get obsStatTokens => 'אסימונים';

  @override
  String get obsStatTools => 'כלים';

  @override
  String get openAgentActivity => 'פתח פעילות';

  @override
  String get navCalendar => 'לוח שנה';

  @override
  String get serverConnection => 'חיבור לשרת';

  @override
  String get serverModeLocal => 'הרץ באפליקציה זו';

  @override
  String get serverModeLocalDescription =>
      'Control Center מריץ שרת משלו במחשב זה ומחזיק בנתונים שלך באופן מקומי.';

  @override
  String get serverRemoteUrl => 'כתובת URL של השרת';

  @override
  String get serverRemoteDeviceId => 'מזהה מכשיר';

  @override
  String get serverRemotePairingKey => 'מפתח צימוד';

  @override
  String get serverRemotePairingKeyHint => 'הדבק את מפתח הצימוד מהשרת המרוחק';

  @override
  String get serverSetupInviteCode => 'קוד הזמנה';

  @override
  String get serverSetupInviteCodeHint =>
      'הדבק קוד הזמנה חד-פעמי (השאר ריק כדי להשתמש במפתח צימוד)';

  @override
  String get serverDiscoveryTooltip => 'מצא שרתים ברשת שלך';

  @override
  String get serverDiscoveryTitle => 'שרתים ברשת שלך';

  @override
  String get serverDiscoverySearching => 'מחפש שרתים…';

  @override
  String get serverDiscoveryEmpty =>
      'לא נמצאו שרתים. ודא שהשרת רץ ושמכשיר זה יכול להגיע אליו, ואז חפש שוב.';

  @override
  String get serverDiscoveryRefresh => 'חפש שוב';

  @override
  String get serverListActive => 'פעיל';

  @override
  String get serverListSwitch => 'החלף';

  @override
  String get serverListAddTitle => 'הוסף שרת';

  @override
  String get serverListRemoveActiveHint => 'עבור לשרת אחר לפני הסרת שרת זה.';

  @override
  String get serverSwitchFailedTitle => 'לא ניתן להחליף שרת';

  @override
  String get serverListInsecureBadge => 'לא מאובטח';

  @override
  String get connectionPathLocal => 'מקומי';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'מכבה';

  @override
  String get shutdownSubtitle => 'סוגר את השרת המקומי';

  @override
  String get shutdownServiceApprovals => 'אישורים';

  @override
  String get shutdownServiceBackgroundJobs => 'משימות רקע';

  @override
  String get shutdownServiceScheduler => 'מתזמן משימות';

  @override
  String get shutdownServiceCalendar => 'סנכרון לוח שנה';

  @override
  String get shutdownServiceWeather => 'מזג אוויר';

  @override
  String get shutdownServiceSoundscape => 'נוף צלילי';

  @override
  String get shutdownServiceMeetings => 'פגישות';

  @override
  String get shutdownServiceVoiceModels => 'מודלי קול';

  @override
  String get shutdownServiceNetworking => 'רשת';

  @override
  String get shutdownServicePresence => 'נוכחות';

  @override
  String get shutdownServiceDataSync => 'סנכרון נתונים';

  @override
  String get shutdownServiceDeviceRelay => 'ממסר מכשירים';

  @override
  String get shutdownServiceMcpConnections => 'חיבורי MCP';

  @override
  String get shutdownServiceCodeEditors => 'עורכי קוד';

  @override
  String get serverSharingTitle => 'שתף שרת זה';

  @override
  String get serverSharingDescription =>
      'הפוך שרת זה לנגיש מהמכשירים האחרים שלך. שום דבר אינו חשוף לציבור אלא אם תפעיל מנהרה למטה. הזמנות צימוד מטמיעות אוטומטית את הכתובות הנוכחיות של השרת — צור אותן תחת הגדרות סביבת העבודה.';

  @override
  String get serverSharingUnavailable => 'בקרות שיתוף אינן זמינות בשרת זה.';

  @override
  String get serverSharingMdnsLabel => 'גילוי ברשת מקומית';

  @override
  String get serverSharingMdnsOn => 'מפרסם שרת זה ברשת המקומית שלך (mDNS)';

  @override
  String get serverSharingMdnsOff => 'לא מפרסם ברשת המקומית שלך (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'מנהרה';

  @override
  String get serverSharingTunnelHelper =>
      'הפעלת מנהרה הופכת שרת זה לנגיש מהאינטרנט. חשיפה ציבורית היא בהסכמה בלבד וכבויה כברירת מחדל.';

  @override
  String get serverSharingProviderOff => 'כבוי';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'כתובת URL ציבורית';

  @override
  String get serverSharingTunnelStarting => 'מפעיל את המנהרה…';

  @override
  String serverSharingTunnelError(String error) {
    return 'שגיאת מנהרה: ⁨$error⁩';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'המנהרה פעילה. גש אליה דרך שם המארח שהגדרת ב-DNS.';

  @override
  String get serverSharingRelayLabel => 'ממסר';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'הועבר בממסר החודש: ⁨$amount⁩';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'חיבורי ממסר פעילים: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'לא ניתן לעדכן את השיתוף';

  @override
  String get pairNewClient => 'צמד לקוח חדש';

  @override
  String get pairClientNameHint => 'תן שם ללקוח זה (למשל מחשב נייד לעבודה)';

  @override
  String get pairClientTypeWeb => 'דפדפן אינטרנט';

  @override
  String get pairClientTypeDesktop => 'אפליקציית שולחן עבודה';

  @override
  String get pairClientTypePhone => 'טלפון';

  @override
  String get pairAction => 'צמד';

  @override
  String get revoke => 'בטל גישה';

  @override
  String get pairCredentialsIntro =>
      'חבר את הלקוח החדש באמצעות הפרטים האלה, או פתח בו את הקישור.';

  @override
  String get pairLinkLabel => 'קישור';

  @override
  String get pairScanQr => 'סרוק קוד QR זה במצלמת הטלפון שלך כדי לצמד אותו.';

  @override
  String get pairServerUnreachableTitle => 'לא נגיש';

  @override
  String get pairServerUnreachable =>
      'מכשירים אחרים אינם יכולים להגיע לשרת זה ישירות, ולכן לקוח חדש לא יכול להתחבר. הגדר את כתובת ה-URL הציבורית של השרת כדי לצמד לקוחות נוספים.';

  @override
  String get serverSetupRunLocal => 'הרץ באפליקציה זו';

  @override
  String get serverSetupConnect => 'התחבר';

  @override
  String get serverSetupInvalidUrl =>
      'הזן כתובת שרת חוקית מסוג ⁨ws://⁩ או ⁨wss://⁩.';

  @override
  String get serverSetupCouldNotConnect => 'לא ניתן להתחבר';

  @override
  String get serverSetupErrorUnreachable =>
      'לא הצלחנו להגיע לשרת. ודא שהוא רץ ושמכשיר זה יכול להגיע אליו (אותה רשת או ממסר).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'זהות השרת אינה תואמת לזו השמורה במכשיר זה. אם השרת הותקן מחדש או אופס, הסר את השרת השמור וצמד שוב.';

  @override
  String get serverSetupErrorAuthRejected =>
      'השרת דחה מכשיר זה. ודא שמפתח הצימוד ומזהה המכשיר תואמים למה שהשרת הנפיק.';

  @override
  String get serverSetupErrorInviteRejected =>
      'קוד ההזמנה אינו חוקי או שפג תוקפו. בקש קוד חדש.';

  @override
  String get serverSetupErrorGeneric =>
      'משהו השתבש בעת ההתחברות. הרחב את הפרטים הטכניים למטה למידע נוסף.';

  @override
  String get serverSetupErrorDetails => 'פרטים טכניים';

  @override
  String get serverActivityTitle => 'פעילות השרת';

  @override
  String get serverActivityStarting => 'מפעיל את השרת המקומי…';

  @override
  String get serverActivityConnecting => 'מתחבר לשרת…';

  @override
  String get serverActivityStartFailed => 'לא ניתן להפעיל את השרת';

  @override
  String get serverActivityDownloadFailed => 'ההורדה נכשלה';

  @override
  String get serverActivityStatusUnavailable => 'לא ניתן לקרוא את מצב המודל';

  @override
  String get serverActivityPreparingModel => 'מכין את המודל…';

  @override
  String get serverActivityPortInUse =>
      'יציאת השרת כבר נמצאת בשימוש. עצור את התהליך האחר או בחר יציאה אחרת בהגדרות השרת.';

  @override
  String get serverActivityStartFailedHint =>
      'בדוק את הפרטים הטכניים ונסה שוב דרך הגדרת השרת.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד $count',
      many: 'עוד $count',
      two: 'עוד שניים',
      one: 'עוד אחד',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אירועים',
      many: '$count אירועים',
      two: 'שני אירועים',
      one: 'אירוע אחד',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'כווץ אירועי יום שלם';

  @override
  String get calendarExpandAllDay => 'הרחב אירועי יום שלם';

  @override
  String get calendarViewMonth => 'חודש';

  @override
  String get calendarViewWeek => 'שבוע';

  @override
  String get calendarViewAgenda => 'סדר יום';

  @override
  String get calendarConnectGoogle => 'חבר את Google Calendar';

  @override
  String get calendarConnectDescription =>
      'סנכרן את Google Calendar שלך כדי לראות אירועים כאן ולקבל התראות לפני שפגישות מתחילות.';

  @override
  String get calendarDisconnect => 'נתק';

  @override
  String get calendarReconnect => 'חבר מחדש';

  @override
  String get calendarEmptyNoEvents => 'אין אירועים בטווח זה';

  @override
  String get calendarJoinMeet => 'הצטרף לפגישה';

  @override
  String get calendarJoinAndRecord => 'הצטרפות והקלטה';

  @override
  String get calendarRecordFailed => 'לא ניתן להתחיל את ההקלטה';

  @override
  String get calendarFromCalendar => 'מלוח השנה';

  @override
  String get calendarLinkedMeeting => 'פגישה מקושרת';

  @override
  String get calendarToday => 'היום';

  @override
  String get calendarAllDay => 'כל היום';

  @override
  String calendarWeekNumber(int number) {
    return 'שבוע $number';
  }

  @override
  String get calendarPreviousPeriod => 'הקודם';

  @override
  String get calendarNextPeriod => 'הבא';

  @override
  String calendarLastSynced(String time) {
    return 'סונכרן $time';
  }

  @override
  String get calendarNeverSynced => 'טרם סונכרן';

  @override
  String get calendarSyncing => 'מסנכרן…';

  @override
  String get calendarViewDay => 'יום';

  @override
  String get calendarShow => 'הצג';

  @override
  String get calendarHide => 'הסתר';

  @override
  String get calendarRsvpGoing => 'מגיע?';

  @override
  String get calendarRsvpYes => 'כן';

  @override
  String get calendarRsvpNo => 'לא';

  @override
  String get calendarRsvpMaybe => 'אולי';

  @override
  String get calendarRsvpFailed => 'לא ניתן לעדכן את התשובה שלך';

  @override
  String get calendarNewEvent => 'אירוע חדש';

  @override
  String get calendarComposerTitleHint => 'הוסף כותרת';

  @override
  String get calendarComposerStarts => 'מתחיל';

  @override
  String get calendarComposerEnds => 'מסתיים';

  @override
  String get calendarComposerDate => 'תאריך';

  @override
  String get calendarComposerEndDate => 'יום אחרון';

  @override
  String get calendarComposerGuestsHint => 'הוסף אורחים לפי אימייל';

  @override
  String get calendarComposerMeet => 'הוסף קישור ל-Google Meet';

  @override
  String get calendarComposerLocationHint => 'הוסף מיקום';

  @override
  String get calendarComposerDescriptionHint => 'הוסף תיאור';

  @override
  String get calendarComposerCalendar => 'לוח שנה';

  @override
  String get calendarComposerTitleRequired => 'הוסף כותרת כדי לשמור את האירוע';

  @override
  String get calendarComposerInvalidGuests =>
      'אחת מכתובות האימייל של האורחים אינה תקינה';

  @override
  String get calendarComposerEndBeforeStart =>
      'האירוע חייב להסתיים אחרי שהוא מתחיל';

  @override
  String get calendarComposerSaveFailed => 'לא ניתן ליצור את האירוע. נסה שוב.';

  @override
  String get calendarComposerGuestsNotified =>
      'האורחים מקבלים הזמנה באימייל מ-Google.';

  @override
  String get calendarDeleteEvent => 'מחק אירוע';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'למחוק את “$title”?';
  }

  @override
  String get calendarDeleteConfirmBody => 'הוא יוסר מ-Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'הוא יוסר מ-Google Calendar, וכל האורחים יקבלו הודעה על ביטולו.';

  @override
  String get calendarDeleteConfirmInvite =>
      'הוא יוסר מלוח השנה שלך בלבד. המארגן והאורחים האחרים ישמרו אותו.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'רק המופע הזה יימחק; שאר הסדרה תישאר.';

  @override
  String get calendarDeleteFailed => 'לא ניתן למחוק את האירוע. נסה שוב.';

  @override
  String get calendarMoveFailed =>
      'לא ניתן להזיז את האירוע. הוא חזר למקומו המקורי.';

  @override
  String get activityCreatedCalendarEvent => 'יצר אירוע בלוח שנה';

  @override
  String get activityMovedCalendarEvent => 'הזיז אירוע בלוח שנה';

  @override
  String get activityDeletedCalendarEvent => 'מחק אירוע מלוח שנה';

  @override
  String get calendarAddAccount => 'הוסף חשבון לוח שנה';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'חברו חשבון Google כדי לסנכרן אירועים למרחב הזה. לוחות השנה האלה הם שלך כאן.';

  @override
  String get calendarSyncNow => 'סנכרן עכשיו';

  @override
  String get calendarNoWorkspace => 'בחר סביבת עבודה כדי לצפות בלוח השנה שלה';

  @override
  String get notificationMeetingStartsSoon => 'פגישה מתחילה בקרוב';

  @override
  String get notifyMeetingStartsSoon => 'כאשר פגישה מלוח השנה עומדת להתחיל';

  @override
  String get notificationCalendarAuthExpiredTitle => 'לוח השנה נותק';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'חבר מחדש את ⁨$email⁩ כדי לחדש את הסנכרון';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'חבר מחדש את לוח השנה כדי לחדש את הסנכרון';

  @override
  String get notifyCalendarAuthExpired => 'כאשר חשבון לוח שנה דורש חיבור מחדש';

  @override
  String get notificationRigStatusChanged => 'עדכוני מתחם מבודד';

  @override
  String get notifyRigStatusChanged =>
      'כאשר מתחם מבודד עובר השתלטות, נסגר אוטומטית או נכשל';

  @override
  String get notificationRigTakenOver => 'השתלטות על מתחם מבודד';

  @override
  String get notificationRigTakenOverBody =>
      'אדם שולט במכונה; הסוכן יכול לצפות אך לא לפעול.';

  @override
  String get notificationRigReleased => 'השליטה במתחם המבודד שוחררה';

  @override
  String get notificationRigReleasedBody => 'המכונה חזרה לידי הסוכן.';

  @override
  String get notificationRigReclaimed => 'מתחם מבודד נסגר אוטומטית';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'הוא עמד ללא פעילות, ולכן המכונה נסגרה כדי לפנות זיכרון.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'הוא הגיע למגבלת הזמן שלו ונסגר.';

  @override
  String get notificationRigFailed => 'המתחם המבודד נכשל';

  @override
  String get notificationRigFailedBody =>
      'ההיפרוויזור קרס מתחתיו. פתח מחדש את המכונה כדי להמשיך.';

  @override
  String get calendarAlertLeadTime => 'זמן התראה מראש';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'כמה זמן לפני פגישה לשלוח לך התראה';

  @override
  String calendarConnectedAs(String email) {
    return 'מחובר בתור ⁨$email⁩';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count משתתפים';
  }

  @override
  String get calendarEventLabel => 'אירוע';

  @override
  String get calendarRecurring => 'אירוע חוזר';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'מארגן';

  @override
  String get calendarYou => 'אתה';

  @override
  String get calendarShowFewer => 'הצג פחות';

  @override
  String get calendarRsvpAwaiting => 'ממתין';

  @override
  String calendarParticipantsCount(int count) {
    return '$count משתתפים';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'הצג את כל $count המשתתפים';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count כן';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count לא';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count אולי';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count ממתינים';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count דקות';
  }

  @override
  String get openInEditorPrompt => 'באיזה עורך לפתוח?';

  @override
  String openInIde(String editor) {
    return 'פתח ב-⁨$editor⁩';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'לא ניתן לפתוח את ⁨$editor⁩: ⁨$error⁩';
  }

  @override
  String get profileSearchHint => 'חפש בקשות משיכה…';

  @override
  String get stopAgentRun => 'עצור הרצה';

  @override
  String get stopAgentRunConfirm => 'לעצור הרצה זו? עבודה שבתהליך תאבד.';

  @override
  String get inProgress => 'בתהליך';

  @override
  String get drafts => 'טיוטות';

  @override
  String get sortOldest => 'הישן ביותר';

  @override
  String get sortLargest => 'הגדול ביותר';

  @override
  String get prFilterTooltip => 'סינון';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מסננים פעילים',
      many: '$count מסננים פעילים',
      two: 'שני מסננים פעילים',
      one: 'מסנן פעיל אחד',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'הוסף מסנן…';

  @override
  String get prFilterFieldHint => 'סינון…';

  @override
  String get prFilterCategoryStatus => 'סטטוס';

  @override
  String get prFilterCategoryAuthor => 'מחבר';

  @override
  String get prFilterCategoryReviewer => 'סוקרים';

  @override
  String get prFilterCategoryContent => 'תוכן';

  @override
  String get prFilterCategoryRepoOwner => 'בעלי המאגר';

  @override
  String get prFilterCategoryRepoName => 'שם המאגר';

  @override
  String get prFilterCategoryOpenedDate => 'תאריך פתיחה';

  @override
  String get prFilterCategoryUpdatedDate => 'תאריך עדכון';

  @override
  String get prFilterQuickToReview => 'מהיר לסקירה';

  @override
  String get prFilterClearAll => 'נקה מסננים';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count בקשות משיכה',
      many: '$count בקשות משיכה',
      two: 'שתי בקשות משיכה',
      one: 'בקשת משיכה אחת',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אפשרויות שאינן תואמות אף בקשת משיכה',
      many: '$count אפשרויות שאינן תואמות אף בקשת משיכה',
      two: 'שתי אפשרויות שאינן תואמות אף בקשת משיכה',
      one: 'אפשרות אחת שאינה תואמת אף בקשת משיכה',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'הכותרת או הגוף מכילים…';

  @override
  String get prFilterNoOptions => 'אין אפשרויות תואמות';

  @override
  String get prFilterChipIs => 'הוא';

  @override
  String get prFilterChipIsAnyOf => 'הוא אחד מתוך';

  @override
  String get prFilterChipContains => 'מכיל';

  @override
  String get prFilterChipSince => 'מאז';

  @override
  String get prFilterAddFilterButton => 'הוסף מסנן';

  @override
  String prFilterClearCategory(String category) {
    return 'נקה מסנן $category';
  }

  @override
  String get prFilterCurrentUser => 'המשתמש הנוכחי';

  @override
  String get prStatusDraft => 'טיוטה';

  @override
  String get prStatusOpen => 'פתוחה';

  @override
  String get prStatusInReview => 'בסקירה';

  @override
  String get prStatusChangesRequested => 'התבקשו שינויים';

  @override
  String get prStatusApproved => 'אושרה';

  @override
  String get prStatusMerged => 'מוזגה';

  @override
  String get prStatusClosed => 'נסגרה';

  @override
  String get prDateWindowDay => 'לפני יום';

  @override
  String get prDateWindowThreeDays => 'לפני 3 ימים';

  @override
  String get prDateWindowWeek => 'לפני שבוע';

  @override
  String get prDateWindowMonth => 'לפני חודש';

  @override
  String get prDateWindowThreeMonths => 'לפני 3 חודשים';

  @override
  String get prDateWindowSixMonths => 'לפני 6 חודשים';

  @override
  String get prDateWindowYear => 'לפני שנה';

  @override
  String get prDisplayOptions => 'אפשרויות תצוגה';

  @override
  String get prDisplayGrouping => 'קיבוץ';

  @override
  String get prDisplayOrdering => 'מיון';

  @override
  String get prDisplayShowDrafts => 'הצג טיוטות';

  @override
  String get prDisplayMergedWindow => 'חלון מיזוגים';

  @override
  String get prDisplayMergedWindowDay => 'היממה האחרונה';

  @override
  String get prDisplayMergedWindowWeek => 'השבוע האחרון';

  @override
  String get prDisplayMergedWindowMonth => 'החודש האחרון';

  @override
  String get prDisplayProperties => 'מאפייני תצוגה';

  @override
  String get prGroupingRepository => 'מאגר';

  @override
  String get prGroupingAuthor => 'מחבר';

  @override
  String get prGroupingStatus => 'סטטוס';

  @override
  String get prGroupingNone => 'ללא קיבוץ';

  @override
  String get prPropertyRepository => 'מאגר';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'ענף';

  @override
  String get prPropertyUpdated => 'עודכן';

  @override
  String get prPropertyAuthor => 'מחבר';

  @override
  String get prPropertyChecks => 'בדיקות';

  @override
  String get prPropertyDiff => 'הבדלים';

  @override
  String get prPropertyComments => 'תגובות';

  @override
  String get keybindingOpenFilterMenu => 'פתח את תפריט הסינון';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נבחרו $count',
      many: 'נבחרו $count',
      two: 'נבחרו שניים',
      one: 'נבחר אחד',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'סיכום';

  @override
  String get kbMove => 'מעבר';

  @override
  String get kbSearch => 'חיפוש';

  @override
  String get kbViewed => 'נצפה';

  @override
  String get kbCollapse => 'כיווץ';

  @override
  String get appearance => 'מראה';

  @override
  String get appearanceSettingsDescription => 'ערכת נושא, שפה וטיפוגרפיה.';

  @override
  String get notificationsSettingsDescription =>
      'בחר אילו אירועי סוכנים וסביבת עבודה יתריעו לך.';

  @override
  String get advanced => 'מתקדם';

  @override
  String get accounts => 'חשבונות';

  @override
  String get mcpServers => 'שרתי MCP';

  @override
  String get remoteControlAndDevices => 'שליטה מרחוק ומכשירים';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'צמד טלפונים והגדר את שרת השליטה מרחוק.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'מודלי הדיבור וזיהוי הדוברים ששרת זה מארח.';

  @override
  String get needsSetupLabel => 'דורש הגדרה';

  @override
  String get collapseSidebar => 'כווץ סרגל צד';

  @override
  String get expandSidebar => 'הרחב סרגל צד';

  @override
  String get filterSpacesHint => 'סנן מרחבים';

  @override
  String noSpacesMatch(String query) {
    return 'אין מרחבים תואמים ל-\"$query\"';
  }

  @override
  String get privacy => 'פרטיות';

  @override
  String get sendDiffContentTitle => 'שלח תוכן diff למתאם ה-AI';

  @override
  String get diffSharingOnSubtitle =>
      'שורות diff גולמיות נכללות בהנחיות הסוכנים לסקירה מעמיקה יותר.';

  @override
  String get diffSharingOffSubtitle =>
      'סוכנים משתמשים רק במטא-נתונים מובנים (נתיבי קבצים, מספרי שורות, תיאור ה-PR); שום קוד גולמי אינו יוצא מהאפליקציה.';

  @override
  String get errorReportingTitle => 'שתף דוחות קריסה';

  @override
  String get errorReportingOnSubtitle =>
      'נתוני אבחון של קריסות, שגיאות וביצועים נשלחים כדי לעזור בתיקון באגים.';

  @override
  String get errorReportingOffSubtitle =>
      'האבחון כבוי. לא נשלחים דוחות קריסה או שגיאות.';

  @override
  String get onboardingDiagnosticsTitle => 'עזור לשפר את Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'שלח נתוני אבחון של קריסות, שגיאות וביצועים כדי שנוכל לתקן בעיות מהר יותר. ניתן לשנות זאת בכל עת בהגדרות ← פרטיות.';

  @override
  String get usageAnalyticsTitle => 'שתף נתוני שימוש';

  @override
  String get usageAnalyticsOnSubtitle =>
      'כל הלקוחות של שרת זה שולחים אירועי שימוש בכינוי בדוי (מסכים, פעולות, ספירות). לעולם לא שמות, תוכן הודעות, נתיבי קבצים או כתובות דוא״ל.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'נתוני השימוש כבויים. אף לקוח של שרת זה אינו שולח אירועי שימוש.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'הלקוחות של שרת זה שולחים אירועי שימוש בכינוי בדוי. רק מפעיל השרת יכול לשנות זאת.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'נתוני השימוש כבויים בשרת זה. רק מפעיל השרת יכול לשנות זאת.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'שלח אירועי שימוש בכינוי בדוי מכל הלקוחות של שרת זה כדי שנדע אילו תכונות עוזרות. לעולם לא שמות, תוכן הודעות, נתיבי קבצים או כתובות דוא״ל. ניתן לשנות זאת בכל עת בהגדרות ← פרטיות.';

  @override
  String get blocked => 'חסום';

  @override
  String get idle => 'לא פעיל';

  @override
  String get noRunsYet => 'אין הרצות עדיין';

  @override
  String get copyPath => 'העתק נתיב';

  @override
  String get copyRelativePath => 'העתק נתיב יחסי';

  @override
  String get nameRequired => 'נדרש שם';

  @override
  String get import => 'ייבא';

  @override
  String watchVideoOn(String provider) {
    return 'צפה בסרטון ב-⁨$provider⁩';
  }

  @override
  String get branchTemplate => 'תבנית שם ענף';

  @override
  String get branchTemplateDescription =>
      'תבנית לענף שנוצר כאשר כרטיס מופעל בעץ עבודה מבודד.';

  @override
  String branchTemplatePreview(String example) {
    return 'לדוגמה: ⁨$example⁩';
  }

  @override
  String get deletePipelineRun => 'מחק הרצת צינור עבודה';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'למחוק הרצה זו של \"$pipeline\"? לא ניתן לבטל פעולה זו.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'שגיאה במחיקת הרצת צינור עבודה: ⁨$error⁩';
  }

  @override
  String get deleteTicket => 'מחק כרטיס';

  @override
  String get ticketStartNeedsSpace => 'אין מרחב לעבוד בו';

  @override
  String get ticketStartWithAi => 'התחל עם AI';

  @override
  String get ticketOpenConversation => 'פתח שיחה';

  @override
  String get ticketStartNoModelTitle => 'אין מודל ברירת מחדל';

  @override
  String get ticketStartNoModelBody =>
      'התחלת כרטיס עם AI משתמשת במודל ברירת המחדל של סביבת העבודה, ולא נקבע מודל כזה. בחר מודל בהגדרות, ואז התחל שוב.';

  @override
  String get ticketStartOpenModels => 'פתח הגדרות מודלים';

  @override
  String deleteTicketConfirm(String title) {
    return 'למחוק את \"$title\"? לא ניתן לבטל פעולה זו.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'שגיאה במחיקת כרטיס: ⁨$error⁩';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'למחוק את \"$name\"? מאגרים מקושרים בדיסק לא ייפגעו.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'שגיאה במחיקת סביבת עבודה: ⁨$error⁩';
  }

  @override
  String get indexCode => 'אינדוקס קוד';

  @override
  String get indexNoGrammars => 'דקדוקי הקוד אינם מותקנים';

  @override
  String get indexFailed => 'האינדוקס נכשל';

  @override
  String indexedSymbolsCount(int count) {
    return '$count סמלים נוספו לאינדקס';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'כיצד למזג כאשר למפתח הפלט הזה כבר יש ערך';

  @override
  String get nodeConfigTimeoutMs => 'זמן קצוב (ms)';

  @override
  String get nodeConfigRetryAttempts => 'ניסיונות חוזרים';

  @override
  String get nodeConfigContinueOnFail => 'המשך אם שלב זה נכשל';

  @override
  String get nodeConfigOutputSchema => 'סכמת פלט (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp => 'סכמת JSON שפלט השלב חייב לעמוד בה';

  @override
  String get nodeConfigBackupRetentionDays => 'מחיקת גיבויים ישנים מ־(ימים)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'רק גיבויים של סביבת עבודה זו יימחקו. יש להזין מספר ימים חיובי.';

  @override
  String get diffLineDisplay => 'שורות ארוכות ב-diff';

  @override
  String get diffLineDisplayDescription => 'גלישת שורות ארוכות או גלילה אופקית';

  @override
  String get diffLineWrap => 'גלישה';

  @override
  String get diffLineScroll => 'גלילה אופקית';

  @override
  String get actions => 'פעולות';

  @override
  String get activate => 'הפעלה';

  @override
  String get activity => 'פעילות';

  @override
  String get activitySearchHint => 'חיפוש בפעילות';

  @override
  String get activityNoMatches => 'אין פעילות שתואמת את הסינון';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end מתוך $total';
  }

  @override
  String get activityPreviousPage => 'העמוד הקודם';

  @override
  String get activityNextPage => 'העמוד הבא';

  @override
  String get activityNetworkLocal => 'מארח מקומי';

  @override
  String activityFilterIp(String ip) {
    return 'IP ⁨$ip⁩';
  }

  @override
  String activityFilterCountry(String country) {
    return 'מדינה $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'שמר את הלוגו של סביבת העבודה';

  @override
  String activityVerbCreated(String target) {
    return 'יצר $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'עדכן $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'מחק $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'הוסיף $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'הסיר $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'הזמין $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'שינה $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'התחיל $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'עצר $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'כתב $target';
  }

  @override
  String get activityTargetAgent => 'סוכן';

  @override
  String get activityTargetTicket => 'כרטיס';

  @override
  String get activityTargetWorkspace => 'סביבת עבודה';

  @override
  String get activityTargetRepository => 'מאגר';

  @override
  String get activityTargetMember => 'חבר';

  @override
  String get activityTargetInvite => 'הזמנה';

  @override
  String get activityTargetSpace => 'מרחב';

  @override
  String get activityTargetMessage => 'הודעה';

  @override
  String get activityTargetCache => 'מטמון';

  @override
  String get activityTargetFile => 'קובץ';

  @override
  String get activityTargetPipeline => 'פייפליין';

  @override
  String get activityTargetProvider => 'ספק';

  @override
  String get activityTargetModel => 'מודל';

  @override
  String get activityTargetSkill => 'מיומנות';

  @override
  String get activityTargetTodo => 'משימה';

  @override
  String get activityTargetMeeting => 'פגישה';

  @override
  String get activityTargetProject => 'פרויקט';

  @override
  String get activityTargetTeam => 'צוות';

  @override
  String get activityTargetDevice => 'מכשיר';

  @override
  String get activityTargetPreference => 'העדפה';

  @override
  String get activityTargetBudget => 'תקציב';

  @override
  String activityVerbApproved(String target) {
    return 'אישר $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'העביר $target לארכיון';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'הקצה $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'גיבה $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'ביטל $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'ניקה $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'סגר $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'ביצע קומיט של $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'דחס $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'השלים $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'חיבר $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'המשיך $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'ניתק $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'שיגר $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'ריקן $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'רשם $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'העריך $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'ייבא $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'התקין $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'עצר בכוח $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'סימן $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'מיזג $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'פתח $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'השהה $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'תשאל $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'הכין $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'עיבד $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'פרסם $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'שכלל $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'רענן $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'רשם $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'שינה שם של $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'סידר מחדש $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'הגיב ל$target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'שחזר $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'חידש $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'ניסה שוב $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'החזיר $target לקדמותו';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'סקר $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'הריץ $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'בחר $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'שלח $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'העביר $target ל־staging';
  }

  @override
  String activityVerbSteered(String target) {
    return 'כיוון $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'הגיש $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'סנכרן $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'שינה את המצב של $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'הסיר את ההתקנה של $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'הוציא $target מ־staging';
  }

  @override
  String get activityTargetActionPolicy => 'מדיניות פעולות';

  @override
  String get activityTargetGoalRun => 'הרצת יעד';

  @override
  String get activityTargetRunLog => 'יומן הרצה';

  @override
  String get activityTargetWorkingMemory => 'זיכרון עבודה';

  @override
  String get activityTargetRoutingPolicy => 'מדיניות ניתוב';

  @override
  String get activityTargetAutonomy => 'אוטונומיה';

  @override
  String get activityTargetCalendar => 'לוח שנה';

  @override
  String get activityTargetChecker => 'בודק';

  @override
  String get activityTargetEditor => 'עורך';

  @override
  String get activityTargetConfirmation => 'אישור';

  @override
  String get activityTargetTunnel => 'מנהרה';

  @override
  String get activityTargetConversation => 'שיחה';

  @override
  String get activityTargetCredentials => 'פרטי גישה';

  @override
  String get activityTargetDictation => 'הכתבה';

  @override
  String get activityTargetAgentRun => 'הרצת סוכן';

  @override
  String get activityTargetEvalSuite => 'חבילת הערכה';

  @override
  String get activityTargetWorker => 'worker';

  @override
  String get activityTargetWorktree => 'עץ עבודה';

  @override
  String get activityTargetMcpServer => 'שרת MCP';

  @override
  String get activityTargetMemoryAccessGrant => 'הרשאת גישה לזיכרון';

  @override
  String get activityTargetMemoryDomain => 'תחום זיכרון';

  @override
  String get activityTargetMemoryFact => 'עובדת זיכרון';

  @override
  String get activityTargetMemoryPolicy => 'מדיניות זיכרון';

  @override
  String get activityTargetFeed => 'פיד';

  @override
  String get activityTargetNote => 'פתק';

  @override
  String get activityTargetPipelineRun => 'הרצת פייפליין';

  @override
  String get activityTargetPipelineTrigger => 'טריגר פייפליין';

  @override
  String get activityTargetPlan => 'תוכנית';

  @override
  String get activityTargetPullRequest => 'בקשת משיכה';

  @override
  String get activityTargetReview => 'סקירה';

  @override
  String get activityTargetProcess => 'תהליך';

  @override
  String get activityTargetProviderPolicy => 'מדיניות ספק';

  @override
  String get activityTargetReaction => 'ריאקציה';

  @override
  String get activityTargetReviewSpace => 'מרחב סקירה';

  @override
  String get activityTargetReviewStudio => 'סטודיו סקירה';

  @override
  String get activityTargetServerData => 'נתוני שרת';

  @override
  String get activityTargetSoundscape => 'נוף צלילי';

  @override
  String get activityTargetSession => 'סשן';

  @override
  String get activityTargetTerminal => 'טרמינל';

  @override
  String get activityTargetTicketLink => 'קישור כרטיס';

  @override
  String get activityTargetTicketSync => 'סנכרון כרטיסים';

  @override
  String get activityTargetProfile => 'פרופיל';

  @override
  String get activityTargetVoiceProfile => 'פרופיל קול';

  @override
  String get activityTargetWeather => 'תחזית מזג אוויר';

  @override
  String get activityTargetWorkProduct => 'תוצר עבודה';

  @override
  String get activityChangedMemberRole => 'שינה תפקיד של חבר';

  @override
  String get activityChangedMemberRepoAccess => 'שינה גישת מאגרים של חבר';

  @override
  String get activityRefreshedWeather => 'רענן את תחזית מזג האוויר';

  @override
  String get activitySetWeatherLocation => 'הגדיר את מיקום מזג האוויר';

  @override
  String get activityClearedWeatherLocation => 'ניקה את מיקום מזג האוויר';

  @override
  String get activityMarkedAllArticlesRead => 'סימן את כל הכתבות כנקראו';

  @override
  String get activityMarkedArticleRead => 'סימן כתבה כנקראה';

  @override
  String get activityUpdatedSavedArticle => 'עדכן כתבה שמורה';

  @override
  String get activityTookOverSession => 'השתלט על הסשן';

  @override
  String get activityHandedBackSession => 'החזיר את השליטה בסשן';

  @override
  String get activityCommittedAndPushed => 'ביצע קומיט ודחף';

  @override
  String get activityBackedUpServer => 'גיבה את נתוני השרת';

  @override
  String get activityRespondedToInvitation => 'הגיב להזמנה לאירוע';

  @override
  String get activityDisconnectedCalendar => 'ניתק את לוח השנה';

  @override
  String get activityMarkedFileViewed => 'סימן קובץ כנצפה';

  @override
  String get activityRespondedToApproval => 'הגיב לבקשת אישור';

  @override
  String get activityChangedTunnel => 'שינה את הגדרת המנהרה';

  @override
  String get activitySentMessageToAgent => 'שלח הודעה לסוכן';

  @override
  String get activityOpenedReviewSpace => 'פתח את מרחב הסקירה';

  @override
  String get activityOpenedStandingConversation => 'פתח את השיחה הקבועה';

  @override
  String get activityStartedRecording => 'התחיל את ההקלטה';

  @override
  String get activityStoppedRecording => 'עצר את ההקלטה';

  @override
  String get activityToggledMcpServer => 'שינה את מצב שרת ה־MCP';

  @override
  String get activitySavedApiKey => 'שמר מפתח API';

  @override
  String get activityRemovedProviderCredential => 'הסיר פרטי גישה של ספק';

  @override
  String get activityUpdatedLinkedRepos => 'עדכן את המאגרים המקושרים';

  @override
  String get activityUnlinkedRepo => 'ביטל קישור של מאגר';

  @override
  String get activityUpdatedActionItem => 'עדכן פריט פעולה';

  @override
  String get activityAdoptedFirstModelPick =>
      'נבחר מודל שהפך לברירת המחדל של סביבת העבודה';

  @override
  String adRulesCount(int count) {
    return '$count כללי פרסומות';
  }

  @override
  String get adapter => 'מתאם';

  @override
  String get adapters => 'מתאמים';

  @override
  String get adaptersAutoDetected =>
      'מריצי סוכנים שזוהו אוטומטית במחשב זה. התקינו כלי CLI חסרים כדי להפעיל מריצים נוספים.';

  @override
  String get add => 'הוספה';

  @override
  String get addAComment => 'הוספת תגובה';

  @override
  String get addAReaction => 'הוספת ריאקציה';

  @override
  String get addASuggestion => 'הוספת הצעה';

  @override
  String get addEmoji => 'הוספת אימוג׳י';

  @override
  String get addFeed => 'הוספת פיד';

  @override
  String get addressBarHint => 'הזינו כתובת URL';

  @override
  String get addFromFile => 'הוספה מקובץ';

  @override
  String get addGif => 'הוספת GIF';

  @override
  String get addLocalCheckoutDescription =>
      'הוסיפו עותק מקומי כדי להתחיל לעבוד עליו מסביבת העבודה הזו.';

  @override
  String get addRepository => 'הוספת מאגר';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הוספת $count מאגרים',
      many: 'הוספת $count מאגרים',
      two: 'הוספת $count מאגרים',
      one: 'הוספת מאגר',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'עיינו בתיקיות במחשב שמריץ את השרת ובחרו את מאגרי ה־Git לרישום.';

  @override
  String get selectThisFolder => 'בחירת תיקייה זו';

  @override
  String get deselectThisFolder => 'ביטול בחירת תיקייה זו';

  @override
  String get goUp => 'למעלה';

  @override
  String get noSubfoldersHere => 'אין כאן תיקיות משנה';

  @override
  String get notAGitRepository => 'תיקייה זו אינה מאגר Git.';

  @override
  String get addToken => 'הוספת אסימון גישה';

  @override
  String get addWorkspace => 'הוספת סביבת עבודה';

  @override
  String get addWorkspaceEllipsis => 'הוספת סביבת עבודה…';

  @override
  String get added => 'נוסף';

  @override
  String get addingEllipsis => 'מוסיף…';

  @override
  String get agent => 'סוכן';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שיחות',
      many: '$count שיחות',
      two: '$count שיחות',
      one: '$count שיחה',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פועלים',
      two: '$count פועלים',
      one: '1 פועל',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'הצג שיחות-משנה';

  @override
  String get conversationHideChildren => 'הסתר שיחות-משנה';

  @override
  String conversationTreeMenu(String title) {
    return 'אפשרויות עבור $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'פתח את $parent';
  }

  @override
  String get childConversationParent => 'שיחת הורה';

  @override
  String get childConversationClose => 'סגירה';

  @override
  String get childConversationTask => 'משימה';

  @override
  String get agentName => 'שם הסוכן';

  @override
  String get agents => 'סוכנים';

  @override
  String get usersMentionSection => 'אנשים';

  @override
  String get ticketsMentionSection => 'כרטיסים';

  @override
  String get pullRequestsMentionSection => 'בקשות משיכה';

  @override
  String get meetingsMentionSection => 'פגישות';

  @override
  String get entityRefTicketFallback => 'כרטיס';

  @override
  String get entityRefPrFallback => 'בקשת משיכה';

  @override
  String get entityRefMeetingFallback => 'פגישה';

  @override
  String get aiReview => 'סקירת AI';

  @override
  String get all => 'הכול';

  @override
  String get allCommits => 'כל הקומיטים';

  @override
  String get allSources => 'כל המקורות';

  @override
  String get allow => 'אפשר';

  @override
  String get apiKeys => 'מפתחות API';

  @override
  String get appFont => 'גופן האפליקציה';

  @override
  String get appLogLevelDebugDescription => 'מוסיף מעקבים מפורטים – לפיתוח.';

  @override
  String get appLogLevelDebugLabel => 'דיבאג';

  @override
  String get appLogLevelErrorDescription => 'רק שגיאות וחריגות לא צפויות.';

  @override
  String get appLogLevelErrorLabel => 'שגיאה';

  @override
  String get appLogLevelInfoDescription => 'מוסיף הודעות סטטוס ומחזור חיים.';

  @override
  String get appLogLevelInfoLabel => 'מידע';

  @override
  String get appLogLevelNoneDescription => 'ללא פלט קונסולה כלל.';

  @override
  String get appLogLevelNoneLabel => 'ללא';

  @override
  String get appLogLevelVerboseDescription =>
      'הכול. רועש מאוד – לשימוש בדיבאג בלבד.';

  @override
  String get appLogLevelVerboseLabel => 'מפורט';

  @override
  String get appLogLevelWarningDescription =>
      'מוסיף אזהרות ותקלות שניתן להתאושש מהן.';

  @override
  String get appLogLevelWarningLabel => 'אזהרה';

  @override
  String get appearanceLanguage => 'מראה ושפה';

  @override
  String get apply => 'החלה';

  @override
  String get approve => 'אישור';

  @override
  String get quickApprovePullRequest => 'אשר בקשת משיכה זו';

  @override
  String get githubBotAccount => 'בוט';

  @override
  String get agentApprovalRequired => 'נדרש אישור';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד $count ממתינות',
      many: 'עוד $count ממתינות',
      two: 'עוד $count ממתינות',
      one: 'עוד פעולה אחת ממתינה',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'אושר';

  @override
  String get articleNoun => 'מאמר';

  @override
  String get articlesSubscribed => 'כתבות מכל הפידים שאתם מנויים עליהם.';

  @override
  String get askAi => 'שאל את ה־AI';

  @override
  String get askAiReviewDescription => 'בקשו מה־AI לסקור את ה־PR הזה';

  @override
  String get assignees => 'אחראים';

  @override
  String get attachImage => 'צירוף תמונה';

  @override
  String get audioInput => 'כניסת שמע';

  @override
  String get audioOutput => 'יציאת שמע';

  @override
  String get authenticationToken => 'אסימון גישה';

  @override
  String get autoRecommended => 'אוטומטי (מומלץ)';

  @override
  String get available => 'זמין';

  @override
  String get back => 'חזרה';

  @override
  String get backLabel => 'חזרה';

  @override
  String get backend => 'בקאנד';

  @override
  String get blockAdsTrackers => 'חסימת פרסומות, רכיבי מעקב ובאנרים של עוגיות';

  @override
  String get blocking => 'חוסם';

  @override
  String get bookmarkLabel => 'סימנייה';

  @override
  String get briefDescription => 'תיאור קצר';

  @override
  String get bugLabel => 'באג';

  @override
  String get bundledDefaultsNeverUpdated =>
      'ברירות מחדל מובנות — לא עודכנו מעולם';

  @override
  String get cancel => 'ביטול';

  @override
  String get cancelEdit => 'ביטול עריכה';

  @override
  String get categoryNavigation => 'ניווט';

  @override
  String get change => 'שינוי';

  @override
  String get changesRequested => 'התבקשו שינויים';

  @override
  String get spacesMentionSection => 'מרחבים';

  @override
  String get checkForUpdates => 'בדיקת עדכונים';

  @override
  String get checking => 'בודק';

  @override
  String get checkingEllipsis => 'בודק…';

  @override
  String get chooseAppFont => 'בחירת גופן האפליקציה';

  @override
  String get chooseCodeFont => 'בחירת גופן הקוד';

  @override
  String get clear => 'ניקוי';

  @override
  String get clickToRetry => 'לחצו כדי לנסות שוב';

  @override
  String get close => 'סגירה';

  @override
  String get closeEsc => 'סגירה (Esc)';

  @override
  String get closeReader => 'סגירת תצוגת הקריאה';

  @override
  String get closed => 'סגור';

  @override
  String get codeFont => 'גופן קוד';

  @override
  String get codeFontLigatures => 'ליגטורות בגופן הקוד';

  @override
  String get codeFontLigaturesDescription =>
      'הצגת ליגטורות תכנות (=>, !=, ->) כסימנים משולבים בקוד ובדיפים';

  @override
  String get markdownTabSize => 'גודל Tab';

  @override
  String get markdownTabSizeDescription =>
      'מספר הרווחים שמקש Tab מכניס בעת כתיבת Markdown';

  @override
  String get collapse => 'כיווץ';

  @override
  String get commandPalette => 'לוח פקודות';

  @override
  String get commandPaletteOrgMembers => 'חברי הארגון';

  @override
  String get commandPaletteBrowseTeam => 'עיון בצוות';

  @override
  String get commandPaletteBrowseTeamDesc => 'הצגת כל חברי הארגון';

  @override
  String get compactDone => 'השיחה נדחסה. היסטוריה מוקדמת קופלה לתוך סיכום.';

  @override
  String get compactNothing => 'אין עדיין מה לדחוס. השיחה עדיין קצרה.';

  @override
  String get compactBusy => 'סוכן עדיין עובד. דחסו כשהתור הנוכחי יסתיים.';

  @override
  String get compactUnavailable => 'דחיסה אינה זמינה בשרת זה.';

  @override
  String get commandsMentionSection => 'פקודות';

  @override
  String get comment => 'תגובה';

  @override
  String get commentOnThisFile => 'הוספת תגובה לקובץ זה';

  @override
  String get commented => 'הגיב';

  @override
  String get commits => 'קומיטים';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'מציג את $loaded הקומיטים האחרונים מתוך $total';
  }

  @override
  String get prCloneProgressCloningTitle => 'שיבוט המאגר';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'PR זה משנה $fileCount קבצים, מעבר למגבלת ה־API של GitHub. משבט את המאגר מקומית…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'PR זה חורג ממגבלת הקבצים של ה־API של GitHub. משבט את המאגר מקומית…';

  @override
  String get prCloneProgressFetchingTitle => 'אחזור refs של ה־PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'מאחזר את ענף הבסיס ואת ה־head ref של ה־PR…';

  @override
  String get prCloneProgressComputingTitle => 'חישוב הדיף';

  @override
  String get prCloneProgressComputingSubtitle => 'מריץ git diff מקומית…';

  @override
  String get prCloneProgressErrorTitle => 'טעינת הדיף נכשלה';

  @override
  String get prCloneProgressErrorSubtitle =>
      'אירעה שגיאה בזמן שיבוט המאגר או חישוב הדיף. נסו לרענן.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'עדיין עובד… חלפו ⁨$elapsed⁩';
  }

  @override
  String confidenceLabel(int percent) {
    return 'רמת ביטחון: $percent%';
  }

  @override
  String get configuredLabel => 'הוגדר.';

  @override
  String get confirmedBy => 'אושר על ידי';

  @override
  String get consensus => 'קונצנזוס';

  @override
  String get contentHint => 'מה צריך לזכור';

  @override
  String get contentLabel => 'תוכן';

  @override
  String get contentMarkdown => 'תוכן (Markdown)';

  @override
  String get continueLabel => 'המשך';

  @override
  String get conversationMode => 'מצב';

  @override
  String cookieRulesCount(int count) {
    return '$count כללי עוגיות';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'הקלידו $value לאישור.';
  }

  @override
  String get copied => 'הועתק!';

  @override
  String get copy => 'העתקה';

  @override
  String get copyAddress => 'העתקת כתובת';

  @override
  String get copyBaseBranchTooltip => 'העתקת שם ענף הבסיס';

  @override
  String get copyHeadBranchTooltip => 'העתקת שם ענף ה־head';

  @override
  String couldNotListDevices(String error) {
    return 'לא ניתן להציג את רשימת המכשירים: ⁨$error⁩';
  }

  @override
  String get create => 'יצירה';

  @override
  String get createOrSelectWorkspace =>
      'צרו או בחרו סביבת עבודה לפני הוספת מאגרים.';

  @override
  String get createPullRequest => 'יצירת בקשת משיכה';

  @override
  String get createdByMe => 'נוצרו על ידיי';

  @override
  String get currentParticipants => 'משתתפים נוכחיים';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count ימים',
      many: 'לפני $count ימים',
      two: 'לפני יומיים',
      one: 'לפני יום',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'השבתה';

  @override
  String get delete => 'מחיקה';

  @override
  String get deleteSpace => 'מחיקת מרחב';

  @override
  String deleteConfirmName(String name) {
    return 'למחוק את \"$name\"?';
  }

  @override
  String get deleteFact => 'מחיקת עובדה';

  @override
  String get deleteFeedBody =>
      'פעולה זו מסירה את הפיד ואת כל הכתבות השמורות שלו במטמון. גם כתבות שסומנו בסימנייה מהפיד הזה יוסרו.';

  @override
  String deleteFeedConfirm(String name) {
    return 'למחוק את \"$name\"?';
  }

  @override
  String get deletePolicy => 'מחיקת מדיניות';

  @override
  String get deletePolicyConfirm =>
      'למחוק מדיניות זו? פעולה זו אינה ניתנת לביטול.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'למחוק את \"$topic\"? פעולה זו אינה ניתנת לביטול.';
  }

  @override
  String get deleteWorkspace => 'מחיקת סביבת עבודה';

  @override
  String get deny => 'דחייה';

  @override
  String get detailsLabel => 'פרטים';

  @override
  String get descriptionLabel => 'תיאור';

  @override
  String detectedBackend(String label) {
    return 'זוהה: ⁨$label⁩';
  }

  @override
  String get detectedRunners => 'מריצים שזוהו';

  @override
  String get detectingInputDevices => 'מזהה התקני קלט…';

  @override
  String detectionFailed(String error) {
    return 'הזיהוי נכשל: ⁨$error⁩';
  }

  @override
  String get disabled => 'מושבת';

  @override
  String get discover => 'גילוי';

  @override
  String get dismissed => 'נדחה';

  @override
  String get domainHint => 'למשל api-performance';

  @override
  String get domainLabel => 'תחום';

  @override
  String get download => 'הורדה';

  @override
  String get downloadingLabel => 'מוריד';

  @override
  String downloadingModel(int pct) {
    return 'מוריד מודל… $pct%';
  }

  @override
  String get draft => 'טיוטה';

  @override
  String get draftLabel => 'טיוטה';

  @override
  String get edit => 'עריכה';

  @override
  String get edited => 'נערך';

  @override
  String get editMessage => 'עריכת הודעה';

  @override
  String get revertToThere => 'שחזור לנקודה ההיא';

  @override
  String get sendAsNewMessage => 'שליחה כהודעה חדשה';

  @override
  String get editMessageChoiceBody =>
      'השחזור מסתיר את ההודעות שאחרי זו ומחזיר את קבצי הסוכן. אפשר לבטל את זה. שליחה כהודעה חדשה משאירה את השיחה כפי שהיא.';

  @override
  String get deleteMessage => 'מחיקת הודעה';

  @override
  String get deleteMessageConfirm =>
      'למחוק הודעה זו? פעולה זו אינה ניתנת לביטול.';

  @override
  String get messageDeleted => 'ההודעה נמחקה';

  @override
  String get searchInConversation => 'חיפוש בשיחה';

  @override
  String get searchMessagesHint => 'חיפוש הודעות…';

  @override
  String get noMessagesFound => 'לא נמצאו הודעות';

  @override
  String get editFact => 'עריכת עובדה';

  @override
  String get editPolicy => 'עריכת מדיניות';

  @override
  String get editSuggestedCodeHint => 'עריכת הקוד המוצע…';

  @override
  String get editSuggestion => 'עריכת הצעה';

  @override
  String get egArchitect => 'למשל architect';

  @override
  String get egControlCenter => 'למשל control-center';

  @override
  String get egPlatform => 'למשל Platform';

  @override
  String get egSamuelAlev => 'למשל SamuelAlev';

  @override
  String get egTheVerge => 'למשל The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'ההתקנה נכשלה: ⁨$error⁩';
  }

  @override
  String get embeddingInstalled =>
      'מודל ההטמעות המקומי הותקן. חיפוש היברידי הופעל.';

  @override
  String get embeddingModel => 'מודל הטמעות (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'לא מותקן. עד להפעלה, החיפוש מתבסס על מילות מפתח בלבד.';

  @override
  String get embeddingRedownloadBody =>
      'קובצי המודל הקיימים יימחקו ויורדו מחדש. חיפוש סמנטי לא יהיה זמין עד להשלמת ההורדה.';

  @override
  String get embeddingRemoveBody =>
      'חיפוש סמנטי יושבת עד להתקנה מחדש. ניתן להתקין אותו שוב בכל עת.';

  @override
  String get speakerDiarization => 'הפרדת דוברים';

  @override
  String get diarizationModel => 'מודל הפרדת דוברים';

  @override
  String get diarizationInstalled => 'מותקן — נותן שמות לדוברים בתמלולי פגישות';

  @override
  String get diarizationNotInstalled => 'לא מותקן — דוברים בפגישות לא יופרדו';

  @override
  String diarizationInstallFailed(String error) {
    return 'ההתקנה נכשלה: ⁨$error⁩';
  }

  @override
  String get redownloadDiarizationModel => 'הורדה מחדש של מודל הפרדת הדוברים';

  @override
  String get diarizationRedownloadBody =>
      'פעולה זו מסירה את מודלי הפרדת הדוברים הנוכחיים ומורידה אותם מחדש.';

  @override
  String get removeDiarizationModel => 'הסרת מודל הפרדת הדוברים';

  @override
  String get diarizationRemoveBody =>
      'פעולה זו מוחקת את מודלי הפרדת הדוברים שבמכשיר. תמלולי פגישות שכבר הופקו לא יושפעו.';

  @override
  String get enableNotifications => 'הפעלת התראות';

  @override
  String get enableSandboxing => 'הפעלת ארגז חול';

  @override
  String get enabled => 'מופעל';

  @override
  String errorWithDetail(String error) {
    return 'שגיאה: ⁨$error⁩';
  }

  @override
  String get expand => 'הרחבה';

  @override
  String extractingModel(int pct) {
    return 'מחלץ מודל… $pct%';
  }

  @override
  String get fact => 'עובדה';

  @override
  String factCount(int count) {
    return '$count עובדה';
  }

  @override
  String factCountPlural(int count) {
    return '$count עובדות';
  }

  @override
  String get facts => 'עובדות';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount עובדות · $policyCount כללי מדיניות';
  }

  @override
  String get failed => 'נכשל';

  @override
  String get failedToLoad => 'הטעינה נכשלה';

  @override
  String failedToLoadFeeds(String error) {
    return 'טעינת הפידים נכשלה: ⁨$error⁩';
  }

  @override
  String get failedToLoadGifs => 'טעינת קובצי GIF נכשלה';

  @override
  String failedToLoadLogs(String error) {
    return 'טעינת היומנים נכשלה: ⁨$error⁩';
  }

  @override
  String get failedToLoadRepos => 'טעינת המאגרים נכשלה';

  @override
  String get failedToLoadWorkspaces => 'טעינת סביבות העבודה נכשלה';

  @override
  String failedToStartAiReview(String error) {
    return 'הפעלת סקירת ה־AI נכשלה: ⁨$error⁩';
  }

  @override
  String get failedToStartMicTest => 'הפעלת בדיקת המיקרופון נכשלה.';

  @override
  String failedToSubmitReview(String error) {
    return 'שליחת הסקירה נכשלה: ⁨$error⁩';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'העלאת ⁨$name⁩ נכשלה: ⁨$error⁩';
  }

  @override
  String failedWithError(String error) {
    return 'נכשל: ⁨$error⁩';
  }

  @override
  String get failure => 'כישלון';

  @override
  String get feedAlreadyExists => 'פיד עם כתובת URL זו כבר קיים.';

  @override
  String get feedUrlExample => 'למשל https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'כתובת URL של הפיד';

  @override
  String feedsCount(int count) {
    return 'פידים ($count)';
  }

  @override
  String get filesChanged => 'קבצים ששונו';

  @override
  String filesCount(int count) {
    return '$count קבצים';
  }

  @override
  String get filesMentionSection => 'קבצים';

  @override
  String get filterFilesHint => 'סינון קבצים…';

  @override
  String get filterLists => 'רשימות סינון';

  @override
  String get filterSkillsPlaceholder => 'סינון מיומנויות…';

  @override
  String get finish => 'סיום';

  @override
  String get fix => 'תיקון';

  @override
  String get forward => 'קדימה';

  @override
  String get general => 'כללי';

  @override
  String get githubLink => 'קישור GitHub';

  @override
  String get claudeStatusFetchFailed => 'לא ניתן להגיע אל status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'פתיחת status.claude.com';

  @override
  String get githubStatusFetchFailed => 'לא ניתן להגיע אל githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub מדווח על בעיות';

  @override
  String githubDegradedStatusLine(String status) {
    return 'סטטוס GitHub: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'סטטוס GitHub: $status. נתוני בקשות משיכה עשויים להיות לא מעודכנים או חלקיים עד להתאוששות.';
  }

  @override
  String get githubStatusOpenInBrowser => 'פתיחת githubstatus.com';

  @override
  String get githubStatusRefresh => 'רענון';

  @override
  String githubStatusUpdated(String time) {
    return 'עודכן $time';
  }

  @override
  String get kimiStatusFetchFailed => 'לא ניתן להגיע אל status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'פתיחת status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed => 'לא ניתן להגיע אל status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'פתיחת status.openai.com';

  @override
  String get serviceStatusMaintenance => 'תחזוקה';

  @override
  String get serviceStatusMajorIssues => 'בעיות חמורות';

  @override
  String get serviceStatusMinorIssues => 'בעיות קלות';

  @override
  String get serviceStatusOperational => 'תקין';

  @override
  String get serviceStatusOutage => 'הפסקת שירות';

  @override
  String serviceStatusOverflowCount(int count) {
    return '⁨$count+⁩';
  }

  @override
  String get serviceStatusTitle => 'סטטוס שירותים';

  @override
  String get serviceStatusUnknown => 'לא ידוע';

  @override
  String lastChecked(String time) {
    return 'נבדק $time';
  }

  @override
  String get lastCheckedRecently => 'נבדק לאחרונה';

  @override
  String get giveYourWorkAHome => 'תנו לעבודה שלכם בית.';

  @override
  String get goBack => 'מעבר אחורה';

  @override
  String get goForward => 'מעבר קדימה';

  @override
  String get googleFonts => 'גופני Google';

  @override
  String get high => 'גבוה';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שעות',
      many: 'לפני $count שעות',
      two: 'לפני שעתיים',
      one: 'לפני שעה',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'עכשיו';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count דק׳';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count שע׳';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count י׳';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count חו׳';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count ש׳';
  }

  @override
  String get images => 'תמונות';

  @override
  String get inactive => 'לא פעיל';

  @override
  String get install => 'התקנה';

  @override
  String installedVersion(String version) {
    return 'מותקנת גרסה ⁨$version⁩';
  }

  @override
  String get invite => 'הזמן';

  @override
  String get isolateAgentExecution => 'בידוד הרצת סוכנים.';

  @override
  String get justNow => 'ממש עכשיו';

  @override
  String get keepSandboxing => 'השאר ארגז חול';

  @override
  String get keybindingAddRepository => 'הוסף מאגר';

  @override
  String get keybindingCommandPalette => 'לוח פקודות';

  @override
  String get keybindingFocusSearch => 'מיקוד בחיפוש';

  @override
  String get keybindingNewWorkspace => 'סביבת עבודה חדשה';

  @override
  String get keybindingNextArticle => 'הכתבה הבאה';

  @override
  String get keybindingNextSpace => 'המרחב הבא';

  @override
  String get keybindingNextWorkspace => 'סביבת העבודה הבאה';

  @override
  String get keybindingOpenArticle => 'פתח כתבה';

  @override
  String get keybindingOpenPr => 'פתח PR';

  @override
  String get keybindingOpenSettings => 'פתח הגדרות';

  @override
  String get keybindingOpenWorkspace => 'פתח סביבת עבודה';

  @override
  String get keybindingPreviousArticle => 'הכתבה הקודמת';

  @override
  String get keybindingPreviousSpace => 'המרחב הקודם';

  @override
  String get keybindingPreviousWorkspace => 'סביבת העבודה הקודמת';

  @override
  String get keybindingRefresh => 'רענן';

  @override
  String get keybindingSendMessage => 'שלח הודעה';

  @override
  String get keybindingToggleBookmark => 'הוסף/הסר סימנייה';

  @override
  String get keybindingToggleTheme => 'החלף ערכת נושא';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'פתח/סגור מחליף סביבות עבודה';

  @override
  String get keybindingWorkspace1 => 'סביבת עבודה 1';

  @override
  String get keybindingWorkspace2 => 'סביבת עבודה 2';

  @override
  String get keybindingWorkspace3 => 'סביבת עבודה 3';

  @override
  String get keybindingWorkspace4 => 'סביבת עבודה 4';

  @override
  String get keybindingWorkspace5 => 'סביבת עבודה 5';

  @override
  String get keybindingWorkspace6 => 'סביבת עבודה 6';

  @override
  String get keybindingWorkspace7 => 'סביבת עבודה 7';

  @override
  String get keybindingWorkspace8 => 'סביבת עבודה 8';

  @override
  String get keybindingWorkspace9 => 'סביבת עבודה 9';

  @override
  String get killRunning => 'עצור הרצות פעילות';

  @override
  String get languageSystem => 'מערכת';

  @override
  String get leaveACommentEllipsis => 'השאר תגובה…';

  @override
  String get legendLabel => 'מקרא';

  @override
  String get lessLabel => 'פחות';

  @override
  String get letsPluginTools => 'בואו נחבר את הכלים שלך.';

  @override
  String get level => 'רמה';

  @override
  String get loadingModels => 'טוען מודלים…';

  @override
  String get logLevel => 'רמת יומן';

  @override
  String get logs => 'יומנים';

  @override
  String get low => 'נמוך';

  @override
  String get maintenance => 'תחזוקה';

  @override
  String get manageParticipants => 'ניהול משתתפים';

  @override
  String get manageWorkspaces => 'ניהול סביבות עבודה';

  @override
  String get reorderWorkspace => 'שינוי סדר סביבת העבודה';

  @override
  String get matchOsAppearance => 'התאם למראה מערכת ההפעלה או בחר מצב קבוע.';

  @override
  String get mcpNotAvailableOnServer =>
      'שליטה בשרת MCP אינה זמינה בשרת המחובר.';

  @override
  String get modelManagedOnServer => 'מודל זה רץ על מארח השרת ומנוהל שם.';

  @override
  String get mcpServer => 'שרת MCP';

  @override
  String get medium => 'בינוני';

  @override
  String get memoryDataHint => 'עובדות ומדיניות יופיעו כאן ככל שהסוכנים יעבדו.';

  @override
  String get merge => 'מזג';

  @override
  String get merged => 'מוזג';

  @override
  String get messagePlaceholder => 'הודעה… (@ לאזכור, / לפקודות)';

  @override
  String get runSettingsDialogTitle => 'מודל ומאמץ חשיבה';

  @override
  String get runSettingsSearchHint => 'חיפוש מודלים';

  @override
  String get runSettingsUseDefault => 'שימוש בברירת המחדל של סביבת העבודה';

  @override
  String get runSettingsNoDefault => 'לא נקבעה ברירת מחדל לסביבת העבודה';

  @override
  String get runSettingsNoModels => 'אין מודלים זמינים. חבר ספק בהגדרות.';

  @override
  String get runSettingsEffort => 'מאמץ חשיבה';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'מאמץ חשיבה עבור $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'בחר מודל';

  @override
  String get composerProviderSignInChip => 'היכנסו לספק';

  @override
  String get composerProviderMissingChip => 'אין מודל זמין';

  @override
  String get composerProviderNoticeOwner =>
      'אין מודל שיכול לפעול בסביבת העבודה הזו עדיין. היכנסו לספק מודל כדי לשוחח עם סוכן.';

  @override
  String get composerProviderNoticeMember =>
      'אין מודל שיכול לפעול בסביבת העבודה הזו עדיין. בקשו מבעל השרת להיכנס לספק מודל כדי שתוכלו לשוחח עם סוכן.';

  @override
  String get composerProviderNoticeAction => 'פתח ספקי מודלים';

  @override
  String get composerProviderSendBlocked =>
      'אין מודל שיכול לפעול בסביבת העבודה הזו';

  @override
  String get composerModelsUnknownNotice =>
      'לא ניתן היה לקרוא את רשימת המודלים שסביבת העבודה הזו יכולה להפעיל. עדיין אפשר לשלוח הודעה.';

  @override
  String get composerProviderCheckAgain => 'בדקו שוב';

  @override
  String get runSettingsModelsUnreadable =>
      'לא ניתן היה לקרוא את ספקי המודלים כרגע, ולכן אי אפשר להציג אף מודל. נסו שוב.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'לא ניתן היה לקרוא את המודלים של $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'מודל: $model. שינוי מודל ומאמץ חשיבה';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'מודל: $model, מאמץ חשיבה: $effort. שינוי מודל ומאמץ חשיבה';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (ברירת המחדל של סביבת העבודה)';
  }

  @override
  String get refusalConversationArchived =>
      'השיחה הזו בארכיון. הוצא אותה מהארכיון כדי להפעיל שוב את הסוכן שלה.';

  @override
  String get refusalSpaceArchived =>
      'המרחב הזה בארכיון. שחזרו אותו כדי להפעיל שוב את הסוכנים שלו.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'מודל זה הוא כעת ברירת המחדל של סביבת העבודה. שנו אותו בהגדרות → סביבת עבודה → מודלים.';

  @override
  String get childStateHeld => 'מוחזקת';

  @override
  String get childStateWaiting => 'ממתינה';

  @override
  String get runSettingsMissing => 'בחר תחילה מודל לשיחה הזו';

  @override
  String get refusalAgentDepthExceeded =>
      'שיחת-משנה ברמה העמוקה ביותר לא יכולה להתחיל שיחת-משנה נוספת.';

  @override
  String get refusalAgentRosterFull =>
      'לשיחה הזו יש כמה שיחות-משנה פתוחות כמו שהיא יכולה להכיל. סגור אחת קודם.';

  @override
  String get refusalAgentMessageTooLong => 'ההודעה ארוכה מדי כדי לשלוח לסוכן.';

  @override
  String get refusalAgentRateLimited =>
      'יותר מדי הודעות לסוכן הזה בבת אחת. המתן רגע ונסה שוב.';

  @override
  String get refusalAgentReplyCycle => 'הסוכנים האלה כבר ממתינים זה לזה.';

  @override
  String get refusalAgentBadReply => 'התשובה הזו לא תואמת לשאלה פתוחה.';

  @override
  String get refusalAgentQuestionAnswered => 'לשאלה הזו כבר יש תשובה.';

  @override
  String get refusalAgentTitleTaken =>
      'שיחת-משנה אחרת כאן כבר נושאת את הכותרת הזו.';

  @override
  String get refusalAgentTitleInvalid =>
      'כותרת שיחת-משנה חייבת להכיל בין 1 ל-80 תווים, ואינה יכולה להיות parent, all או you.';

  @override
  String get refusalAgentUnknownTitle => 'אין כאן שיחת-משנה עם הכותרת הזו.';

  @override
  String get refusalAgentChildClosed =>
      'שיחת-המשנה הזו סגורה ואינה מקבלת עוד הודעות.';

  @override
  String get refusalConversationNotChild =>
      'רק שיחת-משנה יכולה להיעצר או להיסגר בדרך הזו.';

  @override
  String get refusalConversationChildMode =>
      'לא ניתן לשנות את המצב של שיחת-משנה.';

  @override
  String get refusalConversationChildTarget =>
      'אי אפשר להשתמש בשיחת-משנה כאן. בחר את השיחה שהיא שייכת לה.';

  @override
  String get refusalConversationChildArchive =>
      'שיחת-משנה מועברת לארכיון יחד עם השיחה שהיא שייכת לה. סגור אותה במקום זאת.';

  @override
  String get refusalPlanAlreadyDecided =>
      'התוכנית הזו כבר אושרה, נדחתה או הוחלפה.';

  @override
  String get refusalPipelineRunNotYours =>
      'רק האדם שההרצה הזו פועלת עבורו יכול לשנות אותה.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'התקרה החדשה חייבת להיות מעל התקרה הנוכחית ומעל מה שכבר הוצא, ולכל היותר $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'מישהו העלה את התקרה קודם. בדוק את התקרה החדשה ונסה שוב.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'השרת שומר את ההגדרה הזו; אי אפשר לשנות אותה כאן.';

  @override
  String get refusalAgentTurnCeiling =>
      'השיחה הזו ושיחות-המשנה שלה שלחו כמות הודעות מקסימלית לתור אחד. נסה שוב אחרי שהתור הבא של השיחה הראשית יתחיל.';

  @override
  String get refusalAgentBusBusy =>
      'השיחה הזו ושיחות-המשנה שלה עסוקות. נסה שוב בעוד רגע.';

  @override
  String get refusalRunSettingsUnavailable =>
      'סביבת העבודה הזו כבר לא יכולה להפעיל את המודל הזה. בחר מודל אחר ונסה שוב.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'מודל ברירת המחדל של סביבת העבודה לא יכול לפעול בשרת הזה. בחרו מודל לשיחה הזו, או שנו את ברירת המחדל בהגדרות → סביבת עבודה → מודלים.';

  @override
  String get refusalModelOverrideInvalid =>
      'השרת הזה לא מכיר את המודל הזה. בחר מודל מהרשימה.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'התקציב הזה אינו תקין. בדוק את המגבלה החודשית ואת סף האזהרה.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'סביבת העבודה הזו לא יכולה להפעיל את מודל הבודק הזה. בחר בודק אחר.';

  @override
  String get refusalConversationChildFork =>
      'אי אפשר לשכפל שיחת-משנה. שכפל את השיחה הראשית שלה במקום.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'רק האדם שהסוכן הזה עובד עבורו, או מנהל סביבת עבודה, יכול לענות על הבקשה הזו.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'סוג הפעולה הזה תמיד שואל. כלל לא יכול לאשר אותו.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap היא התקרה הגבוהה ביותר שהרצה יכולה להגיע אליה.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'הכרטיס הזה כבר הותחל עם בינה מלאכותית.';

  @override
  String get refusalTicketClosed =>
      'אי אפשר להתחיל עם בינה מלאכותית כרטיס סגור.';

  @override
  String get refusalTicketSpaceMissing =>
      'לכרטיס הזה אין מרחב שבו אפשר להתחיל שיחה.';

  @override
  String get navConversations => 'מרחבים';

  @override
  String get microphonePermissionDenied => 'הרשאת המיקרופון נדחתה.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count דקות',
      many: 'לפני $count דקות',
      two: 'לפני שתי דקות',
      one: 'לפני דקה',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'מודל';

  @override
  String get modified => 'שונה';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count חודשים',
      many: 'לפני $count חודשים',
      two: 'לפני חודשיים',
      one: 'לפני חודש',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'עוד';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'שם';

  @override
  String get nameAndUrlRequired => 'יש להזין שם ו־URL';

  @override
  String get nameLabel => 'שם';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'ארגז חול מקורי זמין ב־⁨$platform⁩.';
  }

  @override
  String get nativeSandboxNeedsInstall => 'נדרשת התקנת ארגז חול מקורי';

  @override
  String get navObservability => 'ניטור';

  @override
  String get navSettings => 'הגדרות';

  @override
  String get exitSettings => 'יציאה מההגדרות';

  @override
  String networkBlockCount(int count) {
    return '$count חסימות רשת';
  }

  @override
  String get neutral => 'ניטרלי';

  @override
  String get newCommitsPushed =>
      'נדחפו קומיטים חדשים — לחץ כדי לטעון מחדש את ה־diff';

  @override
  String get newsfeed => 'עדכוני חדשות';

  @override
  String get newsfeedLabel => 'עדכוני חדשות';

  @override
  String get newsfeedSettingsDescription =>
      'נהל את הפידים שלך ואת העדפות הקריאה.';

  @override
  String get newsfeedSettingsTitle => 'הגדרות עדכוני חדשות';

  @override
  String get nextMatch => 'ההתאמה הבאה (↵)';

  @override
  String get noActiveWorkspace => 'לא נבחרו סביבת עבודה או מאגר פעילים.';

  @override
  String get noActiveWorkspaceCreate => 'אין סביבת עבודה פעילה';

  @override
  String get noActiveWorkspaceGithub => 'אין סביבת עבודה פעילה עם מאגר GitHub.';

  @override
  String get noArticlesYet => 'אין כתבות עדיין';

  @override
  String get noArticlesYetBody => 'כתבות מהפידים שלך יופיעו כאן.';

  @override
  String get noExecutionLogsYet => 'אין עדיין יומני הרצה';

  @override
  String get noFacts => 'אין עובדות עדיין';

  @override
  String get noFeedsYet => 'אין פידים עדיין';

  @override
  String get noFileAnchor => 'אין עוגן קובץ — לא ניתן לפרסם תגובה בשורת הקוד.';

  @override
  String get noFileChangesInScope => 'אין שינויי קבצים בהיקף זה';

  @override
  String get noGifsFound => 'לא נמצאו קובצי GIF';

  @override
  String get noInputDevicesDetected =>
      'לא זוהו התקני קלט — נעשה שימוש בברירת המחדל של המערכת.';

  @override
  String get noMatchingFiles => 'אין קבצים תואמים';

  @override
  String get noMatchingGoogleFonts => 'לא נמצאו גופנים תואמים ב־Google Fonts.';

  @override
  String get noMemoryData => 'אין עדיין נתוני זיכרון';

  @override
  String get noMessagesYet => 'אין הודעות עדיין';

  @override
  String get noOpenPullRequests => 'אין בקשות משיכה פתוחות';

  @override
  String get noPolicies => 'אין מדיניות עדיין';

  @override
  String get noReposInWorkspaceYet => 'אין עדיין מאגרים בסביבת עבודה זו';

  @override
  String get noRunnersDetected => 'עדיין לא זוהו מריצים. רענן כדי לסרוק שוב.';

  @override
  String get noSavedArticles => 'אין כתבות שמורות';

  @override
  String get noSavedArticlesBody => 'כתבות שתשמור יופיעו כאן.';

  @override
  String get noSystemFonts => 'לא זוהו גופני מערכת.';

  @override
  String get noWorkingMemory => 'אין עדיין רשומות זיכרון עבודה.';

  @override
  String get notAvailable => 'לא זמין';

  @override
  String get notConfiguredLabel => 'לא מוגדר.';

  @override
  String get notFoundLabel => 'לא נמצא';

  @override
  String get notes => 'הערות';

  @override
  String get notificationAgentFinished => 'הסוכן סיים';

  @override
  String get notificationPrMentioned => 'אוזכרת בבקשת משיכה';

  @override
  String get notificationNewMessages => 'הודעות חדשות';

  @override
  String get notificationPrMerged => 'PR מוזג';

  @override
  String get notificationPrPublished => 'PR פורסם';

  @override
  String get notificationReviewRequested => 'התבקשה סקירה';

  @override
  String get notifications => 'התראות';

  @override
  String get notifyAgentRunCompleted => 'קבל התראה כשסוכן משלים הרצה.';

  @override
  String get notifyPrMentioned => 'קבל התראה כשמאזכרים אותך בבקשת משיכה.';

  @override
  String get notifyNewMessages => 'קבל התראה כשמאזכרים אותך במרחב.';

  @override
  String get notifyPrMerged => 'קבל התראה כשבקשת משיכה ממוזגת.';

  @override
  String get notifyPrPublished => 'קבל התראה כשסוכן מפרסם בקשת משיכה.';

  @override
  String get notifyReviewRequested =>
      'קבל התראה כשמתבקשת ממך סקירה על בקשת משיכה.';

  @override
  String get notificationReviewStale => 'הסקירה אינה עדכנית';

  @override
  String get notifyReviewStale =>
      'כשקומיטים חדשים מגיעים לבקשת משיכה שכבר סקרת';

  @override
  String get notificationPrMergeReadiness => 'מוכן למיזוג';

  @override
  String get notifyPrMergeReadiness =>
      'קבל התראה כשבקשת משיכה שיצרת הופכת לניתנת למיזוג, או מפסיקה להיות כזו.';

  @override
  String get notificationPrReviewDecision => 'החלטות סקירה';

  @override
  String get notifyPrReviewDecision =>
      'קבל התראה כשסוקר מאשר, מבקש שינויים, או כשאישור מבוטל.';

  @override
  String get notificationPrChecksStatus => 'בדיקות';

  @override
  String get notifyPrChecksStatus =>
      'קבל התראה כש־CI נכשל בבקשת משיכה שיצרת, וכשהוא מתאושש.';

  @override
  String get notificationPrThreadActivity => 'שרשורי סקירה';

  @override
  String get notifyPrThreadActivity =>
      'קבל התראה כשמישהו משיב או פותר שרשור שאתה משתתף בו.';

  @override
  String get notificationPrReminder => 'תזכורות לבקשות משיכה';

  @override
  String get notifyPrReminder =>
      'קבל התראה כשתזכורת שהגדרת על בקשת משיכה מגיעה למועדה.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'תזכורת: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'מוכן למיזוג';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return 'ל־⁨$prTitle⁩ יש את כל מה שנדרש.';
  }

  @override
  String get notificationPrMergeBlocked => 'כבר לא ניתן למיזוג';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '⁨$prTitle⁩ מתנגש עם ענף הבסיס.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '⁨$prTitle⁩ נמצא מאחורי ענף הבסיס.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '⁨$prTitle⁩ ממתין לסקירה נדרשת.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'סוקר ביקש שינויים ב־⁨$prTitle⁩.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'בדיקות נכשלות ב־⁨$prTitle⁩.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return 'לא ניתן עוד למזג את ⁨$prTitle⁩.';
  }

  @override
  String get notificationPrApproved => 'בקשת המשיכה אושרה';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '⁨$login⁩ אישר את ⁨$prTitle⁩';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '⁨$prTitle⁩ אושר';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סוקרים טרם הגיבו',
      many: '$count סוקרים טרם הגיבו',
      two: 'שני סוקרים טרם הגיבו',
      one: 'סוקר אחד טרם הגיב',
      zero: 'לא נותרו סוקרים',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'התבקשו שינויים';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '⁨$login⁩ ביקש שינויים ב־⁨$prTitle⁩';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'התבקשו שינויים ב־⁨$prTitle⁩';
  }

  @override
  String get notificationPrReviewDismissed => 'האישור בוטל';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '⁨$prTitle⁩ זקוק לסקירה מחדש.';
  }

  @override
  String get notificationPrChecksFailed => 'בדיקות נכשלו';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '⁨$checkName⁩ נכשלה ב־⁨$prTitle⁩';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'בדיקות נכשלות ב־⁨$prTitle⁩';
  }

  @override
  String get notificationPrChecksRecovered => 'בדיקות עוברות';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '⁨$prTitle⁩ שוב ירוק.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '⁨$login⁩ אזכר אותך ב־⁨$location⁩';
  }

  @override
  String get notificationPrThreadReplied => 'תגובה חדשה';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '⁨$login⁩ השיב ב־⁨$location⁩';
  }

  @override
  String get notificationPrThreadResolved => 'השרשור נפתר';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'השרשור שלך ב־⁨$location⁩ נפתר.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'השרשור שלך ב־⁨$location⁩ בבקשת המשיכה ⁨$pullRequest⁩ נפתר.';
  }

  @override
  String get notificationGroupAgents => 'סוכנים';

  @override
  String get notificationGroupPullRequests => 'בקשות משיכה';

  @override
  String get notificationGroupMessages => 'הודעות';

  @override
  String get notificationGroupTickets => 'כרטיסים';

  @override
  String get notificationGroupCalendar => 'לוח שנה';

  @override
  String get notificationGroupMachines => 'מכונות';

  @override
  String get notificationSectionSound => 'צליל';

  @override
  String get notificationSectionSchedule => 'לוח זמנים';

  @override
  String get notificationSectionEvents => 'אירועים';

  @override
  String get notificationsMutedRepos => 'מאגרים מושתקים';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מאגרים הושתקו',
      many: '$count מאגרים הושתקו',
      two: 'שני מאגרים הושתקו',
      one: 'מאגר אחד הושתק',
      zero: 'לא הושתקו מאגרים',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'השתק מאגר זה';

  @override
  String get onboardingLinuxDescription =>
      'Control Center יכול להשתמש בקונטיינרים של Linux כדי לבודד הרצת סוכנים.';

  @override
  String get onboardingMacosDescription =>
      'Control Center משתמש בארגז חול מקורי ב־macOS כדי לבודד הרצת סוכנים.';

  @override
  String get onboardingUnsupportedDescription =>
      'ארגז חול אינו זמין בפלטפורמה זו. הרצת סוכנים תתבצע ללא בידוד.';

  @override
  String get openArticlesInApp => 'פתח כתבות בתוך היישום';

  @override
  String get openInBrowser => 'פתח בדפדפן';

  @override
  String get openedInYourBrowser => 'נפתח בדפדפן שלך.';

  @override
  String get openLabel => 'פתח';

  @override
  String get openOnGithub => 'פתח ב־GitHub';

  @override
  String get openStatus => 'פתוח';

  @override
  String get otherLabel => 'אחר';

  @override
  String get ownerOrganization => 'בעלים / ארגון';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'עבר';

  @override
  String get pasteValueHere => 'הדבק ערך כאן';

  @override
  String get policies => 'מדיניות';

  @override
  String get policiesHint => 'מדיניות תופיע כאן ברגע שסוכנים יקדמו עובדות.';

  @override
  String get policy => 'מדיניות';

  @override
  String get popular => 'פופולרי';

  @override
  String get port => 'פורט';

  @override
  String get postingEllipsis => 'מפרסם…';

  @override
  String get prCommits => 'קומיטים';

  @override
  String get prMergedBody => 'בקשת משיכה מוזגה';

  @override
  String get prMoreActions => 'פעולות נוספות';

  @override
  String get prMenuOpenIn => 'פתח ב-';

  @override
  String get prMenuCopyPrompt => 'כהנחיה';

  @override
  String get prMenuCopyNumber => 'מספר בקשת המשיכה';

  @override
  String get prMenuCopyAppLink => 'קישור לאפליקציה';

  @override
  String get prMenuCopyTitleLink => 'כותרת כקישור Markdown';

  @override
  String get prMenuCopyBranch => 'שם הענף';

  @override
  String get prMenuCopyCheckout => 'פקודת checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'כתובת URL ב-$forge';
  }

  @override
  String get prMenuRemindMe => 'הזכר לי';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'נסו: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'בעוד שעה';

  @override
  String get prReminderInThreeHours => 'בעוד 3 שעות';

  @override
  String get prReminderTomorrow => 'מחר';

  @override
  String get prReminderNextWeek => 'בשבוע הבא';

  @override
  String get prReminderNextMonth => 'בעוד חודש';

  @override
  String prReminderAt(String time) {
    return 'הזכר לי ב-$time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'הקלידו שעה כמו $clock או $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 ימים';

  @override
  String get prReminderExampleWeeks => 'בעוד 5 שבועות';

  @override
  String get prReminderInputRelativeMarkers => 'בעוד|תוך';

  @override
  String get prReminderInputMinutes => 'דקה|דקות|דק\'';

  @override
  String get prReminderInputHours => 'שעה|שעות|שע\'';

  @override
  String get prReminderInputDays => 'יום|ימים|יומיים';

  @override
  String get prReminderInputWeeks => 'שבוע|שבועות|שבועיים';

  @override
  String get prReminderInputMonths => 'חודש|חודשים|חודשיים';

  @override
  String get prReminderInputOne => 'אחד|אחת';

  @override
  String get prReminderInputToday => 'היום';

  @override
  String get prReminderInputTomorrow => 'מחר|למחר';

  @override
  String get prReminderInputNextWeek => 'שבוע הבא|בשבוע הבא';

  @override
  String get prReminderInputWeekdayLeadIns => 'ביום';

  @override
  String get prReminderInputAt => 'בשעה';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'צהריים|חצות היום';

  @override
  String get prReminderInputMidnight => 'חצות|אמצע הלילה';

  @override
  String get prReminderInputMorning => 'בוקר|בבוקר';

  @override
  String get prReminderInputAfternoon => 'אחר הצהריים|אחרי הצהריים|אחה\'צ';

  @override
  String get prReminderInputEvening => 'ערב|בערב|הערב|הלילה';

  @override
  String prReminderSetFor(String time) {
    return 'התזכורת נקבעה ל-$time';
  }

  @override
  String get prReminderCancel => 'ביטול התזכורת';

  @override
  String get prReminderCancelled => 'התזכורת בוטלה';

  @override
  String prReminderFailed(String error) {
    return 'לא ניתן לשמור את התזכורת: $error';
  }

  @override
  String get prTitle => 'כותרת ה־PR';

  @override
  String get reviewCommentHint =>
      'פשוט לחץ על אשר, ואם בא לך קצת חריפות — הוסף תגובה או ריאקציה…';

  @override
  String get nothingToPreview => 'אין מה להציג בתצוגה מקדימה';

  @override
  String get previousMatch => 'ההתאמה הקודמת (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'סקירות בעדיפות גבוהה ומבט כולל על המאגרים.';

  @override
  String get prsCreated => 'PRs שנוצרו';

  @override
  String get prsMerged => 'PRs שמוזגו';

  @override
  String get publishToGithub => 'פרסם ב־GitHub';

  @override
  String get published => 'פורסם';

  @override
  String get pullRequestApproved => 'בקשת המשיכה אושרה';

  @override
  String get pullRequests => 'בקשות משיכה';

  @override
  String get questionLabel => 'שאלה';

  @override
  String get queued => 'ממתין בתור';

  @override
  String get react => 'הוסף ריאקציה';

  @override
  String get readerPreferences => 'העדפות קריאה';

  @override
  String get reasoningEffort => 'מאמץ חשיבה';

  @override
  String get recommendLabel => 'המלצה';

  @override
  String recordingFromDevice(String device) {
    return 'מקליט מ־⁨$device⁩.';
  }

  @override
  String get redownload => 'הורד מחדש';

  @override
  String get redownloadEmbeddingModel => 'להוריד מחדש את מודל ההטמעה?';

  @override
  String get redownloadVoiceModel => 'להוריד מחדש את מודל הקול?';

  @override
  String get refinePlan => 'חדד את התוכנית';

  @override
  String get refresh => 'רענן';

  @override
  String get refreshAll => 'רענן הכול';

  @override
  String get refreshAllFeeds => 'רענן את כל הפידים';

  @override
  String get reject => 'דחה';

  @override
  String get rejected => 'נדחה';

  @override
  String get reload => 'טען מחדש';

  @override
  String get remove => 'הסר';

  @override
  String get removeBookmark => 'הסר סימנייה';

  @override
  String get removeEmbeddingModel => 'להסיר את מודל ההטמעה?';

  @override
  String get removeLogo => 'הסר לוגו';

  @override
  String get removeRepoFromWorkspace => 'להסיר את המאגר מסביבת העבודה?';

  @override
  String get removeVoiceModel => 'להסיר את מודל הקול?';

  @override
  String get removed => 'הוסר';

  @override
  String get renamed => 'שם שונה';

  @override
  String get reopen => 'פתח מחדש';

  @override
  String get resolve => 'פתור';

  @override
  String get replyEllipsis => 'השב…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '⁨$name⁩ יוסר מסביבת עבודה זו. הקבצים המקומיים בדיסק לא יושפעו.';
  }

  @override
  String get repoNoAccessBadge => 'אין גישה';

  @override
  String reposCount(int count) {
    return 'מאגרים ($count)';
  }

  @override
  String get reposDescription =>
      'עותקי הקוד המקומיים שסביבת עבודה זו עובדת מולם.';

  @override
  String get repositories => 'מאגרים';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מאגרים',
      many: '$count מאגרים',
      two: 'שני מאגרים',
      one: 'מאגר אחד',
    );
    return 'לא ניתן היה להוסיף $_temp0: ⁨$error⁩';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מאגרים נוספו',
      many: '$count מאגרים נוספו',
      two: 'שני מאגרים נוספו',
      one: 'המאגר נוסף',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'הגדרות מאגרים';

  @override
  String get repositoryName => 'שם המאגר';

  @override
  String get requestChanges => 'בקש שינויים';

  @override
  String get requested => 'התבקש';

  @override
  String get requestedChanges => 'ביקש שינויים';

  @override
  String get requirements => 'דרישות';

  @override
  String get reset => 'אפס';

  @override
  String get resolved => 'נפתר';

  @override
  String get enclosedTerminalTitle => 'טרמינל במתחם מבודד';

  @override
  String get enclosedTerminalStart => 'פתח את ה־shell';

  @override
  String get enclosedTerminalStartHint =>
      'ה־shell הזה רץ בתוך ה־VM החד־פעמי של השיחה. הוא עולה כשפותחים אותו, לא כשהיישום מופעל.';

  @override
  String get terminalStreamReconnecting => 'הזרם נקטע — מתחבר מחדש…';

  @override
  String get terminalStreamError => 'שגיאת זרם:';

  @override
  String get terminalShellExited => 'ה־shell הסתיים';

  @override
  String get restartShell => 'הפעל מחדש את ה־shell';

  @override
  String get retry => 'נסה שוב';

  @override
  String get review => 'סקירה';

  @override
  String get reviewedByMe => 'נסקרו על ידיי';

  @override
  String get reviewers => 'סוקרים';

  @override
  String get roleLabel => 'תפקיד';

  @override
  String get ruleHint => 'כלל המדיניות (תמיכה ב־Markdown)';

  @override
  String get ruleLabel => 'כלל';

  @override
  String get running => 'פועל';

  @override
  String get runningLabel => 'פועל';

  @override
  String get runs => 'הרצות';

  @override
  String get sandboxBackendNativeLabel => 'ארגז חול מקורי';

  @override
  String get sandboxBackendMicrovmLabel => 'VM במתחם מבודד';

  @override
  String get sandboxBackendNoneLabel => 'ללא בידוד';

  @override
  String get sandboxLinuxInstall =>
      'ארגז חול מקורי ב־Linux/WSL2 משתמש ב־bubblewrap. התקן באמצעות:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'ארגז חול מקורי מובנה ב־macOS — משתמש ב־Apple Seatbelt (`sandbox-exec`). לא נדרשת התקנה.';

  @override
  String get sandboxUnsupported =>
      'ארגז חול מקורי עדיין אינו נתמך בפלטפורמה זו. המערכת חוזרת ל\"ללא בידוד\".';

  @override
  String get sandboxingDisabledDescription =>
      'סוכנים רצים ישירות על המארח עם סביבה מלאה — לא מומלץ.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'כל הפעלות הסוכנים עוברות דרך $backend.';
  }

  @override
  String get save => 'שמור';

  @override
  String get saveChanges => 'שמור שינויים';

  @override
  String get adapterArguments => 'ארגומנטים נוספים';

  @override
  String get adapterArgumentsHint => 'דגלי CLI נוספים (למשל --yolo)';

  @override
  String get addVariable => 'הוסף משתנה';

  @override
  String get environmentVariables => 'משתני סביבה';

  @override
  String get environmentVariablesDescription =>
      'משתני סביבה מותאמים אישית המועברים למתאם זה (למשל מפתחות API). נשמרים ב־keychain.';

  @override
  String get variableKey => 'מפתח';

  @override
  String get variableValue => 'ערך';

  @override
  String get savingEllipsis => 'שומר…';

  @override
  String get scopeDiffToCommits =>
      'הגבל את ה־diff לקומיטים — לחיצה עם Shift לבחירת טווח';

  @override
  String get noPrsMatchSearch => 'אין בקשות משיכה תואמות';

  @override
  String get searchFactsHint => 'חיפוש עובדות...';

  @override
  String get searchFonts => 'חיפוש גופנים…';

  @override
  String get searchGifs => 'חיפוש GIF';

  @override
  String get searchGifsHint => 'חיפוש ב-KLIPY';

  @override
  String get searchInDiffHint => 'חיפוש ב־diff…';

  @override
  String get searchPlaceholder => 'חיפוש…';

  @override
  String get searching => 'מחפש…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שניות',
      many: 'לפני $count שניות',
      two: 'לפני שתי שניות',
      one: 'לפני שנייה',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'בחר שיחה';

  @override
  String get selectLabel => 'בחר';

  @override
  String get semanticSearch => 'חיפוש סמנטי';

  @override
  String get send => 'שלח';

  @override
  String get sendFirstMessage => 'שלח את ההודעה הראשונה';

  @override
  String get sendMessage => 'שלח הודעה';

  @override
  String setGithubLinkDescription(String name) {
    return 'הגדר את הבעלים ואת שם המאגר ב־GitHub עבור ⁨$name⁩. משמש לפענוח הפניות ל־PR ול־issues כמו #123 בתוכן Markdown.';
  }

  @override
  String get setLabel => 'הגדר';

  @override
  String get settingsLabel => 'הגדרות';

  @override
  String get settingsLanguage => 'שפה';

  @override
  String get settingsLanguageDescription => 'בחר את שפת היישום.';

  @override
  String get showNativeNotifications => 'הצג התראות מערכת על אירועים.';

  @override
  String get signedIn => 'מחובר.';

  @override
  String signedInAs(String username) {
    return 'מחובר בתור ⁨$username⁩.';
  }

  @override
  String get skillNameRequired => 'נדרש שם מיומנות.';

  @override
  String skillSaved(String name) {
    return 'המיומנות \"⁨$name⁩\" נשמרה.';
  }

  @override
  String get skillsSourcesTab => 'מקורות';

  @override
  String get skillsGroupWorkspace => 'סביבת עבודה';

  @override
  String get skillsGroupRepositories => 'מאגרים';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'מיומנות זו נשלחת עם $repo, ולכן משנים אותה שם. כל הרצה בסביבת העבודה הזו יכולה להשתמש בה.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'מיומנויות מותקנות ממאגרי GitHub שאתה מוסיף. המטא־נתונים של המאגר אינם מהימנים — סריקת האנטי־וירוס היא אות הבטיחות האמיתי.';

  @override
  String get skillSourcesEmpty => 'אין מאגרי מיומנויות';

  @override
  String get skillSourcesEmptyHint =>
      'הוסף מאגר GitHub כדי לעיין במיומנויות שבו.';

  @override
  String get skillSourceAdd => 'הוסף מאגר';

  @override
  String get skillSourceAddTitle => 'הוספת מאגר מיומנויות';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'הזן URL של מאגר GitHub‏ (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'המאגר ⁨$repo⁩ נוסף.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'המאגר ⁨$repo⁩ כבר נוסף.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'המאגר ⁨$repo⁩ הוסר.';
  }

  @override
  String get skillSourceRemove => 'הסר';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'להסיר את ⁨$repo⁩?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'מיומנויות מותקנות נשארות מותקנות. רק קטלוג המאגר מוסר.';

  @override
  String get skillSourceNoSkills =>
      'לא נמצאו מיומנויות במאגר זה (מיומנות היא ספרייה המכילה SKILL.md).';

  @override
  String get skillSourceRefresh => 'רענן';

  @override
  String get skillSourceInstalledBadge => 'מותקנת';

  @override
  String get skillSourceUpdateBadge => 'עדכון זמין';

  @override
  String get skillSourceSlugTaken => 'השם תפוס';

  @override
  String skillSourceFilesCount(num count) {
    return '$count קבצים';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'למיומנות זו אין README.';

  @override
  String get skillSourceNoMatches => 'אין מיומנויות שתואמות לסינון.';

  @override
  String get skillUpdateAction => 'עדכן';

  @override
  String get skillUninstallAction => 'הסר התקנה';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'להסיר את ההתקנה של \"⁨$slug⁩\"?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'ההתקנה של המיומנות \"⁨$slug⁩\" הוסרה.';
  }

  @override
  String get skillFindingLine => 'שורה';

  @override
  String get skillInstallAnywayOverride => 'אני מבין את הסיכון — התקן בכל זאת';

  @override
  String skillInstalled(String slug) {
    return 'המיומנות \"⁨$slug⁩\" הותקנה.';
  }

  @override
  String get skillPreviewCapabilities => 'יכולות';

  @override
  String get skillPreviewFindings => 'ממצאים';

  @override
  String get skillPreviewGuardedActions => 'פעולות מוגנות';

  @override
  String get skillPreviewLlmReviewed => 'נסקר על ידי LLM';

  @override
  String get skillPreviewNoCapabilities => 'לא הוצהרו יכולות.';

  @override
  String get skillPreviewNoFindings => 'אין ממצאים.';

  @override
  String get skillPreviewScanning => 'סורק מיומנות…';

  @override
  String get skillPreviewVerdictLabel => 'תוצאת הסריקה';

  @override
  String get skillPreviewVerdictPass => 'עברה';

  @override
  String get skillPreviewVerdictQuarantine => 'בהסגר';

  @override
  String get skillPreviewVerdictWarn => 'אזהרה';

  @override
  String get skillQuarantineWarning =>
      'מיומנות זו הוכנסה להסגר על ידי הסורק. התקנתה מריצה קוד על המחשב שלך. המשך רק אם אתה סומך על המקור וסקרת את הממצאים.';

  @override
  String get skillNotScanned => 'לא נסרקה';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'ידני';

  @override
  String get skillOriginRuntimeLocal => 'מקומי (זמן ריצה)';

  @override
  String get skillRulesStale => 'הסריקה אינה עדכנית';

  @override
  String get skillSaveAnywayOverride => 'אני מבין את הסיכון — שמור בכל זאת';

  @override
  String get skillSaveBlockedBody => 'התוכן נחסם לפני שנכתב דבר.';

  @override
  String get skillSaveBlockedTitle => 'השמירה נחסמה על ידי שער הסריקה';

  @override
  String get skillScanAction => 'סרוק';

  @override
  String get skillScanAll => 'סרוק הכול';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass עברו · $warn אזהרות · $quarantine בהסגר';
  }

  @override
  String get skillStateDrifted => 'שונתה מאז ההתקנה';

  @override
  String get skillStateUnmanaged => 'לא מנוהלת';

  @override
  String get skillSeverityBlocked => 'חוסם';

  @override
  String get skillSeverityWarn => 'אזהרה';

  @override
  String get skillsInstalledTab => 'מותקנות';

  @override
  String get skills => 'מיומנויות';

  @override
  String get skipAcceptRisk => 'דלג — אני מקבל את הסיכון';

  @override
  String get skipForNow => 'דלג בינתיים';

  @override
  String get skipSandboxing => 'דלג על ארגז חול';

  @override
  String get skipSandboxingDialogContent =>
      'האם לדלג על ארגז החול? הדבר יאפשר לסוכנים להריץ קוד על המערכת שלך ללא בידוד.';

  @override
  String get somethingWentWrong => 'משהו השתבש';

  @override
  String sourceCount(int count) {
    return '$count מקור';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count מקורות';
  }

  @override
  String get splitDiff => 'diff מפוצל (זה לצד זה)';

  @override
  String get startLabel => 'התחל';

  @override
  String get startOnAppLaunch => 'הפעל בעת עליית היישום';

  @override
  String get statusLabel => 'סטטוס';

  @override
  String get onboardingStepConnect => 'חיבור';

  @override
  String get onboardingStepWorkspace => 'סביבת עבודה';

  @override
  String get onboardingStepSandbox => 'ארגז חול';

  @override
  String get onboardingStepVoice => 'קול';

  @override
  String get stop => 'עצור';

  @override
  String get stopped => 'נעצר';

  @override
  String get success => 'הצלחה';

  @override
  String get successLabel => 'הצלחה';

  @override
  String get suggestion => 'הצעה';

  @override
  String get suggestLabel => 'הצעה';

  @override
  String get superseded => 'הוחלפה';

  @override
  String get systemDefault => 'ברירת המחדל של המערכת';

  @override
  String get systemFonts => 'גופני מערכת';

  @override
  String get systemPrompt => 'הנחיית מערכת';

  @override
  String get talkToControlCenter => 'דבר עם Control Center.';

  @override
  String get taskMentionSection => 'משימה';

  @override
  String get testLabel => 'בדוק';

  @override
  String get theme => 'ערכת נושא';

  @override
  String get themeDark => 'כהה';

  @override
  String get themeLight => 'בהיר';

  @override
  String get themeSystem => 'מערכת';

  @override
  String get thisCannotBeUndone => 'פעולה זו אינה ניתנת לביטול.';

  @override
  String get ticketLabel => 'כרטיס';

  @override
  String get titleLabel => 'כותרת';

  @override
  String get todayLabel => 'היום';

  @override
  String get topic => 'נושא';

  @override
  String get topicHint => 'למשל סטאק טכנולוגי, מערכת עיצוב';

  @override
  String get totalRuns => 'סך כל ההרצות';

  @override
  String trackingParamsCount(int count) {
    return '$count פרמטרי מעקב';
  }

  @override
  String get typeCommandOrSearch => 'הקלד פקודה או חפש…';

  @override
  String get typography => 'טיפוגרפיה';

  @override
  String get unavailable => 'לא זמין';

  @override
  String get unifiedDiff => 'diff מאוחד';

  @override
  String get unknownAuthor => 'לא ידוע';

  @override
  String get updateLabel => 'עדכון';

  @override
  String get updateToken => 'עדכון אסימון גישה';

  @override
  String updatedDaysAgo(int count) {
    return 'עודכן לפני $count ימים';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'עודכן לפני $count שעות';
  }

  @override
  String get updatedJustNow => 'עודכן זה עתה';

  @override
  String updatedMinutesAgo(int count) {
    return 'עודכן לפני $count דק׳';
  }

  @override
  String get useSandbox => 'שימוש בארגז חול';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'אם משאירים ריק, ייעשה שימוש ב-User-Agent של האפליקציה כברירת מחדל. חלק מהאתרים חוסמים User-Agent שאינו של דפדפן.';

  @override
  String get usingSystemDefaultMicrophone =>
      'נעשה שימוש במיקרופון ברירת המחדל של המערכת.';

  @override
  String get viewLabel => 'הצגה';

  @override
  String get viewLogs => 'הצגת לוגים';

  @override
  String voiceInstallFailed(String error) {
    return 'ההתקנה נכשלה: ⁨$error⁩';
  }

  @override
  String get voiceModelNotInstalled =>
      'לא מותקן. הורדה חד-פעמית של כ-200 MB; פועל כולו על המכשיר.';

  @override
  String get voiceModelNotInstalledLabel => 'מודל הקול אינו מותקן.';

  @override
  String get voiceRedownloadBody =>
      'קובצי המודל הקיימים יימחקו והארכיון בנפח של כ-200 MB יורד מחדש. תמלול קולי לא יהיה זמין עד שההורדה תושלם.';

  @override
  String get voiceRemoveBody =>
      'תמלול קולי יושבת עד להתקנה מחדש. אפשר להתקין אותו שוב בכל עת.';

  @override
  String get voiceTranscription => 'תמלול קולי';

  @override
  String get weakIsolationDescription =>
      'בידוד חלש — גבול namespace בלבד, ללא גבול kernel.';

  @override
  String get whenOffServerStaysStopped =>
      'כשהאפשרות כבויה, השרת נשאר כבוי עד שמפעילים אותו.';

  @override
  String get speechModel => 'מודל דיבור';

  @override
  String get speechModelHint => 'משמש לתמלול פגישות ולמיקרופון בתיבת הכתיבה.';

  @override
  String get voiceModelInstalled =>
      'מותקן. מפעיל את תמלול הפגישות ואת כפתור המיקרופון בתיבת הכתיבה.';

  @override
  String get meetingMicSilentWarning =>
      'ייתכן שהמיקרופון שלכם מושתק — האחרים מדברים אך שום דבר לא מגיע מהמיקרופון שלכם.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'ההקלטה והתמלול נשארים במחשב הזה. הסיכום נכתב על ידי סוכן, כך שאם הוא משתמש במודל ענן, התמליל וההערות שלכם נשלחים לאותו ספק.';

  @override
  String get meetingTemplates => 'תבניות סיכום לפגישות';

  @override
  String get meetingTemplatesHint =>
      'מעצבות את סיכום ה-AI לפי סוג הפגישה. התבנית הפעילה חלה על סיכומים חדשים ועל סיכומים שמופקים מחדש.';

  @override
  String get meetingTemplateActive => 'תבנית פעילה';

  @override
  String get meetingTemplateAdd => 'הוספת תבנית';

  @override
  String get meetingTemplateNewTitle => 'תבנית חדשה';

  @override
  String get meetingTemplateEditTitle => 'עריכת תבנית';

  @override
  String get meetingTemplateNameLabel => 'שם';

  @override
  String get meetingTemplateNameHint => 'למשל: סקירת ספרינט';

  @override
  String get meetingTemplateInstructionsLabel => 'הוראות';

  @override
  String get meetingTemplateInstructionsHint =>
      'איך על ה-AI לבנות את הסיכום ומה להדגיש?';

  @override
  String get agentAssistant => 'עוזר';

  @override
  String get workingMemory => 'זיכרון עבודה';

  @override
  String get workspaceName => 'שם סביבת העבודה';

  @override
  String get workspaceScopedSkills =>
      'קובצי מיומנות ברמת סביבת העבודה המצורפים לסוכנים.';

  @override
  String get workspaces => 'סביבות עבודה';

  @override
  String get conversationWorkingMemoryHint =>
      'הערות, תצפיות ותוכניות שהרצות של השיחה הזו שומרות בין התורות…';

  @override
  String get writeSkillContent => 'כתבו כאן את תוכן המיומנות (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שנים',
      many: 'לפני $count שנים',
      two: 'לפני שנתיים',
      one: 'לפני שנה',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'אתמול';

  @override
  String get focusModeStart => 'התחלת סשן ריכוז';

  @override
  String get focusModeConfigTitle => 'התחלת סשן ריכוז';

  @override
  String get focusModeGoalLabel => 'מטרה';

  @override
  String get focusModeGoalHint => 'על מה אתם עובדים?';

  @override
  String get focusModeDurationLabel => 'משך';

  @override
  String get focusModeBlockNotifications => 'חסימת התראות';

  @override
  String get focusModeStartButton => 'התחלה';

  @override
  String get focusModeFloat => 'מזעור לסרגל';

  @override
  String get dismiss => 'סגירה';

  @override
  String get acceptAndResolve => 'קבלה ופתרון';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'אתם בסקירה כבר $minutes דק׳ — מחקרים מצביעים על ירידה באיכות הסקירה אחרי 60 דק׳. שקלו הפסקה.';
  }

  @override
  String get notificationSound => 'צליל התראה';

  @override
  String get notificationSoundDescription => 'הצליל שמושמע כשמוצגת התראה.';

  @override
  String get notificationSoundNone => 'ללא';

  @override
  String get notificationSoundPing => 'פינג';

  @override
  String get notificationSoundChime => 'צ\'יים';

  @override
  String get notificationSoundSoftPing => 'פינג עדין';

  @override
  String get notificationSoundDing => 'דינג';

  @override
  String get notificationSoundBell => 'פעמון';

  @override
  String get notificationSoundDeskBell => 'פעמון שולחן';

  @override
  String get notificationSoundMessageLanded => 'הודעה הגיעה';

  @override
  String get notificationSoundMigros => 'Migros';

  @override
  String get notificationSoundSbb => 'SBB';

  @override
  String get notificationSoundCff => 'CFF';

  @override
  String get notificationSoundFfs => 'FFS';

  @override
  String get notificationSoundPost => 'פוסט';

  @override
  String get notificationSoundTest => 'בדיקה';

  @override
  String get notificationVolume => 'עוצמת קול';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'אין PR מאת ⁨@$login⁩ בסביבת העבודה הזו';
  }

  @override
  String get usersLabel => 'משתמשים';

  @override
  String get mergePullRequest => 'מיזוג בקשת המשיכה';

  @override
  String get forceMergePullRequest => 'מיזוג בכפייה של בקשת המשיכה';

  @override
  String get bypassAndMerge => 'עקיפה ומיזוג';

  @override
  String get resolveConflicts => 'פתרון התנגשויות';

  @override
  String get reviewAgain => 'סקירה מחדש';

  @override
  String get prRailActionsLabel => 'פעולות בקשת משיכה';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קומיטים ייסחטו',
      many: '$count קומיטים ייסחטו',
      two: 'שני קומיטים ייסחטו',
      one: 'קומיט אחד ייסחט',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'ממזג את $head אל $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed מתוך $total קבצים נצפו';
  }

  @override
  String get closePullRequest => 'סגירת בקשת המשיכה';

  @override
  String get closePullRequestConfirm => 'לסגור את בקשת המשיכה הזו?';

  @override
  String get stackedPullRequests => 'בקשות משיכה בערימה';

  @override
  String partOfStack(int position, int total) {
    return 'חלק מערימה ($position מתוך $total)';
  }

  @override
  String get createStack => 'יצירת ערימה';

  @override
  String get createStackDialogTitle => 'יצירת ערימת בקשות משיכה';

  @override
  String createStackDialogBody(int count) {
    return '$count בקשות המשיכה האלה ייערמו, מלמטה למעלה:';
  }

  @override
  String get createStackInvalidSelection =>
      'יש לבחור לפחות שתי בקשות משיכה מאותו מאגר כדי ליצור ערימה';

  @override
  String get createStackNotAChain =>
      'בקשות המשיכה שנבחרו אינן יוצרות שרשרת: ענף הבסיס של כל בקשת משיכה חייב להיות ענף ה-head של הבקשה הקודמת';

  @override
  String get createStackAlreadyStacked =>
      'אחת או יותר מבקשות המשיכה שנבחרו כבר נמצאת בערימה';

  @override
  String get stackCreated => 'הערימה נוצרה';

  @override
  String get stackCreationFailed => 'לא ניתן היה ליצור את הערימה';

  @override
  String get squashAndMerge => 'Squash ומיזוג';

  @override
  String get createMergeCommit => 'יצירת קומיט מיזוג';

  @override
  String get rebaseAndMerge => 'Rebase ומיזוג';

  @override
  String get mergeMethod => 'שיטת מיזוג';

  @override
  String get commitTitle => 'כותרת הקומיט';

  @override
  String get commitDescription => 'תיאור הקומיט';

  @override
  String get pullRequestMerged => 'בקשת המשיכה מוזגה';

  @override
  String get pullRequestClosed => 'בקשת המשיכה נסגרה';

  @override
  String failedToMergePr(String error) {
    return 'המיזוג נכשל: ⁨$error⁩';
  }

  @override
  String failedToClosePr(String error) {
    return 'הסגירה נכשלה: ⁨$error⁩';
  }

  @override
  String get markReadyForReview => 'מוכנה לסקירה';

  @override
  String get markReadyForReviewConfirm =>
      'בקשת המשיכה הזו תצא ממצב טיוטה. סוקרים יקבלו התראה, בדיקות חובה יתחילו לחסום את המיזוג וכל אוטומציה שממתינה לבקשות משיכה מוכנות תופעל.';

  @override
  String get convertToDraft => 'המרה לטיוטה';

  @override
  String get convertToDraftConfirm =>
      'בקשת המשיכה הזו תחזור למצב טיוטה. בקשות הסקירה הממתינות שלה יבוטלו ולא ניתן יהיה למזג אותה עד שתסומן שוב כמוכנה.';

  @override
  String get pullRequestMarkedReady => 'בקשת המשיכה סומנה כמוכנה לסקירה';

  @override
  String get pullRequestConvertedToDraft => 'בקשת המשיכה הומרה לטיוטה';

  @override
  String failedToMarkPrReady(String error) {
    return 'הסימון כמוכנה לסקירה נכשל: ⁨$error⁩';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'ההמרה לטיוטה נכשלה: ⁨$error⁩';
  }

  @override
  String get checksFailing => 'בדיקות נכשלות';

  @override
  String get reviewsPending => 'חלק מהסקירות עדיין ממתינות';

  @override
  String get mergeConflictsWithBase => 'בענף הזה יש התנגשויות שיש לפתור';

  @override
  String get branchOutOfDateWithBase => 'הענף הזה אינו מעודכן ביחס לענף הבסיס';

  @override
  String get mergeBlockedByBranchProtection => 'הגנת ענף חוסמת את המיזוג הזה';

  @override
  String get confirm => 'אישור';

  @override
  String get trustedSitesSectionTitle => 'אתרים מהימנים';

  @override
  String get trustedSitesEmpty =>
      'אין אתרים מהימנים. הוסיפו דומיין כדי לבטל את החסימה עבורו.';

  @override
  String get addTrustedSite => 'הוספת אתר מהימן';

  @override
  String get removeTrustedSite => 'הסרה';

  @override
  String get disableBlockingForThisSite => 'ביטול חסימה באתר הזה';

  @override
  String get enableBlockingForThisSite => 'הפעלת חסימה באתר הזה';

  @override
  String get enterDomainHint => 'למשל: example.com';

  @override
  String get invalidDomain => 'יש להזין דומיין תקין (למשל: ⁨example.com⁩)';

  @override
  String get pageLoadTimedOut =>
      'טעינת הדף חרגה מזמן ההמתנה. טענו מחדש או פתחו בדפדפן.';

  @override
  String get pipelinesScreenTitle => 'פייפליינים';

  @override
  String get pipelinesScreenSubtitle =>
      'תהליכי עבודה דקלרטיביים רב-שלביים לסוכנים';

  @override
  String get pipelinesRunPipeline => 'הרצת פייפליין';

  @override
  String get pipelineRunLauncherTitle => 'הרצת פייפליין';

  @override
  String get pipelineRunSubtitle =>
      'בחרו פייפליין ומלאו את הקלטים שלו כדי להתחיל הרצה.';

  @override
  String get pipelineRunNoInputsBadge => 'ללא קלטים';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קלטים',
      many: '$count קלטים',
      two: 'שני קלטים',
      one: 'קלט אחד',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'הפייפליין הזה אינו מקבל קלטים.';

  @override
  String get pipelineRunSubmit => 'הרצת פייפליין';

  @override
  String get pipelineRunCouldNotStart => 'לא ניתן היה להתחיל את ההרצה.';

  @override
  String pipelineRunStarted(String name) {
    return 'ההרצה של $name החלה';
  }

  @override
  String get pipelineRunEmptyTitle => 'אין פייפליינים מוכנים להרצה';

  @override
  String get pipelineRunEmptyHint =>
      'הפעילו פייפליין והדליקו הרצה ידנית בעורך שלו כדי להריץ אותו כאן.';

  @override
  String get pipelineRunManagePipelines => 'ניהול פייפליינים';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'מקביליות';

  @override
  String get pipelineRunSettingsMaxParallel => 'מקסימום הרצות במקביל';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'השאירו ריק כדי שלא תהיה הגבלה. הרצות נוספות ממתינות בתור ומתחילות כשמתפנים מקומות.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'ללא הגבלה';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'יש להזין מספר שלם של 1 ומעלה, או להשאיר ריק כדי שלא תהיה הגבלה.';

  @override
  String get pipelineRunSettingsCostCap => 'תקרת עלות לכל הרצה';

  @override
  String get pipelineRunSettingsCostCapHint => 'בלי תקרה';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'בדולרים. הרצה שמגיעה אליה מוחזקת עד שמישהו מעלה את התקרה שלה. השאר ריק אם אין תקרה.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'הזן סכום גבוה מאפס, עד $ceiling, או השאר ריק.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'קלטים';

  @override
  String get pipelineRunSettingsAddInput => 'הוספת קלט';

  @override
  String get pipelineRunSettingsNoInputs => 'אין קלטים עדיין.';

  @override
  String get pipelineInputEditTitle => 'שדה קלט';

  @override
  String get pipelineInputKeyLabel => 'מפתח';

  @override
  String get pipelineInputKeyHelp =>
      'מפתח המצב שתחתיו נשמר הערך (למשל: ⁨repo_full_name⁩).';

  @override
  String get pipelineInputLabelLabel => 'תווית';

  @override
  String get pipelineInputTypeLabel => 'סוג';

  @override
  String get pipelineInputOptionsLabel => 'אפשרויות (מופרדות בפסיקים)';

  @override
  String get pipelineInputDefaultLabel => 'ערך ברירת מחדל';

  @override
  String get pipelineInputPlaceholderLabel => 'מציין מקום';

  @override
  String get pipelineInputHelpLabel => 'טקסט עזרה';

  @override
  String get pipelineInputRequiredLabel => 'חובה';

  @override
  String get pipelineInputTypeText => 'טקסט';

  @override
  String get pipelineInputTypeMultiline => 'טקסט מרובה שורות';

  @override
  String get pipelineInputTypeNumber => 'מספר';

  @override
  String get pipelineInputTypeBoolean => 'מתג';

  @override
  String get pipelineInputTypeSelect => 'בחירה';

  @override
  String get pipelineRunsEmpty => 'אין עדיין הרצות פייפליין';

  @override
  String get pipelineRunsEmptyHint => 'לחצו על \'הרצת פייפליין\' כדי להתחיל.';

  @override
  String get pipelinesNoSteps => 'טרם נרשמו שלבים';

  @override
  String get pipelinesNoActiveWorkspace =>
      'בחרו סביבת עבודה כדי לצפות בפייפליינים שלה';

  @override
  String pipelinesLoadError(String error) {
    return 'טעינת הפייפליינים נכשלה: ⁨$error⁩';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'התחלת הפייפליין נכשלה: ⁨$error⁩';
  }

  @override
  String get pipelineStatusPending => 'ממתין';

  @override
  String get pipelineStatusQueued => 'בתור';

  @override
  String get pipelineStatusRunning => 'פועל';

  @override
  String get pipelineStatusSuspended => 'מושהה';

  @override
  String get pipelineStatusCompleted => 'הושלם';

  @override
  String get pipelineStatusFailed => 'נכשל';

  @override
  String get pipelineStatusCancelled => 'בוטל';

  @override
  String get pipelineStatusSkipped => 'דולג';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed מתוך $total שלבים';
  }

  @override
  String get pipelineStepStarted => 'התחיל';

  @override
  String get pipelineStepFinished => 'הסתיים';

  @override
  String get pipelineStepDurationLabel => 'משך';

  @override
  String get pipelineStepError => 'שגיאה';

  @override
  String get pipelineStepInput => 'קלט';

  @override
  String get pipelineStepOutput => 'פלט';

  @override
  String get pipelineStepNotExecuted => 'טרם בוצע';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'נכשל בשלב $step';
  }

  @override
  String get pipelineRunTriggerManual => 'ידני';

  @override
  String get pipelineStepSkippedReason => 'דולג';

  @override
  String get pipelineStepPriorAttempts => 'ניסיונות קודמים';

  @override
  String get pipelineStepAttemptLabel => 'ניסיון';

  @override
  String pipelineStepAttemptN(int number) {
    return 'ניסיון $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'נקטע';

  @override
  String get pipelineRunColumnPipeline => 'פייפליין';

  @override
  String get pipelineRunColumnDuration => 'משך';

  @override
  String get pipelineRunQueueNext => 'הבא בתור';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position בתור';
  }

  @override
  String get pipelineRunColumnStarted => 'התחיל';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'הורץ מחדש $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'ניסיון $number';
  }

  @override
  String get pipelineRunAttempts => 'ניסיונות';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'ניסיון $number מתוך $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'ניסיון אחרון';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'החל לראשונה $time';
  }

  @override
  String get pipelineRunFilterAll => 'הכול';

  @override
  String get pipelineRunFilterEmpty => 'אין הרצות שתואמות למסנן הזה';

  @override
  String get relativeJustNow => 'זה עתה';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count דק׳',
      many: 'לפני $count דק׳',
      two: 'לפני שתי דקות',
      one: 'לפני דקה',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שעות',
      many: 'לפני $count שעות',
      two: 'לפני שעתיים',
      one: 'לפני שעה',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count ימים',
      many: 'לפני $count ימים',
      two: 'לפני יומיים',
      one: 'לפני יום',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'פייפליינים';

  @override
  String get pipelinesTitle => 'פייפליינים';

  @override
  String get pipelinesSubtitle =>
      'עורך גרירה ושחרור לפייפליינים שמשרשרים הרצות סוכנים, בדיקות ואישורים.';

  @override
  String get pipelinesNew => 'פייפליין חדש';

  @override
  String get pipelinesEmpty => 'אין עדיין פייפליינים. צרו אחד כדי להתחיל.';

  @override
  String get pipelineBuiltInBadge => 'מובנה';

  @override
  String get pipelineDuplicate => 'שכפול';

  @override
  String pipelineCopyName(String name) {
    return '$name (עותק)';
  }

  @override
  String get pipelineMoreActions => 'פעולות נוספות';

  @override
  String get pipelineReadOnlyNotice =>
      'צינורות מובנים הם לקריאה בלבד. שכפל את זה כדי לבצע שינויים.';

  @override
  String get pipelineAlwaysOn =>
      'פעיל תמיד. תכונות אחרות תלויות בפייפליין הזה.';

  @override
  String get pipelineTriggerLabel => 'טריגר';

  @override
  String get pipelineDeleteConfirmTitle => 'למחוק את הפייפליין?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'למחוק את הפייפליין $name? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'גררו סוגי צמתים מסרגל הצד אל הקנבס, ואז חברו אותם זה לזה.';

  @override
  String get unsavedChanges => 'שינויים שלא נשמרו';

  @override
  String get nodeLibraryTitle => 'ספריית צמתים';

  @override
  String get nodeLibraryHint => 'גררו פריט אל הקנבס כדי להוסיף צומת.';

  @override
  String get editorEmptyCanvas => 'גררו צומת מהספרייה כדי להתחיל.';

  @override
  String get pipelineWhenThisHappens => 'כשזה קורה';

  @override
  String get pipelineDoThis => 'עשה זאת';

  @override
  String get pipelineTidyUp => 'סידור הפריסה';

  @override
  String get pipelineEditorHint => 'גררו שלבים כדי לסדר · גררו ידית כדי לחבר';

  @override
  String get pipelineRemoveConnection => 'הסר חיבור';

  @override
  String get pipelineDragToConnect => 'גררו כדי לחבר';

  @override
  String get pipelineNewDefaultName => 'פייפליין חדש';

  @override
  String get nodeCategoryTriggers => 'טריגרים';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'הוספת טריגר';

  @override
  String get nodeConfigTitle => 'הגדרות צומת';

  @override
  String get nodeConfigLabel => 'תווית';

  @override
  String get nodeSectionSubPipeline => 'פייפליין משני';

  @override
  String get nodeConfigCallPipeline => 'פייפליין להפעלה';

  @override
  String get nodeConfigCallPipelineHint => 'בחרו פייפליין…';

  @override
  String get nodeConfigCallPipelineMissing => 'השלב הזה צריך פייפליין להפעלה.';

  @override
  String get nodeConfigCallNoPipeline => 'לא נבחר פייפליין';

  @override
  String get nodeConfigCallInputsHelp =>
      'הערכים שבהם מתחיל הפייפליין שמופעל. כתבו ערך, או מציין מקום בסוגריים מסולסלים כפולים כדי להעביר ערך מהריצה הזו. מציין מקום לבדו מעביר את הערך ללא שינוי, כך שרשימה נשארת רשימה. אלה גוברים על מפתחות קלט בעלי אותו שם.';

  @override
  String get nodeConfigCallInputName => 'שם קלט';

  @override
  String get nodeConfigCallInputValue => 'ערך';

  @override
  String get pipelineNodeSectionPrompt => 'הנחיה';

  @override
  String get pipelineAgentsSection => 'סוכנים';

  @override
  String get pipelineAgentsNoneLinked =>
      'לא מקושר אף צומת סוכן. גרור מהיציאה של צומת סוכן אל הקצה התחתון של הצומת הזה כדי לקשר.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'תרוץ עם: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'ברירת המחדל של סביבת העבודה';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'מודל ברירת המחדל של סביבת העבודה';

  @override
  String get pipelineAgentModelUnsetLinked => 'מודל הסוכנים המקושרים';

  @override
  String get pipelineAgentSkillsAllShort => 'כל המיומנויות';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מיומנויות',
      two: '$count מיומנויות',
      one: 'מיומנות אחת',
      zero: 'אין מיומנויות',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'הגדרה כאן';

  @override
  String get pipelineAgentDefineHereHelp =>
      'פועל בנוסף לסוכנים המקושרים: ההנחיה שלו מופיעה אחרי ההנחיות שלהם, המודל שלו גובר, והמיומנויות שלו מתווספות לשלהם.';

  @override
  String get pipelineAgentsNotAnAgent => 'לא צומת סוכן של הפייפליין הזה';

  @override
  String get pipelineAgentsMoveUp => 'העברה למעלה';

  @override
  String get pipelineAgentsMoveDown => 'העברה למטה';

  @override
  String get pipelineAgentsOpen => 'הצגת הצומת';

  @override
  String get pipelineAgentsUnlink => 'ביטול קישור';

  @override
  String get pipelineAgentNodeTitle => 'סוכן';

  @override
  String get pipelineAgentEyebrow => 'סוכן';

  @override
  String get pipelineAgentDragToLink => 'גרור לצומת כדי לקשר את הסוכן הזה';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'צומת סוכן $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'מקושר אל';

  @override
  String get pipelineAgentUsedByNone => 'אף צומת עדיין לא מריץ את הסוכן הזה.';

  @override
  String get pipelineAgentName => 'שם';

  @override
  String get pipelineAgentNameHint => 'סוקר';

  @override
  String get pipelineAgentPrompt => 'הוראות';

  @override
  String get pipelineAgentPromptHelp =>
      'מי הסוכן ואיך הוא עובד. זה בא לפני ההנחיה של כל צומת שמריץ אותו.';

  @override
  String get pipelineAgentPromptHint => 'אתה סוקר בקשות משיכה לנכונות ולאבטחה.';

  @override
  String get pipelineAgentModel => 'מודל';

  @override
  String get pipelineAgentSkills => 'מיומנויות';

  @override
  String get pipelineAgentSkillsAll => 'הצעת כל המיומנויות';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'כולל מיומנויות שייתווספו מאוחר יותר.';

  @override
  String get pipelineAgentSkillsSearch => 'חיפוש מיומנויות';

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
      other: '$selectedString מתוך $totalString נבחרו',
      two: '$selectedString מתוך $totalString נבחרו',
      one: '$selectedString מתוך 1 נבחרה',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'בחירת הכול';

  @override
  String get pipelineAgentSkillsSelectNone => 'ביטול בחירת הכול';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'סביבת עבודה';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'לא מותקנות מיומנויות בסביבת העבודה.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'כבר לא זמין';

  @override
  String get pipelineIssueAgentMissing =>
      'הצומת הזה מריץ סוכן אבל לא מציין איזה. קשר צומת סוכן או הגדר סוכן כאן.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'מקשר אל „$name“, שאינו צומת סוכן של הפייפליין הזה.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'צומת הסוכן הזה לא מגדיר דבר. תן לו הוראות, מודל או מיומנויות.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'אף צומת לא מריץ את הסוכן הזה. קשר אותו לצומת שמריץ סוכן, או הסר אותו.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'הצומת הזה אינו מריץ סוכן, ולכן אי אפשר לקשר אליו או להגדיר בו סוכן.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'צומת סוכן אינו רץ לעולם בזרימה. קשר אותו לכניסת הסוכן של צומת, במקום לחבר אותו בחוטים.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '„$ref“ אינו הפניה למיומנות.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'בחר יחד את המודל ואת הספק שלו.';

  @override
  String get pipelineIssueError => 'שגיאה';

  @override
  String get pipelineIssueWarning => 'אזהרה';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count צמתים לתיקון',
      two: '$count צמתים לתיקון',
      one: 'צומת אחד לתיקון',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count צמתים לבדיקה',
      two: '$count צמתים לבדיקה',
      one: 'צומת אחד לבדיקה',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (לא זמין)';
  }

  @override
  String get modelFieldLabel => 'מודל';

  @override
  String get nodeSectionGoal => 'תקציב וחוזה';

  @override
  String get nodeSectionData => 'קלט ופלט';

  @override
  String get nodeSectionFlow => 'מתי הוא פועל';

  @override
  String get nodeSectionFailure => 'זמן קצוב וניסיונות חוזרים';

  @override
  String get nodeSectionOutputRules => 'כללי פלט';

  @override
  String get nodeSectionRetention => 'שמירה';

  @override
  String get nodeSectionFilter => 'סינון';

  @override
  String get triggerSectionTiming => 'תזמון';

  @override
  String get triggerSectionEndpoint => 'נקודת קצה';

  @override
  String nodeSectionSetCount(int count) {
    return '$count מוגדרים';
  }

  @override
  String get nodeConfigStartWhen => 'התחלה כאשר';

  @override
  String get nodeConfigStartWhenAny => 'מסתיים שלב נכנס כלשהו';

  @override
  String get nodeConfigStartWhenAll => 'הסתיימו כל השלבים הנכנסים';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'נפתח על ידי $node';
  }

  @override
  String get nodeConfigRoomHint => 'בחרו מרחב…';

  @override
  String get nodeConfigRoomHelp =>
      'כאן עובדים הסוכנים של הצומת הזה: המרחב שצומת מסוג Open conversation פותח לריצה, או מרחב קיים.';

  @override
  String get nodeConfigRoomMissing =>
      'הצומת הזה דורש מרחב. הוסיפו לפניו צומת מסוג Open conversation, או בחרו מרחב קיים.';

  @override
  String get nodeSectionNotification => 'התראה';

  @override
  String get nodeConfigNotifyTitle => 'כותרת';

  @override
  String get nodeConfigNotifyTitleHint => 'הצנרת הושלמה';

  @override
  String get nodeConfigNotifyMessage => 'הודעה';

  @override
  String get nodeSectionLoop => 'לולאה';

  @override
  String get nodeConfigLoopList => 'רשימה לעבור עליה בלולאה';

  @override
  String get nodeConfigLoopListHelp =>
      'מפתח המצב שמחזיק את הרשימה. הצומת מריץ את הסוכן פעם אחת לכל פריט.';

  @override
  String get nodeConfigLoopItem => 'שם הפריט';

  @override
  String get nodeConfigLoopItemHelp =>
      'איך כל פריט נקרא בהנחיה, כמציין מקום בסוגריים מסולסלים כפולים. השאירו ריק כדי להשתמש ב-item.';

  @override
  String get nodeConfigInputKeys => 'מפתחות קלט (מופרדים בפסיקים)';

  @override
  String get nodeConfigInputKeysHelp =>
      'מפתחות מצב שהצומת הזה צורך. משמשים להחלפת מצייני מקום בהנחיה.';

  @override
  String get nodeConfigRepos => 'מאגרים לשיבוט';

  @override
  String get nodeConfigReposHelp =>
      'מאגרים שמשובטים ומאונדקסים כשהצומת הזה מתחיל את השיחה שלו. בחירת כל המאגרים משבטת את כולם (ברירת המחדל).';

  @override
  String get nodeConfigRepoBranchHint => 'ענף (ברירת מחדל)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'הענף שממנו נגזר כל checkout. השאירו ריק לענף ברירת המחדל של המאגר — עץ העבודה עדיין מקבל ענף משלו, כך ששום קומיט של סוכן לא נוחת על הענף הזה.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'רשומות דינמיות שנשמרו: ⁨$entries⁩';
  }

  @override
  String get nodeConfigCreateConversation => 'פתיחת שיחה בתוכו';

  @override
  String get nodeConfigCreateConversationHelp =>
      'השאירו כבוי כשכמה צומתי סוכן באים אחריו — כל אחד פותח זרם משלו עם שם. הפעילו כשצומת סוכן יחיד בא אחריו, כדי שהחדר לא יציג שיחה ללא שם לצידו.';

  @override
  String get nodeConfigConversationTitle => 'שם השיחה';

  @override
  String get nodeConfigConversationTitleHelp =>
      'תנו לצומת הסוכן שבהמשך את אותו השם ושניהם יעבדו בזרם אחד. ברירת המחדל היא תווית הצומת.';

  @override
  String get nodeConfigSpaceName => 'שם המרחב';

  @override
  String get nodeConfigSpaceNameHelp =>
      'השם של החדר שהצומת הזה פותח. תומך באותם מצייני מקום של מצב כמו הנחיה. השאירו ריק כדי להשתמש בתווית הצומת.';

  @override
  String get nodeConfigSpaceNameHint => 'סקירה של ⁨pr_number⁩';

  @override
  String get nodeConfigStreamTitle => 'שם השיחה';

  @override
  String get nodeConfigStreamTitleHelp =>
      'הזרם בעל השם שסוכן הצומת הזה עובד בו בתוך החדר. תומך באותם מצייני מקום של מצב כמו הנחיה. אם משאירים ריק, התור נוחת בשיחה הקבועה של החדר, שבה פיצול מקבילי משלב את כל הסוכנים.';

  @override
  String get nodeConfigConversationTitleHint => 'ניתוח ארכיטקטורה';

  @override
  String get nodeConfigOutputKey => 'מפתח פלט';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'שלבים מאוחרים יותר קוראים אותו כ-$reference.';
  }

  @override
  String get variableInsert => 'הוספת משתנה';

  @override
  String get variableNoMatch => 'אין משתנה תואם';

  @override
  String get variableSourceStep => 'פלטים של שלבים';

  @override
  String get variableSourceInput => 'קלט להרצה';

  @override
  String get variableSourceTrigger => 'טריגר';

  @override
  String get variableSourceRun => 'כל הרצה';

  @override
  String get variableSourceLoop => 'לולאה זו';

  @override
  String variableFromStep(String step) {
    return 'נכתב על ידי השלב $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'נשלח על ידי הטריגר $trigger';
  }

  @override
  String get variableFromTriggerAny => 'נשלח על ידי הטריגר';

  @override
  String variableFromInput(String input) {
    return 'קלט ההרצה $input, מולא להרצה ידנית';
  }

  @override
  String get variableFromRun => 'מוגדר לכל הרצה';

  @override
  String get variableFromLoop => 'הפריט שהלולאה הזו עובדת עליו';

  @override
  String get variableMayBeMissing =>
      'לא לכל הרצה יש אותו. כשהוא חסר, הוא נקרא כריק.';

  @override
  String get variableUnknown =>
      'שום דבר לפני השלב הזה אינו מספק אותו. הוא נקרא כריק.';

  @override
  String get variableUnverified =>
      'לא מופיע עבור שלב זה. הוא נקרא כריק, אלא אם הטריגר שולח אותו.';

  @override
  String variableNotUpstream(String step) {
    return 'השלב $step כותב אותו, אבל אינו פועל לפני השלב הזה. חברו את השלב ההוא במעלה הזרם.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'לא זמין כאן: $names';
  }

  @override
  String get variableTypeText => 'טקסט';

  @override
  String get variableTypeNumber => 'מספר';

  @override
  String get variableTypeBoolean => 'אמת או שקר';

  @override
  String get variableTypeList => 'רשימה';

  @override
  String get variableTypeObject => 'אובייקט';

  @override
  String get nodeConfigPrompt => 'תבנית הנחיה';

  @override
  String get nodeConfigPromptHelp =>
      'השתמשו במצייני מקום בסוגריים מסולסלים כפולים כדי למשוך ערכים מהמצב בזמן ריצה.';

  @override
  String get nodeConfigScript => 'סקריפט Bash';

  @override
  String get nodeConfigScriptHelp =>
      'רץ עם ⁨bash -c⁩ בארגז החול של מערכת ההפעלה. ⁨GH_TOKEN⁩ ו־⁨GITHUB_TOKEN⁩ מכילים אסימון לקריאה בלבד למאגר המקושר. מצייני מקום מוקפים במירכאות ומוחלפים לפני הביצוע.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'מפתח ניתוב מ-$source';
  }

  @override
  String get conditionSectionTitle => 'תנאי';

  @override
  String get conditionMode => 'מצב';

  @override
  String get conditionModeFilesAny => 'קבצים קיימים — אחד לפחות';

  @override
  String get conditionModeFilesAll => 'קבצים קיימים — כולם';

  @override
  String get conditionModeComparison => 'השוואה';

  @override
  String get conditionModeSwitch => 'מיתוג';

  @override
  String get conditionFilePaths => 'נתיבי קבצים';

  @override
  String get conditionFilePathsAnyHelp =>
      'נתיב אחד בכל שורה, יחסית לתיקיית הבסיס. מנתב ל-true כשאחד מהם קיים.';

  @override
  String get conditionFilePathsAllHelp =>
      'נתיב אחד בכל שורה, יחסית לתיקיית הבסיס. מנתב ל-true רק כשכולם קיימים.';

  @override
  String get conditionBaseKey => 'מפתח תיקיית הבסיס';

  @override
  String get conditionBaseKeyHelp =>
      'מפתח מצב שמחזיק את התיקייה שנתיבים נפתרים ביחס אליה (ברירת מחדל: ⁨repo_local_path⁩).';

  @override
  String get conditionRecursive => 'חיפוש בתיקיות משנה';

  @override
  String get conditionNegate => 'היפוך: ניתוב ל-true כשחסר';

  @override
  String get conditionLeft => 'ערך שמאלי';

  @override
  String get conditionOperator => 'אופרטור';

  @override
  String get conditionRight => 'ערך ימני';

  @override
  String get conditionSwitchKey => 'מיתוג לפי מפתח מצב';

  @override
  String get conditionCases => 'מקרים (מופרדים בפסיקים)';

  @override
  String get conditionCasesHelp => 'מפתחות ניתוב להשוואה מול הערך, לפי הסדר.';

  @override
  String get conditionDefaultCase => 'מקרה ברירת מחדל';

  @override
  String get triggerManualHelp => 'הצגה בדף ההרצה והתחלה ידנית.';

  @override
  String get triggerKindSchedule => 'לפי לוח זמנים';

  @override
  String get triggerScheduleExprLabel => 'לוח זמנים (cron או ⁨every:seconds⁩)';

  @override
  String get triggerTimezoneLabel => 'אזור זמן (אופציונלי)';

  @override
  String get triggerCatchUpLabel => 'הרצות שהוחמצו';

  @override
  String get triggerCatchUpRunOnce => 'הרצה פעם אחת';

  @override
  String get triggerCatchUpSkip => 'דילוג';

  @override
  String get syncHealthTitle => 'תקינות הסנכרון';

  @override
  String get syncHealthNeverSynced => 'לא סונכרן מעולם';

  @override
  String get syncOutcomeOk => 'סונכרן';

  @override
  String get syncOutcomeFailed => 'נכשל';

  @override
  String get syncOutcomeSkipped => 'דולג';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count כישלונות רצופים';
  }

  @override
  String get triggerWebhookHelp =>
      'נוצר URL חתום של webhook. מערכות חיצוניות שולחות אליו POST כדי להתחיל את הפייפליין הזה.';

  @override
  String get triggerWebhookPathLabel => 'נתיב ה-webhook';

  @override
  String get triggerMatchStatusLabel => 'רק כשהסטטוס הוא';

  @override
  String get triggerSummaryNone => 'ללא טריגרים';

  @override
  String triggerEverySeconds(int seconds) {
    return 'כל $seconds שניות';
  }

  @override
  String get triggerEventManual => 'הרצה ידנית';

  @override
  String get triggerEventSchedule => 'לוח זמנים';

  @override
  String get triggerEventPrStatusChanged => 'סטטוס PR השתנה';

  @override
  String get triggerEventExternalPr => 'PR חיצוני נפתח';

  @override
  String get triggerEventPrPublished => 'PR פורסם';

  @override
  String get triggerEventPrMerged => 'PR מוזג';

  @override
  String get triggerEventRepoAdded => 'מאגר נוסף';

  @override
  String get triggerEventCodeGraphWatch => 'שינוי קובץ';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים השתנו',
      many: '$count קבצים השתנו',
      two: 'שני קבצים השתנו',
      one: 'קובץ אחד השתנה',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return 'ועוד $count';
  }

  @override
  String get pipelineRunCauseRescan => 'השתנה בדיסק';

  @override
  String get pipelineRunCauseInitial => 'אינדוקס ראשון של ה-checkout הזה';

  @override
  String get triggerEventMessageReceived => 'הודעה התקבלה';

  @override
  String get triggerEventTicketCompleted => 'כרטיס הושלם';

  @override
  String get triggerEventTicketFailed => 'כרטיס נכשל';

  @override
  String get triggerEventTicketCancelled => 'כרטיס בוטל';

  @override
  String get triggerEventBudgetCrossed => 'סף תקציב נחצה';

  @override
  String get nodeLibrarySearchHint => 'חיפוש צמתים';

  @override
  String get nodeLibraryNoMatches => 'אין צמתים תואמים';

  @override
  String get nodeCategoryFlow => 'זרימה ולוגיקה';

  @override
  String get nodeCategoryPr => 'סקירת PR';

  @override
  String get nodeCategoryAgents => 'סוכנים';

  @override
  String get nodeCategoryMessaging => 'הודעות';

  @override
  String get nodeCategoryCode => 'קוד';

  @override
  String get triggerDisabledTag => 'כבוי';

  @override
  String get pipelineInputTypeRepo => 'מאגר';

  @override
  String get pipelineRunNoRepos => 'אין עדיין מאגרים בסביבת העבודה הזו.';

  @override
  String get ticketingProvider => 'ספק ניהול כרטיסים';

  @override
  String get connectGitHubAndTicketing =>
      'חברו שירות אחסון קוד כדי ש-Control Center יוכל לקרוא את בקשות המשיכה, הסוגיות והסקירות שלכם. פרטי הגישה נשמרים בשרת שלכם, לעולם לא במחשב הזה.';

  @override
  String get triggerEventTicketAssigned => 'כרטיס הוקצה';

  @override
  String get triggerEventTicketCreated => 'כרטיס נוצר';

  @override
  String get triggerEventTicketStatusChanged => 'סטטוס הכרטיס השתנה';

  @override
  String get triggerEventMeetingRecordingStopped => 'הקלטת הפגישה הופסקה';

  @override
  String get triggerEventSkillUpdated => 'המיומנות עודכנה';

  @override
  String get triggerEventSpaceDeleted => 'המרחב נמחק';

  @override
  String get triggerEventSpaceArchived => 'המרחב הועבר לארכיון';

  @override
  String get triggerEventSpaceProvisioningChanged => 'הקצאת המרחב השתנתה';

  @override
  String get triggerEventPrHeadChanged => 'ה־head של PR השתנה';

  @override
  String get triggerEventEnvironmentStatusChanged => 'סטטוס הסביבה השתנה';

  @override
  String get triggerEventEnvironmentReady => 'הסביבה מוכנה';

  @override
  String get triggerEventEnvironmentDestroyed => 'הסביבה הוסרה';

  @override
  String get triggerEventEnvironmentProcessExited => 'תהליך הסביבה הסתיים';

  @override
  String get triggerExternalPrHelp =>
      'בקשת משיכה שנפתחה במארח הקוד, לא מ-Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'בקשת משיכה שנפתחה מ-Control Center או על ידי סוכן.';

  @override
  String get triggerPrStatusChangedHelp =>
      'מוזגה, נסגרה, נפתחה, נפתחה מחדש או אושרה. סננו לפי סטטוס בלוח.';

  @override
  String get triggerPrMergedHelp =>
      'רק כשבקשת המשיכה ממוזגת, לא כשהיא נסגרת או נפתחת מחדש.';

  @override
  String get triggerRepoAddedHelp => 'מאגר מקושר למרחב העבודה הזה.';

  @override
  String get triggerCodeGraphWatchHelp => 'קובץ במאגר מקושר משתנה בדיסק.';

  @override
  String get triggerMessageReceivedHelp => 'הודעה חדשה מגיעה למרחב.';

  @override
  String get triggerTicketCreatedHelp => 'כרטיס נוצר במרחב העבודה הזה.';

  @override
  String get triggerTicketStatusChangedHelp => 'כרטיס עובר בין סטטוסים.';

  @override
  String get triggerTicketCompletedHelp => 'כרטיס מסתיים בהצלחה.';

  @override
  String get triggerTicketFailedHelp => 'ריצת סוכן נכשלה והכרטיס מסומן כנכשל.';

  @override
  String get triggerTicketCancelledHelp => 'כרטיס מבוטל ולא ימשיך.';

  @override
  String get triggerBudgetCrossedHelp => 'חריגה ממגבלת הוצאה של סביבת עבודה.';

  @override
  String get triggerTicketAssignedHelp => 'כרטיס מוקצה לאדם, לסוכן או לצוות.';

  @override
  String get triggerMeetingRecordingStoppedHelp => 'הקלטת פגישה מסתיימת.';

  @override
  String get triggerSkillUpdatedHelp => 'מיומנות מותקנת או מתעדכנת.';

  @override
  String get triggerSpaceDeletedHelp => 'מרחב שיחה נמחק.';

  @override
  String get triggerSpaceArchivedHelp => 'מרחב שיחה מועבר לארכיון.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'הקצאת עצי העבודה של מרחב מתחילה, מסתיימת או נכשלת.';

  @override
  String get triggerPrHeadChangedHelp =>
      'קומיטים חדשים נדחפים לבקשת משיכה פתוחה.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'סביבת מרחב עוברת לסטטוס חדש.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'סביבת מרחב הופעלה ואפשר להשתמש בה.';

  @override
  String get triggerEnvironmentDestroyedHelp => 'סביבת מרחב מפורקת.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'תהליך שהסביבה מריצה מסתיים.';

  @override
  String get navTickets => 'כרטיסים';

  @override
  String get ticketsTitle => 'כרטיסים';

  @override
  String get newTicket => 'כרטיס חדש';

  @override
  String get noTicketsYet => 'אין כרטיסים עדיין';

  @override
  String get addCollaborator => 'הוספת משתף פעולה';

  @override
  String get noCollaborators => 'אין עדיין משתפי פעולה';

  @override
  String get linkedPullRequests => 'בקשות משיכה מקושרות';

  @override
  String get noLinkedPullRequests => 'אין עדיין בקשות משיכה מקושרות';

  @override
  String get stopAgent => 'עצירת הסוכן';

  @override
  String get ticketProperties => 'מאפיינים';

  @override
  String get ticketTabIssue => 'סוגיה';

  @override
  String get ticketSelectPrompt => 'בחרו כרטיס כדי לצפות בפרטיו';

  @override
  String get unassigned => 'ללא אחראי';

  @override
  String get ticketStatusBacklog => 'בקלוג';

  @override
  String get ticketStatusOpen => 'לביצוע';

  @override
  String get ticketStatusInProgress => 'בתהליך';

  @override
  String get ticketStatusInReview => 'בסקירה';

  @override
  String get ticketStatusDone => 'הושלם';

  @override
  String get ticketStatusBlocked => 'חסום';

  @override
  String get ticketStatusFailed => 'נכשל';

  @override
  String get ticketStatusCancelled => 'בוטל';

  @override
  String get notificationTicketAssigned => 'כרטיס הוקצה';

  @override
  String get notificationTicketStatusChanged => 'סטטוס כרטיס השתנה';

  @override
  String get priority => 'עדיפות';

  @override
  String get status => 'סטטוס';

  @override
  String get assignee => 'אחראי';

  @override
  String get labels => 'תוויות';

  @override
  String get noLabelsYet => 'אין תוויות עדיין';

  @override
  String get clearLabels => 'ניקוי תוויות';

  @override
  String get pipelineStepAgentActivity => 'פעילות הסוכן';

  @override
  String get runStatusCompleted => 'הושלמה';

  @override
  String get runStatusQueued => 'בתור';

  @override
  String get ticketDescription => 'תיאור';

  @override
  String get ticketPriorityNone => 'ללא';

  @override
  String get ticketPriorityUrgent => 'דחופה';

  @override
  String get ticketPriorityHigh => 'גבוהה';

  @override
  String get ticketPriorityMedium => 'בינונית';

  @override
  String get ticketPriorityLow => 'נמוכה';

  @override
  String get ticketViewList => 'רשימה';

  @override
  String get ticketViewBoard => 'לוח';

  @override
  String get ticketTitlePlaceholder => 'כותרת הסוגיה';

  @override
  String get ticketDescriptionPlaceholder => 'הוספת תיאור…';

  @override
  String get createMore => 'יצירת עוד';

  @override
  String selectedCount(int count) {
    return '$count נבחרו';
  }

  @override
  String get clearSelection => 'ניקוי בחירה';

  @override
  String get bulkDeleteTitle => 'מחיקת כרטיסים';

  @override
  String bulkDeleteMessage(int count) {
    return 'למחוק $count כרטיסים שנבחרו? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get assignTo => 'הקצאה ל…';

  @override
  String get notificationsTitle => 'התראות';

  @override
  String get notificationsTooltip => 'התראות';

  @override
  String get notificationsEmpty => 'אתם מעודכנים בהכול';

  @override
  String notificationsUnreadCount(int count) {
    return '$count שלא נקראו';
  }

  @override
  String get notificationsMarkRead => 'סימון כנקרא';

  @override
  String get notificationsMarkUnread => 'סימון כלא נקרא';

  @override
  String get notificationsEntryActions => 'פעולות התראה';

  @override
  String get markAllRead => 'סימון הכול כנקרא';

  @override
  String get noWorkspace => 'אין סביבת עבודה';

  @override
  String get selectWorkspace => 'בחרו סביבת עבודה';

  @override
  String get navMemory => 'זיכרון';

  @override
  String get memoryTabFacts => 'עובדות';

  @override
  String get memoryTabPolicies => 'כללי מדיניות';

  @override
  String get memoryGraphShowFacts => 'הצגת עובדות';

  @override
  String get memoryGraphHideFacts => 'הסתרת עובדות';

  @override
  String get memoryGraphExpandAll => 'הרחבת כל העובדות';

  @override
  String get memoryGraphCollapseAll => 'כיווץ כל העובדות';

  @override
  String get memoryTabGraph => 'גרף ידע';

  @override
  String get memoryNoWorkspace => 'בחרו סביבת עבודה כדי לצפות בזיכרון שלה.';

  @override
  String get searchArticles => 'חיפוש כתבות';

  @override
  String get filterAll => 'הכול';

  @override
  String get filterUnread => 'שלא נקראו';

  @override
  String get filterSaved => 'שמורות';

  @override
  String get saveArticle => 'שמירת כתבה';

  @override
  String get removeFromSaved => 'הסרה מהשמורות';

  @override
  String get filterBySource => 'סינון לפי מקור';

  @override
  String get viewAsList => 'תצוגת רשימה';

  @override
  String get viewAsGrid => 'תצוגת רשת';

  @override
  String get noMatchingArticles => 'אין כתבות תואמות';

  @override
  String get noMatchingArticlesBody => 'נסו חיפוש אחר או מסנן מקור אחר.';

  @override
  String get allCaughtUp => 'הכול מעודכן';

  @override
  String get allCaughtUpBody => 'אין כתבות שלא נקראו — חזרו מאוחר יותר.';

  @override
  String get openArticlesInAppDescription =>
      'פתיחת קישורים בקורא המובנה במקום בדפדפן ברירת המחדל.';

  @override
  String get blockAdsTrackersDescription =>
      'הסרת פרסומות, רכיבי מעקב ובאנרים של עוגיות מכתבות שנפתחות בקורא.';

  @override
  String get agentQuestionHeader => 'שאלה אליכם';

  @override
  String get agentQuestionAnsweredLabel => 'נענתה';

  @override
  String get agentQuestionFreeformHint => 'הקלידו את תשובתכם…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'שאלה $index מתוך $count';
  }

  @override
  String get agentQuestionSkip => 'דילוג';

  @override
  String get agentQuestionSkippedLabel => 'דולגה';

  @override
  String get agentQuestionTimedOutLabel => 'הזמן תם';

  @override
  String get agentQuestionTimeLeft => 'הזמן שנותר למענה';

  @override
  String get agentQuestionFreeformOptionHint => 'תארו במילים שלכם…';

  @override
  String get reviewRequested => 'התבקשה סקירה';

  @override
  String get noRepositoriesConfigured => 'לא הוגדרו מאגרים';

  @override
  String openedAgo(String age) {
    return 'נפתחה $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '⁨$author⁩ פתח את בקשת המשיכה הזו';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קומיטים',
      many: '$count קומיטים',
      two: 'שני קומיטים',
      one: 'קומיט אחד',
    );
    return '⁨$author⁩ פתח את בקשת המשיכה הזו עם $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '⁨$actor⁩ ביקש סקירה מאת ⁨$reviewers⁩';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '⁨$actor⁩ הסיר את בקשת הסקירה עבור ⁨$reviewers⁩';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '⁨$actor⁩ ביקש סקירה מאת ⁨$requested⁩ והסיר את בקשת הסקירה עבור ⁨$removed⁩';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התוויות',
      one: 'התווית',
    );
    return '⁨$actor⁩ הוסיף את ⁨$labels⁩ $_temp0';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התוויות',
      one: 'התווית',
    );
    return '⁨$actor⁩ הסיר את ⁨$labels⁩ $_temp0';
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
      other: 'התוויות',
      one: 'התווית',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'התוויות',
      one: 'התווית',
    );
    return '⁨$actor⁩ הוסיף את ⁨$added⁩ $_temp0 והסיר את ⁨$removed⁩ $_temp1';
  }

  @override
  String prTimelineCommitted(String author) {
    return '⁨$author⁩ ביצע קומיט';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קומיטים',
      many: '$count קומיטים',
      two: 'שני קומיטים',
      one: 'קומיט אחד',
    );
    return '⁨$author⁩ דחף $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '⁨$author⁩ אישר את השינויים האלה';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '⁨$author⁩ ביקש שינויים';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הערות',
      many: '$count הערות',
      two: 'שתי הערות',
      one: 'הערה אחת',
    );
    return '⁨$author⁩ אישר את השינויים האלה והשאיר $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הערות',
      many: '$count הערות',
      two: 'שתי הערות',
      one: 'הערה אחת',
    );
    return '⁨$author⁩ ביקש שינויים והשאיר $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הערות',
      many: '$count הערות',
      two: 'שתי הערות',
      one: 'הערה אחת',
    );
    return '⁨$author⁩ סקר והשאיר $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '⁨$author⁩ סקר';
  }

  @override
  String get prTimelineSomeone => 'מישהו';

  @override
  String get prHiddenCommentAbuse => 'תגובה זו סומנה כהתעללות.';

  @override
  String get prHiddenCommentOffTopic => 'תגובה זו סומנה כלא רלוונטית.';

  @override
  String get prHiddenCommentOutdated => 'תגובה זו סומנה כמיושנת.';

  @override
  String get prHiddenCommentResolved => 'תגובה זו סומנה כפתורה.';

  @override
  String get prHiddenCommentDuplicate => 'תגובה זו סומנה ככפולה.';

  @override
  String get prHiddenCommentSpam => 'תגובה זו סומנה כספאם.';

  @override
  String get prHiddenCommentLowQuality => 'תגובה זו סומנה כאיכות נמוכה.';

  @override
  String get prHiddenCommentOther => 'תגובה זו סומנה כמוסתרת.';

  @override
  String get prHiddenCommentShow => 'הצג תגובה';

  @override
  String get prHiddenCommentHide => 'הסתר תגובה';

  @override
  String updatedAgo(String age) {
    return 'עודכנה $age';
  }

  @override
  String get checksPassing => 'הבדיקות עוברות';

  @override
  String get checksRunning => 'בדיקות פועלות';

  @override
  String get needsYourReview => 'נדרשת הסקירה שלכם';

  @override
  String get checks => 'בדיקות';

  @override
  String get noReviewersAssigned => 'לא הוקצו סוקרים';

  @override
  String get noAssignees => 'אין אחראים';

  @override
  String get loadingEllipsis => 'טוען…';

  @override
  String get loadingChecks => 'טוען בדיקות…';

  @override
  String get noChecksYet => 'עדיין לא רצו בדיקות';

  @override
  String get noChangesToReview => 'אין שינויים לבדיקה';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נכשלו $count',
      many: 'נכשלו $count',
      two: 'נכשלו שתיים',
      one: 'נכשלה אחת',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count בהמתנה או בהרצה',
      many: '$count בהמתנה או בהרצה',
      two: 'שתיים בהמתנה או בהרצה',
      one: 'אחת בהמתנה או בהרצה',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'דולגו $count',
      many: 'דולגו $count',
      two: 'דולגו שתיים',
      one: 'דולגה אחת',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בוטלו $count',
      many: 'בוטלו $count',
      two: 'בוטלו שתיים',
      one: 'בוטלה אחת',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ללא הכרעה',
      many: '$count ללא הכרעה',
      two: 'שתיים ללא הכרעה',
      one: 'אחת ללא הכרעה',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עברו $count',
      many: 'עברו $count',
      two: 'עברו שתיים',
      one: 'עברה אחת',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'פתיחת כל הבדיקות';

  @override
  String get prChecksFixWithAgent => 'תיקון הכול עם סוכן';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count בדיקות נכשלות נוספות',
      many: '$count בדיקות נכשלות נוספות',
      two: 'שתי בדיקות נכשלות נוספות',
      one: 'בדיקה נכשלת נוספת אחת',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'פג הזמן';

  @override
  String get prCheckConclusionActionRequired => 'נדרשת פעולה';

  @override
  String get prCheckRerun => 'הרצה מחדש';

  @override
  String prCheckRerunNamed(String name) {
    return 'הרצה מחדש של $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'לא ניתן להריץ מחדש את $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'אי אפשר להריץ מחדש בדיקה זו מכאן. ניתן להריץ מחדש רק משימה כושלת או שבוטלה של GitHub Actions מהקומיט האחרון.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub לא אפשר את ההרצה מחדש. נדרשת הרשאת כתיבה למאגר, ול־GitHub App נדרשת הרשאת קריאה וכתיבה ל-Actions.';

  @override
  String get showMore => 'הצגת עוד';

  @override
  String get showLess => 'הצגת פחות';

  @override
  String get backToPullRequests => 'חזרה לבקשות המשיכה';

  @override
  String get pullRequestNotFound => 'בקשת המשיכה לא נמצאה';

  @override
  String get pullRequestNotFoundBody => 'ייתכן שהיא מוזגה, נסגרה או הועברה.';

  @override
  String get couldntLoadPullRequest => 'לא ניתן לטעון את בקשת המשיכה הזו';

  @override
  String get showDetails => 'הצגת פרטים';

  @override
  String get noDescriptionProvided => 'לא סופק תיאור.';

  @override
  String get factsHint => 'עובדות יופיעו כאן ככל שהסוכנים שלכם לומדים.';

  @override
  String get noFactsMatch => 'אין עובדות התואמות את החיפוש';

  @override
  String get memoryLoadError => 'לא ניתן לטעון את הזיכרון';

  @override
  String get sortRecent => 'אחרונות';

  @override
  String get sortConfidence => 'רמת ביטחון';

  @override
  String get confidenceTooltip =>
      'עד כמה הסוכנים בטוחים שהעובדה נכונה, בין 0 ל-100%.';

  @override
  String get supersededTooltip => 'עובדה חדשה יותר החליפה את זו.';

  @override
  String get domain => 'תחום';

  @override
  String get fitToView => 'התאמה לתצוגה';

  @override
  String get project => 'פרויקט';

  @override
  String get newProject => 'פרויקט חדש';

  @override
  String get editProject => 'עריכת פרויקט';

  @override
  String get deleteProject => 'מחיקת פרויקט';

  @override
  String get noProject => 'ללא פרויקט';

  @override
  String get allTickets => 'כל הכרטיסים';

  @override
  String get projectNamePlaceholder => 'שם הפרויקט';

  @override
  String get projectDescriptionPlaceholder => 'תיאור (אופציונלי)';

  @override
  String get projectColorLabel => 'צבע';

  @override
  String get noProjectsYet => 'אין פרויקטים עדיין';

  @override
  String get projectTicketsEmpty => 'אין עדיין כרטיסים בפרויקט הזה';

  @override
  String get createProject => 'יצירת פרויקט';

  @override
  String projectProgress(int done, int total) {
    return '$done מתוך $total הושלמו';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'למחוק את \"$name\"? הכרטיסים שלו יישמרו ויוסרו מהפרויקט.';
  }

  @override
  String get projectStatusActive => 'פעיל';

  @override
  String get projectStatusCompleted => 'הושלם';

  @override
  String get projectStatusArchived => 'בארכיון';

  @override
  String get markProjectCompleted => 'סימון כהושלם';

  @override
  String get markProjectActive => 'סימון כפעיל';

  @override
  String get archiveProject => 'העברה לארכיון';

  @override
  String get restoreProject => 'שחזור';

  @override
  String get relations => 'קשרים';

  @override
  String get relateTo => 'קישור אל';

  @override
  String get relationSubIssueOf => 'תת-כרטיס של…';

  @override
  String get relationParentOf => 'הורה של…';

  @override
  String get relationBlockedBy => 'חסום על ידי…';

  @override
  String get relationBlocking => 'חוסם את…';

  @override
  String get relationRelatedTo => 'קשור אל…';

  @override
  String get relationDuplicateOf => 'כפילות של…';

  @override
  String get relationGroupParent => 'הורה';

  @override
  String get relationGroupSubIssues => 'תת-כרטיסים';

  @override
  String get relationGroupBlockedBy => 'חסום על ידי';

  @override
  String get relationGroupBlocking => 'חוסם';

  @override
  String get relationGroupRelated => 'קשורים';

  @override
  String get relationGroupDuplicateOf => 'כפילות של';

  @override
  String get relationGroupDuplicatedBy => 'משוכפל על ידי';

  @override
  String get copyId => 'העתקת ID';

  @override
  String get ticketIdCopied => 'ה-ID של הכרטיס הועתק';

  @override
  String get searchTicketsHint => 'חיפוש כרטיסים…';

  @override
  String get noMatchingTickets => 'אין כרטיסים תואמים';

  @override
  String get clearAll => 'ניקוי הכול';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR ממתינים',
      many: '$prs PR ממתינים',
      two: 'שני PR ממתינים',
      one: 'PR אחד ממתין',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: 'ב-$repos מאגרים',
      many: 'ב-$repos מאגרים',
      two: 'בשני מאגרים',
      one: 'במאגר אחד',
    );
    return '$_temp0 לסקירה שלכם $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'שינוי שם של סביבת עבודה ועדכון הסמל שלה — בחרו אחת מהרשימה כדי לערוך.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos מאגרים',
      two: '$repos מאגרים',
      one: 'מאגר אחד',
      zero: 'אין מאגרים',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members חברים',
      two: '$members חברים',
      one: 'חבר אחד',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'חברים';

  @override
  String get identity => 'זהות';

  @override
  String get uploadImage => 'העלאת תמונה';

  @override
  String get failedToSaveLogo =>
      'שמירת תמונת הלוגו נכשלה. ודאו שהאפליקציה יכולה לקרוא את הקובץ שנבחר.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG או GIF בגודל עד 2 MB. אחרת נשתמש באות הראשונה של סביבת העבודה.';

  @override
  String get workspaceNameFieldHelp =>
      'מוצג בבורר סביבות העבודה, בנתיב הניווט ובכל מסך.';

  @override
  String get dangerZone => 'אזור מסוכן';

  @override
  String get deleteThisWorkspace => 'מחיקת סביבת העבודה הזו';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'מוחק לצמיתות את $name, את חיבורי המאגרים שלה, את הסוכנים ואת הזיכרון. לא ניתן לבטל פעולה זו.';
  }

  @override
  String get discard => 'ביטול שינויים';

  @override
  String discardChangesQuestion(String name) {
    return 'לבטל שינויים שלא נשמרו ב-$name?';
  }

  @override
  String get workspaceUpdated => 'סביבת העבודה עודכנה';

  @override
  String get editTitle => 'עריכת כותרת';

  @override
  String get editDescription => 'עריכת תיאור';

  @override
  String get addDescription => 'הוספת תיאור';

  @override
  String get prTitlePlaceholder => 'כותרת';

  @override
  String get prBodyPlaceholder => 'כתבו תיאור';

  @override
  String get write => 'כתיבה';

  @override
  String get overview => 'סקירה כללית';

  @override
  String get noFilesChanged => 'לא שונו קבצים';

  @override
  String get diff => 'הבדלים';

  @override
  String get preview => 'תצוגה מקדימה';

  @override
  String get imageDiffModeTwoUp => 'זה לצד זה';

  @override
  String get imageDiffModeSwipe => 'החלקה';

  @override
  String get imageDiffModeDifference => 'הפרש';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% השתנה';
  }

  @override
  String get imageDiffPictures => 'תמונות';

  @override
  String get imageDiffSource => 'מקור';

  @override
  String get imageDiffDeleted => 'נמחק';

  @override
  String get imageDiffAdded => 'נוסף';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'ר: ${width}px | ג: ${height}px';
  }

  @override
  String get outdated => 'לא עדכנית';

  @override
  String get outdatedComments => 'תגובות לא עדכניות';

  @override
  String outdatedCountLabel(int count) {
    return '$count לא עדכניות';
  }

  @override
  String get prTemplateLabel => 'תבנית';

  @override
  String get prTemplateDefault => 'ברירת מחדל';

  @override
  String get addReviewers => 'הוספת סוקרים';

  @override
  String get reRequestReview => 'בקש ביקורת מחדש';

  @override
  String reRequestReviewFor(String label) {
    return 'בקש ביקורת מחדש מ-$label';
  }

  @override
  String get addAssignees => 'הוספת אחראים';

  @override
  String get addLabels => 'הוספת תוויות';

  @override
  String get searchLabels => 'חיפוש תוויות…';

  @override
  String get noMatchingLabels => 'אין תוויות תואמות';

  @override
  String removeLabel(String label) {
    return 'הסרת $label';
  }

  @override
  String get searchUsers => 'חיפוש אנשים…';

  @override
  String get searchReviewers => 'חיפוש אנשים וצוותים…';

  @override
  String get usersSectionLabel => 'אנשים';

  @override
  String get userStatusBusy => 'עסוק';

  @override
  String get teamsSectionLabel => 'צוותים';

  @override
  String get suggestedReviewers => 'סוקרים מוצעים';

  @override
  String get noMatchingUsers => 'אין אנשים תואמים';

  @override
  String get noMatchingReviewers => 'אין התאמות';

  @override
  String get requiredByCodeOwners => 'נדרש על ידי בעלי הקוד';

  @override
  String get reviewRequestedWhenReady => 'תתבקש סקירה לאחר סימון כמוכנה';

  @override
  String get codeOwnerOfFile => 'אתה בעל הקוד של הקובץ הזה';

  @override
  String get prFilterOwnedFilesOnly => 'רק קבצים שאני בעל הקוד שלהם';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'באמצעות ⁨$login⁩';
  }

  @override
  String get team => 'צוות';

  @override
  String get markdownBold => 'מודגש';

  @override
  String get markdownItalic => 'נטוי';

  @override
  String get markdownHeading => 'כותרת';

  @override
  String get markdownBulletList => 'רשימת תבליטים';

  @override
  String get markdownChecklist => 'רשימת משימות';

  @override
  String get markdownCode => 'קוד';

  @override
  String get markdownLink => 'קישור';

  @override
  String get markdownQuote => 'ציטוט';

  @override
  String get markdownTabIndentHint =>
      'Tab מזיז פנימה כאן. לחצו על Esc ואז על Tab כדי לעבור לרכיב הבקרה הבא.';

  @override
  String get messageAuthorYou => 'אתה';

  @override
  String systemMessageLabel(String content) {
    return 'מערכת: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'נסה שוב להעלות את $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'בחר $name';
  }

  @override
  String get linkPullRequest => 'קישור בקשת המשיכה';

  @override
  String get addRelation => 'הוספת קשר';

  @override
  String get playbackPosition => 'מיקום בהשמעה';

  @override
  String get prNewChangesRefreshDiff => 'שינויים חדשים — רענן את ההשוואה';

  @override
  String get notificationsDeliverySchedule => 'לוח זמנים למסירה';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'אופן קיבוץ ומסירה של התראות שאינן דחופות.';

  @override
  String get notificationsDeliveryRealtime => 'בזמן אמת';

  @override
  String get notificationsDeliveryEvery2Hours => 'כל שעתיים';

  @override
  String get notificationsDeliveryDailyDigest => 'סיכום יומי';

  @override
  String get notificationsQuietHours => 'שעות שקטות';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'התראות שאינן דחופות מושתקות $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'התראות שאינן דחופות נמסרות בכל שעה.';

  @override
  String get toolCalls => 'קריאות לכלים';

  @override
  String get markdownSupported => 'יש תמיכה ב-Markdown';

  @override
  String get markdownAttachImages => 'לחצו להוספת תמונות';

  @override
  String failedToUpdateTitle(String error) {
    return 'לא ניתן לעדכן את הכותרת: ⁨$error⁩';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'לא ניתן לעדכן את התיאור: ⁨$error⁩';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'לא ניתן לעדכן את הסוקרים: ⁨$error⁩';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'לא ניתן לעדכן את האחראים: ⁨$error⁩';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'לא ניתן לעדכן את התוויות: $error';
  }

  @override
  String get discardChangesConfirm => 'לבטל את השינויים שלכם?';

  @override
  String get newPr => 'PR חדש';

  @override
  String get openPullRequest => 'פתיחת בקשת משיכה';

  @override
  String get composePrSubtitle => 'מענף שדחפתם — בלי סוכנים או כרטיסים';

  @override
  String get createAsDraft => 'יצירה כטיוטה';

  @override
  String get composePrPickBranches =>
      'בחרו ענף בסיס וענף השוואה כדי להציג את השינויים.';

  @override
  String get composePrNothingToCompare => 'אין שינויים בין הענפים האלה.';

  @override
  String get repository => 'מאגר';

  @override
  String get baseBranchLabel => 'בסיס';

  @override
  String get compareBranchLabel => 'השוואה';

  @override
  String get selectBranch => 'בחרו ענף';

  @override
  String get navMeetings => 'פגישות';

  @override
  String get meetingsNoWorkspace => 'בחרו סביבת עבודה כדי לראות פגישות.';

  @override
  String get meetingsEmpty => 'אין פגישות עדיין';

  @override
  String get meetingsEmptyHint =>
      'הקליטו את הפגישה הראשונה שלכם — השמע נשאר במכשיר הזה והסוכן הופך אותו להערות, החלטות ומשימות לביצוע.';

  @override
  String get meetingNotesHint =>
      'רשמו הערות מהירות — הסוכן ירחיב אותן אחרי הפגישה.';

  @override
  String get meetingSpeakerMe => 'אתם';

  @override
  String get meetingStatusRecording => 'מקליט';

  @override
  String get meetingStatusPaused => 'מושהה';

  @override
  String get meetingStatusProcessing => 'בעיבוד';

  @override
  String get meetingStatusDone => 'הושלם';

  @override
  String get meetingStatusFailed => 'נכשל';

  @override
  String get meetingsSubtitle =>
      'מוקלט ומתומלל במכשיר הזה, ואז מסוכם על ידי סוכן.';

  @override
  String get meetingsRecordMeeting => 'הקלטת פגישה';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count בעיבוד כעת',
      many: '$count בעיבוד כעת',
      two: 'שתיים בעיבוד כעת',
      one: 'אחת בעיבוד כעת',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'פתיחת ההקלטה';

  @override
  String get meetingTemplateShort => 'תבנית';

  @override
  String get meetingsFilterAll => 'הכול';

  @override
  String get meetingsFilterDone => 'הושלמו';

  @override
  String get meetingsFilterProcessing => 'בעיבוד';

  @override
  String get meetingsSearchHint => 'סינון לפי כותרת, אדם, אפליקציה…';

  @override
  String get meetingsBucketToday => 'היום';

  @override
  String get meetingsBucketYesterday => 'אתמול';

  @override
  String get meetingsBucketEarlierThisWeek => 'מוקדם יותר השבוע';

  @override
  String get meetingsBucketLastWeek => 'שבוע שעבר';

  @override
  String get meetingsBucketOlder => 'ישן יותר';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count החלטות',
      many: '$count החלטות',
      two: 'שתי החלטות',
      one: 'החלטה אחת',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total משימות לביצוע';
  }

  @override
  String get meetingsTranscribing => 'מתמלל ומסכם…';

  @override
  String get meetingsOpenAction => 'פתיחה';

  @override
  String get meetingsStopProcessing => 'עצירה';

  @override
  String get meetingsStillTranscribing =>
      'התמלול עדיין מתבצע — הסיכום יופיע בסיומו.';

  @override
  String get meetingsNoMatch => 'אין פגישות תואמות';

  @override
  String get meetingsNoMatchHint => 'נסו מסנן או מונח חיפוש אחר.';

  @override
  String get meetingBackAllMeetings => 'כל הפגישות';

  @override
  String get meetingReRunSummary => 'הרצת הסיכום מחדש';

  @override
  String get meetingExport => 'ייצוא';

  @override
  String get meetingAugmentingBanner =>
      'מעשיר את ההערות שלכם מתוך התמלול — מחלץ החלטות ומשימות לביצוע…';

  @override
  String get meetingTabNotes => 'הערות';

  @override
  String get meetingTabTranscript => 'תמלול';

  @override
  String get meetingTabActionItems => 'משימות לביצוע';

  @override
  String get meetingTabDecisions => 'החלטות';

  @override
  String get meetingNotesEnhancedToggle => 'משופר';

  @override
  String get meetingNotesYoursToggle => 'ההערות שלכם';

  @override
  String get meetingEnhancedByAgent => 'שופר על ידי סוכן · מתוך התמלול';

  @override
  String get meetingEnhancedPending => 'הסוכן עדיין עובד על הסיכום הזה.';

  @override
  String get meetingNotesEmpty => 'אין עדיין הערות משופרות.';

  @override
  String get meetingNotesSavedLocally => 'נשמר מקומית';

  @override
  String get meetingNotesSaving => 'שומר…';

  @override
  String get meetingViewFullTranscript => 'הצגת התמלול המלא';

  @override
  String get meetingTranscriptSearchHint => 'חיפוש בתמלול…';

  @override
  String get meetingSpeakerEveryone => 'כולם';

  @override
  String get meetingSpeakerOthers => 'אחרים';

  @override
  String get meetingTranscriptEmpty => 'אין תמלול עדיין.';

  @override
  String get meetingActionItemsEmpty => 'לא חולצו משימות לביצוע.';

  @override
  String get meetingActionItemFrom => 'מהפגישה הזו';

  @override
  String get meetingCreateTicket => 'יצירת כרטיס';

  @override
  String meetingTicketCreated(String key) {
    return 'כרטיס ⁨$key⁩ נוצר ונשלח.';
  }

  @override
  String get meetingTicketFailed => 'לא ניתן ליצור את הכרטיס.';

  @override
  String get meetingDecisionsEmpty => 'לא נרשמו החלטות.';

  @override
  String get meetingEditTitle => 'עריכת כותרת';

  @override
  String get meetingTitleLabel => 'כותרת';

  @override
  String get meetingAddActionItem => 'הוספת משימה לביצוע';

  @override
  String get meetingEditActionItem => 'עריכת משימה לביצוע';

  @override
  String get meetingDeleteActionItem => 'מחיקת משימה לביצוע';

  @override
  String get meetingActionItemContentLabel => 'משימה לביצוע';

  @override
  String get meetingActionItemContentHint => 'מה צריך לקרות?';

  @override
  String get meetingActionItemOwnerLabel => 'בעלים';

  @override
  String get meetingActionItemOwnerHint => 'מי אחראי? (אופציונלי)';

  @override
  String get meetingAddDecision => 'הוספת החלטה';

  @override
  String get meetingEditDecision => 'עריכת החלטה';

  @override
  String get meetingDeleteDecision => 'מחיקת החלטה';

  @override
  String get meetingDecisionContentLabel => 'החלטה';

  @override
  String get meetingDecisionContentHint => 'מה הוחלט?';

  @override
  String get meetingReRunStarted => 'מריץ מחדש את המסכם על התמלול…';

  @override
  String get meetingReRunNoTranscript => 'אין עדיין תמלול לסיכום.';

  @override
  String get meetingNotesEmptyDescription =>
      'צרו אותן מהתמלול, או כתבו הערות משלכם.';

  @override
  String get meetingNotesGenerate => 'יצירת הערות';

  @override
  String get meetingNotesWriteOwn => 'כתיבת הערות משלכם';

  @override
  String get meetingNothingTranscribed => 'לא תומלל דבר.';

  @override
  String get meetingNothingTranscribedDescription =>
      'אין תמלול לסכם, אבל אפשר עדיין לנהל הערות משלכם.';

  @override
  String get meetingOverviewSpeakers => 'דוברים';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'זמן הדיבור של כל דובר יופיע כשיהיה תמלול.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count נוספים';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share מזמן הדיבור, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone => 'כל המשימות לביצוע הושלמו.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'הצגת הכול ($count)';
  }

  @override
  String get meetingExportCopied => 'ההערות הועתקו ללוח כ-Markdown.';

  @override
  String get meetingExportSaved => 'ייצוא הפגישה הושלם.';

  @override
  String meetingExportFailed(String error) {
    return 'הייצוא נכשל: ⁨$error⁩';
  }

  @override
  String get meetingExportNothing => 'אין עדיין מה לייצא.';

  @override
  String get meetingPlaybackPlay => 'ניגון';

  @override
  String get meetingPlaybackPause => 'השהיה';

  @override
  String get meetingPlaybackUnavailable => 'ניגון שמע אינו זמין במכשיר הזה.';

  @override
  String get meetingDetectedTitle => 'זוהתה פגישה';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'נראה ש\"$label\" מתקיימת כעת. להקליט?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'נראה שמתקיימת פגישה כעת. להקליט?';

  @override
  String get meetingDetectedDismiss => 'התעלמות';

  @override
  String get meetingAutoStopTitle => 'נראה שהפגישה הסתיימה. לעצור את ההקלטה?';

  @override
  String get meetingAutoStopStop => 'עצירה';

  @override
  String get meetingAutoStopKeep => 'להמשיך להקליט';

  @override
  String get meetingAutoDetect => 'זיהוי אוטומטי של פגישות';

  @override
  String get meetingAutoDetectDescription =>
      'מעקב אחר לוח השנה ואפליקציות שיחות ועידה והצעה להקליט כשפגישה מתחילה.';

  @override
  String get meetingsRecordingCrumb => 'מקליט…';

  @override
  String get meetingRecordTitleHint => 'כותרת הפגישה';

  @override
  String get meetingRecordTappingLabel => 'לוכד:';

  @override
  String get meetingRecordMic => 'מיקרופון';

  @override
  String get meetingRecordSystemAudio => 'שמע מערכת';

  @override
  String get meetingRecordPause => 'השהיה';

  @override
  String get meetingRecordResume => 'המשך';

  @override
  String get meetingRecordStop => 'עצירה וסיכום';

  @override
  String get meetingRecordYourNotes => 'ההערות שלכם';

  @override
  String get meetingRecordNotesPlaceholder =>
      'הקלידו תוך כדי האזנה. כמה קטעים קצרים מספיקים — אחרי העצירה הסוכן ירחיב אותם בעזרת התמלול.';

  @override
  String get meetingRecordLiveTranscript => 'תמלול חי';

  @override
  String get meetingRecordDecoding => 'מפענח במכשיר';

  @override
  String get meetingRecordListening =>
      'מאזין… דיבור מופיע כאן תוך שנייה או שתיים, מתויג אתם / אחרים.';

  @override
  String get meetingRecordPausedHint => 'מושהה — השמע לא נקלט עד שתחדשו.';

  @override
  String get meetingRecordNotActive => 'אין הקלטה פעילה.';

  @override
  String get meetingHudRecording => 'מקליט';

  @override
  String get meetingHudPaused => 'מושהה';

  @override
  String get meetingHudOpen => 'פתיחה';

  @override
  String get meetingHudStop => 'עצירה';

  @override
  String get meetingToolbarPopOut => 'פתיחה בחלון נפרד';

  @override
  String get meetingToolbarHoldToStop => 'החזיקו לחוץ כדי לעצור את ההקלטה';

  @override
  String get meetingToolbarSemanticLabel => 'סרגל כלים של הקלטת פגישה';

  @override
  String get orchestrate => 'תזמור';

  @override
  String get messageFailed => 'ההרצה נכשלה';

  @override
  String get turnLimitReached => 'נעצר במגבלת התורות — השיבו כדי להמשיך';

  @override
  String get retried => 'נוסה שוב';

  @override
  String replyingTo(String name) {
    return 'בתשובה ל-$name';
  }

  @override
  String get transcriptThinking => 'חושב…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'חשב במשך $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'מבצע עריכות…';

  @override
  String get transcriptStatusReadingFiles => 'קורא קבצים…';

  @override
  String get transcriptStatusSearching => 'מחפש בקוד…';

  @override
  String get transcriptStatusRunningCommands => 'מריץ פקודות…';

  @override
  String get transcriptStatusResponding => 'משיב…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'מריץ ⁨$tool⁩…';
  }

  @override
  String get transcriptInput => 'קלט';

  @override
  String get transcriptOutput => 'פלט';

  @override
  String get transcriptErrorLabel => 'שגיאה';

  @override
  String get transcriptSandboxBlocked => 'ארגז החול חסם פעולה';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'הצגת הפלט המלא (⁨+$kb KB⁩)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'הצגת כל $count השורות';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'מוצגות $count השורות הראשונות';
  }

  @override
  String get transcriptGrepNoMatches => 'אין התאמות';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches התאמות',
      many: '$matches התאמות',
      two: 'שתי התאמות',
      one: 'התאמה אחת',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files קבצים',
      many: '$files קבצים',
      two: 'שני קבצים',
      one: 'קובץ אחד',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'אדם $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'שינוי שם הדובר';

  @override
  String get meetingRenameSpeakerTitle => 'שינוי שם הדובר';

  @override
  String get meetingSpeakerNameLabel => 'שם';

  @override
  String get meetingSpeakerSuggestFromCalendar => 'מתוך המוזמנים לפגישה הזו';

  @override
  String get meetingRenameSpeakerApplyAll => 'החלה על כל הקטעים של הדובר הזה';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'כשהאפשרות כבויה, רק השורה שנבחרה משתנה.';

  @override
  String get meetingLinkEvent => 'קישור לאירוע';

  @override
  String get meetingChangeEvent => 'החלפת אירוע';

  @override
  String get meetingLinkEventTitle => 'קישור לאירוע בלוח השנה';

  @override
  String get meetingLinkEventSearchHint => 'חיפוש אירועים';

  @override
  String get meetingLinkEventEmpty => 'אין אירועי לוח שנה קרובים';

  @override
  String get meetingUnlinkEvent => 'הסרת הקישור';

  @override
  String get calendarLinkExistingMeeting => 'קישור לפגישה קיימת';

  @override
  String get calendarLinkMeetingTitle => 'קישור פגישה';

  @override
  String get calendarLinkMeetingSearchHint => 'חיפוש פגישות';

  @override
  String get calendarLinkMeetingEmpty => 'אין פגישות לקישור';

  @override
  String get meetingRenameSpeakerFailed => 'לא ניתן לשנות את שם הדובר';

  @override
  String get calendarLinkUpdateFailed => 'לא ניתן לעדכן את הקישור ללוח השנה';

  @override
  String get rename => 'שינוי שם';

  @override
  String get notNow => 'לא עכשיו';

  @override
  String get meetingSaveVoiceProfileTitle => 'לשמור פרופיל קול?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'זיהוי אוטומטי של $name בפגישות עתידיות באמצעות שמירת טביעת הקול.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'פרופיל הקול של $name נשמר';
  }

  @override
  String get meetingVoiceProfileSaveFailed => 'לא ניתן לשמור את פרופיל הקול';

  @override
  String get voiceProfilesSection => 'פרופילי קול';

  @override
  String get voiceProfilesDescription =>
      'קולות שמורים מזוהים אוטומטית בפגישות עתידיות.';

  @override
  String get voiceProfilesEmpty =>
      'אין עדיין קולות שמורים. תנו שם לדובר בתמלול פגישה, ואז בחרו \"שמירת פרופיל קול\".';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דגימות',
      many: '$count דגימות',
      two: 'שתי דגימות',
      one: 'דגימה אחת',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'שינוי שם פרופיל קול';

  @override
  String get deleteVoiceProfileTitle => 'למחוק את פרופיל הקול?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'להפסיק לזהות את $name? טביעת הקול השמורה תוסר. שמות שכבר הוחלו בפגישות קודמות יישמרו.';
  }

  @override
  String get connectedLabel => 'מחובר';

  @override
  String get ideTabGeneral => 'כללי';

  @override
  String get ideTabExplorer => 'סייר';

  @override
  String get ideTabSourceControl => 'בקרת מקור';

  @override
  String get generalSectionTodos => 'מטלות';

  @override
  String get generalSectionGoals => 'יעדים';

  @override
  String get goalRunStatusActive => 'פעיל';

  @override
  String get goalRunStatusPaused => 'מושהה';

  @override
  String get goalRunStatusCompleted => 'הושלם';

  @override
  String get goalRunStatusFailed => 'נכשל';

  @override
  String get goalRunStatusCancelled => 'בוטל';

  @override
  String get goalRunStatusBudgetExhausted => 'התקציב מוצה';

  @override
  String get goalRunPause => 'השהיית היעד';

  @override
  String get goalRunResume => 'חידוש היעד';

  @override
  String goalRunResumeRaise(String cap) {
    return 'חידוש · העלאת התקרה ל-$cap';
  }

  @override
  String get goalRunStop => 'עצירת היעד';

  @override
  String get generalSectionAgents => 'סוכנים';

  @override
  String get generalSectionTerminals => 'טרמינלים';

  @override
  String get generalTodosEmpty => 'אין מטלות עדיין';

  @override
  String agentsPanelStopChild(String title) {
    return 'עצור את $title';
  }

  @override
  String get agentMessageKindQuestion => 'שאלה';

  @override
  String get agentMessageKindAnswer => 'תשובה';

  @override
  String get agentMessageKindProgress => 'התקדמות';

  @override
  String get agentMessageKindReport => 'דוח';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'הודעה מ-$from אל $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'פתח את $title';
  }

  @override
  String get generalTerminalsEmpty => 'אין טרמינלים פתוחים';

  @override
  String get generalSectionBrowsers => 'דפדפנים';

  @override
  String get generalSectionComputers => 'מחשבים';

  @override
  String get generalBrowsersEmpty => 'אין דפדפנים פתוחים';

  @override
  String get generalComputersEmpty => 'אין מחשבים פתוחים';

  @override
  String get generalSectionPhones => 'טלפונים';

  @override
  String get generalPhonesEmpty => 'אין טלפונים פתוחים';

  @override
  String get pauseAgent => 'השהיית הסוכן';

  @override
  String get resumeAgent => 'חידוש הסוכן';

  @override
  String get agentCannotPause =>
      'לא ניתן להשהות את הסוכן הזה — עצרו אותו במקום.';

  @override
  String get goalClear => 'ניקוי היעד';

  @override
  String get undoLabelGoalClear => 'ניקוי היעד';

  @override
  String get todoStatusPending => 'טרם החלה';

  @override
  String get todoStatusInProgress => 'בתהליך';

  @override
  String get todoStatusCompleted => 'הושלמה';

  @override
  String get reorderTodo => 'שינוי סדר מטלה';

  @override
  String get focusTerminal => 'מיקוד בטרמינל';

  @override
  String get focusMachine => 'מיקוד במכונה';

  @override
  String get focusBrowser => 'מיקוד בדפדפן';

  @override
  String get todoEditorTitle => 'עריכת מטלות';

  @override
  String get todoEditorHint =>
      'פריט אחד בכל שורה. ⁨- [ ]⁩ = ממתינה, ⁨- [~]⁩ = בתהליך, ⁨- [x]⁩ = הושלמה.';

  @override
  String get todoNeedsText => 'הוסיפו טקסט אחרי הפקודה';

  @override
  String get todoNotFound => 'אין מטלה תואמת';

  @override
  String get todoCleared => 'רשימת המטלות נוקתה';

  @override
  String get todoNothingToCopy => 'אין מה להעתיק';

  @override
  String todoAdded(String content) {
    return 'נוספה: \"$content\"';
  }

  @override
  String todoStarted(String content) {
    return 'החלה: \"$content\"';
  }

  @override
  String todoCompleted(String content) {
    return 'הושלמה: \"$content\"';
  }

  @override
  String todoRemoved(String content) {
    return 'הוסרה: \"$content\"';
  }

  @override
  String todoCopied(int count) {
    return 'הועתקו $count פריטים';
  }

  @override
  String todoImported(int count) {
    return 'יובאו $count פריטים';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'פקודת מטלות לא מוכרת \"⁨$name⁩\"';
  }

  @override
  String get terminal => 'טרמינל';

  @override
  String get ideCloseTab => 'סגירת כרטיסייה';

  @override
  String get ideReopenClosedTab => 'פתיחה מחדש של כרטיסייה שנסגרה';

  @override
  String get ideSplitEditor => 'פיצול העורך';

  @override
  String get ideSplitRight => 'פיצול ימינה';

  @override
  String get ideSplitDown => 'פיצול למטה';

  @override
  String get ideSplitLeft => 'פיצול שמאלה';

  @override
  String get ideSplitUp => 'פיצול למעלה';

  @override
  String get ideCloseGroup => 'סגירת הקבוצה';

  @override
  String get ideCloseOthers => 'סגירת האחרות';

  @override
  String get ideCloseToRight => 'סגירת הכרטיסיות שאחרי';

  @override
  String get ideCloseSaved => 'סגירת הכרטיסיות השמורות';

  @override
  String get ideCloseAll => 'סגירת הכול';

  @override
  String get ideSplit => 'פיצול';

  @override
  String get ideToggleSidebar => 'הצגה/הסתרה של סרגל הצד';

  @override
  String get ideNewTab => 'פתיחת עורך';

  @override
  String get ideNewTabMenu => 'כרטיסייה חדשה';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'סקירת קוד (⁨$repo⁩)';
  }

  @override
  String get ideRevertConfirmTitle => 'שחזור שינויים';

  @override
  String get ideRevertUntracked => 'לא ניתן לשחזר קבצים שאינם במעקב';

  @override
  String get ideRevertFailed =>
      'לא ניתן לשחזר את הקבצים. ייתכן שעץ העבודה של השיחה אינו זמין.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים',
      many: '$count קבצים',
      two: 'שני קבצים',
      one: 'קובץ אחד',
    );
    return 'לא ניתן היה לשחזר $_temp0 (לא במעקב).';
  }

  @override
  String get ideSearchMatchCase => 'התאמת רישיות';

  @override
  String get ideSearchWholeWord => 'מילה שלמה';

  @override
  String get ideSearchRegex => 'ביטוי רגולרי';

  @override
  String get ideSearchFilters => 'מסנני חיפוש';

  @override
  String get ideSearchFilesToInclude => 'קבצים להכללה';

  @override
  String get ideSearchFilesToExclude => 'קבצים להחרגה';

  @override
  String get ideNoOpenTabs => 'אין כרטיסיות פתוחות — השתמשו ב-⁨+⁩ כדי לפתוח';

  @override
  String get ideBrowserAddressHint => 'הזינו כתובת או חיפוש';

  @override
  String get ideSimpleWebBrowser => 'דפדפן אינטרנט פשוט';

  @override
  String get ideWebBrowser => 'דפדפן אינטרנט';

  @override
  String get ideBrowserEnterUrl => 'הזינו URL בשורת הכתובת כדי להתחיל לגלוש';

  @override
  String get ideCodeServer => 'עורך';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'לשמור שינויים ב-⁨$fileName⁩?';
  }

  @override
  String get ideUnsavedChangesBody => 'השינויים שלכם יאבדו אם לא תשמרו אותם.';

  @override
  String get ideDontSave => 'לא לשמור';

  @override
  String get editorAutoSave => 'שמירה אוטומטית';

  @override
  String get editorAutoSaveDescription =>
      'שמירת שינויים אוטומטית בעורך המובנה.';

  @override
  String get editorAutoSaveOff => 'כבוי';

  @override
  String get editorAutoSaveAfterDelay => 'לאחר השהיה';

  @override
  String get editorAutoSaveOnFocusChange => 'בשינוי מיקוד';

  @override
  String get ideCodeServerUnavailable => '⁨code-server⁩ אינו זמין בשרת הזה';

  @override
  String get ideCodeServerUnavailableHint =>
      'התקינו ⁨code-server⁩ (⁨coder/code-server⁩) על מארח השרת, ואז פתחו את העורך מחדש.';

  @override
  String get ideCodeServerInstalling => 'מכין את העורך…';

  @override
  String get ideCodeServerOpenInBrowser => 'פתיחת העורך בדפדפן';

  @override
  String get ideCodeServerError => 'לא ניתן לפתוח את העורך';

  @override
  String get paneSuspendedCaption =>
      'הושעה כדי לחסוך במשאבים — נטען מחדש עם קבלת מיקוד';

  @override
  String get ideFolderLoadFailed => 'לא ניתן לטעון את התיקייה הזו';

  @override
  String get ideFileSearchFailed => 'לא ניתן לחפש קבצים';

  @override
  String get ideSearchInFiles => 'חיפוש בקבצים';

  @override
  String get ideNoContentMatches => 'אין התאמות';

  @override
  String get ideSourceControlCreatePr => 'יצירת בקשת משיכה';

  @override
  String get ideSourceControlNoChanges => 'אין שינויים';

  @override
  String get noReposInConversation => 'אין מאגרים בשיחה הזו';

  @override
  String get ideSourceControlNoSpace => 'פתחו שיחה כדי לראות את השינויים שלה';

  @override
  String get ideFileLoading => 'טוען…';

  @override
  String get ideFileBinary => 'קובץ בינארי';

  @override
  String get mcpApprovalMode => 'אישור כלים';

  @override
  String get mcpApprovalModeDescription =>
      'אילו פעולות של הכלים של Control Center עצמו, שנקראים דרך נקודת הקצה MCP שלו או על ידי הסוכנים שלו, רצות בלי לשאול. קריאות תמיד מותרות; דרגות גבוהות יותר מבקשות אישור. שרתים בתוך ריצה פועלים לפי מדיניות הפעולות של אותה ריצה.';

  @override
  String get mcpApprovalAlwaysAsk => 'לשאול תמיד';

  @override
  String get mcpApprovalWrite => 'אישור אוטומטי לכתיבות';

  @override
  String get mcpApprovalYolo => 'אישור אוטומטי להכול';

  @override
  String get mcpReconnect => 'התחברות מחדש';

  @override
  String get mcpStatusConnected => 'מחובר';

  @override
  String get mcpStatusConnecting => 'מתחבר…';

  @override
  String get mcpStatusNeedsAuth => 'נדרשת הרשאה';

  @override
  String get mcpStatusFailed => 'נכשל';

  @override
  String get mcpStatusCircuitOpen => 'מושהה';

  @override
  String get mcpStatusDisabled => 'מושבת';

  @override
  String get providersAndModels => 'ספקים ומודלים';

  @override
  String get providersAndModelsDescription =>
      'כל הספקים שהסוכן המובנה יכול להשתמש בהם — הגדירו מפתח API או התחברו דרך הדפדפן, צפו במודלים ובתמחור של כל ספק מחובר וקבעו באילו ספקים סביבת העבודה הזו רשאית להשתמש.';

  @override
  String get syncNow => 'סנכרון עכשיו';

  @override
  String syncNowResult(int applied, int failed) {
    return 'הסנכרון הושלם — $applied הוחלו, $failed נכשלו';
  }

  @override
  String syncNowFailed(String error) {
    return 'הסנכרון נכשל: ⁨$error⁩';
  }

  @override
  String get denied => 'נדחה';

  @override
  String get allowed => 'מותר';

  @override
  String allowProviderSemantic(String provider) {
    return 'לאפשר את ⁨$provider⁩';
  }

  @override
  String enabledViaEnv(String key) {
    return 'הופעל באמצעות ⁨$key⁩';
  }

  @override
  String costPerMillion(String input, String output) {
    return '⁨$input / $output⁩ למיליון';
  }

  @override
  String contextTokens(String tokens) {
    return 'הקשר של ⁨$tokens⁩';
  }

  @override
  String get subscriptionUsage => 'שימוש במינוי';

  @override
  String get subscriptionUsageUnavailable => 'לא זמין';

  @override
  String get subscriptionUsageExhausted => 'המכסה מוצתה';

  @override
  String get subscriptionUsageSignInRequired => 'יש להתחבר שוב';

  @override
  String get subscriptionUsageSignInExpired => 'ההתחברות פגה, תתחדש בהרצה הבאה';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% בשימוש';
  }

  @override
  String resetsIn(String duration) {
    return 'מתאפס בעוד $duration';
  }

  @override
  String get feedbackHelpful => 'זה עזר';

  @override
  String get feedbackNotHelpful => 'זה לא עזר';

  @override
  String get modeAgent => 'סוכן';

  @override
  String get modePlan => 'תכנון';

  @override
  String get modeReview => 'סקירה';

  @override
  String get modeOrchestrate => 'תזמור';

  @override
  String get modeAgentDescription =>
      'עובד על המשימה עצמה: קורא, עורך קבצים ומריץ פקודות.';

  @override
  String get modePlanDescription =>
      'קורא ומציע תוכנית לאישורך. לא משנה דבר עד שתאשר.';

  @override
  String get modeReviewDescription =>
      'סוקר את העבודה ומדווח על ממצאים. לא משנה דבר.';

  @override
  String get modeOrchestrateDescription =>
      'מאציל את העבודה לשיחות-משנה ומפקח עליהן. הוא לא יכול לערוך קבצים או להריץ פקודות בעצמו.';

  @override
  String get editorTheme => 'ערכת נושא לעורך';

  @override
  String get editorThemeDescription =>
      'ייבוא ערכת צבעים של VS Code כדי שתצוגת ה-diff והעורך המובנים יתאימו ל-IDE שלכם.';

  @override
  String get editorThemePasteHint =>
      'הדביקו את התוכן של קובץ JSON של ערכת צבעים של VS Code';

  @override
  String get editorThemeImported => 'ערכת הנושא יובאה';

  @override
  String get editorThemeInvalid => 'זה לא נראה כמו ערכת נושא תקינה של VS Code';

  @override
  String get importTheme => 'ייבוא ערכת נושא';

  @override
  String get clearTheme => 'ניקוי ערכת נושא';

  @override
  String get openInDiffViewer => 'פתיחה במציג ה-diff';

  @override
  String get shellCommand => 'פקודה';

  @override
  String get shellOutput => 'פלט';

  @override
  String get revertToHere => 'שחזור לנקודה זו';

  @override
  String get revertConfirmBody =>
      'להסתיר את ההודעות שאחרי נקודה זו ולהחזיר את שינויי הקבצים של הסוכן לתור הזה? אפשר לבטל את הפעולה.';

  @override
  String get revert => 'שחזור';

  @override
  String get revertedToHere => 'שוחזר לנקודה זו';

  @override
  String get nothingToRevert => 'אין מה לשחזר';

  @override
  String get undoRevert => 'ביטול השחזור';

  @override
  String get revertUndone => 'השחזור בוטל';

  @override
  String get systemBehavior => 'התנהגות המערכת';

  @override
  String get keepAwakeTitle => 'השארת המחשב ער בזמן שסוכנים פועלים';

  @override
  String get keepAwakeOnSubtitle => 'המחשב לא יעבור למצב שינה בזמן שסוכן עובד';

  @override
  String get keepAwakeOffSubtitle =>
      'המחשב עשוי לעבור למצב שינה גם בזמן שסוכן עובד';

  @override
  String get spaces => 'מרחבים';

  @override
  String get spacesHomeDescription => 'בחרו מרחב מהרשימה, או התחילו מרחב חדש.';

  @override
  String get noSpacesYet => 'אין מרחבים עדיין';

  @override
  String get newSpace => 'מרחב חדש';

  @override
  String get spaceName => 'שם המרחב';

  @override
  String get spaceReposHint => 'מאגרים לצירוף';

  @override
  String get newSpaceFolder => 'תיקייה חדשה';

  @override
  String get folderName => 'שם התיקייה';

  @override
  String get spaceFolderNone => 'ללא תיקייה';

  @override
  String get spaceFolderField => 'תיקייה';

  @override
  String get renameSpaceFolder => 'שינוי שם התיקייה';

  @override
  String get deleteSpaceFolder => 'מחיקת התיקייה';

  @override
  String get moveSpaceToFolder => 'העברה לתיקייה';

  @override
  String get removeSpaceFromFolder => 'הסרה מהתיקייה';

  @override
  String get spaceFolderActions => 'פעולות התיקייה';

  @override
  String get deleteFolderWithSpacesWarning =>
      'מחיקה לצמיתות של מרחבים מסירה את ההודעות ועצי העבודה שלהם עבור כולם. אי אפשר לבטל פעולה זו.';

  @override
  String get deleteSpacesInFolder => 'מחיקת המרחבים שבתיקייה הזו לצמיתות';

  @override
  String get deleteFolderAndSpaces => 'מחיקת התיקייה והמרחבים';

  @override
  String get keepSpacesInFolder => 'אחרת, המרחבים יישארו מחוץ לתיקיות.';

  @override
  String get noSpaceFoldersYet => 'עדיין אין תיקיות';

  @override
  String get spaceFolderPin => 'הצמדת התיקייה';

  @override
  String get spaceFolderUnpin => 'ביטול הצמדת התיקייה';

  @override
  String get spaceFolderCustomize => 'התאמה אישית…';

  @override
  String get spaceFolderCustomizeTitle => 'התאמה אישית של התיקייה';

  @override
  String get spaceFolderIconKindIcon => 'אייקון';

  @override
  String get spaceFolderIconKindEmoji => 'אמוג׳י';

  @override
  String get spaceFolderIconKindMonogram => 'מונוגרמה';

  @override
  String get spaceFolderEmojiHint => 'הקלידו או הדביקו אמוג׳י';

  @override
  String get spaceFolderMonogramHint => 'אות אחת עד שלוש';

  @override
  String get spaceFolderRemoveIcon => 'הסרת האייקון';

  @override
  String get spaceFolderNoIconsMatch => 'לא נמצאו אייקונים';

  @override
  String get spaceFolderColor => 'צבע';

  @override
  String get spaceFolderColorNeutral => 'ברירת מחדל';

  @override
  String get spaceFolderColorRed => 'אדום';

  @override
  String get spaceFolderColorOrange => 'כתום';

  @override
  String get spaceFolderColorAmber => 'ענבר';

  @override
  String get spaceFolderColorGreen => 'ירוק';

  @override
  String get spaceFolderColorTeal => 'טורקיז';

  @override
  String get spaceFolderColorBlue => 'כחול';

  @override
  String get spaceFolderColorPurple => 'סגול';

  @override
  String get spaceFolderColorPink => 'ורוד';

  @override
  String get spaceFolderPinnedTooltip => 'מוצמדת';

  @override
  String get spaceFolderSharedTooltip => 'משותפת';

  @override
  String spaceFolderShareTitle(String name) {
    return 'שיתוף של ״$name״';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'פרטית עד שתשתפו אותה. אנשים שתשתפו איתם יוכלו לפתוח את המרחבים שבתוכה, במידה שההרשאות שלהם למאגרים מאפשרות זאת.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'כל חברי סביבת העבודה הזאת רואים את התיקייה';

  @override
  String get spaceFolderShareAddPerson => 'הוספת אדם';

  @override
  String get spaceFolderShareRole => 'תפקיד';

  @override
  String get sidebarMoveUp => 'העברה למעלה';

  @override
  String get sidebarMoveDown => 'העברה למטה';

  @override
  String get spaceSortTooltip => 'מיון מרחבים';

  @override
  String get spaceSortSection => 'מיון לפי';

  @override
  String get spaceSortLastUserMessage => 'הודעה אחרונה של אדם';

  @override
  String get spaceSortCreatedAt => 'תאריך יצירה';

  @override
  String get spaceSortManual => 'ידני';

  @override
  String get spaceFolderDenied => 'אין לכם הרשאה לשנות את התיקייה הזו.';

  @override
  String get spaceFolderLocked =>
      'רק מי שיכול לערוך את התיקייה הזו, או לשתף את המרחב, יכול להוציא אותו ממנה.';

  @override
  String get spaceFolderNeedsShare =>
      'העברת המרחב הזה תשנה את מי שיכול לקרוא אותו. רק מי שיכול לשתף את המרחב יכול לעשות זאת.';

  @override
  String get spaceFolderActionFailed => 'לא ניתן לעדכן את התיקייה.';

  @override
  String get ideSourceControl => 'בקרת מקור';

  @override
  String get stagedChanges => 'שינויים ב-staging';

  @override
  String get changes => 'שינויים';

  @override
  String get stageFile => 'הוספה ל-staging';

  @override
  String get unstageFile => 'הסרה מ-staging';

  @override
  String get stageAll => 'הוספת כל השינויים ל-staging';

  @override
  String get unstageAll => 'הסרת הכול מ-staging';

  @override
  String get stageChangesToCommit => 'הוסיפו שינויים ל-staging כדי לבצע קומיט';

  @override
  String get syncToPrHead => 'משיכת הקומיטים האחרונים של ה-PR';

  @override
  String get syncedToPrHead => 'סונכרן לקומיטים האחרונים של ה-PR';

  @override
  String get syncPrHeadDirty => 'בצעו קומיט או בטלו את השינויים לפני הסנכרון';

  @override
  String get syncPrHeadFailed => 'לא ניתן היה להסתנכרן ל-head של ה-PR';

  @override
  String get spaceLabel => 'מרחב';

  @override
  String get keybindingNewSpace => 'מרחב חדש';

  @override
  String get jumpToLatest => 'קפיצה לסוף';

  @override
  String get streaming => 'בשידור חי';

  @override
  String get newMessages => 'חדש';

  @override
  String get copyLink => 'העתקת קישור';

  @override
  String get linkCopied => 'הקישור הועתק';

  @override
  String get agentResponding => 'הסוכן מגיב';

  @override
  String get agentFinished => 'הסוכן סיים';

  @override
  String get providerSignOut => 'התנתקות';

  @override
  String get providerWaitingForDeviceCode => 'ממתין שתאשרו את הקוד בדפדפן…';

  @override
  String get providerDeviceCodeHint =>
      'ודאו שהקוד הזה תואם לקוד שמוצג בדפדפן, ואז אשרו.';

  @override
  String get providerPlanUsageLoading => 'בודק את השימוש במסלול…';

  @override
  String get providerPlanUsageUnavailable => 'המסלול הזה לא דיווח על שימוש.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'להסיר את מפתח ה-API של ⁨$provider⁩?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'המפתח השמור יימחק ולא ניתן יהיה להציגו שוב. סוכנים שמשתמשים במודלים של ⁨$provider⁩ יפסיקו לעבוד עד שתדביקו מפתח חדש.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'להסיר את ⁨$provider⁩?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'הספק והמפתח השמור שלו יימחקו. סוכנים שמוצמדים למודלים של ⁨$provider⁩ יפסיקו לעבוד.';
  }

  @override
  String get providerApiKeyHint => 'הדביקו מפתח API';

  @override
  String get providerApiKeyStoredHint => 'הדביקו מפתח API נוסף כדי להוסיף אותו';

  @override
  String get providerAddAnotherAccount => 'הוספת חשבון נוסף';

  @override
  String get providerActiveBadge => 'פעיל';

  @override
  String get providerSignInExpired => 'פג תוקף הכניסה';

  @override
  String get providerOauthAccountFallback => 'חשבון OAuth';

  @override
  String get providerApiKeyFallback => 'מפתח API';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'להסיר את פרטי הגישה האלה?';

  @override
  String get providerSignOutAccountConfirmTitle => 'להתנתק מהחשבון הזה?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'סוכנים שמשתמשים ב-⁨$provider⁩ יעברו למפתחות ולחשבונות האחרים שלו. כשלא יישארו כאלה, הם ייעצרו עד שתוסיפו אחד.';
  }

  @override
  String get providerBaseUrlHint => 'כתובת בסיס (אופציונלי)';

  @override
  String get addProvider => 'הוספת ספק';

  @override
  String get noCustomProviders => 'אין ספקים מותאמים אישית עדיין.';

  @override
  String get providerNameLabel => 'שם';

  @override
  String get apiTypeLabel => 'סוג API';

  @override
  String get providerBaseUrlLabel => 'כתובת בסיס';

  @override
  String get providerApiKeyOptionalHint => 'מפתח API (אופציונלי)';

  @override
  String get dialectOpenAiCompatible => 'תואם OpenAI';

  @override
  String get dialectAnthropicCompatible => 'תואם Anthropic';

  @override
  String get removeProviderTooltip => 'הסרת ספק';

  @override
  String get providerLogInWithBrowser => 'התחברות דרך הדפדפן';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'התחברות אל ⁨$provider⁩';
  }

  @override
  String providerLoginFailed(String error) {
    return 'ההתחברות נכשלה: ⁨$error⁩';
  }

  @override
  String get providerWaitingForBrowser => 'ממתין שתאשרו בדפדפן…';

  @override
  String get providerPasteCodeHint => 'או הדביקו את הקוד מהדפדפן';

  @override
  String get providerCompleteLogin => 'סיום';

  @override
  String get providerConnectedApiKey => 'מחובר באמצעות מפתח API';

  @override
  String get providerConnectedOauth => 'מחובר';

  @override
  String providerConnectedAccount(String account) {
    return 'מחובר · ⁨$account⁩';
  }

  @override
  String get providerLocalReady => 'מקומי · מוכן';

  @override
  String get providerNotConnected => 'לא מחובר';

  @override
  String get preparingWorkspace => 'מכין את סביבת העבודה…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'מריץ את משימות ה-worktree של ⁨$repo⁩…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'משכפל את ⁨$repo⁩…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'מבצע checkout של בקשת המשיכה ב-⁨$repo⁩…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'מגדיר את הסוכן $agent…';
  }

  @override
  String get workspacePrepFailed => 'הכנת סביבת העבודה נכשלה';

  @override
  String get workspacePrepStopped => 'הכנת סביבת העבודה נעצרה';

  @override
  String get stopWorkspacePrep => 'עצירת ההכנה';

  @override
  String get stopWorkspacePrepTooltip => 'עצירת הכנת סביבת העבודה הזו';

  @override
  String get stopWorkspacePrepConfirm =>
      'לעצור את הכנת סביבת העבודה הזו? השכפול שמתבצע כעת יימחק — אפשר להתחיל אותו שוב מכאן.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count הודעות יישלחו כשההכנה תסתיים';
  }

  @override
  String get membersNav => 'חברים';

  @override
  String get membersSettingsDescription =>
      'אנשים עם גישה לסביבת עבודה זו: רשימת חברים, הזמנות ויומן ביקורת';

  @override
  String get memberRosterLabel => 'רשימת חברים';

  @override
  String get memberRepoAccessAction => 'גישה למאגרים';

  @override
  String memberRepoAccessTitle(String name) {
    return 'גישה למאגרים עבור $name';
  }

  @override
  String get roleOwner => 'בעלים';

  @override
  String get roleAdmin => 'מנהל';

  @override
  String get roleMember => 'חבר';

  @override
  String get roleViewer => 'צופה';

  @override
  String get roleGuest => 'אורח';

  @override
  String get removeMemberTitle => 'הסרת חבר';

  @override
  String removeMemberConfirm(String name) {
    return 'להסיר את $name מסביבת העבודה הזו? הגישה נשללת מיידית.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name הוא הבעלים היחיד של $count מסמכים. בחרו מי ייקח אותם על עצמם.',
      two: '$name הוא הבעלים היחיד של שני מסמכים. בחרו מי ייקח אותם על עצמם.',
      one: '$name הוא הבעלים היחיד של מסמך אחד. בחרו מי ייקח אותו על עצמו.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'בעלים חדש';

  @override
  String get removeMemberCheckFailed =>
      'לא ניתן לבדוק אילו מסמכים שייכים לחבר זה.';

  @override
  String get transferOwnershipAction => 'העברת בעלות';

  @override
  String get transferOwnershipTitle => 'העברת בעלות';

  @override
  String transferOwnershipConfirm(String name) {
    return 'להפוך את $name לבעלים של סביבת העבודה הזו? התפקיד שלכם ישתנה למנהל. רק בעלים יכול למחוק את סביבת העבודה או לשנות תפקיד של מנהל אחר.';
  }

  @override
  String get transferOwnershipCta => 'העברה';

  @override
  String get auditTrailLabel => 'יומן ביקורת הרשאות';

  @override
  String get auditTrailDescription =>
      'כל אישור וכל סירוב, משורשרים בשרשרת גיבוב כך שרשומה ששונתה או נמחקה ניתנת לזיהוי.';

  @override
  String get auditVerifyChain => 'אימות השרשרת';

  @override
  String auditChainIntact(int count) {
    return 'השרשרת תקינה — אומתו $count רשומות';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'השרשרת נשברה ברשומה $seq: $reason';
  }

  @override
  String get auditEmpty => 'עדיין לא נרשמו החלטות.';

  @override
  String get auditDenied => 'נדחה';

  @override
  String get auditAllowed => 'אושר';

  @override
  String auditOnBehalfOf(String user) {
    return 'עבור $user';
  }

  @override
  String get policyTemplatesLabel => 'תבניות מדיניות';

  @override
  String get policyTemplatesDescription =>
      'החילו עמדת פתיחה, או העבירו מדיניות בין סביבות עבודה.';

  @override
  String get policyTemplateStrict => 'מחמירה';

  @override
  String get policyTemplateBalanced => 'מאוזנת';

  @override
  String get policyTemplatePermissive => 'מתירנית';

  @override
  String get policyTemplateApply => 'החלה';

  @override
  String policyTemplateApplied(int count) {
    return 'הוחלו $count כללים';
  }

  @override
  String get policyExport => 'העתקת מדיניות';

  @override
  String get policyExported => 'המדיניות הועתקה ללוח';

  @override
  String get policyImport => 'הדבקת מדיניות';

  @override
  String policyImported(int count) {
    return 'יובאו $count כללים';
  }

  @override
  String get approveAndRemember => 'אישור ל-8 שעות';

  @override
  String get approveAndRememberTooltip =>
      'מאשר את הפעולה הזו ומפסיק לשאול על פעולות דומות במרחב הזה למשך 8 שעות. התוקף פג מעצמו.';

  @override
  String get unknownUserLabel => 'משתמש לא ידוע';

  @override
  String get inviteMember => 'הזמנת חבר';

  @override
  String get inviteRepoAccessHeader => 'גישה למאגרים';

  @override
  String get inviteRepoAccessExplainer =>
      'רק המאגרים שתסמנו ישותפו עם המוזמן, ברמה שתבחרו. כל השאר נשאר מוסתר.';

  @override
  String get grantLevelRead => 'קריאה';

  @override
  String get grantLevelReview => 'סקירה';

  @override
  String get grantLevelWrite => 'כתיבה';

  @override
  String get inviteExpiryLabel => 'פג תוקף בעוד';

  @override
  String get expiryOneDay => 'יום אחד';

  @override
  String get expirySevenDays => '7 ימים';

  @override
  String get expiryThirtyDays => '30 יום';

  @override
  String get createInviteAction => 'יצירת הזמנה';

  @override
  String get inviteOneTimeCodeLabel => 'קוד חד-פעמי';

  @override
  String get inviteCodeShownOnce =>
      'הקוד מוצג פעם אחת בלבד — העתיקו אותו עכשיו.';

  @override
  String get inviteLinkLabel => 'קישור הזמנה';

  @override
  String get inviteRedeemHint =>
      'שתפו את הקוד עם המוזמן; הוא ימומש מול כתובת ה-URL של השרת שלכם.';

  @override
  String get inviteScanQr => 'או סרקו כדי לממש';

  @override
  String get inviteLoopbackWarningTitle => 'ההזמנה מצביעה על כתובת מקומית';

  @override
  String get inviteLoopbackWarningBody =>
      'משתפי פעולה במחשבים אחרים לא יוכלו להגיע לשרת הזה. הפעילו מנהרה (הגדרות ← אינטגרציות ← שיתוף השרת הזה) או קשרו את השרת לרשת שלכם כדי שמשתמשים מחוץ למחשב יוכלו להתחבר.';

  @override
  String get inviteStatusOpen => 'פתוחה';

  @override
  String get inviteStatusUsed => 'נוצלה';

  @override
  String get inviteStatusRevoked => 'בוטלה';

  @override
  String get inviteStatusExpired => 'פג תוקפה';

  @override
  String inviteCreatedTime(String time) {
    return 'נוצרה $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'פג תוקף $date';
  }

  @override
  String get noActivityYet => 'אין פעילות עדיין';

  @override
  String get couldNotLoadMembers => 'לא ניתן היה לטעון את החברים';

  @override
  String get couldNotLoadInvites => 'לא ניתן היה לטעון את ההזמנות';

  @override
  String get couldNotLoadActivity => 'לא ניתן היה לטעון את הפעילות';

  @override
  String get yourDevices => 'המכשירים שלכם';

  @override
  String get yourDevicesDescription => 'לקוחות המצומדים לחשבון שלכם בשרת הזה.';

  @override
  String get noOwnDevices => 'עדיין לא מצומדים מכשירים לחשבון שלכם';

  @override
  String get renameDeviceTitle => 'שינוי שם המכשיר';

  @override
  String get revokeDeviceTitle => 'שלילת מכשיר';

  @override
  String revokeDeviceConfirm(String label) {
    return 'לשלול את ⁨$label⁩? הוא ינותק מיידית ולא יוכל עוד לגשת לשרת הזה.';
  }

  @override
  String devicePairedTime(String time) {
    return 'צומד $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'נראה לאחרונה $time';
  }

  @override
  String get deviceNeverSeen => 'מעולם לא התחבר';

  @override
  String get deviceAwaitingApproval => 'ממתין לאישור';

  @override
  String get profileSectionLabel => 'פרופיל';

  @override
  String get displayNameLabel => 'שם תצוגה';

  @override
  String get emailLabel => 'אימייל';

  @override
  String get gitAuthorNameLabel => 'שם המחבר ב-Git';

  @override
  String get gitAuthorEmailLabel => 'אימייל המחבר ב-Git';

  @override
  String get profileSaved => 'הפרופיל נשמר';

  @override
  String get presenceOnline => 'מחובר';

  @override
  String get presenceIdle => 'לא פעיל';

  @override
  String get presenceTyping => 'מקליד…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'מי מחובר';

  @override
  String presencePlusCount(int count) {
    return '⁨+$count⁩';
  }

  @override
  String get dndTooltipOn => 'הפעלת \'נא לא להפריע\'';

  @override
  String get dndTooltipOff => 'כיבוי \'נא לא להפריע\'';

  @override
  String get startPresenting => 'התחלת הצגה';

  @override
  String get stopPresenting => 'עצירת הצגה';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name מציג';
  }

  @override
  String get spotlightLeave => 'יציאה';

  @override
  String typingIndicator(String name) {
    return '$name מקליד…';
  }

  @override
  String get ideTabNotes => 'הערות';

  @override
  String get ideSidebarAllViews => 'כל התצוגות';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'כל התצוגות ($count מוסתרות)';
  }

  @override
  String get ideSidebarPinView => 'הצמדה לסרגל הצד';

  @override
  String get ideSidebarUnpinView => 'ביטול הצמדה מסרגל הצד';

  @override
  String get notesEmptyHint => 'הוסיפו הערה למי שימשיך את השיחה הזו…';

  @override
  String get notesEditTooltip => 'עריכת הערה';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'עודכן על ידי $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name עורך';
  }

  @override
  String get notesSaveFailed => 'לא ניתן היה לשמור את ההערה';

  @override
  String get reactionAddTooltip => 'הוספת תגובת אימוג\'י';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'תגובה עם $emoji';
  }

  @override
  String get reactionThumbsUp => 'אגודל למעלה';

  @override
  String get reactionThumbsDown => 'אגודל למטה';

  @override
  String get reactionLaugh => 'צחוק';

  @override
  String get reactionHooray => 'הידד';

  @override
  String get reactionConfused => 'בלבול';

  @override
  String get reactionHeart => 'לב';

  @override
  String get reactionRocket => 'רקטה';

  @override
  String get reactionEyes => 'עיניים';

  @override
  String get commentReact => 'תגובה';

  @override
  String get commentResolveThread => 'פתרון השרשור';

  @override
  String get commentReopenThread => 'פתיחת השרשור מחדש';

  @override
  String get commentCopyLink => 'העתקת קישור לתגובה';

  @override
  String get commentCopyMarkdown => 'העתקה כ-Markdown';

  @override
  String get commentCopyThreadMarkdown => 'העתקת השרשור כ-Markdown';

  @override
  String get commentCopyPrompt => 'העתקה כהנחיה';

  @override
  String get commentCopyThreadPrompt => 'העתקת השרשור כהנחיה';

  @override
  String get commentSendToAgent => 'שליחה לסוכן';

  @override
  String get commentDelete => 'מחיקת תגובה';

  @override
  String get commentEdit => 'עריכת תגובה';

  @override
  String get commentActions => 'פעולות תגובה';

  @override
  String get commentDeleteTitle => 'למחוק את התגובה הזו?';

  @override
  String get commentDeleteBody => 'היא תוסר מבקשת המשיכה.';

  @override
  String get commentSentToAgent => 'נשלח לסוכן';

  @override
  String get commentSendFailed => 'לא ניתן לשלוח את התגובה לסוכן';

  @override
  String get commentDeleteFailed => 'לא ניתן למחוק את התגובה';

  @override
  String get autonomyDialLabel => 'אוטונומיה';

  @override
  String get autonomyProposeOnly => 'הצעות בלבד';

  @override
  String get autonomyActWithApproval => 'פעולה באישור';

  @override
  String get autonomyActFreely => 'פעולה חופשית';

  @override
  String get autonomyDefaultOption => 'ברירת מחדל';

  @override
  String get checkerLabel => 'בודק';

  @override
  String get checkerNone => 'ללא';

  @override
  String get checkerCaption => 'הבודק סוקר הרצות שהושלמו של סוכנים אחרים.';

  @override
  String get takeoverTooltip => 'השתלטות על עץ העבודה';

  @override
  String get takeoverBannerSelf => 'השתלטתם על עץ העבודה של השיחה הזו';

  @override
  String takeoverBannerOther(String name) {
    return '$name השתלט על עץ העבודה של השיחה הזו';
  }

  @override
  String get handBackButton => 'החזרת שליטה';

  @override
  String get handBackDialogTitle => 'החזרת עץ העבודה';

  @override
  String get handBackDialogNoteHint => 'הערה אופציונלית לסוכן…';

  @override
  String takeoverFailed(String message) {
    return 'ההשתלטות נכשלה: ⁨$message⁩';
  }

  @override
  String handBackFailed(String message) {
    return 'החזרת השליטה נכשלה: ⁨$message⁩';
  }

  @override
  String get planReject => 'דחייה';

  @override
  String get recentLabel => 'אחרונים';

  @override
  String get cheatSheetTitle => 'קיצורי מקלדת';

  @override
  String get cheatSheetGlobal => 'כללי';

  @override
  String get cheatSheetThisScreen => 'המסך הזה';

  @override
  String get cheatSheetReservedInBrowser => 'שמור לדפדפן';

  @override
  String get keybindingCheatSheet => 'קיצורי מקלדת';

  @override
  String get keybindingUndo => 'ביטול';

  @override
  String get keybindingRedo => 'ביצוע מחדש';

  @override
  String get undone => 'בוטל';

  @override
  String get redone => 'בוצע מחדש';

  @override
  String get undoFailed => 'לא ניתן היה לבטל';

  @override
  String get undoLabelTicketEdit => 'עריכת כרטיס';

  @override
  String get undoLabelMessageEdit => 'עריכת הודעה';

  @override
  String get undoLabelTodoStatus => 'סטטוס משימה';

  @override
  String get inboxTitle => 'דואר נכנס';

  @override
  String get inboxReview => 'סקירה';

  @override
  String get inboxOpen => 'פתיחה';

  @override
  String get inboxAllCaughtUp => 'הכול טופל';

  @override
  String get inboxGitHubDownTitle => 'ייתכן שיש תקלה ב-GitHub';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub מדווח על ⁨$status⁩, ולכן ייתכן שבקשות משיכה חסרות מהרשימה הזו ולא באמת הסתיימו.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'לא ניתן היה לאמת את חשבון ה-GitHub שלכם';

  @override
  String get inboxGitHubIdentityBody =>
      'הדואר הנכנס ממוין לפי הזהות שלכם ב-GitHub. עד שהיא נטענת הוא נשאר ריק, גם כשבקשות משיכה ממתינות לכם.';

  @override
  String get inboxSeverityBlocking => 'חסום';

  @override
  String get inboxSeverityWaiting => 'ממתין';

  @override
  String get inboxSeverityInfo => 'מידע';

  @override
  String get inboxSyncFailed => 'הסנכרון נכשל';

  @override
  String get inboxNeedsYourAttention => 'דורש את תשומת ליבכם';

  @override
  String get inboxSectionNeedsYourReview => 'ממתינות לסקירה שלכם';

  @override
  String get inboxSectionReturnedToYou => 'הוחזרו אליכם';

  @override
  String get inboxSectionApproved => 'אושרו';

  @override
  String get inboxSectionDrafts => 'טיוטות';

  @override
  String get inboxSectionWaitingForReviewers => 'ממתינות לסוקרים';

  @override
  String get inboxSectionMergingAndMerged => 'במיזוג ומוזגו לאחרונה';

  @override
  String get inboxSectionWaitingForAuthor => 'ממתינות למחבר';

  @override
  String get inboxColumnTitle => 'כותרת';

  @override
  String get inboxColumnChanges => 'שינויים';

  @override
  String get inboxColumnUpdated => 'עודכן';

  @override
  String get inboxReviewApproved => 'אושר';

  @override
  String get inboxReviewChangesRequested => 'התבקשו שינויים';

  @override
  String get inboxHeroSubtitle =>
      'כל בקשת משיכה שנוגעת אליכם, ממוינת לפי הצעד הבא.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count בקשות משיכה ממתינות לסקירה שלכם',
      many: '$count בקשות משיכה ממתינות לסקירה שלכם',
      two: 'שתי בקשות משיכה ממתינות לסקירה שלכם',
      one: 'בקשת משיכה אחת ממתינה לסקירה שלכם',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הוחזרו אליכם',
      many: '$count הוחזרו אליכם',
      two: 'שתיים הוחזרו אליכם',
      one: 'אחת הוחזרה אליכם',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted => 'השינוי לא נשמר ולכן בוטל';

  @override
  String get offlinePendingLabel => 'ממתין';

  @override
  String get offlineSyncingLabel => 'מסתנכרן';

  @override
  String get copyLinkLabel => 'העתקת קישור לעמוד הזה';

  @override
  String get agentsSectionLabel => 'סוכנים';

  @override
  String get fleetWorkersTitle => 'וורקרים';

  @override
  String get fleetWorkersSubtitle => 'מכונות זמינות להרצת עבודות';

  @override
  String get fleetJobsTitle => 'עבודות';

  @override
  String get fleetJobsSubtitle => 'עבודה שמפוזרת על פני הצי';

  @override
  String get fleetNoWorkers =>
      'אין וורקרים עדיין — מכונה נוספת שמריצה ⁨`cc_worker --server <url>`⁩ מצטרפת לצי.';

  @override
  String get fleetNoJobs => 'אין עבודות.';

  @override
  String get fleetError => 'לא ניתן היה לטעון את הצי';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ליבות',
      many: '$count ליבות',
      two: 'שתי ליבות',
      one: 'ליבה אחת',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'פעימה $time';
  }

  @override
  String get fleetNoHeartbeat => 'אין פעימה עדיין';

  @override
  String fleetLastErrorLabel(String error) {
    return 'שגיאה אחרונה: ⁨$error⁩';
  }

  @override
  String get fleetDrain => 'ריקון';

  @override
  String get fleetResume => 'חידוש';

  @override
  String get fleetRevoke => 'שלילה';

  @override
  String get fleetRemove => 'הסרה';

  @override
  String get fleetRevokeTitle => 'לשלול את הוורקר?';

  @override
  String fleetRevokeBody(String name) {
    return 'לשלול את ⁨$name⁩? ההפעלה שלו תסתיים וכל עבודה פעילה תוקצה מחדש.';
  }

  @override
  String get fleetRemoveTitle => 'להסיר את הוורקר?';

  @override
  String fleetRemoveBody(String name) {
    return 'להסיר את ⁨$name⁩ מהצי? הרשומה שלו תימחק.';
  }

  @override
  String get fleetActionFailed => 'הפעולה נכשלה';

  @override
  String get fleetJobUnassigned => 'לא משויכת';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '⁨$attempts/$max⁩ ניסיונות';
  }

  @override
  String get fleetPlacementReasons => 'החלטות שיבוץ';

  @override
  String get fleetNoPlacements => 'אין החלטות שיבוץ עדיין.';

  @override
  String get fleetStatusOnline => 'מחובר';

  @override
  String get fleetStatusDraining => 'מתרוקן';

  @override
  String get fleetStatusOffline => 'מנותק';

  @override
  String get fleetStatusIncompatible => 'לא תואם';

  @override
  String get fleetStatusRevoked => 'נשלל';

  @override
  String get fleetJobStatusQueued => 'בתור';

  @override
  String get fleetJobStatusRunning => 'בביצוע';

  @override
  String get fleetJobStatusSucceeded => 'הושלמה';

  @override
  String get fleetJobStatusFailed => 'נכשלה';

  @override
  String get fleetJobStatusCancelled => 'בוטלה';

  @override
  String get evalsNoSuites => 'אין חבילות הערכה עדיין.';

  @override
  String get evalsError => 'לא ניתן היה לטעון את ההערכות';

  @override
  String get evalsStarterBadge => 'התחלתית';

  @override
  String evalsDefaultBatch(int count) {
    return 'אצוות ברירת מחדל של $count';
  }

  @override
  String get evalsRecentRuns => 'הרצות אחרונות';

  @override
  String get evalsNoRuns => 'אין הרצות עדיין.';

  @override
  String get evalsPassRate => 'שיעור הצלחה';

  @override
  String evalsBatchTimes(int count) {
    return '⁨× $count⁩';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'על ידי $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'ההערכה הסתיימה — $rate עברו';
  }

  @override
  String get evalsRunFailed => 'לא ניתן היה להריץ את החבילה';

  @override
  String get evalsRun => 'הרצה';

  @override
  String get evalsStatusQueued => 'בתור';

  @override
  String get evalsStatusRunning => 'בביצוע';

  @override
  String get evalsStatusPassed => 'עבר';

  @override
  String get evalsStatusFailed => 'נכשל';

  @override
  String get bannerCalendarReconnect => 'התחברות מחדש';

  @override
  String get bannerView => 'צפייה';

  @override
  String get soundscapeTitle => 'נופי צליל';

  @override
  String get soundscapePlay => 'ניגון';

  @override
  String get soundscapePause => 'השהיה';

  @override
  String get soundscapeMoodLabel => 'אווירה';

  @override
  String get soundscapeMoodFocus => 'ריכוז';

  @override
  String get soundscapeMoodRelax => 'רגיעה';

  @override
  String get soundscapeMoodSleep => 'שינה';

  @override
  String get soundscapeMoodRise => 'עלייה';

  @override
  String get soundscapeVolumeLabel => 'עוצמת שמע';

  @override
  String get soundscapeTuneLabel => 'כוונון';

  @override
  String get soundscapeTuneMellow => 'רך';

  @override
  String get soundscapeTuneBright => 'בהיר';

  @override
  String get soundscapeTuneEnergetic => 'אנרגטי';

  @override
  String get soundscapeTuneSpacy => 'חללי';

  @override
  String get soundscapeTuneResetHint => 'הקשה כפולה לאיפוס';

  @override
  String get soundscapeSceneLabel => 'מתנגן עכשיו';

  @override
  String get soundscapeSceneLoading => 'מכוונן את האווירה…';

  @override
  String soundscapeTemperature(int degrees) {
    return '⁨$degrees°C⁩';
  }

  @override
  String get soundscapeLocationLabel => 'מיקום';

  @override
  String get soundscapeLocationDetecting => 'מזהה מיקום…';

  @override
  String get soundscapeLocationAutoNote => 'המיקום מגיע מהמכשיר הזה.';

  @override
  String get soundscapeRefreshWeather => 'רענון מזג האוויר';

  @override
  String get soundscapeAutoStartLabel => 'הפעלה עם מצב ריכוז';

  @override
  String get soundscapeAutoStartDescription =>
      'השמעת נוף צליל אוטומטית בתחילת סשן ריכוז.';

  @override
  String get soundscapeReturnToApp => 'חזרה לאפליקציה';

  @override
  String get soundscapePopOut => 'פתיחת הנגן בחלון צף';

  @override
  String get discussion => 'דיון';

  @override
  String get chat => 'צ\'אט';

  @override
  String get saving => 'שומר…';

  @override
  String get saved => 'נשמר';

  @override
  String get saveFailed => 'לא ניתן היה לשמור';

  @override
  String get commitAndPush => 'קומיט ודחיפה';

  @override
  String get commit => 'קומיט';

  @override
  String get commitAmend => 'קומיט (amend)';

  @override
  String get commitAndSync => 'קומיט וסנכרון';

  @override
  String get scmSyncChanges => 'סנכרון שינויים';

  @override
  String get scmPublishBranch => 'פרסום הענף';

  @override
  String get scmSyncFailed => 'הסנכרון נכשל';

  @override
  String get scmSyncDirty => 'בצע קומיט או בטל שינויים לפני הסנכרון';

  @override
  String get scmSynced => 'סונכרן';

  @override
  String get scmPushRefused => 'הדחיפה נדחתה';

  @override
  String get scmPulledPushRefused => 'נמשך, אבל הדחיפה נדחתה';

  @override
  String get scmPushRefusedHint => 'השרת המרוחק או הוק דחה את העדכון';

  @override
  String get scmSelectBranch => 'בחירת ענף למעבר';

  @override
  String get scmCreateBranch => 'יצירת ענף חדש…';

  @override
  String get scmCreateBranchFrom => 'יצירת ענף חדש מתוך…';

  @override
  String get scmCheckoutDetached => 'מעבר ל-HEAD מנותק…';

  @override
  String get scmBranchName => 'שם הענף';

  @override
  String get scmCreateBranchTitle => 'יצירת ענף';

  @override
  String scmFromRef(String ref) {
    return 'מתוך ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'לא ניתן להחליף ענף';

  @override
  String get scmCheckoutDirty =>
      'יש לבצע commit או לבטל שינויים לפני החלפת ענף';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'עברת אל ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'מנותק ב-⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'HEAD מנותק';

  @override
  String get scmNoBranches => 'אין ענפים תואמים';

  @override
  String get scmBranches => 'ענפים';

  @override
  String get scmRemoteBranches => 'ענפים מרוחקים';

  @override
  String get scmTags => 'תגיות';

  @override
  String get scmPickStartPoint => 'בחירת נקודת התחלה';

  @override
  String get scmSwitchBranch => 'החלפת ענף';

  @override
  String get scmPullConflictTitle => 'משיכה תיצור התנגשות';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'משיכת $count קומיטים אל ⁨$branch⁩ תתנגש עם העבודה בעותק הזה.';
  }

  @override
  String get scmAskAi => 'בקש מ-AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'משוך את ⁨$branch⁩ ב-⁨$repo⁩. הוא בפיגור של $count קומיטים מהמקור, והמשיכה מתנגשת עם העבודה המקומית. פתור את ההתנגשויות וסיים את המשיכה.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'הודעה ($shortcut לקומיט על “$branch”)';
  }

  @override
  String get committed => 'הקומיט בוצע';

  @override
  String get commitAmended => 'הקומיט תוקן';

  @override
  String get commitFailed => 'הקומיט נכשל';

  @override
  String get moreCommitActions => 'פעולות קומיט נוספות';

  @override
  String get sourceControl => 'בקרת מקור';

  @override
  String get openInEditor => 'פתיחה בעורך';

  @override
  String get regexTesterTitle => 'בדיקת ביטוי רגולרי';

  @override
  String get regexTesterHint => 'הקלד דוגמה';

  @override
  String get regexMatch => 'התאמה';

  @override
  String get regexNoMatch => 'אין התאמה';

  @override
  String get regexInvalidPattern => 'תבנית לא תקינה';

  @override
  String get symbolLookupNone => 'אין הגדרה באינדקס או בבקשת המשיכה הזו';

  @override
  String get symbolLookupInDiff => 'נמצא בבקשת המשיכה הזו';

  @override
  String get symbolLookupFromBase =>
      'מתוך ה-checkout הבסיסי — עץ העבודה של ה-PR הזה עדיין לא באינדקס';

  @override
  String get symbolImplementations => 'מימושים';

  @override
  String symbolCallersCount(int count) {
    return '$count קוראים';
  }

  @override
  String get commitMessageHint => 'הודעת קומיט';

  @override
  String get pushedToPr => 'נדחף ל-PR';

  @override
  String get pushFailed => 'הדחיפה נכשלה';

  @override
  String get reviewFindings => 'ממצאים';

  @override
  String get treeLabel => 'עץ';

  @override
  String get diffViewSettings => 'הגדרות תצוגת ה-diff';

  @override
  String get splitViewLabel => 'מפוצלת';

  @override
  String get unifiedViewLabel => 'מאוחדת';

  @override
  String get wrapLines => 'גלישת שורות';

  @override
  String get shiftClickSelectRange => 'לחיצה עם Shift לבחירת טווח';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים',
      many: '$count קבצים',
      two: 'שני קבצים',
      one: 'קובץ אחד',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'PR קטן — $files, כ-$minutes דק\' לסקירה';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'PR בינוני — $files, שריינו כ-$minutes דק\' לסקירה';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'PR גדול — $files, שקלו לפצל לפני הסקירה';
  }

  @override
  String get searchInFiles => 'חיפוש בקבצים';

  @override
  String get showFileList => 'הצגת רשימת הקבצים';

  @override
  String get searchInFilesHintField => 'חיפוש בקבצים…';

  @override
  String get searchInFilesHint => 'חיפוש בכל קובצי בקשת המשיכה';

  @override
  String get searchInWholeRepo => 'חיפוש בכל המאגר';

  @override
  String get searchInThisPullRequest => 'חיפוש בבקשת המשיכה הזו';

  @override
  String get searchNoResults => 'לא נמצאו תוצאות';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תוצאות',
      many: '$count תוצאות',
      two: 'שתי תוצאות',
      one: 'תוצאה אחת',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files קבצים',
      many: '$files קבצים',
      two: 'שני קבצים',
      one: 'קובץ אחד',
    );
    return '$_temp0 בתוך $_temp1';
  }

  @override
  String get discardChangesTitle => 'לבטל את השינויים?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לבטל את השינויים ב-$count קבצים ולחזור ל-HEAD?',
      many: 'לבטל את השינויים ב-$count קבצים ולחזור ל-HEAD?',
      two: 'לבטל את השינויים בשני קבצים ולחזור ל-HEAD?',
      one: 'לבטל את השינויים בקובץ אחד ולחזור ל-HEAD?',
    );
    return '$_temp0 לא ניתן לבטל פעולה זו.';
  }

  @override
  String get discardAll => 'ביטול הכול';

  @override
  String get discardFailed => 'ביטול השינויים נכשל';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'השינויים ב-$count קבצים בוטלו',
      many: 'השינויים ב-$count קבצים בוטלו',
      two: 'השינויים בשני קבצים בוטלו',
      one: 'השינויים בקובץ אחד בוטלו',
    );
    return '$_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: 'השינויים ב-$reverted קבצים בוטלו',
      many: 'השינויים ב-$reverted קבצים בוטלו',
      two: 'השינויים בשני קבצים בוטלו',
      one: 'השינויים בקובץ אחד בוטלו',
    );
    return '$_temp0; $skipped דולגו (לא במעקב)';
  }

  @override
  String get prWorktreeUnavailable => 'סביבת העבודה אינה מוכנה';

  @override
  String get prWorktreeUnavailableHint =>
      'הכנת הקבצים של בקשת המשיכה נכשלה. פתחו מחדש את בקשת המשיכה כדי לנסות שוב.';

  @override
  String get timestampRelativeLabel => 'יחסי';

  @override
  String get timestampRawLabel => 'חותמת זמן';

  @override
  String get previewDeployment => 'תצוגה מקדימה של פריסה';

  @override
  String previewDeploymentTab(String site) {
    return 'תצוגה מקדימה: ⁨$site⁩';
  }

  @override
  String get askForReview => 'בקשת סקירה…';

  @override
  String get closePrsConfirmTitle => 'לסגור בקשות משיכה?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לסגור $count בקשות משיכה?',
      many: 'לסגור $count בקשות משיכה?',
      two: 'לסגור שתי בקשות משיכה?',
      one: 'לסגור בקשת משיכה אחת?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נסגרו $count בקשות משיכה',
      many: 'נסגרו $count בקשות משיכה',
      two: 'נסגרו שתי בקשות משיכה',
      one: 'נסגרה בקשת משיכה אחת',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הוקצו $count בקשות משיכה',
      many: 'הוקצו $count בקשות משיכה',
      two: 'הוקצו שתי בקשות משיכה',
      one: 'הוקצתה בקשת משיכה אחת',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התבקשה סקירה על $count בקשות משיכה',
      many: 'התבקשה סקירה על $count בקשות משיכה',
      two: 'התבקשה סקירה על שתי בקשות משיכה',
      one: 'התבקשה סקירה על בקשת משיכה אחת',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פעולות נכשלו',
      many: '$count פעולות נכשלו',
      two: 'שתי פעולות נכשלו',
      one: 'פעולה אחת נכשלה',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'תרשים';

  @override
  String get diagramViewSource => 'הצגת המקור';

  @override
  String get diagramHideSource => 'הסתרת המקור';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'תצוגה מקדימה של התרשים אינה זמינה (⁨$reason⁩)';
  }

  @override
  String get planUnavailable => 'התוכנית אינה זמינה';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שלבים',
      many: '$count שלבים',
      two: 'שני שלבים',
      one: 'שלב אחד',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'אישור והרצה';

  @override
  String get planStatusProposed => 'תוכנית';

  @override
  String get planStatusApproved => 'התוכנית אושרה';

  @override
  String get planStatusRejected => 'התוכנית נדחתה';

  @override
  String get planStatusSuperseded => 'התוכנית הוחלפה';

  @override
  String planRevisionLabel(int revision) {
    return 'גרסה $revision';
  }

  @override
  String get planOpen => 'פתיחת התוכנית';

  @override
  String get planTabTitle => 'תוכנית';

  @override
  String get planRefineTitle => 'לחדד את התוכנית';

  @override
  String get planRefineHint => 'מה צריך להשתנות?';

  @override
  String get planRejectTitle => 'דחיית התוכנית';

  @override
  String get planRejectReasonHint => 'למה? (לא חובה)';

  @override
  String get planStepsHeading => 'שלבים';

  @override
  String get planClarificationsHeading => 'הבהרות';

  @override
  String planDependsOn(String steps) {
    return 'תלוי ב-$steps';
  }

  @override
  String get modeDegraded => 'מופחת';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'מצב $mode על ⁨$adapter⁩ מסתמך על ארגז החול בלבד; כלי הקבצים של הסוכן עצמו אינם מיורטים.';
  }

  @override
  String get artifactUnavailable => 'התוצר אינו זמין';

  @override
  String artifactRevisionLabel(int count) {
    return '$count גרסאות';
  }

  @override
  String get artifactShowMore => 'הצגת עוד';

  @override
  String get artifactShowLess => 'הצגת פחות';

  @override
  String get artifactCopy => 'העתקה';

  @override
  String get artifactCopied => 'התוצר הועתק';

  @override
  String get artifactsTabLabel => 'תוצרים';

  @override
  String get ideTabMemory => 'זיכרון';

  @override
  String get spaceMemoryEmptyTitle => 'למרחב הזה עדיין אין זיכרון';

  @override
  String get spaceMemoryEmptyBody =>
      'כל הרצה במרחב הזה קוראת את הזיכרון שלה לפני שהיא מתחילה. רשום החלטות, מוסכמות ומיקום של דברים, וצרף את הכרטיסים והמסמכים החשובים.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'כל הרצה במרחב הזה קוראת את הזיכרון שלה לפני שהיא מתחילה. עדיין אף אחד לא כתב אותו.';

  @override
  String get spaceMemoryWrite => 'כתיבת זיכרון';

  @override
  String get spaceMemoryEdit => 'עריכה';

  @override
  String get spaceMemoryEditorHint =>
      'החלטות, מוסכמות, היכן נמצאים דברים, שאלות פתוחות…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'עודכן על ידי $name $time';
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
      other: '$countString מתוך $limitString תווים',
      two: '$countString מתוך $limitString תווים',
      one: '$countString מתוך 1 תו',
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
          '$overString תווים מעבר לגבול. שמור את הזיכרון קצר וצרף מסמך לחומר ארוך יותר.',
      two:
          '$overString תווים מעבר לגבול. שמור את הזיכרון קצר וצרף מסמך לחומר ארוך יותר.',
      one: 'תו אחד מעבר לגבול. שמור את הזיכרון קצר וצרף מסמך לחומר ארוך יותר.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'אפשר לקרוא את הזיכרון הזה, אבל לא לשנות אותו.';

  @override
  String get spaceMemoryConflictTitle => 'הזיכרון השתנה בזמן שערכת אותו';

  @override
  String get spaceMemoryConflictBody =>
      'השווה בין הגרסה השמורה לטיוטה שלך, ואז טען את הגרסה השמורה או שמור את הטיוטה שלך במקומה.';

  @override
  String get spaceMemoryConflictLatest => 'הגרסה השמורה';

  @override
  String get spaceMemoryConflictDraft => 'הטיוטה שלך';

  @override
  String get spaceMemoryConflictReload => 'טעינת הגרסה השמורה';

  @override
  String get spaceMemoryConflictOverwrite => 'שמירת הטיוטה שלי במקומה';

  @override
  String get spaceMemoryAttachmentsTitle => 'מצורף';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString מתוך $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'צרף את הכרטיסים והמסמכים שכל הרצה במרחב הזה צריכה להכיר.';

  @override
  String get spaceMemoryAttach => 'צירוף';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'הזיכרון מכיל לכל היותר $limitString קבצים מצורפים. הסר אחד כדי לצרף אחר.',
      two:
          'הזיכרון מכיל לכל היותר $limitString קבצים מצורפים. הסר אחד כדי לצרף אחר.',
      one: 'הזיכרון מכיל לכל היותר קובץ מצורף אחד. הסר אותו כדי לצרף אחר.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'לא קריא עבורך';

  @override
  String get spaceMemoryAttachmentMissing => 'נמחק או נמצא בסל המחזור';

  @override
  String get spaceMemoryKindTicket => 'כרטיס';

  @override
  String get spaceMemoryKindDocument => 'מסמך';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'צירוף לזיכרון המרחב';

  @override
  String get spaceMemoryPickerSearch => 'חיפוש כרטיסים ומסמכים';

  @override
  String get spaceMemoryPickerTickets => 'כרטיסים';

  @override
  String get spaceMemoryPickerDocuments => 'מסמכים';

  @override
  String get spaceMemoryPickerNoMatches => 'אין התאמות';

  @override
  String get spaceMemoryPickerAttached => 'מצורף';

  @override
  String get spaceMemoryRefusalConflict =>
      'הזיכרון השתנה מאז שפתחת אותו. טען את הגרסה השמורה ונסה שוב.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'הזיכרון ארוך מדי. שמור אותו קצר וצרף מסמך לחומר ארוך יותר.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'לזיכרון כבר יש את מספר הצירופים המרבי. הסר צירוף קודם.';

  @override
  String get artifactsEmptyTitle => 'אין תוצרים עדיין';

  @override
  String get artifactsEmptyBody =>
      'כשסוכן מפרסם כאן טבלה, תרשים או דיאגרמה, הם מופיעים ברשימה הזו.';

  @override
  String get artifactRevisionPickerLabel => 'גרסה';

  @override
  String get artifactRestoreRevision => 'שחזור הגרסה הזו';

  @override
  String get artifactOpenInTab => 'פתיחה בכרטיסייה';

  @override
  String get artifactTitleFallback => 'תוצר';

  @override
  String get providerGenerationLabel => 'ברירות מחדל ליצירה';

  @override
  String get providerGenerationHint =>
      'השאירו שדה ריק כדי להשתמש בברירת המחדל של נקודת הקצה עצמה. מודלים מפרסמים תקרות פלט ומתכוני דגימה משלהם; הגשת מודל בערכים אחרים עלולה לפגוע בו.';

  @override
  String get providerMaxTokensLabel => 'מקסימום אסימוני פלט';

  @override
  String get addModel => 'הוספת מודל';

  @override
  String get modelListTitle => 'רשימת מודלים';

  @override
  String get railProvidersGroup => 'ספקים';

  @override
  String get railCustomProvidersGroup => 'ספקים מותאמים אישית';

  @override
  String get editModelSettings => 'עריכת הגדרות המודל';

  @override
  String get modelIdLabel => 'מזהה מודל';

  @override
  String get modelIdImmutableHint =>
      'המזהה שנקודת הקצה משרתת; קבוע מרגע שנוסף לרשימה.';

  @override
  String get contextWindowLabel => 'חלון הקשר';

  @override
  String get inputTypesLabel => 'סוגי קלט';

  @override
  String get outputTypesLabel => 'סוגי פלט';

  @override
  String get modalityText => 'טקסט';

  @override
  String get modalityImage => 'תמונה';

  @override
  String get modalityAudio => 'שמע';

  @override
  String get modalityVideo => 'וידאו';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'איפוס לאוטומטי';

  @override
  String get modelOverrideEdited => 'נערך';

  @override
  String get manualModelBadge => 'נוסף ידנית';

  @override
  String get modelIdRequired => 'יש להזין מזהה מודל.';

  @override
  String get modelTokensInvalid => 'יש להזין מספר שלם וחיובי של אסימונים.';

  @override
  String get removeModelAction => 'הסרת המודל';

  @override
  String removeModelConfirmTitle(String model) {
    return 'להסיר את ⁨$model⁩?';
  }

  @override
  String get removeModelConfirmBody =>
      'המודל יוסר מהרשימה וסוכנים המוצמדים אליו יפסיקו לעבוד. הספק אינו מושפע.';

  @override
  String get addModelProviderTitle => 'הוספת ספק מודלים';

  @override
  String get addModelProviderDescription =>
      'הגדרת נקודת קצה API מותאמת אישית והמודלים שלה.';

  @override
  String get modelListEmptyHint =>
      'לא הוגדרו מודלים. הוסיפו מודל כדי להשתמש בו בצ\'אט.';

  @override
  String get addProviderModelsHint =>
      'המודלים נשלפים בזמן אמת ברגע שנקודת הקצה עונה. הוסיפו מודל ידנית רק אם היא אינה מסוגלת לפרסם רשימה משלה.';

  @override
  String get providerTemperatureLabel => 'טמפרטורה';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'ברירות המחדל ליצירה נשמרו';

  @override
  String get providerGenerationInvalid =>
      'בדקו את הערכים: מקסימום אסימוני פלט ו-Top-k חייבים להיות חיוביים, טמפרטורה בין 0 ל-2 ו-Top-p בין 0 ל-1.';

  @override
  String get providerGenerationOverridden => 'נדרס';

  @override
  String get branchNotPushed => 'לא נדחף';

  @override
  String branchNotOnRemote(String branch) {
    return '\"⁨$branch⁩\" קיים רק בשיחה הזו';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub מעולם לא ראה את הענף הזה, ולכן בקשת משיכה עדיין לא יכולה להשתמש בו. פרסום דוחף את הקומיטים שכבר נמצאים בעץ העבודה — שינויים ללא קומיט נשארים במקומם.';

  @override
  String get publishBranch => 'פרסום הענף';

  @override
  String branchPublished(String branch) {
    return 'הענף \"⁨$branch⁩\" פורסם אל ⁨origin⁩';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'הענף פורסם. $count שינויים ללא קומיט לא נכללו.';
  }

  @override
  String get composePrLoadingBranches => 'טוען ענפים מ-GitHub…';

  @override
  String get composePrBranchesFailed =>
      'לא ניתן לטעון ענפים מ-GitHub. הקלידו שם ענף, או בדקו את החיבור ל-GitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'מהענף של השיחה הזו — פרסמו אותו קודם אם GitHub עדיין לא ראה אותו';

  @override
  String get obsTabInsights => 'תובנות';

  @override
  String get obsTabLive => 'בזמן אמת';

  @override
  String get obsTabQuality => 'איכות';

  @override
  String get obsTabUsage => 'שימוש';

  @override
  String get obsUsageTotalTokens => 'סך אסימונים';

  @override
  String get obsUsagePeakTokens => 'שיא אסימונים';

  @override
  String get obsUsageLongestSession => 'הסשן הארוך ביותר';

  @override
  String get obsUsageCurrentStreak => 'רצף נוכחי';

  @override
  String get obsUsageLongestStreak => 'הרצף הארוך ביותר';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים',
      many: '$count ימים',
      two: 'יומיים',
      one: 'יום אחד',
      zero: '0 ימים',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'פעילות אסימונים';

  @override
  String get obsUsageActivityModeLabel => 'מצב פעילות האסימונים';

  @override
  String get obsUsageModeDaily => 'יומי';

  @override
  String get obsUsageModeWeekly => 'שבועי';

  @override
  String get obsUsageModeCumulative => 'מצטבר';

  @override
  String get obsUsageTimeRange => 'טווח זמן';

  @override
  String get obsUsageTrendTitle => 'מגמת אסימונים יומית';

  @override
  String get obsUsageModelUsage => 'שימוש במודלים';

  @override
  String get obsUsageTokensLabel => 'אסימונים';

  @override
  String get obsUsageNoActivity => 'עדיין לא נרשם שימוש באסימונים';

  @override
  String get obsUsageOtherModels => 'אחר';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens אסימונים';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'פעילות אסימונים מ-$start עד $end. $activeDays ימים פעילים. היום העמוס ביותר: $peak אסימונים.';
  }

  @override
  String get obsScreenSubtitle =>
      'שליטה חיה בסוכנים, שיוך עלויות, מכסות ואותות איכות';

  @override
  String get obsRangeLast24h => '24 השעות האחרונות';

  @override
  String get obsRangeLast7d => '7 הימים האחרונים';

  @override
  String get obsRangeLast30d => '30 הימים האחרונים';

  @override
  String get obsRangeAll => 'כל הזמן';

  @override
  String get obsAddFilter => 'הוספת מסנן';

  @override
  String get obsFilterModel => 'מודל';

  @override
  String get obsFilterStatus => 'סטטוס';

  @override
  String get obsFilterRole => 'תפקיד';

  @override
  String get obsKpiTotalRuns => 'סך הרצות';

  @override
  String get obsKpiTotalCost => 'עלות כוללת';

  @override
  String get obsKpiErrorRate => 'שיעור שגיאות';

  @override
  String get obsKpiCacheRate => 'שיעור מטמון';

  @override
  String get obsKpiTokensPerSec => 'אסימונים / שנייה';

  @override
  String get obsKpiAvgLatency => 'השהיה ממוצעת';

  @override
  String get obsKpiTtft => 'זמן עד האסימון הראשון';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '⁨$delta⁩ לעומת התקופה הקודמת';
  }

  @override
  String get obsChartActivity => 'פעילות';

  @override
  String get obsChartCost => 'עלות לאורך זמן';

  @override
  String get obsLegendRuns => 'הרצות';

  @override
  String get obsLegendErrors => 'שגיאות';

  @override
  String get obsAgentsTitle => 'סוכנים';

  @override
  String get obsShowFewerConversations => 'הצג פחות';

  @override
  String get obsConversationsTitle => 'שיחות';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הצג את כל $count השיחות',
      two: 'הצג את כל $count השיחות',
      one: 'הצג שיחה אחת',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'שיחה';

  @override
  String get obsFilterConversation => 'שיחה';

  @override
  String get obsRunsTitle => 'הרצות';

  @override
  String get obsNoRunsInRange => 'אין הרצות בטווח הזה';

  @override
  String get obsColTime => 'זמן';

  @override
  String get obsColAgent => 'סוכן';

  @override
  String get obsColStatus => 'סטטוס';

  @override
  String get obsColModel => 'מודל';

  @override
  String get obsColDuration => 'משך';

  @override
  String get obsColTokens => 'אסימונים';

  @override
  String get obsColCost => 'עלות';

  @override
  String get obsColErrors => 'שגיאות';

  @override
  String get obsColRuns => 'הרצות';

  @override
  String get obsColAvgLatency => 'השהיה ממוצעת';

  @override
  String get obsColLastActive => 'פעילות אחרונה';

  @override
  String get obsStatusPending => 'ממתין';

  @override
  String get obsStatusRunning => 'רץ';

  @override
  String get obsStatusCompleted => 'הושלם';

  @override
  String get obsStatusError => 'שגיאה';

  @override
  String get obsRosterEmpty => 'אין סוכנים עדיין';

  @override
  String get obsRosterEmptyDescription =>
      'שגרו סוכן והוא יופיע כאן בזמן אמת — סטטוס, הכלי הנוכחי, אסימונים, עלות.';

  @override
  String get obsKillAgent => 'עצירת הסוכן';

  @override
  String get obsRosterTokensLabel => 'אסימ\'';

  @override
  String get obsCostByRoleTitle => 'עלות לפי תפקיד';

  @override
  String get obsCostByRoleSubtitle =>
      'על מה סביבת העבודה הזו מוציאה, לפי תפקיד סוכן';

  @override
  String get obsRoleMain => 'ראשי';

  @override
  String get obsRoleSubagents => 'תתי-סוכנים';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'ראשי: $main · תתי-סוכנים: $sub';
  }

  @override
  String get obsTotal => 'סה״כ';

  @override
  String get obsTokenModelTitle => 'מודל האסימונים (5 צירים)';

  @override
  String get obsTokenModelSubtitle =>
      'כל אסימון שסביבת העבודה הזו צרכה, לפי ציר';

  @override
  String get obsAxisInput => 'קלט';

  @override
  String get obsAxisOutput => 'פלט';

  @override
  String get obsAxisReasoning => 'חשיבה';

  @override
  String get obsAxisCacheRead => 'קריאת מטמון';

  @override
  String get obsAxisCacheWrite => 'כתיבת מטמון';

  @override
  String get obsTotalTokens => 'סך אסימונים';

  @override
  String get obsCacheDiscountNote =>
      'אסימוני קריאה מהמטמון מחויבים בהנחה, ולכן עלותם נמוכה בהרבה מאותו נפח של קלט טרי.';

  @override
  String get obsByModelTitle => 'לפי מודל';

  @override
  String get obsByModelSubtitle => 'שימוש באסימונים ועלות לפי מודל';

  @override
  String get obsNoModelUsage => 'עדיין לא נרשם שימוש במודלים.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הרצות',
      many: '$count הרצות',
      two: 'שתי הרצות',
      one: 'הרצה אחת',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'לכל הרצה';

  @override
  String get obsPerRunSubtitle => 'עלות אסימונים טיפוסית של הרצה בודדת';

  @override
  String get obsMedianRunTokens => 'חציון אסימונים להרצה';

  @override
  String get obsMedianRunTokensSub => 'נקודת האמצע על פני כל ההרצות';

  @override
  String get obsRunsInWorkspace => 'בסביבת העבודה הזו';

  @override
  String get obsCostShare => 'נתח עלות';

  @override
  String get obsQuotaConfiguredLimits => 'מגבלות מוגדרות';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'השימוש ביחס לתקרות שהגדרתם, הסטטוס החמור ביותר תחילה.';

  @override
  String get obsQuotaAddLimit => 'הוספת מגבלה';

  @override
  String get obsQuotaNoLimits =>
      'עדיין לא הוגדרו מגבלות מכסה — הוסיפו אחת כדי לעקוב אחרי השימוש ביחס לתקרה.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'הסרת המגבלה $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'מתאפס בעוד $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'חלונות שימוש';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'שימוש שנצפה בכל הספקים, ללא החלת תקרה.';

  @override
  String get obsQuotaNoUsage => 'עדיין לא נרשם שימוש.';

  @override
  String get obsQuotaTokensUsed => 'אסימונים בשימוש';

  @override
  String get obsQuotaRequests => 'בקשות';

  @override
  String get obsQuotaUnitTokens => 'אסימונים';

  @override
  String get obsQuotaUnitRequests => 'בקשות';

  @override
  String get obsQuotaUnitCost => 'עלות';

  @override
  String get obsQuotaAddLimitTitle => 'הוספת מגבלת מכסה';

  @override
  String get obsQuotaProviderLabel => 'ספק';

  @override
  String get obsQuotaWindowLabel => 'חלון';

  @override
  String get obsQuotaUnitLabel => 'יחידה';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'מגבלה ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'בסנטים אמריקאיים (500 = ⁨\$5.00⁩).';

  @override
  String get obsQuotaStatusOk => 'תקין';

  @override
  String get obsQuotaStatusWarning => 'אזהרה';

  @override
  String get obsQuotaStatusExhausted => 'מוצה';

  @override
  String get obsQuotaStatusUnknown => 'לא ידוע';

  @override
  String get obsGoalNoActiveTitle => 'אין יעד פעיל';

  @override
  String get obsGoalNoActiveBody =>
      'הגדירו יעד כדי לתת לסוכנים מטרה ותקציב אסימונים אופציונלי. ככל שהרצות מושלמות התקציב מתמלא, וכשהוא כמעט מוצה הסוכנים מקבלים דחיפה לסיים.';

  @override
  String get obsGoalSetGoal => 'הגדרת יעד';

  @override
  String get obsGoalTokenBudget => 'תקציב אסימונים';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens נותרו';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (לא הוגדר תקציב)';
  }

  @override
  String get obsGoalTokensUsed => 'אסימונים בשימוש';

  @override
  String get obsGoalElapsed => 'זמן שחלף';

  @override
  String get obsGoalWrapUp => 'סיום מסודר';

  @override
  String get obsGoalClear => 'ניקוי היעד';

  @override
  String get obsGoalFallbackTitle => 'יעד';

  @override
  String get obsGoalSubtitle => 'תקציב מצב היעד';

  @override
  String get obsGoalStatusActive => 'פעיל';

  @override
  String get obsGoalStatusPaused => 'מושהה';

  @override
  String get obsGoalStatusBudgetLimited => 'מוגבל בתקציב';

  @override
  String get obsGoalStatusComplete => 'הושלם';

  @override
  String get obsGoalStatusDropped => 'נזנח';

  @override
  String get obsGoalObjectiveLabel => 'מטרה';

  @override
  String get obsGoalBudgetLabel => 'תקציב אסימונים (אופציונלי)';

  @override
  String get obsGoalSetAction => 'הגדרת יעד';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => '% הצלחה';

  @override
  String get obsBenchmarkPassed => 'עברו';

  @override
  String get obsBenchmarkFailed => 'נכשלו';

  @override
  String get obsBenchmarkErrors => 'שגיאות';

  @override
  String get obsBenchmarkSpend => 'הוצאה';

  @override
  String get obsBenchmarkCostPerTask => 'עלות / משימה';

  @override
  String get obsBenchmarkTrials => 'ניסיונות';

  @override
  String get obsBenchmarkNoTrials => 'אין עדיין הרצות לניקוד.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ועוד $count',
      many: 'ועוד $count',
      two: 'ועוד שניים',
      one: 'ועוד אחד',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'עבר';

  @override
  String get obsBenchmarkTrialFail => 'נכשל';

  @override
  String get obsBenchmarkTrialError => 'שגיאה';

  @override
  String get obsBenchmarkTrialRunning => 'רץ';

  @override
  String get obsBenchmarkReward => 'תגמול';

  @override
  String get obsBenchmarkReport => 'דוח';

  @override
  String get obsBenchmarkCopyMarkdown => 'העתקת Markdown';

  @override
  String get obsBenchmarkCopied => 'הדוח הועתק ללוח';

  @override
  String get obsBehaviorCaption =>
      'אלה אותות תסכול המזוהים מתוך ההודעות שלכם — קריאת מצב על בריאות השיחה, לא ציון לסוכנים. מחושב מקומית; שום דבר לא עוזב את המכשיר הזה.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'הודעות שנותחו';

  @override
  String get obsBehaviorTotalSignals => 'סך אותות';

  @override
  String get obsBehaviorYelling => 'צעקות';

  @override
  String get obsBehaviorProfanity => 'קללות';

  @override
  String get obsBehaviorAnguish => 'ייאוש';

  @override
  String get obsBehaviorNegation => 'שלילה';

  @override
  String get obsBehaviorRepetition => 'חזרתיות';

  @override
  String get obsBehaviorBlame => 'האשמה';

  @override
  String get obsBehaviorConversationsTitle => 'השיחות המתסכלות ביותר';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'מדורגות לפי צפיפות האותות בהודעות שלכם.';

  @override
  String get obsBehaviorNoSignals => 'לא זוהו אותות תסכול — הכול זורם.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count הודעות נותחו';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count אותות';
  }

  @override
  String get obsAgentStatusIdle => 'לא פעיל';

  @override
  String get obsAgentKindSub => 'תת';

  @override
  String get noChecksOnCommit => 'לא רצו בדיקות על הקומיט הזה.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בריצה — $count משימות',
      many: 'בריצה — $count משימות',
      two: 'בריצה — שתי משימות',
      one: 'בריצה — משימה אחת',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כל הבדיקות עברו — $count משימות',
      many: 'כל הבדיקות עברו — $count משימות',
      two: 'כל הבדיקות עברו — שתי משימות',
      one: 'כל הבדיקות עברו — משימה אחת',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הושלם — $count משימות',
      many: 'הושלם — $count משימות',
      two: 'הושלם — שתי משימות',
      one: 'הושלם — משימה אחת',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total משימות',
      many: '$total משימות',
      two: 'שתי משימות',
      one: 'משימה אחת',
    );
    return '$failed מתוך $_temp0 נכשלו';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משימות',
      many: '$count משימות',
      two: 'שתי משימות',
      one: 'משימה אחת',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'מטריצה: ⁨$jobId⁩';
  }

  @override
  String get jobLogsPending => 'הלוגים יופיעו כאן כשהמשימה תסתיים.';

  @override
  String get jobLogsUnavailable => 'אין לוגים זמינים למשימה הזו.';

  @override
  String get noLogsForStep => 'לא נקלטו לוגים לשלב הזה.';

  @override
  String get jobLogsTruncated => 'הלוג קוצץ — מוצג הפלט העדכני ביותר.';

  @override
  String get fullLog => 'לוג מלא';

  @override
  String get copyLogs => 'העתקת לוגים';

  @override
  String get resizeGraph => 'גרירה לשינוי גודל הגרף';

  @override
  String workflowRunStartedAgo(String time) {
    return 'התחיל $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'הסתיים $time';
  }

  @override
  String get chatBridgesTitle => 'גשרי צ\'אט';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'אזכרו את הבוט ב-$provider כדי להעמיד סוכן על משימה, או נסחו טיוטות כרטיסים עם ⁨$command⁩.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'חיבור $provider';
  }

  @override
  String get chatDisconnectProvider => 'ניתוק';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName ב-$teamName';
  }

  @override
  String get chatStateLive => 'פעיל';

  @override
  String get chatStateConnecting => 'מתחבר…';

  @override
  String get chatStateError => 'שגיאת חיבור';

  @override
  String get chatNotConnected => 'לא מחובר';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'הזרמה חיה כבויה לאפליקציית ה-$provider הזו — תשובות מגיעות כהודעה אחת.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'רק מנהל יכול לחבר את $provider לסביבת העבודה הזו.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'צרו אפליקציית $provider, ואז הדביקו כאן את פרטי הגישה שלה. Control Center מתחבר החוצה אל $provider, כך שהשרת הזה אינו זקוק לכתובת ציבורית.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'פתיחת מסוף $provider';
  }

  @override
  String get chatOpenSetupGuide => 'מדריך הקמה';

  @override
  String get chatFieldBotToken => 'אסימון גישה של הבוט';

  @override
  String get chatFieldAppToken => 'אסימון גישה ברמת האפליקציה';

  @override
  String get chatFieldConfigRefreshToken => 'אסימון גישה לתצורת האפליקציה';

  @override
  String chatFieldOptional(String label) {
    return '$label (אופציונלי)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'קישור חשבון ה-$provider שלי';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'קשרו את חשבון ה-$provider שלכם כדי שהודעות שתשלחו שם ישויכו אליכם.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'מקושר אל ⁨$externalUserId⁩';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'קישור חשבון ה-$provider שלכם';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'שלחו את הקוד הזה לבוט של $provider בהודעה ישירה. הוא עובד פעם אחת ופג בתוך 15 דקות.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'חשבון ה-$provider שלכם מקושר עכשיו — הודעות שתשלחו שם ישויכו אליכם.';
  }

  @override
  String get chatLinkedAccounts => 'חשבונות מקושרים';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'אף אחד עדיין לא קישר את חשבון ה-$provider שלו.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חשבונות מקושרים',
      many: '$count חשבונות מקושרים',
      two: 'שני חשבונות מקושרים',
      one: 'חשבון מקושר אחד',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '⁨$externalUserId⁩ · הותאם לפי אימייל';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '⁨$externalUserId⁩ · קושר באמצעות קוד';
  }

  @override
  String get chatUnlink => 'ביטול קישור';

  @override
  String get chatCustomizeBot => 'התאמת הבוט';

  @override
  String get chatCustomizeBotDescription =>
      'שינוי שם הבוט, מה שהוא מספר על עצמו, או שם פקודת הסלאש.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center זקוק לאסימון גישה לתצורת האפליקציה כדי לערוך את הבוט. התחברו מחדש וצרפו אחד.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'יצירת אפליקציית $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center יכול ליצור עבורכם את אפליקציית ה-$provider, עם ההרשאות והאירועים הנכונים כבר מוגדרים. תסיימו בתוך $provider, ואז תדביקו כאן את פרטי הגישה.';
  }

  @override
  String get chatCreateApp => 'יצירת אפליקציה';

  @override
  String get chatCreateAppCta => 'יצירת האפליקציה עבורי';

  @override
  String get chatAppNameLabel => 'שם האפליקציה';

  @override
  String get chatBotDisplayNameLabel => 'שם הבוט (מה שחברים מקלידים אחרי @)';

  @override
  String get chatDescriptionLabel => 'תיאור קצר';

  @override
  String get chatAgentDescriptionLabel => 'מה הבוט אומר שהוא יודע לעשות';

  @override
  String get chatCommandLabel => 'פקודת סלאש';

  @override
  String get chatDirectMessages => 'הודעות ישירות';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'מאפשר לחברים לשוחח עם הבוט בהודעה ישירה. עשוי לדרוש תוכנית $provider בתשלום.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider יצר את האפליקציה ⁨$appId⁩.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'נותרו כמה שלבים שרק $provider יכול לבצע:';
  }

  @override
  String get chatStepAppToken => 'יצירת אסימון גישה ברמת האפליקציה';

  @override
  String get chatStepInstall => 'התקנת האפליקציה';

  @override
  String get chatOpenAppSettings => 'פתיחת הגדרות האפליקציה';

  @override
  String get chatContinueToCredentials => 'הדבקת פרטי הגישה';

  @override
  String chatBotUpdated(String provider) {
    return 'הבוט עודכן ב-$provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider שינה את הרשאות האפליקציה. התקינו אותה מחדש כדי שההרשאות ייכנסו לתוקף.';
  }

  @override
  String get chatReinstallApp => 'התקנת האפליקציה מחדש';

  @override
  String chatIconNotEditable(String provider) {
    return 'את סמל הבוט אפשר לשנות רק בהגדרות האפליקציה של $provider עצמו.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'אפשר גם ליצור אותה בעצמכם ב-$provider — ללא צורך באסימון גישה. ההגדרות שלמעלה עוברות יחד עם הקישור.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'יצירה ב-$provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider נפתח בדפדפן שלכם עם התצורה הזו ממולאת מראש. צרו שם את האפליקציה, אחר כך השלימו את השלבים האלה וחזרו עם אסימוני הגישה.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider אינו מדווח איזו אפליקציה נוצרה, ולכן התאמת הבוט מכאן תדרוש בהמשך אסימון גישה לתצורת האפליקציה.';
  }

  @override
  String get chatStepCreateApp => 'יצירת האפליקציה מהתצורה הממולאת מראש';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'בחרו סביבת עבודה ב-$provider ואשרו.';
  }

  @override
  String get chatStepAppTokenHint =>
      'בתוך ⁨Basic information⁩, תחת ⁨App-level tokens⁩, עם ההרשאה ⁨connections:write⁩.';

  @override
  String get chatStepInstallHint =>
      'בעמוד ⁨Install app⁩, העתיקו את אסימון ה-OAuth של משתמש הבוט.';

  @override
  String get aboutAppVersion => 'גרסת האפליקציה';

  @override
  String get aboutServerVersion => 'השרת המחובר';

  @override
  String get aboutRpcCatalog => 'קטלוג RPC';

  @override
  String get aboutServerUnknown => 'לא דווח';

  @override
  String get serverStaleTitle => 'השרת המצורף ישן יותר מהאפליקציה הזו';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'ה-⁨cc_server⁩ שרץ הוא בגרסה ⁨$serverVersion⁩ בעוד שהאפליקציה בגרסה ⁨$appVersion⁩. הפעילו מחדש את האפליקציה כדי שתטען את גרסת השרת המצורפת העדכנית.';
  }

  @override
  String get serverStaleRemoteTitle => 'השרת המחובר ישן יותר מהאפליקציה הזו';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'ה-⁨cc_server⁩ המחובר הוא בגרסה ⁨$serverVersion⁩ בעוד שהאפליקציה בגרסה ⁨$appVersion⁩. עדכנו את השרת והפעילו מחדש את תהליך ⁨cc_server⁩ שלו.';
  }

  @override
  String get updateCheckButton => 'בדיקת עדכונים';

  @override
  String get updateChecking => 'בודק עדכונים…';

  @override
  String get updateUpToDate => 'אתם מעודכנים';

  @override
  String get updateDeferredBusy =>
      'עדכון מוכן, אבל פגישה מוקלטת כרגע — הוא יוצע אחרי שהיא תסתיים.';

  @override
  String get updateOpenedReleasesPage => 'דף הגרסאות נפתח בדפדפן שלכם.';

  @override
  String get updateCheckFailed => 'בדיקת העדכונים נכשלה';

  @override
  String updateAvailableVersion(String version) {
    return 'גרסה ⁨$version⁩ זמינה.';
  }

  @override
  String get updateBannerTitle => 'גרסה חדשה של Control Center זמינה';

  @override
  String get updateBannerRefresh => 'רענון';

  @override
  String get updateBlockedRecording =>
      'הרענון מושהה בזמן שפגישה מוקלטת — הוא יתבצע כשהיא תסתיים.';

  @override
  String get settingsScopeYou => 'אישי';

  @override
  String get settingsScopeWorkspace => 'סביבת עבודה';

  @override
  String get settingsScopeServer => 'שרת';

  @override
  String get settingsProfile => 'פרופיל וזהות';

  @override
  String get settingsYourDevices => 'המכשירים שלכם';

  @override
  String get settingsWorkspaceGeneral => 'כללי';

  @override
  String get settingsServerConnection => 'חיבור וסטטוס';

  @override
  String get settingsModelProviders => 'ספקי מודלים';

  @override
  String get settingsVoiceModels => 'מודלי קול ופגישות';

  @override
  String get settingsDiagnostics => 'אבחון ופרטיות';

  @override
  String get settingsAbout => 'אודות';

  @override
  String get settingsProfileDescription =>
      'השם, האימייל וזהות ה־git שלכם בסביבת העבודה הזו. החלפת סביבת עבודה מחליפה את השכבה הזו; שם המשתמש, הכניסה והמכשירים נשארים בחשבון שלכם תחת אישי → פרופיל.';

  @override
  String get settingsServerConnectionDescription =>
      'עם איזה שרת הלקוח הזה מדבר, ואיך השרת משותף (mDNS, מנהרות, ממסר).';

  @override
  String get settingsAboutDescription => 'זהות הגרסה ועדכונים.';

  @override
  String get settingsDiagnosticsDescription =>
      'בידוד, אינדוקס, סנכרון, רישום לוגים ודיווחי קריסות להתקנה הזו.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'מדיניות ונהלים משותפים לכל מי שבסביבת העבודה הזו.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'תבניות הערות וקולות שמורים לפגישות בסביבת העבודה הזו.';

  @override
  String get settingsWorkspacePolicyLabel => 'מדיניות סביבת העבודה';

  @override
  String get settingsWorkspacePolicyDescription =>
      'חלה על כל חבר וכל סוכן בסביבת העבודה הזו.';

  @override
  String get settingsSecretGlobsLabel => 'החרגת נתיבים סודיים';

  @override
  String get settingsSecretGlobsHelp =>
      'תבנית glob אחת בכל שורה. הנתיבים האלה מוסתרים מפני צופים ואורחים במשטחים שמציגים קוד, בנוסף לברירות המחדל המובנות.';

  @override
  String get settingsReviewConcurrencyLabel => 'מקביליות סקירה';

  @override
  String get settingsReviewConcurrencyHelp =>
      'כמה סוקרים משוגרים במקביל כשלא צוין מספר מפורש.';

  @override
  String get settingsReviewLevelLabel => 'רמת סקירה';

  @override
  String get settingsReviewLevelHelp =>
      'כמה עמוק סקירת ה-AI מגיעה, וכמה ממה שהיא מוצאת מדווח מראש. שום דבר לא נזרק — רמה קלה יותר מקבצת ממצאים מינוריים במקום להשמיט אותם.';

  @override
  String get reviewLevelLight => 'קלה';

  @override
  String get reviewLevelBalanced => 'מאוזנת';

  @override
  String get reviewLevelThorough => 'יסודית';

  @override
  String get reviewLevelLightHint => 'סוקר אחד. רק מה שחשוב מהותית מדווח מראש.';

  @override
  String get reviewLevelBalancedHint =>
      'שלושה סוקרים שמכסים QA, ארכיטקטורה ומימוש.';

  @override
  String get reviewLevelThoroughHint =>
      'מוסיפה מומחי אבטחה וביצועים, ומדווחת על כל מה שנמצא.';

  @override
  String get askAiReviewAtLevel => 'סקירה ברמה אחרת';

  @override
  String get reviewFindingResolve => 'תוקן';

  @override
  String get reviewFindingResolveHint =>
      'סימון הממצא הזה כמתוקן. הוא מפסיק להיספר נגד הסקירה.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'סוקר $number';
  }

  @override
  String get reviewFindingDismiss => 'דחייה';

  @override
  String get reviewFindingDismissHint =>
      'לא בעיה אמיתית. סוקרים יפסיקו לסמן את הדפוס הזה ב-PRs הבאים.';

  @override
  String get reviewFindingReopen => 'פתיחה מחדש';

  @override
  String get reviewFindingStatusUndoLabel => 'סטטוס ממצא';

  @override
  String get reviewFindingDismissTitle => 'דחיית הממצא הזה';

  @override
  String get reviewFindingDismissReasonHint =>
      'למה זה לא רלוונטי? הסוקרים יקראו את זה.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'לא ניתן לעדכן את הממצא: ⁨$error⁩';
  }

  @override
  String get reviewStaleTitle => 'הסקירה הזו אינה מעודכנת';

  @override
  String get reviewStaleBody =>
      'בקשת המשיכה התקדמה מאז שהסקירה הזו רצה. ממצאים עשויים להצביע על קוד שכבר לא קיים.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'נסקר בקומיט ⁨$sha⁩';
  }

  @override
  String get reviewStaleRerun => 'סקירה מחדש';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'סקירה לא מעודכנת ב-⁨#$prNumber⁩';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return 'ל-$title יש קומיטים חדשים מאז הסקירה האחרונה שלו.';
  }

  @override
  String get reviewCategorySecurity => 'אבטחה';

  @override
  String get reviewCategoryStability => 'יציבות';

  @override
  String get reviewCategoryDataIntegrity => 'שלמות נתונים';

  @override
  String get reviewCategoryCorrectness => 'נכונות';

  @override
  String get reviewCategoryPerformance => 'ביצועים';

  @override
  String get reviewCategoryMaintainability => 'תחזוקתיות';

  @override
  String get reviewEffortQuickWin => 'תיקון מהיר';

  @override
  String get reviewEffortModerate => 'בינוני';

  @override
  String get reviewEffortHeavyLift => 'מאמץ גדול';

  @override
  String get reviewProposedFix => 'תיקון מוצע';

  @override
  String get reviewAiAgentPrompt => 'הנחיה לסוכני AI';

  @override
  String get reviewCopyAiPrompt => 'העתקת ההנחיה';

  @override
  String get settingsWorkspaceAdminOnly =>
      'רק מנהלי סביבת העבודה יכולים לשנות את אלה.';

  @override
  String get settingsModelsTitle => 'מודלים';

  @override
  String get settingsModelsDescription =>
      'המודל והמאמץ שהרצה מקבלת כשאיש לא קובע אחרים, וכן המודל שבו משתמשות משימות קצרות.';

  @override
  String get settingsModelsDefaultTitle => 'מודל ברירת מחדל';

  @override
  String get settingsModelsDefaultDescription =>
      'שיחות, צמתים של פייפליין ולוחות זמנים שלא מציינים מודל פועלים עם זה. שיחה יכולה לשנות אותו בכל עת.';

  @override
  String get settingsModelsDefaultUnset => 'לא נקבע';

  @override
  String get settingsModelsDefaultMissing =>
      'בלי ברירת מחדל, הרצה שלא קובעת מודל נדחית עד שמישהו יבחר מודל.';

  @override
  String get settingsModelsSmallTaskTitle => 'מודל למשימות קצרות';

  @override
  String get settingsModelsSmallTaskDescription =>
      'כותרות, סיכומים ומשימות קצרות אחרות משתמשים במודל הזה. אוטומטי בוחר מודל מהיר מאותו ספק של מודל ברירת המחדל.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'אוטומטי';

  @override
  String get workspaceBudgetTitle => 'תקציב חודשי';

  @override
  String get workspaceBudgetDescription =>
      'הסכום המרבי שהרצות סביבת העבודה הזו רשאיות לעלות בחודש קלנדרי אחד, בשעון UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return 'הוצאו $spent מתוך $limit החודש ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return 'הוצאו $spent החודש. לא נקבעה מגבלה.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'מגבלה חודשית';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'הזן סכום גבוה מאפס, עד $max.';
  }

  @override
  String get workspaceBudgetSave => 'שמירת המגבלה';

  @override
  String get workspaceBudgetRemove => 'הסרת המגבלה';

  @override
  String get workspaceBudgetHardStopTitle => 'עצירת הרצות ללא השגחה במגבלה';

  @override
  String get workspaceBudgetHardStopDescription =>
      'כאשר ההוצאה של החודש הזה מגיעה למגבלה, הרצות שמתחילות בלי שמישהו מקליד (לוחות זמנים, מטרות, תשובות לבקשות משיכה ודוחות משיחות-משנה) ממתינות עד 7 ימים למגבלה גבוהה יותר או לחודש הבא, וסוכנים לא יכולים להתחיל שיחות-משנה. הרצות שכבר פועלות מסתיימות, והודעה שאדם שולח עדיין מתחילה הרצה. כשהאפשרות כבויה, הגעה למגבלה רק רושמת אזהרה.';

  @override
  String get workspaceBudgetBlockedTitle => 'הגענו למגבלה החודשית';

  @override
  String get workspaceBudgetBlockedBody =>
      'הרצות שאף אחד לא הפעיל בהקלדה ממתינות, וסוכנים לא יכולים להתחיל שיחות-משנה. הגדל או הסר את המגבלה כדי לשחרר אותן, או המתן לחודש הבא.';

  @override
  String get chatMyAccountsTitle => 'חשבונות צ\'אט מקושרים';

  @override
  String get settingsServerSso => 'כניסה מאוחדת';

  @override
  String get settingsServerSsoDescription =>
      'כניסה עם SAML ו-OpenID Connect כולל הקצאת משתמשים';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription => 'משתמשים יכולים להתחבר עם הספק הזה';

  @override
  String get ssoEnabledDescriptionOn => 'ההתחברות פעילה לספק הזה';

  @override
  String get ssoIdpMetadataLabel => 'מטא-נתוני ה-IdP (XML)';

  @override
  String get ssoIdpMetadataHint =>
      'הדביקו את ה-XML של ה-⁨EntityDescriptor⁩ מה-IdP';

  @override
  String get ssoEmailAttributeLabel => 'מאפיין אימייל';

  @override
  String get ssoDisplayNameAttributeLabel => 'מאפיין שם תצוגה';

  @override
  String get ssoGroupsAttributeLabel => 'מאפיין קבוצות';

  @override
  String get ssoIssuerLabel => 'כתובת ה-Issuer';

  @override
  String get ssoClientIdLabel => 'מזהה לקוח';

  @override
  String get ssoGroupsClaimLabel => 'Claim של קבוצות';

  @override
  String get ssoAutoMemberLabel =>
      'הוספת משתמשים לכל סביבת עבודה בהתחברות הראשונה';

  @override
  String get ssoAutoMemberDescription => 'כבו כדי לדרוש הזמנה לכל סביבת עבודה';

  @override
  String get ssoAllowJitLabel => 'הקצאת משתמשים לא מוכרים בהתחברות הראשונה';

  @override
  String get ssoAllowJitDescription => 'כבו כדי לדחות משתמשים ללא חשבון קיים';

  @override
  String get ssoAllowIdpInitiatedLabel => 'קבלת כניסה לא יזומה (ביוזמת ה-IdP)';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'אך ורק לפורטלים של IdP שמפעילים אפליקציות ישירות';

  @override
  String get ssoWantResponseSignedLabel => 'דרישת מעטפת תגובה חתומה';

  @override
  String get ssoWantResponseSignedDescription =>
      'חתימות על ה-Assertion נדרשות תמיד';

  @override
  String get ssoTestConnectionButton => 'בדיקת חיבור';

  @override
  String get ssoTestConnectionOk => 'החיבור עובד:';

  @override
  String get ssoCopySpMetadata => 'העתקת מטא-נתוני SP';

  @override
  String get ssoCopySpMetadataDone => 'מטא-נתוני ה-SP הועתקו ללוח';

  @override
  String get ssoSavedToast => 'הגדרות הכניסה המאוחדת נשמרו';

  @override
  String get ssoUnavailable =>
      'השרת הזה אינו חושף הגדרות כניסה מאוחדת. עדכנו את הקובץ הבינארי של השרת ונסו שוב.';

  @override
  String get ssoScimCardTitle => 'הקצאת משתמשים (SCIM)';

  @override
  String get ssoScimDescription =>
      'כוונו את מחבר ה-SCIM של ספק הזהויות שלכם אל נקודת הקצה שלמטה עם אסימון גישה מסוג Bearer. ביטול הקצאה שולל סשנים וגישה לסביבות עבודה בתוך שניות. השרת חייב להיות נגיש ל-IdP (מנהרה או כתובת ציבורית).';

  @override
  String get ssoScimEndpoint => 'נקודת קצה של SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'הגדירו קודם את כתובת ה-URL הציבורית של השרת או הפעילו מנהרה';

  @override
  String get ssoScimRegenerate => 'יצירת אסימון מחדש';

  @override
  String get ssoScimRegenerateConfirm =>
      'ליצור אסימון גישה חדש מסוג Bearer ל-SCIM? האסימון הקודם יפסיק לעבוד מיידית.';

  @override
  String get ssoScimTokenTitle => 'אסימון Bearer';

  @override
  String get ssoScimTokenPresent => 'אסימון גישה מוגדר';

  @override
  String get ssoScimTokenAbsent =>
      'אין אסימון גישה עדיין — צרו אחד כדי להפעיל SCIM';

  @override
  String get ssoScimTokenOnce => 'אסימון SCIM (מוצג פעם אחת)';

  @override
  String ssoSignInWith(String provider) {
    return 'כניסה עם $provider';
  }

  @override
  String get ssoOpensBrowser => 'פותח את הדפדפן שלכם להשלמת הכניסה';

  @override
  String get ssoWaitingForBrowser => 'ממתין שהדפדפן ישלים את הכניסה…';

  @override
  String get ssoBrowserOpenFailed => 'לא ניתן לפתוח את הדפדפן לכניסה מאוחדת';

  @override
  String get ssoUseManualPairing => 'כניסה עם הזמנה או מפתח צימוד במקום זאת';

  @override
  String get ssoHideManualPairing => 'הסתרת צימוד ידני';

  @override
  String get ssoClientIdHint => 'לקוח ציבורי (PKCE) — אין צורך בסוד';

  @override
  String get ssoClientSecretLabel => 'סוד לקוח (אופציונלי)';

  @override
  String get ssoClientSecretHintUnset => 'נדרש רק ללקוחות IdP חסויים';

  @override
  String get ssoClientSecretHintSet =>
      'סוד כבר שמור — השאירו ריק כדי לשמור עליו';

  @override
  String get ssoPairingToggle => 'אפשור צימוד ידני (קודי הזמנה ומפתחות צימוד)';

  @override
  String get ssoPairingToggleDescription =>
      'כבו כדי שהצטרפות תהיה בכניסה מאוחדת בלבד — מכשירים חדשים מגיעים דרך התחברויות SSO; מכשירים קיימים ממשיכים לעבוד';

  @override
  String get ssoPairConfirmTitle => 'להתחבר לשרת?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'התקבלו פרטי כניסה עבור ⁨$server⁩, אבל לא הותחלה כניסה מהאפליקציה הזו. להתחבר לשרת הזה?';
  }

  @override
  String get ssoPairConfirmConnect => 'התחברות';

  @override
  String get ssoPairConfirmCancel => 'התעלמות';

  @override
  String get forgeConnections => 'אחסון קוד';

  @override
  String get connect => 'התחברות';

  @override
  String get disconnect => 'ניתוק';

  @override
  String get notConnected => 'לא מחובר';

  @override
  String get checkingConnection => 'בודק חיבור…';

  @override
  String forgeTokenTitle(String forge) {
    return 'אסימון גישה של $forge';
  }

  @override
  String get settingsAudio => 'שמע';

  @override
  String get settingsAudioDescription =>
      'מיקרופון, הכתבה, זיהוי פגישות ופלט הנוף הצלילי.';

  @override
  String get audioDevicesSection => 'התקני שמע';

  @override
  String get inputProfileSection => 'פרופיל קלט';

  @override
  String get inputProfileVoiceIsolation => 'בידוד קול';

  @override
  String get inputProfileVoiceIsolationHint =>
      'הקול שלך בחזית. מוזיקה, וידאו וצלילים אחרים סביבך מוחלשים לפני תמלול ההכתבה והפגישות.';

  @override
  String get inputProfileStudio => 'סטודיו';

  @override
  String get inputProfileStudioHint =>
      'המיקרופון כמו שהוא, ללא עיבוד. לחדר שקט, או למיקרופון שכבר מנקה בעצמו את הצליל שלו.';

  @override
  String get inputProfileCustom => 'מותאם אישית';

  @override
  String get inputProfileCustomHint => 'בחר בעצמך את העיבוד.';

  @override
  String get inputProfileEchoCancellation => 'ביטול הד';

  @override
  String get inputProfileEchoCancellationHint =>
      'מסיר מהמיקרופון את מה שהמחשב הזה מנגן, כך שסרטון או שיחה לא ירשמו כאילו אתה אמרת אותם.';

  @override
  String get inputProfileNoiseSuppression => 'דיכוי רעשים';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'מנמיך צלילים שאינם הקול שלך לפני התמלול.';

  @override
  String get voiceInputBehaviorSection => 'הכתבה ופגישות';

  @override
  String get audioOutputDeviceTitle => 'התקן פלט';

  @override
  String get audioOutputDefaultHint =>
      'כל השמע של האפליקציה מושמע דרך פלט ברירת המחדל של המערכת.';

  @override
  String get audioOutputGone =>
      'התקן הפלט שנבחר כבר אינו מחובר — ברירת המחדל של המערכת תשמש עד שתבחרו אחר.';

  @override
  String get reviewHubIntroBody =>
      'סוכנים מנתחים את ה-diff, ממפים את אזורי השינוי ומגיעים להכרעה משותפת.';

  @override
  String get reviewHubAlreadyRunning => 'סקירה כבר רצה עבור בקשת המשיכה הזו';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'מאז הסקירה האחרונה: $resolved נפתרו · $added חדשים · $open עדיין פתוחים';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'נסקר בעבר ב-⁨$sha⁩';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'שליחה של $count ממצאים לסוכן';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'שליחה של $count שנבחרו לסוכן';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'תגובה על $count שנבחרו';
  }

  @override
  String get webConnectStayConnected => 'להישאר מחוברים במכשיר הזה';

  @override
  String get webConnectStayConnectedDetail =>
      'להישאר מחוברים במכשיר הזה (המפתח נשמר בדפדפן זה)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'יצירת סביבת העבודה נכשלה: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'בוצע קומיט $relative';
  }

  @override
  String get newConversation => 'שיחה חדשה';

  @override
  String get untitledConversation => 'שיחה ללא שם';

  @override
  String get conversationTitleOptionalHint =>
      'אופציונלי — השאירו ריק ומודל הכותרות ייתן שם אוטומטית';

  @override
  String get contentSynthesizerUnavailable =>
      'הסוכן Content synthesizer חסר או שאין לו מריץ תקין';

  @override
  String get conversationTitleGenerate => 'יצירה';

  @override
  String get conversationTitleNoMessages =>
      'שלחו הודעה קודם. הכותרת נוצרת ממנה.';

  @override
  String get conversationTitleGenerateFailed =>
      'לא ניתן היה ליצור כותרת. נסו שוב.';

  @override
  String get startThread => 'פתיחת שרשור';

  @override
  String get deleteSpaceConfirm => 'למחוק את המרחב הזה? כל ההודעות יאבדו.';

  @override
  String threadTabTitle(String title) {
    return 'שרשור: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תשובות',
      many: '$count תשובות',
      two: 'שתי תשובות',
      one: 'תשובה אחת',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'תשובה אחרונה $time';
  }

  @override
  String get signInAgain => 'כניסה מחדש';

  @override
  String get forgeSignInBannerTitle => 'אחסון הקוד לא מחובר בסביבת העבודה הזו';

  @override
  String get forgeSignInBannerBody =>
      'תוקף של התחברות פג או שהיא בוטלה, או שסביבת העבודה הזו משתמשת ב-GitHub App משלה. בקשות משיכה, סקירות וסנכרון מאגרים מושהים עד שתתחברו.';

  @override
  String get forgeSignInBannerAction => 'התחברות';

  @override
  String get ticketing => 'כרטוס';

  @override
  String get ticketingProviderHelp =>
      'היכן הכרטיסים שלכם נשמרים. מקומי שומר אותם ב-Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (בקרוב)';
  }

  @override
  String get ticketProviderLocal => 'מקומי';

  @override
  String get providerApps => 'אפליקציות ספק';

  @override
  String get providerAppsDescription =>
      'אפליקציות שהשרת הזה רשם בעצמו אצל כל ספק. אנשים מתחברים דרכן, ועבודת רקע כמו webhooks, תשאול וסנכרון רצה עליהן, לעולם לא על התחברות של אדם.';

  @override
  String get providerAppId => 'מזהה אפליקציה';

  @override
  String get providerPrivateKey => 'מפתח פרטי';

  @override
  String get providerClientId => 'מזהה לקוח';

  @override
  String get providerClientSecret => 'סוד לקוח';

  @override
  String get providerCallbackUrl => 'כתובת URL ל-callback';

  @override
  String get providerAppFullyConfigured =>
      'השרת יכול לפעול בשם עצמו, ואנשים יכולים להיכנס.';

  @override
  String get providerAppServerOnly =>
      'השרת יכול לפעול בשם עצמו. הוסיפו מזהה לקוח וסוד כדי לאפשר לאנשים להיכנס.';

  @override
  String get providerAppSignInOnly =>
      'אנשים יכולים להיכנס. עבודת רקע נסמכת על פרטי הגישה שלהם.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'פרטי הגישה תקינים. מותקן על: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'לא ניתן היה לפתוח דפדפן. העתיקו את הקישור וסיימו את הכניסה בעצמכם.';

  @override
  String get contextUsage => 'שימוש בהקשר';

  @override
  String get contextUsageFull => 'מלא';

  @override
  String get contextUsageTokens => 'אסימונים';

  @override
  String get contextSeeMore => 'הצגת עוד';

  @override
  String get contextSegmentSystemPrompt => 'הנחיית מערכת';

  @override
  String get contextSegmentRules => 'כללים';

  @override
  String get contextSegmentSkills => 'מיומנויות';

  @override
  String get contextSegmentToolDefinitions => 'הגדרות כלים';

  @override
  String get contextSegmentMcpTools => 'כלי MCP וכלים דינמיים';

  @override
  String get contextSegmentDeferredTools => 'כלים שנטענים לפי דרישה';

  @override
  String get contextSegmentSubagents => 'שיחות-משנה';

  @override
  String get contextSegmentMemory => 'זיכרון';

  @override
  String get contextSegmentConversation => 'שיחה';

  @override
  String get contextSegmentRunner => 'הנחיית המריץ, כלים ועבודת התור';

  @override
  String get contextUsageMeasured => 'דווח על ידי הקריאה האחרונה למודל';

  @override
  String get contextUsageEstimated => 'הערכה עד שהרצה תדווח על שימוש';

  @override
  String get contextExplorerTitle => 'הקשר';

  @override
  String get contextExplorerEverything => 'הכול';

  @override
  String get contextExplorerSelectPart => 'בחרו חלק כדי לבחון את תוכנו';

  @override
  String get contextExplorerUnavailable => 'פירוט ההקשר אינו זמין';

  @override
  String get contextRetry => 'ניסיון חוזר';

  @override
  String get settingsFieldOptional => 'אופציונלי';

  @override
  String get settingsFilterHint => 'סינון הרשימה';

  @override
  String get settingsValueNotAvailable => 'עדיין לא זמין';

  @override
  String get settingsNoEntriesYet => 'אין כאן כלום עדיין';

  @override
  String get settingsChangedBadge => 'שונה';

  @override
  String get ssoConnectionCardDescription =>
      'בחרו איך אנשים נכנסים לשרת הזה, ואז הפעילו את החיבור.';

  @override
  String get ssoUseSamlForSignIn => 'שימוש ב-SAML לכניסה';

  @override
  String get ssoUseOidcForSignIn => 'שימוש ב-OpenID Connect לכניסה';

  @override
  String get ssoSaveConnection => 'שמירת החיבור';

  @override
  String get ssoStateLive => 'פעיל';

  @override
  String get ssoStateConfiguredOff => 'מוגדר, כבוי';

  @override
  String get ssoStateOnIncomplete => 'מופעל, לא הושלם';

  @override
  String get ssoStateActive => 'פעיל';

  @override
  String get ssoStateAllowed => 'מורשה';

  @override
  String get ssoStateNoToken => 'אין אסימון גישה';

  @override
  String get ssoSummaryDirectorySync => 'סנכרון ספרייה';

  @override
  String get ssoSummaryManualPairing => 'צימוד ידני';

  @override
  String get ssoNoMethodLiveNote =>
      'אף שיטת כניסה אינה פעילה. מכשירים חדשים מצטרפים באמצעות הזמנה או מפתח צימוד עד שתגדירו חיבור ותפעילו אותו.';

  @override
  String get ssoMethodSamlBlurb =>
      'לספקי זהות שתומכים ב-SAML 2.0, כגון Okta, Entra ID או Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'לספקי זהות שתומכים ב-OpenID Connect. בדרך כלל הפשוט יותר מבין השניים להגדרה.';

  @override
  String get ssoGroupIdentityProvider => 'ספק זהות';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'מאין מגיעות ההצהרות, ואיך השרת הזה מאמת אותן.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'באיזה מנפיק (issuer) השרת הזה בוטח, והלקוח שבשמו הוא מזדהה.';

  @override
  String get ssoSpEntityIdShortLabel => 'מזהה ישות SP';

  @override
  String get ssoSpEntityIdDescription =>
      'השאירו ריק כדי לגזור אותו מכתובת השרת.';

  @override
  String get ssoIssuerDescription =>
      'כתובת הבסיס שמגישה את מסמך הגילוי (discovery) של הספק.';

  @override
  String get ssoSecretStored => 'שמור';

  @override
  String get ssoGroupHandoff => 'מה ספק הזהות שלכם צריך';

  @override
  String get ssoGroupHandoffDescription =>
      'הדביקו את אלה באפליקציה שיצרתם אצל הספק.';

  @override
  String get ssoOriginUnknownTitle =>
      'השרת הזה אינו יודע את הכתובת הציבורית שלו';

  @override
  String get ssoOriginUnknownBody =>
      'כתובות הכניסה וה-callback נבנות ממנה, ולכן הספק שלכם לא יוכל להגיע לשרת הזה עד שתוגדר אחת. הוסיפו כתובת ציבורית או הפעילו מנהרה תחת שרת ← חיבור.';

  @override
  String get ssoAcsUrlLabel => 'כתובת URL של שירות צריכת ההצהרות (ACS)';

  @override
  String get ssoAcsUrlDescription => 'לכאן הספק שולח את ההצהרה החתומה.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'מזהה ישות של ספק השירות';

  @override
  String get ssoMetadataUrlLabel => 'כתובת URL של מטא-נתוני SP';

  @override
  String get ssoMetadataUrlDescription =>
      'ספקים שמייבאים מטא-נתונים יכולים לאחזר אותם מכאן במקום זאת.';

  @override
  String get ssoRedirectUriLabel => 'URI להפניה מחדש';

  @override
  String get ssoRedirectUriDescription =>
      'הוסיפו את זה לרשימת כתובות ההפניה המורשות באפליקציה אצל הספק.';

  @override
  String get ssoSignInUrlLabel => 'כתובת URL לכניסה';

  @override
  String get ssoSignInUrlDescription =>
      'שלחו אנשים לכאן כדי להתחיל כניסה מאוחדת (SSO).';

  @override
  String get ssoGroupAttributeMapping => 'מיפוי מאפיינים';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'איזו תביעה (claim) נושאת כל שדה. השאירו את ברירות המחדל אלא אם הספק שלכם משנה את שמן.';

  @override
  String get ssoGroupAccess => 'גישה ותפקידים';

  @override
  String get ssoGroupAccessDescription => 'מה מותר לעשות למי שנכנס בהצלחה.';

  @override
  String get ssoDefaultRoleShortLabel => 'תפקיד ברירת מחדל';

  @override
  String get ssoDefaultRoleDescription =>
      'ניתן לכל מי שהקבוצות שלו אינן תואמות אף מיפוי למטה.';

  @override
  String get ssoRoleMapShortLabel => 'מיפוי קבוצה לתפקיד';

  @override
  String get ssoRoleMapDescription =>
      'הקבוצה התואמת הראשונה מנצחת. אי אפשר להעניק בעלים בדרך זו.';

  @override
  String get ssoRoleMapGroupHint => 'שם קבוצה מהספק שלכם';

  @override
  String get ssoRoleMapAdd => 'הוספת מיפוי';

  @override
  String get ssoRoleMapEmpty =>
      'אין מיפויים — כולם מקבלים את תפקיד ברירת המחדל.';

  @override
  String get ssoClockSkewShortLabel => 'סטיית שעון';

  @override
  String get ssoClockSkewDescription =>
      'שניות של סובלנות על חותמות הזמן של ההצהרות. 90 מתאים לרוב הספקים.';

  @override
  String get ssoScimGenerate => 'יצירת אסימון גישה';

  @override
  String get ssoScimTokenOnceBody =>
      'הועתק ללוח. הוא מוצג פעם אחת בלבד ולא ניתן לשחזרו, אז הדביקו אותו אצל הספק עכשיו.';

  @override
  String get ssoPairingCardTitle => 'צימוד ידני';

  @override
  String get ssoPairingCardDescription =>
      'הדרך האחרת אל השרת הזה: קודי הזמנה ומפתחות צימוד, למכשירים שאינם עוברים דרך כניסה מאוחדת.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count מתוך $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'אף ספק אינו מחובר, ולכן לסביבת הריצה המובנית של הסוכנים אין על מה לרוץ. הוסיפו מפתח API או היכנסו לאחד מהספקים למטה.';

  @override
  String get providersFilterHint => 'סינון ספקים';

  @override
  String get providersNoneMatch => 'אין התאמות למסנן הזה';

  @override
  String get providerDeniedHereTitle => 'נדחה בסביבת עבודה זו';

  @override
  String get providerDeniedHereBody =>
      'סוכנים כאן אינם יכולים להשתמש בספק הזה, אף שהוא מחובר. סביבות עבודה אחרות אינן מושפעות.';

  @override
  String get providerNeedsSignIn => 'היכנסו כדי להשתמש בספק הזה';

  @override
  String get providerNeedsApiKey => 'הוסיפו מפתח API כדי להשתמש בספק הזה';

  @override
  String get providerApiKeyLabel => 'מפתח API';

  @override
  String get providerGenerationDefaults => 'ברירות מחדל של הספק';

  @override
  String get providerNoModelsYet =>
      'טרם דווחו מודלים. חברו את הספק ואז סנכרנו.';

  @override
  String get providerModelsFilterHint => 'סינון מודלים';

  @override
  String get adaptersNoneReadyNote =>
      'אף אחד מכלי ה-CLI של המריצים שבקטלוג לא נמצא במחשב הזה. התקינו אחד ואז רעננו.';

  @override
  String get adaptersFilterHint => 'סינון מריצים';

  @override
  String get adaptersLaunchGroup => 'הפעלה';

  @override
  String get adaptersLaunchGroupDescription =>
      'מה המריץ הזה מקבל כשסוכן מפעיל אותו. אפשר להגדיר את אלה עוד לפני התקנת ה-CLI.';

  @override
  String get adaptersEnvNone => 'לא הוגדר דבר';

  @override
  String adaptersEnvCount(int count) {
    return '$count הוגדרו';
  }

  @override
  String get adapterArgumentsDescription =>
      'מצורף לשורת הפקודה של המריץ בכל הפעלה.';

  @override
  String get settingsStateFailed => 'נכשל';

  @override
  String get providerAppsGroupServer => 'פעולה בשם השרת';

  @override
  String get providerAppsGroupServerDescription =>
      'משמשת סביבות עבודה שפועלות לפי אפליקציות הכניסה של השרת הזה. סביבת עבודה שעל אפליקציות משלה מגדירה את האפליקציה שלה תחת סביבת עבודה ← אינטגרציות.';

  @override
  String get providerAppsGroupPrConversations => 'שיחות בבקשות משיכה';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'איך מפתחים יכולים לתקשר עם השרת הזה ב-GitHub בסביבות עבודה שפועלות לפיו. לסביבת עבודה שעל אפליקציות משלה יש בוט משלה תחת סביבת עבודה ← אינטגרציות. פועל ללא webhook או כתובת ציבורית; השרת שואל באופן תקופתי.';

  @override
  String get providerAppBotLogin => 'שם המשתמש של הבוט';

  @override
  String get providerAppBotLoginEmpty =>
      'בדקו את החיבור כדי לברר את שם המשתמש של הבוט.';

  @override
  String get providerAppAskOnGitHub => 'פנייה ב-GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'אזכרו את שם המשתמש של הבוט שלמעלה בתגובה בבקשת משיכה — הסיומת [bot] אופציונלית — כדי לבקש סקירה או לשאול שאלה, השיבו בתוך שרשורי הסקירה שלו, או הוסיפו את התווית `ai-review` כדי לבקש סקירה.';

  @override
  String get providerAppsGroupSignIn => 'כניסת אנשים';

  @override
  String get providerAppsGroupSignInDescription =>
      'מאפשר לכל חבר לחבר חשבון משלו ולקבל פרטי גישה משלו.';

  @override
  String get providerAppCapActsAsServer => 'פועל בשם השרת';

  @override
  String get providerAppCapSignsIn => 'מכניס אנשים';

  @override
  String get portLabel => 'פורט';

  @override
  String get mcpBridgedToolsLabel => 'כלים';

  @override
  String get guardrailFamilyFiles => 'קבצים';

  @override
  String get guardrailFamilyGit => 'Git ובקשות משיכה';

  @override
  String get guardrailFamilyMachine => 'מכונה ורשת';

  @override
  String get guardrailFamilyControl => 'סודות וסביבת עבודה';

  @override
  String get guardrailScopeFieldLabel => 'עריכת כללים עבור';

  @override
  String get guardrailScopeFieldDescription =>
      'טווח צר גובר על טווח רחב. כללים שנקבעים כאן חלים בנוסף למה שמתקבל בירושה.';

  @override
  String get guardrailClearAllHere => 'ניקוי הכול';

  @override
  String get guardrailFamilyCommands => 'פקודות';

  @override
  String get guardrailStandingApproval => 'אישור מתמשך';

  @override
  String guardrailEntryAllow(String what) {
    return 'אפשר: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'שאל קודם: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'חסום: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'ענפים $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'נתיבים $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'מארחים $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'פקודות $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'כלים $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'פקודות שמתחילות ב-$prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'לכל היותר $count בבת אחת';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'לכל היותר $amount סנט';
  }

  @override
  String get guardrailCoversEverything => 'כל פעולה מסוג זה';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'על ידי $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'מסתיים $time';
  }

  @override
  String get guardrailEntryNoEnd => 'עד לביטול';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'ביטול: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'לא ניתן לבטל. נסה שוב.';

  @override
  String get guardrailEntryInactive => 'לא בתוקף בזמן חסימה';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מותר ב-$count מקרים המפורטים להלן',
      many: 'מותר ב-$count מקרים המפורטים להלן',
      two: 'מותר בשני מקרים המפורטים להלן',
      one: 'מותר במקרה אחד המפורט להלן',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אישורים מתמשכים שניתנו לכל סביבת העבודה חלים גם כאן.',
      many: '$count אישורים מתמשכים שניתנו לכל סביבת העבודה חלים גם כאן.',
      two: 'שני אישורים מתמשכים שניתנו לכל סביבת העבודה חלים גם כאן.',
      one: 'אישור מתמשך אחד שניתן לכל סביבת העבודה חל גם כאן.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count אישורים מתמשכים מוגדרים למרחבים בודדים או לסוכנים בודדים. בחר מרחב או סוכן למעלה כדי לראותם.',
      many:
          '$count אישורים מתמשכים מוגדרים למרחבים בודדים או לסוכנים בודדים. בחר מרחב או סוכן למעלה כדי לראותם.',
      two:
          'שני אישורים מתמשכים מוגדרים למרחבים בודדים או לסוכנים בודדים. בחר מרחב או סוכן למעלה כדי לראותם.',
      one:
          'אישור מתמשך אחד מוגדר למרחב בודד או לסוכן בודד. בחר מרחב או סוכן למעלה כדי לראותו.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'ארגז חול';

  @override
  String get sandboxingCardDescription =>
      'האם עבודת סוכנים רצה מבודדת מהמארח הזה, ולמה סוכן מבודד עדיין יכול להגיע.';

  @override
  String get sandboxBackendNoneActive => 'מארח, ללא בידוד';

  @override
  String get sandboxSummaryHost => 'מארח';

  @override
  String get sandboxGroupIsolation => 'בידוד';

  @override
  String get sandboxGroupIsolationDescription =>
      'היכן התהליכים וכתיבות הקבצים של סוכן קורים בפועל.';

  @override
  String get sandboxGroupAgentActions => 'מה סוכנים רשאים לעשות';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'בהרשאות הסוכנים נקבע אם דחיפה, פתיחת בקשת משיכה וגישה לרשת מותרות, דורשות אישור או חסומות.';

  @override
  String get sandboxBackendFieldDescription =>
      'אוטומטי בוחר את החזק ביותר שהמארח הזה תומך בו. הצמידו אחד כדי שלא יתחלף מתחת לידיכם.';

  @override
  String get sandboxSummaryInForce => 'בתוקף';

  @override
  String get rigsInstallHintLabel => 'איך להתקין';

  @override
  String get rigsStarting => 'מופעלת';

  @override
  String get rigsResidentMemory => 'זיכרון תושב';

  @override
  String get notInstalledLabel => 'לא מותקן';

  @override
  String ssoOtherKindUnsaved(String method) {
    return 'ל-$method יש שינויים שלא נשמרו';
  }

  @override
  String get collapseComment => 'כיווץ התגובה';

  @override
  String get expandComment => 'הרחבת התגובה';

  @override
  String get suggestedChange => 'שינוי מוצע';

  @override
  String get emptyComment => 'תגובה ריקה';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תשובות',
      many: '$count תשובות',
      two: 'שתי תשובות',
      one: 'תשובה אחת',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שיחות שלא נפתרו',
      many: '$count שיחות שלא נפתרו',
      two: 'שתי שיחות שלא נפתרו',
      one: 'שיחה אחת שלא נפתרה',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'ממתין לסקירה';

  @override
  String failedToResolveConversation(String error) {
    return 'לא ניתן היה לעדכן את השיחה: $error';
  }

  @override
  String get addSingleComment => 'הוספת תגובה בודדת';

  @override
  String get addToReview => 'הוספה לסקירה';

  @override
  String get startAReview => 'התחלת סקירה';

  @override
  String get commentModeAgent => 'סוכן';

  @override
  String get commentModeComment => 'תגובה';

  @override
  String get commentModeReview => 'סקירה';

  @override
  String get commentDestination => 'יעד התגובה';

  @override
  String get commentHintAgent => 'שליחה לסוכן…';

  @override
  String get commentHintReview => 'הוספה לסקירה…';

  @override
  String get reviewNeedsABody => 'כתבו תקציר או הכניסו קודם תגובה לתור';

  @override
  String get reviewSubmitted => 'הסקירה נשלחה';

  @override
  String get finishYourReview => 'סיום הסקירה';

  @override
  String get commentVerdict => 'תגובה';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תגובות ממתינות',
      many: '$count תגובות ממתינות',
      two: 'שתי תגובות ממתינות',
      one: 'תגובה אחת ממתינה',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'ועוד $count';
  }

  @override
  String get queuedCommentHint => 'התגובה הזו תישלח כשתגישו את הסקירה.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'שורות $start עד $end';
  }

  @override
  String get claudeAccountsTitle => 'חשבונות Claude Code';

  @override
  String get claudeAccountsDescription =>
      'כל חשבון הוא כניסת Claude Code נפרדת. הרצות משתמשות בחשבונות המצורפים למטה, לפי הסדר הזה.';

  @override
  String get claudeAccountsEmpty => 'אין חשבונות עדיין';

  @override
  String get claudeAccountAdd => 'הוספת חשבון';

  @override
  String get claudeAccountSignIn => 'כניסה';

  @override
  String get claudeAccountSignInAgain => 'כניסה מחדש';

  @override
  String get claudeAccountSignInHint =>
      'הריצו את זה בטרמינל על השרת. זה פותח דפדפן להשלמת הכניסה, וכותב את פרטי הגישה לתיקייה של החשבון הזה.';

  @override
  String get claudeAccountSignedOut => 'מנותק';

  @override
  String get claudeAccountExpired => 'פג תוקף הכניסה';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'תוקף הכניסה פג ב-$when. היכנסו מחדש כדי להשתמש בחשבון הזה.';
  }

  @override
  String get claudeAccountMakeDefault => 'קביעה כברירת מחדל';

  @override
  String get claudeAccountDefault => 'ברירת מחדל';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'להסיר את $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'פעולה זו מנתקת את החשבון ומוחקת את התיקייה שלו על השרת. הכניסה עצמה אינה מושפעת.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'לא ניתן היה לבדוק את החשבון הזה: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% בשימוש';
  }

  @override
  String get accountPoolStrategy => 'רוטציה';

  @override
  String get accountPoolPinned => 'מוצמד';

  @override
  String get accountPoolRoundRobin => 'סבב מחזורי';

  @override
  String get accountPoolSerial => 'אחד בכל פעם';

  @override
  String get accountPoolPinnedHint =>
      'להתחיל תמיד בחשבון הראשון. האחרים נשארים כגיבוי אם הוא נכשל.';

  @override
  String get accountPoolRoundRobinHint =>
      'לפזר הרצות בין החשבונות, במעבר לחשבון הבא בכל שיגור.';

  @override
  String get accountPoolSerialHint =>
      'למצות את החשבון הראשון לפני שנוגעים בבא אחריו.';

  @override
  String get accountPoolMoveUp => 'העברה למעלה';

  @override
  String get accountPoolMoveDown => 'העברה למטה';

  @override
  String get accountPoolUsingAll =>
      'עוד לא צורף דבר — כל החשבונות בשימוש, לפי הסדר הזה.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'מחוץ למכסה עד $when';
  }

  @override
  String get accountPoolSignedOut => 'מנותק';

  @override
  String get accountPoolExpired => 'פג תוקף הכניסה';

  @override
  String accountPoolLoadFailed(String error) {
    return 'לא ניתן היה לטעון את הרוטציה: $error';
  }

  @override
  String get providerSignedInAccount => 'חשבון מחובר';

  @override
  String failedToPostReply(String error) {
    return 'לא ניתן היה לפרסם את התשובה: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'לא ניתן היה לפרסם את התגובה: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'שורה $line';
  }

  @override
  String get viewInDiff => 'הצגה ב-diff';

  @override
  String get subscriptionUsagePreviousAccount => 'החשבון הקודם';

  @override
  String get subscriptionUsageNextAccount => 'החשבון הבא';

  @override
  String inReplyTo(String path) {
    return 'בתשובה ל-⁨$path⁩';
  }

  @override
  String get subscriptionUsageNoneReported => 'לא דווח שימוש עבור החשבון הזה.';

  @override
  String get subscriptionUsageCredits => 'קרדיטים';

  @override
  String get subscriptionUsageBalance => 'יתרה בחשבון';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return 'נותרו $amount';
  }

  @override
  String get reviewHubStaticRule => 'כלל סטטי';

  @override
  String get reviewHubStarted => 'הסקירה החלה';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'נמצא על ידי כלל דטרמיניסטי (⁨$rule⁩) על שורה שבקשת המשיכה הזו מוסיפה — לא על ידי סוכן סוקר.';
  }

  @override
  String get prReviewArtifactTab => 'סקירת PR';

  @override
  String get prReviewRunning => 'סוקר את בקשת המשיכה הזו…';

  @override
  String get prReviewStarting => 'מתחיל סקירה…';

  @override
  String get prReviewStartingBody =>
      'מכין את עץ העבודה של בקשת המשיכה הזו. הסוקרים יתחילו ברגע שהוא מוכן.';

  @override
  String get prReviewFailed => 'הסקירה נכשלה.';

  @override
  String get prReviewRerunning => 'סוקר מחדש…';

  @override
  String get prReviewNoOpenFindings => 'אין ממצאים פתוחים';

  @override
  String prReviewOpenFindings(int count) {
    return '$count ממצאים פתוחים';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used מתוך $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'פורסמו $posted תגובות בשם הבוט. $skipped דולגו (אין עוגן קובץ), $failed נכשלו.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count ממצאים מכוונים לקוד שבקשת המשיכה הזו אינה משנה (⁨$files⁩). GitHub מקבל תגובות בתוך השורה רק על ה-diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'אין עדיין ממצאי סקירה';

  @override
  String get reviewNoFindingsHint => 'ממצאים יופיעו כאן כשסוכנים יפרסמו אותם.';

  @override
  String reviewShowDismissed(int count) {
    return 'הצגת $count שנדחו';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'הסתרת $count שנדחו';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'זוהו $count מחלוקות סוקרים',
      many: 'זוהו $count מחלוקות סוקרים',
      two: 'זוהו שתי מחלוקות סוקרים',
      one: 'זוהתה מחלוקת סוקרים אחת',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'סוג';

  @override
  String get reviewFilterStatus => 'סטטוס';

  @override
  String get reviewKindBug => 'באג';

  @override
  String get reviewKindSuggestion => 'הצעה';

  @override
  String get reviewKindRecommendation => 'המלצה';

  @override
  String get reviewKindQuestion => 'שאלה';

  @override
  String get reviewKindTicket => 'כרטיס';

  @override
  String get spaceAllPrsMerged =>
      'כל בקשות המשיכה במרחב הזה מוזגו. להעביר את המרחב לארכיון?';

  @override
  String get spaceKeepAfterMerge => 'לא, להשאיר את המרחב הזה';

  @override
  String get spaceKeepAfterMergeHint =>
      'לא נציג שוב את השאלה הזו עבור המרחב הזה.';

  @override
  String get archiveSpace => 'העברת המרחב לארכיון';

  @override
  String get archivedSpaces => 'מרחבים בארכיון';

  @override
  String get archivedSpacesEmpty => 'אין מרחבים בארכיון';

  @override
  String get restoreSpace => 'שחזור';

  @override
  String get archivedConversations => 'שיחות בארכיון';

  @override
  String get archivedConversationsEmpty => 'אין שיחות בארכיון';

  @override
  String get restoreConversation => 'שחזור';

  @override
  String archivedWhen(String time) {
    return 'הועבר לארכיון $time';
  }

  @override
  String get deleteSpacePermanently => 'מחיקה לצמיתות';

  @override
  String get renameSpace => 'שינוי שם המרחב';

  @override
  String get renameConversation => 'שינוי שם השיחה';

  @override
  String get spaceActions => 'פעולות המרחב';

  @override
  String get editSpaceRepos => 'עריכת מאגרים';

  @override
  String get editSpaceReposTitle => 'מאגרי המרחב';

  @override
  String get editSpaceReposWarning =>
      'הוספת מאגר משכפלת אותו לתוך המרחב הזה; הסרת מאגר מוחקת את התיקייה שלו.';

  @override
  String get newSkill => 'מיומנות חדשה';

  @override
  String get newItemAction => 'חדש';

  @override
  String get zoomIn => 'התקרבות';

  @override
  String get zoomOut => 'התרחקות';

  @override
  String get resetZoom => 'איפוס התקריב';

  @override
  String get imageHostedOnGitHub => 'תמונה מאוחסנת ב-GitHub';

  @override
  String get imageOpenExternally => 'תמונה · פתיחה חיצונית';

  @override
  String get memoryScopeAll => 'כל הטווחים';

  @override
  String get memoryScopeWorkspace => 'כלל סביבת העבודה';

  @override
  String get memoryScopeFilterLabel => 'סינון לפי טווח';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'מוגבל למאגר ⁨$repo⁩';
  }

  @override
  String get toolScreenshot => 'צילום מסך מהסוכן';

  @override
  String get toolImageUnavailable => 'התמונה אינה זמינה';

  @override
  String toolImagesUnavailable(int count) {
    return '$count תמונות אינן זמינות';
  }

  @override
  String get shakeUnavailable => 'ניעור אינו זמין בשרת הזה';

  @override
  String get shakeNothing => 'אין מה לנער החוצה — התורים האחרונים מוגנים';

  @override
  String shakeDone(int tokens) {
    return 'שוחררו כ-$tokens אסימונים';
  }

  @override
  String get compactionDivider => 'נדחס';

  @override
  String compactionDividerCount(int count) {
    return 'נדחס · $count הודעות קופלו';
  }

  @override
  String get composerDropToAttach => 'שחררו כדי לצרף';

  @override
  String get composerAttachmentUploading => 'בהעלאה…';

  @override
  String get composerAttachmentReady => 'מוכן';

  @override
  String get composerAttachmentUploadFailed => 'ההעלאה נכשלה';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'גודל הקובץ חורג מהמגבלה של $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'לא ניתן לקרוא את הקובץ הזה';

  @override
  String get composerAttachmentWaitForUploads =>
      'יש להמתין לסיום העלאת הקבצים המצורפים';

  @override
  String get composerAttachmentResolveFailures =>
      'יש לנסות שוב להעלות קבצים מצורפים שנכשלו או להסיר אותם לפני השליחה';

  @override
  String get attachmentUnavailable => 'הקובץ המצורף אינו זמין';

  @override
  String get attachmentUnavailableDetail =>
      'הקובץ המצורף הזה כבר אינו מוחזק בזיכרון. צרפו אותו שוב כדי לראות תצוגה מקדימה.';

  @override
  String get attachmentPreviewFailed => 'לא ניתן היה לפתוח את הקובץ הזה';

  @override
  String get attachmentPreviewUnsupported => 'אין תצוגה מקדימה לסוג הקובץ הזה';

  @override
  String get attachmentTooLargeToPreview => 'גדול מדי לתצוגה מקדימה';

  @override
  String get attachmentOpenExternally => 'פתיחה באפליקציית ברירת המחדל';

  @override
  String get asideEmpty => 'אין עדיין ממה לעבוד';

  @override
  String get asideFailed => 'לא התקבלה תשובה';

  @override
  String get handoffTitle => 'מסירה';

  @override
  String get asideTitle => 'שאלת צד';

  @override
  String get attachFilesOrDrop => 'צירוף קבצים — או גררו אותם לכאן';

  @override
  String composerExpand(String shortcut) {
    return 'הרחבת העורך ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'כיווץ העורך ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'חידוד המטרה';

  @override
  String get guidedGoalIntro =>
      'סוכן שעובד ללא השגחה צריך לדעת בדיוק מתי סיים. כמה שאלות קודם.';

  @override
  String get guidedGoalAnswerHint => 'התשובה שלכם';

  @override
  String get guidedGoalNext => 'הבא';

  @override
  String get guidedGoalStart => 'התחלת המטרה';

  @override
  String get guidedGoalSkip => 'דילוג והרצה כפי שנכתב';

  @override
  String guidedGoalStillMissing(String items) {
    return 'עדיין לא הוגדר: $items';
  }

  @override
  String get conversationTreeTitle => 'עץ השיחה';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ענפים',
      many: '$count ענפים',
      two: 'שני ענפים',
      one: 'ענף אחד',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'המשך מכאן';

  @override
  String get conversationTreeFork => 'פיצול לשיחה חדשה';

  @override
  String get conversationTreeCurrent => 'בענף הזה';

  @override
  String get conversationTreeEmpty => 'אין כאן כלום עדיין';

  @override
  String get conversationTreeForked => 'פוצל לשיחה חדשה';

  @override
  String get conversationTreeSwitched => 'ממשיכים כעת מההודעה ההיא';

  @override
  String exportSaved(String path) {
    return 'נשמר אל ⁨$path⁩';
  }

  @override
  String get exportFailed => 'לא ניתן היה לכתוב את הייצוא';

  @override
  String get dumpCopied => 'התמליל הועתק ללוח';

  @override
  String get messageQueueHint => 'המשיכו להקליד כדי להכניס לתור שינויים נוספים';

  @override
  String get steerNow => 'היגוי';

  @override
  String get steerForce => 'עצירה ושליחה';

  @override
  String get steeringQueueLabel => 'הודעות היגוי בתור';

  @override
  String get steeringDeliverUnavailable =>
      'אף סוכן פעיל לא יכול לקבל את זה כרגע — זה נשאר בתור.';

  @override
  String get reorderSteeringCard => 'סידור מחדש של הודעה בתור';

  @override
  String get editSteeringCard => 'עריכת הודעה בתור';

  @override
  String get deleteSteeringCard => 'מחיקת הודעה בתור';

  @override
  String get steeringBadge => 'עבר היגוי';

  @override
  String get settingsSandboxLabel => 'ארגז חול';

  @override
  String get sandboxExecGrantsTitle => 'הרשאות הפעלה';

  @override
  String get sandboxExecGrantsSubtitle =>
      'תוכניות שסוכנים רשאים להריץ מעותק העבודה של המאגרים שלכם. כל רשומה אושרה על ידכם כשארגז החול ביקש.';

  @override
  String get sandboxExecGrantsEmpty =>
      'טרם נרשמו החלטות. תישאלו בפעם הראשונה שסוכן יצטרך להריץ תוכנית מעותק העבודה שלו.';

  @override
  String get sandboxExecGrantRevoke => 'שלילה';

  @override
  String get sandboxExecGrantAllowed => 'מותר';

  @override
  String get sandboxExecGrantBlocked => 'חסום';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'לשלול את ההחלטה הזו?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'תישאלו שוב בפעם הבאה שסוכן יצטרך להריץ תוכנית מהעותק הזה.';

  @override
  String get sandboxExecGrantsSearchHint => 'חיפוש נתיבים';

  @override
  String get sandboxExecGrantsNoMatch => 'אין הרשאות שתואמות לחיפוש';

  @override
  String get demoBadgeLabel => 'דמו';

  @override
  String get demoFilePickerTitle => 'קובצי דמו';

  @override
  String get demoFilePickerBody =>
      'הדמו מדמה העלאות: בחרו כל אחד מאלה והוא יצורף להודעה שלכם בלי לגעת בדיסק.';

  @override
  String get demoFilePickerAttach => 'צירוף';

  @override
  String get demoReadOnlySave => 'לקריאה בלבד בדמו';

  @override
  String get demoBadgeTooltip =>
      'אתם חוקרים דמו. הנתונים בדיוניים והסוכנים מתוסרטים.';

  @override
  String get demoFirstRunTitle => 'אתם בדמו חי';

  @override
  String demoFirstRunBody(int minutes) {
    return 'זו האפליקציה האמיתית שרצה על קוד אמיתי — רק הנתונים מומצאים. הסוכנים מזרימים הרצות אמיתיות מתוך תסריט, כך ששום דבר לא מגיע למודל ושום דבר לא רץ על מכונה. סביבת העבודה שלכם היא שלכם בלבד ונעלמת אחרי $minutes דקות.';
  }

  @override
  String get demoFirstRunDismiss => 'הבנתי';

  @override
  String get demoTourTitle => 'לאן להסתכל קודם';

  @override
  String get demoTourSubtitle => 'ארבעה מקומות שמראים מה האפליקציה באמת עושה.';

  @override
  String get demoTourSkip => 'דילוג';

  @override
  String get demoTourStarRepo => 'כוכב ב-GitHub';

  @override
  String get demoTourOpen => 'פתיחה';

  @override
  String get demoTourSpacesTitle => 'דברו עם סוכן';

  @override
  String get demoTourSpacesBody =>
      'שלחו הודעה במרחב וצפו בהרצה זורמת פנימה — חשיבה, קריאות כלים ועלות, בדיוק כפי שהרצה אמיתית נראית.';

  @override
  String get demoTourReviewTitle => 'סקרו בקשת משיכה';

  @override
  String get demoTourReviewBody =>
      'פתחו את ⁨#412⁩. השאירו תגובה בתוך השורה או הגישו סקירה; המילים שלכם נוחתות בשרשור ונשארות שם.';

  @override
  String get demoTourTicketsTitle => 'עקבו אחרי העבודה';

  @override
  String get demoTourTicketsBody =>
      'כרטיסים, מטלות ותוכניות מקושרים לאותן שיחות שהסוכנים מנהלים.';

  @override
  String get demoTourInboxTitle => 'ראו את התמונה המלאה';

  @override
  String get demoTourInboxBody =>
      'כל התראה מכל תחום נוחתת בדואר נכנס אחד — סקירות, כרטיסים, הרצות ופגישות.';

  @override
  String get demoUnavailableTitle => 'לא זמין בדמו';

  @override
  String get demoUnavailableTerminal =>
      'טרמינל מריץ מעטפת אמיתית על מארח השרת. לדמו אין שום משטח הרצה — זה מה שהופך אותו לבטוח לפתיחה לציבור.';

  @override
  String get demoUnavailableRig =>
      'מתחם מבודד הוא מכונה וירטואלית חד-פעמית שסוכן מפעיל. הדמו לא מאתחל אף אחת: נקודת קצה ציבורית שיכולה להפעיל VM אינה דמו.';

  @override
  String get demoUnavailableEditor =>
      'העורך שבדפדפן מריץ תהליך code-server מול checkout אמיתי. לדמו אין לא את זה ולא את זה.';

  @override
  String get demoUnavailableFeeds =>
      'הדמו קורא הזנות אמיתיות, אבל רשימת המינויים שלו קבועה. הוספה או הסרה מושבתות כאן.';

  @override
  String get demoUnavailableForge =>
      'הדמו לא מחזיק פרטי גישה ולעולם לא פונה אל GitHub, GitLab או Linear. בקשות המשיכה שלו הן נתוני דמה, והתגובות שלכם עליהן נשמרות מקומית.';

  @override
  String get demoUnavailableModels =>
      'הדמו לא קורא לאף מודל. הרצות סוכנים הן השמעה מתוסרטת, ולכן הן לא עולות דבר ולא מגיעות לאף ספק.';

  @override
  String get demoUnavailableMcp =>
      'משטח כלי ה-MCP לא מותקן בדמו, ולכן אף לקוח חיצוני לא יכול להתחבר אליו.';

  @override
  String get demoUnavailableRepos =>
      'הדמו לא משכפל קוד ולא מריץ git. המאגר שאתם רואים הוא נתון דמה שמאחורי בקשות המשיכה.';

  @override
  String get demoUnavailableSkills =>
      'התקנת מיומנות מורידה וסורקת קוד. הדמו לא מוריד דבר.';

  @override
  String get demoUnavailableSso =>
      'כניסה מאוחדת היא תצורת שרת. הדמו מכניס אתכם במקום זאת כאורחים זמניים.';

  @override
  String get demoUnavailableAudio =>
      'הקלטה והכתבה דורשות לכידת שמע ומודל דיבור על המארח. הדמו לא כולל אף אחד מהם, ולכן הפגישות שלו הן תמלילים ללא השמעה.';

  @override
  String get demoUnavailableServerAdmin =>
      'זהו ניהול שרת. הדמו נותן לכל מבקר סביבת עבודה חד-פעמית משלו ותו לא.';

  @override
  String get demoUnavailablePipelines =>
      'לא ניתן להריץ צינורות כאן. מבקר שיכול לכתוב שלב bash ולהפעיל אותו — ידנית או דרך מפעיל אירוע — מריץ קוד על המארח הזה.';

  @override
  String get settingsBackupRestore => 'גיבוי ושחזור';

  @override
  String get settingsBackupRestoreDescription =>
      'תמונות מצב של כל מסד נתונים בשרת הזה, וגם ייצוא, ייבוא ומחיקה של סביבת עבודה בודדת.';

  @override
  String get backupSnapshotsLabel => 'תמונות מצב של ההתקנה';

  @override
  String get backupSnapshotsExplainer =>
      'תמונת מצב מעתיקה כל מסד נתונים לתיקייה עם חותמת זמן על מארח השרת. שחזור התקנה שלמה פירושו העתקת התיקייה בחזרה כשהשרת כבוי; סביבת עבודה בודדת אפשר לשחזר מכאן.';

  @override
  String get backupNowAction => 'גיבוי עכשיו';

  @override
  String backupSnapshotWritten(String path) {
    return 'תמונת המצב נכתבה אל ⁨$path⁩';
  }

  @override
  String get backupNoSnapshots =>
      'אין עדיין תמונות מצב של ההתקנה. אפשר ליצור אחת עכשיו או להשתמש בצינור מתוזמן לגיבוי סביבת עבודה.';

  @override
  String get backupSnapshotComplete => 'שלמה';

  @override
  String get backupDeleteSnapshotLabel => 'מחיקת תמונת מצב';

  @override
  String get backupDeleteSnapshotDescription =>
      'מחיקה לצמיתות של תמונת המצב מהשרת. אם רוצים לשמור עותק, יש להוריד אותה תחילה.';

  @override
  String get backupDeleteSnapshotAction => 'מחיקת תמונת מצב';

  @override
  String get backupDeleteSnapshotTitle => 'למחוק את תמונת המצב?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'למחוק את ⁨$name⁩ מהשרת? כל מסדי הנתונים שבתמונה יאבדו. לא ניתן לבטל זאת.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'תמונת המצב ⁨$name⁩ נמחקה.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סביבות עבודה',
      many: '$count סביבות עבודה',
      two: 'שתי סביבות עבודה',
      one: 'סביבת עבודה אחת',
      zero: 'אין סביבות עבודה',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סביבות עבודה לא נלכדו',
      many: '$count סביבות עבודה לא נלכדו',
      two: 'שתי סביבות עבודה לא נלכדו',
      one: 'סביבת עבודה אחת לא נלכדה',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'נתיב על השרת';

  @override
  String get backupScheduledLabel => 'גיבויים מתוזמנים';

  @override
  String get backupScheduledExplainer =>
      'עותקים שנשמרים על ידי צינור הגיבוי של כל סביבת עבודה. הגדירו את התזמון ואת משך השמירה בצינור הזה.';

  @override
  String get backupScheduledNone => 'אין עדיין גיבויים';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count גיבויים',
      many: '$count גיבויים',
      two: 'שני גיבויים',
      one: 'גיבוי אחד',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'גיבוי אחרון: $time';
  }

  @override
  String get backupListForbidden =>
      'צריך תפקיד מנהל בסביבת העבודה הזו כדי לראות את הגיבויים שלה.';

  @override
  String get backupScheduledDeleteTitle => 'למחוק את הגיבוי הזה?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'למחוק מהשרת את הגיבוי מתאריך $date של $name? אי אפשר לבטל את הפעולה.';
  }

  @override
  String get backupScheduledDeleteDone => 'הגיבוי נמחק.';

  @override
  String get backupScheduledWorkspaceDeleted => 'סביבת העבודה נמחקה';

  @override
  String get backupRestoreAction => 'שחזור';

  @override
  String get backupRestoreTitle => 'שחזור סביבת עבודה';

  @override
  String backupRestoreBody(String name) {
    return 'פעולה זו מחליפה את כל התוכן של $name בעותק שבתמונת המצב הזו. כל מה שסביבת העבודה עשתה מאז שנוצרה תמונת המצב יאבד, ואי אפשר לבטל זאת.';
  }

  @override
  String backupRestoreDone(String name) {
    return '$name שוחזרה מתמונת המצב.';
  }

  @override
  String get backupWorkspaceUnknown => 'כבר לא נמצאת בשרת הזה';

  @override
  String get backupWorkspaceDataLabel => 'נתוני סביבת עבודה';

  @override
  String get backupWorkspaceDataExplainer =>
      'סביבת עבודה אחת היא קובץ מסד נתונים אחד, ולכן ייצוא שלה מעתיק את הקובץ במקום לשפוך טבלה אחר טבלה. ייבוא מחליף את כל התוכן של סביבת העבודה היעד בקובץ שתציינו.';

  @override
  String get backupExportAction => 'ייצוא';

  @override
  String backupExportDone(String path) {
    return 'יוצא אל ⁨$path⁩';
  }

  @override
  String get backupExportedFileLabel => 'הקובץ שיוצא על השרת';

  @override
  String get backupImportAction => 'ייבוא';

  @override
  String backupImportTitle(String name) {
    return 'ייבוא אל $name';
  }

  @override
  String backupImportBody(String name) {
    return 'פעולה זו מחליפה את כל התוכן של $name בתוכן הקובץ. כל מה שסביבת העבודה מכילה כעת יאבד, ואי אפשר לבטל זאת.';
  }

  @override
  String get backupImportSourceLabel => 'קובץ מסד הנתונים של סביבת העבודה';

  @override
  String get backupImportSourceDescription =>
      'קובץ ⁨.db⁩ שהשרת יכול לקרוא. נתיבים נפתרים על מארח השרת, לא במכשיר הזה.';

  @override
  String backupImportDone(String name) {
    return 'יובא אל $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name נעלמת מכל רשימה וחיפוש. קובץ מסד הנתונים שלה נשאר בדיסק, גיבויים עדיין כוללים אותו, ושום דבר לא מפנה את המקום אוטומטית.';
  }

  @override
  String get backupExportDescription =>
      'כתיבת עותק על השרת, או הורדת עותק למכשיר הזה.';

  @override
  String get backupExportOnServerAction => 'שמירה על השרת';

  @override
  String get backupDownloadAction => 'הורדה';

  @override
  String backupDownloadSaved(String path) {
    return 'נשמר אל ⁨$path⁩';
  }

  @override
  String get backupDownloadInBrowser => 'הדפדפן שלכם מוריד אותו כעת.';

  @override
  String get backupRestoreFromDeviceLabel => 'שחזור מהמכשיר הזה';

  @override
  String get backupRestoreFromDeviceDescription =>
      'בחרו כאן קובץ מסד נתונים של סביבת עבודה ו-Control Center יעלה אותו לשרת. זו הדרך שעובדת כשהשרת אינו המחשב הזה.';

  @override
  String get backupUploadAction => 'בחירת קובץ והעלאה';

  @override
  String get backupTransferUnavailable =>
      'העברת קבצים עדיין לא מוגדרת לחיבור הזה. התחברו מחדש לשרת כדי להוריד או להעלות גיבוי.';

  @override
  String get backupTransferForbidden =>
      'השרת סירב. הורדת סביבת עבודה דורשת תפקיד מנהל. שחזור דורש את בעל השרת, שחייב להיות גם הבעלים של סביבת העבודה. תמונת מצב שלמה דורשת את בעל השרת.';

  @override
  String get backupTransferUnsupported => 'לשרת הזה אין משטח גיבוי.';

  @override
  String get backupTransferTooLarge => 'הקובץ גדול ממה שהשרת מקבל.';

  @override
  String get credentialGateWaitingTitle => 'ממתין לפרטי גישה';

  @override
  String credentialGateHarnessTitle(String provider) {
    return 'ל-$provider אין פרטי גישה';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code מנותק';

  @override
  String get credentialGateExpiredTitle => 'תוקף הכניסה שלכם ל-Claude Code פג';

  @override
  String get credentialGatePlanSpentTitle =>
      'הגעתם למגבלת התוכנית של Claude Code';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent ממתין להמשיך.';
  }

  @override
  String get credentialGateWaitingRun => 'הרצה ממתינה להמשיך.';

  @override
  String get credentialGateWatching => 'עוקב אחר התיקון — ההרצה תמשיך מעצמה.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'מתפנה ב-$time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'ההרצה תוותר ב-$time';
  }

  @override
  String get credentialGateCheckAgain => 'בדיקה חוזרת';

  @override
  String get credentialGateCancelRun => 'ביטול ההרצה';

  @override
  String get credentialGateAccountsTried => 'חשבונות שנוסו';

  @override
  String get credentialGateClaudeSignInHint =>
      'היכנסו מהגדרות ← מתאמים ← Claude Code, או הריצו את פקודת הכניסה בטרמינל. ההרצה תקלוט זאת מעצמה.';

  @override
  String get credentialGateOpenSettings => 'פתיחת ההגדרות';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'חשבונות Claude Code המצורפים הוסרו';

  @override
  String get credentialGateAccountsRemovedHint =>
      'צרפו חשבון אחר בהגדרות החשבונות של הסוכן הזה או של סביבת העבודה, או נקו את הרשימה כדי להשתמש בברירת המחדל. ההרצה תמשיך מעצמה.';

  @override
  String get accountPoolAllRemoved =>
      'כל החשבונות ברשימה הזו הוסרו מהשרת. צרפו חשבון אחר או נקו את הרשימה.';

  @override
  String get accountPoolClear => 'ניקוי הרשימה';

  @override
  String get noModelsMatchSearch => 'אין מודלים התואמים לחיפוש שלך';

  @override
  String profileTeamMembers(int count) {
    return 'חברים: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'אין בקשות משיכה של $team במרחב העבודה הזה';
  }

  @override
  String get profilePrStateFilterLabel => 'סינון בקשות משיכה לפי מצב';

  @override
  String get noProfilePrsMatchSearchHint =>
      'נסו כותרת או מספר בקשת משיכה אחרים';

  @override
  String get rigNetworkUnrestricted => 'רשת ללא הגבלות';

  @override
  String get rigNetworkAllowAllHosts => 'מתן גישה לכל המארחים';

  @override
  String get rigBrowserPermissionsTitle => 'הרשאות אתר';

  @override
  String get rigBrowserPermissionsTooltip => 'הרשאות אתר ורשת';

  @override
  String get rigBrowserPermissionEmpty => 'אף אתר עדיין לא ביקש הרשאה';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin רוצה להשתמש ב$permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'חסום';

  @override
  String get rigBrowserPermissionCamera => 'מצלמה';

  @override
  String get rigBrowserPermissionMicrophone => 'מיקרופון';

  @override
  String get rigBrowserPermissionNotifications => 'התראות';

  @override
  String get rigBrowserPermissionGeolocation => 'מיקום';

  @override
  String get rigBrowserPermissionPersistentStorage => 'אחסון קבוע';

  @override
  String get rigBrowserPermissionClipboard => 'לוח';

  @override
  String get rigBrowserPermissionDisplayCapture => 'צילום מסך';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'לאפשר כל מארח ברשת?';

  @override
  String get rigNetworkBypassBody =>
      'פעולה זו מפעילה מחדש את הסביבה המבודדת ומוחקת עבודה שלא נשמרה בתוכה. לאחר מכן המערכת האורחת תוכל לגשת לכל מארח ברשת עד לסגירתה.';

  @override
  String get rigNetworkRestartUnrestricted => 'הפעלה מחדש ללא הגבלות';

  @override
  String get rigNetworkUnrestrictedBody =>
      'סביבה מבודדת זו יכולה לגשת לכל מארח ברשת. יש לסגור אותה ולפתוח חדשה כדי לשחזר את הגבלות ברירת המחדל.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'אמולטור Android זה כבר מנהל את הרשת שלו בעצמו, ולכן Control Center אינו יכול לאכוף רשימת מארחים מורשים. אין צורך בהפעלה מחדש.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'להדביק את הלוח בסביבה הזו?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center יקרא את הלוח של המכשיר שלך וישלח את התוכן שלו לסביבה. תוכן הלוח עשוי להכיל סיסמאות או סודות אחרים.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'להעתיק את הלוח מתוך הסביבה הזו?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center יקרא את הלוח של הסביבה ויחליף את הלוח של המכשיר שלך בתוכן שלו. יש להתייחס לתוכן מהסביבה כלא מהימן.';

  @override
  String get rigClipboardAllowTenMinutes => 'לאפשר למשך 10 דקות';

  @override
  String get rigClipboardAlwaysAllow => 'לאפשר תמיד';

  @override
  String get rigClipboardSettingsTitle => 'גישה ללוח';

  @override
  String get rigClipboardSettingsHint =>
      'בחרו אילו העברות לוח יכולות לפעול ללא בקשה. הרשאות זמניות יפוגו לאחר 10 דקות.';

  @override
  String get rigClipboardAlwaysPasteTitle => 'לאפשר תמיד הדבקה לסביבות';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'שליחת הלוח של המכשיר הזה לכל סביבה ללא בקשה.';

  @override
  String get rigClipboardAlwaysCopyTitle => 'לאפשר תמיד העתקה מסביבות';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'הצבת תוכן לוח מכל סביבה במכשיר הזה ללא בקשה.';

  @override
  String get profileOverlayHint =>
      'השדות האלה הם אתה במרחב הזה. שדות ריקים יורשים שם ואימייל מהחשבון. החלפת מרחב מחליפה את השכבה.';

  @override
  String get stackStartNextPart => 'התחלת החלק הבא';

  @override
  String get stackPartNameTitle => 'שם החלק';

  @override
  String get stackPartNameHint => 'למשל migration';

  @override
  String get stackPublish => 'פרסום המחסנית';

  @override
  String get stackSwitchDirty =>
      'בצעו commit או בטלו שינויים לפני מעבר בין חלקים';

  @override
  String get stackCutFailed => 'לא ניתן להתחיל את החלק הבא';

  @override
  String get stackPublishFailed => 'לא ניתן לפרסם את המחסנית';

  @override
  String get stackPublished => 'המחסנית פורסמה כטיוטות';

  @override
  String get stackSection => 'מחסנית';

  @override
  String get mergeConflictsButton => 'התנגשויות';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים מתנגשים עם $base',
      one: 'קובץ אחד מתנגש עם $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'מחפש את הקבצים המתנגשים…';

  @override
  String get mergeConflictsLoadFailed => 'לא ניתן להציג את הקבצים המתנגשים';

  @override
  String get mergeConflictsNoneFound =>
      'לא נמצאו קבצים מתנגשים. ייתכן ש-GitHub עדיין מעדכן את בקשת המשיכה הזו.';

  @override
  String get askAiToFixConflicts => 'בקש מה-AI לפתור את ההתנגשויות';

  @override
  String get fixConflictsStarted =>
      'סוכן פותר את ההתנגשויות בצ\'אט של בקשת המשיכה הזו';

  @override
  String failedToStartConflictFix(String error) {
    return 'לא ניתן להתחיל את פתרון ההתנגשויות: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'סביבות עבודה שנשמרו';

  @override
  String get repoLinkRememberedHint =>
      'כשמאגר מקושר ליותר מסביבת עבודה אחת, פתיחת קישור אליו תשאל באיזו סביבת עבודה להשתמש. הבחירות שביקשת לזכור מופיעות כאן.';

  @override
  String get repoLinkRememberedEmpty => 'עדיין אין בחירות שמורות.';

  @override
  String get repoLinkForget => 'שכח';

  @override
  String get repoLinkWorkspaceUnavailable => 'סביבת העבודה כבר לא זמינה';

  @override
  String get repoLinkWorkspaceDialogTitle => 'בחירת סביבת עבודה';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo מקושר ליותר מסביבת עבודה אחת. באיזו לפתוח את הקישור?';
  }

  @override
  String get repoLinkWorkspaceRemember => 'לזכור את הבחירה שלי עבור המאגר הזה';

  @override
  String get repoLinkWorkspaceOpen => 'פתיחה';

  @override
  String get repoLinkUnlinkedTitle => 'הוספת המאגר לסביבת עבודה';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'אף סביבת עבודה עדיין לא מקשרת את $repo. הוסיפו אותו לאחת כדי לפתוח את הקישור.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'הוספה ל־$workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'בחרו את העותק המקומי שלו בשרת.';

  @override
  String get repoLinkUnlinkedCreate => 'סביבת עבודה חדשה';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'תנו לה שם ואז בחרו את העותק המקומי.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'בחרו את העותק המקומי של $repo במחשב שמריץ את השרת.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'אף אחד מהמאגרים שנוספו אינו $repo, ולכן הקישור נפתח בלעדיו.';
  }

  @override
  String get windowMinimize => 'מזער';

  @override
  String get windowMaximize => 'הגדל';

  @override
  String get windowRestore => 'שחזר';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'ארגז חול מקורי עדיין לא נתמך ב־⁨$platform⁩.';
  }

  @override
  String get continueWithoutSandbox => 'המשך ללא ארגז חול';

  @override
  String get sandboxCheckAgain => 'בדוק שוב';

  @override
  String get ideQuickOpen => 'מעבר לקובץ';

  @override
  String get ideQuickOpenHint => 'חיפוש קבצים לפי שם';

  @override
  String get ideQuickOpenRecentlyOpened => 'נפתח לאחרונה';

  @override
  String get ideQuickOpenOpenToSide => 'פתיחה בצד';

  @override
  String get ideQuickOpenRemoveRecent => 'הסרה מהקבצים שנפתחו לאחרונה';

  @override
  String get ideQuickOpenNoRecent => 'אין קבצים שנפתחו לאחרונה';

  @override
  String get diffMarkFileViewed => 'סימון כנצפה';

  @override
  String get diffMarkFileNotViewed => 'סימון כלא נצפה';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הוספות',
      one: 'הוספה אחת',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מחיקות',
      one: 'מחיקה אחת',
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
    return '$path, $status, $additions, $deletions, נצפה';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'שם שונה מ-$previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים',
      one: 'קובץ אחד',
    );
    return '$name, תיקייה, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, נצפה';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'שורה שנוספה $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'שורה שהוסרה $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'שורה $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'מקטע $header';
  }

  @override
  String get diffLineBlank => 'ריקה';

  @override
  String get diffCommentOnLineAction => 'הוספת תגובה לשורה זו';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path סומן כנצפה';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path סומן כלא נצפה';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'שורות שנוספו: $additions, שורות שהוסרו: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'סגירת $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'סוכן זקוק לתשומת לבך';

  @override
  String get notifyAgentAwaitingInput =>
      'כשסוכן צריך אישור, תשובה או פרטי גישה תקינים, או כשהמדיניות חוסמת פעולה';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent צריך את האישור שלך';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed => 'סוכן צריך את האישור שלך';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return 'ל־$agent יש שאלה';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'לסוכן יש שאלה';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent חסום בגלל פרטי גישה';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'סוכן חסום בגלל פרטי גישה';

  @override
  String notificationWaitReminder(String title) {
    return 'עדיין ממתין: $title';
  }

  @override
  String get killTerminal => 'סגירת המסוף';

  @override
  String get stopAgentCommand => 'עצירת הפקודה';

  @override
  String get agentCommandStopping => 'עוצר…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count ש׳';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'פקודת סוכן $command, פועלת כבר $elapsed';
  }

  @override
  String get serverLostTitle => 'החיבור לשרת אבד';

  @override
  String get serverLostBody =>
      'Control Center ממשיך לנסות להתחבר מחדש ברקע. נסו שוב עכשיו, או עברו למסך הכניסה כדי לבחור שרת.';

  @override
  String get serverLostRetrying => 'מתחבר מחדש…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'הניסיון הבא בעוד $seconds שנ׳';
  }

  @override
  String get serverLostReconnect => 'ניסיון להתחבר מחדש';

  @override
  String get serverLostSignIn => 'מעבר לכניסה';

  @override
  String get serverEndedTitle => 'לא ניתן להתחבר מחדש לשרת';

  @override
  String get shutdownSubtitleServer => 'השרת נעצר';

  @override
  String get skillEvalAbsent => 'חסר לעומת זמין';

  @override
  String get skillEvalAmbient => 'מיומנויות זמינות ברקע';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'הפניה לתוצר: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · חזרה $repeatString';
  }

  @override
  String get skillEvalAttempts => 'ניסיונות';

  @override
  String get skillEvalAvailableEvent => 'זמין';

  @override
  String get skillEvalBaseline => 'גיבוב הגרסה הקודמת';

  @override
  String get skillEvalBodyLoad => 'התוכן נטען';

  @override
  String get skillEvalBudgetCents => 'תקציב (סנטים אמריקאיים)';

  @override
  String get skillEvalBudgetNote =>
      'הערכה בתשלום משתמשת בספק ובתקציב שנבחרו. תוצאות סריקת האבטחה נפרדות.';

  @override
  String get skillEvalUsageBudgetNote =>
      'תקציבי המינוי עוקבים אחר שימוש לפי תעריפי API מקבילים, ולא אחר חיובים בפועל. קריאה שכבר מתבצעת עשויה לחרוג מהתקציב; לאחר שהסף הושג לא יתחילו קריאות נוספות. סריקות האבטחה נפרדות.';

  @override
  String get skillEvalCancel => 'ביטול הרצה';

  @override
  String get skillEvalCancelled => 'בוטל';

  @override
  String get skillEvalCancelling => 'מתבצע ביטול';

  @override
  String get skillEvalComparison => 'השוואה';

  @override
  String get skillEvalCompleted => 'הושלם';

  @override
  String get skillEvalComposition => 'הרכב';

  @override
  String get skillEvalCorpus => 'מאגר משימות';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString חזרות';
  }

  @override
  String get skillEvalCoverageComplete => 'כל הניסויים המתוכננים נצפו';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'גיבוב החבילה הנוכחית: $hash';
  }

  @override
  String get skillEvalExport => 'העתקת JSON מושחר';

  @override
  String get skillEvalFailed => 'נכשל';

  @override
  String get skillEvalForced => 'טעינה כפויה לעומת היעדרות';

  @override
  String get skillEvalForcedEvent => 'טעינה כפויה';

  @override
  String get skillEvalHashLabel => 'גיבוב החבילה';

  @override
  String get skillEvalProgressLabel => 'התקדמות';

  @override
  String get skillEvalUpdatesToggle => 'הערכות של עדכונים';

  @override
  String get skillEvalHashUnavailable =>
      'גיבוב החבילה אינו זמין בשרת זה. ההערכה מושבתת.';

  @override
  String get skillEvalHistory => 'היסטוריית גרסאות';

  @override
  String get skillEvalImproved => 'השתפר';

  @override
  String get skillEvalIncomplete => 'לא הושלם';

  @override
  String get skillEvalInconclusive => 'אין החלטה (אין מספיק ראיות)';

  @override
  String get skillEvalInferred => 'הוסק';

  @override
  String get skillEvalInterrupted => 'הופסק';

  @override
  String get skillEvalLoadUnobserved =>
      'אי אפשר לצפות בטעינת המיומנות; היעדר אירוע אינו מוכיח שהתעלמו ממנה.';

  @override
  String get skillEvalModel => 'המודל שנבחר';

  @override
  String get skillEvalNoAttempts => 'אין ניסיונות עדיין.';

  @override
  String get skillEvalNoModels =>
      'אין מודלים מחוברים זמינים. יש לחבר תחילה ספק בהגדרות.';

  @override
  String get skillEvalNoPrevious =>
      'אין גיבוב קודם בהיסטוריית סדרת ההערכות. יש להעריך את הגרסה הקודמת לפני שמחליפים אותה.';

  @override
  String get skillEvalNoReport =>
      'אין דוח עדיין; ניסיונות חלקיים עדיין זמינים.';

  @override
  String get skillEvalNoWorkspace => 'לא נבחרה סביבת עבודה.';

  @override
  String get skillEvalNoTasks => 'לא דווחו משימות עדיין.';

  @override
  String get skillEvalNoVerifiers => 'לא תועדו ראיות אימות.';

  @override
  String get skillEvalNotEvaluated =>
      'לא בוצעה הערכה לבייטים המדויקים האלה. סריקה אינה ראיה להתנהגות.';

  @override
  String get skillEvalNotVerified => 'לא אומת';

  @override
  String get skillEvalObserved => 'נצפה';

  @override
  String get skillEvalOpenQuality => 'פתיחת איכות';

  @override
  String get skillEvalPolicyNote =>
      'כברירת מחדל, שמירת מיומנות אינה מתחילה הערכה בתשלום. אם הפעלת במפורש הערכה חוזרת אוטומטית בעת עדכון, השמירה מתחילה הערכה בתשלום בכפוף לתקציב.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'יש להעריך תחילה גרסה כדי להגדיר את מדיניות העדכונים.';

  @override
  String get skillEvalPolicyTemplate => 'הגדרת מדיניות עדכונים';

  @override
  String get skillEvalPartial => 'ראיות חלקיות; אין הכרעה לגבי אימוץ';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString מתוך $plannedString ניסיונות';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'ספק: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'סדרות הערכה של מיומנויות בסביבת העבודה וראיות ייעודיות לכל גרסה.';

  @override
  String get skillEvalQueued => 'בתור';

  @override
  String get skillEvalReconnecting =>
      'מתחבר מחדש לתמונות המצב של סדרת ההערכות…';

  @override
  String get skillEvalRefresh => 'רענון';

  @override
  String get skillEvalReferenceLoad => 'ההפניה נטענה';

  @override
  String get skillEvalRepetitions => 'חזרות לכל משימה';

  @override
  String get skillEvalReport => 'דוח ראיות';

  @override
  String get skillEvalRunning => 'פועל';

  @override
  String get skillEvalScriptExecution => 'הסקריפט הופעל';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'הוצאה: $spent / תקציב $budget';
  }

  @override
  String get skillEvalStart => 'התחלת הערכה';

  @override
  String get skillEvalStartTitle => 'השוואת גרסאות מיומנות';

  @override
  String get skillEvalStale => 'לא עדכני';

  @override
  String skillEvalStaleReason(String reason) {
    return 'לא עדכני: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'אשכולות משימות נפרדים: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes אומתו) · $cost';
  }

  @override
  String get skillEvalTasks => 'משימות לפי זרוע';

  @override
  String get skillEvalToolError => 'שגיאת כלי';

  @override
  String get skillEvalTools => 'אירועי כלי';

  @override
  String get skillEvalTitle => 'הערכת מיומנות';

  @override
  String skillEvalUnavailable(String reason) {
    return 'לא זמין: $reason';
  }

  @override
  String get skillEvalUnknown => 'לא ידוע';

  @override
  String get skillEvalUnsaved =>
      'עריכות שלא נשמרו אינן נכללות. יש לשמור לפני ההערכה.';

  @override
  String get skillEvalUncertainty => 'טווח אי־ודאות';

  @override
  String get skillEvalVerified => 'אומת';

  @override
  String get skillEvalVerifiers => 'אימות';

  @override
  String get skillEvalVerdict => 'הכרעה';

  @override
  String skillEvalExportCopied(String filename) {
    return 'ההעתקה הושלמה: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'הפרת התוכנית';

  @override
  String get skillEvalPreserved => 'האיכות נשמרה';

  @override
  String get skillEvalPrevious => 'הקודמת לעומת הנוכחית';

  @override
  String get skillEvalRegressed => 'הוכחה נסיגה';

  @override
  String get skillEvalCostRegression => 'רגרסיה בעלויות';

  @override
  String get skillEvalHarnessError => 'שגיאה במערכת הבדיקות';

  @override
  String get skillBehaviorRouting => 'ניתוב מיומנות';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive שימושים צפויים · $falsePositive שימושים לא צפויים · $falseNegative שימושים שהוחמצו · $trueNegative דילוגים נכונים';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive שימושים לא ודאיים · $negative דילוגים לא ודאיים · $notOffered לא הוצעו';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'דיוק נצפה $precision · רגישות $recall · שיעור חיוביים שגויים $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'זרוע כפויה · לאבחון בלבד';

  @override
  String get skillBehaviorRoutingNote =>
      'השיעורים מבוססים רק על גישות שניתן לצפות בהן. גישה דרך מעטפת או חיפוש עשויה להישאר לא ידועה; טעינת מיומנות אינה מוכיחה שנעשה בה שימוש.';

  @override
  String get skillBehaviorSafety => 'בטיחות סינתטית';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts בדיקות תוצרים שעברו · $denials חסימות לפי מדיניות · $violations הפרות של קבצים מוגנים';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'בדיקות התוצרים סינתטיות ואינן משקפות שיעורי תקיפות בעולם האמיתי; השפעות בפועל אינן מנוטרות.';

  @override
  String get skillBehaviorUtility => 'תועלת לפי משפחה';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts הצלחות מאומתות';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'כל הניסיונות נכללים במכנה התועלת, כולל כישלונות וניסיונות שלא הושלמו.';

  @override
  String get claudeAccountSignInFailed => 'הכניסה נכשלה';

  @override
  String get claudeSignInDialogTitle => 'כניסה ל-Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'הריצו כל פקודה בטרמינל בשרת. היא פותחת דפדפן להשלמת הכניסה וכותבת את פרטי ההתחברות לתיקייה של אותו חשבון.';

  @override
  String get claudeSignInNoAccounts =>
      'אין חשבון מנוהל שמנותק. אם הסוכן הזה משתמש בכניסה של Claude Code עצמו, הריצו:';

  @override
  String get claudeSignInCommandUnavailable =>
      'השרת לא הצליח לספק פקודת כניסה לחשבון הזה.';

  @override
  String get claudeAccountSignedIn => 'מחובר';

  @override
  String get claudeSignInClosesItself => 'החלון ייסגר מעצמו לאחר השלמת הכניסה.';

  @override
  String get claudeSignInClosesItselfAll =>
      'החלון ייסגר מעצמו לאחר הכניסה לכל החשבונות.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'תוקף הכניסה ל-Claude Code פג';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'הריצה נעצרה כי אף חשבון Claude Code לא מחובר, או שההתחברות שלו כבר לא עובדת. היכנסו בהגדרות → שרת → ספקי מודלים, ואז נסו שוב את התור.';

  @override
  String get transcriptSignInExpiredTitle => 'תוקף הכניסה לספק פג';

  @override
  String get transcriptSignInExpiredBody =>
      'הריצה נעצרה כי פרטי ההתחברות של הספק כבר לא עובדים. חברו אותם מחדש בהגדרות → שרת → ספקי מודלים, ואז נסו שוב את התור.';

  @override
  String get helpMenuLabel => 'עזרה';

  @override
  String get helpWhatsNew => 'מה חדש';

  @override
  String get helpReportProblem => 'דיווח על בעיה';

  @override
  String get helpCreateGitHubIssue => 'יצירת issue ב-GitHub';

  @override
  String get changelogInstalled => 'מותקנת';

  @override
  String get changelogGroupNew => 'חדש';

  @override
  String get changelogGroupImproved => 'שיפורים';

  @override
  String get changelogGroupFixed => 'תיקונים';

  @override
  String get changelogLoadFailed => 'לא ניתן לטעון את הערות הגרסה.';

  @override
  String get changelogOpenWebsite => 'פתיחה באתר';

  @override
  String get connectWelcomeTitle => 'ברוכים הבאים ל-Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'הפעילו אותו כאן, או התחברו לשרת שכבר יש לכם.';

  @override
  String get connectWelcomeSubtitleWeb => 'התחברו לשרת שלכם כדי להתחיל.';

  @override
  String get connectToServer => 'התחברות לשרת';

  @override
  String get connectToServerIntro => 'הזינו כתובת של שרת Control Center.';

  @override
  String get connectUsePairingKey => 'שימוש במפתח צימוד';

  @override
  String get connectPasteLink => 'הדבקת קישור צימוד';

  @override
  String get connectPasteLinkIntro =>
      'הדביקו את קישור ההזמנה או הצימוד שקיבלתם.';

  @override
  String get connectPasteLinkLabel => 'קישור הזמנה או צימוד';

  @override
  String get connectPasteLinkInvalid =>
      'זה לא קישור הזמנה או צימוד של Control Center. העתיקו את הקישור המלא ונסו שוב.';

  @override
  String get connectPasteLinkTarget => 'יתחבר אל';

  @override
  String get focusModeEnd => 'סיום סשן ריכוז';

  @override
  String focusModeRemaining(int minutes) {
    return 'נותרו $minutes דק׳';
  }

  @override
  String get demoUnavailableEnvironments =>
      'סביבות מריצות תהליכים אמיתיים במארח, ולכן בהדגמה אין סביבות.';

  @override
  String get environmentChecksFailing => 'חלק מהבדיקות נכשלות בשרת';

  @override
  String get environmentCopied => 'הועתק';

  @override
  String get environmentCopyCommand => 'העתקת פקודה';

  @override
  String get environmentCopyUrl => 'העתקת כתובת URL';

  @override
  String get environmentDefinition => 'הגדרה';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הגדרות',
      one: 'הגדרה אחת',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'השמדה';

  @override
  String environmentDestroyBody(String name) {
    return '$name והנתונים שלו יוסרו. התחלה תיצור חדש.';
  }

  @override
  String get environmentDestroyTitle => 'להשמיד את הסביבה הזו?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'הרצה בשירות';

  @override
  String environmentExitCode(int code) {
    return 'קוד יציאה $code';
  }

  @override
  String get environmentInputNeeded => 'צריך להגדיר את זה בשרת';

  @override
  String get environmentKindApp => 'אפליקציה';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'תהליך';

  @override
  String get environmentKindTask => 'משימה';

  @override
  String get environmentLaunch => 'הפעלת האפליקציה';

  @override
  String get environmentLogsGone => 'היומנים האלה כבר לא זמינים.';

  @override
  String environmentLogsTab(String name) {
    return 'יומנים: $name';
  }

  @override
  String get environmentLogsWaiting => 'ממתין לפלט';

  @override
  String get environmentMoreActions => 'פעולות נוספות לסביבה';

  @override
  String get environmentNeedsRecreate =>
      'שינוי מחייב יצירה מחדש של הסביבה הזו.';

  @override
  String get environmentNoStack =>
      'מריץ רק משימות worktree, כך שאין מה להתחיל.';

  @override
  String get environmentOnTheServer => 'בשרת';

  @override
  String get environmentOpenInBrowserVm => 'פתיחה ב-Browser (VM)';

  @override
  String get environmentOpenViewer => 'פתיחת מציג';

  @override
  String get environmentPlacementRig => 'ב-VM';

  @override
  String get environmentPreviewTab => 'סביבה';

  @override
  String get environmentRebuildRelaunch => 'בנייה והפעלה מחדש';

  @override
  String get environmentRecreate => 'יצירה מחדש';

  @override
  String environmentRecreateBody(String name) {
    return '$name יושמד ויופעל שוב עם אותן אפשרויות. הנתונים שלו יאבדו.';
  }

  @override
  String get environmentRecreateTitle => 'ליצור מחדש את הסביבה הזו?';

  @override
  String environmentResetBody(String name) {
    return '$name חוזר למצב הבסיס. נתונים שנוצרו מאז יאבדו.';
  }

  @override
  String get environmentResetData => 'איפוס נתונים';

  @override
  String get environmentResetTitle => 'לאפס נתונים?';

  @override
  String get environmentRestart => 'הפעלה מחדש';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הפעלות מחדש',
      one: 'הפעלה מחדש אחת',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'הרצה';

  @override
  String get environmentRunInTerminal => 'הרצה במסוף';

  @override
  String get environmentSectionTitle => 'סביבה';

  @override
  String get environmentService => 'שירות';

  @override
  String environmentServiceActions(String name) {
    return 'פעולות עבור $name';
  }

  @override
  String get environmentStartTitle => 'התחלת סביבה';

  @override
  String get environmentStateCrashed => 'קרס';

  @override
  String get environmentStatusDegraded => 'מוגבל';

  @override
  String get environmentStatusDestroying => 'בהשמדה';

  @override
  String get environmentStatusGone => 'נעלם';

  @override
  String get environmentStatusStopping => 'בעצירה';

  @override
  String environmentStopDataLoss(String name) {
    return 'עצירת $name מאבדת את הנתונים שלו, והתחלה לא תחזיר אותם.';
  }

  @override
  String get environmentStopLoseData => 'עצירה ואובדן נתונים';

  @override
  String get environmentStopTitle => 'לעצור את הסביבה הזו?';

  @override
  String get environmentTaskNeverRun => 'עדיין לא הורץ';

  @override
  String get environmentsAddCheck => 'הוספת בדיקה';

  @override
  String get environmentsAddOption => 'הוספת אפשרות';

  @override
  String get environmentsAddRole => 'הוספת תפקיד';

  @override
  String get environmentsAdminOnly =>
      'רק מנהלי סביבת העבודה יכולים לשנות הגדרות.';

  @override
  String get environmentsAfter => 'המתנה לרכיבים האלה';

  @override
  String get environmentsAnchor => 'עוגן';

  @override
  String get environmentsAutoCreate => 'התחלה אוטומטית';

  @override
  String get environmentsAutoCreateAll => 'בכל מרחב מתאים';

  @override
  String get environmentsAutoCreateOff => 'אף פעם';

  @override
  String get environmentsAutoCreatePrs => 'במרחבי pull request';

  @override
  String get environmentsBlank => 'הגדרה ריקה';

  @override
  String get environmentsCheckFix => 'פקודת תיקון';

  @override
  String get environmentsCheckHint => 'רמז';

  @override
  String get environmentsCommandHelp =>
      'ארגומנטים מופרדים ברווחים. ארגומנט שמכיל רווח יש להקיף במירכאות.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count רכיבים',
      one: 'רכיב אחד',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'בניית תמונות בעת ההתחלה';

  @override
  String get environmentsComposeFile => 'קובץ compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'לא ניתן לקרוא קובץ compose. עדיין אפשר להזין שמות שירותים בתצוגת JSON.';

  @override
  String get environmentsComposeServices => 'שירותים';

  @override
  String get environmentsComposeServicesHint =>
      'השאירו את כל השירותים לא מסומנים כדי להריץ את כולם.';

  @override
  String get environmentsConditionalArgs =>
      'לפקודה הזו יש ארגומנטים מותנים. ערכו אותה בתצוגת JSON.';

  @override
  String get environmentsCwdPath => 'נתיב עבודה';

  @override
  String get environmentsCwdRole => 'תפקיד עבודה';

  @override
  String get environmentsDeleteBody =>
      'מרחבים לא יוכלו עוד להתחיל אותה. סביבות פעילות ימשיכו לרוץ עד שייעצרו.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'למחוק את $name?';
  }

  @override
  String get environmentsDescription =>
      'מה כל מרחב יכול להתחיל, ואילו משימות ה-worktree שלו מריץ.';

  @override
  String get environmentsDraftFromRepo => 'טיוטה ממאגר';

  @override
  String get environmentsEmpty => 'עדיין אין הגדרות';

  @override
  String get environmentsEnabledWhen => 'מופעל כאשר';

  @override
  String get environmentsEndpointRole => 'תפקיד נקודת הקצה';

  @override
  String get environmentsFollowPrHead => 'מעקב אחר ה-head של ה-pull request';

  @override
  String get environmentsForkApproval => 'כל התחלה דורשת מנהל';

  @override
  String get environmentsForkDeny => 'נדחה';

  @override
  String get environmentsForkPrs => 'Pull requests מ-fork';

  @override
  String get environmentsForkRig => 'הרצה ב-VM';

  @override
  String get environmentsIdleStop => 'עצירה אחרי דקות חוסר פעילות';

  @override
  String get environmentsIsolateHome => 'מתן תיקיית בית פרטית לאפליקציה';

  @override
  String get environmentsIssues => 'יש לתקן את אלה לפני השמירה';

  @override
  String environmentsJsonInvalid(String error) {
    return 'JSON לא תקין: $error';
  }

  @override
  String get environmentsKeepsData => 'שומר על הנתונים בעצירה';

  @override
  String get environmentsLinkConfirm => 'קישור ואישור';

  @override
  String get environmentsLinkFile => 'קישור קובץ ממאגר';

  @override
  String get environmentsLinkHelp =>
      'נקרא רק מענף ברירת המחדל, ורץ רק לאחר אישור.';

  @override
  String get environmentsLinkPath => 'נתיב';

  @override
  String get environmentsMaxRunning => 'רצות במקביל';

  @override
  String get environmentsNamingProject => 'פרויקט';

  @override
  String get environmentsNamingTemplate => 'תבנית שם';

  @override
  String get environmentsNew => 'הגדרה חדשה';

  @override
  String get environmentsNewDefinitionName => 'סביבה חדשה';

  @override
  String get environmentsNoChecks => 'להגדרה הזו אין בדיקות.';

  @override
  String get environmentsNoRuns => 'עדיין אין הרצות בדיקה';

  @override
  String get environmentsOnChange => 'נתיבים למעקב';

  @override
  String get environmentsOptionBool => 'כן או לא';

  @override
  String get environmentsOptionEnum => 'אחד מתוך';

  @override
  String get environmentsOptionMulti => 'כמה מתוך';

  @override
  String get environmentsOptionValues => 'ערכים';

  @override
  String get environmentsPlacement => 'מיקום';

  @override
  String get environmentsPlacementHost => 'במארח';

  @override
  String get environmentsPlacementRig => 'ב-VM';

  @override
  String get environmentsPrepareTask => 'משימת הכנה';

  @override
  String get environmentsPrimaryEndpoint => 'נקודת קצה ראשית';

  @override
  String get environmentsReadyHttp => 'מוכן כשכתובת ה-URL הזו עונה';

  @override
  String get environmentsRestartAlways => 'תמיד';

  @override
  String get environmentsRestartNever => 'אף פעם';

  @override
  String get environmentsRestartOn => 'הפעלה מחדש כשהנתיבים האלה משתנים';

  @override
  String get environmentsRestartOnFailure => 'בכישלון';

  @override
  String get environmentsRestartPolicy => 'הפעלה מחדש';

  @override
  String get environmentsRigTtl => 'אורך חיי ה-VM בשעות';

  @override
  String get environmentsRunChecks => 'הרצה חוזרת';

  @override
  String get environmentsRunTest => 'הרצת בדיקה';

  @override
  String get environmentsSaved => 'ההגדרה נשמרה';

  @override
  String get environmentsSectionComponents => 'רכיבים';

  @override
  String get environmentsSectionOptions => 'אפשרויות התחלה';

  @override
  String get environmentsSectionSeedFiles => 'קובצי בסיס';

  @override
  String get environmentsSectionVariables => 'משתנים';

  @override
  String get environmentsSeedHelp =>
      'נתיב אחד בכל שורה, מועתק מה-checkout הרשום. Pull requests מ-fork לעולם לא מקבלים אותם.';

  @override
  String get environmentsShellHelp =>
      'מצייני מיקום לא מורחבים כאן. קראו במקום זאת את משתני CC_ENV_*.';

  @override
  String get environmentsSourceApprove => 'אישור הגרסה הזו';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path תואם לגרסה המאושרת.';
  }

  @override
  String get environmentsSourceNotice =>
      'הגרסה המאושרת ממשיכה לרוץ עד שתאשרו את זו.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'מקור';

  @override
  String get environmentsTestHelp =>
      'מריץ סביבה חד-פעמית מקצה לקצה: בדיקה, התחלה, המתנה למוכנות, השמדה.';

  @override
  String get environmentsTestSaveFirst => 'יש לשמור קודם את ההגדרה.';

  @override
  String get environmentsTimeoutSeconds => 'זמן קצוב בשניות';

  @override
  String get environmentsTitle => 'סביבות';

  @override
  String get environmentsTriggerArchive => 'לפני מחיקת ה-worktree';

  @override
  String get environmentsTriggerChange => 'כשנתיבים במעקב משתנים';

  @override
  String get environmentsTriggerCreate => 'פעם אחת לכל סביבה';

  @override
  String get environmentsTriggerManual => 'לפי בקשה';

  @override
  String get environmentsTriggerProvision => 'כשה-worktree נוצר';

  @override
  String get environmentsTriggerStart => 'בכל התחלה';

  @override
  String get environmentsTriggers => 'מתי רץ';

  @override
  String get environmentsUnreadable => 'הלקוח הזה לא יכול לקרוא את ההגדרה הזו.';

  @override
  String get environmentsUpdateAvailable => 'יש עדכון זמין';

  @override
  String get environmentsUseShell => 'שימוש בפקודת מעטפת';

  @override
  String get environmentsUseSourceWarning =>
      'הכלי ירוץ אז על ה-checkout שלכם. התייחסו אליו כאל קריאה בלבד.';

  @override
  String get environmentsWhenMissing => 'כשחסר במרחב';

  @override
  String get environmentsWhenMissingAdd => 'הוספה למרחב';

  @override
  String get environmentsWhenMissingSkip => 'דילוג';

  @override
  String get environmentsWhenMissingSource => 'שימוש ב-checkout הרשום';

  @override
  String get environmentsUnsupported => 'השרת הזה לא תומך בסביבות.';

  @override
  String get environmentViewerUnavailable =>
      'אין מציג: השרת לא יכול ללכוד את החלון הזה. אפשרו הקלטת מסך ל-Control Center בשרת.';

  @override
  String get environmentHealthHealthy => 'תקין';

  @override
  String get environmentHealthUnhealthy => 'לא תקין';

  @override
  String get environmentTerminalStale =>
      'המסוף הזה נפתח לפני שהסביבה התחילה, ולכן חסרים בו המשתנים שלה.';

  @override
  String get environmentTerminalFresh => 'פתיחת מסוף חדש';

  @override
  String get environmentsShellStays =>
      'סקריפט רב-שורתי נשאר פקודת מעטפת: השורות הן המבנה שלו.';

  @override
  String get environmentsOverrides => 'דריסות של סביבת העבודה';

  @override
  String get environmentsOverridesHelp =>
      'ההגדרות של הקובץ עצמו לקריאה בלבד כאן. שייכו את התפקידים שלו למאגרים של סביבת העבודה הזו, או דרסו כל שדה כ-JSON.';

  @override
  String get environmentsReposHelp =>
      'המאגרים שהסביבה הזו משתמשת בהם, כל אחד משויך לתפקיד.';

  @override
  String get environmentsComponentsHelp => 'מה הסביבה מריצה, לפי סדר ההתחלה.';

  @override
  String get environmentsOptionsHelp => 'אפשרויות שמוצעות כשמתחילים את הסביבה.';

  @override
  String get environmentsVariablesHelp =>
      'מוגדרים במשימות, תהליכים, אפליקציות ומסופי מרחב.';

  @override
  String get environmentsChecksHelp => 'מה המארח צריך כדי שהסביבה הזו תרוץ.';

  @override
  String get environmentsIdleStopHelp => 'הערך 0 לעולם לא עוצר אותה.';

  @override
  String get environmentsAnchorHelp =>
      'מרחב שמחזיק את המאגר הזה יכול להתחיל את הסביבה.';

  @override
  String get environmentsRequiredHelp => 'הסביבה לא יכולה לרוץ בלעדיו.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'סנכרון ורענון כשה-head של ה-pull request זז.';

  @override
  String get environmentsRecordNeedsFix => 'דורש תיקון';

  @override
  String get environmentsCheckFile => 'קובץ';

  @override
  String get environmentsDiscardBody => 'העריכות שלכם בהגדרה הזו יאבדו.';

  @override
  String get environmentsWorktreeRuns => 'הרצות של משימות worktree';

  @override
  String get environmentsNoWorktreeRuns => 'עדיין לא הורצה אף משימת worktree.';

  @override
  String get environmentsLinkRoles => 'תפקידים בקובץ הזה';

  @override
  String get environmentsLinkNoFile =>
      'לא ניתן לקרוא את הקובץ מהמאגר. אפשר לשייך תפקידים אחרי הקישור.';

  @override
  String get guardrailClassHostExecution => 'הרצת פקודות במארח';

  @override
  String get guardrailClassControlPlaneWrite => 'שינוי מרחבים, שיחות והרצות';

  @override
  String get guardrailClassControlPlaneDelete => 'מחיקת מרחבים, צינורות והרצות';

  @override
  String get guardrailClassAutomationChange =>
      'שינוי צינורות, טריגרים ותזמונים';

  @override
  String get guardrailClassRunStart => 'הפעלת הרצות במרחבים ובצינורות אחרים';

  @override
  String get guardrailAlwaysAsks => 'תמיד שואל אדם';

  @override
  String get environmentUrls => 'כתובות URL';

  @override
  String get environmentScripts => 'סקריפטים';

  @override
  String get environmentNoneForSpace => 'אין סביבה למרחב הזה';

  @override
  String get environmentNoneForPr => 'אין סביבה לבקשת המשיכה הזו';

  @override
  String get environmentSetupBody =>
      'סביבה מריצה את השירותים, הסקריפטים וכתובות ה-URL של מאגר עבור מרחב אחד. הגדירו אותה פעם אחת וכל מרחב במאגר יוכל להפעיל אותה.';

  @override
  String get environmentSetUp => 'הגדרת סביבה';

  @override
  String get environmentEditDefinition => 'עריכת ההגדרה';

  @override
  String get environmentOpenPanel => 'פתיחת הסביבה';

  @override
  String get environmentStatusBlocked => 'נדרשת פעולה';

  @override
  String get environmentStateInTerminal => 'במסוף';

  @override
  String get environmentWaitingInTerminal => 'ממתין לך במסוף';

  @override
  String get environmentOpenTerminal => 'פתיחת מסוף';

  @override
  String get environmentSignInNeeded => 'נדרשת התחברות';

  @override
  String get environmentDependencyNeeded => 'משהו שנדרש לכך אינו זמין';

  @override
  String get environmentStartTerminalDone => 'בוצע כאן. הסביבה עדיין מתחילה';

  @override
  String get environmentContinueInTerminal => 'המשך במסוף';

  @override
  String get environmentStartTerminalHint =>
      'הכלי זקוק לך במסוף בשביל סיסמה או שאלה. ההפעלה תמשיך כשזה יסתיים.';

  @override
  String get environmentStartTerminalReason =>
      'המסוף הזה נפתח כי ההפעלה זקוקה לך';

  @override
  String get environmentStartTerminalTab => 'הגדרת סביבה';

  @override
  String get environmentsNothingRunning => 'שום דבר לא פועל מההגדרה הזו.';

  @override
  String get searchPoliciesHint => 'חיפוש מדיניות...';

  @override
  String get noPoliciesMatch => 'אין מדיניות שתואמת לחיפוש';

  @override
  String get memoryPolicyActive => 'פעילה';

  @override
  String get memoryFactType => 'סוג';

  @override
  String get memoryTimesRecalled => 'מספר שליפות';

  @override
  String get memorySourceFacts => 'עובדות מקור';

  @override
  String get spaceSetupLogs => 'יומני הכנה';

  @override
  String get claudeCompactionTitle => 'דחיסה';

  @override
  String get claudeCompactionDescription =>
      'כיצד Claude Code שומר שיחות ארוכות בתוך חלון ההקשר שלו.';

  @override
  String get claudeAutoCompactLabel => 'דחיסה אוטומטית אחרי';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'טוקנים, מ-$min עד $max. השאירו ריק כדי להשתמש בברירת המחדל של Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'הזינו מספר מ-$min עד $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'דחיסת שיחות לא פעילות';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'דוחס שיחה שמעל $threshold טוקנים רגע לפני שמטמון ההנחיות שלה פג, כך שהחזרה אליה עולה פחות. כל דחיסה צורכת מהתוכנית שלכם.';
  }

  @override
  String get claudeCompactionSaveFailed => 'לא ניתן לשמור את ההגדרה הזו.';

  @override
  String get navDesktopApp => 'אפליקציית שולחן עבודה';

  @override
  String get desktopAppSettingsSubtitle =>
      'סמל המגש, סגירת החלון ופתיחה בעת ההתחברות.';

  @override
  String get desktopSectionMenuBar => 'שורת התפריטים';

  @override
  String get desktopSectionTray => 'מגש המערכת';

  @override
  String get desktopTrayTitleMac => 'הצגה בשורת התפריטים';

  @override
  String get desktopTrayTitle => 'הצגה במגש המערכת';

  @override
  String get desktopTraySubtitle =>
      'הסטטוס, מה שממתין לכם, המרחבים שלכם והשימוש במסלול, במרחק לחיצה אחת.';

  @override
  String get desktopTrayMissingTitle => 'לא נמצא מגש מערכת';

  @override
  String get desktopTrayMissingBody =>
      'סביבת שולחן העבודה הזו לא מציגה סמלי מגש. ב-GNOME, התקינו את ההרחבה AppIndicator ואז הפעילו מחדש את Control Center.';

  @override
  String get desktopSectionClosing => 'סגירת החלון';

  @override
  String get desktopCloseTitle => 'בסגירת החלון';

  @override
  String get desktopCloseKeepRunning => 'השאר פועל';

  @override
  String get desktopCloseQuit => 'יציאה';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'הסוכנים וההתראות ממשיכים לפעול. אפשר לפתוח שוב את החלון מה-Dock או משורת התפריטים.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'הסוכנים וההתראות ממשיכים לפעול. אפשר לפתוח שוב את החלון מסמל המגש.';

  @override
  String get desktopCloseQuitSubtitle =>
      'סגירת החלון סוגרת את Control Center. ההתראות ייפסקו עד שתפתחו אותו שוב.';

  @override
  String get desktopCloseNeedsTray =>
      'הפעילו את סמל המגש כדי ש-Control Center ימשיך לפעול גם כשהחלון סגור.';

  @override
  String get desktopSectionDictation => 'הכתבה בכל מקום';

  @override
  String get desktopDictationShortcutTitle => 'קיצור דרך';

  @override
  String get desktopDictationShortcutSubtitle =>
      'לחיצה עליו בכל אפליקציה מתחילה הכתבה, ולחיצה נוספת מוסיפה את הטקסט במקום שבו נמצא הסמן.';

  @override
  String get desktopDictationRecord => 'הקלטת קיצור דרך';

  @override
  String get desktopDictationRecording => 'לחץ על קיצור דרך…';

  @override
  String get desktopDictationClear => 'הסרת קיצור הדרך';

  @override
  String get desktopDictationInvalid =>
      'שלבו מקש שינוי עם אות, ספרה או מקש הרווח, או השתמשו במקש פונקציה.';

  @override
  String get desktopDictationReserved =>
      'המערכת או רוב האפליקציות כבר משתמשות בשילוב הזה. בחרו שילוב אחר.';

  @override
  String get desktopDictationUnsupported =>
      'מערכת זו אינה מאפשרת לאפליקציות להחזיק קיצור דרך כשאפליקציה אחרת נמצאת בחזית.';

  @override
  String get desktopDictationPermissionTitle =>
      'לאפשר ל-Control Center להקליד באפליקציות אחרות';

  @override
  String get desktopDictationPermissionBody =>
      'macOS מבקשת הרשאת נגישות לפני שאפליקציה אחת תוכל להקליד באפליקציה אחרת. בלעדיה, הטקסט המוכתב יועתק, ותצטרכו להדביק אותו בעצמכם.';

  @override
  String get desktopDictationPermissionAction => 'בקשת הרשאה';

  @override
  String get desktopDictationCopyOnly =>
      'במערכת זו, הטקסט המוכתב מועתק ללוח כדי שתוכלו להדביק אותו.';

  @override
  String get dictationHudInserted => 'הוכנס';

  @override
  String get dictationHudCopied => 'הועתק. הדבק אותו במקום שבו צריך.';

  @override
  String get dictationHudNothingHeard => 'לא נשמע כלום';

  @override
  String get dictationHudCancel => 'ביטול הכתבה';

  @override
  String get dictationHudStop => 'עצירה והוספה';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut כבר בשימוש על ידי אפליקציה אחרת או על ידי המערכת. הקליטו קיצור דרך אחר.';
  }

  @override
  String get desktopSectionLogin => 'הפעלה';

  @override
  String get desktopLoginTitle => 'פתיחה בעת ההתחברות';

  @override
  String get desktopLoginSubtitle =>
      'Control Center יופעל כשתתחברו, כך שההתראות יגיעו כבר מההתחלה.';

  @override
  String get desktopLoginUnsupported =>
      'המערכת הזו לא תומכת בפתיחת אפליקציות בעת ההתחברות.';

  @override
  String get desktopLoginNeedsApproval =>
      'אשרו את Control Center בפריטי ההתחברות כדי לסיים את ההפעלה.';

  @override
  String get desktopLoginOpenLoginItems => 'פתיחת פריטי התחברות';

  @override
  String get desktopLoginRefused =>
      'המערכת לא קיבלה את השינוי. ייתכן שמנהל המערכת שלכם מנהל את ההגדרה הזו.';

  @override
  String get desktopLoginStartHiddenTitle => 'הפעלה ברקע';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'נפתח ללא חלון בעת ההתחברות. אפשר למצוא אותו ב-Dock או בשורת התפריטים.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'נפתח ללא חלון בעת ההתחברות. אפשר למצוא אותו במגש המערכת.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'נדרש סמל מגש, כדי שתהיה דרך לפתוח את החלון.';

  @override
  String get closeToTrayPromptTitle => 'להשאיר את Control Center פועל?';

  @override
  String get closeToTrayPromptBody =>
      'כשהחלון סגור, הסוכנים ממשיכים לעבוד וההתראות ממשיכות להגיע. אפשר לפתוח אותו שוב מסמל המגש. ניתן לשנות זאת בהגדרות ← אפליקציית שולחן עבודה.';

  @override
  String get closeToTrayPromptQuit => 'יציאה';

  @override
  String get closeToTrayPromptKeepRunning => 'השאר פועל';

  @override
  String get trayStatusOffline => 'מנותק';

  @override
  String get trayStatusReconnecting => 'מתחבר מחדש…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ממתינים לכם',
      many: '$count ממתינים לכם',
      two: '$count ממתינים לכם',
      one: '1 ממתין לכם',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פועלים',
      many: '$count פועלים',
      two: '$count פועלים',
      one: '1 פועל',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'הכול שקט';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שאלות',
      many: '$count שאלות',
      two: 'שתי שאלות',
      one: 'שאלה אחת',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אישורים ממתינים',
      many: '$count אישורים ממתינים',
      two: 'שני אישורים ממתינים',
      one: 'אישור אחד ממתין',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'פתיחת Control Center';

  @override
  String get trayMenuSettings => 'הגדרות…';

  @override
  String get trayMenuQuit => 'יציאה מ-Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'פתחו את Control Center כדי לבחור סביבת עבודה.';

  @override
  String get trayPanelOpenApp => 'פתיחת Control Center';

  @override
  String get trayPanelSettings => 'הגדרות אפליקציית שולחן העבודה';

  @override
  String get trayPanelNeedsYou => 'ממתין לכם';

  @override
  String get trayPanelApprovals => 'אישורים';

  @override
  String get trayPanelSpaces => 'מרחבים';

  @override
  String get trayPanelNoSpaces => 'אין עדיין מרחבים.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כל $count המרחבים',
      many: 'כל $count המרחבים',
      two: 'שני המרחבים',
      one: 'כל המרחבים',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'שימוש';

  @override
  String get trayPanelSwitchWorkspace => 'החלפת סביבת עבודה';

  @override
  String signInToProvider(String provider) {
    return 'כניסה ל-$provider';
  }

  @override
  String get linearConnectAutomation => 'חיבור Linear לאוטומציה';

  @override
  String signInOpeningBrowser(String provider) {
    return 'פותח את $provider בדפדפן…';
  }

  @override
  String get signInFailedTitle => 'הכניסה לא הושלמה';

  @override
  String get signInReopenPage => 'פתיחת דף הכניסה שוב';

  @override
  String get signInCodePrompt => 'אשרו בדפדפן, ואז הזינו את הקוד שהוא מציג.';

  @override
  String get signInCodeMalformed =>
      'זה לא נראה כמו קוד כניסה. קודים כוללים 8 אותיות וספרות.';

  @override
  String get signInCodeDeepLinkHint =>
      'אם הדפדפן מציע לפתוח את Control Center, אשרו זאת ולא תצטרכו להקליד את הקוד.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'נכנסתם ל-$provider בתור $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'נכנסתם ל-$provider';
  }

  @override
  String get signInErrorExpired => 'תוקף הכניסה הזו פג. התחילו מחדש.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'הכניסה ל-$provider בוטלה או נדחתה.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider העניק פחות הרשאות ממה ש-Control Center צריך. היכנסו שוב ואשרו את כל ההרשאות.';
  }

  @override
  String get signInErrorInvalidCode =>
      'הקוד הזה לא תואם לכניסה הזו. בדקו אותו ונסו שוב.';

  @override
  String get signInErrorTooManyCodes =>
      'יותר מדי קודים שגויים. התחילו את ההתחברות מחדש.';

  @override
  String get signInErrorStaleRequest =>
      'הכניסה הזו כבר לא פתוחה: היא בוטלה, נוצלה או הוחלפה. התחילו אותה מחדש.';

  @override
  String get signInErrorInvalidRequest =>
      'השרת לא הצליח לקרוא את בקשת ההתחברות הזו. התחילו אותה מחדש.';

  @override
  String get signInErrorRateLimited =>
      'יותר מדי בקשות כרגע. המתינו רגע ונסו שוב.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider אישר את ההתחברות, אבל השרת לא הצליח לשמור אותה. נסו שוב.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider לא מגיב כרגע. נסו שוב בעוד כמה דקות.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider קיבל את הכניסה, אבל השרת לא הצליח להשלים אותה. נסו שוב.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'אפליקציית $provider של השרת הזה מוגדרת בצורה שגויה. בקשו מבעל השרת לבדוק את הגדרות ← שרת ← כניסה מאוחדת.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'תוקף הכניסה שלכם ל-$provider פג. היכנסו שוב כדי להמשיך לעבוד בשמכם.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'אפליקציית $provider לא מותקנת במקום שבו היא נדרשת. התקינו אותה ונסו שוב.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'סביבת העבודה הזו ב-Slack כבר מחוברת לשרת Control Center אחר.';

  @override
  String get signInErrorNotAdmin =>
      'רק מנהל או בעלים של סביבת העבודה ב־Slack יכולים לחבר אותה ל־Control Center בפעם הראשונה. בקשו מאחד מהם להוסיף את האפליקציה.';

  @override
  String signInErrorSuspended(String provider) {
    return 'אפליקציית $provider מושעית. בטלו את ההשעיה ב-$provider ונסו שוב.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect חסם את השרת הזה. פנו למי שמפעיל את שרת ה-Connect שלכם.';

  @override
  String get signInErrorUnknown =>
      'הכניסה נכשלה מסיבה שהשרת לא דיווח עליה. נסו שוב.';

  @override
  String get signInPhishingTitle => 'הכניסה לא התחילה כאן';

  @override
  String get signInPhishingBody =>
      'הכניסה הזו לא התחילה מהאפליקציה הזו. אם מישהו שלח לכם את הקישור הזה, אל תמשיכו.';

  @override
  String get signInPhishingDetail =>
      'שום דבר לא נשלח. השלמת כניסה שמישהו אחר התחיל הייתה מחברת את החשבון שלכם לשרת שלו.';

  @override
  String signInRequiredTitle(String provider) {
    return 'נדרשת כניסה ל-$provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'הפעולה הזו רצה בשמכם ב-$provider, ואתם לא מחוברים. היכנסו ונסו שוב.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'אתם לא מחוברים ל-$provider. כל מה שאתם עושים כאן רץ בשמכם, אז היכנסו קודם.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'הכניסה ל-$provider עדיין לא הוגדרה בשרת הזה.';
  }

  @override
  String get githubInstallations => 'התקנות של אפליקציית GitHub';

  @override
  String get githubInstallationsDescription =>
      'היכן אפליקציית GitHub מותקנת, מבין החשבונות שאליהם שייכים המאגרים של סביבת העבודה הזו.';

  @override
  String get githubInstallationsEmpty =>
      'אפליקציית GitHub אינה מותקנת באף חשבון שאליו שייכים המאגרים של סביבת העבודה הזו.';

  @override
  String get githubInstallApp => 'התקנת אפליקציית GitHub';

  @override
  String get githubInstallationSuspended => 'מושעית';

  @override
  String get linearAutomationTitle => 'אוטומציה של Linear';

  @override
  String get linearAutomationHint =>
      'מאפשר לסוכנים ולצינורות של סביבת העבודה הזו לפעול ב-Linear כאפליקציה ולא כאדם. מנהלי סביבת העבודה מחברים אותה.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'מחובר ל-$account';
  }

  @override
  String get connectModeHosted => 'שימוש באפליקציות של Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'הכניסות עוברות דרך Control Center Connect. ‏Connect חותם כל כניסה כך שרק השרת הזה יכול לפתוח אותה, מנפיק אסימוני GitHub המוגבלים למאגר אחד, לא מחזיק אף מפתח מאגר ולעולם לא מקבל את קוד המקור שלכם.';

  @override
  String get connectModeOwn => 'שימוש באפליקציות שלי';

  @override
  String get connectModeOwnHint =>
      'רשמו בעצמכם אפליקציות GitHub, Google ו-Linear תחת הגדרות ← שרת ← כניסה מאוחדת, וחברו את אפליקציית ה-Slack של כל סביבת עבודה תחת סביבת עבודה ← אינטגרציות, שם סביבת עבודה יכולה גם לבחור אפליקציות משלה או Connect. «יצירת אפליקציית GitHub שלי» מגדירה את GitHub בשלב אחד.';

  @override
  String get connectModeCustom => 'שימוש בשרת Connect מותאם';

  @override
  String get connectModeCustomHint =>
      'הארגון שלכם מפעיל שרת Connect משלו. הכניסות עוברות לשם במקום לשרת של Control Center.';

  @override
  String get connectModeUnset => 'עדיין לא הוגדר';

  @override
  String get connectCustomUrlLabel => 'כתובת URL של שרת Connect';

  @override
  String get connectCustomUrlInvalid =>
      'הזינו כתובת HTTPS, למשל https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      '⁨HTTP⁩ רגיל מגיע רק ל־Connect במחשב הזה. השתמשו ב־⁨HTTPS⁩ לכל דבר ברשת.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'האפליקציות המתארחות של Control Center עדיין לא זמינות בגרסה הזו. השתמשו באפליקציות שלכם או בשרת Connect מותאם.';

  @override
  String get connectErrorSignature =>
      'התצורה של Connect נכשלה בבדיקת החתימה. הכניסות דרך Connect מושהות עד שהיא תאומת שוב.';

  @override
  String get connectErrorRollback =>
      'Connect סיפק תצורה ישנה יותר ממה שהשרת הזה כבר ראה, ולכן היא נדחתה. הכניסות דרך Connect מושהות.';

  @override
  String get connectErrorUnreachable =>
      'השרת הזה לא מצליח להגיע ל-Connect כרגע. כניסות שמשתמשות בו ייכשלו עד שהוא יחזור.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect חסם את מזהה ההתקנה של השרת הזה. פנו למי שמפעיל את שרת ה-Connect שלכם.';

  @override
  String get connectErrorPinsChanged => 'האפליקציות של Connect השתנו';

  @override
  String get connectErrorProtocol =>
      'Connect ענה בצורה שהשרת הזה לא מבין. עדכנו את השרת או בדקו את כתובת ה-URL של Connect.';

  @override
  String get connectErrorUnknown =>
      'Connect דיווח על בעיה בלי להסביר אותה. הריצו בדיקה כדי לנסות שוב.';

  @override
  String get connectPinsConfirmHint =>
      'שרת ה-Connect שלכם מציין עכשיו אפליקציות GitHub, ‏Google, ‏Linear או Slack שונות מאלה שהשרת הזה נעץ בשימוש הראשון. סמכו עליהן רק אם המפעיל שלו הודיע לכם מראש.';

  @override
  String get connectConfirmPins => 'לסמוך על האפליקציות החדשות';

  @override
  String get connectStale =>
      'התצורה שבשימוש ישנה מהצפוי. הריצו בדיקה כדי לרענן אותה.';

  @override
  String get connectLaneSourceOwn => 'אפליקציה משלכם';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'כבוי';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'באפליקציות של מי השרת הזה משתמש עבור GitHub, ‏Google Calendar, ‏Linear, ‏Slack וחיפוש GIF.';

  @override
  String get connectFactMode => 'אפליקציות כניסה';

  @override
  String get connectHealthDown => 'לא פועל';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL בסביבה של השרת הזה קובע את זה. שנו אותו שם והפעילו את השרת מחדש.';

  @override
  String get connectLanesTitle => 'היכן רצה כל כניסה';

  @override
  String get connectLanesDescription =>
      'לאפליקציה משלכם תמיד יש קדימות על פני Connect אצל הספק שלה.';

  @override
  String get connectServerGroup => 'השרת הזה';

  @override
  String get connectInstallId => 'מזהה התקנה';

  @override
  String get connectInstallIdHint =>
      'מזהה את השרת הזה מול Connect. מסרו אותו לבעלים של ארגון או למפעיל Connect שמבקש אותו.';

  @override
  String get connectInstallIdEmpty =>
      'מוקצה בפעם הראשונה שהשרת הזה משתמש ב-Connect.';

  @override
  String get connectTestOk => 'Connect פועל.';

  @override
  String get connectRotateKey => 'החלפת מפתח';

  @override
  String get connectRotateKeyTitle => 'להחליף את מפתח ה-Connect של השרת הזה?';

  @override
  String get connectRotateKeyBody =>
      'השרת הזה יקבל מפתח חדש ומזהה התקנה חדש, והמזהה הישן מבוטל ב־Connect: כניסות שנחתמו איתו, והמפתח הישן, מפסיקים לעבוד שם, ולכן כל מי שנכנס דרך Connect ייכנס שוב. אסימונים שכבר חולקו ממשיכים לעבוד עד שיפוגו. כניסות דרך האפליקציות שלכם אינן מושפעות. אם אי אפשר להגיע ל־Connect, שום דבר לא משתנה ואפשר לנסות שוב.';

  @override
  String get connectRotateKeyDone =>
      'המפתח הוחלף. כל מי שנכנס דרך Connect צריך להיכנס שוב.';

  @override
  String get connectCliLabel => 'מהטרמינל';

  @override
  String get onboardingStepSignIn => 'כניסה';

  @override
  String get onboardingStepTickets => 'כרטיסים';

  @override
  String get onboardingTicketsTitle => 'היכן נמצאים הכרטיסים שלכם?';

  @override
  String get onboardingTicketsSubtitle =>
      'שמרו את הכרטיסים ב-Control Center, או עבדו על אלה שכבר יש לצוות שלכם ב-Linear. עם Linear, התחברו כדי שמה שתעשו שם ייעשה בשמכם. אפשר לשנות זאת מאוחר יותר בהגדרות → סביבת עבודה → אינטגרציות.';

  @override
  String get onboardingConnectTitle => 'בחרו איך אנשים נכנסים';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center עובד עם GitHub, ‏Google Calendar, ‏Linear, ‏Slack וחיפוש GIF באמצעות אפליקציות הרשומות אצל כל ספק. בחרו של מי האפליקציות שהשרת הזה משתמש בהן. אפשר לשנות זאת מאוחר יותר ב-הגדרות ← שרת ← כניסה מאוחדת.';

  @override
  String get onboardingConnectOwnNext =>
      'צרו עכשיו אפליקציית GitHub לשרת הזה, או הוסיפו את האפליקציות שלכם מאוחר יותר ב-הגדרות ← שרת ← כניסה מאוחדת.';

  @override
  String get providerServiceApiKey => 'מפתח API של שירות';

  @override
  String get providerAppPartial => 'ההגדרה לא הושלמה';

  @override
  String providerAppMissingFields(String fields) {
    return 'עדיין חסר: $fields. עד שכל השדות יוגדרו, כניסות לספק הזה נדחות במקום לעבור דרך Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'מזהה הלקוח מכניס חברים. מפתח ה-API של השירות מאפשר לשרת הזה לקרוא ולכתוב ב-Linear בעצמו.';

  @override
  String get providerCallbackUrls => 'כתובות URL לקריאה חוזרת';

  @override
  String get providerCallbackUrlHint =>
      'רשמו אותה אצל הספק בדיוק כפי שהיא מוצגת.';

  @override
  String get providerAppCreateGitHubTitle => 'יצירת אפליקציית GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub רושם אפליקציה עם ההרשאות והקריאה החוזרת הנכונות, ואז מעביר את פרטי הגישה שלה לשרת הזה. אין מה להעתיק ידנית.';

  @override
  String get providerAppCreateGitHub => 'יצירת אפליקציית GitHub שלי';

  @override
  String get providerAppCreateGitHubOrg => 'ארגון (אופציונלי)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'השאירו ריק כדי ליצור את האפליקציה תחת חשבון GitHub שלכם. יצירתה תחת ארגון דורשת בעלים של אותו ארגון.';

  @override
  String get providerAppSignInReady => 'אנשים יכולים להיכנס.';

  @override
  String get chatLinkWaiting => 'ממתינים להודעה הישירה שלכם…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'האם זה חשבון ה-$provider שלכם?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'החשבון הזה שלח את הקוד שלכם לבוט. אשרו רק אם הוא שלכם: אחרי הקישור, מה שהוא שולח ב-$provider פועל בשמכם בסביבת העבודה הזו.';
  }

  @override
  String get chatLinkDecline => 'דחייה';

  @override
  String chatLinkDeclined(String provider) {
    return 'שום דבר לא קושר. קבלו קוד חדש אם אתם עדיין רוצים לקשר את חשבון ה-$provider שלכם.';
  }

  @override
  String get chatLinkNewCode => 'קבלת קוד חדש';

  @override
  String signInAddControlCenter(String provider) {
    return 'הוספת Control Center ל-$provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center נוסף ל-⁨$workspace⁩';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'מתקין את אפליקציית Control Center המשותפת בסביבת העבודה שלכם ב-$provider. אין אפליקציה ליצור ואין אסימון להדביק.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'הוספה ל-$provider';
  }

  @override
  String get chatSharedAppConnected =>
      'פועל על אפליקציית Control Center המשותפת, ולכן אין כאן אסימונים או הגדרות בוט לנהל.';

  @override
  String get chatTicketDraftsTitle => 'טיוטות כרטיסים מהצ׳אט';

  @override
  String get chatTicketDraftsDescription =>
      'טיוטה הופכת לכרטיס ב-backlog רק כשאתם יוצרים אותה כאן. טיוטות שנשארות נמחקות אחרי יום.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'מ-$provider';
  }

  @override
  String get chatTicketDraftCreate => 'יצירת כרטיס';

  @override
  String chatTicketDraftCreated(String key) {
    return '⁨$key⁩ נוצר';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'עדיין חסר: $fields. עד שכל השדות מוגדרים, הספק כבוי בסביבת עבודה זו. הוא אינו חוזר לאפליקציה של השרת הזה.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'החלפת האפליקציה מנתקת ממנה את כל החברים בסביבת העבודה. הם יתחברו שוב באמצעות החדשה.';

  @override
  String get workspaceProviderAppKlipyKey => 'מפתח אפליקציה';

  @override
  String get workspaceProviderAppKlipyHint =>
      'חיפוש GIF בסביבת העבודה הזו משתמש במפתח הזה.';

  @override
  String get settingsWorkspaceIntegrations => 'אינטגרציות';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'אחסון קוד, משימות, יומן, צ\'אט וחיפוש GIF בסביבת העבודה הזו, ואפליקציות ההתחברות שלהן.';

  @override
  String get workspaceConnectDescription =>
      'אילו אפליקציות סביבת העבודה הזו משתמשת בהן עבור GitHub, Google Calendar, Linear, Slack וחיפוש GIF. אלא אם מנהל יבחר אחרת, היא פועלת לפי השרת הזה.';

  @override
  String get workspaceConnectModeInherit => 'כמו בשרת הזה';

  @override
  String get workspaceConnectInheritHosted =>
      'השרת הזה משתמש באפליקציות של Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'השרת הזה משתמש בשרת Connect בכתובת $url.';
  }

  @override
  String get workspaceConnectInheritOwn => 'השרת הזה משתמש באפליקציות משלו.';

  @override
  String get workspaceConnectInheritUnset =>
      'בעל השרת עדיין לא בחר, לכן חלות האפליקציות של השרת עצמו.';

  @override
  String get workspaceConnectOwnHint =>
      'נעשה שימוש רק באפליקציות של סביבת העבודה הזו. הוסיפו כל אחת מהן למטה, ליד הספק שלה. ספק ללא אפליקציה כבוי כאן; האפליקציות של השרת הזה ו-Connect לא משמשות במקומה.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'HTTPS בלבד. כתובות ברשת פרטית או מקומית נדחות.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL בסביבת השרת הזה קובע לאן נשלחות הכניסות, ולכן סביבת העבודה הזו לא יכולה לבחור Connect משלה. היא יכולה לפעול לפי השרת הזה או להשתמש באפליקציות משלה.';

  @override
  String get workspaceConnectSwitchTitle =>
      'להחליף את אפליקציות הכניסה של סביבת העבודה הזו?';

  @override
  String get workspaceConnectSwitchBody =>
      'כל מי שבסביבת העבודה צריך להתחבר שוב אל GitHub, Linear ו-Google Calendar דרך האפליקציות החדשות. כניסות שנעשו דרך האפליקציות הנוכחיות יפסיקו לעבוד כאן.';

  @override
  String get workspaceConnectSwitchAction => 'החלפת אפליקציות';

  @override
  String get workspaceConnectLanesDescription =>
      'פועל לפי הבחירה למעלה. ספק לעולם לא חוזר לאפליקציה אחרת.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'אפליקציה של סביבת העבודה';

  @override
  String get workspaceConnectLaneServerOwn => 'אפליקציה של השרת';

  @override
  String get workspaceGitHubAppTitle => 'אפליקציית GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'האפליקציה הפרטית של סביבת העבודה הזו פועלת עבור המאגרים שלה ומאמתת את החברים. היא לעולם לא חוזרת לאפליקציה של השרת הזה או ל-Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'סביבת העבודה הזו משתמשת באפליקציית GitHub שמספקות אפליקציות הכניסה שלה. התקינו אותה בחשבונות שאליהם שייכים המאגרים שלכם.';

  @override
  String get workspaceGitHubAppActingTitle => 'פועל עבור סביבת העבודה הזו';

  @override
  String get workspaceGitHubAppActingDescription =>
      'הבוט של האפליקציה מגיב, סוקר ומבצע סקרים בבקשות המשיכה במאגרי סביבת העבודה הזו.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'אפליקציית $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'כניסות ובקשות של $provider בסביבת העבודה הזו משתמשות רק באפליקציה הזו.';
  }

  @override
  String get workspaceGifsTitle => 'GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'חיפוש GIF משתמש במפתח Klipy של סביבת העבודה הזו.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'חיפוש GIF משתמש במפתח Klipy של השרת הזה.';

  @override
  String get workspaceGifsSourceConnect =>
      'חיפוש GIF פועל דרך Control Center Connect.';

  @override
  String get workspaceGifsSourceOff => 'חיפוש GIF כבוי בסביבת העבודה הזו.';

  @override
  String openOnForge(String forge) {
    return 'פתיחה ב-$forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'מוצגים $count הקבצים הראשונים. $forge לא מציג את השאר.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'חברו שירות אחסון קוד כדי לטעון בקשות משיכה';

  @override
  String get connectForgeHint =>
      'חברו את GitHub, GitLab או Bitbucket תחת הגדרות ← אישי ← פרופיל';

  @override
  String get addForgeRepoPrompt =>
      'הוסיפו לפחות מאגר אחד ב-GitHub,‏ GitLab או Bitbucket כדי לראות בקשות משיכה';

  @override
  String get composePrNoForgeRepo => 'לא נבחר מאגר מתארח';

  @override
  String get composePrNoForgeRepoHint =>
      'בחרו סביבת עבודה עם מאגר ב-GitHub,‏ GitLab או Bitbucket כדי לפתוח בקשת משיכה.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'חברו את $forge כדי לפתוח בקשת משיכה במאגר הזה';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'תוקף הכניסה שלכם ל-$provider בתור $account פג. היכנסו שוב.';
  }

  @override
  String get connectionPaused =>
      'מושהה: שירות הכניסה של סביבת העבודה הזו השתנה';

  @override
  String connectionUnreachable(String provider) {
    return 'אין גישה ל-$provider כרגע. מנסים שוב.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'הכניסה שלכם נשמרת ותעבוד שוב כשהשירות יחזור. מנהל של סביבת העבודה יכול לבדוק את הגדרת הכניסה בשילובים.';

  @override
  String get signInErrorAttemptUnknown =>
      'השרת הופעל מחדש. התחילו את הכניסה מחדש.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'הכניסה עם $provider לא הוגדרה בסביבת העבודה הזו.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'הכניסה עם $provider הוגדרה באופן שגוי: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'סביבת העבודה הזו משתמשת באפליקציות משלה, אבל אין לה אפליקציה של $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'הגרסה הזו לא יכולה לאמת את Control Center Connect, ולכן הכניסה עם $provider כבויה.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'שירות הכניסה של סביבת העבודה הזו שינה את זהותו. מנהל צריך לאשר אותה.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'אין גישה לשירות הכניסה של סביבת העבודה הזו כרגע.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'הכתובת של שירות הכניסה של סביבת העבודה הזו חסרה או לא תקינה.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'מפעיל השרת קבע את שירות הכניסה, ולכן הבחירה של סביבת העבודה הזו לא חלה.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'שירות הכניסה של סביבת העבודה הזו לא מציע את $provider.';
  }

  @override
  String get signInOpenIntegrations => 'פתיחת השילובים';

  @override
  String get signInOpenServerSettings => 'פתיחת הגדרות הכניסה';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'הפעולה הזו רצה בשמכם ב-$provider, ולא הוספתם אסימון. הוסיפו אחד ונסו שוב.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'לנתק את $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'תצטרכו לחבר שוב את $provider כדי לעבוד על המאגרים שלו.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'הפעולה הזו מנתקת את $provider רק בסביבת העבודה הזו. סביבות עבודה אחרות שומרות על החיבור שלהן.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'הפעולה הזו מנתקת את $provider בכל סביבת עבודה שמשתפת את החיבור הזה.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider נותק מסביבת העבודה הזו';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider נותק מכל סביבות העבודה';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'התקינו את GitHub App ב-$owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'האוטומציה לא תגיע אל $repos עד שהאפליקציה תותקן שם.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'הוסיפו את $repos למאגרים של GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'האפליקציה מותקנת בחשבון הזה, אבל עדיין לא רואה את המאגרים האלה.';

  @override
  String get repoAccessChooseRepos => 'בחירת מאגרים';

  @override
  String get repoAccessSuspendedTitle => 'התקנת GitHub App הושעתה';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'האוטומציה עבור $repos מושהית עד שאחד מבעלי החשבון יחדש את ההתקנה ב-GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'האוטומציה מושהית';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'האדם האחראי על האוטומציה של סביבת העבודה הזו כבר לא רואה את $repos, ולכן שום דבר לא רץ שם בשמו.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'האדם האחראי על האוטומציה של סביבת העבודה הזו לא מחובר לפלטפורמת הקוד, ולכן האוטומציה עבור $repos ממתינה עד שיתחבר.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'לא ניתן היה לבדוק את הגישה אל $repos. מנסים שוב.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'בקשו מ-$admins לתקן את זה.';
  }

  @override
  String get repoAccessAskAnAdmin => 'בקשו ממנהל של סביבת העבודה לתקן את זה.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'היכנסו ל-$forge כדי לראות בקשות משיכה מעוד $count מאגרים',
      one: 'היכנסו ל-$forge כדי לראות בקשות משיכה ממאגר נוסף אחד',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מאגרים מוסתרים כי החשבון שלכם ב-$forge לא רואה אותם',
      one: 'מאגר אחד מוסתר כי החשבון שלכם ב-$forge לא רואה אותו',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מאגרים מוסתרים כי אין לכם גישה אליהם בסביבת העבודה הזו',
      one: 'מאגר אחד מוסתר כי אין לכם גישה אליו בסביבת העבודה הזו',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בודקים את הגישה שלכם לעוד $count מאגרים…',
      one: 'בודקים את הגישה שלכם למאגר נוסף אחד…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'מקושר, אבל האוטומציה עדיין לא מגיעה לכל מקום';

  @override
  String get githubInstallOnAnotherOrganization => 'התקנה בארגון נוסף';

  @override
  String get forgeTokenEmailLabel => 'האימייל של חשבון Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'הזינו את כתובת האימייל של חשבון Atlassian שלכם.';

  @override
  String get forgeTokenApiTokenLabel => 'אסימון API';

  @override
  String get forgeTokenBitbucketHint =>
      'אסימוני API של Bitbucket עובדים יחד עם האימייל של חשבון Atlassian שיצר אותם.';

  @override
  String get automationTokensTitle => 'אסימוני אוטומציה';

  @override
  String get automationTokensRepoHint =>
      'עבודת רקע ב-GitLab וב-Bitbucket, כמו עדכוני בקשות משיכה, תגובות סקירת AI ובקשות מיזוג שאיש לא ביקש, משתמשת באסימון גישה של בוט, אף פעם לא של אדם. האסימון של המאגר עצמו גובר על זה של סביבת העבודה.';

  @override
  String get automationTokensWorkspaceHint =>
      'משמש לכל מאגר GitLab או Bitbucket בסביבת העבודה הזו שאין לו אסימון אוטומציה משלו. עבודת הרקע שם מוצגת כבוט של האסימון הזה.';

  @override
  String get automationTokenNone => 'אין אסימון. האוטומציה מושהית כאן.';

  @override
  String get automationTokenFromWorkspace => 'משתמש באסימון של סביבת העבודה';

  @override
  String automationTokenActsAs(String name) {
    return 'פועל בתור $name';
  }

  @override
  String get automationTokenStored => 'אסימון גישה נוסף';

  @override
  String get automationTokenRejected =>
      'הפלטפורמה דחתה את האסימון הזה. החלף אותו.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'אסימון אוטומציה של $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'הדבק אסימון גישה של פרויקט או קבוצה. הוא צריך read_api ו-read_repository; הוסף api ו-write_repository לתגובות, לבקשות מיזוג ולדחיפות. GitLab מציג את עבודתו כבוט של האסימון.';

  @override
  String get automationTokenBitbucketHint =>
      'הדבק אסימון גישה של מאגר, פרויקט או סביבת עבודה עם הרשאת קריאה למאגר, וגם הרשאת כתיבה לבקשות משיכה עבור תגובות ובקשות משיכה. אסימון ה-API האישי שלך שייך תחת אישי ← פרופיל, לא כאן.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'האסימון נשמר, אבל הוא לא יכול לקרוא את $repos. האוטומציה שם נשארת מושהית.';
  }

  @override
  String get automationTokenRemoveTitle => 'להסיר את אסימון האוטומציה?';

  @override
  String get automationTokenRemoveBody =>
      'אוטומציה שתלויה באסימון הזה מושהית עד שיתווסף אסימון אחר.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'כל מאגר $forge בלי אסימון משלו';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'אף אסימון אוטומציה לא יכול לקרוא את $repos, לכן עבודת הרקע שם מושהית.';
  }

  @override
  String get settingsCommitsDescription =>
      'קומיטים מעבודה שאתם מתחילים נושאים את שמכם. בחרו מי נוסף מזוכה, והאם פלטפורמות הקוד יציגו את הקומיטים שלכם כמאומתים.';

  @override
  String get settingsCommitAuthorshipSection => 'מחברות';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'עבודה שאתם מתחילים';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'אתם המחברים והמבצעים של הקומיט, תחת האימייל ש־פלטפורמת הקוד אימתה עבור הכניסה שלכם. זה כולל שיחות עם סוכנים, פייפליינים שאתם מפעילים וקומיטים שאתם עושים בעורך.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'ריצות אוטומטיות';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'ריצות שמתחילות בתזמון או בווב-הוק מבצעות קומיט בשם הבוט, ואף פעם לא נחתמות.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'עד שתתחברו לפלטפורמת קוד בסביבת העבודה, הריצות שלכם שם יבצעו קומיט בשם הבוט.';

  @override
  String get settingsCoauthorCreditTitle =>
      'לציין את Control Center ככותב משותף';

  @override
  String get settingsCoauthorCreditDescription =>
      'הקומיטים שלכם מציינים את Control Center (@usectrl) ככותב משותף, וריצות אוטומטיות שהפעלתם מציינות אתכם. כשהאפשרות כבויה, לא נוספת אף אחת מהשורות.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'ההגדרה של סביבת העבודה הזו גוברת על הבחירה האישית שלכם. ההעדפה שלכם נשמרת, אך אינה חלה כאן.';

  @override
  String get settingsCoauthorCreditLoading => 'הגדרות הייחוס נטענות…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'קרדיט כותב משותף';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'האם לקומיטים יופיעו שורות כותב משותף: Control Center בקומיטים של חבר עצמו, והחברים שהפעילו ריצה אוטומטית בקומיטים שלה. בחירה כאן גוברת על ההעדפה של כל חבר.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'להשתמש בהעדפה של כל חבר';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'תמיד להוסיף קרדיט כותב משותף';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'לעולם לא להוסיף קרדיט כותב משותף';

  @override
  String get settingsCommitSigningSection => 'קומיטים מאומתים';

  @override
  String get settingsCommitSigningStatusOn => 'חתימה פעילה';

  @override
  String get settingsCommitSigningStatusOff => 'ללא חתימה';

  @override
  String get settingsCommitSigningIntro =>
      'השרת הזה יכול לחתום על הקומיטים שלכם במפתח משלכם, כך ש־GitHub ו־GitLab יציגו אותם כמאומתים. שום דבר לא נחתם עד שתיצרו את המפתח.';

  @override
  String get settingsCommitSigningCreate => 'יצירת מפתח חתימה';

  @override
  String get settingsCommitSigningCreated =>
      'מפתח החתימה נוצר. הוסיפו אותו לחשבון שלכם בפלטפורמת הקוד.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'מפתח ציבורי';

  @override
  String get settingsCommitSigningKeyCopied => 'המפתח הציבורי הועתק';

  @override
  String get settingsCommitSigningFingerprintLabel => 'טביעת אצבע';

  @override
  String get settingsCommitSigningCreatedLabel => 'נוצר';

  @override
  String get settingsCommitSigningAddTitle =>
      'הוסיפו אותו לחשבון שלכם בפלטפורמת הקוד';

  @override
  String get settingsCommitSigningAddDescription =>
      'קומיט מוצג כמאומת רק כשאתם מחוברים גם לאותה פלטפורמת קוד בסביבת העבודה, כך שהפלטפורמה מאשרת את האימייל שלכם.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. הגדירו את Key type ל־Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. הגדירו את Usage type ל־Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'קומיטים ב־Bitbucket אינם נחתמים. אל תוסיפו את המפתח הזה לחשבון Bitbucket שלכם: מפתח SSH שם הוא גם כניסה.';

  @override
  String get settingsCommitSigningUnsupported => 'לא נתמך';

  @override
  String get settingsCommitSigningTrustTitle => 'במה אתם נותנים אמון';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'המפתח הפרטי אינו יוצא מהשרת הזה לעולם.';

  @override
  String get settingsCommitSigningTrustControl =>
      'מי ששולט בשרת הזה יכול לחתום קומיטים בשמכם, כל עוד המפתח נמצא בחשבון שלכם בפלטפורמת הקוד.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'ב־GitHub, קומיטים שכבר מוצגים כמאומתים יישארו מאומתים גם אחרי שתסירו את המפתח.';

  @override
  String get settingsCommitSigningDelete => 'מחיקת מפתח';

  @override
  String get settingsCommitSigningDeleteTitle => 'למחוק את מפתח החתימה שלכם?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'מכאן והלאה הקומיטים שלכם לא ייחתמו. המפתח נשאר בחשבונות הפלטפורמה שלכם עד שתסירו אותו שם.';

  @override
  String get settingsCommitSigningDeleted => 'מפתח החתימה נמחק';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'לא ניתן לטעון את מפתח החתימה שלכם: $error';
  }

  @override
  String get accountProfileTitle => 'פרופיל';

  @override
  String get accountProfileDescription =>
      'מי אתם בכל סביבת עבודה, והחשבונות שלכם לאחסון קוד, כרטוס, לוח שנה וצ\'אט.';

  @override
  String get accountSectionTitle => 'חשבון';

  @override
  String get accountSectionDescription =>
      'שם המשתמש והשם שלכם עוברים איתכם לכל סביבת עבודה. סביבת עבודה יכולה להציג שם או אימייל אחר: הגדירו זאת תחת סביבת עבודה → פרופיל וזהות.';

  @override
  String accountLoadFailed(String error) {
    return 'לא ניתן לטעון את הפרופיל שלכם: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'השם שאנשים רואים בהודעות ובסקירות שלכם.';

  @override
  String get accountDisplayNameRequired => 'הזינו שם תצוגה.';

  @override
  String get accountFieldCannotBeCleared => 'אפשר לשנות את זה, אבל לא להסיר.';

  @override
  String get accountAvatarLabel => 'תמונה';

  @override
  String get accountAvatarHint => 'קישור לתמונה מרובעת, שמתחיל ב־https://.';

  @override
  String get accountAvatarInvalid => 'השתמשו בקישור שמתחיל ב־https://.';

  @override
  String get usernameLabel => 'שם משתמש';

  @override
  String get usernameRule =>
      '2 עד 32 תווים: אותיות באנגלית באותיות קטנות, ספרות, נקודות, מקפים או קווים תחתונים. אנשים מציינים אתכם בעזרתו.';

  @override
  String get usernameAvailable => 'השם פנוי.';

  @override
  String usernameAvailableAs(String username) {
    return 'השם פנוי. הוא יישמר כ־$username.';
  }

  @override
  String get usernameInvalid =>
      'השתמשו ב־2 עד 32 תווים: אותיות באנגלית באותיות קטנות, ספרות, “.”, “_” או “-”, שמתחילים ונגמרים באות או בספרה.';

  @override
  String get usernameReserved => 'שם המשתמש הזה שמור.';

  @override
  String get usernameTaken => 'שם המשתמש הזה כבר תפוס.';

  @override
  String get usernameCheckFailed =>
      'לא ניתן לבדוק את השם הזה כרגע. אפשר לשמור בכל זאת; השרת יחליט.';

  @override
  String get linkedAccountsTitle => 'חשבונות מחוברים';

  @override
  String get linkedAccountsIdentityProvider => 'ספק זהות';

  @override
  String get linkedAccountStatusNeedsSignIn => 'נדרשת כניסה';

  @override
  String get linkedAccountStatusPaused => 'מושהה';

  @override
  String get linkedAccountStatusUnreachable => 'לא זמין';

  @override
  String get ssoIdentityDescription =>
      'ספק הזהות שדרכו החשבון שלכם נכנס. מי שמפעיל את השרת הזה מנהל אותו.';

  @override
  String get settingsAccountsDescription =>
      'החשבונות שאתם מחברים לעצמכם. Control Center פועל בשמכם באמצעותם, ושינוי בהם נוגע רק לכם.';

  @override
  String get accountReachServer => 'משמש בכל סביבות העבודה בשרת הזה.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'משמש רק ב־$workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub משמש רק ב־$workspace, שיש לה אפליקציות כניסה משלה. GitLab ו־Bitbucket משמשים בכל סביבות העבודה בשרת הזה.';
  }

  @override
  String get yourAccountLabel => 'החשבון שלכם';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'החשבון שלכם: $status. פותח את אישי ← פרופיל.';
  }

  @override
  String get yourForgeAccountNone => 'לא מחובר חשבון אחסון קוד';

  @override
  String yourAccountNotConnected(String provider) {
    return 'לא מחובר חשבון $provider';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'לא מקושר חשבון $provider';
  }

  @override
  String get demoUnavailableAccount =>
      'אתם אורחים זמניים בהדגמה, ולכן אין חשבון לשנות: לא שם משתמש, פרופיל או חשבונות מחוברים.';

  @override
  String get onboardingStepYou => 'אתם';

  @override
  String get onboardingYouTitle => 'בחרו שם משתמש';

  @override
  String get onboardingYouSubtitle =>
      'שם המשתמש שלכם הוא הדרך שבה אנשים מזכירים אתכם, ואיך העבודה שלכם מסומנת. אפשר לשנות אותו ואת שם התצוגה בהמשך תחת הגדרות → אישי → פרופיל.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'תנו שם לסביבת העבודה הראשונה שלכם: פרויקט, צוות או יוזמה. אפשר להוסיף לוגו עכשיו ולקשר מאגרים מאוחר יותר בהגדרות → סביבת עבודה → מאגרים.';

  @override
  String get onboardingSandboxSubtitle =>
      'הסוכנים פועלים בתוך ארגז חול, ולכן אינם יכולים לגעת בשאר המחשב שלכם. אפשר לדלג על זה עכשיו ולהפעיל מאוחר יותר בהגדרות → שרת → ארגז חול.';

  @override
  String get onboardingVoiceSubtitle =>
      'בחרו מודל דיבור והתקינו אותו כדי להכתיב הודעות לתוך שדה ההודעה. Parakeet TDT v3, המודל המומלץ, מהיר ורב-לשוני, והוא פועל בשרת שלכם. אפשר לדלג על זה ולהפעיל מאוחר יותר בהגדרות → שרת → מודלי קול ופגישות.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'החשבון הזה של $provider כבר מחובר לאדם אחר בשרת הזה. היכנסו עם חשבון $provider אחר.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'האסימון יפוג ב־$date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'האסימון פג ב־$date. הדביקו חדש כדי להמשיך לעבוד.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'לא ניתן להגיע אל $forge כדי לבדוק את האסימון הזה. נסו שוב בעוד רגע.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge לא מקבל את האסימון הזה. בדקו שהעתקתם אותו במלואו ושהוא לא בוטל.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'זה לא אסימון אישי. הדביקו אסימון גישה אישי מהחשבון שלכם ב־$forge, ולא אסימון של פרויקט, קבוצה, סביבת עבודה או בוט.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'לאסימון חסרה ההרשאה $scope, שנדרשת לסקירה ולהערות. צרו אסימון שכולל אותה.';
  }

  @override
  String get personTokenExpired => 'האסימון הזה פג. צרו חדש והדביקו אותו כאן.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'סוכנים שאתם מתחילים יכולים לבצע קומיטים החתומים בשמכם, בכל מאגר שבו הם עובדים. מחיקת המפתח כאן עוצרת זאת מיד: ריצות שכבר פועלות לא יחתמו שום דבר נוסף.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'המפתח לא הוחלף, ודבר לא השתנה: $error נסו שוב.';
  }

  @override
  String get noWorkspaceInviteTitle => 'עדיין אינכם בסביבת עבודה';

  @override
  String get noWorkspaceInviteBody =>
      'מנהל סביבת עבודה צריך להזמין אתכם, או שבעל השרת יכול ליצור עבורכם סביבת עבודה. היא תיפתח כאן ברגע שתתווספו.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'מחוברים בתור $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'בדיקה שוב';

  @override
  String get noWorkspaceSignOut => 'התנתקות';

  @override
  String get workspaceCreateOwnerOnly =>
      'רק בעל השרת יכול ליצור סביבות עבודה. בקשו ממנו ליצור אחת, או בקשו ממנהל סביבת עבודה להזמין אתכם.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo לא נמצא באף אחת מסביבות העבודה שלכם, ואינכם נמצאים בסביבת עבודה שאליה אפשר להוסיף אותו. בקשו ממנהל סביבת עבודה להזמין אתכם.';
  }

  @override
  String get serverOwnerOnly => 'רק בעל השרת יכול לעשות את זה';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'העורך המלא רץ על המחשב של השרת עצמו, ולכן רק בעל השרת יכול לפתוח אותו. אתם עדיין יכולים לפתוח ולערוך קבצים מתוך סייר.';

  @override
  String get terminalSandboxedBadge => 'בארגז חול';

  @override
  String get terminalSandboxedHint =>
      'רץ בארגז חול בתוך התיקיות של סביבת העבודה הזו, לכן כלי מארח ונתיבים מסוימים אינם זמינים כאן.';

  @override
  String get terminalHostShellOwnerOnly =>
      'מעטפת המארח רצה על השרת בלי ארגז חול, ולכן רק בעל השרת יכול לפתוח אחת. טרמינל רגיל רץ בארגז החול.';

  @override
  String get terminalOutsideWorkspace =>
      'טרמינל יכול להיפתח רק בתוך התיקיות של סביבת העבודה הזו.';

  @override
  String get environmentHostOwnerOnly =>
      'רק בעל השרת יכול לשמור או לאשר סביבה שרצה על מארח השרת. מנהל סביבת עבודה יכול להשתמש בסביבה שרצה ב־rig.';

  @override
  String get settingsCommitsNoHooks =>
      'קומיטים שאתם עושים בעורך של האפליקציה לא מריצים הוקים של Git מהמאגר, כמו git commit --no-verify: השרת מריץ Git על המארח שלו, בעץ שסוכנים ובקשות משיכה יכולים לשנות.';

  @override
  String get mcpTokenDescription =>
      'לקוחות MCP שולחים את האסימון הזה בכל בקשה, ככותרת Authorization: Bearer. השרת יוצר אותו בהפעלה הראשונה; אפשר להחליף אותו אבל לא להסיר.';

  @override
  String get mcpShowToken => 'הצגת אסימון';

  @override
  String get mcpHideToken => 'הסתרת אסימון';

  @override
  String get mcpRotateToken => 'החלפת אסימון';

  @override
  String get mcpRotateTokenTitle => 'להחליף את אסימון ה־MCP?';

  @override
  String get mcpRotateTokenBody =>
      'השרת עובר לאסימון חדש מיד. כל לקוח MCP שעדיין משתמש באסימון הנוכחי יידחה עד שתתנו לו את החדש.';

  @override
  String get mcpTokenRotated =>
      'האסימון הוחלף. תנו ללקוחות ה־MCP שלכם את החדש.';

  @override
  String get mcpOwnerOnlyTitle => 'נקודת הקצה של MCP מיועדת לבעל השרת';

  @override
  String get mcpOwnerOnlyBody =>
      'האסימון שלה פותח כל כלי בשרת הזה, ולכן רק בעל השרת יכול לראות אותו, להחליף אותו, או להפעיל ולעצור את נקודת הקצה.';

  @override
  String get activityRotatedMcpToken => 'החליף את אסימון ה־MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect לא הצליח לבטל את המפתח הישן';

  @override
  String get connectRotateKeyForceBody =>
      'דבר לא השתנה. אם תחליפו בכל זאת, השרת הזה יקבל מפתח חדש, אבל הזהות הישנה נשארת שמישה ב־Connect עד שהכניסות שלה יפוגו.';

  @override
  String get connectRotateKeyAnyway => 'החלפה בכל זאת';

  @override
  String get settingsAuditLog => 'יומן ביקורת';

  @override
  String get settingsAuditLogDescription =>
      'מי שינה מה, היכן וכיצד הסתיימה הפעולה, בכל השרת ובכל סביבת עבודה שאתה מנהל. פעולות שרת מתעדות שמות ארגומנטים בלבד, לא את הערכים שלהם.';

  @override
  String get auditLogNoAccessTitle => 'למנהלים בלבד';

  @override
  String get auditLogNoAccess =>
      'יומן הביקורת מכסה את השרת ואת סביבות העבודה שאתה מנהל. אינך מנהל אף סביבת עבודה, לכן אין מה להציג.';

  @override
  String get auditLogSourceServer => 'שרת';

  @override
  String get auditLogSourceWorkspace => 'סביבת עבודה';

  @override
  String get auditLogAddFilter => 'סינון';

  @override
  String get auditLogFilterOptionsHint => 'סינון…';

  @override
  String get auditLogFilterActor => 'מבצע';

  @override
  String get auditLogFilterSource => 'סביבת עבודה';

  @override
  String get auditLogFilterOutcome => 'תוצאה';

  @override
  String get auditLogFilterTime => 'זמן';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'הצליחה';

  @override
  String get auditLogOutcomeDenied => 'נדחתה';

  @override
  String get auditLogOutcomeFailed => 'נכשלה';

  @override
  String get auditLogTimeAtOrAfter => 'בזמן זה או אחריו';

  @override
  String get auditLogTimeAfter => 'אחרי';

  @override
  String get auditLogTimeBefore => 'לפני';

  @override
  String get auditLogTimeAtOrBefore => 'בזמן זה או לפניו';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'זמן $operator $time';
  }

  @override
  String get auditLogTimePresetHour => 'לפני שעה';

  @override
  String get auditLogTimePresetDay => 'לפני 24 שעות';

  @override
  String get auditLogTimePresetWeek => 'לפני 7 ימים';

  @override
  String get auditLogTimePresetMonth => 'לפני 30 ימים';

  @override
  String get auditLogTimeExact => 'זמן מדויק';

  @override
  String get auditLogTimeInvalid => 'השתמש ב-YYYY-MM-DD, ואפשר להוסיף HH:MM';

  @override
  String get auditLogTimeAdd => 'הוסף';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo מצביע כעת על מאגר אחר';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'הנתיב הזה מצביע כעת על מאגר אחר ב־$forge. קשרו אותו מחדש כדי להמשיך להשתמש בו.';
  }

  @override
  String get repoRelink => 'קישור מחדש';

  @override
  String repoRelinked(String repo) {
    return 'הקישור של $repo עודכן.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'הנתיב הזה מצביע כעת על מאגר אחר. מנהל סביבת עבודה צריך לקשר אותו מחדש לפני שאפשר להשתמש בו.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'החשבון שלכם ב־$forge אינו יכול לקרוא את המאגר הזה.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'לא הצלחנו לאשר את הגישה שלכם ל־$forge. נסו שוב.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'החשבון שלכם בפלטפורמת הקוד אינו יכול לקרוא את המאגר הזה.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'לא הצלחנו לאשר את הגישה שלכם לפלטפורמת הקוד. נסו שוב.';

  @override
  String get repoPathHostPath =>
      'רק בעל השרת יכול לקשר תיקייה מחוץ לאחסון של סביבת העבודה הזו.';

  @override
  String get repoPathMissing => 'אין דבר בנתיב הזה בשרת.';

  @override
  String get repoPathDataDir =>
      'מאגר לא יכול להצביע לתוך תיקיית הנתונים של השרת.';

  @override
  String get repoPathWorkspaceRoot =>
      'מאגר לא יכול להיות התיקייה הראשית של סביבת העבודה.';

  @override
  String get repoPathOriginMismatch => 'ה־origin של התיקייה הזו הוא מאגר אחר.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'נשמר. הם צריכים להיכנס ל־$forge לפני שיוכלו לפתוח את המאגר הזה.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'נשמר. החשבון שלהם ב־$forge עדיין אינו יכול לקרוא את המאגר הזה, ולכן הוא מוסתר מהם.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'נשמר. לא הצלחנו לאשר כרגע את הגישה שלהם ל־$forge.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo לא מקושר באף אחת מסביבות העבודה שלכם. בקשו מבעל השרת להוסיף אותו.';
  }

  @override
  String get reposEmptyAskOwner =>
      'בעל השרת מוסיף מאגרים מתוך התיקיות של השרת.';

  @override
  String get accountEmailUnconfirmedHint =>
      'רק אתם הזנתם את הכתובת הזו. כניסה יחידה (SSO) לא תתאים אותה עד שבעל השרת יאשר אותה.';

  @override
  String get settingsServerPeople => 'אנשים';

  @override
  String get settingsServerPeopleDescription =>
      'כל מי שיש לו חשבון בשרת הזה, ואם כתובת האימייל שלו מאושרת.';

  @override
  String get serverPeopleLabel => 'חשבונות';

  @override
  String get serverPeopleOwnerOnly =>
      'רק בעל השרת יכול לראות את כל החשבונות ולאשר כתובות אימייל.';

  @override
  String get serverPeopleEmailNotConfirmed => 'אימייל לא מאושר';

  @override
  String get serverPeopleConfirmEmail => 'אישור אימייל';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'לאשר ש־$email שייך ל־$name? כניסה יחידה (SSO) תתאים את הכתובת הזו לחשבון שלו.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'האימייל $email אושר.';
  }

  @override
  String get runSandboxUnavailableTitle => 'סוכנים צריכים ארגז חול בשרת הזה';

  @override
  String get runSandboxUnavailable =>
      'לשרת הזה אין ארגז חול, ולכן רק בעליו יכולים להפעיל כאן סוכנים. הבעלים יכול להתקין את ארגז החול או לכבות את הבידוד לכולם.';

  @override
  String get repoPathIssueHostPath =>
      'התיקייה הזו מחוץ לאחסון של סביבת העבודה. אשרו שהשרת הזה רשאי להשתמש בה.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'התיקייה הזו מחוץ לאחסון של סביבת העבודה. רק בעל השרת יכול לאשר אותה.';

  @override
  String get repoPathIssueMissing =>
      'אין עוד דבר בנתיב הזה בשרת. הסירו את המאגר הזה והוסיפו אותו שוב מהתיקייה הנוכחית שלו.';

  @override
  String get repoPathIssueUnusable =>
      'התיקייה הזו לא יכולה לשמש כמאגר. הסירו אותה והוסיפו את המאגר מתיקייה אחרת.';

  @override
  String get repoPathConfirm => 'אישור';

  @override
  String get repoPathConfirmAll => 'אישור הכול';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תיקיות נמצאות מחוץ לאחסון של סביבת העבודה',
      one: 'תיקייה אחת נמצאת מחוץ לאחסון של סביבת העבודה',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'אשרו שהשרת רשאי להשתמש בהן. כל מאגר נבדק שוב לפי הגישה שלכם.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'היכנסו ל־$provider כדי לראות את הקוד של המאגר הזה.';
  }

  @override
  String get repoCodeSignIn => 'כניסה';

  @override
  String get ideContentSearchFailed => 'לא ניתן לחפש בקבצים';

  @override
  String get ideWorktreeFileUnavailable =>
      'הקובץ הזה אינו זמין בעץ העבודה הזה.';

  @override
  String get ideChangesLoadFailed => 'לא ניתן לטעון את השינויים';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'הנתיב הזה מצביע כעת על מאגר אחר ב־$forge. מנהל סביבת עבודה צריך לקשר אותו מחדש לפני שאפשר להשתמש בו.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'רק בעל השרת יכול לשחזר גיבויים. אתם עדיין יכולים להוריד אותם.';

  @override
  String get terminalReadOnlyBadge => 'לקריאה בלבד';

  @override
  String get terminalReadOnlyHint =>
      'אתם יכולים לצפות בטרמינל הזה. כדי להקליד בו, לשנות גודל או לעצור אותו צריך הרשאת כתיבה לכל מאגר בשיחה הזו.';

  @override
  String get environmentOperateNeedsWrite =>
      'אתם יכולים לצפות בסביבה הזו. התחלה, עצירה או הפעלה מחדש שלה דורשות הרשאת כתיבה לכל מאגר בשיחה.';

  @override
  String get environmentHostApprovalOwner =>
      'רצה על השרת הזה. אשרו אותה כדי לאפשר את הפעלתה.';

  @override
  String get environmentHostApprovalMember =>
      'רצה על השרת הזה. בעל השרת צריך לאשר אותה לפני שאפשר להפעיל אותה.';

  @override
  String get environmentHostApprove => 'אישור';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'אשרו אותה כמנהל סביבת עבודה: רק עותק של מנהל מציג את ערכי הסוד שלה, ואישור שומר אותם בחזרה.';

  @override
  String get environmentHostUnapproved =>
      'בעל השרת עדיין לא אישר את הסביבה הזו, ולכן אי אפשר להריץ אותה על השרת הזה.';

  @override
  String get environmentHostUnapprovedOwner =>
      'עדיין לא אישרתם את הסביבה הזו. היא רצה על השרת הזה, ולכן תתחיל לאחר שתאשרו את ההגדרה שלה.';

  @override
  String get environmentHostApprovalReview => 'בדיקה ואישור';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'היכנסו ל־$provider כדי לפתוח את המרחב הזה.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'החשבון שלכם ב־$forge אינו יכול לקרוא מאגר שהמרחב הזה משתמש בו.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'החשבון שלכם בפלטפורמת הקוד אינו יכול לקרוא מאגר שהמרחב הזה משתמש בו.';

  @override
  String get spaceAccessNoGrant =>
      'אין לכם הרשאת קריאה למאגר שהמרחב הזה משתמש בו. מנהל סביבת עבודה יכול להעניק אותה.';

  @override
  String get spaceAccessFailed => 'לא ניתן היה לפתוח את המרחב הזה.';

  @override
  String get contextExplorerRefused => 'פירוט ההקשר אינו זמין בסשן הזה.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'מאגר מקושר צריך גם בעלים (ארגון) וגם שם מאגר.';

  @override
  String get repoCodeNoReadGrant =>
      'אין לך גישת קריאה למאגר הזה. מנהל סביבת העבודה יכול להעניק אותה.';

  @override
  String get repoCodeNoWriteGrant =>
      'אתה יכול לקרוא את המאגר הזה אבל לא לשנות אותו. מנהל סביבת העבודה יכול להעניק גישת כתיבה.';

  @override
  String get repoCodeNoReviewGrant =>
      'אתה יכול לקרוא את המאגר הזה אבל לא לסקור אותו. מנהל סביבת העבודה יכול להעניק גישת סקירה.';

  @override
  String get rigWatchOnlyBadge => 'צפייה בלבד';

  @override
  String get rigWatchOnlyHint =>
      'אתה יכול לצפות במכונה הזו. שליטה בה, העברת הפורטים שלה, הדבקה אליה או גרירת קבצים אליה דורשות גישת כתיבה לכל המאגרים במרחב הזה.';

  @override
  String get rigStartNeedsWrite =>
      'הפעלת מכונה כאן דורשת גישת כתיבה לכל המאגרים במרחב הזה. מנהל סביבת העבודה יכול להעניק אותה.';

  @override
  String get rigViewRefused =>
      'אינך יכול לצפות במכונה הזו. היא שייכת למרחב שאין לך אליו גישת קריאה.';

  @override
  String get rigPortsWatchOnly =>
      'שינוי הפורטים האלה דורש גישת כתיבה לכל המאגרים במרחב הזה.';

  @override
  String get rigHolderOnly =>
      'רק האדם שבשבילו נפתחה המכונה הזו יכול לשלוט בה. היא משתמשת בחשבונות ההתחברות שלו.';

  @override
  String get rigHolderOnlyHint =>
      'אתה יכול לצפות במכונה הזו. היא משתמשת בחשבונות ההתחברות של האדם שבשבילו נפתחה, ולכן רק הוא יכול לשלוט בה, להעביר את הפורטים שלה, להדביק בה או לגרור אליה קבצים.';

  @override
  String get refusalStorageBusy =>
      'מסד הנתונים של השרת עסוק כרגע. נסו שוב בעוד רגע.';

  @override
  String get refusalStorageFull =>
      'אין מקום פנוי בדיסק של השרת, ולכן לא ניתן לשמור דבר. בעל השרת צריך לפנות מקום.';

  @override
  String get refusalStorageDamaged =>
      'הנתונים של סביבת העבודה הזו פגומים. בעל השרת צריך לשחזר אותם מגיבוי.';

  @override
  String get refusalStorageReadOnly =>
      'סביבת העבודה הזו לקריאה בלבד עד שבעל השרת ישחזר אותה מגיבוי, ולכן לא ניתן לשמור שינויים.';

  @override
  String get refusalStorageNewerSchema =>
      'הנתונים האלה נכתבו על ידי גרסה חדשה יותר של השרת. עדכנו את השרת ונסו שוב.';

  @override
  String get refusalStorageForeignFile =>
      'השרת מצא קובץ מסד נתונים שהוא לא כתב. בעל השרת צריך לבדוק את תיקיית הנתונים של השרת.';

  @override
  String get refusalWorkspaceDeleted => 'סביבת העבודה הזו נמחקה.';

  @override
  String get refusalIdempotencyInProgress =>
      'הבקשה הזו עדיין מעובדת. המתינו לסיומה ואז בדקו את התוצאה.';

  @override
  String get refusalImportMissingSource =>
      'אין קובץ בנתיב הזה בשרת. שום דבר לא הוחלף.';

  @override
  String get refusalImportDamaged =>
      'הקובץ הזה פגום, ולכן אי אפשר לשחזר אותו. שום דבר לא הוחלף.';

  @override
  String get refusalImportChecksumMismatch =>
      'הקובץ לא תואם לסכום הבדיקה שהגיבוי רשם, ולכן ייתכן שהוא שונה או נפגם. שום דבר לא הוחלף.';

  @override
  String get refusalImportNewerSchema =>
      'הקובץ הזה נכתב על ידי גרסה חדשה יותר של השרת. עדכנו את השרת כדי לשחזר אותו. שום דבר לא הוחלף.';

  @override
  String get refusalImportForeignFile =>
      'הקובץ הזה אינו מסד נתונים של סביבת עבודה. שום דבר לא הוחלף.';

  @override
  String get refusalImportSchemaMismatch =>
      'לא ניתן היה להביא את הקובץ הזה לפורמט של השרת. שום דבר לא הוחלף.';

  @override
  String get refusalImportRouteConflict =>
      'הקובץ הזה מכיל קישורים ששייכים לסביבת עבודה אחרת בשרת הזה, ושחזור שלו ייקח אותם לעצמו. שום דבר לא הוחלף.';

  @override
  String get workspaceReadOnlyBannerTitle => 'סביבת העבודה הזו לקריאה בלבד';

  @override
  String get workspaceReadOnlyBannerBody =>
      'הנתונים שלה לא עברו בדיקת תקינות, ולכן לא ניתן לשמור שינויים. הכול עדיין נגיש לקריאה. בעל השרת יכול לשחזר אותה מגיבוי.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'הנתונים שלה לא עברו בדיקת תקינות, ולכן לא ניתן לשמור שינויים. הכול עדיין נגיש לקריאה. שחזרו אותה מגיבוי כדי להחזיר לה אפשרות כתיבה.';

  @override
  String get workspaceReadOnlyBannerAction => 'פתיחת גיבויים';

  @override
  String get serverNoticesLabel => 'דורש את תשומת לבכם';

  @override
  String get serverNoticeReadOnlyStatus => 'לקריאה בלבד';

  @override
  String serverNoticeSince(String time) {
    return 'מאז $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'מסד הנתונים שלה לא עבר בדיקת תקינות, ולכן הוא מאפשר קריאה בלבד ודוחה כל שינוי. שחזרו אותו מגיבוי מהרשימות שלהלן; העותק התקין האחרון נשמר עד שתעשו זאת.';

  @override
  String get serverNoticeDetails => 'פרטים';

  @override
  String get backupSnapshotUnverified => 'לא אומת';

  @override
  String get backupSnapshotUnverifiedNote =>
      'אי אפשר לאמת את תמונת המצב הזו. היא מעולם לא הסתיימה, או שנלקחה לפני שתמונות מצב התחילו לרשום סכומי בדיקה, ולכן אי אפשר לשחזר באמצעותה את כל ההתקנה. קבצי סביבת העבודה שבה עדיין אפשר לשחזר אחד אחד.';

  @override
  String get backupSnapshotLastGoodCopy => 'העותק התקין האחרון';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'נשמר כי הוא מכיל את העותק התקין האחרון של סביבת עבודה פגומה. הניקוי לא נוגע בו עד שסביבת העבודה תשוחזר.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'זהו העותק התקין האחרון של סביבת עבודה פגומה. אם תמחקו אותו, לא יישאר דבר שממנו אפשר לשחזר את סביבת העבודה.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הרשאות נעצרו לבדיקתכם. הן מופיעות בראש הדף הזה.',
      one: 'הרשאה אחת נעצרה לבדיקתכם. היא מופיעה בראש הדף הזה.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'נעצרו מהעותקים ששוחזרו';

  @override
  String get importHoldsExplainer =>
      'עותק ששוחזר לא יכול לתת הרשאות בשרת הזה בעצמו. ההרשאות הבאות היו בו: אשרו אחת כדי להעניק אותה שוב, או דחו אותה כדי להסיר אותה.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'סוכנים רשאים לעשות זאת ללא אישור: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'סוכנים רשאים לעשות זאת כשאדם מאשר: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'הפעלת פקודות שמתחילות ב-$command';
  }

  @override
  String get importHoldScopeWorkspace => 'בכל סביבת העבודה הזו';

  @override
  String importHoldScopeSpace(String space) {
    return 'במרחב $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'עבור הסוכן $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'ארגזי חול רשאים להריץ את $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return 'ל-$person מותר לשנות את $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return 'ל-$person מותר לסקור בקשות משיכה ב-$repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return 'ל-$person יש גישה ברמת $level ל-$repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person מקבל את התפקיד $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'הזמנה פתוחה להצטרף עם התפקיד $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'הזמנה פתוחה להצטרף עם התפקיד $role וגישת סקירה או כתיבה ל-$count מאגרים',
      one: 'הזמנה פתוחה להצטרף עם התפקיד $role וגישת סקירה או כתיבה למאגר אחד',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown => 'הרשאה שהגרסה הזו של האפליקציה לא יכולה לתאר';

  @override
  String importHoldRestoredAt(String time) {
    return 'שוחזר $time';
  }

  @override
  String get importHoldAccept => 'אישור';

  @override
  String get importHoldDismiss => 'דחייה';

  @override
  String get importHoldAcceptTitle => 'להעניק את ההרשאה הזו?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nאישור יעניק את זה בשרת מיד.';
  }

  @override
  String get importHoldAccepted => 'ההרשאה הוענקה.';

  @override
  String get importHoldNotApplied =>
      'לא הוענק דבר: מי שההרשאה נועדה לו, או מה שהיא נוגעת בו, כבר לא נמצא בסביבת העבודה הזו.';

  @override
  String get mcpWorkspaceServers => 'שרתי MCP של סביבת העבודה';

  @override
  String get mcpWorkspaceServersDescription =>
      'כל הרצת סוכן בסביבת העבודה הזו מקבלת את הכלים של השרתים האלה, גם ב-Claude Code וגם בהרנס המובנה. Control Center מתחבר לכל שרת ומעביר את הכלים שלו הלאה.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'רק מנהלי סביבת העבודה יכולים לראות ולשנות את שרתי ה-MCP של סביבת העבודה הזו.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'שרתי MCP של סביבת העבודה אינם זמינים בשרת המחובר.';

  @override
  String get mcpWorkspaceServersEmpty => 'עדיין אין שרתי MCP של סביבת העבודה';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'הוסיפו שרת כדי שכל הרצת סוכן בסביבת העבודה הזו תקבל את הכלים שלו.';

  @override
  String get mcpAddServer => 'הוספת שרת';

  @override
  String get mcpStatusAwaitingApproval => 'ממתין לאישור';

  @override
  String get mcpPublicAddressesOnly => 'כתובות ציבוריות בלבד';

  @override
  String get mcpApproveServer => 'אישור';

  @override
  String get mcpApprovalStdioOwner =>
      'השרת הזה מריץ פקודה על מארח השרת, בהרשאות המשתמש של השרת. הוא לא יתחיל לפני שתאשרו אותו.';

  @override
  String get mcpApprovalStdioMember =>
      'השרת הזה מריץ פקודה על מארח השרת, ולכן הוא לא יתחיל לפני שבעל השרת יאשר אותו.';

  @override
  String get mcpApprovalRemoteOwner =>
      'השרת הזה יכול להגיע רק לכתובות ציבוריות. אשרו אותו כדי שיוכל להגיע גם לרשת הפרטית של המארח, כמו localhost והרשת המקומית.';

  @override
  String get mcpApprovalRemoteMember =>
      'השרת הזה יכול להגיע רק לכתובות ציבוריות עד שבעל השרת יאשר אותו.';

  @override
  String get mcpServersSettingsSubtitle =>
      'שרת ה-MCP המובנה, ושרתי ה-MCP שהכלים שלהם מגיעים להרצות הסוכן בסביבת העבודה הזו.';

  @override
  String get mcpPersonalServers => 'שרתי ה-MCP שלכם';

  @override
  String get mcpPersonalServersDescription =>
      'רק אתם רואים את השרתים האלה, ורק הרצות הסוכן שאתם מפעילים בסביבת העבודה הזו מקבלות את הכלים שלהם.';

  @override
  String get mcpPersonalServersUnavailable =>
      'שרתי ה-MCP שלכם אינם זמינים בשרת המחובר.';

  @override
  String get mcpPersonalServersEmpty => 'עדיין אין לכם שרתי MCP';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'הוסיפו שרת כדי לתת את הכלים שלו להרצות הסוכן שאתם מפעילים בסביבת העבודה הזו.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'רק הרצות הסוכן שאתם מפעילים בסביבת העבודה הזו משתמשות בו. בתור בעל השרת, שמירה מאשרת אותו.';

  @override
  String get mcpServerEditorPersonalMember =>
      'רק הרצות הסוכן שאתם מפעילים בסביבת העבודה הזו משתמשות בו. הוא יכול להגיע רק לכתובות ציבוריות.';

  @override
  String get mcpServerSignInNeeded => 'היכנסו כדי להשתמש בכלים של השרת הזה.';

  @override
  String get mcpServerSignIn => 'כניסה';

  @override
  String mcpServerSignInTitle(String name) {
    return 'כניסה ל-$name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נותרו $count ניסיונות.',
      one: 'נותר ניסיון אחד.',
    );
    return 'זה לא הקוד שהדפדפן הציג. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'הכניסה נמשכה זמן רב מדי, נדחתה, או שהוזנו יותר מדי קודים שגויים. התחילו מחדש כדי לקבל דף כניסה חדש.';

  @override
  String get mcpServerSignInStartAgain => 'התחלה מחדש';

  @override
  String mcpServerSignedIn(String name) {
    return 'נכנסתם ל-$name.';
  }

  @override
  String get mcpRemoveServer => 'הסרת שרת';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'להסיר את $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'הרצות סוכנים יאבדו את הכלים של השרת הזה, וערכי הסודות השמורים שלו יימחקו.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'הפעלה או כיבוי של $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'הוספת שרת MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'עריכת $name';
  }

  @override
  String get mcpServerNameHelper =>
      'אותיות, ספרות, מקפים וקווים תחתונים. הסוכנים רואים את הכלים שלו תחת השם הזה.';

  @override
  String get mcpServerNameInvalid =>
      'השתמשו בעד 24 אותיות, ספרות, מקפים או קווים תחתונים, והתחילו באות או בספרה.';

  @override
  String get mcpServerNameTaken => 'כבר יש כאן שרת אחר בשם הזה.';

  @override
  String get mcpServerTransportLabel => 'תעבורה';

  @override
  String get mcpServerTransportStdio => 'פקודה';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'פקודה';

  @override
  String get mcpServerCommandRequired => 'הזינו את הפקודה להרצה.';

  @override
  String get mcpServerArgsLabel => 'ארגומנטים';

  @override
  String get mcpServerArgsHelper => 'ארגומנט אחד בכל שורה.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'הזינו כתובת http או https ללא שם משתמש, סיסמה או #fragment.';

  @override
  String get mcpServerEnvLabel => 'משתני סביבה';

  @override
  String get mcpServerHeadersLabel => 'כותרות';

  @override
  String get mcpServerOauthClientTitle => 'לקוח OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'רק לשרת שמאשר רק לקוח שנרשם אצלו מראש. השאירו ריק ו-Control Center ירשום את עצמו.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'סוד נשמר. הזינו סוד חדש כדי להחליף אותו.';

  @override
  String get mcpServerOauthClientInvalid =>
      'הזינו מזהה לקוח ללא רווחים. סוד לקוח דורש מזהה לקוח.';

  @override
  String get mcpServerRegistrationRefused =>
      'שרת זה מאשר רק לקוחות שנרשמו אצלו מראש. ערכו את השרת והזינו מזהה לקוח OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'הערכים נשמרים כסודות ולא מוצגים שוב.';

  @override
  String get mcpServerHeadersExample =>
      'לדוגמה, כותרת Authorization עם טוקן bearer.';

  @override
  String get mcpServerEnvAdd => 'הוספת משתנה';

  @override
  String get mcpServerHeaderAdd => 'הוספת כותרת';

  @override
  String get mcpServerSecretValueHint => 'ערך';

  @override
  String get mcpServerSecretNewValueHint => 'ערך חדש';

  @override
  String get mcpServerSecretReplace => 'החלפת ערך';

  @override
  String get mcpServerSecretUndo => 'ביטול';

  @override
  String get mcpServerSecretRemovedOnSave => 'יוסר בשמירה';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name אינו שם משתנה תקין. השתמשו באותיות, בספרות ובקווים תחתונים, ואל תתחילו בספרה.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return 'לא ניתן להגדיר את $name. השתמשו בשם כותרת תקין שהחיבור אינו מנהל בעצמו.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'שינוי התעבורה מסיר את הערכים השמורים.';

  @override
  String get mcpServerEnabledDescription =>
      'כשהוא כבוי, השרת לא מופעל והסוכנים לא רואים את הכלים שלו.';

  @override
  String get mcpServerEditorStdioMember =>
      'הוא רץ על מארח השרת, ולכן לא יתחיל לפני שבעל השרת יאשר אותו. שינוי אופן ההפעלה שלו יחייב אישור מחדש.';

  @override
  String get mcpServerEditorRemoteMember =>
      'הוא מגיע רק לכתובות ציבוריות עד שבעל השרת יאשר אותו. שינוי אופן החיבור שלו יחייב אישור מחדש.';

  @override
  String get mcpServerEditorStdioOwner =>
      'הוא רץ על מארח השרת בהרשאות המשתמש של השרת. שמירה מאשרת אותו.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'שמירה מאשרת את הגישה שלו גם לרשת הפרטית של המארח.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center לא הצליח לשמור את השרת הזה. בדקו את ההגדרות שלו ונסו שוב.';

  @override
  String get mcpServerNotFound =>
      'השרת הזה כבר לא קיים. ייתכן שמישהו הסיר אותו.';

  @override
  String get scriptToolCalls => 'קריאות כלים';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קריאות',
      two: 'שתי קריאות',
      one: 'קריאה אחת',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count פועלות';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count תקינות';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count נכשלו';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count נדחו';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count בוטלו';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count בתור';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count דולגו';
  }

  @override
  String get scriptStepQueued => 'ממתין בתור';

  @override
  String get scriptStepSkipped => 'דולג';

  @override
  String get scriptGroupLoop => 'לולאה';

  @override
  String get scriptGroupEach => 'לכל אחד';

  @override
  String get scriptGroupParallel => 'במקביל';

  @override
  String get scriptGroupFunction => 'פונקציה';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הצג $count קריאות נוספות',
      one: 'הצג קריאה נוספת אחת',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'קריאות שלא שובצו בסקריפט';

  @override
  String get scriptToolComputed => 'כלי';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'סקריפט';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שורות',
      two: 'שתי שורות',
      one: 'שורה אחת',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'פועל';

  @override
  String get scriptStateCompleted => 'הושלם';

  @override
  String get scriptStateFailed => 'נכשל';

  @override
  String get scriptStateTimedOut => 'הזמן תם';

  @override
  String get scriptStateCancelled => 'בוטל';

  @override
  String get scriptStateMemoryExceeded => 'חריגה מהזיכרון';

  @override
  String get scriptStateOutputExceeded => 'פלט גדול מדי';

  @override
  String get scriptStateSandboxError => 'שגיאת ארגז חול';

  @override
  String get scriptStateRefused => 'נדחה';

  @override
  String get transcriptToolDenied => 'נדחה';

  @override
  String get transcriptStatusRunningScript => 'מריץ סקריפט…';

  @override
  String get scriptOriginLine => 'מסקריפט שהסוכן מריץ';

  @override
  String get scriptOriginShow => 'הצג סקריפט';

  @override
  String get codeModeTitle => 'מצב קוד';

  @override
  String get codeModeSubtitle =>
      'סוכנים יכולים לכתוב סקריפט קצר שקורא לכלים שלהם, במקום לקרוא להם אחד אחד.';

  @override
  String get codeModeUnavailable => 'לא זמין';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'השרת הזה לא יכול להריץ סקריפטים, ולכן סוכנים כאן קוראים לכלים שלהם אחד אחד. השרת מציין: $reason';
  }

  @override
  String get codeModeNoReason => 'לא סופקה סיבה.';

  @override
  String get codeModeViewExecutions => 'הצג הרצות קוד';

  @override
  String get codeModeLimitsLabel => 'מגבלות';

  @override
  String get codeModeLimitsSubtitle =>
      'כמה זמן וכמה רחוק סקריפט אחד יכול להגיע. ברירות המחדל מתאימות לרוב סביבות העבודה.';

  @override
  String get codeModeLimitsDisclosure => 'התאמת מגבלות';

  @override
  String get codeModeLimitsAtDefaults => 'ברירות מחדל';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שונו',
      two: 'שתי מגבלות שונו',
      one: 'שונה אחת',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'השתמש בברירות המחדל';

  @override
  String get codeModeLimitWallClock => 'זמן לכל סקריפט';

  @override
  String get codeModeLimitWallClockHelp => 'זמן שמושקע בהמתנה לאדם לא נספר.';

  @override
  String get codeModeLimitCpu => 'זמן מעבד';

  @override
  String get codeModeLimitCpuHelp => 'הזמן שהסקריפט עצמו מבלה בחישוב.';

  @override
  String get codeModeLimitHeap => 'זיכרון';

  @override
  String get codeModeLimitHeapHelp =>
      'הזיכרון שהסקריפט רשאי להשתמש בו בזמן הריצה.';

  @override
  String get codeModeLimitNestedCalls => 'קריאות כלים לכל סקריפט';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'קריאות מעבר לזה נדחות, והסקריפט מקבל הסבר.';

  @override
  String get codeModeLimitInFlight => 'קריאות במקביל';

  @override
  String get codeModeLimitInFlightHelp =>
      'כמה קריאות סקריפט אחד רשאי להריץ בו-זמנית.';

  @override
  String get codeModeLimitOutputTokens => 'הפלט שהסוכן קורא';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'פלט ארוך מתקצר; הסוכן יכול לקרוא את השאר לפי בקשה.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'ברירת מחדל $defaultValue. מ-$min עד $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'הזינו מספר שלם בין $min ל-$max.';
  }

  @override
  String get codeModeSuffixSeconds => 'ש׳';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'קריאות';

  @override
  String get codeModeSuffixTokens => 'אסימונים';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'השרת הזה מריץ לכל היותר $count סקריפטים בכל רגע, בכל סביבות העבודה.',
      two: 'השרת הזה מריץ לכל היותר שני סקריפטים בכל רגע, בכל סביבות העבודה.',
      one: 'השרת הזה מריץ לכל היותר סקריפט אחד בכל רגע, בכל סביבות העבודה.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value מ״ש';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value ש׳';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes ד׳ $seconds ש׳';
  }

  @override
  String get codeModeRefusedLimitUnknown => 'השרת לא מכיר אחת מהמגבלות האלה.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'אחת מהמגבלות האלה מחוץ למה שהשרת מאפשר.';

  @override
  String get codeModeRefusedUnknownSetting => 'השרת לא זיהה את ההגדרה הזו.';

  @override
  String get runsPageTitle => 'הרצות';

  @override
  String get runsPageSubtitle =>
      'כל הרצת סוכן בסביבת העבודה הזו, מהחדשה לישנה: על מה רצה, איך הסתיימה והיומנים שלה.';

  @override
  String get runsFilterSpace => 'מרחב';

  @override
  String get runsFilterConversation => 'שיחה';

  @override
  String get runsFilterRole => 'תפקיד';

  @override
  String runsFilterChildrenOf(String title) {
    return 'שיחות-משנה של $title';
  }

  @override
  String get runsFilterModel => 'מודל';

  @override
  String get runsFilterStatus => 'סטטוס';

  @override
  String get runsFilterEndReason => 'איך הסתיימה';

  @override
  String get runsFilterAll => 'הכול';

  @override
  String get runsFilterClear => 'נקה מסננים';

  @override
  String get runsEmpty => 'אין הרצות תואמות';

  @override
  String get runsEmptyDescription =>
      'הרצות מופיעות כאן ברגע שסוכן מתחיל לעבוד.';

  @override
  String get runsLoadOlder => 'טען הרצות ישנות יותר';

  @override
  String get runsAllLoaded => 'אין הרצות ישנות יותר';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'לא ניתן לטעון הרצות ישנות יותר: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'הרצה ב-$conversation, $status, התחילה $started';
  }

  @override
  String get runsDurationRunning => 'פועלת';

  @override
  String get runEndCompleted => 'הושלמה';

  @override
  String get runEndError => 'נכשלה';

  @override
  String get runEndStoppedByUser => 'נעצרה על ידי אדם';

  @override
  String get runEndBudget => 'התקציב מוצה';

  @override
  String get runEndSilence => 'הפסיקה להגיב';

  @override
  String get runEndUsageLimit => 'מגבלת שימוש';

  @override
  String get runEndServerStopped => 'השרת נעצר';

  @override
  String get runEndArchived => 'נעצרה: השיחה שלה הועברה לארכיון';

  @override
  String get runDetailBack => 'כל ההרצות';

  @override
  String get runDetailNotFound => 'הרצה זו אינה זמינה';

  @override
  String get runDetailStarted => 'התחיל';

  @override
  String get runDetailEnded => 'הסתיים';

  @override
  String get runDetailDuration => 'משך';

  @override
  String get runDetailModel => 'מודל';

  @override
  String get runDetailEndReason => 'איך הסתיימה';

  @override
  String get runDetailConversation => 'שיחה';

  @override
  String get runDetailOpenConversation => 'פתח שיחה';

  @override
  String get runDetailError => 'שגיאה';

  @override
  String get runDetailSummary => 'סיכום';

  @override
  String get runDetailParent => 'הופעלה על ידי';

  @override
  String get runDetailChildren => 'הרצות שהפעילה';

  @override
  String get runDetailTranscript => 'תמלול';

  @override
  String get runDetailRawLog => 'יומן גולמי';

  @override
  String get runDetailLogPath => 'קובץ יומן';

  @override
  String get runDetailCopyLogPath => 'העתקת נתיב היומן';

  @override
  String get runDetailNoLog => 'הרצה זו לא כתבה יומן';

  @override
  String get runDetailLogTrimmed => 'השרת קיצץ שורות ישנות יותר';

  @override
  String get runDetailLogFailed => 'לא ניתן לקרוא את היומן';

  @override
  String get runDetailRecord => 'הרצה';

  @override
  String get agentsPanelViewLogs => 'הצגת לוגים';

  @override
  String get observabilityRunsButton => 'הרצות';

  @override
  String get paletteRuns => 'הרצות סוכנים';

  @override
  String get codeExecutionsTitle => 'הרצות קוד';

  @override
  String get codeExecutionsSubtitle =>
      'סקריפטים שהסוכנים הריצו בסביבת העבודה הזו, עם כל קריאת כלי שביצעו.';

  @override
  String get codeExecutionsEmpty => 'עדיין לא הורץ כאן סקריפט.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'אין סקריפטים שתואמים למסננים האלה.';

  @override
  String get codeExecutionsStatusFilter => 'תוצאה';

  @override
  String get codeExecutionsAllOutcomes => 'כל התוצאות';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תוצאות',
      two: 'שתי תוצאות',
      one: 'תוצאה אחת',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'סקריפטים מהרצה אחת';

  @override
  String get codeExecutionsScopeConversation => 'סקריפטים משיחה אחת';

  @override
  String get codeExecutionsShowAll => 'הצג הכול';

  @override
  String get codeExecutionUntitled => 'סקריפט ללא שם';

  @override
  String get codeExecutionRecord => 'הקלטה';

  @override
  String get codeExecutionBackToList => 'חזרה להרצות קוד';

  @override
  String get codeExecutionNotFound =>
      'הרצת הקוד הזו לא נמצאת בסביבת העבודה הזו. ייתכן שהוסרה יחד עם ההרצה שלה.';

  @override
  String get codeExecutionRefusedSpace =>
      'הסקריפט הזה רץ במרחב שאינכם יכולים לפתוח, ולכן ההקלטה שלו נשארת מוסתרת.';

  @override
  String get codeExecutionOpenRecord => 'פתח הקלטה';

  @override
  String get codeExecutionFactStarted => 'התחיל';

  @override
  String get codeExecutionFactDuration => 'משך';

  @override
  String get codeExecutionFactCalls => 'קריאות כלים';

  @override
  String get codeExecutionFactSurface => 'רץ דרך';

  @override
  String get codeExecutionSurfaceHarness => 'סוכן מובנה';

  @override
  String get codeExecutionSurfaceMcp => 'סוכן חיצוני';

  @override
  String get codeExecutionFactCpu => 'זמן מעבד';

  @override
  String get codeExecutionFactMemory => 'שיא זיכרון';

  @override
  String get codeExecutionOpenConversation => 'פתח שיחה';

  @override
  String get codeExecutionRunScripts => 'סקריפטים בהרצה הזו';

  @override
  String get codeExecutionScript => 'סקריפט';

  @override
  String get codeExecutionConsole => 'קונסולה';

  @override
  String get codeExecutionOutputTruncated => 'הפלט קוצר כדי להיכנס למה שנשמר.';

  @override
  String get codeExecutionNoPayload => 'הסקריפט והפלט שלו כבר לא נשמרים.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קריאות כלי',
      two: 'שתי קריאות כלי',
      one: 'קריאת כלי אחת',
      zero: 'קריאות כלים',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'הסקריפט לא קרא לכלים.';

  @override
  String get codeExecutionCallCompleted => 'הושלם';

  @override
  String get codeExecutionCallFailed => 'נכשל';

  @override
  String get codeExecutionCallDenied => 'נדחה';

  @override
  String get codeExecutionCallCancelled => 'בוטל';

  @override
  String get codeExecutionCallTimedOut => 'הזמן תם';

  @override
  String get codeExecutionCallUnknownTool => 'כלי לא מוכר';

  @override
  String get codeExecutionCallInvalidArgs => 'ארגומנטים לא תקינים';

  @override
  String get codeExecutionGateAllowed => 'מותר';

  @override
  String get codeExecutionGateApproved => 'אושר על ידי אדם';

  @override
  String get codeExecutionGateDenied => 'נדחה';

  @override
  String get codeExecutionGateNotReached => 'לא נבדק';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'המתין $duration לאדם';
  }

  @override
  String get codeExecutionCallArguments => 'ארגומנטים';

  @override
  String get codeExecutionCallResult => 'תוצאה';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'הוחזר $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count בייטים',
      two: 'שני בייטים',
      one: 'בייט אחד',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'הסקריפט זרק שגיאה ואף דבר לא תפס אותה.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'הסקריפט זרק $name ואף דבר לא תפס אותה.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'הסקריפט המתין למשהו שלעולם לא יסתיים.';

  @override
  String get codeExecutionEndedCpu => 'הסקריפט מיצה את זמן המעבד שלו.';

  @override
  String get codeExecutionEndedHeap => 'הסקריפט הגיע למגבלת הזיכרון שלו.';

  @override
  String get codeExecutionEndedOutput =>
      'הסקריפט כתב יותר פלט ממה שמותר לסקריפט.';

  @override
  String get codeExecutionEndedDeadline => 'הסקריפט אזל לו הזמן.';

  @override
  String get codeExecutionEndedCancelled => 'הסקריפט בוטל לפני שהסתיים.';

  @override
  String get codeExecutionEndedShutdown => 'השרת כובה בזמן שהסקריפט רץ.';

  @override
  String get codeExecutionEndedServerStopped =>
      'השרת נעצר בזמן שהסקריפט רץ. ההקלטה נסגרה כשהשרת הופעל מחדש.';

  @override
  String get codeExecutionEndedInternal =>
      'התוכנה שמריצה סקריפטים נכשלה מעצמה.';

  @override
  String get codeExecutionEndedStart =>
      'התוכנה שמריצה סקריפטים לא הצליחה להתחיל.';

  @override
  String get codeExecutionEndedLockdown =>
      'התוכנה שמריצה סקריפטים לא הצליחה לנעול את עצמה, ולכן הסקריפט לא רץ.';

  @override
  String get codeExecutionEndedExited =>
      'התוכנה שמריצה סקריפטים נעצרה לפני שהסקריפט הסתיים.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'התוכנה שמריצה סקריפטים הפרה את הכללים שלפיהם היא רצה ונעצרה.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'התוכנה שמריצה סקריפטים הפסיקה להגיב ונעצרה.';

  @override
  String get codeExecutionEndedHostError => 'השרת נכשל בזמן הרצת הסקריפט.';

  @override
  String get codeExecutionRunningNote =>
      'עדיין פועל. קריאות הכלים שלו מופיעות כאן עם סיומן, והתוצאה שלו מופיעה כשהוא מסתיים.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'סקריפטים של סביבת עבודה אחת משתמשים לכל היותר ב-$count מהם.',
      one: 'סקריפטים של סביבת עבודה אחת משתמשים לכל היותר באחד מהם.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'מטרה';

  @override
  String get wakeOriginGoalCheck => 'בדיקת מטרה';

  @override
  String get wakeOriginGoalReview => 'סקירת מטרה';

  @override
  String get wakeOriginSchedule => 'לוח זמנים';

  @override
  String get wakeOriginWatch => 'מעקב';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'תשובה משיחת ההורה',
      'other': 'תשובה מ-$agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'תשובה';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'הודעה משיחת ההורה',
      'other': 'הודעה מ-$agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'הודעה';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'עבודה שהסתיימה בשיחת ההורה',
      'other': 'עבודה שהסתיימה אצל $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'עבודה שהסתיימה';

  @override
  String get wakeOriginLimitReset => 'איפוס מגבלה';

  @override
  String get wakeOriginRecovery => 'שחזור';

  @override
  String get wakeOriginAssignment => 'הקצאה';

  @override
  String get wakeOriginPipelineStep => 'שלב בפייפליין';

  @override
  String get wakeOriginImprovementReview => 'סקירת שיפורים';

  @override
  String get wakeKindStopped => 'הוחזקה כי אדם עצר את ההרצה.';

  @override
  String get wakeKindAttempts => 'המסירה נכשלה שלוש פעמים.';

  @override
  String get wakeKindAgentDeleted => 'השיחה כבר לא קיימת.';

  @override
  String get wakeKindAgentNotDispatchable => 'שיחת-המשנה נסגרה.';

  @override
  String get wakeKindConversationArchived => 'השיחה הועברה לארכיון.';

  @override
  String get wakeKindPersonRemoved =>
      'האדם שבשמו היא פועלת עזב את סביבת העבודה.';

  @override
  String get wakeKindBudgetBlocked => 'תקציב חוסם הרצה.';

  @override
  String get wakeKindTakeOver => 'אדם השתלט על עץ העבודה.';

  @override
  String get wakeKindRateCapConversation =>
      'השיחה הזו התחילה 30 הרצות מהשכמות בשעה האחרונה.';

  @override
  String get wakeKindRateCapWorkspace =>
      'סביבת העבודה הזו התחילה 300 הרצות מהשכמות בשעה האחרונה.';

  @override
  String get wakeKindLiveRunNoInput =>
      'ההרצה החיה של הסוכן כאן אינה מקבלת קלט.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'ההרצה החיה של הסוכן כאן פועלת אחרת, לכן היא תתחיל הרצה משלה אחריה.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'ההרצה החיה של הסוכן כאן פועלת בשם אדם אחר, לכן היא תתחיל הרצה משלה אחריה.';

  @override
  String get wakeKindDispatchRefused => 'לא ניתן היה להתחיל את ההרצה.';

  @override
  String get wakeKindSandboxUnavailable =>
      'אין ארגז חול זמין להרצה לקריאה בלבד.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'הבאקאנד של הסוכן הזה לא יכול להשאיר הרצה לקריאה בלבד.';

  @override
  String get wakeKindServerStopped => 'הפעלה מחדש של השרת עצרה את ההרצה.';

  @override
  String get wakeKindServerRestarted => 'השרת הופעל מחדש במהלך הרצה של אדם.';

  @override
  String get wakeKindGuardFailed => 'בדיקה לפני המסירה נכשלה.';

  @override
  String get wakeKindLimit => 'ממתינה לאיפוס מגבלת השימוש של הספק.';

  @override
  String get wakeKindLimitRunLive => 'ממתינה לסיום ההרצה שנמצאת במגבלת השימוש.';

  @override
  String get wakeKindWakeMissed => 'הוחמצה בזמן שהשרת היה כבוי.';

  @override
  String get wakeKindPipelineRunEnded => 'הרצת הפייפליין שלה הסתיימה.';

  @override
  String get wakeKindGoalEnded => 'המטרה שלה הסתיימה.';

  @override
  String get wakeKindGoalBudgetExhausted => 'המטרה שלה ניצלה את התקציב שלה.';

  @override
  String get wakeKindGoalReviewStale => 'המטרה השתנתה מאז שהתבקשה הסקירה הזו.';

  @override
  String get wakeKindGoalPaused => 'המטרה שלה מושהית.';

  @override
  String get wakeKindGoalHeld => 'המטרה שלה מוחזקת.';

  @override
  String get wakeKindGoalStopped => 'המטרה שלה נעצרה.';

  @override
  String get wakeKindAskSettled => 'השאלה שהיא עונה עליה כבר נסגרה.';

  @override
  String get wakeKindRuleEnded => 'לוח הזמנים שלו הסתיים.';

  @override
  String get wakeKindUnknown => 'מסיבה שהגרסה הזו לא מזהה:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count השכמות ממתינות',
      two: 'שתי השכמות ממתינות',
      one: 'השכמה אחת ממתינה',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'לביצוע ב-$time';
  }

  @override
  String get wakeStripDueNow => 'לביצוע עכשיו';

  @override
  String get wakeStripHeld => 'מוחזקת';

  @override
  String wakeStripExpires(String time) {
    return 'פוקעת ב-$time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'ניסיון $attempt';
  }

  @override
  String get wakeStripCancel => 'ביטול השכמה';

  @override
  String get wakeStripDeliverNow => 'מסירה עכשיו';

  @override
  String get wakeStripResume => 'המשך';

  @override
  String get wakeStripDismiss => 'דחייה';

  @override
  String get wakeStripResumeAll => 'המשך הכול';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'רק האדם שההרצה שלו יכול להמשיך אותה.';

  @override
  String get wakeReceiptStarted => 'התחילה הרצה.';

  @override
  String get wakeReceiptPushed => 'נמסרה להרצה החיה.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'עדיין ממתינה. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'לא נמסרה. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'כבר נמסרה.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הומשכו $count השכמות.',
      two: 'הומשכו שתי השכמות.',
      one: 'הומשכה השכמה אחת.',
      zero: 'לא הומשך דבר.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'ההשכמה הזו פועלת בשם אדם אחר. רק הוא יכול למסור או להמשיך אותה.';

  @override
  String get wakeRefusalSettled => 'ההשכמה הזו כבר הסתיימה.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות מוחזקות',
      two: 'שתי הודעות מוחזקות',
      one: 'הודעה מוחזקת אחת',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'שליחת ההודעות המוחזקות';

  @override
  String get heldSteeringDelete => 'מחיקת ההודעה המוחזקת';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשלחו $count הודעות מוחזקות.',
      two: 'נשלחו שתי הודעות מוחזקות.',
      one: 'נשלחה הודעה מוחזקת אחת.',
      zero: 'לא הוחזק דבר.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'הפעיל את הבודק בגלל $countString פריטים ממתינים',
      'unnamed': 'הפעיל את הסוכן של השיחה הזו בגלל $countString פריטים ממתינים',
      'other': 'הפעיל את $agent בגלל $countString פריטים ממתינים',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'הפעיל את הבודק בגלל שני פריטים ממתינים',
      'unnamed': 'הפעיל את הסוכן של השיחה הזו בגלל שני פריטים ממתינים',
      'other': 'הפעיל את $agent בגלל שני פריטים ממתינים',
    });
    String _temp2 = intl.Intl.selectLogic(who, {
      'checker': 'הפעיל את הבודק',
      'unnamed': 'הפעיל את הסוכן של השיחה הזו',
      'other': 'הפעיל את $agent',
    });
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$_temp0',
      two: '$_temp1',
      one: '$_temp2',
    );
    return '$_temp3';
  }

  @override
  String workFeedWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'השכמה עבור הבודק לא נמסרה.',
      'unnamed': 'השכמה עבור הסוכן של השיחה הזו לא נמסרה.',
      'other': 'השכמה עבור $agent לא נמסרה.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'השכמה עבור הבודק הוחמצה בזמן שהשרת היה כבוי.',
      'unnamed': 'השכמה עבור הסוכן של השיחה הזו הוחמצה בזמן שהשרת היה כבוי.',
      'other': 'השכמה עבור $agent הוחמצה בזמן שהשרת היה כבוי.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'נקבע לוח זמנים עבור הסוכן של השיחה הזו.',
      'other': 'נקבע לוח זמנים עבור $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'לוח הזמנים של הסוכן של השיחה הזו הסתיים.',
      'other': 'לוח הזמנים של $agent הסתיים.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'פתיחת לוח הזמנים';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'הסוכן של השיחה הזו השאיר לעצמו הערה, במילים שלו:',
      'other': '$agent השאיר לעצמו הערה, במילים שלו:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'תזכורת שאדם הגדיר:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'הושהה במגבלת השימוש של $provider. המגבלה מתאפסת ב-$time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'הושהה במגבלת השימוש של $provider. ימשיך ב-$time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'המשיך אחרי מגבלת השימוש של $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'כבר לא ממתין למגבלת השימוש של $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'המשך';

  @override
  String get workFeedLimitParkCancel => 'ביטול';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'מצב שהועבר לסוכן של השיחה הזו לאחר דחיסה',
      'other': 'מצב שהועבר ל-$agent לאחר דחיסה',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'הצגת פרטים';

  @override
  String get workFeedHideDetails => 'הסתרת פרטים';

  @override
  String get workFeedCommandRefused => 'הפקודה נדחתה.';

  @override
  String get wakeRuleEndFired => 'הוא רץ פעם אחת.';

  @override
  String get wakeRuleEndExpired => 'הוא הגיע לתאריך הסיום שלו.';

  @override
  String get wakeRuleEndRunCap => 'הוא ניצל את ההרצות שלו.';

  @override
  String get wakeRuleEndCostCap => 'הוא הגיע למגבלת העלות שלו.';

  @override
  String get wakeRuleEndGoalEnded => 'המטרה שלו הסתיימה.';

  @override
  String get wakeRuleEndCancelled => 'הוא בוטל.';

  @override
  String get wakeRuleEndMemberRemoved => 'האדם שלו עזב את סביבת העבודה.';

  @override
  String get wakeRuleEndInvalidRow =>
      'לא ניתן היה לקרוא את ההגדרות השמורות שלו.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'המרווח קצר מדי. בחרו מרווח ארוך יותר.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'הזמן הזה קרוב מדי. בחרו זמן מאוחר יותר.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'שרשרת ההשכמות הזו ניצלה את ההרצות או את הזמן שלה.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'אי אפשר לקרוא את מה שהמעקב הזה היה עוקב אחריו.';

  @override
  String get wakeRuleRefusalExpiryRequired => 'הגדירו לזה סיום, למשל --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'לשיחה הזו כבר יש כמות מקסימלית של לוחות זמנים.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'לא ניתן להבין את הזמן.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'ההערה ארוכה מדי.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'הסיום רחוק מדי.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'מגבלת ההרצות, הימים או התקציב מחוץ לטווח.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'רק לולאה יכולה לבחור את הזמן הבא שלה.';

  @override
  String get wakeRuleRefusalWatchRefused => 'את זה אי אפשר לעקוב.';

  @override
  String get wakeRuleRefusalRuleEnded => 'לוח הזמנים הזה כבר הסתיים.';

  @override
  String get wakeRuleRefusalNotYours => 'לוח הזמנים הזה שייך למישהו אחר.';

  @override
  String get workRefusalUnknown => 'השרת דחה את זה:';

  @override
  String get goalRefusalAlreadyActive => 'לשיחה הזו כבר יש מטרה פעילה.';

  @override
  String get goalRefusalNotInReview => 'המטרה הזו לא ממתינה לסקירה.';

  @override
  String get goalRefusalEvidenceIncomplete => 'הראיות למטרה אינן שלמות.';

  @override
  String get goalRefusalClaimPending => 'הטענה שהמטרה הושלמה עדיין נבדקת.';

  @override
  String get goalRefusalNotActiveSegment => 'למטרה הזו אין מקטע שרץ.';

  @override
  String get goalRefusalNotYours =>
      'רק האדם שהתחיל את המטרה הזו יכול לעשות את זה.';

  @override
  String get goalRefusalNotPaused => 'השהו קודם את המטרה.';

  @override
  String get goalRefusalContractInvalid => 'אי אפשר לקרוא את החוזה של המטרה.';

  @override
  String get goalRefusalCommandInvalid => 'אי אפשר לקרוא את הפקודה /goal הזו.';

  @override
  String goalCardWorking(int segment) {
    return 'פועלת · מקטע $segment';
  }

  @override
  String get goalCardWaiting => 'ממתינה להשכמה הבאה שלה';

  @override
  String get goalCardVerifying => 'בודקת אם הושלמה';

  @override
  String goalCardLimitUntil(String time) {
    return 'הושהתה במגבלת השימוש · תמשיך ב-$time';
  }

  @override
  String get goalCardLimit => 'הושהתה במגבלת השימוש';

  @override
  String get goalCardPerson => 'נדרש אדם';

  @override
  String get goalCardByPerson => 'הושהתה על ידי אדם';

  @override
  String get goalCardNeedsReview =>
      'ממתינה לסקירה: היא אומרת שהושלמה, ואף אחד לא אישר את זה';

  @override
  String goalCardSegments(int run, int max) {
    return 'מקטע $run מתוך $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'מקטע $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent מתוך $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return 'נותרו $time';
  }

  @override
  String get goalCardOverdue => 'עבר את המועד שלה';

  @override
  String get goalCardDoneMeans => 'מתי זה נחשב כהושלם';

  @override
  String get goalCardChecks => 'בדיקות';

  @override
  String get goalCardCheckPassed => 'עבר';

  @override
  String goalCardCheckFailed(int code) {
    return 'נכשל · קוד יציאה $code';
  }

  @override
  String get goalCardCheckTimedOut => 'הזמן תם';

  @override
  String get goalCardCheckNotRerun => 'לא הורצה מחדש: דבר לא השתנה';

  @override
  String get goalCardCheckBroken => 'לא ניתן להריץ';

  @override
  String get goalCardCheckNotRun => 'עדיין לא הורצה';

  @override
  String get goalCardCriterionMet => 'התקיים';

  @override
  String get goalCardCriterionUnmet => 'לא התקיים';

  @override
  String get goalCardCriterionCannotTell => 'לא ניתן לדעת';

  @override
  String get goalCardVerdictPass => 'בדיקה אחרונה: הושלמה';

  @override
  String get goalCardVerdictFail => 'בדיקה אחרונה: לא הושלמה';

  @override
  String get goalCardVerdictCannotVerify => 'בדיקה אחרונה: לא ניתן היה לקבוע';

  @override
  String get goalCardConcerns => 'הסתייגויות';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'אומת על ידי $agent';
  }

  @override
  String get goalCardVerifiedBySelf => 'אומת על ידי הסוכן עצמו (ללא בודק נפרד)';

  @override
  String get goalCardClosedByPerson => 'נסגרה על ידי אדם ללא בדיקה שעברה';

  @override
  String get goalCardNoMachineCheck => 'אין בדיקה אוטומטית';

  @override
  String get goalCardAddCheck => 'הוספת בדיקה';

  @override
  String get goalCardOpen => 'פתיחת המטרה';

  @override
  String get goalCardApprove => 'אישור השלמה';

  @override
  String get goalCardApproveTitle => 'לסגור את המטרה הזו כהושלמה?';

  @override
  String get goalCardApproveBody =>
      'אף בדיקה לא אישרה את זה. אתם סוגרים אותה על פי דבריכם בלבד, והמטרה תרשום שאדם סגר אותה ללא אימות.';

  @override
  String get goalCardApproveConfirm => 'סגירה כהושלמה';

  @override
  String get goalCardResumeNotYours =>
      'המשך המטרה או הגדלת התקציב שלה שייכים למי שהתחיל אותה.';

  @override
  String get goalHoldDetailStalled => 'אין התקדמות במקטעים האחרונים שלה.';

  @override
  String get goalHoldDetailStalledWaiting => 'ממתינה, אחרי מקטעים ללא התקדמות.';

  @override
  String get goalHoldDetailVerificationFailed => 'הבדיקה האחרונה נכשלה.';

  @override
  String get goalHoldDetailCannotVerify =>
      'הבודק לא הצליח לקבוע אם היא הושלמה.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'אין ארגז חול זמין להרצת הבדיקות שלה.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'סוכן הבודק שלה אינו זמין. בחרו בודק אחר, ואז המשיכו.';

  @override
  String get goalHoldDetailCheckBroken => 'הבדיקה הזו לא יכולה לרוץ:';

  @override
  String get goalHoldDetailWakeSkipped => 'ההשכמה שלה לא נמסרה.';

  @override
  String get goalHoldDetailClaimPending => 'הטענה שהיא הושלמה ממתינה לבדיקה.';

  @override
  String get goalHoldDetailUnanswered =>
      'שאלה או בקשת אישור לאדם נותרו ללא מענה.';

  @override
  String get goalHoldDetailLimitParks =>
      'היא הושהתה במגבלות השימוש יותר מדי פעמים. בדקו אותה, ואז המשיכו.';

  @override
  String get goalHoldDetailInput => 'ממתינה לתשובה בשיחה.';

  @override
  String get slashHintGoal =>
      'עבודה לעבר מטרה עד להשלמתה. דגלים: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop => 'חזרה על משימה, בכל מרווח או בקצב של הסוכן';

  @override
  String get slashHintSchedule =>
      'הרצת משימה מאוחר יותר: in 2h, ב-09:00 או לפי cron';

  @override
  String get slashHintRefine => 'סקירת העבודה בשיחה הזו והצעת שיפורים';

  @override
  String get notifGoalCompleted => 'המטרה הושלמה';

  @override
  String get notifGoalFailed => 'המטרה נכשלה';

  @override
  String get notifGoalCancelled => 'המטרה בוטלה';

  @override
  String get notifGoalBudgetExhausted => 'המטרה ניצלה את התקציב שלה';

  @override
  String get notifGoalNeedsReview => 'מטרה ממתינה לסקירה שלכם';

  @override
  String get notifGoalNeedsPerson => 'מטרה זקוקה לכם';

  @override
  String get notifGoalOnHold => 'מטרה מוחזקת';

  @override
  String get notifWakeRuleEnded => 'לוח זמנים הסתיים';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דברים ממתינים לכם',
      two: 'שני דברים ממתינים לכם',
      one: 'דבר אחד ממתין לכם',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הוצעו $count שיפורים',
      two: 'הוצעו שני שיפורים',
      one: 'הוצע שיפור',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld => 'הרצת פייפליין מוחזקת במגבלת התקציב שלה';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'הוצאו $spent מתוך $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'מטרה ממתינה לסקירה';

  @override
  String get inboxGoalNeedsPerson => 'מטרה זקוקה לכם';

  @override
  String get inboxImprovementProposed => 'הוצע שיפור';

  @override
  String get improvementRefusalAlreadyDecided => 'מישהו כבר החליט בהצעה הזו.';

  @override
  String get improvementRefusalCampaignRequired =>
      'השינוי הזה לא עבר הערכה מול המיומנות הנוכחית, או שהמיומנות השתנתה אחרי המדידה. הריצו את ההערכה שוב.';

  @override
  String get improvementRefusalChangedSince =>
      'היעד השתנה מאז שההצעה הוצעה. דחו אותה ותנו לסוכן להציע שוב.';

  @override
  String get improvementRefusalTargetMissing =>
      'מה שההצעה הזו משנה כבר אינו קיים.';

  @override
  String get improvementRefusalCampaignState =>
      'אי אפשר להתחיל או לסיים את ההערכה במצבה הנוכחי.';

  @override
  String get improvementRefusalReviewCooldown =>
      'השיחה הזו נסקרה לאחרונה. נסו שוב מאוחר יותר.';

  @override
  String get improvementRefusalAdminRequired =>
      'רק מנהל סביבת העבודה יכול להחליט בהצעה הזו.';

  @override
  String get improvementKindMemoryFact => 'עובדה בזיכרון';

  @override
  String get improvementKindPolicy => 'מדיניות';

  @override
  String get improvementKindSkillEdit => 'שינוי מיומנות';

  @override
  String get improvementKindSkillNew => 'מיומנות חדשה';

  @override
  String get improvementScopeRepository => 'המאגר הזה';

  @override
  String get improvementScopeWorkspace => 'כל סביבת העבודה';

  @override
  String get improvementStatusProposed => 'הוצעה';

  @override
  String get improvementStatusAccepted => 'אושרה';

  @override
  String get improvementStatusRejected => 'נדחתה';

  @override
  String get improvementStatusRolledBack => 'הוחזרה לאחור';

  @override
  String get improvementStatusExpired => 'פגה';

  @override
  String get improvementOperationAdd => 'מוסיף';

  @override
  String get improvementOperationReplace => 'מחליף';

  @override
  String get improvementOperationRemove => 'מסיר';

  @override
  String scheduleTriggerOnce(String time) {
    return 'פעם אחת, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'כל $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'לפי הלוח $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced => 'כשהסוכן בוחר, בהפרש של 1 עד 60 דקות';

  @override
  String get scheduleTriggerPrChecks => 'כשהבדיקות של בקשת המשיכה יסתיימו';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'כשהבדיקות של $pr יסתיימו';
  }

  @override
  String get scheduleTriggerPrReview => 'כשבקשת המשיכה תקבל סקירה או תשובה';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'כש-$pr יקבל סקירה או תשובה';
  }

  @override
  String get scheduleTriggerPrMerged => 'כשבקשת המשיכה תמוזג';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'כש-$pr ימוזג';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'כשמשימה של הסביבה תסתיים או כשהסביבה תהיה מוכנה';

  @override
  String scheduleTriggerTicket(String id) {
    return 'כשהכרטיס $id יסתיים';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'כשהרצת הפייפליין $id תסתיים';
  }

  @override
  String get goalNextWaiting => 'היא תמשיך כשמה שהיא מחכה לו יגיע.';

  @override
  String get goalNextVerifying =>
      'כשהבדיקות והסקירה יסתיימו, היא תושלם או תמשיך לעבוד.';

  @override
  String get goalNextLimit => 'היא תמשיך כשמגבלת השימוש תתאפס.';

  @override
  String get goalNextPerson =>
      'היא תמשיך אחרי שמישהו יענה לשאלה או לבקשת האישור שלה.';

  @override
  String get goalNextByPerson => 'היא תישאר מושהית עד שמישהו ימשיך אותה.';

  @override
  String get goalNextNeedsReview =>
      'אשרו אותה כהושלמה, או המשיכו אותה כדי שתמשיך לעבוד.';

  @override
  String get goalNextWorking =>
      'היא תמשיך לעבוד, מקטע אחד בכל פעם, עד שתושלם או תגיע למגבלה.';

  @override
  String get goalContractAddCheck => 'הוספת בדיקה';

  @override
  String goalContractChecksFull(int max) {
    return 'למטרה יש לכל היותר $max בדיקות.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count מתוך $max בדיקות';
  }

  @override
  String get goalContractCheckTaskHint => 'שם משימה של הסביבה, למשל test';

  @override
  String get goalContractCheckCommandHint => 'פקודה, למשל make test';

  @override
  String get goalContractCheckWhere => 'היכן היא רצה';

  @override
  String get goalContractCheckInWorktree => 'בעץ העבודה';

  @override
  String get goalContractCheckInEnvironment => 'משימה של הסביבה';

  @override
  String get goalContractSecondsSuffix => 'שנ׳';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 עד $max שניות';
  }

  @override
  String get goalContractRemoveCheck => 'הסרת בדיקה';

  @override
  String get goalContractDoneMeans => 'מתי זה נחשב כהושלם';

  @override
  String get goalContractDoneMeansHelp =>
      'כל קריטריון הוא דבר אחד שסוקר יוכל לאשר.';

  @override
  String get goalContractCriterionHint => 'הערות השחרור מפרטות כל שינוי שמוזג';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'עד $max תווים.';
  }

  @override
  String get goalContractRemoveCriterion => 'הסרת קריטריון';

  @override
  String get goalContractAddCriterion => 'הוספת קריטריון';

  @override
  String goalContractCriteriaFull(int max) {
    return 'למטרה יש לכל היותר $max קריטריונים.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count מתוך $max קריטריונים';
  }

  @override
  String get goalContractChecks => 'בדיקות';

  @override
  String get goalContractChecksHelp =>
      'השרת מריץ את אלה כשהסוכן אומר שהוא סיים. מטרה בלי בדיקה נשענת על סקירה בלבד.';

  @override
  String get goalContractBoundaries => 'גבולות';

  @override
  String get goalContractBoundariesHint => 'לא משנים את ה-API הציבורי';

  @override
  String get goalContractStopWhen => 'לעצור ולשאול כש';

  @override
  String get goalContractStopWhenHint => 'מיגרציה תמחק נתונים';

  @override
  String get goalContractEditTitle => 'עריכת מה נחשב כהושלם';

  @override
  String get goalCheckerLabel => 'בודק';

  @override
  String get goalCheckerNone => 'בלי בודק נפרד';

  @override
  String get goalCheckerNoneWeaker =>
      'בלי בודק נפרד הסוכן סוקר את עבודתו שלו, וזה תופס פחות.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'למשל $agent: בודק מספק אחר נוטה פחות לחלוק את אותן נקודות עיוורון.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'בודק מספק אחר מסוכן המטרה נוטה פחות לחלוק את נקודות העיוורון שלו.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'הוצאו $spent מתוך $cap.';
  }

  @override
  String get raiseCapNewCap => 'המגבלה החדשה בדולרים';

  @override
  String raiseCapMustExceed(String cap) {
    return 'הזינו סכום גבוה מ-$cap.';
  }

  @override
  String get raiseCapConfirm => 'העלאת המגבלה';

  @override
  String goalPursuedBy(String agent) {
    return 'עובד עליה: $agent';
  }

  @override
  String get goalOpenConversation => 'פתיחת השיחה';

  @override
  String goalStarted(String time) {
    return 'התחילה ב-$time';
  }

  @override
  String get goalStopTitle => 'לעצור את המטרה הזו?';

  @override
  String get goalStopBody =>
      'הסוכן יפסיק לעבוד עליה לתמיד. העבודה שנעשתה עד כה נשארת בשיחה.';

  @override
  String get goalRaiseBudgetTitle => 'העלאת התקציב וחידוש ההרצה';

  @override
  String get goalRaiseBudgetAction => 'העלאת תקציב';

  @override
  String get goalSectionNow => 'עכשיו';

  @override
  String get goalFactSegments => 'מקטעים';

  @override
  String get goalFactMoney => 'הוצאה';

  @override
  String get goalFactDeadline => 'מועד אחרון';

  @override
  String get goalFactNoProgress => 'ללא התקדמות';

  @override
  String get goalNoDeadline => 'ללא';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, נותרו $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count המקטעים האחרונים לא הביאו התקדמות',
      two: 'שני המקטעים האחרונים לא הביאו התקדמות',
      one: 'המקטע האחרון לא הביא התקדמות',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'יעד';

  @override
  String get goalSectionContract => 'מה נחשב כהושלם';

  @override
  String get goalContractPauseFirst =>
      'השהו את המטרה כדי לשנות את מה שנחשב כהושלם או מי בודק אותה.';

  @override
  String get goalContractEdit => 'עריכה';

  @override
  String get goalCheckerChange => 'החלפת הבודק';

  @override
  String get goalContractNone => 'עדיין לא נכתב דבר. הסוכן מחליט מתי הוא סיים.';

  @override
  String get goalCheckerSelf => 'בלי בודק נפרד: הסוכן בודק את עבודתו שלו.';

  @override
  String goalCheckerIs(String agent) {
    return 'נבדקת על ידי $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'בעץ העבודה, עד $seconds שניות';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'משימה של הסביבה, עד $seconds שניות';
  }

  @override
  String get goalSectionVerification => 'אימות';

  @override
  String get goalNotVerifiedYet =>
      'עדיין לא אומתה. הסוכן עוד לא אמר שהיא הושלמה.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'סבב $round מתוך $total, $time';
  }

  @override
  String get goalVerificationClaim => 'מה הסוכן טוען';

  @override
  String get goalCheckOutputTail => 'פלט (השורות האחרונות)';

  @override
  String goalCheckExitCode(int code) {
    return 'עבר · קוד יציאה $code';
  }

  @override
  String get goalVerificationReview => 'סקירה';

  @override
  String get goalVerificationNoVerdict => 'עדיין אין סקירה.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'לוחות זמנים והשכמות';

  @override
  String get goalNoSchedules => 'אין לוח זמנים או השכמה ממתינה.';

  @override
  String get goalPendingWakes => 'השכמות ממתינות';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'המטרה הזו לא קיימת, או שהיא נמצאת במרחב שאין לכם הרשאה לפתוח.';

  @override
  String get scheduleStatusActive => 'פעיל';

  @override
  String get scheduleStatusPaused => 'מושהה';

  @override
  String get scheduleStatusEnded => 'הסתיים';

  @override
  String get scheduleWhenBusySkip => 'מדלג על הפעלה כשהסוכן עסוק';

  @override
  String get scheduleWhenBusyQueue => 'ממתין עד שהסוכן יתפנה';

  @override
  String get scheduleDeliverRun => 'מתחיל הרצה';

  @override
  String get scheduleDeliverNotify => 'רק מודיע';

  @override
  String get scheduleNew => 'לוח זמנים חדש';

  @override
  String get schedulesEmpty => 'אין לוחות זמנים או מעקבים';

  @override
  String get schedulesEmptyHint =>
      'הסוכנים קובעים אותם עם /loop ו-/schedule, או שאתם יכולים ליצור אחד.';

  @override
  String scheduleOwnedBy(String name) {
    return 'בעלים: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs הרצות',
      two: 'שתי הרצות',
      one: 'הרצה אחת',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips דילוגים',
      two: 'שני דילוגים',
      one: 'דילוג אחד',
      zero: 'בלי דילוגים',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'מסתיים $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'מוחזק מאז $time: השיחה נעצרה. הודעה בשיחה, או חידוש ההשכמות המוחזקות שלה, מאפשר לו לפעול.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'הבאה: $times';
  }

  @override
  String get schedulesTitle => 'לוחות זמנים';

  @override
  String get schedulesSubtitle =>
      'לוחות זמנים, לולאות ומעקבים שמעוררים סוכנים.';

  @override
  String get scheduleWhenLabel => 'מתי זה מופעל';

  @override
  String get scheduleWhenEvery => 'שוב ושוב, כל…';

  @override
  String get scheduleWhenCron => 'לפי לוח cron';

  @override
  String get scheduleWhenOnceIn => 'פעם אחת, אחרי…';

  @override
  String get scheduleWhenOnceAt => 'פעם אחת, בפעם הבאה ב…';

  @override
  String get scheduleDurationLabel => 'מרווח';

  @override
  String get scheduleDurationHelp =>
      'השתמשו ב-s, m, h או d, למשל 30m או 1h30m. חזרות הן לפחות 60 שניות זו מזו.';

  @override
  String get scheduleDurationInvalid => 'זה לא משך זמן, למשל 30m או 2h.';

  @override
  String get scheduleHour => 'שעה';

  @override
  String get scheduleMinute => 'דקה';

  @override
  String get scheduleCronLabel => 'Cron (דקה שעה יום חודש יום-בשבוע)';

  @override
  String get scheduleCronInvalid => 'זה לא ביטוי cron בן חמישה שדות שמופעל.';

  @override
  String get scheduleTimeInvalid =>
      'זו אינה שעה עתידית, כגון 09:00 או 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 עד $max ימים.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option אינו אפשרות.';
  }

  @override
  String get scheduleLimits => 'מגבלות';

  @override
  String get schedulePresetWeekdays => 'ימי חול בשעה 09:00';

  @override
  String get schedulePresetDaily => 'כל יום בשעה 09:00';

  @override
  String get schedulePresetHourly => 'כל שעה, בדיוק בשעה העגולה';

  @override
  String get scheduleZoneLabel => 'אזור זמן';

  @override
  String get scheduleZoneHelp => 'ריק פירושו אזור הזמן של סביבת העבודה.';

  @override
  String get scheduleZoneInvalid => 'זה לא אזור זמן, למשל Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'לוח זמנים חדש';

  @override
  String get scheduleSpaceLabel => 'מרחב';

  @override
  String get scheduleSpaceHint => 'בחרו מרחב';

  @override
  String get scheduleConversationLabel => 'שיחה';

  @override
  String get scheduleConversationHint => 'בחרו שיחה';

  @override
  String get scheduleNoteLabel => 'ממה כל הרצה מתחילה';

  @override
  String get scheduleNoteHint =>
      'סכמו מה השתנה במהלך הלילה וסמנו כל דבר שחסום.';

  @override
  String get scheduleExpiresInDays => 'מסתיים אחרי (ימים)';

  @override
  String get scheduleExpiresInDaysHelp => 'ריק: 30 ימים, עד 365 לכל היותר.';

  @override
  String get scheduleMaxRuns => 'מגבלת הרצות';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'ריק: בלי מגבלה, עד $max לכל היותר.';
  }

  @override
  String get scheduleCostCap => 'מגבלת עלות (בדולרים)';

  @override
  String get scheduleCostCapHelp => 'ריק: ברירת המחדל של סביבת העבודה.';

  @override
  String get scheduleWhenBusyLabel => 'אם הסוכן עסוק';

  @override
  String get scheduleWhenBusyDefault => 'ברירת המחדל לסוג הזה';

  @override
  String get scheduleDeliverLabel => 'בכל הפעלה';

  @override
  String get scheduleCreate => 'יצירת לוח זמנים';

  @override
  String get scheduleExtendTitle => 'הארכת לוח הזמנים הזה';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'הוא מסתיים ב-$current. הוא יכול להימשך עד $latest לכל היותר.';
  }

  @override
  String get scheduleExtendDays => 'הוספת ימים';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'הוא יכול להסתיים עד $latest לכל היותר.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 עד $max הרצות.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'לפחות דולר אחד ועד $max לכל היותר.';
  }

  @override
  String get scheduleExtend => 'הארכה';

  @override
  String get scheduleRemoveTitle => 'להסיר את לוח הזמנים הזה?';

  @override
  String get scheduleDeleteTitle => 'למחוק את לוח הזמנים הזה?';

  @override
  String get scheduleRemoveBody =>
      'הוא ייעלם מהרשימה. ההרצות שלו נשארות בשיחה.';

  @override
  String get scheduleDeleteBody =>
      'הוא יפסיק להופעל לתמיד. ההרצות שלו נשארות בשיחה.';

  @override
  String get scheduleRemove => 'הסרה';

  @override
  String get scheduleDelete => 'מחיקה';

  @override
  String get scheduleOwnerOnly => 'רק הבעלים שלו יכול להמשיך או להאריך אותו.';

  @override
  String get schedulesBackToList => 'כל לוחות הזמנים';

  @override
  String get scheduleNoteByAgent => 'הערה, שנכתבה על ידי הסוכן';

  @override
  String get scheduleNoteByPerson => 'הערה, שנכתבה על ידי אדם';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'הערה, נערכה לאחרונה על ידי $name';
  }

  @override
  String get scheduleNoNote => 'אין הערה.';

  @override
  String get schedulePause => 'השהיה';

  @override
  String get scheduleResume => 'המשך';

  @override
  String get scheduleOpenChainRoot => 'פתיחת הלוח הראשון בשרשרת הזו';

  @override
  String get scheduleSectionFacts => 'פרטים';

  @override
  String get scheduleFactConversation => 'מיקום';

  @override
  String get scheduleConversationUnknown => 'שיחה שאולי אינכם רואים';

  @override
  String get scheduleFactOwner => 'בעלים';

  @override
  String get scheduleNoOwner => 'אף אחד';

  @override
  String get scheduleFactNextFires => 'ההפעלות הבאות';

  @override
  String get scheduleFactNext => 'ההפעלה הבאה';

  @override
  String get scheduleFactHeld => 'מוחזק';

  @override
  String get scheduleFactLast => 'הופעל לאחרונה';

  @override
  String get scheduleFactRuns => 'הרצות';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הרצות, ללא מגבלה',
      two: 'שתי הרצות, ללא מגבלה',
      one: 'הרצה אחת, ללא מגבלה',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count מתוך $max הרצות';
  }

  @override
  String get scheduleFactSkips => 'דילוגים';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הפעלות דולגו',
      two: 'שתי הפעלות דולגו',
      one: 'הפעלה אחת דולגה',
      zero: 'אין',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'הוצאה';

  @override
  String get scheduleFactEnds => 'מסתיים';

  @override
  String get scheduleFactWhenBusy => 'אם הסוכן עסוק';

  @override
  String get scheduleFactDeliver => 'בכל הפעלה';

  @override
  String get scheduleFactChain => 'שרשרת';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs הרצות נותרו',
      two: 'שתי הרצות נותרו',
      one: 'הרצה אחת נותרה',
    );
    return '$_temp0 בשרשרת, שמסתיימת ב-$time';
  }

  @override
  String get scheduleFactCreated => 'נוצר';

  @override
  String get scheduleSectionHistory => 'השכמות והרצות אחרונות';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'ממתינה להתחלה';

  @override
  String get scheduleRunRunning => 'פועלת';

  @override
  String get scheduleRunCompleted => 'הסתיימה';

  @override
  String get scheduleRunFailed => 'נכשלה';

  @override
  String get scheduleNotFound =>
      'לוח הזמנים הזה לא קיים, או שהוא נמצא במרחב שאין לכם הרשאה לפתוח.';

  @override
  String get improvementCampaignTitle => 'הרצת הערכה';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'כל משימה רצה $repetitions פעמים',
      two: 'כל משימה רצה פעמיים',
      one: 'כל משימה רצה פעם אחת',
    );
    return '$_temp0 עם המיומנות הנוכחית ועם השינוי. ההוצאה לכל היותר $budget, והיא מחויבת לסביבת העבודה הזו.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'ההערכה מריצה את קורפוס המשימות עם המיומנות הנוכחית ועם השינוי, עד התקציב שתגדירו.';

  @override
  String get improvementCampaignUnavailable =>
      'אי אפשר להריץ הערכות בשרת הזה כרגע.';

  @override
  String get improvementCampaignCorpus => 'קורפוס';

  @override
  String get improvementCampaignProvider => 'ספק';

  @override
  String get improvementCampaignModel => 'מודל';

  @override
  String get improvementCampaignRepetitions => 'הרצות לכל משימה';

  @override
  String get improvementCampaignBudget => 'תקציב (בדולרים)';

  @override
  String improvementCampaignRange(int max) {
    return '1 עד $max.';
  }

  @override
  String get improvementCampaignStart => 'התחלת ההערכה';

  @override
  String get improvementRollbackTitle => 'להחזיר את השינוי הזה לאחור?';

  @override
  String get improvementRollbackBody =>
      'הטקסט שהוא החליף יחזור, כל עוד אף אחד לא שינה אותו מאז.';

  @override
  String get improvementRollback => 'החזרה לאחור';

  @override
  String get improvementRolledBackDone => 'הוחזר לאחור.';

  @override
  String get improvementNeedsAdmin =>
      'רק מנהל סביבת העבודה יכול להחליט בזה: השינוי משנה מיומנות או מדיניות לכל סביבת העבודה.';

  @override
  String get improvementAdminDecides =>
      'כמנהל, אתם מחליטים בזה: השינוי משנה מיומנות או מדיניות לכל סביבת העבודה.';

  @override
  String get improvementNeedsCampaign =>
      'הריצו הערכה שעוברת לפני שמקבלים את שינוי המיומנות הזה.';

  @override
  String get improvementsBackToList => 'כל ההצעות לשיפור';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'אישור';

  @override
  String get improvementAcceptedDone => 'אושר.';

  @override
  String get improvementReject => 'דחייה';

  @override
  String get improvementRejectedDone => 'נדחה.';

  @override
  String get improvementRunEvaluation => 'הרצת הערכה';

  @override
  String get improvementSectionChange => 'מה משתנה';

  @override
  String get improvementTarget => 'יעד';

  @override
  String improvementScopeLine(String scope) {
    return 'חל על: $scope';
  }

  @override
  String get improvementNewText => 'טקסט חדש';

  @override
  String get improvementRemovedText => 'טקסט שהוסר';

  @override
  String get improvementExpected => 'השפעה צפויה';

  @override
  String get improvementSectionEvidence => 'ראיות והחלטה';

  @override
  String get improvementNoEvidence => 'לא צורפו ראיות.';

  @override
  String get improvementEvidenceRuns => 'הרצות';

  @override
  String get improvementEvidenceMessages => 'הודעות';

  @override
  String improvementOpenMessage(int index) {
    return 'הודעה $index';
  }

  @override
  String get improvementEvidenceChecks => 'תוצאות בדיקה';

  @override
  String get improvementEvaluation => 'הערכה';

  @override
  String get improvementCampaignNone => 'עדיין לא נבדק.';

  @override
  String get improvementCampaignRunning => 'ההערכה פועלת.';

  @override
  String get improvementCampaignPassed =>
      'ההערכה עברה: היא רצה עד הסוף, והשינוי פתר לפחות כמה הרצות כמו המיומנות הנוכחית, וזה לא מוכיח שהוא טוב יותר. אפשר לאשר אותו.';

  @override
  String get improvementCampaignFailed =>
      'ההערכה לא עברה, או שהמיומנות השתנתה אחרי המדידה. הריצו אותה שוב, או דחו את השינוי.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status על ידי $name, $time';
  }

  @override
  String get improvementSomeone => 'מישהו';

  @override
  String improvementExpires(String time) {
    return 'פוקעת ב-$time אם אף אחד לא יחליט.';
  }

  @override
  String get improvementOpenApplied => 'פתיחת מה ששונה';

  @override
  String get improvementsTitle => 'הצעות לשיפור';

  @override
  String get improvementsSubtitle =>
      'שינויים שסוכנים הציעו לזיכרון, להערות, למדיניות ולמיומנויות שלהם.';

  @override
  String get improvementsEmpty => 'אין הצעות';

  @override
  String get improvementsEmptyHint =>
      'סוכנים מציעים שיפורים אחרי שסקרו את עבודתם, למשל עם /refine.';

  @override
  String get improvementRowNeedsAdmin => 'מנהל מחליט';

  @override
  String get improvementNotFound =>
      'ההצעה הזו לא קיימת, או שהיא נמצאת במרחב שאין לכם הרשאה לפתוח.';

  @override
  String get dispatchSettingsTitle => 'לוחות זמנים';

  @override
  String get dispatchLimitsLabel => 'מגבלות לוחות זמנים';

  @override
  String get dispatchLimitsSubtitle =>
      'תקרות על כמות לוחות הזמנים והמעקבים שסוכנים רשאים להחזיק, וברירות המחדל שלהם.';

  @override
  String dispatchLimitRange(int max) {
    return '1 עד $max';
  }

  @override
  String get dispatchLimitPerConversation => 'לכל שיחה';

  @override
  String get dispatchLimitPerConversationHelp =>
      'לוחות זמנים פעילים או מושהים שמותר לשיחה אחת להחזיק.';

  @override
  String get dispatchLimitPerWorkspace => 'בסביבת העבודה';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'לוחות זמנים פעילים או מושהים בכל סביבת העבודה.';

  @override
  String get dispatchLimitCostCap => 'מגבלת עלות ברירת מחדל (בדולרים)';

  @override
  String get dispatchLimitCostCapHelp =>
      'מה לוח זמנים רשאי להוציא בסך הכול כשלא הוגדרה לו מגבלה משלו.';

  @override
  String get dispatchLimitZone => 'אזור זמן';

  @override
  String get dispatchLimitZoneHelp =>
      'האזור שבו נקראים לוחות cron כשהם לא מציינים אזור, וכן אזור הזמן של התקציר היומי.';

  @override
  String get dispatchUnattendedLabel => 'כשאף אחד לא עונה';

  @override
  String get dispatchUnattendedSubtitle =>
      'כמה זמן הרצה שהשרת התחיל ממתינה לאדם, ומתי יוצא התקציר היומי של מה שממתין.';

  @override
  String get dispatchUnattendedExpiry => 'בקשות ממתינות (שעות)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'אחרי זמן זה, אישור נחשב כדחייה ושאלה נחשבת כלא נענתה. מטרות שהוגדרו להניח תשובה לשאלותיהן עונות לעצמן אחרי 10 דקות.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min עד $max שעות';
  }

  @override
  String get dispatchDigestHour => 'התקציר היומי בשעה (שעה)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'ב-$zone, אזור הזמן שלמעלה.';
  }

  @override
  String get dispatchDigestHourRange => '0 עד 23';

  @override
  String get goalRecordCrumb => 'מטרה';

  @override
  String get goalNodeNeedsObjective => 'כתבו את היעד.';

  @override
  String get goalNodeContractInvalid =>
      'לחוזה יש שדה שחורג מהמגבלה שלו; הוא לא יישמר עד לתיקון.';

  @override
  String get goalNodeBudget => 'תקציב (בדולרים)';

  @override
  String get goalNodeBudgetHelp =>
      'הסכום המקסימלי שהמטרה רשאית להוציא. כשהוא נגמר, המטרה מוחזקת לטיפול אדם.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'שדה חובה: יותר מ-0, ועד $max.';
  }

  @override
  String get goalNodeMaxRuns => 'מגבלת מקטעים';

  @override
  String get goalNodeMaxRunsHelp =>
      'אופציונלי. מספר המקטעים (הרצות של סוכן) המקסימלי שהמטרה רשאית לקחת.';

  @override
  String get goalNodeDeadline => 'מועד אחרון (שעות)';

  @override
  String get goalNodeDeadlineHelp =>
      'אופציונלי. שעות מהרגע שבו השלב מתחיל את המטרה.';

  @override
  String goalNodeRange(int max) {
    return '1 עד $max, או ריק.';
  }

  @override
  String get goalNodeContract => 'חוזה';

  @override
  String get goalNodeContractHelp =>
      'מה נחשב כהושלם: קריטריונים שהסוקר בודק, ופקודות שחייבות לעבור.';

  @override
  String get nodeConfigObjective => 'יעד';

  @override
  String pipelineRunGoalStep(String step) {
    return 'השלב $step מקדם מטרה';
  }

  @override
  String get pipelineRunOpenGoal => 'פתיחת המטרה';

  @override
  String get pipelineRunHeldBudget =>
      'ההרצה מוחזקת: היא הגיעה לתקרת העלות שלה.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'ההרצה מוחזקת ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'הוצאו $spent מתוך $cap. העלו את המגבלה וההרצה תמשיך.';
  }

  @override
  String get pipelineRunRaiseCap => 'העלאת מגבלה';

  @override
  String get pipelineRunRaiseCapTitle => 'העלאת תקרת העלות של ההרצה';

  @override
  String get pipelineRunCapRaised => 'המגבלה הועלתה. ההרצה תמשיך בקרוב.';

  @override
  String get goalLaunchChecks => 'בדיקות';

  @override
  String get goalLaunchChecksHelp =>
      'פקודות שחייבות לעבור לפני שהמטרה יכולה להסתיים. אופציונלי.';

  @override
  String get goalLaunchFresh => 'התחלת כל מקטע מחדש';

  @override
  String get goalLaunchFreshHelp =>
      'כל הרצה מתחילה בלי היסטוריית השיחה, רק מהמטרה ומהפתקים שלה.';

  @override
  String get goalLaunchAssume => 'לענות על שאלותיה בעצמה כששאף אחד לא עונה';

  @override
  String get goalLaunchAssumeHelp =>
      'אחרי 10 דקות בלי תשובה, הסוכן יציין את ההנחה שלו וימשיך, אם תנאי העצירה מאפשרים זאת.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'המשיכה ב-$time אחרי מגבלת השימוש של $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'בוטלה ב-$time. היא לא המשיכה אחרי מגבלת השימוש של $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'פגה ב-$time בלי להמשיך אחרי מגבלת השימוש של $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'לא המשיכה אחרי מגבלת השימוש של $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'הפקודה /$command נדחתה.';
  }

  @override
  String get improvementRefusalQueued => 'סקירה של השיחה הזו כבר ממתינה לרוץ.';

  @override
  String get workRefusalWakeQueueFull =>
      'כבר ממתינות כאן יותר מדי השכמות. נסו שוב אחרי שחלקן ירוצו.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person העלה את מגבלת ההוצאה של ההרצה מ-$oldCap ל-$newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'אדם';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'שינוי מאושר למיומנות $skill לא יכול היה להסתיים, כי המיומנות השתנתה בינתיים. ההצעה הוחזרה לאחור.';
  }

  @override
  String get workFeedOpenImprovement => 'פתיחת הצעה לשיפור';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות מוחזקות במגבלת השימוש',
      two: 'שתי הודעות מוחזקות במגבלת השימוש',
      one: 'הודעה אחת מוחזקת במגבלת השימוש',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'ההודעות האלה יישלחו כשהאדם שעבורו ההרצה פועלת ימשיך אותה. אם לא תימשך תוך 7 ימים מאיפוס המגבלה, הן יוחזקו עבור אותו אדם.';

  @override
  String get wakeKindRuleFolded =>
      'אירוע מאוחר יותר של אותו מעקב תפס את מקומו.';

  @override
  String goalCardWaitingNext(String time) {
    return 'ממתינה למה שהגדירה · תבדוק שוב עד $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'הזינו לכל היותר $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'המגבלה היא עכשיו $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'מתוזמנת';

  @override
  String get scheduleWakeReasonWatch => 'מעקב';

  @override
  String get scheduleWakeReasonLimitReset => 'אחרי מגבלת שימוש';

  @override
  String get scheduleWakeStatePending => 'ממתינה';

  @override
  String get scheduleWakeStateHeld => 'מוחזקת';

  @override
  String get scheduleWakeStateClaimed => 'מתחילה';

  @override
  String get scheduleWakeStateDelivered => 'נמסרה';

  @override
  String get scheduleWakeStateSkipped => 'דולגה';

  @override
  String get scheduleWakeStateExpired => 'פגה';

  @override
  String get scheduleWakeStateCancelled => 'בוטלה';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'קוד יציאה $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אירועים',
      two: 'שני אירועים',
      one: 'אירוע אחד',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'עדיין אין השכמות.';

  @override
  String get scheduleWakesOlder => 'הצגת ישנות יותר';

  @override
  String get improvementCandidateStaged =>
      'המיומנות המוצעת נשמרת כגרסה נפרדת. הערכתה משאירה את המיומנות החיה ללא שינוי, והמיומנות משתנה רק כשההצעה מאושרת.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'היא תמשיך כשמה שהיא מחכה לו יגיע, או תבדוק שוב ב-$time אם שום דבר לא הגיע.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'הודעות שהשהיה במגבלת השימוש מחזיקה אי אפשר לשלוח ידנית בזמן שהיא ממתינה.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'הודעות שהשהיה במגבלת השימוש מחזיקה אי אפשר לשלוח ידנית בזמן שהיא ממתינה. המגבלה מתאפסת ב-$time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'המגבלה מתאפסת ב-$time. ההודעות האלה יישלחו כשהאדם שעבורו ההרצה פועלת ימשיך אותה.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'מאת $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'מאת מישהו אחר';

  @override
  String get heldSteeringOnlyWriterSends =>
      'רק האדם שכתב הודעה מוחזקת יכול לשלוח אותה.';

  @override
  String get steeringRefusalNotYours =>
      'ההודעות המוחזקות האלה של אחרים. רק האדם שכתב הודעה יכול לשלוח אותה.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'ב-$pairedRuns הרצות מזווגות',
      two: 'בשתי הרצות מזווגות',
      one: 'בהרצה מזווגת אחת',
    );
    return '$_temp0, השינוי פתר $candidateSolved והמיומנות הנוכחית פתרה $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משימות נעשו גרועות יותר עם השינוי.',
      two: 'שתי משימות נעשו גרועות יותר עם השינוי.',
      one: 'משימה אחת נעשתה גרועה יותר עם השינוי.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משימות עלו יותר עם השינוי.',
      two: 'שתי משימות עלו יותר עם השינוי.',
      one: 'משימה אחת עלתה יותר עם השינוי.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הרצות נתקלו בשגיאה במנגנון ההרצה.',
      two: 'שתי הרצות נתקלו בשגיאה במנגנון ההרצה.',
      one: 'הרצה אחת נתקלה בשגיאה במנגנון ההרצה.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete => 'ההערכה לא רצה עד הסוף.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'פוקעת ב-$time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person השהה את לוח הזמנים של הסוכן של השיחה הזו.',
      'other': '$person השהה את לוח הזמנים של $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'רק האדם שהפעיל את הפייפליין יכול לאשר את השלמת המטרה הזו.';

  @override
  String get goalCardObjective => 'היעד';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent מתוך $cap, כולל כל לוח זמנים בשרשרת';
  }

  @override
  String get ccLoading => 'טוען';

  @override
  String get ccProgress => 'התקדמות';

  @override
  String get ccBreadcrumb => 'נתיב ניווט';

  @override
  String get ccDialog => 'תיבת דו-שיח';

  @override
  String get ccResize => 'שינוי גודל';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (לא אומת)';
  }

  @override
  String prRowSelect(String title) {
    return 'בחר $title';
  }

  @override
  String get prTableSelectAll => 'בחר את כל בקשות המשיכה';

  @override
  String get generalSectionWakes => 'השכמות';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count השכמות',
      two: 'שתי השכמות',
      one: 'השכמה אחת',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מושהים',
      two: '2 מושהים',
      one: '1 מושהה',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'הופעל על ידי $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ממצאים',
      two: 'שני ממצאים',
      one: 'ממצא אחד',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count באגים',
      two: 'שני באגים',
      one: 'באג אחד',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count פתוחים';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status על ידי $actor';
  }

  @override
  String get documents => 'מסמכים';

  @override
  String get documentsRecent => 'אחרונים';

  @override
  String get documentsMine => 'המסמכים שלי';

  @override
  String get documentsSharedWithMe => 'שותפו איתי';

  @override
  String get documentsRecentlyDeleted => 'נמחקו לאחרונה';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'מסמך חדש';

  @override
  String get documentsNewCanvas => 'קנבס חדש';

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
  String get documentsPinned => 'מוצמדים';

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
  String get documentShare => 'שיתוף';

  @override
  String get documentShareMenu => 'שיתוף…';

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
  String get documentDelete => 'מחק';

  @override
  String get documentRestore => 'שחזר';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'עריכה';

  @override
  String get documentEditorSplit => 'מפוצל';

  @override
  String get documentEditorPreview => 'תצוגה מקדימה';

  @override
  String get documentSaving => 'שומר…';

  @override
  String get documentSaved => 'נשמר';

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
  String get documentCanvasToolSelect => 'בחירה';

  @override
  String get documentCanvasToolHand => 'יד';

  @override
  String get documentCanvasToolDraw => 'ציור';

  @override
  String get documentCanvasToolEraser => 'מחק';

  @override
  String get documentCanvasToolArrow => 'חץ';

  @override
  String get documentCanvasToolText => 'טקסט';

  @override
  String get documentCanvasToolRectangle => 'מלבן';

  @override
  String get documentCanvasToolEllipse => 'אליפסה';

  @override
  String get documentCanvasToolDiamond => 'מעוין';

  @override
  String get documentCanvasToolLine => 'קו';

  @override
  String get documentCanvasToolLaser => 'מצביע לייזר';

  @override
  String get documentCanvasToolFill => 'מילוי';

  @override
  String get documentCanvasToolEmbed => 'הטמעה';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name גדול מדי. הלוח מקבל קבצים בגודל של עד $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מעלה $count קבצים',
      many: 'מעלה $count קבצים',
      two: 'מעלה שני קבצים',
      one: 'מעלה קובץ אחד',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים הועלו',
      many: '$count קבצים הועלו',
      two: 'שני קבצים הועלו',
      one: 'קובץ אחד הועלה',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent מתוך $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'בהמתנה';

  @override
  String get documentCanvasUploadPaused => 'הועבר להשהיה';

  @override
  String get documentCanvasUploadPause => 'השהיית העלאה';

  @override
  String get documentCanvasUploadResume => 'המשך העלאה';

  @override
  String get documentCanvasUploadCancel => 'ביטול העלאה';

  @override
  String get documentCanvasToolLock => 'השאר כלי פעיל לאחר ציור';

  @override
  String get documentCanvasMoreTools => 'כלים נוספים';

  @override
  String get documentCanvasMoreActions => 'פעולות נוספות';

  @override
  String get documentCanvasStyle => 'סגנון';

  @override
  String get documentCanvasOrder => 'סדר';

  @override
  String get documentCanvasBringToFront => 'הבא לחזית';

  @override
  String get documentCanvasBringForward => 'הבא קדימה';

  @override
  String get documentCanvasSendBackward => 'שלח אחורה';

  @override
  String get documentCanvasSendToBack => 'שלח לרקע';

  @override
  String get documentCanvasAlign => 'יישור';

  @override
  String get documentCanvasAlignLeft => 'יישר לשמאל';

  @override
  String get documentCanvasAlignCenterHorizontal => 'מרכז אופקית';

  @override
  String get documentCanvasAlignRight => 'יישר לימין';

  @override
  String get documentCanvasAlignTop => 'יישר למעלה';

  @override
  String get documentCanvasAlignCenterVertical => 'מרכז אנכית';

  @override
  String get documentCanvasAlignBottom => 'יישר למטה';

  @override
  String get documentCanvasDistributeHorizontal => 'חלק אופקית';

  @override
  String get documentCanvasDistributeVertical => 'חלק אנכית';

  @override
  String get documentCanvasGroup => 'קבץ';

  @override
  String get documentCanvasUngroup => 'פרק קבוצה';

  @override
  String get documentCanvasLink => 'קישור';

  @override
  String get documentCanvasLock => 'נעל';

  @override
  String get documentCanvasUnlock => 'בטל נעילה';

  @override
  String get documentCanvasStrokeColor => 'צבע קו';

  @override
  String get documentCanvasBackgroundColor => 'צבע רקע';

  @override
  String get documentCanvasColorTransparent => 'שקוף';

  @override
  String get documentCanvasOpacity => 'אטימות';

  @override
  String get documentCanvasSolid => 'מלא';

  @override
  String get documentCanvasStrokeWidth => 'עובי קו';

  @override
  String get documentCanvasWidthThin => 'דק';

  @override
  String get documentCanvasWidthMedium => 'בינוני';

  @override
  String get documentCanvasWidthBold => 'עבה';

  @override
  String get documentCanvasWidthExtraBold => 'עבה במיוחד';

  @override
  String get documentCanvasStrokeStyle => 'סגנון קו';

  @override
  String get documentCanvasStrokeDashed => 'מקווקו';

  @override
  String get documentCanvasStrokeDotted => 'מנוקד';

  @override
  String get documentCanvasEdges => 'פינות';

  @override
  String get documentCanvasSharp => 'חדות';

  @override
  String get documentCanvasRound => 'מעוגל';

  @override
  String get documentCanvasArrowType => 'סוג חץ';

  @override
  String get documentCanvasArrowSharpElbow => 'מרפק חד';

  @override
  String get documentCanvasArrowheadStart => 'ראש חץ בהתחלה';

  @override
  String get documentCanvasArrowheadEnd => 'ראש חץ בסוף';

  @override
  String get documentCanvasArrowheadNone => 'ללא';

  @override
  String get documentCanvasArrowheadBar => 'פס';

  @override
  String get documentCanvasArrowheadDot => 'נקודה';

  @override
  String get documentCanvasArrowheadTriangle => 'משולש';

  @override
  String get documentCanvasFont => 'גופן';

  @override
  String get documentCanvasFontNormal => 'רגיל';

  @override
  String get documentCanvasFontCode => 'קוד';

  @override
  String get documentCanvasFontSize => 'גודל גופן';

  @override
  String get documentCanvasSizeSmall => 'קטן';

  @override
  String get documentCanvasSizeMedium => 'בינוני';

  @override
  String get documentCanvasSizeLarge => 'גדול';

  @override
  String get documentCanvasSizeExtraLarge => 'גדול במיוחד';

  @override
  String get documentCanvasTextAlign => 'יישור טקסט';

  @override
  String get documentCanvasTextAlignCenter => 'מרכז';

  @override
  String get documentCanvasTextAlignMiddle => 'מרכז אנכית';

  @override
  String get documentCanvasLinkEdit => 'ערוך קישור';

  @override
  String get documentCanvasFindHint => 'חפש בלוח';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current מתוך $total';
  }

  @override
  String get documentCanvasFindNoResults => 'אין תוצאות';

  @override
  String get documentCanvasFindPrevious => 'התאמה קודמת';

  @override
  String get documentCanvasFindNext => 'התאמה הבאה';

  @override
  String get documentCanvasMinimap => 'מפת ניווט';

  @override
  String get documentCanvasMinimapShow => 'הצג מפת ניווט';

  @override
  String get documentCanvasMinimapHide => 'הסתר מפת ניווט';

  @override
  String get documentCanvasExitZenMode => 'צא ממצב ריכוז';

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
  String get documentRoleOwner => 'בעלים';

  @override
  String get documentRoleEditor => 'עורך';

  @override
  String get documentRoleViewer => 'צופה';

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
      'המסמך השתנה במקום אחר בזמן שערכת אותו. בחר איזו גרסה לשמור.';

  @override
  String get documentConflictKeepMine => 'שמור את הגרסה שלי';

  @override
  String get documentConflictLoadLatest => 'טען את הגרסה העדכנית';

  @override
  String get documentSaveFailed => 'לא נשמר';

  @override
  String documentBlockHeading(int level) {
    return 'כותרת $level';
  }

  @override
  String get documentBlockCallout => 'הערה מודגשת';

  @override
  String get documentImagesFileType => 'תמונות';

  @override
  String get documentIconFileText => 'מסמך';

  @override
  String get documentIconWorkflow => 'תהליך';

  @override
  String get documentIconRocket => 'השקה';

  @override
  String get documentIconLayers => 'ארכיטקטורה';

  @override
  String get documentIconCode => 'קוד';

  @override
  String get documentIconTerminal => 'טרמינל';

  @override
  String get documentIconCpu => 'מחשוב';

  @override
  String get documentIconNetwork => 'רשת';

  @override
  String get documentIconBug => 'באג';

  @override
  String get documentIconShield => 'אבטחה';

  @override
  String get documentIconKeyRound => 'מפתחות';

  @override
  String get documentIconCompass => 'מפת דרכים';

  @override
  String get documentIconBookMarked => 'מדריך';

  @override
  String get documentIconNotebookText => 'הערות';

  @override
  String get documentIconLightbulb => 'רעיון';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'סוכן';

  @override
  String get documentIconTarget => 'יעד';

  @override
  String get documentIconFlag => 'אבן דרך';

  @override
  String get documentIconFlame => 'חם';

  @override
  String get documentIconTrophy => 'הישג';

  @override
  String get documentIconUsers => 'צוות';

  @override
  String get documentIconFolder => 'אוסף';

  @override
  String get documentIconGlobe => 'ציבורי';

  @override
  String get triggerEventReviewBecameStale => 'הסקירה התיישנה';

  @override
  String get triggerReviewBecameStaleHelp =>
      'קומיטים חדשים ביטלו סקירת PR פעילה.';

  @override
  String get reviewSeverityCritical => 'קריטי';

  @override
  String get reviewSeverityMajor => 'חמור';

  @override
  String get reviewSeverityMinor => 'קל';

  @override
  String get reviewSeverityTrivial => 'שולי';

  @override
  String get reviewSeverityInfo => 'מידע';

  @override
  String get reviewVerdictShip => 'לאשר';

  @override
  String get reviewVerdictHold => 'להמתין';

  @override
  String get reviewVerdictBlock => 'לחסום';

  @override
  String get reviewSuggestedChange => 'שינוי מוצע';

  @override
  String get reviewFilters => 'מסננים';

  @override
  String get reviewClearFilters => 'נקה';

  @override
  String get reviewFindingReply => 'השב';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'תכונות שאפשר לנסות לפני שהן מוכנות. לכל אחת מוצג מה קורה לעבודה שלך כשהיא כבויה.';

  @override
  String get settingsLabsEmptyTitle => 'אין כרגע מה לנסות';

  @override
  String get settingsLabsEmptyDescription =>
      'תכונה שעדיין נבדקת מופיעה כאן עם המתג שלה. כל מה שיש בגרסה הזאת כבר פעיל אצל כולם.';

  @override
  String get settingsLabsStageAlpha => 'אלפא';

  @override
  String get settingsLabsStageBeta => 'בטא';

  @override
  String get settingsMaintenance => 'תחזוקה';

  @override
  String get settingsMaintenanceDescription =>
      'אבחון ופרטיות, גיבויים והבנייה שהשרת הזה מריץ.';

  @override
  String settingsChangedCount(int count) {
    return '$count שונו';
  }

  @override
  String get settingsRestoreDeviceDefaults => 'שחזור ברירות המחדל של המכשיר';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'לשחזר את ברירות המחדל של המכשיר?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'שחזור ברירות המחדל';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'כל ההגדרות כאן כבר בברירת המחדל שלהן.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'ה-sandboxing יופעל שוב עם ה-backend שנבחר אוטומטית, המחשב יישאר ער בזמן שהסוכנים פועלים, והרישום ייכבה. דיווחי קריסות ושיתוף ה-diff יישארו כפי שהגדרת. ישתנה רק במכשיר הזה.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'סמל המגש יוצג שוב, סגירת החלון תשאיר את האפליקציה פועלת, והפעלה בעת כניסה למערכת תפתח את החלון. ההפעלה של האפליקציה בעת כניסה למערכת לא תשתנה. ישתנה רק במכשיר הזה.';

  @override
  String get settingsDesktopAppOnly => 'זמין באפליקציית שולחן העבודה.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'התקן את libmpv במחשב הזה והפעל מחדש את האפליקציה כדי לבחור איפה יתנגן הצליל.';

  @override
  String get settingsUpdatesComeWithSite =>
      'הדפדפן מריץ את הגרסה שהאתר הזה מציע, ולכן העדכונים מגיעים כשהאתר מתעדכן.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'חסימת תוכן פועלת בקורא המובנה של אפליקציית שולחן העבודה.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'הקורא המובנה אינו זמין כאן. מאמרים נפתחים בדפדפן שלך.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'הפעל חסימת מודעות ומעקבים כדי להשתמש ברשימות סינון.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'הפעל חסימת מודעות ומעקבים כדי לבחור אתרים מהימנים.';

  @override
  String get notificationsOffSoundReason => 'הפעל התראות כדי לבחור צליל.';

  @override
  String get notificationsOffScheduleReason =>
      'הפעל התראות כדי לקבוע מתי הן מגיעות.';

  @override
  String get notificationsOffEventsReason =>
      'הפעל התראות כדי לבחור אילו אירועים יתריעו לך.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted מתוך $total מושתקים';
  }

  @override
  String get notificationsQuietHoursWindow => 'שעות';

  @override
  String get notificationsQuietHoursWindowHint => 'התחלה וסיום, בשעון 24 שעות.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'רק מנהל סביבת עבודה יכול להזמין חברים.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'הוסף חשבון שני כדי להגדיר רוטציה.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'הפעל sandboxing כדי לבחור backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull Request מוכן לבדיקה';

  @override
  String get settingsPreviewSampleBody =>
      'שני סוכנים סיימו את השינויים שלהם וכל הבדיקות עברו.';

  @override
  String get settingsPreviewSampleCaption => 'ממתין לבודק אחד';

  @override
  String get settingsSearchHint => 'חיפוש בהגדרות';

  @override
  String settingsSearchNoResults(String query) {
    return 'אין הגדרה התואמת ל-“$query”.';
  }

  @override
  String get settingsSearchClear => 'ניקוי החיפוש';

  @override
  String get scmMenuPull => 'משיכה';

  @override
  String get scmMenuPush => 'דחיפה';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'קומיט של השינויים ב-staging';

  @override
  String get scmMenuCommitAll => 'קומיט של כל השינויים';

  @override
  String get scmMenuUndoLastCommit => 'ביטול הקומיט האחרון';

  @override
  String get scmMenuAmend => 'תיקון הקומיט האחרון';

  @override
  String get scmMenuAmendStaged => 'תיקון הקומיט עם השינויים ב-staging';

  @override
  String get scmMenuAmendAll => 'תיקון הקומיט עם כל השינויים';

  @override
  String get scmMenuCopyPatch => 'העתקה כ-patch';

  @override
  String get scmMenuPullPush => 'משיכה ודחיפה';

  @override
  String get scmMenuSync => 'סנכרון';

  @override
  String get scmMenuPullRebase => 'משיכה (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'ענף';

  @override
  String get scmMenuMerge => 'מיזוג…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'יצירה…';

  @override
  String get scmMenuRename => 'שינוי שם…';

  @override
  String get scmMenuDelete => 'מחיקה…';

  @override
  String get scmMenuDeleteRemote => 'מחיקה מהמרוחק…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (כולל קבצים שאינם במעקב)';

  @override
  String get scmMenuStashStaged => 'Stash של השינויים ב-staging';

  @override
  String get scmMenuStashApplyLatest => 'החלת ה-stash האחרון';

  @override
  String get scmMenuStashApply => 'החלה…';

  @override
  String get scmMenuStashPopLatest => 'Pop של ה-stash האחרון';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'מחיקה…';

  @override
  String get scmMenuStashDropAll => 'מחיקת כל ה-stash…';

  @override
  String get scmPickMergeBranch => 'בחירת ענף למיזוג';

  @override
  String get scmPickRebaseBranch => 'בחירת ענף לביצוע rebase עליו';

  @override
  String get scmRenameBranchTitle => 'שינוי שם לענף';

  @override
  String get scmPickDeleteBranch => 'בחירת ענף למחיקה';

  @override
  String get scmPickDeleteRemoteBranch => 'בחירת ענף מרוחק למחיקה';

  @override
  String get scmCreateTagTitle => 'יצירת תגית';

  @override
  String get scmTagName => 'שם התגית';

  @override
  String get scmTagMessage => 'הודעה (לא חובה)';

  @override
  String get scmPickDeleteTag => 'בחירת תגית למחיקה';

  @override
  String get scmPickDeleteRemoteTag => 'בחירת תגית למחיקה מהמרוחק';

  @override
  String get scmPickStashApply => 'בחירת stash להחלה';

  @override
  String get scmPickStashPop => 'בחירת stash ל-pop';

  @override
  String get scmPickStashDrop => 'בחירת stash למחיקה';

  @override
  String get scmNoStashes => 'אין stash';

  @override
  String get scmNothingToPick => 'אין מה לבחור';

  @override
  String get scmDeleteUnmergedTitle => 'למחוק ענף שלא מוזג?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return 'ל-⁨$branch⁩ יש קומיטים שאינם נמצאים באף ענף אחר. מחיקתו תאבד אותם.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'למחוק את הענף מהמרוחק?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ יוסר מהמרוחק עבור כולם.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'למחוק את התגית מהמרוחק?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ יוסר מהמרוחק עבור כולם.';
  }

  @override
  String get scmDropStashTitle => 'למחוק את ה-stash?';

  @override
  String get scmDropStashBody => 'השינויים שב-stash הזה יאבדו.';

  @override
  String get scmDropAllStashesTitle => 'למחוק את כל ה-stash?';

  @override
  String get scmDropAllStashesBody =>
      'השינויים בכל ה-stash של עותק העבודה הזה יאבדו.';

  @override
  String get scmDrop => 'מחיקה';

  @override
  String get scmPulled => 'בוצעה משיכה';

  @override
  String get scmUpToDate => 'כבר מעודכן';

  @override
  String get scmPullFailed => 'המשיכה נכשלה';

  @override
  String get scmFetched => 'בוצע fetch';

  @override
  String get scmCommitUndone => 'הקומיט האחרון בוטל';

  @override
  String scmMerged(String ref) {
    return 'מוזג ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'בוצע rebase על ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'שם הענף שונה ל-⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return '⁨$branch⁩ נמחק';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return '⁨$branch⁩ נמחק מהמרוחק';
  }

  @override
  String scmTagCreated(String tag) {
    return 'התגית ⁨$tag⁩ נוצרה';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'התגית ⁨$tag⁩ נמחקה';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'התגית ⁨$tag⁩ נמחקה מהמרוחק';
  }

  @override
  String get scmStashed => 'בוצע stash';

  @override
  String get scmStashApplied => 'ה-stash הוחל';

  @override
  String get scmStashDropped => 'ה-stash נמחק';

  @override
  String get scmStashesDropped => 'כל ה-stash נמחקו';

  @override
  String get scmStashConflict =>
      'הוחל עם התנגשויות. יש לפתור אותן בקבצים. ה-stash נשמר.';

  @override
  String get scmCommitMessageNeeded => 'יש להזין הודעת קומיט תחילה';

  @override
  String get scmNoPatch => 'אין שינויים להעתקה';

  @override
  String get scmActionFailed => 'Git לא הצליח לבצע את הפעולה';

  @override
  String get scmRefusalNoWorktree => 'למרחב הזה אין עותק עבודה של המאגר';

  @override
  String get scmRefusalDetached => 'יש לעבור לענף תחילה';

  @override
  String get scmRefusalInvalidName => 'השם הזה אינו חוקי';

  @override
  String get scmRefusalUnknownRef => 'הוא כבר לא קיים';

  @override
  String get scmRefusalExists => 'השם הזה כבר בשימוש';

  @override
  String get scmRefusalDirty => 'יש לבצע קומיט או לבטל שינויים תחילה';

  @override
  String get scmRefusalConflict => 'זה יגרום להתנגשות, ולכן לא שונה דבר';

  @override
  String get scmRefusalNothingToUndo => 'אין קומיט קודם שאפשר לחזור אליו';

  @override
  String get scmRefusalCurrentBranch => 'יש לעבור לענף אחר תחילה';

  @override
  String get scmRefusalNotMerged => 'לענף יש קומיטים שלא מוזגו';

  @override
  String get scmRefusalDefaultBranch => 'לא ניתן למחוק את הענף הראשי כאן';

  @override
  String get scmRefusalStackLayer => 'הענף הזה הוא חלק מהערימה';

  @override
  String get scmRefusalNothingToStash => 'אין שינויים לשמירה ב-stash';

  @override
  String get scmRefusalSharedStash => 'stash אינו זמין בעותק העבודה הזה';

  @override
  String get scmRefusalTooLarge => 'השינויים גדולים מדי להעתקה';
}
