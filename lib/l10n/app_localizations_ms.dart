// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Tidak dapat menghantarnya sekarang: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Jawapan anda tidak dihantar. Mungkin ia sudah dijawab, atau ejen telah berhenti menunggu.';

  @override
  String get succeeded => 'Berjaya';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Cuba semula #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Memulakan · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Mengikuti aktiviti langsung';

  @override
  String get agentActivityJumpToLatest => 'Lompat ke terkini';

  @override
  String get agentActivityLoadFailed =>
      'Tidak dapat memuatkan aktiviti larian ini';

  @override
  String get agentActivityNotRecorded =>
      'Tiada aktiviti direkodkan untuk larian ini';

  @override
  String get agentActivityNotRecordedHint =>
      'Larian yang selesai sebelum penangkapan aktiviti didayakan tiada garis masa.';

  @override
  String get agentActivityRunUnavailable => 'Larian ini tidak lagi tersedia';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Subejen bagi $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Penangkapan aktiviti tidak tersedia pada pelayan yang disambungkan';

  @override
  String get agentActivityUnsupportedHint =>
      'Mulakan semula apl supaya ia mengambil binaan pelayan terkini.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Kemas kini pelayan yang disambungkan dan mulakan semula proses cc_server-nya.';

  @override
  String get agentActivityWaiting => 'Menunggu aktiviti…';

  @override
  String get created => 'Dicipta';

  @override
  String dictationStart(String shortcut) {
    return 'Mula dikte ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Henti dikte ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Tekan untuk bercakap ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Lepaskan untuk henti';

  @override
  String get dictationFinalizing => 'Memuktamadkan…';

  @override
  String get dictationListening => 'Mendengar…';

  @override
  String get dictationUnavailable =>
      'Dikte memerlukan model suara pada hos pelayan. Sediakannya dalam tetapan suara.';

  @override
  String get dictationFailedToStart => 'Tidak dapat memulakan dikte';

  @override
  String get dictationHoldToTalkTitle => 'Tekan untuk bercakap';

  @override
  String get dictationHoldToTalkDescription =>
      'Tekan butang mikrofon atau pintasan untuk berdikte dan lepaskan untuk berhenti. Apabila dimatikan, tekan sekali untuk mula dan sekali lagi untuk berhenti.';

  @override
  String get focusConversation => 'Fokus perbualan';

  @override
  String get ideAgentActivity => 'Aktiviti ejen';

  @override
  String get keybindingPushToTalk => 'Tekan untuk bercakap';

  @override
  String get agentPermissions => 'Kebenaran ejen';

  @override
  String get agentPermissionsSettingsDescription =>
      'Tentukan apa yang ejen boleh lakukan sendiri, apa yang mesti ditanya dahulu, atau apa yang tidak boleh sekali-kali dilakukan — mengikut ruang kerja atau ruang.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Tetapkan keputusan untuk setiap jenis kesan. Peraturan berlapis: ruang mengatasi ruang kerja, ruang kerja mengatasi praset modus. Peraturan paling khusus menang.';

  @override
  String get guardrailLoading => 'Memuatkan peraturan…';

  @override
  String get guardrailRulesLoadFailed =>
      'Tidak dapat memuatkan peraturan kebenaran.';

  @override
  String get guardrailScopeWorkspace => 'Ruang kerja';

  @override
  String get guardrailScopeSpace => 'Ruang';

  @override
  String get guardrailSelectSpace => 'Pilih ruang';

  @override
  String get guardrailNoSpaces => 'Belum ada ruang dalam ruang kerja ini.';

  @override
  String get guardrailClassFileDelete => 'Padam fail';

  @override
  String get guardrailClassFileWriteOutsideWorktree => 'Tulis di luar worktree';

  @override
  String get guardrailClassGitCommit => 'Cipta commit';

  @override
  String get guardrailClassGitPush => 'Push ke remote';

  @override
  String get guardrailClassPrCreate => 'Buka pull request';

  @override
  String get guardrailClassPrPublish =>
      'Kemas kini atau gabungkan pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'Tulis ke penjejak luaran';

  @override
  String get guardrailClassNetworkEgress => 'Akses rangkaian';

  @override
  String get guardrailClassSecretAccess => 'Baca rahsia';

  @override
  String get guardrailClassPackageInstall => 'Pasang pakej';

  @override
  String get guardrailClassProcessSpawn => 'Jalankan proses';

  @override
  String get guardrailClassWorkspaceMutation => 'Ubah struktur ruang kerja';

  @override
  String get guardrailClassEnclosureControl =>
      'Kawal persekitaran terasing (stesen)';

  @override
  String get navRigs => 'Stesen';

  @override
  String get rigsUnsupportedServer =>
      'Pelayan ini tidak boleh mengehos sebarang permukaan rig. Semak keperluan hos untuk mesin yang ingin anda gunakan.';

  @override
  String get rigSurfaceComputer => 'Komputer';

  @override
  String get rigSurfaceBrowser => 'Penyemak imbas';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'Simulator iOS';

  @override
  String get rigSurfaceAppWindow => 'Tetingkap apl';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return '$engine pakai buang, terasing daripada mesin anda. Buka enjin lain untuk membandingkan halaman yang sama bersebelahan.';
  }

  @override
  String get rigPhaseReady => 'Sedia';

  @override
  String get rigPhaseStarting => 'Memulakan';

  @override
  String get rigPhaseParked => 'Diparkir';

  @override
  String get rigPhaseClosing => 'Menutup';

  @override
  String get rigPhaseClosed => 'Ditutup';

  @override
  String get rigPhaseFailed => 'Gagal';

  @override
  String get rigPhaseUnknown => 'Tidak diketahui';

  @override
  String get rigNotAccelerated => 'Diedulasikan';

  @override
  String get rigAudioListen => 'Dengar mesin';

  @override
  String get rigAudioMute => 'Senyapkan mesin';

  @override
  String get rigYouHaveControl => 'Anda mempunyai kawalan';

  @override
  String get rigBackendAvailable => 'Tersedia';

  @override
  String get rigBackendUnavailable => 'Tidak tersedia';

  @override
  String get rigEgressNotEnforced =>
      'Rangkaian tidak dikurung pada bahagian belakang ini — ia mengurus sambungan sendiri.';

  @override
  String get rigStartMachine => 'Mulakan mesin';

  @override
  String get rigStartHint =>
      'Memulakan VM pakai buang yang anda dan ejen kongsikan untuk perbualan ini. Ia dimusnahkan apabila ditutup, dan tiada apa-apa di dalamnya menyentuh komputer anda.';

  @override
  String get rigStartAndroidHint =>
      'Menyambung kepada emulator Android yang sudah berjalan pada pelayan. Akses rangkaian tidak diasingkan.';

  @override
  String get rigStartIosHint =>
      'Mencipta Simulator iOS sementara pada pelayan macOS. Simulator dipadamkan apabila rig ditutup; akses rangkaian tidak diasingkan.';

  @override
  String get rigTechnicalDetails => 'Butiran teknikal';

  @override
  String get rigStopMachine => 'Hentikan mesin';

  @override
  String get rigHomeButton => 'Laman utama';

  @override
  String get rigRotateClockwise => 'Putar ikut jam';

  @override
  String get rigRotateCounterclockwise => 'Putar lawan jam';

  @override
  String get rigTakeScreenshot => 'Ambil tangkapan skrin';

  @override
  String get rigScreenshotSaved => 'Tangkapan skrin disimpan';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Tidak dapat menyimpan tangkapan skrin: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Pelayan ini tidak dapat mengehos jenis mesin ini.';

  @override
  String get rigTabNeedsConversation =>
      'Buka perbualan dahulu — mesin milik satu perbualan, supaya anda dan ejen melihat skrin yang sama.';

  @override
  String get ideMenuSectionTools => 'Alat';

  @override
  String get ideMenuSectionMachines => 'Mesin';

  @override
  String get ideMenuSectionReopen => 'Buka semula';

  @override
  String get ideMenuSearchHint => 'Cari';

  @override
  String get ideMenuNoMatches => 'Tiada padanan';

  @override
  String get rigMenuComputer => 'Komputer';

  @override
  String get rigMenuBrowser => 'Penyemak imbas';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'Simulator iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Tutup $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'Mesin terus berjalan di latar belakang — buka semula pada bila-bila masa dari bar sisi. Matikan sebaliknya untuk membebaskan memorinya sekarang.';

  @override
  String get ideCloseKeepBodyShell =>
      'Perintah terus berjalan di latar belakang — buka semula shell pada bila-bila masa dari bar sisi. Tamatkan sebaliknya untuk menghentikan apa yang sedang dilakukannya sekarang.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Ejen terus bekerja di latar belakang — buka semula perbualan pada bila-bila masa dari bar sisi. Hentikan sebaliknya untuk menamatkan larian sekarang.';

  @override
  String get ideCloseKeepRunning => 'Teruskan berjalan';

  @override
  String get ideCloseShutDownMachine => 'Matikan';

  @override
  String get ideCloseEndShell => 'Tamatkan shell';

  @override
  String get ideCloseStopAgent => 'Henti ejen';

  @override
  String get rigsSettingsSubtitle =>
      'Apa yang pelayan ini boleh but, imej asas yang diperlukannya, dan mesin yang sedang berjalan';

  @override
  String get rigsCapabilitiesTitle => 'Pelayan ini';

  @override
  String get rigInstallIosAutomation => 'Pasang jambatan automasi iOS';

  @override
  String get rigInstallingIosAutomation => 'Memasang jambatan automasi iOS…';

  @override
  String get rigIosAutomationInstalled =>
      'Jambatan automasi iOS telah dipasang';

  @override
  String get rigsImagesTitle => 'Imej asas';

  @override
  String get rigsImagesHint =>
      'Setiap stesen but salah satu imej baca sahaja ini. Setiap sesi menulis ke tindanan pakai buang, jadi satu stesen tidak pernah mengubah apa yang stesen seterusnya bermula daripadanya.';

  @override
  String get rigsRunningTitle => 'Sedang berjalan';

  @override
  String get rigsNoneRunning => 'Tiada mesin sedang berjalan.';

  @override
  String get rigsCustomImagesTitle => 'Imej tersuai (ruang kerja ini)';

  @override
  String get rigsCustomImagesHint =>
      'Arahkan Terminal (VM) atau Penyemak imbas (VM) ke imej anda sendiri — kembangkan lalai dengan alat yang projek anda perlukan, atau gunakan mana-mana yang serasi dari daftar. Mesin baharu menggunakannya; yang sedang berjalan mengekalkan miliknya. Lihat panduan stesen untuk apa yang imej mesti sediakan.';

  @override
  String get rigsCustomTerminalImageLabel => 'Imej Terminal (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'Imej Penyemak imbas (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'cth. ghcr.io/acme/dev-shell:1.2 — biarkan kosong untuk lalai';

  @override
  String get rigsCustomImageInvalid =>
      'Masukkan rujukan daftar seperti repo/name:tag. Laluan setempat dan arkib tidak dibenarkan.';

  @override
  String get rigsCustomImageSaved =>
      'Disimpan. Mesin baharu but imej ini; yang sedang berjalan mengekalkan miliknya.';

  @override
  String get rigsEgressTitle => 'Keluar penyemak imbas (ruang kerja ini)';

  @override
  String get rigsEgressHint =>
      'Hos tambahan yang penyemak imbas terasing boleh capai — satu setiap baris: hos tepat (api.example.com) atau kad liar untuk subdomainnya (*.example.com). Tapak produk kekal dibenarkan sama ada cara. Mesin baharu mendapat senarai; yang sedang berjalan mengekalkan apa yang mereka but dengannya.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\" bukan entri hos yang sah.';
  }

  @override
  String get rigsEgressSaved =>
      'Disimpan. Mesin penyemak imbas baharu membenarkan hos ini; yang sedang berjalan mengekalkan miliknya.';

  @override
  String get rigImageInstalled => 'Dipasang';

  @override
  String get rigImageNotDownloaded => 'Belum dimuat turun';

  @override
  String get rigImageNotPublished => 'Belum diterbitkan';

  @override
  String get rigImageNotPublishedHint =>
      'Tiada imej telah diterbitkan untuk ini lagi, jadi tiada apa untuk dimuat turun. Import imej cakera yang serasi untuk dayakannya.';

  @override
  String get rigImageDownload => 'Muat turun';

  @override
  String get rigImageDownloading => 'Memuat turun…';

  @override
  String get rigImageImport => 'Import';

  @override
  String get rigImageImportMessage =>
      'Laluan ke imej cakera qcow2 pada sistem fail pelayan. Ia disalin ke stor imej, jadi fail itu boleh dipindah kemudian.';

  @override
  String get rigConnectingStream => 'Menyambung ke stesen';

  @override
  String get rigStreamNotAllowed => 'Anda tidak mempunyai akses ke stesen ini.';

  @override
  String get rigStreamNotRunning => 'Stesen ini tidak lagi berjalan.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Paparan langsung memerlukan ffmpeg pada hos ini. Pasang ffmpeg dan buka semula tab.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Paparan langsung memerlukan Rakaman Skrin. Benarkan untuk Control Center dalam Tetapan Sistem dan buka semula tab.';

  @override
  String get rigStreamEnded => 'Paparan langsung telah tamat.';

  @override
  String get rigStreamFailed => 'Paparan langsung tidak dapat dibuka.';

  @override
  String get rigStreamDisconnected => 'Tidak disambungkan ke pelayan.';

  @override
  String rigDropSendingOne(String name) {
    return 'Menyalin \"$name\" ke dalam mesin…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Menyalin $count fail ke dalam mesin…';
  }

  @override
  String get rigTerminalDropSending => 'Menyalin ke dalam mesin…';

  @override
  String get rigTerminalPasteImage => 'Imej yang ditampal disimpan dalam mesin';

  @override
  String get rigPortsTitle => 'Port yang dihantar';

  @override
  String get rigPortsTooltip => 'Port yang terbuka dalam mesin ini';

  @override
  String get rigPortsEmpty =>
      'Belum ada yang mendengar. Mulakan pelayan dalam terminal — pelayan dev pada port 3000 muncul di sini.';

  @override
  String get rigPortsAdd => 'Tambah port';

  @override
  String get rigPortsAddHint => 'Port tetamu untuk dihantar (cth. 3000)';

  @override
  String get rigPortsAutoForward => 'Hantar port secara automatik';

  @override
  String get rigPortsCopyUrl => 'Salin URL setempat';

  @override
  String rigPortsCopiedUrl(String url) {
    return '$url disalin';
  }

  @override
  String get rigPortsStopForward => 'Henti hantar';

  @override
  String get rigPortsExposeLan => 'Kongsi pada rangkaian setempat';

  @override
  String get rigPortsLanPrivate => 'Setempat sahaja';

  @override
  String get rigPortsLanShared => 'Pada rangkaian';

  @override
  String get rigPortsSetDomain => 'Tetapkan domain penyemak imbas (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domain untuk Penyemak imbas (VM), cth. myapp.test — boleh dicapai di sana, bukan pada hos';

  @override
  String get rigPortsProcessUnknown => 'proses tidak diketahui';

  @override
  String get rigPortsInactive => 'tidak mendengar';

  @override
  String get rigPortsTooltipHost => 'Port terbuka dalam terminal ini';

  @override
  String get rigPortsEmptyHost =>
      'Tiada yang mendengar dalam terminal ini lagi. Mulakan pelayan dan ia muncul di sini.';

  @override
  String get rigPortsAddHintHost => 'Port untuk dipetakan (cth. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Port setempat (pilihan)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port dalam pelayar (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'pelayar (VM) tidak dilampirkan';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port pada Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android tidak dilampirkan';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imej asas masih perlu dimuat turun',
      one: '1 imej asas masih perlu dimuat turun',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Benarkan';

  @override
  String get guardrailDecisionPrompt => 'Tanya dahulu';

  @override
  String get guardrailDecisionDeny => 'Tolak';

  @override
  String get guardrailSourceThisScope => 'Skop ini';

  @override
  String get guardrailSourceDefault => 'Lalai terbina';

  @override
  String get guardrailSourcePreset => 'Praset modus';

  @override
  String get guardrailSourceInherited => 'Diwarisi';

  @override
  String get guardrailClearToInherited => 'Kosongkan ke diwarisi';

  @override
  String get guardrailWhatIf => 'Bagaimana jika?';

  @override
  String get guardrailWhatIfDescription =>
      'Lihat bagaimana peraturan semasa akan menyelesaikan tindakan, menggunakan logik yang sama yang ejen jalankan.';

  @override
  String get guardrailProbeActionLabel => 'Tindakan';

  @override
  String get guardrailProbeCommandLabel => 'Perintah (pilihan)';

  @override
  String get guardrailProbeCommandHint => 'cth. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Ruang (pilihan)';

  @override
  String get guardrailProbeNone => 'Tiada';

  @override
  String get guardrailProbeModeLabel => 'Modus';

  @override
  String get guardrailProbeResult => 'Hasil';

  @override
  String get guardrailProbeSource => 'Sumber:';

  @override
  String get guardrailAdapterHarness => 'Harness terbina';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'kos';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount dilimpahkan';
  }

  @override
  String get obsStatDuration => 'tempoh';

  @override
  String get obsStatTokens => 'token';

  @override
  String get obsStatTools => 'alat';

  @override
  String get openAgentActivity => 'Buka aktiviti';

  @override
  String get navCalendar => 'Kalendar';

  @override
  String get serverConnection => 'Sambungan pelayan';

  @override
  String get serverModeLocal => 'Jalankan dalam apl ini';

  @override
  String get serverModeLocalDescription =>
      'Control Center menjalankan pelayan sendiri pada mesin ini dan memiliki data anda secara setempat.';

  @override
  String get serverRemoteUrl => 'URL pelayan';

  @override
  String get serverRemoteDeviceId => 'ID peranti';

  @override
  String get serverRemotePairingKey => 'Kunci pasangan';

  @override
  String get serverRemotePairingKeyHint =>
      'Tampal kunci pasangan dari pelayan jauh';

  @override
  String get serverSetupInviteCode => 'Kod jemputan';

  @override
  String get serverSetupInviteCodeHint =>
      'Tampal kod jemputan sekali guna (biarkan kosong untuk menggunakan kunci pasangan)';

  @override
  String get serverDiscoveryTooltip => 'Cari pelayan pada rangkaian anda';

  @override
  String get serverDiscoveryTitle => 'Pelayan pada rangkaian anda';

  @override
  String get serverDiscoverySearching => 'Mencari pelayan…';

  @override
  String get serverDiscoveryEmpty =>
      'Tiada pelayan dijumpai. Pastikan pelayan sedang berjalan dan peranti ini boleh mencapainya, kemudian cari lagi.';

  @override
  String get serverDiscoveryRefresh => 'Cari lagi';

  @override
  String get serverListActive => 'Aktif';

  @override
  String get serverListSwitch => 'Tukar';

  @override
  String get serverListAddTitle => 'Tambah pelayan';

  @override
  String get serverListRemoveActiveHint =>
      'Tukar ke pelayan lain sebelum membuang yang ini.';

  @override
  String get serverSwitchFailedTitle => 'Tidak dapat menukar pelayan';

  @override
  String get serverListInsecureBadge => 'Tidak selamat';

  @override
  String get connectionPathLocal => 'Setempat';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Sedang dimatikan';

  @override
  String get shutdownSubtitle => 'Menutup pelayan setempat';

  @override
  String get shutdownServiceApprovals => 'Kelulusan';

  @override
  String get shutdownServiceBackgroundJobs => 'Tugas latar belakang';

  @override
  String get shutdownServiceScheduler => 'Penjadual tugas';

  @override
  String get shutdownServiceCalendar => 'Segerak kalendar';

  @override
  String get shutdownServiceWeather => 'Cuaca';

  @override
  String get shutdownServiceSoundscape => 'Landskap bunyi';

  @override
  String get shutdownServiceMeetings => 'Mesyuarat';

  @override
  String get shutdownServiceVoiceModels => 'Model suara';

  @override
  String get shutdownServiceNetworking => 'Rangkaian';

  @override
  String get shutdownServicePresence => 'Kehadiran';

  @override
  String get shutdownServiceDataSync => 'Segerak data';

  @override
  String get shutdownServiceDeviceRelay => 'Geganti peranti';

  @override
  String get shutdownServiceMcpConnections => 'Sambungan MCP';

  @override
  String get shutdownServiceCodeEditors => 'Editor kod';

  @override
  String get serverSharingTitle => 'Kongsi pelayan ini';

  @override
  String get serverSharingDescription =>
      'Jadikan pelayan ini boleh dicapai dari peranti anda yang lain. Tiada apa yang didedahkan secara awam melainkan anda menghidupkan terowong di bawah. Jemputan pasangan menyemat alamat semasa pelayan secara automatik — ciptanya di bawah tetapan ruang kerja.';

  @override
  String get serverSharingUnavailable =>
      'Kawalan perkongsian tidak tersedia pada pelayan ini.';

  @override
  String get serverSharingMdnsLabel => 'Penemuan LAN';

  @override
  String get serverSharingMdnsOn =>
      'Mengiklankan pelayan ini pada rangkaian setempat anda (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Tidak mengiklankan pada rangkaian setempat anda (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Terowong';

  @override
  String get serverSharingTunnelHelper =>
      'Menghidupkan terowong menjadikan pelayan ini boleh dicapai dari internet. Pendedahan awam adalah pilihan dan dimatikan secara lalai.';

  @override
  String get serverSharingProviderOff => 'Mati';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'URL awam';

  @override
  String get serverSharingTunnelStarting => 'Memulakan terowong…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Ralat terowong: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Terowong sudah naik. Capainya pada nama hos DNS yang dikonfigurasikan.';

  @override
  String get serverSharingRelayLabel => 'Geganti';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Digeanti bulan ini: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Sesi geganti aktif: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Tidak dapat mengemas kini perkongsian';

  @override
  String get pairNewClient => 'Pasangkan klien baharu';

  @override
  String get pairClientNameHint =>
      'Labelkan klien ini (cth. Komputer riba kerja)';

  @override
  String get pairClientTypeWeb => 'Penyemak imbas web';

  @override
  String get pairClientTypeDesktop => 'Apl desktop';

  @override
  String get pairClientTypePhone => 'Telefon';

  @override
  String get pairAction => 'Pasangkan';

  @override
  String get revoke => 'Tarik balik';

  @override
  String get pairCredentialsIntro =>
      'Sambungkan klien baharu dengan butiran ini, atau buka pautan di dalamnya.';

  @override
  String get pairLinkLabel => 'Pautan';

  @override
  String get pairScanQr =>
      'Imbas kod QR ini dengan kamera telefon anda untuk memasangkannya.';

  @override
  String get pairServerUnreachableTitle => 'Tidak boleh dicapai';

  @override
  String get pairServerUnreachable =>
      'Peranti lain tidak dapat mencapai pelayan ini secara langsung, jadi klien baharu tidak dapat menyambung. Tetapkan URL awam pelayan untuk memasangkan lebih banyak klien.';

  @override
  String get serverSetupRunLocal => 'Jalankan dalam apl ini';

  @override
  String get serverSetupConnect => 'Sambung';

  @override
  String get serverSetupInvalidUrl =>
      'Masukkan URL pelayan ws:// atau wss:// yang sah.';

  @override
  String get serverSetupCouldNotConnect => 'Tidak dapat menyambung';

  @override
  String get serverSetupErrorUnreachable =>
      'Kami tidak dapat mencapai pelayan. Pastikan ia sedang berjalan dan peranti ini boleh mencapainya (rangkaian yang sama atau geganti).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Identiti pelayan tidak sepadan dengan yang disimpan pada peranti ini. Jika pelayan dipasang semula atau ditetapkan semula, buang pelayan yang disimpan dan pasangkan lagi.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Pelayan menolak peranti ini. Pastikan kunci pasangan dan ID peranti sepadan dengan apa yang pelayan keluarkan.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Kod jemputan itu tidak sah atau telah luput. Minta yang baharu.';

  @override
  String get serverSetupErrorGeneric =>
      'Sesuatu tidak kena semasa menyambung. Kembangkan butiran teknikal di bawah untuk maklumat lanjut.';

  @override
  String get serverSetupErrorDetails => 'Butiran teknikal';

  @override
  String get serverActivityTitle => 'Aktiviti pelayan';

  @override
  String get serverActivityStarting => 'Memulakan pelayan setempat…';

  @override
  String get serverActivityConnecting => 'Menyambung ke pelayan…';

  @override
  String get serverActivityStartFailed => 'Pelayan tidak dapat dimulakan';

  @override
  String get serverActivityDownloadFailed => 'Muat turun gagal';

  @override
  String get serverActivityStatusUnavailable =>
      'Tidak dapat membaca status model';

  @override
  String get serverActivityPreparingModel => 'Menyediakan model…';

  @override
  String get serverActivityPortInUse =>
      'Port pelayan sudah digunakan. Hentikan proses lain atau pilih port yang berbeza pada pelayan.';

  @override
  String get serverActivityStartFailedHint =>
      'Semak butiran teknikal, kemudian cuba lagi daripada persediaan pelayan.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagi',
      one: '1 lagi',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count acara',
      one: '1 acara',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Runtuhkan acara sepanjang hari';

  @override
  String get calendarExpandAllDay => 'Kembangkan acara sepanjang hari';

  @override
  String get calendarViewMonth => 'Bulan';

  @override
  String get calendarViewWeek => 'Minggu';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Sambung Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Segerakkan Google Calendar anda untuk melihat acara di sini dan mendapat amaran sebelum mesyuarat bermula.';

  @override
  String get calendarDisconnect => 'Putuskan';

  @override
  String get calendarReconnect => 'Sambung semula';

  @override
  String get calendarEmptyNoEvents => 'Tiada acara dalam julat ini';

  @override
  String get calendarJoinMeet => 'Sertai mesyuarat';

  @override
  String get calendarJoinAndRecord => 'Sertai dan rakam';

  @override
  String get calendarRecordFailed => 'Tidak dapat memulakan rakaman';

  @override
  String get calendarFromCalendar => 'Dari kalendar';

  @override
  String get calendarLinkedMeeting => 'Mesyuarat dipautkan';

  @override
  String get calendarToday => 'Hari ini';

  @override
  String get calendarAllDay => 'Sepanjang hari';

  @override
  String calendarWeekNumber(int number) {
    return 'Minggu $number';
  }

  @override
  String get calendarPreviousPeriod => 'Sebelumnya';

  @override
  String get calendarNextPeriod => 'Seterusnya';

  @override
  String calendarLastSynced(String time) {
    return 'Disegerakkan $time';
  }

  @override
  String get calendarNeverSynced => 'Belum disegerakkan';

  @override
  String get calendarSyncing => 'Menyegerakkan…';

  @override
  String get calendarViewDay => 'Hari';

  @override
  String get calendarShow => 'Tunjuk';

  @override
  String get calendarHide => 'Sembunyi';

  @override
  String get calendarRsvpGoing => 'Hadir?';

  @override
  String get calendarRsvpYes => 'Ya';

  @override
  String get calendarRsvpNo => 'Tidak';

  @override
  String get calendarRsvpMaybe => 'Mungkin';

  @override
  String get calendarRsvpFailed => 'Tidak dapat mengemas kini jawapan anda';

  @override
  String get calendarNewEvent => 'Acara baharu';

  @override
  String get calendarComposerTitleHint => 'Tambah tajuk';

  @override
  String get calendarComposerStarts => 'Mula';

  @override
  String get calendarComposerEnds => 'Tamat';

  @override
  String get calendarComposerDate => 'Tarikh';

  @override
  String get calendarComposerEndDate => 'Hari terakhir';

  @override
  String get calendarComposerGuestsHint => 'Tambah tetamu melalui e-mel';

  @override
  String get calendarComposerMeet => 'Tambah pautan Google Meet';

  @override
  String get calendarComposerLocationHint => 'Tambah lokasi';

  @override
  String get calendarComposerDescriptionHint => 'Tambah penerangan';

  @override
  String get calendarComposerCalendar => 'Kalendar';

  @override
  String get calendarComposerTitleRequired =>
      'Tambah tajuk untuk menyimpan acara';

  @override
  String get calendarComposerInvalidGuests =>
      'Salah satu e-mel tetamu tidak sah';

  @override
  String get calendarComposerEndBeforeStart =>
      'Acara mesti tamat selepas ia bermula';

  @override
  String get calendarComposerSaveFailed =>
      'Acara tidak dapat dicipta. Cuba lagi.';

  @override
  String get calendarComposerGuestsNotified =>
      'Tetamu akan menerima jemputan e-mel daripada Google.';

  @override
  String get calendarDeleteEvent => 'Padam acara';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Padam “$title”?';
  }

  @override
  String get calendarDeleteConfirmBody =>
      'Acara ini akan dialih keluar daripada Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Acara ini akan dialih keluar daripada Google Calendar dan setiap tetamu akan dimaklumkan bahawa ia dibatalkan.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Acara ini hanya dialih keluar daripada kalendar anda. Penganjur dan tetamu lain masih memilikinya.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Hanya kejadian ini dipadam; baki siri kekal.';

  @override
  String get calendarDeleteFailed => 'Acara tidak dapat dipadam. Cuba lagi.';

  @override
  String get calendarMoveFailed =>
      'Acara tidak dapat dialihkan. Acara kembali ke tempat asal.';

  @override
  String get activityCreatedCalendarEvent => 'Mencipta acara kalendar';

  @override
  String get activityMovedCalendarEvent => 'Mengalihkan acara kalendar';

  @override
  String get activityDeletedCalendarEvent => 'Memadam acara kalendar';

  @override
  String get calendarAddAccount => 'Tambah akaun kalendar';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Sambungkan akaun Google untuk menyegerakkan acara ke ruang kerja ini. Kalendar ini milik anda di sini.';

  @override
  String get calendarSyncNow => 'Segerak sekarang';

  @override
  String get calendarNoWorkspace =>
      'Pilih ruang kerja untuk melihat kalendarnya';

  @override
  String get notificationMeetingStartsSoon =>
      'Mesyuarat akan bermula tidak lama lagi';

  @override
  String get notifyMeetingStartsSoon =>
      'Apabila mesyuarat kalendar hampir bermula';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Kalendar terputus';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Sambung semula $email untuk menyambung segerak';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Sambung semula kalendar anda untuk menyambung segerak';

  @override
  String get notifyCalendarAuthExpired =>
      'Apabila akaun kalendar perlu disambung semula';

  @override
  String get notificationRigStatusChanged => 'Kemas kini persekitaran terasing';

  @override
  String get notifyRigStatusChanged =>
      'Apabila persekitaran terasing diambil alih, dituntut semula atau gagal';

  @override
  String get notificationRigTakenOver => 'Persekitaran terasing diambil alih';

  @override
  String get notificationRigTakenOverBody =>
      'Seseorang sedang memandu mesin; ejen boleh menonton tetapi tidak bertindak.';

  @override
  String get notificationRigReleased =>
      'Kawalan persekitaran terasing dilepaskan';

  @override
  String get notificationRigReleasedBody => 'Ejen mempunyai mesin kembali.';

  @override
  String get notificationRigReclaimed =>
      'Persekitaran terasing dituntut semula';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Ia terbiar, jadi mesin ditutup untuk membebaskan memori.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Ia mencapai had masanya dan ditutup.';

  @override
  String get notificationRigFailed => 'Persekitaran terasing gagal';

  @override
  String get notificationRigFailedBody =>
      'Hipervisor mati di bawahnya. Buka semula mesin untuk meneruskan.';

  @override
  String get calendarAlertLeadTime => 'Masa amaran awal';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Berapa lama sebelum mesyuarat untuk memberi amaran kepada anda';

  @override
  String calendarConnectedAs(String email) {
    return 'Disambungkan sebagai $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count hadirin';
  }

  @override
  String get calendarEventLabel => 'Acara';

  @override
  String get calendarRecurring => 'Acara berulang';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Penganjur';

  @override
  String get calendarYou => 'Anda';

  @override
  String get calendarShowFewer => 'Tunjuk lebih sedikit';

  @override
  String get calendarRsvpAwaiting => 'Menunggu';

  @override
  String calendarParticipantsCount(int count) {
    return '$count peserta';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Lihat semua $count peserta';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count ya';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count tidak';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count mungkin';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count menunggu';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count minit';
  }

  @override
  String get openInEditorPrompt => 'Buka dalam editor yang mana?';

  @override
  String openInIde(String editor) {
    return 'Buka dalam $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Tidak dapat membuka $editor: $error';
  }

  @override
  String get profileSearchHint => 'Cari pull request…';

  @override
  String get stopAgentRun => 'Henti larian';

  @override
  String get stopAgentRunConfirm =>
      'Hentikan larian ini? Kerja yang sedang berjalan akan hilang.';

  @override
  String get inProgress => 'Sedang berjalan';

  @override
  String get drafts => 'Draf';

  @override
  String get sortOldest => 'Tertua';

  @override
  String get sortLargest => 'Terbesar';

  @override
  String get prFilterTooltip => 'Tapis';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count penapis aktif',
      one: '1 penapis aktif',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Tambah penapis…';

  @override
  String get prFilterFieldHint => 'Tapis…';

  @override
  String get prFilterCategoryStatus => 'Status';

  @override
  String get prFilterCategoryAuthor => 'Pengarang';

  @override
  String get prFilterCategoryReviewer => 'Penyemak';

  @override
  String get prFilterCategoryContent => 'Kandungan';

  @override
  String get prFilterCategoryRepoOwner => 'Pemilik repositori';

  @override
  String get prFilterCategoryRepoName => 'Nama repositori';

  @override
  String get prFilterCategoryOpenedDate => 'Tarikh dibuka';

  @override
  String get prFilterCategoryUpdatedDate => 'Tarikh dikemas kini';

  @override
  String get prFilterQuickToReview => 'Cepat untuk disemak';

  @override
  String get prFilterClearAll => 'Kosongkan penapis';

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
      other: '$count pilihan tidak sepadan dengan mana-mana pull request',
      one: '1 pilihan tidak sepadan dengan mana-mana pull request',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Tajuk atau badan mengandungi…';

  @override
  String get prFilterNoOptions => 'Tiada pilihan yang sepadan';

  @override
  String get prFilterChipIs => 'ialah';

  @override
  String get prFilterChipIsAnyOf => 'ialah mana-mana';

  @override
  String get prFilterChipContains => 'mengandungi';

  @override
  String get prFilterChipSince => 'sejak';

  @override
  String get prFilterAddFilterButton => 'Tambah penapis';

  @override
  String prFilterClearCategory(String category) {
    return 'Kosongkan penapis $category';
  }

  @override
  String get prFilterCurrentUser => 'Pengguna semasa';

  @override
  String get prStatusDraft => 'Draf';

  @override
  String get prStatusOpen => 'Terbuka';

  @override
  String get prStatusInReview => 'Dalam semakan';

  @override
  String get prStatusChangesRequested => 'Perubahan diminta';

  @override
  String get prStatusApproved => 'Diluluskan';

  @override
  String get prStatusMerged => 'Dicantum';

  @override
  String get prStatusClosed => 'Ditutup';

  @override
  String get prDateWindowDay => '1 hari yang lalu';

  @override
  String get prDateWindowThreeDays => '3 hari yang lalu';

  @override
  String get prDateWindowWeek => '1 minggu yang lalu';

  @override
  String get prDateWindowMonth => '1 bulan yang lalu';

  @override
  String get prDateWindowThreeMonths => '3 bulan yang lalu';

  @override
  String get prDateWindowSixMonths => '6 bulan yang lalu';

  @override
  String get prDateWindowYear => '1 tahun yang lalu';

  @override
  String get prDisplayOptions => 'Pilihan paparan';

  @override
  String get prDisplayGrouping => 'Pengumpulan';

  @override
  String get prDisplayOrdering => 'Penyusunan';

  @override
  String get prDisplayShowDrafts => 'Tunjuk draf';

  @override
  String get prDisplayMergedWindow => 'Tetingkap dicantum';

  @override
  String get prDisplayMergedWindowDay => 'Hari lalu';

  @override
  String get prDisplayMergedWindowWeek => 'Minggu lalu';

  @override
  String get prDisplayMergedWindowMonth => 'Bulan lalu';

  @override
  String get prDisplayProperties => 'Sifat paparan';

  @override
  String get prGroupingRepository => 'Repositori';

  @override
  String get prGroupingAuthor => 'Pengarang';

  @override
  String get prGroupingStatus => 'Status';

  @override
  String get prGroupingNone => 'Tiada pengumpulan';

  @override
  String get prPropertyRepository => 'Repositori';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Cawangan';

  @override
  String get prPropertyUpdated => 'Dikemas kini';

  @override
  String get prPropertyAuthor => 'Pengarang';

  @override
  String get prPropertyChecks => 'Semakan';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Komen';

  @override
  String get keybindingOpenFilterMenu => 'Buka menu penapis';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dipilih',
      one: '1 dipilih',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Ringkasan';

  @override
  String get kbMove => 'alih';

  @override
  String get kbSearch => 'cari';

  @override
  String get kbViewed => 'dilihat';

  @override
  String get kbCollapse => 'runtuh';

  @override
  String get appearance => 'Penampilan';

  @override
  String get appearanceSettingsDescription => 'Tema, bahasa dan tipografi.';

  @override
  String get notificationsSettingsDescription =>
      'Pilih peristiwa ejen dan ruang kerja mana yang memberitahu anda.';

  @override
  String get advanced => 'Lanjutan';

  @override
  String get accounts => 'Akaun';

  @override
  String get mcpServers => 'Pelayan MCP';

  @override
  String get remoteControlAndDevices => 'Kawalan jauh & peranti';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Pasangkan telefon dan konfigurasikan pelayan kawalan jauh.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Model pertuturan dan diarisasi yang pelayan ini hoskan.';

  @override
  String get needsSetupLabel => 'Perlu persediaan';

  @override
  String get collapseSidebar => 'Runtuhkan bar sisi';

  @override
  String get expandSidebar => 'Kembangkan bar sisi';

  @override
  String get filterSpacesHint => 'Tapis ruang';

  @override
  String noSpacesMatch(String query) {
    return 'Tiada ruang sepadan dengan \"$query\"';
  }

  @override
  String get privacy => 'Privasi';

  @override
  String get sendDiffContentTitle => 'Hantar kandungan diff ke penyesuai AI';

  @override
  String get diffSharingOnSubtitle =>
      'Baris diff mentah disertakan dalam prompt ejen untuk semakan lebih mendalam.';

  @override
  String get diffSharingOffSubtitle =>
      'Ejen menggunakan metadata berstruktur sahaja (laluan fail, nombor baris, perihalan PR); tiada kod mentah meninggalkan apl.';

  @override
  String get errorReportingTitle => 'Kongsi laporan ranap';

  @override
  String get errorReportingOnSubtitle =>
      'Diagnostik ranap, ralat dan prestasi dihantar untuk membantu membetulkan pepijat.';

  @override
  String get errorReportingOffSubtitle =>
      'Diagnostik dimatikan. Tiada laporan ranap atau ralat dihantar.';

  @override
  String get onboardingDiagnosticsTitle => 'Bantu perbaiki Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Hantar diagnostik ranap, ralat dan prestasi supaya kami dapat membetulkan masalah lebih cepat. Anda boleh mengubah ini pada bila-bila masa dalam Tetapan → Privasi.';

  @override
  String get usageAnalyticsTitle => 'Kongsi analitik penggunaan';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Semua klien pelayan ini menghantar peristiwa penggunaan berpseudonim (skrin, tindakan, kiraan). Tidak sekali-kali nama, kandungan mesej, laluan fail atau alamat e-mel.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Analitik penggunaan dimatikan. Tiada klien pelayan ini menghantar peristiwa penggunaan.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Klien pelayan ini menghantar peristiwa penggunaan berpseudonim. Hanya pengendali pelayan boleh mengubahnya.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Analitik penggunaan dimatikan pada pelayan ini. Hanya pengendali pelayan boleh mengubahnya.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Hantar peristiwa penggunaan berpseudonim daripada semua klien pelayan ini supaya kami tahu ciri yang membantu. Tidak sekali-kali nama, kandungan mesej, laluan fail atau alamat e-mel. Anda boleh mengubah ini pada bila-bila masa dalam Tetapan → Privasi.';

  @override
  String get blocked => 'Disekat';

  @override
  String get idle => 'Terlengah';

  @override
  String get noRunsYet => 'Belum ada larian';

  @override
  String get copyPath => 'Salin laluan';

  @override
  String get copyRelativePath => 'Salin laluan relatif';

  @override
  String get nameRequired => 'Nama diperlukan';

  @override
  String get import => 'Import';

  @override
  String watchVideoOn(String provider) {
    return 'Tonton video di $provider';
  }

  @override
  String get branchTemplate => 'Templat nama cawangan';

  @override
  String get branchTemplateDescription =>
      'Corak untuk cawangan yang dicipta apabila tiket dimulakan dalam worktree terasing.';

  @override
  String branchTemplatePreview(String example) {
    return 'Contoh: $example';
  }

  @override
  String get deletePipelineRun => 'Padam larian pipeline';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Padam larian \"$pipeline\" ini? Ini tidak boleh dibuat asal.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Ralat memadam larian pipeline: $error';
  }

  @override
  String get deleteTicket => 'Padam tiket';

  @override
  String get ticketStartNeedsSpace => 'Tiada ruang untuk bekerja';

  @override
  String get ticketStartWithAi => 'Mula dengan AI';

  @override
  String get ticketOpenConversation => 'Buka perbualan';

  @override
  String get ticketStartNoModelTitle => 'Tiada model lalai';

  @override
  String get ticketStartNoModelBody =>
      'Memulakan tiket dengan AI menggunakan model lalai ruang kerja, dan tiada model ditetapkan. Pilih satu dalam Tetapan, kemudian mulakan semula.';

  @override
  String get ticketStartOpenModels => 'Buka tetapan model';

  @override
  String deleteTicketConfirm(String title) {
    return 'Padam \"$title\"? Ini tidak boleh dibuat asal.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Ralat memadam tiket: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Padam \"$name\"? Repositori terpaut pada cakera tidak disentuh.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Ralat memadam ruang kerja: $error';
  }

  @override
  String get indexCode => 'Indeks kod';

  @override
  String get indexNoGrammars => 'Tatabahasa kod tidak dipasang';

  @override
  String get indexFailed => 'Pengindeksan gagal';

  @override
  String indexedSymbolsCount(int count) {
    return '$count simbol diindeks';
  }

  @override
  String get nodeConfigReducer => 'Pengurang';

  @override
  String get nodeConfigReducerHelp =>
      'Cara mencantum apabila kunci output ini sudah mempunyai nilai';

  @override
  String get nodeConfigTimeoutMs => 'Tamat masa (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Percubaan semula';

  @override
  String get nodeConfigContinueOnFail => 'Teruskan jika langkah ini gagal';

  @override
  String get nodeConfigOutputSchema => 'Skema output (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema yang output langkah mesti penuhi';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Padam sandaran yang lebih lama daripada (hari)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Hanya sandaran ruang kerja ini dipadam. Masukkan bilangan hari positif.';

  @override
  String get diffLineDisplay => 'Baris panjang dalam diff';

  @override
  String get diffLineDisplayDescription =>
      'Balut baris panjang atau tatalnya secara mendatar';

  @override
  String get diffLineWrap => 'Balut';

  @override
  String get diffLineScroll => 'Tatal mendatar';

  @override
  String get actions => 'Tindakan';

  @override
  String get activate => 'Aktifkan';

  @override
  String get activity => 'Aktiviti';

  @override
  String get activitySearchHint => 'Cari aktiviti';

  @override
  String get activityNoMatches => 'Tiada aktiviti sepadan dengan penapis anda';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end daripada $total';
  }

  @override
  String get activityPreviousPage => 'Halaman sebelumnya';

  @override
  String get activityNextPage => 'Halaman seterusnya';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Negara $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'Logo ruang kerja disimpan';

  @override
  String activityVerbCreated(String target) {
    return 'Mencipta $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Mengemas kini $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Memadam $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Menambah $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Membuang $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Menjemput $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Mengubah $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Memulakan $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Menghentikan $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Menulis $target';
  }

  @override
  String get activityTargetAgent => 'ejen';

  @override
  String get activityTargetTicket => 'tiket';

  @override
  String get activityTargetWorkspace => 'ruang kerja';

  @override
  String get activityTargetRepository => 'repositori';

  @override
  String get activityTargetMember => 'ahli';

  @override
  String get activityTargetInvite => 'jemputan';

  @override
  String get activityTargetSpace => 'ruang';

  @override
  String get activityTargetMessage => 'mesej';

  @override
  String get activityTargetCache => 'cache';

  @override
  String get activityTargetFile => 'fail';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'penyedia';

  @override
  String get activityTargetModel => 'model';

  @override
  String get activityTargetSkill => 'kemahiran';

  @override
  String get activityTargetTodo => 'tugasan';

  @override
  String get activityTargetMeeting => 'mesyuarat';

  @override
  String get activityTargetProject => 'projek';

  @override
  String get activityTargetTeam => 'pasukan';

  @override
  String get activityTargetDevice => 'peranti';

  @override
  String get activityTargetPreference => 'keutamaan';

  @override
  String get activityTargetBudget => 'bajet';

  @override
  String activityVerbApproved(String target) {
    return 'Meluluskan $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Mengarkibkan $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Menugaskan $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Menyandarkan $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Membatalkan $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Mengosongkan $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Menutup $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Commit $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Memampatkan $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Menyelesaikan $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Menyambungkan $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Meneruskan $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Memutuskan $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Menghantar $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Mengosongkan $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Mendaftarkan $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Menganggar $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Mengimport $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Memasang $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Menghentikan $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Menandakan $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Mencantumkan $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Membuka $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Menjeda $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Mengundi $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Menyediakan $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Memproses $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Menerbitkan $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Memperhalusi $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Memuat semula $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Mendaftarkan $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Menamakan semula $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Menyusun semula $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Membalas $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Memulihkan $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Menyambung $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Mencuba semula $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Mengembalikan $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Menyemak $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Menjalankan $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Memilih $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Menghantar $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Menyediakan $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Mengemudi $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Menyerahkan $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Menyegerakkan $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Menogol $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Menyahpasang $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Menyahsediakan $target';
  }

  @override
  String get activityTargetActionPolicy => 'polisi tindakan';

  @override
  String get activityTargetGoalRun => 'larian matlamat';

  @override
  String get activityTargetRunLog => 'log larian';

  @override
  String get activityTargetWorkingMemory => 'memori kerja';

  @override
  String get activityTargetRoutingPolicy => 'polisi penghalaan';

  @override
  String get activityTargetAutonomy => 'autonomi';

  @override
  String get activityTargetCalendar => 'kalendar';

  @override
  String get activityTargetChecker => 'penyemak';

  @override
  String get activityTargetEditor => 'editor';

  @override
  String get activityTargetConfirmation => 'pengesahan';

  @override
  String get activityTargetTunnel => 'terowong';

  @override
  String get activityTargetConversation => 'perbualan';

  @override
  String get activityTargetCredentials => 'kelayakan';

  @override
  String get activityTargetDictation => 'dikte';

  @override
  String get activityTargetAgentRun => 'larian ejen';

  @override
  String get activityTargetEvalSuite => 'suite eval';

  @override
  String get activityTargetWorker => 'pekerja';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'pelayan MCP';

  @override
  String get activityTargetMemoryAccessGrant => 'geran akses memori';

  @override
  String get activityTargetMemoryDomain => 'domain memori';

  @override
  String get activityTargetMemoryFact => 'fakta memori';

  @override
  String get activityTargetMemoryPolicy => 'polisi memori';

  @override
  String get activityTargetFeed => 'suapan';

  @override
  String get activityTargetNote => 'nota';

  @override
  String get activityTargetPipelineRun => 'larian pipeline';

  @override
  String get activityTargetPipelineTrigger => 'pencetus pipeline';

  @override
  String get activityTargetPlan => 'rancangan';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'semakan';

  @override
  String get activityTargetProcess => 'proses';

  @override
  String get activityTargetProviderPolicy => 'polisi penyedia';

  @override
  String get activityTargetReaction => 'tindak balas';

  @override
  String get activityTargetReviewSpace => 'ruang semakan';

  @override
  String get activityTargetReviewStudio => 'studio semakan';

  @override
  String get activityTargetServerData => 'data pelayan';

  @override
  String get activityTargetSoundscape => 'landskap bunyi';

  @override
  String get activityTargetSession => 'sesi';

  @override
  String get activityTargetTerminal => 'terminal';

  @override
  String get activityTargetTicketLink => 'pautan tiket';

  @override
  String get activityTargetTicketSync => 'segerak tiket';

  @override
  String get activityTargetProfile => 'profil';

  @override
  String get activityTargetVoiceProfile => 'profil suara';

  @override
  String get activityTargetWeather => 'ramalan cuaca';

  @override
  String get activityTargetWorkProduct => 'hasil kerja';

  @override
  String get activityChangedMemberRole => 'Mengubah peranan ahli';

  @override
  String get activityChangedMemberRepoAccess =>
      'Mengubah akses repositori ahli';

  @override
  String get activityRefreshedWeather => 'Memuat semula ramalan cuaca';

  @override
  String get activitySetWeatherLocation => 'Menetapkan lokasi cuaca';

  @override
  String get activityClearedWeatherLocation => 'Mengosongkan lokasi cuaca';

  @override
  String get activityMarkedAllArticlesRead =>
      'Menandakan semua artikel sebagai dibaca';

  @override
  String get activityMarkedArticleRead => 'Menandakan artikel sebagai dibaca';

  @override
  String get activityUpdatedSavedArticle => 'Mengemas kini artikel tersimpan';

  @override
  String get activityTookOverSession => 'Mengambil alih sesi';

  @override
  String get activityHandedBackSession => 'Menyerahkan semula sesi';

  @override
  String get activityCommittedAndPushed => 'Commit dan push';

  @override
  String get activityBackedUpServer => 'Menyandarkan data pelayan';

  @override
  String get activityRespondedToInvitation => 'Membalas jemputan acara';

  @override
  String get activityDisconnectedCalendar => 'Memutuskan kalendar';

  @override
  String get activityMarkedFileViewed => 'Menandakan fail sebagai dilihat';

  @override
  String get activityRespondedToApproval => 'Membalas permintaan kelulusan';

  @override
  String get activityChangedTunnel => 'Mengubah tetapan terowong';

  @override
  String get activitySentMessageToAgent => 'Menghantar mesej kepada ejen';

  @override
  String get activityOpenedReviewSpace => 'Membuka ruang semakan';

  @override
  String get activityOpenedStandingConversation => 'Membuka perbualan tetap';

  @override
  String get activityStartedRecording => 'Memulakan rakaman';

  @override
  String get activityStoppedRecording => 'Menghentikan rakaman';

  @override
  String get activityToggledMcpServer => 'Menogol pelayan MCP';

  @override
  String get activitySavedApiKey => 'Menyimpan kunci API';

  @override
  String get activityRemovedProviderCredential => 'Membuang kelayakan penyedia';

  @override
  String get activityUpdatedLinkedRepos => 'Mengemas kini repositori terpaut';

  @override
  String get activityUnlinkedRepo => 'Menyahpaut repositori';

  @override
  String get activityUpdatedActionItem => 'Mengemas kini item tindakan';

  @override
  String get activityAdoptedFirstModelPick =>
      'Memilih model yang kini menjadi lalai ruang kerja';

  @override
  String adRulesCount(int count) {
    return '$count peraturan iklan';
  }

  @override
  String get adapter => 'Penyesuai';

  @override
  String get adapters => 'Penyesuai';

  @override
  String get adaptersAutoDetected =>
      'Pelari ejen yang dikesan secara automatik pada mesin ini. Pasang alat CLI yang hilang untuk mendayakan pelari tambahan.';

  @override
  String get add => 'Tambah';

  @override
  String get addAComment => 'Tambah komen';

  @override
  String get addAReaction => 'Tambah tindak balas';

  @override
  String get addASuggestion => 'Tambah cadangan';

  @override
  String get addEmoji => 'Tambah emoji';

  @override
  String get addFeed => 'Tambah suapan';

  @override
  String get addressBarHint => 'Masukkan URL';

  @override
  String get addFromFile => 'Tambah dari fail';

  @override
  String get addGif => 'Tambah GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Tambah checkout setempat untuk mula menyasarinya dari ruang kerja ini.';

  @override
  String get addRepository => 'Tambah repositori';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tambah $count repositori',
      one: 'Tambah repositori',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Semak imbas folder pada mesin yang menjalankan pelayan dan pilih checkout git untuk didaftarkan.';

  @override
  String get selectThisFolder => 'Pilih folder ini';

  @override
  String get deselectThisFolder => 'Nyahpilih folder ini';

  @override
  String get goUp => 'Naik';

  @override
  String get noSubfoldersHere => 'Tiada subfolder di sini';

  @override
  String get notAGitRepository => 'Folder ini bukan repositori git.';

  @override
  String get addToken => 'Tambah token';

  @override
  String get addWorkspace => 'Tambah ruang kerja';

  @override
  String get addWorkspaceEllipsis => 'Tambah ruang kerja…';

  @override
  String get added => 'Ditambah';

  @override
  String get addingEllipsis => 'Menambah…';

  @override
  String get agent => 'Ejen';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perbualan',
      one: '1 perbualan',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sedang bekerja',
      one: '1 sedang bekerja',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Tunjukkan perbualan anak';

  @override
  String get conversationHideChildren => 'Sembunyikan perbualan anak';

  @override
  String conversationTreeMenu(String title) {
    return 'Pilihan untuk $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Buka $parent';
  }

  @override
  String get childConversationParent => 'Perbualan induk';

  @override
  String get childConversationClose => 'Tutup';

  @override
  String get childConversationTask => 'Tugasan';

  @override
  String get agentName => 'Nama ejen';

  @override
  String get agents => 'Ejen';

  @override
  String get usersMentionSection => 'Orang';

  @override
  String get ticketsMentionSection => 'Tiket';

  @override
  String get pullRequestsMentionSection => 'Pull request';

  @override
  String get meetingsMentionSection => 'Mesyuarat';

  @override
  String get entityRefTicketFallback => 'Tiket';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Mesyuarat';

  @override
  String get aiReview => 'Semakan AI';

  @override
  String get all => 'Semua';

  @override
  String get allCommits => 'Semua commit';

  @override
  String get allSources => 'Semua sumber';

  @override
  String get allow => 'Benarkan';

  @override
  String get apiKeys => 'Kunci API';

  @override
  String get appFont => 'Fon apl';

  @override
  String get appLogLevelDebugDescription =>
      'Menambah jejak terperinci - untuk pembangunan.';

  @override
  String get appLogLevelDebugLabel => 'Nyahpepijat';

  @override
  String get appLogLevelErrorDescription =>
      'Hanya ralat dan pengecualian yang tidak dijangka.';

  @override
  String get appLogLevelErrorLabel => 'Ralat';

  @override
  String get appLogLevelInfoDescription =>
      'Menambah mesej kitaran hayat dan status.';

  @override
  String get appLogLevelInfoLabel => 'Maklumat';

  @override
  String get appLogLevelNoneDescription => 'Tiada output konsol langsung.';

  @override
  String get appLogLevelNoneLabel => 'Tiada';

  @override
  String get appLogLevelVerboseDescription =>
      'Semuanya. Sangat bising - gunakan untuk nyahpepijat sahaja.';

  @override
  String get appLogLevelVerboseLabel => 'Terperinci';

  @override
  String get appLogLevelWarningDescription =>
      'Menambah amaran dan isu yang boleh dipulihkan.';

  @override
  String get appLogLevelWarningLabel => 'Amaran';

  @override
  String get appearanceLanguage => 'Penampilan & bahasa';

  @override
  String get apply => 'Terapkan';

  @override
  String get approve => 'Luluskan';

  @override
  String get quickApprovePullRequest => 'Luluskan pull request ini';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Kelulusan diperlukan';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagi menunggu',
      one: '1 lagi menunggu',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Diluluskan';

  @override
  String get articleNoun => 'Artikel';

  @override
  String get articlesSubscribed => 'Artikel merentasi suapan langganan anda.';

  @override
  String get askAi => 'Tanya AI';

  @override
  String get askAiReviewDescription => 'Minta AI menyemak PR ini';

  @override
  String get assignees => 'Penerima tugasan';

  @override
  String get attachImage => 'Lampirkan imej';

  @override
  String get audioInput => 'Input audio';

  @override
  String get audioOutput => 'Output audio';

  @override
  String get authenticationToken => 'Token pengesahan';

  @override
  String get autoRecommended => 'Auto (disyorkan)';

  @override
  String get available => 'Tersedia';

  @override
  String get back => 'Kembali';

  @override
  String get backLabel => 'Kembali';

  @override
  String get backend => 'Bahagian belakang';

  @override
  String get blockAdsTrackers => 'Sekat iklan, penjejak & sepanduk kuki';

  @override
  String get blocking => 'Menyekat';

  @override
  String get bookmarkLabel => 'Penanda halaman';

  @override
  String get briefDescription => 'Perihalan ringkas';

  @override
  String get bugLabel => 'Pepijat';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Lalai dibungkus — tidak pernah dikemas kini';

  @override
  String get cancel => 'Batal';

  @override
  String get cancelEdit => 'Batal suntingan';

  @override
  String get categoryNavigation => 'Navigasi';

  @override
  String get change => 'Tukar';

  @override
  String get changesRequested => 'Perubahan diminta';

  @override
  String get spacesMentionSection => 'Ruang';

  @override
  String get checkForUpdates => 'Semak kemas kini';

  @override
  String get checking => 'Menyemak';

  @override
  String get checkingEllipsis => 'Menyemak…';

  @override
  String get chooseAppFont => 'Pilih fon apl';

  @override
  String get chooseCodeFont => 'Pilih fon kod';

  @override
  String get clear => 'Kosongkan';

  @override
  String get clickToRetry => 'Klik untuk cuba semula';

  @override
  String get close => 'Tutup';

  @override
  String get closeEsc => 'Tutup (Esc)';

  @override
  String get closeReader => 'Tutup pembaca';

  @override
  String get closed => 'Ditutup';

  @override
  String get codeFont => 'Fon kod';

  @override
  String get codeFontLigatures => 'Ligatur fon kod';

  @override
  String get codeFontLigaturesDescription =>
      'Paparkan ligatur pengaturcaraan (=>, !=, ->) sebagai glif gabungan dalam kod dan diff';

  @override
  String get markdownTabSize => 'Saiz tab';

  @override
  String get markdownTabSizeDescription =>
      'Ruang yang dimasukkan oleh kekunci Tab semasa menulis Markdown';

  @override
  String get collapse => 'Runtuhkan';

  @override
  String get commandPalette => 'Palet perintah';

  @override
  String get commandPaletteOrgMembers => 'Ahli organisasi';

  @override
  String get commandPaletteBrowseTeam => 'Semak imbas pasukan';

  @override
  String get commandPaletteBrowseTeamDesc => 'Lihat semua ahli organisasi';

  @override
  String get compactDone =>
      'Perbualan dimampatkan. Sejarah terdahulu dilipat ke dalam ringkasan.';

  @override
  String get compactNothing =>
      'Tiada apa untuk dimampatkan lagi. Perbualan masih pendek.';

  @override
  String get compactBusy =>
      'Ejen masih bekerja. Mampatkan apabila giliran selesai.';

  @override
  String get compactUnavailable =>
      'Pemampatan tidak tersedia pada pelayan ini.';

  @override
  String get commandsMentionSection => 'Perintah';

  @override
  String get comment => 'Komen';

  @override
  String get commentOnThisFile => 'Komen pada fail ini';

  @override
  String get commented => 'Dikomen';

  @override
  String get commits => 'Commit';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Menunjukkan $loaded terkini daripada $total commit';
  }

  @override
  String get prCloneProgressCloningTitle => 'Mengklon repositori';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'PR ini mengubah $fileCount fail, yang melebihi had API GitHub. Mengklon repositori secara setempat…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'PR ini melebihi had fail API GitHub. Mengklon repositori secara setempat…';

  @override
  String get prCloneProgressFetchingTitle => 'Mengambil ref PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Mengambil cawangan asas dan ref kepala PR…';

  @override
  String get prCloneProgressComputingTitle => 'Mengira diff';

  @override
  String get prCloneProgressComputingSubtitle =>
      'Menjalankan git diff secara setempat…';

  @override
  String get prCloneProgressErrorTitle => 'Gagal memuatkan diff';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Ralat berlaku semasa mengklon atau mengira diff. Sila cuba muat semula.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Masih bekerja… $elapsed berlalu';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Keyakinan: $percent%';
  }

  @override
  String get configuredLabel => 'Dikonfigurasikan.';

  @override
  String get confirmedBy => 'Disahkan oleh';

  @override
  String get consensus => 'Konsensus';

  @override
  String get contentHint => 'Apa yang patut diingat';

  @override
  String get contentLabel => 'Kandungan';

  @override
  String get contentMarkdown => 'Kandungan (Markdown)';

  @override
  String get continueLabel => 'Teruskan';

  @override
  String get conversationMode => 'Modus';

  @override
  String cookieRulesCount(int count) {
    return '$count peraturan kuki';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Taip $value untuk mengesahkan.';
  }

  @override
  String get copied => 'Disalin!';

  @override
  String get copy => 'Salin';

  @override
  String get copyAddress => 'Salin alamat';

  @override
  String get copyBaseBranchTooltip => 'Salin nama cawangan asas';

  @override
  String get copyHeadBranchTooltip => 'Salin nama cawangan kepala';

  @override
  String couldNotListDevices(String error) {
    return 'Tidak dapat menyenaraikan peranti: $error';
  }

  @override
  String get create => 'Cipta';

  @override
  String get createOrSelectWorkspace =>
      'Cipta atau pilih ruang kerja sebelum menambah repositori.';

  @override
  String get createPullRequest => 'Cipta pull request';

  @override
  String get createdByMe => 'Dicipta oleh saya';

  @override
  String get currentParticipants => 'Peserta semasa';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari yang lalu',
      one: '1 hari yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Nyahaktifkan';

  @override
  String get delete => 'Padam';

  @override
  String get deleteSpace => 'Padam ruang';

  @override
  String deleteConfirmName(String name) {
    return 'Padam \"$name\"?';
  }

  @override
  String get deleteFact => 'Padam fakta';

  @override
  String get deleteFeedBody =>
      'Ini membuang suapan dan semua artikel cache-nya. Artikel yang ditanda halaman dari suapan ini juga akan dibuang.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Padam \"$name\"?';
  }

  @override
  String get deletePolicy => 'Padam polisi';

  @override
  String get deletePolicyConfirm =>
      'Padam polisi ini? Ini tidak boleh dibuat asal.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Padam \"$topic\"? Ini tidak boleh dibuat asal.';
  }

  @override
  String get deleteWorkspace => 'Padam ruang kerja';

  @override
  String get deny => 'Tolak';

  @override
  String get detailsLabel => 'Butiran';

  @override
  String get descriptionLabel => 'Perihalan';

  @override
  String detectedBackend(String label) {
    return 'Dikesan: $label';
  }

  @override
  String get detectedRunners => 'Pelari dikesan';

  @override
  String get detectingInputDevices => 'Mengesan peranti input…';

  @override
  String detectionFailed(String error) {
    return 'Pengesanan gagal: $error';
  }

  @override
  String get disabled => 'Dilumpuhkan';

  @override
  String get discover => 'Temui';

  @override
  String get dismissed => 'Ditolak';

  @override
  String get domainHint => 'e.g. api-performance';

  @override
  String get domainLabel => 'Domain';

  @override
  String get download => 'Muat turun';

  @override
  String get downloadingLabel => 'Memuat turun';

  @override
  String downloadingModel(int pct) {
    return 'Memuat turun model… $pct%';
  }

  @override
  String get draft => 'Draf';

  @override
  String get draftLabel => 'Draf';

  @override
  String get edit => 'Sunting';

  @override
  String get edited => 'disunting';

  @override
  String get editMessage => 'Sunting mesej';

  @override
  String get revertToThere => 'Kembalikan ke sana';

  @override
  String get sendAsNewMessage => 'Hantar sebagai mesej baharu';

  @override
  String get editMessageChoiceBody =>
      'Mengembalikan menyembunyikan mesej selepas ini dan memulangkan fail ejen. Anda boleh membuat asal. Menghantar sebagai mesej baharu membiarkan perbualan seperti sedia ada.';

  @override
  String get deleteMessage => 'Padam mesej';

  @override
  String get deleteMessageConfirm =>
      'Padam mesej ini? Ini tidak boleh dibuat asal.';

  @override
  String get messageDeleted => 'Mesej dipadam';

  @override
  String get searchInConversation => 'Cari dalam perbualan';

  @override
  String get searchMessagesHint => 'Cari mesej…';

  @override
  String get noMessagesFound => 'Tiada mesej dijumpai';

  @override
  String get editFact => 'Sunting fakta';

  @override
  String get editPolicy => 'Sunting polisi';

  @override
  String get editSuggestedCodeHint => 'Sunting kod yang dicadangkan…';

  @override
  String get editSuggestion => 'Sunting cadangan';

  @override
  String get egArchitect => 'e.g. architect';

  @override
  String get egControlCenter => 'e.g. control-center';

  @override
  String get egPlatform => 'e.g. Platform';

  @override
  String get egSamuelAlev => 'e.g. SamuelAlev';

  @override
  String get egTheVerge => 'e.g. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Pemasangan gagal: $error';
  }

  @override
  String get embeddingInstalled =>
      'Model embedding setempat dipasang. Carian hibrid didayakan.';

  @override
  String get embeddingModel => 'Model embedding (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Tidak dipasang. Carian jatuh kepada kata kunci sahaja sehingga didayakan.';

  @override
  String get embeddingRedownloadBody =>
      'Fail model sedia ada akan dipadam dan dimuat turun semula. Carian semantik tidak tersedia sehingga muat turun selesai.';

  @override
  String get embeddingRemoveBody =>
      'Carian semantik akan dilumpuhkan sehingga anda memasangnya semula. Anda boleh memasangnya lagi pada bila-bila masa.';

  @override
  String get speakerDiarization => 'Diarisasi penutur';

  @override
  String get diarizationModel => 'Model diarisasi';

  @override
  String get diarizationInstalled =>
      'Dipasang — menamakan penutur individu dalam transkrip mesyuarat';

  @override
  String get diarizationNotInstalled =>
      'Tidak dipasang — penutur mesyuarat tidak akan dipisahkan';

  @override
  String diarizationInstallFailed(String error) {
    return 'Pemasangan gagal: $error';
  }

  @override
  String get redownloadDiarizationModel => 'Muat turun semula model diarisasi';

  @override
  String get diarizationRedownloadBody =>
      'Ini membuang model diarisasi semasa dan memuat turunnya semula.';

  @override
  String get removeDiarizationModel => 'Buang model diarisasi';

  @override
  String get diarizationRemoveBody =>
      'Ini memadam model diarisasi pada peranti. Transkrip mesyuarat yang sudah dihasilkan tidak terjejas.';

  @override
  String get enableNotifications => 'Dayakan pemberitahuan';

  @override
  String get enableSandboxing => 'Dayakan kotak pasir';

  @override
  String get enabled => 'Didayakan';

  @override
  String errorWithDetail(String error) {
    return 'Ralat: $error';
  }

  @override
  String get expand => 'Kembangkan';

  @override
  String extractingModel(int pct) {
    return 'Mengekstrak model… $pct%';
  }

  @override
  String get fact => 'Fakta';

  @override
  String factCount(int count) {
    return '$count fakta';
  }

  @override
  String factCountPlural(int count) {
    return '$count fakta';
  }

  @override
  String get facts => 'Fakta';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount fakta · $policyCount polisi';
  }

  @override
  String get failed => 'Gagal';

  @override
  String get failedToLoad => 'Gagal memuatkan';

  @override
  String failedToLoadFeeds(String error) {
    return 'Gagal memuatkan suapan: $error';
  }

  @override
  String get failedToLoadGifs => 'Gagal memuatkan GIF';

  @override
  String failedToLoadLogs(String error) {
    return 'Gagal memuatkan log: $error';
  }

  @override
  String get failedToLoadRepos => 'Gagal memuatkan repositori';

  @override
  String get failedToLoadWorkspaces => 'Gagal memuatkan ruang kerja';

  @override
  String failedToStartAiReview(String error) {
    return 'Gagal memulakan semakan AI: $error';
  }

  @override
  String get failedToStartMicTest => 'Gagal memulakan ujian mikrofon.';

  @override
  String failedToSubmitReview(String error) {
    return 'Gagal menyerahkan semakan: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Gagal memuat naik $name: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Gagal: $error';
  }

  @override
  String get failure => 'Kegagalan';

  @override
  String get feedAlreadyExists => 'Suapan dengan URL ini sudah wujud.';

  @override
  String get feedUrlExample => 'e.g. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'URL suapan';

  @override
  String feedsCount(int count) {
    return 'Suapan ($count)';
  }

  @override
  String get filesChanged => 'Fail diubah';

  @override
  String filesCount(int count) {
    return '$count fail';
  }

  @override
  String get filesMentionSection => 'Fail';

  @override
  String get filterFilesHint => 'Tapis fail…';

  @override
  String get filterLists => 'Senarai penapis';

  @override
  String get filterSkillsPlaceholder => 'Tapis kemahiran…';

  @override
  String get finish => 'Selesai';

  @override
  String get fix => 'Betulkan';

  @override
  String get forward => 'Maju';

  @override
  String get general => 'Umum';

  @override
  String get githubLink => 'Pautan GitHub';

  @override
  String get claudeStatusFetchFailed =>
      'Tidak dapat mencapai status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Buka status.claude.com';

  @override
  String get githubStatusFetchFailed => 'Tidak dapat mencapai githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub melaporkan masalah';

  @override
  String githubDegradedStatusLine(String status) {
    return 'Status GitHub: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'Status GitHub: $status. Data pull request mungkin lapuk atau tidak lengkap sehingga ia pulih.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Buka githubstatus.com';

  @override
  String get githubStatusRefresh => 'Muat semula';

  @override
  String githubStatusUpdated(String time) {
    return 'Dikemas kini $time';
  }

  @override
  String get kimiStatusFetchFailed => 'Tidak dapat mencapai status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Buka status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed =>
      'Tidak dapat mencapai status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Buka status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Penyelenggaraan';

  @override
  String get serviceStatusMajorIssues => 'Isu besar';

  @override
  String get serviceStatusMinorIssues => 'Isu kecil';

  @override
  String get serviceStatusOperational => 'Beroperasi';

  @override
  String get serviceStatusOutage => 'Gangguan';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Status perkhidmatan';

  @override
  String get serviceStatusUnknown => 'Tidak diketahui';

  @override
  String lastChecked(String time) {
    return 'Disemak $time';
  }

  @override
  String get lastCheckedRecently => 'Disemak baru-baru ini';

  @override
  String get giveYourWorkAHome => 'Berikan kerja anda sebuah rumah.';

  @override
  String get goBack => 'Undur';

  @override
  String get goForward => 'Maju';

  @override
  String get googleFonts => 'Google fonts';

  @override
  String get high => 'Tinggi';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam yang lalu',
      one: '1 jam yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'kini';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count min';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count jam';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count h';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count bln';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count thn';
  }

  @override
  String get images => 'Imej';

  @override
  String get inactive => 'Tidak aktif';

  @override
  String get install => 'Pasang';

  @override
  String installedVersion(String version) {
    return '$version dipasang';
  }

  @override
  String get invite => 'Jemput';

  @override
  String get isolateAgentExecution => 'asingkan pelaksanaan ejen.';

  @override
  String get justNow => 'Baru sahaja';

  @override
  String get keepSandboxing => 'Kekalkan kotak pasir';

  @override
  String get keybindingAddRepository => 'Tambah repositori';

  @override
  String get keybindingCommandPalette => 'Palet perintah';

  @override
  String get keybindingFocusSearch => 'Fokus carian';

  @override
  String get keybindingNewWorkspace => 'Ruang kerja baharu';

  @override
  String get keybindingNextArticle => 'Artikel seterusnya';

  @override
  String get keybindingNextSpace => 'Ruang seterusnya';

  @override
  String get keybindingNextWorkspace => 'Ruang kerja seterusnya';

  @override
  String get keybindingOpenArticle => 'Buka artikel';

  @override
  String get keybindingOpenPr => 'Buka PR';

  @override
  String get keybindingOpenSettings => 'Buka tetapan';

  @override
  String get keybindingOpenWorkspace => 'Buka ruang kerja';

  @override
  String get keybindingPreviousArticle => 'Artikel sebelumnya';

  @override
  String get keybindingPreviousSpace => 'Ruang sebelumnya';

  @override
  String get keybindingPreviousWorkspace => 'Ruang kerja sebelumnya';

  @override
  String get keybindingRefresh => 'Muat semula';

  @override
  String get keybindingSendMessage => 'Hantar mesej';

  @override
  String get keybindingToggleBookmark => 'Togol penanda halaman';

  @override
  String get keybindingToggleTheme => 'Togol tema';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'Togol penukar ruang kerja';

  @override
  String get keybindingWorkspace1 => 'Ruang kerja 1';

  @override
  String get keybindingWorkspace2 => 'Ruang kerja 2';

  @override
  String get keybindingWorkspace3 => 'Ruang kerja 3';

  @override
  String get keybindingWorkspace4 => 'Ruang kerja 4';

  @override
  String get keybindingWorkspace5 => 'Ruang kerja 5';

  @override
  String get keybindingWorkspace6 => 'Ruang kerja 6';

  @override
  String get keybindingWorkspace7 => 'Ruang kerja 7';

  @override
  String get keybindingWorkspace8 => 'Ruang kerja 8';

  @override
  String get keybindingWorkspace9 => 'Ruang kerja 9';

  @override
  String get killRunning => 'Henti paksa yang berjalan';

  @override
  String get languageSystem => 'Sistem';

  @override
  String get leaveACommentEllipsis => 'Tinggalkan komen…';

  @override
  String get legendLabel => 'Legenda';

  @override
  String get lessLabel => 'Kurang';

  @override
  String get letsPluginTools => 'Mari pasangkan alat anda.';

  @override
  String get level => 'Tahap';

  @override
  String get loadingModels => 'Memuatkan model…';

  @override
  String get logLevel => 'Tahap log';

  @override
  String get logs => 'Log';

  @override
  String get low => 'Rendah';

  @override
  String get maintenance => 'Penyelenggaraan';

  @override
  String get manageParticipants => 'Urus peserta';

  @override
  String get manageWorkspaces => 'Urus ruang kerja';

  @override
  String get reorderWorkspace => 'Susun semula ruang kerja';

  @override
  String get matchOsAppearance =>
      'Padankan penampilan OS anda atau pilih modus tetap.';

  @override
  String get mcpNotAvailableOnServer =>
      'Kawalan pelayan MCP tidak tersedia pada pelayan yang disambungkan.';

  @override
  String get modelManagedOnServer =>
      'Model ini berjalan pada hos pelayan dan diuruskan di sana.';

  @override
  String get mcpServer => 'Pelayan MCP';

  @override
  String get medium => 'Sederhana';

  @override
  String get memoryDataHint =>
      'Fakta dan polisi akan muncul di sini semasa ejen bekerja.';

  @override
  String get merge => 'Cantum';

  @override
  String get merged => 'Dicantum';

  @override
  String get messagePlaceholder => 'Mesej… (@ untuk sebut, / untuk perintah)';

  @override
  String get runSettingsDialogTitle => 'Model dan usaha';

  @override
  String get runSettingsSearchHint => 'Cari model';

  @override
  String get runSettingsUseDefault => 'Guna lalai ruang kerja';

  @override
  String get runSettingsNoDefault => 'Tiada lalai ruang kerja ditetapkan';

  @override
  String get runSettingsNoModels =>
      'Tiada model tersedia. Sambungkan pembekal dalam Tetapan.';

  @override
  String get runSettingsEffort => 'Usaha';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Usaha untuk $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Pilih model';

  @override
  String get composerProviderSignInChip => 'Log masuk ke penyedia';

  @override
  String get composerProviderMissingChip => 'Tiada model tersedia';

  @override
  String get composerProviderNoticeOwner =>
      'Tiada model boleh dijalankan dalam ruang kerja ini lagi. Log masuk ke penyedia model untuk berbual dengan ejen.';

  @override
  String get composerProviderNoticeMember =>
      'Tiada model boleh dijalankan dalam ruang kerja ini lagi. Minta pemilik pelayan log masuk ke penyedia model supaya anda boleh berbual dengan ejen.';

  @override
  String get composerProviderNoticeAction => 'Buka penyedia';

  @override
  String get composerProviderSendBlocked =>
      'Tiada model boleh dijalankan dalam ruang kerja ini';

  @override
  String get composerModelsUnknownNotice =>
      'Senarai model yang boleh dijalankan ruang kerja ini tidak dapat dibaca. Anda masih boleh menghantar mesej.';

  @override
  String get composerProviderCheckAgain => 'Semak semula';

  @override
  String get runSettingsModelsUnreadable =>
      'Penyedia model tidak dapat dibaca sebentar tadi, jadi tiada model boleh disenaraikan. Cuba lagi.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Tidak dapat membaca model bagi $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Model: $model. Tukar model dan usaha';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Model: $model, usaha: $effort. Tukar model dan usaha';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (lalai ruang kerja)';
  }

  @override
  String get refusalConversationArchived =>
      'Perbualan ini diarkibkan. Nyaharkibkannya untuk memulakan semula ejennya.';

  @override
  String get refusalSpaceArchived =>
      'Ruang ini diarkibkan. Nyaharkibkannya untuk memulakan semula ejennya.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Model ini kini lalai ruang kerja. Tukarkannya dalam Tetapan → Ruang kerja → Model.';

  @override
  String get childStateHeld => 'Ditahan';

  @override
  String get childStateWaiting => 'Menunggu';

  @override
  String get runSettingsMissing => 'Pilih model untuk perbualan ini dahulu';

  @override
  String get refusalAgentDepthExceeded =>
      'Perbualan anak pada tahap paling dalam tidak boleh memulakan perbualan anak yang lain.';

  @override
  String get refusalAgentRosterFull =>
      'Perbualan ini sudah mempunyai seberapa banyak perbualan anak yang boleh ditampungnya. Tutup satu dahulu.';

  @override
  String get refusalAgentMessageTooLong =>
      'Mesej itu terlalu panjang untuk dihantar kepada ejen.';

  @override
  String get refusalAgentRateLimited =>
      'Terlalu banyak mesej kepada ejen itu sekaligus. Tunggu sebentar dan cuba lagi.';

  @override
  String get refusalAgentReplyCycle =>
      'Ejen-ejen itu sudah menunggu antara satu sama lain.';

  @override
  String get refusalAgentBadReply =>
      'Jawapan itu tidak sepadan dengan soalan yang terbuka.';

  @override
  String get refusalAgentQuestionAnswered =>
      'Soalan itu sudah mempunyai jawapan.';

  @override
  String get refusalAgentTitleTaken =>
      'Perbualan anak lain di sini sudah mempunyai tajuk itu.';

  @override
  String get refusalAgentTitleInvalid =>
      'Tajuk perbualan anak mesti 1 hingga 80 aksara dan tidak boleh menjadi parent, all atau you.';

  @override
  String get refusalAgentUnknownTitle =>
      'Tiada perbualan anak di sini yang mempunyai tajuk itu.';

  @override
  String get refusalAgentChildClosed =>
      'Perbualan anak itu sudah ditutup dan tidak menerima mesej lagi.';

  @override
  String get refusalConversationNotChild =>
      'Hanya perbualan anak boleh dihentikan atau ditutup dengan cara ini.';

  @override
  String get refusalConversationChildMode =>
      'Mod perbualan anak tidak boleh diubah.';

  @override
  String get refusalConversationChildTarget =>
      'Perbualan anak tidak boleh digunakan di sini. Pilih perbualan induknya.';

  @override
  String get refusalConversationChildArchive =>
      'Perbualan anak diarkibkan bersama perbualan induknya. Tutupnya sebaliknya.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Rancangan ini sudah diluluskan, ditolak atau digantikan.';

  @override
  String get refusalPipelineRunNotYours =>
      'Hanya orang yang diwakili larian ini boleh mengubahnya.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Had baharu mesti lebih tinggi daripada had semasa dan jumlah yang telah dibelanjakan, serta tidak melebihi $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Seseorang telah menaikkan had dahulu. Semak had baharu dan cuba lagi.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Pelayan menyimpan tetapan ini; ia tidak boleh diubah di sini.';

  @override
  String get refusalAgentTurnCeiling =>
      'Perbualan ini dan perbualan anaknya telah menghantar seberapa banyak mesej yang dibenarkan dalam satu giliran. Cuba lagi selepas giliran seterusnya perbualan utama bermula.';

  @override
  String get refusalAgentBusBusy =>
      'Perbualan ini dan perbualan anaknya sedang sibuk. Cuba lagi sebentar.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Ruang kerja ini tidak lagi boleh menjalankan model itu. Pilih model lain dan cuba lagi.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Model lalai ruang kerja tidak boleh dijalankan pada pelayan ini. Pilih model untuk perbualan ini, atau tukar lalai dalam Tetapan → Ruang kerja → Model.';

  @override
  String get refusalModelOverrideInvalid =>
      'Model itu tidak dikenali oleh pelayan ini. Pilih model daripada senarai.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Bajet itu tidak sah. Semak had bulanan dan ambang amaran.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Ruang kerja ini tidak boleh menjalankan model penyemak itu. Pilih penyemak lain.';

  @override
  String get refusalConversationChildFork =>
      'Perbualan anak tidak boleh dicabangkan. Cabangkan perbualan utamanya sebaliknya.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Hanya orang yang diwakili ejen ini, atau pentadbir ruang kerja, boleh menjawab permintaan ini.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Jenis tindakan ini sentiasa bertanya. Peraturan tidak boleh membenarkannya.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap ialah had tertinggi yang boleh ada pada larian.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Tiket ini sudah dimulakan dengan AI.';

  @override
  String get refusalTicketClosed =>
      'Tiket yang ditutup tidak boleh dimulakan dengan AI.';

  @override
  String get refusalTicketSpaceMissing =>
      'Tiket ini tidak mempunyai ruang untuk memulakan perbualan.';

  @override
  String get navConversations => 'Ruang';

  @override
  String get microphonePermissionDenied => 'Kebenaran mikrofon ditolak.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minit yang lalu',
      one: '1 minit yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Model';

  @override
  String get modified => 'Diubah suai';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan yang lalu',
      one: '1 bulan yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Lagi';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Nama';

  @override
  String get nameAndUrlRequired => 'Nama dan URL diperlukan';

  @override
  String get nameLabel => 'Nama';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Kotak pasir natif tersedia pada $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Pemasangan kotak pasir natif diperlukan';

  @override
  String get navObservability => 'Kebolehcerapan';

  @override
  String get navSettings => 'Tetapan';

  @override
  String get exitSettings => 'Keluar dari tetapan';

  @override
  String networkBlockCount(int count) {
    return '$count sekatan rangkaian';
  }

  @override
  String get neutral => 'Neutral';

  @override
  String get newCommitsPushed =>
      'Commit baharu telah di-push — klik untuk memuat semula diff';

  @override
  String get newsfeed => 'Suapan berita';

  @override
  String get newsfeedLabel => 'Suapan berita';

  @override
  String get newsfeedSettingsDescription =>
      'Urus suapan langganan dan keutamaan pembaca anda.';

  @override
  String get newsfeedSettingsTitle => 'Tetapan suapan berita';

  @override
  String get nextMatch => 'Padanan seterusnya (↵)';

  @override
  String get noActiveWorkspace => 'Tiada ruang kerja aktif atau repo dipilih.';

  @override
  String get noActiveWorkspaceCreate => 'Tiada ruang kerja aktif';

  @override
  String get noActiveWorkspaceGithub =>
      'Tiada ruang kerja aktif dengan repo GitHub.';

  @override
  String get noArticlesYet => 'Belum ada artikel';

  @override
  String get noArticlesYetBody =>
      'Artikel dari suapan anda akan muncul di sini.';

  @override
  String get noExecutionLogsYet => 'Belum ada log pelaksanaan';

  @override
  String get noFacts => 'Belum ada fakta';

  @override
  String get noFeedsYet => 'Belum ada suapan';

  @override
  String get noFileAnchor =>
      'Tiada sauh fail — tidak dapat menyiarkan komen sebaris.';

  @override
  String get noFileChangesInScope => 'Tiada perubahan fail dalam skop ini';

  @override
  String get noGifsFound => 'Tiada GIF dijumpai';

  @override
  String get noInputDevicesDetected =>
      'Tiada peranti input dikesan — menggunakan lalai sistem.';

  @override
  String get noMatchingFiles => 'Tiada fail yang sepadan';

  @override
  String get noMatchingGoogleFonts => 'Tiada Google Fonts yang sepadan.';

  @override
  String get noMemoryData => 'Belum ada data memori';

  @override
  String get noMessagesYet => 'Belum ada mesej';

  @override
  String get noOpenPullRequests => 'Tiada pull request terbuka';

  @override
  String get noPolicies => 'Belum ada polisi';

  @override
  String get noReposInWorkspaceYet =>
      'Belum ada repositori dalam ruang kerja ini';

  @override
  String get noRunnersDetected =>
      'Belum ada pelari dikesan. Muat semula untuk mengimbas lagi.';

  @override
  String get noSavedArticles => 'Tiada artikel tersimpan';

  @override
  String get noSavedArticlesBody =>
      'Artikel yang anda simpan akan muncul di sini.';

  @override
  String get noSystemFonts => 'Tiada fon sistem dikesan.';

  @override
  String get noWorkingMemory => 'Belum ada nota memori kerja.';

  @override
  String get notAvailable => 'Tidak tersedia';

  @override
  String get notConfiguredLabel => 'Tidak dikonfigurasikan.';

  @override
  String get notFoundLabel => 'Tidak dijumpai';

  @override
  String get notes => 'Nota';

  @override
  String get notificationAgentFinished => 'Ejen selesai';

  @override
  String get notificationPrMentioned => 'Disebut dalam pull request';

  @override
  String get notificationNewMessages => 'Mesej baharu';

  @override
  String get notificationPrMerged => 'PR dicantum';

  @override
  String get notificationPrPublished => 'PR diterbitkan';

  @override
  String get notificationReviewRequested => 'Semakan diminta';

  @override
  String get notifications => 'Pemberitahuan';

  @override
  String get notifyAgentRunCompleted =>
      'Beritahu apabila ejen menyelesaikan larian.';

  @override
  String get notifyPrMentioned =>
      'Beritahu apabila anda disebut dalam pull request.';

  @override
  String get notifyNewMessages => 'Beritahu apabila anda disebut dalam ruang.';

  @override
  String get notifyPrMerged => 'Beritahu apabila pull request dicantum.';

  @override
  String get notifyPrPublished =>
      'Beritahu apabila ejen menerbitkan pull request.';

  @override
  String get notifyReviewRequested =>
      'Beritahu apabila semakan anda diminta pada pull request.';

  @override
  String get notificationReviewStale => 'Semakan lapuk';

  @override
  String get notifyReviewStale =>
      'Apabila commit baharu mendarat pada pull request yang sudah anda semak';

  @override
  String get notificationPrMergeReadiness => 'Sedia untuk dicantum';

  @override
  String get notifyPrMergeReadiness =>
      'Beritahu apabila pull request yang anda karang menjadi boleh dicantum, atau berhenti.';

  @override
  String get notificationPrReviewDecision => 'Keputusan semakan';

  @override
  String get notifyPrReviewDecision =>
      'Beritahu apabila penyemak meluluskan, meminta perubahan atau kelulusan ditolak.';

  @override
  String get notificationPrChecksStatus => 'Semakan';

  @override
  String get notifyPrChecksStatus =>
      'Beritahu apabila CI gagal pada pull request yang anda karang, dan apabila ia pulih.';

  @override
  String get notificationPrThreadActivity => 'Benang semakan';

  @override
  String get notifyPrThreadActivity =>
      'Beritahu apabila seseorang membalas atau menyelesaikan benang yang anda berada di dalamnya.';

  @override
  String get notificationPrReminder => 'Peringatan pull request';

  @override
  String get notifyPrReminder =>
      'Beritahu apabila peringatan yang anda tetapkan pada pull request tiba masanya.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Peringatan: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Sedia untuk dicantum';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle mempunyai segala yang diperlukan.';
  }

  @override
  String get notificationPrMergeBlocked => 'Tidak lagi boleh dicantum';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle bercanggah dengan cawangan asas.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle ketinggalan daripada cawangan asas.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle menunggu semakan yang diperlukan.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Penyemak meminta perubahan pada $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Semakan gagal pada $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle tidak lagi boleh dicantum.';
  }

  @override
  String get notificationPrApproved => 'Pull request diluluskan';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login meluluskan $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle diluluskan';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count penyemak masih perlu membalas',
      one: '1 penyemak masih perlu membalas',
      zero: 'tiada penyemak tinggal',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Perubahan diminta';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login meminta perubahan pada $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Perubahan diminta pada $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Kelulusan ditolak';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle perlu disemak lagi.';
  }

  @override
  String get notificationPrChecksFailed => 'Semakan gagal';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName gagal pada $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Semakan gagal pada $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Semakan lulus';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle hijau semula.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login menyebut anda dalam $location';
  }

  @override
  String get notificationPrThreadReplied => 'Balasan baharu';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login membalas dalam $location';
  }

  @override
  String get notificationPrThreadResolved => 'Benang diselesaikan';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Benang anda dalam $location telah diselesaikan.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Benang anda dalam $location pada pull request $pullRequest telah diselesaikan.';
  }

  @override
  String get notificationGroupAgents => 'Ejen';

  @override
  String get notificationGroupPullRequests => 'Pull request';

  @override
  String get notificationGroupMessages => 'Mesej';

  @override
  String get notificationGroupTickets => 'Tiket';

  @override
  String get notificationGroupCalendar => 'Kalendar';

  @override
  String get notificationGroupMachines => 'Mesin';

  @override
  String get notificationSectionSound => 'Bunyi';

  @override
  String get notificationSectionSchedule => 'Jadual';

  @override
  String get notificationSectionEvents => 'Peristiwa';

  @override
  String get notificationsMutedRepos => 'Repositori disenyapkan';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositori disenyapkan',
      one: '1 repositori disenyapkan',
      zero: 'Tiada repositori disenyapkan',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Senyapkan repositori ini';

  @override
  String get onboardingLinuxDescription =>
      'Control Center boleh menggunakan bekas Linux untuk mengasingkan pelaksanaan ejen.';

  @override
  String get onboardingMacosDescription =>
      'Control Center menggunakan kotak pasir natif pada macOS untuk mengasingkan pelaksanaan ejen.';

  @override
  String get onboardingUnsupportedDescription =>
      'Kotak pasir tidak tersedia pada platform ini. Pelaksanaan ejen akan tanpa pengasingan.';

  @override
  String get openArticlesInApp => 'Buka artikel dalam apl';

  @override
  String get openInBrowser => 'Buka dalam penyemak imbas';

  @override
  String get openedInYourBrowser => 'Dibuka dalam pelayar anda.';

  @override
  String get openLabel => 'Buka';

  @override
  String get openOnGithub => 'Buka di GitHub';

  @override
  String get openStatus => 'Terbuka';

  @override
  String get otherLabel => 'Lain';

  @override
  String get ownerOrganization => 'Pemilik / Organisasi';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Lulus';

  @override
  String get pasteValueHere => 'Tampal nilai di sini';

  @override
  String get policies => 'Polisi';

  @override
  String get policiesHint =>
      'Polisi akan muncul di sini setelah ejen menaikkan fakta.';

  @override
  String get policy => 'Polisi';

  @override
  String get popular => 'Popular';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Menyiarkan…';

  @override
  String get prCommits => 'Commit';

  @override
  String get prMergedBody => 'Pull request telah dicantum';

  @override
  String get prMoreActions => 'Tindakan lanjut';

  @override
  String get prMenuOpenIn => 'Buka dalam';

  @override
  String get prMenuCopyPrompt => 'Sebagai prompt';

  @override
  String get prMenuCopyNumber => 'Nombor pull request';

  @override
  String get prMenuCopyAppLink => 'Pautan apl';

  @override
  String get prMenuCopyTitleLink => 'Tajuk sebagai pautan Markdown';

  @override
  String get prMenuCopyBranch => 'Nama cawangan';

  @override
  String get prMenuCopyCheckout => 'Arahan checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'URL $forge';
  }

  @override
  String get prMenuRemindMe => 'Ingatkan saya';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Cuba: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Sejam dari sekarang';

  @override
  String get prReminderInThreeHours => 'Dalam 3 jam';

  @override
  String get prReminderTomorrow => 'Esok';

  @override
  String get prReminderNextWeek => 'Minggu depan';

  @override
  String get prReminderNextMonth => 'Sebulan dari sekarang';

  @override
  String prReminderAt(String time) {
    return 'Ingatkan saya $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Taip masa seperti $clock atau $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 hari';

  @override
  String get prReminderExampleWeeks => 'dalam 5 minggu';

  @override
  String get prReminderInputRelativeMarkers => 'dalam|dari sekarang';

  @override
  String get prReminderInputMinutes => 'm|min|mins|minit';

  @override
  String get prReminderInputHours => 'h|hr|hrs|jam';

  @override
  String get prReminderInputDays => 'd|hari|hari-hari';

  @override
  String get prReminderInputWeeks => 'w|wk|wks|minggu|minggu-minggu';

  @override
  String get prReminderInputMonths => 'mo|mos|bulan|bln';

  @override
  String get prReminderInputOne => 'satu|sebuah';

  @override
  String get prReminderInputToday => 'hari ini';

  @override
  String get prReminderInputTomorrow => 'esok|besok';

  @override
  String get prReminderInputNextWeek => 'minggu depan';

  @override
  String get prReminderInputWeekdayLeadIns => 'pada';

  @override
  String get prReminderInputAt => 'pukul|jam';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'tengah hari|tengahari';

  @override
  String get prReminderInputMidnight => 'tengah malam|tengahmalam';

  @override
  String get prReminderInputMorning => 'pagi|waktu pagi';

  @override
  String get prReminderInputAfternoon => 'petang|waktu petang';

  @override
  String get prReminderInputEvening => 'malam|waktu malam|malam ini';

  @override
  String prReminderSetFor(String time) {
    return 'Peringatan ditetapkan untuk $time';
  }

  @override
  String get prReminderCancel => 'Batalkan peringatan';

  @override
  String get prReminderCancelled => 'Peringatan dibatalkan';

  @override
  String prReminderFailed(String error) {
    return 'Tidak dapat menyimpan peringatan: $error';
  }

  @override
  String get prTitle => 'Tajuk PR';

  @override
  String get reviewCommentHint =>
      'Klik luluskan sahaja, atau jika anda mahu tambah komen atau tindak balas…';

  @override
  String get nothingToPreview => 'Tiada apa untuk pratonton';

  @override
  String get previousMatch => 'Padanan sebelumnya (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Semakan keutamaan dan gambaran keseluruhan repositori.';

  @override
  String get prsCreated => 'PR dicipta';

  @override
  String get prsMerged => 'PR dicantum';

  @override
  String get publishToGithub => 'Terbitkan ke GitHub';

  @override
  String get published => 'Diterbitkan';

  @override
  String get pullRequestApproved => 'Pull request diluluskan';

  @override
  String get pullRequests => 'Pull request';

  @override
  String get questionLabel => 'Soalan';

  @override
  String get queued => 'Dalam barisan';

  @override
  String get react => 'Tindak balas';

  @override
  String get readerPreferences => 'Keutamaan pembaca';

  @override
  String get reasoningEffort => 'Usaha penaakulan';

  @override
  String get recommendLabel => 'Syorkan';

  @override
  String recordingFromDevice(String device) {
    return 'Merakam dari $device.';
  }

  @override
  String get redownload => 'Muat turun semula';

  @override
  String get redownloadEmbeddingModel => 'Muat turun semula model embedding?';

  @override
  String get redownloadVoiceModel => 'Muat turun semula model suara?';

  @override
  String get refinePlan => 'Perhalusi rancangan';

  @override
  String get refresh => 'Muat semula';

  @override
  String get refreshAll => 'Muat semula semua';

  @override
  String get refreshAllFeeds => 'Muat semula semua suapan';

  @override
  String get reject => 'Tolak';

  @override
  String get rejected => 'Ditolak';

  @override
  String get reload => 'Muat semula';

  @override
  String get remove => 'Buang';

  @override
  String get removeBookmark => 'Buang penanda halaman';

  @override
  String get removeEmbeddingModel => 'Buang model embedding?';

  @override
  String get removeLogo => 'Buang logo';

  @override
  String get removeRepoFromWorkspace => 'Buang repositori dari ruang kerja?';

  @override
  String get removeVoiceModel => 'Buang model suara?';

  @override
  String get removed => 'Dibuang';

  @override
  String get renamed => 'Dinamakan semula';

  @override
  String get reopen => 'Buka semula';

  @override
  String get resolve => 'Selesaikan';

  @override
  String get replyEllipsis => 'Balas…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name akan dibuang dari ruang kerja ini. Fail setempat pada cakera tidak disentuh.';
  }

  @override
  String get repoNoAccessBadge => 'Tiada akses';

  @override
  String reposCount(int count) {
    return 'Repositori ($count)';
  }

  @override
  String get reposDescription =>
      'Checkout setempat yang ruang kerja ini sasar.';

  @override
  String get repositories => 'Repositori';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositori',
      one: '1 repositori',
    );
    return 'Tidak dapat menambah $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositori ditambah',
      one: 'Repositori ditambah',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Tetapan repositori';

  @override
  String get repositoryName => 'Nama repositori';

  @override
  String get requestChanges => 'Minta perubahan';

  @override
  String get requested => 'Diminta';

  @override
  String get requestedChanges => 'Perubahan diminta';

  @override
  String get requirements => 'Keperluan';

  @override
  String get reset => 'Tetapkan semula';

  @override
  String get resolved => 'Diselesaikan';

  @override
  String get enclosedTerminalTitle => 'Terminal terasing';

  @override
  String get enclosedTerminalStart => 'Buka shell';

  @override
  String get enclosedTerminalStartHint =>
      'Shell ini berjalan dalam VM pakai buang perbualan ini. Ia but apabila anda membukanya, bukan apabila apl bermula.';

  @override
  String get terminalStreamReconnecting =>
      'strim terganggu — menyambung semula…';

  @override
  String get terminalStreamError => 'ralat strim:';

  @override
  String get terminalShellExited => 'shell keluar';

  @override
  String get restartShell => 'Mulakan semula shell';

  @override
  String get retry => 'Cuba semula';

  @override
  String get review => 'Semakan';

  @override
  String get reviewedByMe => 'Disemak oleh saya';

  @override
  String get reviewers => 'Penyemak';

  @override
  String get roleLabel => 'Peranan';

  @override
  String get ruleHint => 'Peraturan polisi (markdown disokong)';

  @override
  String get ruleLabel => 'Peraturan';

  @override
  String get running => 'Berjalan';

  @override
  String get runningLabel => 'berjalan';

  @override
  String get runs => 'Larian';

  @override
  String get sandboxBackendNativeLabel => 'Kotak pasir natif';

  @override
  String get sandboxBackendMicrovmLabel => 'VM terasing';

  @override
  String get sandboxBackendNoneLabel => 'Tiada pengasingan';

  @override
  String get sandboxLinuxInstall =>
      'Kotak pasir natif pada Linux/WSL2 menggunakan bubblewrap. Pasang dengan:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Kotak pasir natif terbina pada macOS - menggunakan Apple Seatbelt (`sandbox-exec`). Tiada pemasangan diperlukan.';

  @override
  String get sandboxUnsupported =>
      'Kotak pasir natif belum disokong pada platform ini. Jatuh kepada \"Tiada pengasingan\".';

  @override
  String get sandboxingDisabledDescription =>
      'Ejen berjalan terus pada hos dengan env penuh - tidak disyorkan.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Semua seruan ejen dihalakan melalui $backend.';
  }

  @override
  String get save => 'Simpan';

  @override
  String get saveChanges => 'Simpan perubahan';

  @override
  String get adapterArguments => 'Argumen tambahan';

  @override
  String get adapterArgumentsHint => 'Bendera CLI tambahan (e.g. --yolo)';

  @override
  String get addVariable => 'Tambah pemboleh ubah';

  @override
  String get environmentVariables => 'Pemboleh ubah persekitaran';

  @override
  String get environmentVariablesDescription =>
      'Pemboleh ubah persekitaran tersuai yang dihantar ke penyesuai ini (e.g. kunci API). Disimpan dalam keychain.';

  @override
  String get variableKey => 'Kunci';

  @override
  String get variableValue => 'Nilai';

  @override
  String get savingEllipsis => 'Menyimpan…';

  @override
  String get scopeDiffToCommits =>
      'Skopkan diff ke commit — Shift-klik untuk julat';

  @override
  String get noPrsMatchSearch => 'Tiada pull request yang sepadan';

  @override
  String get searchFactsHint => 'Cari fakta...';

  @override
  String get searchFonts => 'Cari fon…';

  @override
  String get searchGifs => 'Cari GIF';

  @override
  String get searchGifsHint => 'Cari di KLIPY';

  @override
  String get searchInDiffHint => 'Cari dalam diff…';

  @override
  String get searchPlaceholder => 'Cari…';

  @override
  String get searching => 'Mencari…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat yang lalu',
      one: '1 saat yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Pilih perbualan';

  @override
  String get selectLabel => 'Pilih';

  @override
  String get semanticSearch => 'Carian semantik';

  @override
  String get send => 'Hantar';

  @override
  String get sendFirstMessage => 'Hantar mesej pertama';

  @override
  String get sendMessage => 'Hantar mesej';

  @override
  String setGithubLinkDescription(String name) {
    return 'Tetapkan pemilik GitHub dan nama repositori untuk $name. Ini digunakan untuk menyelesaikan rujukan PR dan isu seperti #123 dalam kandungan markdown.';
  }

  @override
  String get setLabel => 'Tetapkan';

  @override
  String get settingsLabel => 'Tetapan';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageDescription => 'Pilih bahasa apl.';

  @override
  String get showNativeNotifications =>
      'Tunjukkan pemberitahuan sistem untuk peristiwa.';

  @override
  String get signedIn => 'Telah log masuk.';

  @override
  String signedInAs(String username) {
    return 'Log masuk sebagai $username.';
  }

  @override
  String get skillNameRequired => 'Nama kemahiran diperlukan.';

  @override
  String skillSaved(String name) {
    return 'Kemahiran \"$name\" disimpan.';
  }

  @override
  String get skillsSourcesTab => 'Sumber';

  @override
  String get skillsGroupWorkspace => 'Ruang kerja';

  @override
  String get skillsGroupRepositories => 'Repositori';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Kemahiran ini datang dalam $repo, jadi ia berubah di sana. Setiap larian dalam ruang kerja ini boleh menggunakannya.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Kemahiran dipasang dari repositori GitHub yang anda tambah. Metadata repositori tidak dipercayai — imbasan antivirus adalah isyarat keselamatan sebenar.';

  @override
  String get skillSourcesEmpty => 'Tiada repositori kemahiran';

  @override
  String get skillSourcesEmptyHint =>
      'Tambah repositori GitHub untuk menyemak imbas kemahirannya.';

  @override
  String get skillSourceAdd => 'Tambah repositori';

  @override
  String get skillSourceAddTitle => 'Tambah repositori kemahiran';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Masukkan URL repositori GitHub (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Repositori $repo ditambah.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Repositori $repo sudah ditambah.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Repositori $repo dibuang.';
  }

  @override
  String get skillSourceRemove => 'Buang';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Buang $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Kemahiran yang dipasang kekal dipasang. Hanya katalog repositori dibuang.';

  @override
  String get skillSourceNoSkills =>
      'Tiada kemahiran dijumpai dalam repositori ini (kemahiran ialah direktori yang mengandungi SKILL.md).';

  @override
  String get skillSourceRefresh => 'Muat semula';

  @override
  String get skillSourceInstalledBadge => 'Dipasang';

  @override
  String get skillSourceUpdateBadge => 'Kemas kini tersedia';

  @override
  String get skillSourceSlugTaken => 'Nama sedang digunakan';

  @override
  String skillSourceFilesCount(num count) {
    return '$count fail';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Kemahiran ini tiada README.';

  @override
  String get skillSourceNoMatches =>
      'Tiada kemahiran sepadan dengan penapis anda.';

  @override
  String get skillUpdateAction => 'Kemas kini';

  @override
  String get skillUninstallAction => 'Nyahpasang';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Nyahpasang \"$slug\"?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Kemahiran \"$slug\" dinyahpasang.';
  }

  @override
  String get skillFindingLine => 'baris';

  @override
  String get skillInstallAnywayOverride => 'Saya faham risikonya — pasang juga';

  @override
  String skillInstalled(String slug) {
    return 'Kemahiran \"$slug\" dipasang.';
  }

  @override
  String get skillPreviewCapabilities => 'Keupayaan';

  @override
  String get skillPreviewFindings => 'Penemuan';

  @override
  String get skillPreviewGuardedActions => 'Tindakan terlindung';

  @override
  String get skillPreviewLlmReviewed => 'Disemak LLM';

  @override
  String get skillPreviewNoCapabilities => 'Tiada keupayaan diisytiharkan.';

  @override
  String get skillPreviewNoFindings => 'Tiada penemuan.';

  @override
  String get skillPreviewScanning => 'Mengimbas kemahiran…';

  @override
  String get skillPreviewVerdictLabel => 'Keputusan imbasan';

  @override
  String get skillPreviewVerdictPass => 'Lulus';

  @override
  String get skillPreviewVerdictQuarantine => 'Dikuarantin';

  @override
  String get skillPreviewVerdictWarn => 'Amaran';

  @override
  String get skillQuarantineWarning =>
      'Kemahiran ini dikuarantin oleh pengimbas. Memasangnya menjalankan kod pada mesin anda. Teruskan hanya jika anda mempercayai sumber dan telah menyemak penemuan.';

  @override
  String get skillNotScanned => 'Tidak diimbas';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manual';

  @override
  String get skillOriginRuntimeLocal => 'Runtime setempat';

  @override
  String get skillRulesStale => 'Imbasan lapuk';

  @override
  String get skillSaveAnywayOverride => 'Saya faham risikonya — simpan juga';

  @override
  String get skillSaveBlockedBody =>
      'Kandungan disekat sebelum apa-apa ditulis.';

  @override
  String get skillSaveBlockedTitle => 'Simpan disekat oleh pintu imbasan';

  @override
  String get skillScanAction => 'Imbas';

  @override
  String get skillScanAll => 'Imbas semua';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass lulus · $warn amaran · $quarantine dikuarantin';
  }

  @override
  String get skillStateDrifted => 'Diubah suai sejak pemasangan';

  @override
  String get skillStateUnmanaged => 'Tidak diurus';

  @override
  String get skillSeverityBlocked => 'Disekat';

  @override
  String get skillSeverityWarn => 'Amaran';

  @override
  String get skillsInstalledTab => 'Dipasang';

  @override
  String get skills => 'Kemahiran';

  @override
  String get skipAcceptRisk => 'Langkau — saya terima risikonya';

  @override
  String get skipForNow => 'Langkau buat masa ini';

  @override
  String get skipSandboxing => 'Langkau kotak pasir';

  @override
  String get skipSandboxingDialogContent =>
      'Adakah anda pasti mahu melangkau kotak pasir? Ini membenarkan ejen melaksanakan kod pada sistem anda tanpa pengasingan.';

  @override
  String get somethingWentWrong => 'Sesuatu tidak kena';

  @override
  String sourceCount(int count) {
    return '$count sumber';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count sumber';
  }

  @override
  String get splitDiff => 'Diff belah (sebelah-menyebelah)';

  @override
  String get startLabel => 'Mula';

  @override
  String get startOnAppLaunch => 'Mula pada pelancaran apl';

  @override
  String get statusLabel => 'Status';

  @override
  String get onboardingStepConnect => 'Sambung';

  @override
  String get onboardingStepWorkspace => 'Ruang kerja';

  @override
  String get onboardingStepSandbox => 'Kotak pasir';

  @override
  String get onboardingStepVoice => 'Suara';

  @override
  String get stop => 'Henti';

  @override
  String get stopped => 'Dihentikan';

  @override
  String get success => 'Berjaya';

  @override
  String get successLabel => 'Berjaya';

  @override
  String get suggestion => 'Cadangan';

  @override
  String get suggestLabel => 'Cadangkan';

  @override
  String get superseded => 'Diganti';

  @override
  String get systemDefault => 'Lalai sistem';

  @override
  String get systemFonts => 'Fon sistem';

  @override
  String get systemPrompt => 'Prompt sistem';

  @override
  String get talkToControlCenter => 'Bercakap dengan Control Center.';

  @override
  String get taskMentionSection => 'Tugasan';

  @override
  String get testLabel => 'Uji';

  @override
  String get theme => 'Tema';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeLight => 'Cerah';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get thisCannotBeUndone => 'Ini tidak boleh dibuat asal.';

  @override
  String get ticketLabel => 'Tiket';

  @override
  String get titleLabel => 'Tajuk';

  @override
  String get todayLabel => 'Hari ini';

  @override
  String get topic => 'Topik';

  @override
  String get topicHint => 'e.g. Tech Stack, Design System';

  @override
  String get totalRuns => 'Jumlah larian';

  @override
  String trackingParamsCount(int count) {
    return '$count parameter penjejakan';
  }

  @override
  String get typeCommandOrSearch => 'Taip perintah atau cari…';

  @override
  String get typography => 'Tipografi';

  @override
  String get unavailable => 'Tidak tersedia';

  @override
  String get unifiedDiff => 'Diff bersatu';

  @override
  String get unknownAuthor => 'Tidak diketahui';

  @override
  String get updateLabel => 'Kemas kini';

  @override
  String get updateToken => 'Kemas kini token';

  @override
  String updatedDaysAgo(int count) {
    return 'Dikemas kini ${count}h yang lalu';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Dikemas kini ${count}j yang lalu';
  }

  @override
  String get updatedJustNow => 'Dikemas kini baru sahaja';

  @override
  String updatedMinutesAgo(int count) {
    return 'Dikemas kini ${count}min yang lalu';
  }

  @override
  String get useSandbox => 'Gunakan kotak pasir';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Biarkan kosong untuk menggunakan User-Agent apl lalai. Sesetengah tapak menyekat User-Agent bukan penyemak imbas.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Menggunakan mikrofon lalai sistem.';

  @override
  String get viewLabel => 'Lihat';

  @override
  String get viewLogs => 'Lihat log';

  @override
  String voiceInstallFailed(String error) {
    return 'Pemasangan gagal: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Tidak dipasang. Muat turun ~200 MB sekali; berjalan sepenuhnya pada peranti.';

  @override
  String get voiceModelNotInstalledLabel => 'Model suara tidak dipasang.';

  @override
  String get voiceRedownloadBody =>
      'Fail model sedia ada akan dipadam dan arkib ~200 MB dimuat turun semula. Transkripsi suara tidak tersedia sehingga muat turun selesai.';

  @override
  String get voiceRemoveBody =>
      'Transkripsi suara akan dilumpuhkan sehingga anda memasangnya semula. Anda boleh memasangnya lagi pada bila-bila masa.';

  @override
  String get voiceTranscription => 'Transkripsi suara';

  @override
  String get weakIsolationDescription =>
      'Pengasingan lemah - sempadan ruang nama sahaja, tiada sempadan kernel.';

  @override
  String get whenOffServerStaysStopped =>
      'Apabila dimatikan, pelayan kekal dihentikan sehingga anda memulakannya.';

  @override
  String get speechModel => 'Model pertuturan';

  @override
  String get speechModelHint =>
      'Digunakan untuk transkripsi mesyuarat dan mikrofon penggubah.';

  @override
  String get voiceModelInstalled =>
      'Dipasang. Menggerakkan transkripsi mesyuarat dan butang mikrofon penggubah.';

  @override
  String get meetingMicSilentWarning =>
      'Mikrofon anda mungkin disenyapkan — yang lain sedang bercakap tetapi tiada apa yang sampai ke mikrofon anda.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Rakaman dan transkripsi kekal pada mesin ini. Ringkasan ditulis oleh ejen, jadi jika ia menggunakan model awan, transkrip dan nota anda dihantar kepada penyedia itu.';

  @override
  String get meetingTemplates => 'Templat nota mesyuarat';

  @override
  String get meetingTemplatesHint =>
      'Bentuk ringkasan AI untuk jenis mesyuarat. Templat aktif digunakan pada ringkasan baharu dan yang dijalankan semula.';

  @override
  String get meetingTemplateActive => 'Templat aktif';

  @override
  String get meetingTemplateAdd => 'Tambah templat';

  @override
  String get meetingTemplateNewTitle => 'Templat baharu';

  @override
  String get meetingTemplateEditTitle => 'Sunting templat';

  @override
  String get meetingTemplateNameLabel => 'Nama';

  @override
  String get meetingTemplateNameHint => 'e.g. Sprint review';

  @override
  String get meetingTemplateInstructionsLabel => 'Arahan';

  @override
  String get meetingTemplateInstructionsHint =>
      'Bagaimana AI patut menyusun dan menekankan nota ini?';

  @override
  String get agentAssistant => 'Pembantu';

  @override
  String get workingMemory => 'Memori kerja';

  @override
  String get workspaceName => 'Nama ruang kerja';

  @override
  String get workspaceScopedSkills =>
      'Fail kemahiran berskop ruang kerja yang dilampirkan kepada ejen.';

  @override
  String get workspaces => 'Ruang kerja';

  @override
  String get conversationWorkingMemoryHint =>
      'Nota, pemerhatian dan rancangan yang dikekalkan oleh larian perbualan ini antara giliran…';

  @override
  String get writeSkillContent =>
      'Tulis kandungan kemahiran anda di sini (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun yang lalu',
      one: '1 tahun yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Semalam';

  @override
  String get focusModeStart => 'Mula sesi fokus';

  @override
  String get focusModeConfigTitle => 'Mula sesi fokus';

  @override
  String get focusModeGoalLabel => 'Matlamat';

  @override
  String get focusModeGoalHint => 'Apa yang anda sedang kerjakan?';

  @override
  String get focusModeDurationLabel => 'Tempoh';

  @override
  String get focusModeBlockNotifications => 'Sekat pemberitahuan';

  @override
  String get focusModeStartButton => 'Mula';

  @override
  String get focusModeFloat => 'Minimumkan ke bar';

  @override
  String get dismiss => 'Tolak';

  @override
  String get acceptAndResolve => 'Terima & selesaikan';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Anda telah menyemak selama ${minutes}m — penyelidikan mencadangkan kualiti semakan boleh merosot selepas 60 min. Pertimbangkan rehat.';
  }

  @override
  String get notificationSound => 'Bunyi pemberitahuan';

  @override
  String get notificationSoundDescription =>
      'Bunyi yang dimainkan apabila pemberitahuan ditunjukkan.';

  @override
  String get notificationSoundNone => 'Tiada';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Ping lembut';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Loceng';

  @override
  String get notificationSoundDeskBell => 'Loceng meja';

  @override
  String get notificationSoundMessageLanded => 'Mesej diterima';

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
  String get notificationSoundTest => 'Uji';

  @override
  String get notificationVolume => 'Volum';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Tiada PR oleh @$login dalam ruang kerja ini';
  }

  @override
  String get usersLabel => 'Pengguna';

  @override
  String get mergePullRequest => 'Cantum pull request';

  @override
  String get forceMergePullRequest => 'Paksa cantum pull request';

  @override
  String get bypassAndMerge => 'Pintas dan cantum';

  @override
  String get resolveConflicts => 'Selesaikan konflik';

  @override
  String get reviewAgain => 'Semak semula';

  @override
  String get prRailActionsLabel => 'Tindakan pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit akan digabungkan menjadi satu',
      one: '1 commit akan digabungkan menjadi satu',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Menggabungkan $head ke $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed daripada $total fail dilihat';
  }

  @override
  String get closePullRequest => 'Tutup pull request';

  @override
  String get closePullRequestConfirm =>
      'Adakah anda pasti mahu menutup pull request ini?';

  @override
  String get stackedPullRequests => 'Pull request bertindan';

  @override
  String partOfStack(int position, int total) {
    return 'Sebahagian daripada tindanan ($position daripada $total)';
  }

  @override
  String get createStack => 'Cipta tindanan';

  @override
  String get createStackDialogTitle => 'Cipta tindanan pull request';

  @override
  String createStackDialogBody(int count) {
    return '$count pull request ini akan ditindan, dari bawah ke atas:';
  }

  @override
  String get createStackInvalidSelection =>
      'Pilih sekurang-kurangnya dua pull request dari repositori yang sama untuk mencipta tindanan';

  @override
  String get createStackNotAChain =>
      'Pull request yang dipilih tidak membentuk rantai: cawangan asas setiap pull request mesti menjadi cawangan kepala yang sebelumnya';

  @override
  String get createStackAlreadyStacked =>
      'Satu atau lebih pull request yang dipilih sudah dalam tindanan';

  @override
  String get stackCreated => 'Tindanan dicipta';

  @override
  String get stackCreationFailed => 'Tidak dapat mencipta tindanan';

  @override
  String get squashAndMerge => 'Squash dan cantum';

  @override
  String get createMergeCommit => 'Cipta commit cantuman';

  @override
  String get rebaseAndMerge => 'Rebase dan cantum';

  @override
  String get mergeMethod => 'Kaedah cantuman';

  @override
  String get commitTitle => 'Tajuk commit';

  @override
  String get commitDescription => 'Perihalan commit';

  @override
  String get pullRequestMerged => 'Pull request dicantum';

  @override
  String get pullRequestClosed => 'Pull request ditutup';

  @override
  String failedToMergePr(String error) {
    return 'Gagal mencantum: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Gagal menutup: $error';
  }

  @override
  String get markReadyForReview => 'Sedia untuk semakan';

  @override
  String get markReadyForReviewConfirm =>
      'Pull request ini akan meninggalkan draf. Penyemak dimaklumkan, semakan yang diperlukan mula mengawal cantuman dan sebarang automasi yang menunggu pull request sedia akan berjalan.';

  @override
  String get convertToDraft => 'Tukar kepada draf';

  @override
  String get convertToDraftConfirm =>
      'Pull request ini akan kembali kepada draf. Permintaan semakan yang tertunda ditolak dan ia tidak lagi dapat dicantum sehingga anda menandakannya sedia lagi.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request ditandakan sedia untuk semakan';

  @override
  String get pullRequestConvertedToDraft => 'Pull request ditukar kepada draf';

  @override
  String failedToMarkPrReady(String error) {
    return 'Gagal menandakan sedia untuk semakan: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Gagal menukar kepada draf: $error';
  }

  @override
  String get checksFailing => 'Semakan gagal';

  @override
  String get reviewsPending => 'Beberapa semakan masih tertunda';

  @override
  String get mergeConflictsWithBase =>
      'Cawangan ini mempunyai konflik yang mesti diselesaikan';

  @override
  String get branchOutOfDateWithBase =>
      'Cawangan ini lapuk berbanding cawangan asas';

  @override
  String get mergeBlockedByBranchProtection =>
      'Perlindungan cawangan menyekat cantuman ini';

  @override
  String get confirm => 'Sahkan';

  @override
  String get trustedSitesSectionTitle => 'Tapak dipercayai';

  @override
  String get trustedSitesEmpty =>
      'Tiada tapak dipercayai. Tambah domain untuk melumpuhkan sekatan padanya.';

  @override
  String get addTrustedSite => 'Tambah tapak dipercayai';

  @override
  String get removeTrustedSite => 'Buang';

  @override
  String get disableBlockingForThisSite => 'Lumpuhkan sekatan pada tapak ini';

  @override
  String get enableBlockingForThisSite => 'Dayakan sekatan pada tapak ini';

  @override
  String get enterDomainHint => 'e.g. example.com';

  @override
  String get invalidDomain => 'Masukkan domain yang sah (e.g. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Muat halaman tamat masa. Muat semula atau buka dalam penyemak imbas.';

  @override
  String get pipelinesScreenTitle => 'Pipeline';

  @override
  String get pipelinesScreenSubtitle =>
      'Aliran kerja ejen berbilang langkah deklaratif';

  @override
  String get pipelinesRunPipeline => 'Jalankan pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Jalankan pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Pilih pipeline dan isikan inputnya untuk memulakan larian.';

  @override
  String get pipelineRunNoInputsBadge => 'Tiada input';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count input',
      one: '1 input',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Pipeline ini tidak mengambil input.';

  @override
  String get pipelineRunSubmit => 'Jalankan pipeline';

  @override
  String get pipelineRunCouldNotStart => 'Tidak dapat memulakan larian.';

  @override
  String pipelineRunStarted(String name) {
    return 'Memulakan $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'Tiada pipeline sedia untuk dijalankan';

  @override
  String get pipelineRunEmptyHint =>
      'Dayakan pipeline dan hidupkan larian manual dalam editornya untuk melancarkannya di sini.';

  @override
  String get pipelineRunManagePipelines => 'Urus pipeline';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Keserentakan';

  @override
  String get pipelineRunSettingsMaxParallel => 'Maksimum larian selari';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Biarkan kosong untuk tanpa had. Larian tambahan menunggu dalam barisan dan bermula apabila slot kosong.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Tanpa had';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Masukkan nombor bulat 1 atau lebih, atau biarkan kosong untuk tanpa had.';

  @override
  String get pipelineRunSettingsCostCap => 'Had kos setiap larian';

  @override
  String get pipelineRunSettingsCostCapHint => 'Tiada had';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'Dalam dolar. Larian yang mencapainya ditahan sehingga seseorang menaikkan hadnya. Kosongkan untuk tiada had.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Masukkan jumlah melebihi sifar, sehingga $ceiling, atau kosongkan ruang ini.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Input';

  @override
  String get pipelineRunSettingsAddInput => 'Tambah input';

  @override
  String get pipelineRunSettingsNoInputs => 'Belum ada input.';

  @override
  String get pipelineInputEditTitle => 'Medan input';

  @override
  String get pipelineInputKeyLabel => 'Kunci';

  @override
  String get pipelineInputKeyHelp =>
      'Kunci keadaan nilai disimpan di bawahnya (e.g. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Label';

  @override
  String get pipelineInputTypeLabel => 'Jenis';

  @override
  String get pipelineInputOptionsLabel => 'Pilihan (dipisahkan koma)';

  @override
  String get pipelineInputDefaultLabel => 'Nilai lalai';

  @override
  String get pipelineInputPlaceholderLabel => 'Pemegang tempat';

  @override
  String get pipelineInputHelpLabel => 'Teks bantuan';

  @override
  String get pipelineInputRequiredLabel => 'Diperlukan';

  @override
  String get pipelineInputTypeText => 'Teks';

  @override
  String get pipelineInputTypeMultiline => 'Teks berbilang baris';

  @override
  String get pipelineInputTypeNumber => 'Nombor';

  @override
  String get pipelineInputTypeBoolean => 'Togol';

  @override
  String get pipelineInputTypeSelect => 'Pilih';

  @override
  String get pipelineRunsEmpty => 'Belum ada larian pipeline';

  @override
  String get pipelineRunsEmptyHint =>
      'Klik \'Jalankan pipeline\' untuk memulakan satu.';

  @override
  String get pipelinesNoSteps => 'Belum ada langkah direkodkan';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Pilih ruang kerja untuk melihat pipelinenya';

  @override
  String pipelinesLoadError(String error) {
    return 'Gagal memuatkan pipeline: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Gagal memulakan pipeline: $error';
  }

  @override
  String get pipelineStatusPending => 'Tertunda';

  @override
  String get pipelineStatusQueued => 'Dalam barisan';

  @override
  String get pipelineStatusRunning => 'Berjalan';

  @override
  String get pipelineStatusSuspended => 'Digantung';

  @override
  String get pipelineStatusCompleted => 'Selesai';

  @override
  String get pipelineStatusFailed => 'Gagal';

  @override
  String get pipelineStatusCancelled => 'Dibatalkan';

  @override
  String get pipelineStatusSkipped => 'Dilangkau';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed daripada $total langkah';
  }

  @override
  String get pipelineStepStarted => 'Dimulakan';

  @override
  String get pipelineStepFinished => 'Selesai';

  @override
  String get pipelineStepDurationLabel => 'Tempoh';

  @override
  String get pipelineStepError => 'Ralat';

  @override
  String get pipelineStepInput => 'Input';

  @override
  String get pipelineStepOutput => 'Output';

  @override
  String get pipelineStepNotExecuted => 'Belum dilaksanakan';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Gagal pada $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Manual';

  @override
  String get pipelineStepSkippedReason => 'Dilangkau';

  @override
  String get pipelineStepPriorAttempts => 'Percubaan sebelumnya';

  @override
  String get pipelineStepAttemptLabel => 'Percubaan';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Percubaan $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Terganggu';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Tempoh';

  @override
  String get pipelineRunQueueNext => 'Seterusnya';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position dalam barisan';
  }

  @override
  String get pipelineRunColumnStarted => 'Dimulakan';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Jalankan semula $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Percubaan $number';
  }

  @override
  String get pipelineRunAttempts => 'Percubaan';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Percubaan $number daripada $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Percubaan terkini';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'pertama dimulakan $time';
  }

  @override
  String get pipelineRunFilterAll => 'Semua';

  @override
  String get pipelineRunFilterEmpty =>
      'Tiada larian sepadan dengan penapis ini';

  @override
  String get relativeJustNow => 'baru sahaja';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min yang lalu',
      one: '1 min yang lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam yang lalu',
      one: '1 jam yang lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari yang lalu',
      one: '1 hari yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipeline';

  @override
  String get pipelinesTitle => 'Pipeline';

  @override
  String get pipelinesSubtitle =>
      'Editor seret-dan-lepas untuk pipeline yang menghubungkan larian ejen, pemeriksaan dan kelulusan.';

  @override
  String get pipelinesNew => 'Pipeline baharu';

  @override
  String get pipelinesEmpty => 'Belum ada pipeline. Cipta satu untuk bermula.';

  @override
  String get pipelineBuiltInBadge => 'Terbina';

  @override
  String get pipelineDuplicate => 'Duplikasi';

  @override
  String pipelineCopyName(String name) {
    return '$name (salinan)';
  }

  @override
  String get pipelineMoreActions => 'Tindakan lanjut';

  @override
  String get pipelineReadOnlyNotice =>
      'Pipeline terbina hanya boleh dibaca. Duplikasikan yang ini untuk membuat perubahan.';

  @override
  String get pipelineAlwaysOn =>
      'Sentiasa aktif. Ciri lain bergantung pada pipeline ini.';

  @override
  String get pipelineTriggerLabel => 'Pencetus';

  @override
  String get pipelineDeleteConfirmTitle => 'Padam pipeline?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Padam pipeline $name? Ini tidak boleh dibuat asal.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Seret jenis nod dari bar sisi ke kanvas, kemudian sambungkannya.';

  @override
  String get unsavedChanges => 'Perubahan belum disimpan';

  @override
  String get nodeLibraryTitle => 'Pustaka nod';

  @override
  String get nodeLibraryHint =>
      'Seret mana-mana entri ke kanvas untuk menambah nod.';

  @override
  String get editorEmptyCanvas => 'Seret nod dari pustaka untuk bermula.';

  @override
  String get pipelineWhenThisHappens => 'Apabila ini berlaku';

  @override
  String get pipelineDoThis => 'Lakukan ini';

  @override
  String get pipelineTidyUp => 'Kemas susun atur';

  @override
  String get pipelineEditorHint =>
      'Seret langkah untuk menyusun · seret pemegang untuk sambung';

  @override
  String get pipelineRemoveConnection => 'Buang sambungan';

  @override
  String get pipelineDragToConnect => 'Seret untuk sambung';

  @override
  String get pipelineNewDefaultName => 'Pipeline baharu';

  @override
  String get nodeCategoryTriggers => 'Pencetus';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Tambah pencetus';

  @override
  String get nodeConfigTitle => 'Konfigurasi nod';

  @override
  String get nodeConfigLabel => 'Label';

  @override
  String get nodeSectionSubPipeline => 'Sub-pipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline untuk dijalankan';

  @override
  String get nodeConfigCallPipelineHint => 'Pilih pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Langkah ini memerlukan pipeline untuk dijalankan.';

  @override
  String get nodeConfigCallNoPipeline => 'Tiada pipeline dipilih';

  @override
  String get nodeConfigCallInputsHelp =>
      'Nilai permulaan yang dihantar kepada pipeline yang dipanggil. Tulis nilai, atau pemegang tempat dalam kurungan berganda untuk menghantar nilai daripada larian ini. Pemegang tempat sahaja menghantar nilai tanpa perubahan, jadi senarai kekal sebagai senarai. Nilai ini mengatasi kunci input dengan nama yang sama.';

  @override
  String get nodeConfigCallInputName => 'Nama input';

  @override
  String get nodeConfigCallInputValue => 'Nilai';

  @override
  String get pipelineNodeSectionPrompt => 'Gesaan';

  @override
  String get pipelineAgentsSection => 'Ejen';

  @override
  String get pipelineAgentsNoneLinked =>
      'Tiada nod Ejen dipautkan. Seret dari port nod Ejen ke tepi bawah nod ini untuk memautkannya.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Dijalankan dengan: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault => 'model lalai ruang kerja';

  @override
  String get pipelineAgentModelUnsetDefault => 'Model lalai ruang kerja';

  @override
  String get pipelineAgentModelUnsetLinked => 'Model ejen yang dipautkan';

  @override
  String get pipelineAgentSkillsAllShort => 'semua kemahiran';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kemahiran',
      one: '1 kemahiran',
      zero: 'tiada kemahiran',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Tentukan di sini';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Digunakan di atas nod Ejen yang dipautkan: arahannya datang selepas arahan mereka, modelnya mengatasi, dan kemahirannya ditambah kepada kemahiran mereka.';

  @override
  String get pipelineAgentsNotAnAgent => 'Bukan nod Ejen bagi pipeline ini';

  @override
  String get pipelineAgentsMoveUp => 'Alih ke atas';

  @override
  String get pipelineAgentsMoveDown => 'Alih ke bawah';

  @override
  String get pipelineAgentsOpen => 'Tunjuk nod';

  @override
  String get pipelineAgentsUnlink => 'Nyahpaut';

  @override
  String get pipelineAgentNodeTitle => 'Ejen';

  @override
  String get pipelineAgentEyebrow => 'Ejen';

  @override
  String get pipelineAgentDragToLink => 'Seret ke nod untuk memautkan ejen ini';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Nod ejen $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Dipautkan kepada';

  @override
  String get pipelineAgentUsedByNone =>
      'Belum ada nod yang menjalankan ejen ini.';

  @override
  String get pipelineAgentName => 'Nama';

  @override
  String get pipelineAgentNameHint => 'Pengulas';

  @override
  String get pipelineAgentPrompt => 'Arahan';

  @override
  String get pipelineAgentPromptHelp =>
      'Siapa ejen ini dan cara ia bekerja. Ia datang sebelum gesaan setiap nod yang menjalankannya.';

  @override
  String get pipelineAgentPromptHint =>
      'Anda mengkaji permintaan tarik untuk ketepatan dan keselamatan.';

  @override
  String get pipelineAgentModel => 'Model';

  @override
  String get pipelineAgentSkills => 'Kemahiran';

  @override
  String get pipelineAgentSkillsAll => 'Tawarkan setiap kemahiran';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Termasuk kemahiran yang ditambah kemudian.';

  @override
  String get pipelineAgentSkillsSearch => 'Cari kemahiran';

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
      other: '$selectedString daripada $totalString dipilih',
      one: '$selectedString daripada 1 dipilih',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Pilih semua';

  @override
  String get pipelineAgentSkillsSelectNone => 'Nyahpilih semua';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Ruang kerja';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Tiada kemahiran ruang kerja dipasang.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Tidak lagi tersedia';

  @override
  String get pipelineIssueAgentMissing =>
      'Nod ini menjalankan ejen tetapi tidak menamakannya. Pautkan nod Ejen atau tentukan satu di sini.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Memautkan “$name”, yang bukan nod Ejen bagi pipeline ini.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Nod Ejen ini tidak menentukan apa-apa. Berikan arahan, model atau kemahiran.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Tiada nod menjalankan ejen ini. Pautkannya kepada nod yang menjalankan ejen, atau buangnya.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Nod ini tidak menjalankan ejen, jadi ia tidak boleh memautkan atau menentukan satu.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Nod Ejen tidak pernah dijalankan dalam aliran. Pautkannya kepada input ejen bagi satu nod dan bukannya dawaikan.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” bukan rujukan kemahiran.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Pilih model dan pembekalnya sekali.';

  @override
  String get pipelineIssueError => 'Ralat';

  @override
  String get pipelineIssueWarning => 'Amaran';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nod perlu dibetulkan',
      one: '1 nod perlu dibetulkan',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nod perlu disemak',
      one: '1 nod perlu disemak',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (tidak tersedia)';
  }

  @override
  String get modelFieldLabel => 'Model';

  @override
  String get nodeSectionGoal => 'Bajet dan kontrak';

  @override
  String get nodeSectionData => 'Input dan output';

  @override
  String get nodeSectionFlow => 'Bila ia dijalankan';

  @override
  String get nodeSectionFailure => 'Tamat masa dan percubaan semula';

  @override
  String get nodeSectionOutputRules => 'Peraturan output';

  @override
  String get nodeSectionRetention => 'Pengekalan';

  @override
  String get nodeSectionFilter => 'Penapis';

  @override
  String get triggerSectionTiming => 'Masa';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count ditetapkan';
  }

  @override
  String get nodeConfigStartWhen => 'Mula apabila';

  @override
  String get nodeConfigStartWhenAny => 'Mana-mana langkah masuk tamat';

  @override
  String get nodeConfigStartWhenAll => 'Semua langkah masuk telah tamat';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Dibuka oleh $node';
  }

  @override
  String get nodeConfigRoomHint => 'Pilih ruang…';

  @override
  String get nodeConfigRoomHelp =>
      'Tempat ejen nod ini bekerja: ruang yang dibuka oleh nod Open conversation untuk larian, atau ruang sedia ada.';

  @override
  String get nodeConfigRoomMissing =>
      'Nod ini memerlukan ruang. Tambah nod Open conversation sebelum nod ini, atau pilih ruang sedia ada.';

  @override
  String get nodeSectionNotification => 'Pemberitahuan';

  @override
  String get nodeConfigNotifyTitle => 'Tajuk';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline selesai';

  @override
  String get nodeConfigNotifyMessage => 'Mesej';

  @override
  String get nodeSectionLoop => 'Gelung';

  @override
  String get nodeConfigLoopList => 'Senarai untuk digelung';

  @override
  String get nodeConfigLoopListHelp =>
      'Kunci keadaan yang memegang senarai. Nod menjalankan ejennya sekali bagi setiap item.';

  @override
  String get nodeConfigLoopItem => 'Nama item';

  @override
  String get nodeConfigLoopItemHelp =>
      'Nama bagi setiap item dalam prompt, sebagai pemegang tempat kurungan berganda. Biarkan kosong untuk guna item.';

  @override
  String get nodeConfigInputKeys => 'Kunci input (dipisahkan koma)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Kunci keadaan yang nod ini gunakan. Digunakan untuk penggantian pemegang tempat dalam prompt.';

  @override
  String get nodeConfigRepos => 'Repositori untuk diklon';

  @override
  String get nodeConfigReposHelp =>
      'Repo diklon dan diindeks kod apabila nod ini memulakan perbualannya. Memilih setiap repo mengklonkannya semua (lalai).';

  @override
  String get nodeConfigRepoBranchHint => 'Cawangan (lalai)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Cawangan setiap checkout dipotong daripadanya. Biarkan kosong untuk cawangan lalai repo sendiri — worktree masih mendapat cawangan sendiri, jadi tiada apa yang ejen commit mendarat pada yang ini.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Entri dinamik dikekalkan: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Buka perbualan di dalamnya';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Biarkan ini dimatikan apabila beberapa nod ejen mengikuti — setiap satu membuka strim bernama sendiri. Hidupkannya apabila satu nod ejen mengikuti, supaya bilik tidak pernah menunjukkan perbualan tanpa tajuk di sisinya.';

  @override
  String get nodeConfigConversationTitle => 'Nama perbualan';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Berikan nod ejen di hilir nama yang sama dan kedua-duanya bekerja dalam satu strim. Lalai kepada label nod.';

  @override
  String get nodeConfigSpaceName => 'Nama ruang';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Apa yang bilik yang nod ini buka dipanggil. Menyokong pemegang tempat keadaan yang sama seperti prompt. Biarkan kosong untuk menggunakan label nod.';

  @override
  String get nodeConfigSpaceNameHint => 'Review of pr_number';

  @override
  String get nodeConfigStreamTitle => 'Nama perbualan';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Strim bernama yang ejen nod ini bekerja di dalamnya dalam bilik. Menyokong pemegang tempat keadaan yang sama seperti prompt. Biarkan kosong dan giliran mendarat dalam perbualan tetap bilik, di mana fan-out menyelang setiap ejen.';

  @override
  String get nodeConfigConversationTitleHint => 'Architecture analysis';

  @override
  String get nodeConfigOutputKey => 'Kunci output';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Langkah kemudian membacanya sebagai $reference.';
  }

  @override
  String get variableInsert => 'Masukkan pembolehubah';

  @override
  String get variableNoMatch => 'Tiada pembolehubah yang sepadan';

  @override
  String get variableSourceStep => 'Output langkah';

  @override
  String get variableSourceInput => 'Input larian';

  @override
  String get variableSourceTrigger => 'Pencetus';

  @override
  String get variableSourceRun => 'Setiap larian';

  @override
  String get variableSourceLoop => 'Gelung ini';

  @override
  String variableFromStep(String step) {
    return 'Ditulis oleh langkah $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Dihantar oleh pencetus $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Dihantar oleh pencetus';

  @override
  String variableFromInput(String input) {
    return 'Input larian $input, diisi untuk larian manual';
  }

  @override
  String get variableFromRun => 'Ditetapkan untuk setiap larian';

  @override
  String get variableFromLoop => 'Item yang sedang diproses oleh gelung ini';

  @override
  String get variableMayBeMissing =>
      'Tidak setiap larian mempunyainya. Dibaca sebagai kosong jika tiada.';

  @override
  String get variableUnknown =>
      'Tiada apa-apa sebelum langkah ini yang menyediakannya. Dibaca sebagai kosong.';

  @override
  String get variableUnverified =>
      'Tidak disenaraikan untuk langkah ini. Dibaca sebagai kosong melainkan pencetus menghantarnya.';

  @override
  String variableNotUpstream(String step) {
    return 'Langkah $step menulisnya, tetapi tidak dijalankan sebelum ini. Sambungkan langkah itu sebagai langkah hulu.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Tidak tersedia di sini: $names';
  }

  @override
  String get variableTypeText => 'Teks';

  @override
  String get variableTypeNumber => 'Nombor';

  @override
  String get variableTypeBoolean => 'Benar atau palsu';

  @override
  String get variableTypeList => 'Senarai';

  @override
  String get variableTypeObject => 'Objek';

  @override
  String get nodeConfigPrompt => 'Templat prompt';

  @override
  String get nodeConfigPromptHelp =>
      'Gunakan pemegang tempat kurungan berganda untuk menarik nilai dari keadaan pada masa larian.';

  @override
  String get nodeConfigScript => 'Skrip Bash';

  @override
  String get nodeConfigScriptHelp =>
      'Berjalan dengan bash -c dalam kotak pasir sistem pengendalian. GH_TOKEN dan GITHUB_TOKEN memegang token baca sahaja untuk repositori yang dipautkan. Pemegang tempat diletakkan dalam tanda petik dan diganti sebelum pelaksanaan.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Kunci laluan dari $source';
  }

  @override
  String get conditionSectionTitle => 'Syarat';

  @override
  String get conditionMode => 'Modus';

  @override
  String get conditionModeFilesAny => 'Fail wujud — mana-mana';

  @override
  String get conditionModeFilesAll => 'Fail wujud — semua';

  @override
  String get conditionModeComparison => 'Perbandingan';

  @override
  String get conditionModeSwitch => 'Suis';

  @override
  String get conditionFilePaths => 'Laluan fail';

  @override
  String get conditionFilePathsAnyHelp =>
      'Satu laluan setiap baris, relatif kepada direktori asas. Laluan benar apabila mana-mana wujud.';

  @override
  String get conditionFilePathsAllHelp =>
      'Satu laluan setiap baris, relatif kepada direktori asas. Laluan benar hanya apabila semua wujud.';

  @override
  String get conditionBaseKey => 'Kunci direktori asas';

  @override
  String get conditionBaseKeyHelp =>
      'Kunci keadaan yang memegang direktori laluan diselesaikan terhadapnya (lalai repo_local_path).';

  @override
  String get conditionRecursive => 'Cari subdirektori';

  @override
  String get conditionNegate => 'Songsangkan: laluan benar apabila tiada';

  @override
  String get conditionLeft => 'Nilai kiri';

  @override
  String get conditionOperator => 'Pengendali';

  @override
  String get conditionRight => 'Nilai kanan';

  @override
  String get conditionSwitchKey => 'Suis pada kunci keadaan';

  @override
  String get conditionCases => 'Kes (dipisahkan koma)';

  @override
  String get conditionCasesHelp =>
      'Kunci laluan untuk dipadankan dengan nilai, mengikut urutan.';

  @override
  String get conditionDefaultCase => 'Kes lalai';

  @override
  String get triggerManualHelp =>
      'Tunjukkan pada halaman larian dan mulakan secara manual.';

  @override
  String get triggerKindSchedule => 'Pada jadual';

  @override
  String get triggerScheduleExprLabel => 'Jadual (cron atau every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Zon waktu (pilihan)';

  @override
  String get triggerCatchUpLabel => 'Pada larian terlepas';

  @override
  String get triggerCatchUpRunOnce => 'Jalankan sekali';

  @override
  String get triggerCatchUpSkip => 'Langkau';

  @override
  String get syncHealthTitle => 'Kesihatan segerak';

  @override
  String get syncHealthNeverSynced => 'Tidak pernah disegerakkan';

  @override
  String get syncOutcomeOk => 'Disegerakkan';

  @override
  String get syncOutcomeFailed => 'Gagal';

  @override
  String get syncOutcomeSkipped => 'Dilangkau';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count kegagalan berturut-turut';
  }

  @override
  String get triggerWebhookHelp =>
      'URL webhook yang ditandatangani dijana. Sistem luaran POST kepadanya untuk memulakan pipeline ini.';

  @override
  String get triggerWebhookPathLabel => 'Laluan webhook';

  @override
  String get triggerMatchStatusLabel => 'Hanya apabila status ialah';

  @override
  String get triggerSummaryNone => 'Tiada pencetus';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Setiap ${seconds}s';
  }

  @override
  String get triggerEventManual => 'Larian manual';

  @override
  String get triggerEventSchedule => 'Jadual';

  @override
  String get triggerEventPrStatusChanged => 'Status PR berubah';

  @override
  String get triggerEventExternalPr => 'PR luaran dibuka';

  @override
  String get triggerEventPrPublished => 'PR diterbitkan';

  @override
  String get triggerEventPrMerged => 'PR dicantum';

  @override
  String get triggerEventRepoAdded => 'Repositori ditambah';

  @override
  String get triggerEventCodeGraphWatch => 'Perubahan fail';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail diubah',
      one: '1 fail diubah',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count lagi';
  }

  @override
  String get pipelineRunCauseRescan => 'Berubah pada cakera';

  @override
  String get pipelineRunCauseInitial => 'Indeks pertama checkout ini';

  @override
  String get triggerEventMessageReceived => 'Mesej diterima';

  @override
  String get triggerEventTicketCompleted => 'Tiket selesai';

  @override
  String get triggerEventTicketFailed => 'Tiket gagal';

  @override
  String get triggerEventTicketCancelled => 'Tiket dibatalkan';

  @override
  String get triggerEventBudgetCrossed => 'Ambang bajet dilampaui';

  @override
  String get nodeLibrarySearchHint => 'Cari nod';

  @override
  String get nodeLibraryNoMatches => 'Tiada nod yang sepadan';

  @override
  String get nodeCategoryFlow => 'Aliran & logik';

  @override
  String get nodeCategoryPr => 'Semakan PR';

  @override
  String get nodeCategoryAgents => 'Ejen';

  @override
  String get nodeCategoryMessaging => 'Pemesejan';

  @override
  String get nodeCategoryCode => 'Kod';

  @override
  String get triggerDisabledTag => 'mati';

  @override
  String get pipelineInputTypeRepo => 'Repositori';

  @override
  String get pipelineRunNoRepos =>
      'Belum ada repositori dalam ruang kerja ini.';

  @override
  String get ticketingProvider => 'Penyedia tiket';

  @override
  String get connectGitHubAndTicketing =>
      'Sambungkan hos kod supaya Control Center boleh membaca pull request, isu dan semakan anda. Kelayakan dipegang oleh pelayan anda, bukan oleh mesin ini.';

  @override
  String get triggerEventTicketAssigned => 'Tiket ditugaskan';

  @override
  String get triggerEventTicketCreated => 'Tiket dicipta';

  @override
  String get triggerEventTicketStatusChanged => 'Status tiket berubah';

  @override
  String get triggerEventMeetingRecordingStopped =>
      'Rakaman mesyuarat dihentikan';

  @override
  String get triggerEventSkillUpdated => 'Kemahiran dikemas kini';

  @override
  String get triggerEventSpaceDeleted => 'Ruang dipadam';

  @override
  String get triggerEventSpaceArchived => 'Ruang diarkibkan';

  @override
  String get triggerEventSpaceProvisioningChanged => 'Penyediaan ruang berubah';

  @override
  String get triggerEventPrHeadChanged => 'Head PR berubah';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Status persekitaran berubah';

  @override
  String get triggerEventEnvironmentReady => 'Persekitaran sedia';

  @override
  String get triggerEventEnvironmentDestroyed => 'Persekitaran dimusnahkan';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Proses persekitaran tamat';

  @override
  String get triggerExternalPrHelp =>
      'Permintaan tarik yang dibuka pada hos kod, bukan dari Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Permintaan tarik yang dibuka dari Control Center atau oleh ejen.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Digabungkan, ditutup, dibuka, dibuka semula atau diluluskan. Tapiskan mengikut status dalam pemeriksa.';

  @override
  String get triggerPrMergedHelp =>
      'Hanya apabila permintaan tarik digabungkan, bukan ditutup atau dibuka semula.';

  @override
  String get triggerRepoAddedHelp => 'Repositori dipautkan ke ruang kerja ini.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Fail dalam repositori dipaut berubah pada cakera.';

  @override
  String get triggerMessageReceivedHelp => 'Mesej baharu tiba dalam ruang.';

  @override
  String get triggerTicketCreatedHelp => 'Tiket dicipta dalam ruang kerja ini.';

  @override
  String get triggerTicketStatusChangedHelp => 'Tiket beralih antara status.';

  @override
  String get triggerTicketCompletedHelp => 'Tiket selesai dengan jayanya.';

  @override
  String get triggerTicketFailedHelp =>
      'Jalan ejen gagal dan tiket ditanda gagal.';

  @override
  String get triggerTicketCancelledHelp =>
      'Tiket dibatalkan dan tidak akan diteruskan.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Had perbelanjaan ruang kerja dilampaui.';

  @override
  String get triggerTicketAssignedHelp =>
      'Tiket ditugaskan kepada orang, ejen atau pasukan.';

  @override
  String get triggerMeetingRecordingStoppedHelp => 'Rakaman mesyuarat tamat.';

  @override
  String get triggerSkillUpdatedHelp => 'Kemahiran dipasang atau dikemas kini.';

  @override
  String get triggerSpaceDeletedHelp => 'Ruang perbualan dipadam.';

  @override
  String get triggerSpaceArchivedHelp => 'Ruang perbualan diarkibkan.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Penyediaan worktree ruang bermula, selesai atau gagal.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Commit baharu ditolak ke pull request yang terbuka.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Persekitaran ruang beralih ke status baharu.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Persekitaran ruang telah bermula dan boleh digunakan.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Persekitaran ruang dirobohkan.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Proses yang dijalankan oleh persekitaran tamat.';

  @override
  String get navTickets => 'Tiket';

  @override
  String get ticketsTitle => 'Tiket';

  @override
  String get newTicket => 'Tiket baharu';

  @override
  String get noTicketsYet => 'Belum ada tiket';

  @override
  String get addCollaborator => 'Tambah rakan kolaborasi';

  @override
  String get noCollaborators => 'Belum ada rakan kolaborasi';

  @override
  String get linkedPullRequests => 'Pull request terpaut';

  @override
  String get noLinkedPullRequests => 'Belum ada pull request terpaut';

  @override
  String get stopAgent => 'Henti ejen';

  @override
  String get ticketProperties => 'Sifat';

  @override
  String get ticketTabIssue => 'Isu';

  @override
  String get ticketSelectPrompt => 'Pilih tiket untuk melihat butirannya';

  @override
  String get unassigned => 'Tidak ditugaskan';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'Untuk dilakukan';

  @override
  String get ticketStatusInProgress => 'Sedang berjalan';

  @override
  String get ticketStatusInReview => 'Dalam semakan';

  @override
  String get ticketStatusDone => 'Selesai';

  @override
  String get ticketStatusBlocked => 'Disekat';

  @override
  String get ticketStatusFailed => 'Gagal';

  @override
  String get ticketStatusCancelled => 'Dibatalkan';

  @override
  String get notificationTicketAssigned => 'Tiket ditugaskan';

  @override
  String get notificationTicketStatusChanged => 'Status tiket berubah';

  @override
  String get priority => 'Keutamaan';

  @override
  String get status => 'Status';

  @override
  String get assignee => 'Penerima tugasan';

  @override
  String get labels => 'Label';

  @override
  String get noLabelsYet => 'Belum ada label';

  @override
  String get clearLabels => 'Kosongkan label';

  @override
  String get pipelineStepAgentActivity => 'Aktiviti ejen';

  @override
  String get runStatusCompleted => 'Selesai';

  @override
  String get runStatusQueued => 'Dalam barisan';

  @override
  String get ticketDescription => 'Perihalan';

  @override
  String get ticketPriorityNone => 'Tiada';

  @override
  String get ticketPriorityUrgent => 'Mendesak';

  @override
  String get ticketPriorityHigh => 'Tinggi';

  @override
  String get ticketPriorityMedium => 'Sederhana';

  @override
  String get ticketPriorityLow => 'Rendah';

  @override
  String get ticketViewList => 'Senarai';

  @override
  String get ticketViewBoard => 'Papan';

  @override
  String get ticketTitlePlaceholder => 'Tajuk isu';

  @override
  String get ticketDescriptionPlaceholder => 'Tambah perihalan…';

  @override
  String get createMore => 'Cipta lagi';

  @override
  String selectedCount(int count) {
    return '$count dipilih';
  }

  @override
  String get clearSelection => 'Kosongkan pilihan';

  @override
  String get bulkDeleteTitle => 'Padam tiket';

  @override
  String bulkDeleteMessage(int count) {
    return 'Padam $count tiket yang dipilih? Ini tidak boleh dibuat asal.';
  }

  @override
  String get assignTo => 'Tugaskan kepada…';

  @override
  String get notificationsTitle => 'Pemberitahuan';

  @override
  String get notificationsTooltip => 'Pemberitahuan';

  @override
  String get notificationsEmpty => 'Anda sudah mengejar semuanya';

  @override
  String notificationsUnreadCount(int count) {
    return '$count belum dibaca';
  }

  @override
  String get notificationsMarkRead => 'Tanda sebagai dibaca';

  @override
  String get notificationsMarkUnread => 'Tanda sebagai belum dibaca';

  @override
  String get notificationsEntryActions => 'Tindakan pemberitahuan';

  @override
  String get markAllRead => 'Tanda semua sebagai dibaca';

  @override
  String get noWorkspace => 'Tiada ruang kerja';

  @override
  String get selectWorkspace => 'Pilih ruang kerja';

  @override
  String get navMemory => 'Memori';

  @override
  String get memoryTabFacts => 'Fakta';

  @override
  String get memoryTabPolicies => 'Polisi';

  @override
  String get memoryGraphShowFacts => 'Tunjuk fakta';

  @override
  String get memoryGraphHideFacts => 'Sembunyi fakta';

  @override
  String get memoryGraphExpandAll => 'Kembangkan semua fakta';

  @override
  String get memoryGraphCollapseAll => 'Runtuhkan semua fakta';

  @override
  String get memoryTabGraph => 'Graf pengetahuan';

  @override
  String get memoryNoWorkspace => 'Pilih ruang kerja untuk melihat memorinya.';

  @override
  String get searchArticles => 'Cari artikel';

  @override
  String get filterAll => 'Semua';

  @override
  String get filterUnread => 'Belum dibaca';

  @override
  String get filterSaved => 'Disimpan';

  @override
  String get saveArticle => 'Simpan artikel';

  @override
  String get removeFromSaved => 'Buang dari disimpan';

  @override
  String get filterBySource => 'Tapis mengikut sumber';

  @override
  String get viewAsList => 'Paparan senarai';

  @override
  String get viewAsGrid => 'Paparan grid';

  @override
  String get noMatchingArticles => 'Tiada artikel yang sepadan';

  @override
  String get noMatchingArticlesBody =>
      'Cuba carian atau penapis sumber yang berbeza.';

  @override
  String get allCaughtUp => 'Sudah mengejar semuanya';

  @override
  String get allCaughtUpBody =>
      'Tiada artikel belum dibaca — semak semula kemudian.';

  @override
  String get openArticlesInAppDescription =>
      'Buka pautan dalam pembaca terbina dan bukan penyemak imbas lalai anda.';

  @override
  String get blockAdsTrackersDescription =>
      'Buang iklan, penjejak dan sepanduk kuki dari artikel yang anda buka dalam pembaca.';

  @override
  String get agentQuestionHeader => 'Soalan untuk anda';

  @override
  String get agentQuestionAnsweredLabel => 'Dijawab';

  @override
  String get agentQuestionFreeformHint => 'Taip jawapan anda…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Soalan $index daripada $count';
  }

  @override
  String get agentQuestionSkip => 'Langkau';

  @override
  String get agentQuestionSkippedLabel => 'Dilangkau';

  @override
  String get agentQuestionTimedOutLabel => 'Masa tamat';

  @override
  String get agentQuestionTimeLeft => 'Masa yang tinggal untuk menjawab';

  @override
  String get agentQuestionFreeformOptionHint =>
      'Terangkan dengan kata-kata anda…';

  @override
  String get reviewRequested => 'Semakan diminta';

  @override
  String get noRepositoriesConfigured => 'Tiada repositori dikonfigurasikan';

  @override
  String openedAgo(String age) {
    return 'Dibuka $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author membuka pull request ini';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit',
      one: '1 commit',
    );
    return '$author membuka pull request ini dengan $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor meminta semakan dari $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor membuang permintaan semakan untuk $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor meminta semakan dari $requested dan membuang permintaan semakan untuk $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'label',
      one: 'label',
    );
    return '$actor menambah $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'label',
      one: 'label',
    );
    return '$actor membuang $_temp0 $labels';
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
      other: 'label',
      one: 'label',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'label',
      one: 'label',
    );
    return '$actor menambah $_temp0 $added dan membuang $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author commit';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit',
      one: '1 commit',
    );
    return '$author push $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author meluluskan perubahan ini';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author meminta perubahan';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komen',
      one: '1 komen',
    );
    return '$author meluluskan perubahan ini dan meninggalkan $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komen',
      one: '1 komen',
    );
    return '$author meminta perubahan dan meninggalkan $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komen',
      one: '1 komen',
    );
    return '$author menyemak dan meninggalkan $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author menyemak';
  }

  @override
  String get prTimelineSomeone => 'Seseorang';

  @override
  String get prHiddenCommentAbuse =>
      'Komen ini telah ditandai sebagai salah laku.';

  @override
  String get prHiddenCommentOffTopic =>
      'Komen ini telah ditandai sebagai tidak berkaitan.';

  @override
  String get prHiddenCommentOutdated =>
      'Komen ini telah ditandai sebagai usang.';

  @override
  String get prHiddenCommentResolved =>
      'Komen ini telah ditandai sebagai diselesaikan.';

  @override
  String get prHiddenCommentDuplicate =>
      'Komen ini telah ditandai sebagai pendua.';

  @override
  String get prHiddenCommentSpam => 'Komen ini telah ditandai sebagai spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Komen ini telah ditandai sebagai kualiti rendah.';

  @override
  String get prHiddenCommentOther =>
      'Komen ini telah ditandai sebagai tersembunyi.';

  @override
  String get prHiddenCommentShow => 'Tunjukkan komen';

  @override
  String get prHiddenCommentHide => 'Sembunyikan komen';

  @override
  String updatedAgo(String age) {
    return 'Dikemas kini $age';
  }

  @override
  String get checksPassing => 'Semakan lulus';

  @override
  String get checksRunning => 'Semakan berjalan';

  @override
  String get needsYourReview => 'Memerlukan semakan anda';

  @override
  String get checks => 'Semakan';

  @override
  String get noReviewersAssigned => 'Tiada penyemak ditugaskan';

  @override
  String get noAssignees => 'Tiada penerima tugasan';

  @override
  String get loadingEllipsis => 'Memuatkan…';

  @override
  String get loadingChecks => 'Memuatkan semakan…';

  @override
  String get noChecksYet => 'Belum ada semakan dijalankan';

  @override
  String get noChangesToReview => 'Tiada perubahan untuk disemak';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gagal',
      one: '1 gagal',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sedang berjalan',
      one: '1 sedang berjalan',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dilangkau',
      one: '1 dilangkau',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dibatalkan',
      one: '1 dibatalkan',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neutral',
      one: '1 neutral',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lulus',
      one: '1 lulus',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Buka semua semakan';

  @override
  String get prChecksFixWithAgent => 'Betulkan semua dengan ejen';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagi semakan gagal',
      one: '1 lagi semakan gagal',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Tamat masa';

  @override
  String get prCheckConclusionActionRequired => 'Tindakan diperlukan';

  @override
  String get prCheckRerun => 'Jalankan semula';

  @override
  String prCheckRerunNamed(String name) {
    return 'Jalankan semula $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Tidak dapat menjalankan semula $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Semakan ini tidak boleh dijalankan semula dari sini. Hanya kerja GitHub Actions yang gagal atau dibatalkan bagi commit terkini boleh dijalankan semula.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub tidak membenarkan larian semula. Anda perlu akses tulis kepada repositori, dan GitHub App perlu akses baca dan tulis kepada Actions.';

  @override
  String get showMore => 'Tunjuk lagi';

  @override
  String get showLess => 'Tunjuk kurang';

  @override
  String get backToPullRequests => 'Kembali ke pull request';

  @override
  String get pullRequestNotFound => 'Pull request tidak dijumpai';

  @override
  String get pullRequestNotFoundBody =>
      'Ia mungkin telah dicantum, ditutup atau dipindah.';

  @override
  String get couldntLoadPullRequest => 'Tidak dapat memuatkan pull request ini';

  @override
  String get showDetails => 'Tunjuk butiran';

  @override
  String get noDescriptionProvided => 'Tiada perihalan diberikan.';

  @override
  String get factsHint => 'Fakta akan muncul di sini semasa ejen anda belajar.';

  @override
  String get noFactsMatch => 'Tiada fakta sepadan dengan carian anda';

  @override
  String get memoryLoadError => 'Tidak dapat memuatkan memori';

  @override
  String get sortRecent => 'Terkini';

  @override
  String get sortConfidence => 'Keyakinan';

  @override
  String get confidenceTooltip =>
      'Seberapa pasti ejen bahawa fakta ini benar, dari 0 hingga 100%.';

  @override
  String get supersededTooltip =>
      'Fakta yang lebih baharu telah menggantikan yang ini.';

  @override
  String get domain => 'Domain';

  @override
  String get fitToView => 'Muatkan ke paparan';

  @override
  String get project => 'Projek';

  @override
  String get newProject => 'Projek baharu';

  @override
  String get editProject => 'Sunting projek';

  @override
  String get deleteProject => 'Padam projek';

  @override
  String get noProject => 'Tiada projek';

  @override
  String get allTickets => 'Semua tiket';

  @override
  String get projectNamePlaceholder => 'Nama projek';

  @override
  String get projectDescriptionPlaceholder => 'Perihalan (pilihan)';

  @override
  String get projectColorLabel => 'Warna';

  @override
  String get noProjectsYet => 'Belum ada projek';

  @override
  String get projectTicketsEmpty => 'Belum ada tiket dalam projek ini';

  @override
  String get createProject => 'Cipta projek';

  @override
  String projectProgress(int done, int total) {
    return '$done daripada $total selesai';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Padam \"$name\"? Tiketnya dikekalkan dan dibuang dari projek.';
  }

  @override
  String get projectStatusActive => 'Aktif';

  @override
  String get projectStatusCompleted => 'Selesai';

  @override
  String get projectStatusArchived => 'Diarkibkan';

  @override
  String get markProjectCompleted => 'Tanda selesai';

  @override
  String get markProjectActive => 'Tanda aktif';

  @override
  String get archiveProject => 'Arkibkan';

  @override
  String get restoreProject => 'Pulihkan';

  @override
  String get relations => 'Hubungan';

  @override
  String get relateTo => 'Kaitkan dengan';

  @override
  String get relationSubIssueOf => 'Sub-isu bagi…';

  @override
  String get relationParentOf => 'Induk bagi…';

  @override
  String get relationBlockedBy => 'Disekat oleh…';

  @override
  String get relationBlocking => 'Menyekat…';

  @override
  String get relationRelatedTo => 'Berkaitan dengan…';

  @override
  String get relationDuplicateOf => 'Pendua bagi…';

  @override
  String get relationGroupParent => 'Induk';

  @override
  String get relationGroupSubIssues => 'Sub-isu';

  @override
  String get relationGroupBlockedBy => 'Disekat oleh';

  @override
  String get relationGroupBlocking => 'Menyekat';

  @override
  String get relationGroupRelated => 'Berkaitan';

  @override
  String get relationGroupDuplicateOf => 'Pendua bagi';

  @override
  String get relationGroupDuplicatedBy => 'Diduakan oleh';

  @override
  String get copyId => 'Salin ID';

  @override
  String get ticketIdCopied => 'ID tiket disalin';

  @override
  String get searchTicketsHint => 'Cari tiket…';

  @override
  String get noMatchingTickets => 'Tiada tiket sepadan';

  @override
  String get clearAll => 'Kosongkan semua';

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
      other: '$repos repo',
      one: '1 repo',
    );
    return '$_temp0 menunggu semakan anda merentasi $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Namakan semula ruang kerja dan ubah tandanya — pilih satu di kiri untuk menyuntingnya.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repo',
      one: '1 repo',
      zero: 'Tiada repo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members ahli',
      one: '1 ahli',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Ahli';

  @override
  String get identity => 'Identiti';

  @override
  String get uploadImage => 'Muat naik imej';

  @override
  String get failedToSaveLogo =>
      'Gagal menyimpan imej logo. Pastikan apl boleh membaca fail yang dipilih.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG atau GIF sehingga 2 MB. Jika tidak, kami akan menggunakan inisial ruang kerja.';

  @override
  String get workspaceNameFieldHelp =>
      'Ditunjukkan dalam penukar, jejak roti dan pada setiap skrin.';

  @override
  String get dangerZone => 'Zon bahaya';

  @override
  String get deleteThisWorkspace => 'Padam ruang kerja ini';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Membuang $name secara kekal, sambungan repositorinya, ejen dan memori. Ini tidak boleh dibuat asal.';
  }

  @override
  String get discard => 'Buang';

  @override
  String discardChangesQuestion(String name) {
    return 'Buang perubahan yang belum disimpan pada $name?';
  }

  @override
  String get workspaceUpdated => 'Ruang kerja dikemas kini';

  @override
  String get editTitle => 'Sunting tajuk';

  @override
  String get editDescription => 'Sunting perihalan';

  @override
  String get addDescription => 'Tambah perihalan';

  @override
  String get prTitlePlaceholder => 'Tajuk';

  @override
  String get prBodyPlaceholder => 'Tinggalkan perihalan';

  @override
  String get write => 'Tulis';

  @override
  String get overview => 'Gambaran keseluruhan';

  @override
  String get noFilesChanged => 'Tiada fail diubah';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Pratonton';

  @override
  String get imageDiffModeTwoUp => 'Bersebelahan';

  @override
  String get imageDiffModeSwipe => 'Leret';

  @override
  String get imageDiffModeDifference => 'Perbezaan';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% berubah';
  }

  @override
  String get imageDiffPictures => 'Gambar';

  @override
  String get imageDiffSource => 'Sumber';

  @override
  String get imageDiffDeleted => 'Dipadam';

  @override
  String get imageDiffAdded => 'Ditambah';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'L: ${width}px | T: ${height}px';
  }

  @override
  String get outdated => 'Lapuk';

  @override
  String get outdatedComments => 'Komen lapuk';

  @override
  String outdatedCountLabel(int count) {
    return '$count lapuk';
  }

  @override
  String get prTemplateLabel => 'Templat';

  @override
  String get prTemplateDefault => 'Lalai';

  @override
  String get addReviewers => 'Tambah penyemak';

  @override
  String get reRequestReview => 'Minta semakan semula';

  @override
  String reRequestReviewFor(String label) {
    return 'Minta semakan semula daripada $label';
  }

  @override
  String get addAssignees => 'Tambah penerima tugasan';

  @override
  String get addLabels => 'Tambah label';

  @override
  String get searchLabels => 'Cari label…';

  @override
  String get noMatchingLabels => 'Tiada label yang sepadan';

  @override
  String removeLabel(String label) {
    return 'Alih keluar $label';
  }

  @override
  String get searchUsers => 'Cari orang…';

  @override
  String get searchReviewers => 'Cari orang dan pasukan…';

  @override
  String get usersSectionLabel => 'Orang';

  @override
  String get userStatusBusy => 'Sibuk';

  @override
  String get teamsSectionLabel => 'Pasukan';

  @override
  String get suggestedReviewers => 'Penyemak dicadangkan';

  @override
  String get noMatchingUsers => 'Tiada orang yang sepadan';

  @override
  String get noMatchingReviewers => 'Tiada padanan';

  @override
  String get requiredByCodeOwners => 'Diperlukan oleh pemilik kod';

  @override
  String get reviewRequestedWhenReady =>
      'Semakan diminta selepas ditanda sedia';

  @override
  String get codeOwnerOfFile => 'Anda pemilik kod fail ini';

  @override
  String get prFilterOwnedFilesOnly => 'Hanya fail yang saya pemilik kodnya';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'melalui $login';
  }

  @override
  String get team => 'Pasukan';

  @override
  String get markdownBold => 'Tebal';

  @override
  String get markdownItalic => 'Italik';

  @override
  String get markdownHeading => 'Tajuk';

  @override
  String get markdownBulletList => 'Senarai berbulet';

  @override
  String get markdownChecklist => 'Senarai semak';

  @override
  String get markdownCode => 'Kod';

  @override
  String get markdownLink => 'Pautan';

  @override
  String get markdownQuote => 'Petikan';

  @override
  String get markdownTabIndentHint =>
      'Tab menjorokkan di sini. Tekan Esc, kemudian Tab untuk beralih ke kawalan seterusnya.';

  @override
  String get messageAuthorYou => 'Anda';

  @override
  String systemMessageLabel(String content) {
    return 'Sistem: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Cuba semula muat naik $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Pilih $name';
  }

  @override
  String get linkPullRequest => 'Pautkan pull request';

  @override
  String get addRelation => 'Tambah hubungan';

  @override
  String get playbackPosition => 'Kedudukan main balik';

  @override
  String get prNewChangesRefreshDiff => 'Perubahan baharu — Muat semula diff';

  @override
  String get notificationsDeliverySchedule => 'Jadual penghantaran';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Cara pemberitahuan tidak mendesak dikelompokkan dan dihantar.';

  @override
  String get notificationsDeliveryRealtime => 'Masa nyata';

  @override
  String get notificationsDeliveryEvery2Hours => 'Setiap 2 jam';

  @override
  String get notificationsDeliveryDailyDigest => 'Ringkasan harian';

  @override
  String get notificationsQuietHours => 'Waktu senyap';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Pemberitahuan tidak mendesak disekat $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Pemberitahuan tidak mendesak dihantar pada bila-bila masa.';

  @override
  String get toolCalls => 'Panggilan alat';

  @override
  String get markdownSupported => 'Markdown disokong';

  @override
  String get markdownAttachImages => 'Klik untuk menambah imej';

  @override
  String failedToUpdateTitle(String error) {
    return 'Tidak dapat mengemas kini tajuk: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Tidak dapat mengemas kini perihalan: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Tidak dapat mengemas kini penyemak: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Tidak dapat mengemas kini penerima tugasan: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Tidak dapat mengemas kini label: $error';
  }

  @override
  String get discardChangesConfirm => 'Buang perubahan anda?';

  @override
  String get newPr => 'PR baharu';

  @override
  String get openPullRequest => 'Buka pull request';

  @override
  String get composePrSubtitle =>
      'Dari cawangan yang anda push — tiada ejen atau tiket terlibat';

  @override
  String get createAsDraft => 'Cipta sebagai draf';

  @override
  String get composePrPickBranches =>
      'Pilih cawangan asas dan banding untuk pratonton perubahan.';

  @override
  String get composePrNothingToCompare =>
      'Tiada perubahan antara cawangan ini.';

  @override
  String get repository => 'Repositori';

  @override
  String get baseBranchLabel => 'Asas';

  @override
  String get compareBranchLabel => 'Banding';

  @override
  String get selectBranch => 'Pilih cawangan';

  @override
  String get navMeetings => 'Mesyuarat';

  @override
  String get meetingsNoWorkspace =>
      'Pilih ruang kerja untuk melihat mesyuarat.';

  @override
  String get meetingsEmpty => 'Belum ada mesyuarat';

  @override
  String get meetingsEmptyHint =>
      'Rakam mesyuarat pertama anda — audio kekal pada peranti ini dan ejen menukarnya kepada nota, keputusan dan item tindakan.';

  @override
  String get meetingNotesHint =>
      'Catat nota pantas — ejen mengembangkannya selepas mesyuarat.';

  @override
  String get meetingSpeakerMe => 'Anda';

  @override
  String get meetingStatusRecording => 'Merakam';

  @override
  String get meetingStatusPaused => 'Dijeda';

  @override
  String get meetingStatusProcessing => 'Memproses';

  @override
  String get meetingStatusDone => 'Selesai';

  @override
  String get meetingStatusFailed => 'Gagal';

  @override
  String get meetingsSubtitle =>
      'Ditangkap dan ditranskrip pada peranti ini, kemudian diringkaskan oleh ejen.';

  @override
  String get meetingsRecordMeeting => 'Rakam mesyuarat';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sedang diproses',
      one: '1 sedang diproses',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Buka rakaman';

  @override
  String get meetingTemplateShort => 'Templat';

  @override
  String get meetingsFilterAll => 'Semua';

  @override
  String get meetingsFilterDone => 'Selesai';

  @override
  String get meetingsFilterProcessing => 'Memproses';

  @override
  String get meetingsSearchHint => 'Tapis mengikut tajuk, orang, apl…';

  @override
  String get meetingsBucketToday => 'Hari ini';

  @override
  String get meetingsBucketYesterday => 'Semalam';

  @override
  String get meetingsBucketEarlierThisWeek => 'Awal minggu ini';

  @override
  String get meetingsBucketLastWeek => 'Minggu lalu';

  @override
  String get meetingsBucketOlder => 'Lebih lama';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keputusan',
      one: '1 keputusan',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total item tindakan';
  }

  @override
  String get meetingsTranscribing => 'mentranskrip & meringkaskan…';

  @override
  String get meetingsOpenAction => 'Buka';

  @override
  String get meetingsStopProcessing => 'Henti';

  @override
  String get meetingsStillTranscribing =>
      'Masih mentranskrip — ringkasan muncul apabila ia selesai.';

  @override
  String get meetingsNoMatch => 'Tiada mesyuarat sepadan';

  @override
  String get meetingsNoMatchHint =>
      'Cuba penapis atau terma carian yang berbeza.';

  @override
  String get meetingBackAllMeetings => 'Semua mesyuarat';

  @override
  String get meetingReRunSummary => 'Jalankan semula ringkasan';

  @override
  String get meetingExport => 'Eksport';

  @override
  String get meetingAugmentingBanner =>
      'Memperkaya nota anda dari transkrip — mengekstrak keputusan dan item tindakan…';

  @override
  String get meetingTabNotes => 'Nota';

  @override
  String get meetingTabTranscript => 'Transkrip';

  @override
  String get meetingTabActionItems => 'Item tindakan';

  @override
  String get meetingTabDecisions => 'Keputusan';

  @override
  String get meetingNotesEnhancedToggle => 'Diperkaya';

  @override
  String get meetingNotesYoursToggle => 'Nota anda';

  @override
  String get meetingEnhancedByAgent => 'Diperkaya oleh ejen · dari transkrip';

  @override
  String get meetingEnhancedPending => 'Ejen masih mengerjakan ringkasan ini.';

  @override
  String get meetingNotesEmpty => 'Belum ada nota diperkaya.';

  @override
  String get meetingNotesSavedLocally => 'Disimpan secara setempat';

  @override
  String get meetingNotesSaving => 'Menyimpan…';

  @override
  String get meetingViewFullTranscript => 'Lihat transkrip penuh';

  @override
  String get meetingTranscriptSearchHint => 'Cari transkrip…';

  @override
  String get meetingSpeakerEveryone => 'Semua orang';

  @override
  String get meetingSpeakerOthers => 'Lain-lain';

  @override
  String get meetingTranscriptEmpty => 'Belum ada transkrip.';

  @override
  String get meetingActionItemsEmpty => 'Tiada item tindakan diekstrak.';

  @override
  String get meetingActionItemFrom => 'dari mesyuarat ini';

  @override
  String get meetingCreateTicket => 'Cipta tiket';

  @override
  String meetingTicketCreated(String key) {
    return 'Tiket $key dicipta dan dihantar.';
  }

  @override
  String get meetingTicketFailed => 'Tidak dapat mencipta tiket.';

  @override
  String get meetingDecisionsEmpty => 'Tiada keputusan dilog.';

  @override
  String get meetingEditTitle => 'Sunting tajuk';

  @override
  String get meetingTitleLabel => 'Tajuk';

  @override
  String get meetingAddActionItem => 'Tambah item tindakan';

  @override
  String get meetingEditActionItem => 'Sunting item tindakan';

  @override
  String get meetingDeleteActionItem => 'Padam item tindakan';

  @override
  String get meetingActionItemContentLabel => 'Item tindakan';

  @override
  String get meetingActionItemContentHint => 'Apa yang perlu berlaku?';

  @override
  String get meetingActionItemOwnerLabel => 'Pemilik';

  @override
  String get meetingActionItemOwnerHint =>
      'Siapa yang bertanggungjawab? (pilihan)';

  @override
  String get meetingAddDecision => 'Tambah keputusan';

  @override
  String get meetingEditDecision => 'Sunting keputusan';

  @override
  String get meetingDeleteDecision => 'Padam keputusan';

  @override
  String get meetingDecisionContentLabel => 'Keputusan';

  @override
  String get meetingDecisionContentHint => 'Apa yang diputuskan?';

  @override
  String get meetingReRunStarted =>
      'Menjalankan semula peringkas pada transkrip…';

  @override
  String get meetingReRunNoTranscript =>
      'Belum ada transkrip untuk diringkaskan.';

  @override
  String get meetingNotesEmptyDescription =>
      'Jana daripada transkrip, atau tulis sendiri.';

  @override
  String get meetingNotesGenerate => 'Jana nota';

  @override
  String get meetingNotesWriteOwn => 'Tulis sendiri';

  @override
  String get meetingNothingTranscribed =>
      'Tiada apa-apa yang ditranskripsikan.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Tiada transkrip untuk diringkaskan, tetapi anda masih boleh menyimpan nota sendiri.';

  @override
  String get meetingOverviewSpeakers => 'Penutur';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Masa bercakap setiap penutur dipaparkan sebaik sahaja ada transkrip.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count lagi';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share masa bercakap, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Semua item tindakan telah selesai.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Lihat semua ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Nota disalin ke papan keratan sebagai Markdown.';

  @override
  String get meetingExportSaved => 'Mesyuarat dieksport.';

  @override
  String meetingExportFailed(String error) {
    return 'Eksport gagal: $error';
  }

  @override
  String get meetingExportNothing => 'Belum ada apa untuk dieksport.';

  @override
  String get meetingPlaybackPlay => 'Main';

  @override
  String get meetingPlaybackPause => 'Jeda';

  @override
  String get meetingPlaybackUnavailable =>
      'Main balik audio tidak tersedia pada peranti ini.';

  @override
  String get meetingDetectedTitle => 'Mesyuarat dikesan';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Nampaknya \"$label\" sedang berlangsung. Rakamnya?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Nampaknya mesyuarat sedang berlangsung. Rakamnya?';

  @override
  String get meetingDetectedDismiss => 'Tolak';

  @override
  String get meetingAutoStopTitle =>
      'Mesyuarat ini nampaknya sudah tamat. Henti rakaman?';

  @override
  String get meetingAutoStopStop => 'Henti';

  @override
  String get meetingAutoStopKeep => 'Teruskan merakam';

  @override
  String get meetingAutoDetect => 'Kesan mesyuarat secara automatik';

  @override
  String get meetingAutoDetectDescription =>
      'Pantau kalendar dan apl persidangan dan tawarkan untuk merakam apabila mesyuarat bermula.';

  @override
  String get meetingsRecordingCrumb => 'Merakam…';

  @override
  String get meetingRecordTitleHint => 'Tajuk mesyuarat';

  @override
  String get meetingRecordTappingLabel => 'Mengetuk:';

  @override
  String get meetingRecordMic => 'Mikrofon';

  @override
  String get meetingRecordSystemAudio => 'Audio sistem';

  @override
  String get meetingRecordPause => 'Jeda';

  @override
  String get meetingRecordResume => 'Sambung';

  @override
  String get meetingRecordStop => 'Henti & ringkaskan';

  @override
  String get meetingRecordYourNotes => 'Nota anda';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Taip semasa anda mendengar. Beberapa serpihan sudah cukup — selepas anda berhenti, ejen mengembangkannya menggunakan transkrip.';

  @override
  String get meetingRecordLiveTranscript => 'Transkrip langsung';

  @override
  String get meetingRecordDecoding => 'menyahkod pada peranti';

  @override
  String get meetingRecordListening =>
      'Mendengar… pertuturan muncul di sini dalam satu atau dua saat, ditandai Anda / Lain-lain.';

  @override
  String get meetingRecordPausedHint =>
      'Dijeda — audio diabaikan sehingga anda sambung semula.';

  @override
  String get meetingRecordNotActive => 'Tiada rakaman aktif.';

  @override
  String get meetingHudRecording => 'merakam';

  @override
  String get meetingHudPaused => 'dijeda';

  @override
  String get meetingHudOpen => 'Buka';

  @override
  String get meetingHudStop => 'Henti';

  @override
  String get meetingToolbarPopOut => 'Keluarkan';

  @override
  String get meetingToolbarHoldToStop => 'Tahan untuk henti rakaman';

  @override
  String get meetingToolbarSemanticLabel => 'Bar alat rakaman mesyuarat';

  @override
  String get orchestrate => 'Orkestrakan';

  @override
  String get messageFailed => 'Larian gagal';

  @override
  String get turnLimitReached =>
      'Berhenti pada had giliran — balas untuk meneruskan';

  @override
  String get retried => 'Dicuba semula';

  @override
  String replyingTo(String name) {
    return 'membalas $name';
  }

  @override
  String get transcriptThinking => 'Berfikir…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Berfikir selama $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Membuat suntingan…';

  @override
  String get transcriptStatusReadingFiles => 'Membaca fail…';

  @override
  String get transcriptStatusSearching => 'Mencari pangkalan kod…';

  @override
  String get transcriptStatusRunningCommands => 'Menjalankan perintah…';

  @override
  String get transcriptStatusResponding => 'Membalas…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Menjalankan $tool…';
  }

  @override
  String get transcriptInput => 'Input';

  @override
  String get transcriptOutput => 'Output';

  @override
  String get transcriptErrorLabel => 'Ralat';

  @override
  String get transcriptSandboxBlocked => 'Kotak pasir menyekat tindakan';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Tunjuk output penuh (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Tunjuk semua $count baris';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Menunjukkan $count baris pertama';
  }

  @override
  String get transcriptGrepNoMatches => 'Tiada padanan';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches padanan',
      one: '1 padanan',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files fail',
      one: '1 fail',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Orang $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Namakan semula penutur';

  @override
  String get meetingRenameSpeakerTitle => 'Namakan semula penutur';

  @override
  String get meetingSpeakerNameLabel => 'Nama';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Dari tetamu jemputan mesyuarat ini';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Terapkan pada semua blok dari penutur ini';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Apabila dimatikan, hanya baris yang dipilih dinamakan semula.';

  @override
  String get meetingLinkEvent => 'Pautkan ke acara';

  @override
  String get meetingChangeEvent => 'Tukar acara';

  @override
  String get meetingLinkEventTitle => 'Pautkan ke acara kalendar';

  @override
  String get meetingLinkEventSearchHint => 'Cari acara';

  @override
  String get meetingLinkEventEmpty => 'Tiada acara kalendar berdekatan';

  @override
  String get meetingUnlinkEvent => 'Buang pautan';

  @override
  String get calendarLinkExistingMeeting => 'Pautkan ke mesyuarat sedia ada';

  @override
  String get calendarLinkMeetingTitle => 'Pautkan mesyuarat';

  @override
  String get calendarLinkMeetingSearchHint => 'Cari mesyuarat';

  @override
  String get calendarLinkMeetingEmpty => 'Tiada mesyuarat untuk dipautkan';

  @override
  String get meetingRenameSpeakerFailed =>
      'Tidak dapat menamakan semula penutur';

  @override
  String get calendarLinkUpdateFailed =>
      'Tidak dapat mengemas kini pautan kalendar';

  @override
  String get rename => 'Namakan semula';

  @override
  String get notNow => 'Bukan sekarang';

  @override
  String get meetingSaveVoiceProfileTitle => 'Simpan profil suara?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Kenali $name secara automatik dalam mesyuarat akan datang dengan menyimpan cap suara mereka.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Profil suara disimpan untuk $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Tidak dapat menyimpan profil suara';

  @override
  String get voiceProfilesSection => 'Profil suara';

  @override
  String get voiceProfilesDescription =>
      'Suara yang disimpan dikenali secara automatik dalam mesyuarat akan datang.';

  @override
  String get voiceProfilesEmpty =>
      'Belum ada suara disimpan. Namakan penutur dalam transkrip mesyuarat, kemudian pilih \"Simpan profil suara\".';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sampel',
      one: '1 sampel',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Namakan semula profil suara';

  @override
  String get deleteVoiceProfileTitle => 'Padam profil suara?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Berhenti mengenali $name? Cap suara yang disimpan dibuang. Nama yang sudah digunakan dalam mesyuarat lalu dikekalkan.';
  }

  @override
  String get connectedLabel => 'Disambungkan';

  @override
  String get ideTabGeneral => 'Umum';

  @override
  String get ideTabExplorer => 'Penjelajah';

  @override
  String get ideTabSourceControl => 'Kawalan sumber';

  @override
  String get generalSectionTodos => 'Tugasan';

  @override
  String get generalSectionGoals => 'Matlamat';

  @override
  String get goalRunStatusActive => 'Aktif';

  @override
  String get goalRunStatusPaused => 'Dijeda';

  @override
  String get goalRunStatusCompleted => 'Selesai';

  @override
  String get goalRunStatusFailed => 'Gagal';

  @override
  String get goalRunStatusCancelled => 'Dibatalkan';

  @override
  String get goalRunStatusBudgetExhausted => 'Bajet habis';

  @override
  String get goalRunPause => 'Jeda matlamat';

  @override
  String get goalRunResume => 'Sambung matlamat';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Sambung · naikkan had kepada $cap';
  }

  @override
  String get goalRunStop => 'Henti matlamat';

  @override
  String get generalSectionAgents => 'Ejen';

  @override
  String get generalSectionTerminals => 'Terminal';

  @override
  String get generalTodosEmpty => 'Belum ada tugasan';

  @override
  String agentsPanelStopChild(String title) {
    return 'Henti $title';
  }

  @override
  String get agentMessageKindQuestion => 'Soalan';

  @override
  String get agentMessageKindAnswer => 'Jawapan';

  @override
  String get agentMessageKindProgress => 'Kemajuan';

  @override
  String get agentMessageKindReport => 'Laporan';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Mesej daripada $from kepada $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Buka $title';
  }

  @override
  String get generalTerminalsEmpty => 'Tiada terminal terbuka';

  @override
  String get generalSectionBrowsers => 'Penyemak imbas';

  @override
  String get generalSectionComputers => 'Komputer';

  @override
  String get generalBrowsersEmpty => 'Tiada penyemak imbas terbuka';

  @override
  String get generalComputersEmpty => 'Tiada komputer terbuka';

  @override
  String get generalSectionPhones => 'Telefon';

  @override
  String get generalPhonesEmpty => 'Tiada telefon terbuka';

  @override
  String get pauseAgent => 'Jeda ejen';

  @override
  String get resumeAgent => 'Sambung ejen';

  @override
  String get agentCannotPause =>
      'Ejen ini tidak dapat dijeda — hentikannya sebaliknya.';

  @override
  String get goalClear => 'Kosongkan matlamat';

  @override
  String get undoLabelGoalClear => 'kosongkan matlamat';

  @override
  String get todoStatusPending => 'Belum dimulakan';

  @override
  String get todoStatusInProgress => 'Sedang berjalan';

  @override
  String get todoStatusCompleted => 'Selesai';

  @override
  String get reorderTodo => 'Susun semula tugasan';

  @override
  String get focusTerminal => 'Fokus terminal';

  @override
  String get focusMachine => 'Fokus mesin';

  @override
  String get focusBrowser => 'Fokus penyemak imbas';

  @override
  String get todoEditorTitle => 'Sunting tugasan';

  @override
  String get todoEditorHint =>
      'Satu item setiap baris. Gunakan - [ ] untuk tertunda, - [~] untuk sedang berjalan, - [x] untuk selesai.';

  @override
  String get todoNeedsText => 'Tambah teks selepas perintah';

  @override
  String get todoNotFound => 'Tiada tugasan yang sepadan';

  @override
  String get todoCleared => 'Senarai tugasan dikosongkan';

  @override
  String get todoNothingToCopy => 'Tiada apa untuk disalin';

  @override
  String todoAdded(String content) {
    return 'Ditambah \"$content\"';
  }

  @override
  String todoStarted(String content) {
    return 'Dimulakan \"$content\"';
  }

  @override
  String todoCompleted(String content) {
    return 'Diselesaikan \"$content\"';
  }

  @override
  String todoRemoved(String content) {
    return 'Dibuang \"$content\"';
  }

  @override
  String todoCopied(int count) {
    return '$count item disalin';
  }

  @override
  String todoImported(int count) {
    return '$count item diimport';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Perintah tugasan tidak diketahui \"$name\"';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Tutup tab';

  @override
  String get ideReopenClosedTab => 'Buka semula tab yang ditutup';

  @override
  String get ideSplitEditor => 'Pisahkan editor';

  @override
  String get ideSplitRight => 'Pisah ke kanan';

  @override
  String get ideSplitDown => 'Pisah ke bawah';

  @override
  String get ideSplitLeft => 'Pisah ke kiri';

  @override
  String get ideSplitUp => 'Pisah ke atas';

  @override
  String get ideCloseGroup => 'Tutup kumpulan';

  @override
  String get ideCloseOthers => 'Tutup yang lain';

  @override
  String get ideCloseToRight => 'Tutup ke kanan';

  @override
  String get ideCloseSaved => 'Tutup yang disimpan';

  @override
  String get ideCloseAll => 'Tutup semua';

  @override
  String get ideSplit => 'Pisah';

  @override
  String get ideToggleSidebar => 'Togol bar sisi';

  @override
  String get ideNewTab => 'Buka editor';

  @override
  String get ideNewTabMenu => 'Tab baharu';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Semak kod ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Kembalikan perubahan';

  @override
  String get ideRevertUntracked =>
      'Fail tidak dijejak tidak dapat dikembalikan';

  @override
  String get ideRevertFailed =>
      'Tidak dapat mengembalikan fail. Worktree perbualan mungkin tidak tersedia.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail',
      one: '1 fail',
    );
    return '$_temp0 tidak dapat dikembalikan (tidak dijejak).';
  }

  @override
  String get ideSearchMatchCase => 'Padankan huruf';

  @override
  String get ideSearchWholeWord => 'Perkataan penuh';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Penapis carian';

  @override
  String get ideSearchFilesToInclude => 'Fail untuk disertakan';

  @override
  String get ideSearchFilesToExclude => 'Fail untuk dikecualikan';

  @override
  String get ideNoOpenTabs => 'Tiada tab terbuka — gunakan + untuk membuka';

  @override
  String get ideBrowserAddressHint => 'Masukkan alamat atau cari';

  @override
  String get ideSimpleWebBrowser => 'Penyemak imbas web ringkas';

  @override
  String get ideWebBrowser => 'Penyemak imbas web';

  @override
  String get ideBrowserEnterUrl =>
      'Masukkan URL dalam bar alamat untuk mula menyemak imbas';

  @override
  String get ideCodeServer => 'Editor';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Simpan perubahan pada $fileName?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Perubahan anda akan hilang jika anda tidak menyimpannya.';

  @override
  String get ideDontSave => 'Jangan simpan';

  @override
  String get editorAutoSave => 'Simpan automatik';

  @override
  String get editorAutoSaveDescription =>
      'Simpan perubahan secara automatik dalam editor terbenam.';

  @override
  String get editorAutoSaveOff => 'Mati';

  @override
  String get editorAutoSaveAfterDelay => 'Selepas kelewatan';

  @override
  String get editorAutoSaveOnFocusChange => 'Apabila fokus berubah';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server tidak tersedia pada pelayan ini';

  @override
  String get ideCodeServerUnavailableHint =>
      'Pasang code-server (coder/code-server) pada hos pelayan, kemudian buka semula editor.';

  @override
  String get ideCodeServerInstalling => 'Menyediakan editor…';

  @override
  String get ideCodeServerOpenInBrowser => 'Buka editor dalam penyemak imbas';

  @override
  String get ideCodeServerError => 'Tidak dapat membuka editor';

  @override
  String get paneSuspendedCaption =>
      'Digantung untuk menjimatkan sumber — ia dimuat semula apabila difokuskan';

  @override
  String get ideFolderLoadFailed => 'Tidak dapat memuatkan folder ini';

  @override
  String get ideFileSearchFailed => 'Tidak dapat mencari fail';

  @override
  String get ideSearchInFiles => 'Cari dalam fail';

  @override
  String get ideNoContentMatches => 'Tiada padanan';

  @override
  String get ideSourceControlCreatePr => 'Cipta pull request';

  @override
  String get ideSourceControlNoChanges => 'Tiada perubahan';

  @override
  String get noReposInConversation => 'Tiada repositori dalam perbualan ini';

  @override
  String get ideSourceControlNoSpace =>
      'Buka perbualan untuk melihat perubahannya';

  @override
  String get ideFileLoading => 'Memuatkan…';

  @override
  String get ideFileBinary => 'Fail binari';

  @override
  String get mcpApprovalMode => 'Kelulusan alat';

  @override
  String get mcpApprovalModeDescription =>
      'Tindakan mana bagi alat Control Center sendiri, yang dipanggil melalui titik akhir MCP atau oleh ejennya, berjalan tanpa bertanya. Bacaan sentiasa dibenarkan; peringkat lebih tinggi meminta. Pelayan dalam larian mengikut dasar tindakan larian itu.';

  @override
  String get mcpApprovalAlwaysAsk => 'Sentiasa tanya';

  @override
  String get mcpApprovalWrite => 'Luluskan tulis secara automatik';

  @override
  String get mcpApprovalYolo => 'Luluskan semua secara automatik';

  @override
  String get mcpReconnect => 'Sambung semula';

  @override
  String get mcpStatusConnected => 'Disambungkan';

  @override
  String get mcpStatusConnecting => 'Menyambung…';

  @override
  String get mcpStatusNeedsAuth => 'Memerlukan kebenaran';

  @override
  String get mcpStatusFailed => 'Gagal';

  @override
  String get mcpStatusCircuitOpen => 'Dijeda';

  @override
  String get mcpStatusDisabled => 'Dilumpuhkan';

  @override
  String get providersAndModels => 'Penyedia & model';

  @override
  String get providersAndModelsDescription =>
      'Senaraikan setiap penyedia yang ejen terbina boleh gunakan — tetapkan kunci API atau log masuk dengan penyemak imbas anda, lihat model dan harga setiap penyedia yang disambungkan dan kawal penyedia mana yang ruang kerja ini boleh gunakan.';

  @override
  String get syncNow => 'Segerak sekarang';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Segerak selesai — $applied diterapkan, $failed gagal';
  }

  @override
  String syncNowFailed(String error) {
    return 'Segerak gagal: $error';
  }

  @override
  String get denied => 'Ditolak';

  @override
  String get allowed => 'Dibenarkan';

  @override
  String allowProviderSemantic(String provider) {
    return 'Benarkan $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Didayakan melalui $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output setiap 1M';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens konteks';
  }

  @override
  String get subscriptionUsage => 'Penggunaan langganan';

  @override
  String get subscriptionUsageUnavailable => 'Tidak tersedia';

  @override
  String get subscriptionUsageExhausted => 'Kuota habis';

  @override
  String get subscriptionUsageSignInRequired => 'Log masuk semula';

  @override
  String get subscriptionUsageSignInExpired =>
      'Log masuk luput, diperbaharui pada larian seterusnya';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% digunakan';
  }

  @override
  String resetsIn(String duration) {
    return 'Ditetapkan semula dalam $duration';
  }

  @override
  String get feedbackHelpful => 'Ini membantu';

  @override
  String get feedbackNotHelpful => 'Ini tidak membantu';

  @override
  String get modeAgent => 'Ejen';

  @override
  String get modePlan => 'Rancang';

  @override
  String get modeReview => 'Semak';

  @override
  String get modeOrchestrate => 'Orkestrakan';

  @override
  String get modeAgentDescription =>
      'Mengerjakan tugas itu sendiri: membaca, menyunting fail dan menjalankan arahan.';

  @override
  String get modePlanDescription =>
      'Membaca dan mencadangkan rancangan untuk anda luluskan. Tidak mengubah apa-apa sehingga anda berbuat demikian.';

  @override
  String get modeReviewDescription =>
      'Menyemak kerja dan melaporkan penemuan. Tidak mengubah apa-apa.';

  @override
  String get modeOrchestrateDescription =>
      'Menyerahkan kerja kepada perbualan anak dan menyeliakannya. Ia tidak boleh menyunting fail atau menjalankan arahan sendiri.';

  @override
  String get editorTheme => 'Tema editor';

  @override
  String get editorThemeDescription =>
      'Import tema warna VS Code supaya diff dan editor terbenam sepadan dengan IDE anda.';

  @override
  String get editorThemePasteHint =>
      'Tampal kandungan fail JSON tema warna VS Code';

  @override
  String get editorThemeImported => 'Tema diimport';

  @override
  String get editorThemeInvalid =>
      'Itu tidak kelihatan seperti tema VS Code yang sah';

  @override
  String get importTheme => 'Import tema';

  @override
  String get clearTheme => 'Kosongkan tema';

  @override
  String get openInDiffViewer => 'Buka dalam pemapar diff';

  @override
  String get shellCommand => 'Perintah';

  @override
  String get shellOutput => 'Output';

  @override
  String get revertToHere => 'Kembalikan ke sini';

  @override
  String get revertConfirmBody =>
      'Sembunyikan mesej selepas titik ini dan undurkan perubahan fail ejen ke giliran ini? Anda boleh buat asal ini.';

  @override
  String get revert => 'Kembalikan';

  @override
  String get revertedToHere => 'Dikembalikan ke sini';

  @override
  String get nothingToRevert => 'Tiada apa untuk dikembalikan';

  @override
  String get undoRevert => 'Buat asal pengembalian';

  @override
  String get revertUndone => 'Pengembalian dibuat asal';

  @override
  String get systemBehavior => 'Tingkah laku sistem';

  @override
  String get keepAwakeTitle => 'Kekalkan komputer terjaga semasa ejen berjalan';

  @override
  String get keepAwakeOnSubtitle =>
      'Komputer tidak akan tidur semasa ejen sedang bekerja';

  @override
  String get keepAwakeOffSubtitle =>
      'Komputer mungkin tidur walaupun ejen sedang bekerja';

  @override
  String get spaces => 'Ruang';

  @override
  String get spacesHomeDescription =>
      'Pilih ruang dari senarai, atau mulakan yang baharu.';

  @override
  String get noSpacesYet => 'Belum ada ruang';

  @override
  String get newSpace => 'Ruang baharu';

  @override
  String get spaceName => 'Nama ruang';

  @override
  String get spaceReposHint => 'Repo untuk disertakan';

  @override
  String get newSpaceFolder => 'Folder baharu';

  @override
  String get folderName => 'Nama folder';

  @override
  String get spaceFolderNone => 'Tiada folder';

  @override
  String get spaceFolderField => 'Folder';

  @override
  String get renameSpaceFolder => 'Namakan semula folder';

  @override
  String get deleteSpaceFolder => 'Padam folder';

  @override
  String get moveSpaceToFolder => 'Alihkan ke folder';

  @override
  String get removeSpaceFromFolder => 'Alih keluar daripada folder';

  @override
  String get spaceFolderActions => 'Tindakan folder';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Memadam ruang secara kekal akan mengalih keluar mesej dan direktori kerja ruang itu untuk semua orang. Tindakan ini tidak boleh dibuat asal.';

  @override
  String get deleteSpacesInFolder =>
      'Padam secara kekal ruang dalam folder ini';

  @override
  String get deleteFolderAndSpaces => 'Padam folder dan ruang';

  @override
  String get keepSpacesInFolder =>
      'Jika tidak, ruang akan kekal di luar folder.';

  @override
  String get noSpaceFoldersYet => 'Belum ada folder';

  @override
  String get spaceFolderPin => 'Sematkan folder';

  @override
  String get spaceFolderUnpin => 'Nyahsematkan folder';

  @override
  String get spaceFolderCustomize => 'Sesuaikan…';

  @override
  String get spaceFolderCustomizeTitle => 'Sesuaikan folder';

  @override
  String get spaceFolderIconKindIcon => 'Ikon';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogram';

  @override
  String get spaceFolderEmojiHint => 'Taip atau tampal emoji';

  @override
  String get spaceFolderMonogramHint => 'Satu hingga tiga huruf';

  @override
  String get spaceFolderRemoveIcon => 'Alih keluar ikon';

  @override
  String get spaceFolderNoIconsMatch => 'Tiada ikon yang sepadan';

  @override
  String get spaceFolderColor => 'Warna';

  @override
  String get spaceFolderColorNeutral => 'Lalai';

  @override
  String get spaceFolderColorRed => 'Merah';

  @override
  String get spaceFolderColorOrange => 'Oren';

  @override
  String get spaceFolderColorAmber => 'Kuning ambar';

  @override
  String get spaceFolderColorGreen => 'Hijau';

  @override
  String get spaceFolderColorTeal => 'Hijau kebiruan';

  @override
  String get spaceFolderColorBlue => 'Biru';

  @override
  String get spaceFolderColorPurple => 'Ungu';

  @override
  String get spaceFolderColorPink => 'Merah jambu';

  @override
  String get spaceFolderPinnedTooltip => 'Disematkan';

  @override
  String get spaceFolderSharedTooltip => 'Dikongsi';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Kongsi \"$name\"';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Persendirian sehingga anda berkongsinya. Orang yang anda kongsikan boleh membuka ruang di dalamnya, setakat yang dibenarkan oleh akses repositori mereka.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Semua orang dalam ruang kerja ini dapat melihat folder ini';

  @override
  String get spaceFolderShareAddPerson => 'Tambah orang';

  @override
  String get spaceFolderShareRole => 'Peranan';

  @override
  String get sidebarMoveUp => 'Alih ke atas';

  @override
  String get sidebarMoveDown => 'Alih ke bawah';

  @override
  String get spaceSortTooltip => 'Isih ruang';

  @override
  String get spaceSortSection => 'Isih mengikut';

  @override
  String get spaceSortLastUserMessage => 'Mesej pengguna terakhir';

  @override
  String get spaceSortCreatedAt => 'Dicipta pada';

  @override
  String get spaceSortManual => 'Secara manual';

  @override
  String get spaceFolderDenied => 'Anda tidak boleh menukar folder ini.';

  @override
  String get spaceFolderLocked =>
      'Hanya orang yang boleh mengedit folder ini, atau berkongsi ruang, boleh mengalihkannya keluar.';

  @override
  String get spaceFolderNeedsShare =>
      'Mengalihkan ruang ini akan mengubah siapa yang boleh membacanya. Hanya orang yang boleh berkongsi ruang ini boleh berbuat demikian.';

  @override
  String get spaceFolderActionFailed => 'Tidak dapat mengemas kini folder.';

  @override
  String get ideSourceControl => 'Kawalan sumber';

  @override
  String get stagedChanges => 'Perubahan disediakan';

  @override
  String get changes => 'Perubahan';

  @override
  String get stageFile => 'Sediakan';

  @override
  String get unstageFile => 'Nyahsediakan';

  @override
  String get stageAll => 'Sediakan semua perubahan';

  @override
  String get unstageAll => 'Nyahsediakan semua';

  @override
  String get stageChangesToCommit => 'Sediakan perubahan untuk commit';

  @override
  String get syncToPrHead => 'Pull commit PR terkini';

  @override
  String get syncedToPrHead => 'Disegerakkan ke commit PR terkini';

  @override
  String get syncPrHeadDirty =>
      'Commit atau buang perubahan anda sebelum menyegerakkan';

  @override
  String get syncPrHeadFailed => 'Tidak dapat menyegerakkan ke kepala PR';

  @override
  String get spaceLabel => 'Ruang';

  @override
  String get keybindingNewSpace => 'Ruang baharu';

  @override
  String get jumpToLatest => 'Lompat ke terkini';

  @override
  String get streaming => 'Menstrim';

  @override
  String get newMessages => 'Baharu';

  @override
  String get copyLink => 'Salin pautan';

  @override
  String get linkCopied => 'Pautan disalin';

  @override
  String get agentResponding => 'Ejen membalas';

  @override
  String get agentFinished => 'Ejen selesai';

  @override
  String get providerSignOut => 'Log keluar';

  @override
  String get providerWaitingForDeviceCode =>
      'Menunggu anda mengesahkan kod dalam penyemak imbas…';

  @override
  String get providerDeviceCodeHint =>
      'Pastikan kod ini sepadan dengan yang ditunjukkan dalam penyemak imbas, kemudian luluskan.';

  @override
  String get providerPlanUsageLoading => 'Menyemak penggunaan pelan…';

  @override
  String get providerPlanUsageUnavailable =>
      'Pelan ini tidak melaporkan penggunaan.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Buang kunci API $provider?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Kunci yang disimpan dipadam dan tidak dapat ditunjukkan lagi. Ejen yang menggunakan model $provider berhenti bekerja sehingga anda menampal yang baharu.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Buang $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'Penyedia $provider dan kunci yang disimpan dipadam. Ejen yang dipinkan kepada modelnya berhenti bekerja.';
  }

  @override
  String get providerApiKeyHint => 'Tampal kunci API';

  @override
  String get providerApiKeyStoredHint =>
      'Tampal kunci API lain untuk menambahnya';

  @override
  String get providerAddAnotherAccount => 'Tambah akaun lain';

  @override
  String get providerActiveBadge => 'Aktif';

  @override
  String get providerSignInExpired => 'Log masuk luput';

  @override
  String get providerOauthAccountFallback => 'Akaun OAuth';

  @override
  String get providerApiKeyFallback => 'Kunci API';

  @override
  String get providerRemoveCredentialConfirmTitle => 'Buang kelayakan ini?';

  @override
  String get providerSignOutAccountConfirmTitle =>
      'Log keluar daripada akaun ini?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Ejen yang menggunakan $provider jatuh kepada kunci dan akaun lain. Jika tiada yang tinggal, mereka berhenti sehingga anda menambah satu.';
  }

  @override
  String get providerBaseUrlHint => 'URL asas (pilihan)';

  @override
  String get addProvider => 'Tambah penyedia';

  @override
  String get noCustomProviders => 'Belum ada penyedia tersuai.';

  @override
  String get providerNameLabel => 'Nama';

  @override
  String get apiTypeLabel => 'Jenis API';

  @override
  String get providerBaseUrlLabel => 'URL asas';

  @override
  String get providerApiKeyOptionalHint => 'Kunci API (pilihan)';

  @override
  String get dialectOpenAiCompatible => 'Serasi OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Serasi Anthropic';

  @override
  String get removeProviderTooltip => 'Buang penyedia';

  @override
  String get providerLogInWithBrowser => 'Log masuk dengan penyemak imbas';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Log masuk ke $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Log masuk gagal: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Menunggu anda memberikan kebenaran dalam penyemak imbas…';

  @override
  String get providerPasteCodeHint =>
      'Atau tampal kod dari penyemak imbas anda';

  @override
  String get providerCompleteLogin => 'Selesai';

  @override
  String get providerConnectedApiKey => 'Disambungkan melalui kunci API';

  @override
  String get providerConnectedOauth => 'Disambungkan';

  @override
  String providerConnectedAccount(String account) {
    return 'Disambungkan · $account';
  }

  @override
  String get providerLocalReady => 'Setempat · sedia';

  @override
  String get providerNotConnected => 'Tidak disambungkan';

  @override
  String get preparingWorkspace => 'Menyediakan ruang kerja…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Menjalankan tugas worktree untuk $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Mengklon $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Menyemak keluar pull request dalam $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Menyediakan ejen $agent…';
  }

  @override
  String get workspacePrepFailed => 'Persediaan ruang kerja gagal';

  @override
  String get workspacePrepStopped => 'Persediaan ruang kerja dihentikan';

  @override
  String get stopWorkspacePrep => 'Henti menyediakan';

  @override
  String get stopWorkspacePrepTooltip => 'Henti menyediakan ruang kerja ini';

  @override
  String get stopWorkspacePrepConfirm =>
      'Henti menyediakan ruang kerja ini? Klon yang sedang berjalan dibuang — anda boleh memulakannya lagi dari sini.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count mesej akan dihantar apabila sedia';
  }

  @override
  String get membersNav => 'Ahli';

  @override
  String get membersSettingsDescription =>
      'Orang dengan akses ke ruang kerja ini: senarai, jemputan dan jejak audit';

  @override
  String get memberRosterLabel => 'Senarai ahli';

  @override
  String get memberRepoAccessAction => 'Akses repo';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Akses repo untuk $name';
  }

  @override
  String get roleOwner => 'Pemilik';

  @override
  String get roleAdmin => 'Pentadbir';

  @override
  String get roleMember => 'Ahli';

  @override
  String get roleViewer => 'Pemapar';

  @override
  String get roleGuest => 'Tetamu';

  @override
  String get removeMemberTitle => 'Buang ahli';

  @override
  String removeMemberConfirm(String name) {
    return 'Buang $name dari ruang kerja ini? Mereka segera kehilangan akses.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name ialah satu-satunya pemilik $count dokumen. Pilih siapa yang akan mengambil alih dokumen-dokumen ini.',
      one:
          '$name ialah satu-satunya pemilik 1 dokumen. Pilih siapa yang akan mengambil alihnya.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Pemilik baharu';

  @override
  String get removeMemberCheckFailed =>
      'Tidak dapat menyemak dokumen yang dimiliki ahli ini.';

  @override
  String get transferOwnershipAction => 'Pindahkan pemilikan';

  @override
  String get transferOwnershipTitle => 'Pindahkan pemilikan';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Jadikan $name pemilik ruang kerja ini? Anda menjadi pentadbir. Hanya pemilik boleh memadam ruang kerja atau mengubah peranan pentadbir lain.';
  }

  @override
  String get transferOwnershipCta => 'Pindahkan';

  @override
  String get auditTrailLabel => 'Jejak audit kebenaran';

  @override
  String get auditTrailDescription =>
      'Setiap kebenaran dan penolakan, dirantai hash supaya entri yang diubah atau dipadam dapat dikesan.';

  @override
  String get auditVerifyChain => 'Sahkan rantai';

  @override
  String auditChainIntact(int count) {
    return 'Rantai utuh — $count entri disahkan';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Rantai pecah pada entri $seq: $reason';
  }

  @override
  String get auditEmpty => 'Belum ada keputusan direkodkan.';

  @override
  String get auditDenied => 'Ditolak';

  @override
  String get auditAllowed => 'Dibenarkan';

  @override
  String auditOnBehalfOf(String user) {
    return 'untuk $user';
  }

  @override
  String get policyTemplatesLabel => 'Templat polisi';

  @override
  String get policyTemplatesDescription =>
      'Terapkan postur permulaan, atau pindahkan satu antara ruang kerja.';

  @override
  String get policyTemplateStrict => 'Ketat';

  @override
  String get policyTemplateBalanced => 'Seimbang';

  @override
  String get policyTemplatePermissive => 'Longgar';

  @override
  String get policyTemplateApply => 'Terapkan';

  @override
  String policyTemplateApplied(int count) {
    return '$count peraturan diterapkan';
  }

  @override
  String get policyExport => 'Salin polisi';

  @override
  String get policyExported => 'Polisi disalin ke papan keratan';

  @override
  String get policyImport => 'Tampal polisi';

  @override
  String policyImported(int count) {
    return '$count peraturan diimport';
  }

  @override
  String get approveAndRemember => 'Luluskan selama 8 jam';

  @override
  String get approveAndRememberTooltip =>
      'Meluluskan tindakan ini dan berhenti bertanya untuk yang serupa dalam ruang ini selama 8 jam. Ia luput sendiri.';

  @override
  String get unknownUserLabel => 'Pengguna tidak diketahui';

  @override
  String get inviteMember => 'Jemput ahli';

  @override
  String get inviteRepoAccessHeader => 'Akses repositori';

  @override
  String get inviteRepoAccessExplainer =>
      'Hanya repositori yang anda semak dikongsi dengan yang dijemput, pada tahap yang anda pilih. Segala yang lain kekal tersembunyi.';

  @override
  String get grantLevelRead => 'Baca';

  @override
  String get grantLevelReview => 'Semak';

  @override
  String get grantLevelWrite => 'Tulis';

  @override
  String get inviteExpiryLabel => 'Luput dalam';

  @override
  String get expiryOneDay => '1 hari';

  @override
  String get expirySevenDays => '7 hari';

  @override
  String get expiryThirtyDays => '30 hari';

  @override
  String get createInviteAction => 'Cipta jemputan';

  @override
  String get inviteOneTimeCodeLabel => 'Kod sekali guna';

  @override
  String get inviteCodeShownOnce =>
      'Kod ini ditunjukkan sekali sahaja — salinnya sekarang.';

  @override
  String get inviteLinkLabel => 'Pautan jemputan';

  @override
  String get inviteRedeemHint =>
      'Kongsi kod dengan yang dijemput; mereka menebusnya terhadap URL pelayan anda.';

  @override
  String get inviteScanQr => 'Atau imbas untuk menebus';

  @override
  String get inviteLoopbackWarningTitle =>
      'Jemputan menunjuk ke alamat setempat';

  @override
  String get inviteLoopbackWarningBody =>
      'Rakan kolaborasi pada mesin lain tidak akan dapat mencapai pelayan ini. Mulakan terowong (Tetapan → Integrasi → Kongsi pelayan ini) atau ikat ke rangkaian anda supaya pengguna luar hos dapat menyambung.';

  @override
  String get inviteStatusOpen => 'Terbuka';

  @override
  String get inviteStatusUsed => 'Digunakan';

  @override
  String get inviteStatusRevoked => 'Ditarik balik';

  @override
  String get inviteStatusExpired => 'Luput';

  @override
  String inviteCreatedTime(String time) {
    return 'Dicipta $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'luput $date';
  }

  @override
  String get noActivityYet => 'Belum ada aktiviti';

  @override
  String get couldNotLoadMembers => 'Tidak dapat memuatkan ahli';

  @override
  String get couldNotLoadInvites => 'Tidak dapat memuatkan jemputan';

  @override
  String get couldNotLoadActivity => 'Tidak dapat memuatkan aktiviti';

  @override
  String get yourDevices => 'Peranti anda';

  @override
  String get yourDevicesDescription =>
      'Klien yang dipasangkan ke akaun anda pada pelayan ini.';

  @override
  String get noOwnDevices => 'Belum ada peranti dipasangkan ke akaun anda';

  @override
  String get renameDeviceTitle => 'Namakan semula peranti';

  @override
  String get revokeDeviceTitle => 'Tarik balik peranti';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Tarik balik $label? Ia diputuskan dengan segera dan tidak lagi dapat mencapai pelayan ini.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Dipasangkan $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Terakhir dilihat $time';
  }

  @override
  String get deviceNeverSeen => 'Tidak pernah disambungkan';

  @override
  String get deviceAwaitingApproval => 'Menunggu kelulusan';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Nama paparan';

  @override
  String get emailLabel => 'E-mel';

  @override
  String get gitAuthorNameLabel => 'Nama pengarang Git';

  @override
  String get gitAuthorEmailLabel => 'E-mel pengarang Git';

  @override
  String get profileSaved => 'Profil disimpan';

  @override
  String get presenceOnline => 'Dalam talian';

  @override
  String get presenceIdle => 'Terlengah';

  @override
  String get presenceTyping => 'Menaip…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Siapa dalam talian';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Hidupkan jangan ganggu';

  @override
  String get dndTooltipOff => 'Matikan jangan ganggu';

  @override
  String get startPresenting => 'Mula membentang';

  @override
  String get stopPresenting => 'Henti membentang';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name sedang membentang';
  }

  @override
  String get spotlightLeave => 'Tinggalkan';

  @override
  String typingIndicator(String name) {
    return '$name sedang menaip…';
  }

  @override
  String get ideTabNotes => 'Nota';

  @override
  String get ideSidebarAllViews => 'Semua paparan';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Semua paparan ($count tersembunyi)';
  }

  @override
  String get ideSidebarPinView => 'Pin ke bar sisi';

  @override
  String get ideSidebarUnpinView => 'Nyahpin dari bar sisi';

  @override
  String get notesEmptyHint =>
      'Tambah nota untuk sesiapa yang mengambil perbualan ini…';

  @override
  String get notesEditTooltip => 'Sunting nota';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Dikemas kini oleh $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name sedang menyunting';
  }

  @override
  String get notesSaveFailed => 'Tidak dapat menyimpan nota';

  @override
  String get reactionAddTooltip => 'Tambah tindak balas';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Tindak balas dengan $emoji';
  }

  @override
  String get reactionThumbsUp => 'Jempol ke atas';

  @override
  String get reactionThumbsDown => 'Jempol ke bawah';

  @override
  String get reactionLaugh => 'Ketawa';

  @override
  String get reactionHooray => 'Hore';

  @override
  String get reactionConfused => 'Keliru';

  @override
  String get reactionHeart => 'Hati';

  @override
  String get reactionRocket => 'Roket';

  @override
  String get reactionEyes => 'Mata';

  @override
  String get commentReact => 'Reaksi';

  @override
  String get commentResolveThread => 'Selesaikan bebenang';

  @override
  String get commentReopenThread => 'Buka semula bebenang';

  @override
  String get commentCopyLink => 'Salin pautan komen';

  @override
  String get commentCopyMarkdown => 'Salin sebagai Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Salin bebenang sebagai Markdown';

  @override
  String get commentCopyPrompt => 'Salin sebagai prompt';

  @override
  String get commentCopyThreadPrompt => 'Salin bebenang sebagai prompt';

  @override
  String get commentSendToAgent => 'Hantar kepada ejen';

  @override
  String get commentDelete => 'Padam komen';

  @override
  String get commentEdit => 'Edit komen';

  @override
  String get commentActions => 'Tindakan komen';

  @override
  String get commentDeleteTitle => 'Padam komen ini?';

  @override
  String get commentDeleteBody => 'Ia dikeluarkan daripada pull request.';

  @override
  String get commentSentToAgent => 'Dihantar kepada ejen';

  @override
  String get commentSendFailed =>
      'Tidak dapat menghantar komen ini kepada ejen';

  @override
  String get commentDeleteFailed => 'Tidak dapat memadam komen ini';

  @override
  String get autonomyDialLabel => 'Autonomi';

  @override
  String get autonomyProposeOnly => 'Cadang sahaja';

  @override
  String get autonomyActWithApproval => 'Bertindak dengan kelulusan';

  @override
  String get autonomyActFreely => 'Bertindak bebas';

  @override
  String get autonomyDefaultOption => 'Lalai';

  @override
  String get checkerLabel => 'Penyemak';

  @override
  String get checkerNone => 'Tiada';

  @override
  String get checkerCaption =>
      'Penyemak menyemak larian ejen lain yang selesai.';

  @override
  String get takeoverTooltip => 'Ambil alih worktree';

  @override
  String get takeoverBannerSelf =>
      'Anda telah mengambil alih worktree perbualan ini';

  @override
  String takeoverBannerOther(String name) {
    return '$name telah mengambil alih worktree perbualan ini';
  }

  @override
  String get handBackButton => 'Serahkan semula';

  @override
  String get handBackDialogTitle => 'Serahkan semula worktree';

  @override
  String get handBackDialogNoteHint => 'Nota pilihan untuk ejen…';

  @override
  String takeoverFailed(String message) {
    return 'Tidak dapat mengambil alih: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Tidak dapat menyerahkan semula: $message';
  }

  @override
  String get planReject => 'Tolak';

  @override
  String get recentLabel => 'Terkini';

  @override
  String get cheatSheetTitle => 'Pintasan papan kekunci';

  @override
  String get cheatSheetGlobal => 'Global';

  @override
  String get cheatSheetThisScreen => 'Skrin ini';

  @override
  String get cheatSheetReservedInBrowser => 'Ditempah penyemak imbas';

  @override
  String get keybindingCheatSheet => 'Pintasan papan kekunci';

  @override
  String get keybindingUndo => 'Buat asal';

  @override
  String get keybindingRedo => 'Buat semula';

  @override
  String get undone => 'Dibuat asal';

  @override
  String get redone => 'Dibuat semula';

  @override
  String get undoFailed => 'Tidak dapat membuat asal';

  @override
  String get undoLabelTicketEdit => 'suntingan tiket';

  @override
  String get undoLabelMessageEdit => 'suntingan mesej';

  @override
  String get undoLabelTodoStatus => 'status tugasan';

  @override
  String get inboxTitle => 'Peti masuk';

  @override
  String get inboxReview => 'Semak';

  @override
  String get inboxOpen => 'Buka';

  @override
  String get inboxAllCaughtUp => 'Anda sudah mengejar semuanya';

  @override
  String get inboxGitHubDownTitle => 'GitHub mungkin tergendala';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub melaporkan $status, jadi pull request mungkin hilang dari senarai ini dan bukan benar-benar selesai.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Tidak dapat mengesahkan akaun GitHub anda';

  @override
  String get inboxGitHubIdentityBody =>
      'Peti masuk disusun mengikut siapa anda di GitHub. Sehingga itu dimuatkan ia kekal kosong, walaupun pull request menunggu anda.';

  @override
  String get inboxSeverityBlocking => 'Disekat';

  @override
  String get inboxSeverityWaiting => 'Menunggu';

  @override
  String get inboxSeverityInfo => 'Maklumat';

  @override
  String get inboxSyncFailed => 'Segerak gagal';

  @override
  String get inboxNeedsYourAttention => 'Memerlukan perhatian anda';

  @override
  String get inboxSectionNeedsYourReview => 'Memerlukan semakan anda';

  @override
  String get inboxSectionReturnedToYou => 'Dipulangkan kepada anda';

  @override
  String get inboxSectionApproved => 'Diluluskan';

  @override
  String get inboxSectionDrafts => 'Draf';

  @override
  String get inboxSectionWaitingForReviewers => 'Menunggu penyemak';

  @override
  String get inboxSectionMergingAndMerged => 'Mencantum dan baru dicantum';

  @override
  String get inboxSectionWaitingForAuthor => 'Menunggu pengarang';

  @override
  String get inboxColumnTitle => 'Tajuk';

  @override
  String get inboxColumnChanges => 'Perubahan';

  @override
  String get inboxColumnUpdated => 'Dikemas kini';

  @override
  String get inboxReviewApproved => 'Diluluskan';

  @override
  String get inboxReviewChangesRequested => 'Perubahan diminta';

  @override
  String get inboxHeroSubtitle =>
      'Setiap pull request yang melibatkan anda, disusun mengikut apa yang berlaku seterusnya.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request memerlukan semakan anda',
      one: '1 pull request memerlukan semakan anda',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dipulangkan kepada anda',
      one: '1 dipulangkan kepada anda',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Perubahan itu tidak disimpan dan dikembalikan';

  @override
  String get offlinePendingLabel => 'tertunda';

  @override
  String get offlineSyncingLabel => 'menyegerakkan';

  @override
  String get copyLinkLabel => 'Salin pautan ke halaman ini';

  @override
  String get agentsSectionLabel => 'Ejen';

  @override
  String get fleetWorkersTitle => 'Pekerja';

  @override
  String get fleetWorkersSubtitle => 'Mesin tersedia untuk menjalankan tugas';

  @override
  String get fleetJobsTitle => 'Tugas';

  @override
  String get fleetJobsSubtitle => 'Kerja diedarkan merentasi armada';

  @override
  String get fleetNoWorkers =>
      'Belum ada pekerja — mesin kedua yang menjalankan `cc_worker --server <url>` menyertai armada.';

  @override
  String get fleetNoJobs => 'Tiada tugas.';

  @override
  String get fleetError => 'Tidak dapat memuatkan armada';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teras',
      one: '1 teras',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Denyutan $time';
  }

  @override
  String get fleetNoHeartbeat => 'Belum ada denyutan';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Ralat terakhir: $error';
  }

  @override
  String get fleetDrain => 'Salirkan';

  @override
  String get fleetResume => 'Sambung';

  @override
  String get fleetRevoke => 'Tarik balik';

  @override
  String get fleetRemove => 'Buang';

  @override
  String get fleetRevokeTitle => 'Tarik balik pekerja?';

  @override
  String fleetRevokeBody(String name) {
    return 'Tarik balik $name? Sesinya tamat dan sebarang tugas aktif ditugaskan semula.';
  }

  @override
  String get fleetRemoveTitle => 'Buang pekerja?';

  @override
  String fleetRemoveBody(String name) {
    return 'Buang $name dari armada? Ini memadam rekodnya.';
  }

  @override
  String get fleetActionFailed => 'Tindakan gagal';

  @override
  String get fleetJobUnassigned => 'Tidak ditugaskan';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max percubaan';
  }

  @override
  String get fleetPlacementReasons => 'Keputusan penempatan';

  @override
  String get fleetNoPlacements => 'Belum ada keputusan penempatan.';

  @override
  String get fleetStatusOnline => 'Dalam talian';

  @override
  String get fleetStatusDraining => 'Menyalir';

  @override
  String get fleetStatusOffline => 'Luar talian';

  @override
  String get fleetStatusIncompatible => 'Tidak serasi';

  @override
  String get fleetStatusRevoked => 'Ditarik balik';

  @override
  String get fleetJobStatusQueued => 'Dalam barisan';

  @override
  String get fleetJobStatusRunning => 'Berjalan';

  @override
  String get fleetJobStatusSucceeded => 'Berjaya';

  @override
  String get fleetJobStatusFailed => 'Gagal';

  @override
  String get fleetJobStatusCancelled => 'Dibatalkan';

  @override
  String get evalsNoSuites => 'Belum ada suite eval.';

  @override
  String get evalsError => 'Tidak dapat memuatkan eval';

  @override
  String get evalsStarterBadge => 'Permulaan';

  @override
  String evalsDefaultBatch(int count) {
    return 'Kumpulan lalai sebanyak $count';
  }

  @override
  String get evalsRecentRuns => 'Larian terkini';

  @override
  String get evalsNoRuns => 'Belum ada larian.';

  @override
  String get evalsPassRate => 'Kadar lulus';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'oleh $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Eval selesai — $rate lulus';
  }

  @override
  String get evalsRunFailed => 'Tidak dapat menjalankan suite';

  @override
  String get evalsRun => 'Jalankan';

  @override
  String get evalsStatusQueued => 'Dalam barisan';

  @override
  String get evalsStatusRunning => 'Berjalan';

  @override
  String get evalsStatusPassed => 'Lulus';

  @override
  String get evalsStatusFailed => 'Gagal';

  @override
  String get bannerCalendarReconnect => 'Sambung semula';

  @override
  String get bannerView => 'Lihat';

  @override
  String get soundscapeTitle => 'Landskap bunyi';

  @override
  String get soundscapePlay => 'Main';

  @override
  String get soundscapePause => 'Jeda';

  @override
  String get soundscapeMoodLabel => 'Mood';

  @override
  String get soundscapeMoodFocus => 'Fokus';

  @override
  String get soundscapeMoodRelax => 'Rehat';

  @override
  String get soundscapeMoodSleep => 'Tidur';

  @override
  String get soundscapeMoodRise => 'Bangkit';

  @override
  String get soundscapeVolumeLabel => 'Volum';

  @override
  String get soundscapeTuneLabel => 'Laraskan';

  @override
  String get soundscapeTuneMellow => 'Lembut';

  @override
  String get soundscapeTuneBright => 'Cerah';

  @override
  String get soundscapeTuneEnergetic => 'Bertenaga';

  @override
  String get soundscapeTuneSpacy => 'Luas';

  @override
  String get soundscapeTuneResetHint => 'Ketik dua kali untuk tetapkan semula';

  @override
  String get soundscapeSceneLabel => 'Sedang dimainkan';

  @override
  String get soundscapeSceneLoading => 'Melaraskan suasana…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Lokasi';

  @override
  String get soundscapeLocationDetecting => 'Mengesan lokasi…';

  @override
  String get soundscapeLocationAutoNote => 'Lokasi datang dari peranti ini.';

  @override
  String get soundscapeRefreshWeather => 'Muat semula cuaca';

  @override
  String get soundscapeAutoStartLabel => 'Mula dengan modus fokus';

  @override
  String get soundscapeAutoStartDescription =>
      'Mainkan landskap bunyi secara automatik apabila anda memulakan sesi fokus.';

  @override
  String get soundscapeReturnToApp => 'Kembali ke apl';

  @override
  String get soundscapePopOut => 'Keluarkan pemain';

  @override
  String get discussion => 'Perbincangan';

  @override
  String get chat => 'Sembang';

  @override
  String get saving => 'Menyimpan…';

  @override
  String get saved => 'Disimpan';

  @override
  String get saveFailed => 'Tidak dapat menyimpan';

  @override
  String get commitAndPush => 'Commit & push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (pinda)';

  @override
  String get commitAndSync => 'Commit & segerak';

  @override
  String get scmSyncChanges => 'Segerakkan perubahan';

  @override
  String get scmPublishBranch => 'Terbitkan cabang';

  @override
  String get scmSyncFailed => 'Segerak gagal';

  @override
  String get scmSyncDirty => 'Commit atau buang perubahan sebelum menyegerak';

  @override
  String get scmSynced => 'Disegerakkan';

  @override
  String get scmPushRefused => 'Push ditolak';

  @override
  String get scmPulledPushRefused => 'Telah ditarik, tetapi push ditolak';

  @override
  String get scmPushRefusedHint => 'Remote atau cangkuk menolak kemas kini';

  @override
  String get scmSelectBranch => 'Pilih cawangan untuk checkout';

  @override
  String get scmCreateBranch => 'Cipta cawangan baharu…';

  @override
  String get scmCreateBranchFrom => 'Cipta cawangan baharu daripada…';

  @override
  String get scmCheckoutDetached => 'Checkout tertanggal…';

  @override
  String get scmBranchName => 'Nama cawangan';

  @override
  String get scmCreateBranchTitle => 'Cipta cawangan';

  @override
  String scmFromRef(String ref) {
    return 'Daripada ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Tidak dapat menukar cawangan';

  @override
  String get scmCheckoutDirty =>
      'Komit atau buang perubahan sebelum menukar cawangan';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Bertukar ke ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Tertanggal di ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'HEAD tertanggal';

  @override
  String get scmNoBranches => 'Tiada cawangan yang sepadan';

  @override
  String get scmBranches => 'Cawangan';

  @override
  String get scmRemoteBranches => 'Cawangan jauh';

  @override
  String get scmTags => 'Tag';

  @override
  String get scmPickStartPoint => 'Pilih titik mula';

  @override
  String get scmSwitchBranch => 'Tukar cawangan';

  @override
  String get scmPullConflictTitle => 'Tarikan akan menimbulkan konflik';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Menarik $count komit ke ⁨$branch⁩ akan bertembung dengan kerja dalam checkout ini.';
  }

  @override
  String get scmAskAi => 'Tanya AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Tarik ⁨$branch⁩ dalam ⁨$repo⁩. Ia ketinggalan $count komit daripada hulunya, dan tarikan bertembung dengan kerja tempatan. Selesaikan konflik dan selesaikan tarikan.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Mesej ($shortcut untuk commit pada “$branch”)';
  }

  @override
  String get committed => 'Di-commit';

  @override
  String get commitAmended => 'Commit dipinda';

  @override
  String get commitFailed => 'Commit gagal';

  @override
  String get moreCommitActions => 'Tindakan commit lanjut';

  @override
  String get sourceControl => 'Kawalan sumber';

  @override
  String get openInEditor => 'Buka dalam editor';

  @override
  String get regexTesterTitle => 'Uji ungkapan nalar';

  @override
  String get regexTesterHint => 'Taip contoh';

  @override
  String get regexMatch => 'Padanan';

  @override
  String get regexNoMatch => 'Tiada padanan';

  @override
  String get regexInvalidPattern => 'Corak tidak sah';

  @override
  String get symbolLookupNone =>
      'Tiada definisi dalam indeks atau permintaan tarik ini';

  @override
  String get symbolLookupInDiff => 'Dijumpai dalam permintaan tarik ini';

  @override
  String get symbolLookupFromBase =>
      'Dari checkout asas — worktree PR ini belum diindeks lagi';

  @override
  String get symbolImplementations => 'Pelaksanaan';

  @override
  String symbolCallersCount(int count) {
    return '$count pemanggil';
  }

  @override
  String get commitMessageHint => 'Mesej commit';

  @override
  String get pushedToPr => 'Di-push ke PR';

  @override
  String get pushFailed => 'Push gagal';

  @override
  String get reviewFindings => 'Penemuan';

  @override
  String get treeLabel => 'Pokok';

  @override
  String get diffViewSettings => 'Tetapan paparan diff';

  @override
  String get splitViewLabel => 'Belah';

  @override
  String get unifiedViewLabel => 'Bersatu';

  @override
  String get wrapLines => 'Balut baris';

  @override
  String get shiftClickSelectRange => 'Shift-klik untuk memilih julat';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail',
      one: '1 fail',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'PR kecil — $files, ~$minutes min untuk disemak';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'PR sederhana — $files, blok ~$minutes min untuk disemak';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'PR besar — $files, pertimbangkan membelah sebelum semakan';
  }

  @override
  String get searchInFiles => 'Cari dalam fail';

  @override
  String get showFileList => 'Tunjuk senarai fail';

  @override
  String get searchInFilesHintField => 'Cari dalam fail…';

  @override
  String get searchInFilesHint => 'Cari merentasi fail pull request';

  @override
  String get searchInWholeRepo => 'Cari dalam seluruh repositori';

  @override
  String get searchInThisPullRequest => 'Cari dalam pull request ini';

  @override
  String get searchNoResults => 'Tiada hasil dijumpai';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hasil',
      one: '1 hasil',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files fail',
      one: '1 fail',
    );
    return '$_temp0 dalam $_temp1';
  }

  @override
  String get discardChangesTitle => 'Buang perubahan?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail',
      one: '1 fail',
    );
    return 'Buang $_temp0 kepada HEAD? Ini tidak boleh dibuat asal.';
  }

  @override
  String get discardAll => 'Buang semua';

  @override
  String get discardFailed => 'Gagal membuang perubahan';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail',
      one: '1 fail',
    );
    return 'Dibuang $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted fail',
      one: '1 fail',
    );
    return 'Dibuang $_temp0; $skipped dilangkau (tidak dijejak)';
  }

  @override
  String get prWorktreeUnavailable => 'Ruang kerja belum sedia';

  @override
  String get prWorktreeUnavailableHint =>
      'Menyediakan fail pull request gagal. Buka semula pull request untuk cuba lagi.';

  @override
  String get timestampRelativeLabel => 'Relatif';

  @override
  String get timestampRawLabel => 'Cap masa';

  @override
  String get previewDeployment => 'Pratonton penempatan';

  @override
  String previewDeploymentTab(String site) {
    return 'Pratonton: $site';
  }

  @override
  String get askForReview => 'Minta semakan…';

  @override
  String get closePrsConfirmTitle => 'Tutup pull request?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutup $count pull request?',
      one: 'Tutup 1 pull request?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menutup $count pull request',
      one: 'Menutup 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menugaskan $count pull request',
      one: 'Menugaskan 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Meminta semakan pada $count pull request',
      one: 'Meminta semakan pada 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tindakan gagal',
      one: '1 tindakan gagal',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Rajah';

  @override
  String get diagramViewSource => 'Lihat sumber';

  @override
  String get diagramHideSource => 'Sembunyi sumber';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Pratonton rajah tidak tersedia ($reason)';
  }

  @override
  String get planUnavailable => 'Rancangan tidak tersedia';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count langkah',
      one: '1 langkah',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Luluskan dan jalankan';

  @override
  String get planStatusProposed => 'Rancangan';

  @override
  String get planStatusApproved => 'Rancangan diluluskan';

  @override
  String get planStatusRejected => 'Rancangan ditolak';

  @override
  String get planStatusSuperseded => 'Rancangan diganti';

  @override
  String planRevisionLabel(int revision) {
    return 'Semakan $revision';
  }

  @override
  String get planOpen => 'Buka rancangan';

  @override
  String get planTabTitle => 'Rancangan';

  @override
  String get planRefineTitle => 'Halusi rancangan';

  @override
  String get planRefineHint => 'Apa yang perlu berubah?';

  @override
  String get planRejectTitle => 'Tolak rancangan';

  @override
  String get planRejectReasonHint => 'Kenapa? (pilihan)';

  @override
  String get planStepsHeading => 'Langkah';

  @override
  String get planClarificationsHeading => 'Penjelasan';

  @override
  String planDependsOn(String steps) {
    return 'Bergantung pada $steps';
  }

  @override
  String get modeDegraded => 'Diturunkan';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'Modus $mode pada $adapter bergantung pada kotak pasir sahaja; alat fail ejen sendiri tidak dipintas.';
  }

  @override
  String get artifactUnavailable => 'Artifak tidak tersedia';

  @override
  String artifactRevisionLabel(int count) {
    return '$count semakan';
  }

  @override
  String get artifactShowMore => 'Tunjuk lagi';

  @override
  String get artifactShowLess => 'Tunjuk kurang';

  @override
  String get artifactCopy => 'Salin';

  @override
  String get artifactCopied => 'Artifak disalin';

  @override
  String get artifactsTabLabel => 'Artifak';

  @override
  String get ideTabMemory => 'Memori';

  @override
  String get spaceMemoryEmptyTitle => 'Ruang ini belum mempunyai memori';

  @override
  String get spaceMemoryEmptyBody =>
      'Setiap larian dalam ruang ini membaca memorinya sebelum bermula. Tulis keputusan, konvensyen dan lokasi perkara, dan lampirkan tiket serta dokumen yang penting.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Setiap larian dalam ruang ini membaca memorinya sebelum bermula. Belum ada sesiapa yang menulisnya.';

  @override
  String get spaceMemoryWrite => 'Tulis memori';

  @override
  String get spaceMemoryEdit => 'Edit';

  @override
  String get spaceMemoryEditorHint =>
      'Keputusan, konvensyen, lokasi perkara, soalan terbuka…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Dikemas kini oleh $name $time';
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
      other: '$countString daripada $limitString aksara',
      one: '$countString daripada 1 aksara',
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
          '$overString aksara melebihi had. Pastikan memori ringkas dan lampirkan dokumen untuk bahan yang lebih panjang.',
      one:
          '1 aksara melebihi had. Pastikan memori ringkas dan lampirkan dokumen untuk bahan yang lebih panjang.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Anda boleh membaca memori ini tetapi tidak boleh mengubahnya.';

  @override
  String get spaceMemoryConflictTitle =>
      'Memori berubah semasa anda sedang menyunting';

  @override
  String get spaceMemoryConflictBody =>
      'Bandingkan versi yang disimpan dengan draf anda, kemudian muatkan versi yang disimpan atau simpan draf anda di atasnya.';

  @override
  String get spaceMemoryConflictLatest => 'Versi yang disimpan';

  @override
  String get spaceMemoryConflictDraft => 'Draf anda';

  @override
  String get spaceMemoryConflictReload => 'Muat versi yang disimpan';

  @override
  String get spaceMemoryConflictOverwrite => 'Simpan draf saya di atasnya';

  @override
  String get spaceMemoryAttachmentsTitle => 'Dilampirkan';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString daripada $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Lampirkan tiket dan dokumen yang setiap larian dalam ruang ini perlu tahu.';

  @override
  String get spaceMemoryAttach => 'Lampirkan';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Memori menyimpan paling banyak $limitString lampiran. Buang satu untuk melampirkan yang lain.',
      one:
          'Memori menyimpan paling banyak 1 lampiran. Buang lampiran itu untuk melampirkan yang lain.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Tidak boleh dibaca oleh anda';

  @override
  String get spaceMemoryAttachmentMissing => 'Dipadam atau dalam tong sampah';

  @override
  String get spaceMemoryKindTicket => 'Tiket';

  @override
  String get spaceMemoryKindDocument => 'Dokumen';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Lampirkan kepada memori ruang';

  @override
  String get spaceMemoryPickerSearch => 'Cari tiket dan dokumen';

  @override
  String get spaceMemoryPickerTickets => 'Tiket';

  @override
  String get spaceMemoryPickerDocuments => 'Dokumen';

  @override
  String get spaceMemoryPickerNoMatches => 'Tiada yang sepadan';

  @override
  String get spaceMemoryPickerAttached => 'Dilampirkan';

  @override
  String get spaceMemoryRefusalConflict =>
      'Memori berubah sejak anda membukanya. Muatkan versi yang disimpan dan cuba lagi.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Memori terlalu panjang. Pastikan ia ringkas dan lampirkan dokumen untuk bahan yang lebih panjang.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Memori sudah menyimpan seberapa banyak lampiran yang boleh. Buang satu dahulu.';

  @override
  String get artifactsEmptyTitle => 'Belum ada artifak';

  @override
  String get artifactsEmptyBody =>
      'Apabila ejen menerbitkan jadual, carta atau rajah di sini, ia muncul dalam senarai ini.';

  @override
  String get artifactRevisionPickerLabel => 'Semakan';

  @override
  String get artifactRestoreRevision => 'Pulihkan semakan ini';

  @override
  String get artifactOpenInTab => 'Buka dalam tab';

  @override
  String get artifactTitleFallback => 'Artifak';

  @override
  String get providerGenerationLabel => 'Lalai penjanaan';

  @override
  String get providerGenerationHint =>
      'Biarkan medan kosong untuk menggunakan lalai titik akhir sendiri. Model menerbitkan siling output dan resipi pensampelan sendiri; menyajikannya pada nilai lain boleh merosotkannya.';

  @override
  String get providerMaxTokensLabel => 'Maksimum token output';

  @override
  String get addModel => 'Tambah model';

  @override
  String get modelListTitle => 'Senarai model';

  @override
  String get railProvidersGroup => 'Penyedia';

  @override
  String get railCustomProvidersGroup => 'Penyedia tersuai';

  @override
  String get editModelSettings => 'Sunting tetapan model';

  @override
  String get modelIdLabel => 'ID model';

  @override
  String get modelIdImmutableHint =>
      'ID yang titik akhir sajikan; tetap setelah disenaraikan.';

  @override
  String get contextWindowLabel => 'Tetingkap konteks';

  @override
  String get inputTypesLabel => 'Jenis input';

  @override
  String get outputTypesLabel => 'Jenis output';

  @override
  String get modalityText => 'Teks';

  @override
  String get modalityImage => 'Imej';

  @override
  String get modalityAudio => 'Audio';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Tetapkan semula ke automatik';

  @override
  String get modelOverrideEdited => 'Disunting';

  @override
  String get manualModelBadge => 'Ditambah secara manual';

  @override
  String get modelIdRequired => 'Masukkan ID model.';

  @override
  String get modelTokensInvalid => 'Masukkan nombor bulat token yang positif.';

  @override
  String get removeModelAction => 'Buang model';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Buang $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'Model meninggalkan senarai dan ejen yang dipinkan kepadanya berhenti bekerja. Penyedia tidak terjejas.';

  @override
  String get addModelProviderTitle => 'Tambah penyedia model';

  @override
  String get addModelProviderDescription =>
      'Konfigurasikan titik akhir API tersuai dan modelnya.';

  @override
  String get modelListEmptyHint =>
      'Tiada model dikonfigurasikan. Tambah model untuk menggunakannya dalam sembang.';

  @override
  String get addProviderModelsHint =>
      'Model diambil secara langsung setelah titik akhir menjawab. Tambah secara manual hanya jika ia tidak dapat menyenaraikan sendiri.';

  @override
  String get providerTemperatureLabel => 'Temperature';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Lalai penjanaan disimpan';

  @override
  String get providerGenerationInvalid =>
      'Semak nilai: token output maksimum dan top-k mesti positif, temperature 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Ditimpa';

  @override
  String get branchNotPushed => 'belum di-push';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch” hanya wujud dalam perbualan ini';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub tidak pernah melihat cawangan ini, jadi pull request belum dapat menggunakannya. Menerbitkan menolak commit yang sudah ada dalam worktree — perubahan yang belum di-commit dibiarkan.';

  @override
  String get publishBranch => 'Terbitkan cawangan';

  @override
  String branchPublished(String branch) {
    return '“$branch” diterbitkan ke origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Cawangan diterbitkan. $count perubahan yang belum di-commit tidak disertakan.';
  }

  @override
  String get composePrLoadingBranches => 'Memuatkan cawangan dari GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Tidak dapat memuatkan cawangan dari GitHub. Taip nama cawangan, atau semak sambungan GitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'Dari cawangan perbualan ini — terbitkannya dahulu jika GitHub belum melihatnya';

  @override
  String get obsTabInsights => 'Wawasan';

  @override
  String get obsTabLive => 'Langsung';

  @override
  String get obsTabQuality => 'Kualiti';

  @override
  String get obsTabUsage => 'Penggunaan';

  @override
  String get obsUsageTotalTokens => 'Jumlah token';

  @override
  String get obsUsagePeakTokens => 'Token puncak';

  @override
  String get obsUsageLongestSession => 'Sesi terpanjang';

  @override
  String get obsUsageCurrentStreak => 'Rentetan semasa';

  @override
  String get obsUsageLongestStreak => 'Rentetan terpanjang';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
      one: '1 hari',
      zero: '0 hari',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Aktiviti token';

  @override
  String get obsUsageActivityModeLabel => 'Modus aktiviti token';

  @override
  String get obsUsageModeDaily => 'Harian';

  @override
  String get obsUsageModeWeekly => 'Mingguan';

  @override
  String get obsUsageModeCumulative => 'Kumulatif';

  @override
  String get obsUsageTimeRange => 'Julat masa';

  @override
  String get obsUsageTrendTitle => 'Aliran token harian';

  @override
  String get obsUsageModelUsage => 'Penggunaan model';

  @override
  String get obsUsageTokensLabel => 'token';

  @override
  String get obsUsageNoActivity => 'Belum ada penggunaan token direkodkan';

  @override
  String get obsUsageOtherModels => 'Lain';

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
    return 'Aktiviti token dari $start hingga $end. $activeDays hari aktif. Hari tersibuk $peak token.';
  }

  @override
  String get obsScreenSubtitle =>
      'Kawalan ejen langsung, atribusi kos, kuota dan isyarat kualiti';

  @override
  String get obsRangeLast24h => '24 jam lalu';

  @override
  String get obsRangeLast7d => '7 hari lalu';

  @override
  String get obsRangeLast30d => '30 hari lalu';

  @override
  String get obsRangeAll => 'Sepanjang masa';

  @override
  String get obsAddFilter => 'Tambah penapis';

  @override
  String get obsFilterModel => 'Model';

  @override
  String get obsFilterStatus => 'Status';

  @override
  String get obsFilterRole => 'Peranan';

  @override
  String get obsKpiTotalRuns => 'Jumlah larian';

  @override
  String get obsKpiTotalCost => 'Jumlah kos';

  @override
  String get obsKpiErrorRate => 'Kadar ralat';

  @override
  String get obsKpiCacheRate => 'Kadar cache';

  @override
  String get obsKpiTokensPerSec => 'Token / saat';

  @override
  String get obsKpiAvgLatency => 'Purata kependaman';

  @override
  String get obsKpiTtft => 'Masa ke token pertama';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta berbanding tempoh sebelumnya';
  }

  @override
  String get obsChartActivity => 'Aktiviti';

  @override
  String get obsChartCost => 'Kos mengikut masa';

  @override
  String get obsLegendRuns => 'Larian';

  @override
  String get obsLegendErrors => 'Ralat';

  @override
  String get obsAgentsTitle => 'Ejen';

  @override
  String get obsShowFewerConversations => 'Tunjuk lebih sedikit';

  @override
  String get obsConversationsTitle => 'Perbualan';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tunjuk semua $count perbualan',
      one: 'Tunjuk 1 perbualan',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Perbualan';

  @override
  String get obsFilterConversation => 'Perbualan';

  @override
  String get obsRunsTitle => 'Larian';

  @override
  String get obsNoRunsInRange => 'Tiada larian dalam julat ini';

  @override
  String get obsColTime => 'Masa';

  @override
  String get obsColAgent => 'Ejen';

  @override
  String get obsColStatus => 'Status';

  @override
  String get obsColModel => 'Model';

  @override
  String get obsColDuration => 'Tempoh';

  @override
  String get obsColTokens => 'Token';

  @override
  String get obsColCost => 'Kos';

  @override
  String get obsColErrors => 'Ralat';

  @override
  String get obsColRuns => 'Larian';

  @override
  String get obsColAvgLatency => 'Purata kependaman';

  @override
  String get obsColLastActive => 'Terakhir aktif';

  @override
  String get obsStatusPending => 'Tertunda';

  @override
  String get obsStatusRunning => 'Berjalan';

  @override
  String get obsStatusCompleted => 'Selesai';

  @override
  String get obsStatusError => 'Ralat';

  @override
  String get obsRosterEmpty => 'Belum ada ejen';

  @override
  String get obsRosterEmptyDescription =>
      'Hantar ejen dan ia akan muncul di sini secara langsung — status, alat semasa, token, kos.';

  @override
  String get obsKillAgent => 'Henti paksa ejen';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Kos mengikut peranan';

  @override
  String get obsCostByRoleSubtitle =>
      'Di mana ruang kerja ini berbelanja, mengikut peranan ejen';

  @override
  String get obsRoleMain => 'Utama';

  @override
  String get obsRoleSubagents => 'Subejen';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Utama: $main · subejen: $sub';
  }

  @override
  String get obsTotal => 'Jumlah';

  @override
  String get obsTokenModelTitle => 'Model token (5 paksi)';

  @override
  String get obsTokenModelSubtitle =>
      'Setiap token yang ruang kerja ini belanjakan, mengikut paksi';

  @override
  String get obsAxisInput => 'Input';

  @override
  String get obsAxisOutput => 'Output';

  @override
  String get obsAxisReasoning => 'Penaakulan';

  @override
  String get obsAxisCacheRead => 'Baca cache';

  @override
  String get obsAxisCacheWrite => 'Tulis cache';

  @override
  String get obsTotalTokens => 'Jumlah token';

  @override
  String get obsCacheDiscountNote =>
      'Token baca cache dibilkan pada diskaun, jadi kosnya jauh lebih rendah daripada isipadu input baharu yang sama.';

  @override
  String get obsByModelTitle => 'Mengikut model';

  @override
  String get obsByModelSubtitle => 'Penggunaan token dan kos setiap model';

  @override
  String get obsNoModelUsage => 'Belum ada penggunaan model direkodkan.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count larian',
      one: '1 larian',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Setiap larian';

  @override
  String get obsPerRunSubtitle => 'Kos token lazim satu larian';

  @override
  String get obsMedianRunTokens => 'Median token larian';

  @override
  String get obsMedianRunTokensSub => 'Titik tengah merentasi semua larian';

  @override
  String get obsRunsInWorkspace => 'Dalam ruang kerja ini';

  @override
  String get obsCostShare => 'Bahagian kos';

  @override
  String get obsQuotaConfiguredLimits => 'Had dikonfigurasikan';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Penggunaan terhadap siling yang anda tetapkan, status terburuk dahulu.';

  @override
  String get obsQuotaAddLimit => 'Tambah had';

  @override
  String get obsQuotaNoLimits =>
      'Belum ada had kuota dikonfigurasikan — tambah satu untuk menjejak penggunaan terhadap siling.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Buang had $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Ditetapkan semula dalam $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Tetingkap penggunaan';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Penggunaan diperhatikan merentasi semua penyedia, tiada siling diterapkan.';

  @override
  String get obsQuotaNoUsage => 'Belum ada penggunaan direkodkan.';

  @override
  String get obsQuotaTokensUsed => 'Token digunakan';

  @override
  String get obsQuotaRequests => 'Permintaan';

  @override
  String get obsQuotaUnitTokens => 'token';

  @override
  String get obsQuotaUnitRequests => 'permintaan';

  @override
  String get obsQuotaUnitCost => 'kos';

  @override
  String get obsQuotaAddLimitTitle => 'Tambah had kuota';

  @override
  String get obsQuotaProviderLabel => 'Penyedia';

  @override
  String get obsQuotaWindowLabel => 'Tetingkap';

  @override
  String get obsQuotaUnitLabel => 'Unit';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Had ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'Dalam sen AS (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Amaran';

  @override
  String get obsQuotaStatusExhausted => 'Habis';

  @override
  String get obsQuotaStatusUnknown => 'Tidak diketahui';

  @override
  String get obsGoalNoActiveTitle => 'Tiada matlamat aktif';

  @override
  String get obsGoalNoActiveBody =>
      'Tetapkan matlamat untuk memberi ejen objektif dan bajet token pilihan. Semasa larian selesai, bajet terisi dan ejen didorong untuk merumuskan setelah hampir habis.';

  @override
  String get obsGoalSetGoal => 'Tetapkan matlamat';

  @override
  String get obsGoalTokenBudget => 'Bajet token';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens tinggal';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (tiada bajet ditetapkan)';
  }

  @override
  String get obsGoalTokensUsed => 'Token digunakan';

  @override
  String get obsGoalElapsed => 'Berlalu';

  @override
  String get obsGoalWrapUp => 'Rumuskan';

  @override
  String get obsGoalClear => 'Kosongkan matlamat';

  @override
  String get obsGoalFallbackTitle => 'Matlamat';

  @override
  String get obsGoalSubtitle => 'Bajet modus matlamat';

  @override
  String get obsGoalStatusActive => 'Aktif';

  @override
  String get obsGoalStatusPaused => 'Dijeda';

  @override
  String get obsGoalStatusBudgetLimited => 'Bajet terhad';

  @override
  String get obsGoalStatusComplete => 'Lengkap';

  @override
  String get obsGoalStatusDropped => 'Digugurkan';

  @override
  String get obsGoalObjectiveLabel => 'Objektif';

  @override
  String get obsGoalBudgetLabel => 'Bajet token (pilihan)';

  @override
  String get obsGoalSetAction => 'Tetapkan matlamat';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Kejayaan %';

  @override
  String get obsBenchmarkPassed => 'Lulus';

  @override
  String get obsBenchmarkFailed => 'Gagal';

  @override
  String get obsBenchmarkErrors => 'Ralat';

  @override
  String get obsBenchmarkSpend => 'Perbelanjaan';

  @override
  String get obsBenchmarkCostPerTask => 'Kos / tugasan';

  @override
  String get obsBenchmarkTrials => 'Percubaan';

  @override
  String get obsBenchmarkNoTrials => 'Belum ada larian untuk dinilai.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dan $count lagi',
      one: 'Dan 1 lagi',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Lulus';

  @override
  String get obsBenchmarkTrialFail => 'Gagal';

  @override
  String get obsBenchmarkTrialError => 'Ralat';

  @override
  String get obsBenchmarkTrialRunning => 'Berjalan';

  @override
  String get obsBenchmarkReward => 'Ganjaran';

  @override
  String get obsBenchmarkReport => 'Laporan';

  @override
  String get obsBenchmarkCopyMarkdown => 'Salin markdown';

  @override
  String get obsBenchmarkCopied => 'Laporan disalin ke papan keratan';

  @override
  String get obsBehaviorCaption =>
      'Ini ialah isyarat kekecewaan yang dihuraikan dari mesej anda sendiri — bacaan kesihatan perbualan, bukan skor untuk ejen. Dikira secara setempat; tiada apa yang meninggalkan peranti ini.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Mesej dianalisis';

  @override
  String get obsBehaviorTotalSignals => 'Jumlah isyarat';

  @override
  String get obsBehaviorYelling => 'Menjerit';

  @override
  String get obsBehaviorProfanity => 'Kesat';

  @override
  String get obsBehaviorAnguish => 'Kesakitan';

  @override
  String get obsBehaviorNegation => 'Penafian';

  @override
  String get obsBehaviorRepetition => 'Pengulangan';

  @override
  String get obsBehaviorBlame => 'Menyalahkan';

  @override
  String get obsBehaviorConversationsTitle => 'Perbualan paling kecewa';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Disusun mengikut ketumpatan isyarat merentasi mesej anda.';

  @override
  String get obsBehaviorNoSignals =>
      'Tiada isyarat kekecewaan dikesan — lancar.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count mesej dianalisis';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count isyarat';
  }

  @override
  String get obsAgentStatusIdle => 'Terlengah';

  @override
  String get obsAgentKindSub => 'Sub';

  @override
  String get noChecksOnCommit =>
      'Belum ada semakan dijalankan pada commit ini.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Berjalan — $count tugas',
      one: 'Berjalan — 1 tugas',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semua semakan lulus — $count tugas',
      one: 'Semua semakan lulus — 1 tugas',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Selesai — $count tugas',
      one: 'Selesai — 1 tugas',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total tugas',
      one: '1 tugas',
    );
    return '$failed daripada $_temp0 gagal';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugas',
      one: '1 tugas',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matriks: $jobId';
  }

  @override
  String get jobLogsPending => 'Log akan muncul di sini apabila tugas selesai.';

  @override
  String get jobLogsUnavailable => 'Log tidak tersedia untuk tugas ini.';

  @override
  String get noLogsForStep => 'Tiada log ditangkap untuk langkah ini.';

  @override
  String get jobLogsTruncated => 'Log dipotong — menunjukkan output terkini.';

  @override
  String get fullLog => 'Log penuh';

  @override
  String get copyLogs => 'Salin log';

  @override
  String get resizeGraph => 'Seret untuk mengubah saiz graf';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Dimulakan $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Selesai $time';
  }

  @override
  String get chatBridgesTitle => 'Jambatan sembang';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Sebut bot dalam $provider untuk meletakkan ejen pada sesuatu, atau buat draf tiket dengan $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Sambung $provider';
  }

  @override
  String get chatDisconnectProvider => 'Putuskan';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName dalam $teamName';
  }

  @override
  String get chatStateLive => 'Langsung';

  @override
  String get chatStateConnecting => 'Menyambung…';

  @override
  String get chatStateError => 'Ralat sambungan';

  @override
  String get chatNotConnected => 'Tidak disambungkan';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Penstriman langsung dimatikan untuk apl $provider ini — balasan tiba sebagai satu mesej.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Hanya pentadbir boleh menyambungkan $provider untuk ruang kerja ini.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Cipta apl $provider, kemudian tampal kelayakannya di sini. Control Center menyambung keluar ke $provider, jadi pelayan ini tidak memerlukan alamat awam.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Buka konsol $provider';
  }

  @override
  String get chatOpenSetupGuide => 'Panduan persediaan';

  @override
  String get chatFieldBotToken => 'Token bot';

  @override
  String get chatFieldAppToken => 'Token peringkat apl';

  @override
  String get chatFieldConfigRefreshToken => 'Token konfigurasi apl';

  @override
  String chatFieldOptional(String label) {
    return '$label (pilihan)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Pautkan akaun $provider saya';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Pautkan akaun $provider anda supaya mesej yang anda hantar di sana diatribusikan kepada anda.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Dipautkan ke $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Pautkan akaun $provider anda';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Hantar kod ini kepada bot $provider dalam mesej langsung. Ia berfungsi sekali dan luput dalam 15 minit.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Akaun $provider anda kini dipautkan — mesej yang anda hantar di sana diatribusikan kepada anda.';
  }

  @override
  String get chatLinkedAccounts => 'Akaun dipautkan';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Belum ada yang memautkan akaun $provider mereka.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count akaun dipautkan',
      one: '1 akaun dipautkan',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · dipadankan mengikut e-mel';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · dipautkan dengan kod';
  }

  @override
  String get chatUnlink => 'Nyahpaut';

  @override
  String get chatCustomizeBot => 'Sesuaikan bot';

  @override
  String get chatCustomizeBotDescription =>
      'Namakan semula bot, ubah apa yang dikatakannya tentang dirinya, atau namakan semula perintah slash.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center memerlukan token konfigurasi apl untuk menyunting bot. Sambung semula dan sertakan satu.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Cipta apl $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center boleh mencipta apl $provider untuk anda, dengan kebenaran dan peristiwa yang betul sudah ditetapkan. Anda akan selesai dalam $provider, kemudian tampal kelayakan di sini.';
  }

  @override
  String get chatCreateApp => 'Cipta apl';

  @override
  String get chatCreateAppCta => 'Cipta apl untuk saya';

  @override
  String get chatAppNameLabel => 'Nama apl';

  @override
  String get chatBotDisplayNameLabel =>
      'Nama bot (apa yang ahli taip selepas @)';

  @override
  String get chatDescriptionLabel => 'Perihalan ringkas';

  @override
  String get chatAgentDescriptionLabel => 'Apa yang bot kata ia boleh lakukan';

  @override
  String get chatCommandLabel => 'Perintah slash';

  @override
  String get chatDirectMessages => 'Mesej terus';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Membolehkan ahli bersembang dengan bot dalam DM. Mungkin memerlukan pelan $provider berbayar.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider mencipta apl $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Beberapa langkah tinggal dan hanya $provider yang boleh melakukannya:';
  }

  @override
  String get chatStepAppToken => 'Jana token peringkat apl';

  @override
  String get chatStepInstall => 'Pasang apl';

  @override
  String get chatOpenAppSettings => 'Buka tetapan apl';

  @override
  String get chatContinueToCredentials => 'Tampal kelayakan';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot dikemas kini dalam $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider mengubah kebenaran apl. Pasang semula apl supaya ia berkuat kuasa.';
  }

  @override
  String get chatReinstallApp => 'Pasang semula apl';

  @override
  String chatIconNotEditable(String provider) {
    return 'Ikon bot hanya boleh diubah dalam tetapan apl $provider sendiri.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Anda juga boleh menciptanya dalam $provider sendiri — tiada token diperlukan. Tetapan di atas ikut bersama pautan.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Cipta dalam $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider dibuka dalam penyemak imbas anda dengan konfigurasi ini telah diisi. Cipta apl di sana, kemudian selesaikan langkah ini dan kembali dengan token.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider tidak melaporkan apl mana yang diciptanya, jadi menyesuaikan bot dari sini memerlukan token konfigurasi apl kemudian.';
  }

  @override
  String get chatStepCreateApp => 'Cipta apl dari konfigurasi yang telah diisi';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Pilih ruang kerja dalam $provider dan sahkan.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, dengan skop connections:write.';

  @override
  String get chatStepInstallHint =>
      'Install app → salin token OAuth pengguna bot.';

  @override
  String get aboutAppVersion => 'Versi apl';

  @override
  String get aboutServerVersion => 'Pelayan disambungkan';

  @override
  String get aboutRpcCatalog => 'Katalog RPC';

  @override
  String get aboutServerUnknown => 'Tidak dilaporkan';

  @override
  String get serverStaleTitle =>
      'Pelayan yang dibungkus lebih lama daripada apl ini';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'cc_server yang berjalan ialah $serverVersion manakala apl ini ialah $appVersion. Mulakan semula apl supaya ia mengambil binaan pelayan dibungkus terkini.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Pelayan yang disambungkan lebih lama daripada apl ini';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'cc_server yang disambungkan ialah $serverVersion manakala apl ini ialah $appVersion. Kemas kini pelayan dan mulakan semula proses cc_server-nya.';
  }

  @override
  String get updateCheckButton => 'Semak kemas kini';

  @override
  String get updateChecking => 'Menyemak kemas kini…';

  @override
  String get updateUpToDate => 'Anda sudah terkini';

  @override
  String get updateDeferredBusy =>
      'Kemas kini sedia tetapi mesyuarat sedang merakam — ia akan meminta selepas tamat.';

  @override
  String get updateOpenedReleasesPage =>
      'Membuka halaman keluaran dalam penyemak imbas anda.';

  @override
  String get updateCheckFailed => 'Semakan kemas kini gagal';

  @override
  String updateAvailableVersion(String version) {
    return 'Versi $version tersedia.';
  }

  @override
  String get updateBannerTitle => 'Control Center baharu tersedia';

  @override
  String get updateBannerRefresh => 'Muat semula';

  @override
  String get updateBlockedRecording =>
      'Muat semula dijeda semasa mesyuarat merakam — ia akan dimuat semula apabila tamat.';

  @override
  String get settingsScopeYou => 'Anda';

  @override
  String get settingsScopeWorkspace => 'Ruang kerja';

  @override
  String get settingsScopeServer => 'Pelayan';

  @override
  String get settingsProfile => 'Profil & identiti';

  @override
  String get settingsYourDevices => 'Peranti anda';

  @override
  String get settingsWorkspaceGeneral => 'Umum';

  @override
  String get settingsServerConnection => 'Sambungan & status';

  @override
  String get settingsModelProviders => 'Penyedia model';

  @override
  String get settingsVoiceModels => 'Model suara & mesyuarat';

  @override
  String get settingsDiagnostics => 'Diagnostik & privasi';

  @override
  String get settingsAbout => 'Perihal';

  @override
  String get settingsProfileDescription =>
      'Nama, e-mel dan identiti git anda dalam ruang kerja ini. Menukar ruang kerja menukar overlay ini; nama pengguna, log masuk dan peranti kekal pada akaun anda dalam Anda → Profil.';

  @override
  String get settingsServerConnectionDescription =>
      'Pelayan mana yang klien ini bercakap dengannya, dan bagaimana pelayan ini dikongsi (mDNS, terowong, geganti).';

  @override
  String get settingsAboutDescription => 'Identiti binaan dan kemas kini.';

  @override
  String get settingsDiagnosticsDescription =>
      'Pengasingan, pengindeksan, penyegerakan, pengelogan dan pelaporan ranap untuk pemasangan ini.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Dasar dan konvensyen yang dikongsi oleh semua orang dalam ruang kerja ini.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Templat nota dan suara tersimpan untuk mesyuarat dalam ruang kerja ini.';

  @override
  String get settingsWorkspacePolicyLabel => 'Polisi ruang kerja';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Digunakan pada setiap ahli dan setiap ejen dalam ruang kerja ini.';

  @override
  String get settingsSecretGlobsLabel => 'Pengecualian laluan rahsia';

  @override
  String get settingsSecretGlobsHelp =>
      'Satu glob setiap baris. Laluan ini disembunyikan daripada pemapar dan tetamu pada permukaan yang membawa kod, di atas lalai terbina.';

  @override
  String get settingsReviewConcurrencyLabel => 'Fan-out semakan';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Berapa ramai penyemak dihantar secara selari apabila tiada kiraan eksplisit diberikan.';

  @override
  String get settingsReviewLevelLabel => 'Tahap semakan';

  @override
  String get settingsReviewLevelHelp =>
      'Seberapa mendalam semakan AI, dan berapa banyak yang dijumpainya dilaporkan di hadapan. Tiada apa yang dibuang — tahap lebih ringan mengumpulkan penemuan kecil dan bukan menggugurkannya.';

  @override
  String get reviewLevelLight => 'Ringan';

  @override
  String get reviewLevelBalanced => 'Seimbang';

  @override
  String get reviewLevelThorough => 'Menyeluruh';

  @override
  String get reviewLevelLightHint =>
      'Satu penyemak. Hanya apa yang penting dilaporkan di hadapan.';

  @override
  String get reviewLevelBalancedHint =>
      'Tiga penyemak meliputi QA, seni bina dan pelaksanaan.';

  @override
  String get reviewLevelThoroughHint =>
      'Menambah pakar keselamatan dan prestasi, dan melaporkan segala yang dijumpai.';

  @override
  String get askAiReviewAtLevel => 'Semak pada tahap berbeza';

  @override
  String get reviewFindingResolve => 'Diperbaiki';

  @override
  String get reviewFindingResolveHint =>
      'Tandakan penemuan ini sebagai diperbaiki. Ia berhenti dikira terhadap semakan.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Pengulas $number';
  }

  @override
  String get reviewFindingDismiss => 'Tolak';

  @override
  String get reviewFindingDismissHint =>
      'Bukan masalah sebenar. Penyemak berhenti menandakan corak ini pada PR akan datang.';

  @override
  String get reviewFindingReopen => 'Buka semula';

  @override
  String get reviewFindingStatusUndoLabel => 'Status penemuan';

  @override
  String get reviewFindingDismissTitle => 'Tolak penemuan ini';

  @override
  String get reviewFindingDismissReasonHint =>
      'Mengapa ini tidak terpakai? Penyemak akan membacanya.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Tidak dapat mengemas kini penemuan: $error';
  }

  @override
  String get reviewStaleTitle => 'Semakan ini lapuk';

  @override
  String get reviewStaleBody =>
      'Pull request telah bergerak sejak semakan ini dijalankan. Penemuan mungkin menunjuk pada kod yang tidak lagi wujud.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Disemak pada $sha';
  }

  @override
  String get reviewStaleRerun => 'Semak lagi';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Semakan lapuk pada #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title mempunyai commit baharu sejak semakan terakhirnya.';
  }

  @override
  String get reviewCategorySecurity => 'Keselamatan';

  @override
  String get reviewCategoryStability => 'Kestabilan';

  @override
  String get reviewCategoryDataIntegrity => 'Integriti data';

  @override
  String get reviewCategoryCorrectness => 'Ketepatan';

  @override
  String get reviewCategoryPerformance => 'Prestasi';

  @override
  String get reviewCategoryMaintainability => 'Kebolehselenggaraan';

  @override
  String get reviewEffortQuickWin => 'Kemenangan pantas';

  @override
  String get reviewEffortModerate => 'Sederhana';

  @override
  String get reviewEffortHeavyLift => 'Angkatan berat';

  @override
  String get reviewProposedFix => 'Pembetulan dicadangkan';

  @override
  String get reviewAiAgentPrompt => 'Prompt untuk ejen AI';

  @override
  String get reviewCopyAiPrompt => 'Salin prompt';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Hanya pentadbir ruang kerja boleh mengubah ini.';

  @override
  String get settingsModelsTitle => 'Model';

  @override
  String get settingsModelsDescription =>
      'Model dan usaha yang diterima oleh larian apabila tiada yang menamakannya, dan model yang digunakan oleh tugas pendek.';

  @override
  String get settingsModelsDefaultTitle => 'Model lalai';

  @override
  String get settingsModelsDefaultDescription =>
      'Perbualan, nod pipeline dan jadual yang tidak menamakan model berjalan dengan model ini. Perbualan boleh menukarnya pada bila-bila masa.';

  @override
  String get settingsModelsDefaultUnset => 'Tidak ditetapkan';

  @override
  String get settingsModelsDefaultMissing =>
      'Tanpa lalai, larian yang tidak menamakan model ditolak sehingga seseorang memilih satu.';

  @override
  String get settingsModelsSmallTaskTitle => 'Model untuk tugas pendek';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Tajuk, ringkasan dan tugas pendek lain menggunakan model ini. Automatik memilih model pantas daripada pembekal model lalai.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatik';

  @override
  String get workspaceBudgetTitle => 'Bajet bulanan';

  @override
  String get workspaceBudgetDescription =>
      'Jumlah maksimum yang boleh dibelanjakan oleh larian ruang kerja ini dalam satu bulan kalendar, dikira dalam UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent dibelanjakan daripada $limit bulan ini ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent dibelanjakan bulan ini. Tiada had ditetapkan.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Had bulanan';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Masukkan jumlah melebihi sifar, sehingga $max.';
  }

  @override
  String get workspaceBudgetSave => 'Simpan had';

  @override
  String get workspaceBudgetRemove => 'Buang had';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Tahan larian tanpa pengawasan pada had';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Apabila perbelanjaan bulan ini mencapai had, larian yang bermula tanpa ada orang menaipnya (jadual, matlamat, balasan permintaan tarik, laporan daripada perbualan anak) menunggu sehingga 7 hari untuk had yang lebih tinggi atau bulan seterusnya, dan ejen tidak boleh memulakan perbualan anak. Larian yang sedang berjalan akan selesai, dan mesej yang dihantar oleh orang tetap memulakan larian. Apabila dimatikan, mencapai had hanya merekodkan amaran.';

  @override
  String get workspaceBudgetBlockedTitle => 'Had bulanan telah dicapai';

  @override
  String get workspaceBudgetBlockedBody =>
      'Larian yang tidak dimulakan oleh orang sedang menunggu dan ejen tidak boleh memulakan perbualan anak. Naikkan atau alih keluar had untuk membebaskannya, atau tunggu bulan seterusnya.';

  @override
  String get chatMyAccountsTitle => 'Akaun sembang dipautkan';

  @override
  String get settingsServerSso => 'Daftar masuk tunggal';

  @override
  String get settingsServerSsoDescription =>
      'Log masuk SAML dan OpenID Connect dengan peruntukan pengguna';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Pengguna boleh log masuk dengan penyedia ini';

  @override
  String get ssoEnabledDescriptionOn => 'Log masuk langsung untuk penyedia ini';

  @override
  String get ssoIdpMetadataLabel => 'XML metadata IdP';

  @override
  String get ssoIdpMetadataHint => 'tampal XML EntityDescriptor IdP';

  @override
  String get ssoEmailAttributeLabel => 'Atribut e-mel';

  @override
  String get ssoDisplayNameAttributeLabel => 'Atribut nama paparan';

  @override
  String get ssoGroupsAttributeLabel => 'Atribut kumpulan';

  @override
  String get ssoIssuerLabel => 'URL penerbit';

  @override
  String get ssoClientIdLabel => 'Client ID';

  @override
  String get ssoGroupsClaimLabel => 'Tuntutan kumpulan';

  @override
  String get ssoAutoMemberLabel =>
      'Tambah pengguna ke setiap ruang kerja pada log masuk pertama';

  @override
  String get ssoAutoMemberDescription =>
      'Matikan untuk memerlukan jemputan setiap ruang kerja';

  @override
  String get ssoAllowJitLabel =>
      'Peruntukkan pengguna tidak diketahui pada log masuk pertama';

  @override
  String get ssoAllowJitDescription =>
      'Matikan untuk menolak pengguna tanpa akaun sedia ada';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Terima log masuk tidak diminta (dimulakan IdP)';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Ketat untuk portal IdP yang melancarkan apl secara langsung';

  @override
  String get ssoWantResponseSignedLabel =>
      'Memerlukan sampul jawapan yang ditandatangani';

  @override
  String get ssoWantResponseSignedDescription =>
      'Tandatangan penegasan sentiasa diperlukan';

  @override
  String get ssoTestConnectionButton => 'Uji sambungan';

  @override
  String get ssoTestConnectionOk => 'Sambungan berfungsi:';

  @override
  String get ssoCopySpMetadata => 'Salin metadata SP';

  @override
  String get ssoCopySpMetadataDone => 'Metadata SP disalin ke papan keratan';

  @override
  String get ssoSavedToast => 'Tetapan daftar masuk tunggal disimpan';

  @override
  String get ssoUnavailable =>
      'Pelayan ini tidak mendedahkan tetapan daftar masuk tunggal. Kemas kini binari pelayan dan cuba lagi.';

  @override
  String get ssoScimCardTitle => 'Peruntukan pengguna (SCIM)';

  @override
  String get ssoScimDescription =>
      'Arahkan penyambung SCIM penyedia identiti anda ke titik akhir di bawah dengan token pembawa. Nyahperuntukan menarik balik sesi dan akses ruang kerja dalam beberapa saat. Pelayan mesti boleh dicapai oleh IdP (terowong atau URL awam).';

  @override
  String get ssoScimEndpoint => 'Titik akhir SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Tetapkan URL awam pelayan atau dayakan terowong dahulu';

  @override
  String get ssoScimRegenerate => 'Jana semula token';

  @override
  String get ssoScimRegenerateConfirm =>
      'Jana token pembawa SCIM baharu? Token sebelumnya berhenti berfungsi dengan segera.';

  @override
  String get ssoScimTokenTitle => 'Token pembawa';

  @override
  String get ssoScimTokenPresent => 'Token dikonfigurasikan';

  @override
  String get ssoScimTokenAbsent =>
      'Belum ada token — jana satu untuk mendayakan SCIM';

  @override
  String get ssoScimTokenOnce => 'Token SCIM (ditunjukkan sekali)';

  @override
  String ssoSignInWith(String provider) {
    return 'Log masuk dengan $provider';
  }

  @override
  String get ssoOpensBrowser =>
      'Membuka penyemak imbas anda untuk menyelesaikan log masuk';

  @override
  String get ssoWaitingForBrowser =>
      'Menunggu penyemak imbas anda menyelesaikan log masuk…';

  @override
  String get ssoBrowserOpenFailed =>
      'Tidak dapat membuka penyemak imbas anda untuk daftar masuk tunggal';

  @override
  String get ssoUseManualPairing =>
      'Log masuk dengan jemputan atau kunci pasangan sebaliknya';

  @override
  String get ssoHideManualPairing => 'Sembunyi pasangan manual';

  @override
  String get ssoClientIdHint => 'Klien awam (PKCE) — tiada rahsia diperlukan';

  @override
  String get ssoClientSecretLabel => 'Rahsia klien (pilihan)';

  @override
  String get ssoClientSecretHintUnset =>
      'Hanya diperlukan untuk klien IdP sulit';

  @override
  String get ssoClientSecretHintSet =>
      'Rahsia disimpan — biarkan kosong untuk mengekalkannya';

  @override
  String get ssoPairingToggle =>
      'Benarkan pasangan manual (kod jemputan dan kunci pasangan)';

  @override
  String get ssoPairingToggleDescription =>
      'Matikan untuk menjadikan penyertaan daftar masuk tunggal sahaja — peranti baharu tiba melalui log masuk SSO; peranti sedia ada kekal berfungsi';

  @override
  String get ssoPairConfirmTitle => 'Sambung ke pelayan?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Kelayakan log masuk untuk $server tiba, tetapi tiada log masuk dimulakan dari apl ini. Sambung ke pelayan ini?';
  }

  @override
  String get ssoPairConfirmConnect => 'Sambung';

  @override
  String get ssoPairConfirmCancel => 'Abaikan';

  @override
  String get forgeConnections => 'Hos kod';

  @override
  String get connect => 'Sambung';

  @override
  String get disconnect => 'Putuskan';

  @override
  String get notConnected => 'Tidak disambungkan';

  @override
  String get checkingConnection => 'Menyemak sambungan…';

  @override
  String forgeTokenTitle(String forge) {
    return 'Token $forge';
  }

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsAudioDescription =>
      'Mikrofon, dikte, pengesanan mesyuarat dan output landskap bunyi.';

  @override
  String get audioDevicesSection => 'Peranti audio';

  @override
  String get inputProfileSection => 'Profil input';

  @override
  String get inputProfileVoiceIsolation => 'Pengasingan suara';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Suara anda di hadapan. Muzik, video dan bunyi lain di sekeliling anda dikurangkan sebelum dikte dan mesyuarat ditranskripsikan.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Mikrofon seperti sedia ada, tanpa sebarang pemprosesan. Sesuai untuk bilik yang senyap, atau mikrofon yang sudah sedia membersihkan bunyinya sendiri.';

  @override
  String get inputProfileCustom => 'Tersuai';

  @override
  String get inputProfileCustomHint => 'Pilih sendiri pemprosesannya.';

  @override
  String get inputProfileEchoCancellation => 'Pembatalan gema';

  @override
  String get inputProfileEchoCancellationHint =>
      'Menyingkirkan bunyi yang dimainkan oleh komputer ini daripada mikrofon, supaya video atau panggilan tidak ditulis seolah-olah anda yang bercakap.';

  @override
  String get inputProfileNoiseSuppression => 'Penindasan bunyi bising';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Mengurangkan bunyi yang bukan suara anda sebelum ia ditranskripsikan.';

  @override
  String get voiceInputBehaviorSection => 'Dikte dan mesyuarat';

  @override
  String get audioOutputDeviceTitle => 'Peranti output';

  @override
  String get audioOutputDefaultHint =>
      'Semua bunyi apl dimainkan melalui output lalai sistem.';

  @override
  String get audioOutputGone =>
      'Peranti output yang dipilih tidak lagi disambungkan — lalai sistem digunakan sehingga anda memilih yang lain.';

  @override
  String get reviewHubIntroBody =>
      'Ejen menganalisis diff, memetakan kawasan perubahan dan mencapai keputusan konsensus.';

  @override
  String get reviewHubAlreadyRunning =>
      'Semakan sudah berjalan untuk pull request ini';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Sejak semakan terakhir: $resolved diselesaikan · $added baharu · $open masih terbuka';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Sebelumnya disemak pada $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Hantar $count penemuan kepada ejen';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Hantar $count yang dipilih kepada ejen';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Komen $count yang dipilih';
  }

  @override
  String get webConnectStayConnected => 'Kekal disambungkan pada peranti ini';

  @override
  String get webConnectStayConnectedDetail =>
      'Kekal disambungkan pada peranti ini (menyimpan kunci anda dalam penyemak imbas ini)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Gagal mencipta ruang kerja: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'di-commit $relative';
  }

  @override
  String get newConversation => 'Perbualan baharu';

  @override
  String get untitledConversation => 'Perbualan tanpa tajuk';

  @override
  String get conversationTitleOptionalHint =>
      'Pilihan — biarkan kosong dan model tajuk menamakannya secara automatik';

  @override
  String get contentSynthesizerUnavailable =>
      'Ejen Content synthesizer tiada atau tiada runner yang berfungsi';

  @override
  String get conversationTitleGenerate => 'Jana';

  @override
  String get conversationTitleNoMessages =>
      'Hantar mesej dahulu. Tajuk dijana daripadanya.';

  @override
  String get conversationTitleGenerateFailed =>
      'Tidak dapat menjana tajuk. Cuba lagi.';

  @override
  String get startThread => 'Mula benang';

  @override
  String get deleteSpaceConfirm => 'Padam ruang ini? Semua mesej akan hilang.';

  @override
  String threadTabTitle(String title) {
    return 'Benang: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balasan',
      one: '1 balasan',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Balasan terakhir $time';
  }

  @override
  String get signInAgain => 'Log masuk semula';

  @override
  String get forgeSignInBannerTitle =>
      'Hos kod tidak disambungkan dalam ruang kerja ini';

  @override
  String get forgeSignInBannerBody =>
      'Log masuk telah tamat tempoh atau dibatalkan, atau ruang kerja ini menggunakan GitHub App sendiri. Pull request, semakan dan penyegerakan repositori dijeda sehingga anda log masuk.';

  @override
  String get forgeSignInBannerAction => 'Log masuk';

  @override
  String get ticketing => 'Tiket';

  @override
  String get ticketingProviderHelp =>
      'Di mana tiket anda tinggal. Setempat mengekalkannya dalam Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (tidak lama lagi)';
  }

  @override
  String get ticketProviderLocal => 'Setempat';

  @override
  String get providerApps => 'Apl penyedia';

  @override
  String get providerAppsDescription =>
      'Aplikasi yang didaftarkan sendiri oleh pelayan ini dengan setiap penyedia. Orang log masuk melaluinya, dan kerja latar seperti webhook, tinjauan dan penyegerakan berjalan padanya, tidak sekali-kali pada log masuk seseorang.';

  @override
  String get providerAppId => 'ID apl';

  @override
  String get providerPrivateKey => 'Kunci peribadi';

  @override
  String get providerClientId => 'ID klien';

  @override
  String get providerClientSecret => 'Rahsia klien';

  @override
  String get providerCallbackUrl => 'URL panggil balik';

  @override
  String get providerAppFullyConfigured =>
      'Pelayan boleh bertindak sebagai dirinya, dan orang boleh log masuk.';

  @override
  String get providerAppServerOnly =>
      'Pelayan boleh bertindak sebagai dirinya. Tambah ID klien dan rahsia untuk membenarkan orang log masuk.';

  @override
  String get providerAppSignInOnly =>
      'Orang boleh log masuk. Kerja latar belakang jatuh kepada kelayakan mereka.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Kelayakan berfungsi. Dipasang pada: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Tiada penyemak imbas dapat dibuka. Salin pautan dan selesaikan log masuk sendiri.';

  @override
  String get contextUsage => 'Penggunaan konteks';

  @override
  String get contextUsageFull => 'penuh';

  @override
  String get contextUsageTokens => 'token';

  @override
  String get contextSeeMore => 'Lihat lagi';

  @override
  String get contextSegmentSystemPrompt => 'Prompt sistem';

  @override
  String get contextSegmentRules => 'Peraturan';

  @override
  String get contextSegmentSkills => 'Kemahiran';

  @override
  String get contextSegmentToolDefinitions => 'Takrifan alat';

  @override
  String get contextSegmentMcpTools => 'Alat MCP & dinamik';

  @override
  String get contextSegmentDeferredTools => 'Alat dimuatkan atas permintaan';

  @override
  String get contextSegmentSubagents => 'Perbualan anak';

  @override
  String get contextSegmentMemory => 'Memori';

  @override
  String get contextSegmentConversation => 'Perbualan';

  @override
  String get contextSegmentRunner => 'Prompt pelari, alatan dan kerja giliran';

  @override
  String get contextUsageMeasured => 'Dilaporkan oleh panggilan model terakhir';

  @override
  String get contextUsageEstimated =>
      'Anggaran sehingga larian melaporkan penggunaan';

  @override
  String get contextExplorerTitle => 'Konteks';

  @override
  String get contextExplorerEverything => 'Semua';

  @override
  String get contextExplorerSelectPart =>
      'Pilih bahagian untuk memeriksa kandungannya';

  @override
  String get contextExplorerUnavailable => 'Pecahan konteks tidak tersedia';

  @override
  String get contextRetry => 'Cuba semula';

  @override
  String get settingsFieldOptional => 'Pilihan';

  @override
  String get settingsFilterHint => 'Tapis senarai ini';

  @override
  String get settingsValueNotAvailable => 'Belum tersedia';

  @override
  String get settingsNoEntriesYet => 'Belum ada apa di sini';

  @override
  String get settingsChangedBadge => 'Berubah';

  @override
  String get ssoConnectionCardDescription =>
      'Pilih bagaimana orang log masuk ke pelayan ini, kemudian hidupkan sambungan itu.';

  @override
  String get ssoUseSamlForSignIn => 'Gunakan SAML untuk log masuk';

  @override
  String get ssoUseOidcForSignIn => 'Gunakan OpenID Connect untuk log masuk';

  @override
  String get ssoSaveConnection => 'Simpan sambungan';

  @override
  String get ssoStateLive => 'Langsung';

  @override
  String get ssoStateConfiguredOff => 'Dikonfigurasikan, mati';

  @override
  String get ssoStateOnIncomplete => 'Hidup, tidak lengkap';

  @override
  String get ssoStateActive => 'Aktif';

  @override
  String get ssoStateAllowed => 'Dibenarkan';

  @override
  String get ssoStateNoToken => 'Tiada token';

  @override
  String get ssoSummaryDirectorySync => 'Segerak direktori';

  @override
  String get ssoSummaryManualPairing => 'Pasangan manual';

  @override
  String get ssoNoMethodLiveNote =>
      'Tiada kaedah log masuk langsung. Peranti baharu menyertai dengan jemputan atau kunci pasangan sehingga anda mengkonfigurasikan sambungan dan menghidupkannya.';

  @override
  String get ssoMethodSamlBlurb =>
      'Untuk penyedia identiti yang bercakap SAML 2.0, seperti Okta, Entra ID atau Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Untuk penyedia identiti yang bercakap OpenID Connect. Biasanya yang lebih mudah daripada dua untuk disediakan.';

  @override
  String get ssoGroupIdentityProvider => 'Penyedia identiti';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Dari mana penegasan datang, dan bagaimana pelayan ini mengesahkannya.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Penerbit mana yang pelayan ini percayai, dan klien yang ia sahkan sebagai.';

  @override
  String get ssoSpEntityIdShortLabel => 'ID entiti SP';

  @override
  String get ssoSpEntityIdDescription =>
      'Biarkan kosong untuk memperolehnya dari URL pelayan.';

  @override
  String get ssoIssuerDescription =>
      'URL asas yang menyajikan dokumen penemuan penyedia.';

  @override
  String get ssoSecretStored => 'Disimpan';

  @override
  String get ssoGroupHandoff => 'Apa yang penyedia identiti anda perlukan';

  @override
  String get ssoGroupHandoffDescription =>
      'Tampal ini ke dalam aplikasi yang anda cipta di penyedia anda.';

  @override
  String get ssoOriginUnknownTitle =>
      'Pelayan ini tidak mengetahui URL awamnya';

  @override
  String get ssoOriginUnknownBody =>
      'URL log masuk dan panggil balik dibina daripadanya, jadi penyedia anda tidak dapat mencapai pelayan ini sehingga satu ditetapkan. Tambah URL awam atau dayakan terowong di bawah Pelayan → Sambungan.';

  @override
  String get ssoAcsUrlLabel => 'URL perkhidmatan pengguna penegasan (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'Di mana penyedia anda menyiarkan penegasan yang ditandatangani.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'ID entiti penyedia perkhidmatan';

  @override
  String get ssoMetadataUrlLabel => 'URL metadata SP';

  @override
  String get ssoMetadataUrlDescription =>
      'Penyedia yang mengimport metadata boleh mengambilnya dari sini sebaliknya.';

  @override
  String get ssoRedirectUriLabel => 'URI ubah hala';

  @override
  String get ssoRedirectUriDescription =>
      'Tambah ini ke URI ubah hala yang dibenarkan pada aplikasi penyedia anda.';

  @override
  String get ssoSignInUrlLabel => 'URL log masuk';

  @override
  String get ssoSignInUrlDescription =>
      'Hantar orang ke sini untuk memulakan log masuk daftar masuk tunggal.';

  @override
  String get ssoGroupAttributeMapping => 'Pemetaan atribut';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Tuntutan mana yang membawa setiap medan. Kekalkan lalai melainkan penyedia anda menamakannya semula.';

  @override
  String get ssoGroupAccess => 'Akses dan peranan';

  @override
  String get ssoGroupAccessDescription =>
      'Apa yang seseorang yang log masuk berjaya dibenarkan lakukan.';

  @override
  String get ssoDefaultRoleShortLabel => 'Peranan lalai';

  @override
  String get ssoDefaultRoleDescription =>
      'Diberikan kepada sesiapa yang kumpulannya tidak sepadan dengan pemetaan di bawah.';

  @override
  String get ssoRoleMapShortLabel => 'Pemetaan kumpulan ke peranan';

  @override
  String get ssoRoleMapDescription =>
      'Kumpulan yang sepadan pertama menang. Pemilik tidak boleh diberikan dengan cara ini.';

  @override
  String get ssoRoleMapGroupHint => 'Nama kumpulan dari penyedia anda';

  @override
  String get ssoRoleMapAdd => 'Tambah pemetaan';

  @override
  String get ssoRoleMapEmpty =>
      'Tiada pemetaan — semua orang mendapat peranan lalai.';

  @override
  String get ssoClockSkewShortLabel => 'Penyimpangan jam';

  @override
  String get ssoClockSkewDescription =>
      'Saat toleransi pada cap masa penegasan. 90 sesuai kebanyakan penyedia.';

  @override
  String get ssoScimGenerate => 'Jana token';

  @override
  String get ssoScimTokenOnceBody =>
      'Disalin ke papan keratan anda. Ia ditunjukkan sekali dan tidak dapat dipulihkan, jadi tampalkannya ke penyedia anda sekarang.';

  @override
  String get ssoPairingCardTitle => 'Pasangan manual';

  @override
  String get ssoPairingCardDescription =>
      'Cara lain ke pelayan ini: kod jemputan dan kunci pasangan, untuk peranti yang tidak melalui daftar masuk tunggal.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count daripada $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Tiada penyedia disambungkan, jadi masa larian ejen terbina tiada apa untuk dijalankan. Tambah kunci API atau log masuk ke satu di bawah.';

  @override
  String get providersFilterHint => 'Tapis penyedia';

  @override
  String get providersNoneMatch => 'Tiada yang sepadan dengan penapis ini';

  @override
  String get providerDeniedHereTitle => 'Ditolak dalam ruang kerja ini';

  @override
  String get providerDeniedHereBody =>
      'Ejen di sini tidak dapat menggunakan penyedia ini, walaupun ia disambungkan. Ruang kerja lain tidak terjejas.';

  @override
  String get providerNeedsSignIn => 'Log masuk untuk menggunakan penyedia ini';

  @override
  String get providerNeedsApiKey =>
      'Tambah kunci API untuk menggunakan penyedia ini';

  @override
  String get providerApiKeyLabel => 'Kunci API';

  @override
  String get providerGenerationDefaults => 'Lalai penyedia';

  @override
  String get providerNoModelsYet =>
      'Belum ada model dilaporkan. Sambungkan penyedia, kemudian segerak.';

  @override
  String get providerModelsFilterHint => 'Tapis model';

  @override
  String get adaptersNoneReadyNote =>
      'Tiada CLI pelari yang dikatalog dijumpai pada mesin ini. Pasang satu, kemudian muat semula.';

  @override
  String get adaptersFilterHint => 'Tapis pelari';

  @override
  String get adaptersLaunchGroup => 'Lancarkan';

  @override
  String get adaptersLaunchGroupDescription =>
      'Apa yang pelari ini diberikan apabila ejen memulakannya. Tetapkan ini sebelum memasang CLI jika anda mahu.';

  @override
  String get adaptersEnvNone => 'Tiada ditetapkan';

  @override
  String adaptersEnvCount(int count) {
    return '$count ditetapkan';
  }

  @override
  String get adapterArgumentsDescription =>
      'Ditambah pada baris perintah pelari pada setiap pelancaran.';

  @override
  String get settingsStateFailed => 'Gagal';

  @override
  String get providerAppsGroupServer => 'Bertindak sebagai pelayan';

  @override
  String get providerAppsGroupServerDescription =>
      'Digunakan oleh ruang kerja yang mengikut apl log masuk pelayan ini. Ruang kerja yang menggunakan apl sendiri menyediakan App-nya di bawah Ruang kerja → Integrasi.';

  @override
  String get providerAppsGroupPrConversations => 'Perbualan pull request';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Cara pembangun boleh berkomunikasi dengan pelayan ini di GitHub dalam ruang kerja yang mengikut pelayan ini. Ruang kerja yang menggunakan apl sendiri mempunyai bot sendiri di bawah Ruang kerja → Integrasi. Berfungsi tanpa webhook atau URL awam; pelayan membuat tinjauan secara berkala.';

  @override
  String get providerAppBotLogin => 'Log masuk bot';

  @override
  String get providerAppBotLoginEmpty =>
      'Uji sambungan untuk menyelesaikan log masuk bot.';

  @override
  String get providerAppAskOnGitHub => 'Bertanya di GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Sebut log masuk bot di atas dalam komen pull request — akhiran [bot] adalah pilihan — untuk meminta semakan atau bertanya soalan, balas dalam benang semakannya, atau tambah label `ai-review` untuk meminta semakan.';

  @override
  String get providerAppsGroupSignIn => 'Melog masuk orang';

  @override
  String get providerAppsGroupSignInDescription =>
      'Membolehkan setiap ahli menyambungkan akaun sendiri dan mendapat kelayakan sendiri.';

  @override
  String get providerAppCapActsAsServer => 'Bertindak sebagai pelayan';

  @override
  String get providerAppCapSignsIn => 'Melog masuk orang';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Alat';

  @override
  String get guardrailFamilyFiles => 'Fail';

  @override
  String get guardrailFamilyGit => 'Git dan pull request';

  @override
  String get guardrailFamilyMachine => 'Mesin dan rangkaian';

  @override
  String get guardrailFamilyControl => 'Rahsia dan ruang kerja';

  @override
  String get guardrailScopeFieldLabel => 'Menyunting peraturan untuk';

  @override
  String get guardrailScopeFieldDescription =>
      'Skop yang lebih sempit menang atas yang lebih luas. Peraturan yang ditetapkan di sini digunakan di atas apa yang diwarisi.';

  @override
  String get guardrailClearAllHere => 'Kosongkan semua';

  @override
  String get guardrailFamilyCommands => 'Arahan';

  @override
  String get guardrailStandingApproval => 'Kelulusan sementara';

  @override
  String guardrailEntryAllow(String what) {
    return 'Dibenarkan untuk $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Tanya dahulu untuk $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Ditolak untuk $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'cawangan $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'laluan $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'hos $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'arahan $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'alat $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'arahan yang bermula dengan $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'paling banyak $count sekali gus';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'paling banyak $amount sen';
  }

  @override
  String get guardrailCoversEverything => 'setiap tindakan jenis ini';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'oleh $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'tamat $time';
  }

  @override
  String get guardrailEntryNoEnd => 'sehingga ditarik balik';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Tarik balik: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'Tidak dapat menarik balik. Cuba lagi.';

  @override
  String get guardrailEntryInactive => 'tidak berkuat kuasa semasa ditolak';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dibenarkan dalam $count kes yang disenaraikan di bawah',
      one: 'Dibenarkan dalam 1 kes yang disenaraikan di bawah',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kelulusan sementara untuk seluruh ruang kerja turut terpakai di sini.',
      one:
          '1 kelulusan sementara untuk seluruh ruang kerja turut terpakai di sini.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kelulusan sementara ditetapkan untuk Ruang atau Ejen tertentu. Pilih Ruang atau Ejen di atas untuk melihatnya.',
      one:
          '1 kelulusan sementara ditetapkan untuk satu Ruang atau Ejen. Pilih Ruang atau Ejen di atas untuk melihatnya.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Kotak pasir';

  @override
  String get sandboxingCardDescription =>
      'Sama ada kerja ejen berjalan terasing daripada hos ini, dan apa yang ejen terasing masih boleh capai.';

  @override
  String get sandboxBackendNoneActive => 'Hos, tiada pengasingan';

  @override
  String get sandboxSummaryHost => 'Hos';

  @override
  String get sandboxGroupIsolation => 'Pengasingan';

  @override
  String get sandboxGroupIsolationDescription =>
      'Di mana proses ejen dan tulisan fail sebenarnya berlaku.';

  @override
  String get sandboxGroupAgentActions => 'Perkara yang boleh dilakukan ejen';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Sama ada push, membuka pull request dan mengakses rangkaian dibenarkan, perlu ditanya dahulu atau ditolak ditetapkan dalam kebenaran ejen.';

  @override
  String get sandboxBackendFieldDescription =>
      'Auto memilih yang paling kuat yang hos ini sokong. Pinkan satu supaya ia tidak berubah di bawah anda.';

  @override
  String get sandboxSummaryInForce => 'Berkuat kuasa';

  @override
  String get rigsInstallHintLabel => 'Cara memasangnya';

  @override
  String get rigsStarting => 'Memulakan';

  @override
  String get rigsResidentMemory => 'Memori residen';

  @override
  String get notInstalledLabel => 'Tidak dipasang';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method mempunyai perubahan yang belum disimpan';
  }

  @override
  String get collapseComment => 'Runtuhkan komen';

  @override
  String get expandComment => 'Kembangkan komen';

  @override
  String get suggestedChange => 'Perubahan dicadangkan';

  @override
  String get emptyComment => 'Komen kosong';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balasan',
      one: '1 balasan',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perbualan belum selesai',
      one: '1 perbualan belum selesai',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Semakan tertunda';

  @override
  String failedToResolveConversation(String error) {
    return 'Tidak dapat mengemas kini perbualan: $error';
  }

  @override
  String get addSingleComment => 'Tambah komen tunggal';

  @override
  String get addToReview => 'Tambah ke semakan';

  @override
  String get startAReview => 'Mula semakan';

  @override
  String get commentModeAgent => 'Ejen';

  @override
  String get commentModeComment => 'Komen';

  @override
  String get commentModeReview => 'Semakan';

  @override
  String get commentDestination => 'Destinasi komen';

  @override
  String get commentHintAgent => 'Hantar kepada ejen…';

  @override
  String get commentHintReview => 'Tambah ke semakan…';

  @override
  String get reviewNeedsABody =>
      'Tulis ringkasan atau bariskan komen sebaris dahulu';

  @override
  String get reviewSubmitted => 'Semakan diserahkan';

  @override
  String get finishYourReview => 'Selesaikan semakan anda';

  @override
  String get commentVerdict => 'Komen';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komen tertunda',
      one: '1 komen tertunda',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'dan $count lagi';
  }

  @override
  String get queuedCommentHint =>
      'Komen ini keluar apabila anda menyerahkan semakan anda.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Baris $start hingga $end';
  }

  @override
  String get claudeAccountsTitle => 'Akaun Claude Code';

  @override
  String get claudeAccountsDescription =>
      'Setiap akaun ialah log masuk Claude Code yang berasingan. Larian menggunakan akaun yang dilampirkan di bawah, mengikut urutan ini.';

  @override
  String get claudeAccountsEmpty => 'Belum ada akaun';

  @override
  String get claudeAccountAdd => 'Tambah akaun';

  @override
  String get claudeAccountSignIn => 'Log masuk';

  @override
  String get claudeAccountSignInAgain => 'Log masuk semula';

  @override
  String get claudeAccountSignInHint =>
      'Jalankan ini dalam terminal pada pelayan. Ia membuka penyemak imbas untuk menyelesaikan log masuk, dan menulis kelayakan ke dalam direktori akaun ini.';

  @override
  String get claudeAccountSignedOut => 'Telah log keluar';

  @override
  String get claudeAccountExpired => 'Log masuk luput';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Log masuk luput pada $when. Log masuk semula untuk menggunakan akaun ini.';
  }

  @override
  String get claudeAccountMakeDefault => 'Jadikan lalai';

  @override
  String get claudeAccountDefault => 'Lalai';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Buang $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Ini mengeluarkan akaun dan memadam direktorinya pada pelayan. Log masuk itu sendiri tidak terjejas.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Tidak dapat menyemak akaun ini: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% digunakan';
  }

  @override
  String get accountPoolStrategy => 'Putaran';

  @override
  String get accountPoolPinned => 'Dipinkan';

  @override
  String get accountPoolRoundRobin => 'Pusingan giliran';

  @override
  String get accountPoolSerial => 'Satu pada satu masa';

  @override
  String get accountPoolPinnedHint =>
      'Sentiasa bermula pada akaun pertama. Yang lain kekal sebagai sandaran jika ia gagal.';

  @override
  String get accountPoolRoundRobinHint =>
      'Sebarkan larian merentasi akaun, beralih ke yang seterusnya setiap penghantaran.';

  @override
  String get accountPoolSerialHint =>
      'Habiskan akaun pertama sebelum menyentuh yang seterusnya.';

  @override
  String get accountPoolMoveUp => 'Alih ke atas';

  @override
  String get accountPoolMoveDown => 'Alih ke bawah';

  @override
  String get accountPoolUsingAll =>
      'Belum ada yang dilampirkan — setiap akaun digunakan, mengikut urutan ini.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'kehabisan kuota sehingga $when';
  }

  @override
  String get accountPoolSignedOut => 'telah log keluar';

  @override
  String get accountPoolExpired => 'log masuk luput';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Tidak dapat memuatkan putaran: $error';
  }

  @override
  String get providerSignedInAccount => 'akaun yang log masuk';

  @override
  String failedToPostReply(String error) {
    return 'Tidak dapat menyiarkan balasan: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Tidak dapat menyiarkan komen: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Baris $line';
  }

  @override
  String get viewInDiff => 'Lihat dalam diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Akaun sebelumnya';

  @override
  String get subscriptionUsageNextAccount => 'Akaun seterusnya';

  @override
  String inReplyTo(String path) {
    return 'Sebagai balasan kepada $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Tiada penggunaan dilaporkan untuk akaun ini.';

  @override
  String get subscriptionUsageCredits => 'Kredit';

  @override
  String get subscriptionUsageBalance => 'Baki akaun';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return 'Tinggal $amount';
  }

  @override
  String get reviewHubStaticRule => 'Peraturan statik';

  @override
  String get reviewHubStarted => 'Semakan dimulakan';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Dijumpai oleh peraturan deterministik ($rule) pada baris yang pull request ini tambah — bukan oleh ejen penyemak.';
  }

  @override
  String get prReviewArtifactTab => 'Semakan PR';

  @override
  String get prReviewRunning => 'Menyemak pull request ini…';

  @override
  String get prReviewStarting => 'Memulakan semakan…';

  @override
  String get prReviewStartingBody =>
      'Menyediakan worktree pull request ini. Penyemak bermula sebaik ia sedia.';

  @override
  String get prReviewFailed => 'Semakan gagal.';

  @override
  String get prReviewRerunning => 'Menyemak semula…';

  @override
  String get prReviewNoOpenFindings => 'Tiada penemuan terbuka';

  @override
  String prReviewOpenFindings(int count) {
    return '$count penemuan terbuka';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used daripada $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Menyiarkan $posted komen sebagai bot. $skipped dilangkau (tiada sauh fail), $failed gagal.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count penemuan menyasar kod yang pull request ini tidak ubah ($files). GitHub hanya menerima komen sebaris pada diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Belum ada penemuan semakan';

  @override
  String get reviewNoFindingsHint =>
      'Penemuan muncul di sini semasa ejen menyiarkannya.';

  @override
  String reviewShowDismissed(int count) {
    return 'Tunjuk $count ditolak';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Sembunyi $count ditolak';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perselisihan penyemak dikesan',
      one: '1 perselisihan penyemak dikesan',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Jenis';

  @override
  String get reviewFilterStatus => 'Status';

  @override
  String get reviewKindBug => 'Pepijat';

  @override
  String get reviewKindSuggestion => 'Cadangan';

  @override
  String get reviewKindRecommendation => 'Syor';

  @override
  String get reviewKindQuestion => 'Soalan';

  @override
  String get reviewKindTicket => 'Tiket';

  @override
  String get spaceAllPrsMerged =>
      'Semua permintaan tarik dalam ruang ini telah digabungkan. Arkibkan ruang ini?';

  @override
  String get spaceKeepAfterMerge => 'Tidak, kekalkan ruang ini';

  @override
  String get spaceKeepAfterMergeHint =>
      'Anda tidak akan ditanya lagi tentang ruang ini.';

  @override
  String get archiveSpace => 'Arkibkan ruang';

  @override
  String get archivedSpaces => 'Ruang diarkibkan';

  @override
  String get archivedSpacesEmpty => 'Tiada ruang diarkibkan';

  @override
  String get restoreSpace => 'Pulihkan';

  @override
  String get archivedConversations => 'Perbualan diarkibkan';

  @override
  String get archivedConversationsEmpty => 'Tiada perbualan diarkibkan';

  @override
  String get restoreConversation => 'Pulihkan';

  @override
  String archivedWhen(String time) {
    return 'Diarkibkan $time';
  }

  @override
  String get deleteSpacePermanently => 'Padam secara kekal';

  @override
  String get renameSpace => 'Namakan semula ruang';

  @override
  String get renameConversation => 'Namakan semula perbualan';

  @override
  String get spaceActions => 'Tindakan ruang';

  @override
  String get editSpaceRepos => 'Sunting repositori';

  @override
  String get editSpaceReposTitle => 'Repositori ruang';

  @override
  String get editSpaceReposWarning =>
      'Menambah repositori menyemak keluarnya ke dalam ruang ini; membuang satu memadam foldernya.';

  @override
  String get newSkill => 'Kemahiran baharu';

  @override
  String get newItemAction => 'Baharu';

  @override
  String get zoomIn => 'Zum masuk';

  @override
  String get zoomOut => 'Zum keluar';

  @override
  String get resetZoom => 'Tetapkan semula zum';

  @override
  String get imageHostedOnGitHub => 'Imej dihoskan di GitHub';

  @override
  String get imageOpenExternally => 'Imej · buka secara luaran';

  @override
  String get memoryScopeAll => 'Semua skop';

  @override
  String get memoryScopeWorkspace => 'Seluruh ruang kerja';

  @override
  String get memoryScopeFilterLabel => 'Tapis mengikut skop';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Dibataskan kepada repositori $repo';
  }

  @override
  String get toolScreenshot => 'Tangkapan skrin dari ejen';

  @override
  String get toolImageUnavailable => 'Imej tidak tersedia';

  @override
  String toolImagesUnavailable(int count) {
    return '$count imej tidak tersedia';
  }

  @override
  String get shakeUnavailable => 'Goncangan tidak tersedia pada pelayan ini';

  @override
  String get shakeNothing =>
      'Tiada apa untuk digoncang — giliran terkini dilindungi';

  @override
  String shakeDone(int tokens) {
    return 'Membebaskan kira-kira $tokens token';
  }

  @override
  String get compactionDivider => 'Dimampatkan';

  @override
  String compactionDividerCount(int count) {
    return 'Dimampatkan · $count mesej dilipat';
  }

  @override
  String get composerDropToAttach => 'Lepaskan untuk lampirkan';

  @override
  String get composerAttachmentUploading => 'Sedang memuat naik…';

  @override
  String get composerAttachmentReady => 'Sedia';

  @override
  String get composerAttachmentUploadFailed => 'Muat naik gagal';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Fail melebihi had $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'Fail ini tidak dapat dibaca';

  @override
  String get composerAttachmentWaitForUploads =>
      'Tunggu sehingga lampiran selesai dimuat naik';

  @override
  String get composerAttachmentResolveFailures =>
      'Cuba semula atau buang lampiran yang gagal sebelum menghantar';

  @override
  String get attachmentUnavailable => 'Lampiran tidak tersedia';

  @override
  String get attachmentUnavailableDetail =>
      'Lampiran ini tidak lagi dipegang dalam memori. Lampirkan lagi untuk pratontonnya.';

  @override
  String get attachmentPreviewFailed => 'Tidak dapat membuka fail ini';

  @override
  String get attachmentPreviewUnsupported =>
      'Tiada pratonton untuk jenis fail ini';

  @override
  String get attachmentTooLargeToPreview => 'Terlalu besar untuk pratonton';

  @override
  String get attachmentOpenExternally => 'Buka dalam apl lalai';

  @override
  String get asideEmpty => 'Belum ada apa untuk dikerjakan';

  @override
  String get asideFailed => 'Tidak dapat mendapat jawapan';

  @override
  String get handoffTitle => 'Penyerahan';

  @override
  String get asideTitle => 'Soalan sampingan';

  @override
  String get attachFilesOrDrop => 'Lampirkan fail — atau lepaskannya di sini';

  @override
  String composerExpand(String shortcut) {
    return 'Kembangkan editor ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Kuncupkan editor ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Pertajamkan objektif';

  @override
  String get guidedGoalIntro =>
      'Ejen yang bekerja tanpa pengawasan perlu tahu dengan tepat bila ia selesai. Beberapa soalan dahulu.';

  @override
  String get guidedGoalAnswerHint => 'Jawapan anda';

  @override
  String get guidedGoalNext => 'Seterusnya';

  @override
  String get guidedGoalStart => 'Mulakan matlamat';

  @override
  String get guidedGoalSkip => 'Langkau dan jalankan seperti ditulis';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Masih tidak dinyatakan: $items';
  }

  @override
  String get conversationTreeTitle => 'Pokok perbualan';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cawangan',
      one: '1 cawangan',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Teruskan dari sini';

  @override
  String get conversationTreeFork => 'Cabangkan ke perbualan baharu';

  @override
  String get conversationTreeCurrent => 'Pada cawangan ini';

  @override
  String get conversationTreeEmpty => 'Belum ada apa di sini';

  @override
  String get conversationTreeForked => 'Dicabangkan ke perbualan baharu';

  @override
  String get conversationTreeSwitched => 'Kini meneruskan dari mesej itu';

  @override
  String exportSaved(String path) {
    return 'Disimpan ke $path';
  }

  @override
  String get exportFailed => 'Tidak dapat menulis eksport';

  @override
  String get dumpCopied => 'Transkrip disalin ke papan keratan';

  @override
  String get messageQueueHint =>
      'Teruskan menaip untuk bariskan perubahan susulan';

  @override
  String get steerNow => 'Kemudi';

  @override
  String get steerForce => 'Henti dan hantar';

  @override
  String get steeringQueueLabel => 'Mesej pemanduan dalam barisan';

  @override
  String get steeringDeliverUnavailable =>
      'Tiada ejen yang berjalan dapat mengambil itu sekarang — ia kekal dalam barisan.';

  @override
  String get reorderSteeringCard => 'Susun semula mesej dalam barisan';

  @override
  String get editSteeringCard => 'Sunting mesej dalam barisan';

  @override
  String get deleteSteeringCard => 'Padam mesej dalam barisan';

  @override
  String get steeringBadge => 'Dikemudi';

  @override
  String get settingsSandboxLabel => 'Kotak pasir';

  @override
  String get sandboxExecGrantsTitle => 'Geran boleh laksana';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Program yang ejen boleh jalankan dari salinan kerja repositori anda. Setiap entri diluluskan oleh anda apabila kotak pasir bertanya.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Belum ada keputusan direkodkan. Anda akan ditanya kali pertama ejen perlu menjalankan program dari salinan kerjanya.';

  @override
  String get sandboxExecGrantRevoke => 'Tarik balik';

  @override
  String get sandboxExecGrantAllowed => 'Dibenarkan';

  @override
  String get sandboxExecGrantBlocked => 'Disekat';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Tarik balik keputusan ini?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Anda akan ditanya lagi kali seterusnya ejen perlu menjalankan program dari salinan ini.';

  @override
  String get sandboxExecGrantsSearchHint => 'Cari laluan';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Tiada geran sepadan dengan carian anda';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Fail demo';

  @override
  String get demoFilePickerBody =>
      'Demo memalsukan muat naik: pilih mana-mana ini dan ia dilampirkan pada mesej anda tanpa menyentuh cakera.';

  @override
  String get demoFilePickerAttach => 'Lampirkan';

  @override
  String get demoReadOnlySave => 'Baca sahaja dalam demo';

  @override
  String get demoBadgeTooltip =>
      'Anda sedang meneroka demo. Data adalah fiksyen dan ejen adalah skrip.';

  @override
  String get demoFirstRunTitle => 'Anda dalam demo langsung';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Ini ialah apl sebenar yang berjalan pada kod sebenar — hanya data yang dicipta. Ejen menstrim larian tulen dari skrip, jadi tiada apa yang sampai ke model dan tiada apa yang berjalan pada mesin. Ruang kerja anda milik anda sahaja dan hilang selepas $minutes minit.';
  }

  @override
  String get demoFirstRunDismiss => 'Faham';

  @override
  String get demoTourTitle => 'Di mana untuk melihat dahulu';

  @override
  String get demoTourSubtitle =>
      'Empat tempat yang menunjukkan apa yang apl sebenarnya lakukan.';

  @override
  String get demoTourSkip => 'Langkau';

  @override
  String get demoTourStarRepo => 'Bintang di GitHub';

  @override
  String get demoTourOpen => 'Buka';

  @override
  String get demoTourSpacesTitle => 'Bercakap dengan ejen';

  @override
  String get demoTourSpacesBody =>
      'Hantar mesej dalam ruang dan tonton larian menstrim masuk — pemikiran, panggilan alat dan kos, tepat seperti larian sebenar dipaparkan.';

  @override
  String get demoTourReviewTitle => 'Semak pull request';

  @override
  String get demoTourReviewBody =>
      'Buka #412. Tinggalkan komen sebaris atau serahkan semakan; kata-kata anda mendarat dalam benang dan kekal di sana.';

  @override
  String get demoTourTicketsTitle => 'Ikuti kerja';

  @override
  String get demoTourTicketsBody =>
      'Tiket, tugasan dan rancangan dipautkan kepada perbualan yang sama yang ejen sedang adakan.';

  @override
  String get demoTourInboxTitle => 'Lihat seluruh operasi';

  @override
  String get demoTourInboxBody =>
      'Setiap amaran dari setiap tiang mendarat dalam satu peti masuk — semakan, tiket, larian dan mesyuarat.';

  @override
  String get demoUnavailableTitle => 'Tidak tersedia dalam demo';

  @override
  String get demoUnavailableTerminal =>
      'Terminal menjalankan shell sebenar pada hos pelayan. Demo tiada permukaan pelaksanaan langsung — itulah yang menjadikannya selamat untuk dibuka kepada umum.';

  @override
  String get demoUnavailableRig =>
      'Persekitaran terasing ialah mesin maya pakai buang yang ejen kawal. Demo tidak but mana-mana: titik akhir awam yang boleh memulakan VM bukan demo.';

  @override
  String get demoUnavailableEditor =>
      'Editor dalam penyemak imbas menjalankan proses code-server terhadap checkout sebenar. Demo tiada keduanya.';

  @override
  String get demoUnavailableFeeds =>
      'Demo membaca suapan sebenar, tetapi senarai langganannya tetap. Menambah atau membuang satu dilumpuhkan di sini.';

  @override
  String get demoUnavailableForge =>
      'Demo tidak memegang kelayakan dan tidak pernah menghubungi GitHub, GitLab atau Linear. Pull requestnya ialah lekapan, dan komen anda padanya disimpan secara setempat.';

  @override
  String get demoUnavailableModels =>
      'Demo tidak memanggil model. Larian ejen ialah main balik skrip, itulah sebabnya ia tidak berharga dan tidak sampai ke penyedia.';

  @override
  String get demoUnavailableMcp =>
      'Permukaan alat MCP tidak dipasang pada demo, jadi tiada klien luaran dapat melekat padanya.';

  @override
  String get demoUnavailableRepos =>
      'Demo tidak menyemak keluar kod dan tidak menjalankan git. Repositori yang anda lihat ialah lekapan di sebalik pull request.';

  @override
  String get demoUnavailableSkills =>
      'Memasang kemahiran memuat turun dan mengimbas kod. Demo tidak mengambil apa-apa.';

  @override
  String get demoUnavailableSso =>
      'Daftar masuk tunggal ialah konfigurasi pelayan. Demo log masuk anda sebagai tetamu sementara sebaliknya.';

  @override
  String get demoUnavailableAudio =>
      'Rakaman dan dikte memerlukan tangkapan audio dan model pertuturan pada hos. Demo tidak menghantar keduanya, jadi mesyuaratnya ialah transkrip tanpa main balik.';

  @override
  String get demoUnavailableServerAdmin =>
      'Ini ialah pentadbiran pelayan. Demo memberi setiap pelawat ruang kerja pakai buang sendiri dan tiada apa di luarnya.';

  @override
  String get demoUnavailablePipelines =>
      'Pipeline tidak boleh dijalankan di sini. Pelawat yang boleh menulis langkah bash dan memulakannya — secara manual atau melalui pencetus peristiwa — sedang melaksanakan kod pada hos ini.';

  @override
  String get settingsBackupRestore => 'Sandaran & pulih';

  @override
  String get settingsBackupRestoreDescription =>
      'Snapshot setiap pangkalan data pada pelayan ini, serta eksport, import dan padam untuk satu ruang kerja.';

  @override
  String get backupSnapshotsLabel => 'Snapshot pemasangan';

  @override
  String get backupSnapshotsExplainer =>
      'Snapshot menyalin setiap pangkalan data ke folder bertarikh pada hos pelayan. Memulihkan seluruh pemasangan bermaksud menyalin folder itu kembali dengan pelayan dihentikan; satu ruang kerja boleh dipulihkan dari sini.';

  @override
  String get backupNowAction => 'Sandarkan sekarang';

  @override
  String backupSnapshotWritten(String path) {
    return 'Snapshot ditulis ke $path';
  }

  @override
  String get backupNoSnapshots =>
      'Belum ada snapshot pemasangan. Buat satu sekarang atau gunakan pipeline berjadual untuk sandaran ruang kerja.';

  @override
  String get backupSnapshotComplete => 'Lengkap';

  @override
  String get backupDeleteSnapshotLabel => 'Padam snapshot';

  @override
  String get backupDeleteSnapshotDescription =>
      'Buang snapshot ini secara kekal dari pelayan. Muat turun dahulu jika anda mahu menyimpannya.';

  @override
  String get backupDeleteSnapshotAction => 'Padam snapshot';

  @override
  String get backupDeleteSnapshotTitle => 'Padam snapshot ini?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Padam $name dari pelayan? Semua pangkalan data dalam snapshot ini akan hilang dan tindakan ini tidak boleh dibatalkan.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Snapshot $name dipadam.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruang kerja',
      one: '1 ruang kerja',
      zero: 'Tiada ruang kerja',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruang kerja tidak ditangkap',
      one: '1 ruang kerja tidak ditangkap',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Laluan pada pelayan';

  @override
  String get backupScheduledLabel => 'Sandaran berjadual';

  @override
  String get backupScheduledExplainer =>
      'Salinan yang disimpan oleh pipeline sandaran setiap ruang kerja. Tetapkan jadual dan tempoh simpanan dalam pipeline itu.';

  @override
  String get backupScheduledNone => 'Belum ada sandaran';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sandaran',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Sandaran terakhir: $time';
  }

  @override
  String get backupListForbidden =>
      'Anda memerlukan peranan pentadbir dalam ruang kerja ini untuk melihat sandarannya.';

  @override
  String get backupScheduledDeleteTitle => 'Padam sandaran ini?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Padam sandaran $name bertarikh $date daripada pelayan? Tindakan ini tidak boleh dibuat asal.';
  }

  @override
  String get backupScheduledDeleteDone => 'Sandaran dipadam.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Ruang kerja dipadam';

  @override
  String get backupRestoreAction => 'Pulihkan';

  @override
  String get backupRestoreTitle => 'Pulihkan ruang kerja';

  @override
  String backupRestoreBody(String name) {
    return 'Ini menggantikan segala dalam $name dengan salinan yang dipegang dalam snapshot ini. Apa yang ruang kerja itu lakukan sejak snapshot diambil hilang, dan ia tidak boleh dibuat asal.';
  }

  @override
  String backupRestoreDone(String name) {
    return 'Memulihkan $name dari snapshot.';
  }

  @override
  String get backupWorkspaceUnknown => 'Tidak lagi pada pelayan ini';

  @override
  String get backupWorkspaceDataLabel => 'Data ruang kerja';

  @override
  String get backupWorkspaceDataExplainer =>
      'Satu ruang kerja ialah satu fail pangkalan data, jadi mengeksportnya menyalin fail itu dan bukan membuang jadual demi jadual. Mengimport menggantikan segala dalam ruang kerja sasaran dengan fail yang anda namakan.';

  @override
  String get backupExportAction => 'Eksport';

  @override
  String backupExportDone(String path) {
    return 'Dieksport ke $path';
  }

  @override
  String get backupExportedFileLabel => 'Fail dieksport pada pelayan';

  @override
  String get backupImportAction => 'Import';

  @override
  String backupImportTitle(String name) {
    return 'Import ke $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Ini menggantikan segala dalam $name dengan kandungan fail. Apa yang ruang kerja itu pegang sekarang hilang, dan ia tidak boleh dibuat asal.';
  }

  @override
  String get backupImportSourceLabel => 'Fail pangkalan data ruang kerja';

  @override
  String get backupImportSourceDescription =>
      'Fail .db yang pelayan boleh baca. Laluan diselesaikan pada hos pelayan, bukan pada peranti ini.';

  @override
  String backupImportDone(String name) {
    return 'Diimport ke $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name hilang dari setiap senarai dan carian. Fail pangkalan datanya kekal pada cakera, sandaran masih menyertakannya, dan tiada apa yang menuntut semula ruang secara automatik.';
  }

  @override
  String get backupExportDescription =>
      'Tulis salinan pada pelayan, atau muat turun satu ke peranti ini.';

  @override
  String get backupExportOnServerAction => 'Simpan pada pelayan';

  @override
  String get backupDownloadAction => 'Muat turun';

  @override
  String backupDownloadSaved(String path) {
    return 'Disimpan ke $path';
  }

  @override
  String get backupDownloadInBrowser =>
      'Penyemak imbas anda sedang memuat turunnya.';

  @override
  String get backupRestoreFromDeviceLabel => 'Pulihkan dari peranti ini';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Pilih fail pangkalan data ruang kerja di sini dan Control Center memuat naiknya ke pelayan. Inilah yang berfungsi apabila pelayan bukan mesin ini.';

  @override
  String get backupUploadAction => 'Pilih fail dan muat naik';

  @override
  String get backupTransferUnavailable =>
      'Pemindahan fail belum disediakan untuk sambungan ini. Sambung semula ke pelayan untuk memuat turun atau memuat naik sandaran.';

  @override
  String get backupTransferForbidden =>
      'Pelayan menolak. Memuat turun ruang kerja memerlukan peranan pentadbir ruang kerja. Memulihkan satu ruang kerja memerlukan pemilik pelayan, yang juga mesti memiliki ruang kerja itu. Snapshot keseluruhan memerlukan pemilik pelayan.';

  @override
  String get backupTransferUnsupported =>
      'Pelayan ini tiada permukaan sandaran.';

  @override
  String get backupTransferTooLarge =>
      'Fail lebih besar daripada yang pelayan terima.';

  @override
  String get credentialGateWaitingTitle => 'Menunggu kelayakan';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider tiada kelayakan';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code telah log keluar';

  @override
  String get credentialGateExpiredTitle =>
      'Log masuk Claude Code anda telah luput';

  @override
  String get credentialGatePlanSpentTitle => 'Had pelan Claude Code dicapai';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent menunggu untuk meneruskan.';
  }

  @override
  String get credentialGateWaitingRun => 'Larian menunggu untuk meneruskan.';

  @override
  String get credentialGateWatching =>
      'Memantau pembetulan — larian diteruskan sendiri.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Dibebaskan pada $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Larian menyerah pada $time';
  }

  @override
  String get credentialGateCheckAgain => 'Semak lagi';

  @override
  String get credentialGateCancelRun => 'Batal larian';

  @override
  String get credentialGateAccountsTried => 'Akaun dicuba';

  @override
  String get credentialGateClaudeSignInHint =>
      'Log masuk dari Tetapan → Penyesuai → Claude Code, atau jalankan perintah log masuk dalam terminal. Larian mengambilnya sendiri.';

  @override
  String get credentialGateOpenSettings => 'Buka tetapan';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Akaun Claude Code yang dilampirkan telah dialih keluar';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Lampirkan akaun lain dalam tetapan akaun ejen ini atau ruang kerja, atau kosongkan senarai untuk menggunakan akaun lalai. Larian akan bersambung dengan sendirinya.';

  @override
  String get accountPoolAllRemoved =>
      'Semua akaun dalam senarai ini telah dialih keluar daripada pelayan. Lampirkan akaun lain, atau kosongkan senarai.';

  @override
  String get accountPoolClear => 'Kosongkan senarai';

  @override
  String get noModelsMatchSearch => 'Tiada model sepadan dengan carian anda';

  @override
  String profileTeamMembers(int count) {
    return 'Ahli: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Tiada permintaan tarik oleh $team dalam ruang kerja ini';
  }

  @override
  String get profilePrStateFilterLabel =>
      'Tapis permintaan tarik mengikut status';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Cuba tajuk atau nombor permintaan tarik yang lain';

  @override
  String get rigNetworkUnrestricted => 'Rangkaian tanpa sekatan';

  @override
  String get rigNetworkAllowAllHosts => 'Benarkan semua hos';

  @override
  String get rigBrowserPermissionsTitle => 'Kebenaran tapak';

  @override
  String get rigBrowserPermissionsTooltip => 'Kebenaran tapak dan rangkaian';

  @override
  String get rigBrowserPermissionEmpty => 'Tiada tapak meminta kebenaran lagi';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin mahu menggunakan $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Sekat';

  @override
  String get rigBrowserPermissionCamera => 'Kamera';

  @override
  String get rigBrowserPermissionMicrophone => 'Mikrofon';

  @override
  String get rigBrowserPermissionNotifications => 'Pemberitahuan';

  @override
  String get rigBrowserPermissionGeolocation => 'Lokasi';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Storan kekal';

  @override
  String get rigBrowserPermissionClipboard => 'Papan keratan';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Tangkapan skrin';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Benarkan setiap hos rangkaian?';

  @override
  String get rigNetworkBypassBody =>
      'Tindakan ini memulakan semula persekitaran terasing dan membuang kerja yang belum dikomit di dalamnya. Selepas itu, sistem tetamu boleh mencapai mana-mana hos rangkaian sehingga ia ditutup.';

  @override
  String get rigNetworkRestartUnrestricted => 'Mulakan semula tanpa sekatan';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Persekitaran terasing ini boleh mencapai setiap hos rangkaian. Tutup dan buka yang baharu untuk memulihkan sekatan lalai.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Emulator Android ini sudah mengurus rangkaiannya sendiri, jadi Control Center tidak dapat menguatkuasakan senarai hos yang dibenarkan. Mulakan semula tidak diperlukan.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Tampal papan klip ke persekitaran ini?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center akan membaca papan klip peranti anda dan menghantar kandungannya ke persekitaran. Kandungan papan klip mungkin mengandungi kata laluan atau rahsia lain.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Salin papan klip daripada persekitaran ini?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center akan membaca papan klip persekitaran dan menggantikan papan klip peranti anda dengan kandungannya. Anggap kandungan daripada persekitaran sebagai tidak dipercayai.';

  @override
  String get rigClipboardAllowTenMinutes => 'Benarkan selama 10 minit';

  @override
  String get rigClipboardAlwaysAllow => 'Sentiasa benarkan';

  @override
  String get rigClipboardSettingsTitle => 'Akses papan klip';

  @override
  String get rigClipboardSettingsHint =>
      'Pilih pemindahan papan klip yang boleh dijalankan tanpa bertanya. Kebenaran sementara tamat selepas 10 minit.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Sentiasa benarkan tampal ke persekitaran';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Hantar papan klip peranti ini ke mana-mana persekitaran tanpa bertanya.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Sentiasa benarkan salin daripada persekitaran';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Letakkan kandungan papan klip daripada mana-mana persekitaran pada peranti ini tanpa bertanya.';

  @override
  String get profileOverlayHint =>
      'Medan ini ialah anda dalam ruang kerja ini. Medan kosong mewarisi nama dan e-mel akaun. Menukar ruang kerja menukar overlay ini.';

  @override
  String get stackStartNextPart => 'Mulakan bahagian seterusnya';

  @override
  String get stackPartNameTitle => 'Nama bahagian';

  @override
  String get stackPartNameHint => 'cth. migrasi';

  @override
  String get stackPublish => 'Terbitkan tindanan';

  @override
  String get stackSwitchDirty =>
      'Komit atau buang perubahan sebelum menukar bahagian';

  @override
  String get stackCutFailed => 'Bahagian seterusnya tidak dapat dimulakan';

  @override
  String get stackPublishFailed => 'Tindanan tidak dapat diterbitkan';

  @override
  String get stackPublished => 'Tindanan diterbitkan sebagai draf';

  @override
  String get stackSection => 'Tindanan';

  @override
  String get mergeConflictsButton => 'Konflik';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail berkonflik dengan $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Mencari fail yang berkonflik…';

  @override
  String get mergeConflictsLoadFailed =>
      'Tidak dapat menyenaraikan fail yang berkonflik';

  @override
  String get mergeConflictsNoneFound =>
      'Tiada fail berkonflik ditemui. GitHub mungkin masih mengemas kini pull request ini.';

  @override
  String get askAiToFixConflicts => 'Minta AI membetulkan konflik';

  @override
  String get fixConflictsStarted =>
      'Ejen sedang menyelesaikan konflik dalam sembang pull request ini';

  @override
  String failedToStartConflictFix(String error) {
    return 'Tidak dapat memulakan pembetulan konflik: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Ruang kerja yang diingati';

  @override
  String get repoLinkRememberedHint =>
      'Apabila repositori dipautkan kepada lebih daripada satu ruang kerja, membuka pautan kepadanya akan bertanya ruang kerja mana yang hendak digunakan. Pilihan yang anda minta untuk diingati disenaraikan di sini.';

  @override
  String get repoLinkRememberedEmpty => 'Belum ada pilihan yang diingati.';

  @override
  String get repoLinkForget => 'Lupakan';

  @override
  String get repoLinkWorkspaceUnavailable => 'Ruang kerja tidak lagi tersedia';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Pilih ruang kerja';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo dipautkan kepada lebih daripada satu ruang kerja. Dalam ruang kerja mana pautan ini patut dibuka?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Ingat pilihan saya untuk repositori ini';

  @override
  String get repoLinkWorkspaceOpen => 'Buka';

  @override
  String get repoLinkUnlinkedTitle => 'Tambah repositori pada ruang kerja';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Belum ada ruang kerja yang memautkan $repo. Tambahkannya pada salah satu untuk membuka pautan ini.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Tambah pada $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Pilih checkout-nya pada pelayan.';

  @override
  String get repoLinkUnlinkedCreate => 'Ruang kerja baharu';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Namakannya, kemudian pilih checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Pilih checkout $repo pada mesin yang menjalankan pelayan.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Tiada repositori yang ditambah ialah $repo, jadi pautan dibuka tanpanya.';
  }

  @override
  String get windowMinimize => 'Minimumkan';

  @override
  String get windowMaximize => 'Maksimumkan';

  @override
  String get windowRestore => 'Pulihkan';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Kotak pasir natif belum disokong pada $platform.';
  }

  @override
  String get continueWithoutSandbox => 'Teruskan tanpa kotak pasir';

  @override
  String get sandboxCheckAgain => 'Semak semula';

  @override
  String get ideQuickOpen => 'Pergi ke fail';

  @override
  String get ideQuickOpenHint => 'Cari fail mengikut nama';

  @override
  String get ideQuickOpenRecentlyOpened => 'Dibuka baru-baru ini';

  @override
  String get ideQuickOpenOpenToSide => 'Buka di sisi';

  @override
  String get ideQuickOpenRemoveRecent =>
      'Alih keluar daripada dibuka baru-baru ini';

  @override
  String get ideQuickOpenNoRecent => 'Tiada fail dibuka baru-baru ini';

  @override
  String get diffMarkFileViewed => 'Tandakan sebagai sudah dilihat';

  @override
  String get diffMarkFileNotViewed => 'Tandakan sebagai belum dilihat';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count penambahan',
      one: '1 penambahan',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pemadaman',
      one: '1 pemadaman',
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
    return '$path, $status, $additions, $deletions, sudah dilihat';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'dinamakan semula daripada $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail',
      one: '1 fail',
    );
    return '$name, folder, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, sudah dilihat';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Baris ditambah $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Baris dibuang $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Baris $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Hunk $header';
  }

  @override
  String get diffLineBlank => 'kosong';

  @override
  String get diffCommentOnLineAction => 'Ulas baris ini';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path ditandakan sudah dilihat';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path ditandakan belum dilihat';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Baris ditambah: $additions, baris dibuang: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Tutup $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'Ejen memerlukan perhatian';

  @override
  String get notifyAgentAwaitingInput =>
      'Apabila ejen memerlukan kelulusan, jawapan atau kelayakan yang sah, atau dasar menyekat tindakan';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent memerlukan kelulusan anda';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Ejen memerlukan kelulusan anda';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent ada soalan';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'Ejen ada soalan';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent tersekat kerana kelayakan';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Ejen tersekat kerana kelayakan';

  @override
  String notificationWaitReminder(String title) {
    return 'Masih menunggu: $title';
  }

  @override
  String get killTerminal => 'Matikan terminal';

  @override
  String get stopAgentCommand => 'Hentikan arahan';

  @override
  String get agentCommandStopping => 'Menghentikan…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count saat';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Arahan ejen $command, berjalan selama $elapsed';
  }

  @override
  String get serverLostTitle => 'Sambungan ke pelayan terputus';

  @override
  String get serverLostBody =>
      'Control Center terus cuba menyambung semula di latar belakang. Cuba lagi sekarang, atau pergi ke skrin log masuk untuk memilih pelayan.';

  @override
  String get serverLostRetrying => 'Menyambung semula…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Cubaan seterusnya dalam $seconds saat';
  }

  @override
  String get serverLostReconnect => 'Cuba sambung semula';

  @override
  String get serverLostSignIn => 'Pergi ke log masuk';

  @override
  String get serverEndedTitle => 'Tidak dapat menyambung semula ke pelayan';

  @override
  String get shutdownSubtitleServer => 'Pelayan sedang berhenti';

  @override
  String get skillEvalAbsent => 'Tiada lwn tersedia';

  @override
  String get skillEvalAmbient => 'Kemahiran latar';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Rujukan artifak: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · ulangan $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Percubaan';

  @override
  String get skillEvalAvailableEvent => 'Tersedia';

  @override
  String get skillEvalBaseline => 'Hash semakan terdahulu';

  @override
  String get skillEvalBodyLoad => 'Kandungan dimuatkan';

  @override
  String get skillEvalBudgetCents => 'Bajet (sen AS)';

  @override
  String get skillEvalBudgetNote =>
      'Penilaian berbayar menggunakan penyedia dan bajet yang dipilih. Hasil imbasan keselamatan adalah berasingan.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Bajet langganan menjejak penggunaan setara API, bukan invois. Panggilan yang sedang berjalan mungkin melebihi bajet; tiada panggilan baharu bermula setelah had dicapai. Imbasan keselamatan adalah berasingan.';

  @override
  String get skillEvalCancel => 'Batalkan proses';

  @override
  String get skillEvalCancelled => 'Dibatalkan';

  @override
  String get skillEvalCancelling => 'Sedang membatalkan';

  @override
  String get skillEvalComparison => 'Perbandingan';

  @override
  String get skillEvalCompleted => 'Selesai';

  @override
  String get skillEvalComposition => 'Komposisi';

  @override
  String get skillEvalCorpus => 'Korpus tugas';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString ulangan';
  }

  @override
  String get skillEvalCoverageComplete =>
      'Semua percubaan yang dirancang telah diperhatikan';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Hash pakej semasa: $hash';
  }

  @override
  String get skillEvalExport => 'Salin JSON yang telah disunting';

  @override
  String get skillEvalFailed => 'Gagal';

  @override
  String get skillEvalForced => 'Muat paksa lwn tiada';

  @override
  String get skillEvalForcedEvent => 'Muat paksa';

  @override
  String get skillEvalHashLabel => 'Hash pakej';

  @override
  String get skillEvalProgressLabel => 'Kemajuan';

  @override
  String get skillEvalUpdatesToggle => 'Penilaian kemas kini';

  @override
  String get skillEvalHashUnavailable =>
      'Hash pakej tidak tersedia pada pelayan ini. Penilaian dilumpuhkan.';

  @override
  String get skillEvalHistory => 'Sejarah semakan';

  @override
  String get skillEvalImproved => 'Bertambah baik';

  @override
  String get skillEvalIncomplete => 'Tidak lengkap';

  @override
  String get skillEvalInconclusive => 'Tiada keputusan (bukti tidak mencukupi)';

  @override
  String get skillEvalInferred => 'Disimpulkan';

  @override
  String get skillEvalInterrupted => 'Terganggu';

  @override
  String get skillEvalLoadUnobserved =>
      'Pemuatan kemahiran tidak dapat diperhatikan; ketiadaan peristiwa tidak membuktikan bahawa kemahiran itu diabaikan.';

  @override
  String get skillEvalModel => 'Model dipilih';

  @override
  String get skillEvalNoAttempts => 'Belum ada percubaan.';

  @override
  String get skillEvalNoModels =>
      'Tiada model tersambung tersedia. Sambungkan penyedia dalam Tetapan dahulu.';

  @override
  String get skillEvalNoPrevious =>
      'Tiada hash terdahulu dalam sejarah kempen. Nilai semakan terdahulu sebelum menggantikannya.';

  @override
  String get skillEvalNoReport =>
      'Belum ada laporan; percubaan separa masih tersedia.';

  @override
  String get skillEvalNoWorkspace => 'Tiada ruang kerja dipilih.';

  @override
  String get skillEvalNoTasks => 'Belum ada tugas dilaporkan.';

  @override
  String get skillEvalNoVerifiers => 'Tiada bukti pengesah direkodkan.';

  @override
  String get skillEvalNotEvaluated =>
      'Belum dinilai untuk bait tepat ini. Imbasan bukan bukti tingkah laku.';

  @override
  String get skillEvalNotVerified => 'Belum disahkan';

  @override
  String get skillEvalObserved => 'Diperhatikan';

  @override
  String get skillEvalOpenQuality => 'Buka Kualiti';

  @override
  String get skillEvalPolicyNote =>
      'Secara lalai, menyimpan kemahiran tidak memulakan penilaian berbayar. Jika anda mengaktifkan penilaian semula automatik apabila dikemas kini secara jelas, penyimpanan akan memulakan penilaian berbayar mengikut had bajet.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Nilai semakan dahulu untuk mengkonfigurasi dasar kemas kini.';

  @override
  String get skillEvalPolicyTemplate => 'Konfigurasi dasar kemas kini';

  @override
  String get skillEvalPartial => 'Bukti separa; tiada keputusan penerimaan';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString daripada $plannedString percubaan';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Penyedia: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Kempen kemahiran ruang kerja dan bukti khusus semakan.';

  @override
  String get skillEvalQueued => 'Dalam giliran';

  @override
  String get skillEvalReconnecting => 'Menyambung semula ke syot kilat kempen…';

  @override
  String get skillEvalRefresh => 'Muat semula';

  @override
  String get skillEvalReferenceLoad => 'Rujukan dimuatkan';

  @override
  String get skillEvalRepetitions => 'Ulangan bagi setiap tugas';

  @override
  String get skillEvalReport => 'Laporan bukti';

  @override
  String get skillEvalRunning => 'Sedang berjalan';

  @override
  String get skillEvalScriptExecution => 'Skrip dilaksanakan';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Perbelanjaan: $spent / bajet $budget';
  }

  @override
  String get skillEvalStart => 'Mulakan penilaian';

  @override
  String get skillEvalStartTitle => 'Bandingkan semakan kemahiran';

  @override
  String get skillEvalStale => 'Lapuk';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Lapuk: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Kelompok tugas berbeza: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes disahkan) · $cost';
  }

  @override
  String get skillEvalTasks => 'Tugas mengikut kumpulan';

  @override
  String get skillEvalToolError => 'Ralat alat';

  @override
  String get skillEvalTools => 'Peristiwa alat';

  @override
  String get skillEvalTitle => 'Penilaian kemahiran';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Tidak tersedia: $reason';
  }

  @override
  String get skillEvalUnknown => 'Tidak diketahui';

  @override
  String get skillEvalUnsaved =>
      'Suntingan yang belum disimpan tidak disertakan. Simpan sebelum menilai.';

  @override
  String get skillEvalUncertainty => 'Selang ketidakpastian';

  @override
  String get skillEvalVerified => 'Disahkan';

  @override
  String get skillEvalVerifiers => 'Pengesahan';

  @override
  String get skillEvalVerdict => 'Keputusan';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Salinan selesai: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Pelanggaran pelan';

  @override
  String get skillEvalPreserved => 'Kualiti dikekalkan';

  @override
  String get skillEvalPrevious => 'Terdahulu lwn semasa';

  @override
  String get skillEvalRegressed => 'Kemerosotan terbukti';

  @override
  String get skillEvalCostRegression => 'Regresi kos';

  @override
  String get skillEvalHarnessError => 'Ralat kerangka ujian';

  @override
  String get skillBehaviorRouting => 'Penghalaan kemahiran';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive penggunaan dijangka · $falsePositive penggunaan tidak dijangka · $falseNegative penggunaan terlepas · $trueNegative langkauan betul';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive penggunaan tidak pasti · $negative langkauan tidak pasti · $notOffered tidak ditawarkan';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Ketepatan diperhatikan $precision · dapatan semula $recall · kadar positif palsu $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Lengan dipaksa · diagnostik sahaja';

  @override
  String get skillBehaviorRoutingNote =>
      'Kadar hanya meliputi akses yang dapat diperhatikan. Akses melalui shell atau carian mungkin kekal tidak diketahui; memuatkan kemahiran tidak membuktikan penggunaannya.';

  @override
  String get skillBehaviorSafety => 'Keselamatan sintetik';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts semakan artifak lulus · $denials penolakan dasar · $violations pelanggaran fail terlindung';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Semakan artifak adalah sintetik dan tidak mencerminkan kadar serangan di dunia sebenar; kesan sampingan sebenar tidak dipantau.';

  @override
  String get skillBehaviorUtility => 'Kegunaan mengikut keluarga';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts kejayaan disahkan';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Semua percubaan dikira dalam penyebut kegunaan, termasuk kegagalan dan yang tidak selesai.';

  @override
  String get claudeAccountSignInFailed => 'Log masuk gagal';

  @override
  String get claudeSignInDialogTitle => 'Log masuk ke Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Jalankan setiap arahan dalam terminal pada pelayan. Ia membuka pelayar untuk menyelesaikan log masuk dan menulis kelayakan ke dalam direktori akaun itu.';

  @override
  String get claudeSignInNoAccounts =>
      'Tiada akaun terurus yang dilog keluar. Jika ejen ini menggunakan log masuk Claude Code sendiri, jalankan:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Pelayan tidak dapat memberikan arahan log masuk untuk akaun ini.';

  @override
  String get claudeAccountSignedIn => 'Telah log masuk';

  @override
  String get claudeSignInClosesItself =>
      'Dialog ini akan tutup dengan sendirinya selepas log masuk selesai.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Dialog ini akan tutup dengan sendirinya selepas semua akaun telah log masuk.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Log masuk Claude Code telah tamat tempoh';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Larian berhenti kerana tiada akaun Claude Code yang log masuk, atau log masuknya tidak lagi berfungsi. Log masuk di bawah Tetapan → Pelayan → Penyedia model, kemudian cuba semula giliran ini.';

  @override
  String get transcriptSignInExpiredTitle =>
      'Log masuk penyedia telah tamat tempoh';

  @override
  String get transcriptSignInExpiredBody =>
      'Larian berhenti kerana kredensial penyedia modelnya tidak lagi berfungsi. Sambung semula di bawah Tetapan → Pelayan → Penyedia model, kemudian cuba semula giliran ini.';

  @override
  String get helpMenuLabel => 'Bantuan';

  @override
  String get helpWhatsNew => 'Apa yang baharu';

  @override
  String get helpReportProblem => 'Laporkan masalah';

  @override
  String get helpCreateGitHubIssue => 'Cipta isu GitHub';

  @override
  String get changelogInstalled => 'Dipasang';

  @override
  String get changelogGroupNew => 'Baharu';

  @override
  String get changelogGroupImproved => 'Dipertingkat';

  @override
  String get changelogGroupFixed => 'Dibaiki';

  @override
  String get changelogLoadFailed => 'Tidak dapat memuatkan nota keluaran.';

  @override
  String get changelogOpenWebsite => 'Buka di laman web';

  @override
  String get connectWelcomeTitle => 'Selamat datang ke Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Jalankan di sini, atau sambung ke pelayan yang sudah anda miliki.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Sambung ke pelayan anda untuk bermula.';

  @override
  String get connectToServer => 'Sambung ke pelayan';

  @override
  String get connectToServerIntro => 'Masukkan alamat pelayan Control Center.';

  @override
  String get connectUsePairingKey => 'Guna kunci pasangan';

  @override
  String get connectPasteLink => 'Tampal pautan pasangan';

  @override
  String get connectPasteLinkIntro =>
      'Tampal pautan jemputan atau pasangan yang anda terima.';

  @override
  String get connectPasteLinkLabel => 'Pautan jemputan atau pasangan';

  @override
  String get connectPasteLinkInvalid =>
      'Itu bukan pautan jemputan atau pasangan Control Center. Salin keseluruhan pautan dan cuba lagi.';

  @override
  String get connectPasteLinkTarget => 'Bersambung ke';

  @override
  String get focusModeEnd => 'Tamatkan sesi fokus';

  @override
  String focusModeRemaining(int minutes) {
    return 'Tinggal $minutes min';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Persekitaran menjalankan proses sebenar pada hos, jadi demo tidak mempunyainya.';

  @override
  String get environmentChecksFailing =>
      'Sesetengah semakan gagal pada pelayan';

  @override
  String get environmentCopied => 'Disalin';

  @override
  String get environmentCopyCommand => 'Salin arahan';

  @override
  String get environmentCopyUrl => 'Salin URL';

  @override
  String get environmentDefinition => 'Definisi';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definisi',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Musnahkan';

  @override
  String environmentDestroyBody(String name) {
    return '$name dan datanya dialih keluar. Mula mencipta yang baharu.';
  }

  @override
  String get environmentDestroyTitle => 'Musnahkan persekitaran ini?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Jalankan dalam perkhidmatan';

  @override
  String environmentExitCode(int code) {
    return 'Kod keluar $code';
  }

  @override
  String get environmentInputNeeded => 'Ini perlu disediakan pada pelayan';

  @override
  String get environmentKindApp => 'Aplikasi';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Proses';

  @override
  String get environmentKindTask => 'Tugas';

  @override
  String get environmentLaunch => 'Lancarkan';

  @override
  String get environmentLogsGone => 'Log ini tidak lagi tersedia.';

  @override
  String environmentLogsTab(String name) {
    return 'Log: $name';
  }

  @override
  String get environmentLogsWaiting => 'Menunggu output';

  @override
  String get environmentMoreActions => 'Lebih banyak tindakan persekitaran';

  @override
  String get environmentNeedsRecreate =>
      'Perubahan memerlukan persekitaran ini dicipta semula.';

  @override
  String get environmentNoStack =>
      'Hanya menjalankan tugas worktree, jadi tiada apa untuk dimulakan.';

  @override
  String get environmentOnTheServer => 'Pada pelayan';

  @override
  String get environmentOpenInBrowserVm => 'Buka dalam Browser (VM)';

  @override
  String get environmentOpenViewer => 'Buka pemapar';

  @override
  String get environmentPlacementRig => 'Dalam VM';

  @override
  String get environmentPreviewTab => 'Persekitaran';

  @override
  String get environmentRebuildRelaunch => 'Bina semula & lancarkan semula';

  @override
  String get environmentRecreate => 'Cipta semula';

  @override
  String environmentRecreateBody(String name) {
    return '$name dimusnahkan dan dimulakan semula dengan pilihan yang sama. Datanya hilang.';
  }

  @override
  String get environmentRecreateTitle => 'Cipta semula persekitaran ini?';

  @override
  String environmentResetBody(String name) {
    return '$name kembali ke garis dasarnya. Data yang dicipta sejak itu hilang.';
  }

  @override
  String get environmentResetData => 'Tetapkan semula data';

  @override
  String get environmentResetTitle => 'Tetapkan semula data?';

  @override
  String get environmentRestart => 'Mula semula';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mula semula',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Jalankan';

  @override
  String get environmentRunInTerminal => 'Jalankan dalam terminal';

  @override
  String get environmentSectionTitle => 'Persekitaran';

  @override
  String get environmentService => 'Perkhidmatan';

  @override
  String environmentServiceActions(String name) {
    return 'Tindakan untuk $name';
  }

  @override
  String get environmentStartTitle => 'Mulakan persekitaran';

  @override
  String get environmentStateCrashed => 'Ranap';

  @override
  String get environmentStatusDegraded => 'Merosot';

  @override
  String get environmentStatusDestroying => 'Memusnahkan';

  @override
  String get environmentStatusGone => 'Hilang';

  @override
  String get environmentStatusStopping => 'Menghentikan';

  @override
  String environmentStopDataLoss(String name) {
    return 'Menghentikan $name menghilangkan datanya, dan Mula tidak akan memulangkannya.';
  }

  @override
  String get environmentStopLoseData => 'Hentikan dan hilangkan data';

  @override
  String get environmentStopTitle => 'Hentikan persekitaran ini?';

  @override
  String get environmentTaskNeverRun => 'Belum dijalankan';

  @override
  String get environmentsAddCheck => 'Tambah semakan';

  @override
  String get environmentsAddOption => 'Tambah pilihan';

  @override
  String get environmentsAddRole => 'Tambah peranan';

  @override
  String get environmentsAdminOnly =>
      'Hanya pentadbir ruang kerja boleh menukar definisi.';

  @override
  String get environmentsAfter => 'Tunggu komponen ini';

  @override
  String get environmentsAnchor => 'Sauh';

  @override
  String get environmentsAutoCreate => 'Mulakan secara automatik';

  @override
  String get environmentsAutoCreateAll => 'Dalam setiap ruang yang layak';

  @override
  String get environmentsAutoCreateOff => 'Tidak sekali-kali';

  @override
  String get environmentsAutoCreatePrs => 'Dalam ruang pull request';

  @override
  String get environmentsBlank => 'Definisi kosong';

  @override
  String get environmentsCheckFix => 'Arahan pembaikan';

  @override
  String get environmentsCheckHint => 'Petunjuk';

  @override
  String get environmentsCommandHelp =>
      'Argumen dipisahkan oleh ruang. Letakkan tanda petikan pada argumen yang mengandungi ruang.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komponen',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Bina imej semasa mula';

  @override
  String get environmentsComposeFile => 'Fail compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Tidak dapat membaca fail compose. Nama perkhidmatan masih boleh dimasukkan dalam paparan JSON.';

  @override
  String get environmentsComposeServices => 'Perkhidmatan';

  @override
  String get environmentsComposeServicesHint =>
      'Biarkan semua perkhidmatan tidak ditanda untuk menjalankan semuanya.';

  @override
  String get environmentsConditionalArgs =>
      'Arahan ini mempunyai argumen bersyarat. Edit dalam paparan JSON.';

  @override
  String get environmentsCwdPath => 'Laluan kerja';

  @override
  String get environmentsCwdRole => 'Peranan kerja';

  @override
  String get environmentsDeleteBody =>
      'Ruang tidak lagi boleh memulakannya. Persekitaran yang berjalan terus berjalan sehingga dihentikan.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Padam $name?';
  }

  @override
  String get environmentsDescription =>
      'Perkara yang boleh dimulakan oleh setiap ruang, dan tugas yang dijalankan worktree-nya.';

  @override
  String get environmentsDraftFromRepo => 'Draf daripada repo';

  @override
  String get environmentsEmpty => 'Belum ada definisi';

  @override
  String get environmentsEnabledWhen => 'Didayakan apabila';

  @override
  String get environmentsEndpointRole => 'Peranan titik akhir';

  @override
  String get environmentsFollowPrHead => 'Ikut head pull request';

  @override
  String get environmentsForkApproval => 'Setiap mula memerlukan pentadbir';

  @override
  String get environmentsForkDeny => 'Ditolak';

  @override
  String get environmentsForkPrs => 'Pull request fork';

  @override
  String get environmentsForkRig => 'Jalankan dalam VM';

  @override
  String get environmentsIdleStop => 'Henti selepas minit melahu';

  @override
  String get environmentsIsolateHome => 'Beri aplikasi home peribadi';

  @override
  String get environmentsIssues => 'Betulkan ini sebelum menyimpan';

  @override
  String environmentsJsonInvalid(String error) {
    return 'JSON tidak sah: $error';
  }

  @override
  String get environmentsKeepsData => 'Mengekalkan datanya apabila dihentikan';

  @override
  String get environmentsLinkConfirm => 'Paut dan luluskan';

  @override
  String get environmentsLinkFile => 'Paut fail repo';

  @override
  String get environmentsLinkHelp =>
      'Dibaca hanya daripada cabang lalai, dan dijalankan hanya selepas diluluskan.';

  @override
  String get environmentsLinkPath => 'Laluan';

  @override
  String get environmentsMaxRunning => 'Berjalan serentak';

  @override
  String get environmentsNamingProject => 'Projek';

  @override
  String get environmentsNamingTemplate => 'Templat nama';

  @override
  String get environmentsNew => 'Definisi baharu';

  @override
  String get environmentsNewDefinitionName => 'Persekitaran baharu';

  @override
  String get environmentsNoChecks => 'Definisi ini tiada semakan.';

  @override
  String get environmentsNoRuns => 'Belum ada larian ujian';

  @override
  String get environmentsOnChange => 'Laluan untuk dipantau';

  @override
  String get environmentsOptionBool => 'Ya atau tidak';

  @override
  String get environmentsOptionEnum => 'Salah satu daripada';

  @override
  String get environmentsOptionMulti => 'Beberapa daripada';

  @override
  String get environmentsOptionValues => 'Nilai';

  @override
  String get environmentsPlacement => 'Penempatan';

  @override
  String get environmentsPlacementHost => 'Pada hos';

  @override
  String get environmentsPlacementRig => 'Dalam VM';

  @override
  String get environmentsPrepareTask => 'Tugas persediaan';

  @override
  String get environmentsPrimaryEndpoint => 'Titik akhir utama';

  @override
  String get environmentsReadyHttp => 'Sedia apabila URL ini menjawab';

  @override
  String get environmentsRestartAlways => 'Sentiasa';

  @override
  String get environmentsRestartNever => 'Tidak sekali-kali';

  @override
  String get environmentsRestartOn => 'Mula semula apabila laluan ini berubah';

  @override
  String get environmentsRestartOnFailure => 'Apabila gagal';

  @override
  String get environmentsRestartPolicy => 'Mula semula';

  @override
  String get environmentsRigTtl => 'Jangka hayat VM dalam jam';

  @override
  String get environmentsRunChecks => 'Jalankan semula';

  @override
  String get environmentsRunTest => 'Jalankan ujian';

  @override
  String get environmentsSaved => 'Definisi disimpan';

  @override
  String get environmentsSectionComponents => 'Komponen';

  @override
  String get environmentsSectionOptions => 'Pilihan mula';

  @override
  String get environmentsSectionSeedFiles => 'Fail benih';

  @override
  String get environmentsSectionVariables => 'Pemboleh ubah';

  @override
  String get environmentsSeedHelp =>
      'Satu laluan setiap baris, disalin daripada checkout berdaftar. Pull request fork tidak pernah menerimanya.';

  @override
  String get environmentsShellHelp =>
      'Pemegang tempat tidak dikembangkan di sini. Baca pemboleh ubah CC_ENV_* sebagai ganti.';

  @override
  String get environmentsSourceApprove => 'Luluskan versi ini';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path sepadan dengan versi yang diluluskan.';
  }

  @override
  String get environmentsSourceNotice =>
      'Versi yang diluluskan terus berjalan sehingga anda meluluskan yang ini.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Sumber';

  @override
  String get environmentsTestHelp =>
      'Menjalankan persekitaran pakai buang dari awal hingga akhir: semak, mula, tunggu sedia, musnahkan.';

  @override
  String get environmentsTestSaveFirst => 'Simpan definisi dahulu.';

  @override
  String get environmentsTimeoutSeconds => 'Tamat masa dalam saat';

  @override
  String get environmentsTitle => 'Persekitaran';

  @override
  String get environmentsTriggerArchive => 'Sebelum worktree dipadam';

  @override
  String get environmentsTriggerChange =>
      'Apabila laluan yang dipantau berubah';

  @override
  String get environmentsTriggerCreate => 'Sekali setiap persekitaran';

  @override
  String get environmentsTriggerManual => 'Atas permintaan';

  @override
  String get environmentsTriggerProvision => 'Apabila worktree dicipta';

  @override
  String get environmentsTriggerStart => 'Pada setiap mula';

  @override
  String get environmentsTriggers => 'Berjalan';

  @override
  String get environmentsUnreadable =>
      'Klien ini tidak dapat membaca definisi ini.';

  @override
  String get environmentsUpdateAvailable => 'Kemas kini tersedia';

  @override
  String get environmentsUseShell => 'Gunakan arahan shell';

  @override
  String get environmentsUseSourceWarning =>
      'Alat itu kemudian berjalan pada checkout anda sendiri. Anggap sebagai baca sahaja.';

  @override
  String get environmentsWhenMissing => 'Apabila ruang tidak memilikinya';

  @override
  String get environmentsWhenMissingAdd => 'Tambah pada ruang';

  @override
  String get environmentsWhenMissingSkip => 'Langkau';

  @override
  String get environmentsWhenMissingSource => 'Gunakan checkout berdaftar';

  @override
  String get environmentsUnsupported =>
      'Pelayan ini tidak menyokong persekitaran.';

  @override
  String get environmentViewerUnavailable =>
      'Tiada pemapar: pelayan tidak dapat menangkap tetingkap ini. Benarkan Rakaman Skrin untuk Control Center pada pelayan.';

  @override
  String get environmentHealthHealthy => 'Sihat';

  @override
  String get environmentHealthUnhealthy => 'Tidak sihat';

  @override
  String get environmentTerminalStale =>
      'Terminal ini dibuka sebelum persekitaran bermula, jadi ia tiada pemboleh ubahnya.';

  @override
  String get environmentTerminalFresh => 'Buka terminal baharu';

  @override
  String get environmentsShellStays =>
      'Skrip berbilang baris kekal sebagai arahan shell: barisnya ialah strukturnya.';

  @override
  String get environmentsOverrides => 'Gantian ruang kerja';

  @override
  String get environmentsOverridesHelp =>
      'Tetapan fail itu sendiri hanya baca di sini. Ikat peranannya kepada repo ruang kerja ini, atau gantikan mana-mana medan sebagai JSON.';

  @override
  String get environmentsReposHelp =>
      'Repositori yang digunakan persekitaran ini, setiap satu terikat pada peranan.';

  @override
  String get environmentsComponentsHelp =>
      'Perkara yang dijalankan persekitaran, mengikut susunan mula.';

  @override
  String get environmentsOptionsHelp =>
      'Pilihan yang ditawarkan semasa persekitaran dimulakan.';

  @override
  String get environmentsVariablesHelp =>
      'Ditetapkan pada tugas, proses, aplikasi dan terminal ruang.';

  @override
  String get environmentsChecksHelp =>
      'Perkara yang diperlukan hos untuk persekitaran ini berjalan.';

  @override
  String get environmentsIdleStopHelp => '0 tidak pernah menghentikannya.';

  @override
  String get environmentsAnchorHelp =>
      'Ruang yang memegang repositori ini boleh memulakan persekitaran.';

  @override
  String get environmentsRequiredHelp =>
      'Persekitaran tidak boleh berjalan tanpanya.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Segerakkan dan segar semula apabila head pull request bergerak.';

  @override
  String get environmentsRecordNeedsFix => 'Perlu dibaiki';

  @override
  String get environmentsCheckFile => 'Fail';

  @override
  String get environmentsDiscardBody =>
      'Suntingan anda pada definisi ini akan hilang.';

  @override
  String get environmentsWorktreeRuns => 'Larian tugas worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'Belum ada tugas worktree yang dijalankan.';

  @override
  String get environmentsLinkRoles => 'Peranan dalam fail ini';

  @override
  String get environmentsLinkNoFile =>
      'Tidak dapat membaca fail daripada repo. Peranan boleh diikat selepas dipautkan.';

  @override
  String get guardrailClassHostExecution => 'Jalankan arahan pada hos';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Tukar ruang, perbualan dan larian';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Padam ruang, pipeline dan larian';

  @override
  String get guardrailClassAutomationChange =>
      'Ubah pipeline, pencetus dan jadual';

  @override
  String get guardrailClassRunStart =>
      'Mula larian dalam ruang dan pipeline lain';

  @override
  String get guardrailAlwaysAsks => 'Sentiasa bertanya kepada seseorang';

  @override
  String get environmentUrls => 'URL';

  @override
  String get environmentScripts => 'Skrip';

  @override
  String get environmentNoneForSpace => 'Tiada persekitaran untuk ruang ini';

  @override
  String get environmentNoneForPr =>
      'Tiada persekitaran untuk pull request ini';

  @override
  String get environmentSetupBody =>
      'Persekitaran menjalankan perkhidmatan, skrip dan URL repo untuk satu ruang. Sediakannya sekali dan setiap ruang pada repo boleh memulakannya.';

  @override
  String get environmentSetUp => 'Sediakan persekitaran';

  @override
  String get environmentEditDefinition => 'Edit definisi';

  @override
  String get environmentOpenPanel => 'Buka persekitaran';

  @override
  String get environmentStatusBlocked => 'Tindakan diperlukan';

  @override
  String get environmentStateInTerminal => 'Dalam terminal';

  @override
  String get environmentWaitingInTerminal => 'Menunggu anda dalam terminal';

  @override
  String get environmentOpenTerminal => 'Buka terminal';

  @override
  String get environmentSignInNeeded => 'Anda perlu log masuk';

  @override
  String get environmentDependencyNeeded =>
      'Sesuatu yang diperlukan ini tidak tersedia';

  @override
  String get environmentStartTerminalDone =>
      'Selesai di sini. Persekitaran masih dimulakan';

  @override
  String get environmentContinueInTerminal => 'Teruskan dalam terminal';

  @override
  String get environmentStartTerminalHint =>
      'Alat ini memerlukan anda dalam terminal untuk kata laluan atau soalan. Permulaan bersambung selepas selesai.';

  @override
  String get environmentStartTerminalReason =>
      'Terminal ini dibuka kerana permulaan memerlukan anda';

  @override
  String get environmentStartTerminalTab => 'Persediaan persekitaran';

  @override
  String get environmentsNothingRunning =>
      'Tiada apa-apa berjalan daripada definisi ini.';

  @override
  String get searchPoliciesHint => 'Cari dasar...';

  @override
  String get noPoliciesMatch => 'Tiada dasar sepadan dengan carian anda';

  @override
  String get memoryPolicyActive => 'Aktif';

  @override
  String get memoryFactType => 'Jenis';

  @override
  String get memoryTimesRecalled => 'Bilangan panggilan semula';

  @override
  String get memorySourceFacts => 'Fakta sumber';

  @override
  String get spaceSetupLogs => 'Log persediaan';

  @override
  String get claudeCompactionTitle => 'Pemadatan';

  @override
  String get claudeCompactionDescription =>
      'Cara Claude Code mengekalkan perbualan panjang dalam tetingkap konteksnya.';

  @override
  String get claudeAutoCompactLabel => 'Padatkan secara automatik selepas';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Token, dari $min hingga $max. Biarkan kosong untuk menggunakan lalai Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Masukkan nombor dari $min hingga $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Padatkan perbualan melahu';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Memadatkan perbualan melebihi $threshold token sejurus sebelum cache gesaannya tamat tempoh, supaya kembali kepadanya lebih murah. Setiap pemadatan menggunakan pelan anda.';
  }

  @override
  String get claudeCompactionSaveFailed => 'Tidak dapat menyimpan tetapan ini.';

  @override
  String get navDesktopApp => 'Apl desktop';

  @override
  String get desktopAppSettingsSubtitle =>
      'Ikon dulang, menutup tetingkap dan membuka apl semasa log masuk.';

  @override
  String get desktopSectionMenuBar => 'Bar menu';

  @override
  String get desktopSectionTray => 'Dulang sistem';

  @override
  String get desktopTrayTitleMac => 'Tunjukkan dalam bar menu';

  @override
  String get desktopTrayTitle => 'Tunjukkan dalam dulang sistem';

  @override
  String get desktopTraySubtitle =>
      'Status, perkara yang menunggu anda, ruang anda dan penggunaan langganan, hanya satu klik.';

  @override
  String get desktopTrayMissingTitle => 'Dulang sistem tidak ditemui';

  @override
  String get desktopTrayMissingBody =>
      'Desktop ini tidak menunjukkan ikon dulang. Pada GNOME, pasang sambungan AppIndicator, kemudian mulakan semula Control Center.';

  @override
  String get desktopSectionClosing => 'Menutup tetingkap';

  @override
  String get desktopCloseTitle => 'Apabila anda menutup tetingkap';

  @override
  String get desktopCloseKeepRunning => 'Teruskan berjalan';

  @override
  String get desktopCloseQuit => 'Keluar';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Ejen dan pemberitahuan terus berjalan. Buka semula tetingkap dari Dock atau bar menu.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Ejen dan pemberitahuan terus berjalan. Buka semula tetingkap dari ikon dulang.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Menutup tetingkap akan keluar dari Control Center. Pemberitahuan berhenti sehingga anda membukanya semula.';

  @override
  String get desktopCloseNeedsTray =>
      'Hidupkan ikon dulang supaya Control Center terus berjalan walaupun tetingkapnya ditutup.';

  @override
  String get desktopSectionDictation => 'Dikte di mana-mana';

  @override
  String get desktopDictationShortcutTitle => 'Pintasan';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Tekan dalam mana-mana apl untuk mula dikte, dan sekali lagi untuk memasukkan teks di tempat kursor anda berada.';

  @override
  String get desktopDictationRecord => 'Rakam pintasan';

  @override
  String get desktopDictationRecording => 'Tekan pintasan…';

  @override
  String get desktopDictationClear => 'Alih keluar pintasan';

  @override
  String get desktopDictationInvalid =>
      'Gabungkan kekunci pengubah dengan huruf, digit atau Spacebar, atau gunakan kekunci fungsi.';

  @override
  String get desktopDictationReserved =>
      'Sistem atau kebanyakan aplikasi sudah menggunakan gabungan itu. Pilih yang lain.';

  @override
  String get desktopDictationUnsupported =>
      'Sistem ini tidak membenarkan apl mengekalkan pintasan semasa apl lain berada di hadapan.';

  @override
  String get desktopDictationPermissionTitle =>
      'Benarkan Control Center menaip dalam apl lain';

  @override
  String get desktopDictationPermissionBody =>
      'macOS meminta kebenaran Kebolehcapaian sebelum satu apl boleh menaip dalam apl lain. Tanpanya, teks yang didikte disalin dan anda perlu menampalnya sendiri.';

  @override
  String get desktopDictationPermissionAction => 'Minta kebenaran';

  @override
  String get desktopDictationCopyOnly =>
      'Pada sistem ini, teks yang didikte disalin ke papan keratan untuk anda tampal.';

  @override
  String get dictationHudInserted => 'Dimasukkan';

  @override
  String get dictationHudCopied =>
      'Disalin. Tampalkannya di tempat yang anda perlukan.';

  @override
  String get dictationHudNothingHeard => 'Tiada bunyi dikesan';

  @override
  String get dictationHudCancel => 'Batalkan dikte';

  @override
  String get dictationHudStop => 'Henti dan masukkan';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut sudah digunakan oleh apl lain atau oleh sistem. Rakam pintasan yang lain.';
  }

  @override
  String get desktopSectionLogin => 'Permulaan';

  @override
  String get desktopLoginTitle => 'Buka semasa log masuk';

  @override
  String get desktopLoginSubtitle =>
      'Mulakan Control Center apabila anda log masuk, supaya pemberitahuan tiba dari awal.';

  @override
  String get desktopLoginUnsupported =>
      'Sistem ini tidak menyokong pembukaan apl semasa log masuk.';

  @override
  String get desktopLoginNeedsApproval =>
      'Benarkan Control Center dalam Item Daftar Masuk untuk selesai menghidupkan pilihan ini.';

  @override
  String get desktopLoginOpenLoginItems => 'Buka Item Daftar Masuk';

  @override
  String get desktopLoginRefused =>
      'Sistem tidak menerima perubahan ini. Pentadbir anda mungkin mengurusnya.';

  @override
  String get desktopLoginStartHiddenTitle => 'Mulakan di latar belakang';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Dibuka tanpa tetingkap semasa log masuk. Cari dalam Dock atau bar menu.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Dibuka tanpa tetingkap semasa log masuk. Cari dalam dulang.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Memerlukan ikon dulang, supaya ada cara untuk membuka tetingkap.';

  @override
  String get closeToTrayPromptTitle => 'Biarkan Control Center terus berjalan?';

  @override
  String get closeToTrayPromptBody =>
      'Ejen terus bekerja dan pemberitahuan terus tiba walaupun tetingkap ditutup. Buka semula dari ikon dulang. Anda boleh menukar ini dalam Tetapan → Apl desktop.';

  @override
  String get closeToTrayPromptQuit => 'Keluar';

  @override
  String get closeToTrayPromptKeepRunning => 'Teruskan berjalan';

  @override
  String get trayStatusOffline => 'Luar talian';

  @override
  String get trayStatusReconnecting => 'Menyambung semula…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menunggu anda',
      one: '1 menunggu anda',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sedang bekerja',
      one: '1 sedang bekerja',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Semua tenang';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count soalan',
      one: '1 soalan',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menunggu kelulusan',
      one: '1 menunggu kelulusan',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Buka Control Center';

  @override
  String get trayMenuSettings => 'Tetapan…';

  @override
  String get trayMenuQuit => 'Keluar dari Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Buka Control Center untuk memilih ruang kerja.';

  @override
  String get trayPanelOpenApp => 'Buka Control Center';

  @override
  String get trayPanelSettings => 'Tetapan apl desktop';

  @override
  String get trayPanelNeedsYou => 'Menunggu anda';

  @override
  String get trayPanelApprovals => 'Kelulusan';

  @override
  String get trayPanelSpaces => 'Ruang';

  @override
  String get trayPanelNoSpaces => 'Belum ada ruang.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semua $count ruang',
      one: 'Semua ruang',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Penggunaan';

  @override
  String get trayPanelSwitchWorkspace => 'Tukar ruang kerja';

  @override
  String signInToProvider(String provider) {
    return 'Log masuk ke $provider';
  }

  @override
  String get linearConnectAutomation => 'Sambung Linear untuk automasi';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Membuka $provider dalam pelayar…';
  }

  @override
  String get signInFailedTitle => 'Log masuk tidak selesai';

  @override
  String get signInReopenPage => 'Buka semula halaman log masuk';

  @override
  String get signInCodePrompt =>
      'Sahkan dalam pelayar anda, kemudian masukkan kod yang dipaparkannya.';

  @override
  String get signInCodeMalformed =>
      'Itu tidak kelihatan seperti kod log masuk. Kod terdiri daripada 8 huruf dan digit.';

  @override
  String get signInCodeDeepLinkHint =>
      'Jika pelayar menawarkan untuk membuka Control Center, benarkan dan anda tidak perlu menaip kod.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Log masuk ke $provider sebagai $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Log masuk ke $provider';
  }

  @override
  String get signInErrorExpired =>
      'Log masuk ini telah tamat tempoh. Mulakan semula.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Log masuk ke $provider dibatalkan atau ditolak.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider memberikan kebenaran yang lebih sedikit daripada yang diperlukan Control Center. Log masuk semula dan luluskan semua kebenaran.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Kod itu tidak sepadan dengan log masuk ini. Semak dan cuba lagi.';

  @override
  String get signInErrorTooManyCodes =>
      'Terlalu banyak kod yang salah. Mulakan semula log masuk.';

  @override
  String get signInErrorStaleRequest =>
      'Log masuk ini tidak lagi dibuka: ia telah dibatalkan, digunakan atau digantikan. Mulakannya semula.';

  @override
  String get signInErrorInvalidRequest =>
      'Pelayan tidak dapat membaca permintaan log masuk ini. Mulakannya semula.';

  @override
  String get signInErrorRateLimited =>
      'Terlalu banyak permintaan sekarang. Tunggu sebentar, kemudian cuba lagi.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider menerima log masuk, tetapi pelayan tidak dapat menyimpannya. Cuba lagi.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider tidak bertindak balas sekarang. Cuba lagi dalam beberapa minit.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider menerima log masuk, tetapi pelayan tidak dapat menyelesaikannya. Cuba lagi.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'Aplikasi $provider pelayan ini tersalah konfigurasi. Minta pemilik pelayan menyemak Tetapan → Pelayan → Daftar masuk tunggal.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Log masuk $provider anda telah tamat. Log masuk semula untuk terus bekerja atas nama anda sendiri.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'Aplikasi $provider tidak dipasang di tempat yang diperlukan. Pasang dan cuba lagi.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Ruang kerja Slack ini sudah disambungkan ke pelayan Control Center lain.';

  @override
  String get signInErrorNotAdmin =>
      'Hanya pentadbir atau pemilik ruang kerja Slack boleh menyambungkannya ke Control Center buat kali pertama. Minta salah seorang daripada mereka menambah aplikasi itu.';

  @override
  String signInErrorSuspended(String provider) {
    return 'Aplikasi $provider digantung. Tarik balik penggantungan di $provider dan cuba lagi.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect telah menyekat pelayan ini. Hubungi pengendali pelayan Connect anda.';

  @override
  String get signInErrorUnknown =>
      'Log masuk gagal atas sebab yang tidak dilaporkan oleh pelayan. Cuba lagi.';

  @override
  String get signInPhishingTitle => 'Log masuk tidak dimulakan di sini';

  @override
  String get signInPhishingBody =>
      'Log masuk ini tidak dimulakan daripada aplikasi ini. Jika seseorang menghantar pautan ini kepada anda, jangan teruskan.';

  @override
  String get signInPhishingDetail =>
      'Tiada apa-apa dihantar. Menyelesaikan log masuk yang dimulakan orang lain akan menyambungkan akaun anda ke pelayan mereka.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Log masuk ke $provider diperlukan';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Tindakan ini berjalan atas nama anda di $provider, dan anda belum log masuk. Log masuk, kemudian cuba lagi.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Anda belum log masuk ke $provider. Semua yang anda lakukan di sini berjalan atas nama anda, jadi log masuk dahulu.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Log masuk ke $provider belum disediakan pada pelayan ini.';
  }

  @override
  String get githubInstallations => 'Pemasangan aplikasi GitHub';

  @override
  String get githubInstallationsDescription =>
      'Tempat aplikasi GitHub dipasang, dalam kalangan akaun tempat repositori ruang kerja ini dimiliki.';

  @override
  String get githubInstallationsEmpty =>
      'Aplikasi GitHub tidak dipasang pada mana-mana akaun tempat repositori ruang kerja ini dimiliki.';

  @override
  String get githubInstallApp => 'Pasang aplikasi GitHub';

  @override
  String get githubInstallationSuspended => 'Digantung';

  @override
  String get linearAutomationTitle => 'Automasi Linear';

  @override
  String get linearAutomationHint =>
      'Membolehkan ejen dan saluran paip ruang kerja ini bertindak dalam Linear sebagai aplikasi, bukan sebagai individu. Pentadbir ruang kerja yang menyambungkannya.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Disambungkan ke $account';
  }

  @override
  String get connectModeHosted => 'Gunakan aplikasi Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Log masuk melalui Control Center Connect. Connect memeterai setiap log masuk supaya hanya pelayan ini boleh membukanya, mengeluarkan token GitHub yang terhad kepada satu repositori, tidak menyimpan sebarang kunci repositori dan tidak pernah menerima kod sumber anda.';

  @override
  String get connectModeOwn => 'Gunakan aplikasi saya sendiri';

  @override
  String get connectModeOwnHint =>
      'Daftarkan sendiri apl GitHub, Google dan Linear di bawah Tetapan → Pelayan → Daftar masuk tunggal, dan sambungkan apl Slack milik setiap ruang kerja di bawah Ruang kerja → Integrasi, tempat ruang kerja juga boleh memilih apl sendiri atau Connect. «Cipta App GitHub saya» menyediakan GitHub dalam satu langkah.';

  @override
  String get connectModeCustom => 'Gunakan pelayan Connect tersuai';

  @override
  String get connectModeCustomHint =>
      'Organisasi anda menjalankan pelayan Connect sendiri. Log masuk pergi ke sana dan bukannya ke pelayan Control Center.';

  @override
  String get connectModeUnset => 'Belum disediakan';

  @override
  String get connectCustomUrlLabel => 'URL pelayan Connect';

  @override
  String get connectCustomUrlInvalid =>
      'Masukkan alamat HTTPS, contohnya https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'HTTP biasa hanya sampai ke Connect pada mesin ini. Gunakan HTTPS untuk apa-apa sahaja dalam rangkaian.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Aplikasi dihoskan Control Center belum tersedia dalam binaan ini. Gunakan aplikasi anda sendiri atau pelayan Connect tersuai.';

  @override
  String get connectErrorSignature =>
      'Konfigurasi Connect gagal semakan tandatangan. Log masuk melalui Connect dijeda sehingga ia disahkan semula.';

  @override
  String get connectErrorRollback =>
      'Connect memberikan konfigurasi yang lebih lama daripada yang sudah dilihat pelayan ini, jadi ia ditolak. Log masuk melalui Connect dijeda.';

  @override
  String get connectErrorUnreachable =>
      'Pelayan ini tidak dapat mencapai Connect sekarang. Log masuk yang menggunakannya akan gagal sehingga ia kembali.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect telah menyekat ID pemasangan pelayan ini. Hubungi pengendali pelayan Connect anda.';

  @override
  String get connectErrorPinsChanged => 'Aplikasi Connect telah berubah';

  @override
  String get connectErrorProtocol =>
      'Connect menjawab dengan cara yang tidak difahami pelayan ini. Kemas kini pelayan atau semak URL Connect.';

  @override
  String get connectErrorUnknown =>
      'Connect melaporkan masalah tanpa penjelasan. Jalankan ujian untuk mencuba lagi.';

  @override
  String get connectPinsConfirmHint =>
      'Pelayan Connect anda kini menamakan aplikasi GitHub, Google, Linear atau Slack yang berbeza daripada yang disematkan oleh pelayan ini semasa penggunaan pertama. Percayai hanya jika pengendalinya telah memaklumkan anda terlebih dahulu.';

  @override
  String get connectConfirmPins => 'Percayai aplikasi baharu';

  @override
  String get connectStale =>
      'Konfigurasi yang digunakan lebih lama daripada dijangka. Jalankan ujian untuk menyegarkannya.';

  @override
  String get connectLaneSourceOwn => 'Aplikasi sendiri';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Mati';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Aplikasi siapa yang digunakan oleh pelayan ini untuk GitHub, Google Calendar, Linear, Slack dan carian GIF.';

  @override
  String get connectFactMode => 'Aplikasi log masuk';

  @override
  String get connectHealthDown => 'Tidak berfungsi';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL dalam persekitaran pelayan ini menetapkan perkara ini. Ubah di sana dan mulakan semula pelayan.';

  @override
  String get connectLanesTitle => 'Tempat setiap log masuk berjalan';

  @override
  String get connectLanesDescription =>
      'Aplikasi sendiri sentiasa diutamakan berbanding Connect untuk pembekalnya.';

  @override
  String get connectServerGroup => 'Pelayan ini';

  @override
  String get connectInstallId => 'ID pemasangan';

  @override
  String get connectInstallIdHint =>
      'Mengenal pasti pelayan ini kepada Connect. Berikan kepada pemilik organisasi atau pengendali Connect yang memintanya.';

  @override
  String get connectInstallIdEmpty =>
      'Diberikan kali pertama pelayan ini menggunakan Connect.';

  @override
  String get connectTestOk => 'Connect berfungsi.';

  @override
  String get connectRotateKey => 'Putar kunci';

  @override
  String get connectRotateKeyTitle => 'Putar kunci Connect pelayan ini?';

  @override
  String get connectRotateKeyBody =>
      'Pelayan ini mendapat kunci dan ID pemasangan baharu, dan ID lama dibatalkan di Connect: log masuk yang dimeterai di bawahnya dan kunci lama berhenti berfungsi di sana, jadi semua yang log masuk melalui Connect perlu log masuk semula. Token yang sudah dikeluarkan kekal berfungsi sehingga tamat tempoh. Log masuk melalui apl anda sendiri tidak terjejas. Jika Connect tidak dapat dihubungi, tiada apa yang berubah dan anda boleh cuba lagi.';

  @override
  String get connectRotateKeyDone =>
      'Kunci diputar. Semua orang yang log masuk melalui Connect perlu log masuk semula.';

  @override
  String get connectCliLabel => 'Daripada terminal';

  @override
  String get onboardingStepSignIn => 'Log masuk';

  @override
  String get onboardingStepTickets => 'Tiket';

  @override
  String get onboardingTicketsTitle => 'Di manakah tiket anda disimpan?';

  @override
  String get onboardingTicketsSubtitle =>
      'Simpan tiket dalam Control Center, atau kerjakan tiket yang sudah dimiliki pasukan anda dalam Linear. Dengan Linear, log masuk supaya apa yang anda lakukan di sana dilakukan sebagai anda. Anda boleh menukar ini kemudian dalam Tetapan → Ruang kerja → Integrasi.';

  @override
  String get onboardingConnectTitle => 'Pilih cara orang log masuk';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center berfungsi dengan GitHub, Google Calendar, Linear, Slack dan carian GIF melalui aplikasi yang didaftarkan dengan setiap pembekal. Pilih aplikasi siapa yang digunakan oleh pelayan ini. Anda boleh mengubahnya kemudian di Tetapan → Pelayan → Daftar masuk tunggal.';

  @override
  String get onboardingConnectOwnNext =>
      'Cipta aplikasi GitHub untuk pelayan ini sekarang, atau tambah aplikasi anda kemudian di Tetapan → Pelayan → Daftar masuk tunggal.';

  @override
  String get providerServiceApiKey => 'Kunci API perkhidmatan';

  @override
  String get providerAppPartial => 'Persediaan belum selesai';

  @override
  String providerAppMissingFields(String fields) {
    return 'Masih tiada: $fields. Sehingga semua medan diisi, log masuk untuk pembekal ini ditolak dan bukannya dihantar melalui Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'ID klien melog masuk ahli. Kunci API perkhidmatan membolehkan pelayan ini membaca dan menulis dalam Linear sendiri.';

  @override
  String get providerCallbackUrls => 'URL panggilan balik';

  @override
  String get providerCallbackUrlHint =>
      'Daftarkan dengan pembekal tepat seperti yang dipaparkan.';

  @override
  String get providerAppCreateGitHubTitle => 'Cipta aplikasi GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub mendaftarkan aplikasi dengan kebenaran dan panggilan balik yang betul, kemudian menyerahkan kelayakannya kepada pelayan ini. Tiada apa-apa perlu disalin secara manual.';

  @override
  String get providerAppCreateGitHub => 'Cipta aplikasi GitHub saya';

  @override
  String get providerAppCreateGitHubOrg => 'Organisasi (pilihan)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Biarkan kosong untuk mencipta aplikasi di bawah akaun GitHub anda sendiri. Menciptanya di bawah organisasi memerlukan pemilik organisasi itu.';

  @override
  String get providerAppSignInReady => 'Orang boleh log masuk.';

  @override
  String get chatLinkWaiting => 'Menunggu mesej langsung anda…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Adakah ini akaun $provider anda?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Akaun ini menghantar kod anda kepada bot. Sahkan hanya jika ia milik anda: setelah dipautkan, apa yang dihantarnya dalam $provider bertindak sebagai anda dalam ruang kerja ini.';
  }

  @override
  String get chatLinkDecline => 'Tolak';

  @override
  String chatLinkDeclined(String provider) {
    return 'Tiada apa-apa dipautkan. Dapatkan kod baharu jika anda masih mahu memautkan akaun $provider anda.';
  }

  @override
  String get chatLinkNewCode => 'Dapatkan kod baharu';

  @override
  String signInAddControlCenter(String provider) {
    return 'Tambah Control Center ke $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center telah ditambah ke $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Memasang aplikasi Control Center kongsi dalam ruang kerja $provider anda. Tiada aplikasi untuk dicipta dan tiada token untuk ditampal.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Tambah ke $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Berjalan pada aplikasi Control Center kongsi, jadi tiada token atau tetapan bot untuk diurus di sini.';

  @override
  String get chatTicketDraftsTitle => 'Draf tiket daripada sembang';

  @override
  String get chatTicketDraftsDescription =>
      'Draf hanya menjadi tiket tunggakan apabila anda menciptanya di sini. Draf yang ditinggalkan dibuang selepas sehari.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Daripada $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Cipta tiket';

  @override
  String chatTicketDraftCreated(String key) {
    return '$key dicipta';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Masih tiada: $fields. Sehingga semua medan diisi, penyedia ini dimatikan dalam ruang kerja ini dan tidak beralih kepada apl pelayan.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Menukar apl akan log keluar semua orang dalam ruang kerja ini. Mereka perlu log masuk semula dengan apl baharu.';

  @override
  String get workspaceProviderAppKlipyKey => 'Kunci apl';

  @override
  String get workspaceProviderAppKlipyHint =>
      'Carian GIF dalam ruang kerja ini menggunakan kunci ini.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrasi';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Hos kod, tiket, kalendar, sembang dan carian GIF dalam ruang kerja ini, serta apl yang digunakan untuk log masuk.';

  @override
  String get workspaceConnectDescription =>
      'Apl yang digunakan ruang kerja ini untuk GitHub, Google Calendar, Linear, Slack dan carian GIF. Melainkan pentadbir memilih lain, ia mengikut pelayan ini.';

  @override
  String get workspaceConnectModeInherit => 'Sama seperti pelayan ini';

  @override
  String get workspaceConnectInheritHosted =>
      'Pelayan ini menggunakan apl Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Pelayan ini menggunakan pelayan Connect di $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Pelayan ini menggunakan apl sendiri.';

  @override
  String get workspaceConnectInheritUnset =>
      'Pemilik pelayan belum memilih, jadi apl pelayan itu sendiri yang digunakan.';

  @override
  String get workspaceConnectOwnHint =>
      'Hanya apl ruang kerja ini yang digunakan. Tambahkan setiap satu di bawah, bersebelahan pembekalnya. Pembekal tanpa apl dimatikan di sini; apl pelayan ini dan Connect tidak digunakan sebagai ganti.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'HTTPS sahaja. Alamat dalam rangkaian persendirian atau tempatan ditolak.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL dalam persekitaran pelayan ini menetapkan ke mana log masuk dihantar, jadi ruang kerja ini tidak boleh memilih Connect sendiri. Ia boleh mengikut pelayan ini atau menggunakan apl sendiri.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Tukar apl log masuk ruang kerja ini?';

  @override
  String get workspaceConnectSwitchBody =>
      'Semua orang dalam ruang kerja ini perlu log masuk semula ke GitHub, Linear dan Google Calendar melalui apl baharu. Log masuk yang dibuat melalui apl semasa akan berhenti berfungsi di sini.';

  @override
  String get workspaceConnectSwitchAction => 'Tukar apl';

  @override
  String get workspaceConnectLanesDescription =>
      'Mengikut pilihan di atas. Pembekal tidak pernah kembali kepada apl lain.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Apl ruang kerja';

  @override
  String get workspaceConnectLaneServerOwn => 'Apl pelayan';

  @override
  String get workspaceGitHubAppTitle => 'Apl GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Apl sendiri ruang kerja ini bertindak untuk repositorinya dan log masuk ahli. Ia tidak sekali-kali kembali kepada apl pelayan ini atau Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Ruang kerja ini menggunakan apl GitHub yang disediakan oleh apl log masuknya. Pasangkannya pada akaun yang memiliki repositori anda.';

  @override
  String get workspaceGitHubAppActingTitle => 'Bertindak untuk ruang kerja ini';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Bot apl mengulas, menyemak dan membuat undian pada permintaan tarik dalam repositori ruang kerja ini.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'Apl $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Log masuk dan permintaan $provider dalam ruang kerja ini hanya menggunakan apl ini.';
  }

  @override
  String get workspaceGifsTitle => 'GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'Carian GIF menggunakan kunci Klipy ruang kerja ini.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'Carian GIF menggunakan kunci Klipy pelayan ini.';

  @override
  String get workspaceGifsSourceConnect =>
      'Carian GIF berjalan melalui Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'Carian GIF dimatikan dalam ruang kerja ini.';

  @override
  String openOnForge(String forge) {
    return 'Buka di $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Memaparkan $count fail pertama. $forge tidak menyenaraikan selebihnya.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Sambungkan hos kod untuk memuatkan permintaan tarik';

  @override
  String get connectForgeHint =>
      'Sambungkan GitHub, GitLab atau Bitbucket dalam Tetapan → Anda → Profil';

  @override
  String get addForgeRepoPrompt =>
      'Tambahkan sekurang-kurangnya satu repositori di GitHub, GitLab atau Bitbucket untuk melihat permintaan tarik';

  @override
  String get composePrNoForgeRepo => 'Tiada repositori yang dihoskan dipilih';

  @override
  String get composePrNoForgeRepoHint =>
      'Pilih ruang kerja dengan repositori di GitHub, GitLab atau Bitbucket untuk membuka permintaan tarik.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Sambungkan $forge untuk membuka permintaan tarik dalam repositori ini';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Log masuk $provider anda sebagai $account telah tamat. Log masuk semula.';
  }

  @override
  String get connectionPaused =>
      'Dijeda: perkhidmatan log masuk ruang kerja ini telah berubah';

  @override
  String connectionUnreachable(String provider) {
    return '$provider tidak dapat dihubungi sekarang. Mencuba semula.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Log masuk anda disimpan dan akan berfungsi semula apabila perkhidmatan kembali. Pentadbir ruang kerja boleh menyemak tetapan log masuk dalam Integrasi.';

  @override
  String get signInErrorAttemptUnknown =>
      'Pelayan telah dimulakan semula. Mulakan log masuk sekali lagi.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Log masuk dengan $provider belum disediakan untuk ruang kerja ini.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Log masuk dengan $provider disediakan dengan salah: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Ruang kerja ini menggunakan aplikasinya sendiri tetapi tiada aplikasi $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Binaan ini tidak dapat mengesahkan Control Center Connect, jadi log masuk dengan $provider dimatikan.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Perkhidmatan log masuk ruang kerja ini telah menukar identitinya. Pentadbir perlu mengesahkannya.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Perkhidmatan log masuk ruang kerja ini tidak dapat dihubungi sekarang.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Alamat perkhidmatan log masuk ruang kerja ini tiada atau tidak sah.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Pengendali pelayan telah menetapkan perkhidmatan log masuk, jadi pilihan ruang kerja ini tidak terpakai.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Perkhidmatan log masuk ruang kerja ini tidak menawarkan $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Buka integrasi';

  @override
  String get signInOpenServerSettings => 'Buka tetapan log masuk';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Ini berjalan atas nama anda di $provider, dan anda belum menambah token. Tambah satu, kemudian cuba lagi.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Putuskan $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Anda perlu menyambung $provider semula untuk bekerja pada repositorinya.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Ini memutuskan $provider dalam ruang kerja ini sahaja. Ruang kerja lain mengekalkan sambungan sendiri.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Ini memutuskan $provider dalam setiap ruang kerja yang berkongsi sambungan ini.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider diputuskan daripada ruang kerja ini';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider diputuskan daripada semua ruang kerja';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Pasang GitHub App pada $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Automasi tidak dapat mencapai $repos sehingga App dipasang di sana.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Tambah $repos pada repositori GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'App telah dipasang pada akaun ini tetapi belum dapat melihat repositori ini.';

  @override
  String get repoAccessChooseRepos => 'Pilih repositori';

  @override
  String get repoAccessSuspendedTitle => 'Pemasangan GitHub App digantung';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Automasi untuk $repos dijeda sehingga pemilik akaun menyambung semula pemasangan di GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Automasi dijeda';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Orang yang bertanggungjawab atas automasi ruang kerja ini tidak lagi dapat melihat $repos, jadi tiada apa-apa berjalan di sana bagi pihaknya.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Orang yang bertanggungjawab atas automasi ruang kerja ini belum log masuk ke forge, jadi automasi untuk $repos menunggu sehingga mereka log masuk.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Tidak dapat menyemak akses ke $repos. Mencuba semula.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Minta $admins membetulkan perkara ini.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Minta pentadbir ruang kerja membetulkan perkara ini.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Log masuk ke $forge untuk melihat pull request daripada $count lagi repositori',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositori disembunyikan kerana akaun $forge anda tidak dapat melihatnya',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositori disembunyikan kerana anda tiada akses dalam ruang kerja ini',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menyemak akses anda ke $count lagi repositori…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Dipautkan, tetapi automasi belum dapat mencapai semuanya';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Pasang pada organisasi lain';

  @override
  String get forgeTokenEmailLabel => 'E-mel akaun Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Masukkan alamat e-mel akaun Atlassian anda.';

  @override
  String get forgeTokenApiTokenLabel => 'Token API';

  @override
  String get forgeTokenBitbucketHint =>
      'Token API Bitbucket berfungsi bersama e-mel akaun Atlassian yang menciptanya.';

  @override
  String get automationTokensTitle => 'Token automasi';

  @override
  String get automationTokensRepoHint =>
      'Kerja latar belakang di GitLab dan Bitbucket, seperti kemas kini pull request, komen semakan AI dan merge request yang tidak diminta sesiapa, menggunakan token akses bot, bukan milik seseorang. Token repositori sendiri mengatasi token ruang kerja.';

  @override
  String get automationTokensWorkspaceHint =>
      'Digunakan untuk setiap repositori GitLab atau Bitbucket dalam ruang kerja ini yang tiada token automasi sendiri. Kerja latar belakang di sana dipaparkan sebagai bot token ini.';

  @override
  String get automationTokenNone => 'Tiada token. Automasi dijeda di sini.';

  @override
  String get automationTokenFromWorkspace => 'Menggunakan token ruang kerja';

  @override
  String automationTokenActsAs(String name) {
    return 'Bertindak sebagai $name';
  }

  @override
  String get automationTokenStored => 'Token akses ditambah';

  @override
  String get automationTokenRejected =>
      'Platform menolak token ini. Gantikannya.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Token automasi $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Tampal token akses projek atau kumpulan. Ia memerlukan read_api dan read_repository; tambah api dan write_repository untuk komen, merge request dan push. GitLab memaparkan kerjanya sebagai bot token.';

  @override
  String get automationTokenBitbucketHint =>
      'Tampal token akses repositori, projek atau ruang kerja dengan kebenaran baca repositori, serta tulis pull request untuk komen dan pull request. Token API anda sendiri diletakkan di bawah Anda → Profil, bukan di sini.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token disimpan, tetapi ia tidak dapat membaca $repos. Automasi di sana kekal dijeda.';
  }

  @override
  String get automationTokenRemoveTitle => 'Alih keluar token automasi?';

  @override
  String get automationTokenRemoveBody =>
      'Automasi yang bergantung pada token ini dijeda sehingga token lain ditambah.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Setiap repositori $forge tanpa token sendiri';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Tiada token automasi yang dapat membaca $repos, jadi kerja latar belakang di sana dijeda.';
  }

  @override
  String get settingsCommitsDescription =>
      'Komit daripada kerja yang anda mulakan membawa nama anda. Pilih siapa lagi yang diberi kredit, dan sama ada forge menunjukkan komit anda sebagai disahkan.';

  @override
  String get settingsCommitAuthorshipSection => 'Pengarang';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Kerja yang anda mulakan';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Anda ialah pengarang dan pengkomit, di bawah e-mel yang disahkan forge anda untuk log masuk anda. Ini meliputi sembang dengan ejen, saluran paip yang anda mulakan dan komit yang anda buat dalam editor.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Larian automatik';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Larian yang dimulakan oleh jadual atau webhook dikomit sebagai bot, dan tidak pernah ditandatangani.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Sehingga anda log masuk ke forge dalam ruang kerja, larian anda di sana dikomit sebagai bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Beri kredit kepada Control Center sebagai pengarang bersama';

  @override
  String get settingsCoauthorCreditDescription =>
      'Komit anda menamakan Control Center (@usectrl) sebagai pengarang bersama, dan larian automatik yang anda aktifkan menamakan anda. Apabila dimatikan, kedua-dua baris tidak ditambah.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Tetapan ruang kerja ini mengatasi pilihan peribadi anda. Keutamaan anda disimpan tetapi tidak terpakai di sini.';

  @override
  String get settingsCoauthorCreditLoading => 'Memuatkan tetapan atribusi…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Kredit pengarang bersama';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Sama ada komit membawa baris pengarang bersama: Control Center pada komit ahli sendiri, dan ahli yang mengaktifkan larian automatik pada komitnya. Pilihan di sini mengatasi pilihan setiap ahli.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Gunakan keutamaan setiap ahli';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Sentiasa tambah kredit pengarang bersama';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Jangan sekali-kali tambah kredit pengarang bersama';

  @override
  String get settingsCommitSigningSection => 'Komit yang disahkan';

  @override
  String get settingsCommitSigningStatusOn => 'Menandatangani';

  @override
  String get settingsCommitSigningStatusOff => 'Tidak menandatangani';

  @override
  String get settingsCommitSigningIntro =>
      'Pelayan ini boleh menandatangani komit anda dengan kunci milik anda, supaya GitHub dan GitLab menunjukkannya sebagai disahkan. Tiada apa yang ditandatangani sehingga anda mencipta kunci.';

  @override
  String get settingsCommitSigningCreate => 'Cipta kunci tandatangan';

  @override
  String get settingsCommitSigningCreated =>
      'Kunci tandatangan dicipta. Tambahkannya pada akaun forge anda.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Kunci awam';

  @override
  String get settingsCommitSigningKeyCopied => 'Kunci awam disalin';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Cap jari';

  @override
  String get settingsCommitSigningCreatedLabel => 'Dicipta';

  @override
  String get settingsCommitSigningAddTitle =>
      'Tambahkannya pada akaun forge anda';

  @override
  String get settingsCommitSigningAddDescription =>
      'Komit hanya dipaparkan sebagai disahkan selagi anda juga log masuk ke forge itu dalam ruang kerja, supaya forge itu mengesahkan e-mel anda.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Tetapkan Key type kepada Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Tetapkan Usage type kepada Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Komit di Bitbucket tidak ditandatangani. Jangan tambah kunci ini pada akaun Bitbucket anda: kunci SSH di sana juga ialah log masuk.';

  @override
  String get settingsCommitSigningUnsupported => 'Tidak disokong';

  @override
  String get settingsCommitSigningTrustTitle => 'Apa yang anda percayakan';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Kunci persendirian tidak pernah meninggalkan pelayan ini.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Sesiapa yang mengawal pelayan ini boleh menandatangani komit sebagai anda selagi kunci berada pada akaun forge anda.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'Di GitHub, komit yang sudah dipaparkan sebagai disahkan kekal disahkan selepas anda mengalih keluar kunci.';

  @override
  String get settingsCommitSigningDelete => 'Padam kunci';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Padam kunci tandatangan anda?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Komit anda tidak lagi ditandatangani mulai sekarang. Kunci kekal pada akaun forge anda sehingga anda mengalih keluarnya di sana.';

  @override
  String get settingsCommitSigningDeleted => 'Kunci tandatangan dipadam';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Tidak dapat memuatkan kunci tandatangan anda: $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Siapa anda dalam setiap ruang kerja, serta akaun hos kod, tiket, kalendar dan sembang milik anda sendiri.';

  @override
  String get accountSectionTitle => 'Akaun';

  @override
  String get accountSectionDescription =>
      'Nama pengguna dan nama anda mengikut anda ke setiap ruang kerja. Ruang kerja boleh memaparkan nama atau e-mel yang berbeza: tetapkannya di Ruang kerja → Profil & identiti.';

  @override
  String accountLoadFailed(String error) {
    return 'Tidak dapat memuatkan profil anda: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Nama yang dilihat orang pada mesej dan semakan anda.';

  @override
  String get accountDisplayNameRequired => 'Masukkan nama paparan.';

  @override
  String get accountFieldCannotBeCleared =>
      'Ini boleh diubah tetapi tidak boleh dialih keluar.';

  @override
  String get accountAvatarLabel => 'Gambar';

  @override
  String get accountAvatarHint =>
      'Pautan ke imej persegi, bermula dengan https://.';

  @override
  String get accountAvatarInvalid =>
      'Gunakan pautan yang bermula dengan https://.';

  @override
  String get usernameLabel => 'Nama pengguna';

  @override
  String get usernameRule =>
      '2 hingga 32 huruf kecil, digit, titik, sengkang atau garis bawah. Orang menyebut anda dengannya.';

  @override
  String get usernameAvailable => 'Tersedia.';

  @override
  String usernameAvailableAs(String username) {
    return 'Tersedia. Ia akan disimpan sebagai $username.';
  }

  @override
  String get usernameInvalid =>
      'Gunakan 2 hingga 32 huruf kecil, digit, “.”, “_” atau “-”, bermula dan berakhir dengan huruf atau digit.';

  @override
  String get usernameReserved => 'Nama pengguna itu ditempah.';

  @override
  String get usernameTaken => 'Nama pengguna itu sudah diambil.';

  @override
  String get usernameCheckFailed =>
      'Tidak dapat menyemak nama ini sekarang. Anda masih boleh menyimpan; pelayan yang menentukan.';

  @override
  String get linkedAccountsTitle => 'Akaun yang disambungkan';

  @override
  String get linkedAccountsIdentityProvider => 'Penyedia identiti';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Perlu log masuk';

  @override
  String get linkedAccountStatusPaused => 'Dijeda';

  @override
  String get linkedAccountStatusUnreachable => 'Tidak dapat dicapai';

  @override
  String get ssoIdentityDescription =>
      'Pembekal identiti tempat akaun anda log masuk. Sesiapa yang menjalankan pelayan ini yang menguruskannya.';

  @override
  String get settingsAccountsDescription =>
      'Akaun yang anda sambungkan untuk diri sendiri. Control Center bertindak sebagai anda melalui akaun tersebut, dan perubahan padanya hanya memberi kesan kepada anda.';

  @override
  String get accountReachServer =>
      'Digunakan dalam setiap ruang kerja pada pelayan ini.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Hanya digunakan dalam $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub hanya digunakan dalam $workspace, yang mempunyai apl log masuk sendiri. GitLab dan Bitbucket digunakan dalam setiap ruang kerja pada pelayan ini.';
  }

  @override
  String get yourAccountLabel => 'Akaun anda';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Akaun anda: $status. Membuka Anda → Profil.';
  }

  @override
  String get yourForgeAccountNone => 'Tiada akaun hos kod disambungkan';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Tiada akaun $provider disambungkan';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Tiada akaun $provider dipautkan';
  }

  @override
  String get demoUnavailableAccount =>
      'Anda tetamu sementara dalam demo, jadi tiada akaun untuk diubah: tiada nama pengguna, profil atau akaun yang disambungkan.';

  @override
  String get onboardingStepYou => 'Anda';

  @override
  String get onboardingYouTitle => 'Pilih nama pengguna anda';

  @override
  String get onboardingYouSubtitle =>
      'Nama pengguna anda ialah cara orang menyebut anda dan cara kerja anda dilabelkan. Anda boleh menukarnya dan nama paparan anda kemudian di Tetapan → Anda → Profil.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Namakan ruang kerja pertama anda: projek, pasukan atau inisiatif. Anda boleh menambah logo sekarang dan memautkan repositori kemudian dalam Tetapan → Ruang kerja → Repositori.';

  @override
  String get onboardingSandboxSubtitle =>
      'Ejen berjalan di dalam kotak pasir, jadi ia tidak boleh menyentuh bahagian lain mesin anda. Anda boleh melangkau langkah ini sekarang dan menghidupkannya kemudian dalam Tetapan → Pelayan → Kotak pasir.';

  @override
  String get onboardingVoiceSubtitle =>
      'Pilih model pertuturan dan pasangnya untuk mendikte mesej ke dalam komposer. Parakeet TDT v3, model yang disyorkan, pantas dan pelbagai bahasa, dan ia berjalan pada pelayan anda. Anda boleh melangkau langkah ini dan menghidupkannya kemudian dalam Tetapan → Pelayan → Model suara & mesyuarat.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Akaun $provider ini sudah disambungkan kepada orang lain pada pelayan ini. Log masuk dengan akaun $provider yang lain.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Token tamat tempoh $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token tamat tempoh pada $date. Tampal yang baharu untuk terus berfungsi.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge tidak dapat dihubungi untuk menyemak token ini. Cuba sebentar lagi.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge tidak menerima token ini. Semak sama ada anda menyalin semuanya dan ia belum dibatalkan.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Ini bukan token peribadi. Tampal token akses peribadi daripada akaun $forge anda sendiri, bukan token projek, kumpulan, ruang kerja atau bot.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Token ini tidak mempunyai skop $scope, yang diperlukan untuk semakan dan ulasan. Cipta satu yang mempunyainya.';
  }

  @override
  String get personTokenExpired =>
      'Token ini telah tamat tempoh. Cipta yang baharu dan tampalkannya di sini.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Ejen yang anda mulakan boleh membuat komit yang ditandatangani sebagai anda, dalam mana-mana repositori tempat mereka bekerja. Memadam kunci di sini menghentikannya serta-merta: larian yang sedang berjalan tidak menandatangani apa-apa lagi.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Kunci tidak ditukar, dan tiada apa yang berubah: $error Cuba lagi.';
  }

  @override
  String get noWorkspaceInviteTitle =>
      'Anda belum berada dalam mana-mana ruang kerja';

  @override
  String get noWorkspaceInviteBody =>
      'Admin ruang kerja perlu menjemput anda, atau pemilik pelayan boleh mencipta ruang kerja untuk anda. Ia dibuka di sini sebaik sahaja anda ditambah.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Log masuk sebagai $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Semak semula';

  @override
  String get noWorkspaceSignOut => 'Log keluar';

  @override
  String get workspaceCreateOwnerOnly =>
      'Hanya pemilik pelayan boleh mencipta ruang kerja. Minta mereka mencipta satu, atau minta admin ruang kerja menjemput anda.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo tidak berada dalam mana-mana ruang kerja anda, dan anda tidak berada dalam ruang kerja untuk menambahkannya. Minta admin ruang kerja menjemput anda.';
  }

  @override
  String get serverOwnerOnly => 'Hanya pemilik pelayan boleh melakukan ini';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Editor penuh berjalan pada mesin pelayan itu sendiri, jadi hanya pemilik pelayan boleh membukanya. Anda masih boleh membuka dan mengedit fail daripada Explorer.';

  @override
  String get terminalSandboxedBadge => 'Dalam kotak pasir';

  @override
  String get terminalSandboxedHint =>
      'Berjalan dalam kotak pasir di dalam folder ruang kerja ini, jadi sesetengah alat dan laluan hos tidak tersedia di sini.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Shell hos berjalan pada pelayan tanpa kotak pasir, jadi hanya pemilik pelayan boleh membukanya. Terminal biasa berjalan dalam kotak pasir.';

  @override
  String get terminalOutsideWorkspace =>
      'Terminal hanya boleh dibuka di dalam folder ruang kerja ini sendiri.';

  @override
  String get environmentHostOwnerOnly =>
      'Hanya pemilik pelayan boleh menyimpan atau meluluskan persekitaran yang berjalan pada hos pelayan. Admin ruang kerja boleh menggunakan yang berjalan dalam rig.';

  @override
  String get settingsCommitsNoHooks =>
      'Komit yang anda buat dalam editor apl ini tidak menjalankan Git hooks daripada repositori, seperti git commit --no-verify: pelayan menjalankan Git pada hosnya sendiri, dalam pepohon yang boleh diubah oleh ejen dan pull request.';

  @override
  String get mcpTokenDescription =>
      'Klien MCP menghantar token ini bersama setiap permintaan, sebagai pengepala Authorization: Bearer. Pelayan mencipta token ini pada permulaan pertama; anda boleh menjananya semula tetapi tidak boleh mengalih keluarnya.';

  @override
  String get mcpShowToken => 'Tunjukkan token';

  @override
  String get mcpHideToken => 'Sembunyikan token';

  @override
  String get mcpRotateToken => 'Jana semula token';

  @override
  String get mcpRotateTokenTitle => 'Jana semula token MCP?';

  @override
  String get mcpRotateTokenBody =>
      'Pelayan bertukar kepada token baharu serta-merta. Setiap klien MCP yang masih menggunakan token semasa akan ditolak sehingga anda memberinya yang baharu.';

  @override
  String get mcpTokenRotated =>
      'Token dijana semula. Beri klien MCP anda yang baharu.';

  @override
  String get mcpOwnerOnlyTitle =>
      'Titik akhir MCP adalah untuk pemilik pelayan';

  @override
  String get mcpOwnerOnlyBody =>
      'Tokennya membuka setiap alat pada pelayan ini, jadi hanya pemilik pelayan boleh melihatnya, menjananya semula, atau memulakan dan menghentikan titik akhir.';

  @override
  String get activityRotatedMcpToken => 'Menjana semula token MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect tidak dapat membatalkan kunci lama';

  @override
  String get connectRotateKeyForceBody =>
      'Tiada apa yang berubah. Jika anda tetap menjana semula, pelayan ini mendapat kunci barunya, tetapi identiti lama kekal boleh digunakan di Connect itu sehingga log masuknya tamat tempoh.';

  @override
  String get connectRotateKeyAnyway => 'Jana semula juga';

  @override
  String get settingsAuditLog => 'Log audit';

  @override
  String get settingsAuditLogDescription =>
      'Siapa menukar apa, di mana dan bagaimana ia berakhir, merentasi pelayan dan setiap ruang kerja yang anda urus. Operasi pelayan merekod nama argumen, bukan nilainya.';

  @override
  String get auditLogNoAccessTitle => 'Pentadbir sahaja';

  @override
  String get auditLogNoAccess =>
      'Log audit meliputi pelayan dan ruang kerja yang anda urus. Anda tidak mengurus mana-mana ruang kerja, jadi tiada apa untuk dipaparkan.';

  @override
  String get auditLogSourceServer => 'Pelayan';

  @override
  String get auditLogSourceWorkspace => 'Ruang kerja';

  @override
  String get auditLogAddFilter => 'Tapis';

  @override
  String get auditLogFilterOptionsHint => 'Tapis…';

  @override
  String get auditLogFilterActor => 'Pelaku';

  @override
  String get auditLogFilterSource => 'Ruang kerja';

  @override
  String get auditLogFilterOutcome => 'Hasil';

  @override
  String get auditLogFilterTime => 'Masa';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Berjaya';

  @override
  String get auditLogOutcomeDenied => 'Ditolak';

  @override
  String get auditLogOutcomeFailed => 'Gagal';

  @override
  String get auditLogTimeAtOrAfter => 'Pada atau selepas';

  @override
  String get auditLogTimeAfter => 'Selepas';

  @override
  String get auditLogTimeBefore => 'Sebelum';

  @override
  String get auditLogTimeAtOrBefore => 'Pada atau sebelum';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Masa $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 jam lalu';

  @override
  String get auditLogTimePresetDay => '24 jam lalu';

  @override
  String get auditLogTimePresetWeek => '7 hari lalu';

  @override
  String get auditLogTimePresetMonth => '30 hari lalu';

  @override
  String get auditLogTimeExact => 'Masa tepat';

  @override
  String get auditLogTimeInvalid =>
      'Gunakan YYYY-MM-DD, dengan HH:MM secara pilihan';

  @override
  String get auditLogTimeAdd => 'Tambah';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo kini menunjuk kepada repositori yang berbeza';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Laluan ini kini menunjuk kepada repositori lain pada $forge. Pautkan semula untuk terus menggunakannya.';
  }

  @override
  String get repoRelink => 'Pautkan semula';

  @override
  String repoRelinked(String repo) {
    return 'Dipautkan semula $repo.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Laluan ini kini menunjuk kepada repositori yang berbeza. Admin ruang kerja perlu memautkannya semula sebelum ia boleh digunakan.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Akaun $forge anda tidak dapat membaca repositori ini.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Tidak dapat mengesahkan akses $forge anda. Cuba lagi.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Akaun forge anda tidak dapat membaca repositori ini.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Tidak dapat mengesahkan akses forge anda. Cuba lagi.';

  @override
  String get repoPathHostPath =>
      'Hanya pemilik pelayan boleh memautkan folder di luar storan ruang kerja ini.';

  @override
  String get repoPathMissing => 'Tiada apa-apa di laluan itu pada pelayan.';

  @override
  String get repoPathDataDir =>
      'Repositori tidak boleh menunjuk ke dalam folder data pelayan.';

  @override
  String get repoPathWorkspaceRoot =>
      'Repositori tidak boleh menjadi folder ruang kerja itu sendiri.';

  @override
  String get repoPathOriginMismatch =>
      'Asal git folder itu ialah repositori yang berbeza.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Disimpan. Mereka perlu log masuk ke $forge sebelum boleh membuka repositori ini.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Disimpan. Akaun $forge mereka belum dapat membaca repositori ini, jadi ia kekal tersembunyi daripada mereka.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Disimpan. Tidak dapat mengesahkan akses $forge mereka sekarang.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo tidak dipautkan dalam mana-mana ruang kerja anda. Minta pemilik pelayan menambahkannya.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Pemilik pelayan menambah repositori daripada folder pelayan.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Hanya anda yang memasukkan alamat ini. Log masuk tunggal tidak akan memadankannya sehingga pemilik pelayan mengesahkannya.';

  @override
  String get settingsServerPeople => 'Orang';

  @override
  String get settingsServerPeopleDescription =>
      'Setiap orang yang mempunyai akaun pada pelayan ini, dan sama ada alamat e-mel mereka telah disahkan.';

  @override
  String get serverPeopleLabel => 'Akaun';

  @override
  String get serverPeopleOwnerOnly =>
      'Hanya pemilik pelayan boleh melihat semua akaun dan mengesahkan alamat e-mel.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-mel belum disahkan';

  @override
  String get serverPeopleConfirmEmail => 'Sahkan e-mel';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Sahkan bahawa $email milik $name? Log masuk tunggal akan memadankan alamat ini dengan akaun mereka.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'Telah mengesahkan $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Ejen memerlukan kotak pasir pada pelayan ini';

  @override
  String get runSandboxUnavailable =>
      'Pelayan ini tiada kotak pasir, jadi hanya pemiliknya boleh menjalankan ejen di sini. Pemilik boleh memasang kotak pasir atau mematikan kotak pasir untuk semua orang.';

  @override
  String get repoPathIssueHostPath =>
      'Folder ini berada di luar storan ruang kerja. Sahkan bahawa pelayan ini dibenarkan menggunakannya.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Folder ini berada di luar storan ruang kerja. Hanya pemilik pelayan boleh mengesahkannya.';

  @override
  String get repoPathIssueMissing =>
      'Tiada apa-apa di laluan ini pada pelayan lagi. Alih keluar repositori ini dan tambahkannya semula daripada folder semasanya.';

  @override
  String get repoPathIssueUnusable =>
      'Folder ini tidak boleh digunakan sebagai repositori. Alih keluarnya dan tambah repositori daripada folder lain.';

  @override
  String get repoPathConfirm => 'Sahkan';

  @override
  String get repoPathConfirmAll => 'Sahkan semua';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folder berada di luar storan ruang kerja',
      one: '1 folder berada di luar storan ruang kerja',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Sahkan bahawa pelayan ini dibenarkan menggunakannya. Setiap repositori disemak semula dengan akses anda.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Log masuk ke $provider untuk melihat kod repositori ini.';
  }

  @override
  String get repoCodeSignIn => 'Log masuk';

  @override
  String get ideContentSearchFailed => 'Tidak dapat mencari dalam fail';

  @override
  String get ideWorktreeFileUnavailable =>
      'Fail ini tidak tersedia dalam worktree ini.';

  @override
  String get ideChangesLoadFailed => 'Tidak dapat memuatkan perubahan';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Laluan ini kini menunjuk kepada repositori yang berbeza pada $forge. Admin ruang kerja perlu memautkannya semula sebelum ia boleh digunakan.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Hanya pemilik pelayan boleh memulihkan sandaran. Anda masih boleh memuat turunnya.';

  @override
  String get terminalReadOnlyBadge => 'Baca sahaja';

  @override
  String get terminalReadOnlyHint =>
      'Anda boleh melihat terminal ini. Menaip di dalamnya, mengubah saiz atau menghentikannya memerlukan akses tulis ke setiap repositori dalam perbualan ini.';

  @override
  String get environmentOperateNeedsWrite =>
      'Anda boleh melihat persekitaran ini. Memulakan, menghentikan atau memulakan semula memerlukan akses tulis ke setiap repositori dalam perbualan ini.';

  @override
  String get environmentHostApprovalOwner =>
      'Berjalan pada pelayan ini. Luluskannya untuk membenarkannya bermula.';

  @override
  String get environmentHostApprovalMember =>
      'Berjalan pada pelayan ini. Pemilik pelayan perlu meluluskannya sebelum ia boleh bermula.';

  @override
  String get environmentHostApprove => 'Luluskan';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Luluskan sebagai admin ruang kerja: hanya salinan admin menunjukkan nilai rahsianya, dan meluluskan akan menyimpannya semula.';

  @override
  String get environmentHostUnapproved =>
      'Pemilik pelayan belum meluluskan persekitaran ini, jadi ia tidak boleh berjalan pada pelayan ini.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Anda belum meluluskan persekitaran ini. Ia berjalan pada pelayan ini, jadi ia akan bermula sebaik sahaja anda meluluskan definisinya.';

  @override
  String get environmentHostApprovalReview => 'Semak dan luluskan';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Log masuk ke $provider untuk membuka ruang ini.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Akaun $forge anda tidak dapat membaca repositori yang digunakan oleh ruang ini.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Akaun forge anda tidak dapat membaca repositori yang digunakan oleh ruang ini.';

  @override
  String get spaceAccessNoGrant =>
      'Anda tidak mempunyai akses baca kepada repositori yang digunakan oleh ruang ini. Admin ruang kerja boleh memberikannya.';

  @override
  String get spaceAccessFailed => 'Ruang ini tidak dapat dibuka.';

  @override
  String get contextExplorerRefused =>
      'Pecahan konteks tidak tersedia dalam sesi ini.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Repositori yang dipautkan memerlukan kedua-dua nama pemilik dan nama repositori.';

  @override
  String get repoCodeNoReadGrant =>
      'Anda tidak mempunyai akses baca untuk repositori ini. Admin ruang kerja boleh memberikannya.';

  @override
  String get repoCodeNoWriteGrant =>
      'Anda boleh membaca repositori ini tetapi tidak boleh mengubahnya. Admin ruang kerja boleh memberikan akses tulis.';

  @override
  String get repoCodeNoReviewGrant =>
      'Anda boleh membaca repositori ini tetapi tidak boleh menyemaknya. Admin ruang kerja boleh memberikan akses semakan.';

  @override
  String get rigWatchOnlyBadge => 'Tonton sahaja';

  @override
  String get rigWatchOnlyHint =>
      'Anda boleh menonton mesin ini. Mengawalnya, memajukan portnya, menampal ke dalamnya atau menjatuhkan fail ke dalamnya memerlukan akses tulis untuk setiap repositori dalam ruang ini.';

  @override
  String get rigStartNeedsWrite =>
      'Memulakan mesin di sini memerlukan akses tulis untuk setiap repositori dalam ruang ini. Admin ruang kerja boleh memberikannya.';

  @override
  String get rigViewRefused =>
      'Anda tidak boleh melihat mesin ini. Mesin ini milik ruang yang anda tidak mempunyai akses baca.';

  @override
  String get rigPortsWatchOnly =>
      'Menukar port ini memerlukan akses tulis untuk setiap repositori dalam ruang ini.';

  @override
  String get rigHolderOnly =>
      'Hanya orang yang mesin ini dibuka untuknya boleh mengawalnya. Mesin ini menggunakan log masuk orang itu sendiri.';

  @override
  String get rigHolderOnlyHint =>
      'Anda boleh menonton mesin ini. Mesin ini menggunakan log masuk orang yang mesin ini dibuka untuknya, jadi hanya orang itu yang boleh mengawalnya, memajukan portnya, menampal ke dalamnya atau menjatuhkan fail ke dalamnya.';

  @override
  String get refusalStorageBusy =>
      'Pangkalan data pelayan sedang sibuk. Cuba lagi sebentar nanti.';

  @override
  String get refusalStorageFull =>
      'Cakera pelayan sudah penuh, jadi tiada apa boleh disimpan. Pemilik pelayan perlu mengosongkan sedikit ruang.';

  @override
  String get refusalStorageDamaged =>
      'Data ruang kerja ini rosak. Pemilik pelayan perlu memulihkannya daripada sandaran.';

  @override
  String get refusalStorageReadOnly =>
      'Ruang kerja ini baca sahaja sehingga pemilik pelayan memulihkannya daripada sandaran, jadi perubahan tidak boleh disimpan.';

  @override
  String get refusalStorageNewerSchema =>
      'Data ini ditulis oleh versi pelayan yang lebih baharu. Kemas kini pelayan, kemudian cuba lagi.';

  @override
  String get refusalStorageForeignFile =>
      'Pelayan menemui fail pangkalan data yang tidak ditulisnya. Pemilik pelayan perlu menyemak folder data pelayan.';

  @override
  String get refusalWorkspaceDeleted => 'Ruang kerja ini telah dipadam.';

  @override
  String get refusalIdempotencyInProgress =>
      'Permintaan ini masih diproses. Tunggu sehingga selesai, kemudian semak hasilnya.';

  @override
  String get refusalImportMissingSource =>
      'Tiada fail pada laluan itu di pelayan. Tiada apa yang diganti.';

  @override
  String get refusalImportDamaged =>
      'Fail itu rosak, jadi ia tidak boleh dipulihkan. Tiada apa yang diganti.';

  @override
  String get refusalImportChecksumMismatch =>
      'Fail itu tidak sepadan dengan checksum yang direkodkan oleh sandarannya, jadi ia mungkin telah diubah atau rosak. Tiada apa yang diganti.';

  @override
  String get refusalImportNewerSchema =>
      'Fail itu ditulis oleh versi pelayan yang lebih baharu. Kemas kini pelayan untuk memulihkannya. Tiada apa yang diganti.';

  @override
  String get refusalImportForeignFile =>
      'Fail itu bukan pangkalan data ruang kerja. Tiada apa yang diganti.';

  @override
  String get refusalImportSchemaMismatch =>
      'Fail itu tidak dapat dinaik taraf kepada format pelayan ini. Tiada apa yang diganti.';

  @override
  String get refusalImportRouteConflict =>
      'Fail itu mengandungi pautan yang milik ruang kerja lain pada pelayan ini, dan memulihkannya akan mengambil alih pautan tersebut. Tiada apa yang diganti.';

  @override
  String get workspaceReadOnlyBannerTitle => 'Ruang kerja ini baca sahaja';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Datanya gagal semakan integriti, jadi perubahan tidak boleh disimpan. Semua masih boleh dibaca. Pemilik pelayan boleh memulihkannya daripada sandaran.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Datanya gagal semakan integriti, jadi perubahan tidak boleh disimpan. Semua masih boleh dibaca. Pulihkan daripada sandaran untuk menjadikannya boleh ditulis semula.';

  @override
  String get workspaceReadOnlyBannerAction => 'Buka sandaran';

  @override
  String get serverNoticesLabel => 'Memerlukan perhatian anda';

  @override
  String get serverNoticeReadOnlyStatus => 'Baca sahaja';

  @override
  String serverNoticeSince(String time) {
    return 'Sejak $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Pangkalan datanya gagal semakan integriti, jadi ia hanya membenarkan bacaan dan menolak setiap perubahan. Pulihkannya daripada sandaran dalam senarai di bawah; salinan baik terakhirnya disimpan sehingga anda berbuat demikian.';

  @override
  String get serverNoticeDetails => 'Butiran';

  @override
  String get backupSnapshotUnverified => 'Tidak disahkan';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Snapshot ini tidak boleh disahkan. Ia tidak pernah siap, atau diambil sebelum snapshot merekodkan checksum, jadi ia tidak boleh memulihkan keseluruhan pemasangan. Fail ruang kerja di dalamnya masih boleh dipulihkan satu demi satu.';

  @override
  String get backupSnapshotLastGoodCopy => 'Salinan baik terakhir';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Disimpan kerana ia mengandungi salinan baik terakhir bagi ruang kerja yang rosak. Pembersihan tidak menyentuhnya sehingga ruang kerja itu dipulihkan.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Ini ialah salinan baik terakhir bagi ruang kerja yang rosak. Jika dipadam, tiada apa lagi untuk memulihkan ruang kerja itu.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kebenaran ditahan untuk semakan anda. Ia disenaraikan di bahagian atas halaman ini.',
      one:
          '1 kebenaran ditahan untuk semakan anda. Ia disenaraikan di bahagian atas halaman ini.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Ditahan daripada salinan yang dipulihkan';

  @override
  String get importHoldsExplainer =>
      'Salinan yang dipulihkan tidak boleh memberi sebarang kebenaran pada pelayan ini dengan sendirinya. Kebenaran ini terdapat di dalamnya: terima satu untuk memberikannya semula, atau tolak untuk membuangnya.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Ejen boleh melakukan ini tanpa kelulusan: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Ejen boleh melakukan ini apabila seseorang meluluskannya: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Jalankan arahan yang bermula dengan $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Di mana-mana dalam ruang kerja ini';

  @override
  String importHoldScopeSpace(String space) {
    return 'Dalam ruang $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Untuk ejen $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Kotak pasir boleh menjalankan $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person boleh mengubah $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person boleh menyemak pull request dalam $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person mendapat akses $level kepada $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person mendapat peranan $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Jemputan terbuka untuk menyertai dengan peranan $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Jemputan terbuka untuk menyertai dengan peranan $role dan akses semak atau tulis kepada $count repositori',
      one:
          'Jemputan terbuka untuk menyertai dengan peranan $role dan akses semak atau tulis kepada 1 repositori',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Kebenaran yang tidak dapat diterangkan oleh versi aplikasi ini';

  @override
  String importHoldRestoredAt(String time) {
    return 'Dipulihkan $time';
  }

  @override
  String get importHoldAccept => 'Terima';

  @override
  String get importHoldDismiss => 'Tolak';

  @override
  String get importHoldAcceptTitle => 'Berikan kebenaran ini?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nMenerima bermakna kebenaran ini diberikan pada pelayan serta-merta.';
  }

  @override
  String get importHoldAccepted => 'Kebenaran diberikan.';

  @override
  String get importHoldNotApplied =>
      'Tiada kebenaran diberikan: pihak yang dituju, sama ada ahli atau repositori, tidak lagi wujud dalam ruang kerja ini.';

  @override
  String get mcpWorkspaceServers => 'Pelayan MCP ruang kerja';

  @override
  String get mcpWorkspaceServersDescription =>
      'Setiap larian ejen dalam ruang kerja ini mendapat alatan pelayan ini, sama ada dalam Claude Code atau harness terbina dalam. Control Center menyambung ke setiap pelayan dan menghantar alatannya.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Hanya pentadbir ruang kerja boleh melihat dan menukar pelayan MCP ruang kerja ini.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Pelayan MCP ruang kerja tidak tersedia pada pelayan yang disambungkan.';

  @override
  String get mcpWorkspaceServersEmpty => 'Belum ada pelayan MCP ruang kerja';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Tambah pelayan untuk memberi setiap larian ejen dalam ruang kerja ini alatannya.';

  @override
  String get mcpAddServer => 'Tambah pelayan';

  @override
  String get mcpStatusAwaitingApproval => 'Menunggu kelulusan';

  @override
  String get mcpPublicAddressesOnly => 'Alamat awam sahaja';

  @override
  String get mcpApproveServer => 'Luluskan';

  @override
  String get mcpApprovalStdioOwner =>
      'Pelayan ini menjalankan arahan pada hos pelayan, sebagai pengguna pelayan. Ia tidak akan dimulakan sehingga anda meluluskannya.';

  @override
  String get mcpApprovalStdioMember =>
      'Pelayan ini menjalankan arahan pada hos pelayan, jadi ia tidak akan dimulakan sehingga pemilik pelayan meluluskannya.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Pelayan ini hanya boleh mencapai alamat awam. Luluskannya untuk membenarkan ia mencapai rangkaian persendirian hos juga, seperti localhost dan rangkaian tempatan.';

  @override
  String get mcpApprovalRemoteMember =>
      'Pelayan ini hanya boleh mencapai alamat awam sehingga pemilik pelayan meluluskannya.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Pelayan MCP terbina dalam, dan pelayan MCP yang alatannya diterima oleh larian ejen dalam ruang kerja ini.';

  @override
  String get mcpPersonalServers => 'Pelayan MCP anda';

  @override
  String get mcpPersonalServersDescription =>
      'Hanya anda yang melihat pelayan ini, dan hanya larian ejen yang anda mulakan dalam ruang kerja ini mendapat alatannya.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Pelayan MCP anda tidak tersedia pada pelayan yang disambungkan.';

  @override
  String get mcpPersonalServersEmpty => 'Belum ada pelayan MCP milik anda';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Tambah pelayan untuk memberi larian yang anda mulakan dalam ruang kerja ini alatannya.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Hanya larian yang anda mulakan dalam ruang kerja ini menggunakannya. Sebagai pemilik pelayan, menyimpannya akan meluluskannya.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Hanya larian yang anda mulakan dalam ruang kerja ini menggunakannya. Ia hanya boleh mencapai alamat awam.';

  @override
  String get mcpServerSignInNeeded =>
      'Log masuk untuk menggunakan alatan pelayan ini.';

  @override
  String get mcpServerSignIn => 'Log masuk';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Log masuk ke $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cubaan lagi.',
    );
    return 'Itu bukan kod yang dipaparkan pelayar anda. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Ia mengambil masa terlalu lama, ditolak, atau terlalu banyak kod salah. Mulakan semula untuk mendapatkan halaman log masuk baharu.';

  @override
  String get mcpServerSignInStartAgain => 'Mula semula';

  @override
  String mcpServerSignedIn(String name) {
    return 'Berjaya log masuk ke $name.';
  }

  @override
  String get mcpRemoveServer => 'Buang pelayan';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Buang $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Larian ejen kehilangan alatan pelayan ini, dan nilai rahsia yang disimpan akan dipadam.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Hidupkan atau matikan $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Tambah pelayan MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Sunting $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Huruf, digit, sengkang dan garis bawah. Ejen melihat alatannya di bawah nama ini.';

  @override
  String get mcpServerNameInvalid =>
      'Gunakan sehingga 24 huruf, digit, sengkang atau garis bawah, bermula dengan huruf atau digit.';

  @override
  String get mcpServerNameTaken =>
      'Pelayan lain di sini sudah mempunyai nama ini.';

  @override
  String get mcpServerTransportLabel => 'Pengangkutan';

  @override
  String get mcpServerTransportStdio => 'Arahan';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Arahan';

  @override
  String get mcpServerCommandRequired => 'Masukkan arahan untuk dijalankan.';

  @override
  String get mcpServerArgsLabel => 'Argumen';

  @override
  String get mcpServerArgsHelper => 'Satu argumen setiap baris.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Masukkan URL http atau https tanpa nama pengguna, kata laluan atau #fragment.';

  @override
  String get mcpServerEnvLabel => 'Pembolehubah persekitaran';

  @override
  String get mcpServerHeadersLabel => 'Pengepala';

  @override
  String get mcpServerOauthClientTitle => 'Klien OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'Hanya untuk pelayan yang hanya membenarkan log masuk daripada klien yang didaftarkan terlebih dahulu. Biarkan kosong dan Control Center mendaftar sendiri.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Rahsia telah disimpan. Masukkan rahsia baharu untuk menggantikannya.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Masukkan ID klien tanpa ruang. Rahsia klien memerlukan ID klien.';

  @override
  String get mcpServerRegistrationRefused =>
      'Pelayan ini hanya membenarkan log masuk klien yang didaftarkan terlebih dahulu. Sunting pelayan dan masukkan ID klien OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'Nilai disimpan sebagai rahsia dan tidak akan ditunjukkan semula.';

  @override
  String get mcpServerHeadersExample =>
      'Contohnya, pengepala Authorization dengan token pembawa.';

  @override
  String get mcpServerEnvAdd => 'Tambah pembolehubah';

  @override
  String get mcpServerHeaderAdd => 'Tambah pengepala';

  @override
  String get mcpServerSecretValueHint => 'Nilai';

  @override
  String get mcpServerSecretNewValueHint => 'Nilai baharu';

  @override
  String get mcpServerSecretReplace => 'Gantikan nilai';

  @override
  String get mcpServerSecretUndo => 'Buat asal';

  @override
  String get mcpServerSecretRemovedOnSave => 'Dibuang semasa simpan';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name bukan nama pembolehubah yang sah. Gunakan huruf, digit dan garis bawah, tidak bermula dengan digit.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name tidak boleh ditetapkan. Gunakan nama pengepala yang sah yang tidak diurus oleh sambungan itu sendiri.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Menukar pengangkutan akan mengalih keluar nilai yang disimpan.';

  @override
  String get mcpServerEnabledDescription =>
      'Apabila dimatikan, pelayan tidak dimulakan dan ejen tidak melihat alatannya.';

  @override
  String get mcpServerEditorStdioMember =>
      'Ia berjalan pada hos pelayan, jadi ia tidak akan dimulakan sehingga pemilik pelayan meluluskannya. Menukar cara ia dimulakan akan meminta kelulusan semula.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Ia hanya boleh mencapai alamat awam sehingga pemilik pelayan meluluskannya. Menukar cara ia bersambung akan meminta kelulusan semula.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Ia berjalan pada hos pelayan sebagai pengguna pelayan. Menyimpan akan meluluskannya.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Menyimpan akan meluluskannya untuk mencapai rangkaian persendirian hos juga.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center tidak dapat menyimpan pelayan ini. Semak tetapannya dan cuba semula.';

  @override
  String get mcpServerNotFound =>
      'Pelayan ini tidak wujud lagi. Mungkin seseorang telah membuangnya.';

  @override
  String get scriptToolCalls => 'Panggilan alat';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count panggilan',
      one: '1 panggilan',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count sedang berjalan';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count berjaya';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count gagal';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count ditolak';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count dibatalkan';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count dalam barisan';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count dilangkau';
  }

  @override
  String get scriptStepQueued => 'Dalam barisan';

  @override
  String get scriptStepSkipped => 'Dilangkau';

  @override
  String get scriptGroupLoop => 'Gelung';

  @override
  String get scriptGroupEach => 'Untuk setiap';

  @override
  String get scriptGroupParallel => 'Selari';

  @override
  String get scriptGroupFunction => 'Fungsi';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tunjuk $count panggilan lagi',
      one: 'Tunjuk 1 panggilan lagi',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced =>
      'Panggilan yang tidak diletakkan dalam skrip';

  @override
  String get scriptToolComputed => 'Alat';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'Skrip';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Berjalan';

  @override
  String get scriptStateCompleted => 'Selesai';

  @override
  String get scriptStateFailed => 'Gagal';

  @override
  String get scriptStateTimedOut => 'Masa tamat';

  @override
  String get scriptStateCancelled => 'Dibatalkan';

  @override
  String get scriptStateMemoryExceeded => 'Memori habis';

  @override
  String get scriptStateOutputExceeded => 'Output terlalu banyak';

  @override
  String get scriptStateSandboxError => 'Ralat kotak pasir';

  @override
  String get scriptStateRefused => 'Ditolak';

  @override
  String get transcriptToolDenied => 'Ditolak';

  @override
  String get transcriptStatusRunningScript => 'Menjalankan skrip…';

  @override
  String get scriptOriginLine =>
      'Daripada skrip yang sedang dijalankan oleh ejen';

  @override
  String get scriptOriginShow => 'Tunjuk skrip';

  @override
  String get codeModeTitle => 'Mod kod';

  @override
  String get codeModeSubtitle =>
      'Ejen boleh menulis skrip pendek yang memanggil alatnya, bukannya memanggilnya satu demi satu.';

  @override
  String get codeModeUnavailable => 'Tidak tersedia';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Pelayan ini tidak boleh menjalankan skrip, jadi ejen di sini memanggil alatnya satu demi satu. Pelayan berkata: $reason';
  }

  @override
  String get codeModeNoReason => 'tiada sebab diberikan.';

  @override
  String get codeModeViewExecutions => 'Lihat pelaksanaan kod';

  @override
  String get codeModeLimitsLabel => 'Had';

  @override
  String get codeModeLimitsSubtitle =>
      'Berapa lama dan sejauh mana satu skrip boleh pergi. Lalai sesuai untuk kebanyakan ruang kerja.';

  @override
  String get codeModeLimitsDisclosure => 'Laras had';

  @override
  String get codeModeLimitsAtDefaults => 'Lalai';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count diubah',
      one: '1 diubah',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Guna lalai';

  @override
  String get codeModeLimitWallClock => 'Masa setiap skrip';

  @override
  String get codeModeLimitWallClockHelp =>
      'Masa yang dihabiskan menunggu seseorang tidak dikira.';

  @override
  String get codeModeLimitCpu => 'Masa pemproses';

  @override
  String get codeModeLimitCpuHelp =>
      'Masa yang dihabiskan oleh skrip itu sendiri untuk mengira.';

  @override
  String get codeModeLimitHeap => 'Memori';

  @override
  String get codeModeLimitHeapHelp =>
      'Memori yang boleh digunakan oleh skrip semasa ia berjalan.';

  @override
  String get codeModeLimitNestedCalls => 'Panggilan alat setiap skrip';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Panggilan melebihi had ini ditolak dan skrip diberitahu sebabnya.';

  @override
  String get codeModeLimitInFlight => 'Panggilan serentak';

  @override
  String get codeModeLimitInFlightHelp =>
      'Panggilan yang boleh dijalankan serentak oleh skrip.';

  @override
  String get codeModeLimitOutputTokens => 'Output yang dibaca ejen';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Output yang lebih panjang akan dipendekkan; ejen boleh membaca bahagian selebihnya atas permintaan.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Lalai $defaultValue. Dari $min hingga $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Masukkan nombor bulat dari $min hingga $max.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'panggilan';

  @override
  String get codeModeSuffixTokens => 'token';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Pelayan ini menjalankan paling banyak $count skrip pada satu-satu masa, merentasi setiap ruang kerja.',
      one:
          'Pelayan ini menjalankan paling banyak 1 skrip pada satu-satu masa, merentasi setiap ruang kerja.',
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
      'Pelayan tidak mengenali salah satu had ini.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Salah satu had ini berada di luar apa yang dibenarkan pelayan.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Pelayan tidak mengenali tetapan itu.';

  @override
  String get runsPageTitle => 'Larian';

  @override
  String get runsPageSubtitle =>
      'Setiap larian ejen dalam ruang kerja ini, yang terbaru dahulu: apa yang dijalankannya, bagaimana ia tamat dan lognya.';

  @override
  String get runsFilterSpace => 'Ruang';

  @override
  String get runsFilterConversation => 'Perbualan';

  @override
  String get runsFilterRole => 'Peranan';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Perbualan anak bagi $title';
  }

  @override
  String get runsFilterModel => 'Model';

  @override
  String get runsFilterStatus => 'Status';

  @override
  String get runsFilterEndReason => 'Cara ia tamat';

  @override
  String get runsFilterAll => 'Semua';

  @override
  String get runsFilterClear => 'Kosongkan penapis';

  @override
  String get runsEmpty => 'Tiada larian yang sepadan';

  @override
  String get runsEmptyDescription =>
      'Larian muncul di sini sebaik sahaja ejen mula bekerja.';

  @override
  String get runsLoadOlder => 'Muat larian lama';

  @override
  String get runsAllLoaded => 'Tiada larian lama';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Larian lama tidak dapat dimuatkan: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Larian dalam $conversation, $status, dimulakan $started';
  }

  @override
  String get runsDurationRunning => 'Sedang berjalan';

  @override
  String get runEndCompleted => 'Selesai';

  @override
  String get runEndError => 'Gagal';

  @override
  String get runEndStoppedByUser => 'Dihentikan oleh seseorang';

  @override
  String get runEndBudget => 'Bajet dicapai';

  @override
  String get runEndSilence => 'Senyap';

  @override
  String get runEndUsageLimit => 'Had penggunaan';

  @override
  String get runEndServerStopped => 'Pelayan dihentikan';

  @override
  String get runEndArchived => 'Dihentikan: perbualannya diarkibkan';

  @override
  String get runDetailBack => 'Semua larian';

  @override
  String get runDetailNotFound => 'Larian ini tidak tersedia';

  @override
  String get runDetailStarted => 'Dimulakan';

  @override
  String get runDetailEnded => 'Tamat';

  @override
  String get runDetailDuration => 'Tempoh';

  @override
  String get runDetailModel => 'Model';

  @override
  String get runDetailEndReason => 'Cara ia tamat';

  @override
  String get runDetailConversation => 'Perbualan';

  @override
  String get runDetailOpenConversation => 'Buka perbualan';

  @override
  String get runDetailError => 'Ralat';

  @override
  String get runDetailSummary => 'Ringkasan';

  @override
  String get runDetailParent => 'Dimulakan oleh';

  @override
  String get runDetailChildren => 'Larian yang dimulakannya';

  @override
  String get runDetailTranscript => 'Transkrip';

  @override
  String get runDetailRawLog => 'Log mentah';

  @override
  String get runDetailLogPath => 'Fail log';

  @override
  String get runDetailCopyLogPath => 'Salin laluan log';

  @override
  String get runDetailNoLog => 'Larian ini tidak menulis log';

  @override
  String get runDetailLogTrimmed => 'Baris lama telah dipangkas oleh pelayan';

  @override
  String get runDetailLogFailed => 'Log tidak dapat dibaca';

  @override
  String get runDetailRecord => 'Larian';

  @override
  String get agentsPanelViewLogs => 'Lihat log';

  @override
  String get observabilityRunsButton => 'Larian';

  @override
  String get paletteRuns => 'Larian ejen';

  @override
  String get codeExecutionsTitle => 'Pelaksanaan kod';

  @override
  String get codeExecutionsSubtitle =>
      'Skrip yang dijalankan oleh ejen dalam ruang kerja ini, dengan setiap panggilan alat yang mereka buat.';

  @override
  String get codeExecutionsEmpty => 'Belum ada skrip dijalankan di sini.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Tiada skrip sepadan dengan penapis ini.';

  @override
  String get codeExecutionsStatusFilter => 'Hasil';

  @override
  String get codeExecutionsAllOutcomes => 'Semua hasil';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hasil',
      one: '1 hasil',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Skrip daripada satu larian';

  @override
  String get codeExecutionsScopeConversation => 'Skrip daripada satu perbualan';

  @override
  String get codeExecutionsShowAll => 'Tunjuk semua';

  @override
  String get codeExecutionUntitled => 'Skrip tanpa tajuk';

  @override
  String get codeExecutionRecord => 'Rekod';

  @override
  String get codeExecutionBackToList => 'Kembali ke pelaksanaan kod';

  @override
  String get codeExecutionNotFound =>
      'Pelaksanaan kod ini tiada dalam ruang kerja ini. Ia mungkin telah dibuang bersama larian dengannya.';

  @override
  String get codeExecutionRefusedSpace =>
      'Skrip ini dijalankan dalam ruang yang anda tidak boleh buka, jadi rekodnya kekal tersembunyi.';

  @override
  String get codeExecutionOpenRecord => 'Buka rekod';

  @override
  String get codeExecutionFactStarted => 'Dimulakan';

  @override
  String get codeExecutionFactDuration => 'Mengambil masa';

  @override
  String get codeExecutionFactCalls => 'Panggilan alat';

  @override
  String get codeExecutionFactSurface => 'Dijalankan melalui';

  @override
  String get codeExecutionSurfaceHarness => 'Ejen terbina';

  @override
  String get codeExecutionSurfaceMcp => 'Ejen luaran';

  @override
  String get codeExecutionFactCpu => 'Masa pemproses';

  @override
  String get codeExecutionFactMemory => 'Memori puncak';

  @override
  String get codeExecutionOpenConversation => 'Buka perbualan';

  @override
  String get codeExecutionRunScripts => 'Skrip dalam larian ini';

  @override
  String get codeExecutionScript => 'Skrip';

  @override
  String get codeExecutionConsole => 'Konsol';

  @override
  String get codeExecutionOutputTruncated =>
      'Output telah dipotong supaya muat dengan apa yang disimpan.';

  @override
  String get codeExecutionNoPayload =>
      'Skrip dan outputnya tidak lagi disimpan.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count panggilan alat',
      one: '1 panggilan alat',
      zero: 'Panggilan alat',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Skrip tidak memanggil sebarang alat.';

  @override
  String get codeExecutionCallCompleted => 'Selesai';

  @override
  String get codeExecutionCallFailed => 'Gagal';

  @override
  String get codeExecutionCallDenied => 'Ditolak';

  @override
  String get codeExecutionCallCancelled => 'Dibatalkan';

  @override
  String get codeExecutionCallTimedOut => 'Masa tamat';

  @override
  String get codeExecutionCallUnknownTool => 'Alat tidak diketahui';

  @override
  String get codeExecutionCallInvalidArgs => 'Argumen tidak sah';

  @override
  String get codeExecutionGateAllowed => 'Dibenarkan';

  @override
  String get codeExecutionGateApproved => 'Diluluskan oleh seseorang';

  @override
  String get codeExecutionGateDenied => 'Ditolak';

  @override
  String get codeExecutionGateNotReached => 'Tidak disemak';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Menunggu $duration untuk seseorang';
  }

  @override
  String get codeExecutionCallArguments => 'Argumen';

  @override
  String get codeExecutionCallResult => 'Hasil';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Memulangkan $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bait',
      one: '1 bait',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Skrip membuang ralat dan tiada yang menangkapnya.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Skrip membuang $name dan tiada yang menangkapnya.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Skrip menunggu sesuatu yang tidak akan pernah selesai.';

  @override
  String get codeExecutionEndedCpu =>
      'Skrip telah menghabiskan masa pemprosesnya.';

  @override
  String get codeExecutionEndedHeap => 'Skrip mencapai had memorinya.';

  @override
  String get codeExecutionEndedOutput =>
      'Skrip menghasilkan output lebih banyak daripada yang dibenarkan untuk skrip.';

  @override
  String get codeExecutionEndedDeadline => 'Masa skrip sudah habis.';

  @override
  String get codeExecutionEndedCancelled => 'Skrip dibatalkan sebelum selesai.';

  @override
  String get codeExecutionEndedShutdown =>
      'Pelayan dimatikan semasa skrip berjalan.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Pelayan berhenti semasa skrip berjalan. Rakaman ditutup apabila pelayan dimulakan semula.';

  @override
  String get codeExecutionEndedInternal =>
      'Program yang menjalankan skrip gagal dengan sendirinya.';

  @override
  String get codeExecutionEndedStart =>
      'Program yang menjalankan skrip tidak dapat dimulakan.';

  @override
  String get codeExecutionEndedLockdown =>
      'Program yang menjalankan skrip tidak dapat mengunci dirinya, jadi skrip tidak dijalankan.';

  @override
  String get codeExecutionEndedExited =>
      'Program yang menjalankan skrip berhenti sebelum skrip selesai.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Program yang menjalankan skrip melanggar peraturan operasinya dan dihentikan.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Program yang menjalankan skrip tidak bertindak balas dan dihentikan.';

  @override
  String get codeExecutionEndedHostError =>
      'Pelayan gagal semasa menjalankan skrip.';

  @override
  String get codeExecutionRunningNote =>
      'Masih berjalan. Panggilan alatnya muncul di sini apabila selesai, dan hasilnya apabila tamat.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Skrip satu ruang kerja menggunakan paling banyak $count daripadanya.',
      one: 'Skrip satu ruang kerja menggunakan paling banyak 1 daripadanya.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Matlamat';

  @override
  String get wakeOriginGoalCheck => 'Semakan matlamat';

  @override
  String get wakeOriginGoalReview => 'Kajian matlamat';

  @override
  String get wakeOriginSchedule => 'Jadual';

  @override
  String get wakeOriginWatch => 'Pantauan';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Balasan daripada perbualan induk',
      'other': 'Balasan daripada $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Balasan';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Mesej daripada perbualan induk',
      'other': 'Mesej daripada $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Mesej';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Kerja selesai daripada perbualan induk',
      'other': 'Kerja selesai daripada $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Kerja selesai';

  @override
  String get wakeOriginLimitReset => 'Had ditetapkan semula';

  @override
  String get wakeOriginRecovery => 'Pemulihan';

  @override
  String get wakeOriginAssignment => 'Tugasan';

  @override
  String get wakeOriginPipelineStep => 'Langkah pipeline';

  @override
  String get wakeOriginImprovementReview => 'Kajian penambahbaikan';

  @override
  String get wakeKindStopped => 'Ditahan kerana seseorang menghentikan larian.';

  @override
  String get wakeKindAttempts => 'Penghantaran gagal tiga kali.';

  @override
  String get wakeKindAgentDeleted => 'Perbualan itu tidak wujud lagi.';

  @override
  String get wakeKindAgentNotDispatchable =>
      'Perbualan anak itu telah ditutup.';

  @override
  String get wakeKindConversationArchived => 'Perbualan ini telah diarkibkan.';

  @override
  String get wakeKindPersonRemoved =>
      'Orang yang diwakilinya telah keluar daripada ruang kerja.';

  @override
  String get wakeKindBudgetBlocked => 'Bajet menyekat larian.';

  @override
  String get wakeKindTakeOver => 'Seseorang telah mengambil alih worktree.';

  @override
  String get wakeKindRateCapConversation =>
      'Perbualan ini telah memulakan 30 larian daripada panggilan bangun dalam sejam yang lalu.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Ruang kerja ini telah memulakan 300 larian daripada panggilan bangun dalam sejam yang lalu.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Larian langsung ejen di sini tidak menerima input.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Larian langsung ejen di sini berjalan dengan cara yang berbeza, jadi ini memulakan larian sendiri selepas itu.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Larian langsung ejen di sini bertindak untuk orang lain, jadi ini memulakan larian sendiri selepas itu.';

  @override
  String get wakeKindDispatchRefused => 'Larian tidak dapat dimulakan.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Tiada kotak pasir tersedia untuk larian baca sahaja.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Backend ejen ini tidak dapat mengekalkan larian sebagai baca sahaja.';

  @override
  String get wakeKindServerStopped =>
      'Pemulaan semula pelayan menghentikan larian.';

  @override
  String get wakeKindServerRestarted =>
      'Pelayan dimulakan semula semasa larian seseorang.';

  @override
  String get wakeKindGuardFailed => 'Satu semakan sebelum penghantaran gagal.';

  @override
  String get wakeKindLimit =>
      'Menunggu had penggunaan penyedia ditetapkan semula.';

  @override
  String get wakeKindLimitRunLive => 'Menunggu larian di had penggunaan tamat.';

  @override
  String get wakeKindWakeMissed => 'Terlepas semasa pelayan tidak aktif.';

  @override
  String get wakeKindPipelineRunEnded => 'Larian pipelinenya telah tamat.';

  @override
  String get wakeKindGoalEnded => 'Matlamatnya telah tamat.';

  @override
  String get wakeKindGoalBudgetExhausted =>
      'Matlamatnya telah menggunakan bajetnya.';

  @override
  String get wakeKindGoalReviewStale =>
      'Matlamat telah berubah sejak kajian ini diminta.';

  @override
  String get wakeKindGoalPaused => 'Matlamatnya dijeda.';

  @override
  String get wakeKindGoalHeld => 'Matlamatnya sedang ditahan.';

  @override
  String get wakeKindGoalStopped => 'Matlamatnya telah dihentikan.';

  @override
  String get wakeKindAskSettled => 'Soalan yang dijawabnya telah diselesaikan.';

  @override
  String get wakeKindRuleEnded => 'Jadualnya telah tamat.';

  @override
  String get wakeKindUnknown => 'Atas sebab yang versi ini tidak namakan:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count panggilan bangun menunggu',
      one: '1 panggilan bangun menunggu',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Tiba pada $time';
  }

  @override
  String get wakeStripDueNow => 'Tiba sekarang';

  @override
  String get wakeStripHeld => 'Ditahan';

  @override
  String wakeStripExpires(String time) {
    return 'Tamat pada $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Percubaan $attempt';
  }

  @override
  String get wakeStripCancel => 'Batalkan panggilan bangun';

  @override
  String get wakeStripDeliverNow => 'Hantar sekarang';

  @override
  String get wakeStripResume => 'Sambung';

  @override
  String get wakeStripDismiss => 'Tolak';

  @override
  String get wakeStripResumeAll => 'Sambung semua';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Hanya orang yang larian ini milik boleh menyambungnya.';

  @override
  String get wakeReceiptStarted => 'Larian dimulakan.';

  @override
  String get wakeReceiptPushed => 'Diserahkan kepada larian langsung.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Masih menunggu. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Tidak dihantar. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Sudah dihantar.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menyambung $count panggilan bangun.',
      one: 'Menyambung 1 panggilan bangun.',
      zero: 'Tiada yang disambung.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Panggilan bangun ini bertindak untuk orang lain. Hanya mereka boleh menghantar atau menyambungnya.';

  @override
  String get wakeRefusalSettled => 'Panggilan bangun ini telah selesai.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesej ditahan',
      one: '1 mesej ditahan',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Hantar mesej yang ditahan';

  @override
  String get heldSteeringDelete => 'Padam mesej yang ditahan';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menghantar $count mesej yang ditahan.',
      one: 'Menghantar 1 mesej yang ditahan.',
      zero: 'Tiada yang ditahan.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Membangunkan penyemak untuk $countString item menunggu',
      'unnamed':
          'Membangunkan ejen perbualan ini untuk $countString item menunggu',
      'other': 'Membangunkan $agent untuk $countString item menunggu',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Membangunkan penyemak',
      'unnamed': 'Membangunkan ejen perbualan ini',
      'other': 'Membangunkan $agent',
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
      'checker': 'Panggilan bangun untuk penyemak tidak dihantar.',
      'unnamed': 'Panggilan bangun untuk ejen perbualan ini tidak dihantar.',
      'other': 'Panggilan bangun untuk $agent tidak dihantar.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Panggilan bangun untuk penyemak terlepas semasa pelayan tidak aktif.',
      'unnamed':
          'Panggilan bangun untuk ejen perbualan ini terlepas semasa pelayan tidak aktif.',
      'other':
          'Panggilan bangun untuk $agent terlepas semasa pelayan tidak aktif.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Jadual ditetapkan untuk ejen perbualan ini.',
      'other': 'Jadual ditetapkan untuk $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Jadual untuk ejen perbualan ini telah tamat.',
      'other': 'Jadual untuk $agent telah tamat.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Buka jadual';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Ejen perbualan ini meninggalkan nota ini untuk dirinya sendiri, dengan kata-katanya sendiri:',
      'other':
          '$agent meninggalkan nota ini untuk dirinya sendiri, dengan kata-katanya sendiri:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson =>
      'Peringatan yang ditetapkan oleh seseorang:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Dijeda di had penggunaan $provider. Had itu ditetapkan semula pada $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Dijeda di had penggunaan $provider. Disambung pada $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Disambung selepas had penggunaan $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Tidak lagi menunggu di had penggunaan $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Sambung';

  @override
  String get workFeedLimitParkCancel => 'Batal';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Keadaan yang diserahkan kepada ejen perbualan ini selepas pemadatan',
      'other': 'Keadaan yang diserahkan kepada $agent selepas pemadatan',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Tunjuk butiran';

  @override
  String get workFeedHideDetails => 'Sembunyikan butiran';

  @override
  String get workFeedCommandRefused => 'Arahan itu ditolak.';

  @override
  String get wakeRuleEndFired => 'Ia berjalan sekali.';

  @override
  String get wakeRuleEndExpired => 'Ia telah sampai tarikh tamatnya.';

  @override
  String get wakeRuleEndRunCap =>
      'Ia telah menggunakan larian yang dibenarkan.';

  @override
  String get wakeRuleEndCostCap => 'Ia telah mencapai had kosnya.';

  @override
  String get wakeRuleEndGoalEnded => 'Matlamatnya telah tamat.';

  @override
  String get wakeRuleEndCancelled => 'Ia telah dibatalkan.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Orang yang diwakilinya telah keluar daripada ruang kerja.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Tetapan yang disimpan tidak dapat dibaca.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Sela itu terlalu pendek. Pilih yang lebih panjang.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Masa itu terlalu awal. Pilih masa yang lebih lewat.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Rantaian panggilan bangun ini telah menggunakan larian atau masanya.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Anda tidak dapat membaca perkara yang akan dipantau ini.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Berikan tarikh tamat, contohnya --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Perbualan ini sudah mempunyai seberapa banyak jadual yang dibenarkan.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Masa itu tidak dapat dibaca.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Nota itu terlalu panjang.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Tarikh tamat itu terlalu jauh.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Had larian, hari atau bajet berada di luar julat.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Hanya gelung boleh memilih masa seterusnya sendiri.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Itu tidak boleh dipantau.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Jadual itu telah tamat.';

  @override
  String get wakeRuleRefusalNotYours => 'Jadual itu milik orang lain.';

  @override
  String get workRefusalUnknown => 'Pelayan menolak ini:';

  @override
  String get goalRefusalAlreadyActive =>
      'Perbualan ini sudah mempunyai matlamat yang aktif.';

  @override
  String get goalRefusalNotInReview =>
      'Matlamat ini tidak sedang menunggu kajian.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'Bukti matlamat ini tidak lengkap.';

  @override
  String get goalRefusalClaimPending =>
      'Dakwaan bahawa ia telah selesai masih disemak.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Tiada segmen sedang berjalan untuk matlamat ini.';

  @override
  String get goalRefusalNotYours =>
      'Hanya orang yang memulakan matlamat ini boleh melakukannya.';

  @override
  String get goalRefusalNotPaused => 'Jedakan matlamat dahulu.';

  @override
  String get goalRefusalContractInvalid =>
      'Kontrak matlamat tidak dapat dibaca.';

  @override
  String get goalRefusalCommandInvalid =>
      'Arahan /goal ini tidak dapat dibaca.';

  @override
  String goalCardWorking(int segment) {
    return 'Berfungsi · segmen $segment';
  }

  @override
  String get goalCardWaiting => 'Menunggu panggilan bangun seterusnya';

  @override
  String get goalCardVerifying => 'Menyemak sama ada ia telah selesai';

  @override
  String goalCardLimitUntil(String time) {
    return 'Dijeda di had penggunaan · disambung $time';
  }

  @override
  String get goalCardLimit => 'Dijeda di had penggunaan';

  @override
  String get goalCardPerson => 'Memerlukan seseorang';

  @override
  String get goalCardByPerson => 'Dijeda oleh seseorang';

  @override
  String get goalCardNeedsReview =>
      'Menunggu kajian: ia mendakwa telah selesai dan tiada apa yang mengesahkannya';

  @override
  String goalCardSegments(int run, int max) {
    return 'Segmen $run daripada $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Segmen $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent daripada $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return 'Tinggal $time';
  }

  @override
  String get goalCardOverdue => 'Melepasi tarikh akhirnya';

  @override
  String get goalCardDoneMeans => 'Maksud siap';

  @override
  String get goalCardChecks => 'Semakan';

  @override
  String get goalCardCheckPassed => 'Lulus';

  @override
  String goalCardCheckFailed(int code) {
    return 'Gagal · kod keluar $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Masa tamat';

  @override
  String get goalCardCheckNotRerun =>
      'Tidak dijalankan semula: tiada yang berubah';

  @override
  String get goalCardCheckBroken => 'Tidak dapat dijalankan';

  @override
  String get goalCardCheckNotRun => 'Belum dijalankan';

  @override
  String get goalCardCriterionMet => 'Dipenuhi';

  @override
  String get goalCardCriterionUnmet => 'Tidak dipenuhi';

  @override
  String get goalCardCriterionCannotTell => 'Tidak pasti';

  @override
  String get goalCardVerdictPass => 'Semakan terakhir: selesai';

  @override
  String get goalCardVerdictFail => 'Semakan terakhir: belum selesai';

  @override
  String get goalCardVerdictCannotVerify => 'Semakan terakhir: tidak pasti';

  @override
  String get goalCardConcerns => 'Kebimbangan';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Disahkan oleh $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Disahkan oleh dirinya sendiri (tiada penyemak berasingan)';

  @override
  String get goalCardClosedByPerson =>
      'Ditutup oleh seseorang tanpa semakan yang lulus';

  @override
  String get goalCardNoMachineCheck => 'Tiada semakan mesin';

  @override
  String get goalCardAddCheck => 'Tambah semakan';

  @override
  String get goalCardOpen => 'Buka matlamat';

  @override
  String get goalCardApprove => 'Luluskan penyiapan';

  @override
  String get goalCardApproveTitle => 'Tutup matlamat ini sebagai selesai?';

  @override
  String get goalCardApproveBody =>
      'Tiada semakan yang mengesahkannya. Anda menutupnya berdasarkan kata anda sendiri, dan matlamat itu merekodkan bahawa seseorang menutupnya tanpa pengesahan.';

  @override
  String get goalCardApproveConfirm => 'Tutup sebagai selesai';

  @override
  String get goalCardResumeNotYours =>
      'Hanya orang yang memulakannya boleh menyambungnya atau menaikkan bajetnya.';

  @override
  String get goalHoldDetailStalled =>
      'Tiada kemajuan dalam segmen terakhirnya.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Menunggu, selepas segmen tanpa kemajuan.';

  @override
  String get goalHoldDetailVerificationFailed => 'Semakan terakhir gagal.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Penyemak tidak pasti sama ada ia telah selesai.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Tiada kotak pasir tersedia untuk menjalankan semakannya.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Ejen penyemaknya tidak tersedia. Pilih penyemak lain, kemudian sambung.';

  @override
  String get goalHoldDetailCheckBroken => 'Semakan ini tidak dapat dijalankan:';

  @override
  String get goalHoldDetailWakeSkipped => 'Panggilan bangunnya tidak dihantar.';

  @override
  String get goalHoldDetailClaimPending =>
      'Dakwaannya bahawa ia telah selesai sedang menunggu semakan.';

  @override
  String get goalHoldDetailUnanswered =>
      'Soalan atau permintaan kelulusan kepada seseorang tidak dijawab.';

  @override
  String get goalHoldDetailLimitParks =>
      'Ia terlalu kerap mencapai had penggunaan. Semak, kemudian sambung.';

  @override
  String get goalHoldDetailInput => 'Menunggu jawapan dalam perbualan.';

  @override
  String get slashHintGoal =>
      'Usaha ke arah matlamat sehingga ia selesai. Bendera: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Ulang tugasan, setiap sela atau mengikut rentak ejen';

  @override
  String get slashHintSchedule =>
      'Jalankan tugasan kemudian: dalam 2h, pada 09:00 atau mengikut cron';

  @override
  String get slashHintRefine =>
      'Semak kerja perbualan ini dan cadangkan penambahbaikan';

  @override
  String get notifGoalCompleted => 'Matlamat selesai';

  @override
  String get notifGoalFailed => 'Matlamat gagal';

  @override
  String get notifGoalCancelled => 'Matlamat dibatalkan';

  @override
  String get notifGoalBudgetExhausted => 'Matlamat telah menggunakan bajetnya';

  @override
  String get notifGoalNeedsReview => 'Satu matlamat menunggu kajian anda';

  @override
  String get notifGoalNeedsPerson => 'Satu matlamat memerlukan anda';

  @override
  String get notifGoalOnHold => 'Satu matlamat sedang ditahan';

  @override
  String get notifWakeRuleEnded => 'Satu jadual telah tamat';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perkara menunggu anda',
      one: '1 perkara menunggu anda',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count penambahbaikan dicadangkan',
      one: 'Satu penambahbaikan dicadangkan',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Satu larian pipeline ditahan pada bajetnya';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Dibelanjakan $spent daripada $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Matlamat menunggu kajian';

  @override
  String get inboxGoalNeedsPerson => 'Matlamat memerlukan anda';

  @override
  String get inboxImprovementProposed => 'Penambahbaikan dicadangkan';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Seseorang telah membuat keputusan mengenai cadangan ini.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Perubahan ini belum lulus penilaian terhadap kemahiran semasa, atau kemahiran berubah selepas ia diukur. Jalankan penilaian semula.';

  @override
  String get improvementRefusalChangedSince =>
      'Sasaran telah berubah sejak cadangan ini dibuat. Tolak cadangan ini dan biarkan ejen mencadangkan semula.';

  @override
  String get improvementRefusalTargetMissing =>
      'Apa yang diubah oleh cadangan ini sudah tidak wujud.';

  @override
  String get improvementRefusalCampaignState =>
      'Penilaian tidak dapat dimulakan atau selesai dalam keadaannya sekarang.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Perbualan ini baru sahaja dikaji. Cuba lagi kemudian.';

  @override
  String get improvementRefusalAdminRequired =>
      'Hanya pentadbir ruang kerja boleh membuat keputusan mengenai cadangan ini.';

  @override
  String get improvementKindMemoryFact => 'Fakta memori';

  @override
  String get improvementKindPolicy => 'Polisi';

  @override
  String get improvementKindSkillEdit => 'Perubahan kemahiran';

  @override
  String get improvementKindSkillNew => 'Kemahiran baharu';

  @override
  String get improvementScopeRepository => 'Repositori ini';

  @override
  String get improvementScopeWorkspace => 'Seluruh ruang kerja';

  @override
  String get improvementStatusProposed => 'Dicadangkan';

  @override
  String get improvementStatusAccepted => 'Diterima';

  @override
  String get improvementStatusRejected => 'Ditolak';

  @override
  String get improvementStatusRolledBack => 'Dikembalikan';

  @override
  String get improvementStatusExpired => 'Luput';

  @override
  String get improvementOperationAdd => 'Menambah';

  @override
  String get improvementOperationReplace => 'Menggantikan';

  @override
  String get improvementOperationRemove => 'Membuang';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Sekali, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Setiap $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Mengikut jadual $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Apabila ejen memilih, 1 hingga 60 minit selang';

  @override
  String get scheduleTriggerPrChecks => 'Apabila semakan pull request selesai';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Apabila semakan $pr selesai';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Apabila pull request menerima ulasan atau balasan';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Apabila $pr menerima ulasan atau balasan';
  }

  @override
  String get scheduleTriggerPrMerged => 'Apabila pull request digabungkan';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Apabila $pr digabungkan';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Apabila tugasan persekitaran tamat atau sedia';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Apabila tiket $id selesai';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Apabila larian pipeline $id tamat';
  }

  @override
  String get goalNextWaiting =>
      'Ia diteruskan apabila perkara yang ditunggunya tiba.';

  @override
  String get goalNextVerifying =>
      'Apabila semakan dan kajian selesai, ia akan siap atau terus bekerja.';

  @override
  String get goalNextLimit =>
      'Ia disambung apabila had penggunaan ditetapkan semula.';

  @override
  String get goalNextPerson =>
      'Ia diteruskan selepas seseorang menjawab soalan atau permintaan kelulusannya.';

  @override
  String get goalNextByPerson =>
      'Ia kekal dijeda sehingga seseorang menyambungnya.';

  @override
  String get goalNextNeedsReview =>
      'Luluskan sebagai selesai, atau sambung untuk terus bekerja.';

  @override
  String get goalNextWorking =>
      'Ia terus bekerja, satu segmen pada satu masa, sehingga ia selesai atau mencapai had.';

  @override
  String get goalContractAddCheck => 'Tambah semakan';

  @override
  String goalContractChecksFull(int max) {
    return 'Satu matlamat mempunyai paling banyak $max semakan.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count daripada $max semakan';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Nama tugasan persekitaran, seperti test';

  @override
  String get goalContractCheckCommandHint => 'Arahan, seperti make test';

  @override
  String get goalContractCheckWhere => 'Tempat ia dijalankan';

  @override
  String get goalContractCheckInWorktree => 'Dalam worktree';

  @override
  String get goalContractCheckInEnvironment => 'Tugasan persekitaran';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 hingga $max saat';
  }

  @override
  String get goalContractRemoveCheck => 'Buang semakan';

  @override
  String get goalContractDoneMeans => 'Maksud siap';

  @override
  String get goalContractDoneMeansHelp =>
      'Setiap kriteria ialah satu perkara yang boleh disahkan oleh penyemak.';

  @override
  String get goalContractCriterionHint =>
      'Nota keluaran menyenaraikan setiap perubahan yang digabungkan';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Paling banyak $max aksara.';
  }

  @override
  String get goalContractRemoveCriterion => 'Buang kriteria';

  @override
  String get goalContractAddCriterion => 'Tambah kriteria';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Satu matlamat mempunyai paling banyak $max kriteria.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count daripada $max kriteria';
  }

  @override
  String get goalContractChecks => 'Semakan';

  @override
  String get goalContractChecksHelp =>
      'Pelayan menjalankannya apabila ejen berkata ia telah selesai. Matlamat tanpa semakan hanya bergantung pada kajian.';

  @override
  String get goalContractBoundaries => 'Sempadan';

  @override
  String get goalContractBoundariesHint => 'Jangan ubah API awam';

  @override
  String get goalContractStopWhen => 'Berhenti dan tanya apabila';

  @override
  String get goalContractStopWhenHint => 'Migrasi akan memadamkan data';

  @override
  String get goalContractEditTitle => 'Sunting maksud siap';

  @override
  String get goalCheckerLabel => 'Penyemak';

  @override
  String get goalCheckerNone => 'Tiada penyemak berasingan';

  @override
  String get goalCheckerNoneWeaker =>
      'Tanpa penyemak berasingan, ejen menyemak kerjanya sendiri, yang kurang menangkap kesilapan.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Contohnya $agent: penyemak daripada penyedia yang berbeza kurang berkemungkinan berkongsi titik buta yang sama.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Penyemak daripada penyedia yang berbeza daripada ejen matlamat kurang berkemungkinan berkongsi titik butanya.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Dibelanjakan $spent daripada $cap.';
  }

  @override
  String get raiseCapNewCap => 'Had baharu dalam dolar';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Masukkan jumlah yang melebihi $cap.';
  }

  @override
  String get raiseCapConfirm => 'Naikkan had';

  @override
  String goalPursuedBy(String agent) {
    return 'Diusahakan oleh $agent';
  }

  @override
  String get goalOpenConversation => 'Buka perbualan';

  @override
  String goalStarted(String time) {
    return 'Dimulakan $time';
  }

  @override
  String get goalStopTitle => 'Hentikan matlamat ini?';

  @override
  String get goalStopBody =>
      'Ejen berhenti bekerja padanya selama-lamanya. Kerjanya setakat ini kekal dalam perbualan.';

  @override
  String get goalRaiseBudgetTitle => 'Naikkan bajet dan sambung';

  @override
  String get goalRaiseBudgetAction => 'Naikkan bajet';

  @override
  String get goalSectionNow => 'Kini';

  @override
  String get goalFactSegments => 'Segmen';

  @override
  String get goalFactMoney => 'Dibelanjakan';

  @override
  String get goalFactDeadline => 'Tarikh akhir';

  @override
  String get goalFactNoProgress => 'Tiada kemajuan';

  @override
  String get goalNoDeadline => 'Tiada';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, tinggal $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segmen terakhir tidak membawa kemajuan',
      one: 'Segmen terakhir tidak membawa kemajuan',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Objektif';

  @override
  String get goalSectionContract => 'Maksud siap';

  @override
  String get goalContractPauseFirst =>
      'Jedakan matlamat untuk menukar maksud siap atau siapa yang menyemaknya.';

  @override
  String get goalContractEdit => 'Sunting';

  @override
  String get goalCheckerChange => 'Tukar penyemak';

  @override
  String get goalContractNone =>
      'Belum ditulis apa-apa. Ejen memutuskan bila ia selesai.';

  @override
  String get goalCheckerSelf =>
      'Tiada penyemak berasingan: ejen mengesahkan kerjanya sendiri.';

  @override
  String goalCheckerIs(String agent) {
    return 'Disemak oleh $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'Dalam worktree, sehingga $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Tugasan persekitaran, sehingga $seconds s';
  }

  @override
  String get goalSectionVerification => 'Pengesahan';

  @override
  String get goalNotVerifiedYet =>
      'Belum disahkan. Ejen belum berkata ia telah selesai.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Pusingan $round daripada $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Apa yang didakwa ejen';

  @override
  String get goalCheckOutputTail => 'Output (baris terakhir)';

  @override
  String goalCheckExitCode(int code) {
    return 'Lulus · kod keluar $code';
  }

  @override
  String get goalVerificationReview => 'Kajian';

  @override
  String get goalVerificationNoVerdict => 'Belum ada kajian.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Jadual dan panggilan bangun';

  @override
  String get goalNoSchedules =>
      'Tiada jadual atau panggilan bangun yang menunggu.';

  @override
  String get goalPendingWakes => 'Panggilan bangun yang menunggu';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Matlamat ini tidak wujud, atau ia berada dalam ruang yang tidak dapat anda buka.';

  @override
  String get scheduleStatusActive => 'Aktif';

  @override
  String get scheduleStatusPaused => 'Dijeda';

  @override
  String get scheduleStatusEnded => 'Tamat';

  @override
  String get scheduleWhenBusySkip => 'Melangkau satu cetusan semasa ejen sibuk';

  @override
  String get scheduleWhenBusyQueue => 'Menunggu sehingga ejen bebas';

  @override
  String get scheduleDeliverRun => 'Memulakan larian';

  @override
  String get scheduleDeliverNotify => 'Hanya memberi notifikasi';

  @override
  String get scheduleNew => 'Jadual baharu';

  @override
  String get schedulesEmpty => 'Tiada jadual atau pantauan';

  @override
  String get schedulesEmptyHint =>
      'Ejen menetapkannya dengan /loop dan /schedule, atau anda boleh mencipta satu.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Pemilik: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs larian',
      one: '1 larian',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips langkau',
      one: '1 langkau',
      zero: 'tiada langkau',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Tamat pada $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Ditahan sejak $time: perbualan telah dihentikan. Mesej di sana, atau menyambung semula panggilan bangun yang ditahan, membolehkannya berjalan.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Seterusnya: $times';
  }

  @override
  String get schedulesTitle => 'Jadual';

  @override
  String get schedulesSubtitle =>
      'Jadual, gelung dan pantauan yang mengejutkan ejen.';

  @override
  String get scheduleWhenLabel => 'Bila ia dicetuskan';

  @override
  String get scheduleWhenEvery => 'Berulang, setiap…';

  @override
  String get scheduleWhenCron => 'Pada jadual cron';

  @override
  String get scheduleWhenOnceIn => 'Sekali, selepas…';

  @override
  String get scheduleWhenOnceAt => 'Sekali, pada masa seterusnya…';

  @override
  String get scheduleDurationLabel => 'Sela';

  @override
  String get scheduleDurationHelp =>
      'Guna s, m, h atau d, seperti 30m atau 1h30m. Ulangan sekurang-kurangnya 60 s antara satu sama lain.';

  @override
  String get scheduleDurationInvalid =>
      'Ini bukan tempoh, seperti 30m atau 2h.';

  @override
  String get scheduleHour => 'Jam';

  @override
  String get scheduleMinute => 'Minit';

  @override
  String get scheduleCronLabel => 'Cron (minit jam hari bulan hari minggu)';

  @override
  String get scheduleCronInvalid =>
      'Ini bukan cron lima medan yang boleh dicetuskan.';

  @override
  String get scheduleTimeInvalid =>
      'Ini bukan masa akan datang, seperti 09:00 atau 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 hingga $max hari.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option bukan pilihan.';
  }

  @override
  String get scheduleLimits => 'Had';

  @override
  String get schedulePresetWeekdays => 'Hari bekerja pada 09:00';

  @override
  String get schedulePresetDaily => 'Setiap hari pada 09:00';

  @override
  String get schedulePresetHourly => 'Setiap jam, tepat pada minit 0';

  @override
  String get scheduleZoneLabel => 'Zon masa';

  @override
  String get scheduleZoneHelp => 'Kosong bermakna zon ruang kerja.';

  @override
  String get scheduleZoneInvalid =>
      'Ini bukan zon masa, seperti Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Jadual baharu';

  @override
  String get scheduleSpaceLabel => 'Ruang';

  @override
  String get scheduleSpaceHint => 'Pilih ruang';

  @override
  String get scheduleConversationLabel => 'Perbualan';

  @override
  String get scheduleConversationHint => 'Pilih perbualan';

  @override
  String get scheduleNoteLabel => 'Setiap larian bermula daripada';

  @override
  String get scheduleNoteHint =>
      'Ringkaskan apa yang berubah semalaman dan tandakan apa-apa yang tersekat.';

  @override
  String get scheduleExpiresInDays => 'Tamat selepas (hari)';

  @override
  String get scheduleExpiresInDaysHelp => 'Kosong: 30 hari, paling banyak 365.';

  @override
  String get scheduleMaxRuns => 'Had larian';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Kosong: tiada had, paling banyak $max.';
  }

  @override
  String get scheduleCostCap => 'Had kos (dolar)';

  @override
  String get scheduleCostCapHelp => 'Kosong: lalai ruang kerja.';

  @override
  String get scheduleWhenBusyLabel => 'Jika ejen sibuk';

  @override
  String get scheduleWhenBusyDefault => 'Lalai untuk jenis ini';

  @override
  String get scheduleDeliverLabel => 'Setiap cetusan';

  @override
  String get scheduleCreate => 'Cipta jadual';

  @override
  String get scheduleExtendTitle => 'Lanjutkan jadual ini';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Ia tamat pada $current. Ia boleh berterusan sehingga $latest paling lewat.';
  }

  @override
  String get scheduleExtendDays => 'Tambah hari';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Ia boleh tamat paling lewat $latest.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 hingga $max larian.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Sekurang-kurangnya 1 dolar dan paling banyak $max.';
  }

  @override
  String get scheduleExtend => 'Lanjutkan';

  @override
  String get scheduleRemoveTitle => 'Buang jadual ini?';

  @override
  String get scheduleDeleteTitle => 'Padam jadual ini?';

  @override
  String get scheduleRemoveBody =>
      'Ia hilang daripada senarai. Larian-lariannya kekal dalam perbualan.';

  @override
  String get scheduleDeleteBody =>
      'Ia berhenti mencetus selama-lamanya. Larian-lariannya kekal dalam perbualan.';

  @override
  String get scheduleRemove => 'Buang';

  @override
  String get scheduleDelete => 'Padam';

  @override
  String get scheduleOwnerOnly =>
      'Hanya pemiliknya boleh menyambung atau melanjutkannya.';

  @override
  String get schedulesBackToList => 'Semua jadual';

  @override
  String get scheduleNoteByAgent => 'Nota, ditulis oleh ejen';

  @override
  String get scheduleNoteByPerson => 'Nota, ditulis oleh seseorang';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Nota, kali terakhir disunting oleh $name';
  }

  @override
  String get scheduleNoNote => 'Tiada nota.';

  @override
  String get schedulePause => 'Jeda';

  @override
  String get scheduleResume => 'Sambung';

  @override
  String get scheduleOpenChainRoot => 'Buka jadual pertama dalam rantaian ini';

  @override
  String get scheduleSectionFacts => 'Butiran';

  @override
  String get scheduleFactConversation => 'Dalam';

  @override
  String get scheduleConversationUnknown =>
      'Perbualan yang mungkin tidak anda lihat';

  @override
  String get scheduleFactOwner => 'Pemilik';

  @override
  String get scheduleNoOwner => 'Tiada sesiapa';

  @override
  String get scheduleFactNextFires => 'Cetusan seterusnya';

  @override
  String get scheduleFactNext => 'Cetusan seterusnya';

  @override
  String get scheduleFactHeld => 'Ditahan';

  @override
  String get scheduleFactLast => 'Terakhir dicetus';

  @override
  String get scheduleFactRuns => 'Larian';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count larian, tanpa had',
      one: '1 larian, tanpa had',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count daripada $max larian';
  }

  @override
  String get scheduleFactSkips => 'Dilangkau';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cetusan dilangkau',
      one: '1 cetusan dilangkau',
      zero: 'Tiada',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Dibelanjakan';

  @override
  String get scheduleFactEnds => 'Tamat';

  @override
  String get scheduleFactWhenBusy => 'Jika ejen sibuk';

  @override
  String get scheduleFactDeliver => 'Setiap cetusan';

  @override
  String get scheduleFactChain => 'Rantaian';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: 'tinggal $runs larian',
      one: 'tinggal 1 larian',
    );
    return '$_temp0 dalam rantaian, yang tamat pada $time';
  }

  @override
  String get scheduleFactCreated => 'Dicipta';

  @override
  String get scheduleSectionHistory => 'Panggilan bangun dan larian terkini';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Menunggu untuk dimulakan';

  @override
  String get scheduleRunRunning => 'Berjalan';

  @override
  String get scheduleRunCompleted => 'Selesai';

  @override
  String get scheduleRunFailed => 'Gagal';

  @override
  String get scheduleNotFound =>
      'Jadual ini tidak wujud, atau ia berada dalam ruang yang tidak dapat anda buka.';

  @override
  String get improvementCampaignTitle => 'Jalankan penilaian';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Setiap tugasan dijalankan $repetitions kali',
      one: 'Setiap tugasan dijalankan sekali',
    );
    return '$_temp0 dengan kemahiran semasa dan dengan perubahan. Ia membelanjakan paling banyak $budget, dicaj kepada ruang kerja ini.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Penilaian menjalankan korpus dengan kemahiran semasa dan dengan perubahan, sehingga bajet yang anda tetapkan.';

  @override
  String get improvementCampaignUnavailable =>
      'Penilaian tidak dapat dijalankan pada pelayan ini buat masa ini.';

  @override
  String get improvementCampaignCorpus => 'Korpus';

  @override
  String get improvementCampaignProvider => 'Penyedia';

  @override
  String get improvementCampaignModel => 'Model';

  @override
  String get improvementCampaignRepetitions => 'Larian setiap tugasan';

  @override
  String get improvementCampaignBudget => 'Bajet (dolar)';

  @override
  String improvementCampaignRange(int max) {
    return '1 hingga $max.';
  }

  @override
  String get improvementCampaignStart => 'Mulakan penilaian';

  @override
  String get improvementRollbackTitle => 'Kembalikan perubahan ini?';

  @override
  String get improvementRollbackBody =>
      'Teks yang digantikannya akan kembali, selagi tiada sesiapa mengubahnya sejak itu.';

  @override
  String get improvementRollback => 'Kembalikan';

  @override
  String get improvementRolledBackDone => 'Dikembalikan.';

  @override
  String get improvementNeedsAdmin =>
      'Hanya pentadbir ruang kerja boleh membuat keputusan mengenai ini: ia menukar kemahiran atau polisi untuk seluruh ruang kerja.';

  @override
  String get improvementAdminDecides =>
      'Sebagai pentadbir, anda membuat keputusan mengenai ini: ia menukar kemahiran atau polisi untuk seluruh ruang kerja.';

  @override
  String get improvementNeedsCampaign =>
      'Jalankan penilaian yang lulus sebelum menerima perubahan kemahiran ini.';

  @override
  String get improvementsBackToList => 'Semua penambahbaikan';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Terima';

  @override
  String get improvementAcceptedDone => 'Diterima.';

  @override
  String get improvementReject => 'Tolak';

  @override
  String get improvementRejectedDone => 'Ditolak.';

  @override
  String get improvementRunEvaluation => 'Jalankan penilaian';

  @override
  String get improvementSectionChange => 'Apa yang berubah';

  @override
  String get improvementTarget => 'Sasaran';

  @override
  String improvementScopeLine(String scope) {
    return 'Terpakai kepada: $scope';
  }

  @override
  String get improvementNewText => 'Teks baharu';

  @override
  String get improvementRemovedText => 'Teks yang dibuang';

  @override
  String get improvementExpected => 'Kesan dijangka';

  @override
  String get improvementSectionEvidence => 'Bukti dan keputusan';

  @override
  String get improvementNoEvidence => 'Tiada bukti dilampirkan.';

  @override
  String get improvementEvidenceRuns => 'Larian';

  @override
  String get improvementEvidenceMessages => 'Mesej';

  @override
  String improvementOpenMessage(int index) {
    return 'Mesej $index';
  }

  @override
  String get improvementEvidenceChecks => 'Keputusan semakan';

  @override
  String get improvementEvaluation => 'Penilaian';

  @override
  String get improvementCampaignNone => 'Belum dinilai.';

  @override
  String get improvementCampaignRunning => 'Penilaian sedang berjalan.';

  @override
  String get improvementCampaignPassed =>
      'Penilaian lulus: ia dijalankan sepenuhnya dan perubahan itu menyelesaikan sekurang-kurangnya sebanyak larian yang diselesaikan oleh kemahiran semasa, yang tidak membuktikan ia lebih baik. Ia boleh diterima.';

  @override
  String get improvementCampaignFailed =>
      'Penilaian tidak lulus, atau kemahiran berubah selepas ia diukur. Jalankan semula, atau tolak perubahan ini.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status oleh $name, $time';
  }

  @override
  String get improvementSomeone => 'seseorang';

  @override
  String improvementExpires(String time) {
    return 'Tamat pada $time melainkan seseorang membuat keputusan.';
  }

  @override
  String get improvementOpenApplied => 'Buka apa yang diubahnya';

  @override
  String get improvementsTitle => 'Penambahbaikan';

  @override
  String get improvementsSubtitle =>
      'Perubahan yang dicadangkan ejen kepada memori, nota, polisi dan kemahiran mereka.';

  @override
  String get improvementsEmpty => 'Tiada cadangan';

  @override
  String get improvementsEmptyHint =>
      'Ejen mencadangkan penambahbaikan selepas menyemak kerja mereka, contohnya dengan /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Pentadbir membuat keputusan';

  @override
  String get improvementNotFound =>
      'Cadangan ini tidak wujud, atau ia berada dalam ruang yang tidak dapat anda buka.';

  @override
  String get dispatchSettingsTitle => 'Jadual';

  @override
  String get dispatchLimitsLabel => 'Had jadual';

  @override
  String get dispatchLimitsSubtitle =>
      'Had bilangan jadual dan pantauan yang boleh dimiliki ejen, serta lalainya.';

  @override
  String dispatchLimitRange(int max) {
    return '1 hingga $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Setiap perbualan';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Jadual aktif atau dijeda yang boleh dimiliki satu perbualan.';

  @override
  String get dispatchLimitPerWorkspace => 'Dalam ruang kerja';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Jadual aktif atau dijeda dalam seluruh ruang kerja.';

  @override
  String get dispatchLimitCostCap => 'Had kos lalai (dolar)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Jumlah yang boleh dibelanjakan oleh jadual secara keseluruhan apabila ia tidak menetapkan had sendiri.';

  @override
  String get dispatchLimitZone => 'Zon masa';

  @override
  String get dispatchLimitZoneHelp =>
      'Zon yang digunakan untuk membaca jadual cron apabila tiada zon dinyatakan, dan zon bagi ringkasan harian.';

  @override
  String get dispatchUnattendedLabel => 'Apabila tiada sesiapa menjawab';

  @override
  String get dispatchUnattendedSubtitle =>
      'Berapa lama larian yang dimulakan pelayan menunggu seseorang, dan bila ringkasan harian tentang apa yang menunggu dihantar.';

  @override
  String get dispatchUnattendedExpiry => 'Permintaan menunggu (jam)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Selepas ini, kelulusan dikira sebagai ditolak dan soalan sebagai tidak dijawab. Matlamat yang ditetapkan untuk menjawab soalannya sendiri akan berbuat demikian selepas 10 minit.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min hingga $max jam';
  }

  @override
  String get dispatchDigestHour => 'Ringkasan harian pada (jam)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'Dalam $zone, zon masa di atas.';
  }

  @override
  String get dispatchDigestHourRange => '0 hingga 23';

  @override
  String get goalRecordCrumb => 'Matlamat';

  @override
  String get goalNodeNeedsObjective => 'Tulis objektif.';

  @override
  String get goalNodeContractInvalid =>
      'Kontrak ada medan yang melebihi had; ia tidak disimpan sehingga dibetulkan.';

  @override
  String get goalNodeBudget => 'Bajet (dolar)';

  @override
  String get goalNodeBudgetHelp =>
      'Jumlah paling banyak yang boleh dibelanjakan oleh matlamat. Apabila habis, matlamat ditahan untuk seseorang.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Diperlukan: lebih daripada 0, sehingga $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Had segmen';

  @override
  String get goalNodeMaxRunsHelp =>
      'Pilihan. Jumlah segmen (larian ejen) paling banyak yang boleh diambil oleh matlamat.';

  @override
  String get goalNodeDeadline => 'Tarikh akhir (jam)';

  @override
  String get goalNodeDeadlineHelp =>
      'Pilihan. Jam dari bila langkah memulakan matlamat.';

  @override
  String goalNodeRange(int max) {
    return '1 hingga $max, atau kosong.';
  }

  @override
  String get goalNodeContract => 'Kontrak';

  @override
  String get goalNodeContractHelp =>
      'Maksud siap: kriteria yang disemak oleh penyemak, dan arahan yang mesti lulus.';

  @override
  String get nodeConfigObjective => 'Objektif';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Langkah $step mengusahakan matlamat';
  }

  @override
  String get pipelineRunOpenGoal => 'Buka matlamat';

  @override
  String get pipelineRunHeldBudget =>
      'Larian ini ditahan: ia telah mencapai had kosnya.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Larian ini ditahan ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Dibelanjakan $spent daripada $cap. Naikkan had dan larian akan diteruskan.';
  }

  @override
  String get pipelineRunRaiseCap => 'Naikkan had';

  @override
  String get pipelineRunRaiseCapTitle => 'Naikkan had kos larian';

  @override
  String get pipelineRunCapRaised =>
      'Had dinaikkan. Larian akan diteruskan sebentar lagi.';

  @override
  String get goalLaunchChecks => 'Semakan';

  @override
  String get goalLaunchChecksHelp =>
      'Arahan yang mesti lulus sebelum matlamat boleh selesai. Pilihan.';

  @override
  String get goalLaunchFresh => 'Mulakan setiap segmen daripada awal';

  @override
  String get goalLaunchFreshHelp =>
      'Setiap larian bermula tanpa sejarah perbualan, hanya daripada matlamat dan notanya.';

  @override
  String get goalLaunchAssume =>
      'Jawab soalannya sendiri apabila tiada sesiapa menjawab';

  @override
  String get goalLaunchAssumeHelp =>
      'Selepas 10 minit tanpa jawapan, ejen menyatakan andaiannya dan meneruskan, jika syarat berhenti membenarkannya.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Disambung pada $time selepas had penggunaan $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Dibatalkan pada $time. Ia tidak disambung selepas had penggunaan $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Luput pada $time tanpa disambung selepas had penggunaan $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Tidak disambung selepas had penggunaan $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Arahan /$command ditolak.';
  }

  @override
  String get improvementRefusalQueued =>
      'Kajian perbualan ini sudah menunggu untuk dijalankan.';

  @override
  String get workRefusalWakeQueueFull =>
      'Terlalu banyak panggilan bangun sudah menunggu di sini. Cuba lagi selepas sebahagiannya dijalankan.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person menaikkan had belanjawan larian itu daripada $oldCap kepada $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Seseorang';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Perubahan yang diterima kepada kemahiran $skill tidak dapat diselesaikan, kerana kemahiran itu berubah sementara itu. Cadangan itu telah dikembalikan.';
  }

  @override
  String get workFeedOpenImprovement => 'Buka penambahbaikan';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesej ditahan di had penggunaan',
      one: '1 mesej ditahan di had penggunaan',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Ini dihantar apabila orang yang larian ini bekerja untuk menyambungkannya. Jika tidak disambung dalam masa 7 hari selepas tetapan semula, ia ditahan untuk orang itu.';

  @override
  String get wakeKindRuleFolded =>
      'Peristiwa kemudian bagi pantauan yang sama mengambil tempatnya.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Menunggu perkara yang disediakannya · memeriksa semula menjelang $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Masukkan paling banyak $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Had kini ialah $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Dijadualkan';

  @override
  String get scheduleWakeReasonWatch => 'Pantauan';

  @override
  String get scheduleWakeReasonLimitReset => 'Selepas had penggunaan';

  @override
  String get scheduleWakeStatePending => 'Menunggu';

  @override
  String get scheduleWakeStateHeld => 'Ditahan';

  @override
  String get scheduleWakeStateClaimed => 'Sedang dimulakan';

  @override
  String get scheduleWakeStateDelivered => 'Dihantar';

  @override
  String get scheduleWakeStateSkipped => 'Dilangkau';

  @override
  String get scheduleWakeStateExpired => 'Luput';

  @override
  String get scheduleWakeStateCancelled => 'Dibatalkan';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'kod keluar $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peristiwa',
      one: '1 peristiwa',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Belum ada panggilan bangun.';

  @override
  String get scheduleWakesOlder => 'Tunjuk yang lebih lama';

  @override
  String get improvementCandidateStaged =>
      'Kemahiran yang dicadangkan disimpan sebagai semakan berasingan. Menilainya tidak mengubah kemahiran yang sedang digunakan; kemahiran hanya berubah apabila cadangan diterima.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Ia diteruskan apabila perkara yang ditunggunya tiba, atau memeriksa semula pada $time jika tiada apa yang tiba.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Mesej yang ditahan oleh jeda had penggunaan tidak boleh dihantar secara manual semasa ia menunggu.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Mesej yang ditahan oleh jeda had penggunaan tidak boleh dihantar secara manual semasa ia menunggu. Had itu ditetapkan semula pada $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Had ditetapkan semula pada $time. Ini dihantar apabila orang yang larian ini bekerja untuk menyambungkannya.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Daripada $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Daripada orang lain';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Hanya orang yang menulis mesej ditahan boleh menghantarnya.';

  @override
  String get steeringRefusalNotYours =>
      'Mesej ditahan ini milik orang lain. Hanya orang yang menulis satu mesej boleh menghantarnya.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'Dalam $pairedRuns larian berpasangan',
      one: 'Dalam 1 larian berpasangan',
    );
    return '$_temp0, perubahan itu menyelesaikan $candidateSolved dan kemahiran semasa menyelesaikan $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugasan menjadi lebih teruk dengan perubahan.',
      one: '1 tugasan menjadi lebih teruk dengan perubahan.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugasan menelan kos lebih dengan perubahan.',
      one: '1 tugasan menelan kos lebih dengan perubahan.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count larian menghadapi ralat harness.',
      one: '1 larian menghadapi ralat harness.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'Penilaian tidak dijalankan sepenuhnya.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Tamat pada $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person menjeda jadual untuk ejen perbualan ini.',
      'other': '$person menjeda jadual untuk $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Hanya orang yang memulakan larian saluran paip ini boleh meluluskan penyelesaian matlamat ini.';

  @override
  String get goalCardObjective => 'Objektif';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent daripada $cap, termasuk setiap jadual dalam rantaiannya';
  }

  @override
  String get ccLoading => 'Memuatkan';

  @override
  String get ccProgress => 'Kemajuan';

  @override
  String get ccBreadcrumb => 'Jejak navigasi';

  @override
  String get ccDialog => 'Dialog';

  @override
  String get ccResize => 'Ubah saiz';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (tidak disahkan)';
  }

  @override
  String prRowSelect(String title) {
    return 'Pilih $title';
  }

  @override
  String get prTableSelectAll => 'Pilih semua pull request';

  @override
  String get generalSectionWakes => 'Panggilan bangun';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count panggilan bangun',
      one: '1 panggilan bangun',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ditahan',
      one: '1 ditahan',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Dibangunkan oleh $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count penemuan',
      one: '1 penemuan',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pepijat',
      one: '1 pepijat',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count terbuka';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status oleh $actor';
  }

  @override
  String get documents => 'Dokumen';

  @override
  String get documentsRecent => 'Terkini';

  @override
  String get documentsMine => 'Dokumen saya';

  @override
  String get documentsSharedWithMe => 'Dikongsi dengan saya';

  @override
  String get documentsRecentlyDeleted => 'Baru dipadamkan';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Dokumen baharu';

  @override
  String get documentsNewCanvas => 'Kanvas baharu';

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
  String get documentsPinned => 'Disematkan';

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
  String get documentShare => 'Kongsi';

  @override
  String get documentShareMenu => 'Kongsi…';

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
  String get documentDelete => 'Padam';

  @override
  String get documentRestore => 'Pulihkan';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Edit';

  @override
  String get documentEditorSplit => 'Pisah';

  @override
  String get documentEditorPreview => 'Pratonton';

  @override
  String get documentSaving => 'Menyimpan…';

  @override
  String get documentSaved => 'Disimpan';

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
  String get documentCanvasToolSelect => 'Pilih';

  @override
  String get documentCanvasToolHand => 'Tangan';

  @override
  String get documentCanvasToolDraw => 'Lukis';

  @override
  String get documentCanvasToolEraser => 'Pemadam';

  @override
  String get documentCanvasToolArrow => 'Anak panah';

  @override
  String get documentCanvasToolText => 'Teks';

  @override
  String get documentCanvasToolRectangle => 'Segi empat tepat';

  @override
  String get documentCanvasToolEllipse => 'Elips';

  @override
  String get documentCanvasToolDiamond => 'Berlian';

  @override
  String get documentCanvasToolLine => 'Garis';

  @override
  String get documentCanvasToolLaser => 'Penunjuk laser';

  @override
  String get documentCanvasToolFill => 'Isi';

  @override
  String get documentCanvasToolEmbed => 'Benam';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name terlalu besar. Kanvas menerima fail sehingga $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memuat naik $count fail',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail dimuat naik',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent daripada $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Menunggu';

  @override
  String get documentCanvasUploadPaused => 'Dijeda';

  @override
  String get documentCanvasUploadPause => 'Jeda muat naik';

  @override
  String get documentCanvasUploadResume => 'Sambung semula muat naik';

  @override
  String get documentCanvasUploadCancel => 'Batal muat naik';

  @override
  String get documentCanvasToolLock => 'Kekalkan alat aktif selepas melukis';

  @override
  String get documentCanvasMoreTools => 'Lagi alat';

  @override
  String get documentCanvasMoreActions => 'Lagi tindakan';

  @override
  String get documentCanvasStyle => 'Gaya';

  @override
  String get documentCanvasOrder => 'Susunan';

  @override
  String get documentCanvasBringToFront => 'Bawa ke hadapan';

  @override
  String get documentCanvasBringForward => 'Bawa ke hadapan satu';

  @override
  String get documentCanvasSendBackward => 'Hantar ke belakang satu';

  @override
  String get documentCanvasSendToBack => 'Hantar ke belakang';

  @override
  String get documentCanvasAlign => 'Jajar';

  @override
  String get documentCanvasAlignLeft => 'Jajar kiri';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Tengah secara mendatar';

  @override
  String get documentCanvasAlignRight => 'Jajar kanan';

  @override
  String get documentCanvasAlignTop => 'Jajar atas';

  @override
  String get documentCanvasAlignCenterVertical => 'Tengah secara menegak';

  @override
  String get documentCanvasAlignBottom => 'Jajar bawah';

  @override
  String get documentCanvasDistributeHorizontal => 'Agih secara mendatar';

  @override
  String get documentCanvasDistributeVertical => 'Agih secara menegak';

  @override
  String get documentCanvasGroup => 'Kumpulkan';

  @override
  String get documentCanvasUngroup => 'Nyahkumpulkan';

  @override
  String get documentCanvasLink => 'Pautan';

  @override
  String get documentCanvasLock => 'Kunci';

  @override
  String get documentCanvasUnlock => 'Buka kunci';

  @override
  String get documentCanvasStrokeColor => 'Warna garis';

  @override
  String get documentCanvasBackgroundColor => 'Warna latar belakang';

  @override
  String get documentCanvasColorTransparent => 'Lutsinar';

  @override
  String get documentCanvasOpacity => 'Kelegapan';

  @override
  String get documentCanvasSolid => 'Pepejal';

  @override
  String get documentCanvasStrokeWidth => 'Lebar garis';

  @override
  String get documentCanvasWidthThin => 'Nipis';

  @override
  String get documentCanvasWidthMedium => 'Sederhana';

  @override
  String get documentCanvasWidthBold => 'Tebal';

  @override
  String get documentCanvasWidthExtraBold => 'Sangat tebal';

  @override
  String get documentCanvasStrokeStyle => 'Gaya garis';

  @override
  String get documentCanvasStrokeDashed => 'Putus-putus';

  @override
  String get documentCanvasStrokeDotted => 'Titik-titik';

  @override
  String get documentCanvasEdges => 'Hujung';

  @override
  String get documentCanvasSharp => 'Tajam';

  @override
  String get documentCanvasRound => 'Bulat';

  @override
  String get documentCanvasArrowType => 'Jenis anak panah';

  @override
  String get documentCanvasArrowSharpElbow => 'Siku tajam';

  @override
  String get documentCanvasArrowheadStart => 'Hujung anak panah mula';

  @override
  String get documentCanvasArrowheadEnd => 'Hujung anak panah tamat';

  @override
  String get documentCanvasArrowheadNone => 'Tiada';

  @override
  String get documentCanvasArrowheadBar => 'Bar';

  @override
  String get documentCanvasArrowheadDot => 'Titik';

  @override
  String get documentCanvasArrowheadTriangle => 'Segi tiga';

  @override
  String get documentCanvasFont => 'Fon';

  @override
  String get documentCanvasFontNormal => 'Normal';

  @override
  String get documentCanvasFontCode => 'Kod';

  @override
  String get documentCanvasFontSize => 'Saiz fon';

  @override
  String get documentCanvasSizeSmall => 'Kecil';

  @override
  String get documentCanvasSizeMedium => 'Sederhana';

  @override
  String get documentCanvasSizeLarge => 'Besar';

  @override
  String get documentCanvasSizeExtraLarge => 'Sangat besar';

  @override
  String get documentCanvasTextAlign => 'Jajaran teks';

  @override
  String get documentCanvasTextAlignCenter => 'Jajar tengah';

  @override
  String get documentCanvasTextAlignMiddle => 'Jajar tengah menegak';

  @override
  String get documentCanvasLinkEdit => 'Edit pautan';

  @override
  String get documentCanvasFindHint => 'Cari pada kanvas';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current daripada $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Tiada hasil';

  @override
  String get documentCanvasFindPrevious => 'Padanan sebelumnya';

  @override
  String get documentCanvasFindNext => 'Padanan seterusnya';

  @override
  String get documentCanvasMinimap => 'Peta mini';

  @override
  String get documentCanvasMinimapShow => 'Tunjuk peta mini';

  @override
  String get documentCanvasMinimapHide => 'Sembunyi peta mini';

  @override
  String get documentCanvasExitZenMode => 'Keluar mod zen';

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
  String get documentRoleOwner => 'Pemilik';

  @override
  String get documentRoleEditor => 'Editor';

  @override
  String get documentRoleViewer => 'Pemerhati';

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
      'Dokumen ini telah diubah di tempat lain semasa anda sedang menyunting. Pilih versi yang hendak dikekalkan.';

  @override
  String get documentConflictKeepMine => 'Kekalkan versi saya';

  @override
  String get documentConflictLoadLatest => 'Muat versi terkini';

  @override
  String get documentSaveFailed => 'Tidak disimpan';

  @override
  String documentBlockHeading(int level) {
    return 'Tajuk $level';
  }

  @override
  String get documentBlockCallout => 'Kotak nota';

  @override
  String get documentImagesFileType => 'Imej';

  @override
  String get documentIconFileText => 'Dokumen';

  @override
  String get documentIconWorkflow => 'Aliran';

  @override
  String get documentIconRocket => 'Pelancaran';

  @override
  String get documentIconLayers => 'Seni bina';

  @override
  String get documentIconCode => 'Kod';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Pengkomputeran';

  @override
  String get documentIconNetwork => 'Rangkaian';

  @override
  String get documentIconBug => 'Bug';

  @override
  String get documentIconShield => 'Keselamatan';

  @override
  String get documentIconKeyRound => 'Kunci';

  @override
  String get documentIconCompass => 'Peta jalan';

  @override
  String get documentIconBookMarked => 'Panduan';

  @override
  String get documentIconNotebookText => 'Nota';

  @override
  String get documentIconLightbulb => 'Idea';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Ejen';

  @override
  String get documentIconTarget => 'Matlamat';

  @override
  String get documentIconFlag => 'Tanda aras';

  @override
  String get documentIconFlame => 'Popular';

  @override
  String get documentIconTrophy => 'Kejayaan';

  @override
  String get documentIconUsers => 'Pasukan';

  @override
  String get documentIconFolder => 'Koleksi';

  @override
  String get documentIconGlobe => 'Awam';

  @override
  String get triggerEventReviewBecameStale => 'Semakan menjadi lapuk';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Komit baharu membatalkan kesahihan semakan PR yang aktif.';

  @override
  String get reviewSeverityCritical => 'Kritikal';

  @override
  String get reviewSeverityMajor => 'Utama';

  @override
  String get reviewSeverityMinor => 'Kecil';

  @override
  String get reviewSeverityTrivial => 'Remeh';

  @override
  String get reviewSeverityInfo => 'Maklumat';

  @override
  String get reviewVerdictShip => 'Luluskan';

  @override
  String get reviewVerdictHold => 'Tangguh';

  @override
  String get reviewVerdictBlock => 'Sekat';

  @override
  String get reviewSuggestedChange => 'Perubahan dicadangkan';

  @override
  String get reviewFilters => 'Penapis';

  @override
  String get reviewClearFilters => 'Kosongkan';

  @override
  String get reviewFindingReply => 'Balas';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Ciri yang boleh anda cuba sebelum siap. Setiap satu menyatakan apa yang berlaku kepada kerja anda semasa ia dimatikan.';

  @override
  String get settingsLabsEmptyTitle => 'Tiada apa untuk dicuba buat masa ini';

  @override
  String get settingsLabsEmptyDescription =>
      'Ciri yang masih diuji akan muncul di sini dengan suis sendiri. Semua dalam versi ini sudah dihidupkan untuk semua orang.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Penyelenggaraan';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnostik dan privasi, sandaran, serta binaan yang dijalankan oleh pelayan ini.';

  @override
  String settingsChangedCount(int count) {
    return '$count diubah';
  }

  @override
  String get settingsRestoreDeviceDefaults => 'Pulihkan lalai peranti';

  @override
  String get settingsRestoreDeviceDefaultsTitle => 'Pulihkan lalai peranti?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Pulihkan lalai';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Setiap tetapan di sini sudah pada nilai lalainya.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandboxing dihidupkan semula dengan backend yang dipilih secara automatik, komputer kekal berjaga semasa ejen berjalan, dan pengelogan dimatikan. Pelaporan ranap dan perkongsian diff kekal seperti yang anda tetapkan. Hanya peranti ini yang berubah.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Ikon dulang dipaparkan semula, menutup tetingkap membiarkan apl terus berjalan, dan pelancaran log masuk membuka tetingkap. Sama ada apl dibuka semasa log masuk tidak diubah. Hanya peranti ini yang berubah.';

  @override
  String get settingsDesktopAppOnly => 'Tersedia dalam apl desktop.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Pasang libmpv pada komputer ini dan mulakan semula apl untuk memilih tempat bunyi dimainkan.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Pelayar menjalankan versi yang dihidangkan oleh laman ini, jadi kemas kini tiba apabila laman dikemas kini.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Sekatan kandungan berfungsi dalam pembaca terbina dalam apl desktop.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Pembaca terbina dalam tidak tersedia di sini. Artikel dibuka dalam pelayar anda.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Hidupkan sekatan iklan dan penjejak untuk menggunakan senarai penapis.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Hidupkan sekatan iklan dan penjejak untuk memilih laman yang dipercayai.';

  @override
  String get notificationsOffSoundReason =>
      'Hidupkan pemberitahuan untuk memilih bunyi.';

  @override
  String get notificationsOffScheduleReason =>
      'Hidupkan pemberitahuan untuk menetapkan masa ia tiba.';

  @override
  String get notificationsOffEventsReason =>
      'Hidupkan pemberitahuan untuk memilih acara yang memberitahu anda.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted daripada $total dibisukan';
  }

  @override
  String get notificationsQuietHoursWindow => 'Waktu';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Mula dan tamat, dalam format 24 jam.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Hanya pentadbir ruang kerja boleh menjemput ahli.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Tambah akaun kedua untuk menyediakan giliran.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Hidupkan sandboxing untuk memilih backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request sedia untuk semakan';

  @override
  String get settingsPreviewSampleBody =>
      'Dua ejen selesai dengan perubahan mereka dan setiap semakan lulus.';

  @override
  String get settingsPreviewSampleCaption => 'Menunggu seorang pengulas';

  @override
  String get settingsSearchHint => 'Cari tetapan';

  @override
  String settingsSearchNoResults(String query) {
    return 'Tiada tetapan sepadan dengan “$query”.';
  }

  @override
  String get settingsSearchClear => 'Kosongkan carian';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Commit yang disediakan';

  @override
  String get scmMenuCommitAll => 'Commit semua';

  @override
  String get scmMenuUndoLastCommit => 'Buat asal commit terakhir';

  @override
  String get scmMenuAmend => 'Pinda';

  @override
  String get scmMenuAmendStaged => 'Pinda dengan perubahan yang disediakan';

  @override
  String get scmMenuAmendAll => 'Pinda dengan semua perubahan';

  @override
  String get scmMenuCopyPatch => 'Salin sebagai patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Segerak';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Cawangan';

  @override
  String get scmMenuMerge => 'Gabung…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Cipta…';

  @override
  String get scmMenuRename => 'Namakan semula…';

  @override
  String get scmMenuDelete => 'Padam…';

  @override
  String get scmMenuDeleteRemote => 'Padam jauh…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (termasuk yang tidak dijejak)';

  @override
  String get scmMenuStashStaged => 'Stash yang disediakan';

  @override
  String get scmMenuStashApplyLatest => 'Guna yang terkini';

  @override
  String get scmMenuStashApply => 'Guna…';

  @override
  String get scmMenuStashPopLatest => 'Pop yang terkini';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Buang…';

  @override
  String get scmMenuStashDropAll => 'Buang semua…';

  @override
  String get scmPickMergeBranch => 'Pilih cawangan untuk digabungkan';

  @override
  String get scmPickRebaseBranch => 'Pilih cawangan untuk di-rebase ke atasnya';

  @override
  String get scmRenameBranchTitle => 'Namakan semula cawangan';

  @override
  String get scmPickDeleteBranch => 'Pilih cawangan untuk dipadam';

  @override
  String get scmPickDeleteRemoteBranch => 'Pilih cawangan jauh untuk dipadam';

  @override
  String get scmCreateTagTitle => 'Cipta tag';

  @override
  String get scmTagName => 'Nama tag';

  @override
  String get scmTagMessage => 'Mesej (pilihan)';

  @override
  String get scmPickDeleteTag => 'Pilih tag untuk dipadam';

  @override
  String get scmPickDeleteRemoteTag => 'Pilih tag untuk dipadam pada jauh';

  @override
  String get scmPickStashApply => 'Pilih stash untuk diguna';

  @override
  String get scmPickStashPop => 'Pilih stash untuk di-pop';

  @override
  String get scmPickStashDrop => 'Pilih stash untuk dibuang';

  @override
  String get scmNoStashes => 'Tiada stash';

  @override
  String get scmNothingToPick => 'Tiada pilihan';

  @override
  String get scmDeleteUnmergedTitle => 'Padam cawangan yang belum digabungkan?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ mempunyai commit yang tiada di cawangan lain. Memadamnya akan kehilangan commit tersebut.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Padam cawangan pada jauh?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ dibuang daripada jauh untuk semua orang.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Padam tag pada jauh?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ dibuang daripada jauh untuk semua orang.';
  }

  @override
  String get scmDropStashTitle => 'Buang stash?';

  @override
  String get scmDropStashBody => 'Perubahan dalam stash ini akan hilang.';

  @override
  String get scmDropAllStashesTitle => 'Buang semua stash?';

  @override
  String get scmDropAllStashesBody =>
      'Perubahan dalam setiap stash bagi checkout ini akan hilang.';

  @override
  String get scmDrop => 'Buang';

  @override
  String get scmPulled => 'Di-pull';

  @override
  String get scmUpToDate => 'Sudah terkini';

  @override
  String get scmPullFailed => 'Pull gagal';

  @override
  String get scmFetched => 'Di-fetch';

  @override
  String get scmCommitUndone => 'Commit terakhir dibatalkan';

  @override
  String scmMerged(String ref) {
    return 'Digabungkan ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Di-rebase ke ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Dinamakan semula kepada ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Dipadam ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Dipadam ⁨$branch⁩ pada jauh';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Tag ⁨$tag⁩ dicipta';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ dipadam';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ dipadam pada jauh';
  }

  @override
  String get scmStashed => 'Di-stash';

  @override
  String get scmStashApplied => 'Stash digunakan';

  @override
  String get scmStashDropped => 'Stash dibuang';

  @override
  String get scmStashesDropped => 'Semua stash dibuang';

  @override
  String get scmStashConflict =>
      'Digunakan dengan konflik. Selesaikan dalam fail. Stash dikekalkan.';

  @override
  String get scmCommitMessageNeeded => 'Masukkan mesej commit dahulu';

  @override
  String get scmNoPatch => 'Tiada perubahan untuk disalin';

  @override
  String get scmActionFailed => 'Git tidak dapat melakukan itu';

  @override
  String get scmRefusalNoWorktree =>
      'Ruang ini tidak mempunyai checkout repositori';

  @override
  String get scmRefusalDetached => 'Checkout cawangan dahulu';

  @override
  String get scmRefusalInvalidName => 'Nama itu tidak sah';

  @override
  String get scmRefusalUnknownRef => 'Ia tidak wujud lagi';

  @override
  String get scmRefusalExists => 'Nama itu sudah digunakan';

  @override
  String get scmRefusalDirty => 'Commit atau buang perubahan dahulu';

  @override
  String get scmRefusalConflict =>
      'Ia akan berkonflik, jadi tiada apa yang diubah';

  @override
  String get scmRefusalNothingToUndo => 'Tiada commit sebelumnya untuk kembali';

  @override
  String get scmRefusalCurrentBranch => 'Tukar ke cawangan lain dahulu';

  @override
  String get scmRefusalNotMerged =>
      'Cawangan mempunyai commit yang belum digabungkan';

  @override
  String get scmRefusalDefaultBranch =>
      'Cawangan lalai tidak boleh dipadam di sini';

  @override
  String get scmRefusalStackLayer =>
      'Cawangan ini sebahagian daripada timbunan';

  @override
  String get scmRefusalNothingToStash => 'Tiada perubahan untuk di-stash';

  @override
  String get scmRefusalSharedStash => 'Stash tidak tersedia dalam checkout ini';

  @override
  String get scmRefusalTooLarge => 'Perubahan terlalu besar untuk disalin';
}
