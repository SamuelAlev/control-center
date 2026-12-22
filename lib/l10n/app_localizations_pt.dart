// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Não foi possível enviar agora: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Sua resposta não foi entregue. A pergunta pode já ter sido respondida ou o agente parou de esperar.';

  @override
  String get succeeded => 'Concluído';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Nova tentativa n.º $number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'A iniciar · $time';
  }

  @override
  String get agentActivityFollowingLive => 'A acompanhar a atividade em direto';

  @override
  String get agentActivityJumpToLatest => 'Ir para o mais recente';

  @override
  String get agentActivityLoadFailed =>
      'Não foi possível carregar a atividade desta execução';

  @override
  String get agentActivityNotRecorded =>
      'Nenhuma atividade foi registrada para esta execução';

  @override
  String get agentActivityNotRecordedHint =>
      'Execuções concluídas antes de a captura de atividade ser ativada não têm cronologia.';

  @override
  String get agentActivityRunUnavailable =>
      'Esta execução já não está disponível';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Subagente de $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'A captura de atividade não está disponível no servidor ligado';

  @override
  String get agentActivityUnsupportedHint =>
      'Reinicie a aplicação para que use a versão mais recente do servidor.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Atualize o servidor conectado e reinicie o processo do cc_server.';

  @override
  String get agentActivityWaiting => 'Aguardando atividade…';

  @override
  String get created => 'Criado';

  @override
  String dictationStart(String shortcut) {
    return 'Iniciar ditado ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Parar ditado ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Manter para falar ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Solte para parar';

  @override
  String get dictationFinalizing => 'A finalizar…';

  @override
  String get dictationListening => 'A ouvir…';

  @override
  String get dictationUnavailable =>
      'O ditado precisa de um modelo de voz no servidor anfitrião. Configure um nas definições de voz.';

  @override
  String get dictationFailedToStart => 'Não foi possível iniciar o ditado';

  @override
  String get dictationHoldToTalkTitle => 'Manter para falar';

  @override
  String get dictationHoldToTalkDescription =>
      'Mantenha o botão do microfone ou o atalho para ditar e solte para parar. Quando desativado, prima uma vez para iniciar e novamente para parar.';

  @override
  String get focusConversation => 'Focar a conversa';

  @override
  String get ideAgentActivity => 'Atividade do agente';

  @override
  String get keybindingPushToTalk => 'Premir para falar';

  @override
  String get agentPermissions => 'Permissões dos agentes';

  @override
  String get agentPermissionsSettingsDescription =>
      'Defina o que os agentes podem fazer sozinhos, o que devem perguntar antes ou o que nunca podem fazer — por espaço de trabalho ou espaço.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Defina uma decisão para cada tipo de efeito. As regras se sobrepõem em cascata: o espaço sobrepõe o espaço de trabalho, que sobrepõe o padrão do modo. A regra mais específica prevalece.';

  @override
  String get guardrailLoading => 'A carregar regras…';

  @override
  String get guardrailRulesLoadFailed =>
      'Não foi possível carregar as regras de permissão.';

  @override
  String get guardrailScopeWorkspace => 'Espaço de trabalho';

  @override
  String get guardrailScopeSpace => 'Espaço';

  @override
  String get guardrailSelectSpace => 'Selecionar um espaço';

  @override
  String get guardrailNoSpaces =>
      'Ainda não há espaços neste espaço de trabalho.';

  @override
  String get guardrailClassFileDelete => 'Eliminar um ficheiro';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Escrever fora da árvore de trabalho';

  @override
  String get guardrailClassGitCommit => 'Criar um commit';

  @override
  String get guardrailClassGitPush => 'Fazer push para um remoto';

  @override
  String get guardrailClassPrCreate => 'Abrir um pull request';

  @override
  String get guardrailClassPrPublish =>
      'Atualizar ou fazer merge de um pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'Escrever num rastreador externo';

  @override
  String get guardrailClassNetworkEgress => 'Aceder à rede';

  @override
  String get guardrailClassSecretAccess => 'Ler um segredo';

  @override
  String get guardrailClassPackageInstall => 'Instalar um pacote';

  @override
  String get guardrailClassProcessSpawn => 'Executar um processo';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Alterar a estrutura do espaço de trabalho';

  @override
  String get guardrailClassEnclosureControl => 'Controlar um recinto (rig)';

  @override
  String get navRigs => 'Rigs';

  @override
  String get rigsUnsupportedServer =>
      'Este servidor não pode alojar superfícies rig. Verifique os requisitos do anfitrião para a máquina que pretende utilizar.';

  @override
  String get rigSurfaceComputer => 'Computador';

  @override
  String get rigSurfaceBrowser => 'Navegador';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'Simulador de iOS';

  @override
  String get rigSurfaceAppWindow => 'Janela do app';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Um $engine descartável, isolado da sua máquina. Abra outro motor para comparar a mesma página lado a lado.';
  }

  @override
  String get rigPhaseReady => 'Pronto';

  @override
  String get rigPhaseStarting => 'A iniciar';

  @override
  String get rigPhaseParked => 'Em pausa';

  @override
  String get rigPhaseClosing => 'A fechar';

  @override
  String get rigPhaseClosed => 'Fechado';

  @override
  String get rigPhaseFailed => 'Falhou';

  @override
  String get rigPhaseUnknown => 'Desconhecido';

  @override
  String get rigNotAccelerated => 'Emulado';

  @override
  String get rigAudioListen => 'Ouvir a máquina';

  @override
  String get rigAudioMute => 'Silenciar a máquina';

  @override
  String get rigYouHaveControl => 'Você tem o controlo';

  @override
  String get rigBackendAvailable => 'Disponível';

  @override
  String get rigBackendUnavailable => 'Indisponível';

  @override
  String get rigEgressNotEnforced =>
      'A rede não está isolada neste backend — gere a sua própria conectividade.';

  @override
  String get rigStartMachine => 'Iniciar a máquina';

  @override
  String get rigStartHint =>
      'Inicia uma VM descartável que partilha com os seus agentes nesta conversa. É destruída ao fechar e nada do que lá acontece toca no seu computador.';

  @override
  String get rigStartAndroidHint =>
      'Liga-se a um emulador Android que já está em execução no servidor. O acesso à rede não está isolado.';

  @override
  String get rigStartIosHint =>
      'Cria um simulador iOS temporário num servidor macOS. É eliminado quando o ambiente de testes é fechado; o acesso à rede não está isolado.';

  @override
  String get rigTechnicalDetails => 'Detalhes técnicos';

  @override
  String get rigStopMachine => 'Parar a máquina';

  @override
  String get rigHomeButton => 'Início';

  @override
  String get rigRotateClockwise => 'Rodar no sentido horário';

  @override
  String get rigRotateCounterclockwise => 'Rodar no sentido anti-horário';

  @override
  String get rigTakeScreenshot => 'Tirar uma captura de ecrã';

  @override
  String get rigScreenshotSaved => 'Captura de ecrã guardada';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Não foi possível guardar a captura de ecrã: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Este servidor não consegue alojar este tipo de máquina.';

  @override
  String get rigTabNeedsConversation =>
      'Abra primeiro uma conversa — uma máquina pertence a uma delas, para que você e os seus agentes vejam o mesmo ecrã.';

  @override
  String get ideMenuSectionTools => 'Ferramentas';

  @override
  String get ideMenuSectionMachines => 'Máquinas';

  @override
  String get ideMenuSectionReopen => 'Reabrir';

  @override
  String get ideMenuSearchHint => 'Pesquisar';

  @override
  String get ideMenuNoMatches => 'Sem resultados';

  @override
  String get rigMenuComputer => 'Computador';

  @override
  String get rigMenuBrowser => 'Navegador';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'Simulador de iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Fechar $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'A máquina continua a correr em segundo plano — reabra-a quando quiser a partir da barra lateral. Desligue-a para libertar a memória agora.';

  @override
  String get ideCloseKeepBodyShell =>
      'O comando continua a correr em segundo plano — reabra a shell quando quiser a partir da barra lateral. Termine-a para parar o que está a fazer.';

  @override
  String get ideCloseKeepBodyAgent =>
      'O agente continua a trabalhar em segundo plano — reabra a conversa quando quiser a partir da barra lateral. Pare-o para terminar a execução agora.';

  @override
  String get ideCloseKeepRunning => 'Manter a correr';

  @override
  String get ideCloseShutDownMachine => 'Desligar';

  @override
  String get ideCloseEndShell => 'Terminar shell';

  @override
  String get ideCloseStopAgent => 'Parar agente';

  @override
  String get rigsSettingsSubtitle =>
      'O que este servidor consegue arrancar, as imagens base de que precisa e as máquinas em execução';

  @override
  String get rigsCapabilitiesTitle => 'Este servidor';

  @override
  String get rigInstallIosAutomation =>
      'Instalar a ponte de automatização do iOS';

  @override
  String get rigInstallingIosAutomation =>
      'A instalar a ponte de automatização do iOS…';

  @override
  String get rigIosAutomationInstalled =>
      'Ponte de automatização do iOS instalada';

  @override
  String get rigsImagesTitle => 'Imagens base';

  @override
  String get rigsImagesHint =>
      'Cada rig arranca a partir de uma destas imagens só de leitura. Cada sessão escreve numa camada descartável, por isso um rig nunca pode alterar aquilo de que o seguinte parte.';

  @override
  String get rigsRunningTitle => 'Em execução';

  @override
  String get rigsNoneRunning => 'Não há máquinas em execução.';

  @override
  String get rigsCustomImagesTitle =>
      'Imagens personalizadas (este espaço de trabalho)';

  @override
  String get rigsCustomImagesHint =>
      'Aponte o Terminal (VM) ou o Navegador (VM) para a sua própria imagem — estenda as padrão com as ferramentas do seu projeto, ou use uma compatível de um registro. Máquinas novas passam a usá-la; as em execução mantêm a delas. Veja o guia de rigs para o que uma imagem deve fornecer.';

  @override
  String get rigsCustomTerminalImageLabel => 'Imagem do Terminal (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'Imagem do Navegador (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'ex.: ghcr.io/acme/dev-shell:1.2 — em branco para a padrão';

  @override
  String get rigsCustomImageInvalid =>
      'Insira uma referência de registro como repo/nome:tag. Caminhos locais e arquivos não são permitidos.';

  @override
  String get rigsCustomImageSaved =>
      'Salvo. Máquinas novas inicializam esta imagem; as em execução mantêm a delas.';

  @override
  String get rigsEgressTitle => 'Saída do navegador (este espaço de trabalho)';

  @override
  String get rigsEgressHint =>
      'Hosts adicionais que o navegador isolado pode alcançar — um por linha: um host exato (api.example.com) ou um curinga para os seus subdomínios (*.example.com). O site do produto permanece sempre permitido. As máquinas novas usam a lista; as em execução mantêm a sua.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\" não é um host válido.';
  }

  @override
  String get rigsEgressSaved =>
      'Guardado. As novas máquinas de navegador admitem estes hosts; as em execução mantêm os seus.';

  @override
  String get rigImageInstalled => 'Instalada';

  @override
  String get rigImageNotDownloaded => 'Não transferida';

  @override
  String get rigImageNotPublished => 'Não publicada';

  @override
  String get rigImageNotPublishedHint =>
      'Nenhuma imagem foi publicada para isto ainda, então não há nada para baixar. Importe uma imagem de disco compatível para habilitá-lo.';

  @override
  String get rigImageDownload => 'Transferir';

  @override
  String get rigImageDownloading => 'A transferir…';

  @override
  String get rigImageImport => 'Importar';

  @override
  String get rigImageImportMessage =>
      'Caminho para uma imagem de disco qcow2 no sistema de ficheiros do servidor. É copiada para o arquivo de imagens, por isso o ficheiro pode ser movido depois.';

  @override
  String get rigConnectingStream => 'A ligar ao rig';

  @override
  String get rigStreamNotAllowed => 'Não tem acesso a este rig.';

  @override
  String get rigStreamNotRunning => 'Este rig já não está em execução.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'A vista em direto precisa de ffmpeg neste anfitrião. Instala o ffmpeg e reabre o separador.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'A visualização ao vivo precisa de Gravação de Tela. Conceda ao Control Center nos Ajustes do Sistema e reabra a aba.';

  @override
  String get rigStreamEnded => 'A vista em direto terminou.';

  @override
  String get rigStreamFailed => 'Não foi possível abrir a vista em direto.';

  @override
  String get rigStreamDisconnected => 'Sem ligação a um servidor.';

  @override
  String rigDropSendingOne(String name) {
    return 'A copiar «$name» para a máquina…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'A copiar $count ficheiros para a máquina…';
  }

  @override
  String get rigTerminalDropSending => 'A copiar para a máquina…';

  @override
  String get rigTerminalPasteImage => 'Imagem colada guardada na máquina';

  @override
  String get rigPortsTitle => 'Portas encaminhadas';

  @override
  String get rigPortsTooltip => 'Portas abertas nesta máquina';

  @override
  String get rigPortsEmpty =>
      'Nada está escutando ainda. Inicie um servidor no terminal — um servidor de desenvolvimento na porta 3000 aparece aqui.';

  @override
  String get rigPortsAdd => 'Adicionar porta';

  @override
  String get rigPortsAddHint => 'Porta do convidado a encaminhar (ex.: 3000)';

  @override
  String get rigPortsAutoForward => 'Encaminhar portas automaticamente';

  @override
  String get rigPortsCopyUrl => 'Copiar URL local';

  @override
  String rigPortsCopiedUrl(String url) {
    return '$url copiado';
  }

  @override
  String get rigPortsStopForward => 'Parar o encaminhamento';

  @override
  String get rigPortsExposeLan => 'Compartilhar na rede local';

  @override
  String get rigPortsLanPrivate => 'Apenas local';

  @override
  String get rigPortsLanShared => 'Na rede';

  @override
  String get rigPortsSetDomain => 'Definir um domínio do navegador (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domínio para o Navegador (VM), ex.: myapp.test — acessível lá, não no host';

  @override
  String get rigPortsProcessUnknown => 'processo desconhecido';

  @override
  String get rigPortsInactive => 'não está escutando';

  @override
  String get rigPortsTooltipHost => 'Portas abertas neste terminal';

  @override
  String get rigPortsEmptyHost =>
      'Nada está escutando neste terminal ainda. Inicie um servidor e ele aparece aqui.';

  @override
  String get rigPortsAddHintHost => 'Porta a mapear (ex. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Porta local (opcional)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port no navegador (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'navegador (VM) não ligado';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port no Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android não ligado';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam transferir $count imagens base',
      one: 'falta transferir 1 imagem base',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Permitir';

  @override
  String get guardrailDecisionPrompt => 'Perguntar primeiro';

  @override
  String get guardrailDecisionDeny => 'Negar';

  @override
  String get guardrailSourceThisScope => 'Este âmbito';

  @override
  String get guardrailSourceDefault => 'Predefinição';

  @override
  String get guardrailSourcePreset => 'Predefinição do modo';

  @override
  String get guardrailSourceInherited => 'Herdado';

  @override
  String get guardrailClearToInherited => 'Repor para o valor herdado';

  @override
  String get guardrailWhatIf => 'E se?';

  @override
  String get guardrailWhatIfDescription =>
      'Veja como as regras atuais resolveriam uma ação, com a mesma lógica aplicada aos agentes.';

  @override
  String get guardrailProbeActionLabel => 'Ação';

  @override
  String get guardrailProbeCommandLabel => 'Comando (opcional)';

  @override
  String get guardrailProbeCommandHint => 'ex. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Espaço (opcional)';

  @override
  String get guardrailProbeNone => 'Nenhum';

  @override
  String get guardrailProbeModeLabel => 'Modo';

  @override
  String get guardrailProbeResult => 'Resultado';

  @override
  String get guardrailProbeSource => 'Origem:';

  @override
  String get guardrailAdapterHarness => 'Harness integrado';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'custo';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount delegado';
  }

  @override
  String get obsStatDuration => 'duração';

  @override
  String get obsStatTokens => 'tokens';

  @override
  String get obsStatTools => 'ferramentas';

  @override
  String get openAgentActivity => 'Abrir atividade';

  @override
  String get navCalendar => 'Calendário';

  @override
  String get serverConnection => 'Conexão com o servidor';

  @override
  String get serverModeLocal => 'Executar neste aplicativo';

  @override
  String get serverModeLocalDescription =>
      'O Control Center executa o próprio servidor nesta máquina e mantém seus dados localmente.';

  @override
  String get serverRemoteUrl => 'URL do servidor';

  @override
  String get serverRemoteDeviceId => 'ID do dispositivo';

  @override
  String get serverRemotePairingKey => 'Chave de pareamento';

  @override
  String get serverRemotePairingKeyHint =>
      'Cole a chave de pareamento do servidor remoto';

  @override
  String get serverSetupInviteCode => 'Código de convite';

  @override
  String get serverSetupInviteCodeHint =>
      'Cole um código de convite de uso único (deixe vazio para usar uma chave de pareamento)';

  @override
  String get serverDiscoveryTooltip => 'Procurar servidores na sua rede';

  @override
  String get serverDiscoveryTitle => 'Servidores na sua rede';

  @override
  String get serverDiscoverySearching => 'A procurar servidores…';

  @override
  String get serverDiscoveryEmpty =>
      'Nenhum servidor encontrado. Verifique se o servidor está em execução e se este dispositivo consegue alcançá-lo, e procure novamente.';

  @override
  String get serverDiscoveryRefresh => 'Procurar novamente';

  @override
  String get serverListActive => 'Ativo';

  @override
  String get serverListSwitch => 'Alternar';

  @override
  String get serverListAddTitle => 'Adicionar servidor';

  @override
  String get serverListRemoveActiveHint =>
      'Alterne para outro servidor antes de remover este.';

  @override
  String get serverSwitchFailedTitle => 'Não foi possível alternar de servidor';

  @override
  String get serverListInsecureBadge => 'Inseguro';

  @override
  String get connectionPathLocal => 'Local';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Encerrando';

  @override
  String get shutdownSubtitle => 'Fechando o servidor local';

  @override
  String get shutdownServiceApprovals => 'Aprovações';

  @override
  String get shutdownServiceBackgroundJobs => 'Tarefas em segundo plano';

  @override
  String get shutdownServiceScheduler => 'Agendador de tarefas';

  @override
  String get shutdownServiceCalendar => 'Sincronização da agenda';

  @override
  String get shutdownServiceWeather => 'Clima';

  @override
  String get shutdownServiceSoundscape => 'Paisagem sonora';

  @override
  String get shutdownServiceMeetings => 'Reuniões';

  @override
  String get shutdownServiceVoiceModels => 'Modelos de voz';

  @override
  String get shutdownServiceNetworking => 'Rede';

  @override
  String get shutdownServicePresence => 'Presença';

  @override
  String get shutdownServiceDataSync => 'Sincronização de dados';

  @override
  String get shutdownServiceDeviceRelay => 'Retransmissão de dispositivos';

  @override
  String get shutdownServiceMcpConnections => 'Conexões MCP';

  @override
  String get shutdownServiceCodeEditors => 'Editores de código';

  @override
  String get serverSharingTitle => 'Compartilhar este servidor';

  @override
  String get serverSharingDescription =>
      'Torne este servidor acessível a partir dos seus outros dispositivos. Nada é exposto publicamente a menos que você ative um túnel abaixo. Os convites de pareamento incluem automaticamente os endereços atuais do servidor; crie-os nas configurações do espaço de trabalho.';

  @override
  String get serverSharingUnavailable =>
      'Os controles de compartilhamento não estão disponíveis neste servidor.';

  @override
  String get serverSharingMdnsLabel => 'Descoberta na LAN';

  @override
  String get serverSharingMdnsOn =>
      'Anunciando este servidor na sua rede local (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Este servidor não está sendo anunciado na sua rede local (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Túnel';

  @override
  String get serverSharingTunnelHelper =>
      'Ativar um túnel torna este servidor acessível pela internet. A exposição pública é opcional e vem desativada por padrão.';

  @override
  String get serverSharingProviderOff => 'Desativado';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'URL pública';

  @override
  String get serverSharingTunnelStarting => 'Iniciando o túnel…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Erro no túnel: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'O túnel está ativo. Acesse-o pelo seu nome de host DNS configurado.';

  @override
  String get serverSharingRelayLabel => 'Retransmissão';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Retransmitido este mês: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Sessões de retransmissão ativas: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Não foi possível atualizar o compartilhamento';

  @override
  String get pairNewClient => 'Emparelhar um novo cliente';

  @override
  String get pairClientNameHint =>
      'Dê um nome a este cliente (ex.: Notebook de trabalho)';

  @override
  String get pairClientTypeWeb => 'Navegador web';

  @override
  String get pairClientTypeDesktop => 'App de desktop';

  @override
  String get pairClientTypePhone => 'Telefone';

  @override
  String get pairAction => 'Emparelhar';

  @override
  String get revoke => 'Revogar';

  @override
  String get pairCredentialsIntro =>
      'Conecte o novo cliente com estes dados, ou abra o link nele.';

  @override
  String get pairLinkLabel => 'Link';

  @override
  String get pairScanQr =>
      'Leia este código QR com a câmera do seu telefone para emparelhá-lo.';

  @override
  String get pairServerUnreachableTitle => 'Inacessível';

  @override
  String get pairServerUnreachable =>
      'Outros dispositivos não conseguem acessar este servidor diretamente, então um novo cliente não pode conectar. Defina a URL pública do servidor para emparelhar mais clientes.';

  @override
  String get serverSetupRunLocal => 'Executar neste aplicativo';

  @override
  String get serverSetupConnect => 'Conectar';

  @override
  String get serverSetupInvalidUrl =>
      'Insira uma URL de servidor ws:// ou wss:// válida.';

  @override
  String get serverSetupCouldNotConnect => 'Não foi possível conectar';

  @override
  String get serverSetupErrorUnreachable =>
      'Não conseguimos alcançar o servidor. Verifique se ele está em execução e se este dispositivo consegue alcançá-lo (mesma rede ou relay).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'A identidade do servidor não corresponde à salva neste dispositivo. Se o servidor foi reinstalado ou redefinido, remova o servidor salvo e emparelhe novamente.';

  @override
  String get serverSetupErrorAuthRejected =>
      'O servidor rejeitou este dispositivo. Verifique se a chave de emparelhamento e o id do dispositivo correspondem aos emitidos pelo servidor.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Esse código de convite é inválido ou expirou. Peça um novo.';

  @override
  String get serverSetupErrorGeneric =>
      'Ocorreu um erro ao conectar. Expanda os detalhes técnicos abaixo para mais informações.';

  @override
  String get serverSetupErrorDetails => 'Detalhes técnicos';

  @override
  String get serverActivityTitle => 'Atividade do servidor';

  @override
  String get serverActivityStarting => 'Iniciando o servidor local…';

  @override
  String get serverActivityConnecting => 'Conectando ao servidor…';

  @override
  String get serverActivityStartFailed => 'Não foi possível iniciar o servidor';

  @override
  String get serverActivityDownloadFailed => 'Falha no download';

  @override
  String get serverActivityStatusUnavailable =>
      'Não foi possível ler o status do modelo';

  @override
  String get serverActivityPreparingModel => 'Preparando o modelo…';

  @override
  String get serverActivityPortInUse =>
      'A porta do servidor já está em uso. Interrompa o outro processo ou escolha outra porta no servidor.';

  @override
  String get serverActivityStartFailedHint =>
      'Confira os detalhes técnicos e tente novamente pela configuração do servidor.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count',
      one: 'mais 1',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos',
      one: '1 evento',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Recolher os eventos de dia inteiro';

  @override
  String get calendarExpandAllDay => 'Expandir os eventos de dia inteiro';

  @override
  String get calendarViewMonth => 'Mês';

  @override
  String get calendarViewWeek => 'Semana';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Conectar o Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Sincronize o seu Google Calendar para ver os eventos aqui e receber alertas antes do início das reuniões.';

  @override
  String get calendarDisconnect => 'Desconectar';

  @override
  String get calendarReconnect => 'Reconectar';

  @override
  String get calendarEmptyNoEvents => 'Nenhum evento neste intervalo';

  @override
  String get calendarJoinMeet => 'Entrar na reunião';

  @override
  String get calendarJoinAndRecord => 'Entrar e gravar';

  @override
  String get calendarRecordFailed => 'Não foi possível iniciar a gravação';

  @override
  String get calendarFromCalendar => 'Do calendário';

  @override
  String get calendarLinkedMeeting => 'Reunião vinculada';

  @override
  String get calendarToday => 'Hoje';

  @override
  String get calendarAllDay => 'Dia inteiro';

  @override
  String calendarWeekNumber(int number) {
    return 'Semana $number';
  }

  @override
  String get calendarPreviousPeriod => 'Anterior';

  @override
  String get calendarNextPeriod => 'Próximo';

  @override
  String calendarLastSynced(String time) {
    return 'Sincronizado $time';
  }

  @override
  String get calendarNeverSynced => 'Ainda não sincronizado';

  @override
  String get calendarSyncing => 'Sincronizando…';

  @override
  String get calendarViewDay => 'Dia';

  @override
  String get calendarShow => 'Mostrar';

  @override
  String get calendarHide => 'Ocultar';

  @override
  String get calendarRsvpGoing => 'Vai participar?';

  @override
  String get calendarRsvpYes => 'Sim';

  @override
  String get calendarRsvpNo => 'Não';

  @override
  String get calendarRsvpMaybe => 'Talvez';

  @override
  String get calendarRsvpFailed => 'Não foi possível atualizar a sua resposta';

  @override
  String get calendarNewEvent => 'Novo evento';

  @override
  String get calendarComposerTitleHint => 'Adicione um título';

  @override
  String get calendarComposerStarts => 'Início';

  @override
  String get calendarComposerEnds => 'Término';

  @override
  String get calendarComposerDate => 'Data';

  @override
  String get calendarComposerEndDate => 'Último dia';

  @override
  String get calendarComposerGuestsHint => 'Adicione convidados por e-mail';

  @override
  String get calendarComposerMeet => 'Adicionar um link do Google Meet';

  @override
  String get calendarComposerLocationHint => 'Adicione um local';

  @override
  String get calendarComposerDescriptionHint => 'Adicione uma descrição';

  @override
  String get calendarComposerCalendar => 'Calendário';

  @override
  String get calendarComposerTitleRequired =>
      'Adicione um título para salvar o evento';

  @override
  String get calendarComposerInvalidGuests =>
      'Um dos e-mails dos convidados não é válido';

  @override
  String get calendarComposerEndBeforeStart =>
      'O evento precisa terminar depois do início';

  @override
  String get calendarComposerSaveFailed =>
      'Não foi possível criar o evento. Tente novamente.';

  @override
  String get calendarComposerGuestsNotified =>
      'Os convidados recebem um convite por e-mail do Google.';

  @override
  String get calendarDeleteEvent => 'Excluir evento';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Excluir “$title”?';
  }

  @override
  String get calendarDeleteConfirmBody => 'Ele é removido do Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Ele é removido do Google Calendar, e todos os convidados são avisados de que foi cancelado.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Ele é removido apenas do seu calendário. O organizador e os outros convidados continuam com ele.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Só esta ocorrência é excluída; o restante da série continua.';

  @override
  String get calendarDeleteFailed =>
      'Não foi possível excluir o evento. Tente novamente.';

  @override
  String get calendarMoveFailed =>
      'Não foi possível mover o evento. Ele voltou ao horário original.';

  @override
  String get activityCreatedCalendarEvent => 'Criou um evento de calendário';

  @override
  String get activityMovedCalendarEvent => 'Moveu um evento de calendário';

  @override
  String get activityDeletedCalendarEvent => 'Excluiu um evento de calendário';

  @override
  String get calendarAddAccount => 'Adicionar conta de calendário';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Ligue uma conta Google para sincronizar eventos neste espaço. Estes calendários são seus aqui.';

  @override
  String get calendarSyncNow => 'Sincronizar agora';

  @override
  String get calendarNoWorkspace =>
      'Selecione um espaço de trabalho para ver o seu calendário';

  @override
  String get notificationMeetingStartsSoon => 'Reunião prestes a começar';

  @override
  String get notifyMeetingStartsSoon =>
      'Quando uma reunião do calendário está prestes a começar';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Calendário desconectado';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Reconecte $email para retomar a sincronização';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Reconecte seu calendário para retomar a sincronização';

  @override
  String get notifyCalendarAuthExpired =>
      'Quando uma conta de calendário precisa ser reconectada';

  @override
  String get notificationRigStatusChanged => 'Atualizações de recintos';

  @override
  String get notifyRigStatusChanged =>
      'Quando um recinto é assumido, recuperado ou falha';

  @override
  String get notificationRigTakenOver => 'Recinto assumido';

  @override
  String get notificationRigTakenOverBody =>
      'Uma pessoa está a conduzir a máquina; o agente pode observar, mas não agir.';

  @override
  String get notificationRigReleased => 'Controlo do recinto libertado';

  @override
  String get notificationRigReleasedBody => 'O agente voltou a ter a máquina.';

  @override
  String get notificationRigReclaimed => 'Recinto recuperado';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Ficou inativa, por isso a máquina foi fechada para libertar memória.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Atingiu o seu limite de tempo e foi fechada.';

  @override
  String get notificationRigFailed => 'Falha do recinto';

  @override
  String get notificationRigFailedBody =>
      'O hipervisor morreu por baixo dela. Reabra a máquina para continuar.';

  @override
  String get calendarAlertLeadTime => 'Antecedência do alerta';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Com quanto tempo antes de uma reunião avisar você';

  @override
  String calendarConnectedAs(String email) {
    return 'Conectado como $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count participantes';
  }

  @override
  String get calendarEventLabel => 'Evento';

  @override
  String get calendarRecurring => 'Evento recorrente';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Organizador';

  @override
  String get calendarYou => 'Você';

  @override
  String get calendarShowFewer => 'Mostrar menos';

  @override
  String get calendarRsvpAwaiting => 'Pendente';

  @override
  String calendarParticipantsCount(int count) {
    return '$count participantes';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Ver todos os $count participantes';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count sim';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count não';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count talvez';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count pendentes';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count minutos';
  }

  @override
  String get openInEditorPrompt => 'Abrir em qual editor?';

  @override
  String openInIde(String editor) {
    return 'Abrir no $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Não foi possível abrir o $editor: $error';
  }

  @override
  String get profileSearchHint => 'Pesquisar pull requests…';

  @override
  String get stopAgentRun => 'Parar execução';

  @override
  String get stopAgentRunConfirm =>
      'Parar esta execução? O trabalho em curso será perdido.';

  @override
  String get inProgress => 'Em andamento';

  @override
  String get drafts => 'Rascunhos';

  @override
  String get sortOldest => 'Mais antigas';

  @override
  String get sortLargest => 'Maiores';

  @override
  String get prFilterTooltip => 'Filtrar';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filtros ativos',
      one: '1 filtro ativo',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Adicionar filtro…';

  @override
  String get prFilterFieldHint => 'Filtrar…';

  @override
  String get prFilterCategoryStatus => 'Status';

  @override
  String get prFilterCategoryAuthor => 'Autor';

  @override
  String get prFilterCategoryReviewer => 'Revisores';

  @override
  String get prFilterCategoryContent => 'Conteúdo';

  @override
  String get prFilterCategoryRepoOwner => 'Proprietário do repositório';

  @override
  String get prFilterCategoryRepoName => 'Nome do repositório';

  @override
  String get prFilterCategoryOpenedDate => 'Data de abertura';

  @override
  String get prFilterCategoryUpdatedDate => 'Data de atualização';

  @override
  String get prFilterQuickToReview => 'Rápido de revisar';

  @override
  String get prFilterClearAll => 'Limpar filtros';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests',
      one: '1 pull request',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opções que não correspondem a nenhum pull request',
      one: '1 opção que não corresponde a nenhum pull request',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'O título ou o corpo contém…';

  @override
  String get prFilterNoOptions => 'Nenhuma opção correspondente';

  @override
  String get prFilterChipIs => 'é';

  @override
  String get prFilterChipIsAnyOf => 'é um de';

  @override
  String get prFilterChipContains => 'contém';

  @override
  String get prFilterChipSince => 'desde';

  @override
  String get prFilterAddFilterButton => 'Adicionar filtro';

  @override
  String prFilterClearCategory(String category) {
    return 'Limpar filtro de $category';
  }

  @override
  String get prFilterCurrentUser => 'Usuário atual';

  @override
  String get prStatusDraft => 'Rascunho';

  @override
  String get prStatusOpen => 'Aberto';

  @override
  String get prStatusInReview => 'Em revisão';

  @override
  String get prStatusChangesRequested => 'Alterações solicitadas';

  @override
  String get prStatusApproved => 'Aprovado';

  @override
  String get prStatusMerged => 'Mesclado';

  @override
  String get prStatusClosed => 'Fechado';

  @override
  String get prDateWindowDay => 'há 1 dia';

  @override
  String get prDateWindowThreeDays => 'há 3 dias';

  @override
  String get prDateWindowWeek => 'há 1 semana';

  @override
  String get prDateWindowMonth => 'há 1 mês';

  @override
  String get prDateWindowThreeMonths => 'há 3 meses';

  @override
  String get prDateWindowSixMonths => 'há 6 meses';

  @override
  String get prDateWindowYear => 'há 1 ano';

  @override
  String get prDisplayOptions => 'Opções de exibição';

  @override
  String get prDisplayGrouping => 'Agrupamento';

  @override
  String get prDisplayOrdering => 'Ordenação';

  @override
  String get prDisplayShowDrafts => 'Mostrar rascunhos';

  @override
  String get prDisplayMergedWindow => 'Janela de merge';

  @override
  String get prDisplayMergedWindowDay => 'Último dia';

  @override
  String get prDisplayMergedWindowWeek => 'Última semana';

  @override
  String get prDisplayMergedWindowMonth => 'Último mês';

  @override
  String get prDisplayProperties => 'Propriedades de exibição';

  @override
  String get prGroupingRepository => 'Repositório';

  @override
  String get prGroupingAuthor => 'Autor';

  @override
  String get prGroupingStatus => 'Status';

  @override
  String get prGroupingNone => 'Sem agrupamento';

  @override
  String get prPropertyRepository => 'Repositório';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Branch';

  @override
  String get prPropertyUpdated => 'Atualizado';

  @override
  String get prPropertyAuthor => 'Autor';

  @override
  String get prPropertyChecks => 'Verificações';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Comentários';

  @override
  String get keybindingOpenFilterMenu => 'Abrir o menu de filtros';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selecionadas',
      one: '1 selecionada',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Resumo';

  @override
  String get kbMove => 'mover';

  @override
  String get kbSearch => 'buscar';

  @override
  String get kbViewed => 'visto';

  @override
  String get kbCollapse => 'recolher';

  @override
  String get appearance => 'Aparência';

  @override
  String get appearanceSettingsDescription => 'Tema, idioma e tipografia.';

  @override
  String get notificationsSettingsDescription =>
      'Escolha quais eventos de agentes e espaços de trabalho notificam você.';

  @override
  String get advanced => 'Avançado';

  @override
  String get accounts => 'Contas';

  @override
  String get mcpServers => 'Servidores MCP';

  @override
  String get remoteControlAndDevices => 'Controle remoto e dispositivos';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Pareie telefones e configure o servidor de controle remoto.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Os modelos de voz e diarização alojados neste servidor.';

  @override
  String get needsSetupLabel => 'Requer configuração';

  @override
  String get collapseSidebar => 'Recolher a barra lateral';

  @override
  String get expandSidebar => 'Expandir a barra lateral';

  @override
  String get filterSpacesHint => 'Filtrar espaços';

  @override
  String noSpacesMatch(String query) {
    return 'Nenhum espaço corresponde a \"$query\"';
  }

  @override
  String get privacy => 'Privacidade';

  @override
  String get sendDiffContentTitle =>
      'Enviar conteúdo do diff para o adaptador de IA';

  @override
  String get diffSharingOnSubtitle =>
      'Linhas de diff brutas são incluídas nos prompts dos agentes para uma revisão mais aprofundada.';

  @override
  String get diffSharingOffSubtitle =>
      'Os agentes usam apenas metadados estruturados (caminhos de arquivos, números de linha, descrição da PR); nenhum código bruto sai do aplicativo.';

  @override
  String get errorReportingTitle => 'Compartilhar relatórios de falhas';

  @override
  String get errorReportingOnSubtitle =>
      'Diagnósticos de falhas, erros e desempenho são enviados para ajudar a corrigir bugs.';

  @override
  String get errorReportingOffSubtitle =>
      'Os diagnósticos estão desativados. Nenhum relatório de falhas ou erros é enviado.';

  @override
  String get onboardingDiagnosticsTitle => 'Ajude a melhorar o Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Envie diagnósticos de falhas, erros e desempenho para nos ajudar a corrigir problemas mais rápido. Você pode alterar isso a qualquer momento em Configurações → Privacidade.';

  @override
  String get usageAnalyticsTitle => 'Compartilhar análises de uso';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Todos os clientes deste servidor enviam eventos de uso pseudonimizados (telas, ações, contagens). Nunca nomes, conteúdo de mensagens, caminhos de arquivos ou endereços de e-mail.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'As análises de uso estão desativadas. Nenhum cliente deste servidor envia eventos de uso.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Os clientes deste servidor enviam eventos de uso pseudonimizados. Apenas o operador do servidor pode alterar isso.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'As análises de uso estão desativadas neste servidor. Apenas o operador do servidor pode alterar isso.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Envie eventos de uso pseudonimizados de todos os clientes deste servidor para sabermos quais recursos ajudam. Nunca nomes, conteúdo de mensagens, caminhos de arquivos ou endereços de e-mail. Você pode alterar isso a qualquer momento em Configurações → Privacidade.';

  @override
  String get blocked => 'Bloqueado';

  @override
  String get idle => 'Inativo';

  @override
  String get noRunsYet => 'Sem execuções';

  @override
  String get copyPath => 'Copiar caminho';

  @override
  String get copyRelativePath => 'Copiar caminho relativo';

  @override
  String get nameRequired => 'O nome é obrigatório';

  @override
  String get import => 'Importar';

  @override
  String watchVideoOn(String provider) {
    return 'Assistir ao vídeo no $provider';
  }

  @override
  String get branchTemplate => 'Modelo de nome de branch';

  @override
  String get branchTemplateDescription =>
      'Padrão do branch criado ao iniciar um ticket em um worktree isolado.';

  @override
  String branchTemplatePreview(String example) {
    return 'Exemplo: $example';
  }

  @override
  String get deletePipelineRun => 'Excluir execução do pipeline';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Excluir esta execução de \"$pipeline\"? Esta ação não pode ser desfeita.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Erro ao excluir a execução do pipeline: $error';
  }

  @override
  String get deleteTicket => 'Excluir ticket';

  @override
  String get ticketStartNeedsSpace => 'Sem espaço para trabalhar';

  @override
  String get ticketStartWithAi => 'Começar com IA';

  @override
  String get ticketOpenConversation => 'Abrir conversa';

  @override
  String get ticketStartNoModelTitle => 'Sem modelo padrão';

  @override
  String get ticketStartNoModelBody =>
      'Começar um ticket com IA usa o modelo padrão do espaço de trabalho, e nenhum está definido. Escolha um em Configurações e comece de novo.';

  @override
  String get ticketStartOpenModels => 'Abrir configurações de modelo';

  @override
  String deleteTicketConfirm(String title) {
    return 'Excluir \"$title\"? Esta ação não pode ser desfeita.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Erro ao excluir o ticket: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Excluir \"$name\"? Os repositórios vinculados no disco não são afetados.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Erro ao excluir o espaço de trabalho: $error';
  }

  @override
  String get indexCode => 'Indexar código';

  @override
  String get indexNoGrammars => 'Gramáticas de código não instaladas';

  @override
  String get indexFailed => 'Falha na indexação';

  @override
  String indexedSymbolsCount(int count) {
    return '$count símbolos indexados';
  }

  @override
  String get nodeConfigReducer => 'Redutor';

  @override
  String get nodeConfigReducerHelp =>
      'Como mesclar quando esta chave de saída já tem um valor';

  @override
  String get nodeConfigTimeoutMs => 'Tempo limite (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Tentativas de repetição';

  @override
  String get nodeConfigContinueOnFail => 'Continuar se esta etapa falhar';

  @override
  String get nodeConfigOutputSchema => 'Esquema de saída (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'Esquema JSON que a saída da etapa deve satisfazer';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Excluir backups mais antigos que (dias)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Apenas os backups deste espaço de trabalho são excluídos. Informe um número positivo de dias.';

  @override
  String get diffLineDisplay => 'Linhas longas nos diffs';

  @override
  String get diffLineDisplayDescription =>
      'Quebrar linhas longas ou rolá-las horizontalmente';

  @override
  String get diffLineWrap => 'Quebrar';

  @override
  String get diffLineScroll => 'Rolar horizontalmente';

  @override
  String get actions => 'Ações';

  @override
  String get activate => 'Ativar';

  @override
  String get activity => 'Atividade';

  @override
  String get activitySearchHint => 'Pesquisar na atividade';

  @override
  String get activityNoMatches =>
      'Nenhuma atividade corresponde aos seus filtros';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end de $total';
  }

  @override
  String get activityPreviousPage => 'Página anterior';

  @override
  String get activityNextPage => 'Página seguinte';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'País $country';
  }

  @override
  String get activitySavedWorkspaceLogo =>
      'Salvou o logo do espaço de trabalho';

  @override
  String activityVerbCreated(String target) {
    return 'Criou $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Atualizou $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Excluiu $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Adicionou $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Removeu $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Convidou $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Alterou $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Iniciou $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Parou $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Escreveu $target';
  }

  @override
  String get activityTargetAgent => 'um agente';

  @override
  String get activityTargetTicket => 'um ticket';

  @override
  String get activityTargetWorkspace => 'um espaço de trabalho';

  @override
  String get activityTargetRepository => 'um repositório';

  @override
  String get activityTargetMember => 'um membro';

  @override
  String get activityTargetInvite => 'um convite';

  @override
  String get activityTargetSpace => 'um espaço';

  @override
  String get activityTargetMessage => 'uma mensagem';

  @override
  String get activityTargetCache => 'um cache';

  @override
  String get activityTargetFile => 'um arquivo';

  @override
  String get activityTargetPipeline => 'um pipeline';

  @override
  String get activityTargetProvider => 'um provedor';

  @override
  String get activityTargetModel => 'um modelo';

  @override
  String get activityTargetSkill => 'uma habilidade';

  @override
  String get activityTargetTodo => 'uma tarefa';

  @override
  String get activityTargetMeeting => 'uma reunião';

  @override
  String get activityTargetProject => 'um projeto';

  @override
  String get activityTargetTeam => 'uma equipe';

  @override
  String get activityTargetDevice => 'um dispositivo';

  @override
  String get activityTargetPreference => 'uma preferência';

  @override
  String get activityTargetBudget => 'um orçamento';

  @override
  String activityVerbApproved(String target) {
    return 'Aprovou $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Arquivou $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Atribuiu $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Fez backup de $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Cancelou $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Limpou $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Fechou $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Fez commit de $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Compactou $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Concluiu $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Conectou $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Continuou $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Desconectou $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Despachou $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Drenou $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Inscreveu $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Estimou $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Importou $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Instalou $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Encerrou $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Marcou $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Mesclou $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Abriu $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Pausou $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Sondou $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Preparou $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Processou $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Publicou $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Refinou $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Recarregou $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Registrou $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Renomeou $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Reordenou $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Respondeu a $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Restaurou $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Retomou $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Tentou $target novamente';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Reverteu $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Revisou $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Executou $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Selecionou $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Enviou $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Adicionou $target ao staging';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Direcionou $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Submeteu $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Sincronizou $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Alternou $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Desinstalou $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Removeu $target do staging';
  }

  @override
  String get activityTargetActionPolicy => 'uma política de ações';

  @override
  String get activityTargetGoalRun => 'uma execução de objetivo';

  @override
  String get activityTargetRunLog => 'um log de execução';

  @override
  String get activityTargetWorkingMemory => 'uma memória de trabalho';

  @override
  String get activityTargetRoutingPolicy => 'uma política de roteamento';

  @override
  String get activityTargetAutonomy => 'uma autonomia';

  @override
  String get activityTargetCalendar => 'um calendário';

  @override
  String get activityTargetChecker => 'um verificador';

  @override
  String get activityTargetEditor => 'um editor';

  @override
  String get activityTargetConfirmation => 'uma confirmação';

  @override
  String get activityTargetTunnel => 'um túnel';

  @override
  String get activityTargetConversation => 'uma conversa';

  @override
  String get activityTargetCredentials => 'umas credenciais';

  @override
  String get activityTargetDictation => 'um ditado';

  @override
  String get activityTargetAgentRun => 'uma execução de agente';

  @override
  String get activityTargetEvalSuite => 'uma suíte de avaliação';

  @override
  String get activityTargetWorker => 'um worker';

  @override
  String get activityTargetWorktree => 'um worktree';

  @override
  String get activityTargetMcpServer => 'um servidor MCP';

  @override
  String get activityTargetMemoryAccessGrant =>
      'uma concessão de acesso à memória';

  @override
  String get activityTargetMemoryDomain => 'um domínio de memória';

  @override
  String get activityTargetMemoryFact => 'um fato de memória';

  @override
  String get activityTargetMemoryPolicy => 'uma política de memória';

  @override
  String get activityTargetFeed => 'um feed';

  @override
  String get activityTargetNote => 'uma nota';

  @override
  String get activityTargetPipelineRun => 'uma execução de pipeline';

  @override
  String get activityTargetPipelineTrigger => 'um gatilho de pipeline';

  @override
  String get activityTargetPlan => 'um plano';

  @override
  String get activityTargetPullRequest => 'um pull request';

  @override
  String get activityTargetReview => 'uma revisão';

  @override
  String get activityTargetProcess => 'um processo';

  @override
  String get activityTargetProviderPolicy => 'uma política de provedor';

  @override
  String get activityTargetReaction => 'uma reação';

  @override
  String get activityTargetReviewSpace => 'um espaço de revisão';

  @override
  String get activityTargetReviewStudio => 'um estúdio de revisão';

  @override
  String get activityTargetServerData => 'uns dados do servidor';

  @override
  String get activityTargetSoundscape => 'uma paisagem sonora';

  @override
  String get activityTargetSession => 'uma sessão';

  @override
  String get activityTargetTerminal => 'um terminal';

  @override
  String get activityTargetTicketLink => 'um link de ticket';

  @override
  String get activityTargetTicketSync => 'uma sincronização de tickets';

  @override
  String get activityTargetProfile => 'um perfil';

  @override
  String get activityTargetVoiceProfile => 'um perfil de voz';

  @override
  String get activityTargetWeather => 'uma previsão do tempo';

  @override
  String get activityTargetWorkProduct => 'um produto de trabalho';

  @override
  String get activityChangedMemberRole => 'Alterou o papel de um membro';

  @override
  String get activityChangedMemberRepoAccess =>
      'Alterou o acesso de um membro aos repositórios';

  @override
  String get activityRefreshedWeather => 'Recarregou a previsão do tempo';

  @override
  String get activitySetWeatherLocation =>
      'Definiu a localização da previsão do tempo';

  @override
  String get activityClearedWeatherLocation =>
      'Limpou a localização da previsão do tempo';

  @override
  String get activityMarkedAllArticlesRead =>
      'Marcou todos os artigos como lidos';

  @override
  String get activityMarkedArticleRead => 'Marcou um artigo como lido';

  @override
  String get activityUpdatedSavedArticle => 'Atualizou um artigo salvo';

  @override
  String get activityTookOverSession => 'Assumiu a sessão';

  @override
  String get activityHandedBackSession => 'Devolveu a sessão';

  @override
  String get activityCommittedAndPushed => 'Fez commit e push';

  @override
  String get activityBackedUpServer => 'Fez backup dos dados do servidor';

  @override
  String get activityRespondedToInvitation => 'Respondeu ao convite do evento';

  @override
  String get activityDisconnectedCalendar => 'Desconectou o calendário';

  @override
  String get activityMarkedFileViewed => 'Marcou um arquivo como visualizado';

  @override
  String get activityRespondedToApproval =>
      'Respondeu a uma solicitação de aprovação';

  @override
  String get activityChangedTunnel => 'Alterou a configuração do túnel';

  @override
  String get activitySentMessageToAgent => 'Enviou uma mensagem ao agente';

  @override
  String get activityOpenedReviewSpace => 'Abriu o espaço de revisão';

  @override
  String get activityOpenedStandingConversation =>
      'Abriu a conversa permanente';

  @override
  String get activityStartedRecording => 'Iniciou a gravação';

  @override
  String get activityStoppedRecording => 'Parou a gravação';

  @override
  String get activityToggledMcpServer => 'Alternou o servidor MCP';

  @override
  String get activitySavedApiKey => 'Salvou uma chave de API';

  @override
  String get activityRemovedProviderCredential =>
      'Removeu uma credencial de provedor';

  @override
  String get activityUpdatedLinkedRepos =>
      'Atualizou os repositórios vinculados';

  @override
  String get activityUnlinkedRepo => 'Desvinculou um repositório';

  @override
  String get activityUpdatedActionItem => 'Atualizou um item de ação';

  @override
  String get activityAdoptedFirstModelPick =>
      'Escolheu um modelo que passou a ser o padrão do espaço de trabalho';

  @override
  String adRulesCount(int count) {
    return '$count regras de anúncios';
  }

  @override
  String get adapter => 'Adaptador';

  @override
  String get adapters => 'Adaptadores';

  @override
  String get adaptersAutoDetected =>
      'Executores de agentes detectados automaticamente nesta máquina. Instale as ferramentas CLI ausentes para habilitar executores adicionais.';

  @override
  String get add => 'Adicionar';

  @override
  String get addAComment => 'Adicionar um comentário';

  @override
  String get addAReaction => 'Adicionar uma reação';

  @override
  String get addASuggestion => 'Adicionar uma sugestão';

  @override
  String get addEmoji => 'Adicionar emoji';

  @override
  String get addFeed => 'Adicionar feed';

  @override
  String get addressBarHint => 'Inserir um URL';

  @override
  String get addFromFile => 'Adicionar de arquivo';

  @override
  String get addGif => 'Adicionar GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Adicione um checkout local para começar a direcioná-lo a partir deste espaço de trabalho.';

  @override
  String get addRepository => 'Adicionar repositório';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adicionar $count repositórios',
      one: 'Adicionar repositório',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Navegue pelas pastas na máquina que executa o servidor e selecione os checkouts git para registrar.';

  @override
  String get selectThisFolder => 'Selecionar esta pasta';

  @override
  String get deselectThisFolder => 'Desselecionar esta pasta';

  @override
  String get goUp => 'Subir';

  @override
  String get noSubfoldersHere => 'Nenhuma subpasta aqui';

  @override
  String get notAGitRepository => 'Esta pasta não é um repositório git.';

  @override
  String get addToken => 'Adicionar token';

  @override
  String get addWorkspace => 'Adicionar espaço de trabalho';

  @override
  String get addWorkspaceEllipsis => 'Adicionar espaço de trabalho…';

  @override
  String get added => 'Adicionado';

  @override
  String get addingEllipsis => 'A adicionar...';

  @override
  String get agent => 'Agente';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversas',
      one: '1 conversa',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trabalhando',
      one: '1 trabalhando',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Mostrar conversas filhas';

  @override
  String get conversationHideChildren => 'Ocultar conversas filhas';

  @override
  String conversationTreeMenu(String title) {
    return 'Opções de $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Abrir $parent';
  }

  @override
  String get childConversationParent => 'Conversa pai';

  @override
  String get childConversationClose => 'Fechar';

  @override
  String get childConversationTask => 'Tarefa';

  @override
  String get agentName => 'Nome do agente';

  @override
  String get agents => 'Agentes';

  @override
  String get usersMentionSection => 'Pessoas';

  @override
  String get ticketsMentionSection => 'Tickets';

  @override
  String get pullRequestsMentionSection => 'Pull requests';

  @override
  String get meetingsMentionSection => 'Reuniões';

  @override
  String get entityRefTicketFallback => 'Ticket';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Reunião';

  @override
  String get aiReview => 'Revisão IA';

  @override
  String get all => 'Tudo';

  @override
  String get allCommits => 'Todos os commits';

  @override
  String get allSources => 'Todas as fontes';

  @override
  String get allow => 'Permitir';

  @override
  String get apiKeys => 'Chaves API';

  @override
  String get appFont => 'Fonte do app';

  @override
  String get appLogLevelDebugDescription =>
      'Adiciona rastos detalhados - para desenvolvimento.';

  @override
  String get appLogLevelDebugLabel => 'Depuração';

  @override
  String get appLogLevelErrorDescription =>
      'Apenas erros e exceções inesperados.';

  @override
  String get appLogLevelErrorLabel => 'Erro';

  @override
  String get appLogLevelInfoDescription =>
      'Adiciona mensagens de ciclo de vida e estado.';

  @override
  String get appLogLevelInfoLabel => 'Informação';

  @override
  String get appLogLevelNoneDescription => 'Sem saída de consola.';

  @override
  String get appLogLevelNoneLabel => 'Nenhum';

  @override
  String get appLogLevelVerboseDescription =>
      'Tudo. Muito verboso - use apenas para depuração.';

  @override
  String get appLogLevelVerboseLabel => 'Verboso';

  @override
  String get appLogLevelWarningDescription =>
      'Adiciona avisos e problemas recuperáveis.';

  @override
  String get appLogLevelWarningLabel => 'Aviso';

  @override
  String get appearanceLanguage => 'Aparência e idioma';

  @override
  String get apply => 'Aplicar';

  @override
  String get approve => 'Aprovar';

  @override
  String get quickApprovePullRequest => 'Aprovar este pull request';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Aprovação necessária';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count em espera',
      one: 'Mais 1 em espera',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Aprovado';

  @override
  String get articleNoun => 'Artigo';

  @override
  String get articlesSubscribed => 'Artigos dos seus feeds inscritos.';

  @override
  String get askAi => 'Ask AI';

  @override
  String get askAiReviewDescription => 'Pedir à IA para revisar esta PR';

  @override
  String get assignees => 'Responsáveis';

  @override
  String get attachImage => 'Anexar imagem';

  @override
  String get audioInput => 'Entrada de áudio';

  @override
  String get audioOutput => 'Saída de áudio';

  @override
  String get authenticationToken => 'Token de autenticação';

  @override
  String get autoRecommended => 'Automático (recomendado)';

  @override
  String get available => 'Disponível';

  @override
  String get back => 'Voltar';

  @override
  String get backLabel => 'Voltar';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers =>
      'Bloquear anúncios, rastreadores e banners de cookies';

  @override
  String get blocking => 'Bloqueando';

  @override
  String get bookmarkLabel => 'Favorito';

  @override
  String get briefDescription => 'Breve descrição';

  @override
  String get bugLabel => 'Bug';

  @override
  String get bundledDefaultsNeverUpdated => 'Predefinições nunca atualizadas';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cancelEdit => 'Cancelar edição';

  @override
  String get categoryNavigation => 'Navegação';

  @override
  String get change => 'Alterar';

  @override
  String get changesRequested => 'Alterações solicitadas';

  @override
  String get spacesMentionSection => 'Espaços';

  @override
  String get checkForUpdates => 'Verificar atualizações';

  @override
  String get checking => 'Verificando';

  @override
  String get checkingEllipsis => 'Verificando…';

  @override
  String get chooseAppFont => 'Escolher fonte do app';

  @override
  String get chooseCodeFont => 'Escolher fonte de código';

  @override
  String get clear => 'Limpar';

  @override
  String get clickToRetry => 'Clique para tentar novamente';

  @override
  String get close => 'Fechar';

  @override
  String get closeEsc => 'Fechar (Esc)';

  @override
  String get closeReader => 'Fechar leitor';

  @override
  String get closed => 'Fechado';

  @override
  String get codeFont => 'Fonte de código';

  @override
  String get codeFontLigatures => 'Ligaduras da fonte de código';

  @override
  String get codeFontLigaturesDescription =>
      'Renderizar ligaduras de programação (=>, !=, ->) como glifos combinados no código e nos diffs';

  @override
  String get markdownTabSize => 'Tamanho da tabulação';

  @override
  String get markdownTabSizeDescription =>
      'Espaços com que a tecla Tab recua ao escrever Markdown';

  @override
  String get collapse => 'Recolher';

  @override
  String get commandPalette => 'Paleta de comandos';

  @override
  String get commandPaletteOrgMembers => 'Organization members';

  @override
  String get commandPaletteBrowseTeam => 'Browse team';

  @override
  String get commandPaletteBrowseTeamDesc => 'View all organization members';

  @override
  String get compactDone =>
      'Conversa compactada. O histórico anterior foi resumido.';

  @override
  String get compactNothing =>
      'Nada para compactar ainda. A conversa ainda é curta.';

  @override
  String get compactBusy =>
      'Um agente ainda está trabalhando. Compacte quando o turno terminar.';

  @override
  String get compactUnavailable =>
      'A compactação não está disponível neste servidor.';

  @override
  String get commandsMentionSection => 'Comandos';

  @override
  String get comment => 'Comentário';

  @override
  String get commentOnThisFile => 'Comentar este arquivo';

  @override
  String get commented => 'Comentado';

  @override
  String get commits => 'Commits';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Mostrando os últimos $loaded de $total commits';
  }

  @override
  String get prCloneProgressCloningTitle => 'Clonando repositório';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Este PR modifica $fileCount arquivos, excedendo o limite da API do GitHub. Clonando o repositório localmente…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Este PR excede o limite de arquivos da API do GitHub. Clonando o repositório localmente…';

  @override
  String get prCloneProgressFetchingTitle => 'Buscando refs';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Buscando o branch base e a ref do PR…';

  @override
  String get prCloneProgressComputingTitle => 'Calculando diff';

  @override
  String get prCloneProgressComputingSubtitle =>
      'Executando git diff localmente…';

  @override
  String get prCloneProgressErrorTitle => 'Falha ao carregar o diff';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Ocorreu um erro ao clonar ou calcular o diff.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Ainda em andamento… $elapsed decorridos';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Confiança: $percent%';
  }

  @override
  String get configuredLabel => 'Configurado.';

  @override
  String get confirmedBy => 'Confirmado por';

  @override
  String get consensus => 'Consenso';

  @override
  String get contentHint => 'O que deve ser memorizado';

  @override
  String get contentLabel => 'Conteúdo';

  @override
  String get contentMarkdown => 'Conteúdo (Markdown)';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get conversationMode => 'Modo';

  @override
  String cookieRulesCount(int count) {
    return '$count regras de cookies';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Escreva $value para confirmar.';
  }

  @override
  String get copied => 'Copiado!';

  @override
  String get copy => 'Copiar';

  @override
  String get copyAddress => 'Copiar endereço';

  @override
  String get copyBaseBranchTooltip => 'Copiar o nome do branch de destino';

  @override
  String get copyHeadBranchTooltip => 'Copiar o nome do branch de origem';

  @override
  String couldNotListDevices(String error) {
    return 'Não foi possível listar dispositivos: $error';
  }

  @override
  String get create => 'Criar';

  @override
  String get createOrSelectWorkspace =>
      'Crie ou selecione um espaço de trabalho antes de adicionar repositórios.';

  @override
  String get createPullRequest => 'Criar pull request';

  @override
  String get createdByMe => 'Criadas por mim';

  @override
  String get currentParticipants => 'Participantes atuais';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count dias',
      one: 'há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Desativar';

  @override
  String get delete => 'Excluir';

  @override
  String get deleteSpace => 'Excluir espaço';

  @override
  String deleteConfirmName(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get deleteFact => 'Excluir fato';

  @override
  String get deleteFeedBody =>
      'Isso remove o feed e todos os seus artigos em cache. Artigos favoritados deste feed também serão removidos.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get deletePolicy => 'Excluir política';

  @override
  String get deletePolicyConfirm =>
      'Excluir esta política? Esta ação não pode ser desfeita.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Eliminar \"$topic\"? Esta ação não pode ser desfeita.';
  }

  @override
  String get deleteWorkspace => 'Excluir espaço de trabalho';

  @override
  String get deny => 'Negar';

  @override
  String get detailsLabel => 'Detalhes';

  @override
  String get descriptionLabel => 'Descrição';

  @override
  String detectedBackend(String label) {
    return 'Detectado: $label';
  }

  @override
  String get detectedRunners => 'Executores detectados';

  @override
  String get detectingInputDevices => 'A detetar dispositivos de entrada…';

  @override
  String detectionFailed(String error) {
    return 'Falha na detecção: $error';
  }

  @override
  String get disabled => 'Desativado';

  @override
  String get discover => 'Descobrir';

  @override
  String get dismissed => 'Descartado';

  @override
  String get domainHint => 'ex: api-performance';

  @override
  String get domainLabel => 'Domínio';

  @override
  String get download => 'Baixar';

  @override
  String get downloadingLabel => 'Baixando';

  @override
  String downloadingModel(int pct) {
    return 'Baixando modelo… $pct%';
  }

  @override
  String get draft => 'Rascunho';

  @override
  String get draftLabel => 'Rascunho';

  @override
  String get edit => 'Editar';

  @override
  String get edited => 'editado';

  @override
  String get editMessage => 'Editar mensagem';

  @override
  String get revertToThere => 'Voltar para ali';

  @override
  String get sendAsNewMessage => 'Enviar como nova mensagem';

  @override
  String get editMessageChoiceBody =>
      'Voltar oculta as mensagens a seguir e reverte os ficheiros do agente. Pode anular isso. Enviar como nova mensagem deixa a conversa como está.';

  @override
  String get deleteMessage => 'Excluir mensagem';

  @override
  String get deleteMessageConfirm =>
      'Excluir esta mensagem? Isso não pode ser desfeito.';

  @override
  String get messageDeleted => 'Mensagem excluída';

  @override
  String get searchInConversation => 'Pesquisar na conversa';

  @override
  String get searchMessagesHint => 'Pesquisar mensagens…';

  @override
  String get noMessagesFound => 'Nenhuma mensagem encontrada';

  @override
  String get editFact => 'Editar facto';

  @override
  String get editPolicy => 'Editar política';

  @override
  String get editSuggestedCodeHint => 'Editar código sugerido...';

  @override
  String get editSuggestion => 'Editar sugestão';

  @override
  String get egArchitect => 'ex: arquiteto';

  @override
  String get egControlCenter => 'ex: control-center';

  @override
  String get egPlatform => 'ex: Platform';

  @override
  String get egSamuelAlev => 'ex: SamuelAlev';

  @override
  String get egTheVerge => 'ex: The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Falha na instalação: $error';
  }

  @override
  String get embeddingInstalled =>
      'Modelo de embedding local instalado. Busca híbrida habilitada.';

  @override
  String get embeddingModel => 'Modelo de embedding (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Não instalado. A busca volta a ser apenas por palavras-chave até ser habilitado.';

  @override
  String get embeddingRedownloadBody =>
      'Os arquivos do modelo existente serão excluídos e baixados novamente. A busca semântica ficará indisponível até o download ser concluído.';

  @override
  String get embeddingRemoveBody =>
      'A busca semântica será desabilitada até você reinstalá-la. Você pode instalá-la novamente a qualquer momento.';

  @override
  String get speakerDiarization => 'Diarização de falantes';

  @override
  String get diarizationModel => 'Modelo de diarização';

  @override
  String get diarizationInstalled =>
      'Instalado — nomeia cada falante nas transcrições de reuniões';

  @override
  String get diarizationNotInstalled =>
      'Não instalado — os falantes das reuniões não serão separados';

  @override
  String diarizationInstallFailed(String error) {
    return 'Falha na instalação: $error';
  }

  @override
  String get redownloadDiarizationModel =>
      'Baixar novamente o modelo de diarização';

  @override
  String get diarizationRedownloadBody =>
      'Isso remove os modelos de diarização atuais e os baixa novamente.';

  @override
  String get removeDiarizationModel => 'Remover o modelo de diarização';

  @override
  String get diarizationRemoveBody =>
      'Isso exclui os modelos de diarização no dispositivo. As transcrições de reuniões já produzidas não são afetadas.';

  @override
  String get enableNotifications => 'Ativar notificações';

  @override
  String get enableSandboxing => 'Ativar sandboxing';

  @override
  String get enabled => 'Ativado';

  @override
  String errorWithDetail(String error) {
    return 'Erro: $error';
  }

  @override
  String get expand => 'Expandir';

  @override
  String extractingModel(int pct) {
    return 'Extraindo modelo… $pct%';
  }

  @override
  String get fact => 'Fato';

  @override
  String factCount(int count) {
    return '$count facto';
  }

  @override
  String factCountPlural(int count) {
    return '$count factos';
  }

  @override
  String get facts => 'Fatos';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount factos · $policyCount políticas';
  }

  @override
  String get failed => 'Falhou';

  @override
  String get failedToLoad => 'Falha ao carregar';

  @override
  String failedToLoadFeeds(String error) {
    return 'Falha ao carregar feeds: $error';
  }

  @override
  String get failedToLoadGifs => 'Falha ao carregar GIFs';

  @override
  String failedToLoadLogs(String error) {
    return 'Falha ao carregar registros: $error';
  }

  @override
  String get failedToLoadRepos => 'Falha ao carregar repositórios';

  @override
  String get failedToLoadWorkspaces => 'Falha ao carregar espaços de trabalho';

  @override
  String failedToStartAiReview(String error) {
    return 'Falha ao iniciar revisão IA: $error';
  }

  @override
  String get failedToStartMicTest => 'Falha ao iniciar o teste do microfone.';

  @override
  String failedToSubmitReview(String error) {
    return 'Falha ao enviar revisão: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Falha ao enviar $name: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Falhou: $error';
  }

  @override
  String get failure => 'Falha';

  @override
  String get feedAlreadyExists => 'Já existe um feed com esta URL.';

  @override
  String get feedUrlExample => 'ex: https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'URL do feed';

  @override
  String feedsCount(int count) {
    return 'Feeds ($count)';
  }

  @override
  String get filesChanged => 'Arquivos alterados';

  @override
  String filesCount(int count) {
    return '$count ficheiro(s)';
  }

  @override
  String get filesMentionSection => 'Arquivos';

  @override
  String get filterFilesHint => 'Filtrar ficheiros...';

  @override
  String get filterLists => 'Listas de filtros';

  @override
  String get filterSkillsPlaceholder => 'Filtrar habilidades…';

  @override
  String get finish => 'Concluir';

  @override
  String get fix => 'Corrigir';

  @override
  String get forward => 'Avançar';

  @override
  String get general => 'Geral';

  @override
  String get githubLink => 'Link do GitHub';

  @override
  String get claudeStatusFetchFailed =>
      'Não foi possível contactar status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Abrir status.claude.com';

  @override
  String get githubStatusFetchFailed =>
      'Não foi possível contactar githubstatus.com';

  @override
  String get githubDegradedTitle => 'O GitHub está relatando problemas';

  @override
  String githubDegradedStatusLine(String status) {
    return 'Status do GitHub: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'Status do GitHub: $status. Os dados das pull requests podem estar desatualizados ou incompletos até a recuperação.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Abrir githubstatus.com';

  @override
  String get githubStatusRefresh => 'Atualizar';

  @override
  String githubStatusUpdated(String time) {
    return 'Atualizado $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'Não foi possível contactar status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Abrir status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed =>
      'Não foi possível contactar status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Abrir status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Manutenção';

  @override
  String get serviceStatusMajorIssues => 'Problemas graves';

  @override
  String get serviceStatusMinorIssues => 'Problemas menores';

  @override
  String get serviceStatusOperational => 'Operacional';

  @override
  String get serviceStatusOutage => 'Interrupção';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Estado dos serviços';

  @override
  String get serviceStatusUnknown => 'Desconhecido';

  @override
  String lastChecked(String time) {
    return 'Verificado $time';
  }

  @override
  String get lastCheckedRecently => 'Verificado recentemente';

  @override
  String get giveYourWorkAHome => 'Dê um lar ao seu trabalho.';

  @override
  String get goBack => 'Voltar';

  @override
  String get goForward => 'Avançar';

  @override
  String get googleFonts => 'Google Fonts';

  @override
  String get high => 'Alto';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count horas',
      one: 'há 1 hora',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'agora';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count min';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count h';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count d';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count mês';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count a';
  }

  @override
  String get images => 'Imagens';

  @override
  String get inactive => 'Inativo';

  @override
  String get install => 'Instalar';

  @override
  String installedVersion(String version) {
    return 'Instalado $version';
  }

  @override
  String get invite => 'Convidar';

  @override
  String get isolateAgentExecution => 'Isolar a execução de agentes.';

  @override
  String get justNow => 'agora mesmo';

  @override
  String get keepSandboxing => 'Manter sandboxing';

  @override
  String get keybindingAddRepository => 'Adicionar repositório';

  @override
  String get keybindingCommandPalette => 'Palete de comandos';

  @override
  String get keybindingFocusSearch => 'Focar na busca';

  @override
  String get keybindingNewWorkspace => 'Novo espaço de trabalho';

  @override
  String get keybindingNextArticle => 'Artigo seguinte';

  @override
  String get keybindingNextSpace => 'Espaço seguinte';

  @override
  String get keybindingNextWorkspace => 'Espaço de trabalho seguinte';

  @override
  String get keybindingOpenArticle => 'Abrir artigo';

  @override
  String get keybindingOpenPr => 'Abrir PR';

  @override
  String get keybindingOpenSettings => 'Abrir definições';

  @override
  String get keybindingOpenWorkspace => 'Abrir espaço de trabalho';

  @override
  String get keybindingPreviousArticle => 'Artigo anterior';

  @override
  String get keybindingPreviousSpace => 'Espaço anterior';

  @override
  String get keybindingPreviousWorkspace => 'Espaço de trabalho anterior';

  @override
  String get keybindingRefresh => 'Atualizar';

  @override
  String get keybindingSendMessage => 'Enviar mensagem';

  @override
  String get keybindingToggleBookmark => 'Alternar marcador';

  @override
  String get keybindingToggleTheme => 'Alternar tema';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'Alternar seletor de espaço';

  @override
  String get keybindingWorkspace1 => 'Workspace1';

  @override
  String get keybindingWorkspace2 => 'Workspace2';

  @override
  String get keybindingWorkspace3 => 'Workspace3';

  @override
  String get keybindingWorkspace4 => 'Workspace4';

  @override
  String get keybindingWorkspace5 => 'Workspace5';

  @override
  String get keybindingWorkspace6 => 'Workspace6';

  @override
  String get keybindingWorkspace7 => 'Workspace7';

  @override
  String get keybindingWorkspace8 => 'Workspace8';

  @override
  String get keybindingWorkspace9 => 'Workspace9';

  @override
  String get killRunning => 'Encerrar em execução';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get leaveACommentEllipsis => 'Deixe um comentário...';

  @override
  String get legendLabel => 'Legenda';

  @override
  String get lessLabel => 'Menos';

  @override
  String get letsPluginTools => 'Vamos conectar suas ferramentas.';

  @override
  String get level => 'Nível';

  @override
  String get loadingModels => 'Carregando modelos…';

  @override
  String get logLevel => 'Nível de log';

  @override
  String get logs => 'Registros';

  @override
  String get low => 'Baixo';

  @override
  String get maintenance => 'Manutenção';

  @override
  String get manageParticipants => 'Gerenciar participantes';

  @override
  String get manageWorkspaces => 'Gerenciar espaços de trabalho';

  @override
  String get reorderWorkspace => 'Reordenar espaço de trabalho';

  @override
  String get matchOsAppearance =>
      'Adaptar a aparência ao sistema operacional ou escolher um modo fixo.';

  @override
  String get mcpNotAvailableOnServer =>
      'O controle do servidor MCP não está disponível no servidor conectado.';

  @override
  String get modelManagedOnServer =>
      'Este modelo é executado no host do servidor e é gerenciado lá.';

  @override
  String get mcpServer => 'Servidor MCP';

  @override
  String get medium => 'Médio';

  @override
  String get memoryDataHint =>
      'Factos e políticas aparecerão aqui à medida que os agentes trabalham.';

  @override
  String get merge => 'Merge';

  @override
  String get merged => 'Mesclado';

  @override
  String get messagePlaceholder =>
      'Mensagem… (@ para mencionar, / para comandos)';

  @override
  String get runSettingsDialogTitle => 'Modelo e esforço';

  @override
  String get runSettingsSearchHint => 'Pesquisar modelos';

  @override
  String get runSettingsUseDefault => 'Usar padrão do espaço de trabalho';

  @override
  String get runSettingsNoDefault =>
      'Nenhum padrão do espaço de trabalho está definido';

  @override
  String get runSettingsNoModels =>
      'Não há modelos disponíveis. Conecte um provedor em Configurações.';

  @override
  String get runSettingsEffort => 'Esforço';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Esforço para $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Escolher um modelo';

  @override
  String get composerProviderSignInChip => 'Entre em um fornecedor';

  @override
  String get composerProviderMissingChip => 'Nenhum modelo disponível';

  @override
  String get composerProviderNoticeOwner =>
      'Nenhum modelo pode ser executado neste espaço de trabalho ainda. Entre em um fornecedor de modelos para conversar com um agente.';

  @override
  String get composerProviderNoticeMember =>
      'Nenhum modelo pode ser executado neste espaço de trabalho ainda. Peça ao proprietário do servidor para entrar em um fornecedor de modelos, para que você possa conversar com um agente.';

  @override
  String get composerProviderNoticeAction => 'Abrir fornecedores';

  @override
  String get composerProviderSendBlocked =>
      'Nenhum modelo pode ser executado neste espaço de trabalho';

  @override
  String get composerModelsUnknownNotice =>
      'Não foi possível ler a lista de modelos que este espaço de trabalho pode executar. Você ainda pode enviar uma mensagem.';

  @override
  String get composerProviderCheckAgain => 'Verificar novamente';

  @override
  String get runSettingsModelsUnreadable =>
      'Não foi possível ler os fornecedores de modelos agora, então nenhum modelo pode ser listado. Tente novamente.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Não foi possível ler os modelos de $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modelo: $model. Alterar modelo e esforço';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Modelo: $model, esforço: $effort. Alterar modelo e esforço';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (padrão do espaço de trabalho)';
  }

  @override
  String get refusalConversationArchived =>
      'Esta conversa está arquivada. Desarquive-a para iniciar o agente novamente.';

  @override
  String get refusalSpaceArchived =>
      'Este espaço está arquivado. Restaure-o para iniciar os agentes novamente.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Este modelo agora é o padrão do espaço de trabalho. Altere-o em Configurações → Espaço de trabalho → Modelos.';

  @override
  String get childStateHeld => 'Retido';

  @override
  String get childStateWaiting => 'Aguardando';

  @override
  String get runSettingsMissing =>
      'Escolha primeiro um modelo para esta conversa';

  @override
  String get refusalAgentDepthExceeded =>
      'Uma conversa filha neste nível de profundidade não pode iniciar outra.';

  @override
  String get refusalAgentRosterFull =>
      'Esta conversa já tem o máximo de conversas filhas abertas. Feche uma primeiro.';

  @override
  String get refusalAgentMessageTooLong =>
      'Essa mensagem é longa demais para enviar a um agente.';

  @override
  String get refusalAgentRateLimited =>
      'Muitas mensagens para esse agente ao mesmo tempo. Aguarde um momento e tente de novo.';

  @override
  String get refusalAgentReplyCycle =>
      'Esses agentes já estão esperando um pelo outro.';

  @override
  String get refusalAgentBadReply =>
      'Essa resposta não corresponde a uma pergunta em aberto.';

  @override
  String get refusalAgentQuestionAnswered => 'Essa pergunta já tem resposta.';

  @override
  String get refusalAgentTitleTaken =>
      'Outra conversa filha aqui já tem esse título.';

  @override
  String get refusalAgentTitleInvalid =>
      'O título de uma conversa filha deve ter de 1 a 80 caracteres e não pode ser \"parent\", \"all\" nem \"you\".';

  @override
  String get refusalAgentUnknownTitle =>
      'Nenhuma conversa filha aqui tem esse título.';

  @override
  String get refusalAgentChildClosed =>
      'Essa conversa filha está fechada e não recebe mais mensagens.';

  @override
  String get refusalConversationNotChild =>
      'Só uma conversa filha pode ser parada ou fechada desta forma.';

  @override
  String get refusalConversationChildMode =>
      'O modo de uma conversa filha não pode ser alterado.';

  @override
  String get refusalConversationChildTarget =>
      'Uma conversa filha não pode ser usada aqui. Escolha a conversa a que ela pertence.';

  @override
  String get refusalConversationChildArchive =>
      'Uma conversa filha é arquivada junto com a conversa a que pertence. Feche-a em vez disso.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Este plano já foi aprovado, rejeitado ou substituído.';

  @override
  String get refusalPipelineRunNotYours =>
      'Só a pessoa em nome de quem esta execução atua pode alterá-la.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'O novo limite deve estar acima do limite atual e do valor já gasto, e no máximo $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Alguém aumentou o limite primeiro. Confira o novo limite e tente novamente.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'O servidor mantém esta configuração; ela não pode ser alterada aqui.';

  @override
  String get refusalAgentTurnCeiling =>
      'Esta conversa e suas conversas filhas já enviaram tantas mensagens quanto um turno permite. Tente novamente depois que o próximo turno da conversa principal começar.';

  @override
  String get refusalAgentBusBusy =>
      'Esta conversa e suas conversas filhas estão ocupadas. Tente novamente em instantes.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Este espaço de trabalho não pode mais executar esse modelo. Escolha outro modelo e tente novamente.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'O modelo padrão do espaço de trabalho não pode ser executado neste servidor. Escolha um modelo para esta conversa ou altere o padrão em Configurações → Espaço de trabalho → Modelos.';

  @override
  String get refusalModelOverrideInvalid =>
      'Este servidor não conhece esse modelo. Escolha um modelo da lista.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Este orçamento não é válido. Confira o limite mensal e o limite de alerta.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Este espaço de trabalho não pode executar esse modelo de verificação. Escolha outro verificador.';

  @override
  String get refusalConversationChildFork =>
      'Uma conversa filha não pode ser bifurcada. Bifurque a conversa principal.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Só a pessoa para quem este agente trabalha ou um administrador do espaço de trabalho pode responder a esta solicitação.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Este tipo de ação sempre pergunta. Uma regra não pode permiti-la.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap é o limite mais alto que uma execução pode ter.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Este ticket já foi iniciado com IA.';

  @override
  String get refusalTicketClosed =>
      'Um ticket fechado não pode ser iniciado com IA.';

  @override
  String get refusalTicketSpaceMissing =>
      'Este ticket não tem um espaço para iniciar uma conversa.';

  @override
  String get navConversations => 'Espaços';

  @override
  String get microphonePermissionDenied => 'Permissão do microfone negada.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count minutos',
      one: 'há 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Modelo';

  @override
  String get modified => 'Modificado';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count meses',
      one: 'há 1 mês',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Mais';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Nome';

  @override
  String get nameAndUrlRequired => 'Nome e URL são obrigatórios';

  @override
  String get nameLabel => 'Nome';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Sandbox nativo disponível em $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Instalação necessária para sandbox nativo';

  @override
  String get navObservability => 'Observabilidade';

  @override
  String get navSettings => 'Configurações';

  @override
  String get exitSettings => 'Sair das configurações';

  @override
  String networkBlockCount(int count) {
    return '$count bloqueios de rede';
  }

  @override
  String get neutral => 'Neutro';

  @override
  String get newCommitsPushed =>
      'Novos commits foram enviados — clique para recarregar o diff';

  @override
  String get newsfeed => 'Notícias';

  @override
  String get newsfeedLabel => 'Notícias';

  @override
  String get newsfeedSettingsDescription =>
      'Gerencie seus feeds inscritos e preferências do leitor.';

  @override
  String get newsfeedSettingsTitle => 'Configurações de notícias';

  @override
  String get nextMatch => 'Próxima correspondência (↵)';

  @override
  String get noActiveWorkspace =>
      'Nenhum espaço de trabalho ou repositório ativo selecionado.';

  @override
  String get noActiveWorkspaceCreate => 'Nenhum espaço de trabalho ativo';

  @override
  String get noActiveWorkspaceGithub =>
      'Nenhum espaço de trabalho ativo com um repositório do GitHub.';

  @override
  String get noArticlesYet => 'Ainda não há artigos';

  @override
  String get noArticlesYetBody => 'Os artigos dos seus feeds aparecerão aqui.';

  @override
  String get noExecutionLogsYet => 'Ainda não há registos de execução';

  @override
  String get noFacts => 'Ainda não há factos';

  @override
  String get noFeedsYet => 'Ainda não há feeds';

  @override
  String get noFileAnchor =>
      'Nenhuma âncora de arquivo — não é possível postar comentário inline.';

  @override
  String get noFileChangesInScope =>
      'Não há alterações de ficheiros neste âmbito';

  @override
  String get noGifsFound => 'Nenhum GIF encontrado';

  @override
  String get noInputDevicesDetected =>
      'Nenhum dispositivo de entrada detetado — a utilizar a predefinição do sistema.';

  @override
  String get noMatchingFiles => 'Nenhum ficheiro correspondente';

  @override
  String get noMatchingGoogleFonts => 'Nenhuma Google Fonts correspondente.';

  @override
  String get noMemoryData => 'Ainda não há dados de memória';

  @override
  String get noMessagesYet => 'Nenhuma mensagem ainda';

  @override
  String get noOpenPullRequests => 'Nenhum pull request aberto';

  @override
  String get noPolicies => 'Ainda não há políticas';

  @override
  String get noReposInWorkspaceYet =>
      'Ainda não há repositórios neste espaço de trabalho';

  @override
  String get noRunnersDetected =>
      'Nenhum executor detectado ainda. Atualize para escanear novamente.';

  @override
  String get noSavedArticles => 'Ainda não há artigos guardados';

  @override
  String get noSavedArticlesBody => 'Os artigos que guardar aparecerão aqui.';

  @override
  String get noSystemFonts => 'Nenhuma fonte do sistema detectada.';

  @override
  String get noWorkingMemory => 'Ainda não há notas de memória de trabalho.';

  @override
  String get notAvailable => 'Indisponível';

  @override
  String get notConfiguredLabel => 'Não configurado.';

  @override
  String get notFoundLabel => 'Não encontrado';

  @override
  String get notes => 'Notas';

  @override
  String get notificationAgentFinished => 'Agente finalizado';

  @override
  String get notificationPrMentioned => 'Mencionado em um pull request';

  @override
  String get notificationNewMessages => 'Novas mensagens';

  @override
  String get notificationPrMerged => 'PR mesclada';

  @override
  String get notificationPrPublished => 'PR publicada';

  @override
  String get notificationReviewRequested => 'Revisão solicitada';

  @override
  String get notifications => 'Notificações';

  @override
  String get notifyAgentRunCompleted =>
      'Notificar quando um agente concluir uma execução.';

  @override
  String get notifyPrMentioned =>
      'Notificar quando você for mencionado em um pull request.';

  @override
  String get notifyNewMessages =>
      'Notificar quando você for mencionado em um espaço.';

  @override
  String get notifyPrMerged =>
      'Notificar quando uma pull request for mesclada.';

  @override
  String get notifyPrPublished =>
      'Notificar quando um agente publicar uma pull request.';

  @override
  String get notifyReviewRequested =>
      'Notificar quando sua revisão for solicitada em um pull request.';

  @override
  String get notificationReviewStale => 'Revisão desatualizada';

  @override
  String get notifyReviewStale =>
      'Quando chegam novos commits a um pull request já revisto';

  @override
  String get notificationPrMergeReadiness => 'Pronto para mesclar';

  @override
  String get notifyPrMergeReadiness =>
      'Notificar quando uma pull request sua ficar pronta para mesclar, ou deixar de estar.';

  @override
  String get notificationPrReviewDecision => 'Decisões de revisão';

  @override
  String get notifyPrReviewDecision =>
      'Notificar quando alguém aprovar, pedir alterações ou uma aprovação for descartada.';

  @override
  String get notificationPrChecksStatus => 'Verificações';

  @override
  String get notifyPrChecksStatus =>
      'Notificar quando a CI falhar numa pull request sua, e quando voltar a passar.';

  @override
  String get notificationPrThreadActivity => 'Tópicos de revisão';

  @override
  String get notifyPrThreadActivity =>
      'Notificar quando alguém responder ou resolver um tópico em que participa.';

  @override
  String get notificationPrReminder => 'Lembretes de pull request';

  @override
  String get notifyPrReminder =>
      'Notificar quando um lembrete que você definiu em um pull request chegar ao horário.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Lembrete: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Pronto para mesclar';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle cumpre todos os requisitos.';
  }

  @override
  String get notificationPrMergeBlocked => 'Já não é possível mesclar';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle tem conflitos com o ramo base.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle está atrás do ramo base.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle aguarda uma revisão obrigatória.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Alguém pediu alterações em $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'As verificações falham em $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle já não pode ser mesclada.';
  }

  @override
  String get notificationPrApproved => 'Pull request aprovada';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login aprovou $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle foi aprovada';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam $count revisores responder',
      one: 'falta 1 revisor responder',
      zero: 'não falta nenhum revisor',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Alterações pedidas';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login pediu alterações em $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Foram pedidas alterações em $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Aprovação descartada';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle precisa de revisão outra vez.';
  }

  @override
  String get notificationPrChecksFailed => 'Verificações falharam';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName falhou em $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'As verificações falham em $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Verificações a passar';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle está verde outra vez.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login mencionou-o em $location';
  }

  @override
  String get notificationPrThreadReplied => 'Nova resposta';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login respondeu em $location';
  }

  @override
  String get notificationPrThreadResolved => 'Tópico resolvido';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'O seu tópico em $location foi resolvido.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'O seu tópico em $location no pull request $pullRequest foi resolvido.';
  }

  @override
  String get notificationGroupAgents => 'Agentes';

  @override
  String get notificationGroupPullRequests => 'Pull requests';

  @override
  String get notificationGroupMessages => 'Mensagens';

  @override
  String get notificationGroupTickets => 'Tickets';

  @override
  String get notificationGroupCalendar => 'Calendário';

  @override
  String get notificationGroupMachines => 'Máquinas';

  @override
  String get notificationSectionSound => 'Som';

  @override
  String get notificationSectionSchedule => 'Programação';

  @override
  String get notificationSectionEvents => 'Eventos';

  @override
  String get notificationsMutedRepos => 'Repositórios silenciados';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositórios silenciados',
      one: '1 repositório silenciado',
      zero: 'Nenhum repositório silenciado',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Silenciar este repositório';

  @override
  String get onboardingLinuxDescription =>
      'O Control Center pode utilizar containers Linux para isolar a execução de agentes.';

  @override
  String get onboardingMacosDescription =>
      'O Control Center utiliza sandbox nativo no macOS para isolar a execução de agentes.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox não está disponível nesta plataforma. A execução de agentes será sem isolamento.';

  @override
  String get openArticlesInApp => 'Abrir artigos no app';

  @override
  String get openInBrowser => 'Abrir no navegador';

  @override
  String get openedInYourBrowser => 'Aberto no seu navegador.';

  @override
  String get openLabel => 'Abrir';

  @override
  String get openOnGithub => 'Abrir no GitHub';

  @override
  String get openStatus => 'Aberto';

  @override
  String get otherLabel => 'Outro';

  @override
  String get ownerOrganization => 'Proprietário / Organização';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Passou';

  @override
  String get pasteValueHere => 'Cole o valor aqui';

  @override
  String get policies => 'Políticas';

  @override
  String get policiesHint =>
      'As políticas aparecerão aqui quando os agentes promoverem factos.';

  @override
  String get policy => 'Política';

  @override
  String get popular => 'Populares';

  @override
  String get port => 'Porta';

  @override
  String get postingEllipsis => 'A publicar...';

  @override
  String get prCommits => 'Commits';

  @override
  String get prMergedBody => 'Uma pull request foi mesclada';

  @override
  String get prMoreActions => 'More actions';

  @override
  String get prMenuOpenIn => 'Abrir em';

  @override
  String get prMenuCopyPrompt => 'Como prompt';

  @override
  String get prMenuCopyNumber => 'Número do pull request';

  @override
  String get prMenuCopyAppLink => 'Link do aplicativo';

  @override
  String get prMenuCopyTitleLink => 'Título como link Markdown';

  @override
  String get prMenuCopyBranch => 'Nome do branch';

  @override
  String get prMenuCopyCheckout => 'Comando de checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'URL do $forge';
  }

  @override
  String get prMenuRemindMe => 'Lembrar-me';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Experimente: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Daqui a uma hora';

  @override
  String get prReminderInThreeHours => 'Daqui a 3 horas';

  @override
  String get prReminderTomorrow => 'Amanhã';

  @override
  String get prReminderNextWeek => 'Próxima semana';

  @override
  String get prReminderNextMonth => 'Daqui a um mês';

  @override
  String prReminderAt(String time) {
    return 'Lembrar-me $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Digite um horário como $clock ou $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 dias';

  @override
  String get prReminderExampleWeeks => 'em 5 semanas';

  @override
  String get prReminderInputRelativeMarkers => 'em|daqui a|dentro de';

  @override
  String get prReminderInputMinutes => 'm|min|mins|minuto|minutos';

  @override
  String get prReminderInputHours => 'h|hr|hrs|hora|horas';

  @override
  String get prReminderInputDays => 'd|dia|dias';

  @override
  String get prReminderInputWeeks => 'sem|semana|semanas';

  @override
  String get prReminderInputMonths => 'mês|mes|meses';

  @override
  String get prReminderInputOne => 'um|uma';

  @override
  String get prReminderInputToday => 'hoje';

  @override
  String get prReminderInputTomorrow => 'amanhã|amanha';

  @override
  String get prReminderInputNextWeek =>
      'próxima semana|proxima semana|semana que vem|na próxima semana|na proxima semana';

  @override
  String get prReminderInputWeekdayLeadIns =>
      'próxima|proxima|próximo|proximo|na|no';

  @override
  String get prReminderInputAt => 'às|as|à|a';

  @override
  String get prReminderInputClockMarkers => 'h|horas';

  @override
  String get prReminderInputNoon => 'meio-dia|meio dia|meiodia';

  @override
  String get prReminderInputMidnight => 'meia-noite|meia noite';

  @override
  String get prReminderInputMorning =>
      'manhã|manha|de manhã|de manha|pela manhã|pela manha';

  @override
  String get prReminderInputAfternoon => 'tarde|da tarde|à tarde|a tarde';

  @override
  String get prReminderInputEvening =>
      'noite|à noite|a noite|esta noite|hoje à noite|hoje a noite';

  @override
  String prReminderSetFor(String time) {
    return 'Lembrete definido para $time';
  }

  @override
  String get prReminderCancel => 'Cancelar lembrete';

  @override
  String get prReminderCancelled => 'Lembrete cancelado';

  @override
  String prReminderFailed(String error) {
    return 'Não foi possível salvar o lembrete: $error';
  }

  @override
  String get prTitle => 'Título da PR';

  @override
  String get reviewCommentHint =>
      'Basta clicar em aprovar ou, se estiver com vontade, adicione um comentário ou uma reação…';

  @override
  String get nothingToPreview => 'Nada para pré-visualizar';

  @override
  String get previousMatch => 'Correspondência anterior (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Revisões prioritárias e visão geral do repositório.';

  @override
  String get prsCreated => 'PRs criadas';

  @override
  String get prsMerged => 'PRs mescladas';

  @override
  String get publishToGithub => 'Publicar no GitHub';

  @override
  String get published => 'Publicada';

  @override
  String get pullRequestApproved => 'Pull request aprovada';

  @override
  String get pullRequests => 'Pull requests';

  @override
  String get questionLabel => 'Pergunta';

  @override
  String get queued => 'Na fila';

  @override
  String get react => 'Reagir';

  @override
  String get readerPreferences => 'Preferências do leitor';

  @override
  String get reasoningEffort => 'Esforço de raciocínio';

  @override
  String get recommendLabel => 'Recomendação';

  @override
  String recordingFromDevice(String device) {
    return 'A gravar de $device.';
  }

  @override
  String get redownload => 'Baixar novamente';

  @override
  String get redownloadEmbeddingModel =>
      'Baixar novamente o modelo de embedding?';

  @override
  String get redownloadVoiceModel => 'Baixar novamente o modelo de voz?';

  @override
  String get refinePlan => 'Refinar plano';

  @override
  String get refresh => 'Atualizar';

  @override
  String get refreshAll => 'Atualizar tudo';

  @override
  String get refreshAllFeeds => 'Atualizar todos os feeds';

  @override
  String get reject => 'Rejeitar';

  @override
  String get rejected => 'Rejeitado';

  @override
  String get reload => 'Recarregar';

  @override
  String get remove => 'Remover';

  @override
  String get removeBookmark => 'Remover favorito';

  @override
  String get removeEmbeddingModel => 'Remover o modelo de embedding?';

  @override
  String get removeLogo => 'Remover logo';

  @override
  String get removeRepoFromWorkspace =>
      'Remover repositório do espaço de trabalho?';

  @override
  String get removeVoiceModel => 'Remover o modelo de voz?';

  @override
  String get removed => 'Removido';

  @override
  String get renamed => 'Renomeado';

  @override
  String get reopen => 'Reabrir';

  @override
  String get resolve => 'Resolver';

  @override
  String get replyEllipsis => 'Responder…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name será removido deste espaço de trabalho. Os arquivos locais no disco não são afetados.';
  }

  @override
  String get repoNoAccessBadge => 'Sem acesso';

  @override
  String reposCount(int count) {
    return 'Repositórios ($count)';
  }

  @override
  String get reposDescription =>
      'Os checkouts locais que este espaço de trabalho utiliza.';

  @override
  String get repositories => 'Repositórios';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositórios',
      one: '1 repositório',
    );
    return 'Não foi possível adicionar $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositórios adicionados',
      one: 'Repositório adicionado',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Configurações de repositórios';

  @override
  String get repositoryName => 'Nome do repositório';

  @override
  String get requestChanges => 'Solicitar alterações';

  @override
  String get requested => 'Solicitado';

  @override
  String get requestedChanges => 'Alterações solicitadas';

  @override
  String get requirements => 'Requisitos';

  @override
  String get reset => 'Redefinir';

  @override
  String get resolved => 'Resolvido';

  @override
  String get enclosedTerminalTitle => 'Terminal isolado';

  @override
  String get enclosedTerminalStart => 'Abrir o shell';

  @override
  String get enclosedTerminalStartHint =>
      'Este shell é executado na VM descartável desta conversa. Ela inicia quando você o abre, não quando o aplicativo abre.';

  @override
  String get terminalStreamReconnecting =>
      'transmissão interrompida — a reconectar…';

  @override
  String get terminalStreamError => 'erro de transmissão:';

  @override
  String get terminalShellExited => 'shell terminada';

  @override
  String get restartShell => 'Reiniciar shell';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get review => 'Revisão';

  @override
  String get reviewedByMe => 'Revisadas por mim';

  @override
  String get reviewers => 'Revisores';

  @override
  String get roleLabel => 'Função';

  @override
  String get ruleHint => 'A regra da política (markdown suportado)';

  @override
  String get ruleLabel => 'Regra';

  @override
  String get running => 'Em execução';

  @override
  String get runningLabel => 'em execução';

  @override
  String get runs => 'Execuções';

  @override
  String get sandboxBackendNativeLabel => 'Native sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'VM isolada';

  @override
  String get sandboxBackendNoneLabel => 'No isolation';

  @override
  String get sandboxLinuxInstall =>
      'O sandbox nativo no Linux/WSL2 utiliza bubblewrap. Instale com:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'O sandbox nativo está integrado no macOS — utiliza Apple Seatbelt (`sandbox-exec`). Não requer instalação.';

  @override
  String get sandboxUnsupported =>
      'O sandbox nativo ainda não é suportado nesta plataforma. Reverte para \"Sem isolamento\".';

  @override
  String get sandboxingDisabledDescription =>
      'Os agentes executam diretamente no anfitrião com ambiente completo — não recomendado.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Todas as invocações de agentes são encaminhadas através de $backend.';
  }

  @override
  String get save => 'Salvar';

  @override
  String get saveChanges => 'Guardar alterações';

  @override
  String get adapterArguments => 'Argumentos adicionais';

  @override
  String get adapterArgumentsHint => 'Flags CLI adicionais (ex. --yolo)';

  @override
  String get addVariable => 'Adicionar variável';

  @override
  String get environmentVariables => 'Variáveis de ambiente';

  @override
  String get environmentVariablesDescription =>
      'Variáveis de ambiente personalizadas passadas para este adaptador (ex. chaves de API). Armazenadas no chaveiro.';

  @override
  String get variableKey => 'Chave';

  @override
  String get variableValue => 'Valor';

  @override
  String get savingEllipsis => 'Salvando…';

  @override
  String get scopeDiffToCommits =>
      'Filtrar diff por commits — Shift-clique para intervalo';

  @override
  String get noPrsMatchSearch => 'Nenhum pull request correspondente';

  @override
  String get searchFactsHint => 'Procurar factos...';

  @override
  String get searchFonts => 'Pesquisar fontes…';

  @override
  String get searchGifs => 'Procurar GIFs';

  @override
  String get searchGifsHint => 'Pesquisar no KLIPY';

  @override
  String get searchInDiffHint => 'Procurar no diff...';

  @override
  String get searchPlaceholder => 'Procurar...';

  @override
  String get searching => 'A procurar...';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count segundos',
      one: 'há 1 segundo',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Selecionar uma conversa';

  @override
  String get selectLabel => 'Selecionar';

  @override
  String get semanticSearch => 'Busca semântica';

  @override
  String get send => 'Enviar';

  @override
  String get sendFirstMessage => 'Enviar a primeira mensagem';

  @override
  String get sendMessage => 'Enviar mensagem';

  @override
  String setGithubLinkDescription(String name) {
    return 'Defina o proprietário do GitHub e o nome do repositório para $name. Isto é usado para resolver referências de PR e issues como #123 em conteúdo markdown.';
  }

  @override
  String get setLabel => 'Definir';

  @override
  String get settingsLabel => 'Configurações';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageDescription => 'Escolher o idioma do aplicativo.';

  @override
  String get showNativeNotifications =>
      'Mostrar notificações do sistema para eventos.';

  @override
  String get signedIn => 'Conectado.';

  @override
  String signedInAs(String username) {
    return 'Conectado como $username.';
  }

  @override
  String get skillNameRequired => 'O nome da habilidade é obrigatório.';

  @override
  String skillSaved(String name) {
    return 'Habilidade \"$name\" salva.';
  }

  @override
  String get skillsSourcesTab => 'Fontes';

  @override
  String get skillsGroupWorkspace => 'Espaço de trabalho';

  @override
  String get skillsGroupRepositories => 'Repositórios';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Esta habilidade vem em $repo, então muda lá. Toda execução deste espaço de trabalho pode usá-la.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'As skills são instaladas de repositórios GitHub que você adicionar. Os metadados do repositório não são confiáveis — a análise antivírus é o verdadeiro sinal de segurança.';

  @override
  String get skillSourcesEmpty => 'Nenhum repositório de skills';

  @override
  String get skillSourcesEmptyHint =>
      'Adicione um repositório GitHub para navegar pelas skills dele.';

  @override
  String get skillSourceAdd => 'Adicionar repositório';

  @override
  String get skillSourceAddTitle => 'Adicionar repositório de skills';

  @override
  String get skillSourceAddHint => 'https://github.com/dono/repositorio';

  @override
  String get skillSourceInvalidUrl =>
      'Insira uma URL de repositório GitHub (https://github.com/dono/repositorio).';

  @override
  String skillSourceAdded(String repo) {
    return 'Repositório $repo adicionado.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'O repositório $repo já foi adicionado.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Repositório $repo removido.';
  }

  @override
  String get skillSourceRemove => 'Remover';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Remover $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'As skills instaladas permanecem instaladas. Apenas o catálogo do repositório é removido.';

  @override
  String get skillSourceNoSkills =>
      'Nenhuma skill encontrada neste repositório (uma skill é um diretório contendo um SKILL.md).';

  @override
  String get skillSourceRefresh => 'Atualizar';

  @override
  String get skillSourceInstalledBadge => 'Instalada';

  @override
  String get skillSourceUpdateBadge => 'Atualização disponível';

  @override
  String get skillSourceSlugTaken => 'Nome em uso';

  @override
  String skillSourceFilesCount(num count) {
    return '$count arquivos';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Esta skill não tem README.';

  @override
  String get skillSourceNoMatches => 'Nenhuma skill corresponde ao seu filtro.';

  @override
  String get skillUpdateAction => 'Atualizar';

  @override
  String get skillUninstallAction => 'Desinstalar';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Desinstalar \"$slug\"?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Skill \"$slug\" desinstalada.';
  }

  @override
  String get skillFindingLine => 'linha';

  @override
  String get skillInstallAnywayOverride =>
      'Compreendo o risco — instalar mesmo assim';

  @override
  String skillInstalled(String slug) {
    return 'Habilidade «$slug» instalada.';
  }

  @override
  String get skillPreviewCapabilities => 'Capacidades';

  @override
  String get skillPreviewFindings => 'Achados';

  @override
  String get skillPreviewGuardedActions => 'Ações protegidas';

  @override
  String get skillPreviewLlmReviewed => 'Revisado por LLM';

  @override
  String get skillPreviewNoCapabilities => 'Nenhuma capacidade declarada.';

  @override
  String get skillPreviewNoFindings => 'Nenhum achado.';

  @override
  String get skillPreviewScanning => 'Analisando habilidade…';

  @override
  String get skillPreviewVerdictLabel => 'Veredito da análise';

  @override
  String get skillPreviewVerdictPass => 'Aprovado';

  @override
  String get skillPreviewVerdictQuarantine => 'Em quarentena';

  @override
  String get skillPreviewVerdictWarn => 'Aviso';

  @override
  String get skillQuarantineWarning =>
      'Esta habilidade foi colocada em quarentena pelo analisador. Instalá-la executa código na sua máquina. Continue apenas se confiar na fonte e tiver revisado os achados.';

  @override
  String get skillNotScanned => 'Não analisado';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manual';

  @override
  String get skillOriginRuntimeLocal => 'Runtime local';

  @override
  String get skillRulesStale => 'Análise desatualizada';

  @override
  String get skillSaveAnywayOverride => 'Entendo o risco — salvar mesmo assim';

  @override
  String get skillSaveBlockedBody =>
      'O conteúdo foi bloqueado antes de qualquer gravação.';

  @override
  String get skillSaveBlockedTitle => 'Salvamento bloqueado pela análise';

  @override
  String get skillScanAction => 'Analisar';

  @override
  String get skillScanAll => 'Analisar tudo';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass aprovados · $warn avisos · $quarantine em quarentena';
  }

  @override
  String get skillStateDrifted => 'Modificado desde a instalação';

  @override
  String get skillStateUnmanaged => 'Não gerenciado';

  @override
  String get skillSeverityBlocked => 'Bloqueado';

  @override
  String get skillSeverityWarn => 'Aviso';

  @override
  String get skillsInstalledTab => 'Instaladas';

  @override
  String get skills => 'Habilidades';

  @override
  String get skipAcceptRisk => 'Pular — Eu aceito o risco';

  @override
  String get skipForNow => 'Pular por enquanto';

  @override
  String get skipSandboxing => 'Pular sandboxing';

  @override
  String get skipSandboxingDialogContent =>
      'Tem a certeza de que pretende saltar o sandboxing? Isto permite que os agentes executem código no seu sistema sem isolamento.';

  @override
  String get somethingWentWrong => 'Algo deu errado';

  @override
  String sourceCount(int count) {
    return '$count fonte';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count fontes';
  }

  @override
  String get splitDiff => 'Diff lado a lado';

  @override
  String get startLabel => 'Iniciar';

  @override
  String get startOnAppLaunch => 'Iniciar ao abrir o app';

  @override
  String get statusLabel => 'Estado';

  @override
  String get onboardingStepConnect => 'Conectar';

  @override
  String get onboardingStepWorkspace => 'Espaço de trabalho';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Voz';

  @override
  String get stop => 'Parar';

  @override
  String get stopped => 'Parado';

  @override
  String get success => 'Sucesso';

  @override
  String get successLabel => 'Sucesso';

  @override
  String get suggestion => 'Sugestão';

  @override
  String get suggestLabel => 'Sugestão';

  @override
  String get superseded => 'Substituído';

  @override
  String get systemDefault => 'Predefinição do sistema';

  @override
  String get systemFonts => 'Fontes do sistema';

  @override
  String get systemPrompt => 'Prompt do sistema';

  @override
  String get talkToControlCenter => 'Fale com o Control Center.';

  @override
  String get taskMentionSection => 'Tarefa';

  @override
  String get testLabel => 'Testar';

  @override
  String get theme => 'Tema';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get thisCannotBeUndone => 'Esta ação não pode ser desfeita.';

  @override
  String get ticketLabel => 'Ticket';

  @override
  String get titleLabel => 'Título';

  @override
  String get todayLabel => 'Hoje';

  @override
  String get topic => 'Tópico';

  @override
  String get topicHint => 'ex: Tech Stack, Design System';

  @override
  String get totalRuns => 'Execuções totais';

  @override
  String trackingParamsCount(int count) {
    return '$count parâmetros de rastreamento';
  }

  @override
  String get typeCommandOrSearch => 'Digite um comando ou pesquise…';

  @override
  String get typography => 'Tipografia';

  @override
  String get unavailable => 'Indisponível';

  @override
  String get unifiedDiff => 'Diff unificado';

  @override
  String get unknownAuthor => 'Desconhecido';

  @override
  String get updateLabel => 'Atualizar';

  @override
  String get updateToken => 'Atualizar token';

  @override
  String updatedDaysAgo(int count) {
    return 'Atualizado há ${count}d';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Atualizado há ${count}h';
  }

  @override
  String get updatedJustNow => 'Atualizado agora';

  @override
  String updatedMinutesAgo(int count) {
    return 'Atualizado há ${count}min';
  }

  @override
  String get useSandbox => 'Usar sandbox';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Deixe vazio para usar o User-Agent padrão do app. Alguns sites bloqueiam User-Agents que não são de navegador.';

  @override
  String get usingSystemDefaultMicrophone =>
      'A utilizar o microfone predefinido do sistema.';

  @override
  String get viewLabel => 'Visualizar';

  @override
  String get viewLogs => 'Ver registros';

  @override
  String voiceInstallFailed(String error) {
    return 'Falha na instalação: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Não instalado. Baixa ~200 MB uma vez; executa totalmente no dispositivo.';

  @override
  String get voiceModelNotInstalledLabel => 'Modelo de voz não instalado.';

  @override
  String get voiceRedownloadBody =>
      'Os arquivos do modelo existente serão excluídos e o arquivo de ~200 MB baixado novamente. A transcrição de voz ficará indisponível até o download ser concluído.';

  @override
  String get voiceRemoveBody =>
      'A transcrição de voz será desativada até reinstalá-la. Pode instalá-la novamente a qualquer momento.';

  @override
  String get voiceTranscription => 'Transcrição de voz';

  @override
  String get weakIsolationDescription =>
      'Isolamento fraco — apenas limite de namespace, sem limite de kernel.';

  @override
  String get whenOffServerStaysStopped =>
      'Quando desativado, o servidor permanece parado até você iniciá-lo.';

  @override
  String get speechModel => 'Modelo de fala';

  @override
  String get speechModelHint =>
      'Usado para transcrição de reuniões e o microfone do compositor.';

  @override
  String get voiceModelInstalled =>
      'Instalado. Alimenta a transcrição de reuniões e o botão de microfone do compositor.';

  @override
  String get meetingMicSilentWarning =>
      'Seu microfone pode estar mudo — os outros estão falando, mas nada chega ao seu microfone.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'A gravação e a transcrição permanecem neste computador. O resumo é escrito por um agente, portanto, se ele usar um modelo na nuvem, a sua transcrição e as suas notas são enviadas para esse fornecedor.';

  @override
  String get meetingTemplates => 'Modelos de notas de reunião';

  @override
  String get meetingTemplatesHint =>
      'Adapte o resumo da IA a um tipo de reunião. O modelo ativo aplica-se a resumos novos e reexecutados.';

  @override
  String get meetingTemplateActive => 'Modelo ativo';

  @override
  String get meetingTemplateAdd => 'Adicionar modelo';

  @override
  String get meetingTemplateNewTitle => 'Novo modelo';

  @override
  String get meetingTemplateEditTitle => 'Editar modelo';

  @override
  String get meetingTemplateNameLabel => 'Nome';

  @override
  String get meetingTemplateNameHint => 'ex. Revisão de sprint';

  @override
  String get meetingTemplateInstructionsLabel => 'Instruções';

  @override
  String get meetingTemplateInstructionsHint =>
      'Como a IA deve estruturar e enfatizar estas notas?';

  @override
  String get agentAssistant => 'Assistente';

  @override
  String get workingMemory => 'Memória de trabalho';

  @override
  String get workspaceName => 'Nome do espaço de trabalho';

  @override
  String get workspaceScopedSkills =>
      'Arquivos de habilidades com escopo do espaço de trabalho anexados aos agentes.';

  @override
  String get workspaces => 'Espaços de trabalho';

  @override
  String get conversationWorkingMemoryHint =>
      'Notas, observações e planos que as execuções desta conversa guardam entre os turnos…';

  @override
  String get writeSkillContent =>
      'Escreva o conteúdo da habilidade aqui (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count anos',
      one: 'há 1 ano',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'ontem';

  @override
  String get focusModeStart => 'Iniciar sessão de foco';

  @override
  String get focusModeConfigTitle => 'Iniciar sessão de foco';

  @override
  String get focusModeGoalLabel => 'Objetivo';

  @override
  String get focusModeGoalHint => 'Em que está a trabalhar?';

  @override
  String get focusModeDurationLabel => 'Duração';

  @override
  String get focusModeBlockNotifications => 'Bloquear notificações';

  @override
  String get focusModeStartButton => 'Iniciar';

  @override
  String get focusModeFloat => 'Minimizar para barra';

  @override
  String get dismiss => 'Dispensar';

  @override
  String get acceptAndResolve => 'Aceitar e resolver';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Parece que está a fazer muitas revisões seguidas. Descanse um pouco!';
  }

  @override
  String get notificationSound => 'Som de notificação';

  @override
  String get notificationSoundDescription =>
      'Som reproduzido quando uma notificação é mostrada.';

  @override
  String get notificationSoundNone => 'Nenhum';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Ping suave';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Sino';

  @override
  String get notificationSoundDeskBell => 'Campainha de balcão';

  @override
  String get notificationSoundMessageLanded => 'Mensagem recebida';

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
  String get notificationSoundTest => 'Testar';

  @override
  String get notificationVolume => 'Volume';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Sem PRs de @$login neste espaço de trabalho';
  }

  @override
  String get usersLabel => 'Utilizadores';

  @override
  String get mergePullRequest => 'Merge pull request';

  @override
  String get forceMergePullRequest => 'Force merge pull request';

  @override
  String get bypassAndMerge => 'Ignorar regras e mesclar';

  @override
  String get resolveConflicts => 'Resolver conflitos';

  @override
  String get reviewAgain => 'Revisar novamente';

  @override
  String get prRailActionsLabel => 'Ações do pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits serão compactados',
      one: '1 commit será compactado',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Mescla $head em $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed de $total arquivos visualizados';
  }

  @override
  String get closePullRequest => 'Close pull request';

  @override
  String get closePullRequestConfirm =>
      'Are you sure you want to close this pull request?';

  @override
  String get stackedPullRequests => 'Pull requests empilhadas';

  @override
  String partOfStack(int position, int total) {
    return 'Parte de uma pilha ($position de $total)';
  }

  @override
  String get createStack => 'Criar pilha';

  @override
  String get createStackDialogTitle => 'Criar pilha de pull requests';

  @override
  String createStackDialogBody(int count) {
    return 'Estas $count pull requests serão empilhadas, de baixo para cima:';
  }

  @override
  String get createStackInvalidSelection =>
      'Selecione pelo menos duas pull requests do mesmo repositório para criar uma pilha';

  @override
  String get createStackNotAChain =>
      'As pull requests selecionadas não formam uma cadeia: o branch base de cada uma deve ser o branch head da anterior';

  @override
  String get createStackAlreadyStacked =>
      'Uma ou mais pull requests selecionadas já estão numa pilha';

  @override
  String get stackCreated => 'Pilha criada';

  @override
  String get stackCreationFailed => 'Não foi possível criar a pilha';

  @override
  String get squashAndMerge => 'Squash and merge';

  @override
  String get createMergeCommit => 'Create a merge commit';

  @override
  String get rebaseAndMerge => 'Rebase and merge';

  @override
  String get mergeMethod => 'Método de merge';

  @override
  String get commitTitle => 'Commit title';

  @override
  String get commitDescription => 'Commit description';

  @override
  String get pullRequestMerged => 'Pull request merged';

  @override
  String get pullRequestClosed => 'Pull request closed';

  @override
  String failedToMergePr(String error) {
    return 'Failed to merge: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Failed to close: $error';
  }

  @override
  String get markReadyForReview => 'Pronta para revisão';

  @override
  String get markReadyForReviewConfirm =>
      'Esta pull request deixará de ser um rascunho. Os revisores são notificados, as verificações obrigatórias passam a condicionar o merge e qualquer automação à espera de pull requests prontas é executada.';

  @override
  String get convertToDraft => 'Converter em rascunho';

  @override
  String get convertToDraftConfirm =>
      'Este pull request voltará a ser um rascunho. As solicitações de revisão pendentes serão descartadas e ele não poderá ser mesclado até que o marques como pronto novamente.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request marcado como pronto para revisão';

  @override
  String get pullRequestConvertedToDraft =>
      'Pull request convertido em rascunho';

  @override
  String failedToMarkPrReady(String error) {
    return 'Falha ao marcar como pronto para revisão: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Falha ao converter em rascunho: $error';
  }

  @override
  String get checksFailing => 'Verificações com falha';

  @override
  String get reviewsPending => 'Some reviews are pending';

  @override
  String get mergeConflictsWithBase =>
      'Este branch tem conflitos que precisam ser resolvidos';

  @override
  String get branchOutOfDateWithBase =>
      'Este branch está desatualizado em relação ao branch base';

  @override
  String get mergeBlockedByBranchProtection =>
      'A proteção de branch bloqueia este merge';

  @override
  String get confirm => 'Confirmar';

  @override
  String get trustedSitesSectionTitle => 'Sites confiáveis';

  @override
  String get trustedSitesEmpty =>
      'Nenhum site confiável. Adicione um domínio para desativar o bloqueio nele.';

  @override
  String get addTrustedSite => 'Adicionar site confiável';

  @override
  String get removeTrustedSite => 'Remover';

  @override
  String get disableBlockingForThisSite => 'Desativar bloqueio neste site';

  @override
  String get enableBlockingForThisSite => 'Ativar bloqueio neste site';

  @override
  String get enterDomainHint => 'ex. exemplo.com';

  @override
  String get invalidDomain => 'Insira um domínio válido (ex. exemplo.com)';

  @override
  String get pageLoadTimedOut =>
      'Carregamento da página esgotado. Recarregue ou abra no navegador.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Declarative multi-step agent workflows';

  @override
  String get pipelinesRunPipeline => 'Executar pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Executar pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Escolha um pipeline e preencha as suas entradas para iniciar uma execução.';

  @override
  String get pipelineRunNoInputsBadge => 'Sem entradas';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '1 entrada',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Este pipeline não requer entradas.';

  @override
  String get pipelineRunSubmit => 'Executar pipeline';

  @override
  String get pipelineRunCouldNotStart => 'Não foi possível iniciar a execução.';

  @override
  String pipelineRunStarted(String name) {
    return '$name iniciado';
  }

  @override
  String get pipelineRunEmptyTitle => 'Nenhum pipeline pronto para executar';

  @override
  String get pipelineRunEmptyHint =>
      'Ative um pipeline e ligue a execução manual no seu editor para o iniciar aqui.';

  @override
  String get pipelineRunManagePipelines => 'Gerir pipelines';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Simultaneidade';

  @override
  String get pipelineRunSettingsMaxParallel => 'Execuções paralelas máx.';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Deixe vazio para ilimitado. As execuções extra ficam numa fila e começam assim que houver espaço.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Ilimitado';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Introduza um número inteiro igual ou superior a 1, ou deixe vazio para ilimitado.';

  @override
  String get pipelineRunSettingsCostCap => 'Limite de custo por execução';

  @override
  String get pipelineRunSettingsCostCapHint => 'Sem limite';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'Em dólares. Uma execução que o atingir fica retida até alguém aumentar o limite. Deixe vazio para não ter limite.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Insira um valor acima de zero, até $ceiling, ou deixe vazio.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Entradas';

  @override
  String get pipelineRunSettingsAddInput => 'Adicionar entrada';

  @override
  String get pipelineRunSettingsNoInputs => 'Ainda sem entradas.';

  @override
  String get pipelineInputEditTitle => 'Campo de entrada';

  @override
  String get pipelineInputKeyLabel => 'Chave';

  @override
  String get pipelineInputKeyHelp =>
      'Chave de estado onde o valor é guardado (por ex. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Rótulo';

  @override
  String get pipelineInputTypeLabel => 'Tipo';

  @override
  String get pipelineInputOptionsLabel => 'Opções (separadas por vírgulas)';

  @override
  String get pipelineInputDefaultLabel => 'Valor predefinido';

  @override
  String get pipelineInputPlaceholderLabel => 'Marcador de posição';

  @override
  String get pipelineInputHelpLabel => 'Texto de ajuda';

  @override
  String get pipelineInputRequiredLabel => 'Obrigatório';

  @override
  String get pipelineInputTypeText => 'Texto';

  @override
  String get pipelineInputTypeMultiline => 'Texto de várias linhas';

  @override
  String get pipelineInputTypeNumber => 'Número';

  @override
  String get pipelineInputTypeBoolean => 'Alternância';

  @override
  String get pipelineInputTypeSelect => 'Seleção';

  @override
  String get pipelineRunsEmpty => 'No pipeline runs yet';

  @override
  String get pipelineRunsEmptyHint =>
      'Clique em «Executar pipeline» para iniciar um.';

  @override
  String get pipelinesNoSteps => 'No steps recorded yet';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Selecione um espaço de trabalho para ver seus pipelines';

  @override
  String pipelinesLoadError(String error) {
    return 'Falha ao carregar pipelines: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Falha ao iniciar pipeline: $error';
  }

  @override
  String get pipelineStatusPending => 'Pending';

  @override
  String get pipelineStatusQueued => 'Na fila';

  @override
  String get pipelineStatusRunning => 'Running';

  @override
  String get pipelineStatusSuspended => 'Suspended';

  @override
  String get pipelineStatusCompleted => 'Completed';

  @override
  String get pipelineStatusFailed => 'Failed';

  @override
  String get pipelineStatusCancelled => 'Cancelled';

  @override
  String get pipelineStatusSkipped => 'Skipped';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed de $total etapas';
  }

  @override
  String get pipelineStepStarted => 'Iniciado';

  @override
  String get pipelineStepFinished => 'Concluído';

  @override
  String get pipelineStepDurationLabel => 'Duração';

  @override
  String get pipelineStepError => 'Erro';

  @override
  String get pipelineStepInput => 'Entrada';

  @override
  String get pipelineStepOutput => 'Saída';

  @override
  String get pipelineStepNotExecuted => 'Ainda não executado';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Falhou em $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Manual';

  @override
  String get pipelineStepSkippedReason => 'Ignorado';

  @override
  String get pipelineStepPriorAttempts => 'Tentativas anteriores';

  @override
  String get pipelineStepAttemptLabel => 'Tentativa';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Tentativa $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Interrompida';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Duração';

  @override
  String get pipelineRunQueueNext => 'Próximo';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position.º na fila';
  }

  @override
  String get pipelineRunColumnStarted => 'Iniciado';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Reexecutado $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Tentativa $number';
  }

  @override
  String get pipelineRunAttempts => 'Tentativas';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Tentativa $number de $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Última tentativa';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'primeiro início $time';
  }

  @override
  String get pipelineRunFilterAll => 'Todos';

  @override
  String get pipelineRunFilterEmpty =>
      'Nenhuma execução corresponde a este filtro';

  @override
  String get relativeJustNow => 'agora mesmo';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count min',
      one: 'há 1 min',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count horas',
      one: 'há 1 hora',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count dias',
      one: 'há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Editor de arrastar e soltar para pipelines que encadeiam execuções de agentes, verificações e aprovações.';

  @override
  String get pipelinesNew => 'Novo pipeline';

  @override
  String get pipelinesEmpty => 'Ainda não há pipelines. Crie um para começar.';

  @override
  String get pipelineBuiltInBadge => 'Integrado';

  @override
  String get pipelineDuplicate => 'Duplicar';

  @override
  String pipelineCopyName(String name) {
    return '$name (cópia)';
  }

  @override
  String get pipelineMoreActions => 'Mais ações';

  @override
  String get pipelineReadOnlyNotice =>
      'Os pipelines integrados são somente leitura. Duplique este para fazer alterações.';

  @override
  String get pipelineAlwaysOn =>
      'Sempre ativo. Outros recursos dependem deste pipeline.';

  @override
  String get pipelineTriggerLabel => 'Gatilho';

  @override
  String get pipelineDeleteConfirmTitle => 'Excluir pipeline?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Excluir o pipeline $name? Não é possível desfazer.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Arraste tipos de nós da barra lateral até o canvas e conecte-os.';

  @override
  String get unsavedChanges => 'Alterações não salvas';

  @override
  String get nodeLibraryTitle => 'Biblioteca de nós';

  @override
  String get nodeLibraryHint =>
      'Arraste qualquer item para o canvas para adicionar um nó.';

  @override
  String get editorEmptyCanvas => 'Arraste um nó da biblioteca para começar.';

  @override
  String get pipelineWhenThisHappens => 'Quando isso acontecer';

  @override
  String get pipelineDoThis => 'Fazer isso';

  @override
  String get pipelineTidyUp => 'Organizar o layout';

  @override
  String get pipelineEditorHint =>
      'Arraste os passos para organizar · arraste uma alça para conectar';

  @override
  String get pipelineRemoveConnection => 'Remover conexão';

  @override
  String get pipelineDragToConnect => 'Arraste para conectar';

  @override
  String get pipelineNewDefaultName => 'Novo pipeline';

  @override
  String get nodeCategoryTriggers => 'Gatilhos';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Adicionar um gatilho';

  @override
  String get nodeConfigTitle => 'Configuração do nó';

  @override
  String get nodeConfigLabel => 'Rótulo';

  @override
  String get nodeSectionSubPipeline => 'Sub-pipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline a executar';

  @override
  String get nodeConfigCallPipelineHint => 'Escolher um pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Este passo precisa de um pipeline para executar.';

  @override
  String get nodeConfigCallNoPipeline => 'Nenhum pipeline escolhido';

  @override
  String get nodeConfigCallInputsHelp =>
      'Com o que o pipeline começa. Escreva um valor ou um placeholder com chaves duplas para passar um valor desta execução. Um placeholder sozinho passa o valor sem alterações, por isso uma lista continua a ser lista. Estes têm prioridade sobre as chaves de entrada com o mesmo nome.';

  @override
  String get nodeConfigCallInputName => 'Nome da entrada';

  @override
  String get nodeConfigCallInputValue => 'Valor';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Agentes';

  @override
  String get pipelineAgentsNoneLinked =>
      'Nenhum nó de Agente está vinculado. Arraste da porta de um nó de Agente até a borda inferior deste nó para vincular.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Executa com: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'modelo padrão do espaço de trabalho';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Modelo padrão do espaço de trabalho';

  @override
  String get pipelineAgentModelUnsetLinked => 'Modelo dos agentes vinculados';

  @override
  String get pipelineAgentSkillsAllShort => 'todas as habilidades';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habilidades',
      one: '1 habilidade',
      zero: 'nenhuma habilidade',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Definir aqui';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Aplica-se por cima dos nós de Agente vinculados: o prompt dele vem depois do deles, o modelo dele prevalece e as habilidades dele são somadas às deles.';

  @override
  String get pipelineAgentsNotAnAgent => 'Não é um nó de Agente deste pipeline';

  @override
  String get pipelineAgentsMoveUp => 'Mover para cima';

  @override
  String get pipelineAgentsMoveDown => 'Mover para baixo';

  @override
  String get pipelineAgentsOpen => 'Mostrar nó';

  @override
  String get pipelineAgentsUnlink => 'Desvincular';

  @override
  String get pipelineAgentNodeTitle => 'Agente';

  @override
  String get pipelineAgentEyebrow => 'Agente';

  @override
  String get pipelineAgentDragToLink =>
      'Arraste para um nó para vincular este agente';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Nó de agente $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Vinculado a';

  @override
  String get pipelineAgentUsedByNone => 'Nenhum nó executa este agente ainda.';

  @override
  String get pipelineAgentName => 'Nome';

  @override
  String get pipelineAgentNameHint => 'Revisor';

  @override
  String get pipelineAgentPrompt => 'Instruções';

  @override
  String get pipelineAgentPromptHelp =>
      'Quem é o agente e como ele trabalha. Vem antes do prompt de cada nó que o executa.';

  @override
  String get pipelineAgentPromptHint =>
      'Revisa pull requests quanto a correção e segurança.';

  @override
  String get pipelineAgentModel => 'Modelo';

  @override
  String get pipelineAgentSkills => 'Habilidades';

  @override
  String get pipelineAgentSkillsAll => 'Oferecer todas as habilidades';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Inclui as habilidades adicionadas depois.';

  @override
  String get pipelineAgentSkillsSearch => 'Pesquisar habilidades';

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
      other: '$selectedString de $totalString selecionadas',
      one: '$selectedString de 1 selecionada',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Selecionar tudo';

  @override
  String get pipelineAgentSkillsSelectNone => 'Desmarcar tudo';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Espaço de trabalho';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Nenhuma habilidade do espaço de trabalho instalada.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Não está mais disponível';

  @override
  String get pipelineIssueAgentMissing =>
      'Este nó executa um agente, mas não indica nenhum. Vincule um nó de Agente ou defina um aqui.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Vincula “$name”, que não é um nó de Agente deste pipeline.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Este nó de Agente não define nada. Dê a ele instruções, um modelo ou habilidades.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Nenhum nó executa este agente. Vincule-o a um nó que execute um agente ou remova-o.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Este nó não executa nenhum agente, então não pode vincular nem definir um.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Um nó de Agente nunca executa no fluxo. Conecte-o à entrada de agente de um nó em vez de ligá-lo por fio.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” não é uma referência de habilidade.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Escolha o modelo e o respectivo provedor juntos.';

  @override
  String get pipelineIssueError => 'Erro';

  @override
  String get pipelineIssueWarning => 'Aviso';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nós para corrigir',
      one: '1 nó para corrigir',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nós para verificar',
      one: '1 nó para verificar',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (indisponível)';
  }

  @override
  String get modelFieldLabel => 'Modelo';

  @override
  String get nodeSectionGoal => 'Orçamento e contrato';

  @override
  String get nodeSectionData => 'Entradas e saída';

  @override
  String get nodeSectionFlow => 'Condições de execução';

  @override
  String get nodeSectionFailure => 'Tempo limite e tentativas';

  @override
  String get nodeSectionOutputRules => 'Regras de saída';

  @override
  String get nodeSectionRetention => 'Retenção';

  @override
  String get nodeSectionFilter => 'Filtro';

  @override
  String get triggerSectionTiming => 'Agendamento';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count com valor';
  }

  @override
  String get nodeConfigStartWhen => 'Iniciar quando';

  @override
  String get nodeConfigStartWhenAny => 'Qualquer passo de entrada termina';

  @override
  String get nodeConfigStartWhenAll => 'Todos os passos de entrada terminaram';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Aberto por $node';
  }

  @override
  String get nodeConfigRoomHint => 'Escolher um espaço…';

  @override
  String get nodeConfigRoomHelp =>
      'Onde trabalham os agentes deste nó: o espaço que um nó Open conversation abre para a execução, ou um espaço existente.';

  @override
  String get nodeConfigRoomMissing =>
      'Este nó precisa de um espaço. Adicione antes um nó Open conversation ou escolha um espaço existente.';

  @override
  String get nodeSectionNotification => 'Notificação';

  @override
  String get nodeConfigNotifyTitle => 'Título';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline concluído';

  @override
  String get nodeConfigNotifyMessage => 'Mensagem';

  @override
  String get nodeSectionLoop => 'Loop';

  @override
  String get nodeConfigLoopList => 'Lista a percorrer';

  @override
  String get nodeConfigLoopListHelp =>
      'A chave de estado que contém a lista. O nó executa o seu agente uma vez por item.';

  @override
  String get nodeConfigLoopItem => 'Nome do item';

  @override
  String get nodeConfigLoopItemHelp =>
      'Como cada item é chamado no prompt, como placeholder com chaves duplas. Se deixar vazio, é usado item.';

  @override
  String get nodeConfigInputKeys => 'Chaves de entrada (separadas por vírgula)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Chaves de estado que este nó consome. Usadas para a substituição de placeholders no prompt.';

  @override
  String get nodeConfigRepos => 'Repositórios a clonar';

  @override
  String get nodeConfigReposHelp =>
      'Repositórios clonados e indexados quando este nó inicia a sua conversa. Selecionar todos clona todos eles (a predefinição).';

  @override
  String get nodeConfigRepoBranchHint => 'Ramo (predefinido)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'O ramo a partir do qual cada cópia é criada. Deixe vazio para o ramo predefinido do repositório — a cópia de trabalho recebe o seu próprio ramo, por isso nada do que um agente submete acaba neste.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Entradas dinâmicas mantidas: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Abrir uma conversa nela';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Deixe desativado quando vários nós de agente vêm a seguir: cada um abre o seu próprio fluxo com nome. Ative quando apenas um nó de agente vem a seguir, para que a sala nunca mostre uma conversa sem título ao lado.';

  @override
  String get nodeConfigConversationTitle => 'Nome da conversa';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Dê o mesmo nome ao nó de agente a jusante e ambos trabalham num só fluxo. Por predefinição, o rótulo do nó.';

  @override
  String get nodeConfigSpaceName => 'Nome do espaço';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Como se chama a sala que este nó abre. Aceita os mesmos marcadores de estado que um prompt. Deixe vazio para usar o rótulo do nó.';

  @override
  String get nodeConfigSpaceNameHint => 'Revisão de pr_number';

  @override
  String get nodeConfigStreamTitle => 'Nome da conversa';

  @override
  String get nodeConfigStreamTitleHelp =>
      'O fluxo nomeado em que o agente deste nó trabalha dentro da sala. Aceita os mesmos marcadores de estado que um prompt. Se ficar vazio, o turno cai na conversa permanente da sala, onde um fan-out entrelaça todos os agentes.';

  @override
  String get nodeConfigConversationTitleHint => 'Análise de arquitetura';

  @override
  String get nodeConfigOutputKey => 'Chave de saída';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'As etapas seguintes a leem como $reference.';
  }

  @override
  String get variableInsert => 'Inserir uma variável';

  @override
  String get variableNoMatch => 'Nenhuma variável corresponde';

  @override
  String get variableSourceStep => 'Saídas das etapas';

  @override
  String get variableSourceInput => 'Entradas da execução';

  @override
  String get variableSourceTrigger => 'Gatilho';

  @override
  String get variableSourceRun => 'Todas as execuções';

  @override
  String get variableSourceLoop => 'Este loop';

  @override
  String variableFromStep(String step) {
    return 'Gravada pela etapa $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Enviada pelo gatilho $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Enviada pelo gatilho';

  @override
  String variableFromInput(String input) {
    return 'A entrada da execução $input, preenchida em uma execução manual';
  }

  @override
  String get variableFromRun => 'Definida em toda execução';

  @override
  String get variableFromLoop => 'O item que este loop está processando';

  @override
  String get variableMayBeMissing =>
      'Nem toda execução a tem. Quando ausente, é lida como vazia.';

  @override
  String get variableUnknown =>
      'Nenhuma etapa anterior a fornece. Ela é lida como vazia.';

  @override
  String get variableUnverified =>
      'Não listada para esta etapa. É lida como vazia, a menos que o gatilho a envie.';

  @override
  String variableNotUpstream(String step) {
    return 'A etapa $step a grava, mas não é executada antes desta. Conecte essa etapa antes desta.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Indisponível aqui: $names';
  }

  @override
  String get variableTypeText => 'Texto';

  @override
  String get variableTypeNumber => 'Número';

  @override
  String get variableTypeBoolean => 'Verdadeiro ou falso';

  @override
  String get variableTypeList => 'Lista';

  @override
  String get variableTypeObject => 'Objeto';

  @override
  String get nodeConfigPrompt => 'Modelo de prompt';

  @override
  String get nodeConfigPromptHelp =>
      'Use placeholders com chaves duplas para inserir valores do estado em tempo de execução.';

  @override
  String get nodeConfigScript => 'Script bash';

  @override
  String get nodeConfigScriptHelp =>
      'Executado com bash -c no sandbox do sistema operacional. GH_TOKEN e GITHUB_TOKEN contêm um token somente leitura para o repositório vinculado. Os placeholders são colocados entre aspas e substituídos antes da execução.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Chave de rota de $source';
  }

  @override
  String get conditionSectionTitle => 'Condição';

  @override
  String get conditionMode => 'Modo';

  @override
  String get conditionModeFilesAny => 'Arquivo(s) existe(m) — algum';

  @override
  String get conditionModeFilesAll => 'Arquivos existem — todos';

  @override
  String get conditionModeComparison => 'Comparação';

  @override
  String get conditionModeSwitch => 'Comutador';

  @override
  String get conditionFilePaths => 'Caminhos de arquivo';

  @override
  String get conditionFilePathsAnyHelp =>
      'Um caminho por linha, relativo ao diretório base. Retorna true se algum existir.';

  @override
  String get conditionFilePathsAllHelp =>
      'Um caminho por linha, relativo ao diretório base. Retorna true apenas se todos existirem.';

  @override
  String get conditionBaseKey => 'Chave do diretório base';

  @override
  String get conditionBaseKeyHelp =>
      'Chave de estado com o diretório onde os caminhos são resolvidos (padrão repo_local_path).';

  @override
  String get conditionRecursive => 'Pesquisar subdiretórios';

  @override
  String get conditionNegate => 'Inverter: retorna true se ausente';

  @override
  String get conditionLeft => 'Valor à esquerda';

  @override
  String get conditionOperator => 'Operador';

  @override
  String get conditionRight => 'Valor à direita';

  @override
  String get conditionSwitchKey => 'Comutar pela chave de estado';

  @override
  String get conditionCases => 'Casos (separados por vírgulas)';

  @override
  String get conditionCasesHelp =>
      'Chaves de rota a comparar com o valor, em ordem.';

  @override
  String get conditionDefaultCase => 'Caso padrão';

  @override
  String get triggerManualHelp =>
      'Mostrar na página de execução e iniciar manualmente.';

  @override
  String get triggerKindSchedule => 'Em uma programação';

  @override
  String get triggerScheduleExprLabel => 'Agendamento (cron ou every:segundos)';

  @override
  String get triggerTimezoneLabel => 'Fuso horário (opcional)';

  @override
  String get triggerCatchUpLabel => 'Em execuções perdidas';

  @override
  String get triggerCatchUpRunOnce => 'Executar uma vez';

  @override
  String get triggerCatchUpSkip => 'Ignorar';

  @override
  String get syncHealthTitle => 'Estado da sincronização';

  @override
  String get syncHealthNeverSynced => 'Nunca sincronizado';

  @override
  String get syncOutcomeOk => 'Sincronizado';

  @override
  String get syncOutcomeFailed => 'Falhou';

  @override
  String get syncOutcomeSkipped => 'Ignorado';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count falhas consecutivas';
  }

  @override
  String get triggerWebhookHelp =>
      'É gerado um URL de webhook assinado. Sistemas externos fazem POST para iniciar este pipeline.';

  @override
  String get triggerWebhookPathLabel => 'Caminho do webhook';

  @override
  String get triggerMatchStatusLabel => 'Somente quando o status for';

  @override
  String get triggerSummaryNone => 'Sem gatilhos';

  @override
  String triggerEverySeconds(int seconds) {
    return 'A cada ${seconds}s';
  }

  @override
  String get triggerEventManual => 'Execução manual';

  @override
  String get triggerEventSchedule => 'Programação';

  @override
  String get triggerEventPrStatusChanged => 'Status da PR alterado';

  @override
  String get triggerEventExternalPr => 'PR externa aberta';

  @override
  String get triggerEventPrPublished => 'PR publicada';

  @override
  String get triggerEventPrMerged => 'PR mesclada';

  @override
  String get triggerEventRepoAdded => 'Repositório adicionado';

  @override
  String get triggerEventCodeGraphWatch => 'Alteração de ficheiro';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ficheiros alterados',
      one: '1 ficheiro alterado',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count mais';
  }

  @override
  String get pipelineRunCauseRescan => 'Alterado no disco';

  @override
  String get pipelineRunCauseInitial => 'Primeira indexação desta cópia';

  @override
  String get triggerEventMessageReceived => 'Mensagem recebida';

  @override
  String get triggerEventTicketCompleted => 'Tarefa concluída';

  @override
  String get triggerEventTicketFailed => 'Tarefa falhou';

  @override
  String get triggerEventTicketCancelled => 'Tarefa cancelada';

  @override
  String get triggerEventBudgetCrossed => 'Limite de orçamento ultrapassado';

  @override
  String get nodeLibrarySearchHint => 'Pesquisar nós';

  @override
  String get nodeLibraryNoMatches => 'Nenhum nó correspondente';

  @override
  String get nodeCategoryFlow => 'Fluxo e lógica';

  @override
  String get nodeCategoryPr => 'Revisão de PR';

  @override
  String get nodeCategoryAgents => 'Agentes';

  @override
  String get nodeCategoryMessaging => 'Mensagens';

  @override
  String get nodeCategoryCode => 'Código';

  @override
  String get triggerDisabledTag => 'desativado';

  @override
  String get pipelineInputTypeRepo => 'Repositório';

  @override
  String get pipelineRunNoRepos => 'Ainda não há repositórios neste workspace.';

  @override
  String get ticketingProvider => 'Provedor de tickets';

  @override
  String get connectGitHubAndTicketing =>
      'Conecte um alojamento de código para que o Control Center possa ler os teus pull requests, issues e revisões. As credenciais ficam no teu servidor, nunca nesta máquina.';

  @override
  String get triggerEventTicketAssigned => 'Ticket atribuído';

  @override
  String get triggerEventTicketCreated => 'Ticket criado';

  @override
  String get triggerEventTicketStatusChanged => 'Status do ticket alterado';

  @override
  String get triggerEventMeetingRecordingStopped =>
      'Gravação da reunião interrompida';

  @override
  String get triggerEventSkillUpdated => 'Habilidade atualizada';

  @override
  String get triggerEventSpaceDeleted => 'Espaço excluído';

  @override
  String get triggerEventSpaceArchived => 'Espaço arquivado';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Provisionamento do espaço alterado';

  @override
  String get triggerEventPrHeadChanged => 'Head da PR alterado';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Status do ambiente alterado';

  @override
  String get triggerEventEnvironmentReady => 'Ambiente pronto';

  @override
  String get triggerEventEnvironmentDestroyed => 'Ambiente destruído';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Processo do ambiente encerrado';

  @override
  String get triggerExternalPrHelp =>
      'Um pull request aberto no host de código, não no Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Um pull request aberto no Control Center ou por um agente.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Mesclado, fechado, aberto, reaberto ou aprovado. Filtre por status no inspetor.';

  @override
  String get triggerPrMergedHelp =>
      'Somente quando o pull request é mesclado, não fechado nem reaberto.';

  @override
  String get triggerRepoAddedHelp =>
      'Um repositório é vinculado a este espaço de trabalho.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Um arquivo em um repositório vinculado muda no disco.';

  @override
  String get triggerMessageReceivedHelp =>
      'Uma nova mensagem chega em um espaço.';

  @override
  String get triggerTicketCreatedHelp =>
      'Um ticket é criado neste espaço de trabalho.';

  @override
  String get triggerTicketStatusChangedHelp => 'Um ticket muda de status.';

  @override
  String get triggerTicketCompletedHelp => 'Um ticket termina com sucesso.';

  @override
  String get triggerTicketFailedHelp =>
      'Uma execução do agente falhou e o ticket é marcado como falho.';

  @override
  String get triggerTicketCancelledHelp =>
      'Um ticket é cancelado e não continuará.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Um limite de gasto do espaço de trabalho é ultrapassado.';

  @override
  String get triggerTicketAssignedHelp =>
      'Um ticket é atribuído a uma pessoa, um agente ou uma equipe.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'A gravação de uma reunião termina.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Uma habilidade é instalada ou atualizada.';

  @override
  String get triggerSpaceDeletedHelp => 'Um espaço de conversa é excluído.';

  @override
  String get triggerSpaceArchivedHelp => 'Um espaço de conversa é arquivado.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'O provisionamento dos worktrees de um espaço começa, termina ou falha.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Novos commits são enviados a uma pull request aberta.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Um ambiente de espaço passa para um novo status.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Um ambiente de espaço foi iniciado e pode ser usado.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Um ambiente de espaço é desmontado.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Um processo executado por um ambiente é encerrado.';

  @override
  String get navTickets => 'Tickets';

  @override
  String get ticketsTitle => 'Tickets';

  @override
  String get newTicket => 'Novo ticket';

  @override
  String get noTicketsYet => 'Ainda não há tickets';

  @override
  String get addCollaborator => 'Adicionar colaborador';

  @override
  String get noCollaborators => 'Ainda não há colaboradores';

  @override
  String get linkedPullRequests => 'Pull requests vinculados';

  @override
  String get noLinkedPullRequests => 'Nenhum pull request vinculado';

  @override
  String get stopAgent => 'Parar agente';

  @override
  String get ticketProperties => 'Propriedades';

  @override
  String get ticketTabIssue => 'Ticket';

  @override
  String get ticketSelectPrompt => 'Selecione um ticket para ver os detalhes';

  @override
  String get unassigned => 'Não atribuído';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'A fazer';

  @override
  String get ticketStatusInProgress => 'Em andamento';

  @override
  String get ticketStatusInReview => 'Em revisão';

  @override
  String get ticketStatusDone => 'Concluído';

  @override
  String get ticketStatusBlocked => 'Bloqueado';

  @override
  String get ticketStatusFailed => 'Falhou';

  @override
  String get ticketStatusCancelled => 'Cancelado';

  @override
  String get notificationTicketAssigned => 'Ticket atribuído';

  @override
  String get notificationTicketStatusChanged => 'Status do ticket alterado';

  @override
  String get priority => 'Prioridade';

  @override
  String get status => 'Status';

  @override
  String get assignee => 'Responsável';

  @override
  String get labels => 'Etiquetas';

  @override
  String get noLabelsYet => 'Ainda sem etiquetas';

  @override
  String get clearLabels => 'Limpar etiquetas';

  @override
  String get pipelineStepAgentActivity => 'Atividade do agente';

  @override
  String get runStatusCompleted => 'Concluído';

  @override
  String get runStatusQueued => 'Na fila';

  @override
  String get ticketDescription => 'Descrição';

  @override
  String get ticketPriorityNone => 'Nenhuma';

  @override
  String get ticketPriorityUrgent => 'Urgente';

  @override
  String get ticketPriorityHigh => 'Alta';

  @override
  String get ticketPriorityMedium => 'Média';

  @override
  String get ticketPriorityLow => 'Baixa';

  @override
  String get ticketViewList => 'Lista';

  @override
  String get ticketViewBoard => 'Quadro';

  @override
  String get ticketTitlePlaceholder => 'Título do ticket';

  @override
  String get ticketDescriptionPlaceholder => 'Adicionar uma descrição…';

  @override
  String get createMore => 'Criar mais';

  @override
  String selectedCount(int count) {
    return '$count selecionados';
  }

  @override
  String get clearSelection => 'Limpar seleção';

  @override
  String get bulkDeleteTitle => 'Excluir tickets';

  @override
  String bulkDeleteMessage(int count) {
    return 'Excluir $count tickets selecionados? Isso não pode ser desfeito.';
  }

  @override
  String get assignTo => 'Atribuir a…';

  @override
  String get notificationsTitle => 'Notificações';

  @override
  String get notificationsTooltip => 'Notificações';

  @override
  String get notificationsEmpty => 'Está tudo em dia';

  @override
  String notificationsUnreadCount(int count) {
    return '$count não lidas';
  }

  @override
  String get notificationsMarkRead => 'Marcar como lida';

  @override
  String get notificationsMarkUnread => 'Marcar como não lida';

  @override
  String get notificationsEntryActions => 'Ações da notificação';

  @override
  String get markAllRead => 'Marcar tudo como lido';

  @override
  String get noWorkspace => 'Nenhum espaço de trabalho';

  @override
  String get selectWorkspace => 'Selecionar um espaço de trabalho';

  @override
  String get navMemory => 'Memória';

  @override
  String get memoryTabFacts => 'Factos';

  @override
  String get memoryTabPolicies => 'Políticas';

  @override
  String get memoryGraphShowFacts => 'Mostrar factos';

  @override
  String get memoryGraphHideFacts => 'Ocultar factos';

  @override
  String get memoryGraphExpandAll => 'Mostrar todos os factos';

  @override
  String get memoryGraphCollapseAll => 'Ocultar todos os factos';

  @override
  String get memoryTabGraph => 'Grafo de conhecimento';

  @override
  String get memoryNoWorkspace =>
      'Selecione uma área de trabalho para ver a sua memória.';

  @override
  String get searchArticles => 'Pesquisar artigos';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterUnread => 'Não lidos';

  @override
  String get filterSaved => 'Salvos';

  @override
  String get saveArticle => 'Salvar artigo';

  @override
  String get removeFromSaved => 'Remover dos salvos';

  @override
  String get filterBySource => 'Filtrar por fonte';

  @override
  String get viewAsList => 'Visualização em lista';

  @override
  String get viewAsGrid => 'Visualização em grade';

  @override
  String get noMatchingArticles => 'Nenhum artigo correspondente';

  @override
  String get noMatchingArticlesBody =>
      'Tente uma pesquisa ou um filtro de fonte diferente.';

  @override
  String get allCaughtUp => 'Tudo em dia';

  @override
  String get allCaughtUpBody => 'Nenhum artigo não lido — volte mais tarde.';

  @override
  String get openArticlesInAppDescription =>
      'Abrir os links no leitor integrado em vez do seu navegador padrão.';

  @override
  String get blockAdsTrackersDescription =>
      'Remover anúncios, rastreadores e banners de cookies dos artigos abertos no leitor.';

  @override
  String get agentQuestionHeader => 'Pergunta para você';

  @override
  String get agentQuestionAnsweredLabel => 'Respondido';

  @override
  String get agentQuestionFreeformHint => 'Digite sua resposta…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Pergunta $index de $count';
  }

  @override
  String get agentQuestionSkip => 'Pular';

  @override
  String get agentQuestionSkippedLabel => 'Pulada';

  @override
  String get agentQuestionTimedOutLabel => 'Tempo esgotado';

  @override
  String get agentQuestionTimeLeft => 'Tempo restante para responder';

  @override
  String get agentQuestionFreeformOptionHint => 'Descreva com suas palavras…';

  @override
  String get reviewRequested => 'Revisão solicitada';

  @override
  String get noRepositoriesConfigured => 'Nenhum repositório configurado';

  @override
  String openedAgo(String age) {
    return 'Aberto $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author abriu este pull request';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author abriu este pull request com $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor solicitou revisão de $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor removeu a solicitação de revisão para $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor solicitou revisão de $requested e removeu a solicitação de revisão para $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'os rótulos',
      one: 'o rótulo',
    );
    return '$actor adicionou $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'os rótulos',
      one: 'o rótulo',
    );
    return '$actor removeu $_temp0 $labels';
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
      other: 'os rótulos',
      one: 'o rótulo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'os rótulos',
      one: 'o rótulo',
    );
    return '$actor adicionou $_temp0 $added e removeu $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author fez commit';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author enviou $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author aprovou estas alterações';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author solicitou alterações';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comentários',
      one: '1 comentário',
    );
    return '$author aprovou estas alterações e deixou $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comentários',
      one: '1 comentário',
    );
    return '$author solicitou alterações e deixou $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comentários',
      one: '1 comentário',
    );
    return '$author deixou uma revisão com $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author deixou uma revisão';
  }

  @override
  String get prTimelineSomeone => 'Alguém';

  @override
  String get prHiddenCommentAbuse => 'Este comentário foi marcado como abuso.';

  @override
  String get prHiddenCommentOffTopic =>
      'Este comentário foi marcado como fora do tópico.';

  @override
  String get prHiddenCommentOutdated =>
      'Este comentário foi marcado como desatualizado.';

  @override
  String get prHiddenCommentResolved =>
      'Este comentário foi marcado como resolvido.';

  @override
  String get prHiddenCommentDuplicate =>
      'Este comentário foi marcado como duplicado.';

  @override
  String get prHiddenCommentSpam => 'Este comentário foi marcado como spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Este comentário foi marcado como de baixa qualidade.';

  @override
  String get prHiddenCommentOther => 'Este comentário foi marcado como oculto.';

  @override
  String get prHiddenCommentShow => 'Mostrar comentário';

  @override
  String get prHiddenCommentHide => 'Ocultar comentário';

  @override
  String updatedAgo(String age) {
    return 'Atualizado $age';
  }

  @override
  String get checksPassing => 'Verificações aprovadas';

  @override
  String get checksRunning => 'Verificações em andamento';

  @override
  String get needsYourReview => 'Precisa da sua revisão';

  @override
  String get checks => 'Verificações';

  @override
  String get noReviewersAssigned => 'Nenhum revisor atribuído';

  @override
  String get noAssignees => 'Nenhum responsável';

  @override
  String get loadingEllipsis => 'Carregando…';

  @override
  String get loadingChecks => 'Carregando verificações…';

  @override
  String get noChecksYet => 'Nenhuma verificação executada ainda';

  @override
  String get noChangesToReview => 'Nenhuma alteração para revisar';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count falharam',
      one: '1 falhou',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count em execução',
      one: '1 em execução',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ignoradas',
      one: '1 ignorada',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canceladas',
      one: '1 cancelada',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neutras',
      one: '1 neutra',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aprovadas',
      one: '1 aprovada',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Abrir todas as verificações';

  @override
  String get prChecksFixWithAgent => 'Corrigir todas com agente';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count verificações com falha',
      one: 'mais 1 verificação com falha',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Tempo esgotado';

  @override
  String get prCheckConclusionActionRequired => 'Ação necessária';

  @override
  String get prCheckRerun => 'Executar novamente';

  @override
  String prCheckRerunNamed(String name) {
    return 'Executar $name novamente';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Não foi possível executar $name novamente';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Não é possível executar esta verificação novamente daqui. Só é possível executar novamente um job com falha ou cancelado do GitHub Actions no commit mais recente.';

  @override
  String get prCheckRerunForbidden =>
      'O GitHub não permitiu executar novamente. Você precisa de acesso de escrita ao repositório, e o GitHub App precisa de acesso de leitura e escrita ao GitHub Actions.';

  @override
  String get showMore => 'Mostrar mais';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get backToPullRequests => 'Voltar para as pull requests';

  @override
  String get pullRequestNotFound => 'Pull request não encontrada';

  @override
  String get pullRequestNotFoundBody =>
      'Ela pode ter sido mesclada, fechada ou movida.';

  @override
  String get couldntLoadPullRequest =>
      'Não foi possível carregar esta pull request';

  @override
  String get showDetails => 'Mostrar detalhes';

  @override
  String get noDescriptionProvided => 'Nenhuma descrição fornecida.';

  @override
  String get factsHint =>
      'Os fatos aparecerão aqui à medida que seus agentes aprendem.';

  @override
  String get noFactsMatch => 'Nenhum fato corresponde à sua pesquisa';

  @override
  String get memoryLoadError => 'Não foi possível carregar a memória';

  @override
  String get sortRecent => 'Recente';

  @override
  String get sortConfidence => 'Confiança';

  @override
  String get confidenceTooltip =>
      'O quanto os agentes têm certeza de que este fato é verdadeiro, de 0 a 100%.';

  @override
  String get supersededTooltip => 'Um fato mais recente substituiu este.';

  @override
  String get domain => 'Domínio';

  @override
  String get fitToView => 'Ajustar à vista';

  @override
  String get project => 'Projeto';

  @override
  String get newProject => 'Novo projeto';

  @override
  String get editProject => 'Editar projeto';

  @override
  String get deleteProject => 'Excluir projeto';

  @override
  String get noProject => 'Sem projeto';

  @override
  String get allTickets => 'Todos os tickets';

  @override
  String get projectNamePlaceholder => 'Nome do projeto';

  @override
  String get projectDescriptionPlaceholder => 'Descrição (opcional)';

  @override
  String get projectColorLabel => 'Cor';

  @override
  String get noProjectsYet => 'Ainda não há projetos';

  @override
  String get projectTicketsEmpty => 'Ainda não há tickets neste projeto';

  @override
  String get createProject => 'Criar projeto';

  @override
  String projectProgress(int done, int total) {
    return '$done de $total concluídos';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Excluir \"$name\"? Os tickets são mantidos e removidos do projeto.';
  }

  @override
  String get projectStatusActive => 'Ativo';

  @override
  String get projectStatusCompleted => 'Concluído';

  @override
  String get projectStatusArchived => 'Arquivado';

  @override
  String get markProjectCompleted => 'Marcar como concluído';

  @override
  String get markProjectActive => 'Marcar como ativo';

  @override
  String get archiveProject => 'Arquivar';

  @override
  String get restoreProject => 'Restaurar';

  @override
  String get relations => 'Relações';

  @override
  String get relateTo => 'Relacionar com';

  @override
  String get relationSubIssueOf => 'Subtarefa de…';

  @override
  String get relationParentOf => 'Pai de…';

  @override
  String get relationBlockedBy => 'Bloqueado por…';

  @override
  String get relationBlocking => 'Bloqueando…';

  @override
  String get relationRelatedTo => 'Relacionado a…';

  @override
  String get relationDuplicateOf => 'Duplicado de…';

  @override
  String get relationGroupParent => 'Pai';

  @override
  String get relationGroupSubIssues => 'Subtarefas';

  @override
  String get relationGroupBlockedBy => 'Bloqueado por';

  @override
  String get relationGroupBlocking => 'Bloqueando';

  @override
  String get relationGroupRelated => 'Relacionado';

  @override
  String get relationGroupDuplicateOf => 'Duplicado de';

  @override
  String get relationGroupDuplicatedBy => 'Duplicado por';

  @override
  String get copyId => 'Copiar ID';

  @override
  String get ticketIdCopied => 'ID do ticket copiado';

  @override
  String get searchTicketsHint => 'Pesquisar tickets…';

  @override
  String get noMatchingTickets => 'Nenhum ticket corresponde';

  @override
  String get clearAll => 'Limpar tudo';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PRs aguardando',
      one: '1 PR aguardando',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repositórios',
      one: '1 repositório',
    );
    return '$_temp0 sua revisão em $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Renomeie um espaço e altere a sua marca — escolha um à esquerda para editá-lo.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repositórios',
      one: '1 repositório',
      zero: 'Nenhum repositório',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members membros',
      one: '1 membro',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Membros';

  @override
  String get identity => 'Identidade';

  @override
  String get uploadImage => 'Enviar imagem';

  @override
  String get failedToSaveLogo =>
      'Falha ao salvar o logo. Verifique se o app pode ler o arquivo selecionado.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG ou GIF até 2 MB. Caso contrário, usaremos a inicial do espaço.';

  @override
  String get workspaceNameFieldHelp =>
      'Exibido no seletor, na trilha de navegação e em todas as telas.';

  @override
  String get dangerZone => 'Zona de perigo';

  @override
  String get deleteThisWorkspace => 'Excluir este espaço';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Remove permanentemente $name, as suas conexões de repositório, agentes e memória. Esta ação não pode ser desfeita.';
  }

  @override
  String get discard => 'Descartar';

  @override
  String discardChangesQuestion(String name) {
    return 'Descartar alterações não salvas em $name?';
  }

  @override
  String get workspaceUpdated => 'Espaço atualizado';

  @override
  String get editTitle => 'Editar título';

  @override
  String get editDescription => 'Editar descrição';

  @override
  String get addDescription => 'Adicionar uma descrição';

  @override
  String get prTitlePlaceholder => 'Título';

  @override
  String get prBodyPlaceholder => 'Adicione uma descrição';

  @override
  String get write => 'Escrever';

  @override
  String get overview => 'Visão geral';

  @override
  String get noFilesChanged => 'Nenhum arquivo alterado';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Pré-visualização';

  @override
  String get imageDiffModeTwoUp => 'Lado a lado';

  @override
  String get imageDiffModeSwipe => 'Deslizar';

  @override
  String get imageDiffModeDifference => 'Diferença';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% alterado';
  }

  @override
  String get imageDiffPictures => 'Imagens';

  @override
  String get imageDiffSource => 'Código';

  @override
  String get imageDiffDeleted => 'Excluído';

  @override
  String get imageDiffAdded => 'Adicionado';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'L: ${width}px | A: ${height}px';
  }

  @override
  String get outdated => 'Desatualizado';

  @override
  String get outdatedComments => 'Comentários desatualizados';

  @override
  String outdatedCountLabel(int count) {
    return '$count desatualizados';
  }

  @override
  String get prTemplateLabel => 'Modelo';

  @override
  String get prTemplateDefault => 'Padrão';

  @override
  String get addReviewers => 'Adicionar revisores';

  @override
  String get reRequestReview => 'Solicitar revisão novamente';

  @override
  String reRequestReviewFor(String label) {
    return 'Solicitar revisão novamente a $label';
  }

  @override
  String get addAssignees => 'Adicionar responsáveis';

  @override
  String get addLabels => 'Adicionar etiquetas';

  @override
  String get searchLabels => 'Pesquisar etiquetas…';

  @override
  String get noMatchingLabels => 'Nenhuma etiqueta correspondente';

  @override
  String removeLabel(String label) {
    return 'Remover $label';
  }

  @override
  String get searchUsers => 'Pesquisar pessoas…';

  @override
  String get searchReviewers => 'Pesquisar pessoas e equipes…';

  @override
  String get usersSectionLabel => 'Pessoas';

  @override
  String get userStatusBusy => 'Ocupado';

  @override
  String get teamsSectionLabel => 'Equipes';

  @override
  String get suggestedReviewers => 'Revisores sugeridos';

  @override
  String get noMatchingUsers => 'Nenhuma pessoa correspondente';

  @override
  String get noMatchingReviewers => 'Sem correspondências';

  @override
  String get requiredByCodeOwners => 'Exigido pelos proprietários do código';

  @override
  String get reviewRequestedWhenReady =>
      'Revisão solicitada ao marcar como pronta';

  @override
  String get codeOwnerOfFile =>
      'Você é um proprietário do código deste arquivo';

  @override
  String get prFilterOwnedFilesOnly =>
      'Somente arquivos dos quais sou proprietário do código';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'via $login';
  }

  @override
  String get team => 'Equipe';

  @override
  String get markdownBold => 'Negrito';

  @override
  String get markdownItalic => 'Itálico';

  @override
  String get markdownHeading => 'Cabeçalho';

  @override
  String get markdownBulletList => 'Lista com marcadores';

  @override
  String get markdownChecklist => 'Lista de tarefas';

  @override
  String get markdownCode => 'Código';

  @override
  String get markdownLink => 'Link';

  @override
  String get markdownQuote => 'Citação';

  @override
  String get markdownTabIndentHint =>
      'Tab recua o texto aqui. Pressione Esc e depois Tab para passar para o próximo controle.';

  @override
  String get messageAuthorYou => 'Você';

  @override
  String systemMessageLabel(String content) {
    return 'Sistema: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Tentar o upload de $name novamente';
  }

  @override
  String selectItemNamed(String name) {
    return 'Selecionar $name';
  }

  @override
  String get linkPullRequest => 'Vincular pull request';

  @override
  String get addRelation => 'Adicionar relação';

  @override
  String get playbackPosition => 'Posição da reprodução';

  @override
  String get prNewChangesRefreshDiff => 'Novas alterações — Atualizar diff';

  @override
  String get notificationsDeliverySchedule => 'Programação de entrega';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Como as notificações não urgentes são agrupadas e entregues.';

  @override
  String get notificationsDeliveryRealtime => 'Em tempo real';

  @override
  String get notificationsDeliveryEvery2Hours => 'A cada 2 horas';

  @override
  String get notificationsDeliveryDailyDigest => 'Resumo diário';

  @override
  String get notificationsQuietHours => 'Horário silencioso';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Notificações não urgentes suprimidas $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Notificações não urgentes são entregues a qualquer hora.';

  @override
  String get toolCalls => 'Chamadas de ferramentas';

  @override
  String get markdownSupported => 'Markdown é suportado';

  @override
  String get markdownAttachImages => 'Clique para adicionar imagens';

  @override
  String failedToUpdateTitle(String error) {
    return 'Não foi possível atualizar o título: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Não foi possível atualizar a descrição: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Não foi possível atualizar os revisores: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Não foi possível atualizar os responsáveis: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Não foi possível atualizar as etiquetas: $error';
  }

  @override
  String get discardChangesConfirm => 'Descartar suas alterações?';

  @override
  String get newPr => 'Nova PR';

  @override
  String get openPullRequest => 'Abrir uma pull request';

  @override
  String get composePrSubtitle =>
      'A partir de um branch que você enviou — sem agentes ou tickets';

  @override
  String get createAsDraft => 'Criar como rascunho';

  @override
  String get composePrPickBranches =>
      'Escolha um branch base e um branch de comparação para pré-visualizar as alterações.';

  @override
  String get composePrNothingToCompare =>
      'Não há alterações entre esses branches.';

  @override
  String get repository => 'Repositório';

  @override
  String get baseBranchLabel => 'Base';

  @override
  String get compareBranchLabel => 'Comparar';

  @override
  String get selectBranch => 'Selecione um branch';

  @override
  String get navMeetings => 'Reuniões';

  @override
  String get meetingsNoWorkspace =>
      'Selecione um espaço de trabalho para ver as reuniões.';

  @override
  String get meetingsEmpty => 'Ainda não há reuniões';

  @override
  String get meetingsEmptyHint =>
      'Grave a sua primeira reunião — o áudio fica neste dispositivo e o agente transforma-a em notas, decisões e ações.';

  @override
  String get meetingNotesHint =>
      'Anote notas rápidas — o agente as expandirá após a reunião.';

  @override
  String get meetingSpeakerMe => 'Você';

  @override
  String get meetingStatusRecording => 'Gravando';

  @override
  String get meetingStatusPaused => 'Em pausa';

  @override
  String get meetingStatusProcessing => 'Processando';

  @override
  String get meetingStatusDone => 'Concluído';

  @override
  String get meetingStatusFailed => 'Falhou';

  @override
  String get meetingsSubtitle =>
      'Capturada e transcrita neste dispositivo e depois resumida por um agente.';

  @override
  String get meetingsRecordMeeting => 'Gravar reunião';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count em processamento agora',
      one: '1 em processamento agora',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Abrir a gravação';

  @override
  String get meetingTemplateShort => 'Modelo';

  @override
  String get meetingsFilterAll => 'Todas';

  @override
  String get meetingsFilterDone => 'Concluídas';

  @override
  String get meetingsFilterProcessing => 'Em processamento';

  @override
  String get meetingsSearchHint => 'Filtrar por título, pessoa, app…';

  @override
  String get meetingsBucketToday => 'Hoje';

  @override
  String get meetingsBucketYesterday => 'Ontem';

  @override
  String get meetingsBucketEarlierThisWeek => 'No início desta semana';

  @override
  String get meetingsBucketLastWeek => 'Semana passada';

  @override
  String get meetingsBucketOlder => 'Mais antigas';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count decisões',
      one: '1 decisão',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total tarefas';
  }

  @override
  String get meetingsTranscribing => 'transcrevendo e resumindo…';

  @override
  String get meetingsOpenAction => 'Abrir';

  @override
  String get meetingsStopProcessing => 'Parar';

  @override
  String get meetingsStillTranscribing =>
      'Ainda transcrevendo — o resumo aparecerá quando terminar.';

  @override
  String get meetingsNoMatch => 'Nenhuma reunião corresponde';

  @override
  String get meetingsNoMatchHint => 'Tente outro filtro ou termo de busca.';

  @override
  String get meetingBackAllMeetings => 'Todas as reuniões';

  @override
  String get meetingReRunSummary => 'Refazer resumo';

  @override
  String get meetingExport => 'Exportar';

  @override
  String get meetingAugmentingBanner =>
      'Aprimorando suas notas a partir da transcrição — extraindo decisões e tarefas…';

  @override
  String get meetingTabNotes => 'Notas';

  @override
  String get meetingTabTranscript => 'Transcrição';

  @override
  String get meetingTabActionItems => 'Tarefas';

  @override
  String get meetingTabDecisions => 'Decisões';

  @override
  String get meetingNotesEnhancedToggle => 'Aprimoradas';

  @override
  String get meetingNotesYoursToggle => 'Suas notas';

  @override
  String get meetingEnhancedByAgent =>
      'Aprimorado pelo agente · a partir da transcrição';

  @override
  String get meetingEnhancedPending =>
      'O agente ainda está trabalhando neste resumo.';

  @override
  String get meetingNotesEmpty => 'Ainda não há notas aprimoradas.';

  @override
  String get meetingNotesSavedLocally => 'Salvo localmente';

  @override
  String get meetingNotesSaving => 'Salvando…';

  @override
  String get meetingViewFullTranscript => 'Ver transcrição completa';

  @override
  String get meetingTranscriptSearchHint => 'Pesquisar na transcrição…';

  @override
  String get meetingSpeakerEveryone => 'Todos';

  @override
  String get meetingSpeakerOthers => 'Outros';

  @override
  String get meetingTranscriptEmpty => 'Ainda não há transcrição.';

  @override
  String get meetingActionItemsEmpty => 'Nenhuma tarefa extraída.';

  @override
  String get meetingActionItemFrom => 'desta reunião';

  @override
  String get meetingCreateTicket => 'Criar ticket';

  @override
  String meetingTicketCreated(String key) {
    return 'Ticket $key criado e despachado.';
  }

  @override
  String get meetingTicketFailed => 'Não foi possível criar o ticket.';

  @override
  String get meetingDecisionsEmpty => 'Nenhuma decisão registrada.';

  @override
  String get meetingEditTitle => 'Editar título';

  @override
  String get meetingTitleLabel => 'Título';

  @override
  String get meetingAddActionItem => 'Adicionar ação';

  @override
  String get meetingEditActionItem => 'Editar ação';

  @override
  String get meetingDeleteActionItem => 'Excluir ação';

  @override
  String get meetingActionItemContentLabel => 'Ação';

  @override
  String get meetingActionItemContentHint => 'O que precisa ser feito?';

  @override
  String get meetingActionItemOwnerLabel => 'Responsável';

  @override
  String get meetingActionItemOwnerHint => 'Quem é responsável? (opcional)';

  @override
  String get meetingAddDecision => 'Adicionar decisão';

  @override
  String get meetingEditDecision => 'Editar decisão';

  @override
  String get meetingDeleteDecision => 'Excluir decisão';

  @override
  String get meetingDecisionContentLabel => 'Decisão';

  @override
  String get meetingDecisionContentHint => 'O que foi decidido?';

  @override
  String get meetingReRunStarted => 'Refazendo o resumo sobre a transcrição…';

  @override
  String get meetingReRunNoTranscript =>
      'Ainda não há transcrição para resumir.';

  @override
  String get meetingNotesEmptyDescription =>
      'Gere-as a partir da transcrição ou escreva as suas.';

  @override
  String get meetingNotesGenerate => 'Gerar notas';

  @override
  String get meetingNotesWriteOwn => 'Escrever as suas';

  @override
  String get meetingNothingTranscribed => 'Nada foi transcrito.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Não há transcrição para resumir, mas você ainda pode fazer suas próprias notas.';

  @override
  String get meetingOverviewSpeakers => 'Participantes';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'O tempo de fala de cada participante aparece quando houver uma transcrição.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count a mais';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share do tempo de fala, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Todas as tarefas foram concluídas.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Ver todas ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Notas copiadas para a área de transferência em Markdown.';

  @override
  String get meetingExportSaved => 'Reunião exportada.';

  @override
  String meetingExportFailed(String error) {
    return 'Falha ao exportar: $error';
  }

  @override
  String get meetingExportNothing => 'Ainda não há nada para exportar.';

  @override
  String get meetingPlaybackPlay => 'Reproduzir';

  @override
  String get meetingPlaybackPause => 'Pausar';

  @override
  String get meetingPlaybackUnavailable =>
      'A reprodução de áudio não está disponível neste dispositivo.';

  @override
  String get meetingDetectedTitle => 'Reunião detectada';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Parece que \"$label\" está a decorrer. Gravar?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Parece que há uma reunião a decorrer. Gravar?';

  @override
  String get meetingDetectedDismiss => 'Dispensar';

  @override
  String get meetingAutoStopTitle =>
      'Esta reunião parece ter terminado. Parar a gravação?';

  @override
  String get meetingAutoStopStop => 'Parar';

  @override
  String get meetingAutoStopKeep => 'Continuar a gravar';

  @override
  String get meetingAutoDetect => 'Detetar reuniões automaticamente';

  @override
  String get meetingAutoDetectDescription =>
      'Vigia o calendário e as apps de videoconferência e oferece-se para gravar quando uma reunião começa.';

  @override
  String get meetingsRecordingCrumb => 'Gravando…';

  @override
  String get meetingRecordTitleHint => 'Título da reunião';

  @override
  String get meetingRecordTappingLabel => 'Captando:';

  @override
  String get meetingRecordMic => 'Microfone';

  @override
  String get meetingRecordSystemAudio => 'Áudio do sistema';

  @override
  String get meetingRecordPause => 'Pausar';

  @override
  String get meetingRecordResume => 'Retomar';

  @override
  String get meetingRecordStop => 'Parar e resumir';

  @override
  String get meetingRecordYourNotes => 'Suas notas';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Escreva enquanto escuta. Alguns fragmentos bastam — após parar, o agente os expande usando a transcrição.';

  @override
  String get meetingRecordLiveTranscript => 'Transcrição ao vivo';

  @override
  String get meetingRecordDecoding => 'decodificando no dispositivo';

  @override
  String get meetingRecordListening =>
      'Ouvindo… a fala aparecerá aqui em um ou dois segundos, marcada como Você / Outros.';

  @override
  String get meetingRecordPausedHint =>
      'Pausado — o áudio é ignorado até você retomar.';

  @override
  String get meetingRecordNotActive => 'Nenhuma gravação ativa.';

  @override
  String get meetingHudRecording => 'gravando';

  @override
  String get meetingHudPaused => 'pausado';

  @override
  String get meetingHudOpen => 'Abrir';

  @override
  String get meetingHudStop => 'Parar';

  @override
  String get meetingToolbarPopOut => 'Destacar';

  @override
  String get meetingToolbarHoldToStop =>
      'Mantenha pressionado para parar a gravação';

  @override
  String get meetingToolbarSemanticLabel => 'Barra de gravação de reunião';

  @override
  String get orchestrate => 'Orquestrar';

  @override
  String get messageFailed => 'Execução falhou';

  @override
  String get turnLimitReached =>
      'Limite de turnos atingido — responde para continuar';

  @override
  String get retried => 'Repetido';

  @override
  String replyingTo(String name) {
    return 'em resposta a $name';
  }

  @override
  String get transcriptThinking => 'Pensando…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Pensou por $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Fazendo edições…';

  @override
  String get transcriptStatusReadingFiles => 'Lendo arquivos…';

  @override
  String get transcriptStatusSearching => 'Pesquisando no código…';

  @override
  String get transcriptStatusRunningCommands => 'Executando comandos…';

  @override
  String get transcriptStatusResponding => 'Respondendo…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Executando $tool…';
  }

  @override
  String get transcriptInput => 'Entrada';

  @override
  String get transcriptOutput => 'Saída';

  @override
  String get transcriptErrorLabel => 'Erro';

  @override
  String get transcriptSandboxBlocked => 'O sandbox bloqueou uma ação';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Mostrar saída completa (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Mostrar todas as $count linhas';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Mostrando as primeiras $count linhas';
  }

  @override
  String get transcriptGrepNoMatches => 'Nenhuma correspondência';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches correspondências',
      one: '1 correspondência',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files arquivos',
      one: '1 arquivo',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Pessoa $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Renomear participante';

  @override
  String get meetingRenameSpeakerTitle => 'Renomear participante';

  @override
  String get meetingSpeakerNameLabel => 'Nome';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Entre os convidados desta reunião';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Aplicar a todos os blocos deste interlocutor';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Quando desativado, apenas a linha selecionada é renomeada.';

  @override
  String get meetingLinkEvent => 'Vincular a evento';

  @override
  String get meetingChangeEvent => 'Alterar evento';

  @override
  String get meetingLinkEventTitle => 'Vincular a um evento do calendário';

  @override
  String get meetingLinkEventSearchHint => 'Pesquisar eventos';

  @override
  String get meetingLinkEventEmpty => 'Nenhum evento do calendário por perto';

  @override
  String get meetingUnlinkEvent => 'Remover vínculo';

  @override
  String get calendarLinkExistingMeeting => 'Vincular a uma reunião existente';

  @override
  String get calendarLinkMeetingTitle => 'Vincular uma reunião';

  @override
  String get calendarLinkMeetingSearchHint => 'Pesquisar reuniões';

  @override
  String get calendarLinkMeetingEmpty => 'Nenhuma reunião para vincular';

  @override
  String get meetingRenameSpeakerFailed =>
      'Não foi possível renomear o participante';

  @override
  String get calendarLinkUpdateFailed =>
      'Não foi possível atualizar o vínculo com o calendário';

  @override
  String get rename => 'Renomear';

  @override
  String get notNow => 'Agora não';

  @override
  String get meetingSaveVoiceProfileTitle => 'Salvar perfil de voz?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Reconhecer $name automaticamente em reuniões futuras salvando a sua impressão de voz.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Perfil de voz salvo para $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Não foi possível salvar o perfil de voz';

  @override
  String get voiceProfilesSection => 'Perfis de voz';

  @override
  String get voiceProfilesDescription =>
      'Vozes salvas são reconhecidas automaticamente em reuniões futuras.';

  @override
  String get voiceProfilesEmpty =>
      'Ainda não há vozes salvas. Dê um nome a um participante na transcrição de uma reunião e escolha «Salvar perfil de voz».';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count amostras',
      one: '1 amostra',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Renomear perfil de voz';

  @override
  String get deleteVoiceProfileTitle => 'Excluir perfil de voz?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Parar de reconhecer $name? A impressão de voz salva será removida. Os nomes já aplicados em reuniões anteriores são mantidos.';
  }

  @override
  String get connectedLabel => 'Conectado';

  @override
  String get ideTabGeneral => 'Geral';

  @override
  String get ideTabExplorer => 'Explorador';

  @override
  String get ideTabSourceControl => 'Controlo de origem';

  @override
  String get generalSectionTodos => 'Tarefas';

  @override
  String get generalSectionGoals => 'Metas';

  @override
  String get goalRunStatusActive => 'Ativo';

  @override
  String get goalRunStatusPaused => 'Em pausa';

  @override
  String get goalRunStatusCompleted => 'Concluído';

  @override
  String get goalRunStatusFailed => 'Falhou';

  @override
  String get goalRunStatusCancelled => 'Cancelado';

  @override
  String get goalRunStatusBudgetExhausted => 'Orçamento esgotado';

  @override
  String get goalRunPause => 'Pausar meta';

  @override
  String get goalRunResume => 'Retomar meta';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Retomar · aumentar limite para $cap';
  }

  @override
  String get goalRunStop => 'Parar meta';

  @override
  String get generalSectionAgents => 'Agentes';

  @override
  String get generalSectionTerminals => 'Terminais';

  @override
  String get generalTodosEmpty => 'Sem tarefas';

  @override
  String agentsPanelStopChild(String title) {
    return 'Parar $title';
  }

  @override
  String get agentMessageKindQuestion => 'Pergunta';

  @override
  String get agentMessageKindAnswer => 'Resposta';

  @override
  String get agentMessageKindProgress => 'Progresso';

  @override
  String get agentMessageKindReport => 'Relatório';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Mensagem de $from para $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Abrir $title';
  }

  @override
  String get generalTerminalsEmpty => 'Nenhum terminal aberto';

  @override
  String get generalSectionBrowsers => 'Navegadores';

  @override
  String get generalSectionComputers => 'Computadores';

  @override
  String get generalBrowsersEmpty => 'Nenhum navegador aberto';

  @override
  String get generalComputersEmpty => 'Nenhum computador aberto';

  @override
  String get generalSectionPhones => 'Telemóveis';

  @override
  String get generalPhonesEmpty => 'Nenhum telemóvel aberto';

  @override
  String get pauseAgent => 'Pausar agente';

  @override
  String get resumeAgent => 'Retomar agente';

  @override
  String get agentCannotPause =>
      'Este agente não pode ser pausado — pare-o em vez disso.';

  @override
  String get goalClear => 'Limpar objetivo';

  @override
  String get undoLabelGoalClear => 'limpar objetivo';

  @override
  String get todoStatusPending => 'Não iniciado';

  @override
  String get todoStatusInProgress => 'Em andamento';

  @override
  String get todoStatusCompleted => 'Concluído';

  @override
  String get reorderTodo => 'Reordenar tarefa';

  @override
  String get focusTerminal => 'Focar terminal';

  @override
  String get focusMachine => 'Focar máquina';

  @override
  String get focusBrowser => 'Focar navegador';

  @override
  String get todoEditorTitle => 'Editar tarefas';

  @override
  String get todoEditorHint =>
      'Um item por linha. Use - [ ] para pendente, - [~] para em andamento, - [x] para concluído.';

  @override
  String get todoNeedsText => 'Adicione texto após o comando';

  @override
  String get todoNotFound => 'Nenhuma tarefa correspondente';

  @override
  String get todoCleared => 'Lista de tarefas limpa';

  @override
  String get todoNothingToCopy => 'Nada para copiar';

  @override
  String todoAdded(String content) {
    return 'Adicionado \"$content\"';
  }

  @override
  String todoStarted(String content) {
    return 'Iniciado \"$content\"';
  }

  @override
  String todoCompleted(String content) {
    return 'Concluído \"$content\"';
  }

  @override
  String todoRemoved(String content) {
    return 'Removido \"$content\"';
  }

  @override
  String todoCopied(int count) {
    return '$count itens copiados';
  }

  @override
  String todoImported(int count) {
    return '$count itens importados';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Comando de tarefa desconhecido \"$name\"';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Fechar aba';

  @override
  String get ideReopenClosedTab => 'Reabrir aba fechada';

  @override
  String get ideSplitEditor => 'Dividir editor';

  @override
  String get ideSplitRight => 'Dividir à direita';

  @override
  String get ideSplitDown => 'Dividir para baixo';

  @override
  String get ideSplitLeft => 'Dividir à esquerda';

  @override
  String get ideSplitUp => 'Dividir para cima';

  @override
  String get ideCloseGroup => 'Fechar grupo';

  @override
  String get ideCloseOthers => 'Fechar as outras';

  @override
  String get ideCloseToRight => 'Fechar à direita';

  @override
  String get ideCloseSaved => 'Fechar salvas';

  @override
  String get ideCloseAll => 'Fechar tudo';

  @override
  String get ideSplit => 'Dividir';

  @override
  String get ideToggleSidebar => 'Mostrar/ocultar barra lateral';

  @override
  String get ideNewTab => 'Abrir editor';

  @override
  String get ideNewTabMenu => 'Nova aba';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Revisar código ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Reverter alterações';

  @override
  String get ideRevertUntracked =>
      'Arquivos não rastreados não podem ser revertidos';

  @override
  String get ideRevertFailed =>
      'Não foi possível reverter os arquivos. A árvore de trabalho da conversa pode estar indisponível.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '1 arquivo',
    );
    return '$_temp0 não pôde(puderam) ser revertido(s) (não rastreado).';
  }

  @override
  String get ideSearchMatchCase => 'Diferenciar maiúsculas/minúsculas';

  @override
  String get ideSearchWholeWord => 'Palavra inteira';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Filtros de busca';

  @override
  String get ideSearchFilesToInclude => 'Arquivos a incluir';

  @override
  String get ideSearchFilesToExclude => 'Arquivos a excluir';

  @override
  String get ideNoOpenTabs => 'Sem abas abertas — use + para abrir';

  @override
  String get ideBrowserAddressHint => 'Digite um endereço ou pesquise';

  @override
  String get ideSimpleWebBrowser => 'Navegador web simples';

  @override
  String get ideWebBrowser => 'Navegador web';

  @override
  String get ideBrowserEnterUrl =>
      'Digite um URL na barra de endereço para começar a navegar';

  @override
  String get ideCodeServer => 'Editor';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Salvar alterações em $fileName?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Suas alterações serão perdidas se você não salvá-las.';

  @override
  String get ideDontSave => 'Não salvar';

  @override
  String get editorAutoSave => 'Salvamento automático';

  @override
  String get editorAutoSaveDescription =>
      'Salvar automaticamente as alterações no editor incorporado.';

  @override
  String get editorAutoSaveOff => 'Desativado';

  @override
  String get editorAutoSaveAfterDelay => 'Após um atraso';

  @override
  String get editorAutoSaveOnFocusChange => 'Ao mudar o foco';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server não está disponível neste servidor';

  @override
  String get ideCodeServerUnavailableHint =>
      'Instale o code-server (coder/code-server) no host do servidor e reabra o editor.';

  @override
  String get ideCodeServerInstalling => 'Preparando o editor…';

  @override
  String get ideCodeServerOpenInBrowser => 'Abrir editor no navegador';

  @override
  String get ideCodeServerError => 'Não foi possível abrir o editor';

  @override
  String get paneSuspendedCaption =>
      'Suspenso para economizar recursos — recarrega ao receber o foco';

  @override
  String get ideFolderLoadFailed => 'Não foi possível carregar esta pasta';

  @override
  String get ideFileSearchFailed => 'Não foi possível pesquisar arquivos';

  @override
  String get ideSearchInFiles => 'Pesquisar nos arquivos';

  @override
  String get ideNoContentMatches => 'Sem correspondências';

  @override
  String get ideSourceControlCreatePr => 'Criar pull request';

  @override
  String get ideSourceControlNoChanges => 'Sem alterações';

  @override
  String get noReposInConversation => 'Nenhum repositório nesta conversa';

  @override
  String get ideSourceControlNoSpace =>
      'Abra uma conversa para ver as suas alterações';

  @override
  String get ideFileLoading => 'Carregando…';

  @override
  String get ideFileBinary => 'Arquivo binário';

  @override
  String get mcpApprovalMode => 'Aprovação de ferramentas';

  @override
  String get mcpApprovalModeDescription =>
      'Quais ações das próprias ferramentas do Control Center, chamadas pelo endpoint MCP ou pelos seus agentes, rodam sem perguntar. Leituras são sempre permitidas; níveis superiores pedem confirmação. Servidores dentro de uma execução seguem a política de ações dessa execução.';

  @override
  String get mcpApprovalAlwaysAsk => 'Sempre perguntar';

  @override
  String get mcpApprovalWrite => 'Aprovar gravações';

  @override
  String get mcpApprovalYolo => 'Aprovar tudo';

  @override
  String get mcpReconnect => 'Reconectar';

  @override
  String get mcpStatusConnected => 'Conectado';

  @override
  String get mcpStatusConnecting => 'Conectando…';

  @override
  String get mcpStatusNeedsAuth => 'Requer autorização';

  @override
  String get mcpStatusFailed => 'Falhou';

  @override
  String get mcpStatusCircuitOpen => 'Em pausa';

  @override
  String get mcpStatusDisabled => 'Desativado';

  @override
  String get providersAndModels => 'Provedores e modelos';

  @override
  String get providersAndModelsDescription =>
      'Liste todos os provedores que o agente integrado pode usar — defina uma chave de API ou entre pelo navegador, veja os modelos e preços de cada provedor conectado e controle quais provedores este espaço de trabalho pode usar.';

  @override
  String get syncNow => 'Sincronizar';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Sincronização concluída — $applied aplicados, $failed com falha';
  }

  @override
  String syncNowFailed(String error) {
    return 'Falha na sincronização: $error';
  }

  @override
  String get denied => 'Negado';

  @override
  String get allowed => 'Permitido';

  @override
  String allowProviderSemantic(String provider) {
    return 'Permitir $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Ativado via $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output por 1M';
  }

  @override
  String contextTokens(String tokens) {
    return 'contexto $tokens';
  }

  @override
  String get subscriptionUsage => 'Uso da assinatura';

  @override
  String get subscriptionUsageUnavailable => 'Indisponível';

  @override
  String get subscriptionUsageExhausted => 'Quota esgotada';

  @override
  String get subscriptionUsageSignInRequired => 'Inicia sessão novamente';

  @override
  String get subscriptionUsageSignInExpired =>
      'Sessão expirada, renova-se na próxima execução';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% usado';
  }

  @override
  String resetsIn(String duration) {
    return 'Redefine em $duration';
  }

  @override
  String get feedbackHelpful => 'Isto foi útil';

  @override
  String get feedbackNotHelpful => 'Isto não foi útil';

  @override
  String get modeAgent => 'Agente';

  @override
  String get modePlan => 'Plano';

  @override
  String get modeReview => 'Revisão';

  @override
  String get modeOrchestrate => 'Orquestração';

  @override
  String get modeAgentDescription =>
      'Trabalha na própria tarefa: lê, edita arquivos e executa comandos.';

  @override
  String get modePlanDescription =>
      'Lê e propõe um plano para você aprovar. Não altera nada até você aprovar.';

  @override
  String get modeReviewDescription =>
      'Revisa o trabalho e informa as conclusões. Não altera nada.';

  @override
  String get modeOrchestrateDescription =>
      'Delega o trabalho a conversas filhas e as supervisiona. Não pode editar arquivos nem executar comandos.';

  @override
  String get editorTheme => 'Tema do editor';

  @override
  String get editorThemeDescription =>
      'Importe um tema de cores do VS Code para que o diff e o editor incorporados combinem com o seu IDE.';

  @override
  String get editorThemePasteHint =>
      'Cole o conteúdo de um ficheiro de tema de cores do VS Code';

  @override
  String get editorThemeImported => 'Tema importado';

  @override
  String get editorThemeInvalid => 'Isto não parece um tema VS Code válido';

  @override
  String get importTheme => 'Importar tema';

  @override
  String get clearTheme => 'Limpar tema';

  @override
  String get openInDiffViewer => 'Abrir no visualizador de diff';

  @override
  String get shellCommand => 'Comando';

  @override
  String get shellOutput => 'Saída';

  @override
  String get revertToHere => 'Voltar para aqui';

  @override
  String get revertConfirmBody =>
      'Ocultar as mensagens após este ponto e reverter as alterações de ficheiros do agente para este turno? Pode desfazer isto.';

  @override
  String get revert => 'Reverter';

  @override
  String get revertedToHere => 'Revertido para este ponto';

  @override
  String get nothingToRevert => 'Nada para reverter';

  @override
  String get undoRevert => 'Desfazer reversão';

  @override
  String get revertUndone => 'Reversão desfeita';

  @override
  String get systemBehavior => 'Comportamento do sistema';

  @override
  String get keepAwakeTitle =>
      'Manter o computador ativo enquanto os agentes trabalham';

  @override
  String get keepAwakeOnSubtitle =>
      'O computador não entrará em suspensão enquanto um agente estiver a trabalhar';

  @override
  String get keepAwakeOffSubtitle =>
      'O computador pode entrar em suspensão mesmo enquanto um agente está a trabalhar';

  @override
  String get spaces => 'Espaços';

  @override
  String get spacesHomeDescription =>
      'Escolha um espaço na lista ou inicie um novo.';

  @override
  String get noSpacesYet => 'Ainda não há espaços';

  @override
  String get newSpace => 'Novo espaço';

  @override
  String get spaceName => 'Nome do espaço';

  @override
  String get spaceReposHint => 'Repos a incluir';

  @override
  String get newSpaceFolder => 'Nova pasta';

  @override
  String get folderName => 'Nome da pasta';

  @override
  String get spaceFolderNone => 'Nenhuma pasta';

  @override
  String get spaceFolderField => 'Pasta';

  @override
  String get renameSpaceFolder => 'Renomear pasta';

  @override
  String get deleteSpaceFolder => 'Excluir pasta';

  @override
  String get moveSpaceToFolder => 'Mover para uma pasta';

  @override
  String get removeSpaceFromFolder => 'Remover da pasta';

  @override
  String get spaceFolderActions => 'Ações da pasta';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Excluir espaços permanentemente remove suas mensagens e diretórios de trabalho para todos. Essa ação não pode ser desfeita.';

  @override
  String get deleteSpacesInFolder =>
      'Excluir permanentemente os espaços desta pasta';

  @override
  String get deleteFolderAndSpaces => 'Excluir pasta e espaços';

  @override
  String get keepSpacesInFolder =>
      'Caso contrário, os espaços ficarão fora de qualquer pasta.';

  @override
  String get noSpaceFoldersYet => 'Ainda não há pastas';

  @override
  String get spaceFolderPin => 'Fixar pasta';

  @override
  String get spaceFolderUnpin => 'Desafixar pasta';

  @override
  String get spaceFolderCustomize => 'Personalizar…';

  @override
  String get spaceFolderCustomizeTitle => 'Personalizar pasta';

  @override
  String get spaceFolderIconKindIcon => 'Ícone';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monograma';

  @override
  String get spaceFolderEmojiHint => 'Digite ou cole um emoji';

  @override
  String get spaceFolderMonogramHint => 'Uma a três letras';

  @override
  String get spaceFolderRemoveIcon => 'Remover ícone';

  @override
  String get spaceFolderNoIconsMatch => 'Nenhum ícone corresponde';

  @override
  String get spaceFolderColor => 'Cor';

  @override
  String get spaceFolderColorNeutral => 'Padrão';

  @override
  String get spaceFolderColorRed => 'Vermelho';

  @override
  String get spaceFolderColorOrange => 'Laranja';

  @override
  String get spaceFolderColorAmber => 'Âmbar';

  @override
  String get spaceFolderColorGreen => 'Verde';

  @override
  String get spaceFolderColorTeal => 'Verde-azulado';

  @override
  String get spaceFolderColorBlue => 'Azul';

  @override
  String get spaceFolderColorPurple => 'Roxo';

  @override
  String get spaceFolderColorPink => 'Rosa';

  @override
  String get spaceFolderPinnedTooltip => 'Fixada';

  @override
  String get spaceFolderSharedTooltip => 'Compartilhada';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Compartilhar “$name”';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Privada até você compartilhá-la. As pessoas com quem você a compartilhar podem abrir os espaços dentro dela, na medida em que o acesso delas aos repositórios permitir.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Todos neste espaço de trabalho veem esta pasta';

  @override
  String get spaceFolderShareAddPerson => 'Adicionar pessoa';

  @override
  String get spaceFolderShareRole => 'Função';

  @override
  String get sidebarMoveUp => 'Mover para cima';

  @override
  String get sidebarMoveDown => 'Mover para baixo';

  @override
  String get spaceSortTooltip => 'Ordenar espaços';

  @override
  String get spaceSortSection => 'Ordenar por';

  @override
  String get spaceSortLastUserMessage => 'Última mensagem do usuário';

  @override
  String get spaceSortCreatedAt => 'Criado em';

  @override
  String get spaceSortManual => 'Manual';

  @override
  String get spaceFolderDenied => 'Você não pode alterar esta pasta.';

  @override
  String get spaceFolderLocked =>
      'Somente quem pode editar esta pasta ou compartilhar o espaço pode tirá-lo dela.';

  @override
  String get spaceFolderNeedsShare =>
      'Mover este espaço mudaria quem pode lê-lo. Somente quem pode compartilhar o espaço pode fazer isso.';

  @override
  String get spaceFolderActionFailed => 'Não foi possível atualizar a pasta.';

  @override
  String get ideSourceControl => 'Controlo de código-fonte';

  @override
  String get stagedChanges => 'Alterações preparadas';

  @override
  String get changes => 'Alterações';

  @override
  String get stageFile => 'Preparar';

  @override
  String get unstageFile => 'Remover dos preparados';

  @override
  String get stageAll => 'Preparar todas as alterações';

  @override
  String get unstageAll => 'Remover tudo dos preparados';

  @override
  String get stageChangesToCommit => 'Prepare alterações para confirmar';

  @override
  String get syncToPrHead => 'Obter os commits mais recentes da PR';

  @override
  String get syncedToPrHead =>
      'Sincronizado com os commits mais recentes da PR';

  @override
  String get syncPrHeadDirty =>
      'Confirme ou descarte as suas alterações antes de sincronizar';

  @override
  String get syncPrHeadFailed => 'Não foi possível sincronizar com a PR';

  @override
  String get spaceLabel => 'Espaço';

  @override
  String get keybindingNewSpace => 'Novo espaço';

  @override
  String get jumpToLatest => 'Ir para o mais recente';

  @override
  String get streaming => 'Transmitindo';

  @override
  String get newMessages => 'Novo';

  @override
  String get copyLink => 'Copiar link';

  @override
  String get linkCopied => 'Link copiado';

  @override
  String get agentResponding => 'Agente respondendo';

  @override
  String get agentFinished => 'Agente concluído';

  @override
  String get providerSignOut => 'Terminar sessão';

  @override
  String get providerWaitingForDeviceCode =>
      'A aguardar que confirmes o código no navegador…';

  @override
  String get providerDeviceCodeHint =>
      'Verifica se este código corresponde ao mostrado no navegador e depois aprova.';

  @override
  String get providerPlanUsageLoading => 'A verificar a utilização do plano…';

  @override
  String get providerPlanUsageUnavailable =>
      'Este plano não comunicou a utilização.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Remover a chave de API de $provider?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'A chave guardada é eliminada e não poderá voltar a ser mostrada. Os agentes que usam modelos $provider deixam de funcionar até colares uma nova.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Remover $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'O fornecedor e a respetiva chave guardada são eliminados. Os agentes fixados nos seus modelos deixam de funcionar.';
  }

  @override
  String get providerApiKeyHint => 'Cole uma chave de API';

  @override
  String get providerApiKeyStoredHint =>
      'Cola outra chave de API para a adicionar';

  @override
  String get providerAddAnotherAccount => 'Adicionar outra conta';

  @override
  String get providerActiveBadge => 'Ativa';

  @override
  String get providerSignInExpired => 'Sessão expirada';

  @override
  String get providerOauthAccountFallback => 'Conta OAuth';

  @override
  String get providerApiKeyFallback => 'Chave de API';

  @override
  String get providerRemoveCredentialConfirmTitle => 'Remover esta credencial?';

  @override
  String get providerSignOutAccountConfirmTitle =>
      'Terminar sessão desta conta?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Os agentes que usam $provider recorrem às suas outras chaves e contas. Se não restar nenhuma, param até adicionares uma.';
  }

  @override
  String get providerBaseUrlHint => 'URL base (opcional)';

  @override
  String get addProvider => 'Adicionar fornecedor';

  @override
  String get noCustomProviders => 'Ainda não há fornecedores personalizados.';

  @override
  String get providerNameLabel => 'Nome';

  @override
  String get apiTypeLabel => 'Tipo de API';

  @override
  String get providerBaseUrlLabel => 'URL base';

  @override
  String get providerApiKeyOptionalHint => 'Chave de API (opcional)';

  @override
  String get dialectOpenAiCompatible => 'Compatível com OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Compatível com Anthropic';

  @override
  String get removeProviderTooltip => 'Remover fornecedor';

  @override
  String get providerLogInWithBrowser => 'Entrar pelo navegador';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Entrar em $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Falha no login: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Aguardando sua autorização no navegador…';

  @override
  String get providerPasteCodeHint => 'Ou cole o código do seu navegador';

  @override
  String get providerCompleteLogin => 'Concluir';

  @override
  String get providerConnectedApiKey => 'Conectado via chave de API';

  @override
  String get providerConnectedOauth => 'Conectado';

  @override
  String providerConnectedAccount(String account) {
    return 'Conectado · $account';
  }

  @override
  String get providerLocalReady => 'Local · pronto';

  @override
  String get providerNotConnected => 'Não conectado';

  @override
  String get preparingWorkspace => 'Preparando espaço de trabalho…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Executando tarefas do worktree de $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Clonando $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Obtendo a pull request em $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Configurando o agente $agent…';
  }

  @override
  String get workspacePrepFailed => 'Falha ao preparar';

  @override
  String get workspacePrepStopped => 'Preparação interrompida';

  @override
  String get stopWorkspacePrep => 'Parar a preparação';

  @override
  String get stopWorkspacePrepTooltip =>
      'Parar a preparação deste espaço de trabalho';

  @override
  String get stopWorkspacePrepConfirm =>
      'Parar a preparação deste espaço de trabalho? A clonagem em curso é descartada — podes recomeçá-la aqui.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count mensagem(s) enviada(s) quando pronto';
  }

  @override
  String get membersNav => 'Membros';

  @override
  String get membersSettingsDescription =>
      'Pessoas com acesso a este espaço de trabalho: lista, convites e trilha de auditoria';

  @override
  String get memberRosterLabel => 'Lista de membros';

  @override
  String get memberRepoAccessAction => 'Acesso aos repositórios';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Acesso aos repositórios de $name';
  }

  @override
  String get roleOwner => 'Proprietário';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Membro';

  @override
  String get roleViewer => 'Observador';

  @override
  String get roleGuest => 'Convidado';

  @override
  String get removeMemberTitle => 'Remover membro';

  @override
  String removeMemberConfirm(String name) {
    return 'Remover $name deste espaço de trabalho? O acesso é perdido imediatamente.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name é o único proprietário de $count documentos. Escolha quem assume os documentos.',
      one:
          '$name é o único proprietário de 1 documento. Escolha quem assume o documento.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Novo proprietário';

  @override
  String get removeMemberCheckFailed =>
      'Não foi possível verificar quais documentos este membro possui.';

  @override
  String get transferOwnershipAction => 'Transferir a propriedade';

  @override
  String get transferOwnershipTitle => 'Transferir a propriedade';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Tornar $name o proprietário deste espaço de trabalho? Você passa a ser administrador. Só um proprietário pode eliminar o espaço de trabalho ou alterar o papel de outro administrador.';
  }

  @override
  String get transferOwnershipCta => 'Transferir';

  @override
  String get auditTrailLabel => 'Registo de auditoria das autorizações';

  @override
  String get auditTrailDescription =>
      'Cada permissão e cada recusa, encadeadas por hash: uma entrada alterada ou eliminada é detetável.';

  @override
  String get auditVerifyChain => 'Verificar a cadeia';

  @override
  String auditChainIntact(int count) {
    return 'Cadeia intacta — $count entradas verificadas';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Cadeia quebrada na entrada $seq: $reason';
  }

  @override
  String get auditEmpty => 'Ainda não há decisões registadas.';

  @override
  String get auditDenied => 'Recusado';

  @override
  String get auditAllowed => 'Permitido';

  @override
  String auditOnBehalfOf(String user) {
    return 'para $user';
  }

  @override
  String get policyTemplatesLabel => 'Modelos de política';

  @override
  String get policyTemplatesDescription =>
      'Aplique uma postura inicial ou transfira-a entre espaços de trabalho.';

  @override
  String get policyTemplateStrict => 'Estrita';

  @override
  String get policyTemplateBalanced => 'Equilibrada';

  @override
  String get policyTemplatePermissive => 'Permissiva';

  @override
  String get policyTemplateApply => 'Aplicar';

  @override
  String policyTemplateApplied(int count) {
    return '$count regras aplicadas';
  }

  @override
  String get policyExport => 'Copiar a política';

  @override
  String get policyExported => 'Política copiada para a área de transferência';

  @override
  String get policyImport => 'Colar a política';

  @override
  String policyImported(int count) {
    return '$count regras importadas';
  }

  @override
  String get approveAndRemember => 'Aprovar durante 8 horas';

  @override
  String get approveAndRememberTooltip =>
      'Aprova esta ação e deixa de perguntar por ações semelhantes neste espaço durante 8 horas. Expira sozinha.';

  @override
  String get unknownUserLabel => 'Usuário desconhecido';

  @override
  String get inviteMember => 'Convidar membro';

  @override
  String get inviteRepoAccessHeader => 'Acesso aos repositórios';

  @override
  String get inviteRepoAccessExplainer =>
      'Apenas os repositórios marcados são compartilhados com o convidado, no nível escolhido. Todo o resto permanece oculto.';

  @override
  String get grantLevelRead => 'Leitura';

  @override
  String get grantLevelReview => 'Revisão';

  @override
  String get grantLevelWrite => 'Escrita';

  @override
  String get inviteExpiryLabel => 'Expira em';

  @override
  String get expiryOneDay => '1 dia';

  @override
  String get expirySevenDays => '7 dias';

  @override
  String get expiryThirtyDays => '30 dias';

  @override
  String get createInviteAction => 'Criar convite';

  @override
  String get inviteOneTimeCodeLabel => 'Código de uso único';

  @override
  String get inviteCodeShownOnce =>
      'Este código é exibido apenas uma vez — copie-o agora.';

  @override
  String get inviteLinkLabel => 'Link de convite';

  @override
  String get inviteRedeemHint =>
      'Compartilhe o código com o convidado; ele o resgatará com a URL do seu servidor.';

  @override
  String get inviteScanQr => 'Ou escaneie para resgatar';

  @override
  String get inviteLoopbackWarningTitle =>
      'O convite aponta para um endereço local';

  @override
  String get inviteLoopbackWarningBody =>
      'Colaboradores em outras máquinas não poderão acessar este servidor. Inicie um túnel (Configurações → Integrações → Compartilhar este servidor) ou conecte-se à sua rede para que usuários externos possam se conectar.';

  @override
  String get inviteStatusOpen => 'Aberto';

  @override
  String get inviteStatusUsed => 'Usado';

  @override
  String get inviteStatusRevoked => 'Revogado';

  @override
  String get inviteStatusExpired => 'Expirado';

  @override
  String inviteCreatedTime(String time) {
    return 'Criado $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'expira em $date';
  }

  @override
  String get noActivityYet => 'Nenhuma atividade ainda';

  @override
  String get couldNotLoadMembers => 'Não foi possível carregar os membros';

  @override
  String get couldNotLoadInvites => 'Não foi possível carregar os convites';

  @override
  String get couldNotLoadActivity => 'Não foi possível carregar a atividade';

  @override
  String get yourDevices => 'Seus dispositivos';

  @override
  String get yourDevicesDescription =>
      'Clientes pareados com a sua conta neste servidor.';

  @override
  String get noOwnDevices => 'Nenhum dispositivo pareado com a sua conta ainda';

  @override
  String get renameDeviceTitle => 'Renomear dispositivo';

  @override
  String get revokeDeviceTitle => 'Revogar dispositivo';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Revogar $label? Ele é desconectado imediatamente e não pode mais acessar este servidor.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Pareado $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Visto pela última vez $time';
  }

  @override
  String get deviceNeverSeen => 'Nunca conectado';

  @override
  String get deviceAwaitingApproval => 'Aguardando aprovação';

  @override
  String get profileSectionLabel => 'Perfil';

  @override
  String get displayNameLabel => 'Nome de exibição';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get gitAuthorNameLabel => 'Nome do autor no git';

  @override
  String get gitAuthorEmailLabel => 'E-mail do autor no git';

  @override
  String get profileSaved => 'Perfil salvo';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Inativo';

  @override
  String get presenceTyping => 'Digitando…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Quem está online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Ativar não perturbe';

  @override
  String get dndTooltipOff => 'Desativar não perturbe';

  @override
  String get startPresenting => 'Iniciar apresentação';

  @override
  String get stopPresenting => 'Encerrar apresentação';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name está apresentando';
  }

  @override
  String get spotlightLeave => 'Sair';

  @override
  String typingIndicator(String name) {
    return '$name está digitando…';
  }

  @override
  String get ideTabNotes => 'Notas';

  @override
  String get ideSidebarAllViews => 'Todas as vistas';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Todas as vistas ($count ocultas)';
  }

  @override
  String get ideSidebarPinView => 'Fixar na barra lateral';

  @override
  String get ideSidebarUnpinView => 'Desafixar da barra lateral';

  @override
  String get notesEmptyHint =>
      'Adicione uma nota para quem retomar esta conversa…';

  @override
  String get notesEditTooltip => 'Editar nota';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Atualizado por $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name está editando';
  }

  @override
  String get notesSaveFailed => 'Não foi possível salvar a nota';

  @override
  String get reactionAddTooltip => 'Adicionar reação';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Reagir com $emoji';
  }

  @override
  String get reactionThumbsUp => 'Polegar para cima';

  @override
  String get reactionThumbsDown => 'Polegar para baixo';

  @override
  String get reactionLaugh => 'Riso';

  @override
  String get reactionHooray => 'Viva';

  @override
  String get reactionConfused => 'Confuso';

  @override
  String get reactionHeart => 'Coração';

  @override
  String get reactionRocket => 'Foguete';

  @override
  String get reactionEyes => 'Olhos';

  @override
  String get commentReact => 'Reagir';

  @override
  String get commentResolveThread => 'Resolver fio';

  @override
  String get commentReopenThread => 'Reabrir fio';

  @override
  String get commentCopyLink => 'Copiar link do comentário';

  @override
  String get commentCopyMarkdown => 'Copiar como Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Copiar fio como Markdown';

  @override
  String get commentCopyPrompt => 'Copiar como prompt';

  @override
  String get commentCopyThreadPrompt => 'Copiar fio como prompt';

  @override
  String get commentSendToAgent => 'Enviar ao agente';

  @override
  String get commentDelete => 'Excluir comentário';

  @override
  String get commentEdit => 'Editar comentário';

  @override
  String get commentActions => 'Ações do comentário';

  @override
  String get commentDeleteTitle => 'Excluir este comentário?';

  @override
  String get commentDeleteBody => 'Ele é removido do pull request.';

  @override
  String get commentSentToAgent => 'Enviado ao agente';

  @override
  String get commentSendFailed =>
      'Não foi possível enviar este comentário a um agente';

  @override
  String get commentDeleteFailed => 'Não foi possível excluir este comentário';

  @override
  String get autonomyDialLabel => 'Autonomia';

  @override
  String get autonomyProposeOnly => 'Somente propor';

  @override
  String get autonomyActWithApproval => 'Agir com aprovação';

  @override
  String get autonomyActFreely => 'Agir livremente';

  @override
  String get autonomyDefaultOption => 'Padrão';

  @override
  String get checkerLabel => 'Verificador';

  @override
  String get checkerNone => 'Nenhum';

  @override
  String get checkerCaption =>
      'O verificador revisa as execuções concluídas de outros agentes.';

  @override
  String get takeoverTooltip => 'Assumir o controle do worktree';

  @override
  String get takeoverBannerSelf =>
      'Você assumiu o controle do worktree desta conversa';

  @override
  String takeoverBannerOther(String name) {
    return '$name assumiu o controle do worktree desta conversa';
  }

  @override
  String get handBackButton => 'Devolver o controle';

  @override
  String get handBackDialogTitle => 'Devolver o controle do worktree';

  @override
  String get handBackDialogNoteHint => 'Nota opcional para o agente…';

  @override
  String takeoverFailed(String message) {
    return 'Não foi possível assumir o controle: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Não foi possível devolver o controle: $message';
  }

  @override
  String get planReject => 'Rejeitar';

  @override
  String get recentLabel => 'Recente';

  @override
  String get cheatSheetTitle => 'Atalhos de teclado';

  @override
  String get cheatSheetGlobal => 'Global';

  @override
  String get cheatSheetThisScreen => 'Esta tela';

  @override
  String get cheatSheetReservedInBrowser => 'Reservado pelo navegador';

  @override
  String get keybindingCheatSheet => 'Atalhos de teclado';

  @override
  String get keybindingUndo => 'Desfazer';

  @override
  String get keybindingRedo => 'Refazer';

  @override
  String get undone => 'Desfeito';

  @override
  String get redone => 'Refeito';

  @override
  String get undoFailed => 'Não foi possível desfazer';

  @override
  String get undoLabelTicketEdit => 'edição de ticket';

  @override
  String get undoLabelMessageEdit => 'edição de mensagem';

  @override
  String get undoLabelTodoStatus => 'status da tarefa';

  @override
  String get inboxTitle => 'Caixa de entrada';

  @override
  String get inboxReview => 'Revisar';

  @override
  String get inboxOpen => 'Abrir';

  @override
  String get inboxAllCaughtUp => 'Você está em dia';

  @override
  String get inboxGitHubDownTitle => 'O GitHub pode estar fora do ar';

  @override
  String inboxGitHubDownBody(String status) {
    return 'O GitHub está relatando: $status. Podem faltar pull requests nesta lista em vez de estarem realmente concluídas.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Não foi possível confirmar sua conta do GitHub';

  @override
  String get inboxGitHubIdentityBody =>
      'A caixa de entrada é organizada por quem você é no GitHub. Até isso carregar, a lista continua vazia, mesmo com pull requests esperando por você.';

  @override
  String get inboxSeverityBlocking => 'Bloqueado';

  @override
  String get inboxSeverityWaiting => 'Aguardando';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Falha na sincronização';

  @override
  String get inboxNeedsYourAttention => 'Precisa da sua atenção';

  @override
  String get inboxSectionNeedsYourReview => 'Aguardando sua revisão';

  @override
  String get inboxSectionReturnedToYou => 'Devolvidas a você';

  @override
  String get inboxSectionApproved => 'Aprovadas';

  @override
  String get inboxSectionDrafts => 'Rascunhos';

  @override
  String get inboxSectionWaitingForReviewers => 'Aguardando revisores';

  @override
  String get inboxSectionMergingAndMerged =>
      'Em merge e mescladas recentemente';

  @override
  String get inboxSectionWaitingForAuthor => 'Aguardando o autor';

  @override
  String get inboxColumnTitle => 'Título';

  @override
  String get inboxColumnChanges => 'Alterações';

  @override
  String get inboxColumnUpdated => 'Atualizado';

  @override
  String get inboxReviewApproved => 'Aprovada';

  @override
  String get inboxReviewChangesRequested => 'Alterações solicitadas';

  @override
  String get inboxHeroSubtitle =>
      'Cada pull request que envolve você, ordenado pelo que vem a seguir.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests precisam da sua revisão',
      one: '1 pull request precisa da sua revisão',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devolvidas a você',
      one: '1 devolvida a você',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Essa alteração não foi salva e foi revertida';

  @override
  String get offlinePendingLabel => 'pendente';

  @override
  String get offlineSyncingLabel => 'sincronizando';

  @override
  String get copyLinkLabel => 'Copiar link desta página';

  @override
  String get agentsSectionLabel => 'Agentes';

  @override
  String get fleetWorkersTitle => 'Trabalhadores';

  @override
  String get fleetWorkersSubtitle =>
      'Máquinas disponíveis para executar trabalhos';

  @override
  String get fleetJobsTitle => 'Trabalhos';

  @override
  String get fleetJobsSubtitle => 'Trabalho distribuído pela frota';

  @override
  String get fleetNoWorkers =>
      'Ainda não há trabalhadores — uma segunda máquina executando `cc_worker --server <url>` entra na frota.';

  @override
  String get fleetNoJobs => 'Sem trabalhos.';

  @override
  String get fleetError => 'Não foi possível carregar a frota';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count núcleos',
      one: '1 núcleo',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Sinal $time';
  }

  @override
  String get fleetNoHeartbeat => 'Ainda sem sinal';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Último erro: $error';
  }

  @override
  String get fleetDrain => 'Drenar';

  @override
  String get fleetResume => 'Retomar';

  @override
  String get fleetRevoke => 'Revogar';

  @override
  String get fleetRemove => 'Remover';

  @override
  String get fleetRevokeTitle => 'Revogar o trabalhador?';

  @override
  String fleetRevokeBody(String name) {
    return 'Revogar $name? A sessão termina e os trabalhos ativos são reatribuídos.';
  }

  @override
  String get fleetRemoveTitle => 'Remover o trabalhador?';

  @override
  String fleetRemoveBody(String name) {
    return 'Remover $name da frota? Isto exclui o seu registo.';
  }

  @override
  String get fleetActionFailed => 'A ação falhou';

  @override
  String get fleetJobUnassigned => 'Não atribuído';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max tentativas';
  }

  @override
  String get fleetPlacementReasons => 'Decisões de alocação';

  @override
  String get fleetNoPlacements => 'Ainda não há decisões de alocação.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Drenando';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Incompatível';

  @override
  String get fleetStatusRevoked => 'Revogado';

  @override
  String get fleetJobStatusQueued => 'Em fila';

  @override
  String get fleetJobStatusRunning => 'Em execução';

  @override
  String get fleetJobStatusSucceeded => 'Concluído';

  @override
  String get fleetJobStatusFailed => 'Falhou';

  @override
  String get fleetJobStatusCancelled => 'Cancelado';

  @override
  String get evalsNoSuites => 'Ainda não há suítes de avaliação.';

  @override
  String get evalsError => 'Não foi possível carregar as avaliações';

  @override
  String get evalsStarterBadge => 'Inicial';

  @override
  String evalsDefaultBatch(int count) {
    return 'Lote padrão de $count';
  }

  @override
  String get evalsRecentRuns => 'Execuções recentes';

  @override
  String get evalsNoRuns => 'Ainda não há execuções.';

  @override
  String get evalsPassRate => 'Taxa de aprovação';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'por $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Avaliação concluída — $rate aprovado';
  }

  @override
  String get evalsRunFailed => 'Não foi possível executar a suíte';

  @override
  String get evalsRun => 'Executar';

  @override
  String get evalsStatusQueued => 'Em fila';

  @override
  String get evalsStatusRunning => 'Em execução';

  @override
  String get evalsStatusPassed => 'Aprovado';

  @override
  String get evalsStatusFailed => 'Falhou';

  @override
  String get bannerCalendarReconnect => 'Reconectar';

  @override
  String get bannerView => 'Ver';

  @override
  String get soundscapeTitle => 'Paisagens sonoras';

  @override
  String get soundscapePlay => 'Reproduzir';

  @override
  String get soundscapePause => 'Pausar';

  @override
  String get soundscapeMoodLabel => 'Ambiente';

  @override
  String get soundscapeMoodFocus => 'Concentração';

  @override
  String get soundscapeMoodRelax => 'Relaxamento';

  @override
  String get soundscapeMoodSleep => 'Sono';

  @override
  String get soundscapeMoodRise => 'Ascensão';

  @override
  String get soundscapeVolumeLabel => 'Volume';

  @override
  String get soundscapeTuneLabel => 'Ajuste';

  @override
  String get soundscapeTuneMellow => 'Suave';

  @override
  String get soundscapeTuneBright => 'Brilhante';

  @override
  String get soundscapeTuneEnergetic => 'Energético';

  @override
  String get soundscapeTuneSpacy => 'Espacial';

  @override
  String get soundscapeTuneResetHint => 'Toque duas vezes para redefinir';

  @override
  String get soundscapeSceneLabel => 'A reproduzir agora';

  @override
  String get soundscapeSceneLoading => 'A ajustar o ambiente…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees °C';
  }

  @override
  String get soundscapeLocationLabel => 'Localização';

  @override
  String get soundscapeLocationDetecting => 'A detetar a localização…';

  @override
  String get soundscapeLocationAutoNote =>
      'A localização vem deste dispositivo.';

  @override
  String get soundscapeRefreshWeather => 'Atualizar meteorologia';

  @override
  String get soundscapeAutoStartLabel => 'Iniciar com o modo de concentração';

  @override
  String get soundscapeAutoStartDescription =>
      'Reproduzir uma paisagem sonora automaticamente quando inicia uma sessão de concentração.';

  @override
  String get soundscapeReturnToApp => 'Voltar à aplicação';

  @override
  String get soundscapePopOut => 'Destacar o leitor';

  @override
  String get discussion => 'Discussão';

  @override
  String get chat => 'Chat';

  @override
  String get saving => 'Salvando…';

  @override
  String get saved => 'Salvo';

  @override
  String get saveFailed => 'Falha ao salvar';

  @override
  String get commitAndPush => 'Confirmar e enviar';

  @override
  String get commit => 'Confirmar';

  @override
  String get commitAmend => 'Confirmar (emendar)';

  @override
  String get commitAndSync => 'Confirmar e sincronizar';

  @override
  String get scmSyncChanges => 'Sincronizar alterações';

  @override
  String get scmPublishBranch => 'Publicar ramo';

  @override
  String get scmSyncFailed => 'Falha ao sincronizar';

  @override
  String get scmSyncDirty =>
      'Confirme ou descarte as alterações antes de sincronizar';

  @override
  String get scmSynced => 'Sincronizado';

  @override
  String get scmPushRefused => 'O push foi recusado';

  @override
  String get scmPulledPushRefused => 'Baixado, mas o push foi recusado';

  @override
  String get scmPushRefusedHint => 'O remoto ou um hook recusou a atualização';

  @override
  String get scmSelectBranch => 'Selecionar um ramo para checkout';

  @override
  String get scmCreateBranch => 'Criar ramo novo…';

  @override
  String get scmCreateBranchFrom => 'Criar ramo novo a partir de…';

  @override
  String get scmCheckoutDetached => 'Checkout desanexado…';

  @override
  String get scmBranchName => 'Nome do ramo';

  @override
  String get scmCreateBranchTitle => 'Criar ramo';

  @override
  String scmFromRef(String ref) {
    return 'A partir de ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Não foi possível mudar de ramo';

  @override
  String get scmCheckoutDirty =>
      'Faça commit ou descarte as alterações antes de mudar de ramo';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Mudou para ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Desanexado em ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'HEAD desanexado';

  @override
  String get scmNoBranches => 'Nenhum ramo correspondente';

  @override
  String get scmBranches => 'Ramos';

  @override
  String get scmRemoteBranches => 'Ramos remotos';

  @override
  String get scmTags => 'Etiquetas';

  @override
  String get scmPickStartPoint => 'Selecionar um ponto de partida';

  @override
  String get scmSwitchBranch => 'Mudar de ramo';

  @override
  String get scmPullConflictTitle => 'O pull causaria um conflito';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Trazer $count commits para ⁨$branch⁩ entraria em conflito com o trabalho nesta cópia.';
  }

  @override
  String get scmAskAi => 'Pedir à IA';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Traga ⁨$branch⁩ em ⁨$repo⁩. Está $count commits atrás do upstream e o pull entra em conflito com o trabalho local. Resolva os conflitos e conclua o pull.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Mensagem ($shortcut para confirmar em “$branch”)';
  }

  @override
  String get committed => 'Confirmado';

  @override
  String get commitAmended => 'Confirmação emendada';

  @override
  String get commitFailed => 'Falha ao confirmar';

  @override
  String get moreCommitActions => 'Mais ações de confirmação';

  @override
  String get sourceControl => 'Controle de versão';

  @override
  String get openInEditor => 'Abrir no editor';

  @override
  String get regexTesterTitle => 'Testar expressão regular';

  @override
  String get regexTesterHint => 'Digite um exemplo';

  @override
  String get regexMatch => 'Correspondência';

  @override
  String get regexNoMatch => 'Sem correspondência';

  @override
  String get regexInvalidPattern => 'Padrão inválido';

  @override
  String get symbolLookupNone =>
      'Nenhuma definição no índice ou neste pull request';

  @override
  String get symbolLookupInDiff => 'Encontrado neste pull request';

  @override
  String get symbolLookupFromBase =>
      'Do checkout base — o worktree deste PR ainda não está indexado';

  @override
  String get symbolImplementations => 'Implementações';

  @override
  String symbolCallersCount(int count) {
    return '$count chamadores';
  }

  @override
  String get commitMessageHint => 'Mensagem de commit';

  @override
  String get pushedToPr => 'Enviado para a PR';

  @override
  String get pushFailed => 'Falha no push';

  @override
  String get reviewFindings => 'Constatações';

  @override
  String get treeLabel => 'Árvore';

  @override
  String get diffViewSettings => 'Configurações de visualização do diff';

  @override
  String get splitViewLabel => 'Dividida';

  @override
  String get unifiedViewLabel => 'Unificada';

  @override
  String get wrapLines => 'Quebrar linhas';

  @override
  String get shiftClickSelectRange =>
      'Shift-clique para selecionar um intervalo';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '1 arquivo',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'PR pequeno — $files, ~$minutes min de revisão';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'PR médio — $files, reserve ~$minutes min de revisão';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'PR grande — $files, considere dividi-lo antes da revisão';
  }

  @override
  String get searchInFiles => 'Pesquisar em arquivos';

  @override
  String get showFileList => 'Mostrar lista de arquivos';

  @override
  String get searchInFilesHintField => 'Pesquisar em arquivos…';

  @override
  String get searchInFilesHint => 'Pesquisar nos arquivos do pull request';

  @override
  String get searchInWholeRepo => 'Pesquisar no repositório inteiro';

  @override
  String get searchInThisPullRequest => 'Pesquisar neste pull request';

  @override
  String get searchNoResults => 'Nenhum resultado';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files arquivos',
      one: '1 arquivo',
    );
    return '$_temp0 em $_temp1';
  }

  @override
  String get discardChangesTitle => 'Descartar alterações?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '1 arquivo',
    );
    return 'Redefinir $_temp0 para HEAD? Isso não pode ser desfeito.';
  }

  @override
  String get discardAll => 'Descartar tudo';

  @override
  String get discardFailed => 'Falha ao descartar alterações';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos descartados',
      one: '1 arquivo descartado',
    );
    return '$_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted arquivos descartados',
      one: '1 arquivo descartado',
    );
    return '$_temp0; $skipped ignorado(s) (não rastreado(s))';
  }

  @override
  String get prWorktreeUnavailable => 'Espaço de trabalho não pronto';

  @override
  String get prWorktreeUnavailableHint =>
      'Falha ao preparar os arquivos do pull request. Reabra o pull request para tentar novamente.';

  @override
  String get timestampRelativeLabel => 'Relativo';

  @override
  String get timestampRawLabel => 'Carimbo de data/hora';

  @override
  String get previewDeployment => 'Implantação de pré-visualização';

  @override
  String previewDeploymentTab(String site) {
    return 'Pré-visualização: $site';
  }

  @override
  String get askForReview => 'Pedir revisão…';

  @override
  String get closePrsConfirmTitle => 'Fechar as pull requests?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fechar $count pull requests?',
      one: 'Fechar 1 pull request?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests fechadas',
      one: '1 pull request fechada',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests atribuídas',
      one: '1 pull request atribuída',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Revisão solicitada em $count pull requests',
      one: 'Revisão solicitada em 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ações falharam',
      one: '1 ação falhou',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagrama';

  @override
  String get diagramViewSource => 'Ver o código-fonte';

  @override
  String get diagramHideSource => 'Ocultar o código-fonte';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Pré-visualização do diagrama indisponível ($reason)';
  }

  @override
  String get planUnavailable => 'Plano indisponível';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etapas',
      one: '1 etapa',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Aprovar e executar';

  @override
  String get planStatusProposed => 'Plano';

  @override
  String get planStatusApproved => 'Plano aprovado';

  @override
  String get planStatusRejected => 'Plano rejeitado';

  @override
  String get planStatusSuperseded => 'Plano substituído';

  @override
  String planRevisionLabel(int revision) {
    return 'Revisão $revision';
  }

  @override
  String get planOpen => 'Abrir plano';

  @override
  String get planTabTitle => 'Plano';

  @override
  String get planRefineTitle => 'Refinar o plano';

  @override
  String get planRefineHint => 'O que deve mudar?';

  @override
  String get planRejectTitle => 'Rejeitar o plano';

  @override
  String get planRejectReasonHint => 'Por quê? (opcional)';

  @override
  String get planStepsHeading => 'Etapas';

  @override
  String get planClarificationsHeading => 'Esclarecimentos';

  @override
  String planDependsOn(String steps) {
    return 'Depende de $steps';
  }

  @override
  String get modeDegraded => 'Degradado';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'O modo $mode em $adapter depende apenas do isolamento; as ferramentas de ficheiros do agente não são interceptadas.';
  }

  @override
  String get artifactUnavailable => 'Artefato indisponível';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revisões';
  }

  @override
  String get artifactShowMore => 'Mostrar mais';

  @override
  String get artifactShowLess => 'Mostrar menos';

  @override
  String get artifactCopy => 'Copiar';

  @override
  String get artifactCopied => 'Artefato copiado';

  @override
  String get artifactsTabLabel => 'Artefatos';

  @override
  String get ideTabMemory => 'Memória';

  @override
  String get spaceMemoryEmptyTitle => 'Este espaço ainda não tem memória';

  @override
  String get spaceMemoryEmptyBody =>
      'Toda execução deste espaço lê a memória antes de começar. Anote decisões, convenções e onde as coisas estão, e anexe os tickets e documentos que importam.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Toda execução deste espaço lê a memória antes de começar. Ninguém a escreveu ainda.';

  @override
  String get spaceMemoryWrite => 'Escrever memória';

  @override
  String get spaceMemoryEdit => 'Editar';

  @override
  String get spaceMemoryEditorHint =>
      'Decisões, convenções, onde estão as coisas, questões em aberto…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Atualizada por $name $time';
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
      other: '$countString de $limitString caracteres',
      one: '$countString de 1 caractere',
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
          '$overString caracteres acima do limite. Mantenha a memória curta e anexe um documento para conteúdo mais longo.',
      one:
          '1 caractere acima do limite. Mantenha a memória curta e anexe um documento para conteúdo mais longo.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Você pode ler esta memória, mas não alterá-la.';

  @override
  String get spaceMemoryConflictTitle =>
      'A memória mudou enquanto você editava';

  @override
  String get spaceMemoryConflictBody =>
      'Compare a versão salva com seu rascunho e depois carregue a versão salva ou salve seu rascunho por cima.';

  @override
  String get spaceMemoryConflictLatest => 'Versão salva';

  @override
  String get spaceMemoryConflictDraft => 'Seu rascunho';

  @override
  String get spaceMemoryConflictReload => 'Carregar versão salva';

  @override
  String get spaceMemoryConflictOverwrite => 'Salvar meu rascunho por cima';

  @override
  String get spaceMemoryAttachmentsTitle => 'Anexados';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString de $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Anexe os tickets e documentos que todas as execuções deste espaço devem conhecer.';

  @override
  String get spaceMemoryAttach => 'Anexar';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'A memória comporta no máximo $limitString anexos. Remova um para anexar outro.',
      one: 'A memória comporta no máximo 1 anexo. Remova-o para anexar outro.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Não legível para você';

  @override
  String get spaceMemoryAttachmentMissing => 'Excluído ou na lixeira';

  @override
  String get spaceMemoryKindTicket => 'Ticket';

  @override
  String get spaceMemoryKindDocument => 'Documento';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Anexar à memória do espaço';

  @override
  String get spaceMemoryPickerSearch => 'Pesquisar tickets e documentos';

  @override
  String get spaceMemoryPickerTickets => 'Tickets';

  @override
  String get spaceMemoryPickerDocuments => 'Documentos';

  @override
  String get spaceMemoryPickerNoMatches => 'Nada corresponde';

  @override
  String get spaceMemoryPickerAttached => 'Anexado';

  @override
  String get spaceMemoryRefusalConflict =>
      'A memória mudou desde que você a abriu. Carregue a versão salva e tente de novo.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'A memória é longa demais. Mantenha-a curta e anexe um documento para conteúdo mais longo.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'A memória já tem tantos anexos quantos pode ter. Remova um primeiro.';

  @override
  String get artifactsEmptyTitle => 'Ainda sem artefatos';

  @override
  String get artifactsEmptyBody =>
      'Quando um agente publicar uma tabela, um gráfico ou um diagrama aqui, ele aparecerá nesta lista.';

  @override
  String get artifactRevisionPickerLabel => 'Revisão';

  @override
  String get artifactRestoreRevision => 'Restaurar esta revisão';

  @override
  String get artifactOpenInTab => 'Abrir em uma aba';

  @override
  String get artifactTitleFallback => 'Artefato';

  @override
  String get providerGenerationLabel => 'Padrões de geração';

  @override
  String get providerGenerationHint =>
      'Deixe um campo vazio para usar o padrão do endpoint. Cada modelo publica os seus próprios limites de saída e receitas de amostragem; outros valores podem degradá-lo.';

  @override
  String get providerMaxTokensLabel => 'Tokens de saída máx.';

  @override
  String get addModel => 'Adicionar modelo';

  @override
  String get modelListTitle => 'Lista de modelos';

  @override
  String get railProvidersGroup => 'Fornecedores';

  @override
  String get railCustomProvidersGroup => 'Fornecedores personalizados';

  @override
  String get editModelSettings => 'Editar modelo';

  @override
  String get modelIdLabel => 'ID do modelo';

  @override
  String get modelIdImmutableHint =>
      'O identificador servido pelo endpoint; fixo depois de listado.';

  @override
  String get contextWindowLabel => 'Janela de contexto';

  @override
  String get inputTypesLabel => 'Tipos de entrada';

  @override
  String get outputTypesLabel => 'Tipos de saída';

  @override
  String get modalityText => 'Texto';

  @override
  String get modalityImage => 'Imagem';

  @override
  String get modalityAudio => 'Áudio';

  @override
  String get modalityVideo => 'Vídeo';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Repor automático';

  @override
  String get modelOverrideEdited => 'Editado';

  @override
  String get manualModelBadge => 'Adicionado à mão';

  @override
  String get modelIdRequired => 'Introduz um identificador de modelo.';

  @override
  String get modelTokensInvalid =>
      'Introduz um número inteiro positivo de tokens.';

  @override
  String get removeModelAction => 'Remover modelo';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Remover $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'O modelo sai da lista e os agentes fixados nele deixam de funcionar. O fornecedor não é afetado.';

  @override
  String get addModelProviderTitle => 'Adicionar fornecedor de modelos';

  @override
  String get addModelProviderDescription =>
      'Configura um endpoint de API personalizado e os respetivos modelos.';

  @override
  String get modelListEmptyHint =>
      'Sem modelos configurados. Adiciona um modelo para o usares no chat.';

  @override
  String get addProviderModelsHint =>
      'Os modelos são obtidos em direto quando o endpoint responde. Adiciona um à mão apenas se ele não conseguir listar os seus.';

  @override
  String get providerTemperatureLabel => 'Temperatura';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Padrões de geração guardados';

  @override
  String get providerGenerationInvalid =>
      'Verifique os valores: tokens de saída máx. e top-k têm de ser positivos, temperatura 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Personalizado';

  @override
  String get branchNotPushed => 'não enviado';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch” só existe nesta conversa';
  }

  @override
  String get branchNotOnRemoteHint =>
      'O GitHub nunca viu este branch, por isso um pull request ainda não pode usá-lo. Publicar envia os commits que já estão no worktree — alterações não commitadas ficam intactas.';

  @override
  String get publishBranch => 'Publicar branch';

  @override
  String branchPublished(String branch) {
    return '“$branch” publicado no origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Branch publicado. $count alteração(ões) não commitada(s) não foram incluídas.';
  }

  @override
  String get composePrLoadingBranches => 'A carregar branches do GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Não foi possível carregar os branches do GitHub. Escreva um nome de branch ou verifique a ligação ao GitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'A partir do branch desta conversa — publique-o primeiro se o GitHub não o conhecer';

  @override
  String get obsTabInsights => 'Resumo';

  @override
  String get obsTabLive => 'Ao vivo';

  @override
  String get obsTabQuality => 'Qualidade';

  @override
  String get obsTabUsage => 'Uso';

  @override
  String get obsUsageTotalTokens => 'Tokens totais';

  @override
  String get obsUsagePeakTokens => 'Pico de tokens';

  @override
  String get obsUsageLongestSession => 'Sessão mais longa';

  @override
  String get obsUsageCurrentStreak => 'Sequência atual';

  @override
  String get obsUsageLongestStreak => 'Maior sequência';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
      zero: '0 dias',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Atividade de tokens';

  @override
  String get obsUsageActivityModeLabel => 'Modo de atividade de tokens';

  @override
  String get obsUsageModeDaily => 'Diário';

  @override
  String get obsUsageModeWeekly => 'Semanal';

  @override
  String get obsUsageModeCumulative => 'Acumulado';

  @override
  String get obsUsageTimeRange => 'Intervalo de tempo';

  @override
  String get obsUsageTrendTitle => 'Tendência diária de tokens';

  @override
  String get obsUsageModelUsage => 'Uso por modelo';

  @override
  String get obsUsageTokensLabel => 'tokens';

  @override
  String get obsUsageNoActivity => 'Nenhum uso de tokens registado ainda';

  @override
  String get obsUsageOtherModels => 'Outros';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens tokens';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'Atividade de tokens de $start a $end. $activeDays dias ativos. Dia mais intenso: $peak tokens.';
  }

  @override
  String get obsScreenSubtitle =>
      'Controlo de agentes ao vivo, atribuição de custos, quotas e sinais de qualidade';

  @override
  String get obsRangeLast24h => 'Últimas 24 horas';

  @override
  String get obsRangeLast7d => 'Últimos 7 dias';

  @override
  String get obsRangeLast30d => 'Últimos 30 dias';

  @override
  String get obsRangeAll => 'Desde sempre';

  @override
  String get obsAddFilter => 'Adicionar filtro';

  @override
  String get obsFilterModel => 'Modelo';

  @override
  String get obsFilterStatus => 'Estado';

  @override
  String get obsFilterRole => 'Função';

  @override
  String get obsKpiTotalRuns => 'Execuções totais';

  @override
  String get obsKpiTotalCost => 'Custo total';

  @override
  String get obsKpiErrorRate => 'Taxa de erro';

  @override
  String get obsKpiCacheRate => 'Taxa de cache';

  @override
  String get obsKpiTokensPerSec => 'Tokens / s';

  @override
  String get obsKpiAvgLatency => 'Latência média';

  @override
  String get obsKpiTtft => 'Tempo até ao primeiro token';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta vs período anterior';
  }

  @override
  String get obsChartActivity => 'Atividade';

  @override
  String get obsChartCost => 'Custo ao longo do tempo';

  @override
  String get obsLegendRuns => 'Execuções';

  @override
  String get obsLegendErrors => 'Erros';

  @override
  String get obsAgentsTitle => 'Agentes';

  @override
  String get obsShowFewerConversations => 'Mostrar menos';

  @override
  String get obsConversationsTitle => 'Conversas';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar todas as $count conversas',
      one: 'Mostrar 1 conversa',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Conversa';

  @override
  String get obsFilterConversation => 'Conversa';

  @override
  String get obsRunsTitle => 'Execuções';

  @override
  String get obsNoRunsInRange => 'Sem execuções neste período';

  @override
  String get obsColTime => 'Hora';

  @override
  String get obsColAgent => 'Agente';

  @override
  String get obsColStatus => 'Estado';

  @override
  String get obsColModel => 'Modelo';

  @override
  String get obsColDuration => 'Duração';

  @override
  String get obsColTokens => 'Tokens';

  @override
  String get obsColCost => 'Custo';

  @override
  String get obsColErrors => 'Erros';

  @override
  String get obsColRuns => 'Execuções';

  @override
  String get obsColAvgLatency => 'Latência média';

  @override
  String get obsColLastActive => 'Última atividade';

  @override
  String get obsStatusPending => 'Pendente';

  @override
  String get obsStatusRunning => 'Em curso';

  @override
  String get obsStatusCompleted => 'Concluída';

  @override
  String get obsStatusError => 'Erro';

  @override
  String get obsRosterEmpty => 'Ainda sem agentes';

  @override
  String get obsRosterEmptyDescription =>
      'Execute um agente e ele aparecerá aqui ao vivo — estado, ferramenta atual, tokens, custo.';

  @override
  String get obsKillAgent => 'Terminar agente';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Custo por função';

  @override
  String get obsCostByRoleSubtitle =>
      'Onde este espaço gasta, por função do agente';

  @override
  String get obsRoleMain => 'Principal';

  @override
  String get obsRoleSubagents => 'Subagentes';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Principal: $main · subagentes: $sub';
  }

  @override
  String get obsTotal => 'Total';

  @override
  String get obsTokenModelTitle => 'Modelo de tokens (5 eixos)';

  @override
  String get obsTokenModelSubtitle =>
      'Todos os tokens gastos por este espaço, por eixo';

  @override
  String get obsAxisInput => 'Entrada';

  @override
  String get obsAxisOutput => 'Saída';

  @override
  String get obsAxisReasoning => 'Raciocínio';

  @override
  String get obsAxisCacheRead => 'Leitura de cache';

  @override
  String get obsAxisCacheWrite => 'Escrita de cache';

  @override
  String get obsTotalTokens => 'Tokens totais';

  @override
  String get obsCacheDiscountNote =>
      'Os tokens lidos da cache são faturados com desconto, pelo que custam muito menos do que o mesmo volume de nova entrada.';

  @override
  String get obsByModelTitle => 'Por modelo';

  @override
  String get obsByModelSubtitle => 'Utilização de tokens e custo por modelo';

  @override
  String get obsNoModelUsage => 'Ainda sem utilização de modelos registada.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count execuções',
      one: '1 execução',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Por execução';

  @override
  String get obsPerRunSubtitle => 'Custo típico em tokens de uma execução';

  @override
  String get obsMedianRunTokens => 'Tokens medianos por execução';

  @override
  String get obsMedianRunTokensSub => 'Mediana de todas as execuções';

  @override
  String get obsRunsInWorkspace => 'Neste espaço';

  @override
  String get obsCostShare => 'Quota do custo';

  @override
  String get obsQuotaConfiguredLimits => 'Limites configurados';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Utilização face aos limites definidos, o pior estado primeiro.';

  @override
  String get obsQuotaAddLimit => 'Adicionar limite';

  @override
  String get obsQuotaNoLimits =>
      'Ainda sem limites de quota configurados — adicione um para acompanhar a utilização face a um teto.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Remover o limite $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Repor em $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Janelas de utilização';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Utilização observada em todos os fornecedores, sem teto aplicado.';

  @override
  String get obsQuotaNoUsage => 'Ainda sem utilização registada.';

  @override
  String get obsQuotaTokensUsed => 'Tokens usados';

  @override
  String get obsQuotaRequests => 'Pedidos';

  @override
  String get obsQuotaUnitTokens => 'tokens';

  @override
  String get obsQuotaUnitRequests => 'pedidos';

  @override
  String get obsQuotaUnitCost => 'custo';

  @override
  String get obsQuotaAddLimitTitle => 'Adicionar limite de quota';

  @override
  String get obsQuotaProviderLabel => 'Fornecedor';

  @override
  String get obsQuotaWindowLabel => 'Janela';

  @override
  String get obsQuotaUnitLabel => 'Unidade';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Limite ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'Em cêntimos americanos (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Aviso';

  @override
  String get obsQuotaStatusExhausted => 'Esgotado';

  @override
  String get obsQuotaStatusUnknown => 'Desconhecido';

  @override
  String get obsGoalNoActiveTitle => 'Sem objetivo ativo';

  @override
  String get obsGoalNoActiveBody =>
      'Defina um objetivo para dar aos agentes um propósito e um orçamento de tokens opcional. À medida que as execuções terminam, o orçamento enche e os agentes são incentivados a concluir quando estiver quase esgotado.';

  @override
  String get obsGoalSetGoal => 'Definir objetivo';

  @override
  String get obsGoalTokenBudget => 'Orçamento de tokens';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens restantes';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (sem orçamento definido)';
  }

  @override
  String get obsGoalTokensUsed => 'Tokens usados';

  @override
  String get obsGoalElapsed => 'Decorrido';

  @override
  String get obsGoalWrapUp => 'Concluir';

  @override
  String get obsGoalClear => 'Limpar objetivo';

  @override
  String get obsGoalFallbackTitle => 'Objetivo';

  @override
  String get obsGoalSubtitle => 'Orçamento do modo objetivo';

  @override
  String get obsGoalStatusActive => 'Ativo';

  @override
  String get obsGoalStatusPaused => 'Em pausa';

  @override
  String get obsGoalStatusBudgetLimited => 'Orçamento limitado';

  @override
  String get obsGoalStatusComplete => 'Concluído';

  @override
  String get obsGoalStatusDropped => 'Abandonado';

  @override
  String get obsGoalObjectiveLabel => 'Objetivo';

  @override
  String get obsGoalBudgetLabel => 'Orçamento de tokens (opcional)';

  @override
  String get obsGoalSetAction => 'Definir objetivo';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Sucesso %';

  @override
  String get obsBenchmarkPassed => 'Aprovadas';

  @override
  String get obsBenchmarkFailed => 'Falhadas';

  @override
  String get obsBenchmarkErrors => 'Erros';

  @override
  String get obsBenchmarkSpend => 'Gasto';

  @override
  String get obsBenchmarkCostPerTask => 'Custo / tarefa';

  @override
  String get obsBenchmarkTrials => 'Ensaios';

  @override
  String get obsBenchmarkNoTrials => 'Ainda sem execuções para pontuar.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e mais $count',
      one: 'e mais 1',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Aprovado';

  @override
  String get obsBenchmarkTrialFail => 'Falhado';

  @override
  String get obsBenchmarkTrialError => 'Erro';

  @override
  String get obsBenchmarkTrialRunning => 'Em curso';

  @override
  String get obsBenchmarkReward => 'Recompensa';

  @override
  String get obsBenchmarkReport => 'Relatório';

  @override
  String get obsBenchmarkCopyMarkdown => 'Copiar markdown';

  @override
  String get obsBenchmarkCopied =>
      'Relatório copiado para a área de transferência';

  @override
  String get obsBehaviorCaption =>
      'Estes são sinais de frustração extraídos das suas próprias mensagens — uma leitura da saúde da conversa, não uma nota para os agentes. Calculado localmente; nada sai deste dispositivo.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Mensagens analisadas';

  @override
  String get obsBehaviorTotalSignals => 'Sinais totais';

  @override
  String get obsBehaviorYelling => 'Gritos';

  @override
  String get obsBehaviorProfanity => 'Palavrões';

  @override
  String get obsBehaviorAnguish => 'Angústia';

  @override
  String get obsBehaviorNegation => 'Negação';

  @override
  String get obsBehaviorRepetition => 'Repetição';

  @override
  String get obsBehaviorBlame => 'Culpa';

  @override
  String get obsBehaviorConversationsTitle => 'Conversas mais frustradas';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Ordenadas por densidade de sinais nas suas mensagens.';

  @override
  String get obsBehaviorNoSignals =>
      'Nenhum sinal de frustração detetado — tudo tranquilo.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count mensagens analisadas';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count sinais';
  }

  @override
  String get obsAgentStatusIdle => 'Inativo';

  @override
  String get obsAgentKindSub => 'Subagente';

  @override
  String get noChecksOnCommit =>
      'Nenhuma verificação foi executada neste commit.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Em execução — $count jobs',
      one: 'Em execução — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Todas as verificações passaram — $count jobs',
      one: 'Todas as verificações passaram — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Concluído — $count jobs',
      one: 'Concluído — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total jobs',
      one: '1 job',
    );
    return '$failed de $_temp0 com falha';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobs',
      one: '1 job',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matriz: $jobId';
  }

  @override
  String get jobLogsPending => 'Os logs aparecerão aqui quando o job terminar.';

  @override
  String get jobLogsUnavailable =>
      'Os logs não estão disponíveis para este job.';

  @override
  String get noLogsForStep => 'Nenhum log capturado para esta etapa.';

  @override
  String get jobLogsTruncated =>
      'Log truncado — a mostrar a saída mais recente.';

  @override
  String get fullLog => 'Log completo';

  @override
  String get copyLogs => 'Copiar logs';

  @override
  String get resizeGraph => 'Arraste para redimensionar o grafo';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Iniciado $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Concluído $time';
  }

  @override
  String get chatBridgesTitle => 'Pontes de chat';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Mencione o bot no $provider para encarregar um agente, ou crie rascunhos de tickets com $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Conectar $provider';
  }

  @override
  String get chatDisconnectProvider => 'Desconectar';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName em $teamName';
  }

  @override
  String get chatStateLive => 'Ativo';

  @override
  String get chatStateConnecting => 'Conectando…';

  @override
  String get chatStateError => 'Erro de conexão';

  @override
  String get chatNotConnected => 'Não conectado';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'O streaming ao vivo está desligado para este app do $provider — as respostas chegam numa única mensagem.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Só um administrador pode conectar o $provider neste espaço de trabalho.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Crie um app do $provider e cole aqui as credenciais. O Control Center conecta-se para fora até o $provider, então este servidor não precisa de endereço público.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Abrir o console do $provider';
  }

  @override
  String get chatOpenSetupGuide => 'Guia de configuração';

  @override
  String get chatFieldBotToken => 'Token do bot';

  @override
  String get chatFieldAppToken => 'Token de aplicação';

  @override
  String get chatFieldConfigRefreshToken => 'Token de configuração do app';

  @override
  String chatFieldOptional(String label) {
    return '$label (opcional)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Vincular minha conta do $provider';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Vincule sua conta do $provider para que as mensagens que você envia lá sejam atribuídas a você.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Vinculado a $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Vincule sua conta do $provider';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Envie este código ao bot do $provider em uma mensagem direta. Funciona uma vez e expira em 15 minutos.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'A sua conta $provider já está associada — as mensagens que enviar lá são atribuídas a si.';
  }

  @override
  String get chatLinkedAccounts => 'Contas vinculadas';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Ninguém vinculou a conta do $provider ainda.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contas vinculadas',
      one: '1 conta vinculada',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · associado por e-mail';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · vinculado com um código';
  }

  @override
  String get chatUnlink => 'Desvincular';

  @override
  String get chatCustomizeBot => 'Personalizar o bot';

  @override
  String get chatCustomizeBotDescription =>
      'Renomeie o bot, mude o que ele diz sobre si mesmo ou renomeie o comando.';

  @override
  String get chatCustomizeBotUnavailable =>
      'O Control Center precisa de um token de configuração do app para editar o bot. Reconecte incluindo um.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Criar o app do $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'O Control Center pode criar o app do $provider para você, com as permissões e os eventos certos já definidos. Você termina no $provider e depois cola as credenciais aqui.';
  }

  @override
  String get chatCreateApp => 'Criar app';

  @override
  String get chatCreateAppCta => 'Criar o app para mim';

  @override
  String get chatAppNameLabel => 'Nome do app';

  @override
  String get chatBotDisplayNameLabel => 'Nome do bot (o que se digita após @)';

  @override
  String get chatDescriptionLabel => 'Descrição curta';

  @override
  String get chatAgentDescriptionLabel => 'O que o bot diz que sabe fazer';

  @override
  String get chatCommandLabel => 'Comando';

  @override
  String get chatDirectMessages => 'Mensagens diretas';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Permite conversar com o bot numa mensagem direta. Pode exigir um plano pago do $provider.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return 'O $provider criou o app $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Faltam alguns passos, e só o $provider pode fazê-los:';
  }

  @override
  String get chatStepAppToken => 'Gerar um token de aplicação';

  @override
  String get chatStepInstall => 'Instalar o app';

  @override
  String get chatOpenAppSettings => 'Abrir as configurações do app';

  @override
  String get chatContinueToCredentials => 'Colar as credenciais';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot atualizado no $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return 'O $provider alterou as permissões do app. Reinstale-o para que passem a valer.';
  }

  @override
  String get chatReinstallApp => 'Reinstalar o app';

  @override
  String chatIconNotEditable(String provider) {
    return 'O ícone do bot só pode ser alterado nas configurações de app do $provider.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Também pode criá-la no $provider, sem token. As configurações acima seguem com o link.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Criar no $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return 'O $provider abriu no seu navegador com esta configuração pré-preenchida. Crie a app lá, conclua estes passos e volte com os tokens.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return 'O $provider não informa qual app criou, por isso personalizar o bot a partir daqui exigirá mais tarde um token de configuração da app.';
  }

  @override
  String get chatStepCreateApp =>
      'Criar a app a partir da configuração pré-preenchida';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Escolhe um espaço de trabalho no $provider e confirma.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, com o âmbito connections:write.';

  @override
  String get chatStepInstallHint =>
      'Install app → copia o token OAuth do utilizador bot.';

  @override
  String get aboutAppVersion => 'Versão do aplicativo';

  @override
  String get aboutServerVersion => 'Servidor conectado';

  @override
  String get aboutRpcCatalog => 'Catálogo RPC';

  @override
  String get aboutServerUnknown => 'Não relatado';

  @override
  String get serverStaleTitle =>
      'O servidor integrado é anterior a este aplicativo';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'O cc_server em execução é $serverVersion enquanto este aplicativo é $appVersion. Reinicie o aplicativo para que ele use a versão mais recente do servidor integrado.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'O servidor conectado é anterior a este aplicativo';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'O cc_server conectado é $serverVersion enquanto este aplicativo é $appVersion. Atualize o servidor e reinicie o processo do cc_server.';
  }

  @override
  String get updateCheckButton => 'Verificar atualizações';

  @override
  String get updateChecking => 'Verificando atualizações…';

  @override
  String get updateUpToDate => 'Você está atualizado';

  @override
  String get updateDeferredBusy =>
      'Uma atualização está pronta, mas uma reunião está sendo gravada — ela será oferecida após o término.';

  @override
  String get updateOpenedReleasesPage =>
      'A página de versões foi aberta no seu navegador.';

  @override
  String get updateCheckFailed => 'Falha ao verificar atualizações';

  @override
  String updateAvailableVersion(String version) {
    return 'A versão $version está disponível.';
  }

  @override
  String get updateBannerTitle =>
      'Uma nova versão do Control Center está disponível';

  @override
  String get updateBannerRefresh => 'Atualizar';

  @override
  String get updateBlockedRecording =>
      'A atualização está pausada enquanto uma reunião é gravada — a página será recarregada ao terminar.';

  @override
  String get settingsScopeYou => 'Você';

  @override
  String get settingsScopeWorkspace => 'Espaço de trabalho';

  @override
  String get settingsScopeServer => 'Servidor';

  @override
  String get settingsProfile => 'Perfil e identidade';

  @override
  String get settingsYourDevices => 'Seus dispositivos';

  @override
  String get settingsWorkspaceGeneral => 'Geral';

  @override
  String get settingsServerConnection => 'Conexão e status';

  @override
  String get settingsModelProviders => 'Provedores de modelos';

  @override
  String get settingsVoiceModels => 'Modelos de voz e reunião';

  @override
  String get settingsDiagnostics => 'Diagnóstico e privacidade';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get settingsProfileDescription =>
      'Seu nome, e-mail e identidade git neste espaço de trabalho. Trocar de espaço de trabalho troca esta camada; seu nome de usuário, login e dispositivos permanecem na sua conta em Você → Perfil.';

  @override
  String get settingsServerConnectionDescription =>
      'O servidor a que este cliente se liga e como este servidor é partilhado (mDNS, túneis, retransmissão).';

  @override
  String get settingsAboutDescription =>
      'Identidade da compilação e atualizações.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolamento, indexação, sincronização, registro e relatórios de erro desta instalação.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Políticas e convenções compartilhadas por todos neste espaço de trabalho.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Modelos de notas e vozes salvas para as reuniões deste espaço de trabalho.';

  @override
  String get settingsWorkspacePolicyLabel => 'Política do espaço de trabalho';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Aplica-se a cada membro e cada agente deste espaço de trabalho.';

  @override
  String get settingsSecretGlobsLabel => 'Caminhos secretos excluídos';

  @override
  String get settingsSecretGlobsHelp =>
      'Um padrão por linha. Esses caminhos ficam ocultos para leitores e convidados nas superfícies de código, além dos padrões internos.';

  @override
  String get settingsReviewConcurrencyLabel => 'Revisores em paralelo';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Quantos revisores são despachados em paralelo quando nenhum número é informado.';

  @override
  String get settingsReviewLevelLabel => 'Nível de revisão';

  @override
  String get settingsReviewLevelHelp =>
      'Até onde vai a revisão por IA e quanto do que encontra fica em destaque. Nada é descartado — um nível mais leve agrupa os achados menores em vez de os omitir.';

  @override
  String get reviewLevelLight => 'Leve';

  @override
  String get reviewLevelBalanced => 'Equilibrada';

  @override
  String get reviewLevelThorough => 'Aprofundada';

  @override
  String get reviewLevelLightHint =>
      'Um revisor. Só o que realmente importa fica em destaque.';

  @override
  String get reviewLevelBalancedHint =>
      'Três revisores: qualidade, arquitetura e implementação.';

  @override
  String get reviewLevelThoroughHint =>
      'Acrescenta especialistas de segurança e desempenho e relata tudo o que encontra.';

  @override
  String get askAiReviewAtLevel => 'Rever com outro nível';

  @override
  String get reviewFindingResolve => 'Corrigido';

  @override
  String get reviewFindingResolveHint =>
      'Marcar este achado como corrigido. Deixa de contar na revisão.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Revisor $number';
  }

  @override
  String get reviewFindingDismiss => 'Descartar';

  @override
  String get reviewFindingDismissHint =>
      'Não é um problema real. Os revisores deixam de assinalar este padrão.';

  @override
  String get reviewFindingReopen => 'Reabrir';

  @override
  String get reviewFindingStatusUndoLabel => 'Estado do achado';

  @override
  String get reviewFindingDismissTitle => 'Descartar este achado';

  @override
  String get reviewFindingDismissReasonHint =>
      'Porque é que não se aplica? Os revisores vão ler.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Não foi possível atualizar o achado: $error';
  }

  @override
  String get reviewStaleTitle => 'Esta revisão está desatualizada';

  @override
  String get reviewStaleBody =>
      'O pull request mudou desde esta revisão. Os achados podem apontar para código que já não existe.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Revisto em $sha';
  }

  @override
  String get reviewStaleRerun => 'Rever de novo';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Revisão desatualizada em #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title tem novos commits desde a última revisão.';
  }

  @override
  String get reviewCategorySecurity => 'Segurança';

  @override
  String get reviewCategoryStability => 'Estabilidade';

  @override
  String get reviewCategoryDataIntegrity => 'Integridade dos dados';

  @override
  String get reviewCategoryCorrectness => 'Correção';

  @override
  String get reviewCategoryPerformance => 'Desempenho';

  @override
  String get reviewCategoryMaintainability => 'Manutenibilidade';

  @override
  String get reviewEffortQuickWin => 'Ganho rápido';

  @override
  String get reviewEffortModerate => 'Moderado';

  @override
  String get reviewEffortHeavyLift => 'Trabalho pesado';

  @override
  String get reviewProposedFix => 'Correção proposta';

  @override
  String get reviewAiAgentPrompt => 'Instrução para agentes de IA';

  @override
  String get reviewCopyAiPrompt => 'Copiar instrução';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Apenas administradores do espaço de trabalho podem alterar isso.';

  @override
  String get settingsModelsTitle => 'Modelos';

  @override
  String get settingsModelsDescription =>
      'O modelo e o esforço que uma execução recebe quando nada indica outro, e o modelo que as tarefas curtas usam.';

  @override
  String get settingsModelsDefaultTitle => 'Modelo padrão';

  @override
  String get settingsModelsDefaultDescription =>
      'Conversas, nós de pipeline e programações que não indicam modelo executam com este. Uma conversa pode alterá-lo a qualquer momento.';

  @override
  String get settingsModelsDefaultUnset => 'Não definido';

  @override
  String get settingsModelsDefaultMissing =>
      'Sem padrão, uma execução que não indica modelo é recusada até alguém escolher um.';

  @override
  String get settingsModelsSmallTaskTitle => 'Modelo para tarefas curtas';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Títulos, resumos e outras tarefas curtas usam este modelo. Automático escolhe um modelo rápido do provedor do modelo padrão.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automático';

  @override
  String get workspaceBudgetTitle => 'Orçamento mensal';

  @override
  String get workspaceBudgetDescription =>
      'O máximo que as execuções deste espaço de trabalho podem custar em um mês civil, contado em UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent gastos de $limit este mês ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent gastos este mês. Nenhum limite está definido.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Limite mensal';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Insira um valor acima de zero, até $max.';
  }

  @override
  String get workspaceBudgetSave => 'Salvar limite';

  @override
  String get workspaceBudgetRemove => 'Remover limite';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Reter execuções não supervisionadas no limite';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Quando o gasto do mês atingir o limite, as execuções que começam sem que alguém digite nada (programações, objetivos, respostas a pull requests, relatórios de conversas filhas) ficam aguardando até 7 dias por um limite maior ou pelo próximo mês, e os agentes não podem iniciar conversas filhas. As execuções já em andamento terminam, e uma mensagem enviada por uma pessoa ainda inicia uma execução. Quando desativado, atingir o limite apenas registra um aviso.';

  @override
  String get workspaceBudgetBlockedTitle => 'O limite mensal foi atingido';

  @override
  String get workspaceBudgetBlockedBody =>
      'As execuções não supervisionadas estão aguardando e os agentes não podem iniciar conversas filhas. Aumente ou remova o limite para liberá-las, ou aguarde o próximo mês.';

  @override
  String get chatMyAccountsTitle => 'Contas de chat vinculadas';

  @override
  String get settingsServerSso => 'Início de sessão único';

  @override
  String get settingsServerSsoDescription =>
      'Início de sessão SAML e OpenID Connect com provisionamento de utilizadores';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Os utilizadores podem iniciar sessão com este fornecedor';

  @override
  String get ssoEnabledDescriptionOn =>
      'O início de sessão está ativo para este fornecedor';

  @override
  String get ssoIdpMetadataLabel => 'XML de metadados do IdP';

  @override
  String get ssoIdpMetadataHint => 'cole o XML EntityDescriptor do IdP';

  @override
  String get ssoEmailAttributeLabel => 'Atributo de e-mail';

  @override
  String get ssoDisplayNameAttributeLabel => 'Atributo de nome de exibição';

  @override
  String get ssoGroupsAttributeLabel => 'Atributo de grupos';

  @override
  String get ssoIssuerLabel => 'URL do emissor';

  @override
  String get ssoClientIdLabel => 'ID de cliente';

  @override
  String get ssoGroupsClaimLabel => 'Claim de grupos';

  @override
  String get ssoAutoMemberLabel =>
      'Adicionar utilizadores a todos os espaços na primeira sessão';

  @override
  String get ssoAutoMemberDescription =>
      'Desative para exigir um convite por espaço';

  @override
  String get ssoAllowJitLabel =>
      'Provisionar utilizadores desconhecidos na primeira sessão';

  @override
  String get ssoAllowJitDescription =>
      'Desative para recusar utilizadores sem conta existente';

  @override
  String get ssoAllowIdpInitiatedLabel => 'Aceitar sessões iniciadas pelo IdP';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Apenas para portais IdP que abrem as aplicações diretamente';

  @override
  String get ssoWantResponseSignedLabel =>
      'Exigir envelope de resposta assinado';

  @override
  String get ssoWantResponseSignedDescription =>
      'As assinaturas de asserção são sempre exigidas';

  @override
  String get ssoTestConnectionButton => 'Testar ligação';

  @override
  String get ssoTestConnectionOk => 'A ligação funciona:';

  @override
  String get ssoCopySpMetadata => 'Copiar metadados SP';

  @override
  String get ssoCopySpMetadataDone =>
      'Metadados SP copiados para a área de transferência';

  @override
  String get ssoSavedToast => 'Definições de início de sessão único guardadas';

  @override
  String get ssoUnavailable =>
      'Este servidor não expõe definições de início de sessão único. Atualize o binário do servidor e tente novamente.';

  @override
  String get ssoScimCardTitle => 'Provisionamento de utilizadores (SCIM)';

  @override
  String get ssoScimDescription =>
      'Aponte o conector SCIM do seu fornecedor de identidade para o endpoint abaixo com um token bearer. O desprovisionamento revoga sessões e acessos a espaços em segundos. O servidor tem de ser alcançável pelo IdP (túnel ou URL público).';

  @override
  String get ssoScimEndpoint => 'Endpoint SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Defina primeiro o URL público do servidor ou ative um túnel';

  @override
  String get ssoScimRegenerate => 'Regenerar token';

  @override
  String get ssoScimRegenerateConfirm =>
      'Gerar um novo token bearer SCIM? O token anterior deixará de funcionar imediatamente.';

  @override
  String get ssoScimTokenTitle => 'Token bearer';

  @override
  String get ssoScimTokenPresent => 'Um token está configurado';

  @override
  String get ssoScimTokenAbsent =>
      'Ainda sem token — gere um para ativar o SCIM';

  @override
  String get ssoScimTokenOnce => 'Token SCIM (mostrado uma vez)';

  @override
  String ssoSignInWith(String provider) {
    return 'Entrar com $provider';
  }

  @override
  String get ssoOpensBrowser => 'Abre o seu navegador para concluir a sessão';

  @override
  String get ssoWaitingForBrowser =>
      'À espera que o seu navegador conclua a sessão…';

  @override
  String get ssoBrowserOpenFailed =>
      'Não foi possível abrir o navegador para o início de sessão único';

  @override
  String get ssoUseManualPairing =>
      'Entrar com um código de convite ou chave de emparelhamento';

  @override
  String get ssoHideManualPairing => 'Ocultar o emparelhamento manual';

  @override
  String get ssoClientIdHint => 'Cliente público (PKCE) — sem segredo';

  @override
  String get ssoClientSecretLabel => 'Segredo do cliente (opcional)';

  @override
  String get ssoClientSecretHintUnset =>
      'Necessário apenas para clientes confidenciais do IdP';

  @override
  String get ssoClientSecretHintSet =>
      'Há um segredo guardado — deixe em branco para o manter';

  @override
  String get ssoPairingToggle =>
      'Permitir emparelhamento manual (códigos de convite e chaves de emparelhamento)';

  @override
  String get ssoPairingToggleDescription =>
      'Desative para que a adesão seja apenas por início de sessão único — os novos dispositivos chegam através de logins SSO; os existentes continuam a funcionar';

  @override
  String get ssoPairConfirmTitle => 'Ligar ao servidor?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Chegou uma credencial de início de sessão para $server, mas nenhuma sessão foi iniciada a partir desta aplicação. Ligar a este servidor?';
  }

  @override
  String get ssoPairConfirmConnect => 'Ligar';

  @override
  String get ssoPairConfirmCancel => 'Ignorar';

  @override
  String get forgeConnections => 'Hospedagem de código';

  @override
  String get connect => 'Conectar';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get notConnected => 'Não conectado';

  @override
  String get checkingConnection => 'Verificando a conexão…';

  @override
  String forgeTokenTitle(String forge) {
    return 'Token do $forge';
  }

  @override
  String get settingsAudio => 'Áudio';

  @override
  String get settingsAudioDescription =>
      'Microfone, ditado, deteção de reuniões e saída das paisagens sonoras.';

  @override
  String get audioDevicesSection => 'Dispositivos de áudio';

  @override
  String get inputProfileSection => 'Perfil de entrada';

  @override
  String get inputProfileVoiceIsolation => 'Isolamento de voz';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Sua voz em primeiro plano. Música, vídeos e outros sons ao redor são reduzidos antes de o ditado e as reuniões serem transcritos.';

  @override
  String get inputProfileStudio => 'Estúdio';

  @override
  String get inputProfileStudioHint =>
      'O microfone como ele é, sem processamento. Para um ambiente silencioso ou um microfone que já limpa o próprio som.';

  @override
  String get inputProfileCustom => 'Personalizado';

  @override
  String get inputProfileCustomHint =>
      'Escolha o processamento por conta própria.';

  @override
  String get inputProfileEchoCancellation => 'Cancelamento de eco';

  @override
  String get inputProfileEchoCancellationHint =>
      'Remove do microfone o que este computador está reproduzindo, para que um vídeo ou uma chamada não seja registrado como se fosse você.';

  @override
  String get inputProfileNoiseSuppression => 'Supressão de ruído';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Reduz sons que não são a sua voz antes de a fala ser transcrita.';

  @override
  String get voiceInputBehaviorSection => 'Ditado e reuniões';

  @override
  String get audioOutputDeviceTitle => 'Dispositivo de saída';

  @override
  String get audioOutputDefaultHint =>
      'Todo o som da aplicação é reproduzido pela saída predefinida do sistema.';

  @override
  String get audioOutputGone =>
      'O dispositivo de saída selecionado já não está ligado — é usada a saída predefinida do sistema até escolheres outro.';

  @override
  String get reviewHubIntroBody =>
      'Os agentes analisam o diff, mapeiam as áreas de alteração e chegam a um veredito de consenso.';

  @override
  String get reviewHubAlreadyRunning =>
      'Já há uma revisão em andamento para este pull request';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Desde a última revisão: $resolved resolvidos · $added novos · $open ainda abertos';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Revisto anteriormente em $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Enviar $count apontamentos ao agente';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Enviar $count selecionados ao agente';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Comentar $count selecionados';
  }

  @override
  String get webConnectStayConnected => 'Manter a ligação neste dispositivo';

  @override
  String get webConnectStayConnectedDetail =>
      'Manter a ligação neste dispositivo (guarda a sua chave neste navegador)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Não foi possível criar o espaço de trabalho: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'submetido $relative';
  }

  @override
  String get newConversation => 'Nova conversa';

  @override
  String get untitledConversation => 'Conversa sem título';

  @override
  String get conversationTitleOptionalHint =>
      'Opcional — deixe vazio e o modelo de títulos a nomeia automaticamente';

  @override
  String get contentSynthesizerUnavailable =>
      'O agente Content synthesizer não existe ou não tem um runner funcionando';

  @override
  String get conversationTitleGenerate => 'Gerar';

  @override
  String get conversationTitleNoMessages =>
      'Envie uma mensagem primeiro. O título é gerado a partir dela.';

  @override
  String get conversationTitleGenerateFailed =>
      'Não foi possível gerar um título. Tente novamente.';

  @override
  String get startThread => 'Iniciar tópico';

  @override
  String get deleteSpaceConfirm =>
      'Excluir este espaço? Todas as mensagens serão perdidas.';

  @override
  String threadTabTitle(String title) {
    return 'Tópico: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respostas',
      one: '1 resposta',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Última resposta $time';
  }

  @override
  String get signInAgain => 'Entrar novamente';

  @override
  String get forgeSignInBannerTitle =>
      'A hospedagem de código não está conectada neste espaço de trabalho';

  @override
  String get forgeSignInBannerBody =>
      'Um login expirou ou foi revogado, ou este espaço de trabalho usa seu próprio GitHub App. Pull requests, revisões e a sincronização de repositórios ficam pausados até você entrar.';

  @override
  String get forgeSignInBannerAction => 'Entrar';

  @override
  String get ticketing => 'Tickets';

  @override
  String get ticketingProviderHelp =>
      'Onde os teus tickets vivem. Local mantém-nos no Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (em breve)';
  }

  @override
  String get ticketProviderLocal => 'Local';

  @override
  String get providerApps => 'Apps do fornecedor';

  @override
  String get providerAppsDescription =>
      'Apps que este servidor registrou por conta própria em cada provedor. As pessoas entram por meio deles, e o trabalho em segundo plano, como webhooks, polling e sincronização, roda neles, nunca no login de uma pessoa.';

  @override
  String get providerAppId => 'Id da app';

  @override
  String get providerPrivateKey => 'Chave privada';

  @override
  String get providerClientId => 'Id de cliente';

  @override
  String get providerClientSecret => 'Segredo de cliente';

  @override
  String get providerCallbackUrl => 'URL de retorno';

  @override
  String get providerAppFullyConfigured =>
      'O servidor pode agir por si próprio e as pessoas podem entrar.';

  @override
  String get providerAppServerOnly =>
      'O servidor pode agir por si próprio. Adiciona um id e um segredo de cliente para permitir entradas.';

  @override
  String get providerAppSignInOnly =>
      'As pessoas podem entrar. O trabalho em segundo plano recorre às credenciais delas.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'As credenciais funcionam. Instalada em: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Não foi possível abrir um navegador. Copia a ligação e conclui o início de sessão manualmente.';

  @override
  String get contextUsage => 'Utilização do contexto';

  @override
  String get contextUsageFull => 'cheio';

  @override
  String get contextUsageTokens => 'tokens';

  @override
  String get contextSeeMore => 'Ver mais';

  @override
  String get contextSegmentSystemPrompt => 'Prompt do sistema';

  @override
  String get contextSegmentRules => 'Regras';

  @override
  String get contextSegmentSkills => 'Competências';

  @override
  String get contextSegmentToolDefinitions => 'Definições de ferramentas';

  @override
  String get contextSegmentMcpTools => 'MCP e ferramentas dinâmicas';

  @override
  String get contextSegmentDeferredTools =>
      'Ferramentas carregadas sob demanda';

  @override
  String get contextSegmentSubagents => 'Conversas filhas';

  @override
  String get contextSegmentMemory => 'Memória';

  @override
  String get contextSegmentConversation => 'Conversa';

  @override
  String get contextSegmentRunner =>
      'Prompt do executor, ferramentas e trabalho do turno';

  @override
  String get contextUsageMeasured => 'Informado pela última chamada ao modelo';

  @override
  String get contextUsageEstimated =>
      'Estimativa até uma execução informar o uso';

  @override
  String get contextExplorerTitle => 'Contexto';

  @override
  String get contextExplorerEverything => 'Tudo';

  @override
  String get contextExplorerSelectPart =>
      'Seleciona uma parte para inspecionar o seu conteúdo';

  @override
  String get contextExplorerUnavailable =>
      'Repartição do contexto indisponível';

  @override
  String get contextRetry => 'Tentar novamente';

  @override
  String get settingsFieldOptional => 'Opcional';

  @override
  String get settingsFilterHint => 'Filtrar esta lista';

  @override
  String get settingsValueNotAvailable => 'Ainda não disponível';

  @override
  String get settingsNoEntriesYet => 'Ainda não há nada aqui';

  @override
  String get settingsChangedBadge => 'Alterado';

  @override
  String get ssoConnectionCardDescription =>
      'Escolha como as pessoas entram neste servidor e depois ative essa conexão.';

  @override
  String get ssoUseSamlForSignIn => 'Usar SAML para entrar';

  @override
  String get ssoUseOidcForSignIn => 'Usar OpenID Connect para entrar';

  @override
  String get ssoSaveConnection => 'Salvar conexão';

  @override
  String get ssoStateLive => 'Ativo';

  @override
  String get ssoStateConfiguredOff => 'Configurado, desativado';

  @override
  String get ssoStateOnIncomplete => 'Ativado, incompleto';

  @override
  String get ssoStateActive => 'Ativo';

  @override
  String get ssoStateAllowed => 'Permitido';

  @override
  String get ssoStateNoToken => 'Sem token';

  @override
  String get ssoSummaryDirectorySync => 'Sincronização de diretório';

  @override
  String get ssoSummaryManualPairing => 'Emparelhamento manual';

  @override
  String get ssoNoMethodLiveNote =>
      'Nenhum método de entrada está ativo. Os dispositivos novos entram com um convite ou uma chave de emparelhamento até você configurar uma conexão e ativá-la.';

  @override
  String get ssoMethodSamlBlurb =>
      'Para provedores de identidade que falam SAML 2.0, como Okta, Entra ID ou Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Para provedores de identidade que falam OpenID Connect. Normalmente o mais simples de configurar dos dois.';

  @override
  String get ssoGroupIdentityProvider => 'Provedor de identidade';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'De onde vêm as asserções e como este servidor as verifica.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Em qual emissor este servidor confia e o cliente com que se autentica.';

  @override
  String get ssoSpEntityIdShortLabel => 'ID de entidade do SP';

  @override
  String get ssoSpEntityIdDescription =>
      'Deixe em branco para derivá-lo da URL do servidor.';

  @override
  String get ssoIssuerDescription =>
      'A URL base que serve o documento de descoberta do provedor.';

  @override
  String get ssoSecretStored => 'Guardado';

  @override
  String get ssoGroupHandoff => 'O que o seu provedor de identidade precisa';

  @override
  String get ssoGroupHandoffDescription =>
      'Cole estes valores no aplicativo que você criou no seu provedor.';

  @override
  String get ssoOriginUnknownTitle =>
      'Este servidor não conhece a sua URL pública';

  @override
  String get ssoOriginUnknownBody =>
      'As URLs de entrada e de retorno são criadas a partir dela, por isso o seu provedor não consegue alcançar este servidor até definir uma. Adicione uma URL pública ou ative um túnel em Servidor → Conexão.';

  @override
  String get ssoAcsUrlLabel => 'URL do serviço consumidor de asserções (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'Para onde o seu provedor envia a asserção assinada.';

  @override
  String get ssoSpEntityIdResolvedLabel =>
      'ID de entidade do provedor de serviço';

  @override
  String get ssoMetadataUrlLabel => 'URL de metadados do SP';

  @override
  String get ssoMetadataUrlDescription =>
      'Provedores que importam metadados podem buscá-los aqui.';

  @override
  String get ssoRedirectUriLabel => 'URI de redirecionamento';

  @override
  String get ssoRedirectUriDescription =>
      'Adicione-a às URIs de redirecionamento permitidas da aplicação do seu provedor.';

  @override
  String get ssoSignInUrlLabel => 'URL de entrada';

  @override
  String get ssoSignInUrlDescription =>
      'Envie as pessoas para aqui para iniciar uma entrada por logon único.';

  @override
  String get ssoGroupAttributeMapping => 'Mapeamento de atributos';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Qual claim carrega cada campo. Mantenha os padrões, a não ser que o seu provedor os renomeie.';

  @override
  String get ssoGroupAccess => 'Acesso e funções';

  @override
  String get ssoGroupAccessDescription =>
      'O que alguém que entra com sucesso pode fazer.';

  @override
  String get ssoDefaultRoleShortLabel => 'Função padrão';

  @override
  String get ssoDefaultRoleDescription =>
      'Atribuída a quem não corresponde a nenhum mapeamento abaixo.';

  @override
  String get ssoRoleMapShortLabel => 'Mapeamento de grupo para função';

  @override
  String get ssoRoleMapDescription =>
      'Vence o primeiro grupo correspondente. A função de proprietário não pode ser concedida assim.';

  @override
  String get ssoRoleMapGroupHint => 'Nome do grupo no seu provedor';

  @override
  String get ssoRoleMapAdd => 'Adicionar mapeamento';

  @override
  String get ssoRoleMapEmpty =>
      'Sem mapeamentos: todos recebem a função padrão.';

  @override
  String get ssoClockSkewShortLabel => 'Desvio de relógio';

  @override
  String get ssoClockSkewDescription =>
      'Segundos de tolerância nos carimbos de data e hora das asserções. 90 serve para a maioria dos provedores.';

  @override
  String get ssoScimGenerate => 'Gerar token';

  @override
  String get ssoScimTokenOnceBody =>
      'Copiado para a área de transferência. Ele aparece uma única vez e não pode ser recuperado, então cole no seu provedor agora.';

  @override
  String get ssoPairingCardTitle => 'Emparelhamento manual';

  @override
  String get ssoPairingCardDescription =>
      'A outra entrada para este servidor: códigos de convite e chaves de emparelhamento, para dispositivos que não passam pelo logon único.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count de $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Nenhum provedor está conectado, então o runtime de agentes integrado não tem onde rodar. Adicione uma chave de API ou entre em um deles abaixo.';

  @override
  String get providersFilterHint => 'Filtrar provedores';

  @override
  String get providersNoneMatch => 'Nada corresponde a este filtro';

  @override
  String get providerDeniedHereTitle => 'Negado neste espaço de trabalho';

  @override
  String get providerDeniedHereBody =>
      'Os agentes daqui não podem usar este provedor, mesmo estando conectado. Outros espaços de trabalho não são afetados.';

  @override
  String get providerNeedsSignIn => 'Entre para usar este provedor';

  @override
  String get providerNeedsApiKey =>
      'Adicione uma chave de API para usar este provedor';

  @override
  String get providerApiKeyLabel => 'Chave de API';

  @override
  String get providerGenerationDefaults => 'Padrões do provedor';

  @override
  String get providerNoModelsYet =>
      'Nenhum modelo informado ainda. Conecte o provedor e depois sincronize.';

  @override
  String get providerModelsFilterHint => 'Filtrar modelos';

  @override
  String get adaptersNoneReadyNote =>
      'Nenhuma das CLIs de runners do catálogo foi encontrada nesta máquina. Instale uma e depois atualize.';

  @override
  String get adaptersFilterHint => 'Filtrar runners';

  @override
  String get adaptersLaunchGroup => 'Inicialização';

  @override
  String get adaptersLaunchGroupDescription =>
      'O que este runner recebe quando um agente o inicia. Você pode configurar isto antes mesmo de instalar a CLI.';

  @override
  String get adaptersEnvNone => 'Nenhuma definida';

  @override
  String adaptersEnvCount(int count) {
    return '$count definidas';
  }

  @override
  String get adapterArgumentsDescription =>
      'Anexados à linha de comando do runner a cada inicialização.';

  @override
  String get settingsStateFailed => 'Falhou';

  @override
  String get providerAppsGroupServer => 'Agir como o servidor';

  @override
  String get providerAppsGroupServerDescription =>
      'Usado pelos espaços de trabalho que seguem os apps de login deste servidor. Um espaço de trabalho com apps próprios configura o App dele em Espaço de trabalho → Integrações.';

  @override
  String get providerAppsGroupPrConversations => 'Conversas de pull request';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Como os desenvolvedores podem conversar com este servidor no GitHub nos espaços de trabalho que seguem este servidor. Um espaço de trabalho com apps próprios tem um bot próprio em Espaço de trabalho → Integrações. Funciona sem webhook nem URL pública: o servidor faz polling.';

  @override
  String get providerAppBotLogin => 'Login do bot';

  @override
  String get providerAppBotLoginEmpty =>
      'Teste a conexão para resolver o login do bot.';

  @override
  String get providerAppAskOnGitHub => 'Perguntar no GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Mencione o login do bot acima em um comentário de pull request — o sufixo [bot] é opcional — para pedir uma revisão ou fazer uma pergunta, responda nos threads de revisão dele, ou adicione a etiqueta `ai-review` para pedir uma revisão.';

  @override
  String get providerAppsGroupSignIn => 'Entrada das pessoas';

  @override
  String get providerAppsGroupSignInDescription =>
      'Permite que cada membro conecte a própria conta e obtenha credenciais próprias.';

  @override
  String get providerAppCapActsAsServer => 'Age como o servidor';

  @override
  String get providerAppCapSignsIn => 'Faz as pessoas entrarem';

  @override
  String get portLabel => 'Porta';

  @override
  String get mcpBridgedToolsLabel => 'Ferramentas';

  @override
  String get guardrailFamilyFiles => 'Arquivos';

  @override
  String get guardrailFamilyGit => 'Git e pull requests';

  @override
  String get guardrailFamilyMachine => 'Máquina e rede';

  @override
  String get guardrailFamilyControl => 'Segredos e espaço de trabalho';

  @override
  String get guardrailScopeFieldLabel => 'Editando regras para';

  @override
  String get guardrailScopeFieldDescription =>
      'Um escopo mais estreito prevalece sobre um mais amplo. As regras definidas aqui aplicam-se por cima do que é herdado.';

  @override
  String get guardrailClearAllHere => 'Limpar tudo';

  @override
  String get guardrailFamilyCommands => 'Comandos';

  @override
  String get guardrailStandingApproval => 'Aprovação temporária';

  @override
  String guardrailEntryAllow(String what) {
    return 'Permitido: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Perguntar primeiro: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Negado: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'branches $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'caminhos $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'hosts $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'comandos $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'ferramentas $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'comandos que começam com $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'no máximo $count de uma vez';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'no máximo $amount centavos';
  }

  @override
  String get guardrailCoversEverything => 'toda ação desse tipo';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'por $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'termina $time';
  }

  @override
  String get guardrailEntryNoEnd => 'até ser revogada';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Revogar: $entry';
  }

  @override
  String get guardrailRevokeFailed =>
      'Não foi possível revogar. Tente de novo.';

  @override
  String get guardrailEntryInactive => 'sem efeito enquanto estiver em Negar';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Permitida em $count casos listados abaixo',
      one: 'Permitida em 1 caso listado abaixo',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count aprovações temporárias para todo o espaço de trabalho também se aplicam aqui.',
      one:
          '1 aprovação temporária para todo o espaço de trabalho também se aplica aqui.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count aprovações temporárias estão definidas para espaços ou agentes específicos. Escolha Espaço ou Agente acima para vê-las.',
      one:
          '1 aprovação temporária está definida para um único espaço ou agente. Escolha Espaço ou Agente acima para vê-la.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandbox';

  @override
  String get sandboxingCardDescription =>
      'Se o trabalho dos agentes roda isolado deste host e o que um agente isolado ainda consegue alcançar.';

  @override
  String get sandboxBackendNoneActive => 'Host, sem isolamento';

  @override
  String get sandboxSummaryHost => 'Host';

  @override
  String get sandboxGroupIsolation => 'Isolamento';

  @override
  String get sandboxGroupIsolationDescription =>
      'Onde os processos e as gravações de arquivos de um agente acontecem de fato.';

  @override
  String get sandboxGroupAgentActions => 'O que os agentes podem fazer';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Se fazer push, abrir um pull request e aceder à rede é permitido, requer confirmação ou é negado define-se nas permissões dos agentes.';

  @override
  String get sandboxBackendFieldDescription =>
      'O modo automático escolhe o mais forte que este host suporta. Fixe um para que não mude sozinho.';

  @override
  String get sandboxSummaryInForce => 'Em vigor';

  @override
  String get rigsInstallHintLabel => 'Como instalar';

  @override
  String get rigsStarting => 'Iniciando';

  @override
  String get rigsResidentMemory => 'Memória residente';

  @override
  String get notInstalledLabel => 'Não instalado';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method tem alterações não salvas';
  }

  @override
  String get collapseComment => 'Recolher comentário';

  @override
  String get expandComment => 'Expandir comentário';

  @override
  String get suggestedChange => 'Alteração sugerida';

  @override
  String get emptyComment => 'Comentário vazio';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respostas',
      one: '1 resposta',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversas não resolvidas',
      one: '1 conversa não resolvida',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Revisão pendente';

  @override
  String failedToResolveConversation(String error) {
    return 'Não foi possível atualizar a conversa: $error';
  }

  @override
  String get addSingleComment => 'Adicionar um único comentário';

  @override
  String get addToReview => 'Adicionar à revisão';

  @override
  String get startAReview => 'Iniciar uma revisão';

  @override
  String get commentModeAgent => 'Agente';

  @override
  String get commentModeComment => 'Comentário';

  @override
  String get commentModeReview => 'Revisão';

  @override
  String get commentDestination => 'Destino do comentário';

  @override
  String get commentHintAgent => 'Enviar ao agente...';

  @override
  String get commentHintReview => 'Adicionar à revisão...';

  @override
  String get reviewNeedsABody =>
      'Escreve um resumo ou adiciona primeiro um comentário em linha';

  @override
  String get reviewSubmitted => 'Revisão enviada';

  @override
  String get finishYourReview => 'Concluir a tua revisão';

  @override
  String get commentVerdict => 'Comentar';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comentários pendentes',
      one: '1 comentário pendente',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'e mais $count';
  }

  @override
  String get queuedCommentHint =>
      'Este comentário será enviado quando submeteres a tua revisão.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Linhas $start a $end';
  }

  @override
  String get claudeAccountsTitle => 'Contas do Claude Code';

  @override
  String get claudeAccountsDescription =>
      'Cada conta é um início de sessão do Claude Code separado. As execuções usam as contas associadas abaixo, por esta ordem.';

  @override
  String get claudeAccountsEmpty => 'Ainda não há contas';

  @override
  String get claudeAccountAdd => 'Adicionar conta';

  @override
  String get claudeAccountSignIn => 'Iniciar sessão';

  @override
  String get claudeAccountSignInAgain => 'Iniciar sessão novamente';

  @override
  String get claudeAccountSignInHint =>
      'Execute isto num terminal no servidor. Abre um navegador para concluir o início de sessão e escreve a credencial na pasta desta conta.';

  @override
  String get claudeAccountSignedOut => 'Sessão terminada';

  @override
  String get claudeAccountExpired => 'Sessão expirada';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'A sessão expirou às $when. Inicie sessão novamente para usar esta conta.';
  }

  @override
  String get claudeAccountMakeDefault => 'Definir como predefinida';

  @override
  String get claudeAccountDefault => 'Predefinida';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Remover $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'A sessão da conta é terminada e a sua pasta é eliminada do servidor. O início de sessão em si não é afetado.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Não foi possível verificar esta conta: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% usado';
  }

  @override
  String get accountPoolStrategy => 'Rotação';

  @override
  String get accountPoolPinned => 'Fixa';

  @override
  String get accountPoolRoundRobin => 'À vez';

  @override
  String get accountPoolSerial => 'Um de cada vez';

  @override
  String get accountPoolPinnedHint =>
      'Começar sempre pela primeira conta. As restantes ficam como reserva se falhar.';

  @override
  String get accountPoolRoundRobinHint =>
      'Distribuir as execuções pelas contas, passando à seguinte em cada envio.';

  @override
  String get accountPoolSerialHint =>
      'Esgotar a primeira conta antes de passar à seguinte.';

  @override
  String get accountPoolMoveUp => 'Mover para cima';

  @override
  String get accountPoolMoveDown => 'Mover para baixo';

  @override
  String get accountPoolUsingAll =>
      'Nada associado — todas as contas são usadas, por esta ordem.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'sem quota até $when';
  }

  @override
  String get accountPoolSignedOut => 'sessão terminada';

  @override
  String get accountPoolExpired => 'sessão expirada';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Não foi possível carregar a rotação: $error';
  }

  @override
  String get providerSignedInAccount => 'conta com sessão iniciada';

  @override
  String failedToPostReply(String error) {
    return 'Não foi possível publicar a resposta: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Não foi possível publicar o comentário: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Linha $line';
  }

  @override
  String get viewInDiff => 'Ver no diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Conta anterior';

  @override
  String get subscriptionUsageNextAccount => 'Conta seguinte';

  @override
  String inReplyTo(String path) {
    return 'Em resposta a $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Esta conta não reporta qualquer utilização.';

  @override
  String get subscriptionUsageCredits => 'Créditos';

  @override
  String get subscriptionUsageBalance => 'Saldo';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return 'Restam $amount';
  }

  @override
  String get reviewHubStaticRule => 'Regra estática';

  @override
  String get reviewHubStarted => 'Revisão iniciada';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Encontrado por uma regra determinista ($rule) numa linha adicionada por este pull request — não por um agente revisor.';
  }

  @override
  String get prReviewArtifactTab => 'Revisão de PR';

  @override
  String get prReviewRunning => 'Revisando esta pull request…';

  @override
  String get prReviewStarting => 'A iniciar a revisão…';

  @override
  String get prReviewStartingBody =>
      'A preparar a worktree desta pull request. Os revisores começam assim que estiver pronta.';

  @override
  String get prReviewFailed => 'A revisão falhou.';

  @override
  String get prReviewRerunning => 'Revisando novamente…';

  @override
  String get prReviewNoOpenFindings => 'Sem apontamentos abertos';

  @override
  String prReviewOpenFindings(int count) {
    return '$count apontamentos abertos';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used de $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return '$posted comentário(s) publicado(s) pelo bot. $skipped ignorado(s) (sem âncora de ficheiro), $failed falhou/falharam.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count constatação(ões) apontam para código que este pull request não altera ($files). O GitHub só aceita comentários inline no diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Ainda sem constatações';

  @override
  String get reviewNoFindingsHint =>
      'As constatações aparecem aqui à medida que os agentes as publicam.';

  @override
  String reviewShowDismissed(int count) {
    return 'Mostrar $count descartadas';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Ocultar $count descartadas';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count divergências entre revisores detetadas',
      one: '1 divergência entre revisores detetada',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Tipo';

  @override
  String get reviewFilterStatus => 'Estado';

  @override
  String get reviewKindBug => 'Erro';

  @override
  String get reviewKindSuggestion => 'Sugestão';

  @override
  String get reviewKindRecommendation => 'Recomendação';

  @override
  String get reviewKindQuestion => 'Pergunta';

  @override
  String get reviewKindTicket => 'Ticket';

  @override
  String get spaceAllPrsMerged =>
      'Todas as pull requests deste espaço foram mescladas. Arquivar este espaço?';

  @override
  String get spaceKeepAfterMerge => 'Não, manter este espaço';

  @override
  String get spaceKeepAfterMergeHint =>
      'Você não receberá essa pergunta novamente para este espaço.';

  @override
  String get archiveSpace => 'Arquivar espaço';

  @override
  String get archivedSpaces => 'Espaços arquivados';

  @override
  String get archivedSpacesEmpty => 'Nenhum espaço arquivado';

  @override
  String get restoreSpace => 'Restaurar';

  @override
  String get archivedConversations => 'Conversas arquivadas';

  @override
  String get archivedConversationsEmpty => 'Nenhuma conversa arquivada';

  @override
  String get restoreConversation => 'Restaurar';

  @override
  String archivedWhen(String time) {
    return 'Arquivado $time';
  }

  @override
  String get deleteSpacePermanently => 'Excluir permanentemente';

  @override
  String get renameSpace => 'Renomear espaço';

  @override
  String get renameConversation => 'Renomear conversa';

  @override
  String get spaceActions => 'Ações do espaço';

  @override
  String get editSpaceRepos => 'Editar repositórios';

  @override
  String get editSpaceReposTitle => 'Repositórios do espaço';

  @override
  String get editSpaceReposWarning =>
      'Adicionar um repositório faz o checkout dele neste espaço; remover um exclui a pasta dele.';

  @override
  String get newSkill => 'Nova competência';

  @override
  String get newItemAction => 'Novo';

  @override
  String get zoomIn => 'Aproximar';

  @override
  String get zoomOut => 'Afastar';

  @override
  String get resetZoom => 'Repor o zoom';

  @override
  String get imageHostedOnGitHub => 'Imagem alojada no GitHub';

  @override
  String get imageOpenExternally => 'Imagem · abrir externamente';

  @override
  String get memoryScopeAll => 'Todos os escopos';

  @override
  String get memoryScopeWorkspace => 'Todo o espaço de trabalho';

  @override
  String get memoryScopeFilterLabel => 'Filtrar por escopo';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Limitado ao repositório $repo';
  }

  @override
  String get toolScreenshot => 'Captura de ecrã do agente';

  @override
  String get toolImageUnavailable => 'Imagem indisponível';

  @override
  String toolImagesUnavailable(int count) {
    return '$count imagens indisponíveis';
  }

  @override
  String get shakeUnavailable => 'A limpeza não está disponível neste servidor';

  @override
  String get shakeNothing =>
      'Nada a limpar — os turnos recentes estão protegidos';

  @override
  String shakeDone(int tokens) {
    return 'Cerca de $tokens tokens libertados';
  }

  @override
  String get compactionDivider => 'Compactado';

  @override
  String compactionDividerCount(int count) {
    return 'Compactado · $count mensagens dobradas';
  }

  @override
  String get composerDropToAttach => 'Solte para anexar';

  @override
  String get composerAttachmentUploading => 'A carregar…';

  @override
  String get composerAttachmentReady => 'Pronto';

  @override
  String get composerAttachmentUploadFailed => 'Falha ao carregar';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'O ficheiro excede o limite de $limit';
  }

  @override
  String get composerAttachmentUnreadable =>
      'Não foi possível ler este ficheiro';

  @override
  String get composerAttachmentWaitForUploads =>
      'Aguarde até terminar o carregamento dos anexos';

  @override
  String get composerAttachmentResolveFailures =>
      'Tente carregar novamente os anexos com falha ou remova-os antes de enviar';

  @override
  String get attachmentUnavailable => 'Anexo indisponível';

  @override
  String get attachmentUnavailableDetail =>
      'Este anexo já não está em memória. Anexe-o novamente para pré-visualizar.';

  @override
  String get attachmentPreviewFailed => 'Não foi possível abrir este ficheiro';

  @override
  String get attachmentPreviewUnsupported =>
      'Sem pré-visualização para este tipo de ficheiro';

  @override
  String get attachmentTooLargeToPreview =>
      'Demasiado grande para pré-visualizar';

  @override
  String get attachmentOpenExternally => 'Abrir na aplicação predefinida';

  @override
  String get asideEmpty => 'Ainda não há nada com que trabalhar';

  @override
  String get asideFailed => 'Não foi possível obter uma resposta';

  @override
  String get handoffTitle => 'Transferência';

  @override
  String get asideTitle => 'Pergunta lateral';

  @override
  String get attachFilesOrDrop => 'Anexar ficheiros — ou solte-os aqui';

  @override
  String composerExpand(String shortcut) {
    return 'Expandir o editor ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Recolher o editor ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Afinar o objetivo';

  @override
  String get guidedGoalIntro =>
      'Um agente a trabalhar sem supervisão precisa de saber exatamente quando terminou. Primeiro, algumas perguntas.';

  @override
  String get guidedGoalAnswerHint => 'A tua resposta';

  @override
  String get guidedGoalNext => 'Seguinte';

  @override
  String get guidedGoalStart => 'Iniciar o objetivo';

  @override
  String get guidedGoalSkip => 'Ignorar e executar como está';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Ainda por especificar: $items';
  }

  @override
  String get conversationTreeTitle => 'Árvore da conversa';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ramos',
      one: '1 ramo',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Continuar a partir daqui';

  @override
  String get conversationTreeFork => 'Bifurcar numa nova conversa';

  @override
  String get conversationTreeCurrent => 'Neste ramo';

  @override
  String get conversationTreeEmpty => 'Ainda nada aqui';

  @override
  String get conversationTreeForked => 'Bifurcada numa nova conversa';

  @override
  String get conversationTreeSwitched =>
      'Vai continuar a partir dessa mensagem';

  @override
  String exportSaved(String path) {
    return 'Guardado em $path';
  }

  @override
  String get exportFailed => 'Não foi possível escrever a exportação';

  @override
  String get dumpCopied => 'Transcrição copiada para a área de transferência';

  @override
  String get messageQueueHint =>
      'Continue digitando para enfileirar os próximos ajustes';

  @override
  String get steerNow => 'Orientar';

  @override
  String get steerForce => 'Parar e enviar';

  @override
  String get steeringQueueLabel => 'Mensagens de orientação na fila';

  @override
  String get steeringDeliverUnavailable =>
      'Nenhum agente em execução pode recebê-lo agora — ele fica na fila.';

  @override
  String get reorderSteeringCard => 'Reordenar mensagem na fila';

  @override
  String get editSteeringCard => 'Editar mensagem na fila';

  @override
  String get deleteSteeringCard => 'Excluir mensagem na fila';

  @override
  String get steeringBadge => 'Orientado';

  @override
  String get settingsSandboxLabel => 'Sandbox';

  @override
  String get sandboxExecGrantsTitle => 'Permissões de execução';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programas que os agentes podem executar a partir da sua cópia de trabalho dos teus repositórios. Cada entrada foi aprovada por ti quando a sandbox perguntou.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Ainda não há decisões registadas. Serás questionado na primeira vez que um agente precisar de executar um programa a partir da sua cópia de trabalho.';

  @override
  String get sandboxExecGrantRevoke => 'Revogar';

  @override
  String get sandboxExecGrantAllowed => 'Permitido';

  @override
  String get sandboxExecGrantBlocked => 'Bloqueado';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Revogar esta decisão?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Serás questionado novamente da próxima vez que um agente precisar de executar um programa a partir desta cópia.';

  @override
  String get sandboxExecGrantsSearchHint => 'Pesquisar caminhos';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Nenhuma permissão corresponde à sua pesquisa';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Arquivos da demo';

  @override
  String get demoFilePickerBody =>
      'A demo simula os envios: escolha um e ele se anexa à sua mensagem sem tocar em nenhum disco.';

  @override
  String get demoFilePickerAttach => 'Anexar';

  @override
  String get demoReadOnlySave => 'Somente leitura na demo';

  @override
  String get demoBadgeTooltip =>
      'Você está a explorar uma demo. Os dados são fictícios e os agentes seguem um guião.';

  @override
  String get demoFirstRunTitle => 'Está numa demo ao vivo';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Esta é a aplicação real sobre código real — só os dados são inventados. Os agentes transmitem execuções genuínas a partir de um guião, por isso nada chega a um modelo e nada corre numa máquina. O seu espaço de trabalho é só seu e desaparece ao fim de $minutes minutos.';
  }

  @override
  String get demoFirstRunDismiss => 'Entendi';

  @override
  String get demoTourTitle => 'Por onde começar';

  @override
  String get demoTourSubtitle =>
      'Quatro sítios que mostram o que a aplicação faz mesmo.';

  @override
  String get demoTourSkip => 'Ignorar';

  @override
  String get demoTourStarRepo => 'Dar uma estrela no GitHub';

  @override
  String get demoTourOpen => 'Abrir';

  @override
  String get demoTourSpacesTitle => 'Falar com um agente';

  @override
  String get demoTourSpacesBody =>
      'Envie uma mensagem num espaço e veja uma execução chegar — raciocínio, chamadas a ferramentas e custo, tal como numa execução real.';

  @override
  String get demoTourReviewTitle => 'Rever um pull request';

  @override
  String get demoTourReviewBody =>
      'Abra o #412. Deixe um comentário inline ou submeta uma revisão: as suas palavras aparecem no tópico e ficam lá.';

  @override
  String get demoTourTicketsTitle => 'Acompanhar o trabalho';

  @override
  String get demoTourTicketsBody =>
      'Tickets, tarefas e planos estão ligados às mesmas conversas que os agentes estão a ter.';

  @override
  String get demoTourInboxTitle => 'Ver toda a operação';

  @override
  String get demoTourInboxBody =>
      'Cada alerta de cada pilar chega a uma única caixa de entrada — revisões, tickets, execuções e reuniões.';

  @override
  String get demoUnavailableTitle => 'Indisponível na demo';

  @override
  String get demoUnavailableTerminal =>
      'Um terminal executa uma shell real no servidor. A demo não tem qualquer superfície de execução — é isso que permite abri-la ao público em segurança.';

  @override
  String get demoUnavailableRig =>
      'Um enclosure é uma máquina virtual descartável conduzida por um agente. A demo não arranca nenhuma: um endpoint público capaz de lançar uma VM não é uma demo.';

  @override
  String get demoUnavailableEditor =>
      'O editor no browser executa um processo code-server sobre um checkout real. A demo não tem nem um nem outro.';

  @override
  String get demoUnavailableFeeds =>
      'A demonstração lê feeds reais, mas a sua lista de subscrições é fixa. Adicionar ou remover um está desativado aqui.';

  @override
  String get demoUnavailableForge =>
      'A demo não guarda credenciais e nunca contacta o GitHub, o GitLab ou o Linear. Os seus pull requests são fixtures e os seus comentários ficam locais.';

  @override
  String get demoUnavailableModels =>
      'A demo não chama nenhum modelo. As execuções de agentes são reprodução guionada — por isso não custam nada nem chegam a nenhum fornecedor.';

  @override
  String get demoUnavailableMcp =>
      'A superfície de ferramentas MCP não está montada na demo, por isso nenhum cliente externo se pode ligar.';

  @override
  String get demoUnavailableRepos =>
      'A demo não obtém código nem executa git. O repositório que vê é uma fixture por trás dos pull requests.';

  @override
  String get demoUnavailableSkills =>
      'Instalar uma skill descarrega e analisa código. A demo não descarrega nada.';

  @override
  String get demoUnavailableSso =>
      'O início de sessão único é configuração do servidor. A demo autentica-o como convidado temporário.';

  @override
  String get demoUnavailableAudio =>
      'Gravar e ditar exigem captura de áudio e um modelo de voz no anfitrião. A demo não inclui nenhum: as suas reuniões são transcrições sem reprodução.';

  @override
  String get demoUnavailableServerAdmin =>
      'Isto é administração do servidor. A demo dá-lhe um espaço de trabalho descartável e nada além disso.';

  @override
  String get demoUnavailablePipelines =>
      'As pipelines não podem ser executadas aqui. Um visitante que consiga escrever um passo bash e iniciá-lo — à mão ou através de um gatilho de evento — está a executar código neste anfitrião.';

  @override
  String get settingsBackupRestore => 'Backup e restauração';

  @override
  String get settingsBackupRestoreDescription =>
      'Instantâneos de todos os bancos de dados deste servidor, além de exportar, importar e excluir um espaço de trabalho.';

  @override
  String get backupSnapshotsLabel => 'Instantâneos da instalação';

  @override
  String get backupSnapshotsExplainer =>
      'Um instantâneo copia cada banco de dados para uma pasta com data e hora no host do servidor. Restaurar a instalação inteira é copiar essa pasta de volta com o servidor parado; um único espaço de trabalho pode ser restaurado aqui.';

  @override
  String get backupNowAction => 'Fazer backup agora';

  @override
  String backupSnapshotWritten(String path) {
    return 'Instantâneo gravado em $path';
  }

  @override
  String get backupNoSnapshots =>
      'Ainda não há instantâneos da instalação. Crie um agora ou use um pipeline agendado para backups do espaço de trabalho.';

  @override
  String get backupSnapshotComplete => 'Completo';

  @override
  String get backupDeleteSnapshotLabel => 'Excluir instantâneo';

  @override
  String get backupDeleteSnapshotDescription =>
      'Remova este instantâneo permanentemente do servidor. Baixe-o antes se quiser mantê-lo.';

  @override
  String get backupDeleteSnapshotAction => 'Excluir instantâneo';

  @override
  String get backupDeleteSnapshotTitle => 'Excluir este instantâneo?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Excluir $name do servidor? Todos os bancos de dados deste instantâneo serão perdidos. Não é possível desfazer.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Instantâneo $name excluído.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count espaços de trabalho',
      one: '1 espaço de trabalho',
      zero: 'Nenhum espaço de trabalho',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count espaços de trabalho não capturados',
      one: '1 espaço de trabalho não capturado',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Caminho no servidor';

  @override
  String get backupScheduledLabel => 'Backups agendados';

  @override
  String get backupScheduledExplainer =>
      'Cópias salvas pelo pipeline de backup de cada espaço de trabalho. Defina o agendamento e a retenção nesse pipeline.';

  @override
  String get backupScheduledNone => 'Ainda não há backups';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count backups',
      one: '1 backup',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Último backup: $time';
  }

  @override
  String get backupListForbidden =>
      'Você precisa da função de administrador neste espaço de trabalho para ver os backups.';

  @override
  String get backupScheduledDeleteTitle => 'Excluir este backup?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Excluir do servidor o backup de $date de $name? Esta ação não pode ser desfeita.';
  }

  @override
  String get backupScheduledDeleteDone => 'Backup excluído.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Espaço de trabalho excluído';

  @override
  String get backupRestoreAction => 'Restaurar';

  @override
  String get backupRestoreTitle => 'Restaurar espaço de trabalho';

  @override
  String backupRestoreBody(String name) {
    return 'Isto substitui tudo em $name pela cópia guardada neste instantâneo. Tudo o que esse espaço de trabalho fez desde então é perdido, e não dá para desfazer.';
  }

  @override
  String backupRestoreDone(String name) {
    return '$name restaurado a partir do instantâneo.';
  }

  @override
  String get backupWorkspaceUnknown => 'Não está mais neste servidor';

  @override
  String get backupWorkspaceDataLabel => 'Dados do espaço de trabalho';

  @override
  String get backupWorkspaceDataExplainer =>
      'Um espaço de trabalho é um único arquivo de banco de dados, então exportá-lo copia esse arquivo em vez de despejar tabela por tabela. Importar substitui tudo no espaço de trabalho de destino pelo arquivo indicado.';

  @override
  String get backupExportAction => 'Exportar';

  @override
  String backupExportDone(String path) {
    return 'Exportado para $path';
  }

  @override
  String get backupExportedFileLabel => 'Arquivo exportado no servidor';

  @override
  String get backupImportAction => 'Importar';

  @override
  String backupImportTitle(String name) {
    return 'Importar para $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Isto substitui tudo em $name pelo conteúdo do arquivo. O que esse espaço de trabalho tem agora é perdido, e não dá para desfazer.';
  }

  @override
  String get backupImportSourceLabel =>
      'Arquivo de banco de dados do espaço de trabalho';

  @override
  String get backupImportSourceDescription =>
      'Um arquivo .db que o servidor consiga ler. Os caminhos são resolvidos no host do servidor, não neste dispositivo.';

  @override
  String backupImportDone(String name) {
    return 'Importado para $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name desaparece de todas as listas e buscas. Seu arquivo de banco de dados continua no disco, os backups continuam incluindo ele, e nada recupera esse espaço automaticamente.';
  }

  @override
  String get backupExportDescription =>
      'Grave uma cópia no servidor ou baixe uma para este dispositivo.';

  @override
  String get backupExportOnServerAction => 'Salvar no servidor';

  @override
  String get backupDownloadAction => 'Baixar';

  @override
  String backupDownloadSaved(String path) {
    return 'Salvo em $path';
  }

  @override
  String get backupDownloadInBrowser => 'Seu navegador está cuidando disso.';

  @override
  String get backupRestoreFromDeviceLabel =>
      'Restaurar a partir deste dispositivo';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Escolha aqui um arquivo de banco de dados de espaço de trabalho e o Control Center o envia ao servidor. É o caminho que funciona quando o servidor não é esta máquina.';

  @override
  String get backupUploadAction => 'Escolher um arquivo e enviar';

  @override
  String get backupTransferUnavailable =>
      'As transferências de arquivos ainda não estão configuradas para esta conexão. Reconecte-se ao servidor para baixar ou enviar um backup.';

  @override
  String get backupTransferForbidden =>
      'O servidor recusou. Baixar um espaço de trabalho exige o papel admin do espaço de trabalho. Restaurar um exige o proprietário do servidor, que também precisa ser proprietário desse espaço de trabalho. Um instantâneo completo exige o proprietário do servidor.';

  @override
  String get backupTransferUnsupported =>
      'Este servidor não expõe nenhuma superfície de backup.';

  @override
  String get backupTransferTooLarge =>
      'O arquivo é maior do que o servidor aceita.';

  @override
  String get credentialGateWaitingTitle => 'À espera de uma credencial';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider não tem credencial';
  }

  @override
  String get credentialGateSignedOutTitle =>
      'O Claude Code tem a sessão terminada';

  @override
  String get credentialGateExpiredTitle =>
      'A tua sessão do Claude Code expirou';

  @override
  String get credentialGatePlanSpentTitle =>
      'Limite do plano do Claude Code atingido';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent está à espera para continuar.';
  }

  @override
  String get credentialGateWaitingRun =>
      'Uma execução está à espera para continuar.';

  @override
  String get credentialGateWatching =>
      'A vigiar a correção — a execução continua sozinha.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Fica livre às $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'A execução desiste às $time';
  }

  @override
  String get credentialGateCheckAgain => 'Verificar de novo';

  @override
  String get credentialGateCancelRun => 'Cancelar a execução';

  @override
  String get credentialGateAccountsTried => 'Contas tentadas';

  @override
  String get credentialGateClaudeSignInHint =>
      'Inicia sessão em Configurações → Adaptadores → Claude Code, ou executa o comando de início de sessão num terminal. A execução deteta-o sozinha.';

  @override
  String get credentialGateOpenSettings => 'Abrir as configurações';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'As contas do Claude Code associadas foram removidas';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Associe outra conta nas configurações de contas deste agente ou do espaço de trabalho, ou limpe a lista para usar a padrão. A execução continua sozinha.';

  @override
  String get accountPoolAllRemoved =>
      'Todas as contas desta lista foram removidas do servidor. Associe outra ou limpe a lista.';

  @override
  String get accountPoolClear => 'Limpar a lista';

  @override
  String get noModelsMatchSearch => 'Nenhum modelo corresponde à sua pesquisa';

  @override
  String profileTeamMembers(int count) {
    return 'Membros: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Nenhum pull request de $team neste espaço de trabalho';
  }

  @override
  String get profilePrStateFilterLabel => 'Filtrar pull requests por estado';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Tente outro título ou número de pull request';

  @override
  String get rigNetworkUnrestricted => 'Rede sem restrições';

  @override
  String get rigNetworkAllowAllHosts => 'Permitir todos os anfitriões';

  @override
  String get rigBrowserPermissionsTitle => 'Permissões do site';

  @override
  String get rigBrowserPermissionsTooltip => 'Permissões do site e rede';

  @override
  String get rigBrowserPermissionEmpty =>
      'Nenhum site pediu uma permissão ainda';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin quer usar $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Bloquear';

  @override
  String get rigBrowserPermissionCamera => 'Câmara';

  @override
  String get rigBrowserPermissionMicrophone => 'Microfone';

  @override
  String get rigBrowserPermissionNotifications => 'Notificações';

  @override
  String get rigBrowserPermissionGeolocation => 'Localização';

  @override
  String get rigBrowserPermissionPersistentStorage =>
      'Armazenamento persistente';

  @override
  String get rigBrowserPermissionClipboard => 'Área de transferência';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Captura de ecrã';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Permitir todos os anfitriões da rede?';

  @override
  String get rigNetworkBypassBody =>
      'Isto reinicia o ambiente isolado e elimina o trabalho sem commit que estiver no seu interior. Depois, o sistema convidado poderá aceder a qualquer anfitrião da rede até ser fechado.';

  @override
  String get rigNetworkRestartUnrestricted => 'Reiniciar sem restrições';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Este ambiente isolado pode aceder a todos os anfitriões da rede. Feche-o e abra um novo para repor as restrições predefinidas.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Este emulador Android já gere a sua própria rede, pelo que o Control Center não pode impor uma lista de anfitriões permitidos. Não é necessário reiniciar.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Colar a área de transferência neste ambiente?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center lerá a área de transferência do seu dispositivo e enviará o conteúdo para o ambiente. O conteúdo da área de transferência pode conter senhas ou outros segredos.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Copiar a área de transferência deste ambiente?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center lerá a área de transferência do ambiente e substituirá a área de transferência do seu dispositivo pelo conteúdo dela. Trate o conteúdo do ambiente como não confiável.';

  @override
  String get rigClipboardAllowTenMinutes => 'Permitir por 10 minutos';

  @override
  String get rigClipboardAlwaysAllow => 'Permitir sempre';

  @override
  String get rigClipboardSettingsTitle => 'Acesso à área de transferência';

  @override
  String get rigClipboardSettingsHint =>
      'Escolha quais transferências da área de transferência podem ser executadas sem perguntar. Permissões temporárias expiram após 10 minutos.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Sempre permitir colar em ambientes';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Enviar a área de transferência deste dispositivo para qualquer ambiente sem perguntar.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Sempre permitir copiar de ambientes';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Colocar conteúdo da área de transferência de qualquer ambiente neste dispositivo sem perguntar.';

  @override
  String get profileOverlayHint =>
      'Estes campos são você neste espaço. Campos vazios herdam o nome e o e-mail da conta. Trocar de espaço troca esta sobreposição.';

  @override
  String get stackStartNextPart => 'Começar a parte seguinte';

  @override
  String get stackPartNameTitle => 'Nome da parte';

  @override
  String get stackPartNameHint => 'ex.: migração';

  @override
  String get stackPublish => 'Publicar a pilha';

  @override
  String get stackSwitchDirty =>
      'Faça commit ou descarte as alterações antes de mudar de parte';

  @override
  String get stackCutFailed => 'Não foi possível começar a parte seguinte';

  @override
  String get stackPublishFailed => 'Não foi possível publicar a pilha';

  @override
  String get stackPublished => 'A pilha foi publicada como rascunhos';

  @override
  String get stackSection => 'Pilha';

  @override
  String get mergeConflictsButton => 'Conflitos';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos estão em conflito com $base',
      one: '1 arquivo está em conflito com $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Procurando os arquivos em conflito…';

  @override
  String get mergeConflictsLoadFailed =>
      'Não foi possível listar os arquivos em conflito';

  @override
  String get mergeConflictsNoneFound =>
      'Nenhum arquivo em conflito encontrado. O GitHub ainda pode estar atualizando este pull request.';

  @override
  String get askAiToFixConflicts => 'Pedir à IA para resolver os conflitos';

  @override
  String get fixConflictsStarted =>
      'Um agente está resolvendo os conflitos no chat deste pull request';

  @override
  String failedToStartConflictFix(String error) {
    return 'Não foi possível iniciar a resolução de conflitos: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Espaços de trabalho lembrados';

  @override
  String get repoLinkRememberedHint =>
      'Quando um repositório está vinculado a mais de um espaço de trabalho, abrir um link para ele pergunta qual espaço de trabalho usar. As escolhas que você pediu para lembrar aparecem aqui.';

  @override
  String get repoLinkRememberedEmpty => 'Nenhuma escolha lembrada ainda.';

  @override
  String get repoLinkForget => 'Esquecer';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'O espaço de trabalho não está mais disponível';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Escolha um espaço de trabalho';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo está vinculado a mais de um espaço de trabalho. Em qual este link deve abrir?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Lembrar minha escolha para este repositório';

  @override
  String get repoLinkWorkspaceOpen => 'Abrir';

  @override
  String get repoLinkUnlinkedTitle =>
      'Adicionar repositório a um espaço de trabalho';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Nenhum espaço de trabalho vincula $repo ainda. Adicione-o a um para abrir este link.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Adicionar a $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint =>
      'Escolha o checkout dele no servidor.';

  @override
  String get repoLinkUnlinkedCreate => 'Novo espaço de trabalho';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Dê um nome e depois escolha o checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Selecione o checkout de $repo na máquina que executa o servidor.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Nenhum dos repositórios adicionados é $repo, então o link abriu sem ele.';
  }

  @override
  String get windowMinimize => 'Minimizar';

  @override
  String get windowMaximize => 'Maximizar';

  @override
  String get windowRestore => 'Restaurar';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Sandbox nativo ainda não é compatível com $platform.';
  }

  @override
  String get continueWithoutSandbox => 'Continuar sem sandbox';

  @override
  String get sandboxCheckAgain => 'Verificar novamente';

  @override
  String get ideQuickOpen => 'Ir para o arquivo';

  @override
  String get ideQuickOpenHint => 'Pesquisar arquivos por nome';

  @override
  String get ideQuickOpenRecentlyOpened => 'Aberto recentemente';

  @override
  String get ideQuickOpenOpenToSide => 'Abrir ao lado';

  @override
  String get ideQuickOpenRemoveRecent => 'Remover dos abertos recentemente';

  @override
  String get ideQuickOpenNoRecent => 'Nenhum arquivo aberto recentemente';

  @override
  String get diffMarkFileViewed => 'Marcar como visto';

  @override
  String get diffMarkFileNotViewed => 'Marcar como não visto';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adições',
      one: '1 adição',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exclusões',
      one: '1 exclusão',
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
    return '$path, $status, $additions, $deletions, visto';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'renomeado de $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '1 arquivo',
    );
    return '$name, pasta, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, visto';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Linha adicionada $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Linha removida $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Linha $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Bloco $header';
  }

  @override
  String get diffLineBlank => 'vazia';

  @override
  String get diffCommentOnLineAction => 'Comentar nesta linha';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path marcado como visto';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path marcado como não visto';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Linhas adicionadas: $additions, linhas removidas: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Fechar $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'Um agente precisa de atenção';

  @override
  String get notifyAgentAwaitingInput =>
      'Quando um agente precisa de aprovação, resposta ou credenciais válidas, ou uma política bloqueia uma ação';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent precisa da sua aprovação';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Um agente precisa da sua aprovação';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent tem uma pergunta';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed =>
      'Um agente tem uma pergunta';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent está bloqueado por uma credencial';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Um agente está bloqueado por uma credencial';

  @override
  String notificationWaitReminder(String title) {
    return 'Ainda aguardando: $title';
  }

  @override
  String get killTerminal => 'Encerrar terminal';

  @override
  String get stopAgentCommand => 'Parar comando';

  @override
  String get agentCommandStopping => 'Parando…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count s';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Comando do agente $command, em execução há $elapsed';
  }

  @override
  String get serverLostTitle => 'A conexão com o servidor foi perdida';

  @override
  String get serverLostBody =>
      'O Control Center continua tentando se reconectar em segundo plano. Tente novamente agora ou vá para a tela de login para escolher um servidor.';

  @override
  String get serverLostRetrying => 'Reconectando…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Próxima tentativa em $seconds s';
  }

  @override
  String get serverLostReconnect => 'Tentar reconectar';

  @override
  String get serverLostSignIn => 'Ir para o login';

  @override
  String get serverEndedTitle => 'Não é possível reconectar ao servidor';

  @override
  String get shutdownSubtitleServer => 'O servidor está parando';

  @override
  String get skillEvalAbsent => 'Ausente vs. disponível';

  @override
  String get skillEvalAmbient => 'Skills disponíveis no ambiente';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Referência do artefato: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · repetição $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Tentativas';

  @override
  String get skillEvalAvailableEvent => 'Disponível';

  @override
  String get skillEvalBaseline => 'Hash da revisão anterior';

  @override
  String get skillEvalBodyLoad => 'Corpo carregado';

  @override
  String get skillEvalBudgetCents => 'Orçamento (centavos de US\$)';

  @override
  String get skillEvalBudgetNote =>
      'A avaliação paga usa o provedor e o orçamento selecionados. Os resultados da análise de segurança são separados.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Os orçamentos de assinatura acompanham o uso equivalente da API, não as faturas. Uma chamada em andamento pode ultrapassar o orçamento; nenhuma nova chamada é iniciada após atingir o limite. As análises de segurança são separadas.';

  @override
  String get skillEvalCancel => 'Cancelar execução';

  @override
  String get skillEvalCancelled => 'Cancelada';

  @override
  String get skillEvalCancelling => 'Cancelando';

  @override
  String get skillEvalComparison => 'Comparação';

  @override
  String get skillEvalCompleted => 'Concluída';

  @override
  String get skillEvalComposition => 'Composição';

  @override
  String get skillEvalCorpus => 'Conjunto de tarefas';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString repetições';
  }

  @override
  String get skillEvalCoverageComplete =>
      'Todas as tentativas planejadas foram observadas';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Hash do pacote atual: $hash';
  }

  @override
  String get skillEvalExport => 'Copiar JSON com dados ocultados';

  @override
  String get skillEvalFailed => 'Falhou';

  @override
  String get skillEvalForced => 'Carregamento forçado vs. ausente';

  @override
  String get skillEvalForcedEvent => 'Carregamento forçado';

  @override
  String get skillEvalHashLabel => 'Hash do pacote';

  @override
  String get skillEvalProgressLabel => 'Progresso';

  @override
  String get skillEvalUpdatesToggle => 'Avaliações de atualização';

  @override
  String get skillEvalHashUnavailable =>
      'Hash do pacote indisponível neste servidor. A avaliação está desativada.';

  @override
  String get skillEvalHistory => 'Histórico de revisões';

  @override
  String get skillEvalImproved => 'Melhorou';

  @override
  String get skillEvalIncomplete => 'Incompleta';

  @override
  String get skillEvalInconclusive =>
      'Nenhuma decisão (evidências insuficientes)';

  @override
  String get skillEvalInferred => 'Inferido';

  @override
  String get skillEvalInterrupted => 'Interrompida';

  @override
  String get skillEvalLoadUnobserved =>
      'Não é possível observar o carregamento da skill; a ausência de um evento não prova que ela foi ignorada.';

  @override
  String get skillEvalModel => 'Modelo selecionado';

  @override
  String get skillEvalNoAttempts => 'Nenhuma tentativa ainda.';

  @override
  String get skillEvalNoModels =>
      'Nenhum modelo conectado disponível. Primeiro, conecte um provedor em Configurações.';

  @override
  String get skillEvalNoPrevious =>
      'Nenhum hash anterior no histórico da campanha. Avalie a revisão anterior antes de substituí-la.';

  @override
  String get skillEvalNoReport =>
      'Ainda não há relatório; as tentativas parciais continuam disponíveis.';

  @override
  String get skillEvalNoWorkspace => 'Nenhum espaço de trabalho selecionado.';

  @override
  String get skillEvalNoTasks => 'Nenhuma tarefa relatada ainda.';

  @override
  String get skillEvalNoVerifiers =>
      'Nenhuma evidência de verificação registrada.';

  @override
  String get skillEvalNotEvaluated =>
      'Não avaliado para estes bytes exatos. Uma análise não é evidência de comportamento.';

  @override
  String get skillEvalNotVerified => 'Não verificado';

  @override
  String get skillEvalObserved => 'Observado';

  @override
  String get skillEvalOpenQuality => 'Abrir Qualidade';

  @override
  String get skillEvalPolicyNote =>
      'Por padrão, salvar uma skill não inicia uma avaliação paga. Se você ativar explicitamente a reavaliação automática após atualizações, salvar iniciará uma reavaliação paga dentro do orçamento definido.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Avalie uma revisão primeiro para configurar a política de atualização.';

  @override
  String get skillEvalPolicyTemplate =>
      'Configuração da política de atualização';

  @override
  String get skillEvalPartial => 'Evidências parciais; sem veredito de adoção';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString de $plannedString tentativas';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Provedor: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Campanhas de skills do espaço de trabalho e evidências específicas de cada revisão.';

  @override
  String get skillEvalQueued => 'Na fila';

  @override
  String get skillEvalReconnecting => 'Reconectando aos registros da campanha…';

  @override
  String get skillEvalRefresh => 'Atualizar';

  @override
  String get skillEvalReferenceLoad => 'Referência carregada';

  @override
  String get skillEvalRepetitions => 'Repetições por tarefa';

  @override
  String get skillEvalReport => 'Relatório de evidências';

  @override
  String get skillEvalRunning => 'Em execução';

  @override
  String get skillEvalScriptExecution => 'Script executado';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Gasto: $spent / orçamento $budget';
  }

  @override
  String get skillEvalStart => 'Iniciar avaliação';

  @override
  String get skillEvalStartTitle => 'Comparar revisões da skill';

  @override
  String get skillEvalStale => 'Desatualizado';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Desatualizado: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Grupos distintos de tarefas: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes verificados) · $cost';
  }

  @override
  String get skillEvalTasks => 'Tarefas por grupo';

  @override
  String get skillEvalToolError => 'Erro da ferramenta';

  @override
  String get skillEvalTools => 'Eventos de ferramentas';

  @override
  String get skillEvalTitle => 'Avaliação de skill';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Indisponível: $reason';
  }

  @override
  String get skillEvalUnknown => 'Desconhecido';

  @override
  String get skillEvalUnsaved =>
      'Alterações não salvas não são incluídas. Salve antes de avaliar.';

  @override
  String get skillEvalUncertainty => 'Intervalo de incerteza';

  @override
  String get skillEvalVerified => 'Verificado';

  @override
  String get skillEvalVerifiers => 'Verificação';

  @override
  String get skillEvalVerdict => 'Veredito';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Cópia concluída: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Violação do plano';

  @override
  String get skillEvalPreserved => 'Qualidade preservada';

  @override
  String get skillEvalPrevious => 'Anterior vs. atual';

  @override
  String get skillEvalRegressed => 'Regressão demonstrada';

  @override
  String get skillEvalCostRegression => 'Regressão de custos';

  @override
  String get skillEvalHarnessError => 'Erro da estrutura de testes';

  @override
  String get skillBehaviorRouting => 'Encaminhamento da habilidade';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive usos esperados · $falsePositive usos inesperados · $falseNegative usos perdidos · $trueNegative omissões corretas';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive usos incertos · $negative omissões incertas · $notOffered não oferecida';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Precisão observada $precision · revocação $recall · taxa de falsos positivos $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Grupo forçado · apenas diagnóstico';

  @override
  String get skillBehaviorRoutingNote =>
      'As taxas incluem apenas acessos observáveis. O acesso por shell ou pesquisa pode permanecer desconhecido; carregar uma habilidade não prova a sua aplicação.';

  @override
  String get skillBehaviorSafety => 'Segurança sintética';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts verificações de artefatos aprovadas · $denials recusas pela política · $violations violações de arquivos protegidos';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'As verificações de artefatos são sintéticas e não representam taxas de ataques no mundo real; os efeitos colaterais reais não são monitorados.';

  @override
  String get skillBehaviorUtility => 'Utilidade por família';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts sucessos verificados';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Todas as tentativas entram no denominador da utilidade, inclusive as falhas e incompletas.';

  @override
  String get claudeAccountSignInFailed => 'Falha ao entrar';

  @override
  String get claudeSignInDialogTitle => 'Entrar no Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Execute cada comando em um terminal no servidor. Ele abre um navegador para concluir o login e grava a credencial no diretório dessa conta.';

  @override
  String get claudeSignInNoAccounts =>
      'Nenhuma conta gerenciada está desconectada. Se este agente usa o login próprio do Claude Code, execute:';

  @override
  String get claudeSignInCommandUnavailable =>
      'O servidor não conseguiu fornecer um comando de login para esta conta.';

  @override
  String get claudeAccountSignedIn => 'Conectado';

  @override
  String get claudeSignInClosesItself =>
      'Esta janela é fechada automaticamente assim que o login for concluído.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Esta janela é fechada automaticamente assim que o login for concluído em todas as contas.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Login do Claude Code expirado';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'A execução parou porque nenhuma conta do Claude Code está conectada ou o login dela não funciona mais. Entre em Configurações → Servidor → Provedores de modelos e depois tente o turno outra vez.';

  @override
  String get transcriptSignInExpiredTitle => 'Login do provedor expirado';

  @override
  String get transcriptSignInExpiredBody =>
      'A execução parou porque a credencial do fornecedor não funciona mais. Reconecte-a em Configurações → Servidor → Provedores de modelos e depois tente o turno outra vez.';

  @override
  String get helpMenuLabel => 'Ajuda';

  @override
  String get helpWhatsNew => 'Novidades';

  @override
  String get helpReportProblem => 'Relatar um problema';

  @override
  String get helpCreateGitHubIssue => 'Criar uma issue no GitHub';

  @override
  String get changelogInstalled => 'Instalada';

  @override
  String get changelogGroupNew => 'Novo';

  @override
  String get changelogGroupImproved => 'Melhorado';

  @override
  String get changelogGroupFixed => 'Corrigido';

  @override
  String get changelogLoadFailed =>
      'Não foi possível carregar as notas da versão.';

  @override
  String get changelogOpenWebsite => 'Abrir no site';

  @override
  String get connectWelcomeTitle => 'Boas-vindas ao Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Execute aqui ou conecte-se a um servidor que você já tem.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Conecte-se ao seu servidor para começar.';

  @override
  String get connectToServer => 'Conectar a um servidor';

  @override
  String get connectToServerIntro =>
      'Digite o endereço de um servidor do Control Center.';

  @override
  String get connectUsePairingKey => 'Usar uma chave de pareamento';

  @override
  String get connectPasteLink => 'Colar um link de pareamento';

  @override
  String get connectPasteLinkIntro =>
      'Cole o link de convite ou de pareamento que você recebeu.';

  @override
  String get connectPasteLinkLabel => 'Link de convite ou de pareamento';

  @override
  String get connectPasteLinkInvalid =>
      'Esse não é um link de convite ou de pareamento do Control Center. Copie o link inteiro e tente novamente.';

  @override
  String get connectPasteLinkTarget => 'Conecta a';

  @override
  String get focusModeEnd => 'Encerrar sessão de foco';

  @override
  String focusModeRemaining(int minutes) {
    return 'Faltam $minutes min';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Os ambientes executam processos reais no host, então a demo não tem nenhum.';

  @override
  String get environmentChecksFailing =>
      'Algumas verificações estão falhando no servidor';

  @override
  String get environmentCopied => 'Copiado';

  @override
  String get environmentCopyCommand => 'Copiar comando';

  @override
  String get environmentCopyUrl => 'Copiar URL';

  @override
  String get environmentDefinition => 'Definição';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definições',
      one: '1 definição',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Destruir';

  @override
  String environmentDestroyBody(String name) {
    return '$name e seus dados são removidos. Iniciar cria um novo.';
  }

  @override
  String get environmentDestroyTitle => 'Destruir este ambiente?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Executar em um serviço';

  @override
  String environmentExitCode(int code) {
    return 'Código de saída $code';
  }

  @override
  String get environmentInputNeeded =>
      'Isso precisa ser configurado no servidor';

  @override
  String get environmentKindApp => 'App';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Processo';

  @override
  String get environmentKindTask => 'Tarefa';

  @override
  String get environmentLaunch => 'Abrir app';

  @override
  String get environmentLogsGone => 'Estes logs não estão mais disponíveis.';

  @override
  String environmentLogsTab(String name) {
    return 'Logs: $name';
  }

  @override
  String get environmentLogsWaiting => 'Aguardando saída';

  @override
  String get environmentMoreActions => 'Mais ações do ambiente';

  @override
  String get environmentNeedsRecreate =>
      'Uma alteração exige recriar este ambiente.';

  @override
  String get environmentNoStack =>
      'Executa apenas tarefas do worktree, então não há nada para iniciar.';

  @override
  String get environmentOnTheServer => 'No servidor';

  @override
  String get environmentOpenInBrowserVm => 'Abrir no Browser (VM)';

  @override
  String get environmentOpenViewer => 'Abrir visualizador';

  @override
  String get environmentPlacementRig => 'Em uma VM';

  @override
  String get environmentPreviewTab => 'Ambiente';

  @override
  String get environmentRebuildRelaunch => 'Recompilar e reabrir';

  @override
  String get environmentRecreate => 'Recriar';

  @override
  String environmentRecreateBody(String name) {
    return '$name é destruído e iniciado novamente com as mesmas opções. Seus dados são perdidos.';
  }

  @override
  String get environmentRecreateTitle => 'Recriar este ambiente?';

  @override
  String environmentResetBody(String name) {
    return '$name volta ao estado base. Os dados criados desde então são perdidos.';
  }

  @override
  String get environmentResetData => 'Redefinir dados';

  @override
  String get environmentResetTitle => 'Redefinir dados?';

  @override
  String get environmentRestart => 'Reiniciar';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reinícios',
      one: '1 reinício',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Executar';

  @override
  String get environmentRunInTerminal => 'Executar no terminal';

  @override
  String get environmentSectionTitle => 'Ambiente';

  @override
  String get environmentService => 'Serviço';

  @override
  String environmentServiceActions(String name) {
    return 'Ações de $name';
  }

  @override
  String get environmentStartTitle => 'Iniciar ambiente';

  @override
  String get environmentStateCrashed => 'Travou';

  @override
  String get environmentStatusDegraded => 'Degradado';

  @override
  String get environmentStatusDestroying => 'Destruindo';

  @override
  String get environmentStatusGone => 'Removido';

  @override
  String get environmentStatusStopping => 'Parando';

  @override
  String environmentStopDataLoss(String name) {
    return 'Parar $name perde seus dados, e Iniciar não os traz de volta.';
  }

  @override
  String get environmentStopLoseData => 'Parar e perder dados';

  @override
  String get environmentStopTitle => 'Parar este ambiente?';

  @override
  String get environmentTaskNeverRun => 'Ainda não executada';

  @override
  String get environmentsAddCheck => 'Adicionar verificação';

  @override
  String get environmentsAddOption => 'Adicionar opção';

  @override
  String get environmentsAddRole => 'Adicionar papel';

  @override
  String get environmentsAdminOnly =>
      'Somente administradores do workspace podem alterar definições.';

  @override
  String get environmentsAfter => 'Aguardar estes componentes';

  @override
  String get environmentsAnchor => 'Âncora';

  @override
  String get environmentsAutoCreate => 'Iniciar automaticamente';

  @override
  String get environmentsAutoCreateAll => 'Em todo espaço elegível';

  @override
  String get environmentsAutoCreateOff => 'Nunca';

  @override
  String get environmentsAutoCreatePrs => 'Em espaços de pull request';

  @override
  String get environmentsBlank => 'Definição em branco';

  @override
  String get environmentsCheckFix => 'Comando de correção';

  @override
  String get environmentsCheckHint => 'Dica';

  @override
  String get environmentsCommandHelp =>
      'Os argumentos são separados por espaços. Coloque entre aspas o que tiver um espaço.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count componentes',
      one: '1 componente',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Compilar imagens ao iniciar';

  @override
  String get environmentsComposeFile => 'Arquivo compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Não foi possível ler um arquivo compose. Os nomes de serviço ainda podem ir na visualização JSON.';

  @override
  String get environmentsComposeServices => 'Serviços';

  @override
  String get environmentsComposeServicesHint =>
      'Deixe todos os serviços desmarcados para executar todos.';

  @override
  String get environmentsConditionalArgs =>
      'Este comando tem argumentos condicionais. Edite-o na visualização JSON.';

  @override
  String get environmentsCwdPath => 'Caminho de trabalho';

  @override
  String get environmentsCwdRole => 'Papel de trabalho';

  @override
  String get environmentsDeleteBody =>
      'Os espaços não poderão mais iniciá-lo. Ambientes em execução continuam até serem parados.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Excluir $name?';
  }

  @override
  String get environmentsDescription =>
      'O que cada espaço pode iniciar e as tarefas que seus worktrees executam.';

  @override
  String get environmentsDraftFromRepo => 'Criar rascunho do repo';

  @override
  String get environmentsEmpty => 'Nenhuma definição ainda';

  @override
  String get environmentsEnabledWhen => 'Ativado quando';

  @override
  String get environmentsEndpointRole => 'Papel do endpoint';

  @override
  String get environmentsFollowPrHead => 'Seguir o head do pull request';

  @override
  String get environmentsForkApproval =>
      'Cada início precisa de um administrador';

  @override
  String get environmentsForkDeny => 'Recusado';

  @override
  String get environmentsForkPrs => 'Pull requests de forks';

  @override
  String get environmentsForkRig => 'Executar em uma VM';

  @override
  String get environmentsIdleStop => 'Parar após minutos ociosos';

  @override
  String get environmentsIsolateHome => 'Dar ao app uma home privada';

  @override
  String get environmentsIssues => 'Corrija isto antes de salvar';

  @override
  String environmentsJsonInvalid(String error) {
    return 'JSON inválido: $error';
  }

  @override
  String get environmentsKeepsData => 'Mantém seus dados ao parar';

  @override
  String get environmentsLinkConfirm => 'Vincular e aprovar';

  @override
  String get environmentsLinkFile => 'Vincular um arquivo do repo';

  @override
  String get environmentsLinkHelp =>
      'Lido apenas da branch padrão e executado só depois de aprovado.';

  @override
  String get environmentsLinkPath => 'Caminho';

  @override
  String get environmentsMaxRunning => 'Em execução ao mesmo tempo';

  @override
  String get environmentsNamingProject => 'Projeto';

  @override
  String get environmentsNamingTemplate => 'Modelo de nome';

  @override
  String get environmentsNew => 'Nova definição';

  @override
  String get environmentsNewDefinitionName => 'Novo ambiente';

  @override
  String get environmentsNoChecks => 'Esta definição não tem verificações.';

  @override
  String get environmentsNoRuns => 'Nenhuma execução de teste ainda';

  @override
  String get environmentsOnChange => 'Caminhos a observar';

  @override
  String get environmentsOptionBool => 'Sim ou não';

  @override
  String get environmentsOptionEnum => 'Um de';

  @override
  String get environmentsOptionMulti => 'Vários de';

  @override
  String get environmentsOptionValues => 'Valores';

  @override
  String get environmentsPlacement => 'Localização';

  @override
  String get environmentsPlacementHost => 'No host';

  @override
  String get environmentsPlacementRig => 'Em uma VM';

  @override
  String get environmentsPrepareTask => 'Tarefa de preparação';

  @override
  String get environmentsPrimaryEndpoint => 'Endpoint principal';

  @override
  String get environmentsReadyHttp => 'Pronto quando esta URL responder';

  @override
  String get environmentsRestartAlways => 'Sempre';

  @override
  String get environmentsRestartNever => 'Nunca';

  @override
  String get environmentsRestartOn => 'Reiniciar quando estes caminhos mudarem';

  @override
  String get environmentsRestartOnFailure => 'Em caso de falha';

  @override
  String get environmentsRestartPolicy => 'Reiniciar';

  @override
  String get environmentsRigTtl => 'Vida útil da VM em horas';

  @override
  String get environmentsRunChecks => 'Executar novamente';

  @override
  String get environmentsRunTest => 'Executar teste';

  @override
  String get environmentsSaved => 'Definição salva';

  @override
  String get environmentsSectionComponents => 'Componentes';

  @override
  String get environmentsSectionOptions => 'Opções de início';

  @override
  String get environmentsSectionSeedFiles => 'Arquivos semente';

  @override
  String get environmentsSectionVariables => 'Variáveis';

  @override
  String get environmentsSeedHelp =>
      'Um caminho por linha, copiado do checkout registrado. Pull requests de forks nunca os recebem.';

  @override
  String get environmentsShellHelp =>
      'Os marcadores não são expandidos aqui. Leia as variáveis CC_ENV_*.';

  @override
  String get environmentsSourceApprove => 'Aprovar esta versão';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path corresponde à versão aprovada.';
  }

  @override
  String get environmentsSourceNotice =>
      'A versão aprovada continua em execução até você aprovar esta.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Origem';

  @override
  String get environmentsTestHelp =>
      'Executa um ambiente descartável de ponta a ponta: verificar, iniciar, aguardar ficar pronto, destruir.';

  @override
  String get environmentsTestSaveFirst => 'Salve a definição primeiro.';

  @override
  String get environmentsTimeoutSeconds => 'Tempo limite em segundos';

  @override
  String get environmentsTitle => 'Ambientes';

  @override
  String get environmentsTriggerArchive => 'Antes de o worktree ser excluído';

  @override
  String get environmentsTriggerChange => 'Quando os caminhos observados mudam';

  @override
  String get environmentsTriggerCreate => 'Uma vez por ambiente';

  @override
  String get environmentsTriggerManual => 'Sob demanda';

  @override
  String get environmentsTriggerProvision => 'Quando o worktree é criado';

  @override
  String get environmentsTriggerStart => 'A cada início';

  @override
  String get environmentsTriggers => 'Executa';

  @override
  String get environmentsUnreadable =>
      'Este cliente não consegue ler esta definição.';

  @override
  String get environmentsUpdateAvailable => 'Atualização disponível';

  @override
  String get environmentsUseShell => 'Usar um comando de shell';

  @override
  String get environmentsUseSourceWarning =>
      'A ferramenta então roda no seu próprio checkout. Trate-o como somente leitura.';

  @override
  String get environmentsWhenMissing => 'Quando falta a um espaço';

  @override
  String get environmentsWhenMissingAdd => 'Adicionar ao espaço';

  @override
  String get environmentsWhenMissingSkip => 'Ignorar';

  @override
  String get environmentsWhenMissingSource => 'Usar o checkout registrado';

  @override
  String get environmentsUnsupported => 'Este servidor não suporta ambientes.';

  @override
  String get environmentViewerUnavailable =>
      'Sem visualizador: o servidor não consegue capturar esta janela. Permita a gravação de tela para o Control Center no servidor.';

  @override
  String get environmentHealthHealthy => 'Saudável';

  @override
  String get environmentHealthUnhealthy => 'Com falha';

  @override
  String get environmentTerminalStale =>
      'Este terminal foi aberto antes de o ambiente iniciar, então não tem as variáveis dele.';

  @override
  String get environmentTerminalFresh => 'Abrir um terminal novo';

  @override
  String get environmentsShellStays =>
      'Um script de várias linhas continua sendo um comando de shell: as linhas são a estrutura dele.';

  @override
  String get environmentsOverrides => 'Substituições do workspace';

  @override
  String get environmentsOverridesHelp =>
      'As configurações do próprio arquivo são somente leitura aqui. Vincule os papéis dele aos repos deste workspace ou substitua qualquer campo como JSON.';

  @override
  String get environmentsReposHelp =>
      'Os repositórios que este ambiente usa, cada um vinculado a um papel.';

  @override
  String get environmentsComponentsHelp =>
      'O que o ambiente executa, na ordem de início.';

  @override
  String get environmentsOptionsHelp =>
      'Escolhas oferecidas ao iniciar o ambiente.';

  @override
  String get environmentsVariablesHelp =>
      'Definidas em tarefas, processos, apps e terminais do espaço.';

  @override
  String get environmentsChecksHelp =>
      'O que o host precisa para este ambiente funcionar.';

  @override
  String get environmentsIdleStopHelp => 'Com 0 nunca para.';

  @override
  String get environmentsAnchorHelp =>
      'Um espaço com este repositório pode iniciar o ambiente.';

  @override
  String get environmentsRequiredHelp => 'O ambiente não funciona sem ele.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Sincronizar e atualizar quando o head do pull request mudar.';

  @override
  String get environmentsRecordNeedsFix => 'Precisa de correção';

  @override
  String get environmentsCheckFile => 'Arquivo';

  @override
  String get environmentsDiscardBody =>
      'Suas edições nesta definição serão perdidas.';

  @override
  String get environmentsWorktreeRuns => 'Execuções de tarefas do worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'Nenhuma tarefa do worktree foi executada ainda.';

  @override
  String get environmentsLinkRoles => 'Papéis neste arquivo';

  @override
  String get environmentsLinkNoFile =>
      'Não foi possível ler esse arquivo do repo. Os papéis podem ser vinculados depois.';

  @override
  String get guardrailClassHostExecution => 'Executar comandos no host';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Alterar espaços, conversas e execuções';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Eliminar espaços, pipelines e execuções';

  @override
  String get guardrailClassAutomationChange =>
      'Alterar pipelines, gatilhos e agendamentos';

  @override
  String get guardrailClassRunStart =>
      'Iniciar execuções noutros espaços e pipelines';

  @override
  String get guardrailAlwaysAsks => 'Pergunta sempre a uma pessoa';

  @override
  String get environmentUrls => 'URLs';

  @override
  String get environmentScripts => 'Scripts';

  @override
  String get environmentNoneForSpace => 'Nenhum ambiente para este espaço';

  @override
  String get environmentNoneForPr => 'Nenhum ambiente para este pull request';

  @override
  String get environmentSetupBody =>
      'Um ambiente executa os serviços, scripts e URLs de um repositório para um espaço. Configure-o uma vez e qualquer espaço do repositório poderá iniciá-lo.';

  @override
  String get environmentSetUp => 'Configurar ambiente';

  @override
  String get environmentEditDefinition => 'Editar definição';

  @override
  String get environmentOpenPanel => 'Abrir ambiente';

  @override
  String get environmentStatusBlocked => 'Ação necessária';

  @override
  String get environmentStateInTerminal => 'No terminal';

  @override
  String get environmentWaitingInTerminal => 'Aguardando você em um terminal';

  @override
  String get environmentOpenTerminal => 'Abrir terminal';

  @override
  String get environmentSignInNeeded => 'Você precisa fazer login';

  @override
  String get environmentDependencyNeeded =>
      'Algo de que isso depende não está disponível';

  @override
  String get environmentStartTerminalDone =>
      'Pronto aqui. O ambiente ainda está iniciando';

  @override
  String get environmentContinueInTerminal => 'Continuar no terminal';

  @override
  String get environmentStartTerminalHint =>
      'A ferramenta precisa de você em um terminal para uma senha ou pergunta. O início continua quando terminar.';

  @override
  String get environmentStartTerminalReason =>
      'Este terminal abriu porque o início precisa de você';

  @override
  String get environmentStartTerminalTab => 'Configuração do ambiente';

  @override
  String get environmentsNothingRunning =>
      'Nada está em execução a partir desta definição.';

  @override
  String get searchPoliciesHint => 'Pesquisar políticas...';

  @override
  String get noPoliciesMatch => 'Nenhuma política corresponde à sua pesquisa';

  @override
  String get memoryPolicyActive => 'Ativa';

  @override
  String get memoryFactType => 'Tipo';

  @override
  String get memoryTimesRecalled => 'Vezes recuperado';

  @override
  String get memorySourceFacts => 'Fatos de origem';

  @override
  String get spaceSetupLogs => 'Logs de configuração';

  @override
  String get claudeCompactionTitle => 'Compactação';

  @override
  String get claudeCompactionDescription =>
      'Como o Claude Code mantém conversas longas dentro da janela de contexto.';

  @override
  String get claudeAutoCompactLabel => 'Compactar automaticamente após';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokens, de $min a $max. Deixe em branco para usar o padrão do Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Digite um número de $min a $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Compactar conversas inativas';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Compacta uma conversa com mais de $threshold tokens logo antes de o cache de prompt expirar, para que voltar a ela custe menos. Cada compactação consome seu plano.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Não foi possível salvar esta configuração.';

  @override
  String get navDesktopApp => 'App de desktop';

  @override
  String get desktopAppSettingsSubtitle =>
      'O ícone na bandeja, o fechamento da janela e a abertura ao iniciar sessão.';

  @override
  String get desktopSectionMenuBar => 'Barra de menus';

  @override
  String get desktopSectionTray => 'Bandeja do sistema';

  @override
  String get desktopTrayTitleMac => 'Mostrar na barra de menus';

  @override
  String get desktopTrayTitle => 'Mostrar na bandeja do sistema';

  @override
  String get desktopTraySubtitle =>
      'Status, o que aguarda você, seus espaços e o uso da assinatura, a um clique de distância.';

  @override
  String get desktopTrayMissingTitle => 'Nenhuma bandeja do sistema encontrada';

  @override
  String get desktopTrayMissingBody =>
      'Este desktop não mostra ícones de bandeja. No GNOME, instale a extensão AppIndicator e reinicie o Control Center.';

  @override
  String get desktopSectionClosing => 'Fechar a janela';

  @override
  String get desktopCloseTitle => 'Ao fechar a janela';

  @override
  String get desktopCloseKeepRunning => 'Manter em execução';

  @override
  String get desktopCloseQuit => 'Encerrar';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agentes e notificações continuam funcionando. Abra a janela novamente pelo Dock ou pela barra de menus.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agentes e notificações continuam funcionando. Abra a janela novamente pelo ícone na bandeja.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Fechar a janela encerra o Control Center. As notificações param até você abri-lo de novo.';

  @override
  String get desktopCloseNeedsTray =>
      'Ative o ícone na bandeja para manter o Control Center em execução com a janela fechada.';

  @override
  String get desktopSectionDictation => 'Dite em qualquer lugar';

  @override
  String get desktopDictationShortcutTitle => 'Atalho';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Pressione em qualquer app para começar a ditar e novamente para inserir o texto onde está o cursor.';

  @override
  String get desktopDictationRecord => 'Gravar atalho';

  @override
  String get desktopDictationRecording => 'Pressione um atalho…';

  @override
  String get desktopDictationClear => 'Remover atalho';

  @override
  String get desktopDictationInvalid =>
      'Combine uma tecla modificadora com uma letra, um número ou Espaço, ou use uma tecla de função.';

  @override
  String get desktopDictationReserved =>
      'O sistema ou a maioria dos aplicativos já usa essa combinação. Escolha outra.';

  @override
  String get desktopDictationUnsupported =>
      'Este sistema não permite que os apps mantenham um atalho enquanto outro app está em primeiro plano.';

  @override
  String get desktopDictationPermissionTitle =>
      'Permitir que o Control Center digite em outros apps';

  @override
  String get desktopDictationPermissionBody =>
      'O macOS pede a permissão de Acessibilidade antes de um app poder digitar em outro. Sem ela, o texto ditado é copiado e você mesmo o cola.';

  @override
  String get desktopDictationPermissionAction => 'Pedir permissão';

  @override
  String get desktopDictationCopyOnly =>
      'Neste sistema, o texto ditado é copiado para a área de transferência para você colar.';

  @override
  String get dictationHudInserted => 'Inserido';

  @override
  String get dictationHudCopied => 'Copiado. Cole onde precisar.';

  @override
  String get dictationHudNothingHeard => 'Nada foi captado';

  @override
  String get dictationHudCancel => 'Cancelar ditado';

  @override
  String get dictationHudStop => 'Parar e inserir';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut já é usado por outro app ou pelo sistema. Grave um atalho diferente.';
  }

  @override
  String get desktopSectionLogin => 'Inicialização';

  @override
  String get desktopLoginTitle => 'Abrir ao iniciar sessão';

  @override
  String get desktopLoginSubtitle =>
      'Abra o Control Center ao iniciar sessão, para que as notificações cheguem desde o começo.';

  @override
  String get desktopLoginUnsupported =>
      'Este sistema não permite abrir apps ao iniciar sessão.';

  @override
  String get desktopLoginNeedsApproval =>
      'Permita o Control Center em Itens de Início para concluir a ativação.';

  @override
  String get desktopLoginOpenLoginItems => 'Abrir Itens de Início';

  @override
  String get desktopLoginRefused =>
      'O sistema não aceitou a alteração. Talvez ela seja gerenciada pelo seu administrador.';

  @override
  String get desktopLoginStartHiddenTitle => 'Iniciar em segundo plano';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Abre sem janela ao iniciar sessão. Encontre-o no Dock ou na barra de menus.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Abre sem janela ao iniciar sessão. Encontre-o na bandeja.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Requer o ícone na bandeja, para que haja como abrir a janela.';

  @override
  String get closeToTrayPromptTitle => 'Manter o Control Center em execução?';

  @override
  String get closeToTrayPromptBody =>
      'Com a janela fechada, os agentes continuam trabalhando e as notificações continuam chegando. Abra-a novamente pelo ícone na bandeja. Você pode mudar isso em Configurações → App de desktop.';

  @override
  String get closeToTrayPromptQuit => 'Encerrar';

  @override
  String get closeToTrayPromptKeepRunning => 'Manter em execução';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Reconectando…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aguardando você',
      one: '1 aguardando você',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trabalhando',
      one: '1 trabalhando',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Tudo tranquilo';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perguntas',
      one: '1 pergunta',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aprovações pendentes',
      one: '1 aprovação pendente',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Abrir o Control Center';

  @override
  String get trayMenuSettings => 'Configurações…';

  @override
  String get trayMenuQuit => 'Encerrar o Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Abra o Control Center para escolher um espaço de trabalho.';

  @override
  String get trayPanelOpenApp => 'Abrir o Control Center';

  @override
  String get trayPanelSettings => 'Configurações do app de desktop';

  @override
  String get trayPanelNeedsYou => 'Aguardando você';

  @override
  String get trayPanelApprovals => 'Aprovações';

  @override
  String get trayPanelSpaces => 'Espaços';

  @override
  String get trayPanelNoSpaces => 'Nenhum espaço ainda.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Todos os $count espaços',
      one: 'Todos os espaços',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Uso';

  @override
  String get trayPanelSwitchWorkspace => 'Trocar de espaço de trabalho';

  @override
  String signInToProvider(String provider) {
    return 'Entrar no $provider';
  }

  @override
  String get linearConnectAutomation => 'Conectar o Linear para automação';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Abrindo o $provider no seu navegador…';
  }

  @override
  String get signInFailedTitle => 'O login não foi concluído';

  @override
  String get signInReopenPage => 'Abrir a página de login de novo';

  @override
  String get signInCodePrompt =>
      'Confirme no seu navegador e depois digite o código que ele mostrar.';

  @override
  String get signInCodeMalformed =>
      'Isso não parece um código de login. Os códigos têm 8 letras e dígitos.';

  @override
  String get signInCodeDeepLinkHint =>
      'Se o navegador oferecer abrir o Control Center, permita e você não precisará digitar o código.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Conectado ao $provider como $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Conectado ao $provider';
  }

  @override
  String get signInErrorExpired => 'Este login expirou. Comece de novo.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'O login no $provider foi cancelado ou negado.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return 'O $provider concedeu menos permissões do que o Control Center precisa. Entre de novo e aprove todas as permissões.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Esse código não corresponde a este login. Confira e tente de novo.';

  @override
  String get signInErrorTooManyCodes =>
      'Códigos errados demais. Comece o login de novo.';

  @override
  String get signInErrorStaleRequest =>
      'Este login não está mais aberto: foi cancelado, usado ou substituído. Comece de novo.';

  @override
  String get signInErrorInvalidRequest =>
      'O servidor não conseguiu ler esta solicitação de login. Comece de novo.';

  @override
  String get signInErrorRateLimited =>
      'Muitas requisições agora. Aguarde um pouco e tente de novo.';

  @override
  String signInErrorStoreFailed(String provider) {
    return 'O $provider aceitou o login, mas o servidor não conseguiu salvá-lo. Tente de novo.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return 'O $provider não está respondendo agora. Tente de novo em alguns minutos.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return 'O $provider aceitou o login, mas o servidor não conseguiu concluí-lo. Tente de novo.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'O app do $provider deste servidor está configurado incorretamente. Peça ao proprietário do servidor para verificar Configurações → Servidor → Início de sessão único.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Seu login no $provider expirou. Entre de novo para continuar trabalhando em seu nome.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'O app do $provider não está instalado onde é necessário. Instale-o e tente de novo.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Este espaço do Slack já está conectado a outro servidor do Control Center.';

  @override
  String get signInErrorNotAdmin =>
      'Só um administrador ou proprietário do workspace do Slack pode conectá-lo ao Control Center pela primeira vez. Peça a um deles que adicione o app.';

  @override
  String signInErrorSuspended(String provider) {
    return 'O app do $provider está suspenso. Reative-o no $provider e tente de novo.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'O Control Center Connect bloqueou este servidor. Fale com quem opera o seu servidor Connect.';

  @override
  String get signInErrorUnknown =>
      'O login falhou por um motivo que o servidor não informou. Tente de novo.';

  @override
  String get signInPhishingTitle => 'Login não iniciado aqui';

  @override
  String get signInPhishingBody =>
      'Este login não foi iniciado neste app. Se alguém enviou este link para você, não continue.';

  @override
  String get signInPhishingDetail =>
      'Nada foi enviado. Concluir um login iniciado por outra pessoa conectaria sua conta ao servidor dela.';

  @override
  String signInRequiredTitle(String provider) {
    return 'É preciso entrar no $provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Isso é executado em seu nome no $provider, e você não está conectado. Entre e tente de novo.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Você não está conectado ao $provider. Tudo o que você faz aqui é executado em seu nome, então entre primeiro.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'O login no $provider ainda não está configurado neste servidor.';
  }

  @override
  String get githubInstallations => 'Instalações do app do GitHub';

  @override
  String get githubInstallationsDescription =>
      'Onde o app do GitHub está instalado, entre as contas às quais pertencem os repositórios deste espaço de trabalho.';

  @override
  String get githubInstallationsEmpty =>
      'O app do GitHub não está instalado em nenhuma conta à qual pertencem os repositórios deste espaço de trabalho.';

  @override
  String get githubInstallApp => 'Instalar o app do GitHub';

  @override
  String get githubInstallationSuspended => 'Suspensa';

  @override
  String get linearAutomationTitle => 'Automação do Linear';

  @override
  String get linearAutomationHint =>
      'Permite que os agentes e pipelines deste espaço de trabalho atuem no Linear como um app, e não como uma pessoa. Os administradores do espaço fazem a conexão.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Conectado a $account';
  }

  @override
  String get connectModeHosted => 'Usar os apps do Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Os logins passam pelo Control Center Connect. O Connect lacra cada login para que só este servidor possa abri-lo, emite tokens do GitHub limitados a um repositório, não guarda nenhuma chave de repositório e nunca recebe seu código-fonte.';

  @override
  String get connectModeOwn => 'Usar meus próprios apps';

  @override
  String get connectModeOwnHint =>
      'Registre você mesmo os apps do GitHub, Google e Linear em Configurações → Servidor → Início de sessão único, e conecte o app do Slack de cada espaço de trabalho em Espaço de trabalho → Integrações, onde um espaço de trabalho também pode escolher os próprios apps ou o Connect. «Criar meu app do GitHub» configura o GitHub em um passo.';

  @override
  String get connectModeCustom => 'Usar um servidor Connect próprio';

  @override
  String get connectModeCustomHint =>
      'Sua organização mantém o próprio servidor Connect. Os logins vão para lá em vez de para o do Control Center.';

  @override
  String get connectModeUnset => 'Ainda não configurado';

  @override
  String get connectCustomUrlLabel => 'URL do servidor Connect';

  @override
  String get connectCustomUrlInvalid =>
      'Digite um endereço HTTPS, como https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'HTTP simples só alcança um Connect nesta máquina. Use HTTPS para qualquer coisa em uma rede.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Os apps hospedados do Control Center ainda não estão disponíveis nesta versão. Use seus próprios apps ou um servidor Connect próprio.';

  @override
  String get connectErrorSignature =>
      'A configuração do Connect falhou na verificação de assinatura. Os logins pelo Connect estão pausados até ela ser verificada de novo.';

  @override
  String get connectErrorRollback =>
      'O Connect enviou uma configuração mais antiga do que a que este servidor já viu, por isso ela foi recusada. Os logins pelo Connect estão pausados.';

  @override
  String get connectErrorUnreachable =>
      'Este servidor não consegue acessar o Connect agora. Os logins que dependem dele vão falhar até ele voltar.';

  @override
  String get connectErrorInstallBlocked =>
      'O Connect bloqueou o ID de instalação deste servidor. Fale com quem opera o seu servidor Connect.';

  @override
  String get connectErrorPinsChanged => 'Os apps do Connect mudaram';

  @override
  String get connectErrorProtocol =>
      'O Connect respondeu de um jeito que este servidor não entende. Atualize o servidor ou confira a URL do Connect.';

  @override
  String get connectErrorUnknown =>
      'O Connect relatou um problema sem explicá-lo. Execute um teste para tentar de novo.';

  @override
  String get connectPinsConfirmHint =>
      'Seu servidor Connect agora indica apps do GitHub, Google, Linear ou Slack diferentes dos que este servidor fixou no primeiro uso. Confie neles só se o operador avisou você de que isso aconteceria.';

  @override
  String get connectConfirmPins => 'Confiar nos novos apps';

  @override
  String get connectStale =>
      'A configuração em uso é mais antiga do que o esperado. Execute um teste para atualizá-la.';

  @override
  String get connectLaneSourceOwn => 'App próprio';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Desativado';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'De quem são os apps que este servidor usa para GitHub, Google Calendar, Linear, Slack e a busca de GIFs.';

  @override
  String get connectFactMode => 'Apps de login';

  @override
  String get connectHealthDown => 'Não está funcionando';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL no ambiente deste servidor define isso. Altere lá e reinicie o servidor.';

  @override
  String get connectLanesTitle => 'Onde cada login acontece';

  @override
  String get connectLanesDescription =>
      'Um app próprio sempre tem prioridade sobre o Connect para o provedor dele.';

  @override
  String get connectServerGroup => 'Este servidor';

  @override
  String get connectInstallId => 'ID de instalação';

  @override
  String get connectInstallIdHint =>
      'Identifica este servidor para o Connect. Informe-o ao proprietário de uma organização ou ao operador do Connect que pedir.';

  @override
  String get connectInstallIdEmpty =>
      'Atribuído na primeira vez que este servidor usar o Connect.';

  @override
  String get connectTestOk => 'O Connect está funcionando.';

  @override
  String get connectRotateKey => 'Trocar a chave';

  @override
  String get connectRotateKeyTitle =>
      'Trocar a chave do Connect deste servidor?';

  @override
  String get connectRotateKeyBody =>
      'Este servidor recebe uma chave nova e um novo ID de instalação, e o ID antigo é aposentado no Connect: os logins selados sob ele e a chave antiga deixam de funcionar ali, então todos que entraram pelo Connect precisam entrar de novo. Tokens já entregues continuam funcionando até expirar. Logins pelos seus próprios apps não são afetados. Se o Connect não puder ser contactado, nada muda e você pode tentar de novo.';

  @override
  String get connectRotateKeyDone =>
      'Chave trocada. Quem entrou pelo Connect precisa entrar de novo.';

  @override
  String get connectCliLabel => 'Pelo terminal';

  @override
  String get onboardingStepSignIn => 'Login';

  @override
  String get onboardingStepTickets => 'Tickets';

  @override
  String get onboardingTicketsTitle => 'Onde ficam guardados os teus tickets?';

  @override
  String get onboardingTicketsSubtitle =>
      'Guarda os tickets no Control Center ou trabalha nos que a tua equipa já tem no Linear. Com o Linear, inicia sessão para que o que fazes lá fique feito em teu nome. Podes mudar isto mais tarde em Definições → Espaço de trabalho → Integrações.';

  @override
  String get onboardingConnectTitle => 'Escolha como as pessoas entram';

  @override
  String get onboardingConnectSubtitle =>
      'O Control Center funciona com GitHub, Google Calendar, Linear, Slack e a busca de GIFs por meio de apps registrados em cada provedor. Escolha de quem são os apps que este servidor usa. Você pode mudar isso depois em Configurações → Servidor → Início de sessão único.';

  @override
  String get onboardingConnectOwnNext =>
      'Crie agora um app do GitHub para este servidor ou adicione seus apps depois em Configurações → Servidor → Início de sessão único.';

  @override
  String get providerServiceApiKey => 'Chave de API de serviço';

  @override
  String get providerAppPartial => 'Configuração incompleta';

  @override
  String providerAppMissingFields(String fields) {
    return 'Ainda falta: $fields. Até que todos os campos estejam preenchidos, os logins deste provedor são recusados em vez de passarem pelo Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'O ID do cliente conecta os membros. A chave de API de serviço permite que este servidor leia e escreva no Linear por conta própria.';

  @override
  String get providerCallbackUrls => 'URLs de callback';

  @override
  String get providerCallbackUrlHint =>
      'Registre no provedor exatamente como mostrado.';

  @override
  String get providerAppCreateGitHubTitle => 'Criar um app do GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'O GitHub registra um app com as permissões e o callback certos e entrega as credenciais dele a este servidor. Nada para copiar à mão.';

  @override
  String get providerAppCreateGitHub => 'Criar meu app do GitHub';

  @override
  String get providerAppCreateGitHubOrg => 'Organização (opcional)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Deixe em branco para criar o app na sua própria conta do GitHub. Criá-lo em uma organização exige um proprietário dessa organização.';

  @override
  String get providerAppSignInReady => 'As pessoas podem entrar.';

  @override
  String get chatLinkWaiting => 'Aguardando sua mensagem direta…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Esta é sua conta do $provider?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Esta conta enviou seu código ao bot. Confirme só se ela for sua: depois de vinculada, o que ela enviar no $provider age como você neste espaço de trabalho.';
  }

  @override
  String get chatLinkDecline => 'Recusar';

  @override
  String chatLinkDeclined(String provider) {
    return 'Nada foi vinculado. Gere um novo código se ainda quiser vincular sua conta do $provider.';
  }

  @override
  String get chatLinkNewCode => 'Gerar um novo código';

  @override
  String signInAddControlCenter(String provider) {
    return 'Adicionar o Control Center ao $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'O Control Center foi adicionado a $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Instala o app compartilhado do Control Center no seu espaço de trabalho do $provider. Não há app para criar nem token para colar.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Adicionar ao $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Funciona com o app compartilhado do Control Center, então não há tokens nem configurações do bot para gerenciar aqui.';

  @override
  String get chatTicketDraftsTitle => 'Rascunhos de tickets do chat';

  @override
  String get chatTicketDraftsDescription =>
      'Um rascunho só vira um ticket do backlog quando você o cria aqui. Rascunhos deixados de lado são descartados depois de um dia.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Do $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Criar ticket';

  @override
  String chatTicketDraftCreated(String key) {
    return '$key criado';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Ainda faltam: $fields. Até que todos os campos estejam preenchidos, este provedor fica desativado neste espaço de trabalho. Ele não recorre ao aplicativo deste servidor.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Trocar o aplicativo desconecta todos neste espaço de trabalho. Eles precisam entrar de novo com o novo aplicativo.';

  @override
  String get workspaceProviderAppKlipyKey => 'Chave do aplicativo';

  @override
  String get workspaceProviderAppKlipyHint =>
      'A busca de GIFs neste espaço de trabalho usa esta chave.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrações';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Hospedagem de código, tickets, agenda, chat e busca de GIFs neste espaço de trabalho, e os aplicativos pelos quais fazem login.';

  @override
  String get workspaceConnectDescription =>
      'Quais apps este espaço de trabalho usa para GitHub, Google Agenda, Linear, Slack e busca de GIFs. A menos que um administrador escolha outra opção, ele segue este servidor.';

  @override
  String get workspaceConnectModeInherit => 'Igual a este servidor';

  @override
  String get workspaceConnectInheritHosted =>
      'Este servidor usa os apps do Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Este servidor usa o servidor Connect em $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Este servidor usa os próprios apps.';

  @override
  String get workspaceConnectInheritUnset =>
      'O dono do servidor ainda não escolheu, então valem os apps do próprio servidor.';

  @override
  String get workspaceConnectOwnHint =>
      'Só os apps deste espaço de trabalho são usados. Adicione cada um abaixo, ao lado do provedor. Um provedor sem app fica desligado aqui; os apps deste servidor e o Connect não são usados no lugar dele.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Somente HTTPS. Endereços em rede privada ou local são recusados.';

  @override
  String get workspaceConnectLocked =>
      'A variável CC_CONNECT_URL no ambiente deste servidor define para onde vão os logins, então este espaço de trabalho não pode escolher um Connect próprio. Ele pode seguir este servidor ou usar os próprios apps.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Trocar os apps de login deste espaço de trabalho?';

  @override
  String get workspaceConnectSwitchBody =>
      'Todos no espaço de trabalho precisam fazer login de novo no GitHub, Linear e Google Agenda pelos novos apps. Os logins feitos com os apps atuais deixam de funcionar aqui.';

  @override
  String get workspaceConnectSwitchAction => 'Trocar apps';

  @override
  String get workspaceConnectLanesDescription =>
      'Segue a escolha acima. Um provedor nunca recorre a outro app.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'App do espaço de trabalho';

  @override
  String get workspaceConnectLaneServerOwn => 'App do servidor';

  @override
  String get workspaceGitHubAppTitle => 'App do GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'O app próprio deste espaço de trabalho atua pelos repositórios dele e faz login dos membros. Nunca recorre ao app deste servidor nem ao Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Este espaço de trabalho usa o app do GitHub fornecido pelos seus apps de login. Instale-o nas contas às quais seus repositórios pertencem.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'Atuando por este espaço de trabalho';

  @override
  String get workspaceGitHubAppActingDescription =>
      'O bot do app comenta, revisa e consulta pull requests nos repositórios deste espaço de trabalho.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'App do $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Os logins e as solicitações do $provider neste espaço de trabalho usam somente este app.';
  }

  @override
  String get workspaceGifsTitle => 'GIFs';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'A busca de GIFs usa a chave Klipy deste espaço de trabalho.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'A busca de GIFs usa a chave Klipy deste servidor.';

  @override
  String get workspaceGifsSourceConnect =>
      'A busca de GIFs funciona pelo Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'A busca de GIFs está desativada neste espaço de trabalho.';

  @override
  String openOnForge(String forge) {
    return 'Abrir no $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Mostrando os primeiros $count arquivos. O $forge não lista o restante.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Conecte uma hospedagem de código para carregar os pull requests';

  @override
  String get connectForgeHint =>
      'Conecte GitHub, GitLab ou Bitbucket em Configurações → Você → Perfil';

  @override
  String get addForgeRepoPrompt =>
      'Adicione pelo menos um repositório no GitHub, GitLab ou Bitbucket para ver pull requests';

  @override
  String get composePrNoForgeRepo => 'Nenhum repositório hospedado selecionado';

  @override
  String get composePrNoForgeRepoHint =>
      'Selecione um espaço de trabalho com um repositório no GitHub, GitLab ou Bitbucket para abrir um pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Conecte $forge para abrir um pull request neste repositório';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Seu login no $provider como $account expirou. Entre novamente.';
  }

  @override
  String get connectionPaused =>
      'Pausado: o serviço de login deste espaço de trabalho mudou';

  @override
  String connectionUnreachable(String provider) {
    return 'Não é possível acessar o $provider agora. Tentando de novo.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Seu login é mantido e volta a funcionar quando o serviço voltar. Um admin do espaço de trabalho pode conferir a configuração de login em Integrações.';

  @override
  String get signInErrorAttemptUnknown =>
      'O servidor reiniciou. Comece o login de novo.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'O login com $provider não está configurado neste espaço de trabalho.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'O login com $provider está configurado incorretamente: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Este espaço de trabalho usa apps próprios, mas não tem um app do $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Esta build não consegue verificar o Control Center Connect, então o login com $provider está desativado.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'O serviço de login deste espaço de trabalho mudou de identidade. Um admin precisa confirmá-la.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Não é possível acessar o serviço de login deste espaço de trabalho agora.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'O endereço do serviço de login deste espaço de trabalho está ausente ou é inválido.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'O operador do servidor definiu o serviço de login, então a escolha deste espaço de trabalho não se aplica.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'O serviço de login deste espaço de trabalho não oferece $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Abrir integrações';

  @override
  String get signInOpenServerSettings => 'Abrir configurações de login';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Isso é executado em seu nome no $provider, e você não adicionou um token. Adicione um e tente de novo.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Desconectar $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Você vai precisar conectar o $provider de novo para trabalhar nos repositórios dele.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Isso desconecta o $provider somente neste espaço de trabalho. Os outros mantêm a própria conexão.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Isso desconecta o $provider em todos os espaços de trabalho que compartilham esta conexão.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider desconectado deste espaço de trabalho';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider desconectado de todos os espaços de trabalho';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Instale o GitHub App em $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'A automação não alcança $repos até que o App seja instalado lá.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Adicione $repos aos repositórios do GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'O App está instalado nesta conta, mas ainda não vê estes repositórios.';

  @override
  String get repoAccessChooseRepos => 'Escolher repositórios';

  @override
  String get repoAccessSuspendedTitle => 'Instalação do GitHub App suspensa';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'A automação de $repos está pausada até que um proprietário da conta retome a instalação no GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'A automação está pausada';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'A pessoa responsável pela automação deste espaço de trabalho não vê mais $repos, então nada é executado lá em nome dela.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'A pessoa responsável pela automação deste espaço de trabalho não entrou na forja, então a automação de $repos espera até que ela entre.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Não foi possível verificar o acesso a $repos. Tentando de novo.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Peça para $admins resolver isso.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Peça para um admin do espaço de trabalho resolver isso.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Entre no $forge para ver pull requests de mais $count repositórios',
      one: 'Entre no $forge para ver pull requests de mais 1 repositório',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositórios estão ocultos porque sua conta do $forge não os vê',
      one: '1 repositório está oculto porque sua conta do $forge não o vê',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositórios estão ocultos porque você não tem acesso a eles neste espaço de trabalho',
      one:
          '1 repositório está oculto porque você não tem acesso a ele neste espaço de trabalho',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verificando seu acesso a mais $count repositórios…',
      one: 'Verificando seu acesso a mais 1 repositório…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Vinculado, mas a automação ainda não alcança tudo';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Instalar em outra organização';

  @override
  String get forgeTokenEmailLabel => 'E-mail da conta Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Digite o endereço de e-mail da sua conta Atlassian.';

  @override
  String get forgeTokenApiTokenLabel => 'Token de API';

  @override
  String get forgeTokenBitbucketHint =>
      'Os tokens de API do Bitbucket funcionam junto com o e-mail da conta Atlassian que os criou.';

  @override
  String get automationTokensTitle => 'Tokens de automação';

  @override
  String get automationTokensRepoHint =>
      'O trabalho em segundo plano no GitLab e no Bitbucket, como atualizações de pull requests, comentários de revisão por IA e merge requests que ninguém pediu, usa um token de acesso de bot, nunca o de uma pessoa. O token próprio de um repositório tem prioridade sobre o do espaço de trabalho.';

  @override
  String get automationTokensWorkspaceHint =>
      'Usado em todo repositório GitLab ou Bitbucket deste espaço de trabalho que não tem token de automação próprio. O trabalho em segundo plano ali aparece como o bot deste token.';

  @override
  String get automationTokenNone => 'Sem token. A automação está pausada aqui.';

  @override
  String get automationTokenFromWorkspace =>
      'Usa o token do espaço de trabalho';

  @override
  String automationTokenActsAs(String name) {
    return 'Age como $name';
  }

  @override
  String get automationTokenStored => 'Token de acesso adicionado';

  @override
  String get automationTokenRejected =>
      'A plataforma recusou este token. Substitua-o.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Token de automação do $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Cole um token de acesso de projeto ou de grupo. Ele precisa de read_api e read_repository; adicione api e write_repository para comentários, merge requests e pushes. O GitLab mostra o trabalho dele como o bot do token.';

  @override
  String get automationTokenBitbucketHint =>
      'Cole um token de acesso de repositório, projeto ou espaço de trabalho com leitura do repositório, mais escrita de pull requests para comentários e pull requests. Seu próprio token de API fica em Você → Perfil, não aqui.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token salvo, mas ele não consegue ler $repos. A automação ali continua pausada.';
  }

  @override
  String get automationTokenRemoveTitle => 'Remover o token de automação?';

  @override
  String get automationTokenRemoveBody =>
      'A automação que depende deste token fica pausada até que outro seja adicionado.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Todo repositório do $forge sem token próprio';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Nenhum token de automação consegue ler $repos, então o trabalho em segundo plano ali está pausado.';
  }

  @override
  String get settingsCommitsDescription =>
      'Os commits do trabalho que você inicia levam o seu nome. Escolha quem mais recebe crédito e se as forjas mostram os seus commits como verificados.';

  @override
  String get settingsCommitAuthorshipSection => 'Autoria';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Trabalho que você inicia';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Você é o autor e o committer, com o e-mail que a sua forja verificou para o seu login. Isso inclui conversas com agentes, pipelines que você inicia e commits que você faz no editor.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Execuções automáticas';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Execuções iniciadas por um agendamento ou um webhook fazem commit como o bot e nunca são assinadas.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Até você entrar em uma forja em um espaço de trabalho, suas execuções ali fazem commit como o bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Creditar o Control Center como coautor';

  @override
  String get settingsCoauthorCreditDescription =>
      'Seus commits citam o Control Center (@usectrl) como coautor, e as execuções automáticas que você ativou citam você. Quando desligado, nenhuma das duas linhas é adicionada.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Este espaço de trabalho substitui sua escolha pessoal. Sua preferência fica salva, mas não se aplica aqui.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Carregando configurações de atribuição de autoria…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Crédito de coautoria';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Se os commits trazem linhas de coautoria: o Control Center nos commits próprios de um membro, e os membros que ativaram uma execução automática nos commits dela. Uma escolha aqui substitui a de cada membro.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Usar a preferência de cada membro';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Sempre adicionar crédito de coautoria';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Nunca adicionar crédito de coautoria';

  @override
  String get settingsCommitSigningSection => 'Commits verificados';

  @override
  String get settingsCommitSigningStatusOn => 'Assinando';

  @override
  String get settingsCommitSigningStatusOff => 'Não assina';

  @override
  String get settingsCommitSigningIntro =>
      'Este servidor pode assinar seus commits com uma chave própria, para que GitHub e GitLab os mostrem como verificados. Nada é assinado até você criar a chave.';

  @override
  String get settingsCommitSigningCreate => 'Criar chave de assinatura';

  @override
  String get settingsCommitSigningCreated =>
      'Chave de assinatura criada. Adicione-a à sua conta na forja.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Chave pública';

  @override
  String get settingsCommitSigningKeyCopied => 'Chave pública copiada';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Impressão digital';

  @override
  String get settingsCommitSigningCreatedLabel => 'Criada';

  @override
  String get settingsCommitSigningAddTitle => 'Adicione-a à sua conta na forja';

  @override
  String get settingsCommitSigningAddDescription =>
      'Um commit só aparece como verificado enquanto você também estiver conectado a essa forja no espaço de trabalho, assim a forja garante o seu e-mail.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Defina Key type como Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Defina Usage type como Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commits no Bitbucket não são assinados. Não adicione esta chave à sua conta do Bitbucket: uma chave SSH ali também é um login.';

  @override
  String get settingsCommitSigningUnsupported => 'Não compatível';

  @override
  String get settingsCommitSigningTrustTitle => 'Em que você confia';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'A chave privada nunca sai deste servidor.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Quem controla este servidor pode assinar commits em seu nome enquanto a chave estiver na sua conta da forja.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'No GitHub, commits já mostrados como verificados continuam verificados depois que você remove a chave.';

  @override
  String get settingsCommitSigningDelete => 'Excluir chave';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Excluir sua chave de assinatura?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'A partir de agora, seus commits não são assinados. A chave continua nas suas contas da forja até você removê-la lá.';

  @override
  String get settingsCommitSigningDeleted => 'Chave de assinatura excluída';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Não foi possível carregar sua chave de assinatura: $error';
  }

  @override
  String get accountProfileTitle => 'Perfil';

  @override
  String get accountProfileDescription =>
      'Quem você é em cada espaço de trabalho, e suas próprias contas de hospedagem de código, tickets, calendário e chat.';

  @override
  String get accountSectionTitle => 'Conta';

  @override
  String get accountSectionDescription =>
      'Seu nome de usuário e seu nome acompanham você em cada espaço de trabalho. Um espaço de trabalho pode mostrar outro nome ou e-mail: defina isso em Espaço de trabalho → Perfil e identidade.';

  @override
  String accountLoadFailed(String error) {
    return 'Não foi possível carregar seu perfil: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'O nome que as pessoas veem nas suas mensagens e revisões.';

  @override
  String get accountDisplayNameRequired => 'Informe um nome de exibição.';

  @override
  String get accountFieldCannotBeCleared =>
      'Isto pode ser alterado, mas não removido.';

  @override
  String get accountAvatarLabel => 'Foto';

  @override
  String get accountAvatarHint =>
      'Um link para uma imagem quadrada, começando com https://.';

  @override
  String get accountAvatarInvalid => 'Use um link que comece com https://.';

  @override
  String get usernameLabel => 'Nome de usuário';

  @override
  String get usernameRule =>
      'De 2 a 32 letras minúsculas, dígitos, pontos, traços ou sublinhados. As pessoas mencionam você com ele.';

  @override
  String get usernameAvailable => 'Disponível.';

  @override
  String usernameAvailableAs(String username) {
    return 'Disponível. Será salvo como $username.';
  }

  @override
  String get usernameInvalid =>
      'Use de 2 a 32 letras minúsculas, dígitos, “.”, “_” ou “-”, começando e terminando com letra ou dígito.';

  @override
  String get usernameReserved => 'Esse nome de usuário é reservado.';

  @override
  String get usernameTaken => 'Esse nome de usuário já está em uso.';

  @override
  String get usernameCheckFailed =>
      'Não foi possível verificar este nome agora. Você ainda pode salvar; o servidor decide.';

  @override
  String get linkedAccountsTitle => 'Contas conectadas';

  @override
  String get linkedAccountsIdentityProvider => 'Provedor de identidade';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Precisa entrar';

  @override
  String get linkedAccountStatusPaused => 'Pausada';

  @override
  String get linkedAccountStatusUnreachable => 'Inacessível';

  @override
  String get ssoIdentityDescription =>
      'O provedor de identidade pelo qual a sua conta faz login. Quem administra este servidor o gerencia.';

  @override
  String get settingsAccountsDescription =>
      'As contas que você conecta para si mesmo. O Control Center age em seu nome por meio delas, e alterá-las afeta somente você.';

  @override
  String get accountReachServer =>
      'Usada em todos os espaços de trabalho deste servidor.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Usada somente em $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'O GitHub é usado somente em $workspace, que tem seus próprios apps de login. GitLab e Bitbucket são usados em todos os espaços de trabalho deste servidor.';
  }

  @override
  String get yourAccountLabel => 'Sua conta';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Sua conta: $status. Abre Você → Perfil.';
  }

  @override
  String get yourForgeAccountNone =>
      'Nenhuma conta de hospedagem de código conectada';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Nenhuma conta do $provider conectada';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Nenhuma conta do $provider vinculada';
  }

  @override
  String get demoUnavailableAccount =>
      'Você é um convidado temporário na demonstração, então não há conta para alterar: sem nome de usuário, perfil nem contas conectadas.';

  @override
  String get onboardingStepYou => 'Você';

  @override
  String get onboardingYouTitle => 'Escolha seu nome de usuário';

  @override
  String get onboardingYouSubtitle =>
      'Seu nome de usuário é como as pessoas mencionam você e como o seu trabalho é identificado. Você pode alterá-lo, junto com seu nome de exibição, depois em Configurações → Você → Perfil.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Dê um nome ao seu primeiro espaço de trabalho: um projeto, uma equipe ou uma iniciativa. Você pode adicionar um logotipo agora e vincular repositórios depois em Configurações → Espaço de trabalho → Repositórios.';

  @override
  String get onboardingSandboxSubtitle =>
      'Os agentes são executados dentro de uma sandbox, então não conseguem acessar o restante da sua máquina. Você pode pular isso agora e ativá-lo depois em Configurações → Servidor → Sandbox.';

  @override
  String get onboardingVoiceSubtitle =>
      'Escolha um modelo de fala e instale-o para ditar mensagens no campo de mensagem. O Parakeet TDT v3, o modelo recomendado, é rápido e multilíngue, e é executado no seu servidor. Você pode pular isso e ativá-lo depois em Configurações → Servidor → Modelos de voz e reunião.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Esta conta de $provider já está conectada a outra pessoa neste servidor. Entre com outra conta de $provider.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'O token expira em $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'O token expirou em $date. Cole um novo para continuar funcionando.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'Não foi possível contactar $forge para verificar este token. Tente novamente em instantes.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge não aceita este token. Verifique se você copiou tudo e se ele não foi revogado.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Este não é um token pessoal. Cole um token de acesso pessoal da sua própria conta em $forge, não um token de projeto, grupo, espaço de trabalho ou bot.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Este token não tem o escopo $scope, necessário para revisar e comentar. Crie um que o tenha.';
  }

  @override
  String get personTokenExpired =>
      'Este token expirou. Crie um novo e cole aqui.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agentes que você inicia podem fazer commits assinados em seu nome, em qualquer repositório onde trabalhem. Excluir a chave aqui interrompe isso imediatamente: execuções já em andamento não assinam mais nada.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'A chave não foi rotacionada e nada mudou: $error Tente novamente.';
  }

  @override
  String get noWorkspaceInviteTitle =>
      'Você ainda não está em um espaço de trabalho';

  @override
  String get noWorkspaceInviteBody =>
      'Um administrador do espaço de trabalho precisa convidar você, ou o proprietário do servidor pode criar um espaço de trabalho para você. Ele será aberto aqui assim que você for adicionado.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Conectado como $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Verificar novamente';

  @override
  String get noWorkspaceSignOut => 'Sair';

  @override
  String get workspaceCreateOwnerOnly =>
      'Somente o proprietário do servidor pode criar espaços de trabalho. Peça a ele que crie um, ou peça a um administrador do espaço de trabalho que convide você.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo não está em nenhum dos seus espaços de trabalho, e você não está em um espaço de trabalho ao qual adicioná-lo. Peça a um administrador do espaço de trabalho que convide você.';
  }

  @override
  String get serverOwnerOnly =>
      'Somente o proprietário do servidor pode fazer isto';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'O editor completo roda na própria máquina do servidor, então só o proprietário do servidor pode abri-lo. Você ainda pode abrir e editar arquivos pelo Explorer.';

  @override
  String get terminalSandboxedBadge => 'Em sandbox';

  @override
  String get terminalSandboxedHint =>
      'Roda em uma sandbox dentro das pastas deste espaço de trabalho, então algumas ferramentas e caminhos do host não estão disponíveis aqui.';

  @override
  String get terminalHostShellOwnerOnly =>
      'O shell do host roda no servidor sem sandbox, então só o proprietário do servidor pode abrir um. Um terminal comum roda na sandbox.';

  @override
  String get terminalOutsideWorkspace =>
      'Um terminal só pode ser aberto dentro das pastas próprias deste espaço de trabalho.';

  @override
  String get environmentHostOwnerOnly =>
      'Somente o proprietário do servidor pode salvar ou aprovar um ambiente que roda no host do servidor. Um administrador do espaço de trabalho pode usar um que roda em um rig.';

  @override
  String get settingsCommitsNoHooks =>
      'Commits que você faz no editor do aplicativo não executam hooks do Git do repositório, como em git commit --no-verify: o servidor executa o Git no próprio host, em uma árvore que agentes e pull requests podem alterar.';

  @override
  String get mcpTokenDescription =>
      'Clientes MCP enviam este token em cada requisição, como um cabeçalho Authorization: Bearer. O servidor o cria na primeira inicialização; você pode rotacioná-lo, mas não removê-lo.';

  @override
  String get mcpShowToken => 'Mostrar token';

  @override
  String get mcpHideToken => 'Ocultar token';

  @override
  String get mcpRotateToken => 'Rotacionar token';

  @override
  String get mcpRotateTokenTitle => 'Rotacionar o token MCP?';

  @override
  String get mcpRotateTokenBody =>
      'O servidor passa para um novo token imediatamente. Cada cliente MCP que ainda usa o atual será recusado até você entregar o novo.';

  @override
  String get mcpTokenRotated =>
      'Token rotacionado. Entregue o novo aos seus clientes MCP.';

  @override
  String get mcpOwnerOnlyTitle =>
      'O endpoint MCP é para o proprietário do servidor';

  @override
  String get mcpOwnerOnlyBody =>
      'O token dele abre todas as ferramentas deste servidor, então somente o proprietário do servidor pode vê-lo, rotacioná-lo ou iniciar e parar o endpoint.';

  @override
  String get activityRotatedMcpToken => 'Rotacionou o token MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'O Connect não conseguiu aposentar a chave antiga';

  @override
  String get connectRotateKeyForceBody =>
      'Nada mudou. Se você rotacionar mesmo assim, este servidor recebe a nova chave, mas a identidade antiga continua válida nesse Connect até os logins dela expirarem.';

  @override
  String get connectRotateKeyAnyway => 'Rotacionar mesmo assim';

  @override
  String get settingsAuditLog => 'Registro de auditoria';

  @override
  String get settingsAuditLogDescription =>
      'Quem mudou o quê, onde e com qual resultado, no servidor e em cada espaço de trabalho que você administra. As operações do servidor registram os nomes dos argumentos, nunca os seus valores.';

  @override
  String get auditLogNoAccessTitle => 'Somente administradores';

  @override
  String get auditLogNoAccess =>
      'O registro de auditoria cobre o servidor e os espaços de trabalho que você administra. Você não administra nenhum espaço de trabalho, então não há nada para mostrar.';

  @override
  String get auditLogSourceServer => 'Servidor';

  @override
  String get auditLogSourceWorkspace => 'Espaço de trabalho';

  @override
  String get auditLogAddFilter => 'Filtrar';

  @override
  String get auditLogFilterOptionsHint => 'Filtrar…';

  @override
  String get auditLogFilterActor => 'Ator';

  @override
  String get auditLogFilterSource => 'Espaço de trabalho';

  @override
  String get auditLogFilterOutcome => 'Resultado';

  @override
  String get auditLogFilterTime => 'Data e hora';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Bem-sucedido';

  @override
  String get auditLogOutcomeDenied => 'Negado';

  @override
  String get auditLogOutcomeFailed => 'Falhou';

  @override
  String get auditLogTimeAtOrAfter => 'A partir de';

  @override
  String get auditLogTimeAfter => 'Depois de';

  @override
  String get auditLogTimeBefore => 'Antes de';

  @override
  String get auditLogTimeAtOrBefore => 'Até';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Hora $operator $time';
  }

  @override
  String get auditLogTimePresetHour => 'Há 1 hora';

  @override
  String get auditLogTimePresetDay => 'Há 24 horas';

  @override
  String get auditLogTimePresetWeek => 'Há 7 dias';

  @override
  String get auditLogTimePresetMonth => 'Há 30 dias';

  @override
  String get auditLogTimeExact => 'Data e hora exatas';

  @override
  String get auditLogTimeInvalid => 'Use YYYY-MM-DD, opcionalmente com HH:MM';

  @override
  String get auditLogTimeAdd => 'Adicionar';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo agora aponta para outro repositório';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Este caminho agora aponta para outro repositório em $forge. Vincule-o novamente para continuar usando.';
  }

  @override
  String get repoRelink => 'Vincular novamente';

  @override
  String repoRelinked(String repo) {
    return '$repo vinculado novamente.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Este caminho agora aponta para outro repositório. Um administrador do espaço de trabalho precisa vinculá-lo novamente antes de usá-lo.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Sua conta em $forge não consegue ler este repositório.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Não foi possível confirmar seu acesso em $forge. Tente novamente.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Sua conta na forja não consegue ler este repositório.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Não foi possível confirmar seu acesso na forja. Tente novamente.';

  @override
  String get repoPathHostPath =>
      'Somente o proprietário do servidor pode vincular uma pasta fora do armazenamento deste espaço de trabalho.';

  @override
  String get repoPathMissing => 'Não existe nada nesse caminho do servidor.';

  @override
  String get repoPathDataDir =>
      'Um repositório não pode apontar para a pasta de dados do servidor.';

  @override
  String get repoPathWorkspaceRoot =>
      'Um repositório não pode ser a própria pasta do espaço de trabalho.';

  @override
  String get repoPathOriginMismatch =>
      'A origem dessa pasta é outro repositório.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Salvo. Eles precisam entrar em $forge antes de poderem abrir este repositório.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Salvo. A conta deles em $forge ainda não consegue ler este repositório, então ele continua oculto para eles.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Salvo. Não foi possível confirmar o acesso deles em $forge agora.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo não está vinculado em nenhum dos seus espaços de trabalho. Peça ao proprietário do servidor para adicioná-lo.';
  }

  @override
  String get reposEmptyAskOwner =>
      'O proprietário do servidor adiciona repositórios a partir das pastas do servidor.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Só você informou este endereço. O login único não o reconhecerá até que o proprietário do servidor o confirme.';

  @override
  String get settingsServerPeople => 'Pessoas';

  @override
  String get settingsServerPeopleDescription =>
      'Todos com uma conta neste servidor e se o e-mail deles está confirmado.';

  @override
  String get serverPeopleLabel => 'Contas';

  @override
  String get serverPeopleOwnerOnly =>
      'Somente o proprietário do servidor pode ver a conta de todos e confirmar e-mails.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-mail não confirmado';

  @override
  String get serverPeopleConfirmEmail => 'Confirmar e-mail';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Confirmar que $email pertence a $name? O login único vai associar este endereço à conta dessa pessoa.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'E-mail confirmado: $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agentes precisam de uma sandbox neste servidor';

  @override
  String get runSandboxUnavailable =>
      'Este servidor não tem sandbox, então somente o proprietário pode executar agentes aqui. O proprietário pode instalar a sandbox ou desligar o sandboxing para todos.';

  @override
  String get repoPathIssueHostPath =>
      'Esta pasta está fora do armazenamento do espaço de trabalho. Confirme que este servidor pode usá-la.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Esta pasta está fora do armazenamento do espaço de trabalho. Somente o proprietário do servidor pode confirmá-la.';

  @override
  String get repoPathIssueMissing =>
      'Não existe mais nada neste caminho do servidor. Remova este repositório e adicione-o novamente a partir da pasta atual.';

  @override
  String get repoPathIssueUnusable =>
      'Esta pasta não pode ser usada como repositório. Remova-a e adicione o repositório a partir de outra pasta.';

  @override
  String get repoPathConfirm => 'Confirmar';

  @override
  String get repoPathConfirmAll => 'Confirmar todos';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pastas estão fora do armazenamento do espaço de trabalho',
      one: '1 pasta está fora do armazenamento do espaço de trabalho',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Confirme que este servidor pode usá-las. Cada repositório é verificado novamente com o seu acesso.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Entre em $provider para ver o código deste repositório.';
  }

  @override
  String get repoCodeSignIn => 'Entrar';

  @override
  String get ideContentSearchFailed =>
      'Não foi possível pesquisar nos arquivos';

  @override
  String get ideWorktreeFileUnavailable =>
      'Este arquivo não está disponível neste worktree.';

  @override
  String get ideChangesLoadFailed => 'Não foi possível carregar as alterações';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Este caminho agora aponta para outro repositório em $forge. Um administrador do espaço de trabalho precisa vinculá-lo novamente antes de usá-lo.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Somente o proprietário do servidor pode restaurar backups. Você ainda pode baixá-los.';

  @override
  String get terminalReadOnlyBadge => 'Somente leitura';

  @override
  String get terminalReadOnlyHint =>
      'Você pode acompanhar este terminal. Digitar nele, redimensioná-lo ou pará-lo exige acesso de gravação a todos os repositórios desta conversa.';

  @override
  String get environmentOperateNeedsWrite =>
      'Você pode ver este ambiente. Iniciar, parar ou reiniciar exige acesso de gravação a todos os repositórios da conversa.';

  @override
  String get environmentHostApprovalOwner =>
      'Roda neste servidor. Aprove para permitir que ele inicie.';

  @override
  String get environmentHostApprovalMember =>
      'Roda neste servidor. O proprietário do servidor precisa aprová-lo antes que ele possa iniciar.';

  @override
  String get environmentHostApprove => 'Aprovar';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Aprove como administrador do espaço de trabalho: somente a cópia de um administrador mostra os valores secretos, e a aprovação os salva de volta.';

  @override
  String get environmentHostUnapproved =>
      'O proprietário do servidor ainda não aprovou este ambiente, então ele não pode rodar neste servidor.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Você ainda não aprovou este ambiente. Ele roda neste servidor, então inicia assim que você aprovar a definição.';

  @override
  String get environmentHostApprovalReview => 'Revisar e aprovar';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Entre em $provider para abrir este espaço.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Sua conta em $forge não consegue ler um repositório que este espaço usa.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Sua conta na forja não consegue ler um repositório que este espaço usa.';

  @override
  String get spaceAccessNoGrant =>
      'Você não tem acesso de leitura a um repositório que este espaço usa. Um administrador do espaço de trabalho pode concedê-lo.';

  @override
  String get spaceAccessFailed => 'Não foi possível abrir este espaço.';

  @override
  String get contextExplorerRefused =>
      'O detalhamento do contexto não está disponível nesta sessão.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Um repositório vinculado precisa de um proprietário e de um nome de repositório.';

  @override
  String get repoCodeNoReadGrant =>
      'Você não tem acesso de leitura a este repositório. Um admin do espaço de trabalho pode concedê-lo.';

  @override
  String get repoCodeNoWriteGrant =>
      'Você pode ler este repositório, mas não alterá-lo. Um admin do espaço de trabalho pode conceder acesso de escrita.';

  @override
  String get repoCodeNoReviewGrant =>
      'Você pode ler este repositório, mas não revisá-lo. Um admin do espaço de trabalho pode conceder acesso de revisão.';

  @override
  String get rigWatchOnlyBadge => 'Somente visualização';

  @override
  String get rigWatchOnlyHint =>
      'Você pode ver esta máquina. Controlá-la, encaminhar as portas dela, colar nela ou soltar arquivos nela exige acesso de escrita a todos os repositórios deste espaço.';

  @override
  String get rigStartNeedsWrite =>
      'Iniciar uma máquina aqui exige acesso de escrita a todos os repositórios deste espaço. Um admin do espaço de trabalho pode concedê-lo.';

  @override
  String get rigViewRefused =>
      'Você não pode ver esta máquina. Ela pertence a um espaço ao qual você não tem acesso de leitura.';

  @override
  String get rigPortsWatchOnly =>
      'Alterar estas portas exige acesso de escrita a todos os repositórios deste espaço.';

  @override
  String get rigHolderOnly =>
      'Só a pessoa para quem esta máquina foi aberta pode controlá-la. Ela usa os logins próprios dessa pessoa.';

  @override
  String get rigHolderOnlyHint =>
      'Você pode ver esta máquina. Ela usa os logins da pessoa para quem foi aberta, então só ela pode controlá-la, encaminhar as portas dela, colar nela ou soltar arquivos nela.';

  @override
  String get refusalStorageBusy =>
      'O banco de dados do servidor está ocupado agora. Tente novamente em instantes.';

  @override
  String get refusalStorageFull =>
      'O servidor está sem espaço em disco, então nada pode ser salvo. O proprietário do servidor precisa liberar espaço.';

  @override
  String get refusalStorageDamaged =>
      'Os dados deste espaço de trabalho estão danificados. O proprietário do servidor precisa restaurá-los a partir de um backup.';

  @override
  String get refusalStorageReadOnly =>
      'Este espaço de trabalho está em modo somente leitura até que o proprietário do servidor o restaure a partir de um backup, então as alterações não podem ser salvas.';

  @override
  String get refusalStorageNewerSchema =>
      'Estes dados foram gravados por uma versão mais nova do servidor. Atualize o servidor e tente novamente.';

  @override
  String get refusalStorageForeignFile =>
      'O servidor encontrou um arquivo de banco de dados que ele não gravou. O proprietário do servidor precisa verificar a pasta de dados do servidor.';

  @override
  String get refusalWorkspaceDeleted => 'Este espaço de trabalho foi excluído.';

  @override
  String get refusalIdempotencyInProgress =>
      'Esta solicitação ainda está sendo processada. Aguarde a conclusão e depois verifique o resultado.';

  @override
  String get refusalImportMissingSource =>
      'Não há nenhum arquivo nesse caminho no servidor. Nada foi substituído.';

  @override
  String get refusalImportDamaged =>
      'Este arquivo está danificado, então não pode ser restaurado. Nada foi substituído.';

  @override
  String get refusalImportChecksumMismatch =>
      'Este arquivo não corresponde à soma de verificação registrada no backup, então pode ter sido alterado ou danificado. Nada foi substituído.';

  @override
  String get refusalImportNewerSchema =>
      'Este arquivo foi gravado por uma versão mais nova do servidor. Atualize o servidor para restaurá-lo. Nada foi substituído.';

  @override
  String get refusalImportForeignFile =>
      'Este arquivo não é um banco de dados de espaço de trabalho. Nada foi substituído.';

  @override
  String get refusalImportSchemaMismatch =>
      'Não foi possível adaptar este arquivo ao formato deste servidor. Nada foi substituído.';

  @override
  String get refusalImportRouteConflict =>
      'Este arquivo contém links que pertencem a outro espaço de trabalho neste servidor, e restaurá-lo tomaria esses links. Nada foi substituído.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Este espaço de trabalho está em modo somente leitura';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Seus dados falharam numa verificação de integridade, então as alterações não podem ser salvas. Tudo continua legível. O proprietário do servidor pode restaurá-lo a partir de um backup.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Seus dados falharam numa verificação de integridade, então as alterações não podem ser salvas. Tudo continua legível. Restaure-o a partir de um backup para torná-lo gravável novamente.';

  @override
  String get workspaceReadOnlyBannerAction => 'Abrir backups';

  @override
  String get serverNoticesLabel => 'Precisa da sua atenção';

  @override
  String get serverNoticeReadOnlyStatus => 'Somente leitura';

  @override
  String serverNoticeSince(String time) {
    return 'Desde $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'O banco de dados falhou numa verificação de integridade, então ele só permite leitura e recusa todas as alterações. Restaure-o a partir de um backup nas listas abaixo; a última cópia boa é mantida até que você faça isso.';

  @override
  String get serverNoticeDetails => 'Detalhes';

  @override
  String get backupSnapshotUnverified => 'Não verificado';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Este instantâneo não pode ser verificado. Ele nunca foi concluído, ou foi feito antes de os instantâneos registrarem somas de verificação, então não pode restaurar a instalação inteira. Os arquivos de espaço de trabalho que ele contém ainda podem ser restaurados um a um.';

  @override
  String get backupSnapshotLastGoodCopy => 'Última cópia boa';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Mantido porque contém a última cópia boa de um espaço de trabalho danificado. A limpeza não o remove até que esse espaço de trabalho seja restaurado.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Esta é a última cópia boa de um espaço de trabalho danificado. Se você a excluir, não restará nada para restaurar esse espaço de trabalho.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count permissões foram retidas para sua análise. Elas estão listadas no topo desta página.',
      one:
          '1 permissão foi retida para sua análise. Ela está listada no topo desta página.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Retido em cópias restauradas';

  @override
  String get importHoldsExplainer =>
      'Uma cópia restaurada não pode conceder nada neste servidor por conta própria. Estas permissões estavam nela: aceite uma para concedê-la novamente, ou rejeite-a para removê-la.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Agentes podem fazer isto sem aprovação: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Agentes podem fazer isto quando uma pessoa aprovar: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Executar comandos que começam com $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Em todo este espaço de trabalho';

  @override
  String importHoldScopeSpace(String space) {
    return 'No espaço $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Para o agente $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Sandboxes podem executar $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person pode alterar $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person pode revisar pull requests em $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person tem acesso $level a $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person recebe o papel $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Um convite em aberto para entrar com o papel $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Um convite em aberto para entrar com o papel $role e acesso de revisão ou escrita a $count repositórios',
      one:
          'Um convite em aberto para entrar com o papel $role e acesso de revisão ou escrita a 1 repositório',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Uma permissão que esta versão do app não consegue descrever';

  @override
  String importHoldRestoredAt(String time) {
    return 'Restaurado $time';
  }

  @override
  String get importHoldAccept => 'Aceitar';

  @override
  String get importHoldDismiss => 'Rejeitar';

  @override
  String get importHoldAcceptTitle => 'Conceder esta permissão?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nAceitar concede isto no servidor imediatamente.';
  }

  @override
  String get importHoldAccepted => 'Permissão concedida.';

  @override
  String get importHoldNotApplied =>
      'Nada foi concedido: a quem ou a que ela se destinava não está mais neste espaço de trabalho.';

  @override
  String get mcpWorkspaceServers => 'Servidores MCP do espaço de trabalho';

  @override
  String get mcpWorkspaceServersDescription =>
      'Cada execução de agente neste espaço de trabalho recebe as ferramentas desses servidores, tanto no Claude Code quanto no harness integrado. O Control Center se conecta a cada servidor e repassa as ferramentas dele.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Somente os administradores do espaço de trabalho podem ver e alterar os servidores MCP deste espaço de trabalho.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Os servidores MCP do espaço de trabalho não estão disponíveis no servidor conectado.';

  @override
  String get mcpWorkspaceServersEmpty =>
      'Ainda não há servidores MCP do espaço de trabalho';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Adicione um servidor para dar a cada execução de agente neste espaço de trabalho as ferramentas dele.';

  @override
  String get mcpAddServer => 'Adicionar servidor';

  @override
  String get mcpStatusAwaitingApproval => 'Aguardando aprovação';

  @override
  String get mcpPublicAddressesOnly => 'Somente endereços públicos';

  @override
  String get mcpApproveServer => 'Aprovar';

  @override
  String get mcpApprovalStdioOwner =>
      'Este servidor executa um comando no host do servidor, como o usuário do servidor. Ele não será iniciado até que você o aprove.';

  @override
  String get mcpApprovalStdioMember =>
      'Este servidor executa um comando no host do servidor, então ele não será iniciado até que o proprietário do servidor o aprove.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Este servidor só pode acessar endereços públicos. Aprove para que ele também possa acessar a rede privada do host, como localhost e a rede local.';

  @override
  String get mcpApprovalRemoteMember =>
      'Este servidor só pode acessar endereços públicos até que o proprietário do servidor o aprove.';

  @override
  String get mcpServersSettingsSubtitle =>
      'O servidor MCP integrado e os servidores MCP cujas ferramentas as execuções de agentes neste espaço de trabalho recebem.';

  @override
  String get mcpPersonalServers => 'Seus servidores MCP';

  @override
  String get mcpPersonalServersDescription =>
      'Só você vê estes servidores, e só as execuções de agentes que você inicia neste espaço de trabalho recebem as ferramentas deles.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Seus servidores MCP não estão disponíveis no servidor conectado.';

  @override
  String get mcpPersonalServersEmpty => 'Você ainda não tem servidores MCP';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Adicione um servidor para que as execuções que você inicia neste espaço de trabalho recebam as ferramentas dele.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Só as execuções que você inicia neste espaço de trabalho usam este servidor. Como proprietário do servidor, salvá-lo o aprova.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Só as execuções que você inicia neste espaço de trabalho usam este servidor. Ele pode acessar somente endereços públicos.';

  @override
  String get mcpServerSignInNeeded =>
      'Entre para usar as ferramentas deste servidor.';

  @override
  String get mcpServerSignIn => 'Entrar';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Entrar em $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restam $count tentativas.',
      one: 'Resta 1 tentativa.',
    );
    return 'Esse não é o código que o seu navegador mostrou. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Demorou demais, foi recusado ou houve códigos errados demais. Comece de novo para receber uma nova página de login.';

  @override
  String get mcpServerSignInStartAgain => 'Começar de novo';

  @override
  String mcpServerSignedIn(String name) {
    return 'Login feito em $name.';
  }

  @override
  String get mcpRemoveServer => 'Remover servidor';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Remover $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'As execuções de agente perdem as ferramentas deste servidor, e os valores secretos salvos dele são excluídos.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Ativar ou desativar $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Adicionar servidor MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Editar $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Letras, dígitos, hífens e sublinhados. Os agentes veem as ferramentas com este nome.';

  @override
  String get mcpServerNameInvalid =>
      'Use até 24 letras, dígitos, hífens ou sublinhados, começando com uma letra ou um dígito.';

  @override
  String get mcpServerNameTaken =>
      'Já existe outro servidor aqui com este nome.';

  @override
  String get mcpServerTransportLabel => 'Transporte';

  @override
  String get mcpServerTransportStdio => 'Comando';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Comando';

  @override
  String get mcpServerCommandRequired => 'Insira o comando a ser executado.';

  @override
  String get mcpServerArgsLabel => 'Argumentos';

  @override
  String get mcpServerArgsHelper => 'Um argumento por linha.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Insira uma URL http ou https sem nome de usuário, senha nem #fragment.';

  @override
  String get mcpServerEnvLabel => 'Variáveis de ambiente';

  @override
  String get mcpServerHeadersLabel => 'Cabeçalhos';

  @override
  String get mcpServerOauthClientTitle => 'Cliente OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'Somente para um servidor que aceita o login apenas de um cliente registrado nele antecipadamente. Deixe em branco e o Control Center se registra sozinho.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Um segredo está salvo. Digite um novo para substituí-lo.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Insira um id de cliente sem espaços. Um segredo de cliente precisa de um id de cliente.';

  @override
  String get mcpServerRegistrationRefused =>
      'Este servidor só autentica clientes registrados nele antecipadamente. Edite o servidor e insira um id de cliente OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'Os valores são salvos como segredos e não são mostrados novamente.';

  @override
  String get mcpServerHeadersExample =>
      'Por exemplo, um cabeçalho Authorization com um token bearer.';

  @override
  String get mcpServerEnvAdd => 'Adicionar variável';

  @override
  String get mcpServerHeaderAdd => 'Adicionar cabeçalho';

  @override
  String get mcpServerSecretValueHint => 'Valor';

  @override
  String get mcpServerSecretNewValueHint => 'Novo valor';

  @override
  String get mcpServerSecretReplace => 'Substituir valor';

  @override
  String get mcpServerSecretUndo => 'Desfazer';

  @override
  String get mcpServerSecretRemovedOnSave => 'Removido ao salvar';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name não é um nome de variável válido. Use letras, dígitos e sublinhados, sem começar com um dígito.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name não pode ser definido. Use um nome de cabeçalho válido que a conexão não gerencie sozinha.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Mudar o transporte remove os valores salvos.';

  @override
  String get mcpServerEnabledDescription =>
      'Quando desativado, o servidor não é iniciado e os agentes não veem as ferramentas dele.';

  @override
  String get mcpServerEditorStdioMember =>
      'Ele roda no host do servidor, então não será iniciado até que o proprietário do servidor o aprove. Mudar a forma de iniciar pede aprovação de novo.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Ele só pode acessar endereços públicos até que o proprietário do servidor o aprove. Mudar a forma de conexão pede aprovação de novo.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Ele roda no host do servidor como o usuário do servidor. Ao salvar, ele é aprovado.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Ao salvar, ele é aprovado para acessar também a rede privada do host.';

  @override
  String get mcpServerRefusedInvalid =>
      'O Control Center não conseguiu salvar este servidor. Verifique as configurações e tente novamente.';

  @override
  String get mcpServerNotFound =>
      'Este servidor não existe mais. Alguém pode tê-lo removido.';

  @override
  String get scriptToolCalls => 'Chamadas de ferramentas';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chamadas',
      one: '1 chamada',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count em execução';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count ok';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count com falha';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count negadas';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count canceladas';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count na fila';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count ignoradas';
  }

  @override
  String get scriptStepQueued => 'Na fila';

  @override
  String get scriptStepSkipped => 'Ignorada';

  @override
  String get scriptGroupLoop => 'Loop';

  @override
  String get scriptGroupEach => 'Para cada';

  @override
  String get scriptGroupParallel => 'Em paralelo';

  @override
  String get scriptGroupFunction => 'Função';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar mais $count chamadas',
      one: 'Mostrar mais 1 chamada',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Chamadas não posicionadas no script';

  @override
  String get scriptToolComputed => 'Ferramenta';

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
      other: '$count linhas',
      one: '1 linha',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Em execução';

  @override
  String get scriptStateCompleted => 'Concluído';

  @override
  String get scriptStateFailed => 'Falhou';

  @override
  String get scriptStateTimedOut => 'Tempo esgotado';

  @override
  String get scriptStateCancelled => 'Cancelado';

  @override
  String get scriptStateMemoryExceeded => 'Sem memória';

  @override
  String get scriptStateOutputExceeded => 'Saída excessiva';

  @override
  String get scriptStateSandboxError => 'Erro no sandbox';

  @override
  String get scriptStateRefused => 'Recusado';

  @override
  String get transcriptToolDenied => 'Negado';

  @override
  String get transcriptStatusRunningScript => 'Executando um script…';

  @override
  String get scriptOriginLine => 'De um script que o agente está executando';

  @override
  String get scriptOriginShow => 'Mostrar script';

  @override
  String get codeModeTitle => 'Modo de código';

  @override
  String get codeModeSubtitle =>
      'Agentes podem escrever um script curto que chama as ferramentas deles, em vez de chamá-las uma por vez.';

  @override
  String get codeModeUnavailable => 'Indisponível';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Este servidor não consegue executar scripts, então os agentes aqui chamam as ferramentas uma por vez. O servidor diz: $reason';
  }

  @override
  String get codeModeNoReason => 'nenhum motivo foi informado.';

  @override
  String get codeModeViewExecutions => 'Ver execuções de código';

  @override
  String get codeModeLimitsLabel => 'Limites';

  @override
  String get codeModeLimitsSubtitle =>
      'Por quanto tempo e até onde um script pode ir. Os padrões servem para a maioria dos espaços de trabalho.';

  @override
  String get codeModeLimitsDisclosure => 'Ajustar limites';

  @override
  String get codeModeLimitsAtDefaults => 'Padrões';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alterados',
      one: '1 alterado',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Usar padrões';

  @override
  String get codeModeLimitWallClock => 'Tempo por script';

  @override
  String get codeModeLimitWallClockHelp =>
      'O tempo de espera por uma pessoa não conta.';

  @override
  String get codeModeLimitCpu => 'Tempo de processador';

  @override
  String get codeModeLimitCpuHelp =>
      'Tempo que o próprio script gasta calculando.';

  @override
  String get codeModeLimitHeap => 'Memória';

  @override
  String get codeModeLimitHeapHelp =>
      'Memória que o script pode usar enquanto roda.';

  @override
  String get codeModeLimitNestedCalls => 'Chamadas de ferramentas por script';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Chamadas além disso são recusadas e o script é informado do motivo.';

  @override
  String get codeModeLimitInFlight => 'Chamadas simultâneas';

  @override
  String get codeModeLimitInFlightHelp =>
      'Chamadas que um script pode ter em execução ao mesmo tempo.';

  @override
  String get codeModeLimitOutputTokens => 'Saída que o agente lê';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Saídas longas são encurtadas; o agente pode ler o restante se pedir.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Padrão $defaultValue. De $min a $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Digite um número inteiro de $min a $max.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'chamadas';

  @override
  String get codeModeSuffixTokens => 'tokens';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Este servidor executa no máximo $count scripts por vez, em todos os espaços de trabalho.',
      one:
          'Este servidor executa no máximo 1 script por vez, em todos os espaços de trabalho.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value ms';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value s';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String get codeModeRefusedLimitUnknown =>
      'O servidor não conhece um destes limites.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Um destes limites está fora do que o servidor permite.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'O servidor não reconheceu essa configuração.';

  @override
  String get runsPageTitle => 'Execuções';

  @override
  String get runsPageSubtitle =>
      'Todas as execuções de agentes deste espaço de trabalho, da mais recente para a mais antiga: em que modelo rodaram, como terminaram e seus registros.';

  @override
  String get runsFilterSpace => 'Espaço';

  @override
  String get runsFilterConversation => 'Conversa';

  @override
  String get runsFilterRole => 'Função';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Conversas filhas de $title';
  }

  @override
  String get runsFilterModel => 'Modelo';

  @override
  String get runsFilterStatus => 'Status';

  @override
  String get runsFilterEndReason => 'Como terminou';

  @override
  String get runsFilterAll => 'Todas';

  @override
  String get runsFilterClear => 'Limpar filtros';

  @override
  String get runsEmpty => 'Nenhuma execução corresponde';

  @override
  String get runsEmptyDescription =>
      'As execuções aparecem aqui assim que um agente começa a trabalhar.';

  @override
  String get runsLoadOlder => 'Carregar execuções anteriores';

  @override
  String get runsAllLoaded => 'Não há execuções anteriores';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Não foi possível carregar as execuções anteriores: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Execução em $conversation, $status, iniciada $started';
  }

  @override
  String get runsDurationRunning => 'Em andamento';

  @override
  String get runEndCompleted => 'Concluída';

  @override
  String get runEndError => 'Falhou';

  @override
  String get runEndStoppedByUser => 'Parada por uma pessoa';

  @override
  String get runEndBudget => 'Orçamento esgotado';

  @override
  String get runEndSilence => 'Ficou sem resposta';

  @override
  String get runEndUsageLimit => 'Limite de uso';

  @override
  String get runEndServerStopped => 'Servidor parado';

  @override
  String get runEndArchived => 'Parado: a conversa foi arquivada';

  @override
  String get runDetailBack => 'Todas as execuções';

  @override
  String get runDetailNotFound => 'Esta execução não está disponível';

  @override
  String get runDetailStarted => 'Iniciada';

  @override
  String get runDetailEnded => 'Encerrada';

  @override
  String get runDetailDuration => 'Duração';

  @override
  String get runDetailModel => 'Modelo';

  @override
  String get runDetailEndReason => 'Como terminou';

  @override
  String get runDetailConversation => 'Conversa';

  @override
  String get runDetailOpenConversation => 'Abrir conversa';

  @override
  String get runDetailError => 'Erro';

  @override
  String get runDetailSummary => 'Resumo';

  @override
  String get runDetailParent => 'Iniciada por';

  @override
  String get runDetailChildren => 'Execuções que iniciou';

  @override
  String get runDetailTranscript => 'Transcrição';

  @override
  String get runDetailRawLog => 'Registro bruto';

  @override
  String get runDetailLogPath => 'Arquivo de registro';

  @override
  String get runDetailCopyLogPath => 'Copiar caminho do registro';

  @override
  String get runDetailNoLog => 'Esta execução não gravou registro';

  @override
  String get runDetailLogTrimmed =>
      'As linhas mais antigas foram cortadas pelo servidor';

  @override
  String get runDetailLogFailed => 'Não foi possível ler o registro';

  @override
  String get runDetailRecord => 'Execução';

  @override
  String get agentsPanelViewLogs => 'Ver registros';

  @override
  String get observabilityRunsButton => 'Execuções';

  @override
  String get paletteRuns => 'Execuções dos agentes';

  @override
  String get codeExecutionsTitle => 'Execuções de código';

  @override
  String get codeExecutionsSubtitle =>
      'Scripts que os agentes executaram neste espaço de trabalho, com cada chamada de ferramenta que fizeram.';

  @override
  String get codeExecutionsEmpty => 'Nenhum script foi executado aqui ainda.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Nenhum script corresponde a estes filtros.';

  @override
  String get codeExecutionsStatusFilter => 'Resultado';

  @override
  String get codeExecutionsAllOutcomes => 'Todos os resultados';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Scripts de uma execução';

  @override
  String get codeExecutionsScopeConversation => 'Scripts de uma conversa';

  @override
  String get codeExecutionsShowAll => 'Mostrar tudo';

  @override
  String get codeExecutionUntitled => 'Script sem título';

  @override
  String get codeExecutionRecord => 'Registro';

  @override
  String get codeExecutionBackToList => 'Voltar para execuções de código';

  @override
  String get codeExecutionNotFound =>
      'Esta execução de código não está neste espaço de trabalho. Ela pode ter sido removida junto com a execução.';

  @override
  String get codeExecutionRefusedSpace =>
      'Este script foi executado em um espaço que você não pode abrir, então o registro continua oculto.';

  @override
  String get codeExecutionOpenRecord => 'Abrir registro';

  @override
  String get codeExecutionFactStarted => 'Iniciado';

  @override
  String get codeExecutionFactDuration => 'Duração';

  @override
  String get codeExecutionFactCalls => 'Chamadas de ferramentas';

  @override
  String get codeExecutionFactSurface => 'Executado por';

  @override
  String get codeExecutionSurfaceHarness => 'Agente integrado';

  @override
  String get codeExecutionSurfaceMcp => 'Agente externo';

  @override
  String get codeExecutionFactCpu => 'Tempo de processador';

  @override
  String get codeExecutionFactMemory => 'Pico de memória';

  @override
  String get codeExecutionOpenConversation => 'Abrir conversa';

  @override
  String get codeExecutionRunScripts => 'Scripts desta execução';

  @override
  String get codeExecutionScript => 'Script';

  @override
  String get codeExecutionConsole => 'Console';

  @override
  String get codeExecutionOutputTruncated =>
      'A saída foi cortada para caber no que é mantido.';

  @override
  String get codeExecutionNoPayload =>
      'O script e a saída não são mais mantidos.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chamadas de ferramentas',
      one: '1 chamada de ferramenta',
      zero: 'Chamadas de ferramentas',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'O script não chamou ferramentas.';

  @override
  String get codeExecutionCallCompleted => 'Concluído';

  @override
  String get codeExecutionCallFailed => 'Falhou';

  @override
  String get codeExecutionCallDenied => 'Negado';

  @override
  String get codeExecutionCallCancelled => 'Cancelado';

  @override
  String get codeExecutionCallTimedOut => 'Tempo esgotado';

  @override
  String get codeExecutionCallUnknownTool => 'Ferramenta desconhecida';

  @override
  String get codeExecutionCallInvalidArgs => 'Argumentos inválidos';

  @override
  String get codeExecutionGateAllowed => 'Permitido';

  @override
  String get codeExecutionGateApproved => 'Aprovado por uma pessoa';

  @override
  String get codeExecutionGateDenied => 'Negado';

  @override
  String get codeExecutionGateNotReached => 'Não verificado';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Aguardou $duration por uma pessoa';
  }

  @override
  String get codeExecutionCallArguments => 'Argumentos';

  @override
  String get codeExecutionCallResult => 'Resultado';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Retornou $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes',
      one: '1 byte',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'O script gerou um erro e nada o capturou.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'O script gerou $name e nada o capturou.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'O script aguardou algo que nunca poderia terminar.';

  @override
  String get codeExecutionEndedCpu =>
      'O script esgotou seu tempo de processador.';

  @override
  String get codeExecutionEndedHeap =>
      'O script atingiu seu limite de memória.';

  @override
  String get codeExecutionEndedOutput =>
      'O script gerou mais saída do que o permitido.';

  @override
  String get codeExecutionEndedDeadline => 'O script ficou sem tempo.';

  @override
  String get codeExecutionEndedCancelled =>
      'O script foi cancelado antes de terminar.';

  @override
  String get codeExecutionEndedShutdown =>
      'O servidor foi desligado enquanto o script era executado.';

  @override
  String get codeExecutionEndedServerStopped =>
      'O servidor parou enquanto o script era executado. O registro foi fechado quando o servidor foi iniciado novamente.';

  @override
  String get codeExecutionEndedInternal =>
      'O programa que executa scripts falhou por conta própria.';

  @override
  String get codeExecutionEndedStart =>
      'O programa que executa scripts não conseguiu iniciar.';

  @override
  String get codeExecutionEndedLockdown =>
      'O programa que executa scripts não conseguiu se restringir, então o script não foi executado.';

  @override
  String get codeExecutionEndedExited =>
      'O programa que executa scripts parou antes de o script terminar.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'O programa que executa scripts quebrou as regras em que opera e foi interrompido.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'O programa que executa scripts parou de responder e foi interrompido.';

  @override
  String get codeExecutionEndedHostError =>
      'O servidor falhou ao executar o script.';

  @override
  String get codeExecutionRunningNote =>
      'Ainda em execução. Suas chamadas de ferramentas aparecem aqui conforme terminam, e o resultado quando encerrar.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Os scripts de um espaço de trabalho usam no máximo $count delas.',
      one: 'Os scripts de um espaço de trabalho usam no máximo 1 delas.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Objetivo';

  @override
  String get wakeOriginGoalCheck => 'Verificação do objetivo';

  @override
  String get wakeOriginGoalReview => 'Revisão do objetivo';

  @override
  String get wakeOriginSchedule => 'Programação';

  @override
  String get wakeOriginWatch => 'Monitor';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Resposta da conversa pai',
      'other': 'Resposta de $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Resposta';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Mensagem da conversa pai',
      'other': 'Mensagem de $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Mensagem';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Trabalho concluído pela conversa pai',
      'other': 'Trabalho concluído por $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Trabalho concluído';

  @override
  String get wakeOriginLimitReset => 'Limite redefinido';

  @override
  String get wakeOriginRecovery => 'Recuperação';

  @override
  String get wakeOriginAssignment => 'Atribuição';

  @override
  String get wakeOriginPipelineStep => 'Etapa do pipeline';

  @override
  String get wakeOriginImprovementReview => 'Revisão de melhorias';

  @override
  String get wakeKindStopped => 'Retido porque uma pessoa parou a execução.';

  @override
  String get wakeKindAttempts => 'A entrega falhou três vezes.';

  @override
  String get wakeKindAgentDeleted => 'A conversa não existe mais.';

  @override
  String get wakeKindAgentNotDispatchable => 'A conversa filha foi fechada.';

  @override
  String get wakeKindConversationArchived => 'A conversa foi arquivada.';

  @override
  String get wakeKindPersonRemoved =>
      'A pessoa em nome de quem o despertar atua saiu do espaço de trabalho.';

  @override
  String get wakeKindBudgetBlocked => 'Um orçamento bloqueia a execução.';

  @override
  String get wakeKindTakeOver => 'Uma pessoa assumiu o worktree.';

  @override
  String get wakeKindRateCapConversation =>
      'Esta conversa iniciou 30 execuções por despertares na última hora.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Este espaço de trabalho iniciou 300 execuções por despertares na última hora.';

  @override
  String get wakeKindLiveRunNoInput =>
      'A execução ativa do agente aqui não aceita entrada.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'A execução ativa do agente aqui roda de outra forma, então este despertar inicia uma execução própria depois dela.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'A execução ativa do agente aqui atua em nome de outra pessoa, então este despertar inicia uma execução própria depois dela.';

  @override
  String get wakeKindDispatchRefused => 'A execução não pôde começar.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Nenhum sandbox está disponível para uma execução somente leitura.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'O backend deste agente não consegue manter uma execução somente leitura.';

  @override
  String get wakeKindServerStopped =>
      'Uma reinicialização do servidor interrompeu a execução.';

  @override
  String get wakeKindServerRestarted =>
      'O servidor reiniciou durante a execução de uma pessoa.';

  @override
  String get wakeKindGuardFailed => 'Uma verificação antes da entrega falhou.';

  @override
  String get wakeKindLimit =>
      'Aguardando o limite de uso do fornecedor ser redefinido.';

  @override
  String get wakeKindLimitRunLive =>
      'Aguardando a execução no limite de uso terminar.';

  @override
  String get wakeKindWakeMissed =>
      'Perdido enquanto o servidor estava fora do ar.';

  @override
  String get wakeKindPipelineRunEnded => 'A execução do pipeline terminou.';

  @override
  String get wakeKindGoalEnded => 'O objetivo terminou.';

  @override
  String get wakeKindGoalBudgetExhausted => 'O objetivo usou o orçamento.';

  @override
  String get wakeKindGoalReviewStale =>
      'O objetivo mudou desde que esta revisão foi pedida.';

  @override
  String get wakeKindGoalPaused => 'O objetivo está em pausa.';

  @override
  String get wakeKindGoalHeld => 'O objetivo está retido.';

  @override
  String get wakeKindGoalStopped => 'O objetivo foi interrompido.';

  @override
  String get wakeKindAskSettled =>
      'A pergunta que este despertar responde já foi resolvida.';

  @override
  String get wakeKindRuleEnded => 'A programação terminou.';

  @override
  String get wakeKindUnknown => 'Por um motivo que esta versão não nomeia:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count despertares aguardando',
      one: '1 despertar aguardando',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Previsto para $time';
  }

  @override
  String get wakeStripDueNow => 'Previsto agora';

  @override
  String get wakeStripHeld => 'Retido';

  @override
  String wakeStripExpires(String time) {
    return 'Expira em $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Tentativa $attempt';
  }

  @override
  String get wakeStripCancel => 'Cancelar despertar';

  @override
  String get wakeStripDeliverNow => 'Entregar agora';

  @override
  String get wakeStripResume => 'Retomar';

  @override
  String get wakeStripDismiss => 'Descartar';

  @override
  String get wakeStripResumeAll => 'Retomar todos';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Só a pessoa cuja execução é esta pode retomá-la.';

  @override
  String get wakeReceiptStarted => 'Uma execução foi iniciada.';

  @override
  String get wakeReceiptPushed => 'Entregue à execução ativa.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Ainda aguardando. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Não entregue. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Já entregue.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count despertares retomados.',
      one: '1 despertar retomado.',
      zero: 'Nada foi retomado.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Este despertar atua em nome de outra pessoa. Só ela pode entregá-lo ou retomá-lo.';

  @override
  String get wakeRefusalSettled => 'Este despertar já foi resolvido.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens retidas',
      one: '1 mensagem retida',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Enviar mensagens retidas';

  @override
  String get heldSteeringDelete => 'Excluir mensagem retida';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens retidas enviadas.',
      one: '1 mensagem retida enviada.',
      zero: 'Nenhuma mensagem estava retida.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Despertou o verificador para $countString itens aguardando',
      'unnamed':
          'Despertou o agente desta conversa para $countString itens aguardando',
      'other': 'Despertou $agent para $countString itens aguardando',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Despertou o verificador',
      'unnamed': 'Despertou o agente desta conversa',
      'other': 'Despertou $agent',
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
      'checker': 'Um despertar para o verificador não foi entregue.',
      'unnamed': 'Um despertar para o agente desta conversa não foi entregue.',
      'other': 'Um despertar para $agent não foi entregue.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Um despertar para o verificador foi perdido enquanto o servidor estava fora do ar.',
      'unnamed':
          'Um despertar para o agente desta conversa foi perdido enquanto o servidor estava fora do ar.',
      'other':
          'Um despertar para $agent foi perdido enquanto o servidor estava fora do ar.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Programação criada para o agente desta conversa.',
      'other': 'Programação criada para $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'A programação do agente desta conversa terminou.',
      'other': 'A programação de $agent terminou.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Abrir programação';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'O agente desta conversa deixou esta nota para si mesmo, com as próprias palavras:',
      'other':
          '$agent deixou esta nota para si mesmo, com as próprias palavras:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'Um lembrete que uma pessoa definiu:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Pausado no limite de uso de $provider. O limite é redefinido às $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Pausado no limite de uso de $provider. Retoma às $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Retomado após o limite de uso de $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Não está mais aguardando o limite de uso de $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Retomar';

  @override
  String get workFeedLimitParkCancel => 'Cancelar';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Estado passado ao agente desta conversa após a compactação',
      'other': 'Estado passado para $agent após a compactação',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Mostrar detalhes';

  @override
  String get workFeedHideDetails => 'Ocultar detalhes';

  @override
  String get workFeedCommandRefused => 'O comando foi recusado.';

  @override
  String get wakeRuleEndFired => 'Executou a sua única vez.';

  @override
  String get wakeRuleEndExpired => 'Chegou à data de término.';

  @override
  String get wakeRuleEndRunCap => 'Usou todas as suas execuções.';

  @override
  String get wakeRuleEndCostCap => 'Atingiu o limite de custo.';

  @override
  String get wakeRuleEndGoalEnded => 'O objetivo terminou.';

  @override
  String get wakeRuleEndCancelled => 'Foi cancelada.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'A pessoa dela saiu do espaço de trabalho.';

  @override
  String get wakeRuleEndInvalidRow =>
      'As configurações salvas não puderam ser lidas.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'O intervalo é curto demais. Escolha um maior.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Este horário é cedo demais. Escolha um mais tarde.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Esta cadeia de despertares usou suas execuções ou seu tempo.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Você não pode ler o que este monitor observaria.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Defina um término, por exemplo --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Esta conversa já tem o máximo de programações permitido.';

  @override
  String get wakeRuleRefusalInvalidWhen =>
      'Não foi possível entender o horário.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'A nota é longa demais.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'O término está longe demais.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Um limite de execuções, dias ou orçamento está fora do intervalo.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Só um loop pode escolher o próprio próximo horário.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Isso não pode ser monitorado.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Esta programação já terminou.';

  @override
  String get wakeRuleRefusalNotYours =>
      'Esta programação pertence a outra pessoa.';

  @override
  String get workRefusalUnknown => 'O servidor recusou isto:';

  @override
  String get goalRefusalAlreadyActive =>
      'Esta conversa já tem um objetivo ativo.';

  @override
  String get goalRefusalNotInReview =>
      'Este objetivo não está aguardando revisão.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'As evidências do objetivo estão incompletas.';

  @override
  String get goalRefusalClaimPending =>
      'A afirmação de que está concluído ainda está sendo verificada.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Este objetivo não tem nenhum segmento em execução.';

  @override
  String get goalRefusalNotYours =>
      'Só a pessoa que iniciou este objetivo pode fazer isso.';

  @override
  String get goalRefusalNotPaused => 'Pause o objetivo primeiro.';

  @override
  String get goalRefusalContractInvalid =>
      'O contrato do objetivo não pode ser lido.';

  @override
  String get goalRefusalCommandInvalid =>
      'Este comando /goal não pode ser lido.';

  @override
  String goalCardWorking(int segment) {
    return 'Trabalhando · segmento $segment';
  }

  @override
  String get goalCardWaiting => 'Aguardando o próximo despertar';

  @override
  String get goalCardVerifying => 'Verificando se está concluído';

  @override
  String goalCardLimitUntil(String time) {
    return 'Pausado no limite de uso · retoma às $time';
  }

  @override
  String get goalCardLimit => 'Pausado no limite de uso';

  @override
  String get goalCardPerson => 'Precisa de uma pessoa';

  @override
  String get goalCardByPerson => 'Pausado por uma pessoa';

  @override
  String get goalCardNeedsReview =>
      'Aguardando revisão: afirma que está concluído, e nada confirmou';

  @override
  String goalCardSegments(int run, int max) {
    return 'Segmento $run de $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Segmento $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent de $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time restantes';
  }

  @override
  String get goalCardOverdue => 'Passou do prazo';

  @override
  String get goalCardDoneMeans => 'Concluído quando';

  @override
  String get goalCardChecks => 'Verificações';

  @override
  String get goalCardCheckPassed => 'Aprovada';

  @override
  String goalCardCheckFailed(int code) {
    return 'Falhou · saída $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Tempo esgotado';

  @override
  String get goalCardCheckNotRerun => 'Não executada de novo: nada mudou';

  @override
  String get goalCardCheckBroken => 'Não pode executar';

  @override
  String get goalCardCheckNotRun => 'Ainda não executada';

  @override
  String get goalCardCriterionMet => 'Atendido';

  @override
  String get goalCardCriterionUnmet => 'Não atendido';

  @override
  String get goalCardCriterionCannotTell => 'Não é possível saber';

  @override
  String get goalCardVerdictPass => 'Última verificação: concluído';

  @override
  String get goalCardVerdictFail => 'Última verificação: não concluído';

  @override
  String get goalCardVerdictCannotVerify =>
      'Última verificação: não foi possível saber';

  @override
  String get goalCardConcerns => 'Preocupações';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Verificado por $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Verificado pelo próprio agente (sem verificador separado)';

  @override
  String get goalCardClosedByPerson =>
      'Encerrado por uma pessoa sem verificação aprovada';

  @override
  String get goalCardNoMachineCheck => 'Sem verificação automática';

  @override
  String get goalCardAddCheck => 'Adicionar verificação';

  @override
  String get goalCardOpen => 'Abrir objetivo';

  @override
  String get goalCardApprove => 'Aprovar conclusão';

  @override
  String get goalCardApproveTitle => 'Encerrar este objetivo como concluído?';

  @override
  String get goalCardApproveBody =>
      'Nenhuma verificação confirmou. Você o encerra com a sua palavra, e o objetivo registra que uma pessoa o encerrou sem verificação.';

  @override
  String get goalCardApproveConfirm => 'Encerrar como concluído';

  @override
  String get goalCardResumeNotYours =>
      'Retomar o objetivo ou aumentar o orçamento cabe a quem o iniciou.';

  @override
  String get goalHoldDetailStalled => 'Nenhum progresso nos últimos segmentos.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Aguardando, após segmentos sem progresso.';

  @override
  String get goalHoldDetailVerificationFailed => 'A última verificação falhou.';

  @override
  String get goalHoldDetailCannotVerify =>
      'O verificador não conseguiu saber se está concluído.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Nenhum sandbox está disponível para executar as verificações.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'O agente verificador está indisponível. Escolha outro verificador e retome.';

  @override
  String get goalHoldDetailCheckBroken =>
      'Esta verificação não pode ser executada:';

  @override
  String get goalHoldDetailWakeSkipped => 'O despertar não foi entregue.';

  @override
  String get goalHoldDetailClaimPending =>
      'A afirmação de que está concluído aguarda uma verificação.';

  @override
  String get goalHoldDetailUnanswered =>
      'Uma pergunta ou pedido de aprovação a uma pessoa ficou sem resposta.';

  @override
  String get goalHoldDetailLimitParks =>
      'Atingiu os limites de uso com muita frequência. Revise e retome.';

  @override
  String get goalHoldDetailInput => 'Aguardando uma resposta na conversa.';

  @override
  String get slashHintGoal =>
      'Trabalhe em direção a um objetivo até ele ser concluído. Opções: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Repita uma tarefa a cada intervalo ou no ritmo do agente';

  @override
  String get slashHintSchedule =>
      'Execute uma tarefa depois: em 2h, às 09:00 ou com cron';

  @override
  String get slashHintRefine =>
      'Revise o trabalho desta conversa e proponha melhorias';

  @override
  String get notifGoalCompleted => 'Objetivo concluído';

  @override
  String get notifGoalFailed => 'Objetivo falhou';

  @override
  String get notifGoalCancelled => 'Objetivo cancelado';

  @override
  String get notifGoalBudgetExhausted => 'Objetivo usou o orçamento';

  @override
  String get notifGoalNeedsReview => 'Um objetivo aguarda sua revisão';

  @override
  String get notifGoalNeedsPerson => 'Um objetivo precisa de você';

  @override
  String get notifGoalOnHold => 'Um objetivo está retido';

  @override
  String get notifWakeRuleEnded => 'Uma programação terminou';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens aguardam você',
      one: '1 item aguarda você',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count melhorias foram propostas',
      one: 'Uma melhoria foi proposta',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Uma execução de pipeline está retida no orçamento';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Gastou $spent de $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Objetivo aguarda revisão';

  @override
  String get inboxGoalNeedsPerson => 'Objetivo precisa de você';

  @override
  String get inboxImprovementProposed => 'Melhoria proposta';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Alguém já decidiu sobre esta proposta.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Esta mudança não passou em uma avaliação contra a habilidade atual, ou a habilidade mudou depois de ser medida. Execute a avaliação de novo.';

  @override
  String get improvementRefusalChangedSince =>
      'O alvo mudou desde que isto foi proposto. Rejeite e deixe o agente propor de novo.';

  @override
  String get improvementRefusalTargetMissing =>
      'O que esta proposta altera não existe mais.';

  @override
  String get improvementRefusalCampaignState =>
      'A avaliação não pode começar ou terminar no estado atual.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Esta conversa foi revisada recentemente. Tente de novo mais tarde.';

  @override
  String get improvementRefusalAdminRequired =>
      'Só um administrador do espaço de trabalho pode decidir sobre esta proposta.';

  @override
  String get improvementKindMemoryFact => 'Fato da memória';

  @override
  String get improvementKindPolicy => 'Política';

  @override
  String get improvementKindSkillEdit => 'Mudança de habilidade';

  @override
  String get improvementKindSkillNew => 'Nova habilidade';

  @override
  String get improvementScopeRepository => 'Este repositório';

  @override
  String get improvementScopeWorkspace => 'Todo o espaço de trabalho';

  @override
  String get improvementStatusProposed => 'Proposta';

  @override
  String get improvementStatusAccepted => 'Aceita';

  @override
  String get improvementStatusRejected => 'Rejeitada';

  @override
  String get improvementStatusRolledBack => 'Revertida';

  @override
  String get improvementStatusExpired => 'Expirada';

  @override
  String get improvementOperationAdd => 'Adiciona';

  @override
  String get improvementOperationReplace => 'Substitui';

  @override
  String get improvementOperationRemove => 'Remove';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Uma vez, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'A cada $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Na programação $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Quando o agente escolher, com intervalos de 1 a 60 minutos';

  @override
  String get scheduleTriggerPrChecks =>
      'Quando as verificações do pull request terminarem';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Quando as verificações de $pr terminarem';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Quando o pull request receber uma revisão ou resposta';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Quando $pr receber uma revisão ou resposta';
  }

  @override
  String get scheduleTriggerPrMerged => 'Quando o pull request for mesclado';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Quando $pr for mesclado';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Quando uma tarefa do ambiente terminar ou ele ficar pronto';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Quando o ticket $id for resolvido';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Quando a execução de pipeline $id terminar';
  }

  @override
  String get goalNextWaiting => 'Continua quando o que ele aguarda chegar.';

  @override
  String get goalNextVerifying =>
      'Quando as verificações e a revisão terminarem, ele se conclui ou continua trabalhando.';

  @override
  String get goalNextLimit => 'Retoma quando o limite de uso for redefinido.';

  @override
  String get goalNextPerson =>
      'Continua quando alguém responder à pergunta ou ao pedido de aprovação dele.';

  @override
  String get goalNextByPerson => 'Permanece em pausa até alguém retomá-lo.';

  @override
  String get goalNextNeedsReview =>
      'Aprove como concluído ou retome para continuar trabalhando.';

  @override
  String get goalNextWorking =>
      'Continua trabalhando, um segmento por vez, até estar concluído ou atingir um limite.';

  @override
  String get goalContractAddCheck => 'Adicionar verificação';

  @override
  String goalContractChecksFull(int max) {
    return 'Um objetivo tem no máximo $max verificações.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count de $max verificações';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Nome da tarefa do ambiente, como test';

  @override
  String get goalContractCheckCommandHint => 'Comando, como make test';

  @override
  String get goalContractCheckWhere => 'Onde é executado';

  @override
  String get goalContractCheckInWorktree => 'No worktree';

  @override
  String get goalContractCheckInEnvironment => 'Tarefa do ambiente';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return 'De 1 a $max segundos';
  }

  @override
  String get goalContractRemoveCheck => 'Remover verificação';

  @override
  String get goalContractDoneMeans => 'Concluído quando';

  @override
  String get goalContractDoneMeansHelp =>
      'Cada critério é uma coisa que um revisor pode confirmar.';

  @override
  String get goalContractCriterionHint =>
      'As notas de versão listam cada mudança mesclada';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'No máximo $max caracteres.';
  }

  @override
  String get goalContractRemoveCriterion => 'Remover critério';

  @override
  String get goalContractAddCriterion => 'Adicionar critério';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Um objetivo tem no máximo $max critérios.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count de $max critérios';
  }

  @override
  String get goalContractChecks => 'Verificações';

  @override
  String get goalContractChecksHelp =>
      'O servidor executa estas verificações quando o agente diz que terminou. Um objetivo sem verificação depende apenas da revisão.';

  @override
  String get goalContractBoundaries => 'Limites';

  @override
  String get goalContractBoundariesHint => 'Não altere a API pública';

  @override
  String get goalContractStopWhen => 'Pare e pergunte quando';

  @override
  String get goalContractStopWhenHint => 'Uma migração apagaria dados';

  @override
  String get goalContractEditTitle => 'Editar o que significa concluído';

  @override
  String get goalCheckerLabel => 'Verificador';

  @override
  String get goalCheckerNone => 'Sem verificador separado';

  @override
  String get goalCheckerNoneWeaker =>
      'Sem um verificador separado, o agente revisa o próprio trabalho, o que detecta menos problemas.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Por exemplo $agent: um verificador de outro fornecedor tem menos chance de compartilhar os mesmos pontos cegos.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Um verificador de outro fornecedor que o agente do objetivo tem menos chance de compartilhar os mesmos pontos cegos.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Gastou $spent de $cap.';
  }

  @override
  String get raiseCapNewCap => 'Novo limite em dólares';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Digite um valor maior que $cap.';
  }

  @override
  String get raiseCapConfirm => 'Aumentar limite';

  @override
  String goalPursuedBy(String agent) {
    return 'Conduzido por $agent';
  }

  @override
  String get goalOpenConversation => 'Abrir a conversa';

  @override
  String goalStarted(String time) {
    return 'Iniciado às $time';
  }

  @override
  String get goalStopTitle => 'Parar este objetivo?';

  @override
  String get goalStopBody =>
      'O agente deixa de trabalhar nele de vez. O trabalho feito até agora permanece na conversa.';

  @override
  String get goalRaiseBudgetTitle => 'Aumentar o orçamento e retomar';

  @override
  String get goalRaiseBudgetAction => 'Aumentar orçamento';

  @override
  String get goalSectionNow => 'Agora';

  @override
  String get goalFactSegments => 'Segmentos';

  @override
  String get goalFactMoney => 'Gasto';

  @override
  String get goalFactDeadline => 'Prazo';

  @override
  String get goalFactNoProgress => 'Sem progresso';

  @override
  String get goalNoDeadline => 'Nenhum';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, faltam $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Os últimos $count segmentos não tiveram progresso',
      one: 'O último segmento não teve progresso',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Objetivo';

  @override
  String get goalSectionContract => 'O que significa concluído';

  @override
  String get goalContractPauseFirst =>
      'Pause o objetivo para mudar o que significa concluído ou quem o verifica.';

  @override
  String get goalContractEdit => 'Editar';

  @override
  String get goalCheckerChange => 'Alterar verificador';

  @override
  String get goalContractNone =>
      'Nada escrito ainda. O agente decide quando está concluído.';

  @override
  String get goalCheckerSelf =>
      'Sem verificador separado: o agente verifica o próprio trabalho.';

  @override
  String goalCheckerIs(String agent) {
    return 'Verificado por $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'No worktree, até $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Tarefa do ambiente, até $seconds s';
  }

  @override
  String get goalSectionVerification => 'Verificação';

  @override
  String get goalNotVerifiedYet =>
      'Ainda não verificado. O agente não disse que terminou.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Rodada $round de $total, $time';
  }

  @override
  String get goalVerificationClaim => 'O que o agente afirma';

  @override
  String get goalCheckOutputTail => 'Saída (últimas linhas)';

  @override
  String goalCheckExitCode(int code) {
    return 'Aprovada · saída $code';
  }

  @override
  String get goalVerificationReview => 'Revisão';

  @override
  String get goalVerificationNoVerdict => 'Ainda sem revisão.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Programações e despertares';

  @override
  String get goalNoSchedules => 'Nenhuma programação ou despertar pendente.';

  @override
  String get goalPendingWakes => 'Despertares pendentes';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Este objetivo não existe, ou está em um espaço que você não pode abrir.';

  @override
  String get scheduleStatusActive => 'Ativa';

  @override
  String get scheduleStatusPaused => 'Em pausa';

  @override
  String get scheduleStatusEnded => 'Encerrada';

  @override
  String get scheduleWhenBusySkip =>
      'Pula um disparo enquanto o agente está ocupado';

  @override
  String get scheduleWhenBusyQueue => 'Aguarda até o agente ficar livre';

  @override
  String get scheduleDeliverRun => 'Inicia uma execução';

  @override
  String get scheduleDeliverNotify => 'Apenas notifica';

  @override
  String get scheduleNew => 'Nova programação';

  @override
  String get schedulesEmpty => 'Nenhuma programação ou monitor';

  @override
  String get schedulesEmptyHint =>
      'Os agentes as definem com /loop e /schedule, ou você pode criar uma.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Responsável: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs execuções',
      one: '1 execução',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips pulos',
      one: '1 pulo',
      zero: 'nenhum pulo',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Termina em $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Retida desde $time: a conversa foi parada. Uma mensagem nela, ou retomar os despertares retidos, a faz executar novamente.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Próximas: $times';
  }

  @override
  String get schedulesTitle => 'Programações';

  @override
  String get schedulesSubtitle =>
      'Programações, loops e monitores que despertam agentes.';

  @override
  String get scheduleWhenLabel => 'Quando dispara';

  @override
  String get scheduleWhenEvery => 'Repetidamente, a cada…';

  @override
  String get scheduleWhenCron => 'Em uma programação cron';

  @override
  String get scheduleWhenOnceIn => 'Uma vez, após…';

  @override
  String get scheduleWhenOnceAt => 'Uma vez, na próxima…';

  @override
  String get scheduleDurationLabel => 'Intervalo';

  @override
  String get scheduleDurationHelp =>
      'Use s, m, h ou d, como 30m ou 1h30m. As repetições são espaçadas em pelo menos 60 s.';

  @override
  String get scheduleDurationInvalid =>
      'Isto não é uma duração, como 30m ou 2h.';

  @override
  String get scheduleHour => 'Hora';

  @override
  String get scheduleMinute => 'Minuto';

  @override
  String get scheduleCronLabel => 'Cron (minuto hora dia mês dia da semana)';

  @override
  String get scheduleCronInvalid =>
      'Isto não é um cron de cinco campos que dispara.';

  @override
  String get scheduleTimeInvalid =>
      'Não é um horário futuro, como 09:00 ou 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return 'De 1 a $max dias.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option não é uma opção.';
  }

  @override
  String get scheduleLimits => 'Limites';

  @override
  String get schedulePresetWeekdays => 'Dias úteis às 09:00';

  @override
  String get schedulePresetDaily => 'Todos os dias às 09:00';

  @override
  String get schedulePresetHourly => 'A cada hora, em ponto';

  @override
  String get scheduleZoneLabel => 'Fuso horário';

  @override
  String get scheduleZoneHelp =>
      'Vazio significa o fuso do espaço de trabalho.';

  @override
  String get scheduleZoneInvalid =>
      'Isto não é um fuso horário, como Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Nova programação';

  @override
  String get scheduleSpaceLabel => 'Espaço';

  @override
  String get scheduleSpaceHint => 'Escolha um espaço';

  @override
  String get scheduleConversationLabel => 'Conversa';

  @override
  String get scheduleConversationHint => 'Escolha uma conversa';

  @override
  String get scheduleNoteLabel => 'Com o que cada execução começa';

  @override
  String get scheduleNoteHint =>
      'Resuma o que mudou durante a noite e sinalize o que está bloqueado.';

  @override
  String get scheduleExpiresInDays => 'Termina após (dias)';

  @override
  String get scheduleExpiresInDaysHelp => 'Vazio: 30 dias, no máximo 365.';

  @override
  String get scheduleMaxRuns => 'Limite de execuções';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Vazio: sem limite, no máximo $max.';
  }

  @override
  String get scheduleCostCap => 'Limite de custo (dólares)';

  @override
  String get scheduleCostCapHelp => 'Vazio: o padrão do espaço de trabalho.';

  @override
  String get scheduleWhenBusyLabel => 'Se o agente estiver ocupado';

  @override
  String get scheduleWhenBusyDefault => 'O padrão para este tipo';

  @override
  String get scheduleDeliverLabel => 'Cada disparo';

  @override
  String get scheduleCreate => 'Criar programação';

  @override
  String get scheduleExtendTitle => 'Estender esta programação';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Ela termina em $current. Pode durar até $latest no máximo.';
  }

  @override
  String get scheduleExtendDays => 'Adicionar dias';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Pode terminar em $latest no máximo.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return 'De 1 a $max execuções.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Pelo menos 1 dólar e no máximo $max.';
  }

  @override
  String get scheduleExtend => 'Estender';

  @override
  String get scheduleRemoveTitle => 'Remover esta programação?';

  @override
  String get scheduleDeleteTitle => 'Excluir esta programação?';

  @override
  String get scheduleRemoveBody =>
      'Ela sai da lista. Suas execuções permanecem na conversa.';

  @override
  String get scheduleDeleteBody =>
      'Ela para de disparar de vez. Suas execuções permanecem na conversa.';

  @override
  String get scheduleRemove => 'Remover';

  @override
  String get scheduleDelete => 'Excluir';

  @override
  String get scheduleOwnerOnly =>
      'Só o responsável pode retomá-la ou estendê-la.';

  @override
  String get schedulesBackToList => 'Todas as programações';

  @override
  String get scheduleNoteByAgent => 'Nota, escrita pelo agente';

  @override
  String get scheduleNoteByPerson => 'Nota, escrita por uma pessoa';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Nota, editada por último por $name';
  }

  @override
  String get scheduleNoNote => 'Sem nota.';

  @override
  String get schedulePause => 'Pausar';

  @override
  String get scheduleResume => 'Retomar';

  @override
  String get scheduleOpenChainRoot =>
      'Abrir a primeira programação desta cadeia';

  @override
  String get scheduleSectionFacts => 'Detalhes';

  @override
  String get scheduleFactConversation => 'Em';

  @override
  String get scheduleConversationUnknown =>
      'Uma conversa que você pode não ver';

  @override
  String get scheduleFactOwner => 'Responsável';

  @override
  String get scheduleNoOwner => 'Ninguém';

  @override
  String get scheduleFactNextFires => 'Próximos disparos';

  @override
  String get scheduleFactNext => 'Próximo disparo';

  @override
  String get scheduleFactHeld => 'Retida';

  @override
  String get scheduleFactLast => 'Último disparo';

  @override
  String get scheduleFactRuns => 'Execuções';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count execuções, sem limite',
      one: '1 execução, sem limite',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count de $max execuções';
  }

  @override
  String get scheduleFactSkips => 'Pulos';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disparos pulados',
      one: '1 disparo pulado',
      zero: 'Nenhum',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Gasto';

  @override
  String get scheduleFactEnds => 'Termina';

  @override
  String get scheduleFactWhenBusy => 'Se o agente estiver ocupado';

  @override
  String get scheduleFactDeliver => 'Cada disparo';

  @override
  String get scheduleFactChain => 'Cadeia';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs execuções restantes',
      one: '1 execução restante',
    );
    return '$_temp0 na cadeia, que termina em $time';
  }

  @override
  String get scheduleFactCreated => 'Criada';

  @override
  String get scheduleSectionHistory => 'Despertares e execuções recentes';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Aguardando início';

  @override
  String get scheduleRunRunning => 'Em execução';

  @override
  String get scheduleRunCompleted => 'Concluída';

  @override
  String get scheduleRunFailed => 'Falhou';

  @override
  String get scheduleNotFound =>
      'Esta programação não existe, ou está em um espaço que você não pode abrir.';

  @override
  String get improvementCampaignTitle => 'Executar uma avaliação';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Cada tarefa roda $repetitions vezes',
      one: 'Cada tarefa roda uma vez',
    );
    return '$_temp0 com a habilidade atual e com a mudança. Gasta no máximo $budget, cobrado deste espaço de trabalho.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'A avaliação roda o conjunto de tarefas com a habilidade atual e com a mudança, até o orçamento que você definir.';

  @override
  String get improvementCampaignUnavailable =>
      'As avaliações não podem ser executadas neste servidor agora.';

  @override
  String get improvementCampaignCorpus => 'Conjunto de tarefas';

  @override
  String get improvementCampaignProvider => 'Fornecedor';

  @override
  String get improvementCampaignModel => 'Modelo';

  @override
  String get improvementCampaignRepetitions => 'Execuções por tarefa';

  @override
  String get improvementCampaignBudget => 'Orçamento (dólares)';

  @override
  String improvementCampaignRange(int max) {
    return 'De 1 a $max.';
  }

  @override
  String get improvementCampaignStart => 'Iniciar avaliação';

  @override
  String get improvementRollbackTitle => 'Reverter esta mudança?';

  @override
  String get improvementRollbackBody =>
      'O texto que ela substituiu volta, desde que ninguém o tenha alterado desde então.';

  @override
  String get improvementRollback => 'Reverter';

  @override
  String get improvementRolledBackDone => 'Revertida.';

  @override
  String get improvementNeedsAdmin =>
      'Só um administrador do espaço de trabalho pode decidir sobre esta: ela altera uma habilidade ou uma política do espaço inteiro.';

  @override
  String get improvementAdminDecides =>
      'Como administrador, você decide sobre esta: ela altera uma habilidade ou uma política do espaço inteiro.';

  @override
  String get improvementNeedsCampaign =>
      'Execute uma avaliação aprovada antes de aceitar esta mudança de habilidade.';

  @override
  String get improvementsBackToList => 'Todas as melhorias';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Aceitar';

  @override
  String get improvementAcceptedDone => 'Aceita.';

  @override
  String get improvementReject => 'Rejeitar';

  @override
  String get improvementRejectedDone => 'Rejeitada.';

  @override
  String get improvementRunEvaluation => 'Executar avaliação';

  @override
  String get improvementSectionChange => 'O que muda';

  @override
  String get improvementTarget => 'Alvo';

  @override
  String improvementScopeLine(String scope) {
    return 'Aplica-se a: $scope';
  }

  @override
  String get improvementNewText => 'Texto novo';

  @override
  String get improvementRemovedText => 'Texto removido';

  @override
  String get improvementExpected => 'Efeito esperado';

  @override
  String get improvementSectionEvidence => 'Evidências e decisão';

  @override
  String get improvementNoEvidence => 'Nenhuma evidência anexada.';

  @override
  String get improvementEvidenceRuns => 'Execuções';

  @override
  String get improvementEvidenceMessages => 'Mensagens';

  @override
  String improvementOpenMessage(int index) {
    return 'Mensagem $index';
  }

  @override
  String get improvementEvidenceChecks => 'Resultados das verificações';

  @override
  String get improvementEvaluation => 'Avaliação';

  @override
  String get improvementCampaignNone => 'Ainda não avaliada.';

  @override
  String get improvementCampaignRunning => 'A avaliação está em execução.';

  @override
  String get improvementCampaignPassed =>
      'A avaliação foi aprovada: rodou por completo e a mudança resolveu pelo menos tantas execuções quanto a habilidade atual, o que não prova que ela é melhor. Pode ser aceita.';

  @override
  String get improvementCampaignFailed =>
      'A avaliação não foi aprovada, ou a habilidade mudou depois de ser medida. Execute de novo, ou rejeite a mudança.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status por $name, $time';
  }

  @override
  String get improvementSomeone => 'alguém';

  @override
  String improvementExpires(String time) {
    return 'Expira em $time, a menos que alguém decida.';
  }

  @override
  String get improvementOpenApplied => 'Abrir o que foi alterado';

  @override
  String get improvementsTitle => 'Melhorias';

  @override
  String get improvementsSubtitle =>
      'Mudanças que os agentes propuseram para suas memórias, notas, políticas e habilidades.';

  @override
  String get improvementsEmpty => 'Nenhuma proposta';

  @override
  String get improvementsEmptyHint =>
      'Os agentes propõem melhorias depois de revisar o trabalho, por exemplo com /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Um administrador decide';

  @override
  String get improvementNotFound =>
      'Esta proposta não existe, ou está em um espaço que você não pode abrir.';

  @override
  String get dispatchSettingsTitle => 'Programações';

  @override
  String get dispatchLimitsLabel => 'Limites de programação';

  @override
  String get dispatchLimitsSubtitle =>
      'Limites de quantas programações e monitores os agentes podem manter, e seus padrões.';

  @override
  String dispatchLimitRange(int max) {
    return 'De 1 a $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Por conversa';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Programações ativas ou em pausa que uma conversa pode manter.';

  @override
  String get dispatchLimitPerWorkspace => 'No espaço de trabalho';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Programações ativas ou em pausa em todo o espaço de trabalho.';

  @override
  String get dispatchLimitCostCap => 'Limite de custo padrão (dólares)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Quanto uma programação pode gastar no total quando não define um limite próprio.';

  @override
  String get dispatchLimitZone => 'Fuso horário';

  @override
  String get dispatchLimitZoneHelp =>
      'O fuso em que uma programação cron é lida quando não informa um, e o fuso do resumo diário.';

  @override
  String get dispatchUnattendedLabel => 'Quando ninguém responde';

  @override
  String get dispatchUnattendedSubtitle =>
      'Por quanto tempo uma execução iniciada pelo servidor espera por uma pessoa, e quando sai o resumo diário do que aguarda.';

  @override
  String get dispatchUnattendedExpiry => 'Pedidos aguardam (horas)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Depois disso, uma aprovação conta como negada e uma pergunta como sem resposta. Objetivos configurados para responder às próprias perguntas fazem isso após 10 minutos.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return 'De $min a $max horas';
  }

  @override
  String get dispatchDigestHour => 'Resumo diário às (hora)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'Em $zone, o fuso horário acima.';
  }

  @override
  String get dispatchDigestHourRange => '0 a 23';

  @override
  String get goalRecordCrumb => 'Objetivo';

  @override
  String get goalNodeNeedsObjective => 'Escreva o objetivo.';

  @override
  String get goalNodeContractInvalid =>
      'O contrato tem um campo acima do limite; ele não é salvo até ser corrigido.';

  @override
  String get goalNodeBudget => 'Orçamento (dólares)';

  @override
  String get goalNodeBudgetHelp =>
      'O máximo que o objetivo pode gastar. Quando acabar, o objetivo fica retido para uma pessoa.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Obrigatório: mais de 0, até $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Limite de segmentos';

  @override
  String get goalNodeMaxRunsHelp =>
      'Opcional. O máximo de segmentos (execuções do agente) que o objetivo pode usar.';

  @override
  String get goalNodeDeadline => 'Prazo (horas)';

  @override
  String get goalNodeDeadlineHelp =>
      'Opcional. Horas a partir de quando a etapa inicia o objetivo.';

  @override
  String goalNodeRange(int max) {
    return 'De 1 a $max, ou vazio.';
  }

  @override
  String get goalNodeContract => 'Contrato';

  @override
  String get goalNodeContractHelp =>
      'O que significa concluído: critérios que o revisor verifica e comandos que precisam passar.';

  @override
  String get nodeConfigObjective => 'Objetivo';

  @override
  String pipelineRunGoalStep(String step) {
    return 'A etapa $step conduz um objetivo';
  }

  @override
  String get pipelineRunOpenGoal => 'Abrir objetivo';

  @override
  String get pipelineRunHeldBudget =>
      'Esta execução está retida: atingiu o limite de custo.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Esta execução está retida ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Gastou $spent de $cap. Aumente o limite e a execução continua.';
  }

  @override
  String get pipelineRunRaiseCap => 'Aumentar limite';

  @override
  String get pipelineRunRaiseCapTitle =>
      'Aumentar o limite de custo da execução';

  @override
  String get pipelineRunCapRaised =>
      'Limite aumentado. A execução continua em breve.';

  @override
  String get goalLaunchChecks => 'Verificações';

  @override
  String get goalLaunchChecksHelp =>
      'Comandos que precisam passar antes de o objetivo poder terminar. Opcional.';

  @override
  String get goalLaunchFresh => 'Iniciar cada segmento do zero';

  @override
  String get goalLaunchFreshHelp =>
      'Cada execução começa sem o histórico da conversa, apenas com o objetivo e suas notas.';

  @override
  String get goalLaunchAssume =>
      'Responder às próprias perguntas quando ninguém responde';

  @override
  String get goalLaunchAssumeHelp =>
      'Após 10 minutos sem resposta, o agente declara sua suposição e segue em frente, se as condições de parada permitirem.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Retomado às $time após o limite de uso de $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Cancelado às $time. Não foi retomado após o limite de uso de $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Expirou às $time sem ser retomado após o limite de uso de $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Não retomado após o limite de uso de $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'O comando /$command foi recusado.';
  }

  @override
  String get improvementRefusalQueued =>
      'Uma revisão desta conversa já está aguardando para rodar.';

  @override
  String get workRefusalWakeQueueFull =>
      'Já há despertares demais aguardando aqui. Tente de novo quando alguns tiverem rodado.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person aumentou o limite de gasto da execução de $oldCap para $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Uma pessoa';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Uma mudança aceita na habilidade $skill não pôde ser concluída, porque a habilidade mudou nesse meio-tempo. A proposta foi revertida.';
  }

  @override
  String get workFeedOpenImprovement => 'Abrir melhoria';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens retidas no limite de uso',
      one: '1 mensagem retida no limite de uso',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Elas são enviadas quando a pessoa para quem a execução trabalha a retomar. Se não for retomada em até 7 dias após a redefinição, ficam retidas para essa pessoa.';

  @override
  String get wakeKindRuleFolded =>
      'Um evento posterior do mesmo monitor ocupou o seu lugar.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Aguardando o que ele preparou · verifica de novo até $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Digite no máximo $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'O limite agora é $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Programado';

  @override
  String get scheduleWakeReasonWatch => 'Monitor';

  @override
  String get scheduleWakeReasonLimitReset => 'Após um limite de uso';

  @override
  String get scheduleWakeStatePending => 'Aguardando';

  @override
  String get scheduleWakeStateHeld => 'Retido';

  @override
  String get scheduleWakeStateClaimed => 'Iniciando';

  @override
  String get scheduleWakeStateDelivered => 'Entregue';

  @override
  String get scheduleWakeStateSkipped => 'Pulado';

  @override
  String get scheduleWakeStateExpired => 'Expirado';

  @override
  String get scheduleWakeStateCancelled => 'Cancelado';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'saída $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos',
      one: '1 evento',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Nenhum despertar ainda.';

  @override
  String get scheduleWakesOlder => 'Mostrar anteriores';

  @override
  String get improvementCandidateStaged =>
      'A habilidade proposta fica guardada como uma revisão separada. Avaliá-la deixa a habilidade ativa sem alteração; ela só muda quando a proposta for aceita.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Continua quando o que ele aguarda chegar, ou verifica de novo às $time se nada chegar.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Mensagens que uma pausa por limite de uso retém não podem ser enviadas manualmente enquanto ela aguarda.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Mensagens que uma pausa por limite de uso retém não podem ser enviadas manualmente enquanto ela aguarda. O limite é redefinido às $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'O limite é redefinido às $time. Elas são enviadas quando a pessoa para quem a execução trabalha a retomar.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'De $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'De outra pessoa';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Só a pessoa que escreveu uma mensagem retida pode enviá-la.';

  @override
  String get steeringRefusalNotYours =>
      'Estas mensagens retidas são de outra pessoa. Só quem escreveu uma delas pode enviá-la.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'Em $pairedRuns execuções pareadas',
      one: 'Em 1 execução pareada',
    );
    return '$_temp0, a mudança resolveu $candidateSolved e a habilidade atual resolveu $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas tiveram pior resultado com a mudança.',
      one: '1 tarefa teve pior resultado com a mudança.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas custaram mais com a mudança.',
      one: '1 tarefa custou mais com a mudança.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count execuções tiveram erro de harness.',
      one: '1 execução teve um erro de harness.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'A avaliação não rodou por completo.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Expira em $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person pausou a programação do agente desta conversa.',
      'other': '$person pausou a programação de $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Somente a pessoa que iniciou a execução do pipeline pode aprovar a conclusão deste objetivo.';

  @override
  String get goalCardObjective => 'O objetivo';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent de $cap, contando cada programação da sua cadeia';
  }

  @override
  String get ccLoading => 'Carregando';

  @override
  String get ccProgress => 'Progresso';

  @override
  String get ccBreadcrumb => 'Trilha de navegação';

  @override
  String get ccDialog => 'Caixa de diálogo';

  @override
  String get ccResize => 'Redimensionar';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (não verificado)';
  }

  @override
  String prRowSelect(String title) {
    return 'Selecionar $title';
  }

  @override
  String get prTableSelectAll => 'Selecionar todos os pull requests';

  @override
  String get generalSectionWakes => 'Despertares';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count despertares',
      one: '1 despertar',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count retidos',
      one: '1 retido',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Acordado por $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count achados',
      one: '1 achado',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bugs',
      one: '1 bug',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count em aberto';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status por $actor';
  }

  @override
  String get documents => 'Documentos';

  @override
  String get documentsRecent => 'Recentes';

  @override
  String get documentsMine => 'Meus documentos';

  @override
  String get documentsSharedWithMe => 'Compartilhados comigo';

  @override
  String get documentsRecentlyDeleted => 'Excluídos recentemente';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Novo documento';

  @override
  String get documentsNewCanvas => 'Nova tela';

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
  String get documentsPinned => 'Fixados';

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
  String get documentShare => 'Compartilhar';

  @override
  String get documentShareMenu => 'Compartilhar…';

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
  String get documentDelete => 'Excluir';

  @override
  String get documentRestore => 'Restaurar';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Editar';

  @override
  String get documentEditorSplit => 'Dividir';

  @override
  String get documentEditorPreview => 'Pré-visualização';

  @override
  String get documentSaving => 'Salvando…';

  @override
  String get documentSaved => 'Salvo';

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
  String get documentCanvasToolSelect => 'Selecionar';

  @override
  String get documentCanvasToolHand => 'Mão';

  @override
  String get documentCanvasToolDraw => 'Desenhar';

  @override
  String get documentCanvasToolEraser => 'Borracha';

  @override
  String get documentCanvasToolArrow => 'Seta';

  @override
  String get documentCanvasToolText => 'Texto';

  @override
  String get documentCanvasToolRectangle => 'Retângulo';

  @override
  String get documentCanvasToolEllipse => 'Elipse';

  @override
  String get documentCanvasToolDiamond => 'Losango';

  @override
  String get documentCanvasToolLine => 'Linha';

  @override
  String get documentCanvasToolLaser => 'Ponteiro laser';

  @override
  String get documentCanvasToolFill => 'Preenchimento';

  @override
  String get documentCanvasToolEmbed => 'Incorporação';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name é grande demais. O quadro aceita arquivos de até $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviando $count arquivos',
      one: 'Enviando $count arquivo',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos enviados',
      one: '$count arquivo enviado',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent de $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Aguardando';

  @override
  String get documentCanvasUploadPaused => 'Pausado';

  @override
  String get documentCanvasUploadPause => 'Pausar envio';

  @override
  String get documentCanvasUploadResume => 'Retomar envio';

  @override
  String get documentCanvasUploadCancel => 'Cancelar envio';

  @override
  String get documentCanvasToolLock =>
      'Manter a ferramenta ativa após desenhar';

  @override
  String get documentCanvasMoreTools => 'Mais ferramentas';

  @override
  String get documentCanvasMoreActions => 'Mais ações';

  @override
  String get documentCanvasStyle => 'Estilo';

  @override
  String get documentCanvasOrder => 'Ordem';

  @override
  String get documentCanvasBringToFront => 'Trazer para frente';

  @override
  String get documentCanvasBringForward => 'Avançar uma camada';

  @override
  String get documentCanvasSendBackward => 'Recuar uma camada';

  @override
  String get documentCanvasSendToBack => 'Enviar para trás';

  @override
  String get documentCanvasAlign => 'Alinhar';

  @override
  String get documentCanvasAlignLeft => 'Alinhar à esquerda';

  @override
  String get documentCanvasAlignCenterHorizontal =>
      'Centralizar horizontalmente';

  @override
  String get documentCanvasAlignRight => 'Alinhar à direita';

  @override
  String get documentCanvasAlignTop => 'Alinhar ao topo';

  @override
  String get documentCanvasAlignCenterVertical => 'Centralizar verticalmente';

  @override
  String get documentCanvasAlignBottom => 'Alinhar à base';

  @override
  String get documentCanvasDistributeHorizontal => 'Distribuir horizontalmente';

  @override
  String get documentCanvasDistributeVertical => 'Distribuir verticalmente';

  @override
  String get documentCanvasGroup => 'Agrupar';

  @override
  String get documentCanvasUngroup => 'Desagrupar';

  @override
  String get documentCanvasLink => 'Link';

  @override
  String get documentCanvasLock => 'Bloquear';

  @override
  String get documentCanvasUnlock => 'Desbloquear';

  @override
  String get documentCanvasStrokeColor => 'Cor do traço';

  @override
  String get documentCanvasBackgroundColor => 'Cor de fundo';

  @override
  String get documentCanvasColorTransparent => 'Transparente';

  @override
  String get documentCanvasOpacity => 'Opacidade';

  @override
  String get documentCanvasSolid => 'Sólido';

  @override
  String get documentCanvasStrokeWidth => 'Espessura do traço';

  @override
  String get documentCanvasWidthThin => 'Fina';

  @override
  String get documentCanvasWidthMedium => 'Média';

  @override
  String get documentCanvasWidthBold => 'Grossa';

  @override
  String get documentCanvasWidthExtraBold => 'Extragrossa';

  @override
  String get documentCanvasStrokeStyle => 'Estilo do traço';

  @override
  String get documentCanvasStrokeDashed => 'Tracejado';

  @override
  String get documentCanvasStrokeDotted => 'Pontilhado';

  @override
  String get documentCanvasEdges => 'Cantos';

  @override
  String get documentCanvasSharp => 'Pontiagudos';

  @override
  String get documentCanvasRound => 'Arredondados';

  @override
  String get documentCanvasArrowType => 'Tipo de seta';

  @override
  String get documentCanvasArrowSharpElbow => 'Cotovelo reto';

  @override
  String get documentCanvasArrowheadStart => 'Ponta inicial';

  @override
  String get documentCanvasArrowheadEnd => 'Ponta final';

  @override
  String get documentCanvasArrowheadNone => 'Nenhuma';

  @override
  String get documentCanvasArrowheadBar => 'Barra';

  @override
  String get documentCanvasArrowheadDot => 'Ponto';

  @override
  String get documentCanvasArrowheadTriangle => 'Triângulo';

  @override
  String get documentCanvasFont => 'Fonte';

  @override
  String get documentCanvasFontNormal => 'Normal';

  @override
  String get documentCanvasFontCode => 'Código';

  @override
  String get documentCanvasFontSize => 'Tamanho da fonte';

  @override
  String get documentCanvasSizeSmall => 'Pequeno';

  @override
  String get documentCanvasSizeMedium => 'Médio';

  @override
  String get documentCanvasSizeLarge => 'Grande';

  @override
  String get documentCanvasSizeExtraLarge => 'Extragrande';

  @override
  String get documentCanvasTextAlign => 'Alinhamento do texto';

  @override
  String get documentCanvasTextAlignCenter => 'Centralizar';

  @override
  String get documentCanvasTextAlignMiddle => 'Meio';

  @override
  String get documentCanvasLinkEdit => 'Editar link';

  @override
  String get documentCanvasFindHint => 'Pesquisar no quadro';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current de $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Nenhum resultado';

  @override
  String get documentCanvasFindPrevious => 'Resultado anterior';

  @override
  String get documentCanvasFindNext => 'Próximo resultado';

  @override
  String get documentCanvasMinimap => 'Minimapa';

  @override
  String get documentCanvasMinimapShow => 'Mostrar minimapa';

  @override
  String get documentCanvasMinimapHide => 'Ocultar minimapa';

  @override
  String get documentCanvasExitZenMode => 'Sair do modo zen';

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
  String get documentRoleOwner => 'Proprietário';

  @override
  String get documentRoleEditor => 'Editor';

  @override
  String get documentRoleViewer => 'Leitor';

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
      'Este documento foi alterado em outro lugar enquanto você editava. Escolha qual versão manter.';

  @override
  String get documentConflictKeepMine => 'Manter minha versão';

  @override
  String get documentConflictLoadLatest => 'Carregar a versão mais recente';

  @override
  String get documentSaveFailed => 'Não salvo';

  @override
  String documentBlockHeading(int level) {
    return 'Título $level';
  }

  @override
  String get documentBlockCallout => 'Destaque';

  @override
  String get documentImagesFileType => 'Imagens';

  @override
  String get documentIconFileText => 'Documento';

  @override
  String get documentIconWorkflow => 'Fluxo';

  @override
  String get documentIconRocket => 'Lançamento';

  @override
  String get documentIconLayers => 'Arquitetura';

  @override
  String get documentIconCode => 'Código';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Processamento';

  @override
  String get documentIconNetwork => 'Rede';

  @override
  String get documentIconBug => 'Bug';

  @override
  String get documentIconShield => 'Segurança';

  @override
  String get documentIconKeyRound => 'Chaves';

  @override
  String get documentIconCompass => 'Roadmap';

  @override
  String get documentIconBookMarked => 'Manual';

  @override
  String get documentIconNotebookText => 'Anotações';

  @override
  String get documentIconLightbulb => 'Ideia';

  @override
  String get documentIconSparkles => 'IA';

  @override
  String get documentIconBot => 'Agente';

  @override
  String get documentIconTarget => 'Meta';

  @override
  String get documentIconFlag => 'Marco';

  @override
  String get documentIconFlame => 'Em alta';

  @override
  String get documentIconTrophy => 'Conquista';

  @override
  String get documentIconUsers => 'Equipe';

  @override
  String get documentIconFolder => 'Coleção';

  @override
  String get documentIconGlobe => 'Público';

  @override
  String get triggerEventReviewBecameStale => 'Revisão desatualizada';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Novos commits invalidaram uma revisão de PR ativa.';

  @override
  String get reviewSeverityCritical => 'Crítica';

  @override
  String get reviewSeverityMajor => 'Grave';

  @override
  String get reviewSeverityMinor => 'Menor';

  @override
  String get reviewSeverityTrivial => 'Trivial';

  @override
  String get reviewSeverityInfo => 'Info';

  @override
  String get reviewVerdictShip => 'Aprovar';

  @override
  String get reviewVerdictHold => 'Aguardar';

  @override
  String get reviewVerdictBlock => 'Bloquear';

  @override
  String get reviewSuggestedChange => 'Alteração sugerida';

  @override
  String get reviewFilters => 'Filtros';

  @override
  String get reviewClearFilters => 'Limpar';

  @override
  String get reviewFindingReply => 'Responder';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Recursos que você pode testar antes de ficarem prontos. Cada um mostra o que acontece com o seu trabalho enquanto estiver desligado.';

  @override
  String get settingsLabsEmptyTitle => 'Nada para testar no momento';

  @override
  String get settingsLabsEmptyDescription =>
      'Um recurso que ainda está em teste aparece aqui, com a própria chave. Tudo nesta versão já está ativado para todos.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Manutenção';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnósticos e privacidade, backups e o build que este servidor executa.';

  @override
  String settingsChangedCount(int count) {
    return '$count alterados';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Restaurar padrões do dispositivo';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Restaurar padrões do dispositivo?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Restaurar padrões';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Todas as configurações aqui já estão nos padrões.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'O sandboxing volta a ser ativado com o backend escolhido automaticamente, o computador permanece acordado enquanto os agentes trabalham e o registro de logs é desligado. A geração de relatórios de falhas e o compartilhamento de diffs continuam como você configurou. Só este dispositivo é alterado.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'O ícone da bandeja volta a aparecer, fechar a janela mantém o app em execução e a abertura no login abre a janela. A configuração de abrir o app ao fazer login não é alterada. Só este dispositivo é alterado.';

  @override
  String get settingsDesktopAppOnly => 'Disponível no app de desktop.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Instale a libmpv neste computador e reinicie o app para escolher onde o som é reproduzido.';

  @override
  String get settingsUpdatesComeWithSite =>
      'O navegador executa a versão que este site oferece, então as atualizações chegam quando o site é atualizado.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'O bloqueio de conteúdo funciona no leitor integrado do app de desktop.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'O leitor integrado não está disponível aqui. Os artigos abrem no seu navegador.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Ative o bloqueio de anúncios e rastreadores para usar listas de filtros.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Ative o bloqueio de anúncios e rastreadores para escolher sites confiáveis.';

  @override
  String get notificationsOffSoundReason =>
      'Ative as notificações para escolher um som.';

  @override
  String get notificationsOffScheduleReason =>
      'Ative as notificações para definir quando elas chegam.';

  @override
  String get notificationsOffEventsReason =>
      'Ative as notificações para escolher quais eventos devem avisar você.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted de $total silenciados';
  }

  @override
  String get notificationsQuietHoursWindow => 'Horário';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Início e fim, no formato de 24 horas.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Somente um administrador do workspace pode convidar membros.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Adicione uma segunda conta para configurar o rodízio.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Ative o sandboxing para escolher um backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request pronto para revisão';

  @override
  String get settingsPreviewSampleBody =>
      'Dois agentes concluíram as alterações e todas as verificações passaram.';

  @override
  String get settingsPreviewSampleCaption => 'Aguardando um revisor';

  @override
  String get settingsSearchHint => 'Pesquisar configurações';

  @override
  String settingsSearchNoResults(String query) {
    return 'Nenhuma configuração corresponde a “$query”.';
  }

  @override
  String get settingsSearchClear => 'Limpar pesquisa';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Confirmar alterações preparadas';

  @override
  String get scmMenuCommitAll => 'Confirmar todas as alterações';

  @override
  String get scmMenuUndoLastCommit => 'Desfazer último commit';

  @override
  String get scmMenuAmend => 'Emendar';

  @override
  String get scmMenuAmendStaged => 'Emendar com alterações preparadas';

  @override
  String get scmMenuAmendAll => 'Emendar com todas as alterações';

  @override
  String get scmMenuCopyPatch => 'Copiar como patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Sincronizar';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Ramo';

  @override
  String get scmMenuMerge => 'Mesclar…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Criar…';

  @override
  String get scmMenuRename => 'Renomear…';

  @override
  String get scmMenuDelete => 'Excluir…';

  @override
  String get scmMenuDeleteRemote => 'Excluir no remoto…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (incluir não rastreados)';

  @override
  String get scmMenuStashStaged => 'Stash das alterações preparadas';

  @override
  String get scmMenuStashApplyLatest => 'Aplicar o mais recente';

  @override
  String get scmMenuStashApply => 'Aplicar…';

  @override
  String get scmMenuStashPopLatest => 'Pop do mais recente';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Remover…';

  @override
  String get scmMenuStashDropAll => 'Remover todos…';

  @override
  String get scmPickMergeBranch => 'Selecione um ramo para mesclar';

  @override
  String get scmPickRebaseBranch => 'Selecione um ramo para fazer rebase';

  @override
  String get scmRenameBranchTitle => 'Renomear ramo';

  @override
  String get scmPickDeleteBranch => 'Selecione um ramo para excluir';

  @override
  String get scmPickDeleteRemoteBranch =>
      'Selecione um ramo remoto para excluir';

  @override
  String get scmCreateTagTitle => 'Criar etiqueta';

  @override
  String get scmTagName => 'Nome da etiqueta';

  @override
  String get scmTagMessage => 'Mensagem (opcional)';

  @override
  String get scmPickDeleteTag => 'Selecione uma etiqueta para excluir';

  @override
  String get scmPickDeleteRemoteTag =>
      'Selecione uma etiqueta para excluir no remoto';

  @override
  String get scmPickStashApply => 'Selecione um stash para aplicar';

  @override
  String get scmPickStashPop => 'Selecione um stash para pop';

  @override
  String get scmPickStashDrop => 'Selecione um stash para remover';

  @override
  String get scmNoStashes => 'Nenhum stash';

  @override
  String get scmNothingToPick => 'Nada para escolher';

  @override
  String get scmDeleteUnmergedTitle => 'Excluir ramo não mesclado?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ tem commits que não estão em nenhum outro ramo. Excluí-lo faz perdê-los.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Excluir ramo no remoto?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ é removido do remoto para todos.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Excluir etiqueta no remoto?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ é removida do remoto para todos.';
  }

  @override
  String get scmDropStashTitle => 'Remover stash?';

  @override
  String get scmDropStashBody => 'As alterações deste stash serão perdidas.';

  @override
  String get scmDropAllStashesTitle => 'Remover todos os stashes?';

  @override
  String get scmDropAllStashesBody =>
      'As alterações de todos os stashes deste checkout serão perdidas.';

  @override
  String get scmDrop => 'Remover';

  @override
  String get scmPulled => 'Pull concluído';

  @override
  String get scmUpToDate => 'Já está atualizado';

  @override
  String get scmPullFailed => 'Falha no pull';

  @override
  String get scmFetched => 'Fetch concluído';

  @override
  String get scmCommitUndone => 'Último commit desfeito';

  @override
  String scmMerged(String ref) {
    return 'Mesclado em ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebase feito sobre ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Renomeado para ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return '⁨$branch⁩ excluído';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return '⁨$branch⁩ excluído no remoto';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Etiqueta ⁨$tag⁩ criada';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Etiqueta ⁨$tag⁩ excluída';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Etiqueta ⁨$tag⁩ excluída no remoto';
  }

  @override
  String get scmStashed => 'Stash criado';

  @override
  String get scmStashApplied => 'Stash aplicado';

  @override
  String get scmStashDropped => 'Stash removido';

  @override
  String get scmStashesDropped => 'Todos os stashes removidos';

  @override
  String get scmStashConflict =>
      'Aplicado com conflitos. Resolva-os nos arquivos. O stash foi mantido.';

  @override
  String get scmCommitMessageNeeded => 'Digite primeiro a mensagem do commit';

  @override
  String get scmNoPatch => 'Nenhuma alteração para copiar';

  @override
  String get scmActionFailed => 'O Git não conseguiu fazer isso';

  @override
  String get scmRefusalNoWorktree =>
      'Este space não tem um checkout do repositório';

  @override
  String get scmRefusalDetached => 'Faça checkout de um ramo primeiro';

  @override
  String get scmRefusalInvalidName => 'Esse nome não é válido';

  @override
  String get scmRefusalUnknownRef => 'Não existe mais';

  @override
  String get scmRefusalExists => 'Esse nome já está em uso';

  @override
  String get scmRefusalDirty => 'Confirme ou descarte as alterações primeiro';

  @override
  String get scmRefusalConflict =>
      'Causaria um conflito, então nada foi alterado';

  @override
  String get scmRefusalNothingToUndo => 'Não há um commit anterior para voltar';

  @override
  String get scmRefusalCurrentBranch => 'Mude primeiro para outro ramo';

  @override
  String get scmRefusalNotMerged => 'O ramo tem commits não mesclados';

  @override
  String get scmRefusalDefaultBranch =>
      'O ramo padrão não pode ser excluído aqui';

  @override
  String get scmRefusalStackLayer => 'Este ramo faz parte da pilha';

  @override
  String get scmRefusalNothingToStash =>
      'Nenhuma alteração para guardar no stash';

  @override
  String get scmRefusalSharedStash =>
      'Stashes não estão disponíveis neste checkout';

  @override
  String get scmRefusalTooLarge =>
      'As alterações são grandes demais para copiar';
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

  @override
  String get agentActivityNotRecorded =>
      'Nenhuma atividade foi registada para esta execução';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Atualize o servidor ligado e reinicie o respetivo processo cc_server.';

  @override
  String get agentActivityWaiting => 'A aguardar atividade…';

  @override
  String get rigsCustomImagesHint =>
      'Aponte o Terminal (VM) ou o Navegador (VM) para a sua própria imagem — estenda as padrão com as ferramentas do seu projeto, ou use uma compatível de um registo. Máquinas novas passam a usá-la; as em execução mantêm a delas. Veja o guia de rigs para o que uma imagem deve fornecer.';

  @override
  String get rigsCustomImageInvalid =>
      'Introduza uma referência de registo como repo/nome:tag. Caminhos locais e arquivos não são permitidos.';

  @override
  String get rigsCustomImageSaved =>
      'Guardado. Máquinas novas inicializam esta imagem; as em execução mantêm a delas.';

  @override
  String get rigImageNotPublishedHint =>
      'Nenhuma imagem foi publicada para isto ainda, então não há nada para descarregar. Importe uma imagem de disco compatível para o ativar.';

  @override
  String get rigPortsEmpty =>
      'Nada está a escutar ainda. Inicie um servidor no terminal — um servidor de desenvolvimento na porta 3000 aparece aqui.';

  @override
  String get rigPortsExposeLan => 'Partilhar na rede local';

  @override
  String get rigPortsInactive => 'não está a escutar';

  @override
  String get serverConnection => 'Ligação com o servidor';

  @override
  String get serverModeLocal => 'Executar nesta aplicação';

  @override
  String get serverRemotePairingKey => 'Chave de emparelhamento';

  @override
  String get serverRemotePairingKeyHint =>
      'Cole a chave de emparelhamento do servidor remoto';

  @override
  String get serverSetupInviteCodeHint =>
      'Cole um código de convite de uso único (deixe vazio para usar uma chave de emparelhamento)';

  @override
  String get shutdownServiceMcpConnections => 'Ligações MCP';

  @override
  String get serverSharingTitle => 'Partilhar este servidor';

  @override
  String get serverSharingDescription =>
      'Torne este servidor acessível a partir dos seus outros dispositivos. Nada é exposto publicamente a menos que você ative um túnel abaixo. Os convites de emparelhamento incluem automaticamente os endereços atuais do servidor; crie-os nas definições do espaço de trabalho.';

  @override
  String get serverSharingUnavailable =>
      'Os controlos de partilha não estão disponíveis neste servidor.';

  @override
  String get serverSharingMdnsOff =>
      'Este servidor não está a ser anunciado na sua rede local (mDNS)';

  @override
  String get serverSharingTunnelStarting => 'A iniciar o túnel…';

  @override
  String get serverSharingUpdateFailedTitle =>
      'Não foi possível atualizar a partilha';

  @override
  String get pairClientTypeDesktop => 'Aplicação para computador';

  @override
  String get pairCredentialsIntro =>
      'Ligue o novo cliente com estes dados, ou abra o link nele.';

  @override
  String get pairServerUnreachable =>
      'Outros dispositivos não conseguem aceder a este servidor diretamente, então um novo cliente não pode ligar. Defina a URL pública do servidor para emparelhar mais clientes.';

  @override
  String get serverSetupRunLocal => 'Executar nesta aplicação';

  @override
  String get serverSetupConnect => 'Ligar';

  @override
  String get serverSetupInvalidUrl =>
      'Introduza uma URL de servidor ws:// ou wss:// válida.';

  @override
  String get serverSetupCouldNotConnect => 'Não foi possível ligar';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'A identidade do servidor não corresponde à guardada neste dispositivo. Se o servidor foi reinstalado ou redefinido, remova o servidor guardado e emparelhe novamente.';

  @override
  String get serverSetupErrorGeneric =>
      'Ocorreu um erro ao ligar. Expanda os detalhes técnicos abaixo para mais informações.';

  @override
  String get calendarConnectGoogle => 'Ligar o Google Calendar';

  @override
  String get calendarDisconnect => 'Desligar';

  @override
  String get calendarReconnect => 'Voltar a ligar';

  @override
  String get calendarSyncing => 'A sincronizar…';

  @override
  String get calendarSettingsDescription =>
      'Ligue uma conta Google para sincronizar eventos neste espaço de trabalho. Estes calendários são seus aqui.';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Calendário desligado';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Volte a ligar $email para retomar a sincronização';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Volte a ligar seu calendário para retomar a sincronização';

  @override
  String get notifyCalendarAuthExpired =>
      'Quando uma conta de calendário precisa ser ligada novamente';

  @override
  String calendarConnectedAs(String email) {
    return 'Ligado como $email';
  }

  @override
  String get prFilterCurrentUser => 'Utilizador atual';

  @override
  String get kbSearch => 'pesquisar';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Emparelhe telemóveis e configure o servidor de controlo remoto.';

  @override
  String get diffSharingOffSubtitle =>
      'Os agentes usam apenas metadados estruturados (caminhos de ficheiros, números de linha, descrição da PR); nenhum código bruto sai da aplicação.';

  @override
  String get errorReportingTitle => 'Partilhar relatórios de falhas';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Envie diagnósticos de falhas, erros e desempenho para nos ajudar a corrigir problemas mais rápido. Você pode alterar isso a qualquer momento em Definições → Privacidade.';

  @override
  String get usageAnalyticsTitle => 'Partilhar análises de utilização';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Todos os clientes deste servidor enviam eventos de utilização pseudonimizados (ecrãs, ações, contagens). Nunca nomes, conteúdo de mensagens, caminhos de ficheiros ou endereços de e-mail.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'As análises de utilização estão desativadas. Nenhum cliente deste servidor envia eventos de utilização.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Os clientes deste servidor enviam eventos de utilização pseudonimizados. Apenas o operador do servidor pode alterar isto.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'As análises de utilização estão desativadas neste servidor. Apenas o operador do servidor pode alterar isto.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Envie eventos de utilização pseudonimizados de todos os clientes deste servidor para sabermos que funcionalidades ajudam. Nunca nomes, conteúdo de mensagens, caminhos de ficheiros ou endereços de e-mail. Pode alterar isto a qualquer momento em Definições → Privacidade.';

  @override
  String get deletePipelineRun => 'Eliminar execução do pipeline';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Eliminar esta execução de \"$pipeline\"? Esta ação não pode ser desfeita.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Erro ao eliminar a execução do pipeline: $error';
  }

  @override
  String get deleteTicket => 'Eliminar ticket';

  @override
  String deleteTicketConfirm(String title) {
    return 'Eliminar \"$title\"? Esta ação não pode ser desfeita.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Erro ao eliminar o ticket: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Eliminar \"$name\"? Os repositórios vinculados no disco não são afetados.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Erro ao eliminar o espaço de trabalho: $error';
  }

  @override
  String get nodeConfigReducerHelp =>
      'Como fundir quando esta chave de saída já tem um valor';

  @override
  String get activityTargetFile => 'um ficheiro';

  @override
  String get activityTargetProvider => 'um fornecedor';

  @override
  String get activityTargetTeam => 'uma equipa';

  @override
  String activityVerbConnected(String target) {
    return 'Ligou $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Desligou $target';
  }

  @override
  String get activityTargetMemoryFact => 'um facto de memória';

  @override
  String get activityTargetProviderPolicy => 'uma política de fornecedor';

  @override
  String get activityUpdatedSavedArticle => 'Atualizou um artigo guardado';

  @override
  String get activityDisconnectedCalendar => 'Desligou o calendário';

  @override
  String get activityMarkedFileViewed => 'Marcou um ficheiro como visto';

  @override
  String get activityRespondedToApproval =>
      'Respondeu a um pedido de aprovação';

  @override
  String get activityRemovedProviderCredential =>
      'Removeu uma credencial de fornecedor';

  @override
  String get adaptersAutoDetected =>
      'Executores de agentes detectados automaticamente nesta máquina. Instale as ferramentas CLI ausentes para ativar executores adicionais.';

  @override
  String get addFromFile => 'Adicionar de ficheiro';

  @override
  String get addRepoBrowseIntro =>
      'Navegue pelas pastas na máquina que executa o servidor e selecione os checkouts git para registar.';

  @override
  String get appFont => 'Fonte da aplicação';

  @override
  String get articlesSubscribed => 'Artigos dos seus feeds subscritos.';

  @override
  String get checking => 'A verificar';

  @override
  String get checkingEllipsis => 'A verificar…';

  @override
  String get chooseAppFont => 'Escolher fonte da aplicação';

  @override
  String get commentOnThisFile => 'Comentar este ficheiro';

  @override
  String get prCloneProgressCloningTitle => 'A clonar repositório';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Este PR modifica $fileCount ficheiros, excedendo o limite da API do GitHub. A clonar o repositório localmente…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Este PR excede o limite de ficheiros da API do GitHub. A clonar o repositório localmente…';

  @override
  String get prCloneProgressFetchingTitle => 'A obter refs';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'A obter o branch base e a ref do PR…';

  @override
  String get prCloneProgressComputingSubtitle =>
      'A executar git diff localmente…';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteSpace => 'Eliminar espaço';

  @override
  String deleteConfirmName(String name) {
    return 'Eliminar \"$name\"?';
  }

  @override
  String get deleteFact => 'Eliminar facto';

  @override
  String deleteFeedConfirm(String name) {
    return 'Eliminar \"$name\"?';
  }

  @override
  String get deletePolicy => 'Eliminar política';

  @override
  String get deletePolicyConfirm =>
      'Eliminar esta política? Esta ação não pode ser desfeita.';

  @override
  String get deleteWorkspace => 'Eliminar espaço de trabalho';

  @override
  String get download => 'Descarregar';

  @override
  String get downloadingLabel => 'A descarregar';

  @override
  String downloadingModel(int pct) {
    return 'A descarregar modelo… $pct%';
  }

  @override
  String get deleteMessage => 'Eliminar mensagem';

  @override
  String get deleteMessageConfirm =>
      'Eliminar esta mensagem? Isso não pode ser desfeito.';

  @override
  String get messageDeleted => 'Mensagem eliminada';

  @override
  String get embeddingInstalled =>
      'Modelo de embedding local instalado. Pesquisa híbrida ativada.';

  @override
  String get embeddingNotInstalled =>
      'Não instalado. A pesquisa volta a ser apenas por palavras-chave até ser ativado.';

  @override
  String get embeddingRedownloadBody =>
      'Os ficheiros do modelo existente serão eliminados e descarregados novamente. A pesquisa semântica ficará indisponível até o descarregamento ser concluído.';

  @override
  String get embeddingRemoveBody =>
      'A pesquisa semântica será desativada até você reinstalá-la. Você pode instalá-la novamente a qualquer momento.';

  @override
  String get redownloadDiarizationModel =>
      'Descarregar novamente o modelo de diarização';

  @override
  String extractingModel(int pct) {
    return 'A extrair modelo… $pct%';
  }

  @override
  String get fact => 'Facto';

  @override
  String get facts => 'Factos';

  @override
  String failedToLoadLogs(String error) {
    return 'Falha ao carregar registos: $error';
  }

  @override
  String get filesChanged => 'Ficheiros alterados';

  @override
  String get filesMentionSection => 'Ficheiros';

  @override
  String get keybindingFocusSearch => 'Focar na pesquisa';

  @override
  String get letsPluginTools => 'Vamos ligar as suas ferramentas.';

  @override
  String get loadingModels => 'A carregar modelos…';

  @override
  String get logs => 'Registos';

  @override
  String get manageParticipants => 'Gerir participantes';

  @override
  String get manageWorkspaces => 'Gerir espaços de trabalho';

  @override
  String get mcpNotAvailableOnServer =>
      'O controle do servidor MCP não está disponível no servidor ligado.';

  @override
  String get modelManagedOnServer =>
      'Este modelo é executado no host do servidor e é gerido lá.';

  @override
  String get navSettings => 'Definições';

  @override
  String get exitSettings => 'Sair das definições';

  @override
  String get newsfeedSettingsDescription =>
      'Gerir os seus feeds subscritos e as preferências do leitor.';

  @override
  String get newsfeedSettingsTitle => 'Definições de notícias';

  @override
  String get noFileAnchor =>
      'Nenhuma âncora de ficheiro — não é possível postar comentário inline.';

  @override
  String get notificationPrMerged => 'PR fundida';

  @override
  String get notifyPrMerged => 'Notificar quando uma pull request for fundida.';

  @override
  String get notificationPrMergeReadiness => 'Pronto para fundir';

  @override
  String get notifyPrMergeReadiness =>
      'Notificar quando uma pull request sua ficar pronta para fundir, ou deixar de estar.';

  @override
  String get notifyPrReminder =>
      'Notificar quando um lembrete que definiu num pull request chegar à hora.';

  @override
  String get notificationPrReadyToMerge => 'Pronto para fundir';

  @override
  String get notificationPrMergeBlocked => 'Já não é possível fundir';

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle já não pode ser fundida.';
  }

  @override
  String get openArticlesInApp => 'Abrir artigos na aplicação';

  @override
  String get prMergedBody => 'Uma pull request foi fundida';

  @override
  String get prMenuCopyAppLink => 'Link da aplicação';

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Introduza uma hora como $clock ou $days';
  }

  @override
  String prReminderFailed(String error) {
    return 'Não foi possível guardar o lembrete: $error';
  }

  @override
  String get prsMerged => 'PRs fundidas';

  @override
  String get redownload => 'Descarregar novamente';

  @override
  String get redownloadEmbeddingModel =>
      'Descarregar novamente o modelo de embedding?';

  @override
  String get redownloadVoiceModel => 'Descarregar novamente o modelo de voz?';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name será removido deste espaço de trabalho. Os ficheiros locais no disco não são afetados.';
  }

  @override
  String get repositoriesSettings => 'Definições de repositórios';

  @override
  String get enclosedTerminalStartHint =>
      'Este shell é executado na VM descartável desta conversa. Ela inicia quando você o abre, não quando a aplicação abre.';

  @override
  String get terminalStreamReconnecting =>
      'transmissão interrompida — a voltar a ligar…';

  @override
  String get save => 'Guardar';

  @override
  String get savingEllipsis => 'A guardar…';

  @override
  String get semanticSearch => 'Pesquisa semântica';

  @override
  String get settingsLabel => 'Definições';

  @override
  String get settingsLanguageDescription => 'Escolher o idioma da aplicação.';

  @override
  String get signedIn => 'Ligado.';

  @override
  String signedInAs(String username) {
    return 'Ligado como $username.';
  }

  @override
  String skillSaved(String name) {
    return 'Habilidade \"$name\" guardada.';
  }

  @override
  String get skillSourceInvalidUrl =>
      'Introduza uma URL de repositório GitHub (https://github.com/dono/repositorio).';

  @override
  String skillSourceFilesCount(num count) {
    return '$count ficheiros';
  }

  @override
  String get skillSaveAnywayOverride => 'Entendo o risco — guardar mesmo assim';

  @override
  String get skillStateUnmanaged => 'Não gerido';

  @override
  String get skipAcceptRisk => 'Saltar — Eu aceito o risco';

  @override
  String get skipForNow => 'Saltar por enquanto';

  @override
  String get skipSandboxing => 'Saltar sandboxing';

  @override
  String get startOnAppLaunch => 'Iniciar ao abrir a aplicação';

  @override
  String get onboardingStepConnect => 'Ligar';

  @override
  String get typeCommandOrSearch => 'Introduza um comando ou pesquise…';

  @override
  String get userAgentDescription =>
      'Deixe vazio para usar o User-Agent padrão da aplicação. Alguns sites bloqueiam User-Agents que não são de navegador.';

  @override
  String get viewLogs => 'Ver registos';

  @override
  String get voiceRedownloadBody =>
      'Os ficheiros do modelo existente serão eliminados e o arquivo de ~200 MB descarregado novamente. A transcrição de voz ficará indisponível até o descarregamento ser concluído.';

  @override
  String get workspaceScopedSkills =>
      'Ficheiros de habilidades com escopo do espaço de trabalho anexados aos agentes.';

  @override
  String get bypassAndMerge => 'Ignorar regras e fundir';

  @override
  String get reviewAgain => 'Rever novamente';

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Funde $head em $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed de $total ficheiros visualizados';
  }

  @override
  String get convertToDraftConfirm =>
      'Este pull request voltará a ser um rascunho. As pedidos de revisão pendentes serão descartadas e ele não poderá ser fundido até que o marques como pronto novamente.';

  @override
  String get invalidDomain => 'Introduza um domínio válido (ex. exemplo.com)';

  @override
  String get pipelineDeleteConfirmTitle => 'Eliminar pipeline?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Eliminar o pipeline $name? Não é possível desfazer.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Arraste tipos de nós da barra lateral até o canvas e ligue-os.';

  @override
  String get unsavedChanges => 'Alterações não guardadas';

  @override
  String get nodeConfigScriptHelp =>
      'Executado com bash -c na sandbox do sistema operativo. GH_TOKEN e GITHUB_TOKEN contêm um token só de leitura para o repositório associado. Os placeholders são colocados entre aspas e substituídos antes da execução.';

  @override
  String get conditionModeFilesAny => 'Ficheiro(s) existe(m) — algum';

  @override
  String get conditionModeFilesAll => 'Ficheiros existem — todos';

  @override
  String get conditionFilePaths => 'Caminhos de ficheiro';

  @override
  String get triggerEventPrMerged => 'PR fundida';

  @override
  String get ticketingProvider => 'Fornecedor de tickets';

  @override
  String get bulkDeleteTitle => 'Eliminar tickets';

  @override
  String bulkDeleteMessage(int count) {
    return 'Eliminar $count tickets selecionados? Isso não pode ser desfeito.';
  }

  @override
  String get saveArticle => 'Guardar artigo';

  @override
  String get removeFromSaved => 'Remover dos guardados';

  @override
  String get agentQuestionFreeformHint => 'Introduza sua resposta…';

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor removeu o pedido de revisão para $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor solicitou revisão de $requested e removeu o pedido de revisão para $removed';
  }

  @override
  String get loadingEllipsis => 'A carregar…';

  @override
  String get loadingChecks => 'A carregar verificações…';

  @override
  String get prCheckRerunForbidden =>
      'O GitHub não permitiu executar novamente. Precisa de acesso de escrita ao repositório, e a GitHub App precisa de acesso de leitura e escrita ao GitHub Actions.';

  @override
  String get pullRequestNotFoundBody =>
      'Ela pode ter sido fundida, fechada ou movida.';

  @override
  String get factsHint =>
      'Os factos aparecerão aqui à medida que seus agentes aprendem.';

  @override
  String get noFactsMatch => 'Nenhum facto corresponde à sua pesquisa';

  @override
  String get confidenceTooltip =>
      'O quanto os agentes têm certeza de que este facto é verdadeiro, de 0 a 100%.';

  @override
  String get supersededTooltip => 'Um facto mais recente substituiu este.';

  @override
  String get deleteProject => 'Eliminar projeto';

  @override
  String deleteProjectConfirm(String name) {
    return 'Eliminar \"$name\"? Os tickets são mantidos e removidos do projeto.';
  }

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PRs a aguardar',
      one: '1 PR a aguardar',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repositórios',
      one: '1 repositório',
    );
    return '$_temp0 a sua revisão em $_temp1';
  }

  @override
  String get failedToSaveLogo =>
      'Falha ao guardar o logo. Verifique se a aplicação pode ler o ficheiro selecionado.';

  @override
  String get workspaceNameFieldHelp =>
      'Exibido no seletor, na trilha de navegação e em todas as ecrãs.';

  @override
  String get deleteThisWorkspace => 'Eliminar este espaço';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Remove permanentemente $name, as suas ligações de repositório, agentes e memória. Esta ação não pode ser desfeita.';
  }

  @override
  String discardChangesQuestion(String name) {
    return 'Descartar alterações não guardadas em $name?';
  }

  @override
  String get noFilesChanged => 'Nenhum ficheiro alterado';

  @override
  String get searchReviewers => 'Pesquisar pessoas e equipas…';

  @override
  String get teamsSectionLabel => 'Equipas';

  @override
  String get team => 'Equipa';

  @override
  String get meetingStatusRecording => 'A gravar';

  @override
  String get meetingStatusProcessing => 'A processar';

  @override
  String get meetingsSearchHint => 'Filtrar por título, pessoa, aplicação…';

  @override
  String get meetingsTranscribing => 'a transcrever e resumindo…';

  @override
  String get meetingsStillTranscribing =>
      'Ainda a transcrever — o resumo aparecerá quando terminar.';

  @override
  String get meetingsNoMatchHint => 'Tente outro filtro ou termo de pesquisa.';

  @override
  String get meetingNotesSavedLocally => 'Guardado localmente';

  @override
  String get meetingNotesSaving => 'A guardar…';

  @override
  String get meetingDecisionsEmpty => 'Nenhuma decisão registada.';

  @override
  String get meetingDeleteActionItem => 'Eliminar ação';

  @override
  String get meetingDeleteDecision => 'Eliminar decisão';

  @override
  String get meetingAutoDetectDescription =>
      'Vigia o calendário e as aplicações de videoconferência e oferece-se para gravar quando uma reunião começa.';

  @override
  String get meetingsRecordingCrumb => 'A gravar…';

  @override
  String get meetingHudRecording => 'a gravar';

  @override
  String get transcriptStatusReadingFiles => 'A ler ficheiros…';

  @override
  String get transcriptStatusRunningCommands => 'A executar comandos…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'A executar $tool…';
  }

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches correspondências',
      one: '1 correspondência',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files ficheiros',
      one: '1 ficheiro',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get meetingSaveVoiceProfileTitle => 'Guardar perfil de voz?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Reconhecer $name automaticamente em reuniões futuras ao guardar a sua impressão de voz.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Perfil de voz guardado para $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Não foi possível guardar o perfil de voz';

  @override
  String get voiceProfilesDescription =>
      'Vozes guardadas são reconhecidas automaticamente em reuniões futuras.';

  @override
  String get voiceProfilesEmpty =>
      'Ainda não há vozes guardadas. Dê um nome a um participante na transcrição de uma reunião e escolha «Guardar perfil de voz».';

  @override
  String get deleteVoiceProfileTitle => 'Eliminar perfil de voz?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Parar de reconhecer $name? A impressão de voz guardada será removida. Os nomes já aplicados em reuniões anteriores são mantidos.';
  }

  @override
  String get connectedLabel => 'Ligado';

  @override
  String get ideCloseTab => 'Fechar separador';

  @override
  String get ideReopenClosedTab => 'Reabrir separador fechado';

  @override
  String get ideCloseSaved => 'Fechar guardadas';

  @override
  String get ideNewTabMenu => 'Novo separador';

  @override
  String get ideRevertUntracked =>
      'Ficheiros não rastreados não podem ser revertidos';

  @override
  String get ideRevertFailed =>
      'Não foi possível reverter os ficheiros. A árvore de trabalho da conversa pode estar indisponível.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ficheiros',
      one: '1 ficheiro',
    );
    return '$_temp0 não pôde(puderam) ser revertido(s) (não rastreado).';
  }

  @override
  String get ideSearchFilters => 'Filtros de pesquisa';

  @override
  String get ideSearchFilesToInclude => 'Ficheiros a incluir';

  @override
  String get ideSearchFilesToExclude => 'Ficheiros a excluir';

  @override
  String get ideNoOpenTabs => 'Sem separadores abertos — use + para abrir';

  @override
  String get ideBrowserAddressHint => 'Introduza um endereço ou pesquise';

  @override
  String get ideBrowserEnterUrl =>
      'Introduza um URL na barra de endereço para começar a navegar';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Guardar alterações em $fileName?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Suas alterações serão perdidas se você não guardá-las.';

  @override
  String get ideDontSave => 'Não guardar';

  @override
  String get editorAutoSaveDescription =>
      'Guardar automaticamente as alterações no editor incorporado.';

  @override
  String get ideCodeServerInstalling => 'A preparar o editor…';

  @override
  String get ideFileSearchFailed => 'Não foi possível pesquisar ficheiros';

  @override
  String get ideSearchInFiles => 'Pesquisar nos ficheiros';

  @override
  String get ideFileLoading => 'A carregar…';

  @override
  String get ideFileBinary => 'Ficheiro binário';

  @override
  String get mcpApprovalModeDescription =>
      'Quais ações das próprias ferramentas do Control Center, chamadas pelo endpoint MCP ou pelos seus agentes, correm sem perguntar. Leituras são sempre permitidas; níveis superiores pedem confirmação. Servidores dentro de uma execução seguem a política de ações dessa execução.';

  @override
  String get mcpReconnect => 'Voltar a ligar';

  @override
  String get mcpStatusConnected => 'Ligado';

  @override
  String get mcpStatusConnecting => 'A ligar…';

  @override
  String get providersAndModels => 'Fornecedores e modelos';

  @override
  String get providersAndModelsDescription =>
      'Liste todos os fornecedores que o agente integrado pode usar — defina uma chave de API ou entre pelo navegador, veja os modelos e preços de cada fornecedor ligado e controle quais fornecedores este espaço de trabalho pode usar.';

  @override
  String get providerWaitingForBrowser =>
      'A aguardar a sua autorização no navegador…';

  @override
  String get providerConnectedApiKey => 'Ligado via chave de API';

  @override
  String get providerConnectedOauth => 'Ligado';

  @override
  String providerConnectedAccount(String account) {
    return 'Ligado · $account';
  }

  @override
  String get providerNotConnected => 'Não ligado';

  @override
  String get preparingWorkspace => 'A preparar espaço de trabalho…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'A executar tarefas do worktree de $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'A clonar $repo…';
  }

  @override
  String get unknownUserLabel => 'Utilizador desconhecido';

  @override
  String get inviteRepoAccessExplainer =>
      'Apenas os repositórios marcados são partilhados com o convidado, no nível escolhido. Todo o resto permanece oculto.';

  @override
  String get inviteRedeemHint =>
      'Partilhe o código com o convidado; ele o resgatará com a URL do seu servidor.';

  @override
  String get inviteLoopbackWarningBody =>
      'Colaboradores em outras máquinas não poderão aceder a este servidor. Inicie um túnel (Definições → Integrações → Partilhar este servidor) ou ligue-se à sua rede para que utilizadores externos possam ligar-se.';

  @override
  String get yourDevicesDescription =>
      'Clientes emparelhados com a sua conta neste servidor.';

  @override
  String get noOwnDevices =>
      'Nenhum dispositivo emparelhado com a sua conta ainda';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Revogar $label? Ele é desligado imediatamente e já não pode aceder a este servidor.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Emparelhado $time';
  }

  @override
  String get deviceNeverSeen => 'Nunca ligado';

  @override
  String get profileSaved => 'Perfil guardado';

  @override
  String get notesSaveFailed => 'Não foi possível guardar a nota';

  @override
  String get cheatSheetThisScreen => 'Esta ecrã';

  @override
  String get inboxSeverityWaiting => 'A aguardar';

  @override
  String get inboxSectionNeedsYourReview => 'A aguardar a sua revisão';

  @override
  String get inboxSectionWaitingForReviewers => 'A aguardar revisores';

  @override
  String get inboxSectionMergingAndMerged => 'Em merge e fundidas recentemente';

  @override
  String get inboxSectionWaitingForAuthor => 'A aguardar o autor';

  @override
  String get optimisticChangeReverted =>
      'Essa alteração não foi guardada e foi revertida';

  @override
  String get offlineSyncingLabel => 'a sincronizar';

  @override
  String get fleetNoWorkers =>
      'Ainda não há trabalhadores — uma segunda máquina a executar `cc_worker --server <url>` entra na frota.';

  @override
  String get bannerCalendarReconnect => 'Voltar a ligar';

  @override
  String get saving => 'A guardar…';

  @override
  String get saved => 'Guardado';

  @override
  String get saveFailed => 'Falha ao guardar';

  @override
  String get diffViewSettings => 'Definições de visualização do diff';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ficheiros',
      one: '1 ficheiro',
    );
    return '$_temp0';
  }

  @override
  String get searchInFiles => 'Pesquisar em ficheiros';

  @override
  String get showFileList => 'Mostrar lista de ficheiros';

  @override
  String get searchInFilesHintField => 'Pesquisar em ficheiros…';

  @override
  String get searchInFilesHint => 'Pesquisar nos ficheiros do pull request';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files ficheiros',
      one: '1 ficheiro',
    );
    return '$_temp0 em $_temp1';
  }

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ficheiros',
      one: '1 ficheiro',
    );
    return 'Redefinir $_temp0 para HEAD? Isso não pode ser desfeito.';
  }

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ficheiros descartados',
      one: '1 ficheiro descartado',
    );
    return '$_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted ficheiros descartados',
      one: '1 ficheiro descartado',
    );
    return '$_temp0; $skipped ignorado(s) (não rastreado(s))';
  }

  @override
  String get prWorktreeUnavailableHint =>
      'Falha ao preparar os ficheiros do pull request. Reabra o pull request para tentar novamente.';

  @override
  String get artifactOpenInTab => 'Abrir num separador';

  @override
  String chatConnectProvider(String provider) {
    return 'Ligar $provider';
  }

  @override
  String get chatDisconnectProvider => 'Desligar';

  @override
  String get chatStateConnecting => 'A ligar…';

  @override
  String get chatStateError => 'Erro de ligação';

  @override
  String get chatNotConnected => 'Não ligado';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'O streaming ao vivo está desligado para esta aplicação do $provider — as respostas chegam numa única mensagem.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Só um administrador pode ligar o $provider neste espaço de trabalho.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Crie uma aplicação do $provider e cole aqui as credenciais. O Control Center conecta-se para fora até o $provider, então este servidor não precisa de endereço público.';
  }

  @override
  String get chatFieldConfigRefreshToken =>
      'Token de configuração da aplicação';

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Envie este código ao bot do $provider numa mensagem direta. Funciona uma vez e expira em 15 minutos.';
  }

  @override
  String get chatCustomizeBotUnavailable =>
      'O Control Center precisa de um token de configuração da aplicação para editar o bot. Volte a ligar incluindo um.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Criar a aplicação do $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'O Control Center pode criar a aplicação do $provider para você, com as permissões e os eventos certos já definidos. Você termina no $provider e depois cola as credenciais aqui.';
  }

  @override
  String get chatCreateApp => 'Criar aplicação';

  @override
  String get chatCreateAppCta => 'Criar a aplicação para mim';

  @override
  String get chatAppNameLabel => 'Nome da aplicação';

  @override
  String chatAppCreated(String provider, String appId) {
    return 'O $provider criou a aplicação $appId.';
  }

  @override
  String get chatStepInstall => 'Instalar a aplicação';

  @override
  String get chatOpenAppSettings => 'Abrir as definições da aplicação';

  @override
  String chatScopesChangedReinstall(String provider) {
    return 'O $provider alterou as permissões da aplicação. Reinstale-a para que passem a valer.';
  }

  @override
  String get chatReinstallApp => 'Reinstalar a aplicação';

  @override
  String chatIconNotEditable(String provider) {
    return 'O ícone do bot só pode ser alterado nas definições da aplicação do $provider.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Também pode criá-la no $provider, sem token. As definições acima seguem com o link.';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return 'O $provider abriu no seu navegador com esta configuração pré-preenchida. Crie a aplicação lá, conclua estes passos e volte com os tokens.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return 'O $provider não informa qual aplicação criou, por isso personalizar o bot a partir daqui exigirá mais tarde um token de configuração da aplicação.';
  }

  @override
  String get aboutAppVersion => 'Versão da aplicação';

  @override
  String get aboutServerVersion => 'Servidor ligado';

  @override
  String get serverStaleTitle =>
      'O servidor integrado é anterior a esta aplicação';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'O cc_server em execução é $serverVersion enquanto esta aplicação é $appVersion. Reinicie a aplicação para que ela use a versão mais recente do servidor integrado.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'O servidor ligado é anterior a esta aplicação';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'O cc_server ligado é $serverVersion enquanto esta aplicação é $appVersion. Atualize o servidor e reinicie o respetivo processo cc_server.';
  }

  @override
  String get updateChecking => 'A verificar atualizações…';

  @override
  String get updateDeferredBusy =>
      'Uma atualização está pronta, mas uma reunião está a ser gravada — ela será oferecida após o término.';

  @override
  String get settingsServerConnection => 'Ligação e status';

  @override
  String get settingsModelProviders => 'Fornecedores de modelos';

  @override
  String get settingsProfileDescription =>
      'O seu nome, e-mail e identidade git neste espaço de trabalho. Mudar de espaço de trabalho muda esta camada; o seu nome de utilizador, início de sessão e dispositivos permanecem na sua conta em Você → Perfil.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolamento, indexação, sincronização, registo e relatórios de erro desta instalação.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Políticas e convenções partilhadas por todos neste espaço de trabalho.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Modelos de notas e vozes guardadas para as reuniões deste espaço de trabalho.';

  @override
  String get connect => 'Ligar';

  @override
  String get disconnect => 'Desligar';

  @override
  String get notConnected => 'Não ligado';

  @override
  String get checkingConnection => 'A verificar a ligação…';

  @override
  String get deleteSpaceConfirm =>
      'Eliminar este espaço? Todas as mensagens serão perdidas.';

  @override
  String get providerApps => 'Aplicações do fornecedor';

  @override
  String get providerAppsDescription =>
      'Apps que este servidor registou por si próprio em cada fornecedor. As pessoas iniciam sessão através delas, e o trabalho em segundo plano, como webhooks, sondagens e sincronização, corre nelas, nunca na sessão de uma pessoa.';

  @override
  String get providerAppId => 'Id da aplicação';

  @override
  String get ssoConnectionCardDescription =>
      'Escolha como as pessoas entram neste servidor e depois ative essa ligação.';

  @override
  String get ssoSaveConnection => 'Guardar ligação';

  @override
  String get ssoNoMethodLiveNote =>
      'Nenhum método de entrada está ativo. Os dispositivos novos entram com um convite ou uma chave de emparelhamento até você configurar uma ligação e ativá-la.';

  @override
  String get ssoMethodSamlBlurb =>
      'Para fornecedores de identidade que falam SAML 2.0, como Okta, Entra ID ou Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Para fornecedores de identidade que falam OpenID Connect. Normalmente o mais simples de configurar dos dois.';

  @override
  String get ssoGroupIdentityProvider => 'Fornecedor de identidade';

  @override
  String get ssoIssuerDescription =>
      'A URL base que serve o documento de descoberta do fornecedor.';

  @override
  String get ssoGroupHandoff => 'O que o seu fornecedor de identidade precisa';

  @override
  String get ssoGroupHandoffDescription =>
      'Cole estes valores na aplicação que você criou no seu fornecedor.';

  @override
  String get ssoOriginUnknownBody =>
      'As URLs de entrada e de retorno são criadas a partir dela, por isso o seu fornecedor não consegue alcançar este servidor até definir uma. Adicione uma URL pública ou ative um túnel em Servidor → Ligação.';

  @override
  String get ssoAcsUrlDescription =>
      'Para onde o seu fornecedor envia a asserção assinada.';

  @override
  String get ssoSpEntityIdResolvedLabel =>
      'ID de entidade do fornecedor de serviço';

  @override
  String get ssoMetadataUrlDescription =>
      'Fornecedores que importam metadados podem obtê-los aqui.';

  @override
  String get ssoRedirectUriDescription =>
      'Adicione-a às URIs de redirecionamento permitidas da aplicação do seu fornecedor.';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Qual claim carrega cada campo. Mantenha os padrões, a não ser que o seu fornecedor os renomeie.';

  @override
  String get ssoRoleMapGroupHint => 'Nome do grupo no seu fornecedor';

  @override
  String get ssoClockSkewDescription =>
      'Segundos de tolerância nos carimbos de data e hora das asserções. 90 serve para a maioria dos fornecedores.';

  @override
  String get ssoScimTokenOnceBody =>
      'Copiado para a área de transferência. Ele aparece uma única vez e não pode ser recuperado, então cole no seu fornecedor agora.';

  @override
  String get providersNoneConnectedNote =>
      'Nenhum fornecedor está ligado, então o runtime de agentes integrado não tem onde ser executado. Adicione uma chave de API ou entre em um deles abaixo.';

  @override
  String get providersFilterHint => 'Filtrar fornecedores';

  @override
  String get providerDeniedHereBody =>
      'Os agentes daqui não podem usar este fornecedor, mesmo estando ligado. Outros espaços de trabalho não são afetados.';

  @override
  String get providerNeedsSignIn => 'Entre para usar este fornecedor';

  @override
  String get providerNeedsApiKey =>
      'Adicione uma chave de API para usar este fornecedor';

  @override
  String get providerGenerationDefaults => 'Padrões do fornecedor';

  @override
  String get providerNoModelsYet =>
      'Nenhum modelo informado ainda. Ligue o fornecedor e depois sincronize.';

  @override
  String get providerAppsGroupServerDescription =>
      'Usado pelos espaços de trabalho que seguem as apps de início de sessão deste servidor. Um espaço de trabalho com apps próprias configura a app dele em Espaço de trabalho → Integrações.';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Como os programadores podem falar com este servidor no GitHub nos espaços de trabalho que seguem este servidor. Um espaço de trabalho com apps próprias tem um bot próprio em Espaço de trabalho → Integrações. Funciona sem webhook nem URL pública: o servidor faz polling.';

  @override
  String get providerAppBotLoginEmpty =>
      'Teste a ligação para resolver o login do bot.';

  @override
  String get providerAppsGroupSignInDescription =>
      'Permite que cada membro ligue a própria conta e obtenha credenciais próprias.';

  @override
  String get guardrailFamilyFiles => 'Ficheiros';

  @override
  String guardrailCoversMaxCount(String count) {
    return 'no máximo $count de cada vez';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'no máximo $amount cêntimos';
  }

  @override
  String get guardrailCoversEverything => 'toda a ação deste tipo';

  @override
  String get guardrailRevokeFailed =>
      'Não foi possível revogar. Tente novamente.';

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count aprovações temporárias estão definidas para espaços ou agentes específicos. Escolha Espaço ou Agente acima para as ver.',
      one:
          '1 aprovação temporária está definida para um único espaço ou agente. Escolha Espaço ou Agente acima para a ver.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxGroupIsolationDescription =>
      'Onde os processos e as gravações de ficheiros de um agente acontecem de facto.';

  @override
  String get rigsStarting => 'A iniciar';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method tem alterações não guardadas';
  }

  @override
  String get deleteSpacePermanently => 'Eliminar permanentemente';

  @override
  String get deleteSteeringCard => 'Eliminar mensagem na fila';

  @override
  String get demoFilePickerTitle => 'Ficheiros da demo';

  @override
  String get settingsBackupRestoreDescription =>
      'Instantâneos de todos os bases de dados deste servidor, além de exportar, importar e eliminar um espaço de trabalho.';

  @override
  String get backupSnapshotsExplainer =>
      'Um instantâneo copia cada base de dados para uma pasta com data e hora no host do servidor. Restaurar a instalação inteira é copiar essa pasta de volta com o servidor parado; um único espaço de trabalho pode ser restaurado aqui.';

  @override
  String get backupWorkspaceDataExplainer =>
      'Um espaço de trabalho é um único ficheiro de base de dados, então exportá-lo copia esse ficheiro em vez de despejar tabela por tabela. Importar substitui tudo no espaço de trabalho de destino pelo ficheiro indicado.';

  @override
  String get backupExportedFileLabel => 'Ficheiro exportado no servidor';

  @override
  String backupImportBody(String name) {
    return 'Isto substitui tudo em $name pelo conteúdo do ficheiro. O que esse espaço de trabalho tem agora é perdido, e não dá para desfazer.';
  }

  @override
  String get backupImportSourceLabel =>
      'Ficheiro de base de dados do espaço de trabalho';

  @override
  String get backupImportSourceDescription =>
      'Um ficheiro .db que o servidor consiga ler. Os caminhos são resolvidos no host do servidor, não neste dispositivo.';

  @override
  String backupDeleteBody(String name) {
    return '$name desaparece de todas as listas e pesquisas. Seu ficheiro de base de dados continua no disco, os backups continuam incluindo ele, e nada recupera esse espaço automaticamente.';
  }

  @override
  String get backupExportOnServerAction => 'Guardar no servidor';

  @override
  String get backupDownloadAction => 'Descarregar';

  @override
  String backupDownloadSaved(String path) {
    return 'Guardado em $path';
  }

  @override
  String get backupRestoreFromDeviceDescription =>
      'Escolha aqui um ficheiro de base de dados de espaço de trabalho e o Control Center o envia ao servidor. É o caminho que funciona quando o servidor não é esta máquina.';

  @override
  String get backupUploadAction => 'Escolher um ficheiro e enviar';

  @override
  String get backupTransferUnavailable =>
      'As transferências de ficheiros ainda não estão configuradas para esta ligação. Volte a ligar-se ao servidor para descarregar ou enviar uma cópia de segurança.';

  @override
  String get backupTransferForbidden =>
      'O servidor recusou. Descarregar um espaço de trabalho exige o papel de admin do espaço de trabalho. Restaurar um exige o proprietário do servidor, que também tem de ser proprietário desse espaço de trabalho. Um instantâneo completo exige o proprietário do servidor.';

  @override
  String get backupTransferTooLarge =>
      'O ficheiro é maior do que o servidor aceita.';

  @override
  String get credentialGateClaudeSignInHint =>
      'Inicia sessão em Definições → Adaptadores → Claude Code, ou executa o comando de início de sessão num terminal. A execução deteta-o sozinha.';

  @override
  String get credentialGateOpenSettings => 'Abrir as definições';

  @override
  String profileTeamMembers(int count) {
    return 'Membros: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Não existem pull requests de $team neste espaço de trabalho';
  }

  @override
  String get profilePrStateFilterLabel => 'Filtrar pull requests por estado';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Experimente outro título ou número de pull request';

  @override
  String get repoLinkRememberedTitle => 'Espaços de trabalho memorizados';

  @override
  String get repoLinkRememberedHint =>
      'Quando um repositório está associado a mais de um espaço de trabalho, abrir um link para ele pergunta que espaço de trabalho usar. As escolhas que pediu para memorizar aparecem aqui.';

  @override
  String get repoLinkRememberedEmpty => 'Ainda não há escolhas memorizadas.';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo está associado a mais de um espaço de trabalho. Em qual deve abrir este link?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Memorizar a minha escolha para este repositório';

  @override
  String get ideQuickOpen => 'Ir para o ficheiro';

  @override
  String get ideQuickOpenHint => 'Pesquisar ficheiros por nome';

  @override
  String get ideQuickOpenNoRecent => 'Nenhum ficheiro aberto recentemente';

  @override
  String notificationWaitReminder(String title) {
    return 'Ainda à espera: $title';
  }

  @override
  String get claudeAccountSignedIn => 'Ligado';

  @override
  String get connectWelcomeSubtitle =>
      'Execute aqui ou ligue a um servidor que já tenha.';

  @override
  String get connectWelcomeSubtitleWeb => 'Ligue ao seu servidor para começar.';

  @override
  String get connectToServer => 'Ligar a um servidor';

  @override
  String get connectToServerIntro =>
      'Introduza o endereço de um servidor do Control Center.';

  @override
  String get connectUsePairingKey => 'Usar uma chave de emparelhamento';

  @override
  String get connectPasteLink => 'Colar um link de emparelhamento';

  @override
  String get connectPasteLinkIntro =>
      'Cole o link de convite ou de emparelhamento que recebeu.';

  @override
  String get connectPasteLinkLabel => 'Link de convite ou de emparelhamento';

  @override
  String get connectPasteLinkInvalid =>
      'Esse não é um link de convite ou de emparelhamento do Control Center. Copie o link inteiro e tente novamente.';

  @override
  String get connectPasteLinkTarget => 'Liga a';

  @override
  String get environmentWaitingInTerminal =>
      'A aguardar a sua resposta num terminal';

  @override
  String get environmentSignInNeeded => 'Precisa de iniciar sessão';

  @override
  String get environmentDependencyNeeded =>
      'Algo de que isto depende não está disponível';

  @override
  String get environmentStartTerminalDone =>
      'Concluído aqui. O ambiente ainda está a iniciar';

  @override
  String get navDesktopApp => 'Aplicação para computador';

  @override
  String get desktopAppSettingsSubtitle =>
      'O ícone na área de notificação, o fecho da janela e a abertura ao iniciar sessão.';

  @override
  String get desktopSectionTray => 'Área de notificação';

  @override
  String get desktopTrayTitle => 'Mostrar na área de notificação';

  @override
  String get desktopTraySubtitle =>
      'Estado, o que está à sua espera, os seus espaços e a utilização do plano, à distância de um clique.';

  @override
  String get desktopTrayMissingTitle =>
      'Nenhuma área de notificação encontrada';

  @override
  String get desktopTrayMissingBody =>
      'Este ambiente de trabalho não mostra ícones na área de notificação. No GNOME, instale a extensão AppIndicator e reinicie o Control Center.';

  @override
  String get desktopCloseQuit => 'Sair';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Os agentes e as notificações continuam a funcionar. Volte a abrir a janela a partir da Dock ou da barra de menus.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Os agentes e as notificações continuam a funcionar. Volte a abrir a janela a partir do ícone na área de notificação.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Fechar a janela encerra o Control Center. As notificações param até o voltar a abrir.';

  @override
  String get desktopCloseNeedsTray =>
      'Ative o ícone na área de notificação para manter o Control Center em execução com a janela fechada.';

  @override
  String get desktopLoginUnsupported =>
      'Este sistema não permite abrir aplicações ao iniciar sessão.';

  @override
  String get desktopLoginNeedsApproval =>
      'Permita o Control Center em Elementos de início de sessão para concluir a ativação.';

  @override
  String get desktopLoginOpenLoginItems =>
      'Abrir Elementos de início de sessão';

  @override
  String get desktopLoginRefused =>
      'O sistema não aceitou a alteração. Pode ser gerida pelo seu administrador.';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Abre sem janela ao iniciar sessão. Encontre-o na Dock ou na barra de menus.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Abre sem janela ao iniciar sessão. Encontre-o na área de notificação.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Requer o ícone na área de notificação, para haver forma de abrir a janela.';

  @override
  String get closeToTrayPromptBody =>
      'Com a janela fechada, os agentes continuam a trabalhar e as notificações continuam a chegar. Volte a abri-la a partir do ícone na área de notificação. Pode alterar isto em Definições → Aplicação para computador.';

  @override
  String get closeToTrayPromptQuit => 'Sair';

  @override
  String get trayStatusReconnecting => 'A restabelecer a ligação…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count à sua espera',
      one: '1 à sua espera',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count a trabalhar',
      one: '1 a trabalhar',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuSettings => 'Definições…';

  @override
  String get trayMenuQuit => 'Sair do Control Center';

  @override
  String get trayPanelSettings => 'Definições da aplicação para computador';

  @override
  String get trayPanelNeedsYou => 'À sua espera';

  @override
  String get trayPanelUsage => 'Utilização';

  @override
  String get linearConnectAutomation => 'Ligar o Linear para automação';

  @override
  String signInOpeningBrowser(String provider) {
    return 'A abrir o $provider no seu navegador…';
  }

  @override
  String get signInCodePrompt =>
      'Confirme no seu navegador e, em seguida, introduza o código que ele mostra.';

  @override
  String get signInCodeDeepLinkHint =>
      'Se o navegador se oferecer para abrir o Control Center, permita e não precisará de escrever o código.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Ligado ao $provider como $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Ligado ao $provider';
  }

  @override
  String get signInErrorStaleRequest =>
      'Este início de sessão já não está aberto: foi cancelado, usado ou substituído. Comece de novo.';

  @override
  String get signInErrorRateLimited =>
      'Demasiados pedidos neste momento. Aguarde um pouco e tente novamente.';

  @override
  String signInErrorMisconfigured(String provider) {
    return 'A app do $provider deste servidor está mal configurada. Peça ao proprietário do servidor para verificar Definições → Servidor → Início de sessão único.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'A sua sessão no $provider expirou. Inicie sessão novamente para continuar a trabalhar em seu nome.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Este espaço do Slack já está ligado a outro servidor do Control Center.';

  @override
  String get signInErrorNotAdmin =>
      'Só um administrador ou proprietário do espaço de trabalho do Slack o pode ligar ao Control Center pela primeira vez. Peça a um deles que adicione a app.';

  @override
  String signInRequiredBody(String provider) {
    return 'Isto é executado em seu nome no $provider e não tem sessão iniciada. Inicie sessão e tente novamente.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Não tem sessão iniciada no $provider. Tudo o que faz aqui é executado em seu nome, por isso inicie sessão primeiro.';
  }

  @override
  String get githubInstallationsDescription =>
      'Onde a app do GitHub está instalada, entre as contas a que pertencem os repositórios deste espaço de trabalho.';

  @override
  String get linearAutomationHint =>
      'Permite que os agentes e pipelines deste espaço de trabalho atuem no Linear como uma app e não como uma pessoa. Os administradores do espaço fazem a ligação.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Ligado a $account';
  }

  @override
  String get connectModeOwn => 'Usar as minhas próprias apps';

  @override
  String get connectModeOwnHint =>
      'Registe as apps do GitHub, Google e Linear em Definições → Servidor → Início de sessão único, e ligue a app do Slack de cada espaço de trabalho em Espaço de trabalho → Integrações, onde um espaço de trabalho também pode escolher as próprias apps ou o Connect. «Criar a minha app do GitHub» configura o GitHub num passo.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'O HTTP simples só chega a um Connect neste computador. Use HTTPS para tudo o que estiver numa rede.';

  @override
  String get connectErrorPinsChanged => 'As apps do Connect mudaram';

  @override
  String get connectPinsConfirmHint =>
      'O seu servidor Connect indica agora apps do GitHub, Google, Linear ou Slack diferentes das que este servidor fixou na primeira utilização. Confie nelas apenas se o operador o tiver avisado.';

  @override
  String get connectConfirmPins => 'Confiar nas novas apps';

  @override
  String get connectDescription =>
      'De quem são as apps que este servidor usa para o GitHub, o Google Calendar, o Linear, o Slack e a pesquisa de GIF.';

  @override
  String get connectHealthDown => 'Não está a funcionar';

  @override
  String get connectTestOk => 'O Connect está a funcionar.';

  @override
  String get connectRotateKeyBody =>
      'Este servidor recebe uma chave nova e um novo ID de instalação, e o ID antigo é retirado no Connect: os inícios de sessão selados com ele e a chave antiga deixam de funcionar ali, por isso todos os que iniciaram sessão pelo Connect terão de o fazer novamente. Os tokens já entregues continuam a funcionar até expirarem. Os inícios de sessão pelas suas próprias apps não são afetados. Se não for possível contactar o Connect, nada muda e pode tentar novamente.';

  @override
  String get onboardingConnectSubtitle =>
      'O Control Center funciona com o GitHub, o Google Calendar, o Linear, o Slack e a pesquisa de GIF através de apps registadas em cada fornecedor. Escolha de quem são as apps que este servidor usa. Pode alterar isto mais tarde em Definições → Servidor → Início de sessão único.';

  @override
  String get onboardingConnectOwnNext =>
      'Crie já uma app do GitHub para este servidor ou adicione as suas apps mais tarde em Definições → Servidor → Início de sessão único.';

  @override
  String get providerAppCreateGitHub => 'Criar a minha app do GitHub';

  @override
  String get providerAppCreateGitHubOrg => 'Organização (opcional)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Deixe vazio para criar a app na sua própria conta do GitHub. Criá-la numa organização exige um proprietário dessa organização.';

  @override
  String get chatLinkWaiting => 'A aguardar a sua mensagem direta…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Esta é a sua conta do $provider?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Esta conta enviou o seu código ao bot. Confirme apenas se for sua: depois de associada, o que ela enviar no $provider age como si neste espaço de trabalho.';
  }

  @override
  String chatLinkDeclined(String provider) {
    return 'Nada foi associado. Gere um novo código se ainda quiser associar a sua conta do $provider.';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Instala a app partilhada do Control Center no seu espaço de trabalho do $provider. Não há nenhuma app para criar nem nenhum token para colar.';
  }

  @override
  String get chatSharedAppConnected =>
      'Funciona com a app partilhada do Control Center, por isso não há tokens nem definições do bot para gerir aqui.';

  @override
  String get chatTicketDraftsDescription =>
      'Um rascunho só se torna um ticket do backlog quando o cria aqui. Os rascunhos deixados de lado são eliminados ao fim de um dia.';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Alojamento de código, tickets, agenda, chat e pesquisa de GIFs neste espaço de trabalho, e as apps através das quais iniciam sessão.';

  @override
  String get workspaceConnectDescription =>
      'Que apps este espaço de trabalho usa para GitHub, Google Agenda, Linear, Slack e pesquisa de GIFs. A menos que um administrador escolha outra opção, ele segue este servidor.';

  @override
  String get workspaceConnectInheritHosted =>
      'Este servidor usa as apps do Control Center.';

  @override
  String get workspaceConnectInheritOwn =>
      'Este servidor usa as próprias apps.';

  @override
  String get workspaceConnectInheritUnset =>
      'O proprietário do servidor ainda não escolheu, por isso valem as apps do próprio servidor.';

  @override
  String get workspaceConnectOwnHint =>
      'Só as apps deste espaço de trabalho são usadas. Adicione cada uma abaixo, junto ao respetivo fornecedor. Um fornecedor sem app fica desligado aqui; as apps deste servidor e o Connect não são usados em seu lugar.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Apenas HTTPS. Endereços em rede privada ou local são recusados.';

  @override
  String get workspaceConnectLocked =>
      'A variável CC_CONNECT_URL no ambiente deste servidor define para onde vão os inícios de sessão, por isso este espaço de trabalho não pode escolher um Connect próprio. Pode seguir este servidor ou usar as próprias apps.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Mudar as apps de início de sessão deste espaço de trabalho?';

  @override
  String get workspaceConnectSwitchBody =>
      'Todas as pessoas deste espaço de trabalho terão de iniciar sessão novamente no GitHub, Linear e Google Agenda através das novas apps. Os inícios de sessão feitos com as apps atuais deixam de funcionar aqui.';

  @override
  String get workspaceConnectSwitchAction => 'Mudar apps';

  @override
  String get workspaceConnectLanesDescription =>
      'Segue a escolha acima. Um fornecedor nunca recorre a outra app.';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'A app própria deste espaço de trabalho atua em nome dos seus repositórios e inicia a sessão dos membros. Nunca recorre à app deste servidor nem ao Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Este espaço de trabalho usa a app do GitHub fornecida pelas suas apps de início de sessão. Instale-a nas contas a que pertencem os seus repositórios.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'A atuar por este espaço de trabalho';

  @override
  String get workspaceGitHubAppActingDescription =>
      'O bot da app comenta, revisa e consulta pull requests nos repositórios deste espaço de trabalho.';

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Os inícios de sessão e pedidos do $provider neste espaço de trabalho usam apenas esta app.';
  }

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'A pesquisa de GIFs usa a chave Klipy deste espaço de trabalho.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'A pesquisa de GIFs usa a chave Klipy deste servidor.';

  @override
  String get workspaceGifsSourceConnect =>
      'A pesquisa de GIFs funciona pelo Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'A pesquisa de GIFs está desativada neste espaço de trabalho.';

  @override
  String get connectForgeToLoadPrs =>
      'Ligue um serviço de alojamento de código para carregar os pull requests';

  @override
  String get connectForgeHint =>
      'Ligue o GitHub, GitLab ou Bitbucket em Definições → Você → Perfil';

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'A sua sessão no $provider como $account expirou. Inicie sessão novamente.';
  }

  @override
  String get connectionPaused =>
      'Em pausa: o serviço de início de sessão deste espaço de trabalho mudou';

  @override
  String connectionUnreachable(String provider) {
    return 'Não é possível aceder ao $provider neste momento. A tentar novamente.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'A sua sessão é mantida e volta a funcionar quando o serviço regressar. Um admin do espaço de trabalho pode verificar a configuração de início de sessão em Integrações.';

  @override
  String get signInErrorAttemptUnknown =>
      'O servidor reiniciou. Comece novamente o início de sessão.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'O início de sessão com $provider não está configurado neste espaço de trabalho.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'O início de sessão com $provider está mal configurado: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Este espaço de trabalho usa aplicações próprias, mas não tem uma aplicação do $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Esta compilação não consegue verificar o Control Center Connect, por isso o início de sessão com $provider está desativado.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'O serviço de início de sessão deste espaço de trabalho mudou de identidade. Um admin tem de a confirmar.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Não é possível aceder ao serviço de início de sessão deste espaço de trabalho neste momento.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'O endereço do serviço de início de sessão deste espaço de trabalho está em falta ou é inválido.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'O operador do servidor definiu o serviço de início de sessão, por isso a escolha deste espaço de trabalho não se aplica.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'O serviço de início de sessão deste espaço de trabalho não disponibiliza $provider.';
  }

  @override
  String get signInOpenServerSettings => 'Abrir definições de início de sessão';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Isto é executado em seu nome no $provider e não adicionou um token. Adicione um e tente novamente.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Desligar $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Terá de voltar a ligar o $provider para trabalhar nos respetivos repositórios.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Isto desliga o $provider apenas neste espaço de trabalho. Os outros mantêm a sua própria ligação.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Isto desliga o $provider em todos os espaços de trabalho que partilham esta ligação.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider desligado deste espaço de trabalho';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider desligado de todos os espaços de trabalho';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Instale a GitHub App em $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'A automação não chega a $repos até a App estar instalada aí.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Adicione $repos aos repositórios da GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'A App está instalada nesta conta, mas ainda não vê estes repositórios.';

  @override
  String get repoAccessSuspendedTitle => 'Instalação da GitHub App suspensa';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'A automação de $repos está em pausa até um proprietário da conta retomar a instalação no GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'A automação está em pausa';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'A pessoa responsável pela automação deste espaço de trabalho já não vê $repos, por isso nada é executado aí em seu nome.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'A pessoa responsável pela automação deste espaço de trabalho não iniciou sessão na forja, por isso a automação de $repos aguarda até que o faça.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Não foi possível verificar o acesso a $repos. A tentar novamente.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Peça a $admins que resolva isto.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Peça a um admin do espaço de trabalho que resolva isto.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Inicie sessão no $forge para ver pull requests de mais $count repositórios',
      one:
          'Inicie sessão no $forge para ver pull requests de mais 1 repositório',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositórios estão ocultos porque a sua conta do $forge não os vê',
      one: '1 repositório está oculto porque a sua conta do $forge não o vê',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositórios estão ocultos porque não tem acesso a eles neste espaço de trabalho',
      one:
          '1 repositório está oculto porque não tem acesso a ele neste espaço de trabalho',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A verificar o seu acesso a mais $count repositórios…',
      one: 'A verificar o seu acesso a mais 1 repositório…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Associado, mas a automação ainda não chega a tudo';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Instalar noutra organização';

  @override
  String get forgeTokenEmailLabel => 'E-mail da conta Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Introduza o endereço de e-mail da sua conta Atlassian.';

  @override
  String get forgeTokenApiTokenLabel => 'Token de API';

  @override
  String get forgeTokenBitbucketHint =>
      'Os tokens de API do Bitbucket funcionam em conjunto com o e-mail da conta Atlassian que os criou.';

  @override
  String get automationTokenNone =>
      'Sem token. A automação está em pausa aqui.';

  @override
  String get automationTokenBitbucketHint =>
      'Cole um token de acesso de repositório, projeto ou espaço de trabalho com leitura do repositório, mais escrita de pull requests para comentários e pull requests. O seu próprio token de API fica em Você → Perfil, não aqui.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token guardado, mas não consegue ler $repos. A automação ali continua em pausa.';
  }

  @override
  String get automationTokenRemoveBody =>
      'A automação que depende deste token fica em pausa até que outro seja adicionado.';

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Nenhum token de automação consegue ler $repos, então o trabalho em segundo plano ali está em pausa.';
  }

  @override
  String get settingsCommitsDescription =>
      'Os commits do trabalho que inicia levam o seu nome. Escolha quem mais recebe crédito e se as forjas mostram os seus commits como verificados.';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Trabalho que inicia';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'É o autor e o committer, com o e-mail que a sua forja verificou para o seu início de sessão. Isso inclui conversas com agentes, pipelines que inicia e commits que faz no editor.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Até iniciar sessão numa forja neste espaço de trabalho, as suas execuções ali fazem commit como o bot.';

  @override
  String get settingsCoauthorCreditDescription =>
      'Os seus commits citam o Control Center (@usectrl) como coautor, e as execuções automáticas que ativou citam o seu nome. Quando desligado, nenhuma das duas linhas é adicionada.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Este espaço de trabalho substitui a sua escolha pessoal. A sua preferência fica guardada, mas não se aplica aqui.';

  @override
  String get settingsCoauthorCreditLoading =>
      'A carregar definições de atribuição de autoria…';

  @override
  String get settingsCommitSigningStatusOn => 'A assinar';

  @override
  String get settingsCommitSigningIntro =>
      'Este servidor pode assinar os seus commits com uma chave própria, para que GitHub e GitLab os mostrem como verificados. Nada é assinado até criar a chave.';

  @override
  String get settingsCommitSigningAddDescription =>
      'Um commit só aparece como verificado enquanto também tiver sessão iniciada nessa forja no espaço de trabalho, assim a forja garante o seu e-mail.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commits no Bitbucket não são assinados. Não adicione esta chave à sua conta do Bitbucket: uma chave SSH ali também é um início de sessão.';

  @override
  String get settingsCommitSigningTrustTitle => 'Em que confia';

  @override
  String get settingsCommitSigningTrustVerified =>
      'No GitHub, commits já mostrados como verificados continuam verificados depois de remover a chave.';

  @override
  String get settingsCommitSigningDelete => 'Eliminar chave';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Eliminar a sua chave de assinatura?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'A partir de agora, os seus commits não são assinados. A chave continua nas suas contas da forja até a remover lá.';

  @override
  String get settingsCommitSigningDeleted => 'Chave de assinatura eliminada';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Não foi possível carregar a sua chave de assinatura: $error';
  }

  @override
  String get accountProfileDescription =>
      'Quem é em cada espaço de trabalho, e as suas próprias contas de hospedagem de código, tickets, calendário e chat.';

  @override
  String get accountSectionDescription =>
      'O seu nome de utilizador e o seu nome seguem-no em cada espaço de trabalho. Um espaço de trabalho pode mostrar outro nome ou e-mail: defina isso em Espaço de trabalho → Perfil e identidade.';

  @override
  String accountLoadFailed(String error) {
    return 'Não foi possível carregar o seu perfil: $error';
  }

  @override
  String get accountDisplayNameRequired => 'Introduza um nome de apresentação.';

  @override
  String get accountAvatarHint =>
      'Uma ligação para uma imagem quadrada, que começa por https://.';

  @override
  String get accountAvatarInvalid =>
      'Utilize uma ligação que comece por https://.';

  @override
  String get usernameLabel => 'Nome de utilizador';

  @override
  String get usernameRule =>
      'De 2 a 32 letras minúsculas, dígitos, pontos, traços ou sublinhados. As pessoas mencionam-no por este nome.';

  @override
  String usernameAvailableAs(String username) {
    return 'Disponível. Será guardado como $username.';
  }

  @override
  String get usernameInvalid =>
      'Utilize de 2 a 32 letras minúsculas, dígitos, “.”, “_” ou “-”, começando e terminando com letra ou dígito.';

  @override
  String get usernameReserved => 'Esse nome de utilizador é reservado.';

  @override
  String get usernameTaken => 'Esse nome de utilizador já está em uso.';

  @override
  String get usernameCheckFailed =>
      'Não foi possível verificar este nome agora. Ainda pode guardar; o servidor decide.';

  @override
  String get linkedAccountsTitle => 'Contas ligadas';

  @override
  String get linkedAccountsIdentityProvider => 'Fornecedor de identidade';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Precisa de iniciar sessão';

  @override
  String get ssoIdentityDescription =>
      'O fornecedor de identidade através do qual a sua conta inicia sessão. É gerido por quem administra este servidor.';

  @override
  String get settingsAccountsDescription =>
      'As contas que liga para si próprio. O Control Center age em seu nome através delas, e alterá-las só o afeta a si.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Usada apenas em $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'O GitHub é usado apenas em $workspace, que tem as suas próprias apps de início de sessão. O GitLab e o Bitbucket são usados em todos os espaços de trabalho deste servidor.';
  }

  @override
  String get yourAccountLabel => 'A sua conta';

  @override
  String yourAccountLineSemantics(String status) {
    return 'A sua conta: $status. Abre Você → Perfil.';
  }

  @override
  String get yourForgeAccountNone =>
      'Nenhuma conta de alojamento de código ligada';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Nenhuma conta do $provider ligada';
  }

  @override
  String get demoUnavailableAccount =>
      'É um convidado temporário na demonstração, por isso não há conta para alterar: sem nome de utilizador, perfil nem contas ligadas.';

  @override
  String get onboardingYouTitle => 'Escolha o seu nome de utilizador';

  @override
  String get onboardingYouSubtitle =>
      'O seu nome de utilizador é como as pessoas o mencionam e como o seu trabalho é identificado. Pode alterá-lo, juntamente com o nome de apresentação, depois em Definições → Você → Perfil.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Esta conta de $provider já está ligada a outra pessoa neste servidor. Inicie sessão com outra conta de $provider.';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'O token expirou em $date. Cole um novo para continuar a funcionar.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge não aceita este token. Verifique se copiou tudo e se ele não foi revogado.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Este token não tem o âmbito $scope, necessário para rever e comentar. Crie um que o tenha.';
  }

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agentes que inicia podem fazer commits assinados em seu nome, em qualquer repositório onde trabalhem. Eliminar a chave aqui interrompe isso imediatamente: execuções já em curso não assinam mais nada.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'A chave não foi rodada e nada mudou: $error Tente novamente.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Ainda não está num espaço de trabalho';

  @override
  String get noWorkspaceInviteBody =>
      'Um administrador do espaço de trabalho tem de o convidar, ou o proprietário do servidor pode criar um espaço de trabalho para si. Ele será aberto aqui assim que for adicionado.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Ligado como $name';
  }

  @override
  String get workspaceCreateOwnerOnly =>
      'Apenas o proprietário do servidor pode criar espaços de trabalho. Peça-lhe que crie um, ou peça a um administrador do espaço de trabalho que o convide.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo não está em nenhum dos seus espaços de trabalho, e não tem nenhum espaço de trabalho ao qual o adicionar. Peça a um administrador do espaço de trabalho que o convide.';
  }

  @override
  String get serverOwnerOnly =>
      'Apenas o proprietário do servidor pode fazer isto';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'O editor completo corre na própria máquina do servidor, por isso só o proprietário do servidor pode abri-lo. Ainda pode abrir e editar ficheiros através do Explorer.';

  @override
  String get terminalSandboxedHint =>
      'Corre numa sandbox dentro das pastas deste espaço de trabalho, por isso algumas ferramentas e caminhos do host não estão disponíveis aqui.';

  @override
  String get terminalHostShellOwnerOnly =>
      'O shell do host corre no servidor sem sandbox, por isso só o proprietário do servidor pode abrir um. Um terminal comum corre na sandbox.';

  @override
  String get environmentHostOwnerOnly =>
      'Apenas o proprietário do servidor pode guardar ou aprovar um ambiente que corre no host do servidor. Um administrador do espaço de trabalho pode usar um que corre num rig.';

  @override
  String get settingsCommitsNoHooks =>
      'Os commits que faz no editor da aplicação não executam hooks do Git do repositório, como em git commit --no-verify: o servidor executa o Git no próprio host, numa árvore que agentes e pull requests podem alterar.';

  @override
  String get mcpTokenDescription =>
      'Os clientes MCP enviam este token em cada pedido, como um cabeçalho Authorization: Bearer. O servidor o cria na primeira inicialização; pode rodá-lo, mas não removê-lo.';

  @override
  String get mcpRotateToken => 'Rodar token';

  @override
  String get mcpRotateTokenTitle => 'Rodar o token MCP?';

  @override
  String get mcpRotateTokenBody =>
      'O servidor passa para um novo token imediatamente. Cada cliente MCP que ainda usa o atual será recusado até lhe entregar o novo.';

  @override
  String get mcpTokenRotated =>
      'Token rodado. Entregue o novo aos seus clientes MCP.';

  @override
  String get mcpOwnerOnlyBody =>
      'O token dele abre todas as ferramentas deste servidor, por isso apenas o proprietário do servidor pode vê-lo, rodá-lo ou iniciar e parar o endpoint.';

  @override
  String get activityRotatedMcpToken => 'Rodou o token MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'O Connect não conseguiu retirar a chave antiga';

  @override
  String get connectRotateKeyForceBody =>
      'Nada mudou. Se rodar mesmo assim, este servidor recebe a nova chave, mas a identidade antiga continua válida nesse Connect até os inícios de sessão dela expirarem.';

  @override
  String get connectRotateKeyAnyway => 'Rodar mesmo assim';

  @override
  String get settingsAuditLog => 'Registo de auditoria';

  @override
  String get settingsAuditLogDescription =>
      'Quem alterou o quê, onde e com que resultado, no servidor e em cada espaço de trabalho que administra. As operações do servidor registam os nomes dos argumentos, nunca os seus valores.';

  @override
  String get auditLogNoAccess =>
      'O registo de auditoria abrange o servidor e os espaços de trabalho que administra. Não administra nenhum espaço de trabalho, por isso não há nada para mostrar.';

  @override
  String get auditLogOutcomeOk => 'Concluído com êxito';

  @override
  String get auditLogTimeInvalid =>
      'Utilize YYYY-MM-DD, opcionalmente com HH:MM';

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Este caminho agora aponta para outro repositório em $forge. Associe-o novamente para continuar a utilizá-lo.';
  }

  @override
  String get repoRelink => 'Associar novamente';

  @override
  String repoRelinked(String repo) {
    return '$repo associado novamente.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Este caminho agora aponta para outro repositório. Um administrador do espaço de trabalho tem de o associar novamente antes de o utilizar.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'A sua conta em $forge não consegue ler este repositório.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Não foi possível confirmar o seu acesso em $forge. Tente novamente.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'A sua conta na forja não consegue ler este repositório.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Não foi possível confirmar o seu acesso na forja. Tente novamente.';

  @override
  String get repoPathHostPath =>
      'Apenas o proprietário do servidor pode associar uma pasta fora do armazenamento deste espaço de trabalho.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Guardado. Precisam de iniciar sessão em $forge antes de poderem abrir este repositório.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Guardado. A conta deles em $forge ainda não consegue ler este repositório, então ele continua oculto para eles.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Guardado. Não foi possível confirmar o acesso deles em $forge agora.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo não está associado a nenhum dos seus espaços de trabalho. Peça ao proprietário do servidor que o adicione.';
  }

  @override
  String get accountEmailUnconfirmedHint =>
      'Este endereço só foi introduzido pelo próprio. O início de sessão único não o reconhecerá até que o proprietário do servidor o confirme.';

  @override
  String get serverPeopleOwnerOnly =>
      'Apenas o proprietário do servidor pode ver a conta de todos e confirmar endereços de e-mail.';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Confirmar que $email pertence a $name? O início de sessão único vai associar este endereço à conta dessa pessoa.';
  }

  @override
  String get runSandboxUnavailable =>
      'Este servidor não tem sandbox, por isso apenas o proprietário pode executar agentes aqui. O proprietário pode instalar a sandbox ou desligar o sandboxing para todos.';

  @override
  String get repoPathIssueHostPath =>
      'Esta pasta está fora do armazenamento do espaço de trabalho. Confirme que este servidor pode utilizá-la.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Esta pasta está fora do armazenamento do espaço de trabalho. Apenas o proprietário do servidor pode confirmá-la.';

  @override
  String get repoPathIssueMissing =>
      'Já não existe nada neste caminho do servidor. Remova este repositório e adicione-o novamente a partir da pasta atual.';

  @override
  String get repoPathIssueUnusable =>
      'Esta pasta não pode ser utilizada como repositório. Remova-a e adicione o repositório a partir de outra pasta.';

  @override
  String get repoPathConfirmAllBody =>
      'Confirme que este servidor pode utilizá-las. Cada repositório é verificado novamente com o seu acesso.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Inicie sessão em $provider para ver o código deste repositório.';
  }

  @override
  String get repoCodeSignIn => 'Iniciar sessão';

  @override
  String get ideContentSearchFailed =>
      'Não foi possível pesquisar nos ficheiros';

  @override
  String get ideWorktreeFileUnavailable =>
      'Este ficheiro não está disponível neste worktree.';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Este caminho agora aponta para outro repositório em $forge. Um administrador do espaço de trabalho tem de o associar novamente antes de o utilizar.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Apenas o proprietário do servidor pode restaurar cópias de segurança. Ainda pode transferi-las.';

  @override
  String get terminalReadOnlyBadge => 'Apenas leitura';

  @override
  String get terminalReadOnlyHint =>
      'Pode acompanhar este terminal. Escrever nele, redimensioná-lo ou pará-lo exige acesso de escrita a todos os repositórios desta conversa.';

  @override
  String get environmentOperateNeedsWrite =>
      'Pode ver este ambiente. Iniciar, parar ou reiniciar exige acesso de escrita a todos os repositórios da conversa.';

  @override
  String get environmentHostApprovalOwner =>
      'Corre neste servidor. Aprove para permitir que inicie.';

  @override
  String get environmentHostApprovalMember =>
      'Corre neste servidor. O proprietário do servidor tem de o aprovar antes de poder iniciar.';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Aprove como administrador do espaço de trabalho: apenas a cópia de um administrador mostra os valores secretos, e a aprovação os guarda de volta.';

  @override
  String get environmentHostUnapproved =>
      'O proprietário do servidor ainda não aprovou este ambiente, então ele não pode correr neste servidor.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Ainda não aprovou este ambiente. Corre neste servidor, por isso inicia assim que aprovar a definição.';

  @override
  String get environmentHostApprovalReview => 'Rever e aprovar';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Inicie sessão em $provider para abrir este espaço.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'A sua conta em $forge não consegue ler um repositório que este espaço usa.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'A sua conta na forja não consegue ler um repositório que este espaço usa.';

  @override
  String get spaceAccessNoGrant =>
      'Não tem acesso de leitura a um repositório que este espaço usa. Um administrador do espaço de trabalho pode concedê-lo.';

  @override
  String get contextExplorerRefused =>
      'O detalhe do contexto não está disponível nesta sessão.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Um repositório associado precisa de um proprietário e de um nome de repositório.';

  @override
  String get repoCodeNoReadGrant =>
      'Não tem acesso de leitura a este repositório. Um admin do espaço de trabalho pode concedê-lo.';

  @override
  String get repoCodeNoWriteGrant =>
      'Pode ler este repositório, mas não alterá-lo. Um admin do espaço de trabalho pode conceder acesso de escrita.';

  @override
  String get repoCodeNoReviewGrant =>
      'Pode ler este repositório, mas não revê-lo. Um admin do espaço de trabalho pode conceder acesso de revisão.';

  @override
  String get rigWatchOnlyBadge => 'Apenas visualização';

  @override
  String get rigWatchOnlyHint =>
      'Pode ver esta máquina. Controlá-la, encaminhar as portas dela, colar nela ou largar ficheiros nela exige acesso de escrita a todos os repositórios deste espaço.';

  @override
  String get rigStartNeedsWrite =>
      'Iniciar uma máquina aqui exige acesso de escrita a todos os repositórios deste espaço. Um admin do espaço de trabalho pode concedê-lo.';

  @override
  String get rigViewRefused =>
      'Não pode ver esta máquina. Pertence a um espaço ao qual não tem acesso de leitura.';

  @override
  String get rigHolderOnly =>
      'Só a pessoa para quem esta máquina foi aberta a pode controlar. Usa os inícios de sessão próprios dessa pessoa.';

  @override
  String get rigHolderOnlyHint =>
      'Pode ver esta máquina. Usa os inícios de sessão da pessoa para quem foi aberta, por isso só essa pessoa a pode controlar, encaminhar as portas, colar nela ou largar ficheiros nela.';

  @override
  String get refusalStorageBusy =>
      'A base de dados do servidor está ocupada agora. Tente novamente em instantes.';

  @override
  String get refusalStorageFull =>
      'O servidor está sem espaço em disco, então nada pode ser guardado. O proprietário do servidor precisa de libertar algum espaço.';

  @override
  String get refusalStorageDamaged =>
      'Os dados deste espaço de trabalho estão danificados. O proprietário do servidor precisa de os restaurar a partir de um backup.';

  @override
  String get refusalStorageReadOnly =>
      'Este espaço de trabalho está em modo apenas leitura até que o proprietário do servidor o restaure a partir de um backup, então as alterações não podem ser guardadas.';

  @override
  String get refusalStorageNewerSchema =>
      'Estes dados foram gravados por uma versão mais recente do servidor. Atualize o servidor e tente novamente.';

  @override
  String get refusalStorageForeignFile =>
      'O servidor encontrou um ficheiro de base de dados que ele não gravou. O proprietário do servidor precisa de verificar a pasta de dados do servidor.';

  @override
  String get refusalWorkspaceDeleted =>
      'Este espaço de trabalho foi eliminado.';

  @override
  String get refusalIdempotencyInProgress =>
      'Este pedido ainda está a ser processado. Aguarde a conclusão e depois verifique o resultado.';

  @override
  String get refusalImportMissingSource =>
      'Não há nenhum ficheiro nesse caminho no servidor. Nada foi substituído.';

  @override
  String get refusalImportDamaged =>
      'Este ficheiro está danificado, então não pode ser restaurado. Nada foi substituído.';

  @override
  String get refusalImportChecksumMismatch =>
      'Este ficheiro não corresponde à soma de controlo registada no backup, então pode ter sido alterado ou danificado. Nada foi substituído.';

  @override
  String get refusalImportNewerSchema =>
      'Este ficheiro foi gravado por uma versão mais recente do servidor. Atualize o servidor para restaurá-lo. Nada foi substituído.';

  @override
  String get refusalImportForeignFile =>
      'Este ficheiro não é uma base de dados de espaço de trabalho. Nada foi substituído.';

  @override
  String get refusalImportSchemaMismatch =>
      'Não foi possível adaptar este ficheiro ao formato deste servidor. Nada foi substituído.';

  @override
  String get refusalImportRouteConflict =>
      'Este ficheiro contém links que pertencem a outro espaço de trabalho neste servidor, e restaurá-lo tomaria esses links. Nada foi substituído.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Este espaço de trabalho está em modo apenas leitura';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Os seus dados falharam numa verificação de integridade, então as alterações não podem ser guardadas. Tudo continua legível. O proprietário do servidor pode restaurá-lo a partir de um backup.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Os seus dados falharam numa verificação de integridade, então as alterações não podem ser guardadas. Tudo continua legível. Restaure-o a partir de um backup para o tornar gravável novamente.';

  @override
  String get serverNoticeReadOnlyStatus => 'Apenas leitura';

  @override
  String get serverNoticeReadOnlyBody =>
      'A base de dados falhou numa verificação de integridade, por isso apenas permite leitura e recusa todas as alterações. Restaure-a a partir de um backup nas listas abaixo; a última cópia boa é mantida até que o faça.';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Este instantâneo não pode ser verificado. Ele nunca foi concluído, ou foi feito antes de os instantâneos registarem somas de controlo, então não pode restaurar a instalação inteira. Os ficheiros de espaço de trabalho que ele contém ainda podem ser restaurados um a um.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Esta é a última cópia boa de um espaço de trabalho danificado. Se a eliminar, não restará nada para restaurar esse espaço de trabalho.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count permissões foram retidas para a sua análise. Elas estão listadas no topo desta página.',
      one:
          '1 permissão foi retida para a sua análise. Ela está listada no topo desta página.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsExplainer =>
      'Uma cópia restaurada não pode conceder nada neste servidor por conta própria. Estas permissões estavam nela: aceite uma para a conceder novamente, ou rejeite-a para a remover.';

  @override
  String get importHoldUnknown =>
      'Uma permissão que esta versão da aplicação não consegue descrever';

  @override
  String get importHoldNotApplied =>
      'Nada foi concedido: a quem ou a que ela se destinava já não está neste espaço de trabalho.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'A execução ativa do agente aqui corre de outra forma, então este despertar inicia uma execução própria depois dela.';

  @override
  String get wakeKindLimitRunLive =>
      'A aguardar que a execução no limite de utilização termine.';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count despertares a aguardar',
      one: '1 despertar a aguardar',
    );
    return '$_temp0';
  }

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Ainda a aguardar. $reason';
  }

  @override
  String get heldSteeringDelete => 'Eliminar mensagem retida';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Em pausa no limite de utilização de $provider. O limite é redefinido às $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Em pausa no limite de utilização de $provider. Retoma às $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Retomado após o limite de utilização de $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Já não está a aguardar o limite de utilização de $provider.';
  }

  @override
  String get wakeRuleEndInvalidRow =>
      'As definições guardadas não puderam ser lidas.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Esta cadeia de despertares usou as suas execuções ou o seu tempo.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Não pode ler o que este monitor observaria.';

  @override
  String get wakeRuleRefusalInvalidWhen =>
      'Não foi possível perceber o horário.';

  @override
  String get goalRefusalClaimPending =>
      'A afirmação de que está concluído ainda está a ser verificada.';

  @override
  String goalCardWorking(int segment) {
    return 'A trabalhar · segmento $segment';
  }

  @override
  String get goalCardWaiting => 'A aguardar o próximo despertar';

  @override
  String get goalCardVerifying => 'A verificar se está concluído';

  @override
  String goalCardLimitUntil(String time) {
    return 'Em pausa no limite de utilização · retoma às $time';
  }

  @override
  String get goalCardLimit => 'Em pausa no limite de utilização';

  @override
  String get goalCardByPerson => 'Em pausa por uma pessoa';

  @override
  String get goalCardNeedsReview =>
      'A aguardar revisão: afirma que está concluído, e nada confirmou';

  @override
  String get goalCardCheckNotRerun => 'Não voltou a ser executada: nada mudou';

  @override
  String get goalCardApproveBody =>
      'Nenhuma verificação confirmou. Encerra-o com a sua palavra, e o objetivo regista que uma pessoa o encerrou sem verificação.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'A aguardar, após segmentos sem progresso.';

  @override
  String get goalHoldDetailLimitParks =>
      'Atingiu os limites de utilização com muita frequência. Reveja e retome.';

  @override
  String get goalHoldDetailInput => 'A aguardar uma resposta na conversa.';

  @override
  String get notifGoalNeedsReview => 'Um objetivo aguarda a sua revisão';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens à sua espera',
      one: '1 item à sua espera',
    );
    return '$_temp0';
  }

  @override
  String get inboxGoalNeedsPerson => 'Objetivo precisa de si';

  @override
  String get improvementRefusalCampaignRequired =>
      'Esta mudança não passou numa avaliação contra a habilidade atual, ou a habilidade mudou depois de ser medida. Execute a avaliação novamente.';

  @override
  String get improvementRefusalChangedSince =>
      'O alvo mudou desde que isto foi proposto. Rejeite e deixe o agente propor novamente.';

  @override
  String get improvementRefusalTargetMissing =>
      'O que esta proposta altera já não existe.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Esta conversa foi revista recentemente. Tente novamente mais tarde.';

  @override
  String get improvementKindMemoryFact => 'Facto da memória';

  @override
  String get scheduleTriggerPrMerged => 'Quando o pull request for fundido';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Quando $pr for fundido';
  }

  @override
  String get goalNextVerifying =>
      'Quando as verificações e a revisão terminarem, ele conclui-se ou continua a trabalhar.';

  @override
  String get goalNextLimit =>
      'Retoma quando o limite de utilização for redefinido.';

  @override
  String get goalNextNeedsReview =>
      'Aprove como concluído ou retome para continuar a trabalhar.';

  @override
  String get goalNextWorking =>
      'Continua a trabalhar, um segmento de cada vez, até estar concluído ou atingir um limite.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Por exemplo $agent: um verificador de outro fornecedor tem menos chance de partilhar os mesmos pontos cegos.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Um verificador de outro fornecedor que o agente do objetivo tem menos chance de partilhar os mesmos pontos cegos.';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Introduza um valor maior que $cap.';
  }

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Ronda $round de $total, $time';
  }

  @override
  String get goalNotFound =>
      'Este objetivo não existe, ou está num espaço que não pode abrir.';

  @override
  String get scheduleWhenBusySkip =>
      'Salta um disparo enquanto o agente está ocupado';

  @override
  String get schedulesEmptyHint =>
      'Os agentes as definem com /loop e /schedule, ou pode criar uma.';

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs execuções',
      one: '1 execução',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips saltos',
      one: '1 salto',
      zero: 'nenhum salto',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get scheduleWhenCron => 'Numa programação cron';

  @override
  String get schedulePresetHourly => 'De hora em hora, em ponto';

  @override
  String get scheduleDeleteTitle => 'Eliminar esta programação?';

  @override
  String get scheduleRemoveBody =>
      'Ela sai da lista. As suas execuções permanecem na conversa.';

  @override
  String get scheduleDeleteBody =>
      'Ela deixa de disparar de vez. As suas execuções permanecem na conversa.';

  @override
  String get scheduleDelete => 'Eliminar';

  @override
  String get scheduleConversationUnknown => 'Uma conversa que pode não ver';

  @override
  String get scheduleFactSkips => 'Saltos';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disparos saltados',
      one: '1 disparo saltado',
      zero: 'Nenhum',
    );
    return '$_temp0';
  }

  @override
  String get scheduleRunPending => 'A aguardar início';

  @override
  String get scheduleNotFound =>
      'Esta programação não existe, ou está num espaço que não pode abrir.';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Cada tarefa corre $repetitions vezes',
      one: 'Cada tarefa corre uma vez',
    );
    return '$_temp0 com a habilidade atual e com a mudança. Gasta no máximo $budget, cobrado deste espaço de trabalho.';
  }

  @override
  String get improvementAdminDecides =>
      'Como administrador, decide sobre esta: ela altera uma habilidade ou uma política do espaço inteiro.';

  @override
  String get improvementCampaignPassed =>
      'A avaliação foi aprovada: correu por completo e a mudança resolveu pelo menos tantas execuções quanto a habilidade atual, o que não prova que ela é melhor. Pode ser aceita.';

  @override
  String get improvementCampaignFailed =>
      'A avaliação não foi aprovada, ou a habilidade mudou depois de ser medida. Execute novamente, ou rejeite a mudança.';

  @override
  String get improvementsSubtitle =>
      'Mudanças que os agentes propuseram para as suas memórias, notas, políticas e habilidades.';

  @override
  String get improvementNotFound =>
      'Esta proposta não existe, ou está num espaço que não pode abrir.';

  @override
  String get dispatchLimitsSubtitle =>
      'Limites de quantas programações e monitores os agentes podem manter, e os seus padrões.';

  @override
  String get goalLaunchFreshHelp =>
      'Cada execução começa sem o histórico da conversa, apenas com o objetivo e as suas notas.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Retomado às $time após o limite de utilização de $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Cancelado às $time. Não foi retomado após o limite de utilização de $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Expirou às $time sem ser retomado após o limite de utilização de $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Não retomado após o limite de utilização de $provider ($time).';
  }

  @override
  String get improvementRefusalQueued =>
      'Uma revisão desta conversa já está a aguardar para correr.';

  @override
  String get workRefusalWakeQueueFull =>
      'Já há despertares demais a aguardar aqui. Tente novamente quando alguns tiverem corrido.';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens retidas no limite de utilização',
      one: '1 mensagem retida no limite de utilização',
    );
    return '$_temp0';
  }

  @override
  String goalCardWaitingNext(String time) {
    return 'A aguardar o que ele preparou · verifica novamente até $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Introduza no máximo $max.';
  }

  @override
  String get scheduleWakeStatePending => 'A aguardar';

  @override
  String get scheduleWakeStateClaimed => 'A iniciar';

  @override
  String get scheduleWakeStateSkipped => 'Saltado';

  @override
  String get steeringRefusalHeldByLimit =>
      'Mensagens que uma pausa por limite de utilização retém não podem ser enviadas manualmente enquanto ela aguarda.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Mensagens que uma pausa por limite de utilização retém não podem ser enviadas manualmente enquanto ela aguarda. O limite é redefinido às $time.';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'A avaliação não correu por completo.';

  @override
  String get goalCardApproveNotYours =>
      'Apenas a pessoa que iniciou a execução do pipeline pode aprovar a conclusão deste objetivo.';

  @override
  String get documentCanvasToolLaser => 'Apontador laser';

  @override
  String get documentCanvasToolLock =>
      'Manter a ferramenta ativa depois de desenhar';

  @override
  String get documentCanvasBringToFront => 'Trazer para a frente';

  @override
  String get documentCanvasLink => 'Ligação';

  @override
  String get documentCanvasStrokeColor => 'Cor do contorno';

  @override
  String get documentCanvasStrokeWidth => 'Espessura do contorno';

  @override
  String get documentCanvasStrokeStyle => 'Estilo do contorno';

  @override
  String get documentCanvasFont => 'Tipo de letra';

  @override
  String get documentCanvasFontSize => 'Tamanho do tipo de letra';

  @override
  String get documentCanvasTextAlignCenter => 'Centrar';

  @override
  String get documentCanvasLinkEdit => 'Editar ligação';

  @override
  String get documentCanvasFindNoResults => 'Sem resultados';

  @override
  String get documentCanvasFindNext => 'Resultado seguinte';
}
