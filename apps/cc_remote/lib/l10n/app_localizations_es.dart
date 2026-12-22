// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Control Center';

  @override
  String get back => 'Atrás';

  @override
  String get cancel => 'Cancelar';

  @override
  String get retry => 'Reintentar';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get settings => 'Ajustes';

  @override
  String get refresh => 'Actualizar';

  @override
  String get approve => 'Aprobar';

  @override
  String get deny => 'Denegar';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get agentQuestionHeader => 'Pregunta para ti';

  @override
  String get agentQuestionAnsweredLabel => 'Respondido';

  @override
  String get agentQuestionSkip => 'Omitir';

  @override
  String get agentQuestionSkippedLabel => 'Omitida';

  @override
  String get agentQuestionFreeformHint => 'Escribe tu respuesta…';

  @override
  String get agentApprovalRequired => 'Se requiere aprobación';

  @override
  String get copyCommand => 'Copiar comando';

  @override
  String get approveAndRemember => 'Aprobar durante 8 horas';

  @override
  String get decline => 'Rechazar';

  @override
  String get confirm => 'Confirm';

  @override
  String get send => 'Enviar';

  @override
  String get close => 'Cerrar';

  @override
  String get expand => 'Expandir';

  @override
  String get zoomIn => 'Acercar';

  @override
  String get zoomOut => 'Alejar';

  @override
  String get resetZoom => 'Restablecer el zoom';

  @override
  String get scanQrPrompt =>
      'Escanea el código QR de Control Center para emparejar este teléfono.';

  @override
  String get scanQrHelp =>
      'Abre la cámara y apunta al QR que aparece en Control Center. Este teléfono se conecta directamente por un enlace privado.';

  @override
  String get connectingToMac => 'Conectando a Control Center…';

  @override
  String get connectingDetail => 'Estableciendo un enlace directo y seguro.';

  @override
  String get identityChangedTitle => 'La identidad del servidor ha cambiado';

  @override
  String get identityChangedBody =>
      'Este servidor ya no coincide con la identidad guardada al emparejar. Puede deberse a que se ha reinstalado, o a que algo intercepta la conexión. Por seguridad, este dispositivo no se conectará. Quita el emparejamiento y escanea un código QR nuevo de Control Center para volver a emparejar.';

  @override
  String get removePairing => 'Quitar emparejamiento';

  @override
  String get couldntConnect => 'No se ha podido conectar';

  @override
  String get pendingPairingTitle => '¿Conectar a este servidor?';

  @override
  String get pendingPairingBody =>
      'Un enlace ha pedido a Control Center que se empareje con este servidor. Continúa solo si lo has iniciado tú.';

  @override
  String get connect => 'Conectar';

  @override
  String get failureNotPaired =>
      'Sin emparejar: escanea el código QR de Control Center';

  @override
  String get failureUnreachable =>
      'No se ha podido alcanzar el servidor por ninguna ruta: comprueba que esté en marcha o prueba en la misma red';

  @override
  String get failureIdentityChanged =>
      'La identidad del servidor ha cambiado: si se ha reinstalado, vuelve a emparejar este dispositivo';

  @override
  String get failureAuthRejected =>
      'El servidor ha rechazado este dispositivo: vuelve a emparejarlo desde Control Center';

  @override
  String get failureUnknown => 'No se ha podido conectar: toca para reintentar';

  @override
  String get statusConnected => 'Conectado';

  @override
  String get statusConnecting => 'Conectando';

  @override
  String get statusOffline => 'Sin conexión';

  @override
  String get statusIdentityMismatch => 'Identidad distinta';

  @override
  String get statusNotPaired => 'Sin emparejar';

  @override
  String get statusConfirmPairing => 'Confirmar emparejamiento';

  @override
  String get connectionFailed => 'Error de conexión';

  @override
  String get identityMismatchBanner =>
      'La identidad del servidor ha cambiado: conexión detenida. Vuelve a emparejar este dispositivo para continuar.';

  @override
  String get tabInbox => 'Bandeja';

  @override
  String get tabTickets => 'Tickets';

  @override
  String get tabChat => 'Chat';

  @override
  String get tabPrs => 'PRs';

  @override
  String get tabCalendar => 'Calendario';

  @override
  String get tabNews => 'Noticias';

  @override
  String tabWaitingCount(String label, int count) {
    return '$label, $count en espera';
  }

  @override
  String get updateAvailable => 'Hay un Control Center nuevo';

  @override
  String get appearance => 'Apariencia';

  @override
  String get language => 'Idioma';

  @override
  String get device => 'Dispositivo';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get disconnectTapAgain =>
      'Toca de nuevo para desconectar este dispositivo de Control Center';

  @override
  String get disconnectDevice => 'Desconectar este dispositivo';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get chooseWorkspace => 'Elegir espacio de trabajo';

  @override
  String get workspaces => 'Espacios de trabajo';

  @override
  String get workspacesLoadFailed =>
      'No se han podido cargar los espacios de trabajo';

  @override
  String get noWorkspacesYet => 'Aún no hay espacios de trabajo';

  @override
  String selectWorkspace(String name) {
    return 'Seleccionar $name';
  }

  @override
  String get inboxLoadFailed => 'No se ha podido cargar tu bandeja';

  @override
  String get allCaughtUp => 'Estás al día';

  @override
  String get inboxNothingWaiting =>
      'Nada está bloqueado y no hay ninguna pull request esperándote.';

  @override
  String get blocked => 'Bloqueado';

  @override
  String get sectionNeedsYourReview => 'Pendiente de tu revisión';

  @override
  String get sectionReturnedToYou => 'Devueltas a ti';

  @override
  String get sectionApprovedAndReady => 'Aprobadas y listas';

  @override
  String get sectionYourDrafts => 'Tus borradores';

  @override
  String get sectionWaitingForReviewers => 'Esperando revisores';

  @override
  String get sectionMergingAndMerged => 'En fusión y fusionadas recientemente';

  @override
  String get sectionWaitingForAuthor => 'Esperando al autor';

  @override
  String waitingAgo(String ago) {
    return 'esperando $ago';
  }

  @override
  String get openConversation => 'Abrir la conversación';

  @override
  String get calendarLoadFailed => 'No se ha podido cargar tu calendario';

  @override
  String get nothingScheduled => 'Nada programado';

  @override
  String get calendarEmptyDescription =>
      'Aquí aparecen los eventos de tus calendarios conectados.';

  @override
  String get agenda => 'Agenda';

  @override
  String get syncCalendarsNow => 'Sincronizar calendarios ahora';

  @override
  String get event => 'Evento';

  @override
  String get eventNotFound => 'Evento no encontrado';

  @override
  String get eventNotFoundDescription =>
      'Puede estar fuera de la ventana de la agenda o haberse eliminado en origen.';

  @override
  String get joinMeeting => 'Unirse a la reunión';

  @override
  String attendeesCount(int count) {
    return 'Asistentes ($count)';
  }

  @override
  String get details => 'Detalles';

  @override
  String get allDay => 'Todo el día';

  @override
  String get happeningNow => 'En curso';

  @override
  String inDuration(String duration) {
    return 'En $duration';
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
  String get attendeeAccepted => 'aceptado';

  @override
  String get attendeeDeclined => 'rechazado';

  @override
  String get attendeeMaybe => 'tal vez';

  @override
  String get attendeeNoReply => 'sin respuesta';

  @override
  String get organizer => 'organizador';

  @override
  String get calendarNoAccounts =>
      'No hay ningún calendario conectado en este espacio de trabajo. Conéctalo desde la app de escritorio: el inicio de sesión guarda el token en el servidor.';

  @override
  String get calendarReauthNeeded =>
      'Hay que volver a conectar una cuenta de calendario: lo que ves abajo puede estar desactualizado. Vuelve a conectarla desde la app de escritorio.';

  @override
  String get spacesLoadFailed => 'No se han podido cargar los espacios';

  @override
  String get noSpaces => 'No hay espacios';

  @override
  String get spacesEmptyDescription =>
      'Aquí aparecen los espacios de este espacio de trabajo.';

  @override
  String get newSpaceFolder => 'Nueva carpeta';

  @override
  String get folderName => 'Nombre de la carpeta';

  @override
  String get renameSpaceFolder => 'Cambiar nombre de la carpeta';

  @override
  String get deleteSpaceFolder => 'Eliminar carpeta';

  @override
  String get moveSpaceToFolder => 'Mover a una carpeta';

  @override
  String get removeSpaceFromFolder => 'Quitar de la carpeta';

  @override
  String get spaceFolderActions => 'Acciones de la carpeta';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Eliminar espacios de forma permanente borra sus mensajes y árboles de trabajo para todos. Esta acción no se puede deshacer.';

  @override
  String get deleteSpacesInFolder =>
      'Eliminar permanentemente los espacios de esta carpeta';

  @override
  String get deleteFolderAndSpaces => 'Eliminar carpeta y espacios';

  @override
  String get keepSpacesInFolder =>
      'De lo contrario, los espacios quedarán fuera de cualquier carpeta.';

  @override
  String get create => 'Crear';

  @override
  String get otherSpaces => 'Otros espacios';

  @override
  String get folderUpdateFailed => 'No se pudieron actualizar las carpetas';

  @override
  String get thread => 'Hilo';

  @override
  String get agentWorking => 'El agente está trabajando';

  @override
  String get messagesLoadFailed => 'No se han podido cargar los mensajes';

  @override
  String get noMessagesYet => 'Aún no hay mensajes';

  @override
  String get noMessagesDescription =>
      'Envía un mensaje para empezar la conversación.';

  @override
  String get agentResponding => 'Agente respondiendo';

  @override
  String get agentFinished => 'Agente terminado';

  @override
  String attachmentsTooLarge(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names son demasiado grandes para enviarlos desde aquí.',
      one: '$names es demasiado grande para enviarlo desde aquí.',
    );
    return '$_temp0';
  }

  @override
  String get teammate => 'Compañero';

  @override
  String get systemSender => 'Sistema';

  @override
  String get agent => 'Agente';

  @override
  String get attachFile => 'Adjuntar un archivo';

  @override
  String get messageHint => 'Mensaje';

  @override
  String get articlesLoadFailed => 'No se han podido cargar los artículos';

  @override
  String get noArticles => 'No hay artículos';

  @override
  String get articlesEmptyDescription =>
      'Los artículos nuevos aparecen aquí al actualizarse las fuentes.';

  @override
  String get unread => 'No leídos';

  @override
  String get allFeeds => 'Todas las fuentes';

  @override
  String get save => 'Guardar';

  @override
  String get unsave => 'Quitar de guardados';

  @override
  String get readFullArticle => 'Leer el artículo completo';

  @override
  String get ticketsLoadFailed => 'No se han podido cargar los tickets';

  @override
  String get noTickets => 'No hay tickets';

  @override
  String get ticketsEmptyDescription =>
      'Aquí aparecen los tickets de este espacio de trabajo.';

  @override
  String get all => 'Todo';

  @override
  String get ticket => 'Ticket';

  @override
  String get ticketLoadFailed => 'No se ha podido cargar el ticket';

  @override
  String assignedTo(String name) {
    return 'Asignado a $name';
  }

  @override
  String get openInBrowser => 'Abrir en el navegador';

  @override
  String get status => 'Estado';

  @override
  String get assign => 'Asignar';

  @override
  String get reassign => 'Reasignar';

  @override
  String get statusOpen => 'Abierto';

  @override
  String get statusInProgress => 'En curso';

  @override
  String get statusBlocked => 'Bloqueado';

  @override
  String get statusInReview => 'En revisión';

  @override
  String get statusDone => 'Hecho';

  @override
  String get statusBacklog => 'Backlog';

  @override
  String get lensNeedsMe => 'Me necesitan';

  @override
  String get lensMine => 'Míos';

  @override
  String get prsLoadFailed => 'No se han podido cargar las pull requests';

  @override
  String get noOpenPullRequests => 'No hay pull requests abiertas';

  @override
  String get nothingWaitingOnReview => 'Nada pendiente de tu revisión';

  @override
  String get noOwnOpenPullRequests => 'No tienes pull requests abiertas';

  @override
  String get nothingBlocked => 'Nada bloqueado';

  @override
  String get prsEmptyDescription =>
      'Aquí aparecen las pull requests de los repositorios de este espacio de trabajo.';

  @override
  String get refreshPullRequests => 'Actualizar pull requests';

  @override
  String get noForgeConnected =>
      'No hay ningún forge conectado en el servidor, así que no se pueden obtener pull requests. Conéctalo desde la aplicación de escritorio.';

  @override
  String get draft => 'Borrador';

  @override
  String get merged => 'Fusionado';

  @override
  String get closed => 'Cerrado';

  @override
  String get open => 'Abierta';

  @override
  String get approved => 'Aprobado';

  @override
  String get changesRequested => 'Cambios solicitados';

  @override
  String get reviewRequired => 'Revisión necesaria';

  @override
  String get checksPassing => 'Comprobaciones correctas';

  @override
  String get checksFailing => 'Comprobaciones fallidas';

  @override
  String get checksRunning => 'Comprobaciones en curso';

  @override
  String prSemanticLabel(String title, String status) {
    return '$title, $status';
  }

  @override
  String get pullRequest => 'Pull request';

  @override
  String get prLoadFailed => 'No se ha podido cargar esta pull request';

  @override
  String get openOnForge => 'Abrir en el forge';

  @override
  String get requestChangesNeedsComment =>
      'Añade un comentario explicando qué hay que cambiar.';

  @override
  String get conversation => 'Conversación';

  @override
  String get files => 'Archivos';

  @override
  String get checks => 'Comprobaciones';

  @override
  String labelWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String filesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String commitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$_temp0';
  }

  @override
  String get conflicts => 'Conflictos';

  @override
  String get reviewers => 'REVISORES';

  @override
  String get noDescriptionNoComments =>
      'Aún no hay descripción ni comentarios.';

  @override
  String get noChangedFiles => 'No hay archivos modificados.';

  @override
  String get noChecksReported =>
      'No hay comprobaciones para el commit de cabecera.';

  @override
  String get reviewCommentHint => 'Deja un comentario de revisión…';

  @override
  String get comment => 'Comentario';

  @override
  String get commentPosted => 'Comentario publicado';

  @override
  String get request => 'Solicitar';

  @override
  String get squashAndMerge => 'Squash and merge';

  @override
  String noActionsAvailable(String status) {
    return '$status — no hay acciones disponibles.';
  }

  @override
  String get reviewApproved => 'aprobada';

  @override
  String get reviewRequestedChanges => 'ha solicitado cambios';

  @override
  String get reviewCommented => 'revisada';

  @override
  String get reviewPending => 'pendiente';

  @override
  String get unknownAuthor => 'desconocido';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String hideDiffFor(String file) {
    return 'Ocultar el diff de $file';
  }

  @override
  String showDiffFor(String file) {
    return 'Mostrar el diff de $file';
  }

  @override
  String get checkRunning => 'en ejecución';

  @override
  String get checkPassed => 'correcta';

  @override
  String get checkFailed => 'fallida';

  @override
  String get checkCancelled => 'cancelada';

  @override
  String get checkSkipped => 'omitida';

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
      'No hay diff de texto para este archivo: es binario o demasiado grande para que el forge lo devuelva.';

  @override
  String showRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar las $count líneas restantes',
      one: 'Mostrar la línea restante',
    );
    return '$_temp0';
  }

  @override
  String unchangedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas sin cambios',
      one: '1 línea sin cambios',
    );
    return '$_temp0';
  }

  @override
  String get jumpToLatest => 'Ir al más reciente';

  @override
  String get streaming => 'Transmitiendo';

  @override
  String get working => 'Trabajando';

  @override
  String get input => 'Entrada';

  @override
  String get output => 'Salida';

  @override
  String get now => 'ahora';

  @override
  String agoMinutes(int count) {
    return '${count}m';
  }

  @override
  String agoHours(int count) {
    return '${count}h';
  }

  @override
  String agoDays(int count) {
    return '${count}d';
  }

  @override
  String get today => 'Hoy';

  @override
  String get tomorrow => 'Mañana';

  @override
  String get yesterday => 'ayer';

  @override
  String durationMinutes(int count) {
    return '${count}m';
  }

  @override
  String durationHours(int count) {
    return '${count}h';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get mobileConversations => 'Conversaciones';

  @override
  String get mobileNewConversation => 'Nueva conversación';

  @override
  String get mobileConversationName => 'Nombre de la conversación';

  @override
  String get mobileRename => 'Cambiar nombre';

  @override
  String get mobileManageSpace => 'Gestionar espacio';

  @override
  String get mobileArchived => 'Archivado';

  @override
  String get mobileSearchMessages =>
      'Buscar en todos los mensajes de este espacio';

  @override
  String get mobileSearch => 'Buscar';

  @override
  String get mobileNoResults => 'Sin resultados';

  @override
  String get mobileReopen => 'Reabrir';

  @override
  String get mobileArchive => 'Archivar';

  @override
  String get mobileProgress => 'Progreso y contexto';

  @override
  String get mobileReadFailed =>
      'No se pudo marcar esta conversación como leída';

  @override
  String get mobileSendFailed =>
      'No se envió el mensaje. Tu borrador sigue aquí.';

  @override
  String get sentAttachmentUnavailable => 'Adjunto no disponible';

  @override
  String get sentAttachmentLoadFailed => 'No se pudo cargar el adjunto';

  @override
  String get mobileActionFailed => 'La acción falló';

  @override
  String get mobileRemove => 'Quitar';

  @override
  String get mobileLinkedMessage => 'Mensaje enlazado';

  @override
  String get mobileOlderMessages => 'Mensajes anteriores';

  @override
  String get mobileMessageActions => 'Acciones del mensaje';

  @override
  String get mobileOpenThread => 'Abrir hilo';

  @override
  String get mobileCopyLink => 'Copiar enlace';

  @override
  String get mobileStopRun => 'Detener ejecución';

  @override
  String get mobileStopRunConfirm =>
      '¿Detener esta ejecución del agente? Se conservará el trabajo ya completado.';

  @override
  String get mobileControlUnsupported =>
      'Esta ejecución ha terminado o no admite esta acción.';

  @override
  String get mobilePauseRequested => 'Se solicitó pausar en el siguiente turno';

  @override
  String get mobileResumed => 'Ejecución reanudada';

  @override
  String get mobileStopRequested => 'Se solicitó detener la ejecución';

  @override
  String get mobileQueuedMessages => 'Mensajes en cola';

  @override
  String get mobilePauseRun => 'Pausar en el siguiente turno';

  @override
  String get mobileResumeRun => 'Reanudar';

  @override
  String get mobileEditQueued => 'Editar el mensaje en cola';

  @override
  String get mobileSteerNow => 'Redirigir ahora';

  @override
  String get mobileMoveUp => 'Subir';

  @override
  String get mobileMoveDown => 'Bajar';

  @override
  String get mobileQueueChanged =>
      'La cola ha cambiado o esta ejecución no admite instrucciones en directo. Actualiza y vuelve a intentarlo.';

  @override
  String get mobileActivity => 'Actividad';

  @override
  String get mobilePermissions => 'Permisos y auditoría';

  @override
  String get mobileGoals => 'Objetivos supervisados';

  @override
  String get mobileCredentials => 'Conexiones y credenciales';

  @override
  String get mobileWorkspaceUnavailable =>
      'Este espacio de trabajo no está disponible o ya no tienes acceso.';

  @override
  String get mobilePrReviewThreads => 'Hilos de revisión';

  @override
  String get mobilePrThreadsLoadFailed =>
      'No se pudieron cargar los hilos de revisión';

  @override
  String get mobilePrNoReviewThreads =>
      'Todavía no hay hilos de revisión en línea';

  @override
  String get mobilePrCommentPermissionDenied =>
      'No tienes permiso para comentar en este repositorio.';

  @override
  String get mobilePrPermissionChecking =>
      'Comprobando permisos para comentar…';

  @override
  String get mobilePrPermissionLoadFailed =>
      'No se pudieron comprobar los permisos. Vuelve a intentarlo para comentar.';

  @override
  String mobilePrThreadLine(String side, String line) {
    return 'Línea $line ($side)';
  }

  @override
  String get mobilePrOriginalSide => 'Original';

  @override
  String get mobilePrSelectCommentLine => 'Elige una línea para comentar';

  @override
  String get mobilePrUpdatedSide => 'Actualizado';

  @override
  String get mobilePrThreadResolved => 'Resuelto';

  @override
  String get mobilePrReplyHint => 'Escribe una respuesta…';

  @override
  String get mobilePrCommentRequired =>
      'Escribe un comentario antes de publicarlo.';

  @override
  String get mobilePrReply => 'Responder';

  @override
  String get mobilePrReopenThread => 'Reabrir hilo';

  @override
  String get mobilePrResolveThread => 'Resolver hilo';

  @override
  String get mobilePrResolvePermissionDenied =>
      'Solo quien creó la pull request o alguien con acceso de escritura puede resolver este hilo.';

  @override
  String mobilePrCommentOnLine(String side, String line) {
    return 'Comentar en la línea $line ($side)';
  }

  @override
  String get mobilePrInlineCommentHint => 'Escribe un comentario en línea…';

  @override
  String get mobilePrPostInlineComment => 'Publicar comentario';

  @override
  String get mobilePrCommentUnavailable =>
      'Los comentarios en línea no están disponibles para esta pull request.';

  @override
  String get mobilePrPatchUnavailable =>
      'El servicio de repositorios no proporcionó un parche de texto para este archivo.';

  @override
  String get mobilePrNoPatchForFile =>
      'El parche de este archivo no está disponible.';

  @override
  String get mobileTicketNew => 'Nuevo ticket';

  @override
  String get mobileTicketCreate => 'Crear ticket';

  @override
  String get mobileTicketEdit => 'Editar ticket';

  @override
  String get mobileTicketTitle => 'Título';

  @override
  String get mobileTicketTitleRequired =>
      'Introduce un título para guardar este ticket.';

  @override
  String get mobileTicketDescription => 'Descripción';

  @override
  String get mobileTicketMarkdownHint => 'Añade detalles en Markdown';

  @override
  String get mobileTicketPriority => 'Prioridad';

  @override
  String get mobileTicketPriorityNone => 'Sin prioridad';

  @override
  String get mobileTicketPriorityUrgent => 'Urgente';

  @override
  String get mobileTicketPriorityHigh => 'Alto';

  @override
  String get mobileTicketPriorityMedium => 'Medio';

  @override
  String get mobileTicketPriorityLow => 'Bajo';

  @override
  String get mobileTicketLabels => 'Etiquetas';

  @override
  String get mobileTicketLabelsHint => 'Una etiqueta por línea';

  @override
  String get mobileTicketLabelsHelp =>
      'Escribe cada etiqueta en una línea distinta.';

  @override
  String mobileTicketWorkspaceProvider(String provider) {
    return 'Registrado en $provider';
  }

  @override
  String get mobileTicketProviderLocal => 'Control Center';

  @override
  String get mobileTicketUnassigned => 'Sin asignar';

  @override
  String get mobileTicketAssignedFilter => 'Asignados';

  @override
  String get mobileTicketSearch => 'Buscar tickets';

  @override
  String get mobileTicketSearchHint =>
      'Título, clave, descripción, etiqueta o persona asignada';

  @override
  String get mobileTicketClearSearch => 'Borrar búsqueda de tickets';

  @override
  String get mobileTicketNoMatches => 'No hay tickets que coincidan';

  @override
  String get mobileTicketAdjustFilters =>
      'Prueba otra búsqueda o cambia los filtros.';

  @override
  String get mobileTicketClearFilters => 'Borrar filtros';

  @override
  String get mobileTicketNotFound => 'No se encontró el ticket';

  @override
  String get mobileTicketNotFoundDescription =>
      'Puede que este ticket se haya eliminado o trasladado fuera de este espacio de trabajo.';

  @override
  String get mobileTicketWorkspaceChanged =>
      'Ha cambiado el espacio de trabajo. Vuelve al actual antes de guardar.';

  @override
  String get mobileTicketOpenLinkedSpace => 'Abrir espacio vinculado';

  @override
  String get mobileTicketReadOnly =>
      'Debes ser miembro del espacio de trabajo para modificar tickets.';

  @override
  String get permissionTitle => 'Permisos';

  @override
  String get permissionWorkspaceFailed =>
      'No se pudo cargar el espacio de trabajo';

  @override
  String get permissionNoWorkspace =>
      'Selecciona un espacio de trabajo para consultar los permisos.';

  @override
  String get permissionLoading => 'Cargando permisos…';

  @override
  String get permissionScopeDescription =>
      'Consulta cómo se decide cada acción en este ámbito. Los agentes y espacios pueden heredar las reglas del espacio de trabajo.';

  @override
  String get permissionScope => 'Ámbito de la política';

  @override
  String get permissionWorkspaceScope => 'Espacio de trabajo';

  @override
  String get permissionSpaceScope => 'Espacio';

  @override
  String get permissionTargetsFailed =>
      'No se pudieron cargar los ámbitos disponibles';

  @override
  String get permissionNoTargets =>
      'No hay opciones disponibles en este ámbito.';

  @override
  String get permissionRoleFailed =>
      'No se pudo confirmar tu rol en el espacio de trabajo';

  @override
  String get permissionMemberRequired =>
      'Debes ser miembro del espacio de trabajo para ver las reglas de la política.';

  @override
  String get permissionRulesFailed =>
      'No se pudieron cargar las reglas de la política';

  @override
  String get permissionAuditAdminOnly =>
      'El historial de autorizaciones solo está disponible para administradores del espacio de trabajo.';

  @override
  String get permissionAllow => 'Permitir';

  @override
  String get permissionAsk => 'Preguntar primero';

  @override
  String get permissionDeny => 'Denegar';

  @override
  String get permissionFileDelete => 'Eliminar archivos';

  @override
  String get permissionFileWriteOutsideWorktree =>
      'Escribir fuera del árbol de trabajo';

  @override
  String get permissionGitCommit => 'Confirmar cambios';

  @override
  String get permissionGitPush => 'Enviar commits';

  @override
  String get permissionPrCreate => 'Crear pull requests';

  @override
  String get permissionPrPublish => 'Actualizar o fusionar pull requests';

  @override
  String get permissionVendorSyncWrite =>
      'Escribir datos de sincronización del proveedor';

  @override
  String get permissionNetworkEgress => 'Acceder a la red';

  @override
  String get permissionSecretAccess => 'Acceder a secretos';

  @override
  String get permissionPackageInstall => 'Instalar paquetes';

  @override
  String get permissionProcessSpawn => 'Iniciar procesos';

  @override
  String get permissionWorkspaceMutation => 'Modificar el espacio de trabajo';

  @override
  String get permissionEnclosureControl => 'Controlar el entorno aislado';

  @override
  String get permissionChangeFailed => 'No se pudo cambiar la regla';

  @override
  String get permissionEffectiveDescription =>
      'Regla efectiva en este ámbito sin argumentos de acción. Las autorizaciones condicionales siguientes solo se aplican a solicitudes que coincidan; el servidor toma la decisión final.';

  @override
  String get permissionScopedGrants => 'Reglas en este ámbito';

  @override
  String get permissionModePreset => 'Preajuste del modo';

  @override
  String get permissionBuiltInDefault => 'Valor predeterminado';

  @override
  String get permissionRemembered => 'Aprobación temporal';

  @override
  String get permissionSource => 'Fuente';

  @override
  String permissionSetAtThisScope(String source) {
    return '$source · definida aquí';
  }

  @override
  String permissionInheritedFrom(String source) {
    return '$source · heredada';
  }

  @override
  String permissionExpiresAt(String date) {
    return 'Caduca el $date';
  }

  @override
  String get permissionSetHere => 'Definir una regla aquí';

  @override
  String get permissionConfirmRevoke => 'Confirmar revocación';

  @override
  String get permissionRevokeRule => 'Revocar regla';

  @override
  String permissionCommandPrefix(String prefix) {
    return 'Prefijo del comando: $prefix';
  }

  @override
  String get permissionNoExpiry => 'Sin caducidad';

  @override
  String get permissionExpired => 'Caducada';

  @override
  String get permissionExplicitRule => 'Regla explícita';

  @override
  String get permissionEnforcementAdvisory =>
      'Informativa: las reglas «preguntar primero» se registran sin solicitar aprobación';

  @override
  String get permissionEnforcementSoft =>
      'Aplicación flexible: anular la regla requiere autorización';

  @override
  String get permissionEnforcementHard =>
      'Aplicación estricta: no se puede anular';

  @override
  String permissionPaths(String paths) {
    return 'Rutas: $paths';
  }

  @override
  String permissionRefs(String refs) {
    return 'Referencias de Git: $refs';
  }

  @override
  String permissionHosts(String hosts) {
    return 'Hosts: $hosts';
  }

  @override
  String permissionCommands(String commands) {
    return 'Comandos: $commands';
  }

  @override
  String permissionTools(String tools) {
    return 'Herramientas: $tools';
  }

  @override
  String get permissionNotInEffect =>
      'Sin efecto mientras esta acción esté en Denegar';

  @override
  String permissionMaxCount(String count) {
    return 'Cantidad máxima: $count';
  }

  @override
  String permissionMaxCents(String cents) {
    return 'Céntimos máximos: $cents';
  }

  @override
  String get permissionAuditHeading => 'Historial de autorizaciones';

  @override
  String get permissionAuditDescription =>
      'Decisiones recientes registradas por el servidor. Solo los administradores pueden consultar el registro o verificar su cadena de hashes.';

  @override
  String permissionOnBehalfOf(String user) {
    return 'en nombre de $user';
  }

  @override
  String get permissionPrompted => 'Se solicitó aprobación humana';

  @override
  String get permissionVerifyChain => 'Verificar cadena de auditoría';

  @override
  String get permissionVerifyFailed =>
      'No se pudo verificar la cadena de auditoría';

  @override
  String permissionChainIntact(String count) {
    return 'Cadena íntegra · $count entradas comprobadas';
  }

  @override
  String permissionChainBroken(String sequence, String reason) {
    return 'Cadena rota en la entrada $sequence: $reason';
  }

  @override
  String get permissionAuditEmpty =>
      'Todavía no se han registrado decisiones de autorización.';

  @override
  String get permissionAuditFailed =>
      'No se pudo cargar el historial de autorizaciones';

  @override
  String get mobilePlanMissing =>
      'Este plan ya no está disponible en este espacio de trabajo.';

  @override
  String get mobilePlanProposed => 'Pendiente de revisión';

  @override
  String get mobilePlanApproved => 'Aprobado';

  @override
  String get mobilePlanRejected => 'Rechazado';

  @override
  String get mobilePlanSuperseded => 'Sustituido';

  @override
  String get mobilePlanSteps => 'Pasos';

  @override
  String get mobilePlanNoSteps => 'No se enviaron pasos para este plan.';

  @override
  String get mobilePlanAssumptions => 'Aclaraciones';

  @override
  String mobilePlanDependsOn(String keys) {
    return 'Depende de $keys';
  }

  @override
  String get mobilePlanReject => 'Rechazar plan';

  @override
  String get mobilePlanRejectConfirm => '¿Rechazar este plan? No se ejecutará.';

  @override
  String get mobilePlanApproveAndRun => 'Aprobar y ejecutar';

  @override
  String get mobilePlanApproveConfirmTitle => '¿Aprobar este plan?';

  @override
  String get mobilePlanApproveConfirm =>
      'El agente de la conversación empieza a ejecutarlo ahora. La ejecución puede generar costes.';

  @override
  String get mobileGoalsTitle => 'Objetivos supervisados';

  @override
  String get mobileGoalsLoadFailed =>
      'No se pudieron cargar los objetivos supervisados';

  @override
  String get mobileGoalsEmpty => 'Todavía no hay objetivos supervisados';

  @override
  String get mobileGoalsEmptyDescription =>
      'Inicia uno en un espacio o envía /goal en una conversación.';

  @override
  String get mobileGoalMissing =>
      'Este objetivo ya no está disponible en este espacio de trabajo.';

  @override
  String get mobileGoalActive => 'Activo';

  @override
  String get mobileGoalPaused => 'En pausa';

  @override
  String get mobileGoalCompleted => 'Completed';

  @override
  String get mobileGoalFailed => 'Error';

  @override
  String get mobileGoalCancelled => 'Cancelled';

  @override
  String get mobileGoalBudgetExhausted => 'Presupuesto agotado';

  @override
  String mobileGoalFailures(String count) {
    return 'Ejecuciones fallidas consecutivas: $count';
  }

  @override
  String get mobileGoalFailedDescription =>
      'El supervisor se detuvo tras varios fallos de ejecución. Consulta los detalles en la conversación.';

  @override
  String get mobileGoalPause => 'Pausar objetivo';

  @override
  String get mobileGoalResume => 'Reanudar objetivo';

  @override
  String get mobileGoalStop => 'Cancelar objetivo';

  @override
  String get mobileGoalStopConfirm =>
      '¿Cancelar definitivamente este objetivo supervisado? No podrá reanudarse.';

  @override
  String get mobileGoalRaiseBudget => 'Aumentar presupuesto y reanudar';

  @override
  String mobileGoalRaiseTo(String amount) {
    return 'Aumentar el presupuesto a $amount y reanudar';
  }

  @override
  String mobileGoalRaiseConfirm(String oldCap, String newCap) {
    return '¿Aumentar el límite de coste de este objetivo de $oldCap a $newCap y reanudar el gasto?';
  }

  @override
  String get mobileGoalOpenConversation => 'Abrir conversación del objetivo';

  @override
  String get mobileGoalCreate => 'Iniciar objetivo supervisado';

  @override
  String get mobileGoalChooseSpace => 'Ejecutar en el espacio';

  @override
  String get mobileGoalNoSpaces =>
      'Crea un espacio antes de iniciar un objetivo.';

  @override
  String get mobileGoalObjectiveHint =>
      '¿Qué resultado debe perseguir el agente?';

  @override
  String get mobileGoalBudgetUsd => 'Límite de coste (USD)';

  @override
  String get mobileGoalCreateInvalid =>
      'Elige un espacio y un agente, escribe un objetivo y fija un límite de coste positivo en USD.';

  @override
  String mobileGoalCreateConfirm(String cap) {
    return '¿Iniciar un objetivo supervisado con un coste máximo de $cap? El agente podría empezar de inmediato.';
  }

  @override
  String get mobileGoalUnavailable =>
      'La conexión con el servidor no está lista. Reinténtalo cuando se restablezca.';

  @override
  String get mobileGoalConversationMissing =>
      'La conversación seleccionada ya no está disponible en este espacio de trabajo.';

  @override
  String get mobileGoalCreateSent =>
      'Objetivo iniciado. Su estado aparecerá en esta lista.';

  @override
  String get mobileGoalStartRefused =>
      'No se inició ninguna ejecución del objetivo. Consulta el motivo del supervisor en la conversación.';

  @override
  String mobileGoalSelectedSpace(String name) {
    return '$name seleccionado';
  }

  @override
  String get requestUnavailable =>
      'Esta solicitud ya no está disponible en el espacio de trabajo activo.';

  @override
  String get requestAlreadyResolved => 'Esta solicitud ya se ha resuelto.';

  @override
  String get inboxCredentialsBlocked => 'Credenciales que bloquean ejecuciones';

  @override
  String get inboxSyncFailures => 'Sincronizaciones fallidas con proveedores';

  @override
  String get inboxConfigureCredentials => 'Configurar credenciales';

  @override
  String get openTicket => 'Abrir ticket';

  @override
  String get activityTitle => 'Actividad';

  @override
  String get activityClearAll => 'Borrar actividad';

  @override
  String get activityClearConfirm =>
      'Esto ocultará toda la actividad registrada hasta ahora para ti en todos tus dispositivos. La actividad nueva seguirá apareciendo.';

  @override
  String get activityMarkAllRead => 'Marcar todo como leído';

  @override
  String get activityMarkAllConfirm =>
      '¿Marcar como leídos todos los elementos de actividad de este espacio de trabajo en todos tus dispositivos?';

  @override
  String get activityMarkRead => 'Marcar como leído';

  @override
  String get activityMarkUnread => 'Marcar como no leído';

  @override
  String get activityDismiss => 'Descartar';

  @override
  String get activityResolved => 'Resuelto';

  @override
  String get activityOpen => 'Abierto';

  @override
  String get activityEmpty => 'Sin actividad todavía';

  @override
  String get activityLoadFailed => 'No se pudo cargar la actividad';

  @override
  String get activityAgentWaiting => 'El agente necesita información';

  @override
  String get activityAgentBlocked => 'Acción del agente bloqueada';

  @override
  String get activityMessage => 'Mensaje nuevo';

  @override
  String get activityPullRequest => 'Actualización de pull request';

  @override
  String get activityRig => 'Actualización del entorno aislado';

  @override
  String get activityEvent => 'Actualizar';

  @override
  String get activityPrReady => 'Pull request lista para fusionar';

  @override
  String get activityPrBlocked => 'Fusión de pull request bloqueada';

  @override
  String get activityPrApproved => 'Pull request aprobada';

  @override
  String get activityPrChanges => 'Cambios solicitados';

  @override
  String get activityPrChecksFailed =>
      'Fallaron las comprobaciones de la pull request';

  @override
  String get activityPrChecksRecovered =>
      'Las comprobaciones de la pull request vuelven a funcionar';

  @override
  String get activityPrComment => 'Comentario en pull request';

  @override
  String get activityPrPublished => 'Pull request publicada';

  @override
  String get activityPrMerged => 'Pull request merged';

  @override
  String get activityPrMentioned => 'Mención en una pull request';

  @override
  String get activityPrReviewRequested => 'Revisión solicitada';

  @override
  String get activityPrReviewStale => 'La revisión debe actualizarse';

  @override
  String get activityTicketAssigned => 'Ticket asignado';

  @override
  String get activityTicketChanged => 'Estado del ticket cambiado';

  @override
  String get activityMeetingSoon => 'Reunión a punto de empezar';

  @override
  String get activityCalendarExpired =>
      'La conexión con el calendario ha caducado';

  @override
  String get activityRigControl => 'Cambio en el control del entorno aislado';

  @override
  String get activityRigClosed => 'Entorno aislado detenido';

  @override
  String get mobileSpacesSearch => 'Buscar espacios';

  @override
  String get mobileSpacesArchived => 'Archivado';

  @override
  String get mobileSpacesActive => 'Activo';

  @override
  String get mobileSpacesNew => 'Nuevo espacio';

  @override
  String get mobileSpacesManage => 'Gestionar espacio';

  @override
  String get mobileSpacesName => 'Nombre del espacio';

  @override
  String get mobileSpacesMembers => 'Personas';

  @override
  String get mobileSpacesRepos => 'Repositorios';

  @override
  String get mobileSpacesAllRepos => 'Todos los repositorios vinculados';

  @override
  String get mobileSpacesNoRepos => 'Sin repositorios';

  @override
  String get mobileSpacesBaseBranch => 'Rama base (opcional)';

  @override
  String get mobileSpacesDefaultBranch => 'Rama predeterminada';

  @override
  String get mobileSpacesMode => 'Modo';

  @override
  String get modeAgent => 'Agente';

  @override
  String get modeReview => 'Revisión';

  @override
  String get modePlan => 'Plan';

  @override
  String get modeOrchestrate => 'Orquestación';

  @override
  String get modeAgentDescription =>
      'Trabaja en la tarea directamente: lee y edita archivos y ejecuta comandos.';

  @override
  String get modePlanDescription =>
      'Lee y propone un plan para que lo apruebes. No cambia nada hasta que lo apruebes.';

  @override
  String get modeReviewDescription =>
      'Revisa el trabajo e informa de los hallazgos. No cambia nada.';

  @override
  String get modeOrchestrateDescription =>
      'Delega el trabajo en conversaciones hijas y las supervisa. No puede editar archivos ni ejecutar comandos directamente.';

  @override
  String get mobileSpacesAutonomy => 'Anulación de autonomía';

  @override
  String get mobileSpacesAutonomyInherited => 'Heredado';

  @override
  String get mobileSpacesAutonomyPropose => 'Solo proponer';

  @override
  String get mobileSpacesAutonomyApproval => 'Actuar con aprobación';

  @override
  String get mobileSpacesAutonomyFreely => 'Actuar libremente';

  @override
  String get mobileSpacesAutonomyNotice =>
      'Una anulación no puede eludir solicitudes ni denegaciones de la política de acciones. Solo los administradores del espacio de trabajo pueden cambiarla.';

  @override
  String get mobileSpacesArchive => 'Archivar espacio';

  @override
  String get mobileSpacesReopen => 'Reabrir espacio';

  @override
  String get mobileSpacesSave => 'Guardar cambios';

  @override
  String get mobileSpacesCreate => 'Crear espacio';

  @override
  String get mobileSpacesOperationFailed => 'No se pudo actualizar el espacio';

  @override
  String get mobileSpacesMissing =>
      'No se encontró el espacio en este espacio de trabajo';

  @override
  String get mobileSpacesEmptyName => 'Introduce un nombre para el espacio';

  @override
  String get mobileSpacesNoMatches => 'No hay espacios que coincidan';

  @override
  String get mobileSpacesUnread => 'Respuesta del agente sin leer';

  @override
  String get mobileSpacesNeedsInput => 'Necesita tu respuesta';

  @override
  String get mobileSpacesRunning => 'Agente en ejecución';

  @override
  String get mobileSpacesNoMembers =>
      'No hay más miembros en el espacio de trabajo';

  @override
  String get mobileSpacesRepoError => 'No se pudieron cargar los repositorios';

  @override
  String get mobileSpacesRetry => 'Reintentar';

  @override
  String get mobileSpacesBranchUnavailable =>
      'Elige o escribe una rama base al crear un espacio; no se puede cambiar la rama base de un espacio existente.';

  @override
  String get mobileSpacesArchivedEmpty => 'No hay espacios archivados';

  @override
  String get mobileSpacesAllRepoWarning =>
      'Los repositorios que se vinculen más adelante al espacio de trabajo también se incluirán en este espacio.';

  @override
  String get mobileSpacesCreatedRetry =>
      'Espacio creado. Vuelve a intentar añadir personas o abre su página de gestión.';

  @override
  String get progressTitle => 'Progreso';

  @override
  String get progressConversation => 'Conversación';

  @override
  String get progressLoadFailed => 'No se pudo cargar el progreso';

  @override
  String get progressUnavailable => 'Conversación no disponible';

  @override
  String get progressUnavailableDescription =>
      'Esta conversación no está en el espacio de trabajo y el espacio activos. Vuelve a su espacio para continuar.';

  @override
  String get progressSaveFailed => 'No se pudo actualizar el progreso';

  @override
  String get progressGoal => 'Objetivo';

  @override
  String get progressNoGoal => 'No hay ningún objetivo de trabajo definido';

  @override
  String get progressSetGoal => 'Definir objetivo';

  @override
  String get progressEditGoal => 'Editar objetivo';

  @override
  String get progressClearGoal => 'Borrar objetivo';

  @override
  String get progressGoalRequired => 'Introduce un objetivo antes de guardar.';

  @override
  String get progressTodos => 'Tareas';

  @override
  String get transcriptToolTodos => 'Tareas';

  @override
  String get transcriptToolSearchMemory => 'Buscar en la memoria';

  @override
  String get transcriptToolRenderMedia => 'Mostrar contenido multimedia';

  @override
  String get progressNoTodos => 'Todavía no hay tareas';

  @override
  String get progressNewTodo => 'Nueva tarea';

  @override
  String get progressAddTodo => 'Añadir tarea';

  @override
  String get progressEditTodo => 'Editar tarea';

  @override
  String get progressTodoRequired => 'Introduce una tarea antes de guardar.';

  @override
  String get progressTodoNoLongerExists =>
      'Esa tarea se ha eliminado. Recarga la lista y vuelve a intentarlo.';

  @override
  String get progressWorkspaceChanged =>
      'Ha cambiado el espacio de trabajo activo. Vuelve a esta conversación e inténtalo de nuevo.';

  @override
  String progressRemoveTodo(String name) {
    return 'Quitar tarea $name';
  }

  @override
  String get progressPending => 'Pending';

  @override
  String get progressInProgress => 'En curso';

  @override
  String get progressCompleted => 'Completed';

  @override
  String get progressMoveUp => 'Subir tarea';

  @override
  String get progressMoveDown => 'Bajar tarea';

  @override
  String get progressRunTree => 'Ejecuciones de agentes';

  @override
  String get progressNoRuns =>
      'Todavía no hay ejecuciones en esta conversación';

  @override
  String get progressRunning => 'En ejecución';

  @override
  String get progressFailed => 'Error';

  @override
  String get progressUnknown => 'Desconocido';

  @override
  String get progressHealthy => 'Activo';

  @override
  String get progressBlocked => 'Bloqueado';

  @override
  String get progressLooping => 'En bucle';

  @override
  String get progressStalled => 'Estancado';

  @override
  String get progressDead => 'Detenido inesperadamente';

  @override
  String get progressQuiet => 'Todavía no hay resultados';

  @override
  String get progressCostReported => 'Cargo indicado por el proveedor';

  @override
  String get progressCostNotional =>
      'Precio de lista teórico de la suscripción; no es una factura';

  @override
  String get progressCostMixed => 'Fuentes de costes combinadas';

  @override
  String get progressCostEstimated => 'Coste estimado';

  @override
  String progressDurationSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String progressRunDetails(String model, String duration, String cost) {
    return 'Modelo: $model · Tiempo: $duration · Coste: $cost';
  }

  @override
  String progressStartedAt(String time) {
    return 'Iniciado $time';
  }

  @override
  String progressLiveness(String state) {
    return 'Estado: $state';
  }

  @override
  String progressRunTokens(String input, String output) {
    return 'Entrada: $input · Salida: $output tokens';
  }

  @override
  String get progressOutputPreviewLimited =>
      'Solo se muestran los primeros 6000 caracteres del resultado estructurado.';

  @override
  String progressRetryOf(String runId) {
    return 'Reintento de la ejecución $runId';
  }

  @override
  String get progressContext => 'Contexto y límites';

  @override
  String progressContextReading(String used, String window) {
    return '$used / $window tokens';
  }

  @override
  String get progressMeasured =>
      'Contexto indicado por el proveedor en la última llamada';

  @override
  String get progressEstimated =>
      'Estimado a partir de la conversación guardada y el contexto persistente';

  @override
  String get progressContextUnknown =>
      'Todavía no se ha informado del uso del contexto';

  @override
  String progressContextPercent(String percent) {
    return '$percent % de la ventana de contexto';
  }

  @override
  String progressConversationTokens(String tokens) {
    return 'Conversación activa guardada: $tokens tokens estimados';
  }

  @override
  String progressInspectionFor(String agent, String model) {
    return 'Contexto persistente de $agent · $model';
  }

  @override
  String get progressContextSystem => 'Prompt del sistema';

  @override
  String get progressContextRules => 'Reglas';

  @override
  String get progressContextSkills => 'Habilidades';

  @override
  String get progressContextTools => 'Definiciones de herramientas';

  @override
  String get progressContextMcp => 'Herramientas MCP';

  @override
  String get progressContextDeferred => 'Herramientas diferidas';

  @override
  String get progressContextSubagents => 'Conversaciones hijas';

  @override
  String get progressContextRunner => 'Ejecutor externo';

  @override
  String get progressContextMemory => 'Memoria';

  @override
  String get progressContextHistory => 'Historial de conversación';

  @override
  String progressContextSegment(String label, String tokens) {
    return '$label · $tokens tokens';
  }

  @override
  String progressContextPart(String title, String tokens) {
    return '$title · $tokens tokens';
  }

  @override
  String get progressOutputs => 'Resultados recientes';

  @override
  String get progressNoOutputs => 'No hay resultados recientes del agente';

  @override
  String get progressStructuredOutputsAbove =>
      'Los resultados estructurados de las ejecuciones aparecen arriba, en las ejecuciones de agentes.';

  @override
  String get progressRecentOutputsOnly =>
      'Solo se muestran mensajes recientes. Abre la conversación para ver el trabajo anterior.';

  @override
  String get progressPlan => 'Plan';

  @override
  String get progressArtifact => 'Artefacto';

  @override
  String get progressResult => 'Resultado';

  @override
  String get progressHideArtifact => 'Ocultar artefacto';

  @override
  String get progressReadArtifact => 'Leer artefacto';

  @override
  String get progressArtifactUnavailable =>
      'El artefacto ya no está disponible';

  @override
  String get progressArtifactPreviewLimited =>
      'Se muestra una vista previa limitada de este artefacto.';

  @override
  String get progressDiagramSource => 'Código fuente del diagrama';

  @override
  String progressOpenAttachment(String name) {
    return 'Abrir $name';
  }

  @override
  String get progressOpenPlan => 'Abrir plan';

  @override
  String get progressHidePlan => 'Ocultar plan';

  @override
  String progressOpenDiff(String label) {
    return 'Revisar archivos modificados: $label';
  }

  @override
  String get progressViewMessage => 'Ver mensaje';

  @override
  String get pushTitle => 'Notificaciones en segundo plano';

  @override
  String get pushIntro =>
      'Recibe una alerta privada cuando algo requiera tu atención, incluso con la aplicación cerrada. Los detalles permanecen en tu conexión cifrada.';

  @override
  String get pushLoading => 'Comprobando ajustes de notificaciones…';

  @override
  String get pushError =>
      'No se pudieron actualizar las notificaciones. Comprueba tu conexión y vuelve a intentarlo.';

  @override
  String get pushEnable => 'Activar notificaciones';

  @override
  String get pushDisable => 'Desactivar notificaciones';

  @override
  String get pushQuiet => 'Pausar alertas en este dispositivo';

  @override
  String get pushCategories => 'Notificarme sobre';

  @override
  String get pushCategoryAgents => 'Agentes';

  @override
  String get pushCategoryMessages => 'Mensajes';

  @override
  String get pushCategoryPullRequests => 'Pull requests';

  @override
  String get pushCategoryTickets => 'Tickets';

  @override
  String get pushCategoryCalendar => 'Calendario';

  @override
  String get pushCategoryMachines => 'Máquinas';

  @override
  String get pushSecureOrigin => 'Las notificaciones requieren HTTPS.';

  @override
  String get pushInstallIos =>
      'En iPhone o iPad, añade esta aplicación a la pantalla de inicio y ábrela desde allí para activar las notificaciones.';

  @override
  String get pushUnsupported =>
      'Este navegador no admite notificaciones en segundo plano.';

  @override
  String get pushDenied =>
      'El navegador indica que las notificaciones están bloqueadas. Revisa los permisos de este sitio y los ajustes de notificaciones del navegador o del dispositivo; luego actualiza.';

  @override
  String get pushOsHint =>
      'Tu navegador también necesita permiso para mostrar notificaciones en los ajustes del sistema de tu dispositivo.';

  @override
  String get pushServiceUnavailable =>
      'El servicio push del navegador rechazó la suscripción. Algunos navegadores, como Brave, lo desactivan de forma predeterminada: busca una opción de mensajes push en los ajustes de privacidad del navegador y vuelve a intentarlo.';

  @override
  String get pushWorkerUnavailable =>
      'No se pudo iniciar el servicio de notificaciones en este navegador. Recarga la página y vuelve a intentarlo.';

  @override
  String get pushResubscribe => 'Reconectar notificaciones';

  @override
  String get pushStatusEnabled =>
      'Las notificaciones están activadas en este dispositivo.';

  @override
  String get pushStatusDisabled =>
      'Las notificaciones están desactivadas en este dispositivo.';

  @override
  String get credentialsTitle => 'Conexiones y credenciales';

  @override
  String get credentialsIntro =>
      'Conecta las cuentas que usan tus ejecuciones e integraciones. Los secretos se guardan en tu servidor, no en este teléfono.';

  @override
  String get credentialsModelProviders => 'Proveedores de modelos';

  @override
  String get credentialsOwnerOnly =>
      'Solo el propietario del servidor puede añadir, conectar o quitar credenciales de proveedores de modelos. Estas claves se comparten entre espacios de trabajo.';

  @override
  String get credentialsContactOwner =>
      'Pide al propietario del servidor que conecte el proveedor necesario para tu ejecución bloqueada.';

  @override
  String get credentialsClaudeCode => 'Claude Code';

  @override
  String get credentialsClaudeHostOnly =>
      'Claude Code inicia sesión mediante la CLI en el host. Pide al propietario del servidor que complete o renueve el inicio de sesión en el terminal del host; no se puede hacer desde este teléfono.';

  @override
  String get credentialsYourForgeAccounts => 'Tus cuentas de repositorios';

  @override
  String get credentialsYourTicketingAccount => 'Tu cuenta de tickets';

  @override
  String get credentialsLocalTicketsNoLogin =>
      'Los tickets locales no necesitan inicio de sesión. Conecta Linear aquí si tu espacio de trabajo lo utiliza.';

  @override
  String get credentialsMembershipRequired =>
      'Únete a un espacio de trabajo para gestionar tus credenciales de repositorios o tickets. Pide acceso a un administrador del espacio de trabajo.';

  @override
  String get credentialsSwitchWorkspace =>
      'Este enlace apunta a otro espacio de trabajo. Cambia a él antes de modificar las credenciales.';

  @override
  String get credentialsReturnToInbox =>
      'Vuelve a la bandeja de entrada para reintentar una ejecución bloqueada cuando conectes su credencial. El host también comprueba automáticamente las ejecuciones en espera.';

  @override
  String get credentialsLoadFailed =>
      'No se pudieron cargar las conexiones. Comprueba el enlace al servidor y vuelve a intentarlo.';

  @override
  String get credentialsOperationFailed =>
      'No se pudo modificar esta conexión. Comprueba el enlace al servidor, tus permisos y la credencial, y vuelve a intentarlo.';

  @override
  String get credentialsConnected => 'Conectado';

  @override
  String get credentialsNotConnected => 'No conectado';

  @override
  String credentialsSignedInAs(String username) {
    return 'Sesión iniciada como $username';
  }

  @override
  String get credentialsAccount => 'Cuenta conectada';

  @override
  String get credentialsStoredKey => 'Clave guardada';

  @override
  String get credentialsActive => 'Activo';

  @override
  String get credentialsRemove => 'Quitar';

  @override
  String get credentialsRemoveConfirm =>
      '¿Quitar tu credencial guardada? Puede que tengas que volver a iniciar sesión.';

  @override
  String get credentialsApiKey => 'Clave de API';

  @override
  String get credentialsApiKeyHint => 'Pega una clave de API del proveedor';

  @override
  String get credentialsBrowserLogin => 'Iniciar sesión en el navegador';

  @override
  String get credentialsSignInAgain => 'Vuelve a iniciar sesión';

  @override
  String get credentialsWaitingForLogin =>
      'Esperando autorización en tu navegador…';

  @override
  String get credentialsConnectCodePrompt => 'Código de confirmación';

  @override
  String get credentialsConnectCodeMalformed =>
      'Eso no parece un código de inicio de sesión. Los códigos tienen 8 letras y dígitos.';

  @override
  String get credentialsSignInInvalidCode =>
      'Ese código no coincide con este inicio de sesión. Revísalo e inténtalo de nuevo.';

  @override
  String get credentialsSignInTooManyCodes =>
      'Demasiados códigos incorrectos. Vuelve a iniciar el inicio de sesión.';

  @override
  String get credentialsSignInRetryLater =>
      'El servicio de inicio de sesión no responde ahora mismo. Espera un minuto e inténtalo de nuevo.';

  @override
  String get credentialsSignInRefused =>
      'Se rechazó el inicio de sesión. Vuelve a empezarlo y aprueba todos los permisos solicitados.';

  @override
  String get credentialsSignInNotSaved =>
      'El inicio de sesión funcionó, pero el servidor no pudo guardarlo. Inténtalo de nuevo.';

  @override
  String credentialsSignInUnavailable(String provider) {
    return 'El inicio de sesión en $provider aún no está configurado en este servidor.';
  }

  @override
  String get credentialsSignInPhoneUnreachable =>
      'La dirección de retorno del inicio de sesión de este servidor no es accesible de forma segura desde un teléfono. Inicia sesión desde la aplicación de escritorio o pide al propietario del servidor que configure una dirección HTTPS pública.';

  @override
  String get credentialsLoginTimedOut =>
      'El inicio de sesión ha caducado. Vuelve a iniciarlo.';

  @override
  String get credentialsCopyCode => 'Copiar código';

  @override
  String get credentialsDeviceCodeHint =>
      'Confirma este código en la página del proveedor. Mantén abierta esta pantalla mientras el servidor completa el inicio de sesión.';

  @override
  String get credentialsPasteRedirect =>
      'Código de autorización o URL de redirección';

  @override
  String get credentialsPasteRedirectHint =>
      'Pega el código o la URL de redirección completa del proveedor';

  @override
  String get credentialsCompleteLogin => 'Completar inicio de sesión';

  @override
  String get credentialsUpdateToken => 'Actualizar token';

  @override
  String get credentialsAddToken => 'Añadir token';

  @override
  String get credentialsPersonalToken => 'Token de acceso personal';

  @override
  String get credentialsPersonalTokenHint => 'Pega un token de acceso personal';

  @override
  String get credentialsStopWatching => 'Dejar de esperar';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'La sesión de Claude Code ha caducado';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'La ejecución se detuvo porque no hay ninguna cuenta de Claude Code con sesión iniciada, o su inicio de sesión ya no funciona. Inicia sesión en Ajustes → Servidor → Proveedores de modelos y reintenta el turno.';

  @override
  String get transcriptSignInExpiredTitle =>
      'La sesión del proveedor ha caducado';

  @override
  String get transcriptSignInExpiredBody =>
      'La ejecución se detuvo porque la credencial de su proveedor ya no funciona. Vuelve a conectarla en Ajustes → Servidor → Proveedores de modelos y reintenta el turno.';

  @override
  String get permissionHostExecution => 'Ejecutar comandos en el host';

  @override
  String get permissionControlPlaneWrite =>
      'Cambiar espacios, conversaciones y ejecuciones';

  @override
  String get permissionControlPlaneDelete =>
      'Eliminar espacios, pipelines y ejecuciones';

  @override
  String get permissionAutomationChange =>
      'Cambiar pipelines, disparadores y programaciones';

  @override
  String get permissionRunStart =>
      'Iniciar ejecuciones en otros espacios y pipelines';

  @override
  String credentialsSignInLapsed(String provider) {
    return 'Tu sesión de $provider caducó. Vuelve a iniciar sesión.';
  }

  @override
  String get credentialsSignInPaused =>
      'En pausa: cambió el servicio de inicio de sesión de este espacio de trabajo. Volverá a funcionar cuando el servicio regrese.';

  @override
  String credentialsProviderUnreachable(String provider) {
    return 'No se puede contactar con $provider ahora mismo. Reintentando.';
  }

  @override
  String get credentialsScopeWorkspace => 'Solo este espacio de trabajo';

  @override
  String get credentialsScopeAllWorkspaces => 'Todos los espacios de trabajo';

  @override
  String get credentialsRemoveConfirmWorkspace =>
      '¿Quitar tu credencial guardada de este espacio de trabajo? Los demás conservan la suya.';

  @override
  String get credentialsRemoveConfirmAllWorkspaces =>
      '¿Quitar tu credencial guardada de todos los espacios de trabajo que la comparten?';

  @override
  String get credentialsSignInServerRestarted =>
      'El servidor se reinició. Vuelve a empezar el inicio de sesión.';

  @override
  String repoAccessInstallApp(String owner, String names) {
    return 'Instala la GitHub App en $owner para que la automatización llegue a $names. Toca para abrir GitHub.';
  }

  @override
  String repoAccessAskAdminInstall(String owner, String names) {
    return 'La GitHub App no está instalada en $owner, así que la automatización no llega a $names. Pide a un administrador del espacio de trabajo que la instale.';
  }

  @override
  String repoAccessAddToApp(String names) {
    return 'Añade $names a los repositorios de la GitHub App. Toca para abrir GitHub.';
  }

  @override
  String repoAccessAskAdminAdd(String names) {
    return 'La GitHub App todavía no ve $names. Pide a un administrador del espacio de trabajo que los añada a sus repositorios.';
  }

  @override
  String repoAccessSuspended(String names) {
    return 'Instalación de la GitHub App suspendida. La automatización de $names está en pausa hasta que un propietario de la cuenta reanude la instalación en GitHub.';
  }

  @override
  String repoAccessOwnerCannotSee(String names) {
    return 'La persona responsable de la automatización de este espacio de trabajo ya no puede ver $names, así que no se ejecuta nada allí en su nombre.';
  }

  @override
  String repoAccessOwnerNotSignedIn(String names) {
    return 'La persona responsable de la automatización de este espacio de trabajo no ha iniciado sesión en la forja, así que la automatización de $names espera hasta que lo haga.';
  }

  @override
  String repoAccessRetrying(String names) {
    return 'No se pudo comprobar el acceso a $names. Reintentando.';
  }

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Inicia sesión en $forge para ver pull requests de $count repositorios más',
      one:
          'Inicia sesión en $forge para ver pull requests de 1 repositorio más',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositorios están ocultos porque tu cuenta de $forge no puede verlos',
      one:
          '1 repositorio está oculto porque tu cuenta de $forge no puede verlo',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositorios están ocultos porque no tienes acceso a ellos en este espacio de trabajo',
      one:
          '1 repositorio está oculto porque no tienes acceso a él en este espacio de trabajo',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comprobando tu acceso a $count repositorios más…',
      one: 'Comprobando tu acceso a 1 repositorio más…',
    );
    return '$_temp0';
  }

  @override
  String get credentialsAtlassianEmail => 'Correo de la cuenta de Atlassian';

  @override
  String get credentialsAtlassianEmailInvalid =>
      'Introduce la dirección de correo de tu cuenta de Atlassian.';

  @override
  String get credentialsBitbucketApiToken => 'Token de API';

  @override
  String repoAccessAutomationTokenMissing(String names) {
    return 'Ningún token de automatización puede leer $names, así que el trabajo en segundo plano allí está en pausa. Un admin puede añadir uno en Ajustes → Repositorios.';
  }

  @override
  String get credentialsSignInConfirmInBrowser =>
      'Confirma en tu navegador y después introduce el código que muestre.';

  @override
  String get credentialsSignInAccountAlreadyBound =>
      'Esta cuenta ya está conectada a otra persona en este servidor. Inicia sesión con otra cuenta.';

  @override
  String credentialsTokenUnreachable(String provider) {
    return 'No se pudo contactar con $provider para comprobar este token. Inténtalo de nuevo en un momento.';
  }

  @override
  String credentialsTokenRejected(String provider) {
    return '$provider no acepta este token. Comprueba que lo copiaste completo y que no ha sido revocado.';
  }

  @override
  String credentialsTokenWrongKind(String provider) {
    return 'Este no es un token personal. Pega un token de acceso personal de tu propia cuenta de $provider, no un token de proyecto, grupo, espacio de trabajo o bot.';
  }

  @override
  String credentialsTokenNarrowScope(String scope) {
    return 'Este token no tiene el permiso $scope, que necesitan la revisión y los comentarios. Crea uno que lo incluya.';
  }

  @override
  String get credentialsTokenExpired =>
      'Este token ha caducado. Crea uno nuevo y pégalo aquí.';

  @override
  String get credentialsSignInRateLimited =>
      'Hay demasiadas solicitudes en este momento. Espera un poco y vuelve a intentarlo.';

  @override
  String get credentialsSignInCancelled =>
      'El inicio de sesión se canceló o se rechazó. Vuelve a empezar cuando quieras.';

  @override
  String get credentialsSignInNoLongerOpen =>
      'Este inicio de sesión ya no está abierto: se canceló, se usó o se reemplazó. Empieza de nuevo.';

  @override
  String get noWorkspacesYetHint =>
      'Un administrador del espacio de trabajo tiene que invitarte, o el propietario del servidor puede crear un espacio de trabajo para ti.';

  @override
  String repoAccessReplaced(String repos, String forge) {
    return '$repos ahora apunta a un repositorio distinto en $forge. Vuelve a vincularlo desde la app de escritorio o la web para seguir usándolo.';
  }

  @override
  String repoAccessAskAdminRelink(String repos, String forge) {
    return '$repos ahora apunta a un repositorio distinto en $forge. Un administrador del espacio de trabajo tiene que volver a vincularlo antes de poder usarlo de nuevo.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Los agentes necesitan un sandbox en este servidor';

  @override
  String get runSandboxUnavailable =>
      'Este servidor no tiene sandbox, así que solo su propietario puede ejecutar agentes aquí. El propietario puede instalar el sandbox o desactivar el sandboxing para todos.';

  @override
  String get scriptToolCalls => 'Llamadas a herramientas';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count llamadas',
      one: '1 llamada',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count en ejecución';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count correctas';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count con error';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count denegadas';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count canceladas';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count en cola';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count omitidas';
  }

  @override
  String get scriptStepQueued => 'En cola';

  @override
  String get scriptStepSkipped => 'Omitida';

  @override
  String get scriptGroupLoop => 'Bucle';

  @override
  String get scriptGroupEach => 'Para cada uno';

  @override
  String get scriptGroupParallel => 'En paralelo';

  @override
  String get scriptGroupFunction => 'Función';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar $count llamadas más',
      one: 'Mostrar 1 llamada más',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Llamadas no colocadas en el script';

  @override
  String get scriptToolComputed => 'Herramienta';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'Script';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas',
      one: '1 línea',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'En ejecución';

  @override
  String get scriptStateCompleted => 'Completado';

  @override
  String get scriptStateFailed => 'Error';

  @override
  String get scriptStateTimedOut => 'Tiempo agotado';

  @override
  String get scriptStateCancelled => 'Cancelado';

  @override
  String get scriptStateMemoryExceeded => 'Sin memoria';

  @override
  String get scriptStateOutputExceeded => 'Demasiada salida';

  @override
  String get scriptStateSandboxError => 'Error del entorno aislado';

  @override
  String get scriptStateRefused => 'Rechazado';

  @override
  String get scriptOriginLine =>
      'Desde un script que el agente está ejecutando';

  @override
  String get codeModeTitle => 'Modo código';

  @override
  String get codeModeAvailable => 'Disponible';

  @override
  String get codeModeUnavailable => 'No disponible';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Este servidor no puede ejecutar scripts, así que los agentes aquí llaman a sus herramientas una a una. El servidor indica: $reason';
  }

  @override
  String get codeModeNoReason => 'no se indicó ningún motivo.';

  @override
  String get workKindUnknown => 'Por un motivo que esta versión no identifica:';

  @override
  String get workRefusalUnknown => 'El servidor rechazó esto:';

  @override
  String workActionFailed(String error) {
    return 'No funcionó: $error';
  }

  @override
  String get wakeKindStopped =>
      'Retenida porque una persona detuvo la ejecución.';

  @override
  String get wakeKindAttempts => 'La entrega falló tres veces.';

  @override
  String get wakeKindAgentDeleted => 'La conversación ya no existe.';

  @override
  String get wakeKindAgentNotDispatchable => 'Se cerró la conversación hija.';

  @override
  String get wakeKindConversationArchived => 'La conversación está archivada.';

  @override
  String get wakeKindPersonRemoved =>
      'La persona en cuyo nombre actúa salió del espacio de trabajo.';

  @override
  String get wakeKindBudgetBlocked => 'Un presupuesto bloquea una ejecución.';

  @override
  String get wakeKindTakeOver => 'Una persona ha tomado el worktree.';

  @override
  String get wakeKindRateCapConversation =>
      'Esta conversación ha iniciado 30 ejecuciones desde reactivaciones en la última hora.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Este espacio de trabajo ha iniciado 300 ejecuciones desde reactivaciones en la última hora.';

  @override
  String get wakeKindLiveRunNoInput =>
      'La ejecución en vivo del agente aquí no admite entradas.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'La ejecución en vivo del agente aquí funciona de otra forma, así que esta inicia su propia ejecución después.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'La ejecución en vivo del agente aquí actúa en nombre de otra persona, así que esta inicia su propia ejecución después.';

  @override
  String get wakeKindDispatchRefused => 'La ejecución no pudo iniciarse.';

  @override
  String get wakeKindSandboxUnavailable =>
      'No hay ningún entorno aislado disponible para una ejecución de solo lectura.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'El backend de este agente no puede mantener una ejecución de solo lectura.';

  @override
  String get wakeKindServerStopped =>
      'Un reinicio del servidor detuvo la ejecución.';

  @override
  String get wakeKindServerRestarted =>
      'El servidor se reinició durante la ejecución de una persona.';

  @override
  String get wakeKindGuardFailed =>
      'Falló una comprobación previa a la entrega.';

  @override
  String get wakeKindLimit =>
      'Esperando a que se restablezca el límite de uso del proveedor.';

  @override
  String get wakeKindLimitRunLive =>
      'Esperando a que termine la ejecución en el límite de uso.';

  @override
  String get wakeKindWakeMissed => 'Perdida mientras el servidor estaba caído.';

  @override
  String get wakeKindPipelineRunEnded => 'Su ejecución de pipeline terminó.';

  @override
  String get wakeKindGoalEnded => 'Su objetivo terminó.';

  @override
  String get wakeKindGoalBudgetExhausted => 'Su objetivo agotó su presupuesto.';

  @override
  String get wakeKindGoalReviewStale =>
      'El objetivo cambió desde que se pidió esta revisión.';

  @override
  String get wakeKindGoalPaused => 'Su objetivo está en pausa.';

  @override
  String get wakeKindGoalHeld => 'Su objetivo está retenido.';

  @override
  String get wakeKindGoalStopped => 'Su objetivo se detuvo.';

  @override
  String get wakeKindAskSettled =>
      'La pregunta a la que responde ya estaba resuelta.';

  @override
  String get wakeKindRuleEnded => 'Su programación terminó.';

  @override
  String get wakeRefusalNotYours =>
      'Esta reactivación actúa en nombre de otra persona. Solo ella puede entregarla o reanudarla.';

  @override
  String get wakeRefusalSettled => 'Esta reactivación ya se resolvió.';

  @override
  String get goalRefusalAlreadyActive =>
      'Esta conversación ya tiene un objetivo activo.';

  @override
  String get goalRefusalNotInReview =>
      'Este objetivo no está esperando revisión.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'Las pruebas del objetivo están incompletas.';

  @override
  String get goalRefusalClaimPending =>
      'Todavía se está comprobando una afirmación de que está terminado.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Este objetivo no tiene ningún segmento en ejecución.';

  @override
  String get goalRefusalNotYours =>
      'Solo la persona que inició este objetivo puede hacer eso.';

  @override
  String get goalRefusalNotPaused => 'Pausa primero el objetivo.';

  @override
  String get goalRefusalContractInvalid =>
      'No se puede leer el contrato del objetivo.';

  @override
  String get goalRefusalCommandInvalid => 'Este objetivo no se puede leer:';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'El intervalo es demasiado corto. Elige como mínimo un minuto.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Esa hora es demasiado pronto. Elige una posterior.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Esta cadena de reactivaciones ya agotó sus ejecuciones o su tiempo.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'No puedes leer lo que esto vigilaría.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Indica una fecha de fin o un número de ejecuciones.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Esta conversación ya tiene tantas programaciones como puede tener.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'No se entiende la hora.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'La nota es demasiado larga.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'El fin está demasiado lejos.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Un límite de ejecuciones, días o presupuesto está fuera de rango.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Solo un bucle puede elegir su propia siguiente hora.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Eso no se puede vigilar.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Esa programación ya terminó.';

  @override
  String get wakeRuleRefusalNotYours =>
      'Esa programación pertenece a otra persona.';

  @override
  String get wakeRuleEndFired => 'Ejecutó su única vez.';

  @override
  String get wakeRuleEndExpired => 'Llegó a su fecha de fin.';

  @override
  String get wakeRuleEndRunCap => 'Agotó sus ejecuciones.';

  @override
  String get wakeRuleEndCostCap => 'Alcanzó su límite de coste.';

  @override
  String get wakeRuleEndGoalEnded => 'Su objetivo terminó.';

  @override
  String get wakeRuleEndCancelled => 'Se canceló.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Su persona salió del espacio de trabajo.';

  @override
  String get wakeRuleEndInvalidRow =>
      'No se pudieron leer sus ajustes guardados.';

  @override
  String goalHoldWorking(int segment) {
    final intl.NumberFormat segmentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String segmentString = segmentNumberFormat.format(segment);

    return 'Trabajando en el segmento $segmentString. No hace falta que nadie haga nada.';
  }

  @override
  String get goalHoldWaiting =>
      'Esperando trabajo que le corresponde. Continúa por sí mismo.';

  @override
  String goalHoldWaitingUntil(String time) {
    return 'Esperando trabajo que le corresponde. Continúa por sí mismo a más tardar a las $time.';
  }

  @override
  String get goalHoldVerifying =>
      'Dice que está terminado. El servidor ejecuta sus comprobaciones y después decide un revisor.';

  @override
  String get goalHoldLimit =>
      'En pausa en el límite de uso del proveedor. Se reanuda por sí mismo tras el restablecimiento.';

  @override
  String goalHoldLimitUntil(String time) {
    return 'En pausa en el límite de uso del proveedor. Se reanuda por sí mismo a las $time.';
  }

  @override
  String get goalHoldPerson =>
      'Esperando a que una persona responda en la conversación. Continúa cuando alguien responda.';

  @override
  String get goalHoldByPerson =>
      'En pausa por una persona. Sigue en pausa hasta que alguien lo reanude.';

  @override
  String get goalHoldNeedsReview =>
      'Esperando revisión: no puede seguir por sí mismo. Apruébalo como terminado, reanúdalo o cancélalo.';

  @override
  String get goalHoldBudget =>
      'Agotó su presupuesto. Sube el presupuesto para que continúe.';

  @override
  String goalHoldLimitParks(int count, int max) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Pausas por límite de uso: $countString de $maxString';
  }

  @override
  String get goalHoldDetailStalled => 'Sin progreso en sus últimos segmentos.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Esperó 24 horas en el mismo trabajo sin progreso.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'Falló la última comprobación.';

  @override
  String get goalHoldDetailCannotVerify =>
      'El verificador no pudo saber si está terminado.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'No hay ningún entorno aislado disponible para ejecutar sus comprobaciones.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Su agente verificador no está disponible. Elige otro verificador y luego reanuda.';

  @override
  String get goalHoldDetailCheckBroken =>
      'Esta comprobación no se puede ejecutar:';

  @override
  String get goalHoldDetailWakeSkipped => 'Su reactivación no se entregó.';

  @override
  String get goalHoldDetailClaimPending =>
      'Su afirmación de que está terminado espera a una comprobación.';

  @override
  String get goalHoldDetailUnanswered =>
      'Una pregunta o solicitud de aprobación a una persona quedó sin respuesta.';

  @override
  String get goalHoldDetailLimitParks =>
      'Ha llegado al límite de uso demasiadas veces. Revísalo y luego reanuda.';

  @override
  String get goalHoldDetailInput =>
      'Esperando una respuesta en la conversación.';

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

    return 'Segmento $runString de $maxString';
  }

  @override
  String goalSegmentsNoCap(int run) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);

    return 'Segmento $runString, sin límite';
  }

  @override
  String goalMoney(String spent, String cap) {
    return 'Gastado $spent de $cap';
  }

  @override
  String goalDeadline(String time) {
    return 'Fecha límite $time';
  }

  @override
  String get goalPipelineStep => 'Un paso de pipeline persigue este objetivo.';

  @override
  String get goalSummaryHeading => 'Último resumen';

  @override
  String get goalDoneMeans => 'Terminado significa';

  @override
  String get goalChecks => 'Comprobaciones';

  @override
  String get goalBoundaries => 'Límites';

  @override
  String get goalStopWhen => 'Detente y pregunta cuando';

  @override
  String get goalNoMachineCheck =>
      'Sin comprobación automática. Un revisor juzga con lo que puede leer.';

  @override
  String get goalCheckEnvironment => 'Tarea del entorno';

  @override
  String goalLastCheck(int round, String time) {
    final intl.NumberFormat roundNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String roundString = roundNumberFormat.format(round);

    return 'Última comprobación, ronda $roundString, $time';
  }

  @override
  String get goalClaim => 'Lo que afirmó';

  @override
  String get goalCheckPassed => 'Aprobada';

  @override
  String goalCheckFailed(int code) {
    return 'Fallida, código $code';
  }

  @override
  String get goalCheckTimedOut => 'Tiempo agotado';

  @override
  String get goalCheckNotRerun => 'No se repitió: nada cambió';

  @override
  String get goalCheckBroken => 'No se puede ejecutar';

  @override
  String get goalCriterionMet => 'Cumplido';

  @override
  String get goalCriterionUnmet => 'No cumplido';

  @override
  String get goalCriterionCannotTell => 'No se puede saber';

  @override
  String get goalVerdictPass => 'Veredicto: terminado';

  @override
  String get goalVerdictFail => 'Veredicto: no terminado';

  @override
  String get goalVerdictCannotVerify => 'Veredicto: no se pudo saber';

  @override
  String get goalConcerns => 'Reservas';

  @override
  String goalVerifiedBy(String agent) {
    return 'Verificado por $agent';
  }

  @override
  String get goalClosedByPerson =>
      'Cerrado por una persona sin una comprobación aprobada';

  @override
  String get goalApprove => 'Aprobar finalización';

  @override
  String get goalApproveTitle => '¿Cerrar este objetivo como terminado?';

  @override
  String get goalApproveBody =>
      'Ninguna comprobación lo confirmó. Lo cierras con tu palabra, y el objetivo registra que una persona lo cerró sin verificar.';

  @override
  String get goalApproveConfirm => 'Cerrar como terminado';

  @override
  String get goalResumeNotYours =>
      'Reanudarlo o subir su presupuesto corresponde a quien lo inició.';

  @override
  String get goalChooseChecker => 'Elige otro verificador';

  @override
  String goalCheckerSet(String agent) {
    return '$agent lo verifica ahora. Reanuda para verificar de nuevo.';
  }

  @override
  String get goalSchedules => 'Programaciones';

  @override
  String get goalRepeat => 'Repetir';

  @override
  String get goalCreateChecks => 'Comprobaciones (opcional)';

  @override
  String get goalCreateCheckHint =>
      'Un comando que pasa cuando el trabajo está terminado';

  @override
  String get goalCreateAddCheck => 'Añadir comprobación';

  @override
  String get goalCreateRemoveCheck => 'Eliminar comprobación';

  @override
  String get goalCreateSegmentCap => 'Límite de segmentos (opcional)';

  @override
  String get goalCreateSegmentInvalid =>
      'El límite de segmentos es un número entero, de al menos 1.';

  @override
  String get scheduleCreateTitle => 'Repetir una instrucción';

  @override
  String get scheduleCadence => 'Con qué frecuencia';

  @override
  String get scheduleEveryMinutes => 'Cada N minutos';

  @override
  String get scheduleEveryHours => 'Cada N horas';

  @override
  String get scheduleSelfPaced => 'Al ritmo del agente';

  @override
  String get scheduleSelfPacedHint =>
      'El agente elige la espera tras cada ejecución, entre 1 minuto y 1 hora.';

  @override
  String get scheduleInterval => 'Intervalo';

  @override
  String get scheduleNote => '¿Qué debe hacer cada ejecución?';

  @override
  String get scheduleCostCap => 'Límite de coste en USD (opcional)';

  @override
  String get scheduleExpiryDays => 'Termina tras N días (opcional)';

  @override
  String get scheduleCreateInvalid =>
      'Elige un espacio y un agente, escribe lo que debe hacer cada ejecución e introduce números enteros de al menos 1.';

  @override
  String get scheduleCreateButton => 'Iniciar programación';

  @override
  String get scheduleCreateConfirmTitle => '¿Iniciar esta programación?';

  @override
  String scheduleCreateConfirmEveryMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se ejecuta cada $countString minutos, empezando ahora.',
      one: 'Se ejecuta cada minuto, empezando ahora.',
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
      other: 'Se ejecuta cada $countString horas, empezando ahora.',
      one: 'Se ejecuta cada hora, empezando ahora.',
    );
    return '$_temp0';
  }

  @override
  String get scheduleCreateConfirmSelfPaced =>
      'Se ejecuta ahora y después el agente decide cuándo volver a ejecutarse.';

  @override
  String get scheduleCreated =>
      'Programación iniciada. Aparece en Programaciones.';

  @override
  String get schedulesTitle => 'Programaciones';

  @override
  String get schedulesLoadFailed => 'No se pudieron cargar las programaciones';

  @override
  String get schedulesEmpty => 'No hay programaciones ni vigilancias';

  @override
  String get schedulesEmptyDescription =>
      'Repite una instrucción desde la pantalla de objetivos, o envía /loop o /schedule en una conversación.';

  @override
  String get scheduleMissing =>
      'Esta programación ya no está disponible en este espacio de trabajo.';

  @override
  String scheduleEvery(String interval) {
    return 'Cada $interval';
  }

  @override
  String get scheduleSelfPacedLoop => 'Bucle al ritmo del agente';

  @override
  String get scheduleCron => 'Programación cron';

  @override
  String scheduleOnce(String time) {
    return 'Una vez a las $time';
  }

  @override
  String scheduleWatch(String event) {
    return 'Vigilancia: $event';
  }

  @override
  String get scheduleWatchPrChecks => 'comprobaciones de la pull request';

  @override
  String get scheduleWatchPrReview => 'revisiones de la pull request';

  @override
  String get scheduleWatchPrMerged => 'fusión de la pull request';

  @override
  String get scheduleWatchEnvironment => 'entorno';

  @override
  String get scheduleWatchTicket => 'ticket';

  @override
  String get scheduleWatchPipelineRun => 'ejecución de pipeline';

  @override
  String get scheduleStatusActive => 'Activa';

  @override
  String get scheduleStatusPaused => 'En pausa';

  @override
  String get scheduleStatusEnded => 'Terminada';

  @override
  String scheduleNext(String time) {
    return 'Próxima ejecución $time';
  }

  @override
  String scheduleLast(String time) {
    return 'Última ejecución $time';
  }

  @override
  String scheduleRuns(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ejecuciones',
      one: '1 ejecución',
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

    return '$countString de $maxString ejecuciones';
  }

  @override
  String scheduleSkipped(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString omitidas',
      one: '1 omitida',
    );
    return '$_temp0';
  }

  @override
  String scheduleEnds(String time) {
    return 'Termina $time';
  }

  @override
  String scheduleChain(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Parte de una cadena: quedan $countString ejecuciones, termina $time';
  }

  @override
  String get scheduleNoteAgent =>
      'La nota del propio agente, con sus palabras:';

  @override
  String get scheduleNotePerson => 'Nota de una persona:';

  @override
  String scheduleActsFor(String name) {
    return 'Actúa en nombre de $name';
  }

  @override
  String get scheduleActsForBot => 'No actúa en nombre de ninguna persona';

  @override
  String get scheduleGoalBound => 'Termina con su objetivo.';

  @override
  String get schedulePause => 'Pausar';

  @override
  String get scheduleResume => 'Reanudar';

  @override
  String get scheduleDelete => 'Eliminar';

  @override
  String get scheduleRemove => 'Quitar';

  @override
  String get scheduleDeleteTitle => '¿Eliminar esta programación?';

  @override
  String get scheduleDeleteBody =>
      'Se detiene de forma definitiva. Lo que ya hizo no se deshace.';

  @override
  String get scheduleRemoveTitle => '¿Quitar esta programación?';

  @override
  String get scheduleRemoveBody => 'Desaparece de la lista.';

  @override
  String get scheduleResumeNotYours =>
      'Solo la persona en cuyo nombre actúa esta programación puede reanudarla.';

  @override
  String get scheduleResumeAdminOnly =>
      'Solo un admin del espacio de trabajo puede reanudar una programación que no pertenece a ninguna persona.';

  @override
  String get scheduleOpenConversation => 'Abrir conversación';

  @override
  String get progressWaiting => 'En espera';

  @override
  String get progressNothingWaiting => 'No hay nada en espera.';

  @override
  String get wakeOriginGoal => 'Objetivo';

  @override
  String get wakeOriginGoalCheck => 'Comprobación de objetivo';

  @override
  String get wakeOriginGoalReview => 'Revisión de objetivo';

  @override
  String get wakeOriginSchedule => 'Programación';

  @override
  String get wakeOriginWatch => 'Vigilancia';

  @override
  String get wakeOriginReply => 'Respuesta';

  @override
  String get wakeOriginMessage => 'Mensaje';

  @override
  String get wakeOriginWorkFinished => 'Trabajo terminado';

  @override
  String get wakeOriginLimitReset => 'Límite restablecido';

  @override
  String get wakeOriginRecovery => 'Recuperación';

  @override
  String get wakeOriginAssignment => 'Asignación';

  @override
  String get wakeOriginPipelineStep => 'Paso de pipeline';

  @override
  String get wakeOriginImprovementReview => 'Revisión de mejoras';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Respuesta de la conversación padre',
      'other': 'Respuesta de $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Mensaje de la conversación padre',
      'other': 'Mensaje de $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Trabajo terminado en la conversación padre',
      'other': 'Trabajo terminado por $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeDue(String time) {
    return 'Vence $time';
  }

  @override
  String get wakeDueNow => 'Vence ahora';

  @override
  String get wakeHeld => 'Retenida';

  @override
  String wakeExpires(String time) {
    return 'Caduca $time';
  }

  @override
  String wakeAttempt(int attempt) {
    final intl.NumberFormat attemptNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);

    return 'Intento $attemptString';
  }

  @override
  String get wakeCancel => 'Cancelar';

  @override
  String get wakeDeliverNow => 'Entregar ahora';

  @override
  String get wakeResume => 'Reanudar';

  @override
  String get wakeDismiss => 'Descartar';

  @override
  String get wakeResumeOnlyTheirs =>
      'Solo la persona cuya ejecución es puede reanudarla.';

  @override
  String get wakeRecovery =>
      'El servidor se reinició durante esta ejecución. Reanúdala para continuarla, o descártala.';

  @override
  String limitParkTitle(String provider, String time) {
    return 'Pausada en el límite de uso de $provider, que se restablece a las $time. La ejecución espera a que se pulse Reanudar, hasta 7 días después del restablecimiento.';
  }

  @override
  String limitParkTitleUnnamed(String time) {
    return 'Pausada en el límite de uso del proveedor, que se restablece a las $time. La ejecución espera a que se pulse Reanudar, hasta 7 días después del restablecimiento.';
  }

  @override
  String get limitParkResumeNow => 'Reanudar ahora';

  @override
  String get limitParkCancel => 'Cancelar';

  @override
  String limitParkResumed(String provider) {
    return 'Reanudada tras el límite de uso de $provider.';
  }

  @override
  String limitParkGone(String provider) {
    return 'Ya no está en espera por el límite de uso de $provider.';
  }

  @override
  String get limitParkProviderUnknown => 'el proveedor';

  @override
  String get mobileHeldMessages => 'Mensajes retenidos';

  @override
  String get heldSteeringTitle =>
      'Retenidos porque la ejecución terminó antes de poder tomarlos. Envía los tuyos ahora o elimínalos.';

  @override
  String get heldSteeringRelease => 'Enviar mensajes retenidos';

  @override
  String get notifGoalCompleted => 'Objetivo terminado';

  @override
  String get notifGoalFailed => 'Objetivo fallido';

  @override
  String get notifGoalCancelled => 'Objetivo cancelado';

  @override
  String get notifGoalBudgetExhausted => 'El objetivo agotó su presupuesto';

  @override
  String get notifGoalNeedsReview => 'Un objetivo espera tu revisión';

  @override
  String get notifGoalNeedsPerson => 'Un objetivo te necesita';

  @override
  String get notifGoalOnHold => 'Un objetivo está retenido';

  @override
  String get notifWakeRuleEnded => 'Terminó una programación';

  @override
  String notifWaitingDigest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cosas esperan por ti',
      one: '1 cosa espera por ti',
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
      other: 'Se propusieron $countString mejoras',
      one: 'Se propuso una mejora',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Una ejecución de pipeline está retenida por su presupuesto';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Gastado $spent de $cap';
  }

  @override
  String get notifNeedsYou => 'Te necesita';

  @override
  String get notifDigestGoalReview => 'El objetivo espera revisión';

  @override
  String get notifDigestGoalPerson => 'El objetivo necesita a una persona';

  @override
  String get notifDigestHeldWake => 'Reactivación retenida';

  @override
  String get notifDigestImprovement => 'Mejora propuesta';

  @override
  String get wakeKindRulePaused => 'Su programación está en pausa.';

  @override
  String get wakeKindRuleBusy =>
      'El agente estaba ocupado, y esta programación omite ese momento cuando ocurre.';

  @override
  String get wakeKindRuleFolded =>
      'Un evento posterior de la misma vigilancia ocupó su lugar.';

  @override
  String get wakeKindRuleSuperseded =>
      'Una hora posterior de su programación lo sustituyó.';

  @override
  String get wakeKindRuleNotified =>
      'Su programación solo envía una notificación, así que no se inició ninguna ejecución.';

  @override
  String get wakeKindRuleLimitParked =>
      'Su programación espera a que se restablezca el límite de uso del proveedor.';

  @override
  String get improvementRefusalCooldown =>
      'Hace poco se ejecutó una revisión de mejoras en esta conversación. Inténtalo más tarde.';

  @override
  String get improvementRefusalQueued =>
      'Ya hay una revisión de mejoras de esta conversación esperando para ejecutarse.';

  @override
  String get steeringRefusalHeldByLimit =>
      'Los mensajes retenidos en un límite de uso no se pueden enviar a mano. Esperan a que la ejecución pausada se reanude.';

  @override
  String limitParkCancelled(String provider) {
    return 'Se canceló la espera en el límite de uso de $provider.';
  }

  @override
  String limitParkExpired(String provider) {
    return 'La espera en el límite de uso de $provider caducó antes de que la ejecución se reanudara.';
  }

  @override
  String limitParkSkipped(String provider) {
    return 'La ejecución no se reanudó tras el límite de uso de $provider.';
  }

  @override
  String get heldSteeringLimitTitle =>
      'Retenidos mientras la ejecución espera a que se restablezca el límite de uso. Se envían cuando la persona para la que trabaja la ejecución la reanuda.';

  @override
  String heldSteeringLimitAt(String time) {
    return 'Retenidos hasta que el límite de uso se restablezca a las $time. Se envían cuando la persona para la que trabaja la ejecución la reanuda.';
  }

  @override
  String get heldSteeringOtherTitle =>
      'Retenidos por el servidor. Puedes eliminarlos.';

  @override
  String workRowWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Activó al verificador por $countString elementos en espera',
      'unnamed':
          'Activó al agente de esta conversación por $countString elementos en espera',
      'other': 'Activó a $agent por $countString elementos en espera',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Activó al verificador',
      'unnamed': 'Activó al agente de esta conversación',
      'other': 'Activó a $agent',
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
          'Se perdió una reactivación para el verificador mientras el servidor estaba caído.',
      'unnamed':
          'Se perdió una reactivación para el agente de esta conversación mientras el servidor estaba caído.',
      'other':
          'Se perdió una reactivación para $agent mientras el servidor estaba caído.',
    });
    return '$_temp0';
  }

  @override
  String workRowWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'No se entregó una reactivación para el verificador.',
      'unnamed':
          'No se entregó una reactivación para el agente de esta conversación.',
      'other': 'No se entregó una reactivación para $agent.',
    });
    return '$_temp0';
  }

  @override
  String get wakeForChecker => 'Para el verificador';

  @override
  String workRowScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Programación establecida para el agente de esta conversación.',
      'other': 'Programación establecida para $agent.',
    });
    return '$_temp0';
  }

  @override
  String workRowScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Terminó la programación del agente de esta conversación.',
      'other': 'Terminó la programación de $agent.',
    });
    return '$_temp0';
  }

  @override
  String workRowNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'El agente de esta conversación dejó esta nota para sí mismo, con sus palabras:',
      'other': '$agent dejó esta nota para sí mismo, con sus palabras:',
    });
    return '$_temp0';
  }

  @override
  String get workRowNoteFromPerson => 'Nota de programación de una persona:';

  @override
  String workRowCommandRefusedNamed(String command) {
    return 'El comando $command fue rechazado.';
  }

  @override
  String get workRowCommandRefused => 'Un comando fue rechazado.';

  @override
  String workRowCapRaised(String person, String from, String to) {
    return '$person subió el límite de gasto del pipeline de $from a $to.';
  }

  @override
  String workRowCapRaisedNoAmounts(String person) {
    return '$person subió el límite de gasto del pipeline.';
  }

  @override
  String get workRowApplyIncomplete =>
      'No se pudo terminar un cambio aceptado a esta habilidad, porque la habilidad cambió entretanto. La propuesta se revirtió.';

  @override
  String get workRowOpenSchedule => 'Abrir programación';

  @override
  String get heldSteeringOthersTitle =>
      'Retenidos porque la ejecución terminó antes de poder tomarlos. Solo la persona que escribió un mensaje puede enviarlo.';

  @override
  String get heldSteeringOnlyYours =>
      'Envía solo tus mensajes. Los demás esperan a quienes los escribieron.';

  @override
  String heldSteeringWrittenBy(String name) {
    return 'Escrito por $name';
  }

  @override
  String get steeringRefusalNotYours =>
      'Solo la persona que escribió un mensaje retenido puede enviarlo, y ninguno de estos es tuyo.';

  @override
  String get steeringRefusalNeedsWrite =>
      'Necesitas acceso de escritura a los repositorios de este espacio para dirigir una ejecución que actúa en nombre de otra persona.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Este plan ya fue aprobado, rechazado o reemplazado.';

  @override
  String get refusalConversationNotChild =>
      'Solo se puede detener o cerrar una conversación hija de esta forma.';

  @override
  String get refusalAgentChildClosed =>
      'Esa conversación hija está cerrada y no admite más mensajes.';

  @override
  String get refusalConversationChildTarget =>
      'No se puede usar una conversación hija aquí. Elige la conversación a la que pertenece.';

  @override
  String get refusalConversationChildMode =>
      'No se puede cambiar el modo de una conversación hija.';

  @override
  String get refusalConversationChildArchive =>
      'Una conversación hija se archiva con la conversación a la que pertenece. Ciérrala en su lugar.';

  @override
  String get refusalConversationChildFork =>
      'No se puede bifurcar una conversación hija. Bifurca la conversación principal en su lugar.';

  @override
  String get refusalAgentTurnCeiling =>
      'Esta conversación y sus conversaciones hijas han enviado tantos mensajes como permite un turno. Inténtalo de nuevo cuando empiece el siguiente turno de la conversación principal.';

  @override
  String get refusalAgentBusBusy =>
      'Esta conversación y sus conversaciones hijas están ocupadas. Inténtalo de nuevo en un momento.';

  @override
  String get refusalAgentRosterFull =>
      'Esta conversación ya tiene tantas conversaciones hijas abiertas como puede mantener. Cierra una primero.';

  @override
  String get refusalAgentTitleTaken =>
      'Otra conversación hija aquí ya tiene ese título.';

  @override
  String get refusalAgentTitleInvalid =>
      'El título de una conversación hija debe tener de 1 a 80 caracteres y no puede ser parent, all ni you.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Este espacio de trabajo ya no puede ejecutar ese modelo. Elige otro modelo e inténtalo de nuevo.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'El modelo predeterminado del espacio de trabajo no puede ejecutarse en este servidor. Elige un modelo para esta conversación o cambia el predeterminado en Ajustes → Espacio de trabajo → Modelos en la aplicación de escritorio o web.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Este espacio de trabajo no puede ejecutar ese modelo verificador. Elige otro verificador.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Solo la persona para la que trabaja este agente, o un administrador del espacio de trabajo, puede responder a esta solicitud.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Este tipo de acción siempre pregunta. Una regla no puede permitirla.';

  @override
  String get refusalStorageBusy =>
      'La base de datos del servidor está ocupada en este momento. Inténtalo de nuevo en un momento.';

  @override
  String get refusalStorageFull =>
      'El servidor se ha quedado sin espacio en disco, así que no se puede guardar nada. El propietario del servidor tiene que liberar algo de espacio.';

  @override
  String get refusalStorageDamaged =>
      'Los datos de este espacio de trabajo están dañados. El propietario del servidor tiene que restaurarlos desde una copia de seguridad.';

  @override
  String get refusalStorageReadOnly =>
      'Este espacio de trabajo es de solo lectura hasta que el propietario del servidor lo restaure desde una copia de seguridad, así que los cambios no se pueden guardar.';

  @override
  String get refusalStorageNewerSchema =>
      'Estos datos los escribió una versión más reciente del servidor. Actualiza el servidor y vuelve a intentarlo.';

  @override
  String get refusalStorageForeignFile =>
      'El servidor encontró un archivo de base de datos que no escribió. El propietario del servidor tiene que revisar la carpeta de datos del servidor.';

  @override
  String get refusalWorkspaceDeleted =>
      'Este espacio de trabajo se ha eliminado.';

  @override
  String get refusalIdempotencyInProgress =>
      'Esta solicitud todavía se está procesando. Espera a que termine y luego comprueba el resultado.';

  @override
  String workRowSchedulePaused(String name, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$name pausó la programación del agente de esta conversación.',
      'other': '$name pausó la programación de $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalVerdictObjective => 'El objetivo en su conjunto';

  @override
  String get notifDigestRequest => 'Espera tu respuesta';

  @override
  String get mobileTicketAssigneesLoadFailed =>
      'No se pudieron cargar las personas del espacio de trabajo';

  @override
  String get mobileTicketNoAssignees =>
      'No hay nadie en este espacio de trabajo a quien asignar';

  @override
  String get mobileTicketUnassign => 'Quitar asignación';

  @override
  String get ticketStartWithAi => 'Empezar con IA';

  @override
  String get ticketOpenAiConversation => 'Abrir conversación con IA';

  @override
  String get ticketStartNoModel =>
      'No hay modelo con el que empezar. Define primero un modelo predeterminado del espacio de trabajo en la app de escritorio.';

  @override
  String get ticketStartClosed => 'Este ticket está cerrado.';

  @override
  String get ticketStartNoSpace =>
      'Este ticket no tiene un espacio en el que trabajar.';

  @override
  String get ticketStartAlreadyStarted =>
      'Ya hay una conversación trabajando en este ticket.';

  @override
  String get runSettingsTitle => 'Modelo';

  @override
  String get runSettingsModelsFailed => 'No se pudieron cargar los modelos';

  @override
  String get runSettingsNoModels =>
      'No hay modelos disponibles. Conecta un proveedor en la app de escritorio.';

  @override
  String get runSettingsEffort => 'Esfuerzo';

  @override
  String get runSettingsEffortDefault => 'Predeterminado';

  @override
  String get runSettingsWorkspaceDefault =>
      'Usar el predeterminado del espacio de trabajo';

  @override
  String get runSettingsNoWorkspaceDefault =>
      'No hay predeterminado en el espacio de trabajo';

  @override
  String get runSettingsPickModel => 'Elige un modelo';

  @override
  String get runSettingsProviderSignIn => 'Inicia sesión en un proveedor';

  @override
  String get runSettingsProviderMissing => 'No hay ningún modelo disponible';

  @override
  String get composerProviderNoticeOwner =>
      'Todavía no puede ejecutarse ningún modelo en este espacio de trabajo. Inicia sesión en un proveedor de modelos en Ajustes → Servidor → Proveedores de modelos en la aplicación de escritorio o web para chatear con un agente.';

  @override
  String get composerProviderNoticeMember =>
      'Todavía no puede ejecutarse ningún modelo en este espacio de trabajo. Pide al propietario del servidor que inicie sesión en un proveedor de modelos para que puedas chatear con un agente.';

  @override
  String get composerModelsUnknownNotice =>
      'No se pudo leer la lista de modelos que puede ejecutar este espacio de trabajo. Aun así puedes enviar un mensaje.';

  @override
  String get runSettingsModelsUnreadable =>
      'No se pudo leer ahora mismo la lista de proveedores de modelos, así que no se puede mostrar ningún modelo. Inténtalo de nuevo.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'No se pudieron leer los modelos de $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modelo: $model. Cambiar modelo';
  }

  @override
  String get runSettingsDefaultMarker => 'predeterminado';

  @override
  String get agentAssistant => 'Asistente';

  @override
  String get agentMessageKindQuestion => 'Pregunta';

  @override
  String get agentMessageKindAnswer => 'Respuesta';

  @override
  String get agentMessageKindProgress => 'Progreso';

  @override
  String get agentMessageKindReport => 'Informe';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Mensaje de $from a $to';
  }

  @override
  String get agentMessageShowMore => 'Mostrar más';

  @override
  String get agentMessageShowLess => 'Mostrar menos';

  @override
  String get progressSubAgentIdle => 'Inactivo';

  @override
  String get progressSubAgentStopped => 'Detenido';

  @override
  String get progressSubAgentReadOnly => 'Solo lectura';

  @override
  String get progressStopSubAgent => 'Detener';

  @override
  String get progressChildConversations => 'Conversaciones hijas';

  @override
  String get progressNoChildConversations =>
      'El agente de esta conversación no ha iniciado ninguna conversación hija';

  @override
  String get progressChildQueued => 'En cola';

  @override
  String progressOpenChild(String title) {
    return 'Abrir $title';
  }

  @override
  String progressStopChildTitle(String title) {
    return '¿Detener $title?';
  }

  @override
  String get progressStopChildBody =>
      'Su ejecución en curso se detiene. La conversación hija sigue abierta y vuelve a ejecutarse cuando escribes en ella.';

  @override
  String get progressCloseChild => 'Cerrar';

  @override
  String progressCloseChildTitle(String title) {
    return '¿Cerrar $title?';
  }

  @override
  String get progressCloseChildBody =>
      'Su ejecución se detiene y se cancelan sus reactivaciones pendientes. La conversación padre ya no puede escribir en ella; si escribes tú en ella, vuelve a abrirse.';

  @override
  String get progressRunChecker => 'Verificador';

  @override
  String get progressRunSubagent => 'Subagente';

  @override
  String get goalCheckerDefault => 'Verificador predeterminado';

  @override
  String get goalCheckerDefaultDetail =>
      'El verificador del espacio, o el modelo de la conversación';

  @override
  String goalCheckerModel(String model) {
    return 'Verificado por $model';
  }

  @override
  String get workModel => 'Modelo';

  @override
  String get workModelConversation => 'El modelo de la conversación';

  @override
  String get workModelConversationDetail =>
      'Con qué funciona la conversación, o el predeterminado del espacio de trabajo';

  @override
  String get refusalConversationArchived =>
      'Esta conversación está archivada. Desarchívala para volver a iniciar su agente.';

  @override
  String get refusalSpaceArchived =>
      'Este espacio está archivado. Restáuralo para volver a iniciar sus agentes.';

  @override
  String get childStateHeld => 'Retenida';

  @override
  String get childStateWaiting => 'En espera';

  @override
  String get workRunSettingsMissing =>
      'Elige primero un modelo: esta conversación no tiene ninguno y el espacio de trabajo no tiene predeterminado.';
}

