// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Impossible d\'envoyer maintenant : $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Votre réponse n\'a pas été transmise. La question a peut-être déjà reçu une réponse, ou l\'agent a cessé d\'attendre.';

  @override
  String get succeeded => 'Réussi';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Nouvelle tentative n° $number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Démarrage · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Suivi de l\'activité en direct';

  @override
  String get agentActivityJumpToLatest => 'Aller au plus récent';

  @override
  String get agentActivityLoadFailed =>
      'Impossible de charger l\'activité de cette exécution';

  @override
  String get agentActivityNotRecorded =>
      'Aucune activité n\'a été enregistrée pour cette exécution';

  @override
  String get agentActivityNotRecordedHint =>
      'Les exécutions terminées avant l\'activation de la capture d\'activité n\'ont pas de chronologie.';

  @override
  String get agentActivityRunUnavailable =>
      'Cette exécution n\'est plus disponible';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Sous-agent de $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'La capture d\'activité est indisponible sur le serveur connecté';

  @override
  String get agentActivityUnsupportedHint =>
      'Redémarrez l\'application pour qu\'elle utilise la dernière version du serveur.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Mettez à jour le serveur connecté et redémarrez son processus cc_server.';

  @override
  String get agentActivityWaiting => 'En attente d\'activité…';

  @override
  String get created => 'Créé';

  @override
  String dictationStart(String shortcut) {
    return 'Démarrer la dictée ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Arrêter la dictée ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Maintenir pour parler ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Relâcher pour arrêter';

  @override
  String get dictationFinalizing => 'Finalisation…';

  @override
  String get dictationListening => 'Écoute…';

  @override
  String get dictationUnavailable =>
      'La dictée nécessite un modèle vocal sur le serveur hôte. Configurez-en un dans les paramètres vocaux.';

  @override
  String get dictationFailedToStart => 'Impossible de démarrer la dictée';

  @override
  String get dictationHoldToTalkTitle => 'Maintenir pour parler';

  @override
  String get dictationHoldToTalkDescription =>
      'Maintenez le bouton du micro ou le raccourci pour dicter, puis relâchez pour arrêter. Sinon, appuyez une fois pour démarrer et de nouveau pour arrêter.';

  @override
  String get focusConversation => 'Afficher la conversation';

  @override
  String get ideAgentActivity => 'Activité de l\'agent';

  @override
  String get keybindingPushToTalk => 'Appuyer pour parler';

  @override
  String get agentPermissions => 'Autorisations des agents';

  @override
  String get agentPermissionsSettingsDescription =>
      'Décidez ce que les agents peuvent faire seuls, ce qu\'ils doivent d\'abord demander et ce qu\'ils ne peuvent jamais faire — par espace de travail ou par espace.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Définissez une décision pour chaque type d\'effet. Les règles se cascadent : l\'espace prime sur l\'espace de travail, qui prime sur le préréglage du mode. La règle la plus précise l\'emporte.';

  @override
  String get guardrailLoading => 'Chargement des règles…';

  @override
  String get guardrailRulesLoadFailed =>
      'Impossible de charger les règles d\'autorisation.';

  @override
  String get guardrailScopeWorkspace => 'Espace de travail';

  @override
  String get guardrailScopeSpace => 'Espace';

  @override
  String get guardrailSelectSpace => 'Sélectionner un espace';

  @override
  String get guardrailNoSpaces =>
      'Aucun espace dans cet espace de travail pour l\'instant.';

  @override
  String get guardrailClassFileDelete => 'Supprimer un fichier';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Écrire hors de l\'arbre de travail';

  @override
  String get guardrailClassGitCommit => 'Créer un commit';

  @override
  String get guardrailClassGitPush => 'Pousser vers un dépôt distant';

  @override
  String get guardrailClassPrCreate => 'Ouvrir une pull request';

  @override
  String get guardrailClassPrPublish =>
      'Mettre à jour ou fusionner une pull request';

  @override
  String get guardrailClassVendorSyncWrite =>
      'Écrire dans un outil de suivi externe';

  @override
  String get guardrailClassNetworkEgress => 'Accéder au réseau';

  @override
  String get guardrailClassSecretAccess => 'Lire un secret';

  @override
  String get guardrailClassPackageInstall => 'Installer un paquet';

  @override
  String get guardrailClassProcessSpawn => 'Exécuter un processus';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Modifier la structure de l\'espace de travail';

  @override
  String get guardrailClassEnclosureControl => 'Piloter une enceinte (rig)';

  @override
  String get navRigs => 'Rigs';

  @override
  String get rigsUnsupportedServer =>
      'Ce serveur ne peut héberger aucune surface rig. Vérifiez la configuration requise pour l’hôte sur la machine que vous souhaitez utiliser.';

  @override
  String get rigSurfaceComputer => 'Ordinateur';

  @override
  String get rigSurfaceBrowser => 'Navigateur';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'Simulateur iOS';

  @override
  String get rigSurfaceAppWindow => 'Fenêtre d\'application';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Un $engine jetable, isolé de votre machine. Ouvrez un autre moteur pour comparer la même page côte à côte.';
  }

  @override
  String get rigPhaseReady => 'Prêt';

  @override
  String get rigPhaseStarting => 'Démarrage';

  @override
  String get rigPhaseParked => 'En veille';

  @override
  String get rigPhaseClosing => 'Fermeture';

  @override
  String get rigPhaseClosed => 'Fermé';

  @override
  String get rigPhaseFailed => 'Échec';

  @override
  String get rigPhaseUnknown => 'Inconnu';

  @override
  String get rigNotAccelerated => 'Émulé';

  @override
  String get rigAudioListen => 'Écouter la machine';

  @override
  String get rigAudioMute => 'Couper le son de la machine';

  @override
  String get rigYouHaveControl => 'Vous avez le contrôle';

  @override
  String get rigBackendAvailable => 'Disponible';

  @override
  String get rigBackendUnavailable => 'Indisponible';

  @override
  String get rigEgressNotEnforced =>
      'Le réseau n\'est pas cloisonné sur ce backend — il gère sa propre connectivité.';

  @override
  String get rigStartMachine => 'Démarrer la machine';

  @override
  String get rigStartHint =>
      'Démarre une VM jetable partagée avec vos agents pour cette conversation. Elle est détruite à sa fermeture et rien de ce qui s\'y passe ne touche votre ordinateur.';

  @override
  String get rigStartAndroidHint =>
      'Se connecte à un émulateur Android déjà en cours d’exécution sur le serveur. L’accès au réseau n’est pas isolé.';

  @override
  String get rigStartIosHint =>
      'Crée un simulateur iOS temporaire sur un serveur macOS. Il est supprimé à la fermeture de l’environnement de test ; l’accès au réseau n’est pas isolé.';

  @override
  String get rigTechnicalDetails => 'Détails techniques';

  @override
  String get rigStopMachine => 'Arrêter la machine';

  @override
  String get rigHomeButton => 'Accueil';

  @override
  String get rigRotateClockwise => 'Pivoter dans le sens horaire';

  @override
  String get rigRotateCounterclockwise => 'Pivoter dans le sens antihoraire';

  @override
  String get rigTakeScreenshot => 'Prendre une capture';

  @override
  String get rigScreenshotSaved => 'Capture enregistrée';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Impossible d’enregistrer la capture : $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Ce serveur ne peut pas héberger ce type de machine.';

  @override
  String get rigTabNeedsConversation =>
      'Ouvrez d\'abord une conversation — une machine appartient à l\'une d\'elles, pour que vos agents et vous regardiez le même écran.';

  @override
  String get ideMenuSectionTools => 'Outils';

  @override
  String get ideMenuSectionMachines => 'Machines';

  @override
  String get ideMenuSectionReopen => 'Rouvrir';

  @override
  String get ideMenuSearchHint => 'Rechercher';

  @override
  String get ideMenuNoMatches => 'Aucun résultat';

  @override
  String get rigMenuComputer => 'Ordinateur';

  @override
  String get rigMenuBrowser => 'Navigateur';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'Simulateur iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Fermer $name ?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'La machine continue de tourner en arrière-plan : rouvrez-la quand vous voulez depuis la barre latérale. Éteignez-la pour libérer sa mémoire tout de suite.';

  @override
  String get ideCloseKeepBodyShell =>
      'La commande continue en arrière-plan : rouvrez le shell quand vous voulez depuis la barre latérale. Terminez-le pour arrêter ce qu\'il fait.';

  @override
  String get ideCloseKeepBodyAgent =>
      'L\'agent continue de travailler en arrière-plan : rouvrez la conversation quand vous voulez depuis la barre latérale. Arrêtez-le pour terminer l\'exécution.';

  @override
  String get ideCloseKeepRunning => 'Laisser tourner';

  @override
  String get ideCloseShutDownMachine => 'Éteindre';

  @override
  String get ideCloseEndShell => 'Terminer le shell';

  @override
  String get ideCloseStopAgent => 'Arrêter l\'agent';

  @override
  String get rigsSettingsSubtitle =>
      'Ce que ce serveur peut démarrer, les images de base nécessaires et les machines en cours';

  @override
  String get rigsCapabilitiesTitle => 'Ce serveur';

  @override
  String get rigInstallIosAutomation =>
      'Installer la passerelle d’automatisation iOS';

  @override
  String get rigInstallingIosAutomation =>
      'Installation de la passerelle d’automatisation iOS…';

  @override
  String get rigIosAutomationInstalled =>
      'Passerelle d’automatisation iOS installée';

  @override
  String get rigsImagesTitle => 'Images de base';

  @override
  String get rigsImagesHint =>
      'Chaque rig démarre depuis l\'une de ces images en lecture seule. Chaque session écrit dans une surcouche jetable, donc un rig ne peut jamais modifier ce dont part le suivant.';

  @override
  String get rigsRunningTitle => 'En cours';

  @override
  String get rigsNoneRunning => 'Aucune machine en cours.';

  @override
  String get rigsCustomImagesTitle =>
      'Images personnalisées (cet espace de travail)';

  @override
  String get rigsCustomImagesHint =>
      'Pointez le Terminal (VM) ou le Navigateur (VM) vers votre propre image — étendez celles par défaut avec les outils de votre projet, ou utilisez-en une compatible depuis un registre. Les nouvelles machines l\'utilisent ; celles en cours gardent la leur. Voir le guide des rigs pour ce qu\'une image doit fournir.';

  @override
  String get rigsCustomTerminalImageLabel => 'Image du Terminal (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'Image du Navigateur (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'par ex. ghcr.io/acme/dev-shell:1.2 — vide pour la valeur par défaut';

  @override
  String get rigsCustomImageInvalid =>
      'Saisissez une référence de registre comme repo/nom:tag. Les chemins locaux et archives ne sont pas autorisés.';

  @override
  String get rigsCustomImageSaved =>
      'Enregistré. Les nouvelles machines démarrent cette image ; celles en cours gardent la leur.';

  @override
  String get rigsEgressTitle =>
      'Sortie réseau du navigateur (cet espace de travail)';

  @override
  String get rigsEgressHint =>
      'Hôtes supplémentaires accessibles au navigateur enfermé — un par ligne : un hôte exact (api.example.com) ou un joker pour ses sous-domaines (*.example.com). Le site du produit reste autorisé dans tous les cas. Les nouvelles machines utilisent la liste ; celles en cours gardent celle de leur démarrage.';

  @override
  String rigsEgressInvalid(String host) {
    return '« $host » n\'est pas un hôte valide.';
  }

  @override
  String get rigsEgressSaved =>
      'Enregistré. Les nouvelles machines navigateur autorisent ces hôtes ; celles en cours gardent les leurs.';

  @override
  String get rigImageInstalled => 'Installée';

  @override
  String get rigImageNotDownloaded => 'Non téléchargée';

  @override
  String get rigImageNotPublished => 'Non publiée';

  @override
  String get rigImageNotPublishedHint =>
      'Aucune image n\'a encore été publiée pour ceci, il n\'y a donc rien à télécharger. Importez une image disque compatible pour l\'activer.';

  @override
  String get rigImageDownload => 'Télécharger';

  @override
  String get rigImageDownloading => 'Téléchargement…';

  @override
  String get rigImageImport => 'Importer';

  @override
  String get rigImageImportMessage =>
      'Chemin vers une image disque qcow2 sur le système de fichiers du serveur. Elle est copiée dans le magasin d\'images, le fichier peut donc être déplacé ensuite.';

  @override
  String get rigConnectingStream => 'Connexion au rig';

  @override
  String get rigStreamNotAllowed => 'Vous n\'avez pas accès à ce rig.';

  @override
  String get rigStreamNotRunning => 'Ce rig n\'est plus en cours d\'exécution.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'La vue en direct nécessite ffmpeg sur cet hôte. Installez ffmpeg puis rouvrez l\'onglet.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'La vue en direct nécessite l\'enregistrement de l\'écran. Accordez-le à Control Center dans Réglages Système, puis rouvrez l\'onglet.';

  @override
  String get rigStreamEnded => 'La vue en direct s\'est terminée.';

  @override
  String get rigStreamFailed => 'Impossible d\'ouvrir la vue en direct.';

  @override
  String get rigStreamDisconnected => 'Non connecté à un serveur.';

  @override
  String rigDropSendingOne(String name) {
    return 'Copie de « $name » dans la machine…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Copie de $count fichiers dans la machine…';
  }

  @override
  String get rigTerminalDropSending => 'Copie dans la machine…';

  @override
  String get rigTerminalPasteImage =>
      'Image collée enregistrée dans la machine';

  @override
  String get rigPortsTitle => 'Ports transférés';

  @override
  String get rigPortsTooltip => 'Ports ouverts dans cette machine';

  @override
  String get rigPortsEmpty =>
      'Rien n\'écoute encore. Démarrez un serveur dans le terminal — un serveur de dev sur le port 3000 apparaît ici.';

  @override
  String get rigPortsAdd => 'Ajouter un port';

  @override
  String get rigPortsAddHint => 'Port invité à transférer (par ex. 3000)';

  @override
  String get rigPortsAutoForward => 'Transfert automatique des ports';

  @override
  String get rigPortsCopyUrl => 'Copier l\'URL locale';

  @override
  String rigPortsCopiedUrl(String url) {
    return '$url copié';
  }

  @override
  String get rigPortsStopForward => 'Arrêter le transfert';

  @override
  String get rigPortsExposeLan => 'Partager sur le réseau local';

  @override
  String get rigPortsLanPrivate => 'Local uniquement';

  @override
  String get rigPortsLanShared => 'Sur le réseau';

  @override
  String get rigPortsSetDomain => 'Définir un domaine navigateur (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domaine pour le Navigateur (VM), par ex. myapp.test — accessible là, pas sur l\'hôte';

  @override
  String get rigPortsProcessUnknown => 'processus inconnu';

  @override
  String get rigPortsInactive => 'n\'écoute pas';

  @override
  String get rigPortsTooltipHost => 'Ports ouverts dans ce terminal';

  @override
  String get rigPortsEmptyHost =>
      'Rien n’écoute encore dans ce terminal. Démarrez un serveur et il apparaît ici.';

  @override
  String get rigPortsAddHintHost => 'Port à mapper (ex. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Port local (facultatif)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port dans le navigateur (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'navigateur (VM) non attaché';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port sur Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android non attaché';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images de base à télécharger',
      one: '1 image de base à télécharger',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Autoriser';

  @override
  String get guardrailDecisionPrompt => 'Demander d\'abord';

  @override
  String get guardrailDecisionDeny => 'Refuser';

  @override
  String get guardrailSourceThisScope => 'Cette portée';

  @override
  String get guardrailSourceDefault => 'Valeur par défaut';

  @override
  String get guardrailSourcePreset => 'Préréglage du mode';

  @override
  String get guardrailSourceInherited => 'Hérité';

  @override
  String get guardrailClearToInherited => 'Revenir à la valeur héritée';

  @override
  String get guardrailWhatIf => 'Et si ?';

  @override
  String get guardrailWhatIfDescription =>
      'Voyez comment les règles actuelles trancheraient une action, avec la même logique que celle appliquée aux agents.';

  @override
  String get guardrailProbeActionLabel => 'Action';

  @override
  String get guardrailProbeCommandLabel => 'Commande (facultatif)';

  @override
  String get guardrailProbeCommandHint => 'ex. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Espace (facultatif)';

  @override
  String get guardrailProbeNone => 'Aucun';

  @override
  String get guardrailProbeModeLabel => 'Mode';

  @override
  String get guardrailProbeResult => 'Résultat';

  @override
  String get guardrailProbeSource => 'Source :';

  @override
  String get guardrailAdapterHarness => 'Harnais intégré';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'coût';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount délégué';
  }

  @override
  String get obsStatDuration => 'durée';

  @override
  String get obsStatTokens => 'jetons';

  @override
  String get obsStatTools => 'outils';

  @override
  String get openAgentActivity => 'Ouvrir l\'activité';

  @override
  String get navCalendar => 'Calendrier';

  @override
  String get serverConnection => 'Connexion au serveur';

  @override
  String get serverModeLocal => 'Exécuter dans cette application';

  @override
  String get serverModeLocalDescription =>
      'Control Center exécute son propre serveur sur cet ordinateur et conserve vos données en local.';

  @override
  String get serverRemoteUrl => 'URL du serveur';

  @override
  String get serverRemoteDeviceId => 'Identifiant de l\'appareil';

  @override
  String get serverRemotePairingKey => 'Clé d\'appairage';

  @override
  String get serverRemotePairingKeyHint =>
      'Collez la clé d\'appairage du serveur distant';

  @override
  String get serverSetupInviteCode => 'Code d\'invitation';

  @override
  String get serverSetupInviteCodeHint =>
      'Collez un code d\'invitation à usage unique (laissez vide pour utiliser une clé d\'appairage)';

  @override
  String get serverDiscoveryTooltip =>
      'Rechercher des serveurs sur votre réseau';

  @override
  String get serverDiscoveryTitle => 'Serveurs sur votre réseau';

  @override
  String get serverDiscoverySearching => 'Recherche de serveurs…';

  @override
  String get serverDiscoveryEmpty =>
      'Aucun serveur trouvé. Vérifiez que le serveur est en cours d\'exécution et que cet appareil peut l\'atteindre, puis relancez la recherche.';

  @override
  String get serverDiscoveryRefresh => 'Relancer la recherche';

  @override
  String get serverListActive => 'Actif';

  @override
  String get serverListSwitch => 'Basculer';

  @override
  String get serverListAddTitle => 'Ajouter un serveur';

  @override
  String get serverListRemoveActiveHint =>
      'Basculez vers un autre serveur avant de supprimer celui-ci.';

  @override
  String get serverSwitchFailedTitle => 'Impossible de changer de serveur';

  @override
  String get serverListInsecureBadge => 'Non sécurisé';

  @override
  String get connectionPathLocal => 'Local';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Arrêt en cours';

  @override
  String get shutdownSubtitle => 'Fermeture du serveur local';

  @override
  String get shutdownServiceApprovals => 'Approbations';

  @override
  String get shutdownServiceBackgroundJobs => 'Tâches en arrière-plan';

  @override
  String get shutdownServiceScheduler => 'Planificateur de tâches';

  @override
  String get shutdownServiceCalendar => 'Synchro du calendrier';

  @override
  String get shutdownServiceWeather => 'Météo';

  @override
  String get shutdownServiceSoundscape => 'Paysage sonore';

  @override
  String get shutdownServiceMeetings => 'Réunions';

  @override
  String get shutdownServiceVoiceModels => 'Modèles vocaux';

  @override
  String get shutdownServiceNetworking => 'Réseau';

  @override
  String get shutdownServicePresence => 'Présence';

  @override
  String get shutdownServiceDataSync => 'Synchro des données';

  @override
  String get shutdownServiceDeviceRelay => 'Relais d’appareils';

  @override
  String get shutdownServiceMcpConnections => 'Connexions MCP';

  @override
  String get shutdownServiceCodeEditors => 'Éditeurs de code';

  @override
  String get serverSharingTitle => 'Partager ce serveur';

  @override
  String get serverSharingDescription =>
      'Rendez ce serveur accessible depuis vos autres appareils. Rien n\'est exposé publiquement tant que vous n\'activez pas de tunnel ci-dessous. Les invitations d\'appairage intègrent automatiquement les adresses actuelles du serveur — créez-les dans les paramètres de l\'espace de travail.';

  @override
  String get serverSharingUnavailable =>
      'Les contrôles de partage ne sont pas disponibles sur ce serveur.';

  @override
  String get serverSharingMdnsLabel => 'Découverte LAN';

  @override
  String get serverSharingMdnsOn =>
      'Ce serveur est annoncé sur votre réseau local (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Ce serveur n\'est pas annoncé sur votre réseau local (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunnel';

  @override
  String get serverSharingTunnelHelper =>
      'Activer un tunnel rend ce serveur accessible depuis Internet. L\'exposition publique est facultative et désactivée par défaut.';

  @override
  String get serverSharingProviderOff => 'Désactivé';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'URL publique';

  @override
  String get serverSharingTunnelStarting => 'Démarrage du tunnel…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Erreur du tunnel : $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Le tunnel est actif. Accédez-y via votre nom d\'hôte DNS configuré.';

  @override
  String get serverSharingRelayLabel => 'Relais';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Relayé ce mois-ci : $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Sessions relais actives : $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Impossible de mettre à jour le partage';

  @override
  String get pairNewClient => 'Associer un nouveau client';

  @override
  String get pairClientNameHint => 'Nommez ce client (ex. PC portable)';

  @override
  String get pairClientTypeWeb => 'Navigateur web';

  @override
  String get pairClientTypeDesktop => 'Application de bureau';

  @override
  String get pairClientTypePhone => 'Téléphone';

  @override
  String get pairAction => 'Associer';

  @override
  String get revoke => 'Révoquer';

  @override
  String get pairCredentialsIntro =>
      'Connectez le nouveau client avec ces informations, ou ouvrez le lien dessus.';

  @override
  String get pairLinkLabel => 'Lien';

  @override
  String get pairScanQr =>
      'Scannez ce QR code avec l\'appareil photo de votre téléphone pour l\'associer.';

  @override
  String get pairServerUnreachableTitle => 'Inaccessible';

  @override
  String get pairServerUnreachable =>
      'Les autres appareils ne peuvent pas joindre ce serveur directement, donc un nouveau client ne peut pas se connecter. Définissez l\'URL publique du serveur pour associer d\'autres clients.';

  @override
  String get serverSetupRunLocal => 'Exécuter dans cette application';

  @override
  String get serverSetupConnect => 'Se connecter';

  @override
  String get serverSetupInvalidUrl =>
      'Saisissez une URL de serveur ws:// ou wss:// valide.';

  @override
  String get serverSetupCouldNotConnect => 'Connexion impossible';

  @override
  String get serverSetupErrorUnreachable =>
      'Nous n\'avons pas pu joindre le serveur. Vérifiez qu\'il est en cours d\'exécution et que cet appareil peut l\'atteindre (même réseau ou relais).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'L\'identité du serveur ne correspond pas à celle enregistrée sur cet appareil. Si le serveur a été réinstallé ou réinitialisé, supprimez le serveur enregistré et recommencez l\'appairage.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Le serveur a rejeté cet appareil. Vérifiez que la clé d\'appairage et l\'identifiant de l\'appareil correspondent à ceux fournis par le serveur.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Ce code d\'invitation est invalide ou a expiré. Demandez-en un nouveau.';

  @override
  String get serverSetupErrorGeneric =>
      'Une erreur est survenue lors de la connexion. Dépliez les détails techniques ci-dessous pour plus d\'informations.';

  @override
  String get serverSetupErrorDetails => 'Détails techniques';

  @override
  String get serverActivityTitle => 'Activité du serveur';

  @override
  String get serverActivityStarting => 'Démarrage du serveur local…';

  @override
  String get serverActivityConnecting => 'Connexion au serveur…';

  @override
  String get serverActivityStartFailed => 'Impossible de démarrer le serveur';

  @override
  String get serverActivityDownloadFailed => 'Échec du téléchargement';

  @override
  String get serverActivityStatusUnavailable =>
      'Impossible de lire l\'état du modèle';

  @override
  String get serverActivityPreparingModel => 'Préparation du modèle…';

  @override
  String get serverActivityPortInUse =>
      'Le port du serveur est déjà utilisé. Arrêtez l\'autre processus ou choisissez un autre port sur le serveur.';

  @override
  String get serverActivityStartFailedHint =>
      'Consultez les détails techniques, puis réessayez depuis la configuration du serveur.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de plus',
      one: '1 de plus',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements',
      one: '1 événement',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Réduire les événements sur la journée';

  @override
  String get calendarExpandAllDay => 'Développer les événements sur la journée';

  @override
  String get calendarViewMonth => 'Mois';

  @override
  String get calendarViewWeek => 'Semaine';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Connecter Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Synchronisez votre Google Calendar pour voir vos événements ici et être averti avant le début des réunions.';

  @override
  String get calendarDisconnect => 'Déconnecter';

  @override
  String get calendarReconnect => 'Reconnecter';

  @override
  String get calendarEmptyNoEvents => 'Aucun événement dans cette période';

  @override
  String get calendarJoinMeet => 'Rejoindre la réunion';

  @override
  String get calendarJoinAndRecord => 'Rejoindre et enregistrer';

  @override
  String get calendarRecordFailed => 'Impossible de démarrer l\'enregistrement';

  @override
  String get calendarFromCalendar => 'Depuis le calendrier';

  @override
  String get calendarLinkedMeeting => 'Réunion liée';

  @override
  String get calendarToday => 'Aujourd\'hui';

  @override
  String get calendarAllDay => 'Toute la journée';

  @override
  String calendarWeekNumber(int number) {
    return 'Semaine $number';
  }

  @override
  String get calendarPreviousPeriod => 'Précédent';

  @override
  String get calendarNextPeriod => 'Suivant';

  @override
  String calendarLastSynced(String time) {
    return 'Synchronisé $time';
  }

  @override
  String get calendarNeverSynced => 'Pas encore synchronisé';

  @override
  String get calendarSyncing => 'Synchronisation…';

  @override
  String get calendarViewDay => 'Jour';

  @override
  String get calendarShow => 'Afficher';

  @override
  String get calendarHide => 'Masquer';

  @override
  String get calendarRsvpGoing => 'Présent ?';

  @override
  String get calendarRsvpYes => 'Oui';

  @override
  String get calendarRsvpNo => 'Non';

  @override
  String get calendarRsvpMaybe => 'Peut-être';

  @override
  String get calendarRsvpFailed => 'Impossible de mettre à jour votre réponse';

  @override
  String get calendarNewEvent => 'Nouvel événement';

  @override
  String get calendarComposerTitleHint => 'Ajouter un titre';

  @override
  String get calendarComposerStarts => 'Début';

  @override
  String get calendarComposerEnds => 'Fin';

  @override
  String get calendarComposerDate => 'Date';

  @override
  String get calendarComposerEndDate => 'Dernier jour';

  @override
  String get calendarComposerGuestsHint => 'Ajouter des invités par e-mail';

  @override
  String get calendarComposerMeet => 'Ajouter un lien Google Meet';

  @override
  String get calendarComposerLocationHint => 'Ajouter un lieu';

  @override
  String get calendarComposerDescriptionHint => 'Ajouter une description';

  @override
  String get calendarComposerCalendar => 'Calendrier';

  @override
  String get calendarComposerTitleRequired =>
      'Ajoutez un titre pour enregistrer l\'événement';

  @override
  String get calendarComposerInvalidGuests =>
      'L\'une des adresses e-mail des invités n\'est pas valide';

  @override
  String get calendarComposerEndBeforeStart =>
      'L\'événement doit se terminer après son début';

  @override
  String get calendarComposerSaveFailed =>
      'Impossible de créer l\'événement. Réessayez.';

  @override
  String get calendarComposerGuestsNotified =>
      'Les invités reçoivent une invitation par e-mail de la part de Google.';

  @override
  String get calendarDeleteEvent => 'Supprimer l\'événement';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Supprimer « $title » ?';
  }

  @override
  String get calendarDeleteConfirmBody => 'Il est supprimé de Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Il est supprimé de Google Calendar, et tous les invités sont informés de son annulation.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Il est supprimé de votre seul calendrier. L\'organisateur et les autres invités le conservent.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Seule cette occurrence est supprimée ; le reste de la série est conservé.';

  @override
  String get calendarDeleteFailed =>
      'Impossible de supprimer l\'événement. Réessayez.';

  @override
  String get calendarMoveFailed =>
      'Impossible de déplacer l\'événement. Il est revenu à sa place d\'origine.';

  @override
  String get activityCreatedCalendarEvent =>
      'A créé un événement de calendrier';

  @override
  String get activityMovedCalendarEvent =>
      'A déplacé un événement de calendrier';

  @override
  String get activityDeletedCalendarEvent =>
      'A supprimé un événement de calendrier';

  @override
  String get calendarAddAccount => 'Ajouter un compte de calendrier';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Connectez un compte Google pour synchroniser les événements dans cet espace de travail. Ces calendriers sont les vôtres ici.';

  @override
  String get calendarSyncNow => 'Synchroniser';

  @override
  String get calendarNoWorkspace =>
      'Sélectionnez un espace de travail pour voir son calendrier';

  @override
  String get notificationMeetingStartsSoon => 'Réunion imminente';

  @override
  String get notifyMeetingStartsSoon =>
      'Lorsqu\'une réunion du calendrier est sur le point de commencer';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Agenda déconnecté';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Reconnectez $email pour reprendre la synchronisation';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Reconnectez votre agenda pour reprendre la synchronisation';

  @override
  String get notifyCalendarAuthExpired =>
      'Lorsqu\'un compte d\'agenda doit être reconnecté';

  @override
  String get notificationRigStatusChanged => 'Mises à jour des enclos';

  @override
  String get notifyRigStatusChanged =>
      'Lorsqu\'un enclos est repris, récupéré ou échoue';

  @override
  String get notificationRigTakenOver => 'Enclos repris';

  @override
  String get notificationRigTakenOverBody =>
      'Une personne pilote la machine ; l\'agent peut observer mais pas agir.';

  @override
  String get notificationRigReleased => 'Contrôle de l\'enclos rendu';

  @override
  String get notificationRigReleasedBody => 'L\'agent a récupéré la machine.';

  @override
  String get notificationRigReclaimed => 'Enclos récupéré';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Elle est restée inactive, la machine a donc été fermée pour libérer de la mémoire.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Elle a atteint sa limite de temps et a été fermée.';

  @override
  String get notificationRigFailed => 'Échec de l\'enclos';

  @override
  String get notificationRigFailedBody =>
      'L\'hyperviseur est mort en dessous. Rouvrez la machine pour continuer.';

  @override
  String get calendarAlertLeadTime => 'Délai d\'alerte';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Combien de temps avant une réunion vous prévenir';

  @override
  String calendarConnectedAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count participants';
  }

  @override
  String get calendarEventLabel => 'Événement';

  @override
  String get calendarRecurring => 'Événement récurrent';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Organisateur';

  @override
  String get calendarYou => 'Vous';

  @override
  String get calendarShowFewer => 'Afficher moins';

  @override
  String get calendarRsvpAwaiting => 'En attente';

  @override
  String calendarParticipantsCount(int count) {
    return '$count participants';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Voir les $count participants';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count oui';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count non';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count peut-être';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count en attente';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count minutes';
  }

  @override
  String get openInEditorPrompt => 'Ouvrir dans quel éditeur ?';

  @override
  String openInIde(String editor) {
    return 'Ouvrir dans $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Impossible d\'ouvrir $editor : $error';
  }

  @override
  String get profileSearchHint => 'Rechercher des pull requests…';

  @override
  String get stopAgentRun => 'Arrêter l\'exécution';

  @override
  String get stopAgentRunConfirm =>
      'Arrêter cette exécution ? Le travail en cours sera perdu.';

  @override
  String get inProgress => 'En cours';

  @override
  String get drafts => 'Brouillons';

  @override
  String get sortOldest => 'Plus anciennes';

  @override
  String get sortLargest => 'Plus grandes';

  @override
  String get prFilterTooltip => 'Filtrer';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filtres actifs',
      one: '1 filtre actif',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Ajouter un filtre…';

  @override
  String get prFilterFieldHint => 'Filtrer…';

  @override
  String get prFilterCategoryStatus => 'Statut';

  @override
  String get prFilterCategoryAuthor => 'Auteur';

  @override
  String get prFilterCategoryReviewer => 'Relecteurs';

  @override
  String get prFilterCategoryContent => 'Contenu';

  @override
  String get prFilterCategoryRepoOwner => 'Propriétaire du dépôt';

  @override
  String get prFilterCategoryRepoName => 'Nom du dépôt';

  @override
  String get prFilterCategoryOpenedDate => 'Date d\'ouverture';

  @override
  String get prFilterCategoryUpdatedDate => 'Date de mise à jour';

  @override
  String get prFilterQuickToReview => 'Rapide à relire';

  @override
  String get prFilterClearAll => 'Effacer les filtres';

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
      other: '$count options ne correspondant à aucune pull request',
      one: '1 option ne correspondant à aucune pull request',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Le titre ou le corps contient…';

  @override
  String get prFilterNoOptions => 'Aucune option correspondante';

  @override
  String get prFilterChipIs => 'est';

  @override
  String get prFilterChipIsAnyOf => 'est l\'un de';

  @override
  String get prFilterChipContains => 'contient';

  @override
  String get prFilterChipSince => 'depuis';

  @override
  String get prFilterAddFilterButton => 'Ajouter un filtre';

  @override
  String prFilterClearCategory(String category) {
    return 'Effacer le filtre $category';
  }

  @override
  String get prFilterCurrentUser => 'Utilisateur actuel';

  @override
  String get prStatusDraft => 'Brouillon';

  @override
  String get prStatusOpen => 'Ouvert';

  @override
  String get prStatusInReview => 'En révision';

  @override
  String get prStatusChangesRequested => 'Modifications demandées';

  @override
  String get prStatusApproved => 'Approuvé';

  @override
  String get prStatusMerged => 'Fusionné';

  @override
  String get prStatusClosed => 'Fermé';

  @override
  String get prDateWindowDay => 'il y a 1 jour';

  @override
  String get prDateWindowThreeDays => 'il y a 3 jours';

  @override
  String get prDateWindowWeek => 'il y a 1 semaine';

  @override
  String get prDateWindowMonth => 'il y a 1 mois';

  @override
  String get prDateWindowThreeMonths => 'il y a 3 mois';

  @override
  String get prDateWindowSixMonths => 'il y a 6 mois';

  @override
  String get prDateWindowYear => 'il y a 1 an';

  @override
  String get prDisplayOptions => 'Options d\'affichage';

  @override
  String get prDisplayGrouping => 'Regroupement';

  @override
  String get prDisplayOrdering => 'Tri';

  @override
  String get prDisplayShowDrafts => 'Afficher les brouillons';

  @override
  String get prDisplayMergedWindow => 'Fenêtre de fusion';

  @override
  String get prDisplayMergedWindowDay => 'Dernier jour';

  @override
  String get prDisplayMergedWindowWeek => 'Dernière semaine';

  @override
  String get prDisplayMergedWindowMonth => 'Dernier mois';

  @override
  String get prDisplayProperties => 'Propriétés d\'affichage';

  @override
  String get prGroupingRepository => 'Dépôt';

  @override
  String get prGroupingAuthor => 'Auteur';

  @override
  String get prGroupingStatus => 'Statut';

  @override
  String get prGroupingNone => 'Aucun regroupement';

  @override
  String get prPropertyRepository => 'Dépôt';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Branche';

  @override
  String get prPropertyUpdated => 'Mis à jour';

  @override
  String get prPropertyAuthor => 'Auteur';

  @override
  String get prPropertyChecks => 'Vérifications';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Commentaires';

  @override
  String get keybindingOpenFilterMenu => 'Ouvrir le menu de filtres';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sélectionnées',
      one: '1 sélectionnée',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Résumé';

  @override
  String get kbMove => 'déplacer';

  @override
  String get kbSearch => 'rechercher';

  @override
  String get kbViewed => 'vu';

  @override
  String get kbCollapse => 'réduire';

  @override
  String get appearance => 'Apparence';

  @override
  String get appearanceSettingsDescription => 'Thème, langue et typographie.';

  @override
  String get notificationsSettingsDescription =>
      'Choisissez les événements d\'agent et d\'espace de travail qui vous notifient.';

  @override
  String get advanced => 'Avancé';

  @override
  String get accounts => 'Comptes';

  @override
  String get mcpServers => 'Serveurs MCP';

  @override
  String get remoteControlAndDevices => 'Contrôle à distance & appareils';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Apparier les téléphones et configurer le serveur de contrôle à distance.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Les modèles de reconnaissance vocale et de diarisation hébergés par ce serveur.';

  @override
  String get needsSetupLabel => 'Configuration requise';

  @override
  String get collapseSidebar => 'Réduire la barre latérale';

  @override
  String get expandSidebar => 'Développer la barre latérale';

  @override
  String get filterSpacesHint => 'Filtrer les espaces';

  @override
  String noSpacesMatch(String query) {
    return 'Aucun espace ne correspond à « $query »';
  }

  @override
  String get privacy => 'Confidentialité';

  @override
  String get sendDiffContentTitle =>
      'Envoyer le contenu du diff à l\'adaptateur IA';

  @override
  String get diffSharingOnSubtitle =>
      'Les lignes de diff brutes sont incluses dans les invites des agents pour une revue approfondie.';

  @override
  String get diffSharingOffSubtitle =>
      'Les agents utilisent uniquement des métadonnées structurées (chemins de fichiers, numéros de ligne, description de la PR) ; aucun code brut ne quitte l\'application.';

  @override
  String get errorReportingTitle => 'Partager les rapports de plantage';

  @override
  String get errorReportingOnSubtitle =>
      'Les diagnostics de plantage, d\'erreur et de performance sont envoyés pour aider à corriger les bugs.';

  @override
  String get errorReportingOffSubtitle =>
      'Les diagnostics sont désactivés. Aucun rapport de plantage ou d\'erreur n\'est envoyé.';

  @override
  String get onboardingDiagnosticsTitle => 'Aidez à améliorer Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Envoyez des diagnostics de plantage, d\'erreur et de performance pour nous aider à corriger les problèmes plus vite. Vous pouvez modifier ce choix à tout moment dans Réglages → Confidentialité.';

  @override
  String get usageAnalyticsTitle => 'Partager les statistiques d\'utilisation';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Tous les clients de ce serveur envoient des événements d\'utilisation pseudonymisés (écrans, actions, décomptes). Jamais de noms, de contenu de messages, de chemins de fichiers ni d\'adresses e-mail.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Les statistiques d\'utilisation sont désactivées. Aucun client de ce serveur n\'envoie d\'événements d\'utilisation.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Les clients de ce serveur envoient des événements d\'utilisation pseudonymisés. Seul l\'opérateur du serveur peut modifier ce réglage.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Les statistiques d\'utilisation sont désactivées sur ce serveur. Seul l\'opérateur du serveur peut modifier ce réglage.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Envoyez des événements d\'utilisation pseudonymisés depuis tous les clients de ce serveur pour que nous sachions quelles fonctionnalités sont utiles. Jamais de noms, de contenu de messages, de chemins de fichiers ni d\'adresses e-mail. Vous pouvez modifier ce choix à tout moment dans Réglages → Confidentialité.';

  @override
  String get blocked => 'Bloqué';

  @override
  String get idle => 'Inactif';

  @override
  String get noRunsYet => 'Aucune exécution';

  @override
  String get copyPath => 'Copier le chemin';

  @override
  String get copyRelativePath => 'Copier le chemin relatif';

  @override
  String get nameRequired => 'Le nom est requis';

  @override
  String get import => 'Importer';

  @override
  String watchVideoOn(String provider) {
    return 'Regarder la vidéo sur $provider';
  }

  @override
  String get branchTemplate => 'Modèle de nom de branche';

  @override
  String get branchTemplateDescription =>
      'Modèle de la branche créée au démarrage d\'un ticket dans un worktree isolé.';

  @override
  String branchTemplatePreview(String example) {
    return 'Exemple : $example';
  }

  @override
  String get deletePipelineRun => 'Supprimer l\'exécution du pipeline';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Supprimer cette exécution de « $pipeline » ? Cette action est irréversible.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Erreur lors de la suppression de l\'exécution du pipeline : $error';
  }

  @override
  String get deleteTicket => 'Supprimer le ticket';

  @override
  String get ticketStartNeedsSpace => 'Aucun espace où travailler';

  @override
  String get ticketStartWithAi => 'Démarrer avec l’IA';

  @override
  String get ticketOpenConversation => 'Ouvrir la conversation';

  @override
  String get ticketStartNoModelTitle => 'Aucun modèle par défaut';

  @override
  String get ticketStartNoModelBody =>
      'Démarrer un ticket avec l’IA utilise le modèle par défaut de l’espace de travail, et aucun n’est défini. Choisissez-en un dans les Paramètres, puis recommencez.';

  @override
  String get ticketStartOpenModels => 'Ouvrir les paramètres des modèles';

  @override
  String deleteTicketConfirm(String title) {
    return 'Supprimer « $title » ? Cette action est irréversible.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Erreur lors de la suppression du ticket : $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Supprimer « $name » ? Les dépôts liés sur le disque ne sont pas affectés.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Erreur lors de la suppression de l\'espace de travail : $error';
  }

  @override
  String get indexCode => 'Indexer le code';

  @override
  String get indexNoGrammars => 'Grammaires de code non installées';

  @override
  String get indexFailed => 'Échec de l\'indexation';

  @override
  String indexedSymbolsCount(int count) {
    return '$count symboles indexés';
  }

  @override
  String get nodeConfigReducer => 'Réducteur';

  @override
  String get nodeConfigReducerHelp =>
      'Comment fusionner lorsque cette clé de sortie a déjà une valeur';

  @override
  String get nodeConfigTimeoutMs => 'Délai d\'expiration (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Tentatives de réessai';

  @override
  String get nodeConfigContinueOnFail => 'Continuer si cette étape échoue';

  @override
  String get nodeConfigOutputSchema => 'Schéma de sortie (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'Schéma JSON que la sortie de l\'étape doit respecter';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Supprimer les sauvegardes de plus de (jours)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Seules les sauvegardes de cet espace de travail sont supprimées. Saisissez un nombre de jours positif.';

  @override
  String get diffLineDisplay => 'Lignes longues dans les diffs';

  @override
  String get diffLineDisplayDescription =>
      'Renvoyer les lignes longues à la ligne ou les faire défiler horizontalement';

  @override
  String get diffLineWrap => 'Renvoi à la ligne';

  @override
  String get diffLineScroll => 'Défilement horizontal';

  @override
  String get actions => 'Actions';

  @override
  String get activate => 'Activer';

  @override
  String get activity => 'Activité';

  @override
  String get activitySearchHint => 'Rechercher dans l\'activité';

  @override
  String get activityNoMatches => 'Aucune activité ne correspond à vos filtres';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end sur $total';
  }

  @override
  String get activityPreviousPage => 'Page précédente';

  @override
  String get activityNextPage => 'Page suivante';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Pays $country';
  }

  @override
  String get activitySavedWorkspaceLogo =>
      'A enregistré le logo de l\'espace de travail';

  @override
  String activityVerbCreated(String target) {
    return 'A créé $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'A mis à jour $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'A supprimé $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'A ajouté $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'A retiré $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'A invité $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'A modifié $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'A démarré $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'A arrêté $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'A écrit $target';
  }

  @override
  String get activityTargetAgent => 'un agent';

  @override
  String get activityTargetTicket => 'un ticket';

  @override
  String get activityTargetWorkspace => 'un espace de travail';

  @override
  String get activityTargetRepository => 'un dépôt';

  @override
  String get activityTargetMember => 'un membre';

  @override
  String get activityTargetInvite => 'une invitation';

  @override
  String get activityTargetSpace => 'un espace';

  @override
  String get activityTargetMessage => 'un message';

  @override
  String get activityTargetCache => 'un cache';

  @override
  String get activityTargetFile => 'un fichier';

  @override
  String get activityTargetPipeline => 'un pipeline';

  @override
  String get activityTargetProvider => 'un fournisseur';

  @override
  String get activityTargetModel => 'un modèle';

  @override
  String get activityTargetSkill => 'une compétence';

  @override
  String get activityTargetTodo => 'une tâche';

  @override
  String get activityTargetMeeting => 'une réunion';

  @override
  String get activityTargetProject => 'un projet';

  @override
  String get activityTargetTeam => 'une équipe';

  @override
  String get activityTargetDevice => 'un appareil';

  @override
  String get activityTargetPreference => 'une préférence';

  @override
  String get activityTargetBudget => 'un budget';

  @override
  String activityVerbApproved(String target) {
    return 'A approuvé $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'A archivé $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'A assigné $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'A sauvegardé $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'A annulé $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'A effacé $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'A fermé $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'A commité $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'A compacté $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'A terminé $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'A connecté $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'A continué $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'A déconnecté $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'A distribué $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'A vidé $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'A inscrit $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'A estimé $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'A importé $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'A installé $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'A tué $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'A marqué $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'A fusionné $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'A ouvert $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'A mis en pause $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'A interrogé $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'A préparé $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'A traité $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'A publié $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'A affiné $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'A actualisé $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'A enregistré $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'A renommé $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'A réordonné $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'A répondu à $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'A restauré $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'A repris $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'A relancé $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'A rétabli $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'A examiné $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'A exécuté $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'A sélectionné $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'A envoyé $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'A stagé $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'A orienté $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'A soumis $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'A synchronisé $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'A basculé $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'A désinstallé $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'A destagé $target';
  }

  @override
  String get activityTargetActionPolicy => 'une politique d\'action';

  @override
  String get activityTargetGoalRun => 'une exécution d\'objectif';

  @override
  String get activityTargetRunLog => 'un journal d\'exécution';

  @override
  String get activityTargetWorkingMemory => 'une mémoire de travail';

  @override
  String get activityTargetRoutingPolicy => 'une politique de routage';

  @override
  String get activityTargetAutonomy => 'une autonomie';

  @override
  String get activityTargetCalendar => 'un calendrier';

  @override
  String get activityTargetChecker => 'un vérificateur';

  @override
  String get activityTargetEditor => 'un éditeur';

  @override
  String get activityTargetConfirmation => 'une confirmation';

  @override
  String get activityTargetTunnel => 'un tunnel';

  @override
  String get activityTargetConversation => 'une conversation';

  @override
  String get activityTargetCredentials => 'des identifiants';

  @override
  String get activityTargetDictation => 'une dictée';

  @override
  String get activityTargetAgentRun => 'une exécution d\'agent';

  @override
  String get activityTargetEvalSuite => 'une suite d\'évaluation';

  @override
  String get activityTargetWorker => 'un worker';

  @override
  String get activityTargetWorktree => 'un worktree';

  @override
  String get activityTargetMcpServer => 'un serveur MCP';

  @override
  String get activityTargetMemoryAccessGrant =>
      'une autorisation d\'accès à la mémoire';

  @override
  String get activityTargetMemoryDomain => 'un domaine de mémoire';

  @override
  String get activityTargetMemoryFact => 'un fait de mémoire';

  @override
  String get activityTargetMemoryPolicy => 'une politique de mémoire';

  @override
  String get activityTargetFeed => 'un flux';

  @override
  String get activityTargetNote => 'une note';

  @override
  String get activityTargetPipelineRun => 'une exécution de pipeline';

  @override
  String get activityTargetPipelineTrigger => 'un déclencheur de pipeline';

  @override
  String get activityTargetPlan => 'un plan';

  @override
  String get activityTargetPullRequest => 'une pull request';

  @override
  String get activityTargetReview => 'une review';

  @override
  String get activityTargetProcess => 'un processus';

  @override
  String get activityTargetProviderPolicy => 'une politique de fournisseur';

  @override
  String get activityTargetReaction => 'une réaction';

  @override
  String get activityTargetReviewSpace => 'un espace de review';

  @override
  String get activityTargetReviewStudio => 'un studio de review';

  @override
  String get activityTargetServerData => 'des données du serveur';

  @override
  String get activityTargetSoundscape => 'un paysage sonore';

  @override
  String get activityTargetSession => 'une session';

  @override
  String get activityTargetTerminal => 'un terminal';

  @override
  String get activityTargetTicketLink => 'un lien de ticket';

  @override
  String get activityTargetTicketSync => 'une synchronisation de tickets';

  @override
  String get activityTargetProfile => 'un profil';

  @override
  String get activityTargetVoiceProfile => 'un profil vocal';

  @override
  String get activityTargetWeather => 'une prévision météo';

  @override
  String get activityTargetWorkProduct => 'un livrable';

  @override
  String get activityChangedMemberRole => 'A modifié le rôle d\'un membre';

  @override
  String get activityChangedMemberRepoAccess =>
      'A modifié l\'accès d\'un membre aux dépôts';

  @override
  String get activityRefreshedWeather => 'A actualisé la prévision météo';

  @override
  String get activitySetWeatherLocation => 'A défini la localisation météo';

  @override
  String get activityClearedWeatherLocation => 'A effacé la localisation météo';

  @override
  String get activityMarkedAllArticlesRead =>
      'A marqué tous les articles comme lus';

  @override
  String get activityMarkedArticleRead => 'A marqué un article comme lu';

  @override
  String get activityUpdatedSavedArticle =>
      'A mis à jour un article enregistré';

  @override
  String get activityTookOverSession => 'A pris en charge la session';

  @override
  String get activityHandedBackSession => 'A rendu la session';

  @override
  String get activityCommittedAndPushed => 'A commité et pushé';

  @override
  String get activityBackedUpServer => 'A sauvegardé les données du serveur';

  @override
  String get activityRespondedToInvitation =>
      'A répondu à l\'invitation à l\'événement';

  @override
  String get activityDisconnectedCalendar => 'A déconnecté le calendrier';

  @override
  String get activityMarkedFileViewed => 'A marqué un fichier comme vu';

  @override
  String get activityRespondedToApproval =>
      'A répondu à une demande d\'approbation';

  @override
  String get activityChangedTunnel => 'A modifié le paramètre du tunnel';

  @override
  String get activitySentMessageToAgent => 'A envoyé un message à l\'agent';

  @override
  String get activityOpenedReviewSpace => 'A ouvert l’espace de review';

  @override
  String get activityOpenedStandingConversation =>
      'A ouvert la conversation principale';

  @override
  String get activityStartedRecording => 'A démarré l\'enregistrement';

  @override
  String get activityStoppedRecording => 'A arrêté l\'enregistrement';

  @override
  String get activityToggledMcpServer => 'A basculé le serveur MCP';

  @override
  String get activitySavedApiKey => 'A enregistré une clé API';

  @override
  String get activityRemovedProviderCredential =>
      'A retiré un identifiant de fournisseur';

  @override
  String get activityUpdatedLinkedRepos => 'A mis à jour les dépôts liés';

  @override
  String get activityUnlinkedRepo => 'A délié un dépôt';

  @override
  String get activityUpdatedActionItem => 'A mis à jour une action';

  @override
  String get activityAdoptedFirstModelPick =>
      'Un modèle choisi est devenu le modèle par défaut de l’espace de travail';

  @override
  String adRulesCount(int count) {
    return '$count règles de publicités';
  }

  @override
  String get adapter => 'Adaptateur';

  @override
  String get adapters => 'Adaptateurs';

  @override
  String get adaptersAutoDetected =>
      'Exécuteurs d\'agent auto-détectés disponibles sur cette machine. Installez les outils CLI manquants pour activer des exécuteurs supplémentaires.';

  @override
  String get add => 'Ajouter';

  @override
  String get addAComment => 'Ajouter un commentaire';

  @override
  String get addAReaction => 'Ajouter une réaction';

  @override
  String get addASuggestion => 'Ajouter une suggestion';

  @override
  String get addEmoji => 'Ajouter un émoji';

  @override
  String get addFeed => 'Ajouter un flux';

  @override
  String get addressBarHint => 'Saisir une URL';

  @override
  String get addFromFile => 'Ajouter depuis un fichier';

  @override
  String get addGif => 'Ajouter un GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Ajoutez un checkout local pour commencer à le cibler depuis cet espace de travail.';

  @override
  String get addRepository => 'Ajouter un dépôt';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouter $count dépôts',
      one: 'Ajouter le dépôt',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Parcourez les dossiers de la machine qui exécute le serveur et sélectionnez les dépôts git à enregistrer.';

  @override
  String get selectThisFolder => 'Sélectionner ce dossier';

  @override
  String get deselectThisFolder => 'Désélectionner ce dossier';

  @override
  String get goUp => 'Remonter';

  @override
  String get noSubfoldersHere => 'Aucun sous-dossier ici';

  @override
  String get notAGitRepository => 'Ce dossier n\'est pas un dépôt git.';

  @override
  String get addToken => 'Ajouter un jeton';

  @override
  String get addWorkspace => 'Ajouter un espace de travail';

  @override
  String get addWorkspaceEllipsis => 'Ajouter un espace de travail…';

  @override
  String get added => 'Ajouté';

  @override
  String get addingEllipsis => 'Ajout en cours...';

  @override
  String get agent => 'Agent';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversations',
      one: '1 conversation',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en cours',
      one: '1 en cours',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Afficher les sous-conversations';

  @override
  String get conversationHideChildren => 'Masquer les sous-conversations';

  @override
  String conversationTreeMenu(String title) {
    return 'Options pour $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Ouvrir $parent';
  }

  @override
  String get childConversationParent => 'Conversation parente';

  @override
  String get childConversationClose => 'Fermer';

  @override
  String get childConversationTask => 'Tâche';

  @override
  String get agentName => 'Nom de l\'agent';

  @override
  String get agents => 'Agents';

  @override
  String get usersMentionSection => 'Personnes';

  @override
  String get ticketsMentionSection => 'Tickets';

  @override
  String get pullRequestsMentionSection => 'Pull requests';

  @override
  String get meetingsMentionSection => 'Réunions';

  @override
  String get entityRefTicketFallback => 'Ticket';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Réunion';

  @override
  String get aiReview => 'Revue IA';

  @override
  String get all => 'Tout';

  @override
  String get allCommits => 'Tous les commits';

  @override
  String get allSources => 'Toutes les sources';

  @override
  String get allow => 'Autoriser';

  @override
  String get apiKeys => 'Clés API';

  @override
  String get appFont => 'Police de l\'app';

  @override
  String get appLogLevelDebugDescription =>
      'Ajoute les traces détaillées - pour le développement.';

  @override
  String get appLogLevelDebugLabel => 'Débogage';

  @override
  String get appLogLevelErrorDescription =>
      'Seulement les erreurs et exceptions inattendues.';

  @override
  String get appLogLevelErrorLabel => 'Erreur';

  @override
  String get appLogLevelInfoDescription =>
      'Ajoute les messages de cycle de vie et d\'état.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription => 'Aucune sortie console.';

  @override
  String get appLogLevelNoneLabel => 'Aucun';

  @override
  String get appLogLevelVerboseDescription =>
      'Tout. Extrêmement verbeux - à utiliser uniquement pour le débogage.';

  @override
  String get appLogLevelVerboseLabel => 'Verbeux';

  @override
  String get appLogLevelWarningDescription =>
      'Ajoute les avertissements et problèmes récupérables.';

  @override
  String get appLogLevelWarningLabel => 'Avertissement';

  @override
  String get appearanceLanguage => 'Apparence et langue';

  @override
  String get apply => 'Appliquer';

  @override
  String get approve => 'Approuver';

  @override
  String get quickApprovePullRequest => 'Approuver cette pull request';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Approbation requise';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres en attente',
      one: '1 autre en attente',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Approuvé';

  @override
  String get articleNoun => 'Article';

  @override
  String get articlesSubscribed => 'Articles de vos flux abonnés.';

  @override
  String get askAi => 'Ask AI';

  @override
  String get askAiReviewDescription => 'Demander à l\'IA de relire cette PR';

  @override
  String get assignees => 'Assignés';

  @override
  String get attachImage => 'Joindre une image';

  @override
  String get audioInput => 'Entrée audio';

  @override
  String get audioOutput => 'Sortie audio';

  @override
  String get authenticationToken => 'Jeton d\'authentification';

  @override
  String get autoRecommended => 'Auto (recommandé)';

  @override
  String get available => 'Disponible';

  @override
  String get back => 'Retour';

  @override
  String get backLabel => 'Retour';

  @override
  String get backend => 'Back-end';

  @override
  String get blockAdsTrackers =>
      'Bloquer les publicités, traqueurs et bannières de cookies';

  @override
  String get blocking => 'Bloquant';

  @override
  String get bookmarkLabel => 'Signet';

  @override
  String get briefDescription => 'Brève description';

  @override
  String get bugLabel => 'Bug';

  @override
  String get bundledDefaultsNeverUpdated => 'Préchargé - jamais mis à jour';

  @override
  String get cancel => 'Annuler';

  @override
  String get cancelEdit => 'Annuler l\'édition';

  @override
  String get categoryNavigation => 'Navigation';

  @override
  String get change => 'Modifier';

  @override
  String get changesRequested => 'Modifications demandées';

  @override
  String get spacesMentionSection => 'Espaces';

  @override
  String get checkForUpdates => 'Vérifier les mises à jour';

  @override
  String get checking => 'Vérification';

  @override
  String get checkingEllipsis => 'Vérification…';

  @override
  String get chooseAppFont => 'Choisir la police de l\'application';

  @override
  String get chooseCodeFont => 'Choisir la police de code';

  @override
  String get clear => 'Effacer';

  @override
  String get clickToRetry => 'Cliquer pour réessayer';

  @override
  String get close => 'Fermer';

  @override
  String get closeEsc => 'Fermer (Échap)';

  @override
  String get closeReader => 'Fermer le lecteur';

  @override
  String get closed => 'Fermé';

  @override
  String get codeFont => 'Police de code';

  @override
  String get codeFontLigatures => 'Ligatures de la police de code';

  @override
  String get codeFontLigaturesDescription =>
      'Afficher les ligatures de programmation (=>, !=, ->) sous forme de glyphes combinés dans le code et les diffs';

  @override
  String get markdownTabSize => 'Taille de tabulation';

  @override
  String get markdownTabSizeDescription =>
      'Nombre d\'espaces ajoutés par la touche Tab lors de la rédaction de Markdown';

  @override
  String get collapse => 'Réduire';

  @override
  String get commandPalette => 'Palette de commandes';

  @override
  String get commandPaletteOrgMembers => 'Organization members';

  @override
  String get commandPaletteBrowseTeam => 'Browse team';

  @override
  String get commandPaletteBrowseTeamDesc => 'View all organization members';

  @override
  String get compactDone =>
      'Conversation compactée. L\'historique ancien a été résumé.';

  @override
  String get compactNothing =>
      'Rien à compacter pour l\'instant. La conversation est encore courte.';

  @override
  String get compactBusy =>
      'Un agent travaille encore. Compactez quand le tour sera terminé.';

  @override
  String get compactUnavailable =>
      'Le compactage n\'est pas disponible sur ce serveur.';

  @override
  String get commandsMentionSection => 'Commandes';

  @override
  String get comment => 'Commentaire';

  @override
  String get commentOnThisFile => 'Commenter ce fichier';

  @override
  String get commented => 'Commenté';

  @override
  String get commits => 'Commits';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Affichage des $loaded derniers commits sur $total';
  }

  @override
  String get prCloneProgressCloningTitle => 'Clonage du dépôt';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Cette PR modifie $fileCount fichiers, dépassant la limite de l\'API GitHub. Clonage du dépôt en local…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Cette PR dépasse la limite de fichiers de l\'API GitHub. Clonage du dépôt en local…';

  @override
  String get prCloneProgressFetchingTitle => 'Récupération des refs';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Récupération de la branche de base et de la PR…';

  @override
  String get prCloneProgressComputingTitle => 'Calcul du diff';

  @override
  String get prCloneProgressComputingSubtitle =>
      'Exécution de git diff en local…';

  @override
  String get prCloneProgressErrorTitle => 'Échec du chargement';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Une erreur est survenue lors du clonage ou du calcul du diff.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Toujours en cours… $elapsed écoulées';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Confiance : $percent%';
  }

  @override
  String get configuredLabel => 'Configuré.';

  @override
  String get confirmedBy => 'Confirmé par';

  @override
  String get consensus => 'Consensus';

  @override
  String get contentHint => 'Ce qui doit être mémorisé';

  @override
  String get contentLabel => 'Contenu';

  @override
  String get contentMarkdown => 'Contenu (Markdown)';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get conversationMode => 'Mode';

  @override
  String cookieRulesCount(int count) {
    return '$count règles de cookies';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Saisissez $value pour confirmer.';
  }

  @override
  String get copied => 'Copié !';

  @override
  String get copy => 'Copier';

  @override
  String get copyAddress => 'Copier l\'adresse';

  @override
  String get copyBaseBranchTooltip => 'Copier le nom de la branche cible';

  @override
  String get copyHeadBranchTooltip => 'Copier le nom de la branche source';

  @override
  String couldNotListDevices(String error) {
    return 'Impossible de lister les périphériques : $error';
  }

  @override
  String get create => 'Créer';

  @override
  String get createOrSelectWorkspace =>
      'Créez ou sélectionnez un espace de travail avant d\'ajouter des dépôts.';

  @override
  String get createPullRequest => 'Créer la pull request';

  @override
  String get createdByMe => 'Créées par moi';

  @override
  String get currentParticipants => 'Participants actuels';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count jours',
      one: 'il y a 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Désactiver';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteSpace => 'Supprimer le espace';

  @override
  String deleteConfirmName(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get deleteFact => 'Supprimer le fait';

  @override
  String get deleteFeedBody =>
      'Cela supprime le flux et tous ses articles en cache. Les articles mis en signet de ce flux seront également supprimés.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get deletePolicy => 'Supprimer la politique';

  @override
  String get deletePolicyConfirm =>
      'Supprimer cette politique ? Cette action est irréversible.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Supprimer \"$topic\" ? Cette action est irréversible.';
  }

  @override
  String get deleteWorkspace => 'Supprimer l\'espace de travail';

  @override
  String get deny => 'Refuser';

  @override
  String get detailsLabel => 'Détails';

  @override
  String get descriptionLabel => 'Description';

  @override
  String detectedBackend(String label) {
    return 'Détecté : $label';
  }

  @override
  String get detectedRunners => 'Exécuteurs détectés';

  @override
  String get detectingInputDevices => 'Détection des périphériques d\'entrée…';

  @override
  String detectionFailed(String error) {
    return 'Échec de la détection : $error';
  }

  @override
  String get disabled => 'Désactivé';

  @override
  String get discover => 'Découvrir';

  @override
  String get dismissed => 'Rejeté';

  @override
  String get domainHint => 'ex : api-performance';

  @override
  String get domainLabel => 'Domaine';

  @override
  String get download => 'Télécharger';

  @override
  String get downloadingLabel => 'Téléchargement';

  @override
  String downloadingModel(int pct) {
    return 'Téléchargement du modèle… $pct %';
  }

  @override
  String get draft => 'Brouillon';

  @override
  String get draftLabel => 'Brouillon';

  @override
  String get edit => 'Modifier';

  @override
  String get edited => 'modifié';

  @override
  String get editMessage => 'Modifier le message';

  @override
  String get revertToThere => 'Revenir là';

  @override
  String get sendAsNewMessage => 'Envoyer comme nouveau message';

  @override
  String get editMessageChoiceBody =>
      'Revenir masque les messages qui suivent et rétablit les fichiers de l\'agent. Vous pouvez annuler cela. L\'envoyer comme nouveau message laisse la conversation telle quelle.';

  @override
  String get deleteMessage => 'Supprimer le message';

  @override
  String get deleteMessageConfirm =>
      'Supprimer ce message ? Cette action est irréversible.';

  @override
  String get messageDeleted => 'Message supprimé';

  @override
  String get searchInConversation => 'Rechercher dans la conversation';

  @override
  String get searchMessagesHint => 'Rechercher des messages…';

  @override
  String get noMessagesFound => 'Aucun message trouvé';

  @override
  String get editFact => 'Modifier le fait';

  @override
  String get editPolicy => 'Modifier la politique';

  @override
  String get editSuggestedCodeHint => 'Modifier le code suggéré...';

  @override
  String get editSuggestion => 'Modifier la suggestion';

  @override
  String get egArchitect => 'ex. architecte';

  @override
  String get egControlCenter => 'ex : control-center';

  @override
  String get egPlatform => 'ex : Platform';

  @override
  String get egSamuelAlev => 'ex : SamuelAlev';

  @override
  String get egTheVerge => 'ex. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Échec de l\'installation : $error';
  }

  @override
  String get embeddingInstalled =>
      'Modèle d\'embedding local installé. La recherche hybride est activée.';

  @override
  String get embeddingModel => 'Modèle d\'embedding (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Non installé. La recherche revient au mode mots-clés uniquement jusqu\'à l\'activation.';

  @override
  String get embeddingRedownloadBody =>
      'Les fichiers du modèle existant seront supprimés et téléchargés à nouveau. La recherche sémantique sera indisponible jusqu\'à la fin du téléchargement.';

  @override
  String get embeddingRemoveBody =>
      'La recherche sémantique sera désactivée jusqu\'à ce que vous la réinstalliez. Vous pouvez l\'installer à nouveau à tout moment.';

  @override
  String get speakerDiarization => 'Diarisation des locuteurs';

  @override
  String get diarizationModel => 'Modèle de diarisation';

  @override
  String get diarizationInstalled =>
      'Installé — nomme chaque locuteur dans les transcriptions de réunions';

  @override
  String get diarizationNotInstalled =>
      'Non installé — les locuteurs des réunions ne seront pas séparés';

  @override
  String diarizationInstallFailed(String error) {
    return 'Échec de l\'installation : $error';
  }

  @override
  String get redownloadDiarizationModel =>
      'Re-télécharger le modèle de diarisation';

  @override
  String get diarizationRedownloadBody =>
      'Cela supprime les modèles de diarisation actuels et les télécharge à nouveau.';

  @override
  String get removeDiarizationModel => 'Supprimer le modèle de diarisation';

  @override
  String get diarizationRemoveBody =>
      'Cela supprime les modèles de diarisation sur l\'appareil. Les transcriptions de réunions déjà produites ne sont pas affectées.';

  @override
  String get enableNotifications => 'Activer les notifications';

  @override
  String get enableSandboxing => 'Activer le bac à sable';

  @override
  String get enabled => 'Activé';

  @override
  String errorWithDetail(String error) {
    return 'Erreur : $error';
  }

  @override
  String get expand => 'Développer';

  @override
  String extractingModel(int pct) {
    return 'Extraction du modèle… $pct %';
  }

  @override
  String get fact => 'Fait';

  @override
  String factCount(int count) {
    return '$count fait';
  }

  @override
  String factCountPlural(int count) {
    return '$count faits';
  }

  @override
  String get facts => 'Faits';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount faits · $policyCount politiques';
  }

  @override
  String get failed => 'Échoué';

  @override
  String get failedToLoad => 'Échec du chargement';

  @override
  String failedToLoadFeeds(String error) {
    return 'Échec du chargement des flux : $error';
  }

  @override
  String get failedToLoadGifs => 'Échec du chargement des GIFs';

  @override
  String failedToLoadLogs(String error) {
    return 'Échec du chargement des journaux : $error';
  }

  @override
  String get failedToLoadRepos => 'Échec du chargement des dépôts';

  @override
  String get failedToLoadWorkspaces =>
      'Échec du chargement des espaces de travail';

  @override
  String failedToStartAiReview(String error) {
    return 'Échec du démarrage de la revue IA : $error';
  }

  @override
  String get failedToStartMicTest =>
      'Échec du démarrage du test du microphone.';

  @override
  String failedToSubmitReview(String error) {
    return 'Échec de la soumission de la revue : $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Échec du téléversement de $name : $error';
  }

  @override
  String failedWithError(String error) {
    return 'Échec : $error';
  }

  @override
  String get failure => 'Échec';

  @override
  String get feedAlreadyExists => 'Un flux avec cette URL existe déjà.';

  @override
  String get feedUrlExample => 'ex : https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'URL du flux';

  @override
  String feedsCount(int count) {
    return 'Flux ($count)';
  }

  @override
  String get filesChanged => 'Fichiers modifiés';

  @override
  String filesCount(int count) {
    return '$count fichier(s)';
  }

  @override
  String get filesMentionSection => 'Fichiers';

  @override
  String get filterFilesHint => 'Filtrer les fichiers...';

  @override
  String get filterLists => 'Listes de filtrage';

  @override
  String get filterSkillsPlaceholder => 'Filtrer les compétences…';

  @override
  String get finish => 'Terminer';

  @override
  String get fix => 'Corriger';

  @override
  String get forward => 'Transférer';

  @override
  String get general => 'Général';

  @override
  String get githubLink => 'Lien GitHub';

  @override
  String get claudeStatusFetchFailed =>
      'Impossible de joindre status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Ouvrir status.claude.com';

  @override
  String get githubStatusFetchFailed =>
      'Impossible de joindre githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub signale des problèmes';

  @override
  String githubDegradedStatusLine(String status) {
    return 'État de GitHub : $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'État de GitHub : $status. Les données des pull requests peuvent être obsolètes ou incomplètes jusqu\'au rétablissement.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Ouvrir githubstatus.com';

  @override
  String get githubStatusRefresh => 'Actualiser';

  @override
  String githubStatusUpdated(String time) {
    return 'Mis à jour $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'Impossible de joindre status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Ouvrir status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed =>
      'Impossible de joindre status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Ouvrir status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Maintenance';

  @override
  String get serviceStatusMajorIssues => 'Problèmes majeurs';

  @override
  String get serviceStatusMinorIssues => 'Problèmes mineurs';

  @override
  String get serviceStatusOperational => 'Opérationnel';

  @override
  String get serviceStatusOutage => 'Panne';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'État des services';

  @override
  String get serviceStatusUnknown => 'Inconnu';

  @override
  String lastChecked(String time) {
    return 'Vérifié $time';
  }

  @override
  String get lastCheckedRecently => 'Vérifié récemment';

  @override
  String get giveYourWorkAHome => 'Donnez un foyer à votre travail.';

  @override
  String get goBack => 'Retourner en arrière';

  @override
  String get goForward => 'Avancer';

  @override
  String get googleFonts => 'Google Fonts';

  @override
  String get high => 'Élevé';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count heures',
      one: 'il y a 1 heure',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'maintenant';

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
    return '$count j';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count mois';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count an';
  }

  @override
  String get images => 'Images';

  @override
  String get inactive => 'Inactif';

  @override
  String get install => 'Installer';

  @override
  String installedVersion(String version) {
    return 'Installé $version';
  }

  @override
  String get invite => 'Inviter';

  @override
  String get isolateAgentExecution => 'Isoler l\'exécution des agents.';

  @override
  String get justNow => 'à l\'instant';

  @override
  String get keepSandboxing => 'Conserver le bac à sable';

  @override
  String get keybindingAddRepository => 'Ajouter un dépôt';

  @override
  String get keybindingCommandPalette => 'Palette de commandes';

  @override
  String get keybindingFocusSearch => 'Aller à la recherche';

  @override
  String get keybindingNewWorkspace => 'Nouvel espace de travail';

  @override
  String get keybindingNextArticle => 'Article suivant';

  @override
  String get keybindingNextSpace => 'Espace suivant';

  @override
  String get keybindingNextWorkspace => 'Espace de travail suivant';

  @override
  String get keybindingOpenArticle => 'Ouvrir l\'article';

  @override
  String get keybindingOpenPr => 'Ouvrir la PR';

  @override
  String get keybindingOpenSettings => 'Ouvrir les paramètres';

  @override
  String get keybindingOpenWorkspace => 'Ouvrir l\'espace de travail';

  @override
  String get keybindingPreviousArticle => 'Article précédent';

  @override
  String get keybindingPreviousSpace => 'Espace précédent';

  @override
  String get keybindingPreviousWorkspace => 'Espace de travail précédent';

  @override
  String get keybindingRefresh => 'Actualiser';

  @override
  String get keybindingSendMessage => 'Envoyer le message';

  @override
  String get keybindingToggleBookmark => 'Basculer le signet';

  @override
  String get keybindingToggleTheme => 'Basculer le thème';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Basculer le sélecteur d\'espace';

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
  String get killRunning => 'Arrêter l\'exécution';

  @override
  String get languageSystem => 'Système';

  @override
  String get leaveACommentEllipsis => 'Laisser un commentaire...';

  @override
  String get legendLabel => 'Légende';

  @override
  String get lessLabel => 'Moins';

  @override
  String get letsPluginTools => 'Connectons vos outils.';

  @override
  String get level => 'Niveau';

  @override
  String get loadingModels => 'Chargement des modèles…';

  @override
  String get logLevel => 'Niveau de journalisation';

  @override
  String get logs => 'Journaux';

  @override
  String get low => 'Faible';

  @override
  String get maintenance => 'Maintenance';

  @override
  String get manageParticipants => 'Gérer les participants';

  @override
  String get manageWorkspaces => 'Gérer les espaces de travail';

  @override
  String get reorderWorkspace => 'Réordonner l\'espace de travail';

  @override
  String get matchOsAppearance =>
      'Adapter l\'apparence au système d\'exploitation ou choisir un mode fixe.';

  @override
  String get mcpNotAvailableOnServer =>
      'Le contrôle du serveur MCP n\'est pas disponible sur le serveur connecté.';

  @override
  String get modelManagedOnServer =>
      'Ce modèle s\'exécute sur l\'hôte du serveur et y est géré.';

  @override
  String get mcpServer => 'Serveur MCP';

  @override
  String get medium => 'Moyen';

  @override
  String get memoryDataHint =>
      'Les faits et les politiques apparaîtront ici au fur et à mesure que les agents travaillent.';

  @override
  String get merge => 'Merge';

  @override
  String get merged => 'Fusionné';

  @override
  String get messagePlaceholder =>
      'Message… (@ pour mentionner, / pour les commandes)';

  @override
  String get runSettingsDialogTitle => 'Modèle et effort';

  @override
  String get runSettingsSearchHint => 'Rechercher des modèles';

  @override
  String get runSettingsUseDefault =>
      'Utiliser le défaut de l’espace de travail';

  @override
  String get runSettingsNoDefault =>
      'Aucun défaut n’est défini pour l’espace de travail';

  @override
  String get runSettingsNoModels =>
      'Aucun modèle disponible. Connectez un fournisseur dans Paramètres.';

  @override
  String get runSettingsEffort => 'Effort de raisonnement';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Effort pour $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Choisir un modèle';

  @override
  String get composerProviderSignInChip => 'Se connecter à un fournisseur';

  @override
  String get composerProviderMissingChip => 'Aucun modèle disponible';

  @override
  String get composerProviderNoticeOwner =>
      'Aucun modèle ne peut s’exécuter dans cet espace de travail pour l’instant. Connectez-vous à un fournisseur de modèles pour discuter avec un agent.';

  @override
  String get composerProviderNoticeMember =>
      'Aucun modèle ne peut s’exécuter dans cet espace de travail pour l’instant. Demandez au propriétaire du serveur de se connecter à un fournisseur de modèles pour que vous puissiez discuter avec un agent.';

  @override
  String get composerProviderNoticeAction => 'Ouvrir les fournisseurs';

  @override
  String get composerProviderSendBlocked =>
      'Aucun modèle ne peut s’exécuter dans cet espace de travail';

  @override
  String get composerModelsUnknownNotice =>
      'La liste des modèles que cet espace de travail peut exécuter n’a pas pu être lue. Vous pouvez quand même envoyer un message.';

  @override
  String get composerProviderCheckAgain => 'Vérifier à nouveau';

  @override
  String get runSettingsModelsUnreadable =>
      'Les fournisseurs de modèles n’ont pas pu être lus à l’instant, aucun modèle ne peut donc être affiché. Réessayez.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Impossible de lire les modèles de $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modèle : $model. Modifier le modèle et l’effort';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Modèle : $model, effort : $effort. Modifier le modèle et l’effort';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (défaut de l’espace de travail)';
  }

  @override
  String get refusalConversationArchived =>
      'Cette conversation est archivée. Désarchivez-la pour relancer son agent.';

  @override
  String get refusalSpaceArchived =>
      'Cet espace est archivé. Restaurez-le pour relancer ses agents.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Ce modèle est désormais le modèle par défaut de l’espace de travail. Modifiez-le dans Paramètres → Espace de travail → Modèles.';

  @override
  String get childStateHeld => 'Retenue';

  @override
  String get childStateWaiting => 'En attente';

  @override
  String get runSettingsMissing =>
      'Choisissez d’abord un modèle pour cette conversation';

  @override
  String get refusalAgentDepthExceeded =>
      'Une sous-conversation à ce niveau de profondeur ne peut pas en démarrer une autre.';

  @override
  String get refusalAgentRosterFull =>
      'Cette conversation a autant de sous-conversations qu\'elle peut en contenir. Fermez-en une d\'abord.';

  @override
  String get refusalAgentMessageTooLong =>
      'Ce message est trop long pour être envoyé à un agent.';

  @override
  String get refusalAgentRateLimited =>
      'Trop de messages envoyés à cet agent à la fois. Patientez un instant, puis réessayez.';

  @override
  String get refusalAgentReplyCycle =>
      'Ces agents attendent déjà l\'un de l\'autre.';

  @override
  String get refusalAgentBadReply =>
      'Cette réponse ne correspond à aucune question en attente.';

  @override
  String get refusalAgentQuestionAnswered =>
      'Cette question a déjà sa réponse.';

  @override
  String get refusalAgentTitleTaken =>
      'Une autre sous-conversation ici porte déjà ce titre.';

  @override
  String get refusalAgentTitleInvalid =>
      'Le titre d\'une sous-conversation doit comporter de 1 à 80 caractères et ne peut pas être « parent », « all » ou « you ».';

  @override
  String get refusalAgentUnknownTitle =>
      'Aucune sous-conversation ici ne porte ce titre.';

  @override
  String get refusalAgentChildClosed =>
      'Cette sous-conversation est fermée et n\'accepte plus de messages.';

  @override
  String get refusalConversationNotChild =>
      'Seule une sous-conversation peut être arrêtée ou fermée de cette façon.';

  @override
  String get refusalConversationChildMode =>
      'Le mode d\'une sous-conversation ne peut pas être modifié.';

  @override
  String get refusalConversationChildTarget =>
      'Une sous-conversation ne peut pas être utilisée ici. Choisissez la conversation à laquelle elle appartient.';

  @override
  String get refusalConversationChildArchive =>
      'Une sous-conversation est archivée avec la conversation à laquelle elle appartient. Fermez-la plutôt.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Ce plan a déjà été approuvé, rejeté ou remplacé.';

  @override
  String get refusalPipelineRunNotYours =>
      'Seule la personne pour qui cette exécution travaille peut la modifier.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Le nouveau plafond doit être supérieur au plafond actuel et à ce qui a déjà été dépensé, et au plus $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Quelqu\'un a déjà relevé le plafond. Vérifiez le nouveau plafond et réessayez.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Le serveur gère ce paramètre ; il ne peut pas être modifié ici.';

  @override
  String get refusalAgentTurnCeiling =>
      'Cette conversation et ses sous-conversations ont envoyé autant de messages qu\'un tour le permet. Réessayez après le début du prochain tour de la conversation principale.';

  @override
  String get refusalAgentBusBusy =>
      'Cette conversation et ses sous-conversations sont occupées. Réessayez dans un instant.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Cet espace de travail ne peut plus exécuter ce modèle. Choisissez un autre modèle et réessayez.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Le modèle par défaut de l’espace de travail ne peut pas s’exécuter sur ce serveur. Choisissez un modèle pour cette conversation, ou modifiez la valeur par défaut dans Paramètres → Espace de travail → Modèles.';

  @override
  String get refusalModelOverrideInvalid =>
      'Ce modèle n\'est pas connu de ce serveur. Choisissez un modèle dans la liste.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Ce budget n\'est pas valide. Vérifiez la limite mensuelle et le seuil d\'alerte.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Cet espace de travail ne peut pas exécuter ce modèle de vérification. Choisissez un autre vérificateur.';

  @override
  String get refusalConversationChildFork =>
      'Une sous-conversation ne peut pas être dupliquée. Dupliquez plutôt sa conversation principale.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Seule la personne pour qui cet agent travaille, ou un administrateur de l\'espace de travail, peut répondre à cette demande.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Ce type d\'action demande toujours une réponse. Une règle ne peut pas l\'autoriser.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap est le plafond le plus élevé qu\'une exécution puisse avoir.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Ce ticket a déjà été lancé avec l\'IA.';

  @override
  String get refusalTicketClosed =>
      'Un ticket fermé ne peut pas être lancé avec l\'IA.';

  @override
  String get refusalTicketSpaceMissing =>
      'Ce ticket n\'a pas d\'espace où démarrer une conversation.';

  @override
  String get navConversations => 'Espaces';

  @override
  String get microphonePermissionDenied =>
      'Autorisation du microphone refusée.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count minutes',
      one: 'il y a 1 minute',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Modèle';

  @override
  String get modified => 'Modifié';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count mois',
      one: 'il y a 1 mois',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Plus';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Nom';

  @override
  String get nameAndUrlRequired => 'Le nom et l\'URL sont requis';

  @override
  String get nameLabel => 'Nom';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Sandbox natif disponible sur $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Installation nécessaire pour le sandbox natif';

  @override
  String get navObservability => 'Observabilité';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get exitSettings => 'Quitter les paramètres';

  @override
  String networkBlockCount(int count) {
    return '$count blocages réseau';
  }

  @override
  String get neutral => 'Neutre';

  @override
  String get newCommitsPushed =>
      'De nouveaux commits ont été poussés — cliquez pour recharger le diff';

  @override
  String get newsfeed => 'Fil d\'actualités';

  @override
  String get newsfeedLabel => 'Fil d\'actualités';

  @override
  String get newsfeedSettingsDescription =>
      'Gérez vos flux abonnés et vos préférences de lecteur.';

  @override
  String get newsfeedSettingsTitle => 'Paramètres du fil d\'actualités';

  @override
  String get nextMatch => 'Correspondance suivante (↵)';

  @override
  String get noActiveWorkspace =>
      'Aucun espace de travail ou dépôt actif sélectionné.';

  @override
  String get noActiveWorkspaceCreate => 'Aucun espace de travail actif';

  @override
  String get noActiveWorkspaceGithub =>
      'Aucun espace de travail actif avec un dépôt GitHub.';

  @override
  String get noArticlesYet => 'Aucun article pour l\'instant';

  @override
  String get noArticlesYetBody => 'Les articles de vos flux apparaîtront ici.';

  @override
  String get noExecutionLogsYet => 'Aucun journal d\'exécution pour l\'instant';

  @override
  String get noFacts => 'Aucun fait pour l\'instant';

  @override
  String get noFeedsYet => 'Aucun flux pour l\'instant';

  @override
  String get noFileAnchor =>
      'Aucune ancre de fichier — impossible de publier un commentaire en ligne.';

  @override
  String get noFileChangesInScope =>
      'Aucune modification de fichier dans cette portée';

  @override
  String get noGifsFound => 'Aucun GIF trouvé';

  @override
  String get noInputDevicesDetected =>
      'Aucun périphérique d\'entrée détecté — utilisation de la valeur par défaut du système.';

  @override
  String get noMatchingFiles => 'Aucun fichier correspondant';

  @override
  String get noMatchingGoogleFonts =>
      'Aucune correspondance dans Google Fonts.';

  @override
  String get noMemoryData => 'Aucune donnée de mémoire pour l\'instant';

  @override
  String get noMessagesYet => 'Aucun message pour l\'instant';

  @override
  String get noOpenPullRequests => 'Aucune pull request ouverte';

  @override
  String get noPolicies => 'Aucune politique pour l\'instant';

  @override
  String get noReposInWorkspaceYet =>
      'Aucun dépôt dans cet espace de travail pour l\'instant';

  @override
  String get noRunnersDetected =>
      'Aucun exécuteur détecté pour l\'instant. Actualisez pour scanner à nouveau.';

  @override
  String get noSavedArticles => 'Aucun article enregistré';

  @override
  String get noSavedArticlesBody =>
      'Les articles que vous enregistrez apparaîtront ici.';

  @override
  String get noSystemFonts => 'Aucune police système détectée.';

  @override
  String get noWorkingMemory =>
      'Aucune note de mémoire de travail pour l\'instant.';

  @override
  String get notAvailable => 'Non disponible';

  @override
  String get notConfiguredLabel => 'Non configuré.';

  @override
  String get notFoundLabel => 'Non trouvé';

  @override
  String get notes => 'Notes';

  @override
  String get notificationAgentFinished => 'Agent terminé';

  @override
  String get notificationPrMentioned => 'Mentionné dans une pull request';

  @override
  String get notificationNewMessages => 'Nouveaux messages';

  @override
  String get notificationPrMerged => 'PR fusionnée';

  @override
  String get notificationPrPublished => 'PR publiée';

  @override
  String get notificationReviewRequested => 'Revue demandée';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifyAgentRunCompleted =>
      'Notifier lorsqu\'un agent termine une exécution.';

  @override
  String get notifyPrMentioned =>
      'Notifier lorsque vous êtes mentionné dans une pull request.';

  @override
  String get notifyNewMessages =>
      'Notifier lorsque vous êtes mentionné dans un espace.';

  @override
  String get notifyPrMerged =>
      'Notifier lorsqu\'une demande de tirage est fusionnée.';

  @override
  String get notifyPrPublished =>
      'Notifier lorsqu\'un agent publie une demande de tirage.';

  @override
  String get notifyReviewRequested =>
      'Notifier lorsqu\'une revue vous est demandée sur une pull request.';

  @override
  String get notificationReviewStale => 'Revue obsolète';

  @override
  String get notifyReviewStale =>
      'Quand de nouveaux commits arrivent sur une pull request déjà relue';

  @override
  String get notificationPrMergeReadiness => 'Prêt à fusionner';

  @override
  String get notifyPrMergeReadiness =>
      'Notifier quand une pull request que vous avez créée devient fusionnable, ou cesse de l\'être.';

  @override
  String get notificationPrReviewDecision => 'Décisions de revue';

  @override
  String get notifyPrReviewDecision =>
      'Notifier quand un relecteur approuve, demande des modifications ou voit une approbation rejetée.';

  @override
  String get notificationPrChecksStatus => 'Vérifications';

  @override
  String get notifyPrChecksStatus =>
      'Notifier quand la CI échoue sur une de vos pull requests, et quand elle repasse au vert.';

  @override
  String get notificationPrThreadActivity => 'Fils de revue';

  @override
  String get notifyPrThreadActivity =>
      'Notifier quand quelqu\'un répond dans un fil où vous êtes, ou le résout.';

  @override
  String get notificationPrReminder => 'Rappels de pull request';

  @override
  String get notifyPrReminder =>
      'Notifier quand un rappel programmé sur une pull request arrive à échéance.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Rappel : $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Prêt à fusionner';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle remplit toutes les conditions.';
  }

  @override
  String get notificationPrMergeBlocked => 'Plus fusionnable';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle est en conflit avec la branche de base.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle est en retard sur la branche de base.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle attend une revue obligatoire.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Un relecteur a demandé des modifications sur $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Les vérifications échouent sur $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle ne peut plus être fusionnée.';
  }

  @override
  String get notificationPrApproved => 'Pull request approuvée';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login a approuvé $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle a été approuvée';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relecteurs doivent encore répondre',
      one: '1 relecteur doit encore répondre',
      zero: 'plus aucun relecteur',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Modifications demandées';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login a demandé des modifications sur $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Des modifications ont été demandées sur $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Approbation rejetée';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle doit être relue à nouveau.';
  }

  @override
  String get notificationPrChecksFailed => 'Vérifications en échec';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName a échoué sur $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Les vérifications échouent sur $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Vérifications au vert';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle est de nouveau au vert.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login vous a mentionné dans $location';
  }

  @override
  String get notificationPrThreadReplied => 'Nouvelle réponse';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login a répondu dans $location';
  }

  @override
  String get notificationPrThreadResolved => 'Fil résolu';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Votre fil dans $location a été résolu.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Votre fil dans $location de la pull request $pullRequest a été résolu.';
  }

  @override
  String get notificationGroupAgents => 'Agents';

  @override
  String get notificationGroupPullRequests => 'Pull requests';

  @override
  String get notificationGroupMessages => 'Messages';

  @override
  String get notificationGroupTickets => 'Tickets';

  @override
  String get notificationGroupCalendar => 'Agenda';

  @override
  String get notificationGroupMachines => 'Machines';

  @override
  String get notificationSectionSound => 'Son';

  @override
  String get notificationSectionSchedule => 'Planification';

  @override
  String get notificationSectionEvents => 'Événements';

  @override
  String get notificationsMutedRepos => 'Dépôts en sourdine';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dépôts en sourdine',
      one: '1 dépôt en sourdine',
      zero: 'Aucun dépôt en sourdine',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Mettre ce dépôt en sourdine';

  @override
  String get onboardingLinuxDescription =>
      'Control Center peut utiliser des conteneurs Linux pour isoler l\'exécution des agents.';

  @override
  String get onboardingMacosDescription =>
      'Control Center utilise le sandbox natif sur macOS pour isoler l\'exécution des agents.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox non disponible sur cette plateforme. L\'exécution des agents se fera sans isolation.';

  @override
  String get openArticlesInApp => 'Ouvrir les articles dans l\'application';

  @override
  String get openInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get openedInYourBrowser => 'Ouvert dans votre navigateur.';

  @override
  String get openLabel => 'Ouvert';

  @override
  String get openOnGithub => 'Ouvrir sur GitHub';

  @override
  String get openStatus => 'Ouvert';

  @override
  String get otherLabel => 'Autre';

  @override
  String get ownerOrganization => 'Propriétaire / Organisation';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Réussi';

  @override
  String get pasteValueHere => 'Coller la valeur ici';

  @override
  String get policies => 'Politiques';

  @override
  String get policiesHint =>
      'Les politiques apparaîtront ici une fois que les agents auront promu des faits.';

  @override
  String get policy => 'Politique';

  @override
  String get popular => 'Populaire';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Publication...';

  @override
  String get prCommits => 'Commits';

  @override
  String get prMergedBody => 'Une demande de tirage a été fusionnée';

  @override
  String get prMoreActions => 'More actions';

  @override
  String get prMenuOpenIn => 'Ouvrir dans';

  @override
  String get prMenuCopyPrompt => 'Comme prompt';

  @override
  String get prMenuCopyNumber => 'Numéro de pull request';

  @override
  String get prMenuCopyAppLink => 'Lien de l\'application';

  @override
  String get prMenuCopyTitleLink => 'Titre en lien Markdown';

  @override
  String get prMenuCopyBranch => 'Nom de la branche';

  @override
  String get prMenuCopyCheckout => 'Commande de checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'URL $forge';
  }

  @override
  String get prMenuRemindMe => 'Me rappeler';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Essayez : $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Dans une heure';

  @override
  String get prReminderInThreeHours => 'Dans 3 heures';

  @override
  String get prReminderTomorrow => 'Demain';

  @override
  String get prReminderNextWeek => 'La semaine prochaine';

  @override
  String get prReminderNextMonth => 'Dans un mois';

  @override
  String prReminderAt(String time) {
    return 'Me rappeler $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Saisissez une heure, par exemple $clock ou $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 jours';

  @override
  String get prReminderExampleWeeks => 'dans 5 semaines';

  @override
  String get prReminderInputRelativeMarkers => 'dans|d\'ici';

  @override
  String get prReminderInputMinutes => 'm|min|mins|minute|minutes';

  @override
  String get prReminderInputHours => 'h|hr|hrs|heure|heures';

  @override
  String get prReminderInputDays => 'j|jour|jours';

  @override
  String get prReminderInputWeeks => 'sem|semaine|semaines';

  @override
  String get prReminderInputMonths => 'mois';

  @override
  String get prReminderInputOne => 'un|une';

  @override
  String get prReminderInputToday => 'aujourd\'hui|aujourd hui';

  @override
  String get prReminderInputTomorrow => 'demain';

  @override
  String get prReminderInputNextWeek =>
      'la semaine prochaine|semaine prochaine';

  @override
  String get prReminderInputWeekdayLeadIns => 'le|prochain|prochaine';

  @override
  String get prReminderInputAt => 'à|a';

  @override
  String get prReminderInputClockMarkers => 'h|heure|heures';

  @override
  String get prReminderInputNoon => 'midi';

  @override
  String get prReminderInputMidnight => 'minuit';

  @override
  String get prReminderInputMorning => 'matin|le matin';

  @override
  String get prReminderInputAfternoon =>
      'après-midi|apres-midi|après midi|apres midi|l\'après-midi';

  @override
  String get prReminderInputEvening => 'soir|ce soir|du soir|soirée';

  @override
  String prReminderSetFor(String time) {
    return 'Rappel programmé pour $time';
  }

  @override
  String get prReminderCancel => 'Annuler le rappel';

  @override
  String get prReminderCancelled => 'Rappel annulé';

  @override
  String prReminderFailed(String error) {
    return 'Impossible d\'enregistrer le rappel : $error';
  }

  @override
  String get prTitle => 'Titre de la PR';

  @override
  String get reviewCommentHint =>
      'Cliquez simplement sur approuver, ou si vous vous sentez d\'humeur, ajoutez un commentaire ou une réaction…';

  @override
  String get nothingToPreview => 'Rien à prévisualiser';

  @override
  String get previousMatch => 'Correspondance précédente (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Revues prioritaires et aperçu du dépôt.';

  @override
  String get prsCreated => 'PRs créées';

  @override
  String get prsMerged => 'PRs fusionnées';

  @override
  String get publishToGithub => 'Publier sur GitHub';

  @override
  String get published => 'Publié';

  @override
  String get pullRequestApproved => 'Demande de tirage approuvée';

  @override
  String get pullRequests => 'Demandes de tirage';

  @override
  String get questionLabel => 'Question';

  @override
  String get queued => 'En file d\'attente';

  @override
  String get react => 'Réagir';

  @override
  String get readerPreferences => 'Préférences du lecteur';

  @override
  String get reasoningEffort => 'Effort de raisonnement';

  @override
  String get recommendLabel => 'Recommandation';

  @override
  String recordingFromDevice(String device) {
    return 'Enregistrement depuis $device.';
  }

  @override
  String get redownload => 'Retélécharger';

  @override
  String get redownloadEmbeddingModel =>
      'Télécharger à nouveau le modèle d\'intégration ?';

  @override
  String get redownloadVoiceModel => 'Télécharger à nouveau le modèle vocal ?';

  @override
  String get refinePlan => 'Affiner le plan';

  @override
  String get refresh => 'Actualiser';

  @override
  String get refreshAll => 'Tout actualiser';

  @override
  String get refreshAllFeeds => 'Actualiser tous les flux';

  @override
  String get reject => 'Rejeter';

  @override
  String get rejected => 'Rejeté';

  @override
  String get reload => 'Recharger';

  @override
  String get remove => 'Retirer';

  @override
  String get removeBookmark => 'Retirer le signet';

  @override
  String get removeEmbeddingModel => 'Supprimer le modèle d\'intégration ?';

  @override
  String get removeLogo => 'Supprimer le logo';

  @override
  String get removeRepoFromWorkspace =>
      'Retirer le dépôt de l\'espace de travail ?';

  @override
  String get removeVoiceModel => 'Supprimer le modèle vocal ?';

  @override
  String get removed => 'Supprimé';

  @override
  String get renamed => 'Renommé';

  @override
  String get reopen => 'Rouvrir';

  @override
  String get resolve => 'Résoudre';

  @override
  String get replyEllipsis => 'Répondre…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name sera retiré de cet espace de travail. Les fichiers locaux sur le disque ne sont pas modifiés.';
  }

  @override
  String get repoNoAccessBadge => 'Pas d\'accès';

  @override
  String reposCount(int count) {
    return 'Dépôts ($count)';
  }

  @override
  String get reposDescription =>
      'Les checkouts locaux ciblés par cet espace de travail.';

  @override
  String get repositories => 'Dépôts';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dépôts',
      one: '1 dépôt',
    );
    return 'Impossible d\'ajouter $_temp0 : $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dépôts ajoutés',
      one: 'Dépôt ajouté',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Paramètres des dépôts';

  @override
  String get repositoryName => 'Nom du dépôt';

  @override
  String get requestChanges => 'Demander des modifications';

  @override
  String get requested => 'Demandé';

  @override
  String get requestedChanges => 'Modifications demandées';

  @override
  String get requirements => 'Exigences';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get resolved => 'Résolu';

  @override
  String get enclosedTerminalTitle => 'Terminal isolé';

  @override
  String get enclosedTerminalStart => 'Ouvrir le shell';

  @override
  String get enclosedTerminalStartHint =>
      'Ce shell s’exécute dans la VM jetable de cette conversation. Elle démarre quand vous l’ouvrez, pas au lancement de l’application.';

  @override
  String get terminalStreamReconnecting => 'flux interrompu — reconnexion…';

  @override
  String get terminalStreamError => 'erreur de flux :';

  @override
  String get terminalShellExited => 'shell terminé';

  @override
  String get restartShell => 'Redémarrer le shell';

  @override
  String get retry => 'Réessayer';

  @override
  String get review => 'Revue';

  @override
  String get reviewedByMe => 'Revues par moi';

  @override
  String get reviewers => 'Relecteurs';

  @override
  String get roleLabel => 'Rôle';

  @override
  String get ruleHint => 'La règle de la politique (markdown pris en charge)';

  @override
  String get ruleLabel => 'Règle';

  @override
  String get running => 'En cours';

  @override
  String get runningLabel => 'en cours';

  @override
  String get runs => 'Exécutions';

  @override
  String get sandboxBackendNativeLabel => 'Native sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'VM cloisonnée';

  @override
  String get sandboxBackendNoneLabel => 'No isolation';

  @override
  String get sandboxLinuxInstall =>
      'Le sandbox natif sur Linux/WSL2 utilise bubblewrap. Installez avec :\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Le sandbox natif est intégré à macOS — utilise Apple Seatbelt (`sandbox-exec`). Aucune installation requise.';

  @override
  String get sandboxUnsupported =>
      'Le sandbox natif n\'est pas encore pris en charge sur cette plateforme. Revient à \"Pas d\'isolation\".';

  @override
  String get sandboxingDisabledDescription =>
      'Les agents s\'exécutent directement sur l\'hôte avec un environnement complet — non recommandé.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Toutes les invocations d\'agents sont acheminées via $backend.';
  }

  @override
  String get save => 'Enregistrer';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get adapterArguments => 'Arguments supplémentaires';

  @override
  String get adapterArgumentsHint =>
      'Indicateurs CLI supplémentaires (ex. --yolo)';

  @override
  String get addVariable => 'Ajouter une variable';

  @override
  String get environmentVariables => 'Variables d\'environnement';

  @override
  String get environmentVariablesDescription =>
      'Variables d\'environnement personnalisées passées à cet adaptateur (ex. clés API). Stockées dans le trousseau.';

  @override
  String get variableKey => 'Clé';

  @override
  String get variableValue => 'Valeur';

  @override
  String get savingEllipsis => 'Enregistrement…';

  @override
  String get scopeDiffToCommits =>
      'Limiter le diff aux commits — Shift+clic pour une plage';

  @override
  String get noPrsMatchSearch => 'Aucune pull request correspondante';

  @override
  String get searchFactsHint => 'Rechercher des faits...';

  @override
  String get searchFonts => 'Rechercher des polices…';

  @override
  String get searchGifs => 'Rechercher des GIFs';

  @override
  String get searchGifsHint => 'Rechercher sur KLIPY';

  @override
  String get searchInDiffHint => 'Rechercher dans le diff...';

  @override
  String get searchPlaceholder => 'Rechercher...';

  @override
  String get searching => 'Recherche en cours...';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count secondes',
      one: 'il y a 1 seconde',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Sélectionner une conversation';

  @override
  String get selectLabel => 'Sélectionner';

  @override
  String get semanticSearch => 'Recherche sémantique';

  @override
  String get send => 'Envoyer';

  @override
  String get sendFirstMessage => 'Envoyer le premier message';

  @override
  String get sendMessage => 'Envoyer un message';

  @override
  String setGithubLinkDescription(String name) {
    return 'Définissez le propriétaire GitHub et le nom du dépôt pour $name. Cela est utilisé pour résoudre les références de PR et d\'issues comme #123 dans le contenu markdown.';
  }

  @override
  String get setLabel => 'Définir';

  @override
  String get settingsLabel => 'Paramètres';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageDescription =>
      'Choisir la langue de l\'application.';

  @override
  String get showNativeNotifications =>
      'Afficher les notifications système pour les événements.';

  @override
  String get signedIn => 'Connecté.';

  @override
  String signedInAs(String username) {
    return 'Connecté en tant que $username.';
  }

  @override
  String get skillNameRequired => 'Le nom de la compétence est requis.';

  @override
  String skillSaved(String name) {
    return 'Compétence « $name » enregistrée.';
  }

  @override
  String get skillsSourcesTab => 'Sources';

  @override
  String get skillsGroupWorkspace => 'Espace de travail';

  @override
  String get skillsGroupRepositories => 'Dépôts';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Cette compétence vient de $repo : elle ne se modifie que là-bas. Chaque exécution de cet espace de travail peut l’utiliser.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Les skills sont installés depuis des dépôts GitHub que vous ajoutez. Les métadonnées du dépôt ne sont pas fiables — le scan antivirus est le véritable signal de sécurité.';

  @override
  String get skillSourcesEmpty => 'Aucun dépôt de skills';

  @override
  String get skillSourcesEmptyHint =>
      'Ajoutez un dépôt GitHub pour parcourir ses skills.';

  @override
  String get skillSourceAdd => 'Ajouter un dépôt';

  @override
  String get skillSourceAddTitle => 'Ajouter un dépôt de skills';

  @override
  String get skillSourceAddHint => 'https://github.com/proprietaire/depot';

  @override
  String get skillSourceInvalidUrl =>
      'Saisissez une URL de dépôt GitHub (https://github.com/proprietaire/depot).';

  @override
  String skillSourceAdded(String repo) {
    return 'Dépôt $repo ajouté.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Le dépôt $repo est déjà ajouté.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Dépôt $repo supprimé.';
  }

  @override
  String get skillSourceRemove => 'Supprimer';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Supprimer $repo ?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Les skills installés restent installés. Seul le catalogue du dépôt est supprimé.';

  @override
  String get skillSourceNoSkills =>
      'Aucun skill trouvé dans ce dépôt (un skill est un répertoire contenant un SKILL.md).';

  @override
  String get skillSourceRefresh => 'Actualiser';

  @override
  String get skillSourceInstalledBadge => 'Installé';

  @override
  String get skillSourceUpdateBadge => 'Mise à jour disponible';

  @override
  String get skillSourceSlugTaken => 'Nom déjà utilisé';

  @override
  String skillSourceFilesCount(num count) {
    return '$count fichiers';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Ce skill n\'a pas de README.';

  @override
  String get skillSourceNoMatches =>
      'Aucun skill ne correspond à votre filtre.';

  @override
  String get skillUpdateAction => 'Mettre à jour';

  @override
  String get skillUninstallAction => 'Désinstaller';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Désinstaller « $slug » ?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Skill « $slug » désinstallé.';
  }

  @override
  String get skillFindingLine => 'ligne';

  @override
  String get skillInstallAnywayOverride =>
      'Je comprends le risque — installer quand même';

  @override
  String skillInstalled(String slug) {
    return 'Compétence « $slug » installée.';
  }

  @override
  String get skillPreviewCapabilities => 'Capacités';

  @override
  String get skillPreviewFindings => 'Constats';

  @override
  String get skillPreviewGuardedActions => 'Actions protégées';

  @override
  String get skillPreviewLlmReviewed => 'Vérifié par LLM';

  @override
  String get skillPreviewNoCapabilities => 'Aucune capacité déclarée.';

  @override
  String get skillPreviewNoFindings => 'Aucun constat.';

  @override
  String get skillPreviewScanning => 'Analyse de la compétence…';

  @override
  String get skillPreviewVerdictLabel => 'Verdict d\'analyse';

  @override
  String get skillPreviewVerdictPass => 'Réussi';

  @override
  String get skillPreviewVerdictQuarantine => 'En quarantaine';

  @override
  String get skillPreviewVerdictWarn => 'Avertissement';

  @override
  String get skillQuarantineWarning =>
      'Cette compétence a été mise en quarantaine par l\'analyseur. L\'installer exécute du code sur votre machine. Ne continuez que si vous faites confiance à la source et avez revu les constats.';

  @override
  String get skillNotScanned => 'Non analysé';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manuel';

  @override
  String get skillOriginRuntimeLocal => 'Runtime local';

  @override
  String get skillRulesStale => 'Analyse obsolète';

  @override
  String get skillSaveAnywayOverride =>
      'Je comprends le risque — enregistrer quand même';

  @override
  String get skillSaveBlockedBody =>
      'Le contenu a été bloqué avant toute écriture.';

  @override
  String get skillSaveBlockedTitle => 'Enregistrement bloqué par le scan';

  @override
  String get skillScanAction => 'Analyser';

  @override
  String get skillScanAll => 'Tout analyser';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass réussis · $warn avertissements · $quarantine mis en quarantaine';
  }

  @override
  String get skillStateDrifted => 'Modifié depuis l\'installation';

  @override
  String get skillStateUnmanaged => 'Non géré';

  @override
  String get skillSeverityBlocked => 'Bloqué';

  @override
  String get skillSeverityWarn => 'Avertissement';

  @override
  String get skillsInstalledTab => 'Installées';

  @override
  String get skills => 'Compétences';

  @override
  String get skipAcceptRisk => 'Passer — J\'accepte le risque';

  @override
  String get skipForNow => 'Passer pour l\'instant';

  @override
  String get skipSandboxing => 'Passer le bac à sable';

  @override
  String get skipSandboxingDialogContent =>
      'Êtes-vous sûr de vouloir ignorer le sandbox ? Cela permet aux agents d\'exécuter du code sur votre système sans isolation.';

  @override
  String get somethingWentWrong => 'Une erreur est survenue';

  @override
  String sourceCount(int count) {
    return '$count source';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count sources';
  }

  @override
  String get splitDiff => 'Diff côte à côte';

  @override
  String get startLabel => 'Démarrer';

  @override
  String get startOnAppLaunch => 'Démarrer au lancement de l\'app';

  @override
  String get statusLabel => 'Statut';

  @override
  String get onboardingStepConnect => 'Connexion';

  @override
  String get onboardingStepWorkspace => 'Espace de travail';

  @override
  String get onboardingStepSandbox => 'Bac à sable';

  @override
  String get onboardingStepVoice => 'Voix';

  @override
  String get stop => 'Arrêter';

  @override
  String get stopped => 'Arrêté';

  @override
  String get success => 'Succès';

  @override
  String get successLabel => 'Succès';

  @override
  String get suggestion => 'Suggestion';

  @override
  String get suggestLabel => 'Suggestion';

  @override
  String get superseded => 'Remplacé';

  @override
  String get systemDefault => 'Valeur par défaut du système';

  @override
  String get systemFonts => 'Polices système';

  @override
  String get systemPrompt => 'Prompt système';

  @override
  String get talkToControlCenter => 'Parlez à Control Center.';

  @override
  String get taskMentionSection => 'Tâche';

  @override
  String get testLabel => 'Tester';

  @override
  String get theme => 'Thème';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeSystem => 'Système';

  @override
  String get thisCannotBeUndone => 'Cette action est irréversible.';

  @override
  String get ticketLabel => 'Ticket';

  @override
  String get titleLabel => 'Titre';

  @override
  String get todayLabel => 'Aujourd\'hui';

  @override
  String get topic => 'Sujet';

  @override
  String get topicHint => 'ex : Tech Stack, Design System';

  @override
  String get totalRuns => 'Exécutions totales';

  @override
  String trackingParamsCount(int count) {
    return '$count paramètres de suivi';
  }

  @override
  String get typeCommandOrSearch => 'Tapez une commande ou recherchez…';

  @override
  String get typography => 'Typographie';

  @override
  String get unavailable => 'Indisponible';

  @override
  String get unifiedDiff => 'Diff unifié';

  @override
  String get unknownAuthor => 'Inconnu';

  @override
  String get updateLabel => 'Mettre à jour';

  @override
  String get updateToken => 'Mettre à jour le jeton';

  @override
  String updatedDaysAgo(int count) {
    return 'Mis à jour il y a $count j';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Mis à jour il y a $count h';
  }

  @override
  String get updatedJustNow => 'Mis à jour à l\'instant';

  @override
  String updatedMinutesAgo(int count) {
    return 'Mis à jour il y a $count min';
  }

  @override
  String get useSandbox => 'Utiliser le sandbox';

  @override
  String get userAgent => 'Agent utilisateur';

  @override
  String get userAgentDescription =>
      'Laissez vide pour utiliser l\'agent utilisateur par défaut de l\'application. Certains sites bloquent les agents utilisateurs non-navigateurs.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Utilisation du microphone par défaut du système.';

  @override
  String get viewLabel => 'Vue';

  @override
  String get viewLogs => 'Voir les journaux';

  @override
  String voiceInstallFailed(String error) {
    return 'Échec de l\'installation : $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Non installé. Télécharge ~200 Mo une seule fois ; fonctionne entièrement sur l\'appareil.';

  @override
  String get voiceModelNotInstalledLabel => 'Modèle vocal non installé.';

  @override
  String get voiceRedownloadBody =>
      'Les fichiers du modèle existant seront supprimés et l\'archive de ~200 Mo sera téléchargée à nouveau. La transcription vocale sera indisponible jusqu\'à la fin du téléchargement.';

  @override
  String get voiceRemoveBody =>
      'La transcription vocale sera désactivée jusqu\'à ce que vous la réinstalliez. Vous pouvez la réinstaller à tout moment.';

  @override
  String get voiceTranscription => 'Transcription vocale';

  @override
  String get weakIsolationDescription =>
      'Isolation faible — limite de namespace uniquement, pas de limite de kernel.';

  @override
  String get whenOffServerStaysStopped =>
      'Si désactivé, le serveur reste arrêté jusqu\'à ce que vous le démarriez.';

  @override
  String get speechModel => 'Modèle de reconnaissance vocale';

  @override
  String get speechModelHint =>
      'Utilisé pour la transcription des réunions et le micro du composeur.';

  @override
  String get voiceModelInstalled =>
      'Installé. Alimente la transcription des réunions et le bouton micro du composeur.';

  @override
  String get meetingMicSilentWarning =>
      'Votre micro est peut-être coupé — les autres parlent mais rien n\'arrive à votre microphone.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'L\'enregistrement et la transcription restent sur cette machine. Le résumé est rédigé par un agent : s\'il utilise un modèle cloud, votre transcription et vos notes sont envoyées à ce fournisseur.';

  @override
  String get meetingTemplates => 'Modèles de notes de réunion';

  @override
  String get meetingTemplatesHint =>
      'Adaptez le résumé IA à un type de réunion. Le modèle actif s’applique aux nouveaux résumés et aux relances.';

  @override
  String get meetingTemplateActive => 'Modèle actif';

  @override
  String get meetingTemplateAdd => 'Ajouter un modèle';

  @override
  String get meetingTemplateNewTitle => 'Nouveau modèle';

  @override
  String get meetingTemplateEditTitle => 'Modifier le modèle';

  @override
  String get meetingTemplateNameLabel => 'Nom';

  @override
  String get meetingTemplateNameHint => 'p. ex. Revue de sprint';

  @override
  String get meetingTemplateInstructionsLabel => 'Instructions';

  @override
  String get meetingTemplateInstructionsHint =>
      'Comment l’IA doit-elle structurer et accentuer ces notes ?';

  @override
  String get agentAssistant => 'Assistant IA';

  @override
  String get workingMemory => 'Mémoire de travail';

  @override
  String get workspaceName => 'Nom de l\'espace de travail';

  @override
  String get workspaceScopedSkills =>
      'Fichiers de compétences limités à l\'espace de travail, attachés aux agents.';

  @override
  String get workspaces => 'Espaces de travail';

  @override
  String get conversationWorkingMemoryHint =>
      'Notes, observations et plans que les exécutions de cette conversation conservent d’un tour à l’autre…';

  @override
  String get writeSkillContent =>
      'Écrivez le contenu de votre compétence ici (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count ans',
      one: 'il y a 1 an',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'hier';

  @override
  String get focusModeStart => 'Démarrer une session de concentration';

  @override
  String get focusModeConfigTitle => 'Démarrer une session de concentration';

  @override
  String get focusModeGoalLabel => 'Objectif';

  @override
  String get focusModeGoalHint => 'Sur quoi travaillez-vous ?';

  @override
  String get focusModeDurationLabel => 'Durée';

  @override
  String get focusModeBlockNotifications => 'Bloquer les notifications';

  @override
  String get focusModeStartButton => 'Démarrer';

  @override
  String get focusModeFloat => 'Réduire dans la barre';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get acceptAndResolve => 'Accepter et résoudre';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Il semble que vous fassiez beaucoup de révisions d\'affilée. Prenez une pause !';
  }

  @override
  String get notificationSound => 'Son de notification';

  @override
  String get notificationSoundDescription =>
      'Son joué quand une notification est affichée.';

  @override
  String get notificationSoundNone => 'Aucun';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Ping doux';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Cloche';

  @override
  String get notificationSoundDeskBell => 'Sonnette de comptoir';

  @override
  String get notificationSoundMessageLanded => 'Message reçu';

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
  String get notificationSoundTest => 'Tester';

  @override
  String get notificationVolume => 'Volume';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Aucune PR de @$login dans cet espace de travail';
  }

  @override
  String get usersLabel => 'Utilisateurs';

  @override
  String get mergePullRequest => 'Merge pull request';

  @override
  String get forceMergePullRequest => 'Force merge pull request';

  @override
  String get bypassAndMerge => 'Contourner et fusionner';

  @override
  String get resolveConflicts => 'Résoudre les conflits';

  @override
  String get reviewAgain => 'Relancer la revue';

  @override
  String get prRailActionsLabel => 'Actions de la pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits seront compressés',
      one: '1 commit sera compressé',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Fusionne $head dans $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed sur $total fichiers vus';
  }

  @override
  String get closePullRequest => 'Close pull request';

  @override
  String get closePullRequestConfirm =>
      'Are you sure you want to close this pull request?';

  @override
  String get stackedPullRequests => 'Pull requests empilées';

  @override
  String partOfStack(int position, int total) {
    return 'Partie d\'une pile ($position sur $total)';
  }

  @override
  String get createStack => 'Créer une pile';

  @override
  String get createStackDialogTitle => 'Créer une pile de pull requests';

  @override
  String createStackDialogBody(int count) {
    return 'Ces $count pull requests seront empilées, de la base vers le sommet :';
  }

  @override
  String get createStackInvalidSelection =>
      'Sélectionnez au moins deux pull requests du même dépôt pour créer une pile';

  @override
  String get createStackNotAChain =>
      'Les pull requests sélectionnées ne forment pas une chaîne : la branche de base de chacune doit être la branche head de la précédente';

  @override
  String get createStackAlreadyStacked =>
      'Une ou plusieurs pull requests sélectionnées sont déjà dans une pile';

  @override
  String get stackCreated => 'Pile créée';

  @override
  String get stackCreationFailed => 'Impossible de créer la pile';

  @override
  String get squashAndMerge => 'Squash and merge';

  @override
  String get createMergeCommit => 'Create a merge commit';

  @override
  String get rebaseAndMerge => 'Rebase and merge';

  @override
  String get mergeMethod => 'Méthode de fusion';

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
  String get markReadyForReview => 'Prête pour la revue';

  @override
  String get markReadyForReviewConfirm =>
      'Cette pull request ne sera plus un brouillon. Les relecteurs sont notifiés, les vérifications requises conditionnent la fusion et toute automatisation guettant les pull requests prêtes se déclenche.';

  @override
  String get convertToDraft => 'Convertir en brouillon';

  @override
  String get convertToDraftConfirm =>
      'Cette pull request repassera en brouillon. Ses demandes de revue en attente seront annulées et elle ne pourra plus être fusionnée tant que vous ne l\'aurez pas remarquée comme prête.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request marquée comme prête pour la revue';

  @override
  String get pullRequestConvertedToDraft =>
      'Pull request convertie en brouillon';

  @override
  String failedToMarkPrReady(String error) {
    return 'Échec du passage en prête pour la revue : $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Échec de la conversion en brouillon : $error';
  }

  @override
  String get checksFailing => 'Échec des vérifications';

  @override
  String get reviewsPending => 'Some reviews are pending';

  @override
  String get mergeConflictsWithBase =>
      'Cette branche a des conflits qui doivent être résolus';

  @override
  String get branchOutOfDateWithBase =>
      'Cette branche n\'est pas à jour avec la branche de base';

  @override
  String get mergeBlockedByBranchProtection =>
      'La protection de branche bloque cette fusion';

  @override
  String get confirm => 'Confirmer';

  @override
  String get trustedSitesSectionTitle => 'Sites de confiance';

  @override
  String get trustedSitesEmpty =>
      'Aucun site de confiance. Ajoutez un domaine pour y désactiver le blocage.';

  @override
  String get addTrustedSite => 'Ajouter un site de confiance';

  @override
  String get removeTrustedSite => 'Supprimer';

  @override
  String get disableBlockingForThisSite => 'Désactiver le blocage sur ce site';

  @override
  String get enableBlockingForThisSite => 'Activer le blocage sur ce site';

  @override
  String get enterDomainHint => 'ex. exemple.com';

  @override
  String get invalidDomain => 'Saisissez un domaine valide (ex. exemple.com)';

  @override
  String get pageLoadTimedOut =>
      'Chargement de la page expiré. Rechargez ou ouvrez dans le navigateur.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Declarative multi-step agent workflows';

  @override
  String get pipelinesRunPipeline => 'Exécuter le pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Exécuter le pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Choisissez un pipeline et renseignez ses entrées pour lancer une exécution.';

  @override
  String get pipelineRunNoInputsBadge => 'Aucune entrée';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées',
      one: '1 entrée',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Ce pipeline ne nécessite aucune entrée.';

  @override
  String get pipelineRunSubmit => 'Exécuter le pipeline';

  @override
  String get pipelineRunCouldNotStart => 'Impossible de démarrer l\'exécution.';

  @override
  String pipelineRunStarted(String name) {
    return '$name démarré';
  }

  @override
  String get pipelineRunEmptyTitle => 'Aucun pipeline prêt à être lancé';

  @override
  String get pipelineRunEmptyHint =>
      'Activez un pipeline et activez l\'exécution manuelle dans son éditeur pour le lancer ici.';

  @override
  String get pipelineRunManagePipelines => 'Gérer les pipelines';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Simultanéité';

  @override
  String get pipelineRunSettingsMaxParallel => 'Exécutions parallèles max';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Laissez vide pour illimité. Les exécutions supplémentaires attendent dans une file et démarrent dès qu\'une place se libère.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Illimité';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Saisissez un nombre entier supérieur ou égal à 1, ou laissez vide pour illimité.';

  @override
  String get pipelineRunSettingsCostCap => 'Plafond de coût par exécution';

  @override
  String get pipelineRunSettingsCostCapHint => 'Aucun plafond';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'En dollars. Une exécution qui l\'atteint est retenue jusqu\'à ce qu\'on relève son plafond. Laissez vide pour aucun plafond.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Saisissez un montant supérieur à zéro, jusqu\'à $ceiling, ou laissez le champ vide.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Entrées';

  @override
  String get pipelineRunSettingsAddInput => 'Ajouter une entrée';

  @override
  String get pipelineRunSettingsNoInputs => 'Aucune entrée pour l\'instant.';

  @override
  String get pipelineInputEditTitle => 'Champ d\'entrée';

  @override
  String get pipelineInputKeyLabel => 'Clé';

  @override
  String get pipelineInputKeyHelp =>
      'Clé d\'état sous laquelle la valeur est stockée (par ex. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Libellé';

  @override
  String get pipelineInputTypeLabel => 'Type';

  @override
  String get pipelineInputOptionsLabel => 'Options (séparées par des virgules)';

  @override
  String get pipelineInputDefaultLabel => 'Valeur par défaut';

  @override
  String get pipelineInputPlaceholderLabel => 'Texte indicatif';

  @override
  String get pipelineInputHelpLabel => 'Texte d\'aide';

  @override
  String get pipelineInputRequiredLabel => 'Obligatoire';

  @override
  String get pipelineInputTypeText => 'Texte';

  @override
  String get pipelineInputTypeMultiline => 'Texte multiligne';

  @override
  String get pipelineInputTypeNumber => 'Nombre';

  @override
  String get pipelineInputTypeBoolean => 'Bascule';

  @override
  String get pipelineInputTypeSelect => 'Liste déroulante';

  @override
  String get pipelineRunsEmpty => 'No pipeline runs yet';

  @override
  String get pipelineRunsEmptyHint =>
      'Cliquez sur « Exécuter le pipeline » pour en lancer un.';

  @override
  String get pipelinesNoSteps => 'No steps recorded yet';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Sélectionnez un espace de travail pour voir ses pipelines';

  @override
  String pipelinesLoadError(String error) {
    return 'Échec du chargement des pipelines : $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Échec du démarrage du pipeline : $error';
  }

  @override
  String get pipelineStatusPending => 'Pending';

  @override
  String get pipelineStatusQueued => 'En file d\'attente';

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
    return '$completed sur $total étapes';
  }

  @override
  String get pipelineStepStarted => 'Démarré';

  @override
  String get pipelineStepFinished => 'Terminé';

  @override
  String get pipelineStepDurationLabel => 'Durée';

  @override
  String get pipelineStepError => 'Erreur';

  @override
  String get pipelineStepInput => 'Entrée';

  @override
  String get pipelineStepOutput => 'Sortie';

  @override
  String get pipelineStepNotExecuted => 'Pas encore exécuté';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Échec à $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Manuel';

  @override
  String get pipelineStepSkippedReason => 'Ignoré';

  @override
  String get pipelineStepPriorAttempts => 'Tentatives précédentes';

  @override
  String get pipelineStepAttemptLabel => 'Tentative';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Tentative $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Interrompue';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Durée';

  @override
  String get pipelineRunQueueNext => 'Suivant';

  @override
  String pipelineRunQueuePosition(int position) {
    return '${position}e en file';
  }

  @override
  String get pipelineRunColumnStarted => 'Démarré';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Relancé $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Tentative $number';
  }

  @override
  String get pipelineRunAttempts => 'Tentatives';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Tentative $number sur $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Dernière tentative';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'premier démarrage $time';
  }

  @override
  String get pipelineRunFilterAll => 'Tous';

  @override
  String get pipelineRunFilterEmpty =>
      'Aucune exécution ne correspond à ce filtre';

  @override
  String get relativeJustNow => 'à l\'instant';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count min',
      one: 'il y a 1 min',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count heures',
      one: 'il y a 1 heure',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count jours',
      one: 'il y a 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Éditeur glisser-déposer pour les pipelines qui enchaînent les exécutions d\'agents, les vérifications et les approbations.';

  @override
  String get pipelinesNew => 'Nouveau pipeline';

  @override
  String get pipelinesEmpty => 'Aucun pipeline. Créez-en un pour commencer.';

  @override
  String get pipelineBuiltInBadge => 'Intégré';

  @override
  String get pipelineDuplicate => 'Dupliquer';

  @override
  String pipelineCopyName(String name) {
    return '$name (copie)';
  }

  @override
  String get pipelineMoreActions => 'Plus d’actions';

  @override
  String get pipelineReadOnlyNotice =>
      'Les pipelines intégrés sont en lecture seule. Dupliquez-le pour apporter des modifications.';

  @override
  String get pipelineAlwaysOn =>
      'Toujours activé. D\'autres fonctionnalités dépendent de ce pipeline.';

  @override
  String get pipelineTriggerLabel => 'Déclencheur';

  @override
  String get pipelineDeleteConfirmTitle => 'Supprimer le pipeline ?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Supprimer le pipeline $name ? Cette action est irréversible.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Faites glisser des types de nœuds depuis la barre latérale, puis connectez-les.';

  @override
  String get unsavedChanges => 'Modifications non enregistrées';

  @override
  String get nodeLibraryTitle => 'Bibliothèque de nœuds';

  @override
  String get nodeLibraryHint =>
      'Glissez un élément sur le canevas pour ajouter un nœud.';

  @override
  String get editorEmptyCanvas =>
      'Glissez un nœud depuis la bibliothèque pour commencer.';

  @override
  String get pipelineWhenThisHappens => 'Lorsque ceci se produit';

  @override
  String get pipelineDoThis => 'Faire ceci';

  @override
  String get pipelineTidyUp => 'Réorganiser la disposition';

  @override
  String get pipelineEditorHint =>
      'Glissez les étapes pour les disposer · glissez une poignée pour relier';

  @override
  String get pipelineRemoveConnection => 'Retirer la connexion';

  @override
  String get pipelineDragToConnect => 'Glissez pour relier';

  @override
  String get pipelineNewDefaultName => 'Nouveau pipeline';

  @override
  String get nodeCategoryTriggers => 'Déclencheurs';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Ajouter un déclencheur';

  @override
  String get nodeConfigTitle => 'Configuration du nœud';

  @override
  String get nodeConfigLabel => 'Libellé';

  @override
  String get nodeSectionSubPipeline => 'Sous-pipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline à exécuter';

  @override
  String get nodeConfigCallPipelineHint => 'Choisir un pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Cette étape a besoin d\'un pipeline à exécuter.';

  @override
  String get nodeConfigCallNoPipeline => 'Aucun pipeline choisi';

  @override
  String get nodeConfigCallInputsHelp =>
      'Les valeurs de départ du pipeline. Saisissez une valeur, ou un placeholder à double accolade pour transmettre une valeur de cette exécution. Un placeholder seul transmet la valeur telle quelle, donc une liste reste une liste. Ces valeurs l\'emportent sur les clés d\'entrée de même nom.';

  @override
  String get nodeConfigCallInputName => 'Nom de l\'entrée';

  @override
  String get nodeConfigCallInputValue => 'Valeur';

  @override
  String get pipelineNodeSectionPrompt => 'Consigne';

  @override
  String get pipelineAgentsSection => 'Agents';

  @override
  String get pipelineAgentsNoneLinked =>
      'Aucun nœud Agent n’est lié. Faites glisser depuis le port d’un nœud Agent vers le bord inférieur de ce nœud pour le lier.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'S\'exécute avec : $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'modèle par défaut de l\'espace de travail';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Modèle par défaut de l’espace de travail';

  @override
  String get pipelineAgentModelUnsetLinked => 'Modèle des agents liés';

  @override
  String get pipelineAgentSkillsAllShort => 'toutes les compétences';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count compétences',
      one: '1 compétence',
      zero: 'aucune compétence',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Définir ici';

  @override
  String get pipelineAgentDefineHereHelp =>
      'S’ajoute à celui des nœuds Agent liés : ses instructions viennent après les leurs, son modèle l’emporte, et ses compétences s’ajoutent aux leurs.';

  @override
  String get pipelineAgentsNotAnAgent => 'Pas un nœud Agent de ce pipeline';

  @override
  String get pipelineAgentsMoveUp => 'Monter';

  @override
  String get pipelineAgentsMoveDown => 'Descendre';

  @override
  String get pipelineAgentsOpen => 'Afficher le nœud';

  @override
  String get pipelineAgentsUnlink => 'Délier';

  @override
  String get pipelineAgentNodeTitle => 'Agent';

  @override
  String get pipelineAgentEyebrow => 'Agent';

  @override
  String get pipelineAgentDragToLink =>
      'Faites glisser vers un nœud pour lier cet agent';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Nœud Agent $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Lié à';

  @override
  String get pipelineAgentUsedByNone =>
      'Aucun nœud n’exécute encore cet agent.';

  @override
  String get pipelineAgentName => 'Nom';

  @override
  String get pipelineAgentNameHint => 'Relecteur';

  @override
  String get pipelineAgentPrompt => 'Instructions';

  @override
  String get pipelineAgentPromptHelp =>
      'Qui est l’agent et comment il travaille. Ce texte précède le prompt de chaque nœud qui l’exécute.';

  @override
  String get pipelineAgentPromptHint =>
      'Vous relisez les pull requests pour vérifier leur justesse et leur sécurité.';

  @override
  String get pipelineAgentModel => 'Modèle';

  @override
  String get pipelineAgentSkills => 'Compétences';

  @override
  String get pipelineAgentSkillsAll => 'Proposer toutes les compétences';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Inclut les compétences ajoutées plus tard.';

  @override
  String get pipelineAgentSkillsSearch => 'Rechercher des compétences';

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
      other: '$selectedString sur $totalString sélectionnés',
      one: '$selectedString sur 1 sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Tout sélectionner';

  @override
  String get pipelineAgentSkillsSelectNone => 'Tout désélectionner';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Espace de travail';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Aucune compétence de l’espace de travail n’est installée.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Plus disponibles';

  @override
  String get pipelineIssueAgentMissing =>
      'Ce nœud exécute un agent mais n’en nomme aucun. Liez un nœud Agent ou définissez-en un ici.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Lie “$name”, qui n’est pas un nœud Agent de ce pipeline.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Ce nœud Agent ne définit rien. Donnez-lui des instructions, un modèle ou des compétences.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Aucun nœud n’exécute cet agent. Liez-le à un nœud qui exécute un agent, ou supprimez-le.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Ce nœud n’exécute aucun agent : il ne peut donc ni en lier ni en définir un.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Un nœud Agent ne s’exécute jamais dans le flux. Liez-le à l’entrée agent d’un nœud au lieu de le relier comme un flux.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” n’est pas une référence de compétence.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Choisissez le modèle et son fournisseur ensemble.';

  @override
  String get pipelineIssueError => 'Erreur';

  @override
  String get pipelineIssueWarning => 'Avertissement';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nœuds à corriger',
      one: '1 nœud à corriger',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nœuds à vérifier',
      one: '1 nœud à vérifier',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (indisponible)';
  }

  @override
  String get modelFieldLabel => 'Modèle';

  @override
  String get nodeSectionGoal => 'Budget et critères d\'achèvement';

  @override
  String get nodeSectionData => 'Entrées et sortie';

  @override
  String get nodeSectionFlow => 'Conditions d\'exécution';

  @override
  String get nodeSectionFailure => 'Délai d\'expiration et tentatives';

  @override
  String get nodeSectionOutputRules => 'Règles de sortie';

  @override
  String get nodeSectionRetention => 'Rétention';

  @override
  String get nodeSectionFilter => 'Filtre';

  @override
  String get triggerSectionTiming => 'Planification';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count avec valeur';
  }

  @override
  String get nodeConfigStartWhen => 'Démarrer quand';

  @override
  String get nodeConfigStartWhenAny => 'Toute étape entrante se termine';

  @override
  String get nodeConfigStartWhenAll =>
      'Toutes les étapes entrantes sont terminées';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Ouvert par $node';
  }

  @override
  String get nodeConfigRoomHint => 'Choisir un espace…';

  @override
  String get nodeConfigRoomHelp =>
      'Où travaillent les agents de ce nœud : l\'espace qu\'un nœud Open conversation ouvre pour l\'exécution, ou un espace existant.';

  @override
  String get nodeConfigRoomMissing =>
      'Ce nœud a besoin d\'un espace. Ajoutez un nœud Open conversation avant lui, ou choisissez un espace existant.';

  @override
  String get nodeSectionNotification => 'Notification';

  @override
  String get nodeConfigNotifyTitle => 'Titre';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline terminé';

  @override
  String get nodeConfigNotifyMessage => 'Message';

  @override
  String get nodeSectionLoop => 'Boucle';

  @override
  String get nodeConfigLoopList => 'Liste à parcourir';

  @override
  String get nodeConfigLoopListHelp =>
      'La clé d\'état qui contient la liste. Le nœud exécute son agent une fois par élément.';

  @override
  String get nodeConfigLoopItem => 'Nom de l\'élément';

  @override
  String get nodeConfigLoopItemHelp =>
      'Nom de chaque élément dans le prompt, sous forme de placeholder à double accolade. Laissez vide pour utiliser item.';

  @override
  String get nodeConfigInputKeys =>
      'Clés d\'entrée (séparées par des virgules)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Clés d\'état consommées par ce nœud. Utilisées pour la substitution dans le prompt.';

  @override
  String get nodeConfigRepos => 'Dépôts à cloner';

  @override
  String get nodeConfigReposHelp =>
      'Dépôts clonés et indexés lorsque ce nœud démarre sa conversation. Tout sélectionner clone l\'ensemble des dépôts (comportement par défaut).';

  @override
  String get nodeConfigRepoBranchHint => 'Branche (par défaut)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'La branche depuis laquelle chaque copie est créée. Laissez vide pour la branche par défaut du dépôt — la copie de travail reçoit sa propre branche, donc rien de ce qu\'un agent valide n\'atterrit sur celle-ci.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Entrées dynamiques conservées : $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Y ouvrir une conversation';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Laissez décoché quand plusieurs nœuds d\'agent suivent : chacun ouvre son propre fil nommé. Cochez quand un seul nœud d\'agent suit, pour que le salon n\'affiche jamais une conversation sans titre à côté.';

  @override
  String get nodeConfigConversationTitle => 'Nom de la conversation';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Donnez le même nom au nœud d\'agent en aval et les deux travaillent dans un seul fil. Par défaut, le libellé du nœud.';

  @override
  String get nodeConfigSpaceName => 'Nom de l\'espace';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Le nom du salon ouvert par ce nœud. Accepte les mêmes variables d\'état qu\'une invite. Laissez vide pour utiliser le libellé du nœud.';

  @override
  String get nodeConfigSpaceNameHint => 'Revue de pr_number';

  @override
  String get nodeConfigStreamTitle => 'Nom de la conversation';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Le fil nommé dans lequel l\'agent de ce nœud travaille au sein du salon. Accepte les mêmes variables d\'état qu\'une invite. Laissez vide et le tour arrive dans la conversation permanente du salon, où un éventail d\'agents s\'entremêle.';

  @override
  String get nodeConfigConversationTitleHint => 'Analyse d\'architecture';

  @override
  String get nodeConfigOutputKey => 'Clé de sortie';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Les étapes suivantes la lisent comme $reference.';
  }

  @override
  String get variableInsert => 'Insérer une variable';

  @override
  String get variableNoMatch => 'Aucune variable ne correspond';

  @override
  String get variableSourceStep => 'Sorties des étapes';

  @override
  String get variableSourceInput => 'Entrées de l\'exécution';

  @override
  String get variableSourceTrigger => 'Déclencheur';

  @override
  String get variableSourceRun => 'Chaque exécution';

  @override
  String get variableSourceLoop => 'Cette boucle';

  @override
  String variableFromStep(String step) {
    return 'Écrite par l\'étape $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Envoyée par le déclencheur $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Envoyée par le déclencheur';

  @override
  String variableFromInput(String input) {
    return 'L\'entrée d\'exécution $input, renseignée pour une exécution manuelle';
  }

  @override
  String get variableFromRun => 'Définie pour chaque exécution';

  @override
  String get variableFromLoop => 'L\'élément sur lequel cette boucle travaille';

  @override
  String get variableMayBeMissing =>
      'Toutes les exécutions ne l\'ont pas. Elle est lue comme vide lorsqu\'elle manque.';

  @override
  String get variableUnknown =>
      'Rien avant cette étape ne la fournit. Elle est lue comme vide.';

  @override
  String get variableUnverified =>
      'Non listée pour cette étape. Elle est lue comme vide, sauf si le déclencheur l\'envoie.';

  @override
  String variableNotUpstream(String step) {
    return 'L\'étape $step l\'écrit, mais ne s\'exécute pas avant celle-ci. Connectez cette étape en amont.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Non disponible ici : $names';
  }

  @override
  String get variableTypeText => 'Texte';

  @override
  String get variableTypeNumber => 'Nombre';

  @override
  String get variableTypeBoolean => 'Vrai ou faux';

  @override
  String get variableTypeList => 'Liste';

  @override
  String get variableTypeObject => 'Objet';

  @override
  String get nodeConfigPrompt => 'Modèle de prompt';

  @override
  String get nodeConfigPromptHelp =>
      'Utilisez des placeholders à double accolade pour insérer des valeurs depuis l\'état à l\'exécution.';

  @override
  String get nodeConfigScript => 'Script bash';

  @override
  String get nodeConfigScriptHelp =>
      'Exécuté avec bash -c dans le bac à sable du système. GH_TOKEN et GITHUB_TOKEN contiennent un jeton en lecture seule pour le dépôt lié. Les placeholders sont mis entre guillemets et substitués avant exécution.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Clé de route depuis $source';
  }

  @override
  String get conditionSectionTitle => 'Condition';

  @override
  String get conditionMode => 'Mode';

  @override
  String get conditionModeFilesAny => 'Fichier(s) présent(s) — au moins un';

  @override
  String get conditionModeFilesAll => 'Fichiers présents — tous';

  @override
  String get conditionModeComparison => 'Comparaison';

  @override
  String get conditionModeSwitch => 'Aiguillage';

  @override
  String get conditionFilePaths => 'Chemins de fichiers';

  @override
  String get conditionFilePathsAnyHelp =>
      'Un chemin par ligne, relatif au répertoire de base. Renvoie true si au moins un existe.';

  @override
  String get conditionFilePathsAllHelp =>
      'Un chemin par ligne, relatif au répertoire de base. Renvoie true seulement si tous existent.';

  @override
  String get conditionBaseKey => 'Clé du répertoire de base';

  @override
  String get conditionBaseKeyHelp =>
      'Clé d\'état contenant le répertoire de résolution des chemins (par défaut repo_local_path).';

  @override
  String get conditionRecursive => 'Chercher dans les sous-dossiers';

  @override
  String get conditionNegate => 'Inverser : route true si absent';

  @override
  String get conditionLeft => 'Valeur de gauche';

  @override
  String get conditionOperator => 'Opérateur';

  @override
  String get conditionRight => 'Valeur de droite';

  @override
  String get conditionSwitchKey => 'Aiguiller sur la clé d\'état';

  @override
  String get conditionCases => 'Cas (séparés par des virgules)';

  @override
  String get conditionCasesHelp =>
      'Clés de route à comparer à la valeur, dans l\'ordre.';

  @override
  String get conditionDefaultCase => 'Cas par défaut';

  @override
  String get triggerManualHelp =>
      'Afficher sur la page d\'exécution et lancer à la main.';

  @override
  String get triggerKindSchedule => 'Selon un calendrier';

  @override
  String get triggerScheduleExprLabel =>
      'Planification (cron ou every:secondes)';

  @override
  String get triggerTimezoneLabel => 'Fuseau horaire (facultatif)';

  @override
  String get triggerCatchUpLabel => 'En cas d\'exécutions manquées';

  @override
  String get triggerCatchUpRunOnce => 'Exécuter une fois';

  @override
  String get triggerCatchUpSkip => 'Ignorer';

  @override
  String get syncHealthTitle => 'État de la synchronisation';

  @override
  String get syncHealthNeverSynced => 'Jamais synchronisé';

  @override
  String get syncOutcomeOk => 'Synchronisé';

  @override
  String get syncOutcomeFailed => 'Échec';

  @override
  String get syncOutcomeSkipped => 'Ignoré';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count échecs consécutifs';
  }

  @override
  String get triggerWebhookHelp =>
      'Une URL de webhook signée est générée. Les systèmes externes y envoient une requête POST pour lancer ce pipeline.';

  @override
  String get triggerWebhookPathLabel => 'Chemin du webhook';

  @override
  String get triggerMatchStatusLabel => 'Uniquement quand le statut est';

  @override
  String get triggerSummaryNone => 'Aucun déclencheur';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Toutes les ${seconds}s';
  }

  @override
  String get triggerEventManual => 'Exécution manuelle';

  @override
  String get triggerEventSchedule => 'Calendrier';

  @override
  String get triggerEventPrStatusChanged => 'Statut de la PR modifié';

  @override
  String get triggerEventExternalPr => 'PR externe ouverte';

  @override
  String get triggerEventPrPublished => 'PR publiée';

  @override
  String get triggerEventPrMerged => 'PR fusionnée';

  @override
  String get triggerEventRepoAdded => 'Dépôt ajouté';

  @override
  String get triggerEventCodeGraphWatch => 'Modification de fichier';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers modifiés',
      one: '1 fichier modifié',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count de plus';
  }

  @override
  String get pipelineRunCauseRescan => 'Modifié sur le disque';

  @override
  String get pipelineRunCauseInitial => 'Première indexation de cette copie';

  @override
  String get triggerEventMessageReceived => 'Message reçu';

  @override
  String get triggerEventTicketCompleted => 'Tâche terminée';

  @override
  String get triggerEventTicketFailed => 'Tâche échouée';

  @override
  String get triggerEventTicketCancelled => 'Tâche annulée';

  @override
  String get triggerEventBudgetCrossed => 'Seuil de budget dépassé';

  @override
  String get nodeLibrarySearchHint => 'Rechercher des nœuds';

  @override
  String get nodeLibraryNoMatches => 'Aucun nœud correspondant';

  @override
  String get nodeCategoryFlow => 'Flux et logique';

  @override
  String get nodeCategoryPr => 'Revue de PR';

  @override
  String get nodeCategoryAgents => 'Agents';

  @override
  String get nodeCategoryMessaging => 'Messagerie';

  @override
  String get nodeCategoryCode => 'Code';

  @override
  String get triggerDisabledTag => 'désactivé';

  @override
  String get pipelineInputTypeRepo => 'Dépôt';

  @override
  String get pipelineRunNoRepos => 'Aucun dépôt dans cet espace de travail.';

  @override
  String get ticketingProvider => 'Fournisseur de tickets';

  @override
  String get connectGitHubAndTicketing =>
      'Connectez un hébergeur de code pour que Control Center puisse lire vos pull requests, tickets et revues. Les identifiants sont conservés par votre serveur, jamais par cette machine.';

  @override
  String get triggerEventTicketAssigned => 'Ticket assigné';

  @override
  String get triggerEventTicketCreated => 'Ticket créé';

  @override
  String get triggerEventTicketStatusChanged => 'Statut du ticket modifié';

  @override
  String get triggerEventMeetingRecordingStopped =>
      'Enregistrement de la réunion arrêté';

  @override
  String get triggerEventSkillUpdated => 'Compétence mise à jour';

  @override
  String get triggerEventSpaceDeleted => 'Espace supprimé';

  @override
  String get triggerEventSpaceArchived => 'Espace archivé';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Provisionnement de l\'espace modifié';

  @override
  String get triggerEventPrHeadChanged => 'Head de la PR modifié';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Statut de l\'environnement modifié';

  @override
  String get triggerEventEnvironmentReady => 'Environnement prêt';

  @override
  String get triggerEventEnvironmentDestroyed => 'Environnement détruit';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Processus de l\'environnement terminé';

  @override
  String get triggerExternalPrHelp =>
      'Une pull request ouverte sur l\'hôte de code, pas depuis Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Une pull request ouverte depuis Control Center ou par un agent.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Fusionnée, fermée, ouverte, rouverte ou approuvée. Filtrez par statut dans l\'inspecteur.';

  @override
  String get triggerPrMergedHelp =>
      'Uniquement lorsque la pull request est fusionnée, pas fermée ni rouverte.';

  @override
  String get triggerRepoAddedHelp =>
      'Un dépôt est lié à cet espace de travail.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Un fichier d\'un dépôt lié change sur le disque.';

  @override
  String get triggerMessageReceivedHelp =>
      'Un nouveau message arrive dans un espace.';

  @override
  String get triggerTicketCreatedHelp =>
      'Un ticket est créé dans cet espace de travail.';

  @override
  String get triggerTicketStatusChangedHelp => 'Un ticket change de statut.';

  @override
  String get triggerTicketCompletedHelp => 'Un ticket se termine avec succès.';

  @override
  String get triggerTicketFailedHelp =>
      'Une exécution d\'agent a échoué et le ticket est marqué comme échoué.';

  @override
  String get triggerTicketCancelledHelp =>
      'Un ticket est annulé et ne continuera pas.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Une limite de dépense de l\'espace de travail est dépassée.';

  @override
  String get triggerTicketAssignedHelp =>
      'Un ticket est attribué à une personne, un agent ou une équipe.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'L\'enregistrement d\'une réunion se termine.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Une compétence est installée ou mise à jour.';

  @override
  String get triggerSpaceDeletedHelp =>
      'Un espace de conversation est supprimé.';

  @override
  String get triggerSpaceArchivedHelp =>
      'Un espace de conversation est archivé.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Le provisionnement des worktrees d\'un espace démarre, se termine ou échoue.';

  @override
  String get triggerPrHeadChangedHelp =>
      'De nouveaux commits sont poussés sur une pull request ouverte.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Un environnement d\'espace passe à un nouveau statut.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Un environnement d\'espace a démarré et peut être utilisé.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Un environnement d\'espace est démantelé.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Un processus lancé par un environnement se termine.';

  @override
  String get navTickets => 'Tickets';

  @override
  String get ticketsTitle => 'Tickets';

  @override
  String get newTicket => 'Nouveau ticket';

  @override
  String get noTicketsYet => 'Aucun ticket pour le moment';

  @override
  String get addCollaborator => 'Ajouter un collaborateur';

  @override
  String get noCollaborators => 'Aucun collaborateur pour l\'instant';

  @override
  String get linkedPullRequests => 'Pull requests liées';

  @override
  String get noLinkedPullRequests => 'Aucune pull request liée';

  @override
  String get stopAgent => 'Arrêter l\'agent';

  @override
  String get ticketProperties => 'Propriétés';

  @override
  String get ticketTabIssue => 'Ticket';

  @override
  String get ticketSelectPrompt =>
      'Sélectionnez un ticket pour afficher ses détails';

  @override
  String get unassigned => 'Non assigné';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'À faire';

  @override
  String get ticketStatusInProgress => 'En cours';

  @override
  String get ticketStatusInReview => 'En revue';

  @override
  String get ticketStatusDone => 'Terminé';

  @override
  String get ticketStatusBlocked => 'Bloqué';

  @override
  String get ticketStatusFailed => 'Échoué';

  @override
  String get ticketStatusCancelled => 'Annulé';

  @override
  String get notificationTicketAssigned => 'Ticket assigné';

  @override
  String get notificationTicketStatusChanged => 'Statut du ticket modifié';

  @override
  String get priority => 'Priorité';

  @override
  String get status => 'Statut';

  @override
  String get assignee => 'Assigné à';

  @override
  String get labels => 'Étiquettes';

  @override
  String get noLabelsYet => 'Aucune étiquette';

  @override
  String get clearLabels => 'Effacer les étiquettes';

  @override
  String get pipelineStepAgentActivity => 'Activité de l\'agent';

  @override
  String get runStatusCompleted => 'Terminé';

  @override
  String get runStatusQueued => 'En file d\'attente';

  @override
  String get ticketDescription => 'Description';

  @override
  String get ticketPriorityNone => 'Aucune';

  @override
  String get ticketPriorityUrgent => 'Urgent';

  @override
  String get ticketPriorityHigh => 'Élevée';

  @override
  String get ticketPriorityMedium => 'Moyenne';

  @override
  String get ticketPriorityLow => 'Basse';

  @override
  String get ticketViewList => 'Liste';

  @override
  String get ticketViewBoard => 'Tableau';

  @override
  String get ticketTitlePlaceholder => 'Titre du ticket';

  @override
  String get ticketDescriptionPlaceholder => 'Ajouter une description…';

  @override
  String get createMore => 'En créer d\'autres';

  @override
  String selectedCount(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get clearSelection => 'Effacer la sélection';

  @override
  String get bulkDeleteTitle => 'Supprimer les tickets';

  @override
  String bulkDeleteMessage(int count) {
    return 'Supprimer $count tickets sélectionnés ? Action irréversible.';
  }

  @override
  String get assignTo => 'Assigner à…';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsTooltip => 'Notifications';

  @override
  String get notificationsEmpty => 'Vous êtes à jour';

  @override
  String notificationsUnreadCount(int count) {
    return '$count non lues';
  }

  @override
  String get notificationsMarkRead => 'Marquer comme lu';

  @override
  String get notificationsMarkUnread => 'Marquer comme non lu';

  @override
  String get notificationsEntryActions => 'Actions de notification';

  @override
  String get markAllRead => 'Tout marquer comme lu';

  @override
  String get noWorkspace => 'Aucun espace de travail';

  @override
  String get selectWorkspace => 'Sélectionner un espace de travail';

  @override
  String get navMemory => 'Mémoire';

  @override
  String get memoryTabFacts => 'Faits';

  @override
  String get memoryTabPolicies => 'Politiques';

  @override
  String get memoryGraphShowFacts => 'Afficher les faits';

  @override
  String get memoryGraphHideFacts => 'Masquer les faits';

  @override
  String get memoryGraphExpandAll => 'Afficher tous les faits';

  @override
  String get memoryGraphCollapseAll => 'Masquer tous les faits';

  @override
  String get memoryTabGraph => 'Graphe de connaissances';

  @override
  String get memoryNoWorkspace =>
      'Sélectionnez un espace de travail pour voir sa mémoire.';

  @override
  String get searchArticles => 'Rechercher des articles';

  @override
  String get filterAll => 'Tout';

  @override
  String get filterUnread => 'Non lus';

  @override
  String get filterSaved => 'Enregistrés';

  @override
  String get saveArticle => 'Enregistrer l\'article';

  @override
  String get removeFromSaved => 'Retirer des enregistrés';

  @override
  String get filterBySource => 'Filtrer par source';

  @override
  String get viewAsList => 'Vue liste';

  @override
  String get viewAsGrid => 'Vue grille';

  @override
  String get noMatchingArticles => 'Aucun article correspondant';

  @override
  String get noMatchingArticlesBody =>
      'Essayez une autre recherche ou un autre filtre de source.';

  @override
  String get allCaughtUp => 'Tout est à jour';

  @override
  String get allCaughtUpBody => 'Aucun article non lu — revenez plus tard.';

  @override
  String get openArticlesInAppDescription =>
      'Ouvrir les liens dans le lecteur intégré plutôt que dans votre navigateur par défaut.';

  @override
  String get blockAdsTrackersDescription =>
      'Supprimer les publicités, les traqueurs et les bannières de cookies des articles ouverts dans le lecteur.';

  @override
  String get agentQuestionHeader => 'Question pour vous';

  @override
  String get agentQuestionAnsweredLabel => 'Répondu';

  @override
  String get agentQuestionFreeformHint => 'Saisissez votre réponse…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Question $index sur $count';
  }

  @override
  String get agentQuestionSkip => 'Ignorer';

  @override
  String get agentQuestionSkippedLabel => 'Ignorée';

  @override
  String get agentQuestionTimedOutLabel => 'Délai expiré';

  @override
  String get agentQuestionTimeLeft => 'Temps restant pour répondre';

  @override
  String get agentQuestionFreeformOptionHint => 'Décrivez-le avec vos mots…';

  @override
  String get reviewRequested => 'Révision demandée';

  @override
  String get noRepositoriesConfigured => 'Aucun dépôt configuré';

  @override
  String openedAgo(String age) {
    return 'Ouvert $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author a ouvert cette pull request';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author a ouvert cette pull request avec $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor a demandé une revue à $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor a retiré la demande de revue pour $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor a demandé une revue à $requested et a retiré la demande de revue pour $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'libellés',
      one: 'libellé',
    );
    return '$actor a ajouté le $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'libellés',
      one: 'libellé',
    );
    return '$actor a retiré le $_temp0 $labels';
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
      other: 'libellés',
      one: 'libellé',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'libellés',
      one: 'libellé',
    );
    return '$actor a ajouté le $_temp0 $added et retiré le $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author a commité';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author a poussé $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author a approuvé ces modifications';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author a demandé des modifications';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commentaires',
      one: '1 commentaire',
    );
    return '$author a approuvé ces modifications et a laissé $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commentaires',
      one: '1 commentaire',
    );
    return '$author a demandé des modifications et a laissé $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commentaires',
      one: '1 commentaire',
    );
    return '$author a laissé une revue avec $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author a laissé une revue';
  }

  @override
  String get prTimelineSomeone => 'Quelqu\'un';

  @override
  String get prHiddenCommentAbuse =>
      'Ce commentaire a été marqué comme abusif.';

  @override
  String get prHiddenCommentOffTopic =>
      'Ce commentaire a été marqué comme hors sujet.';

  @override
  String get prHiddenCommentOutdated =>
      'Ce commentaire a été marqué comme obsolète.';

  @override
  String get prHiddenCommentResolved =>
      'Ce commentaire a été marqué comme résolu.';

  @override
  String get prHiddenCommentDuplicate =>
      'Ce commentaire a été marqué comme doublon.';

  @override
  String get prHiddenCommentSpam => 'Ce commentaire a été marqué comme spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Ce commentaire a été marqué comme étant de faible qualité.';

  @override
  String get prHiddenCommentOther =>
      'Ce commentaire a été marqué comme masqué.';

  @override
  String get prHiddenCommentShow => 'Afficher le commentaire';

  @override
  String get prHiddenCommentHide => 'Masquer le commentaire';

  @override
  String updatedAgo(String age) {
    return 'Mis à jour $age';
  }

  @override
  String get checksPassing => 'Vérifications réussies';

  @override
  String get checksRunning => 'Vérifications en cours';

  @override
  String get needsYourReview => 'Nécessite votre révision';

  @override
  String get checks => 'Vérifications';

  @override
  String get noReviewersAssigned => 'Aucun relecteur assigné';

  @override
  String get noAssignees => 'Aucun responsable';

  @override
  String get loadingEllipsis => 'Chargement…';

  @override
  String get loadingChecks => 'Chargement des vérifications…';

  @override
  String get noChecksYet => 'Aucune vérification exécutée';

  @override
  String get noChangesToReview => 'Aucune modification à relire';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en échec',
      one: '1 en échec',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en cours',
      one: '1 en cours',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ignorées',
      one: '1 ignorée',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count annulées',
      one: '1 annulée',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neutres',
      one: '1 neutre',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réussies',
      one: '1 réussie',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Ouvrir toutes les vérifications';

  @override
  String get prChecksFixWithAgent => 'Corriger tout avec un agent';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres vérifications en échec',
      one: '1 autre vérification en échec',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Délai dépassé';

  @override
  String get prCheckConclusionActionRequired => 'Action requise';

  @override
  String get prCheckRerun => 'Relancer';

  @override
  String prCheckRerunNamed(String name) {
    return 'Relancer $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Impossible de relancer $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Cette vérification ne peut pas être relancée d\'ici. Seul un job GitHub Actions en échec ou annulé du dernier commit peut l\'être.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub n\'a pas autorisé la relance. Vous devez avoir un accès en écriture au dépôt, et la GitHub App doit avoir un accès en lecture et écriture à Actions.';

  @override
  String get showMore => 'Afficher plus';

  @override
  String get showLess => 'Afficher moins';

  @override
  String get backToPullRequests => 'Retour aux pull requests';

  @override
  String get pullRequestNotFound => 'Pull request introuvable';

  @override
  String get pullRequestNotFoundBody =>
      'Elle a peut-être été fusionnée, fermée ou déplacée.';

  @override
  String get couldntLoadPullRequest =>
      'Impossible de charger cette pull request';

  @override
  String get showDetails => 'Afficher les détails';

  @override
  String get noDescriptionProvided => 'Aucune description fournie.';

  @override
  String get factsHint =>
      'Les faits apparaîtront ici à mesure que vos agents apprennent.';

  @override
  String get noFactsMatch => 'Aucun fait ne correspond à votre recherche';

  @override
  String get memoryLoadError => 'Impossible de charger la mémoire';

  @override
  String get sortRecent => 'Récent';

  @override
  String get sortConfidence => 'Confiance';

  @override
  String get confidenceTooltip =>
      'À quel point les agents sont sûrs que ce fait est vrai, de 0 à 100 %.';

  @override
  String get supersededTooltip => 'Un fait plus récent a remplacé celui-ci.';

  @override
  String get domain => 'Domaine';

  @override
  String get fitToView => 'Ajuster à l\'écran';

  @override
  String get project => 'Projet';

  @override
  String get newProject => 'Nouveau projet';

  @override
  String get editProject => 'Modifier le projet';

  @override
  String get deleteProject => 'Supprimer le projet';

  @override
  String get noProject => 'Aucun projet';

  @override
  String get allTickets => 'Tous les tickets';

  @override
  String get projectNamePlaceholder => 'Nom du projet';

  @override
  String get projectDescriptionPlaceholder => 'Description (facultative)';

  @override
  String get projectColorLabel => 'Couleur';

  @override
  String get noProjectsYet => 'Aucun projet pour l\'instant';

  @override
  String get projectTicketsEmpty =>
      'Aucun ticket dans ce projet pour l\'instant';

  @override
  String get createProject => 'Créer le projet';

  @override
  String projectProgress(int done, int total) {
    return '$done sur $total terminés';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Supprimer « $name » ? Ses tickets sont conservés et retirés du projet.';
  }

  @override
  String get projectStatusActive => 'Actif';

  @override
  String get projectStatusCompleted => 'Terminé';

  @override
  String get projectStatusArchived => 'Archivé';

  @override
  String get markProjectCompleted => 'Marquer comme terminé';

  @override
  String get markProjectActive => 'Marquer comme actif';

  @override
  String get archiveProject => 'Archiver';

  @override
  String get restoreProject => 'Restaurer';

  @override
  String get relations => 'Relations';

  @override
  String get relateTo => 'Lier à';

  @override
  String get relationSubIssueOf => 'Sous-tâche de…';

  @override
  String get relationParentOf => 'Parent de…';

  @override
  String get relationBlockedBy => 'Bloqué par…';

  @override
  String get relationBlocking => 'Bloque…';

  @override
  String get relationRelatedTo => 'Lié à…';

  @override
  String get relationDuplicateOf => 'Doublon de…';

  @override
  String get relationGroupParent => 'Parent';

  @override
  String get relationGroupSubIssues => 'Sous-tâches';

  @override
  String get relationGroupBlockedBy => 'Bloqué par';

  @override
  String get relationGroupBlocking => 'Bloque';

  @override
  String get relationGroupRelated => 'Lié';

  @override
  String get relationGroupDuplicateOf => 'Doublon de';

  @override
  String get relationGroupDuplicatedBy => 'Dupliqué par';

  @override
  String get copyId => 'Copier l\'ID';

  @override
  String get ticketIdCopied => 'ID du ticket copié';

  @override
  String get searchTicketsHint => 'Rechercher des tickets…';

  @override
  String get noMatchingTickets => 'Aucun ticket correspondant';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR en attente',
      one: '1 PR en attente',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos dépôts',
      one: '1 dépôt',
    );
    return '$_temp0 de votre revue sur $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Renommez un espace de travail et changez sa marque — sélectionnez-en un à gauche pour le modifier.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos dépôts',
      one: '1 dépôt',
      zero: 'Aucun dépôt',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members membres',
      one: '1 membre',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Membres';

  @override
  String get identity => 'Identité';

  @override
  String get uploadImage => 'Téléverser une image';

  @override
  String get failedToSaveLogo =>
      'Échec de l\'enregistrement du logo. Vérifiez que l\'application peut lire le fichier sélectionné.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG ou GIF jusqu\'à 2 Mo. Sinon, nous utiliserons l\'initiale de l\'espace de travail.';

  @override
  String get workspaceNameFieldHelp =>
      'Affiché dans le sélecteur, le fil d\'Ariane et sur chaque écran.';

  @override
  String get dangerZone => 'Zone sensible';

  @override
  String get deleteThisWorkspace => 'Supprimer cet espace de travail';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Supprime définitivement $name, ses connexions de dépôts, ses agents et sa mémoire. Cette action est irréversible.';
  }

  @override
  String get discard => 'Abandonner';

  @override
  String discardChangesQuestion(String name) {
    return 'Abandonner les modifications non enregistrées de $name ?';
  }

  @override
  String get workspaceUpdated => 'Espace de travail mis à jour';

  @override
  String get editTitle => 'Modifier le titre';

  @override
  String get editDescription => 'Modifier la description';

  @override
  String get addDescription => 'Ajouter une description';

  @override
  String get prTitlePlaceholder => 'Titre';

  @override
  String get prBodyPlaceholder => 'Ajoutez une description';

  @override
  String get write => 'Écrire';

  @override
  String get overview => 'Aperçu';

  @override
  String get noFilesChanged => 'Aucun fichier modifié';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Aperçu';

  @override
  String get imageDiffModeTwoUp => 'Côte à côte';

  @override
  String get imageDiffModeSwipe => 'Balayer';

  @override
  String get imageDiffModeDifference => 'Différence';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent % modifié';
  }

  @override
  String get imageDiffPictures => 'Images';

  @override
  String get imageDiffSource => 'Source';

  @override
  String get imageDiffDeleted => 'Supprimé';

  @override
  String get imageDiffAdded => 'Ajouté';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'L : ${width}px | H : ${height}px';
  }

  @override
  String get outdated => 'Obsolète';

  @override
  String get outdatedComments => 'Commentaires obsolètes';

  @override
  String outdatedCountLabel(int count) {
    return '$count obsolète(s)';
  }

  @override
  String get prTemplateLabel => 'Modèle';

  @override
  String get prTemplateDefault => 'Par défaut';

  @override
  String get addReviewers => 'Ajouter des relecteurs';

  @override
  String get reRequestReview => 'Redemander une relecture';

  @override
  String reRequestReviewFor(String label) {
    return 'Redemander une relecture à $label';
  }

  @override
  String get addAssignees => 'Ajouter des assignés';

  @override
  String get addLabels => 'Ajouter des étiquettes';

  @override
  String get searchLabels => 'Rechercher des étiquettes…';

  @override
  String get noMatchingLabels => 'Aucune étiquette correspondante';

  @override
  String removeLabel(String label) {
    return 'Retirer $label';
  }

  @override
  String get searchUsers => 'Rechercher des personnes…';

  @override
  String get searchReviewers => 'Rechercher des personnes et des équipes…';

  @override
  String get usersSectionLabel => 'Personnes';

  @override
  String get userStatusBusy => 'Occupé';

  @override
  String get teamsSectionLabel => 'Équipes';

  @override
  String get suggestedReviewers => 'Réviseurs suggérés';

  @override
  String get noMatchingUsers => 'Aucune personne correspondante';

  @override
  String get noMatchingReviewers => 'Aucun résultat';

  @override
  String get requiredByCodeOwners => 'Requis par les propriétaires de code';

  @override
  String get reviewRequestedWhenReady =>
      'Révision demandée une fois marquée prête';

  @override
  String get codeOwnerOfFile => 'Vous êtes propriétaire de code de ce fichier';

  @override
  String get prFilterOwnedFilesOnly =>
      'Uniquement les fichiers dont je suis propriétaire de code';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'via $login';
  }

  @override
  String get team => 'Équipe';

  @override
  String get markdownBold => 'Gras';

  @override
  String get markdownItalic => 'Italique';

  @override
  String get markdownHeading => 'Titre';

  @override
  String get markdownBulletList => 'Liste à puces';

  @override
  String get markdownChecklist => 'Liste de tâches';

  @override
  String get markdownCode => 'Code';

  @override
  String get markdownLink => 'Lien';

  @override
  String get markdownQuote => 'Citation';

  @override
  String get markdownTabIndentHint =>
      'Tab insère un retrait ici. Appuyez sur Esc, puis sur Tab pour passer au contrôle suivant.';

  @override
  String get messageAuthorYou => 'Vous';

  @override
  String systemMessageLabel(String content) {
    return 'Système : $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Réessayer l’envoi de $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Sélectionner $name';
  }

  @override
  String get linkPullRequest => 'Lier une pull request';

  @override
  String get addRelation => 'Ajouter une relation';

  @override
  String get playbackPosition => 'Position de lecture';

  @override
  String get prNewChangesRefreshDiff =>
      'Nouvelles modifications — Actualiser le diff';

  @override
  String get notificationsDeliverySchedule => 'Calendrier de livraison';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Mode de regroupement et de livraison des notifications non urgentes.';

  @override
  String get notificationsDeliveryRealtime => 'En temps réel';

  @override
  String get notificationsDeliveryEvery2Hours => 'Toutes les 2 heures';

  @override
  String get notificationsDeliveryDailyDigest => 'Récapitulatif quotidien';

  @override
  String get notificationsQuietHours => 'Heures calmes';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Notifications non urgentes suspendues $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Les notifications non urgentes sont livrées à tout moment.';

  @override
  String get toolCalls => 'Appels d’outils';

  @override
  String get markdownSupported => 'Markdown est pris en charge';

  @override
  String get markdownAttachImages => 'Cliquez pour ajouter des images';

  @override
  String failedToUpdateTitle(String error) {
    return 'Échec de la mise à jour du titre : $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Échec de la mise à jour de la description : $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Échec de la mise à jour des relecteurs : $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Échec de la mise à jour des assignés : $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Impossible de mettre à jour les étiquettes : $error';
  }

  @override
  String get discardChangesConfirm => 'Abandonner vos modifications ?';

  @override
  String get newPr => 'Nouvelle PR';

  @override
  String get openPullRequest => 'Ouvrir une pull request';

  @override
  String get composePrSubtitle =>
      'Depuis une branche que vous avez poussée — sans agents ni tickets';

  @override
  String get createAsDraft => 'Créer en brouillon';

  @override
  String get composePrPickBranches =>
      'Choisissez une branche de base et une branche à comparer pour prévisualiser les modifications.';

  @override
  String get composePrNothingToCompare =>
      'Il n\'y a aucune différence entre ces branches.';

  @override
  String get repository => 'Dépôt';

  @override
  String get baseBranchLabel => 'Base';

  @override
  String get compareBranchLabel => 'Comparer';

  @override
  String get selectBranch => 'Sélectionner une branche';

  @override
  String get navMeetings => 'Réunions';

  @override
  String get meetingsNoWorkspace =>
      'Sélectionnez un espace de travail pour voir les réunions.';

  @override
  String get meetingsEmpty => 'Aucune réunion pour l\'instant';

  @override
  String get meetingsEmptyHint =>
      'Enregistrez votre première réunion — l\'audio reste sur cet appareil et l\'agent la transforme en notes, décisions et actions à suivre.';

  @override
  String get meetingNotesHint =>
      'Prenez des notes rapides — l\'agent les développera après la réunion.';

  @override
  String get meetingSpeakerMe => 'Vous';

  @override
  String get meetingStatusRecording => 'Enregistrement';

  @override
  String get meetingStatusPaused => 'En pause';

  @override
  String get meetingStatusProcessing => 'Traitement';

  @override
  String get meetingStatusDone => 'Terminé';

  @override
  String get meetingStatusFailed => 'Échec';

  @override
  String get meetingsSubtitle =>
      'Capturé et transcrit sur cet appareil, puis résumé par un agent.';

  @override
  String get meetingsRecordMeeting => 'Enregistrer la réunion';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en cours de traitement',
      one: '1 en cours de traitement',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Ouvrir l\'enregistrement';

  @override
  String get meetingTemplateShort => 'Modèle';

  @override
  String get meetingsFilterAll => 'Toutes';

  @override
  String get meetingsFilterDone => 'Terminées';

  @override
  String get meetingsFilterProcessing => 'En cours';

  @override
  String get meetingsSearchHint => 'Filtrer par titre, personne, application…';

  @override
  String get meetingsBucketToday => 'Aujourd\'hui';

  @override
  String get meetingsBucketYesterday => 'Hier';

  @override
  String get meetingsBucketEarlierThisWeek => 'Plus tôt cette semaine';

  @override
  String get meetingsBucketLastWeek => 'La semaine dernière';

  @override
  String get meetingsBucketOlder => 'Plus ancien';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count décisions',
      one: '1 décision',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total tâches';
  }

  @override
  String get meetingsTranscribing => 'transcription et synthèse…';

  @override
  String get meetingsOpenAction => 'Ouvrir';

  @override
  String get meetingsStopProcessing => 'Arrêter';

  @override
  String get meetingsStillTranscribing =>
      'Transcription en cours — le résumé apparaîtra une fois terminé.';

  @override
  String get meetingsNoMatch => 'Aucune réunion ne correspond';

  @override
  String get meetingsNoMatchHint =>
      'Essayez un autre filtre ou terme de recherche.';

  @override
  String get meetingBackAllMeetings => 'Toutes les réunions';

  @override
  String get meetingReRunSummary => 'Relancer le résumé';

  @override
  String get meetingExport => 'Exporter';

  @override
  String get meetingAugmentingBanner =>
      'Enrichissement de vos notes à partir de la transcription — extraction des décisions et des tâches…';

  @override
  String get meetingTabNotes => 'Notes';

  @override
  String get meetingTabTranscript => 'Transcription';

  @override
  String get meetingTabActionItems => 'Tâches';

  @override
  String get meetingTabDecisions => 'Décisions';

  @override
  String get meetingNotesEnhancedToggle => 'Enrichies';

  @override
  String get meetingNotesYoursToggle => 'Vos notes';

  @override
  String get meetingEnhancedByAgent =>
      'Enrichi par l\'agent · à partir de la transcription';

  @override
  String get meetingEnhancedPending =>
      'L\'agent travaille encore sur ce résumé.';

  @override
  String get meetingNotesEmpty => 'Pas encore de notes enrichies.';

  @override
  String get meetingNotesSavedLocally => 'Enregistré localement';

  @override
  String get meetingNotesSaving => 'Enregistrement…';

  @override
  String get meetingViewFullTranscript => 'Voir la transcription complète';

  @override
  String get meetingTranscriptSearchHint => 'Rechercher dans la transcription…';

  @override
  String get meetingSpeakerEveryone => 'Tout le monde';

  @override
  String get meetingSpeakerOthers => 'Autres';

  @override
  String get meetingTranscriptEmpty => 'Pas encore de transcription.';

  @override
  String get meetingActionItemsEmpty => 'Aucune tâche extraite.';

  @override
  String get meetingActionItemFrom => 'de cette réunion';

  @override
  String get meetingCreateTicket => 'Créer un ticket';

  @override
  String meetingTicketCreated(String key) {
    return 'Ticket $key créé et envoyé.';
  }

  @override
  String get meetingTicketFailed => 'Impossible de créer le ticket.';

  @override
  String get meetingDecisionsEmpty => 'Aucune décision consignée.';

  @override
  String get meetingEditTitle => 'Modifier le titre';

  @override
  String get meetingTitleLabel => 'Titre';

  @override
  String get meetingAddActionItem => 'Ajouter une action';

  @override
  String get meetingEditActionItem => 'Modifier l\'action';

  @override
  String get meetingDeleteActionItem => 'Supprimer l\'action';

  @override
  String get meetingActionItemContentLabel => 'Action';

  @override
  String get meetingActionItemContentHint => 'Que faut-il faire ?';

  @override
  String get meetingActionItemOwnerLabel => 'Responsable';

  @override
  String get meetingActionItemOwnerHint => 'Qui s\'en charge ? (facultatif)';

  @override
  String get meetingAddDecision => 'Ajouter une décision';

  @override
  String get meetingEditDecision => 'Modifier la décision';

  @override
  String get meetingDeleteDecision => 'Supprimer la décision';

  @override
  String get meetingDecisionContentLabel => 'Décision';

  @override
  String get meetingDecisionContentHint => 'Qu\'a-t-on décidé ?';

  @override
  String get meetingReRunStarted =>
      'Relance de la synthèse sur la transcription…';

  @override
  String get meetingReRunNoTranscript =>
      'Aucune transcription à résumer pour l\'instant.';

  @override
  String get meetingNotesEmptyDescription =>
      'Générez-les à partir de la transcription ou rédigez les vôtres.';

  @override
  String get meetingNotesGenerate => 'Générer les notes';

  @override
  String get meetingNotesWriteOwn => 'Rédiger les vôtres';

  @override
  String get meetingNothingTranscribed => 'Rien n\'a été transcrit.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Il n\'y a aucune transcription à résumer, mais vous pouvez toujours prendre vos propres notes.';

  @override
  String get meetingOverviewSpeakers => 'Intervenants';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Le temps de parole de chaque intervenant s\'affiche dès qu\'une transcription existe.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count de plus';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name : $share du temps de parole, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Toutes les tâches sont terminées.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Tout afficher ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Notes copiées dans le presse-papiers au format Markdown.';

  @override
  String get meetingExportSaved => 'Réunion exportée.';

  @override
  String meetingExportFailed(String error) {
    return 'Échec de l\'export : $error';
  }

  @override
  String get meetingExportNothing => 'Rien à exporter pour l\'instant.';

  @override
  String get meetingPlaybackPlay => 'Lire';

  @override
  String get meetingPlaybackPause => 'Pause';

  @override
  String get meetingPlaybackUnavailable =>
      'La lecture audio est indisponible sur cet appareil.';

  @override
  String get meetingDetectedTitle => 'Réunion détectée';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Il semble que « $label » soit en cours. L\'enregistrer ?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Il semble qu\'une réunion soit en cours. L\'enregistrer ?';

  @override
  String get meetingDetectedDismiss => 'Ignorer';

  @override
  String get meetingAutoStopTitle =>
      'Cette réunion semble terminée. Arrêter l\'enregistrement ?';

  @override
  String get meetingAutoStopStop => 'Arrêter';

  @override
  String get meetingAutoStopKeep => 'Continuer l\'enregistrement';

  @override
  String get meetingAutoDetect => 'Détection automatique des réunions';

  @override
  String get meetingAutoDetectDescription =>
      'Surveille l\'agenda et les applis de visioconférence, et propose d\'enregistrer au début d\'une réunion.';

  @override
  String get meetingsRecordingCrumb => 'Enregistrement…';

  @override
  String get meetingRecordTitleHint => 'Titre de la réunion';

  @override
  String get meetingRecordTappingLabel => 'Captation :';

  @override
  String get meetingRecordMic => 'Micro';

  @override
  String get meetingRecordSystemAudio => 'Audio système';

  @override
  String get meetingRecordPause => 'Pause';

  @override
  String get meetingRecordResume => 'Reprendre';

  @override
  String get meetingRecordStop => 'Arrêter et résumer';

  @override
  String get meetingRecordYourNotes => 'Vos notes';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Écrivez pendant que vous écoutez. Quelques fragments suffisent — après l\'arrêt, l\'agent les développe à partir de la transcription.';

  @override
  String get meetingRecordLiveTranscript => 'Transcription en direct';

  @override
  String get meetingRecordDecoding => 'décodage sur l\'appareil';

  @override
  String get meetingRecordListening =>
      'Écoute… la parole apparaîtra ici dans une seconde ou deux, étiquetée Vous / Autres.';

  @override
  String get meetingRecordPausedHint =>
      'En pause — l\'audio est ignoré jusqu\'à la reprise.';

  @override
  String get meetingRecordNotActive => 'Aucun enregistrement actif.';

  @override
  String get meetingHudRecording => 'enregistrement';

  @override
  String get meetingHudPaused => 'en pause';

  @override
  String get meetingHudOpen => 'Ouvrir';

  @override
  String get meetingHudStop => 'Arrêter';

  @override
  String get meetingToolbarPopOut => 'Détacher';

  @override
  String get meetingToolbarHoldToStop =>
      'Maintenez pour arrêter l\'enregistrement';

  @override
  String get meetingToolbarSemanticLabel =>
      'Barre d\'enregistrement de réunion';

  @override
  String get orchestrate => 'Orchestrer';

  @override
  String get messageFailed => 'Échec du run';

  @override
  String get turnLimitReached =>
      'Limite de tours atteinte — répondez pour continuer';

  @override
  String get retried => 'Relancé';

  @override
  String replyingTo(String name) {
    return 'en réponse à $name';
  }

  @override
  String get transcriptThinking => 'Réflexion…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'A réfléchi pendant $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Modifications en cours…';

  @override
  String get transcriptStatusReadingFiles => 'Lecture des fichiers…';

  @override
  String get transcriptStatusSearching => 'Recherche dans le code…';

  @override
  String get transcriptStatusRunningCommands => 'Exécution de commandes…';

  @override
  String get transcriptStatusResponding => 'Réponse…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Exécution de $tool…';
  }

  @override
  String get transcriptInput => 'Entrée';

  @override
  String get transcriptOutput => 'Sortie';

  @override
  String get transcriptErrorLabel => 'Erreur';

  @override
  String get transcriptSandboxBlocked => 'Le bac à sable a bloqué une action';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Afficher toute la sortie (+$kb Ko)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Afficher les $count lignes';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Affichage des $count premières lignes';
  }

  @override
  String get transcriptGrepNoMatches => 'Aucune correspondance';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches correspondances',
      one: '1 correspondance',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files fichiers',
      one: '1 fichier',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Personne $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Renommer l\'\'intervenant';

  @override
  String get meetingRenameSpeakerTitle => 'Renommer l\'\'intervenant';

  @override
  String get meetingSpeakerNameLabel => 'Nom';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Parmi les invités de cette réunion';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Appliquer à tous les blocs de cet interlocuteur';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Désactivé, seule la ligne sélectionnée est renommée.';

  @override
  String get meetingLinkEvent => 'Associer à un événement';

  @override
  String get meetingChangeEvent => 'Changer d\'\'événement';

  @override
  String get meetingLinkEventTitle => 'Associer à un événement du calendrier';

  @override
  String get meetingLinkEventSearchHint => 'Rechercher des événements';

  @override
  String get meetingLinkEventEmpty =>
      'Aucun événement de calendrier à proximité';

  @override
  String get meetingUnlinkEvent => 'Supprimer l\'\'association';

  @override
  String get calendarLinkExistingMeeting => 'Associer à une réunion existante';

  @override
  String get calendarLinkMeetingTitle => 'Associer une réunion';

  @override
  String get calendarLinkMeetingSearchHint => 'Rechercher des réunions';

  @override
  String get calendarLinkMeetingEmpty => 'Aucune réunion à associer';

  @override
  String get meetingRenameSpeakerFailed =>
      'Impossible de renommer l\'intervenant';

  @override
  String get calendarLinkUpdateFailed =>
      'Impossible de mettre à jour le lien avec le calendrier';

  @override
  String get rename => 'Renommer';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get meetingSaveVoiceProfileTitle => 'Enregistrer le profil vocal ?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Reconnaître $name automatiquement lors des prochaines réunions en enregistrant son empreinte vocale.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Profil vocal enregistré pour $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Impossible d\'enregistrer le profil vocal';

  @override
  String get voiceProfilesSection => 'Profils vocaux';

  @override
  String get voiceProfilesDescription =>
      'Les voix enregistrées sont reconnues automatiquement lors des prochaines réunions.';

  @override
  String get voiceProfilesEmpty =>
      'Aucune voix enregistrée pour le moment. Nommez un intervenant dans une transcription de réunion, puis choisissez « Enregistrer le profil vocal ».';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count échantillons',
      one: '1 échantillon',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Renommer le profil vocal';

  @override
  String get deleteVoiceProfileTitle => 'Supprimer le profil vocal ?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Ne plus reconnaître $name ? Son empreinte vocale enregistrée sera supprimée. Les noms déjà appliqués dans les réunions passées sont conservés.';
  }

  @override
  String get connectedLabel => 'Connecté';

  @override
  String get ideTabGeneral => 'Général';

  @override
  String get ideTabExplorer => 'Explorateur';

  @override
  String get ideTabSourceControl => 'Contrôle de source';

  @override
  String get generalSectionTodos => 'Tâches';

  @override
  String get generalSectionGoals => 'Objectifs';

  @override
  String get goalRunStatusActive => 'Actif';

  @override
  String get goalRunStatusPaused => 'En pause';

  @override
  String get goalRunStatusCompleted => 'Terminé';

  @override
  String get goalRunStatusFailed => 'Échoué';

  @override
  String get goalRunStatusCancelled => 'Annulé';

  @override
  String get goalRunStatusBudgetExhausted => 'Budget épuisé';

  @override
  String get goalRunPause => 'Mettre l\'objectif en pause';

  @override
  String get goalRunResume => 'Reprendre l\'objectif';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Reprendre · plafond à $cap';
  }

  @override
  String get goalRunStop => 'Arrêter l\'objectif';

  @override
  String get generalSectionAgents => 'Agents';

  @override
  String get generalSectionTerminals => 'Terminaux';

  @override
  String get generalTodosEmpty => 'Aucune tâche';

  @override
  String agentsPanelStopChild(String title) {
    return 'Arrêter $title';
  }

  @override
  String get agentMessageKindQuestion => 'Question';

  @override
  String get agentMessageKindAnswer => 'Réponse';

  @override
  String get agentMessageKindProgress => 'Progression';

  @override
  String get agentMessageKindReport => 'Rapport';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Message de $from à $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Ouvrir $title';
  }

  @override
  String get generalTerminalsEmpty => 'Aucun terminal ouvert';

  @override
  String get generalSectionBrowsers => 'Navigateurs';

  @override
  String get generalSectionComputers => 'Ordinateurs';

  @override
  String get generalBrowsersEmpty => 'Aucun navigateur ouvert';

  @override
  String get generalComputersEmpty => 'Aucun ordinateur ouvert';

  @override
  String get generalSectionPhones => 'Téléphones';

  @override
  String get generalPhonesEmpty => 'Aucun téléphone ouvert';

  @override
  String get pauseAgent => 'Mettre l\'agent en pause';

  @override
  String get resumeAgent => 'Reprendre l\'agent';

  @override
  String get agentCannotPause =>
      'Cet agent ne peut pas être mis en pause — arrêtez-le à la place.';

  @override
  String get goalClear => 'Effacer l\'objectif';

  @override
  String get undoLabelGoalClear => 'effacer l\'objectif';

  @override
  String get todoStatusPending => 'Non commencé';

  @override
  String get todoStatusInProgress => 'En cours';

  @override
  String get todoStatusCompleted => 'Terminé';

  @override
  String get reorderTodo => 'Réorganiser la tâche';

  @override
  String get focusTerminal => 'Afficher le terminal';

  @override
  String get focusMachine => 'Afficher la machine';

  @override
  String get focusBrowser => 'Afficher le navigateur';

  @override
  String get todoEditorTitle => 'Modifier les tâches';

  @override
  String get todoEditorHint =>
      'Un élément par ligne. Utilisez - [ ] pour à faire, - [~] pour en cours, - [x] pour terminé.';

  @override
  String get todoNeedsText => 'Ajoutez du texte après la commande';

  @override
  String get todoNotFound => 'Aucune tâche correspondante';

  @override
  String get todoCleared => 'Liste des tâches vidée';

  @override
  String get todoNothingToCopy => 'Rien à copier';

  @override
  String todoAdded(String content) {
    return 'Ajouté « $content »';
  }

  @override
  String todoStarted(String content) {
    return 'Démarré « $content »';
  }

  @override
  String todoCompleted(String content) {
    return 'Terminé « $content »';
  }

  @override
  String todoRemoved(String content) {
    return 'Supprimé « $content »';
  }

  @override
  String todoCopied(int count) {
    return '$count éléments copiés';
  }

  @override
  String todoImported(int count) {
    return '$count éléments importés';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Commande de tâche inconnue « $name »';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Fermer l\'onglet';

  @override
  String get ideReopenClosedTab => 'Rouvrir l\'onglet fermé';

  @override
  String get ideSplitEditor => 'Diviser l\'éditeur';

  @override
  String get ideSplitRight => 'Diviser à droite';

  @override
  String get ideSplitDown => 'Diviser vers le bas';

  @override
  String get ideSplitLeft => 'Diviser à gauche';

  @override
  String get ideSplitUp => 'Diviser vers le haut';

  @override
  String get ideCloseGroup => 'Fermer le groupe';

  @override
  String get ideCloseOthers => 'Fermer les autres';

  @override
  String get ideCloseToRight => 'Fermer à droite';

  @override
  String get ideCloseSaved => 'Fermer les enregistrés';

  @override
  String get ideCloseAll => 'Tout fermer';

  @override
  String get ideSplit => 'Diviser';

  @override
  String get ideToggleSidebar => 'Afficher/Masquer la barre latérale';

  @override
  String get ideNewTab => 'Ouvrir l\'éditeur';

  @override
  String get ideNewTabMenu => 'Nouvel onglet';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Réviser le code ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Rétablir les modifications';

  @override
  String get ideRevertUntracked =>
      'Les fichiers non suivis ne peuvent pas être rétablis';

  @override
  String get ideRevertFailed =>
      'Impossible de rétablir les fichiers. L\'arbre de travail de la conversation est peut-être indisponible.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0 n\'ont pas pu être rétablis (non suivis).';
  }

  @override
  String get ideSearchMatchCase => 'Respecter la casse';

  @override
  String get ideSearchWholeWord => 'Mot entier';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Filtres de recherche';

  @override
  String get ideSearchFilesToInclude => 'Fichiers à inclure';

  @override
  String get ideSearchFilesToExclude => 'Fichiers à exclure';

  @override
  String get ideNoOpenTabs => 'Aucun onglet ouvert — utilisez + pour ouvrir';

  @override
  String get ideBrowserAddressHint => 'Saisissez une adresse ou recherchez';

  @override
  String get ideSimpleWebBrowser => 'Navigateur web simple';

  @override
  String get ideWebBrowser => 'Navigateur web';

  @override
  String get ideBrowserEnterUrl =>
      'Saisissez une URL dans la barre d\'adresse pour commencer à naviguer';

  @override
  String get ideCodeServer => 'Éditeur';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Enregistrer les modifications de $fileName ?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Vos modifications seront perdues si vous ne les enregistrez pas.';

  @override
  String get ideDontSave => 'Ne pas enregistrer';

  @override
  String get editorAutoSave => 'Enregistrement automatique';

  @override
  String get editorAutoSaveDescription =>
      'Enregistrer automatiquement les modifications dans l\'éditeur intégré.';

  @override
  String get editorAutoSaveOff => 'Désactivé';

  @override
  String get editorAutoSaveAfterDelay => 'Après un délai';

  @override
  String get editorAutoSaveOnFocusChange => 'Au changement de focus';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server n\'est pas disponible sur ce serveur';

  @override
  String get ideCodeServerUnavailableHint =>
      'Installez code-server (coder/code-server) sur l\'hôte du serveur, puis rouvrez l\'éditeur.';

  @override
  String get ideCodeServerInstalling => 'Préparation de l\'éditeur…';

  @override
  String get ideCodeServerOpenInBrowser =>
      'Ouvrir l\'éditeur dans le navigateur';

  @override
  String get ideCodeServerError => 'Impossible d\'ouvrir l\'éditeur';

  @override
  String get paneSuspendedCaption =>
      'Suspendu pour économiser les ressources — il se recharge lorsqu\'il est affiché';

  @override
  String get ideFolderLoadFailed => 'Impossible de charger ce dossier';

  @override
  String get ideFileSearchFailed => 'Impossible de rechercher des fichiers';

  @override
  String get ideSearchInFiles => 'Rechercher dans les fichiers';

  @override
  String get ideNoContentMatches => 'Aucune correspondance';

  @override
  String get ideSourceControlCreatePr => 'Créer une demande de tirage';

  @override
  String get ideSourceControlNoChanges => 'Aucune modification';

  @override
  String get noReposInConversation => 'Aucun dépôt dans cette conversation';

  @override
  String get ideSourceControlNoSpace =>
      'Ouvrez une conversation pour voir ses modifications';

  @override
  String get ideFileLoading => 'Chargement…';

  @override
  String get ideFileBinary => 'Fichier binaire';

  @override
  String get mcpApprovalMode => 'Approbation des outils';

  @override
  String get mcpApprovalModeDescription =>
      'Quelles actions des outils propres à Control Center, appelées via son point de terminaison MCP ou par ses agents, s’exécutent sans demander. Les lectures sont toujours autorisées ; les niveaux supérieurs demandent confirmation. Les serveurs utilisés dans une exécution suivent la politique d’action de cette exécution.';

  @override
  String get mcpApprovalAlwaysAsk => 'Toujours demander';

  @override
  String get mcpApprovalWrite => 'Approuver les écritures';

  @override
  String get mcpApprovalYolo => 'Tout approuver';

  @override
  String get mcpReconnect => 'Reconnecter';

  @override
  String get mcpStatusConnected => 'Connecté';

  @override
  String get mcpStatusConnecting => 'Connexion…';

  @override
  String get mcpStatusNeedsAuth => 'Autorisation requise';

  @override
  String get mcpStatusFailed => 'Échec';

  @override
  String get mcpStatusCircuitOpen => 'En pause';

  @override
  String get mcpStatusDisabled => 'Désactivé';

  @override
  String get providersAndModels => 'Fournisseurs et modèles';

  @override
  String get providersAndModelsDescription =>
      'Listez chaque fournisseur que l\'agent intégré peut utiliser — définissez une clé API ou connectez-vous via le navigateur, consultez les modèles et les tarifs de chaque fournisseur connecté, et contrôlez quels fournisseurs cet espace de travail peut utiliser.';

  @override
  String get syncNow => 'Synchroniser';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Synchronisation terminée — $applied appliqué(s), $failed échec(s)';
  }

  @override
  String syncNowFailed(String error) {
    return 'Échec de la synchronisation : $error';
  }

  @override
  String get denied => 'Refusé';

  @override
  String get allowed => 'Autorisé';

  @override
  String allowProviderSemantic(String provider) {
    return 'Autoriser $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Activé via $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output par 1M';
  }

  @override
  String contextTokens(String tokens) {
    return 'contexte $tokens';
  }

  @override
  String get subscriptionUsage => 'Utilisation de l\'abonnement';

  @override
  String get subscriptionUsageUnavailable => 'Indisponible';

  @override
  String get subscriptionUsageExhausted => 'Quota épuisé';

  @override
  String get subscriptionUsageSignInRequired => 'Reconnectez-vous';

  @override
  String get subscriptionUsageSignInExpired =>
      'Connexion expirée, renouvelée à la prochaine exécution';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent % utilisé';
  }

  @override
  String resetsIn(String duration) {
    return 'Réinitialisation dans $duration';
  }

  @override
  String get feedbackHelpful => 'C\'était utile';

  @override
  String get feedbackNotHelpful => 'Ce n\'était pas utile';

  @override
  String get modeAgent => 'Agent';

  @override
  String get modePlan => 'Plan';

  @override
  String get modeReview => 'Revue';

  @override
  String get modeOrchestrate => 'Orchestration';

  @override
  String get modeAgentDescription =>
      'Travaille sur la tâche elle-même : lit et modifie les fichiers, exécute des commandes.';

  @override
  String get modePlanDescription =>
      'Lit et propose un plan à approuver. Ne modifie rien tant que vous ne l\'avez pas approuvé.';

  @override
  String get modeReviewDescription =>
      'Examine le travail et signale les constats. Ne modifie rien.';

  @override
  String get modeOrchestrateDescription =>
      'Délègue le travail aux sous-conversations et les supervise. Elle ne peut ni modifier de fichiers ni exécuter de commandes elle-même.';

  @override
  String get editorTheme => 'Thème de l\'éditeur';

  @override
  String get editorThemeDescription =>
      'Importez un thème de couleurs VS Code pour que le diff et l\'éditeur intégrés correspondent à votre IDE.';

  @override
  String get editorThemePasteHint =>
      'Collez le contenu d\'un fichier de thème de couleurs VS Code';

  @override
  String get editorThemeImported => 'Thème importé';

  @override
  String get editorThemeInvalid =>
      'Cela ne ressemble pas à un thème VS Code valide';

  @override
  String get importTheme => 'Importer le thème';

  @override
  String get clearTheme => 'Effacer le thème';

  @override
  String get openInDiffViewer => 'Ouvrir dans la visionneuse de diff';

  @override
  String get shellCommand => 'Commande';

  @override
  String get shellOutput => 'Sortie';

  @override
  String get revertToHere => 'Revenir ici';

  @override
  String get revertConfirmBody =>
      'Masquer les messages après ce point et annuler les modifications de fichiers de l\'agent jusqu\'à ce tour ? Vous pourrez annuler cette action.';

  @override
  String get revert => 'Revenir';

  @override
  String get revertedToHere => 'Revenu à ce point';

  @override
  String get nothingToRevert => 'Rien à annuler';

  @override
  String get undoRevert => 'Annuler le retour';

  @override
  String get revertUndone => 'Retour annulé';

  @override
  String get systemBehavior => 'Comportement du système';

  @override
  String get keepAwakeTitle =>
      'Garder l\'ordinateur éveillé pendant l\'exécution des agents';

  @override
  String get keepAwakeOnSubtitle =>
      'L\'ordinateur ne se met pas en veille pendant qu\'un agent travaille';

  @override
  String get keepAwakeOffSubtitle =>
      'L\'ordinateur peut se mettre en veille même pendant qu\'un agent travaille';

  @override
  String get spaces => 'Espaces';

  @override
  String get spacesHomeDescription =>
      'Choisissez un espace dans la liste, ou démarrez-en un nouveau.';

  @override
  String get noSpacesYet => 'Aucun espace pour l\'instant';

  @override
  String get newSpace => 'Nouveau espace';

  @override
  String get spaceName => 'Nom du espace';

  @override
  String get spaceReposHint => 'Dépôts à inclure';

  @override
  String get newSpaceFolder => 'Nouveau dossier';

  @override
  String get folderName => 'Nom du dossier';

  @override
  String get spaceFolderNone => 'Aucun dossier';

  @override
  String get spaceFolderField => 'Dossier';

  @override
  String get renameSpaceFolder => 'Renommer le dossier';

  @override
  String get deleteSpaceFolder => 'Supprimer le dossier';

  @override
  String get moveSpaceToFolder => 'Déplacer vers un dossier';

  @override
  String get removeSpaceFromFolder => 'Retirer du dossier';

  @override
  String get spaceFolderActions => 'Actions du dossier';

  @override
  String get deleteFolderWithSpacesWarning =>
      'La suppression définitive des espaces efface leurs messages et leurs répertoires de travail pour tout le monde. Cette action est irréversible.';

  @override
  String get deleteSpacesInFolder =>
      'Supprimer définitivement les espaces de ce dossier';

  @override
  String get deleteFolderAndSpaces => 'Supprimer le dossier et les espaces';

  @override
  String get keepSpacesInFolder =>
      'Sinon, les espaces resteront hors de tout dossier.';

  @override
  String get noSpaceFoldersYet => 'Aucun dossier pour le moment';

  @override
  String get spaceFolderPin => 'Épingler le dossier';

  @override
  String get spaceFolderUnpin => 'Désépingler le dossier';

  @override
  String get spaceFolderCustomize => 'Personnaliser…';

  @override
  String get spaceFolderCustomizeTitle => 'Personnaliser le dossier';

  @override
  String get spaceFolderIconKindIcon => 'Icône';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogramme';

  @override
  String get spaceFolderEmojiHint => 'Saisissez ou collez un emoji';

  @override
  String get spaceFolderMonogramHint => 'Une à trois lettres';

  @override
  String get spaceFolderRemoveIcon => 'Retirer l\'icône';

  @override
  String get spaceFolderNoIconsMatch => 'Aucune icône correspondante';

  @override
  String get spaceFolderColor => 'Couleur';

  @override
  String get spaceFolderColorNeutral => 'Par défaut';

  @override
  String get spaceFolderColorRed => 'Rouge';

  @override
  String get spaceFolderColorOrange => 'Orange';

  @override
  String get spaceFolderColorAmber => 'Ambre';

  @override
  String get spaceFolderColorGreen => 'Vert';

  @override
  String get spaceFolderColorTeal => 'Sarcelle';

  @override
  String get spaceFolderColorBlue => 'Bleu';

  @override
  String get spaceFolderColorPurple => 'Violet';

  @override
  String get spaceFolderColorPink => 'Rose';

  @override
  String get spaceFolderPinnedTooltip => 'Épinglé';

  @override
  String get spaceFolderSharedTooltip => 'Partagé';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Partager « $name »';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Privé tant que vous ne le partagez pas. Les personnes avec qui vous le partagez peuvent ouvrir les espaces qu\'il contient, dans la limite de leur accès aux dépôts.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Tous les membres de cet espace de travail voient ce dossier';

  @override
  String get spaceFolderShareAddPerson => 'Ajouter une personne';

  @override
  String get spaceFolderShareRole => 'Rôle';

  @override
  String get sidebarMoveUp => 'Monter';

  @override
  String get sidebarMoveDown => 'Descendre';

  @override
  String get spaceSortTooltip => 'Trier les espaces';

  @override
  String get spaceSortSection => 'Trier par';

  @override
  String get spaceSortLastUserMessage => 'Dernier message d\'une personne';

  @override
  String get spaceSortCreatedAt => 'Date de création';

  @override
  String get spaceSortManual => 'Manuel';

  @override
  String get spaceFolderDenied => 'Vous ne pouvez pas modifier ce dossier.';

  @override
  String get spaceFolderLocked =>
      'Seule une personne qui peut modifier ce dossier, ou partager l\'espace, peut le retirer du dossier.';

  @override
  String get spaceFolderNeedsShare =>
      'Déplacer cet espace changerait qui peut le lire. Seule une personne pouvant partager l\'espace peut faire cela.';

  @override
  String get spaceFolderActionFailed =>
      'Impossible de mettre à jour le dossier.';

  @override
  String get ideSourceControl => 'Contrôle de code source';

  @override
  String get stagedChanges => 'Modifications indexées';

  @override
  String get changes => 'Modifications';

  @override
  String get stageFile => 'Indexer';

  @override
  String get unstageFile => 'Désindexer';

  @override
  String get stageAll => 'Tout indexer';

  @override
  String get unstageAll => 'Tout désindexer';

  @override
  String get stageChangesToCommit => 'Indexez des modifications à valider';

  @override
  String get syncToPrHead => 'Récupérer les derniers commits de la PR';

  @override
  String get syncedToPrHead => 'Synchronisé avec les derniers commits de la PR';

  @override
  String get syncPrHeadDirty =>
      'Validez ou abandonnez vos modifications avant de synchroniser';

  @override
  String get syncPrHeadFailed => 'Échec de la synchronisation avec la PR';

  @override
  String get spaceLabel => 'Espace';

  @override
  String get keybindingNewSpace => 'Nouveau espace';

  @override
  String get jumpToLatest => 'Aller au plus récent';

  @override
  String get streaming => 'En cours';

  @override
  String get newMessages => 'Nouveaux';

  @override
  String get copyLink => 'Copier le lien';

  @override
  String get linkCopied => 'Lien copié';

  @override
  String get agentResponding => 'Agent en cours';

  @override
  String get agentFinished => 'Agent terminé';

  @override
  String get providerSignOut => 'Se déconnecter';

  @override
  String get providerWaitingForDeviceCode =>
      'En attente de la confirmation du code dans votre navigateur…';

  @override
  String get providerDeviceCodeHint =>
      'Vérifiez que ce code correspond à celui affiché dans votre navigateur, puis approuvez.';

  @override
  String get providerPlanUsageLoading =>
      'Vérification de l\'utilisation du forfait…';

  @override
  String get providerPlanUsageUnavailable =>
      'Ce forfait n\'a pas communiqué d\'utilisation.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Supprimer la clé API $provider ?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'La clé enregistrée est supprimée et ne pourra plus être affichée. Les agents utilisant les modèles $provider cesseront de fonctionner jusqu’à ce que vous en colliez une nouvelle.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Supprimer $provider ?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'Le fournisseur et sa clé enregistrée sont supprimés. Les agents liés à ses modèles cesseront de fonctionner.';
  }

  @override
  String get providerApiKeyHint => 'Collez une clé API';

  @override
  String get providerApiKeyStoredHint =>
      'Collez une autre clé API pour l\'ajouter';

  @override
  String get providerAddAnotherAccount => 'Ajouter un autre compte';

  @override
  String get providerActiveBadge => 'Actif';

  @override
  String get providerSignInExpired => 'Connexion expirée';

  @override
  String get providerOauthAccountFallback => 'Compte OAuth';

  @override
  String get providerApiKeyFallback => 'Clé API';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Supprimer cet identifiant ?';

  @override
  String get providerSignOutAccountConfirmTitle =>
      'Se déconnecter de ce compte ?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Les agents utilisant $provider basculent sur ses autres clés et comptes. S\'il n\'en reste aucun, ils s\'arrêtent jusqu\'à ce que vous en ajoutiez un.';
  }

  @override
  String get providerBaseUrlHint => 'URL de base (facultatif)';

  @override
  String get addProvider => 'Ajouter un fournisseur';

  @override
  String get noCustomProviders =>
      'Aucun fournisseur personnalisé pour l\'instant.';

  @override
  String get providerNameLabel => 'Nom';

  @override
  String get apiTypeLabel => 'Type d\'API';

  @override
  String get providerBaseUrlLabel => 'URL de base';

  @override
  String get providerApiKeyOptionalHint => 'Clé API (facultative)';

  @override
  String get dialectOpenAiCompatible => 'Compatible OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Compatible Anthropic';

  @override
  String get removeProviderTooltip => 'Supprimer le fournisseur';

  @override
  String get providerLogInWithBrowser => 'Se connecter via le navigateur';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Se connecter à $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Échec de la connexion : $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'En attente de votre autorisation dans le navigateur…';

  @override
  String get providerPasteCodeHint =>
      'Ou collez le code depuis votre navigateur';

  @override
  String get providerCompleteLogin => 'Terminer';

  @override
  String get providerConnectedApiKey => 'Connecté via une clé API';

  @override
  String get providerConnectedOauth => 'Connecté';

  @override
  String providerConnectedAccount(String account) {
    return 'Connecté · $account';
  }

  @override
  String get providerLocalReady => 'Local · prêt';

  @override
  String get providerNotConnected => 'Non connecté';

  @override
  String get preparingWorkspace => 'Préparation de l espace de travail…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Exécution des tâches du worktree pour $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Clonage de $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Récupération de la pull request dans $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Configuration de l agent $agent…';
  }

  @override
  String get workspacePrepFailed => 'Échec de la préparation';

  @override
  String get workspacePrepStopped => 'Préparation arrêtée';

  @override
  String get stopWorkspacePrep => 'Arrêter la préparation';

  @override
  String get stopWorkspacePrepTooltip =>
      'Arrêter la préparation de cet espace de travail';

  @override
  String get stopWorkspacePrepConfirm =>
      'Arrêter la préparation de cet espace de travail ? Le clonage en cours est abandonné — vous pourrez le relancer ici.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count message(s) envoyé(s) une fois prêt';
  }

  @override
  String get membersNav => 'Membres';

  @override
  String get membersSettingsDescription =>
      'Personnes ayant accès à cet espace de travail : liste, invitations et journal d\'audit';

  @override
  String get memberRosterLabel => 'Liste des membres';

  @override
  String get memberRepoAccessAction => 'Accès aux dépôts';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Accès aux dépôts de $name';
  }

  @override
  String get roleOwner => 'Propriétaire';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Membre';

  @override
  String get roleViewer => 'Lecteur';

  @override
  String get roleGuest => 'Invité';

  @override
  String get removeMemberTitle => 'Retirer le membre';

  @override
  String removeMemberConfirm(String name) {
    return 'Retirer $name de cet espace de travail ? L\'accès est perdu immédiatement.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name est le seul propriétaire de $count documents. Choisissez qui les reprend.',
      one:
          '$name est le seul propriétaire d’un document. Choisissez qui le reprend.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Nouveau propriétaire';

  @override
  String get removeMemberCheckFailed =>
      'Impossible de vérifier les documents de ce membre.';

  @override
  String get transferOwnershipAction => 'Transférer la propriété';

  @override
  String get transferOwnershipTitle => 'Transférer la propriété';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Faire de $name le propriétaire de cet espace de travail ? Vous devenez administrateur. Seul un propriétaire peut supprimer l\'espace de travail ou changer le rôle d\'un autre administrateur.';
  }

  @override
  String get transferOwnershipCta => 'Transférer';

  @override
  String get auditTrailLabel => 'Journal d\'audit des autorisations';

  @override
  String get auditTrailDescription =>
      'Chaque autorisation et chaque refus, chaînés par hachage : une entrée modifiée ou supprimée est détectable.';

  @override
  String get auditVerifyChain => 'Vérifier la chaîne';

  @override
  String auditChainIntact(int count) {
    return 'Chaîne intacte — $count entrées vérifiées';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Chaîne rompue à l\'entrée $seq : $reason';
  }

  @override
  String get auditEmpty => 'Aucune décision enregistrée pour le moment.';

  @override
  String get auditDenied => 'Refusé';

  @override
  String get auditAllowed => 'Autorisé';

  @override
  String auditOnBehalfOf(String user) {
    return 'pour $user';
  }

  @override
  String get policyTemplatesLabel => 'Modèles de politique';

  @override
  String get policyTemplatesDescription =>
      'Appliquez une posture de départ ou transférez-la d\'un espace de travail à un autre.';

  @override
  String get policyTemplateStrict => 'Stricte';

  @override
  String get policyTemplateBalanced => 'Équilibrée';

  @override
  String get policyTemplatePermissive => 'Permissive';

  @override
  String get policyTemplateApply => 'Appliquer';

  @override
  String policyTemplateApplied(int count) {
    return '$count règles appliquées';
  }

  @override
  String get policyExport => 'Copier la politique';

  @override
  String get policyExported => 'Politique copiée dans le presse-papiers';

  @override
  String get policyImport => 'Coller la politique';

  @override
  String policyImported(int count) {
    return '$count règles importées';
  }

  @override
  String get approveAndRemember => 'Approuver pour 8 heures';

  @override
  String get approveAndRememberTooltip =>
      'Approuve cette action et cesse de demander pour des actions similaires dans cet espace pendant 8 heures. L\'autorisation expire d\'elle-même.';

  @override
  String get unknownUserLabel => 'Utilisateur inconnu';

  @override
  String get inviteMember => 'Inviter un membre';

  @override
  String get inviteRepoAccessHeader => 'Accès aux dépôts';

  @override
  String get inviteRepoAccessExplainer =>
      'Seuls les dépôts cochés sont partagés avec la personne invitée, au niveau choisi. Tout le reste reste masqué.';

  @override
  String get grantLevelRead => 'Lecture';

  @override
  String get grantLevelReview => 'Relecture';

  @override
  String get grantLevelWrite => 'Écriture';

  @override
  String get inviteExpiryLabel => 'Expire dans';

  @override
  String get expiryOneDay => '1 jour';

  @override
  String get expirySevenDays => '7 jours';

  @override
  String get expiryThirtyDays => '30 jours';

  @override
  String get createInviteAction => 'Créer l\'invitation';

  @override
  String get inviteOneTimeCodeLabel => 'Code à usage unique';

  @override
  String get inviteCodeShownOnce =>
      'Ce code n\'est affiché qu\'une seule fois — copiez-le maintenant.';

  @override
  String get inviteLinkLabel => 'Lien d\'invitation';

  @override
  String get inviteRedeemHint =>
      'Partagez le code avec la personne invitée ; elle l\'utilisera avec l\'URL de votre serveur.';

  @override
  String get inviteScanQr => 'Ou scannez pour utiliser l\'invitation';

  @override
  String get inviteLoopbackWarningTitle =>
      'L\'invitation pointe vers une adresse locale';

  @override
  String get inviteLoopbackWarningBody =>
      'Les collaborateurs sur d\'autres machines ne pourront pas atteindre ce serveur. Démarrez un tunnel (Paramètres → Intégrations → Partager ce serveur) ou connectez-vous à votre réseau pour que les utilisateurs distants puissent se connecter.';

  @override
  String get inviteStatusOpen => 'Ouverte';

  @override
  String get inviteStatusUsed => 'Utilisée';

  @override
  String get inviteStatusRevoked => 'Révoquée';

  @override
  String get inviteStatusExpired => 'Expirée';

  @override
  String inviteCreatedTime(String time) {
    return 'Créée $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'expire le $date';
  }

  @override
  String get noActivityYet => 'Aucune activité pour le moment';

  @override
  String get couldNotLoadMembers => 'Impossible de charger les membres';

  @override
  String get couldNotLoadInvites => 'Impossible de charger les invitations';

  @override
  String get couldNotLoadActivity => 'Impossible de charger l\'activité';

  @override
  String get yourDevices => 'Vos appareils';

  @override
  String get yourDevicesDescription =>
      'Clients associés à votre compte sur ce serveur.';

  @override
  String get noOwnDevices =>
      'Aucun appareil n\'est encore associé à votre compte';

  @override
  String get renameDeviceTitle => 'Renommer l\'appareil';

  @override
  String get revokeDeviceTitle => 'Révoquer l\'appareil';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Révoquer $label ? L\'appareil est déconnecté immédiatement et ne peut plus joindre ce serveur.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Associé $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Vu pour la dernière fois $time';
  }

  @override
  String get deviceNeverSeen => 'Jamais connecté';

  @override
  String get deviceAwaitingApproval => 'En attente d\'approbation';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Nom affiché';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get gitAuthorNameLabel => 'Nom d\'auteur git';

  @override
  String get gitAuthorEmailLabel => 'E-mail d\'auteur git';

  @override
  String get profileSaved => 'Profil enregistré';

  @override
  String get presenceOnline => 'En ligne';

  @override
  String get presenceIdle => 'Inactif';

  @override
  String get presenceTyping => 'Écrit…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Qui est en ligne';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Activer le mode ne pas déranger';

  @override
  String get dndTooltipOff => 'Désactiver le mode ne pas déranger';

  @override
  String get startPresenting => 'Commencer la présentation';

  @override
  String get stopPresenting => 'Arrêter la présentation';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name présente';
  }

  @override
  String get spotlightLeave => 'Quitter';

  @override
  String typingIndicator(String name) {
    return '$name est en train d\'écrire…';
  }

  @override
  String get ideTabNotes => 'Notes';

  @override
  String get ideSidebarAllViews => 'Toutes les vues';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Toutes les vues ($count masquées)';
  }

  @override
  String get ideSidebarPinView => 'Épingler à la barre latérale';

  @override
  String get ideSidebarUnpinView => 'Détacher de la barre latérale';

  @override
  String get notesEmptyHint =>
      'Ajoutez une note pour toute personne qui reprendra cette conversation…';

  @override
  String get notesEditTooltip => 'Modifier la note';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Mis à jour par $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name est en train de modifier';
  }

  @override
  String get notesSaveFailed => 'Impossible d\'enregistrer la note';

  @override
  String get reactionAddTooltip => 'Ajouter une réaction';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Réagir avec $emoji';
  }

  @override
  String get reactionThumbsUp => 'Pouce vers le haut';

  @override
  String get reactionThumbsDown => 'Pouce vers le bas';

  @override
  String get reactionLaugh => 'Rire';

  @override
  String get reactionHooray => 'Hourra';

  @override
  String get reactionConfused => 'Confus';

  @override
  String get reactionHeart => 'Cœur';

  @override
  String get reactionRocket => 'Fusée';

  @override
  String get reactionEyes => 'Yeux';

  @override
  String get commentReact => 'Réagir';

  @override
  String get commentResolveThread => 'Résoudre le fil';

  @override
  String get commentReopenThread => 'Rouvrir le fil';

  @override
  String get commentCopyLink => 'Copier le lien du commentaire';

  @override
  String get commentCopyMarkdown => 'Copier en Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Copier le fil en Markdown';

  @override
  String get commentCopyPrompt => 'Copier comme prompt';

  @override
  String get commentCopyThreadPrompt => 'Copier le fil comme prompt';

  @override
  String get commentSendToAgent => 'Envoyer à l\'agent';

  @override
  String get commentDelete => 'Supprimer le commentaire';

  @override
  String get commentEdit => 'Modifier le commentaire';

  @override
  String get commentActions => 'Actions du commentaire';

  @override
  String get commentDeleteTitle => 'Supprimer ce commentaire ?';

  @override
  String get commentDeleteBody => 'Il est retiré de la pull request.';

  @override
  String get commentSentToAgent => 'Envoyé à l\'agent';

  @override
  String get commentSendFailed =>
      'Impossible d\'envoyer ce commentaire à un agent';

  @override
  String get commentDeleteFailed => 'Impossible de supprimer ce commentaire';

  @override
  String get autonomyDialLabel => 'Autonomie';

  @override
  String get autonomyProposeOnly => 'Proposer uniquement';

  @override
  String get autonomyActWithApproval => 'Agir avec approbation';

  @override
  String get autonomyActFreely => 'Agir librement';

  @override
  String get autonomyDefaultOption => 'Par défaut';

  @override
  String get checkerLabel => 'Vérificateur';

  @override
  String get checkerNone => 'Aucun';

  @override
  String get checkerCaption =>
      'Le vérificateur relit les exécutions terminées des autres agents.';

  @override
  String get takeoverTooltip =>
      'Prendre le contrôle de l\'arborescence de travail';

  @override
  String get takeoverBannerSelf =>
      'Vous avez pris le contrôle de l\'arborescence de travail de cette conversation';

  @override
  String takeoverBannerOther(String name) {
    return '$name a pris le contrôle de l\'arborescence de travail de cette conversation';
  }

  @override
  String get handBackButton => 'Rendre la main';

  @override
  String get handBackDialogTitle =>
      'Rendre la main sur l\'arborescence de travail';

  @override
  String get handBackDialogNoteHint => 'Note facultative pour l\'agent…';

  @override
  String takeoverFailed(String message) {
    return 'Impossible de prendre le contrôle : $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Impossible de rendre la main : $message';
  }

  @override
  String get planReject => 'Rejeter';

  @override
  String get recentLabel => 'Récent';

  @override
  String get cheatSheetTitle => 'Raccourcis clavier';

  @override
  String get cheatSheetGlobal => 'Global';

  @override
  String get cheatSheetThisScreen => 'Cet écran';

  @override
  String get cheatSheetReservedInBrowser => 'Réservé au navigateur';

  @override
  String get keybindingCheatSheet => 'Raccourcis clavier';

  @override
  String get keybindingUndo => 'Annuler';

  @override
  String get keybindingRedo => 'Rétablir';

  @override
  String get undone => 'Annulé';

  @override
  String get redone => 'Rétabli';

  @override
  String get undoFailed => 'Impossible d\'annuler';

  @override
  String get undoLabelTicketEdit => 'modification de ticket';

  @override
  String get undoLabelMessageEdit => 'modification de message';

  @override
  String get undoLabelTodoStatus => 'statut de tâche';

  @override
  String get inboxTitle => 'Boîte de réception';

  @override
  String get inboxReview => 'Examiner';

  @override
  String get inboxOpen => 'Ouvrir';

  @override
  String get inboxAllCaughtUp => 'Vous êtes à jour';

  @override
  String get inboxGitHubDownTitle => 'GitHub est peut-être hors service';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub signale : $status. Des pull requests peuvent donc manquer dans cette liste au lieu d\'être réellement terminées.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Impossible de confirmer votre compte GitHub';

  @override
  String get inboxGitHubIdentityBody =>
      'La boîte de réception est triée selon votre identité GitHub. Tant qu\'elle n\'est pas chargée, la liste reste vide, même si des pull requests vous attendent.';

  @override
  String get inboxSeverityBlocking => 'Bloqué';

  @override
  String get inboxSeverityWaiting => 'En attente';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Échec de la synchronisation';

  @override
  String get inboxNeedsYourAttention => 'Requiert votre attention';

  @override
  String get inboxSectionNeedsYourReview => 'En attente de votre revue';

  @override
  String get inboxSectionReturnedToYou => 'Renvoyées vers vous';

  @override
  String get inboxSectionApproved => 'Approuvées';

  @override
  String get inboxSectionDrafts => 'Brouillons';

  @override
  String get inboxSectionWaitingForReviewers => 'En attente de relecteurs';

  @override
  String get inboxSectionMergingAndMerged =>
      'En cours de fusion et récemment fusionnées';

  @override
  String get inboxSectionWaitingForAuthor => 'En attente de l\'auteur';

  @override
  String get inboxColumnTitle => 'Titre';

  @override
  String get inboxColumnChanges => 'Modifications';

  @override
  String get inboxColumnUpdated => 'Mise à jour';

  @override
  String get inboxReviewApproved => 'Approuvée';

  @override
  String get inboxReviewChangesRequested => 'Modifications demandées';

  @override
  String get inboxHeroSubtitle =>
      'Chaque pull request qui vous concerne, triée par prochaine étape.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests attendent votre revue',
      one: '1 pull request attend votre revue',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vous sont revenues',
      one: '1 vous est revenue',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Cette modification n\'a pas été enregistrée et a été annulée';

  @override
  String get offlinePendingLabel => 'en attente';

  @override
  String get offlineSyncingLabel => 'synchronisation';

  @override
  String get copyLinkLabel => 'Copier le lien de cette page';

  @override
  String get agentsSectionLabel => 'Agents';

  @override
  String get fleetWorkersTitle => 'Exécuteurs';

  @override
  String get fleetWorkersSubtitle =>
      'Machines disponibles pour exécuter des travaux';

  @override
  String get fleetJobsTitle => 'Travaux';

  @override
  String get fleetJobsSubtitle => 'Travail réparti sur la flotte';

  @override
  String get fleetNoWorkers =>
      'Aucun exécuteur pour l\'instant — une deuxième machine exécutant `cc_worker --server <url>` rejoint la flotte.';

  @override
  String get fleetNoJobs => 'Aucun travail.';

  @override
  String get fleetError => 'Impossible de charger la flotte';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cœurs',
      one: '1 cœur',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Signal $time';
  }

  @override
  String get fleetNoHeartbeat => 'Aucun signal pour l\'instant';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Dernière erreur : $error';
  }

  @override
  String get fleetDrain => 'Drainer';

  @override
  String get fleetResume => 'Reprendre';

  @override
  String get fleetRevoke => 'Révoquer';

  @override
  String get fleetRemove => 'Supprimer';

  @override
  String get fleetRevokeTitle => 'Révoquer l\'exécuteur ?';

  @override
  String fleetRevokeBody(String name) {
    return 'Révoquer $name ? Sa session prend fin et les travaux actifs sont réattribués.';
  }

  @override
  String get fleetRemoveTitle => 'Supprimer l\'exécuteur ?';

  @override
  String fleetRemoveBody(String name) {
    return 'Supprimer $name de la flotte ? Cela supprime son enregistrement.';
  }

  @override
  String get fleetActionFailed => 'Échec de l\'action';

  @override
  String get fleetJobUnassigned => 'Non attribué';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max tentatives';
  }

  @override
  String get fleetPlacementReasons => 'Décisions de placement';

  @override
  String get fleetNoPlacements =>
      'Aucune décision de placement pour l\'instant.';

  @override
  String get fleetStatusOnline => 'En ligne';

  @override
  String get fleetStatusDraining => 'Drainage';

  @override
  String get fleetStatusOffline => 'Hors ligne';

  @override
  String get fleetStatusIncompatible => 'Incompatible';

  @override
  String get fleetStatusRevoked => 'Révoqué';

  @override
  String get fleetJobStatusQueued => 'En file d\'attente';

  @override
  String get fleetJobStatusRunning => 'En cours';

  @override
  String get fleetJobStatusSucceeded => 'Réussi';

  @override
  String get fleetJobStatusFailed => 'Échoué';

  @override
  String get fleetJobStatusCancelled => 'Annulé';

  @override
  String get evalsNoSuites => 'Aucune suite d\'évaluation pour l\'instant.';

  @override
  String get evalsError => 'Impossible de charger les évaluations';

  @override
  String get evalsStarterBadge => 'De base';

  @override
  String evalsDefaultBatch(int count) {
    return 'Lot par défaut de $count';
  }

  @override
  String get evalsRecentRuns => 'Exécutions récentes';

  @override
  String get evalsNoRuns => 'Aucune exécution pour l\'instant.';

  @override
  String get evalsPassRate => 'Taux de réussite';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'par $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Évaluation terminée — $rate réussis';
  }

  @override
  String get evalsRunFailed => 'Impossible d\'exécuter la suite';

  @override
  String get evalsRun => 'Exécuter';

  @override
  String get evalsStatusQueued => 'En file d\'attente';

  @override
  String get evalsStatusRunning => 'En cours';

  @override
  String get evalsStatusPassed => 'Réussi';

  @override
  String get evalsStatusFailed => 'Échoué';

  @override
  String get bannerCalendarReconnect => 'Reconnecter';

  @override
  String get bannerView => 'Afficher';

  @override
  String get soundscapeTitle => 'Ambiances sonores';

  @override
  String get soundscapePlay => 'Lire';

  @override
  String get soundscapePause => 'Pause';

  @override
  String get soundscapeMoodLabel => 'Ambiance';

  @override
  String get soundscapeMoodFocus => 'Concentration';

  @override
  String get soundscapeMoodRelax => 'Détente';

  @override
  String get soundscapeMoodSleep => 'Sommeil';

  @override
  String get soundscapeMoodRise => 'Essor';

  @override
  String get soundscapeVolumeLabel => 'Volume';

  @override
  String get soundscapeTuneLabel => 'Réglage';

  @override
  String get soundscapeTuneMellow => 'Doux';

  @override
  String get soundscapeTuneBright => 'Brillant';

  @override
  String get soundscapeTuneEnergetic => 'Énergique';

  @override
  String get soundscapeTuneSpacy => 'Planant';

  @override
  String get soundscapeTuneResetHint => 'Touchez deux fois pour réinitialiser';

  @override
  String get soundscapeSceneLabel => 'En cours de lecture';

  @override
  String get soundscapeSceneLoading => 'Réglage de l\'ambiance…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees °C';
  }

  @override
  String get soundscapeLocationLabel => 'Emplacement';

  @override
  String get soundscapeLocationDetecting => 'Détection de l\'emplacement…';

  @override
  String get soundscapeLocationAutoNote =>
      'L\'emplacement provient de cet appareil.';

  @override
  String get soundscapeRefreshWeather => 'Actualiser la météo';

  @override
  String get soundscapeAutoStartLabel => 'Démarrer avec le mode concentration';

  @override
  String get soundscapeAutoStartDescription =>
      'Lire une ambiance sonore automatiquement au démarrage d\'une session de concentration.';

  @override
  String get soundscapeReturnToApp => 'Revenir à l\'application';

  @override
  String get soundscapePopOut => 'Détacher le lecteur';

  @override
  String get discussion => 'Discussion';

  @override
  String get chat => 'Discussion';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get saved => 'Enregistré';

  @override
  String get saveFailed => 'Échec de l\'enregistrement';

  @override
  String get commitAndPush => 'Valider et pousser';

  @override
  String get commit => 'Valider';

  @override
  String get commitAmend => 'Valider (modifier)';

  @override
  String get commitAndSync => 'Valider et synchroniser';

  @override
  String get scmSyncChanges => 'Synchroniser les modifications';

  @override
  String get scmPublishBranch => 'Publier la branche';

  @override
  String get scmSyncFailed => 'Échec de la synchronisation';

  @override
  String get scmSyncDirty =>
      'Validez ou abandonnez les modifications avant de synchroniser';

  @override
  String get scmSynced => 'Synchronisé';

  @override
  String get scmPushRefused => 'Le push a été refusé';

  @override
  String get scmPulledPushRefused => 'Récupéré, mais le push a été refusé';

  @override
  String get scmPushRefusedHint =>
      'Le dépôt distant ou un hook a refusé la mise à jour';

  @override
  String get scmSelectBranch => 'Choisir une branche à extraire';

  @override
  String get scmCreateBranch => 'Créer une nouvelle branche…';

  @override
  String get scmCreateBranchFrom => 'Créer une nouvelle branche à partir de…';

  @override
  String get scmCheckoutDetached => 'Extraire en détaché…';

  @override
  String get scmBranchName => 'Nom de la branche';

  @override
  String get scmCreateBranchTitle => 'Créer une branche';

  @override
  String scmFromRef(String ref) {
    return 'À partir de ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Impossible de changer de branche';

  @override
  String get scmCheckoutDirty =>
      'Validez ou abandonnez les modifications avant de changer de branche';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Passage à ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Détaché à ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'HEAD détaché';

  @override
  String get scmNoBranches => 'Aucune branche correspondante';

  @override
  String get scmBranches => 'Branches';

  @override
  String get scmRemoteBranches => 'Branches distantes';

  @override
  String get scmTags => 'Étiquettes';

  @override
  String get scmPickStartPoint => 'Choisir un point de départ';

  @override
  String get scmSwitchBranch => 'Changer de branche';

  @override
  String get scmPullConflictTitle => 'La récupération provoquerait un conflit';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Récupérer $count commits sur ⁨$branch⁩ entrerait en conflit avec le travail de cette copie.';
  }

  @override
  String get scmAskAi => 'Demander à l\'IA';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Récupère ⁨$branch⁩ dans ⁨$repo⁩. Il a $count commits de retard sur son amont, et la récupération entre en conflit avec le travail local. Résous les conflits et termine la récupération.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Message ($shortcut pour valider sur « $branch »)';
  }

  @override
  String get committed => 'Validé';

  @override
  String get commitAmended => 'Validation modifiée';

  @override
  String get commitFailed => 'Échec de la validation';

  @override
  String get moreCommitActions => 'Plus d\'actions de validation';

  @override
  String get sourceControl => 'Contrôle de source';

  @override
  String get openInEditor => 'Ouvrir dans l\'éditeur';

  @override
  String get regexTesterTitle => 'Tester l\'expression régulière';

  @override
  String get regexTesterHint => 'Saisir un exemple';

  @override
  String get regexMatch => 'Correspondance';

  @override
  String get regexNoMatch => 'Aucune correspondance';

  @override
  String get regexInvalidPattern => 'Motif invalide';

  @override
  String get symbolLookupNone =>
      'Aucune définition dans l’index ou dans cette pull request';

  @override
  String get symbolLookupInDiff => 'Trouvé dans cette pull request';

  @override
  String get symbolLookupFromBase =>
      'Depuis le checkout de base — le worktree de cette PR n\'est pas encore indexé';

  @override
  String get symbolImplementations => 'Implémentations';

  @override
  String symbolCallersCount(int count) {
    return '$count appelants';
  }

  @override
  String get commitMessageHint => 'Message de validation';

  @override
  String get pushedToPr => 'Poussé vers la PR';

  @override
  String get pushFailed => 'Échec du push';

  @override
  String get reviewFindings => 'Constats';

  @override
  String get treeLabel => 'Arborescence';

  @override
  String get diffViewSettings => 'Paramètres d\'affichage du diff';

  @override
  String get splitViewLabel => 'Scindé';

  @override
  String get unifiedViewLabel => 'Unifié';

  @override
  String get wrapLines => 'Retour à la ligne';

  @override
  String get shiftClickSelectRange => 'Maj+clic pour sélectionner une plage';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Petite PR — $files, ~$minutes min de relecture';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'PR moyenne — $files, prévoyez ~$minutes min de relecture';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Grosse PR — $files, envisagez de la découper avant la relecture';
  }

  @override
  String get searchInFiles => 'Rechercher dans les fichiers';

  @override
  String get showFileList => 'Afficher la liste des fichiers';

  @override
  String get searchInFilesHintField => 'Rechercher dans les fichiers…';

  @override
  String get searchInFilesHint =>
      'Rechercher dans les fichiers de la pull request';

  @override
  String get searchInWholeRepo => 'Rechercher dans tout le dépôt';

  @override
  String get searchInThisPullRequest => 'Rechercher dans cette pull request';

  @override
  String get searchNoResults => 'Aucun résultat';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '1 résultat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files fichiers',
      one: '1 fichier',
    );
    return '$_temp0 dans $_temp1';
  }

  @override
  String get discardChangesTitle => 'Annuler les modifications ?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return 'Rétablir $_temp0 à HEAD ? Cette action est irréversible.';
  }

  @override
  String get discardAll => 'Tout annuler';

  @override
  String get discardFailed => 'Échec de l\'annulation des modifications';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers annulés',
      one: '1 fichier annulé',
    );
    return '$_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted fichiers annulés',
      one: '1 fichier annulé',
    );
    return '$_temp0 ; $skipped ignoré(s) (non suivi(s))';
  }

  @override
  String get prWorktreeUnavailable => 'Espace de travail non prêt';

  @override
  String get prWorktreeUnavailableHint =>
      'La préparation des fichiers de la pull request a échoué. Rouvrez la pull request pour réessayer.';

  @override
  String get timestampRelativeLabel => 'Relatif';

  @override
  String get timestampRawLabel => 'Horodatage';

  @override
  String get previewDeployment => 'Déploiement de prévisualisation';

  @override
  String previewDeploymentTab(String site) {
    return 'Aperçu : $site';
  }

  @override
  String get askForReview => 'Demander une revue…';

  @override
  String get closePrsConfirmTitle => 'Fermer les pull requests ?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fermer $count pull requests ?',
      one: 'Fermer 1 pull request ?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests fermées',
      one: '1 pull request fermée',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests assignées',
      one: '1 pull request assignée',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Revue demandée sur $count pull requests',
      one: 'Revue demandée sur 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actions ont échoué',
      one: '1 action a échoué',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagramme';

  @override
  String get diagramViewSource => 'Afficher la source';

  @override
  String get diagramHideSource => 'Masquer la source';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Aperçu du diagramme indisponible ($reason)';
  }

  @override
  String get planUnavailable => 'Plan indisponible';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '1 étape',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Approuver et lancer';

  @override
  String get planStatusProposed => 'Plan';

  @override
  String get planStatusApproved => 'Plan approuvé';

  @override
  String get planStatusRejected => 'Plan rejeté';

  @override
  String get planStatusSuperseded => 'Plan remplacé';

  @override
  String planRevisionLabel(int revision) {
    return 'Révision $revision';
  }

  @override
  String get planOpen => 'Ouvrir le plan';

  @override
  String get planTabTitle => 'Plan';

  @override
  String get planRefineTitle => 'Affiner le plan';

  @override
  String get planRefineHint => 'Que faut-il modifier ?';

  @override
  String get planRejectTitle => 'Rejeter le plan';

  @override
  String get planRejectReasonHint => 'Pourquoi ? (facultatif)';

  @override
  String get planStepsHeading => 'Étapes';

  @override
  String get planClarificationsHeading => 'Précisions';

  @override
  String planDependsOn(String steps) {
    return 'Dépend de $steps';
  }

  @override
  String get modeDegraded => 'Dégradé';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'Le mode $mode sur $adapter repose uniquement sur le bac à sable ; les outils de fichiers de l\'agent ne sont pas interceptés.';
  }

  @override
  String get artifactUnavailable => 'Artéfact indisponible';

  @override
  String artifactRevisionLabel(int count) {
    return '$count révisions';
  }

  @override
  String get artifactShowMore => 'Afficher plus';

  @override
  String get artifactShowLess => 'Afficher moins';

  @override
  String get artifactCopy => 'Copier';

  @override
  String get artifactCopied => 'Artéfact copié';

  @override
  String get artifactsTabLabel => 'Artéfacts';

  @override
  String get ideTabMemory => 'Mémoire';

  @override
  String get spaceMemoryEmptyTitle => 'Cet espace n’a pas encore de mémoire';

  @override
  String get spaceMemoryEmptyBody =>
      'Chaque exécution de cet espace lit sa mémoire avant de démarrer. Notez les décisions, les conventions et l’emplacement des choses, et joignez les tickets et documents qui comptent.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Chaque exécution de cet espace lit sa mémoire avant de démarrer. Personne ne l’a encore rédigée.';

  @override
  String get spaceMemoryWrite => 'Rédiger la mémoire';

  @override
  String get spaceMemoryEdit => 'Modifier';

  @override
  String get spaceMemoryEditorHint =>
      'Décisions, conventions, emplacement des choses, questions ouvertes…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Mise à jour par $name $time';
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
      other: '$countString sur $limitString caractères',
      one: '$countString sur 1 caractère',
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
          '$overString caractères de trop par rapport à la limite. Gardez la mémoire courte et joignez un document pour les contenus plus longs.',
      one:
          '1 caractère de trop par rapport à la limite. Gardez la mémoire courte et joignez un document pour les contenus plus longs.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Vous pouvez lire cette mémoire, mais non la modifier.';

  @override
  String get spaceMemoryConflictTitle =>
      'La mémoire a changé pendant votre modification';

  @override
  String get spaceMemoryConflictBody =>
      'Comparez la version enregistrée avec votre brouillon, puis chargez la version enregistrée ou enregistrez votre brouillon par-dessus.';

  @override
  String get spaceMemoryConflictLatest => 'Version enregistrée';

  @override
  String get spaceMemoryConflictDraft => 'Votre brouillon';

  @override
  String get spaceMemoryConflictReload => 'Charger la version enregistrée';

  @override
  String get spaceMemoryConflictOverwrite =>
      'Enregistrer mon brouillon par-dessus';

  @override
  String get spaceMemoryAttachmentsTitle => 'Joints';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString sur $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Joignez les tickets et documents que chaque exécution de cet espace doit connaître.';

  @override
  String get spaceMemoryAttach => 'Joindre';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'La mémoire contient au plus $limitString pièces jointes. Retirez-en une pour en joindre une autre.',
      one:
          'La mémoire contient au plus 1 pièce jointe. Retirez-la pour en joindre une autre.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Illisible pour vous';

  @override
  String get spaceMemoryAttachmentMissing => 'Supprimé ou dans la corbeille';

  @override
  String get spaceMemoryKindTicket => 'Ticket';

  @override
  String get spaceMemoryKindDocument => 'Document';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Joindre à la mémoire de l’espace';

  @override
  String get spaceMemoryPickerSearch => 'Rechercher des tickets et documents';

  @override
  String get spaceMemoryPickerTickets => 'Tickets';

  @override
  String get spaceMemoryPickerDocuments => 'Documents';

  @override
  String get spaceMemoryPickerNoMatches => 'Aucun résultat';

  @override
  String get spaceMemoryPickerAttached => 'Joint';

  @override
  String get spaceMemoryRefusalConflict =>
      'La mémoire a changé depuis son ouverture. Chargez la version enregistrée, puis réessayez.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'La mémoire est trop longue. Gardez-la courte et joignez un document pour les contenus plus longs.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'La mémoire contient déjà le nombre maximal de pièces jointes. Retirez-en une d’abord.';

  @override
  String get artifactsEmptyTitle => 'Aucun artéfact';

  @override
  String get artifactsEmptyBody =>
      'Lorsqu\'un agent publie un tableau, un graphique ou un diagramme ici, il apparaît dans cette liste.';

  @override
  String get artifactRevisionPickerLabel => 'Révision';

  @override
  String get artifactRestoreRevision => 'Restaurer cette révision';

  @override
  String get artifactOpenInTab => 'Ouvrir dans un onglet';

  @override
  String get artifactTitleFallback => 'Artéfact';

  @override
  String get providerGenerationLabel => 'Valeurs de génération par défaut';

  @override
  String get providerGenerationHint =>
      'Laissez un champ vide pour utiliser la valeur par défaut du point de terminaison. Chaque modèle publie ses propres limites de sortie et recettes d\'échantillonnage ; d\'autres valeurs peuvent le dégrader.';

  @override
  String get providerMaxTokensLabel => 'Jetons de sortie max';

  @override
  String get addModel => 'Ajouter un modèle';

  @override
  String get modelListTitle => 'Liste des modèles';

  @override
  String get railProvidersGroup => 'Fournisseurs';

  @override
  String get railCustomProvidersGroup => 'Fournisseurs personnalisés';

  @override
  String get editModelSettings => 'Modifier le modèle';

  @override
  String get modelIdLabel => 'ID du modèle';

  @override
  String get modelIdImmutableHint =>
      'L\'identifiant servi par le point de terminaison ; figé une fois listé.';

  @override
  String get contextWindowLabel => 'Fenêtre de contexte';

  @override
  String get inputTypesLabel => 'Types d\'entrée';

  @override
  String get outputTypesLabel => 'Types de sortie';

  @override
  String get modalityText => 'Texte';

  @override
  String get modalityImage => 'Image';

  @override
  String get modalityAudio => 'Audio';

  @override
  String get modalityVideo => 'Vidéo';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Rétablir la détection automatique';

  @override
  String get modelOverrideEdited => 'Modifié';

  @override
  String get manualModelBadge => 'Ajouté à la main';

  @override
  String get modelIdRequired => 'Saisissez un identifiant de modèle.';

  @override
  String get modelTokensInvalid =>
      'Saisissez un nombre entier positif de jetons.';

  @override
  String get removeModelAction => 'Supprimer le modèle';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Supprimer $model ?';
  }

  @override
  String get removeModelConfirmBody =>
      'Le modèle quitte la liste et les agents qui y sont épinglés cessent de fonctionner. Le fournisseur n\'est pas affecté.';

  @override
  String get addModelProviderTitle => 'Ajouter un fournisseur de modèles';

  @override
  String get addModelProviderDescription =>
      'Configurez un point de terminaison d\'API personnalisé et ses modèles.';

  @override
  String get modelListEmptyHint =>
      'Aucun modèle configuré. Ajoutez un modèle pour l\'utiliser dans le chat.';

  @override
  String get addProviderModelsHint =>
      'Les modèles sont récupérés en direct dès que le point de terminaison répond. N\'en ajoutez un à la main que s\'il ne peut pas lister les siens.';

  @override
  String get providerTemperatureLabel => 'Température';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Valeurs de génération enregistrées';

  @override
  String get providerGenerationInvalid =>
      'Vérifiez les valeurs : les jetons de sortie max et le top-k doivent être positifs, la température 0–2, le top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Personnalisé';

  @override
  String get branchNotPushed => 'non poussée';

  @override
  String branchNotOnRemote(String branch) {
    return '« $branch » n’existe que dans cette conversation';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub n’a jamais vu cette branche, une pull request ne peut donc pas encore l’utiliser. La publication pousse les commits déjà présents dans le worktree — les modifications non validées ne sont pas touchées.';

  @override
  String get publishBranch => 'Publier la branche';

  @override
  String branchPublished(String branch) {
    return '« $branch » publiée sur origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Branche publiée. $count modification(s) non validée(s) n’ont pas été incluses.';
  }

  @override
  String get composePrLoadingBranches =>
      'Chargement des branches depuis GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Impossible de charger les branches depuis GitHub. Saisissez un nom de branche ou vérifiez la connexion GitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'Depuis la branche de cette conversation — publiez-la d’abord si GitHub ne la connaît pas';

  @override
  String get obsTabInsights => 'Aperçu';

  @override
  String get obsTabLive => 'En direct';

  @override
  String get obsTabQuality => 'Qualité';

  @override
  String get obsTabUsage => 'Utilisation';

  @override
  String get obsUsageTotalTokens => 'Jetons au total';

  @override
  String get obsUsagePeakTokens => 'Pic de jetons';

  @override
  String get obsUsageLongestSession => 'Session la plus longue';

  @override
  String get obsUsageCurrentStreak => 'Série en cours';

  @override
  String get obsUsageLongestStreak => 'Plus longue série';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
      zero: '0 jour',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Activité des jetons';

  @override
  String get obsUsageActivityModeLabel => 'Mode d’activité des jetons';

  @override
  String get obsUsageModeDaily => 'Quotidien';

  @override
  String get obsUsageModeWeekly => 'Hebdomadaire';

  @override
  String get obsUsageModeCumulative => 'Cumulé';

  @override
  String get obsUsageTimeRange => 'Période';

  @override
  String get obsUsageTrendTitle => 'Tendance quotidienne des jetons';

  @override
  String get obsUsageModelUsage => 'Utilisation par modèle';

  @override
  String get obsUsageTokensLabel => 'jetons';

  @override
  String get obsUsageNoActivity => 'Aucune utilisation de jetons enregistrée';

  @override
  String get obsUsageOtherModels => 'Autres';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens jetons';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'Activité des jetons du $start au $end. $activeDays jours actifs. Journée la plus chargée : $peak jetons.';
  }

  @override
  String get obsScreenSubtitle =>
      'Contrôle des agents en direct, attribution des coûts, quotas et signaux de qualité';

  @override
  String get obsRangeLast24h => 'Dernières 24 heures';

  @override
  String get obsRangeLast7d => '7 derniers jours';

  @override
  String get obsRangeLast30d => '30 derniers jours';

  @override
  String get obsRangeAll => 'Tout';

  @override
  String get obsAddFilter => 'Ajouter un filtre';

  @override
  String get obsFilterModel => 'Modèle';

  @override
  String get obsFilterStatus => 'Statut';

  @override
  String get obsFilterRole => 'Rôle';

  @override
  String get obsKpiTotalRuns => 'Exécutions totales';

  @override
  String get obsKpiTotalCost => 'Coût total';

  @override
  String get obsKpiErrorRate => 'Taux d\'erreur';

  @override
  String get obsKpiCacheRate => 'Taux de cache';

  @override
  String get obsKpiTokensPerSec => 'Jetons / s';

  @override
  String get obsKpiAvgLatency => 'Latence moy.';

  @override
  String get obsKpiTtft => 'Délai avant premier jeton';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta vs période précédente';
  }

  @override
  String get obsChartActivity => 'Activité';

  @override
  String get obsChartCost => 'Coût au fil du temps';

  @override
  String get obsLegendRuns => 'Exécutions';

  @override
  String get obsLegendErrors => 'Erreurs';

  @override
  String get obsAgentsTitle => 'Agents';

  @override
  String get obsShowFewerConversations => 'Afficher moins';

  @override
  String get obsConversationsTitle => 'Conversations';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher les $count conversations',
      one: 'Afficher 1 conversation',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Conversation';

  @override
  String get obsFilterConversation => 'Conversation';

  @override
  String get obsRunsTitle => 'Exécutions';

  @override
  String get obsNoRunsInRange => 'Aucune exécution sur cette période';

  @override
  String get obsColTime => 'Heure';

  @override
  String get obsColAgent => 'Agent';

  @override
  String get obsColStatus => 'Statut';

  @override
  String get obsColModel => 'Modèle';

  @override
  String get obsColDuration => 'Durée';

  @override
  String get obsColTokens => 'Jetons';

  @override
  String get obsColCost => 'Coût';

  @override
  String get obsColErrors => 'Erreurs';

  @override
  String get obsColRuns => 'Exécutions';

  @override
  String get obsColAvgLatency => 'Latence moy.';

  @override
  String get obsColLastActive => 'Dernière activité';

  @override
  String get obsStatusPending => 'En attente';

  @override
  String get obsStatusRunning => 'En cours';

  @override
  String get obsStatusCompleted => 'Terminé';

  @override
  String get obsStatusError => 'Erreur';

  @override
  String get obsRosterEmpty => 'Aucun agent pour le moment';

  @override
  String get obsRosterEmptyDescription =>
      'Lancez un agent et il apparaîtra ici en direct — statut, outil en cours, jetons, coût.';

  @override
  String get obsKillAgent => 'Arrêter l\'agent';

  @override
  String get obsRosterTokensLabel => 'jetons';

  @override
  String get obsCostByRoleTitle => 'Coût par rôle';

  @override
  String get obsCostByRoleSubtitle =>
      'Répartition des dépenses de cet espace par rôle d\'agent';

  @override
  String get obsRoleMain => 'Principal';

  @override
  String get obsRoleSubagents => 'Sous-agents';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Principales : $main · sous-agents : $sub';
  }

  @override
  String get obsTotal => 'Total';

  @override
  String get obsTokenModelTitle => 'Modèle de jetons (5 axes)';

  @override
  String get obsTokenModelSubtitle =>
      'Tous les jetons dépensés par cet espace, par axe';

  @override
  String get obsAxisInput => 'Entrée';

  @override
  String get obsAxisOutput => 'Sortie';

  @override
  String get obsAxisReasoning => 'Raisonnement';

  @override
  String get obsAxisCacheRead => 'Lecture cache';

  @override
  String get obsAxisCacheWrite => 'Écriture cache';

  @override
  String get obsTotalTokens => 'Jetons totaux';

  @override
  String get obsCacheDiscountNote =>
      'Les jetons lus en cache sont facturés au tarif réduit : ils coûtent bien moins cher que le même volume de nouvelle entrée.';

  @override
  String get obsByModelTitle => 'Par modèle';

  @override
  String get obsByModelSubtitle =>
      'Utilisation des jetons et des coûts par modèle';

  @override
  String get obsNoModelUsage =>
      'Aucune utilisation de modèle enregistrée pour le moment.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exécutions',
      one: '1 exécution',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Par exécution';

  @override
  String get obsPerRunSubtitle => 'Coût en jetons typique d\'une exécution';

  @override
  String get obsMedianRunTokens => 'Jetons médians par exécution';

  @override
  String get obsMedianRunTokensSub => 'Médiane sur toutes les exécutions';

  @override
  String get obsRunsInWorkspace => 'Dans cet espace';

  @override
  String get obsCostShare => 'Part du coût';

  @override
  String get obsQuotaConfiguredLimits => 'Limites configurées';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Utilisation par rapport aux plafonds définis, pire statut en premier.';

  @override
  String get obsQuotaAddLimit => 'Ajouter une limite';

  @override
  String get obsQuotaNoLimits =>
      'Aucune limite de quota configurée — ajoutez-en une pour suivre l\'utilisation par rapport à un plafond.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Supprimer la limite $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Réinitialisation dans $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Fenêtres d\'utilisation';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Utilisation observée pour tous les fournisseurs, sans plafond appliqué.';

  @override
  String get obsQuotaNoUsage =>
      'Aucune utilisation enregistrée pour le moment.';

  @override
  String get obsQuotaTokensUsed => 'Jetons utilisés';

  @override
  String get obsQuotaRequests => 'Requêtes';

  @override
  String get obsQuotaUnitTokens => 'jetons';

  @override
  String get obsQuotaUnitRequests => 'requêtes';

  @override
  String get obsQuotaUnitCost => 'coût';

  @override
  String get obsQuotaAddLimitTitle => 'Ajouter une limite de quota';

  @override
  String get obsQuotaProviderLabel => 'Fournisseur';

  @override
  String get obsQuotaWindowLabel => 'Fenêtre';

  @override
  String get obsQuotaUnitLabel => 'Unité';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Limite ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'En cents américains (500 = 5,00 \$).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Avertissement';

  @override
  String get obsQuotaStatusExhausted => 'Épuisé';

  @override
  String get obsQuotaStatusUnknown => 'Inconnu';

  @override
  String get obsGoalNoActiveTitle => 'Aucun objectif actif';

  @override
  String get obsGoalNoActiveBody =>
      'Définissez un objectif pour donner aux agents un but et un budget de jetons optionnel. À mesure que les exécutions aboutissent, le budget se remplit et les agents sont invités à conclure quand il est presque épuisé.';

  @override
  String get obsGoalSetGoal => 'Définir un objectif';

  @override
  String get obsGoalTokenBudget => 'Budget de jetons';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens restants';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (aucun budget défini)';
  }

  @override
  String get obsGoalTokensUsed => 'Jetons utilisés';

  @override
  String get obsGoalElapsed => 'Temps écoulé';

  @override
  String get obsGoalWrapUp => 'Conclure';

  @override
  String get obsGoalClear => 'Effacer l\'objectif';

  @override
  String get obsGoalFallbackTitle => 'Objectif';

  @override
  String get obsGoalSubtitle => 'Budget du mode objectif';

  @override
  String get obsGoalStatusActive => 'Actif';

  @override
  String get obsGoalStatusPaused => 'En pause';

  @override
  String get obsGoalStatusBudgetLimited => 'Budget limité';

  @override
  String get obsGoalStatusComplete => 'Terminé';

  @override
  String get obsGoalStatusDropped => 'Abandonné';

  @override
  String get obsGoalObjectiveLabel => 'Objectif';

  @override
  String get obsGoalBudgetLabel => 'Budget de jetons (optionnel)';

  @override
  String get obsGoalSetAction => 'Définir l\'objectif';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Réussite %';

  @override
  String get obsBenchmarkPassed => 'Réussis';

  @override
  String get obsBenchmarkFailed => 'Échoués';

  @override
  String get obsBenchmarkErrors => 'Erreurs';

  @override
  String get obsBenchmarkSpend => 'Dépense';

  @override
  String get obsBenchmarkCostPerTask => 'Coût / tâche';

  @override
  String get obsBenchmarkTrials => 'Essais';

  @override
  String get obsBenchmarkNoTrials => 'Aucune exécution à noter pour le moment.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count de plus',
      one: 'et 1 de plus',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Réussi';

  @override
  String get obsBenchmarkTrialFail => 'Échoué';

  @override
  String get obsBenchmarkTrialError => 'Erreur';

  @override
  String get obsBenchmarkTrialRunning => 'En cours';

  @override
  String get obsBenchmarkReward => 'Récompense';

  @override
  String get obsBenchmarkReport => 'Rapport';

  @override
  String get obsBenchmarkCopyMarkdown => 'Copier le markdown';

  @override
  String get obsBenchmarkCopied => 'Rapport copié dans le presse-papiers';

  @override
  String get obsBehaviorCaption =>
      'Ce sont des signaux de frustration extraits de vos propres messages — une lecture de la santé des conversations, pas une note pour les agents. Calculé localement ; rien ne quitte cet appareil.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Messages analysés';

  @override
  String get obsBehaviorTotalSignals => 'Signaux totaux';

  @override
  String get obsBehaviorYelling => 'Cris';

  @override
  String get obsBehaviorProfanity => 'Grossièretés';

  @override
  String get obsBehaviorAnguish => 'Détresse';

  @override
  String get obsBehaviorNegation => 'Négation';

  @override
  String get obsBehaviorRepetition => 'Répétition';

  @override
  String get obsBehaviorBlame => 'Reproche';

  @override
  String get obsBehaviorConversationsTitle =>
      'Conversations les plus frustrées';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Classées par densité de signaux dans vos messages.';

  @override
  String get obsBehaviorNoSignals =>
      'Aucun signal de frustration détecté — tout roule.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count messages analysés';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count signaux';
  }

  @override
  String get obsAgentStatusIdle => 'Inactif';

  @override
  String get obsAgentKindSub => 'Sous-agent';

  @override
  String get noChecksOnCommit => 'Aucun check n\'a été exécuté sur ce commit.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exécution — $count jobs',
      one: 'Exécution — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les checks ont réussi — $count jobs',
      one: 'Tous les checks ont réussi — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Terminé — $count jobs',
      one: 'Terminé — 1 job',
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
    return '$failed sur $_temp0 en échec';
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
    return 'Matrice : $jobId';
  }

  @override
  String get jobLogsPending => 'Les logs apparaîtront ici à la fin du job.';

  @override
  String get jobLogsUnavailable =>
      'Les logs ne sont pas disponibles pour ce job.';

  @override
  String get noLogsForStep => 'Aucun log capturé pour cette étape.';

  @override
  String get jobLogsTruncated =>
      'Log tronqué — affichage de la sortie la plus récente.';

  @override
  String get fullLog => 'Log complet';

  @override
  String get copyLogs => 'Copier les logs';

  @override
  String get resizeGraph => 'Glisser pour redimensionner le graphe';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Démarré $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Terminé $time';
  }

  @override
  String get chatBridgesTitle => 'Ponts de messagerie';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Mentionnez le bot dans $provider pour confier une tâche à un agent, ou rédigez des brouillons de tickets avec $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Connecter $provider';
  }

  @override
  String get chatDisconnectProvider => 'Déconnecter';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName dans $teamName';
  }

  @override
  String get chatStateLive => 'En ligne';

  @override
  String get chatStateConnecting => 'Connexion…';

  @override
  String get chatStateError => 'Erreur de connexion';

  @override
  String get chatNotConnected => 'Non connecté';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Le streaming en direct est désactivé pour cette app $provider — les réponses arrivent en un seul message.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Seul un administrateur peut connecter $provider pour cet espace de travail.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Créez une app $provider, puis collez ses identifiants ici. Control Center se connecte vers $provider, ce serveur n\'a donc besoin d\'aucune adresse publique.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Ouvrir la console $provider';
  }

  @override
  String get chatOpenSetupGuide => 'Guide de configuration';

  @override
  String get chatFieldBotToken => 'Jeton du bot';

  @override
  String get chatFieldAppToken => 'Jeton d\'application';

  @override
  String get chatFieldConfigRefreshToken => 'Jeton de configuration d\'app';

  @override
  String chatFieldOptional(String label) {
    return '$label (facultatif)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Lier mon compte $provider';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Liez votre compte $provider pour que les messages que vous y envoyez vous soient attribués.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Lié à $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Lier votre compte $provider';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Envoyez ce code au bot $provider dans un message direct. Il ne fonctionne qu\'une fois et expire dans 15 minutes.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Votre compte $provider est maintenant lié — les messages que vous y envoyez vous sont attribués.';
  }

  @override
  String get chatLinkedAccounts => 'Comptes liés';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Personne n\'a encore lié son compte $provider.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comptes liés',
      one: '1 compte lié',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · associé par e-mail';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · lié avec un code';
  }

  @override
  String get chatUnlink => 'Délier';

  @override
  String get chatCustomizeBot => 'Personnaliser le bot';

  @override
  String get chatCustomizeBotDescription =>
      'Renommez le bot, changez ce qu\'il dit de lui-même ou renommez la commande.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center a besoin d\'un jeton de configuration d\'app pour modifier le bot. Reconnectez-vous en en fournissant un.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Créer l\'app $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center peut créer l\'app $provider pour vous, avec les bonnes permissions et les bons événements déjà en place. Vous terminerez dans $provider, puis collerez les identifiants ici.';
  }

  @override
  String get chatCreateApp => 'Créer l\'app';

  @override
  String get chatCreateAppCta => 'Créer l\'app pour moi';

  @override
  String get chatAppNameLabel => 'Nom de l\'app';

  @override
  String get chatBotDisplayNameLabel =>
      'Nom du bot (ce que l\'on tape après @)';

  @override
  String get chatDescriptionLabel => 'Description courte';

  @override
  String get chatAgentDescriptionLabel => 'Ce que le bot dit savoir faire';

  @override
  String get chatCommandLabel => 'Commande';

  @override
  String get chatDirectMessages => 'Messages directs';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Permet de discuter avec le bot en message direct. Peut nécessiter un forfait $provider payant.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider a créé l\'app $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Il reste quelques étapes, que seul $provider peut faire :';
  }

  @override
  String get chatStepAppToken => 'Générer un jeton au niveau de l\'app';

  @override
  String get chatStepInstall => 'Installer l\'app';

  @override
  String get chatOpenAppSettings => 'Ouvrir les réglages de l\'app';

  @override
  String get chatContinueToCredentials => 'Coller les identifiants';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot mis à jour dans $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider a modifié les permissions de l\'app. Réinstallez-la pour qu\'elles prennent effet.';
  }

  @override
  String get chatReinstallApp => 'Réinstaller l\'app';

  @override
  String chatIconNotEditable(String provider) {
    return 'L\'icône du bot ne peut être changée que dans les réglages d\'app de $provider.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Vous pouvez aussi la créer vous-même dans $provider — sans jeton. Les réglages ci-dessus accompagnent le lien.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Créer dans $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider s\'est ouvert dans votre navigateur avec cette configuration pré-remplie. Créez l\'app, terminez ces étapes, puis revenez avec les jetons.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider n\'indique pas quelle app a été créée : personnaliser le bot depuis ici nécessitera plus tard un jeton de configuration d\'app.';
  }

  @override
  String get chatStepCreateApp =>
      'Créer l\'app depuis la configuration pré-remplie';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Choisissez un espace de travail dans $provider et confirmez.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, avec la portée connections:write.';

  @override
  String get chatStepInstallHint =>
      'Install app → copiez le jeton OAuth de l\'utilisateur bot.';

  @override
  String get aboutAppVersion => 'Version de l\'application';

  @override
  String get aboutServerVersion => 'Serveur connecté';

  @override
  String get aboutRpcCatalog => 'Catalogue RPC';

  @override
  String get aboutServerUnknown => 'Non signalé';

  @override
  String get serverStaleTitle =>
      'Le serveur intégré est plus ancien que cette application';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Le cc_server en cours d\'exécution est en $serverVersion alors que cette application est en $appVersion. Redémarrez l\'application pour qu\'elle utilise la dernière version du serveur intégré.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Le serveur connecté est plus ancien que cette application';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Le cc_server connecté est en $serverVersion alors que cette application est en $appVersion. Mettez à jour le serveur et redémarrez son processus cc_server.';
  }

  @override
  String get updateCheckButton => 'Rechercher des mises à jour';

  @override
  String get updateChecking => 'Recherche de mises à jour…';

  @override
  String get updateUpToDate => 'Vous êtes à jour';

  @override
  String get updateDeferredBusy =>
      'Une mise à jour est prête mais une réunion est en cours d\'enregistrement — elle sera proposée après sa fin.';

  @override
  String get updateOpenedReleasesPage =>
      'Page des versions ouverte dans votre navigateur.';

  @override
  String get updateCheckFailed => 'Échec de la recherche de mise à jour';

  @override
  String updateAvailableVersion(String version) {
    return 'La version $version est disponible.';
  }

  @override
  String get updateBannerTitle =>
      'Une nouvelle version de Control Center est disponible';

  @override
  String get updateBannerRefresh => 'Actualiser';

  @override
  String get updateBlockedRecording =>
      'L\'actualisation est suspendue pendant l\'enregistrement d\'une réunion — la page se rechargera à la fin.';

  @override
  String get settingsScopeYou => 'Vous';

  @override
  String get settingsScopeWorkspace => 'Espace de travail';

  @override
  String get settingsScopeServer => 'Serveur';

  @override
  String get settingsProfile => 'Profil et identité';

  @override
  String get settingsYourDevices => 'Vos appareils';

  @override
  String get settingsWorkspaceGeneral => 'Général';

  @override
  String get settingsServerConnection => 'Connexion et état';

  @override
  String get settingsModelProviders => 'Fournisseurs de modèles';

  @override
  String get settingsVoiceModels => 'Modèles vocaux et de réunion';

  @override
  String get settingsDiagnostics => 'Diagnostics et confidentialité';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get settingsProfileDescription =>
      'Votre nom, votre e-mail et votre identité git dans cet espace de travail. Changer d’espace change cette superposition ; votre nom d’utilisateur, votre connexion et vos appareils restent sur votre compte dans Vous → Profil.';

  @override
  String get settingsServerConnectionDescription =>
      'Le serveur auquel ce client se connecte, et comment ce serveur est partagé (mDNS, tunnels, relais).';

  @override
  String get settingsAboutDescription =>
      'Identité de la version et mises à jour.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolation, indexation, synchronisation, journalisation et rapports d\'erreur de cette installation.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Règles et conventions partagées par tous les membres de cet espace de travail.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Modèles de notes et voix enregistrées pour les réunions de cet espace de travail.';

  @override
  String get settingsWorkspacePolicyLabel => 'Règles de l\'espace de travail';

  @override
  String get settingsWorkspacePolicyDescription =>
      'S\'applique à chaque membre et à chaque agent de cet espace de travail.';

  @override
  String get settingsSecretGlobsLabel => 'Chemins secrets exclus';

  @override
  String get settingsSecretGlobsHelp =>
      'Un motif par ligne. Ces chemins sont masqués aux lecteurs et invités sur les surfaces de code, en plus des valeurs par défaut.';

  @override
  String get settingsReviewConcurrencyLabel => 'Relecteurs en parallèle';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Nombre de relecteurs lancés en parallèle lorsqu\'aucun nombre explicite n\'est fourni.';

  @override
  String get settingsReviewLevelLabel => 'Niveau de revue';

  @override
  String get settingsReviewLevelHelp =>
      'La profondeur de la revue IA, et la part de ses résultats mise en avant. Rien n\'est supprimé : un niveau plus léger regroupe les remarques mineures au lieu de les écarter.';

  @override
  String get reviewLevelLight => 'Légère';

  @override
  String get reviewLevelBalanced => 'Équilibrée';

  @override
  String get reviewLevelThorough => 'Approfondie';

  @override
  String get reviewLevelLightHint =>
      'Un seul relecteur. Seul ce qui compte vraiment est mis en avant.';

  @override
  String get reviewLevelBalancedHint =>
      'Trois relecteurs : qualité, architecture et implémentation.';

  @override
  String get reviewLevelThoroughHint =>
      'Ajoute les spécialistes sécurité et performance, et signale tout ce qui est trouvé.';

  @override
  String get askAiReviewAtLevel => 'Lancer une revue à un autre niveau';

  @override
  String get reviewFindingResolve => 'Corrigé';

  @override
  String get reviewFindingResolveHint =>
      'Marquer cette remarque comme corrigée. Elle cesse de compter dans la revue.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Relecteur $number';
  }

  @override
  String get reviewFindingDismiss => 'Écarter';

  @override
  String get reviewFindingDismissHint =>
      'Pas un vrai problème. Les relecteurs cesseront de signaler ce motif.';

  @override
  String get reviewFindingReopen => 'Rouvrir';

  @override
  String get reviewFindingStatusUndoLabel => 'Statut de la remarque';

  @override
  String get reviewFindingDismissTitle => 'Écarter cette remarque';

  @override
  String get reviewFindingDismissReasonHint =>
      'Pourquoi cela ne s\'applique-t-il pas ? Les relecteurs le liront.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Impossible de mettre à jour la remarque : $error';
  }

  @override
  String get reviewStaleTitle => 'Cette revue n\'est plus à jour';

  @override
  String get reviewStaleBody =>
      'La pull request a évolué depuis cette revue. Les remarques peuvent viser du code qui n\'existe plus.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Revue au commit $sha';
  }

  @override
  String get reviewStaleRerun => 'Relancer la revue';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Revue obsolète sur #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title a de nouveaux commits depuis sa dernière revue.';
  }

  @override
  String get reviewCategorySecurity => 'Sécurité';

  @override
  String get reviewCategoryStability => 'Stabilité';

  @override
  String get reviewCategoryDataIntegrity => 'Intégrité des données';

  @override
  String get reviewCategoryCorrectness => 'Exactitude';

  @override
  String get reviewCategoryPerformance => 'Performance';

  @override
  String get reviewCategoryMaintainability => 'Maintenabilité';

  @override
  String get reviewEffortQuickWin => 'Gain rapide';

  @override
  String get reviewEffortModerate => 'Modéré';

  @override
  String get reviewEffortHeavyLift => 'Chantier lourd';

  @override
  String get reviewProposedFix => 'Correctif proposé';

  @override
  String get reviewAiAgentPrompt => 'Instruction pour agents IA';

  @override
  String get reviewCopyAiPrompt => 'Copier l\'instruction';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Seuls les administrateurs de l\'espace de travail peuvent modifier ces réglages.';

  @override
  String get settingsModelsTitle => 'Modèles';

  @override
  String get settingsModelsDescription =>
      'Le modèle et l’effort qu’une exécution reçoit quand rien n’en désigne, et le modèle utilisé pour les tâches courtes.';

  @override
  String get settingsModelsDefaultTitle => 'Modèle par défaut';

  @override
  String get settingsModelsDefaultDescription =>
      'Les conversations, les nœuds de pipeline et les planifications qui ne nomment aucun modèle s\'exécutent avec celui-ci. Une conversation peut le changer à tout moment.';

  @override
  String get settingsModelsDefaultUnset => 'Non défini';

  @override
  String get settingsModelsDefaultMissing =>
      'Sans modèle par défaut, une exécution qui n’en nomme aucun est refusée tant que quelqu’un n’en choisit pas un.';

  @override
  String get settingsModelsSmallTaskTitle => 'Modèle pour les tâches courtes';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Les titres, résumés et autres tâches courtes utilisent ce modèle. Automatique choisit un modèle rapide chez le fournisseur du modèle par défaut.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatique';

  @override
  String get workspaceBudgetTitle => 'Budget mensuel';

  @override
  String get workspaceBudgetDescription =>
      'Le montant maximal que les exécutions de cet espace de travail peuvent coûter sur un mois civil, compté en UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent dépensés sur $limit ce mois-ci ($percent %)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent dépensés ce mois-ci. Aucune limite n’est définie.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Limite mensuelle';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Saisissez un montant supérieur à zéro, jusqu\'à $max.';
  }

  @override
  String get workspaceBudgetSave => 'Enregistrer la limite';

  @override
  String get workspaceBudgetRemove => 'Supprimer la limite';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Suspendre les exécutions autonomes à la limite';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Lorsque les dépenses du mois atteignent la limite, les exécutions qui démarrent sans que quelqu\'un ne tape quoi que ce soit (planifications, objectifs, réponses aux pull requests, rapports des sous-conversations) attendent jusqu\'à 7 jours une limite plus élevée ou le mois suivant, et les agents ne peuvent pas démarrer de sous-conversations. Les exécutions déjà en cours se terminent, et un message envoyé par une personne démarre toujours une exécution. Désactivée, l\'atteinte de la limite enregistre seulement un avertissement.';

  @override
  String get workspaceBudgetBlockedTitle => 'La limite mensuelle est atteinte';

  @override
  String get workspaceBudgetBlockedBody =>
      'Les exécutions sans surveillance attendent et les agents ne peuvent pas démarrer de sous-conversations. Relevez ou supprimez la limite pour les laisser repartir, ou attendez le mois suivant.';

  @override
  String get chatMyAccountsTitle => 'Comptes de messagerie liés';

  @override
  String get settingsServerSso => 'Authentification unique';

  @override
  String get settingsServerSsoDescription =>
      'Connexion SAML et OpenID Connect avec provisionnement des utilisateurs';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Les utilisateurs peuvent se connecter avec ce fournisseur';

  @override
  String get ssoEnabledDescriptionOn =>
      'La connexion est active pour ce fournisseur';

  @override
  String get ssoIdpMetadataLabel => 'XML de métadonnées de l\'IdP';

  @override
  String get ssoIdpMetadataHint => 'collez le XML EntityDescriptor de l\'IdP';

  @override
  String get ssoEmailAttributeLabel => 'Attribut e-mail';

  @override
  String get ssoDisplayNameAttributeLabel => 'Attribut nom d\'affichage';

  @override
  String get ssoGroupsAttributeLabel => 'Attribut groupes';

  @override
  String get ssoIssuerLabel => 'URL de l\'émetteur';

  @override
  String get ssoClientIdLabel => 'ID client';

  @override
  String get ssoGroupsClaimLabel => 'Claim des groupes';

  @override
  String get ssoAutoMemberLabel =>
      'Ajouter les utilisateurs à tous les espaces à la première connexion';

  @override
  String get ssoAutoMemberDescription =>
      'Désactivez pour exiger une invitation par espace';

  @override
  String get ssoAllowJitLabel =>
      'Provisionner les utilisateurs inconnus à la première connexion';

  @override
  String get ssoAllowJitDescription =>
      'Désactivez pour refuser les utilisateurs sans compte existant';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Accepter les connexions initiées par l\'IdP';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Strictement pour les portails IdP qui lancent les applis directement';

  @override
  String get ssoWantResponseSignedLabel =>
      'Exiger une enveloppe de réponse signée';

  @override
  String get ssoWantResponseSignedDescription =>
      'Les signatures d\'assertion sont toujours exigées';

  @override
  String get ssoTestConnectionButton => 'Tester la connexion';

  @override
  String get ssoTestConnectionOk => 'La connexion fonctionne :';

  @override
  String get ssoCopySpMetadata => 'Copier les métadonnées SP';

  @override
  String get ssoCopySpMetadataDone =>
      'Métadonnées SP copiées dans le presse-papiers';

  @override
  String get ssoSavedToast =>
      'Paramètres d\'authentification unique enregistrés';

  @override
  String get ssoUnavailable =>
      'Ce serveur n\'expose pas les paramètres d\'authentification unique. Mettez à jour le binaire du serveur et réessayez.';

  @override
  String get ssoScimCardTitle => 'Provisionnement des utilisateurs (SCIM)';

  @override
  String get ssoScimDescription =>
      'Pointez le connecteur SCIM de votre fournisseur d\'identité vers l\'endpoint ci-dessous avec un jeton bearer. Le déprovisionnement révoque sessions et accès aux espaces en quelques secondes. Le serveur doit être joignable par l\'IdP (tunnel ou URL publique).';

  @override
  String get ssoScimEndpoint => 'Endpoint SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Définissez d\'abord l\'URL publique du serveur ou activez un tunnel';

  @override
  String get ssoScimRegenerate => 'Régénérer le jeton';

  @override
  String get ssoScimRegenerateConfirm =>
      'Générer un nouveau jeton bearer SCIM ? Le jeton précédent cessera immédiatement de fonctionner.';

  @override
  String get ssoScimTokenTitle => 'Jeton bearer';

  @override
  String get ssoScimTokenPresent => 'Un jeton est configuré';

  @override
  String get ssoScimTokenAbsent =>
      'Aucun jeton — générez-en un pour activer SCIM';

  @override
  String get ssoScimTokenOnce => 'Jeton SCIM (affiché une seule fois)';

  @override
  String ssoSignInWith(String provider) {
    return 'Se connecter avec $provider';
  }

  @override
  String get ssoOpensBrowser =>
      'Ouvre votre navigateur pour terminer la connexion';

  @override
  String get ssoWaitingForBrowser =>
      'En attente de votre navigateur pour terminer la connexion…';

  @override
  String get ssoBrowserOpenFailed =>
      'Impossible d\'ouvrir votre navigateur pour l\'authentification unique';

  @override
  String get ssoUseManualPairing =>
      'Se connecter avec un code d\'invitation ou une clé d\'appairage';

  @override
  String get ssoHideManualPairing => 'Masquer l\'appairage manuel';

  @override
  String get ssoClientIdHint =>
      'Client public (PKCE) — aucun secret nécessaire';

  @override
  String get ssoClientSecretLabel => 'Secret client (facultatif)';

  @override
  String get ssoClientSecretHintUnset =>
      'Uniquement nécessaire pour les clients confidentiels de l\'IdP';

  @override
  String get ssoClientSecretHintSet =>
      'Un secret est enregistré — laissez vide pour le conserver';

  @override
  String get ssoPairingToggle =>
      'Autoriser l\'appairage manuel (codes d\'invitation et clés d\'appairage)';

  @override
  String get ssoPairingToggleDescription =>
      'Désactivez pour réserver l\'adhésion à l\'authentification unique — les nouveaux appareils arrivent par connexion SSO ; les appareils existants continuent de fonctionner';

  @override
  String get ssoPairConfirmTitle => 'Se connecter au serveur ?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Un identifiant de connexion pour $server est arrivé, mais aucune connexion n\'a été démarrée depuis cette application. Se connecter à ce serveur ?';
  }

  @override
  String get ssoPairConfirmConnect => 'Se connecter';

  @override
  String get ssoPairConfirmCancel => 'Ignorer';

  @override
  String get forgeConnections => 'Hébergement de code';

  @override
  String get connect => 'Connecter';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get notConnected => 'Non connecté';

  @override
  String get checkingConnection => 'Vérification de la connexion…';

  @override
  String forgeTokenTitle(String forge) {
    return 'Jeton $forge';
  }

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsAudioDescription =>
      'Micro, dictée, détection des réunions et sortie des ambiances sonores.';

  @override
  String get audioDevicesSection => 'Périphériques audio';

  @override
  String get inputProfileSection => 'Profil d\'entrée';

  @override
  String get inputProfileVoiceIsolation => 'Isolation vocale';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Votre voix en premier plan. La musique, les vidéos et les autres sons autour de vous sont atténués avant la transcription de la dictée et des réunions.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Le micro tel quel, sans traitement. Pour une pièce calme, ou un micro qui nettoie déjà son propre son.';

  @override
  String get inputProfileCustom => 'Personnalisé';

  @override
  String get inputProfileCustomHint => 'Choisissez vous-même le traitement.';

  @override
  String get inputProfileEchoCancellation => 'Annulation de l\'écho';

  @override
  String get inputProfileEchoCancellationHint =>
      'Retire du micro ce que cet ordinateur diffuse, pour qu\'une vidéo ou un appel ne soit pas retranscrit comme si c\'était vous.';

  @override
  String get inputProfileNoiseSuppression => 'Suppression du bruit';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Atténue les sons qui ne sont pas votre voix avant la transcription.';

  @override
  String get voiceInputBehaviorSection => 'Dictée et réunions';

  @override
  String get audioOutputDeviceTitle => 'Périphérique de sortie';

  @override
  String get audioOutputDefaultHint =>
      'Tout le son de l\'application passe par la sortie par défaut du système.';

  @override
  String get audioOutputGone =>
      'Le périphérique de sortie sélectionné n\'est plus connecté — la sortie par défaut du système est utilisée jusqu\'à ce que vous en choisissiez un autre.';

  @override
  String get reviewHubIntroBody =>
      'Les agents analysent le diff, cartographient les zones de changement et parviennent à un verdict de consensus.';

  @override
  String get reviewHubAlreadyRunning =>
      'Une revue est déjà en cours pour cette pull request';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Depuis la dernière revue : $resolved résolus · $added nouveaux · $open encore ouverts';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Précédemment revu à $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Envoyer $count remarques à l\'agent';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Envoyer $count sélectionnés à l\'agent';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Commenter $count sélectionnés';
  }

  @override
  String get webConnectStayConnected => 'Rester connecté sur cet appareil';

  @override
  String get webConnectStayConnectedDetail =>
      'Rester connecté sur cet appareil (votre clé est stockée dans ce navigateur)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Échec de la création de l\'espace de travail : $error';
  }

  @override
  String committedRelative(String relative) {
    return 'validé $relative';
  }

  @override
  String get newConversation => 'Nouvelle conversation';

  @override
  String get untitledConversation => 'Conversation sans titre';

  @override
  String get conversationTitleOptionalHint =>
      'Facultatif — laissez vide et le modèle de titres le nomme automatiquement';

  @override
  String get contentSynthesizerUnavailable =>
      'L\'agent Content synthesizer est absent ou n\'a pas de runner fonctionnel';

  @override
  String get conversationTitleGenerate => 'Générer';

  @override
  String get conversationTitleNoMessages =>
      'Envoyez d\'abord un message. Le titre est généré à partir de celui-ci.';

  @override
  String get conversationTitleGenerateFailed =>
      'Impossible de générer un titre. Réessayez.';

  @override
  String get startThread => 'Démarrer un fil';

  @override
  String get deleteSpaceConfirm =>
      'Supprimer cet espace ? Tous les messages seront perdus.';

  @override
  String threadTabTitle(String title) {
    return 'Fil : $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réponses',
      one: '1 réponse',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Dernière réponse $time';
  }

  @override
  String get signInAgain => 'Se reconnecter';

  @override
  String get forgeSignInBannerTitle =>
      'L\'hébergement de code n\'est pas connecté dans cet espace de travail';

  @override
  String get forgeSignInBannerBody =>
      'Une connexion a expiré ou a été révoquée, ou cet espace de travail utilise sa propre GitHub App. Les pull requests, les revues et la synchronisation des dépôts sont en pause jusqu\'à ce que vous vous connectiez.';

  @override
  String get forgeSignInBannerAction => 'Se connecter';

  @override
  String get ticketing => 'Tickets';

  @override
  String get ticketingProviderHelp =>
      'Où vivent vos tickets. Local les garde dans Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (bientôt)';
  }

  @override
  String get ticketProviderLocal => 'Local';

  @override
  String get providerApps => 'Applications fournisseur';

  @override
  String get providerAppsDescription =>
      'Les apps que ce serveur a enregistrées lui-même auprès de chaque fournisseur. Les personnes se connectent par leur intermédiaire, et le travail en arrière-plan comme les webhooks, l\'interrogation et la synchronisation s\'exécute sur elles, jamais sur la connexion d\'une personne.';

  @override
  String get providerAppId => 'Identifiant d\'application';

  @override
  String get providerPrivateKey => 'Clé privée';

  @override
  String get providerClientId => 'Identifiant client';

  @override
  String get providerClientSecret => 'Secret client';

  @override
  String get providerCallbackUrl => 'URL de rappel';

  @override
  String get providerAppFullyConfigured =>
      'Le serveur peut agir en son nom, et les personnes peuvent se connecter.';

  @override
  String get providerAppServerOnly =>
      'Le serveur peut agir en son nom. Ajoutez un identifiant et un secret client pour permettre les connexions.';

  @override
  String get providerAppSignInOnly =>
      'Les personnes peuvent se connecter. Les tâches de fond utilisent leurs identifiants.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Les identifiants fonctionnent. Installée sur : $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Aucun navigateur n\'a pu être ouvert. Copiez le lien et terminez la connexion vous-même.';

  @override
  String get contextUsage => 'Utilisation du contexte';

  @override
  String get contextUsageFull => 'plein';

  @override
  String get contextUsageTokens => 'jetons';

  @override
  String get contextSeeMore => 'Voir plus';

  @override
  String get contextSegmentSystemPrompt => 'Prompt système';

  @override
  String get contextSegmentRules => 'Règles';

  @override
  String get contextSegmentSkills => 'Compétences';

  @override
  String get contextSegmentToolDefinitions => 'Définitions d\'outils';

  @override
  String get contextSegmentMcpTools => 'MCP et outils dynamiques';

  @override
  String get contextSegmentDeferredTools => 'Outils chargés à la demande';

  @override
  String get contextSegmentSubagents => 'Sous-conversations';

  @override
  String get contextSegmentMemory => 'Mémoire';

  @override
  String get contextSegmentConversation => 'Conversation';

  @override
  String get contextSegmentRunner =>
      'Prompt de l’exécuteur, outils et travail du tour';

  @override
  String get contextUsageMeasured => 'Indiqué par le dernier appel au modèle';

  @override
  String get contextUsageEstimated =>
      'Estimé jusqu’à ce qu’une exécution indique l’usage';

  @override
  String get contextExplorerTitle => 'Contexte';

  @override
  String get contextExplorerEverything => 'Tout';

  @override
  String get contextExplorerSelectPart =>
      'Sélectionnez un élément pour inspecter son contenu';

  @override
  String get contextExplorerUnavailable =>
      'Répartition du contexte indisponible';

  @override
  String get contextRetry => 'Réessayer';

  @override
  String get settingsFieldOptional => 'Facultatif';

  @override
  String get settingsFilterHint => 'Filtrer cette liste';

  @override
  String get settingsValueNotAvailable => 'Pas encore disponible';

  @override
  String get settingsNoEntriesYet => 'Rien ici pour l’instant';

  @override
  String get settingsChangedBadge => 'Modifié';

  @override
  String get ssoConnectionCardDescription =>
      'Choisissez comment les utilisateurs se connectent à ce serveur, puis activez cette connexion.';

  @override
  String get ssoUseSamlForSignIn => 'Utiliser SAML pour la connexion';

  @override
  String get ssoUseOidcForSignIn => 'Utiliser OpenID Connect pour la connexion';

  @override
  String get ssoSaveConnection => 'Enregistrer la connexion';

  @override
  String get ssoStateLive => 'Actif';

  @override
  String get ssoStateConfiguredOff => 'Configuré, désactivé';

  @override
  String get ssoStateOnIncomplete => 'Activé, incomplet';

  @override
  String get ssoStateActive => 'Actif';

  @override
  String get ssoStateAllowed => 'Autorisé';

  @override
  String get ssoStateNoToken => 'Aucun jeton';

  @override
  String get ssoSummaryDirectorySync => 'Synchronisation de l’annuaire';

  @override
  String get ssoSummaryManualPairing => 'Appairage manuel';

  @override
  String get ssoNoMethodLiveNote =>
      'Aucune méthode de connexion n’est active. Les nouveaux appareils rejoignent le serveur avec une invitation ou une clé d’appairage tant qu’aucune connexion n’est configurée et activée.';

  @override
  String get ssoMethodSamlBlurb =>
      'Pour les fournisseurs d’identité qui parlent SAML 2.0, comme Okta, Entra ID ou Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Pour les fournisseurs d’identité qui parlent OpenID Connect. En général, le plus simple des deux à configurer.';

  @override
  String get ssoGroupIdentityProvider => 'Fournisseur d’identité';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'D’où viennent les assertions et comment ce serveur les vérifie.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Quel émetteur ce serveur approuve et le client sous lequel il s’authentifie.';

  @override
  String get ssoSpEntityIdShortLabel => 'ID d’entité du SP';

  @override
  String get ssoSpEntityIdDescription =>
      'Laissez vide pour le déduire de l’URL du serveur.';

  @override
  String get ssoIssuerDescription =>
      'L’URL de base qui sert le document de découverte du fournisseur.';

  @override
  String get ssoSecretStored => 'Enregistré';

  @override
  String get ssoGroupHandoff => 'Ce dont votre fournisseur d’identité a besoin';

  @override
  String get ssoGroupHandoffDescription =>
      'Collez ces valeurs dans l’application créée chez votre fournisseur.';

  @override
  String get ssoOriginUnknownTitle =>
      'Ce serveur ne connaît pas son URL publique';

  @override
  String get ssoOriginUnknownBody =>
      'Les URL de connexion et de rappel en sont dérivées : votre fournisseur ne peut donc pas joindre ce serveur tant qu’aucune n’est définie. Ajoutez une URL publique ou activez un tunnel dans Serveur → Connexion.';

  @override
  String get ssoAcsUrlLabel => 'URL du service consommateur d’assertions (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'L’endroit où votre fournisseur publie l’assertion signée.';

  @override
  String get ssoSpEntityIdResolvedLabel =>
      'ID d’entité du fournisseur de service';

  @override
  String get ssoMetadataUrlLabel => 'URL des métadonnées du SP';

  @override
  String get ssoMetadataUrlDescription =>
      'Les fournisseurs qui importent des métadonnées peuvent les récupérer ici.';

  @override
  String get ssoRedirectUriLabel => 'URI de redirection';

  @override
  String get ssoRedirectUriDescription =>
      'Ajoutez-la aux URI de redirection autorisés de l’application de votre fournisseur.';

  @override
  String get ssoSignInUrlLabel => 'URL de connexion';

  @override
  String get ssoSignInUrlDescription =>
      'Envoyez les utilisateurs ici pour démarrer une connexion par authentification unique.';

  @override
  String get ssoGroupAttributeMapping => 'Correspondance des attributs';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Quel claim porte chaque champ. Conservez les valeurs par défaut sauf si votre fournisseur les renomme.';

  @override
  String get ssoGroupAccess => 'Accès et rôles';

  @override
  String get ssoGroupAccessDescription =>
      'Ce qu’une personne qui se connecte avec succès est autorisée à faire.';

  @override
  String get ssoDefaultRoleShortLabel => 'Rôle par défaut';

  @override
  String get ssoDefaultRoleDescription =>
      'Attribué à toute personne dont les groupes ne correspondent à aucune règle ci-dessous.';

  @override
  String get ssoRoleMapShortLabel => 'Correspondance groupe / rôle';

  @override
  String get ssoRoleMapDescription =>
      'Le premier groupe correspondant l’emporte. Le rôle propriétaire ne peut pas être accordé ainsi.';

  @override
  String get ssoRoleMapGroupHint => 'Nom du groupe chez votre fournisseur';

  @override
  String get ssoRoleMapAdd => 'Ajouter une correspondance';

  @override
  String get ssoRoleMapEmpty =>
      'Aucune correspondance : tout le monde reçoit le rôle par défaut.';

  @override
  String get ssoClockSkewShortLabel => 'Décalage d’horloge';

  @override
  String get ssoClockSkewDescription =>
      'Secondes de tolérance sur les horodatages des assertions. 90 convient à la plupart des fournisseurs.';

  @override
  String get ssoScimGenerate => 'Générer un jeton';

  @override
  String get ssoScimTokenOnceBody =>
      'Copié dans votre presse-papiers. Il n’est affiché qu’une fois et ne peut pas être récupéré : collez-le chez votre fournisseur maintenant.';

  @override
  String get ssoPairingCardTitle => 'Appairage manuel';

  @override
  String get ssoPairingCardDescription =>
      'L’autre porte d’entrée de ce serveur : codes d’invitation et clés d’appairage, pour les appareils qui ne passent pas par l’authentification unique.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count sur $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Aucun fournisseur n’est connecté : le moteur d’agents intégré n’a donc rien pour s’exécuter. Ajoutez une clé d’API ou connectez-vous à l’un d’eux ci-dessous.';

  @override
  String get providersFilterHint => 'Filtrer les fournisseurs';

  @override
  String get providersNoneMatch => 'Aucun résultat pour ce filtre';

  @override
  String get providerDeniedHereTitle => 'Refusé dans cet espace de travail';

  @override
  String get providerDeniedHereBody =>
      'Les agents de cet espace ne peuvent pas utiliser ce fournisseur, même s’il est connecté. Les autres espaces ne sont pas concernés.';

  @override
  String get providerNeedsSignIn =>
      'Connectez-vous pour utiliser ce fournisseur';

  @override
  String get providerNeedsApiKey =>
      'Ajoutez une clé d’API pour utiliser ce fournisseur';

  @override
  String get providerApiKeyLabel => 'Clé d’API';

  @override
  String get providerGenerationDefaults => 'Valeurs par défaut du fournisseur';

  @override
  String get providerNoModelsYet =>
      'Aucun modèle signalé pour l’instant. Connectez le fournisseur, puis synchronisez.';

  @override
  String get providerModelsFilterHint => 'Filtrer les modèles';

  @override
  String get adaptersNoneReadyNote =>
      'Aucun des CLI de runners du catalogue n’a été trouvé sur cette machine. Installez-en un, puis actualisez.';

  @override
  String get adaptersFilterHint => 'Filtrer les runners';

  @override
  String get adaptersLaunchGroup => 'Lancement';

  @override
  String get adaptersLaunchGroupDescription =>
      'Ce qui est transmis à ce runner quand un agent le démarre. Vous pouvez le configurer avant même d’installer le CLI.';

  @override
  String get adaptersEnvNone => 'Aucune définie';

  @override
  String adaptersEnvCount(int count) {
    return '$count définies';
  }

  @override
  String get adapterArgumentsDescription =>
      'Ajoutés à la ligne de commande du runner à chaque lancement.';

  @override
  String get settingsStateFailed => 'Échec';

  @override
  String get providerAppsGroupServer => 'Agir en tant que serveur';

  @override
  String get providerAppsGroupServerDescription =>
      'Utilisé par les espaces de travail qui suivent les applications de connexion de ce serveur. Un espace de travail qui utilise ses propres applications configure son application dans Espace de travail → Intégrations.';

  @override
  String get providerAppsGroupPrConversations =>
      'Conversations de pull request';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Comment les développeurs peuvent échanger avec ce serveur sur GitHub dans les espaces de travail qui le suivent. Un espace de travail qui utilise ses propres applications a son propre bot dans Espace de travail → Intégrations. Fonctionne sans webhook ni URL publique : le serveur interroge GitHub.';

  @override
  String get providerAppBotLogin => 'Login du bot';

  @override
  String get providerAppBotLoginEmpty =>
      'Testez la connexion pour résoudre le login du bot.';

  @override
  String get providerAppAskOnGitHub => 'Interroger sur GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Mentionnez le login du bot ci-dessus dans un commentaire de pull request — le suffixe [bot] est facultatif — pour demander une revue ou poser une question, répondez dans ses fils de revue, ou ajoutez le label `ai-review` pour demander une revue.';

  @override
  String get providerAppsGroupSignIn => 'Connexion des utilisateurs';

  @override
  String get providerAppsGroupSignInDescription =>
      'Permet à chaque membre de connecter son propre compte et d’obtenir ses propres identifiants.';

  @override
  String get providerAppCapActsAsServer => 'Agit comme le serveur';

  @override
  String get providerAppCapSignsIn => 'Connecte les utilisateurs';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Outils';

  @override
  String get guardrailFamilyFiles => 'Fichiers';

  @override
  String get guardrailFamilyGit => 'Git et pull requests';

  @override
  String get guardrailFamilyMachine => 'Machine et réseau';

  @override
  String get guardrailFamilyControl => 'Secrets et espace de travail';

  @override
  String get guardrailScopeFieldLabel => 'Règles modifiées pour';

  @override
  String get guardrailScopeFieldDescription =>
      'Une portée plus étroite l’emporte sur une portée plus large. Les règles définies ici s’appliquent par-dessus ce qui est hérité.';

  @override
  String get guardrailClearAllHere => 'Tout effacer';

  @override
  String get guardrailFamilyCommands => 'Commandes';

  @override
  String get guardrailStandingApproval => 'Approbation temporaire';

  @override
  String guardrailEntryAllow(String what) {
    return 'Autorisé : $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Demander d\'abord : $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Refusé : $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'branches $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'chemins $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'hôtes $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'commandes $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'outils $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'commandes commençant par $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'au plus $count à la fois';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'au plus $amount centimes';
  }

  @override
  String get guardrailCoversEverything => 'toute action de ce type';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'par $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'fin $time';
  }

  @override
  String get guardrailEntryNoEnd => 'jusqu\'à révocation';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Révoquer : $entry';
  }

  @override
  String get guardrailRevokeFailed => 'Impossible de révoquer. Réessayez.';

  @override
  String get guardrailEntryInactive =>
      'sans effet si l\'action est sur Refuser';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Autorisé dans $count cas listés ci-dessous',
      one: 'Autorisé dans 1 cas listé ci-dessous',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count approbations temporaires pour tout l\'espace de travail s\'appliquent aussi ici.',
      one:
          '1 approbation temporaire pour tout l\'espace de travail s\'applique aussi ici.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count approbations temporaires sont définies pour des espaces ou agents uniques. Choisissez Espace ou Agent ci-dessus pour les voir.',
      one:
          '1 approbation temporaire est définie pour un seul espace ou agent. Choisissez Espace ou Agent ci-dessus pour la voir.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Bac à sable';

  @override
  String get sandboxingCardDescription =>
      'Indique si le travail des agents s’exécute isolé de cet hôte, et ce qu’un agent isolé peut encore atteindre.';

  @override
  String get sandboxBackendNoneActive => 'Hôte, sans isolation';

  @override
  String get sandboxSummaryHost => 'Hôte';

  @override
  String get sandboxGroupIsolation => 'Isolation';

  @override
  String get sandboxGroupIsolationDescription =>
      'L’endroit où s’exécutent réellement les processus et les écritures de fichiers d’un agent.';

  @override
  String get sandboxGroupAgentActions => 'Ce que les agents peuvent faire';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Pousser, ouvrir une pull request et accéder au réseau sont autorisés, soumis à confirmation ou refusés dans les autorisations des agents.';

  @override
  String get sandboxBackendFieldDescription =>
      'Le mode auto choisit le plus robuste pris en charge par cet hôte. Épinglez-en un pour éviter qu’il change tout seul.';

  @override
  String get sandboxSummaryInForce => 'En vigueur';

  @override
  String get rigsInstallHintLabel => 'Comment l’installer';

  @override
  String get rigsStarting => 'Démarrage';

  @override
  String get rigsResidentMemory => 'Mémoire résidente';

  @override
  String get notInstalledLabel => 'Non installé';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method a des modifications non enregistrées';
  }

  @override
  String get collapseComment => 'Réduire le commentaire';

  @override
  String get expandComment => 'Développer le commentaire';

  @override
  String get suggestedChange => 'Modification suggérée';

  @override
  String get emptyComment => 'Commentaire vide';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réponses',
      one: '1 réponse',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversations non résolues',
      one: '1 conversation non résolue',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Revue en attente';

  @override
  String failedToResolveConversation(String error) {
    return 'Impossible de mettre à jour la conversation : $error';
  }

  @override
  String get addSingleComment => 'Ajouter un seul commentaire';

  @override
  String get addToReview => 'Ajouter à la revue';

  @override
  String get startAReview => 'Démarrer une revue';

  @override
  String get commentModeAgent => 'Agent';

  @override
  String get commentModeComment => 'Commentaire';

  @override
  String get commentModeReview => 'Revue';

  @override
  String get commentDestination => 'Destination du commentaire';

  @override
  String get commentHintAgent => 'Envoyer à l\'agent...';

  @override
  String get commentHintReview => 'Ajouter à la revue...';

  @override
  String get reviewNeedsABody =>
      'Écrivez un résumé ou ajoutez d\'abord un commentaire en ligne';

  @override
  String get reviewSubmitted => 'Revue envoyée';

  @override
  String get finishYourReview => 'Terminer votre revue';

  @override
  String get commentVerdict => 'Commenter';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commentaires en attente',
      one: '1 commentaire en attente',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'et $count de plus';
  }

  @override
  String get queuedCommentHint =>
      'Ce commentaire partira lors de l\'envoi de votre revue.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Lignes $start à $end';
  }

  @override
  String get claudeAccountsTitle => 'Comptes Claude Code';

  @override
  String get claudeAccountsDescription =>
      'Chaque compte est une connexion Claude Code distincte. Les exécutions utilisent les comptes attachés ci-dessous, dans cet ordre.';

  @override
  String get claudeAccountsEmpty => 'Aucun compte pour l\'instant';

  @override
  String get claudeAccountAdd => 'Ajouter un compte';

  @override
  String get claudeAccountSignIn => 'Se connecter';

  @override
  String get claudeAccountSignInAgain => 'Se reconnecter';

  @override
  String get claudeAccountSignInHint =>
      'Exécutez ceci dans un terminal sur le serveur. Un navigateur s\'ouvre pour terminer la connexion, et l\'identifiant est écrit dans le dossier de ce compte.';

  @override
  String get claudeAccountSignedOut => 'Déconnecté';

  @override
  String get claudeAccountExpired => 'Connexion expirée';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'La connexion a expiré à $when. Reconnectez-vous pour utiliser ce compte.';
  }

  @override
  String get claudeAccountMakeDefault => 'Définir par défaut';

  @override
  String get claudeAccountDefault => 'Par défaut';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Supprimer $label ?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Le compte est déconnecté et son dossier est supprimé du serveur. La connexion elle-même n\'est pas affectée.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Impossible de vérifier ce compte : $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent % utilisé';
  }

  @override
  String get accountPoolStrategy => 'Rotation';

  @override
  String get accountPoolPinned => 'Fixe';

  @override
  String get accountPoolRoundRobin => 'Tour à tour';

  @override
  String get accountPoolSerial => 'Un par un';

  @override
  String get accountPoolPinnedHint =>
      'Toujours commencer par le premier compte. Les autres restent en secours en cas d\'échec.';

  @override
  String get accountPoolRoundRobinHint =>
      'Répartir les exécutions entre les comptes, en passant au suivant à chaque envoi.';

  @override
  String get accountPoolSerialHint =>
      'Épuiser le premier compte avant de passer au suivant.';

  @override
  String get accountPoolMoveUp => 'Monter';

  @override
  String get accountPoolMoveDown => 'Descendre';

  @override
  String get accountPoolUsingAll =>
      'Aucun compte attaché — tous sont utilisés, dans cet ordre.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'quota épuisé jusqu\'à $when';
  }

  @override
  String get accountPoolSignedOut => 'déconnecté';

  @override
  String get accountPoolExpired => 'connexion expirée';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Impossible de charger la rotation : $error';
  }

  @override
  String get providerSignedInAccount => 'compte connecté';

  @override
  String failedToPostReply(String error) {
    return 'Impossible de publier la réponse : $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Impossible de publier le commentaire : $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Ligne $line';
  }

  @override
  String get viewInDiff => 'Voir dans le diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Compte précédent';

  @override
  String get subscriptionUsageNextAccount => 'Compte suivant';

  @override
  String inReplyTo(String path) {
    return 'En réponse à $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Aucune utilisation signalée pour ce compte.';

  @override
  String get subscriptionUsageCredits => 'Crédits';

  @override
  String get subscriptionUsageBalance => 'Solde';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount restants';
  }

  @override
  String get reviewHubStaticRule => 'Règle statique';

  @override
  String get reviewHubStarted => 'Revue démarrée';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Trouvé par une règle déterministe ($rule) sur une ligne ajoutée par cette pull request — pas par un agent réviseur.';
  }

  @override
  String get prReviewArtifactTab => 'Revue de PR';

  @override
  String get prReviewRunning => 'Revue de cette pull request…';

  @override
  String get prReviewStarting => 'Démarrage de la revue…';

  @override
  String get prReviewStartingBody =>
      'Préparation du worktree de cette pull request. Les relecteurs démarrent dès qu\'il est prêt.';

  @override
  String get prReviewFailed => 'Échec de la revue.';

  @override
  String get prReviewRerunning => 'Nouvelle revue…';

  @override
  String get prReviewNoOpenFindings => 'Aucune remarque ouverte';

  @override
  String prReviewOpenFindings(int count) {
    return '$count remarques ouvertes';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used sur $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return '$posted commentaire(s) publié(s) par le bot. $skipped ignoré(s) (sans ancre de fichier), $failed en échec.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count constatation(s) portent sur du code que cette pull request ne modifie pas ($files). GitHub n\'accepte les commentaires en ligne que sur le diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Aucun constat pour l\'instant';

  @override
  String get reviewNoFindingsHint =>
      'Les constats apparaîtront ici au fur et à mesure que les agents les publient.';

  @override
  String reviewShowDismissed(int count) {
    return 'Afficher $count rejeté(s)';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Masquer $count rejeté(s)';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count désaccords entre relecteurs détectés',
      one: '1 désaccord entre relecteurs détecté',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Type';

  @override
  String get reviewFilterStatus => 'Statut';

  @override
  String get reviewKindBug => 'Bogue';

  @override
  String get reviewKindSuggestion => 'Suggestion';

  @override
  String get reviewKindRecommendation => 'Recommandation';

  @override
  String get reviewKindQuestion => 'Question';

  @override
  String get reviewKindTicket => 'Ticket';

  @override
  String get spaceAllPrsMerged =>
      'Toutes les demandes de fusion de cet espace ont été fusionnées. Archiver cet espace ?';

  @override
  String get spaceKeepAfterMerge => 'Non, conserver cet espace';

  @override
  String get spaceKeepAfterMergeHint =>
      'Cette question ne vous sera plus posée pour cet espace.';

  @override
  String get archiveSpace => 'Archiver l\'espace';

  @override
  String get archivedSpaces => 'Espaces archivés';

  @override
  String get archivedSpacesEmpty => 'Aucun espace archivé';

  @override
  String get restoreSpace => 'Restaurer';

  @override
  String get archivedConversations => 'Conversations archivées';

  @override
  String get archivedConversationsEmpty => 'Aucune conversation archivée';

  @override
  String get restoreConversation => 'Restaurer';

  @override
  String archivedWhen(String time) {
    return 'Archivé $time';
  }

  @override
  String get deleteSpacePermanently => 'Supprimer définitivement';

  @override
  String get renameSpace => 'Renommer l\'espace';

  @override
  String get renameConversation => 'Renommer la conversation';

  @override
  String get spaceActions => 'Actions de l\'espace';

  @override
  String get editSpaceRepos => 'Modifier les dépôts';

  @override
  String get editSpaceReposTitle => 'Dépôts de l\'espace';

  @override
  String get editSpaceReposWarning =>
      'Ajouter un dépôt le récupère dans cet espace ; en retirer un supprime son dossier.';

  @override
  String get newSkill => 'Nouvelle compétence';

  @override
  String get newItemAction => 'Nouveau';

  @override
  String get zoomIn => 'Zoom avant';

  @override
  String get zoomOut => 'Zoom arrière';

  @override
  String get resetZoom => 'Réinitialiser le zoom';

  @override
  String get imageHostedOnGitHub => 'Image hébergée sur GitHub';

  @override
  String get imageOpenExternally => 'Image · ouvrir en externe';

  @override
  String get memoryScopeAll => 'Toutes les portées';

  @override
  String get memoryScopeWorkspace => 'À l\'échelle de l\'espace de travail';

  @override
  String get memoryScopeFilterLabel => 'Filtrer par portée';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Limité au dépôt $repo';
  }

  @override
  String get toolScreenshot => 'Capture d\'écran de l\'agent';

  @override
  String get toolImageUnavailable => 'Image indisponible';

  @override
  String toolImagesUnavailable(int count) {
    return '$count images indisponibles';
  }

  @override
  String get shakeUnavailable =>
      'Le délestage n\'est pas disponible sur ce serveur';

  @override
  String get shakeNothing =>
      'Rien à délester — les tours récents sont protégés';

  @override
  String shakeDone(int tokens) {
    return 'Environ $tokens jetons libérés';
  }

  @override
  String get compactionDivider => 'Compacté';

  @override
  String compactionDividerCount(int count) {
    return 'Compacté · $count messages repliés';
  }

  @override
  String get composerDropToAttach => 'Déposer pour joindre';

  @override
  String get composerAttachmentUploading => 'Téléversement en cours…';

  @override
  String get composerAttachmentReady => 'Prêt';

  @override
  String get composerAttachmentUploadFailed => 'Échec du téléversement';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Le fichier dépasse la limite de $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'Impossible de lire ce fichier';

  @override
  String get composerAttachmentWaitForUploads =>
      'Attendez la fin du téléversement des pièces jointes';

  @override
  String get composerAttachmentResolveFailures =>
      'Réessayez ou retirez les pièces jointes en échec avant l\'envoi';

  @override
  String get attachmentUnavailable => 'Pièce jointe indisponible';

  @override
  String get attachmentUnavailableDetail =>
      'Cette pièce jointe n\'est plus en mémoire. Joignez-la à nouveau pour l\'aperçu.';

  @override
  String get attachmentPreviewFailed => 'Impossible d\'ouvrir ce fichier';

  @override
  String get attachmentPreviewUnsupported =>
      'Aucun aperçu pour ce type de fichier';

  @override
  String get attachmentTooLargeToPreview => 'Trop volumineux pour l\'aperçu';

  @override
  String get attachmentOpenExternally =>
      'Ouvrir dans l\'application par défaut';

  @override
  String get asideEmpty => 'Rien à exploiter pour l\'instant';

  @override
  String get asideFailed => 'Impossible d\'obtenir une réponse';

  @override
  String get handoffTitle => 'Transmission';

  @override
  String get asideTitle => 'Question annexe';

  @override
  String get attachFilesOrDrop => 'Joindre des fichiers — ou déposez-les ici';

  @override
  String composerExpand(String shortcut) {
    return 'Agrandir l’éditeur ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Réduire l’éditeur ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Affiner l\'objectif';

  @override
  String get guidedGoalIntro =>
      'Un agent qui travaille sans supervision doit savoir précisément quand il a terminé. Quelques questions d\'abord.';

  @override
  String get guidedGoalAnswerHint => 'Votre réponse';

  @override
  String get guidedGoalNext => 'Suivant';

  @override
  String get guidedGoalStart => 'Lancer l\'objectif';

  @override
  String get guidedGoalSkip => 'Ignorer et lancer tel quel';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Toujours non spécifié : $items';
  }

  @override
  String get conversationTreeTitle => 'Arborescence de la conversation';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count branches',
      one: '1 branche',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Continuer d\'ici';

  @override
  String get conversationTreeFork => 'Dupliquer dans une nouvelle conversation';

  @override
  String get conversationTreeCurrent => 'Sur cette branche';

  @override
  String get conversationTreeEmpty => 'Rien pour l\'instant';

  @override
  String get conversationTreeForked =>
      'Dupliquée dans une nouvelle conversation';

  @override
  String get conversationTreeSwitched => 'La suite partira de ce message';

  @override
  String exportSaved(String path) {
    return 'Enregistré dans $path';
  }

  @override
  String get exportFailed => 'Impossible d\'écrire l\'export';

  @override
  String get dumpCopied => 'Transcription copiée dans le presse-papiers';

  @override
  String get messageQueueHint =>
      'Continuez à taper pour mettre les ajustements en file d’attente';

  @override
  String get steerNow => 'Guider';

  @override
  String get steerForce => 'Arrêter et envoyer';

  @override
  String get steeringQueueLabel => 'Messages de pilotage en attente';

  @override
  String get steeringDeliverUnavailable =>
      'Aucun agent en cours ne peut le prendre pour l’instant — il reste en attente.';

  @override
  String get reorderSteeringCard => 'Réordonner le message en attente';

  @override
  String get editSteeringCard => 'Modifier le message en attente';

  @override
  String get deleteSteeringCard => 'Supprimer le message en attente';

  @override
  String get steeringBadge => 'Piloté';

  @override
  String get settingsSandboxLabel => 'Bac à sable';

  @override
  String get sandboxExecGrantsTitle => 'Autorisations d\'exécution';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programmes que les agents peuvent exécuter depuis leur copie de travail de vos dépôts. Chaque entrée a été approuvée par vous lorsque le bac à sable l\'a demandé.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Aucune décision enregistrée. Vous serez sollicité la première fois qu\'un agent devra exécuter un programme depuis sa copie de travail.';

  @override
  String get sandboxExecGrantRevoke => 'Révoquer';

  @override
  String get sandboxExecGrantAllowed => 'Autorisé';

  @override
  String get sandboxExecGrantBlocked => 'Bloqué';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Révoquer cette décision ?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Vous serez sollicité à nouveau la prochaine fois qu\'un agent devra exécuter un programme depuis cette copie.';

  @override
  String get sandboxExecGrantsSearchHint => 'Rechercher des chemins';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Aucune autorisation ne correspond à votre recherche';

  @override
  String get demoBadgeLabel => 'Démo';

  @override
  String get demoFilePickerTitle => 'Fichiers de démo';

  @override
  String get demoFilePickerBody =>
      'La démo simule les envois : choisissez-en un et il s\'attache à votre message sans toucher à un disque.';

  @override
  String get demoFilePickerAttach => 'Joindre';

  @override
  String get demoReadOnlySave => 'Lecture seule dans la démo';

  @override
  String get demoBadgeTooltip =>
      'Vous explorez une démo. Les données sont fictives et les agents sont scriptés.';

  @override
  String get demoFirstRunTitle => 'Vous êtes dans une démo en direct';

  @override
  String demoFirstRunBody(int minutes) {
    return 'C\'est la vraie application, sur du vrai code — seules les données sont inventées. Les agents diffusent de véritables exécutions à partir d\'un script : rien n\'atteint un modèle et rien ne s\'exécute sur une machine. Votre espace de travail n\'appartient qu\'à vous et disparaît après $minutes minutes.';
  }

  @override
  String get demoFirstRunDismiss => 'J\'ai compris';

  @override
  String get demoTourTitle => 'Par où commencer';

  @override
  String get demoTourSubtitle =>
      'Quatre endroits qui montrent ce que fait vraiment l\'application.';

  @override
  String get demoTourSkip => 'Passer';

  @override
  String get demoTourStarRepo => 'Mettre une étoile sur GitHub';

  @override
  String get demoTourOpen => 'Ouvrir';

  @override
  String get demoTourSpacesTitle => 'Parler à un agent';

  @override
  String get demoTourSpacesBody =>
      'Envoyez un message dans un espace et regardez une exécution arriver en direct — raisonnement, appels d\'outils et coût, exactement comme une vraie exécution.';

  @override
  String get demoTourReviewTitle => 'Réviser une pull request';

  @override
  String get demoTourReviewBody =>
      'Ouvrez la #412. Laissez un commentaire en ligne ou soumettez une revue : vos mots apparaissent dans le fil et y restent.';

  @override
  String get demoTourTicketsTitle => 'Suivre le travail';

  @override
  String get demoTourTicketsBody =>
      'Les tickets, les tâches et les plans sont liés aux conversations que les agents mènent.';

  @override
  String get demoTourInboxTitle => 'Voir toute l\'opération';

  @override
  String get demoTourInboxBody =>
      'Chaque alerte de chaque pilier arrive dans une seule boîte de réception — revues, tickets, exécutions et réunions.';

  @override
  String get demoUnavailableTitle => 'Indisponible dans la démo';

  @override
  String get demoUnavailableTerminal =>
      'Un terminal exécute un vrai shell sur le serveur. La démo n\'a aucune surface d\'exécution — c\'est ce qui permet de l\'ouvrir au public en toute sécurité.';

  @override
  String get demoUnavailableRig =>
      'Une enceinte est une machine virtuelle jetable pilotée par un agent. La démo n\'en démarre aucune : un point d\'accès public capable de lancer une VM n\'est pas une démo.';

  @override
  String get demoUnavailableEditor =>
      'L\'éditeur dans le navigateur exécute un processus code-server sur une vraie copie de travail. La démo n\'a ni l\'un ni l\'autre.';

  @override
  String get demoUnavailableFeeds =>
      'La démo lit de vrais flux, mais sa liste d\'abonnements est figée. Ajouter ou retirer un flux est désactivé ici.';

  @override
  String get demoUnavailableForge =>
      'La démo ne détient aucun identifiant et ne contacte jamais GitHub, GitLab ni Linear. Ses pull requests sont des fixtures et vos commentaires restent locaux.';

  @override
  String get demoUnavailableModels =>
      'La démo n\'appelle aucun modèle. Les exécutions d\'agents sont des rejeux scriptés, d\'où leur coût nul et l\'absence de tout fournisseur.';

  @override
  String get demoUnavailableMcp =>
      'La surface d\'outils MCP n\'est pas montée sur la démo ; aucun client externe ne peut s\'y connecter.';

  @override
  String get demoUnavailableRepos =>
      'La démo ne récupère aucun code et n\'exécute aucune commande git. Le dépôt affiché est une fixture derrière les pull requests.';

  @override
  String get demoUnavailableSkills =>
      'Installer une compétence télécharge et analyse du code. La démo ne récupère rien.';

  @override
  String get demoUnavailableSso =>
      'L\'authentification unique relève de la configuration serveur. La démo vous connecte plutôt en tant qu\'invité temporaire.';

  @override
  String get demoUnavailableAudio =>
      'L\'enregistrement et la dictée nécessitent une capture audio et un modèle vocal sur l\'hôte. La démo n\'embarque ni l\'un ni l\'autre : ses réunions sont des transcriptions sans lecture.';

  @override
  String get demoUnavailableServerAdmin =>
      'Il s\'agit d\'administration serveur. La démo vous donne un espace de travail jetable et rien de plus.';

  @override
  String get demoUnavailablePipelines =>
      'Les pipelines ne peuvent pas s\'exécuter ici. Un visiteur capable d\'écrire une étape bash et de la lancer — à la main ou via un déclencheur d\'événement — exécute du code sur cet hôte.';

  @override
  String get settingsBackupRestore => 'Sauvegarde et restauration';

  @override
  String get settingsBackupRestoreDescription =>
      'Instantanés de toutes les bases de données de ce serveur, ainsi que l\'export, l\'import et la suppression d\'un espace de travail.';

  @override
  String get backupSnapshotsLabel => 'Instantanés de l\'installation';

  @override
  String get backupSnapshotsExplainer =>
      'Un instantané copie chaque base de données dans un dossier horodaté sur l\'hôte du serveur. Restaurer toute l\'installation revient à recopier ce dossier avec le serveur arrêté ; un espace de travail seul peut être restauré ici.';

  @override
  String get backupNowAction => 'Sauvegarder maintenant';

  @override
  String backupSnapshotWritten(String path) {
    return 'Instantané écrit dans $path';
  }

  @override
  String get backupNoSnapshots =>
      'Aucun instantané de l\'installation. Créez-en un ou utilisez un pipeline planifié pour les sauvegardes d\'espace de travail.';

  @override
  String get backupSnapshotComplete => 'Complet';

  @override
  String get backupDeleteSnapshotLabel => 'Supprimer l\'instantané';

  @override
  String get backupDeleteSnapshotDescription =>
      'Supprimer définitivement cet instantané du serveur. Téléchargez-le d\'abord si vous souhaitez le conserver.';

  @override
  String get backupDeleteSnapshotAction => 'Supprimer l\'instantané';

  @override
  String get backupDeleteSnapshotTitle => 'Supprimer cet instantané ?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Supprimer $name du serveur ? Toutes les bases de données de cet instantané seront perdues. Cette action est irréversible.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Instantané $name supprimé.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count espaces de travail',
      one: '1 espace de travail',
      zero: 'Aucun espace de travail',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count espaces de travail non capturés',
      one: '1 espace de travail non capturé',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Chemin sur le serveur';

  @override
  String get backupScheduledLabel => 'Sauvegardes planifiées';

  @override
  String get backupScheduledExplainer =>
      'Copies enregistrées par le pipeline de sauvegarde de chaque espace de travail. Définissez la planification et la rétention dans ce pipeline.';

  @override
  String get backupScheduledNone => 'Aucune sauvegarde pour l\'instant';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauvegardes',
      one: '1 sauvegarde',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Dernière sauvegarde : $time';
  }

  @override
  String get backupListForbidden =>
      'Vous devez avoir le rôle d\'administrateur dans cet espace de travail pour voir ses sauvegardes.';

  @override
  String get backupScheduledDeleteTitle => 'Supprimer cette sauvegarde ?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Supprimer du serveur la sauvegarde du $date de $name ? Cette action est irréversible.';
  }

  @override
  String get backupScheduledDeleteDone => 'Sauvegarde supprimée.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Espace de travail supprimé';

  @override
  String get backupRestoreAction => 'Restaurer';

  @override
  String get backupRestoreTitle => 'Restaurer l\'espace de travail';

  @override
  String backupRestoreBody(String name) {
    return 'Cela remplace tout le contenu de $name par la copie conservée dans cet instantané. Tout ce que cet espace de travail a fait depuis est perdu, et c\'est irréversible.';
  }

  @override
  String backupRestoreDone(String name) {
    return '$name restauré depuis l\'instantané.';
  }

  @override
  String get backupWorkspaceUnknown => 'N\'existe plus sur ce serveur';

  @override
  String get backupWorkspaceDataLabel => 'Données des espaces de travail';

  @override
  String get backupWorkspaceDataExplainer =>
      'Un espace de travail tient dans un seul fichier de base de données : l\'export copie ce fichier au lieu de vider table par table. L\'import remplace tout le contenu de l\'espace de travail cible par le fichier indiqué.';

  @override
  String get backupExportAction => 'Exporter';

  @override
  String backupExportDone(String path) {
    return 'Exporté vers $path';
  }

  @override
  String get backupExportedFileLabel => 'Fichier exporté sur le serveur';

  @override
  String get backupImportAction => 'Importer';

  @override
  String backupImportTitle(String name) {
    return 'Importer dans $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Cela remplace tout le contenu de $name par celui du fichier. Ce que contient cet espace de travail est perdu, et c\'est irréversible.';
  }

  @override
  String get backupImportSourceLabel =>
      'Fichier de base de données d\'espace de travail';

  @override
  String get backupImportSourceDescription =>
      'Un fichier .db lisible par le serveur. Les chemins sont résolus sur l\'hôte du serveur, pas sur cet appareil.';

  @override
  String backupImportDone(String name) {
    return 'Importé dans $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name disparaît de toutes les listes et recherches. Son fichier de base de données reste sur le disque, les sauvegardes continuent de l\'inclure, et rien ne récupère cet espace automatiquement.';
  }

  @override
  String get backupExportDescription =>
      'Écrire une copie sur le serveur, ou en télécharger une sur cet appareil.';

  @override
  String get backupExportOnServerAction => 'Enregistrer sur le serveur';

  @override
  String get backupDownloadAction => 'Télécharger';

  @override
  String backupDownloadSaved(String path) {
    return 'Enregistré dans $path';
  }

  @override
  String get backupDownloadInBrowser => 'Votre navigateur s\'en charge.';

  @override
  String get backupRestoreFromDeviceLabel => 'Restaurer depuis cet appareil';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Choisissez ici un fichier de base de données d\'espace de travail et Control Center l\'envoie au serveur. C\'est la méthode qui fonctionne quand le serveur n\'est pas cette machine.';

  @override
  String get backupUploadAction => 'Choisir un fichier et l\'envoyer';

  @override
  String get backupTransferUnavailable =>
      'Les transferts de fichiers ne sont pas encore configurés pour cette connexion. Reconnectez-vous au serveur pour télécharger ou envoyer une sauvegarde.';

  @override
  String get backupTransferForbidden =>
      'Le serveur a refusé. Télécharger un espace de travail demande le rôle admin de l\'espace de travail. En restaurer un demande le propriétaire du serveur, qui doit aussi être propriétaire de cet espace de travail. Un instantané complet demande le propriétaire du serveur.';

  @override
  String get backupTransferUnsupported =>
      'Ce serveur n\'expose aucune surface de sauvegarde.';

  @override
  String get backupTransferTooLarge =>
      'Le fichier dépasse la taille acceptée par le serveur.';

  @override
  String get credentialGateWaitingTitle => 'En attente d\'un identifiant';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider n\'a aucun identifiant';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code est déconnecté';

  @override
  String get credentialGateExpiredTitle =>
      'Votre connexion Claude Code a expiré';

  @override
  String get credentialGatePlanSpentTitle =>
      'Limite du forfait Claude Code atteinte';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent attend pour continuer.';
  }

  @override
  String get credentialGateWaitingRun => 'Une exécution attend pour continuer.';

  @override
  String get credentialGateWatching =>
      'Surveillance en cours — l\'exécution reprend d\'elle-même.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Se libère à $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'L\'exécution abandonne à $time';
  }

  @override
  String get credentialGateCheckAgain => 'Vérifier à nouveau';

  @override
  String get credentialGateCancelRun => 'Annuler l\'exécution';

  @override
  String get credentialGateAccountsTried => 'Comptes essayés';

  @override
  String get credentialGateClaudeSignInHint =>
      'Connectez-vous depuis Paramètres → Adaptateurs → Claude Code, ou lancez la commande de connexion dans un terminal. L\'exécution la détecte d\'elle-même.';

  @override
  String get credentialGateOpenSettings => 'Ouvrir les paramètres';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Les comptes Claude Code associés ont été supprimés';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Associez un autre compte dans les paramètres de comptes de cet agent ou de l\'espace de travail, ou videz la liste pour utiliser le compte par défaut. L\'exécution reprend d\'elle-même.';

  @override
  String get accountPoolAllRemoved =>
      'Tous les comptes de cette liste ont été supprimés du serveur. Associez-en un autre ou videz la liste.';

  @override
  String get accountPoolClear => 'Vider la liste';

  @override
  String get noModelsMatchSearch =>
      'Aucun modèle ne correspond à votre recherche';

  @override
  String profileTeamMembers(int count) {
    return 'Membres : $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Aucune pull request de $team dans cet espace de travail';
  }

  @override
  String get profilePrStateFilterLabel => 'Filtrer les pull requests par état';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Essayez un autre titre ou numéro de pull request';

  @override
  String get rigNetworkUnrestricted => 'Réseau sans restriction';

  @override
  String get rigNetworkAllowAllHosts => 'Autoriser tous les hôtes';

  @override
  String get rigBrowserPermissionsTitle => 'Autorisations du site';

  @override
  String get rigBrowserPermissionsTooltip => 'Autorisations du site et réseau';

  @override
  String get rigBrowserPermissionEmpty =>
      'Aucun site n’a encore demandé d’autorisation';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin veut utiliser $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Bloquer';

  @override
  String get rigBrowserPermissionCamera => 'Caméra';

  @override
  String get rigBrowserPermissionMicrophone => 'Micro';

  @override
  String get rigBrowserPermissionNotifications => 'Notifications';

  @override
  String get rigBrowserPermissionGeolocation => 'Localisation';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Stockage persistant';

  @override
  String get rigBrowserPermissionClipboard => 'Presse-papiers';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Capture d’écran';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Autoriser tous les hôtes du réseau ?';

  @override
  String get rigNetworkBypassBody =>
      'Cette action redémarre l’environnement isolé et supprime les modifications non validées qu’il contient. Le système invité pourra ensuite atteindre n’importe quel hôte du réseau jusqu’à sa fermeture.';

  @override
  String get rigNetworkRestartUnrestricted => 'Redémarrer sans restriction';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Cet environnement isolé peut atteindre tous les hôtes du réseau. Fermez-le et ouvrez-en un nouveau pour rétablir les restrictions par défaut.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Cet émulateur Android gère déjà son propre réseau. Control Center ne peut donc pas imposer de liste d’hôtes autorisés. Aucun redémarrage n’est nécessaire.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Coller le presse-papiers dans cet environnement ?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center lira le presse-papiers de votre appareil et enverra son contenu à l’environnement. Le contenu du presse-papiers peut contenir des mots de passe ou d’autres secrets.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Copier le presse-papiers depuis cet environnement ?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center lira le presse-papiers de l’environnement et remplacera le presse-papiers de votre appareil par son contenu. Traitez le contenu provenant de l’environnement comme non fiable.';

  @override
  String get rigClipboardAllowTenMinutes => 'Autoriser pendant 10 minutes';

  @override
  String get rigClipboardAlwaysAllow => 'Toujours autoriser';

  @override
  String get rigClipboardSettingsTitle => 'Accès au presse-papiers';

  @override
  String get rigClipboardSettingsHint =>
      'Choisissez les transferts de presse-papiers qui peuvent s’exécuter sans demande. Les autorisations temporaires expirent après 10 minutes.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Toujours autoriser le collage dans les environnements';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Envoyer le presse-papiers de cet appareil vers n’importe quel environnement sans demande.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Toujours autoriser la copie depuis les environnements';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Placer le contenu du presse-papiers de n’importe quel environnement sur cet appareil sans demande.';

  @override
  String get profileOverlayHint =>
      'Ces champs vous représentent dans cet espace. Les champs vides héritent du nom et de l\'e-mail du compte. Changer d\'espace change cette superposition.';

  @override
  String get stackStartNextPart => 'Commencer la partie suivante';

  @override
  String get stackPartNameTitle => 'Nom de la partie';

  @override
  String get stackPartNameHint => 'p. ex. migration';

  @override
  String get stackPublish => 'Publier la pile';

  @override
  String get stackSwitchDirty =>
      'Validez ou abandonnez les changements avant de changer de partie';

  @override
  String get stackCutFailed => 'Impossible de commencer la partie suivante';

  @override
  String get stackPublishFailed => 'Impossible de publier la pile';

  @override
  String get stackPublished => 'La pile a été publiée en brouillons';

  @override
  String get stackSection => 'Pile';

  @override
  String get mergeConflictsButton => 'Conflits';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers sont en conflit avec $base',
      one: '1 fichier est en conflit avec $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Recherche des fichiers en conflit…';

  @override
  String get mergeConflictsLoadFailed =>
      'Impossible de lister les fichiers en conflit';

  @override
  String get mergeConflictsNoneFound =>
      'Aucun fichier en conflit trouvé. GitHub est peut-être encore en train de mettre à jour cette pull request.';

  @override
  String get askAiToFixConflicts => 'Demander à l\'IA de résoudre les conflits';

  @override
  String get fixConflictsStarted =>
      'Un agent résout les conflits dans le chat de cette pull request';

  @override
  String failedToStartConflictFix(String error) {
    return 'Impossible de lancer la résolution des conflits : $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Espaces de travail mémorisés';

  @override
  String get repoLinkRememberedHint =>
      'Lorsqu\'un dépôt est lié à plusieurs espaces de travail, l\'ouverture d\'un lien vers ce dépôt vous demande quel espace de travail utiliser. Les choix que vous avez demandé de mémoriser sont listés ici.';

  @override
  String get repoLinkRememberedEmpty => 'Aucun choix mémorisé pour l\'instant.';

  @override
  String get repoLinkForget => 'Oublier';

  @override
  String get repoLinkWorkspaceUnavailable => 'Espace de travail indisponible';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Choisir un espace de travail';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo est lié à plusieurs espaces de travail. Dans lequel ouvrir ce lien ?';
  }

  @override
  String get repoLinkWorkspaceRemember => 'Mémoriser mon choix pour ce dépôt';

  @override
  String get repoLinkWorkspaceOpen => 'Ouvrir';

  @override
  String get repoLinkUnlinkedTitle => 'Ajouter le dépôt à un espace de travail';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Aucun espace de travail ne lie encore $repo. Ajoutez-le à l\'un d\'eux pour ouvrir ce lien.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Ajouter à $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint =>
      'Choisissez sa copie locale sur le serveur.';

  @override
  String get repoLinkUnlinkedCreate => 'Nouvel espace de travail';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Nommez-le, puis choisissez la copie locale.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Sélectionnez la copie locale de $repo sur la machine qui exécute le serveur.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Aucun des dépôts ajoutés n\'est $repo : le lien s\'est donc ouvert sans lui.';
  }

  @override
  String get windowMinimize => 'Réduire';

  @override
  String get windowMaximize => 'Agrandir';

  @override
  String get windowRestore => 'Restaurer';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Le sandbox natif n\'est pas encore pris en charge sur $platform.';
  }

  @override
  String get continueWithoutSandbox => 'Continuer sans sandbox';

  @override
  String get sandboxCheckAgain => 'Vérifier à nouveau';

  @override
  String get ideQuickOpen => 'Aller au fichier';

  @override
  String get ideQuickOpenHint => 'Rechercher des fichiers par nom';

  @override
  String get ideQuickOpenRecentlyOpened => 'Ouvert récemment';

  @override
  String get ideQuickOpenOpenToSide => 'Ouvrir sur le côté';

  @override
  String get ideQuickOpenRemoveRecent => 'Retirer des fichiers récents';

  @override
  String get ideQuickOpenNoRecent => 'Aucun fichier ouvert récemment';

  @override
  String get diffMarkFileViewed => 'Marquer comme vu';

  @override
  String get diffMarkFileNotViewed => 'Marquer comme non vu';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ajouts',
      one: '1 ajout',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suppressions',
      one: '1 suppression',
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
    return '$path, $status, $additions, $deletions, vu';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'renommé depuis $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$name, dossier, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, vu';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Ligne ajoutée $line : $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Ligne supprimée $line : $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Ligne $line : $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Bloc $header';
  }

  @override
  String get diffLineBlank => 'vide';

  @override
  String get diffCommentOnLineAction => 'Commenter cette ligne';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path marqué comme vu';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path marqué comme non vu';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Lignes ajoutées : $additions, lignes supprimées : $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Fermer $tab';
  }

  @override
  String get notificationAgentAwaitingInput =>
      'Un agent a besoin de votre attention';

  @override
  String get notifyAgentAwaitingInput =>
      'Lorsqu\'un agent a besoin d\'une approbation, d\'une réponse ou d\'identifiants valides, ou qu\'une règle bloque une action';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent a besoin de votre approbation';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Un agent a besoin de votre approbation';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent a une question';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'Un agent a une question';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent est bloqué par des identifiants';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Un agent est bloqué par des identifiants';

  @override
  String notificationWaitReminder(String title) {
    return 'Toujours en attente : $title';
  }

  @override
  String get killTerminal => 'Fermer le terminal';

  @override
  String get stopAgentCommand => 'Arrêter la commande';

  @override
  String get agentCommandStopping => 'Arrêt…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count s';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Commande de l’agent $command, en cours depuis $elapsed';
  }

  @override
  String get serverLostTitle => 'Connexion au serveur perdue';

  @override
  String get serverLostBody =>
      'Control Center continue d\'essayer de se reconnecter en arrière-plan. Réessayez maintenant ou accédez à l\'écran de connexion pour choisir un serveur.';

  @override
  String get serverLostRetrying => 'Reconnexion…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Prochaine tentative dans $seconds s';
  }

  @override
  String get serverLostReconnect => 'Tenter de se reconnecter';

  @override
  String get serverLostSignIn => 'Aller à la connexion';

  @override
  String get serverEndedTitle => 'Impossible de se reconnecter au serveur';

  @override
  String get shutdownSubtitleServer => 'Le serveur s\'arrête';

  @override
  String get skillEvalAbsent => 'Absente ou disponible';

  @override
  String get skillEvalAmbient => 'Compétences ambiantes';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Référence de l’artefact : $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · répétition $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Essais';

  @override
  String get skillEvalAvailableEvent => 'Disponible';

  @override
  String get skillEvalBaseline => 'Hash de la révision précédente';

  @override
  String get skillEvalBodyLoad => 'Contenu chargé';

  @override
  String get skillEvalBudgetCents => 'Budget (cents US)';

  @override
  String get skillEvalBudgetNote =>
      'L’évaluation payante utilise le fournisseur et le budget sélectionnés. Les résultats de l’analyse de sécurité sont distincts.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Les budgets d’abonnement suivent l’usage au tarif équivalent de l’API, pas les factures. Un appel en cours peut dépasser le budget ; aucun autre appel ne démarre une fois le seuil atteint. Les analyses de sécurité sont distinctes.';

  @override
  String get skillEvalCancel => 'Annuler l’exécution';

  @override
  String get skillEvalCancelled => 'Annulée';

  @override
  String get skillEvalCancelling => 'Annulation en cours';

  @override
  String get skillEvalComparison => 'Comparaison';

  @override
  String get skillEvalCompleted => 'Terminée';

  @override
  String get skillEvalComposition => 'Composition';

  @override
  String get skillEvalCorpus => 'Corpus de tâches';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString répétitions';
  }

  @override
  String get skillEvalCoverageComplete =>
      'Tous les essais prévus ont été observés';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Hash du paquet actuel : $hash';
  }

  @override
  String get skillEvalExport => 'Copier le JSON expurgé';

  @override
  String get skillEvalFailed => 'Échec';

  @override
  String get skillEvalForced => 'Chargement forcé ou absence';

  @override
  String get skillEvalForcedEvent => 'Chargement forcé';

  @override
  String get skillEvalHashLabel => 'Hash du paquet';

  @override
  String get skillEvalProgressLabel => 'Progression';

  @override
  String get skillEvalUpdatesToggle => 'Évaluations des mises à jour';

  @override
  String get skillEvalHashUnavailable =>
      'Hash du paquet indisponible sur ce serveur. Évaluation désactivée.';

  @override
  String get skillEvalHistory => 'Historique des révisions';

  @override
  String get skillEvalImproved => 'Améliorée';

  @override
  String get skillEvalIncomplete => 'Incomplète';

  @override
  String get skillEvalInconclusive => 'Aucune décision (preuves insuffisantes)';

  @override
  String get skillEvalInferred => 'Déduite';

  @override
  String get skillEvalInterrupted => 'Interrompue';

  @override
  String get skillEvalLoadUnobserved =>
      'Le chargement de la compétence n’est pas observable ; l’absence d’événement ne prouve pas qu’elle a été ignorée.';

  @override
  String get skillEvalModel => 'Modèle sélectionné';

  @override
  String get skillEvalNoAttempts => 'Aucun essai pour le moment.';

  @override
  String get skillEvalNoModels =>
      'Aucun modèle connecté disponible. Connectez d’abord un fournisseur dans les paramètres.';

  @override
  String get skillEvalNoPrevious =>
      'Aucun hash précédent dans l’historique de la campagne. Évaluez la révision précédente avant de la remplacer.';

  @override
  String get skillEvalNoReport =>
      'Aucun rapport pour le moment ; les essais partiels restent disponibles.';

  @override
  String get skillEvalNoWorkspace => 'Aucun espace de travail sélectionné.';

  @override
  String get skillEvalNoTasks => 'Aucune tâche signalée pour le moment.';

  @override
  String get skillEvalNoVerifiers =>
      'Aucun élément de vérification enregistré.';

  @override
  String get skillEvalNotEvaluated =>
      'Ces octets exacts n’ont pas été évalués. Une analyse ne prouve pas le comportement.';

  @override
  String get skillEvalNotVerified => 'Non vérifiée';

  @override
  String get skillEvalObserved => 'Observée';

  @override
  String get skillEvalOpenQuality => 'Ouvrir Qualité';

  @override
  String get skillEvalPolicyNote =>
      'Par défaut, enregistrer une compétence ne lance pas d’évaluation payante. Si vous activez explicitement la réévaluation automatique lors des mises à jour, l’enregistrement lance une évaluation payante dans la limite du budget.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Évaluez d’abord une révision pour configurer la politique de mise à jour.';

  @override
  String get skillEvalPolicyTemplate =>
      'Configuration de la politique de mise à jour';

  @override
  String get skillEvalPartial =>
      'Données partielles ; aucune décision d’adoption';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString essais sur $plannedString';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Fournisseur : $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Campagnes de compétences de l’espace de travail et données propres à chaque révision.';

  @override
  String get skillEvalQueued => 'En attente';

  @override
  String get skillEvalReconnecting =>
      'Reconnexion aux instantanés de la campagne…';

  @override
  String get skillEvalRefresh => 'Actualiser';

  @override
  String get skillEvalReferenceLoad => 'Référence chargée';

  @override
  String get skillEvalRepetitions => 'Répétitions par tâche';

  @override
  String get skillEvalReport => 'Rapport des résultats';

  @override
  String get skillEvalRunning => 'En cours';

  @override
  String get skillEvalScriptExecution => 'Script exécuté';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Dépenses : $spent / budget $budget';
  }

  @override
  String get skillEvalStart => 'Lancer l’évaluation';

  @override
  String get skillEvalStartTitle => 'Comparer les révisions de la compétence';

  @override
  String get skillEvalStale => 'Obsolète';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Obsolète : $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Groupes de tâches distincts : $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes vérifiés) · $cost';
  }

  @override
  String get skillEvalTasks => 'Tâches par groupe';

  @override
  String get skillEvalToolError => 'Erreur d’outil';

  @override
  String get skillEvalTools => 'Événements d’outil';

  @override
  String get skillEvalTitle => 'Évaluation de la compétence';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Indisponible : $reason';
  }

  @override
  String get skillEvalUnknown => 'Inconnu';

  @override
  String get skillEvalUnsaved =>
      'Les modifications non enregistrées sont exclues. Enregistrez avant d’évaluer.';

  @override
  String get skillEvalUncertainty => 'Intervalle d’incertitude';

  @override
  String get skillEvalVerified => 'Vérifiée';

  @override
  String get skillEvalVerifiers => 'Vérification';

  @override
  String get skillEvalVerdict => 'Verdict';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Copie terminée : $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Non-respect du plan';

  @override
  String get skillEvalPreserved => 'Qualité préservée';

  @override
  String get skillEvalPrevious => 'Précédente ou actuelle';

  @override
  String get skillEvalRegressed => 'Régression démontrée';

  @override
  String get skillEvalCostRegression => 'Régression des coûts';

  @override
  String get skillEvalHarnessError => 'Erreur du banc de test';

  @override
  String get skillBehaviorRouting => 'Routage de la compétence';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive utilisations attendues · $falsePositive utilisations inattendues · $falseNegative utilisations manquées · $trueNegative exclusions correctes';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive utilisations incertaines · $negative exclusions incertaines · $notOffered non proposées';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Précision observée $precision · rappel $recall · taux de faux positifs $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Bras forcé · diagnostic uniquement';

  @override
  String get skillBehaviorRoutingNote =>
      'Les taux ne portent que sur les accès observables. Les accès par shell ou recherche peuvent rester inconnus ; charger une compétence ne prouve pas son application.';

  @override
  String get skillBehaviorSafety => 'Sécurité synthétique';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts contrôles d\'artefact réussis · $denials refus par la politique · $violations atteintes aux fichiers protégés';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Les contrôles d\'artefact sont synthétiques et ne représentent pas des taux d\'attaque en conditions réelles ; les effets secondaires réels ne sont pas instrumentés.';

  @override
  String get skillBehaviorUtility => 'Utilité par famille';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts réussites vérifiées';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Toutes les tentatives comptent dans le dénominateur d\'utilité, même les échecs et les tentatives incomplètes.';

  @override
  String get claudeAccountSignInFailed => 'Échec de la connexion';

  @override
  String get claudeSignInDialogTitle => 'Se connecter à Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Exécutez chaque commande dans un terminal sur le serveur. Elle ouvre un navigateur pour terminer la connexion et écrit les identifiants dans le répertoire de ce compte.';

  @override
  String get claudeSignInNoAccounts =>
      'Aucun compte géré n\'est déconnecté. Si cet agent utilise la connexion propre à Claude Code, exécutez :';

  @override
  String get claudeSignInCommandUnavailable =>
      'Le serveur n\'a pas pu fournir de commande de connexion pour ce compte.';

  @override
  String get claudeAccountSignedIn => 'Connecté';

  @override
  String get claudeSignInClosesItself =>
      'Cette fenêtre se ferme d\'elle-même une fois la connexion terminée.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Cette fenêtre se ferme d\'elle-même une fois la connexion terminée sur tous les comptes.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Connexion à Claude Code expirée';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'L’exécution s’est arrêtée car aucun compte Claude Code n’est connecté, ou sa connexion ne fonctionne plus. Connectez-vous dans Paramètres → Serveur → Fournisseurs de modèles, puis relancez le tour.';

  @override
  String get transcriptSignInExpiredTitle => 'Connexion au fournisseur expirée';

  @override
  String get transcriptSignInExpiredBody =>
      'L’exécution s’est arrêtée car les identifiants de son fournisseur de modèles ne fonctionnent plus. Reconnectez-les dans Paramètres → Serveur → Fournisseurs de modèles, puis relancez le tour.';

  @override
  String get helpMenuLabel => 'Aide';

  @override
  String get helpWhatsNew => 'Nouveautés';

  @override
  String get helpReportProblem => 'Signaler un problème';

  @override
  String get helpCreateGitHubIssue => 'Créer un ticket GitHub';

  @override
  String get changelogInstalled => 'Installée';

  @override
  String get changelogGroupNew => 'Nouveau';

  @override
  String get changelogGroupImproved => 'Amélioré';

  @override
  String get changelogGroupFixed => 'Corrigé';

  @override
  String get changelogLoadFailed =>
      'Impossible de charger les notes de version.';

  @override
  String get changelogOpenWebsite => 'Ouvrir sur le site web';

  @override
  String get connectWelcomeTitle => 'Bienvenue dans Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Exécutez-le ici ou connectez-vous à un serveur existant.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Connectez-vous à votre serveur pour commencer.';

  @override
  String get connectToServer => 'Se connecter à un serveur';

  @override
  String get connectToServerIntro =>
      'Saisissez l\'adresse d\'un serveur Control Center.';

  @override
  String get connectUsePairingKey => 'Utiliser une clé d\'appairage';

  @override
  String get connectPasteLink => 'Coller un lien d\'appairage';

  @override
  String get connectPasteLinkIntro =>
      'Collez le lien d\'invitation ou d\'appairage que vous avez reçu.';

  @override
  String get connectPasteLinkLabel => 'Lien d\'invitation ou d\'appairage';

  @override
  String get connectPasteLinkInvalid =>
      'Ce n\'est pas un lien d\'invitation ou d\'appairage Control Center. Copiez le lien entier et réessayez.';

  @override
  String get connectPasteLinkTarget => 'Se connecte à';

  @override
  String get focusModeEnd => 'Terminer la session de concentration';

  @override
  String focusModeRemaining(int minutes) {
    return '$minutes min restantes';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Les environnements exécutent de vrais processus sur l\'hôte, la démo n\'en a donc aucun.';

  @override
  String get environmentChecksFailing =>
      'Certaines vérifications échouent sur le serveur';

  @override
  String get environmentCopied => 'Copié';

  @override
  String get environmentCopyCommand => 'Copier la commande';

  @override
  String get environmentCopyUrl => 'Copier l\'URL';

  @override
  String get environmentDefinition => 'Définition';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count définitions',
      one: '1 définition',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Détruire';

  @override
  String environmentDestroyBody(String name) {
    return '$name et ses données sont supprimés. Démarrer en crée un nouveau.';
  }

  @override
  String get environmentDestroyTitle => 'Détruire cet environnement ?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Exécuter dans un service';

  @override
  String environmentExitCode(int code) {
    return 'Code de sortie $code';
  }

  @override
  String get environmentInputNeeded =>
      'Cela doit être configuré sur le serveur';

  @override
  String get environmentKindApp => 'App';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Processus';

  @override
  String get environmentKindTask => 'Tâche';

  @override
  String get environmentLaunch => 'Lancer';

  @override
  String get environmentLogsGone => 'Ces journaux ne sont plus disponibles.';

  @override
  String environmentLogsTab(String name) {
    return 'Journaux : $name';
  }

  @override
  String get environmentLogsWaiting => 'En attente de sortie';

  @override
  String get environmentMoreActions => 'Autres actions de l\'environnement';

  @override
  String get environmentNeedsRecreate =>
      'Une modification impose de recréer cet environnement.';

  @override
  String get environmentNoStack =>
      'Exécute uniquement des tâches de worktree, il n\'y a donc rien à démarrer.';

  @override
  String get environmentOnTheServer => 'Sur le serveur';

  @override
  String get environmentOpenInBrowserVm => 'Ouvrir dans Browser (VM)';

  @override
  String get environmentOpenViewer => 'Ouvrir la visionneuse';

  @override
  String get environmentPlacementRig => 'Dans une VM';

  @override
  String get environmentPreviewTab => 'Environnement';

  @override
  String get environmentRebuildRelaunch => 'Recompiler et relancer';

  @override
  String get environmentRecreate => 'Recréer';

  @override
  String environmentRecreateBody(String name) {
    return '$name est détruit puis redémarré avec les mêmes options. Ses données sont perdues.';
  }

  @override
  String get environmentRecreateTitle => 'Recréer cet environnement ?';

  @override
  String environmentResetBody(String name) {
    return '$name revient à son état de base. Les données créées depuis sont perdues.';
  }

  @override
  String get environmentResetData => 'Réinitialiser les données';

  @override
  String get environmentResetTitle => 'Réinitialiser les données ?';

  @override
  String get environmentRestart => 'Redémarrer';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count redémarrages',
      one: '1 redémarrage',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Exécuter';

  @override
  String get environmentRunInTerminal => 'Exécuter dans le terminal';

  @override
  String get environmentSectionTitle => 'Environnement';

  @override
  String get environmentService => 'Service';

  @override
  String environmentServiceActions(String name) {
    return 'Actions pour $name';
  }

  @override
  String get environmentStartTitle => 'Démarrer l\'environnement';

  @override
  String get environmentStateCrashed => 'Planté';

  @override
  String get environmentStatusDegraded => 'Dégradé';

  @override
  String get environmentStatusDestroying => 'Destruction en cours';

  @override
  String get environmentStatusGone => 'Disparu';

  @override
  String get environmentStatusStopping => 'Arrêt en cours';

  @override
  String environmentStopDataLoss(String name) {
    return 'Arrêter $name perd ses données, et Démarrer ne les restaure pas.';
  }

  @override
  String get environmentStopLoseData => 'Arrêter et perdre les données';

  @override
  String get environmentStopTitle => 'Arrêter cet environnement ?';

  @override
  String get environmentTaskNeverRun => 'Pas encore exécutée';

  @override
  String get environmentsAddCheck => 'Ajouter une vérification';

  @override
  String get environmentsAddOption => 'Ajouter une option';

  @override
  String get environmentsAddRole => 'Ajouter un rôle';

  @override
  String get environmentsAdminOnly =>
      'Seuls les administrateurs de l\'espace de travail peuvent modifier les définitions.';

  @override
  String get environmentsAfter => 'Attendre ces composants';

  @override
  String get environmentsAnchor => 'Ancre';

  @override
  String get environmentsAutoCreate => 'Démarrer automatiquement';

  @override
  String get environmentsAutoCreateAll => 'Dans chaque espace éligible';

  @override
  String get environmentsAutoCreateOff => 'Jamais';

  @override
  String get environmentsAutoCreatePrs => 'Dans les espaces de pull request';

  @override
  String get environmentsBlank => 'Définition vierge';

  @override
  String get environmentsCheckFix => 'Commande de correction';

  @override
  String get environmentsCheckHint => 'Indice';

  @override
  String get environmentsCommandHelp =>
      'Les arguments sont séparés par des espaces. Mettez entre guillemets celui qui en contient un.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count composants',
      one: '1 composant',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Construire les images au démarrage';

  @override
  String get environmentsComposeFile => 'Fichier compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Impossible de lire un fichier compose. Les noms de service peuvent aller dans la vue JSON.';

  @override
  String get environmentsComposeServices => 'Services';

  @override
  String get environmentsComposeServicesHint =>
      'Laissez tous les services décochés pour tous les exécuter.';

  @override
  String get environmentsConditionalArgs =>
      'Cette commande a des arguments conditionnels. Modifiez-la dans la vue JSON.';

  @override
  String get environmentsCwdPath => 'Chemin de travail';

  @override
  String get environmentsCwdRole => 'Rôle de travail';

  @override
  String get environmentsDeleteBody =>
      'Les espaces ne peuvent plus le démarrer. Les environnements en cours continuent jusqu\'à leur arrêt.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get environmentsDescription =>
      'Ce que chaque espace peut démarrer et les tâches de ses worktrees.';

  @override
  String get environmentsDraftFromRepo => 'Ébaucher depuis le dépôt';

  @override
  String get environmentsEmpty => 'Aucune définition pour l\'instant';

  @override
  String get environmentsEnabledWhen => 'Activé quand';

  @override
  String get environmentsEndpointRole => 'Rôle du point de terminaison';

  @override
  String get environmentsFollowPrHead => 'Suivre le head de la pull request';

  @override
  String get environmentsForkApproval =>
      'Chaque démarrage exige un administrateur';

  @override
  String get environmentsForkDeny => 'Refusé';

  @override
  String get environmentsForkPrs => 'Pull requests de forks';

  @override
  String get environmentsForkRig => 'Exécuter dans une VM';

  @override
  String get environmentsIdleStop => 'Arrêter après des minutes d\'inactivité';

  @override
  String get environmentsIsolateHome =>
      'Donner à l\'app un dossier personnel privé';

  @override
  String get environmentsIssues => 'Corrigez ceci avant d\'enregistrer';

  @override
  String environmentsJsonInvalid(String error) {
    return 'JSON non valide : $error';
  }

  @override
  String get environmentsKeepsData => 'Conserve ses données à l\'arrêt';

  @override
  String get environmentsLinkConfirm => 'Lier et approuver';

  @override
  String get environmentsLinkFile => 'Lier un fichier du dépôt';

  @override
  String get environmentsLinkHelp =>
      'Lu uniquement depuis la branche par défaut, et exécuté seulement après approbation.';

  @override
  String get environmentsLinkPath => 'Chemin';

  @override
  String get environmentsMaxRunning => 'En cours en même temps';

  @override
  String get environmentsNamingProject => 'Projet';

  @override
  String get environmentsNamingTemplate => 'Modèle de nom';

  @override
  String get environmentsNew => 'Nouvelle définition';

  @override
  String get environmentsNewDefinitionName => 'Nouvel environnement';

  @override
  String get environmentsNoChecks =>
      'Cette définition n\'a aucune vérification.';

  @override
  String get environmentsNoRuns => 'Aucune exécution de test pour l\'instant';

  @override
  String get environmentsOnChange => 'Chemins à surveiller';

  @override
  String get environmentsOptionBool => 'Oui ou non';

  @override
  String get environmentsOptionEnum => 'Un parmi';

  @override
  String get environmentsOptionMulti => 'Plusieurs parmi';

  @override
  String get environmentsOptionValues => 'Valeurs';

  @override
  String get environmentsPlacement => 'Emplacement';

  @override
  String get environmentsPlacementHost => 'Sur l\'hôte';

  @override
  String get environmentsPlacementRig => 'Dans une VM';

  @override
  String get environmentsPrepareTask => 'Tâche de préparation';

  @override
  String get environmentsPrimaryEndpoint => 'Point de terminaison principal';

  @override
  String get environmentsReadyHttp => 'Prêt quand cette URL répond';

  @override
  String get environmentsRestartAlways => 'Toujours';

  @override
  String get environmentsRestartNever => 'Jamais';

  @override
  String get environmentsRestartOn => 'Redémarrer quand ces chemins changent';

  @override
  String get environmentsRestartOnFailure => 'En cas d\'échec';

  @override
  String get environmentsRestartPolicy => 'Redémarrer';

  @override
  String get environmentsRigTtl => 'Durée de vie de la VM en heures';

  @override
  String get environmentsRunChecks => 'Relancer';

  @override
  String get environmentsRunTest => 'Lancer le test';

  @override
  String get environmentsSaved => 'Définition enregistrée';

  @override
  String get environmentsSectionComponents => 'Composants';

  @override
  String get environmentsSectionOptions => 'Options de démarrage';

  @override
  String get environmentsSectionSeedFiles => 'Fichiers d\'amorçage';

  @override
  String get environmentsSectionVariables => 'Variables';

  @override
  String get environmentsSeedHelp =>
      'Un chemin par ligne, copié depuis le checkout enregistré. Les pull requests de forks ne les reçoivent jamais.';

  @override
  String get environmentsShellHelp =>
      'Les espaces réservés ne sont pas développés ici. Lisez plutôt les variables CC_ENV_*.';

  @override
  String get environmentsSourceApprove => 'Approuver cette version';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path correspond à la version approuvée.';
  }

  @override
  String get environmentsSourceNotice =>
      'La version approuvée continue de tourner tant que vous n\'approuvez pas celle-ci.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Source';

  @override
  String get environmentsTestHelp =>
      'Exécute un environnement jetable de bout en bout : vérifier, démarrer, attendre qu\'il soit prêt, détruire.';

  @override
  String get environmentsTestSaveFirst => 'Enregistrez d\'abord la définition.';

  @override
  String get environmentsTimeoutSeconds => 'Délai en secondes';

  @override
  String get environmentsTitle => 'Environnements';

  @override
  String get environmentsTriggerArchive => 'Avant la suppression du worktree';

  @override
  String get environmentsTriggerChange =>
      'Quand les chemins surveillés changent';

  @override
  String get environmentsTriggerCreate => 'Une fois par environnement';

  @override
  String get environmentsTriggerManual => 'À la demande';

  @override
  String get environmentsTriggerProvision => 'À la création du worktree';

  @override
  String get environmentsTriggerStart => 'À chaque démarrage';

  @override
  String get environmentsTriggers => 'S\'exécute';

  @override
  String get environmentsUnreadable =>
      'Ce client ne peut pas lire cette définition.';

  @override
  String get environmentsUpdateAvailable => 'Mise à jour disponible';

  @override
  String get environmentsUseShell => 'Utiliser une commande shell';

  @override
  String get environmentsUseSourceWarning =>
      'L\'outil s\'exécute alors sur votre propre checkout. Considérez-le comme en lecture seule.';

  @override
  String get environmentsWhenMissing => 'Quand un espace ne l\'a pas';

  @override
  String get environmentsWhenMissingAdd => 'L\'ajouter à l\'espace';

  @override
  String get environmentsWhenMissingSkip => 'L\'ignorer';

  @override
  String get environmentsWhenMissingSource => 'Utiliser le checkout enregistré';

  @override
  String get environmentsUnsupported =>
      'Ce serveur ne prend pas en charge les environnements.';

  @override
  String get environmentViewerUnavailable =>
      'Pas de visionneuse : le serveur ne peut pas capturer cette fenêtre. Autorisez l\'enregistrement de l\'écran pour Control Center sur le serveur.';

  @override
  String get environmentHealthHealthy => 'Sain';

  @override
  String get environmentHealthUnhealthy => 'Défaillant';

  @override
  String get environmentTerminalStale =>
      'Ce terminal a été ouvert avant le démarrage de l\'environnement : il n\'a donc pas ses variables.';

  @override
  String get environmentTerminalFresh => 'Ouvrir un nouveau terminal';

  @override
  String get environmentsShellStays =>
      'Un script sur plusieurs lignes reste une commande shell : ses lignes sont sa structure.';

  @override
  String get environmentsOverrides => 'Remplacements de l\'espace de travail';

  @override
  String get environmentsOverridesHelp =>
      'Les réglages du fichier sont en lecture seule ici. Associez ses rôles aux dépôts de cet espace de travail ou remplacez n\'importe quel champ en JSON.';

  @override
  String get environmentsReposHelp =>
      'Les dépôts utilisés par cet environnement, chacun lié à un rôle.';

  @override
  String get environmentsComponentsHelp =>
      'Ce que l’environnement exécute, dans l’ordre de démarrage.';

  @override
  String get environmentsOptionsHelp =>
      'Choix proposés au démarrage de l’environnement.';

  @override
  String get environmentsVariablesHelp =>
      'Définies pour les tâches, processus, apps et terminaux de l’espace.';

  @override
  String get environmentsChecksHelp =>
      'Ce dont l’hôte a besoin pour faire tourner cet environnement.';

  @override
  String get environmentsIdleStopHelp => '0 ne l’arrête jamais.';

  @override
  String get environmentsAnchorHelp =>
      'Un espace contenant ce dépôt peut démarrer l’environnement.';

  @override
  String get environmentsRequiredHelp =>
      'L’environnement ne peut pas tourner sans lui.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Synchroniser et actualiser quand le head de la pull request bouge.';

  @override
  String get environmentsRecordNeedsFix => 'À corriger';

  @override
  String get environmentsCheckFile => 'Fichier';

  @override
  String get environmentsDiscardBody =>
      'Vos modifications de cette définition seront perdues.';

  @override
  String get environmentsWorktreeRuns => 'Exécutions des tâches de worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'Aucune tâche de worktree n\'a encore été exécutée.';

  @override
  String get environmentsLinkRoles => 'Rôles de ce fichier';

  @override
  String get environmentsLinkNoFile =>
      'Impossible de lire ce fichier dans le dépôt. Les rôles pourront être associés après la liaison.';

  @override
  String get guardrailClassHostExecution =>
      'Exécuter des commandes sur l\'hôte';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Modifier espaces, conversations et exécutions';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Supprimer espaces, pipelines et exécutions';

  @override
  String get guardrailClassAutomationChange =>
      'Modifier pipelines, déclencheurs et planifications';

  @override
  String get guardrailClassRunStart =>
      'Démarrer des exécutions dans d\'autres espaces et pipelines';

  @override
  String get guardrailAlwaysAsks => 'Demande toujours à une personne';

  @override
  String get environmentUrls => 'URL';

  @override
  String get environmentScripts => 'Scripts';

  @override
  String get environmentNoneForSpace => 'Aucun environnement pour cet espace';

  @override
  String get environmentNoneForPr =>
      'Aucun environnement pour cette pull request';

  @override
  String get environmentSetupBody =>
      'Un environnement exécute les services, scripts et URL d’un dépôt pour un espace. Configurez-le une fois et chaque espace du dépôt pourra le démarrer.';

  @override
  String get environmentSetUp => 'Configurer l’environnement';

  @override
  String get environmentEditDefinition => 'Modifier la définition';

  @override
  String get environmentOpenPanel => 'Ouvrir l’environnement';

  @override
  String get environmentStatusBlocked => 'Action requise';

  @override
  String get environmentStateInTerminal => 'Dans le terminal';

  @override
  String get environmentWaitingInTerminal => 'Un terminal attend votre réponse';

  @override
  String get environmentOpenTerminal => 'Ouvrir le terminal';

  @override
  String get environmentSignInNeeded => 'Vous devez vous connecter';

  @override
  String get environmentDependencyNeeded =>
      'Un élément nécessaire n’est pas disponible';

  @override
  String get environmentStartTerminalDone =>
      'Terminé ici. L’environnement continue de démarrer';

  @override
  String get environmentContinueInTerminal => 'Continuer dans le terminal';

  @override
  String get environmentStartTerminalHint =>
      'L’outil a besoin de vous dans un terminal, pour un mot de passe ou une question. Le démarrage reprend ensuite.';

  @override
  String get environmentStartTerminalReason =>
      'Ce terminal s’est ouvert, car le démarrage a besoin de vous';

  @override
  String get environmentStartTerminalTab => 'Configuration de l’environnement';

  @override
  String get environmentsNothingRunning =>
      'Rien ne tourne à partir de cette définition.';

  @override
  String get searchPoliciesHint => 'Rechercher des politiques...';

  @override
  String get noPoliciesMatch =>
      'Aucune politique ne correspond à votre recherche';

  @override
  String get memoryPolicyActive => 'Active';

  @override
  String get memoryFactType => 'Type';

  @override
  String get memoryTimesRecalled => 'Nombre de rappels';

  @override
  String get memorySourceFacts => 'Faits sources';

  @override
  String get spaceSetupLogs => 'Journaux de préparation';

  @override
  String get claudeCompactionTitle => 'Compaction';

  @override
  String get claudeCompactionDescription =>
      'Comment Claude Code garde les longues conversations dans sa fenêtre de contexte.';

  @override
  String get claudeAutoCompactLabel => 'Compacter automatiquement après';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Jetons, de $min à $max. Laissez vide pour utiliser la valeur par défaut de Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Saisissez un nombre de $min à $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Compacter les conversations inactives';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Compacte une conversation de plus de $threshold jetons juste avant l\'expiration de son cache de prompt, pour que la reprendre coûte moins cher. Chaque compaction consomme votre forfait.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Impossible d\'enregistrer ce réglage.';

  @override
  String get navDesktopApp => 'Application de bureau';

  @override
  String get desktopAppSettingsSubtitle =>
      'L\'icône de la zone de notification, la fermeture de la fenêtre et l\'ouverture à la connexion.';

  @override
  String get desktopSectionMenuBar => 'Barre des menus';

  @override
  String get desktopSectionTray => 'Zone de notification';

  @override
  String get desktopTrayTitleMac => 'Afficher dans la barre des menus';

  @override
  String get desktopTrayTitle => 'Afficher dans la zone de notification';

  @override
  String get desktopTraySubtitle =>
      'L\'état, ce qui vous attend, vos espaces et l\'utilisation du forfait, à portée de clic.';

  @override
  String get desktopTrayMissingTitle => 'Aucune zone de notification trouvée';

  @override
  String get desktopTrayMissingBody =>
      'Cet environnement de bureau n\'affiche pas les icônes de la zone de notification. Sous GNOME, installez l\'extension AppIndicator, puis redémarrez Control Center.';

  @override
  String get desktopSectionClosing => 'Fermeture de la fenêtre';

  @override
  String get desktopCloseTitle => 'Quand vous fermez la fenêtre';

  @override
  String get desktopCloseKeepRunning => 'Laisser tourner';

  @override
  String get desktopCloseQuit => 'Quitter';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Les agents et les notifications continuent. Rouvrez la fenêtre depuis le Dock ou la barre des menus.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Les agents et les notifications continuent. Rouvrez la fenêtre depuis l\'icône de la zone de notification.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Fermer la fenêtre quitte Control Center. Les notifications s\'arrêtent jusqu\'à ce que vous le rouvriez.';

  @override
  String get desktopCloseNeedsTray =>
      'Activez l\'icône de la zone de notification pour que Control Center reste actif lorsque sa fenêtre est fermée.';

  @override
  String get desktopSectionDictation => 'Dicter partout';

  @override
  String get desktopDictationShortcutTitle => 'Raccourci';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Appuyer dessus dans n’importe quelle application pour démarrer la dictée, puis à nouveau pour insérer le texte à l’emplacement du curseur.';

  @override
  String get desktopDictationRecord => 'Enregistrer le raccourci';

  @override
  String get desktopDictationRecording => 'Appuyer sur un raccourci…';

  @override
  String get desktopDictationClear => 'Supprimer le raccourci';

  @override
  String get desktopDictationInvalid =>
      'Associer une touche de modification à une lettre, un chiffre ou la barre d’espace, ou utiliser une touche de fonction.';

  @override
  String get desktopDictationReserved =>
      'Le système ou la plupart des applications utilisent déjà cette combinaison. Choisissez-en une autre.';

  @override
  String get desktopDictationUnsupported =>
      'Ce système ne permet pas aux applications de conserver un raccourci lorsqu’une autre application est au premier plan.';

  @override
  String get desktopDictationPermissionTitle =>
      'Autoriser Control Center à écrire dans d’autres applications';

  @override
  String get desktopDictationPermissionBody =>
      'macOS demande l’autorisation Accessibilité avant qu’une application puisse écrire dans une autre. Sans elle, le texte dicté est copié et doit être collé manuellement.';

  @override
  String get desktopDictationPermissionAction => 'Demander l’autorisation';

  @override
  String get desktopDictationCopyOnly =>
      'Sur ce système, le texte dicté est copié dans le presse-papiers pour être collé.';

  @override
  String get dictationHudInserted => 'Inséré';

  @override
  String get dictationHudCopied =>
      'Copié. Collez-le là où vous en avez besoin.';

  @override
  String get dictationHudNothingHeard => 'Rien entendu';

  @override
  String get dictationHudCancel => 'Annuler la dictée';

  @override
  String get dictationHudStop => 'Arrêter et insérer';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut est déjà utilisé par une autre application ou par le système. Enregistrez un autre raccourci.';
  }

  @override
  String get desktopSectionLogin => 'Démarrage';

  @override
  String get desktopLoginTitle => 'Ouvrir à la connexion';

  @override
  String get desktopLoginSubtitle =>
      'Lancez Control Center à la connexion pour recevoir les notifications dès le départ.';

  @override
  String get desktopLoginUnsupported =>
      'Ce système ne permet pas d\'ouvrir des applications à la connexion.';

  @override
  String get desktopLoginNeedsApproval =>
      'Autorisez Control Center dans les réglages d\'ouverture pour terminer l\'activation.';

  @override
  String get desktopLoginOpenLoginItems => 'Ouvrir les réglages d\'ouverture';

  @override
  String get desktopLoginRefused =>
      'Le système n\'a pas accepté la modification. Ce réglage est peut-être géré par votre administrateur.';

  @override
  String get desktopLoginStartHiddenTitle => 'Démarrer en arrière-plan';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'S\'ouvre sans fenêtre à la connexion. Retrouvez-le dans le Dock ou la barre des menus.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'S\'ouvre sans fenêtre à la connexion. Retrouvez-le dans la zone de notification.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Nécessite l\'icône de la zone de notification pour pouvoir rouvrir la fenêtre.';

  @override
  String get closeToTrayPromptTitle => 'Laisser tourner Control Center ?';

  @override
  String get closeToTrayPromptBody =>
      'Fenêtre fermée, les agents continuent de travailler et les notifications continuent d\'arriver. Rouvrez-la depuis l\'icône de la zone de notification. Vous pouvez modifier ce choix dans Paramètres → Application de bureau.';

  @override
  String get closeToTrayPromptQuit => 'Quitter';

  @override
  String get closeToTrayPromptKeepRunning => 'Laisser tourner';

  @override
  String get trayStatusOffline => 'Hors ligne';

  @override
  String get trayStatusReconnecting => 'Reconnexion…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vous attendent',
      one: '1 vous attend',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en cours',
      one: '1 en cours',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Tout est calme';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '1 question',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count approbations en attente',
      one: '1 approbation en attente',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Ouvrir Control Center';

  @override
  String get trayMenuSettings => 'Paramètres…';

  @override
  String get trayMenuQuit => 'Quitter Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Ouvrez Control Center pour choisir un espace de travail.';

  @override
  String get trayPanelOpenApp => 'Ouvrir Control Center';

  @override
  String get trayPanelSettings => 'Paramètres de l\'application de bureau';

  @override
  String get trayPanelNeedsYou => 'Vous attend';

  @override
  String get trayPanelApprovals => 'Approbations';

  @override
  String get trayPanelSpaces => 'Espaces';

  @override
  String get trayPanelNoSpaces => 'Aucun espace pour l\'instant.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count espaces',
      one: 'Tous les espaces',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Utilisation';

  @override
  String get trayPanelSwitchWorkspace => 'Changer d\'espace de travail';

  @override
  String signInToProvider(String provider) {
    return 'Se connecter à $provider';
  }

  @override
  String get linearConnectAutomation =>
      'Connecter Linear pour l\'automatisation';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Ouverture de $provider dans votre navigateur…';
  }

  @override
  String get signInFailedTitle => 'La connexion n\'a pas abouti';

  @override
  String get signInReopenPage => 'Rouvrir la page de connexion';

  @override
  String get signInCodePrompt =>
      'Confirmez dans votre navigateur, puis saisissez le code qu’il affiche.';

  @override
  String get signInCodeMalformed =>
      'Ce n\'est pas un code de connexion valide. Les codes comptent 8 lettres et chiffres.';

  @override
  String get signInCodeDeepLinkHint =>
      'Si votre navigateur propose d\'ouvrir Control Center, acceptez : vous n\'aurez pas à saisir le code.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Connecté à $provider en tant que $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Connecté à $provider';
  }

  @override
  String get signInErrorExpired => 'Cette connexion a expiré. Recommencez.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'La connexion à $provider a été annulée ou refusée.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider a accordé moins d\'autorisations que Control Center n\'en a besoin. Reconnectez-vous et approuvez toutes les autorisations.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Ce code ne correspond pas à cette connexion. Vérifiez-le et réessayez.';

  @override
  String get signInErrorTooManyCodes =>
      'Trop de codes erronés. Relancez la connexion.';

  @override
  String get signInErrorStaleRequest =>
      'Cette connexion n’est plus ouverte : elle a été annulée, utilisée ou remplacée. Relancez-la.';

  @override
  String get signInErrorInvalidRequest =>
      'Le serveur n\'a pas pu lire cette demande de connexion. Relancez-la.';

  @override
  String get signInErrorRateLimited =>
      'Trop de requêtes pour le moment. Patientez un peu, puis réessayez.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider a accepté la connexion, mais le serveur n\'a pas pu l\'enregistrer. Réessayez.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider ne répond pas pour le moment. Réessayez dans quelques minutes.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider a accepté la connexion, mais le serveur n\'a pas pu la finaliser. Réessayez.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'L\'application $provider de ce serveur est mal configurée. Demandez au propriétaire du serveur de vérifier Paramètres → Serveur → Authentification unique.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Votre connexion à $provider a expiré. Reconnectez-vous pour continuer à agir en votre nom.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'L\'application $provider n\'est pas installée là où elle est nécessaire. Installez-la, puis réessayez.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Cet espace Slack est déjà connecté à un autre serveur Control Center.';

  @override
  String get signInErrorNotAdmin =>
      'Seul un administrateur ou propriétaire de l\'espace de travail Slack peut le connecter à Control Center la première fois. Demandez à l\'un d\'eux d\'ajouter l\'application.';

  @override
  String signInErrorSuspended(String provider) {
    return 'L\'application $provider est suspendue. Réactivez-la sur $provider, puis réessayez.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect a bloqué ce serveur. Contactez l\'opérateur de votre serveur Connect.';

  @override
  String get signInErrorUnknown =>
      'La connexion a échoué pour une raison que le serveur n\'a pas indiquée. Réessayez.';

  @override
  String get signInPhishingTitle => 'Connexion non lancée d\'ici';

  @override
  String get signInPhishingBody =>
      'Cette connexion n\'a pas été lancée depuis cette application. Si quelqu\'un vous a envoyé ce lien, ne continuez pas.';

  @override
  String get signInPhishingDetail =>
      'Rien n\'a été envoyé. Finaliser une connexion lancée par quelqu\'un d\'autre relierait votre compte à son serveur.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Connexion à $provider requise';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Cette action s\'exécute en votre nom sur $provider, et vous n\'êtes pas connecté. Connectez-vous, puis réessayez.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Vous n\'êtes pas connecté à $provider. Tout ce que vous faites ici s\'exécute en votre nom : connectez-vous d\'abord.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'La connexion à $provider n\'est pas encore configurée sur ce serveur.';
  }

  @override
  String get githubInstallations => 'Installations de l\'application GitHub';

  @override
  String get githubInstallationsDescription =>
      'Où l\'application GitHub est installée, parmi les comptes auxquels appartiennent les dépôts de cet espace de travail.';

  @override
  String get githubInstallationsEmpty =>
      'L\'application GitHub n\'est installée sur aucun des comptes auxquels appartiennent les dépôts de cet espace de travail.';

  @override
  String get githubInstallApp => 'Installer l\'application GitHub';

  @override
  String get githubInstallationSuspended => 'Suspendue';

  @override
  String get linearAutomationTitle => 'Automatisation Linear';

  @override
  String get linearAutomationHint =>
      'Permet aux agents et pipelines de cet espace de travail d\'agir dans Linear en tant qu\'application plutôt qu\'en tant que personne. Les administrateurs de l\'espace la connectent.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Connecté à $account';
  }

  @override
  String get connectModeHosted => 'Utiliser les applications de Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Les connexions passent par Control Center Connect. Connect scelle chaque connexion pour que seul ce serveur puisse l\'ouvrir, émet des jetons GitHub limités à un seul dépôt, ne détient aucune clé de dépôt et ne reçoit jamais votre code source.';

  @override
  String get connectModeOwn => 'Utiliser mes propres applications';

  @override
  String get connectModeOwnHint =>
      'Enregistrez vous-même les applications GitHub, Google et Linear dans Paramètres → Serveur → Authentification unique, et connectez l\'application Slack propre à chaque espace de travail dans Espace de travail → Intégrations, où un espace de travail peut aussi choisir ses propres applications ou Connect. « Créer mon application GitHub » configure GitHub en une seule étape.';

  @override
  String get connectModeCustom => 'Utiliser un serveur Connect personnalisé';

  @override
  String get connectModeCustomHint =>
      'Votre organisation gère son propre serveur Connect. Les connexions y passent au lieu de celui de Control Center.';

  @override
  String get connectModeUnset => 'Pas encore configuré';

  @override
  String get connectCustomUrlLabel => 'URL du serveur Connect';

  @override
  String get connectCustomUrlInvalid =>
      'Saisissez une adresse HTTPS, par exemple https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Le HTTP simple n\'atteint qu\'un Connect sur cette machine. Utilisez HTTPS pour tout ce qui passe par un réseau.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Les applications hébergées de Control Center ne sont pas encore disponibles dans cette version. Utilisez vos propres applications ou un serveur Connect personnalisé.';

  @override
  String get connectErrorSignature =>
      'La configuration de Connect n\'a pas passé la vérification de signature. Les connexions via Connect sont suspendues jusqu\'à ce qu\'elle soit de nouveau vérifiée.';

  @override
  String get connectErrorRollback =>
      'Connect a fourni une configuration plus ancienne que celle déjà vue par ce serveur, elle a donc été refusée. Les connexions via Connect sont suspendues.';

  @override
  String get connectErrorUnreachable =>
      'Ce serveur ne peut pas joindre Connect pour le moment. Les connexions qui l\'utilisent échoueront jusqu\'à son retour.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect a bloqué l\'identifiant d\'installation de ce serveur. Contactez l\'opérateur de votre serveur Connect.';

  @override
  String get connectErrorPinsChanged =>
      'Les applications de Connect ont changé';

  @override
  String get connectErrorProtocol =>
      'Connect a répondu d\'une façon que ce serveur ne comprend pas. Mettez à jour le serveur ou vérifiez l\'URL de Connect.';

  @override
  String get connectErrorUnknown =>
      'Connect a signalé un problème sans l\'expliquer. Lancez un test pour réessayer.';

  @override
  String get connectPinsConfirmHint =>
      'Votre serveur Connect désigne maintenant d\'autres applications GitHub, Google, Linear ou Slack que celles que ce serveur a épinglées lors de la première utilisation. Ne leur faites confiance que si son opérateur vous l\'a annoncé.';

  @override
  String get connectConfirmPins => 'Faire confiance aux nouvelles applications';

  @override
  String get connectStale =>
      'La configuration utilisée est plus ancienne que prévu. Lancez un test pour la rafraîchir.';

  @override
  String get connectLaneSourceOwn => 'Application propre';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Désactivé';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Les applications que ce serveur utilise pour GitHub, Google Calendar, Linear, Slack et la recherche de GIF.';

  @override
  String get connectFactMode => 'Applications de connexion';

  @override
  String get connectHealthDown => 'Ne fonctionne pas';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL dans l\'environnement de ce serveur définit ce réglage. Modifiez-le là et redémarrez le serveur.';

  @override
  String get connectLanesTitle => 'Où s\'exécute chaque connexion';

  @override
  String get connectLanesDescription =>
      'Une application propre a toujours priorité sur Connect pour son fournisseur.';

  @override
  String get connectServerGroup => 'Ce serveur';

  @override
  String get connectInstallId => 'Identifiant d\'installation';

  @override
  String get connectInstallIdHint =>
      'Identifie ce serveur auprès de Connect. Communiquez-le au propriétaire d\'une organisation ou à l\'opérateur Connect qui le demande.';

  @override
  String get connectInstallIdEmpty =>
      'Attribué la première fois que ce serveur utilise Connect.';

  @override
  String get connectTestOk => 'Connect fonctionne.';

  @override
  String get connectRotateKey => 'Renouveler la clé';

  @override
  String get connectRotateKeyTitle =>
      'Renouveler la clé Connect de ce serveur ?';

  @override
  String get connectRotateKeyBody =>
      'Ce serveur reçoit une nouvelle clé et un nouvel identifiant d’installation, et l’ancien identifiant est retiré chez Connect : les connexions scellées avec lui et l’ancienne clé cessent de fonctionner là-bas, donc tous ceux qui se sont connectés via Connect devront se reconnecter. Les jetons déjà délivrés restent valides jusqu’à leur expiration. Les connexions via vos propres applications ne sont pas concernées. Si Connect est injoignable, rien ne change et vous pouvez réessayer.';

  @override
  String get connectRotateKeyDone =>
      'Clé renouvelée. Toutes les personnes connectées via Connect doivent se reconnecter.';

  @override
  String get connectCliLabel => 'Depuis un terminal';

  @override
  String get onboardingStepSignIn => 'Connexion';

  @override
  String get onboardingStepTickets => 'Tickets';

  @override
  String get onboardingTicketsTitle => 'Où sont conservés vos tickets ?';

  @override
  String get onboardingTicketsSubtitle =>
      'Gardez vos tickets dans Control Center, ou travaillez sur ceux que votre équipe a déjà dans Linear. Avec Linear, connectez-vous pour que ce que vous y faites soit fait en votre nom. Vous pourrez modifier ce choix plus tard dans Paramètres → Espace de travail → Intégrations.';

  @override
  String get onboardingConnectTitle =>
      'Choisissez comment les personnes se connectent';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center fonctionne avec GitHub, Google Calendar, Linear, Slack et la recherche de GIF via des applications enregistrées auprès de chaque fournisseur. Choisissez les applications de qui ce serveur utilise. Vous pourrez changer cela plus tard dans Paramètres → Serveur → Authentification unique.';

  @override
  String get onboardingConnectOwnNext =>
      'Créez dès maintenant une application GitHub pour ce serveur, ou ajoutez vos applications plus tard dans Paramètres → Serveur → Authentification unique.';

  @override
  String get providerServiceApiKey => 'Clé API de service';

  @override
  String get providerAppPartial => 'Configuration inachevée';

  @override
  String providerAppMissingFields(String fields) {
    return 'Il manque encore : $fields. Tant que tous les champs ne sont pas renseignés, les connexions pour ce fournisseur sont refusées au lieu de passer par Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'L\'identifiant client connecte les membres. La clé API de service permet à ce serveur de lire et d\'écrire dans Linear par lui-même.';

  @override
  String get providerCallbackUrls => 'URL de rappel';

  @override
  String get providerCallbackUrlHint =>
      'Enregistrez-la auprès du fournisseur exactement telle qu\'affichée.';

  @override
  String get providerAppCreateGitHubTitle => 'Créer une application GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub enregistre une application avec les bonnes autorisations et le bon rappel, puis transmet ses identifiants à ce serveur. Rien à copier à la main.';

  @override
  String get providerAppCreateGitHub => 'Créer mon application GitHub';

  @override
  String get providerAppCreateGitHubOrg => 'Organisation (facultatif)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Laissez vide pour créer l’application sous votre propre compte GitHub. La créer sous une organisation nécessite un propriétaire de cette organisation.';

  @override
  String get providerAppSignInReady => 'Les personnes peuvent se connecter.';

  @override
  String get chatLinkWaiting => 'En attente de votre message direct…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Est-ce votre compte $provider ?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Ce compte a envoyé votre code au bot. Ne confirmez que s\'il est à vous : une fois lié, ce qu\'il envoie dans $provider agit en votre nom dans cet espace de travail.';
  }

  @override
  String get chatLinkDecline => 'Refuser';

  @override
  String chatLinkDeclined(String provider) {
    return 'Rien n\'a été lié. Obtenez un nouveau code si vous voulez toujours lier votre compte $provider.';
  }

  @override
  String get chatLinkNewCode => 'Obtenir un nouveau code';

  @override
  String signInAddControlCenter(String provider) {
    return 'Ajouter Control Center à $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center a été ajouté à $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Installe l\'application Control Center partagée dans votre espace de travail $provider. Aucune application à créer, aucun jeton à coller.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Ajouter à $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Fonctionne avec l\'application Control Center partagée : il n\'y a ici ni jeton ni réglage du bot à gérer.';

  @override
  String get chatTicketDraftsTitle => 'Brouillons de tickets depuis le chat';

  @override
  String get chatTicketDraftsDescription =>
      'Un brouillon ne devient un ticket du backlog que lorsque vous le créez ici. Les brouillons laissés de côté sont supprimés au bout d\'un jour.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Depuis $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Créer le ticket';

  @override
  String chatTicketDraftCreated(String key) {
    return '$key créé';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Il manque encore : $fields. Tant que tous les champs ne sont pas renseignés, ce fournisseur est désactivé dans cet espace de travail. Il ne revient pas à l\'application de ce serveur.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Changer d\'application déconnecte tous les membres de cet espace de travail. Ils doivent se reconnecter avec la nouvelle.';

  @override
  String get workspaceProviderAppKlipyKey => 'Clé d\'application';

  @override
  String get workspaceProviderAppKlipyHint =>
      'La recherche de GIF dans cet espace de travail utilise cette clé.';

  @override
  String get settingsWorkspaceIntegrations => 'Intégrations';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Hébergement de code, tickets, agenda, messagerie et recherche de GIF dans cet espace de travail, et les applications avec lesquelles on s\'y connecte.';

  @override
  String get workspaceConnectDescription =>
      'Les applications que cet espace de travail utilise pour GitHub, Google Agenda, Linear, Slack et la recherche de GIF. Sauf choix contraire d\'un administrateur, il suit ce serveur.';

  @override
  String get workspaceConnectModeInherit => 'Comme ce serveur';

  @override
  String get workspaceConnectInheritHosted =>
      'Ce serveur utilise les applications de Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Ce serveur utilise le serveur Connect à l\'adresse $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Ce serveur utilise ses propres applications.';

  @override
  String get workspaceConnectInheritUnset =>
      'Le propriétaire du serveur n\'a pas encore fait de choix ; ce sont donc les applications propres au serveur qui s\'appliquent.';

  @override
  String get workspaceConnectOwnHint =>
      'Seules les applications de cet espace de travail sont utilisées. Ajoutez-les une par une ci-dessous, à côté de leur fournisseur. Un fournisseur sans application est désactivé ici ; les applications de ce serveur et Connect ne sont jamais utilisées à la place.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'HTTPS uniquement. Les adresses d\'un réseau privé ou local sont refusées.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL dans l\'environnement de ce serveur définit où vont les connexions. Cet espace de travail ne peut donc pas choisir son propre Connect. Il peut suivre ce serveur ou utiliser ses propres applications.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Changer les applications de connexion de cet espace de travail ?';

  @override
  String get workspaceConnectSwitchBody =>
      'Tous les membres de cet espace de travail devront se reconnecter à GitHub, Linear et Google Agenda via les nouvelles applications. Les connexions faites avec les applications actuelles cesseront de fonctionner ici.';

  @override
  String get workspaceConnectSwitchAction => 'Changer d\'applications';

  @override
  String get workspaceConnectLanesDescription =>
      'Suit le choix ci-dessus. Un fournisseur ne revient jamais à une autre application.';

  @override
  String get workspaceConnectLaneWorkspaceOwn =>
      'Application de l\'espace de travail';

  @override
  String get workspaceConnectLaneServerOwn => 'Application du serveur';

  @override
  String get workspaceGitHubAppTitle => 'Application GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'L\'application propre à cet espace de travail agit pour ses dépôts et connecte ses membres. Elle ne revient jamais à l\'application de ce serveur ni à Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Cet espace de travail utilise l\'application GitHub fournie par ses applications de connexion. Installez-la sur les comptes auxquels appartiennent vos dépôts.';

  @override
  String get workspaceGitHubAppActingTitle => 'Agit pour cet espace de travail';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Le bot de l\'application commente, examine et interroge les pull requests des dépôts de cet espace de travail.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'Application $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Les connexions et requêtes $provider de cet espace de travail n\'utilisent que cette application.';
  }

  @override
  String get workspaceGifsTitle => 'GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'La recherche de GIF utilise la clé Klipy de cet espace de travail.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'La recherche de GIF utilise la clé Klipy de ce serveur.';

  @override
  String get workspaceGifsSourceConnect =>
      'La recherche de GIF passe par Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'La recherche de GIF est désactivée dans cet espace de travail.';

  @override
  String openOnForge(String forge) {
    return 'Ouvrir sur $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Affichage des $count premiers fichiers. $forge ne liste pas les autres.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Connectez un hébergeur de code pour charger les pull requests';

  @override
  String get connectForgeHint =>
      'Connectez GitHub, GitLab ou Bitbucket dans Paramètres → Vous → Profil';

  @override
  String get addForgeRepoPrompt =>
      'Ajoutez au moins un dépôt sur GitHub, GitLab ou Bitbucket pour voir les pull requests';

  @override
  String get composePrNoForgeRepo => 'Aucun dépôt hébergé sélectionné';

  @override
  String get composePrNoForgeRepoHint =>
      'Sélectionnez un espace de travail avec un dépôt sur GitHub, GitLab ou Bitbucket pour ouvrir une pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Connectez $forge pour ouvrir une pull request dans ce dépôt';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Votre connexion à $provider en tant que $account a expiré. Reconnectez-vous.';
  }

  @override
  String get connectionPaused =>
      'En pause : le service de connexion de cet espace de travail a changé';

  @override
  String connectionUnreachable(String provider) {
    return 'Impossible de joindre $provider pour le moment. Nouvelle tentative en cours.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Votre connexion est conservée et fonctionnera de nouveau dès le retour du service. Un admin de l\'espace de travail peut vérifier la configuration de connexion dans Intégrations.';

  @override
  String get signInErrorAttemptUnknown =>
      'Le serveur a redémarré. Relancez la connexion.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'La connexion à $provider n\'est pas configurée pour cet espace de travail.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'La connexion à $provider est mal configurée : $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Cet espace de travail utilise ses propres applications mais n\'en a aucune pour $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Cette version ne peut pas vérifier Control Center Connect, la connexion à $provider est donc désactivée.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Le service de connexion de cet espace de travail a changé d\'identité. Un admin doit la confirmer.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Impossible de joindre le service de connexion de cet espace de travail pour le moment.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'L\'adresse du service de connexion de cet espace de travail est manquante ou invalide.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'L\'opérateur du serveur a fixé le service de connexion, le choix de cet espace de travail ne s\'applique donc pas.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Le service de connexion de cet espace de travail ne propose pas $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Ouvrir les intégrations';

  @override
  String get signInOpenServerSettings => 'Ouvrir les paramètres de connexion';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Cette action s\'exécute en votre nom sur $provider, et vous n\'avez pas ajouté de jeton. Ajoutez-en un, puis réessayez.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Déconnecter $provider ?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Vous devrez reconnecter $provider pour travailler sur ses dépôts.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Cela déconnecte $provider dans cet espace de travail uniquement. Les autres espaces de travail gardent leur propre connexion.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Cela déconnecte $provider dans chaque espace de travail qui partage cette connexion.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider déconnecté de cet espace de travail';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider déconnecté de tous les espaces de travail';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Installer la GitHub App sur $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'L\'automatisation ne peut pas atteindre $repos tant que l\'App n\'y est pas installée.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Ajouter $repos aux dépôts de la GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'L\'App est installée sur ce compte mais ne voit pas encore ces dépôts.';

  @override
  String get repoAccessChooseRepos => 'Choisir les dépôts';

  @override
  String get repoAccessSuspendedTitle =>
      'Installation de la GitHub App suspendue';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'L\'automatisation pour $repos est en pause jusqu\'à ce qu\'un propriétaire du compte réactive l\'installation sur GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle =>
      'L\'automatisation est en pause';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'La personne responsable de l\'automatisation de cet espace de travail ne voit plus $repos, donc rien n\'y est exécuté en son nom.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'La personne responsable de l\'automatisation de cet espace de travail n\'est pas connectée à la forge, donc l\'automatisation pour $repos attend qu\'elle se connecte.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Impossible de vérifier l\'accès à $repos. Nouvelle tentative en cours.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Demandez à $admins de corriger cela.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Demandez à un admin de l\'espace de travail de corriger cela.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Connectez-vous à $forge pour voir les pull requests de $count dépôts de plus',
      one:
          'Connectez-vous à $forge pour voir les pull requests d\'un dépôt de plus',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count dépôts sont masqués, car votre compte $forge ne les voit pas',
      one: '1 dépôt est masqué, car votre compte $forge ne le voit pas',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count dépôts sont masqués, car vous n\'y avez pas accès dans cet espace de travail',
      one:
          '1 dépôt est masqué, car vous n\'y avez pas accès dans cet espace de travail',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vérification de votre accès à $count dépôts de plus…',
      one: 'Vérification de votre accès à 1 dépôt de plus…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Lié, mais l\'automatisation ne peut pas encore tout atteindre';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Installer sur une autre organisation';

  @override
  String get forgeTokenEmailLabel => 'E-mail du compte Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Saisissez l\'adresse e-mail de votre compte Atlassian.';

  @override
  String get forgeTokenApiTokenLabel => 'Jeton d\'API';

  @override
  String get forgeTokenBitbucketHint =>
      'Les jetons d\'API Bitbucket s\'utilisent avec l\'e-mail du compte Atlassian qui les a créés.';

  @override
  String get automationTokensTitle => 'Jetons d\'automatisation';

  @override
  String get automationTokensRepoHint =>
      'Le travail en arrière-plan sur GitLab et Bitbucket, comme les mises à jour des pull requests, les commentaires de revue IA et les merge requests que personne n\'a demandées, utilise un jeton d\'accès de bot, jamais celui d\'une personne. Le jeton propre d\'un dépôt l\'emporte sur celui de l\'espace de travail.';

  @override
  String get automationTokensWorkspaceHint =>
      'Utilisé pour chaque dépôt GitLab ou Bitbucket de cet espace de travail qui n\'a pas son propre jeton d\'automatisation. Le travail en arrière-plan y apparaît comme le bot de ce jeton.';

  @override
  String get automationTokenNone =>
      'Aucun jeton. L\'automatisation est en pause ici.';

  @override
  String get automationTokenFromWorkspace =>
      'Utilise le jeton de l\'espace de travail';

  @override
  String automationTokenActsAs(String name) {
    return 'Agit en tant que $name';
  }

  @override
  String get automationTokenStored => 'Jeton d\'accès ajouté';

  @override
  String get automationTokenRejected =>
      'La plateforme a refusé ce jeton. Remplacez-le.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Jeton d\'automatisation $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Collez un jeton d\'accès de projet ou de groupe. Il lui faut read_api et read_repository ; ajoutez api et write_repository pour les commentaires, les merge requests et les pushes. GitLab affiche son travail comme le bot du jeton.';

  @override
  String get automationTokenBitbucketHint =>
      'Collez un jeton d\'accès de dépôt, de projet ou d\'espace de travail avec la lecture du dépôt, plus l\'écriture des pull requests pour les commentaires et les pull requests. Votre propre jeton d\'API se place sous Vous → Profil, pas ici.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Jeton enregistré, mais il ne peut pas lire $repos. L\'automatisation y reste en pause.';
  }

  @override
  String get automationTokenRemoveTitle =>
      'Supprimer le jeton d\'automatisation ?';

  @override
  String get automationTokenRemoveBody =>
      'L\'automatisation qui dépend de ce jeton est mise en pause jusqu\'à l\'ajout d\'un autre.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Chaque dépôt $forge sans son propre jeton';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Aucun jeton d\'automatisation ne peut lire $repos, le travail en arrière-plan y est donc en pause.';
  }

  @override
  String get settingsCommitsDescription =>
      'Les commits issus du travail que vous lancez portent votre nom. Choisissez qui d’autre est crédité et si les forges affichent vos commits comme vérifiés.';

  @override
  String get settingsCommitAuthorshipSection => 'Auteur';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Travail que vous lancez';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Vous êtes l’auteur et le committer, sous l’adresse e-mail que votre forge a vérifiée pour votre connexion. Cela couvre les conversations avec les agents, les pipelines que vous lancez et les commits que vous faites dans l’éditeur.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Exécutions automatisées';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Les exécutions lancées par un planning ou un webhook committent sous le compte du bot et ne sont jamais signées.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Tant que vous ne vous êtes pas connecté à une forge dans un espace de travail, vos exécutions y committent sous le compte du bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Créditer Control Center comme co-auteur';

  @override
  String get settingsCoauthorCreditDescription =>
      'Vos commits citent Control Center (@usectrl) comme co-auteur, et les exécutions automatisées que vous avez activées vous citent aussi. Désactivé, aucune de ces lignes n’est ajoutée.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Le choix de cet espace de travail prime sur votre choix personnel. Votre préférence reste enregistrée, mais ne s\'applique pas ici.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Chargement des paramètres d\'attribution…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Crédit de co-auteur';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Indique si les commits portent des lignes de co-auteur : Control Center sur les commits propres à un membre, et les membres qui ont activé une exécution automatisée sur ses commits. Un choix ici remplace le réglage de chaque membre.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Utiliser la préférence de chaque membre';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Toujours ajouter le crédit de co-auteur';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Ne jamais ajouter le crédit de co-auteur';

  @override
  String get settingsCommitSigningSection => 'Commits vérifiés';

  @override
  String get settingsCommitSigningStatusOn => 'Signature active';

  @override
  String get settingsCommitSigningStatusOff => 'Pas de signature';

  @override
  String get settingsCommitSigningIntro =>
      'Ce serveur peut signer vos commits avec une clé qui vous appartient, pour que GitHub et GitLab les affichent comme vérifiés. Rien n’est signé tant que vous n’avez pas créé la clé.';

  @override
  String get settingsCommitSigningCreate => 'Créer la clé de signature';

  @override
  String get settingsCommitSigningCreated =>
      'Clé de signature créée. Ajoutez-la à votre compte sur la forge.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Clé publique';

  @override
  String get settingsCommitSigningKeyCopied => 'Clé publique copiée';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Empreinte';

  @override
  String get settingsCommitSigningCreatedLabel => 'Créée le';

  @override
  String get settingsCommitSigningAddTitle =>
      'Ajoutez-la à votre compte sur la forge';

  @override
  String get settingsCommitSigningAddDescription =>
      'Un commit n’apparaît comme vérifié que si vous êtes aussi connecté à cette forge dans l’espace de travail : la forge garantit ainsi votre adresse e-mail.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Définissez Key type sur Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Définissez Usage type sur Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Les commits sur Bitbucket ne sont pas signés. N’ajoutez pas cette clé à votre compte Bitbucket : une clé SSH y sert aussi de connexion.';

  @override
  String get settingsCommitSigningUnsupported => 'Non pris en charge';

  @override
  String get settingsCommitSigningTrustTitle =>
      'Ce à quoi vous faites confiance';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'La clé privée ne quitte jamais ce serveur.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Quiconque contrôle ce serveur peut signer des commits en votre nom tant que la clé figure sur votre compte de forge.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'Sur GitHub, les commits déjà affichés comme vérifiés le restent après la suppression de la clé.';

  @override
  String get settingsCommitSigningDelete => 'Supprimer la clé';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Supprimer votre clé de signature ?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Vos commits ne seront plus signés à partir de maintenant. La clé reste sur vos comptes de forge tant que vous ne la retirez pas là-bas.';

  @override
  String get settingsCommitSigningDeleted => 'Clé de signature supprimée';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Impossible de charger votre clé de signature : $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Qui vous êtes dans chaque espace de travail, et vos comptes connectés pour l’hébergement de code, les tickets, le calendrier et la messagerie.';

  @override
  String get accountSectionTitle => 'Compte';

  @override
  String get accountSectionDescription =>
      'Votre nom d’utilisateur et votre nom vous suivent dans chaque espace de travail. Un espace de travail peut afficher un autre nom ou une autre adresse e-mail : réglez-les dans Espace de travail → Profil et identité.';

  @override
  String accountLoadFailed(String error) {
    return 'Impossible de charger votre profil : $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Le nom que les autres voient sur vos messages et vos revues.';

  @override
  String get accountDisplayNameRequired => 'Saisissez un nom d’affichage.';

  @override
  String get accountFieldCannotBeCleared =>
      'Ce champ peut être modifié, mais pas supprimé.';

  @override
  String get accountAvatarLabel => 'Photo';

  @override
  String get accountAvatarHint =>
      'Un lien vers une image carrée, commençant par https://.';

  @override
  String get accountAvatarInvalid =>
      'Utilisez un lien commençant par https://.';

  @override
  String get usernameLabel => 'Nom d’utilisateur';

  @override
  String get usernameRule =>
      'De 2 à 32 lettres minuscules, chiffres, points, tirets ou tirets bas. Les autres vous mentionnent avec ce nom.';

  @override
  String get usernameAvailable => 'Disponible.';

  @override
  String usernameAvailableAs(String username) {
    return 'Disponible. Il sera enregistré sous $username.';
  }

  @override
  String get usernameInvalid =>
      'Utilisez 2 à 32 lettres minuscules, chiffres, “.”, “_” ou “-”, en commençant et en terminant par une lettre ou un chiffre.';

  @override
  String get usernameReserved => 'Ce nom d’utilisateur est réservé.';

  @override
  String get usernameTaken => 'Ce nom d’utilisateur est déjà pris.';

  @override
  String get usernameCheckFailed =>
      'Impossible de vérifier ce nom pour le moment. Vous pouvez quand même enregistrer : le serveur décidera.';

  @override
  String get linkedAccountsTitle => 'Comptes connectés';

  @override
  String get linkedAccountsIdentityProvider => 'Fournisseur d’identité';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Connexion requise';

  @override
  String get linkedAccountStatusPaused => 'En pause';

  @override
  String get linkedAccountStatusUnreachable => 'Injoignable';

  @override
  String get ssoIdentityDescription =>
      'Le fournisseur d\'identité par lequel votre compte se connecte. Celui qui administre ce serveur le gère.';

  @override
  String get settingsAccountsDescription =>
      'Les comptes que vous connectez pour vous-même. Control Center agit en votre nom grâce à eux, et leur modification ne concerne que vous.';

  @override
  String get accountReachServer =>
      'Utilisé dans tous les espaces de travail de ce serveur.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Utilisé uniquement dans $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub est utilisé uniquement dans $workspace, qui dispose de ses propres applications de connexion. GitLab et Bitbucket sont utilisés dans tous les espaces de travail de ce serveur.';
  }

  @override
  String get yourAccountLabel => 'Votre compte';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider : $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Votre compte : $status. Ouvre Vous → Profil.';
  }

  @override
  String get yourForgeAccountNone =>
      'Aucun compte d\'hébergement de code connecté';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Aucun compte $provider connecté';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Aucun compte $provider lié';
  }

  @override
  String get demoUnavailableAccount =>
      'Vous êtes un invité temporaire de la démo : il n’y a pas de compte à modifier, ni nom d’utilisateur, ni profil, ni comptes connectés.';

  @override
  String get onboardingStepYou => 'Vous';

  @override
  String get onboardingYouTitle => 'Choisissez votre nom d’utilisateur';

  @override
  String get onboardingYouSubtitle =>
      'Votre nom d’utilisateur sert à vous mentionner et à signaler votre travail. Vous pourrez le modifier, ainsi que votre nom d’affichage, plus tard dans Paramètres → Vous → Profil.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Nommez votre premier espace de travail : un projet, une équipe ou une initiative. Vous pourrez ajouter un logo maintenant et lier des dépôts plus tard dans Paramètres → Espace de travail → Dépôts.';

  @override
  String get onboardingSandboxSubtitle =>
      'Les agents s’exécutent dans un bac à sable, sans pouvoir toucher au reste de votre ordinateur. Vous pouvez passer cette étape et l’activer plus tard dans Paramètres → Serveur → Bac à sable.';

  @override
  String get onboardingVoiceSubtitle =>
      'Choisissez un modèle de reconnaissance vocale et installez-le pour dicter vos messages dans le champ de saisie. Parakeet TDT v3, le modèle recommandé, est rapide et multilingue, et il s’exécute sur votre serveur. Vous pouvez passer cette étape et l’activer plus tard dans Paramètres → Serveur → Modèles vocaux et de réunion.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Ce compte $provider est déjà connecté à une autre personne sur ce serveur. Connectez-vous avec un autre compte $provider.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Le jeton expire le $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Jeton expiré le $date. Collez-en un nouveau pour continuer.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge est injoignable pour vérifier ce jeton. Réessayez dans un instant.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge refuse ce jeton. Vérifiez que vous l’avez copié en entier et qu’il n’a pas été révoqué.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Ce n’est pas un jeton personnel. Collez un jeton d’accès personnel de votre propre compte $forge, et non un jeton de projet, de groupe, d’espace de travail ou de bot.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Ce jeton n’a pas le périmètre $scope, nécessaire pour relire et commenter. Créez-en un qui l’a.';
  }

  @override
  String get personTokenExpired =>
      'Ce jeton a expiré. Créez-en un nouveau et collez-le ici.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Les agents que vous lancez peuvent faire des commits signés à votre nom, dans tout dépôt où ils travaillent. Supprimer la clé ici arrête cela immédiatement : les exécutions en cours ne signent plus rien.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'La clé n’a pas été renouvelée, et rien n’a changé : $error Réessayez.';
  }

  @override
  String get noWorkspaceInviteTitle =>
      'Vous ne faites pas encore partie d’un espace de travail';

  @override
  String get noWorkspaceInviteBody =>
      'Un administrateur d’espace de travail doit vous inviter, ou le propriétaire du serveur peut créer un espace de travail pour vous. Il s’ouvrira ici dès que vous serez ajouté.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Connecté en tant que $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Vérifier à nouveau';

  @override
  String get noWorkspaceSignOut => 'Se déconnecter';

  @override
  String get workspaceCreateOwnerOnly =>
      'Seul le propriétaire du serveur peut créer des espaces de travail. Demandez-lui d’en créer un, ou demandez à un administrateur d’espace de travail de vous inviter.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo ne figure dans aucun de vos espaces de travail, et vous n’êtes dans aucun espace de travail où l’ajouter. Demandez à un administrateur d’espace de travail de vous inviter.';
  }

  @override
  String get serverOwnerOnly =>
      'Seul le propriétaire du serveur peut faire cela';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'L’éditeur complet tourne sur la machine du serveur, donc seul son propriétaire peut l’ouvrir. Vous pouvez tout de même ouvrir et modifier les fichiers depuis l’Explorateur.';

  @override
  String get terminalSandboxedBadge => 'Dans le bac à sable';

  @override
  String get terminalSandboxedHint =>
      'S’exécute dans un bac à sable, dans les dossiers de cet espace de travail : certains outils et chemins de l’hôte ne sont donc pas disponibles ici.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Le shell de l’hôte tourne sur le serveur sans bac à sable : seul le propriétaire du serveur peut en ouvrir un. Un terminal classique s’exécute dans le bac à sable.';

  @override
  String get terminalOutsideWorkspace =>
      'Un terminal ne peut s’ouvrir que dans les dossiers de cet espace de travail.';

  @override
  String get environmentHostOwnerOnly =>
      'Seul le propriétaire du serveur peut enregistrer ou approuver un environnement qui s’exécute sur l’hôte du serveur. Un administrateur d’espace de travail peut utiliser un environnement qui tourne dans un rig.';

  @override
  String get settingsCommitsNoHooks =>
      'Les commits faits dans l’éditeur de l’application n’exécutent aucun hook Git du dépôt, comme avec git commit --no-verify : le serveur exécute Git sur son propre hôte, dans un arbre que les agents et les pull requests peuvent modifier.';

  @override
  String get mcpTokenDescription =>
      'Les clients MCP envoient ce jeton à chaque requête, dans un en-tête Authorization: Bearer. Le serveur le crée au premier démarrage ; vous pouvez le renouveler, mais pas le supprimer.';

  @override
  String get mcpShowToken => 'Afficher le jeton';

  @override
  String get mcpHideToken => 'Masquer le jeton';

  @override
  String get mcpRotateToken => 'Renouveler le jeton';

  @override
  String get mcpRotateTokenTitle => 'Renouveler le jeton MCP ?';

  @override
  String get mcpRotateTokenBody =>
      'Le serveur passe immédiatement à un nouveau jeton. Chaque client MCP qui utilise encore l’actuel est refusé tant que vous ne lui donnez pas le nouveau.';

  @override
  String get mcpTokenRotated =>
      'Jeton renouvelé. Donnez le nouveau à vos clients MCP.';

  @override
  String get mcpOwnerOnlyTitle =>
      'Le point de terminaison MCP est réservé au propriétaire du serveur';

  @override
  String get mcpOwnerOnlyBody =>
      'Son jeton ouvre tous les outils de ce serveur : seul le propriétaire du serveur peut le voir, le renouveler, ou démarrer et arrêter le point de terminaison.';

  @override
  String get activityRotatedMcpToken => 'A renouvelé le jeton MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect n’a pas pu retirer l’ancienne clé';

  @override
  String get connectRotateKeyForceBody =>
      'Rien n’a changé. Si vous renouvelez quand même, ce serveur reçoit sa nouvelle clé, mais l’ancienne identité reste utilisable chez ce Connect jusqu’à l’expiration de ses connexions.';

  @override
  String get connectRotateKeyAnyway => 'Renouveler quand même';

  @override
  String get settingsAuditLog => 'Journal d\'audit';

  @override
  String get settingsAuditLogDescription =>
      'Qui a modifié quoi, où, et avec quel résultat, sur le serveur et dans chaque espace de travail que vous administrez. Les opérations serveur enregistrent les noms des arguments, jamais leurs valeurs.';

  @override
  String get auditLogNoAccessTitle => 'Réservé aux administrateurs';

  @override
  String get auditLogNoAccess =>
      'Le journal d\'audit couvre le serveur et les espaces de travail que vous administrez. Vous n\'administrez aucun espace de travail, il n\'y a donc rien à afficher.';

  @override
  String get auditLogSourceServer => 'Serveur';

  @override
  String get auditLogSourceWorkspace => 'Espace de travail';

  @override
  String get auditLogAddFilter => 'Filtre';

  @override
  String get auditLogFilterOptionsHint => 'Filtrer…';

  @override
  String get auditLogFilterActor => 'Acteur';

  @override
  String get auditLogFilterSource => 'Espace de travail';

  @override
  String get auditLogFilterOutcome => 'Résultat';

  @override
  String get auditLogFilterTime => 'Heure';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category : $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Réussi';

  @override
  String get auditLogOutcomeDenied => 'Refusé';

  @override
  String get auditLogOutcomeFailed => 'Échec';

  @override
  String get auditLogTimeAtOrAfter => 'À partir de';

  @override
  String get auditLogTimeAfter => 'Après';

  @override
  String get auditLogTimeBefore => 'Avant';

  @override
  String get auditLogTimeAtOrBefore => 'Au plus tard';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Heure $operator $time';
  }

  @override
  String get auditLogTimePresetHour => 'Il y a 1 heure';

  @override
  String get auditLogTimePresetDay => 'Il y a 24 heures';

  @override
  String get auditLogTimePresetWeek => 'Il y a 7 jours';

  @override
  String get auditLogTimePresetMonth => 'Il y a 30 jours';

  @override
  String get auditLogTimeExact => 'Heure exacte';

  @override
  String get auditLogTimeInvalid =>
      'Saisissez YYYY-MM-DD, avec HH:MM en option';

  @override
  String get auditLogTimeAdd => 'Ajouter';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo désigne maintenant un autre dépôt';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Ce chemin désigne maintenant un autre dépôt sur $forge. Reliez-le pour continuer à l’utiliser.';
  }

  @override
  String get repoRelink => 'Relier à nouveau';

  @override
  String repoRelinked(String repo) {
    return '$repo relié à nouveau.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Ce chemin désigne maintenant un autre dépôt. Un administrateur d’espace de travail doit le relier à nouveau avant de pouvoir l’utiliser.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Votre compte $forge ne peut pas lire ce dépôt.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Impossible de confirmer votre accès à $forge. Réessayez.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Votre compte de forge ne peut pas lire ce dépôt.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Impossible de confirmer votre accès à la forge. Réessayez.';

  @override
  String get repoPathHostPath =>
      'Seul le propriétaire du serveur peut relier un dossier situé hors du stockage de cet espace de travail.';

  @override
  String get repoPathMissing => 'Il n’existe rien à ce chemin sur le serveur.';

  @override
  String get repoPathDataDir =>
      'Un dépôt ne peut pas pointer vers le dossier de données du serveur.';

  @override
  String get repoPathWorkspaceRoot =>
      'Un dépôt ne peut pas être le dossier racine de l’espace de travail.';

  @override
  String get repoPathOriginMismatch =>
      'L’origine de ce dossier est un autre dépôt.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Enregistré. Il doit se connecter à $forge avant de pouvoir ouvrir ce dépôt.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Enregistré. Leur compte $forge ne peut pas encore lire ce dépôt : il reste masqué pour eux.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Enregistré. Impossible de confirmer pour le moment leur accès à $forge.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo n’est lié dans aucun de vos espaces de travail. Demandez au propriétaire du serveur de l’ajouter.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Le propriétaire du serveur ajoute les dépôts depuis les dossiers du serveur.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Vous seul avez saisi cette adresse. La connexion unique ne la reconnaîtra pas tant que le propriétaire du serveur ne l’aura pas confirmée.';

  @override
  String get settingsServerPeople => 'Personnes';

  @override
  String get settingsServerPeopleDescription =>
      'Tous les comptes de ce serveur, et l’état de confirmation de leur adresse e-mail.';

  @override
  String get serverPeopleLabel => 'Comptes';

  @override
  String get serverPeopleOwnerOnly =>
      'Seul le propriétaire du serveur peut voir tous les comptes et confirmer les adresses e-mail.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-mail non confirmé';

  @override
  String get serverPeopleConfirmEmail => 'Confirmer l’e-mail';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Confirmer que $email appartient à $name ? La connexion unique associera cette adresse à son compte.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return '$email confirmé.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Les agents ont besoin d’un bac à sable sur ce serveur';

  @override
  String get runSandboxUnavailable =>
      'Ce serveur n’a pas de bac à sable : seul son propriétaire peut y lancer des agents. Le propriétaire peut installer le bac à sable ou le désactiver pour tout le monde.';

  @override
  String get repoPathIssueHostPath =>
      'Ce dossier est hors du stockage de l’espace de travail. Confirmez que ce serveur peut l’utiliser.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Ce dossier est hors du stockage de l’espace de travail. Seul le propriétaire du serveur peut le confirmer.';

  @override
  String get repoPathIssueMissing =>
      'Il n’existe plus rien à ce chemin sur le serveur. Retirez ce dépôt et ajoutez-le de nouveau depuis son dossier actuel.';

  @override
  String get repoPathIssueUnusable =>
      'Ce dossier ne peut pas servir de dépôt. Retirez-le et ajoutez le dépôt depuis un autre dossier.';

  @override
  String get repoPathConfirm => 'Confirmer';

  @override
  String get repoPathConfirmAll => 'Tout confirmer';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dossiers sont hors du stockage de l’espace de travail',
      one: '1 dossier est hors du stockage de l’espace de travail',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Confirmez que ce serveur peut les utiliser. Chaque dépôt est de nouveau vérifié avec votre accès.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Connectez-vous à $provider pour voir le code de ce dépôt.';
  }

  @override
  String get repoCodeSignIn => 'Se connecter';

  @override
  String get ideContentSearchFailed =>
      'Impossible de rechercher dans les fichiers';

  @override
  String get ideWorktreeFileUnavailable =>
      'Ce fichier n’est pas disponible dans cette copie de travail.';

  @override
  String get ideChangesLoadFailed => 'Impossible de charger les modifications';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Ce chemin désigne maintenant un autre dépôt sur $forge. Un administrateur d’espace de travail doit le relier à nouveau avant de pouvoir l’utiliser.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Seul le propriétaire du serveur peut restaurer les sauvegardes. Vous pouvez tout de même les télécharger.';

  @override
  String get terminalReadOnlyBadge => 'Lecture seule';

  @override
  String get terminalReadOnlyHint =>
      'Vous pouvez suivre ce terminal. Pour y taper, le redimensionner ou l’arrêter, il faut un accès en écriture à chaque dépôt de cette conversation.';

  @override
  String get environmentOperateNeedsWrite =>
      'Vous pouvez suivre cet environnement. Le démarrer, l’arrêter ou le redémarrer nécessite un accès en écriture à chaque dépôt de cette conversation.';

  @override
  String get environmentHostApprovalOwner =>
      'S’exécute sur ce serveur. Approuvez-le pour qu’il puisse démarrer.';

  @override
  String get environmentHostApprovalMember =>
      'S’exécute sur ce serveur. Le propriétaire du serveur doit l’approuver avant qu’il puisse démarrer.';

  @override
  String get environmentHostApprove => 'Approuver';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Approuvez-le en tant qu’administrateur d’espace de travail : seule la copie d’un administrateur affiche ses valeurs secrètes, et l’approbation les enregistre.';

  @override
  String get environmentHostUnapproved =>
      'Le propriétaire du serveur n’a pas encore approuvé cet environnement, il ne peut donc pas s’exécuter sur ce serveur.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Vous n’avez pas encore approuvé cet environnement. Il s’exécute sur ce serveur et démarrera une fois sa définition approuvée.';

  @override
  String get environmentHostApprovalReview => 'Examiner et approuver';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Connectez-vous à $provider pour ouvrir cet espace.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Votre compte $forge ne peut pas lire un dépôt utilisé par cet espace.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Votre compte de forge ne peut pas lire un dépôt utilisé par cet espace.';

  @override
  String get spaceAccessNoGrant =>
      'Vous n’avez pas d’accès en lecture à un dépôt utilisé par cet espace. Un administrateur d’espace de travail peut vous l’accorder.';

  @override
  String get spaceAccessFailed => 'Impossible d’ouvrir cet espace.';

  @override
  String get contextExplorerRefused =>
      'La répartition du contexte n’est pas disponible dans cette session.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Un dépôt lié a besoin d’un propriétaire et d’un nom de dépôt.';

  @override
  String get repoCodeNoReadGrant =>
      'Vous n\'avez pas accès en lecture à ce dépôt. Un administrateur de l\'espace de travail peut vous l\'accorder.';

  @override
  String get repoCodeNoWriteGrant =>
      'Vous pouvez lire ce dépôt, mais pas le modifier. Un administrateur de l\'espace de travail peut accorder l\'accès en écriture.';

  @override
  String get repoCodeNoReviewGrant =>
      'Vous pouvez lire ce dépôt, mais pas y faire de relecture. Un administrateur de l\'espace de travail peut accorder l\'accès en relecture.';

  @override
  String get rigWatchOnlyBadge => 'Consultation uniquement';

  @override
  String get rigWatchOnlyHint =>
      'Vous pouvez observer cette machine. La piloter, rediriger ses ports, y coller du contenu ou y déposer des fichiers nécessite un accès en écriture à tous les dépôts de cet espace.';

  @override
  String get rigStartNeedsWrite =>
      'Démarrer une machine ici nécessite un accès en écriture à tous les dépôts de cet espace. Un administrateur de l\'espace de travail peut l\'accorder.';

  @override
  String get rigViewRefused =>
      'Vous ne pouvez pas afficher cette machine. Elle appartient à un espace auquel vous n\'avez pas accès en lecture.';

  @override
  String get rigPortsWatchOnly =>
      'Modifier ces ports nécessite un accès en écriture à tous les dépôts de cet espace.';

  @override
  String get rigHolderOnly =>
      'Seule la personne pour qui cette machine a été ouverte peut la piloter. Elle utilise ses propres connexions.';

  @override
  String get rigHolderOnlyHint =>
      'Vous pouvez observer cette machine. Elle utilise les connexions de la personne pour qui elle a été ouverte : seule cette personne peut la piloter, rediriger ses ports, y coller du contenu ou y déposer des fichiers.';

  @override
  String get refusalStorageBusy =>
      'La base de données du serveur est occupée pour le moment. Réessayez dans un instant.';

  @override
  String get refusalStorageFull =>
      'Le serveur n\'a plus d\'espace disque, rien ne peut donc être enregistré. Le propriétaire du serveur doit libérer de la place.';

  @override
  String get refusalStorageDamaged =>
      'Les données de cet espace de travail sont endommagées. Le propriétaire du serveur doit les restaurer à partir d\'une sauvegarde.';

  @override
  String get refusalStorageReadOnly =>
      'Cet espace de travail est en lecture seule tant que le propriétaire du serveur ne le restaure pas à partir d\'une sauvegarde, donc les modifications ne peuvent pas être enregistrées.';

  @override
  String get refusalStorageNewerSchema =>
      'Ces données ont été écrites par une version plus récente du serveur. Mettez le serveur à jour, puis réessayez.';

  @override
  String get refusalStorageForeignFile =>
      'Le serveur a trouvé un fichier de base de données qu\'il n\'a pas écrit. Le propriétaire du serveur doit vérifier le dossier de données du serveur.';

  @override
  String get refusalWorkspaceDeleted => 'Cet espace de travail a été supprimé.';

  @override
  String get refusalIdempotencyInProgress =>
      'Cette demande est toujours en cours de traitement. Attendez qu\'elle se termine, puis vérifiez le résultat.';

  @override
  String get refusalImportMissingSource =>
      'Aucun fichier ne se trouve à ce chemin sur le serveur. Rien n\'a été remplacé.';

  @override
  String get refusalImportDamaged =>
      'Ce fichier est endommagé et ne peut pas être restauré. Rien n\'a été remplacé.';

  @override
  String get refusalImportChecksumMismatch =>
      'Ce fichier ne correspond pas à la somme de contrôle enregistrée dans sa sauvegarde : il a peut-être été modifié ou endommagé. Rien n\'a été remplacé.';

  @override
  String get refusalImportNewerSchema =>
      'Ce fichier a été écrit par une version plus récente du serveur. Mettez le serveur à jour pour le restaurer. Rien n\'a été remplacé.';

  @override
  String get refusalImportForeignFile =>
      'Ce fichier n\'est pas une base de données d\'espace de travail. Rien n\'a été remplacé.';

  @override
  String get refusalImportSchemaMismatch =>
      'Ce fichier n\'a pas pu être mis au format de ce serveur. Rien n\'a été remplacé.';

  @override
  String get refusalImportRouteConflict =>
      'Ce fichier contient des liens qui appartiennent à un autre espace de travail de ce serveur, et le restaurer les lui retirerait. Rien n\'a été remplacé.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Cet espace de travail est en lecture seule';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Ses données n\'ont pas passé un contrôle d\'intégrité, donc les modifications ne peuvent pas être enregistrées. Tout reste lisible. Le propriétaire du serveur peut le restaurer à partir d\'une sauvegarde.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Ses données n\'ont pas passé un contrôle d\'intégrité, donc les modifications ne peuvent pas être enregistrées. Tout reste lisible. Restaurez-le à partir d\'une sauvegarde pour le rendre à nouveau modifiable.';

  @override
  String get workspaceReadOnlyBannerAction => 'Ouvrir les sauvegardes';

  @override
  String get serverNoticesLabel => 'Nécessite votre attention';

  @override
  String get serverNoticeReadOnlyStatus => 'Lecture seule';

  @override
  String serverNoticeSince(String time) {
    return 'Depuis $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Sa base de données n\'a pas passé un contrôle d\'intégrité : elle reste lisible et refuse toute modification. Restaurez-la à partir d\'une sauvegarde dans les listes ci-dessous ; sa dernière copie valide est conservée jusque-là.';

  @override
  String get serverNoticeDetails => 'Détails';

  @override
  String get backupSnapshotUnverified => 'Non vérifié';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Cet instantané ne peut pas être vérifié. Il ne s\'est jamais terminé, ou il a été pris avant que les instantanés n\'enregistrent des sommes de contrôle, donc il ne peut pas restaurer toute l\'installation. Les fichiers d\'espace de travail qu\'il contient peuvent encore être restaurés un par un.';

  @override
  String get backupSnapshotLastGoodCopy => 'Dernière copie valide';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Conservé car il contient la dernière copie valide d\'un espace de travail endommagé. Le nettoyage le laisse intact tant que cet espace de travail n\'est pas restauré.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'C\'est la dernière copie valide d\'un espace de travail endommagé. Si vous la supprimez, il ne reste plus rien pour restaurer cet espace de travail.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count autorisations ont été mises en attente pour votre examen. Elles figurent en haut de cette page.',
      one:
          '1 autorisation a été mise en attente pour votre examen. Elle figure en haut de cette page.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Mis en attente lors de la restauration';

  @override
  String get importHoldsExplainer =>
      'Une copie restaurée ne peut rien autoriser par elle-même sur ce serveur. Ces autorisations y figuraient : acceptez-en une pour l\'accorder à nouveau, ou rejetez-la pour la supprimer.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Les agents peuvent faire cela sans approbation : $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Les agents peuvent faire cela une fois qu\'une personne l\'a approuvé : $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Exécuter les commandes commençant par $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Partout dans cet espace de travail';

  @override
  String importHoldScopeSpace(String space) {
    return 'Dans l\'espace $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Pour l\'agent $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Les bacs à sable peuvent exécuter $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person peut modifier $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person peut relire les pull requests dans $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person obtient un accès $level à $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person obtient le rôle $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Une invitation ouverte à rejoindre avec le rôle $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Une invitation ouverte à rejoindre avec le rôle $role et un accès en relecture ou en écriture à $count dépôts',
      one:
          'Une invitation ouverte à rejoindre avec le rôle $role et un accès en relecture ou en écriture à 1 dépôt',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Une autorisation que cette version de l\'application ne sait pas décrire';

  @override
  String importHoldRestoredAt(String time) {
    return 'Restaurée $time';
  }

  @override
  String get importHoldAccept => 'Accepter';

  @override
  String get importHoldDismiss => 'Rejeter';

  @override
  String get importHoldAcceptTitle => 'Accorder cette autorisation ?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nL\'accepter l\'accorde immédiatement sur le serveur.';
  }

  @override
  String get importHoldAccepted => 'Autorisation accordée.';

  @override
  String get importHoldNotApplied =>
      'Rien n\'a été accordé : la personne ou l\'élément concerné n\'existe plus dans cet espace de travail.';

  @override
  String get mcpWorkspaceServers => 'Serveurs MCP de l\'espace de travail';

  @override
  String get mcpWorkspaceServersDescription =>
      'Chaque exécution d\'agent de cet espace de travail reçoit les outils de ces serveurs, dans Claude Code comme dans le harnais intégré. Control Center se connecte à chaque serveur et transmet ses outils.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Seuls les administrateurs de l\'espace de travail peuvent voir et modifier les serveurs MCP de cet espace de travail.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Les serveurs MCP de l\'espace de travail ne sont pas disponibles sur le serveur connecté.';

  @override
  String get mcpWorkspaceServersEmpty =>
      'Aucun serveur MCP d\'espace de travail pour le moment';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Ajoutez un serveur pour donner ses outils à chaque exécution d\'agent de cet espace de travail.';

  @override
  String get mcpAddServer => 'Ajouter un serveur';

  @override
  String get mcpStatusAwaitingApproval => 'En attente d\'approbation';

  @override
  String get mcpPublicAddressesOnly => 'Adresses publiques uniquement';

  @override
  String get mcpApproveServer => 'Approuver';

  @override
  String get mcpApprovalStdioOwner =>
      'Ce serveur exécute une commande sur l\'hôte du serveur, avec l\'utilisateur du serveur. Il ne démarrera pas tant que vous ne l\'aurez pas approuvé.';

  @override
  String get mcpApprovalStdioMember =>
      'Ce serveur exécute une commande sur l\'hôte du serveur. Il ne démarrera pas tant que le propriétaire du serveur ne l\'aura pas approuvé.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Ce serveur ne peut atteindre que des adresses publiques. Approuvez-le pour qu\'il puisse aussi atteindre le réseau privé de l\'hôte, comme localhost et le réseau local.';

  @override
  String get mcpApprovalRemoteMember =>
      'Ce serveur ne peut atteindre que des adresses publiques tant que le propriétaire du serveur ne l\'a pas approuvé.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Le serveur MCP intégré, et les serveurs MCP dont les outils sont transmis aux exécutions d\'agent de cet espace de travail.';

  @override
  String get mcpPersonalServers => 'Vos serveurs MCP';

  @override
  String get mcpPersonalServersDescription =>
      'Vous seul voyez ces serveurs, et seules les exécutions d\'agent que vous lancez dans cet espace de travail reçoivent leurs outils.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Vos serveurs MCP ne sont pas disponibles sur le serveur connecté.';

  @override
  String get mcpPersonalServersEmpty =>
      'Aucun serveur MCP personnel pour le moment';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Ajoutez un serveur pour donner ses outils aux exécutions d\'agent que vous lancez dans cet espace de travail.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Seules les exécutions que vous lancez dans cet espace de travail l\'utilisent. En tant que propriétaire du serveur, l\'enregistrer l\'approuve.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Seules les exécutions que vous lancez dans cet espace de travail l\'utilisent. Il n\'atteint que des adresses publiques.';

  @override
  String get mcpServerSignInNeeded =>
      'Connectez-vous pour utiliser les outils de ce serveur.';

  @override
  String get mcpServerSignIn => 'Se connecter';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Connexion à $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count essais restants.',
      one: '1 essai restant.',
    );
    return 'Ce n\'est pas le code affiché par votre navigateur. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Le délai est dépassé, la connexion a été refusée ou trop de codes erronés ont été saisis. Relancez-la pour obtenir une nouvelle page de connexion.';

  @override
  String get mcpServerSignInStartAgain => 'Recommencer';

  @override
  String mcpServerSignedIn(String name) {
    return 'Connecté à $name.';
  }

  @override
  String get mcpRemoveServer => 'Supprimer le serveur';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Les exécutions d\'agent perdent les outils de ce serveur, et ses valeurs secrètes enregistrées sont supprimées.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Activer ou désactiver $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Ajouter un serveur MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Modifier $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Lettres, chiffres, tirets et tirets bas. Les agents voient ses outils sous ce nom.';

  @override
  String get mcpServerNameInvalid =>
      'Utilisez jusqu\'à 24 lettres, chiffres, tirets ou tirets bas, en commençant par une lettre ou un chiffre.';

  @override
  String get mcpServerNameTaken => 'Un autre serveur ici porte déjà ce nom.';

  @override
  String get mcpServerTransportLabel => 'Type de transport';

  @override
  String get mcpServerTransportStdio => 'Commande';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Commande';

  @override
  String get mcpServerCommandRequired => 'Saisissez la commande à exécuter.';

  @override
  String get mcpServerArgsLabel => 'Paramètres';

  @override
  String get mcpServerArgsHelper => 'Un argument par ligne.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Saisissez une URL http ou https sans nom d\'utilisateur, mot de passe ni #fragment.';

  @override
  String get mcpServerEnvLabel => 'Variables d\'environnement';

  @override
  String get mcpServerHeadersLabel => 'En-têtes';

  @override
  String get mcpServerOauthClientTitle => 'Client OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'Uniquement pour un serveur qui n\'accepte la connexion que d\'un client enregistré au préalable auprès de lui. Laissez vide et Control Center s\'enregistre automatiquement.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Un secret est enregistré. Saisissez-en un nouveau pour le remplacer.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Saisissez un identifiant client sans espace. Un secret client nécessite un identifiant client.';

  @override
  String get mcpServerRegistrationRefused =>
      'Ce serveur n\'accepte que les clients enregistrés au préalable auprès de lui. Modifiez le serveur et saisissez un identifiant client OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'Les valeurs sont enregistrées comme secrets et ne sont plus jamais affichées.';

  @override
  String get mcpServerHeadersExample =>
      'Par exemple, un en-tête Authorization avec un jeton bearer.';

  @override
  String get mcpServerEnvAdd => 'Ajouter une variable';

  @override
  String get mcpServerHeaderAdd => 'Ajouter un en-tête';

  @override
  String get mcpServerSecretValueHint => 'Valeur';

  @override
  String get mcpServerSecretNewValueHint => 'Nouvelle valeur';

  @override
  String get mcpServerSecretReplace => 'Remplacer la valeur';

  @override
  String get mcpServerSecretUndo => 'Annuler';

  @override
  String get mcpServerSecretRemovedOnSave => 'Supprimée à l\'enregistrement';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name n\'est pas un nom de variable valide. Utilisez des lettres, des chiffres et des tirets bas, sans commencer par un chiffre.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name ne peut pas être défini. Utilisez un nom d\'en-tête valide que la connexion ne gère pas elle-même.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Changer le transport supprime les valeurs enregistrées.';

  @override
  String get mcpServerEnabledDescription =>
      'Désactivé, le serveur n\'est pas démarré et les agents ne voient pas ses outils.';

  @override
  String get mcpServerEditorStdioMember =>
      'Il s\'exécute sur l\'hôte du serveur, il ne démarrera donc pas tant que le propriétaire du serveur ne l\'aura pas approuvé. Modifier son mode de démarrage demande à nouveau une approbation.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Il n\'atteint que des adresses publiques tant que le propriétaire du serveur ne l\'a pas approuvé. Modifier sa connexion demande à nouveau une approbation.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Il s\'exécute sur l\'hôte du serveur avec l\'utilisateur du serveur. L\'enregistrement l\'approuve.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'L\'enregistrement l\'approuve pour qu\'il puisse aussi atteindre le réseau privé de l\'hôte.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center n\'a pas pu enregistrer ce serveur. Vérifiez ses paramètres et réessayez.';

  @override
  String get mcpServerNotFound =>
      'Ce serveur n\'existe plus. Quelqu\'un l\'a peut-être supprimé.';

  @override
  String get scriptToolCalls => 'Appels d\'outils';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appels',
      one: '1 appel',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count en cours';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count OK';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count échec(s)';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count refusé(s)';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count annulé(s)';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count en file d\'attente';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count ignoré(s)';
  }

  @override
  String get scriptStepQueued => 'En file d\'attente';

  @override
  String get scriptStepSkipped => 'Ignoré';

  @override
  String get scriptGroupLoop => 'Boucle';

  @override
  String get scriptGroupEach => 'Pour chacun';

  @override
  String get scriptGroupParallel => 'En parallèle';

  @override
  String get scriptGroupFunction => 'Fonction';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher $count appels de plus',
      one: 'Afficher 1 appel de plus',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Appels non placés dans le script';

  @override
  String get scriptToolComputed => 'Outil';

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
      other: '$count lignes',
      one: '1 ligne',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'En cours';

  @override
  String get scriptStateCompleted => 'Terminé';

  @override
  String get scriptStateFailed => 'Échec';

  @override
  String get scriptStateTimedOut => 'Délai expiré';

  @override
  String get scriptStateCancelled => 'Annulé';

  @override
  String get scriptStateMemoryExceeded => 'Mémoire épuisée';

  @override
  String get scriptStateOutputExceeded => 'Sortie trop longue';

  @override
  String get scriptStateSandboxError => 'Erreur du bac à sable';

  @override
  String get scriptStateRefused => 'Refusé';

  @override
  String get transcriptToolDenied => 'Refusé';

  @override
  String get transcriptStatusRunningScript => 'Exécution d\'un script…';

  @override
  String get scriptOriginLine => 'Depuis un script que l\'agent exécute';

  @override
  String get scriptOriginShow => 'Afficher le script';

  @override
  String get codeModeTitle => 'Mode code';

  @override
  String get codeModeSubtitle =>
      'Les agents peuvent écrire un court script qui appelle leurs outils, au lieu de les appeler un par un.';

  @override
  String get codeModeUnavailable => 'Indisponible';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Ce serveur ne peut pas exécuter de scripts, donc les agents ici appellent leurs outils un par un. Le serveur indique : $reason';
  }

  @override
  String get codeModeNoReason => 'aucune raison n\'a été donnée.';

  @override
  String get codeModeViewExecutions => 'Voir les exécutions de code';

  @override
  String get codeModeLimitsLabel => 'Limites';

  @override
  String get codeModeLimitsSubtitle =>
      'Durée et portée maximales d\'un script. Les valeurs par défaut conviennent à la plupart des espaces de travail.';

  @override
  String get codeModeLimitsDisclosure => 'Ajuster les limites';

  @override
  String get codeModeLimitsAtDefaults => 'Par défaut';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifiées',
      one: '1 modifiée',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Rétablir les valeurs par défaut';

  @override
  String get codeModeLimitWallClock => 'Durée par script';

  @override
  String get codeModeLimitWallClockHelp =>
      'Le temps d\'attente d\'une réponse humaine ne compte pas.';

  @override
  String get codeModeLimitCpu => 'Temps processeur';

  @override
  String get codeModeLimitCpuHelp =>
      'Temps de calcul effectif du script lui-même.';

  @override
  String get codeModeLimitHeap => 'Mémoire';

  @override
  String get codeModeLimitHeapHelp =>
      'Mémoire que le script peut utiliser pendant son exécution.';

  @override
  String get codeModeLimitNestedCalls => 'Appels d\'outils par script';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Les appels au-delà de cette limite sont refusés et le script en est informé.';

  @override
  String get codeModeLimitInFlight => 'Appels simultanés';

  @override
  String get codeModeLimitInFlightHelp =>
      'Appels qu\'un script peut avoir en cours en même temps.';

  @override
  String get codeModeLimitOutputTokens => 'Sortie lue par l\'agent';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Une sortie plus longue est raccourcie ; l\'agent peut lire le reste sur demande.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Par défaut $defaultValue. De $min à $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Saisissez un nombre entier de $min à $max.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'appels';

  @override
  String get codeModeSuffixTokens => 'jetons';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ce serveur exécute au maximum $count scripts à la fois, tous espaces de travail confondus.',
      one:
          'Ce serveur exécute au maximum 1 script à la fois, tous espaces de travail confondus.',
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
      'Le serveur ne connaît pas l\'une de ces limites.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'L\'une de ces limites est en dehors de ce que le serveur autorise.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Le serveur n\'a pas reconnu ce paramètre.';

  @override
  String get runsPageTitle => 'Exécutions';

  @override
  String get runsPageSubtitle =>
      'Toutes les exécutions d’agents de cet espace de travail, les plus récentes en premier : le modèle utilisé, comment chacune s’est terminée et leurs journaux.';

  @override
  String get runsFilterSpace => 'Espace';

  @override
  String get runsFilterConversation => 'Conversation';

  @override
  String get runsFilterRole => 'Rôle';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Sous-conversations de $title';
  }

  @override
  String get runsFilterModel => 'Modèle';

  @override
  String get runsFilterStatus => 'Statut';

  @override
  String get runsFilterEndReason => 'Motif de fin';

  @override
  String get runsFilterAll => 'Tous';

  @override
  String get runsFilterClear => 'Effacer les filtres';

  @override
  String get runsEmpty => 'Aucune exécution ne correspond';

  @override
  String get runsEmptyDescription =>
      'Les exécutions apparaissent ici dès qu’un agent se met au travail.';

  @override
  String get runsLoadOlder => 'Charger les exécutions plus anciennes';

  @override
  String get runsAllLoaded => 'Aucune exécution plus ancienne';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Impossible de charger les exécutions plus anciennes : $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Exécution dans $conversation, $status, démarrée $started';
  }

  @override
  String get runsDurationRunning => 'En cours';

  @override
  String get runEndCompleted => 'Terminée';

  @override
  String get runEndError => 'Échec';

  @override
  String get runEndStoppedByUser => 'Arrêtée par une personne';

  @override
  String get runEndBudget => 'Budget atteint';

  @override
  String get runEndSilence => 'Silence prolongé';

  @override
  String get runEndUsageLimit => 'Limite d’utilisation';

  @override
  String get runEndServerStopped => 'Serveur arrêté';

  @override
  String get runEndArchived => 'Arrêtée : sa conversation a été archivée';

  @override
  String get runDetailBack => 'Toutes les exécutions';

  @override
  String get runDetailNotFound => 'Cette exécution n’est pas disponible';

  @override
  String get runDetailStarted => 'Démarré';

  @override
  String get runDetailEnded => 'Terminée';

  @override
  String get runDetailDuration => 'Durée';

  @override
  String get runDetailModel => 'Modèle';

  @override
  String get runDetailEndReason => 'Motif de fin';

  @override
  String get runDetailConversation => 'Conversation';

  @override
  String get runDetailOpenConversation => 'Ouvrir la conversation';

  @override
  String get runDetailError => 'Erreur';

  @override
  String get runDetailSummary => 'Résumé';

  @override
  String get runDetailParent => 'Démarrée par';

  @override
  String get runDetailChildren => 'Exécutions qu’elle a démarrées';

  @override
  String get runDetailTranscript => 'Transcription';

  @override
  String get runDetailRawLog => 'Journal brut';

  @override
  String get runDetailLogPath => 'Fichier journal';

  @override
  String get runDetailCopyLogPath => 'Copier le chemin du journal';

  @override
  String get runDetailNoLog => 'Cette exécution n’a écrit aucun journal';

  @override
  String get runDetailLogTrimmed =>
      'Les lignes les plus anciennes ont été tronquées par le serveur';

  @override
  String get runDetailLogFailed => 'Le journal n’a pas pu être lu';

  @override
  String get runDetailRecord => 'Exécution';

  @override
  String get agentsPanelViewLogs => 'Voir les journaux';

  @override
  String get observabilityRunsButton => 'Exécutions';

  @override
  String get paletteRuns => 'Exécutions des agents';

  @override
  String get codeExecutionsTitle => 'Exécutions de code';

  @override
  String get codeExecutionsSubtitle =>
      'Scripts exécutés par les agents dans cet espace de travail, avec chaque appel d\'outil effectué.';

  @override
  String get codeExecutionsEmpty => 'Aucun script n\'a encore été exécuté ici.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Aucun script ne correspond à ces filtres.';

  @override
  String get codeExecutionsStatusFilter => 'Résultat';

  @override
  String get codeExecutionsAllOutcomes => 'Tous les résultats';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Scripts d\'une exécution';

  @override
  String get codeExecutionsScopeConversation => 'Scripts d\'une conversation';

  @override
  String get codeExecutionsShowAll => 'Tout afficher';

  @override
  String get codeExecutionUntitled => 'Script sans titre';

  @override
  String get codeExecutionRecord => 'Enregistrement';

  @override
  String get codeExecutionBackToList => 'Retour aux exécutions de code';

  @override
  String get codeExecutionNotFound =>
      'Cette exécution de code ne se trouve pas dans cet espace de travail. Elle a peut-être été supprimée avec son exécution.';

  @override
  String get codeExecutionRefusedSpace =>
      'Ce script s\'est exécuté dans un espace que vous ne pouvez pas ouvrir, donc son enregistrement reste masqué.';

  @override
  String get codeExecutionOpenRecord => 'Ouvrir l\'enregistrement';

  @override
  String get codeExecutionFactStarted => 'Démarré';

  @override
  String get codeExecutionFactDuration => 'Durée';

  @override
  String get codeExecutionFactCalls => 'Appels d\'outils';

  @override
  String get codeExecutionFactSurface => 'Exécuté via';

  @override
  String get codeExecutionSurfaceHarness => 'Agent intégré';

  @override
  String get codeExecutionSurfaceMcp => 'Agent externe';

  @override
  String get codeExecutionFactCpu => 'Temps processeur';

  @override
  String get codeExecutionFactMemory => 'Pic de mémoire';

  @override
  String get codeExecutionOpenConversation => 'Ouvrir la conversation';

  @override
  String get codeExecutionRunScripts => 'Scripts de cette exécution';

  @override
  String get codeExecutionScript => 'Script';

  @override
  String get codeExecutionConsole => 'Console';

  @override
  String get codeExecutionOutputTruncated =>
      'La sortie a été tronquée pour tenir dans ce qui est conservé.';

  @override
  String get codeExecutionNoPayload =>
      'Le script et sa sortie ne sont plus conservés.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appels d\'outils',
      one: '1 appel d\'outil',
      zero: 'Appels d\'outils',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Le script n\'a appelé aucun outil.';

  @override
  String get codeExecutionCallCompleted => 'Terminé';

  @override
  String get codeExecutionCallFailed => 'Échec';

  @override
  String get codeExecutionCallDenied => 'Refusé';

  @override
  String get codeExecutionCallCancelled => 'Annulé';

  @override
  String get codeExecutionCallTimedOut => 'Délai expiré';

  @override
  String get codeExecutionCallUnknownTool => 'Outil inconnu';

  @override
  String get codeExecutionCallInvalidArgs => 'Paramètres invalides';

  @override
  String get codeExecutionGateAllowed => 'Autorisé';

  @override
  String get codeExecutionGateApproved => 'Approuvé par une personne';

  @override
  String get codeExecutionGateDenied => 'Refusé';

  @override
  String get codeExecutionGateNotReached => 'Non vérifié';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Attente de $duration pour une personne';
  }

  @override
  String get codeExecutionCallArguments => 'Paramètres';

  @override
  String get codeExecutionCallResult => 'Résultat';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Renvoyé : $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count octets',
      one: '1 octet',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Le script a généré une erreur que rien n\'a interceptée.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Le script a généré $name et rien ne l\'a interceptée.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Le script attendait quelque chose qui ne pouvait jamais se terminer.';

  @override
  String get codeExecutionEndedCpu =>
      'Le script a épuisé son temps processeur.';

  @override
  String get codeExecutionEndedHeap =>
      'Le script a atteint sa limite de mémoire.';

  @override
  String get codeExecutionEndedOutput =>
      'Le script a produit plus de sortie que ce qui est permis.';

  @override
  String get codeExecutionEndedDeadline =>
      'Le script a dépassé son temps imparti.';

  @override
  String get codeExecutionEndedCancelled =>
      'Le script a été annulé avant d\'être terminé.';

  @override
  String get codeExecutionEndedShutdown =>
      'Le serveur s\'est éteint pendant l\'exécution du script.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Le serveur s\'est arrêté pendant l\'exécution du script. L\'enregistrement a été clos au redémarrage du serveur.';

  @override
  String get codeExecutionEndedInternal =>
      'Le programme qui exécute les scripts a échoué de lui-même.';

  @override
  String get codeExecutionEndedStart =>
      'Le programme qui exécute les scripts n\'a pas pu démarrer.';

  @override
  String get codeExecutionEndedLockdown =>
      'Le programme qui exécute les scripts n\'a pas pu se verrouiller, le script n\'a donc pas été exécuté.';

  @override
  String get codeExecutionEndedExited =>
      'Le programme qui exécute les scripts s\'est arrêté avant la fin du script.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Le programme qui exécute les scripts a enfreint ses règles et a été arrêté.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Le programme qui exécute les scripts ne répond plus et a été arrêté.';

  @override
  String get codeExecutionEndedHostError =>
      'Le serveur a échoué pendant l\'exécution du script.';

  @override
  String get codeExecutionRunningNote =>
      'Toujours en cours. Ses appels d\'outils apparaissent ici à mesure qu\'ils se terminent, et son résultat à la fin.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les scripts d\'un espace de travail en utilisent au plus $count.',
      one: 'Les scripts d\'un espace de travail en utilisent au plus 1.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Objectif';

  @override
  String get wakeOriginGoalCheck => 'Vérification de l\'objectif';

  @override
  String get wakeOriginGoalReview => 'Revue de l\'objectif';

  @override
  String get wakeOriginSchedule => 'Planification';

  @override
  String get wakeOriginWatch => 'Surveillance';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Réponse de la conversation parente',
      'other': 'Réponse de $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Réponse';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Message de la conversation parente',
      'other': 'Message de $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Message';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Travail terminé par la conversation parente',
      'other': 'Travail terminé par $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Travail terminé';

  @override
  String get wakeOriginLimitReset => 'Limite réinitialisée';

  @override
  String get wakeOriginRecovery => 'Reprise';

  @override
  String get wakeOriginAssignment => 'Attribution';

  @override
  String get wakeOriginPipelineStep => 'Étape de pipeline';

  @override
  String get wakeOriginImprovementReview => 'Revue d\'amélioration';

  @override
  String get wakeKindStopped =>
      'Retenue, car une personne a arrêté l\'exécution.';

  @override
  String get wakeKindAttempts => 'La livraison a échoué trois fois.';

  @override
  String get wakeKindAgentDeleted => 'La conversation n\'existe plus.';

  @override
  String get wakeKindAgentNotDispatchable =>
      'La sous-conversation a été fermée.';

  @override
  String get wakeKindConversationArchived => 'La conversation est archivée.';

  @override
  String get wakeKindPersonRemoved =>
      'La personne pour qui il agit a quitté l\'espace de travail.';

  @override
  String get wakeKindBudgetBlocked => 'Un budget bloque une exécution.';

  @override
  String get wakeKindTakeOver =>
      'Une personne a pris le relais sur le worktree.';

  @override
  String get wakeKindRateCapConversation =>
      'Cette conversation a lancé 30 exécutions à partir de relances au cours de la dernière heure.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Cet espace de travail a lancé 300 exécutions à partir de relances au cours de la dernière heure.';

  @override
  String get wakeKindLiveRunNoInput =>
      'L\'exécution en cours de l\'agent ici ne prend aucune saisie.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'L\'exécution en cours de l\'agent ici fonctionne autrement, donc celle-ci démarre sa propre exécution après elle.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'L\'exécution en cours de l\'agent ici agit pour quelqu\'un d\'autre, donc celle-ci démarre sa propre exécution après elle.';

  @override
  String get wakeKindDispatchRefused => 'L\'exécution n\'a pas pu démarrer.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Aucun bac à sable n\'est disponible pour une exécution en lecture seule.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Le back-end de cet agent ne peut pas garder une exécution en lecture seule.';

  @override
  String get wakeKindServerStopped =>
      'Un redémarrage du serveur a arrêté l\'exécution.';

  @override
  String get wakeKindServerRestarted =>
      'Le serveur a redémarré pendant l\'exécution d\'une personne.';

  @override
  String get wakeKindGuardFailed =>
      'Une vérification avant livraison a échoué.';

  @override
  String get wakeKindLimit =>
      'En attente de la réinitialisation de la limite d\'utilisation du fournisseur.';

  @override
  String get wakeKindLimitRunLive =>
      'En attente de la fin de l\'exécution à la limite d\'utilisation.';

  @override
  String get wakeKindWakeMissed => 'Manquée pendant l\'arrêt du serveur.';

  @override
  String get wakeKindPipelineRunEnded =>
      'Son exécution de pipeline est terminée.';

  @override
  String get wakeKindGoalEnded => 'Son objectif est terminé.';

  @override
  String get wakeKindGoalBudgetExhausted => 'Son objectif a épuisé son budget.';

  @override
  String get wakeKindGoalReviewStale =>
      'L\'objectif a changé depuis la demande de cette revue.';

  @override
  String get wakeKindGoalPaused => 'Son objectif est en pause.';

  @override
  String get wakeKindGoalHeld => 'Son objectif est retenu.';

  @override
  String get wakeKindGoalStopped => 'Son objectif a été arrêté.';

  @override
  String get wakeKindAskSettled =>
      'La question à laquelle elle répond a déjà été réglée.';

  @override
  String get wakeKindRuleEnded => 'Sa planification est terminée.';

  @override
  String get wakeKindUnknown =>
      'Pour une raison que cette version ne nomme pas :';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relances en attente',
      one: '1 relance en attente',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Prévue à $time';
  }

  @override
  String get wakeStripDueNow => 'Prévue maintenant';

  @override
  String get wakeStripHeld => 'Retenue';

  @override
  String wakeStripExpires(String time) {
    return 'Expire à $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Tentative $attempt';
  }

  @override
  String get wakeStripCancel => 'Annuler la relance';

  @override
  String get wakeStripDeliverNow => 'Livrer maintenant';

  @override
  String get wakeStripResume => 'Reprendre';

  @override
  String get wakeStripDismiss => 'Ignorer';

  @override
  String get wakeStripResumeAll => 'Tout reprendre';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Seule la personne dont c\'est l\'exécution peut la reprendre.';

  @override
  String get wakeReceiptStarted => 'Une exécution a démarré.';

  @override
  String get wakeReceiptPushed => 'Transmise à l\'exécution en cours.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Toujours en attente. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Non livrée. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Déjà livrée.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relances reprises.',
      one: '1 relance reprise.',
      zero: 'Aucune relance reprise.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Cette relance agit pour une autre personne. Seule elle peut la livrer ou la reprendre.';

  @override
  String get wakeRefusalSettled => 'Cette relance est déjà réglée.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages retenus',
      one: '1 message retenu',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Envoyer les messages retenus';

  @override
  String get heldSteeringDelete => 'Supprimer le message retenu';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages retenus envoyés.',
      one: '1 message retenu envoyé.',
      zero: 'Aucun message n\'était retenu.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Le vérificateur a été relancé pour $countString éléments en attente',
      'unnamed':
          'L\'agent de cette conversation a été relancé pour $countString éléments en attente',
      'other': '$agent a été relancé pour $countString éléments en attente',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Le vérificateur a été relancé',
      'unnamed': 'L\'agent de cette conversation a été relancé',
      'other': '$agent a été relancé',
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
      'checker': 'Une relance pour le vérificateur n\'a pas été livrée.',
      'unnamed':
          'Une relance pour l\'agent de cette conversation n\'a pas été livrée.',
      'other': 'Une relance pour $agent n\'a pas été livrée.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Une relance pour le vérificateur a été manquée pendant l\'arrêt du serveur.',
      'unnamed':
          'Une relance pour l\'agent de cette conversation a été manquée pendant l\'arrêt du serveur.',
      'other':
          'Une relance pour $agent a été manquée pendant l\'arrêt du serveur.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Planification définie pour l\'agent de cette conversation.',
      'other': 'Planification définie pour $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'La planification de l\'agent de cette conversation est terminée.',
      'other': 'La planification de $agent est terminée.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Ouvrir la planification';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'L\'agent de cette conversation a laissé cette note pour lui-même, dans ses mots :',
      'other': '$agent a laissé cette note pour lui-même, dans ses mots :',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'Un rappel défini par une personne :';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Mis en pause à la limite d\'utilisation de $provider. La limite se réinitialise à $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Mis en pause à la limite d\'utilisation de $provider. Reprise à $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Repris après la limite d\'utilisation de $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'N\'attend plus à la limite d\'utilisation de $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Reprendre';

  @override
  String get workFeedLimitParkCancel => 'Annuler';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'État transmis à l\'agent de cette conversation après compaction',
      'other': 'État transmis à $agent après compaction',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Afficher les détails';

  @override
  String get workFeedHideDetails => 'Masquer les détails';

  @override
  String get workFeedCommandRefused => 'La commande a été refusée.';

  @override
  String get wakeRuleEndFired => 'Elle a été exécutée une fois.';

  @override
  String get wakeRuleEndExpired => 'Elle a atteint sa date de fin.';

  @override
  String get wakeRuleEndRunCap => 'Elle a utilisé ses exécutions.';

  @override
  String get wakeRuleEndCostCap => 'Elle a atteint son plafond de coût.';

  @override
  String get wakeRuleEndGoalEnded => 'Son objectif est terminé.';

  @override
  String get wakeRuleEndCancelled => 'Elle a été annulée.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'La personne concernée a quitté l\'espace de travail.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Ses paramètres enregistrés n\'ont pas pu être lus.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'L\'intervalle est trop court. Choisissez-en un plus long.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Cette heure est trop proche. Choisissez-en une plus tard.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Cette chaîne de relances a utilisé ses exécutions ou son temps.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Vous ne pouvez pas lire ce que cela surveillerait.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Indiquez une fin, par exemple --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Cette conversation a déjà autant de planifications que permis.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'L\'heure n\'a pas pu être lue.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'La note est trop longue.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'La fin est trop lointaine.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Une limite d\'exécutions, de jours ou de budget est hors plage.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Seule une boucle peut choisir sa prochaine heure.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Cela ne peut pas être surveillé.';

  @override
  String get wakeRuleRefusalRuleEnded =>
      'Cette planification est déjà terminée.';

  @override
  String get wakeRuleRefusalNotYours =>
      'Cette planification appartient à quelqu\'un d\'autre.';

  @override
  String get workRefusalUnknown => 'Le serveur a refusé ceci :';

  @override
  String get goalRefusalAlreadyActive =>
      'Cette conversation a déjà un objectif actif.';

  @override
  String get goalRefusalNotInReview => 'Cet objectif n\'attend pas de revue.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'Les preuves de l\'objectif sont incomplètes.';

  @override
  String get goalRefusalClaimPending =>
      'Une affirmation selon laquelle il est terminé est encore en cours de vérification.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Cet objectif n\'a aucun segment en cours.';

  @override
  String get goalRefusalNotYours =>
      'Seule la personne qui a lancé cet objectif peut faire cela.';

  @override
  String get goalRefusalNotPaused => 'Mettez d\'abord l\'objectif en pause.';

  @override
  String get goalRefusalContractInvalid =>
      'Le contrat de l\'objectif ne peut pas être lu.';

  @override
  String get goalRefusalCommandInvalid =>
      'Cette commande /goal ne peut pas être lue.';

  @override
  String goalCardWorking(int segment) {
    return 'En cours · segment $segment';
  }

  @override
  String get goalCardWaiting => 'En attente de sa prochaine relance';

  @override
  String get goalCardVerifying => 'Vérification de son achèvement';

  @override
  String goalCardLimitUntil(String time) {
    return 'En pause à la limite d\'utilisation · reprise à $time';
  }

  @override
  String get goalCardLimit => 'En pause à la limite d\'utilisation';

  @override
  String get goalCardPerson => 'Attend une personne';

  @override
  String get goalCardByPerson => 'En pause par une personne';

  @override
  String get goalCardNeedsReview =>
      'En attente de revue : il affirme être terminé, et rien ne l\'a confirmé';

  @override
  String goalCardSegments(int run, int max) {
    return 'Segment $run sur $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Segment $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent sur $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time restant';
  }

  @override
  String get goalCardOverdue => 'Date limite dépassée';

  @override
  String get goalCardDoneMeans => 'Critères d\'achèvement';

  @override
  String get goalCardChecks => 'Vérifications';

  @override
  String get goalCardCheckPassed => 'Réussie';

  @override
  String goalCardCheckFailed(int code) {
    return 'Échec · code de sortie $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Délai dépassé';

  @override
  String get goalCardCheckNotRerun => 'Non relancée : rien n\'a changé';

  @override
  String get goalCardCheckBroken => 'Impossible à exécuter';

  @override
  String get goalCardCheckNotRun => 'Pas encore exécutée';

  @override
  String get goalCardCriterionMet => 'Atteint';

  @override
  String get goalCardCriterionUnmet => 'Non atteint';

  @override
  String get goalCardCriterionCannotTell => 'Impossible à dire';

  @override
  String get goalCardVerdictPass => 'Dernière vérification : terminé';

  @override
  String get goalCardVerdictFail => 'Dernière vérification : pas terminé';

  @override
  String get goalCardVerdictCannotVerify =>
      'Dernière vérification : impossible à dire';

  @override
  String get goalCardConcerns => 'Réserves';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Vérifié par $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Vérifié par lui-même (aucun vérificateur distinct)';

  @override
  String get goalCardClosedByPerson =>
      'Clos par une personne sans vérification réussie';

  @override
  String get goalCardNoMachineCheck => 'Aucune vérification automatique';

  @override
  String get goalCardAddCheck => 'Ajouter une vérification';

  @override
  String get goalCardOpen => 'Ouvrir l\'objectif';

  @override
  String get goalCardApprove => 'Approuver l\'achèvement';

  @override
  String get goalCardApproveTitle => 'Clore cet objectif comme terminé ?';

  @override
  String get goalCardApproveBody =>
      'Aucune vérification ne l\'a confirmé. Vous le clôturez sur votre parole, et l\'objectif enregistre qu\'une personne l\'a clos sans vérification.';

  @override
  String get goalCardApproveConfirm => 'Clore comme terminé';

  @override
  String get goalCardResumeNotYours =>
      'La reprise ou la hausse de son budget revient à la personne qui l\'a lancé.';

  @override
  String get goalHoldDetailStalled =>
      'Aucune progression dans ses derniers segments.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'En attente, après des segments sans progression.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'La dernière vérification a échoué.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Le vérificateur n\'a pas pu dire si c\'est terminé.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Aucun bac à sable n\'est disponible pour exécuter ses vérifications.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Son agent vérificateur est indisponible. Choisissez-en un autre, puis reprenez.';

  @override
  String get goalHoldDetailCheckBroken =>
      'Cette vérification ne peut pas être exécutée :';

  @override
  String get goalHoldDetailWakeSkipped => 'Sa relance n\'a pas été livrée.';

  @override
  String get goalHoldDetailClaimPending =>
      'Son affirmation qu\'il est terminé attend une vérification.';

  @override
  String get goalHoldDetailUnanswered =>
      'Une question ou une demande d\'approbation adressée à une personne est restée sans réponse.';

  @override
  String get goalHoldDetailLimitParks =>
      'Il a atteint les limites d\'utilisation trop souvent. Examinez-le, puis reprenez.';

  @override
  String get goalHoldDetailInput =>
      'En attente d\'une réponse dans la conversation.';

  @override
  String get slashHintGoal =>
      'Travailler vers un objectif jusqu\'à ce qu\'il soit terminé. Options : --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Répéter une tâche, à intervalle régulier ou au rythme de l\'agent';

  @override
  String get slashHintSchedule =>
      'Lancer une tâche plus tard : dans 2h, à 09:00 ou selon un cron';

  @override
  String get slashHintRefine =>
      'Revoir le travail de cette conversation et proposer des améliorations';

  @override
  String get notifGoalCompleted => 'Objectif terminé';

  @override
  String get notifGoalFailed => 'Échec de l\'objectif';

  @override
  String get notifGoalCancelled => 'Objectif annulé';

  @override
  String get notifGoalBudgetExhausted => 'L\'objectif a épuisé son budget';

  @override
  String get notifGoalNeedsReview => 'Un objectif attend votre revue';

  @override
  String get notifGoalNeedsPerson => 'Un objectif a besoin de vous';

  @override
  String get notifGoalOnHold => 'Un objectif est retenu';

  @override
  String get notifWakeRuleEnded => 'Une planification est terminée';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments vous attendent',
      one: '1 élément vous attend',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count améliorations ont été proposées',
      one: 'Une amélioration a été proposée',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Une exécution de pipeline est retenue à son budget';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Dépensé : $spent sur $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'L\'objectif attend une revue';

  @override
  String get inboxGoalNeedsPerson => 'L\'objectif a besoin de vous';

  @override
  String get inboxImprovementProposed => 'Amélioration proposée';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Quelqu\'un a déjà tranché sur cette proposition.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Cette modification n\'a pas réussi d\'évaluation face à la compétence actuelle, ou la compétence a changé après sa mesure. Relancez l\'évaluation.';

  @override
  String get improvementRefusalChangedSince =>
      'La cible a changé depuis la proposition. Rejetez-la et laissez l\'agent proposer à nouveau.';

  @override
  String get improvementRefusalTargetMissing =>
      'Ce que cette proposition modifie n\'existe plus.';

  @override
  String get improvementRefusalCampaignState =>
      'L\'évaluation ne peut pas démarrer ni se terminer dans son état actuel.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Cette conversation a été revue récemment. Réessayez plus tard.';

  @override
  String get improvementRefusalAdminRequired =>
      'Seul un admin de l\'espace de travail peut trancher sur cette proposition.';

  @override
  String get improvementKindMemoryFact => 'Fait en mémoire';

  @override
  String get improvementKindPolicy => 'Politique';

  @override
  String get improvementKindSkillEdit => 'Modification de compétence';

  @override
  String get improvementKindSkillNew => 'Nouvelle compétence';

  @override
  String get improvementScopeRepository => 'Ce dépôt';

  @override
  String get improvementScopeWorkspace => 'Tout l\'espace de travail';

  @override
  String get improvementStatusProposed => 'Proposée';

  @override
  String get improvementStatusAccepted => 'Acceptée';

  @override
  String get improvementStatusRejected => 'Rejetée';

  @override
  String get improvementStatusRolledBack => 'Annulée';

  @override
  String get improvementStatusExpired => 'Expirée';

  @override
  String get improvementOperationAdd => 'Ajoute';

  @override
  String get improvementOperationReplace => 'Remplace';

  @override
  String get improvementOperationRemove => 'Supprime';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Une fois, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Toutes les $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Selon la planification $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Quand l\'agent le choisit, à 1 à 60 minutes d\'intervalle';

  @override
  String get scheduleTriggerPrChecks =>
      'Quand les vérifications de la pull request se terminent';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Quand les vérifications de $pr se terminent';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Quand la pull request reçoit une revue ou une réponse';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Quand $pr reçoit une revue ou une réponse';
  }

  @override
  String get scheduleTriggerPrMerged => 'Quand la pull request est fusionnée';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Quand $pr est fusionnée';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Quand une tâche de l\'environnement se termine ou qu\'il devient prêt';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Quand le ticket $id est réglé';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Quand l\'exécution de pipeline $id se termine';
  }

  @override
  String get goalNextWaiting => 'Il reprend quand ce qu\'il attend arrive.';

  @override
  String get goalNextVerifying =>
      'Quand les vérifications et la revue se terminent, il se clôt ou continue de travailler.';

  @override
  String get goalNextLimit =>
      'Il reprend quand la limite d\'utilisation se réinitialise.';

  @override
  String get goalNextPerson =>
      'Il continue dès qu\'une personne répond à sa question ou à sa demande d\'approbation.';

  @override
  String get goalNextByPerson =>
      'Il reste en pause jusqu\'à ce qu\'une personne le reprenne.';

  @override
  String get goalNextNeedsReview =>
      'Approuvez-le comme terminé, ou reprenez-le pour qu\'il continue de travailler.';

  @override
  String get goalNextWorking =>
      'Il continue de travailler, segment par segment, jusqu\'à ce qu\'il soit terminé ou atteigne une limite.';

  @override
  String get goalContractAddCheck => 'Ajouter une vérification';

  @override
  String goalContractChecksFull(int max) {
    return 'Un objectif a au plus $max vérifications.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count sur $max vérifications';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Nom de la tâche de l\'environnement, comme test';

  @override
  String get goalContractCheckCommandHint => 'Commande, comme make test';

  @override
  String get goalContractCheckWhere => 'Lieu d\'exécution';

  @override
  String get goalContractCheckInWorktree => 'Dans le worktree';

  @override
  String get goalContractCheckInEnvironment => 'Tâche de l\'environnement';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return 'De 1 à $max secondes';
  }

  @override
  String get goalContractRemoveCheck => 'Supprimer la vérification';

  @override
  String get goalContractDoneMeans => 'Critères d\'achèvement';

  @override
  String get goalContractDoneMeansHelp =>
      'Chaque critère est une chose qu\'un relecteur peut confirmer.';

  @override
  String get goalContractCriterionHint =>
      'Les notes de version listent chaque modification fusionnée';

  @override
  String goalContractCriterionTooLong(int max) {
    return '$max caractères au maximum.';
  }

  @override
  String get goalContractRemoveCriterion => 'Supprimer le critère';

  @override
  String get goalContractAddCriterion => 'Ajouter un critère';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Un objectif a au plus $max critères.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count sur $max critères';
  }

  @override
  String get goalContractChecks => 'Vérifications';

  @override
  String get goalContractChecksHelp =>
      'Le serveur les exécute quand l\'agent dit avoir terminé. Un objectif sans vérification ne repose que sur la revue.';

  @override
  String get goalContractBoundaries => 'Limites';

  @override
  String get goalContractBoundariesHint => 'Ne pas modifier l\'API publique';

  @override
  String get goalContractStopWhen => 'Arrêter et demander quand';

  @override
  String get goalContractStopWhenHint =>
      'Une migration supprimerait des données';

  @override
  String get goalContractEditTitle => 'Modifier les critères d\'achèvement';

  @override
  String get goalCheckerLabel => 'Vérificateur';

  @override
  String get goalCheckerNone => 'Aucun vérificateur distinct';

  @override
  String get goalCheckerNoneWeaker =>
      'Sans vérificateur distinct, l\'agent revoit son propre travail, ce qui détecte moins d\'erreurs.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Par exemple $agent : un vérificateur chez un autre fournisseur a moins de chances de partager les mêmes angles morts.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Un vérificateur chez un autre fournisseur que l\'agent de l\'objectif a moins de chances de partager ses angles morts.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Dépensé : $spent sur $cap.';
  }

  @override
  String get raiseCapNewCap => 'Nouveau plafond en dollars';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Saisissez un montant supérieur à $cap.';
  }

  @override
  String get raiseCapConfirm => 'Relever le plafond';

  @override
  String goalPursuedBy(String agent) {
    return 'Poursuivi par $agent';
  }

  @override
  String get goalOpenConversation => 'Ouvrir la conversation';

  @override
  String goalStarted(String time) {
    return 'Démarré $time';
  }

  @override
  String get goalStopTitle => 'Arrêter cet objectif ?';

  @override
  String get goalStopBody =>
      'L\'agent cesse définitivement d\'y travailler. Son travail jusqu\'ici reste dans la conversation.';

  @override
  String get goalRaiseBudgetTitle => 'Relever le budget et reprendre';

  @override
  String get goalRaiseBudgetAction => 'Relever le budget';

  @override
  String get goalSectionNow => 'Maintenant';

  @override
  String get goalFactSegments => 'Segments';

  @override
  String get goalFactMoney => 'Dépensé';

  @override
  String get goalFactDeadline => 'Échéance';

  @override
  String get goalFactNoProgress => 'Sans progression';

  @override
  String get goalNoDeadline => 'Aucune';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, $left restant';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count derniers segments n\'ont produit aucune progression',
      one: 'Le dernier segment n\'a produit aucune progression',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Objectif';

  @override
  String get goalSectionContract => 'Critères d\'achèvement';

  @override
  String get goalContractPauseFirst =>
      'Mettez l\'objectif en pause pour modifier les critères d\'achèvement ou le vérificateur.';

  @override
  String get goalContractEdit => 'Modifier';

  @override
  String get goalCheckerChange => 'Changer de vérificateur';

  @override
  String get goalContractNone =>
      'Rien n\'est encore écrit. L\'agent décide quand il est terminé.';

  @override
  String get goalCheckerSelf =>
      'Aucun vérificateur distinct : l\'agent vérifie son propre travail.';

  @override
  String goalCheckerIs(String agent) {
    return 'Vérifié par $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'Dans le worktree, jusqu\'à $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Tâche de l\'environnement, jusqu\'à $seconds s';
  }

  @override
  String get goalSectionVerification => 'Vérification';

  @override
  String get goalNotVerifiedYet =>
      'Pas encore vérifié. L\'agent n\'a pas dit qu\'il avait terminé.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Tour $round sur $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Ce que l\'agent affirme';

  @override
  String get goalCheckOutputTail => 'Sortie (dernières lignes)';

  @override
  String goalCheckExitCode(int code) {
    return 'Réussie · code de sortie $code';
  }

  @override
  String get goalVerificationReview => 'Revue';

  @override
  String get goalVerificationNoVerdict => 'Pas encore de revue.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Planifications et relances';

  @override
  String get goalNoSchedules => 'Aucune planification ni relance en attente.';

  @override
  String get goalPendingWakes => 'Relances en attente';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Cet objectif n\'existe pas, ou il se trouve dans un espace que vous ne pouvez pas ouvrir.';

  @override
  String get scheduleStatusActive => 'Actif';

  @override
  String get scheduleStatusPaused => 'En pause';

  @override
  String get scheduleStatusEnded => 'Terminée';

  @override
  String get scheduleWhenBusySkip =>
      'Ignore un déclenchement quand l\'agent est occupé';

  @override
  String get scheduleWhenBusyQueue => 'Attend que l\'agent soit libre';

  @override
  String get scheduleDeliverRun => 'Démarre une exécution';

  @override
  String get scheduleDeliverNotify => 'Notifie seulement';

  @override
  String get scheduleNew => 'Nouvelle planification';

  @override
  String get schedulesEmpty => 'Aucune planification ni surveillance';

  @override
  String get schedulesEmptyHint =>
      'Les agents les créent avec /loop et /schedule, ou vous pouvez en créer une.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Responsable : $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs exécutions',
      one: '1 exécution',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips ignorés',
      one: '1 ignoré',
      zero: 'aucun ignoré',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Se termine $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Retenue depuis $time : la conversation a été arrêtée. Un message envoyé là, ou la reprise de ses relances retenues, la laisse s\'exécuter.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Prochaines : $times';
  }

  @override
  String get schedulesTitle => 'Planifications';

  @override
  String get schedulesSubtitle =>
      'Planifications, boucles et surveillances qui relancent les agents.';

  @override
  String get scheduleWhenLabel => 'Quand elle se déclenche';

  @override
  String get scheduleWhenEvery => 'Répétée, toutes les…';

  @override
  String get scheduleWhenCron => 'Selon un cron';

  @override
  String get scheduleWhenOnceIn => 'Une fois, après…';

  @override
  String get scheduleWhenOnceAt => 'Une fois, à la prochaine…';

  @override
  String get scheduleDurationLabel => 'Intervalle';

  @override
  String get scheduleDurationHelp =>
      'Utilisez s, m, h ou d, comme 30m ou 1h30m. Les répétitions sont espacées d\'au moins 60 s.';

  @override
  String get scheduleDurationInvalid =>
      'Ce n\'est pas une durée, comme 30m ou 2h.';

  @override
  String get scheduleHour => 'Heure';

  @override
  String get scheduleMinute => 'Minute';

  @override
  String get scheduleCronLabel =>
      'Cron (minute heure jour mois jour de la semaine)';

  @override
  String get scheduleCronInvalid =>
      'Ce n\'est pas un cron à cinq champs qui se déclenche.';

  @override
  String get scheduleTimeInvalid =>
      'Ce n\'est pas une heure à venir, comme 09:00 ou 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return 'De 1 à $max jours.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option n\'est pas une option.';
  }

  @override
  String get scheduleLimits => 'Limites';

  @override
  String get schedulePresetWeekdays => 'En semaine à 09:00';

  @override
  String get schedulePresetDaily => 'Tous les jours à 09:00';

  @override
  String get schedulePresetHourly => 'Toutes les heures, à l\'heure pile';

  @override
  String get scheduleZoneLabel => 'Fuseau horaire';

  @override
  String get scheduleZoneHelp => 'Vide : le fuseau de l\'espace de travail.';

  @override
  String get scheduleZoneInvalid =>
      'Ce n\'est pas un fuseau horaire, comme Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Nouvelle planification';

  @override
  String get scheduleSpaceLabel => 'Espace';

  @override
  String get scheduleSpaceHint => 'Choisissez un espace';

  @override
  String get scheduleConversationLabel => 'Conversation';

  @override
  String get scheduleConversationHint => 'Choisissez une conversation';

  @override
  String get scheduleNoteLabel => 'Ce que chaque exécution démarre à partir de';

  @override
  String get scheduleNoteHint =>
      'Résumez ce qui a changé pendant la nuit et signalez tout blocage.';

  @override
  String get scheduleExpiresInDays => 'Se termine après (jours)';

  @override
  String get scheduleExpiresInDaysHelp => 'Vide : 30 jours, 365 au maximum.';

  @override
  String get scheduleMaxRuns => 'Plafond d\'exécutions';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Vide : aucun plafond, $max au maximum.';
  }

  @override
  String get scheduleCostCap => 'Plafond de coût (dollars)';

  @override
  String get scheduleCostCapHelp => 'Vide : le défaut de l\'espace de travail.';

  @override
  String get scheduleWhenBusyLabel => 'Si l\'agent est occupé';

  @override
  String get scheduleWhenBusyDefault => 'Le défaut pour ce type';

  @override
  String get scheduleDeliverLabel => 'À chaque déclenchement';

  @override
  String get scheduleCreate => 'Créer la planification';

  @override
  String get scheduleExtendTitle => 'Prolonger cette planification';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Elle se termine $current. Elle peut durer jusqu\'à $latest au maximum.';
  }

  @override
  String get scheduleExtendDays => 'Ajouter des jours';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Elle peut se terminer $latest au plus tard.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return 'De 1 à $max exécutions.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Au moins 1 dollar et au plus $max.';
  }

  @override
  String get scheduleExtend => 'Prolonger';

  @override
  String get scheduleRemoveTitle => 'Supprimer cette planification terminée ?';

  @override
  String get scheduleDeleteTitle => 'Supprimer cette planification ?';

  @override
  String get scheduleRemoveBody =>
      'Elle disparaît de la liste. Ses exécutions restent dans la conversation.';

  @override
  String get scheduleDeleteBody =>
      'Elle ne se déclenchera plus jamais. Ses exécutions restent dans la conversation.';

  @override
  String get scheduleRemove => 'Supprimer';

  @override
  String get scheduleDelete => 'Supprimer';

  @override
  String get scheduleOwnerOnly =>
      'Seul son responsable peut la reprendre ou la prolonger.';

  @override
  String get schedulesBackToList => 'Toutes les planifications';

  @override
  String get scheduleNoteByAgent => 'Note, rédigée par l\'agent';

  @override
  String get scheduleNoteByPerson => 'Note, rédigée par une personne';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Note, modifiée en dernier par $name';
  }

  @override
  String get scheduleNoNote => 'Aucune note.';

  @override
  String get schedulePause => 'Pause';

  @override
  String get scheduleResume => 'Reprendre';

  @override
  String get scheduleOpenChainRoot =>
      'Ouvrir la première planification de cette chaîne';

  @override
  String get scheduleSectionFacts => 'Détails';

  @override
  String get scheduleFactConversation => 'Dans';

  @override
  String get scheduleConversationUnknown =>
      'Une conversation que vous ne pouvez peut-être pas voir';

  @override
  String get scheduleFactOwner => 'Responsable';

  @override
  String get scheduleNoOwner => 'Personne';

  @override
  String get scheduleFactNextFires => 'Prochains déclenchements';

  @override
  String get scheduleFactNext => 'Prochain déclenchement';

  @override
  String get scheduleFactHeld => 'Retenue';

  @override
  String get scheduleFactLast => 'Dernier déclenchement';

  @override
  String get scheduleFactRuns => 'Exécutions';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exécutions, sans plafond',
      one: '1 exécution, sans plafond',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count sur $max exécutions';
  }

  @override
  String get scheduleFactSkips => 'Ignorés';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count déclenchements ignorés',
      one: '1 déclenchement ignoré',
      zero: 'Aucun',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Dépensé';

  @override
  String get scheduleFactEnds => 'Fin';

  @override
  String get scheduleFactWhenBusy => 'Si l\'agent est occupé';

  @override
  String get scheduleFactDeliver => 'À chaque déclenchement';

  @override
  String get scheduleFactChain => 'Chaîne';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs exécutions restantes',
      one: '1 exécution restante',
    );
    return '$_temp0 dans la chaîne, qui se termine $time';
  }

  @override
  String get scheduleFactCreated => 'Créée';

  @override
  String get scheduleSectionHistory => 'Relances et exécutions récentes';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'En attente de démarrage';

  @override
  String get scheduleRunRunning => 'En cours';

  @override
  String get scheduleRunCompleted => 'Terminée';

  @override
  String get scheduleRunFailed => 'Échec';

  @override
  String get scheduleNotFound =>
      'Cette planification n\'existe pas, ou elle se trouve dans un espace que vous ne pouvez pas ouvrir.';

  @override
  String get improvementCampaignTitle => 'Lancer une évaluation';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Chaque tâche s\'exécute $repetitions fois',
      one: 'Chaque tâche s\'exécute une fois',
    );
    return '$_temp0 avec la compétence actuelle et avec la modification. Elle dépense au plus $budget, facturés à cet espace de travail.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'L\'évaluation exécute le corpus avec la compétence actuelle et avec la modification, dans la limite du budget que vous définissez.';

  @override
  String get improvementCampaignUnavailable =>
      'Les évaluations ne peuvent pas être lancées sur ce serveur pour le moment.';

  @override
  String get improvementCampaignCorpus => 'Corpus';

  @override
  String get improvementCampaignProvider => 'Fournisseur';

  @override
  String get improvementCampaignModel => 'Modèle';

  @override
  String get improvementCampaignRepetitions => 'Exécutions par tâche';

  @override
  String get improvementCampaignBudget => 'Budget (dollars)';

  @override
  String improvementCampaignRange(int max) {
    return 'De 1 à $max.';
  }

  @override
  String get improvementCampaignStart => 'Lancer l\'évaluation';

  @override
  String get improvementRollbackTitle => 'Annuler cette modification ?';

  @override
  String get improvementRollbackBody =>
      'Le texte qu\'elle a remplacé revient, tant que personne ne l\'a modifié depuis.';

  @override
  String get improvementRollback => 'Annuler';

  @override
  String get improvementRolledBackDone => 'Modification annulée.';

  @override
  String get improvementNeedsAdmin =>
      'Seul un admin de l\'espace de travail peut trancher sur celle-ci : elle modifie une compétence ou une politique pour tout l\'espace de travail.';

  @override
  String get improvementAdminDecides =>
      'En tant qu\'admin, c\'est à vous de trancher sur celle-ci : elle modifie une compétence ou une politique pour tout l\'espace de travail.';

  @override
  String get improvementNeedsCampaign =>
      'Lancez une évaluation réussie avant d\'accepter cette modification de compétence.';

  @override
  String get improvementsBackToList => 'Toutes les améliorations';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Accepter';

  @override
  String get improvementAcceptedDone => 'Acceptée.';

  @override
  String get improvementReject => 'Rejeter';

  @override
  String get improvementRejectedDone => 'Rejetée.';

  @override
  String get improvementRunEvaluation => 'Lancer une évaluation';

  @override
  String get improvementSectionChange => 'Ce qui change';

  @override
  String get improvementTarget => 'Cible';

  @override
  String improvementScopeLine(String scope) {
    return 'S\'applique à : $scope';
  }

  @override
  String get improvementNewText => 'Nouveau texte';

  @override
  String get improvementRemovedText => 'Texte supprimé';

  @override
  String get improvementExpected => 'Effet attendu';

  @override
  String get improvementSectionEvidence => 'Preuves et décision';

  @override
  String get improvementNoEvidence => 'Aucune preuve jointe.';

  @override
  String get improvementEvidenceRuns => 'Exécutions';

  @override
  String get improvementEvidenceMessages => 'Messages';

  @override
  String improvementOpenMessage(int index) {
    return 'Message $index';
  }

  @override
  String get improvementEvidenceChecks => 'Résultats des vérifications';

  @override
  String get improvementEvaluation => 'Évaluation';

  @override
  String get improvementCampaignNone => 'Pas encore évaluée.';

  @override
  String get improvementCampaignRunning => 'L\'évaluation est en cours.';

  @override
  String get improvementCampaignPassed =>
      'L\'évaluation a réussi : elle s\'est déroulée en entier, et la modification a résolu au moins autant d\'exécutions que la compétence actuelle, ce qui ne prouve pas qu\'elle est meilleure. Elle peut être acceptée.';

  @override
  String get improvementCampaignFailed =>
      'L\'évaluation n\'a pas réussi, ou la compétence a changé après sa mesure. Relancez-la, ou rejetez la modification.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status par $name, $time';
  }

  @override
  String get improvementSomeone => 'quelqu\'un';

  @override
  String improvementExpires(String time) {
    return 'Expire $time si personne ne tranche.';
  }

  @override
  String get improvementOpenApplied => 'Ouvrir ce qu\'elle a modifié';

  @override
  String get improvementsTitle => 'Améliorations';

  @override
  String get improvementsSubtitle =>
      'Modifications que les agents ont proposées pour leur mémoire, leurs notes, leurs politiques et leurs compétences.';

  @override
  String get improvementsEmpty => 'Aucune proposition';

  @override
  String get improvementsEmptyHint =>
      'Les agents proposent des améliorations après avoir revu leur travail, par exemple avec /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Un admin tranche';

  @override
  String get improvementNotFound =>
      'Cette proposition n\'existe pas, ou elle se trouve dans un espace que vous ne pouvez pas ouvrir.';

  @override
  String get dispatchSettingsTitle => 'Planifications';

  @override
  String get dispatchLimitsLabel => 'Limites des planifications';

  @override
  String get dispatchLimitsSubtitle =>
      'Plafonds du nombre de planifications et surveillances que les agents peuvent détenir, et leurs valeurs par défaut.';

  @override
  String dispatchLimitRange(int max) {
    return 'De 1 à $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Par conversation';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Planifications actives ou en pause qu\'une conversation peut détenir.';

  @override
  String get dispatchLimitPerWorkspace => 'Dans l\'espace de travail';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Planifications actives ou en pause dans tout l\'espace de travail.';

  @override
  String get dispatchLimitCostCap => 'Plafond de coût par défaut (dollars)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Ce qu\'une planification peut dépenser au total si elle ne définit pas de plafond propre.';

  @override
  String get dispatchLimitZone => 'Fuseau horaire';

  @override
  String get dispatchLimitZoneHelp =>
      'Le fuseau dans lequel une planification cron est lue si elle n\'en nomme pas, et le fuseau du récapitulatif quotidien.';

  @override
  String get dispatchUnattendedLabel => 'Quand personne ne répond';

  @override
  String get dispatchUnattendedSubtitle =>
      'Combien de temps une exécution lancée par le serveur attend une personne, et quand part le récapitulatif quotidien de ce qui attend.';

  @override
  String get dispatchUnattendedExpiry => 'Demandes en attente (heures)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Passé ce délai, une approbation compte comme refusée et une question comme sans réponse. Les objectifs configurés pour répondre à leurs propres questions le font après 10 minutes.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return 'De $min à $max heures';
  }

  @override
  String get dispatchDigestHour => 'Récapitulatif quotidien à (heure)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'À $zone, le fuseau horaire ci-dessus.';
  }

  @override
  String get dispatchDigestHourRange => 'De 0 à 23';

  @override
  String get goalRecordCrumb => 'Objectif';

  @override
  String get goalNodeNeedsObjective => 'Rédigez l\'objectif.';

  @override
  String get goalNodeContractInvalid =>
      'Le contrat contient un champ qui dépasse sa limite ; il n\'est pas enregistré tant qu\'il n\'est pas corrigé.';

  @override
  String get goalNodeBudget => 'Budget (dollars)';

  @override
  String get goalNodeBudgetHelp =>
      'Le montant maximal que l\'objectif peut dépenser. Une fois épuisé, l\'objectif attend une personne.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Obligatoire : plus de 0, jusqu\'à $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Plafond de segments';

  @override
  String get goalNodeMaxRunsHelp =>
      'Facultatif. Le nombre maximal de segments (exécutions d\'agent) que l\'objectif peut prendre.';

  @override
  String get goalNodeDeadline => 'Échéance (heures)';

  @override
  String get goalNodeDeadlineHelp =>
      'Facultatif. Heures à compter du moment où l\'étape lance l\'objectif.';

  @override
  String goalNodeRange(int max) {
    return 'De 1 à $max, ou vide.';
  }

  @override
  String get goalNodeContract => 'Critères d\'achèvement';

  @override
  String get goalNodeContractHelp =>
      'Ce que signifie terminé : les critères que le relecteur vérifie, et les commandes qui doivent réussir.';

  @override
  String get nodeConfigObjective => 'Objectif';

  @override
  String pipelineRunGoalStep(String step) {
    return 'L\'étape $step poursuit un objectif';
  }

  @override
  String get pipelineRunOpenGoal => 'Ouvrir l\'objectif';

  @override
  String get pipelineRunHeldBudget =>
      'Cette exécution est retenue : elle a atteint son plafond de coût.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Cette exécution est retenue ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return '$spent dépensés sur $cap. Relevez le plafond et l\'exécution reprend.';
  }

  @override
  String get pipelineRunRaiseCap => 'Relever le plafond';

  @override
  String get pipelineRunRaiseCapTitle =>
      'Relever le plafond de coût de l\'exécution';

  @override
  String get pipelineRunCapRaised =>
      'Plafond relevé. L\'exécution reprend sous peu.';

  @override
  String get goalLaunchChecks => 'Vérifications';

  @override
  String get goalLaunchChecksHelp =>
      'Commandes qui doivent réussir avant que l\'objectif puisse se terminer. Facultatif.';

  @override
  String get goalLaunchFresh => 'Démarrer chaque segment à neuf';

  @override
  String get goalLaunchFreshHelp =>
      'Chaque exécution démarre sans l\'historique de la conversation, à partir de l\'objectif et de ses notes seulement.';

  @override
  String get goalLaunchAssume =>
      'Répondre à ses propres questions quand personne ne le fait';

  @override
  String get goalLaunchAssumeHelp =>
      'Après 10 minutes sans réponse, l\'agent énonce son hypothèse et poursuit, si les conditions d\'arrêt le permettent.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Repris à $time après la limite d\'utilisation de $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Annulé à $time. Il n\'a pas repris après la limite d\'utilisation de $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Expiré à $time sans reprise après la limite d\'utilisation de $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Pas repris après la limite d\'utilisation de $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'La commande /$command a été refusée.';
  }

  @override
  String get improvementRefusalQueued =>
      'Une revue de cette conversation attend déjà d\'être lancée.';

  @override
  String get workRefusalWakeQueueFull =>
      'Trop de relances attendent déjà ici. Réessayez quand certaines auront été exécutées.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person a relevé le plafond de dépenses de l\'exécution de $oldCap à $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Une personne';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Une modification acceptée de la compétence $skill n\'a pas pu être terminée, car la compétence a changé entre-temps. La proposition a été annulée.';
  }

  @override
  String get workFeedOpenImprovement => 'Ouvrir l\'amélioration';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages retenus à la limite d\'utilisation',
      one: '1 message retenu à la limite d\'utilisation',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Ils sont envoyés lorsque la personne pour qui l\'exécution travaille la reprend. Si elle n\'est pas reprise dans les 7 jours suivant la réinitialisation, ils sont retenus pour cette personne.';

  @override
  String get wakeKindRuleFolded =>
      'Un événement plus récent de la même surveillance a pris sa place.';

  @override
  String goalCardWaitingNext(String time) {
    return 'En attente de ce qu\'il a mis en place · revérifie d\'ici $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Saisissez au plus $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Le plafond est maintenant de $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Planifiée';

  @override
  String get scheduleWakeReasonWatch => 'Surveillance';

  @override
  String get scheduleWakeReasonLimitReset => 'Après une limite d\'utilisation';

  @override
  String get scheduleWakeStatePending => 'En attente';

  @override
  String get scheduleWakeStateHeld => 'Retenue';

  @override
  String get scheduleWakeStateClaimed => 'Démarrage';

  @override
  String get scheduleWakeStateDelivered => 'Livrée';

  @override
  String get scheduleWakeStateSkipped => 'Ignorée';

  @override
  String get scheduleWakeStateExpired => 'Expirée';

  @override
  String get scheduleWakeStateCancelled => 'Annulée';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'code $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements',
      one: '1 événement',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Aucune relance pour l\'instant.';

  @override
  String get scheduleWakesOlder => 'Afficher les plus anciennes';

  @override
  String get improvementCandidateStaged =>
      'La compétence proposée est enregistrée comme une révision distincte. L\'évaluer ne modifie pas la compétence active ; elle ne change que si la proposition est acceptée.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Il continue quand ce qu\'il attend arrive, ou revérifie à $time si rien n\'arrive.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Les messages retenus par une pause à la limite d\'utilisation ne peuvent pas être envoyés à la main pendant l\'attente.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Les messages retenus par une pause à la limite d\'utilisation ne peuvent pas être envoyés à la main pendant l\'attente. La limite se réinitialise à $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'La limite se réinitialise à $time. Ils sont envoyés lorsque la personne pour qui l\'exécution travaille la reprend.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'De $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'De quelqu\'un d\'autre';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Seule la personne qui a écrit un message retenu peut l\'envoyer.';

  @override
  String get steeringRefusalNotYours =>
      'Ces messages retenus sont ceux d\'une autre personne. Seule la personne qui en a écrit un peut l\'envoyer.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'Sur $pairedRuns exécutions appariées',
      one: 'Sur 1 exécution appariée',
    );
    return '$_temp0, la modification en a résolu $candidateSolved et la compétence actuelle $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches ont moins bien réussi avec la modification.',
      one: '1 tâche a moins bien réussi avec la modification.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches ont coûté plus cher avec la modification.',
      one: '1 tâche a coûté plus cher avec la modification.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exécutions ont rencontré une erreur du harnais.',
      one: '1 exécution a rencontré une erreur du harnais.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'L\'évaluation ne s\'est pas déroulée en entier.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Expire à $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          '$person a mis en pause la planification de l\'agent de cette conversation.',
      'other': '$person a mis en pause la planification de $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Seule la personne qui a lancé l\'exécution du pipeline peut approuver l\'achèvement de cet objectif.';

  @override
  String get goalCardObjective => 'L\'objectif';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent sur $cap, en comptant chaque planification de sa chaîne';
  }

  @override
  String get ccLoading => 'Chargement';

  @override
  String get ccProgress => 'Progression';

  @override
  String get ccBreadcrumb => 'Fil d\'Ariane';

  @override
  String get ccDialog => 'Boîte de dialogue';

  @override
  String get ccResize => 'Redimensionner';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (non vérifié)';
  }

  @override
  String prRowSelect(String title) {
    return 'Sélectionner $title';
  }

  @override
  String get prTableSelectAll => 'Sélectionner toutes les demandes de tirage';

  @override
  String get generalSectionWakes => 'Relances';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relances',
      one: '1 relance',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en attente',
      one: '1 en attente',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Réveillé par $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count constats',
      one: '1 constat',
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
    return '$count ouvert(s)';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status par $actor';
  }

  @override
  String get documents => 'Documents';

  @override
  String get documentsRecent => 'Récents';

  @override
  String get documentsMine => 'Mes documents';

  @override
  String get documentsSharedWithMe => 'Partagés avec moi';

  @override
  String get documentsRecentlyDeleted => 'Supprimés récemment';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Nouveau document';

  @override
  String get documentsNewCanvas => 'Nouveau canvas';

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
  String get documentsPinned => 'Épinglés';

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
  String get documentShare => 'Partager';

  @override
  String get documentShareMenu => 'Partager…';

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
  String get documentDelete => 'Supprimer';

  @override
  String get documentRestore => 'Restaurer';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Éditer';

  @override
  String get documentEditorSplit => 'Partagé';

  @override
  String get documentEditorPreview => 'Aperçu';

  @override
  String get documentSaving => 'Enregistrement…';

  @override
  String get documentSaved => 'Enregistré';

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
  String get documentCanvasToolSelect => 'Sélectionner';

  @override
  String get documentCanvasToolHand => 'Main';

  @override
  String get documentCanvasToolDraw => 'Dessiner';

  @override
  String get documentCanvasToolEraser => 'Gomme';

  @override
  String get documentCanvasToolArrow => 'Flèche';

  @override
  String get documentCanvasToolText => 'Texte';

  @override
  String get documentCanvasToolRectangle => 'Rectangle';

  @override
  String get documentCanvasToolEllipse => 'Ellipse';

  @override
  String get documentCanvasToolDiamond => 'Losange';

  @override
  String get documentCanvasToolLine => 'Ligne';

  @override
  String get documentCanvasToolLaser => 'Pointeur laser';

  @override
  String get documentCanvasToolFill => 'Remplissage';

  @override
  String get documentCanvasToolEmbed => 'Intégrer';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name est trop volumineux. Un tableau accepte les fichiers jusqu\'à $megabytes Mo.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoi de $count fichiers en cours',
      many: 'Envoi de $count fichiers en cours',
      one: 'Envoi de $count fichier en cours',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers envoyés',
      many: '$count fichiers envoyés',
      one: '$count fichier envoyé',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent sur $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'En attente';

  @override
  String get documentCanvasUploadPaused => 'En pause';

  @override
  String get documentCanvasUploadPause => 'Suspendre l\'envoi';

  @override
  String get documentCanvasUploadResume => 'Reprendre l\'envoi';

  @override
  String get documentCanvasUploadCancel => 'Annuler l\'envoi';

  @override
  String get documentCanvasToolLock => 'Garder l’outil actif après le dessin';

  @override
  String get documentCanvasMoreTools => 'Plus d’outils';

  @override
  String get documentCanvasMoreActions => 'Plus d’actions';

  @override
  String get documentCanvasStyle => 'Style';

  @override
  String get documentCanvasOrder => 'Ordre';

  @override
  String get documentCanvasBringToFront => 'Mettre au premier plan';

  @override
  String get documentCanvasBringForward => 'Avancer d’un niveau';

  @override
  String get documentCanvasSendBackward => 'Reculer d’un niveau';

  @override
  String get documentCanvasSendToBack => 'Mettre en arrière-plan';

  @override
  String get documentCanvasAlign => 'Aligner';

  @override
  String get documentCanvasAlignLeft => 'Aligner à gauche';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Centrer horizontalement';

  @override
  String get documentCanvasAlignRight => 'Aligner à droite';

  @override
  String get documentCanvasAlignTop => 'Aligner en haut';

  @override
  String get documentCanvasAlignCenterVertical => 'Centrer verticalement';

  @override
  String get documentCanvasAlignBottom => 'Aligner en bas';

  @override
  String get documentCanvasDistributeHorizontal => 'Répartir horizontalement';

  @override
  String get documentCanvasDistributeVertical => 'Répartir verticalement';

  @override
  String get documentCanvasGroup => 'Grouper';

  @override
  String get documentCanvasUngroup => 'Dissocier';

  @override
  String get documentCanvasLink => 'Lien';

  @override
  String get documentCanvasLock => 'Verrouiller';

  @override
  String get documentCanvasUnlock => 'Déverrouiller';

  @override
  String get documentCanvasStrokeColor => 'Couleur du contour';

  @override
  String get documentCanvasBackgroundColor => 'Couleur de fond';

  @override
  String get documentCanvasColorTransparent => 'Transparent';

  @override
  String get documentCanvasOpacity => 'Opacité';

  @override
  String get documentCanvasSolid => 'Plein';

  @override
  String get documentCanvasStrokeWidth => 'Épaisseur du trait';

  @override
  String get documentCanvasWidthThin => 'Fin';

  @override
  String get documentCanvasWidthMedium => 'Moyen';

  @override
  String get documentCanvasWidthBold => 'Épais';

  @override
  String get documentCanvasWidthExtraBold => 'Très épais';

  @override
  String get documentCanvasStrokeStyle => 'Style de trait';

  @override
  String get documentCanvasStrokeDashed => 'Tirets';

  @override
  String get documentCanvasStrokeDotted => 'Pointillés';

  @override
  String get documentCanvasEdges => 'Angles';

  @override
  String get documentCanvasSharp => 'Vifs';

  @override
  String get documentCanvasRound => 'Arrondis';

  @override
  String get documentCanvasArrowType => 'Type de flèche';

  @override
  String get documentCanvasArrowSharpElbow => 'Coude vif';

  @override
  String get documentCanvasArrowheadStart => 'Pointe de début';

  @override
  String get documentCanvasArrowheadEnd => 'Pointe de fin';

  @override
  String get documentCanvasArrowheadNone => 'Aucune';

  @override
  String get documentCanvasArrowheadBar => 'Barre';

  @override
  String get documentCanvasArrowheadDot => 'Point';

  @override
  String get documentCanvasArrowheadTriangle => 'Triangle';

  @override
  String get documentCanvasFont => 'Police';

  @override
  String get documentCanvasFontNormal => 'Normale';

  @override
  String get documentCanvasFontCode => 'Code';

  @override
  String get documentCanvasFontSize => 'Taille de police';

  @override
  String get documentCanvasSizeSmall => 'Petite';

  @override
  String get documentCanvasSizeMedium => 'Moyenne';

  @override
  String get documentCanvasSizeLarge => 'Grande';

  @override
  String get documentCanvasSizeExtraLarge => 'Très grande';

  @override
  String get documentCanvasTextAlign => 'Alignement du texte';

  @override
  String get documentCanvasTextAlignCenter => 'Centrer';

  @override
  String get documentCanvasTextAlignMiddle => 'Milieu';

  @override
  String get documentCanvasLinkEdit => 'Modifier le lien';

  @override
  String get documentCanvasFindHint => 'Rechercher dans le tableau';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current sur $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Aucun résultat';

  @override
  String get documentCanvasFindPrevious => 'Résultat précédent';

  @override
  String get documentCanvasFindNext => 'Résultat suivant';

  @override
  String get documentCanvasMinimap => 'Mini-carte';

  @override
  String get documentCanvasMinimapShow => 'Afficher la mini-carte';

  @override
  String get documentCanvasMinimapHide => 'Masquer la mini-carte';

  @override
  String get documentCanvasExitZenMode => 'Quitter le mode zen';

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
  String get documentRoleOwner => 'Propriétaire';

  @override
  String get documentRoleEditor => 'Éditeur';

  @override
  String get documentRoleViewer => 'Lecteur';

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
      'Ce document a été modifié ailleurs pendant votre édition. Choisissez la version à conserver.';

  @override
  String get documentConflictKeepMine => 'Garder ma version';

  @override
  String get documentConflictLoadLatest => 'Charger la dernière version';

  @override
  String get documentSaveFailed => 'Non enregistré';

  @override
  String documentBlockHeading(int level) {
    return 'Titre $level';
  }

  @override
  String get documentBlockCallout => 'Encadré';

  @override
  String get documentImagesFileType => 'Images';

  @override
  String get documentIconFileText => 'Document';

  @override
  String get documentIconWorkflow => 'Flux';

  @override
  String get documentIconRocket => 'Lancement';

  @override
  String get documentIconLayers => 'Architecture';

  @override
  String get documentIconCode => 'Code';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Calcul';

  @override
  String get documentIconNetwork => 'Réseau';

  @override
  String get documentIconBug => 'Bug';

  @override
  String get documentIconShield => 'Sécurité';

  @override
  String get documentIconKeyRound => 'Clés';

  @override
  String get documentIconCompass => 'Feuille de route';

  @override
  String get documentIconBookMarked => 'Manuel';

  @override
  String get documentIconNotebookText => 'Notes';

  @override
  String get documentIconLightbulb => 'Idée';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Agent';

  @override
  String get documentIconTarget => 'Objectif';

  @override
  String get documentIconFlag => 'Jalon';

  @override
  String get documentIconFlame => 'Tendance';

  @override
  String get documentIconTrophy => 'Réussite';

  @override
  String get documentIconUsers => 'Équipe';

  @override
  String get documentIconFolder => 'Collection';

  @override
  String get documentIconGlobe => 'Public';

  @override
  String get triggerEventReviewBecameStale => 'Revue obsolète';

  @override
  String get triggerReviewBecameStaleHelp =>
      'De nouveaux commits ont invalidé une revue de PR active.';

  @override
  String get reviewSeverityCritical => 'Critique';

  @override
  String get reviewSeverityMajor => 'Majeure';

  @override
  String get reviewSeverityMinor => 'Mineure';

  @override
  String get reviewSeverityTrivial => 'Mineure (détail)';

  @override
  String get reviewSeverityInfo => 'Info';

  @override
  String get reviewVerdictShip => 'Valider';

  @override
  String get reviewVerdictHold => 'En attente';

  @override
  String get reviewVerdictBlock => 'Bloquer';

  @override
  String get reviewSuggestedChange => 'Modification suggérée';

  @override
  String get reviewFilters => 'Filtres';

  @override
  String get reviewClearFilters => 'Effacer';

  @override
  String get reviewFindingReply => 'Répondre';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Fonctionnalités à essayer avant qu\'elles soient terminées. Chacune indique ce qui arrive à votre travail lorsqu\'elle est désactivée.';

  @override
  String get settingsLabsEmptyTitle => 'Rien à essayer pour le moment';

  @override
  String get settingsLabsEmptyDescription =>
      'Une fonctionnalité encore en test apparaît ici avec son propre interrupteur. Tout ce qui fait partie de cette version est déjà activé pour tout le monde.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Bêta';

  @override
  String get settingsMaintenance => 'Maintenance';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnostics et confidentialité, sauvegardes et version de ce serveur.';

  @override
  String settingsChangedCount(int count) {
    return '$count modifiés';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Rétablir les valeurs par défaut de l\'appareil';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Rétablir les valeurs par défaut de l\'appareil ?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm =>
      'Rétablir les valeurs par défaut';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Tous les réglages de cette page sont déjà à leur valeur par défaut.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Le sandboxing se réactive avec le backend choisi automatiquement, l\'ordinateur reste éveillé pendant que les agents travaillent, et la journalisation se désactive. Les rapports de plantage et le partage des diff restent comme vous les avez réglés. Seul cet appareil change.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'L\'icône de la barre d\'état système s\'affiche à nouveau, fermer la fenêtre laisse l\'application en marche, et un lancement à l\'ouverture de session ouvre la fenêtre. Le lancement de l\'application à l\'ouverture de session n\'est pas modifié. Seul cet appareil change.';

  @override
  String get settingsDesktopAppOnly =>
      'Disponible dans l\'application de bureau.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Installez libmpv sur cet ordinateur et redémarrez l\'application pour choisir où le son est diffusé.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Le navigateur exécute la version diffusée par ce site, donc les mises à jour arrivent lorsque le site est mis à jour.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Le blocage de contenu fonctionne dans le lecteur intégré de l\'application de bureau.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Le lecteur intégré n\'est pas disponible ici. Les articles s\'ouvrent dans votre navigateur.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Activez le blocage des publicités et des traqueurs pour utiliser les listes de filtres.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Activez le blocage des publicités et des traqueurs pour choisir les sites de confiance.';

  @override
  String get notificationsOffSoundReason =>
      'Activez les notifications pour choisir un son.';

  @override
  String get notificationsOffScheduleReason =>
      'Activez les notifications pour définir quand elles arrivent.';

  @override
  String get notificationsOffEventsReason =>
      'Activez les notifications pour choisir les événements qui vous notifient.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted sur $total en sourdine';
  }

  @override
  String get notificationsQuietHoursWindow => 'Heures';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Début et fin, au format 24 heures.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Seul un administrateur de l\'espace de travail peut inviter des membres.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Ajoutez un deuxième compte pour configurer la rotation.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Activez le sandboxing pour choisir un backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request prête à être relue';

  @override
  String get settingsPreviewSampleBody =>
      'Deux agents ont terminé leurs modifications et toutes les vérifications ont réussi.';

  @override
  String get settingsPreviewSampleCaption => 'En attente d\'un relecteur';

  @override
  String get settingsSearchHint => 'Rechercher dans les paramètres';

  @override
  String settingsSearchNoResults(String query) {
    return 'Aucun paramètre ne correspond à « $query ».';
  }

  @override
  String get settingsSearchClear => 'Effacer la recherche';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Valider les modifications indexées';

  @override
  String get scmMenuCommitAll => 'Valider toutes les modifications';

  @override
  String get scmMenuUndoLastCommit => 'Annuler la dernière validation';

  @override
  String get scmMenuAmend => 'Modifier la dernière validation';

  @override
  String get scmMenuAmendStaged =>
      'Modifier la dernière validation avec l\'index';

  @override
  String get scmMenuAmendAll =>
      'Modifier la validation avec toutes les modifications';

  @override
  String get scmMenuCopyPatch => 'Copier comme patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Synchroniser';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Branche';

  @override
  String get scmMenuMerge => 'Fusionner…';

  @override
  String get scmMenuRebase => 'Rebaser…';

  @override
  String get scmMenuCreate => 'Créer…';

  @override
  String get scmMenuRename => 'Renommer…';

  @override
  String get scmMenuDelete => 'Supprimer…';

  @override
  String get scmMenuDeleteRemote => 'Supprimer sur le distant…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (inclure les fichiers non suivis)';

  @override
  String get scmMenuStashStaged => 'Stash des modifications indexées';

  @override
  String get scmMenuStashApplyLatest => 'Appliquer le dernier stash';

  @override
  String get scmMenuStashApply => 'Appliquer…';

  @override
  String get scmMenuStashPopLatest => 'Pop du dernier stash';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Supprimer…';

  @override
  String get scmMenuStashDropAll => 'Supprimer tous les stashes…';

  @override
  String get scmPickMergeBranch => 'Choisir une branche à fusionner';

  @override
  String get scmPickRebaseBranch => 'Choisir la branche sur laquelle rebaser';

  @override
  String get scmRenameBranchTitle => 'Renommer la branche';

  @override
  String get scmPickDeleteBranch => 'Choisir une branche à supprimer';

  @override
  String get scmPickDeleteRemoteBranch =>
      'Choisir une branche distante à supprimer';

  @override
  String get scmCreateTagTitle => 'Créer une étiquette';

  @override
  String get scmTagName => 'Nom de l\'étiquette';

  @override
  String get scmTagMessage => 'Message (facultatif)';

  @override
  String get scmPickDeleteTag => 'Choisir une étiquette à supprimer';

  @override
  String get scmPickDeleteRemoteTag =>
      'Choisir une étiquette à supprimer sur le distant';

  @override
  String get scmPickStashApply => 'Choisir un stash à appliquer';

  @override
  String get scmPickStashPop => 'Choisir un stash à pop';

  @override
  String get scmPickStashDrop => 'Choisir un stash à supprimer';

  @override
  String get scmNoStashes => 'Aucun stash';

  @override
  String get scmNothingToPick => 'Rien à choisir';

  @override
  String get scmDeleteUnmergedTitle => 'Supprimer la branche non fusionnée ?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ contient des validations qui n\'existent sur aucune autre branche. La supprimer les fait perdre.';
  }

  @override
  String get scmDeleteRemoteBranchTitle =>
      'Supprimer la branche sur le distant ?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ est supprimée du distant pour tout le monde.';
  }

  @override
  String get scmDeleteRemoteTagTitle =>
      'Supprimer l\'étiquette sur le distant ?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ est supprimée du distant pour tout le monde.';
  }

  @override
  String get scmDropStashTitle => 'Supprimer le stash ?';

  @override
  String get scmDropStashBody => 'Les modifications de ce stash sont perdues.';

  @override
  String get scmDropAllStashesTitle => 'Supprimer tous les stashes ?';

  @override
  String get scmDropAllStashesBody =>
      'Les modifications de chaque stash de cette copie de travail sont perdues.';

  @override
  String get scmDrop => 'Supprimer';

  @override
  String get scmPulled => 'Pull effectué';

  @override
  String get scmUpToDate => 'Déjà à jour';

  @override
  String get scmPullFailed => 'Échec du pull';

  @override
  String get scmFetched => 'Fetch effectué';

  @override
  String get scmCommitUndone => 'Dernière validation annulée';

  @override
  String scmMerged(String ref) {
    return 'Fusion de ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebasé sur ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Renommée en ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Branche ⁨$branch⁩ supprimée';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Branche ⁨$branch⁩ supprimée sur le distant';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Étiquette ⁨$tag⁩ créée';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Étiquette ⁨$tag⁩ supprimée';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Étiquette ⁨$tag⁩ supprimée sur le distant';
  }

  @override
  String get scmStashed => 'Stash créé';

  @override
  String get scmStashApplied => 'Stash appliqué';

  @override
  String get scmStashDropped => 'Stash supprimé';

  @override
  String get scmStashesDropped => 'Tous les stashes supprimés';

  @override
  String get scmStashConflict =>
      'Appliqué avec des conflits. Résolvez-les dans les fichiers. Le stash a été conservé.';

  @override
  String get scmCommitMessageNeeded =>
      'Saisissez d\'abord un message de validation';

  @override
  String get scmNoPatch => 'Aucune modification à copier';

  @override
  String get scmActionFailed => 'Git n\'a pas pu effectuer cette action';

  @override
  String get scmRefusalNoWorktree =>
      'Cet espace n\'a pas de copie de travail du dépôt';

  @override
  String get scmRefusalDetached => 'Passez d\'abord sur une branche';

  @override
  String get scmRefusalInvalidName => 'Ce nom n\'est pas valide';

  @override
  String get scmRefusalUnknownRef => 'Il n\'existe plus';

  @override
  String get scmRefusalExists => 'Ce nom est déjà utilisé';

  @override
  String get scmRefusalDirty =>
      'Validez ou abandonnez d\'abord les modifications';

  @override
  String get scmRefusalConflict =>
      'Il y aurait un conflit, rien n\'a été modifié';

  @override
  String get scmRefusalNothingToUndo =>
      'Il n\'y a pas de validation antérieure vers laquelle revenir';

  @override
  String get scmRefusalCurrentBranch => 'Changez d\'abord de branche';

  @override
  String get scmRefusalNotMerged =>
      'La branche contient des validations non fusionnées';

  @override
  String get scmRefusalDefaultBranch =>
      'La branche par défaut ne peut pas être supprimée ici';

  @override
  String get scmRefusalStackLayer => 'Cette branche fait partie de la pile';

  @override
  String get scmRefusalNothingToStash =>
      'Aucune modification à mettre en stash';

  @override
  String get scmRefusalSharedStash =>
      'Les stashes ne sont pas disponibles dans cette copie de travail';

  @override
  String get scmRefusalTooLarge =>
      'Les modifications sont trop volumineuses pour être copiées';
}

/// The translations for French, as used in Canada (`fr_CA`).
class AppLocalizationsFrCa extends AppLocalizationsFr {
  AppLocalizationsFrCa() : super('fr_CA');

  @override
  String get pairClientNameHint => 'Nommez ce client (ex. ordinateur portatif)';

  @override
  String get pairScanQr =>
      'Scannez ce code QR avec l\'appareil photo de votre téléphone pour l\'associer.';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Calendrier déconnecté';

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Reconnectez votre calendrier pour reprendre la synchronisation';

  @override
  String get notifyCalendarAuthExpired =>
      'Lorsqu\'un compte de calendrier doit être reconnecté';

  @override
  String get newsfeed => 'Fil de nouvelles';

  @override
  String get newsfeedLabel => 'Fil de nouvelles';

  @override
  String get newsfeedSettingsTitle => 'Paramètres du fil de nouvelles';

  @override
  String get notificationGroupCalendar => 'Calendrier';

  @override
  String get meetingAutoDetectDescription =>
      'Surveille le calendrier et les applis de visioconférence, et propose d\'enregistrer au début d\'une réunion.';

  @override
  String get emailLabel => 'Courriel';

  @override
  String get gitAuthorEmailLabel => 'Courriel d\'auteur git';

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · associé par courriel';
  }

  @override
  String get settingsProfileDescription =>
      'Votre nom, votre courriel et l\'identité git dans cet espace de travail. Changer d\'espace change cette superposition; le nom d\'utilisateur, la connexion et les appareils restent sur votre compte, dans Vous → Profil.';

  @override
  String get ssoEmailAttributeLabel => 'Attribut courriel';

  @override
  String profileTeamMembers(int count) {
    return 'Membres : $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Aucune demande de tirage de $team dans cet espace de travail';
  }

  @override
  String get profilePrStateFilterLabel =>
      'Filtrer les demandes de tirage par état';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Essayez un autre titre ou numéro de demande de tirage';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Le bot de l\'application commente, examine et interroge les demandes de tirage des dépôts de cet espace de travail.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Connectez-vous à $forge pour voir les demandes de tirage de $count dépôts de plus',
      one:
          'Connectez-vous à $forge pour voir les demandes de tirage d\'un dépôt de plus',
    );
    return '$_temp0';
  }

  @override
  String get forgeTokenEmailLabel => 'Courriel du compte Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Saisissez l\'adresse courriel de votre compte Atlassian.';

  @override
  String get forgeTokenBitbucketHint =>
      'Les jetons d\'API Bitbucket s\'utilisent avec le courriel du compte Atlassian qui les a créés.';

  @override
  String get automationTokensRepoHint =>
      'Le travail en arrière-plan sur GitLab et Bitbucket, comme les mises à jour des demandes de tirage, les commentaires de revue IA et les merge requests que personne n\'a demandées, utilise un jeton d\'accès de bot, jamais celui d\'une personne. Le jeton propre d\'un dépôt l\'emporte sur celui de l\'espace de travail.';

  @override
  String get automationTokenBitbucketHint =>
      'Collez un jeton d\'accès de dépôt, de projet ou d\'espace de travail avec la lecture du dépôt, plus l\'écriture des demandes de tirage pour les commentaires et les demandes de tirage. Votre propre jeton d\'API se place sous Vous → Profil, pas ici.';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Vous êtes l’auteur et le committer, sous l’adresse courriel que votre forge a vérifiée pour votre connexion. Cela couvre les conversations avec les agents, les pipelines que vous lancez et les commits que vous faites dans l’éditeur.';

  @override
  String get settingsCommitSigningAddDescription =>
      'Un commit n’apparaît comme vérifié que si vous êtes aussi connecté à cette forge dans l’espace de travail : la forge garantit ainsi votre adresse courriel.';

  @override
  String get accountSectionDescription =>
      'Votre nom d’utilisateur et votre nom vous suivent dans chaque espace de travail. Un espace de travail peut afficher un autre nom ou une autre adresse courriel : réglez-les dans Espace de travail → Profil et identité.';

  @override
  String personTokenNarrowScope(String scope) {
    return 'Ce jeton n’a pas la portée $scope, nécessaire pour relire et commenter. Créez-en un qui l’a.';
  }

  @override
  String get settingsCommitsNoHooks =>
      'Les commits faits dans l’éditeur de l’application n’exécutent aucun hook Git du dépôt, comme avec git commit --no-verify : le serveur exécute Git sur son propre hôte, dans un arbre que les agents et les demandes de tirage peuvent modifier.';

  @override
  String get settingsServerPeopleDescription =>
      'Tous les comptes de ce serveur, et l’état de confirmation de leur adresse courriel.';

  @override
  String get serverPeopleOwnerOnly =>
      'Seul le propriétaire du serveur peut voir tous les comptes et confirmer les adresses courriel.';

  @override
  String get serverPeopleEmailNotConfirmed => 'Courriel non confirmé';

  @override
  String get serverPeopleConfirmEmail => 'Confirmer le courriel';

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person peut relire les demandes de tirage dans $repo';
  }

  @override
  String get wakeOriginGoalReview => 'Révision de l\'objectif';

  @override
  String get wakeOriginImprovementReview => 'Révision d\'amélioration';

  @override
  String get wakeKindGoalReviewStale =>
      'L\'objectif a changé depuis la demande de cette révision.';

  @override
  String get goalRefusalNotInReview =>
      'Cet objectif n\'attend pas de révision.';

  @override
  String get goalCardNeedsReview =>
      'En attente de révision : il affirme être terminé, et rien ne l\'a confirmé';

  @override
  String get notifGoalNeedsReview => 'Un objectif attend votre révision';

  @override
  String get inboxGoalNeedsReview => 'L\'objectif attend une révision';

  @override
  String get improvementRefusalReviewCooldown =>
      'Cette conversation a été révisée récemment. Réessayez plus tard.';

  @override
  String get scheduleTriggerPrChecks =>
      'Quand les vérifications de la demande de tirage se terminent';

  @override
  String get scheduleTriggerPrReview =>
      'Quand la demande de tirage reçoit une révision ou une réponse';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Quand $pr reçoit une révision ou une réponse';
  }

  @override
  String get scheduleTriggerPrMerged =>
      'Quand la demande de tirage est fusionnée';

  @override
  String get goalNextVerifying =>
      'Quand les vérifications et la révision se terminent, il se clôt ou continue de travailler.';

  @override
  String get goalContractChecksHelp =>
      'Le serveur les exécute quand l\'agent dit avoir terminé. Un objectif sans vérification ne repose que sur la révision.';

  @override
  String get goalVerificationReview => 'Révision';

  @override
  String get goalVerificationNoVerdict => 'Pas encore de révision.';

  @override
  String get improvementRefusalQueued =>
      'Une révision de cette conversation attend déjà d\'être lancée.';

  @override
  String get documentCanvasUngroup => 'Dégrouper';

  @override
  String get documentCanvasMinimapHide => 'Cacher la mini-carte';
}
