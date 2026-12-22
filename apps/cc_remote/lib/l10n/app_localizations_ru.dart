// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Control Center';

  @override
  String get back => 'Назад';

  @override
  String get cancel => 'Отмена';

  @override
  String get retry => 'Повторить';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get settings => 'Настройки';

  @override
  String get refresh => 'Обновить';

  @override
  String get approve => 'Одобрить';

  @override
  String get deny => 'Отклонить';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get agentQuestionHeader => 'Вопрос для вас';

  @override
  String get agentQuestionAnsweredLabel => 'Отвечено';

  @override
  String get agentQuestionSkip => 'Пропустить';

  @override
  String get agentQuestionSkippedLabel => 'Пропущено';

  @override
  String get agentQuestionFreeformHint => 'Введите ответ…';

  @override
  String get agentApprovalRequired => 'Требуется подтверждение';

  @override
  String get copyCommand => 'Скопировать команду';

  @override
  String get approveAndRemember => 'Разрешить на 8 часов';

  @override
  String get decline => 'Отклонить';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get send => 'Отправить';

  @override
  String get close => 'Закрыть';

  @override
  String get expand => 'Развернуть';

  @override
  String get zoomIn => 'Увеличить';

  @override
  String get zoomOut => 'Уменьшить';

  @override
  String get resetZoom => 'Сбросить масштаб';

  @override
  String get scanQrPrompt =>
      'Отсканируйте QR-код в Control Center, чтобы связать этот телефон.';

  @override
  String get scanQrHelp =>
      'Откройте камеру и наведите её на QR в Control Center. Телефон подключается напрямую по закрытому каналу.';

  @override
  String get connectingToMac => 'Подключение к Control Center…';

  @override
  String get connectingDetail =>
      'Устанавливается защищённое прямое соединение.';

  @override
  String get identityChangedTitle => 'Идентичность сервера изменилась';

  @override
  String get identityChangedBody =>
      'Этот сервер больше не совпадает с идентичностью, сохранённой при сопряжении. Возможно, сервер переустановили — или соединение перехватывают. В целях безопасности устройство не подключится. Удалите сопряжение и отсканируйте новый QR-код в Control Center.';

  @override
  String get removePairing => 'Удалить сопряжение';

  @override
  String get couldntConnect => 'Не удалось подключиться';

  @override
  String get pendingPairingTitle => 'Подключиться к этому серверу?';

  @override
  String get pendingPairingBody =>
      'По ссылке Control Center предлагает сопряжение с этим сервером. Продолжайте, только если вы сами это начали.';

  @override
  String get connect => 'Подключить';

  @override
  String get failureNotPaired =>
      'Нет сопряжения — отсканируйте QR-код в Control Center';

  @override
  String get failureUnreachable =>
      'Сервер недоступен ни по одному пути — проверьте, что он запущен, или используйте ту же сеть';

  @override
  String get failureIdentityChanged =>
      'Идентичность сервера изменилась — если его переустановили, сопрягите устройство заново';

  @override
  String get failureAuthRejected =>
      'Сервер отклонил это устройство — сопрягите его заново из Control Center';

  @override
  String get failureUnknown =>
      'Не удалось подключиться — нажмите, чтобы повторить';

  @override
  String get statusConnected => 'Подключено';

  @override
  String get statusConnecting => 'Подключение';

  @override
  String get statusOffline => 'Офлайн';

  @override
  String get statusIdentityMismatch => 'Идентичность не совпадает';

  @override
  String get statusNotPaired => 'Нет сопряжения';

  @override
  String get statusConfirmPairing => 'Подтвердите сопряжение';

  @override
  String get connectionFailed => 'Ошибка подключения';

  @override
  String get identityMismatchBanner =>
      'Идентичность сервера изменилась — подключение остановлено. Сопрягите устройство заново, чтобы продолжить.';

  @override
  String get tabInbox => 'Входящие';

  @override
  String get tabTickets => 'Тикеты';

  @override
  String get tabChat => 'Чат';

  @override
  String get tabPrs => 'PRs';

  @override
  String get tabCalendar => 'Календарь';

  @override
  String get tabNews => 'Новости';

  @override
  String tabWaitingCount(String label, int count) {
    return '$label, $count в ожидании';
  }

  @override
  String get updateAvailable => 'Доступна новая версия Control Center';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get language => 'Язык';

  @override
  String get device => 'Устройство';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get languageSystem => 'Системный';

  @override
  String get disconnectTapAgain =>
      'Нажмите ещё раз, чтобы отключить это устройство от Control Center';

  @override
  String get disconnectDevice => 'Отключить это устройство';

  @override
  String get disconnect => 'Отключить';

  @override
  String get chooseWorkspace => 'Выбрать рабочую область';

  @override
  String get workspaces => 'Рабочие пространства';

  @override
  String get workspacesLoadFailed => 'Не удалось загрузить рабочие области';

  @override
  String get noWorkspacesYet => 'Пока нет рабочих областей';

  @override
  String selectWorkspace(String name) {
    return 'Выбрать $name';
  }

  @override
  String get inboxLoadFailed => 'Не удалось загрузить входящие';

  @override
  String get allCaughtUp => 'Вы всё просмотрели';

  @override
  String get inboxNothingWaiting =>
      'Ничего не заблокировано, и нет pull request, ожидающих вас.';

  @override
  String get blocked => 'Заблокирован';

  @override
  String get sectionNeedsYourReview => 'Нужно ваше ревью';

  @override
  String get sectionReturnedToYou => 'Вернули вам';

  @override
  String get sectionApprovedAndReady => 'Одобрено и готово';

  @override
  String get sectionYourDrafts => 'Ваши черновики';

  @override
  String get sectionWaitingForReviewers => 'Ожидают ревьюеров';

  @override
  String get sectionMergingAndMerged => 'В слиянии и недавно слитые';

  @override
  String get sectionWaitingForAuthor => 'Ожидают автора';

  @override
  String waitingAgo(String ago) {
    return 'ожидает $ago';
  }

  @override
  String get openConversation => 'Открыть переписку';

  @override
  String get calendarLoadFailed => 'Не удалось загрузить календарь';

  @override
  String get nothingScheduled => 'Ничего не запланировано';

  @override
  String get calendarEmptyDescription =>
      'Здесь появятся события из подключённых календарей.';

  @override
  String get agenda => 'Расписание';

  @override
  String get syncCalendarsNow => 'Синхронизировать календари';

  @override
  String get event => 'Событие';

  @override
  String get eventNotFound => 'Событие не найдено';

  @override
  String get eventNotFoundDescription =>
      'Возможно, оно вне окна расписания или удалено в источнике.';

  @override
  String get joinMeeting => 'Присоединиться к встрече';

  @override
  String attendeesCount(int count) {
    return 'Участники ($count)';
  }

  @override
  String get details => 'Подробности';

  @override
  String get allDay => 'Весь день';

  @override
  String get happeningNow => 'Идёт сейчас';

  @override
  String inDuration(String duration) {
    return 'Через $duration';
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
  String get attendeeAccepted => 'принято';

  @override
  String get attendeeDeclined => 'отклонено';

  @override
  String get attendeeMaybe => 'возможно';

  @override
  String get attendeeNoReply => 'нет ответа';

  @override
  String get organizer => 'организатор';

  @override
  String get calendarNoAccounts =>
      'Для этой рабочей области не подключён календарь. Подключите его в приложении для компьютера — вход сохранит токен на сервере.';

  @override
  String get calendarReauthNeeded =>
      'Нужно заново подключить аккаунт календаря — данные ниже могут быть устаревшими. Сделайте это в приложении для компьютера.';

  @override
  String get spacesLoadFailed => 'Не удалось загрузить пространства';

  @override
  String get noSpaces => 'Нет пространств';

  @override
  String get spacesEmptyDescription =>
      'Здесь появятся пространства этой рабочей области.';

  @override
  String get newSpaceFolder => 'Новая папка';

  @override
  String get folderName => 'Название папки';

  @override
  String get renameSpaceFolder => 'Переименовать папку';

  @override
  String get deleteSpaceFolder => 'Удалить папку';

  @override
  String get moveSpaceToFolder => 'Переместить в папку';

  @override
  String get removeSpaceFromFolder => 'Убрать из папки';

  @override
  String get spaceFolderActions => 'Действия с папкой';

  @override
  String get deleteFolderWithSpacesWarning =>
      'При безвозвратном удалении пространств их сообщения и рабочие деревья удаляются для всех. Это действие нельзя отменить.';

  @override
  String get deleteSpacesInFolder =>
      'Безвозвратно удалить пространства в этой папке';

  @override
  String get deleteFolderAndSpaces => 'Удалить папку и пространства';

  @override
  String get keepSpacesInFolder =>
      'В противном случае пространства останутся вне папок.';

  @override
  String get create => 'Создать';

  @override
  String get otherSpaces => 'Другие пространства';

  @override
  String get folderUpdateFailed => 'Не удалось обновить папки';

  @override
  String get thread => 'Переписка';

  @override
  String get agentWorking => 'Агент работает';

  @override
  String get messagesLoadFailed => 'Не удалось загрузить сообщения';

  @override
  String get noMessagesYet => 'Пока нет сообщений';

  @override
  String get noMessagesDescription =>
      'Отправьте сообщение, чтобы начать переписку.';

  @override
  String get agentResponding => 'Агент отвечает';

  @override
  String get agentFinished => 'Агент завершил работу';

  @override
  String attachmentsTooLarge(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names слишком большие, чтобы отправить отсюда.',
      one: '$names слишком большой, чтобы отправить отсюда.',
    );
    return '$_temp0';
  }

  @override
  String get teammate => 'Коллега';

  @override
  String get systemSender => 'Система';

  @override
  String get agent => 'Агент';

  @override
  String get attachFile => 'Прикрепить файл';

  @override
  String get messageHint => 'Сообщение';

  @override
  String get articlesLoadFailed => 'Не удалось загрузить статьи';

  @override
  String get noArticles => 'Нет статей';

  @override
  String get articlesEmptyDescription =>
      'Новые статьи появятся здесь по мере обновления лент.';

  @override
  String get unread => 'Непрочитанные';

  @override
  String get allFeeds => 'Все ленты';

  @override
  String get save => 'Сохранить';

  @override
  String get unsave => 'Убрать из сохранённых';

  @override
  String get readFullArticle => 'Читать статью целиком';

  @override
  String get ticketsLoadFailed => 'Не удалось загрузить тикеты';

  @override
  String get noTickets => 'Нет тикетов';

  @override
  String get ticketsEmptyDescription =>
      'Тикеты этого рабочего пространства появятся здесь.';

  @override
  String get all => 'Все';

  @override
  String get ticket => 'Тикет';

  @override
  String get ticketLoadFailed => 'Не удалось загрузить тикет';

  @override
  String assignedTo(String name) {
    return 'Назначен: $name';
  }

  @override
  String get openInBrowser => 'Открыть в браузере';

  @override
  String get status => 'Статус';

  @override
  String get assign => 'Назначить';

  @override
  String get reassign => 'Переназначить';

  @override
  String get statusOpen => 'Открыт';

  @override
  String get statusInProgress => 'В работе';

  @override
  String get statusBlocked => 'Заблокирован';

  @override
  String get statusInReview => 'На проверке';

  @override
  String get statusDone => 'Готово';

  @override
  String get statusBacklog => 'Бэклог';

  @override
  String get lensNeedsMe => 'Нужен я';

  @override
  String get lensMine => 'Мои';

  @override
  String get prsLoadFailed => 'Не удалось загрузить pull request’ы';

  @override
  String get noOpenPullRequests => 'Нет открытых pull request';

  @override
  String get nothingWaitingOnReview => 'Нет запросов на вашу проверку';

  @override
  String get noOwnOpenPullRequests => 'У вас нет открытых pull request’ов';

  @override
  String get nothingBlocked => 'Ничего не заблокировано';

  @override
  String get prsEmptyDescription =>
      'Здесь появятся pull request’ы репозиториев этого рабочего пространства.';

  @override
  String get refreshPullRequests => 'Обновить pull request’ы';

  @override
  String get noForgeConnected =>
      'На сервере не подключена forge, поэтому pull request’ы получить нельзя. Подключите её в приложении для компьютера.';

  @override
  String get draft => 'Черновик';

  @override
  String get merged => 'Слито';

  @override
  String get closed => 'Закрыто';

  @override
  String get open => 'Открыт';

  @override
  String get approved => 'Одобрено';

  @override
  String get changesRequested => 'Запрошены изменения';

  @override
  String get reviewRequired => 'Нужна проверка';

  @override
  String get checksPassing => 'Проверки пройдены';

  @override
  String get checksFailing => 'Проверки не проходят';

  @override
  String get checksRunning => 'Проверки выполняются';

  @override
  String prSemanticLabel(String title, String status) {
    return '$title, $status';
  }

  @override
  String get pullRequest => 'Pull request';

  @override
  String get prLoadFailed => 'Не удалось загрузить этот pull request';

  @override
  String get openOnForge => 'Открыть на forge';

  @override
  String get requestChangesNeedsComment =>
      'Добавьте комментарий, что нужно изменить.';

  @override
  String get conversation => 'Обсуждение';

  @override
  String get files => 'Файлы';

  @override
  String get checks => 'Проверки';

  @override
  String labelWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String filesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлов',
      one: '1 файл',
    );
    return '$_temp0';
  }

  @override
  String commitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коммитов',
      one: '1 коммит',
    );
    return '$_temp0';
  }

  @override
  String get conflicts => 'Конфликты';

  @override
  String get reviewers => 'Ревьюеры';

  @override
  String get noDescriptionNoComments => 'Пока нет описания и комментариев.';

  @override
  String get noChangedFiles => 'Нет изменённых файлов.';

  @override
  String get noChecksReported => 'Для head-коммита нет отчётов о проверках.';

  @override
  String get reviewCommentHint => 'Оставьте комментарий к проверке…';

  @override
  String get comment => 'Комментировать';

  @override
  String get commentPosted => 'Комментарий отправлен';

  @override
  String get request => 'Запросить';

  @override
  String get squashAndMerge => 'Объединить и слить';

  @override
  String noActionsAvailable(String status) {
    return '$status — нет доступных действий.';
  }

  @override
  String get reviewApproved => 'одобрил';

  @override
  String get reviewRequestedChanges => 'запросил изменения';

  @override
  String get reviewCommented => 'оставил отзыв';

  @override
  String get reviewPending => 'ожидает';

  @override
  String get unknownAuthor => 'неизвестно';

  @override
  String get githubBotAccount => 'Бот';

  @override
  String hideDiffFor(String file) {
    return 'Скрыть diff для $file';
  }

  @override
  String showDiffFor(String file) {
    return 'Показать diff для $file';
  }

  @override
  String get checkRunning => 'выполняется';

  @override
  String get checkPassed => 'успешно';

  @override
  String get checkFailed => 'ошибка';

  @override
  String get checkCancelled => 'отменено';

  @override
  String get checkSkipped => 'пропущено';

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
      'Текстового diff для этого файла нет — он бинарный или слишком большой, чтобы forge его вернул.';

  @override
  String showRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать оставшиеся $count строк',
      one: 'Показать оставшуюся строку',
    );
    return '$_temp0';
  }

  @override
  String unchangedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count неизменённых строк',
      one: '1 неизменённая строка',
    );
    return '$_temp0';
  }

  @override
  String get jumpToLatest => 'К последнему';

  @override
  String get streaming => 'Стриминг';

  @override
  String get working => 'Работает';

  @override
  String get input => 'Вход';

  @override
  String get output => 'Выход';

  @override
  String get now => 'сейчас';

  @override
  String agoMinutes(int count) {
    return '$countм';
  }

  @override
  String agoHours(int count) {
    return '$countч';
  }

  @override
  String agoDays(int count) {
    return '$countд';
  }

  @override
  String get today => 'Сегодня';

  @override
  String get tomorrow => 'Завтра';

  @override
  String get yesterday => 'Вчера';

  @override
  String durationMinutes(int count) {
    return '$countм';
  }

  @override
  String durationHours(int count) {
    return '$countч';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String get mobileConversations => 'Разговоры';

  @override
  String get mobileNewConversation => 'Новый разговор';

  @override
  String get mobileConversationName => 'Название разговора';

  @override
  String get mobileRename => 'Переименовать';

  @override
  String get mobileManageSpace => 'Управление пространством';

  @override
  String get mobileArchived => 'В архиве';

  @override
  String get mobileSearchMessages =>
      'Поиск по всем сообщениям в этом пространстве';

  @override
  String get mobileSearch => 'Поиск';

  @override
  String get mobileNoResults => 'Ничего не найдено';

  @override
  String get mobileReopen => 'Открыть снова';

  @override
  String get mobileArchive => 'Архивировать';

  @override
  String get mobileProgress => 'Прогресс и контекст';

  @override
  String get mobileReadFailed => 'Не удалось отметить разговор как прочитанный';

  @override
  String get mobileSendFailed => 'Сообщение не отправлено. Черновик сохранён.';

  @override
  String get sentAttachmentUnavailable => 'Вложение недоступно';

  @override
  String get sentAttachmentLoadFailed => 'Не удалось загрузить вложение';

  @override
  String get mobileActionFailed => 'Не удалось выполнить действие';

  @override
  String get mobileRemove => 'Удалить';

  @override
  String get mobileLinkedMessage => 'Связанное сообщение';

  @override
  String get mobileOlderMessages => 'Более ранние сообщения';

  @override
  String get mobileMessageActions => 'Действия с сообщением';

  @override
  String get mobileOpenThread => 'Открыть ветку';

  @override
  String get mobileCopyLink => 'Копировать ссылку';

  @override
  String get mobileStopRun => 'Остановить запуск';

  @override
  String get mobileStopRunConfirm =>
      'Остановить запуск агента? Уже выполненная работа сохранится.';

  @override
  String get mobileControlUnsupported =>
      'Этот запуск завершён или не поддерживает это действие.';

  @override
  String get mobilePauseRequested => 'Пауза запрошена после следующего шага';

  @override
  String get mobileResumed => 'Запуск возобновлён';

  @override
  String get mobileStopRequested => 'Остановка запрошена';

  @override
  String get mobileQueuedMessages => 'Сообщения в очереди';

  @override
  String get mobilePauseRun => 'Пауза после следующего шага';

  @override
  String get mobileResumeRun => 'Продолжить';

  @override
  String get mobileEditQueued => 'Изменить сообщение в очереди';

  @override
  String get mobileSteerNow => 'Изменить ход работы сейчас';

  @override
  String get mobileMoveUp => 'Вверх';

  @override
  String get mobileMoveDown => 'Вниз';

  @override
  String get mobileQueueChanged =>
      'Очередь изменилась или этот запуск не поддерживает изменение хода работы на лету. Обновите страницу и повторите попытку.';

  @override
  String get mobileActivity => 'Активность';

  @override
  String get mobilePermissions => 'Разрешения и аудит';

  @override
  String get mobileGoals => 'Цели под контролем';

  @override
  String get mobileCredentials => 'Подключения и учётные данные';

  @override
  String get mobileWorkspaceUnavailable =>
      'Это рабочее пространство недоступно или у вас больше нет к нему доступа.';

  @override
  String get mobilePrReviewThreads => 'Ветки обсуждения';

  @override
  String get mobilePrThreadsLoadFailed =>
      'Не удалось загрузить ветки обсуждения';

  @override
  String get mobilePrNoReviewThreads => 'Пока нет веток обсуждения строк кода';

  @override
  String get mobilePrCommentPermissionDenied =>
      'У вас нет права комментировать этот репозиторий.';

  @override
  String get mobilePrPermissionChecking =>
      'Проверяем права на комментирование…';

  @override
  String get mobilePrPermissionLoadFailed =>
      'Не удалось проверить права на комментирование. Повторите попытку.';

  @override
  String mobilePrThreadLine(String side, String line) {
    return '$side, строка $line';
  }

  @override
  String get mobilePrOriginalSide => 'Исходный';

  @override
  String get mobilePrSelectCommentLine => 'Выберите строку для комментария';

  @override
  String get mobilePrUpdatedSide => 'Обновлён';

  @override
  String get mobilePrThreadResolved => 'Разрешено';

  @override
  String get mobilePrReplyHint => 'Напишите ответ…';

  @override
  String get mobilePrCommentRequired =>
      'Напишите комментарий перед публикацией.';

  @override
  String get mobilePrReply => 'Ответить';

  @override
  String get mobilePrReopenThread => 'Открыть ветку снова';

  @override
  String get mobilePrResolveThread => 'Решить ветку';

  @override
  String get mobilePrResolvePermissionDenied =>
      'Только автор pull request или пользователь с правом записи может закрыть эту ветку.';

  @override
  String mobilePrCommentOnLine(String side, String line) {
    return 'Комментировать $side, строку $line';
  }

  @override
  String get mobilePrInlineCommentHint => 'Напишите комментарий к строке…';

  @override
  String get mobilePrPostInlineComment => 'Опубликовать комментарий';

  @override
  String get mobilePrCommentUnavailable =>
      'Комментарии к строкам недоступны для этого pull request.';

  @override
  String get mobilePrPatchUnavailable =>
      'Платформа Git не предоставила текстовый патч для этого файла.';

  @override
  String get mobilePrNoPatchForFile => 'Патч для этого файла недоступен.';

  @override
  String get mobileTicketNew => 'Новый тикет';

  @override
  String get mobileTicketCreate => 'Создать тикет';

  @override
  String get mobileTicketEdit => 'Изменить тикет';

  @override
  String get mobileTicketTitle => 'Название';

  @override
  String get mobileTicketTitleRequired =>
      'Введите название, чтобы сохранить тикет.';

  @override
  String get mobileTicketDescription => 'Описание';

  @override
  String get mobileTicketMarkdownHint => 'Добавьте подробности в Markdown';

  @override
  String get mobileTicketPriority => 'Приоритет';

  @override
  String get mobileTicketPriorityNone => 'Без приоритета';

  @override
  String get mobileTicketPriorityUrgent => 'Срочный';

  @override
  String get mobileTicketPriorityHigh => 'Высокий';

  @override
  String get mobileTicketPriorityMedium => 'Средний';

  @override
  String get mobileTicketPriorityLow => 'Низкий';

  @override
  String get mobileTicketLabels => 'Метки';

  @override
  String get mobileTicketLabelsHint => 'По одной метке на строку';

  @override
  String get mobileTicketLabelsHelp =>
      'Введите каждую метку на отдельной строке.';

  @override
  String mobileTicketWorkspaceProvider(String provider) {
    return 'Создан в $provider';
  }

  @override
  String get mobileTicketProviderLocal => 'Control Center';

  @override
  String get mobileTicketUnassigned => 'Не назначен';

  @override
  String get mobileTicketAssignedFilter => 'Назначенные';

  @override
  String get mobileTicketSearch => 'Поиск тикетов';

  @override
  String get mobileTicketSearchHint =>
      'Название, ключ, описание, метка или исполнитель';

  @override
  String get mobileTicketClearSearch => 'Очистить поиск тикетов';

  @override
  String get mobileTicketNoMatches => 'Подходящих тикетов нет';

  @override
  String get mobileTicketAdjustFilters =>
      'Попробуйте другой запрос или измените фильтры.';

  @override
  String get mobileTicketClearFilters => 'Сбросить фильтры';

  @override
  String get mobileTicketNotFound => 'Тикет не найден';

  @override
  String get mobileTicketNotFoundDescription =>
      'Возможно, тикет удалён или перенесён из этого рабочего пространства.';

  @override
  String get mobileTicketWorkspaceChanged =>
      'Рабочее пространство изменилось. Вернитесь в текущее пространство перед сохранением.';

  @override
  String get mobileTicketOpenLinkedSpace => 'Открыть связанное пространство';

  @override
  String get mobileTicketReadOnly =>
      'Для изменения тикетов нужно быть участником рабочего пространства.';

  @override
  String get permissionTitle => 'Разрешения';

  @override
  String get permissionWorkspaceFailed =>
      'Не удалось загрузить рабочее пространство';

  @override
  String get permissionNoWorkspace =>
      'Выберите рабочее пространство для просмотра разрешений.';

  @override
  String get permissionLoading => 'Загружаем разрешения…';

  @override
  String get permissionScopeDescription =>
      'Посмотрите, как принимается решение для каждого действия в этой области. Агенты и пространства могут наследовать правила рабочего пространства.';

  @override
  String get permissionScope => 'Область действия политики';

  @override
  String get permissionWorkspaceScope => 'Рабочее пространство';

  @override
  String get permissionSpaceScope => 'Пространство';

  @override
  String get permissionTargetsFailed =>
      'Не удалось загрузить объекты области действия';

  @override
  String get permissionNoTargets =>
      'В этой области действия нет доступных объектов.';

  @override
  String get permissionRoleFailed =>
      'Не удалось подтвердить вашу роль в рабочем пространстве';

  @override
  String get permissionMemberRequired =>
      'Для просмотра правил политики нужно быть участником рабочего пространства.';

  @override
  String get permissionRulesFailed => 'Не удалось загрузить правила политики';

  @override
  String get permissionAuditAdminOnly =>
      'История авторизаций доступна только администраторам рабочего пространства.';

  @override
  String get permissionAllow => 'Разрешить';

  @override
  String get permissionAsk => 'Спросить сначала';

  @override
  String get permissionDeny => 'Запретить';

  @override
  String get permissionFileDelete => 'Удалять файлы';

  @override
  String get permissionFileWriteOutsideWorktree =>
      'Записывать вне рабочего дерева';

  @override
  String get permissionGitCommit => 'Создавать коммиты';

  @override
  String get permissionGitPush => 'Отправлять коммиты';

  @override
  String get permissionPrCreate => 'Создавать pull request';

  @override
  String get permissionPrPublish => 'Обновлять или сливать pull request';

  @override
  String get permissionVendorSyncWrite =>
      'Записывать синхронизацию с поставщиком';

  @override
  String get permissionNetworkEgress => 'Подключаться к сети';

  @override
  String get permissionSecretAccess => 'Получать доступ к секретам';

  @override
  String get permissionPackageInstall => 'Устанавливать пакеты';

  @override
  String get permissionProcessSpawn => 'Запускать процессы';

  @override
  String get permissionWorkspaceMutation => 'Изменять рабочее пространство';

  @override
  String get permissionEnclosureControl => 'Управлять изолированной средой';

  @override
  String get permissionChangeFailed => 'Не удалось изменить правило';

  @override
  String get permissionEffectiveDescription =>
      'Действует в этой области без аргументов действия. Условные разрешения ниже применяются только к подходящим запросам; окончательное решение принимает сервер.';

  @override
  String get permissionScopedGrants => 'Правила в этой области';

  @override
  String get permissionModePreset => 'Пресет режима';

  @override
  String get permissionBuiltInDefault => 'Встроенное по умолчанию';

  @override
  String get permissionRemembered => 'Одобрение на время';

  @override
  String get permissionSource => 'Исходник';

  @override
  String permissionSetAtThisScope(String source) {
    return '$source · задано здесь';
  }

  @override
  String permissionInheritedFrom(String source) {
    return '$source · унаследовано';
  }

  @override
  String permissionExpiresAt(String date) {
    return 'Истекает $date';
  }

  @override
  String get permissionSetHere => 'Задать правило здесь';

  @override
  String get permissionConfirmRevoke => 'Подтвердить отзыв';

  @override
  String get permissionRevokeRule => 'Отозвать правило';

  @override
  String permissionCommandPrefix(String prefix) {
    return 'Префикс команды: $prefix';
  }

  @override
  String get permissionNoExpiry => 'Без срока действия';

  @override
  String get permissionExpired => 'Истекло';

  @override
  String get permissionExplicitRule => 'Явное правило';

  @override
  String get permissionEnforcementAdvisory =>
      'Рекомендательный режим: правила «Спросить сначала» записываются без запроса подтверждения';

  @override
  String get permissionEnforcementSoft =>
      'Мягкое применение: для исключения требуется авторизация';

  @override
  String get permissionEnforcementHard =>
      'Строгое применение: исключения невозможны';

  @override
  String permissionPaths(String paths) {
    return 'Пути: $paths';
  }

  @override
  String permissionRefs(String refs) {
    return 'Ссылки Git: $refs';
  }

  @override
  String permissionHosts(String hosts) {
    return 'Хосты: $hosts';
  }

  @override
  String permissionCommands(String commands) {
    return 'Команды: $commands';
  }

  @override
  String permissionTools(String tools) {
    return 'Инструменты: $tools';
  }

  @override
  String get permissionNotInEffect => 'Не действует, пока стоит «Запретить»';

  @override
  String permissionMaxCount(String count) {
    return 'Максимальное количество: $count';
  }

  @override
  String permissionMaxCents(String cents) {
    return 'Максимальная сумма в центах: $cents';
  }

  @override
  String get permissionAuditHeading => 'История авторизаций';

  @override
  String get permissionAuditDescription =>
      'Недавние решения, записанные сервером. Только администраторы могут просматривать журнал и проверять цепочку его хешей.';

  @override
  String permissionOnBehalfOf(String user) {
    return 'от имени $user';
  }

  @override
  String get permissionPrompted => 'Запрошено подтверждение человека';

  @override
  String get permissionVerifyChain => 'Проверить цепочку аудита';

  @override
  String get permissionVerifyFailed => 'Не удалось проверить цепочку аудита';

  @override
  String permissionChainIntact(String count) {
    return 'Цепочка не нарушена · проверено записей: $count';
  }

  @override
  String permissionChainBroken(String sequence, String reason) {
    return 'Цепочка нарушена на записи $sequence: $reason';
  }

  @override
  String get permissionAuditEmpty => 'Решения об авторизации пока не записаны.';

  @override
  String get permissionAuditFailed =>
      'Не удалось загрузить историю авторизаций';

  @override
  String get mobilePlanMissing =>
      'Этот план больше недоступен в рабочем пространстве.';

  @override
  String get mobilePlanProposed => 'Ожидает проверки';

  @override
  String get mobilePlanApproved => 'Одобрен';

  @override
  String get mobilePlanRejected => 'Отклонено';

  @override
  String get mobilePlanSuperseded => 'Заменено';

  @override
  String get mobilePlanSteps => 'Шаги';

  @override
  String get mobilePlanNoSteps =>
      'Для этого плана не предложено ни одного шага.';

  @override
  String get mobilePlanAssumptions => 'Уточнения';

  @override
  String mobilePlanDependsOn(String keys) {
    return 'Зависит от $keys';
  }

  @override
  String get mobilePlanReject => 'Отклонить план';

  @override
  String get mobilePlanRejectConfirm =>
      'Отклонить этот план? Он не будет выполнен.';

  @override
  String get mobilePlanApproveAndRun => 'Одобрить и запустить';

  @override
  String get mobilePlanApproveConfirmTitle => 'Одобрить этот план?';

  @override
  String get mobilePlanApproveConfirm =>
      'Агент этого диалога сразу начнёт выполнять план. Запуск может повлечь расходы.';

  @override
  String get mobileGoalsTitle => 'Цели под контролем';

  @override
  String get mobileGoalsLoadFailed => 'Не удалось загрузить цели под контролем';

  @override
  String get mobileGoalsEmpty => 'Целей под контролем пока нет';

  @override
  String get mobileGoalsEmptyDescription =>
      'Задайте цель в пространстве или отправьте /goal в разговоре.';

  @override
  String get mobileGoalMissing =>
      'Эта цель больше недоступна в рабочем пространстве.';

  @override
  String get mobileGoalActive => 'Активен';

  @override
  String get mobileGoalPaused => 'Приостановлена';

  @override
  String get mobileGoalCompleted => 'Завершён';

  @override
  String get mobileGoalFailed => 'Сбой';

  @override
  String get mobileGoalCancelled => 'Отменён';

  @override
  String get mobileGoalBudgetExhausted => 'Бюджет исчерпан';

  @override
  String mobileGoalFailures(String count) {
    return 'Неудачных запусков подряд: $count';
  }

  @override
  String get mobileGoalFailedDescription =>
      'Контроллер остановился после повторных неудачных запусков. Подробности — в разговоре.';

  @override
  String get mobileGoalPause => 'Приостановить цель';

  @override
  String get mobileGoalResume => 'Возобновить цель';

  @override
  String get mobileGoalStop => 'Отменить цель';

  @override
  String get mobileGoalStopConfirm =>
      'Отменить эту цель без возможности возобновления?';

  @override
  String get mobileGoalRaiseBudget => 'Увеличить бюджет и возобновить';

  @override
  String mobileGoalRaiseTo(String amount) {
    return 'Увеличить бюджет до $amount и возобновить';
  }

  @override
  String mobileGoalRaiseConfirm(String oldCap, String newCap) {
    return 'Увеличить лимит затрат на эту цель с $oldCap до $newCap и возобновить расходы?';
  }

  @override
  String get mobileGoalOpenConversation => 'Открыть разговор о цели';

  @override
  String get mobileGoalCreate => 'Задать цель под контролем';

  @override
  String get mobileGoalChooseSpace => 'Запустить в пространстве';

  @override
  String get mobileGoalNoSpaces => 'Создайте пространство перед запуском цели.';

  @override
  String get mobileGoalObjectiveHint =>
      'Какого результата должен достичь агент?';

  @override
  String get mobileGoalBudgetUsd => 'Лимит затрат (USD)';

  @override
  String get mobileGoalCreateInvalid =>
      'Выберите пространство и агента, укажите цель и положительный лимит затрат в USD.';

  @override
  String mobileGoalCreateConfirm(String cap) {
    return 'Запустить цель под контролем с максимальными затратами $cap? Агент может начать сразу.';
  }

  @override
  String get mobileGoalUnavailable =>
      'Соединение с сервером ещё не готово. Повторите попытку после подключения.';

  @override
  String get mobileGoalConversationMissing =>
      'Выбранный разговор больше недоступен в рабочем пространстве.';

  @override
  String get mobileGoalCreateSent =>
      'Цель запущена. Состояние контроллера появится в этом списке.';

  @override
  String get mobileGoalStartRefused =>
      'Запуск цели не начался. Причину отказа контроллера можно узнать в разговоре.';

  @override
  String mobileGoalSelectedSpace(String name) {
    return 'Выбрано пространство: $name';
  }

  @override
  String get requestUnavailable =>
      'Этот запрос больше недоступен в активном рабочем пространстве.';

  @override
  String get requestAlreadyResolved => 'Этот запрос уже обработан.';

  @override
  String get inboxCredentialsBlocked => 'Учётные данные блокируют запуски';

  @override
  String get inboxSyncFailures => 'Сбои синхронизации с поставщиками';

  @override
  String get inboxConfigureCredentials => 'Настроить учётные данные';

  @override
  String get openTicket => 'Открыть тикет';

  @override
  String get activityTitle => 'Активность';

  @override
  String get activityClearAll => 'Очистить активность';

  @override
  String get activityClearConfirm =>
      'Вся активность, записанная для вас до сих пор, будет скрыта на всех устройствах. Новая активность продолжит появляться.';

  @override
  String get activityMarkAllRead => 'Отметить всё как прочитанное';

  @override
  String get activityMarkAllConfirm =>
      'Отметить всю активность в этом рабочем пространстве как прочитанную на всех ваших устройствах?';

  @override
  String get activityMarkRead => 'Отметить как прочитанное';

  @override
  String get activityMarkUnread => 'Отметить как непрочитанное';

  @override
  String get activityDismiss => 'Закрыть';

  @override
  String get activityResolved => 'Разрешено';

  @override
  String get activityOpen => 'Открыт';

  @override
  String get activityEmpty => 'Пока нет активности';

  @override
  String get activityLoadFailed => 'Не удалось загрузить активность';

  @override
  String get activityAgentWaiting => 'Агент ожидает ответа';

  @override
  String get activityAgentBlocked => 'Действие агента заблокировано';

  @override
  String get activityMessage => 'Новое сообщение';

  @override
  String get activityPullRequest => 'Обновление pull request';

  @override
  String get activityRig => 'Обновление изолированной среды';

  @override
  String get activityEvent => 'Обновить';

  @override
  String get activityPrReady => 'Pull request готов к слиянию';

  @override
  String get activityPrBlocked => 'Слияние pull request заблокировано';

  @override
  String get activityPrApproved => 'Pull request одобрен';

  @override
  String get activityPrChanges => 'Запрошены изменения';

  @override
  String get activityPrChecksFailed => 'Проверки pull request не пройдены';

  @override
  String get activityPrChecksRecovered =>
      'Проверки pull request снова пройдены';

  @override
  String get activityPrComment => 'Комментарий к pull request';

  @override
  String get activityPrPublished => 'Pull request опубликован';

  @override
  String get activityPrMerged => 'Pull request слит';

  @override
  String get activityPrMentioned => 'Упоминание в pull request';

  @override
  String get activityPrReviewRequested => 'Запрошено ревью';

  @override
  String get activityPrReviewStale => 'Нужно обновить ревью';

  @override
  String get activityTicketAssigned => 'Тикет назначен';

  @override
  String get activityTicketChanged => 'Статус тикета изменён';

  @override
  String get activityMeetingSoon => 'Встреча скоро начнётся';

  @override
  String get activityCalendarExpired => 'Истёк срок подключения календаря';

  @override
  String get activityRigControl => 'Управление изолированной средой изменилось';

  @override
  String get activityRigClosed => 'Изолированная среда остановлена';

  @override
  String get mobileSpacesSearch => 'Поиск пространств';

  @override
  String get mobileSpacesArchived => 'В архиве';

  @override
  String get mobileSpacesActive => 'Активен';

  @override
  String get mobileSpacesNew => 'Новое пространство';

  @override
  String get mobileSpacesManage => 'Управление пространством';

  @override
  String get mobileSpacesName => 'Название пространства';

  @override
  String get mobileSpacesMembers => 'Люди';

  @override
  String get mobileSpacesRepos => 'Репозитории';

  @override
  String get mobileSpacesAllRepos => 'Все связанные репозитории';

  @override
  String get mobileSpacesNoRepos => 'Нет репозиториев';

  @override
  String get mobileSpacesBaseBranch => 'Базовая ветка (необязательно)';

  @override
  String get mobileSpacesDefaultBranch => 'Ветка по умолчанию';

  @override
  String get mobileSpacesMode => 'Режим';

  @override
  String get modeAgent => 'Агент';

  @override
  String get modeReview => 'Ревью';

  @override
  String get modePlan => 'План';

  @override
  String get modeOrchestrate => 'Оркестрация';

  @override
  String get modeAgentDescription =>
      'Работает над самой задачей: читает и редактирует файлы, выполняет команды.';

  @override
  String get modePlanDescription =>
      'Читает и предлагает план на одобрение. Ничего не меняет, пока вы его не одобрите.';

  @override
  String get modeReviewDescription =>
      'Проверяет работу и сообщает о замечаниях. Ничего не меняет.';

  @override
  String get modeOrchestrateDescription =>
      'Поручает работу дочерним диалогам и контролирует их. Сам он не может редактировать файлы или выполнять команды.';

  @override
  String get mobileSpacesAutonomy => 'Переопределение автономии';

  @override
  String get mobileSpacesAutonomyInherited => 'Унаследовано';

  @override
  String get mobileSpacesAutonomyPropose => 'Только предлагать';

  @override
  String get mobileSpacesAutonomyApproval => 'Действовать с одобрения';

  @override
  String get mobileSpacesAutonomyFreely => 'Действовать свободно';

  @override
  String get mobileSpacesAutonomyNotice =>
      'Переопределение не отменяет запросы подтверждения и запреты политики действий. Изменять его могут только администраторы рабочего пространства.';

  @override
  String get mobileSpacesArchive => 'Архивировать пространство';

  @override
  String get mobileSpacesReopen => 'Открыть пространство снова';

  @override
  String get mobileSpacesSave => 'Сохранить изменения';

  @override
  String get mobileSpacesCreate => 'Создать пространство';

  @override
  String get mobileSpacesOperationFailed => 'Не удалось обновить пространство';

  @override
  String get mobileSpacesMissing =>
      'Пространство не найдено в рабочем пространстве';

  @override
  String get mobileSpacesEmptyName => 'Введите название пространства';

  @override
  String get mobileSpacesNoMatches => 'Подходящих пространств нет';

  @override
  String get mobileSpacesUnread => 'Непрочитанный ответ агента';

  @override
  String get mobileSpacesNeedsInput => 'Нужен ваш ответ';

  @override
  String get mobileSpacesRunning => 'Агент работает';

  @override
  String get mobileSpacesNoMembers =>
      'В рабочем пространстве нет других участников';

  @override
  String get mobileSpacesRepoError => 'Не удалось загрузить репозитории';

  @override
  String get mobileSpacesRetry => 'Повторить';

  @override
  String get mobileSpacesBranchUnavailable =>
      'При создании пространства выберите или укажите базовую ветку. У существующих пространств её нельзя изменить.';

  @override
  String get mobileSpacesArchivedEmpty => 'Нет архивных пространств';

  @override
  String get mobileSpacesAllRepoWarning =>
      'Новые репозитории, связанные с рабочим пространством, тоже будут включены сюда.';

  @override
  String get mobileSpacesCreatedRetry =>
      'Пространство создано. Повторите добавление людей или откройте страницу управления пространством.';

  @override
  String get progressTitle => 'Прогресс';

  @override
  String get progressConversation => 'Диалог';

  @override
  String get progressLoadFailed => 'Не удалось загрузить прогресс';

  @override
  String get progressUnavailable => 'Разговор недоступен';

  @override
  String get progressUnavailableDescription =>
      'Этот разговор не относится к активному рабочему пространству и пространству. Вернитесь в его пространство, чтобы продолжить.';

  @override
  String get progressSaveFailed => 'Не удалось обновить прогресс';

  @override
  String get progressGoal => 'Цель';

  @override
  String get progressNoGoal => 'Рабочая цель не задана';

  @override
  String get progressSetGoal => 'Задать цель';

  @override
  String get progressEditGoal => 'Изменить цель';

  @override
  String get progressClearGoal => 'Очистить цель';

  @override
  String get progressGoalRequired => 'Укажите цель перед сохранением.';

  @override
  String get progressTodos => 'Задачи';

  @override
  String get transcriptToolTodos => 'Задачи';

  @override
  String get transcriptToolSearchMemory => 'Поиск в памяти';

  @override
  String get transcriptToolRenderMedia => 'Показать медиа';

  @override
  String get progressNoTodos => 'Задач пока нет';

  @override
  String get progressNewTodo => 'Новая задача';

  @override
  String get progressAddTodo => 'Добавить задачу';

  @override
  String get progressEditTodo => 'Изменить задачу';

  @override
  String get progressTodoRequired => 'Укажите задачу перед сохранением.';

  @override
  String get progressTodoNoLongerExists =>
      'Эта задача была удалена. Обновите список и повторите попытку.';

  @override
  String get progressWorkspaceChanged =>
      'Активное рабочее пространство изменилось. Вернитесь к этому разговору и повторите попытку.';

  @override
  String progressRemoveTodo(String name) {
    return 'Удалить задачу $name';
  }

  @override
  String get progressPending => 'Ожидание';

  @override
  String get progressInProgress => 'В работе';

  @override
  String get progressCompleted => 'Завершён';

  @override
  String get progressMoveUp => 'Переместить задачу вверх';

  @override
  String get progressMoveDown => 'Переместить задачу вниз';

  @override
  String get progressRunTree => 'Запуски агентов';

  @override
  String get progressNoRuns => 'В этом разговоре ещё нет запусков';

  @override
  String get progressRunning => 'Выполняется';

  @override
  String get progressFailed => 'Сбой';

  @override
  String get progressUnknown => 'Неизвестно';

  @override
  String get progressHealthy => 'Активен';

  @override
  String get progressBlocked => 'Заблокирован';

  @override
  String get progressLooping => 'Повторяется по кругу';

  @override
  String get progressStalled => 'Не продвигается';

  @override
  String get progressDead => 'Неожиданно остановлен';

  @override
  String get progressQuiet => 'Вывода пока нет';

  @override
  String get progressCostReported => 'Стоимость по данным поставщика';

  @override
  String get progressCostNotional =>
      'Условная стоимость подписки по прайс-листу, не счёт к оплате';

  @override
  String get progressCostMixed => 'Разные источники данных о стоимости';

  @override
  String get progressCostEstimated => 'Оценка стоимости';

  @override
  String progressDurationSeconds(String seconds) {
    return '$seconds с';
  }

  @override
  String progressRunDetails(String model, String duration, String cost) {
    return 'Модель: $model · Время: $duration · Стоимость: $cost';
  }

  @override
  String progressStartedAt(String time) {
    return 'Запущено $time';
  }

  @override
  String progressLiveness(String state) {
    return 'Состояние: $state';
  }

  @override
  String progressRunTokens(String input, String output) {
    return 'Вход: $input · Выход: $output токенов';
  }

  @override
  String get progressOutputPreviewLimited =>
      'Показаны только первые 6 000 символов структурированного вывода.';

  @override
  String progressRetryOf(String runId) {
    return 'Повтор запуска $runId';
  }

  @override
  String get progressContext => 'Контекст и лимиты';

  @override
  String progressContextReading(String used, String window) {
    return '$used / $window токенов';
  }

  @override
  String get progressMeasured =>
      'Контекст последнего вызова по данным поставщика';

  @override
  String get progressEstimated =>
      'Оценка по сохранённому разговору и постоянному контексту';

  @override
  String get progressContextUnknown => 'Использование контекста ещё не указано';

  @override
  String progressContextPercent(String percent) {
    return '$percent% окна контекста';
  }

  @override
  String progressConversationTokens(String tokens) {
    return 'Сохранённый текущий разговор: примерно $tokens токенов';
  }

  @override
  String progressInspectionFor(String agent, String model) {
    return 'Постоянный контекст для $agent · $model';
  }

  @override
  String get progressContextSystem => 'Системный промпт';

  @override
  String get progressContextRules => 'Правила';

  @override
  String get progressContextSkills => 'Навыки';

  @override
  String get progressContextTools => 'Определения инструментов';

  @override
  String get progressContextMcp => 'Инструменты MCP';

  @override
  String get progressContextDeferred => 'Отложенные инструменты';

  @override
  String get progressContextSubagents => 'Дочерние диалоги';

  @override
  String get progressContextRunner => 'Внешний исполнитель';

  @override
  String get progressContextMemory => 'Память';

  @override
  String get progressContextHistory => 'История разговора';

  @override
  String progressContextSegment(String label, String tokens) {
    return '$label · $tokens токенов';
  }

  @override
  String progressContextPart(String title, String tokens) {
    return '$title · $tokens токенов';
  }

  @override
  String get progressOutputs => 'Недавние результаты';

  @override
  String get progressNoOutputs => 'Нет недавних результатов агентов';

  @override
  String get progressStructuredOutputsAbove =>
      'Структурированные результаты запусков показаны выше, в списке запусков агентов.';

  @override
  String get progressRecentOutputsOnly =>
      'Показаны только недавние сообщения. Откройте разговор, чтобы увидеть более раннюю работу.';

  @override
  String get progressPlan => 'План';

  @override
  String get progressArtifact => 'Артефакт';

  @override
  String get progressResult => 'Результат';

  @override
  String get progressHideArtifact => 'Скрыть артефакт';

  @override
  String get progressReadArtifact => 'Прочитать артефакт';

  @override
  String get progressArtifactUnavailable => 'Артефакт больше недоступен';

  @override
  String get progressArtifactPreviewLimited =>
      'Показан сокращённый просмотр этого артефакта.';

  @override
  String get progressDiagramSource => 'Исходный код диаграммы';

  @override
  String progressOpenAttachment(String name) {
    return 'Открыть $name';
  }

  @override
  String get progressOpenPlan => 'Открыть план';

  @override
  String get progressHidePlan => 'Скрыть план';

  @override
  String progressOpenDiff(String label) {
    return 'Просмотреть изменённые файлы: $label';
  }

  @override
  String get progressViewMessage => 'Посмотреть сообщение';

  @override
  String get pushTitle => 'Фоновые уведомления';

  @override
  String get pushIntro =>
      'Получайте личные оповещения, когда что-то требует внимания, даже если приложение закрыто. Подробности остаются внутри вашего зашифрованного соединения.';

  @override
  String get pushLoading => 'Проверяем настройки уведомлений…';

  @override
  String get pushError =>
      'Не удалось обновить уведомления. Проверьте подключение и повторите попытку.';

  @override
  String get pushEnable => 'Включить уведомления';

  @override
  String get pushDisable => 'Отключить уведомления';

  @override
  String get pushQuiet => 'Приостановить оповещения на этом устройстве';

  @override
  String get pushCategories => 'Уведомлять меня о';

  @override
  String get pushCategoryAgents => 'Агенты';

  @override
  String get pushCategoryMessages => 'Сообщения';

  @override
  String get pushCategoryPullRequests => 'Pull requests';

  @override
  String get pushCategoryTickets => 'Тикеты';

  @override
  String get pushCategoryCalendar => 'Календарь';

  @override
  String get pushCategoryMachines => 'Машины';

  @override
  String get pushSecureOrigin => 'Для уведомлений требуется HTTPS.';

  @override
  String get pushInstallIos =>
      'На iPhone или iPad добавьте приложение на экран «Домой» и откройте его оттуда, чтобы включить уведомления.';

  @override
  String get pushUnsupported =>
      'Этот браузер не поддерживает фоновые уведомления.';

  @override
  String get pushDenied =>
      'Браузер сообщает, что уведомления заблокированы. Проверьте разрешение для этого сайта и настройки уведомлений в браузере или на устройстве, затем обновите страницу.';

  @override
  String get pushOsHint =>
      'Браузеру также нужно разрешение на показ уведомлений в системных настройках устройства.';

  @override
  String get pushServiceUnavailable =>
      'Push-сервис браузера отклонил подписку. Некоторые браузеры, например Brave, по умолчанию отключают его: найдите параметр push-сообщений в настройках конфиденциальности браузера и повторите попытку.';

  @override
  String get pushWorkerUnavailable =>
      'Не удалось запустить службу уведомлений в этом браузере. Перезагрузите страницу и повторите попытку.';

  @override
  String get pushResubscribe => 'Переподключить уведомления';

  @override
  String get pushStatusEnabled => 'На этом устройстве уведомления включены.';

  @override
  String get pushStatusDisabled => 'На этом устройстве уведомления отключены.';

  @override
  String get credentialsTitle => 'Подключения и учётные данные';

  @override
  String get credentialsIntro =>
      'Подключите аккаунты, которые используют ваши запуски и интеграции. Секреты хранятся на вашем сервере, а не на этом телефоне.';

  @override
  String get credentialsModelProviders => 'Провайдеры моделей';

  @override
  String get credentialsOwnerOnly =>
      'Только владелец сервера может добавлять, подключать и удалять учётные данные поставщиков моделей. Эти ключи общие для всех рабочих пространств.';

  @override
  String get credentialsContactOwner =>
      'Попросите владельца сервера подключить поставщика, который нужен заблокированному запуску.';

  @override
  String get credentialsClaudeCode => 'Claude Code';

  @override
  String get credentialsClaudeHostOnly =>
      'Вход в Claude Code выполняется через CLI на хосте. Попросите владельца сервера войти в аккаунт или обновить авторизацию в терминале хоста; с телефона это сделать нельзя.';

  @override
  String get credentialsYourForgeAccounts => 'Ваши аккаунты на Git-платформах';

  @override
  String get credentialsYourTicketingAccount => 'Ваш аккаунт в системе тикетов';

  @override
  String get credentialsLocalTicketsNoLogin =>
      'Для локальных тикетов вход не нужен. Подключите Linear здесь, если ваше рабочее пространство использует Linear.';

  @override
  String get credentialsMembershipRequired =>
      'Чтобы управлять учётными данными Git-платформ и системы тикетов, присоединитесь к рабочему пространству. Запросите доступ у его администратора.';

  @override
  String get credentialsSwitchWorkspace =>
      'Эта ссылка ведёт в другое рабочее пространство. Переключитесь на него, прежде чем менять учётные данные.';

  @override
  String get credentialsReturnToInbox =>
      'Вернитесь во «Входящие», чтобы повторить заблокированный запуск после подключения учётных данных. Хост также автоматически проверяет отложенные запуски.';

  @override
  String get credentialsLoadFailed =>
      'Не удалось загрузить подключения. Проверьте связь с сервером и повторите попытку.';

  @override
  String get credentialsOperationFailed =>
      'Не удалось изменить это подключение. Проверьте связь с сервером, свои права и учётные данные, затем повторите попытку.';

  @override
  String get credentialsConnected => 'Подключено';

  @override
  String get credentialsNotConnected => 'Не подключено';

  @override
  String credentialsSignedInAs(String username) {
    return 'Вход выполнен как $username';
  }

  @override
  String get credentialsAccount => 'Подключённый аккаунт';

  @override
  String get credentialsStoredKey => 'Сохранённый ключ';

  @override
  String get credentialsActive => 'Активен';

  @override
  String get credentialsRemove => 'Удалить';

  @override
  String get credentialsRemoveConfirm =>
      'Удалить сохранённые учётные данные? Возможно, потребуется войти снова.';

  @override
  String get credentialsApiKey => 'API-ключ';

  @override
  String get credentialsApiKeyHint => 'Вставьте API-ключ поставщика';

  @override
  String get credentialsBrowserLogin => 'Войти через браузер';

  @override
  String get credentialsSignInAgain => 'Войдите снова';

  @override
  String get credentialsWaitingForLogin => 'Ожидаем авторизацию в браузере…';

  @override
  String get credentialsConnectCodePrompt => 'Код подтверждения';

  @override
  String get credentialsConnectCodeMalformed =>
      'Это не похоже на код входа. Коды состоят из 8 букв и цифр.';

  @override
  String get credentialsSignInInvalidCode =>
      'Этот код не подходит к этому входу. Проверьте его и попробуйте снова.';

  @override
  String get credentialsSignInTooManyCodes =>
      'Слишком много неверных кодов. Начните вход заново.';

  @override
  String get credentialsSignInRetryLater =>
      'Служба входа сейчас не отвечает. Подождите минуту и попробуйте снова.';

  @override
  String get credentialsSignInRefused =>
      'Вход отклонён. Начните его заново и подтвердите все запрошенные разрешения.';

  @override
  String get credentialsSignInNotSaved =>
      'Вход выполнен, но сервер не смог его сохранить. Попробуйте снова.';

  @override
  String credentialsSignInUnavailable(String provider) {
    return 'Вход в $provider на этом сервере ещё не настроен.';
  }

  @override
  String get credentialsSignInPhoneUnreachable =>
      'Адрес возврата входа на этом сервере недоступен с телефона по защищённому соединению. Войдите в настольном приложении или попросите владельца сервера настроить общедоступный адрес HTTPS.';

  @override
  String get credentialsLoginTimedOut =>
      'Время для входа истекло. Начните заново.';

  @override
  String get credentialsCopyCode => 'Скопировать код';

  @override
  String get credentialsDeviceCodeHint =>
      'Подтвердите этот код на странице поставщика. Не закрывайте этот экран, пока сервер завершает вход.';

  @override
  String get credentialsPasteRedirect =>
      'Код авторизации или URL перенаправления';

  @override
  String get credentialsPasteRedirectHint =>
      'Вставьте код или полный URL перенаправления от поставщика';

  @override
  String get credentialsCompleteLogin => 'Завершить вход';

  @override
  String get credentialsUpdateToken => 'Обновить токен';

  @override
  String get credentialsAddToken => 'Добавить токен';

  @override
  String get credentialsPersonalToken => 'Персональный токен доступа';

  @override
  String get credentialsPersonalTokenHint =>
      'Вставьте персональный токен доступа';

  @override
  String get credentialsStopWatching => 'Прекратить отслеживание';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Срок входа в Claude Code истёк';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Запуск остановлен, потому что аккаунт Claude Code не вошёл в систему или его вход больше не работает. Войдите в Настройки → Сервер → Провайдеры моделей, затем повторите ход.';

  @override
  String get transcriptSignInExpiredTitle => 'Срок входа к провайдеру истёк';

  @override
  String get transcriptSignInExpiredBody =>
      'Запуск остановлен, потому что учётные данные провайдера больше не работают. Переподключите их в Настройки → Сервер → Провайдеры моделей, затем повторите ход.';

  @override
  String get permissionHostExecution => 'Выполнение команд на хосте';

  @override
  String get permissionControlPlaneWrite =>
      'Изменять пространства, разговоры и запуски';

  @override
  String get permissionControlPlaneDelete =>
      'Удалять пространства, пайплайны и запуски';

  @override
  String get permissionAutomationChange =>
      'Изменять пайплайны, триггеры и расписания';

  @override
  String get permissionRunStart =>
      'Начинать запуски в других пространствах и пайплайнах';

  @override
  String credentialsSignInLapsed(String provider) {
    return 'Ваш вход в $provider истёк. Войдите снова.';
  }

  @override
  String get credentialsSignInPaused =>
      'Приостановлено: служба входа этого рабочего пространства изменилась. Вход снова заработает, когда служба вернётся.';

  @override
  String credentialsProviderUnreachable(String provider) {
    return 'Сейчас не удаётся связаться с $provider. Повторяем попытку.';
  }

  @override
  String get credentialsScopeWorkspace => 'Только это рабочее пространство';

  @override
  String get credentialsScopeAllWorkspaces => 'Все рабочие пространства';

  @override
  String get credentialsRemoveConfirmWorkspace =>
      'Удалить сохранённые учётные данные из этого рабочего пространства? Другие сохранят свои.';

  @override
  String get credentialsRemoveConfirmAllWorkspaces =>
      'Удалить сохранённые учётные данные из всех рабочих пространств, которые их используют?';

  @override
  String get credentialsSignInServerRestarted =>
      'Сервер перезапустился. Начните вход заново.';

  @override
  String repoAccessInstallApp(String owner, String names) {
    return 'Установите GitHub App в $owner, чтобы автоматизация получила доступ к $names. Нажмите, чтобы открыть GitHub.';
  }

  @override
  String repoAccessAskAdminInstall(String owner, String names) {
    return 'GitHub App не установлено в $owner, поэтому автоматизация не видит $names. Попросите администратора рабочего пространства установить его.';
  }

  @override
  String repoAccessAddToApp(String names) {
    return 'Добавьте $names в репозитории GitHub App. Нажмите, чтобы открыть GitHub.';
  }

  @override
  String repoAccessAskAdminAdd(String names) {
    return 'GitHub App пока не видит $names. Попросите администратора рабочего пространства добавить их в его репозитории.';
  }

  @override
  String repoAccessSuspended(String names) {
    return 'Установка GitHub App приостановлена. Автоматизация для $names приостановлена, пока владелец аккаунта не возобновит установку на GitHub.';
  }

  @override
  String repoAccessOwnerCannotSee(String names) {
    return 'Ответственный за автоматизацию этого рабочего пространства больше не видит $names, поэтому там ничего не выполняется от его имени.';
  }

  @override
  String repoAccessOwnerNotSignedIn(String names) {
    return 'Ответственный за автоматизацию этого рабочего пространства не вошёл в forge, поэтому автоматизация для $names ждёт его входа.';
  }

  @override
  String repoAccessRetrying(String names) {
    return 'Не удалось проверить доступ к $names. Повторяем попытку.';
  }

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Войдите в $forge, чтобы видеть pull requests из других репозиториев: $count',
      one: 'Войдите в $forge, чтобы видеть pull requests ещё из 1 репозитория',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скрыто репозиториев, которые не видит ваш аккаунт $forge: $count',
      one: '1 репозиторий скрыт, потому что ваш аккаунт $forge его не видит',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Скрыто репозиториев, к которым у вас нет доступа в этом рабочем пространстве: $count',
      one:
          '1 репозиторий скрыт, потому что у вас нет к нему доступа в этом рабочем пространстве',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Проверяем ваш доступ к другим репозиториям: $count…',
      one: 'Проверяем ваш доступ ещё к 1 репозиторию…',
    );
    return '$_temp0';
  }

  @override
  String get credentialsAtlassianEmail => 'Email аккаунта Atlassian';

  @override
  String get credentialsAtlassianEmailInvalid =>
      'Введите адрес электронной почты вашего аккаунта Atlassian.';

  @override
  String get credentialsBitbucketApiToken => 'API-токен';

  @override
  String repoAccessAutomationTokenMissing(String names) {
    return 'Ни один токен автоматизации не может читать $names, поэтому фоновая работа там приостановлена. Администратор может добавить токен в Настройки → Репозитории.';
  }

  @override
  String get credentialsSignInConfirmInBrowser =>
      'Подтвердите в браузере, затем введите показанный код.';

  @override
  String get credentialsSignInAccountAlreadyBound =>
      'Этот аккаунт уже подключён к другому человеку на этом сервере. Войдите с другим аккаунтом.';

  @override
  String credentialsTokenUnreachable(String provider) {
    return 'Не удалось связаться с $provider, чтобы проверить этот токен. Попробуйте ещё раз немного позже.';
  }

  @override
  String credentialsTokenRejected(String provider) {
    return '$provider не принимает этот токен. Проверьте, что вы скопировали его целиком и что он не был отозван.';
  }

  @override
  String credentialsTokenWrongKind(String provider) {
    return 'Это не личный токен. Вставьте личный токен доступа из своего аккаунта $provider, а не токен проекта, группы, рабочего пространства или бота.';
  }

  @override
  String credentialsTokenNarrowScope(String scope) {
    return 'В этом токене не хватает области $scope, которая нужна для ревью и комментариев. Создайте токен с ней.';
  }

  @override
  String get credentialsTokenExpired =>
      'Срок действия этого токена истёк. Создайте новый и вставьте его сюда.';

  @override
  String get credentialsSignInRateLimited =>
      'Сейчас слишком много запросов. Подождите немного и попробуйте снова.';

  @override
  String get credentialsSignInCancelled =>
      'Вход отменён или отклонён. Начните заново, когда будете готовы.';

  @override
  String get credentialsSignInNoLongerOpen =>
      'Этот вход больше не открыт: его отменили, использовали или заменили. Начните заново.';

  @override
  String get noWorkspacesYetHint =>
      'Администратор рабочего пространства должен пригласить вас, или владелец сервера может создать для вас рабочее пространство.';

  @override
  String repoAccessReplaced(String repos, String forge) {
    return '$repos теперь указывает на другой репозиторий на $forge. Переподключите его в настольном или веб-приложении, чтобы продолжить работу.';
  }

  @override
  String repoAccessAskAdminRelink(String repos, String forge) {
    return '$repos теперь указывает на другой репозиторий на $forge. Администратор рабочего пространства должен переподключить его, прежде чем его можно будет снова использовать.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Агентам нужна песочница на этом сервере';

  @override
  String get runSandboxUnavailable =>
      'На этом сервере нет песочницы, поэтому агентов здесь может запускать только его владелец. Владелец может установить песочницу или отключить её для всех.';

  @override
  String get scriptToolCalls => 'Вызовы инструментов';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вызова',
      many: '$count вызовов',
      few: '$count вызова',
      one: '1 вызов',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count выполняется';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count успешно';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count с ошибкой';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count запрещено';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count отменено';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count в очереди';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count пропущено';
  }

  @override
  String get scriptStepQueued => 'В очереди';

  @override
  String get scriptStepSkipped => 'Пропущен';

  @override
  String get scriptGroupLoop => 'Цикл';

  @override
  String get scriptGroupEach => 'Для каждого';

  @override
  String get scriptGroupParallel => 'Параллельно';

  @override
  String get scriptGroupFunction => 'Функция';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать ещё $count вызова',
      many: 'Показать ещё $count вызовов',
      few: 'Показать ещё $count вызова',
      one: 'Показать ещё 1 вызов',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Вызовы, не привязанные к коду скрипта';

  @override
  String get scriptToolComputed => 'Инструмент';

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
      other: '$count строки',
      many: '$count строк',
      few: '$count строки',
      one: '1 строка',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Выполняется';

  @override
  String get scriptStateCompleted => 'Завершён';

  @override
  String get scriptStateFailed => 'Сбой';

  @override
  String get scriptStateTimedOut => 'Время истекло';

  @override
  String get scriptStateCancelled => 'Отменён';

  @override
  String get scriptStateMemoryExceeded => 'Нехватка памяти';

  @override
  String get scriptStateOutputExceeded => 'Слишком большой вывод';

  @override
  String get scriptStateSandboxError => 'Ошибка песочницы';

  @override
  String get scriptStateRefused => 'Отклонён';

  @override
  String get scriptOriginLine => 'Из скрипта, который запустил агент';

  @override
  String get codeModeTitle => 'Режим кода';

  @override
  String get codeModeAvailable => 'Доступен';

  @override
  String get codeModeUnavailable => 'Недоступен';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Этот сервер не может выполнять скрипты, поэтому агенты здесь вызывают инструменты по одному. Сервер сообщает: $reason';
  }

  @override
  String get codeModeNoReason => 'причина не указана.';

  @override
  String get workKindUnknown => 'По причине, которую эта версия не называет:';

  @override
  String get workRefusalUnknown => 'Сервер отклонил это:';

  @override
  String workActionFailed(String error) {
    return 'Не получилось: $error';
  }

  @override
  String get wakeKindStopped =>
      'Задержано, потому что человек остановил запуск.';

  @override
  String get wakeKindAttempts => 'Доставка не удалась трижды.';

  @override
  String get wakeKindAgentDeleted => 'Диалог больше не существует.';

  @override
  String get wakeKindAgentNotDispatchable => 'Дочерний диалог был закрыт.';

  @override
  String get wakeKindConversationArchived => 'Диалог архивирован.';

  @override
  String get wakeKindPersonRemoved =>
      'Человек, от имени которого действует пробуждение, покинул рабочее пространство.';

  @override
  String get wakeKindBudgetBlocked => 'Бюджет блокирует запуск.';

  @override
  String get wakeKindTakeOver => 'Человек взял рабочее дерево на себя.';

  @override
  String get wakeKindRateCapConversation =>
      'Этот разговор начал 30 запусков из пробуждений за последний час.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Это рабочее пространство начало 300 запусков из пробуждений за последний час.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Текущий запуск агента здесь не принимает ввод.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Текущий запуск агента здесь работает иначе, поэтому это запустит свой запуск после него.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Текущий запуск агента здесь действует от имени другого человека, поэтому это запустит свой запуск после него.';

  @override
  String get wakeKindDispatchRefused => 'Запуск не удалось начать.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Для запуска только на чтение песочница недоступна.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Бэкенд этого агента не может держать запуск только на чтение.';

  @override
  String get wakeKindServerStopped => 'Перезапуск сервера остановил запуск.';

  @override
  String get wakeKindServerRestarted =>
      'Сервер перезапустился во время запуска человека.';

  @override
  String get wakeKindGuardFailed => 'Проверка перед доставкой не прошла.';

  @override
  String get wakeKindLimit =>
      'Ожидание сброса лимита использования у провайдера.';

  @override
  String get wakeKindLimitRunLive =>
      'Ожидание окончания запуска на лимите использования.';

  @override
  String get wakeKindWakeMissed => 'Пропущено, пока сервер был выключен.';

  @override
  String get wakeKindPipelineRunEnded => 'Его запуск конвейера завершился.';

  @override
  String get wakeKindGoalEnded => 'Его цель завершена.';

  @override
  String get wakeKindGoalBudgetExhausted => 'Его цель израсходовала бюджет.';

  @override
  String get wakeKindGoalReviewStale =>
      'Цель изменилась с тех пор, как запросили это ревью.';

  @override
  String get wakeKindGoalPaused => 'Его цель на паузе.';

  @override
  String get wakeKindGoalHeld => 'Его цель задержана.';

  @override
  String get wakeKindGoalStopped => 'Его цель остановлена.';

  @override
  String get wakeKindAskSettled =>
      'Вопрос, на который оно отвечает, уже решён.';

  @override
  String get wakeKindRuleEnded => 'Его расписание завершено.';

  @override
  String get wakeRefusalNotYours =>
      'Это пробуждение действует от имени другого человека. Доставить или продолжить его может только он.';

  @override
  String get wakeRefusalSettled => 'Это пробуждение уже завершено.';

  @override
  String get goalRefusalAlreadyActive =>
      'В этом диалоге уже есть активная цель.';

  @override
  String get goalRefusalNotInReview => 'Эта цель не ждёт ревью.';

  @override
  String get goalRefusalEvidenceIncomplete => 'Доказательства цели неполны.';

  @override
  String get goalRefusalClaimPending =>
      'Утверждение, что цель выполнена, ещё проверяется.';

  @override
  String get goalRefusalNotActiveSegment =>
      'У этой цели не запущен ни один сегмент.';

  @override
  String get goalRefusalNotYours =>
      'Это может сделать только тот человек, который начал цель.';

  @override
  String get goalRefusalNotPaused => 'Сначала приостановите цель.';

  @override
  String get goalRefusalContractInvalid => 'Условия цели нельзя прочитать.';

  @override
  String get goalRefusalCommandInvalid => 'Эту цель нельзя прочитать:';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Интервал слишком короткий. Выберите не меньше минуты.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Это время слишком близко. Выберите более позднее.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Эта цепочка пробуждений израсходовала свои запуски или время.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Вы не можете прочитать, за чем это будет наблюдать.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Укажите дату окончания или количество запусков.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'В этом диалоге уже максимум допустимых расписаний.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Не удалось разобрать время.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Заметка слишком длинная.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Окончание слишком далеко.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Лимит запусков, дней или бюджета вне допустимого диапазона.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Выбрать следующее время может только цикл.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Это нельзя отслеживать.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Это расписание уже завершено.';

  @override
  String get wakeRuleRefusalNotYours =>
      'Это расписание принадлежит другому человеку.';

  @override
  String get wakeRuleEndFired => 'Сработало свой один раз.';

  @override
  String get wakeRuleEndExpired => 'Достигнута дата окончания.';

  @override
  String get wakeRuleEndRunCap => 'Израсходованы его запуски.';

  @override
  String get wakeRuleEndCostCap => 'Достигнут предел стоимости.';

  @override
  String get wakeRuleEndGoalEnded => 'Его цель завершена.';

  @override
  String get wakeRuleEndCancelled => 'Отменено.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Человек, которому оно принадлежит, покинул рабочее пространство.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Не удалось прочитать сохранённые настройки.';

  @override
  String goalHoldWorking(int segment) {
    final intl.NumberFormat segmentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String segmentString = segmentNumberFormat.format(segment);

    return 'Работает над сегментом $segmentString. Никому ничего делать не нужно.';
  }

  @override
  String get goalHoldWaiting =>
      'Ждёт работу, которая ему причитается. Продолжит само.';

  @override
  String goalHoldWaitingUntil(String time) {
    return 'Ждёт работу, которая ему причитается. Продолжит само не позднее $time.';
  }

  @override
  String get goalHoldVerifying =>
      'Заявляет, что готово. Сервер запускает проверки, затем решает ревьюер.';

  @override
  String get goalHoldLimit =>
      'Приостановлено на лимите использования у провайдера. Продолжит само после сброса.';

  @override
  String goalHoldLimitUntil(String time) {
    return 'Приостановлено на лимите использования у провайдера. Продолжит само в $time.';
  }

  @override
  String get goalHoldPerson =>
      'Ждёт, когда человек ответит в разговоре. Продолжит, когда кто-то ответит.';

  @override
  String get goalHoldByPerson =>
      'Приостановлено человеком. Остаётся на паузе, пока кто-то не продолжит.';

  @override
  String get goalHoldNeedsReview =>
      'Ждёт ревью: само продолжить не может. Подтвердите как выполненную, продолжите или отмените.';

  @override
  String get goalHoldBudget =>
      'Бюджет израсходован. Повысьте бюджет, чтобы цель продолжила.';

  @override
  String goalHoldLimitParks(int count, int max) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Паузы из-за лимита использования: $countString из $maxString';
  }

  @override
  String get goalHoldDetailStalled => 'Нет прогресса в последних сегментах.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Ждала 24 часа над той же работой без прогресса.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'Последняя проверка не пройдена.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Чекер не смог определить, выполнена ли цель.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Для запуска её проверок песочница недоступна.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Агент-чекер недоступен. Выберите другого чекера и продолжите.';

  @override
  String get goalHoldDetailCheckBroken => 'Эту проверку нельзя запустить:';

  @override
  String get goalHoldDetailWakeSkipped => 'Её пробуждение не доставлено.';

  @override
  String get goalHoldDetailClaimPending =>
      'Утверждение о выполнении ждёт проверки.';

  @override
  String get goalHoldDetailUnanswered =>
      'Вопрос или запрос на одобрение к человеку остался без ответа.';

  @override
  String get goalHoldDetailLimitParks =>
      'Слишком часто упиралась в лимиты использования. Просмотрите её и продолжите.';

  @override
  String get goalHoldDetailInput => 'Ожидает ответа в разговоре.';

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

    return 'Сегмент $runString из $maxString';
  }

  @override
  String goalSegmentsNoCap(int run) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);

    return 'Сегмент $runString, без лимита';
  }

  @override
  String goalMoney(String spent, String cap) {
    return 'Потрачено $spent из $cap';
  }

  @override
  String goalDeadline(String time) {
    return 'Срок: $time';
  }

  @override
  String get goalPipelineStep => 'Шаг конвейера ведёт эту цель.';

  @override
  String get goalSummaryHeading => 'Последнее резюме';

  @override
  String get goalDoneMeans => 'Критерии готовности';

  @override
  String get goalChecks => 'Проверки';

  @override
  String get goalBoundaries => 'Границы';

  @override
  String get goalStopWhen => 'Остановиться и спросить, когда';

  @override
  String get goalNoMachineCheck =>
      'Машинной проверки нет. Ревьюер судит по тому, что может прочитать.';

  @override
  String get goalCheckEnvironment => 'Задача окружения';

  @override
  String goalLastCheck(int round, String time) {
    final intl.NumberFormat roundNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String roundString = roundNumberFormat.format(round);

    return 'Последняя проверка, раунд $roundString, $time';
  }

  @override
  String get goalClaim => 'Что было заявлено';

  @override
  String get goalCheckPassed => 'Пройдена';

  @override
  String goalCheckFailed(int code) {
    return 'Не пройдена, код $code';
  }

  @override
  String get goalCheckTimedOut => 'Время истекло';

  @override
  String get goalCheckNotRerun => 'Не перезапущена: ничего не изменилось';

  @override
  String get goalCheckBroken => 'Не может запуститься';

  @override
  String get goalCriterionMet => 'Выполнен';

  @override
  String get goalCriterionUnmet => 'Не выполнен';

  @override
  String get goalCriterionCannotTell => 'Не понятно';

  @override
  String get goalVerdictPass => 'Вердикт: готово';

  @override
  String get goalVerdictFail => 'Вердикт: не готово';

  @override
  String get goalVerdictCannotVerify => 'Вердикт: не удалось определить';

  @override
  String get goalConcerns => 'Замечания';

  @override
  String goalVerifiedBy(String agent) {
    return 'Проверил: $agent';
  }

  @override
  String get goalClosedByPerson => 'Закрыто человеком без пройденной проверки';

  @override
  String get goalApprove => 'Подтвердить выполнение';

  @override
  String get goalApproveTitle => 'Закрыть эту цель как выполненную?';

  @override
  String get goalApproveBody =>
      'Ни одна проверка это не подтвердила. Вы закрываете цель по собственному слову, и цель запишет, что её закрыл человек без проверки.';

  @override
  String get goalApproveConfirm => 'Закрыть как выполненную';

  @override
  String get goalResumeNotYours =>
      'Продолжить её или повысить бюджет может только тот, кто её начал.';

  @override
  String get goalChooseChecker => 'Выберите другого чекера';

  @override
  String goalCheckerSet(String agent) {
    return 'Теперь её проверяет $agent. Продолжите, чтобы проверить снова.';
  }

  @override
  String get goalSchedules => 'Расписания';

  @override
  String get goalRepeat => 'Повторять';

  @override
  String get goalCreateChecks => 'Проверки (необязательно)';

  @override
  String get goalCreateCheckHint =>
      'Команда, которая проходит, когда работа готова';

  @override
  String get goalCreateAddCheck => 'Добавить проверку';

  @override
  String get goalCreateRemoveCheck => 'Удалить проверку';

  @override
  String get goalCreateSegmentCap => 'Лимит сегментов (необязательно)';

  @override
  String get goalCreateSegmentInvalid =>
      'Лимит сегментов — целое число, не меньше 1.';

  @override
  String get scheduleCreateTitle => 'Повторять запрос';

  @override
  String get scheduleCadence => 'Как часто';

  @override
  String get scheduleEveryMinutes => 'Каждые N минут';

  @override
  String get scheduleEveryHours => 'Каждые N часов';

  @override
  String get scheduleSelfPaced => 'Самостоятельно';

  @override
  String get scheduleSelfPacedHint =>
      'Агент выбирает паузу после каждого запуска — от 1 минуты до 1 часа.';

  @override
  String get scheduleInterval => 'Интервал';

  @override
  String get scheduleNote => 'Что должен делать каждый запуск?';

  @override
  String get scheduleCostCap => 'Лимит стоимости в USD (необязательно)';

  @override
  String get scheduleExpiryDays => 'Заканчивается через N дней (необязательно)';

  @override
  String get scheduleCreateInvalid =>
      'Выберите пространство и агента, опишите, что должен делать каждый запуск, и укажите целые числа не меньше 1.';

  @override
  String get scheduleCreateButton => 'Запустить расписание';

  @override
  String get scheduleCreateConfirmTitle => 'Запустить это расписание?';

  @override
  String scheduleCreateConfirmEveryMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Запускается каждые $countString минуты, начиная сейчас.',
      many: 'Запускается каждые $countString минут, начиная сейчас.',
      few: 'Запускается каждые $countString минуты, начиная сейчас.',
      one: 'Запускается каждую $countString минуту, начиная сейчас.',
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
      other: 'Запускается каждые $countString часа, начиная сейчас.',
      many: 'Запускается каждые $countString часов, начиная сейчас.',
      few: 'Запускается каждые $countString часа, начиная сейчас.',
      one: 'Запускается каждый $countString час, начиная сейчас.',
    );
    return '$_temp0';
  }

  @override
  String get scheduleCreateConfirmSelfPaced =>
      'Сейчас запускается, потом агент выбирает, когда запуститься снова.';

  @override
  String get scheduleCreated =>
      'Расписание запущено. Оно указано в разделе «Расписания».';

  @override
  String get schedulesTitle => 'Расписания';

  @override
  String get schedulesLoadFailed => 'Не удалось загрузить расписания';

  @override
  String get schedulesEmpty => 'Нет расписаний и наблюдений';

  @override
  String get schedulesEmptyDescription =>
      'Повторяйте запрос с экрана целей или отправьте /loop или /schedule в разговоре.';

  @override
  String get scheduleMissing =>
      'Это расписание больше недоступно в этом рабочем пространстве.';

  @override
  String scheduleEvery(String interval) {
    return 'Каждые $interval';
  }

  @override
  String get scheduleSelfPacedLoop => 'Цикл с самостоятельным выбором паузы';

  @override
  String get scheduleCron => 'Расписание cron';

  @override
  String scheduleOnce(String time) {
    return 'Один раз в $time';
  }

  @override
  String scheduleWatch(String event) {
    return 'Наблюдение: $event';
  }

  @override
  String get scheduleWatchPrChecks => 'проверки pull request';

  @override
  String get scheduleWatchPrReview => 'ревью pull request';

  @override
  String get scheduleWatchPrMerged => 'слияние pull request';

  @override
  String get scheduleWatchEnvironment => 'окружение';

  @override
  String get scheduleWatchTicket => 'тикет';

  @override
  String get scheduleWatchPipelineRun => 'запуск конвейера';

  @override
  String get scheduleStatusActive => 'Активно';

  @override
  String get scheduleStatusPaused => 'На паузе';

  @override
  String get scheduleStatusEnded => 'Завершено';

  @override
  String scheduleNext(String time) {
    return 'Следующий запуск $time';
  }

  @override
  String scheduleLast(String time) {
    return 'Последний запуск $time';
  }

  @override
  String scheduleRuns(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString запуска',
      many: '$countString запусков',
      few: '$countString запуска',
      one: '$countString запуск',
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

    return '$countString из $maxString запусков';
  }

  @override
  String scheduleSkipped(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пропущено $countString раза',
      many: 'Пропущено $countString раз',
      few: 'Пропущено $countString раза',
      one: 'Пропущен $countString раз',
    );
    return '$_temp0';
  }

  @override
  String scheduleEnds(String time) {
    return 'Заканчивается $time';
  }

  @override
  String scheduleChain(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Часть цепочки: осталось запусков — $countString, заканчивается $time';
  }

  @override
  String get scheduleNoteAgent => 'Собственная заметка агента, его словами:';

  @override
  String get scheduleNotePerson => 'Заметка человека:';

  @override
  String scheduleActsFor(String name) {
    return 'Действует от имени $name';
  }

  @override
  String get scheduleActsForBot => 'Не действует от имени человека';

  @override
  String get scheduleGoalBound => 'Завершится вместе со своей целью.';

  @override
  String get schedulePause => 'Пауза';

  @override
  String get scheduleResume => 'Продолжить';

  @override
  String get scheduleDelete => 'Удалить';

  @override
  String get scheduleRemove => 'Убрать';

  @override
  String get scheduleDeleteTitle => 'Удалить это расписание?';

  @override
  String get scheduleDeleteBody =>
      'Оно перестанет срабатывать окончательно. Уже сделанное им не отменяется.';

  @override
  String get scheduleRemoveTitle => 'Убрать это расписание?';

  @override
  String get scheduleRemoveBody => 'Оно исчезнет из списка.';

  @override
  String get scheduleResumeNotYours =>
      'Продолжить его может только тот человек, от имени которого оно действует.';

  @override
  String get scheduleResumeAdminOnly =>
      'Продолжить расписание, которым не владеет ни один человек, может только администратор рабочего пространства.';

  @override
  String get scheduleOpenConversation => 'Открыть разговор';

  @override
  String get progressWaiting => 'Ожидание';

  @override
  String get progressNothingWaiting => 'Ничего не ждёт.';

  @override
  String get wakeOriginGoal => 'Цель';

  @override
  String get wakeOriginGoalCheck => 'Проверка цели';

  @override
  String get wakeOriginGoalReview => 'Ревью цели';

  @override
  String get wakeOriginSchedule => 'Расписание';

  @override
  String get wakeOriginWatch => 'Наблюдение';

  @override
  String get wakeOriginReply => 'Ответ';

  @override
  String get wakeOriginMessage => 'Сообщение';

  @override
  String get wakeOriginWorkFinished => 'Готовая работа';

  @override
  String get wakeOriginLimitReset => 'Сброс лимита';

  @override
  String get wakeOriginRecovery => 'Восстановление';

  @override
  String get wakeOriginAssignment => 'Назначение';

  @override
  String get wakeOriginPipelineStep => 'Шаг конвейера';

  @override
  String get wakeOriginImprovementReview => 'Ревью улучшений';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Ответ от родительского диалога',
      'other': 'Ответ от $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Сообщение от родительского диалога',
      'other': 'Сообщение от $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Готовая работа от родительского диалога',
      'other': 'Готовая работа от $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeDue(String time) {
    return 'Срок: $time';
  }

  @override
  String get wakeDueNow => 'Срок настал';

  @override
  String get wakeHeld => 'Задержано';

  @override
  String wakeExpires(String time) {
    return 'Истекает $time';
  }

  @override
  String wakeAttempt(int attempt) {
    final intl.NumberFormat attemptNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);

    return 'Попытка $attemptString';
  }

  @override
  String get wakeCancel => 'Отменить';

  @override
  String get wakeDeliverNow => 'Доставить сейчас';

  @override
  String get wakeResume => 'Продолжить';

  @override
  String get wakeDismiss => 'Отклонить';

  @override
  String get wakeResumeOnlyTheirs =>
      'Продолжить может только тот человек, чей это запуск.';

  @override
  String get wakeRecovery =>
      'Сервер перезапустился во время этого запуска. Продолжите его или отклоните.';

  @override
  String limitParkTitle(String provider, String time) {
    return 'Приостановлено на лимите использования $provider, лимит сбрасывается в $time. Запуск ждёт продолжения в течение 7 дней после сброса.';
  }

  @override
  String limitParkTitleUnnamed(String time) {
    return 'Приостановлено на лимите использования у провайдера, лимит сбрасывается в $time. Запуск ждёт продолжения в течение 7 дней после сброса.';
  }

  @override
  String get limitParkResumeNow => 'Продолжить сейчас';

  @override
  String get limitParkCancel => 'Отменить';

  @override
  String limitParkResumed(String provider) {
    return 'Продолжено после лимита использования у $provider.';
  }

  @override
  String limitParkGone(String provider) {
    return 'Больше не ждёт на лимите использования у $provider.';
  }

  @override
  String get limitParkProviderUnknown => 'провайдера';

  @override
  String get mobileHeldMessages => 'Задержанные сообщения';

  @override
  String get heldSteeringTitle =>
      'Задержано, потому что запуск завершился раньше, чем смог их принять. Отправьте свои сейчас или удалите их.';

  @override
  String get heldSteeringRelease => 'Отправить задержанные сообщения';

  @override
  String get notifGoalCompleted => 'Цель выполнена';

  @override
  String get notifGoalFailed => 'Цель не выполнена';

  @override
  String get notifGoalCancelled => 'Цель отменена';

  @override
  String get notifGoalBudgetExhausted => 'Цель израсходовала бюджет';

  @override
  String get notifGoalNeedsReview => 'Цель ждёт вашего ревью';

  @override
  String get notifGoalNeedsPerson => 'Цель нуждается в вас';

  @override
  String get notifGoalOnHold => 'Цель удерживается';

  @override
  String get notifWakeRuleEnded => 'Расписание завершено';

  @override
  String notifWaitingDigest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дела ждут вас',
      many: '$countString дел ждут вас',
      few: '$countString дела ждут вас',
      one: '$countString дело ждёт вас',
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
      other: 'Предложено $countString улучшения',
      many: 'Предложено $countString улучшений',
      few: 'Предложено $countString улучшения',
      one: 'Предложено $countString улучшение',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld => 'Запуск конвейера задержан из-за бюджета';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Потрачено $spent из $cap';
  }

  @override
  String get notifNeedsYou => 'Нужно ваше участие';

  @override
  String get notifDigestGoalReview => 'Цель ждёт ревью';

  @override
  String get notifDigestGoalPerson => 'Цели нужен человек';

  @override
  String get notifDigestHeldWake => 'Задержанное пробуждение';

  @override
  String get notifDigestImprovement => 'Предложенное улучшение';

  @override
  String get wakeKindRulePaused => 'Его расписание приостановлено.';

  @override
  String get wakeKindRuleBusy =>
      'Агент был занят, а это расписание пропускает такие моменты.';

  @override
  String get wakeKindRuleFolded =>
      'Его заменило более позднее событие этого же наблюдения.';

  @override
  String get wakeKindRuleSuperseded =>
      'Его заменило более позднее время расписания.';

  @override
  String get wakeKindRuleNotified =>
      'Расписание только отправляет уведомление, поэтому запуск не начинался.';

  @override
  String get wakeKindRuleLimitParked =>
      'Его расписание ждёт, пока сбросится лимит использования у провайдера.';

  @override
  String get improvementRefusalCooldown =>
      'Ревью улучшений этого разговора запускалось недавно. Попробуйте позже.';

  @override
  String get improvementRefusalQueued =>
      'Ревью улучшений этого разговора уже ждёт запуска.';

  @override
  String get steeringRefusalHeldByLimit =>
      'Сообщения, задержанные на лимите использования, нельзя отправить вручную. Они ждут, пока приостановленный запуск продолжится.';

  @override
  String limitParkCancelled(String provider) {
    return 'Ожидание на лимите использования у $provider отменено.';
  }

  @override
  String limitParkExpired(String provider) {
    return 'Ожидание на лимите использования у $provider истекло до того, как запуск продолжился.';
  }

  @override
  String limitParkSkipped(String provider) {
    return 'Запуск не продолжился после лимита использования у $provider.';
  }

  @override
  String get heldSteeringLimitTitle =>
      'Задержано, пока запуск ждёт сброса лимита использования. Они будут отправлены, когда человек, для которого работает запуск, продолжит его.';

  @override
  String heldSteeringLimitAt(String time) {
    return 'Задержано до сброса лимита использования в $time. Они будут отправлены, когда человек, для которого работает запуск, продолжит его.';
  }

  @override
  String get heldSteeringOtherTitle => 'Задержано сервером. Их можно удалить.';

  @override
  String workRowWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Запущен чекер для $countString ожидающих элемента',
      'unnamed':
          'Запущен агент этого диалога для $countString ожидающих элемента',
      'other': 'Запущен агент $agent для $countString ожидающих элемента',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Запущен чекер для $countString ожидающих элементов',
      'unnamed':
          'Запущен агент этого диалога для $countString ожидающих элементов',
      'other': 'Запущен агент $agent для $countString ожидающих элементов',
    });
    String _temp2 = intl.Intl.selectLogic(who, {
      'checker': 'Запущен чекер для $countString ожидающих элемента',
      'unnamed':
          'Запущен агент этого диалога для $countString ожидающих элемента',
      'other': 'Запущен агент $agent для $countString ожидающих элемента',
    });
    String _temp3 = intl.Intl.selectLogic(who, {
      'checker': 'Запущен чекер',
      'unnamed': 'Запущен агент этого диалога',
      'other': 'Запущен агент $agent',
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
  String workRowWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Пробуждение для чекера пропущено, пока сервер был выключен.',
      'unnamed':
          'Пробуждение для агента этого диалога пропущено, пока сервер был выключен.',
      'other': 'Пробуждение для $agent пропущено, пока сервер был выключен.',
    });
    return '$_temp0';
  }

  @override
  String workRowWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Пробуждение для чекера не доставлено.',
      'unnamed': 'Пробуждение для агента этого диалога не доставлено.',
      'other': 'Пробуждение для $agent не доставлено.',
    });
    return '$_temp0';
  }

  @override
  String get wakeForChecker => 'Для чекера';

  @override
  String workRowScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Расписание задано для агента этого диалога.',
      'other': 'Расписание задано для $agent.',
    });
    return '$_temp0';
  }

  @override
  String workRowScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Расписание агента этого диалога завершено.',
      'other': 'Расписание для $agent завершено.',
    });
    return '$_temp0';
  }

  @override
  String workRowNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Агент этого диалога оставил себе заметку своими словами:',
      'other': '$agent оставил себе заметку своими словами:',
    });
    return '$_temp0';
  }

  @override
  String get workRowNoteFromPerson => 'Заметка к расписанию от человека:';

  @override
  String workRowCommandRefusedNamed(String command) {
    return 'Команда $command отклонена.';
  }

  @override
  String get workRowCommandRefused => 'Команда отклонена.';

  @override
  String workRowCapRaised(String person, String from, String to) {
    return '$person повысил лимит расходов конвейера с $from до $to.';
  }

  @override
  String workRowCapRaisedNoAmounts(String person) {
    return '$person повысил лимит расходов конвейера.';
  }

  @override
  String get workRowApplyIncomplete =>
      'Принятое изменение этого навыка не удалось завершить, потому что навык тем временем изменился. Предложение откатили.';

  @override
  String get workRowOpenSchedule => 'Открыть расписание';

  @override
  String get heldSteeringOthersTitle =>
      'Задержано, потому что запуск завершился раньше, чем смог их принять. Отправить сообщение может только тот, кто его написал.';

  @override
  String get heldSteeringOnlyYours =>
      'Отправятся только ваши сообщения. Остальные ждут своих авторов.';

  @override
  String heldSteeringWrittenBy(String name) {
    return 'Написал $name';
  }

  @override
  String get steeringRefusalNotYours =>
      'Отправить задержанное сообщение может только тот, кто его написал, а ни одно из этих сообщений не ваше.';

  @override
  String get steeringRefusalNeedsWrite =>
      'Чтобы направлять запуск, который работает от имени другого человека, нужен доступ на запись к репозиториям этого пространства.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Этот план уже одобрен, отклонен или заменен.';

  @override
  String get refusalConversationNotChild =>
      'Только дочерний диалог можно остановить или закрыть таким способом.';

  @override
  String get refusalAgentChildClosed =>
      'Этот дочерний диалог закрыт и не принимает новых сообщений.';

  @override
  String get refusalConversationChildTarget =>
      'Дочерний диалог здесь нельзя использовать. Выберите диалог, к которому он относится.';

  @override
  String get refusalConversationChildMode =>
      'Режим дочернего диалога нельзя изменить.';

  @override
  String get refusalConversationChildArchive =>
      'Дочерний диалог архивируется вместе с диалогом, к которому относится. Закройте его вместо этого.';

  @override
  String get refusalConversationChildFork =>
      'Дочерний диалог нельзя ответвить. Вместо этого ответвите основной диалог.';

  @override
  String get refusalAgentTurnCeiling =>
      'Этот диалог и его дочерние диалоги отправили столько сообщений, сколько допускает один ход. Попробуйте снова после начала следующего хода основного диалога.';

  @override
  String get refusalAgentBusBusy =>
      'Этот диалог и его дочерние диалоги заняты. Попробуйте снова через минуту.';

  @override
  String get refusalAgentRosterFull =>
      'В этом диалоге уже максимум дочерних диалогов. Сначала закройте один.';

  @override
  String get refusalAgentTitleTaken =>
      'Другой дочерний диалог здесь уже имеет такое название.';

  @override
  String get refusalAgentTitleInvalid =>
      'Название дочернего диалога должно содержать от 1 до 80 символов и не может быть «parent», «all» или «you».';

  @override
  String get refusalRunSettingsUnavailable =>
      'Рабочее пространство больше не может использовать эту модель. Выберите другую модель и попробуйте снова.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Модель по умолчанию для рабочего пространства не может запускаться на этом сервере. Выберите модель для этого диалога или измените значение по умолчанию в Настройки → Рабочее пространство → Модели в настольном или веб-приложении.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Рабочее пространство не может использовать эту модель чекера. Выберите другого чекера.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Ответить на этот запрос может только тот, на кого работает этот агент, или администратор рабочего пространства.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Этот вид действия всегда спрашивает. Правило не может его разрешить.';

  @override
  String get refusalStorageBusy =>
      'База данных сервера сейчас занята. Повторите попытку через минуту.';

  @override
  String get refusalStorageFull =>
      'На сервере закончилось место на диске, поэтому ничего нельзя сохранить. Владельцу сервера нужно освободить место.';

  @override
  String get refusalStorageDamaged =>
      'Данные этого рабочего пространства повреждены. Владелец сервера должен восстановить их из резервной копии.';

  @override
  String get refusalStorageReadOnly =>
      'Это рабочее пространство доступно только для чтения, пока владелец сервера не восстановит его из резервной копии, поэтому изменения сохранить нельзя.';

  @override
  String get refusalStorageNewerSchema =>
      'Эти данные записаны более новой версией сервера. Обновите сервер и повторите попытку.';

  @override
  String get refusalStorageForeignFile =>
      'Сервер нашёл файл базы данных, который он не записывал. Владельцу сервера нужно проверить папку данных сервера.';

  @override
  String get refusalWorkspaceDeleted => 'Это рабочее пространство удалено.';

  @override
  String get refusalIdempotencyInProgress =>
      'Этот запрос ещё обрабатывается. Дождитесь завершения, затем проверьте результат.';

  @override
  String workRowSchedulePaused(String name, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$name поставил на паузу расписание агента этого диалога.',
      'other': '$name поставил на паузу расписание для $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalVerdictObjective => 'Задача целиком';

  @override
  String get notifDigestRequest => 'Ждёт вашего ответа';

  @override
  String get mobileTicketAssigneesLoadFailed =>
      'Не удалось загрузить список людей рабочего пространства';

  @override
  String get mobileTicketNoAssignees =>
      'В этом рабочем пространстве некого назначить';

  @override
  String get mobileTicketUnassign => 'Снять назначение';

  @override
  String get ticketStartWithAi => 'Начать с ИИ';

  @override
  String get ticketOpenAiConversation => 'Открыть разговор с ИИ';

  @override
  String get ticketStartNoModel =>
      'Нет модели для запуска. Сначала задайте модель рабочего пространства по умолчанию в настольном приложении.';

  @override
  String get ticketStartClosed => 'Этот тикет закрыт.';

  @override
  String get ticketStartNoSpace =>
      'У этого тикета нет пространства, в котором можно работать.';

  @override
  String get ticketStartAlreadyStarted =>
      'Над этим тикетом уже работает разговор.';

  @override
  String get runSettingsTitle => 'Модель';

  @override
  String get runSettingsModelsFailed => 'Не удалось загрузить модели';

  @override
  String get runSettingsNoModels =>
      'Моделей нет. Подключите провайдера в настольном приложении.';

  @override
  String get runSettingsEffort => 'Усилие';

  @override
  String get runSettingsEffortDefault => 'По умолчанию';

  @override
  String get runSettingsWorkspaceDefault =>
      'Использовать модель рабочего пространства по умолчанию';

  @override
  String get runSettingsNoWorkspaceDefault =>
      'Модель по умолчанию для рабочего пространства не задана';

  @override
  String get runSettingsPickModel => 'Выберите модель';

  @override
  String get runSettingsProviderSignIn => 'Войти в провайдера';

  @override
  String get runSettingsProviderMissing => 'Нет доступной модели';

  @override
  String get composerProviderNoticeOwner =>
      'В этом рабочем пространстве пока нет модели, которую можно запустить. Войдите в провайдера моделей в Настройки → Сервер → Провайдеры моделей в настольном или веб-приложении, чтобы общаться с агентом.';

  @override
  String get composerProviderNoticeMember =>
      'В этом рабочем пространстве пока нет модели, которую можно запустить. Попросите владельца сервера войти в провайдера моделей, чтобы вы могли общаться с агентом.';

  @override
  String get composerModelsUnknownNotice =>
      'Не удалось прочитать список моделей, которые может запускать это рабочее пространство. Сообщение всё равно можно отправить.';

  @override
  String get runSettingsModelsUnreadable =>
      'Не удалось только что прочитать провайдеров моделей, поэтому список моделей составить нельзя. Попробуйте снова.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Не удалось прочитать модели для $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Модель: $model. Сменить модель';
  }

  @override
  String get runSettingsDefaultMarker => 'по умолчанию';

  @override
  String get agentAssistant => 'Ассистент';

  @override
  String get agentMessageKindQuestion => 'Вопрос';

  @override
  String get agentMessageKindAnswer => 'Ответ';

  @override
  String get agentMessageKindProgress => 'Прогресс';

  @override
  String get agentMessageKindReport => 'Отчёт';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Сообщение от $from к $to';
  }

  @override
  String get agentMessageShowMore => 'Показать ещё';

  @override
  String get agentMessageShowLess => 'Показать меньше';

  @override
  String get progressSubAgentIdle => 'Ожидает';

  @override
  String get progressSubAgentStopped => 'Остановлен';

  @override
  String get progressSubAgentReadOnly => 'Только чтение';

  @override
  String get progressStopSubAgent => 'Остановить';

  @override
  String get progressChildConversations => 'Дочерние диалоги';

  @override
  String get progressNoChildConversations =>
      'Агент этого диалога ещё не запускал дочерних диалогов';

  @override
  String get progressChildQueued => 'В очереди';

  @override
  String progressOpenChild(String title) {
    return 'Открыть $title';
  }

  @override
  String progressStopChildTitle(String title) {
    return 'Остановить $title?';
  }

  @override
  String get progressStopChildBody =>
      'Текущий запуск остановится. Дочерний диалог останется открытым и снова запустится, когда вы напишете в него.';

  @override
  String get progressCloseChild => 'Закрыть';

  @override
  String progressCloseChildTitle(String title) {
    return 'Закрыть $title?';
  }

  @override
  String get progressCloseChildBody =>
      'Его запуск остановится, а отложенные пробуждения будут отменены. Родительский диалог больше не сможет в него писать; если вы напишете в него сами, он откроется снова.';

  @override
  String get progressRunChecker => 'Чекер';

  @override
  String get progressRunSubagent => 'Субагент';

  @override
  String get goalCheckerDefault => 'Проверяющий по умолчанию';

  @override
  String get goalCheckerDefaultDetail =>
      'Проверяющий пространства или модель разговора';

  @override
  String goalCheckerModel(String model) {
    return 'Проверяет $model';
  }

  @override
  String get workModel => 'Модель';

  @override
  String get workModelConversation => 'Модель разговора';

  @override
  String get workModelConversationDetail =>
      'Модель, на которой работает разговор, или модель рабочего пространства по умолчанию';

  @override
  String get refusalConversationArchived =>
      'Этот диалог архивирован. Разархивируйте его, чтобы снова запустить агента.';

  @override
  String get refusalSpaceArchived =>
      'Это пространство архивировано. Восстановите его, чтобы снова запустить его агентов.';

  @override
  String get childStateHeld => 'Задержано';

  @override
  String get childStateWaiting => 'Ожидание';

  @override
  String get workRunSettingsMissing =>
      'Сначала выберите модель: в этом разговоре её нет, а в рабочем пространстве не задана модель по умолчанию.';
}
