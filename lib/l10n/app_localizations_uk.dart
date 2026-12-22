// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Не вдалося надіслати зараз: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Вашу відповідь не доставлено. Можливо, на питання вже відповіли або агент перестав чекати.';

  @override
  String get succeeded => 'Успішно';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Повтор #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Запуск · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Стеження за активністю наживо';

  @override
  String get agentActivityJumpToLatest => 'Перейти до останнього';

  @override
  String get agentActivityLoadFailed =>
      'Не вдалося завантажити активність цього запуску';

  @override
  String get agentActivityNotRecorded =>
      'Для цього запуску не записано активності';

  @override
  String get agentActivityNotRecordedHint =>
      'Запуски, що завершилися до ввімкнення запису активності, не мають шкали часу.';

  @override
  String get agentActivityRunUnavailable => 'Цей запуск більше недоступний';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Субагент $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Запис активності недоступний на підключеному сервері';

  @override
  String get agentActivityUnsupportedHint =>
      'Перезапустіть застосунок, щоб підхопити останню збірку сервера.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Оновіть підключений сервер і перезапустіть його процес cc_server.';

  @override
  String get agentActivityWaiting => 'Очікування активності…';

  @override
  String get created => 'Створено';

  @override
  String dictationStart(String shortcut) {
    return 'Почати диктування ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Зупинити диктування ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Утримуйте, щоб говорити ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Відпустіть, щоб зупинити';

  @override
  String get dictationFinalizing => 'Завершення…';

  @override
  String get dictationListening => 'Слухаємо…';

  @override
  String get dictationUnavailable =>
      'Для диктування потрібна голосова модель на хості сервера. Налаштуйте її в параметрах голосу.';

  @override
  String get dictationFailedToStart => 'Не вдалося почати диктування';

  @override
  String get dictationHoldToTalkTitle => 'Утримуйте, щоб говорити';

  @override
  String get dictationHoldToTalkDescription =>
      'Утримуйте кнопку мікрофона або сполучення клавіш, щоб диктувати, і відпустіть, щоб зупинити. Коли вимкнено, натисніть один раз, щоб почати, і ще раз — щоб зупинити.';

  @override
  String get focusConversation => 'Фокус на розмові';

  @override
  String get ideAgentActivity => 'Активність агента';

  @override
  String get keybindingPushToTalk => 'Натисніть, щоб говорити';

  @override
  String get agentPermissions => 'Дозволи агента';

  @override
  String get agentPermissionsSettingsDescription =>
      'Визначте, що агенти можуть робити самостійно, про що мають спершу запитати, а чого не можуть ніколи — для робочого простору або простору.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Задайте рішення для кожного типу дії. Правила каскадні: простір перевизначає робочий простір, робочий простір — пресет режиму. Перемагає найконкретніше правило.';

  @override
  String get guardrailLoading => 'Завантаження правил…';

  @override
  String get guardrailRulesLoadFailed =>
      'Не вдалося завантажити правила дозволів.';

  @override
  String get guardrailScopeWorkspace => 'Робочий простір';

  @override
  String get guardrailScopeSpace => 'Простір';

  @override
  String get guardrailSelectSpace => 'Виберіть простір';

  @override
  String get guardrailNoSpaces =>
      'У цьому робочому просторі ще немає просторів.';

  @override
  String get guardrailClassFileDelete => 'Видалити файл';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Запис поза робочим деревом';

  @override
  String get guardrailClassGitCommit => 'Створити коміт';

  @override
  String get guardrailClassGitPush => 'Надіслати на віддалений репозиторій';

  @override
  String get guardrailClassPrCreate => 'Відкрити pull request';

  @override
  String get guardrailClassPrPublish => 'Оновити або злити pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'Запис у зовнішній трекер';

  @override
  String get guardrailClassNetworkEgress => 'Доступ до мережі';

  @override
  String get guardrailClassSecretAccess => 'Читати секрет';

  @override
  String get guardrailClassPackageInstall => 'Установити пакет';

  @override
  String get guardrailClassProcessSpawn => 'Запустити процес';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Змінити структуру робочого простору';

  @override
  String get guardrailClassEnclosureControl =>
      'Керувати ізольованим середовищем (rig)';

  @override
  String get navRigs => 'Rigs';

  @override
  String get rigsUnsupportedServer =>
      'Цей сервер не може розміщувати поверхні rig. Перевірте вимоги до хоста для комп’ютера, який ви хочете використовувати.';

  @override
  String get rigSurfaceComputer => 'Комп\'ютер';

  @override
  String get rigSurfaceBrowser => 'Браузер';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'Симулятор iOS';

  @override
  String get rigSurfaceAppWindow => 'Вікно застосунку';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Тимчасовий $engine, ізольований від вашої машини. Відкрийте інший рушій, щоб порівняти ту саму сторінку поруч.';
  }

  @override
  String get rigPhaseReady => 'Готово';

  @override
  String get rigPhaseStarting => 'Запуск';

  @override
  String get rigPhaseParked => 'Припарковано';

  @override
  String get rigPhaseClosing => 'Закриття';

  @override
  String get rigPhaseClosed => 'Закрито';

  @override
  String get rigPhaseFailed => 'Збій';

  @override
  String get rigPhaseUnknown => 'Невідомо';

  @override
  String get rigNotAccelerated => 'Емуляція';

  @override
  String get rigAudioListen => 'Слухати машину';

  @override
  String get rigAudioMute => 'Вимкнути звук машини';

  @override
  String get rigYouHaveControl => 'Керування у вас';

  @override
  String get rigBackendAvailable => 'Доступний';

  @override
  String get rigBackendUnavailable => 'Недоступний';

  @override
  String get rigEgressNotEnforced =>
      'Мережа на цьому бекенді не ізольована — він керує з’єднанням самостійно.';

  @override
  String get rigStartMachine => 'Запустити машину';

  @override
  String get rigStartHint =>
      'Запускає одноразову ВМ, яку ви з агентами спільно використовуєте в цій розмові. Її знищують після закриття, і нічого в ній не зачіпає ваш комп’ютер.';

  @override
  String get rigStartAndroidHint =>
      'Підключається до емулятора Android, який уже запущено на сервері. Доступ до мережі не ізольовано.';

  @override
  String get rigStartIosHint =>
      'Створює тимчасовий симулятор iOS на сервері macOS. Він видаляється після закриття тестового середовища; доступ до мережі не ізольовано.';

  @override
  String get rigTechnicalDetails => 'Технічні деталі';

  @override
  String get rigStopMachine => 'Зупинити машину';

  @override
  String get rigHomeButton => 'Додому';

  @override
  String get rigRotateClockwise => 'Повернути за годинниковою стрілкою';

  @override
  String get rigRotateCounterclockwise =>
      'Повернути проти годинникової стрілки';

  @override
  String get rigTakeScreenshot => 'Зробити знімок екрана';

  @override
  String get rigScreenshotSaved => 'Знімок екрана збережено';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Не вдалося зберегти знімок екрана: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Цей сервер не може розмістити такий тип машини.';

  @override
  String get rigTabNeedsConversation =>
      'Спочатку відкрийте розмову — машина належить до неї, тож ви з агентами бачите той самий екран.';

  @override
  String get ideMenuSectionTools => 'Інструменти';

  @override
  String get ideMenuSectionMachines => 'Машини';

  @override
  String get ideMenuSectionReopen => 'Відкрити знову';

  @override
  String get ideMenuSearchHint => 'Пошук';

  @override
  String get ideMenuNoMatches => 'Немає збігів';

  @override
  String get rigMenuComputer => 'Комп’ютер';

  @override
  String get rigMenuBrowser => 'Браузер';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'Симулятор iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Закрити $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'Машина продовжує працювати у фоні — відкрийте її знову будь-коли з бічної панелі. Або вимкніть її зараз, щоб звільнити пам’ять.';

  @override
  String get ideCloseKeepBodyShell =>
      'Команда продовжує виконуватися у фоні — відкрийте оболонку знову будь-коли з бічної панелі. Або завершіть її зараз, щоб зупинити поточну роботу.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Агент продовжує працювати у фоні — відкрийте розмову знову будь-коли з бічної панелі. Або зупиніть його зараз, щоб завершити запуск.';

  @override
  String get ideCloseKeepRunning => 'Залишити в роботі';

  @override
  String get ideCloseShutDownMachine => 'Вимкнути';

  @override
  String get ideCloseEndShell => 'Завершити оболонку';

  @override
  String get ideCloseStopAgent => 'Зупинити агента';

  @override
  String get rigsSettingsSubtitle =>
      'Що цей сервер може запускати, потрібні базові образи та машини, що зараз працюють';

  @override
  String get rigsCapabilitiesTitle => 'Цей сервер';

  @override
  String get rigInstallIosAutomation => 'Установити міст автоматизації iOS';

  @override
  String get rigInstallingIosAutomation =>
      'Установлення моста автоматизації iOS…';

  @override
  String get rigIosAutomationInstalled => 'Міст автоматизації iOS установлено';

  @override
  String get rigsImagesTitle => 'Базові образи';

  @override
  String get rigsImagesHint =>
      'Кожен rig завантажує один із цих образів лише для читання. Кожна сесія пише в одноразовий оверлей, тож один rig ніколи не змінює те, з чого стартує наступний.';

  @override
  String get rigsRunningTitle => 'Зараз працюють';

  @override
  String get rigsNoneRunning => 'Жодна машина не працює.';

  @override
  String get rigsCustomImagesTitle => 'Власні образи (цей робочий простір)';

  @override
  String get rigsCustomImagesHint =>
      'Вкажіть власний образ для Terminal (VM) або Browser (VM) — доповніть типові інструментами, потрібними проєкту, або візьміть будь-який сумісний із реєстру. Нові машини його використовують; уже запущені залишають свій. Див. посібник з rigs щодо вимог до образу.';

  @override
  String get rigsCustomTerminalImageLabel => 'Образ Terminal (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'Образ Browser (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'напр. ghcr.io/acme/dev-shell:1.2 — залиште порожнім для типового';

  @override
  String get rigsCustomImageInvalid =>
      'Введіть посилання реєстру у форматі repo/name:tag. Локальні шляхи й архіви не дозволені.';

  @override
  String get rigsCustomImageSaved =>
      'Збережено. Нові машини завантажують цей образ; уже запущені залишають свій.';

  @override
  String get rigsEgressTitle => 'Вихід браузера (цей робочий простір)';

  @override
  String get rigsEgressHint =>
      'Додаткові хости, які може відкривати ізольований браузер — по одному в рядку: точний хост (api.example.com) або шаблон піддоменів (*.example.com). Сайт продукту дозволений у будь-якому разі. Нові машини отримують список; уже запущені зберігають той, з яким завантажились.';

  @override
  String rigsEgressInvalid(String host) {
    return '«$host» — некоректний запис хоста.';
  }

  @override
  String get rigsEgressSaved =>
      'Збережено. Нові браузерні машини допускають ці хости; уже запущені залишають свої.';

  @override
  String get rigImageInstalled => 'Установлено';

  @override
  String get rigImageNotDownloaded => 'Не завантажено';

  @override
  String get rigImageNotPublished => 'Не опубліковано';

  @override
  String get rigImageNotPublishedHint =>
      'Для цього ще немає опублікованого образу, тож завантажувати нічого. Імпортуйте сумісний образ диска, щоб увімкнути.';

  @override
  String get rigImageDownload => 'Завантажити';

  @override
  String get rigImageDownloading => 'Завантаження…';

  @override
  String get rigImageImport => 'Імпортувати';

  @override
  String get rigImageImportMessage =>
      'Шлях до образу диска qcow2 у файловій системі сервера. Його копіюють у сховище образів, тож файл можна перемістити пізніше.';

  @override
  String get rigConnectingStream => 'Підключення до rig';

  @override
  String get rigStreamNotAllowed => 'У вас немає доступу до цього rig.';

  @override
  String get rigStreamNotRunning => 'Цей rig уже не працює.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Для живого перегляду на цьому хості потрібен ffmpeg. Встановіть ffmpeg і знову відкрийте вкладку.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Для перегляду наживо потрібен запис екрана. Надайте його Control Center у системних параметрах і знову відкрийте вкладку.';

  @override
  String get rigStreamEnded => 'Живий перегляд завершено.';

  @override
  String get rigStreamFailed => 'Не вдалося відкрити живий перегляд.';

  @override
  String get rigStreamDisconnected => 'Немає з’єднання із сервером.';

  @override
  String rigDropSendingOne(String name) {
    return 'Копіювання «$name» у машину…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Копіювання $count файлів у машину…';
  }

  @override
  String get rigTerminalDropSending => 'Копіювання у машину…';

  @override
  String get rigTerminalPasteImage => 'Вставлене зображення збережено в машині';

  @override
  String get rigPortsTitle => 'Переадресовані порти';

  @override
  String get rigPortsTooltip => 'Порти, відкриті всередині цієї машини';

  @override
  String get rigPortsEmpty =>
      'Поки нічого не слухає. Запустіть сервер у терміналі — dev-сервер на порту 3000 з’явиться тут.';

  @override
  String get rigPortsAdd => 'Додати порт';

  @override
  String get rigPortsAddHint => 'Гостьовий порт для переадресації (напр. 3000)';

  @override
  String get rigPortsAutoForward => 'Автопереадресація портів';

  @override
  String get rigPortsCopyUrl => 'Копіювати локальний URL';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'Скопійовано $url';
  }

  @override
  String get rigPortsStopForward => 'Зупинити переадресацію';

  @override
  String get rigPortsExposeLan => 'Поділитися в локальній мережі';

  @override
  String get rigPortsLanPrivate => 'Лише локально';

  @override
  String get rigPortsLanShared => 'У мережі';

  @override
  String get rigPortsSetDomain => 'Задати домен браузера (.test)';

  @override
  String get rigPortsDomainHint =>
      'Домен для браузера (VM), напр. myapp.test — доступний там, не на хості';

  @override
  String get rigPortsProcessUnknown => 'невідомий процес';

  @override
  String get rigPortsInactive => 'не слухає';

  @override
  String get rigPortsTooltipHost => 'Порти, відкриті в цьому терміналі';

  @override
  String get rigPortsEmptyHost =>
      'У цьому терміналі ще ніхто не слухає. Запустіть сервер — він з’явиться тут.';

  @override
  String get rigPortsAddHintHost => 'Порт для зіставлення (напр. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Локальний порт (необов’язково)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port у браузері (ВМ)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'браузер (ВМ) не підключено';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port на Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android не підключено';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count базових образів ще потрібно завантажити',
      many: '$count базових образів ще потрібно завантажити',
      few: '$count базові образи ще потрібно завантажити',
      one: '$count базовий образ ще потрібно завантажити',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Дозволити';

  @override
  String get guardrailDecisionPrompt => 'Спочатку запитати';

  @override
  String get guardrailDecisionDeny => 'Заборонити';

  @override
  String get guardrailSourceThisScope => 'Ця область';

  @override
  String get guardrailSourceDefault => 'Вбудований стандарт';

  @override
  String get guardrailSourcePreset => 'Пресет режиму';

  @override
  String get guardrailSourceInherited => 'Успадковано';

  @override
  String get guardrailClearToInherited => 'Скинути до успадкованого';

  @override
  String get guardrailWhatIf => 'Що якщо?';

  @override
  String get guardrailWhatIfDescription =>
      'Перегляньте, як поточні правила розв’яжуть дію — тією ж логікою, яку застосовують агенти.';

  @override
  String get guardrailProbeActionLabel => 'Дія';

  @override
  String get guardrailProbeCommandLabel => 'Команда (необов’язково)';

  @override
  String get guardrailProbeCommandHint => 'напр. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Простір (необов’язково)';

  @override
  String get guardrailProbeNone => 'Немає';

  @override
  String get guardrailProbeModeLabel => 'Режим';

  @override
  String get guardrailProbeResult => 'Результат';

  @override
  String get guardrailProbeSource => 'Джерело:';

  @override
  String get guardrailAdapterHarness => 'Вбудований harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'вартість';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount делеговано';
  }

  @override
  String get obsStatDuration => 'тривалість';

  @override
  String get obsStatTokens => 'токени';

  @override
  String get obsStatTools => 'інструменти';

  @override
  String get openAgentActivity => 'Відкрити активність';

  @override
  String get navCalendar => 'Календар';

  @override
  String get serverConnection => 'Підключення до сервера';

  @override
  String get serverModeLocal => 'Запускати в цьому застосунку';

  @override
  String get serverModeLocalDescription =>
      'Control Center запускає власний сервер на цьому комп\'ютері й зберігає ваші дані локально.';

  @override
  String get serverRemoteUrl => 'URL сервера';

  @override
  String get serverRemoteDeviceId => 'Ідентифікатор пристрою';

  @override
  String get serverRemotePairingKey => 'Ключ спарювання';

  @override
  String get serverRemotePairingKeyHint =>
      'Вставте ключ спарювання з віддаленого сервера';

  @override
  String get serverSetupInviteCode => 'Код запрошення';

  @override
  String get serverSetupInviteCodeHint =>
      'Вставте одноразовий код запрошення (залиште порожнім, щоб використати ключ спарювання)';

  @override
  String get serverDiscoveryTooltip => 'Знайти сервери у вашій мережі';

  @override
  String get serverDiscoveryTitle => 'Сервери у вашій мережі';

  @override
  String get serverDiscoverySearching => 'Пошук серверів…';

  @override
  String get serverDiscoveryEmpty =>
      'Серверів не знайдено. Переконайтеся, що сервер запущено і цей пристрій може до нього з\'єднатися, потім повторіть пошук.';

  @override
  String get serverDiscoveryRefresh => 'Шукати знову';

  @override
  String get serverListActive => 'Активний';

  @override
  String get serverListSwitch => 'Перемкнути';

  @override
  String get serverListAddTitle => 'Додати сервер';

  @override
  String get serverListRemoveActiveHint =>
      'Перемкніться на інший сервер, перш ніж видалити цей.';

  @override
  String get serverSwitchFailedTitle => 'Не вдалося перемкнути сервер';

  @override
  String get serverListInsecureBadge => 'Незахищений';

  @override
  String get connectionPathLocal => 'Локальний';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Завершення роботи';

  @override
  String get shutdownSubtitle => 'Закриття локального сервера';

  @override
  String get shutdownServiceApprovals => 'Схвалення';

  @override
  String get shutdownServiceBackgroundJobs => 'Фонові завдання';

  @override
  String get shutdownServiceScheduler => 'Планувальник завдань';

  @override
  String get shutdownServiceCalendar => 'Синхронізація календаря';

  @override
  String get shutdownServiceWeather => 'Погода';

  @override
  String get shutdownServiceSoundscape => 'Звуковий ландшафт';

  @override
  String get shutdownServiceMeetings => 'Зустрічі';

  @override
  String get shutdownServiceVoiceModels => 'Голосові моделі';

  @override
  String get shutdownServiceNetworking => 'Мережа';

  @override
  String get shutdownServicePresence => 'Присутність';

  @override
  String get shutdownServiceDataSync => 'Синхронізація даних';

  @override
  String get shutdownServiceDeviceRelay => 'Ретрансляція пристрою';

  @override
  String get shutdownServiceMcpConnections => 'Підключення MCP';

  @override
  String get shutdownServiceCodeEditors => 'Редактори коду';

  @override
  String get serverSharingTitle => 'Надати доступ до цього сервера';

  @override
  String get serverSharingDescription =>
      'Зробіть цей сервер доступним з інших ваших пристроїв. Нічого не відкривається публічно, доки ви не ввімкнете тунель нижче. Запрошення на спарювання автоматично містять поточні адреси сервера — створюйте їх у налаштуваннях робочого простору.';

  @override
  String get serverSharingUnavailable =>
      'Елементи керування спільним доступом недоступні на цьому сервері.';

  @override
  String get serverSharingMdnsLabel => 'Виявлення в LAN';

  @override
  String get serverSharingMdnsOn =>
      'Сервер оголошується в локальній мережі (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Не оголошується в локальній мережі (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Тунель';

  @override
  String get serverSharingTunnelHelper =>
      'Увімкнення тунелю робить цей сервер доступним з інтернету. Публічний доступ потрібно вмикати окремо — за замовчуванням він вимкнений.';

  @override
  String get serverSharingProviderOff => 'Вимкнено';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Публічний URL';

  @override
  String get serverSharingTunnelStarting => 'Запуск тунелю…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Помилка тунелю: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Тунель працює. Доступний за налаштованим DNS-іменем.';

  @override
  String get serverSharingRelayLabel => 'Релей';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Ретрансльовано цього місяця: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Активні сесії релею: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Не вдалося оновити спільний доступ';

  @override
  String get pairNewClient => 'Спарувати новий клієнт';

  @override
  String get pairClientNameHint =>
      'Назва цього клієнта (наприклад, Робочий ноутбук)';

  @override
  String get pairClientTypeWeb => 'Веббраузер';

  @override
  String get pairClientTypeDesktop => 'Настільна програма';

  @override
  String get pairClientTypePhone => 'Телефон';

  @override
  String get pairAction => 'Спарувати';

  @override
  String get revoke => 'Відкликати';

  @override
  String get pairCredentialsIntro =>
      'Підключіть новий клієнт цими даними або відкрийте посилання в ньому.';

  @override
  String get pairLinkLabel => 'Посилання';

  @override
  String get pairScanQr =>
      'Відскануйте цей QR-код камерою телефону, щоб спарувати його.';

  @override
  String get pairServerUnreachableTitle => 'Недоступний';

  @override
  String get pairServerUnreachable =>
      'Інші пристрої не можуть з’єднатися з цим сервером напряму, тож новий клієнт не підключиться. Вкажіть публічну URL-адресу сервера, щоб спарувати більше клієнтів.';

  @override
  String get serverSetupRunLocal => 'Запустити в цій програмі';

  @override
  String get serverSetupConnect => 'Підключитись';

  @override
  String get serverSetupInvalidUrl =>
      'Введіть коректну URL-адресу сервера (ws:// або wss://).';

  @override
  String get serverSetupCouldNotConnect => 'Не вдалося підключитись';

  @override
  String get serverSetupErrorUnreachable =>
      'Не вдалося зв’язатися із сервером. Перевірте, що він запущений і що цей пристрій може до нього достукатись (та сама мережа або релей).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Ідентичність сервера не збігається зі збереженою на цьому пристрої. Якщо сервер перевстановили або скинули, видаліть збережений сервер і спаруйте знову.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Сервер відхилив цей пристрій. Перевірте, що ключ парування та ідентифікатор пристрою збігаються з виданими сервером.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Цей код запрошення недійсний або прострочений. Попросіть новий.';

  @override
  String get serverSetupErrorGeneric =>
      'Під час підключення сталася помилка. Розгорніть технічні деталі нижче, щоб дізнатися більше.';

  @override
  String get serverSetupErrorDetails => 'Технічні деталі';

  @override
  String get serverActivityTitle => 'Активність сервера';

  @override
  String get serverActivityStarting => 'Запуск локального сервера…';

  @override
  String get serverActivityConnecting => 'Підключення до сервера…';

  @override
  String get serverActivityStartFailed => 'Не вдалося запустити сервер';

  @override
  String get serverActivityDownloadFailed => 'Не вдалося завантажити';

  @override
  String get serverActivityStatusUnavailable =>
      'Не вдалося прочитати стан моделі';

  @override
  String get serverActivityPreparingModel => 'Підготовка моделі…';

  @override
  String get serverActivityPortInUse =>
      'Порт сервера вже використовується. Зупиніть інший процес або виберіть інший порт на сервері.';

  @override
  String get serverActivityStartFailedHint =>
      'Перевірте технічні деталі й повторіть спробу в налаштуванні сервера.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ще $count',
      many: 'ще $count',
      few: 'ще $count',
      one: 'ще $count',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count події',
      many: '$count подій',
      few: '$count події',
      one: '$count подія',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Згорнути події на весь день';

  @override
  String get calendarExpandAllDay => 'Розгорнути події на весь день';

  @override
  String get calendarViewMonth => 'Місяць';

  @override
  String get calendarViewWeek => 'Тиждень';

  @override
  String get calendarViewAgenda => 'Розклад';

  @override
  String get calendarConnectGoogle => 'Підключити Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Синхронізуйте Google Calendar, щоб бачити події тут і отримувати сповіщення перед зустрічами.';

  @override
  String get calendarDisconnect => 'Відключити';

  @override
  String get calendarReconnect => 'Підключити знову';

  @override
  String get calendarEmptyNoEvents => 'У цьому діапазоні немає подій';

  @override
  String get calendarJoinMeet => 'Приєднатися до зустрічі';

  @override
  String get calendarJoinAndRecord => 'Приєднатися та записати';

  @override
  String get calendarRecordFailed => 'Не вдалося почати запис';

  @override
  String get calendarFromCalendar => 'З календаря';

  @override
  String get calendarLinkedMeeting => 'Прив’язана зустріч';

  @override
  String get calendarToday => 'Сьогодні';

  @override
  String get calendarAllDay => 'Увесь день';

  @override
  String calendarWeekNumber(int number) {
    return 'Тиждень $number';
  }

  @override
  String get calendarPreviousPeriod => 'Назад';

  @override
  String get calendarNextPeriod => 'Далі';

  @override
  String calendarLastSynced(String time) {
    return 'Синхронізовано $time';
  }

  @override
  String get calendarNeverSynced => 'Ще не синхронізовано';

  @override
  String get calendarSyncing => 'Синхронізація…';

  @override
  String get calendarViewDay => 'День';

  @override
  String get calendarShow => 'Показати';

  @override
  String get calendarHide => 'Сховати';

  @override
  String get calendarRsvpGoing => 'Підете?';

  @override
  String get calendarRsvpYes => 'Так';

  @override
  String get calendarRsvpNo => 'Ні';

  @override
  String get calendarRsvpMaybe => 'Можливо';

  @override
  String get calendarRsvpFailed => 'Не вдалося оновити відповідь';

  @override
  String get calendarNewEvent => 'Нова подія';

  @override
  String get calendarComposerTitleHint => 'Додайте назву';

  @override
  String get calendarComposerStarts => 'Початок';

  @override
  String get calendarComposerEnds => 'Кінець';

  @override
  String get calendarComposerDate => 'Дата';

  @override
  String get calendarComposerEndDate => 'Останній день';

  @override
  String get calendarComposerGuestsHint => 'Додайте гостей за email';

  @override
  String get calendarComposerMeet => 'Додати посилання Google Meet';

  @override
  String get calendarComposerLocationHint => 'Додайте місце';

  @override
  String get calendarComposerDescriptionHint => 'Додайте опис';

  @override
  String get calendarComposerCalendar => 'Календар';

  @override
  String get calendarComposerTitleRequired =>
      'Додайте назву, щоб зберегти подію';

  @override
  String get calendarComposerInvalidGuests =>
      'Одна з email-адрес гостей некоректна';

  @override
  String get calendarComposerEndBeforeStart =>
      'Подія має завершуватися після початку';

  @override
  String get calendarComposerSaveFailed =>
      'Не вдалося створити подію. Спробуйте ще раз.';

  @override
  String get calendarComposerGuestsNotified =>
      'Гості отримають запрошення на email від Google.';

  @override
  String get calendarDeleteEvent => 'Видалити подію';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Видалити «$title»?';
  }

  @override
  String get calendarDeleteConfirmBody => 'Її буде видалено з Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Її буде видалено з Google Calendar, а всім гостям повідомлять, що її скасовано.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Її буде видалено лише з вашого календаря. Організатор та інші гості її зберігають.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Видалиться лише це повторення; решта серії залишиться.';

  @override
  String get calendarDeleteFailed =>
      'Не вдалося видалити подію. Спробуйте ще раз.';

  @override
  String get calendarMoveFailed =>
      'Не вдалося перенести подію. Вона повернулася на попереднє місце.';

  @override
  String get activityCreatedCalendarEvent => 'Створив подію в календарі';

  @override
  String get activityMovedCalendarEvent => 'Переніс подію в календарі';

  @override
  String get activityDeletedCalendarEvent => 'Видалив подію з календаря';

  @override
  String get calendarAddAccount => 'Додати обліковий запис календаря';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Підключіть обліковий запис Google, щоб синхронізувати події в цей простір. Ці календарі тут ваші.';

  @override
  String get calendarSyncNow => 'Синхронізувати зараз';

  @override
  String get calendarNoWorkspace =>
      'Виберіть робочий простір, щоб переглянути його календар';

  @override
  String get notificationMeetingStartsSoon => 'Зустріч незабаром почнеться';

  @override
  String get notifyMeetingStartsSoon =>
      'Коли зустріч у календарі ось-ось почнеться';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Календар відключено';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Підключіть $email знову, щоб відновити синхронізацію';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Підключіть календар знову, щоб відновити синхронізацію';

  @override
  String get notifyCalendarAuthExpired =>
      'Коли обліковий запис календаря потрібно підключити знову';

  @override
  String get notificationRigStatusChanged => 'Оновлення середовища';

  @override
  String get notifyRigStatusChanged =>
      'Коли середовище перехоплюють, вилучають або стається збій';

  @override
  String get notificationRigTakenOver => 'Середовище перехоплено';

  @override
  String get notificationRigTakenOverBody =>
      'Машиною керує людина; агент може лише спостерігати.';

  @override
  String get notificationRigReleased => 'Керування середовищем звільнено';

  @override
  String get notificationRigReleasedBody => 'Агент знову має машину.';

  @override
  String get notificationRigReclaimed => 'Середовище вилучено';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Воно простоювало, тож машину закрито, щоб звільнити пам’ять.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Досягнуто ліміту часу, тож його закрито.';

  @override
  String get notificationRigFailed => 'Збій середовища';

  @override
  String get notificationRigFailedBody =>
      'Гіпервізор зупинився. Відкрийте машину знову, щоб продовжити.';

  @override
  String get calendarAlertLeadTime => 'Час попередження';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'За скільки до зустрічі сповіщати';

  @override
  String calendarConnectedAs(String email) {
    return 'Підключено як $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count attendees';
  }

  @override
  String get calendarEventLabel => 'Подія';

  @override
  String get calendarRecurring => 'Повторювана подія';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Організатор';

  @override
  String get calendarYou => 'Ви';

  @override
  String get calendarShowFewer => 'Показати менше';

  @override
  String get calendarRsvpAwaiting => 'Очікується';

  @override
  String calendarParticipantsCount(int count) {
    return '$count participants';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'See all $count participants';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count yes';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count no';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count maybe';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count awaiting';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count minutes';
  }

  @override
  String get openInEditorPrompt => 'У якому редакторі відкрити?';

  @override
  String openInIde(String editor) {
    return 'Відкрити в $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Не вдалося відкрити $editor: $error';
  }

  @override
  String get profileSearchHint => 'Пошук pull requests…';

  @override
  String get stopAgentRun => 'Зупинити запуск';

  @override
  String get stopAgentRunConfirm =>
      'Зупинити цей запуск? Незавершену роботу буде втрачено.';

  @override
  String get inProgress => 'У процесі';

  @override
  String get drafts => 'Чернетки';

  @override
  String get sortOldest => 'Найстаріші';

  @override
  String get sortLargest => 'Найбільші';

  @override
  String get prFilterTooltip => 'Фільтр';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активних фільтрів',
      many: '$count активних фільтрів',
      few: '$count активні фільтри',
      one: '$count активний фільтр',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Додати фільтр…';

  @override
  String get prFilterFieldHint => 'Фільтр…';

  @override
  String get prFilterCategoryStatus => 'Статус';

  @override
  String get prFilterCategoryAuthor => 'Автор';

  @override
  String get prFilterCategoryReviewer => 'Рецензенти';

  @override
  String get prFilterCategoryContent => 'Вміст';

  @override
  String get prFilterCategoryRepoOwner => 'Власник репозиторію';

  @override
  String get prFilterCategoryRepoName => 'Назва репозиторію';

  @override
  String get prFilterCategoryOpenedDate => 'Дата відкриття';

  @override
  String get prFilterCategoryUpdatedDate => 'Дата оновлення';

  @override
  String get prFilterQuickToReview => 'Швидка рецензія';

  @override
  String get prFilterClearAll => 'Очистити фільтри';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request',
      many: '$count pull request',
      few: '$count pull request',
      one: '$count pull request',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count варіантів не відповідають жодному pull request',
      many: '$count варіантів не відповідають жодному pull request',
      few: '$count варіанти не відповідають жодному pull request',
      one: '$count варіант не відповідає жодному pull request',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Заголовок або вміст містить…';

  @override
  String get prFilterNoOptions => 'Немає відповідних варіантів';

  @override
  String get prFilterChipIs => 'є';

  @override
  String get prFilterChipIsAnyOf => 'є будь-яким із';

  @override
  String get prFilterChipContains => 'містить';

  @override
  String get prFilterChipSince => 'від';

  @override
  String get prFilterAddFilterButton => 'Додати фільтр';

  @override
  String prFilterClearCategory(String category) {
    return 'Очистити фільтр $category';
  }

  @override
  String get prFilterCurrentUser => 'Поточний користувач';

  @override
  String get prStatusDraft => 'Чернетка';

  @override
  String get prStatusOpen => 'Відкритий';

  @override
  String get prStatusInReview => 'На рецензії';

  @override
  String get prStatusChangesRequested => 'Запитано зміни';

  @override
  String get prStatusApproved => 'Схвалено';

  @override
  String get prStatusMerged => 'Злито';

  @override
  String get prStatusClosed => 'Закрито';

  @override
  String get prDateWindowDay => '1 день тому';

  @override
  String get prDateWindowThreeDays => '3 дні тому';

  @override
  String get prDateWindowWeek => '1 тиждень тому';

  @override
  String get prDateWindowMonth => '1 місяць тому';

  @override
  String get prDateWindowThreeMonths => '3 місяці тому';

  @override
  String get prDateWindowSixMonths => '6 місяців тому';

  @override
  String get prDateWindowYear => '1 рік тому';

  @override
  String get prDisplayOptions => 'Параметри відображення';

  @override
  String get prDisplayGrouping => 'Групування';

  @override
  String get prDisplayOrdering => 'Сортування';

  @override
  String get prDisplayShowDrafts => 'Показувати чернетки';

  @override
  String get prDisplayMergedWindow => 'Період злиття';

  @override
  String get prDisplayMergedWindowDay => 'Минулий день';

  @override
  String get prDisplayMergedWindowWeek => 'Минулий тиждень';

  @override
  String get prDisplayMergedWindowMonth => 'Минулий місяць';

  @override
  String get prDisplayProperties => 'Відображувані властивості';

  @override
  String get prGroupingRepository => 'Репозиторій';

  @override
  String get prGroupingAuthor => 'Автор';

  @override
  String get prGroupingStatus => 'Статус';

  @override
  String get prGroupingNone => 'Без групування';

  @override
  String get prPropertyRepository => 'Репозиторій';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Гілка';

  @override
  String get prPropertyUpdated => 'Оновлено';

  @override
  String get prPropertyAuthor => 'Автор';

  @override
  String get prPropertyChecks => 'Перевірки';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Коментарі';

  @override
  String get keybindingOpenFilterMenu => 'Відкрити меню фільтра';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вибрано',
      many: '$count вибрано',
      few: '$count вибрано',
      one: '$count вибрано',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Зведення';

  @override
  String get kbMove => 'перемістити';

  @override
  String get kbSearch => 'пошук';

  @override
  String get kbViewed => 'переглянуто';

  @override
  String get kbCollapse => 'згорнути';

  @override
  String get appearance => 'Вигляд';

  @override
  String get appearanceSettingsDescription => 'Тема, мова та типографіка.';

  @override
  String get notificationsSettingsDescription =>
      'Оберіть, про які події агентів і робочих просторів вас сповіщати.';

  @override
  String get advanced => 'Додатково';

  @override
  String get accounts => 'Облікові записи';

  @override
  String get mcpServers => 'MCP-сервери';

  @override
  String get remoteControlAndDevices => 'Віддалене керування та пристрої';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Прив’яжіть телефони та налаштуйте сервер віддаленого керування.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Моделі розпізнавання мовлення та діаризації, які хостить цей сервер.';

  @override
  String get needsSetupLabel => 'Потрібне налаштування';

  @override
  String get collapseSidebar => 'Згорнути бічну панель';

  @override
  String get expandSidebar => 'Розгорнути бічну панель';

  @override
  String get filterSpacesHint => 'Фільтрувати простори';

  @override
  String noSpacesMatch(String query) {
    return 'Немає просторів за запитом «$query»';
  }

  @override
  String get privacy => 'Приватність';

  @override
  String get sendDiffContentTitle => 'Надсилати вміст diff адаптеру ШІ';

  @override
  String get diffSharingOnSubtitle =>
      'Необроблені рядки diff додаються в підказки агента для глибшого перегляду.';

  @override
  String get diffSharingOffSubtitle =>
      'Агенти використовують лише структуровані метадані (шляхи до файлів, номери рядків, опис PR); необроблений код не залишає програму.';

  @override
  String get errorReportingTitle => 'Надсилати звіти про збої';

  @override
  String get errorReportingOnSubtitle =>
      'Діагностика збоїв, помилок і швидкодії надсилається, щоб допомагати виправляти вади.';

  @override
  String get errorReportingOffSubtitle =>
      'Діагностику вимкнено. Звіти про збої та помилки не надсилаються.';

  @override
  String get onboardingDiagnosticsTitle =>
      'Допоможіть покращити Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Надсилайте діагностику збоїв, помилок і швидкодії, щоб ми швидше виправляли проблеми. Це можна змінити будь-коли в Налаштування → Приватність.';

  @override
  String get usageAnalyticsTitle => 'Надсилати статистику використання';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Усі клієнти цього сервера надсилають псевдонімізовані події використання (екрани, дії, лічильники). Імена, вміст повідомлень, шляхи до файлів і адреси електронної пошти не надсилаються ніколи.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Статистику використання вимкнено. Жоден клієнт цього сервера не надсилає події використання.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Клієнти цього сервера надсилають псевдонімізовані події використання. Змінити це може лише оператор сервера.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Статистику використання на цьому сервері вимкнено. Змінити це може лише оператор сервера.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Надсилайте псевдонімізовані події використання з усіх клієнтів цього сервера, щоб ми бачили, які функції корисні. Імена, вміст повідомлень, шляхи до файлів і адреси електронної пошти не надсилаються ніколи. Це можна змінити будь-коли в Налаштування → Приватність.';

  @override
  String get blocked => 'Заблоковано';

  @override
  String get idle => 'Неактивний';

  @override
  String get noRunsYet => 'Запусків ще немає';

  @override
  String get copyPath => 'Копіювати шлях';

  @override
  String get copyRelativePath => 'Копіювати відносний шлях';

  @override
  String get nameRequired => 'Потрібна назва';

  @override
  String get import => 'Імпортувати';

  @override
  String watchVideoOn(String provider) {
    return 'Дивитися відео на $provider';
  }

  @override
  String get branchTemplate => 'Шаблон назви гілки';

  @override
  String get branchTemplateDescription =>
      'Шаблон гілки, яку створюють, коли тікет запускають в ізольованому робочому дереві.';

  @override
  String branchTemplatePreview(String example) {
    return 'Приклад: $example';
  }

  @override
  String get deletePipelineRun => 'Видалити запуск конвеєра';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Видалити цей запуск «$pipeline»? Цю дію не можна скасувати.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Помилка видалення запуску конвеєра: $error';
  }

  @override
  String get deleteTicket => 'Видалити тікет';

  @override
  String get ticketStartNeedsSpace => 'Немає простору для роботи';

  @override
  String get ticketStartWithAi => 'Почати з ШІ';

  @override
  String get ticketOpenConversation => 'Відкрити розмову';

  @override
  String get ticketStartNoModelTitle => 'Немає типової моделі';

  @override
  String get ticketStartNoModelBody =>
      'Запуск тікета з ШІ використовує типову модель робочого простору, а її не задано. Виберіть модель у налаштуваннях і спробуйте знову.';

  @override
  String get ticketStartOpenModels => 'Відкрити налаштування моделей';

  @override
  String deleteTicketConfirm(String title) {
    return 'Видалити «$title»? Цю дію не можна скасувати.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Помилка видалення тікета: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Видалити «$name»? Пов’язані репозиторії на диску не змінюються.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Помилка видалення робочого простору: $error';
  }

  @override
  String get indexCode => 'Індексувати код';

  @override
  String get indexNoGrammars => 'Граматики коду не встановлено';

  @override
  String get indexFailed => 'Індексування не вдалося';

  @override
  String indexedSymbolsCount(int count) {
    return '$count символів проіндексовано';
  }

  @override
  String get nodeConfigReducer => 'Редюсер';

  @override
  String get nodeConfigReducerHelp =>
      'Як об’єднувати, якщо цей ключ виводу вже має значення';

  @override
  String get nodeConfigTimeoutMs => 'Таймаут (мс)';

  @override
  String get nodeConfigRetryAttempts => 'Спроби повтору';

  @override
  String get nodeConfigContinueOnFail => 'Продовжити, якщо цей крок не вдався';

  @override
  String get nodeConfigOutputSchema => 'Схема виводу (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema, якій має відповідати вивід кроку';

  @override
  String get nodeConfigBackupRetentionDays => 'Видалити копії старші за (днів)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Видаляються лише копії цього робочого простору. Укажіть додатну кількість днів.';

  @override
  String get diffLineDisplay => 'Довгі рядки в diff';

  @override
  String get diffLineDisplayDescription =>
      'Переносити довгі рядки або прокручувати їх горизонтально';

  @override
  String get diffLineWrap => 'Переносити';

  @override
  String get diffLineScroll => 'Прокручувати горизонтально';

  @override
  String get actions => 'Дії';

  @override
  String get activate => 'Активувати';

  @override
  String get activity => 'Активність';

  @override
  String get activitySearchHint => 'Пошук активності';

  @override
  String get activityNoMatches => 'Немає активності за вашими фільтрами';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end з $total';
  }

  @override
  String get activityPreviousPage => 'Попередня сторінка';

  @override
  String get activityNextPage => 'Наступна сторінка';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Країна $country';
  }

  @override
  String get activitySavedWorkspaceLogo =>
      'Збережено логотип робочого простору';

  @override
  String activityVerbCreated(String target) {
    return 'Створено $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Оновлено $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Видалено $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Додано $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Вилучено $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Запрошено $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Змінено $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Запущено $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Зупинено $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Написано $target';
  }

  @override
  String get activityTargetAgent => 'агента';

  @override
  String get activityTargetTicket => 'тікет';

  @override
  String get activityTargetWorkspace => 'робочий простір';

  @override
  String get activityTargetRepository => 'репозиторій';

  @override
  String get activityTargetMember => 'учасника';

  @override
  String get activityTargetInvite => 'запрошення';

  @override
  String get activityTargetSpace => 'простір';

  @override
  String get activityTargetMessage => 'повідомлення';

  @override
  String get activityTargetCache => 'кеш';

  @override
  String get activityTargetFile => 'файл';

  @override
  String get activityTargetPipeline => 'конвеєр';

  @override
  String get activityTargetProvider => 'провайдера';

  @override
  String get activityTargetModel => 'модель';

  @override
  String get activityTargetSkill => 'навичка';

  @override
  String get activityTargetTodo => 'завдання';

  @override
  String get activityTargetMeeting => 'зустріч';

  @override
  String get activityTargetProject => 'проєкт';

  @override
  String get activityTargetTeam => 'команда';

  @override
  String get activityTargetDevice => 'пристрій';

  @override
  String get activityTargetPreference => 'налаштування';

  @override
  String get activityTargetBudget => 'бюджет';

  @override
  String activityVerbApproved(String target) {
    return 'Схвалено $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Архівовано $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Призначено $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Зроблено резервну копію $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Скасовано $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Очищено $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Закрито $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Закомічено $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Ущільнено $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Завершено $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Підключено $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Продовжено $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Відключено $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Відправлено $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Спустошено $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Зараховано $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Оцінено $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Імпортовано $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Встановлено $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Примусово зупинено $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Позначено $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Злито $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Відкрито $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Призупинено $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Опитано $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Підготовлено $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Оброблено $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Опубліковано $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Доопрацьовано $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Оновлено $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Зареєстровано $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Перейменовано $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Змінено порядок $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Відповіли на $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Відновлено $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Поновлено $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Повторно запущено $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Відкочено $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Переглянуто $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Запущено $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Вибрано $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Надіслано $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Додано в індекс $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Скеровано $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Подано $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Синхронізовано $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Перемкнуто $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Видалено $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Прибрано з індексу $target';
  }

  @override
  String get activityTargetActionPolicy => 'політика дій';

  @override
  String get activityTargetGoalRun => 'запуск цілі';

  @override
  String get activityTargetRunLog => 'журнал запуску';

  @override
  String get activityTargetWorkingMemory => 'робоча пам\'ять';

  @override
  String get activityTargetRoutingPolicy => 'політика маршрутизації';

  @override
  String get activityTargetAutonomy => 'автономність';

  @override
  String get activityTargetCalendar => 'календар';

  @override
  String get activityTargetChecker => 'перевіряльник';

  @override
  String get activityTargetEditor => 'редактор';

  @override
  String get activityTargetConfirmation => 'підтвердження';

  @override
  String get activityTargetTunnel => 'тунель';

  @override
  String get activityTargetConversation => 'розмова';

  @override
  String get activityTargetCredentials => 'облікові дані';

  @override
  String get activityTargetDictation => 'диктування';

  @override
  String get activityTargetAgentRun => 'запуск агента';

  @override
  String get activityTargetEvalSuite => 'набір eval';

  @override
  String get activityTargetWorker => 'воркер';

  @override
  String get activityTargetWorktree => 'робоче дерево';

  @override
  String get activityTargetMcpServer => 'MCP-сервер';

  @override
  String get activityTargetMemoryAccessGrant => 'дозвіл на доступ до пам\'яті';

  @override
  String get activityTargetMemoryDomain => 'домен пам\'яті';

  @override
  String get activityTargetMemoryFact => 'факт пам\'яті';

  @override
  String get activityTargetMemoryPolicy => 'політика пам\'яті';

  @override
  String get activityTargetFeed => 'стрічка';

  @override
  String get activityTargetNote => 'нотатка';

  @override
  String get activityTargetPipelineRun => 'запуск конвеєра';

  @override
  String get activityTargetPipelineTrigger => 'тригер конвеєра';

  @override
  String get activityTargetPlan => 'план';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'рев\'ю';

  @override
  String get activityTargetProcess => 'процес';

  @override
  String get activityTargetProviderPolicy => 'політика провайдера';

  @override
  String get activityTargetReaction => 'реакція';

  @override
  String get activityTargetReviewSpace => 'простір рев\'ю';

  @override
  String get activityTargetReviewStudio => 'студія рев\'ю';

  @override
  String get activityTargetServerData => 'дані сервера';

  @override
  String get activityTargetSoundscape => 'звуковий ландшафт';

  @override
  String get activityTargetSession => 'сеанс';

  @override
  String get activityTargetTerminal => 'термінал';

  @override
  String get activityTargetTicketLink => 'посилання на тікет';

  @override
  String get activityTargetTicketSync => 'синхронізація тікетів';

  @override
  String get activityTargetProfile => 'профіль';

  @override
  String get activityTargetVoiceProfile => 'голосовий профіль';

  @override
  String get activityTargetWeather => 'прогноз погоди';

  @override
  String get activityTargetWorkProduct => 'робочий продукт';

  @override
  String get activityChangedMemberRole => 'Змінено роль учасника';

  @override
  String get activityChangedMemberRepoAccess =>
      'Змінено доступ учасника до репозиторію';

  @override
  String get activityRefreshedWeather => 'Оновлено прогноз погоди';

  @override
  String get activitySetWeatherLocation =>
      'Встановлено місце для прогнозу погоди';

  @override
  String get activityClearedWeatherLocation =>
      'Очищено місце для прогнозу погоди';

  @override
  String get activityMarkedAllArticlesRead =>
      'Позначено всі статті як прочитані';

  @override
  String get activityMarkedArticleRead => 'Позначено статтю як прочитану';

  @override
  String get activityUpdatedSavedArticle => 'Оновлено збережену статтю';

  @override
  String get activityTookOverSession => 'Перехоплено сеанс';

  @override
  String get activityHandedBackSession => 'Повернуто сеанс';

  @override
  String get activityCommittedAndPushed => 'Зроблено коміт і push';

  @override
  String get activityBackedUpServer => 'Зроблено резервну копію даних сервера';

  @override
  String get activityRespondedToInvitation =>
      'Відповідено на запрошення на подію';

  @override
  String get activityDisconnectedCalendar => 'Від\'єднано календар';

  @override
  String get activityMarkedFileViewed => 'Позначено файл як переглянутий';

  @override
  String get activityRespondedToApproval =>
      'Відповідь на запит на затвердження';

  @override
  String get activityChangedTunnel => 'Змінено налаштування тунелю';

  @override
  String get activitySentMessageToAgent => 'Надіслано повідомлення агенту';

  @override
  String get activityOpenedReviewSpace => 'Відкрито простір рецензування';

  @override
  String get activityOpenedStandingConversation => 'Відкрито постійну розмову';

  @override
  String get activityStartedRecording => 'Розпочато запис';

  @override
  String get activityStoppedRecording => 'Зупинено запис';

  @override
  String get activityToggledMcpServer => 'Перемкнуто MCP-сервер';

  @override
  String get activitySavedApiKey => 'Збережено API-ключ';

  @override
  String get activityRemovedProviderCredential =>
      'Видалено облікові дані провайдера';

  @override
  String get activityUpdatedLinkedRepos => 'Оновлено пов\'язані репозиторії';

  @override
  String get activityUnlinkedRepo => 'Від\'єднано репозиторій';

  @override
  String get activityUpdatedActionItem => 'Оновлено пункт дії';

  @override
  String get activityAdoptedFirstModelPick =>
      'Вибрано модель, яка стала типовою для робочого простору';

  @override
  String adRulesCount(int count) {
    return '$count ad rules';
  }

  @override
  String get adapter => 'Адаптер';

  @override
  String get adapters => 'Адаптери';

  @override
  String get adaptersAutoDetected =>
      'Автоматично виявлені раннери агентів, доступні на цій машині. Встановіть відсутні CLI-інструменти, щоб увімкнути додаткових раннерів.';

  @override
  String get add => 'Додати';

  @override
  String get addAComment => 'Додати коментар';

  @override
  String get addAReaction => 'Додати реакцію';

  @override
  String get addASuggestion => 'Додати пропозицію';

  @override
  String get addEmoji => 'Додати емодзі';

  @override
  String get addFeed => 'Додати стрічку';

  @override
  String get addressBarHint => 'Введіть URL';

  @override
  String get addFromFile => 'Додати з файлу';

  @override
  String get addGif => 'Додати GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Додайте локальний checkout, щоб почати націлюватися на нього з цього робочого простору.';

  @override
  String get addRepository => 'Додати репозиторій';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Додати $count репозиторія',
      many: 'Додати $count репозиторіїв',
      few: 'Додати $count репозиторії',
      one: 'Додати репозиторій',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Перегляньте папки на машині, де запущено сервер, і виберіть git checkout\'и для реєстрації.';

  @override
  String get selectThisFolder => 'Вибрати цю папку';

  @override
  String get deselectThisFolder => 'Зняти вибір з цієї папки';

  @override
  String get goUp => 'Вгору';

  @override
  String get noSubfoldersHere => 'Тут немає вкладених папок';

  @override
  String get notAGitRepository => 'Ця папка не є git-репозиторієм.';

  @override
  String get addToken => 'Додати токен';

  @override
  String get addWorkspace => 'Додати робочий простір';

  @override
  String get addWorkspaceEllipsis => 'Додати робочий простір…';

  @override
  String get added => 'Додано';

  @override
  String get addingEllipsis => 'Додавання…';

  @override
  String get agent => 'Агент';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count розмови',
      many: '$count розмов',
      few: '$count розмови',
      one: '$count розмова',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count працюють',
      many: '$count працюють',
      few: '$count працюють',
      one: '$count працює',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Показати дочірні розмови';

  @override
  String get conversationHideChildren => 'Сховати дочірні розмови';

  @override
  String conversationTreeMenu(String title) {
    return 'Параметри для $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Відкрити $parent';
  }

  @override
  String get childConversationParent => 'Батьківська розмова';

  @override
  String get childConversationClose => 'Закрити';

  @override
  String get childConversationTask => 'Завдання';

  @override
  String get agentName => 'Назва агента';

  @override
  String get agents => 'Агенти';

  @override
  String get usersMentionSection => 'Люди';

  @override
  String get ticketsMentionSection => 'Тікети';

  @override
  String get pullRequestsMentionSection => 'Pull requests';

  @override
  String get meetingsMentionSection => 'Зустрічі';

  @override
  String get entityRefTicketFallback => 'Тікет';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Зустріч';

  @override
  String get aiReview => 'AI-рев\'ю';

  @override
  String get all => 'Усі';

  @override
  String get allCommits => 'Усі коміти';

  @override
  String get allSources => 'Усі джерела';

  @override
  String get allow => 'Дозволити';

  @override
  String get apiKeys => 'Ключі API';

  @override
  String get appFont => 'Шрифт застосунку';

  @override
  String get appLogLevelDebugDescription =>
      'Додає докладні трасування — для розробки.';

  @override
  String get appLogLevelDebugLabel => 'Налагодження';

  @override
  String get appLogLevelErrorDescription =>
      'Лише неочікувані помилки та винятки.';

  @override
  String get appLogLevelErrorLabel => 'Помилка';

  @override
  String get appLogLevelInfoDescription =>
      'Додає повідомлення про життєвий цикл і стан.';

  @override
  String get appLogLevelInfoLabel => 'Інформація';

  @override
  String get appLogLevelNoneDescription => 'Зовсім без виводу в консоль.';

  @override
  String get appLogLevelNoneLabel => 'Немає';

  @override
  String get appLogLevelVerboseDescription =>
      'Усе. Дуже багато шуму — лише для налагодження.';

  @override
  String get appLogLevelVerboseLabel => 'Докладно';

  @override
  String get appLogLevelWarningDescription =>
      'Додає попередження та виправні проблеми.';

  @override
  String get appLogLevelWarningLabel => 'Попередження';

  @override
  String get appearanceLanguage => 'Вигляд і мова';

  @override
  String get apply => 'Застосувати';

  @override
  String get approve => 'Схвалити';

  @override
  String get quickApprovePullRequest => 'Схвалити цей pull request';

  @override
  String get githubBotAccount => 'Бот';

  @override
  String get agentApprovalRequired => 'Потрібне схвалення';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ще $count очікують',
      many: 'ще $count очікують',
      few: 'ще $count очікують',
      one: 'ще $count очікує',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Схвалено';

  @override
  String get articleNoun => 'Стаття';

  @override
  String get articlesSubscribed => 'Статті з підписаних стрічок.';

  @override
  String get askAi => 'Запитати AI';

  @override
  String get askAiReviewDescription => 'Попросити AI зробити рев\'ю цього PR';

  @override
  String get assignees => 'Призначені';

  @override
  String get attachImage => 'Прикріпити зображення';

  @override
  String get audioInput => 'Аудіовхід';

  @override
  String get audioOutput => 'Аудіовихід';

  @override
  String get authenticationToken => 'Токен автентифікації';

  @override
  String get autoRecommended => 'Автоматично (рекомендовано)';

  @override
  String get available => 'Доступно';

  @override
  String get back => 'Назад';

  @override
  String get backLabel => 'Назад';

  @override
  String get backend => 'Бекенд';

  @override
  String get blockAdsTrackers => 'Блокувати рекламу, трекери та банери cookies';

  @override
  String get blocking => 'Блокує';

  @override
  String get bookmarkLabel => 'Закладка';

  @override
  String get briefDescription => 'Короткий опис';

  @override
  String get bugLabel => 'Баг';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Вбудовані типові значення — ніколи не оновлюються';

  @override
  String get cancel => 'Скасувати';

  @override
  String get cancelEdit => 'Скасувати редагування';

  @override
  String get categoryNavigation => 'Навігація';

  @override
  String get change => 'Змінити';

  @override
  String get changesRequested => 'Запитано зміни';

  @override
  String get spacesMentionSection => 'Простори';

  @override
  String get checkForUpdates => 'Перевірити оновлення';

  @override
  String get checking => 'Перевірка';

  @override
  String get checkingEllipsis => 'Перевірка…';

  @override
  String get chooseAppFont => 'Обрати шрифт програми';

  @override
  String get chooseCodeFont => 'Обрати шрифт коду';

  @override
  String get clear => 'Очистити';

  @override
  String get clickToRetry => 'Натисніть, щоб повторити';

  @override
  String get close => 'Закрити';

  @override
  String get closeEsc => 'Закрити (Esc)';

  @override
  String get closeReader => 'Закрити читач';

  @override
  String get closed => 'Закрито';

  @override
  String get codeFont => 'Шрифт коду';

  @override
  String get codeFontLigatures => 'Лігатури шрифту коду';

  @override
  String get codeFontLigaturesDescription =>
      'Показувати програмні лігатури (=>, !=, ->) як об’єднані гліфи в коді та diff';

  @override
  String get markdownTabSize => 'Розмір табуляції';

  @override
  String get markdownTabSizeDescription =>
      'Кількість пробілів, на які клавіша Tab зсуває текст під час написання Markdown';

  @override
  String get collapse => 'Згорнути';

  @override
  String get commandPalette => 'Палітра команд';

  @override
  String get commandPaletteOrgMembers => 'Учасники організації';

  @override
  String get commandPaletteBrowseTeam => 'Переглянути команду';

  @override
  String get commandPaletteBrowseTeamDesc =>
      'Переглянути всіх учасників організації';

  @override
  String get compactDone =>
      'Розмову стиснуто. Ранішу історію згорнуто в підсумок.';

  @override
  String get compactNothing => 'Поки нічого стискати. Розмова ще коротка.';

  @override
  String get compactBusy => 'Агент ще працює. Стискайте після завершення ходу.';

  @override
  String get compactUnavailable => 'Стискання недоступне на цьому сервері.';

  @override
  String get commandsMentionSection => 'Команди';

  @override
  String get comment => 'Коментар';

  @override
  String get commentOnThisFile => 'Коментувати цей файл';

  @override
  String get commented => 'Прокоментовано';

  @override
  String get commits => 'Коміти';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Показано останні $loaded з $total комітів';
  }

  @override
  String get prCloneProgressCloningTitle => 'Клонування репозиторію';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Цей PR змінює $fileCount файлів, що перевищує ліміт API GitHub. Клонуємо репозиторій локально…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Цей PR перевищує ліміт файлів API GitHub. Клонуємо репозиторій локально…';

  @override
  String get prCloneProgressFetchingTitle => 'Отримання refs PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Отримуємо базову гілку та head-ref PR…';

  @override
  String get prCloneProgressComputingTitle => 'Обчислення diff';

  @override
  String get prCloneProgressComputingSubtitle =>
      'Запускаємо git diff локально…';

  @override
  String get prCloneProgressErrorTitle => 'Не вдалося завантажити diff';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Сталася помилка під час клонування або обчислення diff. Спробуйте оновити.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Ще працюємо… минуло $elapsed';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Впевненість: $percent%';
  }

  @override
  String get configuredLabel => 'Налаштовано.';

  @override
  String get confirmedBy => 'Підтверджено';

  @override
  String get consensus => 'Консенсус';

  @override
  String get contentHint => 'Що варто запам’ятати';

  @override
  String get contentLabel => 'Вміст';

  @override
  String get contentMarkdown => 'Вміст (Markdown)';

  @override
  String get continueLabel => 'Продовжити';

  @override
  String get conversationMode => 'Режим';

  @override
  String cookieRulesCount(int count) {
    return '$count cookie rules';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Введіть $value для підтвердження.';
  }

  @override
  String get copied => 'Скопійовано!';

  @override
  String get copy => 'Копіювати';

  @override
  String get copyAddress => 'Копіювати адресу';

  @override
  String get copyBaseBranchTooltip => 'Копіювати назву базової гілки';

  @override
  String get copyHeadBranchTooltip => 'Копіювати назву гілки head';

  @override
  String couldNotListDevices(String error) {
    return 'Не вдалося отримати список пристроїв: $error';
  }

  @override
  String get create => 'Створити';

  @override
  String get createOrSelectWorkspace =>
      'Створіть або виберіть робочий простір, перш ніж додавати репозиторії.';

  @override
  String get createPullRequest => 'Створити pull request';

  @override
  String get createdByMe => 'Створені мною';

  @override
  String get currentParticipants => 'Поточні учасники';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count днів тому',
      many: '$count днів тому',
      few: '$count дні тому',
      one: '$count день тому',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Деактивувати';

  @override
  String get delete => 'Видалити';

  @override
  String get deleteSpace => 'Видалити простір';

  @override
  String deleteConfirmName(String name) {
    return 'Видалити «$name»?';
  }

  @override
  String get deleteFact => 'Видалити факт';

  @override
  String get deleteFeedBody =>
      'Це видалить стрічку та всі кешовані статті. Статті з закладками з цієї стрічки також буде видалено.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Видалити «$name»?';
  }

  @override
  String get deletePolicy => 'Видалити політику';

  @override
  String get deletePolicyConfirm =>
      'Видалити цю політику? Цю дію не можна скасувати.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Видалити «$topic»? Цю дію не можна скасувати.';
  }

  @override
  String get deleteWorkspace => 'Видалити робочий простір';

  @override
  String get deny => 'Відхилити';

  @override
  String get detailsLabel => 'Подробиці';

  @override
  String get descriptionLabel => 'Опис';

  @override
  String detectedBackend(String label) {
    return 'Виявлено: $label';
  }

  @override
  String get detectedRunners => 'Виявлені раннери';

  @override
  String get detectingInputDevices => 'Виявлення пристроїв введення…';

  @override
  String detectionFailed(String error) {
    return 'Не вдалося виявити: $error';
  }

  @override
  String get disabled => 'Вимкнено';

  @override
  String get discover => 'Огляд';

  @override
  String get dismissed => 'Відхилено';

  @override
  String get domainHint => 'напр. api-performance';

  @override
  String get domainLabel => 'Домен';

  @override
  String get download => 'Завантажити';

  @override
  String get downloadingLabel => 'Завантаження';

  @override
  String downloadingModel(int pct) {
    return 'Завантаження моделі… $pct%';
  }

  @override
  String get draft => 'Чернетка';

  @override
  String get draftLabel => 'Чернетка';

  @override
  String get edit => 'Редагувати';

  @override
  String get edited => 'змінено';

  @override
  String get editMessage => 'Редагувати повідомлення';

  @override
  String get revertToThere => 'Відкотити туди';

  @override
  String get sendAsNewMessage => 'Надіслати як нове повідомлення';

  @override
  String get editMessageChoiceBody =>
      'Відкат ховає повідомлення після цього й повертає файли агента. Це можна скасувати. Надсилання новим повідомленням лишає розмову як є.';

  @override
  String get deleteMessage => 'Видалити повідомлення';

  @override
  String get deleteMessageConfirm =>
      'Видалити це повідомлення? Цю дію не можна скасувати.';

  @override
  String get messageDeleted => 'Повідомлення видалено';

  @override
  String get searchInConversation => 'Пошук у розмові';

  @override
  String get searchMessagesHint => 'Пошук повідомлень…';

  @override
  String get noMessagesFound => 'Повідомлень не знайдено';

  @override
  String get editFact => 'Редагувати факт';

  @override
  String get editPolicy => 'Редагувати політику';

  @override
  String get editSuggestedCodeHint => 'Редагувати запропонований код…';

  @override
  String get editSuggestion => 'Пропозиція редагування';

  @override
  String get egArchitect => 'напр. architect';

  @override
  String get egControlCenter => 'напр. control-center';

  @override
  String get egPlatform => 'напр. Platform';

  @override
  String get egSamuelAlev => 'напр. SamuelAlev';

  @override
  String get egTheVerge => 'напр. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Не вдалося встановити: $error';
  }

  @override
  String get embeddingInstalled =>
      'Локальну модель ембедингів установлено. Гібридний пошук увімкнено.';

  @override
  String get embeddingModel => 'Модель ембедингів (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Не встановлено. Поки функцію не ввімкнено, пошук працює лише за ключовими словами.';

  @override
  String get embeddingRedownloadBody =>
      'Наявні файли моделі буде видалено й завантажено знову. Семантичний пошук буде недоступний, доки завантаження не завершиться.';

  @override
  String get embeddingRemoveBody =>
      'Семантичний пошук буде вимкнено, доки ви не встановите його знову. Можна встановити повторно будь-коли.';

  @override
  String get speakerDiarization => 'Діаризація спікерів';

  @override
  String get diarizationModel => 'Модель діаризації';

  @override
  String get diarizationInstalled =>
      'Установлено — позначає окремих спікерів у стенограмах зустрічей';

  @override
  String get diarizationNotInstalled =>
      'Не встановлено — спікерів на зустрічах не буде розділено';

  @override
  String diarizationInstallFailed(String error) {
    return 'Не вдалося встановити: $error';
  }

  @override
  String get redownloadDiarizationModel =>
      'Завантажити модель діаризації знову';

  @override
  String get diarizationRedownloadBody =>
      'Поточні моделі діаризації буде видалено й завантажено знову.';

  @override
  String get removeDiarizationModel => 'Видалити модель діаризації';

  @override
  String get diarizationRemoveBody =>
      'Моделі діаризації на пристрої буде видалено. Уже створені стенограми зустрічей не зміняться.';

  @override
  String get enableNotifications => 'Увімкнути сповіщення';

  @override
  String get enableSandboxing => 'Увімкнути пісочницю';

  @override
  String get enabled => 'Увімкнено';

  @override
  String errorWithDetail(String error) {
    return 'Помилка: $error';
  }

  @override
  String get expand => 'Розгорнути';

  @override
  String extractingModel(int pct) {
    return 'Розпакування моделі… $pct%';
  }

  @override
  String get fact => 'Факт';

  @override
  String factCount(int count) {
    return '$count факт';
  }

  @override
  String factCountPlural(int count) {
    return '$count facts';
  }

  @override
  String get facts => 'Факти';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount фактів · $policyCount політик';
  }

  @override
  String get failed => 'Не вдалося';

  @override
  String get failedToLoad => 'Не вдалося завантажити';

  @override
  String failedToLoadFeeds(String error) {
    return 'Не вдалося завантажити стрічки: $error';
  }

  @override
  String get failedToLoadGifs => 'Не вдалося завантажити GIF';

  @override
  String failedToLoadLogs(String error) {
    return 'Не вдалося завантажити журнали: $error';
  }

  @override
  String get failedToLoadRepos => 'Не вдалося завантажити репозиторії';

  @override
  String get failedToLoadWorkspaces => 'Не вдалося завантажити робочі простори';

  @override
  String failedToStartAiReview(String error) {
    return 'Не вдалося почати AI-перевірку: $error';
  }

  @override
  String get failedToStartMicTest => 'Не вдалося почати перевірку мікрофона.';

  @override
  String failedToSubmitReview(String error) {
    return 'Не вдалося надіслати перевірку: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Не вдалося вивантажити $name: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Не вдалося: $error';
  }

  @override
  String get failure => 'Збій';

  @override
  String get feedAlreadyExists => 'Стрічка з цим URL уже існує.';

  @override
  String get feedUrlExample => 'напр. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'URL стрічки';

  @override
  String feedsCount(int count) {
    return 'Стрічки ($count)';
  }

  @override
  String get filesChanged => 'Змінені файли';

  @override
  String filesCount(int count) {
    return '$count file(s)';
  }

  @override
  String get filesMentionSection => 'Файли';

  @override
  String get filterFilesHint => 'Фільтрувати файли…';

  @override
  String get filterLists => 'Фільтрувати списки';

  @override
  String get filterSkillsPlaceholder => 'Фільтрувати навички…';

  @override
  String get finish => 'Завершити';

  @override
  String get fix => 'Виправити';

  @override
  String get forward => 'Вперед';

  @override
  String get general => 'Загальні';

  @override
  String get githubLink => 'Посилання GitHub';

  @override
  String get claudeStatusFetchFailed =>
      'Не вдалося з\'єднатися зі status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Відкрити status.claude.com';

  @override
  String get githubStatusFetchFailed =>
      'Не вдалося з\'єднатися з githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub повідомляє про проблеми';

  @override
  String githubDegradedStatusLine(String status) {
    return 'Стан GitHub: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'Стан GitHub: $status. Дані pull request можуть бути застарілими або неповними, поки сервіс не відновиться.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Відкрити githubstatus.com';

  @override
  String get githubStatusRefresh => 'Оновити';

  @override
  String githubStatusUpdated(String time) {
    return 'Оновлено $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'Не вдалося з\'єднатися зі status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Відкрити status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed =>
      'Не вдалося з\'єднатися зі status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Відкрити status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Обслуговування';

  @override
  String get serviceStatusMajorIssues => 'Серйозні проблеми';

  @override
  String get serviceStatusMinorIssues => 'Незначні проблеми';

  @override
  String get serviceStatusOperational => 'Працює';

  @override
  String get serviceStatusOutage => 'Збій';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Стан сервісів';

  @override
  String get serviceStatusUnknown => 'Невідомо';

  @override
  String lastChecked(String time) {
    return 'Перевірено $time';
  }

  @override
  String get lastCheckedRecently => 'Перевірено нещодавно';

  @override
  String get giveYourWorkAHome => 'Дайте своїй роботі дім.';

  @override
  String get goBack => 'Назад';

  @override
  String get goForward => 'Вперед';

  @override
  String get googleFonts => 'Шрифти Google';

  @override
  String get high => 'Високий';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count години тому',
      many: '$count годин тому',
      few: '$count години тому',
      one: '$count годину тому',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'зараз';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count хв';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count год';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count д';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count міс.';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count р';
  }

  @override
  String get images => 'Зображення';

  @override
  String get inactive => 'Неактивний';

  @override
  String get install => 'Установити';

  @override
  String installedVersion(String version) {
    return 'Установлено $version';
  }

  @override
  String get invite => 'Запросити';

  @override
  String get isolateAgentExecution => 'Ізолювати виконання агента.';

  @override
  String get justNow => 'Щойно';

  @override
  String get keepSandboxing => 'Залишити пісочницю';

  @override
  String get keybindingAddRepository => 'Додати репозиторій';

  @override
  String get keybindingCommandPalette => 'Палітра команд';

  @override
  String get keybindingFocusSearch => 'Фокус на пошук';

  @override
  String get keybindingNewWorkspace => 'Новий робочий простір';

  @override
  String get keybindingNextArticle => 'Наступна стаття';

  @override
  String get keybindingNextSpace => 'Наступний простір';

  @override
  String get keybindingNextWorkspace => 'Наступний робочий простір';

  @override
  String get keybindingOpenArticle => 'Відкрити статтю';

  @override
  String get keybindingOpenPr => 'Відкрити PR';

  @override
  String get keybindingOpenSettings => 'Відкрити налаштування';

  @override
  String get keybindingOpenWorkspace => 'Відкрити робочий простір';

  @override
  String get keybindingPreviousArticle => 'Попередня стаття';

  @override
  String get keybindingPreviousSpace => 'Попередній простір';

  @override
  String get keybindingPreviousWorkspace => 'Попередній робочий простір';

  @override
  String get keybindingRefresh => 'Оновити';

  @override
  String get keybindingSendMessage => 'Надіслати повідомлення';

  @override
  String get keybindingToggleBookmark => 'Перемкнути закладку';

  @override
  String get keybindingToggleTheme => 'Перемкнути тему';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Перемкнути перемикач робочих просторів';

  @override
  String get keybindingWorkspace1 => 'Робочий простір 1';

  @override
  String get keybindingWorkspace2 => 'Робочий простір 2';

  @override
  String get keybindingWorkspace3 => 'Робочий простір 3';

  @override
  String get keybindingWorkspace4 => 'Робочий простір 4';

  @override
  String get keybindingWorkspace5 => 'Робочий простір 5';

  @override
  String get keybindingWorkspace6 => 'Робочий простір 6';

  @override
  String get keybindingWorkspace7 => 'Робочий простір 7';

  @override
  String get keybindingWorkspace8 => 'Робочий простір 8';

  @override
  String get keybindingWorkspace9 => 'Робочий простір 9';

  @override
  String get killRunning => 'Завершити запущені';

  @override
  String get languageSystem => 'Системна';

  @override
  String get leaveACommentEllipsis => 'Залишити коментар…';

  @override
  String get legendLabel => 'Легенда';

  @override
  String get lessLabel => 'Менше';

  @override
  String get letsPluginTools => 'Підключімо ваші інструменти.';

  @override
  String get level => 'Рівень';

  @override
  String get loadingModels => 'Завантаження моделей…';

  @override
  String get logLevel => 'Рівень журналу';

  @override
  String get logs => 'Журнали';

  @override
  String get low => 'Низький';

  @override
  String get maintenance => 'Обслуговування';

  @override
  String get manageParticipants => 'Керувати учасниками';

  @override
  String get manageWorkspaces => 'Керувати робочими просторами';

  @override
  String get reorderWorkspace => 'Змінити порядок робочого простору';

  @override
  String get matchOsAppearance =>
      'Відповідати оформленню ОС або вибрати фіксований режим.';

  @override
  String get mcpNotAvailableOnServer =>
      'Керування MCP-сервером недоступне на підключеному сервері.';

  @override
  String get modelManagedOnServer =>
      'Ця модель працює на сервері й керується там.';

  @override
  String get mcpServer => 'MCP-сервер';

  @override
  String get medium => 'Середній';

  @override
  String get memoryDataHint =>
      'Факти й політики з’являтимуться тут під час роботи агентів.';

  @override
  String get merge => 'Злити';

  @override
  String get merged => 'Злито';

  @override
  String get messagePlaceholder => 'Повідомлення… (@ — згадати, / — команди)';

  @override
  String get runSettingsDialogTitle => 'Модель і зусилля';

  @override
  String get runSettingsSearchHint => 'Пошук моделей';

  @override
  String get runSettingsUseDefault =>
      'Використовувати типову для робочого простору';

  @override
  String get runSettingsNoDefault => 'Типову для робочого простору не задано';

  @override
  String get runSettingsNoModels =>
      'Моделей немає. Підключіть провайдера в налаштуваннях.';

  @override
  String get runSettingsEffort => 'Зусилля';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Зусилля для $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Виберіть модель';

  @override
  String get composerProviderSignInChip => 'Увійдіть до провайдера';

  @override
  String get composerProviderMissingChip => 'Немає доступної моделі';

  @override
  String get composerProviderNoticeOwner =>
      'У цьому робочому просторі ще немає моделі, яка може працювати. Увійдіть до провайдера моделей, щоб спілкуватися з агентом.';

  @override
  String get composerProviderNoticeMember =>
      'У цьому робочому просторі ще немає моделі, яка може працювати. Попросіть власника сервера увійти до провайдера моделей, щоб ви могли спілкуватися з агентом.';

  @override
  String get composerProviderNoticeAction => 'Відкрити провайдери';

  @override
  String get composerProviderSendBlocked =>
      'У цьому робочому просторі немає моделі, яка може працювати';

  @override
  String get composerModelsUnknownNotice =>
      'Не вдалося прочитати список моделей, які може запускати цей робочий простір. Ви все одно можете надіслати повідомлення.';

  @override
  String get composerProviderCheckAgain => 'Перевірити ще раз';

  @override
  String get runSettingsModelsUnreadable =>
      'Провайдери моделей зараз не вдалося прочитати, тож жодну модель не можна показати. Спробуйте ще раз.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Не вдалося прочитати моделі для $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Модель: $model. Змінити модель і зусилля';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Модель: $model, зусилля: $effort. Змінити модель і зусилля';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (типова для робочого простору)';
  }

  @override
  String get refusalConversationArchived =>
      'Цю розмову архівовано. Розархівуйте її, щоб знову запустити агента.';

  @override
  String get refusalSpaceArchived =>
      'Цей простір архівовано. Розархівуйте його, щоб знову запустити агентів.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Тепер ця модель є типовою для робочого простору. Змінити її можна в Налаштування → Робочий простір → Моделі.';

  @override
  String get childStateHeld => 'Утримано';

  @override
  String get childStateWaiting => 'Очікування';

  @override
  String get runSettingsMissing => 'Спершу виберіть модель для цієї розмови';

  @override
  String get refusalAgentDepthExceeded =>
      'Дочірня розмова такої глибини не може запустити іншу.';

  @override
  String get refusalAgentRosterFull =>
      'У цій розмові вже стільки дочірніх розмов, скільки вона може утримувати. Спочатку закрийте одну.';

  @override
  String get refusalAgentMessageTooLong =>
      'Це повідомлення занадто довге, щоб надіслати його агенту.';

  @override
  String get refusalAgentRateLimited =>
      'Забагато повідомлень цьому агенту одночасно. Зачекайте трохи і спробуйте знову.';

  @override
  String get refusalAgentReplyCycle => 'Ці агенти вже очікують один одного.';

  @override
  String get refusalAgentBadReply =>
      'Ця відповідь не відповідає жодному відкритому питанню.';

  @override
  String get refusalAgentQuestionAnswered => 'На це питання вже є відповідь.';

  @override
  String get refusalAgentTitleTaken =>
      'Інша дочірня розмова тут уже має таку назву.';

  @override
  String get refusalAgentTitleInvalid =>
      'Назва дочірньої розмови має містити від 1 до 80 символів і не може бути «parent», «all» або «you».';

  @override
  String get refusalAgentUnknownTitle =>
      'Тут немає дочірньої розмови з такою назвою.';

  @override
  String get refusalAgentChildClosed =>
      'Цю дочірню розмову закрито, і вона більше не приймає повідомлень.';

  @override
  String get refusalConversationNotChild =>
      'Так можна зупинити або закрити лише дочірню розмову.';

  @override
  String get refusalConversationChildMode =>
      'Режим дочірньої розмови не можна змінити.';

  @override
  String get refusalConversationChildTarget =>
      'Дочірню розмову тут не можна використати. Виберіть розмову, до якої вона належить.';

  @override
  String get refusalConversationChildArchive =>
      'Дочірня розмова архівується разом із розмовою, до якої належить. Натомість закрийте її.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Цей план уже схвалено, відхилено або замінено.';

  @override
  String get refusalPipelineRunNotYours =>
      'Змінити це може лише особа, від імені якої працює запуск.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Новий ліміт має бути вищим за поточний і за вже витрачене та не більшим за $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Спершу хтось підняв ліміт. Перевірте новий ліміт і спробуйте ще раз.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Сервер зберігає це налаштування; тут його не можна змінити.';

  @override
  String get refusalAgentTurnCeiling =>
      'Ця розмова та її дочірні розмови вже надіслали стільки повідомлень, скільки дозволяє один хід. Спробуйте знову після початку наступного ходу основної розмови.';

  @override
  String get refusalAgentBusBusy =>
      'Ця розмова та її дочірні розмови зайняті. Спробуйте ще раз за мить.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Робочий простір більше не може запускати цю модель. Виберіть іншу модель і спробуйте ще раз.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Типова модель робочого простору не може працювати на цьому сервері. Виберіть модель для цієї розмови або змініть типову в Налаштування → Робочий простір → Моделі.';

  @override
  String get refusalModelOverrideInvalid =>
      'Сервер не знає цієї моделі. Виберіть модель зі списку.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Цей бюджет некоректний. Перевірте місячний ліміт і поріг попередження.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Робочий простір не може запускати цю модель перевіряльника. Виберіть іншого перевіряльника.';

  @override
  String get refusalConversationChildFork =>
      'Дочірню розмову не можна розгалузити. Натомість розгалузіть її основну розмову.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Відповісти на цей запит може лише особа, для якої працює цей агент, або адміністратор робочого простору.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Цей тип дій завжди запитує підтвердження. Правило не може його дозволити.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap — найвищий ліміт, який може мати запуск.';
  }

  @override
  String get refusalTicketAlreadyStarted => 'Цей тікет уже запущено з ШІ.';

  @override
  String get refusalTicketClosed => 'Закритий тікет не можна запустити з ШІ.';

  @override
  String get refusalTicketSpaceMissing =>
      'Для цього тікета немає простору, де можна почати розмову.';

  @override
  String get navConversations => 'Простори';

  @override
  String get microphonePermissionDenied => 'Доступ до мікрофона відхилено.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилин тому',
      many: '$count хвилин тому',
      few: '$count хвилини тому',
      one: '$count хвилину тому',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Модель';

  @override
  String get modified => 'Змінено';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count місяців тому',
      many: '$count місяців тому',
      few: '$count місяці тому',
      one: '$count місяць тому',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Більше';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Назва';

  @override
  String get nameAndUrlRequired => 'Потрібні назва й URL';

  @override
  String get nameLabel => 'Назва';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Нативна пісочниця доступна на $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Потрібне встановлення нативної пісочниці';

  @override
  String get navObservability => 'Спостережуваність';

  @override
  String get navSettings => 'Налаштування';

  @override
  String get exitSettings => 'Вийти з налаштувань';

  @override
  String networkBlockCount(int count) {
    return '$count мережевих блокувань';
  }

  @override
  String get neutral => 'Нейтральний';

  @override
  String get newCommitsPushed =>
      'Надіслано нові коміти — натисніть, щоб оновити diff';

  @override
  String get newsfeed => 'Стрічка новин';

  @override
  String get newsfeedLabel => 'Стрічка новин';

  @override
  String get newsfeedSettingsDescription =>
      'Керуйте підписаними стрічками та параметрами читання.';

  @override
  String get newsfeedSettingsTitle => 'Налаштування стрічки новин';

  @override
  String get nextMatch => 'Наступний збіг (↵)';

  @override
  String get noActiveWorkspace =>
      'Не вибрано активний робочий простір або репозиторій.';

  @override
  String get noActiveWorkspaceCreate => 'Немає активного робочого простору';

  @override
  String get noActiveWorkspaceGithub =>
      'Немає активного робочого простору з репозиторієм GitHub.';

  @override
  String get noArticlesYet => 'Ще немає статей';

  @override
  String get noArticlesYetBody => 'Тут з’являтимуться статті з ваших стрічок.';

  @override
  String get noExecutionLogsYet => 'Ще немає журналів виконання';

  @override
  String get noFacts => 'Ще немає фактів';

  @override
  String get noFeedsYet => 'Ще немає стрічок';

  @override
  String get noFileAnchor =>
      'Немає прив’язки до файлу — не можна додати вбудований коментар.';

  @override
  String get noFileChangesInScope => 'У цій області немає змін файлів';

  @override
  String get noGifsFound => 'GIF-файлів не знайдено';

  @override
  String get noInputDevicesDetected =>
      'Пристроїв введення не виявлено — використовується системний стандарт.';

  @override
  String get noMatchingFiles => 'Немає відповідних файлів';

  @override
  String get noMatchingGoogleFonts => 'Немає відповідних Google Fonts.';

  @override
  String get noMemoryData => 'Ще немає даних пам’яті';

  @override
  String get noMessagesYet => 'Повідомлень ще немає';

  @override
  String get noOpenPullRequests => 'Немає відкритих pull request';

  @override
  String get noPolicies => 'Політик ще немає';

  @override
  String get noReposInWorkspaceYet =>
      'У цьому робочому просторі ще немає репозиторіїв';

  @override
  String get noRunnersDetected =>
      'Раннерів ще не виявлено. Оновіть, щоб сканувати знову.';

  @override
  String get noSavedArticles => 'Немає збережених статей';

  @override
  String get noSavedArticlesBody => 'Збережені статті з’являться тут.';

  @override
  String get noSystemFonts => 'Системних шрифтів не виявлено.';

  @override
  String get noWorkingMemory => 'Нотаток у робочій пам’яті ще немає.';

  @override
  String get notAvailable => 'Недоступно';

  @override
  String get notConfiguredLabel => 'Не налаштовано.';

  @override
  String get notFoundLabel => 'Не знайдено';

  @override
  String get notes => 'Нотатки';

  @override
  String get notificationAgentFinished => 'Агент завершив роботу';

  @override
  String get notificationPrMentioned => 'Згадка в pull request';

  @override
  String get notificationNewMessages => 'Нові повідомлення';

  @override
  String get notificationPrMerged => 'PR злито';

  @override
  String get notificationPrPublished => 'PR опубліковано';

  @override
  String get notificationReviewRequested => 'Запит на рев’ю';

  @override
  String get notifications => 'Сповіщення';

  @override
  String get notifyAgentRunCompleted =>
      'Сповіщати, коли агент завершує запуск.';

  @override
  String get notifyPrMentioned =>
      'Сповіщати, коли вас згадують у pull request.';

  @override
  String get notifyNewMessages => 'Сповіщати, коли вас згадують у просторі.';

  @override
  String get notifyPrMerged => 'Сповіщати, коли pull request злито.';

  @override
  String get notifyPrPublished =>
      'Сповіщати, коли агент публікує pull request.';

  @override
  String get notifyReviewRequested =>
      'Сповіщати, коли вас просять зробити рев’ю pull request.';

  @override
  String get notificationReviewStale => 'Рев’ю застаріло';

  @override
  String get notifyReviewStale =>
      'Коли в pull request, який ви вже рев’ювали, з’являються нові коміти';

  @override
  String get notificationPrMergeReadiness => 'Готово до злиття';

  @override
  String get notifyPrMergeReadiness =>
      'Сповіщати, коли написаний вами pull request стає готовим до злиття або перестає ним бути.';

  @override
  String get notificationPrReviewDecision => 'Рішення рев’ю';

  @override
  String get notifyPrReviewDecision =>
      'Сповіщати, коли рецензент схвалює, запитує зміни або схвалення скасовують.';

  @override
  String get notificationPrChecksStatus => 'Перевірки';

  @override
  String get notifyPrChecksStatus =>
      'Сповіщати, коли CI не проходить на написаному вами pull request, і коли він відновлюється.';

  @override
  String get notificationPrThreadActivity => 'Обговорення рев’ю';

  @override
  String get notifyPrThreadActivity =>
      'Сповіщати, коли хтось відповідає в обговоренні, у якому ви є, або закриває його.';

  @override
  String get notificationPrReminder => 'Нагадування про pull request';

  @override
  String get notifyPrReminder =>
      'Сповіщати, коли настає нагадування, яке ви встановили для pull request.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Нагадування: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Готово до злиття';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle має все необхідне.';
  }

  @override
  String get notificationPrMergeBlocked => 'Більше не можна злити';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle конфліктує з базовою гілкою.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle відстає від базової гілки.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle очікує обов’язкового рев’ю.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Рецензент запросив зміни в $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Перевірки не проходять у $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle більше не можна злити.';
  }

  @override
  String get notificationPrApproved => 'Pull request схвалено';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login схвалив $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle схвалено';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рецензентів ще мають відповісти',
      many: '$count рецензентів ще мають відповісти',
      few: '$count рецензенти ще мають відповісти',
      one: '$count рецензент ще має відповісти',
      zero: 'немає рецензентів',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Запитано зміни';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login запросив зміни в $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'У $prTitle запитано зміни';
  }

  @override
  String get notificationPrReviewDismissed => 'Схвалення скасовано';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle знову потребує рев’ю.';
  }

  @override
  String get notificationPrChecksFailed => 'Перевірки не пройшли';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName не пройшла на $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Перевірки не проходять на $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Перевірки проходять';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle знову зелений.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login згадав вас у $location';
  }

  @override
  String get notificationPrThreadReplied => 'Нова відповідь';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login відповів у $location';
  }

  @override
  String get notificationPrThreadResolved => 'Обговорення розв’язано';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Ваше обговорення в $location розв’язано.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Ваше обговорення в $location у pull request $pullRequest розв’язано.';
  }

  @override
  String get notificationGroupAgents => 'Агенти';

  @override
  String get notificationGroupPullRequests => 'Pull requests';

  @override
  String get notificationGroupMessages => 'Повідомлення';

  @override
  String get notificationGroupTickets => 'Тікети';

  @override
  String get notificationGroupCalendar => 'Календар';

  @override
  String get notificationGroupMachines => 'Машини';

  @override
  String get notificationSectionSound => 'Звук';

  @override
  String get notificationSectionSchedule => 'Розклад';

  @override
  String get notificationSectionEvents => 'Події';

  @override
  String get notificationsMutedRepos => 'Вимкнені репозиторії';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count репозиторіїв вимкнено',
      many: '$count репозиторіїв вимкнено',
      few: '$count репозиторії вимкнено',
      one: '$count репозиторій вимкнено',
      zero: 'Немає вимкнених репозиторіїв',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Вимкнути цей репозиторій';

  @override
  String get onboardingLinuxDescription =>
      'Control Center може використовувати контейнери Linux, щоб ізолювати виконання агентів.';

  @override
  String get onboardingMacosDescription =>
      'Control Center використовує нативну пісочницю на macOS, щоб ізолювати виконання агентів.';

  @override
  String get onboardingUnsupportedDescription =>
      'Пісочниця недоступна на цій платформі. Агенти виконуватимуться без ізоляції.';

  @override
  String get openArticlesInApp => 'Відкривати статті в застосунку';

  @override
  String get openInBrowser => 'Відкрити в браузері';

  @override
  String get openedInYourBrowser => 'Відкрито у браузері.';

  @override
  String get openLabel => 'Відкрити';

  @override
  String get openOnGithub => 'Відкрити на GitHub';

  @override
  String get openStatus => 'Відкритий';

  @override
  String get otherLabel => 'Інше';

  @override
  String get ownerOrganization => 'Власник / організація';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Пройдено';

  @override
  String get pasteValueHere => 'Вставте значення сюди';

  @override
  String get policies => 'Політики';

  @override
  String get policiesHint =>
      'Політики з’являться тут, щойно агенти підвищать факти.';

  @override
  String get policy => 'Політика';

  @override
  String get popular => 'Популярні';

  @override
  String get port => 'Порт';

  @override
  String get postingEllipsis => 'Публікація…';

  @override
  String get prCommits => 'Коміти';

  @override
  String get prMergedBody => 'Pull request об’єднано';

  @override
  String get prMoreActions => 'Більше дій';

  @override
  String get prMenuOpenIn => 'Відкрити в';

  @override
  String get prMenuCopyPrompt => 'Як промпт';

  @override
  String get prMenuCopyNumber => 'Номер pull request';

  @override
  String get prMenuCopyAppLink => 'Посилання на застосунок';

  @override
  String get prMenuCopyTitleLink => 'Назва як посилання Markdown';

  @override
  String get prMenuCopyBranch => 'Назва гілки';

  @override
  String get prMenuCopyCheckout => 'Команда checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'URL на $forge';
  }

  @override
  String get prMenuRemindMe => 'Нагадати мені';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Спробуйте: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Через годину';

  @override
  String get prReminderInThreeHours => 'Через 3 години';

  @override
  String get prReminderTomorrow => 'Завтра';

  @override
  String get prReminderNextWeek => 'Наступного тижня';

  @override
  String get prReminderNextMonth => 'Через місяць';

  @override
  String prReminderAt(String time) {
    return 'Нагадати $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Введіть час, наприклад $clock або $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 дні';

  @override
  String get prReminderExampleWeeks => 'через 5 тижнів';

  @override
  String get prReminderInputRelativeMarkers => 'через';

  @override
  String get prReminderInputMinutes => 'хв|хвилина|хвилини|хвилин|хвилину';

  @override
  String get prReminderInputHours => 'год|година|години|годин|годину';

  @override
  String get prReminderInputDays => 'дн|день|дні|днів';

  @override
  String get prReminderInputWeeks => 'тиж|тиждень|тижні|тижнів|тижня';

  @override
  String get prReminderInputMonths => 'міс|місяць|місяці|місяців|місяця';

  @override
  String get prReminderInputOne =>
      'один|одна|одне|одну|одного|одному|одній|одним|одною';

  @override
  String get prReminderInputToday => 'сьогодні';

  @override
  String get prReminderInputTomorrow => 'завтра';

  @override
  String get prReminderInputNextWeek =>
      'наступного тижня|наступного тиждня|наступний тиждень|на наступному тижні';

  @override
  String get prReminderInputWeekdayLeadIns =>
      'наступного|наступної|наступну|наступний|в|у';

  @override
  String get prReminderInputAt => 'о|об|в';

  @override
  String get prReminderInputClockMarkers => 'год';

  @override
  String get prReminderInputNoon => 'опівдні|полудень|полудні';

  @override
  String get prReminderInputMidnight => 'опівночі|північ|опівніч';

  @override
  String get prReminderInputMorning => 'ранок|ранку|вранці|зранку|ранком';

  @override
  String get prReminderInputAfternoon => 'після обіду|по обіді|пополудні';

  @override
  String get prReminderInputEvening =>
      'вечір|увечері|ввечері|вечором|сьогодні ввечері';

  @override
  String prReminderSetFor(String time) {
    return 'Нагадування на $time';
  }

  @override
  String get prReminderCancel => 'Скасувати нагадування';

  @override
  String get prReminderCancelled => 'Нагадування скасовано';

  @override
  String prReminderFailed(String error) {
    return 'Не вдалося зберегти нагадування: $error';
  }

  @override
  String get prTitle => 'Назва PR';

  @override
  String get reviewCommentHint =>
      'Просто натисніть схвалити — або додайте коментар чи реакцію…';

  @override
  String get nothingToPreview => 'Немає що попередньо переглянути';

  @override
  String get previousMatch => 'Попередній збіг (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Пріоритетні рев’ю та огляд репозиторію.';

  @override
  String get prsCreated => 'Створені PR';

  @override
  String get prsMerged => 'Об’єднані PR';

  @override
  String get publishToGithub => 'Опублікувати на GitHub';

  @override
  String get published => 'Опубліковано';

  @override
  String get pullRequestApproved => 'Pull request схвалено';

  @override
  String get pullRequests => 'Pull requests';

  @override
  String get questionLabel => 'Питання';

  @override
  String get queued => 'У черзі';

  @override
  String get react => 'React';

  @override
  String get readerPreferences => 'Налаштування читача';

  @override
  String get reasoningEffort => 'Зусилля міркування';

  @override
  String get recommendLabel => 'Рекомендовано';

  @override
  String recordingFromDevice(String device) {
    return 'Запис із $device.';
  }

  @override
  String get redownload => 'Завантажити знову';

  @override
  String get redownloadEmbeddingModel => 'Завантажити модель ембедингів знову?';

  @override
  String get redownloadVoiceModel => 'Завантажити голосову модель знову?';

  @override
  String get refinePlan => 'Уточнити план';

  @override
  String get refresh => 'Оновити';

  @override
  String get refreshAll => 'Оновити все';

  @override
  String get refreshAllFeeds => 'Оновити всі стрічки';

  @override
  String get reject => 'Відхилити';

  @override
  String get rejected => 'Відхилено';

  @override
  String get reload => 'Перезавантажити';

  @override
  String get remove => 'Видалити';

  @override
  String get removeBookmark => 'Видалити закладку';

  @override
  String get removeEmbeddingModel => 'Видалити модель ембедингів?';

  @override
  String get removeLogo => 'Видалити логотип';

  @override
  String get removeRepoFromWorkspace =>
      'Видалити репозиторій із робочого простору?';

  @override
  String get removeVoiceModel => 'Видалити голосову модель?';

  @override
  String get removed => 'Видалено';

  @override
  String get renamed => 'Перейменовано';

  @override
  String get reopen => 'Відкрити знову';

  @override
  String get resolve => 'Розв\'язати';

  @override
  String get replyEllipsis => 'Відповісти…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name буде видалено з цього робочого простору. Локальні файли на диску не змінюються.';
  }

  @override
  String get repoNoAccessBadge => 'Немає доступу';

  @override
  String reposCount(int count) {
    return 'Репозиторії ($count)';
  }

  @override
  String get reposDescription =>
      'Локальні копії, з якими працює цей робочий простір.';

  @override
  String get repositories => 'Репозиторії';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count репозиторіїв',
      many: '$count репозиторіїв',
      few: '$count репозиторії',
      one: '1 репозиторій',
    );
    return 'Не вдалося додати $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count репозиторіїв додано',
      many: '$count репозиторіїв додано',
      few: '$count репозиторії додано',
      one: 'Репозиторій додано',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Налаштування репозиторіїв';

  @override
  String get repositoryName => 'Назва репозиторію';

  @override
  String get requestChanges => 'Запросити зміни';

  @override
  String get requested => 'Запитано';

  @override
  String get requestedChanges => 'Запитані зміни';

  @override
  String get requirements => 'Вимоги';

  @override
  String get reset => 'Скинути';

  @override
  String get resolved => 'Розв\'язано';

  @override
  String get enclosedTerminalTitle => 'Вбудований термінал';

  @override
  String get enclosedTerminalStart => 'Відкрити shell';

  @override
  String get enclosedTerminalStartHint =>
      'Цей shell працює в одноразовій VM цієї розмови. Він запускається, коли ви його відкриваєте, а не під час старту програми.';

  @override
  String get terminalStreamReconnecting =>
      'потік перервано — повторне з\'єднання…';

  @override
  String get terminalStreamError => 'помилка потоку:';

  @override
  String get terminalShellExited => 'shell завершився';

  @override
  String get restartShell => 'Перезапустити shell';

  @override
  String get retry => 'Повторити';

  @override
  String get review => 'Рев\'ю';

  @override
  String get reviewedByMe => 'Перевірені мною';

  @override
  String get reviewers => 'Рев\'юери';

  @override
  String get roleLabel => 'Роль';

  @override
  String get ruleHint => 'Правило політики (підтримується markdown)';

  @override
  String get ruleLabel => 'Правило';

  @override
  String get running => 'Виконується';

  @override
  String get runningLabel => 'виконується';

  @override
  String get runs => 'Запуски';

  @override
  String get sandboxBackendNativeLabel => 'Нативна пісочниця';

  @override
  String get sandboxBackendMicrovmLabel => 'Ізольована VM';

  @override
  String get sandboxBackendNoneLabel => 'Без ізоляції';

  @override
  String get sandboxLinuxInstall =>
      'Нативна пісочниця на Linux/WSL2 використовує bubblewrap. Встановіть так:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Нативна пісочниця вбудована в macOS — використовує Apple Seatbelt (`sandbox-exec`). Встановлення не потрібне.';

  @override
  String get sandboxUnsupported =>
      'Нативна пісочниця ще не підтримується на цій платформі. Застосовується «Без ізоляції».';

  @override
  String get sandboxingDisabledDescription =>
      'Агенти виконуються безпосередньо на хості з повним середовищем — не рекомендовано.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Усі виклики агентів проходять через $backend.';
  }

  @override
  String get save => 'Зберегти';

  @override
  String get saveChanges => 'Зберегти зміни';

  @override
  String get adapterArguments => 'Додаткові аргументи';

  @override
  String get adapterArgumentsHint => 'Додаткові CLI-прапорці (напр. --yolo)';

  @override
  String get addVariable => 'Додати змінну';

  @override
  String get environmentVariables => 'Змінні середовища';

  @override
  String get environmentVariablesDescription =>
      'Користувацькі змінні середовища для цього адаптера (напр. ключі API). Зберігаються у зв’язці ключів.';

  @override
  String get variableKey => 'Ключ';

  @override
  String get variableValue => 'Значення';

  @override
  String get savingEllipsis => 'Збереження…';

  @override
  String get scopeDiffToCommits =>
      'Обмежити diff комітами — Shift-клік для діапазону';

  @override
  String get noPrsMatchSearch => 'Немає відповідних pull request';

  @override
  String get searchFactsHint => 'Шукати факти...';

  @override
  String get searchFonts => 'Шукати шрифти…';

  @override
  String get searchGifs => 'Шукати GIF';

  @override
  String get searchGifsHint => 'Шукати в KLIPY';

  @override
  String get searchInDiffHint => 'Шукати в diff…';

  @override
  String get searchPlaceholder => 'Пошук…';

  @override
  String get searching => 'Пошук…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунд тому',
      many: '$count секунд тому',
      few: '$count секунди тому',
      one: '$count секунду тому',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Вибрати розмову';

  @override
  String get selectLabel => 'Вибрати';

  @override
  String get semanticSearch => 'Семантичний пошук';

  @override
  String get send => 'Надіслати';

  @override
  String get sendFirstMessage => 'Надіслати перше повідомлення';

  @override
  String get sendMessage => 'Надіслати повідомлення';

  @override
  String setGithubLinkDescription(String name) {
    return 'Укажіть власника та назву репозиторію GitHub для $name. Це потрібно, щоб розпізнавати посилання на PR і issue на кшталт #123 у markdown.';
  }

  @override
  String get setLabel => 'Задати';

  @override
  String get settingsLabel => 'Налаштування';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsLanguageDescription => 'Виберіть мову застосунку.';

  @override
  String get showNativeNotifications =>
      'Показувати системні сповіщення про події.';

  @override
  String get signedIn => 'Вхід виконано.';

  @override
  String signedInAs(String username) {
    return 'Ви увійшли як $username.';
  }

  @override
  String get skillNameRequired => 'Потрібна назва скіла.';

  @override
  String skillSaved(String name) {
    return 'Скіл «$name» збережено.';
  }

  @override
  String get skillsSourcesTab => 'Джерела';

  @override
  String get skillsGroupWorkspace => 'Робочий простір';

  @override
  String get skillsGroupRepositories => 'Репозиторії';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Ця навичка постачається в $repo, тож змінюється там. Кожен запуск у цьому робочому просторі може її використовувати.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Скіли встановлюються з доданих репозиторіїв GitHub. Метадані репозиторію ненадійні — справжній сигнал безпеки дає антивірусне сканування.';

  @override
  String get skillSourcesEmpty => 'Немає репозиторіїв скілів';

  @override
  String get skillSourcesEmptyHint =>
      'Додайте репозиторій GitHub, щоб переглянути його скіли.';

  @override
  String get skillSourceAdd => 'Додати репозиторій';

  @override
  String get skillSourceAddTitle => 'Додати репозиторій скілів';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Введіть URL репозиторію GitHub (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Репозиторій $repo додано.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Репозиторій $repo уже додано.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Репозиторій $repo вилучено.';
  }

  @override
  String get skillSourceRemove => 'Вилучити';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Вилучити $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Установлені скіли залишаться. Вилучається лише каталог репозиторію.';

  @override
  String get skillSourceNoSkills =>
      'У цьому репозиторії немає скілів (скіл — це каталог із файлом SKILL.md).';

  @override
  String get skillSourceRefresh => 'Оновити';

  @override
  String get skillSourceInstalledBadge => 'Установлено';

  @override
  String get skillSourceUpdateBadge => 'Є оновлення';

  @override
  String get skillSourceSlugTaken => 'Назва зайнята';

  @override
  String skillSourceFilesCount(num count) {
    return '$count files';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'У цього скіла немає README.';

  @override
  String get skillSourceNoMatches => 'Жоден скіл не відповідає фільтру.';

  @override
  String get skillUpdateAction => 'Оновити';

  @override
  String get skillUninstallAction => 'Видалити';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Видалити «$slug»?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Скіл «$slug» видалено.';
  }

  @override
  String get skillFindingLine => 'рядок';

  @override
  String get skillInstallAnywayOverride =>
      'Я розумію ризик — установити все одно';

  @override
  String skillInstalled(String slug) {
    return 'Скіл «$slug» установлено.';
  }

  @override
  String get skillPreviewCapabilities => 'Можливості';

  @override
  String get skillPreviewFindings => 'Виявлення';

  @override
  String get skillPreviewGuardedActions => 'Захищені дії';

  @override
  String get skillPreviewLlmReviewed => 'Перевірено LLM';

  @override
  String get skillPreviewNoCapabilities => 'Можливості не оголошено.';

  @override
  String get skillPreviewNoFindings => 'Виявлень немає.';

  @override
  String get skillPreviewScanning => 'Сканування скіла…';

  @override
  String get skillPreviewVerdictLabel => 'Вердикт сканування';

  @override
  String get skillPreviewVerdictPass => 'Пройдено';

  @override
  String get skillPreviewVerdictQuarantine => 'На карантині';

  @override
  String get skillPreviewVerdictWarn => 'Попередження';

  @override
  String get skillQuarantineWarning =>
      'Сканер помістив цей скіл на карантин. Установлення запускає код на вашому комп’ютері. Продовжуйте лише якщо довіряєте джерелу й переглянули виявлення.';

  @override
  String get skillNotScanned => 'Не скановано';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Вручну';

  @override
  String get skillOriginRuntimeLocal => 'Локальний runtime';

  @override
  String get skillRulesStale => 'Сканування застаріле';

  @override
  String get skillSaveAnywayOverride => 'Я розумію ризик — зберегти все одно';

  @override
  String get skillSaveBlockedBody => 'Вміст заблоковано до запису.';

  @override
  String get skillSaveBlockedTitle =>
      'Збереження заблоковано шлюзом сканування';

  @override
  String get skillScanAction => 'Сканувати';

  @override
  String get skillScanAll => 'Сканувати все';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass пройдено · $warn попереджень · $quarantine в карантині';
  }

  @override
  String get skillStateDrifted => 'Змінено після встановлення';

  @override
  String get skillStateUnmanaged => 'Некерований';

  @override
  String get skillSeverityBlocked => 'Заблоковано';

  @override
  String get skillSeverityWarn => 'Попередження';

  @override
  String get skillsInstalledTab => 'Встановлені';

  @override
  String get skills => 'Навички';

  @override
  String get skipAcceptRisk => 'Пропустити — я приймаю ризик';

  @override
  String get skipForNow => 'Пропустити наразі';

  @override
  String get skipSandboxing => 'Пропустити пісочницю';

  @override
  String get skipSandboxingDialogContent =>
      'Ви впевнені, що хочете пропустити пісочницю? Це дозволить агентам виконувати код у вашій системі без ізоляції.';

  @override
  String get somethingWentWrong => 'Щось пішло не так';

  @override
  String sourceCount(int count) {
    return '$count джерело';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count джерел';
  }

  @override
  String get splitDiff => 'Розділений diff (поряд)';

  @override
  String get startLabel => 'Запустити';

  @override
  String get startOnAppLaunch => 'Запускати разом із додатком';

  @override
  String get statusLabel => 'Статус';

  @override
  String get onboardingStepConnect => 'Підключення';

  @override
  String get onboardingStepWorkspace => 'Робочий простір';

  @override
  String get onboardingStepSandbox => 'Пісочниця';

  @override
  String get onboardingStepVoice => 'Голос';

  @override
  String get stop => 'Зупинити';

  @override
  String get stopped => 'Зупинено';

  @override
  String get success => 'Успіх';

  @override
  String get successLabel => 'Успіх';

  @override
  String get suggestion => 'Пропозиція';

  @override
  String get suggestLabel => 'Пропозиція';

  @override
  String get superseded => 'Замінено';

  @override
  String get systemDefault => 'Системне за замовчуванням';

  @override
  String get systemFonts => 'Системні шрифти';

  @override
  String get systemPrompt => 'Системний промпт';

  @override
  String get talkToControlCenter => 'Говоріть із Control Center.';

  @override
  String get taskMentionSection => 'Завдання';

  @override
  String get testLabel => 'Тест';

  @override
  String get theme => 'Тема';

  @override
  String get themeDark => 'Темна';

  @override
  String get themeLight => 'Світла';

  @override
  String get themeSystem => 'Системна';

  @override
  String get thisCannotBeUndone => 'Цю дію не можна скасувати.';

  @override
  String get ticketLabel => 'Тікет';

  @override
  String get titleLabel => 'Назва';

  @override
  String get todayLabel => 'Сьогодні';

  @override
  String get topic => 'Тема';

  @override
  String get topicHint => 'напр. стек технологій, дизайн-система';

  @override
  String get totalRuns => 'Усього запусків';

  @override
  String trackingParamsCount(int count) {
    return '$count tracking params';
  }

  @override
  String get typeCommandOrSearch => 'Введіть команду або шукайте…';

  @override
  String get typography => 'Типографіка';

  @override
  String get unavailable => 'Недоступно';

  @override
  String get unifiedDiff => 'Уніфікований diff';

  @override
  String get unknownAuthor => 'Невідомий';

  @override
  String get updateLabel => 'Оновити';

  @override
  String get updateToken => 'Оновити токен';

  @override
  String updatedDaysAgo(int count) {
    return 'Оновлено $count д. тому';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Оновлено $count год. тому';
  }

  @override
  String get updatedJustNow => 'Оновлено щойно';

  @override
  String updatedMinutesAgo(int count) {
    return 'Оновлено $count хв. тому';
  }

  @override
  String get useSandbox => 'Використовувати пісочницю';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Залиште порожнім, щоб використовувати типовий User-Agent застосунку. Деякі сайти блокують небраузерні User-Agent.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Використовується системний мікрофон за замовчуванням.';

  @override
  String get viewLabel => 'Перегляд';

  @override
  String get viewLogs => 'Переглянути логи';

  @override
  String voiceInstallFailed(String error) {
    return 'Не вдалося встановити: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Не встановлено. Одноразове завантаження ~200 МБ; працює повністю на пристрої.';

  @override
  String get voiceModelNotInstalledLabel => 'Голосову модель не встановлено.';

  @override
  String get voiceRedownloadBody =>
      'Наявні файли моделі буде видалено, і архів ~200 МБ завантажиться знову. Голосова транскрипція буде недоступна, доки завантаження не завершиться.';

  @override
  String get voiceRemoveBody =>
      'Голосову транскрипцію буде вимкнено, доки ви не встановите її знову. Встановити можна будь-коли.';

  @override
  String get voiceTranscription => 'Голосова транскрипція';

  @override
  String get weakIsolationDescription =>
      'Слабка ізоляція — лише межа простору імен, без межі ядра.';

  @override
  String get whenOffServerStaysStopped =>
      'Коли вимкнено, сервер залишається зупиненим, доки ви його не запустите.';

  @override
  String get speechModel => 'Модель мовлення';

  @override
  String get speechModelHint =>
      'Використовується для транскрипції зустрічей і мікрофона композера.';

  @override
  String get voiceModelInstalled =>
      'Встановлено. Забезпечує транскрипцію зустрічей і кнопку мікрофона в композері.';

  @override
  String get meetingMicSilentWarning =>
      'Мікрофон, можливо, вимкнено — інші говорять, але сигнал не надходить на ваш мікрофон.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Запис і транскрипція залишаються на цьому комп’ютері. Підсумок пише агент, тож якщо він використовує хмарну модель, транскрипт і нотатки надсилаються цьому провайдеру.';

  @override
  String get meetingTemplates => 'Шаблони нотаток зустрічі';

  @override
  String get meetingTemplatesHint =>
      'Налаштуйте ШІ-підсумок під тип зустрічі. Активний шаблон застосовується до нових і повторно згенерованих підсумків.';

  @override
  String get meetingTemplateActive => 'Активний шаблон';

  @override
  String get meetingTemplateAdd => 'Додати шаблон';

  @override
  String get meetingTemplateNewTitle => 'Новий шаблон';

  @override
  String get meetingTemplateEditTitle => 'Редагувати шаблон';

  @override
  String get meetingTemplateNameLabel => 'Назва';

  @override
  String get meetingTemplateNameHint => 'напр. огляд спринту';

  @override
  String get meetingTemplateInstructionsLabel => 'Інструкції';

  @override
  String get meetingTemplateInstructionsHint =>
      'Як ШІ має структурувати й акцентувати ці нотатки?';

  @override
  String get agentAssistant => 'Асистент';

  @override
  String get workingMemory => 'Робоча пам’ять';

  @override
  String get workspaceName => 'Назва робочого простору';

  @override
  String get workspaceScopedSkills =>
      'Файли навичок робочого простору, прикріплені до агентів.';

  @override
  String get workspaces => 'Робочі простори';

  @override
  String get conversationWorkingMemoryHint =>
      'Нотатки, спостереження та плани, які запуски цієї розмови зберігають між ходами…';

  @override
  String get writeSkillContent => 'Напишіть вміст навички тут (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count років тому',
      many: '$count років тому',
      few: '$count роки тому',
      one: '$count рік тому',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Вчора';

  @override
  String get focusModeStart => 'Почати сеанс фокусування';

  @override
  String get focusModeConfigTitle => 'Почати сеанс фокусування';

  @override
  String get focusModeGoalLabel => 'Мета';

  @override
  String get focusModeGoalHint => 'Над чим ви працюєте?';

  @override
  String get focusModeDurationLabel => 'Тривалість';

  @override
  String get focusModeBlockNotifications => 'Блокувати сповіщення';

  @override
  String get focusModeStartButton => 'Почати';

  @override
  String get focusModeFloat => 'Згорнути на панель';

  @override
  String get dismiss => 'Відхилити';

  @override
  String get acceptAndResolve => 'Прийняти й вирішити';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Ви вже $minutes хв. робите рев’ю — дослідження показують, що якість може падати після 60 хв. Варто зробити перерву.';
  }

  @override
  String get notificationSound => 'Звук сповіщень';

  @override
  String get notificationSoundDescription =>
      'Звук, який відтворюється під час показу сповіщення.';

  @override
  String get notificationSoundNone => 'Немає';

  @override
  String get notificationSoundPing => 'Пінг';

  @override
  String get notificationSoundChime => 'Передзвін';

  @override
  String get notificationSoundSoftPing => 'М\'який пінг';

  @override
  String get notificationSoundDing => 'Дінг';

  @override
  String get notificationSoundBell => 'Дзвіночок';

  @override
  String get notificationSoundDeskBell => 'Настільний дзвіночок';

  @override
  String get notificationSoundMessageLanded => 'Надійшло повідомлення';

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
  String get notificationSoundTest => 'Тест';

  @override
  String get notificationVolume => 'Гучність';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Немає PR від @$login у цьому робочому просторі';
  }

  @override
  String get usersLabel => 'Користувачі';

  @override
  String get mergePullRequest => 'Злити pull request';

  @override
  String get forceMergePullRequest => 'Примусово злити pull request';

  @override
  String get bypassAndMerge => 'Обійти перевірки і злити';

  @override
  String get resolveConflicts => 'Вирішити конфлікти';

  @override
  String get reviewAgain => 'Повторити рев’ю';

  @override
  String get prRailActionsLabel => 'Дії з pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count комітів буде стиснуто',
      many: '$count комітів буде стиснуто',
      few: '$count коміти будуть стиснуті',
      one: '$count коміт буде стиснуто',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Зливає $head у $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return 'Переглянуто $viewed з $total файлів';
  }

  @override
  String get closePullRequest => 'Закрити pull request';

  @override
  String get closePullRequestConfirm => 'Справді закрити цей pull request?';

  @override
  String get stackedPullRequests => 'Стек pull request';

  @override
  String partOfStack(int position, int total) {
    return 'Частина стека ($position з $total)';
  }

  @override
  String get createStack => 'Створити стек';

  @override
  String get createStackDialogTitle => 'Створити стек pull request';

  @override
  String createStackDialogBody(int count) {
    return 'Ці $count pull request буде зібрано в стек знизу вгору:';
  }

  @override
  String get createStackInvalidSelection =>
      'Виберіть принаймні два pull request з одного репозиторію, щоб створити стек';

  @override
  String get createStackNotAChain =>
      'Вибрані pull request не утворюють ланцюжок: базова гілка кожного має бути гілкою head попереднього';

  @override
  String get createStackAlreadyStacked =>
      'Один або кілька вибраних pull request уже в стеку';

  @override
  String get stackCreated => 'Стек створено';

  @override
  String get stackCreationFailed => 'Не вдалося створити стек';

  @override
  String get squashAndMerge => 'Стиснути й злити';

  @override
  String get createMergeCommit => 'Створити коміт злиття';

  @override
  String get rebaseAndMerge => 'Перебазувати й злити';

  @override
  String get mergeMethod => 'Спосіб злиття';

  @override
  String get commitTitle => 'Заголовок коміту';

  @override
  String get commitDescription => 'Опис коміту';

  @override
  String get pullRequestMerged => 'Pull request злито';

  @override
  String get pullRequestClosed => 'Pull request закрито';

  @override
  String failedToMergePr(String error) {
    return 'Не вдалося злити: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Не вдалося закрити: $error';
  }

  @override
  String get markReadyForReview => 'Готово до перегляду';

  @override
  String get markReadyForReviewConfirm =>
      'Цей pull request вийде з чернетки. Рецензентів буде сповіщено, обов’язкові перевірки почнуть блокувати злиття, і запуститься автоматизація, що очікує готові pull request.';

  @override
  String get convertToDraft => 'Перетворити на чернетку';

  @override
  String get convertToDraftConfirm =>
      'Цей pull request знову стане чернеткою. Запити на рецензування буде відхилено, і його не можна буде злити, доки ви знову не позначите його готовим.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request позначено готовим до перегляду';

  @override
  String get pullRequestConvertedToDraft =>
      'Pull request перетворено на чернетку';

  @override
  String failedToMarkPrReady(String error) {
    return 'Не вдалося позначити готовим до перегляду: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Не вдалося перетворити на чернетку: $error';
  }

  @override
  String get checksFailing => 'Перевірки не проходять';

  @override
  String get reviewsPending => 'Деякі рецензії ще очікуються';

  @override
  String get mergeConflictsWithBase =>
      'У цій гілці є конфлікти, які потрібно розв’язати';

  @override
  String get branchOutOfDateWithBase => 'Ця гілка відстає від базової гілки';

  @override
  String get mergeBlockedByBranchProtection => 'Захист гілки блокує це злиття';

  @override
  String get confirm => 'Підтвердити';

  @override
  String get trustedSitesSectionTitle => 'Довірені сайти';

  @override
  String get trustedSitesEmpty =>
      'Немає довірених сайтів. Додайте домен, щоб вимкнути блокування для нього.';

  @override
  String get addTrustedSite => 'Додати довірений сайт';

  @override
  String get removeTrustedSite => 'Видалити';

  @override
  String get disableBlockingForThisSite => 'Вимкнути блокування на цьому сайті';

  @override
  String get enableBlockingForThisSite => 'Увімкнути блокування на цьому сайті';

  @override
  String get enterDomainHint => 'напр. example.com';

  @override
  String get invalidDomain => 'Введіть дійсний домен (напр. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Час завантаження сторінки вичерпано. Перезавантажте або відкрийте в браузері.';

  @override
  String get pipelinesScreenTitle => 'Конвеєри';

  @override
  String get pipelinesScreenSubtitle =>
      'Декларативні багатокрокові робочі процеси агентів';

  @override
  String get pipelinesRunPipeline => 'Запустити конвеєр';

  @override
  String get pipelineRunLauncherTitle => 'Запустити конвеєр';

  @override
  String get pipelineRunSubtitle =>
      'Оберіть конвеєр і заповніть його входи, щоб почати запуск.';

  @override
  String get pipelineRunNoInputsBadge => 'Немає входів';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count входу',
      many: '$count входів',
      few: '$count входи',
      one: '1 вхід',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Цей конвеєр не потребує входів.';

  @override
  String get pipelineRunSubmit => 'Запустити конвеєр';

  @override
  String get pipelineRunCouldNotStart => 'Не вдалося почати запуск.';

  @override
  String pipelineRunStarted(String name) {
    return 'Запущено $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'Немає конвеєрів, готових до запуску';

  @override
  String get pipelineRunEmptyHint =>
      'Увімкніть конвеєр і ручний запуск у його редакторі, щоб запускати його тут.';

  @override
  String get pipelineRunManagePipelines => 'Керувати конвеєрами';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Паралельність';

  @override
  String get pipelineRunSettingsMaxParallel => 'Макс. паралельних запусків';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Залиште порожнім для необмеженої кількості. Додаткові запуски чекають у черзі й стартують, коли звільняються слоти.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Необмежено';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Введіть ціле число від 1 або залиште порожнім для необмеженої кількості.';

  @override
  String get pipelineRunSettingsCostCap => 'Ліміт витрат на запуск';

  @override
  String get pipelineRunSettingsCostCapHint => 'Без ліміту';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'У доларах. Запуск, що досягає ліміту, утримується, доки хтось не підніме його ліміт. Залиште порожнім, щоб ліміту не було.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Введіть суму більше нуля, але не більше $ceiling, або залиште поле порожнім.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Входи';

  @override
  String get pipelineRunSettingsAddInput => 'Додати вхід';

  @override
  String get pipelineRunSettingsNoInputs => 'Ще немає входів.';

  @override
  String get pipelineInputEditTitle => 'Поле вводу';

  @override
  String get pipelineInputKeyLabel => 'Ключ';

  @override
  String get pipelineInputKeyHelp =>
      'Ключ стану, під яким зберігається значення (напр. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Мітка';

  @override
  String get pipelineInputTypeLabel => 'Тип';

  @override
  String get pipelineInputOptionsLabel => 'Варіанти (через кому)';

  @override
  String get pipelineInputDefaultLabel => 'Значення за замовчуванням';

  @override
  String get pipelineInputPlaceholderLabel => 'Підказка';

  @override
  String get pipelineInputHelpLabel => 'Текст довідки';

  @override
  String get pipelineInputRequiredLabel => 'Обов’язкове';

  @override
  String get pipelineInputTypeText => 'Текст';

  @override
  String get pipelineInputTypeMultiline => 'Багаторядковий текст';

  @override
  String get pipelineInputTypeNumber => 'Число';

  @override
  String get pipelineInputTypeBoolean => 'Перемикач';

  @override
  String get pipelineInputTypeSelect => 'Список';

  @override
  String get pipelineRunsEmpty => 'Ще немає запусків конвеєрів';

  @override
  String get pipelineRunsEmptyHint =>
      'Натисніть «Запустити конвеєр», щоб почати.';

  @override
  String get pipelinesNoSteps => 'Ще немає записаних кроків';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Оберіть робочий простір, щоб переглянути його конвеєри';

  @override
  String pipelinesLoadError(String error) {
    return 'Не вдалося завантажити конвеєри: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Не вдалося запустити конвеєр: $error';
  }

  @override
  String get pipelineStatusPending => 'Очікування';

  @override
  String get pipelineStatusQueued => 'У черзі';

  @override
  String get pipelineStatusRunning => 'Виконується';

  @override
  String get pipelineStatusSuspended => 'Призупинено';

  @override
  String get pipelineStatusCompleted => 'Завершено';

  @override
  String get pipelineStatusFailed => 'Помилка';

  @override
  String get pipelineStatusCancelled => 'Скасовано';

  @override
  String get pipelineStatusSkipped => 'Пропущено';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed з $total кроків';
  }

  @override
  String get pipelineStepStarted => 'Почато';

  @override
  String get pipelineStepFinished => 'Завершено';

  @override
  String get pipelineStepDurationLabel => 'Тривалість';

  @override
  String get pipelineStepError => 'Помилка';

  @override
  String get pipelineStepInput => 'Вхід';

  @override
  String get pipelineStepOutput => 'Вихід';

  @override
  String get pipelineStepNotExecuted => 'Ще не виконано';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Збій на $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Вручну';

  @override
  String get pipelineStepSkippedReason => 'Пропущено';

  @override
  String get pipelineStepPriorAttempts => 'Попередні спроби';

  @override
  String get pipelineStepAttemptLabel => 'Спроба';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Спроба $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Перервано';

  @override
  String get pipelineRunColumnPipeline => 'Конвеєр';

  @override
  String get pipelineRunColumnDuration => 'Тривалість';

  @override
  String get pipelineRunQueueNext => 'Наступний';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position у черзі';
  }

  @override
  String get pipelineRunColumnStarted => 'Почато';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Повторний запуск $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Спроба $number';
  }

  @override
  String get pipelineRunAttempts => 'Спроби';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Спроба $number з $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Остання спроба';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'уперше почато $time';
  }

  @override
  String get pipelineRunFilterAll => 'Усі';

  @override
  String get pipelineRunFilterEmpty => 'Немає запусків за цим фільтром';

  @override
  String get relativeJustNow => 'щойно';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хв тому',
      many: '$count хв тому',
      few: '$count хв тому',
      one: '1 хв тому',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count годин тому',
      many: '$count годин тому',
      few: '$count години тому',
      one: '1 годину тому',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count днів тому',
      many: '$count днів тому',
      few: '$count дні тому',
      one: '1 день тому',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Конвеєри';

  @override
  String get pipelinesTitle => 'Конвеєри';

  @override
  String get pipelinesSubtitle =>
      'Редактор із перетягуванням для конвеєрів, що послідовно пов’язують запуски агентів, перевірки та схвалення.';

  @override
  String get pipelinesNew => 'Новий конвеєр';

  @override
  String get pipelinesEmpty =>
      'Ще немає конвеєрів. Створіть перший, щоб почати.';

  @override
  String get pipelineBuiltInBadge => 'Вбудований';

  @override
  String get pipelineDuplicate => 'Дублювати';

  @override
  String pipelineCopyName(String name) {
    return '$name (копія)';
  }

  @override
  String get pipelineMoreActions => 'Більше дій';

  @override
  String get pipelineReadOnlyNotice =>
      'Вбудовані конвеєри доступні лише для читання. Створіть копію, щоб внести зміни.';

  @override
  String get pipelineAlwaysOn =>
      'Завжди увімкнено. Інші функції залежать від цього конвеєра.';

  @override
  String get pipelineTriggerLabel => 'Тригер';

  @override
  String get pipelineDeleteConfirmTitle => 'Видалити конвеєр?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Видалити конвеєр $name? Цю дію не можна скасувати.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Перетягніть типи вузлів із бічної панелі на полотно, потім з’єднайте їх.';

  @override
  String get unsavedChanges => 'Незбережені зміни';

  @override
  String get nodeLibraryTitle => 'Бібліотека вузлів';

  @override
  String get nodeLibraryHint =>
      'Перетягніть елемент на полотно, щоб додати вузол.';

  @override
  String get editorEmptyCanvas =>
      'Перетягніть вузол із бібліотеки, щоб почати.';

  @override
  String get pipelineWhenThisHappens => 'Коли це відбувається';

  @override
  String get pipelineDoThis => 'Зробити це';

  @override
  String get pipelineTidyUp => 'Упорядкувати схему';

  @override
  String get pipelineEditorHint =>
      'Перетягніть кроки, щоб розташувати · перетягніть маркер, щоб з’єднати';

  @override
  String get pipelineRemoveConnection => 'Видалити з’єднання';

  @override
  String get pipelineDragToConnect => 'Перетягніть, щоб з’єднати';

  @override
  String get pipelineNewDefaultName => 'Новий конвеєр';

  @override
  String get nodeCategoryTriggers => 'Тригери';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Додати тригер';

  @override
  String get nodeConfigTitle => 'Конфігурація вузла';

  @override
  String get nodeConfigLabel => 'Мітка';

  @override
  String get nodeSectionSubPipeline => 'Вкладений конвеєр';

  @override
  String get nodeConfigCallPipeline => 'Конвеєр для запуску';

  @override
  String get nodeConfigCallPipelineHint => 'Виберіть конвеєр…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Для цього кроку потрібен конвеєр для запуску.';

  @override
  String get nodeConfigCallNoPipeline => 'Конвеєр не вибрано';

  @override
  String get nodeConfigCallInputsHelp =>
      'З чого починає викликаний конвеєр. Введіть значення або плейсхолдер у подвійних фігурних дужках, щоб передати значення з цього запуску. Плейсхолдер без інших символів передає значення без змін, тож список залишається списком. Вони мають пріоритет над ключами входу з такою самою назвою.';

  @override
  String get nodeConfigCallInputName => 'Назва поля';

  @override
  String get nodeConfigCallInputValue => 'Значення';

  @override
  String get pipelineNodeSectionPrompt => 'Промпт';

  @override
  String get pipelineAgentsSection => 'Агенти';

  @override
  String get pipelineAgentsNoneLinked =>
      'Вузол агента не прив’язано. Перетягніть із порту вузла агента на нижній край цього вузла, щоб прив’язати.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Запускається з: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'типова модель робочого простору';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Типова модель робочого простору';

  @override
  String get pipelineAgentModelUnsetLinked => 'Модель прив’язаних агентів';

  @override
  String get pipelineAgentSkillsAllShort => 'усі навички';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count навички',
      many: '$count навичок',
      few: '$count навички',
      one: '$count навичка',
      zero: 'без навичок',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Задати тут';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Застосовується поверх прив’язаних вузлів агентів: його промпт іде після їхніх, його модель має пріоритет, а його навички додаються до їхніх.';

  @override
  String get pipelineAgentsNotAnAgent => 'Не вузол агента цього конвеєра';

  @override
  String get pipelineAgentsMoveUp => 'Перемістити вище';

  @override
  String get pipelineAgentsMoveDown => 'Перемістити нижче';

  @override
  String get pipelineAgentsOpen => 'Показати вузол';

  @override
  String get pipelineAgentsUnlink => 'Відв\'язати';

  @override
  String get pipelineAgentNodeTitle => 'Агент';

  @override
  String get pipelineAgentEyebrow => 'Агент';

  @override
  String get pipelineAgentDragToLink =>
      'Перетягніть на вузол, щоб прив’язати цього агента';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Вузол агента $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Прив’язано до';

  @override
  String get pipelineAgentUsedByNone =>
      'Жоден вузол ще не запускає цього агента.';

  @override
  String get pipelineAgentName => 'Назва';

  @override
  String get pipelineAgentNameHint => 'Рев’юер';

  @override
  String get pipelineAgentPrompt => 'Інструкції';

  @override
  String get pipelineAgentPromptHelp =>
      'Хто такий агент і як він працює. Іде перед промптом кожного вузла, який його запускає.';

  @override
  String get pipelineAgentPromptHint =>
      'Ви переглядаєте запити на злиття на коректність і безпеку.';

  @override
  String get pipelineAgentModel => 'Модель';

  @override
  String get pipelineAgentSkills => 'Навички';

  @override
  String get pipelineAgentSkillsAll => 'Надати всі навички';

  @override
  String get pipelineAgentSkillsAllHelp => 'Включає навички, додані пізніше.';

  @override
  String get pipelineAgentSkillsSearch => 'Пошук навичок';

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
      other: '$selectedString з $totalString вибрано',
      many: '$selectedString з $totalString вибрано',
      few: '$selectedString з $totalString вибрано',
      one: '$selectedString з $totalString вибрано',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Вибрати всі';

  @override
  String get pipelineAgentSkillsSelectNone => 'Скасувати вибір';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Робочий простір';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Навичок робочого простору не встановлено.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Більше недоступні';

  @override
  String get pipelineIssueAgentMissing =>
      'Цей вузол запускає агента, але не вказує жодного. Прив’яжіть вузол агента або задайте його тут.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Прив’язано «$name», який не є вузлом агента цього конвеєра.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Цей вузол агента нічого не визначає. Додайте інструкції, модель або навички.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Жоден вузол не запускає цього агента. Прив’яжіть його до вузла, який запускає агента, або видаліть.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Цей вузол не запускає агента, тож не може прив’язати або визначити його.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Вузол агента ніколи не запускається в потоці. Прив’яжіть його до входу агента вузла замість з’єднання.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '«$ref» не є посиланням на навичку.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Виберіть модель і її провайдера разом.';

  @override
  String get pipelineIssueError => 'Помилка';

  @override
  String get pipelineIssueWarning => 'Попередження';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вузла для виправлення',
      many: '$count вузлів для виправлення',
      few: '$count вузли для виправлення',
      one: '$count вузол для виправлення',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вузла для перевірки',
      many: '$count вузлів для перевірки',
      few: '$count вузли для перевірки',
      one: '$count вузол для перевірки',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (недоступно)';
  }

  @override
  String get modelFieldLabel => 'Модель';

  @override
  String get nodeSectionGoal => 'Бюджет і контракт';

  @override
  String get nodeSectionData => 'Входи і вихід';

  @override
  String get nodeSectionFlow => 'Коли запускається';

  @override
  String get nodeSectionFailure => 'Таймаут і повтори';

  @override
  String get nodeSectionOutputRules => 'Правила виводу';

  @override
  String get nodeSectionRetention => 'Зберігання';

  @override
  String get nodeSectionFilter => 'Фільтр';

  @override
  String get triggerSectionTiming => 'Час запуску';

  @override
  String get triggerSectionEndpoint => 'Ендпоїнт';

  @override
  String nodeSectionSetCount(int count) {
    return 'Задано: $count';
  }

  @override
  String get nodeConfigStartWhen => 'Запускати, коли';

  @override
  String get nodeConfigStartWhenAny => 'Завершується будь-який вхідний крок';

  @override
  String get nodeConfigStartWhenAll => 'Завершилися всі вхідні кроки';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Відкрито вузлом $node';
  }

  @override
  String get nodeConfigRoomHint => 'Виберіть простір…';

  @override
  String get nodeConfigRoomHelp =>
      'Де працюють агенти цього вузла: простір, який вузол Open conversation відкриває для запуску, або наявний простір.';

  @override
  String get nodeConfigRoomMissing =>
      'Цьому вузлу потрібен простір. Додайте перед ним вузол Open conversation або виберіть наявний простір.';

  @override
  String get nodeSectionNotification => 'Сповіщення';

  @override
  String get nodeConfigNotifyTitle => 'Заголовок';

  @override
  String get nodeConfigNotifyTitleHint => 'Конвеєр завершено';

  @override
  String get nodeConfigNotifyMessage => 'Повідомлення';

  @override
  String get nodeSectionLoop => 'Цикл';

  @override
  String get nodeConfigLoopList => 'Список для циклу';

  @override
  String get nodeConfigLoopListHelp =>
      'Ключ стану, що містить список. Вузол запускає свого агента один раз для кожного елемента.';

  @override
  String get nodeConfigLoopItem => 'Назва елемента';

  @override
  String get nodeConfigLoopItemHelp =>
      'Як називається кожен елемент у промпті, у вигляді плейсхолдера з подвійними фігурними дужками. Залиште порожнім, щоб використати item.';

  @override
  String get nodeConfigInputKeys => 'Ключі входу (через кому)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Ключі стану, які споживає цей вузол. Використовуються для підстановки плейсхолдерів у промпті.';

  @override
  String get nodeConfigRepos => 'Репозиторії для клонування';

  @override
  String get nodeConfigReposHelp =>
      'Репозиторії клонуються й індексуються, коли цей вузол починає розмову. Вибір усіх репозиторіїв клонує їх усі (за замовчуванням).';

  @override
  String get nodeConfigRepoBranchHint => 'Гілка (за замовчуванням)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Гілка, від якої створюється кожен checkout. Залиште порожнім для стандартної гілки репозиторію — робоче дерево все одно отримає власну гілку, тож коміти агента сюди не потраплять.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Збережено динамічних записів: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Відкрити в ньому розмову';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Залиште вимкненим, якщо далі кілька вузлів агентів — кожен відкриває власний іменований стрім. Увімкніть, якщо далі один вузол агента, щоб у кімнаті не з’являлася розмова без назви поруч.';

  @override
  String get nodeConfigConversationTitle => 'Назва розмови';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Дайте наступному вузлу агента ту саму назву — обидва працюватимуть в одному стрімі. За замовчуванням — мітка вузла.';

  @override
  String get nodeConfigSpaceName => 'Назва простору';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Назва кімнати, яку відкриває цей вузол. Підтримує ті самі плейсхолдери стану, що й промпт. Залиште порожнім, щоб використати мітку вузла.';

  @override
  String get nodeConfigSpaceNameHint => 'Огляд pr_number';

  @override
  String get nodeConfigStreamTitle => 'Назва розмови';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Іменований стрім, у якому агент цього вузла працює в кімнаті. Підтримує ті самі плейсхолдери стану, що й промпт. Якщо залишити порожнім, хід потрапить у постійну розмову кімнати, де розгалуження чергує всіх агентів.';

  @override
  String get nodeConfigConversationTitleHint => 'Аналіз архітектури';

  @override
  String get nodeConfigOutputKey => 'Ключ виходу';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Наступні кроки читають його як $reference.';
  }

  @override
  String get variableInsert => 'Вставити змінну';

  @override
  String get variableNoMatch => 'Жодна змінна не відповідає';

  @override
  String get variableSourceStep => 'Виходи кроків';

  @override
  String get variableSourceInput => 'Вхідні дані запуску';

  @override
  String get variableSourceTrigger => 'Тригер';

  @override
  String get variableSourceRun => 'Кожен запуск';

  @override
  String get variableSourceLoop => 'Цей цикл';

  @override
  String variableFromStep(String step) {
    return 'Записує крок $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Надсилає тригер $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Надсилає тригер';

  @override
  String variableFromInput(String input) {
    return 'Вхідні дані запуску $input, заповнюються під час ручного запуску';
  }

  @override
  String get variableFromRun => 'Задається в кожному запуску';

  @override
  String get variableFromLoop => 'Елемент, з яким працює цей цикл';

  @override
  String get variableMayBeMissing =>
      'Є не в кожному запуску. Якщо її немає, читається як порожня.';

  @override
  String get variableUnknown =>
      'Жоден попередній крок її не надає. Вона читається як порожня.';

  @override
  String get variableUnverified =>
      'Не вказано для цього кроку. Вона читається як порожня, якщо тригер її не надсилає.';

  @override
  String variableNotUpstream(String step) {
    return 'Крок $step записує її, але не виконується перед цим кроком. Під\'єднайте той крок раніше в ланцюжку.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Тут недоступно: $names';
  }

  @override
  String get variableTypeText => 'Текст';

  @override
  String get variableTypeNumber => 'Число';

  @override
  String get variableTypeBoolean => 'Так або ні';

  @override
  String get variableTypeList => 'Список';

  @override
  String get variableTypeObject => 'Об\'єкт';

  @override
  String get nodeConfigPrompt => 'Шаблон промпту';

  @override
  String get nodeConfigPromptHelp =>
      'Використовуйте плейсхолдери з подвійними дужками, щоб підставляти значення зі стану під час виконання.';

  @override
  String get nodeConfigScript => 'Bash-скрипт';

  @override
  String get nodeConfigScriptHelp =>
      'Запускається через bash -c у пісочниці ОС. GH_TOKEN і GITHUB_TOKEN містять токен лише для читання для пов’язаного репозиторію. Плейсхолдери беруться в лапки й підставляються перед виконанням.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Ключ маршруту від $source';
  }

  @override
  String get conditionSectionTitle => 'Умова';

  @override
  String get conditionMode => 'Режим';

  @override
  String get conditionModeFilesAny => 'Файл(и) існують — будь-який';

  @override
  String get conditionModeFilesAll => 'Файли існують — усі';

  @override
  String get conditionModeComparison => 'Порівняння';

  @override
  String get conditionModeSwitch => 'Перемикач';

  @override
  String get conditionFilePaths => 'Шляхи до файлів';

  @override
  String get conditionFilePathsAnyHelp =>
      'Один шлях на рядок, відносно базового каталогу. Істина, якщо існує хоча б один.';

  @override
  String get conditionFilePathsAllHelp =>
      'Один шлях на рядок, відносно базового каталогу. Істина лише якщо існують усі.';

  @override
  String get conditionBaseKey => 'Ключ базового каталогу';

  @override
  String get conditionBaseKeyHelp =>
      'Ключ стану з каталогом, відносно якого розв’язуються шляхи (за замовчуванням repo_local_path).';

  @override
  String get conditionRecursive => 'Шукати в підкаталогах';

  @override
  String get conditionNegate => 'Інверсія: істина, якщо немає';

  @override
  String get conditionLeft => 'Ліве значення';

  @override
  String get conditionOperator => 'Оператор';

  @override
  String get conditionRight => 'Праве значення';

  @override
  String get conditionSwitchKey => 'Перемикач за ключем стану';

  @override
  String get conditionCases => 'Варіанти (через кому)';

  @override
  String get conditionCasesHelp =>
      'Ключі маршрутів для зіставлення зі значенням, у заданому порядку.';

  @override
  String get conditionDefaultCase => 'Варіант за замовчуванням';

  @override
  String get triggerManualHelp =>
      'Показати на сторінці запуску й запускати вручну.';

  @override
  String get triggerKindSchedule => 'За розкладом';

  @override
  String get triggerScheduleExprLabel => 'Розклад (cron або every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Часовий пояс (необов’язково)';

  @override
  String get triggerCatchUpLabel => 'Пропущені запуски';

  @override
  String get triggerCatchUpRunOnce => 'Запустити один раз';

  @override
  String get triggerCatchUpSkip => 'Пропустити';

  @override
  String get syncHealthTitle => 'Стан синхронізації';

  @override
  String get syncHealthNeverSynced => 'Ще не синхронізовано';

  @override
  String get syncOutcomeOk => 'Синхронізовано';

  @override
  String get syncOutcomeFailed => 'Помилка';

  @override
  String get syncOutcomeSkipped => 'Пропущено';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count помилок поспіль';
  }

  @override
  String get triggerWebhookHelp =>
      'Генерується підписаний URL webhook. Зовнішні системи надсилають POST, щоб запустити цей конвеєр.';

  @override
  String get triggerWebhookPathLabel => 'Шлях вебхука';

  @override
  String get triggerMatchStatusLabel => 'Лише коли статус';

  @override
  String get triggerSummaryNone => 'Немає тригерів';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Кожні $seconds с';
  }

  @override
  String get triggerEventManual => 'Ручний запуск';

  @override
  String get triggerEventSchedule => 'Розклад';

  @override
  String get triggerEventPrStatusChanged => 'Змінено статус PR';

  @override
  String get triggerEventExternalPr => 'Відкрито зовнішній PR';

  @override
  String get triggerEventPrPublished => 'PR опубліковано';

  @override
  String get triggerEventPrMerged => 'PR злито';

  @override
  String get triggerEventRepoAdded => 'Додано репозиторій';

  @override
  String get triggerEventCodeGraphWatch => 'Зміна файлу';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count змінених файлів',
      many: '$count змінених файлів',
      few: '$count змінені файли',
      one: '$count змінений файл',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count ще';
  }

  @override
  String get pipelineRunCauseRescan => 'Змінено на диску';

  @override
  String get pipelineRunCauseInitial => 'Перша індексація цього checkout';

  @override
  String get triggerEventMessageReceived => 'Отримано повідомлення';

  @override
  String get triggerEventTicketCompleted => 'Тікет завершено';

  @override
  String get triggerEventTicketFailed => 'Тікет завершився помилкою';

  @override
  String get triggerEventTicketCancelled => 'Тікет скасовано';

  @override
  String get triggerEventBudgetCrossed => 'Перетнуто поріг бюджету';

  @override
  String get nodeLibrarySearchHint => 'Пошук вузлів';

  @override
  String get nodeLibraryNoMatches => 'Немає відповідних вузлів';

  @override
  String get nodeCategoryFlow => 'Потік і логіка';

  @override
  String get nodeCategoryPr => 'Перегляд PR';

  @override
  String get nodeCategoryAgents => 'Агенти';

  @override
  String get nodeCategoryMessaging => 'Повідомлення';

  @override
  String get nodeCategoryCode => 'Код';

  @override
  String get triggerDisabledTag => 'вимк.';

  @override
  String get pipelineInputTypeRepo => 'Репозиторій';

  @override
  String get pipelineRunNoRepos =>
      'У цьому робочому просторі ще немає репозиторіїв.';

  @override
  String get ticketingProvider => 'Провайдер тікетів';

  @override
  String get connectGitHubAndTicketing =>
      'Підключіть хост коду, щоб Control Center міг читати ваші pull requests, issues і reviews. Облікові дані зберігаються на вашому сервері, а не на цій машині.';

  @override
  String get triggerEventTicketAssigned => 'Тікет призначено';

  @override
  String get triggerEventTicketCreated => 'Тікет створено';

  @override
  String get triggerEventTicketStatusChanged => 'Статус тікета змінено';

  @override
  String get triggerEventMeetingRecordingStopped => 'Запис зустрічі зупинено';

  @override
  String get triggerEventSkillUpdated => 'Навичку оновлено';

  @override
  String get triggerEventSpaceDeleted => 'Простір видалено';

  @override
  String get triggerEventSpaceArchived => 'Простір заархівовано';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Підготовку простору змінено';

  @override
  String get triggerEventPrHeadChanged => 'Head PR змінено';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Статус середовища змінено';

  @override
  String get triggerEventEnvironmentReady => 'Середовище готове';

  @override
  String get triggerEventEnvironmentDestroyed => 'Середовище знищено';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Процес середовища завершився';

  @override
  String get triggerExternalPrHelp =>
      'Pull request, відкритий на хості коду, а не з Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Pull request, відкритий із Control Center або агентом.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Злитий, закритий, відкритий, знову відкритий або схвалений. Фільтруйте за статусом в інспекторі.';

  @override
  String get triggerPrMergedHelp =>
      'Лише коли pull request зливають, не коли закривають чи відкривають знову.';

  @override
  String get triggerRepoAddedHelp =>
      'Репозиторій пов’язується з цим робочим простором.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Файл у пов’язаному репозиторії змінюється на диску.';

  @override
  String get triggerMessageReceivedHelp =>
      'У простір надходить нове повідомлення.';

  @override
  String get triggerTicketCreatedHelp =>
      'У цьому робочому просторі створюється тікет.';

  @override
  String get triggerTicketStatusChangedHelp =>
      'Тікет переходить між статусами.';

  @override
  String get triggerTicketCompletedHelp => 'Тікет успішно завершується.';

  @override
  String get triggerTicketFailedHelp =>
      'Запуск агента не вдався, і тікет позначено як невдалий.';

  @override
  String get triggerTicketCancelledHelp =>
      'Тікет скасовується і не продовжиться.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Перевищено ліміт витрат робочого простору.';

  @override
  String get triggerTicketAssignedHelp =>
      'Тікет призначається особі, агенту або команді.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'Запис зустрічі закінчується.';

  @override
  String get triggerSkillUpdatedHelp => 'Навичку встановлюють або оновлюють.';

  @override
  String get triggerSpaceDeletedHelp => 'Простір розмови видаляється.';

  @override
  String get triggerSpaceArchivedHelp => 'Простір розмови архівується.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Підготовка робочих дерев простору починається, завершується або зазнає невдачі.';

  @override
  String get triggerPrHeadChangedHelp =>
      'До відкритого pull request надіслано нові коміти.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Середовище простору переходить у новий статус.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Середовище простору запущено, і ним можна користуватися.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Середовище простору видаляється.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Процес, запущений середовищем, завершується.';

  @override
  String get navTickets => 'Тікети';

  @override
  String get ticketsTitle => 'Тікети';

  @override
  String get newTicket => 'Новий тікет';

  @override
  String get noTicketsYet => 'Тікетів ще немає';

  @override
  String get addCollaborator => 'Додати співавтора';

  @override
  String get noCollaborators => 'Співавторів ще немає';

  @override
  String get linkedPullRequests => 'Пов’язані pull requests';

  @override
  String get noLinkedPullRequests => 'Пов’язаних pull requests ще немає';

  @override
  String get stopAgent => 'Зупинити агент';

  @override
  String get ticketProperties => 'Властивості';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt => 'Виберіть тікет, щоб переглянути деталі';

  @override
  String get unassigned => 'Не призначено';

  @override
  String get ticketStatusBacklog => 'Беклог';

  @override
  String get ticketStatusOpen => 'До виконання';

  @override
  String get ticketStatusInProgress => 'У роботі';

  @override
  String get ticketStatusInReview => 'На перегляді';

  @override
  String get ticketStatusDone => 'Готово';

  @override
  String get ticketStatusBlocked => 'Заблоковано';

  @override
  String get ticketStatusFailed => 'Невдало';

  @override
  String get ticketStatusCancelled => 'Скасовано';

  @override
  String get notificationTicketAssigned => 'Тікет призначено';

  @override
  String get notificationTicketStatusChanged => 'Статус тікета змінено';

  @override
  String get priority => 'Пріоритет';

  @override
  String get status => 'Статус';

  @override
  String get assignee => 'Виконавець';

  @override
  String get labels => 'Мітки';

  @override
  String get noLabelsYet => 'Міток ще немає';

  @override
  String get clearLabels => 'Очистити мітки';

  @override
  String get pipelineStepAgentActivity => 'Активність агента';

  @override
  String get runStatusCompleted => 'Завершено';

  @override
  String get runStatusQueued => 'У черзі';

  @override
  String get ticketDescription => 'Опис';

  @override
  String get ticketPriorityNone => 'Немає';

  @override
  String get ticketPriorityUrgent => 'Терміновий';

  @override
  String get ticketPriorityHigh => 'Високий';

  @override
  String get ticketPriorityMedium => 'Середній';

  @override
  String get ticketPriorityLow => 'Низький';

  @override
  String get ticketViewList => 'Список';

  @override
  String get ticketViewBoard => 'Дошка';

  @override
  String get ticketTitlePlaceholder => 'Назва issue';

  @override
  String get ticketDescriptionPlaceholder => 'Додати опис…';

  @override
  String get createMore => 'Створити ще';

  @override
  String selectedCount(int count) {
    return '$count вибрано';
  }

  @override
  String get clearSelection => 'Очистити вибір';

  @override
  String get bulkDeleteTitle => 'Видалити тікети';

  @override
  String bulkDeleteMessage(int count) {
    return 'Видалити $count вибраних тікетів? Цю дію не можна скасувати.';
  }

  @override
  String get assignTo => 'Призначити…';

  @override
  String get notificationsTitle => 'Сповіщення';

  @override
  String get notificationsTooltip => 'Сповіщення';

  @override
  String get notificationsEmpty => 'Усе переглянуто';

  @override
  String notificationsUnreadCount(int count) {
    return '$count непрочитаних';
  }

  @override
  String get notificationsMarkRead => 'Позначити як прочитане';

  @override
  String get notificationsMarkUnread => 'Позначити як непрочитане';

  @override
  String get notificationsEntryActions => 'Дії зі сповіщенням';

  @override
  String get markAllRead => 'Позначити все як прочитане';

  @override
  String get noWorkspace => 'Немає робочого простору';

  @override
  String get selectWorkspace => 'Виберіть робочий простір';

  @override
  String get navMemory => 'Пам\'ять';

  @override
  String get memoryTabFacts => 'Факти';

  @override
  String get memoryTabPolicies => 'Політики';

  @override
  String get memoryGraphShowFacts => 'Показати факти';

  @override
  String get memoryGraphHideFacts => 'Сховати факти';

  @override
  String get memoryGraphExpandAll => 'Розгорнути всі факти';

  @override
  String get memoryGraphCollapseAll => 'Згорнути всі факти';

  @override
  String get memoryTabGraph => 'Граф знань';

  @override
  String get memoryNoWorkspace =>
      'Виберіть робочий простір, щоб переглянути його пам\'ять.';

  @override
  String get searchArticles => 'Пошук статей';

  @override
  String get filterAll => 'Усі';

  @override
  String get filterUnread => 'Непрочитані';

  @override
  String get filterSaved => 'Збережені';

  @override
  String get saveArticle => 'Зберегти статтю';

  @override
  String get removeFromSaved => 'Вилучити зі збережених';

  @override
  String get filterBySource => 'Фільтр за джерелом';

  @override
  String get viewAsList => 'Список';

  @override
  String get viewAsGrid => 'Сітка';

  @override
  String get noMatchingArticles => 'Немає відповідних статей';

  @override
  String get noMatchingArticlesBody =>
      'Спробуйте інший пошук або фільтр джерела.';

  @override
  String get allCaughtUp => 'Усе переглянуто';

  @override
  String get allCaughtUpBody =>
      'Немає непрочитаних статей — загляньте пізніше.';

  @override
  String get openArticlesInAppDescription =>
      'Відкривати посилання у вбудованому читачі замість стандартного браузера.';

  @override
  String get blockAdsTrackersDescription =>
      'Прибирати рекламу, трекери та банери cookies зі статей, відкритих у читачі.';

  @override
  String get agentQuestionHeader => 'Питання до вас';

  @override
  String get agentQuestionAnsweredLabel => 'Відповідь надано';

  @override
  String get agentQuestionFreeformHint => 'Введіть відповідь…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Питання $index з $count';
  }

  @override
  String get agentQuestionSkip => 'Пропустити';

  @override
  String get agentQuestionSkippedLabel => 'Пропущено';

  @override
  String get agentQuestionTimedOutLabel => 'Час вичерпано';

  @override
  String get agentQuestionTimeLeft => 'Залишок часу на відповідь';

  @override
  String get agentQuestionFreeformOptionHint => 'Опишіть своїми словами…';

  @override
  String get reviewRequested => 'Запит на рев\'ю';

  @override
  String get noRepositoriesConfigured => 'Репозиторії не налаштовано';

  @override
  String openedAgo(String age) {
    return 'Відкрито $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author відкрив цей pull request';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count комітами',
      many: '$count комітами',
      few: '$count комітами',
      one: '$count комітом',
    );
    return '$author відкрив цей pull request з $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor запросив рев\'ю в $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor скасував запит на рев\'ю для $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor запросив рев\'ю в $requested і скасував запит на рев\'ю для $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'мітки',
      one: 'мітку',
    );
    return '$actor додав $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'мітки',
      one: 'мітку',
    );
    return '$actor видалив $_temp0 $labels';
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
      other: 'мітки',
      one: 'мітку',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'мітки',
      one: 'мітку',
    );
    return '$actor додав $_temp0 $added і видалив $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author зробив коміт';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count комітів',
      many: '$count комітів',
      few: '$count коміти',
      one: '$count коміт',
    );
    return '$author опублікував $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author схвалив ці зміни';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author запросив зміни';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коментарів',
      many: '$count коментарів',
      few: '$count коментарі',
      one: '$count коментар',
    );
    return '$author схвалив ці зміни і залишив $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коментарів',
      many: '$count коментарів',
      few: '$count коментарі',
      one: '$count коментар',
    );
    return '$author запросив зміни і залишив $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коментарів',
      many: '$count коментарів',
      few: '$count коментарі',
      one: '$count коментар',
    );
    return '$author переглянув і залишив $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author переглянув';
  }

  @override
  String get prTimelineSomeone => 'Хтось';

  @override
  String get prHiddenCommentAbuse => 'Цей коментар позначено як зловживання.';

  @override
  String get prHiddenCommentOffTopic =>
      'Цей коментар позначено як такий, що не стосується теми.';

  @override
  String get prHiddenCommentOutdated => 'Цей коментар позначено як застарілий.';

  @override
  String get prHiddenCommentResolved => 'Цей коментар позначено як вирішений.';

  @override
  String get prHiddenCommentDuplicate => 'Цей коментар позначено як дублікат.';

  @override
  String get prHiddenCommentSpam => 'Цей коментар позначено як спам.';

  @override
  String get prHiddenCommentLowQuality =>
      'Цей коментар позначено як низької якості.';

  @override
  String get prHiddenCommentOther => 'Цей коментар позначено як прихований.';

  @override
  String get prHiddenCommentShow => 'Показати коментар';

  @override
  String get prHiddenCommentHide => 'Приховати коментар';

  @override
  String updatedAgo(String age) {
    return 'Оновлено $age';
  }

  @override
  String get checksPassing => 'Перевірки проходять';

  @override
  String get checksRunning => 'Перевірки виконуються';

  @override
  String get needsYourReview => 'Потрібен ваш перегляд';

  @override
  String get checks => 'Перевірки';

  @override
  String get noReviewersAssigned => 'Рецензентів не призначено';

  @override
  String get noAssignees => 'Виконавців не призначено';

  @override
  String get loadingEllipsis => 'Завантаження…';

  @override
  String get loadingChecks => 'Завантаження перевірок…';

  @override
  String get noChecksYet => 'Перевірки ще не запускалися';

  @override
  String get noChangesToReview => 'Немає змін для рев’ю';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count невдалих',
      many: '$count невдалих',
      few: '$count невдалі',
      one: '$count невдала',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count виконуються',
      many: '$count виконуються',
      few: '$count виконуються',
      one: '$count виконується',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пропущених',
      many: '$count пропущених',
      few: '$count пропущені',
      one: '$count пропущена',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скасованих',
      many: '$count скасованих',
      few: '$count скасовані',
      one: '$count скасована',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нейтральних',
      many: '$count нейтральних',
      few: '$count нейтральні',
      one: '$count нейтральна',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count успішних',
      many: '$count успішних',
      few: '$count успішні',
      one: '$count успішна',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Відкрити всі перевірки';

  @override
  String get prChecksFixWithAgent => 'Виправити всі через агента';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ще $count невдалих перевірок',
      many: 'ще $count невдалих перевірок',
      few: 'ще $count невдалі перевірки',
      one: 'ще $count невдала перевірка',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Час вичерпано';

  @override
  String get prCheckConclusionActionRequired => 'Потрібна дія';

  @override
  String get prCheckRerun => 'Повторити запуск';

  @override
  String prCheckRerunNamed(String name) {
    return 'Повторити запуск $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Не вдалося повторити запуск $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Цю перевірку не можна повторно запустити звідси. Можна лише невдале або скасоване завдання GitHub Actions з останнього коміту.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub не дозволив повторний запуск. Потрібен доступ на запис до репозиторію, а GitHub App має мати доступ на читання та запис до Actions.';

  @override
  String get showMore => 'Показати більше';

  @override
  String get showLess => 'Показати менше';

  @override
  String get backToPullRequests => 'Назад до pull requests';

  @override
  String get pullRequestNotFound => 'Pull request не знайдено';

  @override
  String get pullRequestNotFoundBody =>
      'Можливо, його злито, закрито або переміщено.';

  @override
  String get couldntLoadPullRequest =>
      'Не вдалося завантажити цей pull request';

  @override
  String get showDetails => 'Показати деталі';

  @override
  String get noDescriptionProvided => 'Опис не надано.';

  @override
  String get factsHint => 'Факти з’являться тут, коли ваші агенти навчаться.';

  @override
  String get noFactsMatch => 'Немає фактів за вашим пошуком';

  @override
  String get memoryLoadError => 'Не вдалося завантажити пам’ять';

  @override
  String get sortRecent => 'Нещодавні';

  @override
  String get sortConfidence => 'Упевненість';

  @override
  String get confidenceTooltip =>
      'Наскільки агенти впевнені, що цей факт правдивий, від 0 до 100%.';

  @override
  String get supersededTooltip => 'Новіший факт замінив цей.';

  @override
  String get domain => 'Домен';

  @override
  String get fitToView => 'Вмістити в екран';

  @override
  String get project => 'Проєкт';

  @override
  String get newProject => 'Новий проєкт';

  @override
  String get editProject => 'Редагувати проєкт';

  @override
  String get deleteProject => 'Видалити проєкт';

  @override
  String get noProject => 'Без проєкту';

  @override
  String get allTickets => 'Усі тікети';

  @override
  String get projectNamePlaceholder => 'Назва проєкту';

  @override
  String get projectDescriptionPlaceholder => 'Опис (необов’язково)';

  @override
  String get projectColorLabel => 'Колір';

  @override
  String get noProjectsYet => 'Проєктів ще немає';

  @override
  String get projectTicketsEmpty => 'У цьому проєкті ще немає тікетів';

  @override
  String get createProject => 'Створити проєкт';

  @override
  String projectProgress(int done, int total) {
    return '$done з $total виконано';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Видалити «$name»? Його тікети збережуться й будуть прибрані з проєкту.';
  }

  @override
  String get projectStatusActive => 'Активний';

  @override
  String get projectStatusCompleted => 'Завершений';

  @override
  String get projectStatusArchived => 'Архівований';

  @override
  String get markProjectCompleted => 'Позначити завершеним';

  @override
  String get markProjectActive => 'Позначити активним';

  @override
  String get archiveProject => 'Архівувати';

  @override
  String get restoreProject => 'Відновити';

  @override
  String get relations => 'Зв’язки';

  @override
  String get relateTo => 'Пов’язати з';

  @override
  String get relationSubIssueOf => 'Підзадача для…';

  @override
  String get relationParentOf => 'Батьківський для…';

  @override
  String get relationBlockedBy => 'Заблоковано…';

  @override
  String get relationBlocking => 'Блокує…';

  @override
  String get relationRelatedTo => 'Пов’язано з…';

  @override
  String get relationDuplicateOf => 'Дублікат…';

  @override
  String get relationGroupParent => 'Батьківський';

  @override
  String get relationGroupSubIssues => 'Підтікети';

  @override
  String get relationGroupBlockedBy => 'Заблоковано';

  @override
  String get relationGroupBlocking => 'Блокує';

  @override
  String get relationGroupRelated => 'Пов’язані';

  @override
  String get relationGroupDuplicateOf => 'Дублікат';

  @override
  String get relationGroupDuplicatedBy => 'Дубльовано';

  @override
  String get copyId => 'Копіювати ID';

  @override
  String get ticketIdCopied => 'ID тікета скопійовано';

  @override
  String get searchTicketsHint => 'Шукати тікети…';

  @override
  String get noMatchingTickets => 'Немає відповідних тікетів';

  @override
  String get clearAll => 'Очистити все';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR очікують',
      many: '$prs PR очікують',
      few: '$prs PR очікують',
      one: '1 PR очікує',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos репозиторіях',
      many: '$repos репозиторіях',
      few: '$repos репозиторіях',
      one: '1 репозиторії',
    );
    return '$_temp0 вашого рев’ю в $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Перейменуйте робочий простір і змініть його позначку — виберіть його ліворуч, щоб редагувати.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos репозиторію',
      many: '$repos репозиторіїв',
      few: '$repos репозиторії',
      one: '$repos репозиторій',
      zero: 'Немає репозиторіїв',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members учасника',
      many: '$members учасників',
      few: '$members учасники',
      one: '$members учасник',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Учасники';

  @override
  String get identity => 'Ідентичність';

  @override
  String get uploadImage => 'Завантажити зображення';

  @override
  String get failedToSaveLogo =>
      'Не вдалося зберегти зображення логотипа. Переконайтеся, що програма може прочитати вибраний файл.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG або GIF до 2 МБ. Інакше використаємо ініціал робочого простору.';

  @override
  String get workspaceNameFieldHelp =>
      'Відображається в перемикачі, у шляху навігації та на кожному екрані.';

  @override
  String get dangerZone => 'Небезпечна зона';

  @override
  String get deleteThisWorkspace => 'Видалити цей робочий простір';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Остаточно видаляє $name, його підключення репозиторіїв, агентів і пам’ять. Цю дію не можна скасувати.';
  }

  @override
  String get discard => 'Відкинути';

  @override
  String discardChangesQuestion(String name) {
    return 'Відкинути незбережені зміни в $name?';
  }

  @override
  String get workspaceUpdated => 'Робочий простір оновлено';

  @override
  String get editTitle => 'Редагувати заголовок';

  @override
  String get editDescription => 'Редагувати опис';

  @override
  String get addDescription => 'Додати опис';

  @override
  String get prTitlePlaceholder => 'Заголовок';

  @override
  String get prBodyPlaceholder => 'Залиште опис';

  @override
  String get write => 'Написати';

  @override
  String get overview => 'Огляд';

  @override
  String get noFilesChanged => 'Немає змінених файлів';

  @override
  String get diff => 'Різниця';

  @override
  String get preview => 'Попередній перегляд';

  @override
  String get imageDiffModeTwoUp => 'Поруч';

  @override
  String get imageDiffModeSwipe => 'Свайп';

  @override
  String get imageDiffModeDifference => 'Різниця';

  @override
  String imageDiffChangedPercent(String percent) {
    return 'змінено $percent%';
  }

  @override
  String get imageDiffPictures => 'Зображення';

  @override
  String get imageDiffSource => 'Джерело';

  @override
  String get imageDiffDeleted => 'Видалено';

  @override
  String get imageDiffAdded => 'Додано';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'Ш: ${width}px | В: ${height}px';
  }

  @override
  String get outdated => 'Застаріло';

  @override
  String get outdatedComments => 'Застарілі коментарі';

  @override
  String outdatedCountLabel(int count) {
    return '$count застарілих';
  }

  @override
  String get prTemplateLabel => 'Шаблон';

  @override
  String get prTemplateDefault => 'Типовий';

  @override
  String get addReviewers => 'Додати рецензентів';

  @override
  String get reRequestReview => 'Повторно запросити перевірку';

  @override
  String reRequestReviewFor(String label) {
    return 'Повторно запросити перевірку у $label';
  }

  @override
  String get addAssignees => 'Додати виконавців';

  @override
  String get addLabels => 'Додати мітки';

  @override
  String get searchLabels => 'Шукати мітки…';

  @override
  String get noMatchingLabels => 'Немає відповідних міток';

  @override
  String removeLabel(String label) {
    return 'Вилучити $label';
  }

  @override
  String get searchUsers => 'Шукати людей…';

  @override
  String get searchReviewers => 'Шукати людей і команди…';

  @override
  String get usersSectionLabel => 'Люди';

  @override
  String get userStatusBusy => 'Зайнято';

  @override
  String get teamsSectionLabel => 'Команди';

  @override
  String get suggestedReviewers => 'Запропоновані рецензенти';

  @override
  String get noMatchingUsers => 'Немає відповідних людей';

  @override
  String get noMatchingReviewers => 'Немає збігів';

  @override
  String get requiredByCodeOwners => 'Обов’язково за code owners';

  @override
  String get reviewRequestedWhenReady =>
      'Запит на рев\'ю після позначення як готового';

  @override
  String get codeOwnerOfFile => 'Ви власник коду цього файлу';

  @override
  String get prFilterOwnedFilesOnly => 'Лише файли, де я власник коду';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'через $login';
  }

  @override
  String get team => 'Команда';

  @override
  String get markdownBold => 'Жирний';

  @override
  String get markdownItalic => 'Курсив';

  @override
  String get markdownHeading => 'Заголовок';

  @override
  String get markdownBulletList => 'Маркований список';

  @override
  String get markdownChecklist => 'Чекліст';

  @override
  String get markdownCode => 'Код';

  @override
  String get markdownLink => 'Посилання';

  @override
  String get markdownQuote => 'Цитата';

  @override
  String get markdownTabIndentHint =>
      'Тут Tab виконує відступ. Натисніть Esc, а потім Tab, щоб перейти до наступного елемента керування.';

  @override
  String get messageAuthorYou => 'Ви';

  @override
  String systemMessageLabel(String content) {
    return 'Системне повідомлення: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Повторити завантаження $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Вибрати $name';
  }

  @override
  String get linkPullRequest => 'Пов\'язати pull request';

  @override
  String get addRelation => 'Додати зв\'язок';

  @override
  String get playbackPosition => 'Позиція відтворення';

  @override
  String get prNewChangesRefreshDiff => 'Нові зміни — оновити diff';

  @override
  String get notificationsDeliverySchedule => 'Графік доставки';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Як групуються й доставляються нетермінові сповіщення.';

  @override
  String get notificationsDeliveryRealtime => 'У реальному часі';

  @override
  String get notificationsDeliveryEvery2Hours => 'Кожні 2 години';

  @override
  String get notificationsDeliveryDailyDigest => 'Щоденний дайджест';

  @override
  String get notificationsQuietHours => 'Тихі години';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Нетермінові сповіщення призупинено $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Нетермінові сповіщення доставляються в будь-який час.';

  @override
  String get toolCalls => 'Виклики інструментів';

  @override
  String get markdownSupported => 'Підтримується Markdown';

  @override
  String get markdownAttachImages => 'Натисніть, щоб додати зображення';

  @override
  String failedToUpdateTitle(String error) {
    return 'Не вдалося оновити назву: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Не вдалося оновити опис: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Не вдалося оновити рецензентів: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Не вдалося оновити виконавців: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Не вдалося оновити мітки: $error';
  }

  @override
  String get discardChangesConfirm => 'Відхилити зміни?';

  @override
  String get newPr => 'Новий PR';

  @override
  String get openPullRequest => 'Відкрити pull request';

  @override
  String get composePrSubtitle =>
      'З гілки, яку ви вже надіслали — без агентів і тікетів';

  @override
  String get createAsDraft => 'Створити як чернетку';

  @override
  String get composePrPickBranches =>
      'Виберіть базову та порівнювану гілки, щоб переглянути зміни.';

  @override
  String get composePrNothingToCompare => 'Між цими гілками немає змін.';

  @override
  String get repository => 'Репозиторій';

  @override
  String get baseBranchLabel => 'База';

  @override
  String get compareBranchLabel => 'Порівняння';

  @override
  String get selectBranch => 'Виберіть гілку';

  @override
  String get navMeetings => 'Зустрічі';

  @override
  String get meetingsNoWorkspace =>
      'Виберіть робочий простір, щоб побачити зустрічі.';

  @override
  String get meetingsEmpty => 'Ще немає зустрічей';

  @override
  String get meetingsEmptyHint =>
      'Запишіть першу зустріч — аудіо залишається на цьому пристрої, а агент перетворює його на нотатки, рішення та пункти дій.';

  @override
  String get meetingNotesHint =>
      'Занотуйте коротко — агент розгорне нотатки після зустрічі.';

  @override
  String get meetingSpeakerMe => 'Ви';

  @override
  String get meetingStatusRecording => 'Запис';

  @override
  String get meetingStatusPaused => 'Призупинено';

  @override
  String get meetingStatusProcessing => 'Обробка';

  @override
  String get meetingStatusDone => 'Готово';

  @override
  String get meetingStatusFailed => 'Помилка';

  @override
  String get meetingsSubtitle =>
      'Записується й транскрибується на цьому пристрої, потім агент робить підсумок.';

  @override
  String get meetingsRecordMeeting => 'Записати зустріч';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count обробляються зараз',
      many: '$count обробляються зараз',
      few: '$count обробляються зараз',
      one: '1 обробляється зараз',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Відкрити запис';

  @override
  String get meetingTemplateShort => 'Шаблон';

  @override
  String get meetingsFilterAll => 'Усі';

  @override
  String get meetingsFilterDone => 'Готово';

  @override
  String get meetingsFilterProcessing => 'Обробка';

  @override
  String get meetingsSearchHint => 'Фільтр за назвою, особою, додатком…';

  @override
  String get meetingsBucketToday => 'Сьогодні';

  @override
  String get meetingsBucketYesterday => 'Вчора';

  @override
  String get meetingsBucketEarlierThisWeek => 'Раніше цього тижня';

  @override
  String get meetingsBucketLastWeek => 'Минулого тижня';

  @override
  String get meetingsBucketOlder => 'Раніше';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рішення',
      many: '$count рішень',
      few: '$count рішення',
      one: '1 рішення',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total пунктів дій';
  }

  @override
  String get meetingsTranscribing => 'транскрибування й підсумок…';

  @override
  String get meetingsOpenAction => 'Відкрити';

  @override
  String get meetingsStopProcessing => 'Зупинити';

  @override
  String get meetingsStillTranscribing =>
      'Триває транскрибування — підсумок з’явиться після завершення.';

  @override
  String get meetingsNoMatch => 'Немає відповідних зустрічей';

  @override
  String get meetingsNoMatchHint =>
      'Спробуйте інший фільтр або пошуковий запит.';

  @override
  String get meetingBackAllMeetings => 'Усі зустрічі';

  @override
  String get meetingReRunSummary => 'Повторити підсумок';

  @override
  String get meetingExport => 'Експорт';

  @override
  String get meetingAugmentingBanner =>
      'Доповнюємо ваші нотатки з транскрипту — витягуємо рішення та пункти дій…';

  @override
  String get meetingTabNotes => 'Нотатки';

  @override
  String get meetingTabTranscript => 'Транскрипт';

  @override
  String get meetingTabActionItems => 'Пункти дій';

  @override
  String get meetingTabDecisions => 'Рішення';

  @override
  String get meetingNotesEnhancedToggle => 'Покращені';

  @override
  String get meetingNotesYoursToggle => 'Ваші нотатки';

  @override
  String get meetingEnhancedByAgent => 'Покращено агентом · з транскрипту';

  @override
  String get meetingEnhancedPending => 'Агент ще працює над цим підсумком.';

  @override
  String get meetingNotesEmpty => 'Поки немає покращених нотаток.';

  @override
  String get meetingNotesSavedLocally => 'Збережено локально';

  @override
  String get meetingNotesSaving => 'Збереження…';

  @override
  String get meetingViewFullTranscript => 'Переглянути повний транскрипт';

  @override
  String get meetingTranscriptSearchHint => 'Пошук у транскрипті…';

  @override
  String get meetingSpeakerEveryone => 'Усі';

  @override
  String get meetingSpeakerOthers => 'Інші';

  @override
  String get meetingTranscriptEmpty => 'Поки немає транскрипту.';

  @override
  String get meetingActionItemsEmpty => 'Не витягнуто пунктів дій.';

  @override
  String get meetingActionItemFrom => 'з цієї зустрічі';

  @override
  String get meetingCreateTicket => 'Створити тікет';

  @override
  String meetingTicketCreated(String key) {
    return 'Тікет $key створено й надіслано.';
  }

  @override
  String get meetingTicketFailed => 'Не вдалося створити тікет.';

  @override
  String get meetingDecisionsEmpty => 'Не зафіксовано рішень.';

  @override
  String get meetingEditTitle => 'Редагувати назву';

  @override
  String get meetingTitleLabel => 'Назва';

  @override
  String get meetingAddActionItem => 'Додати пункт дій';

  @override
  String get meetingEditActionItem => 'Редагувати пункт дій';

  @override
  String get meetingDeleteActionItem => 'Видалити пункт дій';

  @override
  String get meetingActionItemContentLabel => 'Пункт дій';

  @override
  String get meetingActionItemContentHint => 'Що потрібно зробити?';

  @override
  String get meetingActionItemOwnerLabel => 'Відповідальний';

  @override
  String get meetingActionItemOwnerHint => 'Хто відповідає? (необов’язково)';

  @override
  String get meetingAddDecision => 'Додати рішення';

  @override
  String get meetingEditDecision => 'Редагувати рішення';

  @override
  String get meetingDeleteDecision => 'Видалити рішення';

  @override
  String get meetingDecisionContentLabel => 'Рішення';

  @override
  String get meetingDecisionContentHint => 'Що вирішили?';

  @override
  String get meetingReRunStarted =>
      'Повторно запускаємо підсумовування транскрипту…';

  @override
  String get meetingReRunNoTranscript => 'Поки немає транскрипту для підсумку.';

  @override
  String get meetingNotesEmptyDescription =>
      'Створіть їх із транскрипту або напишіть власні.';

  @override
  String get meetingNotesGenerate => 'Створити нотатки';

  @override
  String get meetingNotesWriteOwn => 'Написати власні';

  @override
  String get meetingNothingTranscribed => 'Нічого не було розшифровано.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Транскрипту для підсумку немає, але ви можете вести власні нотатки.';

  @override
  String get meetingOverviewSpeakers => 'Учасники';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Час мовлення кожного учасника з\'явиться, коли буде транскрипт.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return 'Ще $count';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share часу мовлення, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone => 'Усі пункти дій виконано.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Показати всі ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Нотатки скопійовано в буфер обміну як Markdown.';

  @override
  String get meetingExportSaved => 'Зустріч експортовано.';

  @override
  String meetingExportFailed(String error) {
    return 'Не вдалося експортувати: $error';
  }

  @override
  String get meetingExportNothing => 'Поки немає що експортувати.';

  @override
  String get meetingPlaybackPlay => 'Відтворити';

  @override
  String get meetingPlaybackPause => 'Пауза';

  @override
  String get meetingPlaybackUnavailable =>
      'Відтворення аудіо недоступне на цьому пристрої.';

  @override
  String get meetingDetectedTitle => 'Виявлено зустріч';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Схоже, триває «$label». Записати?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Схоже, триває зустріч. Записати?';

  @override
  String get meetingDetectedDismiss => 'Відхилити';

  @override
  String get meetingAutoStopTitle =>
      'Схоже, зустріч завершилася. Зупинити запис?';

  @override
  String get meetingAutoStopStop => 'Зупинити';

  @override
  String get meetingAutoStopKeep => 'Продовжити запис';

  @override
  String get meetingAutoDetect => 'Автовиявлення зустрічей';

  @override
  String get meetingAutoDetectDescription =>
      'Стежити за календарем і програмами для конференцій і пропонувати запис, коли починається зустріч.';

  @override
  String get meetingsRecordingCrumb => 'Запис…';

  @override
  String get meetingRecordTitleHint => 'Назва зустрічі';

  @override
  String get meetingRecordTappingLabel => 'Захоплення:';

  @override
  String get meetingRecordMic => 'Мікрофон';

  @override
  String get meetingRecordSystemAudio => 'Системне аудіо';

  @override
  String get meetingRecordPause => 'Пауза';

  @override
  String get meetingRecordResume => 'Продовжити';

  @override
  String get meetingRecordStop => 'Зупинити й підсумувати';

  @override
  String get meetingRecordYourNotes => 'Ваші нотатки';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Пишіть, поки слухаєте. Кілька уривків достатньо — після зупинки агент розгорне їх за транскриптом.';

  @override
  String get meetingRecordLiveTranscript => 'Транскрипт наживо';

  @override
  String get meetingRecordDecoding => 'декодування на пристрої';

  @override
  String get meetingRecordListening =>
      'Слухаю… мова з’явиться тут за секунду-дві, з мітками Ви / Інші.';

  @override
  String get meetingRecordPausedHint =>
      'На паузі — аудіо ігнорується, доки не продовжите.';

  @override
  String get meetingRecordNotActive => 'Немає активного запису.';

  @override
  String get meetingHudRecording => 'запис';

  @override
  String get meetingHudPaused => 'пауза';

  @override
  String get meetingHudOpen => 'Відкрити';

  @override
  String get meetingHudStop => 'Зупинити';

  @override
  String get meetingToolbarPopOut => 'Відкріпити';

  @override
  String get meetingToolbarHoldToStop => 'Утримуйте, щоб зупинити запис';

  @override
  String get meetingToolbarSemanticLabel => 'Панель запису зустрічі';

  @override
  String get orchestrate => 'Оркеструвати';

  @override
  String get messageFailed => 'Запуск не вдався';

  @override
  String get turnLimitReached =>
      'Зупинено на ліміті ходів — дайте відповідь, щоб продовжити';

  @override
  String get retried => 'Повторно';

  @override
  String replyingTo(String name) {
    return 'відповідь для $name';
  }

  @override
  String get transcriptThinking => 'Думаю…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Міркував $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Вношу зміни…';

  @override
  String get transcriptStatusReadingFiles => 'Читаю файли…';

  @override
  String get transcriptStatusSearching => 'Шукаю в кодовій базі…';

  @override
  String get transcriptStatusRunningCommands => 'Виконую команди…';

  @override
  String get transcriptStatusResponding => 'Відповідаю…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Виконую $tool…';
  }

  @override
  String get transcriptInput => 'Вхід';

  @override
  String get transcriptOutput => 'Вивід';

  @override
  String get transcriptErrorLabel => 'Помилка';

  @override
  String get transcriptSandboxBlocked => 'Пісочниця заблокувала дію';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Показати повний вивід (+$kb КБ)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Показати всі $count рядків';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Показано перші $count рядків';
  }

  @override
  String get transcriptGrepNoMatches => 'Немає збігів';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches збігів',
      many: '$matches збігів',
      few: '$matches збіги',
      one: '$matches збіг',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files файлів',
      many: '$files файлів',
      few: '$files файли',
      one: '$files файл',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Особа $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Перейменувати спікера';

  @override
  String get meetingRenameSpeakerTitle => 'Перейменувати спікера';

  @override
  String get meetingSpeakerNameLabel => 'Ім’я';

  @override
  String get meetingSpeakerSuggestFromCalendar => 'З запрошених цієї зустрічі';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Застосувати до всіх блоків цього спікера';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Якщо вимкнено, перейменовується лише вибраний рядок.';

  @override
  String get meetingLinkEvent => 'Прив’язати до події';

  @override
  String get meetingChangeEvent => 'Змінити подію';

  @override
  String get meetingLinkEventTitle => 'Прив’язати до події календаря';

  @override
  String get meetingLinkEventSearchHint => 'Пошук подій';

  @override
  String get meetingLinkEventEmpty => 'Немає близьких подій календаря';

  @override
  String get meetingUnlinkEvent => 'Прибрати прив’язку';

  @override
  String get calendarLinkExistingMeeting => 'Прив’язати до наявної зустрічі';

  @override
  String get calendarLinkMeetingTitle => 'Прив’язати зустріч';

  @override
  String get calendarLinkMeetingSearchHint => 'Пошук зустрічей';

  @override
  String get calendarLinkMeetingEmpty => 'Немає зустрічей для прив’язки';

  @override
  String get meetingRenameSpeakerFailed => 'Не вдалося перейменувати спікера';

  @override
  String get calendarLinkUpdateFailed =>
      'Не вдалося оновити прив’язку календаря';

  @override
  String get rename => 'Перейменувати';

  @override
  String get notNow => 'Не зараз';

  @override
  String get meetingSaveVoiceProfileTitle => 'Зберегти голосовий профіль?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Збережіть голосовий відбиток, щоб надалі автоматично розпізнавати $name на зустрічах.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Збережено голосовий профіль для $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Не вдалося зберегти голосовий профіль';

  @override
  String get voiceProfilesSection => 'Голосові профілі';

  @override
  String get voiceProfilesDescription =>
      'Збережені голоси розпізнаються автоматично на наступних зустрічах.';

  @override
  String get voiceProfilesEmpty =>
      'Ще немає збережених голосів. Назвіть спікера в транскрипті зустрічі, потім виберіть «Зберегти голосовий профіль».';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зразків',
      many: '$count зразків',
      few: '$count зразки',
      one: '$count зразок',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Перейменувати голосовий профіль';

  @override
  String get deleteVoiceProfileTitle => 'Видалити голосовий профіль?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Припинити розпізнавати $name? Збережений голосовий відбиток буде видалено. Імена, уже застосовані в минулих зустрічах, залишаться.';
  }

  @override
  String get connectedLabel => 'Підключено';

  @override
  String get ideTabGeneral => 'Загальне';

  @override
  String get ideTabExplorer => 'Провідник';

  @override
  String get ideTabSourceControl => 'Керування кодом';

  @override
  String get generalSectionTodos => 'Задачі';

  @override
  String get generalSectionGoals => 'Цілі';

  @override
  String get goalRunStatusActive => 'Активна';

  @override
  String get goalRunStatusPaused => 'Призупинена';

  @override
  String get goalRunStatusCompleted => 'Завершена';

  @override
  String get goalRunStatusFailed => 'Помилка';

  @override
  String get goalRunStatusCancelled => 'Скасована';

  @override
  String get goalRunStatusBudgetExhausted => 'Бюджет вичерпано';

  @override
  String get goalRunPause => 'Призупинити ціль';

  @override
  String get goalRunResume => 'Відновити ціль';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Відновити · підняти ліміт до $cap';
  }

  @override
  String get goalRunStop => 'Зупинити ціль';

  @override
  String get generalSectionAgents => 'Агенти';

  @override
  String get generalSectionTerminals => 'Термінали';

  @override
  String get generalTodosEmpty => 'Ще немає задач';

  @override
  String agentsPanelStopChild(String title) {
    return 'Зупинити $title';
  }

  @override
  String get agentMessageKindQuestion => 'Питання';

  @override
  String get agentMessageKindAnswer => 'Відповідь';

  @override
  String get agentMessageKindProgress => 'Прогрес';

  @override
  String get agentMessageKindReport => 'Звіт';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Повідомлення від $from до $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Відкрити $title';
  }

  @override
  String get generalTerminalsEmpty => 'Немає відкритих терміналів';

  @override
  String get generalSectionBrowsers => 'Браузери';

  @override
  String get generalSectionComputers => 'Комп\'ютери';

  @override
  String get generalBrowsersEmpty => 'Немає відкритих браузерів';

  @override
  String get generalComputersEmpty => 'Немає відкритих комп\'ютерів';

  @override
  String get generalSectionPhones => 'Телефони';

  @override
  String get generalPhonesEmpty => 'Немає відкритих телефонів';

  @override
  String get pauseAgent => 'Призупинити агента';

  @override
  String get resumeAgent => 'Відновити агента';

  @override
  String get agentCannotPause =>
      'Цього агента не можна призупинити — зупиніть його.';

  @override
  String get goalClear => 'Очистити ціль';

  @override
  String get undoLabelGoalClear => 'очистити ціль';

  @override
  String get todoStatusPending => 'Не почато';

  @override
  String get todoStatusInProgress => 'У процесі';

  @override
  String get todoStatusCompleted => 'Готово';

  @override
  String get reorderTodo => 'Змінити порядок завдань';

  @override
  String get focusTerminal => 'Сфокусувати термінал';

  @override
  String get focusMachine => 'Сфокусувати машину';

  @override
  String get focusBrowser => 'Сфокусувати браузер';

  @override
  String get todoEditorTitle => 'Редагувати завдання';

  @override
  String get todoEditorHint =>
      'По одному пункту в рядку. Використовуйте - [ ] для не початих, - [~] для тих, що в процесі, - [x] для готових.';

  @override
  String get todoNeedsText => 'Додайте текст після команди';

  @override
  String get todoNotFound => 'Немає відповідного завдання';

  @override
  String get todoCleared => 'Список завдань очищено';

  @override
  String get todoNothingToCopy => 'Немає що копіювати';

  @override
  String todoAdded(String content) {
    return 'Додано «$content»';
  }

  @override
  String todoStarted(String content) {
    return 'Розпочато «$content»';
  }

  @override
  String todoCompleted(String content) {
    return 'Завершено «$content»';
  }

  @override
  String todoRemoved(String content) {
    return 'Видалено «$content»';
  }

  @override
  String todoCopied(int count) {
    return 'Скопійовано $count елементів';
  }

  @override
  String todoImported(int count) {
    return 'Імпортовано $count елементів';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Невідома команда todo «$name»';
  }

  @override
  String get terminal => 'Термінал';

  @override
  String get ideCloseTab => 'Закрити вкладку';

  @override
  String get ideReopenClosedTab => 'Відкрити закриту вкладку';

  @override
  String get ideSplitEditor => 'Розділити редактор';

  @override
  String get ideSplitRight => 'Розділити праворуч';

  @override
  String get ideSplitDown => 'Розділити вниз';

  @override
  String get ideSplitLeft => 'Розділити ліворуч';

  @override
  String get ideSplitUp => 'Розділити вгору';

  @override
  String get ideCloseGroup => 'Закрити групу';

  @override
  String get ideCloseOthers => 'Закрити інші';

  @override
  String get ideCloseToRight => 'Закрити праворуч';

  @override
  String get ideCloseSaved => 'Закрити збережені';

  @override
  String get ideCloseAll => 'Закрити всі';

  @override
  String get ideSplit => 'Розділити';

  @override
  String get ideToggleSidebar => 'Перемкнути бічну панель';

  @override
  String get ideNewTab => 'Відкрити редактор';

  @override
  String get ideNewTabMenu => 'Нова вкладка';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Рев\'ю коду ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Відкотити зміни';

  @override
  String get ideRevertUntracked => 'Невідстежувані файли не можна відкотити';

  @override
  String get ideRevertFailed =>
      'Не вдалося відкотити файли. Робоче дерево розмови може бути недоступне.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлу',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return '$_temp0 не вдалося відкотити (невідстежувані).';
  }

  @override
  String get ideSearchMatchCase => 'Зважати на регістр';

  @override
  String get ideSearchWholeWord => 'Ціле слово';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Фільтри пошуку';

  @override
  String get ideSearchFilesToInclude => 'Файли для включення';

  @override
  String get ideSearchFilesToExclude => 'Файли для виключення';

  @override
  String get ideNoOpenTabs =>
      'Немає відкритих вкладок — натисніть +, щоб відкрити';

  @override
  String get ideBrowserAddressHint => 'Введіть адресу або пошук';

  @override
  String get ideSimpleWebBrowser => 'Простий веббраузер';

  @override
  String get ideWebBrowser => 'Веббраузер';

  @override
  String get ideBrowserEnterUrl =>
      'Введіть URL в адресному рядку, щоб почати перегляд';

  @override
  String get ideCodeServer => 'Редактор';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Зберегти зміни в $fileName?';
  }

  @override
  String get ideUnsavedChangesBody => 'Незбережені зміни буде втрачено.';

  @override
  String get ideDontSave => 'Не зберігати';

  @override
  String get editorAutoSave => 'Автозбереження';

  @override
  String get editorAutoSaveDescription =>
      'Автоматично зберігати зміни у вбудованому редакторі.';

  @override
  String get editorAutoSaveOff => 'Вимкнено';

  @override
  String get editorAutoSaveAfterDelay => 'Із затримкою';

  @override
  String get editorAutoSaveOnFocusChange => 'При зміні фокуса';

  @override
  String get ideCodeServerUnavailable =>
      'code-server недоступний на цьому сервері';

  @override
  String get ideCodeServerUnavailableHint =>
      'Установіть code-server (coder/code-server) на хості сервера, потім знову відкрийте редактор.';

  @override
  String get ideCodeServerInstalling => 'Підготовка редактора…';

  @override
  String get ideCodeServerOpenInBrowser => 'Відкрити редактор у браузері';

  @override
  String get ideCodeServerError => 'Не вдалося відкрити редактор';

  @override
  String get paneSuspendedCaption =>
      'Призупинено для економії ресурсів — перезавантажиться після фокуса';

  @override
  String get ideFolderLoadFailed => 'Не вдалося завантажити цю папку';

  @override
  String get ideFileSearchFailed => 'Не вдалося шукати файли';

  @override
  String get ideSearchInFiles => 'Пошук у файлах';

  @override
  String get ideNoContentMatches => 'Немає збігів';

  @override
  String get ideSourceControlCreatePr => 'Створити pull request';

  @override
  String get ideSourceControlNoChanges => 'Немає змін';

  @override
  String get noReposInConversation => 'У цій розмові немає репозиторіїв';

  @override
  String get ideSourceControlNoSpace =>
      'Відкрийте розмову, щоб побачити її зміни';

  @override
  String get ideFileLoading => 'Завантаження…';

  @override
  String get ideFileBinary => 'Двійковий файл';

  @override
  String get mcpApprovalMode => 'Підтвердження інструментів';

  @override
  String get mcpApprovalModeDescription =>
      'Які дії інструментів самого Control Center, викликані через його кінцеву точку MCP або його агентами, виконуються без запиту. Читання завжди дозволені; вищі рівні запитують. Сервери всередині запуску дотримуються політики дій цього запуску.';

  @override
  String get mcpApprovalAlwaysAsk => 'Завжди запитувати';

  @override
  String get mcpApprovalWrite => 'Автосхвалення запису';

  @override
  String get mcpApprovalYolo => 'Автосхвалення всього';

  @override
  String get mcpReconnect => 'Перепідключити';

  @override
  String get mcpStatusConnected => 'Підключено';

  @override
  String get mcpStatusConnecting => 'Підключення…';

  @override
  String get mcpStatusNeedsAuth => 'Потрібна авторизація';

  @override
  String get mcpStatusFailed => 'Помилка';

  @override
  String get mcpStatusCircuitOpen => 'Призупинено';

  @override
  String get mcpStatusDisabled => 'Вимкнено';

  @override
  String get providersAndModels => 'Провайдери й моделі';

  @override
  String get providersAndModelsDescription =>
      'Список усіх провайдерів, які може використовувати вбудований агент — укажіть API-ключ або увійдіть через браузер, перегляньте моделі й тарифи кожного підключеного провайдера та визначте, які провайдери дозволені в цьому робочому просторі.';

  @override
  String get syncNow => 'Синхронізувати зараз';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Синхронізацію завершено — застосовано $applied, помилок $failed';
  }

  @override
  String syncNowFailed(String error) {
    return 'Помилка синхронізації: $error';
  }

  @override
  String get denied => 'Заборонено';

  @override
  String get allowed => 'Дозволено';

  @override
  String allowProviderSemantic(String provider) {
    return 'Дозволити $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Увімкнено через $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output за 1 млн';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens контексту';
  }

  @override
  String get subscriptionUsage => 'Використання підписки';

  @override
  String get subscriptionUsageUnavailable => 'Недоступно';

  @override
  String get subscriptionUsageExhausted => 'Квоту вичерпано';

  @override
  String get subscriptionUsageSignInRequired => 'Увійдіть знову';

  @override
  String get subscriptionUsageSignInExpired =>
      'Сеанс закінчився, оновиться з наступним запуском';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return 'Використано $percent%';
  }

  @override
  String resetsIn(String duration) {
    return 'Скидається через $duration';
  }

  @override
  String get feedbackHelpful => 'Це було корисно';

  @override
  String get feedbackNotHelpful => 'Це не допомогло';

  @override
  String get modeAgent => 'Агент';

  @override
  String get modePlan => 'План';

  @override
  String get modeReview => 'Огляд';

  @override
  String get modeOrchestrate => 'Оркестрація';

  @override
  String get modeAgentDescription =>
      'Працює над самим завданням: читає, редагує файли та запускає команди.';

  @override
  String get modePlanDescription =>
      'Читає й пропонує план, який ви схвалюєте. Нічого не змінює, доки ви не схвалите.';

  @override
  String get modeReviewDescription =>
      'Перевіряє роботу й повідомляє про знахідки. Нічого не змінює.';

  @override
  String get modeOrchestrateDescription =>
      'Делегує роботу дочірнім розмовам і керує ними. Сам редагувати файли чи запускати команди не може.';

  @override
  String get editorTheme => 'Тема редактора';

  @override
  String get editorThemeDescription =>
      'Імпортуйте колірну тему VS Code, щоб вбудований diff і редактор відповідали вашій IDE.';

  @override
  String get editorThemePasteHint =>
      'Вставте вміст JSON-файлу колірної теми VS Code';

  @override
  String get editorThemeImported => 'Тему імпортовано';

  @override
  String get editorThemeInvalid => 'Це не схоже на дійсну тему VS Code';

  @override
  String get importTheme => 'Імпортувати тему';

  @override
  String get clearTheme => 'Очистити тему';

  @override
  String get openInDiffViewer => 'Відкрити в переглядачі diff';

  @override
  String get shellCommand => 'Команда';

  @override
  String get shellOutput => 'Вивід';

  @override
  String get revertToHere => 'Відкотити сюди';

  @override
  String get revertConfirmBody =>
      'Приховати повідомлення після цієї точки й відкотити зміни файлів агента до цього ходу? Це можна скасувати.';

  @override
  String get revert => 'Відкотити';

  @override
  String get revertedToHere => 'Відкочено сюди';

  @override
  String get nothingToRevert => 'Немає що відкотити';

  @override
  String get undoRevert => 'Скасувати відкат';

  @override
  String get revertUndone => 'Відкат скасовано';

  @override
  String get systemBehavior => 'Поведінка системи';

  @override
  String get keepAwakeTitle =>
      'Не давати комп’ютеру засинати, поки працюють агенти';

  @override
  String get keepAwakeOnSubtitle =>
      'Комп’ютер не засинатиме, поки працює агент';

  @override
  String get keepAwakeOffSubtitle =>
      'Комп’ютер може заснути навіть під час роботи агента';

  @override
  String get spaces => 'Простори';

  @override
  String get spacesHomeDescription =>
      'Виберіть простір зі списку або створіть новий.';

  @override
  String get noSpacesYet => 'Просторів ще немає';

  @override
  String get newSpace => 'Новий простір';

  @override
  String get spaceName => 'Назва простору';

  @override
  String get spaceReposHint => 'Репозиторії для включення';

  @override
  String get newSpaceFolder => 'Нова папка';

  @override
  String get folderName => 'Назва папки';

  @override
  String get spaceFolderNone => 'Без папки';

  @override
  String get spaceFolderField => 'Папка';

  @override
  String get renameSpaceFolder => 'Перейменувати папку';

  @override
  String get deleteSpaceFolder => 'Видалити папку';

  @override
  String get moveSpaceToFolder => 'Перемістити до папки';

  @override
  String get removeSpaceFromFolder => 'Прибрати з папки';

  @override
  String get spaceFolderActions => 'Дії з папкою';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Остаточне видалення просторів вилучає їхні повідомлення та робочі дерева для всіх. Цю дію неможливо скасувати.';

  @override
  String get deleteSpacesInFolder => 'Остаточно видалити простори в цій папці';

  @override
  String get deleteFolderAndSpaces => 'Видалити папку й простори';

  @override
  String get keepSpacesInFolder => 'Інакше простори залишаться поза папками.';

  @override
  String get noSpaceFoldersYet => 'Папок ще немає';

  @override
  String get spaceFolderPin => 'Закріпити папку';

  @override
  String get spaceFolderUnpin => 'Відкріпити папку';

  @override
  String get spaceFolderCustomize => 'Налаштувати…';

  @override
  String get spaceFolderCustomizeTitle => 'Налаштування папки';

  @override
  String get spaceFolderIconKindIcon => 'Значок';

  @override
  String get spaceFolderIconKindEmoji => 'Емодзі';

  @override
  String get spaceFolderIconKindMonogram => 'Монограма';

  @override
  String get spaceFolderEmojiHint => 'Введіть або вставте емодзі';

  @override
  String get spaceFolderMonogramHint => 'Від однієї до трьох літер';

  @override
  String get spaceFolderRemoveIcon => 'Прибрати значок';

  @override
  String get spaceFolderNoIconsMatch => 'Значків не знайдено';

  @override
  String get spaceFolderColor => 'Колір';

  @override
  String get spaceFolderColorNeutral => 'Типовий';

  @override
  String get spaceFolderColorRed => 'Червоний';

  @override
  String get spaceFolderColorOrange => 'Помаранчевий';

  @override
  String get spaceFolderColorAmber => 'Бурштиновий';

  @override
  String get spaceFolderColorGreen => 'Зелений';

  @override
  String get spaceFolderColorTeal => 'Бірюзовий';

  @override
  String get spaceFolderColorBlue => 'Синій';

  @override
  String get spaceFolderColorPurple => 'Фіолетовий';

  @override
  String get spaceFolderColorPink => 'Рожевий';

  @override
  String get spaceFolderPinnedTooltip => 'Закріплено';

  @override
  String get spaceFolderSharedTooltip => 'Спільний доступ';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Поділитися «$name»';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Приватна, доки ви не поділитеся. Ті, з ким ви поділилися, можуть відкривати простори всередині, наскільки дозволяє їхній доступ до репозиторіїв.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Усі в цьому робочому просторі бачать цю папку';

  @override
  String get spaceFolderShareAddPerson => 'Додати особу';

  @override
  String get spaceFolderShareRole => 'Роль';

  @override
  String get sidebarMoveUp => 'Перемістити вище';

  @override
  String get sidebarMoveDown => 'Перемістити нижче';

  @override
  String get spaceSortTooltip => 'Упорядкувати простори';

  @override
  String get spaceSortSection => 'Упорядкувати за';

  @override
  String get spaceSortLastUserMessage => 'Останнє повідомлення користувача';

  @override
  String get spaceSortCreatedAt => 'Дата створення';

  @override
  String get spaceSortManual => 'Вручну';

  @override
  String get spaceFolderDenied => 'Ви не можете змінити цю папку.';

  @override
  String get spaceFolderLocked =>
      'Вийняти простір можуть лише ті, хто може редагувати цю папку або ділитися простором.';

  @override
  String get spaceFolderNeedsShare =>
      'Переміщення цього простору змінить, хто може його читати. Це може зробити лише той, хто може ділитися простором.';

  @override
  String get spaceFolderActionFailed => 'Не вдалося оновити папку.';

  @override
  String get ideSourceControl => 'Контроль версій';

  @override
  String get stagedChanges => 'Проіндексовані зміни';

  @override
  String get changes => 'Зміни';

  @override
  String get stageFile => 'Проіндексувати';

  @override
  String get unstageFile => 'Прибрати з індексу';

  @override
  String get stageAll => 'Проіндексувати всі зміни';

  @override
  String get unstageAll => 'Скасувати всю індексацію';

  @override
  String get stageChangesToCommit => 'Проіндексувати зміни для коміту';

  @override
  String get syncToPrHead => 'Підтягнути останні коміти PR';

  @override
  String get syncedToPrHead => 'Синхронізовано з останніми комітами PR';

  @override
  String get syncPrHeadDirty =>
      'Закомітьте або відкиньте зміни перед синхронізацією';

  @override
  String get syncPrHeadFailed => 'Не вдалося синхронізуватися з HEAD PR';

  @override
  String get spaceLabel => 'Простір';

  @override
  String get keybindingNewSpace => 'Новий простір';

  @override
  String get jumpToLatest => 'Перейти до останнього';

  @override
  String get streaming => 'Стрімінг';

  @override
  String get newMessages => 'Нові';

  @override
  String get copyLink => 'Копіювати посилання';

  @override
  String get linkCopied => 'Посилання скопійовано';

  @override
  String get agentResponding => 'Агент відповідає';

  @override
  String get agentFinished => 'Агент завершив';

  @override
  String get providerSignOut => 'Вийти';

  @override
  String get providerWaitingForDeviceCode =>
      'Очікуємо підтвердження коду в браузері…';

  @override
  String get providerDeviceCodeHint =>
      'Переконайтеся, що код збігається з тим, що в браузері, і підтвердіть.';

  @override
  String get providerPlanUsageLoading => 'Перевіряємо використання плану…';

  @override
  String get providerPlanUsageUnavailable =>
      'Цей план не надав даних про використання.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Видалити API-ключ $provider?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Збережений ключ буде видалено, і його не можна буде показати знову. Агенти з моделями $provider перестануть працювати, доки ви не вставите новий.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Видалити $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'Провайдера та збережений ключ буде видалено. Агенти, прив’язані до його моделей, перестануть працювати.';
  }

  @override
  String get providerApiKeyHint => 'Вставте API-ключ';

  @override
  String get providerApiKeyStoredHint =>
      'Вставте інший API-ключ, щоб додати його';

  @override
  String get providerAddAnotherAccount => 'Додати інший обліковий запис';

  @override
  String get providerActiveBadge => 'Активний';

  @override
  String get providerSignInExpired => 'Сеанс входу закінчився';

  @override
  String get providerOauthAccountFallback => 'Обліковий запис OAuth';

  @override
  String get providerApiKeyFallback => 'API-ключ';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Видалити ці облікові дані?';

  @override
  String get providerSignOutAccountConfirmTitle =>
      'Вийти з цього облікового запису?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Агенти з $provider перейдуть на інші ключі й облікові записи. Якщо їх не лишиться, агенти зупиняться, доки ви не додасте нові.';
  }

  @override
  String get providerBaseUrlHint => 'Базовий URL (необов’язково)';

  @override
  String get addProvider => 'Додати провайдера';

  @override
  String get noCustomProviders => 'Ще немає власних провайдерів.';

  @override
  String get providerNameLabel => 'Назва';

  @override
  String get apiTypeLabel => 'Тип API';

  @override
  String get providerBaseUrlLabel => 'Базовий URL';

  @override
  String get providerApiKeyOptionalHint => 'API-ключ (необов’язково)';

  @override
  String get dialectOpenAiCompatible => 'Сумісний з OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Сумісний з Anthropic';

  @override
  String get removeProviderTooltip => 'Видалити провайдера';

  @override
  String get providerLogInWithBrowser => 'Увійти через браузер';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Увійти в $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Не вдалося увійти: $error';
  }

  @override
  String get providerWaitingForBrowser => 'Очікуємо авторизації в браузері…';

  @override
  String get providerPasteCodeHint => 'Або вставте код із браузера';

  @override
  String get providerCompleteLogin => 'Завершити';

  @override
  String get providerConnectedApiKey => 'Підключено через API-ключ';

  @override
  String get providerConnectedOauth => 'Підключено';

  @override
  String providerConnectedAccount(String account) {
    return 'Підключено · $account';
  }

  @override
  String get providerLocalReady => 'Локально · готово';

  @override
  String get providerNotConnected => 'Не підключено';

  @override
  String get preparingWorkspace => 'Підготовка робочого простору…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Запуск завдань worktree для $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Клонування $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Checkout pull request у $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Налаштування агента $agent…';
  }

  @override
  String get workspacePrepFailed => 'Не вдалося підготувати робочий простір';

  @override
  String get workspacePrepStopped => 'Підготовку робочого простору зупинено';

  @override
  String get stopWorkspacePrep => 'Зупинити підготовку';

  @override
  String get stopWorkspacePrepTooltip =>
      'Зупинити підготовку цього робочого простору';

  @override
  String get stopWorkspacePrepConfirm =>
      'Зупинити підготовку цього робочого простору? Поточне клонування буде відкинуто — можна почати знову звідси.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count message(s) will send when ready';
  }

  @override
  String get membersNav => 'Учасники';

  @override
  String get membersSettingsDescription =>
      'Люди з доступом до цього робочого простору: список, запрошення та журнал аудиту';

  @override
  String get memberRosterLabel => 'Список учасників';

  @override
  String get memberRepoAccessAction => 'Доступ до репозиторію';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Доступ до репозиторію для $name';
  }

  @override
  String get roleOwner => 'Власник';

  @override
  String get roleAdmin => 'Адмін';

  @override
  String get roleMember => 'Учасник';

  @override
  String get roleViewer => 'Переглядач';

  @override
  String get roleGuest => 'Гість';

  @override
  String get removeMemberTitle => 'Вилучити учасника';

  @override
  String removeMemberConfirm(String name) {
    return 'Вилучити $name з цього робочого простору? Доступ буде втрачено одразу.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name є єдиним власником $count документа. Оберіть, хто їх перейме.',
      many:
          '$name є єдиним власником $count документів. Оберіть, хто їх перейме.',
      few:
          '$name є єдиним власником $count документи. Оберіть, хто їх перейме.',
      one:
          '$name є єдиним власником $count документа. Оберіть, хто його перейме.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Новий власник';

  @override
  String get removeMemberCheckFailed =>
      'Не вдалося перевірити, чим володіє цей учасник.';

  @override
  String get transferOwnershipAction => 'Передати володіння';

  @override
  String get transferOwnershipTitle => 'Передати володіння';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Зробити $name власником цього робочого простору? Ви станете адміном. Лише власник може видалити робочий простір або змінити роль іншого адміна.';
  }

  @override
  String get transferOwnershipCta => 'Передати';

  @override
  String get auditTrailLabel => 'Журнал аудиту авторизації';

  @override
  String get auditTrailDescription =>
      'Кожен дозвіл і відмова, пов’язані хеш-ланцюгом, тож змінений або видалений запис можна виявити.';

  @override
  String get auditVerifyChain => 'Перевірити ланцюг';

  @override
  String auditChainIntact(int count) {
    return 'Chain intact — $count entries verified';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Ланцюг розірвано на записі $seq: $reason';
  }

  @override
  String get auditEmpty => 'Рішень ще не записано.';

  @override
  String get auditDenied => 'Відмовлено';

  @override
  String get auditAllowed => 'Дозволено';

  @override
  String auditOnBehalfOf(String user) {
    return 'від імені $user';
  }

  @override
  String get policyTemplatesLabel => 'Шаблони політик';

  @override
  String get policyTemplatesDescription =>
      'Застосувати початкову поставу або перенести її між робочими просторами.';

  @override
  String get policyTemplateStrict => 'Суворий';

  @override
  String get policyTemplateBalanced => 'Збалансований';

  @override
  String get policyTemplatePermissive => 'Дозвільна';

  @override
  String get policyTemplateApply => 'Застосувати';

  @override
  String policyTemplateApplied(int count) {
    return 'Застосовано $count правил';
  }

  @override
  String get policyExport => 'Копіювати політику';

  @override
  String get policyExported => 'Політику скопійовано в буфер обміну';

  @override
  String get policyImport => 'Вставити політику';

  @override
  String policyImported(int count) {
    return 'Імпортовано $count правил';
  }

  @override
  String get approveAndRemember => 'Схвалити на 8 годин';

  @override
  String get approveAndRememberTooltip =>
      'Схвалює цю дію й більше не запитує про подібні в цьому просторі протягом 8 годин. Термін спливає самостійно.';

  @override
  String get unknownUserLabel => 'Невідомий користувач';

  @override
  String get inviteMember => 'Запросити учасника';

  @override
  String get inviteRepoAccessHeader => 'Доступ до репозиторіїв';

  @override
  String get inviteRepoAccessExplainer =>
      'Запрошеному надаються лише позначені репозиторії з обраним рівнем доступу. Решта залишається прихованою.';

  @override
  String get grantLevelRead => 'Читання';

  @override
  String get grantLevelReview => 'Рецензування';

  @override
  String get grantLevelWrite => 'Запис';

  @override
  String get inviteExpiryLabel => 'Термін дії';

  @override
  String get expiryOneDay => '1 день';

  @override
  String get expirySevenDays => '7 днів';

  @override
  String get expiryThirtyDays => '30 днів';

  @override
  String get createInviteAction => 'Створити запрошення';

  @override
  String get inviteOneTimeCodeLabel => 'Одноразовий код';

  @override
  String get inviteCodeShownOnce =>
      'Цей код показується лише раз — скопіюйте його зараз.';

  @override
  String get inviteLinkLabel => 'Посилання-запрошення';

  @override
  String get inviteRedeemHint =>
      'Передайте код запрошеному; він активує його за URL вашого сервера.';

  @override
  String get inviteScanQr => 'Або відскануйте, щоб активувати';

  @override
  String get inviteLoopbackWarningTitle =>
      'Запрошення вказує на локальну адресу';

  @override
  String get inviteLoopbackWarningBody =>
      'Колеги на інших комп’ютерах не зможуть підключитися до цього сервера. Запустіть тунель (Налаштування → Інтеграції → Поділитися цим сервером) або прив’яжіть його до мережі, щоб користувачі поза цим хостом могли з’єднатися.';

  @override
  String get inviteStatusOpen => 'Відкрите';

  @override
  String get inviteStatusUsed => 'Використане';

  @override
  String get inviteStatusRevoked => 'Відкликане';

  @override
  String get inviteStatusExpired => 'Прострочене';

  @override
  String inviteCreatedTime(String time) {
    return 'Створено $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'спливає $date';
  }

  @override
  String get noActivityYet => 'Поки немає активності';

  @override
  String get couldNotLoadMembers => 'Не вдалося завантажити учасників';

  @override
  String get couldNotLoadInvites => 'Не вдалося завантажити запрошення';

  @override
  String get couldNotLoadActivity => 'Не вдалося завантажити активність';

  @override
  String get yourDevices => 'Ваші пристрої';

  @override
  String get yourDevicesDescription =>
      'Клієнти, прив’язані до вашого облікового запису на цьому сервері.';

  @override
  String get noOwnDevices =>
      'Ще немає пристроїв, прив’язаних до вашого облікового запису';

  @override
  String get renameDeviceTitle => 'Перейменувати пристрій';

  @override
  String get revokeDeviceTitle => 'Відкликати пристрій';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Відкликати $label? З’єднання розірветься одразу, і пристрій більше не зможе звертатися до цього сервера.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Прив’язано $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Востаннє в мережі $time';
  }

  @override
  String get deviceNeverSeen => 'Ніколи не підключався';

  @override
  String get deviceAwaitingApproval => 'Очікує підтвердження';

  @override
  String get profileSectionLabel => 'Профіль';

  @override
  String get displayNameLabel => 'Ім’я для відображення';

  @override
  String get emailLabel => 'Email';

  @override
  String get gitAuthorNameLabel => 'Ім’я автора Git';

  @override
  String get gitAuthorEmailLabel => 'Email автора Git';

  @override
  String get profileSaved => 'Профіль збережено';

  @override
  String get presenceOnline => 'У мережі';

  @override
  String get presenceIdle => 'Неактивний';

  @override
  String get presenceTyping => 'Друкує…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Хто онлайн';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Увімкнути «не турбувати»';

  @override
  String get dndTooltipOff => 'Вимкнути «не турбувати»';

  @override
  String get startPresenting => 'Почати показ';

  @override
  String get stopPresenting => 'Зупинити показ';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name проводить показ';
  }

  @override
  String get spotlightLeave => 'Вийти';

  @override
  String typingIndicator(String name) {
    return '$name друкує…';
  }

  @override
  String get ideTabNotes => 'Нотатки';

  @override
  String get ideSidebarAllViews => 'Усі подання';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Усі подання ($count сховано)';
  }

  @override
  String get ideSidebarPinView => 'Закріпити на бічній панелі';

  @override
  String get ideSidebarUnpinView => 'Відкріпити від бічної панелі';

  @override
  String get notesEmptyHint =>
      'Додайте нотатку для того, хто продовжить цю розмову…';

  @override
  String get notesEditTooltip => 'Редагувати нотатку';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Оновлено $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name редагує';
  }

  @override
  String get notesSaveFailed => 'Не вдалося зберегти нотатку';

  @override
  String get reactionAddTooltip => 'Додати реакцію';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Відреагувати $emoji';
  }

  @override
  String get reactionThumbsUp => 'Палець вгору';

  @override
  String get reactionThumbsDown => 'Палець вниз';

  @override
  String get reactionLaugh => 'Сміх';

  @override
  String get reactionHooray => 'Ура';

  @override
  String get reactionConfused => 'Збентеження';

  @override
  String get reactionHeart => 'Серце';

  @override
  String get reactionRocket => 'Ракета';

  @override
  String get reactionEyes => 'Очі';

  @override
  String get commentReact => 'Відреагувати';

  @override
  String get commentResolveThread => 'Вирішити гілку';

  @override
  String get commentReopenThread => 'Відкрити гілку знову';

  @override
  String get commentCopyLink => 'Копіювати посилання на коментар';

  @override
  String get commentCopyMarkdown => 'Копіювати як Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Копіювати гілку як Markdown';

  @override
  String get commentCopyPrompt => 'Копіювати як промпт';

  @override
  String get commentCopyThreadPrompt => 'Копіювати гілку як промпт';

  @override
  String get commentSendToAgent => 'Надіслати агенту';

  @override
  String get commentDelete => 'Видалити коментар';

  @override
  String get commentEdit => 'Редагувати коментар';

  @override
  String get commentActions => 'Дії з коментарем';

  @override
  String get commentDeleteTitle => 'Видалити цей коментар?';

  @override
  String get commentDeleteBody => 'Його буде прибрано з pull request.';

  @override
  String get commentSentToAgent => 'Надіслано агенту';

  @override
  String get commentSendFailed => 'Не вдалося надіслати цей коментар агенту';

  @override
  String get commentDeleteFailed => 'Не вдалося видалити цей коментар';

  @override
  String get autonomyDialLabel => 'Автономність';

  @override
  String get autonomyProposeOnly => 'Лише пропонувати';

  @override
  String get autonomyActWithApproval => 'Діяти з підтвердженням';

  @override
  String get autonomyActFreely => 'Діяти вільно';

  @override
  String get autonomyDefaultOption => 'Типовий';

  @override
  String get checkerLabel => 'Перевіряч';

  @override
  String get checkerNone => 'Немає';

  @override
  String get checkerCaption =>
      'Перевіряч переглядає завершені запуски інших агентів.';

  @override
  String get takeoverTooltip => 'Перехопити робоче дерево';

  @override
  String get takeoverBannerSelf => 'Ви перехопили робоче дерево цієї розмови';

  @override
  String takeoverBannerOther(String name) {
    return '$name перехопив робоче дерево цієї розмови';
  }

  @override
  String get handBackButton => 'Повернути';

  @override
  String get handBackDialogTitle => 'Повернути робоче дерево';

  @override
  String get handBackDialogNoteHint => 'Необов’язкова нотатка для агента…';

  @override
  String takeoverFailed(String message) {
    return 'Не вдалося перехопити: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Не вдалося повернути: $message';
  }

  @override
  String get planReject => 'Відхилити';

  @override
  String get recentLabel => 'Останні';

  @override
  String get cheatSheetTitle => 'Сполучення клавіш';

  @override
  String get cheatSheetGlobal => 'Глобальні';

  @override
  String get cheatSheetThisScreen => 'Цей екран';

  @override
  String get cheatSheetReservedInBrowser => 'Зарезервовано браузером';

  @override
  String get keybindingCheatSheet => 'Сполучення клавіш';

  @override
  String get keybindingUndo => 'Відмінити';

  @override
  String get keybindingRedo => 'Повторити';

  @override
  String get undone => 'Відмінено';

  @override
  String get redone => 'Повторено';

  @override
  String get undoFailed => 'Не вдалося скасувати';

  @override
  String get undoLabelTicketEdit => 'редагування тікета';

  @override
  String get undoLabelMessageEdit => 'редагування повідомлення';

  @override
  String get undoLabelTodoStatus => 'статус todo';

  @override
  String get inboxTitle => 'Вхідні';

  @override
  String get inboxReview => 'Перевірка';

  @override
  String get inboxOpen => 'Відкрити';

  @override
  String get inboxAllCaughtUp => 'Усе переглянуто';

  @override
  String get inboxGitHubDownTitle => 'Можливо, GitHub недоступний';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub повідомляє про $status, тож pull request можуть бути відсутні в цьому списку, хоча насправді вони ще не завершені.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Не вдалося підтвердити ваш обліковий запис GitHub';

  @override
  String get inboxGitHubIdentityBody =>
      'Вхідні сортуються за тим, хто ви в GitHub. Доки це не завантажиться, список лишається порожнім, навіть якщо на вас чекають pull request.';

  @override
  String get inboxSeverityBlocking => 'Заблоковано';

  @override
  String get inboxSeverityWaiting => 'Очікування';

  @override
  String get inboxSeverityInfo => 'Інфо';

  @override
  String get inboxSyncFailed => 'Не вдалося синхронізувати';

  @override
  String get inboxNeedsYourAttention => 'Потрібна ваша увага';

  @override
  String get inboxSectionNeedsYourReview => 'Потрібна ваша перевірка';

  @override
  String get inboxSectionReturnedToYou => 'Повернуто вам';

  @override
  String get inboxSectionApproved => 'Схвалено';

  @override
  String get inboxSectionDrafts => 'Чернетки';

  @override
  String get inboxSectionWaitingForReviewers => 'Очікують рецензентів';

  @override
  String get inboxSectionMergingAndMerged => 'Зливаються та нещодавно злиті';

  @override
  String get inboxSectionWaitingForAuthor => 'Очікують автора';

  @override
  String get inboxColumnTitle => 'Назва';

  @override
  String get inboxColumnChanges => 'Зміни';

  @override
  String get inboxColumnUpdated => 'Оновлено';

  @override
  String get inboxReviewApproved => 'Схвалено';

  @override
  String get inboxReviewChangesRequested => 'Запитано зміни';

  @override
  String get inboxHeroSubtitle =>
      'Усі pull request, у яких ви берете участь, відсортовані за тим, що буде далі.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request потребують вашої перевірки',
      many: '$count pull request потребують вашої перевірки',
      few: '$count pull request потребують вашої перевірки',
      one: '$count pull request потребує вашої перевірки',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повернуто вам',
      many: '$count повернуто вам',
      few: '$count повернуто вам',
      one: '$count повернуто вам',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted => 'Цю зміну не збережено, її скасовано';

  @override
  String get offlinePendingLabel => 'очікує';

  @override
  String get offlineSyncingLabel => 'синхронізація';

  @override
  String get copyLinkLabel => 'Копіювати посилання на цю сторінку';

  @override
  String get agentsSectionLabel => 'Агенти';

  @override
  String get fleetWorkersTitle => 'Воркери';

  @override
  String get fleetWorkersSubtitle => 'Машини, доступні для виконання завдань';

  @override
  String get fleetJobsTitle => 'Завдання';

  @override
  String get fleetJobsSubtitle => 'Робота, розподілена по флоту';

  @override
  String get fleetNoWorkers =>
      'Ще немає воркерів — друга машина з `cc_worker --server <url>` приєднається до флоту.';

  @override
  String get fleetNoJobs => 'Немає завдань.';

  @override
  String get fleetError => 'Не вдалося завантажити флот';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ядра',
      many: '$count ядер',
      few: '$count ядра',
      one: '$count ядро',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Ще немає heartbeat';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Остання помилка: $error';
  }

  @override
  String get fleetDrain => 'Зупинити прийом';

  @override
  String get fleetResume => 'Відновити';

  @override
  String get fleetRevoke => 'Відкликати';

  @override
  String get fleetRemove => 'Вилучити';

  @override
  String get fleetRevokeTitle => 'Відкликати воркера?';

  @override
  String fleetRevokeBody(String name) {
    return 'Відкликати $name? Його сеанс завершиться, а активні завдання буде перепризначено.';
  }

  @override
  String get fleetRemoveTitle => 'Вилучити воркера?';

  @override
  String fleetRemoveBody(String name) {
    return 'Вилучити $name з флоту? Це видалить його запис.';
  }

  @override
  String get fleetActionFailed => 'Не вдалося виконати дію';

  @override
  String get fleetJobUnassigned => 'Не призначено';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max спроб';
  }

  @override
  String get fleetPlacementReasons => 'Рішення про розміщення';

  @override
  String get fleetNoPlacements => 'Ще немає рішень щодо розміщення.';

  @override
  String get fleetStatusOnline => 'Онлайн';

  @override
  String get fleetStatusDraining => 'Звільняється';

  @override
  String get fleetStatusOffline => 'Офлайн';

  @override
  String get fleetStatusIncompatible => 'Несумісний';

  @override
  String get fleetStatusRevoked => 'Відкликано';

  @override
  String get fleetJobStatusQueued => 'У черзі';

  @override
  String get fleetJobStatusRunning => 'Виконується';

  @override
  String get fleetJobStatusSucceeded => 'Успішно';

  @override
  String get fleetJobStatusFailed => 'Помилка';

  @override
  String get fleetJobStatusCancelled => 'Скасовано';

  @override
  String get evalsNoSuites => 'Ще немає наборів eval.';

  @override
  String get evalsError => 'Не вдалося завантажити evals';

  @override
  String get evalsStarterBadge => 'Starter';

  @override
  String evalsDefaultBatch(int count) {
    return 'Стандартна партія з $count';
  }

  @override
  String get evalsRecentRuns => 'Останні запуски';

  @override
  String get evalsNoRuns => 'Ще немає запусків.';

  @override
  String get evalsPassRate => 'Частка успішних';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'від $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Eval завершено — $rate успішних';
  }

  @override
  String get evalsRunFailed => 'Не вдалося запустити набір';

  @override
  String get evalsRun => 'Запустити';

  @override
  String get evalsStatusQueued => 'У черзі';

  @override
  String get evalsStatusRunning => 'Виконується';

  @override
  String get evalsStatusPassed => 'Пройдено';

  @override
  String get evalsStatusFailed => 'Помилка';

  @override
  String get bannerCalendarReconnect => 'Підключити знову';

  @override
  String get bannerView => 'Переглянути';

  @override
  String get soundscapeTitle => 'Soundscapes';

  @override
  String get soundscapePlay => 'Відтворити';

  @override
  String get soundscapePause => 'Пауза';

  @override
  String get soundscapeMoodLabel => 'Настрій';

  @override
  String get soundscapeMoodFocus => 'Фокус';

  @override
  String get soundscapeMoodRelax => 'Релакс';

  @override
  String get soundscapeMoodSleep => 'Сон';

  @override
  String get soundscapeMoodRise => 'Підйом';

  @override
  String get soundscapeVolumeLabel => 'Гучність';

  @override
  String get soundscapeTuneLabel => 'Тон';

  @override
  String get soundscapeTuneMellow => 'М’який';

  @override
  String get soundscapeTuneBright => 'Яскравий';

  @override
  String get soundscapeTuneEnergetic => 'Енергійний';

  @override
  String get soundscapeTuneSpacy => 'Космічний';

  @override
  String get soundscapeTuneResetHint => 'Двічі торкніться, щоб скинути';

  @override
  String get soundscapeSceneLabel => 'Зараз грає';

  @override
  String get soundscapeSceneLoading => 'Налаштовуємо атмосферу…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Розташування';

  @override
  String get soundscapeLocationDetecting => 'Визначаємо розташування…';

  @override
  String get soundscapeLocationAutoNote =>
      'Розташування надходить із цього пристрою.';

  @override
  String get soundscapeRefreshWeather => 'Оновити погоду';

  @override
  String get soundscapeAutoStartLabel => 'Запускати з режимом фокусу';

  @override
  String get soundscapeAutoStartDescription =>
      'Автоматично відтворювати звуковий пейзаж, коли ви починаєте сеанс фокусу.';

  @override
  String get soundscapeReturnToApp => 'Повернутися до програми';

  @override
  String get soundscapePopOut => 'Винести плеєр';

  @override
  String get discussion => 'Обговорення';

  @override
  String get chat => 'Чат';

  @override
  String get saving => 'Збереження…';

  @override
  String get saved => 'Збережено';

  @override
  String get saveFailed => 'Не вдалося зберегти';

  @override
  String get commitAndPush => 'Закомітити й надіслати';

  @override
  String get commit => 'Закомітити';

  @override
  String get commitAmend => 'Закомітити (amend)';

  @override
  String get commitAndSync => 'Закомітити й синхронізувати';

  @override
  String get scmSyncChanges => 'Синхронізувати зміни';

  @override
  String get scmPublishBranch => 'Опублікувати гілку';

  @override
  String get scmSyncFailed => 'Не вдалося синхронізувати';

  @override
  String get scmSyncDirty =>
      'Закомітьте або скасуйте зміни перед синхронізацією';

  @override
  String get scmSynced => 'Синхронізовано';

  @override
  String get scmPushRefused => 'Push відхилено';

  @override
  String get scmPulledPushRefused => 'Отримано, але push відхилено';

  @override
  String get scmPushRefusedHint =>
      'Віддалена сторона або хук відхилили оновлення';

  @override
  String get scmSelectBranch => 'Виберіть гілку для перемикання';

  @override
  String get scmCreateBranch => 'Створити нову гілку…';

  @override
  String get scmCreateBranchFrom => 'Створити нову гілку з…';

  @override
  String get scmCheckoutDetached => 'Від\'єднане перемикання…';

  @override
  String get scmBranchName => 'Назва гілки';

  @override
  String get scmCreateBranchTitle => 'Створити гілку';

  @override
  String scmFromRef(String ref) {
    return 'З ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Не вдалося перемкнути гілку';

  @override
  String get scmCheckoutDirty =>
      'Зафіксуйте або скасуйте зміни перед перемиканням гілки';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Перемкнуто на ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Від\'єднано на ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Від\'єднаний HEAD';

  @override
  String get scmNoBranches => 'Немає відповідних гілок';

  @override
  String get scmBranches => 'Гілки';

  @override
  String get scmRemoteBranches => 'Віддалені гілки';

  @override
  String get scmTags => 'Мітки';

  @override
  String get scmPickStartPoint => 'Виберіть початкову точку';

  @override
  String get scmSwitchBranch => 'Перемкнути гілку';

  @override
  String get scmPullConflictTitle => 'Отримання створить конфлікт';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Отримання $count комітів у ⁨$branch⁩ конфліктуватиме з роботою в цій копії.';
  }

  @override
  String get scmAskAi => 'Запитати ШІ';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Отримай ⁨$branch⁩ у ⁨$repo⁩. Гілка відстає на $count комітів від upstream, і отримання конфліктує з локальною роботою. Розв\'яжи конфлікти й заверши отримання.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Повідомлення ($shortcut, щоб закомітити в «$branch»)';
  }

  @override
  String get committed => 'Закомічено';

  @override
  String get commitAmended => 'Коміт змінено';

  @override
  String get commitFailed => 'Не вдалося закомітити';

  @override
  String get moreCommitActions => 'Інші дії коміту';

  @override
  String get sourceControl => 'Керування кодом';

  @override
  String get openInEditor => 'Відкрити в редакторі';

  @override
  String get regexTesterTitle => 'Перевірити регулярний вираз';

  @override
  String get regexTesterHint => 'Введіть приклад';

  @override
  String get regexMatch => 'Збіг';

  @override
  String get regexNoMatch => 'Немає збігу';

  @override
  String get regexInvalidPattern => 'Неприпустимий шаблон';

  @override
  String get symbolLookupNone =>
      'Немає визначення в індексі або в цьому запиті на злиття';

  @override
  String get symbolLookupInDiff => 'Знайдено в цьому запиті на злиття';

  @override
  String get symbolLookupFromBase =>
      'З базового checkout — worktree цього PR ще не проіндексовано';

  @override
  String get symbolImplementations => 'Реалізації';

  @override
  String symbolCallersCount(int count) {
    return '$count викликачів';
  }

  @override
  String get commitMessageHint => 'Повідомлення коміту';

  @override
  String get pushedToPr => 'Надіслано до PR';

  @override
  String get pushFailed => 'Не вдалося надіслати';

  @override
  String get reviewFindings => 'Зауваження';

  @override
  String get treeLabel => 'Дерево';

  @override
  String get diffViewSettings => 'Параметри перегляду diff';

  @override
  String get splitViewLabel => 'Поділений';

  @override
  String get unifiedViewLabel => 'Об’єднаний';

  @override
  String get wrapLines => 'Переносити рядки';

  @override
  String get shiftClickSelectRange => 'Shift-клацання, щоб вибрати діапазон';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлів',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Малий PR — $files, ~$minutes хв на рев’ю';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Середній PR — $files, закладіть ~$minutes хв на рев’ю';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Великий PR — $files, варто розділити перед рев’ю';
  }

  @override
  String get searchInFiles => 'Пошук у файлах';

  @override
  String get showFileList => 'Показати список файлів';

  @override
  String get searchInFilesHintField => 'Пошук у файлах…';

  @override
  String get searchInFilesHint => 'Пошук у файлах pull request';

  @override
  String get searchInWholeRepo => 'Шукати в усьому репозиторії';

  @override
  String get searchInThisPullRequest => 'Шукати в цьому pull request';

  @override
  String get searchNoResults => 'Нічого не знайдено';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результатів',
      many: '$count результатів',
      few: '$count результати',
      one: '$count результат',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files файлах',
      many: '$files файлах',
      few: '$files файлах',
      one: '$files файлі',
    );
    return '$_temp0 у $_temp1';
  }

  @override
  String get discardChangesTitle => 'Відкинути зміни?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлів',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return 'Відкинути $_temp0 до HEAD? Це не можна скасувати.';
  }

  @override
  String get discardAll => 'Відкинути все';

  @override
  String get discardFailed => 'Не вдалося відкинути зміни';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлів',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return 'Відкинуто $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted файлів',
      many: '$reverted файлів',
      few: '$reverted файли',
      one: '$reverted файл',
    );
    return 'Відкинуто $_temp0; пропущено $skipped (невідстежувані)';
  }

  @override
  String get prWorktreeUnavailable => 'Робочий простір не готовий';

  @override
  String get prWorktreeUnavailableHint =>
      'Не вдалося підготувати файли pull request. Відкрийте pull request знову, щоб спробувати ще раз.';

  @override
  String get timestampRelativeLabel => 'Відносний';

  @override
  String get timestampRawLabel => 'Мітка часу';

  @override
  String get previewDeployment => 'Попередній перегляд розгортання';

  @override
  String previewDeploymentTab(String site) {
    return 'Попередній перегляд: $site';
  }

  @override
  String get askForReview => 'Запитати рев’ю…';

  @override
  String get closePrsConfirmTitle => 'Закрити pull request?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Закрити $count pull request?',
      many: 'Закрити $count pull request?',
      few: 'Закрити $count pull request?',
      one: 'Закрити $count pull request?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Закрито $count pull request',
      many: 'Закрито $count pull request',
      few: 'Закрито $count pull request',
      one: 'Закрито $count pull request',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Призначено $count pull request',
      many: 'Призначено $count pull request',
      few: 'Призначено $count pull request',
      one: 'Призначено $count pull request',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Запитано рев’ю для $count pull request',
      many: 'Запитано рев’ю для $count pull request',
      few: 'Запитано рев’ю для $count pull request',
      one: 'Запитано рев’ю для $count pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дій не вдалися',
      many: '$count дій не вдалися',
      few: '$count дії не вдалися',
      one: '$count дія не вдалася',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Діаграма';

  @override
  String get diagramViewSource => 'Переглянути джерело';

  @override
  String get diagramHideSource => 'Сховати джерело';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Попередній перегляд діаграми недоступний ($reason)';
  }

  @override
  String get planUnavailable => 'План недоступний';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кроку',
      many: '$count кроків',
      few: '$count кроки',
      one: '$count крок',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Схвалити й запустити';

  @override
  String get planStatusProposed => 'План';

  @override
  String get planStatusApproved => 'План схвалено';

  @override
  String get planStatusRejected => 'План відхилено';

  @override
  String get planStatusSuperseded => 'План замінено';

  @override
  String planRevisionLabel(int revision) {
    return 'Ревізія $revision';
  }

  @override
  String get planOpen => 'Відкрити план';

  @override
  String get planTabTitle => 'План';

  @override
  String get planRefineTitle => 'Уточнити план';

  @override
  String get planRefineHint => 'Що має змінитися?';

  @override
  String get planRejectTitle => 'Відхилити план';

  @override
  String get planRejectReasonHint => 'Чому? (необов’язково)';

  @override
  String get planStepsHeading => 'Кроки';

  @override
  String get planClarificationsHeading => 'Уточнення';

  @override
  String planDependsOn(String steps) {
    return 'Залежить від $steps';
  }

  @override
  String get modeDegraded => 'Обмежено';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'Режим $mode на $adapter покладається лише на пісочницю; власні файлові інструменти агента не перехоплюються.';
  }

  @override
  String get artifactUnavailable => 'Артефакт недоступний';

  @override
  String artifactRevisionLabel(int count) {
    return '$count ревізій';
  }

  @override
  String get artifactShowMore => 'Показати більше';

  @override
  String get artifactShowLess => 'Показати менше';

  @override
  String get artifactCopy => 'Копіювати';

  @override
  String get artifactCopied => 'Артефакт скопійовано';

  @override
  String get artifactsTabLabel => 'Артефакти';

  @override
  String get ideTabMemory => 'Пам’ять';

  @override
  String get spaceMemoryEmptyTitle => 'Цей простір ще не має пам’яті';

  @override
  String get spaceMemoryEmptyBody =>
      'Кожен запуск у цьому просторі читає свою пам’ять, перш ніж почати. Записуйте рішення, домовленості та де що знаходиться, і прикріпіть тікети й документи, які важливі.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Кожен запуск у цьому просторі читає свою пам’ять, перш ніж почати. Її ще ніхто не написав.';

  @override
  String get spaceMemoryWrite => 'Написати пам’ять';

  @override
  String get spaceMemoryEdit => 'Редагувати';

  @override
  String get spaceMemoryEditorHint =>
      'Рішення, домовленості, де що знаходиться, відкриті питання…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Оновив $name $time';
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
      other: '$countString із $limitString символів',
      many: '$countString із $limitString символів',
      few: '$countString із $limitString символів',
      one: '$countString із $limitString символу',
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
          '$overString символів понад ліміт. Тримайте пам’ять короткою і прикріплюйте документ для довшого матеріалу.',
      many:
          '$overString символів понад ліміт. Тримайте пам’ять короткою і прикріплюйте документ для довшого матеріалу.',
      few:
          '$overString символи понад ліміт. Тримайте пам’ять короткою і прикріплюйте документ для довшого матеріалу.',
      one:
          '$overString символ понад ліміт. Тримайте пам’ять короткою і прикріплюйте документ для довшого матеріалу.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Ви можете читати цю пам’ять, але не змінювати її.';

  @override
  String get spaceMemoryConflictTitle =>
      'Пам’ять змінилася, поки ви її редагували';

  @override
  String get spaceMemoryConflictBody =>
      'Порівняйте збережену версію з вашою чернеткою, потім завантажте збережену версію або збережіть свою чернетку поверх неї.';

  @override
  String get spaceMemoryConflictLatest => 'Збережена версія';

  @override
  String get spaceMemoryConflictDraft => 'Ваша чернетка';

  @override
  String get spaceMemoryConflictReload => 'Завантажити збережену версію';

  @override
  String get spaceMemoryConflictOverwrite => 'Зберегти мою чернетку поверх неї';

  @override
  String get spaceMemoryAttachmentsTitle => 'Прикріплено';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString з $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Прикріпіть тікети та документи, про які мають знати всі запуски в цьому просторі.';

  @override
  String get spaceMemoryAttach => 'Прикріпити';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Пам’ять утримує не більше $limitString вкладень. Видаліть одне, щоб прикріпити інше.',
      many:
          'Пам’ять утримує не більше $limitString вкладень. Видаліть одне, щоб прикріпити інше.',
      few:
          'Пам’ять утримує не більше $limitString вкладення. Видаліть одне, щоб прикріпити інше.',
      one:
          'Пам’ять утримує не більше $limitString вкладення. Видаліть його, щоб прикріпити інше.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Недоступно для вас';

  @override
  String get spaceMemoryAttachmentMissing => 'Видалено або в кошику';

  @override
  String get spaceMemoryKindTicket => 'Тікет';

  @override
  String get spaceMemoryKindDocument => 'Документ';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Прикріпити до пам’яті простору';

  @override
  String get spaceMemoryPickerSearch => 'Пошук тікетів і документів';

  @override
  String get spaceMemoryPickerTickets => 'Тікети';

  @override
  String get spaceMemoryPickerDocuments => 'Документи';

  @override
  String get spaceMemoryPickerNoMatches => 'Нічого не знайдено';

  @override
  String get spaceMemoryPickerAttached => 'Прикріплено';

  @override
  String get spaceMemoryRefusalConflict =>
      'Пам’ять змінилася після того, як ви її відкрили. Завантажте збережену версію і спробуйте знову.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Пам’ять занадто довга. Тримайте її короткою і прикріпіть документ для довшого матеріалу.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Пам’ять уже містить стільки вкладень, скільки може. Спершу видаліть одне.';

  @override
  String get artifactsEmptyTitle => 'Артефактів ще немає';

  @override
  String get artifactsEmptyBody =>
      'Коли агент опублікує тут таблицю, діаграму чи схему, вона з’явиться в цьому списку.';

  @override
  String get artifactRevisionPickerLabel => 'Ревізія';

  @override
  String get artifactRestoreRevision => 'Відновити цю ревізію';

  @override
  String get artifactOpenInTab => 'Відкрити у вкладці';

  @override
  String get artifactTitleFallback => 'Артефакт';

  @override
  String get providerGenerationLabel => 'Параметри генерації за замовчуванням';

  @override
  String get providerGenerationHint =>
      'Залиште поле порожнім, щоб узяти стандарт ендпоінта. Моделі задають власні межі виводу та рецепти семплювання; інші значення можуть погіршити якість.';

  @override
  String get providerMaxTokensLabel => 'Макс. токенів виводу';

  @override
  String get addModel => 'Додати модель';

  @override
  String get modelListTitle => 'Список моделей';

  @override
  String get railProvidersGroup => 'Провайдери';

  @override
  String get railCustomProvidersGroup => 'Користувацькі провайдери';

  @override
  String get editModelSettings => 'Редагувати параметри моделі';

  @override
  String get modelIdLabel => 'ID моделі';

  @override
  String get modelIdImmutableHint =>
      'Ідентифікатор, який віддає ендпоінт; після внесення до списку не змінюється.';

  @override
  String get contextWindowLabel => 'Контекстне вікно';

  @override
  String get inputTypesLabel => 'Типи вводу';

  @override
  String get outputTypesLabel => 'Типи виводу';

  @override
  String get modalityText => 'Текст';

  @override
  String get modalityImage => 'Зображення';

  @override
  String get modalityAudio => 'Аудіо';

  @override
  String get modalityVideo => 'Відео';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Скинути до автоматичного';

  @override
  String get modelOverrideEdited => 'Змінено';

  @override
  String get manualModelBadge => 'Додано вручну';

  @override
  String get modelIdRequired => 'Введіть id моделі.';

  @override
  String get modelTokensInvalid => 'Введіть додатне ціле число токенів.';

  @override
  String get removeModelAction => 'Вилучити модель';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Вилучити $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'Модель зникне зі списку, а агенти, прив’язані до неї, перестануть працювати. Провайдер не зміниться.';

  @override
  String get addModelProviderTitle => 'Додати провайдера моделей';

  @override
  String get addModelProviderDescription =>
      'Налаштуйте власний API-ендпоінт і його моделі.';

  @override
  String get modelListEmptyHint =>
      'Моделей немає. Додайте модель, щоб використовувати її в чаті.';

  @override
  String get addProviderModelsHint =>
      'Моделі підтягуються наживо, щойно ендпоінт відповість. Додавайте вручну лише якщо він не вміє їх перелічити.';

  @override
  String get providerTemperatureLabel => 'Температура';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Параметри генерації збережено';

  @override
  String get providerGenerationInvalid =>
      'Перевірте значення: макс. вихідних токенів і top-k мають бути додатними, температура — 0–2, top-p — 0–1.';

  @override
  String get providerGenerationOverridden => 'Перевизначено';

  @override
  String get branchNotPushed => 'не опубліковано';

  @override
  String branchNotOnRemote(String branch) {
    return '«$branch» є лише в цій розмові';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub ще не бачив цю гілку, тож pull request поки не може її використати. Публікація надсилає коміти, які вже є в робочому дереві — незакомічені зміни лишаються.';

  @override
  String get publishBranch => 'Опублікувати гілку';

  @override
  String branchPublished(String branch) {
    return '«$branch» опубліковано в origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Гілку опубліковано. $count незакомічених змін не включено.';
  }

  @override
  String get composePrLoadingBranches => 'Завантаження гілок з GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Не вдалося завантажити гілки з GitHub. Введіть назву гілки або перевірте з’єднання з GitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'З гілки цієї розмови — спочатку опублікуйте її, якщо GitHub її ще не бачив';

  @override
  String get obsTabInsights => 'Інсайти';

  @override
  String get obsTabLive => 'Наживо';

  @override
  String get obsTabQuality => 'Якість';

  @override
  String get obsTabUsage => 'Використання';

  @override
  String get obsUsageTotalTokens => 'Усього токенів';

  @override
  String get obsUsagePeakTokens => 'Пік токенів';

  @override
  String get obsUsageLongestSession => 'Найдовша сесія';

  @override
  String get obsUsageCurrentStreak => 'Поточна серія';

  @override
  String get obsUsageLongestStreak => 'Найдовша серія';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Активність токенів';

  @override
  String get obsUsageActivityModeLabel => 'Режим активності токенів';

  @override
  String get obsUsageModeDaily => 'Щоденно';

  @override
  String get obsUsageModeWeekly => 'Щотижня';

  @override
  String get obsUsageModeCumulative => 'Накопичувально';

  @override
  String get obsUsageTimeRange => 'Період';

  @override
  String get obsUsageTrendTitle => 'Щоденний тренд токенів';

  @override
  String get obsUsageModelUsage => 'Використання моделей';

  @override
  String get obsUsageTokensLabel => 'токени';

  @override
  String get obsUsageNoActivity => 'Використання токенів ще не записано';

  @override
  String get obsUsageOtherModels => 'Інші';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens токенів';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'Активність токенів з $start до $end. Активних днів: $activeDays. Найзавантаженіший день — $peak токенів.';
  }

  @override
  String get obsScreenSubtitle =>
      'Керування агентами наживо, атрибуція витрат, квоти та сигнали якості';

  @override
  String get obsRangeLast24h => 'Останні 24 години';

  @override
  String get obsRangeLast7d => 'Останні 7 днів';

  @override
  String get obsRangeLast30d => 'Останні 30 днів';

  @override
  String get obsRangeAll => 'Весь час';

  @override
  String get obsAddFilter => 'Додати фільтр';

  @override
  String get obsFilterModel => 'Модель';

  @override
  String get obsFilterStatus => 'Статус';

  @override
  String get obsFilterRole => 'Роль';

  @override
  String get obsKpiTotalRuns => 'Усього запусків';

  @override
  String get obsKpiTotalCost => 'Загальна вартість';

  @override
  String get obsKpiErrorRate => 'Частота помилок';

  @override
  String get obsKpiCacheRate => 'Частка кешу';

  @override
  String get obsKpiTokensPerSec => 'Токени / с';

  @override
  String get obsKpiAvgLatency => 'Середня затримка';

  @override
  String get obsKpiTtft => 'Час до першого токена';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta порівняно з попереднім періодом';
  }

  @override
  String get obsChartActivity => 'Активність';

  @override
  String get obsChartCost => 'Вартість у часі';

  @override
  String get obsLegendRuns => 'Запуски';

  @override
  String get obsLegendErrors => 'Помилки';

  @override
  String get obsAgentsTitle => 'Агенти';

  @override
  String get obsShowFewerConversations => 'Показати менше';

  @override
  String get obsConversationsTitle => 'Розмови';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показати всі $count розмов',
      many: 'Показати всі $count розмов',
      few: 'Показати всі $count розмови',
      one: 'Показати $count розмову',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Розмова';

  @override
  String get obsFilterConversation => 'Розмова';

  @override
  String get obsRunsTitle => 'Запуски';

  @override
  String get obsNoRunsInRange => 'У цьому діапазоні немає запусків';

  @override
  String get obsColTime => 'Час';

  @override
  String get obsColAgent => 'Агент';

  @override
  String get obsColStatus => 'Статус';

  @override
  String get obsColModel => 'Модель';

  @override
  String get obsColDuration => 'Тривалість';

  @override
  String get obsColTokens => 'Токени';

  @override
  String get obsColCost => 'Вартість';

  @override
  String get obsColErrors => 'Помилки';

  @override
  String get obsColRuns => 'Запуски';

  @override
  String get obsColAvgLatency => 'Середня затримка';

  @override
  String get obsColLastActive => 'Остання активність';

  @override
  String get obsStatusPending => 'Очікування';

  @override
  String get obsStatusRunning => 'Виконується';

  @override
  String get obsStatusCompleted => 'Завершено';

  @override
  String get obsStatusError => 'Помилка';

  @override
  String get obsRosterEmpty => 'Агентів ще немає';

  @override
  String get obsRosterEmptyDescription =>
      'Запустіть агента — він з’явиться тут наживо: статус, поточний інструмент, токени, вартість.';

  @override
  String get obsKillAgent => 'Зупинити агента';

  @override
  String get obsRosterTokensLabel => 'ток';

  @override
  String get obsCostByRoleTitle => 'Вартість за роллю';

  @override
  String get obsCostByRoleSubtitle =>
      'Куди витрачає цей робочий простір, за роллю агента';

  @override
  String get obsRoleMain => 'Основний';

  @override
  String get obsRoleSubagents => 'Субагенти';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Основні: $main · субагенти: $sub';
  }

  @override
  String get obsTotal => 'Разом';

  @override
  String get obsTokenModelTitle => 'Модель токенів (5 осей)';

  @override
  String get obsTokenModelSubtitle =>
      'Усі токени, витрачені цим робочим простором, за осями';

  @override
  String get obsAxisInput => 'Вхід';

  @override
  String get obsAxisOutput => 'Вихід';

  @override
  String get obsAxisReasoning => 'Міркування';

  @override
  String get obsAxisCacheRead => 'Читання кешу';

  @override
  String get obsAxisCacheWrite => 'Запис у кеш';

  @override
  String get obsTotalTokens => 'Усього токенів';

  @override
  String get obsCacheDiscountNote =>
      'Токени читання кешу тарифікуються зі знижкою, тож коштують значно менше, ніж такий самий обсяг нового входу.';

  @override
  String get obsByModelTitle => 'За моделлю';

  @override
  String get obsByModelSubtitle => 'Використання токенів і вартості за моделлю';

  @override
  String get obsNoModelUsage => 'Використання моделей ще не записано.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запуску',
      many: '$count запусків',
      few: '$count запуски',
      one: '$count запуск',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'На запуск';

  @override
  String get obsPerRunSubtitle => 'Типові витрати токенів на один запуск';

  @override
  String get obsMedianRunTokens => 'Медіана токенів запуску';

  @override
  String get obsMedianRunTokensSub => 'Середина за всіма запусками';

  @override
  String get obsRunsInWorkspace => 'У цьому робочому просторі';

  @override
  String get obsCostShare => 'Частка витрат';

  @override
  String get obsQuotaConfiguredLimits => 'Налаштовані ліміти';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Використання відносно заданих вами стель, спочатку найгірший статус.';

  @override
  String get obsQuotaAddLimit => 'Додати ліміт';

  @override
  String get obsQuotaNoLimits =>
      'Квотні ліміти ще не налаштовано — додайте один, щоб відстежувати використання відносно стелі.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Видалити ліміт $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Скидається через $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Вікна використання';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Спостережуване використання за всіма провайдерами, без застосування стелі.';

  @override
  String get obsQuotaNoUsage => 'Використання ще не записано.';

  @override
  String get obsQuotaTokensUsed => 'Використано токенів';

  @override
  String get obsQuotaRequests => 'Запити';

  @override
  String get obsQuotaUnitTokens => 'токени';

  @override
  String get obsQuotaUnitRequests => 'запити';

  @override
  String get obsQuotaUnitCost => 'вартість';

  @override
  String get obsQuotaAddLimitTitle => 'Додати ліміт квоти';

  @override
  String get obsQuotaProviderLabel => 'Провайдер';

  @override
  String get obsQuotaWindowLabel => 'Вікно';

  @override
  String get obsQuotaUnitLabel => 'Одиниця';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Ліміт ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'У центах США (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Ок';

  @override
  String get obsQuotaStatusWarning => 'Попередження';

  @override
  String get obsQuotaStatusExhausted => 'Вичерпано';

  @override
  String get obsQuotaStatusUnknown => 'Невідомо';

  @override
  String get obsGoalNoActiveTitle => 'Немає активної цілі';

  @override
  String get obsGoalNoActiveBody =>
      'Задайте ціль, щоб дати агентам завдання й необов’язковий бюджет токенів. У міру завершення запусків бюджет заповнюється, і агентів підштовхують завершити роботу, коли він майже вичерпаний.';

  @override
  String get obsGoalSetGoal => 'Задати ціль';

  @override
  String get obsGoalTokenBudget => 'Бюджет токенів';

  @override
  String obsGoalTokensLeft(String tokens) {
    return 'залишилось $tokens';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (бюджет не задано)';
  }

  @override
  String get obsGoalTokensUsed => 'Використано токенів';

  @override
  String get obsGoalElapsed => 'Минуло';

  @override
  String get obsGoalWrapUp => 'Завершити';

  @override
  String get obsGoalClear => 'Скинути ціль';

  @override
  String get obsGoalFallbackTitle => 'Ціль';

  @override
  String get obsGoalSubtitle => 'Бюджет режиму цілей';

  @override
  String get obsGoalStatusActive => 'Активна';

  @override
  String get obsGoalStatusPaused => 'Призупинена';

  @override
  String get obsGoalStatusBudgetLimited => 'Обмежена бюджетом';

  @override
  String get obsGoalStatusComplete => 'Завершена';

  @override
  String get obsGoalStatusDropped => 'Скасована';

  @override
  String get obsGoalObjectiveLabel => 'Завдання';

  @override
  String get obsGoalBudgetLabel => 'Бюджет токенів (необов’язково)';

  @override
  String get obsGoalSetAction => 'Задати ціль';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Успіх %';

  @override
  String get obsBenchmarkPassed => 'Пройдено';

  @override
  String get obsBenchmarkFailed => 'Провалено';

  @override
  String get obsBenchmarkErrors => 'Помилки';

  @override
  String get obsBenchmarkSpend => 'Витрати';

  @override
  String get obsBenchmarkCostPerTask => 'Вартість / завдання';

  @override
  String get obsBenchmarkTrials => 'Спроби';

  @override
  String get obsBenchmarkNoTrials => 'Поки немає прогонів для оцінки.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'І ще $count',
      many: 'І ще $count',
      few: 'І ще $count',
      one: 'І ще $count',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Пройдено';

  @override
  String get obsBenchmarkTrialFail => 'Провалено';

  @override
  String get obsBenchmarkTrialError => 'Помилка';

  @override
  String get obsBenchmarkTrialRunning => 'Виконується';

  @override
  String get obsBenchmarkReward => 'Винагорода';

  @override
  String get obsBenchmarkReport => 'Звіт';

  @override
  String get obsBenchmarkCopyMarkdown => 'Копіювати markdown';

  @override
  String get obsBenchmarkCopied => 'Звіт скопійовано в буфер обміну';

  @override
  String get obsBehaviorCaption =>
      'Це сигнали роздратування з ваших повідомлень — зріз стану розмови, а не оцінка агентів. Обчислюється локально; нічого не покидає цей пристрій.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Проаналізовано повідомлень';

  @override
  String get obsBehaviorTotalSignals => 'Усього сигналів';

  @override
  String get obsBehaviorYelling => 'Крик';

  @override
  String get obsBehaviorProfanity => 'Нецензурна лексика';

  @override
  String get obsBehaviorAnguish => 'Розпач';

  @override
  String get obsBehaviorNegation => 'Заперечення';

  @override
  String get obsBehaviorRepetition => 'Повторення';

  @override
  String get obsBehaviorBlame => 'Обвинувачення';

  @override
  String get obsBehaviorConversationsTitle =>
      'Розмови з найбільшим роздратуванням';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Ранжовано за щільністю сигналів у ваших повідомленнях.';

  @override
  String get obsBehaviorNoSignals =>
      'Сигналів роздратування не виявлено — усе спокійно.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count messages analyzed';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count signals';
  }

  @override
  String get obsAgentStatusIdle => 'Очікує';

  @override
  String get obsAgentKindSub => 'Суб';

  @override
  String get noChecksOnCommit => 'На цьому коміті перевірки ще не запускалися.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Виконується — $count завдань',
      many: 'Виконується — $count завдань',
      few: 'Виконується — $count завдання',
      one: 'Виконується — 1 завдання',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Усі перевірки пройдено — $count завдань',
      many: 'Усі перевірки пройдено — $count завдань',
      few: 'Усі перевірки пройдено — $count завдання',
      one: 'Усі перевірки пройдено — 1 завдання',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Завершено — $count завдань',
      many: 'Завершено — $count завдань',
      few: 'Завершено — $count завдання',
      one: 'Завершено — 1 завдання',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total завдань',
      many: '$total завдань',
      few: '$total завдань',
      one: '1 завдання',
    );
    return '$failed з $_temp0 провалено';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count завдань',
      many: '$count завдань',
      few: '$count завдання',
      one: '1 завдання',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Матриця: $jobId';
  }

  @override
  String get jobLogsPending =>
      'Журнал з\'явиться тут, коли завдання завершиться.';

  @override
  String get jobLogsUnavailable => 'Журнал для цього завдання недоступний.';

  @override
  String get noLogsForStep => 'Для цього кроку журнал не записано.';

  @override
  String get jobLogsTruncated => 'Журнал обрізано — показано найновіший вивід.';

  @override
  String get fullLog => 'Повний журнал';

  @override
  String get copyLogs => 'Копіювати журнал';

  @override
  String get resizeGraph => 'Перетягніть, щоб змінити розмір графа';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Запущено $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Завершено $time';
  }

  @override
  String get chatBridgesTitle => 'Чат-мости';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Згадайте бота в $provider, щоб поставити агента на завдання, або створюйте чернетки тікетів командою $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Підключити $provider';
  }

  @override
  String get chatDisconnectProvider => 'Відключити';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName у $teamName';
  }

  @override
  String get chatStateLive => 'Наживо';

  @override
  String get chatStateConnecting => 'Підключення…';

  @override
  String get chatStateError => 'Помилка з\'єднання';

  @override
  String get chatNotConnected => 'Не підключено';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Потокова передача вимкнена для цього застосунку $provider — відповіді надходять одним повідомленням.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Лише адміністратор може підключити $provider для цього робочого простору.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Створіть застосунок $provider і вставте його облікові дані сюди. Control Center сам підключається до $provider, тож цьому серверу не потрібна публічна адреса.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Відкрити консоль $provider';
  }

  @override
  String get chatOpenSetupGuide => 'Інструкція з налаштування';

  @override
  String get chatFieldBotToken => 'Токен бота';

  @override
  String get chatFieldAppToken => 'Токен застосунку';

  @override
  String get chatFieldConfigRefreshToken => 'Токен конфігурації застосунку';

  @override
  String chatFieldOptional(String label) {
    return '$label (необов\'язково)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Прив\'язати мій обліковий запис $provider';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Прив\'яжіть обліковий запис $provider, щоб повідомлення, які ви надсилаєте там, приписувалися вам.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Прив\'язано до $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Прив\'яжіть обліковий запис $provider';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Надішліть цей код боту $provider в особистому повідомленні. Він спрацює один раз і втратить чинність за 15 хвилин.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Обліковий запис $provider прив\'язано — повідомлення, які ви надсилаєте там, приписуються вам.';
  }

  @override
  String get chatLinkedAccounts => 'Прив\'язані облікові записи';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Ще ніхто не прив\'язав обліковий запис $provider.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прив\'язаних облікових записів',
      many: '$count прив\'язаних облікових записів',
      few: '$count прив\'язані облікові записи',
      one: '$count прив\'язаний обліковий запис',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · зіставлено за email';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · прив\'язано кодом';
  }

  @override
  String get chatUnlink => 'Відв\'язати';

  @override
  String get chatCustomizeBot => 'Налаштувати бота';

  @override
  String get chatCustomizeBotDescription =>
      'Перейменуйте бота, змініть, що він каже про себе, або перейменуйте slash-команду.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center потрібен токен конфігурації застосунку, щоб редагувати бота. Підключіться знову й додайте його.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Створіть застосунок $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center може створити застосунок $provider за вас — із потрібними дозволами та подіями. Завершите в $provider, потім вставте облікові дані сюди.';
  }

  @override
  String get chatCreateApp => 'Створити застосунок';

  @override
  String get chatCreateAppCta => 'Створити застосунок за мене';

  @override
  String get chatAppNameLabel => 'Назва застосунку';

  @override
  String get chatBotDisplayNameLabel =>
      'Ім\'я бота (що учасники вводять після @)';

  @override
  String get chatDescriptionLabel => 'Короткий опис';

  @override
  String get chatAgentDescriptionLabel => 'Що бот каже, що вміє';

  @override
  String get chatCommandLabel => 'Slash-команда';

  @override
  String get chatDirectMessages => 'Особисті повідомлення';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Дозволяє учасникам спілкуватися з ботом в особистих повідомленнях. Може знадобитися платний план $provider.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider створив застосунок $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Залишилося кілька кроків, які може виконати лише $provider:';
  }

  @override
  String get chatStepAppToken => 'Згенеруйте токен рівня застосунку';

  @override
  String get chatStepInstall => 'Встановіть застосунок';

  @override
  String get chatOpenAppSettings => 'Відкрити налаштування застосунку';

  @override
  String get chatContinueToCredentials => 'Вставити облікові дані';

  @override
  String chatBotUpdated(String provider) {
    return 'Бота оновлено в $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider змінив дозволи застосунку. Перевстановіть застосунок, щоб вони набули чинності.';
  }

  @override
  String get chatReinstallApp => 'Перевстановити застосунок';

  @override
  String chatIconNotEditable(String provider) {
    return 'Іконку бота можна змінити лише в налаштуваннях застосунку $provider.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Можете також створити його самостійно в $provider — токен не потрібен. Налаштування вище передаються з посиланням.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Створити в $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider відкрито в браузері з уже заповненою конфігурацією. Створіть застосунок там, завершіть ці кроки й поверніться з токенами.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider не повідомляє, який застосунок створено, тому щоб налаштувати бота звідси, пізніше знадобиться токен конфігурації застосунку.';
  }

  @override
  String get chatStepCreateApp =>
      'Створіть застосунок із попередньо заповненої конфігурації';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Оберіть робочий простір у $provider і підтвердьте.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, зі scope connections:write.';

  @override
  String get chatStepInstallHint =>
      'Install app → скопіюйте bot user OAuth token.';

  @override
  String get aboutAppVersion => 'Версія застосунку';

  @override
  String get aboutServerVersion => 'Підключений сервер';

  @override
  String get aboutRpcCatalog => 'Каталог RPC';

  @override
  String get aboutServerUnknown => 'Не повідомлено';

  @override
  String get serverStaleTitle => 'Вбудований сервер старіший за цей застосунок';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Запущений cc_server — $serverVersion, а цей застосунок — $appVersion. Перезапустіть застосунок, щоб підхопити найновішу вбудовану збірку сервера.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Підключений сервер старіший за цей застосунок';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Підключений cc_server має версію $serverVersion, а цей застосунок має версію $appVersion. Оновіть сервер і перезапустіть його процес cc_server.';
  }

  @override
  String get updateCheckButton => 'Перевірити оновлення';

  @override
  String get updateChecking => 'Перевірка оновлень…';

  @override
  String get updateUpToDate => 'У вас остання версія';

  @override
  String get updateDeferredBusy =>
      'Оновлення готове, але триває запис зустрічі — запит з’явиться після завершення.';

  @override
  String get updateOpenedReleasesPage =>
      'Сторінку випусків відкрито в браузері.';

  @override
  String get updateCheckFailed => 'Не вдалося перевірити оновлення';

  @override
  String updateAvailableVersion(String version) {
    return 'Доступна версія $version.';
  }

  @override
  String get updateBannerTitle => 'Доступна нова версія Control Center';

  @override
  String get updateBannerRefresh => 'Оновити';

  @override
  String get updateBlockedRecording =>
      'Оновлення призупинено, поки триває запис зустрічі — перезавантаження відбудеться після завершення.';

  @override
  String get settingsScopeYou => 'Ви';

  @override
  String get settingsScopeWorkspace => 'Робочий простір';

  @override
  String get settingsScopeServer => 'Сервер';

  @override
  String get settingsProfile => 'Профіль і ідентичність';

  @override
  String get settingsYourDevices => 'Ваші пристрої';

  @override
  String get settingsWorkspaceGeneral => 'Загальні';

  @override
  String get settingsServerConnection => 'Підключення та стан';

  @override
  String get settingsModelProviders => 'Постачальники моделей';

  @override
  String get settingsVoiceModels => 'Моделі голосу та зустрічей';

  @override
  String get settingsDiagnostics => 'Діагностика та приватність';

  @override
  String get settingsAbout => 'Про програму';

  @override
  String get settingsProfileDescription =>
      'Ваше ім\'я, електронна пошта та git-ідентичність у цьому робочому просторі. Перемикання робочого простору змінює цей шар; ваше ім\'я користувача, вхід і пристрої лишаються на вашому обліковому записі в Ви → Профіль.';

  @override
  String get settingsServerConnectionDescription =>
      'З яким сервером спілкується цей клієнт і як сервер поширюється (mDNS, тунелі, реле).';

  @override
  String get settingsAboutDescription => 'Ідентичність збірки та оновлення.';

  @override
  String get settingsDiagnosticsDescription =>
      'Ізоляція, індексування, синхронізація, журналювання та звіти про збої для цієї інсталяції.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Політики та домовленості, спільні для всіх у цьому робочому просторі.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Шаблони нотаток і збережені голоси для зустрічей у цьому робочому просторі.';

  @override
  String get settingsWorkspacePolicyLabel => 'Політика робочого простору';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Застосовується до кожного учасника й кожного агента в цьому робочому просторі.';

  @override
  String get settingsSecretGlobsLabel => 'Виключення секретних шляхів';

  @override
  String get settingsSecretGlobsHelp =>
      'Один glob на рядок. Ці шляхи приховано від глядачів і гостей на поверхнях із кодом, на додачу до вбудованих типових.';

  @override
  String get settingsReviewConcurrencyLabel => 'Розпаралелення рев’ю';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Скільки рецензентів запускається паралельно, якщо кількість не вказано явно.';

  @override
  String get settingsReviewLevelLabel => 'Рівень рев’ю';

  @override
  String get settingsReviewLevelHelp =>
      'Наскільки глибоко йде AI-рев’ю і скільки знахідок показується одразу. Нічого не відкидається — легший рівень групує дрібні знахідки, а не прибирає їх.';

  @override
  String get reviewLevelLight => 'Легкий';

  @override
  String get reviewLevelBalanced => 'Збалансований';

  @override
  String get reviewLevelThorough => 'Ретельний';

  @override
  String get reviewLevelLightHint =>
      'Один рецензент. Одразу показується лише те, що справді важливо.';

  @override
  String get reviewLevelBalancedHint =>
      'Три рецензенти: QA, архітектура та реалізація.';

  @override
  String get reviewLevelThoroughHint =>
      'Додає спеціалістів з безпеки та продуктивності й повідомляє про все знайдене.';

  @override
  String get askAiReviewAtLevel => 'Рев’ю на іншому рівні';

  @override
  String get reviewFindingResolve => 'Виправлено';

  @override
  String get reviewFindingResolveHint =>
      'Позначити знахідку як виправлену. Вона більше не враховується в рев’ю.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Рев’юер $number';
  }

  @override
  String get reviewFindingDismiss => 'Відхилити';

  @override
  String get reviewFindingDismissHint =>
      'Це не справжня проблема. Рецензенти більше не позначатимуть цей шаблон у майбутніх PR.';

  @override
  String get reviewFindingReopen => 'Відкрити знову';

  @override
  String get reviewFindingStatusUndoLabel => 'Статус знахідки';

  @override
  String get reviewFindingDismissTitle => 'Відхилити цю знахідку';

  @override
  String get reviewFindingDismissReasonHint =>
      'Чому це не застосовується? Рецензенти це прочитають.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Не вдалося оновити знахідку: $error';
  }

  @override
  String get reviewStaleTitle => 'Це рев’ю застаріло';

  @override
  String get reviewStaleBody =>
      'Pull request змінився після цього рев’ю. Знахідки можуть вказувати на код, якого вже немає.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Рев’ю на $sha';
  }

  @override
  String get reviewStaleRerun => 'Рев’ю ще раз';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Застаріле рев’ю в #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return 'У $title з’явилися нові коміти після останнього рев’ю.';
  }

  @override
  String get reviewCategorySecurity => 'Безпека';

  @override
  String get reviewCategoryStability => 'Стабільність';

  @override
  String get reviewCategoryDataIntegrity => 'Цілісність даних';

  @override
  String get reviewCategoryCorrectness => 'Коректність';

  @override
  String get reviewCategoryPerformance => 'Продуктивність';

  @override
  String get reviewCategoryMaintainability => 'Супроводжуваність';

  @override
  String get reviewEffortQuickWin => 'Швидка перемога';

  @override
  String get reviewEffortModerate => 'Помірно';

  @override
  String get reviewEffortHeavyLift => 'Великий обсяг';

  @override
  String get reviewProposedFix => 'Пропоноване виправлення';

  @override
  String get reviewAiAgentPrompt => 'Промпт для AI-агентів';

  @override
  String get reviewCopyAiPrompt => 'Копіювати промпт';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Змінювати це можуть лише адміністратори робочого простору.';

  @override
  String get settingsModelsTitle => 'Моделі';

  @override
  String get settingsModelsDescription =>
      'Модель і зусилля, які отримує запуск, якщо ніщо не вказує інше, і модель, яку використовують короткі завдання.';

  @override
  String get settingsModelsDefaultTitle => 'Типова модель';

  @override
  String get settingsModelsDefaultDescription =>
      'Розмови, вузли конвеєра та розклади без вказаної моделі працюють з цією. Розмова може змінити її будь-коли.';

  @override
  String get settingsModelsDefaultUnset => 'Не задано';

  @override
  String get settingsModelsDefaultMissing =>
      'Без типової моделі запуск, який не вказує модель, відхиляється, доки хтось її не вибере.';

  @override
  String get settingsModelsSmallTaskTitle => 'Модель для коротких завдань';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Назви, зведення та інші короткі завдання використовують цю модель. «Автоматично» вибирає швидку модель від провайдера типової моделі.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Автоматично';

  @override
  String get workspaceBudgetTitle => 'Місячний бюджет';

  @override
  String get workspaceBudgetDescription =>
      'Найбільше, що можуть коштувати запуски цього робочого простору за один календарний місяць, за UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return 'Витрачено $spent з $limit цього місяця ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return 'Витрачено $spent цього місяця. Ліміт не задано.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Місячний ліміт';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Введіть суму більше нуля, але не більше $max.';
  }

  @override
  String get workspaceBudgetSave => 'Зберегти ліміт';

  @override
  String get workspaceBudgetRemove => 'Видалити ліміт';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Утримувати запуски без нагляду на межі ліміту';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Коли витрати цього місяця досягають ліміту, запуски, які стартують без введення людиною (розклади, цілі, відповіді на PR, звіти від дочірніх розмов), утримуються до 7 днів, доки не з’явиться вищий ліміт або не настане наступний місяць, а агенти не можуть створювати дочірні розмови. Запуски, що вже виконуються, завершуються, а повідомлення від людини все одно запускає запуск. Коли вимкнено, досягнення ліміту лише фіксує попередження.';

  @override
  String get workspaceBudgetBlockedTitle => 'Місячний ліміт досягнуто';

  @override
  String get workspaceBudgetBlockedBody =>
      'Запуски без участі людини очікують, а агенти не можуть створювати дочірні розмови. Підніміть або приберіть ліміт, щоб вони продовжили, або зачекайте наступного місяця.';

  @override
  String get chatMyAccountsTitle => 'Прив\'язані облікові записи чату';

  @override
  String get settingsServerSso => 'Єдиний вхід';

  @override
  String get settingsServerSsoDescription =>
      'Вхід через SAML і OpenID Connect із підготовкою користувачів';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Користувачі можуть входити через цього провайдера';

  @override
  String get ssoEnabledDescriptionOn =>
      'Вхід через цього провайдера вже активний';

  @override
  String get ssoIdpMetadataLabel => 'XML метаданих IdP';

  @override
  String get ssoIdpMetadataHint => 'вставте XML EntityDescriptor вашого IdP';

  @override
  String get ssoEmailAttributeLabel => 'Атрибут email';

  @override
  String get ssoDisplayNameAttributeLabel => 'Атрибут відображуваного імені';

  @override
  String get ssoGroupsAttributeLabel => 'Атрибут груп';

  @override
  String get ssoIssuerLabel => 'URL видавця';

  @override
  String get ssoClientIdLabel => 'Ідентифікатор клієнта';

  @override
  String get ssoGroupsClaimLabel => 'Клейм груп';

  @override
  String get ssoAutoMemberLabel =>
      'Додавати користувачів до кожного робочого простору під час першого входу';

  @override
  String get ssoAutoMemberDescription =>
      'Вимкніть, щоб вимагати запрошення для кожного робочого простору';

  @override
  String get ssoAllowJitLabel =>
      'Створювати невідомих користувачів під час першого входу';

  @override
  String get ssoAllowJitDescription =>
      'Вимкніть, щоб відхиляти користувачів без наявного облікового запису';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Приймати незапитаний вхід (ініційований IdP)';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Лише для порталів IdP, які запускають застосунки безпосередньо';

  @override
  String get ssoWantResponseSignedLabel =>
      'Вимагати підписаний конверт відповіді';

  @override
  String get ssoWantResponseSignedDescription =>
      'Підписи Assertion завжди обов\'язкові';

  @override
  String get ssoTestConnectionButton => 'Перевірити з\'єднання';

  @override
  String get ssoTestConnectionOk => 'З\'єднання працює:';

  @override
  String get ssoCopySpMetadata => 'Копіювати метадані SP';

  @override
  String get ssoCopySpMetadataDone => 'Метадані SP скопійовано в буфер обміну';

  @override
  String get ssoSavedToast => 'Налаштування єдиного входу збережено';

  @override
  String get ssoUnavailable =>
      'Цей сервер не надає налаштування єдиного входу. Оновіть бінарний файл сервера й спробуйте ще раз.';

  @override
  String get ssoScimCardTitle => 'Підготовка користувачів (SCIM)';

  @override
  String get ssoScimDescription =>
      'Направте SCIM-конектор свого провайдера ідентифікації на кінцеву точку нижче з bearer-токеном. Скасування підготовки відкликає сесії та доступ до робочого простору за лічені секунди. Сервер має бути доступний для IdP (тунель або публічний URL).';

  @override
  String get ssoScimEndpoint => 'Кінцева точка SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Спочатку вкажіть публічний URL сервера або ввімкніть тунель';

  @override
  String get ssoScimRegenerate => 'Перегенерувати токен';

  @override
  String get ssoScimRegenerateConfirm =>
      'Згенерувати новий bearer-токен SCIM? Попередній токен одразу перестане працювати.';

  @override
  String get ssoScimTokenTitle => 'Bearer-токен';

  @override
  String get ssoScimTokenPresent => 'Токен налаштовано';

  @override
  String get ssoScimTokenAbsent =>
      'Токена ще немає — згенеруйте його, щоб увімкнути SCIM';

  @override
  String get ssoScimTokenOnce => 'Токен SCIM (показується один раз)';

  @override
  String ssoSignInWith(String provider) {
    return 'Увійти через $provider';
  }

  @override
  String get ssoOpensBrowser => 'Відкриває браузер, щоб завершити вхід';

  @override
  String get ssoWaitingForBrowser => 'Очікування, поки браузер завершить вхід…';

  @override
  String get ssoBrowserOpenFailed =>
      'Не вдалося відкрити браузер для єдиного входу';

  @override
  String get ssoUseManualPairing =>
      'Увійти за запрошенням або ключем парування';

  @override
  String get ssoHideManualPairing => 'Приховати ручне парування';

  @override
  String get ssoClientIdHint => 'Публічний клієнт (PKCE) — секрет не потрібен';

  @override
  String get ssoClientSecretLabel => 'Секрет клієнта (необов\'язково)';

  @override
  String get ssoClientSecretHintUnset =>
      'Потрібен лише для конфіденційних клієнтів IdP';

  @override
  String get ssoClientSecretHintSet =>
      'Секрет уже збережено — залиште порожнім, щоб не змінювати';

  @override
  String get ssoPairingToggle =>
      'Дозволити ручне спарювання (коди запрошень і ключі спарювання)';

  @override
  String get ssoPairingToggleDescription =>
      'Вимкніть, щоб приєднання було лише через SSO — нові пристрої з’являються після входу через SSO; наявні продовжать працювати';

  @override
  String get ssoPairConfirmTitle => 'Під’єднатися до сервера?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Надійшли облікові дані для входу на $server, але вхід із цього застосунку не починали. Під’єднатися до цього сервера?';
  }

  @override
  String get ssoPairConfirmConnect => 'Під’єднатися';

  @override
  String get ssoPairConfirmCancel => 'Ігнорувати';

  @override
  String get forgeConnections => 'Хостинг коду';

  @override
  String get connect => 'Під’єднатися';

  @override
  String get disconnect => 'Від’єднатися';

  @override
  String get notConnected => 'Не під’єднано';

  @override
  String get checkingConnection => 'Перевірка з’єднання…';

  @override
  String forgeTokenTitle(String forge) {
    return 'Токен $forge';
  }

  @override
  String get settingsAudio => 'Аудіо';

  @override
  String get settingsAudioDescription =>
      'Мікрофон, диктування, виявлення нарад і вивід саундскейпу.';

  @override
  String get audioDevicesSection => 'Аудіопристрої';

  @override
  String get inputProfileSection => 'Профіль вхідного сигналу';

  @override
  String get inputProfileVoiceIsolation => 'Ізоляція голосу';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Ваш голос на передньому плані. Музика, відео та інші звуки навколо приглушуються перед тим, як диктування й наради перетворюються на текст.';

  @override
  String get inputProfileStudio => 'Студія';

  @override
  String get inputProfileStudioHint =>
      'Мікрофон без жодної обробки. Для тихої кімнати або мікрофона, який уже сам очищає свій звук.';

  @override
  String get inputProfileCustom => 'Власні';

  @override
  String get inputProfileCustomHint => 'Оберіть обробку самостійно.';

  @override
  String get inputProfileEchoCancellation => 'Придушення відлуння';

  @override
  String get inputProfileEchoCancellationHint =>
      'Прибирає з мікрофона те, що відтворює цей комп\'ютер, щоб відео чи дзвінок не записувалися як ваш голос.';

  @override
  String get inputProfileNoiseSuppression => 'Придушення шуму';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Приглушує звуки, які не є вашим голосом, перш ніж їх перетворити на текст.';

  @override
  String get voiceInputBehaviorSection => 'Диктування й наради';

  @override
  String get audioOutputDeviceTitle => 'Пристрій виводу';

  @override
  String get audioOutputDefaultHint =>
      'Увесь звук застосунку відтворюється через системний вивід за замовчуванням.';

  @override
  String get audioOutputGone =>
      'Вибраний пристрій виводу більше не під’єднано — доки не оберете інший, використовується системний за замовчуванням.';

  @override
  String get reviewHubIntroBody =>
      'Агенти аналізують diff, мапують зони змін і формують узгоджений вердикт.';

  @override
  String get reviewHubAlreadyRunning =>
      'Для цього pull request уже триває рев’ю';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Від попереднього рев’ю: $resolved вирішено · $added нових · $open ще відкрито';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Попереднє рев’ю на $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Надіслати $count зауважень агенту';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Надіслати $count вибраних агенту';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Прокоментувати $count вибраних';
  }

  @override
  String get webConnectStayConnected =>
      'Залишатися під’єднаним на цьому пристрої';

  @override
  String get webConnectStayConnectedDetail =>
      'Залишатися під’єднаним на цьому пристрої (ключ зберігається в цьому браузері)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Не вдалося створити робочий простір: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'закомічено $relative';
  }

  @override
  String get newConversation => 'Нова розмова';

  @override
  String get untitledConversation => 'Розмова без назви';

  @override
  String get conversationTitleOptionalHint =>
      'Необов’язково — залиште порожнім, і модель назв задасть назву автоматично';

  @override
  String get contentSynthesizerUnavailable =>
      'Агента Content synthesizer немає, або в нього немає робочого раннера';

  @override
  String get conversationTitleGenerate => 'Згенерувати';

  @override
  String get conversationTitleNoMessages =>
      'Спершу надішліть повідомлення. Назва створюється на його основі.';

  @override
  String get conversationTitleGenerateFailed =>
      'Не вдалося згенерувати назву. Спробуйте ще раз.';

  @override
  String get startThread => 'Почати гілку';

  @override
  String get deleteSpaceConfirm =>
      'Видалити цей простір? Усі повідомлення буде втрачено.';

  @override
  String threadTabTitle(String title) {
    return 'Гілка: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count відповіді',
      many: '$count відповідей',
      few: '$count відповіді',
      one: '$count відповідь',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Остання відповідь $time';
  }

  @override
  String get signInAgain => 'Увійти ще раз';

  @override
  String get forgeSignInBannerTitle =>
      'Хостинг коду не підключено в цьому робочому просторі';

  @override
  String get forgeSignInBannerBody =>
      'Термін дії входу минув або доступ відкликано, або цей робочий простір використовує власний GitHub App. Пул-реквести, рев\'ю та синхронізацію репозиторіїв призупинено, доки ви не ввійдете.';

  @override
  String get forgeSignInBannerAction => 'Увійти';

  @override
  String get ticketing => 'Тікетинг';

  @override
  String get ticketingProviderHelp =>
      'Де зберігаються ваші тікети. Локально залишає їх у Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (скоро)';
  }

  @override
  String get ticketProviderLocal => 'Локально';

  @override
  String get providerApps => 'Застосунки провайдера';

  @override
  String get providerAppsDescription =>
      'Застосунки, які цей сервер сам зареєстрував у кожного провайдера. Через них люди входять, і на них виконується фонова робота — вебхуки, опитування та синхронізація, — але ніколи не на чийомусь особистому вході.';

  @override
  String get providerAppId => 'ID застосунку';

  @override
  String get providerPrivateKey => 'Приватний ключ';

  @override
  String get providerClientId => 'ID клієнта';

  @override
  String get providerClientSecret => 'Секрет клієнта';

  @override
  String get providerCallbackUrl => 'URL зворотного виклику';

  @override
  String get providerAppFullyConfigured =>
      'Сервер може діяти від свого імені, і люди можуть входити.';

  @override
  String get providerAppServerOnly =>
      'Сервер може діяти від свого імені. Додайте ID клієнта та секрет, щоб люди могли входити.';

  @override
  String get providerAppSignInOnly =>
      'Люди можуть входити. Фонова робота переходить на їхні облікові дані.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Облікові дані працюють. Установлено на: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Не вдалося відкрити браузер. Скопіюйте посилання й завершіть вхід самостійно.';

  @override
  String get contextUsage => 'Використання контексту';

  @override
  String get contextUsageFull => 'повний';

  @override
  String get contextUsageTokens => 'токени';

  @override
  String get contextSeeMore => 'Показати більше';

  @override
  String get contextSegmentSystemPrompt => 'Системний промпт';

  @override
  String get contextSegmentRules => 'Правила';

  @override
  String get contextSegmentSkills => 'Навички';

  @override
  String get contextSegmentToolDefinitions => 'Визначення інструментів';

  @override
  String get contextSegmentMcpTools => 'MCP і динамічні інструменти';

  @override
  String get contextSegmentDeferredTools =>
      'Інструменти, що завантажуються за потреби';

  @override
  String get contextSegmentSubagents => 'Дочірні розмови';

  @override
  String get contextSegmentMemory => 'Пам\'ять';

  @override
  String get contextSegmentConversation => 'Розмова';

  @override
  String get contextSegmentRunner =>
      'Промпт виконавця, інструменти та робота ходу';

  @override
  String get contextUsageMeasured => 'За даними останнього виклику моделі';

  @override
  String get contextUsageEstimated =>
      'Оцінка, доки запуск не повідомить використання';

  @override
  String get contextExplorerTitle => 'Контекст';

  @override
  String get contextExplorerEverything => 'Усе';

  @override
  String get contextExplorerSelectPart =>
      'Виберіть частину, щоб переглянути її вміст';

  @override
  String get contextExplorerUnavailable => 'Розбивка контексту недоступна';

  @override
  String get contextRetry => 'Повторити';

  @override
  String get settingsFieldOptional => 'Необов\'язково';

  @override
  String get settingsFilterHint => 'Фільтрувати цей список';

  @override
  String get settingsValueNotAvailable => 'Ще недоступно';

  @override
  String get settingsNoEntriesYet => 'Тут ще нічого немає';

  @override
  String get settingsChangedBadge => 'Змінено';

  @override
  String get ssoConnectionCardDescription =>
      'Виберіть, як люди входять на цей сервер, а потім увімкніть це з\'єднання.';

  @override
  String get ssoUseSamlForSignIn => 'Використовувати SAML для входу';

  @override
  String get ssoUseOidcForSignIn => 'Використовувати OpenID Connect для входу';

  @override
  String get ssoSaveConnection => 'Зберегти з\'єднання';

  @override
  String get ssoStateLive => 'Працює';

  @override
  String get ssoStateConfiguredOff => 'Налаштовано, вимкнено';

  @override
  String get ssoStateOnIncomplete => 'Увімкнено, неповне';

  @override
  String get ssoStateActive => 'Активно';

  @override
  String get ssoStateAllowed => 'Дозволено';

  @override
  String get ssoStateNoToken => 'Немає токена';

  @override
  String get ssoSummaryDirectorySync => 'Синхронізація каталогу';

  @override
  String get ssoSummaryManualPairing => 'Ручне парування';

  @override
  String get ssoNoMethodLiveNote =>
      'Жоден спосіб входу не працює. Нові пристрої приєднуються за запрошенням або ключем парування, поки ви не налаштуєте з\'єднання й не ввімкнете його.';

  @override
  String get ssoMethodSamlBlurb =>
      'Для постачальників ідентичності, які підтримують SAML 2.0, наприклад Okta, Entra ID або Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Для постачальників ідентичності, які підтримують OpenID Connect. Зазвичай простіший у налаштуванні з двох.';

  @override
  String get ssoGroupIdentityProvider => 'Постачальник ідентичності';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Звідки надходять твердження і як цей сервер їх перевіряє.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Якому видавцю довіряє цей сервер і від імені якого клієнта він автентифікується.';

  @override
  String get ssoSpEntityIdShortLabel => 'Entity ID SP';

  @override
  String get ssoSpEntityIdDescription =>
      'Залиште порожнім, щоб вивести з URL сервера.';

  @override
  String get ssoIssuerDescription =>
      'Базовий URL, з якого надається discovery-документ провайдера.';

  @override
  String get ssoSecretStored => 'Збережено';

  @override
  String get ssoGroupHandoff => 'Що потрібно вашому провайдеру ідентифікації';

  @override
  String get ssoGroupHandoffDescription =>
      'Вставте їх у застосунок, який ви створили в провайдері.';

  @override
  String get ssoOriginUnknownTitle => 'Цей сервер не знає свій публічний URL';

  @override
  String get ssoOriginUnknownBody =>
      'URL входу та callback будуються з нього, тож провайдер не зможе достукатися до цього сервера, доки його не задано. Додайте публічний URL або увімкніть тунель у Server → Connection.';

  @override
  String get ssoAcsUrlLabel => 'URL служби споживача тверджень (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'Куди провайдер надсилає підписане твердження.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Entity ID постачальника послуг';

  @override
  String get ssoMetadataUrlLabel => 'URL метаданих SP';

  @override
  String get ssoMetadataUrlDescription =>
      'Провайдери, які імпортують метадані, можуть завантажити їх звідси.';

  @override
  String get ssoRedirectUriLabel => 'Redirect URI';

  @override
  String get ssoRedirectUriDescription =>
      'Додайте це до дозволених redirect URI в застосунку провайдера.';

  @override
  String get ssoSignInUrlLabel => 'URL входу';

  @override
  String get ssoSignInUrlDescription =>
      'Надсилайте людей сюди, щоб почати вхід через SSO.';

  @override
  String get ssoGroupAttributeMapping => 'Зіставлення атрибутів';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'У якому клеймі передається кожне поле. Залиште типові значення, якщо провайдер їх не перейменовує.';

  @override
  String get ssoGroupAccess => 'Доступ і ролі';

  @override
  String get ssoGroupAccessDescription =>
      'Що дозволено робити тому, хто успішно ввійшов.';

  @override
  String get ssoDefaultRoleShortLabel => 'Типова роль';

  @override
  String get ssoDefaultRoleDescription =>
      'Призначається всім, чиї групи не збігаються з жодним зіставленням нижче.';

  @override
  String get ssoRoleMapShortLabel => 'Зіставлення груп з ролями';

  @override
  String get ssoRoleMapDescription =>
      'Перемагає перша відповідна група. Owner так призначити не можна.';

  @override
  String get ssoRoleMapGroupHint => 'Назва групи від провайдера';

  @override
  String get ssoRoleMapAdd => 'Додати зіставлення';

  @override
  String get ssoRoleMapEmpty =>
      'Немає зіставлень — усім призначається типова роль.';

  @override
  String get ssoClockSkewShortLabel => 'Розсинхронізація';

  @override
  String get ssoClockSkewDescription =>
      'Секунди допуску для часових міток тверджень. 90 підходить більшості провайдерів.';

  @override
  String get ssoScimGenerate => 'Згенерувати токен';

  @override
  String get ssoScimTokenOnceBody =>
      'Скопійовано в буфер обміну. Показується лише раз і відновити його не можна, тож вставте в провайдера зараз.';

  @override
  String get ssoPairingCardTitle => 'Парування вручну';

  @override
  String get ssoPairingCardDescription =>
      'Інший спосіб потрапити на цей сервер: коди запрошень і ключі парування — для пристроїв, які не проходять через SSO.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count з $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Не підключено жодного провайдера, тож вбудованому середовищу виконання агентів немає на чому працювати. Додайте API-ключ або увійдіть у провайдера нижче.';

  @override
  String get providersFilterHint => 'Фільтрувати провайдерів';

  @override
  String get providersNoneMatch => 'Нічого не відповідає цьому фільтру';

  @override
  String get providerDeniedHereTitle => 'Заборонено в цьому робочому просторі';

  @override
  String get providerDeniedHereBody =>
      'Агенти тут не можуть використовувати цей провайдер, хоч він і підключений. Інших робочих просторів це не стосується.';

  @override
  String get providerNeedsSignIn =>
      'Увійдіть, щоб користуватися цим провайдером';

  @override
  String get providerNeedsApiKey =>
      'Додайте API-ключ, щоб користуватися цим провайдером';

  @override
  String get providerApiKeyLabel => 'API-ключ';

  @override
  String get providerGenerationDefaults => 'Типові параметри провайдера';

  @override
  String get providerNoModelsYet =>
      'Моделей ще не отримано. Підключіть провайдера, потім синхронізуйте.';

  @override
  String get providerModelsFilterHint => 'Фільтрувати моделі';

  @override
  String get adaptersNoneReadyNote =>
      'Жодного з CLI раннерів з каталогу не знайдено на цій машині. Встановіть один, потім оновіть.';

  @override
  String get adaptersFilterHint => 'Фільтрувати раннери';

  @override
  String get adaptersLaunchGroup => 'Запуск';

  @override
  String get adaptersLaunchGroupDescription =>
      'Що отримує цей раннер, коли агент його запускає. Можете задати це ще до встановлення CLI.';

  @override
  String get adaptersEnvNone => 'Не задано';

  @override
  String adaptersEnvCount(int count) {
    return '$count set';
  }

  @override
  String get adapterArgumentsDescription =>
      'Додається до командного рядка раннера при кожному запуску.';

  @override
  String get settingsStateFailed => 'Помилка';

  @override
  String get providerAppsGroupServer => 'Роль сервера';

  @override
  String get providerAppsGroupServerDescription =>
      'Використовується робочими просторами, які слідують застосункам входу цього сервера. Робочий простір із власними застосунками налаштовує свій App у розділі Робочий простір → Інтеграції.';

  @override
  String get providerAppsGroupPrConversations => 'Розмови в pull request';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Як розробники можуть спілкуватися з цим сервером на GitHub у робочих просторах, які слідують за ним. Робочий простір із власними застосунками має власного бота в розділі Робочий простір → Інтеграції. Працює без webhook і публічної URL-адреси; сервер сам опитує.';

  @override
  String get providerAppBotLogin => 'Логін бота';

  @override
  String get providerAppBotLoginEmpty =>
      'Перевірте з’єднання, щоб визначити логін бота.';

  @override
  String get providerAppAskOnGitHub => 'Запити на GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Згадайте логін бота вище в коментарі до pull request — суфікс [bot] необов’язковий — щоб запросити рев’ю чи поставити запитання, відповісти в його гілках рев’ю або додати мітку `ai-review`, щоб запросити рев’ю.';

  @override
  String get providerAppsGroupSignIn => 'Вхід користувачів';

  @override
  String get providerAppsGroupSignInDescription =>
      'Дозволяє кожному учаснику підключити свій обліковий запис і отримати власні облікові дані.';

  @override
  String get providerAppCapActsAsServer => 'Діє як сервер';

  @override
  String get providerAppCapSignsIn => 'Авторизує користувачів';

  @override
  String get portLabel => 'Порт';

  @override
  String get mcpBridgedToolsLabel => 'Інструменти';

  @override
  String get guardrailFamilyFiles => 'Файли';

  @override
  String get guardrailFamilyGit => 'Git і pull request';

  @override
  String get guardrailFamilyMachine => 'Машина й мережа';

  @override
  String get guardrailFamilyControl => 'Секрети й робочий простір';

  @override
  String get guardrailScopeFieldLabel => 'Правила редагування для';

  @override
  String get guardrailScopeFieldDescription =>
      'Вужча область має пріоритет над ширшою. Правила, задані тут, діють поверх успадкованих.';

  @override
  String get guardrailClearAllHere => 'Очистити все';

  @override
  String get guardrailFamilyCommands => 'Команди';

  @override
  String get guardrailStandingApproval => 'Схвалення на час';

  @override
  String guardrailEntryAllow(String what) {
    return 'Дозволено: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Спочатку запитувати: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Заборонено: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'гілки $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'шляхи $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'хости $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'команди $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'інструменти $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'команди, що починаються з $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'не більше $count одночасно';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'не більше $amount центів';
  }

  @override
  String get guardrailCoversEverything => 'кожна дія такого типу';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'від $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'до $time';
  }

  @override
  String get guardrailEntryNoEnd => 'до відкликання';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Відкликати: $entry';
  }

  @override
  String get guardrailRevokeFailed =>
      'Не вдалося відкликати. Спробуйте ще раз.';

  @override
  String get guardrailEntryInactive => 'не діє, поки стоїть «Заборонити»';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дозволено у $count випадках з наведених нижче',
      many: 'Дозволено у $count випадках з наведених нижче',
      few: 'Дозволено у $count випадках з наведених нижче',
      one: 'Дозволено у $count випадку з наведених нижче',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count схвалень на час, наданих на весь робочий простір, також діють тут.',
      many:
          '$count схвалень на час, наданих на весь робочий простір, також діють тут.',
      few:
          '$count схвалення на час, надані на весь робочий простір, також діють тут.',
      one:
          '$count схвалення на час, надане на весь робочий простір, також діє тут.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count схвалень на час задано для окремих просторів або агентів. Оберіть «Простір» або «Агент» вище, щоб їх побачити.',
      many:
          '$count схвалень на час задано для окремих просторів або агентів. Оберіть «Простір» або «Агент» вище, щоб їх побачити.',
      few:
          '$count схвалення на час задано для окремих просторів або агентів. Оберіть «Простір» або «Агент» вище, щоб їх побачити.',
      one:
          '$count схвалення на час задано для окремого простору або агента. Оберіть «Простір» або «Агент» вище, щоб його побачити.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Пісочниця';

  @override
  String get sandboxingCardDescription =>
      'Чи робота агента виконується ізольовано від цього хоста, і до чого ізольований агент усе ще має доступ.';

  @override
  String get sandboxBackendNoneActive => 'Хост, без ізоляції';

  @override
  String get sandboxSummaryHost => 'Хост';

  @override
  String get sandboxGroupIsolation => 'Ізоляція';

  @override
  String get sandboxGroupIsolationDescription =>
      'Де насправді виконуються процеси агента й запис файлів.';

  @override
  String get sandboxGroupAgentActions => 'Що дозволено агентам';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Чи дозволяти надсилання на віддалений репозиторій, відкриття pull request і доступ до мережі, питати спершу чи забороняти, задається в дозволах агента.';

  @override
  String get sandboxBackendFieldDescription =>
      'Автоматично обирає найсильніший варіант, який підтримує цей хост. Зафіксуйте один, щоб він не змінювався сам.';

  @override
  String get sandboxSummaryInForce => 'Чинне';

  @override
  String get rigsInstallHintLabel => 'Як установити';

  @override
  String get rigsStarting => 'Запуск';

  @override
  String get rigsResidentMemory => 'Резидентна пам’ять';

  @override
  String get notInstalledLabel => 'Не встановлено';

  @override
  String ssoOtherKindUnsaved(String method) {
    return 'У $method є незбережені зміни';
  }

  @override
  String get collapseComment => 'Згорнути коментар';

  @override
  String get expandComment => 'Розгорнути коментар';

  @override
  String get suggestedChange => 'Запропонована зміна';

  @override
  String get emptyComment => 'Порожній коментар';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count відповідей',
      many: '$count відповідей',
      few: '$count відповіді',
      one: '1 відповідь',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нерозв’язаних розмов',
      many: '$count нерозв’язаних розмов',
      few: '$count нерозв’язані розмови',
      one: '$count нерозв’язана розмова',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Очікує рев’ю';

  @override
  String failedToResolveConversation(String error) {
    return 'Не вдалося оновити розмову: $error';
  }

  @override
  String get addSingleComment => 'Додати окремий коментар';

  @override
  String get addToReview => 'Додати до рев’ю';

  @override
  String get startAReview => 'Почати рев’ю';

  @override
  String get commentModeAgent => 'Агент';

  @override
  String get commentModeComment => 'Коментар';

  @override
  String get commentModeReview => 'Рев’ю';

  @override
  String get commentDestination => 'Куди надіслати коментар';

  @override
  String get commentHintAgent => 'Надіслати агенту…';

  @override
  String get commentHintReview => 'Додати до рев’ю…';

  @override
  String get reviewNeedsABody =>
      'Спочатку напишіть підсумок або поставте в чергу вбудований коментар';

  @override
  String get reviewSubmitted => 'Рев’ю надіслано';

  @override
  String get finishYourReview => 'Завершити рев’ю';

  @override
  String get commentVerdict => 'Коментар';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коментарів у черзі',
      many: '$count коментарів у черзі',
      few: '$count коментарі в черзі',
      one: '1 коментар у черзі',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'і ще $count';
  }

  @override
  String get queuedCommentHint =>
      'Цей коментар буде надіслано, коли ви надішлете рев’ю.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Рядки $start–$end';
  }

  @override
  String get claudeAccountsTitle => 'Облікові записи Claude Code';

  @override
  String get claudeAccountsDescription =>
      'Кожен обліковий запис — окремий вхід у Claude Code. Запуски використовують облікові записи, приєднані нижче, у цьому порядку.';

  @override
  String get claudeAccountsEmpty => 'Облікових записів ще немає';

  @override
  String get claudeAccountAdd => 'Додати обліковий запис';

  @override
  String get claudeAccountSignIn => 'Увійти';

  @override
  String get claudeAccountSignInAgain => 'Увійти знову';

  @override
  String get claudeAccountSignInHint =>
      'Виконайте це в терміналі на сервері. Відкриється браузер, щоб завершити вхід, а облікові дані запишуться в каталог цього облікового запису.';

  @override
  String get claudeAccountSignedOut => 'Вихід виконано';

  @override
  String get claudeAccountExpired => 'Сеанс входу закінчився';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Сеанс входу закінчився $when. Увійдіть знову, щоб користуватися цим обліковим записом.';
  }

  @override
  String get claudeAccountMakeDefault => 'Зробити типовим';

  @override
  String get claudeAccountDefault => 'Типовий';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Вилучити $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Обліковий запис буде виведено із системи, а його каталог на сервері — видалено. Сам вхід не зміниться.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Не вдалося перевірити цей обліковий запис: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return 'Використано $percent%';
  }

  @override
  String get accountPoolStrategy => 'Ротація';

  @override
  String get accountPoolPinned => 'Закріплений';

  @override
  String get accountPoolRoundRobin => 'По колу';

  @override
  String get accountPoolSerial => 'По одному';

  @override
  String get accountPoolPinnedHint =>
      'Завжди починати з першого облікового запису. Інші лишаються запасними, якщо він не спрацює.';

  @override
  String get accountPoolRoundRobinHint =>
      'Розподіляти запуски між обліковими записами, переходячи до наступного на кожному відправленні.';

  @override
  String get accountPoolSerialHint =>
      'Вичерпати перший обліковий запис, перш ніж переходити до наступного.';

  @override
  String get accountPoolMoveUp => 'Перемістити вгору';

  @override
  String get accountPoolMoveDown => 'Перемістити вниз';

  @override
  String get accountPoolUsingAll =>
      'Нічого ще не приєднано — використовуються всі облікові записи, у цьому порядку.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'квота вичерпана до $when';
  }

  @override
  String get accountPoolSignedOut => 'вихід виконано';

  @override
  String get accountPoolExpired => 'сеанс входу закінчився';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Не вдалося завантажити ротацію: $error';
  }

  @override
  String get providerSignedInAccount => 'обліковий запис із входом';

  @override
  String failedToPostReply(String error) {
    return 'Не вдалося опублікувати відповідь: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Не вдалося опублікувати коментар: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Рядок $line';
  }

  @override
  String get viewInDiff => 'Переглянути в diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Попередній обліковий запис';

  @override
  String get subscriptionUsageNextAccount => 'Наступний обліковий запис';

  @override
  String inReplyTo(String path) {
    return 'У відповідь на $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Для цього облікового запису немає даних про використання.';

  @override
  String get subscriptionUsageCredits => 'Кредити';

  @override
  String get subscriptionUsageBalance => 'Баланс';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return 'Залишилось $amount';
  }

  @override
  String get reviewHubStaticRule => 'Статичне правило';

  @override
  String get reviewHubStarted => 'Рев\'ю розпочато';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Знайдено детермінованим правилом ($rule) у рядку, який додає цей pull request, — не агентом-рев\'юером.';
  }

  @override
  String get prReviewArtifactTab => 'Рев\'ю PR';

  @override
  String get prReviewRunning => 'Триває рев\'ю цього pull request…';

  @override
  String get prReviewStarting => 'Запуск рев\'ю…';

  @override
  String get prReviewStartingBody =>
      'Готується робоче дерево цього pull request. Рев\'юери запустяться, щойно воно буде готове.';

  @override
  String get prReviewFailed => 'Рев\'ю не вдалося.';

  @override
  String get prReviewRerunning => 'Повторне рев\'ю…';

  @override
  String get prReviewNoOpenFindings => 'Немає відкритих зауважень';

  @override
  String prReviewOpenFindings(int count) {
    return '$count open findings';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used з $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Posted $posted comment(s) as the bot. $skipped skipped (no file anchor), $failed failed.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count finding(s) target code this pull request does not change ($files). GitHub only accepts inline comments on the diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Ще немає знахідок';

  @override
  String get reviewNoFindingsHint =>
      'Знахідки з’являються тут, коли агенти їх публікують.';

  @override
  String reviewShowDismissed(int count) {
    return 'Показати $count відхилених';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Сховати $count відхилених';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Виявлено $count розбіжностей рецензентів',
      many: 'Виявлено $count розбіжностей рецензентів',
      few: 'Виявлено $count розбіжності рецензентів',
      one: 'Виявлено 1 розбіжність рецензента',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Тип';

  @override
  String get reviewFilterStatus => 'Статус';

  @override
  String get reviewKindBug => 'Помилка';

  @override
  String get reviewKindSuggestion => 'Пропозиція';

  @override
  String get reviewKindRecommendation => 'Рекомендація';

  @override
  String get reviewKindQuestion => 'Запитання';

  @override
  String get reviewKindTicket => 'Тікет';

  @override
  String get spaceAllPrsMerged =>
      'Усі запити на злиття в цьому просторі об’єднано. Архівувати цей простір?';

  @override
  String get spaceKeepAfterMerge => 'Ні, залишити цей простір';

  @override
  String get spaceKeepAfterMergeHint =>
      'Вас більше не запитуватимуть про цей простір.';

  @override
  String get archiveSpace => 'Архівувати простір';

  @override
  String get archivedSpaces => 'Архівовані простори';

  @override
  String get archivedSpacesEmpty => 'Немає архівованих просторів';

  @override
  String get restoreSpace => 'Відновити';

  @override
  String get archivedConversations => 'Архівовані розмови';

  @override
  String get archivedConversationsEmpty => 'Немає архівованих розмов';

  @override
  String get restoreConversation => 'Відновити';

  @override
  String archivedWhen(String time) {
    return 'Архівовано $time';
  }

  @override
  String get deleteSpacePermanently => 'Видалити остаточно';

  @override
  String get renameSpace => 'Перейменувати простір';

  @override
  String get renameConversation => 'Перейменувати розмову';

  @override
  String get spaceActions => 'Дії з простором';

  @override
  String get editSpaceRepos => 'Редагувати репозиторії';

  @override
  String get editSpaceReposTitle => 'Репозиторії простору';

  @override
  String get editSpaceReposWarning =>
      'Додавання репозиторію вивантажує його в цей простір; вилучення видаляє його теку.';

  @override
  String get newSkill => 'Нова навичка';

  @override
  String get newItemAction => 'Новий';

  @override
  String get zoomIn => 'Збільшити';

  @override
  String get zoomOut => 'Зменшити';

  @override
  String get resetZoom => 'Скинути масштаб';

  @override
  String get imageHostedOnGitHub => 'Зображення на GitHub';

  @override
  String get imageOpenExternally => 'Зображення · відкрити зовні';

  @override
  String get memoryScopeAll => 'Усі області';

  @override
  String get memoryScopeWorkspace => 'На весь робочий простір';

  @override
  String get memoryScopeFilterLabel => 'Фільтр за областю';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Обмежено репозиторієм $repo';
  }

  @override
  String get toolScreenshot => 'Знімок екрана від агента';

  @override
  String get toolImageUnavailable => 'Зображення недоступне';

  @override
  String toolImagesUnavailable(int count) {
    return '$count зображень недоступно';
  }

  @override
  String get shakeUnavailable => 'Струшування недоступне на цьому сервері';

  @override
  String get shakeNothing => 'Немає що витрусити — недавні ходи захищено';

  @override
  String shakeDone(int tokens) {
    return 'Звільнено близько $tokens токенів';
  }

  @override
  String get compactionDivider => 'Стиснуто';

  @override
  String compactionDividerCount(int count) {
    return 'Стиснуто · згорнуто $count повідомлень';
  }

  @override
  String get composerDropToAttach => 'Відпустіть, щоб прикріпити';

  @override
  String get composerAttachmentUploading => 'Завантаження…';

  @override
  String get composerAttachmentReady => 'Готово';

  @override
  String get composerAttachmentUploadFailed => 'Не вдалося завантажити';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Розмір файлу перевищує обмеження $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'Не вдалося прочитати цей файл';

  @override
  String get composerAttachmentWaitForUploads =>
      'Зачекайте, доки вкладення завантажаться';

  @override
  String get composerAttachmentResolveFailures =>
      'Перед надсиланням повторіть завантаження вкладень із помилкою або видаліть їх';

  @override
  String get attachmentUnavailable => 'Вкладення недоступне';

  @override
  String get attachmentUnavailableDetail =>
      'Це вкладення більше не зберігається в пам’яті. Прикріпіть його знову, щоб переглянути.';

  @override
  String get attachmentPreviewFailed => 'Не вдалося відкрити цей файл';

  @override
  String get attachmentPreviewUnsupported =>
      'Немає попереднього перегляду для цього типу файлу';

  @override
  String get attachmentTooLargeToPreview =>
      'Завеликий для попереднього перегляду';

  @override
  String get attachmentOpenExternally => 'Відкрити в типовій програмі';

  @override
  String get asideEmpty => 'Ще немає з чого почати';

  @override
  String get asideFailed => 'Не вдалося отримати відповідь';

  @override
  String get handoffTitle => 'Передача';

  @override
  String get asideTitle => 'Побічне питання';

  @override
  String get attachFilesOrDrop => 'Прикріпіть файли — або перетягніть сюди';

  @override
  String composerExpand(String shortcut) {
    return 'Розгорнути редактор ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Згорнути редактор ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Уточніть ціль';

  @override
  String get guidedGoalIntro =>
      'Агенту без нагляду потрібно точно знати, коли роботу завершено. Спершу кілька запитань.';

  @override
  String get guidedGoalAnswerHint => 'Ваша відповідь';

  @override
  String get guidedGoalNext => 'Далі';

  @override
  String get guidedGoalStart => 'Запустити ціль';

  @override
  String get guidedGoalSkip => 'Пропустити і запустити як є';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Ще не вказано: $items';
  }

  @override
  String get conversationTreeTitle => 'Дерево розмови';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гілки',
      many: '$count гілок',
      few: '$count гілки',
      one: '$count гілка',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Продовжити звідси';

  @override
  String get conversationTreeFork => 'Відгалузити в нову розмову';

  @override
  String get conversationTreeCurrent => 'На цій гілці';

  @override
  String get conversationTreeEmpty => 'Поки нічого немає';

  @override
  String get conversationTreeForked => 'Відгалужено в нову розмову';

  @override
  String get conversationTreeSwitched => 'Продовжуємо з того повідомлення';

  @override
  String exportSaved(String path) {
    return 'Збережено в $path';
  }

  @override
  String get exportFailed => 'Не вдалося записати експорт';

  @override
  String get dumpCopied => 'Транскрипт скопійовано в буфер обміну';

  @override
  String get messageQueueHint =>
      'Продовжуйте вводити, щоб поставити подальші зміни в чергу';

  @override
  String get steerNow => 'Скоригувати';

  @override
  String get steerForce => 'Зупинити й надіслати';

  @override
  String get steeringQueueLabel => 'Черга коригувальних повідомлень';

  @override
  String get steeringDeliverUnavailable =>
      'Зараз жоден запущений агент не може це прийняти — залишиться в черзі.';

  @override
  String get reorderSteeringCard => 'Змінити порядок повідомлення в черзі';

  @override
  String get editSteeringCard => 'Редагувати повідомлення в черзі';

  @override
  String get deleteSteeringCard => 'Видалити повідомлення в черзі';

  @override
  String get steeringBadge => 'Скориговано';

  @override
  String get settingsSandboxLabel => 'Пісочниця';

  @override
  String get sandboxExecGrantsTitle => 'Дозволи на виконання';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Програми, які агенти можуть запускати зі своєї робочої копії ваших репозиторіїв. Кожен запис ви схвалили, коли пісочниця запитала.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Рішень ще немає. Вас запитають, коли агент уперше потребуватиме запустити програму зі своєї робочої копії.';

  @override
  String get sandboxExecGrantRevoke => 'Скасувати';

  @override
  String get sandboxExecGrantAllowed => 'Дозволено';

  @override
  String get sandboxExecGrantBlocked => 'Заблоковано';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Скасувати це рішення?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Вас запитають знову, коли агент наступного разу потребуватиме запустити програму з цієї копії.';

  @override
  String get sandboxExecGrantsSearchHint => 'Пошук шляхів';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Немає дозволів, що відповідають запиту';

  @override
  String get demoBadgeLabel => 'Демо';

  @override
  String get demoFilePickerTitle => 'Файли демо';

  @override
  String get demoFilePickerBody =>
      'Демо імітує завантаження: виберіть будь-який файл — він прикріпиться до повідомлення, не торкаючись диска.';

  @override
  String get demoFilePickerAttach => 'Прикріпити';

  @override
  String get demoReadOnlySave => 'Лише читання в демо';

  @override
  String get demoBadgeTooltip =>
      'Ви в демо. Дані вигадані, а агенти працюють за сценарієм.';

  @override
  String get demoFirstRunTitle => 'Ви в живому демо';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Це справжня програма на справжньому коді — вигадані лише дані. Агенти показують справжні запуски зі сценарію, тож нічого не йде в модель і нічого не виконується на машині. Робочий простір лише ваш і зникне через $minutes хвилин.';
  }

  @override
  String get demoFirstRunDismiss => 'Зрозуміло';

  @override
  String get demoTourTitle => 'З чого почати';

  @override
  String get demoTourSubtitle =>
      'Чотири місця, що показують, що робить програма.';

  @override
  String get demoTourSkip => 'Пропустити';

  @override
  String get demoTourStarRepo => 'Поставити зірку на GitHub';

  @override
  String get demoTourOpen => 'Відкрити';

  @override
  String get demoTourSpacesTitle => 'Поговоріть з агентом';

  @override
  String get demoTourSpacesBody =>
      'Надішліть повідомлення в просторі й дивіться стрім запуску — міркування, виклики інструментів і вартість, як у справжньому запуску.';

  @override
  String get demoTourReviewTitle => 'Переглянути pull request';

  @override
  String get demoTourReviewBody =>
      'Відкрийте #412. Залиште коментар у коді або надішліть рев’ю — текст потрапить у тред і залишиться там.';

  @override
  String get demoTourTicketsTitle => 'Стежити за роботою';

  @override
  String get demoTourTicketsBody =>
      'Тікети, todo й плани прив’язані до тих самих розмов, які ведуть агенти.';

  @override
  String get demoTourInboxTitle => 'Бачити всю операцію';

  @override
  String get demoTourInboxBody =>
      'Усі сповіщення з кожного стовпа збираються в одну скриньку — рев’ю, тікети, запуски й зустрічі.';

  @override
  String get demoUnavailableTitle => 'У демо недоступно';

  @override
  String get demoUnavailableTerminal =>
      'Термінал запускає справжню оболонку на хості сервера. У демо немає жодної поверхні виконання — саме тому його безпечно відкривати публічно.';

  @override
  String get demoUnavailableRig =>
      'Enclosure — одноразова віртуальна машина, якою керує агент. Демо не запускає жодної: публічна кінцева точка, яка може стартувати VM, — це вже не демо.';

  @override
  String get demoUnavailableEditor =>
      'Редактор у браузері запускає процес code-server на реальній робочій копії. У демо немає ні того, ні того.';

  @override
  String get demoUnavailableFeeds =>
      'Демо читає справжні стрічки, але список підписок фіксований. Додавати чи вилучати тут не можна.';

  @override
  String get demoUnavailableForge =>
      'Демо не зберігає облікових даних і ніколи не звертається до GitHub, GitLab чи Linear. Його pull request — фікстури, а ваші коментарі до них зберігаються локально.';

  @override
  String get demoUnavailableModels =>
      'Демо не викликає жодної моделі. Запуски агентів — скриптове відтворення, тому вони нічого не коштують і не звертаються до провайдера.';

  @override
  String get demoUnavailableMcp =>
      'Поверхня інструментів MCP у демо не змонтована, тож зовнішній клієнт не може до неї під’єднатися.';

  @override
  String get demoUnavailableRepos =>
      'Демо не витягує код і не запускає git. Репозиторій, який ви бачите, — фікстура за pull request.';

  @override
  String get demoUnavailableSkills =>
      'Встановлення скіла завантажує й сканує код. Демо нічого не завантажує.';

  @override
  String get demoUnavailableSso =>
      'Єдиний вхід — це конфігурація сервера. Демо натомість входить як тимчасовий гість.';

  @override
  String get demoUnavailableAudio =>
      'Запис і диктування потребують захоплення звуку та моделі мовлення на хості. Демо не має ні того, ні того, тож зустрічі — це транскрипти без відтворення.';

  @override
  String get demoUnavailableServerAdmin =>
      'Це адміністрування сервера. Демо дає кожному відвідувачу власний одноразовий робочий простір і нічого більше.';

  @override
  String get demoUnavailablePipelines =>
      'Конвеєри тут не запускаються. Відвідувач, який може написати крок bash і запустити його — вручну або через тригер події — виконує код на цьому хості.';

  @override
  String get settingsBackupRestore => 'Резервні копії та відновлення';

  @override
  String get settingsBackupRestoreDescription =>
      'Знімки всіх баз даних на цьому сервері, а також експорт, імпорт і видалення для одного робочого простору.';

  @override
  String get backupSnapshotsLabel => 'Знімки інсталяції';

  @override
  String get backupSnapshotsExplainer =>
      'Знімок копіює кожну базу даних у папку з часовою міткою на хості сервера. Відновлення всієї інсталяції — це копіювання тієї папки назад, коли сервер зупинено; один робочий простір можна відновити звідси.';

  @override
  String get backupNowAction => 'Зробити знімок зараз';

  @override
  String backupSnapshotWritten(String path) {
    return 'Знімок записано в $path';
  }

  @override
  String get backupNoSnapshots =>
      'Знімків інсталяції ще немає. Створіть один зараз або використайте запланований конвеєр для копій робочого простору.';

  @override
  String get backupSnapshotComplete => 'Повний';

  @override
  String get backupDeleteSnapshotLabel => 'Видалити знімок';

  @override
  String get backupDeleteSnapshotDescription =>
      'Назавжди видалити цей знімок із сервера. Спочатку завантажте його, якщо хочете зберегти.';

  @override
  String get backupDeleteSnapshotAction => 'Видалити знімок';

  @override
  String get backupDeleteSnapshotTitle => 'Видалити цей знімок?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Видалити $name із сервера? Усі бази даних у цьому знімку буде втрачено. Це не можна скасувати.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Знімок $name видалено.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count робочого простору',
      many: '$count робочих просторів',
      few: '$count робочі простори',
      one: '1 робочий простір',
      zero: 'Немає робочих просторів',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count робочого простору не потрапило до знімка',
      many: '$count робочих просторів не потрапило до знімка',
      few: '$count робочі простори не потрапили до знімка',
      one: '1 робочий простір не потрапив до знімка',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Шлях на сервері';

  @override
  String get backupScheduledLabel => 'Резервні копії за розкладом';

  @override
  String get backupScheduledExplainer =>
      'Копії, які зберігає конвеєр резервного копіювання кожного робочого простору. Розклад і термін зберігання задаються в цьому конвеєрі.';

  @override
  String get backupScheduledNone => 'Резервних копій ще немає';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count резервної копії',
      many: '$count резервних копій',
      few: '$count резервні копії',
      one: '$count резервна копія',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Остання копія: $time';
  }

  @override
  String get backupListForbidden =>
      'Щоб бачити резервні копії цього робочого простору, потрібна роль адміністратора.';

  @override
  String get backupScheduledDeleteTitle => 'Видалити цю резервну копію?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Видалити із сервера копію $name від $date? Цю дію неможливо скасувати.';
  }

  @override
  String get backupScheduledDeleteDone => 'Резервну копію видалено.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Робочий простір видалено';

  @override
  String get backupRestoreAction => 'Відновити';

  @override
  String get backupRestoreTitle => 'Відновити робочий простір';

  @override
  String backupRestoreBody(String name) {
    return 'Це замінить усе в $name копією з цього знімка. Усе, що робочий простір зробив після знімка, буде втрачено, і це не можна скасувати.';
  }

  @override
  String backupRestoreDone(String name) {
    return 'Відновлено $name зі знімка.';
  }

  @override
  String get backupWorkspaceUnknown => 'Більше немає на цьому сервері';

  @override
  String get backupWorkspaceDataLabel => 'Дані робочого простору';

  @override
  String get backupWorkspaceDataExplainer =>
      'Один робочий простір — один файл бази даних, тож експорт копіює цей файл, а не вивантажує таблиці по одній. Імпорт замінює все в цільовому робочому просторі вказаним файлом.';

  @override
  String get backupExportAction => 'Експортувати';

  @override
  String backupExportDone(String path) {
    return 'Експортовано в $path';
  }

  @override
  String get backupExportedFileLabel => 'Експортований файл на сервері';

  @override
  String get backupImportAction => 'Імпортувати';

  @override
  String backupImportTitle(String name) {
    return 'Імпортувати в $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Це замінить усе в $name вмістом файлу. Усе, що зараз є в цьому робочому просторі, буде втрачено, і це не можна скасувати.';
  }

  @override
  String get backupImportSourceLabel => 'Файл бази даних робочого простору';

  @override
  String get backupImportSourceDescription =>
      'Файл .db, який сервер може прочитати. Шляхи вказують на хост сервера, а не на цей пристрій.';

  @override
  String backupImportDone(String name) {
    return 'Імпортовано в $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name зникне з усіх списків і пошуку. Файл бази даних залишиться на диску, резервні копії й далі його включатимуть, і місце саме не звільниться.';
  }

  @override
  String get backupExportDescription =>
      'Записати копію на сервер або завантажити на цей пристрій.';

  @override
  String get backupExportOnServerAction => 'Зберегти на сервері';

  @override
  String get backupDownloadAction => 'Завантажити';

  @override
  String backupDownloadSaved(String path) {
    return 'Збережено в $path';
  }

  @override
  String get backupDownloadInBrowser => 'Браузер завантажує файл.';

  @override
  String get backupRestoreFromDeviceLabel => 'Відновити з цього пристрою';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Виберіть тут файл бази даних робочого простору, і Control Center завантажить його на сервер. Це варіант, коли сервер — не ця машина.';

  @override
  String get backupUploadAction => 'Вибрати файл і вивантажити';

  @override
  String get backupTransferUnavailable =>
      'Передавання файлів для цього з’єднання ще не налаштовано. Підключіться до сервера знову, щоб завантажити або вивантажити резервну копію.';

  @override
  String get backupTransferForbidden =>
      'Сервер відмовив. Щоб завантажити робочий простір, потрібна роль адміністратора робочого простору. Щоб відновити, потрібен власник сервера, який також має бути власником цього робочого простору. Для повного знімка потрібен власник сервера.';

  @override
  String get backupTransferUnsupported =>
      'На цьому сервері немає поверхні резервного копіювання.';

  @override
  String get backupTransferTooLarge => 'Файл більший, ніж приймає сервер.';

  @override
  String get credentialGateWaitingTitle => 'Очікування облікових даних';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider не має облікових даних';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code вийшов із системи';

  @override
  String get credentialGateExpiredTitle => 'Термін входу в Claude Code минув';

  @override
  String get credentialGatePlanSpentTitle =>
      'Ліміт плану Claude Code вичерпано';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent очікує продовження.';
  }

  @override
  String get credentialGateWaitingRun => 'Запуск очікує продовження.';

  @override
  String get credentialGateWatching =>
      'Стежимо за виправленням — запуск продовжується сам.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Звільниться о $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Запуск здається о $time';
  }

  @override
  String get credentialGateCheckAgain => 'Перевірити знову';

  @override
  String get credentialGateCancelRun => 'Скасувати запуск';

  @override
  String get credentialGateAccountsTried => 'Спробовані облікові записи';

  @override
  String get credentialGateClaudeSignInHint =>
      'Увійдіть у Налаштування → Адаптери → Claude Code або виконайте команду login у терміналі. Запуск підхопить це сам.';

  @override
  String get credentialGateOpenSettings => 'Відкрити налаштування';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Прив\'язані облікові записи Claude Code видалено';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Прив\'яжіть інший обліковий запис у налаштуваннях облікових записів цього агента або робочого простору чи очистіть список, щоб використовувати типовий. Запуск продовжиться сам.';

  @override
  String get accountPoolAllRemoved =>
      'Усі облікові записи з цього списку видалено з сервера. Прив\'яжіть інший або очистіть список.';

  @override
  String get accountPoolClear => 'Очистити список';

  @override
  String get noModelsMatchSearch => 'Жодна модель не відповідає пошуку';

  @override
  String profileTeamMembers(int count) {
    return 'Учасників: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'У цьому робочому просторі немає запитів на злиття від $team';
  }

  @override
  String get profilePrStateFilterLabel =>
      'Фільтрувати запити на злиття за станом';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Спробуйте іншу назву або номер запиту на злиття';

  @override
  String get rigNetworkUnrestricted => 'Мережа без обмежень';

  @override
  String get rigNetworkAllowAllHosts => 'Дозволити всі вузли';

  @override
  String get rigBrowserPermissionsTitle => 'Дозволи сайту';

  @override
  String get rigBrowserPermissionsTooltip => 'Дозволи сайту та мережа';

  @override
  String get rigBrowserPermissionEmpty => 'Жоден сайт ще не запитував дозвіл';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin хоче використати $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Заблокувати';

  @override
  String get rigBrowserPermissionCamera => 'Камера';

  @override
  String get rigBrowserPermissionMicrophone => 'Мікрофон';

  @override
  String get rigBrowserPermissionNotifications => 'Сповіщення';

  @override
  String get rigBrowserPermissionGeolocation => 'Розташування';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Постійне сховище';

  @override
  String get rigBrowserPermissionClipboard => 'Буфер обміну';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Захоплення екрана';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Дозволити всі мережеві вузли?';

  @override
  String get rigNetworkBypassBody =>
      'Ізольоване середовище буде перезапущено, а незакомічену роботу всередині нього буде видалено. Після цього гостьова система зможе звертатися до будь-яких мережевих вузлів, доки її не закриють.';

  @override
  String get rigNetworkRestartUnrestricted => 'Перезапустити без обмежень';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Це ізольоване середовище може звертатися до будь-яких мережевих вузлів. Закрийте його й відкрийте нове, щоб відновити стандартні обмеження.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Цей емулятор Android уже сам керує своєю мережею, тому Control Center не може застосувати список дозволених вузлів. Перезапуск не потрібен.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Вставити буфер обміну в це середовище?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center прочитає буфер обміну вашого пристрою та надішле його вміст у середовище. Вміст буфера обміну може містити паролі або інші секретні дані.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Скопіювати буфер обміну з цього середовища?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center прочитає буфер обміну середовища та замінить буфер обміну вашого пристрою його вмістом. Ставтеся до вмісту із середовища як до ненадійного.';

  @override
  String get rigClipboardAllowTenMinutes => 'Дозволити на 10 хвилин';

  @override
  String get rigClipboardAlwaysAllow => 'Завжди дозволяти';

  @override
  String get rigClipboardSettingsTitle => 'Доступ до буфера обміну';

  @override
  String get rigClipboardSettingsHint =>
      'Виберіть, які передавання буфера обміну можуть виконуватися без запиту. Тимчасові дозволи спливають через 10 хвилин.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Завжди дозволяти вставлення в середовища';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Надсилати буфер обміну цього пристрою в будь-яке середовище без запиту.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Завжди дозволяти копіювання із середовищ';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Розміщувати вміст буфера обміну з будь-якого середовища на цьому пристрої без запиту.';

  @override
  String get profileOverlayHint =>
      'Ці поля — ви в цьому просторі. Порожні поля успадковують ім\'я й пошту облікового запису. Зміна простору змінює цей шар.';

  @override
  String get stackStartNextPart => 'Почати наступну частину';

  @override
  String get stackPartNameTitle => 'Назва частини';

  @override
  String get stackPartNameHint => 'напр. міграція';

  @override
  String get stackPublish => 'Опублікувати стек';

  @override
  String get stackSwitchDirty =>
      'Зафіксуйте або скасуйте зміни перед перемиканням частин';

  @override
  String get stackCutFailed => 'Не вдалося почати наступну частину';

  @override
  String get stackPublishFailed => 'Не вдалося опублікувати стек';

  @override
  String get stackPublished => 'Стек опубліковано як чернетки';

  @override
  String get stackSection => 'Стек';

  @override
  String get mergeConflictsButton => 'Конфлікти';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлу конфліктують з $base',
      many: '$count файлів конфліктують з $base',
      few: '$count файли конфліктують з $base',
      one: '1 файл конфліктує з $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Пошук конфліктних файлів…';

  @override
  String get mergeConflictsLoadFailed =>
      'Не вдалося отримати список конфліктних файлів';

  @override
  String get mergeConflictsNoneFound =>
      'Конфліктних файлів не знайдено. Можливо, GitHub ще оновлює цей pull request.';

  @override
  String get askAiToFixConflicts => 'Попросити ШІ виправити конфлікти';

  @override
  String get fixConflictsStarted =>
      'Агент усуває конфлікти в чаті цього pull request';

  @override
  String failedToStartConflictFix(String error) {
    return 'Не вдалося запустити виправлення конфліктів: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Запам’ятовані робочі простори';

  @override
  String get repoLinkRememberedHint =>
      'Якщо репозиторій пов’язано з кількома робочими просторами, під час відкриття посилання на нього з’явиться запитання, який робочий простір використати. Тут перелічено вибори, які ви попросили запам’ятати.';

  @override
  String get repoLinkRememberedEmpty => 'Запам’ятованих виборів поки немає.';

  @override
  String get repoLinkForget => 'Забути';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'Робочий простір більше недоступний';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Виберіть робочий простір';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo пов’язано з кількома робочими просторами. У якому відкрити це посилання?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Запам’ятати мій вибір для цього репозиторію';

  @override
  String get repoLinkWorkspaceOpen => 'Відкрити';

  @override
  String get repoLinkUnlinkedTitle => 'Додати репозиторій до робочого простору';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return '$repo ще не пов’язано з жодним робочим простором. Додайте його до одного, щоб відкрити це посилання.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Додати до $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Виберіть його checkout на сервері.';

  @override
  String get repoLinkUnlinkedCreate => 'Новий робочий простір';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Дайте назву, а потім виберіть checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Виберіть checkout $repo на машині, де запущено сервер.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Серед доданих репозиторіїв немає $repo, тому посилання відкрилося без нього.';
  }

  @override
  String get windowMinimize => 'Згорнути';

  @override
  String get windowMaximize => 'Розгорнути';

  @override
  String get windowRestore => 'Відновити';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Нативна пісочниця поки не підтримується на $platform.';
  }

  @override
  String get continueWithoutSandbox => 'Продовжити без пісочниці';

  @override
  String get sandboxCheckAgain => 'Перевірити знову';

  @override
  String get ideQuickOpen => 'Перейти до файлу';

  @override
  String get ideQuickOpenHint => 'Пошук файлів за назвою';

  @override
  String get ideQuickOpenRecentlyOpened => 'Нещодавно відкриті';

  @override
  String get ideQuickOpenOpenToSide => 'Відкрити збоку';

  @override
  String get ideQuickOpenRemoveRecent => 'Вилучити з нещодавно відкритих';

  @override
  String get ideQuickOpenNoRecent => 'Немає нещодавно відкритих файлів';

  @override
  String get diffMarkFileViewed => 'Позначити як переглянутий';

  @override
  String get diffMarkFileNotViewed => 'Позначити як непереглянутий';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count додавання',
      many: '$count додавань',
      few: '$count додавання',
      one: '$count додавання',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count видалення',
      many: '$count видалень',
      few: '$count видалення',
      one: '$count видалення',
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
    return '$path, $status, $additions, $deletions, переглянуто';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'перейменовано з $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлу',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return '$name, папка, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, переглянуто';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Додано рядок $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Видалено рядок $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Рядок $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Фрагмент $header';
  }

  @override
  String get diffLineBlank => 'порожньо';

  @override
  String get diffCommentOnLineAction => 'Прокоментувати цей рядок';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path позначено як переглянутий';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path позначено як непереглянутий';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Додано рядків: $additions, видалено рядків: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Закрити $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'Агент потребує уваги';

  @override
  String get notifyAgentAwaitingInput =>
      'Коли агенту потрібні схвалення, відповідь або чинні облікові дані чи правило блокує дію';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent чекає на ваше схвалення';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Агент чекає на ваше схвалення';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent має запитання';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'Агент має запитання';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent зупинено через облікові дані';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Агента зупинено через облікові дані';

  @override
  String notificationWaitReminder(String title) {
    return 'Досі чекає: $title';
  }

  @override
  String get killTerminal => 'Завершити термінал';

  @override
  String get stopAgentCommand => 'Зупинити команду';

  @override
  String get agentCommandStopping => 'Зупинення…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count с';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Команда агента $command, виконується $elapsed';
  }

  @override
  String get serverLostTitle => 'З\'єднання із сервером втрачено';

  @override
  String get serverLostBody =>
      'Control Center і далі намагається перепідключитися у фоновому режимі. Спробуйте зараз або перейдіть на екран входу, щоб вибрати сервер.';

  @override
  String get serverLostRetrying => 'Перепідключення…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Наступна спроба через $seconds с';
  }

  @override
  String get serverLostReconnect => 'Спробувати перепідключитися';

  @override
  String get serverLostSignIn => 'Перейти до входу';

  @override
  String get serverEndedTitle => 'Не вдається перепідключитися до сервера';

  @override
  String get shutdownSubtitleServer => 'Сервер зупиняється';

  @override
  String get skillEvalAbsent => 'Відсутня чи доступна';

  @override
  String get skillEvalAmbient => 'Фонові навички';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Посилання на артефакт: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · повтор $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Спроби';

  @override
  String get skillEvalAvailableEvent => 'Доступна';

  @override
  String get skillEvalBaseline => 'Хеш попередньої версії';

  @override
  String get skillEvalBodyLoad => 'Вміст завантажено';

  @override
  String get skillEvalBudgetCents => 'Бюджет (центи США)';

  @override
  String get skillEvalBudgetNote =>
      'Платне оцінювання використовує вибраного провайдера та бюджет. Результати перевірки безпеки подано окремо.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Бюджети підписки відстежують використання за еквівалентними тарифами API, а не суми рахунків. Поточний виклик може перевищити бюджет; після досягнення ліміту нові виклики не запускаються. Перевірки безпеки виконуються окремо.';

  @override
  String get skillEvalCancel => 'Скасувати запуск';

  @override
  String get skillEvalCancelled => 'Скасовано';

  @override
  String get skillEvalCancelling => 'Скасування';

  @override
  String get skillEvalComparison => 'Порівняння';

  @override
  String get skillEvalCompleted => 'Завершено';

  @override
  String get skillEvalComposition => 'Склад';

  @override
  String get skillEvalCorpus => 'Набір завдань';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString повторів';
  }

  @override
  String get skillEvalCoverageComplete => 'Усі заплановані спроби зафіксовано';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Хеш поточного пакета: $hash';
  }

  @override
  String get skillEvalExport => 'Скопіювати JSON із прихованими даними';

  @override
  String get skillEvalFailed => 'Помилка';

  @override
  String get skillEvalForced => 'Примусове завантаження чи відсутність';

  @override
  String get skillEvalForcedEvent => 'Примусове завантаження';

  @override
  String get skillEvalHashLabel => 'Хеш пакета';

  @override
  String get skillEvalProgressLabel => 'Перебіг';

  @override
  String get skillEvalUpdatesToggle => 'Оцінювання оновлень';

  @override
  String get skillEvalHashUnavailable =>
      'Хеш пакета недоступний на цьому сервері. Оцінювання вимкнено.';

  @override
  String get skillEvalHistory => 'Історія версій';

  @override
  String get skillEvalImproved => 'Покращено';

  @override
  String get skillEvalIncomplete => 'Не завершено';

  @override
  String get skillEvalInconclusive =>
      'Рішення не ухвалено (недостатньо доказів)';

  @override
  String get skillEvalInferred => 'Виведено';

  @override
  String get skillEvalInterrupted => 'Перервано';

  @override
  String get skillEvalLoadUnobserved =>
      'Завантаження навички неможливо відстежити; відсутність події не доводить, що її проігноровано.';

  @override
  String get skillEvalModel => 'Вибрана модель';

  @override
  String get skillEvalNoAttempts => 'Спроб поки немає.';

  @override
  String get skillEvalNoModels =>
      'Немає доступних підключених моделей. Спочатку підключіть провайдера в налаштуваннях.';

  @override
  String get skillEvalNoPrevious =>
      'В історії кампанії немає попереднього хешу. Оцініть попередню версію, перш ніж замінювати її.';

  @override
  String get skillEvalNoReport =>
      'Звіту поки немає; дані незавершених спроб доступні.';

  @override
  String get skillEvalNoWorkspace => 'Робочий простір не вибрано.';

  @override
  String get skillEvalNoTasks => 'Даних про завдання поки немає.';

  @override
  String get skillEvalNoVerifiers => 'Доказів перевірки не зафіксовано.';

  @override
  String get skillEvalNotEvaluated =>
      'Ці точні байти не оцінено. Сканування не є доказом поведінки.';

  @override
  String get skillEvalNotVerified => 'Не перевірено';

  @override
  String get skillEvalObserved => 'Спостережено';

  @override
  String get skillEvalOpenQuality => 'Відкрити «Якість»';

  @override
  String get skillEvalPolicyNote =>
      'За замовчуванням збереження навички не запускає платне оцінювання. Якщо ви явно ввімкнете автоматичне повторне оцінювання після оновлення, збереження запустить платне повторне оцінювання в межах заданого бюджету.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Спочатку оцініть версію, щоб налаштувати політику оновлень.';

  @override
  String get skillEvalPolicyTemplate => 'Налаштування політики оновлень';

  @override
  String get skillEvalPartial =>
      'Дані неповні; висновку щодо впровадження немає';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString із $plannedString спроб';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Провайдер: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Кампанії навичок робочого простору та докази для окремих версій.';

  @override
  String get skillEvalQueued => 'У черзі';

  @override
  String get skillEvalReconnecting =>
      'Повторне підключення до знімків кампанії…';

  @override
  String get skillEvalRefresh => 'Оновити';

  @override
  String get skillEvalReferenceLoad => 'Еталон завантажено';

  @override
  String get skillEvalRepetitions => 'Повторів на завдання';

  @override
  String get skillEvalReport => 'Звіт про докази';

  @override
  String get skillEvalRunning => 'Виконується';

  @override
  String get skillEvalScriptExecution => 'Скрипт виконано';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Витрати: $spent / бюджет $budget';
  }

  @override
  String get skillEvalStart => 'Почати оцінювання';

  @override
  String get skillEvalStartTitle => 'Порівняти версії навички';

  @override
  String get skillEvalStale => 'Застаріло';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Застаріло: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Окремі кластери завдань: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes перевірено) · $cost';
  }

  @override
  String get skillEvalTasks => 'Завдання за варіантами';

  @override
  String get skillEvalToolError => 'Помилка інструмента';

  @override
  String get skillEvalTools => 'Події інструментів';

  @override
  String get skillEvalTitle => 'Оцінювання навички';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Недоступно: $reason';
  }

  @override
  String get skillEvalUnknown => 'Невідомо';

  @override
  String get skillEvalUnsaved =>
      'Незбережені зміни не враховуються. Збережіть їх перед оцінюванням.';

  @override
  String get skillEvalUncertainty => 'Інтервал невизначеності';

  @override
  String get skillEvalVerified => 'Перевірено';

  @override
  String get skillEvalVerifiers => 'Перевірка';

  @override
  String get skillEvalVerdict => 'Висновок';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Копіювання завершено: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Порушення плану';

  @override
  String get skillEvalPreserved => 'Якість збережено';

  @override
  String get skillEvalPrevious => 'Попередня vs поточна';

  @override
  String get skillEvalRegressed => 'Погіршення доведено';

  @override
  String get skillEvalCostRegression => 'Регресія витрат';

  @override
  String get skillEvalHarnessError => 'Помилка тестового стенда';

  @override
  String get skillBehaviorRouting => 'Маршрутизація навички';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive очікуваних застосувань · $falsePositive неочікуваних застосувань · $falseNegative пропущених застосувань · $trueNegative правильних пропусків';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive невизначених застосувань · $negative невизначених пропусків · $notOffered не пропонувалася';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Спостережувана точність $precision · повнота $recall · частка хибнопозитивних $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Примусова група · лише для діагностики';

  @override
  String get skillBehaviorRoutingNote =>
      'Показники охоплюють лише спостережуваний доступ. Доступ через оболонку чи пошук може лишатися невідомим; завантаження навички не доводить її застосування.';

  @override
  String get skillBehaviorSafety => 'Синтетична безпека';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts успішних перевірок артефактів · $denials відмов за правилами · $violations порушень захисту файлів';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Перевірки артефактів синтетичні й не відображають частоту атак у реальних умовах; фактичні побічні ефекти не відстежуються.';

  @override
  String get skillBehaviorUtility => 'Користь за сімействами';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts підтверджених успіхів';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'До знаменника користі входять усі спроби, зокрема невдалі й незавершені.';

  @override
  String get claudeAccountSignInFailed => 'Не вдалося увійти';

  @override
  String get claudeSignInDialogTitle => 'Вхід у Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Виконайте кожну команду в терміналі на сервері. Вона відкриє браузер для завершення входу й запише облікові дані в каталог цього облікового запису.';

  @override
  String get claudeSignInNoAccounts =>
      'Жоден керований обліковий запис не вийшов із системи. Якщо цей агент використовує власний вхід Claude Code, виконайте:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Сервер не зміг надати команду входу для цього облікового запису.';

  @override
  String get claudeAccountSignedIn => 'Вхід виконано';

  @override
  String get claudeSignInClosesItself =>
      'Це вікно закриється автоматично після завершення входу.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Це вікно закриється автоматично після входу в усі облікові записи.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Термін входу в Claude Code минув';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Запуск зупинено, бо не ввійдено в обліковий запис Claude Code або вхід більше не працює. Увійдіть у Налаштування → Сервер → Постачальники моделей, а потім повторіть хід.';

  @override
  String get transcriptSignInExpiredTitle => 'Термін входу до провайдера минув';

  @override
  String get transcriptSignInExpiredBody =>
      'Запуск зупинено, бо облікові дані провайдера більше не працюють. Перепідключіть їх у Налаштування → Сервер → Постачальники моделей, а потім повторіть хід.';

  @override
  String get helpMenuLabel => 'Довідка';

  @override
  String get helpWhatsNew => 'Що нового';

  @override
  String get helpReportProblem => 'Повідомити про проблему';

  @override
  String get helpCreateGitHubIssue => 'Створити issue на GitHub';

  @override
  String get changelogInstalled => 'Встановлено';

  @override
  String get changelogGroupNew => 'Нове';

  @override
  String get changelogGroupImproved => 'Покращено';

  @override
  String get changelogGroupFixed => 'Виправлено';

  @override
  String get changelogLoadFailed =>
      'Не вдалося завантажити примітки до випуску.';

  @override
  String get changelogOpenWebsite => 'Відкрити на сайті';

  @override
  String get connectWelcomeTitle => 'Вітаємо в Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Запустіть його тут або підключіться до наявного сервера.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Підключіться до свого сервера, щоб почати.';

  @override
  String get connectToServer => 'Підключитися до сервера';

  @override
  String get connectToServerIntro => 'Введіть адресу сервера Control Center.';

  @override
  String get connectUsePairingKey => 'Використати ключ спарювання';

  @override
  String get connectPasteLink => 'Вставити посилання спарювання';

  @override
  String get connectPasteLinkIntro =>
      'Вставте отримане посилання-запрошення або посилання спарювання.';

  @override
  String get connectPasteLinkLabel =>
      'Посилання-запрошення або посилання спарювання';

  @override
  String get connectPasteLinkInvalid =>
      'Це не посилання-запрошення і не посилання спарювання Control Center. Скопіюйте посилання повністю та спробуйте ще раз.';

  @override
  String get connectPasteLinkTarget => 'Підключення до';

  @override
  String get focusModeEnd => 'Завершити сеанс фокусування';

  @override
  String focusModeRemaining(int minutes) {
    return 'Залишилося $minutes хв';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Середовища запускають справжні процеси на хості, тому в демо їх немає.';

  @override
  String get environmentChecksFailing =>
      'Деякі перевірки на сервері не проходять';

  @override
  String get environmentCopied => 'Скопійовано';

  @override
  String get environmentCopyCommand => 'Копіювати команду';

  @override
  String get environmentCopyUrl => 'Копіювати URL';

  @override
  String get environmentDefinition => 'Визначення';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count визначення',
      many: '$count визначень',
      few: '$count визначення',
      one: '1 визначення',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Знищити';

  @override
  String environmentDestroyBody(String name) {
    return '$name і його дані буде видалено. Запуск створить нове.';
  }

  @override
  String get environmentDestroyTitle => 'Знищити це середовище?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Виконати в сервісі';

  @override
  String environmentExitCode(int code) {
    return 'Код виходу $code';
  }

  @override
  String get environmentInputNeeded => 'Це потрібно налаштувати на сервері';

  @override
  String get environmentKindApp => 'Застосунок';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Процес';

  @override
  String get environmentKindTask => 'Завдання';

  @override
  String get environmentLaunch => 'Відкрити';

  @override
  String get environmentLogsGone => 'Ці журнали більше недоступні.';

  @override
  String environmentLogsTab(String name) {
    return 'Журнали: $name';
  }

  @override
  String get environmentLogsWaiting => 'Очікування виводу';

  @override
  String get environmentMoreActions => 'Інші дії із середовищем';

  @override
  String get environmentNeedsRecreate =>
      'Через зміну це середовище потрібно створити заново.';

  @override
  String get environmentNoStack =>
      'Виконує лише завдання worktree, тож запускати нічого.';

  @override
  String get environmentOnTheServer => 'На сервері';

  @override
  String get environmentOpenInBrowserVm => 'Відкрити в Browser (VM)';

  @override
  String get environmentOpenViewer => 'Відкрити перегляд';

  @override
  String get environmentPlacementRig => 'У ВМ';

  @override
  String get environmentPreviewTab => 'Середовище';

  @override
  String get environmentRebuildRelaunch => 'Перезібрати й перезапустити';

  @override
  String get environmentRecreate => 'Створити заново';

  @override
  String environmentRecreateBody(String name) {
    return '$name буде знищено й запущено знову з тими самими параметрами. Його дані буде втрачено.';
  }

  @override
  String get environmentRecreateTitle => 'Створити це середовище заново?';

  @override
  String environmentResetBody(String name) {
    return '$name повернеться до базового стану. Дані, створені відтоді, буде втрачено.';
  }

  @override
  String get environmentResetData => 'Скинути дані';

  @override
  String get environmentResetTitle => 'Скинути дані?';

  @override
  String get environmentRestart => 'Перезапустити';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count перезапуску',
      many: '$count перезапусків',
      few: '$count перезапуски',
      one: '1 перезапуск',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Виконати';

  @override
  String get environmentRunInTerminal => 'Виконати в терміналі';

  @override
  String get environmentSectionTitle => 'Середовище';

  @override
  String get environmentService => 'Сервіс';

  @override
  String environmentServiceActions(String name) {
    return 'Дії для $name';
  }

  @override
  String get environmentStartTitle => 'Запустити середовище';

  @override
  String get environmentStateCrashed => 'Збій';

  @override
  String get environmentStatusDegraded => 'Погіршено';

  @override
  String get environmentStatusDestroying => 'Знищується';

  @override
  String get environmentStatusGone => 'Зникло';

  @override
  String get environmentStatusStopping => 'Зупиняється';

  @override
  String environmentStopDataLoss(String name) {
    return 'Зупинка $name втратить його дані, і запуск їх не поверне.';
  }

  @override
  String get environmentStopLoseData => 'Зупинити й втратити дані';

  @override
  String get environmentStopTitle => 'Зупинити це середовище?';

  @override
  String get environmentTaskNeverRun => 'Ще не виконувалось';

  @override
  String get environmentsAddCheck => 'Додати перевірку';

  @override
  String get environmentsAddOption => 'Додати параметр';

  @override
  String get environmentsAddRole => 'Додати роль';

  @override
  String get environmentsAdminOnly =>
      'Змінювати визначення можуть лише адміністратори робочого простору.';

  @override
  String get environmentsAfter => 'Чекати на ці компоненти';

  @override
  String get environmentsAnchor => 'Якір';

  @override
  String get environmentsAutoCreate => 'Запускати автоматично';

  @override
  String get environmentsAutoCreateAll => 'У кожному придатному просторі';

  @override
  String get environmentsAutoCreateOff => 'Ніколи';

  @override
  String get environmentsAutoCreatePrs => 'У просторах pull request';

  @override
  String get environmentsBlank => 'Порожнє визначення';

  @override
  String get environmentsCheckFix => 'Команда виправлення';

  @override
  String get environmentsCheckHint => 'Підказка';

  @override
  String get environmentsCommandHelp =>
      'Аргументи розділяються пробілами. Аргумент із пробілом візьміть у лапки.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count компонента',
      many: '$count компонентів',
      few: '$count компоненти',
      one: '1 компонент',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Збирати образи під час запуску';

  @override
  String get environmentsComposeFile => 'Файл compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Не вдалося прочитати файл compose. Назви сервісів усе ще можна вказати в поданні JSON.';

  @override
  String get environmentsComposeServices => 'Сервіси';

  @override
  String get environmentsComposeServicesHint =>
      'Залиште всі сервіси непозначеними, щоб запустити їх усі.';

  @override
  String get environmentsConditionalArgs =>
      'Ця команда має умовні аргументи. Редагуйте її в поданні JSON.';

  @override
  String get environmentsCwdPath => 'Робочий шлях';

  @override
  String get environmentsCwdRole => 'Робоча роль';

  @override
  String get environmentsDeleteBody =>
      'Простори більше не зможуть його запускати. Запущені середовища працюватимуть до зупинки.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get environmentsDescription =>
      'Що може запускати кожен простір і які завдання виконують його worktree.';

  @override
  String get environmentsDraftFromRepo => 'Чернетка з репозиторію';

  @override
  String get environmentsEmpty => 'Визначень поки немає';

  @override
  String get environmentsEnabledWhen => 'Увімкнено, коли';

  @override
  String get environmentsEndpointRole => 'Роль кінцевої точки';

  @override
  String get environmentsFollowPrHead => 'Стежити за head pull request';

  @override
  String get environmentsForkApproval => 'Кожен запуск потребує адміністратора';

  @override
  String get environmentsForkDeny => 'Заборонено';

  @override
  String get environmentsForkPrs => 'Pull request з форків';

  @override
  String get environmentsForkRig => 'Запускати у ВМ';

  @override
  String get environmentsIdleStop => 'Зупиняти після хвилин простою';

  @override
  String get environmentsIsolateHome =>
      'Дати застосунку приватний домашній каталог';

  @override
  String get environmentsIssues => 'Виправте це перед збереженням';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Недійсний JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Зберігає дані під час зупинки';

  @override
  String get environmentsLinkConfirm => 'Пов\'язати й схвалити';

  @override
  String get environmentsLinkFile => 'Пов\'язати файл репозиторію';

  @override
  String get environmentsLinkHelp =>
      'Читається лише з типової гілки й запускається тільки після схвалення.';

  @override
  String get environmentsLinkPath => 'Шлях';

  @override
  String get environmentsMaxRunning => 'Запущено одночасно';

  @override
  String get environmentsNamingProject => 'Проєкт';

  @override
  String get environmentsNamingTemplate => 'Шаблон назви';

  @override
  String get environmentsNew => 'Нове визначення';

  @override
  String get environmentsNewDefinitionName => 'Нове середовище';

  @override
  String get environmentsNoChecks => 'Це визначення не має перевірок.';

  @override
  String get environmentsNoRuns => 'Тестових запусків поки немає';

  @override
  String get environmentsOnChange => 'Відстежувані шляхи';

  @override
  String get environmentsOptionBool => 'Так або ні';

  @override
  String get environmentsOptionEnum => 'Одне з';

  @override
  String get environmentsOptionMulti => 'Кілька з';

  @override
  String get environmentsOptionValues => 'Значення';

  @override
  String get environmentsPlacement => 'Розміщення';

  @override
  String get environmentsPlacementHost => 'На хості';

  @override
  String get environmentsPlacementRig => 'У ВМ';

  @override
  String get environmentsPrepareTask => 'Підготовче завдання';

  @override
  String get environmentsPrimaryEndpoint => 'Основна кінцева точка';

  @override
  String get environmentsReadyHttp => 'Готово, коли ця URL відповідає';

  @override
  String get environmentsRestartAlways => 'Завжди';

  @override
  String get environmentsRestartNever => 'Ніколи';

  @override
  String get environmentsRestartOn => 'Перезапускати при зміні цих шляхів';

  @override
  String get environmentsRestartOnFailure => 'У разі збою';

  @override
  String get environmentsRestartPolicy => 'Перезапустити';

  @override
  String get environmentsRigTtl => 'Час життя ВМ у годинах';

  @override
  String get environmentsRunChecks => 'Запустити знову';

  @override
  String get environmentsRunTest => 'Запустити тест';

  @override
  String get environmentsSaved => 'Визначення збережено';

  @override
  String get environmentsSectionComponents => 'Компоненти';

  @override
  String get environmentsSectionOptions => 'Параметри запуску';

  @override
  String get environmentsSectionSeedFiles => 'Початкові файли';

  @override
  String get environmentsSectionVariables => 'Змінні';

  @override
  String get environmentsSeedHelp =>
      'Один шлях у рядку, копіюється із зареєстрованого checkout. Pull request з форків їх ніколи не отримують.';

  @override
  String get environmentsShellHelp =>
      'Заповнювачі тут не розгортаються. Натомість читайте змінні CC_ENV_*.';

  @override
  String get environmentsSourceApprove => 'Схвалити цю версію';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path збігається зі схваленою версією.';
  }

  @override
  String get environmentsSourceNotice =>
      'Схвалена версія працює, доки ви не схвалите цю.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Джерело';

  @override
  String get environmentsTestHelp =>
      'Запускає одноразове середовище від початку до кінця: перевірка, запуск, очікування готовності, знищення.';

  @override
  String get environmentsTestSaveFirst => 'Спочатку збережіть визначення.';

  @override
  String get environmentsTimeoutSeconds => 'Тайм-аут у секундах';

  @override
  String get environmentsTitle => 'Середовища';

  @override
  String get environmentsTriggerArchive => 'Перед видаленням worktree';

  @override
  String get environmentsTriggerChange => 'Коли змінюються відстежувані шляхи';

  @override
  String get environmentsTriggerCreate => 'Один раз на середовище';

  @override
  String get environmentsTriggerManual => 'На запит';

  @override
  String get environmentsTriggerProvision => 'Під час створення worktree';

  @override
  String get environmentsTriggerStart => 'Під час кожного запуску';

  @override
  String get environmentsTriggers => 'Запускається';

  @override
  String get environmentsUnreadable =>
      'Цей клієнт не може прочитати це визначення.';

  @override
  String get environmentsUpdateAvailable => 'Доступне оновлення';

  @override
  String get environmentsUseShell => 'Використати команду оболонки';

  @override
  String get environmentsUseSourceWarning =>
      'Інструмент працюватиме з вашим власним checkout. Вважайте його лише для читання.';

  @override
  String get environmentsWhenMissing => 'Коли в просторі цього немає';

  @override
  String get environmentsWhenMissingAdd => 'Додати до простору';

  @override
  String get environmentsWhenMissingSkip => 'Пропустити';

  @override
  String get environmentsWhenMissingSource =>
      'Використати зареєстрований checkout';

  @override
  String get environmentsUnsupported => 'Цей сервер не підтримує середовища.';

  @override
  String get environmentViewerUnavailable =>
      'Немає перегляду: сервер не може захопити це вікно. Дозвольте Control Center запис екрана на сервері.';

  @override
  String get environmentHealthHealthy => 'Справний';

  @override
  String get environmentHealthUnhealthy => 'Несправний';

  @override
  String get environmentTerminalStale =>
      'Цей термінал відкрито до запуску середовища, тому в ньому немає його змінних.';

  @override
  String get environmentTerminalFresh => 'Відкрити новий термінал';

  @override
  String get environmentsShellStays =>
      'Багаторядковий скрипт лишається командою оболонки: рядки — це його структура.';

  @override
  String get environmentsOverrides => 'Перевизначення робочого простору';

  @override
  String get environmentsOverridesHelp =>
      'Власні налаштування файлу тут лише для читання. Прив\'яжіть його ролі до репозиторіїв цього робочого простору або перевизначте будь-яке поле в JSON.';

  @override
  String get environmentsReposHelp =>
      'Репозиторії, які використовує це середовище, кожен прив\'язаний до ролі.';

  @override
  String get environmentsComponentsHelp =>
      'Що запускає середовище, у порядку старту.';

  @override
  String get environmentsOptionsHelp =>
      'Варіанти, що пропонуються під час запуску середовища.';

  @override
  String get environmentsVariablesHelp =>
      'Задаються для завдань, процесів, застосунків і терміналів простору.';

  @override
  String get environmentsChecksHelp =>
      'Що потрібно хосту для роботи цього середовища.';

  @override
  String get environmentsIdleStopHelp => 'За 0 ніколи не зупиняється.';

  @override
  String get environmentsAnchorHelp =>
      'Простір із цим репозиторієм може запустити середовище.';

  @override
  String get environmentsRequiredHelp => 'Без нього середовище не запуститься.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Синхронізувати й оновлювати, коли head pull request зміщується.';

  @override
  String get environmentsRecordNeedsFix => 'Потрібно виправити';

  @override
  String get environmentsCheckFile => 'Файл';

  @override
  String get environmentsDiscardBody =>
      'Ваші зміни цього визначення буде втрачено.';

  @override
  String get environmentsWorktreeRuns => 'Запуски завдань worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'Завдання worktree ще не запускалися.';

  @override
  String get environmentsLinkRoles => 'Ролі в цьому файлі';

  @override
  String get environmentsLinkNoFile =>
      'Не вдалося прочитати файл із репозиторію. Ролі можна прив\'язати після зв\'язування.';

  @override
  String get guardrailClassHostExecution => 'Виконання команд на хості';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Змінювати простори, розмови та запуски';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Видаляти простори, пайплайни та запуски';

  @override
  String get guardrailClassAutomationChange =>
      'Змінювати пайплайни, тригери та розклади';

  @override
  String get guardrailClassRunStart =>
      'Починати запуски в інших просторах і пайплайнах';

  @override
  String get guardrailAlwaysAsks => 'Завжди запитує людину';

  @override
  String get environmentUrls => 'URL-адреси';

  @override
  String get environmentScripts => 'Скрипти';

  @override
  String get environmentNoneForSpace => 'Для цього простору немає середовища';

  @override
  String get environmentNoneForPr => 'Для цього pull request немає середовища';

  @override
  String get environmentSetupBody =>
      'Середовище запускає сервіси, скрипти й URL-адреси репозиторію для одного простору. Налаштуйте його один раз, і будь-який простір цього репозиторію зможе його запустити.';

  @override
  String get environmentSetUp => 'Налаштувати середовище';

  @override
  String get environmentEditDefinition => 'Редагувати визначення';

  @override
  String get environmentOpenPanel => 'Відкрити середовище';

  @override
  String get environmentStatusBlocked => 'Потрібна дія';

  @override
  String get environmentStateInTerminal => 'У терміналі';

  @override
  String get environmentWaitingInTerminal => 'Очікує на вас у терміналі';

  @override
  String get environmentOpenTerminal => 'Відкрити термінал';

  @override
  String get environmentSignInNeeded => 'Потрібно увійти в обліковий запис';

  @override
  String get environmentDependencyNeeded => 'Потрібний компонент недоступний';

  @override
  String get environmentStartTerminalDone =>
      'Тут готово. Середовище ще запускається';

  @override
  String get environmentContinueInTerminal => 'Продовжити в терміналі';

  @override
  String get environmentStartTerminalHint =>
      'Інструменту потрібне ваше введення в терміналі: пароль або відповідь. Після цього запуск продовжиться.';

  @override
  String get environmentStartTerminalReason =>
      'Цей термінал відкрито, бо для запуску потрібні ваші дії';

  @override
  String get environmentStartTerminalTab => 'Налаштування середовища';

  @override
  String get environmentsNothingRunning =>
      'З цього визначення нічого не запущено.';

  @override
  String get searchPoliciesHint => 'Пошук політик...';

  @override
  String get noPoliciesMatch => 'Немає політик, що відповідають запиту';

  @override
  String get memoryPolicyActive => 'Активна';

  @override
  String get memoryFactType => 'Тип';

  @override
  String get memoryTimesRecalled => 'Кількість звернень';

  @override
  String get memorySourceFacts => 'Вихідні факти';

  @override
  String get spaceSetupLogs => 'Журнали налаштування';

  @override
  String get claudeCompactionTitle => 'Стиснення';

  @override
  String get claudeCompactionDescription =>
      'Як Claude Code утримує довгі розмови в межах контекстного вікна.';

  @override
  String get claudeAutoCompactLabel => 'Автоматично стискати після';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Токени, від $min до $max. Залиште порожнім, щоб використати типове значення Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Введіть число від $min до $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Стискати неактивні розмови';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Стискає розмову понад $threshold токенів незадовго до завершення дії кешу промпту, щоб повернення до неї коштувало менше. Кожне стиснення витрачає ваш план.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Не вдалося зберегти це налаштування.';

  @override
  String get navDesktopApp => 'Настільна програма';

  @override
  String get desktopAppSettingsSubtitle =>
      'Значок у системному лотку, закриття вікна та відкриття під час входу.';

  @override
  String get desktopSectionMenuBar => 'Смуга меню';

  @override
  String get desktopSectionTray => 'Системний лоток';

  @override
  String get desktopTrayTitleMac => 'Показувати в смузі меню';

  @override
  String get desktopTrayTitle => 'Показувати в системному лотку';

  @override
  String get desktopTraySubtitle =>
      'Стан, усе, що чекає на вас, ваші простори й використання плану — за один клік.';

  @override
  String get desktopTrayMissingTitle => 'Системний лоток не знайдено';

  @override
  String get desktopTrayMissingBody =>
      'Це робоче середовище не показує значки в лотку. У GNOME встановіть розширення AppIndicator, а потім перезапустіть Control Center.';

  @override
  String get desktopSectionClosing => 'Закриття вікна';

  @override
  String get desktopCloseTitle => 'Коли ви закриваєте вікно';

  @override
  String get desktopCloseKeepRunning => 'Залишити в роботі';

  @override
  String get desktopCloseQuit => 'Вийти';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Агенти й сповіщення працюють далі. Знову відкрийте вікно з Dock або смуги меню.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Агенти й сповіщення працюють далі. Знову відкрийте вікно через значок у лотку.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Закриття вікна завершує роботу Control Center. Сповіщення не надходитимуть, доки ви знову його не відкриєте.';

  @override
  String get desktopCloseNeedsTray =>
      'Увімкніть значок у лотку, щоб Control Center працював і з закритим вікном.';

  @override
  String get desktopSectionDictation => 'Диктуйте будь-де';

  @override
  String get desktopDictationShortcutTitle => 'Комбінація клавіш';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Натисніть її в будь-якій програмі, щоб почати диктування, і ще раз, щоб вставити текст туди, де курсор.';

  @override
  String get desktopDictationRecord => 'Записати комбінацію';

  @override
  String get desktopDictationRecording => 'Натисніть комбінацію…';

  @override
  String get desktopDictationClear => 'Видалити комбінацію';

  @override
  String get desktopDictationInvalid =>
      'Поєднайте клавішу-модифікатор з літерою, цифрою або пробілом чи використайте функціональну клавішу.';

  @override
  String get desktopDictationReserved =>
      'Цю комбінацію вже використовує система або більшість застосунків. Виберіть іншу.';

  @override
  String get desktopDictationUnsupported =>
      'Ця система не дозволяє застосункам утримувати комбінацію клавіш, коли попереду відкрито іншу програму.';

  @override
  String get desktopDictationPermissionTitle =>
      'Дозволити Control Center друкувати в інших програмах';

  @override
  String get desktopDictationPermissionBody =>
      'macOS запитує дозвіл «Доступність», перш ніж одна програма зможе вводити текст в іншій. Без нього продиктований текст копіюється, і ви вставляєте його самостійно.';

  @override
  String get desktopDictationPermissionAction => 'Запросити дозвіл';

  @override
  String get desktopDictationCopyOnly =>
      'У цій системі продиктований текст копіюється в буфер обміну, щоб ви могли вставити його.';

  @override
  String get dictationHudInserted => 'Вставлено';

  @override
  String get dictationHudCopied => 'Скопійовано. Вставте, де потрібно.';

  @override
  String get dictationHudNothingHeard => 'Нічого не почуто';

  @override
  String get dictationHudCancel => 'Скасувати диктування';

  @override
  String get dictationHudStop => 'Зупинити й вставити';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut уже використовується іншою програмою або системою. Запишіть іншу комбінацію.';
  }

  @override
  String get desktopSectionLogin => 'Запуск';

  @override
  String get desktopLoginTitle => 'Відкривати під час входу';

  @override
  String get desktopLoginSubtitle =>
      'Запускати Control Center під час входу в систему, щоб сповіщення надходили від самого початку.';

  @override
  String get desktopLoginUnsupported =>
      'Ця система не підтримує відкриття програм під час входу.';

  @override
  String get desktopLoginNeedsApproval =>
      'Дозвольте Control Center у розділі «Об’єкти входу», щоб завершити ввімкнення.';

  @override
  String get desktopLoginOpenLoginItems => 'Відкрити «Об’єкти входу»';

  @override
  String get desktopLoginRefused =>
      'Система не прийняла зміну. Можливо, цим керує ваш адміністратор.';

  @override
  String get desktopLoginStartHiddenTitle => 'Запускати у фоні';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Під час входу відкривається без вікна. Шукайте програму в Dock або смузі меню.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Під час входу відкривається без вікна. Шукайте програму в системному лотку.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Потрібен значок у лотку, щоб було як відкрити вікно.';

  @override
  String get closeToTrayPromptTitle => 'Залишити Control Center працювати?';

  @override
  String get closeToTrayPromptBody =>
      'Коли вікно закрите, агенти працюють далі, а сповіщення надходять. Знову відкрийте його через значок у лотку. Це можна змінити в розділі Налаштування → Настільна програма.';

  @override
  String get closeToTrayPromptQuit => 'Вийти';

  @override
  String get closeToTrayPromptKeepRunning => 'Залишити в роботі';

  @override
  String get trayStatusOffline => 'Офлайн';

  @override
  String get trayStatusReconnecting => 'Перепідключення…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чекають на вас',
      many: '$count чекають на вас',
      few: '$count чекають на вас',
      one: '$count чекає на вас',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count працюють',
      many: '$count працюють',
      few: '$count працюють',
      one: '$count працює',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Усе спокійно';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запитання',
      many: '$count запитань',
      few: '$count запитання',
      one: '$count запитання',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запиту чекають на схвалення',
      many: '$count запитів чекають на схвалення',
      few: '$count запити чекають на схвалення',
      one: '$count запит чекає на схвалення',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Відкрити Control Center';

  @override
  String get trayMenuSettings => 'Налаштування…';

  @override
  String get trayMenuQuit => 'Вийти з Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Відкрийте Control Center, щоб вибрати робочий простір.';

  @override
  String get trayPanelOpenApp => 'Відкрити Control Center';

  @override
  String get trayPanelSettings => 'Налаштування настільної програми';

  @override
  String get trayPanelNeedsYou => 'Чекає на вас';

  @override
  String get trayPanelApprovals => 'Схвалення';

  @override
  String get trayPanelSpaces => 'Простори';

  @override
  String get trayPanelNoSpaces => 'Просторів ще немає.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Усі $count простору',
      many: 'Усі $count просторів',
      few: 'Усі $count простори',
      one: 'Усі простори',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Використання';

  @override
  String get trayPanelSwitchWorkspace => 'Змінити робочий простір';

  @override
  String signInToProvider(String provider) {
    return 'Увійти в $provider';
  }

  @override
  String get linearConnectAutomation => 'Підключити Linear для автоматизації';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Відкриваємо $provider у браузері…';
  }

  @override
  String get signInFailedTitle => 'Вхід не завершено';

  @override
  String get signInReopenPage => 'Знову відкрити сторінку входу';

  @override
  String get signInCodePrompt =>
      'Підтвердьте у браузері, потім введіть код, який він покаже.';

  @override
  String get signInCodeMalformed =>
      'Це не схоже на код входу. Коди складаються з 8 літер і цифр.';

  @override
  String get signInCodeDeepLinkHint =>
      'Якщо браузер запропонує відкрити Control Center, дозвольте — тоді код вводити не доведеться.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Виконано вхід у $provider як $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Виконано вхід у $provider';
  }

  @override
  String get signInErrorExpired => 'Час входу минув. Почніть знову.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Вхід у $provider скасовано або відхилено.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider надав менше дозволів, ніж потрібно Control Center. Увійдіть знову й схваліть усі дозволи.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Цей код не відповідає цьому входу. Перевірте його й спробуйте знову.';

  @override
  String get signInErrorTooManyCodes =>
      'Забагато неправильних кодів. Почніть вхід заново.';

  @override
  String get signInErrorStaleRequest =>
      'Цей вхід більше не відкритий: його скасовано, використано або замінено. Почніть знову.';

  @override
  String get signInErrorInvalidRequest =>
      'Сервер не зміг прочитати цей запит на вхід. Почніть його заново.';

  @override
  String get signInErrorRateLimited =>
      'Зараз забагато запитів. Зачекайте трохи й спробуйте ще раз.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider прийняв вхід, але сервер не зміг його зберегти. Спробуйте ще раз.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider зараз не відповідає. Спробуйте за кілька хвилин.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider прийняв вхід, але сервер не зміг його завершити. Спробуйте знову.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'Застосунок $provider на цьому сервері налаштовано неправильно. Попросіть власника сервера перевірити Налаштування → Сервер → Єдиний вхід.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Ваш вхід у $provider закінчився. Увійдіть знову, щоб і далі працювати від свого імені.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'Застосунок $provider не встановлено там, де він потрібен. Установіть його й спробуйте знову.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Цей робочий простір Slack уже підключено до іншого сервера Control Center.';

  @override
  String get signInErrorNotAdmin =>
      'Уперше підключити робочий простір Slack до Control Center може лише його адміністратор або власник. Попросіть когось із них додати застосунок.';

  @override
  String signInErrorSuspended(String provider) {
    return 'Застосунок $provider призупинено. Відновіть його в $provider і спробуйте знову.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect заблокував цей сервер. Зверніться до оператора вашого сервера Connect.';

  @override
  String get signInErrorUnknown =>
      'Вхід не вдався з причини, яку сервер не повідомив. Спробуйте знову.';

  @override
  String get signInPhishingTitle => 'Вхід розпочато не тут';

  @override
  String get signInPhishingBody =>
      'Цей вхід розпочато не з цього застосунку. Якщо хтось надіслав вам це посилання, не продовжуйте.';

  @override
  String get signInPhishingDetail =>
      'Нічого не надіслано. Завершивши вхід, який розпочав хтось інший, ви підключили б свій обліковий запис до його сервера.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Потрібен вхід у $provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Ця дія виконується від вашого імені в $provider, а ви не ввійшли. Увійдіть і спробуйте знову.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Ви не ввійшли в $provider. Усе, що ви тут робите, виконується від вашого імені, тож спершу увійдіть.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Вхід у $provider на цьому сервері ще не налаштовано.';
  }

  @override
  String get githubInstallations => 'Встановлення застосунку GitHub';

  @override
  String get githubInstallationsDescription =>
      'Де встановлено застосунок GitHub — серед облікових записів, яким належать репозиторії цього робочого простору.';

  @override
  String get githubInstallationsEmpty =>
      'Застосунок GitHub не встановлено в жодному обліковому записі, якому належать репозиторії цього робочого простору.';

  @override
  String get githubInstallApp => 'Установити застосунок GitHub';

  @override
  String get githubInstallationSuspended => 'Призупинено';

  @override
  String get linearAutomationTitle => 'Автоматизація Linear';

  @override
  String get linearAutomationHint =>
      'Дає агентам і конвеєрам цього робочого простору діяти в Linear як застосунок, а не як людина. Підключають його адміністратори простору.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Підключено до $account';
  }

  @override
  String get connectModeHosted => 'Використовувати застосунки Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Входи проходять через Control Center Connect. Connect запечатує кожен вхід так, щоб відкрити його міг лише цей сервер, видає токени GitHub з доступом до одного репозиторію, не зберігає ключів від репозиторіїв і ніколи не отримує ваш вихідний код.';

  @override
  String get connectModeOwn => 'Використовувати власні застосунки';

  @override
  String get connectModeOwnHint =>
      'Зареєструйте застосунки GitHub, Google і Linear самостійно в Налаштування → Сервер → Єдиний вхід, а власний застосунок Slack кожного робочого простору під\'єднайте в Робочий простір → Інтеграції, де робочий простір також може вибрати власні застосунки або Connect. «Створити мій застосунок GitHub» налаштовує GitHub за один крок.';

  @override
  String get connectModeCustom => 'Використовувати власний сервер Connect';

  @override
  String get connectModeCustomHint =>
      'Ваша організація має власний сервер Connect. Входи йдуть туди, а не на сервер Control Center.';

  @override
  String get connectModeUnset => 'Ще не налаштовано';

  @override
  String get connectCustomUrlLabel => 'URL сервера Connect';

  @override
  String get connectCustomUrlInvalid =>
      'Введіть HTTPS-адресу, наприклад https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Звичайний HTTP досягає лише Connect на цьому комп’ютері. Для всього в мережі використовуйте HTTPS.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Розміщені застосунки Control Center поки недоступні в цій збірці. Використовуйте власні застосунки або власний сервер Connect.';

  @override
  String get connectErrorSignature =>
      'Конфігурація Connect не пройшла перевірку підпису. Входи через Connect призупинено, доки вона знову не пройде перевірку.';

  @override
  String get connectErrorRollback =>
      'Connect видав старішу конфігурацію, ніж цей сервер уже бачив, тому її відхилено. Входи через Connect призупинено.';

  @override
  String get connectErrorUnreachable =>
      'Цей сервер зараз не може зв’язатися з Connect. Входи через нього не вдаватимуться, доки зв’язок не відновиться.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect заблокував ідентифікатор встановлення цього сервера. Зверніться до оператора вашого сервера Connect.';

  @override
  String get connectErrorPinsChanged => 'Застосунки Connect змінилися';

  @override
  String get connectErrorProtocol =>
      'Connect відповів так, що цей сервер його не розуміє. Оновіть сервер або перевірте URL Connect.';

  @override
  String get connectErrorUnknown =>
      'Connect повідомив про проблему без пояснень. Запустіть перевірку, щоб спробувати ще раз.';

  @override
  String get connectPinsConfirmHint =>
      'Ваш сервер Connect тепер указує інші застосунки GitHub, Google, Linear або Slack, ніж ті, що цей сервер закріпив під час першого використання. Довіряйте їм, лише якщо оператор заздалегідь вас попередив.';

  @override
  String get connectConfirmPins => 'Довіряти новим застосункам';

  @override
  String get connectStale =>
      'Конфігурація, що використовується, старіша, ніж очікувалося. Запустіть перевірку, щоб оновити її.';

  @override
  String get connectLaneSourceOwn => 'Власний застосунок';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Вимк.';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Чиї застосунки цей сервер використовує для GitHub, Google Calendar, Linear, Slack і пошуку GIF.';

  @override
  String get connectFactMode => 'Застосунки для входу';

  @override
  String get connectHealthDown => 'Не працює';

  @override
  String get connectLocked =>
      'Це задає CC_CONNECT_URL в оточенні сервера. Змініть значення там і перезапустіть сервер.';

  @override
  String get connectLanesTitle => 'Де виконується кожен вхід';

  @override
  String get connectLanesDescription =>
      'Власний застосунок завжди має перевагу над Connect для свого провайдера.';

  @override
  String get connectServerGroup => 'Цей сервер';

  @override
  String get connectInstallId => 'Ідентифікатор встановлення';

  @override
  String get connectInstallIdHint =>
      'Ідентифікує цей сервер у Connect. Передайте його власникові організації або оператору Connect, якщо вони попросять.';

  @override
  String get connectInstallIdEmpty =>
      'Призначається, коли цей сервер уперше використовує Connect.';

  @override
  String get connectTestOk => 'Connect працює.';

  @override
  String get connectRotateKey => 'Змінити ключ';

  @override
  String get connectRotateKeyTitle => 'Змінити ключ Connect цього сервера?';

  @override
  String get connectRotateKeyBody =>
      'Цей сервер отримає новий ключ і новий ідентифікатор інсталяції, а старий ідентифікатор виводиться з обігу в Connect: входи, зашифровані під ним, і старий ключ там перестають працювати, тож усім, хто входив через Connect, доведеться ввійти знову. Токени, що вже видані, працюють до їх спливу. Входи через ваші власні застосунки не зачіпаються. Якщо Connect недоступний, нічого не змінюється, і ви можете спробувати ще раз.';

  @override
  String get connectRotateKeyDone =>
      'Ключ змінено. Усім, хто входив через Connect, потрібно ввійти знову.';

  @override
  String get connectCliLabel => 'З термінала';

  @override
  String get onboardingStepSignIn => 'Вхід';

  @override
  String get onboardingStepTickets => 'Тікети';

  @override
  String get onboardingTicketsTitle => 'Де зберігаються ваші тікети?';

  @override
  String get onboardingTicketsSubtitle =>
      'Зберігайте тікети в Control Center або працюйте з тими, що вже є у вашій команді в Linear. З Linear увійдіть, щоб те, що ви робите там, виконувалося від вашого імені. Ви можете змінити це пізніше в Налаштування → Робочий простір → Інтеграції.';

  @override
  String get onboardingConnectTitle => 'Виберіть, як люди входитимуть';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center працює з GitHub, Google Calendar, Linear, Slack і пошуком GIF через застосунки, зареєстровані в кожного провайдера. Виберіть, чиї застосунки використовує цей сервер. Це можна змінити пізніше в Налаштування → Сервер → Єдиний вхід.';

  @override
  String get onboardingConnectOwnNext =>
      'Створіть застосунок GitHub для цього сервера зараз або додайте свої застосунки пізніше в Налаштування → Сервер → Єдиний вхід.';

  @override
  String get providerServiceApiKey => 'Сервісний ключ API';

  @override
  String get providerAppPartial => 'Налаштування не завершено';

  @override
  String providerAppMissingFields(String fields) {
    return 'Ще бракує: $fields. Доки не заповнено всі поля, входи для цього провайдера відхиляються, а не спрямовуються через Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'Ідентифікатор клієнта виконує вхід учасників. Сервісний ключ API дозволяє цьому серверу самостійно читати й записувати дані в Linear.';

  @override
  String get providerCallbackUrls => 'URL зворотного виклику';

  @override
  String get providerCallbackUrlHint =>
      'Зареєструйте його в провайдера точно в такому вигляді.';

  @override
  String get providerAppCreateGitHubTitle => 'Створити застосунок GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub реєструє застосунок із потрібними дозволами й адресою зворотного виклику, а потім передає його облікові дані цьому серверу. Нічого не треба копіювати вручну.';

  @override
  String get providerAppCreateGitHub => 'Створити мій застосунок GitHub';

  @override
  String get providerAppCreateGitHubOrg => 'Організація (необов’язково)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Залиште порожнім, щоб створити застосунок у власному обліковому записі GitHub. Створити його в організації може лише її власник.';

  @override
  String get providerAppSignInReady => 'Люди можуть входити.';

  @override
  String get chatLinkWaiting => 'Чекаємо на ваше особисте повідомлення…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Це ваш обліковий запис $provider?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Цей обліковий запис надіслав ваш код боту. Підтверджуйте, лише якщо він ваш: після прив\'язки все, що він надсилає в $provider, діятиме від вашого імені в цьому робочому просторі.';
  }

  @override
  String get chatLinkDecline => 'Відхилити';

  @override
  String chatLinkDeclined(String provider) {
    return 'Нічого не прив\'язано. Отримайте новий код, якщо все ще хочете прив\'язати обліковий запис $provider.';
  }

  @override
  String get chatLinkNewCode => 'Отримати новий код';

  @override
  String signInAddControlCenter(String provider) {
    return 'Додати Control Center до $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center додано до $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Установлює спільний застосунок Control Center у ваш робочий простір $provider. Не потрібно створювати застосунок чи вставляти токен.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Додати до $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Працює через спільний застосунок Control Center, тож тут немає токенів чи налаштувань бота для керування.';

  @override
  String get chatTicketDraftsTitle => 'Чернетки тікетів із чату';

  @override
  String get chatTicketDraftsDescription =>
      'Чернетка стає тікетом у беклозі, лише коли ви створюєте її тут. Залишені чернетки видаляються через добу.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'З $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Створити тікет';

  @override
  String chatTicketDraftCreated(String key) {
    return 'Створено $key';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Ще не вистачає: $fields. Доки всі поля не заповнено, провайдер у цьому робочому просторі вимкнено. Він не переходить на застосунок цього сервера.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Зміна застосунку виводить із нього всіх у цьому робочому просторі. Вони ввійдуть знову через новий застосунок.';

  @override
  String get workspaceProviderAppKlipyKey => 'Ключ застосунку';

  @override
  String get workspaceProviderAppKlipyHint =>
      'Пошук GIF у цьому робочому просторі використовує цей ключ.';

  @override
  String get settingsWorkspaceIntegrations => 'Інтеграції';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Хостинг коду, завдання, календар, чат і пошук GIF у цьому робочому просторі, а також застосунки, через які вони входять.';

  @override
  String get workspaceConnectDescription =>
      'Які застосунки цей робочий простір використовує для GitHub, Google Календаря, Linear, Slack і пошуку GIF. Якщо адміністратор не обере інше, він слідує за цим сервером.';

  @override
  String get workspaceConnectModeInherit => 'Як на цьому сервері';

  @override
  String get workspaceConnectInheritHosted =>
      'Цей сервер використовує застосунки Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Цей сервер використовує сервер Connect за адресою $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Цей сервер використовує власні застосунки.';

  @override
  String get workspaceConnectInheritUnset =>
      'Власник сервера ще не обрав, тож діють власні застосунки сервера.';

  @override
  String get workspaceConnectOwnHint =>
      'Використовуються лише застосунки цього робочого простору. Додайте кожен нижче, поруч із його провайдером. Провайдер без застосунку тут вимкнено; натомість не використовуються ні застосунки цього сервера, ні Connect.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Лише HTTPS. Адреси в приватній або локальній мережі відхиляються.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL у середовищі цього сервера визначає, куди надсилаються входи, тож цей робочий простір не може вибрати власний Connect. Він може слідувати за цим сервером або використовувати власні застосунки.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Змінити застосунки для входу цього робочого простору?';

  @override
  String get workspaceConnectSwitchBody =>
      'Усім у робочому просторі доведеться знову увійти в GitHub, Linear і Google Календар через нові застосунки. Входи, виконані через поточні застосунки, тут перестануть працювати.';

  @override
  String get workspaceConnectSwitchAction => 'Змінити застосунки';

  @override
  String get workspaceConnectLanesDescription =>
      'Слідує вибору вище. Провайдер ніколи не переходить на інший застосунок.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Застосунок робочого простору';

  @override
  String get workspaceConnectLaneServerOwn => 'Застосунок сервера';

  @override
  String get workspaceGitHubAppTitle => 'Застосунок GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Власний застосунок цього робочого простору діє від імені його репозиторіїв і виконує вхід учасників. Він ніколи не переходить на застосунок цього сервера чи на Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Цей робочий простір використовує застосунок GitHub, який надають його застосунки для входу. Встановіть його на облікові записи, яким належать ваші репозиторії.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'Діє від імені цього робочого простору';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Бот застосунку коментує, переглядає та опитує pull request-и в репозиторіях цього робочого простору.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'Застосунок $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Входи та запити $provider у цьому робочому просторі використовують лише цей застосунок.';
  }

  @override
  String get workspaceGifsTitle => 'GIF-и';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'Пошук GIF використовує ключ Klipy цього робочого простору.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'Пошук GIF використовує ключ Klipy цього сервера.';

  @override
  String get workspaceGifsSourceConnect =>
      'Пошук GIF працює через Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'Пошук GIF вимкнено в цьому робочому просторі.';

  @override
  String openOnForge(String forge) {
    return 'Відкрити в $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Показано перші $count файлів. $forge не показує решту.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Підключіть хостинг коду, щоб завантажити pull request’и';

  @override
  String get connectForgeHint =>
      'Підключіть GitHub, GitLab або Bitbucket у Налаштування → Ви → Профіль';

  @override
  String get addForgeRepoPrompt =>
      'Додайте принаймні один репозиторій на GitHub, GitLab або Bitbucket, щоб бачити pull request’и';

  @override
  String get composePrNoForgeRepo => 'Не вибрано розміщений репозиторій';

  @override
  String get composePrNoForgeRepoHint =>
      'Виберіть робочий простір із репозиторієм на GitHub, GitLab або Bitbucket, щоб відкрити pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Підключіть $forge, щоб відкрити pull request у цьому репозиторії';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Ваш вхід у $provider як $account закінчився. Увійдіть знову.';
  }

  @override
  String get connectionPaused =>
      'Призупинено: служба входу цього робочого простору змінилася';

  @override
  String connectionUnreachable(String provider) {
    return 'Зараз не вдається зв’язатися з $provider. Повторюємо спробу.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Ваш вхід збережено, і він знову запрацює, щойно служба повернеться. Адміністратор робочого простору може перевірити налаштування входу в розділі «Інтеграції».';

  @override
  String get signInErrorAttemptUnknown =>
      'Сервер перезапустився. Почніть вхід знову.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Вхід через $provider не налаштовано для цього робочого простору.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Вхід через $provider налаштовано неправильно: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Цей робочий простір використовує власні застосунки, але застосунку для $provider не має.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Ця збірка не може перевірити Control Center Connect, тому вхід через $provider вимкнено.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Служба входу цього робочого простору змінила ідентифікацію. Адміністратор має це підтвердити.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Зараз не вдається зв’язатися зі службою входу цього робочого простору.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Адресу служби входу цього робочого простору не вказано або вона недійсна.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Оператор сервера закріпив службу входу, тому вибір цього робочого простору не діє.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Служба входу цього робочого простору не підтримує $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Відкрити інтеграції';

  @override
  String get signInOpenServerSettings => 'Відкрити налаштування входу';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Це виконується від вашого імені в $provider, а токен не додано. Додайте його й повторіть спробу.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Від’єднати $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Щоб працювати з репозиторіями $provider, його доведеться під’єднати знову.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return '$provider буде від’єднано лише в цьому робочому просторі. Інші робочі простори збережуть своє підключення.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return '$provider буде від’єднано в усіх робочих просторах, що використовують це підключення.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider від’єднано від цього робочого простору';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider від’єднано від усіх робочих просторів';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Установіть GitHub App у $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Автоматизація не матиме доступу до $repos, доки там не встановлено застосунок.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Додайте $repos до репозиторіїв GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'Застосунок установлено в цьому обліковому записі, але він ще не бачить цих репозиторіїв.';

  @override
  String get repoAccessChooseRepos => 'Вибрати репозиторії';

  @override
  String get repoAccessSuspendedTitle => 'Встановлення GitHub App призупинено';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Автоматизацію для $repos призупинено, доки власник облікового запису не відновить встановлення на GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Автоматизацію призупинено';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Відповідальна за автоматизацію цього робочого простору особа більше не бачить $repos, тож там нічого не виконується від її імені.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Відповідальна за автоматизацію цього робочого простору особа не ввійшла у forge, тож автоматизація для $repos чекає, доки вона ввійде.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Не вдалося перевірити доступ до $repos. Повторюємо спробу.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Попросіть виправити це: $admins.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Попросіть адміністратора робочого простору виправити це.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Увійдіть у $forge, щоб бачити pull requests з інших репозиторіїв: $count',
      one: 'Увійдіть у $forge, щоб бачити pull requests ще з 1 репозиторію',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Приховано репозиторіїв, яких не бачить ваш обліковий запис $forge: $count',
      one:
          '1 репозиторій приховано, бо ваш обліковий запис $forge його не бачить',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Приховано репозиторіїв, до яких у вас немає доступу в цьому робочому просторі: $count',
      one:
          '1 репозиторій приховано, бо у вас немає доступу до нього в цьому робочому просторі',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перевіряємо ваш доступ до інших репозиторіїв: $count…',
      one: 'Перевіряємо ваш доступ ще до 1 репозиторію…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Пов’язано, але автоматизація поки має доступ не всюди';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Установити в іншій організації';

  @override
  String get forgeTokenEmailLabel => 'Email облікового запису Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Введіть адресу електронної пошти вашого облікового запису Atlassian.';

  @override
  String get forgeTokenApiTokenLabel => 'API-токен';

  @override
  String get forgeTokenBitbucketHint =>
      'API-токени Bitbucket працюють разом з email облікового запису Atlassian, який їх створив.';

  @override
  String get automationTokensTitle => 'Токени автоматизації';

  @override
  String get automationTokensRepoHint =>
      'Фонова робота в GitLab і Bitbucket, як-от оновлення pull request, коментарі ШІ-рев\'ю та merge request, про які ніхто не просив, використовує токен доступу бота, а не людини. Власний токен репозиторію має перевагу над токеном робочого простору.';

  @override
  String get automationTokensWorkspaceHint =>
      'Використовується для кожного репозиторію GitLab або Bitbucket у цьому робочому просторі без власного токена автоматизації. Фонова робота там показується як бот цього токена.';

  @override
  String get automationTokenNone =>
      'Немає токена. Автоматизацію тут призупинено.';

  @override
  String get automationTokenFromWorkspace =>
      'Використовує токен робочого простору';

  @override
  String automationTokenActsAs(String name) {
    return 'Діє як $name';
  }

  @override
  String get automationTokenStored => 'Токен доступу додано';

  @override
  String get automationTokenRejected =>
      'Платформа відхилила цей токен. Замініть його.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Токен автоматизації $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Вставте токен доступу проєкту або групи. Потрібні read_api і read_repository; для коментарів, merge request і push додайте api і write_repository. GitLab показує його роботу як бота токена.';

  @override
  String get automationTokenBitbucketHint =>
      'Вставте токен доступу репозиторію, проєкту або робочого простору з читанням репозиторію та записом pull request для коментарів і pull request. Ваш власний API-токен додається в «Ви → Профіль», а не тут.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Токен збережено, але він не може читати $repos. Автоматизація там залишається призупиненою.';
  }

  @override
  String get automationTokenRemoveTitle => 'Видалити токен автоматизації?';

  @override
  String get automationTokenRemoveBody =>
      'Автоматизацію, що залежить від цього токена, буде призупинено, доки не додадуть інший.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Кожен репозиторій $forge без власного токена';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Жоден токен автоматизації не може читати $repos, тому фонову роботу там призупинено.';
  }

  @override
  String get settingsCommitsDescription =>
      'Коміти з роботи, яку ви починаєте, містять ваше ім\'я. Оберіть, кому ще зараховано авторство, і чи показувати на хостингу коду ваші коміти як перевірені.';

  @override
  String get settingsCommitAuthorshipSection => 'Авторство';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Робота, яку ви починаєте';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Ви автор і committer під електронною поштою, яку ваш хостинг коду підтвердив для вашого входу. Сюди входять чати з агентами, конвеєри, які ви запускаєте, і коміти, які ви робите в редакторі.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Автоматичні запуски';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Запуски за розкладом або вебхуком створюють коміти від імені бота і ніколи не підписуються.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Доки ви не ввійдете на хостинг коду в робочому просторі, ваші запуски там створюють коміти від імені бота.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Зазначати Control Center як співавтора';

  @override
  String get settingsCoauthorCreditDescription =>
      'Ваші коміти вказують Control Center (@usectrl) як співавтора, а автоматичні запуски, які ви ввімкнули, вказують вас. Коли вимкнено, жодного рядка не додається.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Налаштування цього робочого простору має перевагу над вашим вибором. Ваші вподобання збережено, але тут вони не діють.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Завантаження налаштувань авторства…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Зазначення співавторів';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Чи містять коміти рядки співавторів: Control Center в комітах учасника, а також учасники, які ввімкнули автоматичний запуск, у його комітах. Вибір тут перевизначає налаштування кожного учасника.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Використовувати вподобання кожного учасника';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Завжди зазначати співавторів';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Ніколи не зазначати співавторів';

  @override
  String get settingsCommitSigningSection => 'Перевірені коміти';

  @override
  String get settingsCommitSigningStatusOn => 'Підписуються';

  @override
  String get settingsCommitSigningStatusOff => 'Не підписуються';

  @override
  String get settingsCommitSigningIntro =>
      'Цей сервер може підписувати ваші коміти вашим власним ключем, тож GitHub і GitLab показуватимуть їх як перевірені. Нічого не підписується, доки ви не створите ключ.';

  @override
  String get settingsCommitSigningCreate => 'Створити ключ підпису';

  @override
  String get settingsCommitSigningCreated =>
      'Ключ підпису створено. Додайте його до свого облікового запису на хостингу коду.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Відкритий ключ';

  @override
  String get settingsCommitSigningKeyCopied => 'Відкритий ключ скопійовано';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Відбиток';

  @override
  String get settingsCommitSigningCreatedLabel => 'Створено';

  @override
  String get settingsCommitSigningAddTitle =>
      'Додайте його до свого облікового запису на хостингу коду';

  @override
  String get settingsCommitSigningAddDescription =>
      'Коміт показується як перевірений, лише доки ви також увійшли на цей хостинг коду в робочому просторі, тож хостинг підтверджує вашу електронну пошту.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Встановіть Key type у значення Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Встановіть Usage type у значення Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Коміти в Bitbucket не підписуються. Не додавайте цей ключ до свого облікового запису Bitbucket: SSH-ключ там також є входом.';

  @override
  String get settingsCommitSigningUnsupported => 'Не підтримується';

  @override
  String get settingsCommitSigningTrustTitle => 'Чому ви довіряєте';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Закритий ключ ніколи не покидає цей сервер.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Той, хто керує цим сервером, може підписувати коміти від вашого імені, доки ключ є у вашому обліковому записі на хостингу коду.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'На GitHub коміти, які вже показано як перевірені, лишаються перевіреними після видалення ключа.';

  @override
  String get settingsCommitSigningDelete => 'Видалити ключ';

  @override
  String get settingsCommitSigningDeleteTitle => 'Видалити ваш ключ підпису?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Відтепер ваші коміти не підписуються. Ключ лишається у ваших облікових записах на хостингу коду, доки ви не видалите його там.';

  @override
  String get settingsCommitSigningDeleted => 'Ключ підпису видалено';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Не вдалося завантажити ваш ключ підпису: $error';
  }

  @override
  String get accountProfileTitle => 'Профіль';

  @override
  String get accountProfileDescription =>
      'Хто ви в кожному робочому просторі та які у вас є власні облікові записи для хостингу коду, тікетингу, календаря й чату.';

  @override
  String get accountSectionTitle => 'Обліковий запис';

  @override
  String get accountSectionDescription =>
      'Ваше ім\'я користувача та ім\'я йдуть за вами в кожен робочий простір. Робочий простір може показувати інше ім\'я чи електронну пошту: задайте це в Робочий простір → Профіль і ідентичність.';

  @override
  String accountLoadFailed(String error) {
    return 'Не вдалося завантажити ваш профіль: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Ім\'я, яке люди бачать у ваших повідомленнях і рев\'ю.';

  @override
  String get accountDisplayNameRequired => 'Введіть відображуване ім\'я.';

  @override
  String get accountFieldCannotBeCleared =>
      'Це можна змінити, але не можна видалити.';

  @override
  String get accountAvatarLabel => 'Зображення';

  @override
  String get accountAvatarHint =>
      'Посилання на квадратне зображення, що починається з https://.';

  @override
  String get accountAvatarInvalid =>
      'Використайте посилання, що починається з https://.';

  @override
  String get usernameLabel => 'Ім\'я користувача';

  @override
  String get usernameRule =>
      'Від 2 до 32 символів: малі літери, цифри, крапки, дефіси або підкреслення. Люди згадують вас за ним.';

  @override
  String get usernameAvailable => 'Вільно.';

  @override
  String usernameAvailableAs(String username) {
    return 'Вільно. Буде збережено як $username.';
  }

  @override
  String get usernameInvalid =>
      'Використайте від 2 до 32 символів: малі літери, цифри, “.”, “_” або “-”, починаючи й закінчуючи літерою чи цифрою.';

  @override
  String get usernameReserved => 'Це ім\'я користувача зарезервовано.';

  @override
  String get usernameTaken => 'Це ім\'я користувача вже зайняте.';

  @override
  String get usernameCheckFailed =>
      'Зараз не вдалося перевірити це ім\'я. Ви все одно можете зберегти; рішення ухвалює сервер.';

  @override
  String get linkedAccountsTitle => 'Підключені облікові записи';

  @override
  String get linkedAccountsIdentityProvider => 'Постачальник ідентифікації';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Потрібен вхід';

  @override
  String get linkedAccountStatusPaused => 'Призупинено';

  @override
  String get linkedAccountStatusUnreachable => 'Недоступний';

  @override
  String get ssoIdentityDescription =>
      'Провайдер ідентифікації, через який входить ваш обліковий запис. Керує ним той, хто адмініструє цей сервер.';

  @override
  String get settingsAccountsDescription =>
      'Облікові записи, які ви підключили для себе. Control Center діє від вашого імені через них, і зміни в них стосуються лише вас.';

  @override
  String get accountReachServer =>
      'Використовується в кожному робочому просторі цього сервера.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Використовується лише в $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub використовується лише в $workspace, який має власні застосунки для входу. GitLab і Bitbucket використовуються в кожному робочому просторі цього сервера.';
  }

  @override
  String get yourAccountLabel => 'Ваш обліковий запис';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Ваш обліковий запис: $status. Відкриває Ви → Профіль.';
  }

  @override
  String get yourForgeAccountNone =>
      'Обліковий запис хостингу коду не підключено';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Обліковий запис $provider не підключено';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Обліковий запис $provider не прив’язано';
  }

  @override
  String get demoUnavailableAccount =>
      'Ви тимчасовий гість у демо, тож облікового запису для змін немає: ні імені користувача, профілю, ні підключених облікових записів.';

  @override
  String get onboardingStepYou => 'Ви';

  @override
  String get onboardingYouTitle => 'Оберіть ім\'я користувача';

  @override
  String get onboardingYouSubtitle =>
      'Ім\'я користувача — це те, як люди згадують вас і як позначається ваша робота. Ви можете змінити його й відображуване ім\'я пізніше в Налаштування → Ви → Профіль.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Назвіть свій перший робочий простір: проєкт, команду або ініціативу. Логотип можна додати зараз, а репозиторії пов’язати пізніше в Налаштування → Робочий простір → Репозиторії.';

  @override
  String get onboardingSandboxSubtitle =>
      'Агенти працюють у пісочниці, тож не можуть торкатися решти вашого комп’ютера. Можна пропустити цей крок і ввімкнути його пізніше в Налаштування → Сервер → Пісочниця.';

  @override
  String get onboardingVoiceSubtitle =>
      'Виберіть модель мовлення та встановіть її, щоб диктувати повідомлення в поле введення. Parakeet TDT v3, рекомендована модель, швидка й багатомовна, і працює на вашому сервері. Можна пропустити цей крок і ввімкнути його пізніше в Налаштування → Сервер → Моделі голосу та зустрічей.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Цей обліковий запис $provider уже підключено до іншої людини на цьому сервері. Увійдіть з іншим обліковим записом $provider.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Токен спливає $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Токен сплив $date. Вставте новий, щоб продовжувати роботу.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'Не вдалося звернутися до $forge, щоб перевірити цей токен. Спробуйте за хвилину.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge не приймає цей токен. Перевірте, чи скопійовано його повністю і чи його не відкликано.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Це не особистий токен. Вставте особистий токен доступу зі свого облікового запису $forge, а не токен проєкту, групи, робочого простору чи бота.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'У цього токена немає області $scope, яка потрібна для рецензування та коментарів. Створіть токен, що її містить.';
  }

  @override
  String get personTokenExpired =>
      'Цей токен сплив. Створіть новий і вставте його сюди.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Агенти, яких ви запускаєте, можуть створювати коміти, підписані від вашого імені, у будь-якому репозиторії, де вони працюють. Видалення ключа тут зупиняє це одразу: запуски, що вже тривають, більше нічого не підписують.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Ключ не замінено, і нічого не змінилося: $error Спробуйте ще раз.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Ви ще не в робочому просторі';

  @override
  String get noWorkspaceInviteBody =>
      'Адміністратор робочого простору має запросити вас, або власник сервера може створити для вас робочий простір. Він відкриється тут, щойно вас додадуть.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Ви ввійшли як $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Перевірити ще раз';

  @override
  String get noWorkspaceSignOut => 'Вийти';

  @override
  String get workspaceCreateOwnerOnly =>
      'Створювати робочі простори може лише власник сервера. Попросіть його створити один або попросіть адміністратора робочого простору запросити вас.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo немає в жодному з ваших робочих просторів, а ви не в робочому просторі, до якого його можна додати. Попросіть адміністратора робочого простору запросити вас.';
  }

  @override
  String get serverOwnerOnly => 'Лише власник сервера може це зробити';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Повний редактор працює на машині самого сервера, тож відкрити його може лише власник сервера. Ви все ще можете відкривати й редагувати файли в Explorer.';

  @override
  String get terminalSandboxedBadge => 'У пісочниці';

  @override
  String get terminalSandboxedHint =>
      'Працює в пісочниці всередині папок цього робочого простору, тож деякі інструменти та шляхи хоста тут недоступні.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Оболонка хоста працює на сервері без пісочниці, тож відкрити її може лише власник сервера. Звичайний термінал працює в пісочниці.';

  @override
  String get terminalOutsideWorkspace =>
      'Термінал можна відкрити лише всередині папок цього робочого простору.';

  @override
  String get environmentHostOwnerOnly =>
      'Лише власник сервера може зберегти або схвалити середовище, яке працює на хості сервера. Адміністратор робочого простору може користуватися тим, що працює в rig.';

  @override
  String get settingsCommitsNoHooks =>
      'Коміти, які ви робите в редакторі застосунку, не запускають Git-хуки з репозиторію, як git commit --no-verify: сервер запускає Git на власному хості, в дереві, яке можуть змінювати агенти та pull requests.';

  @override
  String get mcpTokenDescription =>
      'MCP-клієнти надсилають цей токен з кожним запитом як заголовок Authorization: Bearer. Сервер створює його під час першого запуску; його можна замінити, але не видалити.';

  @override
  String get mcpShowToken => 'Показати токен';

  @override
  String get mcpHideToken => 'Приховати токен';

  @override
  String get mcpRotateToken => 'Замінити токен';

  @override
  String get mcpRotateTokenTitle => 'Замінити токен MCP?';

  @override
  String get mcpRotateTokenBody =>
      'Сервер одразу переходить на новий токен. Кожен MCP-клієнт, що досі використовує поточний, отримає відмову, доки ви не дасте йому новий.';

  @override
  String get mcpTokenRotated =>
      'Токен замінено. Передайте новий вашим MCP-клієнтам.';

  @override
  String get mcpOwnerOnlyTitle =>
      'Кінцева точка MCP призначена для власника сервера';

  @override
  String get mcpOwnerOnlyBody =>
      'Її токен відкриває кожен інструмент на цьому сервері, тож лише власник сервера може його бачити, замінювати або запускати й зупиняти кінцеву точку.';

  @override
  String get activityRotatedMcpToken => 'Замінено токен MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect не зміг вивести старий ключ з обігу';

  @override
  String get connectRotateKeyForceBody =>
      'Нічого не змінено. Якщо замінити все одно, цей сервер отримає новий ключ, але стара ідентичність у цьому Connect лишиться чинною, доки не спливуть її входи.';

  @override
  String get connectRotateKeyAnyway => 'Замінити все одно';

  @override
  String get settingsAuditLog => 'Журнал аудиту';

  @override
  String get settingsAuditLogDescription =>
      'Хто що змінив, де і чим це закінчилося — на сервері та в кожному робочому просторі, яким ви керуєте. Серверні операції фіксують назви аргументів, а не їхні значення.';

  @override
  String get auditLogNoAccessTitle => 'Лише для адміністраторів';

  @override
  String get auditLogNoAccess =>
      'Журнал аудиту охоплює сервер і робочі простори, якими ви керуєте. Ви не керуєте жодним робочим простором, тож показувати нічого.';

  @override
  String get auditLogSourceServer => 'Сервер';

  @override
  String get auditLogSourceWorkspace => 'Робочий простір';

  @override
  String get auditLogAddFilter => 'Фільтр';

  @override
  String get auditLogFilterOptionsHint => 'Фільтр…';

  @override
  String get auditLogFilterActor => 'Користувач';

  @override
  String get auditLogFilterSource => 'Робочий простір';

  @override
  String get auditLogFilterOutcome => 'Результат';

  @override
  String get auditLogFilterTime => 'Час';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Успішно';

  @override
  String get auditLogOutcomeDenied => 'Відхилено';

  @override
  String get auditLogOutcomeFailed => 'Помилка';

  @override
  String get auditLogTimeAtOrAfter => 'Не раніше';

  @override
  String get auditLogTimeAfter => 'Після';

  @override
  String get auditLogTimeBefore => 'До';

  @override
  String get auditLogTimeAtOrBefore => 'Не пізніше';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Час $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 годину тому';

  @override
  String get auditLogTimePresetDay => '24 години тому';

  @override
  String get auditLogTimePresetWeek => '7 днів тому';

  @override
  String get auditLogTimePresetMonth => '30 днів тому';

  @override
  String get auditLogTimeExact => 'Точний час';

  @override
  String get auditLogTimeInvalid => 'Введіть YYYY-MM-DD, за бажанням з HH:MM';

  @override
  String get auditLogTimeAdd => 'Додати';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo тепер вказує на інший репозиторій';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Цей шлях тепер вказує на інший репозиторій на $forge. Перепідключіть його, щоб продовжувати користуватися ним.';
  }

  @override
  String get repoRelink => 'Перепідключити';

  @override
  String repoRelinked(String repo) {
    return 'Перепідключено $repo.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Цей шлях тепер вказує на інший репозиторій. Адміністратор робочого простору має перепідключити його, перш ніж ним можна буде користуватися.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Ваш обліковий запис $forge не може читати цей репозиторій.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Не вдалося підтвердити ваш доступ до $forge. Спробуйте ще раз.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Ваш обліковий запис на хостингу коду не може читати цей репозиторій.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Не вдалося підтвердити ваш доступ на хостингу коду. Спробуйте ще раз.';

  @override
  String get repoPathHostPath =>
      'Лише власник сервера може прив\'язати папку поза сховищем цього робочого простору.';

  @override
  String get repoPathMissing => 'На сервері за цим шляхом нічого немає.';

  @override
  String get repoPathDataDir =>
      'Репозиторій не може вказувати на папку даних сервера.';

  @override
  String get repoPathWorkspaceRoot =>
      'Репозиторієм не може бути власна папка робочого простору.';

  @override
  String get repoPathOriginMismatch =>
      'Джерело (origin) цієї папки — інший репозиторій.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Збережено. Їм потрібно ввійти на $forge, перш ніж вони зможуть відкрити цей репозиторій.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Збережено. Їхній обліковий запис $forge поки не може читати цей репозиторій, тож він для них прихований.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Збережено. Зараз не вдалося підтвердити їхній доступ до $forge.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo не прив\'язано в жодному з ваших робочих просторів. Попросіть власника сервера додати його.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Власник сервера додає репозиторії з папок сервера.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Цю адресу ввели лише ви. Вхід через єдиний вхід не зіставить її, доки власник сервера її не підтвердить.';

  @override
  String get settingsServerPeople => 'Люди';

  @override
  String get settingsServerPeopleDescription =>
      'Усі, хто має обліковий запис на цьому сервері, і чи підтверджено їхню електронну адресу.';

  @override
  String get serverPeopleLabel => 'Облікові записи';

  @override
  String get serverPeopleOwnerOnly =>
      'Лише власник сервера може бачити облікові записи всіх людей і підтверджувати електронні адреси.';

  @override
  String get serverPeopleEmailNotConfirmed =>
      'Електронну пошту не підтверджено';

  @override
  String get serverPeopleConfirmEmail => 'Підтвердити електронну пошту';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Підтвердити, що $email належить $name? Вхід через єдиний вхід зіставлятиме цю адресу з їхнім обліковим записом.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'Підтверджено $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Агентам потрібна пісочниця на цьому сервері';

  @override
  String get runSandboxUnavailable =>
      'На цьому сервері немає пісочниці, тож тут агенти можуть запускатися лише власником. Власник може встановити пісочницю або вимкнути її для всіх.';

  @override
  String get repoPathIssueHostPath =>
      'Ця папка поза сховищем робочого простору. Підтвердьте, що цей сервер може її використовувати.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Ця папка поза сховищем робочого простору. Підтвердити її може лише власник сервера.';

  @override
  String get repoPathIssueMissing =>
      'На сервері за цим шляхом більше нічого немає. Видаліть цей репозиторій і додайте його знову з поточної папки.';

  @override
  String get repoPathIssueUnusable =>
      'Цю папку не можна використати як репозиторій. Видаліть її й додайте репозиторій з іншої папки.';

  @override
  String get repoPathConfirm => 'Підтвердити';

  @override
  String get repoPathConfirmAll => 'Підтвердити все';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count папки знаходяться поза сховищем робочого простору',
      many: '$count папок знаходяться поза сховищем робочого простору',
      few: '$count папки знаходяться поза сховищем робочого простору',
      one: '1 папка знаходиться поза сховищем робочого простору',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Підтвердіть, що цей сервер може їх використовувати. Кожен репозиторій перевіряється знову з вашим доступом.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Увійдіть на $provider, щоб побачити код цього репозиторію.';
  }

  @override
  String get repoCodeSignIn => 'Увійти';

  @override
  String get ideContentSearchFailed => 'Не вдалося шукати у файлах';

  @override
  String get ideWorktreeFileUnavailable =>
      'Цей файл недоступний у цьому worktree.';

  @override
  String get ideChangesLoadFailed => 'Не вдалося завантажити зміни';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Цей шлях тепер вказує на інший репозиторій на $forge. Адміністратор робочого простору має перепідключити його, перш ніж ним можна буде користуватися.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Відновлювати резервні копії може лише власник сервера. Ви все ще можете їх завантажити.';

  @override
  String get terminalReadOnlyBadge => 'Лише читання';

  @override
  String get terminalReadOnlyHint =>
      'Ви можете дивитися цей термінал. Вводити в нього, змінювати його розмір або зупиняти можна лише з доступом на запис до кожного репозиторію в цій розмові.';

  @override
  String get environmentOperateNeedsWrite =>
      'Ви можете дивитися це середовище. Запуск, зупинка або перезапуск потребують доступу на запис до кожного репозиторію в розмові.';

  @override
  String get environmentHostApprovalOwner =>
      'Працює на цьому сервері. Схваліть, щоб дозволити запуск.';

  @override
  String get environmentHostApprovalMember =>
      'Працює на цьому сервері. Власник сервера має схвалити його, перш ніж він зможе запуститися.';

  @override
  String get environmentHostApprove => 'Схвалити';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Схваліть як адміністратор робочого простору: лише копія адміністратора показує секретні значення, а схвалення зберігає їх назад.';

  @override
  String get environmentHostUnapproved =>
      'Власник сервера ще не схвалив це середовище, тож воно не може працювати на цьому сервері.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Ви ще не схвалили це середовище. Воно працює на цьому сервері, тож запуститься, щойно ви схвалите його визначення.';

  @override
  String get environmentHostApprovalReview => 'Переглянути й схвалити';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Увійдіть на $provider, щоб відкрити цей простір.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Ваш обліковий запис $forge не може читати один із репозиторіїв, які використовує цей простір.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Ваш обліковий запис на хостингу коду не може читати один із репозиторіїв, які використовує цей простір.';

  @override
  String get spaceAccessNoGrant =>
      'У вас немає права читання на один із репозиторіїв, які використовує цей простір. Адміністратор робочого простору може його надати.';

  @override
  String get spaceAccessFailed => 'Не вдалося відкрити цей простір.';

  @override
  String get contextExplorerRefused =>
      'Розбивка контексту недоступна в цій сесії.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Прив\'язаний репозиторій потребує і власника, і назви репозиторію.';

  @override
  String get repoCodeNoReadGrant =>
      'У вас немає доступу на читання до цього репозиторію. Адміністратор робочого простору може його надати.';

  @override
  String get repoCodeNoWriteGrant =>
      'Ви можете читати цей репозиторій, але не можете його змінювати. Адміністратор робочого простору може надати доступ на запис.';

  @override
  String get repoCodeNoReviewGrant =>
      'Ви можете читати цей репозиторій, але не можете його рецензувати. Адміністратор робочого простору може надати доступ на рецензування.';

  @override
  String get rigWatchOnlyBadge => 'Лише перегляд';

  @override
  String get rigWatchOnlyHint =>
      'Ви можете дивитися на цю машину. Керування нею, пересилання її портів, вставлення в неї та перетягування файлів на неї потребують доступу на запис до всіх репозиторіїв у цьому просторі.';

  @override
  String get rigStartNeedsWrite =>
      'Щоб запустити машину тут, потрібен доступ на запис до всіх репозиторіїв у цьому просторі. Адміністратор робочого простору може його надати.';

  @override
  String get rigViewRefused =>
      'Ви не можете переглянути цю машину. Вона належить до простору, на читання якого у вас немає доступу.';

  @override
  String get rigPortsWatchOnly =>
      'Щоб змінювати ці порти, потрібен доступ на запис до всіх репозиторіїв у цьому просторі.';

  @override
  String get rigHolderOnly =>
      'Керувати цією машиною може лише той, для кого її відкрили. Вона використовує його власні входи в сервіси.';

  @override
  String get rigHolderOnlyHint =>
      'Ви можете дивитися на цю машину. Вона використовує входи в сервіси того, для кого її відкрили, тож лише він може керувати нею, пересилати її порти, вставляти в неї дані або перетягувати на неї файли.';

  @override
  String get refusalStorageBusy =>
      'База даних сервера зараз зайнята. Спробуйте ще раз за мить.';

  @override
  String get refusalStorageFull =>
      'На диску сервера закінчилося місце, тому нічого не можна зберегти. Власник сервера має звільнити місце.';

  @override
  String get refusalStorageDamaged =>
      'Дані цього робочого простору пошкоджено. Власник сервера має відновити їх із резервної копії.';

  @override
  String get refusalStorageReadOnly =>
      'Цей робочий простір доступний лише для читання, доки власник сервера не відновить його з резервної копії, тому зміни не можна зберегти.';

  @override
  String get refusalStorageNewerSchema =>
      'Ці дані записала новіша версія сервера. Оновіть сервер і спробуйте ще раз.';

  @override
  String get refusalStorageForeignFile =>
      'Сервер знайшов файл бази даних, який не записував. Власник сервера має перевірити папку даних сервера.';

  @override
  String get refusalWorkspaceDeleted => 'Цей робочий простір видалено.';

  @override
  String get refusalIdempotencyInProgress =>
      'Цей запит ще обробляється. Дочекайтеся завершення, а потім перевірте результат.';

  @override
  String get refusalImportMissingSource =>
      'На сервері за цим шляхом немає файлу. Нічого не було замінено.';

  @override
  String get refusalImportDamaged =>
      'Цей файл пошкоджено, тож його не можна відновити. Нічого не було замінено.';

  @override
  String get refusalImportChecksumMismatch =>
      'Цей файл не збігається з контрольною сумою, яку записала його резервна копія, тож його могли змінити або пошкодити. Нічого не було замінено.';

  @override
  String get refusalImportNewerSchema =>
      'Цей файл записала новіша версія сервера. Щоб його відновити, оновіть сервер. Нічого не було замінено.';

  @override
  String get refusalImportForeignFile =>
      'Цей файл не є базою даних робочого простору. Нічого не було замінено.';

  @override
  String get refusalImportSchemaMismatch =>
      'Цей файл не вдалося привести до формату бази даних цього сервера. Нічого не було замінено.';

  @override
  String get refusalImportRouteConflict =>
      'Цей файл містить посилання, які належать іншому робочому простору на цьому сервері, і його відновлення відібрало б їх. Нічого не було замінено.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Цей робочий простір доступний лише для читання';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Його дані не пройшли перевірку цілісності, тож зміни не можна зберегти. Усе ще можна читати. Власник сервера може відновити його з резервної копії.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Його дані не пройшли перевірку цілісності, тож зміни не можна зберегти. Усе ще можна читати. Відновіть його з резервної копії, щоб знову можна було вносити зміни.';

  @override
  String get workspaceReadOnlyBannerAction => 'Відкрити резервні копії';

  @override
  String get serverNoticesLabel => 'Потребує вашої уваги';

  @override
  String get serverNoticeReadOnlyStatus => 'Лише читання';

  @override
  String serverNoticeSince(String time) {
    return 'Від $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Його база даних не пройшла перевірку цілісності, тож вона працює лише для читання і відхиляє будь-які зміни. Відновіть її з резервної копії зі списків нижче; її остання робоча копія зберігається, доки ви цього не зробите.';

  @override
  String get serverNoticeDetails => 'Подробиці';

  @override
  String get backupSnapshotUnverified => 'Не перевірено';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Цей знімок не можна перевірити. Його не було завершено, або він створений раніше, ніж знімки почали записувати контрольні суми, тож ним не можна відновити всю інсталяцію. Файли робочого простору, що в ньому є, можна відновити по одному.';

  @override
  String get backupSnapshotLastGoodCopy => 'Остання робоча копія';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Зберігається, бо містить останню робочу копію пошкодженого робочого простору. Очищення не чіпатиме її, доки цей робочий простір не буде відновлено.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Це остання робоча копія пошкодженого робочого простору. Якщо її видалити, більше не буде нічого, з чого можна відновити цей робочий простір.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count дозволів утримано для перегляду. Їх видно вгорі цієї сторінки.',
      many:
          '$count дозволів утримано для перегляду. Їх видно вгорі цієї сторінки.',
      few:
          '$count дозволи утримано для перегляду. Їх видно вгорі цієї сторінки.',
      one: '1 дозвіл утримано для перегляду. Його видно вгорі цієї сторінки.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Утримано з відновлених копій';

  @override
  String get importHoldsExplainer =>
      'Відновлена копія сама по собі нічого не може надати на цьому сервері. Ці дозволи в ній були: прийміть один, щоб надати його знову, або відхиліть, щоб відкинути.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Агенти можуть це робити без схвалення: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Агенти можуть це робити, щойно особа схвалить: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Запуск команд, що починаються з $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Скрізь у цьому робочому просторі';

  @override
  String importHoldScopeSpace(String space) {
    return 'У просторі $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Для агента $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Пісочниці можуть запускати $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person може змінювати $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person може переглядати pull requests у $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person отримує доступ рівня $level до $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person отримує роль $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Відкрите запрошення приєднатися з роллю $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Відкрите запрошення приєднатися з роллю $role і доступом на перегляд або запис до $count репозиторіїв',
      many:
          'Відкрите запрошення приєднатися з роллю $role і доступом на перегляд або запис до $count репозиторіїв',
      few:
          'Відкрите запрошення приєднатися з роллю $role і доступом на перегляд або запис до $count репозиторіїв',
      one:
          'Відкрите запрошення приєднатися з роллю $role і доступом на перегляд або запис до 1 репозиторію',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Дозвіл, який ця версія застосунку не може описати';

  @override
  String importHoldRestoredAt(String time) {
    return 'Відновлено $time';
  }

  @override
  String get importHoldAccept => 'Прийняти';

  @override
  String get importHoldDismiss => 'Відхилити';

  @override
  String get importHoldAcceptTitle => 'Надати цей дозвіл?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nПрийняття одразу надає його на сервері.';
  }

  @override
  String get importHoldAccepted => 'Дозвіл надано.';

  @override
  String get importHoldNotApplied =>
      'Нічого не надано: особи або об\'єкта, для якого він був, більше немає в цьому робочому просторі.';

  @override
  String get mcpWorkspaceServers => 'MCP-сервери робочого простору';

  @override
  String get mcpWorkspaceServersDescription =>
      'Кожен запуск агента в цьому робочому просторі отримує інструменти цих серверів, як у Claude Code, так і у вбудованому harness. Control Center підключається до кожного сервера і передає його інструменти далі.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Лише адміністратори робочого простору можуть бачити та змінювати MCP-сервери цього робочого простору.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'MCP-сервери робочого простору недоступні на підключеному сервері.';

  @override
  String get mcpWorkspaceServersEmpty =>
      'Ще немає MCP-серверів робочого простору';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Додайте сервер, щоб кожен запуск агента в цьому робочому просторі отримав його інструменти.';

  @override
  String get mcpAddServer => 'Додати сервер';

  @override
  String get mcpStatusAwaitingApproval => 'Очікує підтвердження';

  @override
  String get mcpPublicAddressesOnly => 'Лише публічні адреси';

  @override
  String get mcpApproveServer => 'Підтвердити';

  @override
  String get mcpApprovalStdioOwner =>
      'Цей сервер запускає команду на хості сервера від імені користувача сервера. Він не запуститься, доки ви його не підтвердите.';

  @override
  String get mcpApprovalStdioMember =>
      'Цей сервер запускає команду на хості сервера, тож він не запуститься, доки власник сервера його не підтвердить.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Цей сервер може звертатися лише до публічних адрес. Підтвердьте його, щоб він міг звертатися й до приватної мережі хоста, наприклад localhost і локальної мережі.';

  @override
  String get mcpApprovalRemoteMember =>
      'Цей сервер може звертатися лише до публічних адрес, доки власник сервера його не підтвердить.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Вбудований MCP-сервер Control Center і MCP-сервери, інструменти яких отримують запуски агентів у цьому робочому просторі.';

  @override
  String get mcpPersonalServers => 'Ваші MCP-сервери';

  @override
  String get mcpPersonalServersDescription =>
      'Лише ви бачите ці сервери, і лише запуски агентів, які ви починаєте в цьому робочому просторі, отримують їхні інструменти.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Ваші власні MCP-сервери недоступні на підключеному сервері.';

  @override
  String get mcpPersonalServersEmpty => 'Ще немає ваших MCP-серверів';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Додайте сервер, щоб запуски агентів, які ви починаєте в цьому робочому просторі, отримали його інструменти.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Його використовують лише запуски агентів, які ви починаєте в цьому робочому просторі. Як власник сервера, ви підтверджуєте його, коли зберігаєте.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Його використовують лише запуски агентів, які ви починаєте в цьому робочому просторі. Він звертається лише до публічних адрес.';

  @override
  String get mcpServerSignInNeeded =>
      'Увійдіть, щоб використовувати інструменти цього сервера.';

  @override
  String get mcpServerSignIn => 'Увійти';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Вхід до $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count спроби.',
      many: 'Залишилося $count спроб.',
      few: 'Залишилося $count спроби.',
      one: 'Залишилася $count спроба.',
    );
    return 'Це не той код, який показав ваш браузер. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Це зайняло забагато часу, вхід відхилено або введено забагато неправильних кодів. Почніть знову, щоб отримати нову сторінку входу.';

  @override
  String get mcpServerSignInStartAgain => 'Почати знову';

  @override
  String mcpServerSignedIn(String name) {
    return 'Вхід до $name виконано.';
  }

  @override
  String get mcpRemoveServer => 'Видалити сервер';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Запуски агентів втратять інструменти цього сервера, а його збережені секретні значення буде видалено.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Увімкнути або вимкнути $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Додати MCP-сервер';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Редагувати $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Літери, цифри, дефіси та підкреслення. Агенти бачитимуть його інструменти під цією назвою.';

  @override
  String get mcpServerNameInvalid =>
      'Використовуйте до 24 літер, цифр, дефісів або підкреслень, починаючи з літери чи цифри.';

  @override
  String get mcpServerNameTaken => 'Інший сервер тут уже має таку назву.';

  @override
  String get mcpServerTransportLabel => 'Транспорт';

  @override
  String get mcpServerTransportStdio => 'Команда';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Команда';

  @override
  String get mcpServerCommandRequired => 'Введіть команду для запуску.';

  @override
  String get mcpServerArgsLabel => 'Аргументи';

  @override
  String get mcpServerArgsHelper => 'Один аргумент у рядку.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Введіть URL http або https без імені користувача, пароля та #fragment.';

  @override
  String get mcpServerEnvLabel => 'Змінні середовища';

  @override
  String get mcpServerHeadersLabel => 'Заголовки';

  @override
  String get mcpServerOauthClientTitle => 'OAuth-клієнт';

  @override
  String get mcpServerOauthClientDescription =>
      'Лише для сервера, який дозволяє входити тільки клієнтам, зареєстрованим у ньому заздалегідь. Залиште поле порожнім, і Control Center зареєструється сам.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Секрет збережено. Введіть новий, щоб замінити його.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Введіть ID клієнта без пробілів. Секрет клієнта потребує ID клієнта.';

  @override
  String get mcpServerRegistrationRefused =>
      'Цей сервер дозволяє входити лише клієнтам, зареєстрованим у ньому заздалегідь. Відредагуйте сервер і введіть ID клієнта OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'Значення зберігаються як секрети й більше ніколи не показуються.';

  @override
  String get mcpServerHeadersExample =>
      'Наприклад, заголовок Authorization з bearer-токеном.';

  @override
  String get mcpServerEnvAdd => 'Додати змінну';

  @override
  String get mcpServerHeaderAdd => 'Додати заголовок';

  @override
  String get mcpServerSecretValueHint => 'Значення';

  @override
  String get mcpServerSecretNewValueHint => 'Нове значення';

  @override
  String get mcpServerSecretReplace => 'Замінити значення';

  @override
  String get mcpServerSecretUndo => 'Скасувати';

  @override
  String get mcpServerSecretRemovedOnSave => 'Буде видалено під час збереження';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name — недійсна назва змінної. Використовуйте літери, цифри та підкреслення, не починаючи з цифри.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name не можна встановити. Використайте дійсну назву заголовка, яким з’єднання не керує само.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Зміна транспорту видаляє збережені значення.';

  @override
  String get mcpServerEnabledDescription =>
      'Коли вимкнено, сервер не запускається, а агенти не бачать його інструментів.';

  @override
  String get mcpServerEditorStdioMember =>
      'Він працює на хості сервера, тож не запуститься, доки власник сервера його не підтвердить. Зміна способу запуску потребує нового підтвердження.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Він звертається лише до публічних адрес, доки власник сервера його не підтвердить. Зміна способу підключення потребує нового підтвердження.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Він працює на хості сервера від імені користувача сервера. Збереження його підтверджує.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Збереження підтверджує його доступ і до приватної мережі хоста.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center не зміг зберегти цей сервер. Перевірте його налаштування та спробуйте ще раз.';

  @override
  String get mcpServerNotFound =>
      'Цього сервера більше не існує. Можливо, його видалив хтось інший.';

  @override
  String get scriptToolCalls => 'Виклики інструментів';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count виклику',
      many: '$count викликів',
      few: '$count виклики',
      one: '1 виклик',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count виконується';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count успішно';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count зі збоєм';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count заборонено';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count скасовано';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count у черзі';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count пропущено';
  }

  @override
  String get scriptStepQueued => 'У черзі';

  @override
  String get scriptStepSkipped => 'Пропущено';

  @override
  String get scriptGroupLoop => 'Цикл';

  @override
  String get scriptGroupEach => 'Для кожного';

  @override
  String get scriptGroupParallel => 'Паралельно';

  @override
  String get scriptGroupFunction => 'Функція';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показати ще $count виклику',
      many: 'Показати ще $count викликів',
      few: 'Показати ще $count виклики',
      one: 'Показати ще $count виклик',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Виклики, не розміщені у скрипті';

  @override
  String get scriptToolComputed => 'Інструмент';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'Скрипт';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рядка',
      many: '$count рядків',
      few: '$count рядки',
      one: '1 рядок',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Виконується';

  @override
  String get scriptStateCompleted => 'Завершено';

  @override
  String get scriptStateFailed => 'Збій';

  @override
  String get scriptStateTimedOut => 'Час вичерпано';

  @override
  String get scriptStateCancelled => 'Скасовано';

  @override
  String get scriptStateMemoryExceeded => 'Нестача пам’яті';

  @override
  String get scriptStateOutputExceeded => 'Забагато виводу';

  @override
  String get scriptStateSandboxError => 'Помилка пісочниці';

  @override
  String get scriptStateRefused => 'Відхилено';

  @override
  String get transcriptToolDenied => 'Заборонено';

  @override
  String get transcriptStatusRunningScript => 'Виконується скрипт…';

  @override
  String get scriptOriginLine => 'Зі скрипта, який запустив агент';

  @override
  String get scriptOriginShow => 'Показати скрипт';

  @override
  String get codeModeTitle => 'Режим коду';

  @override
  String get codeModeSubtitle =>
      'Агенти можуть писати короткі скрипти, які викликають їхні інструменти, замість того щоб викликати їх по одному.';

  @override
  String get codeModeUnavailable => 'Недоступний';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Цей сервер не може виконувати скрипти, тож агенти тут викликають інструменти по одному. Сервер повідомляє: $reason';
  }

  @override
  String get codeModeNoReason => 'причину не вказано.';

  @override
  String get codeModeViewExecutions => 'Переглянути виконання коду';

  @override
  String get codeModeLimitsLabel => 'Ліміти';

  @override
  String get codeModeLimitsSubtitle =>
      'Як довго і як далеко може зайти один скрипт. Типові значення підходять більшості робочих просторів.';

  @override
  String get codeModeLimitsDisclosure => 'Налаштувати ліміти';

  @override
  String get codeModeLimitsAtDefaults => 'Типові';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зміненого',
      many: '$count змінених',
      few: '$count змінені',
      one: '1 змінений',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Повернути типові';

  @override
  String get codeModeLimitWallClock => 'Час на скрипт';

  @override
  String get codeModeLimitWallClockHelp =>
      'Час очікування людини не враховується.';

  @override
  String get codeModeLimitCpu => 'Час процесора';

  @override
  String get codeModeLimitCpuHelp =>
      'Час, який сам скрипт витрачає на обчислення.';

  @override
  String get codeModeLimitHeap => 'Пам’ять';

  @override
  String get codeModeLimitHeapHelp =>
      'Пам’ять, яку скрипт може використовувати під час роботи.';

  @override
  String get codeModeLimitNestedCalls => 'Виклики інструментів на скрипт';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Виклики понад цей ліміт відхиляються, і скрипт отримує пояснення.';

  @override
  String get codeModeLimitInFlight => 'Викликів одночасно';

  @override
  String get codeModeLimitInFlightHelp =>
      'Скільки викликів інструментів скрипт може виконувати одночасно.';

  @override
  String get codeModeLimitOutputTokens => 'Вивід, який читає агент';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Довгий вивід скорочується; решту агент може запросити.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Типово $defaultValue. Від $min до $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Введіть ціле число від $min до $max.';
  }

  @override
  String get codeModeSuffixSeconds => 'с';

  @override
  String get codeModeSuffixMebibytes => 'МіБ';

  @override
  String get codeModeSuffixCalls => 'викликів';

  @override
  String get codeModeSuffixTokens => 'токенів';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Цей сервер виконує не більше $count скрипта одночасно, у всіх робочих просторах.',
      many:
          'Цей сервер виконує не більше $count скриптів одночасно, у всіх робочих просторах.',
      few:
          'Цей сервер виконує не більше $count скриптів одночасно, у всіх робочих просторах.',
      one:
          'Цей сервер виконує не більше 1 скрипта одночасно, у всіх робочих просторах.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value мс';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value с';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes хв $seconds с';
  }

  @override
  String get codeModeRefusedLimitUnknown =>
      'Сервер не знає одного з цих лімітів.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Один із цих лімітів виходить за межі, дозволені сервером.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Сервер не розпізнав це налаштування.';

  @override
  String get runsPageTitle => 'Запуски';

  @override
  String get runsPageSubtitle =>
      'Усі запуски агентів у цьому робочому просторі, найновіші спершу: на чому працювали, як завершилися і їхні логи.';

  @override
  String get runsFilterSpace => 'Простір';

  @override
  String get runsFilterConversation => 'Розмова';

  @override
  String get runsFilterRole => 'Роль';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Дочірні розмови для $title';
  }

  @override
  String get runsFilterModel => 'Модель';

  @override
  String get runsFilterStatus => 'Статус';

  @override
  String get runsFilterEndReason => 'Як завершився';

  @override
  String get runsFilterAll => 'Усі';

  @override
  String get runsFilterClear => 'Очистити фільтри';

  @override
  String get runsEmpty => 'Немає відповідних запусків';

  @override
  String get runsEmptyDescription =>
      'Запуски з’являються тут, щойно агент починає роботу.';

  @override
  String get runsLoadOlder => 'Завантажити старіші запуски';

  @override
  String get runsAllLoaded => 'Старіших запусків немає';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Не вдалося завантажити старіші запуски: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Запуск у $conversation, $status, розпочато $started';
  }

  @override
  String get runsDurationRunning => 'Виконується';

  @override
  String get runEndCompleted => 'Завершено';

  @override
  String get runEndError => 'Не вдалося';

  @override
  String get runEndStoppedByUser => 'Зупинено людиною';

  @override
  String get runEndBudget => 'Ліміт бюджету досягнуто';

  @override
  String get runEndSilence => 'Замовк';

  @override
  String get runEndUsageLimit => 'Ліміт використання';

  @override
  String get runEndServerStopped => 'Сервер зупинено';

  @override
  String get runEndArchived => 'Зупинено: його розмову архівовано';

  @override
  String get runDetailBack => 'Усі запуски';

  @override
  String get runDetailNotFound => 'Цей запуск недоступний';

  @override
  String get runDetailStarted => 'Почато';

  @override
  String get runDetailEnded => 'Завершено';

  @override
  String get runDetailDuration => 'Тривалість';

  @override
  String get runDetailModel => 'Модель';

  @override
  String get runDetailEndReason => 'Як завершився';

  @override
  String get runDetailConversation => 'Розмова';

  @override
  String get runDetailOpenConversation => 'Відкрити розмову';

  @override
  String get runDetailError => 'Помилка';

  @override
  String get runDetailSummary => 'Зведення';

  @override
  String get runDetailParent => 'Запустив';

  @override
  String get runDetailChildren => 'Запуски, які він почав';

  @override
  String get runDetailTranscript => 'Транскрипт';

  @override
  String get runDetailRawLog => 'Сирий лог';

  @override
  String get runDetailLogPath => 'Файл логу';

  @override
  String get runDetailCopyLogPath => 'Копіювати шлях до логу';

  @override
  String get runDetailNoLog => 'Цей запуск не записав логу';

  @override
  String get runDetailLogTrimmed => 'Старіші рядки обрізав сервер';

  @override
  String get runDetailLogFailed => 'Не вдалося прочитати лог';

  @override
  String get runDetailRecord => 'Запуск';

  @override
  String get agentsPanelViewLogs => 'Переглянути логи';

  @override
  String get observabilityRunsButton => 'Запуски';

  @override
  String get paletteRuns => 'Запуски агентів';

  @override
  String get codeExecutionsTitle => 'Виконання коду';

  @override
  String get codeExecutionsSubtitle =>
      'Скрипти, які агенти запускали в цьому робочому просторі, з усіма викликами інструментів.';

  @override
  String get codeExecutionsEmpty => 'Тут ще не запускався жоден скрипт.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Жоден скрипт не відповідає цим фільтрам.';

  @override
  String get codeExecutionsStatusFilter => 'Результат';

  @override
  String get codeExecutionsAllOutcomes => 'Усі результати';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результату',
      many: '$count результатів',
      few: '$count результати',
      one: '1 результат',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Скрипти одного запуску';

  @override
  String get codeExecutionsScopeConversation => 'Скрипти однієї розмови';

  @override
  String get codeExecutionsShowAll => 'Показати всі';

  @override
  String get codeExecutionUntitled => 'Скрипт без назви';

  @override
  String get codeExecutionRecord => 'Запис';

  @override
  String get codeExecutionBackToList => 'Назад до виконань коду';

  @override
  String get codeExecutionNotFound =>
      'Цього виконання коду немає в цьому робочому просторі. Можливо, його видалено разом із запуском.';

  @override
  String get codeExecutionRefusedSpace =>
      'Цей скрипт працював у просторі, який ви не можете відкрити, тож його запис прихований.';

  @override
  String get codeExecutionOpenRecord => 'Відкрити запис';

  @override
  String get codeExecutionFactStarted => 'Почато';

  @override
  String get codeExecutionFactDuration => 'Тривалість';

  @override
  String get codeExecutionFactCalls => 'Виклики інструментів';

  @override
  String get codeExecutionFactSurface => 'Запущено через';

  @override
  String get codeExecutionSurfaceHarness => 'Вбудований агент';

  @override
  String get codeExecutionSurfaceMcp => 'Зовнішній агент';

  @override
  String get codeExecutionFactCpu => 'Час процесора';

  @override
  String get codeExecutionFactMemory => 'Пікова пам’ять';

  @override
  String get codeExecutionOpenConversation => 'Відкрити розмову';

  @override
  String get codeExecutionRunScripts => 'Скрипти в цьому запуску';

  @override
  String get codeExecutionScript => 'Скрипт';

  @override
  String get codeExecutionConsole => 'Консоль';

  @override
  String get codeExecutionOutputTruncated =>
      'Вивід скорочено, щоб він вмістився у збережене.';

  @override
  String get codeExecutionNoPayload =>
      'Скрипт і його вивід більше не зберігаються.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count виклику інструментів',
      many: '$count викликів інструментів',
      few: '$count виклики інструментів',
      one: '1 виклик інструмента',
      zero: 'Виклики інструментів',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Скрипт не викликав жодних інструментів.';

  @override
  String get codeExecutionCallCompleted => 'Завершено';

  @override
  String get codeExecutionCallFailed => 'Збій';

  @override
  String get codeExecutionCallDenied => 'Заборонено';

  @override
  String get codeExecutionCallCancelled => 'Скасовано';

  @override
  String get codeExecutionCallTimedOut => 'Час вичерпано';

  @override
  String get codeExecutionCallUnknownTool => 'Невідомий інструмент';

  @override
  String get codeExecutionCallInvalidArgs => 'Неправильні аргументи';

  @override
  String get codeExecutionGateAllowed => 'Дозволено';

  @override
  String get codeExecutionGateApproved => 'Схвалено людиною';

  @override
  String get codeExecutionGateDenied => 'Заборонено';

  @override
  String get codeExecutionGateNotReached => 'Не перевірялося';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Очікування людини: $duration';
  }

  @override
  String get codeExecutionCallArguments => 'Аргументи';

  @override
  String get codeExecutionCallResult => 'Результат';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Повернуто $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count байта',
      many: '$count байтів',
      few: '$count байти',
      one: '1 байт',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Скрипт видав помилку, і ніщо її не перехопило.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Скрипт видав $name, і ніщо це не перехопило.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Скрипт чекав на щось, що ніколи не завершиться.';

  @override
  String get codeExecutionEndedCpu => 'Скрипт вичерпав свій час процесора.';

  @override
  String get codeExecutionEndedHeap => 'Скрипт досяг ліміту пам’яті.';

  @override
  String get codeExecutionEndedOutput =>
      'Скрипт вивів більше даних, ніж дозволено.';

  @override
  String get codeExecutionEndedDeadline => 'Скрипту вичерпався час.';

  @override
  String get codeExecutionEndedCancelled =>
      'Скрипт було скасовано до завершення.';

  @override
  String get codeExecutionEndedShutdown =>
      'Сервер вимкнувся під час роботи скрипта.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Сервер зупинився під час роботи скрипта. Запис закрито під час наступного запуску сервера.';

  @override
  String get codeExecutionEndedInternal =>
      'Програма, що запускає скрипти, видала внутрішню помилку.';

  @override
  String get codeExecutionEndedStart =>
      'Програму, що запускає скрипти, не вдалося запустити.';

  @override
  String get codeExecutionEndedLockdown =>
      'Програма, що запускає скрипти, не змогла обмежити себе, тож скрипт не було запущено.';

  @override
  String get codeExecutionEndedExited =>
      'Програма, що запускає скрипти, зупинилася до завершення скрипта.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Програма, що запускає скрипти, порушила правила, за якими працює, і її зупинено.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Програма, що запускає скрипти, перестала відповідати і була зупинена.';

  @override
  String get codeExecutionEndedHostError =>
      'Сервер дав збій під час виконання скрипта.';

  @override
  String get codeExecutionRunningNote =>
      'Ще виконується. Виклики інструментів з’являються тут після завершення, а результат — коли скрипт закінчиться.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Скрипти одного робочого простору можуть використовувати не більше $count з них.',
      many:
          'Скрипти одного робочого простору можуть використовувати не більше $count з них.',
      few:
          'Скрипти одного робочого простору можуть використовувати не більше $count з них.',
      one:
          'Скрипти одного робочого простору можуть використовувати не більше 1 з них.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Ціль';

  @override
  String get wakeOriginGoalCheck => 'Перевірка цілі';

  @override
  String get wakeOriginGoalReview => 'Рев’ю цілі';

  @override
  String get wakeOriginSchedule => 'Розклад';

  @override
  String get wakeOriginWatch => 'Спостереження';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Відповідь від батьківської розмови',
      'other': 'Відповідь від $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Відповідь';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Повідомлення від батьківської розмови',
      'other': 'Повідомлення від $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Повідомлення';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Завершена робота від батьківської розмови',
      'other': 'Завершена робота від $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Завершена робота';

  @override
  String get wakeOriginLimitReset => 'Скидання ліміту';

  @override
  String get wakeOriginRecovery => 'Відновлення';

  @override
  String get wakeOriginAssignment => 'Призначення';

  @override
  String get wakeOriginPipelineStep => 'Крок конвеєра';

  @override
  String get wakeOriginImprovementReview => 'Рев’ю покращень';

  @override
  String get wakeKindStopped => 'Утримано, бо людина зупинила запуск.';

  @override
  String get wakeKindAttempts => 'Доставити не вдалося тричі.';

  @override
  String get wakeKindAgentDeleted => 'Розмови більше не існує.';

  @override
  String get wakeKindAgentNotDispatchable => 'Дочірню розмову закрито.';

  @override
  String get wakeKindConversationArchived => 'Розмову архівовано.';

  @override
  String get wakeKindPersonRemoved =>
      'Людина, від імені якої це діє, покинула робочий простір.';

  @override
  String get wakeKindBudgetBlocked => 'Бюджет блокує запуск.';

  @override
  String get wakeKindTakeOver => 'Людина перейняла робоче дерево.';

  @override
  String get wakeKindRateCapConversation =>
      'Ця розмова за останню годину почала 30 запусків через пробудження.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Цей робочий простір за останню годину почав 300 запусків через пробудження.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Активний запуск агента тут не приймає вхідних даних.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Активний запуск агента тут працює інакше, тож це почне власний запуск після нього.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Активний запуск агента тут діє від імені іншої людини, тож це почне власний запуск після нього.';

  @override
  String get wakeKindDispatchRefused => 'Запуск не вдалося розпочати.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Для запуску лише для читання пісочниця недоступна.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Бекенд цього агента не може тримати запуск лише для читання.';

  @override
  String get wakeKindServerStopped => 'Перезапуск сервера зупинив запуск.';

  @override
  String get wakeKindServerRestarted =>
      'Сервер перезапустився під час запуску людини.';

  @override
  String get wakeKindGuardFailed => 'Перевірка перед доставкою не пройшла.';

  @override
  String get wakeKindLimit =>
      'Очікування, поки на провайдері скинеться ліміт використання.';

  @override
  String get wakeKindLimitRunLive =>
      'Очікування завершення запуску на ліміті використання.';

  @override
  String get wakeKindWakeMissed => 'Пропущено, поки сервер був вимкнений.';

  @override
  String get wakeKindPipelineRunEnded => 'Його запуск конвеєра завершився.';

  @override
  String get wakeKindGoalEnded => 'Його ціль завершено.';

  @override
  String get wakeKindGoalBudgetExhausted =>
      'Його ціль використала свій бюджет.';

  @override
  String get wakeKindGoalReviewStale =>
      'Ціль змінено після того, як запитали це рев’ю.';

  @override
  String get wakeKindGoalPaused => 'Його ціль призупинено.';

  @override
  String get wakeKindGoalHeld => 'Його ціль утримано.';

  @override
  String get wakeKindGoalStopped => 'Його ціль зупинено.';

  @override
  String get wakeKindAskSettled =>
      'Питання, на яке це відповідає, вже вирішено.';

  @override
  String get wakeKindRuleEnded => 'Його розклад завершився.';

  @override
  String get wakeKindUnknown => 'З причини, яку ця версія не називає:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пробуджень очікують',
      many: '$count пробуджень очікують',
      few: '$count пробудження очікують',
      one: '$count пробудження очікує',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Запуск о $time';
  }

  @override
  String get wakeStripDueNow => 'Запуск зараз';

  @override
  String get wakeStripHeld => 'Утримано';

  @override
  String wakeStripExpires(String time) {
    return 'Спливає $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Спроба $attempt';
  }

  @override
  String get wakeStripCancel => 'Скасувати пробудження';

  @override
  String get wakeStripDeliverNow => 'Доставити зараз';

  @override
  String get wakeStripResume => 'Продовжити';

  @override
  String get wakeStripDismiss => 'Відхилити';

  @override
  String get wakeStripResumeAll => 'Продовжити всі';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Продовжити може лише людина, чий це запуск.';

  @override
  String get wakeReceiptStarted => 'Запуск розпочато.';

  @override
  String get wakeReceiptPushed => 'Передано активному запуску.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Досі очікує. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Не доставлено. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Вже доставлено.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Продовжено $count пробуджень.',
      many: 'Продовжено $count пробуджень.',
      few: 'Продовжено $count пробудження.',
      one: 'Продовжено $count пробудження.',
      zero: 'Нічого не продовжено.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Це пробудження діє від імені іншої людини. Доставити або продовжити його може лише вона.';

  @override
  String get wakeRefusalSettled => 'Це пробудження вже завершилося.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count утриманих повідомлень',
      many: '$count утриманих повідомлень',
      few: '$count утримані повідомлення',
      one: '$count утримане повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Надіслати утримані повідомлення';

  @override
  String get heldSteeringDelete => 'Видалити утримане повідомлення';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Надіслано $count утриманих повідомлень.',
      many: 'Надіслано $count утриманих повідомлень.',
      few: 'Надіслано $count утримані повідомлення.',
      one: 'Надіслано $count утримане повідомлення.',
      zero: 'Нічого не було утримано.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Розбуджено перевіряльника: у черзі було $countString',
      'unnamed': 'Розбуджено агента цієї розмови: у черзі було $countString',
      'other': 'Розбуджено $agent: у черзі було $countString',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Розбуджено перевіряльника: у черзі було $countString',
      'unnamed': 'Розбуджено агента цієї розмови: у черзі було $countString',
      'other': 'Розбуджено $agent: у черзі було $countString',
    });
    String _temp2 = intl.Intl.selectLogic(who, {
      'checker': 'Розбуджено перевіряльника: у черзі було $countString',
      'unnamed': 'Розбуджено агента цієї розмови: у черзі було $countString',
      'other': 'Розбуджено $agent: у черзі було $countString',
    });
    String _temp3 = intl.Intl.selectLogic(who, {
      'checker': 'Розбуджено перевіряльника: у черзі було $countString',
      'unnamed': 'Розбуджено агента цієї розмови: у черзі було $countString',
      'other': 'Розбуджено $agent: у черзі було $countString',
    });
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$_temp0',
      many: '$_temp1',
      few: '$_temp2',
      one: '$_temp3',
    );
    return '$_temp4';
  }

  @override
  String workFeedWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Пробудження для перевіряльника не доставлено.',
      'unnamed': 'Пробудження для агента цієї розмови не доставлено.',
      'other': 'Пробудження для $agent не доставлено.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Пробудження для перевіряльника пропущено, поки сервер був вимкнений.',
      'unnamed':
          'Пробудження для агента цієї розмови пропущено, поки сервер був вимкнений.',
      'other': 'Пробудження для $agent пропущено, поки сервер був вимкнений.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Розклад для агента цієї розмови встановлено.',
      'other': 'Розклад для $agent встановлено.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Розклад для агента цієї розмови завершився.',
      'other': 'Розклад для $agent завершився.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Відкрити розклад';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Агент цієї розмови залишив собі цю нотатку своїми словами:',
      'other': '$agent залишив собі цю нотатку своїми словами:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'Нагадування, яке встановила людина:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Призупинено на ліміті використання $provider. Ліміт скинеться о $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Призупинено на ліміті використання $provider. Продовжиться о $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Продовжено після ліміту використання $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Більше не очікує на ліміті використання $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Продовжити';

  @override
  String get workFeedLimitParkCancel => 'Скасувати';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Стан, передано агенту цієї розмови після стиснення',
      'other': 'Стан, передано $agent після стиснення',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Показати подробиці';

  @override
  String get workFeedHideDetails => 'Сховати подробиці';

  @override
  String get workFeedCommandRefused => 'Сервер відхилив команду.';

  @override
  String get wakeRuleEndFired => 'Запуск відбувся один раз.';

  @override
  String get wakeRuleEndExpired => 'Досягнуто дати завершення.';

  @override
  String get wakeRuleEndRunCap => 'Вичерпано ліміт запусків.';

  @override
  String get wakeRuleEndCostCap => 'Досягнуто ліміту вартості.';

  @override
  String get wakeRuleEndGoalEnded => 'Його ціль завершено.';

  @override
  String get wakeRuleEndCancelled => 'Його скасовано.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Людина, якої він стосувався, покинула робочий простір.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Збережені налаштування не вдалося прочитати.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Інтервал занадто короткий. Виберіть довший.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Цей час занадто близько. Виберіть пізніший.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Цей ланцюжок пробуджень вичерпав свої запуски або час.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Ви не можете бачити те, за чим це мало б стежити.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Вкажіть кінець, наприклад --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Ця розмова вже має стільки розкладів, скільки дозволено.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Час не вдалося прочитати.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Нотатка занадто довга.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Кінець занадто далеко.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Ліміт запусків, днів або бюджету поза допустимим діапазоном.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Лише цикл може сам обрати наступний час.';

  @override
  String get wakeRuleRefusalWatchRefused => 'За цим не можна стежити.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Цей розклад уже завершився.';

  @override
  String get wakeRuleRefusalNotYours => 'Цей розклад належить комусь іншому.';

  @override
  String get workRefusalUnknown => 'Сервер відхилив це:';

  @override
  String get goalRefusalAlreadyActive => 'Ця розмова вже має активну ціль.';

  @override
  String get goalRefusalNotInReview => 'Ця ціль не очікує на рев’ю.';

  @override
  String get goalRefusalEvidenceIncomplete => 'Докази для цілі неповні.';

  @override
  String get goalRefusalClaimPending =>
      'Твердження, що ціль виконано, ще перевіряється.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Для цієї цілі зараз не виконується жоден сегмент.';

  @override
  String get goalRefusalNotYours =>
      'Це може зробити лише людина, яка розпочала цю ціль.';

  @override
  String get goalRefusalNotPaused => 'Спершу призупиніть ціль.';

  @override
  String get goalRefusalContractInvalid =>
      'Контракт цілі не вдалося прочитати.';

  @override
  String get goalRefusalCommandInvalid =>
      'Цю команду /goal не вдалося прочитати.';

  @override
  String goalCardWorking(int segment) {
    return 'Працює · сегмент $segment';
  }

  @override
  String get goalCardWaiting => 'Очікує на наступне пробудження';

  @override
  String get goalCardVerifying => 'Перевіряє, чи ціль виконано';

  @override
  String goalCardLimitUntil(String time) {
    return 'Призупинено на ліміті використання · продовжиться $time';
  }

  @override
  String get goalCardLimit => 'Призупинено на ліміті використання';

  @override
  String get goalCardPerson => 'Потрібна людина';

  @override
  String get goalCardByPerson => 'Призупинено людиною';

  @override
  String get goalCardNeedsReview =>
      'Очікує на рев’ю: сказано, що готово, і ніщо це не підтвердило';

  @override
  String goalCardSegments(int run, int max) {
    return 'Сегмент $run з $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Сегмент $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent з $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return 'Залишилось $time';
  }

  @override
  String get goalCardOverdue => 'Термін минув';

  @override
  String get goalCardDoneMeans => 'Готово означає';

  @override
  String get goalCardChecks => 'Перевірки';

  @override
  String get goalCardCheckPassed => 'Пройдено';

  @override
  String goalCardCheckFailed(int code) {
    return 'Помилка · код виходу $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Час вичерпано';

  @override
  String get goalCardCheckNotRerun => 'Не запущено знову: нічого не змінилось';

  @override
  String get goalCardCheckBroken => 'Не можна запустити';

  @override
  String get goalCardCheckNotRun => 'Ще не запускалось';

  @override
  String get goalCardCriterionMet => 'Виконано';

  @override
  String get goalCardCriterionUnmet => 'Не виконано';

  @override
  String get goalCardCriterionCannotTell => 'Не вдається визначити';

  @override
  String get goalCardVerdictPass => 'Остання перевірка: готово';

  @override
  String get goalCardVerdictFail => 'Остання перевірка: не готово';

  @override
  String get goalCardVerdictCannotVerify =>
      'Остання перевірка: не вдалося визначити';

  @override
  String get goalCardConcerns => 'Зауваження';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Перевірив $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Перевірив сам (окремого перевіряльника немає)';

  @override
  String get goalCardClosedByPerson =>
      'Закрито людиною без пройденої перевірки';

  @override
  String get goalCardNoMachineCheck => 'Немає машинної перевірки';

  @override
  String get goalCardAddCheck => 'Додати перевірку';

  @override
  String get goalCardOpen => 'Відкрити ціль';

  @override
  String get goalCardApprove => 'Схвалити завершення';

  @override
  String get goalCardApproveTitle => 'Закрити цю ціль як виконану?';

  @override
  String get goalCardApproveBody =>
      'Жодна перевірка цього не підтвердила. Ви закриваєте ціль на власне слово, і ціль фіксує, що людина закрила її без перевірки.';

  @override
  String get goalCardApproveConfirm => 'Закрити як виконану';

  @override
  String get goalCardResumeNotYours =>
      'Продовжити її або підняти бюджет може лише той, хто її розпочав.';

  @override
  String get goalHoldDetailStalled => 'Немає прогресу в останніх сегментах.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Очікування після сегментів без прогресу.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'Остання перевірка не пройшла.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Перевіряльник не зміг визначити, чи ціль виконано.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Для запуску її перевірок пісочниця недоступна.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Її агент-перевіряльник недоступний. Виберіть іншого перевіряльника, а потім продовжте.';

  @override
  String get goalHoldDetailCheckBroken => 'Цю перевірку не можна запустити:';

  @override
  String get goalHoldDetailWakeSkipped => 'Її пробудження не доставлено.';

  @override
  String get goalHoldDetailClaimPending =>
      'Її твердження, що ціль виконано, чекає на перевірку.';

  @override
  String get goalHoldDetailUnanswered =>
      'Питання або запит на схвалення до людини залишився без відповіді.';

  @override
  String get goalHoldDetailLimitParks =>
      'Занадто часто упиралась у ліміти використання. Перегляньте її, а потім продовжте.';

  @override
  String get goalHoldDetailInput => 'Очікування відповіді в розмові.';

  @override
  String get slashHintGoal =>
      'Працювати до виконання цілі. Прапорці: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Повторювати завдання з інтервалом або у темпі агента';

  @override
  String get slashHintSchedule =>
      'Запустити завдання пізніше: через 2 год, о 09:00 або за cron';

  @override
  String get slashHintRefine =>
      'Переглянути роботу в цій розмові та запропонувати покращення';

  @override
  String get notifGoalCompleted => 'Ціль виконано';

  @override
  String get notifGoalFailed => 'Ціль провалено';

  @override
  String get notifGoalCancelled => 'Ціль скасовано';

  @override
  String get notifGoalBudgetExhausted => 'Ціль використала свій бюджет';

  @override
  String get notifGoalNeedsReview => 'Ціль очікує на ваше рев’ю';

  @override
  String get notifGoalNeedsPerson => 'Ціль потребує вас';

  @override
  String get notifGoalOnHold => 'Ціль утримано';

  @override
  String get notifWakeRuleEnded => 'Розклад завершився';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count речей очікують на вас',
      many: '$count речей очікують на вас',
      few: '$count речі очікують на вас',
      one: '$count річ очікує на вас',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Запропоновано $count покращень',
      many: 'Запропоновано $count покращень',
      few: 'Запропоновано $count покращення',
      one: 'Запропоновано $count покращення',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld => 'Запуск конвеєра утримано на бюджеті';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Витрачено $spent з $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Ціль очікує на рев’ю';

  @override
  String get inboxGoalNeedsPerson => 'Ціль потребує вас';

  @override
  String get inboxImprovementProposed => 'Запропоновано покращення';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Хтось уже ухвалив рішення щодо цієї пропозиції.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Ця зміна не пройшла оцінку щодо чинної навички, або навичку змінили після вимірювання. Запустіть оцінку знову.';

  @override
  String get improvementRefusalChangedSince =>
      'Ціль змінилася після того, як це запропонували. Відхиліть її, і нехай агент запропонує знову.';

  @override
  String get improvementRefusalTargetMissing =>
      'Те, що змінює ця пропозиція, більше не існує.';

  @override
  String get improvementRefusalCampaignState =>
      'Оцінку не можна почати або завершити в її поточному стані.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Цю розмову нещодавно переглядали. Спробуйте пізніше.';

  @override
  String get improvementRefusalAdminRequired =>
      'Рішення щодо цієї пропозиції може ухвалити лише адміністратор робочого простору.';

  @override
  String get improvementKindMemoryFact => 'Факт пам’яті';

  @override
  String get improvementKindPolicy => 'Політика';

  @override
  String get improvementKindSkillEdit => 'Зміна навички';

  @override
  String get improvementKindSkillNew => 'Нова навичка';

  @override
  String get improvementScopeRepository => 'Цей репозиторій';

  @override
  String get improvementScopeWorkspace => 'Весь робочий простір';

  @override
  String get improvementStatusProposed => 'Запропоновано';

  @override
  String get improvementStatusAccepted => 'Прийнято';

  @override
  String get improvementStatusRejected => 'Відхилено';

  @override
  String get improvementStatusRolledBack => 'Відкочено';

  @override
  String get improvementStatusExpired => 'Минув строк';

  @override
  String get improvementOperationAdd => 'Додає';

  @override
  String get improvementOperationReplace => 'Замінює';

  @override
  String get improvementOperationRemove => 'Видаляє';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Один раз, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Кожні $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'За розкладом $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Коли обере агент, з інтервалом від 1 до 60 хвилин';

  @override
  String get scheduleTriggerPrChecks =>
      'Коли перевірки pull request завершаться';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Коли перевірки $pr завершаться';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Коли pull request отримає рев’ю або відповідь';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Коли $pr отримає рев’ю або відповідь';
  }

  @override
  String get scheduleTriggerPrMerged => 'Коли pull request злито';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Коли $pr злито';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Коли завдання середовища завершиться або воно стане готовим';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Коли тікет $id завершиться';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Коли запуск конвеєра $id завершиться';
  }

  @override
  String get goalNextWaiting =>
      'Продовжиться, коли прийде те, на що вона чекає.';

  @override
  String get goalNextVerifying =>
      'Коли перевірки й рев’ю завершаться, її буде завершено або вона продовжить роботу.';

  @override
  String get goalNextLimit =>
      'Продовжиться, коли скинеться ліміт використання.';

  @override
  String get goalNextPerson =>
      'Продовжиться, щойно хтось відповість на його питання або запит на схвалення.';

  @override
  String get goalNextByPerson =>
      'Залишиться призупиненою, доки хтось її не продовжить.';

  @override
  String get goalNextNeedsReview =>
      'Схваліть її як виконану або продовжте, щоб вона працювала далі.';

  @override
  String get goalNextWorking =>
      'Вона працюватиме далі, сегмент за сегментом, доки не буде виконана або не досягне ліміту.';

  @override
  String get goalContractAddCheck => 'Додати перевірку';

  @override
  String goalContractChecksFull(int max) {
    return 'У цілі може бути щонайбільше $max перевірок.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count з $max перевірок';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Назва завдання середовища, наприклад test';

  @override
  String get goalContractCheckCommandHint => 'Команда, наприклад make test';

  @override
  String get goalContractCheckWhere => 'Де запускається';

  @override
  String get goalContractCheckInWorktree => 'У робочому дереві';

  @override
  String get goalContractCheckInEnvironment => 'Завдання середовища';

  @override
  String get goalContractSecondsSuffix => 'с';

  @override
  String goalContractTimeoutRange(int max) {
    return 'Від 1 до $max секунд';
  }

  @override
  String get goalContractRemoveCheck => 'Видалити перевірку';

  @override
  String get goalContractDoneMeans => 'Готово означає';

  @override
  String get goalContractDoneMeansHelp =>
      'Кожен критерій — це одна річ, яку рецензент може підтвердити.';

  @override
  String get goalContractCriterionHint =>
      'Примітки до релізу перелічують кожну злиту зміну';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Щонайбільше $max символів.';
  }

  @override
  String get goalContractRemoveCriterion => 'Видалити критерій';

  @override
  String get goalContractAddCriterion => 'Додати критерій';

  @override
  String goalContractCriteriaFull(int max) {
    return 'У цілі може бути щонайбільше $max критеріїв.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count з $max критеріїв';
  }

  @override
  String get goalContractChecks => 'Перевірки';

  @override
  String get goalContractChecksHelp =>
      'Сервер запускає їх, коли агент каже, що закінчив. Ціль без перевірки покладається лише на рев’ю.';

  @override
  String get goalContractBoundaries => 'Межі';

  @override
  String get goalContractBoundariesHint => 'Не змінюйте публічний API';

  @override
  String get goalContractStopWhen => 'Зупинитися і запитати, коли';

  @override
  String get goalContractStopWhenHint => 'Міграція видалила б дані';

  @override
  String get goalContractEditTitle => 'Змінити, що означає готово';

  @override
  String get goalCheckerLabel => 'Перевіряльник';

  @override
  String get goalCheckerNone => 'Без окремого перевіряльника';

  @override
  String get goalCheckerNoneWeaker =>
      'Без окремого перевіряльника агент перевіряє власну роботу, а це виявляє менше.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Наприклад, $agent: перевіряльник від іншого провайдера рідше має ті самі сліпі плями.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Перевіряльник від іншого провайдера, ніж агент цілі, рідше має ті самі сліпі плями.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Витрачено $spent з $cap.';
  }

  @override
  String get raiseCapNewCap => 'Новий ліміт у доларах';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Введіть більше, ніж $cap.';
  }

  @override
  String get raiseCapConfirm => 'Підняти ліміт';

  @override
  String goalPursuedBy(String agent) {
    return 'Виконує $agent';
  }

  @override
  String get goalOpenConversation => 'Відкрити розмову';

  @override
  String goalStarted(String time) {
    return 'Розпочато $time';
  }

  @override
  String get goalStopTitle => 'Зупинити цю ціль?';

  @override
  String get goalStopBody =>
      'Агент назавжди припиняє роботу над нею. Його роботу до цього моменту буде збережено в розмові.';

  @override
  String get goalRaiseBudgetTitle => 'Підняти бюджет і продовжити';

  @override
  String get goalRaiseBudgetAction => 'Підняти бюджет';

  @override
  String get goalSectionNow => 'Зараз';

  @override
  String get goalFactSegments => 'Сегменти';

  @override
  String get goalFactMoney => 'Витрачено';

  @override
  String get goalFactDeadline => 'Термін';

  @override
  String get goalFactNoProgress => 'Без прогресу';

  @override
  String get goalNoDeadline => 'Немає';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, залишилось $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Останні $count сегментів не дали прогресу',
      many: 'Останні $count сегментів не дали прогресу',
      few: 'Останні $count сегменти не дали прогресу',
      one: 'Останні $count сегмент не дав прогресу',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Завдання';

  @override
  String get goalSectionContract => 'Що означає готово';

  @override
  String get goalContractPauseFirst =>
      'Призупиніть ціль, щоб змінити, що означає готово, або хто її перевіряє.';

  @override
  String get goalContractEdit => 'Редагувати';

  @override
  String get goalCheckerChange => 'Змінити перевіряльника';

  @override
  String get goalContractNone =>
      'Ще нічого не записано. Агент вирішує, коли все готово.';

  @override
  String get goalCheckerSelf =>
      'Окремого перевіряльника немає: агент перевіряє власну роботу.';

  @override
  String goalCheckerIs(String agent) {
    return 'Перевіряє $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'У робочому дереві, до $seconds с';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Завдання середовища, до $seconds с';
  }

  @override
  String get goalSectionVerification => 'Перевірка';

  @override
  String get goalNotVerifiedYet =>
      'Ще не перевірено. Агент не казав, що закінчив.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Раунд $round з $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Що заявляє агент';

  @override
  String get goalCheckOutputTail => 'Вивід (останні рядки)';

  @override
  String goalCheckExitCode(int code) {
    return 'Пройдено · код виходу $code';
  }

  @override
  String get goalVerificationReview => 'Рев’ю';

  @override
  String get goalVerificationNoVerdict => 'Рев’ю ще немає.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Розклади й пробудження';

  @override
  String get goalNoSchedules => 'Немає розкладу чи очікуваного пробудження.';

  @override
  String get goalPendingWakes => 'Очікувані пробудження';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Цієї цілі не існує або вона в просторі, який ви не можете відкрити.';

  @override
  String get scheduleStatusActive => 'Активний';

  @override
  String get scheduleStatusPaused => 'Призупинено';

  @override
  String get scheduleStatusEnded => 'Завершено';

  @override
  String get scheduleWhenBusySkip =>
      'Пропускає спрацювання, поки агент зайнятий';

  @override
  String get scheduleWhenBusyQueue => 'Чекає, доки агент звільниться';

  @override
  String get scheduleDeliverRun => 'Починає запуск';

  @override
  String get scheduleDeliverNotify => 'Лише сповіщає';

  @override
  String get scheduleNew => 'Новий розклад';

  @override
  String get schedulesEmpty => 'Немає розкладів або спостережень';

  @override
  String get schedulesEmptyHint =>
      'Агенти встановлюють їх командами /loop і /schedule, або ви можете створити один.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Власник: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs запусків',
      many: '$runs запусків',
      few: '$runs запуски',
      one: '$runs запуск',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips пропусків',
      many: '$skips пропусків',
      few: '$skips пропуски',
      one: '$skips пропуск',
      zero: 'без пропусків',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Завершується $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Утримується з $time: розмову зупинено. Повідомлення в ній або відновлення її утриманих пробуджень дозволяє розкладу знову спрацьовувати.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Наступні: $times';
  }

  @override
  String get schedulesTitle => 'Розклади';

  @override
  String get schedulesSubtitle =>
      'Розклади, цикли й спостереження, які пробуджують агентів.';

  @override
  String get scheduleWhenLabel => 'Коли спрацьовує';

  @override
  String get scheduleWhenEvery => 'Регулярно, кожні…';

  @override
  String get scheduleWhenCron => 'За розкладом cron';

  @override
  String get scheduleWhenOnceIn => 'Один раз, через…';

  @override
  String get scheduleWhenOnceAt => 'Один раз, о наступній…';

  @override
  String get scheduleDurationLabel => 'Інтервал';

  @override
  String get scheduleDurationHelp =>
      'Використовуйте s, m, h або d, наприклад 30m чи 1h30m. Повтори відбуваються з інтервалом щонайменше 60 с.';

  @override
  String get scheduleDurationInvalid =>
      'Це не тривалість, наприклад 30m або 2h.';

  @override
  String get scheduleHour => 'Година';

  @override
  String get scheduleMinute => 'Хвилина';

  @override
  String get scheduleCronLabel =>
      'Cron (хвилина година день місяць день тижня)';

  @override
  String get scheduleCronInvalid => 'Це не п’ятиполевий cron, який спрацьовує.';

  @override
  String get scheduleTimeInvalid =>
      'Це не час у майбутньому, наприклад 09:00 або 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return 'Від 1 до $max днів.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option не є параметром.';
  }

  @override
  String get scheduleLimits => 'Обмеження';

  @override
  String get schedulePresetWeekdays => 'По буднях о 09:00';

  @override
  String get schedulePresetDaily => 'Щодня о 09:00';

  @override
  String get schedulePresetHourly => 'Щогодини, на початку години';

  @override
  String get scheduleZoneLabel => 'Часовий пояс';

  @override
  String get scheduleZoneHelp =>
      'Порожньо означає часовий пояс робочого простору.';

  @override
  String get scheduleZoneInvalid =>
      'Це не часовий пояс, наприклад Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Новий розклад';

  @override
  String get scheduleSpaceLabel => 'Простір';

  @override
  String get scheduleSpaceHint => 'Виберіть простір';

  @override
  String get scheduleConversationLabel => 'Розмова';

  @override
  String get scheduleConversationHint => 'Виберіть розмову';

  @override
  String get scheduleNoteLabel => 'З чого починається кожен запуск';

  @override
  String get scheduleNoteHint =>
      'Підсумуйте, що змінилося за ніч, і позначте все заблоковане.';

  @override
  String get scheduleExpiresInDays => 'Завершується через (днів)';

  @override
  String get scheduleExpiresInDaysHelp =>
      'Порожньо: 30 днів, але не більше 365.';

  @override
  String get scheduleMaxRuns => 'Ліміт запусків';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Порожньо: без ліміту, але не більше $max.';
  }

  @override
  String get scheduleCostCap => 'Ліміт вартості (долари)';

  @override
  String get scheduleCostCapHelp =>
      'Порожньо: типовий ліміт робочого простору.';

  @override
  String get scheduleWhenBusyLabel => 'Якщо агент зайнятий';

  @override
  String get scheduleWhenBusyDefault => 'Типове для цього виду';

  @override
  String get scheduleDeliverLabel => 'Кожне спрацювання';

  @override
  String get scheduleCreate => 'Створити розклад';

  @override
  String get scheduleExtendTitle => 'Продовжити цей розклад';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Він завершується $current. Довше, ніж до $latest, він існувати не може.';
  }

  @override
  String get scheduleExtendDays => 'Додати днів';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Найпізніше він може завершитися $latest.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return 'Від 1 до $max запусків.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Щонайменше 1 долар і не більше $max.';
  }

  @override
  String get scheduleExtend => 'Продовжити';

  @override
  String get scheduleRemoveTitle => 'Видалити цей розклад?';

  @override
  String get scheduleDeleteTitle => 'Видалити цей розклад?';

  @override
  String get scheduleRemoveBody =>
      'Він зникне зі списку. Його запуски залишаться в розмові.';

  @override
  String get scheduleDeleteBody =>
      'Він назавжди перестане спрацьовувати. Його запуски залишаться в розмові.';

  @override
  String get scheduleRemove => 'Видалити';

  @override
  String get scheduleDelete => 'Видалити';

  @override
  String get scheduleOwnerOnly =>
      'Лише його власник може продовжити або відновити його.';

  @override
  String get schedulesBackToList => 'Усі розклади';

  @override
  String get scheduleNoteByAgent => 'Нотатка, написана агентом';

  @override
  String get scheduleNoteByPerson => 'Нотатка, написана людиною';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Нотатка, востаннє змінена: $name';
  }

  @override
  String get scheduleNoNote => 'Нотатки немає.';

  @override
  String get schedulePause => 'Призупинити';

  @override
  String get scheduleResume => 'Продовжити';

  @override
  String get scheduleOpenChainRoot => 'Відкрити перший розклад цього ланцюжка';

  @override
  String get scheduleSectionFacts => 'Подробиці';

  @override
  String get scheduleFactConversation => 'У';

  @override
  String get scheduleConversationUnknown => 'Розмова, яку ви можете не бачити';

  @override
  String get scheduleFactOwner => 'Власник';

  @override
  String get scheduleNoOwner => 'Ніхто';

  @override
  String get scheduleFactNextFires => 'Наступні спрацювання';

  @override
  String get scheduleFactNext => 'Наступне спрацювання';

  @override
  String get scheduleFactHeld => 'Утримується';

  @override
  String get scheduleFactLast => 'Останнє спрацювання';

  @override
  String get scheduleFactRuns => 'Запуски';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запусків, без ліміту',
      many: '$count запусків, без ліміту',
      few: '$count запуски, без ліміту',
      one: '$count запуск, без ліміту',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count з $max запусків';
  }

  @override
  String get scheduleFactSkips => 'Пропуски';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count спрацювань пропущено',
      many: '$count спрацювань пропущено',
      few: '$count спрацювання пропущено',
      one: '$count спрацювання пропущено',
      zero: 'Немає',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Витрачено';

  @override
  String get scheduleFactEnds => 'Завершується';

  @override
  String get scheduleFactWhenBusy => 'Якщо агент зайнятий';

  @override
  String get scheduleFactDeliver => 'Кожне спрацювання';

  @override
  String get scheduleFactChain => 'Ланцюжок';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: 'Залишилося $runs запусків',
      many: 'Залишилося $runs запусків',
      few: 'Залишилося $runs запуски',
      one: 'Залишився $runs запуск',
    );
    return '$_temp0 в ланцюжку, який завершується $time';
  }

  @override
  String get scheduleFactCreated => 'Створено';

  @override
  String get scheduleSectionHistory => 'Останні пробудження й запуски';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Очікує на початок';

  @override
  String get scheduleRunRunning => 'Працює';

  @override
  String get scheduleRunCompleted => 'Завершено';

  @override
  String get scheduleRunFailed => 'Помилка';

  @override
  String get scheduleNotFound =>
      'Цього розкладу не існує або він у просторі, який ви не можете відкрити.';

  @override
  String get improvementCampaignTitle => 'Запустити оцінку';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Кожне завдання виконується $repetitions разів',
      many: 'Кожне завдання виконується $repetitions разів',
      few: 'Кожне завдання виконується $repetitions рази',
      one: 'Кожне завдання виконується $repetitions раз',
    );
    return '$_temp0 з поточною навичкою та зі зміною. Витратить не більше $budget, які зараховуються на цей робочий простір.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Оцінка запускає корпус із поточною навичкою та зі зміною, але не більше за бюджет, який ви встановите.';

  @override
  String get improvementCampaignUnavailable =>
      'Оцінки зараз не можуть працювати на цьому сервері.';

  @override
  String get improvementCampaignCorpus => 'Корпус';

  @override
  String get improvementCampaignProvider => 'Провайдер';

  @override
  String get improvementCampaignModel => 'Модель';

  @override
  String get improvementCampaignRepetitions => 'Запусків на завдання';

  @override
  String get improvementCampaignBudget => 'Бюджет (долари)';

  @override
  String improvementCampaignRange(int max) {
    return 'Від 1 до $max.';
  }

  @override
  String get improvementCampaignStart => 'Почати оцінку';

  @override
  String get improvementRollbackTitle => 'Відкотити цю зміну?';

  @override
  String get improvementRollbackBody =>
      'Текст, який вона замінила, повернеться, якщо ніхто не змінював його після цього.';

  @override
  String get improvementRollback => 'Відкотити';

  @override
  String get improvementRolledBackDone => 'Відкочено.';

  @override
  String get improvementNeedsAdmin =>
      'Рішення щодо цього може ухвалити лише адміністратор робочого простору: воно змінює навичку або політику для всього робочого простору.';

  @override
  String get improvementAdminDecides =>
      'Як адміністратор, ви вирішуєте щодо цього: воно змінює навичку або політику для всього робочого простору.';

  @override
  String get improvementNeedsCampaign =>
      'Перед прийняттям цієї зміни навички запустіть оцінку, яку вона проходить.';

  @override
  String get improvementsBackToList => 'Усі покращення';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Прийняти';

  @override
  String get improvementAcceptedDone => 'Прийнято.';

  @override
  String get improvementReject => 'Відхилити';

  @override
  String get improvementRejectedDone => 'Відхилено.';

  @override
  String get improvementRunEvaluation => 'Запустити оцінку';

  @override
  String get improvementSectionChange => 'Що змінюється';

  @override
  String get improvementTarget => 'Об’єкт';

  @override
  String improvementScopeLine(String scope) {
    return 'Застосовується до: $scope';
  }

  @override
  String get improvementNewText => 'Новий текст';

  @override
  String get improvementRemovedText => 'Видалений текст';

  @override
  String get improvementExpected => 'Очікуваний ефект';

  @override
  String get improvementSectionEvidence => 'Докази й рішення';

  @override
  String get improvementNoEvidence => 'Доказів не додано.';

  @override
  String get improvementEvidenceRuns => 'Запуски';

  @override
  String get improvementEvidenceMessages => 'Повідомлення';

  @override
  String improvementOpenMessage(int index) {
    return 'Повідомлення $index';
  }

  @override
  String get improvementEvidenceChecks => 'Результати перевірок';

  @override
  String get improvementEvaluation => 'Оцінка';

  @override
  String get improvementCampaignNone => 'Ще не оцінювалося.';

  @override
  String get improvementCampaignRunning => 'Оцінка триває.';

  @override
  String get improvementCampaignPassed =>
      'Оцінку пройдено: її виконано повністю, і зміна розв’язала принаймні стільки ж запусків, скільки чинна навичка. Це ще не доводить, що вона краща. Її можна прийняти.';

  @override
  String get improvementCampaignFailed =>
      'Оцінку не пройдено, або навичку змінили після вимірювання. Запустіть її знову або відхиліть зміну.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status: $name, $time';
  }

  @override
  String get improvementSomeone => 'хтось';

  @override
  String improvementExpires(String time) {
    return 'Спливає $time, якщо ніхто не ухвалить рішення.';
  }

  @override
  String get improvementOpenApplied => 'Відкрити те, що змінено';

  @override
  String get improvementsTitle => 'Покращення';

  @override
  String get improvementsSubtitle =>
      'Зміни, які агенти запропонували для своєї пам’яті, нотаток, політик і навичок.';

  @override
  String get improvementsEmpty => 'Немає пропозицій';

  @override
  String get improvementsEmptyHint =>
      'Агенти пропонують покращення після перегляду своєї роботи, наприклад командою /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Рішення ухвалює адміністратор';

  @override
  String get improvementNotFound =>
      'Цієї пропозиції не існує або вона в просторі, який ви не можете відкрити.';

  @override
  String get dispatchSettingsTitle => 'Розклади';

  @override
  String get dispatchLimitsLabel => 'Ліміти розкладів';

  @override
  String get dispatchLimitsSubtitle =>
      'Обмеження, скільки розкладів і спостережень можуть мати агенти, та їхні типові значення.';

  @override
  String dispatchLimitRange(int max) {
    return 'Від 1 до $max';
  }

  @override
  String get dispatchLimitPerConversation => 'На розмову';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Активні або призупинені розклади, які може мати одна розмова.';

  @override
  String get dispatchLimitPerWorkspace => 'У робочому просторі';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Активні або призупинені розклади в усьому робочому просторі.';

  @override
  String get dispatchLimitCostCap => 'Типовий ліміт вартості (долари)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Скільки розклад може витратити загалом, якщо не задав власного ліміту.';

  @override
  String get dispatchLimitZone => 'Часовий пояс';

  @override
  String get dispatchLimitZoneHelp =>
      'Пояс, у якому читається розклад cron без власного пояса, і пояс щоденного дайджесту.';

  @override
  String get dispatchUnattendedLabel => 'Коли ніхто не відповідає';

  @override
  String get dispatchUnattendedSubtitle =>
      'Скільки чекає запуск, який розпочав сервер, на людину і коли виходить щоденний дайджест того, що чекає.';

  @override
  String get dispatchUnattendedExpiry => 'Запити чекають (години)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Після цього схвалення вважається відхиленим, а питання — без відповіді. Цілі, налаштовані відповідати на власні питання, роблять це через 10 хвилин.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return 'Від $min до $max годин';
  }

  @override
  String get dispatchDigestHour => 'Щоденний дайджест о (година)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'У $zone, часовий пояс вище.';
  }

  @override
  String get dispatchDigestHourRange => 'Від 0 до 23';

  @override
  String get goalRecordCrumb => 'Ціль';

  @override
  String get goalNodeNeedsObjective => 'Напишіть завдання.';

  @override
  String get goalNodeContractInvalid =>
      'У контракті є поле, що перевищує ліміт; його не буде збережено, доки це не виправлено.';

  @override
  String get goalNodeBudget => 'Бюджет (долари)';

  @override
  String get goalNodeBudgetHelp =>
      'Скільки найбільше може витратити ціль. Коли бюджет вичерпано, ціль утримується для людини.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Обов’язково: більше 0, але не більше $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Ліміт сегментів';

  @override
  String get goalNodeMaxRunsHelp =>
      'Необов’язково. Найбільше сегментів (запусків агента), які може взяти ціль.';

  @override
  String get goalNodeDeadline => 'Термін (години)';

  @override
  String get goalNodeDeadlineHelp =>
      'Необов’язково. Години від моменту, коли крок розпочинає ціль.';

  @override
  String goalNodeRange(int max) {
    return 'Від 1 до $max або порожньо.';
  }

  @override
  String get goalNodeContract => 'Контракт';

  @override
  String get goalNodeContractHelp =>
      'Що означає готово: критерії, які перевіряє рецензент, і команди, які мають пройти.';

  @override
  String get nodeConfigObjective => 'Завдання';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Крок $step виконує ціль';
  }

  @override
  String get pipelineRunOpenGoal => 'Відкрити ціль';

  @override
  String get pipelineRunHeldBudget =>
      'Цей запуск утримується: він досяг свого ліміту витрат.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Запуск утримано ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Витрачено $spent з $cap. Підніміть ліміт, і запуск продовжиться.';
  }

  @override
  String get pipelineRunRaiseCap => 'Підняти ліміт';

  @override
  String get pipelineRunRaiseCapTitle => 'Підняти ліміт витрат запуску';

  @override
  String get pipelineRunCapRaised =>
      'Ліміт піднято. Запуск незабаром продовжиться.';

  @override
  String get goalLaunchChecks => 'Перевірки';

  @override
  String get goalLaunchChecksHelp =>
      'Команди, які мають пройти, перш ніж ціль можна буде завершити. Необов’язково.';

  @override
  String get goalLaunchFresh => 'Починати кожен сегмент з нуля';

  @override
  String get goalLaunchFreshHelp =>
      'Кожен запуск починається без історії розмови, лише з цілі та її нотаток.';

  @override
  String get goalLaunchAssume =>
      'Відповідати на власні питання, коли ніхто не відповідає';

  @override
  String get goalLaunchAssumeHelp =>
      'Після 10 хвилин без відповіді агент зазначає своє припущення і продовжує, якщо це дозволяють умови зупинки.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Продовжено о $time після ліміту використання $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Скасовано о $time. Після ліміту використання $provider запуск не продовжився.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Минув строк о $time, так і не продовживши після ліміту використання $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Після ліміту використання $provider запуск не продовжено ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Команду /$command відхилено.';
  }

  @override
  String get improvementRefusalQueued =>
      'Перегляд цієї розмови вже чекає на запуск.';

  @override
  String get workRefusalWakeQueueFull =>
      'Тут уже чекає забагато пробуджень. Спробуйте, коли деякі запустяться.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person підняв ліміт запуску з $oldCap до $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Людина';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Прийняту зміну навички $skill не вдалося завершити, бо навичку тим часом змінили. Пропозицію відкочено.';
  }

  @override
  String get workFeedOpenImprovement => 'Відкрити покращення';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повідомлень утримано на ліміті використання',
      many: '$count повідомлень утримано на ліміті використання',
      few: '$count повідомлення утримано на ліміті використання',
      one: '$count повідомлення утримано на ліміті використання',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Їх буде надіслано, коли особа, для якої працює запуск, продовжить його. Якщо його не продовжать протягом 7 днів після скидання, їх буде утримано для цієї особи.';

  @override
  String get wakeKindRuleFolded =>
      'Його замінила пізніша подія того самого спостереження.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Чекає на те, що налаштувало · перевірить знову до $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Введіть не більше $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Ліміт тепер $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'За розкладом';

  @override
  String get scheduleWakeReasonWatch => 'Спостереження';

  @override
  String get scheduleWakeReasonLimitReset => 'Після ліміту використання';

  @override
  String get scheduleWakeStatePending => 'Очікує';

  @override
  String get scheduleWakeStateHeld => 'Утримано';

  @override
  String get scheduleWakeStateClaimed => 'Запускається';

  @override
  String get scheduleWakeStateDelivered => 'Доставлено';

  @override
  String get scheduleWakeStateSkipped => 'Пропущено';

  @override
  String get scheduleWakeStateExpired => 'Минув строк';

  @override
  String get scheduleWakeStateCancelled => 'Скасовано';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'код виходу $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подій',
      many: '$count подій',
      few: '$count події',
      one: '$count подія',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Пробуджень ще не було.';

  @override
  String get scheduleWakesOlder => 'Показати старіші';

  @override
  String get improvementCandidateStaged =>
      'Запропонована навичка зберігається як окрема версія. Оцінка не змінює чинну навичку; навичка змінюється, лише коли пропозицію прийнято.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Вона продовжиться, коли прийде те, на що чекає, або перевірить знову о $time, якщо нічого не прийде.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Повідомлення, які утримує пауза через ліміт використання, не можна надіслати вручну, поки вона триває.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Повідомлення, які утримує пауза через ліміт використання, не можна надіслати вручну, поки вона триває. Ліміт скинеться о $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Ліміт скидається о $time. Їх буде надіслано, коли особа, для якої працює запуск, продовжить його.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Від $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Від когось іншого';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Утримане повідомлення може надіслати лише той, хто його написав.';

  @override
  String get steeringRefusalNotYours =>
      'Ці утримані повідомлення належать комусь іншому. Надіслати може лише той, хто написав повідомлення.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'У $pairedRuns парних запусках',
      many: 'У $pairedRuns парних запусках',
      few: 'У $pairedRuns парних запусках',
      one: 'У $pairedRuns парному запуску',
    );
    return '$_temp0, зміна розв’язала $candidateSolved, а чинна навичка розв’язала $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count завдань погіршилися зі зміною.',
      many: '$count завдань погіршилися зі зміною.',
      few: '$count завдання погіршилися зі зміною.',
      one: '$count завдання погіршилося зі зміною.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count завдань коштували більше зі зміною.',
      many: '$count завдань коштували більше зі зміною.',
      few: '$count завдання коштувало більше зі зміною.',
      one: '$count завдання коштувало більше зі зміною.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запусків зазнали помилки в harness.',
      many: '$count запусків зазнали помилки в harness.',
      few: '$count запуски зазнали помилки в harness.',
      one: '$count запуск зазнав помилки в harness.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete => 'Оцінку не виконано повністю.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Спливає $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person призупинив розклад для агента цієї розмови.',
      'other': '$person призупинив розклад для $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Схвалити завершення цілі може лише особа, яка запустила конвеєр.';

  @override
  String get goalCardObjective => 'Завдання цілі';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent із $cap, враховуючи кожен розклад у ланцюжку';
  }

  @override
  String get ccLoading => 'Завантаження';

  @override
  String get ccProgress => 'Перебіг';

  @override
  String get ccBreadcrumb => 'Навігаційний шлях';

  @override
  String get ccDialog => 'Діалогове вікно';

  @override
  String get ccResize => 'Змінити розмір';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (не перевірено)';
  }

  @override
  String prRowSelect(String title) {
    return 'Вибрати $title';
  }

  @override
  String get prTableSelectAll => 'Вибрати всі pull requests';

  @override
  String get generalSectionWakes => 'Пробудження';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пробуджень',
      many: '$count пробуджень',
      few: '$count пробудження',
      one: '$count пробудження',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count затримано',
      many: '$count затримано',
      few: '$count затримано',
      one: '$count затримано',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Розбудив: $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count знахідок',
      many: '$count знахідок',
      few: '$count знахідки',
      one: '$count знахідка',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count помилок',
      many: '$count помилок',
      few: '$count помилки',
      one: '$count помилка',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count відкрито';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status ($actor)';
  }

  @override
  String get documents => 'Документи';

  @override
  String get documentsRecent => 'Нещодавні';

  @override
  String get documentsMine => 'Мої документи';

  @override
  String get documentsSharedWithMe => 'Спільні зі мною';

  @override
  String get documentsRecentlyDeleted => 'Нещодавно видалені';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Новий документ';

  @override
  String get documentsNewCanvas => 'Нове полотно';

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
  String get documentsPinned => 'Закріплені';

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
  String get documentShare => 'Поділитися';

  @override
  String get documentShareMenu => 'Поділитися…';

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
  String get documentDelete => 'Видалити';

  @override
  String get documentRestore => 'Відновити';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Редагувати';

  @override
  String get documentEditorSplit => 'Розділити';

  @override
  String get documentEditorPreview => 'Перегляд';

  @override
  String get documentSaving => 'Збереження…';

  @override
  String get documentSaved => 'Збережено';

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
  String get documentCanvasToolSelect => 'Вибір';

  @override
  String get documentCanvasToolHand => 'Рука';

  @override
  String get documentCanvasToolDraw => 'Малювання';

  @override
  String get documentCanvasToolEraser => 'Гумка';

  @override
  String get documentCanvasToolArrow => 'Стрілка';

  @override
  String get documentCanvasToolText => 'Текст';

  @override
  String get documentCanvasToolRectangle => 'Прямокутник';

  @override
  String get documentCanvasToolEllipse => 'Еліпс';

  @override
  String get documentCanvasToolDiamond => 'Ромб';

  @override
  String get documentCanvasToolLine => 'Лінія';

  @override
  String get documentCanvasToolLaser => 'Лазерна указка';

  @override
  String get documentCanvasToolFill => 'Заливка';

  @override
  String get documentCanvasToolEmbed => 'Вбудування';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name занадто великий. Дошка приймає файли розміром до $megabytes МБ.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Завантажується $count файлу',
      many: 'Завантажується $count файлів',
      few: 'Завантажується $count файли',
      one: 'Завантажується $count файл',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Завантажено $count файлу',
      many: 'Завантажено $count файлів',
      few: 'Завантажено $count файли',
      one: 'Завантажено $count файл',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent з $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Очікування';

  @override
  String get documentCanvasUploadPaused => 'Призупинено';

  @override
  String get documentCanvasUploadPause => 'Призупинити завантаження';

  @override
  String get documentCanvasUploadResume => 'Продовжити завантаження';

  @override
  String get documentCanvasUploadCancel => 'Скасувати завантаження';

  @override
  String get documentCanvasToolLock =>
      'Залишати інструмент активним після малювання';

  @override
  String get documentCanvasMoreTools => 'Інші інструменти';

  @override
  String get documentCanvasMoreActions => 'Інші дії';

  @override
  String get documentCanvasStyle => 'Стиль';

  @override
  String get documentCanvasOrder => 'Порядок';

  @override
  String get documentCanvasBringToFront => 'На передній план';

  @override
  String get documentCanvasBringForward => 'Перемістити вперед';

  @override
  String get documentCanvasSendBackward => 'Перемістити назад';

  @override
  String get documentCanvasSendToBack => 'На задній план';

  @override
  String get documentCanvasAlign => 'Вирівнювання';

  @override
  String get documentCanvasAlignLeft => 'Вирівняти ліворуч';

  @override
  String get documentCanvasAlignCenterHorizontal => 'По центру по горизонталі';

  @override
  String get documentCanvasAlignRight => 'Вирівняти праворуч';

  @override
  String get documentCanvasAlignTop => 'Вирівняти за верхнім краєм';

  @override
  String get documentCanvasAlignCenterVertical => 'По центру по вертикалі';

  @override
  String get documentCanvasAlignBottom => 'Вирівняти за нижнім краєм';

  @override
  String get documentCanvasDistributeHorizontal => 'Розподілити по горизонталі';

  @override
  String get documentCanvasDistributeVertical => 'Розподілити по вертикалі';

  @override
  String get documentCanvasGroup => 'Згрупувати';

  @override
  String get documentCanvasUngroup => 'Розгрупувати';

  @override
  String get documentCanvasLink => 'Посилання';

  @override
  String get documentCanvasLock => 'Заблокувати';

  @override
  String get documentCanvasUnlock => 'Розблокувати';

  @override
  String get documentCanvasStrokeColor => 'Колір контуру';

  @override
  String get documentCanvasBackgroundColor => 'Колір фону';

  @override
  String get documentCanvasColorTransparent => 'Прозорий';

  @override
  String get documentCanvasOpacity => 'Непрозорість';

  @override
  String get documentCanvasSolid => 'Суцільна';

  @override
  String get documentCanvasStrokeWidth => 'Товщина контуру';

  @override
  String get documentCanvasWidthThin => 'Тонка';

  @override
  String get documentCanvasWidthMedium => 'Середня';

  @override
  String get documentCanvasWidthBold => 'Товста';

  @override
  String get documentCanvasWidthExtraBold => 'Дуже товста';

  @override
  String get documentCanvasStrokeStyle => 'Стиль контуру';

  @override
  String get documentCanvasStrokeDashed => 'Пунктир';

  @override
  String get documentCanvasStrokeDotted => 'Крапки';

  @override
  String get documentCanvasEdges => 'Кути';

  @override
  String get documentCanvasSharp => 'Гострі';

  @override
  String get documentCanvasRound => 'Округлі';

  @override
  String get documentCanvasArrowType => 'Тип стрілки';

  @override
  String get documentCanvasArrowSharpElbow => 'Гостра ламана';

  @override
  String get documentCanvasArrowheadStart => 'Початок стрілки';

  @override
  String get documentCanvasArrowheadEnd => 'Кінець стрілки';

  @override
  String get documentCanvasArrowheadNone => 'Немає';

  @override
  String get documentCanvasArrowheadBar => 'Риска';

  @override
  String get documentCanvasArrowheadDot => 'Крапка';

  @override
  String get documentCanvasArrowheadTriangle => 'Трикутник';

  @override
  String get documentCanvasFont => 'Шрифт';

  @override
  String get documentCanvasFontNormal => 'Звичайний';

  @override
  String get documentCanvasFontCode => 'Моноширинний';

  @override
  String get documentCanvasFontSize => 'Розмір шрифту';

  @override
  String get documentCanvasSizeSmall => 'Малий';

  @override
  String get documentCanvasSizeMedium => 'Середній';

  @override
  String get documentCanvasSizeLarge => 'Великий';

  @override
  String get documentCanvasSizeExtraLarge => 'Дуже великий';

  @override
  String get documentCanvasTextAlign => 'Вирівнювання тексту';

  @override
  String get documentCanvasTextAlignCenter => 'По центру';

  @override
  String get documentCanvasTextAlignMiddle => 'По середині';

  @override
  String get documentCanvasLinkEdit => 'Редагувати посилання';

  @override
  String get documentCanvasFindHint => 'Пошук на дошці';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current з $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Немає результатів';

  @override
  String get documentCanvasFindPrevious => 'Попередній збіг';

  @override
  String get documentCanvasFindNext => 'Наступний збіг';

  @override
  String get documentCanvasMinimap => 'Міні-карта';

  @override
  String get documentCanvasMinimapShow => 'Показати міні-карту';

  @override
  String get documentCanvasMinimapHide => 'Приховати міні-карту';

  @override
  String get documentCanvasExitZenMode => 'Вийти з режиму концентрації';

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
  String get documentRoleOwner => 'Власник';

  @override
  String get documentRoleEditor => 'Редактор';

  @override
  String get documentRoleViewer => 'Читач';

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
      'Цей документ змінили в іншому місці, поки ви його редагували. Оберіть, яку версію залишити.';

  @override
  String get documentConflictKeepMine => 'Залишити мою версію';

  @override
  String get documentConflictLoadLatest => 'Завантажити останню версію';

  @override
  String get documentSaveFailed => 'Не збережено';

  @override
  String documentBlockHeading(int level) {
    return 'Заголовок $level';
  }

  @override
  String get documentBlockCallout => 'Примітка';

  @override
  String get documentImagesFileType => 'Зображення';

  @override
  String get documentIconFileText => 'Документ';

  @override
  String get documentIconWorkflow => 'Процес';

  @override
  String get documentIconRocket => 'Запуск';

  @override
  String get documentIconLayers => 'Архітектура';

  @override
  String get documentIconCode => 'Код';

  @override
  String get documentIconTerminal => 'Термінал';

  @override
  String get documentIconCpu => 'Обчислення';

  @override
  String get documentIconNetwork => 'Мережа';

  @override
  String get documentIconBug => 'Баг';

  @override
  String get documentIconShield => 'Безпека';

  @override
  String get documentIconKeyRound => 'Ключі';

  @override
  String get documentIconCompass => 'Дорожня карта';

  @override
  String get documentIconBookMarked => 'Довідник';

  @override
  String get documentIconNotebookText => 'Нотатки';

  @override
  String get documentIconLightbulb => 'Ідея';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Агент';

  @override
  String get documentIconTarget => 'Ціль';

  @override
  String get documentIconFlag => 'Віха';

  @override
  String get documentIconFlame => 'Гаряче';

  @override
  String get documentIconTrophy => 'Досягнення';

  @override
  String get documentIconUsers => 'Команда';

  @override
  String get documentIconFolder => 'Папка';

  @override
  String get documentIconGlobe => 'Публічне';

  @override
  String get triggerEventReviewBecameStale => 'Огляд застарів';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Нові коміти зробили активний огляд PR неактуальним.';

  @override
  String get reviewSeverityCritical => 'Критична';

  @override
  String get reviewSeverityMajor => 'Висока';

  @override
  String get reviewSeverityMinor => 'Низька';

  @override
  String get reviewSeverityTrivial => 'Дрібна';

  @override
  String get reviewSeverityInfo => 'Інфо';

  @override
  String get reviewVerdictShip => 'Схвалити';

  @override
  String get reviewVerdictHold => 'Відкласти';

  @override
  String get reviewVerdictBlock => 'Блокувати';

  @override
  String get reviewSuggestedChange => 'Запропонована зміна';

  @override
  String get reviewFilters => 'Фільтри';

  @override
  String get reviewClearFilters => 'Очистити';

  @override
  String get reviewFindingReply => 'Відповісти';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Функції, які можна спробувати до їх завершення. Кожна пояснює, що станеться з вашою роботою, поки вона вимкнена.';

  @override
  String get settingsLabsEmptyTitle => 'Зараз немає чого спробувати';

  @override
  String get settingsLabsEmptyDescription =>
      'Функція, що ще тестується, з\'явиться тут зі своїм перемикачем. Усе в цій версії вже увімкнено для всіх.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Обслуговування';

  @override
  String get settingsMaintenanceDescription =>
      'Діагностика та приватність, резервні копії й збірка, на якій працює цей сервер.';

  @override
  String settingsChangedCount(int count) {
    return 'змінено: $count';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Відновити значення пристрою за замовчуванням';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Відновити значення пристрою за замовчуванням?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Відновити';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Усі налаштування тут уже мають значення за замовчуванням.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Пісочницю буде знову увімкнено з механізмом, який обрано автоматично. Комп\'ютер не засинатиме, поки працюють агенти, а ведення журналу вимкнеться. Звіти про збої та спільний доступ до diff залишаться такими, як ви їх налаштували. Змінюється лише цей пристрій.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Значок у системному лотку знову з\'явиться, закриття вікна залишатиме застосунок запущеним, а запуск після входу відкриватиме вікно. Чи запускається застосунок після входу, не змінюється. Змінюється лише цей пристрій.';

  @override
  String get settingsDesktopAppOnly => 'Доступно в настільному застосунку.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Встановіть libmpv на цей комп\'ютер і перезапустіть застосунок, щоб вибрати, де відтворюватиметься звук.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Браузер працює з версією, яку надає цей сайт, тож оновлення приходять разом з оновленням сайту.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Блокування вмісту працює у вбудованому читачі настільного застосунку.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Вбудована читалка тут недоступна. Статті відкриваються у вашому браузері.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Щоб користуватися списками фільтрів, увімкніть блокування реклами та трекерів.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Щоб вибрати довірені сайти, увімкніть блокування реклами та трекерів.';

  @override
  String get notificationsOffSoundReason =>
      'Щоб вибрати звук, увімкніть сповіщення.';

  @override
  String get notificationsOffScheduleReason =>
      'Щоб налаштувати час надходження сповіщень, увімкніть їх.';

  @override
  String get notificationsOffEventsReason =>
      'Щоб вибрати, про які події сповіщати, увімкніть сповіщення.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return 'вимкнено $muted з $total';
  }

  @override
  String get notificationsQuietHoursWindow => 'Години';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Початок і кінець, у 24-годинному форматі.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Запрошувати учасників може лише адміністратор робочого простору.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Щоб налаштувати ротацію, додайте другий обліковий запис.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Щоб вибрати механізм, увімкніть пісочницю.';

  @override
  String get settingsPreviewSampleHeading =>
      'Pull request готовий до перевірки';

  @override
  String get settingsPreviewSampleBody =>
      'Два агенти завершили свої зміни, і всі перевірки пройшли.';

  @override
  String get settingsPreviewSampleCaption => 'Очікування на одного рецензента';

  @override
  String get settingsSearchHint => 'Пошук у налаштуваннях';

  @override
  String settingsSearchNoResults(String query) {
    return 'Жодне налаштування не відповідає «$query».';
  }

  @override
  String get settingsSearchClear => 'Очистити пошук';

  @override
  String get scmMenuPull => 'Отримати';

  @override
  String get scmMenuPush => 'Надіслати';

  @override
  String get scmMenuFetch => 'Завантажити';

  @override
  String get scmMenuCommitStaged => 'Закомітити проіндексовані';

  @override
  String get scmMenuCommitAll => 'Закомітити все';

  @override
  String get scmMenuUndoLastCommit => 'Скасувати останній коміт';

  @override
  String get scmMenuAmend => 'Змінити останній коміт';

  @override
  String get scmMenuAmendStaged => 'Змінити останній коміт проіндексованими';

  @override
  String get scmMenuAmendAll => 'Змінити останній коміт усіма змінами';

  @override
  String get scmMenuCopyPatch => 'Копіювати як патч';

  @override
  String get scmMenuPullPush => 'Отримати, надіслати';

  @override
  String get scmMenuSync => 'Синхронізувати';

  @override
  String get scmMenuPullRebase => 'Отримати (rebase)';

  @override
  String get scmMenuFetchPrune => 'Завантажити (prune)';

  @override
  String get scmMenuBranch => 'Гілка';

  @override
  String get scmMenuMerge => 'Злити…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Створити…';

  @override
  String get scmMenuRename => 'Перейменувати…';

  @override
  String get scmMenuDelete => 'Видалити…';

  @override
  String get scmMenuDeleteRemote => 'Видалити на віддаленому…';

  @override
  String get scmMenuStash => 'Сховати';

  @override
  String get scmMenuStashUntracked => 'Сховати (з невідстежуваними)';

  @override
  String get scmMenuStashStaged => 'Сховати проіндексовані';

  @override
  String get scmMenuStashApplyLatest => 'Застосувати останнє сховане';

  @override
  String get scmMenuStashApply => 'Застосувати…';

  @override
  String get scmMenuStashPopLatest => 'Витягти останнє сховане';

  @override
  String get scmMenuStashPop => 'Витягти…';

  @override
  String get scmMenuStashDrop => 'Відкинути…';

  @override
  String get scmMenuStashDropAll => 'Відкинути все…';

  @override
  String get scmPickMergeBranch => 'Виберіть гілку для злиття';

  @override
  String get scmPickRebaseBranch => 'Виберіть гілку для rebase';

  @override
  String get scmRenameBranchTitle => 'Перейменувати гілку';

  @override
  String get scmPickDeleteBranch => 'Виберіть гілку для видалення';

  @override
  String get scmPickDeleteRemoteBranch =>
      'Виберіть віддалену гілку для видалення';

  @override
  String get scmCreateTagTitle => 'Створити мітку';

  @override
  String get scmTagName => 'Назва мітки';

  @override
  String get scmTagMessage => 'Повідомлення (необов\'язково)';

  @override
  String get scmPickDeleteTag => 'Виберіть мітку для видалення';

  @override
  String get scmPickDeleteRemoteTag =>
      'Виберіть мітку для видалення на віддаленому';

  @override
  String get scmPickStashApply => 'Виберіть сховане для застосування';

  @override
  String get scmPickStashPop => 'Виберіть сховане для витягнення';

  @override
  String get scmPickStashDrop => 'Виберіть сховане для відкидання';

  @override
  String get scmNoStashes => 'Немає схованих змін';

  @override
  String get scmNothingToPick => 'Немає що вибрати';

  @override
  String get scmDeleteUnmergedTitle => 'Видалити незлиту гілку?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ містить коміти, яких немає в жодній іншій гілці. Видалення їх втратить.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Видалити гілку на віддаленому?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ буде видалено з віддаленого для всіх.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Видалити мітку на віддаленому?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ буде видалено з віддаленого для всіх.';
  }

  @override
  String get scmDropStashTitle => 'Відкинути сховане?';

  @override
  String get scmDropStashBody => 'Зміни в цьому схованому буде втрачено.';

  @override
  String get scmDropAllStashesTitle => 'Відкинути все сховане?';

  @override
  String get scmDropAllStashesBody =>
      'Зміни в усіх схованих цього робочого каталогу буде втрачено.';

  @override
  String get scmDrop => 'Відкинути';

  @override
  String get scmPulled => 'Отримано';

  @override
  String get scmUpToDate => 'Уже актуально';

  @override
  String get scmPullFailed => 'Не вдалося отримати';

  @override
  String get scmFetched => 'Завантажено';

  @override
  String get scmCommitUndone => 'Останній коміт скасовано';

  @override
  String scmMerged(String ref) {
    return 'Злито ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebase на ⁨$ref⁩ виконано';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Перейменовано на ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Видалено ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Видалено ⁨$branch⁩ на віддаленому';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Мітку ⁨$tag⁩ створено';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Мітку ⁨$tag⁩ видалено';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Мітку ⁨$tag⁩ видалено на віддаленому';
  }

  @override
  String get scmStashed => 'Сховано';

  @override
  String get scmStashApplied => 'Сховане застосовано';

  @override
  String get scmStashDropped => 'Сховане відкинуто';

  @override
  String get scmStashesDropped => 'Все сховане відкинуто';

  @override
  String get scmStashConflict =>
      'Застосовано з конфліктами. Вирішіть їх у файлах. Сховане збережено.';

  @override
  String get scmCommitMessageNeeded => 'Спочатку введіть повідомлення коміту';

  @override
  String get scmNoPatch => 'Немає змін для копіювання';

  @override
  String get scmActionFailed => 'Git не зміг це зробити';

  @override
  String get scmRefusalNoWorktree =>
      'У цьому просторі немає робочої копії репозиторію';

  @override
  String get scmRefusalDetached => 'Спершу перемкніться на гілку';

  @override
  String get scmRefusalInvalidName => 'Це ім\'я недійсне';

  @override
  String get scmRefusalUnknownRef => 'Його більше не існує';

  @override
  String get scmRefusalExists => 'Це ім\'я вже зайняте';

  @override
  String get scmRefusalDirty => 'Спершу закомітьте або скасуйте зміни';

  @override
  String get scmRefusalConflict => 'Виникне конфлікт, тому нічого не змінено';

  @override
  String get scmRefusalNothingToUndo =>
      'Немає попереднього коміту, до якого можна повернутися';

  @override
  String get scmRefusalCurrentBranch => 'Спершу перемкніться на іншу гілку';

  @override
  String get scmRefusalNotMerged => 'У гілці є незлиті коміти';

  @override
  String get scmRefusalDefaultBranch =>
      'Основну гілку не можна видалити звідси';

  @override
  String get scmRefusalStackLayer => 'Ця гілка є частиною стеку';

  @override
  String get scmRefusalNothingToStash => 'Немає змін для сховування';

  @override
  String get scmRefusalSharedStash =>
      'Сховані зміни недоступні в цьому робочому каталозі';

  @override
  String get scmRefusalTooLarge => 'Зміни занадто великі для копіювання';
}