/// The translations for Spanish Castilian, as used in Mexico (`es_MX`).
class AppLocalizationsEsMx extends AppLocalizationsEs {
  AppLocalizationsEsMx() : super('es_MX');

  @override
  String get scanQrPrompt =>
      'Escanea el código QR de Control Center para emparejar este celular.';

  @override
  String get scanQrHelp =>
      'Abre la cámara y apunta al QR que aparece en Control Center. Este celular se conecta directamente por un enlace privado.';

  @override
  String credentialsProviderUnreachable(String provider) {
    return 'No se puede contactar con $provider en este momento. Reintentando.';
  }

  @override
  String repoAccessAddToApp(String names) {
    return 'Agrega $names a los repositorios de la GitHub App. Toca para abrir GitHub.';
  }

  @override
  String repoAccessAskAdminAdd(String names) {
    return 'La GitHub App todavía no ve $names. Pide a un administrador del espacio de trabajo que los agregue a sus repositorios.';
  }

  @override
  String repoAccessAutomationTokenMissing(String names) {
    return 'Ningún token de automatización puede leer $names, así que el trabajo en segundo plano allí está en pausa. Un admin puede agregar uno en Ajustes → Repositorios.';
  }

  @override
  String get goalCreateAddCheck => 'Agregar comprobación';

  @override
  String limitParkTitle(String provider, String time) {
    return 'Pausada en el límite de uso de $provider, que se restablece a las $time. La ejecución espera a que se presione Reanudar, hasta 7 días después del restablecimiento.';
  }

  @override
  String limitParkTitleUnnamed(String time) {
    return 'Pausada en el límite de uso del proveedor, que se restablece a las $time. La ejecución espera a que se presione Reanudar, hasta 7 días después del restablecimiento.';
  }
}
