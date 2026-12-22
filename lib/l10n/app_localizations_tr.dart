// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Şu anda gönderilemedi: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Yanıtınız iletilmedi. Soru zaten yanıtlanmış olabilir ya da ajan beklemeyi bırakmış olabilir.';

  @override
  String get succeeded => 'Başarılı';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Yeniden dene #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Başlatılıyor · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Canlı etkinlik takip ediliyor';

  @override
  String get agentActivityJumpToLatest => 'En sona git';

  @override
  String get agentActivityLoadFailed =>
      'Bu çalıştırmanın etkinliği yüklenemedi';

  @override
  String get agentActivityNotRecorded =>
      'Bu çalıştırma için etkinlik kaydedilmedi';

  @override
  String get agentActivityNotRecordedHint =>
      'Etkinlik yakalama açılmadan biten çalıştırmaların zaman çizelgesi yok.';

  @override
  String get agentActivityRunUnavailable =>
      'Bu çalıştırma artık kullanılamıyor';

  @override
  String agentActivitySubagentOf(String agent) {
    return '$agent alt ajanı';
  }

  @override
  String get agentActivityUnsupported =>
      'Bağlı sunucuda etkinlik yakalama kullanılamıyor';

  @override
  String get agentActivityUnsupportedHint =>
      'En son sunucu derlemesini almak için uygulamayı yeniden başlatın.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Bağlı sunucuyu güncelle ve cc_server sürecini yeniden başlat.';

  @override
  String get agentActivityWaiting => 'Etkinlik bekleniyor…';

  @override
  String get created => 'Oluşturuldu';

  @override
  String dictationStart(String shortcut) {
    return 'Dikteyi başlat ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Dikteyi durdur ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Konuşmak için basılı tut ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Bırakarak durdur';

  @override
  String get dictationFinalizing => 'Sonlandırılıyor…';

  @override
  String get dictationListening => 'Dinleniyor…';

  @override
  String get dictationUnavailable =>
      'Dikte için sunucu makinesinde bir ses modeli gerekir. Ses ayarlarından kurun.';

  @override
  String get dictationFailedToStart => 'Dikte başlatılamadı';

  @override
  String get dictationHoldToTalkTitle => 'Konuşmak için basılı tut';

  @override
  String get dictationHoldToTalkDescription =>
      'Dikte etmek için mikrofon düğmesini veya kısayolu basılı tutun, durdurmak için bırakın. Kapalıyken başlatmak için bir kez, durdurmak için tekrar basın.';

  @override
  String get focusConversation => 'Sohbete odaklan';

  @override
  String get ideAgentActivity => 'Ajan etkinliği';

  @override
  String get keybindingPushToTalk => 'Bas konuş';

  @override
  String get agentPermissions => 'Ajan izinleri';

  @override
  String get agentPermissionsSettingsDescription =>
      'Ajanların kendi başına neler yapabileceğini, önce neyi sormaları gerektiğini ya da hiç yapamayacaklarını çalışma alanı veya alan bazında belirleyin.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Her etki türü için bir karar belirleyin. Kurallar basamaklanır: alan kuralı çalışma alanınınkini, çalışma alanı kuralı da kip ön ayarını geçersiz kılar. En özgül kural geçerli olur.';

  @override
  String get guardrailLoading => 'Kurallar yükleniyor…';

  @override
  String get guardrailRulesLoadFailed => 'İzin kuralları yüklenemedi.';

  @override
  String get guardrailScopeWorkspace => 'Çalışma alanı';

  @override
  String get guardrailScopeSpace => 'Space';

  @override
  String get guardrailSelectSpace => 'Bir space seçin';

  @override
  String get guardrailNoSpaces => 'Bu çalışma alanında henüz space yok.';

  @override
  String get guardrailClassFileDelete => 'Dosya sil';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Çalışma ağacının dışına yaz';

  @override
  String get guardrailClassGitCommit => 'Commit oluştur';

  @override
  String get guardrailClassGitPush => 'Uzak depoya push et';

  @override
  String get guardrailClassPrCreate => 'Pull request aç';

  @override
  String get guardrailClassPrPublish => 'Pull request güncelle veya birleştir';

  @override
  String get guardrailClassVendorSyncWrite => 'Harici takip sistemine yaz';

  @override
  String get guardrailClassNetworkEgress => 'Ağa eriş';

  @override
  String get guardrailClassSecretAccess => 'Bir secret oku';

  @override
  String get guardrailClassPackageInstall => 'Paket kur';

  @override
  String get guardrailClassProcessSpawn => 'Süreç çalıştır';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Çalışma alanı yapısını değiştir';

  @override
  String get guardrailClassEnclosureControl => 'Bir enclosure’ı (rig) yönet';

  @override
  String get navRigs => 'Rigs';

  @override
  String get rigsUnsupportedServer =>
      'Bu sunucu hiçbir rig yüzeyini barındıramaz. Kullanmak istediğiniz makinenin ana makine gereksinimlerini kontrol edin.';

  @override
  String get rigSurfaceComputer => 'Bilgisayar';

  @override
  String get rigSurfaceBrowser => 'Tarayıcı';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'iOS Simülatörü';

  @override
  String get rigSurfaceAppWindow => 'Uygulama penceresi';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Makinenizden yalıtılmış, tek kullanımlık bir $engine. Aynı sayfayı yan yana karşılaştırmak için başka bir engine açın.';
  }

  @override
  String get rigPhaseReady => 'Hazır';

  @override
  String get rigPhaseStarting => 'Başlatılıyor';

  @override
  String get rigPhaseParked => 'Park halinde';

  @override
  String get rigPhaseClosing => 'Kapatılıyor';

  @override
  String get rigPhaseClosed => 'Kapalı';

  @override
  String get rigPhaseFailed => 'Başarısız';

  @override
  String get rigPhaseUnknown => 'Bilinmiyor';

  @override
  String get rigNotAccelerated => 'Öykünülmüş';

  @override
  String get rigAudioListen => 'Makineyi dinle';

  @override
  String get rigAudioMute => 'Makineyi sessize al';

  @override
  String get rigYouHaveControl => 'Kontrol sizde';

  @override
  String get rigBackendAvailable => 'Kullanılabilir';

  @override
  String get rigBackendUnavailable => 'Kullanılamıyor';

  @override
  String get rigEgressNotEnforced =>
      'Bu backend\'de ağ kapsüllü değil — bağlantıyı kendi yönetiyor.';

  @override
  String get rigStartMachine => 'Makineyi başlat';

  @override
  String get rigStartHint =>
      'Bu konuşma için sizin ve ajanlarınızın paylaştığı tek kullanımlık bir sanal makine başlatır. Kapandığında yok edilir; içindeki hiçbir şey bilgisayarınıza dokunmaz.';

  @override
  String get rigStartAndroidHint =>
      'Sunucuda zaten çalışan bir Android emülatörüne bağlanır. Ağ erişimi yalıtılmamıştır.';

  @override
  String get rigStartIosHint =>
      'Bir macOS sunucusunda geçici bir iOS Simülatörü oluşturur. Test ortamı kapatıldığında silinir; ağ erişimi yalıtılmamıştır.';

  @override
  String get rigTechnicalDetails => 'Teknik ayrıntılar';

  @override
  String get rigStopMachine => 'Makineyi durdur';

  @override
  String get rigHomeButton => 'Ana ekran';

  @override
  String get rigRotateClockwise => 'Saat yönünde döndür';

  @override
  String get rigRotateCounterclockwise => 'Saat yönünün tersine döndür';

  @override
  String get rigTakeScreenshot => 'Ekran görüntüsü al';

  @override
  String get rigScreenshotSaved => 'Ekran görüntüsü kaydedildi';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Ekran görüntüsü kaydedilemedi: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Bu sunucu bu tür bir makine barındıramaz.';

  @override
  String get rigTabNeedsConversation =>
      'Önce bir konuşma açın — makine bir konuşmaya aittir, böylece siz ve ajanlarınız aynı ekrana bakarsınız.';

  @override
  String get ideMenuSectionTools => 'Araçlar';

  @override
  String get ideMenuSectionMachines => 'Makineler';

  @override
  String get ideMenuSectionReopen => 'Yeniden aç';

  @override
  String get ideMenuSearchHint => 'Ara';

  @override
  String get ideMenuNoMatches => 'Eşleşme yok';

  @override
  String get rigMenuComputer => 'Bilgisayar';

  @override
  String get rigMenuBrowser => 'Tarayıcı';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'iOS Simülatörü';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return '$name kapatılsın mı?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'Makine arka planda çalışmaya devam eder — kenar çubuğundan istediğiniz zaman yeniden açın. Belleğini şimdi boşaltmak için kapatın.';

  @override
  String get ideCloseKeepBodyShell =>
      'Komut arka planda çalışmaya devam eder — kenar çubuğundan shell\'i istediğiniz zaman yeniden açın. Şimdi yaptığını durdurmak için sonlandırın.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Ajan arka planda çalışmaya devam eder — kenar çubuğundan konuşmayı istediğiniz zaman yeniden açın. Çalışmayı şimdi bitirmek için durdurun.';

  @override
  String get ideCloseKeepRunning => 'Çalışmaya devam et';

  @override
  String get ideCloseShutDownMachine => 'Kapat';

  @override
  String get ideCloseEndShell => 'Shell\'i sonlandır';

  @override
  String get ideCloseStopAgent => 'Ajanı durdur';

  @override
  String get rigsSettingsSubtitle =>
      'Bu sunucunun açabilecekleri, ihtiyaç duyduğu temel imajlar ve şu an çalışan makineler';

  @override
  String get rigsCapabilitiesTitle => 'Bu sunucu';

  @override
  String get rigInstallIosAutomation => 'iOS otomasyon köprüsünü yükle';

  @override
  String get rigInstallingIosAutomation => 'iOS otomasyon köprüsü yükleniyor…';

  @override
  String get rigIosAutomationInstalled => 'iOS otomasyon köprüsü yüklendi';

  @override
  String get rigsImagesTitle => 'Temel imajlar';

  @override
  String get rigsImagesHint =>
      'Her rig bu salt okunur imajlardan biriyle açılır. Her oturum atılabilir bir katmana yazar; böylece bir rig, bir sonrakinin neyle başlayacağını değiştiremez.';

  @override
  String get rigsRunningTitle => 'Şu an çalışanlar';

  @override
  String get rigsNoneRunning => 'Çalışan makine yok.';

  @override
  String get rigsCustomImagesTitle => 'Özel imajlar (bu çalışma alanı)';

  @override
  String get rigsCustomImagesHint =>
      'Terminal (VM) veya Tarayıcı (VM) için kendi imajınızı gösterin — varsayılanları projenizin ihtiyaç duyduğu araçlarla genişletin veya bir registry\'den uyumlu herhangi birini kullanın. Yeni makineler bunu kullanır; çalışanlar kendilerininkini korur. Bir imajın neler sağlaması gerektiği için rigs kılavuzuna bakın.';

  @override
  String get rigsCustomTerminalImageLabel => 'Terminal (VM) imajı';

  @override
  String get rigsCustomBrowserImageLabel => 'Tarayıcı (VM) imajı';

  @override
  String get rigsCustomImagePlaceholder =>
      'örn. ghcr.io/acme/dev-shell:1.2 — varsayılan için boş bırakın';

  @override
  String get rigsCustomImageInvalid =>
      'repo/name:tag gibi bir registry referansı girin. Yerel yollar ve arşivler kabul edilmez.';

  @override
  String get rigsCustomImageSaved =>
      'Kaydedildi. Yeni makineler bu imajla açılır; çalışanlar kendilerininkini korur.';

  @override
  String get rigsEgressTitle => 'Tarayıcı çıkışı (bu çalışma alanı)';

  @override
  String get rigsEgressHint =>
      'Kapsüllü tarayıcının erişebileceği ek host\'lar — satır başına bir tane: tam bir host (api.example.com) veya alt alan adları için joker (*.example.com). Ürün sitesi her durumda izinli kalır. Yeni makineler listeyi alır; çalışanlar açıldıkları listeyi korur.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\" geçerli bir host girişi değil.';
  }

  @override
  String get rigsEgressSaved =>
      'Kaydedildi. Yeni tarayıcı makineleri bu host\'lara izin verir; çalışanlar kendilerininkini korur.';

  @override
  String get rigImageInstalled => 'Yüklü';

  @override
  String get rigImageNotDownloaded => 'İndirilmedi';

  @override
  String get rigImageNotPublished => 'Yayımlanmadı';

  @override
  String get rigImageNotPublishedHint =>
      'Bunun için henüz bir imaj yayımlanmadı, indirilecek bir şey yok. Etkinleştirmek için uyumlu bir disk imajı içe aktarın.';

  @override
  String get rigImageDownload => 'İndir';

  @override
  String get rigImageDownloading => 'İndiriliyor…';

  @override
  String get rigImageImport => 'İçe aktar';

  @override
  String get rigImageImportMessage =>
      'Sunucunun dosya sistemindeki bir qcow2 disk imajının yolu. İmaj deposuna kopyalanır, dosya sonra taşınabilir.';

  @override
  String get rigConnectingStream => 'Rig\'e bağlanılıyor';

  @override
  String get rigStreamNotAllowed => 'Bu rig\'e erişiminiz yok.';

  @override
  String get rigStreamNotRunning => 'Bu rig artık çalışmıyor.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Canlı görünüm bu makinede ffmpeg gerektirir. ffmpeg kurun ve sekmeyi yeniden açın.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Canlı görünüm için Ekran Kaydı gerekir. Sistem Ayarları\'nda Control Center\'a izin verin ve sekmeyi yeniden açın.';

  @override
  String get rigStreamEnded => 'Canlı görünüm sona erdi.';

  @override
  String get rigStreamFailed => 'Canlı görünüm açılamadı.';

  @override
  String get rigStreamDisconnected => 'Bir sunucuya bağlı değil.';

  @override
  String rigDropSendingOne(String name) {
    return '\"$name\" makineye kopyalanıyor…';
  }

  @override
  String rigDropSendingMany(int count) {
    return '$count dosya makineye kopyalanıyor…';
  }

  @override
  String get rigTerminalDropSending => 'Makineye kopyalanıyor…';

  @override
  String get rigTerminalPasteImage =>
      'Yapıştırılan görüntü makineye kaydedildi';

  @override
  String get rigPortsTitle => 'Yönlendirilen portlar';

  @override
  String get rigPortsTooltip => 'Bu makinede açık portlar';

  @override
  String get rigPortsEmpty =>
      'Henüz dinleyen bir şey yok. Terminalde bir sunucu başlatın — 3000 portundaki bir geliştirme sunucusu burada görünür.';

  @override
  String get rigPortsAdd => 'Port ekle';

  @override
  String get rigPortsAddHint => 'Yönlendirilecek konuk portu (ör. 3000)';

  @override
  String get rigPortsAutoForward => 'Portları otomatik yönlendir';

  @override
  String get rigPortsCopyUrl => 'Yerel URL\'yi kopyala';

  @override
  String rigPortsCopiedUrl(String url) {
    return '$url kopyalandı';
  }

  @override
  String get rigPortsStopForward => 'Yönlendirmeyi durdur';

  @override
  String get rigPortsExposeLan => 'Yerel ağda paylaş';

  @override
  String get rigPortsLanPrivate => 'Yalnızca yerel';

  @override
  String get rigPortsLanShared => 'Ağda';

  @override
  String get rigPortsSetDomain => 'Tarayıcı etki alanı ayarla (.test)';

  @override
  String get rigPortsDomainHint =>
      'Tarayıcı (VM) için etki alanı, ör. myapp.test — oradan erişilir, ana makineden değil';

  @override
  String get rigPortsProcessUnknown => 'bilinmeyen süreç';

  @override
  String get rigPortsInactive => 'dinlemiyor';

  @override
  String get rigPortsTooltipHost => 'Bu terminalde açık bağlantı noktaları';

  @override
  String get rigPortsEmptyHost =>
      'Bu terminalde henüz dinleyen yok. Bir sunucu başlatın, burada görünür.';

  @override
  String get rigPortsAddHintHost => 'Eşlenecek bağlantı noktası (ör. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Yerel bağlantı noktası (isteğe bağlı)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port tarayıcıda (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'tarayıcı (VM) bağlı değil';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port Android\'de';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android bağlı değil';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'İndirilecek $count temel imaj kaldı',
      one: 'İndirilecek 1 temel imaj kaldı',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'İzin ver';

  @override
  String get guardrailDecisionPrompt => 'Önce sor';

  @override
  String get guardrailDecisionDeny => 'Reddet';

  @override
  String get guardrailSourceThisScope => 'Bu kapsam';

  @override
  String get guardrailSourceDefault => 'Yerleşik varsayılan';

  @override
  String get guardrailSourcePreset => 'Mod ön ayarı';

  @override
  String get guardrailSourceInherited => 'Devralınan';

  @override
  String get guardrailClearToInherited => 'Devralınana sıfırla';

  @override
  String get guardrailWhatIf => 'Ne olur?';

  @override
  String get guardrailWhatIfDescription =>
      'Ajanların kullandığı aynı mantıkla, geçerli kuralların bir eylemi nasıl çözeceğini görün.';

  @override
  String get guardrailProbeActionLabel => 'Eylem';

  @override
  String get guardrailProbeCommandLabel => 'Komut (isteğe bağlı)';

  @override
  String get guardrailProbeCommandHint => 'ör. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Alan (isteğe bağlı)';

  @override
  String get guardrailProbeNone => 'Yok';

  @override
  String get guardrailProbeModeLabel => 'Mod';

  @override
  String get guardrailProbeResult => 'Sonuç';

  @override
  String get guardrailProbeSource => 'Kaynak:';

  @override
  String get guardrailAdapterHarness => 'Yerleşik harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'maliyet';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount devredilen';
  }

  @override
  String get obsStatDuration => 'süre';

  @override
  String get obsStatTokens => 'token';

  @override
  String get obsStatTools => 'araçlar';

  @override
  String get openAgentActivity => 'Etkinliği aç';

  @override
  String get navCalendar => 'Takvim';

  @override
  String get serverConnection => 'Sunucu bağlantısı';

  @override
  String get serverModeLocal => 'Bu uygulamada çalıştır';

  @override
  String get serverModeLocalDescription =>
      'Control Center bu makinede kendi sunucusunu çalıştırır ve verileriniz yerelde kalır.';

  @override
  String get serverRemoteUrl => 'Sunucu URL\'si';

  @override
  String get serverRemoteDeviceId => 'Cihaz kimliği';

  @override
  String get serverRemotePairingKey => 'Eşleme anahtarı';

  @override
  String get serverRemotePairingKeyHint =>
      'Uzak sunucudaki eşleme anahtarını yapıştırın';

  @override
  String get serverSetupInviteCode => 'Davet kodu';

  @override
  String get serverSetupInviteCodeHint =>
      'Tek kullanımlık bir davet kodu yapıştırın (eşleme anahtarı kullanmak için boş bırakın)';

  @override
  String get serverDiscoveryTooltip => 'Ağınızdaki sunucuları bulun';

  @override
  String get serverDiscoveryTitle => 'Ağınızdaki sunucular';

  @override
  String get serverDiscoverySearching => 'Sunucular aranıyor…';

  @override
  String get serverDiscoveryEmpty =>
      'Sunucu bulunamadı. Sunucunun çalıştığını ve bu cihazın ona erişebildiğini kontrol edin, ardından yeniden arayın.';

  @override
  String get serverDiscoveryRefresh => 'Yeniden ara';

  @override
  String get serverListActive => 'Etkin';

  @override
  String get serverListSwitch => 'Geç';

  @override
  String get serverListAddTitle => 'Sunucu ekle';

  @override
  String get serverListRemoveActiveHint =>
      'Bunu kaldırmadan önce başka bir sunucuya geçin.';

  @override
  String get serverSwitchFailedTitle => 'Sunucu değiştirilemedi';

  @override
  String get serverListInsecureBadge => 'Güvensiz';

  @override
  String get connectionPathLocal => 'Yerel';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Kapatılıyor';

  @override
  String get shutdownSubtitle => 'Yerel sunucu kapatılıyor';

  @override
  String get shutdownServiceApprovals => 'Onaylar';

  @override
  String get shutdownServiceBackgroundJobs => 'Arka plan işleri';

  @override
  String get shutdownServiceScheduler => 'İş zamanlayıcı';

  @override
  String get shutdownServiceCalendar => 'Takvim senkronizasyonu';

  @override
  String get shutdownServiceWeather => 'Hava durumu';

  @override
  String get shutdownServiceSoundscape => 'Soundscape';

  @override
  String get shutdownServiceMeetings => 'Toplantılar';

  @override
  String get shutdownServiceVoiceModels => 'Ses modelleri';

  @override
  String get shutdownServiceNetworking => 'Ağ';

  @override
  String get shutdownServicePresence => 'Çevrimiçi durum';

  @override
  String get shutdownServiceDataSync => 'Veri senkronizasyonu';

  @override
  String get shutdownServiceDeviceRelay => 'Cihaz aktarımı';

  @override
  String get shutdownServiceMcpConnections => 'MCP bağlantıları';

  @override
  String get shutdownServiceCodeEditors => 'Kod düzenleyiciler';

  @override
  String get serverSharingTitle => 'Bu sunucuyu paylaş';

  @override
  String get serverSharingDescription =>
      'Bu sunucuyu diğer cihazlarınızdan erişilebilir hale getirin. Aşağıdan bir tünel açmadığınız sürece hiçbir şey herkese açık olmaz. Eşleme davetleri sunucunun güncel adreslerini otomatik olarak içerir — bunları çalışma alanı ayarlarından oluşturun.';

  @override
  String get serverSharingUnavailable =>
      'Paylaşım denetimleri bu sunucuda kullanılamıyor.';

  @override
  String get serverSharingMdnsLabel => 'LAN keşfi';

  @override
  String get serverSharingMdnsOn => 'Bu sunucu yerel ağda duyuruluyor (mDNS)';

  @override
  String get serverSharingMdnsOff => 'Yerel ağda duyurulmuyor (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tünel';

  @override
  String get serverSharingTunnelHelper =>
      'Tünel açmak bu sunucuyu internetten erişilebilir kılar. Herkese açık erişim isteğe bağlıdır ve varsayılan olarak kapalıdır.';

  @override
  String get serverSharingProviderOff => 'Kapalı';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Herkese açık URL';

  @override
  String get serverSharingTunnelStarting => 'Tünel başlatılıyor…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Tünel hatası: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Tünel çalışıyor. Yapılandırdığınız DNS ana makine adından erişin.';

  @override
  String get serverSharingRelayLabel => 'Röle';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Bu ay rölelenen: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Etkin röle oturumları: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'Paylaşım güncellenemedi';

  @override
  String get pairNewClient => 'Yeni istemci eşle';

  @override
  String get pairClientNameHint => 'Bu istemciye bir ad verin (ör. İş dizüstü)';

  @override
  String get pairClientTypeWeb => 'Web tarayıcısı';

  @override
  String get pairClientTypeDesktop => 'Masaüstü uygulaması';

  @override
  String get pairClientTypePhone => 'Telefon';

  @override
  String get pairAction => 'Eşle';

  @override
  String get revoke => 'İptal et';

  @override
  String get pairCredentialsIntro =>
      'Yeni istemciyi bu bilgilerle bağlayın veya bağlantıyı istemcide açın.';

  @override
  String get pairLinkLabel => 'Bağlantı';

  @override
  String get pairScanQr =>
      'Eşlemek için bu QR kodunu telefonunuzun kamerasıyla tarayın.';

  @override
  String get pairServerUnreachableTitle => 'Erişilemiyor';

  @override
  String get pairServerUnreachable =>
      'Diğer cihazlar bu sunucuya doğrudan erişemediği için yeni bir istemci bağlanamıyor. Daha fazla istemci eşlemek için sunucunun herkese açık URL’sini ayarlayın.';

  @override
  String get serverSetupRunLocal => 'Bu uygulamada çalıştır';

  @override
  String get serverSetupConnect => 'Bağlan';

  @override
  String get serverSetupInvalidUrl =>
      'Geçerli bir ws:// veya wss:// sunucu URL’si girin.';

  @override
  String get serverSetupCouldNotConnect => 'Bağlanılamadı';

  @override
  String get serverSetupErrorUnreachable =>
      'Sunucuya erişilemedi. Çalıştığından ve bu cihazın ona ulaşabildiğinden emin olun (aynı ağ veya röle).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Sunucunun kimliği bu cihazda kayıtlı olanla eşleşmiyor. Sunucu yeniden yüklendiyse veya sıfırlandıysa kayıtlı sunucuyu kaldırıp yeniden eşleyin.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Sunucu bu cihazı reddetti. Eşleme anahtarı ve cihaz kimliğinin sunucunun verdiğiyle eşleştiğini kontrol edin.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Bu davet kodu geçersiz veya süresi dolmuş. Yeni bir tane isteyin.';

  @override
  String get serverSetupErrorGeneric =>
      'Bağlanırken bir sorun oluştu. Daha fazla bilgi için aşağıdaki teknik ayrıntıları genişletin.';

  @override
  String get serverSetupErrorDetails => 'Teknik ayrıntılar';

  @override
  String get serverActivityTitle => 'Sunucu etkinliği';

  @override
  String get serverActivityStarting => 'Yerel sunucu başlatılıyor…';

  @override
  String get serverActivityConnecting => 'Sunucuya bağlanılıyor…';

  @override
  String get serverActivityStartFailed => 'Sunucu başlatılamadı';

  @override
  String get serverActivityDownloadFailed => 'İndirme başarısız oldu';

  @override
  String get serverActivityStatusUnavailable => 'Model durumu okunamadı';

  @override
  String get serverActivityPreparingModel => 'Model hazırlanıyor…';

  @override
  String get serverActivityPortInUse =>
      'Sunucu bağlantı noktası zaten kullanımda. Diğer işlemi durdurun veya sunucuda farklı bir bağlantı noktası seçin.';

  @override
  String get serverActivityStartFailedHint =>
      'Teknik ayrıntıları kontrol edin, ardından sunucu kurulumundan tekrar deneyin.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tane daha',
      one: '1 tane daha',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etkinlik',
      one: '1 etkinlik',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Tüm gün etkinliklerini daralt';

  @override
  String get calendarExpandAllDay => 'Tüm gün etkinliklerini genişlet';

  @override
  String get calendarViewMonth => 'Ay';

  @override
  String get calendarViewWeek => 'Hafta';

  @override
  String get calendarViewAgenda => 'Ajanda';

  @override
  String get calendarConnectGoogle => 'Google Calendar’ı bağla';

  @override
  String get calendarConnectDescription =>
      'Etkinlikleri burada görmek ve toplantılar başlamadan önce uyarı almak için Google Calendar’ınızı senkronize edin.';

  @override
  String get calendarDisconnect => 'Bağlantıyı kes';

  @override
  String get calendarReconnect => 'Yeniden bağlan';

  @override
  String get calendarEmptyNoEvents => 'Bu aralıkta etkinlik yok';

  @override
  String get calendarJoinMeet => 'Toplantıya katıl';

  @override
  String get calendarJoinAndRecord => 'Katıl ve kaydet';

  @override
  String get calendarRecordFailed => 'Kayıt başlatılamadı';

  @override
  String get calendarFromCalendar => 'Takvimden';

  @override
  String get calendarLinkedMeeting => 'Bağlı toplantı';

  @override
  String get calendarToday => 'Bugün';

  @override
  String get calendarAllDay => 'Tüm gün';

  @override
  String calendarWeekNumber(int number) {
    return 'Hafta $number';
  }

  @override
  String get calendarPreviousPeriod => 'Önceki';

  @override
  String get calendarNextPeriod => 'Sonraki';

  @override
  String calendarLastSynced(String time) {
    return '$time senkronize edildi';
  }

  @override
  String get calendarNeverSynced => 'Henüz senkronize edilmedi';

  @override
  String get calendarSyncing => 'Senkronize ediliyor…';

  @override
  String get calendarViewDay => 'Gün';

  @override
  String get calendarShow => 'Göster';

  @override
  String get calendarHide => 'Gizle';

  @override
  String get calendarRsvpGoing => 'Katılıyor musunuz?';

  @override
  String get calendarRsvpYes => 'Evet';

  @override
  String get calendarRsvpNo => 'Hayır';

  @override
  String get calendarRsvpMaybe => 'Belki';

  @override
  String get calendarRsvpFailed => 'Yanıtınız güncellenemedi';

  @override
  String get calendarNewEvent => 'Yeni etkinlik';

  @override
  String get calendarComposerTitleHint => 'Bir başlık ekleyin';

  @override
  String get calendarComposerStarts => 'Başlangıç';

  @override
  String get calendarComposerEnds => 'Bitiş';

  @override
  String get calendarComposerDate => 'Tarih';

  @override
  String get calendarComposerEndDate => 'Son gün';

  @override
  String get calendarComposerGuestsHint => 'E-postayla katılımcı ekleyin';

  @override
  String get calendarComposerMeet => 'Google Meet bağlantısı ekleyin';

  @override
  String get calendarComposerLocationHint => 'Konum ekleyin';

  @override
  String get calendarComposerDescriptionHint => 'Açıklama ekleyin';

  @override
  String get calendarComposerCalendar => 'Takvim';

  @override
  String get calendarComposerTitleRequired =>
      'Etkinliği kaydetmek için bir başlık ekleyin';

  @override
  String get calendarComposerInvalidGuests =>
      'Katılımcı e-postalarından biri geçerli değil';

  @override
  String get calendarComposerEndBeforeStart =>
      'Etkinlik, başladıktan sonra bitmelidir';

  @override
  String get calendarComposerSaveFailed =>
      'Etkinlik oluşturulamadı. Tekrar deneyin.';

  @override
  String get calendarComposerGuestsNotified =>
      'Katılımcılar Google\'dan e-posta davetiyesi alır.';

  @override
  String get calendarDeleteEvent => 'Etkinliği sil';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return '“$title” silinsin mi?';
  }

  @override
  String get calendarDeleteConfirmBody => 'Google Calendar\'dan kaldırılır.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Google Calendar\'dan kaldırılır ve tüm katılımcılara iptal edildiği bildirilir.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Yalnızca takviminizden kaldırılır. Düzenleyen ve diğer katılımcılar etkinliği tutmaya devam eder.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Yalnızca bu tekrar silinir; serinin geri kalanı kalır.';

  @override
  String get calendarDeleteFailed => 'Etkinlik silinemedi. Tekrar deneyin.';

  @override
  String get calendarMoveFailed =>
      'Etkinlik taşınamadı. Eski yerine geri döndü.';

  @override
  String get activityCreatedCalendarEvent => 'Bir takvim etkinliği oluşturdu';

  @override
  String get activityMovedCalendarEvent => 'Bir takvim etkinliğini taşıdı';

  @override
  String get activityDeletedCalendarEvent => 'Bir takvim etkinliğini sildi';

  @override
  String get calendarAddAccount => 'Takvim hesabı ekle';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Etkinlikleri bu çalışma alanına eşitlemek için bir Google hesabı bağlayın. Bu takvimler burada size aittir.';

  @override
  String get calendarSyncNow => 'Şimdi eşitle';

  @override
  String get calendarNoWorkspace =>
      'Takvimini görmek için bir çalışma alanı seçin';

  @override
  String get notificationMeetingStartsSoon => 'Toplantı yakında başlıyor';

  @override
  String get notifyMeetingStartsSoon => 'Takvim toplantısı başlamak üzereyken';

  @override
  String get notificationCalendarAuthExpiredTitle =>
      'Takvim bağlantısı kesildi';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Eşitlemeye devam etmek için $email hesabını yeniden bağlayın';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Eşitlemeye devam etmek için takviminizi yeniden bağlayın';

  @override
  String get notifyCalendarAuthExpired =>
      'Bir takvim hesabının yeniden bağlanması gerektiğinde';

  @override
  String get notificationRigStatusChanged => 'Kabin güncellemeleri';

  @override
  String get notifyRigStatusChanged =>
      'Bir kabin devralındığında, geri alındığında veya arızalandığında';

  @override
  String get notificationRigTakenOver => 'Kabin devralındı';

  @override
  String get notificationRigTakenOverBody =>
      'Makineyi bir kişi kullanıyor; ajan izleyebilir ama müdahale edemez.';

  @override
  String get notificationRigReleased => 'Kabin kontrolü bırakıldı';

  @override
  String get notificationRigReleasedBody => 'Ajan makineyi geri aldı.';

  @override
  String get notificationRigReclaimed => 'Kabin geri alındı';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Boşta kaldığı için bellek boşaltmak üzere makine kapatıldı.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Süre sınırına ulaştığı için kapatıldı.';

  @override
  String get notificationRigFailed => 'Kabin arızalandı';

  @override
  String get notificationRigFailedBody =>
      'Alttaki hipervizör durdu. Devam etmek için makineyi yeniden açın.';

  @override
  String get calendarAlertLeadTime => 'Uyarı öncesi süre';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Toplantıdan ne kadar önce uyarılacağınız';

  @override
  String calendarConnectedAs(String email) {
    return '$email olarak bağlı';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count katılımcı';
  }

  @override
  String get calendarEventLabel => 'Etkinlik';

  @override
  String get calendarRecurring => 'Yinelenen etkinlik';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Düzenleyen';

  @override
  String get calendarYou => 'Siz';

  @override
  String get calendarShowFewer => 'Daha az göster';

  @override
  String get calendarRsvpAwaiting => 'Bekleniyor';

  @override
  String calendarParticipantsCount(int count) {
    return '$count katılımcı';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Tüm $count katılımcıyı gör';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count evet';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count hayır';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count belki';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count bekleniyor';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count dakika';
  }

  @override
  String get openInEditorPrompt => 'Hangi düzenleyicide açılsın?';

  @override
  String openInIde(String editor) {
    return '$editor ile aç';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return '$editor açılamadı: $error';
  }

  @override
  String get profileSearchHint => 'Pull request ara…';

  @override
  String get stopAgentRun => 'Çalışmayı durdur';

  @override
  String get stopAgentRunConfirm =>
      'Bu çalışma durdurulsun mu? Devam eden iş kaybolur.';

  @override
  String get inProgress => 'Devam ediyor';

  @override
  String get drafts => 'Taslaklar';

  @override
  String get sortOldest => 'En eski';

  @override
  String get sortLargest => 'En büyük';

  @override
  String get prFilterTooltip => 'Filtre';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etkin filtre',
      one: '1 etkin filtre',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Filtre ekle…';

  @override
  String get prFilterFieldHint => 'Filtrele…';

  @override
  String get prFilterCategoryStatus => 'Durum';

  @override
  String get prFilterCategoryAuthor => 'Yazar';

  @override
  String get prFilterCategoryReviewer => 'İnceleyenler';

  @override
  String get prFilterCategoryContent => 'İçerik';

  @override
  String get prFilterCategoryRepoOwner => 'Depo sahibi';

  @override
  String get prFilterCategoryRepoName => 'Depo adı';

  @override
  String get prFilterCategoryOpenedDate => 'Açılma tarihi';

  @override
  String get prFilterCategoryUpdatedDate => 'Güncellenme tarihi';

  @override
  String get prFilterQuickToReview => 'Hızlı incelenebilir';

  @override
  String get prFilterClearAll => 'Filtreleri temizle';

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
      other: 'Hiçbir pull request ile eşleşmeyen $count seçenek',
      one: 'Hiçbir pull request ile eşleşmeyen 1 seçenek',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Başlık veya gövde şunu içerir…';

  @override
  String get prFilterNoOptions => 'Eşleşen seçenek yok';

  @override
  String get prFilterChipIs => 'şudur';

  @override
  String get prFilterChipIsAnyOf => 'şunlardan biri';

  @override
  String get prFilterChipContains => 'içerir';

  @override
  String get prFilterChipSince => 'beri';

  @override
  String get prFilterAddFilterButton => 'Filtre ekle';

  @override
  String prFilterClearCategory(String category) {
    return '$category filtresini temizle';
  }

  @override
  String get prFilterCurrentUser => 'Geçerli kullanıcı';

  @override
  String get prStatusDraft => 'Taslak';

  @override
  String get prStatusOpen => 'Açık';

  @override
  String get prStatusInReview => 'İncelemede';

  @override
  String get prStatusChangesRequested => 'Değişiklik istendi';

  @override
  String get prStatusApproved => 'Onaylandı';

  @override
  String get prStatusMerged => 'Birleştirildi';

  @override
  String get prStatusClosed => 'Kapalı';

  @override
  String get prDateWindowDay => '1 gün önce';

  @override
  String get prDateWindowThreeDays => '3 gün önce';

  @override
  String get prDateWindowWeek => '1 hafta önce';

  @override
  String get prDateWindowMonth => '1 ay önce';

  @override
  String get prDateWindowThreeMonths => '3 ay önce';

  @override
  String get prDateWindowSixMonths => '6 ay önce';

  @override
  String get prDateWindowYear => '1 yıl önce';

  @override
  String get prDisplayOptions => 'Görüntüleme seçenekleri';

  @override
  String get prDisplayGrouping => 'Gruplama';

  @override
  String get prDisplayOrdering => 'Sıralama';

  @override
  String get prDisplayShowDrafts => 'Taslakları göster';

  @override
  String get prDisplayMergedWindow => 'Birleştirme aralığı';

  @override
  String get prDisplayMergedWindowDay => 'Son 1 gün';

  @override
  String get prDisplayMergedWindowWeek => 'Son 1 hafta';

  @override
  String get prDisplayMergedWindowMonth => 'Son 1 ay';

  @override
  String get prDisplayProperties => 'Görüntüleme özellikleri';

  @override
  String get prGroupingRepository => 'Depo';

  @override
  String get prGroupingAuthor => 'Yazar';

  @override
  String get prGroupingStatus => 'Durum';

  @override
  String get prGroupingNone => 'Gruplama yok';

  @override
  String get prPropertyRepository => 'Depo';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Dal';

  @override
  String get prPropertyUpdated => 'Güncellendi';

  @override
  String get prPropertyAuthor => 'Yazar';

  @override
  String get prPropertyChecks => 'Kontroller';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Yorumlar';

  @override
  String get keybindingOpenFilterMenu => 'Filtre menüsünü aç';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seçili',
      one: '1 seçili',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Özet';

  @override
  String get kbMove => 'taşı';

  @override
  String get kbSearch => 'ara';

  @override
  String get kbViewed => 'görüldü';

  @override
  String get kbCollapse => 'daralt';

  @override
  String get appearance => 'Görünüm';

  @override
  String get appearanceSettingsDescription => 'Tema, dil ve tipografi.';

  @override
  String get notificationsSettingsDescription =>
      'Hangi ajan ve çalışma alanı olaylarının bildirim göndereceğini seçin.';

  @override
  String get advanced => 'Gelişmiş';

  @override
  String get accounts => 'Hesaplar';

  @override
  String get mcpServers => 'MCP sunucuları';

  @override
  String get remoteControlAndDevices => 'Uzaktan kontrol ve cihazlar';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Telefonları eşleştirin ve uzaktan kontrol sunucusunu yapılandırın.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Bu sunucunun barındırdığı konuşma ve konuşmacı ayırma modelleri.';

  @override
  String get needsSetupLabel => 'Kurulum gerekli';

  @override
  String get collapseSidebar => 'Kenar çubuğunu daralt';

  @override
  String get expandSidebar => 'Kenar çubuğunu genişlet';

  @override
  String get filterSpacesHint => 'Alanları filtrele';

  @override
  String noSpacesMatch(String query) {
    return '\"$query\" ile eşleşen alan yok';
  }

  @override
  String get privacy => 'Gizlilik';

  @override
  String get sendDiffContentTitle =>
      'Diff içeriğini AI bağdaştırıcısına gönder';

  @override
  String get diffSharingOnSubtitle =>
      'Daha derin inceleme için ham diff satırları ajan istemlerine eklenir.';

  @override
  String get diffSharingOffSubtitle =>
      'Ajanlar yalnızca yapılandırılmış üst veriyi kullanır (dosya yolları, satır numaraları, PR açıklaması); ham kod uygulamadan çıkmaz.';

  @override
  String get errorReportingTitle => 'Çökme raporlarını paylaş';

  @override
  String get errorReportingOnSubtitle =>
      'Hataları gidermeye yardımcı olmak için çökme, hata ve performans tanıları gönderilir.';

  @override
  String get errorReportingOffSubtitle =>
      'Tanılama kapalı. Çökme veya hata raporu gönderilmez.';

  @override
  String get onboardingDiagnosticsTitle =>
      'Control Center\'ı geliştirmeye yardımcı olun';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Sorunları daha hızlı giderebilmemiz için çökme, hata ve performans tanıları gönderin. Bunu istediğiniz zaman Ayarlar → Gizlilik bölümünden değiştirebilirsiniz.';

  @override
  String get usageAnalyticsTitle => 'Kullanım analizlerini paylaş';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Bu sunucunun tüm istemcileri takma adlı kullanım olayları (ekranlar, eylemler, sayımlar) gönderir. Asla adlar, mesaj içeriği, dosya yolları veya e-posta adresleri gönderilmez.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Kullanım analizleri kapalı. Bu sunucunun hiçbir istemcisi kullanım olayı göndermez.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Bu sunucunun istemcileri takma adlı kullanım olayları gönderir. Bunu yalnızca sunucu operatörü değiştirebilir.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Bu sunucuda kullanım analizleri kapalı. Bunu yalnızca sunucu operatörü değiştirebilir.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Hangi özelliklerin işe yaradığını görebilmemiz için bu sunucunun tüm istemcilerinden takma adlı kullanım olayları gönderin. Asla adlar, mesaj içeriği, dosya yolları veya e-posta adresleri gönderilmez. Bunu istediğiniz zaman Ayarlar → Gizlilik bölümünden değiştirebilirsiniz.';

  @override
  String get blocked => 'Engellendi';

  @override
  String get idle => 'Boşta';

  @override
  String get noRunsYet => 'Henüz çalıştırma yok';

  @override
  String get copyPath => 'Yolu kopyala';

  @override
  String get copyRelativePath => 'Göreli yolu kopyala';

  @override
  String get nameRequired => 'Ad gerekli';

  @override
  String get import => 'İçe aktar';

  @override
  String watchVideoOn(String provider) {
    return 'Videoyu $provider üzerinde izle';
  }

  @override
  String get branchTemplate => 'Dal adı şablonu';

  @override
  String get branchTemplateDescription =>
      'Yalıtılmış bir çalışma ağacında bilet başlatıldığında oluşturulan dalın kalıbı.';

  @override
  String branchTemplatePreview(String example) {
    return 'Örnek: $example';
  }

  @override
  String get deletePipelineRun => 'Pipeline çalıştırmasını sil';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return '\"$pipeline\" çalıştırmasını sil? Bu işlem geri alınamaz.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Pipeline çalıştırması silinirken hata: $error';
  }

  @override
  String get deleteTicket => 'Bileti sil';

  @override
  String get ticketStartNeedsSpace => 'Çalışılacak alan yok';

  @override
  String get ticketStartWithAi => 'YZ ile başlat';

  @override
  String get ticketOpenConversation => 'Sohbeti aç';

  @override
  String get ticketStartNoModelTitle => 'Varsayılan model yok';

  @override
  String get ticketStartNoModelBody =>
      'Bir bileti YZ ile başlatmak çalışma alanının varsayılan modelini kullanır, ama hiçbiri ayarlanmamış. Ayarlar\'dan birini seçip yeniden başlatın.';

  @override
  String get ticketStartOpenModels => 'Model ayarlarını aç';

  @override
  String deleteTicketConfirm(String title) {
    return '\"$title\" silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Bilet silinirken hata: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return '\"$name\" silinsin mi? Diskteki bağlı depolar etkilenmez.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Çalışma alanı silinirken hata: $error';
  }

  @override
  String get indexCode => 'Kodu indeksle';

  @override
  String get indexNoGrammars => 'Kod gramerleri yüklü değil';

  @override
  String get indexFailed => 'İndeksleme başarısız';

  @override
  String indexedSymbolsCount(int count) {
    return '$count sembol indekslendi';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'Bu çıktı anahtarının zaten bir değeri varken nasıl birleştirileceği';

  @override
  String get nodeConfigTimeoutMs => 'Zaman aşımı (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Yeniden deneme sayısı';

  @override
  String get nodeConfigContinueOnFail => 'Bu adım başarısız olsa da devam et';

  @override
  String get nodeConfigOutputSchema => 'Çıktı şeması (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'Adım çıktısının uyması gereken JSON Schema';

  @override
  String get nodeConfigBackupRetentionDays => 'Şundan eski yedekleri sil (gün)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Yalnızca bu çalışma alanının yedekleri silinir. Pozitif bir gün sayısı girin.';

  @override
  String get diffLineDisplay => 'Farklardaki uzun satırlar';

  @override
  String get diffLineDisplayDescription =>
      'Uzun satırları kaydır veya yatay kaydır';

  @override
  String get diffLineWrap => 'Kaydır';

  @override
  String get diffLineScroll => 'Yatay kaydır';

  @override
  String get actions => 'Eylemler';

  @override
  String get activate => 'Etkinleştir';

  @override
  String get activity => 'Etkinlik';

  @override
  String get activitySearchHint => 'Etkinlik ara';

  @override
  String get activityNoMatches => 'Filtrelerinize uyan etkinlik yok';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end / $total';
  }

  @override
  String get activityPreviousPage => 'Önceki sayfa';

  @override
  String get activityNextPage => 'Sonraki sayfa';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Ülke $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'Çalışma alanı logosunu kaydetti';

  @override
  String activityVerbCreated(String target) {
    return '$target oluşturdu';
  }

  @override
  String activityVerbUpdated(String target) {
    return '$target güncelledi';
  }

  @override
  String activityVerbDeleted(String target) {
    return '$target sildi';
  }

  @override
  String activityVerbAdded(String target) {
    return '$target ekledi';
  }

  @override
  String activityVerbRemoved(String target) {
    return '$target kaldırdı';
  }

  @override
  String activityVerbInvited(String target) {
    return '$target davet etti';
  }

  @override
  String activityVerbChanged(String target) {
    return '$target değiştirdi';
  }

  @override
  String activityVerbStarted(String target) {
    return '$target başlattı';
  }

  @override
  String activityVerbStopped(String target) {
    return '$target durdurdu';
  }

  @override
  String activityVerbWrote(String target) {
    return '$target yazdı';
  }

  @override
  String get activityTargetAgent => 'ajan';

  @override
  String get activityTargetTicket => 'bilet';

  @override
  String get activityTargetWorkspace => 'çalışma alanı';

  @override
  String get activityTargetRepository => 'depo';

  @override
  String get activityTargetMember => 'üye';

  @override
  String get activityTargetInvite => 'davet';

  @override
  String get activityTargetSpace => 'alan';

  @override
  String get activityTargetMessage => 'ileti';

  @override
  String get activityTargetCache => 'önbellek';

  @override
  String get activityTargetFile => 'dosya';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'sağlayıcı';

  @override
  String get activityTargetModel => 'model';

  @override
  String get activityTargetSkill => 'beceri';

  @override
  String get activityTargetTodo => 'yapılacak';

  @override
  String get activityTargetMeeting => 'toplantı';

  @override
  String get activityTargetProject => 'proje';

  @override
  String get activityTargetTeam => 'ekip';

  @override
  String get activityTargetDevice => 'cihaz';

  @override
  String get activityTargetPreference => 'tercih';

  @override
  String get activityTargetBudget => 'bütçe';

  @override
  String activityVerbApproved(String target) {
    return '$target onaylandı';
  }

  @override
  String activityVerbArchived(String target) {
    return '$target arşivlendi';
  }

  @override
  String activityVerbAssigned(String target) {
    return '$target atandı';
  }

  @override
  String activityVerbBackedUp(String target) {
    return '$target yedeklendi';
  }

  @override
  String activityVerbCancelled(String target) {
    return '$target iptal edildi';
  }

  @override
  String activityVerbCleared(String target) {
    return '$target temizlendi';
  }

  @override
  String activityVerbClosed(String target) {
    return '$target kapatıldı';
  }

  @override
  String activityVerbCommitted(String target) {
    return '$target commit edildi';
  }

  @override
  String activityVerbCompacted(String target) {
    return '$target sıkıştırıldı';
  }

  @override
  String activityVerbCompleted(String target) {
    return '$target tamamlandı';
  }

  @override
  String activityVerbConnected(String target) {
    return '$target bağlandı';
  }

  @override
  String activityVerbContinued(String target) {
    return '$target sürdürüldü';
  }

  @override
  String activityVerbDisconnected(String target) {
    return '$target bağlantısı kesildi';
  }

  @override
  String activityVerbDispatched(String target) {
    return '$target sevk edildi';
  }

  @override
  String activityVerbDrained(String target) {
    return '$target boşaltıldı';
  }

  @override
  String activityVerbEnrolled(String target) {
    return '$target kayda alındı';
  }

  @override
  String activityVerbEstimated(String target) {
    return '$target tahmin edildi';
  }

  @override
  String activityVerbImported(String target) {
    return '$target içe aktarıldı';
  }

  @override
  String activityVerbInstalled(String target) {
    return '$target yüklendi';
  }

  @override
  String activityVerbKilled(String target) {
    return '$target sonlandırıldı';
  }

  @override
  String activityVerbMarked(String target) {
    return '$target işaretlendi';
  }

  @override
  String activityVerbMerged(String target) {
    return '$target birleştirildi';
  }

  @override
  String activityVerbOpened(String target) {
    return '$target açıldı';
  }

  @override
  String activityVerbPaused(String target) {
    return '$target duraklatıldı';
  }

  @override
  String activityVerbPolled(String target) {
    return '$target yoklandı';
  }

  @override
  String activityVerbPrepared(String target) {
    return '$target hazırlandı';
  }

  @override
  String activityVerbProcessed(String target) {
    return '$target işlendi';
  }

  @override
  String activityVerbPublished(String target) {
    return '$target yayınlandı';
  }

  @override
  String activityVerbRefined(String target) {
    return '$target iyileştirildi';
  }

  @override
  String activityVerbRefreshed(String target) {
    return '$target yenilendi';
  }

  @override
  String activityVerbRegistered(String target) {
    return '$target kaydedildi';
  }

  @override
  String activityVerbRenamed(String target) {
    return '$target yeniden adlandırıldı';
  }

  @override
  String activityVerbReordered(String target) {
    return '$target yeniden sıralandı';
  }

  @override
  String activityVerbResponded(String target) {
    return '$target yanıtlandı';
  }

  @override
  String activityVerbRestored(String target) {
    return '$target geri yüklendi';
  }

  @override
  String activityVerbResumed(String target) {
    return '$target devam ettirildi';
  }

  @override
  String activityVerbRetried(String target) {
    return '$target yeniden denendi';
  }

  @override
  String activityVerbReverted(String target) {
    return '$target geri alındı';
  }

  @override
  String activityVerbReviewed(String target) {
    return '$target incelendi';
  }

  @override
  String activityVerbRan(String target) {
    return '$target çalıştırıldı';
  }

  @override
  String activityVerbSelected(String target) {
    return '$target seçildi';
  }

  @override
  String activityVerbSent(String target) {
    return '$target gönderildi';
  }

  @override
  String activityVerbStaged(String target) {
    return '$target stage’e alındı';
  }

  @override
  String activityVerbSteered(String target) {
    return '$target yönlendirildi';
  }

  @override
  String activityVerbSubmitted(String target) {
    return '$target iletildi';
  }

  @override
  String activityVerbSynced(String target) {
    return '$target senkronize edildi';
  }

  @override
  String activityVerbToggled(String target) {
    return '$target açılıp kapatıldı';
  }

  @override
  String activityVerbUninstalled(String target) {
    return '$target kaldırıldı';
  }

  @override
  String activityVerbUnstaged(String target) {
    return '$target stage’den çıkarıldı';
  }

  @override
  String get activityTargetActionPolicy => 'eylem politikası';

  @override
  String get activityTargetGoalRun => 'hedef çalıştırması';

  @override
  String get activityTargetRunLog => 'çalıştırma günlüğü';

  @override
  String get activityTargetWorkingMemory => 'çalışma belleği';

  @override
  String get activityTargetRoutingPolicy => 'yönlendirme politikası';

  @override
  String get activityTargetAutonomy => 'özerklik';

  @override
  String get activityTargetCalendar => 'takvim';

  @override
  String get activityTargetChecker => 'denetleyici';

  @override
  String get activityTargetEditor => 'düzenleyici';

  @override
  String get activityTargetConfirmation => 'onay';

  @override
  String get activityTargetTunnel => 'tünel';

  @override
  String get activityTargetConversation => 'konuşma';

  @override
  String get activityTargetCredentials => 'kimlik bilgileri';

  @override
  String get activityTargetDictation => 'dikte';

  @override
  String get activityTargetAgentRun => 'ajan çalıştırması';

  @override
  String get activityTargetEvalSuite => 'eval paketi';

  @override
  String get activityTargetWorker => 'worker';

  @override
  String get activityTargetWorktree => 'çalışma ağacı';

  @override
  String get activityTargetMcpServer => 'MCP sunucusu';

  @override
  String get activityTargetMemoryAccessGrant => 'bellek erişim izni';

  @override
  String get activityTargetMemoryDomain => 'bellek alanı';

  @override
  String get activityTargetMemoryFact => 'bellek olgusu';

  @override
  String get activityTargetMemoryPolicy => 'bellek politikası';

  @override
  String get activityTargetFeed => 'akış';

  @override
  String get activityTargetNote => 'not';

  @override
  String get activityTargetPipelineRun => 'pipeline çalıştırması';

  @override
  String get activityTargetPipelineTrigger => 'pipeline tetikleyicisi';

  @override
  String get activityTargetPlan => 'plan';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'inceleme';

  @override
  String get activityTargetProcess => 'süreç';

  @override
  String get activityTargetProviderPolicy => 'sağlayıcı politikası';

  @override
  String get activityTargetReaction => 'tepki';

  @override
  String get activityTargetReviewSpace => 'inceleme alanı';

  @override
  String get activityTargetReviewStudio => 'inceleme stüdyosu';

  @override
  String get activityTargetServerData => 'sunucu verisi';

  @override
  String get activityTargetSoundscape => 'ses ortamı';

  @override
  String get activityTargetSession => 'oturum';

  @override
  String get activityTargetTerminal => 'terminal';

  @override
  String get activityTargetTicketLink => 'bilet bağlantısı';

  @override
  String get activityTargetTicketSync => 'bilet senkronizasyonu';

  @override
  String get activityTargetProfile => 'profil';

  @override
  String get activityTargetVoiceProfile => 'ses profili';

  @override
  String get activityTargetWeather => 'hava durumu tahmini';

  @override
  String get activityTargetWorkProduct => 'iş ürünü';

  @override
  String get activityChangedMemberRole => 'Bir üyenin rolünü değiştirdi';

  @override
  String get activityChangedMemberRepoAccess =>
      'Bir üyenin depo erişimini değiştirdi';

  @override
  String get activityRefreshedWeather => 'Hava durumu tahminini yeniledi';

  @override
  String get activitySetWeatherLocation => 'Hava durumu konumunu ayarladı';

  @override
  String get activityClearedWeatherLocation => 'Hava durumu konumunu temizledi';

  @override
  String get activityMarkedAllArticlesRead =>
      'Tüm makaleleri okundu olarak işaretledi';

  @override
  String get activityMarkedArticleRead =>
      'Bir makaleyi okundu olarak işaretledi';

  @override
  String get activityUpdatedSavedArticle => 'Kayıtlı bir makaleyi güncelledi';

  @override
  String get activityTookOverSession => 'Oturumu devraldı';

  @override
  String get activityHandedBackSession => 'Oturumu geri verdi';

  @override
  String get activityCommittedAndPushed => 'Commit etti ve push etti';

  @override
  String get activityBackedUpServer => 'Sunucu verisini yedekledi';

  @override
  String get activityRespondedToInvitation => 'Etkinlik davetine yanıt verdi';

  @override
  String get activityDisconnectedCalendar => 'Takvimin bağlantısını kesti';

  @override
  String get activityMarkedFileViewed =>
      'Bir dosyayı görüntülendi olarak işaretledi';

  @override
  String get activityRespondedToApproval => 'Bir onay isteğine yanıt verdi';

  @override
  String get activityChangedTunnel => 'Tünel ayarını değiştirdi';

  @override
  String get activitySentMessageToAgent => 'Ajana bir mesaj gönderdi';

  @override
  String get activityOpenedReviewSpace => 'İnceleme alanını açtı';

  @override
  String get activityOpenedStandingConversation => 'Kalıcı sohbeti açtı';

  @override
  String get activityStartedRecording => 'Kaydı başlattı';

  @override
  String get activityStoppedRecording => 'Kaydı durdurdu';

  @override
  String get activityToggledMcpServer => 'MCP sunucusunu açıp kapattı';

  @override
  String get activitySavedApiKey => 'Bir API anahtarı kaydetti';

  @override
  String get activityRemovedProviderCredential =>
      'Bir sağlayıcı kimlik bilgisini kaldırdı';

  @override
  String get activityUpdatedLinkedRepos => 'Bağlı depoları güncelledi';

  @override
  String get activityUnlinkedRepo => 'Bir deponun bağlantısını kesti';

  @override
  String get activityUpdatedActionItem => 'Bir eylem öğesini güncelledi';

  @override
  String get activityAdoptedFirstModelPick =>
      'Çalışma alanının varsayılanı olan bir modeli seçti';

  @override
  String adRulesCount(int count) {
    return '$count reklam kuralı';
  }

  @override
  String get adapter => 'Adaptör';

  @override
  String get adapters => 'Adaptörler';

  @override
  String get adaptersAutoDetected =>
      'Bu makinede otomatik algılanan ajan çalıştırıcıları mevcut. Ek çalıştırıcıları etkinleştirmek için eksik CLI araçlarını yükleyin.';

  @override
  String get add => 'Ekle';

  @override
  String get addAComment => 'Yorum ekle';

  @override
  String get addAReaction => 'Tepki ekle';

  @override
  String get addASuggestion => 'Öneri ekle';

  @override
  String get addEmoji => 'Emoji ekle';

  @override
  String get addFeed => 'Akış ekle';

  @override
  String get addressBarHint => 'Bir URL girin';

  @override
  String get addFromFile => 'Dosyadan ekle';

  @override
  String get addGif => 'GIF ekle';

  @override
  String get addLocalCheckoutDescription =>
      'Bu çalışma alanından hedeflemeye başlamak için yerel bir checkout ekleyin.';

  @override
  String get addRepository => 'Depo ekle';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count depo ekle',
      one: 'Depo ekle',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Sunucunun çalıştığı makinedeki klasörlere göz atın ve kaydetmek için git checkout\'larını seçin.';

  @override
  String get selectThisFolder => 'Bu klasörü seç';

  @override
  String get deselectThisFolder => 'Bu klasörün seçimini kaldır';

  @override
  String get goUp => 'Yukarı';

  @override
  String get noSubfoldersHere => 'Burada alt klasör yok';

  @override
  String get notAGitRepository => 'Bu klasör bir git deposu değil.';

  @override
  String get addToken => 'Token ekle';

  @override
  String get addWorkspace => 'Çalışma alanı ekle';

  @override
  String get addWorkspaceEllipsis => 'Çalışma alanı ekle…';

  @override
  String get added => 'Eklendi';

  @override
  String get addingEllipsis => 'Ekleniyor…';

  @override
  String get agent => 'Ajan';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sohbet',
      one: '1 sohbet',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çalışıyor',
      one: '1 çalışıyor',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Alt sohbetleri göster';

  @override
  String get conversationHideChildren => 'Alt sohbetleri gizle';

  @override
  String conversationTreeMenu(String title) {
    return '$title için seçenekler';
  }

  @override
  String childConversationOpenParent(String parent) {
    return '$parent sohbetini aç';
  }

  @override
  String get childConversationParent => 'Üst sohbet';

  @override
  String get childConversationClose => 'Kapat';

  @override
  String get childConversationTask => 'Görev';

  @override
  String get agentName => 'Ajan adı';

  @override
  String get agents => 'Ajanlar';

  @override
  String get usersMentionSection => 'Kişiler';

  @override
  String get ticketsMentionSection => 'Biletler';

  @override
  String get pullRequestsMentionSection => 'Pull requests';

  @override
  String get meetingsMentionSection => 'Toplantılar';

  @override
  String get entityRefTicketFallback => 'Bilet';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Toplantı';

  @override
  String get aiReview => 'AI incelemesi';

  @override
  String get all => 'Tümü';

  @override
  String get allCommits => 'Tüm commit\'ler';

  @override
  String get allSources => 'Tüm kaynaklar';

  @override
  String get allow => 'İzin ver';

  @override
  String get apiKeys => 'API anahtarları';

  @override
  String get appFont => 'Uygulama yazı tipi';

  @override
  String get appLogLevelDebugDescription =>
      'Ayrıntılı izler ekler — geliştirme için.';

  @override
  String get appLogLevelDebugLabel => 'Hata ayıklama';

  @override
  String get appLogLevelErrorDescription =>
      'Yalnızca beklenmeyen hatalar ve istisnalar.';

  @override
  String get appLogLevelErrorLabel => 'Hata';

  @override
  String get appLogLevelInfoDescription =>
      'Yaşam döngüsü ve durum iletileri ekler.';

  @override
  String get appLogLevelInfoLabel => 'Bilgi';

  @override
  String get appLogLevelNoneDescription => 'Hiç konsol çıktısı yok.';

  @override
  String get appLogLevelNoneLabel => 'Yok';

  @override
  String get appLogLevelVerboseDescription =>
      'Her şey. Çok gürültülü — yalnızca hata ayıklama için kullanın.';

  @override
  String get appLogLevelVerboseLabel => 'Ayrıntılı';

  @override
  String get appLogLevelWarningDescription =>
      'Uyarılar ve kurtarılabilir sorunlar ekler.';

  @override
  String get appLogLevelWarningLabel => 'Uyarı';

  @override
  String get appearanceLanguage => 'Görünüm ve dil';

  @override
  String get apply => 'Uygula';

  @override
  String get approve => 'Onayla';

  @override
  String get quickApprovePullRequest => 'Bu pull request\'i onayla';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Onay gerekli';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tane daha bekliyor',
      one: '1 tane daha bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Onaylandı';

  @override
  String get articleNoun => 'Makale';

  @override
  String get articlesSubscribed => 'Abone olduğunuz akışlardaki makaleler.';

  @override
  String get askAi => 'AI\'ya sor';

  @override
  String get askAiReviewDescription => 'Bu PR\'ı AI\'ya incelet';

  @override
  String get assignees => 'Atananlar';

  @override
  String get attachImage => 'Görüntü ekle';

  @override
  String get audioInput => 'Ses girişi';

  @override
  String get audioOutput => 'Ses çıkışı';

  @override
  String get authenticationToken => 'Kimlik doğrulama token\'ı';

  @override
  String get autoRecommended => 'Otomatik (önerilen)';

  @override
  String get available => 'Kullanılabilir';

  @override
  String get back => 'Geri';

  @override
  String get backLabel => 'Geri';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers =>
      'Reklamları, izleyicileri ve çerez bildirimlerini engelle';

  @override
  String get blocking => 'Engelleyici';

  @override
  String get bookmarkLabel => 'Yer imi';

  @override
  String get briefDescription => 'Kısa açıklama';

  @override
  String get bugLabel => 'Hata';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Paketlenmiş varsayılanlar — hiç güncellenmez';

  @override
  String get cancel => 'İptal';

  @override
  String get cancelEdit => 'Düzenlemeyi iptal et';

  @override
  String get categoryNavigation => 'Gezinme';

  @override
  String get change => 'Değiştir';

  @override
  String get changesRequested => 'Değişiklik istendi';

  @override
  String get spacesMentionSection => 'Alanlar';

  @override
  String get checkForUpdates => 'Güncellemeleri denetle';

  @override
  String get checking => 'Denetleniyor';

  @override
  String get checkingEllipsis => 'Denetleniyor…';

  @override
  String get chooseAppFont => 'Uygulama yazı tipini seç';

  @override
  String get chooseCodeFont => 'Kod yazı tipini seç';

  @override
  String get clear => 'Temizle';

  @override
  String get clickToRetry => 'Yeniden denemek için tıklayın';

  @override
  String get close => 'Kapat';

  @override
  String get closeEsc => 'Kapat (Esc)';

  @override
  String get closeReader => 'Okuyucuyu kapat';

  @override
  String get closed => 'Kapalı';

  @override
  String get codeFont => 'Kod yazı tipi';

  @override
  String get codeFontLigatures => 'Kod yazı tipi ligatürleri';

  @override
  String get codeFontLigaturesDescription =>
      'Programlama ligatürlerini (=>, !=, ->) kodda ve diff\'lerde birleşik glifler olarak göster';

  @override
  String get markdownTabSize => 'Sekme boyutu';

  @override
  String get markdownTabSizeDescription =>
      'Markdown yazarken Tab tuşunun girintileyeceği boşluk sayısı';

  @override
  String get collapse => 'Daralt';

  @override
  String get commandPalette => 'Komut paleti';

  @override
  String get commandPaletteOrgMembers => 'Kuruluş üyeleri';

  @override
  String get commandPaletteBrowseTeam => 'Ekibe göz at';

  @override
  String get commandPaletteBrowseTeamDesc => 'Tüm kuruluş üyelerini görüntüle';

  @override
  String get compactDone =>
      'Sohbet sıkıştırıldı. Önceki geçmiş bir özete indirgendi.';

  @override
  String get compactNothing =>
      'Henüz sıkıştırılacak bir şey yok. Sohbet hâlâ kısa.';

  @override
  String get compactBusy =>
      'Bir ajan hâlâ çalışıyor. Tur bittiğinde sıkıştırın.';

  @override
  String get compactUnavailable => 'Bu sunucuda sıkıştırma kullanılamıyor.';

  @override
  String get commandsMentionSection => 'Komutlar';

  @override
  String get comment => 'Yorum';

  @override
  String get commentOnThisFile => 'Bu dosyaya yorum yap';

  @override
  String get commented => 'Yorumlandı';

  @override
  String get commits => 'Commit\'ler';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Toplam $total commit\'in son $loaded tanesi gösteriliyor';
  }

  @override
  String get prCloneProgressCloningTitle => 'Depo klonlanıyor';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Bu PR $fileCount dosyayı değiştiriyor ve GitHub API sınırını aşıyor. Depo yerel olarak klonlanıyor…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Bu PR GitHub\'ın API dosya sınırını aşıyor. Depo yerel olarak klonlanıyor…';

  @override
  String get prCloneProgressFetchingTitle => 'PR ref\'leri alınıyor';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Temel dal ve PR head ref\'i alınıyor…';

  @override
  String get prCloneProgressComputingTitle => 'Diff hesaplanıyor';

  @override
  String get prCloneProgressComputingSubtitle =>
      'git diff yerel olarak çalıştırılıyor…';

  @override
  String get prCloneProgressErrorTitle => 'Diff yüklenemedi';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Klonlama veya diff hesaplama sırasında bir hata oluştu. Lütfen yenilemeyi deneyin.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Hâlâ çalışıyor… $elapsed geçti';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Güven: %$percent';
  }

  @override
  String get configuredLabel => 'Yapılandırıldı.';

  @override
  String get confirmedBy => 'Onaylayan';

  @override
  String get consensus => 'Uzlaşı';

  @override
  String get contentHint => 'Nelerin hatırlanması gerektiği';

  @override
  String get contentLabel => 'İçerik';

  @override
  String get contentMarkdown => 'İçerik (Markdown)';

  @override
  String get continueLabel => 'Devam et';

  @override
  String get conversationMode => 'Mod';

  @override
  String cookieRulesCount(int count) {
    return '$count çerez kuralı';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Onaylamak için $value yazın.';
  }

  @override
  String get copied => 'Kopyalandı!';

  @override
  String get copy => 'Kopyala';

  @override
  String get copyAddress => 'Adresi kopyala';

  @override
  String get copyBaseBranchTooltip => 'Temel dal adını kopyala';

  @override
  String get copyHeadBranchTooltip => 'Head dal adını kopyala';

  @override
  String couldNotListDevices(String error) {
    return 'Cihazlar listelenemedi: $error';
  }

  @override
  String get create => 'Oluştur';

  @override
  String get createOrSelectWorkspace =>
      'Depo eklemeden önce bir çalışma alanı oluşturun veya seçin.';

  @override
  String get createPullRequest => 'Pull request oluştur';

  @override
  String get createdByMe => 'Benim oluşturduklarım';

  @override
  String get currentParticipants => 'Mevcut katılımcılar';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
      one: '1 gün önce',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Devre dışı bırak';

  @override
  String get delete => 'Sil';

  @override
  String get deleteSpace => 'Space\'i sil';

  @override
  String deleteConfirmName(String name) {
    return '\"$name\" silinsin mi?';
  }

  @override
  String get deleteFact => 'Gerçeği sil';

  @override
  String get deleteFeedBody =>
      'Bu, feed\'i ve önbelleğe alınmış tüm makalelerini kaldırır. Bu feed\'den yer imine eklenmiş makaleler de kaldırılır.';

  @override
  String deleteFeedConfirm(String name) {
    return '\"$name\" silinsin mi?';
  }

  @override
  String get deletePolicy => 'Politikayı sil';

  @override
  String get deletePolicyConfirm =>
      'Bu politika silinsin mi? Bu işlem geri alınamaz.';

  @override
  String deleteTopicConfirm(String topic) {
    return '\"$topic\" silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String get deleteWorkspace => 'Çalışma alanını sil';

  @override
  String get deny => 'Reddet';

  @override
  String get detailsLabel => 'Ayrıntılar';

  @override
  String get descriptionLabel => 'Açıklama';

  @override
  String detectedBackend(String label) {
    return 'Algılandı: $label';
  }

  @override
  String get detectedRunners => 'Algılanan runner\'lar';

  @override
  String get detectingInputDevices => 'Giriş cihazları algılanıyor…';

  @override
  String detectionFailed(String error) {
    return 'Algılama başarısız: $error';
  }

  @override
  String get disabled => 'Devre dışı';

  @override
  String get discover => 'Keşfet';

  @override
  String get dismissed => 'Kapatıldı';

  @override
  String get domainHint => 'ör. api-performance';

  @override
  String get domainLabel => 'Alan';

  @override
  String get download => 'İndir';

  @override
  String get downloadingLabel => 'İndiriliyor';

  @override
  String downloadingModel(int pct) {
    return 'Model indiriliyor… %$pct';
  }

  @override
  String get draft => 'Taslak';

  @override
  String get draftLabel => 'Taslak';

  @override
  String get edit => 'Düzenle';

  @override
  String get edited => 'düzenlendi';

  @override
  String get editMessage => 'Mesajı düzenle';

  @override
  String get revertToThere => 'Oraya geri al';

  @override
  String get sendAsNewMessage => 'Yeni mesaj olarak gönder';

  @override
  String get editMessageChoiceBody =>
      'Geri alma bu mesajdan sonrakileri gizler ve aracının dosyalarını geri sarar. Bunu geri alabilirsiniz. Yeni mesaj olarak göndermek konuşmayı olduğu gibi bırakır.';

  @override
  String get deleteMessage => 'Mesajı sil';

  @override
  String get deleteMessageConfirm =>
      'Bu mesaj silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get messageDeleted => 'Mesaj silindi';

  @override
  String get searchInConversation => 'Sohbette ara';

  @override
  String get searchMessagesHint => 'Mesajlarda ara…';

  @override
  String get noMessagesFound => 'Mesaj bulunamadı';

  @override
  String get editFact => 'Gerçeği düzenle';

  @override
  String get editPolicy => 'Politikayı düzenle';

  @override
  String get editSuggestedCodeHint => 'Önerilen kodu düzenle…';

  @override
  String get editSuggestion => 'Düzenleme önerisi';

  @override
  String get egArchitect => 'ör. architect';

  @override
  String get egControlCenter => 'ör. control-center';

  @override
  String get egPlatform => 'ör. Platform';

  @override
  String get egSamuelAlev => 'ör. SamuelAlev';

  @override
  String get egTheVerge => 'ör. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Kurulum başarısız: $error';
  }

  @override
  String get embeddingInstalled =>
      'Yerel embedding modeli kuruldu. Hibrit arama etkin.';

  @override
  String get embeddingModel => 'Embedding modeli (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Kurulu değil. Etkinleştirilene kadar arama yalnızca anahtar kelimeye düşer.';

  @override
  String get embeddingRedownloadBody =>
      'Mevcut model dosyaları silinip yeniden indirilecek. İndirme tamamlanana kadar semantik arama kullanılamaz.';

  @override
  String get embeddingRemoveBody =>
      'Yeniden kurana kadar semantik arama devre dışı kalır. İstediğiniz zaman yeniden kurabilirsiniz.';

  @override
  String get speakerDiarization => 'Konuşmacı diarizasyonu';

  @override
  String get diarizationModel => 'Diarizasyon modeli';

  @override
  String get diarizationInstalled =>
      'Kurulu — toplantı dökümlerinde konuşmacıları adlandırır';

  @override
  String get diarizationNotInstalled =>
      'Kurulu değil — toplantı konuşmacıları ayrılmaz';

  @override
  String diarizationInstallFailed(String error) {
    return 'Kurulum başarısız: $error';
  }

  @override
  String get redownloadDiarizationModel => 'Diarizasyon modelini yeniden indir';

  @override
  String get diarizationRedownloadBody =>
      'Mevcut diarizasyon modellerini kaldırır ve yeniden indirir.';

  @override
  String get removeDiarizationModel => 'Diarizasyon modelini kaldır';

  @override
  String get diarizationRemoveBody =>
      'Cihazdaki diarizasyon modellerini siler. Daha önce üretilen toplantı dökümleri etkilenmez.';

  @override
  String get enableNotifications => 'Bildirimleri etkinleştir';

  @override
  String get enableSandboxing => 'Korumalı alanı etkinleştir';

  @override
  String get enabled => 'Etkin';

  @override
  String errorWithDetail(String error) {
    return 'Hata: $error';
  }

  @override
  String get expand => 'Genişlet';

  @override
  String extractingModel(int pct) {
    return 'Model çıkarılıyor… $pct%';
  }

  @override
  String get fact => 'Olgu';

  @override
  String factCount(int count) {
    return '$count olgu';
  }

  @override
  String factCountPlural(int count) {
    return '$count olgu';
  }

  @override
  String get facts => 'Olgular';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount olgu · $policyCount politika';
  }

  @override
  String get failed => 'Başarısız';

  @override
  String get failedToLoad => 'Yüklenemedi';

  @override
  String failedToLoadFeeds(String error) {
    return 'Akışlar yüklenemedi: $error';
  }

  @override
  String get failedToLoadGifs => 'GIF\'ler yüklenemedi';

  @override
  String failedToLoadLogs(String error) {
    return 'Günlükler yüklenemedi: $error';
  }

  @override
  String get failedToLoadRepos => 'Depolar yüklenemedi';

  @override
  String get failedToLoadWorkspaces => 'Çalışma alanları yüklenemedi';

  @override
  String failedToStartAiReview(String error) {
    return 'AI incelemesi başlatılamadı: $error';
  }

  @override
  String get failedToStartMicTest => 'Mikrofon testi başlatılamadı.';

  @override
  String failedToSubmitReview(String error) {
    return 'İnceleme gönderilemedi: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return '$name yüklenemedi: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Başarısız: $error';
  }

  @override
  String get failure => 'Başarısızlık';

  @override
  String get feedAlreadyExists => 'Bu URL\'ye sahip bir akış zaten var.';

  @override
  String get feedUrlExample => 'ör. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'Akış URL\'si';

  @override
  String feedsCount(int count) {
    return 'Akışlar ($count)';
  }

  @override
  String get filesChanged => 'Değişen dosyalar';

  @override
  String filesCount(int count) {
    return '$count dosya';
  }

  @override
  String get filesMentionSection => 'Dosyalar';

  @override
  String get filterFilesHint => 'Dosyaları filtrele…';

  @override
  String get filterLists => 'Listeleri filtrele';

  @override
  String get filterSkillsPlaceholder => 'Becerileri filtrele…';

  @override
  String get finish => 'Bitir';

  @override
  String get fix => 'Düzelt';

  @override
  String get forward => 'İleri';

  @override
  String get general => 'Genel';

  @override
  String get githubLink => 'GitHub bağlantısı';

  @override
  String get claudeStatusFetchFailed => 'status.claude.com\'a ulaşılamadı';

  @override
  String get claudeStatusOpenInBrowser => 'status.claude.com\'u aç';

  @override
  String get githubStatusFetchFailed => 'githubstatus.com\'a ulaşılamadı';

  @override
  String get githubDegradedTitle => 'GitHub sorun bildiriyor';

  @override
  String githubDegradedStatusLine(String status) {
    return 'GitHub durumu: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'GitHub durumu: $status. Kurtulana kadar pull request verileri eski veya eksik olabilir.';
  }

  @override
  String get githubStatusOpenInBrowser => 'githubstatus.com\'u aç';

  @override
  String get githubStatusRefresh => 'Yenile';

  @override
  String githubStatusUpdated(String time) {
    return 'Güncellendi $time';
  }

  @override
  String get kimiStatusFetchFailed => 'status.moonshot.cn\'e ulaşılamadı';

  @override
  String get kimiStatusOpenInBrowser => 'status.moonshot.cn\'i aç';

  @override
  String get openaiStatusFetchFailed => 'status.openai.com\'a ulaşılamadı';

  @override
  String get openaiStatusOpenInBrowser => 'status.openai.com\'u aç';

  @override
  String get serviceStatusMaintenance => 'Bakım';

  @override
  String get serviceStatusMajorIssues => 'Ciddi sorunlar';

  @override
  String get serviceStatusMinorIssues => 'Küçük sorunlar';

  @override
  String get serviceStatusOperational => 'Çalışıyor';

  @override
  String get serviceStatusOutage => 'Kesinti';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Hizmet durumu';

  @override
  String get serviceStatusUnknown => 'Bilinmiyor';

  @override
  String lastChecked(String time) {
    return 'Kontrol edildi $time';
  }

  @override
  String get lastCheckedRecently => 'Yakın zamanda kontrol edildi';

  @override
  String get giveYourWorkAHome => 'Çalışmana bir yuva ver.';

  @override
  String get goBack => 'Geri git';

  @override
  String get goForward => 'İleri git';

  @override
  String get googleFonts => 'Google Fonts';

  @override
  String get high => 'Yüksek';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat önce',
      one: '1 saat önce',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'şimdi';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count dk';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count sa';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count g';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count ay';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count y';
  }

  @override
  String get images => 'Görseller';

  @override
  String get inactive => 'Etkin değil';

  @override
  String get install => 'Yükle';

  @override
  String installedVersion(String version) {
    return 'Yüklü $version';
  }

  @override
  String get invite => 'Davet et';

  @override
  String get isolateAgentExecution => 'Ajan yürütmesini yalıt.';

  @override
  String get justNow => 'Az önce';

  @override
  String get keepSandboxing => 'Sandboxing\'i koru';

  @override
  String get keybindingAddRepository => 'Depo ekle';

  @override
  String get keybindingCommandPalette => 'Komut paleti';

  @override
  String get keybindingFocusSearch => 'Aramaya odaklan';

  @override
  String get keybindingNewWorkspace => 'Yeni çalışma alanı';

  @override
  String get keybindingNextArticle => 'Sonraki makale';

  @override
  String get keybindingNextSpace => 'Sonraki space';

  @override
  String get keybindingNextWorkspace => 'Sonraki çalışma alanı';

  @override
  String get keybindingOpenArticle => 'Makaleyi aç';

  @override
  String get keybindingOpenPr => 'PR aç';

  @override
  String get keybindingOpenSettings => 'Ayarları aç';

  @override
  String get keybindingOpenWorkspace => 'Çalışma alanını aç';

  @override
  String get keybindingPreviousArticle => 'Önceki makale';

  @override
  String get keybindingPreviousSpace => 'Önceki alan';

  @override
  String get keybindingPreviousWorkspace => 'Önceki çalışma alanı';

  @override
  String get keybindingRefresh => 'Yenile';

  @override
  String get keybindingSendMessage => 'Mesaj gönder';

  @override
  String get keybindingToggleBookmark => 'Yer imini aç/kapat';

  @override
  String get keybindingToggleTheme => 'Temayı değiştir';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Çalışma alanı değiştiriciyi aç/kapat';

  @override
  String get keybindingWorkspace1 => 'Çalışma alanı 1';

  @override
  String get keybindingWorkspace2 => 'Çalışma alanı 2';

  @override
  String get keybindingWorkspace3 => 'Çalışma alanı 3';

  @override
  String get keybindingWorkspace4 => 'Çalışma alanı 4';

  @override
  String get keybindingWorkspace5 => 'Çalışma alanı 5';

  @override
  String get keybindingWorkspace6 => 'Çalışma alanı 6';

  @override
  String get keybindingWorkspace7 => 'Çalışma alanı 7';

  @override
  String get keybindingWorkspace8 => 'Çalışma alanı 8';

  @override
  String get keybindingWorkspace9 => 'Çalışma alanı 9';

  @override
  String get killRunning => 'Çalışanı sonlandır';

  @override
  String get languageSystem => 'Sistem';

  @override
  String get leaveACommentEllipsis => 'Yorum bırak…';

  @override
  String get legendLabel => 'Gösterge';

  @override
  String get lessLabel => 'Daha az';

  @override
  String get letsPluginTools => 'Araçlarını bağlayalım.';

  @override
  String get level => 'Düzey';

  @override
  String get loadingModels => 'Modeller yükleniyor…';

  @override
  String get logLevel => 'Log düzeyi';

  @override
  String get logs => 'Loglar';

  @override
  String get low => 'Düşük';

  @override
  String get maintenance => 'Bakım';

  @override
  String get manageParticipants => 'Katılımcıları yönet';

  @override
  String get manageWorkspaces => 'Çalışma alanlarını yönet';

  @override
  String get reorderWorkspace => 'Çalışma alanını yeniden sırala';

  @override
  String get matchOsAppearance =>
      'İşletim sistemi görünümünü kullan veya sabit bir mod seç.';

  @override
  String get mcpNotAvailableOnServer =>
      'Bağlı sunucuda MCP sunucu denetimi kullanılamıyor.';

  @override
  String get modelManagedOnServer =>
      'Bu model sunucu makinesinde çalışır ve orada yönetilir.';

  @override
  String get mcpServer => 'MCP sunucusu';

  @override
  String get medium => 'Orta';

  @override
  String get memoryDataHint =>
      'Ajanlar çalıştıkça olgular ve politikalar burada görünür.';

  @override
  String get merge => 'Birleştir';

  @override
  String get merged => 'Birleştirildi';

  @override
  String get messagePlaceholder => 'Mesaj… (@ ile bahset, / ile komut)';

  @override
  String get runSettingsDialogTitle => 'Model ve efor';

  @override
  String get runSettingsSearchHint => 'Modellerde ara';

  @override
  String get runSettingsUseDefault => 'Çalışma alanı varsayılanını kullan';

  @override
  String get runSettingsNoDefault =>
      'Çalışma alanı için varsayılan ayarlanmamış';

  @override
  String get runSettingsNoModels =>
      'Kullanılabilir model yok. Ayarlar\'dan bir sağlayıcı bağlayın.';

  @override
  String get runSettingsEffort => 'Efor';

  @override
  String runSettingsEffortSemantics(String model) {
    return '$model için efor';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Model seçin';

  @override
  String get composerProviderSignInChip => 'Sağlayıcıya oturum aç';

  @override
  String get composerProviderMissingChip => 'Kullanılabilir model yok';

  @override
  String get composerProviderNoticeOwner =>
      'Bu çalışma alanında henüz hiçbir model çalışamaz. Bir ajanla sohbet etmek için bir model sağlayıcısında oturum açın.';

  @override
  String get composerProviderNoticeMember =>
      'Bu çalışma alanında henüz hiçbir model çalışamaz. Bir ajanla sohbet edebilmeniz için sunucu sahibinden bir model sağlayıcısında oturum açmasını isteyin.';

  @override
  String get composerProviderNoticeAction => 'Sağlayıcıları aç';

  @override
  String get composerProviderSendBlocked =>
      'Bu çalışma alanında hiçbir model çalışamaz';

  @override
  String get composerModelsUnknownNotice =>
      'Bu çalışma alanının çalıştırabileceği modellerin listesi okunamadı. Yine de mesaj gönderebilirsiniz.';

  @override
  String get composerProviderCheckAgain => 'Yeniden kontrol et';

  @override
  String get runSettingsModelsUnreadable =>
      'Model sağlayıcıları şu an okunamadı, bu yüzden hiçbir model listelenemiyor. Yeniden deneyin.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return '$lanes için modeller okunamadı.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Model: $model. Modeli ve eforu değiştir';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Model: $model, efor: $effort. Modeli ve eforu değiştir';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (çalışma alanı varsayılanı)';
  }

  @override
  String get refusalConversationArchived =>
      'Bu sohbet arşivlendi. Ajanı yeniden başlatmak için arşivden çıkarın.';

  @override
  String get refusalSpaceArchived =>
      'Bu alan arşivlendi. Ajanlarını yeniden başlatmak için alanı arşivden çıkarın.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Bu model artık çalışma alanının varsayılanı. Bunu Ayarlar → Çalışma alanı → Modeller bölümünden değiştirebilirsiniz.';

  @override
  String get childStateHeld => 'Tutuldu';

  @override
  String get childStateWaiting => 'Bekliyor';

  @override
  String get runSettingsMissing => 'Önce bu sohbet için bir model seçin';

  @override
  String get refusalAgentDepthExceeded =>
      'Bu derinlikteki bir alt sohbet yeni bir alt sohbet başlatamaz.';

  @override
  String get refusalAgentRosterFull =>
      'Bu sohbetin tutabileceği kadar alt sohbeti var. Önce birini kapatın.';

  @override
  String get refusalAgentMessageTooLong =>
      'Bu mesaj bir ajana göndermek için çok uzun.';

  @override
  String get refusalAgentRateLimited =>
      'Bu ajana aynı anda çok fazla ileti gönderildi. Biraz bekleyip yeniden deneyin.';

  @override
  String get refusalAgentReplyCycle => 'Bu ajanlar zaten birbirini bekliyor.';

  @override
  String get refusalAgentBadReply => 'Bu yanıt açık bir soruyla eşleşmiyor.';

  @override
  String get refusalAgentQuestionAnswered => 'Bu sorunun zaten yanıtı var.';

  @override
  String get refusalAgentTitleTaken =>
      'Bu sohbette bu başlığa sahip başka bir alt sohbet var.';

  @override
  String get refusalAgentTitleInvalid =>
      'Alt sohbetin başlığı 1 ile 80 karakter arasında olmalı ve parent, all ya da you olamaz.';

  @override
  String get refusalAgentUnknownTitle =>
      'Bu sohbette bu başlığa sahip bir alt sohbet yok.';

  @override
  String get refusalAgentChildClosed =>
      'Bu alt sohbet kapalı ve başka mesaj kabul etmiyor.';

  @override
  String get refusalConversationNotChild =>
      'Bu yolla yalnızca bir alt sohbet durdurulabilir veya kapatılabilir.';

  @override
  String get refusalConversationChildMode =>
      'Bir alt sohbetin modu değiştirilemez.';

  @override
  String get refusalConversationChildTarget =>
      'Bir alt sohbet burada kullanılamaz. Ait olduğu sohbeti seçin.';

  @override
  String get refusalConversationChildArchive =>
      'Bir alt sohbet, ait olduğu sohbetle birlikte arşivlenir. Bunun yerine kapatın.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Bu plan zaten onaylandı, reddedildi veya değiştirildi.';

  @override
  String get refusalPipelineRunNotYours =>
      'Yalnızca bu çalıştırmanın adına hareket ettiği kişi bunu değiştirebilir.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Yeni sınır, mevcut sınırın ve şimdiye dek harcananın üzerinde olmalı ve en fazla $ceiling olabilir.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Biri sınırı önce yükseltti. Yeni sınıra bakıp yeniden deneyin.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Bu ayarı sunucu yönetiyor; burada değiştirilemez.';

  @override
  String get refusalAgentTurnCeiling =>
      'Bu sohbet ve alt sohbetleri, bir tur için izin verilen mesaj sayısına ulaştı. Ana sohbetin bir sonraki turu başladıktan sonra yeniden deneyin.';

  @override
  String get refusalAgentBusBusy =>
      'Bu sohbet ve alt sohbetleri meşgul. Biraz sonra yeniden deneyin.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Bu çalışma alanı artık o modeli çalıştıramıyor. Başka bir model seçip yeniden deneyin.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Çalışma alanının varsayılan modeli bu sunucuda çalıştırılamaz. Bu sohbet için bir model seçin ya da Ayarlar → Çalışma alanı → Modeller bölümünden varsayılanı değiştirin.';

  @override
  String get refusalModelOverrideInvalid =>
      'Bu model sunucu tarafından tanınmıyor. Listeden bir model seçin.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Bu bütçe geçerli değil. Aylık sınırı ve uyarı eşiğini kontrol edin.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Bu çalışma alanı o denetleyici modelini çalıştıramıyor. Başka bir denetleyici seçin.';

  @override
  String get refusalConversationChildFork =>
      'Bir alt sohbet çatallanamaz. Bunun yerine ana sohbeti çatallayın.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Yalnızca ajanın adına çalıştığı kişi veya bir çalışma alanı yöneticisi bu isteği yanıtlayabilir.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Bu tür işlem her zaman sorulur. Bir kural buna izin veremez.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap, bir çalıştırmanın sahip olabileceği en yüksek sınır.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Bu bilet zaten yapay zekâyla başlatıldı.';

  @override
  String get refusalTicketClosed =>
      'Kapalı bir bilet yapay zekâyla başlatılamaz.';

  @override
  String get refusalTicketSpaceMissing =>
      'Bu biletin, sohbet başlatılacak bir alanı yok.';

  @override
  String get navConversations => 'Alanlar';

  @override
  String get microphonePermissionDenied => 'Mikrofon izni reddedildi.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika önce',
      one: '1 dakika önce',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Model';

  @override
  String get modified => 'Değiştirildi';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay önce',
      one: '1 ay önce',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Daha fazla';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Ad';

  @override
  String get nameAndUrlRequired => 'Ad ve URL gerekli';

  @override
  String get nameLabel => 'Ad';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Yerel sandbox $platform üzerinde kullanılabilir.';
  }

  @override
  String get nativeSandboxNeedsInstall => 'Yerel sandbox kurulumu gerekli';

  @override
  String get navObservability => 'Gözlemlenebilirlik';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get exitSettings => 'Ayarlardan çık';

  @override
  String networkBlockCount(int count) {
    return '$count ağ bloğu';
  }

  @override
  String get neutral => 'Nötr';

  @override
  String get newCommitsPushed =>
      'Yeni commit\'ler gönderildi — farkı yeniden yüklemek için tıkla';

  @override
  String get newsfeed => 'Haber akışı';

  @override
  String get newsfeedLabel => 'Haber akışı';

  @override
  String get newsfeedSettingsDescription =>
      'Abone olunan akışları ve okuyucu tercihlerini yönet.';

  @override
  String get newsfeedSettingsTitle => 'Haber akışı ayarları';

  @override
  String get nextMatch => 'Sonraki eşleşme (↵)';

  @override
  String get noActiveWorkspace => 'Etkin çalışma alanı veya depo seçilmedi.';

  @override
  String get noActiveWorkspaceCreate => 'Etkin çalışma alanı yok';

  @override
  String get noActiveWorkspaceGithub =>
      'GitHub deposu olan etkin çalışma alanı yok.';

  @override
  String get noArticlesYet => 'Henüz makale yok';

  @override
  String get noArticlesYetBody => 'Akışlarınızdaki makaleler burada görünür.';

  @override
  String get noExecutionLogsYet => 'Henüz yürütme günlüğü yok';

  @override
  String get noFacts => 'Henüz olgu yok';

  @override
  String get noFeedsYet => 'Henüz akış yok';

  @override
  String get noFileAnchor =>
      'Dosya çapası yok — satır içi yorum gönderilemiyor.';

  @override
  String get noFileChangesInScope => 'Bu kapsamda dosya değişikliği yok';

  @override
  String get noGifsFound => 'GIF bulunamadı';

  @override
  String get noInputDevicesDetected =>
      'Giriş aygıtı algılanmadı — sistem varsayılanı kullanılıyor.';

  @override
  String get noMatchingFiles => 'Eşleşen dosya yok';

  @override
  String get noMatchingGoogleFonts => 'Eşleşen Google Fonts yok.';

  @override
  String get noMemoryData => 'Henüz bellek verisi yok';

  @override
  String get noMessagesYet => 'Henüz mesaj yok';

  @override
  String get noOpenPullRequests => 'Açık pull request yok';

  @override
  String get noPolicies => 'Henüz politika yok';

  @override
  String get noReposInWorkspaceYet => 'Bu çalışma alanında henüz depo yok';

  @override
  String get noRunnersDetected =>
      'Henüz runner algılanmadı. Yeniden taramak için yenileyin.';

  @override
  String get noSavedArticles => 'Kayıtlı makale yok';

  @override
  String get noSavedArticlesBody => 'Kaydettiğiniz makaleler burada görünür.';

  @override
  String get noSystemFonts => 'Sistem yazı tipi algılanmadı.';

  @override
  String get noWorkingMemory => 'Henüz çalışma belleği notu yok.';

  @override
  String get notAvailable => 'Kullanılamıyor';

  @override
  String get notConfiguredLabel => 'Yapılandırılmamış.';

  @override
  String get notFoundLabel => 'Bulunamadı';

  @override
  String get notes => 'Notlar';

  @override
  String get notificationAgentFinished => 'Ajan tamamlandı';

  @override
  String get notificationPrMentioned => 'Pull request\'te bahsedildi';

  @override
  String get notificationNewMessages => 'Yeni mesajlar';

  @override
  String get notificationPrMerged => 'PR birleştirildi';

  @override
  String get notificationPrPublished => 'PR yayınlandı';

  @override
  String get notificationReviewRequested => 'İnceleme istendi';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get notifyAgentRunCompleted =>
      'Bir ajan çalışmayı tamamladığında bildir.';

  @override
  String get notifyPrMentioned =>
      'Bir pull request\'te sizden bahsedildiğinde bildir.';

  @override
  String get notifyNewMessages => 'Bir alanda sizden bahsedildiğinde bildir.';

  @override
  String get notifyPrMerged => 'Bir pull request birleştirildiğinde bildir.';

  @override
  String get notifyPrPublished =>
      'Bir ajan pull request yayınladığında bildir.';

  @override
  String get notifyReviewRequested =>
      'Bir pull request\'te incelemeniz istendiğinde bildir.';

  @override
  String get notificationReviewStale => 'İnceleme güncel değil';

  @override
  String get notifyReviewStale =>
      'İncelediğiniz bir pull request\'e yeni commit geldiğinde';

  @override
  String get notificationPrMergeReadiness => 'Birleştirmeye hazır';

  @override
  String get notifyPrMergeReadiness =>
      'Yazar olduğunuz bir pull request birleştirilebilir hale geldiğinde veya bu durumu kaybettiğinde bildir.';

  @override
  String get notificationPrReviewDecision => 'İnceleme kararları';

  @override
  String get notifyPrReviewDecision =>
      'Bir inceleyen onayladığında, değişiklik istediğinde veya onayı iptal edildiğinde bildir.';

  @override
  String get notificationPrChecksStatus => 'Kontroller';

  @override
  String get notifyPrChecksStatus =>
      'Yazar olduğunuz bir pull request\'te CI başarısız olduğunda ve düzeldiğinde bildir.';

  @override
  String get notificationPrThreadActivity => 'İnceleme dizileri';

  @override
  String get notifyPrThreadActivity =>
      'İçinde olduğunuz bir dizide biri yanıt verdiğinde veya çözdüğünde bildir.';

  @override
  String get notificationPrReminder => 'Pull request hatırlatıcıları';

  @override
  String get notifyPrReminder =>
      'Bir pull request\'te kurduğunuz bir hatırlatıcının zamanı geldiğinde bildir.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Hatırlatıcı: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Birleştirmeye hazır';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle için gereken her şey tamam.';
  }

  @override
  String get notificationPrMergeBlocked => 'Artık birleştirilemez';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle temel dal ile çakışıyor.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle temel dalın gerisinde.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle zorunlu bir inceleme bekliyor.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Bir inceleyen $prTitle için değişiklik istedi.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return '$prTitle üzerinde kontroller başarısız.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle artık birleştirilemez.';
  }

  @override
  String get notificationPrApproved => 'Pull request onaylandı';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login $prTitle isteğini onayladı';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle onaylandı';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'yanıt vermesi gereken $count inceleyen var',
      one: 'yanıt vermesi gereken 1 inceleyen var',
      zero: 'kalan inceleyen yok',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Değişiklik istendi';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login $prTitle için değişiklik istedi';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return '$prTitle için değişiklik istendi';
  }

  @override
  String get notificationPrReviewDismissed => 'Onay iptal edildi';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle yeniden incelenmeli.';
  }

  @override
  String get notificationPrChecksFailed => 'Kontroller başarısız';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName, $prTitle üzerinde başarısız oldu';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return '$prTitle üzerinde kontroller başarısız oluyor';
  }

  @override
  String get notificationPrChecksRecovered => 'Kontroller geçiyor';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle yeniden yeşil.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login senden $location içinde bahsetti';
  }

  @override
  String get notificationPrThreadReplied => 'Yeni yanıt';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login $location içinde yanıt verdi';
  }

  @override
  String get notificationPrThreadResolved => 'Konuşma çözüldü';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return '$location içindeki konuşman çözüldü.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return '$pullRequest pull request\'inde $location içindeki konuşman çözüldü.';
  }

  @override
  String get notificationGroupAgents => 'Ajanlar';

  @override
  String get notificationGroupPullRequests => 'Pull request\'ler';

  @override
  String get notificationGroupMessages => 'Mesajlar';

  @override
  String get notificationGroupTickets => 'Biletler';

  @override
  String get notificationGroupCalendar => 'Takvim';

  @override
  String get notificationGroupMachines => 'Makineler';

  @override
  String get notificationSectionSound => 'Ses';

  @override
  String get notificationSectionSchedule => 'Zamanlama';

  @override
  String get notificationSectionEvents => 'Olaylar';

  @override
  String get notificationsMutedRepos => 'Sessize alınan depolar';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count depo sessize alındı',
      one: '1 depo sessize alındı',
      zero: 'Sessize alınan depo yok',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Bu depoyu sessize al';

  @override
  String get onboardingLinuxDescription =>
      'Control Center, ajan yürütmesini yalıtmak için Linux konteynerleri kullanabilir.';

  @override
  String get onboardingMacosDescription =>
      'Control Center, ajan yürütmesini yalıtmak için macOS\'ta yerel sandbox kullanır.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox bu platformda kullanılamıyor. Ajan yürütmesi yalıtım olmadan gerçekleşecek.';

  @override
  String get openArticlesInApp => 'Makaleleri uygulamada aç';

  @override
  String get openInBrowser => 'Tarayıcıda aç';

  @override
  String get openedInYourBrowser => 'Tarayıcınızda açıldı.';

  @override
  String get openLabel => 'Aç';

  @override
  String get openOnGithub => 'GitHub\'da aç';

  @override
  String get openStatus => 'Açık';

  @override
  String get otherLabel => 'Diğer';

  @override
  String get ownerOrganization => 'Sahip / Kuruluş';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Geçti';

  @override
  String get pasteValueHere => 'Değeri buraya yapıştır';

  @override
  String get policies => 'Politikalar';

  @override
  String get policiesHint =>
      'Ajanlar olguları yükselttiğinde politikalar burada görünür.';

  @override
  String get policy => 'Politika';

  @override
  String get popular => 'Popüler';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Gönderiliyor…';

  @override
  String get prCommits => 'Commit\'ler';

  @override
  String get prMergedBody => 'Bir pull request birleştirildi';

  @override
  String get prMoreActions => 'Diğer işlemler';

  @override
  String get prMenuOpenIn => 'Şununla aç';

  @override
  String get prMenuCopyPrompt => 'Prompt olarak';

  @override
  String get prMenuCopyNumber => 'Pull request numarası';

  @override
  String get prMenuCopyAppLink => 'Uygulama bağlantısı';

  @override
  String get prMenuCopyTitleLink => 'Başlığı Markdown bağlantısı olarak';

  @override
  String get prMenuCopyBranch => 'Dal adı';

  @override
  String get prMenuCopyCheckout => 'Checkout komutu';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge URL\'si';
  }

  @override
  String get prMenuRemindMe => 'Bana hatırlat';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Deneyin: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Bir saat sonra';

  @override
  String get prReminderInThreeHours => '3 saat sonra';

  @override
  String get prReminderTomorrow => 'Yarın';

  @override
  String get prReminderNextWeek => 'Gelecek hafta';

  @override
  String get prReminderNextMonth => 'Bir ay sonra';

  @override
  String prReminderAt(String time) {
    return '$time hatırlat';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return '$clock veya $days gibi bir saat yazın';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 gün';

  @override
  String get prReminderExampleWeeks => '5 hafta sonra';

  @override
  String get prReminderInputRelativeMarkers => 'sonra|içinde|icinde';

  @override
  String get prReminderInputMinutes => 'dk|dak|dakika|dakikalar';

  @override
  String get prReminderInputHours => 'sa|saat|saatler';

  @override
  String get prReminderInputDays => 'gün|gun|günler|gunler';

  @override
  String get prReminderInputWeeks => 'hf|hafta|haftalar';

  @override
  String get prReminderInputMonths => 'ay|aylar';

  @override
  String get prReminderInputOne => 'bir';

  @override
  String get prReminderInputToday => 'bugün|bugun';

  @override
  String get prReminderInputTomorrow => 'yarın|yarin';

  @override
  String get prReminderInputNextWeek =>
      'gelecek hafta|önümüzdeki hafta|onumuzdeki hafta|haftaya';

  @override
  String get prReminderInputWeekdayLeadIns =>
      'gelecek|sonraki|önümüzdeki|onumuzdeki|bu';

  @override
  String get prReminderInputAt => 'saat|saatte';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon =>
      'öğlen|oglen|öğle|ogle|gün ortası|gun ortasi';

  @override
  String get prReminderInputMidnight => 'gece yarısı|gece yarisi';

  @override
  String get prReminderInputMorning => 'sabah|sabahleyin|sabahları|sabahlari';

  @override
  String get prReminderInputAfternoon => 'öğleden sonra|ogleden sonra';

  @override
  String get prReminderInputEvening =>
      'akşam|aksam|akşamleyin|aksamleyin|bu akşam|bu aksam|bu gece';

  @override
  String prReminderSetFor(String time) {
    return 'Hatırlatıcı $time için ayarlandı';
  }

  @override
  String get prReminderCancel => 'Hatırlatıcıyı iptal et';

  @override
  String get prReminderCancelled => 'Hatırlatıcı iptal edildi';

  @override
  String prReminderFailed(String error) {
    return 'Hatırlatıcı kaydedilemedi: $error';
  }

  @override
  String get prTitle => 'PR başlığı';

  @override
  String get reviewCommentHint =>
      'Onayla’ya tıklamanız yeterli; hevesiniz varsa bir yorum veya tepki de ekleyin…';

  @override
  String get nothingToPreview => 'Önizlenecek bir şey yok';

  @override
  String get previousMatch => 'Önceki eşleşme (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Öncelikli incelemeler ve depo özeti.';

  @override
  String get prsCreated => 'Oluşturulan PR\'ler';

  @override
  String get prsMerged => 'Birleştirilen PR\'ler';

  @override
  String get publishToGithub => 'GitHub\'a yayınla';

  @override
  String get published => 'Yayınlandı';

  @override
  String get pullRequestApproved => 'Pull request onaylandı';

  @override
  String get pullRequests => 'Pull request\'ler';

  @override
  String get questionLabel => 'Soru';

  @override
  String get queued => 'Kuyrukta';

  @override
  String get react => 'React';

  @override
  String get readerPreferences => 'Okuyucu tercihleri';

  @override
  String get reasoningEffort => 'Akıl yürütme eforu';

  @override
  String get recommendLabel => 'Öner';

  @override
  String recordingFromDevice(String device) {
    return '$device cihazından kaydediliyor.';
  }

  @override
  String get redownload => 'Yeniden indir';

  @override
  String get redownloadEmbeddingModel => 'Gömme modeli yeniden indirilsin mi?';

  @override
  String get redownloadVoiceModel => 'Ses modeli yeniden indirilsin mi?';

  @override
  String get refinePlan => 'Planı iyileştir';

  @override
  String get refresh => 'Yenile';

  @override
  String get refreshAll => 'Tümünü yenile';

  @override
  String get refreshAllFeeds => 'Tüm akışları yenile';

  @override
  String get reject => 'Reddet';

  @override
  String get rejected => 'Reddedildi';

  @override
  String get reload => 'Yeniden yükle';

  @override
  String get remove => 'Kaldır';

  @override
  String get removeBookmark => 'Yer imini kaldır';

  @override
  String get removeEmbeddingModel => 'Gömme modeli kaldırılsın mı?';

  @override
  String get removeLogo => 'Logoyu kaldır';

  @override
  String get removeRepoFromWorkspace =>
      'Depo çalışma alanından kaldırılsın mı?';

  @override
  String get removeVoiceModel => 'Ses modeli kaldırılsın mı?';

  @override
  String get removed => 'Kaldırıldı';

  @override
  String get renamed => 'Yeniden adlandırıldı';

  @override
  String get reopen => 'Yeniden aç';

  @override
  String get resolve => 'Çöz';

  @override
  String get replyEllipsis => 'Yanıtla…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name bu çalışma alanından kaldırılacak. Diskteki yerel dosyalara dokunulmaz.';
  }

  @override
  String get repoNoAccessBadge => 'Erişim yok';

  @override
  String reposCount(int count) {
    return 'Depolar ($count)';
  }

  @override
  String get reposDescription =>
      'Bu çalışma alanının hedeflediği yerel kopyalar.';

  @override
  String get repositories => 'Depolar';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count depo',
      one: '1 depo',
    );
    return '$_temp0 eklenemedi: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count depo eklendi',
      one: 'Depo eklendi',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Depo ayarları';

  @override
  String get repositoryName => 'Depo adı';

  @override
  String get requestChanges => 'Değişiklik iste';

  @override
  String get requested => 'İstendi';

  @override
  String get requestedChanges => 'İstenen değişiklikler';

  @override
  String get requirements => 'Gereksinimler';

  @override
  String get reset => 'Sıfırla';

  @override
  String get resolved => 'Çözüldü';

  @override
  String get enclosedTerminalTitle => 'Kapsüllenmiş terminal';

  @override
  String get enclosedTerminalStart => 'Shell\'i aç';

  @override
  String get enclosedTerminalStartHint =>
      'Bu shell, bu konuşmanın tek kullanımlık sanal makinesinde çalışır. Uygulama başladığında değil, siz açtığınızda başlar.';

  @override
  String get terminalStreamReconnecting =>
      'akış kesildi — yeniden bağlanılıyor…';

  @override
  String get terminalStreamError => 'akış hatası:';

  @override
  String get terminalShellExited => 'shell sonlandı';

  @override
  String get restartShell => 'Shell\'i yeniden başlat';

  @override
  String get retry => 'Yeniden dene';

  @override
  String get review => 'İncele';

  @override
  String get reviewedByMe => 'Benim incelediklerim';

  @override
  String get reviewers => 'İnceleyenler';

  @override
  String get roleLabel => 'Rol';

  @override
  String get ruleHint => 'Politika kuralı (markdown desteklenir)';

  @override
  String get ruleLabel => 'Kural';

  @override
  String get running => 'Çalışıyor';

  @override
  String get runningLabel => 'çalışıyor';

  @override
  String get runs => 'Çalıştırmalar';

  @override
  String get sandboxBackendNativeLabel => 'Yerel sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'Kapalı VM';

  @override
  String get sandboxBackendNoneLabel => 'İzolasyon yok';

  @override
  String get sandboxLinuxInstall =>
      'Linux/WSL2 üzerinde yerel sandbox bubblewrap kullanır. Kurulum:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'macOS\'ta yerel sandbox yerleşiktir — Apple Seatbelt (`sandbox-exec`) kullanır. Kurulum gerekmez.';

  @override
  String get sandboxUnsupported =>
      'Yerel sandbox bu platformda henüz desteklenmiyor. \"İzolasyon yok\" seçeneğine düşülür.';

  @override
  String get sandboxingDisabledDescription =>
      'Ajanlar tam ortamla doğrudan ana makinede çalışır — önerilmez.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Tüm ajan çağrıları $backend üzerinden yönlendirilir.';
  }

  @override
  String get save => 'Kaydet';

  @override
  String get saveChanges => 'Değişiklikleri kaydet';

  @override
  String get adapterArguments => 'Ek argümanlar';

  @override
  String get adapterArgumentsHint => 'Ek CLI bayrakları (ör. --yolo)';

  @override
  String get addVariable => 'Değişken ekle';

  @override
  String get environmentVariables => 'Ortam değişkenleri';

  @override
  String get environmentVariablesDescription =>
      'Bu bağdaştırıcıya iletilen özel ortam değişkenleri (ör. API anahtarları). Anahtar zincirinde saklanır.';

  @override
  String get variableKey => 'Anahtar';

  @override
  String get variableValue => 'Değer';

  @override
  String get savingEllipsis => 'Kaydediliyor…';

  @override
  String get scopeDiffToCommits =>
      'Diff\'i commit\'lere sınırla — aralık için Shift-tıkla';

  @override
  String get noPrsMatchSearch => 'Eşleşen pull request yok';

  @override
  String get searchFactsHint => 'Bilgi ara...';

  @override
  String get searchFonts => 'Yazı tipi ara…';

  @override
  String get searchGifs => 'GIF ara';

  @override
  String get searchGifsHint => 'KLIPY’de ara';

  @override
  String get searchInDiffHint => 'Diff içinde ara…';

  @override
  String get searchPlaceholder => 'Ara…';

  @override
  String get searching => 'Aranıyor…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saniye önce',
      one: '1 saniye önce',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Bir konuşma seç';

  @override
  String get selectLabel => 'Seç';

  @override
  String get semanticSearch => 'Anlamsal arama';

  @override
  String get send => 'Gönder';

  @override
  String get sendFirstMessage => 'İlk mesajı gönder';

  @override
  String get sendMessage => 'Mesaj gönder';

  @override
  String setGithubLinkDescription(String name) {
    return '$name için GitHub sahibi ve depo adını ayarlayın. Markdown içeriğindeki #123 gibi PR ve issue referanslarını çözümlemek için kullanılır.';
  }

  @override
  String get setLabel => 'Ayarla';

  @override
  String get settingsLabel => 'Ayarlar';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageDescription => 'Uygulama dilini seçin.';

  @override
  String get showNativeNotifications =>
      'Olaylar için sistem bildirimlerini göster.';

  @override
  String get signedIn => 'Oturum açıldı.';

  @override
  String signedInAs(String username) {
    return '$username olarak oturum açıldı.';
  }

  @override
  String get skillNameRequired => 'Beceri adı gerekli.';

  @override
  String skillSaved(String name) {
    return '\"$name\" becerisi kaydedildi.';
  }

  @override
  String get skillsSourcesTab => 'Kaynaklar';

  @override
  String get skillsGroupWorkspace => 'Çalışma alanı';

  @override
  String get skillsGroupRepositories => 'Depolar';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Bu beceri $repo içinde gelir, bu yüzden değişiklikleri orada yapılır. Bu çalışma alanındaki her çalıştırma onu kullanabilir.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Beceriler eklediğiniz GitHub depolarından yüklenir. Depo meta verileri güvenilmezdir — asıl güvenlik sinyali antivirüs taramasıdır.';

  @override
  String get skillSourcesEmpty => 'Beceri deposu yok';

  @override
  String get skillSourcesEmptyHint =>
      'Becerilerini incelemek için bir GitHub deposu ekleyin.';

  @override
  String get skillSourceAdd => 'Depo ekle';

  @override
  String get skillSourceAddTitle => 'Beceri deposu ekle';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Bir GitHub depo URL\'si girin (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return '$repo deposu eklendi.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return '$repo deposu zaten ekli.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return '$repo deposu kaldırıldı.';
  }

  @override
  String get skillSourceRemove => 'Kaldır';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return '$repo kaldırılsın mı?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Yüklü beceriler yüklü kalır. Yalnızca depo kataloğu kaldırılır.';

  @override
  String get skillSourceNoSkills =>
      'Bu depoda beceri bulunamadı (beceri, SKILL.md içeren bir dizindir).';

  @override
  String get skillSourceRefresh => 'Yenile';

  @override
  String get skillSourceInstalledBadge => 'Yüklü';

  @override
  String get skillSourceUpdateBadge => 'Güncelleme var';

  @override
  String get skillSourceSlugTaken => 'Ad kullanımda';

  @override
  String skillSourceFilesCount(num count) {
    return '$count dosya';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Bu becerinin README\'si yok.';

  @override
  String get skillSourceNoMatches => 'Filtrenize uyan beceri yok.';

  @override
  String get skillUpdateAction => 'Güncelle';

  @override
  String get skillUninstallAction => 'Yüklemeyi kaldır';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return '\"$slug\" yüklemesi kaldırılsın mı?';
  }

  @override
  String skillUninstalled(String slug) {
    return '\"$slug\" becerisinin yüklemesi kaldırıldı.';
  }

  @override
  String get skillFindingLine => 'satır';

  @override
  String get skillInstallAnywayOverride => 'Riski anlıyorum — yine de yükle';

  @override
  String skillInstalled(String slug) {
    return '\"$slug\" becerisi yüklendi.';
  }

  @override
  String get skillPreviewCapabilities => 'Yetenekler';

  @override
  String get skillPreviewFindings => 'Bulgular';

  @override
  String get skillPreviewGuardedActions => 'Korumalı eylemler';

  @override
  String get skillPreviewLlmReviewed => 'LLM incelemesi';

  @override
  String get skillPreviewNoCapabilities => 'Beyan edilen yetenek yok.';

  @override
  String get skillPreviewNoFindings => 'Bulgu yok.';

  @override
  String get skillPreviewScanning => 'Beceri taranıyor…';

  @override
  String get skillPreviewVerdictLabel => 'Tarama kararı';

  @override
  String get skillPreviewVerdictPass => 'Geçti';

  @override
  String get skillPreviewVerdictQuarantine => 'Karantinada';

  @override
  String get skillPreviewVerdictWarn => 'Uyarı';

  @override
  String get skillQuarantineWarning =>
      'Bu beceri tarayıcı tarafından karantinaya alındı. Yüklemek makinenizde kod çalıştırır. Yalnızca kaynağa güveniyorsanız ve bulguları incelediyseniz devam edin.';

  @override
  String get skillNotScanned => 'Taranmadı';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manuel';

  @override
  String get skillOriginRuntimeLocal => 'Yerel runtime';

  @override
  String get skillRulesStale => 'Tarama güncel değil';

  @override
  String get skillSaveAnywayOverride => 'Riski anlıyorum — yine de kaydet';

  @override
  String get skillSaveBlockedBody =>
      'İçerik, herhangi bir şey yazılmadan önce engellendi.';

  @override
  String get skillSaveBlockedTitle =>
      'Kayıt tarama kapısı tarafından engellendi';

  @override
  String get skillScanAction => 'Tara';

  @override
  String get skillScanAll => 'Tümünü tara';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass geçti · $warn uyarı · $quarantine karantinada';
  }

  @override
  String get skillStateDrifted => 'Kurulumdan sonra değiştirildi';

  @override
  String get skillStateUnmanaged => 'Yönetilmiyor';

  @override
  String get skillSeverityBlocked => 'Engellendi';

  @override
  String get skillSeverityWarn => 'Uyarı';

  @override
  String get skillsInstalledTab => 'Yüklü';

  @override
  String get skills => 'Beceriler';

  @override
  String get skipAcceptRisk => 'Atla — riski kabul ediyorum';

  @override
  String get skipForNow => 'Şimdilik atla';

  @override
  String get skipSandboxing => 'Sandboxing\'i atla';

  @override
  String get skipSandboxingDialogContent =>
      'Sandboxing\'i atlamak istediğinizden emin misiniz? Bu, ajanların kodu sisteminizde yalıtım olmadan çalıştırmasına izin verir.';

  @override
  String get somethingWentWrong => 'Bir şeyler ters gitti';

  @override
  String sourceCount(int count) {
    return '$count kaynak';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count kaynak';
  }

  @override
  String get splitDiff => 'Bölünmüş (yan yana) diff';

  @override
  String get startLabel => 'Başlat';

  @override
  String get startOnAppLaunch => 'Uygulama açılışında başlat';

  @override
  String get statusLabel => 'Durum';

  @override
  String get onboardingStepConnect => 'Bağlan';

  @override
  String get onboardingStepWorkspace => 'Çalışma alanı';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Ses';

  @override
  String get stop => 'Durdur';

  @override
  String get stopped => 'Durduruldu';

  @override
  String get success => 'Başarılı';

  @override
  String get successLabel => 'Başarılı';

  @override
  String get suggestion => 'Öneri';

  @override
  String get suggestLabel => 'Öner';

  @override
  String get superseded => 'Geçersiz kılındı';

  @override
  String get systemDefault => 'Sistem varsayılanı';

  @override
  String get systemFonts => 'Sistem yazı tipleri';

  @override
  String get systemPrompt => 'Sistem promptu';

  @override
  String get talkToControlCenter => 'Control Center ile konuş.';

  @override
  String get taskMentionSection => 'Görev';

  @override
  String get testLabel => 'Test';

  @override
  String get theme => 'Tema';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get thisCannotBeUndone => 'Bu işlem geri alınamaz.';

  @override
  String get ticketLabel => 'Bilet';

  @override
  String get titleLabel => 'Başlık';

  @override
  String get todayLabel => 'Bugün';

  @override
  String get topic => 'Konu';

  @override
  String get topicHint => 'örn. Tech Stack, Design System';

  @override
  String get totalRuns => 'Toplam çalıştırma';

  @override
  String trackingParamsCount(int count) {
    return '$count izleme parametresi';
  }

  @override
  String get typeCommandOrSearch => 'Komut yazın veya arayın…';

  @override
  String get typography => 'Tipografi';

  @override
  String get unavailable => 'Kullanılamıyor';

  @override
  String get unifiedDiff => 'Birleşik diff';

  @override
  String get unknownAuthor => 'Bilinmiyor';

  @override
  String get updateLabel => 'Güncelle';

  @override
  String get updateToken => 'Token\'ı güncelle';

  @override
  String updatedDaysAgo(int count) {
    return '${count}g önce güncellendi';
  }

  @override
  String updatedHoursAgo(int count) {
    return '${count}sa önce güncellendi';
  }

  @override
  String get updatedJustNow => 'Az önce güncellendi';

  @override
  String updatedMinutesAgo(int count) {
    return '${count}dk önce güncellendi';
  }

  @override
  String get useSandbox => 'Sandbox kullan';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Varsayılan uygulama User-Agent\'ını kullanmak için boş bırakın. Bazı siteler tarayıcı olmayan User-Agent\'ları engeller.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Sistem varsayılan mikrofonu kullanılıyor.';

  @override
  String get viewLabel => 'Görünüm';

  @override
  String get viewLogs => 'Günlükleri görüntüle';

  @override
  String voiceInstallFailed(String error) {
    return 'Kurulum başarısız: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Kurulu değil. Bir kez ~200 MB indirilir; tamamen cihazda çalışır.';

  @override
  String get voiceModelNotInstalledLabel => 'Ses modeli kurulu değil.';

  @override
  String get voiceRedownloadBody =>
      'Mevcut model dosyaları silinecek ve ~200 MB arşiv yeniden indirilecek. İndirme tamamlanana kadar ses transkripsiyonu kullanılamaz.';

  @override
  String get voiceRemoveBody =>
      'Yeniden kurana kadar ses transkripsiyonu kapatılır. İstediğiniz zaman yeniden kurabilirsiniz.';

  @override
  String get voiceTranscription => 'Ses transkripsiyonu';

  @override
  String get weakIsolationDescription =>
      'Zayıf yalıtım — yalnızca namespace sınırı, çekirdek sınırı yok.';

  @override
  String get whenOffServerStaysStopped =>
      'Kapalıyken sunucu siz başlatana kadar durur.';

  @override
  String get speechModel => 'Konuşma modeli';

  @override
  String get speechModelHint =>
      'Toplantı transkripsiyonu ve yazı alanı mikrofonu için kullanılır.';

  @override
  String get voiceModelInstalled =>
      'Kurulu. Toplantı transkripsiyonunu ve yazı alanı mikrofon düğmesini çalıştırır.';

  @override
  String get meetingMicSilentWarning =>
      'Mikrofonunuz sessizde olabilir — diğerleri konuşuyor ama mikrofona ses gelmiyor.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Kayıt ve transkripsiyon bu makinede kalır. Özeti bir ajan yazar; bulut modeli kullanırsa transkriptiniz ve notlarınız o sağlayıcıya gönderilir.';

  @override
  String get meetingTemplates => 'Toplantı notu şablonları';

  @override
  String get meetingTemplatesHint =>
      'Belirli bir toplantı türü için yapay zeka özetini şekillendirin. Etkin şablon, yeni ve yeniden çalıştırılan özetlere uygulanır.';

  @override
  String get meetingTemplateActive => 'Etkin şablon';

  @override
  String get meetingTemplateAdd => 'Şablon ekle';

  @override
  String get meetingTemplateNewTitle => 'Yeni şablon';

  @override
  String get meetingTemplateEditTitle => 'Şablonu düzenle';

  @override
  String get meetingTemplateNameLabel => 'Ad';

  @override
  String get meetingTemplateNameHint => 'ör. Sprint review';

  @override
  String get meetingTemplateInstructionsLabel => 'Talimatlar';

  @override
  String get meetingTemplateInstructionsHint =>
      'Yapay zeka bu notları nasıl yapılandırmalı ve neyi öne çıkarmalı?';

  @override
  String get agentAssistant => 'Asistan';

  @override
  String get workingMemory => 'Çalışma belleği';

  @override
  String get workspaceName => 'Çalışma alanı adı';

  @override
  String get workspaceScopedSkills =>
      'Ajanlara eklenen, çalışma alanı kapsamlı skill dosyaları.';

  @override
  String get workspaces => 'Çalışma alanları';

  @override
  String get conversationWorkingMemoryHint =>
      'Bu sohbetin çalıştırmalarının tur aralarında tuttuğu notlar, gözlemler ve planlar…';

  @override
  String get writeSkillContent => 'Skill içeriğini buraya yazın (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl önce',
      one: '1 yıl önce',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Dün';

  @override
  String get focusModeStart => 'Odak oturumunu başlat';

  @override
  String get focusModeConfigTitle => 'Odak oturumunu başlat';

  @override
  String get focusModeGoalLabel => 'Hedef';

  @override
  String get focusModeGoalHint => 'Ne üzerinde çalışıyorsunuz?';

  @override
  String get focusModeDurationLabel => 'Süre';

  @override
  String get focusModeBlockNotifications => 'Bildirimleri engelle';

  @override
  String get focusModeStartButton => 'Başlat';

  @override
  String get focusModeFloat => 'Çubuğa küçült';

  @override
  String get dismiss => 'Kapat';

  @override
  String get acceptAndResolve => 'Kabul et ve çöz';

  @override
  String reviewFatigueWarning(int minutes) {
    return '${minutes}dk\'dır inceleme yapıyorsunuz — araştırmalar, 60 dakikayı geçince inceleme kalitesinin düşebileceğini gösteriyor. Bir mola düşünün.';
  }

  @override
  String get notificationSound => 'Bildirim sesi';

  @override
  String get notificationSoundDescription =>
      'Bildirim gösterildiğinde çalınan ses.';

  @override
  String get notificationSoundNone => 'Yok';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Yumuşak ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Zil';

  @override
  String get notificationSoundDeskBell => 'Resepsiyon zili';

  @override
  String get notificationSoundMessageLanded => 'Mesaj geldi';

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
  String get notificationSoundTest => 'Test';

  @override
  String get notificationVolume => 'Ses düzeyi';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Bu çalışma alanında @$login tarafından PR yok';
  }

  @override
  String get usersLabel => 'Kullanıcılar';

  @override
  String get mergePullRequest => 'Pull request\'i birleştir';

  @override
  String get forceMergePullRequest => 'Pull request\'i zorla birleştir';

  @override
  String get bypassAndMerge => 'Atla ve birleştir';

  @override
  String get resolveConflicts => 'Çakışmaları çöz';

  @override
  String get reviewAgain => 'Yeniden incele';

  @override
  String get prRailActionsLabel => 'Pull request işlemleri';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit tek commit\'te birleştirilecek',
      one: '1 commit tek commit\'te birleştirilecek',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return '$head dalı $base dalına birleştirilir';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$total dosyadan $viewed tanesi görüntülendi';
  }

  @override
  String get closePullRequest => 'Pull request\'i kapat';

  @override
  String get closePullRequestConfirm =>
      'Bu pull request\'i kapatmak istediğinizden emin misiniz?';

  @override
  String get stackedPullRequests => 'Yığınlanmış pull request\'ler';

  @override
  String partOfStack(int position, int total) {
    return 'Bir yığının parçası ($position / $total)';
  }

  @override
  String get createStack => 'Yığın oluştur';

  @override
  String get createStackDialogTitle => 'Pull request yığını oluştur';

  @override
  String createStackDialogBody(int count) {
    return 'Bu $count pull request alttan üste yığınlanacak:';
  }

  @override
  String get createStackInvalidSelection =>
      'Yığın oluşturmak için aynı depodan en az iki pull request seçin';

  @override
  String get createStackNotAChain =>
      'Seçilen pull request\'ler bir zincir oluşturmuyor: her pull request\'in temel dalı bir öncekinin head dalı olmalı';

  @override
  String get createStackAlreadyStacked =>
      'Seçilen pull request\'lerden biri veya daha fazlası zaten bir yığında';

  @override
  String get stackCreated => 'Yığın oluşturuldu';

  @override
  String get stackCreationFailed => 'Yığın oluşturulamadı';

  @override
  String get squashAndMerge => 'Sıkıştır ve birleştir';

  @override
  String get createMergeCommit => 'Birleştirme commit\'i oluştur';

  @override
  String get rebaseAndMerge => 'Yeniden temelle ve birleştir';

  @override
  String get mergeMethod => 'Birleştirme yöntemi';

  @override
  String get commitTitle => 'Commit başlığı';

  @override
  String get commitDescription => 'Commit açıklaması';

  @override
  String get pullRequestMerged => 'Pull request birleştirildi';

  @override
  String get pullRequestClosed => 'Pull request kapatıldı';

  @override
  String failedToMergePr(String error) {
    return 'Birleştirilemedi: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Kapatılamadı: $error';
  }

  @override
  String get markReadyForReview => 'İncelemeye hazır';

  @override
  String get markReadyForReviewConfirm =>
      'Bu pull request taslaktan çıkacak. İnceleyenler bilgilendirilir, zorunlu kontroller birleştirmeyi kısıtlamaya başlar ve hazır pull request\'leri izleyen otomasyonlar çalışır.';

  @override
  String get convertToDraft => 'Taslağa dönüştür';

  @override
  String get convertToDraftConfirm =>
      'Bu pull request yeniden taslak olacak. Bekleyen inceleme istekleri iptal edilir ve tekrar hazır olarak işaretleyene kadar birleştirilemez.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request incelemeye hazır olarak işaretlendi';

  @override
  String get pullRequestConvertedToDraft => 'Pull request taslağa dönüştürüldü';

  @override
  String failedToMarkPrReady(String error) {
    return 'İncelemeye hazır olarak işaretlenemedi: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Taslağa dönüştürülemedi: $error';
  }

  @override
  String get checksFailing => 'Kontroller başarısız';

  @override
  String get reviewsPending => 'Bazı incelemeler bekliyor';

  @override
  String get mergeConflictsWithBase =>
      'Bu dalın çözülmesi gereken çakışmaları var';

  @override
  String get branchOutOfDateWithBase => 'Bu dal temel dalın gerisinde';

  @override
  String get mergeBlockedByBranchProtection =>
      'Dal koruması bu birleştirmeyi engelliyor';

  @override
  String get confirm => 'Onayla';

  @override
  String get trustedSitesSectionTitle => 'Güvenilir siteler';

  @override
  String get trustedSitesEmpty =>
      'Güvenilir site yok. Engellemeyi kapatmak için bir etki alanı ekleyin.';

  @override
  String get addTrustedSite => 'Güvenilir site ekle';

  @override
  String get removeTrustedSite => 'Kaldır';

  @override
  String get disableBlockingForThisSite => 'Bu sitede engellemeyi kapat';

  @override
  String get enableBlockingForThisSite => 'Bu sitede engellemeyi aç';

  @override
  String get enterDomainHint => 'ör. example.com';

  @override
  String get invalidDomain => 'Geçerli bir alan adı girin (ör. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Sayfa yükleme zaman aşımına uğradı. Yeniden yükleyin veya tarayıcıda açın.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Bildirimsel çok adımlı ajan iş akışları';

  @override
  String get pipelinesRunPipeline => 'Pipeline çalıştır';

  @override
  String get pipelineRunLauncherTitle => 'Pipeline çalıştır';

  @override
  String get pipelineRunSubtitle =>
      'Bir pipeline seçin ve çalıştırmak için girdilerini doldurun.';

  @override
  String get pipelineRunNoInputsBadge => 'Girdi yok';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count girdi',
      one: '1 girdi',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Bu pipeline girdi almaz.';

  @override
  String get pipelineRunSubmit => 'Pipeline çalıştır';

  @override
  String get pipelineRunCouldNotStart => 'Çalıştırma başlatılamadı.';

  @override
  String pipelineRunStarted(String name) {
    return '$name başlatıldı';
  }

  @override
  String get pipelineRunEmptyTitle => 'Çalıştırılmaya hazır pipeline yok';

  @override
  String get pipelineRunEmptyHint =>
      'Buradan başlatmak için bir pipeline’ı etkinleştirin ve düzenleyicisinde manuel çalıştırmayı açın.';

  @override
  String get pipelineRunManagePipelines => 'Pipeline’ları yönet';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Eşzamanlılık';

  @override
  String get pipelineRunSettingsMaxParallel => 'Maks. paralel çalıştırma';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Sınırsız için boş bırakın. Fazla çalıştırmalar kuyrukta bekler ve yer açıldıkça başlar.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Sınırsız';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      '1 veya daha büyük bir tam sayı girin ya da sınırsız için boş bırakın.';

  @override
  String get pipelineRunSettingsCostCap => 'Çalıştırma başına maliyet sınırı';

  @override
  String get pipelineRunSettingsCostCapHint => 'Sınır yok';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'Dolar cinsinden. Bu sınıra ulaşan bir çalıştırma, biri sınırını yükseltene kadar tutulur. Sınır olmasın diye boş bırakın.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Sıfırdan büyük, en fazla $ceiling bir tutar girin ya da boş bırakın.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Girdiler';

  @override
  String get pipelineRunSettingsAddInput => 'Girdi ekle';

  @override
  String get pipelineRunSettingsNoInputs => 'Henüz girdi yok.';

  @override
  String get pipelineInputEditTitle => 'Girdi alanı';

  @override
  String get pipelineInputKeyLabel => 'Anahtar';

  @override
  String get pipelineInputKeyHelp =>
      'Değerin saklandığı durum anahtarı (ör. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Etiket';

  @override
  String get pipelineInputTypeLabel => 'Tür';

  @override
  String get pipelineInputOptionsLabel => 'Seçenekler (virgülle ayrılmış)';

  @override
  String get pipelineInputDefaultLabel => 'Varsayılan değer';

  @override
  String get pipelineInputPlaceholderLabel => 'Yer tutucu';

  @override
  String get pipelineInputHelpLabel => 'Yardım metni';

  @override
  String get pipelineInputRequiredLabel => 'Zorunlu';

  @override
  String get pipelineInputTypeText => 'Metin';

  @override
  String get pipelineInputTypeMultiline => 'Çok satırlı metin';

  @override
  String get pipelineInputTypeNumber => 'Sayı';

  @override
  String get pipelineInputTypeBoolean => 'Geçiş';

  @override
  String get pipelineInputTypeSelect => 'Seçim';

  @override
  String get pipelineRunsEmpty => 'Henüz pipeline çalıştırması yok';

  @override
  String get pipelineRunsEmptyHint =>
      'Bir tane başlatmak için ‘Pipeline çalıştır’a tıklayın.';

  @override
  String get pipelinesNoSteps => 'Henüz kaydedilmiş adım yok';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Pipeline’larını görmek için bir çalışma alanı seçin';

  @override
  String pipelinesLoadError(String error) {
    return 'Pipelines yüklenemedi: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Pipeline başlatılamadı: $error';
  }

  @override
  String get pipelineStatusPending => 'Beklemede';

  @override
  String get pipelineStatusQueued => 'Kuyrukta';

  @override
  String get pipelineStatusRunning => 'Çalışıyor';

  @override
  String get pipelineStatusSuspended => 'Askıda';

  @override
  String get pipelineStatusCompleted => 'Tamamlandı';

  @override
  String get pipelineStatusFailed => 'Başarısız';

  @override
  String get pipelineStatusCancelled => 'İptal edildi';

  @override
  String get pipelineStatusSkipped => 'Atlandı';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed/$total adım';
  }

  @override
  String get pipelineStepStarted => 'Başladı';

  @override
  String get pipelineStepFinished => 'Bitti';

  @override
  String get pipelineStepDurationLabel => 'Süre';

  @override
  String get pipelineStepError => 'Hata';

  @override
  String get pipelineStepInput => 'Girdi';

  @override
  String get pipelineStepOutput => 'Çıktı';

  @override
  String get pipelineStepNotExecuted => 'Henüz çalıştırılmadı';

  @override
  String pipelineRunFailedAtStep(String step) {
    return '$step adımında başarısız';
  }

  @override
  String get pipelineRunTriggerManual => 'Manuel';

  @override
  String get pipelineStepSkippedReason => 'Atlandı';

  @override
  String get pipelineStepPriorAttempts => 'Önceki denemeler';

  @override
  String get pipelineStepAttemptLabel => 'Deneme';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Deneme $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Kesintiye uğradı';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Süre';

  @override
  String get pipelineRunQueueNext => 'Sıradaki';

  @override
  String pipelineRunQueuePosition(int position) {
    return 'Kuyrukta $position';
  }

  @override
  String get pipelineRunColumnStarted => 'Başlangıç';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Yeniden çalıştırma $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Deneme $number';
  }

  @override
  String get pipelineRunAttempts => 'Denemeler';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Deneme $number / $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'En son deneme';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'ilk başlatma $time';
  }

  @override
  String get pipelineRunFilterAll => 'Tümü';

  @override
  String get pipelineRunFilterEmpty => 'Bu filtreyle eşleşen çalıştırma yok';

  @override
  String get relativeJustNow => 'az önce';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk önce',
      one: '1 dk önce',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat önce',
      one: '1 saat önce',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
      one: '1 gün önce',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Ajan çalıştırmalarını, denetimleri ve onayları zincirleyen pipeline\'lar için sürükle-bırak düzenleyici.';

  @override
  String get pipelinesNew => 'Yeni pipeline';

  @override
  String get pipelinesEmpty =>
      'Henüz pipeline yok. Başlamak için bir tane oluşturun.';

  @override
  String get pipelineBuiltInBadge => 'Yerleşik';

  @override
  String get pipelineDuplicate => 'Çoğalt';

  @override
  String pipelineCopyName(String name) {
    return '$name (kopya)';
  }

  @override
  String get pipelineMoreActions => 'Diğer işlemler';

  @override
  String get pipelineReadOnlyNotice =>
      'Yerleşik pipeline\'lar salt okunurdur. Değişiklik yapmak için bunu çoğaltın.';

  @override
  String get pipelineAlwaysOn =>
      'Her zaman açık. Diğer özellikler bu pipeline\'a bağlıdır.';

  @override
  String get pipelineTriggerLabel => 'Tetikleyici';

  @override
  String get pipelineDeleteConfirmTitle => 'Pipeline silinsin mi?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return '$name pipeline silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Kenar çubuğundaki düğüm türlerini tuvale sürükleyin, ardından birbirine bağlayın.';

  @override
  String get unsavedChanges => 'Kaydedilmemiş değişiklikler';

  @override
  String get nodeLibraryTitle => 'Düğüm kitaplığı';

  @override
  String get nodeLibraryHint =>
      'Düğüm eklemek için herhangi bir öğeyi tuvale sürükleyin.';

  @override
  String get editorEmptyCanvas =>
      'Başlamak için kitaplıktan bir düğüm sürükleyin.';

  @override
  String get pipelineWhenThisHappens => 'Bu olduğunda';

  @override
  String get pipelineDoThis => 'Bunu yap';

  @override
  String get pipelineTidyUp => 'Yerleşimi düzenle';

  @override
  String get pipelineEditorHint =>
      'Adımları sürükleyerek yerleştirin · tutamacı sürükleyerek bağlayın';

  @override
  String get pipelineRemoveConnection => 'Bağlantıyı kaldır';

  @override
  String get pipelineDragToConnect => 'Bağlamak için sürükleyin';

  @override
  String get pipelineNewDefaultName => 'Yeni pipeline';

  @override
  String get nodeCategoryTriggers => 'Tetikleyiciler';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Tetikleyici ekle';

  @override
  String get nodeConfigTitle => 'Düğüm yapılandırması';

  @override
  String get nodeConfigLabel => 'Etiket';

  @override
  String get nodeSectionSubPipeline => 'Alt pipeline';

  @override
  String get nodeConfigCallPipeline => 'Çalıştırılacak pipeline';

  @override
  String get nodeConfigCallPipelineHint => 'Bir pipeline seçin…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Bu adımın çalıştırılacak bir pipeline\'a ihtiyacı var.';

  @override
  String get nodeConfigCallNoPipeline => 'Pipeline seçilmedi';

  @override
  String get nodeConfigCallInputsHelp =>
      'Çağrılan pipeline\'ın başlangıç değerleri. Bir değer yazın ya da bu çalıştırmadan bir değer geçirmek için çift süslü parantezli bir yer tutucu yazın. Tek başına bir yer tutucu değeri olduğu gibi geçirir, bu yüzden liste liste olarak kalır. Bunlar aynı addaki girdi anahtarlarına göre önceliklidir.';

  @override
  String get nodeConfigCallInputName => 'Girdi adı';

  @override
  String get nodeConfigCallInputValue => 'Değer';

  @override
  String get pipelineNodeSectionPrompt => 'İstem';

  @override
  String get pipelineAgentsSection => 'Ajanlar';

  @override
  String get pipelineAgentsNoneLinked =>
      'Hiçbir Ajan düğümü bağlı değil. Bir tane bağlamak için bir Ajan düğümünün bağlantı noktasından bu düğümün alt kenarına sürükleyin.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Şununla çalışır: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'çalışma alanı varsayılan modeli';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Çalışma alanı varsayılan modeli';

  @override
  String get pipelineAgentModelUnsetLinked => 'Bağlı ajanların modeli';

  @override
  String get pipelineAgentSkillsAllShort => 'tüm beceriler';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beceri',
      one: '1 beceri',
      zero: 'beceri yok',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Burada tanımla';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Bağlı Ajan düğümlerinin üzerine uygulanır: istemi onların isteminden sonra gelir, modeli onunki geçerli olur ve becerileri onların becerilerine eklenir.';

  @override
  String get pipelineAgentsNotAnAgent =>
      'Bu pipeline\'ın bir Ajan düğümü değil';

  @override
  String get pipelineAgentsMoveUp => 'Yukarı taşı';

  @override
  String get pipelineAgentsMoveDown => 'Aşağı taşı';

  @override
  String get pipelineAgentsOpen => 'Düğümü göster';

  @override
  String get pipelineAgentsUnlink => 'Bağlantıyı kaldır';

  @override
  String get pipelineAgentNodeTitle => 'Ajan';

  @override
  String get pipelineAgentEyebrow => 'Ajan';

  @override
  String get pipelineAgentDragToLink =>
      'Bu ajanı bağlamak için bir düğüme sürükleyin';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Ajan düğümü $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Bağlı olduğu düğümler';

  @override
  String get pipelineAgentUsedByNone =>
      'Henüz bu ajanı çalıştıran bir düğüm yok.';

  @override
  String get pipelineAgentName => 'Ad';

  @override
  String get pipelineAgentNameHint => 'Gözden geçiren';

  @override
  String get pipelineAgentPrompt => 'Talimatlar';

  @override
  String get pipelineAgentPromptHelp =>
      'Ajanın kim olduğu ve nasıl çalıştığı. Onu çalıştıran her düğümün isteminden önce gelir.';

  @override
  String get pipelineAgentPromptHint =>
      'Pull request\'leri doğruluk ve güvenlik açısından incelersin.';

  @override
  String get pipelineAgentModel => 'Model';

  @override
  String get pipelineAgentSkills => 'Beceriler';

  @override
  String get pipelineAgentSkillsAll => 'Tüm becerileri sun';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Sonradan eklenen becerileri de içerir.';

  @override
  String get pipelineAgentSkillsSearch => 'Becerilerde ara';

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
      other: '$selectedString / $totalString seçili',
      one: '$selectedString / 1 seçili',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Tümünü seç';

  @override
  String get pipelineAgentSkillsSelectNone => 'Hiçbirini seçme';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Çalışma alanı';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Çalışma alanında yüklü beceri yok.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Artık kullanılamıyor';

  @override
  String get pipelineIssueAgentMissing =>
      'Bu düğüm bir ajan çalıştırıyor ama hiçbirini adlandırmıyor. Bir Ajan düğümü bağlayın ya da burada bir tane tanımlayın.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return '“$name” bağlı, ama bu pipeline\'ın bir Ajan düğümü değil.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Bu Ajan düğümü hiçbir şey tanımlamıyor. Ona talimat, model veya beceri verin.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Hiçbir düğüm bu ajanı çalıştırmıyor. Onu bir ajan çalıştıran bir düğüme bağlayın ya da kaldırın.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Bu düğüm ajan çalıştırmadığı için ajan bağlayamaz ya da tanımlayamaz.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Bir Ajan düğümü akışta hiçbir zaman çalışmaz. Doğrudan bağlamak yerine bir düğümün ajan girişine bağlayın.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” geçerli bir beceri referansı değil.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Modeli ve sağlayıcısını birlikte seçin.';

  @override
  String get pipelineIssueError => 'Hata';

  @override
  String get pipelineIssueWarning => 'Uyarı';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Düzeltilecek $count düğüm',
      one: 'Düzeltilecek 1 düğüm',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kontrol edilecek $count düğüm',
      one: 'Kontrol edilecek 1 düğüm',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (kullanılamıyor)';
  }

  @override
  String get modelFieldLabel => 'Model';

  @override
  String get nodeSectionGoal => 'Bütçe ve sözleşme';

  @override
  String get nodeSectionData => 'Girdiler ve çıktı';

  @override
  String get nodeSectionFlow => 'Tetiklenme';

  @override
  String get nodeSectionFailure => 'Zaman aşımı ve yeniden deneme';

  @override
  String get nodeSectionOutputRules => 'Çıktı kuralları';

  @override
  String get nodeSectionRetention => 'Saklama süresi';

  @override
  String get nodeSectionFilter => 'Filtre';

  @override
  String get triggerSectionTiming => 'Zamanlama';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count ayarlı';
  }

  @override
  String get nodeConfigStartWhen => 'Başlatma koşulu';

  @override
  String get nodeConfigStartWhenAny =>
      'Gelen adımlardan herhangi biri tamamlandığında';

  @override
  String get nodeConfigStartWhenAll => 'Gelen tüm adımlar tamamlandığında';

  @override
  String nodeConfigRoomFromNode(String node) {
    return '$node tarafından açıldı';
  }

  @override
  String get nodeConfigRoomHint => 'Bir çalışma alanı seçin…';

  @override
  String get nodeConfigRoomHelp =>
      'Bu düğümün ajanlarının çalıştığı yer: Open conversation düğümünün çalıştırma için açtığı çalışma alanı ya da mevcut bir çalışma alanı.';

  @override
  String get nodeConfigRoomMissing =>
      'Bu düğüm bir çalışma alanı gerektirir. Önüne bir Open conversation düğümü ekleyin ya da mevcut bir çalışma alanı seçin.';

  @override
  String get nodeSectionNotification => 'Bildirim';

  @override
  String get nodeConfigNotifyTitle => 'Başlık';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline tamamlandı';

  @override
  String get nodeConfigNotifyMessage => 'Mesaj';

  @override
  String get nodeSectionLoop => 'Döngü';

  @override
  String get nodeConfigLoopList => 'Döngüde gezilecek liste';

  @override
  String get nodeConfigLoopListHelp =>
      'Listeyi tutan durum anahtarı. Düğüm her öğe için ajanını bir kez çalıştırır.';

  @override
  String get nodeConfigLoopItem => 'Öğe adı';

  @override
  String get nodeConfigLoopItemHelp =>
      'Her öğenin prompt içinde nasıl adlandırılacağı, çift süslü parantezli yer tutucu olarak. Boş bırakırsanız item kullanılır.';

  @override
  String get nodeConfigInputKeys => 'Girdi anahtarları (virgülle ayrılmış)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Bu düğümün tükettiği durum anahtarları. Prompt\'taki yer tutucu değişiminde kullanılır.';

  @override
  String get nodeConfigRepos => 'Klonlanacak depolar';

  @override
  String get nodeConfigReposHelp =>
      'Bu düğüm konuşmasını başlattığında klonlanan ve kod dizini oluşturulan depolar. Tüm depoları seçmek hepsini klonlar (varsayılan).';

  @override
  String get nodeConfigRepoBranchHint => 'Dal (varsayılan)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Her checkout\'un alındığı dal. Deponun kendi varsayılan dalı için boş bırakın — çalışma ağacı yine kendi dalını alır, ajanın commit ettiği hiçbir şey bu dala düşmez.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Korunan dinamik girdiler: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'İçinde bir konuşma aç';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Ardından birkaç ajan düğümü geliyorsa bunu kapalı bırakın — her biri kendi adlı akışını açar. Tek bir ajan düğümü geliyorsa açın ki oda yanında başlıksız bir konuşma göstermesin.';

  @override
  String get nodeConfigConversationTitle => 'Konuşma adı';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Aşağıdaki ajan düğümüne aynı adı verin, ikisi de tek akışta çalışır. Varsayılan, düğümün etiketidir.';

  @override
  String get nodeConfigSpaceName => 'Alan adı';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Bu düğümün açtığı odanın adı. Prompt ile aynı durum yer tutucularını destekler. Düğümün etiketini kullanmak için boş bırakın.';

  @override
  String get nodeConfigSpaceNameHint => 'pr_number incelemesi';

  @override
  String get nodeConfigStreamTitle => 'Konuşma adı';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Bu düğümün ajanının odada çalıştığı adlı akış. Prompt ile aynı durum yer tutucularını destekler. Boş bırakırsanız tur, odanın kalıcı konuşmasına düşer; orada fan-out her ajanı iç içe işler.';

  @override
  String get nodeConfigConversationTitleHint => 'Mimari analiz';

  @override
  String get nodeConfigOutputKey => 'Çıktı anahtarı';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Sonraki adımlar bunu $reference olarak okur.';
  }

  @override
  String get variableInsert => 'Değişken ekle';

  @override
  String get variableNoMatch => 'Eşleşen değişken yok';

  @override
  String get variableSourceStep => 'Adım çıktıları';

  @override
  String get variableSourceInput => 'Çalıştırma girdileri';

  @override
  String get variableSourceTrigger => 'Tetikleyici';

  @override
  String get variableSourceRun => 'Her çalıştırma';

  @override
  String get variableSourceLoop => 'Bu döngü';

  @override
  String variableFromStep(String step) {
    return '$step adımı tarafından yazılır';
  }

  @override
  String variableFromTrigger(String trigger) {
    return '$trigger tetikleyicisi tarafından gönderilir';
  }

  @override
  String get variableFromTriggerAny => 'Tetikleyici tarafından gönderilir';

  @override
  String variableFromInput(String input) {
    return '$input çalıştırma girdisi, elle çalıştırmada doldurulur';
  }

  @override
  String get variableFromRun => 'Her çalıştırmada ayarlanır';

  @override
  String get variableFromLoop => 'Bu döngünün üzerinde çalıştığı öğe';

  @override
  String get variableMayBeMissing =>
      'Her çalıştırmada bulunmaz. Yoksa boş olarak okunur.';

  @override
  String get variableUnknown =>
      'Bu adımdan önce hiçbir şey sağlamaz. Boş olarak okunur.';

  @override
  String get variableUnverified =>
      'Bu adım için listelenmemiş. Tetikleyici göndermedikçe boş olarak okunur.';

  @override
  String variableNotUpstream(String step) {
    return '$step adımı bunu yazar, ama bu adımdan önce çalışmaz. Bu adımı üst akışa bağlayın.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Burada kullanılamaz: $names';
  }

  @override
  String get variableTypeText => 'Metin';

  @override
  String get variableTypeNumber => 'Sayı';

  @override
  String get variableTypeBoolean => 'Doğru veya yanlış';

  @override
  String get variableTypeList => 'Liste';

  @override
  String get variableTypeObject => 'Nesne';

  @override
  String get nodeConfigPrompt => 'Prompt şablonu';

  @override
  String get nodeConfigPromptHelp =>
      'Çalışma anında durumdan değer çekmek için çift süslü parantezli yer tutucular kullanın.';

  @override
  String get nodeConfigScript => 'Bash betiği';

  @override
  String get nodeConfigScriptHelp =>
      'İşletim sistemi korumalı alanında bash -c ile çalışır. GH_TOKEN ve GITHUB_TOKEN, bağlı depo için salt okunur bir belirteç içerir. Yer tutucular çalıştırılmadan önce tırnağa alınıp değiştirilir.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return '$source kaynağından rota anahtarı';
  }

  @override
  String get conditionSectionTitle => 'Koşul';

  @override
  String get conditionMode => 'Mod';

  @override
  String get conditionModeFilesAny => 'Dosya(lar) var — herhangi biri';

  @override
  String get conditionModeFilesAll => 'Dosyalar var — tümü';

  @override
  String get conditionModeComparison => 'Karşılaştırma';

  @override
  String get conditionModeSwitch => 'Switch';

  @override
  String get conditionFilePaths => 'Dosya yolları';

  @override
  String get conditionFilePathsAnyHelp =>
      'Her satıra bir yol, taban dizine göre göreli. Herhangi biri varsa true döner.';

  @override
  String get conditionFilePathsAllHelp =>
      'Her satıra bir yol, taban dizine göre göreli. Yalnızca tümü varsa true döner.';

  @override
  String get conditionBaseKey => 'Taban dizin anahtarı';

  @override
  String get conditionBaseKeyHelp =>
      'Yolların çözümlendiği dizini tutan durum anahtarı (varsayılan repo_local_path).';

  @override
  String get conditionRecursive => 'Alt dizinlerde ara';

  @override
  String get conditionNegate => 'Tersine çevir: yoksa true yönlendir';

  @override
  String get conditionLeft => 'Sol değer';

  @override
  String get conditionOperator => 'Operatör';

  @override
  String get conditionRight => 'Sağ değer';

  @override
  String get conditionSwitchKey => 'Durum anahtarına göre seç';

  @override
  String get conditionCases => 'Durumlar (virgülle ayrılmış)';

  @override
  String get conditionCasesHelp =>
      'Değerle eşleşecek rota anahtarları, sırayla.';

  @override
  String get conditionDefaultCase => 'Varsayılan durum';

  @override
  String get triggerManualHelp =>
      'Çalıştırma sayfasında göster ve elle başlat.';

  @override
  String get triggerKindSchedule => 'Zamanlamayla';

  @override
  String get triggerScheduleExprLabel => 'Zamanlama (cron veya every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Saat dilimi (isteğe bağlı)';

  @override
  String get triggerCatchUpLabel => 'Kaçırılan çalıştırmalarda';

  @override
  String get triggerCatchUpRunOnce => 'Bir kez çalıştır';

  @override
  String get triggerCatchUpSkip => 'Atla';

  @override
  String get syncHealthTitle => 'Senkron sağlığı';

  @override
  String get syncHealthNeverSynced => 'Hiç senkronlanmadı';

  @override
  String get syncOutcomeOk => 'Senkronlandı';

  @override
  String get syncOutcomeFailed => 'Başarısız';

  @override
  String get syncOutcomeSkipped => 'Atlandı';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count ardışık hata';
  }

  @override
  String get triggerWebhookHelp =>
      'İmzalı bir webhook URL\'si oluşturulur. Dış sistemler bu pipeline\'ı başlatmak için buna POST gönderir.';

  @override
  String get triggerWebhookPathLabel => 'Webhook yolu';

  @override
  String get triggerMatchStatusLabel => 'Yalnızca durum şu olduğunda';

  @override
  String get triggerSummaryNone => 'Tetikleyici yok';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Her ${seconds}s';
  }

  @override
  String get triggerEventManual => 'Elle çalıştırma';

  @override
  String get triggerEventSchedule => 'Zamanlama';

  @override
  String get triggerEventPrStatusChanged => 'PR durumu değişti';

  @override
  String get triggerEventExternalPr => 'Harici PR açıldı';

  @override
  String get triggerEventPrPublished => 'PR yayınlandı';

  @override
  String get triggerEventPrMerged => 'PR birleştirildi';

  @override
  String get triggerEventRepoAdded => 'Depo eklendi';

  @override
  String get triggerEventCodeGraphWatch => 'Dosya değişikliği';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count değişen dosya',
      one: '1 değişen dosya',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count daha';
  }

  @override
  String get pipelineRunCauseRescan => 'Diskte değişti';

  @override
  String get pipelineRunCauseInitial => 'Bu checkout\'un ilk indeksi';

  @override
  String get triggerEventMessageReceived => 'Mesaj alındı';

  @override
  String get triggerEventTicketCompleted => 'Bilet tamamlandı';

  @override
  String get triggerEventTicketFailed => 'Bilet başarısız';

  @override
  String get triggerEventTicketCancelled => 'Bilet iptal edildi';

  @override
  String get triggerEventBudgetCrossed => 'Bütçe eşiği aşıldı';

  @override
  String get nodeLibrarySearchHint => 'Düğüm ara';

  @override
  String get nodeLibraryNoMatches => 'Eşleşen düğüm yok';

  @override
  String get nodeCategoryFlow => 'Akış ve mantık';

  @override
  String get nodeCategoryPr => 'PR incelemesi';

  @override
  String get nodeCategoryAgents => 'Ajanlar';

  @override
  String get nodeCategoryMessaging => 'Mesajlaşma';

  @override
  String get nodeCategoryCode => 'Kod';

  @override
  String get triggerDisabledTag => 'kapalı';

  @override
  String get pipelineInputTypeRepo => 'Repository';

  @override
  String get pipelineRunNoRepos => 'Bu çalışma alanında henüz repository yok.';

  @override
  String get ticketingProvider => 'Bilet sağlayıcısı';

  @override
  String get connectGitHubAndTicketing =>
      'Control Center\'ın pull request\'lerinizi, issue\'larınızı ve incelemelerinizi okuyabilmesi için bir kod barındırıcısı bağlayın. Kimlik bilgileri bu makinede değil, sunucunuzda tutulur.';

  @override
  String get triggerEventTicketAssigned => 'Bilet atandı';

  @override
  String get triggerEventTicketCreated => 'Bilet oluşturuldu';

  @override
  String get triggerEventTicketStatusChanged => 'Bilet durumu değişti';

  @override
  String get triggerEventMeetingRecordingStopped => 'Toplantı kaydı durdu';

  @override
  String get triggerEventSkillUpdated => 'Beceri güncellendi';

  @override
  String get triggerEventSpaceDeleted => 'Space silindi';

  @override
  String get triggerEventSpaceArchived => 'Space arşivlendi';

  @override
  String get triggerEventSpaceProvisioningChanged => 'Space hazırlığı değişti';

  @override
  String get triggerEventPrHeadChanged => 'PR head\'i değişti';

  @override
  String get triggerEventEnvironmentStatusChanged => 'Ortam durumu değişti';

  @override
  String get triggerEventEnvironmentReady => 'Ortam hazır';

  @override
  String get triggerEventEnvironmentDestroyed => 'Ortam yok edildi';

  @override
  String get triggerEventEnvironmentProcessExited => 'Ortam süreci sonlandı';

  @override
  String get triggerExternalPrHelp =>
      'Kod barındırıcısında açılan bir pull request, Control Center\'dan değil.';

  @override
  String get triggerPrPublishedHelp =>
      'Control Center\'dan veya bir aracı tarafından açılan bir pull request.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Birleştirildi, kapatıldı, açıldı, yeniden açıldı veya onaylandı. Denetçide duruma göre süzün.';

  @override
  String get triggerPrMergedHelp =>
      'Yalnızca pull request birleştirildiğinde; kapatıldığında veya yeniden açıldığında değil.';

  @override
  String get triggerRepoAddedHelp => 'Bu çalışma alanına bir depo bağlanır.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Bağlı bir depodaki dosya diskte değişir.';

  @override
  String get triggerMessageReceivedHelp => 'Bir alana yeni bir ileti gelir.';

  @override
  String get triggerTicketCreatedHelp =>
      'Bu çalışma alanında bir bilet oluşturulur.';

  @override
  String get triggerTicketStatusChangedHelp =>
      'Bir bilet durumlar arasında geçer.';

  @override
  String get triggerTicketCompletedHelp => 'Bir bilet başarıyla biter.';

  @override
  String get triggerTicketFailedHelp =>
      'Bir aracı çalışması başarısız oldu ve bilet başarısız olarak işaretlenir.';

  @override
  String get triggerTicketCancelledHelp =>
      'Bir bilet iptal edilir ve devam etmez.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Bir çalışma alanının harcama sınırı aşılır.';

  @override
  String get triggerTicketAssignedHelp =>
      'Bir bilet bir kişiye, aracıya veya ekibe atanır.';

  @override
  String get triggerMeetingRecordingStoppedHelp => 'Bir toplantı kaydı biter.';

  @override
  String get triggerSkillUpdatedHelp => 'Bir beceri kurulur veya güncellenir.';

  @override
  String get triggerSpaceDeletedHelp => 'Bir konuşma alanı silinir.';

  @override
  String get triggerSpaceArchivedHelp => 'Bir konuşma alanı arşivlenir.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Bir alanın çalışma ağaçlarının hazırlığı başlar, biter veya başarısız olur.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Açık bir pull request\'e yeni commit\'ler gönderilir.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Bir alan ortamı yeni bir duruma geçer.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Bir alan ortamı başladı ve kullanılabilir.';

  @override
  String get triggerEnvironmentDestroyedHelp => 'Bir alan ortamı kaldırılır.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Bir ortamın çalıştırdığı süreç sonlanır.';

  @override
  String get navTickets => 'Biletler';

  @override
  String get ticketsTitle => 'Biletler';

  @override
  String get newTicket => 'Yeni bilet';

  @override
  String get noTicketsYet => 'Henüz bilet yok';

  @override
  String get addCollaborator => 'İşbirlikçi ekle';

  @override
  String get noCollaborators => 'Henüz işbirlikçi yok';

  @override
  String get linkedPullRequests => 'Bağlı pull request\'ler';

  @override
  String get noLinkedPullRequests => 'Henüz bağlı pull request yok';

  @override
  String get stopAgent => 'Ajanı durdur';

  @override
  String get ticketProperties => 'Özellikler';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt => 'Ayrıntılarını görmek için bir bilet seçin';

  @override
  String get unassigned => 'Atanmamış';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'Yapılacak';

  @override
  String get ticketStatusInProgress => 'Devam ediyor';

  @override
  String get ticketStatusInReview => 'İncelemede';

  @override
  String get ticketStatusDone => 'Tamamlandı';

  @override
  String get ticketStatusBlocked => 'Engellendi';

  @override
  String get ticketStatusFailed => 'Başarısız';

  @override
  String get ticketStatusCancelled => 'İptal edildi';

  @override
  String get notificationTicketAssigned => 'Bilet atandı';

  @override
  String get notificationTicketStatusChanged => 'Bilet durumu değişti';

  @override
  String get priority => 'Öncelik';

  @override
  String get status => 'Durum';

  @override
  String get assignee => 'Atanan';

  @override
  String get labels => 'Etiketler';

  @override
  String get noLabelsYet => 'Henüz etiket yok';

  @override
  String get clearLabels => 'Etiketleri temizle';

  @override
  String get pipelineStepAgentActivity => 'Ajan etkinliği';

  @override
  String get runStatusCompleted => 'Tamamlandı';

  @override
  String get runStatusQueued => 'Kuyrukta';

  @override
  String get ticketDescription => 'Açıklama';

  @override
  String get ticketPriorityNone => 'Yok';

  @override
  String get ticketPriorityUrgent => 'Acil';

  @override
  String get ticketPriorityHigh => 'Yüksek';

  @override
  String get ticketPriorityMedium => 'Orta';

  @override
  String get ticketPriorityLow => 'Düşük';

  @override
  String get ticketViewList => 'Liste';

  @override
  String get ticketViewBoard => 'Pano';

  @override
  String get ticketTitlePlaceholder => 'Issue başlığı';

  @override
  String get ticketDescriptionPlaceholder => 'Açıklama ekle…';

  @override
  String get createMore => 'Daha fazla oluştur';

  @override
  String selectedCount(int count) {
    return '$count seçili';
  }

  @override
  String get clearSelection => 'Seçimi temizle';

  @override
  String get bulkDeleteTitle => 'Biletleri sil';

  @override
  String bulkDeleteMessage(int count) {
    return '$count seçili bilet silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String get assignTo => 'Ata…';

  @override
  String get notificationsTitle => 'Bildirimler';

  @override
  String get notificationsTooltip => 'Bildirimler';

  @override
  String get notificationsEmpty => 'Güncelsiniz';

  @override
  String notificationsUnreadCount(int count) {
    return '$count okunmamış';
  }

  @override
  String get notificationsMarkRead => 'Okundu olarak işaretle';

  @override
  String get notificationsMarkUnread => 'Okunmadı olarak işaretle';

  @override
  String get notificationsEntryActions => 'Bildirim eylemleri';

  @override
  String get markAllRead => 'Tümünü okundu olarak işaretle';

  @override
  String get noWorkspace => 'Çalışma alanı yok';

  @override
  String get selectWorkspace => 'Bir çalışma alanı seçin';

  @override
  String get navMemory => 'Bellek';

  @override
  String get memoryTabFacts => 'Olgular';

  @override
  String get memoryTabPolicies => 'Politikalar';

  @override
  String get memoryGraphShowFacts => 'Olguları göster';

  @override
  String get memoryGraphHideFacts => 'Olguları gizle';

  @override
  String get memoryGraphExpandAll => 'Tüm olguları genişlet';

  @override
  String get memoryGraphCollapseAll => 'Tüm olguları daralt';

  @override
  String get memoryTabGraph => 'Bilgi grafiği';

  @override
  String get memoryNoWorkspace =>
      'Belleğini görüntülemek için bir çalışma alanı seçin.';

  @override
  String get searchArticles => 'Makalelerde ara';

  @override
  String get filterAll => 'Tümü';

  @override
  String get filterUnread => 'Okunmamış';

  @override
  String get filterSaved => 'Kaydedilenler';

  @override
  String get saveArticle => 'Makaleyi kaydet';

  @override
  String get removeFromSaved => 'Kaydedilenlerden kaldır';

  @override
  String get filterBySource => 'Kaynağa göre filtrele';

  @override
  String get viewAsList => 'Liste görünümü';

  @override
  String get viewAsGrid => 'Izgara görünümü';

  @override
  String get noMatchingArticles => 'Eşleşen makale yok';

  @override
  String get noMatchingArticlesBody =>
      'Farklı bir arama veya kaynak filtresi deneyin.';

  @override
  String get allCaughtUp => 'Hepsi güncel';

  @override
  String get allCaughtUpBody =>
      'Okunmamış makale yok — daha sonra tekrar bakın.';

  @override
  String get openArticlesInAppDescription =>
      'Bağlantıları varsayılan tarayıcınız yerine yerleşik okuyucuda açın.';

  @override
  String get blockAdsTrackersDescription =>
      'Okuyucuda açtığınız makalelerden reklamları, izleyicileri ve çerez bildirimlerini kaldırın.';

  @override
  String get agentQuestionHeader => 'Sizin için soru';

  @override
  String get agentQuestionAnsweredLabel => 'Yanıtlandı';

  @override
  String get agentQuestionFreeformHint => 'Yanıtınızı yazın…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Soru $index / $count';
  }

  @override
  String get agentQuestionSkip => 'Atla';

  @override
  String get agentQuestionSkippedLabel => 'Atlandı';

  @override
  String get agentQuestionTimedOutLabel => 'Süre doldu';

  @override
  String get agentQuestionTimeLeft => 'Yanıtlamak için kalan süre';

  @override
  String get agentQuestionFreeformOptionHint => 'Kendi sözlerinizle anlatın…';

  @override
  String get reviewRequested => 'İnceleme istendi';

  @override
  String get noRepositoriesConfigured => 'Yapılandırılmış depo yok';

  @override
  String openedAgo(String age) {
    return '$age açıldı';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author bu pull request’i açtı';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit',
      one: '1 commit',
    );
    return '$author bu pull request’i $_temp0 ile açtı';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor, $reviewers kullanıcısından inceleme istedi';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor, $reviewers için inceleme isteğini kaldırdı';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor, $requested kullanıcısından inceleme istedi ve $removed için inceleme isteğini kaldırdı';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'etiketlerini',
      one: 'etiketini',
    );
    return '$actor, $labels $_temp0 ekledi';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'etiketlerini',
      one: 'etiketini',
    );
    return '$actor, $labels $_temp0 kaldırdı';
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
      other: 'etiketlerini',
      one: 'etiketini',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'etiketlerini',
      one: 'etiketini',
    );
    return '$actor, $added $_temp0 ekledi ve $removed $_temp1 kaldırdı';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author commit yaptı';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit gönderdi',
      one: '1 commit gönderdi',
    );
    return '$author $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author bu değişiklikleri onayladı';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author değişiklik istedi';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yorum',
      one: '1 yorum',
    );
    return '$author bu değişiklikleri onayladı ve $_temp0 bıraktı';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yorum',
      one: '1 yorum',
    );
    return '$author değişiklik istedi ve $_temp0 bıraktı';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yorum',
      one: '1 yorum',
    );
    return '$author inceledi ve $_temp0 bıraktı';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author inceledi';
  }

  @override
  String get prTimelineSomeone => 'Birisi';

  @override
  String get prHiddenCommentAbuse =>
      'Bu yorum kötüye kullanım olarak işaretlendi.';

  @override
  String get prHiddenCommentOffTopic =>
      'Bu yorum konu dışı olarak işaretlendi.';

  @override
  String get prHiddenCommentOutdated => 'Bu yorum eski olarak işaretlendi.';

  @override
  String get prHiddenCommentResolved => 'Bu yorum çözüldü olarak işaretlendi.';

  @override
  String get prHiddenCommentDuplicate =>
      'Bu yorum yinelenen olarak işaretlendi.';

  @override
  String get prHiddenCommentSpam => 'Bu yorum spam olarak işaretlendi.';

  @override
  String get prHiddenCommentLowQuality =>
      'Bu yorum düşük kaliteli olarak işaretlendi.';

  @override
  String get prHiddenCommentOther => 'Bu yorum gizli olarak işaretlendi.';

  @override
  String get prHiddenCommentShow => 'Yorumu göster';

  @override
  String get prHiddenCommentHide => 'Yorumu gizle';

  @override
  String updatedAgo(String age) {
    return 'Güncellendi $age';
  }

  @override
  String get checksPassing => 'Kontroller geçiyor';

  @override
  String get checksRunning => 'Kontroller çalışıyor';

  @override
  String get needsYourReview => 'İncelemeniz gerekiyor';

  @override
  String get checks => 'Kontroller';

  @override
  String get noReviewersAssigned => 'İnceleyici atanmadı';

  @override
  String get noAssignees => 'Atanan yok';

  @override
  String get loadingEllipsis => 'Yükleniyor…';

  @override
  String get loadingChecks => 'Kontroller yükleniyor…';

  @override
  String get noChecksYet => 'Henüz kontrol çalışmadı';

  @override
  String get noChangesToReview => 'İncelenecek değişiklik yok';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count başarısız',
      one: '1 başarısız',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çalışıyor',
      one: '1 çalışıyor',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atlandı',
      one: '1 atlandı',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iptal edildi',
      one: '1 iptal edildi',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nötr',
      one: '1 nötr',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geçti',
      one: '1 geçti',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Tüm kontrolleri aç';

  @override
  String get prChecksFixWithAgent => 'Tümünü ajanla düzelt';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count başarısız kontrol daha',
      one: '1 başarısız kontrol daha',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Zaman aşımına uğradı';

  @override
  String get prCheckConclusionActionRequired => 'İşlem gerekli';

  @override
  String get prCheckRerun => 'Yeniden çalıştır';

  @override
  String prCheckRerunNamed(String name) {
    return '$name kontrolünü yeniden çalıştır';
  }

  @override
  String prCheckRerunFailed(String name) {
    return '$name yeniden çalıştırılamadı';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Bu kontrol buradan yeniden çalıştırılamaz. Yalnızca en son commit\'e ait, başarısız veya iptal edilmiş bir GitHub Actions işi yeniden çalıştırılabilir.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub yeniden çalıştırmaya izin vermedi. Depoya yazma erişiminiz olmalı ve GitHub App\'in Actions için okuma ve yazma erişimi olmalı.';

  @override
  String get showMore => 'Daha fazla göster';

  @override
  String get showLess => 'Daha az göster';

  @override
  String get backToPullRequests => 'Pull request\'lere dön';

  @override
  String get pullRequestNotFound => 'Pull request bulunamadı';

  @override
  String get pullRequestNotFoundBody =>
      'Birleştirilmiş, kapatılmış veya taşınmış olabilir.';

  @override
  String get couldntLoadPullRequest => 'Bu pull request yüklenemedi';

  @override
  String get showDetails => 'Ayrıntıları göster';

  @override
  String get noDescriptionProvided => 'Açıklama yok.';

  @override
  String get factsHint => 'Ajanlarınız öğrendikçe gerçekler burada görünecek.';

  @override
  String get noFactsMatch => 'Aramanızla eşleşen gerçek yok';

  @override
  String get memoryLoadError => 'Bellek yüklenemedi';

  @override
  String get sortRecent => 'En son';

  @override
  String get sortConfidence => 'Güven';

  @override
  String get confidenceTooltip =>
      'Ajanların bu gerçeğin doğru olduğundan ne kadar emin olduğu, %0 ile %100 arasında.';

  @override
  String get supersededTooltip => 'Daha yeni bir gerçek bunun yerini aldı.';

  @override
  String get domain => 'Alan';

  @override
  String get fitToView => 'Görünüme sığdır';

  @override
  String get project => 'Proje';

  @override
  String get newProject => 'Yeni proje';

  @override
  String get editProject => 'Projeyi düzenle';

  @override
  String get deleteProject => 'Projeyi sil';

  @override
  String get noProject => 'Proje yok';

  @override
  String get allTickets => 'Tüm biletler';

  @override
  String get projectNamePlaceholder => 'Proje adı';

  @override
  String get projectDescriptionPlaceholder => 'Açıklama (isteğe bağlı)';

  @override
  String get projectColorLabel => 'Renk';

  @override
  String get noProjectsYet => 'Henüz proje yok';

  @override
  String get projectTicketsEmpty => 'Bu projede henüz bilet yok';

  @override
  String get createProject => 'Proje oluştur';

  @override
  String projectProgress(int done, int total) {
    return '$total üzerinden $done tamamlandı';
  }

  @override
  String deleteProjectConfirm(String name) {
    return '\"$name\" silinsin mi? Biletleri korunur ve projeden çıkarılır.';
  }

  @override
  String get projectStatusActive => 'Aktif';

  @override
  String get projectStatusCompleted => 'Tamamlandı';

  @override
  String get projectStatusArchived => 'Arşivlendi';

  @override
  String get markProjectCompleted => 'Tamamlandı olarak işaretle';

  @override
  String get markProjectActive => 'Aktif olarak işaretle';

  @override
  String get archiveProject => 'Arşivle';

  @override
  String get restoreProject => 'Geri yükle';

  @override
  String get relations => 'İlişkiler';

  @override
  String get relateTo => 'İlişkilendir';

  @override
  String get relationSubIssueOf => 'Alt konusu…';

  @override
  String get relationParentOf => 'Üst konusu…';

  @override
  String get relationBlockedBy => 'Engelleyen…';

  @override
  String get relationBlocking => 'Engelliyor…';

  @override
  String get relationRelatedTo => 'İlişkili…';

  @override
  String get relationDuplicateOf => 'Kopyası…';

  @override
  String get relationGroupParent => 'Üst';

  @override
  String get relationGroupSubIssues => 'Alt biletler';

  @override
  String get relationGroupBlockedBy => 'Engelleyen';

  @override
  String get relationGroupBlocking => 'Engelliyor';

  @override
  String get relationGroupRelated => 'İlişkili';

  @override
  String get relationGroupDuplicateOf => 'Kopyası';

  @override
  String get relationGroupDuplicatedBy => 'Kopyaları';

  @override
  String get copyId => 'Kimliği kopyala';

  @override
  String get ticketIdCopied => 'Bilet kimliği kopyalandı';

  @override
  String get searchTicketsHint => 'Bilet ara…';

  @override
  String get noMatchingTickets => 'Eşleşen bilet yok';

  @override
  String get clearAll => 'Tümünü temizle';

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
      other: '$repos depoda',
      one: '1 depoda',
    );
    return '$_temp0, $_temp1 incelemeni bekliyor';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Çalışma alanını yeniden adlandırın ve işaretini değiştirin — düzenlemek için soldan birini seçin.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos depo',
      one: '1 depo',
      zero: 'Depo yok',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members üye',
      one: '1 üye',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Üyeler';

  @override
  String get identity => 'Kimlik';

  @override
  String get uploadImage => 'Görsel yükle';

  @override
  String get failedToSaveLogo =>
      'Logo görseli kaydedilemedi. Uygulamanın seçilen dosyayı okuyabildiğinden emin olun.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG veya GIF, en fazla 2 MB. Aksi halde çalışma alanı baş harfi kullanılır.';

  @override
  String get workspaceNameFieldHelp =>
      'Seçicide, içerik yolunda ve her ekranda gösterilir.';

  @override
  String get dangerZone => 'Tehlikeli bölge';

  @override
  String get deleteThisWorkspace => 'Bu çalışma alanını sil';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return '$name kalıcı olarak silinir; depo bağlantıları, ajanlar ve bellek de gider. Bu işlem geri alınamaz.';
  }

  @override
  String get discard => 'At';

  @override
  String discardChangesQuestion(String name) {
    return '$name üzerindeki kaydedilmemiş değişiklikler atılsın mı?';
  }

  @override
  String get workspaceUpdated => 'Çalışma alanı güncellendi';

  @override
  String get editTitle => 'Başlığı düzenle';

  @override
  String get editDescription => 'Açıklamayı düzenle';

  @override
  String get addDescription => 'Açıklama ekle';

  @override
  String get prTitlePlaceholder => 'Başlık';

  @override
  String get prBodyPlaceholder => 'Açıklama yazın';

  @override
  String get write => 'Yaz';

  @override
  String get overview => 'Genel bakış';

  @override
  String get noFilesChanged => 'Değişen dosya yok';

  @override
  String get diff => 'Fark';

  @override
  String get preview => 'Önizleme';

  @override
  String get imageDiffModeTwoUp => 'Yan yana';

  @override
  String get imageDiffModeSwipe => 'Kaydır';

  @override
  String get imageDiffModeDifference => 'Fark';

  @override
  String imageDiffChangedPercent(String percent) {
    return '%$percent değişti';
  }

  @override
  String get imageDiffPictures => 'Görseller';

  @override
  String get imageDiffSource => 'Kaynak';

  @override
  String get imageDiffDeleted => 'Silindi';

  @override
  String get imageDiffAdded => 'Eklendi';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'G: ${width}px | Y: ${height}px';
  }

  @override
  String get outdated => 'Eski';

  @override
  String get outdatedComments => 'Eski yorumlar';

  @override
  String outdatedCountLabel(int count) {
    return '$count eski';
  }

  @override
  String get prTemplateLabel => 'Şablon';

  @override
  String get prTemplateDefault => 'Varsayılan';

  @override
  String get addReviewers => 'İnceleyen ekle';

  @override
  String get reRequestReview => 'İncelemeyi yeniden iste';

  @override
  String reRequestReviewFor(String label) {
    return '$label kullanıcısından incelemeyi yeniden iste';
  }

  @override
  String get addAssignees => 'Atanan ekle';

  @override
  String get addLabels => 'Etiket ekle';

  @override
  String get searchLabels => 'Etiket ara…';

  @override
  String get noMatchingLabels => 'Eşleşen etiket yok';

  @override
  String removeLabel(String label) {
    return '$label etiketini kaldır';
  }

  @override
  String get searchUsers => 'Kişi ara…';

  @override
  String get searchReviewers => 'Kişi ve ekip ara…';

  @override
  String get usersSectionLabel => 'Kişiler';

  @override
  String get userStatusBusy => 'Meşgul';

  @override
  String get teamsSectionLabel => 'Ekipler';

  @override
  String get suggestedReviewers => 'Önerilen inceleyenler';

  @override
  String get noMatchingUsers => 'Eşleşen kişi yok';

  @override
  String get noMatchingReviewers => 'Eşleşme yok';

  @override
  String get requiredByCodeOwners => 'Kod sahipleri tarafından zorunlu';

  @override
  String get reviewRequestedWhenReady =>
      'İnceleme, hazır olarak işaretlendiğinde istenir';

  @override
  String get codeOwnerOfFile => 'Bu dosyanın kod sahibisiniz';

  @override
  String get prFilterOwnedFilesOnly => 'Yalnızca kod sahibi olduğum dosyalar';

  @override
  String reviewedOnBehalfOf(String login) {
    return '$login üzerinden';
  }

  @override
  String get team => 'Ekip';

  @override
  String get markdownBold => 'Kalın';

  @override
  String get markdownItalic => 'İtalik';

  @override
  String get markdownHeading => 'Başlık';

  @override
  String get markdownBulletList => 'Madde işaretli liste';

  @override
  String get markdownChecklist => 'Kontrol listesi';

  @override
  String get markdownCode => 'Kod';

  @override
  String get markdownLink => 'Bağlantı';

  @override
  String get markdownQuote => 'Alıntı';

  @override
  String get markdownTabIndentHint =>
      'Burada Tab girinti ekler. Sonraki denetime geçmek için Esc tuşuna, ardından Tab tuşuna basın.';

  @override
  String get messageAuthorYou => 'Siz';

  @override
  String systemMessageLabel(String content) {
    return 'Sistem: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return '$name yüklemesini yeniden dene';
  }

  @override
  String selectItemNamed(String name) {
    return '$name seç';
  }

  @override
  String get linkPullRequest => 'Pull request\'i bağla';

  @override
  String get addRelation => 'İlişki ekle';

  @override
  String get playbackPosition => 'Oynatma konumu';

  @override
  String get prNewChangesRefreshDiff => 'Yeni değişiklikler — Diff\'i yenile';

  @override
  String get notificationsDeliverySchedule => 'Teslim programı';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Acil olmayan bildirimlerin nasıl toplanıp teslim edileceği.';

  @override
  String get notificationsDeliveryRealtime => 'Gerçek zamanlı';

  @override
  String get notificationsDeliveryEvery2Hours => 'Her 2 saatte bir';

  @override
  String get notificationsDeliveryDailyDigest => 'Günlük özet';

  @override
  String get notificationsQuietHours => 'Sessiz saatler';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Acil olmayan bildirimler $start–$end arasında bekletilir.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Acil olmayan bildirimler her zaman teslim edilir.';

  @override
  String get toolCalls => 'Araç çağrıları';

  @override
  String get markdownSupported => 'Markdown desteklenir';

  @override
  String get markdownAttachImages => 'Görsel eklemek için tıklayın';

  @override
  String failedToUpdateTitle(String error) {
    return 'Başlık güncellenemedi: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Açıklama güncellenemedi: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'İnceleyenler güncellenemedi: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Atananlar güncellenemedi: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Etiketler güncellenemedi: $error';
  }

  @override
  String get discardChangesConfirm => 'Değişiklikler silinsin mi?';

  @override
  String get newPr => 'Yeni PR';

  @override
  String get openPullRequest => 'Pull request aç';

  @override
  String get composePrSubtitle =>
      'Push ettiğiniz bir daldan — ajan veya bilet yok';

  @override
  String get createAsDraft => 'Taslak olarak oluştur';

  @override
  String get composePrPickBranches =>
      'Değişiklikleri önizlemek için bir temel ve karşılaştırma dalı seçin.';

  @override
  String get composePrNothingToCompare => 'Bu dallar arasında değişiklik yok.';

  @override
  String get repository => 'Depo';

  @override
  String get baseBranchLabel => 'Temel';

  @override
  String get compareBranchLabel => 'Karşılaştır';

  @override
  String get selectBranch => 'Dal seçin';

  @override
  String get navMeetings => 'Toplantılar';

  @override
  String get meetingsNoWorkspace =>
      'Toplantıları görmek için bir çalışma alanı seçin.';

  @override
  String get meetingsEmpty => 'Henüz toplantı yok';

  @override
  String get meetingsEmptyHint =>
      'İlk toplantınızı kaydedin — ses bu cihazda kalır, ajan notlara, kararlara ve eylem maddelerine dönüştürür.';

  @override
  String get meetingNotesHint =>
      'Hızlı not alın — ajan toplantıdan sonra genişletir.';

  @override
  String get meetingSpeakerMe => 'Siz';

  @override
  String get meetingStatusRecording => 'Kaydediliyor';

  @override
  String get meetingStatusPaused => 'Duraklatıldı';

  @override
  String get meetingStatusProcessing => 'İşleniyor';

  @override
  String get meetingStatusDone => 'Tamamlandı';

  @override
  String get meetingStatusFailed => 'Başarısız';

  @override
  String get meetingsSubtitle =>
      'Bu cihazda yakalanır ve yazıya dökülür, ardından bir ajan özetler.';

  @override
  String get meetingsRecordMeeting => 'Toplantı kaydet';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Şu anda $count işleniyor',
      one: 'Şu anda 1 işleniyor',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Kaydı aç';

  @override
  String get meetingTemplateShort => 'Şablon';

  @override
  String get meetingsFilterAll => 'Tümü';

  @override
  String get meetingsFilterDone => 'Tamamlandı';

  @override
  String get meetingsFilterProcessing => 'İşleniyor';

  @override
  String get meetingsSearchHint => 'Başlığa, kişiye, uygulamaya göre süzün…';

  @override
  String get meetingsBucketToday => 'Bugün';

  @override
  String get meetingsBucketYesterday => 'Dün';

  @override
  String get meetingsBucketEarlierThisWeek => 'Bu haftanın başı';

  @override
  String get meetingsBucketLastWeek => 'Geçen hafta';

  @override
  String get meetingsBucketOlder => 'Daha eski';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count karar',
      one: '1 karar',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total eylem maddesi';
  }

  @override
  String get meetingsTranscribing => 'yazıya dökülüyor ve özetleniyor…';

  @override
  String get meetingsOpenAction => 'Aç';

  @override
  String get meetingsStopProcessing => 'Durdur';

  @override
  String get meetingsStillTranscribing =>
      'Hâlâ yazıya dökülüyor — özet bittiğinde görünür.';

  @override
  String get meetingsNoMatch => 'Eşleşen toplantı yok';

  @override
  String get meetingsNoMatchHint =>
      'Farklı bir filtre veya arama terimi deneyin.';

  @override
  String get meetingBackAllMeetings => 'Tüm toplantılar';

  @override
  String get meetingReRunSummary => 'Özeti yeniden çalıştır';

  @override
  String get meetingExport => 'Dışa aktar';

  @override
  String get meetingAugmentingBanner =>
      'Transkriptten notlarınız zenginleştiriliyor — kararlar ve eylem öğeleri çıkarılıyor…';

  @override
  String get meetingTabNotes => 'Notlar';

  @override
  String get meetingTabTranscript => 'Transkript';

  @override
  String get meetingTabActionItems => 'Eylem öğeleri';

  @override
  String get meetingTabDecisions => 'Kararlar';

  @override
  String get meetingNotesEnhancedToggle => 'Zenginleştirilmiş';

  @override
  String get meetingNotesYoursToggle => 'Notlarınız';

  @override
  String get meetingEnhancedByAgent =>
      'Ajan tarafından zenginleştirildi · transkriptten';

  @override
  String get meetingEnhancedPending => 'Ajan bu özet üzerinde hâlâ çalışıyor.';

  @override
  String get meetingNotesEmpty => 'Henüz zenginleştirilmiş not yok.';

  @override
  String get meetingNotesSavedLocally => 'Yerel olarak kaydedildi';

  @override
  String get meetingNotesSaving => 'Kaydediliyor…';

  @override
  String get meetingViewFullTranscript => 'Tam transkripti görüntüle';

  @override
  String get meetingTranscriptSearchHint => 'Transkriptte ara…';

  @override
  String get meetingSpeakerEveryone => 'Herkes';

  @override
  String get meetingSpeakerOthers => 'Diğerleri';

  @override
  String get meetingTranscriptEmpty => 'Henüz transkript yok.';

  @override
  String get meetingActionItemsEmpty => 'Çıkarılan eylem öğesi yok.';

  @override
  String get meetingActionItemFrom => 'bu toplantıdan';

  @override
  String get meetingCreateTicket => 'Bilet oluştur';

  @override
  String meetingTicketCreated(String key) {
    return '$key bileti oluşturuldu ve gönderildi.';
  }

  @override
  String get meetingTicketFailed => 'Bilet oluşturulamadı.';

  @override
  String get meetingDecisionsEmpty => 'Kaydedilmiş karar yok.';

  @override
  String get meetingEditTitle => 'Başlığı düzenle';

  @override
  String get meetingTitleLabel => 'Başlık';

  @override
  String get meetingAddActionItem => 'Eylem öğesi ekle';

  @override
  String get meetingEditActionItem => 'Eylem öğesini düzenle';

  @override
  String get meetingDeleteActionItem => 'Eylem öğesini sil';

  @override
  String get meetingActionItemContentLabel => 'Eylem öğesi';

  @override
  String get meetingActionItemContentHint => 'Ne yapılması gerekiyor?';

  @override
  String get meetingActionItemOwnerLabel => 'Sorumlu';

  @override
  String get meetingActionItemOwnerHint => 'Kim sorumlu? (isteğe bağlı)';

  @override
  String get meetingAddDecision => 'Karar ekle';

  @override
  String get meetingEditDecision => 'Kararı düzenle';

  @override
  String get meetingDeleteDecision => 'Kararı sil';

  @override
  String get meetingDecisionContentLabel => 'Karar';

  @override
  String get meetingDecisionContentHint => 'Ne kararlaştırıldı?';

  @override
  String get meetingReRunStarted =>
      'Transkript özetleyicisi yeniden çalıştırılıyor…';

  @override
  String get meetingReRunNoTranscript => 'Özetlenecek transkript henüz yok.';

  @override
  String get meetingNotesEmptyDescription =>
      'Transkriptten oluşturun veya kendiniz yazın.';

  @override
  String get meetingNotesGenerate => 'Not oluştur';

  @override
  String get meetingNotesWriteOwn => 'Kendin yaz';

  @override
  String get meetingNothingTranscribed => 'Hiçbir şey transkribe edilmedi.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Özetlenecek transkript yok, ancak kendi notlarınızı tutmaya devam edebilirsiniz.';

  @override
  String get meetingOverviewSpeakers => 'Konuşmacılar';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Konuşmacı başına konuşma süresi, transkript oluşunca görünür.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count daha';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: konuşma süresinin $share kadarı, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Tüm eylem öğeleri tamamlandı.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Tümünü gör ($count)';
  }

  @override
  String get meetingExportCopied => 'Notlar panoya Markdown olarak kopyalandı.';

  @override
  String get meetingExportSaved => 'Toplantı dışa aktarıldı.';

  @override
  String meetingExportFailed(String error) {
    return 'Dışa aktarma başarısız: $error';
  }

  @override
  String get meetingExportNothing => 'Henüz dışa aktarılacak bir şey yok.';

  @override
  String get meetingPlaybackPlay => 'Oynat';

  @override
  String get meetingPlaybackPause => 'Duraklat';

  @override
  String get meetingPlaybackUnavailable =>
      'Bu cihazda ses oynatma kullanılamıyor.';

  @override
  String get meetingDetectedTitle => 'Toplantı algılandı';

  @override
  String meetingDetectedSubtitle(String label) {
    return '\"$label\" devam ediyor gibi görünüyor. Kaydedilsin mi?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Bir toplantı devam ediyor gibi görünüyor. Kaydedilsin mi?';

  @override
  String get meetingDetectedDismiss => 'Yoksay';

  @override
  String get meetingAutoStopTitle =>
      'Bu toplantı bitmiş görünüyor. Kayıt durdurulsun mu?';

  @override
  String get meetingAutoStopStop => 'Durdur';

  @override
  String get meetingAutoStopKeep => 'Kaydı sürdür';

  @override
  String get meetingAutoDetect => 'Toplantıları otomatik algıla';

  @override
  String get meetingAutoDetectDescription =>
      'Takvimi ve konferans uygulamalarını izle; bir toplantı başladığında kayıt öner.';

  @override
  String get meetingsRecordingCrumb => 'Kaydediliyor…';

  @override
  String get meetingRecordTitleHint => 'Toplantı başlığı';

  @override
  String get meetingRecordTappingLabel => 'Dinlenen:';

  @override
  String get meetingRecordMic => 'Mikrofon';

  @override
  String get meetingRecordSystemAudio => 'Sistem sesi';

  @override
  String get meetingRecordPause => 'Duraklat';

  @override
  String get meetingRecordResume => 'Sürdür';

  @override
  String get meetingRecordStop => 'Durdur ve özetle';

  @override
  String get meetingRecordYourNotes => 'Notların';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Dinlerken yaz. Birkaç parça yeter — durdurduktan sonra ajan, transkripti kullanarak bunları genişletir.';

  @override
  String get meetingRecordLiveTranscript => 'Canlı transkript';

  @override
  String get meetingRecordDecoding => 'cihazda çözülüyor';

  @override
  String get meetingRecordListening =>
      'Dinleniyor… konuşma bir-iki saniye içinde burada görünür, Sen / Diğerleri olarak etiketlenir.';

  @override
  String get meetingRecordPausedHint =>
      'Duraklatıldı — sürdürünceye kadar ses yok sayılır.';

  @override
  String get meetingRecordNotActive => 'Aktif kayıt yok.';

  @override
  String get meetingHudRecording => 'kaydediliyor';

  @override
  String get meetingHudPaused => 'duraklatıldı';

  @override
  String get meetingHudOpen => 'Aç';

  @override
  String get meetingHudStop => 'Durdur';

  @override
  String get meetingToolbarPopOut => 'Ayır';

  @override
  String get meetingToolbarHoldToStop => 'Kaydı durdurmak için basılı tut';

  @override
  String get meetingToolbarSemanticLabel => 'Toplantı kaydı araç çubuğu';

  @override
  String get orchestrate => 'Orkestre et';

  @override
  String get messageFailed => 'Çalıştırma başarısız';

  @override
  String get turnLimitReached =>
      'Tur sınırında durduruldu — devam etmek için yanıtla';

  @override
  String get retried => 'Yeniden denendi';

  @override
  String replyingTo(String name) {
    return '$name yanıtlanıyor';
  }

  @override
  String get transcriptThinking => 'Düşünüyor…';

  @override
  String transcriptThoughtFor(String duration) {
    return '$duration düşündü';
  }

  @override
  String get transcriptStatusMakingEdits => 'Düzenlemeler yapılıyor…';

  @override
  String get transcriptStatusReadingFiles => 'Dosyalar okunuyor…';

  @override
  String get transcriptStatusSearching => 'Kod tabanı aranıyor…';

  @override
  String get transcriptStatusRunningCommands => 'Komutlar çalıştırılıyor…';

  @override
  String get transcriptStatusResponding => 'Yanıtlanıyor…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return '$tool çalıştırılıyor…';
  }

  @override
  String get transcriptInput => 'Girdi';

  @override
  String get transcriptOutput => 'Çıktı';

  @override
  String get transcriptErrorLabel => 'Hata';

  @override
  String get transcriptSandboxBlocked => 'Sandbox bir eylemi engelledi';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Tüm çıktıyı göster (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Tüm $count satırı göster';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'İlk $count satır gösteriliyor';
  }

  @override
  String get transcriptGrepNoMatches => 'Eşleşme yok';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches eşleşme',
      one: '1 eşleşme',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files dosya',
      one: '1 dosya',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Kişi $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Konuşmacıyı yeniden adlandır';

  @override
  String get meetingRenameSpeakerTitle => 'Konuşmacıyı yeniden adlandır';

  @override
  String get meetingSpeakerNameLabel => 'Ad';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Bu toplantının davetlilerinden';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Bu konuşmacının tüm bloklarına uygula';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Kapalıyken yalnızca seçili satır yeniden adlandırılır.';

  @override
  String get meetingLinkEvent => 'Etkinliğe bağla';

  @override
  String get meetingChangeEvent => 'Etkinliği değiştir';

  @override
  String get meetingLinkEventTitle => 'Takvim etkinliğine bağla';

  @override
  String get meetingLinkEventSearchHint => 'Etkinlik ara';

  @override
  String get meetingLinkEventEmpty => 'Yakında takvim etkinliği yok';

  @override
  String get meetingUnlinkEvent => 'Bağlantıyı kaldır';

  @override
  String get calendarLinkExistingMeeting => 'Mevcut toplantıya bağla';

  @override
  String get calendarLinkMeetingTitle => 'Toplantı bağla';

  @override
  String get calendarLinkMeetingSearchHint => 'Toplantı ara';

  @override
  String get calendarLinkMeetingEmpty => 'Bağlanacak toplantı yok';

  @override
  String get meetingRenameSpeakerFailed => 'Konuşmacı yeniden adlandırılamadı';

  @override
  String get calendarLinkUpdateFailed => 'Takvim bağlantısı güncellenemedi';

  @override
  String get rename => 'Yeniden adlandır';

  @override
  String get notNow => 'Şimdi değil';

  @override
  String get meetingSaveVoiceProfileTitle => 'Ses profili kaydedilsin mi?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return '$name kişisinin ses izini kaydederek gelecekteki toplantılarda otomatik tanınmasını sağla.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return '$name için ses profili kaydedildi';
  }

  @override
  String get meetingVoiceProfileSaveFailed => 'Ses profili kaydedilemedi';

  @override
  String get voiceProfilesSection => 'Ses profilleri';

  @override
  String get voiceProfilesDescription =>
      'Kaydedilen sesler gelecekteki toplantılarda otomatik tanınır.';

  @override
  String get voiceProfilesEmpty =>
      'Henüz kaydedilmiş ses yok. Bir toplantı dökümünde konuşmacıya ad verin, ardından \"Ses profilini kaydet\"i seçin.';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count örnek',
      one: '1 örnek',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Ses profilini yeniden adlandır';

  @override
  String get deleteVoiceProfileTitle => 'Ses profili silinsin mi?';

  @override
  String deleteVoiceProfileBody(String name) {
    return '$name tanınmasın mı? Kaydedilmiş ses izi kaldırılır. Geçmiş toplantılarda uygulanmış adlar korunur.';
  }

  @override
  String get connectedLabel => 'Bağlı';

  @override
  String get ideTabGeneral => 'Genel';

  @override
  String get ideTabExplorer => 'Gezgin';

  @override
  String get ideTabSourceControl => 'Kaynak denetimi';

  @override
  String get generalSectionTodos => 'Yapılacaklar';

  @override
  String get generalSectionGoals => 'Hedefler';

  @override
  String get goalRunStatusActive => 'Etkin';

  @override
  String get goalRunStatusPaused => 'Duraklatıldı';

  @override
  String get goalRunStatusCompleted => 'Tamamlandı';

  @override
  String get goalRunStatusFailed => 'Başarısız';

  @override
  String get goalRunStatusCancelled => 'İptal edildi';

  @override
  String get goalRunStatusBudgetExhausted => 'Bütçe tükendi';

  @override
  String get goalRunPause => 'Hedefi duraklat';

  @override
  String get goalRunResume => 'Hedefe devam et';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Devam et · tavanı $cap yap';
  }

  @override
  String get goalRunStop => 'Hedefi durdur';

  @override
  String get generalSectionAgents => 'Ajanlar';

  @override
  String get generalSectionTerminals => 'Terminaller';

  @override
  String get generalTodosEmpty => 'Henüz yapılacak yok';

  @override
  String agentsPanelStopChild(String title) {
    return '$title alt sohbetini durdur';
  }

  @override
  String get agentMessageKindQuestion => 'Soru';

  @override
  String get agentMessageKindAnswer => 'Yanıt';

  @override
  String get agentMessageKindProgress => 'İlerleme';

  @override
  String get agentMessageKindReport => 'Rapor';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return '$from sohbetinden $to sohbetine mesaj';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return '$title sohbetini aç';
  }

  @override
  String get generalTerminalsEmpty => 'Açık terminal yok';

  @override
  String get generalSectionBrowsers => 'Tarayıcılar';

  @override
  String get generalSectionComputers => 'Bilgisayarlar';

  @override
  String get generalBrowsersEmpty => 'Açık tarayıcı yok';

  @override
  String get generalComputersEmpty => 'Açık bilgisayar yok';

  @override
  String get generalSectionPhones => 'Telefonlar';

  @override
  String get generalPhonesEmpty => 'Açık telefon yok';

  @override
  String get pauseAgent => 'Ajanı duraklat';

  @override
  String get resumeAgent => 'Ajanı sürdür';

  @override
  String get agentCannotPause =>
      'Bu ajan duraklatılamaz — bunun yerine durdurun.';

  @override
  String get goalClear => 'Hedefi temizle';

  @override
  String get undoLabelGoalClear => 'hedefi temizle';

  @override
  String get todoStatusPending => 'Başlanmadı';

  @override
  String get todoStatusInProgress => 'Devam ediyor';

  @override
  String get todoStatusCompleted => 'Tamamlandı';

  @override
  String get reorderTodo => 'Yapılacakları yeniden sırala';

  @override
  String get focusTerminal => 'Terminale odaklan';

  @override
  String get focusMachine => 'Makineye odaklan';

  @override
  String get focusBrowser => 'Tarayıcıya odaklan';

  @override
  String get todoEditorTitle => 'Yapılacakları düzenle';

  @override
  String get todoEditorHint =>
      'Her satıra bir öğe. Bekleyen için - [ ], devam eden için - [~], tamamlanan için - [x] kullanın.';

  @override
  String get todoNeedsText => 'Komuttan sonra biraz metin ekleyin';

  @override
  String get todoNotFound => 'Eşleşen yapılacak yok';

  @override
  String get todoCleared => 'Yapılacaklar listesi temizlendi';

  @override
  String get todoNothingToCopy => 'Kopyalanacak bir şey yok';

  @override
  String todoAdded(String content) {
    return '\"$content\" eklendi';
  }

  @override
  String todoStarted(String content) {
    return '\"$content\" başlatıldı';
  }

  @override
  String todoCompleted(String content) {
    return '\"$content\" tamamlandı';
  }

  @override
  String todoRemoved(String content) {
    return '\"$content\" kaldırıldı';
  }

  @override
  String todoCopied(int count) {
    return '$count öğe kopyalandı';
  }

  @override
  String todoImported(int count) {
    return '$count öğe içe aktarıldı';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Bilinmeyen todo komutu \"$name\"';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Sekmeyi kapat';

  @override
  String get ideReopenClosedTab => 'Kapatılan sekmeyi yeniden aç';

  @override
  String get ideSplitEditor => 'Editörü böl';

  @override
  String get ideSplitRight => 'Sağa böl';

  @override
  String get ideSplitDown => 'Aşağı böl';

  @override
  String get ideSplitLeft => 'Sola böl';

  @override
  String get ideSplitUp => 'Yukarı böl';

  @override
  String get ideCloseGroup => 'Grubu kapat';

  @override
  String get ideCloseOthers => 'Diğerlerini kapat';

  @override
  String get ideCloseToRight => 'Sağdakileri kapat';

  @override
  String get ideCloseSaved => 'Kaydedilenleri kapat';

  @override
  String get ideCloseAll => 'Tümünü kapat';

  @override
  String get ideSplit => 'Böl';

  @override
  String get ideToggleSidebar => 'Kenar çubuğunu aç/kapat';

  @override
  String get ideNewTab => 'Editörü aç';

  @override
  String get ideNewTabMenu => 'Yeni sekme';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Kodu incele ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Değişiklikleri geri al';

  @override
  String get ideRevertUntracked => 'İzlenmeyen dosyalar geri alınamaz';

  @override
  String get ideRevertFailed =>
      'Dosyalar geri alınamadı. Sohbet çalışma ağacı kullanılamıyor olabilir.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '1 dosya',
    );
    return '$_temp0 geri alınamadı (izlenmeyen).';
  }

  @override
  String get ideSearchMatchCase => 'Büyük/küçük harf eşleştir';

  @override
  String get ideSearchWholeWord => 'Tam sözcük';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Arama filtreleri';

  @override
  String get ideSearchFilesToInclude => 'Dahil edilecek dosyalar';

  @override
  String get ideSearchFilesToExclude => 'Hariç tutulacak dosyalar';

  @override
  String get ideNoOpenTabs => 'Açık sekme yok — açmak için + kullanın';

  @override
  String get ideBrowserAddressHint => 'Adres girin veya arayın';

  @override
  String get ideSimpleWebBrowser => 'Basit web tarayıcısı';

  @override
  String get ideWebBrowser => 'Web tarayıcısı';

  @override
  String get ideBrowserEnterUrl =>
      'Gezinmeye başlamak için adres çubuğuna bir URL girin';

  @override
  String get ideCodeServer => 'Düzenleyici';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return '$fileName dosyasındaki değişiklikler kaydedilsin mi?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Kaydetmezseniz değişiklikleriniz kaybolur.';

  @override
  String get ideDontSave => 'Kaydetme';

  @override
  String get editorAutoSave => 'Otomatik kaydet';

  @override
  String get editorAutoSaveDescription =>
      'Gömülü düzenleyicideki değişiklikleri otomatik kaydet.';

  @override
  String get editorAutoSaveOff => 'Kapalı';

  @override
  String get editorAutoSaveAfterDelay => 'Bir gecikmeden sonra';

  @override
  String get editorAutoSaveOnFocusChange => 'Odak değişince';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server bu sunucuda kullanılamıyor';

  @override
  String get ideCodeServerUnavailableHint =>
      'Sunucu ana makinesine code-server (coder/code-server) kurun, ardından düzenleyiciyi yeniden açın.';

  @override
  String get ideCodeServerInstalling => 'Düzenleyici hazırlanıyor…';

  @override
  String get ideCodeServerOpenInBrowser => 'Düzenleyiciyi tarayıcıda aç';

  @override
  String get ideCodeServerError => 'Düzenleyici açılamadı';

  @override
  String get paneSuspendedCaption =>
      'Kaynak tasarrufu için askıya alındı — odaklanınca yeniden yüklenir';

  @override
  String get ideFolderLoadFailed => 'Bu klasör yüklenemedi';

  @override
  String get ideFileSearchFailed => 'Dosyalar aranamadı';

  @override
  String get ideSearchInFiles => 'Dosyalarda ara';

  @override
  String get ideNoContentMatches => 'Eşleşme yok';

  @override
  String get ideSourceControlCreatePr => 'Pull request oluştur';

  @override
  String get ideSourceControlNoChanges => 'Değişiklik yok';

  @override
  String get noReposInConversation => 'Bu konuşmada depo yok';

  @override
  String get ideSourceControlNoSpace =>
      'Değişikliklerini görmek için bir konuşma açın';

  @override
  String get ideFileLoading => 'Yükleniyor…';

  @override
  String get ideFileBinary => 'İkili dosya';

  @override
  String get mcpApprovalMode => 'Araç onayı';

  @override
  String get mcpApprovalModeDescription =>
      'Control Center’ın kendi araçlarından, MCP uç noktası üzerinden ya da ajanları tarafından çağrılan hangi işlemler sormadan çalışır. Okumalar her zaman izinlidir; daha yüksek seviyeler onay ister. Bir çalışmanın içindeki sunucular, o çalışmanın eylem politikasını izler.';

  @override
  String get mcpApprovalAlwaysAsk => 'Her zaman sor';

  @override
  String get mcpApprovalWrite => 'Yazmaları otomatik onayla';

  @override
  String get mcpApprovalYolo => 'Tümünü otomatik onayla';

  @override
  String get mcpReconnect => 'Yeniden bağlan';

  @override
  String get mcpStatusConnected => 'Bağlı';

  @override
  String get mcpStatusConnecting => 'Bağlanıyor…';

  @override
  String get mcpStatusNeedsAuth => 'Yetkilendirme gerekli';

  @override
  String get mcpStatusFailed => 'Başarısız';

  @override
  String get mcpStatusCircuitOpen => 'Duraklatıldı';

  @override
  String get mcpStatusDisabled => 'Devre dışı';

  @override
  String get providersAndModels => 'Sağlayıcılar ve modeller';

  @override
  String get providersAndModelsDescription =>
      'Yerleşik ajanın kullanabileceği tüm sağlayıcıları listeler — bir API anahtarı ayarlayın veya tarayıcınızla oturum açın, bağlı her sağlayıcının modellerini ve fiyatlarını görün ve bu çalışma alanının hangi sağlayıcıları kullanabileceğini yönetin.';

  @override
  String get syncNow => 'Şimdi senkronize et';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Senkronizasyon tamamlandı — $applied uygulandı, $failed başarısız';
  }

  @override
  String syncNowFailed(String error) {
    return 'Senkronizasyon başarısız: $error';
  }

  @override
  String get denied => 'Reddedildi';

  @override
  String get allowed => 'İzinli';

  @override
  String allowProviderSemantic(String provider) {
    return '$provider kullanımına izin ver';
  }

  @override
  String enabledViaEnv(String key) {
    return '$key ile etkin';
  }

  @override
  String costPerMillion(String input, String output) {
    return '1M başına $input / $output';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens bağlam';
  }

  @override
  String get subscriptionUsage => 'Abonelik kullanımı';

  @override
  String get subscriptionUsageUnavailable => 'Kullanılamıyor';

  @override
  String get subscriptionUsageExhausted => 'Kota doldu';

  @override
  String get subscriptionUsageSignInRequired => 'Yeniden oturum aç';

  @override
  String get subscriptionUsageSignInExpired =>
      'Oturum süresi doldu, sonraki çalışmada yenilenir';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '%$percent kullanıldı';
  }

  @override
  String resetsIn(String duration) {
    return '$duration içinde sıfırlanır';
  }

  @override
  String get feedbackHelpful => 'Bu yardımcı oldu';

  @override
  String get feedbackNotHelpful => 'Bu yardımcı olmadı';

  @override
  String get modeAgent => 'Ajan';

  @override
  String get modePlan => 'Plan';

  @override
  String get modeReview => 'İnceleme';

  @override
  String get modeOrchestrate => 'Orkestrasyon';

  @override
  String get modeAgentDescription =>
      'Görevin kendisi üzerinde çalışır: dosyaları okur, düzenler ve komutları çalıştırır.';

  @override
  String get modePlanDescription =>
      'Okur ve onayınız için bir plan önerir. Siz onaylayana kadar hiçbir şeyi değiştirmez.';

  @override
  String get modeReviewDescription =>
      'İşi gözden geçirir ve bulguları bildirir. Hiçbir şeyi değiştirmez.';

  @override
  String get modeOrchestrateDescription =>
      'İşi alt sohbetlere devreder ve onları gözetler. Kendisi dosya düzenleyemez veya komut çalıştıramaz.';

  @override
  String get editorTheme => 'Düzenleyici teması';

  @override
  String get editorThemeDescription =>
      'Gömülü diff ve düzenleyicinin IDE\'nizle uyumlu olması için bir VS Code renk teması içe aktarın.';

  @override
  String get editorThemePasteHint =>
      'Bir VS Code renk teması JSON dosyasının içeriğini yapıştırın';

  @override
  String get editorThemeImported => 'Tema içe aktarıldı';

  @override
  String get editorThemeInvalid =>
      'Bu geçerli bir VS Code teması gibi görünmüyor';

  @override
  String get importTheme => 'Temayı içe aktar';

  @override
  String get clearTheme => 'Temayı temizle';

  @override
  String get openInDiffViewer => 'Diff görüntüleyicide aç';

  @override
  String get shellCommand => 'Komut';

  @override
  String get shellOutput => 'Çıktı';

  @override
  String get revertToHere => 'Buraya geri al';

  @override
  String get revertConfirmBody =>
      'Bu noktadan sonraki iletileri gizleyip ajanın dosya değişikliklerini bu tura geri almak istiyor musunuz? Bu işlemi geri alabilirsiniz.';

  @override
  String get revert => 'Geri al';

  @override
  String get revertedToHere => 'Buraya geri alındı';

  @override
  String get nothingToRevert => 'Geri alınacak bir şey yok';

  @override
  String get undoRevert => 'Geri almayı geri al';

  @override
  String get revertUndone => 'Geri alma iptal edildi';

  @override
  String get systemBehavior => 'Sistem davranışı';

  @override
  String get keepAwakeTitle => 'Ajanlar çalışırken bilgisayarı uyanık tut';

  @override
  String get keepAwakeOnSubtitle =>
      'Bir ajan çalışırken bilgisayar uykuya geçmez';

  @override
  String get keepAwakeOffSubtitle =>
      'Bir ajan çalışırken bile bilgisayar uykuya geçebilir';

  @override
  String get spaces => 'Alanlar';

  @override
  String get spacesHomeDescription =>
      'Listeden bir alan seçin veya yeni bir tane oluşturun.';

  @override
  String get noSpacesYet => 'Henüz alan yok';

  @override
  String get newSpace => 'Yeni alan';

  @override
  String get spaceName => 'Alan adı';

  @override
  String get spaceReposHint => 'Dahil edilecek repolar';

  @override
  String get newSpaceFolder => 'Yeni klasör';

  @override
  String get folderName => 'Klasör adı';

  @override
  String get spaceFolderNone => 'Klasör yok';

  @override
  String get spaceFolderField => 'Klasör';

  @override
  String get renameSpaceFolder => 'Klasörü yeniden adlandır';

  @override
  String get deleteSpaceFolder => 'Klasörü sil';

  @override
  String get moveSpaceToFolder => 'Klasöre taşı';

  @override
  String get removeSpaceFromFolder => 'Klasörden çıkar';

  @override
  String get spaceFolderActions => 'Klasör işlemleri';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Alanları kalıcı olarak silmek, mesajlarını ve çalışma dizinlerini herkes için kaldırır. Bu işlem geri alınamaz.';

  @override
  String get deleteSpacesInFolder => 'Bu klasördeki alanları kalıcı olarak sil';

  @override
  String get deleteFolderAndSpaces => 'Klasörü ve alanları sil';

  @override
  String get keepSpacesInFolder =>
      'Aksi takdirde alanlar klasör dışında kalır.';

  @override
  String get noSpaceFoldersYet => 'Henüz klasör yok';

  @override
  String get spaceFolderPin => 'Klasörü sabitle';

  @override
  String get spaceFolderUnpin => 'Klasörün sabitlemesini kaldır';

  @override
  String get spaceFolderCustomize => 'Özelleştir…';

  @override
  String get spaceFolderCustomizeTitle => 'Klasörü özelleştir';

  @override
  String get spaceFolderIconKindIcon => 'Simge';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogram';

  @override
  String get spaceFolderEmojiHint => 'Bir emoji yazın veya yapıştırın';

  @override
  String get spaceFolderMonogramHint => 'Bir ila üç harf';

  @override
  String get spaceFolderRemoveIcon => 'Simgeyi kaldır';

  @override
  String get spaceFolderNoIconsMatch => 'Eşleşen simge yok';

  @override
  String get spaceFolderColor => 'Renk';

  @override
  String get spaceFolderColorNeutral => 'Varsayılan';

  @override
  String get spaceFolderColorRed => 'Kırmızı';

  @override
  String get spaceFolderColorOrange => 'Turuncu';

  @override
  String get spaceFolderColorAmber => 'Kehribar';

  @override
  String get spaceFolderColorGreen => 'Yeşil';

  @override
  String get spaceFolderColorTeal => 'Turkuaz';

  @override
  String get spaceFolderColorBlue => 'Mavi';

  @override
  String get spaceFolderColorPurple => 'Mor';

  @override
  String get spaceFolderColorPink => 'Pembe';

  @override
  String get spaceFolderPinnedTooltip => 'Sabitlendi';

  @override
  String get spaceFolderSharedTooltip => 'Paylaşıldı';

  @override
  String spaceFolderShareTitle(String name) {
    return '\"$name\" paylaş';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Siz paylaşana kadar özeldir. Paylaştığınız kişiler, depo erişimleri izin verdiği ölçüde içindeki alanları açabilir.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Bu çalışma alanındaki herkes bu klasörü görür';

  @override
  String get spaceFolderShareAddPerson => 'Kişi ekle';

  @override
  String get spaceFolderShareRole => 'Rol';

  @override
  String get sidebarMoveUp => 'Yukarı taşı';

  @override
  String get sidebarMoveDown => 'Aşağı taşı';

  @override
  String get spaceSortTooltip => 'Alanları sırala';

  @override
  String get spaceSortSection => 'Sıralama ölçütü';

  @override
  String get spaceSortLastUserMessage => 'Son kullanıcı mesajı';

  @override
  String get spaceSortCreatedAt => 'Oluşturulma tarihi';

  @override
  String get spaceSortManual => 'Elle';

  @override
  String get spaceFolderDenied => 'Bu klasörü değiştiremezsiniz.';

  @override
  String get spaceFolderLocked =>
      'Yalnızca bu klasörü düzenleyebilen veya alanı paylaşabilen biri, alanı klasörden çıkarabilir.';

  @override
  String get spaceFolderNeedsShare =>
      'Bu alanı taşımak, alanı kimin okuyabileceğini değiştirir. Bunu yalnızca alanı paylaşabilen biri yapabilir.';

  @override
  String get spaceFolderActionFailed => 'Klasör güncellenemedi.';

  @override
  String get ideSourceControl => 'Kaynak denetimi';

  @override
  String get stagedChanges => 'Hazırlanan değişiklikler';

  @override
  String get changes => 'Değişiklikler';

  @override
  String get stageFile => 'Hazırla';

  @override
  String get unstageFile => 'Hazırlamayı kaldır';

  @override
  String get stageAll => 'Tüm değişiklikleri stage et';

  @override
  String get unstageAll => 'Tümünü unstage et';

  @override
  String get stageChangesToCommit => 'Commit için değişiklikleri stage et';

  @override
  String get syncToPrHead => 'En son PR commit\'lerini çek';

  @override
  String get syncedToPrHead => 'En son PR commit\'leriyle senkronize';

  @override
  String get syncPrHeadDirty =>
      'Senkronize etmeden önce değişikliklerini commit et veya iptal et';

  @override
  String get syncPrHeadFailed => 'PR head ile senkronize edilemedi';

  @override
  String get spaceLabel => 'Çalışma alanı';

  @override
  String get keybindingNewSpace => 'Yeni çalışma alanı';

  @override
  String get jumpToLatest => 'En sona git';

  @override
  String get streaming => 'Yayınlanıyor';

  @override
  String get newMessages => 'Yeni';

  @override
  String get copyLink => 'Bağlantıyı kopyala';

  @override
  String get linkCopied => 'Bağlantı kopyalandı';

  @override
  String get agentResponding => 'Ajan yanıtlıyor';

  @override
  String get agentFinished => 'Ajan tamamlandı';

  @override
  String get providerSignOut => 'Oturumu kapat';

  @override
  String get providerWaitingForDeviceCode =>
      'Tarayıcıda kodu onaylaman bekleniyor…';

  @override
  String get providerDeviceCodeHint =>
      'Bu kodun tarayıcıda gösterilenle eşleştiğini kontrol et, sonra onayla.';

  @override
  String get providerPlanUsageLoading => 'Plan kullanımı kontrol ediliyor…';

  @override
  String get providerPlanUsageUnavailable =>
      'Bu plan kullanım bilgisi bildirmedi.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return '$provider API anahtarı kaldırılsın mı?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Kayıtlı anahtar silinir ve bir daha gösterilemez. Yeni bir tane yapıştırana kadar $provider modellerini kullanan ajanlar çalışmaz.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return '$provider kaldırılsın mı?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'Sağlayıcı ve kayıtlı anahtarı silinir. Modellerine sabitlenmiş ajanlar çalışmayı durdurur.';
  }

  @override
  String get providerApiKeyHint => 'API anahtarı yapıştır';

  @override
  String get providerApiKeyStoredHint =>
      'Eklemek için başka bir API anahtarı yapıştır';

  @override
  String get providerAddAnotherAccount => 'Başka bir hesap ekle';

  @override
  String get providerActiveBadge => 'Etkin';

  @override
  String get providerSignInExpired => 'Oturum süresi doldu';

  @override
  String get providerOauthAccountFallback => 'OAuth hesabı';

  @override
  String get providerApiKeyFallback => 'API anahtarı';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Bu kimlik bilgisi kaldırılsın mı?';

  @override
  String get providerSignOutAccountConfirmTitle => 'Bu hesaptan çıkılsın mı?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return '$provider kullanan ajanlar diğer anahtarlarına ve hesaplarına düşer. Hiçbiri kalmazsa, bir tane ekleyene kadar dururlar.';
  }

  @override
  String get providerBaseUrlHint => 'Temel URL (isteğe bağlı)';

  @override
  String get addProvider => 'Sağlayıcı ekle';

  @override
  String get noCustomProviders => 'Henüz özel sağlayıcı yok.';

  @override
  String get providerNameLabel => 'Ad';

  @override
  String get apiTypeLabel => 'API türü';

  @override
  String get providerBaseUrlLabel => 'Temel URL';

  @override
  String get providerApiKeyOptionalHint => 'API anahtarı (isteğe bağlı)';

  @override
  String get dialectOpenAiCompatible => 'OpenAI uyumlu';

  @override
  String get dialectAnthropicCompatible => 'Anthropic uyumlu';

  @override
  String get removeProviderTooltip => 'Sağlayıcıyı kaldır';

  @override
  String get providerLogInWithBrowser => 'Tarayıcıyla oturum aç';

  @override
  String providerLoginDialogTitle(String provider) {
    return '$provider oturumu aç';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Oturum açılamadı: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Tarayıcıda yetkilendirmen bekleniyor…';

  @override
  String get providerPasteCodeHint => 'Veya tarayıcıdaki kodu yapıştır';

  @override
  String get providerCompleteLogin => 'Tamamla';

  @override
  String get providerConnectedApiKey => 'API anahtarıyla bağlı';

  @override
  String get providerConnectedOauth => 'Bağlı';

  @override
  String providerConnectedAccount(String account) {
    return 'Bağlı · $account';
  }

  @override
  String get providerLocalReady => 'Yerel · hazır';

  @override
  String get providerNotConnected => 'Bağlı değil';

  @override
  String get preparingWorkspace => 'Çalışma alanı hazırlanıyor…';

  @override
  String provisioningRunningTasks(String repo) {
    return '$repo için worktree görevleri çalıştırılıyor…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return '$repo kopyalanıyor…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return '$repo içinde pull request alınıyor…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return '$agent ajanı kuruluyor…';
  }

  @override
  String get workspacePrepFailed => 'Çalışma alanı kurulumu başarısız';

  @override
  String get workspacePrepStopped => 'Çalışma alanı kurulumu durduruldu';

  @override
  String get stopWorkspacePrep => 'Hazırlamayı durdur';

  @override
  String get stopWorkspacePrepTooltip =>
      'Bu çalışma alanını hazırlamayı durdur';

  @override
  String get stopWorkspacePrepConfirm =>
      'Bu çalışma alanı hazırlığı durdurulsun mu? Süren kopyalama atılır — buradan yeniden başlatabilirsiniz.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count ileti hazır olunca gönderilecek';
  }

  @override
  String get membersNav => 'Üyeler';

  @override
  String get membersSettingsDescription =>
      'Bu çalışma alanına erişimi olan kişiler: üye listesi, davetler ve denetim kaydı';

  @override
  String get memberRosterLabel => 'Üye listesi';

  @override
  String get memberRepoAccessAction => 'Repo erişimi';

  @override
  String memberRepoAccessTitle(String name) {
    return '$name için repo erişimi';
  }

  @override
  String get roleOwner => 'Sahip';

  @override
  String get roleAdmin => 'Yönetici';

  @override
  String get roleMember => 'Üye';

  @override
  String get roleViewer => 'İzleyici';

  @override
  String get roleGuest => 'Misafir';

  @override
  String get removeMemberTitle => 'Üyeyi kaldır';

  @override
  String removeMemberConfirm(String name) {
    return '$name bu çalışma alanından kaldırılsın mı? Erişimleri hemen kesilir.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name $count belgenin tek sahibi. Bu belgeleri kimin devralacağını seçin.',
      one: '$name 1 belgenin tek sahibi. Bu belgeyi kimin devralacağını seçin.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Yeni sahip';

  @override
  String get removeMemberCheckFailed =>
      'Bu üyenin sahip olduğu içerik kontrol edilemedi.';

  @override
  String get transferOwnershipAction => 'Sahipliği devret';

  @override
  String get transferOwnershipTitle => 'Sahipliği devret';

  @override
  String transferOwnershipConfirm(String name) {
    return '$name bu çalışma alanının sahibi olsun mu? Siz yönetici olursunuz. Çalışma alanını silmek veya başka bir yöneticinin rolünü değiştirmek yalnızca sahibe aittir.';
  }

  @override
  String get transferOwnershipCta => 'Devret';

  @override
  String get auditTrailLabel => 'Yetkilendirme denetim kaydı';

  @override
  String get auditTrailDescription =>
      'Her izin ve red, hash zinciriyle bağlanır; değiştirilen veya silinen bir kayıt tespit edilebilir.';

  @override
  String get auditVerifyChain => 'Zinciri doğrula';

  @override
  String auditChainIntact(int count) {
    return 'Zincir sağlam — $count kayıt doğrulandı';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Zincir $seq kaydında kırık: $reason';
  }

  @override
  String get auditEmpty => 'Henüz karar kaydı yok.';

  @override
  String get auditDenied => 'Reddedildi';

  @override
  String get auditAllowed => 'İzin verildi';

  @override
  String auditOnBehalfOf(String user) {
    return '$user adına';
  }

  @override
  String get policyTemplatesLabel => 'İlke şablonları';

  @override
  String get policyTemplatesDescription =>
      'Bir başlangıç duruşu uygula veya birini çalışma alanları arasında taşı.';

  @override
  String get policyTemplateStrict => 'Katı';

  @override
  String get policyTemplateBalanced => 'Dengeli';

  @override
  String get policyTemplatePermissive => 'İzin verici';

  @override
  String get policyTemplateApply => 'Uygula';

  @override
  String policyTemplateApplied(int count) {
    return '$count kural uygulandı';
  }

  @override
  String get policyExport => 'Politikayı kopyala';

  @override
  String get policyExported => 'Politika panoya kopyalandı';

  @override
  String get policyImport => 'Politikayı yapıştır';

  @override
  String policyImported(int count) {
    return '$count kural içe aktarıldı';
  }

  @override
  String get approveAndRemember => '8 saatliğine onayla';

  @override
  String get approveAndRememberTooltip =>
      'Bu eylemi onaylar ve 8 saat boyunca bu alanda benzerlerini sormaz. Kendiliğinden sona erer.';

  @override
  String get unknownUserLabel => 'Bilinmeyen kullanıcı';

  @override
  String get inviteMember => 'Üye davet et';

  @override
  String get inviteRepoAccessHeader => 'Depo erişimi';

  @override
  String get inviteRepoAccessExplainer =>
      'Yalnızca işaretlediğiniz depolar, seçtiğiniz düzeyde davetliyle paylaşılır. Diğer her şey gizli kalır.';

  @override
  String get grantLevelRead => 'Okuma';

  @override
  String get grantLevelReview => 'İnceleme';

  @override
  String get grantLevelWrite => 'Yazma';

  @override
  String get inviteExpiryLabel => 'Sona erme';

  @override
  String get expiryOneDay => '1 gün';

  @override
  String get expirySevenDays => '7 gün';

  @override
  String get expiryThirtyDays => '30 gün';

  @override
  String get createInviteAction => 'Davet oluştur';

  @override
  String get inviteOneTimeCodeLabel => 'Tek kullanımlık kod';

  @override
  String get inviteCodeShownOnce =>
      'Bu kod yalnızca bir kez gösterilir — şimdi kopyalayın.';

  @override
  String get inviteLinkLabel => 'Davet bağlantısı';

  @override
  String get inviteRedeemHint =>
      'Kodu davetliyle paylaşın; davetli kodu sunucu URL’nizde kullanır.';

  @override
  String get inviteScanQr => 'Veya tarayarak kullanın';

  @override
  String get inviteLoopbackWarningTitle =>
      'Davet yerel bir adrese işaret ediyor';

  @override
  String get inviteLoopbackWarningBody =>
      'Diğer makinelerdeki işbirlikçiler bu sunucuya ulaşamaz. Bir tünel başlatın (Ayarlar → Entegrasyonlar → Bu sunucuyu paylaş) veya ağınıza bağlayın ki dışarıdaki kullanıcılar bağlanabilsin.';

  @override
  String get inviteStatusOpen => 'Açık';

  @override
  String get inviteStatusUsed => 'Kullanıldı';

  @override
  String get inviteStatusRevoked => 'İptal edildi';

  @override
  String get inviteStatusExpired => 'Süresi doldu';

  @override
  String inviteCreatedTime(String time) {
    return 'Oluşturuldu $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'süresi $date tarihinde dolar';
  }

  @override
  String get noActivityYet => 'Henüz etkinlik yok';

  @override
  String get couldNotLoadMembers => 'Üyeler yüklenemedi';

  @override
  String get couldNotLoadInvites => 'Davetler yüklenemedi';

  @override
  String get couldNotLoadActivity => 'Etkinlik yüklenemedi';

  @override
  String get yourDevices => 'Cihazlarınız';

  @override
  String get yourDevicesDescription =>
      'Bu sunucuda hesabınıza eşlenmiş istemciler.';

  @override
  String get noOwnDevices => 'Hesabınıza henüz eşlenmiş cihaz yok';

  @override
  String get renameDeviceTitle => 'Cihazı yeniden adlandır';

  @override
  String get revokeDeviceTitle => 'Cihazı iptal et';

  @override
  String revokeDeviceConfirm(String label) {
    return '$label iptal edilsin mi? Hemen bağlantısı kesilir ve bu sunucuya artık erişemez.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Eşlendi $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Son görülme $time';
  }

  @override
  String get deviceNeverSeen => 'Hiç bağlanmadı';

  @override
  String get deviceAwaitingApproval => 'Onay bekleniyor';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Görünen ad';

  @override
  String get emailLabel => 'E-posta';

  @override
  String get gitAuthorNameLabel => 'Git yazar adı';

  @override
  String get gitAuthorEmailLabel => 'Git yazar e-postası';

  @override
  String get profileSaved => 'Profil kaydedildi';

  @override
  String get presenceOnline => 'Çevrimiçi';

  @override
  String get presenceIdle => 'Boşta';

  @override
  String get presenceTyping => 'Yazıyor…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Kimler çevrimiçi';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Rahatsız etmeyin\'i aç';

  @override
  String get dndTooltipOff => 'Rahatsız etmeyin\'i kapat';

  @override
  String get startPresenting => 'Sunuma başla';

  @override
  String get stopPresenting => 'Sunumu durdur';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name sunum yapıyor';
  }

  @override
  String get spotlightLeave => 'Ayrıl';

  @override
  String typingIndicator(String name) {
    return '$name yazıyor…';
  }

  @override
  String get ideTabNotes => 'Notlar';

  @override
  String get ideSidebarAllViews => 'Tüm görünümler';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Tüm görünümler ($count gizli)';
  }

  @override
  String get ideSidebarPinView => 'Kenar çubuğuna sabitle';

  @override
  String get ideSidebarUnpinView => 'Kenar çubuğundan kaldır';

  @override
  String get notesEmptyHint =>
      'Bu konuşmayı devralan herkes için bir not ekle…';

  @override
  String get notesEditTooltip => 'Notu düzenle';

  @override
  String notesUpdatedBy(String name, String time) {
    return '$name güncelledi · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name düzenliyor';
  }

  @override
  String get notesSaveFailed => 'Not kaydedilemedi';

  @override
  String get reactionAddTooltip => 'Tepki ekle';

  @override
  String reactionToggleTooltip(String emoji) {
    return '$emoji ile tepki ver';
  }

  @override
  String get reactionThumbsUp => 'Başparmak yukarı';

  @override
  String get reactionThumbsDown => 'Başparmak aşağı';

  @override
  String get reactionLaugh => 'Kahkaha';

  @override
  String get reactionHooray => 'Yaşasın';

  @override
  String get reactionConfused => 'Kafası karışık';

  @override
  String get reactionHeart => 'Kalp';

  @override
  String get reactionRocket => 'Roket';

  @override
  String get reactionEyes => 'Gözler';

  @override
  String get commentReact => 'Tepki ver';

  @override
  String get commentResolveThread => 'Konuyu çöz';

  @override
  String get commentReopenThread => 'Konuyu yeniden aç';

  @override
  String get commentCopyLink => 'Yorum bağlantısını kopyala';

  @override
  String get commentCopyMarkdown => 'Markdown olarak kopyala';

  @override
  String get commentCopyThreadMarkdown => 'Konuyu Markdown olarak kopyala';

  @override
  String get commentCopyPrompt => 'İstem olarak kopyala';

  @override
  String get commentCopyThreadPrompt => 'Konuyu istem olarak kopyala';

  @override
  String get commentSendToAgent => 'Aracıya gönder';

  @override
  String get commentDelete => 'Yorumu sil';

  @override
  String get commentEdit => 'Yorumu düzenle';

  @override
  String get commentActions => 'Yorum eylemleri';

  @override
  String get commentDeleteTitle => 'Bu yorum silinsin mi?';

  @override
  String get commentDeleteBody => 'Çekme isteğinden kaldırılır.';

  @override
  String get commentSentToAgent => 'Aracıya gönderildi';

  @override
  String get commentSendFailed => 'Bu yorum bir aracıya gönderilemedi';

  @override
  String get commentDeleteFailed => 'Bu yorum silinemedi';

  @override
  String get autonomyDialLabel => 'Özerklik';

  @override
  String get autonomyProposeOnly => 'Yalnızca öner';

  @override
  String get autonomyActWithApproval => 'Onayla hareket et';

  @override
  String get autonomyActFreely => 'Serbest hareket et';

  @override
  String get autonomyDefaultOption => 'Varsayılan';

  @override
  String get checkerLabel => 'Denetleyici';

  @override
  String get checkerNone => 'Yok';

  @override
  String get checkerCaption =>
      'Denetleyici, diğer ajanların tamamlanan çalıştırmalarını inceler.';

  @override
  String get takeoverTooltip => 'Çalışma ağacını devral';

  @override
  String get takeoverBannerSelf => 'Bu konuşmanın çalışma ağacını devraldınız';

  @override
  String takeoverBannerOther(String name) {
    return '$name bu konuşmanın çalışma ağacını devraldı';
  }

  @override
  String get handBackButton => 'Geri ver';

  @override
  String get handBackDialogTitle => 'Çalışma ağacını geri ver';

  @override
  String get handBackDialogNoteHint => 'Ajan için isteğe bağlı not…';

  @override
  String takeoverFailed(String message) {
    return 'Devralınamadı: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Geri verilemedi: $message';
  }

  @override
  String get planReject => 'Reddet';

  @override
  String get recentLabel => 'Son';

  @override
  String get cheatSheetTitle => 'Klavye kısayolları';

  @override
  String get cheatSheetGlobal => 'Genel';

  @override
  String get cheatSheetThisScreen => 'Bu ekran';

  @override
  String get cheatSheetReservedInBrowser => 'Tarayıcıya ayrılmış';

  @override
  String get keybindingCheatSheet => 'Klavye kısayolları';

  @override
  String get keybindingUndo => 'Geri al';

  @override
  String get keybindingRedo => 'Yinele';

  @override
  String get undone => 'Geri alındı';

  @override
  String get redone => 'Yinelendi';

  @override
  String get undoFailed => 'Geri alınamadı';

  @override
  String get undoLabelTicketEdit => 'bilet düzenlemesi';

  @override
  String get undoLabelMessageEdit => 'mesaj düzenlemesi';

  @override
  String get undoLabelTodoStatus => 'todo durumu';

  @override
  String get inboxTitle => 'Gelen kutusu';

  @override
  String get inboxReview => 'İnceleme';

  @override
  String get inboxOpen => 'Açık';

  @override
  String get inboxAllCaughtUp => 'Hepsi tamamlandı';

  @override
  String get inboxGitHubDownTitle => 'GitHub kapalı olabilir';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub $status bildiriyor, bu yüzden pull request\'ler tamamlanmış değil, listede eksik olabilir.';
  }

  @override
  String get inboxGitHubIdentityTitle => 'GitHub hesabın doğrulanamadı';

  @override
  String get inboxGitHubIdentityBody =>
      'Gelen kutusu GitHub\'daki kimliğine göre sıralanır. Bu yüklenene kadar boş kalır, seni bekleyen pull request\'ler olsa bile.';

  @override
  String get inboxSeverityBlocking => 'Engellendi';

  @override
  String get inboxSeverityWaiting => 'Bekliyor';

  @override
  String get inboxSeverityInfo => 'Bilgi';

  @override
  String get inboxSyncFailed => 'Eşitleme başarısız';

  @override
  String get inboxNeedsYourAttention => 'Dikkatin gerekiyor';

  @override
  String get inboxSectionNeedsYourReview => 'İncelemen gerekiyor';

  @override
  String get inboxSectionReturnedToYou => 'Sana iade edildi';

  @override
  String get inboxSectionApproved => 'Onaylandı';

  @override
  String get inboxSectionDrafts => 'Taslaklar';

  @override
  String get inboxSectionWaitingForReviewers => 'İnceleyenler bekleniyor';

  @override
  String get inboxSectionMergingAndMerged =>
      'Birleştiriliyor ve yakın zamanda birleştirilenler';

  @override
  String get inboxSectionWaitingForAuthor => 'Yazar bekleniyor';

  @override
  String get inboxColumnTitle => 'Başlık';

  @override
  String get inboxColumnChanges => 'Değişiklikler';

  @override
  String get inboxColumnUpdated => 'Güncellendi';

  @override
  String get inboxReviewApproved => 'Onaylandı';

  @override
  String get inboxReviewChangesRequested => 'Değişiklik istendi';

  @override
  String get inboxHeroSubtitle =>
      'Seni ilgilendiren her pull request, sıradaki adıma göre sıralanır.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request incelemeni bekliyor',
      one: '1 pull request incelemeni bekliyor',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sana iade edildi',
      one: '1 sana iade edildi',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Değişiklik kaydedilemedi ve geri alındı';

  @override
  String get offlinePendingLabel => 'bekliyor';

  @override
  String get offlineSyncingLabel => 'eşitleniyor';

  @override
  String get copyLinkLabel => 'Bu sayfanın bağlantısını kopyala';

  @override
  String get agentsSectionLabel => 'Ajanlar';

  @override
  String get fleetWorkersTitle => 'İşçiler';

  @override
  String get fleetWorkersSubtitle => 'İş çalıştırabilecek makineler';

  @override
  String get fleetJobsTitle => 'İşler';

  @override
  String get fleetJobsSubtitle => 'Filoya dağıtılan işler';

  @override
  String get fleetNoWorkers =>
      'Henüz işçi yok — `cc_worker --server <url>` çalıştıran ikinci bir makine filoya katılır.';

  @override
  String get fleetNoJobs => 'İş yok.';

  @override
  String get fleetError => 'Filo yüklenemedi';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çekirdek',
      one: '1 çekirdek',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Henüz heartbeat yok';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Son hata: $error';
  }

  @override
  String get fleetDrain => 'Boşalt';

  @override
  String get fleetResume => 'Sürdür';

  @override
  String get fleetRevoke => 'İptal et';

  @override
  String get fleetRemove => 'Kaldır';

  @override
  String get fleetRevokeTitle => 'İşçi iptal edilsin mi?';

  @override
  String fleetRevokeBody(String name) {
    return '$name iptal edilsin mi? Oturumu sonlanır ve aktif işler yeniden atanır.';
  }

  @override
  String get fleetRemoveTitle => 'İşçi kaldırılsın mı?';

  @override
  String fleetRemoveBody(String name) {
    return '$name filodan kaldırılsın mı? Kaydı silinir.';
  }

  @override
  String get fleetActionFailed => 'İşlem başarısız';

  @override
  String get fleetJobUnassigned => 'Atanmamış';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max deneme';
  }

  @override
  String get fleetPlacementReasons => 'Yerleştirme kararları';

  @override
  String get fleetNoPlacements => 'Henüz yerleştirme kararı yok.';

  @override
  String get fleetStatusOnline => 'Çevrimiçi';

  @override
  String get fleetStatusDraining => 'Boşaltılıyor';

  @override
  String get fleetStatusOffline => 'Çevrimdışı';

  @override
  String get fleetStatusIncompatible => 'Uyumsuz';

  @override
  String get fleetStatusRevoked => 'İptal edildi';

  @override
  String get fleetJobStatusQueued => 'Kuyrukta';

  @override
  String get fleetJobStatusRunning => 'Çalışıyor';

  @override
  String get fleetJobStatusSucceeded => 'Başarılı';

  @override
  String get fleetJobStatusFailed => 'Başarısız';

  @override
  String get fleetJobStatusCancelled => 'İptal edildi';

  @override
  String get evalsNoSuites => 'Henüz eval paketi yok.';

  @override
  String get evalsError => 'Eval\'ler yüklenemedi';

  @override
  String get evalsStarterBadge => 'Başlangıç';

  @override
  String evalsDefaultBatch(int count) {
    return '$count öğelik varsayılan batch';
  }

  @override
  String get evalsRecentRuns => 'Son çalıştırmalar';

  @override
  String get evalsNoRuns => 'Henüz çalıştırma yok.';

  @override
  String get evalsPassRate => 'Geçme oranı';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return '$who tarafından';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Eval bitti — $rate geçti';
  }

  @override
  String get evalsRunFailed => 'Paket çalıştırılamadı';

  @override
  String get evalsRun => 'Çalıştır';

  @override
  String get evalsStatusQueued => 'Kuyrukta';

  @override
  String get evalsStatusRunning => 'Çalışıyor';

  @override
  String get evalsStatusPassed => 'Geçti';

  @override
  String get evalsStatusFailed => 'Başarısız';

  @override
  String get bannerCalendarReconnect => 'Yeniden bağlan';

  @override
  String get bannerView => 'Görüntüle';

  @override
  String get soundscapeTitle => 'Ses manzaraları';

  @override
  String get soundscapePlay => 'Oynat';

  @override
  String get soundscapePause => 'Duraklat';

  @override
  String get soundscapeMoodLabel => 'Ruh hali';

  @override
  String get soundscapeMoodFocus => 'Odak';

  @override
  String get soundscapeMoodRelax => 'Rahatla';

  @override
  String get soundscapeMoodSleep => 'Uyku';

  @override
  String get soundscapeMoodRise => 'Yükseliş';

  @override
  String get soundscapeVolumeLabel => 'Ses';

  @override
  String get soundscapeTuneLabel => 'Ton';

  @override
  String get soundscapeTuneMellow => 'Yumuşak';

  @override
  String get soundscapeTuneBright => 'Parlak';

  @override
  String get soundscapeTuneEnergetic => 'Enerjik';

  @override
  String get soundscapeTuneSpacy => 'Uzaysı';

  @override
  String get soundscapeTuneResetHint => 'Sıfırlamak için iki kez dokun';

  @override
  String get soundscapeSceneLabel => 'Şimdi çalıyor';

  @override
  String get soundscapeSceneLoading => 'Ortam ayarlanıyor…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Konum';

  @override
  String get soundscapeLocationDetecting => 'Konum algılanıyor…';

  @override
  String get soundscapeLocationAutoNote => 'Konum bu cihazdan gelir.';

  @override
  String get soundscapeRefreshWeather => 'Hava durumunu yenile';

  @override
  String get soundscapeAutoStartLabel => 'Odak moduyla başlat';

  @override
  String get soundscapeAutoStartDescription =>
      'Odak oturumu başlattığında bir ses manzarasını otomatik olarak çal.';

  @override
  String get soundscapeReturnToApp => 'Uygulamaya dön';

  @override
  String get soundscapePopOut => 'Oynatıcıyı ayır';

  @override
  String get discussion => 'Tartışma';

  @override
  String get chat => 'Sohbet';

  @override
  String get saving => 'Kaydediliyor…';

  @override
  String get saved => 'Kaydedildi';

  @override
  String get saveFailed => 'Kaydedilemedi';

  @override
  String get commitAndPush => 'Commit ve push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (amend)';

  @override
  String get commitAndSync => 'Commit ve senkronize et';

  @override
  String get scmSyncChanges => 'Değişiklikleri eşitle';

  @override
  String get scmPublishBranch => 'Dalı yayımla';

  @override
  String get scmSyncFailed => 'Eşitleme başarısız';

  @override
  String get scmSyncDirty =>
      'Eşitlemeden önce değişiklikleri commit edin veya geri alın';

  @override
  String get scmSynced => 'Eşitlendi';

  @override
  String get scmPushRefused => 'Push reddedildi';

  @override
  String get scmPulledPushRefused => 'Çekildi, ama push reddedildi';

  @override
  String get scmPushRefusedHint =>
      'Uzak taraf veya bir kanca güncellemeyi reddetti';

  @override
  String get scmSelectBranch => 'Çıkış yapılacak dalı seç';

  @override
  String get scmCreateBranch => 'Yeni dal oluştur…';

  @override
  String get scmCreateBranchFrom => 'Şuradan yeni dal oluştur…';

  @override
  String get scmCheckoutDetached => 'Ayrık çıkış…';

  @override
  String get scmBranchName => 'Dal adı';

  @override
  String get scmCreateBranchTitle => 'Dal oluştur';

  @override
  String scmFromRef(String ref) {
    return '⁨$ref⁩ konumundan';
  }

  @override
  String get scmCheckoutFailed => 'Dal değiştirilemedi';

  @override
  String get scmCheckoutDirty =>
      'Dal değiştirmeden önce değişiklikleri işle veya vazgeç';

  @override
  String scmSwitchedToBranch(String branch) {
    return '⁨$branch⁩ dalına geçildi';
  }

  @override
  String scmDetachedAt(String ref) {
    return '⁨$ref⁩ konumunda ayrık';
  }

  @override
  String get scmDetachedHead => 'Ayrık HEAD';

  @override
  String get scmNoBranches => 'Eşleşen dal yok';

  @override
  String get scmBranches => 'Dallar';

  @override
  String get scmRemoteBranches => 'Uzak dallar';

  @override
  String get scmTags => 'Etiketler';

  @override
  String get scmPickStartPoint => 'Bir başlangıç noktası seç';

  @override
  String get scmSwitchBranch => 'Dal değiştir';

  @override
  String get scmPullConflictTitle => 'Çekme çakışma yaratır';

  @override
  String scmPullConflictBody(int count, String branch) {
    return '⁨$branch⁩ üzerine $count işleme çekmek bu kopyadaki işle çakışır.';
  }

  @override
  String get scmAskAi => 'Yapay zekâya sor';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return '⁨$repo⁩ içinde ⁨$branch⁩ dalını çek. Upstream\'in $count işlem gerisindedir ve çekme yerel işle çakışır. Çakışmaları çöz ve çekmeyi bitir.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'İleti ($shortcut ile “$branch” üzerinde commit)';
  }

  @override
  String get committed => 'Commit edildi';

  @override
  String get commitAmended => 'Commit amend edildi';

  @override
  String get commitFailed => 'Commit başarısız';

  @override
  String get moreCommitActions => 'Diğer commit işlemleri';

  @override
  String get sourceControl => 'Kaynak denetimi';

  @override
  String get openInEditor => 'Düzenleyicide aç';

  @override
  String get regexTesterTitle => 'Düzenli ifadeyi dene';

  @override
  String get regexTesterHint => 'Bir örnek yazın';

  @override
  String get regexMatch => 'Eşleşme';

  @override
  String get regexNoMatch => 'Eşleşme yok';

  @override
  String get regexInvalidPattern => 'Geçersiz desen';

  @override
  String get symbolLookupNone => 'Dizinde veya bu pull request’te tanım yok';

  @override
  String get symbolLookupInDiff => 'Bu pull request’te bulundu';

  @override
  String get symbolLookupFromBase =>
      'Temel checkout\'tan — bu PR\'nin worktree\'si henüz indekslenmedi';

  @override
  String get symbolImplementations => 'Uygulamalar';

  @override
  String symbolCallersCount(int count) {
    return '$count çağıran';
  }

  @override
  String get commitMessageHint => 'Commit mesajı';

  @override
  String get pushedToPr => 'PR’a push edildi';

  @override
  String get pushFailed => 'Push başarısız';

  @override
  String get reviewFindings => 'Bulgular';

  @override
  String get treeLabel => 'Ağaç';

  @override
  String get diffViewSettings => 'Diff görünümü ayarları';

  @override
  String get splitViewLabel => 'Bölünmüş';

  @override
  String get unifiedViewLabel => 'Birleşik';

  @override
  String get wrapLines => 'Satırları kaydır';

  @override
  String get shiftClickSelectRange => 'Aralık seçmek için Shift-tıkla';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '1 dosya',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Küçük PR — $files, inceleme ~$minutes dk';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Orta PR — $files, inceleme için ~$minutes dk ayır';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Büyük PR — $files, incelemeden önce bölmeyi düşün';
  }

  @override
  String get searchInFiles => 'Dosyalarda ara';

  @override
  String get showFileList => 'Dosya listesini göster';

  @override
  String get searchInFilesHintField => 'Dosyalarda ara…';

  @override
  String get searchInFilesHint => 'Pull request dosyalarında ara';

  @override
  String get searchInWholeRepo => 'Tüm depoda ara';

  @override
  String get searchInThisPullRequest => 'Bu pull request içinde ara';

  @override
  String get searchNoResults => 'Sonuç bulunamadı';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonuç',
      one: '1 sonuç',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files dosyada',
      one: '1 dosyada',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardChangesTitle => 'Değişiklikler atılsın mı?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '1 dosya',
    );
    return '$_temp0 HEAD’e atılsın mı? Bu işlem geri alınamaz.';
  }

  @override
  String get discardAll => 'Tümünü at';

  @override
  String get discardFailed => 'Değişiklikler atılamadı';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '1 dosya',
    );
    return '$_temp0 atıldı';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted dosya',
      one: '1 dosya',
    );
    return '$_temp0 atıldı; $skipped atlandı (izlenmeyen)';
  }

  @override
  String get prWorktreeUnavailable => 'Çalışma alanı hazır değil';

  @override
  String get prWorktreeUnavailableHint =>
      'Pull request dosyaları hazırlanamadı. Yeniden denemek için pull request’i yeniden aç.';

  @override
  String get timestampRelativeLabel => 'Göreli';

  @override
  String get timestampRawLabel => 'Zaman damgası';

  @override
  String get previewDeployment => 'Önizleme dağıtımı';

  @override
  String previewDeploymentTab(String site) {
    return 'Önizleme: $site';
  }

  @override
  String get askForReview => 'İnceleme iste…';

  @override
  String get closePrsConfirmTitle => 'Pull request’ler kapatılsın mı?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request kapatılsın mı?',
      one: '1 pull request kapatılsın mı?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request kapatıldı',
      one: '1 pull request kapatıldı',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request atandı',
      one: '1 pull request atandı',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request için inceleme istendi',
      one: '1 pull request için inceleme istendi',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count işlem başarısız',
      one: '1 işlem başarısız',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diyagram';

  @override
  String get diagramViewSource => 'Kaynağı göster';

  @override
  String get diagramHideSource => 'Kaynağı gizle';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Diyagram önizlemesi kullanılamıyor ($reason)';
  }

  @override
  String get planUnavailable => 'Plan kullanılamıyor';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adım',
      one: '1 adım',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Onayla ve çalıştır';

  @override
  String get planStatusProposed => 'Plan';

  @override
  String get planStatusApproved => 'Plan onaylandı';

  @override
  String get planStatusRejected => 'Plan reddedildi';

  @override
  String get planStatusSuperseded => 'Plan geçersiz kılındı';

  @override
  String planRevisionLabel(int revision) {
    return 'Revizyon $revision';
  }

  @override
  String get planOpen => 'Planı aç';

  @override
  String get planTabTitle => 'Plan';

  @override
  String get planRefineTitle => 'Planda ince ayar yap';

  @override
  String get planRefineHint => 'Neyin değişmesi gerekiyor?';

  @override
  String get planRejectTitle => 'Planı reddet';

  @override
  String get planRejectReasonHint => 'Neden? (isteğe bağlı)';

  @override
  String get planStepsHeading => 'Adımlar';

  @override
  String get planClarificationsHeading => 'Açıklığa kavuşturulacak konular';

  @override
  String planDependsOn(String steps) {
    return 'Bağlı olduğu adımlar: $steps';
  }

  @override
  String get modeDegraded => 'Kısıtlı';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return '$adapter üzerindeki $mode modu yalnızca sandbox\'a dayanır; ajanın kendi dosya araçları denetlenmez.';
  }

  @override
  String get artifactUnavailable => 'Artifakt kullanılamıyor';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revizyon';
  }

  @override
  String get artifactShowMore => 'Daha fazla göster';

  @override
  String get artifactShowLess => 'Daha az göster';

  @override
  String get artifactCopy => 'Kopyala';

  @override
  String get artifactCopied => 'Artifakt kopyalandı';

  @override
  String get artifactsTabLabel => 'Artifaktlar';

  @override
  String get ideTabMemory => 'Bellek';

  @override
  String get spaceMemoryEmptyTitle => 'Bu alanın henüz belleği yok';

  @override
  String get spaceMemoryEmptyBody =>
      'Bu alandaki her çalıştırma başlamadan önce belleğini okur. Kararları, kuralları ve şeylerin nerede olduğunu yazın; önemli bilet ve belgeleri ekleyin.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Bu alandaki her çalıştırma başlamadan önce belleğini okur. Henüz kimse yazmadı.';

  @override
  String get spaceMemoryWrite => 'Bellek yaz';

  @override
  String get spaceMemoryEdit => 'Düzenle';

  @override
  String get spaceMemoryEditorHint =>
      'Kararlar, kurallar, şeylerin yeri, açık sorular…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return '$name tarafından güncellendi $time';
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
      other: '$countString / $limitString karakter',
      one: '$countString / 1 karakter',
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
          'Sınırın $overString karakter üzerinde. Belleği kısa tutun; daha uzun içerik için bir belge ekleyin.',
      one:
          'Sınırın 1 karakter üzerinde. Belleği kısa tutun; daha uzun içerik için bir belge ekleyin.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Bu belleği okuyabilirsiniz ama değiştiremezsiniz.';

  @override
  String get spaceMemoryConflictTitle => 'Bellek siz düzenlerken değişti';

  @override
  String get spaceMemoryConflictBody =>
      'Kaydedilmiş sürümü taslağınızla karşılaştırın, sonra kaydedilmiş sürümü yükleyin ya da taslağınızı onun üzerine kaydedin.';

  @override
  String get spaceMemoryConflictLatest => 'Kaydedilmiş sürüm';

  @override
  String get spaceMemoryConflictDraft => 'Taslağınız';

  @override
  String get spaceMemoryConflictReload => 'Kaydedilmiş sürümü yükle';

  @override
  String get spaceMemoryConflictOverwrite => 'Taslağımı onun üzerine kaydet';

  @override
  String get spaceMemoryAttachmentsTitle => 'Eklenenler';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$limitString içinden $countString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Bu alandaki her çalıştırmanın bilmesi gereken bilet ve belgeleri ekleyin.';

  @override
  String get spaceMemoryAttach => 'Ekle';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Bellek en fazla $limitString ek tutabilir. Yenisini eklemek için birini kaldırın.',
      one:
          'Bellek en fazla 1 ek tutabilir. Yenisini eklemek için onu kaldırın.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Sizin için okunamıyor';

  @override
  String get spaceMemoryAttachmentMissing => 'Silinmiş ya da çöp kutusunda';

  @override
  String get spaceMemoryKindTicket => 'Bilet';

  @override
  String get spaceMemoryKindDocument => 'Belge';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Alan belleğine ekle';

  @override
  String get spaceMemoryPickerSearch => 'Bilet ve belgelerde ara';

  @override
  String get spaceMemoryPickerTickets => 'Biletler';

  @override
  String get spaceMemoryPickerDocuments => 'Belgeler';

  @override
  String get spaceMemoryPickerNoMatches => 'Eşleşen yok';

  @override
  String get spaceMemoryPickerAttached => 'Eklendi';

  @override
  String get spaceMemoryRefusalConflict =>
      'Bellek, açtığınızdan beri değişti. Kaydedilmiş sürümü yükleyip yeniden deneyin.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Bellek çok uzun. Kısa tutun; daha uzun içerik için bir belge ekleyin.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Bellek zaten tutabileceği kadar ek içeriyor. Önce birini kaldırın.';

  @override
  String get artifactsEmptyTitle => 'Henüz artifakt yok';

  @override
  String get artifactsEmptyBody =>
      'Bir ajan buraya tablo, grafik veya diyagram yayınladığında listede görünür.';

  @override
  String get artifactRevisionPickerLabel => 'Revizyon';

  @override
  String get artifactRestoreRevision => 'Bu revizyonu geri yükle';

  @override
  String get artifactOpenInTab => 'Sekmede aç';

  @override
  String get artifactTitleFallback => 'Artifakt';

  @override
  String get providerGenerationLabel => 'Oluşturma varsayılanları';

  @override
  String get providerGenerationHint =>
      'Uç noktanın kendi varsayılanını kullanmak için alanı boş bırakın. Modeller kendi çıktı tavanlarını ve örnekleme tariflerini yayınlar; başka değerlerle sunmak kaliteyi düşürebilir.';

  @override
  String get providerMaxTokensLabel => 'En fazla çıktı token\'ı';

  @override
  String get addModel => 'Model ekle';

  @override
  String get modelListTitle => 'Model listesi';

  @override
  String get railProvidersGroup => 'Sağlayıcılar';

  @override
  String get railCustomProvidersGroup => 'Özel sağlayıcılar';

  @override
  String get editModelSettings => 'Model ayarlarını düzenle';

  @override
  String get modelIdLabel => 'Model kimliği';

  @override
  String get modelIdImmutableHint =>
      'Uç noktanın sunduğu kimlik; listelendikten sonra değiştirilemez.';

  @override
  String get contextWindowLabel => 'Bağlam penceresi';

  @override
  String get inputTypesLabel => 'Girdi türleri';

  @override
  String get outputTypesLabel => 'Çıktı türleri';

  @override
  String get modalityText => 'Metin';

  @override
  String get modalityImage => 'Görüntü';

  @override
  String get modalityAudio => 'Ses';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Otomatiğe sıfırla';

  @override
  String get modelOverrideEdited => 'Düzenlendi';

  @override
  String get manualModelBadge => 'Elle eklendi';

  @override
  String get modelIdRequired => 'Bir model kimliği girin.';

  @override
  String get modelTokensInvalid => 'Pozitif tam sayı bir token sayısı girin.';

  @override
  String get removeModelAction => 'Modeli kaldır';

  @override
  String removeModelConfirmTitle(String model) {
    return '$model kaldırılsın mı?';
  }

  @override
  String get removeModelConfirmBody =>
      'Model listeden çıkar ve ona sabitlenmiş ajanlar çalışmayı durdurur. Sağlayıcı etkilenmez.';

  @override
  String get addModelProviderTitle => 'Model sağlayıcısı ekle';

  @override
  String get addModelProviderDescription =>
      'Özel bir API uç noktası ve modellerini yapılandırın.';

  @override
  String get modelListEmptyHint =>
      'Yapılandırılmış model yok. Sohbette kullanmak için bir model ekleyin.';

  @override
  String get addProviderModelsHint =>
      'Uç nokta yanıt verdiğinde modeller canlı çekilir. Yalnızca kendi listesini veremiyorsa elle ekleyin.';

  @override
  String get providerTemperatureLabel => 'Sıcaklık';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Üretim varsayılanları kaydedildi';

  @override
  String get providerGenerationInvalid =>
      'Değerleri kontrol edin: en fazla çıktı token’ı ve top-k pozitif olmalı, sıcaklık 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Geçersiz kılındı';

  @override
  String get branchNotPushed => 'gönderilmedi';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch” yalnızca bu konuşmada var';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub bu dalı hiç görmedi, bu yüzden bir pull request henüz onu kullanamaz. Yayınlamak, çalışma ağacındaki mevcut commit’leri gönderir — commit edilmemiş değişiklikler olduğu gibi kalır.';

  @override
  String get publishBranch => 'Dalı yayınla';

  @override
  String branchPublished(String branch) {
    return '“$branch” origin’e yayınlandı';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Dal yayınlandı. $count commit edilmemiş değişiklik dahil edilmedi.';
  }

  @override
  String get composePrLoadingBranches => 'GitHub’dan dallar yükleniyor…';

  @override
  String get composePrBranchesFailed =>
      'GitHub’dan dallar yüklenemedi. Bir dal adı yazın veya GitHub bağlantısını kontrol edin.';

  @override
  String get composePrSubtitleFromSpace =>
      'Bu konuşmanın dalından — GitHub henüz görmediyse önce yayınlayın';

  @override
  String get obsTabInsights => 'İçgörüler';

  @override
  String get obsTabLive => 'Canlı';

  @override
  String get obsTabQuality => 'Kalite';

  @override
  String get obsTabUsage => 'Kullanım';

  @override
  String get obsUsageTotalTokens => 'Toplam token';

  @override
  String get obsUsagePeakTokens => 'Tepe token';

  @override
  String get obsUsageLongestSession => 'En uzun oturum';

  @override
  String get obsUsageCurrentStreak => 'Mevcut seri';

  @override
  String get obsUsageLongestStreak => 'En uzun seri';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: '1 gün',
      zero: '0 gün',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Token etkinliği';

  @override
  String get obsUsageActivityModeLabel => 'Token etkinliği modu';

  @override
  String get obsUsageModeDaily => 'Günlük';

  @override
  String get obsUsageModeWeekly => 'Haftalık';

  @override
  String get obsUsageModeCumulative => 'Kümülatif';

  @override
  String get obsUsageTimeRange => 'Zaman aralığı';

  @override
  String get obsUsageTrendTitle => 'Günlük token eğilimi';

  @override
  String get obsUsageModelUsage => 'Model kullanımı';

  @override
  String get obsUsageTokensLabel => 'token';

  @override
  String get obsUsageNoActivity => 'Henüz token kullanımı kaydedilmedi';

  @override
  String get obsUsageOtherModels => 'Diğer';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens token';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return '$start ile $end arasındaki token etkinliği. $activeDays aktif gün. En yoğun gün $peak token.';
  }

  @override
  String get obsScreenSubtitle =>
      'Canlı ajan denetimi, maliyet atfı, kotalar ve kalite sinyalleri';

  @override
  String get obsRangeLast24h => 'Son 24 saat';

  @override
  String get obsRangeLast7d => 'Son 7 gün';

  @override
  String get obsRangeLast30d => 'Son 30 gün';

  @override
  String get obsRangeAll => 'Tüm zamanlar';

  @override
  String get obsAddFilter => 'Filtre ekle';

  @override
  String get obsFilterModel => 'Model';

  @override
  String get obsFilterStatus => 'Durum';

  @override
  String get obsFilterRole => 'Rol';

  @override
  String get obsKpiTotalRuns => 'Toplam çalıştırma';

  @override
  String get obsKpiTotalCost => 'Toplam maliyet';

  @override
  String get obsKpiErrorRate => 'Hata oranı';

  @override
  String get obsKpiCacheRate => 'Önbellek oranı';

  @override
  String get obsKpiTokensPerSec => 'Token / sn';

  @override
  String get obsKpiAvgLatency => 'Ort. gecikme';

  @override
  String get obsKpiTtft => 'İlk token süresi';

  @override
  String obsDeltaVsPrevious(String delta) {
    return 'Önceki döneme göre $delta';
  }

  @override
  String get obsChartActivity => 'Etkinlik';

  @override
  String get obsChartCost => 'Zaman içinde maliyet';

  @override
  String get obsLegendRuns => 'Çalıştırmalar';

  @override
  String get obsLegendErrors => 'Hatalar';

  @override
  String get obsAgentsTitle => 'Ajanlar';

  @override
  String get obsShowFewerConversations => 'Daha az göster';

  @override
  String get obsConversationsTitle => 'Sohbetler';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tüm $count sohbeti göster',
      one: '1 sohbeti göster',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Sohbet';

  @override
  String get obsFilterConversation => 'Sohbet';

  @override
  String get obsRunsTitle => 'Çalıştırmalar';

  @override
  String get obsNoRunsInRange => 'Bu aralıkta çalıştırma yok';

  @override
  String get obsColTime => 'Zaman';

  @override
  String get obsColAgent => 'Ajan';

  @override
  String get obsColStatus => 'Durum';

  @override
  String get obsColModel => 'Model';

  @override
  String get obsColDuration => 'Süre';

  @override
  String get obsColTokens => 'Token';

  @override
  String get obsColCost => 'Maliyet';

  @override
  String get obsColErrors => 'Hatalar';

  @override
  String get obsColRuns => 'Çalıştırmalar';

  @override
  String get obsColAvgLatency => 'Ort. gecikme';

  @override
  String get obsColLastActive => 'Son etkinlik';

  @override
  String get obsStatusPending => 'Beklemede';

  @override
  String get obsStatusRunning => 'Çalışıyor';

  @override
  String get obsStatusCompleted => 'Tamamlandı';

  @override
  String get obsStatusError => 'Hata';

  @override
  String get obsRosterEmpty => 'Henüz ajan yok';

  @override
  String get obsRosterEmptyDescription =>
      'Bir ajan gönderin, burada canlı görünsün — durum, geçerli araç, token, maliyet.';

  @override
  String get obsKillAgent => 'Ajanı durdur';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Role göre maliyet';

  @override
  String get obsCostByRoleSubtitle =>
      'Bu çalışma alanının ajan rolüne göre harcaması';

  @override
  String get obsRoleMain => 'Ana';

  @override
  String get obsRoleSubagents => 'Alt ajanlar';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Ana: $main · alt ajanlar: $sub';
  }

  @override
  String get obsTotal => 'Toplam';

  @override
  String get obsTokenModelTitle => 'Token modeli (5 eksen)';

  @override
  String get obsTokenModelSubtitle =>
      'Bu çalışma alanının harcadığı tüm token’lar, eksene göre';

  @override
  String get obsAxisInput => 'Girdi';

  @override
  String get obsAxisOutput => 'Çıktı';

  @override
  String get obsAxisReasoning => 'Akıl yürütme';

  @override
  String get obsAxisCacheRead => 'Önbellek okuma';

  @override
  String get obsAxisCacheWrite => 'Önbellek yazma';

  @override
  String get obsTotalTokens => 'Toplam token';

  @override
  String get obsCacheDiscountNote =>
      'Önbellek-okuma token’ları indirimli faturalanır, bu yüzden aynı hacimdeki yeni girdiden çok daha ucuza gelir.';

  @override
  String get obsByModelTitle => 'Modele göre';

  @override
  String get obsByModelSubtitle => 'Modele göre token ve maliyet kullanımı';

  @override
  String get obsNoModelUsage => 'Henüz model kullanımı kaydedilmedi.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çalıştırma',
      one: '1 çalıştırma',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Çalıştırma başına';

  @override
  String get obsPerRunSubtitle => 'Tek bir çalıştırmanın tipik token maliyeti';

  @override
  String get obsMedianRunTokens => 'Medyan çalıştırma token\'ı';

  @override
  String get obsMedianRunTokensSub => 'Tüm çalıştırmaların orta noktası';

  @override
  String get obsRunsInWorkspace => 'Bu çalışma alanında';

  @override
  String get obsCostShare => 'Maliyet payı';

  @override
  String get obsQuotaConfiguredLimits => 'Yapılandırılmış limitler';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Belirlediğiniz tavanlara göre kullanım, en kötü durum önce.';

  @override
  String get obsQuotaAddLimit => 'Limit ekle';

  @override
  String get obsQuotaNoLimits =>
      'Henüz kota limiti yapılandırılmadı — kullanımı bir tavana göre izlemek için bir tane ekleyin.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return '$title limitini kaldır';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return '$duration içinde sıfırlanır · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Kullanım pencereleri';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Tüm sağlayıcılarda gözlemlenen kullanım, tavan uygulanmadı.';

  @override
  String get obsQuotaNoUsage => 'Henüz kullanım kaydedilmedi.';

  @override
  String get obsQuotaTokensUsed => 'Kullanılan token';

  @override
  String get obsQuotaRequests => 'İstekler';

  @override
  String get obsQuotaUnitTokens => 'token';

  @override
  String get obsQuotaUnitRequests => 'istek';

  @override
  String get obsQuotaUnitCost => 'maliyet';

  @override
  String get obsQuotaAddLimitTitle => 'Kota limiti ekle';

  @override
  String get obsQuotaProviderLabel => 'Sağlayıcı';

  @override
  String get obsQuotaWindowLabel => 'Pencere';

  @override
  String get obsQuotaUnitLabel => 'Birim';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Limit ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'ABD senti cinsinden (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Tamam';

  @override
  String get obsQuotaStatusWarning => 'Uyarı';

  @override
  String get obsQuotaStatusExhausted => 'Tükendi';

  @override
  String get obsQuotaStatusUnknown => 'Bilinmiyor';

  @override
  String get obsGoalNoActiveTitle => 'Aktif hedef yok';

  @override
  String get obsGoalNoActiveBody =>
      'Ajanlara bir amaç ve isteğe bağlı bir token bütçesi vermek için bir hedef belirleyin. Çalıştırmalar tamamlandıkça bütçe dolar ve neredeyse tükendiğinde ajanlar işi toparlamaya yönlendirilir.';

  @override
  String get obsGoalSetGoal => 'Hedef belirle';

  @override
  String get obsGoalTokenBudget => 'Token bütçesi';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens kaldı';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (bütçe yok)';
  }

  @override
  String get obsGoalTokensUsed => 'Kullanılan token';

  @override
  String get obsGoalElapsed => 'Geçen süre';

  @override
  String get obsGoalWrapUp => 'Toparla';

  @override
  String get obsGoalClear => 'Hedefi temizle';

  @override
  String get obsGoalFallbackTitle => 'Hedef';

  @override
  String get obsGoalSubtitle => 'Hedef modu bütçesi';

  @override
  String get obsGoalStatusActive => 'Aktif';

  @override
  String get obsGoalStatusPaused => 'Duraklatıldı';

  @override
  String get obsGoalStatusBudgetLimited => 'Bütçe sınırlı';

  @override
  String get obsGoalStatusComplete => 'Tamamlandı';

  @override
  String get obsGoalStatusDropped => 'Bırakıldı';

  @override
  String get obsGoalObjectiveLabel => 'Amaç';

  @override
  String get obsGoalBudgetLabel => 'Token bütçesi (isteğe bağlı)';

  @override
  String get obsGoalSetAction => 'Hedefi belirle';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Başarı %';

  @override
  String get obsBenchmarkPassed => 'Geçti';

  @override
  String get obsBenchmarkFailed => 'Başarısız';

  @override
  String get obsBenchmarkErrors => 'Hatalar';

  @override
  String get obsBenchmarkSpend => 'Harcama';

  @override
  String get obsBenchmarkCostPerTask => 'Maliyet / görev';

  @override
  String get obsBenchmarkTrials => 'Denemeler';

  @override
  String get obsBenchmarkNoTrials => 'Henüz puanlanacak çalıştırma yok.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ve $count tane daha',
      one: 'Ve 1 tane daha',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Geçti';

  @override
  String get obsBenchmarkTrialFail => 'Kaldı';

  @override
  String get obsBenchmarkTrialError => 'Hata';

  @override
  String get obsBenchmarkTrialRunning => 'Çalışıyor';

  @override
  String get obsBenchmarkReward => 'Ödül';

  @override
  String get obsBenchmarkReport => 'Rapor';

  @override
  String get obsBenchmarkCopyMarkdown => 'Markdown kopyala';

  @override
  String get obsBenchmarkCopied => 'Rapor panoya kopyalandı';

  @override
  String get obsBehaviorCaption =>
      'Bunlar kendi iletilerinizden ayrıştırılan hayal kırıklığı sinyalleri — sohbet sağlığına dair bir okuma, ajanlar için bir skor değil. Yerelde hesaplanır; hiçbir şey bu cihazdan çıkmaz.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Analiz edilen iletiler';

  @override
  String get obsBehaviorTotalSignals => 'Toplam sinyal';

  @override
  String get obsBehaviorYelling => 'Bağırma';

  @override
  String get obsBehaviorProfanity => 'Küfür';

  @override
  String get obsBehaviorAnguish => 'Sıkıntı';

  @override
  String get obsBehaviorNegation => 'Olumsuzlama';

  @override
  String get obsBehaviorRepetition => 'Tekrar';

  @override
  String get obsBehaviorBlame => 'Suçlama';

  @override
  String get obsBehaviorConversationsTitle =>
      'En çok hayal kırıklığı içeren sohbetler';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'İletilerinizdeki sinyal yoğunluğuna göre sıralandı.';

  @override
  String get obsBehaviorNoSignals =>
      'Hayal kırıklığı sinyali yok — her şey yolunda.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count ileti analiz edildi';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count sinyal';
  }

  @override
  String get obsAgentStatusIdle => 'Boşta';

  @override
  String get obsAgentKindSub => 'Alt';

  @override
  String get noChecksOnCommit => 'Bu commit için henüz kontrol çalıştırılmadı.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çalışıyor — $count iş',
      one: 'Çalışıyor — 1 iş',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tüm kontroller geçti — $count iş',
      one: 'Tüm kontroller geçti — 1 iş',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tamamlandı — $count iş',
      one: 'Tamamlandı — 1 iş',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total işten $failed tanesi başarısız',
      one: '1 işten $failed tanesi başarısız',
    );
    return '$_temp0';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iş',
      one: '1 iş',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matris: $jobId';
  }

  @override
  String get jobLogsPending => 'İş bitince loglar burada görünür.';

  @override
  String get jobLogsUnavailable => 'Bu iş için log yok.';

  @override
  String get noLogsForStep => 'Bu adım için log kaydedilmedi.';

  @override
  String get jobLogsTruncated => 'Log kısaltıldı — en son çıktı gösteriliyor.';

  @override
  String get fullLog => 'Tam log';

  @override
  String get copyLogs => 'Logları kopyala';

  @override
  String get resizeGraph => 'Grafiği yeniden boyutlandırmak için sürükle';

  @override
  String workflowRunStartedAgo(String time) {
    return '$time başladı';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return '$time tamamlandı';
  }

  @override
  String get chatBridgesTitle => 'Sohbet köprüleri';

  @override
  String chatProviderDescription(String provider, String command) {
    return '$provider içinde botu etiketleyerek bir ajana iş verin veya $command ile bilet taslakları oluşturun.';
  }

  @override
  String chatConnectProvider(String provider) {
    return '$provider bağla';
  }

  @override
  String get chatDisconnectProvider => 'Bağlantıyı kes';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$teamName içinde $botName';
  }

  @override
  String get chatStateLive => 'Canlı';

  @override
  String get chatStateConnecting => 'Bağlanıyor…';

  @override
  String get chatStateError => 'Bağlantı hatası';

  @override
  String get chatNotConnected => 'Bağlı değil';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Bu $provider uygulamasında canlı akış kapalı — yanıtlar tek ileti olarak gelir.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Bu çalışma alanı için $provider yalnızca bir yönetici bağlayabilir.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Bir $provider uygulaması oluşturun, ardından kimlik bilgilerini buraya yapıştırın. Control Center $provider tarafına bağlanır; bu sunucunun genel adresi olması gerekmez.';
  }

  @override
  String chatOpenConsole(String provider) {
    return '$provider konsolunu aç';
  }

  @override
  String get chatOpenSetupGuide => 'Kurulum kılavuzu';

  @override
  String get chatFieldBotToken => 'Bot token';

  @override
  String get chatFieldAppToken => 'Uygulama düzeyi token';

  @override
  String get chatFieldConfigRefreshToken => 'Uygulama yapılandırma jetonu';

  @override
  String chatFieldOptional(String label) {
    return '$label (isteğe bağlı)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return '$provider hesabımı bağla';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return '$provider hesabını bağla; orada gönderdiğin iletiler sana atfedilsin.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return '$externalUserId olarak bağlı';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return '$provider hesabını bağla';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Bu kodu doğrudan mesajla $provider botuna gönder. Bir kez çalışır ve 15 dakika sonra süresi dolar.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return '$provider hesabın artık bağlı — orada gönderdiğin iletiler sana atfedilir.';
  }

  @override
  String get chatLinkedAccounts => 'Bağlı hesaplar';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Henüz kimse $provider hesabını bağlamadı.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bağlı hesap',
      one: '1 bağlı hesap',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · e-postayla eşleşti';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · kodla bağlandı';
  }

  @override
  String get chatUnlink => 'Bağlantıyı kaldır';

  @override
  String get chatCustomizeBot => 'Botu özelleştir';

  @override
  String get chatCustomizeBotDescription =>
      'Botun adını değiştir, kendini nasıl tanıttığını güncelle veya slash komutunu yeniden adlandır.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center\'ın botu düzenlemesi için bir uygulama yapılandırma jetonu gerekir. Yeniden bağlan ve bir jeton ekle.';

  @override
  String chatCreateAppTitle(String provider) {
    return '$provider uygulamasını oluştur';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center, doğru izinler ve olaylar ayarlanmış olarak $provider uygulamasını senin için oluşturabilir. İşlemi $provider içinde tamamla, ardından kimlik bilgilerini buraya yapıştır.';
  }

  @override
  String get chatCreateApp => 'Uygulama oluştur';

  @override
  String get chatCreateAppCta => 'Uygulamayı benim için oluştur';

  @override
  String get chatAppNameLabel => 'Uygulama adı';

  @override
  String get chatBotDisplayNameLabel =>
      'Bot adı (üyelerin @ sonrasında yazdığı ad)';

  @override
  String get chatDescriptionLabel => 'Kısa açıklama';

  @override
  String get chatAgentDescriptionLabel =>
      'Botun neler yapabileceğini söylediği metin';

  @override
  String get chatCommandLabel => 'Slash komutu';

  @override
  String get chatDirectMessages => 'Direkt mesajlar';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Üyelerin botla DM\'de sohbet etmesini sağlar. Ücretli bir $provider planı gerekebilir.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider, $appId uygulamasını oluşturdu.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Birkaç adım kaldı ve bunları yalnızca $provider yapabilir:';
  }

  @override
  String get chatStepAppToken => 'Uygulama düzeyinde bir jeton oluştur';

  @override
  String get chatStepInstall => 'Uygulamayı yükle';

  @override
  String get chatOpenAppSettings => 'Uygulama ayarlarını aç';

  @override
  String get chatContinueToCredentials => 'Kimlik bilgilerini yapıştır';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot $provider içinde güncellendi.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider uygulamanın izinlerini değiştirdi. Etkili olması için uygulamayı yeniden yükle.';
  }

  @override
  String get chatReinstallApp => 'Uygulamayı yeniden yükle';

  @override
  String chatIconNotEditable(String provider) {
    return 'Botun simgesi yalnızca $provider uygulamasının kendi ayarlarında değiştirilebilir.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Bunu $provider içinde kendin de oluşturabilirsin — jeton gerekmez. Yukarıdaki ayarlar bağlantıyla birlikte gider.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return '$provider içinde oluştur';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider, bu yapılandırma önceden doldurulmuş olarak tarayıcında açıldı. Uygulamayı orada oluştur, ardından bu adımları tamamla ve jetonlarla geri dön.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider hangi uygulamayı oluşturduğunu bildirmiyor, bu yüzden botu buradan özelleştirmek için daha sonra bir uygulama yapılandırma jetonu gerekir.';
  }

  @override
  String get chatStepCreateApp =>
      'Önceden doldurulmuş yapılandırmadan uygulamayı oluştur';

  @override
  String chatStepCreateAppHint(String provider) {
    return '$provider içinde bir çalışma alanı seç ve onayla.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, connections:write kapsamıyla.';

  @override
  String get chatStepInstallHint =>
      'Install app → bot user OAuth token\'ı kopyala.';

  @override
  String get aboutAppVersion => 'Uygulama sürümü';

  @override
  String get aboutServerVersion => 'Bağlı sunucu';

  @override
  String get aboutRpcCatalog => 'RPC kataloğu';

  @override
  String get aboutServerUnknown => 'Bildirilmedi';

  @override
  String get serverStaleTitle => 'Paketlenmiş sunucu bu uygulamadan daha eski';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Çalışan cc_server $serverVersion sürümünde, bu uygulama $appVersion. En son paketlenmiş sunucu derlemesini alması için uygulamayı yeniden başlat.';
  }

  @override
  String get serverStaleRemoteTitle => 'Bağlı sunucu bu uygulamadan daha eski';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Bağlı cc_server $serverVersion sürümünde, bu uygulama $appVersion. Sunucuyu güncelle ve cc_server sürecini yeniden başlat.';
  }

  @override
  String get updateCheckButton => 'Güncellemeleri denetle';

  @override
  String get updateChecking => 'Güncellemeler denetleniyor…';

  @override
  String get updateUpToDate => 'Güncelsin';

  @override
  String get updateDeferredBusy =>
      'Güncelleme hazır ama bir toplantı kaydediliyor — kayıt bitince sorulacak.';

  @override
  String get updateOpenedReleasesPage =>
      'Sürümler sayfası tarayıcınızda açıldı.';

  @override
  String get updateCheckFailed => 'Güncelleme denetimi başarısız';

  @override
  String updateAvailableVersion(String version) {
    return '$version sürümü mevcut.';
  }

  @override
  String get updateBannerTitle => 'Yeni bir Control Center mevcut';

  @override
  String get updateBannerRefresh => 'Yenile';

  @override
  String get updateBlockedRecording =>
      'Toplantı kaydı sırasında yenileme duraklatıldı — kayıt bitince yeniden yüklenecek.';

  @override
  String get settingsScopeYou => 'Siz';

  @override
  String get settingsScopeWorkspace => 'Çalışma alanı';

  @override
  String get settingsScopeServer => 'Sunucu';

  @override
  String get settingsProfile => 'Profil ve kimlik';

  @override
  String get settingsYourDevices => 'Cihazlarınız';

  @override
  String get settingsWorkspaceGeneral => 'Genel';

  @override
  String get settingsServerConnection => 'Bağlantı ve durum';

  @override
  String get settingsModelProviders => 'Model sağlayıcıları';

  @override
  String get settingsVoiceModels => 'Ses ve toplantı modelleri';

  @override
  String get settingsDiagnostics => 'Tanılama ve gizlilik';

  @override
  String get settingsAbout => 'Hakkında';

  @override
  String get settingsProfileDescription =>
      'Bu çalışma alanındaki adınız, e-postanız ve git kimliğiniz. Çalışma alanı değiştirmek bu katmanı değiştirir; kullanıcı adınız, oturum açmanız ve cihazlarınız Siz → Profil bölümünde hesabınızda kalır.';

  @override
  String get settingsServerConnectionDescription =>
      'Bu istemcinin konuştuğu sunucu ve bu sunucunun nasıl paylaşıldığı (mDNS, tüneller, röle).';

  @override
  String get settingsAboutDescription => 'Derleme kimliği ve güncellemeler.';

  @override
  String get settingsDiagnosticsDescription =>
      'Bu kurulum için yalıtım, dizinleme, eşitleme, günlükleme ve çökme raporlama.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Bu çalışma alanındaki herkesin paylaştığı politika ve kurallar.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Bu çalışma alanındaki toplantılar için not şablonları ve kayıtlı sesler.';

  @override
  String get settingsWorkspacePolicyLabel => 'Çalışma alanı ilkesi';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Bu çalışma alanındaki her üyeye ve her ajana uygulanır.';

  @override
  String get settingsSecretGlobsLabel => 'Gizli yol dışlamaları';

  @override
  String get settingsSecretGlobsHelp =>
      'Satır başına bir glob. Kod içeren yüzeylerde bu yollar, yerleşik varsayılanlara ek olarak görüntüleyenlerden ve konuklardan gizlenir.';

  @override
  String get settingsReviewConcurrencyLabel => 'İnceleme yayılımı';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Açık bir sayı verilmediğinde kaç incelemenin paralel başlatılacağı.';

  @override
  String get settingsReviewLevelLabel => 'İnceleme düzeyi';

  @override
  String get settingsReviewLevelHelp =>
      'Yapay zeka incelemesinin ne kadar derin gideceği ve bulunanların ne kadarının baştan raporlanacağı. Hiçbir şey atılmaz — daha hafif bir düzey küçük bulguları silmek yerine gruplar.';

  @override
  String get reviewLevelLight => 'Hafif';

  @override
  String get reviewLevelBalanced => 'Dengeli';

  @override
  String get reviewLevelThorough => 'Kapsamlı';

  @override
  String get reviewLevelLightHint =>
      'Tek inceleyen. Yalnızca gerçekten önemli olanlar baştan raporlanır.';

  @override
  String get reviewLevelBalancedHint =>
      'QA, mimari ve uygulamayı kapsayan üç inceleyen.';

  @override
  String get reviewLevelThoroughHint =>
      'Güvenlik ve performans uzmanlarını ekler ve bulunan her şeyi raporlar.';

  @override
  String get askAiReviewAtLevel => 'Farklı bir düzeyde incele';

  @override
  String get reviewFindingResolve => 'Düzeltildi';

  @override
  String get reviewFindingResolveHint =>
      'Bu bulguyu düzeltilmiş olarak işaretle. İnceleme sayacına dahil edilmez.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'İnceleyici $number';
  }

  @override
  String get reviewFindingDismiss => 'Yoksay';

  @override
  String get reviewFindingDismissHint =>
      'Gerçek bir sorun değil. İnceleyenler gelecekteki PR’larda bu kalıbı işaretlemeyi bırakır.';

  @override
  String get reviewFindingReopen => 'Yeniden aç';

  @override
  String get reviewFindingStatusUndoLabel => 'Bulgu durumu';

  @override
  String get reviewFindingDismissTitle => 'Bu bulguyu yoksay';

  @override
  String get reviewFindingDismissReasonHint =>
      'Neden geçerli değil? İnceleyenler bunu okuyacak.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Bulgu güncellenemedi: $error';
  }

  @override
  String get reviewStaleTitle => 'Bu inceleme güncel değil';

  @override
  String get reviewStaleBody =>
      'Bu incelemeden sonra pull request ilerlemeye devam etti. Bulgular artık var olmayan koda işaret ediyor olabilir.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return '$sha üzerinde incelendi';
  }

  @override
  String get reviewStaleRerun => 'Yeniden incele';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return '#$prNumber incelemesi güncel değil';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title, son incelemesinden beri yeni commit’ler içeriyor.';
  }

  @override
  String get reviewCategorySecurity => 'Güvenlik';

  @override
  String get reviewCategoryStability => 'Kararlılık';

  @override
  String get reviewCategoryDataIntegrity => 'Veri bütünlüğü';

  @override
  String get reviewCategoryCorrectness => 'Doğruluk';

  @override
  String get reviewCategoryPerformance => 'Performans';

  @override
  String get reviewCategoryMaintainability => 'Sürdürülebilirlik';

  @override
  String get reviewEffortQuickWin => 'Kolay kazanç';

  @override
  String get reviewEffortModerate => 'Orta';

  @override
  String get reviewEffortHeavyLift => 'Büyük iş';

  @override
  String get reviewProposedFix => 'Önerilen düzeltme';

  @override
  String get reviewAiAgentPrompt => 'AI ajanları için prompt';

  @override
  String get reviewCopyAiPrompt => 'Promptu kopyala';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Bunları yalnızca çalışma alanı yöneticileri değiştirebilir.';

  @override
  String get settingsModelsTitle => 'Modeller';

  @override
  String get settingsModelsDescription =>
      'Hiçbiri belirtilmediğinde bir çalıştırmanın aldığı model ve efor ile kısa işlerde kullanılan model.';

  @override
  String get settingsModelsDefaultTitle => 'Varsayılan model';

  @override
  String get settingsModelsDefaultDescription =>
      'Model belirtmeyen sohbetler, pipeline düğümleri ve zamanlamalar bununla çalışır. Bir sohbet bunu istediği zaman değiştirebilir.';

  @override
  String get settingsModelsDefaultUnset => 'Ayarlanmamış';

  @override
  String get settingsModelsDefaultMissing =>
      'Varsayılan yoksa, model belirtmeyen bir çalıştırma biri seçene kadar reddedilir.';

  @override
  String get settingsModelsSmallTaskTitle => 'Kısa işler için model';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Başlıklar, özetler ve diğer kısa işler bu modeli kullanır. Otomatik, varsayılan modelin sağlayıcısından hızlı bir model seçer.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Otomatik';

  @override
  String get workspaceBudgetTitle => 'Aylık bütçe';

  @override
  String get workspaceBudgetDescription =>
      'Bu çalışma alanının çalıştırmalarının bir takvim ayında en fazla harcayabileceği tutar; UTC ile sayılır.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return 'Bu ay $limit üzerinden $spent harcandı ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return 'Bu ay $spent harcandı. Sınır ayarlanmadı.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Aylık sınır';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Sıfırdan büyük, en fazla $max bir tutar girin.';
  }

  @override
  String get workspaceBudgetSave => 'Sınırı kaydet';

  @override
  String get workspaceBudgetRemove => 'Sınırı kaldır';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Sınırda sahipsiz çalıştırmaları beklet';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Bu ayın harcaması sınıra ulaştığında, kimse yazmadan başlayan çalıştırmalar (zamanlamalar, hedefler, PR yanıtları, alt sohbetlerden gelen raporlar) en fazla 7 gün daha yüksek bir sınır veya gelecek ay için bekler ve ajanlar alt sohbet başlatamaz. Zaten çalışan çalıştırmalar tamamlanır ve bir kişinin gönderdiği mesaj yine bir çalıştırma başlatır. Kapalıyken sınıra ulaşmak yalnızca bir uyarı kaydeder.';

  @override
  String get workspaceBudgetBlockedTitle => 'Aylık sınıra ulaşıldı';

  @override
  String get workspaceBudgetBlockedBody =>
      'Kimsenin başlatmadığı çalıştırmalar bekliyor ve ajanlar alt sohbet başlatamıyor. Onları serbest bırakmak için sınırı yükseltin veya kaldırın ya da gelecek aya kadar bekleyin.';

  @override
  String get chatMyAccountsTitle => 'Bağlı sohbet hesapları';

  @override
  String get settingsServerSso => 'Tek oturum açma';

  @override
  String get settingsServerSsoDescription =>
      'SAML ve OpenID Connect ile giriş ve kullanıcı sağlama';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Kullanıcılar bu sağlayıcıyla oturum açabilir';

  @override
  String get ssoEnabledDescriptionOn => 'Bu sağlayıcı için oturum açma etkin';

  @override
  String get ssoIdpMetadataLabel => 'IdP metadata XML';

  @override
  String get ssoIdpMetadataHint =>
      'IdP\'nin EntityDescriptor XML\'ini yapıştırın';

  @override
  String get ssoEmailAttributeLabel => 'E-posta özniteliği';

  @override
  String get ssoDisplayNameAttributeLabel => 'Görünen ad özniteliği';

  @override
  String get ssoGroupsAttributeLabel => 'Gruplar özniteliği';

  @override
  String get ssoIssuerLabel => 'Issuer URL';

  @override
  String get ssoClientIdLabel => 'Client ID';

  @override
  String get ssoGroupsClaimLabel => 'Gruplar claim';

  @override
  String get ssoAutoMemberLabel =>
      'Kullanıcıları ilk girişte her çalışma alanına ekle';

  @override
  String get ssoAutoMemberDescription =>
      'Her çalışma alanı için davet gerektirmek üzere kapatın';

  @override
  String get ssoAllowJitLabel => 'Bilinmeyen kullanıcıları ilk girişte sağla';

  @override
  String get ssoAllowJitDescription =>
      'Mevcut hesabı olmayan kullanıcıları reddetmek üzere kapatın';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'İstenmeyen (IdP başlatmalı) oturum açmayı kabul et';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Yalnızca uygulamaları doğrudan başlatan IdP portalları için';

  @override
  String get ssoWantResponseSignedLabel => 'İmzalı yanıt zarfı zorunlu tut';

  @override
  String get ssoWantResponseSignedDescription =>
      'Assertion imzaları her zaman zorunludur';

  @override
  String get ssoTestConnectionButton => 'Bağlantıyı dene';

  @override
  String get ssoTestConnectionOk => 'Bağlantı çalışıyor:';

  @override
  String get ssoCopySpMetadata => 'SP metadata\'sını kopyala';

  @override
  String get ssoCopySpMetadataDone => 'SP metadata panoya kopyalandı';

  @override
  String get ssoSavedToast => 'Tek oturum açma ayarları kaydedildi';

  @override
  String get ssoUnavailable =>
      'Bu sunucu tek oturum açma ayarlarını sunmuyor. Sunucu ikilisini güncelleyip yeniden deneyin.';

  @override
  String get ssoScimCardTitle => 'Kullanıcı sağlama (SCIM)';

  @override
  String get ssoScimDescription =>
      'Kimlik sağlayıcınızın SCIM bağlayıcısını aşağıdaki uç noktaya bir bearer token ile yönlendirin. Sağlamayı kaldırma, oturumları ve çalışma alanı erişimini saniyeler içinde iptal eder. Sunucuya IdP tarafından erişilebilir olmalıdır (tünel veya herkese açık URL).';

  @override
  String get ssoScimEndpoint => 'SCIM uç noktası';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Önce sunucunun herkese açık URL\'sini ayarlayın veya bir tünel etkinleştirin';

  @override
  String get ssoScimRegenerate => 'Tokeni yenile';

  @override
  String get ssoScimRegenerateConfirm =>
      'Yeni bir SCIM bearer token oluşturulsun mu? Önceki token hemen geçersiz olur.';

  @override
  String get ssoScimTokenTitle => 'Bearer token';

  @override
  String get ssoScimTokenPresent => 'Bir token yapılandırılmış';

  @override
  String get ssoScimTokenAbsent =>
      'Henüz token yok — SCIM\'i etkinleştirmek için bir tane oluşturun';

  @override
  String get ssoScimTokenOnce => 'SCIM tokeni (yalnızca bir kez gösterilir)';

  @override
  String ssoSignInWith(String provider) {
    return '$provider ile oturum aç';
  }

  @override
  String get ssoOpensBrowser =>
      'Oturum açmayı tamamlamak için tarayıcınızı açar';

  @override
  String get ssoWaitingForBrowser =>
      'Tarayıcınızın oturum açmayı tamamlaması bekleniyor…';

  @override
  String get ssoBrowserOpenFailed =>
      'Tek oturum açma için tarayıcınız açılamadı';

  @override
  String get ssoUseManualPairing =>
      'Bunun yerine davet veya eşleme anahtarıyla oturum aç';

  @override
  String get ssoHideManualPairing => 'Manuel eşlemeyi gizle';

  @override
  String get ssoClientIdHint => 'Herkese açık (PKCE) istemci — secret gerekmez';

  @override
  String get ssoClientSecretLabel => 'Client secret (isteğe bağlı)';

  @override
  String get ssoClientSecretHintUnset =>
      'Yalnızca gizli IdP istemcileri için gerekir';

  @override
  String get ssoClientSecretHintSet =>
      'Bir secret kayıtlı — korumak için boş bırakın';

  @override
  String get ssoPairingToggle =>
      'Elle eşleştirmeye izin ver (davet kodları ve eşleştirme anahtarları)';

  @override
  String get ssoPairingToggleDescription =>
      'Kapatırsanız katılım yalnızca tek oturum açma ile olur — yeni cihazlar SSO girişleriyle gelir; mevcut cihazlar çalışmaya devam eder';

  @override
  String get ssoPairConfirmTitle => 'Sunucuya bağlanılsın mı?';

  @override
  String ssoPairConfirmBody(String server) {
    return '$server için bir oturum açma kimliği geldi, ancak bu uygulamadan bir oturum açma başlatılmadı. Bu sunucuya bağlanılsın mı?';
  }

  @override
  String get ssoPairConfirmConnect => 'Bağlan';

  @override
  String get ssoPairConfirmCancel => 'Yoksay';

  @override
  String get forgeConnections => 'Kod barındırma';

  @override
  String get connect => 'Bağlan';

  @override
  String get disconnect => 'Bağlantıyı kes';

  @override
  String get notConnected => 'Bağlı değil';

  @override
  String get checkingConnection => 'Bağlantı denetleniyor…';

  @override
  String forgeTokenTitle(String forge) {
    return '$forge token';
  }

  @override
  String get settingsAudio => 'Ses';

  @override
  String get settingsAudioDescription =>
      'Mikrofon, dikte, toplantı algılama ve ses manzarası çıkışı.';

  @override
  String get audioDevicesSection => 'Ses aygıtları';

  @override
  String get inputProfileSection => 'Giriş profili';

  @override
  String get inputProfileVoiceIsolation => 'Ses yalıtımı';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Sesiniz ön planda. Dikte ve toplantılar yazıya dökülmeden önce çevrenizdeki müzik, video ve diğer sesler kısılır.';

  @override
  String get inputProfileStudio => 'Stüdyo';

  @override
  String get inputProfileStudioHint =>
      'Mikrofon olduğu gibi, hiçbir işlem uygulanmadan. Sessiz bir oda ya da kendi sesini zaten temizleyen bir mikrofon için.';

  @override
  String get inputProfileCustom => 'Özel';

  @override
  String get inputProfileCustomHint => 'İşlemi kendiniz seçin.';

  @override
  String get inputProfileEchoCancellation => 'Yankı önleme';

  @override
  String get inputProfileEchoCancellationHint =>
      'Bu bilgisayarın çaldığı sesi mikrofondan ayıklar; böylece bir video ya da görüşme sizin sesinizmiş gibi yazıya geçirilmez.';

  @override
  String get inputProfileNoiseSuppression => 'Gürültü bastırma';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Metne dönüştürülmeden önce konuşmanız olmayan sesleri kısar.';

  @override
  String get voiceInputBehaviorSection => 'Dikte ve toplantılar';

  @override
  String get audioOutputDeviceTitle => 'Çıkış aygıtı';

  @override
  String get audioOutputDefaultHint =>
      'Uygulamanın tüm sesi sistem varsayılan çıkışından çalar.';

  @override
  String get audioOutputGone =>
      'Seçili çıkış aygıtı artık bağlı değil — başka birini seçene dek sistem varsayılanı kullanılır.';

  @override
  String get reviewHubIntroBody =>
      'Ajanlar diff’i analiz eder, değişiklik alanlarını haritalar ve ortak bir karara varır.';

  @override
  String get reviewHubAlreadyRunning =>
      'Bu pull request için zaten bir inceleme çalışıyor';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Son incelemeden beri: $resolved çözüldü · $added yeni · $open hâlâ açık';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Önceki inceleme: $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return '$count bulguyu aracıya gönder';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return '$count seçiliyi aracıya gönder';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return '$count seçiliye yorum yap';
  }

  @override
  String get webConnectStayConnected => 'Bu cihazda bağlı kal';

  @override
  String get webConnectStayConnectedDetail =>
      'Bu cihazda bağlı kal (anahtarınız bu tarayıcıda saklanır)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Çalışma alanı oluşturulamadı: $error';
  }

  @override
  String committedRelative(String relative) {
    return '$relative commit edildi';
  }

  @override
  String get newConversation => 'Yeni sohbet';

  @override
  String get untitledConversation => 'Adsız sohbet';

  @override
  String get conversationTitleOptionalHint =>
      'İsteğe bağlı — boş bırakırsanız başlık modeli otomatik adlandırır';

  @override
  String get contentSynthesizerUnavailable =>
      'Content synthesizer ajanı yok ya da çalışan bir çalıştırıcısı yok';

  @override
  String get conversationTitleGenerate => 'Oluştur';

  @override
  String get conversationTitleNoMessages =>
      'Önce bir mesaj gönderin. Başlık ondan oluşturulur.';

  @override
  String get conversationTitleGenerateFailed =>
      'Başlık oluşturulamadı. Yeniden deneyin.';

  @override
  String get startThread => 'Konu başlat';

  @override
  String get deleteSpaceConfirm =>
      'Bu alan silinsin mi? Tüm iletiler kaybolacak.';

  @override
  String threadTabTitle(String title) {
    return 'Konu: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yanıt',
      one: '1 yanıt',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Son yanıt $time';
  }

  @override
  String get signInAgain => 'Yeniden oturum aç';

  @override
  String get forgeSignInBannerTitle =>
      'Bu çalışma alanında kod barındırma bağlı değil';

  @override
  String get forgeSignInBannerBody =>
      'Bir oturum açmanın süresi doldu ya da iptal edildi veya bu çalışma alanı kendi GitHub App\'ini kullanıyor. Oturum açana kadar pull request\'ler, incelemeler ve depo eşitlemesi duraklatıldı.';

  @override
  String get forgeSignInBannerAction => 'Oturum aç';

  @override
  String get ticketing => 'Biletler';

  @override
  String get ticketingProviderHelp =>
      'Biletlerinizin tutulduğu yer. Yerel, bunları Control Center’da tutar.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (yakında)';
  }

  @override
  String get ticketProviderLocal => 'Yerel';

  @override
  String get providerApps => 'Sağlayıcı uygulamaları';

  @override
  String get providerAppsDescription =>
      'Bu sunucunun her sağlayıcıya kendisinin kaydettiği uygulamalar. Kişiler bunlar üzerinden oturum açar; webhook\'lar, yoklama ve eşitleme gibi arka plan işleri de bunlar üzerinde çalışır, asla bir kişinin oturumu üzerinde değil.';

  @override
  String get providerAppId => 'Uygulama id';

  @override
  String get providerPrivateKey => 'Özel anahtar';

  @override
  String get providerClientId => 'İstemci id';

  @override
  String get providerClientSecret => 'İstemci gizli anahtarı';

  @override
  String get providerCallbackUrl => 'Geri çağırma URL’si';

  @override
  String get providerAppFullyConfigured =>
      'Sunucu kendisi olarak hareket edebilir ve kişiler oturum açabilir.';

  @override
  String get providerAppServerOnly =>
      'Sunucu kendisi olarak hareket edebilir. Kişilerin oturum açması için bir istemci id ve gizli anahtar ekleyin.';

  @override
  String get providerAppSignInOnly =>
      'Kişiler oturum açabilir. Arka plan işleri onların kimlik bilgilerine geri düşer.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Kimlik bilgileri çalışıyor. Kurulu olduğu yer: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Tarayıcı açılamadı. Bağlantıyı kopyalayıp oturum açmayı kendiniz tamamlayın.';

  @override
  String get contextUsage => 'Bağlam kullanımı';

  @override
  String get contextUsageFull => 'dolu';

  @override
  String get contextUsageTokens => 'token';

  @override
  String get contextSeeMore => 'Daha fazlasını gör';

  @override
  String get contextSegmentSystemPrompt => 'Sistem prompt’u';

  @override
  String get contextSegmentRules => 'Kurallar';

  @override
  String get contextSegmentSkills => 'Beceriler';

  @override
  String get contextSegmentToolDefinitions => 'Araç tanımları';

  @override
  String get contextSegmentMcpTools => 'MCP ve dinamik araçlar';

  @override
  String get contextSegmentDeferredTools => 'İstek üzerine yüklenen araçlar';

  @override
  String get contextSegmentSubagents => 'Alt sohbetler';

  @override
  String get contextSegmentMemory => 'Bellek';

  @override
  String get contextSegmentConversation => 'Sohbet';

  @override
  String get contextSegmentRunner =>
      'Çalıştırıcı istemi, araçlar ve tur çalışması';

  @override
  String get contextUsageMeasured => 'Modelin son çağrısının bildirdiği değer';

  @override
  String get contextUsageEstimated =>
      'Bir çalıştırma kullanımı bildirene kadar tahmin';

  @override
  String get contextExplorerTitle => 'Bağlam';

  @override
  String get contextExplorerEverything => 'Tümü';

  @override
  String get contextExplorerSelectPart =>
      'İçeriğini incelemek için bir bölüm seçin';

  @override
  String get contextExplorerUnavailable => 'Bağlam dökümü kullanılamıyor';

  @override
  String get contextRetry => 'Yeniden dene';

  @override
  String get settingsFieldOptional => 'İsteğe bağlı';

  @override
  String get settingsFilterHint => 'Bu listeyi filtrele';

  @override
  String get settingsValueNotAvailable => 'Henüz kullanılamıyor';

  @override
  String get settingsNoEntriesYet => 'Henüz bir şey yok';

  @override
  String get settingsChangedBadge => 'Değişti';

  @override
  String get ssoConnectionCardDescription =>
      'Kişilerin bu sunucuda nasıl oturum açacağını seçin, ardından o bağlantıyı açın.';

  @override
  String get ssoUseSamlForSignIn => 'Oturum açmak için SAML kullan';

  @override
  String get ssoUseOidcForSignIn => 'Oturum açmak için OpenID Connect kullan';

  @override
  String get ssoSaveConnection => 'Bağlantıyı kaydet';

  @override
  String get ssoStateLive => 'Canlı';

  @override
  String get ssoStateConfiguredOff => 'Yapılandırıldı, kapalı';

  @override
  String get ssoStateOnIncomplete => 'Açık, eksik';

  @override
  String get ssoStateActive => 'Etkin';

  @override
  String get ssoStateAllowed => 'İzinli';

  @override
  String get ssoStateNoToken => 'Token yok';

  @override
  String get ssoSummaryDirectorySync => 'Dizin senkronizasyonu';

  @override
  String get ssoSummaryManualPairing => 'Manuel eşleme';

  @override
  String get ssoNoMethodLiveNote =>
      'Canlı bir oturum açma yöntemi yok. Bir bağlantı yapılandırıp açana kadar yeni cihazlar davet veya eşleme anahtarıyla katılır.';

  @override
  String get ssoMethodSamlBlurb =>
      'Okta, Entra ID veya Google Workspace gibi SAML 2.0 kullanan kimlik sağlayıcıları için.';

  @override
  String get ssoMethodOidcBlurb =>
      'OpenID Connect kullanan kimlik sağlayıcıları için. Genellikle ikisi arasında kurulumu daha basit olanı.';

  @override
  String get ssoGroupIdentityProvider => 'Kimlik sağlayıcı';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Assertion\'ların nereden geldiği ve bu sunucunun bunları nasıl doğruladığı.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Bu sunucunun güvendiği issuer ve kimlik doğrulaması yaptığı istemci.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP entity ID';

  @override
  String get ssoSpEntityIdDescription =>
      'Sunucu URL\'sinden türetilmesi için boş bırakın.';

  @override
  String get ssoIssuerDescription =>
      'Sağlayıcının discovery belgesini sunan temel URL.';

  @override
  String get ssoSecretStored => 'Saklandı';

  @override
  String get ssoGroupHandoff => 'Kimlik sağlayıcınızın ihtiyaç duydukları';

  @override
  String get ssoGroupHandoffDescription =>
      'Bunları sağlayıcınızda oluşturduğunuz uygulamaya yapıştırın.';

  @override
  String get ssoOriginUnknownTitle =>
      'Bu sunucu herkese açık URL\'sini bilmiyor';

  @override
  String get ssoOriginUnknownBody =>
      'Oturum açma ve geri çağırma URL\'leri bundan oluşturulur; biri ayarlanana kadar sağlayıcınız bu sunucuya ulaşamaz. Herkese açık bir URL ekleyin veya Sunucu → Bağlantı altında bir tünel etkinleştirin.';

  @override
  String get ssoAcsUrlLabel => 'Assertion consumer service (ACS) URL\'si';

  @override
  String get ssoAcsUrlDescription =>
      'Sağlayıcınızın imzalı assertion\'ı gönderdiği adres.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Hizmet sağlayıcı entity ID';

  @override
  String get ssoMetadataUrlLabel => 'SP metadata URL\'si';

  @override
  String get ssoMetadataUrlDescription =>
      'Metadata içe aktaran sağlayıcılar bunu buradan da alabilir.';

  @override
  String get ssoRedirectUriLabel => 'Yönlendirme URI\'si';

  @override
  String get ssoRedirectUriDescription =>
      'Bunu sağlayıcınızın uygulamasındaki izin verilen yönlendirme URI\'lerine ekleyin.';

  @override
  String get ssoSignInUrlLabel => 'Oturum açma URL\'si';

  @override
  String get ssoSignInUrlDescription =>
      'Tek oturum açmayı başlatmak için kişileri buraya yönlendirin.';

  @override
  String get ssoGroupAttributeMapping => 'Öznitelik eşlemesi';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Her alanı hangi claim\'in taşıdığı. Sağlayıcınız adlarını değiştirmediyse varsayılanları koruyun.';

  @override
  String get ssoGroupAccess => 'Erişim ve roller';

  @override
  String get ssoGroupAccessDescription =>
      'Başarıyla oturum açan birinin neler yapabileceği.';

  @override
  String get ssoDefaultRoleShortLabel => 'Varsayılan rol';

  @override
  String get ssoDefaultRoleDescription =>
      'Aşağıdaki eşlemelerden hiçbiriyle eşleşmeyen herkese verilir.';

  @override
  String get ssoRoleMapShortLabel => 'Grup–rol eşlemesi';

  @override
  String get ssoRoleMapDescription =>
      'İlk eşleşen grup geçerli olur. Owner bu yolla verilemez.';

  @override
  String get ssoRoleMapGroupHint => 'Sağlayıcınızdaki grup adı';

  @override
  String get ssoRoleMapAdd => 'Eşleme ekle';

  @override
  String get ssoRoleMapEmpty => 'Eşleme yok — herkes varsayılan rolü alır.';

  @override
  String get ssoClockSkewShortLabel => 'Saat sapması';

  @override
  String get ssoClockSkewDescription =>
      'Assertion zaman damgalarındaki tolerans, saniye cinsinden. Çoğu sağlayıcı için 90 yeterlidir.';

  @override
  String get ssoScimGenerate => 'Token oluştur';

  @override
  String get ssoScimTokenOnceBody =>
      'Panoya kopyalandı. Yalnızca bir kez gösterilir ve geri alınamaz; şimdi sağlayıcınıza yapıştırın.';

  @override
  String get ssoPairingCardTitle => 'Manuel eşleştirme';

  @override
  String get ssoPairingCardDescription =>
      'Bu sunucuya diğer giriş yolu: davet kodları ve eşleştirme anahtarları — tek oturum açmadan geçmeyen cihazlar için.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count / $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Bağlı sağlayıcı yok, bu yüzden yerleşik ajan çalışma zamanının üzerinde çalışacak bir şey yok. Bir API anahtarı ekleyin veya aşağıdakilerden birine oturum açın.';

  @override
  String get providersFilterHint => 'Sağlayıcıları filtrele';

  @override
  String get providersNoneMatch => 'Bu filtreyle eşleşen yok';

  @override
  String get providerDeniedHereTitle => 'Bu çalışma alanında reddedildi';

  @override
  String get providerDeniedHereBody =>
      'Bağlı olsa da buradaki ajanlar bu sağlayıcıyı kullanamaz. Diğer çalışma alanları etkilenmez.';

  @override
  String get providerNeedsSignIn => 'Bu sağlayıcıyı kullanmak için oturum açın';

  @override
  String get providerNeedsApiKey =>
      'Bu sağlayıcıyı kullanmak için bir API anahtarı ekleyin';

  @override
  String get providerApiKeyLabel => 'API anahtarı';

  @override
  String get providerGenerationDefaults => 'Sağlayıcı varsayılanları';

  @override
  String get providerNoModelsYet =>
      'Henüz model bildirilmedi. Sağlayıcıyı bağlayın, ardından senkronize edin.';

  @override
  String get providerModelsFilterHint => 'Modelleri filtrele';

  @override
  String get adaptersNoneReadyNote =>
      'Katalogdaki runner CLI\'larından hiçbiri bu makinede bulunamadı. Birini yükleyin, ardından yenileyin.';

  @override
  String get adaptersFilterHint => 'Runner\'ları filtrele';

  @override
  String get adaptersLaunchGroup => 'Başlatma';

  @override
  String get adaptersLaunchGroupDescription =>
      'Bir ajan bu runner\'ı başlattığında verilenler. İsterseniz CLI\'yı yüklemeden önce bunları ayarlayın.';

  @override
  String get adaptersEnvNone => 'Hiçbiri ayarlı değil';

  @override
  String adaptersEnvCount(int count) {
    return '$count ayarlı';
  }

  @override
  String get adapterArgumentsDescription =>
      'Her başlatmada runner\'ın komut satırına eklenir.';

  @override
  String get settingsStateFailed => 'Başarısız';

  @override
  String get providerAppsGroupServer => 'Sunucu olarak hareket etme';

  @override
  String get providerAppsGroupServerDescription =>
      'Bu sunucunun oturum açma uygulamalarını izleyen çalışma alanları tarafından kullanılır. Kendi uygulamalarını kullanan bir çalışma alanı, uygulamasını Çalışma alanı → Entegrasyonlar bölümünde ayarlar.';

  @override
  String get providerAppsGroupPrConversations => 'Pull request konuşmaları';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Bu sunucuyu izleyen çalışma alanlarında geliştiricilerin GitHub üzerinden bu sunucuyla nasıl konuşabileceği. Kendi uygulamalarını kullanan bir çalışma alanının, Çalışma alanı → Entegrasyonlar altında kendi botu vardır. Webhook veya herkese açık URL gerekmez; sunucu yoklama yapar.';

  @override
  String get providerAppBotLogin => 'Bot girişi';

  @override
  String get providerAppBotLoginEmpty =>
      'Bot girişini çözümlemek için bağlantıyı test edin.';

  @override
  String get providerAppAskOnGitHub => 'GitHub\'da sorma';

  @override
  String get providerAppAskOnGitHubHint =>
      'İnceleme istemek veya soru sormak, inceleme dizilerine yanıt vermek ya da inceleme istemek için `ai-review` etiketini eklemek üzere, yukarıdaki bot girişini bir pull request yorumunda anın — [bot] soneki isteğe bağlıdır.';

  @override
  String get providerAppsGroupSignIn => 'Kişileri oturum açtırma';

  @override
  String get providerAppsGroupSignInDescription =>
      'Her üyenin kendi hesabını bağlamasını ve kendi kimlik bilgisini almasını sağlar.';

  @override
  String get providerAppCapActsAsServer => 'Sunucu olarak hareket eder';

  @override
  String get providerAppCapSignsIn => 'Kişileri oturum açtırır';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Araçlar';

  @override
  String get guardrailFamilyFiles => 'Dosyalar';

  @override
  String get guardrailFamilyGit => 'Git ve pull request\'ler';

  @override
  String get guardrailFamilyMachine => 'Makine ve ağ';

  @override
  String get guardrailFamilyControl => 'Gizli bilgiler ve çalışma alanı';

  @override
  String get guardrailScopeFieldLabel => 'Kuralların düzenlendiği yer';

  @override
  String get guardrailScopeFieldDescription =>
      'Daha dar bir kapsam, daha geniş olana üstün gelir. Burada ayarlanan kurallar, devralınanların üzerine uygulanır.';

  @override
  String get guardrailClearAllHere => 'Tümünü temizle';

  @override
  String get guardrailFamilyCommands => 'Komutlar';

  @override
  String get guardrailStandingApproval => 'Süreli onay';

  @override
  String guardrailEntryAllow(String what) {
    return 'İzin verildi: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Önce sor: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Reddedildi: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'dallar $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'yollar $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'ana makineler $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'komutlar $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'araçlar $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return '$prefix ile başlayan komutlar';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'aynı anda en fazla $count';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'en fazla $amount kuruş';
  }

  @override
  String get guardrailCoversEverything => 'bu türdeki her eylem';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'veren: $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'sona erer: $time';
  }

  @override
  String get guardrailEntryNoEnd => 'iptal edilene kadar';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'İptal et: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'İptal edilemedi. Lütfen tekrar deneyin.';

  @override
  String get guardrailEntryInactive => 'reddedildiği sürece geçerli değil';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aşağıda listelenen $count durumda izin veriliyor',
      one: 'Aşağıda listelenen 1 durumda izin veriliyor',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tüm çalışma alanı için verilen $count süreli onay buraya da uygulanır.',
      one: 'Tüm çalışma alanı için verilen 1 süreli onay buraya da uygulanır.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Yalnızca tek tek Space veya Ajan için ayarlanmış $count süreli onay var. Görmek için yukarıda Space veya Ajan seçin.',
      one:
          'Yalnızca tek bir Space veya Ajan için ayarlanmış 1 süreli onay var. Görmek için yukarıda Space veya Ajan seçin.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Korumalı alan';

  @override
  String get sandboxingCardDescription =>
      'Ajan işinin bu hosttan yalıtılmış çalışıp çalışmadığı ve yalıtılmış bir ajanın hâlâ neler erişebildiği.';

  @override
  String get sandboxBackendNoneActive => 'Host, yalıtım yok';

  @override
  String get sandboxSummaryHost => 'Host';

  @override
  String get sandboxGroupIsolation => 'Yalıtım';

  @override
  String get sandboxGroupIsolationDescription =>
      'Bir ajanın süreçlerinin ve dosya yazmalarının gerçekte nerede gerçekleştiği.';

  @override
  String get sandboxGroupAgentActions => 'Ajanların yapabilecekleri';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Push, pull request açma ve ağa erişimin izinli mi, önce sorulacak mı yoksa reddedilecek mi olduğu ajan izinlerinde belirlenir.';

  @override
  String get sandboxBackendFieldDescription =>
      'Bu hostun desteklediği en güçlüsünü otomatik seçer. Değişmesini önlemek için birini sabitleyin.';

  @override
  String get sandboxSummaryInForce => 'Yürürlükte';

  @override
  String get rigsInstallHintLabel => 'Nasıl kurulur';

  @override
  String get rigsStarting => 'Başlatılıyor';

  @override
  String get rigsResidentMemory => 'Yerleşik bellek';

  @override
  String get notInstalledLabel => 'Kurulu değil';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method kaydedilmemiş değişiklikler içeriyor';
  }

  @override
  String get collapseComment => 'Yorumu daralt';

  @override
  String get expandComment => 'Yorumu genişlet';

  @override
  String get suggestedChange => 'Önerilen değişiklik';

  @override
  String get emptyComment => 'Boş yorum';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yanıt',
      one: '1 yanıt',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çözülmemiş konuşma',
      one: '1 çözülmemiş konuşma',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'İnceleme bekliyor';

  @override
  String failedToResolveConversation(String error) {
    return 'Konuşma güncellenemedi: $error';
  }

  @override
  String get addSingleComment => 'Tek yorum ekle';

  @override
  String get addToReview => 'İncelemeye ekle';

  @override
  String get startAReview => 'İnceleme başlat';

  @override
  String get commentModeAgent => 'Ajan';

  @override
  String get commentModeComment => 'Yorum';

  @override
  String get commentModeReview => 'İnceleme';

  @override
  String get commentDestination => 'Yorumun hedefi';

  @override
  String get commentHintAgent => 'Aracıya gönder…';

  @override
  String get commentHintReview => 'İncelemeye ekle…';

  @override
  String get reviewNeedsABody =>
      'Önce bir özet yazın veya satır içi bir yorum kuyruğa alın';

  @override
  String get reviewSubmitted => 'İnceleme gönderildi';

  @override
  String get finishYourReview => 'İncelemenizi bitirin';

  @override
  String get commentVerdict => 'Yorum';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bekleyen yorum',
      one: '1 bekleyen yorum',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 've $count tane daha';
  }

  @override
  String get queuedCommentHint =>
      'Bu yorum, incelemenizi gönderdiğinizde çıkar.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Satır $start–$end';
  }

  @override
  String get claudeAccountsTitle => 'Claude Code hesapları';

  @override
  String get claudeAccountsDescription =>
      'Her hesap ayrı bir Claude Code oturumudur. Çalıştırmalar aşağıdaki bağlı hesapları bu sırayla kullanır.';

  @override
  String get claudeAccountsEmpty => 'Henüz hesap yok';

  @override
  String get claudeAccountAdd => 'Hesap ekle';

  @override
  String get claudeAccountSignIn => 'Oturum aç';

  @override
  String get claudeAccountSignInAgain => 'Yeniden oturum aç';

  @override
  String get claudeAccountSignInHint =>
      'Bunu sunucudaki bir terminalde çalıştırın. Oturumu tamamlamak için bir tarayıcı açar ve kimlik bilgisini bu hesabın dizinine yazar.';

  @override
  String get claudeAccountSignedOut => 'Oturum kapatıldı';

  @override
  String get claudeAccountExpired => 'Oturum süresi doldu';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Oturum $when tarihinde doldu. Bu hesabı kullanmak için yeniden oturum açın.';
  }

  @override
  String get claudeAccountMakeDefault => 'Varsayılan yap';

  @override
  String get claudeAccountDefault => 'Varsayılan';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return '$label kaldırılsın mı?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Bu, hesabın oturumunu kapatır ve sunucudaki dizinini siler. Girişin kendisi etkilenmez.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Bu hesap denetlenemedi: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '%$percent kullanıldı';
  }

  @override
  String get accountPoolStrategy => 'Döndürme';

  @override
  String get accountPoolPinned => 'Sabitlenmiş';

  @override
  String get accountPoolRoundRobin => 'Sıralı döngü';

  @override
  String get accountPoolSerial => 'Tek tek';

  @override
  String get accountPoolPinnedHint =>
      'Her zaman ilk hesapla başla. Diğerleri, bu hesap başarısız olursa yedek olarak kalır.';

  @override
  String get accountPoolRoundRobinHint =>
      'Çalıştırmaları hesaplara yay, her gönderimde bir sonrakine geç.';

  @override
  String get accountPoolSerialHint =>
      'Sonrakine geçmeden önce ilk hesabı tüket.';

  @override
  String get accountPoolMoveUp => 'Yukarı taşı';

  @override
  String get accountPoolMoveDown => 'Aşağı taşı';

  @override
  String get accountPoolUsingAll =>
      'Henüz hiçbir şey bağlı değil — tüm hesaplar bu sırayla kullanılır.';

  @override
  String accountPoolCoolingOff(String when) {
    return '$when tarihine kadar kota yok';
  }

  @override
  String get accountPoolSignedOut => 'oturum kapalı';

  @override
  String get accountPoolExpired => 'oturum süresi doldu';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Döndürme yüklenemedi: $error';
  }

  @override
  String get providerSignedInAccount => 'oturum açılmış hesap';

  @override
  String failedToPostReply(String error) {
    return 'Yanıt gönderilemedi: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Yorum gönderilemedi: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Satır $line';
  }

  @override
  String get viewInDiff => 'Diff\'te görüntüle';

  @override
  String get subscriptionUsagePreviousAccount => 'Önceki hesap';

  @override
  String get subscriptionUsageNextAccount => 'Sonraki hesap';

  @override
  String inReplyTo(String path) {
    return '$path yanıtı olarak';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Bu hesap için kullanım bildirilmedi.';

  @override
  String get subscriptionUsageCredits => 'Krediler';

  @override
  String get subscriptionUsageBalance => 'Bakiye';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount kaldı';
  }

  @override
  String get reviewHubStaticRule => 'Statik kural';

  @override
  String get reviewHubStarted => 'İnceleme başladı';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Bu pull request\'in eklediği bir satırda belirleyici bir kural ($rule) tarafından bulundu — bir inceleme ajanı tarafından değil.';
  }

  @override
  String get prReviewArtifactTab => 'PR incelemesi';

  @override
  String get prReviewRunning => 'Bu pull request inceleniyor…';

  @override
  String get prReviewStarting => 'İnceleme başlatılıyor…';

  @override
  String get prReviewStartingBody =>
      'Bu pull request\'in çalışma ağacı hazırlanıyor. İnceleyenler hazır olur olmaz başlar.';

  @override
  String get prReviewFailed => 'İnceleme başarısız oldu.';

  @override
  String get prReviewRerunning => 'Yeniden inceleniyor…';

  @override
  String get prReviewNoOpenFindings => 'Açık bulgu yok';

  @override
  String prReviewOpenFindings(int count) {
    return '$count açık bulgu';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used / $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Bot olarak $posted yorum gönderildi. $skipped atlandı (dosya çapası yok), $failed başarısız oldu.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count bulgu, bu pull request\'in değiştirmediği kodu hedefliyor ($files). GitHub satır içi yorumları yalnızca diff üzerinde kabul eder.';
  }

  @override
  String get reviewNoFindingsTitle => 'Henüz inceleme bulgusu yok';

  @override
  String get reviewNoFindingsHint =>
      'Ajanlar paylaştıkça bulgular burada görünür.';

  @override
  String reviewShowDismissed(int count) {
    return '$count yok sayılanı göster';
  }

  @override
  String reviewHideDismissed(int count) {
    return '$count yok sayılanı gizle';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inceleyici anlaşmazlığı tespit edildi',
      one: '1 inceleyici anlaşmazlığı tespit edildi',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Tür';

  @override
  String get reviewFilterStatus => 'Durum';

  @override
  String get reviewKindBug => 'Hata';

  @override
  String get reviewKindSuggestion => 'Öneri';

  @override
  String get reviewKindRecommendation => 'Tavsiye';

  @override
  String get reviewKindQuestion => 'Soru';

  @override
  String get reviewKindTicket => 'Bilet';

  @override
  String get spaceAllPrsMerged =>
      'Bu çalışma alanındaki tüm çekme istekleri birleştirildi. Çalışma alanı arşivlensin mi?';

  @override
  String get spaceKeepAfterMerge => 'Hayır, bu çalışma alanını koru';

  @override
  String get spaceKeepAfterMergeHint =>
      'Bu çalışma alanı için tekrar sorulmayacak.';

  @override
  String get archiveSpace => 'Çalışma alanını arşivle';

  @override
  String get archivedSpaces => 'Arşivlenmiş çalışma alanları';

  @override
  String get archivedSpacesEmpty => 'Arşivlenmiş çalışma alanı yok';

  @override
  String get restoreSpace => 'Geri yükle';

  @override
  String get archivedConversations => 'Arşivlenmiş sohbetler';

  @override
  String get archivedConversationsEmpty => 'Arşivlenmiş sohbet yok';

  @override
  String get restoreConversation => 'Geri yükle';

  @override
  String archivedWhen(String time) {
    return '$time arşivlendi';
  }

  @override
  String get deleteSpacePermanently => 'Kalıcı olarak sil';

  @override
  String get renameSpace => 'Çalışma alanını yeniden adlandır';

  @override
  String get renameConversation => 'Sohbeti yeniden adlandır';

  @override
  String get spaceActions => 'Alan işlemleri';

  @override
  String get editSpaceRepos => 'Depoları düzenle';

  @override
  String get editSpaceReposTitle => 'Çalışma alanı depoları';

  @override
  String get editSpaceReposWarning =>
      'Depo eklemek onu bu çalışma alanına çıkarır; kaldırmak klasörünü siler.';

  @override
  String get newSkill => 'Yeni beceri';

  @override
  String get newItemAction => 'Yeni';

  @override
  String get zoomIn => 'Yakınlaştır';

  @override
  String get zoomOut => 'Uzaklaştır';

  @override
  String get resetZoom => 'Yakınlaştırmayı sıfırla';

  @override
  String get imageHostedOnGitHub => 'Görüntü GitHub\'da barındırılıyor';

  @override
  String get imageOpenExternally => 'Görüntü · dışarıda aç';

  @override
  String get memoryScopeAll => 'Tüm kapsamlar';

  @override
  String get memoryScopeWorkspace => 'Çalışma alanı genelinde';

  @override
  String get memoryScopeFilterLabel => 'Kapsama göre filtrele';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return '$repo deposuyla sınırlı';
  }

  @override
  String get toolScreenshot => 'Ajandan ekran görüntüsü';

  @override
  String get toolImageUnavailable => 'Görüntü kullanılamıyor';

  @override
  String toolImagesUnavailable(int count) {
    return '$count görüntü kullanılamıyor';
  }

  @override
  String get shakeUnavailable => 'Sallama bu sunucuda kullanılamıyor';

  @override
  String get shakeNothing => 'Sallanacak bir şey yok — son turlar korumalı';

  @override
  String shakeDone(int tokens) {
    return 'Yaklaşık $tokens token serbest bırakıldı';
  }

  @override
  String get compactionDivider => 'Sıkıştırıldı';

  @override
  String compactionDividerCount(int count) {
    return 'Sıkıştırıldı · $count ileti katlandı';
  }

  @override
  String get composerDropToAttach => 'Eklemek için bırak';

  @override
  String get composerAttachmentUploading => 'Yükleniyor…';

  @override
  String get composerAttachmentReady => 'Hazır';

  @override
  String get composerAttachmentUploadFailed => 'Yükleme başarısız';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Dosya $limit sınırını aşıyor';
  }

  @override
  String get composerAttachmentUnreadable => 'Bu dosya okunamadı';

  @override
  String get composerAttachmentWaitForUploads =>
      'Eklerin yüklenmesi bitene kadar bekleyin';

  @override
  String get composerAttachmentResolveFailures =>
      'Göndermeden önce yüklenemeyen ekleri yeniden deneyin veya kaldırın';

  @override
  String get attachmentUnavailable => 'Ek kullanılamıyor';

  @override
  String get attachmentUnavailableDetail =>
      'Bu ek artık bellekte tutulmuyor. Önizlemek için yeniden ekleyin.';

  @override
  String get attachmentPreviewFailed => 'Bu dosya açılamadı';

  @override
  String get attachmentPreviewUnsupported => 'Bu dosya türü için önizleme yok';

  @override
  String get attachmentTooLargeToPreview => 'Önizlemek için çok büyük';

  @override
  String get attachmentOpenExternally => 'Varsayılan uygulamada aç';

  @override
  String get asideEmpty => 'Henüz üzerinde çalışılacak bir şey yok';

  @override
  String get asideFailed => 'Yanıt alınamadı';

  @override
  String get handoffTitle => 'Devir';

  @override
  String get asideTitle => 'Yan soru';

  @override
  String get attachFilesOrDrop => 'Dosya ekle — veya buraya bırak';

  @override
  String composerExpand(String shortcut) {
    return 'Düzenleyiciyi genişlet ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Düzenleyiciyi daralt ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Hedefi netleştir';

  @override
  String get guidedGoalIntro =>
      'Gözetimsiz çalışan bir ajanın tam olarak ne zaman bittiğini bilmesi gerekir. Önce birkaç soru.';

  @override
  String get guidedGoalAnswerHint => 'Yanıtınız';

  @override
  String get guidedGoalNext => 'İleri';

  @override
  String get guidedGoalStart => 'Hedefi başlat';

  @override
  String get guidedGoalSkip => 'Atla ve yazıldığı gibi çalıştır';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Hâlâ belirtilmedi: $items';
  }

  @override
  String get conversationTreeTitle => 'Konuşma ağacı';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dal',
      one: '1 dal',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Buradan devam et';

  @override
  String get conversationTreeFork => 'Yeni bir konuşmaya çatalla';

  @override
  String get conversationTreeCurrent => 'Bu dalda';

  @override
  String get conversationTreeEmpty => 'Henüz bir şey yok';

  @override
  String get conversationTreeForked => 'Yeni bir konuşmaya çatallandı';

  @override
  String get conversationTreeSwitched => 'Artık o mesajdan devam ediliyor';

  @override
  String exportSaved(String path) {
    return '$path konumuna kaydedildi';
  }

  @override
  String get exportFailed => 'Dışa aktarma yazılamadı';

  @override
  String get dumpCopied => 'Döküm panoya kopyalandı';

  @override
  String get messageQueueHint =>
      'İzleyen değişiklikleri kuyruğa almak için yazmaya devam et';

  @override
  String get steerNow => 'Yönlendir';

  @override
  String get steerForce => 'Durdur ve gönder';

  @override
  String get steeringQueueLabel => 'Kuyruktaki yönlendirme mesajları';

  @override
  String get steeringDeliverUnavailable =>
      'Şu anda bunu alabilecek çalışan bir ajan yok — kuyrukta kalır.';

  @override
  String get reorderSteeringCard => 'Kuyruktaki mesajı yeniden sırala';

  @override
  String get editSteeringCard => 'Kuyruktaki mesajı düzenle';

  @override
  String get deleteSteeringCard => 'Kuyruktaki mesajı sil';

  @override
  String get steeringBadge => 'Yönlendirildi';

  @override
  String get settingsSandboxLabel => 'Sandbox';

  @override
  String get sandboxExecGrantsTitle => 'Çalıştırılabilir izinleri';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Ajanların depolarınızın çalışma kopyasından çalıştırabileceği programlar. Her kayıt, Sandbox sorduğunda sizin tarafınızdan onaylandı.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Henüz kayıtlı bir karar yok. Bir ajanın çalışma kopyasından bir program çalıştırması gerektiğinde ilk kez sorulacak.';

  @override
  String get sandboxExecGrantRevoke => 'Geri al';

  @override
  String get sandboxExecGrantAllowed => 'İzin verildi';

  @override
  String get sandboxExecGrantBlocked => 'Engellendi';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Bu karar geri alınsın mı?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Bir ajanın bu kopyadan bir program çalıştırması gerektiğinde yeniden sorulacak.';

  @override
  String get sandboxExecGrantsSearchHint => 'Yollarda ara';

  @override
  String get sandboxExecGrantsNoMatch => 'Aramanızla eşleşen izin yok';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Demo dosyaları';

  @override
  String get demoFilePickerBody =>
      'Demo yüklemeleri taklit eder: bunlardan istediğini seç, diske dokunmadan mesajına eklenir.';

  @override
  String get demoFilePickerAttach => 'Ekle';

  @override
  String get demoReadOnlySave => 'Demoda salt okunur';

  @override
  String get demoBadgeTooltip =>
      'Bir demoyu inceliyorsun. Veriler kurgusal, ajanlar da senaryolu.';

  @override
  String get demoFirstRunTitle => 'Canlı bir demosun';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Bu, gerçek kod üzerinde çalışan gerçek uygulama — yalnızca veriler uydurma. Ajanlar bir senaryodan gerçek çalıştırmalar yayınlar; hiçbir şey bir modele gitmez, hiçbir şey bir makinede çalışmaz. Çalışma alanın yalnızca sana ait ve $minutes dakika sonra kaybolur.';
  }

  @override
  String get demoFirstRunDismiss => 'Anladım';

  @override
  String get demoTourTitle => 'Önce nereye bakmalı';

  @override
  String get demoTourSubtitle =>
      'Uygulamanın gerçekte ne yaptığını gösteren dört yer.';

  @override
  String get demoTourSkip => 'Atla';

  @override
  String get demoTourStarRepo => 'GitHub\'da yıldızla';

  @override
  String get demoTourOpen => 'Aç';

  @override
  String get demoTourSpacesTitle => 'Bir ajanla konuş';

  @override
  String get demoTourSpacesBody =>
      'Bir alanda mesaj gönderin ve bir çalıştırmanın akışını izleyin — düşünme, araç çağrıları ve maliyet, tam olarak gerçek bir çalıştırmanın gösterdiği gibi.';

  @override
  String get demoTourReviewTitle => 'Bir pull request inceleyin';

  @override
  String get demoTourReviewBody =>
      '#412’yi açın. Satır içi yorum bırakın veya bir inceleme gönderin; yazdıklarınız tartışmaya düşer ve orada kalır.';

  @override
  String get demoTourTicketsTitle => 'İşi takip edin';

  @override
  String get demoTourTicketsBody =>
      'Biletler, yapılacaklar ve planlar, ajanların yürüttüğü aynı konuşmalara bağlıdır.';

  @override
  String get demoTourInboxTitle => 'Operasyonun tamamını görün';

  @override
  String get demoTourInboxBody =>
      'Her sütundan gelen her uyarı tek bir gelen kutusuna düşer — incelemeler, biletler, çalıştırmalar ve toplantılar.';

  @override
  String get demoUnavailableTitle => 'Demoda kullanılamaz';

  @override
  String get demoUnavailableTerminal =>
      'Bir terminal, sunucu makinesinde gerçek bir shell çalıştırır. Demoda hiç yürütme yüzeyi yoktur — herkese açık tutulmasını güvenli kılan da budur.';

  @override
  String get demoUnavailableRig =>
      'Bir enclosure, bir ajanın sürdüğü tek kullanımlık bir sanal makinedir. Demo hiçbirini başlatmaz: VM açabilen herkese açık bir uç nokta demo değildir.';

  @override
  String get demoUnavailableEditor =>
      'Tarayıcı içi düzenleyici, gerçek bir checkout üzerinde bir code-server süreci çalıştırır. Demoda ikisi de yoktur.';

  @override
  String get demoUnavailableFeeds =>
      'Demo gerçek akışları okur, ancak abonelik listesi sabittir. Burada ekleme veya kaldırma kapalıdır.';

  @override
  String get demoUnavailableForge =>
      'Demo kimlik bilgisi tutmaz ve GitHub, GitLab veya Linear ile hiç iletişim kurmaz. Pull request’leri sabit örneklerdir; üzerlerindeki yorumlarınız yerel olarak saklanır.';

  @override
  String get demoUnavailableModels =>
      'Demo hiçbir model çağırmaz. Ajan çalıştırmaları senaryolu oynatmadır; bu yüzden maliyeti yoktur ve hiçbir sağlayıcıya ulaşmaz.';

  @override
  String get demoUnavailableMcp =>
      'MCP araç yüzeyi demoya bağlı değildir, bu yüzden hiçbir dış istemci ona bağlanamaz.';

  @override
  String get demoUnavailableRepos =>
      'Demo kod checkout etmez ve git çalıştırmaz. Gördüğünüz depo, pull request’lerin arkasındaki bir örnektir.';

  @override
  String get demoUnavailableSkills =>
      'Bir skill yüklemek kod indirir ve tarar. Demo hiçbir şey çekmez.';

  @override
  String get demoUnavailableSso =>
      'Tek oturum açma sunucu yapılandırmasıdır. Demo sizi bunun yerine geçici bir konuk olarak oturum açtırır.';

  @override
  String get demoUnavailableAudio =>
      'Kayıt ve dikte, ses yakalama ve ana makinede bir konuşma modeli ister. Demo ikisini de içermez; toplantıları oynatma olmadan yalnızca transkripttir.';

  @override
  String get demoUnavailableServerAdmin =>
      'Bu sunucu yönetimidir. Demo her ziyaretçiye kendi tek kullanımlık çalışma alanını verir, ötesinde bir şey vermez.';

  @override
  String get demoUnavailablePipelines =>
      'İş hatları burada çalıştırılamaz. Bir bash adımı yazıp — elle veya bir olay tetikleyicisiyle — başlatabilen bir ziyaretçi bu makinede kod çalıştırıyor demektir.';

  @override
  String get settingsBackupRestore => 'Yedekleme ve geri yükleme';

  @override
  String get settingsBackupRestoreDescription =>
      'Bu sunucudaki her veritabanının anlık görüntüleri; ayrıca tek bir çalışma alanı için dışa aktarma, içe aktarma ve silme.';

  @override
  String get backupSnapshotsLabel => 'Kurulum anlık görüntüleri';

  @override
  String get backupSnapshotsExplainer =>
      'Bir anlık görüntü her veritabanını sunucu makinesinde zaman damgalı bir klasöre kopyalar. Tüm kurulumu geri yüklemek, sunucu durdurulmuşken o klasörü geri kopyalamaktır; tek bir çalışma alanı buradan geri yüklenebilir.';

  @override
  String get backupNowAction => 'Şimdi yedekle';

  @override
  String backupSnapshotWritten(String path) {
    return 'Anlık görüntü $path konumuna yazıldı';
  }

  @override
  String get backupNoSnapshots =>
      'Henüz kurulum anlık görüntüsü yok. Şimdi oluşturun veya çalışma alanı yedekleri için zamanlanmış bir işlem hattı kullanın.';

  @override
  String get backupSnapshotComplete => 'Tamamlandı';

  @override
  String get backupDeleteSnapshotLabel => 'Anlık görüntüyü sil';

  @override
  String get backupDeleteSnapshotDescription =>
      'Bu anlık görüntüyü sunucudan kalıcı olarak kaldırın. Saklamak istiyorsanız önce indirin.';

  @override
  String get backupDeleteSnapshotAction => 'Anlık görüntüyü sil';

  @override
  String get backupDeleteSnapshotTitle => 'Bu anlık görüntü silinsin mi?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return '$name sunucudan silinsin mi? Bu görüntüdeki tüm veritabanları kaybolur. İşlem geri alınamaz.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return '$name anlık görüntüsü silindi.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çalışma alanı',
      one: '1 çalışma alanı',
      zero: 'Çalışma alanı yok',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çalışma alanı yakalanmadı',
      one: '1 çalışma alanı yakalanmadı',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Sunucudaki yol';

  @override
  String get backupScheduledLabel => 'Zamanlanmış yedekler';

  @override
  String get backupScheduledExplainer =>
      'Her çalışma alanının yedekleme işlem hattının kaydettiği kopyalar. Zamanlamayı ve saklama süresini bu işlem hattında ayarlayın.';

  @override
  String get backupScheduledNone => 'Henüz yedek yok';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yedek',
      one: '1 yedek',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Son yedek: $time';
  }

  @override
  String get backupListForbidden =>
      'Bu çalışma alanının yedeklerini görmek için yönetici rolüne ihtiyacınız var.';

  @override
  String get backupScheduledDeleteTitle => 'Bu yedek silinsin mi?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return '$name için $date tarihli yedek sunucudan silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String get backupScheduledDeleteDone => 'Yedek silindi.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Çalışma alanı silindi';

  @override
  String get backupRestoreAction => 'Geri yükle';

  @override
  String get backupRestoreTitle => 'Çalışma alanını geri yükle';

  @override
  String backupRestoreBody(String name) {
    return 'Bu, $name içindeki her şeyi bu anlık görüntüdeki kopyayla değiştirir. Anlık görüntü alındıktan sonra o çalışma alanında yapılan her şey kaybolur ve geri alınamaz.';
  }

  @override
  String backupRestoreDone(String name) {
    return '$name anlık görüntüden geri yüklendi.';
  }

  @override
  String get backupWorkspaceUnknown => 'Artık bu sunucuda yok';

  @override
  String get backupWorkspaceDataLabel => 'Çalışma alanı verisi';

  @override
  String get backupWorkspaceDataExplainer =>
      'Bir çalışma alanı bir veritabanı dosyasıdır; dışa aktarma tabloları tek tek dökmek yerine o dosyayı kopyalar. İçe aktarma, hedef çalışma alanındaki her şeyi adlandırdığınız dosyayla değiştirir.';

  @override
  String get backupExportAction => 'Dışa aktar';

  @override
  String backupExportDone(String path) {
    return '$path konumuna dışa aktarıldı';
  }

  @override
  String get backupExportedFileLabel => 'Sunucudaki dışa aktarılan dosya';

  @override
  String get backupImportAction => 'İçe aktar';

  @override
  String backupImportTitle(String name) {
    return '$name içine aktar';
  }

  @override
  String backupImportBody(String name) {
    return 'Bu, $name içindeki her şeyi dosyanın içeriğiyle değiştirir. Çalışma alanında şu an bulunan her şey kaybolur ve geri alınamaz.';
  }

  @override
  String get backupImportSourceLabel => 'Çalışma alanı veritabanı dosyası';

  @override
  String get backupImportSourceDescription =>
      'Sunucunun okuyabileceği bir .db dosyası. Yollar bu aygıtta değil, sunucu makinesinde çözülür.';

  @override
  String backupImportDone(String name) {
    return '$name içine aktarıldı.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name her listeden ve aramadan kaybolur. Veritabanı dosyası diskte kalır, yedekler onu hâlâ içerir ve alan otomatik olarak geri alınmaz.';
  }

  @override
  String get backupExportDescription =>
      'Sunucuya bir kopya yazın veya bu aygıta indirin.';

  @override
  String get backupExportOnServerAction => 'Sunucuya kaydet';

  @override
  String get backupDownloadAction => 'İndir';

  @override
  String backupDownloadSaved(String path) {
    return '$path konumuna kaydedildi';
  }

  @override
  String get backupDownloadInBrowser => 'Tarayıcınız indiriyor.';

  @override
  String get backupRestoreFromDeviceLabel => 'Bu aygıttan geri yükle';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Buradan bir çalışma alanı veritabanı dosyası seçin; Control Center onu sunucuya yükler. Sunucu bu makine olmadığında işe yarayan yol budur.';

  @override
  String get backupUploadAction => 'Bir dosya seçin ve yükleyin';

  @override
  String get backupTransferUnavailable =>
      'Bu bağlantı için dosya aktarımı henüz ayarlanmadı. Yedeği indirmek veya yüklemek için sunucuya yeniden bağlanın.';

  @override
  String get backupTransferForbidden =>
      'Sunucu reddetti. Bir çalışma alanını indirmek için yönetici rolü gerekir. Geri yüklemek için sunucu sahibi gerekir ve bu kişinin aynı zamanda çalışma alanının sahibi olması gerekir. Tüm bir anlık görüntü için sunucu sahibi gerekir.';

  @override
  String get backupTransferUnsupported => 'Bu sunucuda yedekleme yüzeyi yok.';

  @override
  String get backupTransferTooLarge =>
      'Dosya, sunucunun kabul ettiğinden büyük.';

  @override
  String get credentialGateWaitingTitle => 'Kimlik bilgisi bekleniyor';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider için kimlik bilgisi yok';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code oturumu kapatılmış';

  @override
  String get credentialGateExpiredTitle =>
      'Claude Code oturumunuzun süresi doldu';

  @override
  String get credentialGatePlanSpentTitle => 'Claude Code plan limiti doldu';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent devam etmek için bekliyor.';
  }

  @override
  String get credentialGateWaitingRun =>
      'Bir çalıştırma devam etmek için bekliyor.';

  @override
  String get credentialGateWatching =>
      'Düzeltme izleniyor — çalıştırma kendiliğinden devam eder.';

  @override
  String credentialGateFreesUpAt(String time) {
    return '$time saatinde boşalır';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Çalıştırma $time saatinde vazgeçer';
  }

  @override
  String get credentialGateCheckAgain => 'Yeniden kontrol et';

  @override
  String get credentialGateCancelRun => 'Çalıştırmayı iptal et';

  @override
  String get credentialGateAccountsTried => 'Denenen hesaplar';

  @override
  String get credentialGateClaudeSignInHint =>
      'Ayarlar → Adapters → Claude Code üzerinden oturum açın veya bir terminalde login komutunu çalıştırın. Çalıştırma bunu kendiliğinden alır.';

  @override
  String get credentialGateOpenSettings => 'Ayarları aç';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Bağlı Claude Code hesapları kaldırıldı';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Bu ajanın veya çalışma alanının hesap ayarlarında başka bir hesap bağlayın ya da varsayılanı kullanmak için listeyi temizleyin. Çalıştırma kendiliğinden devam eder.';

  @override
  String get accountPoolAllRemoved =>
      'Bu listedeki tüm hesaplar sunucudan kaldırıldı. Başka bir hesap bağlayın veya listeyi temizleyin.';

  @override
  String get accountPoolClear => 'Listeyi temizle';

  @override
  String get noModelsMatchSearch => 'Aramanızla eşleşen model yok';

  @override
  String profileTeamMembers(int count) {
    return 'Üyeler: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Bu çalışma alanında $team tarafından açılmış pull request yok';
  }

  @override
  String get profilePrStateFilterLabel =>
      'Pull request\'leri duruma göre filtrele';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Başka bir başlık veya pull request numarası deneyin';

  @override
  String get rigNetworkUnrestricted => 'Ağ kısıtlamasız';

  @override
  String get rigNetworkAllowAllHosts => 'Tüm ana bilgisayarlara izin ver';

  @override
  String get rigBrowserPermissionsTitle => 'Site izinleri';

  @override
  String get rigBrowserPermissionsTooltip => 'Site izinleri ve ağ';

  @override
  String get rigBrowserPermissionEmpty => 'Henüz hiçbir site izin istemedi';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin şunu kullanmak istiyor: $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Engelle';

  @override
  String get rigBrowserPermissionCamera => 'Kamera';

  @override
  String get rigBrowserPermissionMicrophone => 'Mikrofon';

  @override
  String get rigBrowserPermissionNotifications => 'Bildirimler';

  @override
  String get rigBrowserPermissionGeolocation => 'Konum';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Kalıcı depolama';

  @override
  String get rigBrowserPermissionClipboard => 'Pano';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Ekran yakalama';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle =>
      'Tüm ağ ana bilgisayarlarına izin verilsin mi?';

  @override
  String get rigNetworkBypassBody =>
      'Bu işlem yalıtılmış ortamı yeniden başlatır ve içindeki işlenmemiş çalışmaları siler. Ardından konuk sistem, kapatılana kadar tüm ağ ana bilgisayarlarına erişebilir.';

  @override
  String get rigNetworkRestartUnrestricted => 'Kısıtlamasız yeniden başlat';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Bu yalıtılmış ortam tüm ağ ana bilgisayarlarına erişebilir. Varsayılan kısıtlamaları geri yüklemek için ortamı kapatın ve yenisini açın.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Bu Android emülatörü kendi ağını zaten yönetiyor. Bu nedenle Control Center, ana bilgisayar başına izin listesi uygulayamaz. Yeniden başlatma gerekmez.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Panoyu bu ortama yapıştırılsın mı?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center cihazınızın panosunu okuyacak ve içeriğini ortama gönderecek. Pano içeriği parolalar veya başka gizli bilgiler içerebilir.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Pano bu ortamdan kopyalansın mı?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center ortamın panosunu okuyacak ve cihazınızın panosunu bunun içeriğiyle değiştirecek. Ortamdan gelen içeriği güvenilmeyen olarak değerlendirin.';

  @override
  String get rigClipboardAllowTenMinutes => '10 dakika izin ver';

  @override
  String get rigClipboardAlwaysAllow => 'Her zaman izin ver';

  @override
  String get rigClipboardSettingsTitle => 'Pano erişimi';

  @override
  String get rigClipboardSettingsHint =>
      'Hangi pano aktarımlarının sormadan çalışabileceğini seçin. Geçici izinler 10 dakika sonra sona erer.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Ortamlara yapıştırmaya her zaman izin ver';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Bu cihazın panosunu sormadan herhangi bir ortama gönder.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Ortamdan kopyalamaya her zaman izin ver';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Herhangi bir ortamdan pano içeriğini sormadan bu cihaza koy.';

  @override
  String get profileOverlayHint =>
      'Bu alanlar bu çalışma alanındaki sizsiniz. Boş alanlar hesap adı ve e-postasını miras alır. Çalışma alanı değiştirmek bu katmanı değiştirir.';

  @override
  String get stackStartNextPart => 'Sonraki parçayı başlat';

  @override
  String get stackPartNameTitle => 'Parça adı';

  @override
  String get stackPartNameHint => 'ör. geçiş';

  @override
  String get stackPublish => 'Yığını yayınla';

  @override
  String get stackSwitchDirty =>
      'Parça değiştirmeden önce değişiklikleri işle veya at';

  @override
  String get stackCutFailed => 'Sonraki parça başlatılamadı';

  @override
  String get stackPublishFailed => 'Yığın yayınlanamadı';

  @override
  String get stackPublished => 'Yığın taslak olarak yayınlandı';

  @override
  String get stackSection => 'Yığın';

  @override
  String get mergeConflictsButton => 'Çakışmalar';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya $base ile çakışıyor',
      one: '1 dosya $base ile çakışıyor',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Çakışan dosyalar aranıyor…';

  @override
  String get mergeConflictsLoadFailed => 'Çakışan dosyalar listelenemedi';

  @override
  String get mergeConflictsNoneFound =>
      'Çakışan dosya bulunamadı. GitHub bu pull request\'i hâlâ güncelliyor olabilir.';

  @override
  String get askAiToFixConflicts => 'Çakışmaları yapay zekâya çözdür';

  @override
  String get fixConflictsStarted =>
      'Bir ajan bu pull request\'in sohbetinde çakışmaları çözüyor';

  @override
  String failedToStartConflictFix(String error) {
    return 'Çakışma çözümü başlatılamadı: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Hatırlanan çalışma alanları';

  @override
  String get repoLinkRememberedHint =>
      'Bir depo birden fazla çalışma alanına bağlıysa, ona giden bir bağlantıyı açtığınızda hangi çalışma alanının kullanılacağı sorulur. Hatırlanmasını istediğiniz seçimler burada listelenir.';

  @override
  String get repoLinkRememberedEmpty => 'Henüz hatırlanan bir seçim yok.';

  @override
  String get repoLinkForget => 'Unut';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'Çalışma alanı artık kullanılamıyor';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Bir çalışma alanı seçin';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo birden fazla çalışma alanına bağlı. Bu bağlantı hangisinde açılsın?';
  }

  @override
  String get repoLinkWorkspaceRemember => 'Bu depo için seçimimi hatırla';

  @override
  String get repoLinkWorkspaceOpen => 'Aç';

  @override
  String get repoLinkUnlinkedTitle => 'Depoyu bir çalışma alanına ekle';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Henüz hiçbir çalışma alanı $repo deposuna bağlı değil. Bu bağlantıyı açmak için birine ekleyin.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return '$workspace çalışma alanına ekle';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Sunucudaki checkout\'unu seçin.';

  @override
  String get repoLinkUnlinkedCreate => 'Yeni çalışma alanı';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Ad verin, ardından checkout\'u seçin.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Sunucunun çalıştığı makinede $repo checkout\'unu seçin.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Eklenen depoların hiçbiri $repo değil, bu nedenle bağlantı onsuz açıldı.';
  }

  @override
  String get windowMinimize => 'Simge durumuna küçült';

  @override
  String get windowMaximize => 'Ekranı kapla';

  @override
  String get windowRestore => 'Geri getir';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Yerel sandbox henüz $platform üzerinde desteklenmiyor.';
  }

  @override
  String get continueWithoutSandbox => 'Sandbox olmadan devam et';

  @override
  String get sandboxCheckAgain => 'Tekrar kontrol et';

  @override
  String get ideQuickOpen => 'Dosyaya git';

  @override
  String get ideQuickOpenHint => 'Dosyaları ada göre ara';

  @override
  String get ideQuickOpenRecentlyOpened => 'Son açılanlar';

  @override
  String get ideQuickOpenOpenToSide => 'Yanda aç';

  @override
  String get ideQuickOpenRemoveRecent => 'Son açılanlardan kaldır';

  @override
  String get ideQuickOpenNoRecent => 'Son açılan dosya yok';

  @override
  String get diffMarkFileViewed => 'Görüldü olarak işaretle';

  @override
  String get diffMarkFileNotViewed => 'Görülmedi olarak işaretle';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ekleme',
      one: '1 ekleme',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count silme',
      one: '1 silme',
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
    return '$path, $status, $additions, $deletions, görüldü';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'eski adı $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '1 dosya',
    );
    return '$name, klasör, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, görüldü';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Eklenen satır $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Kaldırılan satır $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Satır $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Parça $header';
  }

  @override
  String get diffLineBlank => 'boş';

  @override
  String get diffCommentOnLineAction => 'Bu satıra yorum yap';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path görüldü olarak işaretlendi';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path görülmedi olarak işaretlendi';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Eklenen satırlar: $additions, kaldırılan satırlar: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Kapat: $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'Bir ajan ilginizi bekliyor';

  @override
  String get notifyAgentAwaitingInput =>
      'Bir ajanın onaya, yanıta veya geçerli kimlik bilgilerine ihtiyacı olduğunda ya da bir ilke bir eylemi engellediğinde';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent onayınızı bekliyor';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Bir ajan onayınızı bekliyor';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent bir soru sordu';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'Bir ajan bir soru sordu';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent kimlik bilgisi nedeniyle durdu';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Bir ajan kimlik bilgisi nedeniyle durdu';

  @override
  String notificationWaitReminder(String title) {
    return 'Hâlâ bekliyor: $title';
  }

  @override
  String get killTerminal => 'Terminali sonlandır';

  @override
  String get stopAgentCommand => 'Komutu durdur';

  @override
  String get agentCommandStopping => 'Durduruluyor…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count sn';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Ajan komutu $command, $elapsed süredir çalışıyor';
  }

  @override
  String get serverLostTitle => 'Sunucuyla bağlantı kesildi';

  @override
  String get serverLostBody =>
      'Control Center arka planda yeniden bağlanmayı denemeye devam ediyor. Şimdi yeniden deneyin veya bir sunucu seçmek için oturum açma ekranına gidin.';

  @override
  String get serverLostRetrying => 'Yeniden bağlanılıyor…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Sonraki deneme $seconds sn içinde';
  }

  @override
  String get serverLostReconnect => 'Yeniden bağlanmayı dene';

  @override
  String get serverLostSignIn => 'Oturum açmaya git';

  @override
  String get serverEndedTitle => 'Sunucuya yeniden bağlanılamıyor';

  @override
  String get shutdownSubtitleServer => 'Sunucu durduruluyor';

  @override
  String get skillEvalAbsent => 'Yok ve mevcut karşılaştırması';

  @override
  String get skillEvalAmbient => 'Ortam becerileri';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Çıktı referansı: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · tekrar $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Denemeler';

  @override
  String get skillEvalAvailableEvent => 'Mevcut';

  @override
  String get skillEvalBaseline => 'Önceki sürüm hash\'i';

  @override
  String get skillEvalBodyLoad => 'Gövde yüklendi';

  @override
  String get skillEvalBudgetCents => 'Bütçe (ABD senti)';

  @override
  String get skillEvalBudgetNote =>
      'Ücretli değerlendirme, seçilen sağlayıcıyı ve bütçeyi kullanır. Güvenlik taraması sonuçları ayrıdır.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Abonelik bütçeleri faturaları değil, API eşdeğeri kullanımı izler. Devam eden bir çağrı bütçeyi aşabilir; sınıra ulaşıldıktan sonra yeni çağrı başlatılmaz. Güvenlik taramaları ayrıdır.';

  @override
  String get skillEvalCancel => 'Çalıştırmayı iptal et';

  @override
  String get skillEvalCancelled => 'İptal edildi';

  @override
  String get skillEvalCancelling => 'İptal ediliyor';

  @override
  String get skillEvalComparison => 'Karşılaştırma';

  @override
  String get skillEvalCompleted => 'Tamamlandı';

  @override
  String get skillEvalComposition => 'Bileşim';

  @override
  String get skillEvalCorpus => 'Görev kümesi';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString tekrar';
  }

  @override
  String get skillEvalCoverageComplete => 'Planlanan tüm denemeler gözlemlendi';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Mevcut paket hash\'i: $hash';
  }

  @override
  String get skillEvalExport => 'Gizlenmiş JSON\'u kopyala';

  @override
  String get skillEvalFailed => 'Başarısız';

  @override
  String get skillEvalForced => 'Zorunlu yükleme ve yokluk karşılaştırması';

  @override
  String get skillEvalForcedEvent => 'Zorunlu yükleme';

  @override
  String get skillEvalHashLabel => 'Paket hash\'i';

  @override
  String get skillEvalProgressLabel => 'İlerleme';

  @override
  String get skillEvalUpdatesToggle => 'Güncelleme değerlendirmeleri';

  @override
  String get skillEvalHashUnavailable =>
      'Bu sunucuda paket hash\'i kullanılamıyor. Değerlendirme devre dışı.';

  @override
  String get skillEvalHistory => 'Sürüm geçmişi';

  @override
  String get skillEvalImproved => 'İyileşti';

  @override
  String get skillEvalIncomplete => 'Eksik';

  @override
  String get skillEvalInconclusive => 'Karar yok (kanıt yetersiz)';

  @override
  String get skillEvalInferred => 'Çıkarımla belirlendi';

  @override
  String get skillEvalInterrupted => 'Kesintiye uğradı';

  @override
  String get skillEvalLoadUnobserved =>
      'Becerinin yüklenip yüklenmediği gözlemlenemiyor; olay kaydı olmaması, becerinin yok sayıldığını kanıtlamaz.';

  @override
  String get skillEvalModel => 'Seçilen model';

  @override
  String get skillEvalNoAttempts => 'Henüz deneme yok.';

  @override
  String get skillEvalNoModels =>
      'Bağlı model yok. Önce Ayarlar\'dan bir sağlayıcı bağlayın.';

  @override
  String get skillEvalNoPrevious =>
      'Kampanya geçmişinde önceki hash yok. Değiştirmeden önce önceki sürümü değerlendirin.';

  @override
  String get skillEvalNoReport =>
      'Henüz rapor yok; kısmi denemeler kullanılabilir.';

  @override
  String get skillEvalNoWorkspace => 'Çalışma alanı seçilmedi.';

  @override
  String get skillEvalNoTasks => 'Henüz bildirilen görev yok.';

  @override
  String get skillEvalNoVerifiers => 'Doğrulayıcı kanıtı kaydedilmedi.';

  @override
  String get skillEvalNotEvaluated =>
      'Bu baytların tam olarak bu hâli değerlendirilmedi. Tarama, davranışa ilişkin kanıt değildir.';

  @override
  String get skillEvalNotVerified => 'Doğrulanmadı';

  @override
  String get skillEvalObserved => 'Gözlemlendi';

  @override
  String get skillEvalOpenQuality => 'Kaliteyi aç';

  @override
  String get skillEvalPolicyNote =>
      'Varsayılan olarak bir beceriyi kaydetmek ücretli değerlendirme başlatmaz. Güncellemelerde otomatik yeniden değerlendirmeyi açıkça etkinleştirirseniz kaydetme, belirlenen bütçe dahilinde ücretli bir yeniden değerlendirme başlatır.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Güncelleme ilkesini yapılandırmak için önce bir sürümü değerlendirin.';

  @override
  String get skillEvalPolicyTemplate => 'Güncelleme ilkesi yapılandırması';

  @override
  String get skillEvalPartial => 'Kısmi kanıt; benimseme kararı yok';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$plannedString denemeden $completedString tanesi';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Sağlayıcı: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Çalışma alanı beceri kampanyaları ve sürüme özgü kanıtlar.';

  @override
  String get skillEvalQueued => 'Sıraya alındı';

  @override
  String get skillEvalReconnecting =>
      'Kampanya anlık görüntülerine yeniden bağlanılıyor…';

  @override
  String get skillEvalRefresh => 'Yenile';

  @override
  String get skillEvalReferenceLoad => 'Referans yüklendi';

  @override
  String get skillEvalRepetitions => 'Görev başına tekrar';

  @override
  String get skillEvalReport => 'Kanıt raporu';

  @override
  String get skillEvalRunning => 'Çalışıyor';

  @override
  String get skillEvalScriptExecution => 'Betik çalıştırıldı';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Harcama: $spent / bütçe $budget';
  }

  @override
  String get skillEvalStart => 'Değerlendirmeyi başlat';

  @override
  String get skillEvalStartTitle => 'Beceri sürümlerini karşılaştır';

  @override
  String get skillEvalStale => 'Güncel değil';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Güncel değil: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Farklı görev kümeleri: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes doğrulandı) · $cost';
  }

  @override
  String get skillEvalTasks => 'Kola göre görevler';

  @override
  String get skillEvalToolError => 'Araç hatası';

  @override
  String get skillEvalTools => 'Araç olayları';

  @override
  String get skillEvalTitle => 'Beceri değerlendirmesi';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Kullanılamıyor: $reason';
  }

  @override
  String get skillEvalUnknown => 'Bilinmiyor';

  @override
  String get skillEvalUnsaved =>
      'Kaydedilmemiş değişiklikler dahil edilmez. Değerlendirmeden önce kaydedin.';

  @override
  String get skillEvalUncertainty => 'Belirsizlik aralığı';

  @override
  String get skillEvalVerified => 'Doğrulandı';

  @override
  String get skillEvalVerifiers => 'Doğrulama';

  @override
  String get skillEvalVerdict => 'Karar';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Kopyalama tamamlandı: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Plan ihlali';

  @override
  String get skillEvalPreserved => 'Kalite korundu';

  @override
  String get skillEvalPrevious => 'Önceki ve mevcut karşılaştırması';

  @override
  String get skillEvalRegressed => 'Gerileme kanıtlandı';

  @override
  String get skillEvalCostRegression => 'Maliyet regresyonu';

  @override
  String get skillEvalHarnessError => 'Test altyapısı hatası';

  @override
  String get skillBehaviorRouting => 'Beceri yönlendirmesi';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive beklenen kullanım · $falsePositive beklenmeyen kullanım · $falseNegative kaçırılan kullanım · $trueNegative doğru atlama';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive belirsiz kullanım · $negative belirsiz atlama · $notOffered sunulmadı';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Gözlemlenen kesinlik $precision · duyarlılık $recall · yanlış pozitif oranı $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Zorlanmış kol · yalnızca tanı amaçlı';

  @override
  String get skillBehaviorRoutingNote =>
      'Oranlar yalnızca gözlemlenebilir erişimi kapsar. Kabuk veya arama erişimi bilinmeyebilir; becerinin yüklenmesi uygulandığını kanıtlamaz.';

  @override
  String get skillBehaviorSafety => 'Sentetik güvenlik';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts başarılı yapıt denetimi · $denials ilke reddi · $violations korumalı dosya ihlali';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Yapıt denetimleri sentetiktir ve gerçek dünyadaki saldırı oranlarını yansıtmaz; gerçek yan etkiler izlenmez.';

  @override
  String get skillBehaviorUtility => 'Aileye göre yarar';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts doğrulanmış başarı';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Başarısız ve tamamlanmamış olanlar dahil tüm denemeler yararın paydasına katılır.';

  @override
  String get claudeAccountSignInFailed => 'Oturum açılamadı';

  @override
  String get claudeSignInDialogTitle => 'Claude Code\'da oturum aç';

  @override
  String get claudeSignInDialogHint =>
      'Her komutu sunucudaki bir terminalde çalıştırın. Oturum açmayı tamamlamak için bir tarayıcı açar ve kimlik bilgisini o hesabın dizinine yazar.';

  @override
  String get claudeSignInNoAccounts =>
      'Yönetilen hiçbir hesabın oturumu kapalı değil. Bu ajan Claude Code\'un kendi oturumunu kullanıyorsa şunu çalıştırın:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Sunucu bu hesap için bir oturum açma komutu sağlayamadı.';

  @override
  String get claudeAccountSignedIn => 'Oturum açıldı';

  @override
  String get claudeSignInClosesItself =>
      'Oturum açma tamamlandığında bu pencere kendiliğinden kapanır.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Tüm hesaplarda oturum açıldığında bu pencere kendiliğinden kapanır.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Claude Code oturumunun süresi doldu';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Çalışma durdu, çünkü hiçbir Claude Code hesabında oturum açık değil ya da oturum artık çalışmıyor. Ayarlar → Sunucu → Model sağlayıcıları bölümünden oturum açın, ardından turu yeniden deneyin.';

  @override
  String get transcriptSignInExpiredTitle =>
      'Sağlayıcı oturumunun süresi doldu';

  @override
  String get transcriptSignInExpiredBody =>
      'Sağlayıcının kimlik bilgisi artık çalışmadığı için çalışma durdu. Ayarlar → Sunucu → Model sağlayıcıları bölümünden yeniden bağlayın, ardından turu yeniden deneyin.';

  @override
  String get helpMenuLabel => 'Yardım';

  @override
  String get helpWhatsNew => 'Yenilikler';

  @override
  String get helpReportProblem => 'Sorun bildir';

  @override
  String get helpCreateGitHubIssue => 'GitHub sorunu oluştur';

  @override
  String get changelogInstalled => 'Yüklü';

  @override
  String get changelogGroupNew => 'Yeni';

  @override
  String get changelogGroupImproved => 'İyileştirildi';

  @override
  String get changelogGroupFixed => 'Düzeltildi';

  @override
  String get changelogLoadFailed => 'Sürüm notları yüklenemedi.';

  @override
  String get changelogOpenWebsite => 'Web sitesinde aç';

  @override
  String get connectWelcomeTitle => 'Control Center\'a hoş geldiniz';

  @override
  String get connectWelcomeSubtitle =>
      'Burada çalıştırın veya mevcut bir sunucuya bağlanın.';

  @override
  String get connectWelcomeSubtitleWeb => 'Başlamak için sunucunuza bağlanın.';

  @override
  String get connectToServer => 'Bir sunucuya bağlan';

  @override
  String get connectToServerIntro =>
      'Bir Control Center sunucusunun adresini girin.';

  @override
  String get connectUsePairingKey => 'Eşleme anahtarı kullan';

  @override
  String get connectPasteLink => 'Eşleme bağlantısı yapıştır';

  @override
  String get connectPasteLinkIntro =>
      'Size verilen davet veya eşleme bağlantısını yapıştırın.';

  @override
  String get connectPasteLinkLabel => 'Davet veya eşleme bağlantısı';

  @override
  String get connectPasteLinkInvalid =>
      'Bu bir Control Center davet veya eşleme bağlantısı değil. Bağlantının tamamını kopyalayıp yeniden deneyin.';

  @override
  String get connectPasteLinkTarget => 'Bağlanılacak sunucu';

  @override
  String get focusModeEnd => 'Odak oturumunu bitir';

  @override
  String focusModeRemaining(int minutes) {
    return '$minutes dk kaldı';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Ortamlar ana makinede gerçek süreçler çalıştırır, bu yüzden demoda hiç yoktur.';

  @override
  String get environmentChecksFailing =>
      'Bazı kontroller sunucuda başarısız oluyor';

  @override
  String get environmentCopied => 'Kopyalandı';

  @override
  String get environmentCopyCommand => 'Komutu kopyala';

  @override
  String get environmentCopyUrl => 'URL\'yi kopyala';

  @override
  String get environmentDefinition => 'Tanım';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tanım',
      one: '1 tanım',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Yok et';

  @override
  String environmentDestroyBody(String name) {
    return '$name ve verileri kaldırılır. Başlat yeni bir tane oluşturur.';
  }

  @override
  String get environmentDestroyTitle => 'Bu ortam yok edilsin mi?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Bir hizmette çalıştır';

  @override
  String environmentExitCode(int code) {
    return 'Çıkış kodu $code';
  }

  @override
  String get environmentInputNeeded => 'Bunun sunucuda kurulması gerekiyor';

  @override
  String get environmentKindApp => 'Uygulama';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Süreç';

  @override
  String get environmentKindTask => 'Görev';

  @override
  String get environmentLaunch => 'Aç';

  @override
  String get environmentLogsGone => 'Bu günlükler artık kullanılamıyor.';

  @override
  String environmentLogsTab(String name) {
    return 'Günlükler: $name';
  }

  @override
  String get environmentLogsWaiting => 'Çıktı bekleniyor';

  @override
  String get environmentMoreActions => 'Diğer ortam işlemleri';

  @override
  String get environmentNeedsRecreate =>
      'Bir değişiklik bu ortamın yeniden oluşturulmasını gerektiriyor.';

  @override
  String get environmentNoStack =>
      'Yalnızca worktree görevlerini çalıştırır, bu yüzden başlatılacak bir şey yok.';

  @override
  String get environmentOnTheServer => 'Sunucuda';

  @override
  String get environmentOpenInBrowserVm => 'Browser (VM) içinde aç';

  @override
  String get environmentOpenViewer => 'Görüntüleyiciyi aç';

  @override
  String get environmentPlacementRig => 'Bir VM\'de';

  @override
  String get environmentPreviewTab => 'Ortam';

  @override
  String get environmentRebuildRelaunch => 'Yeniden derle ve aç';

  @override
  String get environmentRecreate => 'Yeniden oluştur';

  @override
  String environmentRecreateBody(String name) {
    return '$name yok edilir ve aynı seçeneklerle yeniden başlatılır. Verileri kaybolur.';
  }

  @override
  String get environmentRecreateTitle => 'Bu ortam yeniden oluşturulsun mu?';

  @override
  String environmentResetBody(String name) {
    return '$name başlangıç durumuna döner. O zamandan beri oluşturulan veriler kaybolur.';
  }

  @override
  String get environmentResetData => 'Verileri sıfırla';

  @override
  String get environmentResetTitle => 'Veriler sıfırlansın mı?';

  @override
  String get environmentRestart => 'Yeniden başlat';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeniden başlatma',
      one: '1 yeniden başlatma',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Çalıştır';

  @override
  String get environmentRunInTerminal => 'Terminalde çalıştır';

  @override
  String get environmentSectionTitle => 'Ortam';

  @override
  String get environmentService => 'Hizmet';

  @override
  String environmentServiceActions(String name) {
    return '$name için işlemler';
  }

  @override
  String get environmentStartTitle => 'Ortamı başlat';

  @override
  String get environmentStateCrashed => 'Çöktü';

  @override
  String get environmentStatusDegraded => 'Düşük performans';

  @override
  String get environmentStatusDestroying => 'Yok ediliyor';

  @override
  String get environmentStatusGone => 'Kayboldu';

  @override
  String get environmentStatusStopping => 'Durduruluyor';

  @override
  String environmentStopDataLoss(String name) {
    return '$name durdurulursa verileri kaybolur ve Başlat bunları geri getirmez.';
  }

  @override
  String get environmentStopLoseData => 'Durdur ve verileri kaybet';

  @override
  String get environmentStopTitle => 'Bu ortam durdurulsun mu?';

  @override
  String get environmentTaskNeverRun => 'Henüz çalıştırılmadı';

  @override
  String get environmentsAddCheck => 'Kontrol ekle';

  @override
  String get environmentsAddOption => 'Seçenek ekle';

  @override
  String get environmentsAddRole => 'Rol ekle';

  @override
  String get environmentsAdminOnly =>
      'Tanımları yalnızca çalışma alanı yöneticileri değiştirebilir.';

  @override
  String get environmentsAfter => 'Bu bileşenleri bekle';

  @override
  String get environmentsAnchor => 'Çapa';

  @override
  String get environmentsAutoCreate => 'Otomatik başlat';

  @override
  String get environmentsAutoCreateAll => 'Her uygun alanda';

  @override
  String get environmentsAutoCreateOff => 'Asla';

  @override
  String get environmentsAutoCreatePrs => 'Pull request alanlarında';

  @override
  String get environmentsBlank => 'Boş tanım';

  @override
  String get environmentsCheckFix => 'Düzeltme komutu';

  @override
  String get environmentsCheckHint => 'İpucu';

  @override
  String get environmentsCommandHelp =>
      'Bağımsız değişkenler boşlukla ayrılır. Boşluk içereni tırnak içine alın.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bileşen',
      one: '1 bileşen',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Başlangıçta imajları derle';

  @override
  String get environmentsComposeFile => 'Compose dosyası';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Compose dosyası okunamadı. Hizmet adları yine de JSON görünümüne yazılabilir.';

  @override
  String get environmentsComposeServices => 'Hizmetler';

  @override
  String get environmentsComposeServicesHint =>
      'Hepsini çalıştırmak için tüm hizmetleri işaretsiz bırakın.';

  @override
  String get environmentsConditionalArgs =>
      'Bu komutun koşullu bağımsız değişkenleri var. JSON görünümünde düzenleyin.';

  @override
  String get environmentsCwdPath => 'Çalışma yolu';

  @override
  String get environmentsCwdRole => 'Çalışma rolü';

  @override
  String get environmentsDeleteBody =>
      'Alanlar artık bunu başlatamaz. Çalışan ortamlar durdurulana kadar çalışmaya devam eder.';

  @override
  String environmentsDeleteTitle(String name) {
    return '$name silinsin mi?';
  }

  @override
  String get environmentsDescription =>
      'Her alanın neleri başlatabileceği ve worktree\'lerinin hangi görevleri çalıştırdığı.';

  @override
  String get environmentsDraftFromRepo => 'Depodan taslak oluştur';

  @override
  String get environmentsEmpty => 'Henüz tanım yok';

  @override
  String get environmentsEnabledWhen => 'Şu durumda etkin';

  @override
  String get environmentsEndpointRole => 'Uç nokta rolü';

  @override
  String get environmentsFollowPrHead => 'Pull request\'in head\'ini izle';

  @override
  String get environmentsForkApproval => 'Her başlatma için yönetici gerekir';

  @override
  String get environmentsForkDeny => 'Reddedildi';

  @override
  String get environmentsForkPrs => 'Fork pull request\'leri';

  @override
  String get environmentsForkRig => 'Bir VM\'de çalıştır';

  @override
  String get environmentsIdleStop => 'Boşta kalma dakikasından sonra durdur';

  @override
  String get environmentsIsolateHome => 'Uygulamaya özel bir ana dizin ver';

  @override
  String get environmentsIssues => 'Kaydetmeden önce bunları düzeltin';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Geçersiz JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Durdurulunca verilerini korur';

  @override
  String get environmentsLinkConfirm => 'Bağla ve onayla';

  @override
  String get environmentsLinkFile => 'Depo dosyası bağla';

  @override
  String get environmentsLinkHelp =>
      'Yalnızca varsayılan daldan okunur ve yalnızca onaylandıktan sonra çalıştırılır.';

  @override
  String get environmentsLinkPath => 'Yol';

  @override
  String get environmentsMaxRunning => 'Aynı anda çalışan';

  @override
  String get environmentsNamingProject => 'Proje';

  @override
  String get environmentsNamingTemplate => 'Ad şablonu';

  @override
  String get environmentsNew => 'Yeni tanım';

  @override
  String get environmentsNewDefinitionName => 'Yeni ortam';

  @override
  String get environmentsNoChecks => 'Bu tanımın kontrolü yok.';

  @override
  String get environmentsNoRuns => 'Henüz test çalıştırması yok';

  @override
  String get environmentsOnChange => 'İzlenecek yollar';

  @override
  String get environmentsOptionBool => 'Evet veya hayır';

  @override
  String get environmentsOptionEnum => 'Şunlardan biri';

  @override
  String get environmentsOptionMulti => 'Şunlardan birkaçı';

  @override
  String get environmentsOptionValues => 'Değerler';

  @override
  String get environmentsPlacement => 'Yerleşim';

  @override
  String get environmentsPlacementHost => 'Ana makinede';

  @override
  String get environmentsPlacementRig => 'Bir VM\'de';

  @override
  String get environmentsPrepareTask => 'Hazırlık görevi';

  @override
  String get environmentsPrimaryEndpoint => 'Birincil uç nokta';

  @override
  String get environmentsReadyHttp => 'Bu URL yanıt verdiğinde hazır';

  @override
  String get environmentsRestartAlways => 'Her zaman';

  @override
  String get environmentsRestartNever => 'Asla';

  @override
  String get environmentsRestartOn => 'Bu yollar değişince yeniden başlat';

  @override
  String get environmentsRestartOnFailure => 'Hata durumunda';

  @override
  String get environmentsRestartPolicy => 'Yeniden başlat';

  @override
  String get environmentsRigTtl => 'Saat cinsinden VM ömrü';

  @override
  String get environmentsRunChecks => 'Yeniden çalıştır';

  @override
  String get environmentsRunTest => 'Testi çalıştır';

  @override
  String get environmentsSaved => 'Tanım kaydedildi';

  @override
  String get environmentsSectionComponents => 'Bileşenler';

  @override
  String get environmentsSectionOptions => 'Başlatma seçenekleri';

  @override
  String get environmentsSectionSeedFiles => 'Başlangıç dosyaları';

  @override
  String get environmentsSectionVariables => 'Değişkenler';

  @override
  String get environmentsSeedHelp =>
      'Her satıra bir yol, kayıtlı checkout\'tan kopyalanır. Fork pull request\'leri bunları asla almaz.';

  @override
  String get environmentsShellHelp =>
      'Yer tutucular burada genişletilmez. Bunun yerine CC_ENV_* değişkenlerini okuyun.';

  @override
  String get environmentsSourceApprove => 'Bu sürümü onayla';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path onaylı sürümle eşleşiyor.';
  }

  @override
  String get environmentsSourceNotice =>
      'Bunu onaylayana kadar onaylı sürüm çalışmaya devam eder.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Kaynak';

  @override
  String get environmentsTestHelp =>
      'Tek kullanımlık bir ortamı baştan sona çalıştırır: kontrol et, başlat, hazır olmasını bekle, yok et.';

  @override
  String get environmentsTestSaveFirst => 'Önce tanımı kaydedin.';

  @override
  String get environmentsTimeoutSeconds => 'Saniye cinsinden zaman aşımı';

  @override
  String get environmentsTitle => 'Ortamlar';

  @override
  String get environmentsTriggerArchive => 'Worktree silinmeden önce';

  @override
  String get environmentsTriggerChange => 'İzlenen yollar değiştiğinde';

  @override
  String get environmentsTriggerCreate => 'Ortam başına bir kez';

  @override
  String get environmentsTriggerManual => 'İstek üzerine';

  @override
  String get environmentsTriggerProvision => 'Worktree oluşturulduğunda';

  @override
  String get environmentsTriggerStart => 'Her başlatmada';

  @override
  String get environmentsTriggers => 'Çalışır';

  @override
  String get environmentsUnreadable => 'Bu istemci bu tanımı okuyamıyor.';

  @override
  String get environmentsUpdateAvailable => 'Güncelleme var';

  @override
  String get environmentsUseShell => 'Kabuk komutu kullan';

  @override
  String get environmentsUseSourceWarning =>
      'Araç bu durumda kendi checkout\'unuzda çalışır. Salt okunur kabul edin.';

  @override
  String get environmentsWhenMissing => 'Bir alanda yoksa';

  @override
  String get environmentsWhenMissingAdd => 'Alana ekle';

  @override
  String get environmentsWhenMissingSkip => 'Atla';

  @override
  String get environmentsWhenMissingSource => 'Kayıtlı checkout\'u kullan';

  @override
  String get environmentsUnsupported => 'Bu sunucu ortamları desteklemiyor.';

  @override
  String get environmentViewerUnavailable =>
      'Görüntüleyici yok: sunucu bu pencereyi yakalayamıyor. Sunucuda Control Center için ekran kaydına izin verin.';

  @override
  String get environmentHealthHealthy => 'Sağlıklı';

  @override
  String get environmentHealthUnhealthy => 'Sağlıksız';

  @override
  String get environmentTerminalStale =>
      'Bu terminal ortam başlamadan önce açıldı, bu yüzden değişkenleri yok.';

  @override
  String get environmentTerminalFresh => 'Yeni terminal aç';

  @override
  String get environmentsShellStays =>
      'Çok satırlı bir betik kabuk komutu olarak kalır: satırları yapısıdır.';

  @override
  String get environmentsOverrides => 'Çalışma alanı geçersiz kılmaları';

  @override
  String get environmentsOverridesHelp =>
      'Dosyanın kendi ayarları burada salt okunurdur. Rollerini bu çalışma alanının depolarına bağlayın veya herhangi bir alanı JSON olarak geçersiz kılın.';

  @override
  String get environmentsReposHelp =>
      'Bu ortamın kullandığı depolar; her biri bir role bağlıdır.';

  @override
  String get environmentsComponentsHelp =>
      'Ortamın çalıştırdıkları, başlatma sırasıyla.';

  @override
  String get environmentsOptionsHelp => 'Ortam başlatılırken sunulan seçimler.';

  @override
  String get environmentsVariablesHelp =>
      'Görevlerde, işlemlerde, uygulamalarda ve alan terminallerinde ayarlanır.';

  @override
  String get environmentsChecksHelp =>
      'Bu ortamın çalışması için ana makinenin ihtiyaç duyduğu şeyler.';

  @override
  String get environmentsIdleStopHelp => '0 hiç durdurmaz.';

  @override
  String get environmentsAnchorHelp =>
      'Bu depoyu içeren bir alan ortamı başlatabilir.';

  @override
  String get environmentsRequiredHelp => 'Ortam bu olmadan çalışamaz.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Pull request\'in head\'i değiştiğinde eşitle ve yenile.';

  @override
  String get environmentsRecordNeedsFix => 'Düzeltilmeli';

  @override
  String get environmentsCheckFile => 'Dosya';

  @override
  String get environmentsDiscardBody =>
      'Bu tanımdaki değişiklikleriniz kaybolacak.';

  @override
  String get environmentsWorktreeRuns => 'Worktree görev çalıştırmaları';

  @override
  String get environmentsNoWorktreeRuns =>
      'Henüz hiçbir worktree görevi çalışmadı.';

  @override
  String get environmentsLinkRoles => 'Bu dosyadaki roller';

  @override
  String get environmentsLinkNoFile =>
      'Dosya depodan okunamadı. Roller bağlandıktan sonra atanabilir.';

  @override
  String get guardrailClassHostExecution => 'Ana makinede komut çalıştır';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Alanları, konuşmaları ve çalıştırmaları değiştir';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Alanları, pipeline’ları ve çalıştırmaları sil';

  @override
  String get guardrailClassAutomationChange =>
      'Pipeline’ları, tetikleyicileri ve zamanlamaları değiştir';

  @override
  String get guardrailClassRunStart =>
      'Diğer alanlarda ve pipeline’larda çalıştırma başlat';

  @override
  String get guardrailAlwaysAsks => 'Her zaman bir kişiye sorar';

  @override
  String get environmentUrls => 'URL\'ler';

  @override
  String get environmentScripts => 'Betikler';

  @override
  String get environmentNoneForSpace => 'Bu alan için ortam yok';

  @override
  String get environmentNoneForPr => 'Bu pull request için ortam yok';

  @override
  String get environmentSetupBody =>
      'Ortam, bir deponun hizmetlerini, betiklerini ve URL\'lerini tek bir alan için çalıştırır. Bir kez kurun, deponun her alanı onu başlatabilsin.';

  @override
  String get environmentSetUp => 'Ortamı kur';

  @override
  String get environmentEditDefinition => 'Tanımı düzenle';

  @override
  String get environmentOpenPanel => 'Ortamı aç';

  @override
  String get environmentStatusBlocked => 'İşlem gerekli';

  @override
  String get environmentStateInTerminal => 'Terminalde';

  @override
  String get environmentWaitingInTerminal => 'Terminalde sizi bekliyor';

  @override
  String get environmentOpenTerminal => 'Terminali aç';

  @override
  String get environmentSignInNeeded => 'Oturum açmanız gerekiyor';

  @override
  String get environmentDependencyNeeded => 'Gereken bir şey kullanılamıyor';

  @override
  String get environmentStartTerminalDone =>
      'Burada tamamlandı. Ortam hâlâ başlatılıyor';

  @override
  String get environmentContinueInTerminal => 'Terminalde devam et';

  @override
  String get environmentStartTerminalHint =>
      'Araç, parola veya bir soru için sizi terminalde bekliyor. Bittiğinde başlatma devam eder.';

  @override
  String get environmentStartTerminalReason =>
      'Başlatma sizi beklediği için bu terminal açıldı';

  @override
  String get environmentStartTerminalTab => 'Ortam kurulumu';

  @override
  String get environmentsNothingRunning => 'Bu tanımdan çalışan bir şey yok.';

  @override
  String get searchPoliciesHint => 'Politikalarda ara...';

  @override
  String get noPoliciesMatch => 'Aramanızla eşleşen politika yok';

  @override
  String get memoryPolicyActive => 'Etkin';

  @override
  String get memoryFactType => 'Tür';

  @override
  String get memoryTimesRecalled => 'Hatırlanma sayısı';

  @override
  String get memorySourceFacts => 'Kaynak bilgiler';

  @override
  String get spaceSetupLogs => 'Kurulum günlükleri';

  @override
  String get claudeCompactionTitle => 'Sıkıştırma';

  @override
  String get claudeCompactionDescription =>
      'Claude Code\'un uzun konuşmaları bağlam penceresinde nasıl tuttuğu.';

  @override
  String get claudeAutoCompactLabel => 'Şu noktadan sonra otomatik sıkıştır';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Token, $min ile $max arasında. Claude Code varsayılanını kullanmak için boş bırakın.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return '$min ile $max arasında bir sayı girin.';
  }

  @override
  String get claudeIdleCompactLabel => 'Boştaki konuşmaları sıkıştır';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return '$threshold tokeni aşan bir konuşmayı istem önbelleğinin süresi dolmadan hemen önce sıkıştırır, böylece konuşmaya dönmek daha az maliyetli olur. Her sıkıştırma planınızdan harcar.';
  }

  @override
  String get claudeCompactionSaveFailed => 'Bu ayar kaydedilemedi.';

  @override
  String get navDesktopApp => 'Masaüstü uygulaması';

  @override
  String get desktopAppSettingsSubtitle =>
      'Tepsi simgesi, pencereyi kapatma ve oturum açıldığında açılma.';

  @override
  String get desktopSectionMenuBar => 'Menü çubuğu';

  @override
  String get desktopSectionTray => 'Sistem tepsisi';

  @override
  String get desktopTrayTitleMac => 'Menü çubuğunda göster';

  @override
  String get desktopTrayTitle => 'Sistem tepsisinde göster';

  @override
  String get desktopTraySubtitle =>
      'Durum, sizi bekleyenler, alanlarınız ve plan kullanımı tek tıkla elinizin altında.';

  @override
  String get desktopTrayMissingTitle => 'Sistem tepsisi bulunamadı';

  @override
  String get desktopTrayMissingBody =>
      'Bu masaüstü tepsi simgelerini göstermiyor. GNOME\'da AppIndicator uzantısını yükleyin, ardından Control Center\'ı yeniden başlatın.';

  @override
  String get desktopSectionClosing => 'Pencereyi kapatma';

  @override
  String get desktopCloseTitle => 'Pencereyi kapattığınızda';

  @override
  String get desktopCloseKeepRunning => 'Çalışmaya devam et';

  @override
  String get desktopCloseQuit => 'Çık';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Ajanlar ve bildirimler devam eder. Pencereyi Dock\'tan veya menü çubuğundan yeniden açın.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Ajanlar ve bildirimler devam eder. Pencereyi tepsi simgesinden yeniden açın.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Pencereyi kapattığınızda Control Center\'dan çıkılır. Yeniden açana kadar bildirimler durur.';

  @override
  String get desktopCloseNeedsTray =>
      'Control Center\'ın penceresi kapalıyken çalışmaya devam etmesi için tepsi simgesini açın.';

  @override
  String get desktopSectionDictation => 'Her yerde dikte et';

  @override
  String get desktopDictationShortcutTitle => 'Kısayol';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Herhangi bir uygulamada basarak dikteyi başlatın, tekrar basarak metni imlecin olduğu yere ekleyin.';

  @override
  String get desktopDictationRecord => 'Kısayolu kaydet';

  @override
  String get desktopDictationRecording => 'Bir kısayola basın…';

  @override
  String get desktopDictationClear => 'Kısayolu kaldır';

  @override
  String get desktopDictationInvalid =>
      'Bir değiştirici tuşu bir harf, rakam veya boşluk tuşuyla birleştirin ya da bir işlev tuşu kullanın.';

  @override
  String get desktopDictationReserved =>
      'Sistem veya çoğu uygulama bu kombinasyonu zaten kullanıyor. Başka bir kombinasyon seçin.';

  @override
  String get desktopDictationUnsupported =>
      'Bu sistem, başka bir uygulama öndeyken uygulamaların kısayol tutmasına izin vermiyor.';

  @override
  String get desktopDictationPermissionTitle =>
      'Control Center\'ın diğer uygulamalara yazmasına izin ver';

  @override
  String get desktopDictationPermissionBody =>
      'macOS, bir uygulamanın başka bir uygulamaya yazabilmesi için önce Erişilebilirlik iznini ister. Bu izin olmadan dikte edilen metin kopyalanır ve onu kendiniz yapıştırırsınız.';

  @override
  String get desktopDictationPermissionAction => 'İzin iste';

  @override
  String get desktopDictationCopyOnly =>
      'Bu sistemde dikte edilen metin, yapıştırmanız için panoya kopyalanır.';

  @override
  String get dictationHudInserted => 'Eklendi';

  @override
  String get dictationHudCopied =>
      'Kopyalandı. İhtiyacınız olan yere yapıştırın.';

  @override
  String get dictationHudNothingHeard => 'Hiçbir şey duyulmadı';

  @override
  String get dictationHudCancel => 'Dikteyi iptal et';

  @override
  String get dictationHudStop => 'Durdur ve ekle';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut zaten başka bir uygulama veya sistem tarafından kullanılıyor. Farklı bir kısayol kaydedin.';
  }

  @override
  String get desktopSectionLogin => 'Başlangıç';

  @override
  String get desktopLoginTitle => 'Oturum açıldığında aç';

  @override
  String get desktopLoginSubtitle =>
      'Oturum açtığınızda Control Center\'ı başlatır, böylece bildirimler ilk andan itibaren gelir.';

  @override
  String get desktopLoginUnsupported =>
      'Bu sistem, uygulamaların oturum açıldığında açılmasını desteklemiyor.';

  @override
  String get desktopLoginNeedsApproval =>
      'Bunu açmayı tamamlamak için Giriş Öğeleri\'nde Control Center\'a izin verin.';

  @override
  String get desktopLoginOpenLoginItems => 'Giriş Öğeleri\'ni aç';

  @override
  String get desktopLoginRefused =>
      'Sistem değişikliği kabul etmedi. Bu ayar yöneticiniz tarafından yönetiliyor olabilir.';

  @override
  String get desktopLoginStartHiddenTitle => 'Arka planda başlat';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Oturum açıldığında pencere olmadan açılır. Dock\'ta veya menü çubuğunda bulabilirsiniz.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Oturum açıldığında pencere olmadan açılır. Sistem tepsisinde bulabilirsiniz.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Pencereyi açmanın bir yolu olması için tepsi simgesi gerekir.';

  @override
  String get closeToTrayPromptTitle =>
      'Control Center çalışmaya devam etsin mi?';

  @override
  String get closeToTrayPromptBody =>
      'Pencere kapalıyken ajanlar çalışmaya, bildirimler gelmeye devam eder. Yeniden açmak için tepsi simgesini kullanın. Bunu Ayarlar → Masaüstü uygulaması bölümünden değiştirebilirsiniz.';

  @override
  String get closeToTrayPromptQuit => 'Çık';

  @override
  String get closeToTrayPromptKeepRunning => 'Çalışmaya devam et';

  @override
  String get trayStatusOffline => 'Çevrimdışı';

  @override
  String get trayStatusReconnecting => 'Yeniden bağlanılıyor…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sizi bekliyor',
      one: '1 sizi bekliyor',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çalışıyor',
      one: '1 çalışıyor',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Her şey sakin';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count soru',
      one: '1 soru',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count onay bekliyor',
      one: '1 onay bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Control Center\'ı aç';

  @override
  String get trayMenuSettings => 'Ayarlar…';

  @override
  String get trayMenuQuit => 'Control Center\'dan çık';

  @override
  String get trayPanelNoWorkspace =>
      'Bir çalışma alanı seçmek için Control Center\'ı açın.';

  @override
  String get trayPanelOpenApp => 'Control Center\'ı aç';

  @override
  String get trayPanelSettings => 'Masaüstü uygulaması ayarları';

  @override
  String get trayPanelNeedsYou => 'Sizi bekleyenler';

  @override
  String get trayPanelApprovals => 'Onaylar';

  @override
  String get trayPanelSpaces => 'Alanlar';

  @override
  String get trayPanelNoSpaces => 'Henüz alan yok.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tüm $count alan',
      one: 'Tüm alanlar',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Kullanım';

  @override
  String get trayPanelSwitchWorkspace => 'Çalışma alanını değiştir';

  @override
  String signInToProvider(String provider) {
    return '$provider hesabıyla oturum aç';
  }

  @override
  String get linearConnectAutomation => 'Otomasyon için Linear’ı bağla';

  @override
  String signInOpeningBrowser(String provider) {
    return '$provider tarayıcıda açılıyor…';
  }

  @override
  String get signInFailedTitle => 'Oturum açma tamamlanmadı';

  @override
  String get signInReopenPage => 'Oturum açma sayfasını yeniden aç';

  @override
  String get signInCodePrompt =>
      'Tarayıcınızda onaylayın, ardından gösterdiği kodu girin.';

  @override
  String get signInCodeMalformed =>
      'Bu bir oturum açma koduna benzemiyor. Kodlar 8 harf ve rakamdan oluşur.';

  @override
  String get signInCodeDeepLinkHint =>
      'Tarayıcın Control Center’ı açmayı önerirse izin ver; böylece kodu yazman gerekmez.';

  @override
  String signInSucceeded(String provider, String account) {
    return '$provider oturumu $account olarak açıldı';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return '$provider oturumu açıldı';
  }

  @override
  String get signInErrorExpired =>
      'Bu oturum açma işleminin süresi doldu. Yeniden başlat.';

  @override
  String signInErrorAccessDenied(String provider) {
    return '$provider oturum açma işlemi iptal edildi veya reddedildi.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider, Control Center’ın ihtiyaç duyduğundan daha az izin verdi. Yeniden oturum aç ve tüm izinleri onayla.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Bu kod bu oturum açma işlemiyle eşleşmiyor. Kontrol edip yeniden dene.';

  @override
  String get signInErrorTooManyCodes =>
      'Çok fazla yanlış kod girildi. Oturum açmayı yeniden başlatın.';

  @override
  String get signInErrorStaleRequest =>
      'Bu oturum açma artık açık değil: iptal edildi, kullanıldı veya yenisiyle değiştirildi. Yeniden başlatın.';

  @override
  String get signInErrorInvalidRequest =>
      'Sunucu bu oturum açma isteğini okuyamadı. Yeniden başlatın.';

  @override
  String get signInErrorRateLimited =>
      'Şu anda çok fazla istek var. Bir süre bekleyip yeniden deneyin.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider oturum açmayı kabul etti ancak sunucu bunu kaydedemedi. Yeniden deneyin.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider şu anda yanıt vermiyor. Birkaç dakika sonra yeniden dene.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider oturum açmayı kabul etti, ancak sunucu işlemi tamamlayamadı. Yeniden dene.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'Bu sunucunun $provider uygulaması yanlış ayarlanmış. Sunucu sahibinden Ayarlar → Sunucu → Tek oturum açma bölümünü kontrol etmesini iste.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return '$provider oturumunun süresi doldu. Kendi adına çalışmaya devam etmek için yeniden oturum aç.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return '$provider uygulaması gereken yerde yüklü değil. Yükle ve yeniden dene.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Bu Slack çalışma alanı zaten başka bir Control Center sunucusuna bağlı.';

  @override
  String get signInErrorNotAdmin =>
      'Bir Slack çalışma alanını Control Center\'a ilk kez yalnızca o alanın bir yöneticisi veya sahibi bağlayabilir. Uygulamayı eklemesini içlerinden birinden isteyin.';

  @override
  String signInErrorSuspended(String provider) {
    return '$provider uygulaması askıya alınmış. $provider üzerinde askıyı kaldır ve yeniden dene.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect bu sunucuyu engelledi. Connect sunucunu işleten kişiyle iletişime geç.';

  @override
  String get signInErrorUnknown =>
      'Oturum açma, sunucunun bildirmediği bir nedenle başarısız oldu. Yeniden dene.';

  @override
  String get signInPhishingTitle => 'Oturum açma burada başlatılmadı';

  @override
  String get signInPhishingBody =>
      'Bu oturum açma işlemi bu uygulamadan başlatılmadı. Bu bağlantıyı sana biri gönderdiyse devam etme.';

  @override
  String get signInPhishingDetail =>
      'Hiçbir şey gönderilmedi. Başkasının başlattığı bir oturum açmayı tamamlamak hesabını onun sunucusuna bağlardı.';

  @override
  String signInRequiredTitle(String provider) {
    return '$provider oturumu gerekli';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Bu işlem $provider üzerinde senin adına çalışır ve oturum açmamışsın. Oturum aç, ardından yeniden dene.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return '$provider oturumun açık değil. Burada yaptığın her şey senin adına çalışır, bu yüzden önce oturum aç.';
  }

  @override
  String signInUnavailable(String provider) {
    return '$provider oturum açma bu sunucuda henüz ayarlanmadı.';
  }

  @override
  String get githubInstallations => 'GitHub uygulaması kurulumları';

  @override
  String get githubInstallationsDescription =>
      'GitHub uygulamasının yüklü olduğu yerler; yalnızca bu çalışma alanının depolarının ait olduğu hesaplar arasından.';

  @override
  String get githubInstallationsEmpty =>
      'GitHub uygulaması, bu çalışma alanının depolarının ait olduğu hesaplardan hiçbirine yüklü değil.';

  @override
  String get githubInstallApp => 'GitHub uygulamasını yükle';

  @override
  String get githubInstallationSuspended => 'Askıda';

  @override
  String get linearAutomationTitle => 'Linear otomasyonu';

  @override
  String get linearAutomationHint =>
      'Bu çalışma alanındaki ajanların ve işlem hatlarının Linear’da bir kişi olarak değil, uygulama olarak hareket etmesini sağlar. Çalışma alanı yöneticileri bağlar.';

  @override
  String linearAutomationConnectedAs(String account) {
    return '$account ile bağlı';
  }

  @override
  String get connectModeHosted => 'Control Center’ın uygulamalarını kullan';

  @override
  String get connectModeHostedDisclosure =>
      'Oturum açma işlemleri Control Center Connect üzerinden yürür. Connect her oturum açmayı yalnızca bu sunucunun açabileceği şekilde mühürler, tek bir depoyla sınırlı GitHub belirteçleri üretir, hiçbir depo anahtarı tutmaz ve kaynak kodunu asla almaz.';

  @override
  String get connectModeOwn => 'Kendi uygulamalarımı kullan';

  @override
  String get connectModeOwnHint =>
      'GitHub, Google ve Linear uygulamalarını Ayarlar → Sunucu → Tek oturum açma bölümünde kendiniz kaydedin; her çalışma alanının kendi Slack uygulamasını ise Çalışma alanı → Entegrasyonlar bölümünden bağlayın. Orada bir çalışma alanı kendi uygulamalarını veya Connect’i de seçebilir. “GitHub uygulamamı oluştur” GitHub’ı tek adımda kurar.';

  @override
  String get connectModeCustom => 'Özel bir Connect sunucusu kullan';

  @override
  String get connectModeCustomHint =>
      'Kuruluşun kendi Connect sunucusunu çalıştırıyor. Oturum açma işlemleri Control Center’ınki yerine oraya gider.';

  @override
  String get connectModeUnset => 'Henüz ayarlanmadı';

  @override
  String get connectCustomUrlLabel => 'Connect sunucusu URL’si';

  @override
  String get connectCustomUrlInvalid =>
      'https://connect.example.com gibi bir HTTPS adresi gir.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Düz HTTP yalnızca bu makinedeki bir Connect\'e ulaşır. Ağ üzerindeki her şey için HTTPS kullanın.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Control Center’ın barındırılan uygulamaları bu sürümde henüz kullanılamıyor. Kendi uygulamalarını veya özel bir Connect sunucusunu kullan.';

  @override
  String get connectErrorSignature =>
      'Connect yapılandırması imza denetiminden geçemedi. Connect üzerinden oturum açma, yapılandırma yeniden doğrulanana kadar duraklatıldı.';

  @override
  String get connectErrorRollback =>
      'Connect, bu sunucunun daha önce gördüğünden eski bir yapılandırma sundu, bu yüzden reddedildi. Connect üzerinden oturum açma duraklatıldı.';

  @override
  String get connectErrorUnreachable =>
      'Bu sunucu şu anda Connect’e ulaşamıyor. Connect’i kullanan oturum açma işlemleri o geri gelene kadar başarısız olacak.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect bu sunucunun kurulum kimliğini engelledi. Connect sunucunu işleten kişiyle iletişime geç.';

  @override
  String get connectErrorPinsChanged => 'Connect’in uygulamaları değişti';

  @override
  String get connectErrorProtocol =>
      'Connect, bu sunucunun anlamadığı bir şekilde yanıt verdi. Sunucuyu güncelle veya Connect URL’sini kontrol et.';

  @override
  String get connectErrorUnknown =>
      'Connect açıklamadığı bir sorun bildirdi. Yeniden denemek için bir test çalıştır.';

  @override
  String get connectPinsConfirmHint =>
      'Connect sunucun artık bu sunucunun ilk kullanımda sabitlediklerinden farklı GitHub, Google, Linear veya Slack uygulamaları bildiriyor. Yalnızca işletmecisi bunu önceden haber verdiyse güven.';

  @override
  String get connectConfirmPins => 'Yeni uygulamalara güven';

  @override
  String get connectStale =>
      'Kullanılan yapılandırma beklenenden eski. Yenilemek için bir test çalıştır.';

  @override
  String get connectLaneSourceOwn => 'Kendi uygulaman';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Kapalı';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Bu sunucunun GitHub, Google Calendar, Linear, Slack ve GIF araması için kimin uygulamalarını kullandığı.';

  @override
  String get connectFactMode => 'Oturum açma uygulamaları';

  @override
  String get connectHealthDown => 'Çalışmıyor';

  @override
  String get connectLocked =>
      'Bunu sunucunun ortamındaki CC_CONNECT_URL belirliyor. Orada değiştir ve sunucuyu yeniden başlat.';

  @override
  String get connectLanesTitle => 'Her oturum açmanın çalıştığı yer';

  @override
  String get connectLanesDescription =>
      'Kendi uygulaman, sağlayıcısı için her zaman Connect’ten önce gelir.';

  @override
  String get connectServerGroup => 'Bu sunucu';

  @override
  String get connectInstallId => 'Kurulum kimliği';

  @override
  String get connectInstallIdHint =>
      'Bu sunucuyu Connect’e tanıtır. İsteyen kuruluş sahibine veya Connect işletmecisine ver.';

  @override
  String get connectInstallIdEmpty =>
      'Bu sunucu Connect’i ilk kez kullandığında atanır.';

  @override
  String get connectTestOk => 'Connect çalışıyor.';

  @override
  String get connectRotateKey => 'Anahtarı değiştir';

  @override
  String get connectRotateKeyTitle =>
      'Bu sunucunun Connect anahtarı değiştirilsin mi?';

  @override
  String get connectRotateKeyBody =>
      'Bu sunucu yeni bir anahtar ve kurulum kimliği alır; eski kimlik Connect’te emekliye ayrılır: onunla mühürlenmiş oturum açmalar ve eski anahtar orada çalışmayı bırakır, bu yüzden Connect üzerinden oturum açmış herkes yeniden oturum açmak zorunda kalır. Şimdiye kadar verilmiş token’lar sona erene kadar çalışmaya devam eder. Kendi uygulamalarınız üzerinden yapılan oturum açmalar etkilenmez. Connect’e ulaşılamazsa hiçbir şey değişmez ve yeniden deneyebilirsiniz.';

  @override
  String get connectRotateKeyDone =>
      'Anahtar değiştirildi. Connect üzerinden oturum açan herkesin yeniden oturum açması gerekiyor.';

  @override
  String get connectCliLabel => 'Terminalden';

  @override
  String get onboardingStepSignIn => 'Oturum açma';

  @override
  String get onboardingStepTickets => 'Biletler';

  @override
  String get onboardingTicketsTitle => 'Biletleriniz nerede tutuluyor?';

  @override
  String get onboardingTicketsSubtitle =>
      'Biletleri Control Center\'da tutun veya ekibinizin Linear\'da zaten sahip olduğu biletler üzerinde çalışın. Linear ile çalışırken, orada yaptıklarınızın sizin adınıza yapılması için oturum açın. Bunu daha sonra Ayarlar → Çalışma alanı → Entegrasyonlar bölümünden değiştirebilirsiniz.';

  @override
  String get onboardingConnectTitle => 'Kişilerin nasıl oturum açacağını seç';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center, her sağlayıcıya kayıtlı uygulamalar aracılığıyla GitHub, Google Calendar, Linear, Slack ve GIF aramasıyla çalışır. Bu sunucunun kimin uygulamalarını kullanacağını seç. Bunu daha sonra Ayarlar → Sunucu → Tek oturum açma bölümünden değiştirebilirsin.';

  @override
  String get onboardingConnectOwnNext =>
      'Bu sunucu için şimdi bir GitHub uygulaması oluştur ya da uygulamalarını daha sonra Ayarlar → Sunucu → Tek oturum açma bölümünden ekle.';

  @override
  String get providerServiceApiKey => 'Hizmet API anahtarı';

  @override
  String get providerAppPartial => 'Kurulum tamamlanmadı';

  @override
  String providerAppMissingFields(String fields) {
    return 'Hâlâ eksik: $fields. Tüm alanlar doldurulana kadar bu sağlayıcının oturum açma işlemleri Connect’e yönlendirilmek yerine reddedilir.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'İstemci kimliği üyelerin oturumunu açar. Hizmet API anahtarı, bu sunucunun Linear’da kendi başına okuyup yazmasını sağlar.';

  @override
  String get providerCallbackUrls => 'Geri çağırma URL’leri';

  @override
  String get providerCallbackUrlHint =>
      'Sağlayıcıya tam olarak gösterildiği gibi kaydet.';

  @override
  String get providerAppCreateGitHubTitle => 'GitHub uygulaması oluştur';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub doğru izinlere ve geri çağırmaya sahip bir uygulama kaydeder, ardından kimlik bilgilerini bu sunucuya teslim eder. Elle kopyalanacak bir şey yok.';

  @override
  String get providerAppCreateGitHub => 'GitHub uygulamamı oluştur';

  @override
  String get providerAppCreateGitHubOrg => 'Kuruluş (isteğe bağlı)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Uygulamayı kendi GitHub hesabınız altında oluşturmak için boş bırakın. Bir kuruluş altında oluşturmak için o kuruluşun sahibi olmanız gerekir.';

  @override
  String get providerAppSignInReady => 'Kişiler oturum açabilir.';

  @override
  String get chatLinkWaiting => 'Doğrudan mesajın bekleniyor…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Bu senin $provider hesabın mı?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Bu hesap kodunu bota gönderdi. Yalnızca senin hesabınsa onayla: bağlandıktan sonra bu hesabın $provider içinde gönderdikleri bu çalışma alanında senin adına işlem yapar.';
  }

  @override
  String get chatLinkDecline => 'Reddet';

  @override
  String chatLinkDeclined(String provider) {
    return 'Hiçbir şey bağlanmadı. $provider hesabını hâlâ bağlamak istiyorsan yeni bir kod al.';
  }

  @override
  String get chatLinkNewCode => 'Yeni kod al';

  @override
  String signInAddControlCenter(String provider) {
    return 'Control Center’ı $provider çalışma alanına ekle';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center, $workspace çalışma alanına eklendi';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Paylaşılan Control Center uygulamasını $provider çalışma alanına kurar. Oluşturulacak bir uygulama ya da yapıştırılacak bir belirteç yoktur.';
  }

  @override
  String chatAddToProvider(String provider) {
    return '$provider çalışma alanına ekle';
  }

  @override
  String get chatSharedAppConnected =>
      'Paylaşılan Control Center uygulamasında çalışır; bu yüzden burada yönetilecek belirteç veya bot ayarı yoktur.';

  @override
  String get chatTicketDraftsTitle => 'Sohbetten bilet taslakları';

  @override
  String get chatTicketDraftsDescription =>
      'Taslak yalnızca burada oluşturduğunda biriktirme listesinde bir bilete dönüşür. Bırakılan taslaklar bir gün sonra silinir.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Kaynak: $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Bilet oluştur';

  @override
  String chatTicketDraftCreated(String key) {
    return '$key oluşturuldu';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Hâlâ eksik: $fields. Tüm alanlar doldurulana kadar bu sağlayıcı bu çalışma alanında kapalıdır. Bu sunucunun uygulamasına geri dönmez.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Uygulamayı değiştirmek, bu çalışma alanındaki herkesin oturumunu kapatır. Yeni uygulamayla yeniden oturum açarlar.';

  @override
  String get workspaceProviderAppKlipyKey => 'Uygulama anahtarı';

  @override
  String get workspaceProviderAppKlipyHint =>
      'Bu çalışma alanında GIF araması bu anahtarı kullanır.';

  @override
  String get settingsWorkspaceIntegrations => 'Entegrasyonlar';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Bu çalışma alanındaki kod barındırma, biletler, takvim, sohbet ve GIF araması ile bunlara hangi uygulamalar üzerinden oturum açıldığı.';

  @override
  String get workspaceConnectDescription =>
      'Bu çalışma alanının GitHub, Google Takvim, Linear, Slack ve GIF araması için hangi uygulamaları kullandığı. Bir yönetici başka bir seçim yapmadıkça bu sunucuyu izler.';

  @override
  String get workspaceConnectModeInherit => 'Bu sunucuyla aynı';

  @override
  String get workspaceConnectInheritHosted =>
      'Bu sunucu Control Center’ın uygulamalarını kullanır.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Bu sunucu $url adresindeki Connect sunucusunu kullanır.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Bu sunucu kendi uygulamalarını kullanır.';

  @override
  String get workspaceConnectInheritUnset =>
      'Sunucu sahibi henüz seçim yapmadı, bu yüzden sunucunun kendi uygulamaları geçerli.';

  @override
  String get workspaceConnectOwnHint =>
      'Yalnızca bu çalışma alanının uygulamaları kullanılır. Her birini aşağıda, sağlayıcısının yanına ekleyin. Uygulaması olmayan bir sağlayıcı burada kapalıdır; bunun yerine bu sunucunun uygulamaları veya Connect kullanılmaz.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Yalnızca HTTPS. Özel veya yerel ağdaki adresler reddedilir.';

  @override
  String get workspaceConnectLocked =>
      'Bu sunucunun ortamındaki CC_CONNECT_URL, oturum açmaların nereye gideceğini belirler; bu yüzden bu çalışma alanı kendi Connect’ini seçemez. Bu sunucuyu izleyebilir veya kendi uygulamalarını kullanabilir.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Bu çalışma alanının oturum açma uygulamaları değiştirilsin mi?';

  @override
  String get workspaceConnectSwitchBody =>
      'Çalışma alanındaki herkesin GitHub, Linear ve Google Takvim’de yeni uygulamalar üzerinden yeniden oturum açması gerekir. Mevcut uygulamalarla yapılan oturum açmalar burada artık çalışmaz.';

  @override
  String get workspaceConnectSwitchAction => 'Uygulamaları değiştir';

  @override
  String get workspaceConnectLanesDescription =>
      'Yukarıdaki seçimi izler. Bir sağlayıcı asla başka bir uygulamaya geri dönmez.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Çalışma alanının uygulaması';

  @override
  String get workspaceConnectLaneServerOwn => 'Sunucunun uygulaması';

  @override
  String get workspaceGitHubAppTitle => 'GitHub Uygulaması';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Bu çalışma alanının kendi uygulaması, depoları adına işlem yapar ve üyelerin oturumunu açar. Bu sunucunun uygulamasına veya Connect’e asla geri dönmez.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Bu çalışma alanı, oturum açma uygulamalarının sağladığı GitHub uygulamasını kullanır. Depolarınızın ait olduğu hesaplara yükleyin.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'Bu çalışma alanı adına işlem yapma';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Uygulamanın botu, bu çalışma alanının depolarındaki çekme isteklerine yorum yapar, inceler ve bunları yoklar.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return '$provider uygulaması';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Bu çalışma alanındaki $provider oturum açmaları ve istekleri yalnızca bu uygulamayı kullanır.';
  }

  @override
  String get workspaceGifsTitle => 'GIF’ler';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'GIF araması bu çalışma alanının Klipy anahtarını kullanır.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'GIF araması bu sunucunun Klipy anahtarını kullanır.';

  @override
  String get workspaceGifsSourceConnect =>
      'GIF araması Control Center Connect üzerinden çalışır.';

  @override
  String get workspaceGifsSourceOff =>
      'Bu çalışma alanında GIF araması kapalı.';

  @override
  String openOnForge(String forge) {
    return '$forge üzerinde aç';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'İlk $count dosya gösteriliyor. $forge geri kalanını listelemiyor.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Pull request’leri yüklemek için bir kod barındırma hizmeti bağlayın';

  @override
  String get connectForgeHint =>
      'Ayarlar → Siz → Profil bölümünden GitHub, GitLab veya Bitbucket bağlayın';

  @override
  String get addForgeRepoPrompt =>
      'Pull request’leri görmek için GitHub, GitLab veya Bitbucket üzerinde en az bir depo ekleyin';

  @override
  String get composePrNoForgeRepo => 'Barındırılan depo seçilmedi';

  @override
  String get composePrNoForgeRepoHint =>
      'Pull request açmak için GitHub, GitLab veya Bitbucket üzerinde deposu olan bir çalışma alanı seçin.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Bu depoda pull request açmak için $forge bağlayın';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return '$account olarak $provider oturumunun süresi doldu. Yeniden oturum aç.';
  }

  @override
  String get connectionPaused =>
      'Duraklatıldı: bu çalışma alanının oturum açma hizmeti değişti';

  @override
  String connectionUnreachable(String provider) {
    return '$provider şu anda erişilemiyor. Yeniden deneniyor.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Oturumun korunur ve hizmet geri geldiğinde yeniden çalışır. Çalışma alanının bir yöneticisi oturum açma kurulumunu Entegrasyonlar\'dan kontrol edebilir.';

  @override
  String get signInErrorAttemptUnknown =>
      'Sunucu yeniden başlatıldı. Oturum açmayı yeniden başlat.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return '$provider ile oturum açma bu çalışma alanı için ayarlanmamış.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return '$provider ile oturum açma yanlış ayarlanmış: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Bu çalışma alanı kendi uygulamalarını kullanıyor ama $provider uygulaması yok.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Bu derleme Control Center Connect\'i doğrulayamıyor, bu yüzden $provider ile oturum açma kapalı.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Bu çalışma alanının oturum açma hizmeti kimliğini değiştirdi. Bir yöneticinin bunu onaylaması gerekiyor.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Bu çalışma alanının oturum açma hizmetine şu anda erişilemiyor.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Bu çalışma alanının oturum açma hizmeti adresi eksik veya geçersiz.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Sunucunun operatörü oturum açma hizmetini sabitledi, bu yüzden bu çalışma alanının kendi seçimi geçerli değil.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Bu çalışma alanının oturum açma hizmeti $provider sunmuyor.';
  }

  @override
  String get signInOpenIntegrations => 'Entegrasyonları aç';

  @override
  String get signInOpenServerSettings => 'Oturum açma ayarlarını aç';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Bu, $provider üzerinde senin adına çalışır ve henüz token eklemedin. Bir tane ekleyip yeniden dene.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return '$provider bağlantısı kesilsin mi?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Depolarında çalışmak için $provider hizmetini yeniden bağlaman gerekecek.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Bu, $provider bağlantısını yalnızca bu çalışma alanında keser. Diğer çalışma alanları kendi bağlantılarını korur.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Bu, $provider bağlantısını bu bağlantıyı paylaşan her çalışma alanında keser.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider bu çalışma alanından ayrıldı';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider tüm çalışma alanlarından ayrıldı';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'GitHub App\'i $owner hesabına yükle';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Uygulama orada yüklenene kadar otomasyon $repos depolarına erişemez.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return '$repos depolarını GitHub App\'in depolarına ekle';
  }

  @override
  String get repoAccessSelectBody =>
      'Uygulama bu hesapta yüklü ama bu depoları henüz göremiyor.';

  @override
  String get repoAccessChooseRepos => 'Depoları seç';

  @override
  String get repoAccessSuspendedTitle => 'GitHub App kurulumu askıya alındı';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Hesabın bir sahibi kurulumu GitHub\'da sürdürene kadar $repos için otomasyon duraklatıldı.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Otomasyon duraklatıldı';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Bu çalışma alanının otomasyonundan sorumlu kişi artık $repos depolarını göremiyor, bu yüzden orada onun adına hiçbir şey çalışmıyor.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Bu çalışma alanının otomasyonundan sorumlu kişi forge\'da oturum açmamış, bu yüzden $repos için otomasyon o oturum açana kadar bekliyor.';
  }

  @override
  String repoAccessTransient(String repos) {
    return '$repos erişimi kontrol edilemedi. Yeniden deneniyor.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Bunu düzeltmesi için şu kişilere başvur: $admins.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Bunu düzeltmesi için çalışma alanının bir yöneticisine başvur.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count depodaki pull request\'leri de görmek için $forge hizmetinde oturum aç',
      one:
          '1 depodaki pull request\'leri de görmek için $forge hizmetinde oturum aç',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$forge hesabın göremediği için $count depo gizlendi',
      one: '$forge hesabın göremediği için 1 depo gizlendi',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu çalışma alanında erişimin olmadığı için $count depo gizlendi',
      one: 'Bu çalışma alanında erişimin olmadığı için 1 depo gizlendi',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count depoya daha erişimin kontrol ediliyor…',
      one: '1 depoya daha erişimin kontrol ediliyor…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Bağlandı, ancak otomasyon henüz her şeye erişemiyor';

  @override
  String get githubInstallOnAnotherOrganization => 'Başka bir kuruluşa yükle';

  @override
  String get forgeTokenEmailLabel => 'Atlassian hesabının e-postası';

  @override
  String get forgeTokenEmailInvalid =>
      'Atlassian hesabının e-posta adresini gir.';

  @override
  String get forgeTokenApiTokenLabel => 'API token\'ı';

  @override
  String get forgeTokenBitbucketHint =>
      'Bitbucket API token\'ları, onları oluşturan Atlassian hesabının e-postasıyla birlikte çalışır.';

  @override
  String get automationTokensTitle => 'Otomasyon belirteçleri';

  @override
  String get automationTokensRepoHint =>
      'GitLab ve Bitbucket\'taki arka plan işleri, örneğin pull request güncellemeleri, yapay zekâ inceleme yorumları ve kimsenin istemediği merge request\'ler, bir kişinin değil bir botun erişim belirtecini kullanır. Bir deponun kendi belirteci çalışma alanınınkinden önce gelir.';

  @override
  String get automationTokensWorkspaceHint =>
      'Bu çalışma alanında kendi otomasyon belirteci olmayan her GitLab veya Bitbucket deposu için kullanılır. Oradaki arka plan işleri bu belirtecin botu olarak görünür.';

  @override
  String get automationTokenNone =>
      'Belirteç yok. Otomasyon burada duraklatıldı.';

  @override
  String get automationTokenFromWorkspace =>
      'Çalışma alanının belirtecini kullanır';

  @override
  String automationTokenActsAs(String name) {
    return '$name olarak çalışır';
  }

  @override
  String get automationTokenStored => 'Erişim belirteci eklendi';

  @override
  String get automationTokenRejected =>
      'Platform bu belirteci reddetti. Değiştirin.';

  @override
  String automationTokenDialogTitle(String forge) {
    return '$forge otomasyon belirteci';
  }

  @override
  String get automationTokenGitLabHint =>
      'Bir proje veya grup erişim belirteci yapıştırın. read_api ve read_repository gerekir; yorumlar, merge request\'ler ve push\'lar için api ve write_repository ekleyin. GitLab işini belirtecin botu olarak gösterir.';

  @override
  String get automationTokenBitbucketHint =>
      'Depo okuma ve yorumlar ile pull request\'ler için pull request yazma izni olan bir depo, proje veya çalışma alanı erişim belirteci yapıştırın. Kendi API belirteciniz buraya değil, Siz → Profil altında yer alır.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Belirteç kaydedildi ancak $repos deposunu okuyamıyor. Otomasyon orada duraklatılmış kalır.';
  }

  @override
  String get automationTokenRemoveTitle =>
      'Otomasyon belirteci kaldırılsın mı?';

  @override
  String get automationTokenRemoveBody =>
      'Bu belirtece dayanan otomasyon, başka bir belirteç eklenene kadar duraklatılır.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Kendi belirteci olmayan her $forge deposu';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Hiçbir otomasyon belirteci $repos deposunu okuyamıyor, bu yüzden oradaki arka plan işleri duraklatıldı.';
  }

  @override
  String get settingsCommitsDescription =>
      'Başlattığınız işlerden gelen commit\'ler adınızı taşır. Başka kimlerin kredi alacağını ve kod barındırma platformlarının commit\'lerinizi doğrulanmış olarak gösterip göstermeyeceğini seçin.';

  @override
  String get settingsCommitAuthorshipSection => 'Yazarlık';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Başlattığınız işler';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Kod barındırma platformunuzun oturumunuz için doğruladığı e-posta adresi altında yazar ve commit eden kişi sizsiniz. Bu; ajanlarla sohbetleri, başlattığınız pipeline\'ları ve düzenleyicide yaptığınız commit\'leri kapsar.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Otomatik çalıştırmalar';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Bir zamanlama ya da webhook ile başlatılan çalıştırmalar bot olarak commit eder ve hiçbir zaman imzalanmaz.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Bir çalışma alanında bir kod barındırma platformuna oturum açana kadar, oradaki çalıştırmalarınız bot olarak commit eder.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Control Center’ı ortak yazar olarak belirt';

  @override
  String get settingsCoauthorCreditDescription =>
      'Commit\'lerinizde Control Center (@usectrl) ortak yazar olarak gösterilir ve kurduğunuz otomatik çalıştırmalar sizi anar. Kapalıyken iki satır da eklenmez.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Bu çalışma alanının ayarı kişisel seçiminizin yerine geçer. Tercihiniz kaydedilir ancak burada uygulanmaz.';

  @override
  String get settingsCoauthorCreditLoading => 'Atıf ayarları yükleniyor…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Ortak yazar kredisi';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Commit\'lerin ortak yazar satırları taşıyıp taşımayacağı: bir üyenin kendi commit\'lerinde Control Center, bir otomatik çalıştırmayı kuran üyeler de o çalıştırmanın commit\'lerinde. Buradaki seçim her üyenin kendi tercihinin yerine geçer.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Her üyenin tercihini kullan';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Her zaman ortak yazar kredisi ekle';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Hiçbir zaman ortak yazar kredisi ekleme';

  @override
  String get settingsCommitSigningSection => 'Doğrulanmış commit\'ler';

  @override
  String get settingsCommitSigningStatusOn => 'İmzalanıyor';

  @override
  String get settingsCommitSigningStatusOff => 'İmzalanmıyor';

  @override
  String get settingsCommitSigningIntro =>
      'Bu sunucu, commit\'lerinizi kendi anahtarınızla imzalayabilir; böylece GitHub ve GitLab bunları doğrulanmış olarak gösterir. Anahtarı oluşturana kadar hiçbir şey imzalanmaz.';

  @override
  String get settingsCommitSigningCreate => 'İmzalama anahtarı oluştur';

  @override
  String get settingsCommitSigningCreated =>
      'İmzalama anahtarı oluşturuldu. Bunu kod barındırma hesabınıza ekleyin.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Genel anahtar';

  @override
  String get settingsCommitSigningKeyCopied => 'Genel anahtar kopyalandı';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Parmak izi';

  @override
  String get settingsCommitSigningCreatedLabel => 'Oluşturulma';

  @override
  String get settingsCommitSigningAddTitle =>
      'Bunu kod barındırma hesabınıza ekleyin';

  @override
  String get settingsCommitSigningAddDescription =>
      'Bir commit, yalnızca çalışma alanında o kod barındırma platformuna da oturum açtığınız sürece doğrulanmış görünür; böylece platform e-postanızı onaylar.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Key type değerini Signing Key olarak ayarlayın.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Usage type değerini Signing olarak ayarlayın.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Bitbucket üzerindeki commit\'ler imzalanmaz. Bu anahtarı Bitbucket hesabınıza eklemeyin: orada bir SSH anahtarı aynı zamanda bir oturum açma anlamına gelir.';

  @override
  String get settingsCommitSigningUnsupported => 'Desteklenmiyor';

  @override
  String get settingsCommitSigningTrustTitle => 'Neye güvendiğiniz';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Özel anahtar bu sunucudan asla çıkmaz.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Bu sunucuyu yöneten kişi, anahtar kod barındırma hesabınızda durduğu sürece commit\'lerinizi sizin adınıza imzalayabilir.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'GitHub\'da, doğrulanmış olarak gösterilmiş commit\'ler anahtarı kaldırdıktan sonra da doğrulanmış kalır.';

  @override
  String get settingsCommitSigningDelete => 'Anahtarı sil';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'İmzalama anahtarınız silinsin mi?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Bundan sonra commit\'leriniz imzalanmaz. Anahtar, siz onu kod barındırma hesaplarınızdan kaldırana kadar orada kalır.';

  @override
  String get settingsCommitSigningDeleted => 'İmzalama anahtarı silindi';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'İmzalama anahtarınız yüklenemedi: $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Her çalışma alanındaki kimliğiniz ve kendi kod barındırma, biletler, takvim ve sohbet hesaplarınız.';

  @override
  String get accountSectionTitle => 'Hesap';

  @override
  String get accountSectionDescription =>
      'Kullanıcı adınız ve adınız her çalışma alanına sizinle birlikte gider. Bir çalışma alanı farklı bir ad ya da e-posta gösterebilir: bunu Çalışma alanı → Profil ve kimlik bölümünden ayarlayın.';

  @override
  String accountLoadFailed(String error) {
    return 'Profiliniz yüklenemedi: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Mesajlarınızda ve incelemelerinizde insanların gördüğü ad.';

  @override
  String get accountDisplayNameRequired => 'Bir görünen ad girin.';

  @override
  String get accountFieldCannotBeCleared =>
      'Değiştirilebilir ama kaldırılamaz.';

  @override
  String get accountAvatarLabel => 'Resim';

  @override
  String get accountAvatarHint =>
      'Kare bir görselin bağlantısı; https:// ile başlar.';

  @override
  String get accountAvatarInvalid =>
      'https:// ile başlayan bir bağlantı kullanın.';

  @override
  String get usernameLabel => 'Kullanıcı adı';

  @override
  String get usernameRule =>
      '2 ila 32 küçük harf, rakam, nokta, tire veya alt çizgi. İnsanlar sizi bununla anar.';

  @override
  String get usernameAvailable => 'Kullanılabilir.';

  @override
  String usernameAvailableAs(String username) {
    return 'Kullanılabilir. $username olarak kaydedilecek.';
  }

  @override
  String get usernameInvalid =>
      '2 ila 32 küçük harf, rakam, “.”, “_” veya “-” kullanın; bir harf veya rakamla başlayıp bitmeli.';

  @override
  String get usernameReserved => 'Bu kullanıcı adı ayrılmış.';

  @override
  String get usernameTaken => 'Bu kullanıcı adı alınmış.';

  @override
  String get usernameCheckFailed =>
      'Bu ad şu anda kontrol edilemedi. Yine de kaydedebilirsiniz; karar sunucuda verilir.';

  @override
  String get linkedAccountsTitle => 'Bağlı hesaplar';

  @override
  String get linkedAccountsIdentityProvider => 'Kimlik sağlayıcı';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Oturum açma gerekli';

  @override
  String get linkedAccountStatusPaused => 'Duraklatıldı';

  @override
  String get linkedAccountStatusUnreachable => 'Ulaşılamıyor';

  @override
  String get ssoIdentityDescription =>
      'Hesabınızın oturum açtığı kimlik sağlayıcı. Bu sunucuyu yöneten kişi bunu yönetir.';

  @override
  String get settingsAccountsDescription =>
      'Kendiniz için bağladığınız hesaplar. Control Center bu hesaplar üzerinden sizin adınıza işlem yapar ve bu hesaplarda yapılan değişiklikler yalnızca sizi etkiler.';

  @override
  String get accountReachServer =>
      'Bu sunucudaki her çalışma alanında kullanılır.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Yalnızca $workspace içinde kullanılır.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub yalnızca kendi oturum açma uygulamaları olan $workspace içinde kullanılır. GitLab ve Bitbucket bu sunucudaki her çalışma alanında kullanılır.';
  }

  @override
  String get yourAccountLabel => 'Hesabınız';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Hesabınız: $status. Siz → Profil sayfasını açar.';
  }

  @override
  String get yourForgeAccountNone => 'Bağlı kod barındırma hesabı yok';

  @override
  String yourAccountNotConnected(String provider) {
    return '$provider hesabı bağlı değil';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return '$provider hesabı bağlanmadı';
  }

  @override
  String get demoUnavailableAccount =>
      'Demoda geçici bir misafirsiniz, bu yüzden değiştirilecek bir hesap yok: kullanıcı adı, profil veya bağlı hesap yok.';

  @override
  String get onboardingStepYou => 'Siz';

  @override
  String get onboardingYouTitle => 'Kullanıcı adınızı seçin';

  @override
  String get onboardingYouSubtitle =>
      'Kullanıcı adınız, insanların sizi nasıl andığı ve işinizin nasıl etiketlendiğidir. Bunu ve görünen adınızı daha sonra Ayarlar → Siz → Profil bölümünden değiştirebilirsiniz.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'İlk çalışma alanınıza bir ad verin: bir proje, bir ekip ya da bir girişim. Şimdi bir logo ekleyebilir, depoları daha sonra Ayarlar → Çalışma alanı → Depolar bölümünden bağlayabilirsiniz.';

  @override
  String get onboardingSandboxSubtitle =>
      'Ajanlar bir sandbox içinde çalışır, bu yüzden makinenizin geri kalanına dokunamazlar. Bunu şimdi atlayabilir, daha sonra Ayarlar → Sunucu → Sandbox bölümünden açabilirsiniz.';

  @override
  String get onboardingVoiceSubtitle =>
      'Mesajları yazı alanına diktelemek için bir konuşma modeli seçip yükleyin. Önerilen model Parakeet TDT v3; hızlıdır, çok dilleridir ve sunucunuzda çalışır. Bunu atlayabilir, daha sonra Ayarlar → Sunucu → Ses ve toplantı modelleri bölümünden açabilirsiniz.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Bu $provider hesabı bu sunucuda başka bir kişiye bağlı. Farklı bir $provider hesabıyla oturum açın.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Token $date tarihinde sona erer';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token $date tarihinde sona erdi. Çalışmaya devam etmek için yenisini yapıştırın.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'Bu token’ı kontrol etmek için $forge ulaşılamadı. Birazdan yeniden deneyin.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge bu token’ı kabul etmiyor. Tamamını kopyaladığınızı ve iptal edilmediğini kontrol edin.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Bu kişisel bir token değil. Kendi $forge hesabınızdan kişisel bir erişim token’ı yapıştırın; proje, grup, çalışma alanı veya bot token’ı değil.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Bu token’da, inceleme ve yorum için gereken $scope kapsamı yok. Bu kapsamı içeren bir tane oluşturun.';
  }

  @override
  String get personTokenExpired =>
      'Bu token’ın süresi dolmuş. Yeni bir tane oluşturup buraya yapıştırın.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Başlattığınız ajanlar, çalıştıkları her depoda sizin adınıza imzalanmış commit\'ler yapabilir. Anahtarı buradan silmek bunu hemen durdurur: halihazırda çalışan çalıştırmalar artık hiçbir şey imzalamaz.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Anahtar değiştirilmedi ve hiçbir şey değişmedi: $error Yeniden deneyin.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Henüz bir çalışma alanında değilsiniz';

  @override
  String get noWorkspaceInviteBody =>
      'Bir çalışma alanı yöneticisinin sizi davet etmesi gerekir ya da sunucu sahibi sizin için bir çalışma alanı oluşturabilir. Eklendiğiniz anda burada açılır.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return '$name olarak oturum açıldı';
  }

  @override
  String get noWorkspaceCheckAgain => 'Yeniden kontrol et';

  @override
  String get noWorkspaceSignOut => 'Oturumu kapat';

  @override
  String get workspaceCreateOwnerOnly =>
      'Çalışma alanlarını yalnızca sunucu sahibi oluşturabilir. Ondan bir tane oluşturmasını isteyin ya da bir çalışma alanı yöneticisinden sizi davet etmesini isteyin.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo çalışma alanlarınızın hiçbirinde değil ve eklenebileceğiniz bir çalışma alanında da değilsiniz. Bir çalışma alanı yöneticisinden sizi davet etmesini isteyin.';
  }

  @override
  String get serverOwnerOnly => 'Bunu yalnızca sunucu sahibi yapabilir';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Tam düzenleyici sunucunun kendi makinesinde çalışır, bu yüzden onu yalnızca sunucu sahibi açabilir. Gezgin’den dosyaları yine de açıp düzenleyebilirsiniz.';

  @override
  String get terminalSandboxedBadge => 'Sandbox içinde';

  @override
  String get terminalSandboxedHint =>
      'Bu çalışma alanının klasörleri içinde bir sandbox’ta çalışır, bu yüzden bazı host araçları ve yollar burada kullanılamaz.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Host shell, sunucuda sandbox olmadan çalışır; bu yüzden birini yalnızca sunucu sahibi açabilir. Normal bir terminal sandbox içinde çalışır.';

  @override
  String get terminalOutsideWorkspace =>
      'Terminal yalnızca bu çalışma alanının kendi klasörlerinin içinde açılabilir.';

  @override
  String get environmentHostOwnerOnly =>
      'Sunucu host’unda çalışan bir ortamı yalnızca sunucu sahibi kaydedebilir veya onaylayabilir. Bir çalışma alanı yöneticisi rig’de çalışan bir ortamı kullanabilir.';

  @override
  String get settingsCommitsNoHooks =>
      'Uygulamanın kendi düzenleyicisinde yaptığınız commit\'ler, tıpkı git commit --no-verify gibi, depodaki Git hook\'larını çalıştırmaz. Sunucu Git\'i kendi host’unda, ajanların ve pull request\'lerin değiştirebileceği bir ağaç üzerinde çalıştırır.';

  @override
  String get mcpTokenDescription =>
      'MCP istemcileri bu token’ı her istekte Authorization: Bearer başlığı olarak gönderir. Sunucu onu ilk başlatmada oluşturur; yenileyebilirsiniz ama kaldıramazsınız.';

  @override
  String get mcpShowToken => 'Token’ı göster';

  @override
  String get mcpHideToken => 'Token’ı gizle';

  @override
  String get mcpRotateToken => 'Token’ı yenile';

  @override
  String get mcpRotateTokenTitle => 'MCP token’ı yenilensin mi?';

  @override
  String get mcpRotateTokenBody =>
      'Sunucu hemen yeni bir token’a geçer. Mevcut token’ı kullanmaya devam eden her MCP istemcisi, ona yenisini verene kadar reddedilir.';

  @override
  String get mcpTokenRotated =>
      'Token yenilendi. MCP istemcilerinize yenisini verin.';

  @override
  String get mcpOwnerOnlyTitle => 'MCP uç noktası sunucu sahibine özeldir';

  @override
  String get mcpOwnerOnlyBody =>
      'Token’ı bu sunucudaki her aracı açar; bu yüzden onu yalnızca sunucu sahibi görebilir, yenileyebilir veya uç noktayı başlatıp durdurabilir.';

  @override
  String get activityRotatedMcpToken => 'MCP token’ı yenilendi';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect eski anahtarı kaldıramadı';

  @override
  String get connectRotateKeyForceBody =>
      'Hiçbir şey değişmedi. Yine de yenilerseniz bu sunucu yeni anahtarını alır, ancak eski kimlik, oturum açmaları sona erene kadar o Connect’te kullanılabilir kalır.';

  @override
  String get connectRotateKeyAnyway => 'Yine de yenile';

  @override
  String get settingsAuditLog => 'Denetim günlüğü';

  @override
  String get settingsAuditLogDescription =>
      'Sunucuda ve yönettiğiniz tüm çalışma alanlarında kimin neyi değiştirdiğini, nerede değiştirdiğini ve işlemin nasıl sonuçlandığını gösterir. Sunucu işlemleri yalnızca argüman adlarını kaydeder, değerlerini kaydetmez.';

  @override
  String get auditLogNoAccessTitle => 'Yalnızca yöneticiler';

  @override
  String get auditLogNoAccess =>
      'Denetim günlüğü sunucuyu ve yönettiğiniz çalışma alanlarını kapsar. Herhangi bir çalışma alanını yönetmiyorsunuz, bu nedenle gösterilecek bir şey yok.';

  @override
  String get auditLogSourceServer => 'Sunucu';

  @override
  String get auditLogSourceWorkspace => 'Çalışma alanı';

  @override
  String get auditLogAddFilter => 'Filtre';

  @override
  String get auditLogFilterOptionsHint => 'Filtre…';

  @override
  String get auditLogFilterActor => 'İşlemi yapan';

  @override
  String get auditLogFilterSource => 'Çalışma alanı';

  @override
  String get auditLogFilterOutcome => 'Sonuç';

  @override
  String get auditLogFilterTime => 'Zaman';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Başarılı';

  @override
  String get auditLogOutcomeDenied => 'Reddedildi';

  @override
  String get auditLogOutcomeFailed => 'Başarısız';

  @override
  String get auditLogTimeAtOrAfter => 'Eşit veya sonrası';

  @override
  String get auditLogTimeAfter => 'Sonrası';

  @override
  String get auditLogTimeBefore => 'Öncesi';

  @override
  String get auditLogTimeAtOrBefore => 'Eşit veya öncesi';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Zaman $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 saat önce';

  @override
  String get auditLogTimePresetDay => '24 saat önce';

  @override
  String get auditLogTimePresetWeek => '7 gün önce';

  @override
  String get auditLogTimePresetMonth => '30 gün önce';

  @override
  String get auditLogTimeExact => 'Kesin zaman';

  @override
  String get auditLogTimeInvalid =>
      'YYYY-MM-DD biçiminde girin, isteğe bağlı olarak HH:MM ekleyebilirsiniz';

  @override
  String get auditLogTimeAdd => 'Ekle';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo artık farklı bir depoyu gösteriyor';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Bu yol artık $forge üzerinde farklı bir depoyu gösteriyor. Kullanmaya devam etmek için yeniden bağlayın.';
  }

  @override
  String get repoRelink => 'Yeniden bağla';

  @override
  String repoRelinked(String repo) {
    return '$repo yeniden bağlandı.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Bu yol artık farklı bir depoyu gösteriyor. Kullanılabilmesi için bir çalışma alanı yöneticisinin yeniden bağlaması gerekir.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return '$forge hesabınız bu depoyu okuyamıyor.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return '$forge erişiminiz doğrulanamadı. Yeniden deneyin.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Kod barındırma hesabınız bu depoyu okuyamıyor.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Kod barındırma erişiminiz doğrulanamadı. Yeniden deneyin.';

  @override
  String get repoPathHostPath =>
      'Yalnızca sunucu sahibi, bu çalışma alanının depolama alanının dışındaki bir klasörü bağlayabilir.';

  @override
  String get repoPathMissing => 'Sunucuda bu yolda hiçbir şey yok.';

  @override
  String get repoPathDataDir =>
      'Bir depo, sunucunun veri klasörünün içini gösteremez.';

  @override
  String get repoPathWorkspaceRoot =>
      'Bir depo, çalışma alanının kendi klasörü olamaz.';

  @override
  String get repoPathOriginMismatch => 'Bu klasörün origin’i farklı bir depo.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Kaydedildi. Bu depoyu açabilmeleri için önce $forge hesabına oturum açmaları gerekir.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Kaydedildi. $forge hesapları bu depoyu henüz okuyamıyor, bu yüzden depo onlardan gizli kalır.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Kaydedildi. $forge erişimleri şu anda doğrulanamadı.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo çalışma alanlarınızın hiçbirinde bağlı değil. Sunucu sahibinden eklemesini isteyin.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Depoları sunucu sahibi, sunucunun klasörlerinden ekler.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Bu adresi yalnızca siz girdiniz. Tek oturum açma (SSO), sunucu sahibi onaylayana kadar bununla eşleşmez.';

  @override
  String get settingsServerPeople => 'Kişiler';

  @override
  String get settingsServerPeopleDescription =>
      'Bu sunucuda hesabı olan herkes ve e-posta adreslerinin onaylı olup olmadığı.';

  @override
  String get serverPeopleLabel => 'Hesaplar';

  @override
  String get serverPeopleOwnerOnly =>
      'Yalnızca sunucu sahibi herkesin hesabını görebilir ve e-posta adreslerini onaylayabilir.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-posta onaylanmadı';

  @override
  String get serverPeopleConfirmEmail => 'E-postayı onayla';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return '$email adresinin $name kişisine ait olduğunu onaylıyor musunuz? Tek oturum açma (SSO) bu adresi onun hesabıyla eşleştirecek.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return '$email onaylandı.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Ajanların bu sunucuda sandbox’a ihtiyacı var';

  @override
  String get runSandboxUnavailable =>
      'Bu sunucuda sandbox yok, bu yüzden burada ajanları yalnızca sahibi çalıştırabilir. Sahip sandbox’ı kurabilir ya da sandboxing’i herkes için kapatabilir.';

  @override
  String get repoPathIssueHostPath =>
      'Bu klasör çalışma alanının depolama alanının dışında. Bu sunucunun onu kullanmasına izin verdiğinizi onaylayın.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Bu klasör çalışma alanının depolama alanının dışında. Yalnızca sunucu sahibi bunu onaylayabilir.';

  @override
  String get repoPathIssueMissing =>
      'Sunucuda bu yolda artık hiçbir şey yok. Bu depoyu kaldırın ve mevcut klasöründen yeniden ekleyin.';

  @override
  String get repoPathIssueUnusable =>
      'Bu klasör depo olarak kullanılamaz. Kaldırın ve depoyu başka bir klasörden ekleyin.';

  @override
  String get repoPathConfirm => 'Onayla';

  @override
  String get repoPathConfirmAll => 'Tümünü onayla';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klasör çalışma alanının depolama alanının dışında',
      one: '1 klasör çalışma alanının depolama alanının dışında',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Sunucunun bunları kullanmasına izin verdiğinizi onaylayın. Her depo sizin erişiminizle yeniden kontrol edilir.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Bu deponun kodunu görmek için $provider hesabına oturum açın.';
  }

  @override
  String get repoCodeSignIn => 'Oturum aç';

  @override
  String get ideContentSearchFailed => 'Dosyalarda aranamadı';

  @override
  String get ideWorktreeFileUnavailable =>
      'Bu dosya bu worktree’de kullanılamıyor.';

  @override
  String get ideChangesLoadFailed => 'Değişiklikler yüklenemedi';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Bu yol artık $forge üzerinde farklı bir depoyu gösteriyor. Kullanılabilmesi için bir çalışma alanı yöneticisinin yeniden bağlaması gerekir.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Yedekleri yalnızca sunucu sahibi geri yükleyebilir. Yine de bunları indirebilirsiniz.';

  @override
  String get terminalReadOnlyBadge => 'Salt okunur';

  @override
  String get terminalReadOnlyHint =>
      'Bu terminali izleyebilirsiniz. Ona yazmak, boyutunu değiştirmek veya durdurmak için bu sohbetteki her depoya yazma erişimi gerekir.';

  @override
  String get environmentOperateNeedsWrite =>
      'Bu ortamı izleyebilirsiniz. Başlatmak, durdurmak veya yeniden başlatmak için sohbetteki her depoya yazma erişimi gerekir.';

  @override
  String get environmentHostApprovalOwner =>
      'Bu sunucuda çalışır. Başlayabilmesi için onaylayın.';

  @override
  String get environmentHostApprovalMember =>
      'Bu sunucuda çalışır. Başlayabilmesi için sunucu sahibinin onaylaması gerekir.';

  @override
  String get environmentHostApprove => 'Onayla';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Bir çalışma alanı yöneticisi olarak onaylayın: yalnızca bir yöneticinin kopyası gizli değerlerini gösterir ve onaylamak bunları geri kaydeder.';

  @override
  String get environmentHostUnapproved =>
      'Sunucu sahibi bu ortamı henüz onaylamadı, bu yüzden bu sunucuda çalışamaz.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Bu ortamı henüz onaylamadınız. Bu sunucuda çalışır, bu yüzden tanımını onayladığınızda başlar.';

  @override
  String get environmentHostApprovalReview => 'İncele ve onayla';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Bu alanı açmak için $provider hesabına oturum açın.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return '$forge hesabınız, bu alanın kullandığı bir depoyu okuyamıyor.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Kod barındırma hesabınız, bu alanın kullandığı bir depoyu okuyamıyor.';

  @override
  String get spaceAccessNoGrant =>
      'Bu alanın kullandığı bir depo için okuma erişiminiz yok. Bir çalışma alanı yöneticisi bunu verebilir.';

  @override
  String get spaceAccessFailed => 'Bu alan açılamadı.';

  @override
  String get contextExplorerRefused =>
      'Bağlam dökümü bu oturumda kullanılamıyor.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Bağlı bir deponun hem sahibi (organizasyon) hem de depo adı olmalı.';

  @override
  String get repoCodeNoReadGrant =>
      'Bu depoyu okuma erişiminiz yok. Bir çalışma alanı yöneticisi erişim verebilir.';

  @override
  String get repoCodeNoWriteGrant =>
      'Bu depoyu okuyabilirsiniz ama değiştiremezsiniz. Bir çalışma alanı yöneticisi yazma erişimi verebilir.';

  @override
  String get repoCodeNoReviewGrant =>
      'Bu depoyu okuyabilirsiniz ama inceleyemezsiniz. Bir çalışma alanı yöneticisi inceleme erişimi verebilir.';

  @override
  String get rigWatchOnlyBadge => 'Yalnızca izleme';

  @override
  String get rigWatchOnlyHint =>
      'Bu makineyi izleyebilirsiniz. Makineyi sürmek, portlarını yönlendirmek, içine yapıştırmak ya da üzerine dosya bırakmak için bu alandaki her depoya yazma erişimi gerekir.';

  @override
  String get rigStartNeedsWrite =>
      'Burada bir makine başlatmak için bu alandaki her depoya yazma erişimi gerekir. Bir çalışma alanı yöneticisi bunu verebilir.';

  @override
  String get rigViewRefused =>
      'Bu makineyi görüntüleyemezsiniz. Okuma erişiminiz olmayan bir alana ait.';

  @override
  String get rigPortsWatchOnly =>
      'Bu portları değiştirmek için bu alandaki her depoya yazma erişimi gerekir.';

  @override
  String get rigHolderOnly =>
      'Bu makineyi yalnızca makinenin açıldığı kişi sürebilir. Makine o kişinin kendi oturum açmalarını kullanır.';

  @override
  String get rigHolderOnlyHint =>
      'Bu makineyi izleyebilirsiniz. Makine, açıldığı kişinin oturum açmalarını kullanır; bu yüzden makineyi yalnızca o kişi sürebilir, portlarını yönlendirebilir, içine yapıştırabilir veya üzerine dosya bırakabilir.';

  @override
  String get refusalStorageBusy =>
      'Sunucunun veritabanı şu an meşgul. Birazdan tekrar deneyin.';

  @override
  String get refusalStorageFull =>
      'Sunucunun diski dolu, bu yüzden hiçbir şey kaydedilemiyor. Sunucu sahibinin yer açması gerekiyor.';

  @override
  String get refusalStorageDamaged =>
      'Bu çalışma alanının verisi bozuk. Sunucu sahibinin bir yedekten geri yüklemesi gerekiyor.';

  @override
  String get refusalStorageReadOnly =>
      'Sunucu sahibi bir yedekten geri yükleyene kadar bu çalışma alanı salt okunur durumda, bu yüzden değişiklikler kaydedilemez.';

  @override
  String get refusalStorageNewerSchema =>
      'Bu veri sunucunun daha yeni bir sürümü tarafından yazıldı. Sunucuyu güncelleyin, sonra tekrar deneyin.';

  @override
  String get refusalStorageForeignFile =>
      'Sunucu, yazmadığı bir veritabanı dosyası buldu. Sunucu sahibinin sunucunun veri klasörünü kontrol etmesi gerekiyor.';

  @override
  String get refusalWorkspaceDeleted => 'Bu çalışma alanı silindi.';

  @override
  String get refusalIdempotencyInProgress =>
      'Bu istek hâlâ işleniyor. Bitmesini bekleyin, ardından sonucu kontrol edin.';

  @override
  String get refusalImportMissingSource =>
      'Sunucuda bu yolda bir dosya yok. Hiçbir şey değiştirilmedi.';

  @override
  String get refusalImportDamaged =>
      'Bu dosya bozuk, bu yüzden geri yüklenemez. Hiçbir şey değiştirilmedi.';

  @override
  String get refusalImportChecksumMismatch =>
      'Bu dosya, yedeğin kaydettiği sağlama toplamıyla eşleşmiyor; değiştirilmiş ya da bozulmuş olabilir. Hiçbir şey değiştirilmedi.';

  @override
  String get refusalImportNewerSchema =>
      'Bu dosya sunucunun daha yeni bir sürümü tarafından yazıldı. Geri yüklemek için sunucuyu güncelleyin. Hiçbir şey değiştirilmedi.';

  @override
  String get refusalImportForeignFile =>
      'Bu dosya bir çalışma alanı veritabanı değil. Hiçbir şey değiştirilmedi.';

  @override
  String get refusalImportSchemaMismatch =>
      'Bu dosya bu sunucunun biçimine getirilemedi. Hiçbir şey değiştirilmedi.';

  @override
  String get refusalImportRouteConflict =>
      'Bu dosya, bu sunucudaki başka bir çalışma alanına ait bağlantılar içeriyor ve geri yüklenmesi bu bağlantıları ele geçirir. Hiçbir şey değiştirilmedi.';

  @override
  String get workspaceReadOnlyBannerTitle => 'Bu çalışma alanı salt okunur';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Verisi bütünlük denetiminden geçemedi, bu yüzden değişiklikler kaydedilemez. Her şey hâlâ okunabilir. Sunucu sahibi bir yedekten geri yükleyebilir.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Verisi bütünlük denetiminden geçemedi, bu yüzden değişiklikler kaydedilemez. Her şey hâlâ okunabilir. Yazılabilir hale getirmek için bir yedekten geri yükleyin.';

  @override
  String get workspaceReadOnlyBannerAction => 'Yedeklemeleri aç';

  @override
  String get serverNoticesLabel => 'Dikkatinizi gerektiriyor';

  @override
  String get serverNoticeReadOnlyStatus => 'Salt okunur';

  @override
  String serverNoticeSince(String time) {
    return '$time itibarıyla';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Veritabanı bütünlük denetiminden geçemedi; bu yüzden yalnızca okunabiliyor ve her değişikliği reddediyor. Aşağıdaki listelerden bir yedekten geri yükleyin; siz geri yükleyene kadar son sağlam kopyası saklanır.';

  @override
  String get serverNoticeDetails => 'Ayrıntılar';

  @override
  String get backupSnapshotUnverified => 'Doğrulanmadı';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Bu anlık görüntü doğrulanamıyor. Ya hiç tamamlanmadı ya da anlık görüntüler sağlama toplamı kaydetmeden önce alındı; bu yüzden tüm kurulumu geri yüklemek için kullanılamaz. İçerdiği çalışma alanı dosyaları yine de tek tek geri yüklenebilir.';

  @override
  String get backupSnapshotLastGoodCopy => 'Son sağlam kopya';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Hasarlı bir çalışma alanının son sağlam kopyasını içerdiği için saklanıyor. Bu çalışma alanı geri yüklenene kadar temizlik bu yedeğe dokunmaz.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Bu, hasarlı bir çalışma alanının son sağlam kopyası. Silerseniz o çalışma alanını geri yüklemek için elinizde başka bir şey kalmaz.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'İncelemeniz için $count izin tutuldu. Bunlar sayfanın en üstünde listelenir.',
      one:
          'İncelemeniz için 1 izin tutuldu. Bu sayfanın en üstünde listelenir.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Geri yüklenen kopyalardan tutulanlar';

  @override
  String get importHoldsExplainer =>
      'Geri yüklenen bir kopya, bu sunucuda kendi başına hiçbir izin veremez. Bu izinler kopyada vardı: birini kabul ederek yeniden verin ya da reddederek kaldırın.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Ajanlar, bir kişinin onayı olmadan şunu yapabilir: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Ajanlar, bir kişi onayladıktan sonra şunu yapabilir: $action';
  }

  @override
  String importHoldCommand(String command) {
    return '$command ile başlayan komutları çalıştır';
  }

  @override
  String get importHoldScopeWorkspace => 'Bu çalışma alanındaki her yerde';

  @override
  String importHoldScopeSpace(String space) {
    return '$space space\'inde';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return '$agent ajanı için';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Sandbox\'lar $path programını çalıştırabilir';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person, $repo deposunu değiştirebilir';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person, $repo deposundaki pull request\'leri inceleyebilir';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person, $repo deposuna $level erişimi alır';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person, $role rolünü alır';
  }

  @override
  String importHoldInvite(String role) {
    return '$role rolüyle katılmak için açık bir davet';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$role rolüyle, $count depoya inceleme ya da yazma erişimiyle katılmak için açık bir davet',
      one:
          '$role rolüyle, 1 depoya inceleme ya da yazma erişimiyle katılmak için açık bir davet',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Bu uygulama sürümünün tanımlayamadığı bir izin';

  @override
  String importHoldRestoredAt(String time) {
    return '$time geri yüklendi';
  }

  @override
  String get importHoldAccept => 'Kabul et';

  @override
  String get importHoldDismiss => 'Reddet';

  @override
  String get importHoldAcceptTitle => 'Bu izin verilsin mi?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nKabul etmek bunu sunucuda hemen verir.';
  }

  @override
  String get importHoldAccepted => 'İzin verildi.';

  @override
  String get importHoldNotApplied =>
      'Hiçbir izin verilmedi: bunun kime ya da neye ait olduğu artık bu çalışma alanında değil.';

  @override
  String get mcpWorkspaceServers => 'Çalışma alanı MCP sunucuları';

  @override
  String get mcpWorkspaceServersDescription =>
      'Bu çalışma alanındaki her ajan çalıştırması, bu sunucuların araçlarını alır; Claude Code\'da da yerleşik harness\'te de. Control Center her sunucuya bağlanır ve araçlarını iletir.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Bu çalışma alanının MCP sunucularını yalnızca çalışma alanı yöneticileri görebilir ve değiştirebilir.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Çalışma alanı MCP sunucuları, bağlı olunan sunucuda kullanılamıyor.';

  @override
  String get mcpWorkspaceServersEmpty => 'Henüz çalışma alanı MCP sunucusu yok';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Bu çalışma alanındaki her ajan çalıştırmasına araçlarını vermek için bir sunucu ekleyin.';

  @override
  String get mcpAddServer => 'Sunucu ekle';

  @override
  String get mcpStatusAwaitingApproval => 'Onay bekleniyor';

  @override
  String get mcpPublicAddressesOnly => 'Yalnızca genel adresler';

  @override
  String get mcpApproveServer => 'Onayla';

  @override
  String get mcpApprovalStdioOwner =>
      'Bu sunucu, sunucu kullanıcısı olarak sunucu ana makinesinde bir komut çalıştırır. Siz onaylamadan başlamaz.';

  @override
  String get mcpApprovalStdioMember =>
      'Bu sunucu sunucu ana makinesinde bir komut çalıştırır, bu yüzden sunucu sahibi onaylamadan başlamaz.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Bu sunucu yalnızca genel adreslere erişebilir. Ana makinenin localhost ve yerel ağ gibi özel ağına da erişmesine izin vermek için onaylayın.';

  @override
  String get mcpApprovalRemoteMember =>
      'Bu sunucu, sunucu sahibi onaylayana kadar yalnızca genel adreslere erişebilir.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Yerleşik MCP sunucusu ile bu çalışma alanındaki ajan çalıştırmalarının araçlarını aldığı MCP sunucuları.';

  @override
  String get mcpPersonalServers => 'Kendi MCP sunucularınız';

  @override
  String get mcpPersonalServersDescription =>
      'Bu sunucuları yalnızca siz görürsünüz ve yalnızca bu çalışma alanında başlattığınız ajan çalıştırmaları araçlarını alır.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Kendi MCP sunucularınız, bağlı olunan sunucuda kullanılamıyor.';

  @override
  String get mcpPersonalServersEmpty => 'Henüz kendi MCP sunucunuz yok';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Bu çalışma alanında başlattığınız ajan çalıştırmalarına araçlarını vermek için bir sunucu ekleyin.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Yalnızca bu çalışma alanında başlattığınız çalıştırmalar bunu kullanır. Sunucu sahibi olarak kaydetmek onu onaylar.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Yalnızca bu çalışma alanında başlattığınız çalıştırmalar bunu kullanır. Yalnızca genel adreslere erişebilir.';

  @override
  String get mcpServerSignInNeeded =>
      'Bu sunucunun araçlarını kullanmak için oturum açın.';

  @override
  String get mcpServerSignIn => 'Oturum aç';

  @override
  String mcpServerSignInTitle(String name) {
    return '$name için oturum aç';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deneme hakkınız kaldı.',
      one: '1 deneme hakkınız kaldı.',
    );
    return 'Tarayıcınızın gösterdiği kod bu değil. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Süre doldu, reddedildi veya çok fazla yanlış kod girildi. Yeni bir oturum açma sayfası için yeniden başlatın.';

  @override
  String get mcpServerSignInStartAgain => 'Yeniden başlat';

  @override
  String mcpServerSignedIn(String name) {
    return '$name hesabında oturum açıldı.';
  }

  @override
  String get mcpRemoveServer => 'Sunucuyu kaldır';

  @override
  String mcpRemoveServerTitle(String name) {
    return '$name kaldırılsın mı?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Ajan çalıştırmaları bu sunucunun araçlarını kaybeder ve sunucunun kayıtlı gizli değerleri silinir.';

  @override
  String mcpServerEnabledToggle(String name) {
    return '$name sunucusunu aç veya kapat';
  }

  @override
  String get mcpServerEditorAddTitle => 'MCP sunucusu ekle';

  @override
  String mcpServerEditorEditTitle(String name) {
    return '$name düzenle';
  }

  @override
  String get mcpServerNameHelper =>
      'Harfler, rakamlar, kısa çizgiler ve alt çizgiler. Ajanlar araçlarını bu adla görür.';

  @override
  String get mcpServerNameInvalid =>
      'En fazla 24 harf, rakam, kısa çizgi veya alt çizgi kullanın; harf ya da rakamla başlayın.';

  @override
  String get mcpServerNameTaken =>
      'Burada bu adı zaten kullanan başka bir sunucu var.';

  @override
  String get mcpServerTransportLabel => 'Taşıma';

  @override
  String get mcpServerTransportStdio => 'Komut';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Komut';

  @override
  String get mcpServerCommandRequired => 'Çalıştırılacak komutu girin.';

  @override
  String get mcpServerArgsLabel => 'Bağımsız değişkenler';

  @override
  String get mcpServerArgsHelper => 'Satır başına bir bağımsız değişken.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Kullanıcı adı, parola veya #fragment içermeyen bir http veya https URL girin.';

  @override
  String get mcpServerEnvLabel => 'Ortam değişkenleri';

  @override
  String get mcpServerHeadersLabel => 'Üstbilgiler';

  @override
  String get mcpServerOauthClientTitle => 'OAuth istemcisi';

  @override
  String get mcpServerOauthClientDescription =>
      'Yalnızca önceden kaydedilmiş bir istemciyle oturum açmaya izin veren sunucular için. Boş bırakırsanız Control Center kendini kaydeder.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Bir gizli anahtar kayıtlı. Değiştirmek için yenisini girin.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Boşluk içermeyen bir istemci id girin. İstemci gizli anahtarı için istemci id gerekir.';

  @override
  String get mcpServerRegistrationRefused =>
      'Bu sunucu yalnızca önceden kaydedilmiş istemcilerle oturum açar. Sunucuyu düzenleyin ve bir OAuth istemci id girin.';

  @override
  String get mcpServerSecretsDescription =>
      'Değerler gizli olarak saklanır ve bir daha gösterilmez.';

  @override
  String get mcpServerHeadersExample =>
      'Örneğin, bearer belirteci içeren bir Authorization üstbilgisi.';

  @override
  String get mcpServerEnvAdd => 'Değişken ekle';

  @override
  String get mcpServerHeaderAdd => 'Üstbilgi ekle';

  @override
  String get mcpServerSecretValueHint => 'Değer';

  @override
  String get mcpServerSecretNewValueHint => 'Yeni değer';

  @override
  String get mcpServerSecretReplace => 'Değeri değiştir';

  @override
  String get mcpServerSecretUndo => 'Geri al';

  @override
  String get mcpServerSecretRemovedOnSave => 'Kaydedince kaldırılır';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name geçerli bir değişken adı değil. Harf, rakam ve alt çizgi kullanın; rakamla başlamayın.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name ayarlanamaz. Bağlantının kendisinin yönetmediği geçerli bir üstbilgi adı kullanın.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Taşıma yöntemini değiştirmek, kayıtlı değerleri siler.';

  @override
  String get mcpServerEnabledDescription =>
      'Kapalıyken sunucu başlatılmaz ve ajanlar araçlarını görmez.';

  @override
  String get mcpServerEditorStdioMember =>
      'Sunucu ana makinesinde çalışır, bu yüzden sunucu sahibi onaylamadan başlamaz. Başlatma biçimini değiştirmek yeniden onay ister.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Sunucu sahibi onaylayana kadar yalnızca genel adreslere erişir. Bağlantı biçimini değiştirmek yeniden onay ister.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Sunucu ana makinesinde, sunucu kullanıcısı olarak çalışır. Kaydetmek onu onaylar.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Kaydetmek, ana makinenin özel ağına da erişmesini onaylar.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center bu sunucuyu kaydedemedi. Ayarlarını kontrol edip yeniden deneyin.';

  @override
  String get mcpServerNotFound =>
      'Bu sunucu artık yok. Biri kaldırmış olabilir.';

  @override
  String get scriptToolCalls => 'Araç çağrıları';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çağrı',
      one: '1 çağrı',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count çalışıyor';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count başarılı';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count başarısız';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count reddedildi';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count iptal edildi';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count kuyrukta';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count atlandı';
  }

  @override
  String get scriptStepQueued => 'Kuyrukta';

  @override
  String get scriptStepSkipped => 'Atlandı';

  @override
  String get scriptGroupLoop => 'Döngü';

  @override
  String get scriptGroupEach => 'Her biri için';

  @override
  String get scriptGroupParallel => 'Paralel';

  @override
  String get scriptGroupFunction => 'İşlev';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çağrı daha göster',
      one: '1 çağrı daha göster',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Betikte yeri belirlenemeyen çağrılar';

  @override
  String get scriptToolComputed => 'Araç';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'Betik';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satır',
      one: '1 satır',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Çalışıyor';

  @override
  String get scriptStateCompleted => 'Tamamlandı';

  @override
  String get scriptStateFailed => 'Başarısız';

  @override
  String get scriptStateTimedOut => 'Süre doldu';

  @override
  String get scriptStateCancelled => 'İptal edildi';

  @override
  String get scriptStateMemoryExceeded => 'Bellek yetersiz';

  @override
  String get scriptStateOutputExceeded => 'Çıktı çok fazla';

  @override
  String get scriptStateSandboxError => 'Sandbox hatası';

  @override
  String get scriptStateRefused => 'Reddedildi';

  @override
  String get transcriptToolDenied => 'Reddedildi';

  @override
  String get transcriptStatusRunningScript => 'Bir betik çalıştırılıyor…';

  @override
  String get scriptOriginLine => 'Ajanın çalıştırdığı bir betikten';

  @override
  String get scriptOriginShow => 'Betiği göster';

  @override
  String get codeModeTitle => 'Kod modu';

  @override
  String get codeModeSubtitle =>
      'Ajanlar, araçlarını tek tek çağırmak yerine onları çağıran kısa bir betik yazabilir.';

  @override
  String get codeModeUnavailable => 'Kullanılamıyor';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Bu sunucu betik çalıştıramaz, bu yüzden buradaki ajanlar araçlarını tek tek çağırır. Sunucunun açıklaması: $reason';
  }

  @override
  String get codeModeNoReason => 'bir neden belirtilmedi.';

  @override
  String get codeModeViewExecutions => 'Kod çalıştırmalarını görüntüle';

  @override
  String get codeModeLimitsLabel => 'Sınırlar';

  @override
  String get codeModeLimitsSubtitle =>
      'Bir betik ne kadar süre ve ne kadar ileri gidebilir. Varsayılanlar çoğu çalışma alanı için uygundur.';

  @override
  String get codeModeLimitsDisclosure => 'Sınırları ayarla';

  @override
  String get codeModeLimitsAtDefaults => 'Varsayılanlar';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count değişti',
      one: '1 değişti',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Varsayılanları kullan';

  @override
  String get codeModeLimitWallClock => 'Betik başına süre';

  @override
  String get codeModeLimitWallClockHelp =>
      'Bir kişinin yanıtını beklemek için harcanan süre sayılmaz.';

  @override
  String get codeModeLimitCpu => 'İşlemci süresi';

  @override
  String get codeModeLimitCpuHelp =>
      'Betiğin kendisinin hesaplama için harcadığı süre.';

  @override
  String get codeModeLimitHeap => 'Bellek';

  @override
  String get codeModeLimitHeapHelp =>
      'Betiğin çalışırken kullanabileceği bellek.';

  @override
  String get codeModeLimitNestedCalls => 'Betik başına araç çağrısı';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Bu sınırın üzerindeki çağrılar reddedilir ve betiğe nedeni bildirilir.';

  @override
  String get codeModeLimitInFlight => 'Aynı anda çağrı';

  @override
  String get codeModeLimitInFlightHelp =>
      'Bir betiğin aynı anda çalışır durumda olabileceği çağrı sayısı.';

  @override
  String get codeModeLimitOutputTokens => 'Ajanın okuduğu çıktı';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Uzun çıktı kısaltılır; ajan kalanını istek üzerine okuyabilir.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Varsayılan $defaultValue. $min ile $max arası.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return '$min ile $max arasında bir tam sayı girin.';
  }

  @override
  String get codeModeSuffixSeconds => 'sn';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'çağrı';

  @override
  String get codeModeSuffixTokens => 'token';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu sunucu, tüm çalışma alanlarında aynı anda en fazla $count betik çalıştırır.',
      one:
          'Bu sunucu, tüm çalışma alanlarında aynı anda en fazla 1 betik çalıştırır.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value ms';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value sn';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes dk $seconds sn';
  }

  @override
  String get codeModeRefusedLimitUnknown =>
      'Sunucu bu sınırlardan birini tanımıyor.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Bu sınırlardan biri sunucunun izin verdiği aralığın dışında.';

  @override
  String get codeModeRefusedUnknownSetting => 'Sunucu bu ayarı tanımadı.';

  @override
  String get runsPageTitle => 'Çalıştırmalar';

  @override
  String get runsPageSubtitle =>
      'Bu çalışma alanındaki her ajan çalıştırması, en yenisi önce: neyle çalıştığı, nasıl bittiği ve günlükleri.';

  @override
  String get runsFilterSpace => 'Alan';

  @override
  String get runsFilterConversation => 'Sohbet';

  @override
  String get runsFilterRole => 'Rol';

  @override
  String runsFilterChildrenOf(String title) {
    return '$title alt sohbetleri';
  }

  @override
  String get runsFilterModel => 'Model';

  @override
  String get runsFilterStatus => 'Durum';

  @override
  String get runsFilterEndReason => 'Nasıl bitti';

  @override
  String get runsFilterAll => 'Tümü';

  @override
  String get runsFilterClear => 'Filtreleri temizle';

  @override
  String get runsEmpty => 'Eşleşen çalıştırma yok';

  @override
  String get runsEmptyDescription =>
      'Bir ajan çalışmaya başladığında çalıştırmalar burada görünür.';

  @override
  String get runsLoadOlder => 'Eski çalıştırmaları yükle';

  @override
  String get runsAllLoaded => 'Daha eski çalıştırma yok';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Eski çalıştırmalar yüklenemedi: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return '$conversation sohbetinde çalıştırma, $status, $started başladı';
  }

  @override
  String get runsDurationRunning => 'Çalışıyor';

  @override
  String get runEndCompleted => 'Tamamlandı';

  @override
  String get runEndError => 'Başarısız';

  @override
  String get runEndStoppedByUser => 'Bir kişi durdurdu';

  @override
  String get runEndBudget => 'Bütçe sınırına ulaşıldı';

  @override
  String get runEndSilence => 'Sessizliğe girdi';

  @override
  String get runEndUsageLimit => 'Kullanım sınırı';

  @override
  String get runEndServerStopped => 'Sunucu durdu';

  @override
  String get runEndArchived => 'Durduruldu: sohbeti arşivlendi';

  @override
  String get runDetailBack => 'Tüm çalıştırmalar';

  @override
  String get runDetailNotFound => 'Bu çalıştırma kullanılamıyor';

  @override
  String get runDetailStarted => 'Başladı';

  @override
  String get runDetailEnded => 'Bitti';

  @override
  String get runDetailDuration => 'Süre';

  @override
  String get runDetailModel => 'Model';

  @override
  String get runDetailEndReason => 'Nasıl bitti';

  @override
  String get runDetailConversation => 'Sohbet';

  @override
  String get runDetailOpenConversation => 'Sohbeti aç';

  @override
  String get runDetailError => 'Hata';

  @override
  String get runDetailSummary => 'Özet';

  @override
  String get runDetailParent => 'Başlatan';

  @override
  String get runDetailChildren => 'Başlattığı çalıştırmalar';

  @override
  String get runDetailTranscript => 'Transkript';

  @override
  String get runDetailRawLog => 'Ham günlük';

  @override
  String get runDetailLogPath => 'Günlük dosyası';

  @override
  String get runDetailCopyLogPath => 'Günlük yolunu kopyala';

  @override
  String get runDetailNoLog => 'Bu çalıştırma günlük yazmadı';

  @override
  String get runDetailLogTrimmed => 'Eski satırlar sunucu tarafından kırpıldı';

  @override
  String get runDetailLogFailed => 'Günlük okunamadı';

  @override
  String get runDetailRecord => 'Çalıştırma';

  @override
  String get agentsPanelViewLogs => 'Günlükleri görüntüle';

  @override
  String get observabilityRunsButton => 'Çalıştırmalar';

  @override
  String get paletteRuns => 'Ajan çalışmaları';

  @override
  String get codeExecutionsTitle => 'Kod çalıştırmaları';

  @override
  String get codeExecutionsSubtitle =>
      'Ajanların bu çalışma alanında çalıştırdığı betikler ve yaptıkları her araç çağrısı.';

  @override
  String get codeExecutionsEmpty => 'Burada henüz betik çalıştırılmadı.';

  @override
  String get codeExecutionsEmptyFiltered => 'Bu filtrelerle eşleşen betik yok.';

  @override
  String get codeExecutionsStatusFilter => 'Sonuç';

  @override
  String get codeExecutionsAllOutcomes => 'Tüm sonuçlar';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonuç',
      one: '1 sonuç',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Tek bir çalıştırmadan betikler';

  @override
  String get codeExecutionsScopeConversation => 'Tek bir konuşmadan betikler';

  @override
  String get codeExecutionsShowAll => 'Tümünü göster';

  @override
  String get codeExecutionUntitled => 'Adsız betik';

  @override
  String get codeExecutionRecord => 'Kayıt';

  @override
  String get codeExecutionBackToList => 'Kod çalıştırmalarına dön';

  @override
  String get codeExecutionNotFound =>
      'Bu kod çalıştırması bu çalışma alanında değil. Çalıştırmasıyla birlikte kaldırılmış olabilir.';

  @override
  String get codeExecutionRefusedSpace =>
      'Bu betik açamayacağınız bir alanda çalıştı, bu yüzden kaydı gizli kalır.';

  @override
  String get codeExecutionOpenRecord => 'Kaydı aç';

  @override
  String get codeExecutionFactStarted => 'Başladı';

  @override
  String get codeExecutionFactDuration => 'Süre';

  @override
  String get codeExecutionFactCalls => 'Araç çağrıları';

  @override
  String get codeExecutionFactSurface => 'Şuradan çalıştırıldı';

  @override
  String get codeExecutionSurfaceHarness => 'Yerleşik ajan';

  @override
  String get codeExecutionSurfaceMcp => 'Harici ajan';

  @override
  String get codeExecutionFactCpu => 'İşlemci süresi';

  @override
  String get codeExecutionFactMemory => 'En yüksek bellek';

  @override
  String get codeExecutionOpenConversation => 'Konuşmayı aç';

  @override
  String get codeExecutionRunScripts => 'Bu çalıştırmadaki betikler';

  @override
  String get codeExecutionScript => 'Betik';

  @override
  String get codeExecutionConsole => 'Konsol';

  @override
  String get codeExecutionOutputTruncated =>
      'Çıktı, tutulan kapasiteye sığması için kesildi.';

  @override
  String get codeExecutionNoPayload => 'Betik ve çıktısı artık tutulmuyor.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araç çağrısı',
      one: '1 araç çağrısı',
      zero: 'Araç çağrıları',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Betik hiçbir araç çağırmadı.';

  @override
  String get codeExecutionCallCompleted => 'Tamamlandı';

  @override
  String get codeExecutionCallFailed => 'Başarısız';

  @override
  String get codeExecutionCallDenied => 'Reddedildi';

  @override
  String get codeExecutionCallCancelled => 'İptal edildi';

  @override
  String get codeExecutionCallTimedOut => 'Süre doldu';

  @override
  String get codeExecutionCallUnknownTool => 'Bilinmeyen araç';

  @override
  String get codeExecutionCallInvalidArgs => 'Geçersiz bağımsız değişkenler';

  @override
  String get codeExecutionGateAllowed => 'İzinli';

  @override
  String get codeExecutionGateApproved => 'Bir kişi onayladı';

  @override
  String get codeExecutionGateDenied => 'Reddedildi';

  @override
  String get codeExecutionGateNotReached => 'Denetlenmedi';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Bir kişi için $duration beklendi';
  }

  @override
  String get codeExecutionCallArguments => 'Bağımsız değişkenler';

  @override
  String get codeExecutionCallResult => 'Sonuç';

  @override
  String codeExecutionCallResultSize(String size) {
    return '$size döndürdü';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bayt',
      one: '1 bayt',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Betik bir hata fırlattı ve bunu yakalayan olmadı.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Betik $name fırlattı ve bunu yakalayan olmadı.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Betik hiçbir zaman tamamlanamayacak bir şeyi bekledi.';

  @override
  String get codeExecutionEndedCpu => 'Betik işlemci süresini tüketti.';

  @override
  String get codeExecutionEndedHeap => 'Betik bellek sınırına ulaştı.';

  @override
  String get codeExecutionEndedOutput =>
      'Betik, bir betiğin izin verilenden fazla çıktı yazdı.';

  @override
  String get codeExecutionEndedDeadline => 'Betiğin süresi doldu.';

  @override
  String get codeExecutionEndedCancelled => 'Betik bitmeden iptal edildi.';

  @override
  String get codeExecutionEndedShutdown => 'Betik çalışırken sunucu kapandı.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Betik çalışırken sunucu durdu. Sunucu yeniden başladığında kayıt kapatıldı.';

  @override
  String get codeExecutionEndedInternal =>
      'Betikleri çalıştıran program kendi kendine başarısız oldu.';

  @override
  String get codeExecutionEndedStart =>
      'Betikleri çalıştıran program başlatılamadı.';

  @override
  String get codeExecutionEndedLockdown =>
      'Betikleri çalıştıran program kendini kilitleyemedi, bu yüzden betik çalıştırılmadı.';

  @override
  String get codeExecutionEndedExited =>
      'Betikleri çalıştıran program, betik bitmeden durdu.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Betikleri çalıştıran program, çalıştığı kuralları ihlal etti ve durduruldu.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Betikleri çalıştıran program yanıt vermeyi kesti ve durduruldu.';

  @override
  String get codeExecutionEndedHostError =>
      'Betiği çalıştırırken sunucu bir hatayla karşılaştı.';

  @override
  String get codeExecutionRunningNote =>
      'Hâlâ çalışıyor. Araç çağrıları bittikçe burada görünür, sonuç ise bittiğinde görünür.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bir çalışma alanının betikleri en fazla $count tanesini kullanabilir.',
      one: 'Bir çalışma alanının betikleri en fazla 1 tanesini kullanabilir.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Hedef';

  @override
  String get wakeOriginGoalCheck => 'Hedef kontrolü';

  @override
  String get wakeOriginGoalReview => 'Hedef incelemesi';

  @override
  String get wakeOriginSchedule => 'Zamanlama';

  @override
  String get wakeOriginWatch => 'İzleme';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Üst sohbetten yanıt',
      'other': '$agent yanıtı',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Yanıt';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Üst sohbetten mesaj',
      'other': '$agent mesajı',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'İleti';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Üst sohbetten tamamlanan iş',
      'other': '$agent tarafından tamamlanan iş',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Tamamlanan iş';

  @override
  String get wakeOriginLimitReset => 'Sınır sıfırlandı';

  @override
  String get wakeOriginRecovery => 'Kurtarma';

  @override
  String get wakeOriginAssignment => 'Atama';

  @override
  String get wakeOriginPipelineStep => 'Pipeline adımı';

  @override
  String get wakeOriginImprovementReview => 'İyileştirme incelemesi';

  @override
  String get wakeKindStopped =>
      'Bir kişi çalıştırmayı durdurduğu için tutuldu.';

  @override
  String get wakeKindAttempts => 'Teslimat üç kez başarısız oldu.';

  @override
  String get wakeKindAgentDeleted => 'Bu sohbet artık yok.';

  @override
  String get wakeKindAgentNotDispatchable => 'Alt sohbet kapatıldı.';

  @override
  String get wakeKindConversationArchived => 'Sohbet arşivlendi.';

  @override
  String get wakeKindPersonRemoved =>
      'Adına hareket ettiği kişi çalışma alanından ayrıldı.';

  @override
  String get wakeKindBudgetBlocked => 'Bir bütçe çalıştırmayı engelliyor.';

  @override
  String get wakeKindTakeOver => 'Bir kişi çalışma ağacını devraldı.';

  @override
  String get wakeKindRateCapConversation =>
      'Bu konuşma son bir saatte uyandırmalardan 30 çalıştırma başlattı.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Bu çalışma alanı son bir saatte uyandırmalardan 300 çalıştırma başlattı.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Ajanın buradaki canlı çalıştırması girdi kabul etmiyor.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Ajanın buradaki canlı çalıştırması farklı çalışıyor, bu yüzden bu, ondan sonra kendi çalıştırmasını başlatır.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Ajanın buradaki canlı çalıştırması başka birine adına çalışıyor, bu yüzden bu, ondan sonra kendi çalıştırmasını başlatır.';

  @override
  String get wakeKindDispatchRefused => 'Çalıştırma başlatılamadı.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Salt okunur bir çalıştırma için sandbox kullanılamıyor.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Bu ajanın arka ucu bir çalıştırmayı salt okunur tutamıyor.';

  @override
  String get wakeKindServerStopped =>
      'Bir sunucu yeniden başlatması çalıştırmayı durdurdu.';

  @override
  String get wakeKindServerRestarted =>
      'Sunucu bir kişinin çalıştırması sırasında yeniden başlatıldı.';

  @override
  String get wakeKindGuardFailed =>
      'Teslimattan önceki bir kontrol başarısız oldu.';

  @override
  String get wakeKindLimit =>
      'Sağlayıcının kullanım sınırının sıfırlanmasını bekliyor.';

  @override
  String get wakeKindLimitRunLive =>
      'Kullanım sınırındaki çalıştırmanın bitmesi bekleniyor.';

  @override
  String get wakeKindWakeMissed => 'Sunucu kapalıyken kaçırıldı.';

  @override
  String get wakeKindPipelineRunEnded => 'Pipeline çalıştırması bitti.';

  @override
  String get wakeKindGoalEnded => 'Hedefi sona erdi.';

  @override
  String get wakeKindGoalBudgetExhausted => 'Hedef bütçesini tüketti.';

  @override
  String get wakeKindGoalReviewStale =>
      'Bu inceleme istendikten sonra hedef değişti.';

  @override
  String get wakeKindGoalPaused => 'Hedef duraklatıldı.';

  @override
  String get wakeKindGoalHeld => 'Hedef tutuluyor.';

  @override
  String get wakeKindGoalStopped => 'Hedef durduruldu.';

  @override
  String get wakeKindAskSettled => 'Yanıtladığı soru zaten sonuçlandı.';

  @override
  String get wakeKindRuleEnded => 'Zamanlaması sona erdi.';

  @override
  String get wakeKindUnknown => 'Bu sürümün adlandırmadığı bir neden:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uyandırma bekliyor',
      one: '1 uyandırma bekliyor',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Zamanı $time';
  }

  @override
  String get wakeStripDueNow => 'Şimdi zamanı geldi';

  @override
  String get wakeStripHeld => 'Tutuldu';

  @override
  String wakeStripExpires(String time) {
    return 'Sona erer: $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Deneme $attempt';
  }

  @override
  String get wakeStripCancel => 'Uyandırmayı iptal et';

  @override
  String get wakeStripDeliverNow => 'Şimdi teslim et';

  @override
  String get wakeStripResume => 'Sürdür';

  @override
  String get wakeStripDismiss => 'Yoksay';

  @override
  String get wakeStripResumeAll => 'Tümünü sürdür';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Yalnızca bu çalıştırması kendisine ait olan kişi sürdürebilir.';

  @override
  String get wakeReceiptStarted => 'Bir çalıştırma başlattı.';

  @override
  String get wakeReceiptPushed => 'Canlı çalıştırmaya aktarıldı.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Hâlâ bekliyor. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Teslim edilmedi. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Zaten teslim edildi.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uyandırma sürdürüldü.',
      one: '1 uyandırma sürdürüldü.',
      zero: 'Hiçbir şey sürdürülmedi.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Bu uyandırma başka bir kişi adına hareket ediyor. Yalnızca onlar teslim edebilir veya sürdürebilir.';

  @override
  String get wakeRefusalSettled => 'Bu uyandırma zaten sonuçlandı.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tutulan ileti',
      one: '1 tutulan ileti',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Tutulan iletileri gönder';

  @override
  String get heldSteeringDelete => 'Tutulan iletiyi sil';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tutulan ileti gönderildi.',
      one: '1 tutulan ileti gönderildi.',
      zero: 'Hiçbir şey tutulmadı.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Denetleyici, $countString bekleyen öğe için uyandırıldı',
      'unnamed':
          'Bu sohbetin ajanı, $countString bekleyen öğe için uyandırıldı',
      'other': '$agent, $countString bekleyen öğe için uyandırıldı',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Denetleyici uyandırıldı',
      'unnamed': 'Bu sohbetin ajanı uyandırıldı',
      'other': '$agent uyandırıldı',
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
      'checker': 'Denetleyici için bir uyandırma teslim edilmedi.',
      'unnamed': 'Bu sohbetin ajanı için bir uyandırma teslim edilmedi.',
      'other': '$agent için bir uyandırma teslim edilmedi.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Sunucu kapalıyken denetleyici için bir uyandırma kaçırıldı.',
      'unnamed':
          'Sunucu kapalıyken bu sohbetin ajanı için bir uyandırma kaçırıldı.',
      'other': 'Sunucu kapalıyken $agent için bir uyandırma kaçırıldı.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Bu sohbetin ajanı için zamanlama ayarlandı.',
      'other': '$agent için zamanlama ayarlandı.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Bu sohbetin ajanı için zamanlama sona erdi.',
      'other': '$agent için zamanlama sona erdi.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Zamanlamayı aç';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Bu sohbetin ajanı kendi sözleriyle kendisi için bu notu bıraktı:',
      'other': '$agent, kendi sözleriyle kendisi için bu notu bıraktı:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'Bir kişinin ayarladığı hatırlatma:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return '$provider kullanım sınırında duraklatıldı. Sınır $time saatinde sıfırlanır.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return '$provider kullanım sınırında duraklatıldı. $time saatinde sürdürülecek.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return '$provider kullanım sınırından sonra sürdürüldü.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Artık $provider kullanım sınırında beklemiyor.';
  }

  @override
  String get workFeedLimitParkResume => 'Sürdür';

  @override
  String get workFeedLimitParkCancel => 'İptal';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Sohbet sıkıştırıldıktan sonra bu sohbetin ajanına aktarılan durum',
      'other': 'Sohbet sıkıştırıldıktan sonra $agent ajanına aktarılan durum',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Ayrıntıları göster';

  @override
  String get workFeedHideDetails => 'Ayrıntıları gizle';

  @override
  String get workFeedCommandRefused => 'Komut reddedildi.';

  @override
  String get wakeRuleEndFired => 'Tek seferlik çalıştırmasını yaptı.';

  @override
  String get wakeRuleEndExpired => 'Bitiş tarihine ulaştı.';

  @override
  String get wakeRuleEndRunCap => 'Çalıştırma hakkını kullandı.';

  @override
  String get wakeRuleEndCostCap => 'Maliyet sınırına ulaştı.';

  @override
  String get wakeRuleEndGoalEnded => 'Hedefi bitti.';

  @override
  String get wakeRuleEndCancelled => 'İptal edildi.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Adına hareket ettiği kişi çalışma alanından ayrıldı.';

  @override
  String get wakeRuleEndInvalidRow => 'Kayıtlı ayarları okunamadı.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Aralık çok kısa. Daha uzun bir aralık seçin.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Bu zaman çok yakın. Daha sonraki bir zaman seçin.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Bu uyandırma zinciri çalıştırma hakkını veya süresini kullandı.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Bunun izleyeceği şeyi göremezsiniz.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Bir bitiş verin, örneğin --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Bu sohbette zaten izin verilen kadar zamanlama var.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Zaman okunamıyor.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Not çok uzun.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Bitiş çok uzakta.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Çalıştırma, gün veya bütçe sınırı aralığın dışında.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Yalnızca bir döngü kendi sonraki zamanını seçebilir.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Bu izlenemez.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Bu zamanlama zaten sona erdi.';

  @override
  String get wakeRuleRefusalNotYours => 'Bu zamanlama başka birine ait.';

  @override
  String get workRefusalUnknown => 'Sunucu bunu reddetti:';

  @override
  String get goalRefusalAlreadyActive =>
      'Bu sohbetin zaten etkin bir hedefi var.';

  @override
  String get goalRefusalNotInReview => 'Bu hedef inceleme beklemiyor.';

  @override
  String get goalRefusalEvidenceIncomplete => 'Hedefin kanıtı eksik.';

  @override
  String get goalRefusalClaimPending =>
      'Tamamlandığına dair iddia hâlâ kontrol ediliyor.';

  @override
  String get goalRefusalNotActiveSegment => 'Bu hedefte çalışan bir bölüm yok.';

  @override
  String get goalRefusalNotYours =>
      'Bunu yalnızca bu hedefi başlatan kişi yapabilir.';

  @override
  String get goalRefusalNotPaused => 'Önce hedefi duraklatın.';

  @override
  String get goalRefusalContractInvalid => 'Hedefin sözleşmesi okunamıyor.';

  @override
  String get goalRefusalCommandInvalid => 'Bu /goal komutu okunamıyor.';

  @override
  String goalCardWorking(int segment) {
    return 'Çalışıyor · bölüm $segment';
  }

  @override
  String get goalCardWaiting => 'Bir sonraki uyandırmasını bekliyor';

  @override
  String get goalCardVerifying => 'Bitip bitmediği kontrol ediliyor';

  @override
  String goalCardLimitUntil(String time) {
    return 'Kullanım sınırında duraklatıldı · $time saatinde sürdürülecek';
  }

  @override
  String get goalCardLimit => 'Kullanım sınırında duraklatıldı';

  @override
  String get goalCardPerson => 'Bir kişiye ihtiyaç var';

  @override
  String get goalCardByPerson => 'Bir kişi tarafından duraklatıldı';

  @override
  String get goalCardNeedsReview =>
      'İnceleme bekliyor: tamamlandığını söylüyor, ama hiçbir şey bunu doğrulamadı';

  @override
  String goalCardSegments(int run, int max) {
    return 'Bölüm $run / $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Bölüm $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent / $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time kaldı';
  }

  @override
  String get goalCardOverdue => 'Son tarihi geçti';

  @override
  String get goalCardDoneMeans => 'Tamamlanma ölçütleri';

  @override
  String get goalCardChecks => 'Kontroller';

  @override
  String get goalCardCheckPassed => 'Geçti';

  @override
  String goalCardCheckFailed(int code) {
    return 'Başarısız · çıkış $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Süre doldu';

  @override
  String get goalCardCheckNotRerun =>
      'Yeniden çalıştırılmadı: hiçbir şey değişmedi';

  @override
  String get goalCardCheckBroken => 'Çalıştırılamıyor';

  @override
  String get goalCardCheckNotRun => 'Henüz çalıştırılmadı';

  @override
  String get goalCardCriterionMet => 'Karşılandı';

  @override
  String get goalCardCriterionUnmet => 'Karşılanmadı';

  @override
  String get goalCardCriterionCannotTell => 'Anlaşılamıyor';

  @override
  String get goalCardVerdictPass => 'Son kontrol: tamamlandı';

  @override
  String get goalCardVerdictFail => 'Son kontrol: tamamlanmadı';

  @override
  String get goalCardVerdictCannotVerify => 'Son kontrol: karar verilemedi';

  @override
  String get goalCardConcerns => 'Endişeler';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Doğrulayan: $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Kendisi doğruladı (ayrı denetleyici yok)';

  @override
  String get goalCardClosedByPerson =>
      'Geçen bir kontrol olmadan bir kişi tarafından kapatıldı';

  @override
  String get goalCardNoMachineCheck => 'Makine kontrolü yok';

  @override
  String get goalCardAddCheck => 'Kontrol ekle';

  @override
  String get goalCardOpen => 'Hedefi aç';

  @override
  String get goalCardApprove => 'Tamamlanmayı onayla';

  @override
  String get goalCardApproveTitle =>
      'Bu hedef tamamlandı olarak kapatılsın mı?';

  @override
  String get goalCardApproveBody =>
      'Hiçbir kontrol bunu doğrulamadı. Hedefi kendi sözünüze dayanarak kapatırsınız ve hedef, bir kişinin bunu doğrulanmadan kapattığını kaydeder.';

  @override
  String get goalCardApproveConfirm => 'Tamamlandı olarak kapat';

  @override
  String get goalCardResumeNotYours =>
      'Sürdürmek veya bütçesini artırmak, hedefi başlatan kişiye aittir.';

  @override
  String get goalHoldDetailStalled => 'Son bölümlerinde ilerleme yok.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Bölümlerde ilerleme olmadan beklemede.';

  @override
  String get goalHoldDetailVerificationFailed => 'Son kontrol başarısız oldu.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Denetleyici, bitip bitmediğini anlayamadı.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Kontrollerini çalıştırmak için sandbox kullanılamıyor.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Denetleyici ajanı kullanılamıyor. Başka bir denetleyici seçin, sonra sürdürün.';

  @override
  String get goalHoldDetailCheckBroken => 'Bu kontrol çalıştırılamıyor:';

  @override
  String get goalHoldDetailWakeSkipped => 'Uyandırması teslim edilmedi.';

  @override
  String get goalHoldDetailClaimPending =>
      'Tamamlandığına dair iddiası bir kontrolü bekliyor.';

  @override
  String get goalHoldDetailUnanswered =>
      'Bir kişiye sorulan soru veya onay isteği yanıtsız kaldı.';

  @override
  String get goalHoldDetailLimitParks =>
      'Kullanım sınırlarına çok sık takıldı. Gözden geçirin, sonra sürdürün.';

  @override
  String get goalHoldDetailInput => 'Konuşmada bir yanıt bekleniyor.';

  @override
  String get slashHintGoal =>
      'Bitene kadar bir hedefe doğru çalışın. Bayraklar: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Bir görevi her aralıkta veya ajanın hızında tekrarlayın';

  @override
  String get slashHintSchedule =>
      'Bir görevi sonra çalıştırın: in 2h, at 09:00 veya cron ile';

  @override
  String get slashHintRefine =>
      'Bu konuşmadaki işi inceleyin ve iyileştirmeler önerin';

  @override
  String get notifGoalCompleted => 'Hedef tamamlandı';

  @override
  String get notifGoalFailed => 'Hedef başarısız oldu';

  @override
  String get notifGoalCancelled => 'Hedef iptal edildi';

  @override
  String get notifGoalBudgetExhausted => 'Hedef bütçesini tüketti';

  @override
  String get notifGoalNeedsReview => 'Bir hedef incelemenizi bekliyor';

  @override
  String get notifGoalNeedsPerson => 'Bir hedefe sizin ilginiz gerekiyor';

  @override
  String get notifGoalOnHold => 'Bir hedef tutuluyor';

  @override
  String get notifWakeRuleEnded => 'Bir zamanlama sona erdi';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count şey sizi bekliyor',
      one: '1 şey sizi bekliyor',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iyileştirme önerildi',
      one: 'Bir iyileştirme önerildi',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Bir pipeline çalıştırması bütçesinde tutuluyor';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return '$cap sınırından $spent harcandı';
  }

  @override
  String get inboxGoalNeedsReview => 'Hedef incelemeyi bekliyor';

  @override
  String get inboxGoalNeedsPerson => 'Hedefe sizin ilginiz gerekiyor';

  @override
  String get inboxImprovementProposed => 'İyileştirme önerildi';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Bu öneri hakkında biri zaten karar verdi.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Bu değişiklik, mevcut beceriye karşı geçen bir değerlendirmeden geçmedi ya da beceri ölçüldükten sonra değişti. Değerlendirmeyi yeniden çalıştırın.';

  @override
  String get improvementRefusalChangedSince =>
      'Hedef, bu önerildikten sonra değişti. Reddedin ve ajanın yeniden önermesine izin verin.';

  @override
  String get improvementRefusalTargetMissing =>
      'Bu önerinin değiştirdiği şey artık yok.';

  @override
  String get improvementRefusalCampaignState =>
      'Değerlendirme, mevcut durumunda başlayamaz veya bitemez.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Bu konuşma yakın zamanda incelendi. Daha sonra yeniden deneyin.';

  @override
  String get improvementRefusalAdminRequired =>
      'Bu öneri hakkında yalnızca bir çalışma alanı yöneticisi karar verebilir.';

  @override
  String get improvementKindMemoryFact => 'Bellek bilgisi';

  @override
  String get improvementKindPolicy => 'Politika';

  @override
  String get improvementKindSkillEdit => 'Beceri değişikliği';

  @override
  String get improvementKindSkillNew => 'Yeni beceri';

  @override
  String get improvementScopeRepository => 'Bu depo';

  @override
  String get improvementScopeWorkspace => 'Tüm çalışma alanı';

  @override
  String get improvementStatusProposed => 'Önerildi';

  @override
  String get improvementStatusAccepted => 'Kabul edildi';

  @override
  String get improvementStatusRejected => 'Reddedildi';

  @override
  String get improvementStatusRolledBack => 'Geri alındı';

  @override
  String get improvementStatusExpired => 'Süresi doldu';

  @override
  String get improvementOperationAdd => 'Ekler';

  @override
  String get improvementOperationReplace => 'Değiştirir';

  @override
  String get improvementOperationRemove => 'Kaldırır';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Bir kez, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Her $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return '$cron zamanlamasına göre ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Ajan seçtiğinde, 1 ila 60 dakika arayla';

  @override
  String get scheduleTriggerPrChecks =>
      'Pull request’in kontrolleri bittiğinde';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return '$pr kontrolleri bittiğinde';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Pull request bir inceleme veya yanıt aldığında';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return '$pr bir inceleme veya yanıt aldığında';
  }

  @override
  String get scheduleTriggerPrMerged => 'Pull request birleştirildiğinde';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return '$pr birleştirildiğinde';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Ortamın bir görevi çıktığında veya hazır olduğunda';

  @override
  String scheduleTriggerTicket(String id) {
    return '$id bileti sonuçlandığında';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return '$id pipeline çalıştırması bittiğinde';
  }

  @override
  String get goalNextWaiting => 'Beklediği şey geldiğinde devam eder.';

  @override
  String get goalNextVerifying =>
      'Kontroller ve inceleme bittiğinde tamamlanır veya çalışmaya devam eder.';

  @override
  String get goalNextLimit => 'Kullanım sınırı sıfırlandığında sürdürülür.';

  @override
  String get goalNextPerson =>
      'Bir kişi sorusunu veya onay isteğini yanıtladığında devam eder.';

  @override
  String get goalNextByPerson =>
      'Bir kişi sürdürene kadar duraklatılmış kalır.';

  @override
  String get goalNextNeedsReview =>
      'Tamamlandı olarak onaylayın veya çalışmaya devam etmesi için sürdürün.';

  @override
  String get goalNextWorking =>
      'Tamamlanana veya bir sınıra ulaşana kadar, bir bölüm bir seferde çalışmaya devam eder.';

  @override
  String get goalContractAddCheck => 'Kontrol ekle';

  @override
  String goalContractChecksFull(int max) {
    return 'Bir hedefte en fazla $max kontrol olabilir.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count / $max kontrol';
  }

  @override
  String get goalContractCheckTaskHint => 'Ortam görevi adı, örneğin test';

  @override
  String get goalContractCheckCommandHint => 'Komut, örneğin make test';

  @override
  String get goalContractCheckWhere => 'Nerede çalışır';

  @override
  String get goalContractCheckInWorktree => 'Çalışma ağacında';

  @override
  String get goalContractCheckInEnvironment => 'Ortam görevi';

  @override
  String get goalContractSecondsSuffix => 'sn';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 ile $max saniye arası';
  }

  @override
  String get goalContractRemoveCheck => 'Kontrolü kaldır';

  @override
  String get goalContractDoneMeans => 'Tamamlanma ölçütleri';

  @override
  String get goalContractDoneMeansHelp =>
      'Her ölçüt, bir denetleyicinin onaylayabileceği tek bir şeydir.';

  @override
  String get goalContractCriterionHint =>
      'Sürüm notları birleştirilen her değişikliği listeler';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'En fazla $max karakter.';
  }

  @override
  String get goalContractRemoveCriterion => 'Ölçütü kaldır';

  @override
  String get goalContractAddCriterion => 'Ölçüt ekle';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Bir hedefte en fazla $max ölçüt olabilir.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count / $max ölçüt';
  }

  @override
  String get goalContractChecks => 'Kontroller';

  @override
  String get goalContractChecksHelp =>
      'Ajan tamamlandığını söylediğinde sunucu bunları çalıştırır. Kontrolü olmayan bir hedef yalnızca incelemeye dayanır.';

  @override
  String get goalContractBoundaries => 'Sınırlar';

  @override
  String get goalContractBoundariesHint => 'Genel API’yi değiştirmeyin';

  @override
  String get goalContractStopWhen => 'Şu durumda durup sorun';

  @override
  String get goalContractStopWhenHint => 'Bir taşıma verileri silerdi';

  @override
  String get goalContractEditTitle =>
      'Tamamlanmanın ne anlama geldiğini düzenle';

  @override
  String get goalCheckerLabel => 'Denetleyici';

  @override
  String get goalCheckerNone => 'Ayrı denetleyici yok';

  @override
  String get goalCheckerNoneWeaker =>
      'Ayrı bir denetleyici olmadan ajan kendi işini inceler; bu daha az şey yakalar.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Örneğin $agent: farklı bir sağlayıcıdaki bir denetleyici, aynı kör noktaları paylaşma olasılığı daha düşüktür.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Hedef ajanından farklı bir sağlayıcıdaki bir denetleyici, onun kör noktalarını paylaşma olasılığı daha düşüktür.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return '$cap sınırından $spent harcandı.';
  }

  @override
  String get raiseCapNewCap => 'Dolar cinsinden yeni sınır';

  @override
  String raiseCapMustExceed(String cap) {
    return '$cap değerinden büyük bir değer girin.';
  }

  @override
  String get raiseCapConfirm => 'Sınırı artır';

  @override
  String goalPursuedBy(String agent) {
    return 'Üzerinde çalışan: $agent';
  }

  @override
  String get goalOpenConversation => 'Konuşmayı aç';

  @override
  String goalStarted(String time) {
    return 'Başladı $time';
  }

  @override
  String get goalStopTitle => 'Bu hedef durdurulsun mu?';

  @override
  String get goalStopBody =>
      'Ajan üzerinde kalıcı olarak çalışmayı bırakır. Şimdiye kadarki işi konuşmada kalır.';

  @override
  String get goalRaiseBudgetTitle => 'Bütçeyi artırın ve sürdürün';

  @override
  String get goalRaiseBudgetAction => 'Bütçeyi artır';

  @override
  String get goalSectionNow => 'Şimdi';

  @override
  String get goalFactSegments => 'Bölümler';

  @override
  String get goalFactMoney => 'Harcanan';

  @override
  String get goalFactDeadline => 'Son tarih';

  @override
  String get goalFactNoProgress => 'İlerleme yok';

  @override
  String get goalNoDeadline => 'Yok';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, $left kaldı';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Son $count bölümde ilerleme olmadı',
      one: 'Son bölümde ilerleme olmadı',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Amaç';

  @override
  String get goalSectionContract => 'Tamamlanmanın ne anlama geldiği';

  @override
  String get goalContractPauseFirst =>
      'Tamamlanmanın ne anlama geldiğini veya kimin denetlediğini değiştirmek için hedefi duraklatın.';

  @override
  String get goalContractEdit => 'Düzenle';

  @override
  String get goalCheckerChange => 'Denetleyiciyi değiştir';

  @override
  String get goalContractNone =>
      'Henüz bir şey yazılmadı. Tamamlandığına ajan karar verir.';

  @override
  String get goalCheckerSelf =>
      'Ayrı denetleyici yok: ajan kendi işini doğrular.';

  @override
  String goalCheckerIs(String agent) {
    return 'Denetleyen: $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'Çalışma ağacında, en fazla $seconds sn';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Ortam görevi, en fazla $seconds sn';
  }

  @override
  String get goalSectionVerification => 'Doğrulama';

  @override
  String get goalNotVerifiedYet =>
      'Henüz doğrulanmadı. Ajan tamamlandığını söylemedi.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Tur $round / $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Ajanın iddiası';

  @override
  String get goalCheckOutputTail => 'Çıktı (son satırlar)';

  @override
  String goalCheckExitCode(int code) {
    return 'Geçti · çıkış $code';
  }

  @override
  String get goalVerificationReview => 'İnceleme';

  @override
  String get goalVerificationNoVerdict => 'Henüz inceleme yok.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Zamanlamalar ve uyandırmalar';

  @override
  String get goalNoSchedules => 'Zamanlama veya bekleyen uyandırma yok.';

  @override
  String get goalPendingWakes => 'Bekleyen uyandırmalar';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound => 'Bu hedef yok veya açamayacağınız bir space’te.';

  @override
  String get scheduleStatusActive => 'Etkin';

  @override
  String get scheduleStatusPaused => 'Duraklatıldı';

  @override
  String get scheduleStatusEnded => 'Sona erdi';

  @override
  String get scheduleWhenBusySkip => 'Ajan meşgulken bir tetiklemeyi atlar';

  @override
  String get scheduleWhenBusyQueue => 'Ajan boşalana kadar bekler';

  @override
  String get scheduleDeliverRun => 'Bir çalıştırma başlatır';

  @override
  String get scheduleDeliverNotify => 'Yalnızca bildirir';

  @override
  String get scheduleNew => 'Yeni zamanlama';

  @override
  String get schedulesEmpty => 'Zamanlama veya izleme yok';

  @override
  String get schedulesEmptyHint =>
      'Ajanlar bunları /loop ve /schedule ile ayarlar, ya da siz bir tane oluşturabilirsiniz.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Sorumlu: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs çalıştırma',
      one: '1 çalıştırma',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips atlama',
      one: '1 atlama',
      zero: 'atlama yok',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Biter $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return '$time tarihinden beri tutuluyor: sohbet durduruldu. Oraya bir mesaj yazmak ya da tutulan uyandırmaları sürdürmek onu yeniden çalıştırır.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Sonraki: $times';
  }

  @override
  String get schedulesTitle => 'Zamanlamalar';

  @override
  String get schedulesSubtitle =>
      'Ajanları uyandıran zamanlamalar, döngüler ve izlemeler.';

  @override
  String get scheduleWhenLabel => 'Ne zaman tetiklenir';

  @override
  String get scheduleWhenEvery => 'Tekrar tekrar, her…';

  @override
  String get scheduleWhenCron => 'Cron zamanlamasına göre';

  @override
  String get scheduleWhenOnceIn => 'Bir kez, … sonra';

  @override
  String get scheduleWhenOnceAt => 'Bir kez, bir sonraki … de';

  @override
  String get scheduleDurationLabel => 'Aralık';

  @override
  String get scheduleDurationHelp =>
      's, m, h veya d kullanın, örneğin 30m veya 1h30m. Tekrarlar en az 60 sn arayla olur.';

  @override
  String get scheduleDurationInvalid =>
      'Bu bir süre değil. 30m veya 2h gibi yazın.';

  @override
  String get scheduleHour => 'Saat';

  @override
  String get scheduleMinute => 'Dakika';

  @override
  String get scheduleCronLabel => 'Cron (dakika saat gün ay haftanın günü)';

  @override
  String get scheduleCronInvalid => 'Tetiklenen beş alanlı bir cron değil.';

  @override
  String get scheduleTimeInvalid =>
      'Bu, 09:00 veya 2026-11-21T09:00Z gibi ileride bir zaman değil.';

  @override
  String scheduleDaysRange(int max) {
    return '1 ile $max gün arası.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option bir seçenek değil.';
  }

  @override
  String get scheduleLimits => 'Sınırlar';

  @override
  String get schedulePresetWeekdays => 'Hafta içi 09:00\'da';

  @override
  String get schedulePresetDaily => 'Her gün 09:00\'da';

  @override
  String get schedulePresetHourly => 'Her saat, tam saatte';

  @override
  String get scheduleZoneLabel => 'Saat dilimi';

  @override
  String get scheduleZoneHelp =>
      'Boş bırakılırsa çalışma alanının saat dilimi kullanılır.';

  @override
  String get scheduleZoneInvalid =>
      'Bu bir saat dilimi değil. Europe/Berlin gibi yazın.';

  @override
  String get scheduleCreateTitle => 'Yeni zamanlama';

  @override
  String get scheduleSpaceLabel => 'Space';

  @override
  String get scheduleSpaceHint => 'Bir space seçin';

  @override
  String get scheduleConversationLabel => 'Konuşma';

  @override
  String get scheduleConversationHint => 'Bir konuşma seçin';

  @override
  String get scheduleNoteLabel => 'Her çalıştırma neyle başlar';

  @override
  String get scheduleNoteHint =>
      'Gece neyin değiştiğini özetleyin ve engellenen her şeyi işaretleyin.';

  @override
  String get scheduleExpiresInDays => 'Bitiş (gün sonra)';

  @override
  String get scheduleExpiresInDaysHelp => 'Boş: 30 gün, en fazla 365.';

  @override
  String get scheduleMaxRuns => 'Çalıştırma sınırı';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Boş: sınır yok, en fazla $max.';
  }

  @override
  String get scheduleCostCap => 'Maliyet sınırı (dolar)';

  @override
  String get scheduleCostCapHelp => 'Boş: çalışma alanının varsayılanı.';

  @override
  String get scheduleWhenBusyLabel => 'Ajan meşgulse';

  @override
  String get scheduleWhenBusyDefault => 'Bu tür için varsayılan';

  @override
  String get scheduleDeliverLabel => 'Her tetikleme';

  @override
  String get scheduleCreate => 'Zamanlamayı oluştur';

  @override
  String get scheduleExtendTitle => 'Bu zamanlamayı uzat';

  @override
  String scheduleExtendNow(String current, String latest) {
    return '$current tarihinde bitiyor. En geç $latest tarihine kadar yaşayabilir.';
  }

  @override
  String get scheduleExtendDays => 'Gün ekle';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'En geç $latest tarihinde bitebilir.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 ile $max çalıştırma arası.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'En az 1 dolar, en fazla $max.';
  }

  @override
  String get scheduleExtend => 'Uzat';

  @override
  String get scheduleRemoveTitle => 'Bu zamanlama kaldırılsın mı?';

  @override
  String get scheduleDeleteTitle => 'Bu zamanlama silinsin mi?';

  @override
  String get scheduleRemoveBody =>
      'Listeden kalkar. Çalıştırmaları konuşmada kalır.';

  @override
  String get scheduleDeleteBody =>
      'Kalıcı olarak tetiklenmeyi durdurur. Çalıştırmaları konuşmada kalır.';

  @override
  String get scheduleRemove => 'Kaldır';

  @override
  String get scheduleDelete => 'Sil';

  @override
  String get scheduleOwnerOnly =>
      'Sürdürmeyi veya uzatmayı yalnızca sahibi yapabilir.';

  @override
  String get schedulesBackToList => 'Tüm zamanlamalar';

  @override
  String get scheduleNoteByAgent => 'Ajanın yazdığı not';

  @override
  String get scheduleNoteByPerson => 'Bir kişinin yazdığı not';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Not, son olarak $name tarafından düzenlendi';
  }

  @override
  String get scheduleNoNote => 'Not yok.';

  @override
  String get schedulePause => 'Duraklat';

  @override
  String get scheduleResume => 'Sürdür';

  @override
  String get scheduleOpenChainRoot => 'Bu zincirin ilk zamanlamasını aç';

  @override
  String get scheduleSectionFacts => 'Ayrıntılar';

  @override
  String get scheduleFactConversation => 'Konum';

  @override
  String get scheduleConversationUnknown => 'Göremeyebileceğiniz bir konuşma';

  @override
  String get scheduleFactOwner => 'Sorumlu';

  @override
  String get scheduleNoOwner => 'Kimse';

  @override
  String get scheduleFactNextFires => 'Sonraki tetiklemeler';

  @override
  String get scheduleFactNext => 'Sonraki tetikleme';

  @override
  String get scheduleFactHeld => 'Tutuldu';

  @override
  String get scheduleFactLast => 'Son tetikleme';

  @override
  String get scheduleFactRuns => 'Çalıştırmalar';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çalıştırma, sınır yok',
      one: '1 çalıştırma, sınır yok',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$max çalıştırmadan $count';
  }

  @override
  String get scheduleFactSkips => 'Atlamalar';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tetikleme atlandı',
      one: '1 tetikleme atlandı',
      zero: 'Yok',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Harcanan';

  @override
  String get scheduleFactEnds => 'Bitiş';

  @override
  String get scheduleFactWhenBusy => 'Ajan meşgulse';

  @override
  String get scheduleFactDeliver => 'Her tetikleme';

  @override
  String get scheduleFactChain => 'Zincir';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs çalıştırma kaldı',
      one: '1 çalıştırma kaldı',
    );
    return 'Zincirde $_temp0, zincir $time tarihinde biter';
  }

  @override
  String get scheduleFactCreated => 'Oluşturuldu';

  @override
  String get scheduleSectionHistory => 'Son uyandırmalar ve çalıştırmalar';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Başlamayı bekliyor';

  @override
  String get scheduleRunRunning => 'Çalışıyor';

  @override
  String get scheduleRunCompleted => 'Bitti';

  @override
  String get scheduleRunFailed => 'Başarısız';

  @override
  String get scheduleNotFound =>
      'Bu zamanlama yok veya açamayacağınız bir space’te.';

  @override
  String get improvementCampaignTitle => 'Bir değerlendirme çalıştırın';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Her görev $repetitions kez çalışır',
      one: 'Her görev bir kez çalışır',
    );
    return '$_temp0, mevcut beceri ve değişiklikle birlikte. En fazla $budget harcar, bu çalışma alanına yazılır.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Değerlendirme, ayarladığınız bütçeye kadar derlemi mevcut beceri ve değişiklikle birlikte çalıştırır.';

  @override
  String get improvementCampaignUnavailable =>
      'Değerlendirmeler şu anda bu sunucuda çalıştırılamaz.';

  @override
  String get improvementCampaignCorpus => 'Derlem';

  @override
  String get improvementCampaignProvider => 'Sağlayıcı';

  @override
  String get improvementCampaignModel => 'Model';

  @override
  String get improvementCampaignRepetitions => 'Görev başına çalıştırma';

  @override
  String get improvementCampaignBudget => 'Bütçe (dolar)';

  @override
  String improvementCampaignRange(int max) {
    return '1 ile $max arası.';
  }

  @override
  String get improvementCampaignStart => 'Değerlendirmeyi başlat';

  @override
  String get improvementRollbackTitle => 'Bu değişiklik geri alınsın mı?';

  @override
  String get improvementRollbackBody =>
      'Değiştirdiği metin geri gelir, yeter ki o zamandan beri kimse değiştirmemiş olsun.';

  @override
  String get improvementRollback => 'Geri al';

  @override
  String get improvementRolledBackDone => 'Geri alındı.';

  @override
  String get improvementNeedsAdmin =>
      'Bu öneriye yalnızca bir çalışma alanı yöneticisi karar verebilir: tüm çalışma alanı için bir beceriyi veya politikayı değiştirir.';

  @override
  String get improvementAdminDecides =>
      'Yönetici olarak bu öneriye siz karar verirsiniz: tüm çalışma alanı için bir beceriyi veya politikayı değiştirir.';

  @override
  String get improvementNeedsCampaign =>
      'Bu beceri değişikliğini kabul etmeden önce geçen bir değerlendirme çalıştırın.';

  @override
  String get improvementsBackToList => 'Tüm iyileştirmeler';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Kabul et';

  @override
  String get improvementAcceptedDone => 'Kabul edildi.';

  @override
  String get improvementReject => 'Reddet';

  @override
  String get improvementRejectedDone => 'Reddedildi.';

  @override
  String get improvementRunEvaluation => 'Değerlendirme çalıştır';

  @override
  String get improvementSectionChange => 'Neyin değiştiği';

  @override
  String get improvementTarget => 'Hedef';

  @override
  String improvementScopeLine(String scope) {
    return 'Geçerli olduğu yer: $scope';
  }

  @override
  String get improvementNewText => 'Yeni metin';

  @override
  String get improvementRemovedText => 'Kaldırılan metin';

  @override
  String get improvementExpected => 'Beklenen etki';

  @override
  String get improvementSectionEvidence => 'Kanıt ve karar';

  @override
  String get improvementNoEvidence => 'Eklenmiş kanıt yok.';

  @override
  String get improvementEvidenceRuns => 'Çalıştırmalar';

  @override
  String get improvementEvidenceMessages => 'İletiler';

  @override
  String improvementOpenMessage(int index) {
    return 'İleti $index';
  }

  @override
  String get improvementEvidenceChecks => 'Kontrol sonuçları';

  @override
  String get improvementEvaluation => 'Değerlendirme';

  @override
  String get improvementCampaignNone => 'Henüz değerlendirilmedi.';

  @override
  String get improvementCampaignRunning => 'Değerlendirme çalışıyor.';

  @override
  String get improvementCampaignPassed =>
      'Değerlendirme geçti: tam olarak çalıştı ve değişiklik, mevcut becerinin çözdüğü kadar en az çalıştırmayı çözdü. Bu, daha iyi olduğunu kanıtlamaz. Kabul edilebilir.';

  @override
  String get improvementCampaignFailed =>
      'Değerlendirme geçmedi ya da beceri ölçüldükten sonra değişti. Yeniden çalıştırın veya değişikliği reddedin.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status, $name tarafından, $time';
  }

  @override
  String get improvementSomeone => 'birisi';

  @override
  String improvementExpires(String time) {
    return 'Biri karar vermezse $time tarihinde sona erer.';
  }

  @override
  String get improvementOpenApplied => 'Değiştirdiğini aç';

  @override
  String get improvementsTitle => 'İyileştirmeler';

  @override
  String get improvementsSubtitle =>
      'Ajanların belleklerine, notlarına, politikalarına ve becerilerine önerdiği değişiklikler.';

  @override
  String get improvementsEmpty => 'Öneri yok';

  @override
  String get improvementsEmptyHint =>
      'Ajanlar işlerini inceledikten sonra iyileştirme önerir, örneğin /refine ile.';

  @override
  String get improvementRowNeedsAdmin => 'Bir yönetici karar verir';

  @override
  String get improvementNotFound =>
      'Bu öneri yok veya açamayacağınız bir space’te.';

  @override
  String get dispatchSettingsTitle => 'Zamanlamalar';

  @override
  String get dispatchLimitsLabel => 'Zamanlama sınırları';

  @override
  String get dispatchLimitsSubtitle =>
      'Ajanların tutabileceği zamanlama ve izleme sayısı için sınırlar ve varsayılanlar.';

  @override
  String dispatchLimitRange(int max) {
    return '1 ile $max arası';
  }

  @override
  String get dispatchLimitPerConversation => 'Sohbet başına';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Bir sohbetin tutabileceği etkin veya duraklatılmış zamanlamalar.';

  @override
  String get dispatchLimitPerWorkspace => 'Çalışma alanında';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Tüm çalışma alanında etkin veya duraklatılmış zamanlamalar.';

  @override
  String get dispatchLimitCostCap => 'Varsayılan maliyet sınırı (dolar)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Kendi sınırını belirtmeyen bir zamanlamanın toplamda harcayabileceği tutar.';

  @override
  String get dispatchLimitZone => 'Saat dilimi';

  @override
  String get dispatchLimitZoneHelp =>
      'Cron zamanlamalarının saati belirtilmediğinde okunduğu dilim ve günlük özetin dilimi.';

  @override
  String get dispatchUnattendedLabel => 'Kimse yanıtlamadığında';

  @override
  String get dispatchUnattendedSubtitle =>
      'Sunucunun başlattığı bir çalıştırmanın bir kişiyi ne kadar bekleyeceği ve bekleyenlerin günlük özetinin ne zaman gideceği.';

  @override
  String get dispatchUnattendedExpiry => 'İstekler ne kadar beklesin (saat)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Bu süreden sonra bir onay reddedilmiş, bir soru yanıtsız sayılır. Kendi sorularını yanıtlaması ayarlanan hedefler 10 dakika sonra bunları kendisi yanıtlar.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min ile $max saat arası';
  }

  @override
  String get dispatchDigestHour => 'Günlük özet saati';

  @override
  String dispatchDigestHourHelp(String zone) {
    return '$zone dilimine göre, yukarıdaki saat dilimi.';
  }

  @override
  String get dispatchDigestHourRange => '0 ile 23 arası';

  @override
  String get goalRecordCrumb => 'Hedef';

  @override
  String get goalNodeNeedsObjective => 'Amacı yazın.';

  @override
  String get goalNodeContractInvalid =>
      'Sözleşmede bir alan sınırını aşıyor; düzeltilene kadar kaydedilmez.';

  @override
  String get goalNodeBudget => 'Bütçe (dolar)';

  @override
  String get goalNodeBudgetHelp =>
      'Hedefin harcayabileceği en yüksek tutar. Tükenirse hedef bir kişi için tutulur.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Zorunlu: 0’dan büyük, en fazla $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Bölüm sınırı';

  @override
  String get goalNodeMaxRunsHelp =>
      'İsteğe bağlı. Hedefin alabileceği en fazla bölüm (ajan çalıştırması).';

  @override
  String get goalNodeDeadline => 'Son tarih (saat)';

  @override
  String get goalNodeDeadlineHelp =>
      'İsteğe bağlı. Adım hedefi başlattığı andan itibaren saat.';

  @override
  String goalNodeRange(int max) {
    return '1 ile $max arası veya boş.';
  }

  @override
  String get goalNodeContract => 'Sözleşme';

  @override
  String get goalNodeContractHelp =>
      'Tamamlanmanın ne anlama geldiği: denetleyicinin kontrol ettiği ölçütler ve geçmesi gereken komutlar.';

  @override
  String get nodeConfigObjective => 'Amaç';

  @override
  String pipelineRunGoalStep(String step) {
    return '$step adımı bir hedef üzerinde çalışıyor';
  }

  @override
  String get pipelineRunOpenGoal => 'Hedefi aç';

  @override
  String get pipelineRunHeldBudget =>
      'Bu çalıştırma tutuldu: maliyet sınırına ulaştı.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Bu çalıştırma tutuluyor ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return '$cap sınırından $spent harcandı. Sınırı artırın, çalıştırma devam eder.';
  }

  @override
  String get pipelineRunRaiseCap => 'Sınırı artır';

  @override
  String get pipelineRunRaiseCapTitle => 'Çalıştırmanın maliyet sınırını artır';

  @override
  String get pipelineRunCapRaised =>
      'Sınır artırıldı. Çalıştırma kısa süre içinde devam eder.';

  @override
  String get goalLaunchChecks => 'Kontroller';

  @override
  String get goalLaunchChecksHelp =>
      'Hedef bitmeden önce geçmesi gereken komutlar. İsteğe bağlı.';

  @override
  String get goalLaunchFresh => 'Her bölümü baştan başlat';

  @override
  String get goalLaunchFreshHelp =>
      'Her çalıştırma, konuşma geçmişi olmadan, yalnızca hedef ve notlarından başlar.';

  @override
  String get goalLaunchAssume =>
      'Kimse yanıtlamadığında kendi sorularını yanıtlasın';

  @override
  String get goalLaunchAssumeHelp =>
      '10 dakika yanıtsız kalırsa ajan varsayımını belirtir ve durdurma koşulları izin veriyorsa devam eder.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return '$provider kullanım sınırından sonra $time saatinde sürdürüldü.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return '$time saatinde iptal edildi. $provider kullanım sınırından sonra sürdürülmedi.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return '$time saatinde, $provider kullanım sınırından sonra sürdürülmeden süresi doldu.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return '$provider kullanım sınırından sonra sürdürülmedi ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return '/$command komutu reddedildi.';
  }

  @override
  String get improvementRefusalQueued =>
      'Bu konuşmanın bir incelemesi zaten çalışmayı bekliyor.';

  @override
  String get workRefusalWakeQueueFull =>
      'Burada zaten çok fazla uyandırma bekliyor. Birkaçı çalıştıktan sonra yeniden deneyin.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person, çalıştırmanın sınırını $oldCap değerinden $newCap değerine çıkardı.';
  }

  @override
  String get workFeedPersonUnknown => 'Bir kişi';

  @override
  String workFeedApplyIncomplete(String skill) {
    return '$skill becerisindeki kabul edilmiş bir değişiklik, beceri bu arada değiştiği için tamamlanamadı. Öneri geri alındı.';
  }

  @override
  String get workFeedOpenImprovement => 'İyileştirmeyi aç';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kullanım sınırında tutulan $count ileti',
      one: 'Kullanım sınırında tutulan 1 ileti',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Bunlar, çalışmanın adına hareket ettiği kişi çalışmayı sürdürdüğünde gönderilir. Sıfırlanmadan sonraki 7 gün içinde sürdürülmezse, bu kişi için tutulmaya devam eder.';

  @override
  String get wakeKindRuleFolded =>
      'Aynı izlemenin daha sonraki bir olayı onun yerini aldı.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Kurduğu işi bekliyor · $time saatinde tekrar bakar';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'En fazla $max girin.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Sınır artık $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Zamanlandı';

  @override
  String get scheduleWakeReasonWatch => 'İzleme';

  @override
  String get scheduleWakeReasonLimitReset =>
      'Kullanım sınırı sıfırlandıktan sonra';

  @override
  String get scheduleWakeStatePending => 'Bekliyor';

  @override
  String get scheduleWakeStateHeld => 'Tutuldu';

  @override
  String get scheduleWakeStateClaimed => 'Başlıyor';

  @override
  String get scheduleWakeStateDelivered => 'Teslim edildi';

  @override
  String get scheduleWakeStateSkipped => 'Atlandı';

  @override
  String get scheduleWakeStateExpired => 'Süresi doldu';

  @override
  String get scheduleWakeStateCancelled => 'İptal edildi';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'çıkış $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olay',
      one: '1 olay',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Henüz uyandırma yok.';

  @override
  String get scheduleWakesOlder => 'Daha eskileri göster';

  @override
  String get improvementCandidateStaged =>
      'Önerilen beceri ayrı bir revizyon olarak saklanır. Değerlendirmek canlı beceriyi değiştirmez; beceri yalnızca öneri kabul edildiğinde değişir.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Beklediği iş geldiğinde devam eder; hiçbir şey gelmezse $time saatinde tekrar bakar.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Kullanım sınırı duraklatmasının tuttuğu iletiler beklerken elle gönderilemez.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Kullanım sınırı duraklatmasının tuttuğu iletiler beklerken elle gönderilemez. Sınır $time saatinde sıfırlanır.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Limit $time itibarıyla sıfırlanır. Bunlar, çalışmanın adına hareket ettiği kişi çalışmayı sürdürdüğünde gönderilir.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Gönderen: $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Başka birinden';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Tutulan bir iletiyi yalnızca onu yazan kişi gönderebilir.';

  @override
  String get steeringRefusalNotYours =>
      'Bu tutulan iletiler başkasına ait. Yalnızca onları yazan kişi gönderebilir.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: '$pairedRuns eşleştirilmiş çalıştırmada',
      one: '1 eşleştirilmiş çalıştırmada',
    );
    return '$_temp0, değişiklik $candidateSolved çalıştırmayı, mevcut beceri $baselineSolved çalıştırmayı çözdü.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count görev değişiklikle daha kötü sonuçlandı.',
      one: '1 görev değişiklikle daha kötü sonuçlandı.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count görev değişiklikle daha pahalıya geldi.',
      one: '1 görev değişiklikle daha pahalıya geldi.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çalıştırma harness hatasına çarptı.',
      one: '1 çalıştırma harness hatasına çarptı.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'Değerlendirme tam olarak çalışmadı.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Sona erer: $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person, bu sohbetin ajanının zamanlamasını duraklattı.',
      'other': '$person, $agent için zamanlamayı duraklattı.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Bu hedefin tamamlanmasını yalnızca pipeline çalıştırmasını başlatan kişi onaylayabilir.';

  @override
  String get goalCardObjective => 'Amaç';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$cap sınırından $spent, zincirindeki her zamanlama dahil';
  }

  @override
  String get ccLoading => 'Yükleniyor';

  @override
  String get ccProgress => 'İlerleme';

  @override
  String get ccBreadcrumb => 'Gezinti yolu';

  @override
  String get ccDialog => 'İletişim kutusu';

  @override
  String get ccResize => 'Yeniden boyutlandır';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (doğrulanmadı)';
  }

  @override
  String prRowSelect(String title) {
    return '$title seç';
  }

  @override
  String get prTableSelectAll => 'Tüm pull request\'leri seç';

  @override
  String get generalSectionWakes => 'Uyandırmalar';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uyandırma',
      one: '1 uyandırma',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bekletilen',
      one: '1 bekletilen',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return '$origin tarafından uyandırıldı';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulgu',
      one: '1 bulgu',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hata',
      one: '1 hata',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count açık';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$actor tarafından $status';
  }

  @override
  String get documents => 'Belgeler';

  @override
  String get documentsRecent => 'Son';

  @override
  String get documentsMine => 'Belgelerim';

  @override
  String get documentsSharedWithMe => 'Benimle paylaşılanlar';

  @override
  String get documentsRecentlyDeleted => 'Son silinenler';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Yeni belge';

  @override
  String get documentsNewCanvas => 'Yeni tuval';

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
  String get documentsPinned => 'Sabitlenenler';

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
  String get documentShare => 'Paylaş';

  @override
  String get documentShareMenu => 'Paylaş…';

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
  String get documentDelete => 'Sil';

  @override
  String get documentRestore => 'Geri yükle';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Düzenle';

  @override
  String get documentEditorSplit => 'Bölünmüş';

  @override
  String get documentEditorPreview => 'Önizleme';

  @override
  String get documentSaving => 'Kaydediliyor…';

  @override
  String get documentSaved => 'Kaydedildi';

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
  String get documentCanvasToolSelect => 'Seç';

  @override
  String get documentCanvasToolHand => 'El';

  @override
  String get documentCanvasToolDraw => 'Çiz';

  @override
  String get documentCanvasToolEraser => 'Silgi';

  @override
  String get documentCanvasToolArrow => 'Ok';

  @override
  String get documentCanvasToolText => 'Metin';

  @override
  String get documentCanvasToolRectangle => 'Dikdörtgen';

  @override
  String get documentCanvasToolEllipse => 'Elips';

  @override
  String get documentCanvasToolDiamond => 'Eşkenar dörtgen';

  @override
  String get documentCanvasToolLine => 'Çizgi';

  @override
  String get documentCanvasToolLaser => 'Lazer işaretçi';

  @override
  String get documentCanvasToolFill => 'Dolgu';

  @override
  String get documentCanvasToolEmbed => 'Yerleştirme';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name çok büyük. Tuval en fazla $megabytes MB boyutundaki dosyaları kabul eder.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya yükleniyor',
      one: '$count dosya yükleniyor',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya yüklendi',
      one: '$count dosya yüklendi',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent / $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Bekliyor';

  @override
  String get documentCanvasUploadPaused => 'Duraklatıldı';

  @override
  String get documentCanvasUploadPause => 'Yüklemeyi duraklat';

  @override
  String get documentCanvasUploadResume => 'Yüklemeye devam et';

  @override
  String get documentCanvasUploadCancel => 'Yüklemeyi iptal et';

  @override
  String get documentCanvasToolLock => 'Çizimden sonra aracı etkin tut';

  @override
  String get documentCanvasMoreTools => 'Diğer araçlar';

  @override
  String get documentCanvasMoreActions => 'Diğer eylemler';

  @override
  String get documentCanvasStyle => 'Stil';

  @override
  String get documentCanvasOrder => 'Sıra';

  @override
  String get documentCanvasBringToFront => 'Öne getir';

  @override
  String get documentCanvasBringForward => 'Bir katman öne getir';

  @override
  String get documentCanvasSendBackward => 'Bir katman geri gönder';

  @override
  String get documentCanvasSendToBack => 'Arkaya gönder';

  @override
  String get documentCanvasAlign => 'Hizala';

  @override
  String get documentCanvasAlignLeft => 'Sola hizala';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Yatay ortala';

  @override
  String get documentCanvasAlignRight => 'Sağa hizala';

  @override
  String get documentCanvasAlignTop => 'Üste hizala';

  @override
  String get documentCanvasAlignCenterVertical => 'Dikey ortala';

  @override
  String get documentCanvasAlignBottom => 'Alta hizala';

  @override
  String get documentCanvasDistributeHorizontal => 'Yatay dağıt';

  @override
  String get documentCanvasDistributeVertical => 'Dikey dağıt';

  @override
  String get documentCanvasGroup => 'Grupla';

  @override
  String get documentCanvasUngroup => 'Grubu çöz';

  @override
  String get documentCanvasLink => 'Bağlantı';

  @override
  String get documentCanvasLock => 'Kilitle';

  @override
  String get documentCanvasUnlock => 'Kilidi aç';

  @override
  String get documentCanvasStrokeColor => 'Çizgi rengi';

  @override
  String get documentCanvasBackgroundColor => 'Arka plan rengi';

  @override
  String get documentCanvasColorTransparent => 'Saydam';

  @override
  String get documentCanvasOpacity => 'Opaklık';

  @override
  String get documentCanvasSolid => 'Düz';

  @override
  String get documentCanvasStrokeWidth => 'Çizgi kalınlığı';

  @override
  String get documentCanvasWidthThin => 'İnce';

  @override
  String get documentCanvasWidthMedium => 'Orta';

  @override
  String get documentCanvasWidthBold => 'Kalın';

  @override
  String get documentCanvasWidthExtraBold => 'Çok kalın';

  @override
  String get documentCanvasStrokeStyle => 'Çizgi stili';

  @override
  String get documentCanvasStrokeDashed => 'Kesikli';

  @override
  String get documentCanvasStrokeDotted => 'Noktalı';

  @override
  String get documentCanvasEdges => 'Köşeler';

  @override
  String get documentCanvasSharp => 'Keskin';

  @override
  String get documentCanvasRound => 'Yuvarlak';

  @override
  String get documentCanvasArrowType => 'Ok türü';

  @override
  String get documentCanvasArrowSharpElbow => 'Keskin dirsek';

  @override
  String get documentCanvasArrowheadStart => 'Başlangıç ucu';

  @override
  String get documentCanvasArrowheadEnd => 'Bitiş ucu';

  @override
  String get documentCanvasArrowheadNone => 'Yok';

  @override
  String get documentCanvasArrowheadBar => 'Çubuk';

  @override
  String get documentCanvasArrowheadDot => 'Nokta';

  @override
  String get documentCanvasArrowheadTriangle => 'Üçgen';

  @override
  String get documentCanvasFont => 'Yazı tipi';

  @override
  String get documentCanvasFontNormal => 'Normal';

  @override
  String get documentCanvasFontCode => 'Kod';

  @override
  String get documentCanvasFontSize => 'Yazı boyutu';

  @override
  String get documentCanvasSizeSmall => 'Küçük';

  @override
  String get documentCanvasSizeMedium => 'Orta';

  @override
  String get documentCanvasSizeLarge => 'Büyük';

  @override
  String get documentCanvasSizeExtraLarge => 'Çok büyük';

  @override
  String get documentCanvasTextAlign => 'Metin hizalama';

  @override
  String get documentCanvasTextAlignCenter => 'Ortaya hizala';

  @override
  String get documentCanvasTextAlignMiddle => 'Dikey ortaya hizala';

  @override
  String get documentCanvasLinkEdit => 'Bağlantıyı düzenle';

  @override
  String get documentCanvasFindHint => 'Tuvalde bul';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current / $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Sonuç yok';

  @override
  String get documentCanvasFindPrevious => 'Önceki eşleşme';

  @override
  String get documentCanvasFindNext => 'Sonraki eşleşme';

  @override
  String get documentCanvasMinimap => 'Minimap';

  @override
  String get documentCanvasMinimapShow => 'Minimap\'i göster';

  @override
  String get documentCanvasMinimapHide => 'Minimap\'i gizle';

  @override
  String get documentCanvasExitZenMode => 'Zen modundan çık';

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
  String get documentRoleOwner => 'Sahip';

  @override
  String get documentRoleEditor => 'Düzenleyici';

  @override
  String get documentRoleViewer => 'Görüntüleyici';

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
      'Siz düzenlerken bu belge başka bir yerde değişti. Hangi sürümün saklanacağını seçin.';

  @override
  String get documentConflictKeepMine => 'Sürümümü koru';

  @override
  String get documentConflictLoadLatest => 'En son sürümü yükle';

  @override
  String get documentSaveFailed => 'Kaydedilmedi';

  @override
  String documentBlockHeading(int level) {
    return 'Başlık $level';
  }

  @override
  String get documentBlockCallout => 'Vurgu kutusu';

  @override
  String get documentImagesFileType => 'Görseller';

  @override
  String get documentIconFileText => 'Belge';

  @override
  String get documentIconWorkflow => 'Akış';

  @override
  String get documentIconRocket => 'Yayın';

  @override
  String get documentIconLayers => 'Mimari';

  @override
  String get documentIconCode => 'Kod';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Hesaplama';

  @override
  String get documentIconNetwork => 'Ağ';

  @override
  String get documentIconBug => 'Hata';

  @override
  String get documentIconShield => 'Güvenlik';

  @override
  String get documentIconKeyRound => 'Anahtarlar';

  @override
  String get documentIconCompass => 'Yol haritası';

  @override
  String get documentIconBookMarked => 'El kitabı';

  @override
  String get documentIconNotebookText => 'Notlar';

  @override
  String get documentIconLightbulb => 'Fikir';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Ajan';

  @override
  String get documentIconTarget => 'Hedef';

  @override
  String get documentIconFlag => 'Kilometre taşı';

  @override
  String get documentIconFlame => 'Popüler';

  @override
  String get documentIconTrophy => 'Kazanım';

  @override
  String get documentIconUsers => 'Ekip';

  @override
  String get documentIconFolder => 'Koleksiyon';

  @override
  String get documentIconGlobe => 'Herkese açık';

  @override
  String get triggerEventReviewBecameStale => 'İnceleme güncelliğini yitirdi';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Yeni commitler etkin bir PR incelemesini geçersiz kıldı.';

  @override
  String get reviewSeverityCritical => 'Kritik';

  @override
  String get reviewSeverityMajor => 'Büyük';

  @override
  String get reviewSeverityMinor => 'Küçük';

  @override
  String get reviewSeverityTrivial => 'Önemsiz';

  @override
  String get reviewSeverityInfo => 'Bilgi';

  @override
  String get reviewVerdictShip => 'Onayla';

  @override
  String get reviewVerdictHold => 'Beklet';

  @override
  String get reviewVerdictBlock => 'Engelle';

  @override
  String get reviewSuggestedChange => 'Önerilen değişiklik';

  @override
  String get reviewFilters => 'Filtreler';

  @override
  String get reviewClearFilters => 'Temizle';

  @override
  String get reviewFindingReply => 'Yanıtla';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Bitmeden önce denenebilen özellikler. Her birinde, kapalıyken işlerinize ne olduğu yazar.';

  @override
  String get settingsLabsEmptyTitle => 'Şimdilik denenecek bir şey yok';

  @override
  String get settingsLabsEmptyDescription =>
      'Hâlâ test edilen bir özellik kendi anahtarıyla burada görünür. Bu sürümdeki her şey zaten herkes için açık.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Bakım';

  @override
  String get settingsMaintenanceDescription =>
      'Tanılama ve gizlilik, yedeklemeler ve bu sunucunun çalıştırdığı derleme.';

  @override
  String settingsChangedCount(int count) {
    return '$count değişti';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Cihaz varsayılanlarını geri yükle';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Cihaz varsayılanları geri yüklensin mi?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm =>
      'Varsayılanları geri yükle';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Buradaki her ayar zaten varsayılan değerinde.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandbox\'lama, mekanizma otomatik seçilerek yeniden açılır; ajanlar çalışırken bilgisayar uyanık kalır ve günlük kaydı kapanır. Çökme raporlama ve diff paylaşımı ayarladığınız şekilde kalır. Yalnızca bu cihaz değişir.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Sistem tepsisi simgesi yeniden gösterilir, pencereyi kapatmak uygulamayı çalışır durumda tutar ve oturum açılışında başlatma pencereyi açar. Uygulamanın oturum açıldığında açılması değişmez. Yalnızca bu cihaz değişir.';

  @override
  String get settingsDesktopAppOnly =>
      'Yalnızca masaüstü uygulamasında kullanılabilir.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Sesin nereden çalacağını seçmek için bu bilgisayara libmpv kurun ve uygulamayı yeniden başlatın.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Tarayıcı, bu sitenin sunduğu sürümü çalıştırır; bu yüzden güncellemeler site güncellendiğinde gelir.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'İçerik engelleme, masaüstü uygulamasının yerleşik okuyucusunda çalışır.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Yerleşik okuyucu burada kullanılamıyor. Makaleler tarayıcınızda açılır.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Filtre listelerini kullanmak için reklam ve izleyici engellemeyi açın.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Güvenilir siteleri seçmek için reklam ve izleyici engellemeyi açın.';

  @override
  String get notificationsOffSoundReason =>
      'Ses seçmek için bildirimleri açın.';

  @override
  String get notificationsOffScheduleReason =>
      'Bildirimlerin ne zaman geleceğini ayarlamak için bildirimleri açın.';

  @override
  String get notificationsOffEventsReason =>
      'Hangi olayların sizi bilgilendireceğini seçmek için bildirimleri açın.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$total depodan $muted tanesi sessize alındı';
  }

  @override
  String get notificationsQuietHoursWindow => 'Saatler';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Başlangıç ve bitiş, 24 saat biçiminde.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Üyeleri yalnızca çalışma alanı yöneticileri davet edebilir.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Sıralamayı ayarlamak için ikinci bir hesap ekleyin.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Bir mekanizma seçmek için sandbox\'lamayı açın.';

  @override
  String get settingsPreviewSampleHeading => 'İnceleme için hazır pull request';

  @override
  String get settingsPreviewSampleBody =>
      'İki ajan değişikliklerini bitirdi ve her kontrol geçti.';

  @override
  String get settingsPreviewSampleCaption => 'Bir incelemeciyi bekliyor';

  @override
  String get settingsSearchHint => 'Ayarlarda ara';

  @override
  String settingsSearchNoResults(String query) {
    return '“$query” ile eşleşen ayar yok.';
  }

  @override
  String get settingsSearchClear => 'Aramayı temizle';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Stage edilenleri commit et';

  @override
  String get scmMenuCommitAll => 'Tümünü commit et';

  @override
  String get scmMenuUndoLastCommit => 'Son commit\'i geri al';

  @override
  String get scmMenuAmend => 'Amend';

  @override
  String get scmMenuAmendStaged => 'Stage edilenlerle amend et';

  @override
  String get scmMenuAmendAll => 'Tümüyle amend et';

  @override
  String get scmMenuCopyPatch => 'Yama olarak kopyala';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Eşitle';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Dal';

  @override
  String get scmMenuMerge => 'Birleştir…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Oluştur…';

  @override
  String get scmMenuRename => 'Yeniden adlandır…';

  @override
  String get scmMenuDelete => 'Sil…';

  @override
  String get scmMenuDeleteRemote => 'Uzaktan sil…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (izlenmeyenler dahil)';

  @override
  String get scmMenuStashStaged => 'Stage edilenleri stash\'le';

  @override
  String get scmMenuStashApplyLatest => 'Son stash\'i uygula';

  @override
  String get scmMenuStashApply => 'Uygula…';

  @override
  String get scmMenuStashPopLatest => 'Son stash\'i pop et';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Drop…';

  @override
  String get scmMenuStashDropAll => 'Tümünü drop et…';

  @override
  String get scmPickMergeBranch => 'Birleştirilecek dalı seç';

  @override
  String get scmPickRebaseBranch => 'Rebase yapılacak dalı seç';

  @override
  String get scmRenameBranchTitle => 'Dalı yeniden adlandır';

  @override
  String get scmPickDeleteBranch => 'Silinecek dalı seç';

  @override
  String get scmPickDeleteRemoteBranch => 'Silinecek uzak dalı seç';

  @override
  String get scmCreateTagTitle => 'Etiket oluştur';

  @override
  String get scmTagName => 'Etiket adı';

  @override
  String get scmTagMessage => 'Mesaj (isteğe bağlı)';

  @override
  String get scmPickDeleteTag => 'Silinecek etiketi seç';

  @override
  String get scmPickDeleteRemoteTag => 'Uzaktan silinecek etiketi seç';

  @override
  String get scmPickStashApply => 'Uygulanacak stash\'i seç';

  @override
  String get scmPickStashPop => 'Pop edilecek stash\'i seç';

  @override
  String get scmPickStashDrop => 'Drop edilecek stash\'i seç';

  @override
  String get scmNoStashes => 'Stash yok';

  @override
  String get scmNothingToPick => 'Seçilecek bir şey yok';

  @override
  String get scmDeleteUnmergedTitle => 'Birleştirilmemiş dal silinsin mi?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ hiçbir başka dalda bulunmayan commit\'lere sahip. Silerseniz bu commit\'ler kaybolur.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Uzaktaki dal silinsin mi?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ herkes için uzaktan kaldırılır.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Uzaktaki etiket silinsin mi?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ herkes için uzaktan kaldırılır.';
  }

  @override
  String get scmDropStashTitle => 'Stash drop edilsin mi?';

  @override
  String get scmDropStashBody => 'Bu stash\'teki değişiklikler kaybolur.';

  @override
  String get scmDropAllStashesTitle => 'Tüm stash\'ler drop edilsin mi?';

  @override
  String get scmDropAllStashesBody =>
      'Bu checkout\'taki her stash\'teki değişiklikler kaybolur.';

  @override
  String get scmDrop => 'Drop';

  @override
  String get scmPulled => 'Pull yapıldı';

  @override
  String get scmUpToDate => 'Zaten güncel';

  @override
  String get scmPullFailed => 'Pull başarısız';

  @override
  String get scmFetched => 'Fetch yapıldı';

  @override
  String get scmCommitUndone => 'Son commit geri alındı';

  @override
  String scmMerged(String ref) {
    return '⁨$ref⁩ birleştirildi';
  }

  @override
  String scmRebased(String ref) {
    return '⁨$ref⁩ üzerine rebase yapıldı';
  }

  @override
  String scmBranchRenamed(String branch) {
    return '⁨$branch⁩ olarak yeniden adlandırıldı';
  }

  @override
  String scmBranchDeleted(String branch) {
    return '⁨$branch⁩ silindi';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return '⁨$branch⁩ uzaktan silindi';
  }

  @override
  String scmTagCreated(String tag) {
    return '⁨$tag⁩ etiketi oluşturuldu';
  }

  @override
  String scmTagDeleted(String tag) {
    return '⁨$tag⁩ etiketi silindi';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return '⁨$tag⁩ etiketi uzaktan silindi';
  }

  @override
  String get scmStashed => 'Stash\'lendi';

  @override
  String get scmStashApplied => 'Stash uygulandı';

  @override
  String get scmStashDropped => 'Stash drop edildi';

  @override
  String get scmStashesDropped => 'Tüm stash\'ler drop edildi';

  @override
  String get scmStashConflict =>
      'Çakışmalarla uygulandı. Dosyalarda çözün. Stash korundu.';

  @override
  String get scmCommitMessageNeeded => 'Önce bir commit mesajı girin';

  @override
  String get scmNoPatch => 'Kopyalanacak değişiklik yok';

  @override
  String get scmActionFailed => 'Git bunu yapamadı';

  @override
  String get scmRefusalNoWorktree => 'Bu alanın depo checkout\'u yok';

  @override
  String get scmRefusalDetached => 'Önce bir dal checkout edin';

  @override
  String get scmRefusalInvalidName => 'Bu ad geçerli değil';

  @override
  String get scmRefusalUnknownRef => 'Artık mevcut değil';

  @override
  String get scmRefusalExists => 'Bu ad zaten kullanılıyor';

  @override
  String get scmRefusalDirty => 'Önce commit edin veya değişiklikleri atın';

  @override
  String get scmRefusalConflict =>
      'Çakışma olurdu, bu yüzden hiçbir şey değiştirilmedi';

  @override
  String get scmRefusalNothingToUndo => 'Geri dönülecek önceki bir commit yok';

  @override
  String get scmRefusalCurrentBranch => 'Önce başka bir dala geçin';

  @override
  String get scmRefusalNotMerged => 'Dalda birleştirilmemiş commit\'ler var';

  @override
  String get scmRefusalDefaultBranch => 'Varsayılan dal buradan silinemez';

  @override
  String get scmRefusalStackLayer => 'Bu dal bir yığının parçası';

  @override
  String get scmRefusalNothingToStash => 'Stash\'lenecek değişiklik yok';

  @override
  String get scmRefusalSharedStash =>
      'Bu checkout\'ta stash\'ler kullanılamıyor';

  @override
  String get scmRefusalTooLarge => 'Değişiklikler kopyalamak için çok büyük';
}
