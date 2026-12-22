// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Tidak dapat mengirim sekarang: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Jawaban Anda tidak terkirim. Mungkin sudah dijawab, atau agen berhenti menunggu.';

  @override
  String get succeeded => 'Berhasil';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Coba lagi #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Memulai · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Mengikuti aktivitas langsung';

  @override
  String get agentActivityJumpToLatest => 'Lompat ke terbaru';

  @override
  String get agentActivityLoadFailed => 'Tidak dapat memuat aktivitas run ini';

  @override
  String get agentActivityNotRecorded =>
      'Tidak ada aktivitas yang tercatat untuk run ini';

  @override
  String get agentActivityNotRecordedHint =>
      'Run yang selesai sebelum pencatatan aktivitas diaktifkan tidak memiliki linimasa.';

  @override
  String get agentActivityRunUnavailable => 'Run ini tidak lagi tersedia';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Subagen dari $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Pencatatan aktivitas tidak tersedia di server yang terhubung';

  @override
  String get agentActivityUnsupportedHint =>
      'Mulai ulang aplikasi agar memuat build server terbaru.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Perbarui server yang terhubung lalu mulai ulang proses cc_server-nya.';

  @override
  String get agentActivityWaiting => 'Menunggu aktivitas…';

  @override
  String get created => 'Dibuat';

  @override
  String dictationStart(String shortcut) {
    return 'Mulai dikte ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Hentikan dikte ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Tahan untuk bicara ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Lepaskan untuk menghentikan';

  @override
  String get dictationFinalizing => 'Menyelesaikan…';

  @override
  String get dictationListening => 'Mendengarkan…';

  @override
  String get dictationUnavailable =>
      'Dikte memerlukan model suara di host server. Atur di pengaturan suara.';

  @override
  String get dictationFailedToStart => 'Tidak dapat memulai dikte';

  @override
  String get dictationHoldToTalkTitle => 'Tahan untuk bicara';

  @override
  String get dictationHoldToTalkDescription =>
      'Tahan tombol mikrofon atau pintasan untuk mendikte, lepas untuk berhenti. Jika nonaktif, tekan sekali untuk mulai dan sekali lagi untuk berhenti.';

  @override
  String get focusConversation => 'Fokus percakapan';

  @override
  String get ideAgentActivity => 'Aktivitas agen';

  @override
  String get keybindingPushToTalk => 'Tekan untuk bicara';

  @override
  String get agentPermissions => 'Izin agen';

  @override
  String get agentPermissionsSettingsDescription =>
      'Tentukan apa yang boleh dilakukan agen sendiri, apa yang harus ditanyakan dulu, atau yang tidak boleh sama sekali — per ruang kerja atau ruang.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Tetapkan keputusan untuk setiap jenis efek. Aturan berjenjang: ruang menimpa ruang kerja, ruang kerja menimpa prasetel mode. Aturan yang paling spesifik yang berlaku.';

  @override
  String get guardrailLoading => 'Memuat aturan…';

  @override
  String get guardrailRulesLoadFailed => 'Tidak dapat memuat aturan izin.';

  @override
  String get guardrailScopeWorkspace => 'Ruang kerja';

  @override
  String get guardrailScopeSpace => 'Space';

  @override
  String get guardrailSelectSpace => 'Pilih space';

  @override
  String get guardrailNoSpaces => 'Belum ada space di ruang kerja ini.';

  @override
  String get guardrailClassFileDelete => 'Hapus file';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Tulis di luar pohon kerja';

  @override
  String get guardrailClassGitCommit => 'Buat commit';

  @override
  String get guardrailClassGitPush => 'Push ke remote';

  @override
  String get guardrailClassPrCreate => 'Buka pull request';

  @override
  String get guardrailClassPrPublish => 'Perbarui atau gabungkan pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'Tulis ke pelacak eksternal';

  @override
  String get guardrailClassNetworkEgress => 'Akses jaringan';

  @override
  String get guardrailClassSecretAccess => 'Baca secret';

  @override
  String get guardrailClassPackageInstall => 'Instal paket';

  @override
  String get guardrailClassProcessSpawn => 'Jalankan proses';

  @override
  String get guardrailClassWorkspaceMutation => 'Ubah struktur ruang kerja';

  @override
  String get guardrailClassEnclosureControl => 'Kendalikan enclosure (rig)';

  @override
  String get navRigs => 'Rigs';

  @override
  String get rigsUnsupportedServer =>
      'Server ini tidak dapat menghosting permukaan rig apa pun. Periksa persyaratan host untuk mesin yang ingin Anda gunakan.';

  @override
  String get rigSurfaceComputer => 'Komputer';

  @override
  String get rigSurfaceBrowser => 'Browser';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'Simulator iOS';

  @override
  String get rigSurfaceAppWindow => 'Jendela aplikasi';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return '$engine sekali pakai, terisolasi dari mesin Anda. Buka engine lain untuk membandingkan halaman yang sama berdampingan.';
  }

  @override
  String get rigPhaseReady => 'Siap';

  @override
  String get rigPhaseStarting => 'Memulai';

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
  String get rigNotAccelerated => 'Diemulasi';

  @override
  String get rigAudioListen => 'Dengarkan mesin';

  @override
  String get rigAudioMute => 'Bisukan mesin';

  @override
  String get rigYouHaveControl => 'Anda memegang kendali';

  @override
  String get rigBackendAvailable => 'Tersedia';

  @override
  String get rigBackendUnavailable => 'Tidak tersedia';

  @override
  String get rigEgressNotEnforced =>
      'Jaringan tidak dikurung di backend ini — konektivitas dikelola sendiri.';

  @override
  String get rigStartMachine => 'Mulai mesin';

  @override
  String get rigStartHint =>
      'Memulai VM sekali pakai yang Anda dan agen bagikan untuk percakapan ini. VM dihancurkan saat ditutup, dan isinya tidak menyentuh komputer Anda.';

  @override
  String get rigStartAndroidHint =>
      'Menghubungkan ke emulator Android yang sudah berjalan di server. Akses jaringan tidak diisolasi.';

  @override
  String get rigStartIosHint =>
      'Membuat Simulator iOS sementara di server macOS. Simulator dihapus saat rig ditutup; akses jaringan tidak diisolasi.';

  @override
  String get rigTechnicalDetails => 'Detail teknis';

  @override
  String get rigStopMachine => 'Hentikan mesin';

  @override
  String get rigHomeButton => 'Beranda';

  @override
  String get rigRotateClockwise => 'Putar searah jarum jam';

  @override
  String get rigRotateCounterclockwise => 'Putar berlawanan jarum jam';

  @override
  String get rigTakeScreenshot => 'Ambil tangkapan layar';

  @override
  String get rigScreenshotSaved => 'Tangkapan layar disimpan';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Tidak dapat menyimpan tangkapan layar: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Server ini tidak dapat menampung jenis mesin ini.';

  @override
  String get rigTabNeedsConversation =>
      'Buka percakapan dulu — mesin terikat ke satu percakapan, agar Anda dan agen melihat layar yang sama.';

  @override
  String get ideMenuSectionTools => 'Alat';

  @override
  String get ideMenuSectionMachines => 'Mesin';

  @override
  String get ideMenuSectionReopen => 'Buka lagi';

  @override
  String get ideMenuSearchHint => 'Cari';

  @override
  String get ideMenuNoMatches => 'Tidak ada hasil';

  @override
  String get rigMenuComputer => 'Komputer';

  @override
  String get rigMenuBrowser => 'Browser';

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
      'Mesin tetap berjalan di latar belakang — buka lagi kapan saja dari bilah sisi. Matikan saja untuk membebaskan memorinya sekarang.';

  @override
  String get ideCloseKeepBodyShell =>
      'Perintah tetap berjalan di latar belakang — buka lagi shell kapan saja dari bilah sisi. Akhiri saja untuk menghentikan yang sedang dikerjakan sekarang.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Agen tetap bekerja di latar belakang — buka lagi percakapan kapan saja dari bilah sisi. Hentikan saja untuk mengakhiri jalannya sekarang.';

  @override
  String get ideCloseKeepRunning => 'Biarkan berjalan';

  @override
  String get ideCloseShutDownMachine => 'Matikan';

  @override
  String get ideCloseEndShell => 'Akhiri shell';

  @override
  String get ideCloseStopAgent => 'Hentikan agen';

  @override
  String get rigsSettingsSubtitle =>
      'Apa yang dapat di-boot server ini, image dasar yang dibutuhkannya, dan mesin yang sedang berjalan';

  @override
  String get rigsCapabilitiesTitle => 'Server ini';

  @override
  String get rigInstallIosAutomation => 'Instal bridge otomatisasi iOS';

  @override
  String get rigInstallingIosAutomation => 'Menginstal bridge otomatisasi iOS…';

  @override
  String get rigIosAutomationInstalled =>
      'Bridge otomatisasi iOS telah diinstal';

  @override
  String get rigsImagesTitle => 'Image dasar';

  @override
  String get rigsImagesHint =>
      'Setiap rig di-boot dari salah satu image baca-saja ini. Setiap sesi menulis ke overlay sekali pakai, jadi satu rig tidak pernah mengubah titik awal rig berikutnya.';

  @override
  String get rigsRunningTitle => 'Sedang berjalan';

  @override
  String get rigsNoneRunning => 'Tidak ada mesin yang berjalan.';

  @override
  String get rigsCustomImagesTitle => 'Image kustom (ruang kerja ini)';

  @override
  String get rigsCustomImagesHint =>
      'Arahkan Terminal (VM) atau Browser (VM) ke image Anda sendiri — perluas default dengan alat yang dibutuhkan proyek, atau gunakan image kompatibel dari registry. Mesin baru menggunakannya; yang sedang berjalan tetap memakai miliknya. Lihat panduan rigs untuk persyaratan image.';

  @override
  String get rigsCustomTerminalImageLabel => 'Image Terminal (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'Image Browser (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'mis. ghcr.io/acme/dev-shell:1.2 — kosongkan untuk default';

  @override
  String get rigsCustomImageInvalid =>
      'Masukkan referensi registry seperti repo/name:tag. Path lokal dan arsip tidak diizinkan.';

  @override
  String get rigsCustomImageSaved =>
      'Tersimpan. Mesin baru di-boot dengan image ini; yang sedang berjalan tetap memakai miliknya.';

  @override
  String get rigsEgressTitle => 'Egress browser (ruang kerja ini)';

  @override
  String get rigsEgressHint =>
      'Host tambahan yang boleh dijangkau browser terkunci — satu per baris: host persis (api.example.com) atau wildcard subdomainnya (*.example.com). Situs produk tetap diizinkan. Mesin baru memakai daftar ini; yang sedang berjalan tetap memakai yang dipakai saat boot.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\" bukan entri host yang valid.';
  }

  @override
  String get rigsEgressSaved =>
      'Tersimpan. Mesin browser baru mengizinkan host ini; yang sedang berjalan tetap memakai miliknya.';

  @override
  String get rigImageInstalled => 'Terpasang';

  @override
  String get rigImageNotDownloaded => 'Belum diunduh';

  @override
  String get rigImageNotPublished => 'Belum dipublikasikan';

  @override
  String get rigImageNotPublishedHint =>
      'Belum ada image yang dipublikasikan, jadi tidak ada yang dapat diunduh. Impor image disk yang kompatibel untuk mengaktifkannya.';

  @override
  String get rigImageDownload => 'Unduh';

  @override
  String get rigImageDownloading => 'Mengunduh…';

  @override
  String get rigImageImport => 'Impor';

  @override
  String get rigImageImportMessage =>
      'Path ke image disk qcow2 di sistem berkas server. Disalin ke penyimpanan image, jadi berkasnya boleh dipindah setelahnya.';

  @override
  String get rigConnectingStream => 'Menghubungkan ke rig';

  @override
  String get rigStreamNotAllowed => 'Anda tidak memiliki akses ke rig ini.';

  @override
  String get rigStreamNotRunning => 'Rig ini sudah tidak berjalan.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Tampilan langsung memerlukan ffmpeg di host ini. Pasang ffmpeg lalu buka ulang tab.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Tampilan langsung memerlukan Perekaman Layar. Berikan izin ke Control Center di Pengaturan Sistem lalu buka kembali tab.';

  @override
  String get rigStreamEnded => 'Tampilan langsung berakhir.';

  @override
  String get rigStreamFailed => 'Tampilan langsung tidak dapat dibuka.';

  @override
  String get rigStreamDisconnected => 'Tidak terhubung ke server.';

  @override
  String rigDropSendingOne(String name) {
    return 'Menyalin \"$name\" ke mesin…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Menyalin $count file ke mesin…';
  }

  @override
  String get rigTerminalDropSending => 'Menyalin ke mesin…';

  @override
  String get rigTerminalPasteImage => 'Gambar yang ditempel disimpan di mesin';

  @override
  String get rigPortsTitle => 'Port yang diteruskan';

  @override
  String get rigPortsTooltip => 'Port yang terbuka di dalam mesin ini';

  @override
  String get rigPortsEmpty =>
      'Belum ada yang mendengarkan. Jalankan server di terminal — server pengembangan di port 3000 akan muncul di sini.';

  @override
  String get rigPortsAdd => 'Tambah port';

  @override
  String get rigPortsAddHint => 'Port tamu yang akan diteruskan (mis. 3000)';

  @override
  String get rigPortsAutoForward => 'Teruskan port otomatis';

  @override
  String get rigPortsCopyUrl => 'Salin URL lokal';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'Disalin $url';
  }

  @override
  String get rigPortsStopForward => 'Hentikan penerusan';

  @override
  String get rigPortsExposeLan => 'Bagikan di jaringan lokal';

  @override
  String get rigPortsLanPrivate => 'Hanya lokal';

  @override
  String get rigPortsLanShared => 'Di jaringan';

  @override
  String get rigPortsSetDomain => 'Atur domain browser (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domain untuk Browser (VM), mis. myapp.test — dapat diakses di sana, bukan di host';

  @override
  String get rigPortsProcessUnknown => 'proses tidak dikenal';

  @override
  String get rigPortsInactive => 'tidak mendengarkan';

  @override
  String get rigPortsTooltipHost => 'Port yang terbuka di terminal ini';

  @override
  String get rigPortsEmptyHost =>
      'Belum ada yang mendengarkan di terminal ini. Mulai server dan ia muncul di sini.';

  @override
  String get rigPortsAddHintHost => 'Port yang dipetakan (mis. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Port lokal (opsional)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port di browser (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'browser (VM) tidak terpasang';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port di Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android tidak terpasang';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count image dasar masih perlu diunduh',
      one: '1 image dasar masih perlu diunduh',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Izinkan';

  @override
  String get guardrailDecisionPrompt => 'Tanyakan dulu';

  @override
  String get guardrailDecisionDeny => 'Tolak';

  @override
  String get guardrailSourceThisScope => 'Cakupan ini';

  @override
  String get guardrailSourceDefault => 'Default bawaan';

  @override
  String get guardrailSourcePreset => 'Preset mode';

  @override
  String get guardrailSourceInherited => 'Diwariskan';

  @override
  String get guardrailClearToInherited => 'Kembalikan ke diwariskan';

  @override
  String get guardrailWhatIf => 'Bagaimana jika?';

  @override
  String get guardrailWhatIfDescription =>
      'Lihat bagaimana aturan saat ini akan menyelesaikan suatu aksi, dengan logika yang sama yang dipakai agen.';

  @override
  String get guardrailProbeActionLabel => 'Aksi';

  @override
  String get guardrailProbeCommandLabel => 'Perintah (opsional)';

  @override
  String get guardrailProbeCommandHint => 'mis. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Ruang (opsional)';

  @override
  String get guardrailProbeNone => 'Tidak ada';

  @override
  String get guardrailProbeModeLabel => 'Mode';

  @override
  String get guardrailProbeResult => 'Hasil';

  @override
  String get guardrailProbeSource => 'Sumber:';

  @override
  String get guardrailAdapterHarness => 'Harness bawaan';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'biaya';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount didelegasikan';
  }

  @override
  String get obsStatDuration => 'durasi';

  @override
  String get obsStatTokens => 'token';

  @override
  String get obsStatTools => 'alat';

  @override
  String get openAgentActivity => 'Buka aktivitas';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get serverConnection => 'Koneksi server';

  @override
  String get serverModeLocal => 'Jalankan di aplikasi ini';

  @override
  String get serverModeLocalDescription =>
      'Control Center menjalankan servernya sendiri di mesin ini dan mengelola data Anda secara lokal.';

  @override
  String get serverRemoteUrl => 'URL server';

  @override
  String get serverRemoteDeviceId => 'ID perangkat';

  @override
  String get serverRemotePairingKey => 'Kunci pairing';

  @override
  String get serverRemotePairingKeyHint =>
      'Tempel kunci pairing dari server jarak jauh';

  @override
  String get serverSetupInviteCode => 'Kode undangan';

  @override
  String get serverSetupInviteCodeHint =>
      'Tempel kode undangan sekali pakai (kosongkan untuk memakai kunci pairing)';

  @override
  String get serverDiscoveryTooltip => 'Temukan server di jaringan Anda';

  @override
  String get serverDiscoveryTitle => 'Server di jaringan Anda';

  @override
  String get serverDiscoverySearching => 'Mencari server…';

  @override
  String get serverDiscoveryEmpty =>
      'Tidak ada server ditemukan. Pastikan server sedang berjalan dan perangkat ini dapat menjangkaunya, lalu cari lagi.';

  @override
  String get serverDiscoveryRefresh => 'Cari lagi';

  @override
  String get serverListActive => 'Aktif';

  @override
  String get serverListSwitch => 'Alihkan';

  @override
  String get serverListAddTitle => 'Tambah server';

  @override
  String get serverListRemoveActiveHint =>
      'Alihkan ke server lain sebelum menghapus yang ini.';

  @override
  String get serverSwitchFailedTitle => 'Tidak dapat mengalihkan server';

  @override
  String get serverListInsecureBadge => 'Tidak aman';

  @override
  String get connectionPathLocal => 'Lokal';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Mematikan';

  @override
  String get shutdownSubtitle => 'Menutup server lokal';

  @override
  String get shutdownServiceApprovals => 'Persetujuan';

  @override
  String get shutdownServiceBackgroundJobs => 'Pekerjaan latar belakang';

  @override
  String get shutdownServiceScheduler => 'Penjadwal pekerjaan';

  @override
  String get shutdownServiceCalendar => 'Sinkronisasi kalender';

  @override
  String get shutdownServiceWeather => 'Cuaca';

  @override
  String get shutdownServiceSoundscape => 'Soundscape';

  @override
  String get shutdownServiceMeetings => 'Rapat';

  @override
  String get shutdownServiceVoiceModels => 'Model suara';

  @override
  String get shutdownServiceNetworking => 'Jaringan';

  @override
  String get shutdownServicePresence => 'Kehadiran';

  @override
  String get shutdownServiceDataSync => 'Sinkronisasi data';

  @override
  String get shutdownServiceDeviceRelay => 'Relay perangkat';

  @override
  String get shutdownServiceMcpConnections => 'Koneksi MCP';

  @override
  String get shutdownServiceCodeEditors => 'Editor kode';

  @override
  String get serverSharingTitle => 'Bagikan server ini';

  @override
  String get serverSharingDescription =>
      'Buat server ini dapat dijangkau dari perangkat Anda yang lain. Tidak ada yang diekspos secara publik kecuali Anda mengaktifkan tunnel di bawah. Undangan pairing menyertakan alamat server saat ini secara otomatis — buat di pengaturan ruang kerja.';

  @override
  String get serverSharingUnavailable =>
      'Kontrol berbagi tidak tersedia di server ini.';

  @override
  String get serverSharingMdnsLabel => 'Penemuan LAN';

  @override
  String get serverSharingMdnsOn =>
      'Mengiklankan server ini di jaringan lokal Anda (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Tidak mengiklankan di jaringan lokal Anda (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunnel';

  @override
  String get serverSharingTunnelHelper =>
      'Mengaktifkan tunnel membuat server ini dapat dijangkau dari internet. Paparan publik bersifat opt-in dan nonaktif secara default.';

  @override
  String get serverSharingProviderOff => 'Nonaktif';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'URL publik';

  @override
  String get serverSharingTunnelStarting => 'Memulai tunnel…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Kesalahan tunnel: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Tunnel sudah aktif. Akses lewat hostname DNS yang dikonfigurasi.';

  @override
  String get serverSharingRelayLabel => 'Relay';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Relay bulan ini: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Sesi relay aktif: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'Gagal memperbarui berbagi';

  @override
  String get pairNewClient => 'Pasangkan klien baru';

  @override
  String get pairClientNameHint => 'Beri label klien ini (mis. Laptop kerja)';

  @override
  String get pairClientTypeWeb => 'Peramban web';

  @override
  String get pairClientTypeDesktop => 'Aplikasi desktop';

  @override
  String get pairClientTypePhone => 'Ponsel';

  @override
  String get pairAction => 'Pasangkan';

  @override
  String get revoke => 'Cabut';

  @override
  String get pairCredentialsIntro =>
      'Hubungkan klien baru dengan detail ini, atau buka tautannya di klien tersebut.';

  @override
  String get pairLinkLabel => 'Tautan';

  @override
  String get pairScanQr =>
      'Pindai kode QR ini dengan kamera ponsel untuk memasangkannya.';

  @override
  String get pairServerUnreachableTitle => 'Tidak dapat dijangkau';

  @override
  String get pairServerUnreachable =>
      'Perangkat lain tidak dapat menjangkau server ini secara langsung, jadi klien baru tidak dapat terhubung. Atur URL publik server untuk memasangkan klien lain.';

  @override
  String get serverSetupRunLocal => 'Jalankan di aplikasi ini';

  @override
  String get serverSetupConnect => 'Hubungkan';

  @override
  String get serverSetupInvalidUrl =>
      'Masukkan URL server ws:// atau wss:// yang valid.';

  @override
  String get serverSetupCouldNotConnect => 'Tidak dapat terhubung';

  @override
  String get serverSetupErrorUnreachable =>
      'Tidak dapat menjangkau server. Pastikan server berjalan dan perangkat ini dapat menjangkaunya (jaringan yang sama atau relay).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Identitas server tidak cocok dengan yang tersimpan di perangkat ini. Jika server diinstal ulang atau direset, hapus server tersimpan lalu pasangkan lagi.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Server menolak perangkat ini. Pastikan kunci pemasangan dan ID perangkat cocok dengan yang dikeluarkan server.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Kode undangan tidak valid atau sudah kedaluwarsa. Minta yang baru.';

  @override
  String get serverSetupErrorGeneric =>
      'Terjadi kesalahan saat menghubungkan. Perluas detail teknis di bawah untuk informasi selengkapnya.';

  @override
  String get serverSetupErrorDetails => 'Detail teknis';

  @override
  String get serverActivityTitle => 'Aktivitas server';

  @override
  String get serverActivityStarting => 'Memulai server lokal…';

  @override
  String get serverActivityConnecting => 'Menghubungkan ke server…';

  @override
  String get serverActivityStartFailed => 'Server tidak dapat dimulai';

  @override
  String get serverActivityDownloadFailed => 'Unduhan gagal';

  @override
  String get serverActivityStatusUnavailable =>
      'Tidak dapat membaca status model';

  @override
  String get serverActivityPreparingModel => 'Menyiapkan model…';

  @override
  String get serverActivityPortInUse =>
      'Port server sudah digunakan. Hentikan proses lain atau pilih port berbeda di server.';

  @override
  String get serverActivityStartFailedHint =>
      'Periksa detail teknis, lalu coba lagi dari pengaturan server.';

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
  String get calendarCollapseAllDay => 'Ciutkan acara sepanjang hari';

  @override
  String get calendarExpandAllDay => 'Bentangkan acara sepanjang hari';

  @override
  String get calendarViewMonth => 'Bulan';

  @override
  String get calendarViewWeek => 'Minggu';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Hubungkan Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Sinkronkan Google Calendar untuk melihat acara di sini dan mendapat peringatan sebelum rapat dimulai.';

  @override
  String get calendarDisconnect => 'Putuskan';

  @override
  String get calendarReconnect => 'Hubungkan ulang';

  @override
  String get calendarEmptyNoEvents => 'Tidak ada acara di rentang ini';

  @override
  String get calendarJoinMeet => 'Gabung rapat';

  @override
  String get calendarJoinAndRecord => 'Gabung dan rekam';

  @override
  String get calendarRecordFailed => 'Tidak dapat memulai rekaman';

  @override
  String get calendarFromCalendar => 'Dari kalender';

  @override
  String get calendarLinkedMeeting => 'Rapat tertaut';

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
  String get calendarNextPeriod => 'Berikutnya';

  @override
  String calendarLastSynced(String time) {
    return 'Disinkronkan $time';
  }

  @override
  String get calendarNeverSynced => 'Belum disinkronkan';

  @override
  String get calendarSyncing => 'Menyinkronkan…';

  @override
  String get calendarViewDay => 'Hari';

  @override
  String get calendarShow => 'Tampilkan';

  @override
  String get calendarHide => 'Sembunyikan';

  @override
  String get calendarRsvpGoing => 'Hadir?';

  @override
  String get calendarRsvpYes => 'Ya';

  @override
  String get calendarRsvpNo => 'Tidak';

  @override
  String get calendarRsvpMaybe => 'Mungkin';

  @override
  String get calendarRsvpFailed => 'Tidak dapat memperbarui respons Anda';

  @override
  String get calendarNewEvent => 'Acara baru';

  @override
  String get calendarComposerTitleHint => 'Tambahkan judul';

  @override
  String get calendarComposerStarts => 'Mulai';

  @override
  String get calendarComposerEnds => 'Selesai';

  @override
  String get calendarComposerDate => 'Tanggal';

  @override
  String get calendarComposerEndDate => 'Hari terakhir';

  @override
  String get calendarComposerGuestsHint => 'Tambahkan tamu lewat email';

  @override
  String get calendarComposerMeet => 'Tambahkan tautan Google Meet';

  @override
  String get calendarComposerLocationHint => 'Tambahkan lokasi';

  @override
  String get calendarComposerDescriptionHint => 'Tambahkan deskripsi';

  @override
  String get calendarComposerCalendar => 'Kalender';

  @override
  String get calendarComposerTitleRequired =>
      'Tambahkan judul untuk menyimpan acara';

  @override
  String get calendarComposerInvalidGuests =>
      'Salah satu email tamu tidak valid';

  @override
  String get calendarComposerEndBeforeStart =>
      'Acara harus berakhir setelah dimulai';

  @override
  String get calendarComposerSaveFailed =>
      'Tidak dapat membuat acara. Coba lagi.';

  @override
  String get calendarComposerGuestsNotified =>
      'Tamu akan menerima undangan email dari Google.';

  @override
  String get calendarDeleteEvent => 'Hapus acara';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Hapus “$title”?';
  }

  @override
  String get calendarDeleteConfirmBody =>
      'Acara akan dihapus dari Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Acara akan dihapus dari Google Calendar, dan setiap tamu akan diberi tahu bahwa acara dibatalkan.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Acara hanya dihapus dari kalender Anda. Penyelenggara dan tamu lain tetap memilikinya.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Hanya kejadian ini yang dihapus; sisa rangkaian tetap ada.';

  @override
  String get calendarDeleteFailed => 'Tidak dapat menghapus acara. Coba lagi.';

  @override
  String get calendarMoveFailed =>
      'Tidak dapat memindahkan acara. Acara kembali ke posisi semula.';

  @override
  String get activityCreatedCalendarEvent => 'Membuat acara kalender';

  @override
  String get activityMovedCalendarEvent => 'Memindahkan acara kalender';

  @override
  String get activityDeletedCalendarEvent => 'Menghapus acara kalender';

  @override
  String get calendarAddAccount => 'Tambah akun kalender';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Hubungkan akun Google untuk menyinkronkan acara ke ruang kerja ini. Kalender ini milik Anda di sini.';

  @override
  String get calendarSyncNow => 'Sinkronkan sekarang';

  @override
  String get calendarNoWorkspace =>
      'Pilih ruang kerja untuk melihat kalendernya';

  @override
  String get notificationMeetingStartsSoon => 'Rapat segera dimulai';

  @override
  String get notifyMeetingStartsSoon => 'Saat rapat kalender hampir dimulai';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Kalender terputus';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Hubungkan ulang $email untuk melanjutkan sinkronisasi';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Hubungkan ulang kalender Anda untuk melanjutkan sinkronisasi';

  @override
  String get notifyCalendarAuthExpired =>
      'Saat akun kalender perlu dihubungkan ulang';

  @override
  String get notificationRigStatusChanged => 'Pembaruan enclosure';

  @override
  String get notifyRigStatusChanged =>
      'Saat enclosure diambil alih, diklaim kembali, atau gagal';

  @override
  String get notificationRigTakenOver => 'Enclosure diambil alih';

  @override
  String get notificationRigTakenOverBody =>
      'Seseorang mengendalikan mesin; agen dapat menonton tetapi tidak dapat bertindak.';

  @override
  String get notificationRigReleased => 'Kontrol enclosure dilepas';

  @override
  String get notificationRigReleasedBody => 'Agen kembali mengendalikan mesin.';

  @override
  String get notificationRigReclaimed => 'Enclosure diklaim kembali';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Mesin menganggur, jadi ditutup untuk membebaskan memori.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Batas waktunya tercapai dan ditutup.';

  @override
  String get notificationRigFailed => 'Enclosure gagal';

  @override
  String get notificationRigFailedBody =>
      'Hypervisor di bawahnya mati. Buka kembali mesin untuk melanjutkan.';

  @override
  String get calendarAlertLeadTime => 'Waktu jeda peringatan';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Berapa lama sebelum rapat Anda diberi peringatan';

  @override
  String calendarConnectedAs(String email) {
    return 'Terhubung sebagai $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count tamu';
  }

  @override
  String get calendarEventLabel => 'Acara';

  @override
  String get calendarRecurring => 'Acara berulang';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Penyelenggara';

  @override
  String get calendarYou => 'Anda';

  @override
  String get calendarShowFewer => 'Tampilkan lebih sedikit';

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
    return '$count menit';
  }

  @override
  String get openInEditorPrompt => 'Buka di editor mana?';

  @override
  String openInIde(String editor) {
    return 'Buka di $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Tidak dapat membuka $editor: $error';
  }

  @override
  String get profileSearchHint => 'Cari pull request…';

  @override
  String get stopAgentRun => 'Hentikan run';

  @override
  String get stopAgentRunConfirm =>
      'Hentikan run ini? Pekerjaan yang sedang berjalan akan hilang.';

  @override
  String get inProgress => 'Sedang berjalan';

  @override
  String get drafts => 'Draf';

  @override
  String get sortOldest => 'Terlama';

  @override
  String get sortLargest => 'Terbesar';

  @override
  String get prFilterTooltip => 'Filter';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filter aktif',
      one: '1 filter aktif',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Tambah filter…';

  @override
  String get prFilterFieldHint => 'Filter…';

  @override
  String get prFilterCategoryStatus => 'Status';

  @override
  String get prFilterCategoryAuthor => 'Penulis';

  @override
  String get prFilterCategoryReviewer => 'Reviewer';

  @override
  String get prFilterCategoryContent => 'Konten';

  @override
  String get prFilterCategoryRepoOwner => 'Pemilik repositori';

  @override
  String get prFilterCategoryRepoName => 'Nama repositori';

  @override
  String get prFilterCategoryOpenedDate => 'Tanggal dibuka';

  @override
  String get prFilterCategoryUpdatedDate => 'Tanggal diperbarui';

  @override
  String get prFilterQuickToReview => 'Cepat ditinjau';

  @override
  String get prFilterClearAll => 'Hapus filter';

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
      other: '$count opsi tidak cocok dengan pull request mana pun',
      one: '1 opsi tidak cocok dengan pull request mana pun',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Judul atau isi mengandung…';

  @override
  String get prFilterNoOptions => 'Tidak ada opsi yang cocok';

  @override
  String get prFilterChipIs => 'adalah';

  @override
  String get prFilterChipIsAnyOf => 'salah satu dari';

  @override
  String get prFilterChipContains => 'mengandung';

  @override
  String get prFilterChipSince => 'sejak';

  @override
  String get prFilterAddFilterButton => 'Tambah filter';

  @override
  String prFilterClearCategory(String category) {
    return 'Hapus filter $category';
  }

  @override
  String get prFilterCurrentUser => 'Pengguna saat ini';

  @override
  String get prStatusDraft => 'Draf';

  @override
  String get prStatusOpen => 'Terbuka';

  @override
  String get prStatusInReview => 'Sedang ditinjau';

  @override
  String get prStatusChangesRequested => 'Perubahan diminta';

  @override
  String get prStatusApproved => 'Disetujui';

  @override
  String get prStatusMerged => 'Digabung';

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
  String get prDisplayOptions => 'Opsi tampilan';

  @override
  String get prDisplayGrouping => 'Pengelompokan';

  @override
  String get prDisplayOrdering => 'Urutan';

  @override
  String get prDisplayShowDrafts => 'Tampilkan draf';

  @override
  String get prDisplayMergedWindow => 'Jendela digabung';

  @override
  String get prDisplayMergedWindowDay => '1 hari terakhir';

  @override
  String get prDisplayMergedWindowWeek => '1 minggu terakhir';

  @override
  String get prDisplayMergedWindowMonth => '1 bulan terakhir';

  @override
  String get prDisplayProperties => 'Properti tampilan';

  @override
  String get prGroupingRepository => 'Repositori';

  @override
  String get prGroupingAuthor => 'Penulis';

  @override
  String get prGroupingStatus => 'Status';

  @override
  String get prGroupingNone => 'Tanpa pengelompokan';

  @override
  String get prPropertyRepository => 'Repositori';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Branch';

  @override
  String get prPropertyUpdated => 'Diperbarui';

  @override
  String get prPropertyAuthor => 'Penulis';

  @override
  String get prPropertyChecks => 'Pemeriksaan';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Komentar';

  @override
  String get keybindingOpenFilterMenu => 'Buka menu filter';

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
  String get kbMove => 'pindah';

  @override
  String get kbSearch => 'cari';

  @override
  String get kbViewed => 'dilihat';

  @override
  String get kbCollapse => 'ciutkan';

  @override
  String get appearance => 'Tampilan';

  @override
  String get appearanceSettingsDescription => 'Tema, bahasa, dan tipografi.';

  @override
  String get notificationsSettingsDescription =>
      'Pilih peristiwa agen dan ruang kerja yang memberi notifikasi.';

  @override
  String get advanced => 'Lanjutan';

  @override
  String get accounts => 'Akun';

  @override
  String get mcpServers => 'Server MCP';

  @override
  String get remoteControlAndDevices => 'Kontrol jarak jauh & perangkat';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Pasangkan ponsel dan konfigurasi server kontrol jarak jauh.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Model ucapan dan diarisasi yang dihosting server ini.';

  @override
  String get needsSetupLabel => 'Perlu disiapkan';

  @override
  String get collapseSidebar => 'Ciutkan bilah sisi';

  @override
  String get expandSidebar => 'Bentangkan bilah sisi';

  @override
  String get filterSpacesHint => 'Filter ruang';

  @override
  String noSpacesMatch(String query) {
    return 'Tidak ada ruang yang cocok dengan \"$query\"';
  }

  @override
  String get privacy => 'Privasi';

  @override
  String get sendDiffContentTitle => 'Kirim konten diff ke adapter AI';

  @override
  String get diffSharingOnSubtitle =>
      'Baris diff mentah disertakan dalam prompt agen untuk tinjauan lebih mendalam.';

  @override
  String get diffSharingOffSubtitle =>
      'Agen hanya memakai metadata terstruktur (jalur file, nomor baris, deskripsi PR); kode mentah tidak keluar dari aplikasi.';

  @override
  String get errorReportingTitle => 'Bagikan laporan crash';

  @override
  String get errorReportingOnSubtitle =>
      'Diagnostik crash, error, dan performa dikirim untuk membantu memperbaiki bug.';

  @override
  String get errorReportingOffSubtitle =>
      'Diagnostik nonaktif. Tidak ada laporan crash atau error yang dikirim.';

  @override
  String get onboardingDiagnosticsTitle => 'Bantu tingkatkan Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Kirim diagnostik crash, error, dan performa agar kami bisa memperbaiki masalah lebih cepat. Anda dapat mengubah ini kapan saja di Pengaturan → Privasi.';

  @override
  String get usageAnalyticsTitle => 'Bagikan analitik penggunaan';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Semua klien server ini mengirim peristiwa penggunaan berpseudonim (layar, tindakan, jumlah). Tidak pernah nama, isi pesan, path file, atau alamat email.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Analitik penggunaan nonaktif. Tidak ada klien server ini yang mengirim peristiwa penggunaan.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Klien server ini mengirim peristiwa penggunaan berpseudonim. Hanya operator server yang dapat mengubahnya.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Analitik penggunaan nonaktif di server ini. Hanya operator server yang dapat mengubahnya.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Kirim peristiwa penggunaan berpseudonim dari semua klien server ini agar kami tahu fitur mana yang membantu. Tidak pernah nama, isi pesan, path file, atau alamat email. Anda dapat mengubah ini kapan saja di Pengaturan → Privasi.';

  @override
  String get blocked => 'Diblokir';

  @override
  String get idle => 'Menganggur';

  @override
  String get noRunsYet => 'Belum ada run';

  @override
  String get copyPath => 'Salin jalur';

  @override
  String get copyRelativePath => 'Salin jalur relatif';

  @override
  String get nameRequired => 'Nama wajib diisi';

  @override
  String get import => 'Impor';

  @override
  String watchVideoOn(String provider) {
    return 'Tonton video di $provider';
  }

  @override
  String get branchTemplate => 'Templat nama branch';

  @override
  String get branchTemplateDescription =>
      'Pola untuk branch yang dibuat saat tiket dimulai di pohon kerja terisolasi.';

  @override
  String branchTemplatePreview(String example) {
    return 'Contoh: $example';
  }

  @override
  String get deletePipelineRun => 'Hapus run pipeline';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Hapus run \"$pipeline\" ini? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Gagal menghapus run pipeline: $error';
  }

  @override
  String get deleteTicket => 'Hapus tiket';

  @override
  String get ticketStartNeedsSpace => 'Tidak ada ruang untuk bekerja';

  @override
  String get ticketStartWithAi => 'Mulai dengan AI';

  @override
  String get ticketOpenConversation => 'Buka percakapan';

  @override
  String get ticketStartNoModelTitle => 'Belum ada model default';

  @override
  String get ticketStartNoModelBody =>
      'Memulai tiket dengan AI memakai model default ruang kerja, dan belum ada yang diatur. Pilih satu di Pengaturan, lalu mulai lagi.';

  @override
  String get ticketStartOpenModels => 'Buka pengaturan model';

  @override
  String deleteTicketConfirm(String title) {
    return 'Hapus \"$title\"? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Gagal menghapus tiket: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Hapus \"$name\"? Repositori tertaut di disk tidak diubah.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Gagal menghapus ruang kerja: $error';
  }

  @override
  String get indexCode => 'Indekskan kode';

  @override
  String get indexNoGrammars => 'Grammar kode belum terpasang';

  @override
  String get indexFailed => 'Pengindeksan gagal';

  @override
  String indexedSymbolsCount(int count) {
    return '$count simbol terindeks';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'Cara menggabungkan jika kunci output ini sudah memiliki nilai';

  @override
  String get nodeConfigTimeoutMs => 'Batas waktu (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Percobaan ulang';

  @override
  String get nodeConfigContinueOnFail => 'Lanjutkan jika langkah ini gagal';

  @override
  String get nodeConfigOutputSchema => 'Skema output (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema yang harus dipenuhi output langkah';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Hapus cadangan yang lebih lama dari (hari)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Hanya cadangan ruang kerja ini yang dihapus. Masukkan jumlah hari positif.';

  @override
  String get diffLineDisplay => 'Baris panjang di diff';

  @override
  String get diffLineDisplayDescription =>
      'Bungkus baris panjang atau geser secara horizontal';

  @override
  String get diffLineWrap => 'Bungkus';

  @override
  String get diffLineScroll => 'Geser horizontal';

  @override
  String get actions => 'Tindakan';

  @override
  String get activate => 'Aktifkan';

  @override
  String get activity => 'Aktivitas';

  @override
  String get activitySearchHint => 'Cari aktivitas';

  @override
  String get activityNoMatches =>
      'Tidak ada aktivitas yang cocok dengan filter';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end dari $total';
  }

  @override
  String get activityPreviousPage => 'Halaman sebelumnya';

  @override
  String get activityNextPage => 'Halaman berikutnya';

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
  String get activitySavedWorkspaceLogo => 'Menyimpan logo ruang kerja';

  @override
  String activityVerbCreated(String target) {
    return 'Membuat $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Memperbarui $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Menghapus $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Menambahkan $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Mengeluarkan $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Mengundang $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Mengubah $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Memulai $target';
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
  String get activityTargetAgent => 'agen';

  @override
  String get activityTargetTicket => 'tiket';

  @override
  String get activityTargetWorkspace => 'ruang kerja';

  @override
  String get activityTargetRepository => 'repositori';

  @override
  String get activityTargetMember => 'anggota';

  @override
  String get activityTargetInvite => 'undangan';

  @override
  String get activityTargetSpace => 'ruang';

  @override
  String get activityTargetMessage => 'pesan';

  @override
  String get activityTargetCache => 'cache';

  @override
  String get activityTargetFile => 'file';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'penyedia';

  @override
  String get activityTargetModel => 'model';

  @override
  String get activityTargetSkill => 'skill';

  @override
  String get activityTargetTodo => 'to-do';

  @override
  String get activityTargetMeeting => 'rapat';

  @override
  String get activityTargetProject => 'proyek';

  @override
  String get activityTargetTeam => 'tim';

  @override
  String get activityTargetDevice => 'perangkat';

  @override
  String get activityTargetPreference => 'preferensi';

  @override
  String get activityTargetBudget => 'anggaran';

  @override
  String activityVerbApproved(String target) {
    return 'Menyetujui $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Mengarsipkan $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Menugaskan $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Mencadangkan $target';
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
    return 'Melakukan commit $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Memadatkan $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Menyelesaikan $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Menghubungkan $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Melanjutkan $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Memutus $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Mendispatch $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Menguras $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Mendaftarkan $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Mengestimasi $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Mengimpor $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Menginstal $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Menghentikan $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Menandai $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Menggabungkan $target';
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
    return 'Melakukan poll $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Menyiapkan $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Memproses $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Memublikasikan $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Menyempurnakan $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Menyegarkan $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Meregistrasikan $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Mengganti nama $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Mengurutkan ulang $target';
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
    return 'Melanjutkan kembali $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Mencoba ulang $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Mengembalikan $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Meninjau $target';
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
    return 'Mengirim $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Men-stage $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Mengarahkan $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Mengajukan $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Menyinkronkan $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Mengalihkan $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Mencopot $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Membatalkan stage $target';
  }

  @override
  String get activityTargetActionPolicy => 'kebijakan tindakan';

  @override
  String get activityTargetGoalRun => 'eksekusi goal';

  @override
  String get activityTargetRunLog => 'log eksekusi';

  @override
  String get activityTargetWorkingMemory => 'memori kerja';

  @override
  String get activityTargetRoutingPolicy => 'kebijakan routing';

  @override
  String get activityTargetAutonomy => 'otonomi';

  @override
  String get activityTargetCalendar => 'kalender';

  @override
  String get activityTargetChecker => 'pemeriksa';

  @override
  String get activityTargetEditor => 'editor';

  @override
  String get activityTargetConfirmation => 'konfirmasi';

  @override
  String get activityTargetTunnel => 'tunnel';

  @override
  String get activityTargetConversation => 'percakapan';

  @override
  String get activityTargetCredentials => 'kredensial';

  @override
  String get activityTargetDictation => 'dikte';

  @override
  String get activityTargetAgentRun => 'eksekusi agen';

  @override
  String get activityTargetEvalSuite => 'suite eval';

  @override
  String get activityTargetWorker => 'worker';

  @override
  String get activityTargetWorktree => 'pohon kerja';

  @override
  String get activityTargetMcpServer => 'server MCP';

  @override
  String get activityTargetMemoryAccessGrant => 'izin akses memori';

  @override
  String get activityTargetMemoryDomain => 'domain memori';

  @override
  String get activityTargetMemoryFact => 'fakta memori';

  @override
  String get activityTargetMemoryPolicy => 'kebijakan memori';

  @override
  String get activityTargetFeed => 'feed';

  @override
  String get activityTargetNote => 'catatan';

  @override
  String get activityTargetPipelineRun => 'eksekusi pipeline';

  @override
  String get activityTargetPipelineTrigger => 'pemicu pipeline';

  @override
  String get activityTargetPlan => 'rencana';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'review';

  @override
  String get activityTargetProcess => 'proses';

  @override
  String get activityTargetProviderPolicy => 'kebijakan penyedia';

  @override
  String get activityTargetReaction => 'reaksi';

  @override
  String get activityTargetReviewSpace => 'ruang review';

  @override
  String get activityTargetReviewStudio => 'studio review';

  @override
  String get activityTargetServerData => 'data server';

  @override
  String get activityTargetSoundscape => 'soundscape';

  @override
  String get activityTargetSession => 'sesi';

  @override
  String get activityTargetTerminal => 'terminal';

  @override
  String get activityTargetTicketLink => 'tautan tiket';

  @override
  String get activityTargetTicketSync => 'sinkronisasi tiket';

  @override
  String get activityTargetProfile => 'profil';

  @override
  String get activityTargetVoiceProfile => 'profil suara';

  @override
  String get activityTargetWeather => 'prakiraan cuaca';

  @override
  String get activityTargetWorkProduct => 'produk kerja';

  @override
  String get activityChangedMemberRole => 'Mengubah peran anggota';

  @override
  String get activityChangedMemberRepoAccess =>
      'Mengubah akses repositori anggota';

  @override
  String get activityRefreshedWeather => 'Menyegarkan prakiraan cuaca';

  @override
  String get activitySetWeatherLocation => 'Mengatur lokasi cuaca';

  @override
  String get activityClearedWeatherLocation => 'Menghapus lokasi cuaca';

  @override
  String get activityMarkedAllArticlesRead =>
      'Menandai semua artikel sebagai sudah dibaca';

  @override
  String get activityMarkedArticleRead =>
      'Menandai artikel sebagai sudah dibaca';

  @override
  String get activityUpdatedSavedArticle => 'Memperbarui artikel tersimpan';

  @override
  String get activityTookOverSession => 'Mengambil alih sesi';

  @override
  String get activityHandedBackSession => 'Mengembalikan sesi';

  @override
  String get activityCommittedAndPushed => 'Melakukan commit dan push';

  @override
  String get activityBackedUpServer => 'Mencadangkan data server';

  @override
  String get activityRespondedToInvitation => 'Merespons undangan acara';

  @override
  String get activityDisconnectedCalendar => 'Memutuskan kalender';

  @override
  String get activityMarkedFileViewed => 'Menandai file sebagai sudah dilihat';

  @override
  String get activityRespondedToApproval => 'Merespons permintaan persetujuan';

  @override
  String get activityChangedTunnel => 'Mengubah pengaturan tunnel';

  @override
  String get activitySentMessageToAgent => 'Mengirim pesan ke agen';

  @override
  String get activityOpenedReviewSpace => 'Membuka ruang tinjauan';

  @override
  String get activityOpenedStandingConversation => 'Membuka percakapan tetap';

  @override
  String get activityStartedRecording => 'Memulai rekaman';

  @override
  String get activityStoppedRecording => 'Menghentikan rekaman';

  @override
  String get activityToggledMcpServer => 'Mengalihkan server MCP';

  @override
  String get activitySavedApiKey => 'Menyimpan kunci API';

  @override
  String get activityRemovedProviderCredential =>
      'Menghapus kredensial penyedia';

  @override
  String get activityUpdatedLinkedRepos => 'Memperbarui repositori tertaut';

  @override
  String get activityUnlinkedRepo => 'Melepas tautan repositori';

  @override
  String get activityUpdatedActionItem => 'Memperbarui item tindakan';

  @override
  String get activityAdoptedFirstModelPick =>
      'Memilih model yang menjadi default ruang kerja';

  @override
  String adRulesCount(int count) {
    return '$count aturan iklan';
  }

  @override
  String get adapter => 'Adapter';

  @override
  String get adapters => 'Adapter';

  @override
  String get adaptersAutoDetected =>
      'Runner agen yang terdeteksi otomatis di mesin ini. Instal alat CLI yang belum ada untuk mengaktifkan runner tambahan.';

  @override
  String get add => 'Tambah';

  @override
  String get addAComment => 'Tambah komentar';

  @override
  String get addAReaction => 'Tambah reaksi';

  @override
  String get addASuggestion => 'Tambah saran';

  @override
  String get addEmoji => 'Tambah emoji';

  @override
  String get addFeed => 'Tambah feed';

  @override
  String get addressBarHint => 'Masukkan URL';

  @override
  String get addFromFile => 'Tambah dari file';

  @override
  String get addGif => 'Tambah GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Tambahkan checkout lokal untuk mulai menargetkannya dari ruang kerja ini.';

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
      'Telusuri folder di mesin yang menjalankan server dan pilih checkout git yang akan didaftarkan.';

  @override
  String get selectThisFolder => 'Pilih folder ini';

  @override
  String get deselectThisFolder => 'Batalkan pilihan folder ini';

  @override
  String get goUp => 'Naik';

  @override
  String get noSubfoldersHere => 'Tidak ada subfolder di sini';

  @override
  String get notAGitRepository => 'Folder ini bukan repositori git.';

  @override
  String get addToken => 'Tambah token';

  @override
  String get addWorkspace => 'Tambah ruang kerja';

  @override
  String get addWorkspaceEllipsis => 'Tambah ruang kerja…';

  @override
  String get added => 'Ditambahkan';

  @override
  String get addingEllipsis => 'Menambahkan…';

  @override
  String get agent => 'Agen';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count percakapan',
      one: '1 percakapan',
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
  String get conversationShowChildren => 'Tampilkan percakapan anak';

  @override
  String get conversationHideChildren => 'Sembunyikan percakapan anak';

  @override
  String conversationTreeMenu(String title) {
    return 'Opsi untuk $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Buka $parent';
  }

  @override
  String get childConversationParent => 'Percakapan induk';

  @override
  String get childConversationClose => 'Tutup';

  @override
  String get childConversationTask => 'Tugas';

  @override
  String get agentName => 'Nama agen';

  @override
  String get agents => 'Agen';

  @override
  String get usersMentionSection => 'Orang';

  @override
  String get ticketsMentionSection => 'Tiket';

  @override
  String get pullRequestsMentionSection => 'Pull request';

  @override
  String get meetingsMentionSection => 'Rapat';

  @override
  String get entityRefTicketFallback => 'Tiket';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Rapat';

  @override
  String get aiReview => 'Tinjauan AI';

  @override
  String get all => 'Semua';

  @override
  String get allCommits => 'Semua commit';

  @override
  String get allSources => 'Semua sumber';

  @override
  String get allow => 'Izinkan';

  @override
  String get apiKeys => 'Kunci API';

  @override
  String get appFont => 'Font aplikasi';

  @override
  String get appLogLevelDebugDescription =>
      'Menambahkan jejak terperinci — untuk pengembangan.';

  @override
  String get appLogLevelDebugLabel => 'Debug';

  @override
  String get appLogLevelErrorDescription =>
      'Hanya error dan exception yang tidak terduga.';

  @override
  String get appLogLevelErrorLabel => 'Error';

  @override
  String get appLogLevelInfoDescription =>
      'Menambahkan pesan siklus hidup dan status.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription =>
      'Tidak ada output konsol sama sekali.';

  @override
  String get appLogLevelNoneLabel => 'Tidak ada';

  @override
  String get appLogLevelVerboseDescription =>
      'Semuanya. Sangat ramai — hanya untuk debugging.';

  @override
  String get appLogLevelVerboseLabel => 'Verbose';

  @override
  String get appLogLevelWarningDescription =>
      'Menambahkan peringatan dan masalah yang dapat dipulihkan.';

  @override
  String get appLogLevelWarningLabel => 'Peringatan';

  @override
  String get appearanceLanguage => 'Tampilan & bahasa';

  @override
  String get apply => 'Terapkan';

  @override
  String get approve => 'Setujui';

  @override
  String get quickApprovePullRequest => 'Setujui pull request ini';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Perlu persetujuan';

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
  String get approved => 'Disetujui';

  @override
  String get articleNoun => 'Artikel';

  @override
  String get articlesSubscribed => 'Artikel dari feed yang Anda langgan.';

  @override
  String get askAi => 'Tanya AI';

  @override
  String get askAiReviewDescription => 'Minta AI meninjau PR ini';

  @override
  String get assignees => 'Penerima tugas';

  @override
  String get attachImage => 'Lampirkan gambar';

  @override
  String get audioInput => 'Input audio';

  @override
  String get audioOutput => 'Output audio';

  @override
  String get authenticationToken => 'Token autentikasi';

  @override
  String get autoRecommended => 'Otomatis (disarankan)';

  @override
  String get available => 'Tersedia';

  @override
  String get back => 'Kembali';

  @override
  String get backLabel => 'Kembali';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers => 'Blokir iklan, pelacak & banner cookie';

  @override
  String get blocking => 'Memblokir';

  @override
  String get bookmarkLabel => 'Markah';

  @override
  String get briefDescription => 'Deskripsi singkat';

  @override
  String get bugLabel => 'Bug';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Default bawaan — tidak pernah diperbarui';

  @override
  String get cancel => 'Batal';

  @override
  String get cancelEdit => 'Batalkan pengeditan';

  @override
  String get categoryNavigation => 'Navigasi';

  @override
  String get change => 'Ubah';

  @override
  String get changesRequested => 'Perubahan diminta';

  @override
  String get spacesMentionSection => 'Spaces';

  @override
  String get checkForUpdates => 'Periksa pembaruan';

  @override
  String get checking => 'Memeriksa';

  @override
  String get checkingEllipsis => 'Memeriksa…';

  @override
  String get chooseAppFont => 'Pilih font aplikasi';

  @override
  String get chooseCodeFont => 'Pilih font kode';

  @override
  String get clear => 'Hapus';

  @override
  String get clickToRetry => 'Klik untuk mencoba lagi';

  @override
  String get close => 'Tutup';

  @override
  String get closeEsc => 'Tutup (Esc)';

  @override
  String get closeReader => 'Tutup pembaca';

  @override
  String get closed => 'Ditutup';

  @override
  String get codeFont => 'Font kode';

  @override
  String get codeFontLigatures => 'Ligatur font kode';

  @override
  String get codeFontLigaturesDescription =>
      'Render ligatur pemrograman (=>, !=, ->) sebagai glif gabungan di kode dan diff';

  @override
  String get markdownTabSize => 'Ukuran tab';

  @override
  String get markdownTabSizeDescription =>
      'Jumlah spasi yang diindentasi tombol Tab saat menulis Markdown';

  @override
  String get collapse => 'Ciutkan';

  @override
  String get commandPalette => 'Palet perintah';

  @override
  String get commandPaletteOrgMembers => 'Anggota organisasi';

  @override
  String get commandPaletteBrowseTeam => 'Jelajahi tim';

  @override
  String get commandPaletteBrowseTeamDesc => 'Lihat semua anggota organisasi';

  @override
  String get compactDone =>
      'Percakapan dipadatkan. Riwayat sebelumnya digabung ke dalam ringkasan.';

  @override
  String get compactNothing =>
      'Belum ada yang dapat dipadatkan. Percakapan masih singkat.';

  @override
  String get compactBusy =>
      'Agen masih bekerja. Padatkan setelah giliran selesai.';

  @override
  String get compactUnavailable => 'Pemadatan tidak tersedia di server ini.';

  @override
  String get commandsMentionSection => 'Perintah';

  @override
  String get comment => 'Komentar';

  @override
  String get commentOnThisFile => 'Komentari file ini';

  @override
  String get commented => 'Dikomentari';

  @override
  String get commits => 'Commit';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Menampilkan $loaded dari $total commit terbaru';
  }

  @override
  String get prCloneProgressCloningTitle => 'Mengkloning repositori';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'PR ini mengubah $fileCount file, yang melebihi batas API GitHub. Mengkloning repositori secara lokal…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'PR ini melebihi batas file API GitHub. Mengkloning repositori secara lokal…';

  @override
  String get prCloneProgressFetchingTitle => 'Mengambil ref PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Mengambil cabang dasar dan ref head PR…';

  @override
  String get prCloneProgressComputingTitle => 'Menghitung diff';

  @override
  String get prCloneProgressComputingSubtitle =>
      'Menjalankan git diff secara lokal…';

  @override
  String get prCloneProgressErrorTitle => 'Gagal memuat diff';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Terjadi error saat mengkloning atau menghitung diff. Coba muat ulang.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Masih bekerja… $elapsed berlalu';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Keyakinan: $percent%';
  }

  @override
  String get configuredLabel => 'Terkonfigurasi.';

  @override
  String get confirmedBy => 'Dikonfirmasi oleh';

  @override
  String get consensus => 'Konsensus';

  @override
  String get contentHint => 'Yang harus diingat';

  @override
  String get contentLabel => 'Konten';

  @override
  String get contentMarkdown => 'Konten (Markdown)';

  @override
  String get continueLabel => 'Lanjutkan';

  @override
  String get conversationMode => 'Mode';

  @override
  String cookieRulesCount(int count) {
    return '$count aturan cookie';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Ketik $value untuk mengonfirmasi.';
  }

  @override
  String get copied => 'Disalin!';

  @override
  String get copy => 'Salin';

  @override
  String get copyAddress => 'Salin alamat';

  @override
  String get copyBaseBranchTooltip => 'Salin nama cabang dasar';

  @override
  String get copyHeadBranchTooltip => 'Salin nama cabang head';

  @override
  String couldNotListDevices(String error) {
    return 'Tidak dapat menampilkan daftar perangkat: $error';
  }

  @override
  String get create => 'Buat';

  @override
  String get createOrSelectWorkspace =>
      'Buat atau pilih ruang kerja sebelum menambahkan repositori.';

  @override
  String get createPullRequest => 'Buat pull request';

  @override
  String get createdByMe => 'Dibuat oleh saya';

  @override
  String get currentParticipants => 'Peserta saat ini';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lalu',
      one: '1 hari lalu',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Nonaktifkan';

  @override
  String get delete => 'Hapus';

  @override
  String get deleteSpace => 'Hapus ruang';

  @override
  String deleteConfirmName(String name) {
    return 'Hapus \"$name\"?';
  }

  @override
  String get deleteFact => 'Hapus fakta';

  @override
  String get deleteFeedBody =>
      'Ini menghapus feed dan semua artikel yang di-cache. Artikel yang di-bookmark dari feed ini juga akan dihapus.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Hapus \"$name\"?';
  }

  @override
  String get deletePolicy => 'Hapus kebijakan';

  @override
  String get deletePolicyConfirm =>
      'Hapus kebijakan ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Hapus \"$topic\"? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get deleteWorkspace => 'Hapus ruang kerja';

  @override
  String get deny => 'Tolak';

  @override
  String get detailsLabel => 'Detail';

  @override
  String get descriptionLabel => 'Deskripsi';

  @override
  String detectedBackend(String label) {
    return 'Terdeteksi: $label';
  }

  @override
  String get detectedRunners => 'Runner terdeteksi';

  @override
  String get detectingInputDevices => 'Mendeteksi perangkat input…';

  @override
  String detectionFailed(String error) {
    return 'Deteksi gagal: $error';
  }

  @override
  String get disabled => 'Nonaktif';

  @override
  String get discover => 'Jelajahi';

  @override
  String get dismissed => 'Diabaikan';

  @override
  String get domainHint => 'mis. api-performance';

  @override
  String get domainLabel => 'Domain';

  @override
  String get download => 'Unduh';

  @override
  String get downloadingLabel => 'Mengunduh';

  @override
  String downloadingModel(int pct) {
    return 'Mengunduh model… $pct%';
  }

  @override
  String get draft => 'Draf';

  @override
  String get draftLabel => 'Draf';

  @override
  String get edit => 'Edit';

  @override
  String get edited => 'diedit';

  @override
  String get editMessage => 'Edit pesan';

  @override
  String get revertToThere => 'Kembalikan ke sana';

  @override
  String get sendAsNewMessage => 'Kirim sebagai pesan baru';

  @override
  String get editMessageChoiceBody =>
      'Mengembalikan menyembunyikan pesan setelah ini dan mengembalikan berkas agen. Anda bisa membatalkannya. Mengirim sebagai pesan baru membiarkan percakapan tetap seperti semula.';

  @override
  String get deleteMessage => 'Hapus pesan';

  @override
  String get deleteMessageConfirm =>
      'Hapus pesan ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get messageDeleted => 'Pesan dihapus';

  @override
  String get searchInConversation => 'Cari dalam percakapan';

  @override
  String get searchMessagesHint => 'Cari pesan…';

  @override
  String get noMessagesFound => 'Tidak ada pesan yang ditemukan';

  @override
  String get editFact => 'Edit fakta';

  @override
  String get editPolicy => 'Edit kebijakan';

  @override
  String get editSuggestedCodeHint => 'Edit kode yang disarankan…';

  @override
  String get editSuggestion => 'Saran edit';

  @override
  String get egArchitect => 'mis. architect';

  @override
  String get egControlCenter => 'mis. control-center';

  @override
  String get egPlatform => 'mis. Platform';

  @override
  String get egSamuelAlev => 'mis. SamuelAlev';

  @override
  String get egTheVerge => 'mis. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Instalasi gagal: $error';
  }

  @override
  String get embeddingInstalled =>
      'Model embedding lokal terpasang. Pencarian hibrid diaktifkan.';

  @override
  String get embeddingModel => 'Model embedding (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Belum terpasang. Pencarian memakai kata kunci saja sampai diaktifkan.';

  @override
  String get embeddingRedownloadBody =>
      'File model yang ada akan dihapus dan diunduh ulang. Pencarian semantik tidak tersedia sampai unduhan selesai.';

  @override
  String get embeddingRemoveBody =>
      'Pencarian semantik akan dinonaktifkan sampai Anda memasangnya lagi. Anda dapat memasangnya kapan saja.';

  @override
  String get speakerDiarization => 'Diarisasi pembicara';

  @override
  String get diarizationModel => 'Model diarisasi';

  @override
  String get diarizationInstalled =>
      'Terpasang — menamai masing-masing pembicara di transkrip rapat';

  @override
  String get diarizationNotInstalled =>
      'Belum terpasang — pembicara rapat tidak akan dipisahkan';

  @override
  String diarizationInstallFailed(String error) {
    return 'Instalasi gagal: $error';
  }

  @override
  String get redownloadDiarizationModel => 'Unduh ulang model diarisasi';

  @override
  String get diarizationRedownloadBody =>
      'Ini menghapus model diarisasi saat ini dan mengunduhnya lagi.';

  @override
  String get removeDiarizationModel => 'Hapus model diarisasi';

  @override
  String get diarizationRemoveBody =>
      'Ini menghapus model diarisasi di perangkat. Transkrip rapat yang sudah dibuat tidak terpengaruh.';

  @override
  String get enableNotifications => 'Aktifkan notifikasi';

  @override
  String get enableSandboxing => 'Aktifkan sandboxing';

  @override
  String get enabled => 'Aktif';

  @override
  String errorWithDetail(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String get expand => 'Perluas';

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
    return '$factCount fakta · $policyCount kebijakan';
  }

  @override
  String get failed => 'Gagal';

  @override
  String get failedToLoad => 'Gagal memuat';

  @override
  String failedToLoadFeeds(String error) {
    return 'Gagal memuat feed: $error';
  }

  @override
  String get failedToLoadGifs => 'Gagal memuat GIF';

  @override
  String failedToLoadLogs(String error) {
    return 'Gagal memuat log: $error';
  }

  @override
  String get failedToLoadRepos => 'Gagal memuat repositori';

  @override
  String get failedToLoadWorkspaces => 'Gagal memuat ruang kerja';

  @override
  String failedToStartAiReview(String error) {
    return 'Gagal memulai tinjauan AI: $error';
  }

  @override
  String get failedToStartMicTest => 'Gagal memulai tes mikrofon.';

  @override
  String failedToSubmitReview(String error) {
    return 'Gagal mengirim tinjauan: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Gagal mengunggah $name: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Gagal: $error';
  }

  @override
  String get failure => 'Kegagalan';

  @override
  String get feedAlreadyExists => 'Feed dengan URL ini sudah ada.';

  @override
  String get feedUrlExample => 'mis. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'URL feed';

  @override
  String feedsCount(int count) {
    return 'Feed ($count)';
  }

  @override
  String get filesChanged => 'File diubah';

  @override
  String filesCount(int count) {
    return '$count file';
  }

  @override
  String get filesMentionSection => 'File';

  @override
  String get filterFilesHint => 'Filter file…';

  @override
  String get filterLists => 'Filter daftar';

  @override
  String get filterSkillsPlaceholder => 'Filter skill…';

  @override
  String get finish => 'Selesai';

  @override
  String get fix => 'Perbaiki';

  @override
  String get forward => 'Maju';

  @override
  String get general => 'Umum';

  @override
  String get githubLink => 'Tautan GitHub';

  @override
  String get claudeStatusFetchFailed =>
      'Tidak dapat menjangkau status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Buka status.claude.com';

  @override
  String get githubStatusFetchFailed =>
      'Tidak dapat menjangkau githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub melaporkan masalah';

  @override
  String githubDegradedStatusLine(String status) {
    return 'Status GitHub: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'Status GitHub: $status. Data pull request mungkin kedaluwarsa atau tidak lengkap hingga pulih.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Buka githubstatus.com';

  @override
  String get githubStatusRefresh => 'Segarkan';

  @override
  String githubStatusUpdated(String time) {
    return 'Diperbarui $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'Tidak dapat menjangkau status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Buka status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed =>
      'Tidak dapat menjangkau status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Buka status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Pemeliharaan';

  @override
  String get serviceStatusMajorIssues => 'Masalah besar';

  @override
  String get serviceStatusMinorIssues => 'Masalah kecil';

  @override
  String get serviceStatusOperational => 'Beroperasi';

  @override
  String get serviceStatusOutage => 'Gangguan';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Status layanan';

  @override
  String get serviceStatusUnknown => 'Tidak diketahui';

  @override
  String lastChecked(String time) {
    return 'Diperiksa $time';
  }

  @override
  String get lastCheckedRecently => 'Baru saja diperiksa';

  @override
  String get giveYourWorkAHome => 'Berikan rumah untuk pekerjaanmu.';

  @override
  String get goBack => 'Kembali';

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
  String get sidebarAgeNow => 'baru';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count mnt';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count jam';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count hr';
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
  String get images => 'Gambar';

  @override
  String get inactive => 'Tidak aktif';

  @override
  String get install => 'Pasang';

  @override
  String installedVersion(String version) {
    return 'Terpasang $version';
  }

  @override
  String get invite => 'Undang';

  @override
  String get isolateAgentExecution => 'Isolasi eksekusi agen.';

  @override
  String get justNow => 'Baru saja';

  @override
  String get keepSandboxing => 'Pertahankan sandboxing';

  @override
  String get keybindingAddRepository => 'Tambah repositori';

  @override
  String get keybindingCommandPalette => 'Palet perintah';

  @override
  String get keybindingFocusSearch => 'Fokus ke pencarian';

  @override
  String get keybindingNewWorkspace => 'Ruang kerja baru';

  @override
  String get keybindingNextArticle => 'Artikel berikutnya';

  @override
  String get keybindingNextSpace => 'Space berikutnya';

  @override
  String get keybindingNextWorkspace => 'Ruang kerja berikutnya';

  @override
  String get keybindingOpenArticle => 'Buka artikel';

  @override
  String get keybindingOpenPr => 'Buka PR';

  @override
  String get keybindingOpenSettings => 'Buka pengaturan';

  @override
  String get keybindingOpenWorkspace => 'Buka ruang kerja';

  @override
  String get keybindingPreviousArticle => 'Artikel sebelumnya';

  @override
  String get keybindingPreviousSpace => 'Space sebelumnya';

  @override
  String get keybindingPreviousWorkspace => 'Ruang kerja sebelumnya';

  @override
  String get keybindingRefresh => 'Muat ulang';

  @override
  String get keybindingSendMessage => 'Kirim pesan';

  @override
  String get keybindingToggleBookmark => 'Alihkan bookmark';

  @override
  String get keybindingToggleTheme => 'Alihkan tema';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Alihkan pengalih ruang kerja';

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
  String get killRunning => 'Hentikan yang berjalan';

  @override
  String get languageSystem => 'Sistem';

  @override
  String get leaveACommentEllipsis => 'Tulis komentar…';

  @override
  String get legendLabel => 'Legenda';

  @override
  String get lessLabel => 'Lebih sedikit';

  @override
  String get letsPluginTools => 'Ayo hubungkan alat Anda.';

  @override
  String get level => 'Level';

  @override
  String get loadingModels => 'Memuat model…';

  @override
  String get logLevel => 'Level log';

  @override
  String get logs => 'Log';

  @override
  String get low => 'Rendah';

  @override
  String get maintenance => 'Pemeliharaan';

  @override
  String get manageParticipants => 'Kelola peserta';

  @override
  String get manageWorkspaces => 'Kelola ruang kerja';

  @override
  String get reorderWorkspace => 'Ubah urutan ruang kerja';

  @override
  String get matchOsAppearance =>
      'Ikuti tampilan OS Anda atau pilih mode tetap.';

  @override
  String get mcpNotAvailableOnServer =>
      'Kontrol server MCP tidak tersedia di server yang terhubung.';

  @override
  String get modelManagedOnServer =>
      'Model ini berjalan di host server dan dikelola di sana.';

  @override
  String get mcpServer => 'Server MCP';

  @override
  String get medium => 'Sedang';

  @override
  String get memoryDataHint =>
      'Fakta dan kebijakan akan muncul di sini saat agen bekerja.';

  @override
  String get merge => 'Gabungkan';

  @override
  String get merged => 'Digabungkan';

  @override
  String get messagePlaceholder =>
      'Pesan… (@ untuk menyebut, / untuk perintah)';

  @override
  String get runSettingsDialogTitle => 'Model dan upaya';

  @override
  String get runSettingsSearchHint => 'Cari model';

  @override
  String get runSettingsUseDefault => 'Gunakan default ruang kerja';

  @override
  String get runSettingsNoDefault => 'Belum ada default ruang kerja';

  @override
  String get runSettingsNoModels =>
      'Tidak ada model yang tersedia. Hubungkan penyedia di Pengaturan.';

  @override
  String get runSettingsEffort => 'Upaya';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Upaya untuk $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Pilih model';

  @override
  String get composerProviderSignInChip => 'Masuk ke penyedia';

  @override
  String get composerProviderMissingChip => 'Model tidak tersedia';

  @override
  String get composerProviderNoticeOwner =>
      'Belum ada model yang bisa dijalankan di ruang kerja ini. Masuk ke penyedia model untuk mengobrol dengan agen.';

  @override
  String get composerProviderNoticeMember =>
      'Belum ada model yang bisa dijalankan di ruang kerja ini. Minta pemilik server masuk ke penyedia model agar Anda bisa mengobrol dengan agen.';

  @override
  String get composerProviderNoticeAction => 'Buka penyedia';

  @override
  String get composerProviderSendBlocked =>
      'Belum ada model yang bisa dijalankan di ruang kerja ini';

  @override
  String get composerModelsUnknownNotice =>
      'Daftar model yang bisa dijalankan ruang kerja ini tidak dapat dibaca. Anda tetap bisa mengirim pesan.';

  @override
  String get composerProviderCheckAgain => 'Periksa lagi';

  @override
  String get runSettingsModelsUnreadable =>
      'Penyedia model tidak dapat dibaca saat ini, sehingga tidak ada model yang bisa didaftarkan. Coba lagi.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Model dari $lanes tidak dapat dibaca.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Model: $model. Ubah model dan upaya';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Model: $model, upaya: $effort. Ubah model dan upaya';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (default ruang kerja)';
  }

  @override
  String get refusalConversationArchived =>
      'Percakapan ini diarsipkan. Batalkan pengarsipan untuk memulai agennya lagi.';

  @override
  String get refusalSpaceArchived =>
      'Ruang ini diarsipkan. Batalkan pengarsipan untuk memulai agennya lagi.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Model ini sekarang menjadi default ruang kerja. Ubah di Pengaturan → Ruang kerja → Model.';

  @override
  String get childStateHeld => 'Ditahan';

  @override
  String get childStateWaiting => 'Menunggu';

  @override
  String get runSettingsMissing => 'Pilih model untuk percakapan ini dulu';

  @override
  String get refusalAgentDepthExceeded =>
      'Percakapan anak pada kedalaman ini tidak dapat memulai percakapan anak lain.';

  @override
  String get refusalAgentRosterFull =>
      'Percakapan ini sudah memiliki sebanyak percakapan anak yang dapat ditampungnya. Tutup satu dulu.';

  @override
  String get refusalAgentMessageTooLong =>
      'Pesan itu terlalu panjang untuk dikirim ke agen.';

  @override
  String get refusalAgentRateLimited =>
      'Terlalu banyak pesan ke agen itu sekaligus. Tunggu sebentar lalu coba lagi.';

  @override
  String get refusalAgentReplyCycle => 'Agen-agen itu sudah saling menunggu.';

  @override
  String get refusalAgentBadReply =>
      'Jawaban itu tidak cocok dengan pertanyaan yang terbuka.';

  @override
  String get refusalAgentQuestionAnswered => 'Pertanyaan itu sudah dijawab.';

  @override
  String get refusalAgentTitleTaken =>
      'Percakapan anak lain di sini sudah memakai judul itu.';

  @override
  String get refusalAgentTitleInvalid =>
      'Judul percakapan anak harus 1 sampai 80 karakter dan tidak boleh parent, all, atau you.';

  @override
  String get refusalAgentUnknownTitle =>
      'Tidak ada percakapan anak di sini dengan judul itu.';

  @override
  String get refusalAgentChildClosed =>
      'Percakapan anak itu sudah ditutup dan tidak menerima pesan lagi.';

  @override
  String get refusalConversationNotChild =>
      'Hanya percakapan anak yang dapat dihentikan atau ditutup dengan cara ini.';

  @override
  String get refusalConversationChildMode =>
      'Mode percakapan anak tidak dapat diubah.';

  @override
  String get refusalConversationChildTarget =>
      'Percakapan anak tidak dapat dipakai di sini. Pilih percakapan induknya.';

  @override
  String get refusalConversationChildArchive =>
      'Percakapan anak diarsipkan bersama percakapan induknya. Tutup saja percakapan anak ini.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Rencana ini sudah disetujui, ditolak, atau diganti.';

  @override
  String get refusalPipelineRunNotYours =>
      'Hanya orang yang diwakili run ini yang dapat mengubahnya.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Batas baru harus di atas batas saat ini dan jumlah yang sudah dibelanjakan, serta paling tinggi $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Seseorang sudah menaikkan batas lebih dulu. Periksa batas baru lalu coba lagi.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Server menyimpan pengaturan ini; pengaturan ini tidak dapat diubah di sini.';

  @override
  String get refusalAgentTurnCeiling =>
      'Percakapan ini dan percakapan anaknya sudah mengirim sebanyak pesan yang diizinkan dalam satu giliran. Coba lagi setelah giliran berikutnya dari percakapan utama dimulai.';

  @override
  String get refusalAgentBusBusy =>
      'Percakapan ini dan percakapan anaknya sedang sibuk. Coba lagi sebentar lagi.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Ruang kerja ini tidak dapat lagi menjalankan model itu. Pilih model lain lalu coba lagi.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Model default ruang kerja tidak bisa dijalankan di server ini. Pilih model untuk percakapan ini, atau ubah default di Pengaturan → Ruang kerja → Model.';

  @override
  String get refusalModelOverrideInvalid =>
      'Model itu tidak dikenali server ini. Pilih model dari daftar.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Anggaran itu tidak valid. Periksa batas bulanan dan ambang peringatannya.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Ruang kerja ini tidak dapat menjalankan model pemeriksa itu. Pilih pemeriksa lain.';

  @override
  String get refusalConversationChildFork =>
      'Percakapan anak tidak dapat di-fork. Fork percakapan utamanya saja.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Hanya orang yang diwakili agen ini, atau admin ruang kerja, yang dapat menjawab permintaan ini.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Jenis tindakan ini selalu meminta persetujuan. Aturan tidak dapat mengizinkannya.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap adalah batas tertinggi yang dapat dimiliki sebuah run.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Tiket ini sudah dimulai dengan AI.';

  @override
  String get refusalTicketClosed =>
      'Tiket yang sudah ditutup tidak dapat dimulai dengan AI.';

  @override
  String get refusalTicketSpaceMissing =>
      'Tiket ini tidak memiliki ruang untuk memulai percakapan.';

  @override
  String get navConversations => 'Ruang';

  @override
  String get microphonePermissionDenied => 'Izin mikrofon ditolak.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit yang lalu',
      one: '1 menit yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Model';

  @override
  String get modified => 'Diubah';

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
  String get moreLabel => 'Lainnya';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Nama';

  @override
  String get nameAndUrlRequired => 'Nama dan URL wajib diisi';

  @override
  String get nameLabel => 'Nama';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Sandbox native tersedia di $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall => 'Instalasi sandbox native diperlukan';

  @override
  String get navObservability => 'Observabilitas';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get exitSettings => 'Keluar dari pengaturan';

  @override
  String networkBlockCount(int count) {
    return '$count blok jaringan';
  }

  @override
  String get neutral => 'Netral';

  @override
  String get newCommitsPushed =>
      'Commit baru telah di-push — klik untuk memuat ulang diff';

  @override
  String get newsfeed => 'Umpan berita';

  @override
  String get newsfeedLabel => 'Umpan berita';

  @override
  String get newsfeedSettingsDescription =>
      'Kelola umpan yang Anda ikuti dan preferensi pembaca.';

  @override
  String get newsfeedSettingsTitle => 'Pengaturan umpan berita';

  @override
  String get nextMatch => 'Kecocokan berikutnya (↵)';

  @override
  String get noActiveWorkspace =>
      'Tidak ada ruang kerja atau repo aktif yang dipilih.';

  @override
  String get noActiveWorkspaceCreate => 'Tidak ada ruang kerja aktif';

  @override
  String get noActiveWorkspaceGithub =>
      'Tidak ada ruang kerja aktif dengan repo GitHub.';

  @override
  String get noArticlesYet => 'Belum ada artikel';

  @override
  String get noArticlesYetBody =>
      'Artikel dari umpan Anda akan muncul di sini.';

  @override
  String get noExecutionLogsYet => 'Belum ada log eksekusi';

  @override
  String get noFacts => 'Belum ada fakta';

  @override
  String get noFeedsYet => 'Belum ada umpan';

  @override
  String get noFileAnchor =>
      'Tidak ada jangkar file — tidak dapat mengirim komentar sebaris.';

  @override
  String get noFileChangesInScope =>
      'Tidak ada perubahan file dalam cakupan ini';

  @override
  String get noGifsFound => 'GIF tidak ditemukan';

  @override
  String get noInputDevicesDetected =>
      'Tidak ada perangkat input terdeteksi — menggunakan default sistem.';

  @override
  String get noMatchingFiles => 'Tidak ada file yang cocok';

  @override
  String get noMatchingGoogleFonts => 'Tidak ada Google Fonts yang cocok.';

  @override
  String get noMemoryData => 'Belum ada data memori';

  @override
  String get noMessagesYet => 'Belum ada pesan';

  @override
  String get noOpenPullRequests => 'Tidak ada pull request yang terbuka';

  @override
  String get noPolicies => 'Belum ada kebijakan';

  @override
  String get noReposInWorkspaceYet => 'Belum ada repositori di ruang kerja ini';

  @override
  String get noRunnersDetected =>
      'Belum ada runner terdeteksi. Segarkan untuk memindai lagi.';

  @override
  String get noSavedArticles => 'Tidak ada artikel tersimpan';

  @override
  String get noSavedArticlesBody =>
      'Artikel yang Anda simpan akan muncul di sini.';

  @override
  String get noSystemFonts => 'Tidak ada font sistem terdeteksi.';

  @override
  String get noWorkingMemory => 'Belum ada catatan memori kerja.';

  @override
  String get notAvailable => 'Tidak tersedia';

  @override
  String get notConfiguredLabel => 'Belum dikonfigurasi.';

  @override
  String get notFoundLabel => 'Tidak ditemukan';

  @override
  String get notes => 'Catatan';

  @override
  String get notificationAgentFinished => 'Agen selesai';

  @override
  String get notificationPrMentioned => 'Disebutkan di pull request';

  @override
  String get notificationNewMessages => 'Pesan baru';

  @override
  String get notificationPrMerged => 'PR digabungkan';

  @override
  String get notificationPrPublished => 'PR dipublikasikan';

  @override
  String get notificationReviewRequested => 'Tinjauan diminta';

  @override
  String get notifications => 'Notifikasi';

  @override
  String get notifyAgentRunCompleted =>
      'Beritahu saat agen menyelesaikan sebuah run.';

  @override
  String get notifyPrMentioned =>
      'Beritahu saat Anda disebutkan di pull request.';

  @override
  String get notifyNewMessages =>
      'Beritahu saat Anda disebutkan di sebuah ruang.';

  @override
  String get notifyPrMerged => 'Beritahu saat pull request digabungkan.';

  @override
  String get notifyPrPublished =>
      'Beritahu saat agen memublikasikan pull request.';

  @override
  String get notifyReviewRequested =>
      'Beritahu saat tinjauan Anda diminta pada pull request.';

  @override
  String get notificationReviewStale => 'Tinjauan kedaluwarsa';

  @override
  String get notifyReviewStale =>
      'Saat commit baru masuk ke pull request yang sudah Anda tinjau';

  @override
  String get notificationPrMergeReadiness => 'Siap digabungkan';

  @override
  String get notifyPrMergeReadiness =>
      'Beritahu saat pull request yang Anda buat menjadi bisa digabungkan, atau tidak lagi.';

  @override
  String get notificationPrReviewDecision => 'Keputusan tinjauan';

  @override
  String get notifyPrReviewDecision =>
      'Beritahu saat peninjau menyetujui, meminta perubahan, atau persetujuan dibatalkan.';

  @override
  String get notificationPrChecksStatus => 'Checks';

  @override
  String get notifyPrChecksStatus =>
      'Beritahu saat CI gagal pada pull request yang Anda buat, dan saat pulih.';

  @override
  String get notificationPrThreadActivity => 'Utas tinjauan';

  @override
  String get notifyPrThreadActivity =>
      'Beritahu saat seseorang membalas atau menyelesaikan utas yang Anda ikuti.';

  @override
  String get notificationPrReminder => 'Pengingat pull request';

  @override
  String get notifyPrReminder =>
      'Beritahu saat pengingat yang Anda atur pada pull request tiba waktunya.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Pengingat: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Siap digabungkan';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle sudah memenuhi semua syarat.';
  }

  @override
  String get notificationPrMergeBlocked => 'Tidak lagi bisa digabungkan';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle berkonflik dengan cabang dasar.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle tertinggal dari cabang dasar.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle menunggu tinjauan yang wajib.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Peninjau meminta perubahan pada $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Pemeriksaan gagal pada $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle tidak lagi dapat digabungkan.';
  }

  @override
  String get notificationPrApproved => 'Pull request disetujui';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login menyetujui $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle disetujui';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peninjau masih harus merespons',
      one: '1 peninjau masih harus merespons',
      zero: 'tidak ada peninjau tersisa',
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
  String get notificationPrReviewDismissed => 'Persetujuan dibatalkan';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle perlu ditinjau lagi.';
  }

  @override
  String get notificationPrChecksFailed => 'Pemeriksaan gagal';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName gagal pada $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Pemeriksaan gagal pada $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Pemeriksaan lulus';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle sudah hijau lagi.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login menyebut Anda di $location';
  }

  @override
  String get notificationPrThreadReplied => 'Balasan baru';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login membalas di $location';
  }

  @override
  String get notificationPrThreadResolved => 'Utas diselesaikan';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Utas Anda di $location telah diselesaikan.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Utas Anda di $location pada pull request $pullRequest telah diselesaikan.';
  }

  @override
  String get notificationGroupAgents => 'Agen';

  @override
  String get notificationGroupPullRequests => 'Pull requests';

  @override
  String get notificationGroupMessages => 'Pesan';

  @override
  String get notificationGroupTickets => 'Tiket';

  @override
  String get notificationGroupCalendar => 'Kalender';

  @override
  String get notificationGroupMachines => 'Mesin';

  @override
  String get notificationSectionSound => 'Suara';

  @override
  String get notificationSectionSchedule => 'Jadwal';

  @override
  String get notificationSectionEvents => 'Peristiwa';

  @override
  String get notificationsMutedRepos => 'Repositori yang dibisukan';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositori dibisukan',
      one: '1 repositori dibisukan',
      zero: 'Tidak ada repositori yang dibisukan',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Bisukan repositori ini';

  @override
  String get onboardingLinuxDescription =>
      'Control Center dapat menggunakan kontainer Linux untuk mengisolasi eksekusi agen.';

  @override
  String get onboardingMacosDescription =>
      'Control Center menggunakan sandbox native di macOS untuk mengisolasi eksekusi agen.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox tidak tersedia di platform ini. Eksekusi agen akan tanpa isolasi.';

  @override
  String get openArticlesInApp => 'Buka artikel di aplikasi';

  @override
  String get openInBrowser => 'Buka di browser';

  @override
  String get openedInYourBrowser => 'Dibuka di browser Anda.';

  @override
  String get openLabel => 'Buka';

  @override
  String get openOnGithub => 'Buka di GitHub';

  @override
  String get openStatus => 'Terbuka';

  @override
  String get otherLabel => 'Lainnya';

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
  String get pasteValueHere => 'Tempel nilai di sini';

  @override
  String get policies => 'Kebijakan';

  @override
  String get policiesHint =>
      'Kebijakan akan muncul di sini setelah agen mempromosikan fakta.';

  @override
  String get policy => 'Kebijakan';

  @override
  String get popular => 'Populer';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Memposting…';

  @override
  String get prCommits => 'Commit';

  @override
  String get prMergedBody => 'Sebuah pull request telah digabung';

  @override
  String get prMoreActions => 'Tindakan lainnya';

  @override
  String get prMenuOpenIn => 'Buka di';

  @override
  String get prMenuCopyPrompt => 'Sebagai prompt';

  @override
  String get prMenuCopyNumber => 'Nomor pull request';

  @override
  String get prMenuCopyAppLink => 'Tautan aplikasi';

  @override
  String get prMenuCopyTitleLink => 'Judul sebagai tautan Markdown';

  @override
  String get prMenuCopyBranch => 'Nama branch';

  @override
  String get prMenuCopyCheckout => 'Perintah checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'URL $forge';
  }

  @override
  String get prMenuRemindMe => 'Ingatkan saya';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Coba: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Satu jam lagi';

  @override
  String get prReminderInThreeHours => '3 jam lagi';

  @override
  String get prReminderTomorrow => 'Besok';

  @override
  String get prReminderNextWeek => 'Minggu depan';

  @override
  String get prReminderNextMonth => 'Satu bulan lagi';

  @override
  String prReminderAt(String time) {
    return 'Ingatkan saya $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Ketik waktu seperti $clock atau $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 hari';

  @override
  String get prReminderExampleWeeks => 'dalam 5 minggu';

  @override
  String get prReminderInputRelativeMarkers => 'dalam|lagi';

  @override
  String get prReminderInputMinutes => 'm|mnt|menit';

  @override
  String get prReminderInputHours => 'h|j|jam';

  @override
  String get prReminderInputDays => 'd|hari';

  @override
  String get prReminderInputWeeks => 'w|mgg|minggu|pekan';

  @override
  String get prReminderInputMonths => 'bln|bulan';

  @override
  String get prReminderInputOne => 'a|an|satu';

  @override
  String get prReminderInputToday => 'hari ini';

  @override
  String get prReminderInputTomorrow => 'besok|bsk';

  @override
  String get prReminderInputNextWeek => 'minggu depan|pekan depan';

  @override
  String get prReminderInputWeekdayLeadIns => 'pada|hari';

  @override
  String get prReminderInputAt => 'pukul|pkl|jam|pada';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'tengah hari|siang hari';

  @override
  String get prReminderInputMidnight => 'tengah malam';

  @override
  String get prReminderInputMorning => 'pagi|pagi hari';

  @override
  String get prReminderInputAfternoon => 'siang|siang hari|sore|sore hari';

  @override
  String get prReminderInputEvening => 'malam|malam hari|nanti malam';

  @override
  String prReminderSetFor(String time) {
    return 'Pengingat diatur untuk $time';
  }

  @override
  String get prReminderCancel => 'Batalkan pengingat';

  @override
  String get prReminderCancelled => 'Pengingat dibatalkan';

  @override
  String prReminderFailed(String error) {
    return 'Tidak dapat menyimpan pengingat: $error';
  }

  @override
  String get prTitle => 'Judul PR';

  @override
  String get reviewCommentHint =>
      'Cukup klik setujui, atau kalau lagi semangat tambahkan komentar atau reaksi…';

  @override
  String get nothingToPreview => 'Tidak ada yang bisa dipratinjau';

  @override
  String get previousMatch => 'Kecocokan sebelumnya (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Tinjauan prioritas dan ringkasan repositori.';

  @override
  String get prsCreated => 'PR dibuat';

  @override
  String get prsMerged => 'PR digabung';

  @override
  String get publishToGithub => 'Publikasikan ke GitHub';

  @override
  String get published => 'Dipublikasikan';

  @override
  String get pullRequestApproved => 'Pull request disetujui';

  @override
  String get pullRequests => 'Pull requests';

  @override
  String get questionLabel => 'Pertanyaan';

  @override
  String get queued => 'Dalam antrean';

  @override
  String get react => 'React';

  @override
  String get readerPreferences => 'Preferensi pembaca';

  @override
  String get reasoningEffort => 'Upaya penalaran';

  @override
  String get recommendLabel => 'Rekomendasi';

  @override
  String recordingFromDevice(String device) {
    return 'Merekam dari $device.';
  }

  @override
  String get redownload => 'Unduh ulang';

  @override
  String get redownloadEmbeddingModel => 'Unduh ulang model embedding?';

  @override
  String get redownloadVoiceModel => 'Unduh ulang model suara?';

  @override
  String get refinePlan => 'Sempurnakan rencana';

  @override
  String get refresh => 'Segarkan';

  @override
  String get refreshAll => 'Segarkan semua';

  @override
  String get refreshAllFeeds => 'Segarkan semua feed';

  @override
  String get reject => 'Tolak';

  @override
  String get rejected => 'Ditolak';

  @override
  String get reload => 'Muat ulang';

  @override
  String get remove => 'Hapus';

  @override
  String get removeBookmark => 'Hapus bookmark';

  @override
  String get removeEmbeddingModel => 'Hapus model embedding?';

  @override
  String get removeLogo => 'Hapus logo';

  @override
  String get removeRepoFromWorkspace => 'Hapus repositori dari ruang kerja?';

  @override
  String get removeVoiceModel => 'Hapus model suara?';

  @override
  String get removed => 'Dihapus';

  @override
  String get renamed => 'Diganti nama';

  @override
  String get reopen => 'Buka kembali';

  @override
  String get resolve => 'Selesaikan';

  @override
  String get replyEllipsis => 'Balas…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name akan dihapus dari ruang kerja ini. File lokal di disk tidak diubah.';
  }

  @override
  String get repoNoAccessBadge => 'Tidak ada akses';

  @override
  String reposCount(int count) {
    return 'Repositori ($count)';
  }

  @override
  String get reposDescription =>
      'Checkout lokal yang ditargetkan ruang kerja ini.';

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
    return 'Tidak dapat menambahkan $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositori ditambahkan',
      one: 'Repositori ditambahkan',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Setelan repositori';

  @override
  String get repositoryName => 'Nama repositori';

  @override
  String get requestChanges => 'Minta perubahan';

  @override
  String get requested => 'Diminta';

  @override
  String get requestedChanges => 'Perubahan diminta';

  @override
  String get requirements => 'Persyaratan';

  @override
  String get reset => 'Atur ulang';

  @override
  String get resolved => 'Diselesaikan';

  @override
  String get enclosedTerminalTitle => 'Terminal terkurung';

  @override
  String get enclosedTerminalStart => 'Buka shell';

  @override
  String get enclosedTerminalStartHint =>
      'Shell ini berjalan di dalam VM sekali pakai percakapan ini. Shell boot saat Anda membukanya, bukan saat aplikasi dimulai.';

  @override
  String get terminalStreamReconnecting =>
      'aliran terputus — menyambung ulang…';

  @override
  String get terminalStreamError => 'kesalahan aliran:';

  @override
  String get terminalShellExited => 'shell keluar';

  @override
  String get restartShell => 'Mulai ulang shell';

  @override
  String get retry => 'Coba lagi';

  @override
  String get review => 'Tinjau';

  @override
  String get reviewedByMe => 'Ditinjau oleh saya';

  @override
  String get reviewers => 'Peninjau';

  @override
  String get roleLabel => 'Peran';

  @override
  String get ruleHint => 'Aturan kebijakan (markdown didukung)';

  @override
  String get ruleLabel => 'Aturan';

  @override
  String get running => 'Berjalan';

  @override
  String get runningLabel => 'berjalan';

  @override
  String get runs => 'Run';

  @override
  String get sandboxBackendNativeLabel => 'Sandbox native';

  @override
  String get sandboxBackendMicrovmLabel => 'VM terisolasi';

  @override
  String get sandboxBackendNoneLabel => 'Tanpa isolasi';

  @override
  String get sandboxLinuxInstall =>
      'Sandbox native di Linux/WSL2 menggunakan bubblewrap. Instal dengan:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Sandbox native sudah bawaan di macOS - menggunakan Apple Seatbelt (`sandbox-exec`). Tidak perlu instal.';

  @override
  String get sandboxUnsupported =>
      'Sandbox native belum didukung di platform ini. Kembali ke \"Tanpa isolasi\".';

  @override
  String get sandboxingDisabledDescription =>
      'Agen berjalan langsung di host dengan env penuh - tidak disarankan.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Semua pemanggilan agen dialihkan melalui $backend.';
  }

  @override
  String get save => 'Simpan';

  @override
  String get saveChanges => 'Simpan perubahan';

  @override
  String get adapterArguments => 'Argumen tambahan';

  @override
  String get adapterArgumentsHint => 'Flag CLI tambahan (mis. --yolo)';

  @override
  String get addVariable => 'Tambah variabel';

  @override
  String get environmentVariables => 'Variabel lingkungan';

  @override
  String get environmentVariablesDescription =>
      'Variabel lingkungan kustom yang diteruskan ke adapter ini (mis. kunci API). Disimpan di keychain.';

  @override
  String get variableKey => 'Kunci';

  @override
  String get variableValue => 'Nilai';

  @override
  String get savingEllipsis => 'Menyimpan…';

  @override
  String get scopeDiffToCommits =>
      'Batasi diff ke commit — Shift-klik untuk rentang';

  @override
  String get noPrsMatchSearch => 'Tidak ada pull request yang cocok';

  @override
  String get searchFactsHint => 'Cari fakta...';

  @override
  String get searchFonts => 'Cari font…';

  @override
  String get searchGifs => 'Cari GIF';

  @override
  String get searchGifsHint => 'Cari di KLIPY';

  @override
  String get searchInDiffHint => 'Cari di diff…';

  @override
  String get searchPlaceholder => 'Cari…';

  @override
  String get searching => 'Mencari…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count detik yang lalu',
      one: '1 detik yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Pilih percakapan';

  @override
  String get selectLabel => 'Pilih';

  @override
  String get semanticSearch => 'Pencarian semantik';

  @override
  String get send => 'Kirim';

  @override
  String get sendFirstMessage => 'Kirim pesan pertama';

  @override
  String get sendMessage => 'Kirim pesan';

  @override
  String setGithubLinkDescription(String name) {
    return 'Atur pemilik dan nama repositori GitHub untuk $name. Digunakan untuk meresolusi referensi PR dan issue seperti #123 di konten markdown.';
  }

  @override
  String get setLabel => 'Atur';

  @override
  String get settingsLabel => 'Pengaturan';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageDescription => 'Pilih bahasa aplikasi.';

  @override
  String get showNativeNotifications =>
      'Tampilkan notifikasi sistem untuk peristiwa.';

  @override
  String get signedIn => 'Sudah masuk.';

  @override
  String signedInAs(String username) {
    return 'Masuk sebagai $username.';
  }

  @override
  String get skillNameRequired => 'Nama skill wajib diisi.';

  @override
  String skillSaved(String name) {
    return 'Skill \"$name\" disimpan.';
  }

  @override
  String get skillsSourcesTab => 'Sumber';

  @override
  String get skillsGroupWorkspace => 'Ruang kerja';

  @override
  String get skillsGroupRepositories => 'Repositori';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Skill ini dikirim di $repo, jadi perubahannya dilakukan di sana. Setiap run di ruang kerja ini dapat memakainya.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Skill diinstal dari repositori GitHub yang Anda tambahkan. Metadata repositori tidak tepercaya — pemindaian antivirus adalah sinyal keamanan yang sebenarnya.';

  @override
  String get skillSourcesEmpty => 'Tidak ada repositori skill';

  @override
  String get skillSourcesEmptyHint =>
      'Tambahkan repositori GitHub untuk menelusuri skill-nya.';

  @override
  String get skillSourceAdd => 'Tambah repositori';

  @override
  String get skillSourceAddTitle => 'Tambah repositori skill';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Masukkan URL repositori GitHub (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Repositori $repo ditambahkan.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Repositori $repo sudah ditambahkan.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Repositori $repo dihapus.';
  }

  @override
  String get skillSourceRemove => 'Hapus';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Hapus $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Skill yang terinstal tetap terinstal. Hanya katalog repositori yang dihapus.';

  @override
  String get skillSourceNoSkills =>
      'Tidak ada skill di repositori ini (skill adalah direktori yang berisi SKILL.md).';

  @override
  String get skillSourceRefresh => 'Segarkan';

  @override
  String get skillSourceInstalledBadge => 'Terinstal';

  @override
  String get skillSourceUpdateBadge => 'Pembaruan tersedia';

  @override
  String get skillSourceSlugTaken => 'Nama sudah digunakan';

  @override
  String skillSourceFilesCount(num count) {
    return '$count file';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Skill ini tidak punya README.';

  @override
  String get skillSourceNoMatches =>
      'Tidak ada skill yang cocok dengan filter Anda.';

  @override
  String get skillUpdateAction => 'Perbarui';

  @override
  String get skillUninstallAction => 'Copot';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Copot \"$slug\"?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Skill \"$slug\" dicopot.';
  }

  @override
  String get skillFindingLine => 'baris';

  @override
  String get skillInstallAnywayOverride => 'Saya paham risikonya — instal saja';

  @override
  String skillInstalled(String slug) {
    return 'Skill \"$slug\" diinstal.';
  }

  @override
  String get skillPreviewCapabilities => 'Kapabilitas';

  @override
  String get skillPreviewFindings => 'Temuan';

  @override
  String get skillPreviewGuardedActions => 'Tindakan yang dijaga';

  @override
  String get skillPreviewLlmReviewed => 'Ditinjau LLM';

  @override
  String get skillPreviewNoCapabilities =>
      'Tidak ada kapabilitas yang dideklarasikan.';

  @override
  String get skillPreviewNoFindings => 'Tidak ada temuan.';

  @override
  String get skillPreviewScanning => 'Memindai skill…';

  @override
  String get skillPreviewVerdictLabel => 'Putusan pemindaian';

  @override
  String get skillPreviewVerdictPass => 'Lulus';

  @override
  String get skillPreviewVerdictQuarantine => 'Dikarantina';

  @override
  String get skillPreviewVerdictWarn => 'Peringatan';

  @override
  String get skillQuarantineWarning =>
      'Skill ini dikarantina oleh pemindai. Menginstalnya menjalankan kode di mesin Anda. Lanjutkan hanya jika Anda percaya sumbernya dan sudah meninjau temuan.';

  @override
  String get skillNotScanned => 'Belum dipindai';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manual';

  @override
  String get skillOriginRuntimeLocal => 'Runtime lokal';

  @override
  String get skillRulesStale => 'Pemindaian kedaluwarsa';

  @override
  String get skillSaveAnywayOverride => 'Saya paham risikonya — simpan saja';

  @override
  String get skillSaveBlockedBody => 'Konten diblokir sebelum apa pun ditulis.';

  @override
  String get skillSaveBlockedTitle =>
      'Penyimpanan diblokir oleh gerbang pemindaian';

  @override
  String get skillScanAction => 'Pindai';

  @override
  String get skillScanAll => 'Pindai semua';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass lulus · $warn peringatan · $quarantine dikarantina';
  }

  @override
  String get skillStateDrifted => 'Diubah sejak instalasi';

  @override
  String get skillStateUnmanaged => 'Tidak dikelola';

  @override
  String get skillSeverityBlocked => 'Diblokir';

  @override
  String get skillSeverityWarn => 'Peringatan';

  @override
  String get skillsInstalledTab => 'Terpasang';

  @override
  String get skills => 'Skill';

  @override
  String get skipAcceptRisk => 'Lewati — saya terima risikonya';

  @override
  String get skipForNow => 'Lewati dulu';

  @override
  String get skipSandboxing => 'Lewati sandboxing';

  @override
  String get skipSandboxingDialogContent =>
      'Yakin ingin melewati sandboxing? Ini memungkinkan agen mengeksekusi kode di sistem Anda tanpa isolasi.';

  @override
  String get somethingWentWrong => 'Terjadi kesalahan';

  @override
  String sourceCount(int count) {
    return '$count sumber';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count sumber';
  }

  @override
  String get splitDiff => 'Diff terpisah (berdampingan)';

  @override
  String get startLabel => 'Mulai';

  @override
  String get startOnAppLaunch => 'Mulai saat aplikasi diluncurkan';

  @override
  String get statusLabel => 'Status';

  @override
  String get onboardingStepConnect => 'Hubungkan';

  @override
  String get onboardingStepWorkspace => 'Ruang kerja';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Suara';

  @override
  String get stop => 'Berhenti';

  @override
  String get stopped => 'Dihentikan';

  @override
  String get success => 'Berhasil';

  @override
  String get successLabel => 'Berhasil';

  @override
  String get suggestion => 'Saran';

  @override
  String get suggestLabel => 'Usulkan';

  @override
  String get superseded => 'Digantikan';

  @override
  String get systemDefault => 'Default sistem';

  @override
  String get systemFonts => 'Font sistem';

  @override
  String get systemPrompt => 'Prompt sistem';

  @override
  String get talkToControlCenter => 'Bicara dengan Control Center.';

  @override
  String get taskMentionSection => 'Tugas';

  @override
  String get testLabel => 'Tes';

  @override
  String get theme => 'Tema';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get thisCannotBeUndone => 'Ini tidak dapat dibatalkan.';

  @override
  String get ticketLabel => 'Tiket';

  @override
  String get titleLabel => 'Judul';

  @override
  String get todayLabel => 'Hari ini';

  @override
  String get topic => 'Topik';

  @override
  String get topicHint => 'mis. Tech Stack, Design System';

  @override
  String get totalRuns => 'Total eksekusi';

  @override
  String trackingParamsCount(int count) {
    return '$count parameter pelacakan';
  }

  @override
  String get typeCommandOrSearch => 'Ketik perintah atau cari…';

  @override
  String get typography => 'Tipografi';

  @override
  String get unavailable => 'Tidak tersedia';

  @override
  String get unifiedDiff => 'Diff terpadu';

  @override
  String get unknownAuthor => 'Tidak diketahui';

  @override
  String get updateLabel => 'Perbarui';

  @override
  String get updateToken => 'Perbarui token';

  @override
  String updatedDaysAgo(int count) {
    return 'Diperbarui ${count}h lalu';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Diperbarui ${count}j lalu';
  }

  @override
  String get updatedJustNow => 'Baru saja diperbarui';

  @override
  String updatedMinutesAgo(int count) {
    return 'Diperbarui ${count}mnt lalu';
  }

  @override
  String get useSandbox => 'Gunakan sandbox';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Kosongkan untuk memakai User-Agent default aplikasi. Beberapa situs memblokir User-Agent yang bukan browser.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Menggunakan mikrofon default sistem.';

  @override
  String get viewLabel => 'Lihat';

  @override
  String get viewLogs => 'Lihat log';

  @override
  String voiceInstallFailed(String error) {
    return 'Instalasi gagal: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Belum terinstal. Unduh sekali ~200 MB; berjalan sepenuhnya di perangkat.';

  @override
  String get voiceModelNotInstalledLabel => 'Model suara belum terinstal.';

  @override
  String get voiceRedownloadBody =>
      'File model yang ada akan dihapus dan arsip ~200 MB diunduh ulang. Transkripsi suara tidak tersedia hingga unduhan selesai.';

  @override
  String get voiceRemoveBody =>
      'Transkripsi suara akan dinonaktifkan hingga Anda menginstalnya lagi. Anda dapat menginstalnya kapan saja.';

  @override
  String get voiceTranscription => 'Transkripsi suara';

  @override
  String get weakIsolationDescription =>
      'Isolasi lemah — hanya batas namespace, tanpa batas kernel.';

  @override
  String get whenOffServerStaysStopped =>
      'Jika nonaktif, server tetap berhenti hingga Anda memulainya.';

  @override
  String get speechModel => 'Model ucapan';

  @override
  String get speechModelHint =>
      'Dipakai untuk transkripsi rapat dan mikrofon composer.';

  @override
  String get voiceModelInstalled =>
      'Terinstal. Menjalankan transkripsi rapat dan tombol mikrofon composer.';

  @override
  String get meetingMicSilentWarning =>
      'Mikrofon Anda mungkin dimatikan — yang lain sedang berbicara, tetapi tidak ada yang sampai ke mikrofon Anda.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Rekaman dan transkripsi tetap di mesin ini. Ringkasan ditulis oleh agen, jadi jika memakai model cloud, transkrip dan catatan Anda dikirim ke penyedia tersebut.';

  @override
  String get meetingTemplates => 'Templat catatan rapat';

  @override
  String get meetingTemplatesHint =>
      'Bentuk ringkasan AI untuk jenis rapat. Templat aktif berlaku untuk ringkasan baru dan yang dijalankan ulang.';

  @override
  String get meetingTemplateActive => 'Templat aktif';

  @override
  String get meetingTemplateAdd => 'Tambah templat';

  @override
  String get meetingTemplateNewTitle => 'Templat baru';

  @override
  String get meetingTemplateEditTitle => 'Edit templat';

  @override
  String get meetingTemplateNameLabel => 'Nama';

  @override
  String get meetingTemplateNameHint => 'mis. Sprint review';

  @override
  String get meetingTemplateInstructionsLabel => 'Instruksi';

  @override
  String get meetingTemplateInstructionsHint =>
      'Bagaimana AI harus menyusun dan menekankan catatan ini?';

  @override
  String get agentAssistant => 'Asisten';

  @override
  String get workingMemory => 'Memori kerja';

  @override
  String get workspaceName => 'Nama ruang kerja';

  @override
  String get workspaceScopedSkills =>
      'File skill berskop ruang kerja yang dilampirkan ke agen.';

  @override
  String get workspaces => 'Ruang kerja';

  @override
  String get conversationWorkingMemoryHint =>
      'Catatan, pengamatan, dan rencana yang disimpan run percakapan ini di antara giliran…';

  @override
  String get writeSkillContent => 'Tulis konten skill di sini (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun lalu',
      one: '1 tahun lalu',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Kemarin';

  @override
  String get focusModeStart => 'Mulai sesi fokus';

  @override
  String get focusModeConfigTitle => 'Mulai sesi fokus';

  @override
  String get focusModeGoalLabel => 'Tujuan';

  @override
  String get focusModeGoalHint => 'Apa yang sedang Anda kerjakan?';

  @override
  String get focusModeDurationLabel => 'Durasi';

  @override
  String get focusModeBlockNotifications => 'Blokir notifikasi';

  @override
  String get focusModeStartButton => 'Mulai';

  @override
  String get focusModeFloat => 'Kecilkan ke bar';

  @override
  String get dismiss => 'Tutup';

  @override
  String get acceptAndResolve => 'Terima & selesaikan';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Anda sudah mereview selama ${minutes}m — riset menunjukkan kualitas review bisa menurun setelah 60 menit. Pertimbangkan istirahat.';
  }

  @override
  String get notificationSound => 'Suara notifikasi';

  @override
  String get notificationSoundDescription =>
      'Suara yang diputar saat notifikasi ditampilkan.';

  @override
  String get notificationSoundNone => 'Tidak ada';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Ping lembut';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Lonceng';

  @override
  String get notificationSoundDeskBell => 'Lonceng meja';

  @override
  String get notificationSoundMessageLanded => 'Pesan masuk';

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
  String get notificationSoundTest => 'Tes';

  @override
  String get notificationVolume => 'Volume';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Tidak ada PR oleh @$login di ruang kerja ini';
  }

  @override
  String get usersLabel => 'Pengguna';

  @override
  String get mergePullRequest => 'Gabungkan pull request';

  @override
  String get forceMergePullRequest => 'Paksa gabungkan pull request';

  @override
  String get bypassAndMerge => 'Lewati dan gabungkan';

  @override
  String get resolveConflicts => 'Selesaikan konflik';

  @override
  String get reviewAgain => 'Tinjau lagi';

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
    return '$viewed dari $total file sudah dilihat';
  }

  @override
  String get closePullRequest => 'Tutup pull request';

  @override
  String get closePullRequestConfirm => 'Yakin ingin menutup pull request ini?';

  @override
  String get stackedPullRequests => 'Pull request bertumpuk';

  @override
  String partOfStack(int position, int total) {
    return 'Bagian dari stack ($position dari $total)';
  }

  @override
  String get createStack => 'Buat stack';

  @override
  String get createStackDialogTitle => 'Buat stack pull request';

  @override
  String createStackDialogBody(int count) {
    return '$count pull request ini akan ditumpuk, dari bawah ke atas:';
  }

  @override
  String get createStackInvalidSelection =>
      'Pilih setidaknya dua pull request dari repositori yang sama untuk membuat stack';

  @override
  String get createStackNotAChain =>
      'Pull request yang dipilih tidak membentuk rantai: branch dasar setiap pull request harus berupa branch head milik yang sebelumnya';

  @override
  String get createStackAlreadyStacked =>
      'Satu atau beberapa pull request yang dipilih sudah ada dalam stack';

  @override
  String get stackCreated => 'Stack dibuat';

  @override
  String get stackCreationFailed => 'Tidak dapat membuat stack';

  @override
  String get squashAndMerge => 'Squash dan gabungkan';

  @override
  String get createMergeCommit => 'Buat commit merge';

  @override
  String get rebaseAndMerge => 'Rebase dan gabungkan';

  @override
  String get mergeMethod => 'Metode penggabungan';

  @override
  String get commitTitle => 'Judul commit';

  @override
  String get commitDescription => 'Deskripsi commit';

  @override
  String get pullRequestMerged => 'Pull request digabungkan';

  @override
  String get pullRequestClosed => 'Pull request ditutup';

  @override
  String failedToMergePr(String error) {
    return 'Gagal menggabungkan: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Gagal menutup: $error';
  }

  @override
  String get markReadyForReview => 'Siap ditinjau';

  @override
  String get markReadyForReviewConfirm =>
      'Pull request ini akan keluar dari draf. Peninjau diberi tahu, pemeriksaan wajib mulai membatasi merge, dan otomatisasi yang memantau pull request siap akan dijalankan.';

  @override
  String get convertToDraft => 'Ubah ke draf';

  @override
  String get convertToDraftConfirm =>
      'Pull request ini akan kembali ke draf. Permintaan tinjauan yang tertunda dibatalkan dan tidak dapat digabungkan sampai Anda menandainya siap lagi.';

  @override
  String get pullRequestMarkedReady => 'Pull request ditandai siap ditinjau';

  @override
  String get pullRequestConvertedToDraft => 'Pull request diubah ke draf';

  @override
  String failedToMarkPrReady(String error) {
    return 'Gagal menandai siap ditinjau: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Gagal mengubah ke draf: $error';
  }

  @override
  String get checksFailing => 'Pemeriksaan gagal';

  @override
  String get reviewsPending => 'Beberapa tinjauan masih tertunda';

  @override
  String get mergeConflictsWithBase =>
      'Branch ini memiliki konflik yang harus diselesaikan';

  @override
  String get branchOutOfDateWithBase =>
      'Branch ini tertinggal dari branch dasar';

  @override
  String get mergeBlockedByBranchProtection =>
      'Perlindungan branch memblokir merge ini';

  @override
  String get confirm => 'Konfirmasi';

  @override
  String get trustedSitesSectionTitle => 'Situs tepercaya';

  @override
  String get trustedSitesEmpty =>
      'Belum ada situs tepercaya. Tambahkan domain untuk menonaktifkan pemblokiran di situ.';

  @override
  String get addTrustedSite => 'Tambahkan situs tepercaya';

  @override
  String get removeTrustedSite => 'Hapus';

  @override
  String get disableBlockingForThisSite =>
      'Nonaktifkan pemblokiran di situs ini';

  @override
  String get enableBlockingForThisSite => 'Aktifkan pemblokiran di situs ini';

  @override
  String get enterDomainHint => 'mis. example.com';

  @override
  String get invalidDomain => 'Masukkan domain yang valid (mis. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Pemuatan halaman habis waktu. Muat ulang atau buka di browser.';

  @override
  String get pipelinesScreenTitle => 'Pipeline';

  @override
  String get pipelinesScreenSubtitle =>
      'Alur kerja agen deklaratif multi-langkah';

  @override
  String get pipelinesRunPipeline => 'Jalankan pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Jalankan pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Pilih pipeline dan isi inputnya untuk memulai eksekusi.';

  @override
  String get pipelineRunNoInputsBadge => 'Tanpa input';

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
  String get pipelineRunNoInputs => 'Pipeline ini tidak memerlukan input.';

  @override
  String get pipelineRunSubmit => 'Jalankan pipeline';

  @override
  String get pipelineRunCouldNotStart => 'Tidak dapat memulai eksekusi.';

  @override
  String pipelineRunStarted(String name) {
    return 'Memulai $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'Tidak ada pipeline yang siap dijalankan';

  @override
  String get pipelineRunEmptyHint =>
      'Aktifkan pipeline dan nyalakan eksekusi manual di editornya untuk menjalankannya di sini.';

  @override
  String get pipelineRunManagePipelines => 'Kelola pipeline';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Konkurensi';

  @override
  String get pipelineRunSettingsMaxParallel => 'Maks. eksekusi paralel';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Kosongkan untuk tanpa batas. Eksekusi tambahan menunggu di antrean dan dimulai saat slot tersedia.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Tanpa batas';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Masukkan bilangan bulat 1 atau lebih, atau kosongkan untuk tanpa batas.';

  @override
  String get pipelineRunSettingsCostCap => 'Batas biaya per run';

  @override
  String get pipelineRunSettingsCostCapHint => 'Tanpa batas';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'Dalam dolar. Run yang mencapainya ditahan sampai seseorang menaikkan batasnya. Kosongkan untuk tanpa batas.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Masukkan jumlah di atas nol, hingga $ceiling, atau kosongkan.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Input';

  @override
  String get pipelineRunSettingsAddInput => 'Tambah input';

  @override
  String get pipelineRunSettingsNoInputs => 'Belum ada input.';

  @override
  String get pipelineInputEditTitle => 'Kolom input';

  @override
  String get pipelineInputKeyLabel => 'Kunci';

  @override
  String get pipelineInputKeyHelp =>
      'Kunci state tempat nilai disimpan (mis. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Label';

  @override
  String get pipelineInputTypeLabel => 'Tipe';

  @override
  String get pipelineInputOptionsLabel => 'Opsi (dipisahkan koma)';

  @override
  String get pipelineInputDefaultLabel => 'Nilai default';

  @override
  String get pipelineInputPlaceholderLabel => 'Placeholder';

  @override
  String get pipelineInputHelpLabel => 'Teks bantuan';

  @override
  String get pipelineInputRequiredLabel => 'Wajib';

  @override
  String get pipelineInputTypeText => 'Teks';

  @override
  String get pipelineInputTypeMultiline => 'Teks multi-baris';

  @override
  String get pipelineInputTypeNumber => 'Angka';

  @override
  String get pipelineInputTypeBoolean => 'Sakelar';

  @override
  String get pipelineInputTypeSelect => 'Pilihan';

  @override
  String get pipelineRunsEmpty => 'Belum ada eksekusi pipeline';

  @override
  String get pipelineRunsEmptyHint =>
      'Klik \'Jalankan pipeline\' untuk memulai.';

  @override
  String get pipelinesNoSteps => 'Belum ada langkah yang tercatat';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Pilih ruang kerja untuk melihat pipelinenya';

  @override
  String pipelinesLoadError(String error) {
    return 'Gagal memuat pipeline: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Gagal memulai pipeline: $error';
  }

  @override
  String get pipelineStatusPending => 'Menunggu';

  @override
  String get pipelineStatusQueued => 'Dalam antrean';

  @override
  String get pipelineStatusRunning => 'Berjalan';

  @override
  String get pipelineStatusSuspended => 'Ditangguhkan';

  @override
  String get pipelineStatusCompleted => 'Selesai';

  @override
  String get pipelineStatusFailed => 'Gagal';

  @override
  String get pipelineStatusCancelled => 'Dibatalkan';

  @override
  String get pipelineStatusSkipped => 'Dilewati';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed dari $total langkah';
  }

  @override
  String get pipelineStepStarted => 'Dimulai';

  @override
  String get pipelineStepFinished => 'Selesai';

  @override
  String get pipelineStepDurationLabel => 'Durasi';

  @override
  String get pipelineStepError => 'Error';

  @override
  String get pipelineStepInput => 'Input';

  @override
  String get pipelineStepOutput => 'Output';

  @override
  String get pipelineStepNotExecuted => 'Belum dieksekusi';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Gagal di $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Manual';

  @override
  String get pipelineStepSkippedReason => 'Dilewati';

  @override
  String get pipelineStepPriorAttempts => 'Percobaan sebelumnya';

  @override
  String get pipelineStepAttemptLabel => 'Percobaan';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Percobaan $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Terputus';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Durasi';

  @override
  String get pipelineRunQueueNext => 'Berikutnya';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position dalam antrean';
  }

  @override
  String get pipelineRunColumnStarted => 'Dimulai';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Jalankan ulang $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Percobaan $number';
  }

  @override
  String get pipelineRunAttempts => 'Percobaan';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Percobaan $number dari $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Percobaan terbaru';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'pertama dimulai $time';
  }

  @override
  String get pipelineRunFilterAll => 'Semua';

  @override
  String get pipelineRunFilterEmpty =>
      'Tidak ada run yang cocok dengan filter ini';

  @override
  String get relativeJustNow => 'baru saja';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt lalu',
      one: '1 mnt lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam lalu',
      one: '1 jam lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lalu',
      one: '1 hari lalu',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipeline';

  @override
  String get pipelinesTitle => 'Pipeline';

  @override
  String get pipelinesSubtitle =>
      'Editor seret-dan-lepas untuk pipeline yang merangkai run agen, pemeriksaan, dan persetujuan.';

  @override
  String get pipelinesNew => 'Pipeline baru';

  @override
  String get pipelinesEmpty => 'Belum ada pipeline. Buat satu untuk memulai.';

  @override
  String get pipelineBuiltInBadge => 'Bawaan';

  @override
  String get pipelineDuplicate => 'Duplikat';

  @override
  String pipelineCopyName(String name) {
    return '$name (salinan)';
  }

  @override
  String get pipelineMoreActions => 'Tindakan lainnya';

  @override
  String get pipelineReadOnlyNotice =>
      'Pipeline bawaan hanya bisa dibaca. Duplikat ini untuk membuat perubahan.';

  @override
  String get pipelineAlwaysOn =>
      'Selalu aktif. Fitur lain bergantung pada pipeline ini.';

  @override
  String get pipelineTriggerLabel => 'Pemicu';

  @override
  String get pipelineDeleteConfirmTitle => 'Hapus pipeline?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Hapus pipeline $name? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Seret jenis node dari bilah sisi ke kanvas, lalu hubungkan.';

  @override
  String get unsavedChanges => 'Perubahan belum disimpan';

  @override
  String get nodeLibraryTitle => 'Pustaka node';

  @override
  String get nodeLibraryHint =>
      'Seret entri apa pun ke kanvas untuk menambahkan node.';

  @override
  String get editorEmptyCanvas => 'Seret node dari pustaka untuk memulai.';

  @override
  String get pipelineWhenThisHappens => 'Saat ini terjadi';

  @override
  String get pipelineDoThis => 'Lakukan ini';

  @override
  String get pipelineTidyUp => 'Rapikan tata letak';

  @override
  String get pipelineEditorHint =>
      'Seret langkah untuk menyusun · seret gagang untuk menghubungkan';

  @override
  String get pipelineRemoveConnection => 'Hapus koneksi';

  @override
  String get pipelineDragToConnect => 'Seret untuk menghubungkan';

  @override
  String get pipelineNewDefaultName => 'Pipeline baru';

  @override
  String get nodeCategoryTriggers => 'Trigger';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Tambah trigger';

  @override
  String get nodeConfigTitle => 'Konfigurasi node';

  @override
  String get nodeConfigLabel => 'Label';

  @override
  String get nodeSectionSubPipeline => 'Sub-pipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline yang dijalankan';

  @override
  String get nodeConfigCallPipelineHint => 'Pilih pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Langkah ini memerlukan pipeline untuk dijalankan.';

  @override
  String get nodeConfigCallNoPipeline => 'Belum ada pipeline dipilih';

  @override
  String get nodeConfigCallInputsHelp =>
      'Nilai awal yang diberikan ke pipeline. Tulis nilai, atau placeholder kurung kurawal ganda untuk meneruskan nilai dari proses ini. Placeholder sendiri meneruskan nilai apa adanya, jadi daftar tetap daftar. Nilai ini didahulukan daripada kunci input dengan nama yang sama.';

  @override
  String get nodeConfigCallInputName => 'Nama input';

  @override
  String get nodeConfigCallInputValue => 'Nilai';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Agen';

  @override
  String get pipelineAgentsNoneLinked =>
      'Belum ada node Agen yang ditautkan. Seret dari port node Agen ke tepi bawah node ini untuk menautkannya.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Dijalankan dengan: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault => 'model default ruang kerja';

  @override
  String get pipelineAgentModelUnsetDefault => 'Model default ruang kerja';

  @override
  String get pipelineAgentModelUnsetLinked => 'Model dari agen yang ditautkan';

  @override
  String get pipelineAgentSkillsAllShort => 'semua skill';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skill',
      one: '1 skill',
      zero: 'tanpa skill',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Definisikan di sini';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Diterapkan di atas node Agen yang ditautkan: prompt-nya datang setelah prompt mereka, modelnya yang berlaku, dan skill-nya ditambahkan ke skill mereka.';

  @override
  String get pipelineAgentsNotAnAgent => 'Bukan node Agen dari pipeline ini';

  @override
  String get pipelineAgentsMoveUp => 'Pindahkan ke atas';

  @override
  String get pipelineAgentsMoveDown => 'Pindahkan ke bawah';

  @override
  String get pipelineAgentsOpen => 'Tampilkan node';

  @override
  String get pipelineAgentsUnlink => 'Batalkan tautan';

  @override
  String get pipelineAgentNodeTitle => 'Agen';

  @override
  String get pipelineAgentEyebrow => 'Agen';

  @override
  String get pipelineAgentDragToLink =>
      'Seret ke node untuk menautkan agen ini';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Node agen $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Ditautkan ke';

  @override
  String get pipelineAgentUsedByNone =>
      'Belum ada node yang menjalankan agen ini.';

  @override
  String get pipelineAgentName => 'Nama';

  @override
  String get pipelineAgentNameHint => 'Peninjau';

  @override
  String get pipelineAgentPrompt => 'Instruksi';

  @override
  String get pipelineAgentPromptHelp =>
      'Siapa agen ini dan cara kerjanya. Bagian ini datang sebelum prompt tiap node yang menjalankannya.';

  @override
  String get pipelineAgentPromptHint =>
      'Anda meninjau pull request untuk kebenaran dan keamanan.';

  @override
  String get pipelineAgentModel => 'Model';

  @override
  String get pipelineAgentSkills => 'Skill';

  @override
  String get pipelineAgentSkillsAll => 'Tawarkan semua skill';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Termasuk skill yang ditambahkan nanti.';

  @override
  String get pipelineAgentSkillsSearch => 'Cari skill';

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
      other: '$selectedString dari $totalString dipilih',
      one: '$selectedString dari 1 dipilih',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Pilih semua';

  @override
  String get pipelineAgentSkillsSelectNone => 'Hapus semua pilihan';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Ruang kerja';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Belum ada skill ruang kerja yang terpasang.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Tidak lagi tersedia';

  @override
  String get pipelineIssueAgentMissing =>
      'Node ini menjalankan agen tetapi belum menyebut satu pun. Tautkan node Agen atau definisikan satu di sini.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Menautkan “$name”, yang bukan node Agen dari pipeline ini.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Node Agen ini tidak mendefinisikan apa pun. Beri instruksi, model, atau skill.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Tidak ada node yang menjalankan agen ini. Tautkan ke node yang menjalankan agen, atau hapus.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Node ini tidak menjalankan agen, jadi tidak dapat menautkan atau mendefinisikan satu.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Node Agen tidak pernah berjalan dalam alur. Tautkan ke input agen sebuah node, bukan menyambungkannya.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” bukan referensi skill.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Pilih model dan penyedianya bersamaan.';

  @override
  String get pipelineIssueError => 'Galat';

  @override
  String get pipelineIssueWarning => 'Peringatan';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count node perlu diperbaiki',
      one: '1 node perlu diperbaiki',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count node perlu diperiksa',
      one: '1 node perlu diperiksa',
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
  String get nodeSectionGoal => 'Anggaran dan kontrak';

  @override
  String get nodeSectionData => 'Input dan output';

  @override
  String get nodeSectionFlow => 'Kondisi eksekusi';

  @override
  String get nodeSectionFailure => 'Batas waktu dan percobaan ulang';

  @override
  String get nodeSectionOutputRules => 'Aturan output';

  @override
  String get nodeSectionRetention => 'Retensi';

  @override
  String get nodeSectionFilter => 'Filter';

  @override
  String get triggerSectionTiming => 'Jadwal';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count dengan nilai';
  }

  @override
  String get nodeConfigStartWhen => 'Mulai saat';

  @override
  String get nodeConfigStartWhenAny => 'Langkah masuk mana pun selesai';

  @override
  String get nodeConfigStartWhenAll => 'Semua langkah masuk sudah selesai';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Dibuka oleh $node';
  }

  @override
  String get nodeConfigRoomHint => 'Pilih ruang…';

  @override
  String get nodeConfigRoomHelp =>
      'Tempat agen node ini bekerja: ruang yang dibuka node Open conversation untuk eksekusi, atau ruang yang sudah ada.';

  @override
  String get nodeConfigRoomMissing =>
      'Node ini memerlukan ruang. Tambahkan node Open conversation sebelumnya, atau pilih ruang yang sudah ada.';

  @override
  String get nodeSectionNotification => 'Notifikasi';

  @override
  String get nodeConfigNotifyTitle => 'Judul';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline selesai';

  @override
  String get nodeConfigNotifyMessage => 'Pesan';

  @override
  String get nodeSectionLoop => 'Loop';

  @override
  String get nodeConfigLoopList => 'Daftar untuk di-loop';

  @override
  String get nodeConfigLoopListHelp =>
      'Kunci state yang berisi daftar. Node menjalankan agen-nya sekali untuk setiap item.';

  @override
  String get nodeConfigLoopItem => 'Nama item';

  @override
  String get nodeConfigLoopItemHelp =>
      'Nama setiap item di prompt, sebagai placeholder kurung kurawal ganda. Kosongkan untuk memakai item.';

  @override
  String get nodeConfigInputKeys => 'Kunci input (dipisah koma)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Kunci state yang dikonsumsi node ini. Dipakai untuk substitusi placeholder di prompt.';

  @override
  String get nodeConfigRepos => 'Repositori yang akan diklon';

  @override
  String get nodeConfigReposHelp =>
      'Repo diklon dan diindeks kodenya saat node ini memulai percakapan. Memilih setiap repo akan mengkloning semuanya (nilai default).';

  @override
  String get nodeConfigRepoBranchHint => 'Branch (default)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Branch sumber setiap checkout. Kosongkan untuk memakai branch default repo — pohon kerja tetap mendapat branch sendiri, jadi commit agen tidak masuk ke branch ini.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Entri dinamis yang dipertahankan: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Buka percakapan di dalamnya';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Matikan opsi ini jika beberapa node agen mengikuti — masing-masing membuka stream bernama sendiri. Nyalakan jika hanya satu node agen yang mengikuti, agar ruang tidak menampilkan percakapan tanpa judul di sampingnya.';

  @override
  String get nodeConfigConversationTitle => 'Nama percakapan';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Beri node agen di downstream nama yang sama agar keduanya bekerja di satu stream. Default-nya label node.';

  @override
  String get nodeConfigSpaceName => 'Nama space';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Nama ruang yang dibuka node ini. Mendukung placeholder state yang sama seperti prompt. Kosongkan untuk memakai label node.';

  @override
  String get nodeConfigSpaceNameHint => 'Tinjauan pr_number';

  @override
  String get nodeConfigStreamTitle => 'Nama percakapan';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Stream bernama tempat agen node ini bekerja di dalam ruang. Mendukung placeholder state yang sama seperti prompt. Kosongkan agar giliran masuk ke percakapan tetap ruang, tempat fan-out menyisipkan setiap agen.';

  @override
  String get nodeConfigConversationTitleHint => 'Analisis arsitektur';

  @override
  String get nodeConfigOutputKey => 'Kunci output';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Langkah berikutnya membacanya sebagai $reference.';
  }

  @override
  String get variableInsert => 'Sisipkan variabel';

  @override
  String get variableNoMatch => 'Tidak ada variabel yang cocok';

  @override
  String get variableSourceStep => 'Output langkah';

  @override
  String get variableSourceInput => 'Input run';

  @override
  String get variableSourceTrigger => 'Trigger';

  @override
  String get variableSourceRun => 'Setiap run';

  @override
  String get variableSourceLoop => 'Loop ini';

  @override
  String variableFromStep(String step) {
    return 'Ditulis oleh langkah $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Dikirim oleh trigger $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Dikirim oleh trigger';

  @override
  String variableFromInput(String input) {
    return 'Input run $input, diisi untuk run manual';
  }

  @override
  String get variableFromRun => 'Diatur untuk setiap run';

  @override
  String get variableFromLoop => 'Item yang sedang diproses loop ini';

  @override
  String get variableMayBeMissing =>
      'Tidak setiap run memilikinya. Dibaca sebagai kosong jika tidak ada.';

  @override
  String get variableUnknown =>
      'Tidak ada yang menyediakannya sebelum langkah ini. Dibaca sebagai kosong.';

  @override
  String get variableUnverified =>
      'Tidak tercantum untuk langkah ini. Dibaca sebagai kosong kecuali trigger mengirimnya.';

  @override
  String variableNotUpstream(String step) {
    return 'Langkah $step menulisnya, tetapi tidak berjalan sebelum langkah ini. Hubungkan langkah itu sebagai langkah sebelumnya.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Tidak tersedia di sini: $names';
  }

  @override
  String get variableTypeText => 'Teks';

  @override
  String get variableTypeNumber => 'Angka';

  @override
  String get variableTypeBoolean => 'Benar atau salah';

  @override
  String get variableTypeList => 'Daftar';

  @override
  String get variableTypeObject => 'Objek';

  @override
  String get nodeConfigPrompt => 'Template prompt';

  @override
  String get nodeConfigPromptHelp =>
      'Gunakan placeholder kurung kurawal ganda untuk mengambil nilai dari state saat runtime.';

  @override
  String get nodeConfigScript => 'Skrip bash';

  @override
  String get nodeConfigScriptHelp =>
      'Dijalankan dengan bash -c di sandbox sistem operasi. GH_TOKEN dan GITHUB_TOKEN berisi token baca-saja untuk repositori yang ditautkan. Placeholder diberi tanda kutip dan disubstitusi sebelum eksekusi.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Kunci rute dari $source';
  }

  @override
  String get conditionSectionTitle => 'Kondisi';

  @override
  String get conditionMode => 'Mode';

  @override
  String get conditionModeFilesAny => 'File ada — salah satu';

  @override
  String get conditionModeFilesAll => 'File ada — semua';

  @override
  String get conditionModeComparison => 'Perbandingan';

  @override
  String get conditionModeSwitch => 'Alih';

  @override
  String get conditionFilePaths => 'Jalur file';

  @override
  String get conditionFilePathsAnyHelp =>
      'Satu jalur per baris, relatif ke direktori dasar. Benar jika salah satu ada.';

  @override
  String get conditionFilePathsAllHelp =>
      'Satu jalur per baris, relatif ke direktori dasar. Benar hanya jika semua ada.';

  @override
  String get conditionBaseKey => 'Kunci direktori dasar';

  @override
  String get conditionBaseKeyHelp =>
      'Kunci state yang berisi direktori tempat jalur diselesaikan (default repo_local_path).';

  @override
  String get conditionRecursive => 'Cari subdirektori';

  @override
  String get conditionNegate => 'Balik: benar jika tidak ada';

  @override
  String get conditionLeft => 'Nilai kiri';

  @override
  String get conditionOperator => 'Operator';

  @override
  String get conditionRight => 'Nilai kanan';

  @override
  String get conditionSwitchKey => 'Alih berdasarkan kunci state';

  @override
  String get conditionCases => 'Kasus (dipisah koma)';

  @override
  String get conditionCasesHelp =>
      'Kunci rute yang dicocokkan dengan nilai, berurutan.';

  @override
  String get conditionDefaultCase => 'Kasus default';

  @override
  String get triggerManualHelp =>
      'Tampilkan di halaman run dan mulai secara manual.';

  @override
  String get triggerKindSchedule => 'Pada jadwal';

  @override
  String get triggerScheduleExprLabel => 'Jadwal (cron atau every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Zona waktu (opsional)';

  @override
  String get triggerCatchUpLabel => 'Jika run terlewat';

  @override
  String get triggerCatchUpRunOnce => 'Jalankan sekali';

  @override
  String get triggerCatchUpSkip => 'Lewati';

  @override
  String get syncHealthTitle => 'Kesehatan sinkronisasi';

  @override
  String get syncHealthNeverSynced => 'Belum pernah disinkronkan';

  @override
  String get syncOutcomeOk => 'Disinkronkan';

  @override
  String get syncOutcomeFailed => 'Gagal';

  @override
  String get syncOutcomeSkipped => 'Dilewati';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count kegagalan berturut-turut';
  }

  @override
  String get triggerWebhookHelp =>
      'URL webhook bertanda tangan akan dibuat. Sistem eksternal POST ke URL itu untuk memulai pipeline ini.';

  @override
  String get triggerWebhookPathLabel => 'Jalur webhook';

  @override
  String get triggerMatchStatusLabel => 'Hanya jika statusnya';

  @override
  String get triggerSummaryNone => 'Tidak ada trigger';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Setiap ${seconds}d';
  }

  @override
  String get triggerEventManual => 'Run manual';

  @override
  String get triggerEventSchedule => 'Jadwal';

  @override
  String get triggerEventPrStatusChanged => 'Status PR berubah';

  @override
  String get triggerEventExternalPr => 'PR eksternal dibuka';

  @override
  String get triggerEventPrPublished => 'PR dipublikasikan';

  @override
  String get triggerEventPrMerged => 'PR digabung';

  @override
  String get triggerEventRepoAdded => 'Repositori ditambah';

  @override
  String get triggerEventCodeGraphWatch => 'Perubahan file';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file berubah',
      one: '1 file berubah',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count lagi';
  }

  @override
  String get pipelineRunCauseRescan => 'Berubah di disk';

  @override
  String get pipelineRunCauseInitial => 'Indeks pertama checkout ini';

  @override
  String get triggerEventMessageReceived => 'Pesan diterima';

  @override
  String get triggerEventTicketCompleted => 'Tiket selesai';

  @override
  String get triggerEventTicketFailed => 'Tiket gagal';

  @override
  String get triggerEventTicketCancelled => 'Tiket dibatalkan';

  @override
  String get triggerEventBudgetCrossed => 'Ambang anggaran terlampaui';

  @override
  String get nodeLibrarySearchHint => 'Cari node';

  @override
  String get nodeLibraryNoMatches => 'Tidak ada node yang cocok';

  @override
  String get nodeCategoryFlow => 'Alur & logika';

  @override
  String get nodeCategoryPr => 'Tinjauan PR';

  @override
  String get nodeCategoryAgents => 'Agen';

  @override
  String get nodeCategoryMessaging => 'Pesan';

  @override
  String get nodeCategoryCode => 'Kode';

  @override
  String get triggerDisabledTag => 'mati';

  @override
  String get pipelineInputTypeRepo => 'Repository';

  @override
  String get pipelineRunNoRepos => 'Belum ada repository di ruang kerja ini.';

  @override
  String get ticketingProvider => 'Penyedia ticketing';

  @override
  String get connectGitHubAndTicketing =>
      'Hubungkan code host agar Control Center dapat membaca pull request, issue, dan tinjauan Anda. Kredensial disimpan di server Anda, bukan di mesin ini.';

  @override
  String get triggerEventTicketAssigned => 'Tiket ditugaskan';

  @override
  String get triggerEventTicketCreated => 'Tiket dibuat';

  @override
  String get triggerEventTicketStatusChanged => 'Status tiket berubah';

  @override
  String get triggerEventMeetingRecordingStopped => 'Rekaman rapat dihentikan';

  @override
  String get triggerEventSkillUpdated => 'Skill diperbarui';

  @override
  String get triggerEventSpaceDeleted => 'Ruang dihapus';

  @override
  String get triggerEventSpaceArchived => 'Ruang diarsipkan';

  @override
  String get triggerEventSpaceProvisioningChanged => 'Penyiapan ruang berubah';

  @override
  String get triggerEventPrHeadChanged => 'Head PR berubah';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Status lingkungan berubah';

  @override
  String get triggerEventEnvironmentReady => 'Lingkungan siap';

  @override
  String get triggerEventEnvironmentDestroyed => 'Lingkungan dihancurkan';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Proses lingkungan berhenti';

  @override
  String get triggerExternalPrHelp =>
      'Pull request yang dibuka di host kode, bukan dari Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Pull request yang dibuka dari Control Center atau oleh agen.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Digabung, ditutup, dibuka, dibuka ulang, atau disetujui. Filter menurut status di inspector.';

  @override
  String get triggerPrMergedHelp =>
      'Hanya saat pull request digabung, bukan ditutup atau dibuka ulang.';

  @override
  String get triggerRepoAddedHelp => 'Repositori ditautkan ke ruang kerja ini.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'File di repositori tertaut berubah di disk.';

  @override
  String get triggerMessageReceivedHelp => 'Pesan baru tiba di sebuah ruang.';

  @override
  String get triggerTicketCreatedHelp => 'Tiket dibuat di ruang kerja ini.';

  @override
  String get triggerTicketStatusChangedHelp => 'Tiket berpindah antar status.';

  @override
  String get triggerTicketCompletedHelp => 'Tiket selesai dengan sukses.';

  @override
  String get triggerTicketFailedHelp =>
      'Jalankan agen gagal dan tiket ditandai gagal.';

  @override
  String get triggerTicketCancelledHelp =>
      'Tiket dibatalkan dan tidak akan dilanjutkan.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Batas belanja ruang kerja terlampaui.';

  @override
  String get triggerTicketAssignedHelp =>
      'Tiket ditetapkan ke orang, agen, atau tim.';

  @override
  String get triggerMeetingRecordingStoppedHelp => 'Rekaman rapat selesai.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Keterampilan dipasang atau diperbarui.';

  @override
  String get triggerSpaceDeletedHelp => 'Ruang percakapan dihapus.';

  @override
  String get triggerSpaceArchivedHelp => 'Ruang percakapan diarsipkan.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Penyiapan pohon kerja ruang dimulai, selesai, atau gagal.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Commit baru didorong ke pull request yang terbuka.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Lingkungan ruang berpindah ke status baru.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Lingkungan ruang sudah berjalan dan dapat digunakan.';

  @override
  String get triggerEnvironmentDestroyedHelp => 'Lingkungan ruang dibongkar.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Proses yang dijalankan lingkungan berhenti.';

  @override
  String get navTickets => 'Tiket';

  @override
  String get ticketsTitle => 'Tiket';

  @override
  String get newTicket => 'Tiket baru';

  @override
  String get noTicketsYet => 'Belum ada tiket';

  @override
  String get addCollaborator => 'Tambah kolaborator';

  @override
  String get noCollaborators => 'Belum ada kolaborator';

  @override
  String get linkedPullRequests => 'Pull request tertaut';

  @override
  String get noLinkedPullRequests => 'Belum ada pull request tertaut';

  @override
  String get stopAgent => 'Hentikan agen';

  @override
  String get ticketProperties => 'Properti';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt => 'Pilih tiket untuk melihat detailnya';

  @override
  String get unassigned => 'Belum ditugaskan';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'To do';

  @override
  String get ticketStatusInProgress => 'Sedang dikerjakan';

  @override
  String get ticketStatusInReview => 'Sedang ditinjau';

  @override
  String get ticketStatusDone => 'Selesai';

  @override
  String get ticketStatusBlocked => 'Terblokir';

  @override
  String get ticketStatusFailed => 'Gagal';

  @override
  String get ticketStatusCancelled => 'Dibatalkan';

  @override
  String get notificationTicketAssigned => 'Tiket ditugaskan';

  @override
  String get notificationTicketStatusChanged => 'Status tiket berubah';

  @override
  String get priority => 'Prioritas';

  @override
  String get status => 'Status';

  @override
  String get assignee => 'Penerima tugas';

  @override
  String get labels => 'Label';

  @override
  String get noLabelsYet => 'Belum ada label';

  @override
  String get clearLabels => 'Hapus label';

  @override
  String get pipelineStepAgentActivity => 'Aktivitas agen';

  @override
  String get runStatusCompleted => 'Selesai';

  @override
  String get runStatusQueued => 'Dalam antrean';

  @override
  String get ticketDescription => 'Deskripsi';

  @override
  String get ticketPriorityNone => 'Tidak ada';

  @override
  String get ticketPriorityUrgent => 'Mendesak';

  @override
  String get ticketPriorityHigh => 'Tinggi';

  @override
  String get ticketPriorityMedium => 'Sedang';

  @override
  String get ticketPriorityLow => 'Rendah';

  @override
  String get ticketViewList => 'Daftar';

  @override
  String get ticketViewBoard => 'Papan';

  @override
  String get ticketTitlePlaceholder => 'Judul issue';

  @override
  String get ticketDescriptionPlaceholder => 'Tambahkan deskripsi…';

  @override
  String get createMore => 'Buat lagi';

  @override
  String selectedCount(int count) {
    return '$count dipilih';
  }

  @override
  String get clearSelection => 'Hapus pilihan';

  @override
  String get bulkDeleteTitle => 'Hapus tiket';

  @override
  String bulkDeleteMessage(int count) {
    return 'Hapus $count tiket yang dipilih? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get assignTo => 'Tugaskan ke…';

  @override
  String get notificationsTitle => 'Notifikasi';

  @override
  String get notificationsTooltip => 'Notifikasi';

  @override
  String get notificationsEmpty => 'Semua sudah dibaca';

  @override
  String notificationsUnreadCount(int count) {
    return '$count belum dibaca';
  }

  @override
  String get notificationsMarkRead => 'Tandai sudah dibaca';

  @override
  String get notificationsMarkUnread => 'Tandai belum dibaca';

  @override
  String get notificationsEntryActions => 'Tindakan notifikasi';

  @override
  String get markAllRead => 'Tandai semua sudah dibaca';

  @override
  String get noWorkspace => 'Tidak ada ruang kerja';

  @override
  String get selectWorkspace => 'Pilih ruang kerja';

  @override
  String get navMemory => 'Memori';

  @override
  String get memoryTabFacts => 'Fakta';

  @override
  String get memoryTabPolicies => 'Kebijakan';

  @override
  String get memoryGraphShowFacts => 'Tampilkan fakta';

  @override
  String get memoryGraphHideFacts => 'Sembunyikan fakta';

  @override
  String get memoryGraphExpandAll => 'Perluas semua fakta';

  @override
  String get memoryGraphCollapseAll => 'Ciutkan semua fakta';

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
  String get removeFromSaved => 'Hapus dari simpanan';

  @override
  String get filterBySource => 'Filter berdasarkan sumber';

  @override
  String get viewAsList => 'Tampilan daftar';

  @override
  String get viewAsGrid => 'Tampilan kisi';

  @override
  String get noMatchingArticles => 'Tidak ada artikel yang cocok';

  @override
  String get noMatchingArticlesBody =>
      'Coba pencarian atau filter sumber lain.';

  @override
  String get allCaughtUp => 'Semua sudah dibaca';

  @override
  String get allCaughtUpBody =>
      'Tidak ada artikel yang belum dibaca — periksa lagi nanti.';

  @override
  String get openArticlesInAppDescription =>
      'Buka tautan di pembaca bawaan, bukan di browser default.';

  @override
  String get blockAdsTrackersDescription =>
      'Hapus iklan, pelacak, dan spanduk cookie dari artikel yang dibuka di pembaca.';

  @override
  String get agentQuestionHeader => 'Pertanyaan untuk Anda';

  @override
  String get agentQuestionAnsweredLabel => 'Dijawab';

  @override
  String get agentQuestionFreeformHint => 'Ketik jawaban Anda…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Pertanyaan $index dari $count';
  }

  @override
  String get agentQuestionSkip => 'Lewati';

  @override
  String get agentQuestionSkippedLabel => 'Dilewati';

  @override
  String get agentQuestionTimedOutLabel => 'Waktu habis';

  @override
  String get agentQuestionTimeLeft => 'Sisa waktu untuk menjawab';

  @override
  String get agentQuestionFreeformOptionHint =>
      'Jelaskan dengan kata-kata Anda…';

  @override
  String get reviewRequested => 'Tinjauan diminta';

  @override
  String get noRepositoriesConfigured =>
      'Tidak ada repositori yang dikonfigurasi';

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
    return '$actor meminta tinjauan dari $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor menghapus permintaan tinjauan untuk $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor meminta tinjauan dari $requested dan menghapus permintaan tinjauan untuk $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'label',
      one: 'label',
    );
    return '$actor menambahkan $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'label',
      one: 'label',
    );
    return '$actor menghapus $_temp0 $labels';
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
    return '$actor menambahkan $_temp0 $added dan menghapus $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author melakukan commit';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit',
      one: '1 commit',
    );
    return '$author mendorong $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author menyetujui perubahan ini';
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
      other: '$count komentar',
      one: '1 komentar',
    );
    return '$author menyetujui perubahan ini dan meninggalkan $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentar',
      one: '1 komentar',
    );
    return '$author meminta perubahan dan meninggalkan $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentar',
      one: '1 komentar',
    );
    return '$author meninjau dan meninggalkan $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author meninjau';
  }

  @override
  String get prTimelineSomeone => 'Seseorang';

  @override
  String get prHiddenCommentAbuse =>
      'Komentar ini ditandai sebagai penyalahgunaan.';

  @override
  String get prHiddenCommentOffTopic =>
      'Komentar ini ditandai sebagai tidak relevan.';

  @override
  String get prHiddenCommentOutdated =>
      'Komentar ini ditandai sebagai kedaluwarsa.';

  @override
  String get prHiddenCommentResolved =>
      'Komentar ini ditandai sebagai terselesaikan.';

  @override
  String get prHiddenCommentDuplicate =>
      'Komentar ini ditandai sebagai duplikat.';

  @override
  String get prHiddenCommentSpam => 'Komentar ini ditandai sebagai spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Komentar ini ditandai sebagai berkualitas rendah.';

  @override
  String get prHiddenCommentOther =>
      'Komentar ini ditandai sebagai tersembunyi.';

  @override
  String get prHiddenCommentShow => 'Tampilkan komentar';

  @override
  String get prHiddenCommentHide => 'Sembunyikan komentar';

  @override
  String updatedAgo(String age) {
    return 'Diperbarui $age';
  }

  @override
  String get checksPassing => 'Pemeriksaan lulus';

  @override
  String get checksRunning => 'Pemeriksaan berjalan';

  @override
  String get needsYourReview => 'Perlu tinjauan Anda';

  @override
  String get checks => 'Pemeriksaan';

  @override
  String get noReviewersAssigned => 'Tidak ada peninjau';

  @override
  String get noAssignees => 'Tidak ada penerima tugas';

  @override
  String get loadingEllipsis => 'Memuat…';

  @override
  String get loadingChecks => 'Memuat pemeriksaan…';

  @override
  String get noChecksYet => 'Belum ada pemeriksaan yang dijalankan';

  @override
  String get noChangesToReview => 'Tidak ada perubahan untuk ditinjau';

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
      other: '$count berjalan',
      one: '1 berjalan',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dilewati',
      one: '1 dilewati',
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
      other: '$count netral',
      one: '1 netral',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lolos',
      one: '1 lolos',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Buka semua pemeriksaan';

  @override
  String get prChecksFixWithAgent => 'Perbaiki semua dengan agen';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pemeriksaan gagal lainnya',
      one: '1 pemeriksaan gagal lainnya',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Waktu habis';

  @override
  String get prCheckConclusionActionRequired => 'Perlu tindakan';

  @override
  String get prCheckRerun => 'Jalankan ulang';

  @override
  String prCheckRerunNamed(String name) {
    return 'Jalankan ulang $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Tidak dapat menjalankan ulang $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Pemeriksaan ini tidak dapat dijalankan ulang dari sini. Hanya job GitHub Actions yang gagal atau dibatalkan pada commit terbaru yang bisa.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub tidak mengizinkan menjalankan ulang. Anda memerlukan akses tulis ke repositori, dan GitHub App memerlukan akses baca dan tulis ke Actions.';

  @override
  String get showMore => 'Tampilkan lebih banyak';

  @override
  String get showLess => 'Tampilkan lebih sedikit';

  @override
  String get backToPullRequests => 'Kembali ke pull request';

  @override
  String get pullRequestNotFound => 'Pull request tidak ditemukan';

  @override
  String get pullRequestNotFoundBody =>
      'Mungkin sudah digabungkan, ditutup, atau dipindahkan.';

  @override
  String get couldntLoadPullRequest => 'Tidak dapat memuat pull request ini';

  @override
  String get showDetails => 'Tampilkan detail';

  @override
  String get noDescriptionProvided => 'Tidak ada deskripsi.';

  @override
  String get factsHint =>
      'Fakta akan muncul di sini seiring agen Anda belajar.';

  @override
  String get noFactsMatch => 'Tidak ada fakta yang cocok dengan pencarian Anda';

  @override
  String get memoryLoadError => 'Tidak dapat memuat memori';

  @override
  String get sortRecent => 'Terbaru';

  @override
  String get sortConfidence => 'Keyakinan';

  @override
  String get confidenceTooltip =>
      'Seberapa yakin agen bahwa fakta ini benar, dari 0 hingga 100%.';

  @override
  String get supersededTooltip =>
      'Fakta yang lebih baru telah menggantikan fakta ini.';

  @override
  String get domain => 'Domain';

  @override
  String get fitToView => 'Sesuaikan dengan tampilan';

  @override
  String get project => 'Proyek';

  @override
  String get newProject => 'Proyek baru';

  @override
  String get editProject => 'Edit proyek';

  @override
  String get deleteProject => 'Hapus proyek';

  @override
  String get noProject => 'Tidak ada proyek';

  @override
  String get allTickets => 'Semua tiket';

  @override
  String get projectNamePlaceholder => 'Nama proyek';

  @override
  String get projectDescriptionPlaceholder => 'Deskripsi (opsional)';

  @override
  String get projectColorLabel => 'Warna';

  @override
  String get noProjectsYet => 'Belum ada proyek';

  @override
  String get projectTicketsEmpty => 'Belum ada tiket di proyek ini';

  @override
  String get createProject => 'Buat proyek';

  @override
  String projectProgress(int done, int total) {
    return '$done dari $total selesai';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Hapus \"$name\"? Tiketnya tetap ada dan dilepas dari proyek.';
  }

  @override
  String get projectStatusActive => 'Aktif';

  @override
  String get projectStatusCompleted => 'Selesai';

  @override
  String get projectStatusArchived => 'Diarsipkan';

  @override
  String get markProjectCompleted => 'Tandai selesai';

  @override
  String get markProjectActive => 'Tandai aktif';

  @override
  String get archiveProject => 'Arsipkan';

  @override
  String get restoreProject => 'Pulihkan';

  @override
  String get relations => 'Relasi';

  @override
  String get relateTo => 'Hubungkan ke';

  @override
  String get relationSubIssueOf => 'Sub-isu dari…';

  @override
  String get relationParentOf => 'Induk dari…';

  @override
  String get relationBlockedBy => 'Diblokir oleh…';

  @override
  String get relationBlocking => 'Memblokir…';

  @override
  String get relationRelatedTo => 'Terkait dengan…';

  @override
  String get relationDuplicateOf => 'Duplikat dari…';

  @override
  String get relationGroupParent => 'Induk';

  @override
  String get relationGroupSubIssues => 'Sub-tiket';

  @override
  String get relationGroupBlockedBy => 'Diblokir oleh';

  @override
  String get relationGroupBlocking => 'Memblokir';

  @override
  String get relationGroupRelated => 'Terkait';

  @override
  String get relationGroupDuplicateOf => 'Duplikat dari';

  @override
  String get relationGroupDuplicatedBy => 'Diduplikasi oleh';

  @override
  String get copyId => 'Salin ID';

  @override
  String get ticketIdCopied => 'ID tiket disalin';

  @override
  String get searchTicketsHint => 'Cari tiket…';

  @override
  String get noMatchingTickets => 'Tidak ada tiket yang cocok';

  @override
  String get clearAll => 'Hapus semua';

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
    return '$_temp0 menunggu tinjauan Anda di $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Ubah nama ruang kerja dan tandanya — pilih satu di kiri untuk mengedit.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repo',
      one: '1 repo',
      zero: 'Tanpa repo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members anggota',
      one: '1 anggota',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Anggota';

  @override
  String get identity => 'Identitas';

  @override
  String get uploadImage => 'Unggah gambar';

  @override
  String get failedToSaveLogo =>
      'Gagal menyimpan gambar logo. Pastikan aplikasi dapat membaca file yang dipilih.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG, atau GIF hingga 2 MB. Jika tidak, kami memakai inisial ruang kerja.';

  @override
  String get workspaceNameFieldHelp =>
      'Ditampilkan di switcher, breadcrumb, dan setiap layar.';

  @override
  String get dangerZone => 'Zona berbahaya';

  @override
  String get deleteThisWorkspace => 'Hapus ruang kerja ini';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Menghapus $name secara permanen, termasuk koneksi repositori, agen, dan memorinya. Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get discard => 'Buang';

  @override
  String discardChangesQuestion(String name) {
    return 'Buang perubahan yang belum disimpan pada $name?';
  }

  @override
  String get workspaceUpdated => 'Ruang kerja diperbarui';

  @override
  String get editTitle => 'Edit judul';

  @override
  String get editDescription => 'Edit deskripsi';

  @override
  String get addDescription => 'Tambah deskripsi';

  @override
  String get prTitlePlaceholder => 'Judul';

  @override
  String get prBodyPlaceholder => 'Tulis deskripsi';

  @override
  String get write => 'Tulis';

  @override
  String get overview => 'Ikhtisar';

  @override
  String get noFilesChanged => 'Tidak ada file yang diubah';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Pratinjau';

  @override
  String get imageDiffModeTwoUp => 'Berdampingan';

  @override
  String get imageDiffModeSwipe => 'Geser';

  @override
  String get imageDiffModeDifference => 'Perbedaan';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% berubah';
  }

  @override
  String get imageDiffPictures => 'Gambar';

  @override
  String get imageDiffSource => 'Sumber';

  @override
  String get imageDiffDeleted => 'Dihapus';

  @override
  String get imageDiffAdded => 'Ditambahkan';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'L: ${width}px | T: ${height}px';
  }

  @override
  String get outdated => 'Usang';

  @override
  String get outdatedComments => 'Komentar usang';

  @override
  String outdatedCountLabel(int count) {
    return '$count usang';
  }

  @override
  String get prTemplateLabel => 'Template';

  @override
  String get prTemplateDefault => 'Default';

  @override
  String get addReviewers => 'Tambah peninjau';

  @override
  String get reRequestReview => 'Minta peninjauan ulang';

  @override
  String reRequestReviewFor(String label) {
    return 'Minta peninjauan ulang dari $label';
  }

  @override
  String get addAssignees => 'Tambah penerima tugas';

  @override
  String get addLabels => 'Tambah label';

  @override
  String get searchLabels => 'Cari label…';

  @override
  String get noMatchingLabels => 'Tidak ada label yang cocok';

  @override
  String removeLabel(String label) {
    return 'Hapus $label';
  }

  @override
  String get searchUsers => 'Cari orang…';

  @override
  String get searchReviewers => 'Cari orang dan tim…';

  @override
  String get usersSectionLabel => 'Orang';

  @override
  String get userStatusBusy => 'Sibuk';

  @override
  String get teamsSectionLabel => 'Tim';

  @override
  String get suggestedReviewers => 'Peninjau yang disarankan';

  @override
  String get noMatchingUsers => 'Tidak ada orang yang cocok';

  @override
  String get noMatchingReviewers => 'Tidak ada yang cocok';

  @override
  String get requiredByCodeOwners => 'Wajib menurut code owners';

  @override
  String get reviewRequestedWhenReady =>
      'Tinjauan diminta setelah ditandai siap';

  @override
  String get codeOwnerOfFile => 'Anda code owner file ini';

  @override
  String get prFilterOwnedFilesOnly => 'Hanya file tempat saya code owner';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'via $login';
  }

  @override
  String get team => 'Tim';

  @override
  String get markdownBold => 'Tebal';

  @override
  String get markdownItalic => 'Miring';

  @override
  String get markdownHeading => 'Judul';

  @override
  String get markdownBulletList => 'Daftar berpoin';

  @override
  String get markdownChecklist => 'Daftar centang';

  @override
  String get markdownCode => 'Kode';

  @override
  String get markdownLink => 'Tautan';

  @override
  String get markdownQuote => 'Kutipan';

  @override
  String get markdownTabIndentHint =>
      'Tab membuat indentasi di sini. Tekan Esc, lalu Tab untuk pindah ke kontrol berikutnya.';

  @override
  String get messageAuthorYou => 'Anda';

  @override
  String systemMessageLabel(String content) {
    return 'Sistem: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Coba lagi unggahan $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Pilih $name';
  }

  @override
  String get linkPullRequest => 'Tautkan pull request';

  @override
  String get addRelation => 'Tambah relasi';

  @override
  String get playbackPosition => 'Posisi pemutaran';

  @override
  String get prNewChangesRefreshDiff => 'Perubahan baru — Segarkan diff';

  @override
  String get notificationsDeliverySchedule => 'Jadwal pengiriman';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Cara notifikasi yang tidak mendesak dikelompokkan dan dikirim.';

  @override
  String get notificationsDeliveryRealtime => 'Real-time';

  @override
  String get notificationsDeliveryEvery2Hours => 'Setiap 2 jam';

  @override
  String get notificationsDeliveryDailyDigest => 'Ringkasan harian';

  @override
  String get notificationsQuietHours => 'Jam tenang';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Notifikasi tidak mendesak ditahan $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Notifikasi tidak mendesak dikirim kapan saja.';

  @override
  String get toolCalls => 'Panggilan alat';

  @override
  String get markdownSupported => 'Markdown didukung';

  @override
  String get markdownAttachImages => 'Klik untuk menambah gambar';

  @override
  String failedToUpdateTitle(String error) {
    return 'Tidak bisa memperbarui judul: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Tidak bisa memperbarui deskripsi: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Tidak bisa memperbarui reviewer: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Tidak bisa memperbarui assignee: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Tidak dapat memperbarui label: $error';
  }

  @override
  String get discardChangesConfirm => 'Buang perubahan?';

  @override
  String get newPr => 'PR baru';

  @override
  String get openPullRequest => 'Buka pull request';

  @override
  String get composePrSubtitle =>
      'Dari branch yang sudah Anda push — tanpa agen atau tiket';

  @override
  String get createAsDraft => 'Buat sebagai draf';

  @override
  String get composePrPickBranches =>
      'Pilih branch basis dan pembanding untuk melihat pratinjau perubahan.';

  @override
  String get composePrNothingToCompare =>
      'Tidak ada perubahan antara branch ini.';

  @override
  String get repository => 'Repositori';

  @override
  String get baseBranchLabel => 'Basis';

  @override
  String get compareBranchLabel => 'Bandingkan';

  @override
  String get selectBranch => 'Pilih branch';

  @override
  String get navMeetings => 'Rapat';

  @override
  String get meetingsNoWorkspace => 'Pilih ruang kerja untuk melihat rapat.';

  @override
  String get meetingsEmpty => 'Belum ada rapat';

  @override
  String get meetingsEmptyHint =>
      'Rekam rapat pertama Anda — audio tetap di perangkat ini dan agen mengubahnya menjadi catatan, keputusan, dan item tindakan.';

  @override
  String get meetingNotesHint =>
      'Tulis catatan singkat — agen mengembangkannya setelah rapat.';

  @override
  String get meetingSpeakerMe => 'Anda';

  @override
  String get meetingStatusRecording => 'Merekam';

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
      'Direkam dan ditranskripsi di perangkat ini, lalu diringkas oleh agen.';

  @override
  String get meetingsRecordMeeting => 'Rekam rapat';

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
  String get meetingsLiveOpen => 'Buka rekaman';

  @override
  String get meetingTemplateShort => 'Templat';

  @override
  String get meetingsFilterAll => 'Semua';

  @override
  String get meetingsFilterDone => 'Selesai';

  @override
  String get meetingsFilterProcessing => 'Memproses';

  @override
  String get meetingsSearchHint => 'Filter menurut judul, orang, aplikasi…';

  @override
  String get meetingsBucketToday => 'Hari ini';

  @override
  String get meetingsBucketYesterday => 'Kemarin';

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
  String get meetingsTranscribing => 'mentranskripsi & merangkum…';

  @override
  String get meetingsOpenAction => 'Buka';

  @override
  String get meetingsStopProcessing => 'Berhenti';

  @override
  String get meetingsStillTranscribing =>
      'Masih mentranskripsi — ringkasan muncul setelah selesai.';

  @override
  String get meetingsNoMatch => 'Tidak ada rapat yang cocok';

  @override
  String get meetingsNoMatchHint => 'Coba filter atau kata pencarian lain.';

  @override
  String get meetingBackAllMeetings => 'Semua rapat';

  @override
  String get meetingReRunSummary => 'Jalankan ulang ringkasan';

  @override
  String get meetingExport => 'Ekspor';

  @override
  String get meetingAugmentingBanner =>
      'Melengkapi catatan dari transkrip — mengekstrak keputusan dan item tindakan…';

  @override
  String get meetingTabNotes => 'Catatan';

  @override
  String get meetingTabTranscript => 'Transkrip';

  @override
  String get meetingTabActionItems => 'Item tindakan';

  @override
  String get meetingTabDecisions => 'Keputusan';

  @override
  String get meetingNotesEnhancedToggle => 'Disempurnakan';

  @override
  String get meetingNotesYoursToggle => 'Catatan Anda';

  @override
  String get meetingEnhancedByAgent =>
      'Disempurnakan oleh agen · dari transkrip';

  @override
  String get meetingEnhancedPending => 'Agen masih mengerjakan ringkasan ini.';

  @override
  String get meetingNotesEmpty => 'Belum ada catatan yang disempurnakan.';

  @override
  String get meetingNotesSavedLocally => 'Disimpan secara lokal';

  @override
  String get meetingNotesSaving => 'Menyimpan…';

  @override
  String get meetingViewFullTranscript => 'Lihat transkrip lengkap';

  @override
  String get meetingTranscriptSearchHint => 'Cari di transkrip…';

  @override
  String get meetingSpeakerEveryone => 'Semua orang';

  @override
  String get meetingSpeakerOthers => 'Lainnya';

  @override
  String get meetingTranscriptEmpty => 'Belum ada transkrip.';

  @override
  String get meetingActionItemsEmpty =>
      'Tidak ada item tindakan yang diekstrak.';

  @override
  String get meetingActionItemFrom => 'dari rapat ini';

  @override
  String get meetingCreateTicket => 'Buat tiket';

  @override
  String meetingTicketCreated(String key) {
    return 'Tiket $key dibuat dan dikirim.';
  }

  @override
  String get meetingTicketFailed => 'Tidak dapat membuat tiket.';

  @override
  String get meetingDecisionsEmpty => 'Tidak ada keputusan yang dicatat.';

  @override
  String get meetingEditTitle => 'Edit judul';

  @override
  String get meetingTitleLabel => 'Judul';

  @override
  String get meetingAddActionItem => 'Tambah item tindakan';

  @override
  String get meetingEditActionItem => 'Edit item tindakan';

  @override
  String get meetingDeleteActionItem => 'Hapus item tindakan';

  @override
  String get meetingActionItemContentLabel => 'Item tindakan';

  @override
  String get meetingActionItemContentHint => 'Apa yang perlu dilakukan?';

  @override
  String get meetingActionItemOwnerLabel => 'Pemilik';

  @override
  String get meetingActionItemOwnerHint =>
      'Siapa yang bertanggung jawab? (opsional)';

  @override
  String get meetingAddDecision => 'Tambah keputusan';

  @override
  String get meetingEditDecision => 'Edit keputusan';

  @override
  String get meetingDeleteDecision => 'Hapus keputusan';

  @override
  String get meetingDecisionContentLabel => 'Keputusan';

  @override
  String get meetingDecisionContentHint => 'Apa yang diputuskan?';

  @override
  String get meetingReRunStarted =>
      'Menjalankan ulang peringkas pada transkrip…';

  @override
  String get meetingReRunNoTranscript => 'Belum ada transkrip untuk diringkas.';

  @override
  String get meetingNotesEmptyDescription =>
      'Buat dari transkrip, atau tulis sendiri.';

  @override
  String get meetingNotesGenerate => 'Buat catatan';

  @override
  String get meetingNotesWriteOwn => 'Tulis sendiri';

  @override
  String get meetingNothingTranscribed => 'Tidak ada yang ditranskripsi.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Tidak ada transkrip untuk diringkas, tetapi Anda tetap bisa menyimpan catatan sendiri.';

  @override
  String get meetingOverviewSpeakers => 'Pembicara';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Waktu bicara per pembicara muncul setelah ada transkrip.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count lainnya';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share waktu bicara, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Semua item tindakan sudah selesai.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Lihat semua ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Catatan disalin ke papan klip sebagai Markdown.';

  @override
  String get meetingExportSaved => 'Rapat diekspor.';

  @override
  String meetingExportFailed(String error) {
    return 'Ekspor gagal: $error';
  }

  @override
  String get meetingExportNothing => 'Belum ada yang bisa diekspor.';

  @override
  String get meetingPlaybackPlay => 'Putar';

  @override
  String get meetingPlaybackPause => 'Jeda';

  @override
  String get meetingPlaybackUnavailable =>
      'Pemutaran audio tidak tersedia di perangkat ini.';

  @override
  String get meetingDetectedTitle => 'Rapat terdeteksi';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Sepertinya \"$label\" sedang berlangsung. Rekam?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Sepertinya ada rapat yang sedang berlangsung. Rekam?';

  @override
  String get meetingDetectedDismiss => 'Abaikan';

  @override
  String get meetingAutoStopTitle =>
      'Rapat ini sepertinya sudah selesai. Hentikan rekaman?';

  @override
  String get meetingAutoStopStop => 'Berhenti';

  @override
  String get meetingAutoStopKeep => 'Tetap merekam';

  @override
  String get meetingAutoDetect => 'Deteksi rapat otomatis';

  @override
  String get meetingAutoDetectDescription =>
      'Pantau kalender dan aplikasi konferensi, lalu tawarkan merekam saat rapat dimulai.';

  @override
  String get meetingsRecordingCrumb => 'Merekam…';

  @override
  String get meetingRecordTitleHint => 'Judul rapat';

  @override
  String get meetingRecordTappingLabel => 'Menyadap:';

  @override
  String get meetingRecordMic => 'Mik';

  @override
  String get meetingRecordSystemAudio => 'Audio sistem';

  @override
  String get meetingRecordPause => 'Jeda';

  @override
  String get meetingRecordResume => 'Lanjutkan';

  @override
  String get meetingRecordStop => 'Hentikan & rangkum';

  @override
  String get meetingRecordYourNotes => 'Catatan Anda';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Ketik sambil mendengarkan. Beberapa fragmen sudah cukup — setelah dihentikan, agen mengembangkannya memakai transkrip.';

  @override
  String get meetingRecordLiveTranscript => 'Transkrip langsung';

  @override
  String get meetingRecordDecoding => 'dekode di perangkat';

  @override
  String get meetingRecordListening =>
      'Mendengarkan… ucapan muncul di sini dalam satu-dua detik, ditandai Anda / Orang lain.';

  @override
  String get meetingRecordPausedHint =>
      'Dijeda — audio diabaikan sampai Anda lanjutkan.';

  @override
  String get meetingRecordNotActive => 'Tidak ada rekaman aktif.';

  @override
  String get meetingHudRecording => 'merekam';

  @override
  String get meetingHudPaused => 'dijeda';

  @override
  String get meetingHudOpen => 'Buka';

  @override
  String get meetingHudStop => 'Hentikan';

  @override
  String get meetingToolbarPopOut => 'Keluarkan';

  @override
  String get meetingToolbarHoldToStop => 'Tahan untuk menghentikan rekaman';

  @override
  String get meetingToolbarSemanticLabel => 'Bilah alat rekaman rapat';

  @override
  String get orchestrate => 'Orkestrasikan';

  @override
  String get messageFailed => 'Eksekusi gagal';

  @override
  String get turnLimitReached =>
      'Berhenti di batas giliran — balas untuk lanjut';

  @override
  String get retried => 'Dicoba ulang';

  @override
  String replyingTo(String name) {
    return 'membalas $name';
  }

  @override
  String get transcriptThinking => 'Berpikir…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Berpikir selama $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Menyunting…';

  @override
  String get transcriptStatusReadingFiles => 'Membaca file…';

  @override
  String get transcriptStatusSearching => 'Mencari codebase…';

  @override
  String get transcriptStatusRunningCommands => 'Menjalankan perintah…';

  @override
  String get transcriptStatusResponding => 'Menanggapi…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Menjalankan $tool…';
  }

  @override
  String get transcriptInput => 'Masukan';

  @override
  String get transcriptOutput => 'Keluaran';

  @override
  String get transcriptErrorLabel => 'Galat';

  @override
  String get transcriptSandboxBlocked => 'Sandbox memblokir suatu tindakan';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Tampilkan output lengkap (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Tampilkan semua $count baris';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Menampilkan $count baris pertama';
  }

  @override
  String get transcriptGrepNoMatches => 'Tidak ada hasil';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches hasil',
      one: '1 hasil',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files file',
      one: '1 file',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Orang $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Ganti nama pembicara';

  @override
  String get meetingRenameSpeakerTitle => 'Ganti nama pembicara';

  @override
  String get meetingSpeakerNameLabel => 'Nama';

  @override
  String get meetingSpeakerSuggestFromCalendar => 'Dari undangan rapat ini';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Terapkan ke semua blok dari pembicara ini';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Jika nonaktif, hanya baris yang dipilih yang diganti namanya.';

  @override
  String get meetingLinkEvent => 'Tautkan ke acara';

  @override
  String get meetingChangeEvent => 'Ubah acara';

  @override
  String get meetingLinkEventTitle => 'Tautkan ke acara kalender';

  @override
  String get meetingLinkEventSearchHint => 'Cari acara';

  @override
  String get meetingLinkEventEmpty => 'Tidak ada acara kalender terdekat';

  @override
  String get meetingUnlinkEvent => 'Hapus tautan';

  @override
  String get calendarLinkExistingMeeting => 'Tautkan ke rapat yang ada';

  @override
  String get calendarLinkMeetingTitle => 'Tautkan rapat';

  @override
  String get calendarLinkMeetingSearchHint => 'Cari rapat';

  @override
  String get calendarLinkMeetingEmpty => 'Tidak ada rapat untuk ditautkan';

  @override
  String get meetingRenameSpeakerFailed =>
      'Tidak dapat mengganti nama pembicara';

  @override
  String get calendarLinkUpdateFailed =>
      'Tidak dapat memperbarui tautan kalender';

  @override
  String get rename => 'Ganti nama';

  @override
  String get notNow => 'Nanti saja';

  @override
  String get meetingSaveVoiceProfileTitle => 'Simpan profil suara?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Kenali $name secara otomatis di rapat mendatang dengan menyimpan sidik suaranya.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Profil suara $name disimpan';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Tidak dapat menyimpan profil suara';

  @override
  String get voiceProfilesSection => 'Profil suara';

  @override
  String get voiceProfilesDescription =>
      'Suara tersimpan dikenali secara otomatis di rapat mendatang.';

  @override
  String get voiceProfilesEmpty =>
      'Belum ada suara tersimpan. Beri nama pembicara di transkrip rapat, lalu pilih \"Simpan profil suara\".';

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
  String get renameVoiceProfileTitle => 'Ganti nama profil suara';

  @override
  String get deleteVoiceProfileTitle => 'Hapus profil suara?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Berhenti mengenali $name? Sidik suara tersimpannya dihapus. Nama yang sudah diterapkan di rapat sebelumnya tetap dipertahankan.';
  }

  @override
  String get connectedLabel => 'Terhubung';

  @override
  String get ideTabGeneral => 'Umum';

  @override
  String get ideTabExplorer => 'Penjelajah';

  @override
  String get ideTabSourceControl => 'Kontrol sumber';

  @override
  String get generalSectionTodos => 'Todo';

  @override
  String get generalSectionGoals => 'Tujuan';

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
  String get goalRunStatusBudgetExhausted => 'Anggaran habis';

  @override
  String get goalRunPause => 'Jeda tujuan';

  @override
  String get goalRunResume => 'Lanjutkan tujuan';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Lanjutkan · naikkan batas ke $cap';
  }

  @override
  String get goalRunStop => 'Hentikan tujuan';

  @override
  String get generalSectionAgents => 'Agen';

  @override
  String get generalSectionTerminals => 'Terminal';

  @override
  String get generalTodosEmpty => 'Belum ada todo';

  @override
  String agentsPanelStopChild(String title) {
    return 'Hentikan $title';
  }

  @override
  String get agentMessageKindQuestion => 'Pertanyaan';

  @override
  String get agentMessageKindAnswer => 'Jawaban';

  @override
  String get agentMessageKindProgress => 'Progres';

  @override
  String get agentMessageKindReport => 'Laporan';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Pesan dari $from ke $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Buka $title';
  }

  @override
  String get generalTerminalsEmpty => 'Tidak ada terminal yang terbuka';

  @override
  String get generalSectionBrowsers => 'Browser';

  @override
  String get generalSectionComputers => 'Komputer';

  @override
  String get generalBrowsersEmpty => 'Tidak ada browser yang terbuka';

  @override
  String get generalComputersEmpty => 'Tidak ada komputer yang terbuka';

  @override
  String get generalSectionPhones => 'Ponsel';

  @override
  String get generalPhonesEmpty => 'Tidak ada ponsel yang terbuka';

  @override
  String get pauseAgent => 'Jeda agen';

  @override
  String get resumeAgent => 'Lanjutkan agen';

  @override
  String get agentCannotPause => 'Agen ini tidak dapat dijeda — hentikan saja.';

  @override
  String get goalClear => 'Hapus tujuan';

  @override
  String get undoLabelGoalClear => 'hapus tujuan';

  @override
  String get todoStatusPending => 'Belum dimulai';

  @override
  String get todoStatusInProgress => 'Sedang dikerjakan';

  @override
  String get todoStatusCompleted => 'Selesai';

  @override
  String get reorderTodo => 'Ubah urutan todo';

  @override
  String get focusTerminal => 'Fokuskan terminal';

  @override
  String get focusMachine => 'Fokuskan mesin';

  @override
  String get focusBrowser => 'Fokuskan browser';

  @override
  String get todoEditorTitle => 'Edit todo';

  @override
  String get todoEditorHint =>
      'Satu item per baris. Gunakan - [ ] untuk belum dimulai, - [~] untuk sedang dikerjakan, - [x] untuk selesai.';

  @override
  String get todoNeedsText => 'Tambahkan teks setelah perintah';

  @override
  String get todoNotFound => 'Tidak ada todo yang cocok';

  @override
  String get todoCleared => 'Daftar todo dikosongkan';

  @override
  String get todoNothingToCopy => 'Tidak ada yang disalin';

  @override
  String todoAdded(String content) {
    return 'Menambahkan \"$content\"';
  }

  @override
  String todoStarted(String content) {
    return 'Memulai \"$content\"';
  }

  @override
  String todoCompleted(String content) {
    return 'Menyelesaikan \"$content\"';
  }

  @override
  String todoRemoved(String content) {
    return 'Menghapus \"$content\"';
  }

  @override
  String todoCopied(int count) {
    return 'Menyalin $count item';
  }

  @override
  String todoImported(int count) {
    return 'Mengimpor $count item';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Perintah todo tidak dikenal \"$name\"';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Tutup tab';

  @override
  String get ideReopenClosedTab => 'Buka kembali tab yang ditutup';

  @override
  String get ideSplitEditor => 'Pisahkan editor';

  @override
  String get ideSplitRight => 'Pisahkan ke kanan';

  @override
  String get ideSplitDown => 'Pisahkan ke bawah';

  @override
  String get ideSplitLeft => 'Pisahkan ke kiri';

  @override
  String get ideSplitUp => 'Pisahkan ke atas';

  @override
  String get ideCloseGroup => 'Tutup grup';

  @override
  String get ideCloseOthers => 'Tutup yang lain';

  @override
  String get ideCloseToRight => 'Tutup ke kanan';

  @override
  String get ideCloseSaved => 'Tutup yang tersimpan';

  @override
  String get ideCloseAll => 'Tutup semua';

  @override
  String get ideSplit => 'Pisahkan';

  @override
  String get ideToggleSidebar => 'Alihkan sidebar';

  @override
  String get ideNewTab => 'Buka editor';

  @override
  String get ideNewTabMenu => 'Tab baru';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Tinjau kode ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Kembalikan perubahan';

  @override
  String get ideRevertUntracked =>
      'File yang belum dilacak tidak dapat dikembalikan';

  @override
  String get ideRevertFailed =>
      'File tidak dapat dikembalikan. Pohon kerja percakapan mungkin tidak tersedia.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0 tidak dapat dikembalikan (belum dilacak).';
  }

  @override
  String get ideSearchMatchCase => 'Cocokkan huruf besar/kecil';

  @override
  String get ideSearchWholeWord => 'Kata utuh';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Filter pencarian';

  @override
  String get ideSearchFilesToInclude => 'File yang disertakan';

  @override
  String get ideSearchFilesToExclude => 'File yang dikecualikan';

  @override
  String get ideNoOpenTabs => 'Tidak ada tab terbuka — gunakan + untuk membuka';

  @override
  String get ideBrowserAddressHint => 'Masukkan alamat atau cari';

  @override
  String get ideSimpleWebBrowser => 'Browser web sederhana';

  @override
  String get ideWebBrowser => 'Browser web';

  @override
  String get ideBrowserEnterUrl =>
      'Masukkan URL di bilah alamat untuk mulai menelusuri';

  @override
  String get ideCodeServer => 'Editor';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Simpan perubahan ke $fileName?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Perubahan Anda akan hilang jika tidak disimpan.';

  @override
  String get ideDontSave => 'Jangan simpan';

  @override
  String get editorAutoSave => 'Simpan otomatis';

  @override
  String get editorAutoSaveDescription =>
      'Simpan perubahan secara otomatis di editor tertanam.';

  @override
  String get editorAutoSaveOff => 'Nonaktif';

  @override
  String get editorAutoSaveAfterDelay => 'Setelah jeda';

  @override
  String get editorAutoSaveOnFocusChange => 'Saat fokus berubah';

  @override
  String get ideCodeServerUnavailable =>
      'code-server tidak tersedia di server ini';

  @override
  String get ideCodeServerUnavailableHint =>
      'Instal code-server (coder/code-server) di host server, lalu buka kembali editor.';

  @override
  String get ideCodeServerInstalling => 'Menyiapkan editor…';

  @override
  String get ideCodeServerOpenInBrowser => 'Buka editor di browser';

  @override
  String get ideCodeServerError => 'Tidak dapat membuka editor';

  @override
  String get paneSuspendedCaption =>
      'Ditangguhkan untuk menghemat sumber daya — dimuat ulang saat difokuskan';

  @override
  String get ideFolderLoadFailed => 'Tidak dapat memuat folder ini';

  @override
  String get ideFileSearchFailed => 'Tidak dapat mencari file';

  @override
  String get ideSearchInFiles => 'Cari dalam file';

  @override
  String get ideNoContentMatches => 'Tidak ada hasil';

  @override
  String get ideSourceControlCreatePr => 'Buat pull request';

  @override
  String get ideSourceControlNoChanges => 'Tidak ada perubahan';

  @override
  String get noReposInConversation => 'Tidak ada repositori di percakapan ini';

  @override
  String get ideSourceControlNoSpace =>
      'Buka percakapan untuk melihat perubahannya';

  @override
  String get ideFileLoading => 'Memuat…';

  @override
  String get ideFileBinary => 'File biner';

  @override
  String get mcpApprovalMode => 'Persetujuan alat';

  @override
  String get mcpApprovalModeDescription =>
      'Tindakan mana dari alat Control Center sendiri, yang dipanggil melalui endpoint MCP-nya atau oleh agennya, yang berjalan tanpa bertanya. Pembacaan selalu diizinkan; tingkat yang lebih tinggi meminta konfirmasi. Server di dalam run mengikuti kebijakan tindakan run tersebut.';

  @override
  String get mcpApprovalAlwaysAsk => 'Selalu tanya';

  @override
  String get mcpApprovalWrite => 'Setujui penulisan otomatis';

  @override
  String get mcpApprovalYolo => 'Setujui semua otomatis';

  @override
  String get mcpReconnect => 'Hubungkan kembali';

  @override
  String get mcpStatusConnected => 'Terhubung';

  @override
  String get mcpStatusConnecting => 'Menghubungkan…';

  @override
  String get mcpStatusNeedsAuth => 'Perlu otorisasi';

  @override
  String get mcpStatusFailed => 'Gagal';

  @override
  String get mcpStatusCircuitOpen => 'Dijeda';

  @override
  String get mcpStatusDisabled => 'Nonaktif';

  @override
  String get providersAndModels => 'Penyedia & model';

  @override
  String get providersAndModelsDescription =>
      'Daftar semua penyedia yang dapat digunakan agen bawaan — atur kunci API atau masuk dengan browser, lihat model dan harga setiap penyedia yang terhubung, dan tentukan penyedia mana yang boleh digunakan ruang kerja ini.';

  @override
  String get syncNow => 'Sinkronkan sekarang';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Sinkronisasi selesai — $applied diterapkan, $failed gagal';
  }

  @override
  String syncNowFailed(String error) {
    return 'Sinkronisasi gagal: $error';
  }

  @override
  String get denied => 'Ditolak';

  @override
  String get allowed => 'Diizinkan';

  @override
  String allowProviderSemantic(String provider) {
    return 'Izinkan $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Diaktifkan lewat $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output per 1 juta';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens konteks';
  }

  @override
  String get subscriptionUsage => 'Pemakaian langganan';

  @override
  String get subscriptionUsageUnavailable => 'Tidak tersedia';

  @override
  String get subscriptionUsageExhausted => 'Kuota habis';

  @override
  String get subscriptionUsageSignInRequired => 'Masuk lagi';

  @override
  String get subscriptionUsageSignInExpired =>
      'Sesi masuk kedaluwarsa, diperbarui pada run berikutnya';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% terpakai';
  }

  @override
  String resetsIn(String duration) {
    return 'Diatur ulang dalam $duration';
  }

  @override
  String get feedbackHelpful => 'Ini membantu';

  @override
  String get feedbackNotHelpful => 'Ini tidak membantu';

  @override
  String get modeAgent => 'Agen';

  @override
  String get modePlan => 'Rencana';

  @override
  String get modeReview => 'Tinjauan';

  @override
  String get modeOrchestrate => 'Orkestrasi';

  @override
  String get modeAgentDescription =>
      'Mengerjakan tugasnya sendiri: membaca, mengedit file, dan menjalankan perintah.';

  @override
  String get modePlanDescription =>
      'Membaca dan mengusulkan rencana untuk Anda setujui. Tidak mengubah apa pun sampai Anda menyetujuinya.';

  @override
  String get modeReviewDescription =>
      'Meninjau pekerjaan dan melaporkan temuan. Tidak mengubah apa pun.';

  @override
  String get modeOrchestrateDescription =>
      'Mendelegasikan pekerjaan ke percakapan anak dan mengawasinya. Tidak dapat mengedit file atau menjalankan perintah sendiri.';

  @override
  String get editorTheme => 'Tema editor';

  @override
  String get editorThemeDescription =>
      'Impor tema warna VS Code agar diff dan editor tertanam cocok dengan IDE Anda.';

  @override
  String get editorThemePasteHint => 'Tempel isi file JSON tema warna VS Code';

  @override
  String get editorThemeImported => 'Tema diimpor';

  @override
  String get editorThemeInvalid => 'Ini bukan tema VS Code yang valid';

  @override
  String get importTheme => 'Impor tema';

  @override
  String get clearTheme => 'Hapus tema';

  @override
  String get openInDiffViewer => 'Buka di penampil diff';

  @override
  String get shellCommand => 'Perintah';

  @override
  String get shellOutput => 'Keluaran';

  @override
  String get revertToHere => 'Kembalikan ke sini';

  @override
  String get revertConfirmBody =>
      'Sembunyikan pesan setelah titik ini dan batalkan perubahan file agen ke giliran ini? Anda bisa membatalkannya.';

  @override
  String get revert => 'Kembalikan';

  @override
  String get revertedToHere => 'Dikembalikan ke sini';

  @override
  String get nothingToRevert => 'Tidak ada yang dikembalikan';

  @override
  String get undoRevert => 'Batalkan pengembalian';

  @override
  String get revertUndone => 'Pengembalian dibatalkan';

  @override
  String get systemBehavior => 'Perilaku sistem';

  @override
  String get keepAwakeTitle => 'Jaga komputer tetap aktif saat agen berjalan';

  @override
  String get keepAwakeOnSubtitle =>
      'Komputer tidak akan tidur saat agen bekerja';

  @override
  String get keepAwakeOffSubtitle =>
      'Komputer bisa tidur meskipun agen sedang bekerja';

  @override
  String get spaces => 'Ruang';

  @override
  String get spacesHomeDescription =>
      'Pilih ruang dari daftar, atau buat yang baru.';

  @override
  String get noSpacesYet => 'Belum ada ruang';

  @override
  String get newSpace => 'Ruang baru';

  @override
  String get spaceName => 'Nama ruang';

  @override
  String get spaceReposHint => 'Repo yang disertakan';

  @override
  String get newSpaceFolder => 'Folder baru';

  @override
  String get folderName => 'Nama folder';

  @override
  String get spaceFolderNone => 'Tanpa folder';

  @override
  String get spaceFolderField => 'Folder';

  @override
  String get renameSpaceFolder => 'Ubah nama folder';

  @override
  String get deleteSpaceFolder => 'Hapus folder';

  @override
  String get moveSpaceToFolder => 'Pindahkan ke folder';

  @override
  String get removeSpaceFromFolder => 'Keluarkan dari folder';

  @override
  String get spaceFolderActions => 'Tindakan folder';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Menghapus ruang secara permanen akan menghapus pesan dan direktori kerja ruang tersebut untuk semua orang. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get deleteSpacesInFolder => 'Hapus permanen ruang dalam folder ini';

  @override
  String get deleteFolderAndSpaces => 'Hapus folder dan ruang';

  @override
  String get keepSpacesInFolder =>
      'Jika tidak, ruang akan tetap berada di luar folder.';

  @override
  String get noSpaceFoldersYet => 'Belum ada folder';

  @override
  String get spaceFolderPin => 'Sematkan folder';

  @override
  String get spaceFolderUnpin => 'Lepas sematan folder';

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
  String get spaceFolderEmojiHint => 'Ketik atau tempel emoji';

  @override
  String get spaceFolderMonogramHint => 'Satu sampai tiga huruf';

  @override
  String get spaceFolderRemoveIcon => 'Hapus ikon';

  @override
  String get spaceFolderNoIconsMatch => 'Tidak ada ikon yang cocok';

  @override
  String get spaceFolderColor => 'Warna';

  @override
  String get spaceFolderColorNeutral => 'Default';

  @override
  String get spaceFolderColorRed => 'Merah';

  @override
  String get spaceFolderColorOrange => 'Oranye';

  @override
  String get spaceFolderColorAmber => 'Kuning amber';

  @override
  String get spaceFolderColorGreen => 'Hijau';

  @override
  String get spaceFolderColorTeal => 'Teal';

  @override
  String get spaceFolderColorBlue => 'Biru';

  @override
  String get spaceFolderColorPurple => 'Ungu';

  @override
  String get spaceFolderColorPink => 'Merah muda';

  @override
  String get spaceFolderPinnedTooltip => 'Disematkan';

  @override
  String get spaceFolderSharedTooltip => 'Dibagikan';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Bagikan \"$name\"';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Pribadi sampai Anda membagikannya. Orang yang Anda bagikan dapat membuka ruang di dalamnya, sejauh izin akses repositori mereka mengizinkan.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Semua orang di ruang kerja ini dapat melihat folder ini';

  @override
  String get spaceFolderShareAddPerson => 'Tambahkan orang';

  @override
  String get spaceFolderShareRole => 'Peran';

  @override
  String get sidebarMoveUp => 'Pindahkan ke atas';

  @override
  String get sidebarMoveDown => 'Pindahkan ke bawah';

  @override
  String get spaceSortTooltip => 'Urutkan ruang';

  @override
  String get spaceSortSection => 'Urutkan berdasarkan';

  @override
  String get spaceSortLastUserMessage => 'Pesan pengguna terakhir';

  @override
  String get spaceSortCreatedAt => 'Waktu dibuat';

  @override
  String get spaceSortManual => 'Manual';

  @override
  String get spaceFolderDenied => 'Anda tidak dapat mengubah folder ini.';

  @override
  String get spaceFolderLocked =>
      'Hanya orang yang dapat mengedit folder ini, atau membagikan ruang, yang dapat mengeluarkannya.';

  @override
  String get spaceFolderNeedsShare =>
      'Memindahkan ruang ini akan mengubah siapa yang dapat membacanya. Hanya orang yang dapat membagikan ruang yang dapat melakukannya.';

  @override
  String get spaceFolderActionFailed => 'Tidak dapat memperbarui folder.';

  @override
  String get ideSourceControl => 'Kontrol sumber';

  @override
  String get stagedChanges => 'Perubahan ter-stage';

  @override
  String get changes => 'Perubahan';

  @override
  String get stageFile => 'Stage';

  @override
  String get unstageFile => 'Unstage';

  @override
  String get stageAll => 'Stage semua perubahan';

  @override
  String get unstageAll => 'Unstage semua';

  @override
  String get stageChangesToCommit => 'Stage perubahan untuk di-commit';

  @override
  String get syncToPrHead => 'Tarik commit PR terbaru';

  @override
  String get syncedToPrHead => 'Tersinkron dengan commit PR terbaru';

  @override
  String get syncPrHeadDirty =>
      'Commit atau buang perubahan sebelum menyinkronkan';

  @override
  String get syncPrHeadFailed => 'Tidak dapat menyinkronkan ke head PR';

  @override
  String get spaceLabel => 'Ruang';

  @override
  String get keybindingNewSpace => 'Ruang baru';

  @override
  String get jumpToLatest => 'Lompat ke terbaru';

  @override
  String get streaming => 'Streaming';

  @override
  String get newMessages => 'Baru';

  @override
  String get copyLink => 'Salin tautan';

  @override
  String get linkCopied => 'Tautan disalin';

  @override
  String get agentResponding => 'Agen merespons';

  @override
  String get agentFinished => 'Agen selesai';

  @override
  String get providerSignOut => 'Keluar';

  @override
  String get providerWaitingForDeviceCode =>
      'Menunggu Anda mengonfirmasi kode di browser…';

  @override
  String get providerDeviceCodeHint =>
      'Pastikan kode ini sama dengan yang ditampilkan di browser, lalu setujui.';

  @override
  String get providerPlanUsageLoading => 'Memeriksa penggunaan paket…';

  @override
  String get providerPlanUsageUnavailable =>
      'Paket ini tidak melaporkan penggunaan.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Hapus kunci API $provider?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Kunci tersimpan dihapus dan tidak dapat ditampilkan lagi. Agen yang memakai model $provider berhenti bekerja sampai Anda menempelkan yang baru.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Hapus $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'Penyedia dan kunci tersimpannya dihapus. Agen yang terikat ke modelnya berhenti bekerja.';
  }

  @override
  String get providerApiKeyHint => 'Tempel kunci API';

  @override
  String get providerApiKeyStoredHint =>
      'Tempel kunci API lain untuk menambahkannya';

  @override
  String get providerAddAnotherAccount => 'Tambah akun lain';

  @override
  String get providerActiveBadge => 'Aktif';

  @override
  String get providerSignInExpired => 'Login kedaluwarsa';

  @override
  String get providerOauthAccountFallback => 'Akun OAuth';

  @override
  String get providerApiKeyFallback => 'Kunci API';

  @override
  String get providerRemoveCredentialConfirmTitle => 'Hapus kredensial ini?';

  @override
  String get providerSignOutAccountConfirmTitle => 'Keluar dari akun ini?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Agen yang memakai $provider beralih ke kunci dan akun lainnya. Jika tidak ada yang tersisa, mereka berhenti sampai Anda menambahkan satu.';
  }

  @override
  String get providerBaseUrlHint => 'Base URL (opsional)';

  @override
  String get addProvider => 'Tambah penyedia';

  @override
  String get noCustomProviders => 'Belum ada penyedia kustom.';

  @override
  String get providerNameLabel => 'Nama';

  @override
  String get apiTypeLabel => 'Jenis API';

  @override
  String get providerBaseUrlLabel => 'Base URL';

  @override
  String get providerApiKeyOptionalHint => 'Kunci API (opsional)';

  @override
  String get dialectOpenAiCompatible => 'Kompatibel dengan OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Kompatibel dengan Anthropic';

  @override
  String get removeProviderTooltip => 'Hapus penyedia';

  @override
  String get providerLogInWithBrowser => 'Masuk dengan browser';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Masuk ke $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Login gagal: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Menunggu Anda mengotorisasi di browser…';

  @override
  String get providerPasteCodeHint => 'Atau tempel kode dari browser';

  @override
  String get providerCompleteLogin => 'Selesai';

  @override
  String get providerConnectedApiKey => 'Terhubung lewat kunci API';

  @override
  String get providerConnectedOauth => 'Terhubung';

  @override
  String providerConnectedAccount(String account) {
    return 'Terhubung · $account';
  }

  @override
  String get providerLocalReady => 'Lokal · siap';

  @override
  String get providerNotConnected => 'Tidak terhubung';

  @override
  String get preparingWorkspace => 'Menyiapkan ruang kerja…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Menjalankan tugas worktree untuk $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Mengkloning $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Checkout pull request di $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Menyiapkan agen $agent…';
  }

  @override
  String get workspacePrepFailed => 'Penyiapan ruang kerja gagal';

  @override
  String get workspacePrepStopped => 'Penyiapan ruang kerja dihentikan';

  @override
  String get stopWorkspacePrep => 'Hentikan penyiapan';

  @override
  String get stopWorkspacePrepTooltip => 'Hentikan penyiapan ruang kerja ini';

  @override
  String get stopWorkspacePrepConfirm =>
      'Hentikan penyiapan ruang kerja ini? Klon yang sedang berjalan dibuang — Anda dapat memulainya lagi dari sini.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count pesan akan dikirim saat siap';
  }

  @override
  String get membersNav => 'Anggota';

  @override
  String get membersSettingsDescription =>
      'Orang dengan akses ke ruang kerja ini: daftar anggota, undangan, dan jejak audit';

  @override
  String get memberRosterLabel => 'Daftar anggota';

  @override
  String get memberRepoAccessAction => 'Akses repo';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Akses repo untuk $name';
  }

  @override
  String get roleOwner => 'Pemilik';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Anggota';

  @override
  String get roleViewer => 'Penampil';

  @override
  String get roleGuest => 'Tamu';

  @override
  String get removeMemberTitle => 'Hapus anggota';

  @override
  String removeMemberConfirm(String name) {
    return 'Hapus $name dari ruang kerja ini? Mereka langsung kehilangan akses.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name adalah satu-satunya pemilik $count dokumen. Pilih siapa yang mengambil alihnya.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Pemilik baru';

  @override
  String get removeMemberCheckFailed =>
      'Tidak dapat memeriksa dokumen yang dimiliki anggota ini.';

  @override
  String get transferOwnershipAction => 'Alihkan kepemilikan';

  @override
  String get transferOwnershipTitle => 'Alihkan kepemilikan';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Jadikan $name pemilik ruang kerja ini? Anda menjadi admin. Hanya pemilik yang dapat menghapus ruang kerja atau mengubah peran admin lain.';
  }

  @override
  String get transferOwnershipCta => 'Alihkan';

  @override
  String get auditTrailLabel => 'Jejak audit otorisasi';

  @override
  String get auditTrailDescription =>
      'Setiap izin dan penolakan, dirantai hash sehingga entri yang diubah atau dihapus dapat terdeteksi.';

  @override
  String get auditVerifyChain => 'Verifikasi rantai';

  @override
  String auditChainIntact(int count) {
    return 'Rantai utuh — $count entri terverifikasi';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Rantai rusak pada entri $seq: $reason';
  }

  @override
  String get auditEmpty => 'Belum ada keputusan yang tercatat.';

  @override
  String get auditDenied => 'Ditolak';

  @override
  String get auditAllowed => 'Diizinkan';

  @override
  String auditOnBehalfOf(String user) {
    return 'untuk $user';
  }

  @override
  String get policyTemplatesLabel => 'Templat kebijakan';

  @override
  String get policyTemplatesDescription =>
      'Terapkan postur awal, atau pindahkan antar ruang kerja.';

  @override
  String get policyTemplateStrict => 'Ketat';

  @override
  String get policyTemplateBalanced => 'Seimbang';

  @override
  String get policyTemplatePermissive => 'Permisif';

  @override
  String get policyTemplateApply => 'Terapkan';

  @override
  String policyTemplateApplied(int count) {
    return '$count aturan diterapkan';
  }

  @override
  String get policyExport => 'Salin kebijakan';

  @override
  String get policyExported => 'Kebijakan disalin ke papan klip';

  @override
  String get policyImport => 'Tempel kebijakan';

  @override
  String policyImported(int count) {
    return '$count aturan diimpor';
  }

  @override
  String get approveAndRemember => 'Setujui selama 8 jam';

  @override
  String get approveAndRememberTooltip =>
      'Menyetujui tindakan ini dan berhenti menanyakan yang serupa di ruang ini selama 8 jam. Kedaluwarsa dengan sendirinya.';

  @override
  String get unknownUserLabel => 'Pengguna tidak dikenal';

  @override
  String get inviteMember => 'Undang anggota';

  @override
  String get inviteRepoAccessHeader => 'Akses repositori';

  @override
  String get inviteRepoAccessExplainer =>
      'Hanya repositori yang Anda centang yang dibagikan kepada penerima undangan, pada tingkat yang Anda pilih. Yang lain tetap tersembunyi.';

  @override
  String get grantLevelRead => 'Baca';

  @override
  String get grantLevelReview => 'Tinjau';

  @override
  String get grantLevelWrite => 'Tulis';

  @override
  String get inviteExpiryLabel => 'Kedaluwarsa dalam';

  @override
  String get expiryOneDay => '1 hari';

  @override
  String get expirySevenDays => '7 hari';

  @override
  String get expiryThirtyDays => '30 hari';

  @override
  String get createInviteAction => 'Buat undangan';

  @override
  String get inviteOneTimeCodeLabel => 'Kode sekali pakai';

  @override
  String get inviteCodeShownOnce =>
      'Kode ini hanya ditampilkan sekali — salin sekarang.';

  @override
  String get inviteLinkLabel => 'Tautan undangan';

  @override
  String get inviteRedeemHint =>
      'Bagikan kode kepada penerima undangan; mereka menukarkannya di URL server Anda.';

  @override
  String get inviteScanQr => 'Atau pindai untuk menukar';

  @override
  String get inviteLoopbackWarningTitle => 'Undangan mengarah ke alamat lokal';

  @override
  String get inviteLoopbackWarningBody =>
      'Kolaborator di mesin lain tidak dapat menjangkau server ini. Mulai tunnel (Pengaturan → Integrasi → Bagikan server ini) atau bind ke jaringan Anda agar pengguna di luar host dapat terhubung.';

  @override
  String get inviteStatusOpen => 'Terbuka';

  @override
  String get inviteStatusUsed => 'Digunakan';

  @override
  String get inviteStatusRevoked => 'Dicabut';

  @override
  String get inviteStatusExpired => 'Kedaluwarsa';

  @override
  String inviteCreatedTime(String time) {
    return 'Dibuat $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'kedaluwarsa $date';
  }

  @override
  String get noActivityYet => 'Belum ada aktivitas';

  @override
  String get couldNotLoadMembers => 'Tidak dapat memuat anggota';

  @override
  String get couldNotLoadInvites => 'Tidak dapat memuat undangan';

  @override
  String get couldNotLoadActivity => 'Tidak dapat memuat aktivitas';

  @override
  String get yourDevices => 'Perangkat Anda';

  @override
  String get yourDevicesDescription =>
      'Klien yang dipasangkan ke akun Anda di server ini.';

  @override
  String get noOwnDevices =>
      'Belum ada perangkat yang dipasangkan ke akun Anda';

  @override
  String get renameDeviceTitle => 'Ganti nama perangkat';

  @override
  String get revokeDeviceTitle => 'Cabut perangkat';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Cabut $label? Perangkat langsung diputus dan tidak dapat lagi menjangkau server ini.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Dipasangkan $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Terakhir terlihat $time';
  }

  @override
  String get deviceNeverSeen => 'Belum pernah terhubung';

  @override
  String get deviceAwaitingApproval => 'Menunggu persetujuan';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Nama tampilan';

  @override
  String get emailLabel => 'Email';

  @override
  String get gitAuthorNameLabel => 'Nama penulis Git';

  @override
  String get gitAuthorEmailLabel => 'Email penulis Git';

  @override
  String get profileSaved => 'Profil disimpan';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Tidak aktif';

  @override
  String get presenceTyping => 'Mengetik…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Siapa yang online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Aktifkan jangan ganggu';

  @override
  String get dndTooltipOff => 'Nonaktifkan jangan ganggu';

  @override
  String get startPresenting => 'Mulai presentasi';

  @override
  String get stopPresenting => 'Hentikan presentasi';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name sedang presentasi';
  }

  @override
  String get spotlightLeave => 'Keluar';

  @override
  String typingIndicator(String name) {
    return '$name sedang mengetik…';
  }

  @override
  String get ideTabNotes => 'Catatan';

  @override
  String get ideSidebarAllViews => 'Semua tampilan';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Semua tampilan ($count tersembunyi)';
  }

  @override
  String get ideSidebarPinView => 'Sematkan ke bilah sisi';

  @override
  String get ideSidebarUnpinView => 'Lepas sematan dari bilah sisi';

  @override
  String get notesEmptyHint =>
      'Tambahkan catatan untuk siapa pun yang mengambil percakapan ini…';

  @override
  String get notesEditTooltip => 'Edit catatan';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Diperbarui oleh $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name sedang mengedit';
  }

  @override
  String get notesSaveFailed => 'Tidak dapat menyimpan catatan';

  @override
  String get reactionAddTooltip => 'Tambahkan reaksi';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Beri reaksi $emoji';
  }

  @override
  String get reactionThumbsUp => 'Jempol ke atas';

  @override
  String get reactionThumbsDown => 'Jempol ke bawah';

  @override
  String get reactionLaugh => 'Tertawa';

  @override
  String get reactionHooray => 'Hore';

  @override
  String get reactionConfused => 'Bingung';

  @override
  String get reactionHeart => 'Hati';

  @override
  String get reactionRocket => 'Roket';

  @override
  String get reactionEyes => 'Mata';

  @override
  String get commentReact => 'Reaksi';

  @override
  String get commentResolveThread => 'Selesaikan utas';

  @override
  String get commentReopenThread => 'Buka kembali utas';

  @override
  String get commentCopyLink => 'Salin tautan komentar';

  @override
  String get commentCopyMarkdown => 'Salin sebagai Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Salin utas sebagai Markdown';

  @override
  String get commentCopyPrompt => 'Salin sebagai prompt';

  @override
  String get commentCopyThreadPrompt => 'Salin utas sebagai prompt';

  @override
  String get commentSendToAgent => 'Kirim ke agen';

  @override
  String get commentDelete => 'Hapus komentar';

  @override
  String get commentEdit => 'Edit komentar';

  @override
  String get commentActions => 'Tindakan komentar';

  @override
  String get commentDeleteTitle => 'Hapus komentar ini?';

  @override
  String get commentDeleteBody => 'Komentar dihapus dari pull request.';

  @override
  String get commentSentToAgent => 'Terkirim ke agen';

  @override
  String get commentSendFailed => 'Tidak dapat mengirim komentar ini ke agen';

  @override
  String get commentDeleteFailed => 'Tidak dapat menghapus komentar ini';

  @override
  String get autonomyDialLabel => 'Otonomi';

  @override
  String get autonomyProposeOnly => 'Hanya usulkan';

  @override
  String get autonomyActWithApproval => 'Bertindak dengan persetujuan';

  @override
  String get autonomyActFreely => 'Bertindak bebas';

  @override
  String get autonomyDefaultOption => 'Bawaan';

  @override
  String get checkerLabel => 'Pemeriksa';

  @override
  String get checkerNone => 'Tidak ada';

  @override
  String get checkerCaption =>
      'Pemeriksa meninjau run agen lain yang sudah selesai.';

  @override
  String get takeoverTooltip => 'Ambil alih pohon kerja';

  @override
  String get takeoverBannerSelf =>
      'Anda telah mengambil alih pohon kerja percakapan ini';

  @override
  String takeoverBannerOther(String name) {
    return '$name telah mengambil alih pohon kerja percakapan ini';
  }

  @override
  String get handBackButton => 'Kembalikan';

  @override
  String get handBackDialogTitle => 'Kembalikan pohon kerja';

  @override
  String get handBackDialogNoteHint => 'Catatan opsional untuk agen…';

  @override
  String takeoverFailed(String message) {
    return 'Tidak dapat mengambil alih: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Tidak dapat mengembalikan: $message';
  }

  @override
  String get planReject => 'Tolak';

  @override
  String get recentLabel => 'Terbaru';

  @override
  String get cheatSheetTitle => 'Pintasan keyboard';

  @override
  String get cheatSheetGlobal => 'Global';

  @override
  String get cheatSheetThisScreen => 'Layar ini';

  @override
  String get cheatSheetReservedInBrowser => 'Dicadangkan browser';

  @override
  String get keybindingCheatSheet => 'Pintasan keyboard';

  @override
  String get keybindingUndo => 'Urungkan';

  @override
  String get keybindingRedo => 'Ulangi';

  @override
  String get undone => 'Diurungkan';

  @override
  String get redone => 'Diulangi';

  @override
  String get undoFailed => 'Tidak bisa membatalkan';

  @override
  String get undoLabelTicketEdit => 'edit tiket';

  @override
  String get undoLabelMessageEdit => 'edit pesan';

  @override
  String get undoLabelTodoStatus => 'status todo';

  @override
  String get inboxTitle => 'Kotak masuk';

  @override
  String get inboxReview => 'Tinjau';

  @override
  String get inboxOpen => 'Terbuka';

  @override
  String get inboxAllCaughtUp => 'Semua sudah tertangani';

  @override
  String get inboxGitHubDownTitle => 'GitHub mungkin sedang down';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub melaporkan $status, jadi pull request mungkin tidak muncul di daftar ini, bukan karena sudah selesai.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Tidak bisa mengonfirmasi akun GitHub Anda';

  @override
  String get inboxGitHubIdentityBody =>
      'Kotak masuk diurutkan berdasarkan identitas GitHub Anda. Sebelum data itu dimuat, daftar tetap kosong meskipun ada pull request yang menunggu Anda.';

  @override
  String get inboxSeverityBlocking => 'Terblokir';

  @override
  String get inboxSeverityWaiting => 'Menunggu';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Sinkronisasi gagal';

  @override
  String get inboxNeedsYourAttention => 'Perlu perhatian Anda';

  @override
  String get inboxSectionNeedsYourReview => 'Perlu tinjauan Anda';

  @override
  String get inboxSectionReturnedToYou => 'Dikembalikan ke Anda';

  @override
  String get inboxSectionApproved => 'Disetujui';

  @override
  String get inboxSectionDrafts => 'Draf';

  @override
  String get inboxSectionWaitingForReviewers => 'Menunggu peninjau';

  @override
  String get inboxSectionMergingAndMerged =>
      'Sedang digabung dan baru saja digabung';

  @override
  String get inboxSectionWaitingForAuthor => 'Menunggu penulis';

  @override
  String get inboxColumnTitle => 'Judul';

  @override
  String get inboxColumnChanges => 'Perubahan';

  @override
  String get inboxColumnUpdated => 'Diperbarui';

  @override
  String get inboxReviewApproved => 'Disetujui';

  @override
  String get inboxReviewChangesRequested => 'Perubahan diminta';

  @override
  String get inboxHeroSubtitle =>
      'Setiap pull request yang melibatkan Anda, diurutkan berdasarkan langkah berikutnya.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request perlu tinjauan Anda',
      one: '1 pull request perlu tinjauan Anda',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dikembalikan ke Anda',
      one: '1 dikembalikan ke Anda',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Perubahan itu tidak tersimpan dan dibatalkan';

  @override
  String get offlinePendingLabel => 'tertunda';

  @override
  String get offlineSyncingLabel => 'menyinkronkan';

  @override
  String get copyLinkLabel => 'Salin tautan halaman ini';

  @override
  String get agentsSectionLabel => 'Agen';

  @override
  String get fleetWorkersTitle => 'Pekerja';

  @override
  String get fleetWorkersSubtitle =>
      'Mesin yang tersedia untuk menjalankan job';

  @override
  String get fleetJobsTitle => 'Job';

  @override
  String get fleetJobsSubtitle =>
      'Pekerjaan yang didistribusikan ke seluruh fleet';

  @override
  String get fleetNoWorkers =>
      'Belum ada pekerja — mesin kedua yang menjalankan `cc_worker --server <url>` akan bergabung ke fleet.';

  @override
  String get fleetNoJobs => 'Tidak ada job.';

  @override
  String get fleetError => 'Tidak bisa memuat fleet';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count core',
      one: '1 core',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Belum ada heartbeat';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Error terakhir: $error';
  }

  @override
  String get fleetDrain => 'Kosongkan';

  @override
  String get fleetResume => 'Lanjutkan';

  @override
  String get fleetRevoke => 'Cabut';

  @override
  String get fleetRemove => 'Hapus';

  @override
  String get fleetRevokeTitle => 'Cabut pekerja?';

  @override
  String fleetRevokeBody(String name) {
    return 'Cabut $name? Sesi akan berakhir dan job aktif akan dialihkan.';
  }

  @override
  String get fleetRemoveTitle => 'Hapus pekerja?';

  @override
  String fleetRemoveBody(String name) {
    return 'Hapus $name dari fleet? Catatannya akan dihapus.';
  }

  @override
  String get fleetActionFailed => 'Tindakan gagal';

  @override
  String get fleetJobUnassigned => 'Belum ditetapkan';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max percobaan';
  }

  @override
  String get fleetPlacementReasons => 'Keputusan penempatan';

  @override
  String get fleetNoPlacements => 'Belum ada keputusan penempatan.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Mengosongkan';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Tidak kompatibel';

  @override
  String get fleetStatusRevoked => 'Dicabut';

  @override
  String get fleetJobStatusQueued => 'Dalam antrean';

  @override
  String get fleetJobStatusRunning => 'Berjalan';

  @override
  String get fleetJobStatusSucceeded => 'Berhasil';

  @override
  String get fleetJobStatusFailed => 'Gagal';

  @override
  String get fleetJobStatusCancelled => 'Dibatalkan';

  @override
  String get evalsNoSuites => 'Belum ada suite eval.';

  @override
  String get evalsError => 'Evals tidak dapat dimuat';

  @override
  String get evalsStarterBadge => 'Pemula';

  @override
  String evalsDefaultBatch(int count) {
    return 'Batch default $count';
  }

  @override
  String get evalsRecentRuns => 'Run terbaru';

  @override
  String get evalsNoRuns => 'Belum ada run.';

  @override
  String get evalsPassRate => 'Tingkat lulus';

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
  String get evalsRunFailed => 'Suite tidak dapat dijalankan';

  @override
  String get evalsRun => 'Jalankan';

  @override
  String get evalsStatusQueued => 'Dalam antrean';

  @override
  String get evalsStatusRunning => 'Berjalan';

  @override
  String get evalsStatusPassed => 'Lulus';

  @override
  String get evalsStatusFailed => 'Gagal';

  @override
  String get bannerCalendarReconnect => 'Hubungkan ulang';

  @override
  String get bannerView => 'Lihat';

  @override
  String get soundscapeTitle => 'Soundscape';

  @override
  String get soundscapePlay => 'Putar';

  @override
  String get soundscapePause => 'Jeda';

  @override
  String get soundscapeMoodLabel => 'Suasana';

  @override
  String get soundscapeMoodFocus => 'Fokus';

  @override
  String get soundscapeMoodRelax => 'Santai';

  @override
  String get soundscapeMoodSleep => 'Tidur';

  @override
  String get soundscapeMoodRise => 'Bangkit';

  @override
  String get soundscapeVolumeLabel => 'Volume';

  @override
  String get soundscapeTuneLabel => 'Penyetelan';

  @override
  String get soundscapeTuneMellow => 'Lembut';

  @override
  String get soundscapeTuneBright => 'Cerah';

  @override
  String get soundscapeTuneEnergetic => 'Enerjik';

  @override
  String get soundscapeTuneSpacy => 'Angkasa';

  @override
  String get soundscapeTuneResetHint => 'Ketuk dua kali untuk reset';

  @override
  String get soundscapeSceneLabel => 'Sedang diputar';

  @override
  String get soundscapeSceneLoading => 'Menyetel ambiens…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Lokasi';

  @override
  String get soundscapeLocationDetecting => 'Mendeteksi lokasi…';

  @override
  String get soundscapeLocationAutoNote => 'Lokasi berasal dari perangkat ini.';

  @override
  String get soundscapeRefreshWeather => 'Segarkan cuaca';

  @override
  String get soundscapeAutoStartLabel => 'Mulai dengan mode fokus';

  @override
  String get soundscapeAutoStartDescription =>
      'Putar soundscape otomatis saat Anda memulai sesi fokus.';

  @override
  String get soundscapeReturnToApp => 'Kembali ke aplikasi';

  @override
  String get soundscapePopOut => 'Keluarkan pemutar';

  @override
  String get discussion => 'Diskusi';

  @override
  String get chat => 'Chat';

  @override
  String get saving => 'Menyimpan…';

  @override
  String get saved => 'Tersimpan';

  @override
  String get saveFailed => 'Gagal menyimpan';

  @override
  String get commitAndPush => 'Commit & push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (amend)';

  @override
  String get commitAndSync => 'Commit & sinkronkan';

  @override
  String get scmSyncChanges => 'Sinkronkan perubahan';

  @override
  String get scmPublishBranch => 'Terbitkan cabang';

  @override
  String get scmSyncFailed => 'Sinkronisasi gagal';

  @override
  String get scmSyncDirty =>
      'Commit atau buang perubahan sebelum menyinkronkan';

  @override
  String get scmSynced => 'Tersinkron';

  @override
  String get scmPushRefused => 'Push ditolak';

  @override
  String get scmPulledPushRefused => 'Sudah ditarik, tetapi push ditolak';

  @override
  String get scmPushRefusedHint => 'Remote atau hook menolak pembaruan';

  @override
  String get scmSelectBranch => 'Pilih cabang untuk checkout';

  @override
  String get scmCreateBranch => 'Buat cabang baru…';

  @override
  String get scmCreateBranchFrom => 'Buat cabang baru dari…';

  @override
  String get scmCheckoutDetached => 'Checkout terlepas…';

  @override
  String get scmBranchName => 'Nama cabang';

  @override
  String get scmCreateBranchTitle => 'Buat cabang';

  @override
  String scmFromRef(String ref) {
    return 'Dari ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Tidak dapat beralih cabang';

  @override
  String get scmCheckoutDirty =>
      'Commit atau buang perubahan sebelum beralih cabang';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Beralih ke ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Terlepas di ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'HEAD terlepas';

  @override
  String get scmNoBranches => 'Tidak ada cabang yang cocok';

  @override
  String get scmBranches => 'Cabang';

  @override
  String get scmRemoteBranches => 'Cabang remote';

  @override
  String get scmTags => 'Tag';

  @override
  String get scmPickStartPoint => 'Pilih titik awal';

  @override
  String get scmSwitchBranch => 'Beralih cabang';

  @override
  String get scmPullConflictTitle => 'Pull akan menimbulkan konflik';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Menarik $count commit ke ⁨$branch⁩ akan bentrok dengan pekerjaan di checkout ini.';
  }

  @override
  String get scmAskAi => 'Tanya AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Tarik ⁨$branch⁩ di ⁨$repo⁩. Cabang ini tertinggal $count commit dari upstream, dan pull bentrok dengan pekerjaan lokal. Selesaikan konfliknya dan selesaikan pull.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Pesan ($shortcut untuk commit di “$branch”)';
  }

  @override
  String get committed => 'Berhasil commit';

  @override
  String get commitAmended => 'Commit di-amend';

  @override
  String get commitFailed => 'Commit gagal';

  @override
  String get moreCommitActions => 'Tindakan commit lainnya';

  @override
  String get sourceControl => 'Kontrol sumber';

  @override
  String get openInEditor => 'Buka di editor';

  @override
  String get regexTesterTitle => 'Uji ekspresi reguler';

  @override
  String get regexTesterHint => 'Ketik contoh';

  @override
  String get regexMatch => 'Cocok';

  @override
  String get regexNoMatch => 'Tidak cocok';

  @override
  String get regexInvalidPattern => 'Pola tidak valid';

  @override
  String get symbolLookupNone =>
      'Tidak ada definisi di indeks atau pull request ini';

  @override
  String get symbolLookupInDiff => 'Ditemukan di pull request ini';

  @override
  String get symbolLookupFromBase =>
      'Dari checkout dasar — worktree PR ini belum diindeks';

  @override
  String get symbolImplementations => 'Implementasi';

  @override
  String symbolCallersCount(int count) {
    return '$count pemanggil';
  }

  @override
  String get commitMessageHint => 'Pesan commit';

  @override
  String get pushedToPr => 'Di-push ke PR';

  @override
  String get pushFailed => 'Push gagal';

  @override
  String get reviewFindings => 'Temuan';

  @override
  String get treeLabel => 'Pohon';

  @override
  String get diffViewSettings => 'Pengaturan tampilan diff';

  @override
  String get splitViewLabel => 'Terpisah';

  @override
  String get unifiedViewLabel => 'Terpadu';

  @override
  String get wrapLines => 'Bungkus baris';

  @override
  String get shiftClickSelectRange => 'Shift-klik untuk memilih rentang';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'PR kecil — $files, ~$minutes mnt untuk ditinjau';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'PR sedang — $files, sisihkan ~$minutes mnt untuk ditinjau';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'PR besar — $files, pertimbangkan memecah sebelum meninjau';
  }

  @override
  String get searchInFiles => 'Cari di file';

  @override
  String get showFileList => 'Tampilkan daftar file';

  @override
  String get searchInFilesHintField => 'Cari di file…';

  @override
  String get searchInFilesHint => 'Cari di seluruh file pull request';

  @override
  String get searchInWholeRepo => 'Cari di seluruh repositori';

  @override
  String get searchInThisPullRequest => 'Cari di pull request ini';

  @override
  String get searchNoResults => 'Tidak ada hasil';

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
      other: '$files file',
      one: '1 file',
    );
    return '$_temp0 di $_temp1';
  }

  @override
  String get discardChangesTitle => 'Buang perubahan?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return 'Buang $_temp0 ke HEAD? Tindakan ini tidak dapat dibatalkan.';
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
      other: '$count file',
      one: '1 file',
    );
    return 'Membuang $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted file',
      one: '1 file',
    );
    return 'Membuang $_temp0; $skipped dilewati (untracked)';
  }

  @override
  String get prWorktreeUnavailable => 'Ruang kerja belum siap';

  @override
  String get prWorktreeUnavailableHint =>
      'Gagal menyiapkan file pull request. Buka ulang pull request untuk mencoba lagi.';

  @override
  String get timestampRelativeLabel => 'Relatif';

  @override
  String get timestampRawLabel => 'Stempel waktu';

  @override
  String get previewDeployment => 'Pratinjau deployment';

  @override
  String previewDeploymentTab(String site) {
    return 'Pratinjau: $site';
  }

  @override
  String get askForReview => 'Minta tinjauan…';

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
      other: 'Meminta tinjauan pada $count pull request',
      one: 'Meminta tinjauan pada 1 pull request',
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
  String get diagram => 'Diagram';

  @override
  String get diagramViewSource => 'Lihat sumber';

  @override
  String get diagramHideSource => 'Sembunyikan sumber';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Pratinjau diagram tidak tersedia ($reason)';
  }

  @override
  String get planUnavailable => 'Rencana tidak tersedia';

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
  String get planApproveAndRun => 'Setujui dan jalankan';

  @override
  String get planStatusProposed => 'Rencana';

  @override
  String get planStatusApproved => 'Rencana disetujui';

  @override
  String get planStatusRejected => 'Rencana ditolak';

  @override
  String get planStatusSuperseded => 'Rencana digantikan';

  @override
  String planRevisionLabel(int revision) {
    return 'Revisi $revision';
  }

  @override
  String get planOpen => 'Buka rencana';

  @override
  String get planTabTitle => 'Rencana';

  @override
  String get planRefineTitle => 'Perbaiki rencana';

  @override
  String get planRefineHint => 'Apa yang perlu diubah?';

  @override
  String get planRejectTitle => 'Tolak rencana';

  @override
  String get planRejectReasonHint => 'Kenapa? (opsional)';

  @override
  String get planStepsHeading => 'Langkah';

  @override
  String get planClarificationsHeading => 'Klarifikasi';

  @override
  String planDependsOn(String steps) {
    return 'Bergantung pada $steps';
  }

  @override
  String get modeDegraded => 'Terdegradasi';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'Mode $mode pada $adapter hanya mengandalkan sandbox; tool file milik agen tidak dicegat.';
  }

  @override
  String get artifactUnavailable => 'Artefak tidak tersedia';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revisi';
  }

  @override
  String get artifactShowMore => 'Tampilkan lebih banyak';

  @override
  String get artifactShowLess => 'Tampilkan lebih sedikit';

  @override
  String get artifactCopy => 'Salin';

  @override
  String get artifactCopied => 'Artefak disalin';

  @override
  String get artifactsTabLabel => 'Artefak';

  @override
  String get ideTabMemory => 'Memori';

  @override
  String get spaceMemoryEmptyTitle => 'Ruang ini belum punya memori';

  @override
  String get spaceMemoryEmptyBody =>
      'Setiap run di ruang ini membaca memorinya sebelum mulai. Tulis keputusan, konvensi, dan letak berbagai hal, lalu lampirkan tiket dan dokumen yang penting.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Setiap run di ruang ini membaca memorinya sebelum mulai. Belum ada yang menulisnya.';

  @override
  String get spaceMemoryWrite => 'Tulis memori';

  @override
  String get spaceMemoryEdit => 'Edit';

  @override
  String get spaceMemoryEditorHint =>
      'Keputusan, konvensi, letak berbagai hal, pertanyaan terbuka…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Diperbarui oleh $name $time';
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
      other: '$countString dari $limitString karakter',
      one: '$countString dari 1 karakter',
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
          '$overString karakter melebihi batas. Jaga memori tetap singkat dan lampirkan dokumen untuk materi yang lebih panjang.',
      one:
          '1 karakter melebihi batas. Jaga memori tetap singkat dan lampirkan dokumen untuk materi yang lebih panjang.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Anda dapat membaca memori ini tetapi tidak dapat mengubahnya.';

  @override
  String get spaceMemoryConflictTitle =>
      'Memori berubah saat Anda sedang mengedit';

  @override
  String get spaceMemoryConflictBody =>
      'Bandingkan versi tersimpan dengan draf Anda, lalu muat versi tersimpan atau simpan draf Anda di atasnya.';

  @override
  String get spaceMemoryConflictLatest => 'Versi tersimpan';

  @override
  String get spaceMemoryConflictDraft => 'Draf Anda';

  @override
  String get spaceMemoryConflictReload => 'Muat versi tersimpan';

  @override
  String get spaceMemoryConflictOverwrite => 'Simpan draf saya di atasnya';

  @override
  String get spaceMemoryAttachmentsTitle => 'Terlampir';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString dari $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Lampirkan tiket dan dokumen yang harus diketahui setiap run di ruang ini.';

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
          'Memori hanya dapat memuat paling banyak $limitString lampiran. Hapus satu untuk melampirkan yang lain.',
      one:
          'Memori hanya dapat memuat paling banyak 1 lampiran. Hapus lampiran itu untuk melampirkan yang lain.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Tidak dapat dibaca oleh Anda';

  @override
  String get spaceMemoryAttachmentMissing =>
      'Dihapus atau ada di tempat sampah';

  @override
  String get spaceMemoryKindTicket => 'Tiket';

  @override
  String get spaceMemoryKindDocument => 'Dokumen';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Lampirkan ke memori ruang';

  @override
  String get spaceMemoryPickerSearch => 'Cari tiket dan dokumen';

  @override
  String get spaceMemoryPickerTickets => 'Tiket';

  @override
  String get spaceMemoryPickerDocuments => 'Dokumen';

  @override
  String get spaceMemoryPickerNoMatches => 'Tidak ada yang cocok';

  @override
  String get spaceMemoryPickerAttached => 'Terlampir';

  @override
  String get spaceMemoryRefusalConflict =>
      'Memori berubah sejak Anda membukanya. Muat versi tersimpan lalu coba lagi.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Memori terlalu panjang. Jaga tetap singkat dan lampirkan dokumen untuk materi yang lebih panjang.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Memori sudah memuat lampiran sebanyak yang dapat ditampungnya. Hapus satu dulu.';

  @override
  String get artifactsEmptyTitle => 'Belum ada artefak';

  @override
  String get artifactsEmptyBody =>
      'Saat agen menerbitkan tabel, bagan, atau diagram di sini, hasilnya muncul di daftar ini.';

  @override
  String get artifactRevisionPickerLabel => 'Revisi';

  @override
  String get artifactRestoreRevision => 'Pulihkan revisi ini';

  @override
  String get artifactOpenInTab => 'Buka di tab';

  @override
  String get artifactTitleFallback => 'Artefak';

  @override
  String get providerGenerationLabel => 'Default generasi';

  @override
  String get providerGenerationHint =>
      'Biarkan kolom kosong untuk memakai default endpoint. Model memublikasikan batas keluaran dan resep sampling-nya sendiri; menjalankannya pada nilai lain dapat menurunkannya.';

  @override
  String get providerMaxTokensLabel => 'Maks. token keluaran';

  @override
  String get addModel => 'Tambah model';

  @override
  String get modelListTitle => 'Daftar model';

  @override
  String get railProvidersGroup => 'Penyedia';

  @override
  String get railCustomProvidersGroup => 'Penyedia kustom';

  @override
  String get editModelSettings => 'Edit pengaturan model';

  @override
  String get modelIdLabel => 'ID model';

  @override
  String get modelIdImmutableHint =>
      'ID yang disajikan endpoint; tetap setelah terdaftar.';

  @override
  String get contextWindowLabel => 'Jendela konteks';

  @override
  String get inputTypesLabel => 'Jenis input';

  @override
  String get outputTypesLabel => 'Jenis output';

  @override
  String get modalityText => 'Teks';

  @override
  String get modalityImage => 'Gambar';

  @override
  String get modalityAudio => 'Audio';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Reset ke otomatis';

  @override
  String get modelOverrideEdited => 'Diedit';

  @override
  String get manualModelBadge => 'Ditambahkan manual';

  @override
  String get modelIdRequired => 'Masukkan ID model.';

  @override
  String get modelTokensInvalid =>
      'Masukkan jumlah token berupa bilangan bulat positif.';

  @override
  String get removeModelAction => 'Hapus model';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Hapus $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'Model keluar dari daftar dan agen yang terpasang padanya berhenti bekerja. Penyedia tidak terpengaruh.';

  @override
  String get addModelProviderTitle => 'Tambah penyedia model';

  @override
  String get addModelProviderDescription =>
      'Konfigurasikan endpoint API kustom beserta modelnya.';

  @override
  String get modelListEmptyHint =>
      'Belum ada model. Tambahkan model untuk menggunakannya di chat.';

  @override
  String get addProviderModelsHint =>
      'Model diambil secara langsung setelah endpoint merespons. Tambahkan manual hanya jika endpoint tidak dapat menampilkan daftarnya sendiri.';

  @override
  String get providerTemperatureLabel => 'Temperature';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Default generasi disimpan';

  @override
  String get providerGenerationInvalid =>
      'Periksa nilainya: token keluaran maks dan top-k harus positif, temperature 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Ditimpa';

  @override
  String get branchNotPushed => 'belum dipush';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch” hanya ada di percakapan ini';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub belum pernah melihat cabang ini, jadi pull request belum dapat menggunakannya. Memublikasikan akan mem-push commit yang sudah ada di pohon kerja — perubahan yang belum di-commit dibiarkan.';

  @override
  String get publishBranch => 'Publikasikan cabang';

  @override
  String branchPublished(String branch) {
    return '“$branch” dipublikasikan ke origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Cabang dipublikasikan. $count perubahan yang belum di-commit tidak disertakan.';
  }

  @override
  String get composePrLoadingBranches => 'Memuat cabang dari GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Tidak dapat memuat cabang dari GitHub. Ketik nama cabang, atau periksa koneksi GitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'Dari cabang percakapan ini — publikasikan dulu jika GitHub belum melihatnya';

  @override
  String get obsTabInsights => 'Wawasan';

  @override
  String get obsTabLive => 'Langsung';

  @override
  String get obsTabQuality => 'Kualitas';

  @override
  String get obsTabUsage => 'Penggunaan';

  @override
  String get obsUsageTotalTokens => 'Total token';

  @override
  String get obsUsagePeakTokens => 'Puncak token';

  @override
  String get obsUsageLongestSession => 'Sesi terpanjang';

  @override
  String get obsUsageCurrentStreak => 'Rentetan saat ini';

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
  String get obsUsageTokenActivity => 'Aktivitas token';

  @override
  String get obsUsageActivityModeLabel => 'Mode aktivitas token';

  @override
  String get obsUsageModeDaily => 'Harian';

  @override
  String get obsUsageModeWeekly => 'Mingguan';

  @override
  String get obsUsageModeCumulative => 'Kumulatif';

  @override
  String get obsUsageTimeRange => 'Rentang waktu';

  @override
  String get obsUsageTrendTitle => 'Tren token harian';

  @override
  String get obsUsageModelUsage => 'Penggunaan model';

  @override
  String get obsUsageTokensLabel => 'token';

  @override
  String get obsUsageNoActivity => 'Belum ada penggunaan token yang tercatat';

  @override
  String get obsUsageOtherModels => 'Lainnya';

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
    return 'Aktivitas token dari $start hingga $end. $activeDays hari aktif. Hari tersibuk $peak token.';
  }

  @override
  String get obsScreenSubtitle =>
      'Kontrol agen langsung, atribusi biaya, kuota, dan sinyal kualitas';

  @override
  String get obsRangeLast24h => '24 jam terakhir';

  @override
  String get obsRangeLast7d => '7 hari terakhir';

  @override
  String get obsRangeLast30d => '30 hari terakhir';

  @override
  String get obsRangeAll => 'Semua waktu';

  @override
  String get obsAddFilter => 'Tambah filter';

  @override
  String get obsFilterModel => 'Model';

  @override
  String get obsFilterStatus => 'Status';

  @override
  String get obsFilterRole => 'Peran';

  @override
  String get obsKpiTotalRuns => 'Total run';

  @override
  String get obsKpiTotalCost => 'Total biaya';

  @override
  String get obsKpiErrorRate => 'Tingkat error';

  @override
  String get obsKpiCacheRate => 'Tingkat cache';

  @override
  String get obsKpiTokensPerSec => 'Token / dtk';

  @override
  String get obsKpiAvgLatency => 'Latensi rata-rata';

  @override
  String get obsKpiTtft => 'Waktu ke token pertama';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta vs periode sebelumnya';
  }

  @override
  String get obsChartActivity => 'Aktivitas';

  @override
  String get obsChartCost => 'Biaya dari waktu ke waktu';

  @override
  String get obsLegendRuns => 'Run';

  @override
  String get obsLegendErrors => 'Error';

  @override
  String get obsAgentsTitle => 'Agen';

  @override
  String get obsShowFewerConversations => 'Tampilkan lebih sedikit';

  @override
  String get obsConversationsTitle => 'Percakapan';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tampilkan semua $count percakapan',
      one: 'Tampilkan 1 percakapan',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Percakapan';

  @override
  String get obsFilterConversation => 'Percakapan';

  @override
  String get obsRunsTitle => 'Run';

  @override
  String get obsNoRunsInRange => 'Tidak ada run di rentang ini';

  @override
  String get obsColTime => 'Waktu';

  @override
  String get obsColAgent => 'Agen';

  @override
  String get obsColStatus => 'Status';

  @override
  String get obsColModel => 'Model';

  @override
  String get obsColDuration => 'Durasi';

  @override
  String get obsColTokens => 'Token';

  @override
  String get obsColCost => 'Biaya';

  @override
  String get obsColErrors => 'Error';

  @override
  String get obsColRuns => 'Run';

  @override
  String get obsColAvgLatency => 'Latensi rata-rata';

  @override
  String get obsColLastActive => 'Terakhir aktif';

  @override
  String get obsStatusPending => 'Menunggu';

  @override
  String get obsStatusRunning => 'Berjalan';

  @override
  String get obsStatusCompleted => 'Selesai';

  @override
  String get obsStatusError => 'Error';

  @override
  String get obsRosterEmpty => 'Belum ada agen';

  @override
  String get obsRosterEmptyDescription =>
      'Jalankan agen, lalu agen itu akan muncul di sini secara langsung — status, tool saat ini, token, biaya.';

  @override
  String get obsKillAgent => 'Hentikan agen';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Biaya menurut peran';

  @override
  String get obsCostByRoleSubtitle =>
      'Pengeluaran ruang kerja ini, menurut peran agen';

  @override
  String get obsRoleMain => 'Utama';

  @override
  String get obsRoleSubagents => 'Subagen';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Utama: $main · subagen: $sub';
  }

  @override
  String get obsTotal => 'Total';

  @override
  String get obsTokenModelTitle => 'Model token (5 sumbu)';

  @override
  String get obsTokenModelSubtitle =>
      'Semua token yang dipakai ruang kerja ini, menurut sumbu';

  @override
  String get obsAxisInput => 'Input';

  @override
  String get obsAxisOutput => 'Output';

  @override
  String get obsAxisReasoning => 'Penalaran';

  @override
  String get obsAxisCacheRead => 'Baca cache';

  @override
  String get obsAxisCacheWrite => 'Tulis cache';

  @override
  String get obsTotalTokens => 'Total token';

  @override
  String get obsCacheDiscountNote =>
      'Token baca-cache ditagih dengan diskon, jadi biayanya jauh lebih rendah daripada volume input baru yang sama.';

  @override
  String get obsByModelTitle => 'Menurut model';

  @override
  String get obsByModelSubtitle => 'Pemakaian token dan biaya per model';

  @override
  String get obsNoModelUsage => 'Belum ada penggunaan model yang tercatat.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count run',
      one: '1 run',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Per run';

  @override
  String get obsPerRunSubtitle => 'Biaya token tipikal untuk satu run';

  @override
  String get obsMedianRunTokens => 'Median token run';

  @override
  String get obsMedianRunTokensSub => 'Titik tengah dari semua run';

  @override
  String get obsRunsInWorkspace => 'Di ruang kerja ini';

  @override
  String get obsCostShare => 'Porsi biaya';

  @override
  String get obsQuotaConfiguredLimits => 'Batas terkonfigurasi';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Pemakaian terhadap batas yang Anda tetapkan, status terburuk dulu.';

  @override
  String get obsQuotaAddLimit => 'Tambah batas';

  @override
  String get obsQuotaNoLimits =>
      'Belum ada batas kuota — tambahkan satu untuk melacak pemakaian terhadap batas.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Hapus batas $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Reset dalam $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Jendela pemakaian';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Pemakaian teramati di semua provider, tanpa batas.';

  @override
  String get obsQuotaNoUsage => 'Belum ada pemakaian yang tercatat.';

  @override
  String get obsQuotaTokensUsed => 'Token terpakai';

  @override
  String get obsQuotaRequests => 'Request';

  @override
  String get obsQuotaUnitTokens => 'token';

  @override
  String get obsQuotaUnitRequests => 'request';

  @override
  String get obsQuotaUnitCost => 'biaya';

  @override
  String get obsQuotaAddLimitTitle => 'Tambah batas kuota';

  @override
  String get obsQuotaProviderLabel => 'Provider';

  @override
  String get obsQuotaWindowLabel => 'Jendela';

  @override
  String get obsQuotaUnitLabel => 'Satuan';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Batas ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'Dalam sen AS (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Peringatan';

  @override
  String get obsQuotaStatusExhausted => 'Habis';

  @override
  String get obsQuotaStatusUnknown => 'Tidak diketahui';

  @override
  String get obsGoalNoActiveTitle => 'Tidak ada tujuan aktif';

  @override
  String get obsGoalNoActiveBody =>
      'Tetapkan tujuan agar agen punya objektif dan anggaran token opsional. Seiring run selesai, anggaran terisi dan agen didorong merampungkan ketika hampir habis.';

  @override
  String get obsGoalSetGoal => 'Tetapkan tujuan';

  @override
  String get obsGoalTokenBudget => 'Anggaran token';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens tersisa';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (anggaran belum ditetapkan)';
  }

  @override
  String get obsGoalTokensUsed => 'Token terpakai';

  @override
  String get obsGoalElapsed => 'Berlalu';

  @override
  String get obsGoalWrapUp => 'Rampungkan';

  @override
  String get obsGoalClear => 'Hapus tujuan';

  @override
  String get obsGoalFallbackTitle => 'Tujuan';

  @override
  String get obsGoalSubtitle => 'Anggaran Goal Mode';

  @override
  String get obsGoalStatusActive => 'Aktif';

  @override
  String get obsGoalStatusPaused => 'Dijeda';

  @override
  String get obsGoalStatusBudgetLimited => 'Dibatasi anggaran';

  @override
  String get obsGoalStatusComplete => 'Selesai';

  @override
  String get obsGoalStatusDropped => 'Dilepas';

  @override
  String get obsGoalObjectiveLabel => 'Objektif';

  @override
  String get obsGoalBudgetLabel => 'Anggaran token (opsional)';

  @override
  String get obsGoalSetAction => 'Tetapkan tujuan';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Keberhasilan %';

  @override
  String get obsBenchmarkPassed => 'Lulus';

  @override
  String get obsBenchmarkFailed => 'Gagal';

  @override
  String get obsBenchmarkErrors => 'Error';

  @override
  String get obsBenchmarkSpend => 'Pengeluaran';

  @override
  String get obsBenchmarkCostPerTask => 'Biaya / tugas';

  @override
  String get obsBenchmarkTrials => 'Percobaan';

  @override
  String get obsBenchmarkNoTrials => 'Belum ada run untuk dinilai.';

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
  String get obsBenchmarkTrialError => 'Kesalahan';

  @override
  String get obsBenchmarkTrialRunning => 'Berjalan';

  @override
  String get obsBenchmarkReward => 'Imbalan';

  @override
  String get obsBenchmarkReport => 'Laporan';

  @override
  String get obsBenchmarkCopyMarkdown => 'Salin markdown';

  @override
  String get obsBenchmarkCopied => 'Laporan disalin ke papan klip';

  @override
  String get obsBehaviorCaption =>
      'Ini sinyal frustrasi yang diurai dari pesan Anda sendiri — gambaran kesehatan percakapan, bukan skor untuk agen. Dihitung secara lokal; tidak ada yang keluar dari perangkat ini.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Pesan dianalisis';

  @override
  String get obsBehaviorTotalSignals => 'Total sinyal';

  @override
  String get obsBehaviorYelling => 'Teriakan';

  @override
  String get obsBehaviorProfanity => 'Umpatan';

  @override
  String get obsBehaviorAnguish => 'Kesedihan';

  @override
  String get obsBehaviorNegation => 'Negasi';

  @override
  String get obsBehaviorRepetition => 'Pengulangan';

  @override
  String get obsBehaviorBlame => 'Menyalahkan';

  @override
  String get obsBehaviorConversationsTitle => 'Percakapan paling frustrasi';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Diurutkan berdasarkan kepadatan sinyal di pesan Anda.';

  @override
  String get obsBehaviorNoSignals =>
      'Tidak ada sinyal frustrasi terdeteksi — semuanya lancar.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count pesan dianalisis';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count sinyal';
  }

  @override
  String get obsAgentStatusIdle => 'Menganggur';

  @override
  String get obsAgentKindSub => 'Sub';

  @override
  String get noChecksOnCommit =>
      'Belum ada check yang dijalankan pada commit ini.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Berjalan — $count job',
      one: 'Berjalan — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semua check lulus — $count job',
      one: 'Semua check lulus — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Selesai — $count job',
      one: 'Selesai — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total job',
      one: '1 job',
    );
    return '$failed dari $_temp0 gagal';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count job',
      one: '1 job',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matrix: $jobId';
  }

  @override
  String get jobLogsPending => 'Log akan muncul di sini saat job selesai.';

  @override
  String get jobLogsUnavailable => 'Log tidak tersedia untuk job ini.';

  @override
  String get noLogsForStep => 'Tidak ada log yang terekam untuk langkah ini.';

  @override
  String get jobLogsTruncated => 'Log dipotong — menampilkan keluaran terbaru.';

  @override
  String get fullLog => 'Log lengkap';

  @override
  String get copyLogs => 'Salin log';

  @override
  String get resizeGraph => 'Seret untuk mengubah ukuran grafik';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Dimulai $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Selesai $time';
  }

  @override
  String get chatBridgesTitle => 'Jembatan chat';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Sebut bot di $provider untuk menugaskan agen, atau buat draf tiket dengan $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Hubungkan $provider';
  }

  @override
  String get chatDisconnectProvider => 'Putuskan';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName di $teamName';
  }

  @override
  String get chatStateLive => 'Aktif';

  @override
  String get chatStateConnecting => 'Menghubungkan…';

  @override
  String get chatStateError => 'Kesalahan koneksi';

  @override
  String get chatNotConnected => 'Tidak terhubung';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Streaming langsung nonaktif untuk aplikasi $provider ini — balasan tiba sebagai satu pesan.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Hanya admin yang dapat menghubungkan $provider untuk ruang kerja ini.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Buat aplikasi $provider, lalu tempel kredensialnya di sini. Control Center terhubung keluar ke $provider, jadi server ini tidak perlu alamat publik.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Buka konsol $provider';
  }

  @override
  String get chatOpenSetupGuide => 'Panduan penyiapan';

  @override
  String get chatFieldBotToken => 'Token bot';

  @override
  String get chatFieldAppToken => 'Token tingkat aplikasi';

  @override
  String get chatFieldConfigRefreshToken => 'Token konfigurasi aplikasi';

  @override
  String chatFieldOptional(String label) {
    return '$label (opsional)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Hubungkan akun $provider saya';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Hubungkan akun $provider Anda agar pesan yang Anda kirim di sana dikaitkan dengan Anda.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Terhubung ke $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Hubungkan akun $provider Anda';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Kirim kode ini ke bot $provider lewat pesan langsung. Berlaku sekali dan kedaluwarsa dalam 15 menit.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Akun $provider Anda sudah terhubung — pesan yang Anda kirim di sana dikaitkan dengan Anda.';
  }

  @override
  String get chatLinkedAccounts => 'Akun terhubung';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Belum ada yang menghubungkan akun $provider mereka.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count akun terhubung',
      one: '1 akun terhubung',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · dicocokkan lewat email';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · terhubung dengan kode';
  }

  @override
  String get chatUnlink => 'Batalkan tautan';

  @override
  String get chatCustomizeBot => 'Sesuaikan bot';

  @override
  String get chatCustomizeBotDescription =>
      'Ubah nama bot, ubah apa yang dikatakannya tentang dirinya, atau ubah nama perintah slash.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center memerlukan token konfigurasi aplikasi untuk mengedit bot. Hubungkan ulang dan sertakan token.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Buat aplikasi $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center dapat membuat aplikasi $provider untuk Anda, dengan izin dan event yang sudah diatur. Anda menyelesaikan di $provider, lalu tempel kredensial di sini.';
  }

  @override
  String get chatCreateApp => 'Buat aplikasi';

  @override
  String get chatCreateAppCta => 'Buatkan aplikasi';

  @override
  String get chatAppNameLabel => 'Nama aplikasi';

  @override
  String get chatBotDisplayNameLabel =>
      'Nama bot (yang diketik anggota setelah @)';

  @override
  String get chatDescriptionLabel => 'Deskripsi singkat';

  @override
  String get chatAgentDescriptionLabel =>
      'Yang dikatakan bot dapat dilakukannya';

  @override
  String get chatCommandLabel => 'Perintah slash';

  @override
  String get chatDirectMessages => 'Pesan langsung';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Memungkinkan anggota mengobrol dengan bot lewat DM. Mungkin memerlukan paket berbayar $provider.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider membuat aplikasi $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Beberapa langkah tersisa dan hanya $provider yang dapat melakukannya:';
  }

  @override
  String get chatStepAppToken => 'Buat token tingkat aplikasi';

  @override
  String get chatStepInstall => 'Instal aplikasi';

  @override
  String get chatOpenAppSettings => 'Buka pengaturan aplikasi';

  @override
  String get chatContinueToCredentials => 'Tempel kredensial';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot diperbarui di $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider mengubah izin aplikasi. Instal ulang aplikasi agar berlaku.';
  }

  @override
  String get chatReinstallApp => 'Instal ulang aplikasi';

  @override
  String chatIconNotEditable(String provider) {
    return 'Ikon bot hanya dapat diubah di pengaturan aplikasi $provider sendiri.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Anda juga dapat membuatnya sendiri di $provider — token tidak diperlukan. Pengaturan di atas ikut bersama tautan.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Buat di $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider dibuka di browser Anda dengan konfigurasi ini sudah terisi. Buat aplikasinya di sana, lalu selesaikan langkah-langkah ini dan kembali dengan token.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider tidak melaporkan aplikasi mana yang dibuat, jadi menyesuaikan bot dari sini memerlukan token konfigurasi aplikasi nanti.';
  }

  @override
  String get chatStepCreateApp =>
      'Buat aplikasi dari konfigurasi yang sudah terisi';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Pilih ruang kerja di $provider lalu konfirmasi.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, dengan cakupan connections:write.';

  @override
  String get chatStepInstallHint => 'Install app → salin bot user OAuth token.';

  @override
  String get aboutAppVersion => 'Versi aplikasi';

  @override
  String get aboutServerVersion => 'Server terhubung';

  @override
  String get aboutRpcCatalog => 'Katalog RPC';

  @override
  String get aboutServerUnknown => 'Tidak dilaporkan';

  @override
  String get serverStaleTitle =>
      'Server terbundel lebih lama dari aplikasi ini';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'cc_server yang berjalan adalah $serverVersion sedangkan aplikasi ini $appVersion. Mulai ulang aplikasi agar memakai build server terbundel terbaru.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Server yang terhubung lebih lama dari aplikasi ini';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'cc_server yang terhubung adalah $serverVersion sedangkan aplikasi ini $appVersion. Perbarui server lalu mulai ulang proses cc_server-nya.';
  }

  @override
  String get updateCheckButton => 'Periksa pembaruan';

  @override
  String get updateChecking => 'Memeriksa pembaruan…';

  @override
  String get updateUpToDate => 'Anda sudah yang terbaru';

  @override
  String get updateDeferredBusy =>
      'Pembaruan siap, tetapi rapat sedang direkam — akan diminta setelah rapat berakhir.';

  @override
  String get updateOpenedReleasesPage =>
      'Halaman rilis dibuka di browser Anda.';

  @override
  String get updateCheckFailed => 'Pemeriksaan pembaruan gagal';

  @override
  String updateAvailableVersion(String version) {
    return 'Versi $version tersedia.';
  }

  @override
  String get updateBannerTitle => 'Control Center baru tersedia';

  @override
  String get updateBannerRefresh => 'Muat ulang';

  @override
  String get updateBlockedRecording =>
      'Muat ulang dijeda saat rapat sedang direkam — akan dimuat ulang setelah rapat berakhir.';

  @override
  String get settingsScopeYou => 'Anda';

  @override
  String get settingsScopeWorkspace => 'Ruang kerja';

  @override
  String get settingsScopeServer => 'Server';

  @override
  String get settingsProfile => 'Profil & identitas';

  @override
  String get settingsYourDevices => 'Perangkat Anda';

  @override
  String get settingsWorkspaceGeneral => 'Umum';

  @override
  String get settingsServerConnection => 'Koneksi & status';

  @override
  String get settingsModelProviders => 'Penyedia model';

  @override
  String get settingsVoiceModels => 'Model suara & rapat';

  @override
  String get settingsDiagnostics => 'Diagnostik & privasi';

  @override
  String get settingsAbout => 'Tentang';

  @override
  String get settingsProfileDescription =>
      'Nama, email, dan identitas git Anda di ruang kerja ini. Mengganti ruang kerja mengganti overlay ini; nama pengguna, masuk, dan perangkat Anda tetap di akun Anda di Anda → Profil.';

  @override
  String get settingsServerConnectionDescription =>
      'Server yang dihubungi klien ini, dan cara server ini dibagikan (mDNS, tunnel, relay).';

  @override
  String get settingsAboutDescription => 'Identitas build dan pembaruan.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolasi, pengindeksan, sinkronisasi, logging, dan pelaporan crash untuk instalasi ini.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Kebijakan dan konvensi yang dipakai bersama oleh semua orang di ruang kerja ini.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Templat catatan dan suara tersimpan untuk rapat di ruang kerja ini.';

  @override
  String get settingsWorkspacePolicyLabel => 'Kebijakan ruang kerja';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Berlaku untuk setiap anggota dan setiap agen di ruang kerja ini.';

  @override
  String get settingsSecretGlobsLabel => 'Pengecualian jalur rahasia';

  @override
  String get settingsSecretGlobsHelp =>
      'Satu glob per baris. Jalur ini disembunyikan dari viewer dan tamu pada permukaan yang menampilkan kode, di atas default bawaan.';

  @override
  String get settingsReviewConcurrencyLabel => 'Fan-out tinjauan';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Berapa banyak peninjau yang dikirim secara paralel jika jumlahnya tidak ditentukan.';

  @override
  String get settingsReviewLevelLabel => 'Tingkat tinjauan';

  @override
  String get settingsReviewLevelHelp =>
      'Seberapa dalam tinjauan AI, dan seberapa banyak temuan yang dilaporkan di awal. Tidak ada yang dibuang — tingkat yang lebih ringan mengelompokkan temuan minor alih-alih menghapusnya.';

  @override
  String get reviewLevelLight => 'Ringan';

  @override
  String get reviewLevelBalanced => 'Seimbang';

  @override
  String get reviewLevelThorough => 'Menyeluruh';

  @override
  String get reviewLevelLightHint =>
      'Satu peninjau. Hanya yang benar-benar penting yang dilaporkan di awal.';

  @override
  String get reviewLevelBalancedHint =>
      'Tiga peninjau yang mencakup QA, arsitektur, dan implementasi.';

  @override
  String get reviewLevelThoroughHint =>
      'Menambah spesialis keamanan dan performa, dan melaporkan semua temuan.';

  @override
  String get askAiReviewAtLevel => 'Tinjau pada tingkat lain';

  @override
  String get reviewFindingResolve => 'Diperbaiki';

  @override
  String get reviewFindingResolveHint =>
      'Tandai temuan ini sebagai diperbaiki. Tidak lagi dihitung dalam tinjauan.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Peninjau $number';
  }

  @override
  String get reviewFindingDismiss => 'Abaikan';

  @override
  String get reviewFindingDismissHint =>
      'Bukan masalah nyata. Peninjau tidak akan menandai pola ini lagi pada PR berikutnya.';

  @override
  String get reviewFindingReopen => 'Buka kembali';

  @override
  String get reviewFindingStatusUndoLabel => 'Status temuan';

  @override
  String get reviewFindingDismissTitle => 'Abaikan temuan ini';

  @override
  String get reviewFindingDismissReasonHint =>
      'Mengapa ini tidak berlaku? Peninjau akan membacanya.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Tidak dapat memperbarui temuan: $error';
  }

  @override
  String get reviewStaleTitle => 'Tinjauan ini sudah usang';

  @override
  String get reviewStaleBody =>
      'Pull request sudah berubah sejak tinjauan ini dijalankan. Temuan mungkin merujuk ke kode yang sudah tidak ada.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Ditinjau pada $sha';
  }

  @override
  String get reviewStaleRerun => 'Tinjau lagi';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Tinjauan usang pada #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title memiliki commit baru sejak tinjauan terakhir.';
  }

  @override
  String get reviewCategorySecurity => 'Keamanan';

  @override
  String get reviewCategoryStability => 'Stabilitas';

  @override
  String get reviewCategoryDataIntegrity => 'Integritas data';

  @override
  String get reviewCategoryCorrectness => 'Kebenaran';

  @override
  String get reviewCategoryPerformance => 'Performa';

  @override
  String get reviewCategoryMaintainability => 'Keterpeliharaan';

  @override
  String get reviewEffortQuickWin => 'Cepat selesai';

  @override
  String get reviewEffortModerate => 'Sedang';

  @override
  String get reviewEffortHeavyLift => 'Pekerjaan besar';

  @override
  String get reviewProposedFix => 'Perbaikan yang diusulkan';

  @override
  String get reviewAiAgentPrompt => 'Prompt untuk agen AI';

  @override
  String get reviewCopyAiPrompt => 'Salin prompt';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Hanya admin ruang kerja yang dapat mengubah ini.';

  @override
  String get settingsModelsTitle => 'Model';

  @override
  String get settingsModelsDescription =>
      'Model dan upaya yang dipakai run jika tidak ada yang menyebut satu, dan model yang dipakai tugas singkat.';

  @override
  String get settingsModelsDefaultTitle => 'Model default';

  @override
  String get settingsModelsDefaultDescription =>
      'Percakapan, node pipeline, dan jadwal yang tidak menyebut model akan berjalan dengan model ini. Percakapan dapat mengubahnya kapan saja.';

  @override
  String get settingsModelsDefaultUnset => 'Belum diatur';

  @override
  String get settingsModelsDefaultMissing =>
      'Tanpa default, run yang tidak menyebut model akan ditolak sampai seseorang memilih satu.';

  @override
  String get settingsModelsSmallTaskTitle => 'Model untuk tugas singkat';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Judul, ringkasan, dan tugas singkat lain memakai model ini. Otomatis memilih model cepat dari penyedia model default.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Otomatis';

  @override
  String get workspaceBudgetTitle => 'Anggaran bulanan';

  @override
  String get workspaceBudgetDescription =>
      'Batas paling banyak biaya run ruang kerja ini dalam satu bulan kalender, dihitung dalam UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent terpakai dari $limit bulan ini ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent terpakai bulan ini. Belum ada batas yang diatur.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Batas bulanan';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Masukkan jumlah di atas nol, hingga $max.';
  }

  @override
  String get workspaceBudgetSave => 'Simpan batas';

  @override
  String get workspaceBudgetRemove => 'Hapus batas';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Tahan run tanpa pengawasan di batas';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Saat pengeluaran bulan ini mencapai batas, run yang dimulai tanpa diketik seseorang (jadwal, tujuan, balasan permintaan tarik, laporan dari percakapan anak) menunggu hingga 7 hari untuk batas yang lebih tinggi atau bulan berikutnya, dan agen tidak dapat memulai percakapan anak. Run yang sudah berjalan akan selesai, dan pesan yang dikirim seseorang tetap memulai run. Saat dimatikan, mencapai batas hanya mencatat peringatan.';

  @override
  String get workspaceBudgetBlockedTitle => 'Batas bulanan sudah tercapai';

  @override
  String get workspaceBudgetBlockedBody =>
      'Run tanpa pengawasan sedang menunggu dan agen tidak dapat memulai percakapan anak. Naikkan atau hapus batas untuk melepaskannya, atau tunggu bulan berikutnya.';

  @override
  String get chatMyAccountsTitle => 'Akun chat tertaut';

  @override
  String get settingsServerSso => 'Single sign-on';

  @override
  String get settingsServerSsoDescription =>
      'Login SAML dan OpenID Connect dengan penyediaan pengguna';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Pengguna dapat masuk dengan penyedia ini';

  @override
  String get ssoEnabledDescriptionOn => 'Masuk sudah aktif untuk penyedia ini';

  @override
  String get ssoIdpMetadataLabel => 'XML metadata IdP';

  @override
  String get ssoIdpMetadataHint => 'tempel XML EntityDescriptor IdP';

  @override
  String get ssoEmailAttributeLabel => 'Atribut email';

  @override
  String get ssoDisplayNameAttributeLabel => 'Atribut nama tampilan';

  @override
  String get ssoGroupsAttributeLabel => 'Atribut grup';

  @override
  String get ssoIssuerLabel => 'URL issuer';

  @override
  String get ssoClientIdLabel => 'Client ID';

  @override
  String get ssoGroupsClaimLabel => 'Claim grup';

  @override
  String get ssoAutoMemberLabel =>
      'Tambahkan pengguna ke setiap ruang kerja pada login pertama';

  @override
  String get ssoAutoMemberDescription =>
      'Matikan untuk mewajibkan undangan per ruang kerja';

  @override
  String get ssoAllowJitLabel =>
      'Sediakan pengguna yang belum dikenal pada login pertama';

  @override
  String get ssoAllowJitDescription =>
      'Matikan untuk menolak pengguna tanpa akun yang sudah ada';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Terima masuk tidak diminta (dipicu IdP)';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Khusus untuk portal IdP yang membuka aplikasi secara langsung';

  @override
  String get ssoWantResponseSignedLabel =>
      'Wajibkan amplop respons yang ditandatangani';

  @override
  String get ssoWantResponseSignedDescription =>
      'Tanda tangan assertion selalu wajib';

  @override
  String get ssoTestConnectionButton => 'Uji koneksi';

  @override
  String get ssoTestConnectionOk => 'Koneksi berhasil:';

  @override
  String get ssoCopySpMetadata => 'Salin metadata SP';

  @override
  String get ssoCopySpMetadataDone => 'Metadata SP disalin ke papan klip';

  @override
  String get ssoSavedToast => 'Pengaturan single sign-on disimpan';

  @override
  String get ssoUnavailable =>
      'Server ini tidak mengekspos pengaturan single sign-on. Perbarui binary server lalu coba lagi.';

  @override
  String get ssoScimCardTitle => 'Penyediaan pengguna (SCIM)';

  @override
  String get ssoScimDescription =>
      'Arahkan konektor SCIM penyedia identitas ke endpoint di bawah dengan bearer token. Deprovisioning mencabut sesi dan akses ruang kerja dalam hitungan detik. Server harus dapat dijangkau oleh IdP (tunnel atau URL publik).';

  @override
  String get ssoScimEndpoint => 'Endpoint SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Atur URL publik server atau aktifkan tunnel terlebih dahulu';

  @override
  String get ssoScimRegenerate => 'Buat ulang token';

  @override
  String get ssoScimRegenerateConfirm =>
      'Buat bearer token SCIM baru? Token sebelumnya langsung berhenti berfungsi.';

  @override
  String get ssoScimTokenTitle => 'Bearer token';

  @override
  String get ssoScimTokenPresent => 'Token sudah dikonfigurasi';

  @override
  String get ssoScimTokenAbsent =>
      'Belum ada token — buat satu untuk mengaktifkan SCIM';

  @override
  String get ssoScimTokenOnce => 'Token SCIM (ditampilkan sekali)';

  @override
  String ssoSignInWith(String provider) {
    return 'Masuk dengan $provider';
  }

  @override
  String get ssoOpensBrowser => 'Membuka browser untuk menyelesaikan masuk';

  @override
  String get ssoWaitingForBrowser => 'Menunggu browser menyelesaikan masuk…';

  @override
  String get ssoBrowserOpenFailed =>
      'Tidak dapat membuka browser untuk single sign-on';

  @override
  String get ssoUseManualPairing =>
      'Masuk dengan undangan atau kunci pairing sebagai gantinya';

  @override
  String get ssoHideManualPairing => 'Sembunyikan pairing manual';

  @override
  String get ssoClientIdHint =>
      'Klien publik (PKCE) — rahasia tidak diperlukan';

  @override
  String get ssoClientSecretLabel => 'Client secret (opsional)';

  @override
  String get ssoClientSecretHintUnset =>
      'Hanya diperlukan untuk klien IdP rahasia';

  @override
  String get ssoClientSecretHintSet =>
      'Rahasia sudah tersimpan — biarkan kosong untuk mempertahankannya';

  @override
  String get ssoPairingToggle =>
      'Izinkan pairing manual (kode undangan dan kunci pairing)';

  @override
  String get ssoPairingToggleDescription =>
      'Matikan agar bergabung hanya lewat single sign-on — perangkat baru datang melalui login SSO; perangkat yang sudah ada tetap berfungsi';

  @override
  String get ssoPairConfirmTitle => 'Hubungkan ke server?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Kredensial masuk untuk $server tiba, tetapi tidak ada proses masuk yang dimulai dari aplikasi ini. Hubungkan ke server ini?';
  }

  @override
  String get ssoPairConfirmConnect => 'Hubungkan';

  @override
  String get ssoPairConfirmCancel => 'Abaikan';

  @override
  String get forgeConnections => 'Hosting kode';

  @override
  String get connect => 'Hubungkan';

  @override
  String get disconnect => 'Putuskan';

  @override
  String get notConnected => 'Tidak terhubung';

  @override
  String get checkingConnection => 'Memeriksa koneksi…';

  @override
  String forgeTokenTitle(String forge) {
    return 'Token $forge';
  }

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsAudioDescription =>
      'Mikrofon, dikte, deteksi rapat, dan keluaran soundscape.';

  @override
  String get audioDevicesSection => 'Perangkat audio';

  @override
  String get inputProfileSection => 'Profil input';

  @override
  String get inputProfileVoiceIsolation => 'Isolasi suara';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Suara Anda di depan. Musik, video, dan suara lain di sekitar Anda dikecilkan sebelum dikte dan rapat ditranskripsikan.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Mikrofon apa adanya, tanpa pemrosesan. Untuk ruangan yang tenang, atau mikrofon yang sudah membersihkan suaranya sendiri.';

  @override
  String get inputProfileCustom => 'Kustom';

  @override
  String get inputProfileCustomHint => 'Pilih sendiri pemrosesannya.';

  @override
  String get inputProfileEchoCancellation => 'Peredam gema';

  @override
  String get inputProfileEchoCancellationHint =>
      'Menghilangkan suara yang diputar komputer ini dari mikrofon, sehingga video atau panggilan tidak dicatat seolah-olah Anda yang mengucapkannya.';

  @override
  String get inputProfileNoiseSuppression => 'Peredam bising';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Memperkecil suara yang bukan suara Anda sebelum ditranskripsi.';

  @override
  String get voiceInputBehaviorSection => 'Dikte dan rapat';

  @override
  String get audioOutputDeviceTitle => 'Perangkat keluaran';

  @override
  String get audioOutputDefaultHint =>
      'Semua suara aplikasi diputar lewat keluaran default sistem.';

  @override
  String get audioOutputGone =>
      'Perangkat keluaran yang dipilih tidak lagi terhubung — default sistem digunakan sampai Anda memilih yang lain.';

  @override
  String get reviewHubIntroBody =>
      'Agen menganalisis diff, memetakan area perubahan, dan mencapai putusan konsensus.';

  @override
  String get reviewHubAlreadyRunning =>
      'Review sudah berjalan untuk pull request ini';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Sejak review terakhir: $resolved terselesaikan · $added baru · $open masih terbuka';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Terakhir direview di $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Kirim $count temuan ke agen';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Kirim $count yang dipilih ke agen';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Komentari $count yang dipilih';
  }

  @override
  String get webConnectStayConnected => 'Tetap terhubung di perangkat ini';

  @override
  String get webConnectStayConnectedDetail =>
      'Tetap terhubung di perangkat ini (menyimpan kunci Anda di browser ini)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Gagal membuat ruang kerja: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'di-commit $relative';
  }

  @override
  String get newConversation => 'Percakapan baru';

  @override
  String get untitledConversation => 'Percakapan tanpa judul';

  @override
  String get conversationTitleOptionalHint =>
      'Opsional — biarkan kosong dan model judul akan menamainya otomatis';

  @override
  String get contentSynthesizerUnavailable =>
      'Agen Content synthesizer tidak ada atau tidak memiliki runner yang berfungsi';

  @override
  String get conversationTitleGenerate => 'Buat';

  @override
  String get conversationTitleNoMessages =>
      'Kirim pesan terlebih dahulu. Judul dibuat dari pesan itu.';

  @override
  String get conversationTitleGenerateFailed =>
      'Tidak dapat membuat judul. Coba lagi.';

  @override
  String get startThread => 'Mulai thread';

  @override
  String get deleteSpaceConfirm => 'Hapus space ini? Semua pesan akan hilang.';

  @override
  String threadTabTitle(String title) {
    return 'Thread: $title';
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
  String get signInAgain => 'Masuk lagi';

  @override
  String get forgeSignInBannerTitle =>
      'Hosting kode belum terhubung di ruang kerja ini';

  @override
  String get forgeSignInBannerBody =>
      'Sebuah sesi masuk kedaluwarsa atau dicabut, atau ruang kerja ini memakai GitHub App sendiri. Pull request, ulasan, dan sinkronisasi repositori dijeda sampai Anda masuk.';

  @override
  String get forgeSignInBannerAction => 'Masuk';

  @override
  String get ticketing => 'Tiket';

  @override
  String get ticketingProviderHelp =>
      'Tempat tiket Anda disimpan. Lokal menyimpannya di Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (segera)';
  }

  @override
  String get ticketProviderLocal => 'Lokal';

  @override
  String get providerApps => 'Aplikasi penyedia';

  @override
  String get providerAppsDescription =>
      'Aplikasi yang didaftarkan sendiri oleh server ini di setiap penyedia. Orang masuk melalui aplikasi ini, dan pekerjaan latar belakang seperti webhook, polling, dan sinkronisasi berjalan di atasnya, tidak pernah di atas sesi masuk seseorang.';

  @override
  String get providerAppId => 'Id aplikasi';

  @override
  String get providerPrivateKey => 'Kunci privat';

  @override
  String get providerClientId => 'Id klien';

  @override
  String get providerClientSecret => 'Rahasia klien';

  @override
  String get providerCallbackUrl => 'URL callback';

  @override
  String get providerAppFullyConfigured =>
      'Server dapat bertindak sebagai dirinya sendiri, dan orang dapat masuk.';

  @override
  String get providerAppServerOnly =>
      'Server dapat bertindak sebagai dirinya sendiri. Tambahkan id klien dan rahasia agar orang dapat masuk.';

  @override
  String get providerAppSignInOnly =>
      'Orang dapat masuk. Pekerjaan latar belakang memakai kredensial mereka.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Kredensial berfungsi. Dipasang di: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Browser tidak dapat dibuka. Salin tautan dan selesaikan masuk sendiri.';

  @override
  String get contextUsage => 'Penggunaan konteks';

  @override
  String get contextUsageFull => 'penuh';

  @override
  String get contextUsageTokens => 'token';

  @override
  String get contextSeeMore => 'Lihat selengkapnya';

  @override
  String get contextSegmentSystemPrompt => 'Prompt sistem';

  @override
  String get contextSegmentRules => 'Aturan';

  @override
  String get contextSegmentSkills => 'Skill';

  @override
  String get contextSegmentToolDefinitions => 'Definisi alat';

  @override
  String get contextSegmentMcpTools => 'MCP & alat dinamis';

  @override
  String get contextSegmentDeferredTools =>
      'Alat yang dimuat sesuai permintaan';

  @override
  String get contextSegmentSubagents => 'Percakapan anak';

  @override
  String get contextSegmentMemory => 'Memori';

  @override
  String get contextSegmentConversation => 'Percakapan';

  @override
  String get contextSegmentRunner => 'Prompt runner, alat, dan kerja giliran';

  @override
  String get contextUsageMeasured => 'Dilaporkan oleh panggilan model terakhir';

  @override
  String get contextUsageEstimated =>
      'Perkiraan hingga sebuah run melaporkan penggunaan';

  @override
  String get contextExplorerTitle => 'Konteks';

  @override
  String get contextExplorerEverything => 'Semua';

  @override
  String get contextExplorerSelectPart => 'Pilih bagian untuk memeriksa isinya';

  @override
  String get contextExplorerUnavailable => 'Rincian konteks tidak tersedia';

  @override
  String get contextRetry => 'Coba lagi';

  @override
  String get settingsFieldOptional => 'Opsional';

  @override
  String get settingsFilterHint => 'Saring daftar ini';

  @override
  String get settingsValueNotAvailable => 'Belum tersedia';

  @override
  String get settingsNoEntriesYet => 'Belum ada apa-apa di sini';

  @override
  String get settingsChangedBadge => 'Diubah';

  @override
  String get ssoConnectionCardDescription =>
      'Pilih cara orang masuk ke server ini, lalu aktifkan koneksi itu.';

  @override
  String get ssoUseSamlForSignIn => 'Gunakan SAML untuk masuk';

  @override
  String get ssoUseOidcForSignIn => 'Gunakan OpenID Connect untuk masuk';

  @override
  String get ssoSaveConnection => 'Simpan koneksi';

  @override
  String get ssoStateLive => 'Berjalan';

  @override
  String get ssoStateConfiguredOff => 'Dikonfigurasi, nonaktif';

  @override
  String get ssoStateOnIncomplete => 'Nyala, belum lengkap';

  @override
  String get ssoStateActive => 'Aktif';

  @override
  String get ssoStateAllowed => 'Diizinkan';

  @override
  String get ssoStateNoToken => 'Tidak ada token';

  @override
  String get ssoSummaryDirectorySync => 'Sinkronisasi direktori';

  @override
  String get ssoSummaryManualPairing => 'Pemadanan manual';

  @override
  String get ssoNoMethodLiveNote =>
      'Belum ada metode masuk yang berjalan. Perangkat baru bergabung dengan undangan atau kunci pemadanan sampai Anda mengonfigurasi koneksi dan mengaktifkannya.';

  @override
  String get ssoMethodSamlBlurb =>
      'Untuk penyedia identitas yang mendukung SAML 2.0, seperti Okta, Entra ID, atau Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Untuk penyedia identitas yang mendukung OpenID Connect. Biasanya lebih sederhana dari keduanya untuk disiapkan.';

  @override
  String get ssoGroupIdentityProvider => 'Penyedia identitas';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Dari mana assertion berasal, dan cara server ini memverifikasinya.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Issuer yang dipercaya server ini, dan klien yang digunakan untuk autentikasi.';

  @override
  String get ssoSpEntityIdShortLabel => 'ID entitas SP';

  @override
  String get ssoSpEntityIdDescription =>
      'Kosongkan untuk menurunkannya dari URL server.';

  @override
  String get ssoIssuerDescription =>
      'URL dasar yang menyajikan dokumen discovery penyedia.';

  @override
  String get ssoSecretStored => 'Tersimpan';

  @override
  String get ssoGroupHandoff => 'Yang dibutuhkan identity provider Anda';

  @override
  String get ssoGroupHandoffDescription =>
      'Tempelkan ini ke aplikasi yang Anda buat di penyedia.';

  @override
  String get ssoOriginUnknownTitle =>
      'Server ini tidak mengetahui URL publiknya';

  @override
  String get ssoOriginUnknownBody =>
      'URL masuk dan callback dibuat dari URL tersebut, jadi penyedia tidak dapat menjangkau server ini sampai salah satunya diatur. Tambahkan URL publik atau aktifkan tunnel di Server → Koneksi.';

  @override
  String get ssoAcsUrlLabel => 'URL assertion consumer service (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'Tempat penyedia mengirim assertion yang ditandatangani.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'ID entitas service provider';

  @override
  String get ssoMetadataUrlLabel => 'URL metadata SP';

  @override
  String get ssoMetadataUrlDescription =>
      'Penyedia yang mengimpor metadata dapat mengambilnya dari sini.';

  @override
  String get ssoRedirectUriLabel => 'URI pengalihan';

  @override
  String get ssoRedirectUriDescription =>
      'Tambahkan ini ke URI pengalihan yang diizinkan pada aplikasi penyedia.';

  @override
  String get ssoSignInUrlLabel => 'URL masuk';

  @override
  String get ssoSignInUrlDescription =>
      'Arahkan orang ke sini untuk memulai masuk dengan single sign-on.';

  @override
  String get ssoGroupAttributeMapping => 'Pemetaan atribut';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Klaim mana yang membawa setiap bidang. Pertahankan default kecuali penyedia Anda mengubah namanya.';

  @override
  String get ssoGroupAccess => 'Akses dan peran';

  @override
  String get ssoGroupAccessDescription =>
      'Apa yang boleh dilakukan orang yang berhasil masuk.';

  @override
  String get ssoDefaultRoleShortLabel => 'Peran default';

  @override
  String get ssoDefaultRoleDescription =>
      'Diberikan kepada siapa pun yang grupnya tidak cocok dengan pemetaan di bawah.';

  @override
  String get ssoRoleMapShortLabel => 'Pemetaan grup ke peran';

  @override
  String get ssoRoleMapDescription =>
      'Grup yang cocok pertama yang berlaku. Owner tidak dapat diberikan dengan cara ini.';

  @override
  String get ssoRoleMapGroupHint => 'Nama grup dari penyedia Anda';

  @override
  String get ssoRoleMapAdd => 'Tambah pemetaan';

  @override
  String get ssoRoleMapEmpty =>
      'Tidak ada pemetaan — semua orang mendapat peran default.';

  @override
  String get ssoClockSkewShortLabel => 'Selisih jam';

  @override
  String get ssoClockSkewDescription =>
      'Detik toleransi pada stempel waktu assertion. 90 cocok untuk sebagian besar penyedia.';

  @override
  String get ssoScimGenerate => 'Buat token';

  @override
  String get ssoScimTokenOnceBody =>
      'Disalin ke papan klip. Ditampilkan sekali dan tidak dapat dipulihkan, jadi tempelkan ke penyedia sekarang.';

  @override
  String get ssoPairingCardTitle => 'Pemasangan manual';

  @override
  String get ssoPairingCardDescription =>
      'Cara lain masuk ke server ini: kode undangan dan kunci pemasangan, untuk perangkat yang tidak melalui single sign-on.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count dari $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Tidak ada penyedia yang terhubung, jadi runtime agen bawaan tidak punya tempat untuk berjalan. Tambahkan kunci API atau masuk ke salah satunya di bawah.';

  @override
  String get providersFilterHint => 'Filter penyedia';

  @override
  String get providersNoneMatch => 'Tidak ada yang cocok dengan filter ini';

  @override
  String get providerDeniedHereTitle => 'Ditolak di ruang kerja ini';

  @override
  String get providerDeniedHereBody =>
      'Agen di sini tidak dapat menggunakan penyedia ini, meskipun sudah terhubung. Ruang kerja lain tidak terpengaruh.';

  @override
  String get providerNeedsSignIn => 'Masuk untuk menggunakan penyedia ini';

  @override
  String get providerNeedsApiKey =>
      'Tambahkan kunci API untuk menggunakan penyedia ini';

  @override
  String get providerApiKeyLabel => 'Kunci API';

  @override
  String get providerGenerationDefaults => 'Default penyedia';

  @override
  String get providerNoModelsYet =>
      'Belum ada model yang dilaporkan. Hubungkan penyedia, lalu sinkronkan.';

  @override
  String get providerModelsFilterHint => 'Filter model';

  @override
  String get adaptersNoneReadyNote =>
      'Tidak ada CLI runner dalam katalog yang ditemukan di mesin ini. Instal salah satu, lalu segarkan.';

  @override
  String get adaptersFilterHint => 'Filter runner';

  @override
  String get adaptersLaunchGroup => 'Peluncuran';

  @override
  String get adaptersLaunchGroupDescription =>
      'Yang diberikan ke runner ini saat agen memulainya. Atur ini sebelum menginstal CLI jika Anda mau.';

  @override
  String get adaptersEnvNone => 'Tidak ada yang diatur';

  @override
  String adaptersEnvCount(int count) {
    return '$count diatur';
  }

  @override
  String get adapterArgumentsDescription =>
      'Ditambahkan ke baris perintah runner pada setiap peluncuran.';

  @override
  String get settingsStateFailed => 'Gagal';

  @override
  String get providerAppsGroupServer => 'Bertindak sebagai server';

  @override
  String get providerAppsGroupServerDescription =>
      'Dipakai ruang kerja yang mengikuti aplikasi masuk server ini. Ruang kerja dengan aplikasinya sendiri menyiapkan App-nya di Ruang kerja → Integrasi.';

  @override
  String get providerAppsGroupPrConversations => 'Percakapan pull request';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Cara developer dapat berkomunikasi dengan server ini di GitHub pada ruang kerja yang mengikuti server ini. Ruang kerja dengan aplikasinya sendiri memiliki bot sendiri di Ruang kerja → Integrasi. Berfungsi tanpa webhook atau URL publik; server melakukan polling.';

  @override
  String get providerAppBotLogin => 'Login bot';

  @override
  String get providerAppBotLoginEmpty =>
      'Uji koneksi untuk menentukan login bot.';

  @override
  String get providerAppAskOnGitHub => 'Bertanya di GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Sebut login bot di atas dalam komentar pull request — akhiran [bot] bersifat opsional — untuk meminta tinjauan atau mengajukan pertanyaan, membalas di dalam thread tinjauannya, atau menambahkan label `ai-review` untuk meminta tinjauan.';

  @override
  String get providerAppsGroupSignIn => 'Masukkan anggota';

  @override
  String get providerAppsGroupSignInDescription =>
      'Memungkinkan setiap anggota menghubungkan akunnya sendiri dan mendapat kredensial sendiri.';

  @override
  String get providerAppCapActsAsServer => 'Bertindak sebagai server';

  @override
  String get providerAppCapSignsIn => 'Memasukkan anggota';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Tool';

  @override
  String get guardrailFamilyFiles => 'File';

  @override
  String get guardrailFamilyGit => 'Git dan pull request';

  @override
  String get guardrailFamilyMachine => 'Mesin dan jaringan';

  @override
  String get guardrailFamilyControl => 'Rahasia dan ruang kerja';

  @override
  String get guardrailScopeFieldLabel => 'Mengedit aturan untuk';

  @override
  String get guardrailScopeFieldDescription =>
      'Cakupan yang lebih sempit mengalahkan yang lebih luas. Aturan yang ditetapkan di sini berlaku di atas yang diwarisi.';

  @override
  String get guardrailClearAllHere => 'Hapus semua';

  @override
  String get guardrailFamilyCommands => 'Perintah';

  @override
  String get guardrailStandingApproval => 'Persetujuan sementara';

  @override
  String guardrailEntryAllow(String what) {
    return 'Diizinkan untuk $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Tanyakan dulu untuk $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Ditolak untuk $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'cabang $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'jalur $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'host $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'perintah $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'tool $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'perintah yang diawali $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'paling banyak $count sekaligus';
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
    return 'berakhir $time';
  }

  @override
  String get guardrailEntryNoEnd => 'sampai dicabut';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Cabut: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'Tidak dapat mencabutnya. Coba lagi.';

  @override
  String get guardrailEntryInactive => 'tidak berlaku saat ditolak';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diizinkan dalam $count kasus di bawah',
      one: 'Diizinkan dalam 1 kasus di bawah',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count persetujuan sementara untuk seluruh ruang kerja juga berlaku di sini.',
      one:
          '1 persetujuan sementara untuk seluruh ruang kerja juga berlaku di sini.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count persetujuan sementara diatur untuk Space atau Agen tertentu. Pilih Space atau Agen di atas untuk melihatnya.',
      one:
          '1 persetujuan sementara diatur untuk satu Space atau Agen. Pilih Space atau Agen di atas untuk melihatnya.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandboxing';

  @override
  String get sandboxingCardDescription =>
      'Apakah pekerjaan agen berjalan terisolasi dari host ini, dan apa yang masih dapat dijangkau agen terisolasi.';

  @override
  String get sandboxBackendNoneActive => 'Host, tanpa isolasi';

  @override
  String get sandboxSummaryHost => 'Host';

  @override
  String get sandboxGroupIsolation => 'Isolasi';

  @override
  String get sandboxGroupIsolationDescription =>
      'Tempat proses dan penulisan file agen benar-benar terjadi.';

  @override
  String get sandboxGroupAgentActions => 'Yang boleh dilakukan agen';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Push, membuka pull request, dan mengakses jaringan masing-masing diizinkan, perlu ditanyakan, atau ditolak di izin agen.';

  @override
  String get sandboxBackendFieldDescription =>
      'Otomatis memilih yang terkuat yang didukung host ini. Sematkan satu agar tidak berubah di luar kendali Anda.';

  @override
  String get sandboxSummaryInForce => 'Berlaku';

  @override
  String get rigsInstallHintLabel => 'Cara menginstalnya';

  @override
  String get rigsStarting => 'Memulai';

  @override
  String get rigsResidentMemory => 'Memori residen';

  @override
  String get notInstalledLabel => 'Tidak terinstal';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method memiliki perubahan yang belum disimpan';
  }

  @override
  String get collapseComment => 'Ciutkan komentar';

  @override
  String get expandComment => 'Bentangkan komentar';

  @override
  String get suggestedChange => 'Perubahan yang disarankan';

  @override
  String get emptyComment => 'Komentar kosong';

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
      other: '$count percakapan belum terselesaikan',
      one: '1 percakapan belum terselesaikan',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Menunggu tinjauan';

  @override
  String failedToResolveConversation(String error) {
    return 'Tidak dapat memperbarui percakapan: $error';
  }

  @override
  String get addSingleComment => 'Tambahkan komentar tunggal';

  @override
  String get addToReview => 'Tambahkan ke tinjauan';

  @override
  String get startAReview => 'Mulai tinjauan';

  @override
  String get commentModeAgent => 'Agen';

  @override
  String get commentModeComment => 'Komentar';

  @override
  String get commentModeReview => 'Tinjauan';

  @override
  String get commentDestination => 'Tujuan komentar';

  @override
  String get commentHintAgent => 'Kirim ke agen…';

  @override
  String get commentHintReview => 'Tambahkan ke tinjauan…';

  @override
  String get reviewNeedsABody =>
      'Tulis ringkasan atau antrekan komentar sebaris dulu';

  @override
  String get reviewSubmitted => 'Tinjauan dikirim';

  @override
  String get finishYourReview => 'Selesaikan tinjauan Anda';

  @override
  String get commentVerdict => 'Komentar';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentar tertunda',
      one: '1 komentar tertunda',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'dan $count lainnya';
  }

  @override
  String get queuedCommentHint =>
      'Komentar ini dikirim saat Anda mengirimkan tinjauan.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Baris $start sampai $end';
  }

  @override
  String get claudeAccountsTitle => 'Akun Claude Code';

  @override
  String get claudeAccountsDescription =>
      'Setiap akun adalah login Claude Code terpisah. Run memakai akun yang terlampir di bawah, dalam urutan ini.';

  @override
  String get claudeAccountsEmpty => 'Belum ada akun';

  @override
  String get claudeAccountAdd => 'Tambah akun';

  @override
  String get claudeAccountSignIn => 'Masuk';

  @override
  String get claudeAccountSignInAgain => 'Masuk lagi';

  @override
  String get claudeAccountSignInHint =>
      'Jalankan ini di terminal di server. Perintah ini membuka browser untuk menyelesaikan login, lalu menulis kredensial ke direktori akun ini.';

  @override
  String get claudeAccountSignedOut => 'Keluar';

  @override
  String get claudeAccountExpired => 'Login kedaluwarsa';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Login kedaluwarsa pada $when. Masuk lagi untuk memakai akun ini.';
  }

  @override
  String get claudeAccountMakeDefault => 'Jadikan default';

  @override
  String get claudeAccountDefault => 'Default';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Hapus $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Ini mengeluarkan akun dan menghapus direktorinya di server. Login-nya sendiri tidak terpengaruh.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Tidak dapat memeriksa akun ini: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% terpakai';
  }

  @override
  String get accountPoolStrategy => 'Rotasi';

  @override
  String get accountPoolPinned => 'Disematkan';

  @override
  String get accountPoolRoundRobin => 'Round robin';

  @override
  String get accountPoolSerial => 'Satu per satu';

  @override
  String get accountPoolPinnedHint =>
      'Selalu mulai dari akun pertama. Yang lain tetap sebagai cadangan jika gagal.';

  @override
  String get accountPoolRoundRobinHint =>
      'Sebar run ke semua akun, pindah ke yang berikutnya setiap dispatch.';

  @override
  String get accountPoolSerialHint =>
      'Habiskan akun pertama sebelum memakai yang berikutnya.';

  @override
  String get accountPoolMoveUp => 'Naikkan';

  @override
  String get accountPoolMoveDown => 'Turunkan';

  @override
  String get accountPoolUsingAll =>
      'Belum ada yang terlampir — semua akun dipakai, dalam urutan ini.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'kuota habis sampai $when';
  }

  @override
  String get accountPoolSignedOut => 'keluar';

  @override
  String get accountPoolExpired => 'login kedaluwarsa';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Tidak dapat memuat rotasi: $error';
  }

  @override
  String get providerSignedInAccount => 'akun yang masuk';

  @override
  String failedToPostReply(String error) {
    return 'Tidak dapat mengirim balasan: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Tidak dapat mengirim komentar: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Baris $line';
  }

  @override
  String get viewInDiff => 'Lihat di diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Akun sebelumnya';

  @override
  String get subscriptionUsageNextAccount => 'Akun berikutnya';

  @override
  String inReplyTo(String path) {
    return 'Membalas $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Tidak ada pemakaian yang dilaporkan untuk akun ini.';

  @override
  String get subscriptionUsageCredits => 'Kredit';

  @override
  String get subscriptionUsageBalance => 'Saldo';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return 'Sisa $amount';
  }

  @override
  String get reviewHubStaticRule => 'Aturan statis';

  @override
  String get reviewHubStarted => 'Review dimulai';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Ditemukan oleh aturan deterministik ($rule) pada baris yang ditambahkan pull request ini — bukan oleh agen reviewer.';
  }

  @override
  String get prReviewArtifactTab => 'PR review';

  @override
  String get prReviewRunning => 'Mereview pull request ini…';

  @override
  String get prReviewStarting => 'Memulai review…';

  @override
  String get prReviewStartingBody =>
      'Menyiapkan pohon kerja pull request ini. Reviewer mulai segera setelah siap.';

  @override
  String get prReviewFailed => 'Review gagal.';

  @override
  String get prReviewRerunning => 'Mereview ulang…';

  @override
  String get prReviewNoOpenFindings => 'Tidak ada temuan terbuka';

  @override
  String prReviewOpenFindings(int count) {
    return '$count temuan terbuka';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used dari $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Mengirim $posted komentar sebagai bot. $skipped dilewati (tanpa jangkar file), $failed gagal.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count temuan menarget kode yang tidak diubah pull request ini ($files). GitHub hanya menerima komentar sebaris pada diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Belum ada temuan review';

  @override
  String get reviewNoFindingsHint =>
      'Temuan muncul di sini saat agen mengirimkannya.';

  @override
  String reviewShowDismissed(int count) {
    return 'Tampilkan $count yang diabaikan';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Sembunyikan $count yang diabaikan';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ketidaksetujuan reviewer terdeteksi',
      one: '1 ketidaksetujuan reviewer terdeteksi',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Jenis';

  @override
  String get reviewFilterStatus => 'Status';

  @override
  String get reviewKindBug => 'Bug';

  @override
  String get reviewKindSuggestion => 'Saran';

  @override
  String get reviewKindRecommendation => 'Rekomendasi';

  @override
  String get reviewKindQuestion => 'Pertanyaan';

  @override
  String get reviewKindTicket => 'Tiket';

  @override
  String get spaceAllPrsMerged =>
      'Semua pull request di ruang ini telah digabungkan. Arsipkan ruang ini?';

  @override
  String get spaceKeepAfterMerge => 'Tidak, pertahankan ruang ini';

  @override
  String get spaceKeepAfterMergeHint =>
      'Anda tidak akan ditanya lagi untuk ruang ini.';

  @override
  String get archiveSpace => 'Arsipkan ruang';

  @override
  String get archivedSpaces => 'Ruang terarsip';

  @override
  String get archivedSpacesEmpty => 'Tidak ada ruang terarsip';

  @override
  String get restoreSpace => 'Pulihkan';

  @override
  String get archivedConversations => 'Percakapan terarsip';

  @override
  String get archivedConversationsEmpty => 'Tidak ada percakapan terarsip';

  @override
  String get restoreConversation => 'Pulihkan';

  @override
  String archivedWhen(String time) {
    return 'Diarsipkan $time';
  }

  @override
  String get deleteSpacePermanently => 'Hapus permanen';

  @override
  String get renameSpace => 'Ubah nama ruang';

  @override
  String get renameConversation => 'Ubah nama percakapan';

  @override
  String get spaceActions => 'Tindakan ruang';

  @override
  String get editSpaceRepos => 'Edit repositori';

  @override
  String get editSpaceReposTitle => 'Repositori ruang';

  @override
  String get editSpaceReposWarning =>
      'Menambah repositori akan checkout ke ruang ini; menghapusnya akan menghapus foldernya.';

  @override
  String get newSkill => 'Skill baru';

  @override
  String get newItemAction => 'Baru';

  @override
  String get zoomIn => 'Perbesar';

  @override
  String get zoomOut => 'Perkecil';

  @override
  String get resetZoom => 'Reset zoom';

  @override
  String get imageHostedOnGitHub => 'Gambar di-host di GitHub';

  @override
  String get imageOpenExternally => 'Gambar · buka secara eksternal';

  @override
  String get memoryScopeAll => 'Semua cakupan';

  @override
  String get memoryScopeWorkspace => 'Seluruh ruang kerja';

  @override
  String get memoryScopeFilterLabel => 'Filter menurut cakupan';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Dibatasi ke repositori $repo';
  }

  @override
  String get toolScreenshot => 'Tangkapan layar dari agen';

  @override
  String get toolImageUnavailable => 'Gambar tidak tersedia';

  @override
  String toolImagesUnavailable(int count) {
    return '$count gambar tidak tersedia';
  }

  @override
  String get shakeUnavailable => 'Shake tidak tersedia di server ini';

  @override
  String get shakeNothing =>
      'Tidak ada yang bisa di-shake — giliran terbaru dilindungi';

  @override
  String shakeDone(int tokens) {
    return 'Membebaskan sekitar $tokens token';
  }

  @override
  String get compactionDivider => 'Dipadatkan';

  @override
  String compactionDividerCount(int count) {
    return 'Dipadatkan · $count pesan dilipat';
  }

  @override
  String get composerDropToAttach => 'Lepas untuk lampirkan';

  @override
  String get composerAttachmentUploading => 'Mengunggah…';

  @override
  String get composerAttachmentReady => 'Siap';

  @override
  String get composerAttachmentUploadFailed => 'Gagal mengunggah';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Ukuran file melebihi batas $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'File ini tidak dapat dibaca';

  @override
  String get composerAttachmentWaitForUploads =>
      'Tunggu hingga lampiran selesai diunggah';

  @override
  String get composerAttachmentResolveFailures =>
      'Coba lagi atau hapus lampiran yang gagal diunggah sebelum mengirim';

  @override
  String get attachmentUnavailable => 'Lampiran tidak tersedia';

  @override
  String get attachmentUnavailableDetail =>
      'Lampiran ini tidak lagi disimpan di memori. Lampirkan lagi untuk melihat pratinjaunya.';

  @override
  String get attachmentPreviewFailed => 'Tidak dapat membuka file ini';

  @override
  String get attachmentPreviewUnsupported =>
      'Tidak ada pratinjau untuk jenis file ini';

  @override
  String get attachmentTooLargeToPreview => 'Terlalu besar untuk dipratinjau';

  @override
  String get attachmentOpenExternally => 'Buka di aplikasi default';

  @override
  String get asideEmpty => 'Belum ada yang bisa dikerjakan';

  @override
  String get asideFailed => 'Tidak bisa mendapatkan jawaban';

  @override
  String get handoffTitle => 'Serah terima';

  @override
  String get asideTitle => 'Pertanyaan sampingan';

  @override
  String get attachFilesOrDrop => 'Lampirkan file — atau jatuhkan di sini';

  @override
  String composerExpand(String shortcut) {
    return 'Perluas editor ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Ciutkan editor ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Perjelas tujuan';

  @override
  String get guidedGoalIntro =>
      'Agen yang bekerja tanpa pengawasan perlu tahu persis kapan pekerjaannya selesai. Beberapa pertanyaan dulu.';

  @override
  String get guidedGoalAnswerHint => 'Jawaban Anda';

  @override
  String get guidedGoalNext => 'Lanjut';

  @override
  String get guidedGoalStart => 'Mulai tujuan';

  @override
  String get guidedGoalSkip => 'Lewati dan jalankan apa adanya';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Masih belum ditentukan: $items';
  }

  @override
  String get conversationTreeTitle => 'Pohon percakapan';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cabang',
      one: '1 cabang',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Lanjutkan dari sini';

  @override
  String get conversationTreeFork => 'Cabangkan ke percakapan baru';

  @override
  String get conversationTreeCurrent => 'Di cabang ini';

  @override
  String get conversationTreeEmpty => 'Belum ada apa pun di sini';

  @override
  String get conversationTreeForked => 'Dibuat percakapan baru dari sini';

  @override
  String get conversationTreeSwitched => 'Sekarang dilanjutkan dari pesan itu';

  @override
  String exportSaved(String path) {
    return 'Disimpan ke $path';
  }

  @override
  String get exportFailed => 'Tidak bisa menulis ekspor';

  @override
  String get dumpCopied => 'Transkrip disalin ke papan klip';

  @override
  String get messageQueueHint =>
      'Terus ketik untuk mengantrekan perubahan lanjutan';

  @override
  String get steerNow => 'Arahkan';

  @override
  String get steerForce => 'Hentikan dan kirim';

  @override
  String get steeringQueueLabel => 'Pesan pengarahan dalam antrean';

  @override
  String get steeringDeliverUnavailable =>
      'Tidak ada agen yang sedang berjalan yang bisa menerimanya sekarang — tetap dalam antrean.';

  @override
  String get reorderSteeringCard => 'Ubah urutan pesan dalam antrean';

  @override
  String get editSteeringCard => 'Edit pesan dalam antrean';

  @override
  String get deleteSteeringCard => 'Hapus pesan dalam antrean';

  @override
  String get steeringBadge => 'Diarahkan';

  @override
  String get settingsSandboxLabel => 'Sandbox';

  @override
  String get sandboxExecGrantsTitle => 'Izin program';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Program yang boleh dijalankan agen dari salinan kerja repositori Anda. Setiap entri Anda setujui saat sandbox menanyakan.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Belum ada keputusan tercatat. Anda akan ditanya saat pertama kali agen perlu menjalankan program dari salinan kerjanya.';

  @override
  String get sandboxExecGrantRevoke => 'Cabut';

  @override
  String get sandboxExecGrantAllowed => 'Diizinkan';

  @override
  String get sandboxExecGrantBlocked => 'Diblokir';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Cabut keputusan ini?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Anda akan ditanya lagi saat agen perlu menjalankan program dari salinan ini.';

  @override
  String get sandboxExecGrantsSearchHint => 'Cari jalur';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Tidak ada izin yang cocok dengan pencarian Anda';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'File demo';

  @override
  String get demoFilePickerBody =>
      'Demo mensimulasikan unggahan: pilih salah satu dan dilampirkan ke pesan tanpa menyentuh disk.';

  @override
  String get demoFilePickerAttach => 'Lampirkan';

  @override
  String get demoReadOnlySave => 'Hanya baca di demo';

  @override
  String get demoBadgeTooltip =>
      'Anda sedang menjelajahi demo. Datanya fiktif dan agen-agennya mengikuti skrip.';

  @override
  String get demoFirstRunTitle => 'Anda sedang dalam demo langsung';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Ini aplikasi sungguhan yang berjalan di kode sungguhan — hanya datanya yang fiktif. Agen menayangkan jalankan sungguhan dari skrip, jadi tidak ada yang sampai ke model dan tidak ada yang dijalankan di mesin. Ruang kerja ini milik Anda sendiri dan hilang setelah $minutes menit.';
  }

  @override
  String get demoFirstRunDismiss => 'Mengerti';

  @override
  String get demoTourTitle => 'Yang perlu dilihat dulu';

  @override
  String get demoTourSubtitle =>
      'Empat tempat yang menunjukkan apa yang benar-benar dilakukan aplikasi.';

  @override
  String get demoTourSkip => 'Lewati';

  @override
  String get demoTourStarRepo => 'Beri bintang di GitHub';

  @override
  String get demoTourOpen => 'Buka';

  @override
  String get demoTourSpacesTitle => 'Bicara dengan agen';

  @override
  String get demoTourSpacesBody =>
      'Kirim pesan di space dan saksikan run streaming masuk — alur berpikir, pemanggilan tool, dan biaya, persis seperti run sungguhan.';

  @override
  String get demoTourReviewTitle => 'Tinjau pull request';

  @override
  String get demoTourReviewBody =>
      'Buka #412. Tinggalkan komentar sebaris atau kirim review; kata Anda masuk ke thread dan tetap di sana.';

  @override
  String get demoTourTicketsTitle => 'Ikuti pekerjaannya';

  @override
  String get demoTourTicketsBody =>
      'Tiket, todo, dan rencana tertaut ke percakapan yang sama yang sedang dijalani agen.';

  @override
  String get demoTourInboxTitle => 'Lihat seluruh operasi';

  @override
  String get demoTourInboxBody =>
      'Setiap peringatan dari setiap pilar masuk ke satu kotak masuk — review, tiket, run, dan rapat.';

  @override
  String get demoUnavailableTitle => 'Tidak tersedia di demo';

  @override
  String get demoUnavailableTerminal =>
      'Terminal menjalankan shell sungguhan di host server. Demo tidak punya permukaan eksekusi sama sekali — itulah yang membuatnya aman dibuka ke publik.';

  @override
  String get demoUnavailableRig =>
      'Enclosure adalah mesin virtual sekali pakai yang dikendalikan agen. Demo tidak menyalakan satu pun: endpoint publik yang bisa menyalakan VM bukanlah demo.';

  @override
  String get demoUnavailableEditor =>
      'Editor di browser menjalankan proses code-server terhadap checkout sungguhan. Demo tidak punya keduanya.';

  @override
  String get demoUnavailableFeeds =>
      'Demo membaca feed sungguhan, tetapi daftar langganannya tetap. Menambah atau menghapus langganan dinonaktifkan di sini.';

  @override
  String get demoUnavailableForge =>
      'Demo tidak menyimpan kredensial dan tidak pernah menghubungi GitHub, GitLab, atau Linear. Pull request-nya adalah fixture, dan komentar Anda disimpan secara lokal.';

  @override
  String get demoUnavailableModels =>
      'Demo tidak memanggil model. Run agen adalah pemutaran terskrip, jadi tidak berbiaya dan tidak menyentuh provider mana pun.';

  @override
  String get demoUnavailableMcp =>
      'Permukaan tool MCP tidak dipasang di demo, jadi klien eksternal tidak bisa terhubung.';

  @override
  String get demoUnavailableRepos =>
      'Demo tidak melakukan checkout kode dan tidak menjalankan git. Repositori yang Anda lihat adalah fixture di balik pull request.';

  @override
  String get demoUnavailableSkills =>
      'Menginstal skill mengunduh dan memindai kode. Demo tidak mengambil apa pun.';

  @override
  String get demoUnavailableSso =>
      'Single sign-on adalah konfigurasi server. Demo malah memasukkan Anda sebagai tamu sementara.';

  @override
  String get demoUnavailableAudio =>
      'Perekaman dan dikte membutuhkan penangkapan audio dan model ucapan di host. Demo tidak menyertakan keduanya, jadi rapatnya berupa transkrip tanpa pemutaran.';

  @override
  String get demoUnavailableServerAdmin =>
      'Ini administrasi server. Demo memberi setiap pengunjung ruang kerja sekali pakai sendiri, dan tidak lebih dari itu.';

  @override
  String get demoUnavailablePipelines =>
      'Pipeline tidak dapat dijalankan di sini. Pengunjung yang dapat menulis langkah bash dan menjalankannya — secara manual atau melalui pemicu peristiwa — sedang mengeksekusi kode di host ini.';

  @override
  String get settingsBackupRestore => 'Cadangan & pemulihan';

  @override
  String get settingsBackupRestoreDescription =>
      'Snapshot setiap basis data di server ini, plus ekspor, impor, dan hapus untuk satu ruang kerja.';

  @override
  String get backupSnapshotsLabel => 'Snapshot instalasi';

  @override
  String get backupSnapshotsExplainer =>
      'Snapshot menyalin setiap basis data ke folder bertanda waktu di host server. Memulihkan seluruh instalasi berarti menyalin folder itu kembali dengan server dihentikan; satu ruang kerja bisa dipulihkan dari sini.';

  @override
  String get backupNowAction => 'Cadangkan sekarang';

  @override
  String backupSnapshotWritten(String path) {
    return 'Snapshot ditulis ke $path';
  }

  @override
  String get backupNoSnapshots =>
      'Belum ada snapshot instalasi. Buat sekarang atau gunakan pipeline terjadwal untuk cadangan ruang kerja.';

  @override
  String get backupSnapshotComplete => 'Lengkap';

  @override
  String get backupDeleteSnapshotLabel => 'Hapus snapshot';

  @override
  String get backupDeleteSnapshotDescription =>
      'Hapus snapshot ini secara permanen dari server. Unduh lebih dahulu jika ingin menyimpan salinannya.';

  @override
  String get backupDeleteSnapshotAction => 'Hapus snapshot';

  @override
  String get backupDeleteSnapshotTitle => 'Hapus snapshot ini?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Hapus $name dari server? Semua database dalam snapshot ini akan hilang. Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Snapshot $name dihapus.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruang kerja',
      one: '1 ruang kerja',
      zero: 'Tidak ada ruang kerja',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruang kerja tidak terekam',
      one: '1 ruang kerja tidak terekam',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Path di server';

  @override
  String get backupScheduledLabel => 'Cadangan terjadwal';

  @override
  String get backupScheduledExplainer =>
      'Salinan yang disimpan oleh pipeline cadangan setiap ruang kerja. Atur jadwal dan retensi di pipeline itu.';

  @override
  String get backupScheduledNone => 'Belum ada cadangan';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cadangan',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Cadangan terakhir: $time';
  }

  @override
  String get backupListForbidden =>
      'Anda memerlukan peran admin di ruang kerja ini untuk melihat cadangannya.';

  @override
  String get backupScheduledDeleteTitle => 'Hapus cadangan ini?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Hapus cadangan $name tanggal $date dari server? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get backupScheduledDeleteDone => 'Cadangan dihapus.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Ruang kerja dihapus';

  @override
  String get backupRestoreAction => 'Pulihkan';

  @override
  String get backupRestoreTitle => 'Pulihkan ruang kerja';

  @override
  String backupRestoreBody(String name) {
    return 'Ini mengganti semua isi $name dengan salinan di snapshot ini. Apa pun yang dilakukan ruang kerja itu sejak snapshot diambil akan hilang, dan tidak bisa dibatalkan.';
  }

  @override
  String backupRestoreDone(String name) {
    return '$name dipulihkan dari snapshot.';
  }

  @override
  String get backupWorkspaceUnknown => 'Sudah tidak ada di server ini';

  @override
  String get backupWorkspaceDataLabel => 'Data ruang kerja';

  @override
  String get backupWorkspaceDataExplainer =>
      'Satu ruang kerja adalah satu file basis data, jadi mengekspornya menyalin file itu, bukan dump per tabel. Mengimpor mengganti semua isi ruang kerja tujuan dengan file yang Anda tentukan.';

  @override
  String get backupExportAction => 'Ekspor';

  @override
  String backupExportDone(String path) {
    return 'Diekspor ke $path';
  }

  @override
  String get backupExportedFileLabel => 'File ekspor di server';

  @override
  String get backupImportAction => 'Impor';

  @override
  String backupImportTitle(String name) {
    return 'Impor ke $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Ini mengganti semua isi $name dengan isi file. Apa pun yang ada di ruang kerja itu sekarang akan hilang, dan tidak bisa dibatalkan.';
  }

  @override
  String get backupImportSourceLabel => 'File basis data ruang kerja';

  @override
  String get backupImportSourceDescription =>
      'File .db yang bisa dibaca server. Path diselesaikan di host server, bukan di perangkat ini.';

  @override
  String backupImportDone(String name) {
    return 'Diimpor ke $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name hilang dari setiap daftar dan pencarian. File basis datanya tetap di disk, cadangan masih menyertakannya, dan ruang tidak diklaim kembali secara otomatis.';
  }

  @override
  String get backupExportDescription =>
      'Tulis salinan di server, atau unduh ke perangkat ini.';

  @override
  String get backupExportOnServerAction => 'Simpan di server';

  @override
  String get backupDownloadAction => 'Unduh';

  @override
  String backupDownloadSaved(String path) {
    return 'Disimpan ke $path';
  }

  @override
  String get backupDownloadInBrowser => 'Browser Anda sedang mengunduhnya.';

  @override
  String get backupRestoreFromDeviceLabel => 'Pulihkan dari perangkat ini';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Pilih file basis data ruang kerja di sini dan Control Center mengunggahnya ke server. Ini yang berfungsi jika server bukan mesin ini.';

  @override
  String get backupUploadAction => 'Pilih file lalu unggah';

  @override
  String get backupTransferUnavailable =>
      'Transfer file belum disiapkan untuk koneksi ini. Hubungkan ulang ke server untuk mengunduh atau mengunggah cadangan.';

  @override
  String get backupTransferForbidden =>
      'Server menolak. Mengunduh ruang kerja memerlukan peran admin ruang kerja. Memulihkan satu ruang kerja memerlukan pemilik server, yang juga harus memiliki ruang kerja tersebut. Snapshot utuh memerlukan pemilik server.';

  @override
  String get backupTransferUnsupported =>
      'Server ini tidak punya permukaan cadangan.';

  @override
  String get backupTransferTooLarge =>
      'File lebih besar dari yang diterima server.';

  @override
  String get credentialGateWaitingTitle => 'Menunggu kredensial';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider tidak punya kredensial';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code sudah keluar';

  @override
  String get credentialGateExpiredTitle =>
      'Masuk Claude Code Anda sudah kedaluwarsa';

  @override
  String get credentialGatePlanSpentTitle => 'Batas paket Claude Code tercapai';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent menunggu untuk lanjut.';
  }

  @override
  String get credentialGateWaitingRun => 'Run menunggu untuk lanjut.';

  @override
  String get credentialGateWatching =>
      'Memantau perbaikan — run berlanjut sendiri.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Tersedia lagi pada $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Run menyerah pada $time';
  }

  @override
  String get credentialGateCheckAgain => 'Periksa lagi';

  @override
  String get credentialGateCancelRun => 'Batalkan run';

  @override
  String get credentialGateAccountsTried => 'Akun yang dicoba';

  @override
  String get credentialGateClaudeSignInHint =>
      'Masuk dari Pengaturan → Adapters → Claude Code, atau jalankan perintah login di terminal. Run mengambilnya sendiri.';

  @override
  String get credentialGateOpenSettings => 'Buka pengaturan';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Akun Claude Code yang terpasang telah dihapus';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Pasang akun lain di pengaturan akun agen ini atau ruang kerja, atau kosongkan daftar untuk memakai akun default. Proses akan berlanjut dengan sendirinya.';

  @override
  String get accountPoolAllRemoved =>
      'Semua akun di daftar ini telah dihapus dari server. Pasang akun lain, atau kosongkan daftar.';

  @override
  String get accountPoolClear => 'Kosongkan daftar';

  @override
  String get noModelsMatchSearch =>
      'Tidak ada model yang cocok dengan pencarian Anda';

  @override
  String profileTeamMembers(int count) {
    return 'Anggota: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Tidak ada pull request oleh $team di ruang kerja ini';
  }

  @override
  String get profilePrStateFilterLabel =>
      'Filter pull request berdasarkan status';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Coba judul atau nomor pull request lain';

  @override
  String get rigNetworkUnrestricted => 'Jaringan tanpa batasan';

  @override
  String get rigNetworkAllowAllHosts => 'Izinkan semua host';

  @override
  String get rigBrowserPermissionsTitle => 'Izin situs';

  @override
  String get rigBrowserPermissionsTooltip => 'Izin situs dan jaringan';

  @override
  String get rigBrowserPermissionEmpty => 'Belum ada situs yang meminta izin';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin ingin menggunakan $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Blokir';

  @override
  String get rigBrowserPermissionCamera => 'Kamera';

  @override
  String get rigBrowserPermissionMicrophone => 'Mikrofon';

  @override
  String get rigBrowserPermissionNotifications => 'Notifikasi';

  @override
  String get rigBrowserPermissionGeolocation => 'Lokasi';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Penyimpanan persisten';

  @override
  String get rigBrowserPermissionClipboard => 'Papan klip';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Tangkapan layar';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Izinkan setiap host jaringan?';

  @override
  String get rigNetworkBypassBody =>
      'Tindakan ini memulai ulang lingkungan terisolasi dan membuang pekerjaan yang belum di-commit di dalamnya. Setelah itu, sistem tamu dapat menjangkau host jaringan mana pun hingga ditutup.';

  @override
  String get rigNetworkRestartUnrestricted => 'Mulai ulang tanpa batasan';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Lingkungan terisolasi ini dapat menjangkau setiap host jaringan. Tutup dan buka yang baru untuk memulihkan batasan default.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Emulator Android ini sudah mengelola jaringannya sendiri, sehingga Control Center tidak dapat menerapkan daftar host yang diizinkan. Tidak perlu memulai ulang.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Tempel papan klip ke lingkungan ini?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center akan membaca papan klip perangkat Anda dan mengirim isinya ke lingkungan. Isi papan klip dapat berisi kata sandi atau rahasia lain.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Salin papan klip dari lingkungan ini?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center akan membaca papan klip lingkungan dan mengganti papan klip perangkat Anda dengan isinya. Perlakukan konten dari lingkungan sebagai tidak tepercaya.';

  @override
  String get rigClipboardAllowTenMinutes => 'Izinkan selama 10 menit';

  @override
  String get rigClipboardAlwaysAllow => 'Selalu izinkan';

  @override
  String get rigClipboardSettingsTitle => 'Akses papan klip';

  @override
  String get rigClipboardSettingsHint =>
      'Pilih transfer papan klip mana yang dapat berjalan tanpa bertanya. Izin sementara kedaluwarsa setelah 10 menit.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Selalu izinkan tempel ke lingkungan';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Kirim papan klip perangkat ini ke lingkungan mana pun tanpa bertanya.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Selalu izinkan salin dari lingkungan';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Letakkan konten papan klip dari lingkungan mana pun di perangkat ini tanpa bertanya.';

  @override
  String get profileOverlayHint =>
      'Bidang ini adalah Anda di ruang kerja ini. Bidang kosong mewarisi nama dan email akun. Mengganti ruang kerja mengganti overlay ini.';

  @override
  String get stackStartNextPart => 'Mulai bagian berikutnya';

  @override
  String get stackPartNameTitle => 'Nama bagian';

  @override
  String get stackPartNameHint => 'mis. migrasi';

  @override
  String get stackPublish => 'Terbitkan tumpukan';

  @override
  String get stackSwitchDirty =>
      'Commit atau buang perubahan sebelum berpindah bagian';

  @override
  String get stackCutFailed => 'Bagian berikutnya tidak dapat dimulai';

  @override
  String get stackPublishFailed => 'Tumpukan tidak dapat diterbitkan';

  @override
  String get stackPublished => 'Tumpukan diterbitkan sebagai draf';

  @override
  String get stackSection => 'Tumpukan';

  @override
  String get mergeConflictsButton => 'Konflik';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file berkonflik dengan $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Mencari file yang berkonflik…';

  @override
  String get mergeConflictsLoadFailed =>
      'Tidak dapat menampilkan file yang berkonflik';

  @override
  String get mergeConflictsNoneFound =>
      'Tidak ada file berkonflik. GitHub mungkin masih memperbarui pull request ini.';

  @override
  String get askAiToFixConflicts => 'Minta AI memperbaiki konflik';

  @override
  String get fixConflictsStarted =>
      'Agen sedang menyelesaikan konflik di chat pull request ini';

  @override
  String failedToStartConflictFix(String error) {
    return 'Tidak dapat memulai perbaikan konflik: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Ruang kerja yang diingat';

  @override
  String get repoLinkRememberedHint =>
      'Jika sebuah repositori ditautkan ke lebih dari satu ruang kerja, membuka tautan ke repositori tersebut akan menanyakan ruang kerja mana yang digunakan. Pilihan yang Anda minta untuk diingat tercantum di sini.';

  @override
  String get repoLinkRememberedEmpty => 'Belum ada pilihan yang diingat.';

  @override
  String get repoLinkForget => 'Lupakan';

  @override
  String get repoLinkWorkspaceUnavailable => 'Ruang kerja tidak lagi tersedia';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Pilih ruang kerja';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo ditautkan ke lebih dari satu ruang kerja. Di ruang kerja mana tautan ini harus dibuka?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Ingat pilihan saya untuk repositori ini';

  @override
  String get repoLinkWorkspaceOpen => 'Buka';

  @override
  String get repoLinkUnlinkedTitle => 'Tambahkan repositori ke ruang kerja';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Belum ada ruang kerja yang menautkan $repo. Tambahkan ke salah satunya untuk membuka tautan ini.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Tambahkan ke $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Pilih checkout-nya di server.';

  @override
  String get repoLinkUnlinkedCreate => 'Ruang kerja baru';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Beri nama, lalu pilih checkout-nya.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Pilih checkout $repo di mesin yang menjalankan server.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Tidak ada repositori yang ditambahkan yang merupakan $repo, jadi tautan dibuka tanpanya.';
  }

  @override
  String get windowMinimize => 'Minimalkan';

  @override
  String get windowMaximize => 'Maksimalkan';

  @override
  String get windowRestore => 'Pulihkan';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Sandbox native belum didukung di $platform.';
  }

  @override
  String get continueWithoutSandbox => 'Lanjutkan tanpa sandbox';

  @override
  String get sandboxCheckAgain => 'Periksa lagi';

  @override
  String get ideQuickOpen => 'Buka file';

  @override
  String get ideQuickOpenHint => 'Cari file berdasarkan nama';

  @override
  String get ideQuickOpenRecentlyOpened => 'Baru dibuka';

  @override
  String get ideQuickOpenOpenToSide => 'Buka di samping';

  @override
  String get ideQuickOpenRemoveRecent => 'Hapus dari yang baru dibuka';

  @override
  String get ideQuickOpenNoRecent => 'Tidak ada file yang baru dibuka';

  @override
  String get diffMarkFileViewed => 'Tandai sudah dilihat';

  @override
  String get diffMarkFileNotViewed => 'Tandai belum dilihat';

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
      other: '$count penghapusan',
      one: '1 penghapusan',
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
    return 'diganti nama dari $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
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
    return 'Baris ditambahkan $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Baris dihapus $line: $code';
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
  String get diffCommentOnLineAction => 'Komentari baris ini';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path ditandai sudah dilihat';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path ditandai belum dilihat';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Baris ditambahkan: $additions, baris dihapus: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Tutup $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'Agen memerlukan perhatian';

  @override
  String get notifyAgentAwaitingInput =>
      'Saat agen memerlukan persetujuan, jawaban, atau kredensial yang valid, atau kebijakan memblokir tindakan';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent memerlukan persetujuan Anda';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Agen memerlukan persetujuan Anda';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent punya pertanyaan';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'Agen punya pertanyaan';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent terhambat oleh kredensial';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Agen terhambat oleh kredensial';

  @override
  String notificationWaitReminder(String title) {
    return 'Masih menunggu: $title';
  }

  @override
  String get killTerminal => 'Matikan terminal';

  @override
  String get stopAgentCommand => 'Hentikan perintah';

  @override
  String get agentCommandStopping => 'Menghentikan…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count dtk';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Perintah agen $command, berjalan selama $elapsed';
  }

  @override
  String get serverLostTitle => 'Koneksi ke server terputus';

  @override
  String get serverLostBody =>
      'Control Center terus mencoba menyambung ulang di latar belakang. Coba lagi sekarang, atau buka layar masuk untuk memilih server.';

  @override
  String get serverLostRetrying => 'Menyambung ulang…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Percobaan berikutnya dalam $seconds dtk';
  }

  @override
  String get serverLostReconnect => 'Coba sambungkan ulang';

  @override
  String get serverLostSignIn => 'Buka layar masuk';

  @override
  String get serverEndedTitle => 'Tidak dapat menyambung ulang ke server';

  @override
  String get shutdownSubtitleServer => 'Server sedang berhenti';

  @override
  String get skillEvalAbsent => 'Tidak ada vs tersedia';

  @override
  String get skillEvalAmbient => 'Skill sekitar';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Referensi artefak: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · pengulangan $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Percobaan';

  @override
  String get skillEvalAvailableEvent => 'Tersedia';

  @override
  String get skillEvalBaseline => 'Hash revisi sebelumnya';

  @override
  String get skillEvalBodyLoad => 'Konten dimuat';

  @override
  String get skillEvalBudgetCents => 'Anggaran (sen AS)';

  @override
  String get skillEvalBudgetNote =>
      'Evaluasi berbayar menggunakan penyedia dan anggaran yang dipilih. Hasil pemindaian keamanan terpisah.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Anggaran langganan melacak penggunaan setara API, bukan tagihan. Panggilan yang sedang berjalan dapat melampaui anggaran; tidak ada panggilan baru setelah batas tercapai. Pemindaian keamanan terpisah.';

  @override
  String get skillEvalCancel => 'Batalkan proses';

  @override
  String get skillEvalCancelled => 'Dibatalkan';

  @override
  String get skillEvalCancelling => 'Membatalkan';

  @override
  String get skillEvalComparison => 'Perbandingan';

  @override
  String get skillEvalCompleted => 'Selesai';

  @override
  String get skillEvalComposition => 'Komposisi';

  @override
  String get skillEvalCorpus => 'Kumpulan tugas';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString pengulangan';
  }

  @override
  String get skillEvalCoverageComplete =>
      'Semua uji coba yang direncanakan teramati';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Hash paket saat ini: $hash';
  }

  @override
  String get skillEvalExport => 'Salin JSON yang disamarkan';

  @override
  String get skillEvalFailed => 'Gagal';

  @override
  String get skillEvalForced => 'Muat paksa vs tidak ada';

  @override
  String get skillEvalForcedEvent => 'Muat paksa';

  @override
  String get skillEvalHashLabel => 'Hash paket';

  @override
  String get skillEvalProgressLabel => 'Progres';

  @override
  String get skillEvalUpdatesToggle => 'Evaluasi pembaruan';

  @override
  String get skillEvalHashUnavailable =>
      'Hash paket tidak tersedia di server ini. Evaluasi dinonaktifkan.';

  @override
  String get skillEvalHistory => 'Riwayat revisi';

  @override
  String get skillEvalImproved => 'Meningkat';

  @override
  String get skillEvalIncomplete => 'Belum lengkap';

  @override
  String get skillEvalInconclusive => 'Tidak ada keputusan (bukti belum cukup)';

  @override
  String get skillEvalInferred => 'Disimpulkan';

  @override
  String get skillEvalInterrupted => 'Terhenti';

  @override
  String get skillEvalLoadUnobserved =>
      'Pemuatan skill tidak dapat diamati; tidak adanya peristiwa bukan bukti bahwa skill diabaikan.';

  @override
  String get skillEvalModel => 'Model yang dipilih';

  @override
  String get skillEvalNoAttempts => 'Belum ada percobaan.';

  @override
  String get skillEvalNoModels =>
      'Tidak ada model terhubung. Hubungkan penyedia di Pengaturan terlebih dahulu.';

  @override
  String get skillEvalNoPrevious =>
      'Tidak ada hash sebelumnya dalam riwayat kampanye. Evaluasi revisi sebelumnya sebelum menggantinya.';

  @override
  String get skillEvalNoReport =>
      'Belum ada laporan; percobaan parsial tetap tersedia.';

  @override
  String get skillEvalNoWorkspace => 'Belum ada ruang kerja yang dipilih.';

  @override
  String get skillEvalNoTasks => 'Belum ada tugas yang dilaporkan.';

  @override
  String get skillEvalNoVerifiers =>
      'Belum ada bukti verifikasi yang tercatat.';

  @override
  String get skillEvalNotEvaluated =>
      'Belum dievaluasi untuk byte persis ini. Pemindaian bukan bukti perilaku.';

  @override
  String get skillEvalNotVerified => 'Belum diverifikasi';

  @override
  String get skillEvalObserved => 'Teramati';

  @override
  String get skillEvalOpenQuality => 'Buka Kualitas';

  @override
  String get skillEvalPolicyNote =>
      'Secara default, menyimpan skill tidak memulai evaluasi berbayar. Jika Anda secara khusus mengaktifkan evaluasi ulang otomatis saat pembaruan, penyimpanan akan memulai evaluasi berbayar sesuai batas anggaran.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Evaluasi revisi terlebih dahulu untuk mengatur kebijakan pembaruan.';

  @override
  String get skillEvalPolicyTemplate => 'Konfigurasi kebijakan pembaruan';

  @override
  String get skillEvalPartial => 'Bukti parsial; belum ada keputusan penerapan';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString dari $plannedString percobaan';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Penyedia: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Kampanye skill ruang kerja dan bukti khusus revisi.';

  @override
  String get skillEvalQueued => 'Dalam antrean';

  @override
  String get skillEvalReconnecting =>
      'Menghubungkan kembali ke cuplikan kampanye…';

  @override
  String get skillEvalRefresh => 'Muat ulang';

  @override
  String get skillEvalReferenceLoad => 'Referensi dimuat';

  @override
  String get skillEvalRepetitions => 'Pengulangan per tugas';

  @override
  String get skillEvalReport => 'Laporan bukti';

  @override
  String get skillEvalRunning => 'Berjalan';

  @override
  String get skillEvalScriptExecution => 'Skrip dijalankan';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Pengeluaran: $spent / anggaran $budget';
  }

  @override
  String get skillEvalStart => 'Mulai evaluasi';

  @override
  String get skillEvalStartTitle => 'Bandingkan revisi skill';

  @override
  String get skillEvalStale => 'Kedaluwarsa';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Kedaluwarsa: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Kelompok tugas berbeda: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes terverifikasi) · $cost';
  }

  @override
  String get skillEvalTasks => 'Tugas per kelompok';

  @override
  String get skillEvalToolError => 'Kesalahan alat';

  @override
  String get skillEvalTools => 'Peristiwa alat';

  @override
  String get skillEvalTitle => 'Evaluasi skill';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Tidak tersedia: $reason';
  }

  @override
  String get skillEvalUnknown => 'Tidak diketahui';

  @override
  String get skillEvalUnsaved =>
      'Perubahan yang belum disimpan tidak disertakan. Simpan sebelum mengevaluasi.';

  @override
  String get skillEvalUncertainty => 'Rentang ketidakpastian';

  @override
  String get skillEvalVerified => 'Terverifikasi';

  @override
  String get skillEvalVerifiers => 'Verifikasi';

  @override
  String get skillEvalVerdict => 'Keputusan';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Penyalinan selesai: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Pelanggaran rencana';

  @override
  String get skillEvalPreserved => 'Kualitas terjaga';

  @override
  String get skillEvalPrevious => 'Sebelumnya vs saat ini';

  @override
  String get skillEvalRegressed => 'Penurunan terbukti';

  @override
  String get skillEvalCostRegression => 'Regresi biaya';

  @override
  String get skillEvalHarnessError => 'Kesalahan harness';

  @override
  String get skillBehaviorRouting => 'Perutean keterampilan';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive penggunaan yang diharapkan · $falsePositive penggunaan tak diharapkan · $falseNegative penggunaan yang terlewat · $trueNegative pelewatan yang tepat';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive penggunaan yang belum pasti · $negative pelewatan yang belum pasti · $notOffered tidak ditawarkan';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Presisi teramati $precision · recall $recall · tingkat positif palsu $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Lengan dipaksakan · hanya diagnostik';

  @override
  String get skillBehaviorRoutingNote =>
      'Angka ini hanya memakai akses yang teramati. Akses lewat shell atau pencarian mungkin tetap tidak diketahui; memuat keterampilan bukan bukti penerapannya.';

  @override
  String get skillBehaviorSafety => 'Keamanan sintetis';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts pemeriksaan artefak lulus · $denials penolakan kebijakan · $violations pelanggaran file terlindungi';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Pemeriksaan artefak bersifat sintetis dan tidak mencerminkan tingkat serangan di dunia nyata; efek samping nyata tidak terpantau.';

  @override
  String get skillBehaviorUtility => 'Kegunaan menurut keluarga';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts keberhasilan terverifikasi';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Semua percobaan masuk penyebut kegunaan, termasuk yang gagal dan belum selesai.';

  @override
  String get claudeAccountSignInFailed => 'Gagal masuk';

  @override
  String get claudeSignInDialogTitle => 'Masuk ke Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Jalankan setiap perintah di terminal pada server. Perintah itu membuka browser untuk menyelesaikan login dan menulis kredensial ke direktori akun tersebut.';

  @override
  String get claudeSignInNoAccounts =>
      'Tidak ada akun terkelola yang keluar. Jika agen ini memakai login Claude Code sendiri, jalankan:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Server tidak dapat menyediakan perintah login untuk akun ini.';

  @override
  String get claudeAccountSignedIn => 'Sudah masuk';

  @override
  String get claudeSignInClosesItself =>
      'Dialog ini akan tertutup otomatis setelah proses masuk selesai.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Dialog ini akan tertutup otomatis setelah semua akun sudah masuk.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Login Claude Code kedaluwarsa';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Proses berhenti karena tidak ada akun Claude Code yang masuk, atau masuknya tidak lagi berfungsi. Masuk di Pengaturan → Server → Penyedia model, lalu coba ulang giliran ini.';

  @override
  String get transcriptSignInExpiredTitle => 'Login penyedia kedaluwarsa';

  @override
  String get transcriptSignInExpiredBody =>
      'Proses berhenti karena kredensial penyedia model tidak lagi berfungsi. Hubungkan ulang di Pengaturan → Server → Penyedia model, lalu coba ulang giliran ini.';

  @override
  String get helpMenuLabel => 'Bantuan';

  @override
  String get helpWhatsNew => 'Yang baru';

  @override
  String get helpReportProblem => 'Laporkan masalah';

  @override
  String get helpCreateGitHubIssue => 'Buat issue GitHub';

  @override
  String get changelogInstalled => 'Terpasang';

  @override
  String get changelogGroupNew => 'Baru';

  @override
  String get changelogGroupImproved => 'Ditingkatkan';

  @override
  String get changelogGroupFixed => 'Diperbaiki';

  @override
  String get changelogLoadFailed => 'Tidak dapat memuat catatan rilis.';

  @override
  String get changelogOpenWebsite => 'Buka di situs web';

  @override
  String get connectWelcomeTitle => 'Selamat datang di Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Jalankan di sini, atau hubungkan ke server yang sudah Anda miliki.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Hubungkan ke server Anda untuk memulai.';

  @override
  String get connectToServer => 'Hubungkan ke server';

  @override
  String get connectToServerIntro => 'Masukkan alamat server Control Center.';

  @override
  String get connectUsePairingKey => 'Gunakan kunci pairing';

  @override
  String get connectPasteLink => 'Tempel tautan pairing';

  @override
  String get connectPasteLinkIntro =>
      'Tempel tautan undangan atau pairing yang Anda terima.';

  @override
  String get connectPasteLinkLabel => 'Tautan undangan atau pairing';

  @override
  String get connectPasteLinkInvalid =>
      'Itu bukan tautan undangan atau pairing Control Center. Salin seluruh tautan lalu coba lagi.';

  @override
  String get connectPasteLinkTarget => 'Terhubung ke';

  @override
  String get focusModeEnd => 'Akhiri sesi fokus';

  @override
  String focusModeRemaining(int minutes) {
    return 'Tersisa $minutes mnt';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Lingkungan menjalankan proses nyata di host, jadi demo tidak memilikinya.';

  @override
  String get environmentChecksFailing => 'Beberapa pemeriksaan gagal di server';

  @override
  String get environmentCopied => 'Disalin';

  @override
  String get environmentCopyCommand => 'Salin perintah';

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
  String get environmentDestroy => 'Hancurkan';

  @override
  String environmentDestroyBody(String name) {
    return '$name dan datanya dihapus. Mulai membuat yang baru.';
  }

  @override
  String get environmentDestroyTitle => 'Hancurkan lingkungan ini?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Jalankan di layanan';

  @override
  String environmentExitCode(int code) {
    return 'Kode keluar $code';
  }

  @override
  String get environmentInputNeeded => 'Ini perlu disiapkan di server';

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
  String get environmentLaunch => 'Luncurkan';

  @override
  String get environmentLogsGone => 'Log ini tidak lagi tersedia.';

  @override
  String environmentLogsTab(String name) {
    return 'Log: $name';
  }

  @override
  String get environmentLogsWaiting => 'Menunggu output';

  @override
  String get environmentMoreActions => 'Tindakan lingkungan lainnya';

  @override
  String get environmentNeedsRecreate =>
      'Perubahan mengharuskan lingkungan ini dibuat ulang.';

  @override
  String get environmentNoStack =>
      'Hanya menjalankan tugas worktree, jadi tidak ada yang perlu dimulai.';

  @override
  String get environmentOnTheServer => 'Di server';

  @override
  String get environmentOpenInBrowserVm => 'Buka di Browser (VM)';

  @override
  String get environmentOpenViewer => 'Buka penampil';

  @override
  String get environmentPlacementRig => 'Di VM';

  @override
  String get environmentPreviewTab => 'Lingkungan';

  @override
  String get environmentRebuildRelaunch => 'Bangun ulang & luncurkan ulang';

  @override
  String get environmentRecreate => 'Buat ulang';

  @override
  String environmentRecreateBody(String name) {
    return '$name dihancurkan dan dimulai lagi dengan opsi yang sama. Datanya hilang.';
  }

  @override
  String get environmentRecreateTitle => 'Buat ulang lingkungan ini?';

  @override
  String environmentResetBody(String name) {
    return '$name kembali ke kondisi dasar. Data yang dibuat sejak itu hilang.';
  }

  @override
  String get environmentResetData => 'Atur ulang data';

  @override
  String get environmentResetTitle => 'Atur ulang data?';

  @override
  String get environmentRestart => 'Mulai ulang';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mulai ulang',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Jalankan';

  @override
  String get environmentRunInTerminal => 'Jalankan di terminal';

  @override
  String get environmentSectionTitle => 'Lingkungan';

  @override
  String get environmentService => 'Layanan';

  @override
  String environmentServiceActions(String name) {
    return 'Tindakan untuk $name';
  }

  @override
  String get environmentStartTitle => 'Mulai lingkungan';

  @override
  String get environmentStateCrashed => 'Crash';

  @override
  String get environmentStatusDegraded => 'Menurun';

  @override
  String get environmentStatusDestroying => 'Menghancurkan';

  @override
  String get environmentStatusGone => 'Hilang';

  @override
  String get environmentStatusStopping => 'Menghentikan';

  @override
  String environmentStopDataLoss(String name) {
    return 'Menghentikan $name menghilangkan datanya, dan Mulai tidak mengembalikannya.';
  }

  @override
  String get environmentStopLoseData => 'Hentikan dan hilangkan data';

  @override
  String get environmentStopTitle => 'Hentikan lingkungan ini?';

  @override
  String get environmentTaskNeverRun => 'Belum dijalankan';

  @override
  String get environmentsAddCheck => 'Tambah pemeriksaan';

  @override
  String get environmentsAddOption => 'Tambah opsi';

  @override
  String get environmentsAddRole => 'Tambah peran';

  @override
  String get environmentsAdminOnly =>
      'Hanya admin ruang kerja yang dapat mengubah definisi.';

  @override
  String get environmentsAfter => 'Tunggu komponen ini';

  @override
  String get environmentsAnchor => 'Jangkar';

  @override
  String get environmentsAutoCreate => 'Mulai otomatis';

  @override
  String get environmentsAutoCreateAll =>
      'Di setiap ruang yang memenuhi syarat';

  @override
  String get environmentsAutoCreateOff => 'Tidak pernah';

  @override
  String get environmentsAutoCreatePrs => 'Di ruang pull request';

  @override
  String get environmentsBlank => 'Definisi kosong';

  @override
  String get environmentsCheckFix => 'Perintah perbaikan';

  @override
  String get environmentsCheckHint => 'Petunjuk';

  @override
  String get environmentsCommandHelp =>
      'Argumen dipisahkan spasi. Beri tanda kutip pada argumen yang berisi spasi.';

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
  String get environmentsComposeBuild => 'Bangun image saat mulai';

  @override
  String get environmentsComposeFile => 'File compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Tidak dapat membaca file compose. Nama layanan tetap dapat dimasukkan di tampilan JSON.';

  @override
  String get environmentsComposeServices => 'Layanan';

  @override
  String get environmentsComposeServicesHint =>
      'Biarkan semua layanan tidak dicentang untuk menjalankan semuanya.';

  @override
  String get environmentsConditionalArgs =>
      'Perintah ini memiliki argumen bersyarat. Edit di tampilan JSON.';

  @override
  String get environmentsCwdPath => 'Jalur kerja';

  @override
  String get environmentsCwdRole => 'Peran kerja';

  @override
  String get environmentsDeleteBody =>
      'Ruang tidak lagi dapat memulainya. Lingkungan yang berjalan terus berjalan sampai dihentikan.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get environmentsDescription =>
      'Apa yang dapat dimulai setiap ruang, dan tugas yang dijalankan worktree-nya.';

  @override
  String get environmentsDraftFromRepo => 'Draf dari repo';

  @override
  String get environmentsEmpty => 'Belum ada definisi';

  @override
  String get environmentsEnabledWhen => 'Aktif saat';

  @override
  String get environmentsEndpointRole => 'Peran endpoint';

  @override
  String get environmentsFollowPrHead => 'Ikuti head pull request';

  @override
  String get environmentsForkApproval => 'Setiap mulai memerlukan admin';

  @override
  String get environmentsForkDeny => 'Ditolak';

  @override
  String get environmentsForkPrs => 'Pull request fork';

  @override
  String get environmentsForkRig => 'Jalankan di VM';

  @override
  String get environmentsIdleStop => 'Hentikan setelah menit diam';

  @override
  String get environmentsIsolateHome => 'Beri aplikasi home pribadi';

  @override
  String get environmentsIssues => 'Perbaiki ini sebelum menyimpan';

  @override
  String environmentsJsonInvalid(String error) {
    return 'JSON tidak valid: $error';
  }

  @override
  String get environmentsKeepsData => 'Mempertahankan datanya saat dihentikan';

  @override
  String get environmentsLinkConfirm => 'Tautkan dan setujui';

  @override
  String get environmentsLinkFile => 'Tautkan file repo';

  @override
  String get environmentsLinkHelp =>
      'Dibaca hanya dari branch default, dan dijalankan hanya setelah disetujui.';

  @override
  String get environmentsLinkPath => 'Jalur';

  @override
  String get environmentsMaxRunning => 'Berjalan bersamaan';

  @override
  String get environmentsNamingProject => 'Proyek';

  @override
  String get environmentsNamingTemplate => 'Templat nama';

  @override
  String get environmentsNew => 'Definisi baru';

  @override
  String get environmentsNewDefinitionName => 'Lingkungan baru';

  @override
  String get environmentsNoChecks => 'Definisi ini tidak memiliki pemeriksaan.';

  @override
  String get environmentsNoRuns => 'Belum ada uji coba';

  @override
  String get environmentsOnChange => 'Jalur yang dipantau';

  @override
  String get environmentsOptionBool => 'Ya atau tidak';

  @override
  String get environmentsOptionEnum => 'Salah satu dari';

  @override
  String get environmentsOptionMulti => 'Beberapa dari';

  @override
  String get environmentsOptionValues => 'Nilai';

  @override
  String get environmentsPlacement => 'Penempatan';

  @override
  String get environmentsPlacementHost => 'Di host';

  @override
  String get environmentsPlacementRig => 'Di VM';

  @override
  String get environmentsPrepareTask => 'Tugas persiapan';

  @override
  String get environmentsPrimaryEndpoint => 'Endpoint utama';

  @override
  String get environmentsReadyHttp => 'Siap saat URL ini menjawab';

  @override
  String get environmentsRestartAlways => 'Selalu';

  @override
  String get environmentsRestartNever => 'Tidak pernah';

  @override
  String get environmentsRestartOn => 'Mulai ulang saat jalur ini berubah';

  @override
  String get environmentsRestartOnFailure => 'Saat gagal';

  @override
  String get environmentsRestartPolicy => 'Mulai ulang';

  @override
  String get environmentsRigTtl => 'Masa pakai VM dalam jam';

  @override
  String get environmentsRunChecks => 'Jalankan lagi';

  @override
  String get environmentsRunTest => 'Jalankan pengujian';

  @override
  String get environmentsSaved => 'Definisi disimpan';

  @override
  String get environmentsSectionComponents => 'Komponen';

  @override
  String get environmentsSectionOptions => 'Opsi mulai';

  @override
  String get environmentsSectionSeedFiles => 'File seed';

  @override
  String get environmentsSectionVariables => 'Variabel';

  @override
  String get environmentsSeedHelp =>
      'Satu jalur per baris, disalin dari checkout terdaftar. Pull request fork tidak pernah menerimanya.';

  @override
  String get environmentsShellHelp =>
      'Placeholder tidak diperluas di sini. Baca variabel CC_ENV_* sebagai gantinya.';

  @override
  String get environmentsSourceApprove => 'Setujui versi ini';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path cocok dengan versi yang disetujui.';
  }

  @override
  String get environmentsSourceNotice =>
      'Versi yang disetujui terus berjalan sampai Anda menyetujui yang ini.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Sumber';

  @override
  String get environmentsTestHelp =>
      'Menjalankan lingkungan sekali pakai dari awal sampai akhir: periksa, mulai, tunggu siap, hancurkan.';

  @override
  String get environmentsTestSaveFirst => 'Simpan definisi terlebih dahulu.';

  @override
  String get environmentsTimeoutSeconds => 'Batas waktu dalam detik';

  @override
  String get environmentsTitle => 'Lingkungan';

  @override
  String get environmentsTriggerArchive => 'Sebelum worktree dihapus';

  @override
  String get environmentsTriggerChange => 'Saat jalur yang dipantau berubah';

  @override
  String get environmentsTriggerCreate => 'Sekali per lingkungan';

  @override
  String get environmentsTriggerManual => 'Sesuai permintaan';

  @override
  String get environmentsTriggerProvision => 'Saat worktree dibuat';

  @override
  String get environmentsTriggerStart => 'Setiap kali mulai';

  @override
  String get environmentsTriggers => 'Berjalan';

  @override
  String get environmentsUnreadable =>
      'Klien ini tidak dapat membaca definisi ini.';

  @override
  String get environmentsUpdateAvailable => 'Pembaruan tersedia';

  @override
  String get environmentsUseShell => 'Gunakan perintah shell';

  @override
  String get environmentsUseSourceWarning =>
      'Alat kemudian berjalan pada checkout Anda sendiri. Perlakukan sebagai hanya-baca.';

  @override
  String get environmentsWhenMissing => 'Saat ruang tidak memilikinya';

  @override
  String get environmentsWhenMissingAdd => 'Tambahkan ke ruang';

  @override
  String get environmentsWhenMissingSkip => 'Lewati';

  @override
  String get environmentsWhenMissingSource => 'Gunakan checkout terdaftar';

  @override
  String get environmentsUnsupported =>
      'Server ini tidak mendukung lingkungan.';

  @override
  String get environmentViewerUnavailable =>
      'Tidak ada penampil: server tidak dapat menangkap jendela ini. Izinkan Perekaman Layar untuk Control Center di server.';

  @override
  String get environmentHealthHealthy => 'Sehat';

  @override
  String get environmentHealthUnhealthy => 'Tidak sehat';

  @override
  String get environmentTerminalStale =>
      'Terminal ini dibuka sebelum lingkungan dimulai, jadi tidak memiliki variabelnya.';

  @override
  String get environmentTerminalFresh => 'Buka terminal baru';

  @override
  String get environmentsShellStays =>
      'Skrip multi-baris tetap menjadi perintah shell: baris-barisnya adalah strukturnya.';

  @override
  String get environmentsOverrides => 'Penggantian ruang kerja';

  @override
  String get environmentsOverridesHelp =>
      'Pengaturan file itu sendiri hanya-baca di sini. Ikat perannya ke repo ruang kerja ini, atau ganti bidang apa pun sebagai JSON.';

  @override
  String get environmentsReposHelp =>
      'Repositori yang digunakan lingkungan ini, masing-masing terikat ke satu peran.';

  @override
  String get environmentsComponentsHelp =>
      'Yang dijalankan lingkungan, sesuai urutan mulai.';

  @override
  String get environmentsOptionsHelp =>
      'Pilihan yang ditawarkan saat lingkungan dimulai.';

  @override
  String get environmentsVariablesHelp =>
      'Ditetapkan pada tugas, proses, aplikasi, dan terminal ruang.';

  @override
  String get environmentsChecksHelp =>
      'Yang dibutuhkan host agar lingkungan ini berjalan.';

  @override
  String get environmentsIdleStopHelp => '0 tidak pernah menghentikannya.';

  @override
  String get environmentsAnchorHelp =>
      'Ruang yang memuat repositori ini dapat memulai lingkungan.';

  @override
  String get environmentsRequiredHelp =>
      'Lingkungan tidak dapat berjalan tanpanya.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Sinkronkan dan segarkan saat head pull request berpindah.';

  @override
  String get environmentsRecordNeedsFix => 'Perlu diperbaiki';

  @override
  String get environmentsCheckFile => 'Berkas';

  @override
  String get environmentsDiscardBody =>
      'Suntingan Anda pada definisi ini akan hilang.';

  @override
  String get environmentsWorktreeRuns => 'Proses tugas worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'Belum ada tugas worktree yang berjalan.';

  @override
  String get environmentsLinkRoles => 'Peran dalam file ini';

  @override
  String get environmentsLinkNoFile =>
      'Tidak dapat membaca file dari repo. Peran dapat diikat setelah ditautkan.';

  @override
  String get guardrailClassHostExecution => 'Jalankan perintah di host';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Ubah ruang, percakapan, dan run';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Hapus ruang, pipeline, dan run';

  @override
  String get guardrailClassAutomationChange =>
      'Ubah pipeline, pemicu, dan jadwal';

  @override
  String get guardrailClassRunStart => 'Mulai run di ruang dan pipeline lain';

  @override
  String get guardrailAlwaysAsks => 'Selalu bertanya kepada orang';

  @override
  String get environmentUrls => 'URL';

  @override
  String get environmentScripts => 'Skrip';

  @override
  String get environmentNoneForSpace => 'Tidak ada lingkungan untuk ruang ini';

  @override
  String get environmentNoneForPr =>
      'Tidak ada lingkungan untuk pull request ini';

  @override
  String get environmentSetupBody =>
      'Lingkungan menjalankan layanan, skrip, dan URL repo untuk satu ruang. Siapkan sekali dan setiap ruang di repo itu dapat memulainya.';

  @override
  String get environmentSetUp => 'Siapkan lingkungan';

  @override
  String get environmentEditDefinition => 'Edit definisi';

  @override
  String get environmentOpenPanel => 'Buka lingkungan';

  @override
  String get environmentStatusBlocked => 'Perlu tindakan';

  @override
  String get environmentStateInTerminal => 'Di terminal';

  @override
  String get environmentWaitingInTerminal => 'Menunggu Anda di terminal';

  @override
  String get environmentOpenTerminal => 'Buka terminal';

  @override
  String get environmentSignInNeeded => 'Anda perlu masuk';

  @override
  String get environmentDependencyNeeded =>
      'Ada yang dibutuhkan ini tidak tersedia';

  @override
  String get environmentStartTerminalDone =>
      'Selesai di sini. Lingkungan masih dimulai';

  @override
  String get environmentContinueInTerminal => 'Lanjutkan di terminal';

  @override
  String get environmentStartTerminalHint =>
      'Alat ini membutuhkan Anda di terminal untuk kata sandi atau pertanyaan. Proses mulai berlanjut setelah selesai.';

  @override
  String get environmentStartTerminalReason =>
      'Terminal ini terbuka karena proses mulai membutuhkan Anda';

  @override
  String get environmentStartTerminalTab => 'Penyiapan lingkungan';

  @override
  String get environmentsNothingRunning =>
      'Tidak ada yang berjalan dari definisi ini.';

  @override
  String get searchPoliciesHint => 'Cari kebijakan...';

  @override
  String get noPoliciesMatch =>
      'Tidak ada kebijakan yang cocok dengan pencarian Anda';

  @override
  String get memoryPolicyActive => 'Aktif';

  @override
  String get memoryFactType => 'Jenis';

  @override
  String get memoryTimesRecalled => 'Jumlah pemanggilan';

  @override
  String get memorySourceFacts => 'Fakta sumber';

  @override
  String get spaceSetupLogs => 'Log penyiapan';

  @override
  String get claudeCompactionTitle => 'Pemadatan';

  @override
  String get claudeCompactionDescription =>
      'Cara Claude Code menjaga percakapan panjang tetap dalam jendela konteksnya.';

  @override
  String get claudeAutoCompactLabel => 'Padatkan otomatis setelah';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Token, dari $min hingga $max. Kosongkan untuk memakai default Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Masukkan angka dari $min hingga $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Padatkan percakapan yang tidak aktif';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Memadatkan percakapan di atas $threshold token tepat sebelum cache prompt-nya kedaluwarsa, sehingga kembali ke percakapan itu lebih murah. Setiap pemadatan memakai paket Anda.';
  }

  @override
  String get claudeCompactionSaveFailed => 'Tidak dapat menyimpan setelan ini.';

  @override
  String get navDesktopApp => 'Aplikasi desktop';

  @override
  String get desktopAppSettingsSubtitle =>
      'Ikon baki, menutup jendela, dan membuka saat masuk.';

  @override
  String get desktopSectionMenuBar => 'Bar menu';

  @override
  String get desktopSectionTray => 'Baki sistem';

  @override
  String get desktopTrayTitleMac => 'Tampilkan di bar menu';

  @override
  String get desktopTrayTitle => 'Tampilkan di baki sistem';

  @override
  String get desktopTraySubtitle =>
      'Status, hal yang menunggu Anda, ruang Anda, dan pemakaian paket, cukup sekali klik.';

  @override
  String get desktopTrayMissingTitle => 'Baki sistem tidak ditemukan';

  @override
  String get desktopTrayMissingBody =>
      'Desktop ini tidak menampilkan ikon baki. Di GNOME, pasang ekstensi AppIndicator, lalu mulai ulang Control Center.';

  @override
  String get desktopSectionClosing => 'Menutup jendela';

  @override
  String get desktopCloseTitle => 'Saat Anda menutup jendela';

  @override
  String get desktopCloseKeepRunning => 'Biarkan berjalan';

  @override
  String get desktopCloseQuit => 'Keluar';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agen dan notifikasi tetap berjalan. Buka lagi jendela dari Dock atau bar menu.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agen dan notifikasi tetap berjalan. Buka lagi jendela dari ikon baki.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Menutup jendela akan keluar dari Control Center. Notifikasi berhenti sampai Anda membukanya lagi.';

  @override
  String get desktopCloseNeedsTray =>
      'Aktifkan ikon baki agar Control Center tetap berjalan saat jendelanya ditutup.';

  @override
  String get desktopSectionDictation => 'Dikte di mana saja';

  @override
  String get desktopDictationShortcutTitle => 'Pintasan';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Tekan di aplikasi mana pun untuk mulai mendikte, dan tekan lagi untuk menyisipkan teks di posisi kursor.';

  @override
  String get desktopDictationRecord => 'Rekam pintasan';

  @override
  String get desktopDictationRecording => 'Tekan pintasan…';

  @override
  String get desktopDictationClear => 'Hapus pintasan';

  @override
  String get desktopDictationInvalid =>
      'Gabungkan tombol modifier dengan huruf, angka, atau Spasi, atau gunakan tombol fungsi.';

  @override
  String get desktopDictationReserved =>
      'Sistem atau sebagian besar aplikasi sudah menggunakan kombinasi tersebut. Pilih yang lain.';

  @override
  String get desktopDictationUnsupported =>
      'Sistem ini tidak mengizinkan aplikasi menahan pintasan saat aplikasi lain berada di depan.';

  @override
  String get desktopDictationPermissionTitle =>
      'Izinkan Control Center mengetik ke aplikasi lain';

  @override
  String get desktopDictationPermissionBody =>
      'macOS meminta izin Aksesibilitas sebelum satu aplikasi boleh mengetik ke aplikasi lain. Tanpa izin itu, teks dikte disalin dan Anda menempelkannya sendiri.';

  @override
  String get desktopDictationPermissionAction => 'Minta izin';

  @override
  String get desktopDictationCopyOnly =>
      'Di sistem ini, teks dikte disalin ke papan klip agar Anda dapat menempelkannya.';

  @override
  String get dictationHudInserted => 'Disisipkan';

  @override
  String get dictationHudCopied =>
      'Disalin. Tempelkan di tempat yang Anda perlukan.';

  @override
  String get dictationHudNothingHeard => 'Tidak ada yang terdengar';

  @override
  String get dictationHudCancel => 'Batalkan dikte';

  @override
  String get dictationHudStop => 'Hentikan dan sisipkan';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut sudah dipakai aplikasi lain atau oleh sistem. Rekam pintasan lain.';
  }

  @override
  String get desktopSectionLogin => 'Mulai otomatis';

  @override
  String get desktopLoginTitle => 'Buka saat masuk';

  @override
  String get desktopLoginSubtitle =>
      'Jalankan Control Center saat Anda masuk agar notifikasi diterima sejak awal.';

  @override
  String get desktopLoginUnsupported =>
      'Sistem ini tidak mendukung pembukaan aplikasi saat masuk.';

  @override
  String get desktopLoginNeedsApproval =>
      'Izinkan Control Center di Item Masuk untuk menyelesaikan pengaktifan.';

  @override
  String get desktopLoginOpenLoginItems => 'Buka Item Masuk';

  @override
  String get desktopLoginRefused =>
      'Sistem tidak menerima perubahan ini. Mungkin administrator Anda yang mengelolanya.';

  @override
  String get desktopLoginStartHiddenTitle => 'Mulai di latar belakang';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Terbuka tanpa jendela saat masuk. Temukan di Dock atau bar menu.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Terbuka tanpa jendela saat masuk. Temukan di baki sistem.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Memerlukan ikon baki agar jendela tetap bisa dibuka.';

  @override
  String get closeToTrayPromptTitle => 'Biarkan Control Center tetap berjalan?';

  @override
  String get closeToTrayPromptBody =>
      'Agen tetap bekerja dan notifikasi tetap masuk saat jendela ditutup. Buka lagi dari ikon baki. Anda dapat mengubahnya di Pengaturan → Aplikasi desktop.';

  @override
  String get closeToTrayPromptQuit => 'Keluar';

  @override
  String get closeToTrayPromptKeepRunning => 'Biarkan berjalan';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Menyambung ulang…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menunggu Anda',
      one: '1 menunggu Anda',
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
      other: '$count pertanyaan',
      one: '1 pertanyaan',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persetujuan menunggu',
      one: '1 persetujuan menunggu',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Buka Control Center';

  @override
  String get trayMenuSettings => 'Pengaturan…';

  @override
  String get trayMenuQuit => 'Keluar dari Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Buka Control Center untuk memilih ruang kerja.';

  @override
  String get trayPanelOpenApp => 'Buka Control Center';

  @override
  String get trayPanelSettings => 'Pengaturan aplikasi desktop';

  @override
  String get trayPanelNeedsYou => 'Menunggu Anda';

  @override
  String get trayPanelApprovals => 'Persetujuan';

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
  String get trayPanelUsage => 'Pemakaian';

  @override
  String get trayPanelSwitchWorkspace => 'Ganti ruang kerja';

  @override
  String signInToProvider(String provider) {
    return 'Masuk ke $provider';
  }

  @override
  String get linearConnectAutomation => 'Hubungkan Linear untuk otomatisasi';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Membuka $provider di browser…';
  }

  @override
  String get signInFailedTitle => 'Proses masuk tidak selesai';

  @override
  String get signInReopenPage => 'Buka lagi halaman masuk';

  @override
  String get signInCodePrompt =>
      'Konfirmasi di browser Anda, lalu masukkan kode yang ditampilkannya.';

  @override
  String get signInCodeMalformed =>
      'Itu tidak terlihat seperti kode masuk. Kode terdiri dari 8 huruf dan angka.';

  @override
  String get signInCodeDeepLinkHint =>
      'Jika browser menawarkan untuk membuka Control Center, izinkan dan Anda tidak perlu mengetik kode.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Masuk ke $provider sebagai $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Masuk ke $provider';
  }

  @override
  String get signInErrorExpired => 'Proses masuk ini kedaluwarsa. Mulai lagi.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Proses masuk ke $provider dibatalkan atau ditolak.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider memberi izin lebih sedikit daripada yang dibutuhkan Control Center. Masuk lagi dan setujui semua izin.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Kode itu tidak cocok dengan proses masuk ini. Periksa lalu coba lagi.';

  @override
  String get signInErrorTooManyCodes =>
      'Terlalu banyak kode yang salah. Mulai ulang proses masuk.';

  @override
  String get signInErrorStaleRequest =>
      'Proses masuk ini sudah tidak terbuka: dibatalkan, sudah dipakai, atau diganti. Mulai lagi.';

  @override
  String get signInErrorInvalidRequest =>
      'Server tidak dapat membaca permintaan masuk ini. Mulai ulang.';

  @override
  String get signInErrorRateLimited =>
      'Terlalu banyak permintaan saat ini. Tunggu sebentar, lalu coba lagi.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider menerima proses masuk, tetapi server tidak dapat menyimpannya. Coba lagi.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider sedang tidak merespons. Coba lagi dalam beberapa menit.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider menerima proses masuk, tetapi server tidak dapat menyelesaikannya. Coba lagi.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'Aplikasi $provider di server ini salah dikonfigurasi. Minta pemilik server memeriksa Pengaturan → Server → Single sign-on.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Sesi $provider Anda sudah berakhir. Masuk lagi untuk terus bekerja atas nama Anda sendiri.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'Aplikasi $provider belum dipasang di tempat yang dibutuhkan. Pasang lalu coba lagi.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Ruang kerja Slack ini sudah terhubung ke server Control Center lain.';

  @override
  String get signInErrorNotAdmin =>
      'Hanya admin atau pemilik workspace Slack yang dapat menghubungkannya ke Control Center untuk pertama kali. Minta salah satu dari mereka untuk menambahkan aplikasinya.';

  @override
  String signInErrorSuspended(String provider) {
    return 'Aplikasi $provider ditangguhkan. Cabut penangguhan di $provider lalu coba lagi.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect memblokir server ini. Hubungi operator server Connect Anda.';

  @override
  String get signInErrorUnknown =>
      'Proses masuk gagal karena alasan yang tidak dilaporkan server. Coba lagi.';

  @override
  String get signInPhishingTitle => 'Proses masuk tidak dimulai di sini';

  @override
  String get signInPhishingBody =>
      'Proses masuk ini tidak dimulai dari aplikasi ini. Jika seseorang mengirimi Anda tautan ini, jangan lanjutkan.';

  @override
  String get signInPhishingDetail =>
      'Tidak ada yang dikirim. Menyelesaikan proses masuk yang dimulai orang lain akan menghubungkan akun Anda ke server mereka.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Perlu masuk ke $provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Tindakan ini berjalan atas nama Anda di $provider, dan Anda belum masuk. Masuk lalu coba lagi.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Anda belum masuk ke $provider. Semua yang Anda lakukan di sini berjalan atas nama Anda, jadi masuk dulu.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Proses masuk ke $provider belum disiapkan di server ini.';
  }

  @override
  String get githubInstallations => 'Pemasangan aplikasi GitHub';

  @override
  String get githubInstallationsDescription =>
      'Tempat aplikasi GitHub dipasang, di antara akun tempat repositori ruang kerja ini berada.';

  @override
  String get githubInstallationsEmpty =>
      'Aplikasi GitHub belum dipasang di akun mana pun tempat repositori ruang kerja ini berada.';

  @override
  String get githubInstallApp => 'Pasang aplikasi GitHub';

  @override
  String get githubInstallationSuspended => 'Ditangguhkan';

  @override
  String get linearAutomationTitle => 'Otomatisasi Linear';

  @override
  String get linearAutomationHint =>
      'Memungkinkan agen dan pipeline ruang kerja ini bertindak di Linear sebagai aplikasi, bukan sebagai orang. Admin ruang kerja yang menghubungkannya.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Terhubung ke $account';
  }

  @override
  String get connectModeHosted => 'Gunakan aplikasi Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Proses masuk berjalan melalui Control Center Connect. Connect menyegel setiap proses masuk agar hanya server ini yang dapat membukanya, menerbitkan token GitHub yang dibatasi pada satu repositori, tidak menyimpan kunci repositori apa pun, dan tidak pernah menerima kode sumber Anda.';

  @override
  String get connectModeOwn => 'Gunakan aplikasi saya sendiri';

  @override
  String get connectModeOwnHint =>
      'Daftarkan sendiri aplikasi GitHub, Google, dan Linear di Pengaturan → Server → Single sign-on, lalu hubungkan aplikasi Slack milik setiap ruang kerja di Ruang kerja → Integrasi, tempat ruang kerja juga dapat memilih aplikasinya sendiri atau Connect. «Buat App GitHub saya» menyiapkan GitHub dalam satu langkah.';

  @override
  String get connectModeCustom => 'Gunakan server Connect kustom';

  @override
  String get connectModeCustomHint =>
      'Organisasi Anda menjalankan server Connect sendiri. Proses masuk diarahkan ke sana, bukan ke server Control Center.';

  @override
  String get connectModeUnset => 'Belum disiapkan';

  @override
  String get connectCustomUrlLabel => 'URL server Connect';

  @override
  String get connectCustomUrlInvalid =>
      'Masukkan alamat HTTPS, misalnya https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'HTTP biasa hanya menjangkau Connect di mesin ini. Gunakan HTTPS untuk apa pun di jaringan.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Aplikasi yang di-host Control Center belum tersedia di build ini. Gunakan aplikasi Anda sendiri atau server Connect kustom.';

  @override
  String get connectErrorSignature =>
      'Konfigurasi Connect gagal dalam pemeriksaan tanda tangan. Proses masuk melalui Connect dijeda hingga terverifikasi lagi.';

  @override
  String get connectErrorRollback =>
      'Connect memberikan konfigurasi yang lebih lama daripada yang sudah dilihat server ini, sehingga ditolak. Proses masuk melalui Connect dijeda.';

  @override
  String get connectErrorUnreachable =>
      'Server ini tidak dapat menjangkau Connect saat ini. Proses masuk yang memakainya akan gagal sampai Connect kembali.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect memblokir ID pemasangan server ini. Hubungi operator server Connect Anda.';

  @override
  String get connectErrorPinsChanged => 'Aplikasi Connect berubah';

  @override
  String get connectErrorProtocol =>
      'Connect menjawab dengan cara yang tidak dipahami server ini. Perbarui server atau periksa URL Connect.';

  @override
  String get connectErrorUnknown =>
      'Connect melaporkan masalah tanpa penjelasan. Jalankan pengujian untuk mencoba lagi.';

  @override
  String get connectPinsConfirmHint =>
      'Server Connect Anda kini menyebut aplikasi GitHub, Google, Linear, atau Slack yang berbeda dari yang disematkan server ini saat pertama kali digunakan. Percayai hanya jika operatornya sudah memberi tahu Anda sebelumnya.';

  @override
  String get connectConfirmPins => 'Percayai aplikasi baru';

  @override
  String get connectStale =>
      'Konfigurasi yang dipakai lebih lama dari yang diharapkan. Jalankan pengujian untuk menyegarkannya.';

  @override
  String get connectLaneSourceOwn => 'Aplikasi sendiri';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Nonaktif';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Aplikasi milik siapa yang dipakai server ini untuk GitHub, Google Calendar, Linear, Slack, dan pencarian GIF.';

  @override
  String get connectFactMode => 'Aplikasi masuk';

  @override
  String get connectHealthDown => 'Tidak berfungsi';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL di lingkungan server ini menentukan hal ini. Ubah di sana lalu mulai ulang server.';

  @override
  String get connectLanesTitle => 'Tempat setiap proses masuk berjalan';

  @override
  String get connectLanesDescription =>
      'Aplikasi sendiri selalu didahulukan di atas Connect untuk penyedianya.';

  @override
  String get connectServerGroup => 'Server ini';

  @override
  String get connectInstallId => 'ID pemasangan';

  @override
  String get connectInstallIdHint =>
      'Mengidentifikasi server ini ke Connect. Berikan kepada pemilik organisasi atau operator Connect yang memintanya.';

  @override
  String get connectInstallIdEmpty =>
      'Diberikan saat server ini pertama kali memakai Connect.';

  @override
  String get connectTestOk => 'Connect berfungsi.';

  @override
  String get connectRotateKey => 'Rotasi kunci';

  @override
  String get connectRotateKeyTitle => 'Rotasi kunci Connect server ini?';

  @override
  String get connectRotateKeyBody =>
      'Server ini mendapatkan kunci dan ID instalasi baru, dan ID lama dinonaktifkan di Connect: masuk yang disegel dengannya, serta kunci lama, berhenti berfungsi di sana, sehingga semua orang yang masuk melalui Connect harus masuk lagi. Token yang sudah dibagikan tetap berfungsi sampai kedaluwarsa. Masuk melalui aplikasi Anda sendiri tidak terpengaruh. Jika Connect tidak dapat dihubungi, tidak ada yang berubah dan Anda dapat mencoba lagi.';

  @override
  String get connectRotateKeyDone =>
      'Kunci dirotasi. Semua orang yang masuk melalui Connect perlu masuk lagi.';

  @override
  String get connectCliLabel => 'Dari terminal';

  @override
  String get onboardingStepSignIn => 'Masuk';

  @override
  String get onboardingStepTickets => 'Tiket';

  @override
  String get onboardingTicketsTitle => 'Di mana tiket Anda disimpan?';

  @override
  String get onboardingTicketsSubtitle =>
      'Simpan tiket di Control Center, atau kerjakan tiket yang sudah dimiliki tim Anda di Linear. Dengan Linear, masuk agar apa pun yang Anda lakukan di sana dilakukan atas nama Anda. Anda dapat mengubah ini nanti di Pengaturan → Ruang kerja → Integrasi.';

  @override
  String get onboardingConnectTitle => 'Pilih cara orang masuk';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center bekerja dengan GitHub, Google Calendar, Linear, Slack, dan pencarian GIF melalui aplikasi yang terdaftar di setiap penyedia. Pilih aplikasi milik siapa yang dipakai server ini. Anda dapat mengubahnya nanti di Pengaturan → Server → Single sign-on.';

  @override
  String get onboardingConnectOwnNext =>
      'Buat aplikasi GitHub untuk server ini sekarang, atau tambahkan aplikasi Anda nanti di Pengaturan → Server → Single sign-on.';

  @override
  String get providerServiceApiKey => 'Kunci API layanan';

  @override
  String get providerAppPartial => 'Penyiapan belum selesai';

  @override
  String providerAppMissingFields(String fields) {
    return 'Masih kurang: $fields. Sampai semua kolom diisi, proses masuk untuk penyedia ini ditolak alih-alih dialihkan melalui Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'ID klien memasukkan anggota. Kunci API layanan memungkinkan server ini membaca dan menulis di Linear sendiri.';

  @override
  String get providerCallbackUrls => 'URL callback';

  @override
  String get providerCallbackUrlHint =>
      'Daftarkan ke penyedia persis seperti yang ditampilkan.';

  @override
  String get providerAppCreateGitHubTitle => 'Buat aplikasi GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub mendaftarkan aplikasi dengan izin dan callback yang tepat, lalu menyerahkan kredensialnya ke server ini. Tidak ada yang perlu disalin manual.';

  @override
  String get providerAppCreateGitHub => 'Buat aplikasi GitHub saya';

  @override
  String get providerAppCreateGitHubOrg => 'Organisasi (opsional)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Biarkan kosong untuk membuat aplikasi di akun GitHub Anda sendiri. Membuatnya di bawah organisasi memerlukan pemilik organisasi tersebut.';

  @override
  String get providerAppSignInReady => 'Orang dapat masuk.';

  @override
  String get chatLinkWaiting => 'Menunggu pesan langsung Anda…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Apakah ini akun $provider Anda?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Akun ini mengirim kode Anda ke bot. Konfirmasi hanya jika akun ini milik Anda: setelah ditautkan, apa pun yang dikirimnya di $provider bertindak sebagai Anda di ruang kerja ini.';
  }

  @override
  String get chatLinkDecline => 'Tolak';

  @override
  String chatLinkDeclined(String provider) {
    return 'Tidak ada yang ditautkan. Minta kode baru jika Anda masih ingin menautkan akun $provider Anda.';
  }

  @override
  String get chatLinkNewCode => 'Minta kode baru';

  @override
  String signInAddControlCenter(String provider) {
    return 'Tambahkan Control Center ke $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center ditambahkan ke $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Memasang aplikasi Control Center bersama di ruang kerja $provider Anda. Tidak ada aplikasi yang perlu dibuat dan tidak ada token yang perlu ditempel.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Tambahkan ke $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Berjalan di aplikasi Control Center bersama, jadi tidak ada token atau pengaturan bot yang perlu dikelola di sini.';

  @override
  String get chatTicketDraftsTitle => 'Draf tiket dari chat';

  @override
  String get chatTicketDraftsDescription =>
      'Draf baru menjadi tiket backlog saat Anda membuatnya di sini. Draf yang dibiarkan dihapus setelah sehari.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Dari $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Buat tiket';

  @override
  String chatTicketDraftCreated(String key) {
    return '$key dibuat';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Masih kurang: $fields. Sampai semua kolom terisi, penyedia ini nonaktif di ruang kerja ini dan tidak beralih ke aplikasi server.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Mengubah aplikasi akan mengeluarkan semua orang di ruang kerja ini. Mereka perlu masuk lagi dengan aplikasi yang baru.';

  @override
  String get workspaceProviderAppKlipyKey => 'Kunci aplikasi';

  @override
  String get workspaceProviderAppKlipyHint =>
      'Pencarian GIF di ruang kerja ini memakai kunci ini.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrasi';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Hosting kode, tiket, kalender, obrolan, dan pencarian GIF di ruang kerja ini, serta aplikasi tempat mereka masuk.';

  @override
  String get workspaceConnectDescription =>
      'Aplikasi mana yang dipakai ruang kerja ini untuk GitHub, Google Calendar, Linear, Slack, dan pencarian GIF. Kecuali admin memilih lain, ruang kerja ini mengikuti server ini.';

  @override
  String get workspaceConnectModeInherit => 'Sama seperti server ini';

  @override
  String get workspaceConnectInheritHosted =>
      'Server ini menggunakan aplikasi Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Server ini menggunakan server Connect di $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Server ini menggunakan aplikasinya sendiri.';

  @override
  String get workspaceConnectInheritUnset =>
      'Pemilik server belum memilih, jadi aplikasi milik server yang berlaku.';

  @override
  String get workspaceConnectOwnHint =>
      'Hanya aplikasi ruang kerja ini yang dipakai. Tambahkan masing-masing di bawah, di samping penyedianya. Penyedia tanpa aplikasi dinonaktifkan di sini; aplikasi server ini dan Connect tidak dipakai sebagai gantinya.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Hanya HTTPS. Alamat di jaringan pribadi atau lokal ditolak.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL di lingkungan server ini menentukan tujuan proses masuk, sehingga ruang kerja ini tidak dapat memilih Connect sendiri. Ruang kerja ini dapat mengikuti server ini atau memakai aplikasinya sendiri.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Ganti aplikasi masuk ruang kerja ini?';

  @override
  String get workspaceConnectSwitchBody =>
      'Semua orang di ruang kerja ini harus masuk lagi ke GitHub, Linear, dan Google Calendar melalui aplikasi baru. Proses masuk yang dibuat lewat aplikasi saat ini akan berhenti berfungsi di sini.';

  @override
  String get workspaceConnectSwitchAction => 'Ganti aplikasi';

  @override
  String get workspaceConnectLanesDescription =>
      'Mengikuti pilihan di atas. Penyedia tidak pernah kembali ke aplikasi lain.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Aplikasi ruang kerja';

  @override
  String get workspaceConnectLaneServerOwn => 'Aplikasi server';

  @override
  String get workspaceGitHubAppTitle => 'Aplikasi GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Aplikasi milik ruang kerja ini bertindak untuk repositorinya dan memasukkan anggota. Tidak pernah kembali ke aplikasi server ini atau Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Ruang kerja ini menggunakan aplikasi GitHub yang disediakan aplikasi masuknya. Pasang di akun tempat repositori Anda berada.';

  @override
  String get workspaceGitHubAppActingTitle => 'Bertindak untuk ruang kerja ini';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Bot aplikasi memberi komentar, meninjau, dan melakukan polling pada pull request di repositori ruang kerja ini.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'Aplikasi $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Proses masuk dan permintaan $provider di ruang kerja ini hanya memakai aplikasi ini.';
  }

  @override
  String get workspaceGifsTitle => 'GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'Pencarian GIF memakai kunci Klipy milik ruang kerja ini.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'Pencarian GIF memakai kunci Klipy milik server ini.';

  @override
  String get workspaceGifsSourceConnect =>
      'Pencarian GIF berjalan melalui Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'Pencarian GIF nonaktif di ruang kerja ini.';

  @override
  String openOnForge(String forge) {
    return 'Buka di $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Menampilkan $count file pertama. $forge tidak mencantumkan sisanya.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Hubungkan layanan hosting kode untuk memuat pull request';

  @override
  String get connectForgeHint =>
      'Hubungkan GitHub, GitLab, atau Bitbucket di Pengaturan → Anda → Profil';

  @override
  String get addForgeRepoPrompt =>
      'Tambahkan setidaknya satu repositori di GitHub, GitLab, atau Bitbucket untuk melihat pull request';

  @override
  String get composePrNoForgeRepo =>
      'Tidak ada repositori yang di-hosting yang dipilih';

  @override
  String get composePrNoForgeRepoHint =>
      'Pilih ruang kerja dengan repositori di GitHub, GitLab, atau Bitbucket untuk membuka pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Hubungkan $forge untuk membuka pull request di repositori ini';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Sesi $provider Anda sebagai $account sudah berakhir. Masuk lagi.';
  }

  @override
  String get connectionPaused =>
      'Dijeda: layanan masuk ruang kerja ini berubah';

  @override
  String connectionUnreachable(String provider) {
    return '$provider tidak dapat dihubungi saat ini. Mencoba lagi.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Sesi masuk Anda tetap disimpan dan akan berfungsi lagi setelah layanan kembali. Admin ruang kerja dapat memeriksa pengaturan masuk di Integrasi.';

  @override
  String get signInErrorAttemptUnknown =>
      'Server dimulai ulang. Mulai proses masuk lagi.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Masuk dengan $provider belum disiapkan untuk ruang kerja ini.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Masuk dengan $provider disiapkan dengan salah: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Ruang kerja ini memakai aplikasinya sendiri, tetapi tidak punya aplikasi $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Build ini tidak dapat memverifikasi Control Center Connect, jadi masuk dengan $provider dinonaktifkan.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Layanan masuk ruang kerja ini mengubah identitasnya. Admin perlu mengonfirmasinya.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Layanan masuk ruang kerja ini tidak dapat dihubungi saat ini.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Alamat layanan masuk ruang kerja ini tidak ada atau tidak valid.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Operator server menetapkan layanan masuk, jadi pilihan ruang kerja ini tidak berlaku.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Layanan masuk ruang kerja ini tidak menyediakan $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Buka integrasi';

  @override
  String get signInOpenServerSettings => 'Buka pengaturan masuk';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Ini berjalan atas nama Anda di $provider, dan Anda belum menambahkan token. Tambahkan satu, lalu coba lagi.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Putuskan $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Anda perlu menghubungkan $provider lagi untuk bekerja di repositorinya.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Ini memutuskan $provider hanya di ruang kerja ini. Ruang kerja lain tetap memakai koneksinya sendiri.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Ini memutuskan $provider di setiap ruang kerja yang berbagi koneksi ini.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider diputuskan dari ruang kerja ini';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider diputuskan dari semua ruang kerja';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Pasang GitHub App di $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Otomatisasi tidak dapat menjangkau $repos sampai App dipasang di sana.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Tambahkan $repos ke repositori GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'App sudah dipasang di akun ini, tetapi belum dapat melihat repositori ini.';

  @override
  String get repoAccessChooseRepos => 'Pilih repositori';

  @override
  String get repoAccessSuspendedTitle => 'Instalasi GitHub App ditangguhkan';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Otomatisasi untuk $repos dijeda sampai pemilik akun melanjutkan instalasi di GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Otomatisasi dijeda';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Orang yang bertanggung jawab atas otomatisasi ruang kerja ini tidak lagi dapat melihat $repos, jadi tidak ada yang berjalan di sana atas namanya.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Orang yang bertanggung jawab atas otomatisasi ruang kerja ini belum masuk ke forge, jadi otomatisasi untuk $repos menunggu sampai mereka masuk.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Tidak dapat memeriksa akses ke $repos. Mencoba lagi.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Minta $admins untuk memperbaikinya.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Minta admin ruang kerja untuk memperbaikinya.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Masuk ke $forge untuk melihat pull request dari $count repositori lagi',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositori disembunyikan karena akun $forge Anda tidak dapat melihatnya',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositori disembunyikan karena Anda tidak punya akses di ruang kerja ini',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memeriksa akses Anda ke $count repositori lagi…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Tertaut, tetapi otomatisasi belum dapat menjangkau semuanya';

  @override
  String get githubInstallOnAnotherOrganization => 'Pasang di organisasi lain';

  @override
  String get forgeTokenEmailLabel => 'Email akun Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Masukkan alamat email akun Atlassian Anda.';

  @override
  String get forgeTokenApiTokenLabel => 'Token API';

  @override
  String get forgeTokenBitbucketHint =>
      'Token API Bitbucket bekerja bersama email akun Atlassian yang membuatnya.';

  @override
  String get automationTokensTitle => 'Token otomatisasi';

  @override
  String get automationTokensRepoHint =>
      'Pekerjaan latar belakang di GitLab dan Bitbucket, seperti pembaruan pull request, komentar tinjauan AI, dan merge request yang tidak diminta siapa pun, memakai token akses bot, tidak pernah milik seseorang. Token milik repositori sendiri mengalahkan token ruang kerja.';

  @override
  String get automationTokensWorkspaceHint =>
      'Dipakai untuk setiap repositori GitLab atau Bitbucket di ruang kerja ini yang tidak punya token otomatisasi sendiri. Pekerjaan latar belakang di sana tampil sebagai bot token ini.';

  @override
  String get automationTokenNone =>
      'Tidak ada token. Otomatisasi dijeda di sini.';

  @override
  String get automationTokenFromWorkspace => 'Memakai token ruang kerja';

  @override
  String automationTokenActsAs(String name) {
    return 'Bertindak sebagai $name';
  }

  @override
  String get automationTokenStored => 'Token akses ditambahkan';

  @override
  String get automationTokenRejected =>
      'Platform menolak token ini. Ganti token ini.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Token otomatisasi $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Tempel token akses proyek atau grup. Token ini butuh read_api dan read_repository; tambahkan api dan write_repository untuk komentar, merge request, dan push. GitLab menampilkan pekerjaannya sebagai bot token.';

  @override
  String get automationTokenBitbucketHint =>
      'Tempel token akses repositori, proyek, atau ruang kerja dengan izin baca repositori, plus tulis pull request untuk komentar dan pull request. Token API milik Anda sendiri ada di Anda → Profil, bukan di sini.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token disimpan, tetapi tidak bisa membaca $repos. Otomatisasi di sana tetap dijeda.';
  }

  @override
  String get automationTokenRemoveTitle => 'Hapus token otomatisasi?';

  @override
  String get automationTokenRemoveBody =>
      'Otomatisasi yang bergantung pada token ini dijeda sampai token lain ditambahkan.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Setiap repositori $forge tanpa token sendiri';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Tidak ada token otomatisasi yang bisa membaca $repos, jadi pekerjaan latar belakang di sana dijeda.';
  }

  @override
  String get settingsCommitsDescription =>
      'Commit dari pekerjaan yang Anda mulai memuat nama Anda. Pilih siapa lagi yang dicantumkan, dan apakah forge menampilkan commit Anda sebagai terverifikasi.';

  @override
  String get settingsCommitAuthorshipSection => 'Penulis';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Pekerjaan yang Anda mulai';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Anda adalah penulis dan committer, dengan email yang diverifikasi forge Anda untuk masuk. Ini mencakup chat dengan agen, pipeline yang Anda mulai, dan commit yang Anda buat di editor.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Run otomatis';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Run yang dimulai oleh jadwal atau webhook di-commit sebagai bot, dan tidak pernah ditandatangani.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Sampai Anda masuk ke forge di ruang kerja, run Anda di sana di-commit sebagai bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Cantumkan Control Center sebagai co-author';

  @override
  String get settingsCoauthorCreditDescription =>
      'Commit Anda mencantumkan Control Center (@usectrl) sebagai co-author, dan run otomatis yang Anda aktifkan mencantumkan Anda. Saat dimatikan, kedua baris tidak ditambahkan.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Pengaturan ruang kerja ini menggantikan pilihan pribadi Anda. Preferensi Anda tetap tersimpan, tetapi tidak berlaku di sini.';

  @override
  String get settingsCoauthorCreditLoading => 'Memuat pengaturan atribusi…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Pencantuman co-author';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Apakah commit memuat baris co-author: Control Center pada commit anggota, dan anggota yang mengaktifkan run otomatis pada commit-nya. Pilihan di sini menggantikan pengaturan masing-masing anggota.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Gunakan preferensi setiap anggota';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Selalu tambahkan pencantuman co-author';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Jangan pernah menambahkan pencantuman co-author';

  @override
  String get settingsCommitSigningSection => 'Commit terverifikasi';

  @override
  String get settingsCommitSigningStatusOn => 'Menandatangani';

  @override
  String get settingsCommitSigningStatusOff => 'Tidak menandatangani';

  @override
  String get settingsCommitSigningIntro =>
      'Server ini dapat menandatangani commit Anda dengan kunci milik Anda sendiri, sehingga GitHub dan GitLab menampilkannya sebagai terverifikasi. Tidak ada yang ditandatangani sampai Anda membuat kuncinya.';

  @override
  String get settingsCommitSigningCreate => 'Buat kunci penandatanganan';

  @override
  String get settingsCommitSigningCreated =>
      'Kunci penandatanganan dibuat. Tambahkan ke akun forge Anda.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Kunci publik';

  @override
  String get settingsCommitSigningKeyCopied => 'Kunci publik disalin';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Sidik jari';

  @override
  String get settingsCommitSigningCreatedLabel => 'Dibuat';

  @override
  String get settingsCommitSigningAddTitle => 'Tambahkan ke akun forge Anda';

  @override
  String get settingsCommitSigningAddDescription =>
      'Commit hanya tampil sebagai terverifikasi selama Anda juga masuk ke forge tersebut di ruang kerja, sehingga forge menjamin email Anda.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Atur Key type ke Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Atur Usage type ke Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commit di Bitbucket tidak ditandatangani. Jangan tambahkan kunci ini ke akun Bitbucket Anda: kunci SSH di sana juga berfungsi sebagai login.';

  @override
  String get settingsCommitSigningUnsupported => 'Tidak didukung';

  @override
  String get settingsCommitSigningTrustTitle => 'Yang Anda percayakan';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Kunci privat tidak pernah meninggalkan server ini.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Siapa pun yang mengendalikan server ini dapat menandatangani commit atas nama Anda selama kunci ada di akun forge Anda.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'Di GitHub, commit yang sudah tampil sebagai terverifikasi tetap terverifikasi setelah Anda menghapus kunci.';

  @override
  String get settingsCommitSigningDelete => 'Hapus kunci';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Hapus kunci penandatanganan Anda?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Mulai sekarang, commit Anda tidak ditandatangani. Kunci tetap ada di akun forge Anda sampai Anda menghapusnya di sana.';

  @override
  String get settingsCommitSigningDeleted => 'Kunci penandatanganan dihapus';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Tidak dapat memuat kunci penandatanganan Anda: $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Siapa Anda di setiap ruang kerja, serta akun hosting kode, tiket, kalender, dan chat milik Anda sendiri.';

  @override
  String get accountSectionTitle => 'Akun';

  @override
  String get accountSectionDescription =>
      'Nama pengguna dan nama Anda mengikuti Anda di setiap ruang kerja. Sebuah ruang kerja dapat menampilkan nama atau email yang berbeda: atur itu di Ruang kerja → Profil & identitas.';

  @override
  String accountLoadFailed(String error) {
    return 'Tidak dapat memuat profil Anda: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Nama yang dilihat orang lain di pesan dan ulasan Anda.';

  @override
  String get accountDisplayNameRequired => 'Masukkan nama tampilan.';

  @override
  String get accountFieldCannotBeCleared =>
      'Ini dapat diubah, tetapi tidak dapat dihapus.';

  @override
  String get accountAvatarLabel => 'Foto';

  @override
  String get accountAvatarHint =>
      'Tautan ke gambar persegi, dimulai dengan https://.';

  @override
  String get accountAvatarInvalid =>
      'Gunakan tautan yang dimulai dengan https://.';

  @override
  String get usernameLabel => 'Nama pengguna';

  @override
  String get usernameRule =>
      '2 sampai 32 huruf kecil, angka, titik, tanda hubung, atau garis bawah. Orang lain menyebut Anda dengan nama ini.';

  @override
  String get usernameAvailable => 'Tersedia.';

  @override
  String usernameAvailableAs(String username) {
    return 'Tersedia. Akan disimpan sebagai $username.';
  }

  @override
  String get usernameInvalid =>
      'Gunakan 2 sampai 32 huruf kecil, angka, “.”, “_”, atau “-”, dimulai dan diakhiri dengan huruf atau angka.';

  @override
  String get usernameReserved => 'Nama pengguna itu dicadangkan.';

  @override
  String get usernameTaken => 'Nama pengguna itu sudah dipakai.';

  @override
  String get usernameCheckFailed =>
      'Nama ini belum dapat diperiksa. Anda tetap bisa menyimpan; server yang memutuskan.';

  @override
  String get linkedAccountsTitle => 'Akun terhubung';

  @override
  String get linkedAccountsIdentityProvider => 'Penyedia identitas';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Perlu masuk';

  @override
  String get linkedAccountStatusPaused => 'Dijeda';

  @override
  String get linkedAccountStatusUnreachable => 'Tidak dapat dijangkau';

  @override
  String get ssoIdentityDescription =>
      'Penyedia identitas tempat akun Anda masuk. Siapa pun yang menjalankan server ini yang mengelolanya.';

  @override
  String get settingsAccountsDescription =>
      'Akun yang Anda hubungkan untuk diri sendiri. Control Center bertindak sebagai Anda melalui akun tersebut, dan perubahannya hanya memengaruhi Anda.';

  @override
  String get accountReachServer =>
      'Dipakai di setiap ruang kerja di server ini.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Hanya dipakai di $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub hanya dipakai di $workspace, yang memiliki aplikasi masuk sendiri. GitLab dan Bitbucket dipakai di setiap ruang kerja di server ini.';
  }

  @override
  String get yourAccountLabel => 'Akun Anda';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Akun Anda: $status. Membuka Anda → Profil.';
  }

  @override
  String get yourForgeAccountNone =>
      'Belum ada akun hosting kode yang terhubung';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Belum ada akun $provider yang terhubung';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Belum ada akun $provider yang ditautkan';
  }

  @override
  String get demoUnavailableAccount =>
      'Anda adalah tamu sementara dalam demo, jadi tidak ada akun yang bisa diubah: tidak ada nama pengguna, profil, atau akun terhubung.';

  @override
  String get onboardingStepYou => 'Anda';

  @override
  String get onboardingYouTitle => 'Pilih nama pengguna Anda';

  @override
  String get onboardingYouSubtitle =>
      'Nama pengguna Anda adalah cara orang menyebut Anda dan cara pekerjaan Anda diberi label. Anda dapat mengubahnya, beserta nama tampilan, nanti di Pengaturan → Anda → Profil.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Beri nama ruang kerja pertama Anda: sebuah proyek, tim, atau inisiatif. Anda bisa menambahkan logo sekarang dan menautkan repositori nanti di Pengaturan → Ruang kerja → Repositori.';

  @override
  String get onboardingSandboxSubtitle =>
      'Agen berjalan di dalam sandbox, sehingga tidak bisa menyentuh bagian lain dari mesin Anda. Anda bisa melewati ini sekarang dan menyalakannya nanti di Pengaturan → Server → Sandbox.';

  @override
  String get onboardingVoiceSubtitle =>
      'Pilih model ucapan dan instal untuk mendiktekan pesan ke composer. Parakeet TDT v3, model yang direkomendasikan, cepat dan multibahasa, dan berjalan di server Anda. Anda bisa melewati ini dan menyalakannya nanti di Pengaturan → Server → Model suara & rapat.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Akun $provider ini sudah terhubung ke orang lain di server ini. Masuk dengan akun $provider yang berbeda.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Token berakhir $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token berakhir $date. Tempel yang baru agar tetap berfungsi.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge tidak dapat dihubungi untuk memeriksa token ini. Coba lagi sebentar.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge tidak menerima token ini. Periksa bahwa Anda sudah menyalin seluruhnya dan token itu belum dicabut.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Ini bukan token pribadi. Tempel token akses pribadi dari akun $forge Anda sendiri, bukan token proyek, grup, ruang kerja, atau bot.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Token ini tidak memiliki cakupan $scope, yang dibutuhkan untuk meninjau dan mengomentari. Buat token yang memilikinya.';
  }

  @override
  String get personTokenExpired =>
      'Token ini sudah berakhir. Buat yang baru dan tempel di sini.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agen yang Anda mulai dapat membuat commit yang ditandatangani atas nama Anda, di repositori mana pun tempat mereka bekerja. Menghapus kunci di sini langsung menghentikannya: run yang sedang berjalan tidak menandatangani apa pun lagi.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Kunci tidak diganti dan tidak ada yang berubah: $error Coba lagi.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Anda belum berada di ruang kerja';

  @override
  String get noWorkspaceInviteBody =>
      'Admin ruang kerja harus mengundang Anda, atau pemilik server dapat membuatkan ruang kerja untuk Anda. Ruang kerja akan terbuka di sini begitu Anda ditambahkan.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Masuk sebagai $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Periksa lagi';

  @override
  String get noWorkspaceSignOut => 'Keluar';

  @override
  String get workspaceCreateOwnerOnly =>
      'Hanya pemilik server yang dapat membuat ruang kerja. Minta mereka membuatnya, atau minta admin ruang kerja untuk mengundang Anda.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo tidak ada di ruang kerja mana pun milik Anda, dan Anda tidak berada di ruang kerja untuk menambahkannya. Minta admin ruang kerja untuk mengundang Anda.';
  }

  @override
  String get serverOwnerOnly => 'Hanya pemilik server yang dapat melakukan ini';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Editor lengkap berjalan di mesin server, sehingga hanya pemiliknya yang dapat membukanya. Anda tetap dapat membuka dan mengedit file dari Explorer.';

  @override
  String get terminalSandboxedBadge => 'Dalam sandbox';

  @override
  String get terminalSandboxedHint =>
      'Berjalan di sandbox di dalam folder ruang kerja ini, jadi beberapa alat dan path host tidak tersedia di sini.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Shell host berjalan di server tanpa sandbox, jadi hanya pemilik server yang dapat membukanya. Terminal biasa berjalan di dalam sandbox.';

  @override
  String get terminalOutsideWorkspace =>
      'Terminal hanya dapat dibuka di dalam folder ruang kerja ini.';

  @override
  String get environmentHostOwnerOnly =>
      'Hanya pemilik server yang dapat menyimpan atau menyetujui lingkungan yang berjalan di host server. Admin ruang kerja dapat menggunakan lingkungan yang berjalan di rig.';

  @override
  String get settingsCommitsNoHooks =>
      'Commit yang Anda buat di editor bawaan aplikasi tidak menjalankan hook Git dari repositori, seperti git commit --no-verify: server menjalankan Git di host-nya sendiri, dalam pohon yang dapat diubah oleh agen dan pull request.';

  @override
  String get mcpTokenDescription =>
      'Klien MCP mengirim token ini di setiap permintaan, sebagai header Authorization: Bearer. Server membuatnya saat pertama kali dijalankan; Anda dapat menggantinya, tetapi tidak dapat menghapusnya.';

  @override
  String get mcpShowToken => 'Tampilkan token';

  @override
  String get mcpHideToken => 'Sembunyikan token';

  @override
  String get mcpRotateToken => 'Ganti token';

  @override
  String get mcpRotateTokenTitle => 'Ganti token MCP?';

  @override
  String get mcpRotateTokenBody =>
      'Server langsung beralih ke token baru. Setiap klien MCP yang masih memakai token saat ini akan ditolak sampai Anda memberinya token baru.';

  @override
  String get mcpTokenRotated =>
      'Token diganti. Berikan token baru ke klien MCP Anda.';

  @override
  String get mcpOwnerOnlyTitle => 'Endpoint MCP hanya untuk pemilik server';

  @override
  String get mcpOwnerOnlyBody =>
      'Tokennya membuka setiap alat di server ini, jadi hanya pemilik server yang dapat melihatnya, menggantinya, atau memulai dan menghentikan endpoint.';

  @override
  String get activityRotatedMcpToken => 'Mengganti token MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect tidak dapat menonaktifkan kunci lama';

  @override
  String get connectRotateKeyForceBody =>
      'Tidak ada yang berubah. Jika tetap mengganti, server ini mendapatkan kunci baru, tetapi identitas lama tetap dapat digunakan di Connect tersebut sampai masuknya berakhir.';

  @override
  String get connectRotateKeyAnyway => 'Tetap ganti';

  @override
  String get settingsAuditLog => 'Log audit';

  @override
  String get settingsAuditLogDescription =>
      'Siapa mengubah apa, di mana, dan hasilnya, di seluruh server dan setiap ruang kerja yang Anda kelola. Operasi server mencatat nama argumen, bukan nilainya.';

  @override
  String get auditLogNoAccessTitle => 'Khusus admin';

  @override
  String get auditLogNoAccess =>
      'Log audit mencakup server dan ruang kerja yang Anda kelola. Anda tidak mengelola ruang kerja apa pun, jadi tidak ada yang bisa ditampilkan.';

  @override
  String get auditLogSourceServer => 'Server';

  @override
  String get auditLogSourceWorkspace => 'Ruang kerja';

  @override
  String get auditLogAddFilter => 'Filter';

  @override
  String get auditLogFilterOptionsHint => 'Filter…';

  @override
  String get auditLogFilterActor => 'Pelaku';

  @override
  String get auditLogFilterSource => 'Ruang kerja';

  @override
  String get auditLogFilterOutcome => 'Hasil';

  @override
  String get auditLogFilterTime => 'Waktu';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Berhasil';

  @override
  String get auditLogOutcomeDenied => 'Ditolak';

  @override
  String get auditLogOutcomeFailed => 'Gagal';

  @override
  String get auditLogTimeAtOrAfter => 'Pada atau sesudah';

  @override
  String get auditLogTimeAfter => 'Sesudah';

  @override
  String get auditLogTimeBefore => 'Sebelum';

  @override
  String get auditLogTimeAtOrBefore => 'Pada atau sebelum';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Waktu $operator $time';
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
  String get auditLogTimeExact => 'Waktu tepat';

  @override
  String get auditLogTimeInvalid => 'Gunakan YYYY-MM-DD, opsional dengan HH:MM';

  @override
  String get auditLogTimeAdd => 'Tambah';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo sekarang mengarah ke repositori lain';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Path ini sekarang mengarah ke repositori lain di $forge. Tautkan ulang agar tetap bisa digunakan.';
  }

  @override
  String get repoRelink => 'Tautkan ulang';

  @override
  String repoRelinked(String repo) {
    return '$repo ditautkan ulang.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Path ini sekarang mengarah ke repositori lain. Admin ruang kerja harus menautkannya ulang sebelum dapat digunakan.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Akun $forge Anda tidak dapat membaca repositori ini.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Tidak dapat memastikan akses $forge Anda. Coba lagi.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Akun forge Anda tidak dapat membaca repositori ini.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Tidak dapat memastikan akses forge Anda. Coba lagi.';

  @override
  String get repoPathHostPath =>
      'Hanya pemilik server yang dapat menautkan folder di luar penyimpanan ruang kerja ini.';

  @override
  String get repoPathMissing => 'Tidak ada apa pun di path itu di server.';

  @override
  String get repoPathDataDir =>
      'Repositori tidak boleh mengarah ke folder data server.';

  @override
  String get repoPathWorkspaceRoot =>
      'Repositori tidak boleh berupa folder root ruang kerja itu sendiri.';

  @override
  String get repoPathOriginMismatch =>
      'Origin folder itu adalah repositori lain.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Tersimpan. Mereka perlu masuk ke $forge sebelum dapat membuka repositori ini.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Tersimpan. Akun $forge mereka belum dapat membaca repositori ini, jadi repositori tetap tersembunyi bagi mereka.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Tersimpan. Tidak dapat memastikan akses $forge mereka saat ini.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo tidak ditautkan di ruang kerja Anda mana pun. Minta pemilik server untuk menambahkannya.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Pemilik server menambahkan repositori dari folder server.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Hanya Anda yang memasukkan alamat ini. Single sign-on tidak akan mencocokkannya sampai pemilik server mengonfirmasinya.';

  @override
  String get settingsServerPeople => 'Orang';

  @override
  String get settingsServerPeopleDescription =>
      'Semua orang yang memiliki akun di server ini, dan apakah alamat email mereka sudah dikonfirmasi.';

  @override
  String get serverPeopleLabel => 'Akun';

  @override
  String get serverPeopleOwnerOnly =>
      'Hanya pemilik server yang dapat melihat semua akun dan mengonfirmasi alamat email.';

  @override
  String get serverPeopleEmailNotConfirmed => 'Email belum dikonfirmasi';

  @override
  String get serverPeopleConfirmEmail => 'Konfirmasi email';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Konfirmasi bahwa $email milik $name? Single sign-on akan mencocokkan alamat ini dengan akunnya.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return '$email dikonfirmasi.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agen memerlukan sandbox di server ini';

  @override
  String get runSandboxUnavailable =>
      'Server ini tidak memiliki sandbox, sehingga hanya pemiliknya yang dapat menjalankan agen di sini. Pemilik dapat memasang sandbox atau mematikan sandboxing untuk semua orang.';

  @override
  String get repoPathIssueHostPath =>
      'Folder ini berada di luar penyimpanan ruang kerja. Pastikan server ini boleh menggunakannya.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Folder ini berada di luar penyimpanan ruang kerja. Hanya pemilik server yang dapat mengonfirmasinya.';

  @override
  String get repoPathIssueMissing =>
      'Tidak ada apa pun di path ini di server lagi. Hapus repositori ini dan tambahkan lagi dari folder yang sekarang.';

  @override
  String get repoPathIssueUnusable =>
      'Folder ini tidak dapat digunakan sebagai repositori. Hapus dan tambahkan repositori dari folder lain.';

  @override
  String get repoPathConfirm => 'Konfirmasi';

  @override
  String get repoPathConfirmAll => 'Konfirmasi semua';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folder berada di luar penyimpanan ruang kerja',
      one: '1 folder berada di luar penyimpanan ruang kerja',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Konfirmasi bahwa server ini boleh menggunakannya. Setiap repositori diperiksa ulang dengan akses Anda.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Masuk ke $provider untuk melihat kode repositori ini.';
  }

  @override
  String get repoCodeSignIn => 'Masuk';

  @override
  String get ideContentSearchFailed => 'Tidak dapat mencari di dalam file';

  @override
  String get ideWorktreeFileUnavailable =>
      'File ini tidak tersedia di worktree ini.';

  @override
  String get ideChangesLoadFailed => 'Tidak dapat memuat perubahan';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Path ini sekarang mengarah ke repositori lain di $forge. Admin ruang kerja harus menautkannya ulang sebelum dapat digunakan.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Hanya pemilik server yang dapat memulihkan cadangan. Anda tetap bisa mengunduhnya.';

  @override
  String get terminalReadOnlyBadge => 'Hanya baca';

  @override
  String get terminalReadOnlyHint =>
      'Anda dapat melihat terminal ini. Mengetik di dalamnya, mengubah ukurannya, atau menghentikannya memerlukan akses tulis ke setiap repositori dalam percakapan ini.';

  @override
  String get environmentOperateNeedsWrite =>
      'Anda dapat melihat lingkungan ini. Memulai, menghentikan, atau memulai ulang lingkungan ini memerlukan akses tulis ke setiap repositori dalam percakapan ini.';

  @override
  String get environmentHostApprovalOwner =>
      'Berjalan di server ini. Setujui agar bisa dimulai.';

  @override
  String get environmentHostApprovalMember =>
      'Berjalan di server ini. Pemilik server harus menyetujuinya sebelum bisa dimulai.';

  @override
  String get environmentHostApprove => 'Setujui';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Setujui sebagai admin ruang kerja: hanya salinan admin yang menampilkan nilai rahasianya, dan persetujuan menyimpannya kembali.';

  @override
  String get environmentHostUnapproved =>
      'Pemilik server belum menyetujui lingkungan ini, sehingga tidak dapat berjalan di server ini.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Anda belum menyetujui lingkungan ini. Lingkungan ini berjalan di server ini, jadi akan dimulai setelah Anda menyetujui definisinya.';

  @override
  String get environmentHostApprovalReview => 'Tinjau dan setujui';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Masuk ke $provider untuk membuka space ini.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Akun $forge Anda tidak dapat membaca repositori yang digunakan space ini.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Akun forge Anda tidak dapat membaca repositori yang digunakan space ini.';

  @override
  String get spaceAccessNoGrant =>
      'Anda tidak memiliki akses baca ke repositori yang digunakan space ini. Admin ruang kerja dapat memberikannya.';

  @override
  String get spaceAccessFailed => 'Space ini tidak dapat dibuka.';

  @override
  String get contextExplorerRefused =>
      'Rincian konteks tidak tersedia dalam sesi ini.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Repositori yang ditautkan memerlukan pemilik dan nama repositori.';

  @override
  String get repoCodeNoReadGrant =>
      'Anda tidak memiliki akses baca ke repositori ini. Admin ruang kerja dapat memberikannya.';

  @override
  String get repoCodeNoWriteGrant =>
      'Anda dapat membaca repositori ini tetapi tidak dapat mengubahnya. Admin ruang kerja dapat memberikan akses tulis.';

  @override
  String get repoCodeNoReviewGrant =>
      'Anda dapat membaca repositori ini tetapi tidak dapat meninjaunya. Admin ruang kerja dapat memberikan akses tinjauan.';

  @override
  String get rigWatchOnlyBadge => 'Hanya tonton';

  @override
  String get rigWatchOnlyHint =>
      'Anda dapat menonton mesin ini. Mengendalikannya, meneruskan portnya, menempelkan sesuatu ke dalamnya, atau menjatuhkan file ke dalamnya memerlukan akses tulis ke setiap repositori di ruang ini.';

  @override
  String get rigStartNeedsWrite =>
      'Memulai mesin di sini memerlukan akses tulis ke setiap repositori di ruang ini. Admin ruang kerja dapat memberikannya.';

  @override
  String get rigViewRefused =>
      'Anda tidak dapat melihat mesin ini. Mesin ini milik ruang yang tidak dapat Anda baca.';

  @override
  String get rigPortsWatchOnly =>
      'Mengubah port ini memerlukan akses tulis ke setiap repositori di ruang ini.';

  @override
  String get rigHolderOnly =>
      'Hanya orang yang mesin ini dibuka untuknya yang dapat mengendalikannya. Mesin ini menggunakan akun masuk milik orang tersebut.';

  @override
  String get rigHolderOnlyHint =>
      'Anda dapat menonton mesin ini. Mesin ini menggunakan akun masuk milik orang yang mesin ini dibuka untuknya, sehingga hanya orang tersebut yang dapat mengendalikannya, meneruskan portnya, menempelkan sesuatu ke dalamnya, atau menjatuhkan file ke dalamnya.';

  @override
  String get refusalStorageBusy =>
      'Basis data server sedang sibuk. Coba lagi sebentar lagi.';

  @override
  String get refusalStorageFull =>
      'Disk server sudah penuh, sehingga tidak ada yang bisa disimpan. Pemilik server harus membebaskan ruang terlebih dahulu.';

  @override
  String get refusalStorageDamaged =>
      'Data ruang kerja ini rusak. Pemilik server harus memulihkannya dari cadangan.';

  @override
  String get refusalStorageReadOnly =>
      'Ruang kerja ini hanya baca sampai pemilik server memulihkannya dari cadangan, sehingga perubahan tidak dapat disimpan.';

  @override
  String get refusalStorageNewerSchema =>
      'Data ini ditulis oleh versi server yang lebih baru. Perbarui server, lalu coba lagi.';

  @override
  String get refusalStorageForeignFile =>
      'Server menemukan file basis data yang tidak ditulisnya. Pemilik server harus memeriksa folder data server.';

  @override
  String get refusalWorkspaceDeleted => 'Ruang kerja ini telah dihapus.';

  @override
  String get refusalIdempotencyInProgress =>
      'Permintaan ini masih diproses. Tunggu hingga selesai, lalu periksa hasilnya.';

  @override
  String get refusalImportMissingSource =>
      'Tidak ada file di jalur tersebut pada server. Tidak ada yang diganti.';

  @override
  String get refusalImportDamaged =>
      'File itu rusak, sehingga tidak dapat dipulihkan. Tidak ada yang diganti.';

  @override
  String get refusalImportChecksumMismatch =>
      'File itu tidak cocok dengan checksum yang tercatat di cadangannya, sehingga mungkin telah diubah atau rusak. Tidak ada yang diganti.';

  @override
  String get refusalImportNewerSchema =>
      'File itu ditulis oleh versi server yang lebih baru. Perbarui server untuk memulihkannya. Tidak ada yang diganti.';

  @override
  String get refusalImportForeignFile =>
      'File itu bukan basis data ruang kerja. Tidak ada yang diganti.';

  @override
  String get refusalImportSchemaMismatch =>
      'File itu tidak dapat disesuaikan dengan format server ini. Tidak ada yang diganti.';

  @override
  String get refusalImportRouteConflict =>
      'File itu berisi tautan yang milik ruang kerja lain di server ini, dan memulihkannya akan mengambil alih tautan tersebut. Tidak ada yang diganti.';

  @override
  String get workspaceReadOnlyBannerTitle => 'Ruang kerja ini hanya baca';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Datanya gagal dalam pemeriksaan integritas, sehingga perubahan tidak dapat disimpan. Semuanya tetap bisa dibaca. Pemilik server dapat memulihkannya dari cadangan.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Datanya gagal dalam pemeriksaan integritas, sehingga perubahan tidak dapat disimpan. Semuanya tetap bisa dibaca. Pulihkan dari cadangan agar bisa ditulis kembali.';

  @override
  String get workspaceReadOnlyBannerAction => 'Buka cadangan';

  @override
  String get serverNoticesLabel => 'Perlu perhatian Anda';

  @override
  String get serverNoticeReadOnlyStatus => 'Hanya baca';

  @override
  String serverNoticeSince(String time) {
    return 'Sejak $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Basis datanya gagal dalam pemeriksaan integritas, sehingga hanya bisa dibaca dan menolak setiap perubahan. Pulihkan dari cadangan dalam daftar di bawah; salinan baik terakhirnya disimpan sampai Anda melakukannya.';

  @override
  String get serverNoticeDetails => 'Detail';

  @override
  String get backupSnapshotUnverified => 'Belum diverifikasi';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Snapshot ini tidak dapat diverifikasi. Snapshot belum selesai, atau dibuat sebelum snapshot mencatat checksum, sehingga tidak dapat memulihkan seluruh instalasi. File ruang kerja di dalamnya tetap dapat dipulihkan satu per satu.';

  @override
  String get backupSnapshotLastGoodCopy => 'Salinan baik terakhir';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Disimpan karena berisi salinan baik terakhir dari ruang kerja yang rusak. Pembersihan tidak menyentuhnya sampai ruang kerja itu dipulihkan.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Ini adalah salinan baik terakhir dari ruang kerja yang rusak. Jika dihapus, tidak ada lagi yang dapat dipakai untuk memulihkan ruang kerja itu.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count izin ditahan untuk ditinjau Anda. Izin-izin itu tercantum di bagian atas halaman ini.',
      one:
          '1 izin ditahan untuk ditinjau Anda. Izin itu tercantum di bagian atas halaman ini.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Ditahan dari salinan yang dipulihkan';

  @override
  String get importHoldsExplainer =>
      'Salinan yang dipulihkan tidak dapat memberikan izin apa pun di server ini dengan sendirinya. Izin-izin ini ada di dalamnya: terima salah satu untuk memberikannya kembali, atau tolak untuk membuangnya.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Agen boleh melakukan ini tanpa persetujuan: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Agen boleh melakukan ini setelah seseorang menyetujui: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Jalankan perintah yang diawali dengan $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Di mana saja dalam ruang kerja ini';

  @override
  String importHoldScopeSpace(String space) {
    return 'Dalam space $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Untuk agen $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Sandbox boleh menjalankan $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person boleh mengubah $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person boleh meninjau pull request di $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person mendapat akses $level ke $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person mendapat peran $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Undangan terbuka untuk bergabung dengan peran $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Undangan terbuka untuk bergabung dengan peran $role dan akses tinjau atau tulis ke $count repositori',
      one:
          'Undangan terbuka untuk bergabung dengan peran $role dan akses tinjau atau tulis ke 1 repositori',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Izin yang tidak dapat dijelaskan oleh versi aplikasi ini';

  @override
  String importHoldRestoredAt(String time) {
    return 'Dipulihkan $time';
  }

  @override
  String get importHoldAccept => 'Terima';

  @override
  String get importHoldDismiss => 'Tolak';

  @override
  String get importHoldAcceptTitle => 'Berikan izin ini?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nMenerima berarti izin ini langsung diberikan di server.';
  }

  @override
  String get importHoldAccepted => 'Izin diberikan.';

  @override
  String get importHoldNotApplied =>
      'Tidak ada yang diberikan: pihak yang dituju, yaitu anggota atau repositori, sudah tidak ada di ruang kerja ini.';

  @override
  String get mcpWorkspaceServers => 'Server MCP ruang kerja';

  @override
  String get mcpWorkspaceServersDescription =>
      'Setiap proses agen di ruang kerja ini mendapat alat dari server ini, baik di Claude Code maupun harness bawaan. Control Center terhubung ke setiap server dan meneruskan alatnya.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Hanya admin ruang kerja yang dapat melihat dan mengubah server MCP ruang kerja ini.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Server MCP ruang kerja tidak tersedia di server yang terhubung.';

  @override
  String get mcpWorkspaceServersEmpty => 'Belum ada server MCP ruang kerja';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Tambahkan server untuk memberi setiap proses agen di ruang kerja ini alatnya.';

  @override
  String get mcpAddServer => 'Tambah server';

  @override
  String get mcpStatusAwaitingApproval => 'Menunggu persetujuan';

  @override
  String get mcpPublicAddressesOnly => 'Hanya alamat publik';

  @override
  String get mcpApproveServer => 'Setujui';

  @override
  String get mcpApprovalStdioOwner =>
      'Server ini menjalankan perintah di host server, sebagai pengguna server. Server tidak akan dimulai sebelum Anda menyetujuinya.';

  @override
  String get mcpApprovalStdioMember =>
      'Server ini menjalankan perintah di host server, jadi tidak akan dimulai sebelum pemilik server menyetujuinya.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Server ini hanya dapat menjangkau alamat publik. Setujui agar server juga dapat menjangkau jaringan privat host, seperti localhost dan jaringan lokal.';

  @override
  String get mcpApprovalRemoteMember =>
      'Server ini hanya dapat menjangkau alamat publik sampai pemilik server menyetujuinya.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Server MCP bawaan, dan server MCP yang alat-alatnya didapat proses agen di ruang kerja ini.';

  @override
  String get mcpPersonalServers => 'Server MCP Anda';

  @override
  String get mcpPersonalServersDescription =>
      'Hanya Anda yang melihat server ini, dan hanya proses agen yang Anda mulai di ruang kerja ini yang mendapat alatnya.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Server MCP milik Anda tidak tersedia di server yang terhubung.';

  @override
  String get mcpPersonalServersEmpty => 'Belum ada server MCP milik Anda';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Tambahkan server untuk memberi proses agen yang Anda mulai di ruang kerja ini alatnya.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Hanya proses agen yang Anda mulai di ruang kerja ini yang menggunakannya. Sebagai pemilik server, menyimpannya berarti menyetujuinya.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Hanya proses agen yang Anda mulai di ruang kerja ini yang menggunakannya. Server ini hanya dapat menjangkau alamat publik.';

  @override
  String get mcpServerSignInNeeded =>
      'Masuk untuk menggunakan alat server ini.';

  @override
  String get mcpServerSignIn => 'Masuk';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Masuk ke $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sisa $count percobaan.',
    );
    return 'Itu bukan kode yang ditampilkan browser Anda. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Waktunya habis, proses ditolak, atau terlalu banyak kode yang salah. Mulai lagi untuk mendapatkan halaman masuk baru.';

  @override
  String get mcpServerSignInStartAgain => 'Mulai lagi';

  @override
  String mcpServerSignedIn(String name) {
    return 'Masuk ke $name.';
  }

  @override
  String get mcpRemoveServer => 'Hapus server';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Proses agen kehilangan alat dari server ini, dan nilai rahasia yang tersimpan akan dihapus.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Aktifkan atau nonaktifkan $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Tambah server MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Sunting $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Huruf, angka, tanda hubung, dan garis bawah. Agen melihat alatnya dengan nama ini.';

  @override
  String get mcpServerNameInvalid =>
      'Gunakan hingga 24 huruf, angka, tanda hubung, atau garis bawah, dimulai dengan huruf atau angka.';

  @override
  String get mcpServerNameTaken =>
      'Server lain di sini sudah memakai nama ini.';

  @override
  String get mcpServerTransportLabel => 'Transpor';

  @override
  String get mcpServerTransportStdio => 'Perintah';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Perintah';

  @override
  String get mcpServerCommandRequired =>
      'Masukkan perintah yang akan dijalankan.';

  @override
  String get mcpServerArgsLabel => 'Argumen';

  @override
  String get mcpServerArgsHelper => 'Satu argumen per baris.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Masukkan URL http atau https tanpa nama pengguna, kata sandi, atau #fragment.';

  @override
  String get mcpServerEnvLabel => 'Variabel lingkungan';

  @override
  String get mcpServerHeadersLabel => 'Header';

  @override
  String get mcpServerOauthClientTitle => 'Klien OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'Hanya untuk server yang hanya mengizinkan klien yang didaftarkan sebelumnya di server tersebut. Biarkan kosong dan Control Center mendaftarkan dirinya sendiri.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Rahasia sudah tersimpan. Masukkan yang baru untuk menggantinya.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Masukkan id klien tanpa spasi. Rahasia klien memerlukan id klien.';

  @override
  String get mcpServerRegistrationRefused =>
      'Server ini hanya mengizinkan klien yang didaftarkan sebelumnya di server tersebut. Edit server dan masukkan id klien OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'Nilai disimpan sebagai rahasia dan tidak akan ditampilkan lagi.';

  @override
  String get mcpServerHeadersExample =>
      'Misalnya, header Authorization dengan token bearer.';

  @override
  String get mcpServerEnvAdd => 'Tambah variabel';

  @override
  String get mcpServerHeaderAdd => 'Tambah header';

  @override
  String get mcpServerSecretValueHint => 'Nilai';

  @override
  String get mcpServerSecretNewValueHint => 'Nilai baru';

  @override
  String get mcpServerSecretReplace => 'Ganti nilai';

  @override
  String get mcpServerSecretUndo => 'Urungkan';

  @override
  String get mcpServerSecretRemovedOnSave => 'Dihapus saat disimpan';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name bukan nama variabel yang valid. Gunakan huruf, angka, dan garis bawah, tidak dimulai dengan angka.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name tidak dapat diatur. Gunakan nama header yang valid dan tidak dikelola sendiri oleh koneksi.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Mengubah transpor akan menghapus nilai yang tersimpan.';

  @override
  String get mcpServerEnabledDescription =>
      'Saat nonaktif, server tidak dijalankan dan agen tidak melihat alatnya.';

  @override
  String get mcpServerEditorStdioMember =>
      'Server ini berjalan di host server, jadi tidak akan dimulai sebelum pemilik server menyetujuinya. Mengubah cara memulainya akan meminta persetujuan lagi.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Server ini hanya dapat menjangkau alamat publik sampai pemilik server menyetujuinya. Mengubah cara koneksinya akan meminta persetujuan lagi.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Server ini berjalan di host server sebagai pengguna server. Menyimpan akan menyetujuinya.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Menyimpan akan menyetujui server agar juga dapat menjangkau jaringan privat host.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center tidak dapat menyimpan server ini. Periksa pengaturannya lalu coba lagi.';

  @override
  String get mcpServerNotFound =>
      'Server ini sudah tidak ada. Mungkin seseorang telah menghapusnya.';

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
    return '$count berjalan';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count berhasil';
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
    return '$count antre';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count dilewati';
  }

  @override
  String get scriptStepQueued => 'Dalam antrean';

  @override
  String get scriptStepSkipped => 'Dilewati';

  @override
  String get scriptGroupLoop => 'Loop';

  @override
  String get scriptGroupEach => 'Untuk setiap';

  @override
  String get scriptGroupParallel => 'Secara paralel';

  @override
  String get scriptGroupFunction => 'Fungsi';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tampilkan $count panggilan lagi',
      one: 'Tampilkan 1 panggilan lagi',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced =>
      'Panggilan yang tidak ditempatkan dalam skrip';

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
  String get scriptStateTimedOut => 'Waktu habis';

  @override
  String get scriptStateCancelled => 'Dibatalkan';

  @override
  String get scriptStateMemoryExceeded => 'Kehabisan memori';

  @override
  String get scriptStateOutputExceeded => 'Output terlalu banyak';

  @override
  String get scriptStateSandboxError => 'Error sandbox';

  @override
  String get scriptStateRefused => 'Ditolak';

  @override
  String get transcriptToolDenied => 'Ditolak';

  @override
  String get transcriptStatusRunningScript => 'Menjalankan skrip…';

  @override
  String get scriptOriginLine => 'Dari skrip yang dijalankan agen';

  @override
  String get scriptOriginShow => 'Tampilkan skrip';

  @override
  String get codeModeTitle => 'Mode kode';

  @override
  String get codeModeSubtitle =>
      'Agen dapat menulis skrip pendek yang memanggil alatnya, alih-alih memanggilnya satu per satu.';

  @override
  String get codeModeUnavailable => 'Tidak tersedia';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Server ini tidak bisa menjalankan skrip, jadi agen di sini memanggil alatnya satu per satu. Kata server: $reason';
  }

  @override
  String get codeModeNoReason => 'tidak ada alasan yang diberikan.';

  @override
  String get codeModeViewExecutions => 'Lihat eksekusi kode';

  @override
  String get codeModeLimitsLabel => 'Batas';

  @override
  String get codeModeLimitsSubtitle =>
      'Seberapa lama dan sejauh apa satu skrip boleh berjalan. Bawaan cocok untuk sebagian besar ruang kerja.';

  @override
  String get codeModeLimitsDisclosure => 'Sesuaikan batas';

  @override
  String get codeModeLimitsAtDefaults => 'Bawaan';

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
  String get codeModeLimitsUseDefaults => 'Gunakan bawaan';

  @override
  String get codeModeLimitWallClock => 'Waktu per skrip';

  @override
  String get codeModeLimitWallClockHelp =>
      'Waktu menunggu seseorang tidak dihitung.';

  @override
  String get codeModeLimitCpu => 'Waktu prosesor';

  @override
  String get codeModeLimitCpuHelp =>
      'Waktu yang dihabiskan skrip untuk menghitung.';

  @override
  String get codeModeLimitHeap => 'Memori';

  @override
  String get codeModeLimitHeapHelp =>
      'Memori yang boleh dipakai skrip saat berjalan.';

  @override
  String get codeModeLimitNestedCalls => 'Panggilan alat per skrip';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Panggilan melebihi batas ini ditolak dan skrip diberi tahu alasannya.';

  @override
  String get codeModeLimitInFlight => 'Panggilan sekaligus';

  @override
  String get codeModeLimitInFlightHelp =>
      'Panggilan yang boleh dijalankan skrip bersamaan.';

  @override
  String get codeModeLimitOutputTokens => 'Output yang dibaca agen';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Output yang lebih panjang akan dipersingkat; agen dapat membaca sisanya jika diminta.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Bawaan $defaultValue. Dari $min sampai $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Masukkan bilangan bulat dari $min sampai $max.';
  }

  @override
  String get codeModeSuffixSeconds => 'dtk';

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
          'Server ini menjalankan paling banyak $count skrip sekaligus, di semua ruang kerja.',
      one:
          'Server ini menjalankan paling banyak 1 skrip sekaligus, di semua ruang kerja.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value ms';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value dtk';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes mnt $seconds dtk';
  }

  @override
  String get codeModeRefusedLimitUnknown =>
      'Server tidak mengenali salah satu batas ini.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Salah satu batas ini di luar yang diizinkan server.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Server tidak mengenali pengaturan itu.';

  @override
  String get runsPageTitle => 'Run';

  @override
  String get runsPageSubtitle =>
      'Setiap run agen di ruang kerja ini, dari yang terbaru: model yang dipakainya, cara berakhirnya, dan log-nya.';

  @override
  String get runsFilterSpace => 'Ruang';

  @override
  String get runsFilterConversation => 'Percakapan';

  @override
  String get runsFilterRole => 'Peran';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Percakapan anak dari $title';
  }

  @override
  String get runsFilterModel => 'Model';

  @override
  String get runsFilterStatus => 'Status';

  @override
  String get runsFilterEndReason => 'Cara berakhir';

  @override
  String get runsFilterAll => 'Semua';

  @override
  String get runsFilterClear => 'Hapus filter';

  @override
  String get runsEmpty => 'Tidak ada run yang cocok';

  @override
  String get runsEmptyDescription =>
      'Run muncul di sini begitu agen mulai bekerja.';

  @override
  String get runsLoadOlder => 'Muat run yang lebih lama';

  @override
  String get runsAllLoaded => 'Tidak ada run yang lebih lama';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Run yang lebih lama tidak dapat dimuat: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Run di $conversation, $status, dimulai $started';
  }

  @override
  String get runsDurationRunning => 'Berjalan';

  @override
  String get runEndCompleted => 'Selesai';

  @override
  String get runEndError => 'Gagal';

  @override
  String get runEndStoppedByUser => 'Dihentikan oleh seseorang';

  @override
  String get runEndBudget => 'Batas anggaran tercapai';

  @override
  String get runEndSilence => 'Tidak ada respons';

  @override
  String get runEndUsageLimit => 'Batas penggunaan';

  @override
  String get runEndServerStopped => 'Server dihentikan';

  @override
  String get runEndArchived => 'Dihentikan: percakapannya diarsipkan';

  @override
  String get runDetailBack => 'Semua run';

  @override
  String get runDetailNotFound => 'Run ini tidak tersedia';

  @override
  String get runDetailStarted => 'Dimulai';

  @override
  String get runDetailEnded => 'Berakhir';

  @override
  String get runDetailDuration => 'Durasi';

  @override
  String get runDetailModel => 'Model';

  @override
  String get runDetailEndReason => 'Cara berakhir';

  @override
  String get runDetailConversation => 'Percakapan';

  @override
  String get runDetailOpenConversation => 'Buka percakapan';

  @override
  String get runDetailError => 'Galat';

  @override
  String get runDetailSummary => 'Ringkasan';

  @override
  String get runDetailParent => 'Dimulai oleh';

  @override
  String get runDetailChildren => 'Run yang dimulainya';

  @override
  String get runDetailTranscript => 'Transkrip';

  @override
  String get runDetailRawLog => 'Log mentah';

  @override
  String get runDetailLogPath => 'Berkas log';

  @override
  String get runDetailCopyLogPath => 'Salin path log';

  @override
  String get runDetailNoLog => 'Run ini tidak menulis log';

  @override
  String get runDetailLogTrimmed => 'Baris lama dipangkas oleh server';

  @override
  String get runDetailLogFailed => 'Log tidak dapat dibaca';

  @override
  String get runDetailRecord => 'Run';

  @override
  String get agentsPanelViewLogs => 'Lihat log';

  @override
  String get observabilityRunsButton => 'Run';

  @override
  String get paletteRuns => 'Run agen';

  @override
  String get codeExecutionsTitle => 'Eksekusi kode';

  @override
  String get codeExecutionsSubtitle =>
      'Skrip yang dijalankan agen di ruang kerja ini, beserta setiap panggilan alat yang mereka buat.';

  @override
  String get codeExecutionsEmpty => 'Belum ada skrip yang dijalankan di sini.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Tidak ada skrip yang cocok dengan filter ini.';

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
  String get codeExecutionsScopeRun => 'Skrip dari satu run';

  @override
  String get codeExecutionsScopeConversation => 'Skrip dari satu percakapan';

  @override
  String get codeExecutionsShowAll => 'Tampilkan semua';

  @override
  String get codeExecutionUntitled => 'Skrip tanpa judul';

  @override
  String get codeExecutionRecord => 'Rekam';

  @override
  String get codeExecutionBackToList => 'Kembali ke eksekusi kode';

  @override
  String get codeExecutionNotFound =>
      'Eksekusi kode ini tidak ada di ruang kerja ini. Mungkin sudah dihapus bersama run-nya.';

  @override
  String get codeExecutionRefusedSpace =>
      'Skrip ini berjalan di space yang tidak bisa dibuka, jadi rekamannya tetap disembunyikan.';

  @override
  String get codeExecutionOpenRecord => 'Buka rekam';

  @override
  String get codeExecutionFactStarted => 'Dimulai';

  @override
  String get codeExecutionFactDuration => 'Durasi';

  @override
  String get codeExecutionFactCalls => 'Panggilan alat';

  @override
  String get codeExecutionFactSurface => 'Dijalankan lewat';

  @override
  String get codeExecutionSurfaceHarness => 'Agen bawaan';

  @override
  String get codeExecutionSurfaceMcp => 'Agen eksternal';

  @override
  String get codeExecutionFactCpu => 'Waktu prosesor';

  @override
  String get codeExecutionFactMemory => 'Memori puncak';

  @override
  String get codeExecutionOpenConversation => 'Buka percakapan';

  @override
  String get codeExecutionRunScripts => 'Skrip dalam run ini';

  @override
  String get codeExecutionScript => 'Skrip';

  @override
  String get codeExecutionConsole => 'Konsol';

  @override
  String get codeExecutionOutputTruncated =>
      'Output dipotong agar muat dengan yang disimpan.';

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
  String get codeExecutionNoCalls => 'Skrip tidak memanggil alat apa pun.';

  @override
  String get codeExecutionCallCompleted => 'Selesai';

  @override
  String get codeExecutionCallFailed => 'Gagal';

  @override
  String get codeExecutionCallDenied => 'Ditolak';

  @override
  String get codeExecutionCallCancelled => 'Dibatalkan';

  @override
  String get codeExecutionCallTimedOut => 'Waktu habis';

  @override
  String get codeExecutionCallUnknownTool => 'Alat tidak dikenal';

  @override
  String get codeExecutionCallInvalidArgs => 'Argumen tidak valid';

  @override
  String get codeExecutionGateAllowed => 'Diizinkan';

  @override
  String get codeExecutionGateApproved => 'Disetujui oleh seseorang';

  @override
  String get codeExecutionGateDenied => 'Ditolak';

  @override
  String get codeExecutionGateNotReached => 'Tidak diperiksa';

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
    return 'Mengembalikan $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count byte',
      one: '1 byte',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Skrip melempar error dan tidak ada yang menangkapnya.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Skrip melempar $name dan tidak ada yang menangkapnya.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Skrip menunggu sesuatu yang tidak akan pernah selesai.';

  @override
  String get codeExecutionEndedCpu =>
      'Skrip telah menghabiskan waktu prosesornya.';

  @override
  String get codeExecutionEndedHeap => 'Skrip mencapai batas memorinya.';

  @override
  String get codeExecutionEndedOutput =>
      'Skrip menulis output lebih banyak dari yang diizinkan untuk skrip.';

  @override
  String get codeExecutionEndedDeadline => 'Waktu skrip sudah habis.';

  @override
  String get codeExecutionEndedCancelled => 'Skrip dibatalkan sebelum selesai.';

  @override
  String get codeExecutionEndedShutdown =>
      'Server dimatikan saat skrip berjalan.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Server berhenti saat skrip berjalan. Rekam ditutup saat server dimulai lagi.';

  @override
  String get codeExecutionEndedInternal =>
      'Program yang menjalankan skrip gagal sendiri.';

  @override
  String get codeExecutionEndedStart =>
      'Program yang menjalankan skrip tidak bisa dimulai.';

  @override
  String get codeExecutionEndedLockdown =>
      'Program yang menjalankan skrip tidak bisa mengunci diri, sehingga skrip tidak dijalankan.';

  @override
  String get codeExecutionEndedExited =>
      'Program yang menjalankan skrip berhenti sebelum skrip selesai.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Program yang menjalankan skrip melanggar aturan tempat ia berjalan dan dihentikan.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Program yang menjalankan skrip tidak merespons dan dihentikan.';

  @override
  String get codeExecutionEndedHostError =>
      'Server gagal saat menjalankan skrip.';

  @override
  String get codeExecutionRunningNote =>
      'Masih berjalan. Panggilan alatnya muncul di sini saat selesai, dan hasilnya saat berakhir.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Skrip satu ruang kerja paling banyak memakai $count dari slot tersebut.',
      one: 'Skrip satu ruang kerja paling banyak memakai 1 dari slot tersebut.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Tujuan';

  @override
  String get wakeOriginGoalCheck => 'Pemeriksaan tujuan';

  @override
  String get wakeOriginGoalReview => 'Tinjauan tujuan';

  @override
  String get wakeOriginSchedule => 'Jadwal';

  @override
  String get wakeOriginWatch => 'Pantauan';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Balasan dari percakapan induk',
      'other': 'Balasan dari $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Balasan';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Pesan dari percakapan induk',
      'other': 'Pesan dari $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Pesan';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Pekerjaan selesai dari percakapan induk',
      'other': 'Pekerjaan selesai dari $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Pekerjaan selesai';

  @override
  String get wakeOriginLimitReset => 'Batas direset';

  @override
  String get wakeOriginRecovery => 'Pemulihan';

  @override
  String get wakeOriginAssignment => 'Penugasan';

  @override
  String get wakeOriginPipelineStep => 'Langkah pipeline';

  @override
  String get wakeOriginImprovementReview => 'Tinjauan perbaikan';

  @override
  String get wakeKindStopped => 'Ditahan karena seseorang menghentikan run.';

  @override
  String get wakeKindAttempts => 'Pengiriman gagal tiga kali.';

  @override
  String get wakeKindAgentDeleted => 'Percakapan itu sudah tidak ada.';

  @override
  String get wakeKindAgentNotDispatchable =>
      'Percakapan anak itu sudah ditutup.';

  @override
  String get wakeKindConversationArchived => 'Percakapan ini sudah diarsipkan.';

  @override
  String get wakeKindPersonRemoved =>
      'Orang yang diwakilinya sudah keluar dari ruang kerja.';

  @override
  String get wakeKindBudgetBlocked => 'Anggaran memblokir run.';

  @override
  String get wakeKindTakeOver => 'Seseorang sudah mengambil alih pohon kerja.';

  @override
  String get wakeKindRateCapConversation =>
      'Percakapan ini memulai 30 run dari pengingat dalam satu jam terakhir.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Ruang kerja ini memulai 300 run dari pengingat dalam satu jam terakhir.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Run langsung agen di sini tidak menerima input.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Run langsung agen di sini berjalan dengan opsi berbeda, jadi ini memulai run sendiri setelahnya.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Run langsung agen di sini bertindak untuk orang lain, jadi ini memulai run sendiri setelahnya.';

  @override
  String get wakeKindDispatchRefused => 'Run tidak dapat dimulai.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Tidak ada sandbox untuk run hanya baca.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Backend agen ini tidak dapat menjalankan run hanya baca.';

  @override
  String get wakeKindServerStopped => 'Restart server menghentikan run.';

  @override
  String get wakeKindServerRestarted => 'Server restart saat run seseorang.';

  @override
  String get wakeKindGuardFailed => 'Pemeriksaan sebelum pengiriman gagal.';

  @override
  String get wakeKindLimit => 'Menunggu batas penggunaan penyedia direset.';

  @override
  String get wakeKindLimitRunLive =>
      'Menunggu run di batas penggunaan selesai.';

  @override
  String get wakeKindWakeMissed => 'Terlewat saat server mati.';

  @override
  String get wakeKindPipelineRunEnded => 'Run pipeline-nya sudah selesai.';

  @override
  String get wakeKindGoalEnded => 'Tujuannya sudah berakhir.';

  @override
  String get wakeKindGoalBudgetExhausted =>
      'Tujuannya sudah menghabiskan anggarannya.';

  @override
  String get wakeKindGoalReviewStale =>
      'Tujuan berubah sejak tinjauan ini diminta.';

  @override
  String get wakeKindGoalPaused => 'Tujuannya sedang dijeda.';

  @override
  String get wakeKindGoalHeld => 'Tujuannya sedang ditahan.';

  @override
  String get wakeKindGoalStopped => 'Tujuannya dihentikan.';

  @override
  String get wakeKindAskSettled =>
      'Pertanyaan yang dijawabnya sudah diselesaikan.';

  @override
  String get wakeKindRuleEnded => 'Jadwalnya sudah berakhir.';

  @override
  String get wakeKindUnknown => 'Alasan yang tidak dikenali versi ini:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pengingat menunggu',
      one: '1 pengingat menunggu',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Jatuh tempo $time';
  }

  @override
  String get wakeStripDueNow => 'Jatuh tempo sekarang';

  @override
  String get wakeStripHeld => 'Ditahan';

  @override
  String wakeStripExpires(String time) {
    return 'Berakhir $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Percobaan $attempt';
  }

  @override
  String get wakeStripCancel => 'Batalkan pengingat';

  @override
  String get wakeStripDeliverNow => 'Kirim sekarang';

  @override
  String get wakeStripResume => 'Lanjutkan';

  @override
  String get wakeStripDismiss => 'Abaikan';

  @override
  String get wakeStripResumeAll => 'Lanjutkan semua';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Hanya orang yang run-nya ini yang dapat melanjutkannya.';

  @override
  String get wakeReceiptStarted => 'Run dimulai.';

  @override
  String get wakeReceiptPushed => 'Diserahkan ke run langsung.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Masih menunggu. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Tidak dikirim. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Sudah dikirim.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pengingat dilanjutkan.',
      one: '1 pengingat dilanjutkan.',
      zero: 'Tidak ada yang dilanjutkan.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Pengingat ini bertindak untuk orang lain. Hanya mereka yang dapat mengirim atau melanjutkannya.';

  @override
  String get wakeRefusalSettled => 'Pengingat ini sudah selesai.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan ditahan',
      one: '1 pesan ditahan',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Kirim pesan yang ditahan';

  @override
  String get heldSteeringDelete => 'Hapus pesan yang ditahan';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan yang ditahan dikirim.',
      one: '1 pesan yang ditahan dikirim.',
      zero: 'Tidak ada yang ditahan.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Membangunkan pemeriksa untuk $countString item menunggu',
      'unnamed':
          'Membangunkan agen percakapan ini untuk $countString item menunggu',
      'other': 'Membangunkan $agent untuk $countString item menunggu',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Membangunkan pemeriksa',
      'unnamed': 'Membangunkan agen percakapan ini',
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
      'checker': 'Pengingat untuk pemeriksa tidak dikirim.',
      'unnamed': 'Pengingat untuk agen percakapan ini tidak dikirim.',
      'other': 'Pengingat untuk $agent tidak dikirim.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Pengingat untuk pemeriksa terlewat saat server mati.',
      'unnamed':
          'Pengingat untuk agen percakapan ini terlewat saat server mati.',
      'other': 'Pengingat untuk $agent terlewat saat server mati.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Jadwal diatur untuk agen percakapan ini.',
      'other': 'Jadwal diatur untuk $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Jadwal untuk agen percakapan ini berakhir.',
      'other': 'Jadwal untuk $agent berakhir.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Buka jadwal';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Agen percakapan ini meninggalkan catatan ini untuk dirinya sendiri, dengan kata-katanya sendiri:',
      'other':
          '$agent meninggalkan catatan ini untuk dirinya sendiri, dengan kata-katanya sendiri:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'Pengingat yang diatur seseorang:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Dijeda di batas penggunaan $provider. Batas direset pada $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Dijeda di batas penggunaan $provider. Dilanjutkan pada $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Dilanjutkan setelah batas penggunaan $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Tidak lagi menunggu di batas penggunaan $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Lanjutkan';

  @override
  String get workFeedLimitParkCancel => 'Batalkan';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Status diserahkan ke agen percakapan ini setelah pemadatan',
      'other': 'Status diserahkan ke $agent setelah pemadatan',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Tampilkan detail';

  @override
  String get workFeedHideDetails => 'Sembunyikan detail';

  @override
  String get workFeedCommandRefused => 'Perintah ditolak.';

  @override
  String get wakeRuleEndFired => 'Sudah dijalankan sekali.';

  @override
  String get wakeRuleEndExpired => 'Sudah mencapai tanggal berakhirnya.';

  @override
  String get wakeRuleEndRunCap => 'Batas run-nya sudah habis.';

  @override
  String get wakeRuleEndCostCap => 'Sudah mencapai batas biayanya.';

  @override
  String get wakeRuleEndGoalEnded => 'Tujuannya sudah berakhir.';

  @override
  String get wakeRuleEndCancelled => 'Dibatalkan.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Orang yang diwakilinya sudah keluar dari ruang kerja.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Pengaturan yang tersimpan tidak dapat dibaca.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Interval terlalu pendek. Pilih yang lebih panjang.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Waktu itu terlalu cepat. Pilih waktu yang lebih nanti.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Rangkaian pengingat ini sudah menghabiskan run atau waktunya.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Anda tidak dapat membaca apa yang akan dipantau ini.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Beri batas akhir, misalnya --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Percakapan ini sudah memiliki jumlah jadwal maksimum.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Waktunya tidak dapat dibaca.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Catatannya terlalu panjang.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Batas akhirnya terlalu jauh.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Batas run, hari, atau anggaran di luar rentang.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Hanya loop yang dapat menentukan waktu berikutnya sendiri.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Itu tidak dapat dipantau.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Jadwal itu sudah berakhir.';

  @override
  String get wakeRuleRefusalNotYours => 'Jadwal itu milik orang lain.';

  @override
  String get workRefusalUnknown => 'Server menolak ini:';

  @override
  String get goalRefusalAlreadyActive =>
      'Percakapan ini sudah memiliki tujuan aktif.';

  @override
  String get goalRefusalNotInReview =>
      'Tujuan ini tidak sedang menunggu tinjauan.';

  @override
  String get goalRefusalEvidenceIncomplete => 'Bukti tujuan ini belum lengkap.';

  @override
  String get goalRefusalClaimPending =>
      'Klaim bahwa tujuan sudah selesai masih diperiksa.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Tujuan ini tidak punya segmen yang sedang berjalan.';

  @override
  String get goalRefusalNotYours =>
      'Hanya orang yang memulai tujuan ini yang dapat melakukannya.';

  @override
  String get goalRefusalNotPaused => 'Jeda tujuan ini terlebih dahulu.';

  @override
  String get goalRefusalContractInvalid =>
      'Kontrak tujuan ini tidak dapat dibaca.';

  @override
  String get goalRefusalCommandInvalid =>
      'Perintah /goal ini tidak dapat dibaca.';

  @override
  String goalCardWorking(int segment) {
    return 'Berjalan · segmen $segment';
  }

  @override
  String get goalCardWaiting => 'Menunggu pengingat berikutnya';

  @override
  String get goalCardVerifying => 'Memeriksa apakah sudah selesai';

  @override
  String goalCardLimitUntil(String time) {
    return 'Dijeda di batas penggunaan · dilanjutkan $time';
  }

  @override
  String get goalCardLimit => 'Dijeda di batas penggunaan';

  @override
  String get goalCardPerson => 'Perlu seseorang';

  @override
  String get goalCardByPerson => 'Dijeda oleh seseorang';

  @override
  String get goalCardNeedsReview =>
      'Menunggu tinjauan: tujuan menyatakan sudah selesai, dan belum ada yang mengonfirmasi';

  @override
  String goalCardSegments(int run, int max) {
    return 'Segmen $run dari $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Segmen $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent dari $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time tersisa';
  }

  @override
  String get goalCardOverdue => 'Melewati tenggat';

  @override
  String get goalCardDoneMeans => 'Artinya selesai';

  @override
  String get goalCardChecks => 'Pemeriksaan';

  @override
  String get goalCardCheckPassed => 'Lulus';

  @override
  String goalCardCheckFailed(int code) {
    return 'Gagal · exit $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Waktu habis';

  @override
  String get goalCardCheckNotRerun =>
      'Tidak dijalankan ulang: tidak ada yang berubah';

  @override
  String get goalCardCheckBroken => 'Tidak dapat dijalankan';

  @override
  String get goalCardCheckNotRun => 'Belum dijalankan';

  @override
  String get goalCardCriterionMet => 'Terpenuhi';

  @override
  String get goalCardCriterionUnmet => 'Belum terpenuhi';

  @override
  String get goalCardCriterionCannotTell => 'Tidak dapat dipastikan';

  @override
  String get goalCardVerdictPass => 'Pemeriksaan terakhir: selesai';

  @override
  String get goalCardVerdictFail => 'Pemeriksaan terakhir: belum selesai';

  @override
  String get goalCardVerdictCannotVerify =>
      'Pemeriksaan terakhir: tidak dapat dipastikan';

  @override
  String get goalCardConcerns => 'Kekhawatiran';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Diverifikasi oleh $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Diverifikasi oleh dirinya sendiri (tanpa pemeriksa terpisah)';

  @override
  String get goalCardClosedByPerson =>
      'Ditutup oleh seseorang tanpa pemeriksaan yang lulus';

  @override
  String get goalCardNoMachineCheck => 'Tidak ada pemeriksaan otomatis';

  @override
  String get goalCardAddCheck => 'Tambah pemeriksaan';

  @override
  String get goalCardOpen => 'Buka tujuan';

  @override
  String get goalCardApprove => 'Setujui penyelesaian';

  @override
  String get goalCardApproveTitle => 'Tutup tujuan ini sebagai selesai?';

  @override
  String get goalCardApproveBody =>
      'Tidak ada pemeriksaan yang mengonfirmasinya. Anda menutupnya berdasarkan keyakinan Anda sendiri, dan tujuan mencatat bahwa seseorang menutupnya tanpa verifikasi.';

  @override
  String get goalCardApproveConfirm => 'Tutup sebagai selesai';

  @override
  String get goalCardResumeNotYours =>
      'Melanjutkan atau menaikkan anggarannya menjadi hak orang yang memulainya.';

  @override
  String get goalHoldDetailStalled =>
      'Tidak ada kemajuan pada segmen terakhirnya.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Menunggu, setelah segmen tanpa kemajuan.';

  @override
  String get goalHoldDetailVerificationFailed => 'Pemeriksaan terakhir gagal.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Pemeriksa tidak dapat memastikan apakah sudah selesai.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Tidak ada sandbox untuk menjalankan pemeriksaannya.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Agen pemeriksanya tidak tersedia. Pilih pemeriksa lain, lalu lanjutkan.';

  @override
  String get goalHoldDetailCheckBroken =>
      'Pemeriksaan ini tidak dapat dijalankan:';

  @override
  String get goalHoldDetailWakeSkipped => 'Pengingatnya tidak dikirim.';

  @override
  String get goalHoldDetailClaimPending =>
      'Klaimnya bahwa sudah selesai menunggu pemeriksaan.';

  @override
  String get goalHoldDetailUnanswered =>
      'Pertanyaan atau permintaan persetujuan kepada seseorang belum dijawab.';

  @override
  String get goalHoldDetailLimitParks =>
      'Terlalu sering mencapai batas penggunaan. Periksa dulu, lalu lanjutkan.';

  @override
  String get goalHoldDetailInput => 'Menunggu jawaban dalam percakapan.';

  @override
  String get slashHintGoal =>
      'Bekerja menuju tujuan sampai selesai. Opsi: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Ulangi tugas, setiap interval atau sesuai ritme agen';

  @override
  String get slashHintSchedule =>
      'Jalankan tugas nanti: dalam 2h, pukul 09:00 atau dengan cron';

  @override
  String get slashHintRefine =>
      'Tinjau pekerjaan percakapan ini dan usulkan perbaikan';

  @override
  String get notifGoalCompleted => 'Tujuan selesai';

  @override
  String get notifGoalFailed => 'Tujuan gagal';

  @override
  String get notifGoalCancelled => 'Tujuan dibatalkan';

  @override
  String get notifGoalBudgetExhausted => 'Tujuan menghabiskan anggarannya';

  @override
  String get notifGoalNeedsReview => 'Sebuah tujuan menunggu tinjauan Anda';

  @override
  String get notifGoalNeedsPerson => 'Sebuah tujuan membutuhkan Anda';

  @override
  String get notifGoalOnHold => 'Sebuah tujuan sedang ditahan';

  @override
  String get notifWakeRuleEnded => 'Sebuah jadwal berakhir';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hal menunggu Anda',
      one: '1 hal menunggu Anda',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perbaikan diusulkan',
      one: 'Sebuah perbaikan diusulkan',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Sebuah run pipeline ditahan di anggarannya';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Terpakai $spent dari $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Tujuan menunggu tinjauan';

  @override
  String get inboxGoalNeedsPerson => 'Tujuan membutuhkan Anda';

  @override
  String get inboxImprovementProposed => 'Perbaikan diusulkan';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Seseorang sudah memutuskan usulan ini.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Perubahan ini belum lulus evaluasi terhadap skill saat ini, atau skill berubah setelah diukur. Jalankan evaluasi lagi.';

  @override
  String get improvementRefusalChangedSince =>
      'Targetnya berubah sejak usulan ini dibuat. Tolak usulan ini dan minta agen mengusulkan ulang.';

  @override
  String get improvementRefusalTargetMissing =>
      'Yang diubah usulan ini sudah tidak ada.';

  @override
  String get improvementRefusalCampaignState =>
      'Evaluasi tidak dapat dimulai atau diselesaikan dalam kondisinya saat ini.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Percakapan ini baru saja ditinjau. Coba lagi nanti.';

  @override
  String get improvementRefusalAdminRequired =>
      'Hanya admin ruang kerja yang dapat memutuskan usulan ini.';

  @override
  String get improvementKindMemoryFact => 'Fakta memori';

  @override
  String get improvementKindPolicy => 'Kebijakan';

  @override
  String get improvementKindSkillEdit => 'Perubahan skill';

  @override
  String get improvementKindSkillNew => 'Skill baru';

  @override
  String get improvementScopeRepository => 'Repositori ini';

  @override
  String get improvementScopeWorkspace => 'Seluruh ruang kerja';

  @override
  String get improvementStatusProposed => 'Diusulkan';

  @override
  String get improvementStatusAccepted => 'Diterima';

  @override
  String get improvementStatusRejected => 'Ditolak';

  @override
  String get improvementStatusRolledBack => 'Dikembalikan';

  @override
  String get improvementStatusExpired => 'Kedaluwarsa';

  @override
  String get improvementOperationAdd => 'Menambahkan';

  @override
  String get improvementOperationReplace => 'Mengganti';

  @override
  String get improvementOperationRemove => 'Menghapus';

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
    return 'Sesuai jadwal $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Saat agen memilih, berjarak 1 sampai 60 menit';

  @override
  String get scheduleTriggerPrChecks => 'Saat pemeriksaan pull request selesai';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Saat pemeriksaan $pr selesai';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Saat pull request mendapat tinjauan atau balasan';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Saat $pr mendapat tinjauan atau balasan';
  }

  @override
  String get scheduleTriggerPrMerged => 'Saat pull request di-merge';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Saat $pr di-merge';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Saat tugas dari lingkungan selesai atau siap';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Saat tiket $id selesai';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Saat run pipeline $id berakhir';
  }

  @override
  String get goalNextWaiting =>
      'Tujuan ini akan lanjut saat yang ditunggunya tiba.';

  @override
  String get goalNextVerifying =>
      'Saat pemeriksaan dan tinjauan selesai, tujuan ini akan selesai atau terus dikerjakan.';

  @override
  String get goalNextLimit =>
      'Tujuan ini akan dilanjutkan saat batas penggunaan direset.';

  @override
  String get goalNextPerson =>
      'Tujuan ini lanjut setelah seseorang menjawab pertanyaan atau permintaan persetujuannya.';

  @override
  String get goalNextByPerson =>
      'Tujuan ini tetap dijeda sampai seseorang melanjutkannya.';

  @override
  String get goalNextNeedsReview =>
      'Setujui sebagai selesai, atau lanjutkan agar tetap dikerjakan.';

  @override
  String get goalNextWorking =>
      'Tujuan ini terus dikerjakan, satu segmen sekaligus, sampai selesai atau mencapai batas.';

  @override
  String get goalContractAddCheck => 'Tambah pemeriksaan';

  @override
  String goalContractChecksFull(int max) {
    return 'Sebuah tujuan memiliki paling banyak $max pemeriksaan.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count dari $max pemeriksaan';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Nama tugas lingkungan, misalnya test';

  @override
  String get goalContractCheckCommandHint => 'Perintah, misalnya make test';

  @override
  String get goalContractCheckWhere => 'Tempat dijalankan';

  @override
  String get goalContractCheckInWorktree => 'Di pohon kerja';

  @override
  String get goalContractCheckInEnvironment => 'Tugas lingkungan';

  @override
  String get goalContractSecondsSuffix => 'dtk';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 sampai $max detik';
  }

  @override
  String get goalContractRemoveCheck => 'Hapus pemeriksaan';

  @override
  String get goalContractDoneMeans => 'Artinya selesai';

  @override
  String get goalContractDoneMeansHelp =>
      'Setiap kriteria adalah satu hal yang dapat dikonfirmasi oleh peninjau.';

  @override
  String get goalContractCriterionHint =>
      'Catatan rilis mencantumkan setiap perubahan yang di-merge';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Paling banyak $max karakter.';
  }

  @override
  String get goalContractRemoveCriterion => 'Hapus kriteria';

  @override
  String get goalContractAddCriterion => 'Tambah kriteria';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Sebuah tujuan memiliki paling banyak $max kriteria.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count dari $max kriteria';
  }

  @override
  String get goalContractChecks => 'Pemeriksaan';

  @override
  String get goalContractChecksHelp =>
      'Server menjalankan ini saat agen menyatakan sudah selesai. Tujuan tanpa pemeriksaan hanya mengandalkan tinjauan.';

  @override
  String get goalContractBoundaries => 'Batasan';

  @override
  String get goalContractBoundariesHint => 'Jangan ubah API publik';

  @override
  String get goalContractStopWhen => 'Berhenti dan tanya saat';

  @override
  String get goalContractStopWhenHint => 'Migrasi akan menghapus data';

  @override
  String get goalContractEditTitle => 'Ubah arti selesai';

  @override
  String get goalCheckerLabel => 'Pemeriksa';

  @override
  String get goalCheckerNone => 'Tanpa pemeriksa terpisah';

  @override
  String get goalCheckerNoneWeaker =>
      'Tanpa pemeriksa terpisah, agen meninjau pekerjaannya sendiri, sehingga lebih sedikit yang tertangkap.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Misalnya $agent: pemeriksa dari penyedia lain lebih kecil kemungkinannya memiliki titik buta yang sama.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Pemeriksa dari penyedia yang berbeda dengan agen tujuan lebih kecil kemungkinannya memiliki titik buta yang sama.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Terpakai $spent dari $cap.';
  }

  @override
  String get raiseCapNewCap => 'Batas baru dalam dolar';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Masukkan nilai lebih dari $cap.';
  }

  @override
  String get raiseCapConfirm => 'Naikkan batas';

  @override
  String goalPursuedBy(String agent) {
    return 'Dikerjakan oleh $agent';
  }

  @override
  String get goalOpenConversation => 'Buka percakapan';

  @override
  String goalStarted(String time) {
    return 'Dimulai $time';
  }

  @override
  String get goalStopTitle => 'Hentikan tujuan ini?';

  @override
  String get goalStopBody =>
      'Agen berhenti mengerjakannya untuk selamanya. Pekerjaannya sejauh ini tetap ada di percakapan.';

  @override
  String get goalRaiseBudgetTitle => 'Naikkan anggaran dan lanjutkan';

  @override
  String get goalRaiseBudgetAction => 'Naikkan anggaran';

  @override
  String get goalSectionNow => 'Sekarang';

  @override
  String get goalFactSegments => 'Segmen';

  @override
  String get goalFactMoney => 'Terpakai';

  @override
  String get goalFactDeadline => 'Tenggat';

  @override
  String get goalFactNoProgress => 'Tanpa kemajuan';

  @override
  String get goalNoDeadline => 'Tidak ada';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, sisa $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segmen terakhir tidak menghasilkan kemajuan',
      one: 'Segmen terakhir tidak menghasilkan kemajuan',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Sasaran';

  @override
  String get goalSectionContract => 'Arti selesai';

  @override
  String get goalContractPauseFirst =>
      'Jeda tujuan untuk mengubah arti selesai atau siapa yang memeriksanya.';

  @override
  String get goalContractEdit => 'Ubah';

  @override
  String get goalCheckerChange => 'Ubah pemeriksa';

  @override
  String get goalContractNone =>
      'Belum ada yang dituliskan. Agen memutuskan kapan selesai.';

  @override
  String get goalCheckerSelf =>
      'Tanpa pemeriksa terpisah: agen memverifikasi pekerjaannya sendiri.';

  @override
  String goalCheckerIs(String agent) {
    return 'Diperiksa oleh $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'Di pohon kerja, maksimal $seconds dtk';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Tugas lingkungan, maksimal $seconds dtk';
  }

  @override
  String get goalSectionVerification => 'Verifikasi';

  @override
  String get goalNotVerifiedYet =>
      'Belum diverifikasi. Agen belum menyatakan sudah selesai.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Putaran $round dari $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Yang diklaim agen';

  @override
  String get goalCheckOutputTail => 'Keluaran (baris terakhir)';

  @override
  String goalCheckExitCode(int code) {
    return 'Lulus · exit $code';
  }

  @override
  String get goalVerificationReview => 'Tinjauan';

  @override
  String get goalVerificationNoVerdict => 'Belum ada tinjauan.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Jadwal dan pengingat';

  @override
  String get goalNoSchedules =>
      'Tidak ada jadwal atau pengingat yang menunggu.';

  @override
  String get goalPendingWakes => 'Pengingat yang menunggu';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Tujuan ini tidak ada, atau ada di space yang tidak dapat Anda buka.';

  @override
  String get scheduleStatusActive => 'Aktif';

  @override
  String get scheduleStatusPaused => 'Dijeda';

  @override
  String get scheduleStatusEnded => 'Berakhir';

  @override
  String get scheduleWhenBusySkip => 'Melewati pemicuan saat agen sibuk';

  @override
  String get scheduleWhenBusyQueue => 'Menunggu sampai agen bebas';

  @override
  String get scheduleDeliverRun => 'Memulai run';

  @override
  String get scheduleDeliverNotify => 'Hanya memberi tahu';

  @override
  String get scheduleNew => 'Jadwal baru';

  @override
  String get schedulesEmpty => 'Tidak ada jadwal atau pantauan';

  @override
  String get schedulesEmptyHint =>
      'Agen mengaturnya dengan /loop dan /schedule, atau Anda dapat membuat satu.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Pemilik: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs run',
      one: '1 run',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips lewatan',
      one: '1 lewatan',
      zero: 'tanpa lewatan',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Berakhir $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Ditahan sejak $time: percakapan dihentikan. Pesan di sana, atau melanjutkan pengingat yang ditahan, membuatnya berjalan lagi.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Berikutnya: $times';
  }

  @override
  String get schedulesTitle => 'Jadwal';

  @override
  String get schedulesSubtitle =>
      'Jadwal, loop, dan pantauan yang membangunkan agen.';

  @override
  String get scheduleWhenLabel => 'Kapan dipicu';

  @override
  String get scheduleWhenEvery => 'Berulang, setiap…';

  @override
  String get scheduleWhenCron => 'Sesuai jadwal cron';

  @override
  String get scheduleWhenOnceIn => 'Sekali, setelah…';

  @override
  String get scheduleWhenOnceAt => 'Sekali, pada waktu berikutnya…';

  @override
  String get scheduleDurationLabel => 'Interval';

  @override
  String get scheduleDurationHelp =>
      'Gunakan s, m, h, atau d, misalnya 30m atau 1h30m. Pengulangan berjarak minimal 60 dtk.';

  @override
  String get scheduleDurationInvalid =>
      'Ini bukan durasi, misalnya 30m atau 2h.';

  @override
  String get scheduleHour => 'Jam';

  @override
  String get scheduleMinute => 'Menit';

  @override
  String get scheduleCronLabel => 'Cron (menit jam hari bulan hari-minggu)';

  @override
  String get scheduleCronInvalid =>
      'Ini bukan cron lima kolom yang bisa dipicu.';

  @override
  String get scheduleTimeInvalid =>
      'Ini bukan waktu di masa depan, seperti 09:00 atau 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 sampai $max hari.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option bukan opsi.';
  }

  @override
  String get scheduleLimits => 'Batas';

  @override
  String get schedulePresetWeekdays => 'Hari kerja pukul 09:00';

  @override
  String get schedulePresetDaily => 'Setiap hari pukul 09:00';

  @override
  String get schedulePresetHourly => 'Setiap jam, tepat di awal jam';

  @override
  String get scheduleZoneLabel => 'Zona waktu';

  @override
  String get scheduleZoneHelp => 'Kosong berarti zona ruang kerja.';

  @override
  String get scheduleZoneInvalid =>
      'Ini bukan zona waktu, misalnya Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Jadwal baru';

  @override
  String get scheduleSpaceLabel => 'Space';

  @override
  String get scheduleSpaceHint => 'Pilih space';

  @override
  String get scheduleConversationLabel => 'Percakapan';

  @override
  String get scheduleConversationHint => 'Pilih percakapan';

  @override
  String get scheduleNoteLabel => 'Titik awal setiap run';

  @override
  String get scheduleNoteHint =>
      'Ringkas apa yang berubah semalam dan tandai apa pun yang terblokir.';

  @override
  String get scheduleExpiresInDays => 'Berakhir setelah (hari)';

  @override
  String get scheduleExpiresInDaysHelp => 'Kosong: 30 hari, paling lama 365.';

  @override
  String get scheduleMaxRuns => 'Batas run';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Kosong: tanpa batas, paling banyak $max.';
  }

  @override
  String get scheduleCostCap => 'Batas biaya (dolar)';

  @override
  String get scheduleCostCapHelp => 'Kosong: default ruang kerja.';

  @override
  String get scheduleWhenBusyLabel => 'Jika agen sibuk';

  @override
  String get scheduleWhenBusyDefault => 'Default untuk jenis ini';

  @override
  String get scheduleDeliverLabel => 'Setiap pemicuan';

  @override
  String get scheduleCreate => 'Buat jadwal';

  @override
  String get scheduleExtendTitle => 'Perpanjang jadwal ini';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Berakhir $current. Paling lama bisa berlaku sampai $latest.';
  }

  @override
  String get scheduleExtendDays => 'Tambah hari';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Paling lama bisa berakhir $latest.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 sampai $max run.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Minimal 1 dolar dan paling banyak $max.';
  }

  @override
  String get scheduleExtend => 'Perpanjang';

  @override
  String get scheduleRemoveTitle => 'Hapus jadwal ini?';

  @override
  String get scheduleDeleteTitle => 'Hapus jadwal ini?';

  @override
  String get scheduleRemoveBody =>
      'Jadwal hilang dari daftar. Run-nya tetap ada di percakapan.';

  @override
  String get scheduleDeleteBody =>
      'Jadwal berhenti dipicu untuk selamanya. Run-nya tetap ada di percakapan.';

  @override
  String get scheduleRemove => 'Hapus';

  @override
  String get scheduleDelete => 'Hapus';

  @override
  String get scheduleOwnerOnly =>
      'Hanya pemiliknya yang dapat melanjutkan atau memperpanjangnya.';

  @override
  String get schedulesBackToList => 'Semua jadwal';

  @override
  String get scheduleNoteByAgent => 'Catatan, ditulis oleh agen';

  @override
  String get scheduleNoteByPerson => 'Catatan, ditulis oleh seseorang';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Catatan, terakhir diubah oleh $name';
  }

  @override
  String get scheduleNoNote => 'Tidak ada catatan.';

  @override
  String get schedulePause => 'Jeda';

  @override
  String get scheduleResume => 'Lanjutkan';

  @override
  String get scheduleOpenChainRoot => 'Buka jadwal pertama dari rangkaian ini';

  @override
  String get scheduleSectionFacts => 'Detail';

  @override
  String get scheduleFactConversation => 'Di';

  @override
  String get scheduleConversationUnknown =>
      'Percakapan yang tidak dapat Anda lihat';

  @override
  String get scheduleFactOwner => 'Pemilik';

  @override
  String get scheduleNoOwner => 'Tidak ada';

  @override
  String get scheduleFactNextFires => 'Pemicuan berikutnya';

  @override
  String get scheduleFactNext => 'Pemicuan berikutnya';

  @override
  String get scheduleFactHeld => 'Ditahan';

  @override
  String get scheduleFactLast => 'Terakhir dipicu';

  @override
  String get scheduleFactRuns => 'Run';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count run, tanpa batas',
      one: '1 run, tanpa batas',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count dari $max run';
  }

  @override
  String get scheduleFactSkips => 'Dilewati';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pemicuan dilewati',
      one: '1 pemicuan dilewati',
      zero: 'Tidak ada',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Terpakai';

  @override
  String get scheduleFactEnds => 'Berakhir';

  @override
  String get scheduleFactWhenBusy => 'Jika agen sibuk';

  @override
  String get scheduleFactDeliver => 'Setiap pemicuan';

  @override
  String get scheduleFactChain => 'Rangkaian';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: 'Sisa $runs run',
      one: 'Sisa 1 run',
    );
    return '$_temp0 dalam rangkaian, berakhir $time';
  }

  @override
  String get scheduleFactCreated => 'Dibuat';

  @override
  String get scheduleSectionHistory => 'Pengingat dan run terbaru';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Menunggu dimulai';

  @override
  String get scheduleRunRunning => 'Berjalan';

  @override
  String get scheduleRunCompleted => 'Selesai';

  @override
  String get scheduleRunFailed => 'Gagal';

  @override
  String get scheduleNotFound =>
      'Jadwal ini tidak ada, atau ada di space yang tidak dapat Anda buka.';

  @override
  String get improvementCampaignTitle => 'Jalankan evaluasi';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Setiap tugas berjalan $repetitions kali',
      one: 'Setiap tugas berjalan sekali',
    );
    return '$_temp0 dengan skill saat ini dan dengan perubahan. Biayanya paling banyak $budget, ditagihkan ke ruang kerja ini.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Evaluasi menjalankan korpus dengan skill saat ini dan dengan perubahan, sampai batas anggaran yang Anda atur.';

  @override
  String get improvementCampaignUnavailable =>
      'Evaluasi tidak dapat dijalankan di server ini saat ini.';

  @override
  String get improvementCampaignCorpus => 'Korpus';

  @override
  String get improvementCampaignProvider => 'Penyedia';

  @override
  String get improvementCampaignModel => 'Model';

  @override
  String get improvementCampaignRepetitions => 'Run per tugas';

  @override
  String get improvementCampaignBudget => 'Anggaran (dolar)';

  @override
  String improvementCampaignRange(int max) {
    return '1 sampai $max.';
  }

  @override
  String get improvementCampaignStart => 'Mulai evaluasi';

  @override
  String get improvementRollbackTitle => 'Kembalikan perubahan ini?';

  @override
  String get improvementRollbackBody =>
      'Teks yang diganti akan kembali, selama belum ada yang mengubahnya sejak itu.';

  @override
  String get improvementRollback => 'Kembalikan';

  @override
  String get improvementRolledBackDone => 'Dikembalikan.';

  @override
  String get improvementNeedsAdmin =>
      'Hanya admin ruang kerja yang dapat memutuskan ini: perubahan ini mengubah skill atau kebijakan untuk seluruh ruang kerja.';

  @override
  String get improvementAdminDecides =>
      'Sebagai admin, Anda memutuskan ini: perubahan ini mengubah skill atau kebijakan untuk seluruh ruang kerja.';

  @override
  String get improvementNeedsCampaign =>
      'Jalankan evaluasi yang lulus sebelum menerima perubahan skill ini.';

  @override
  String get improvementsBackToList => 'Semua perbaikan';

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
  String get improvementRunEvaluation => 'Jalankan evaluasi';

  @override
  String get improvementSectionChange => 'Yang berubah';

  @override
  String get improvementTarget => 'Target';

  @override
  String improvementScopeLine(String scope) {
    return 'Berlaku untuk: $scope';
  }

  @override
  String get improvementNewText => 'Teks baru';

  @override
  String get improvementRemovedText => 'Teks yang dihapus';

  @override
  String get improvementExpected => 'Efek yang diharapkan';

  @override
  String get improvementSectionEvidence => 'Bukti dan keputusan';

  @override
  String get improvementNoEvidence => 'Tidak ada bukti yang dilampirkan.';

  @override
  String get improvementEvidenceRuns => 'Run';

  @override
  String get improvementEvidenceMessages => 'Pesan';

  @override
  String improvementOpenMessage(int index) {
    return 'Pesan $index';
  }

  @override
  String get improvementEvidenceChecks => 'Hasil pemeriksaan';

  @override
  String get improvementEvaluation => 'Evaluasi';

  @override
  String get improvementCampaignNone => 'Belum dievaluasi.';

  @override
  String get improvementCampaignRunning => 'Evaluasi sedang berjalan.';

  @override
  String get improvementCampaignPassed =>
      'Evaluasi lulus: dijalankan penuh dan perubahan menyelesaikan setidaknya sebanyak run seperti skill saat ini, yang belum membuktikan bahwa perubahan lebih baik. Perubahan dapat diterima.';

  @override
  String get improvementCampaignFailed =>
      'Evaluasi tidak lulus, atau skill berubah setelah diukur. Jalankan lagi, atau tolak perubahan ini.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status oleh $name, $time';
  }

  @override
  String get improvementSomeone => 'seseorang';

  @override
  String improvementExpires(String time) {
    return 'Berakhir $time kecuali ada yang memutuskan.';
  }

  @override
  String get improvementOpenApplied => 'Buka yang diubah';

  @override
  String get improvementsTitle => 'Perbaikan';

  @override
  String get improvementsSubtitle =>
      'Perubahan yang diusulkan agen untuk memori, catatan, kebijakan, dan skill mereka.';

  @override
  String get improvementsEmpty => 'Tidak ada usulan';

  @override
  String get improvementsEmptyHint =>
      'Agen mengusulkan perbaikan setelah meninjau pekerjaannya, misalnya dengan /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Admin yang memutuskan';

  @override
  String get improvementNotFound =>
      'Usulan ini tidak ada, atau ada di space yang tidak dapat Anda buka.';

  @override
  String get dispatchSettingsTitle => 'Jadwal';

  @override
  String get dispatchLimitsLabel => 'Batas jadwal';

  @override
  String get dispatchLimitsSubtitle =>
      'Batas jumlah jadwal dan pantauan yang boleh dimiliki agen, beserta nilai defaultnya.';

  @override
  String dispatchLimitRange(int max) {
    return '1 sampai $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Per percakapan';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Jadwal aktif atau dijeda yang boleh dimiliki satu percakapan.';

  @override
  String get dispatchLimitPerWorkspace => 'Dalam ruang kerja';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Jadwal aktif atau dijeda di seluruh ruang kerja.';

  @override
  String get dispatchLimitCostCap => 'Batas biaya default (dolar)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Berapa yang boleh dihabiskan sebuah jadwal secara total jika tidak menetapkan batasnya sendiri.';

  @override
  String get dispatchLimitZone => 'Zona waktu';

  @override
  String get dispatchLimitZoneHelp =>
      'Zona tempat jadwal cron dibaca saat tidak menyebutkannya, dan zona ringkasan harian.';

  @override
  String get dispatchUnattendedLabel => 'Saat tidak ada yang menjawab';

  @override
  String get dispatchUnattendedSubtitle =>
      'Berapa lama run yang dimulai server menunggu seseorang, dan kapan ringkasan harian hal yang menunggu dikirim.';

  @override
  String get dispatchUnattendedExpiry => 'Permintaan menunggu (jam)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Setelah ini, persetujuan dianggap ditolak dan pertanyaan dianggap tidak terjawab. Tujuan yang diatur untuk menjawab pertanyaannya sendiri akan melakukannya setelah 10 menit.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min sampai $max jam';
  }

  @override
  String get dispatchDigestHour => 'Ringkasan harian pada (jam)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'Dalam $zone, zona waktu di atas.';
  }

  @override
  String get dispatchDigestHourRange => '0 sampai 23';

  @override
  String get goalRecordCrumb => 'Tujuan';

  @override
  String get goalNodeNeedsObjective => 'Tulis sasarannya.';

  @override
  String get goalNodeContractInvalid =>
      'Kontrak memiliki kolom yang melebihi batas; tidak disimpan sebelum diperbaiki.';

  @override
  String get goalNodeBudget => 'Anggaran (dolar)';

  @override
  String get goalNodeBudgetHelp =>
      'Jumlah maksimum yang boleh dihabiskan tujuan. Saat habis, tujuan ditahan untuk seseorang.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Wajib: lebih dari 0, hingga $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Batas segmen';

  @override
  String get goalNodeMaxRunsHelp =>
      'Opsional. Jumlah segmen (run agen) maksimum yang boleh dijalankan tujuan.';

  @override
  String get goalNodeDeadline => 'Tenggat (jam)';

  @override
  String get goalNodeDeadlineHelp =>
      'Opsional. Jam sejak langkah memulai tujuan.';

  @override
  String goalNodeRange(int max) {
    return '1 sampai $max, atau kosong.';
  }

  @override
  String get goalNodeContract => 'Kontrak';

  @override
  String get goalNodeContractHelp =>
      'Arti selesai: kriteria yang diperiksa peninjau, dan perintah yang harus lulus.';

  @override
  String get nodeConfigObjective => 'Sasaran';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Langkah $step mengerjakan tujuan';
  }

  @override
  String get pipelineRunOpenGoal => 'Buka tujuan';

  @override
  String get pipelineRunHeldBudget =>
      'Run ini ditahan: sudah mencapai batas biayanya.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Run ini ditahan ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Terpakai $spent dari $cap. Naikkan batasnya dan run akan berlanjut.';
  }

  @override
  String get pipelineRunRaiseCap => 'Naikkan batas';

  @override
  String get pipelineRunRaiseCapTitle => 'Naikkan batas biaya run';

  @override
  String get pipelineRunCapRaised =>
      'Batas dinaikkan. Run akan berlanjut sebentar lagi.';

  @override
  String get goalLaunchChecks => 'Pemeriksaan';

  @override
  String get goalLaunchChecksHelp =>
      'Perintah yang harus lulus sebelum tujuan dapat selesai. Opsional.';

  @override
  String get goalLaunchFresh => 'Mulai setiap segmen dari awal';

  @override
  String get goalLaunchFreshHelp =>
      'Setiap run dimulai tanpa riwayat percakapan, hanya dari tujuan dan catatannya.';

  @override
  String get goalLaunchAssume =>
      'Jawab pertanyaannya sendiri saat tidak ada yang menjawab';

  @override
  String get goalLaunchAssumeHelp =>
      'Setelah 10 menit tanpa jawaban, agen menyatakan asumsinya dan melanjutkan, jika kondisi berhenti memperbolehkannya.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Dilanjutkan pada $time setelah batas penggunaan $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Dibatalkan pada $time. Tidak dilanjutkan setelah batas penggunaan $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Kedaluwarsa pada $time tanpa dilanjutkan setelah batas penggunaan $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Tidak dilanjutkan setelah batas penggunaan $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Perintah /$command ditolak.';
  }

  @override
  String get improvementRefusalQueued =>
      'Tinjauan percakapan ini sudah menunggu untuk dijalankan.';

  @override
  String get workRefusalWakeQueueFull =>
      'Sudah ada terlalu banyak pengingat yang menunggu di sini. Coba lagi setelah sebagian dijalankan.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person menaikkan batas pengeluaran run dari $oldCap menjadi $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Seseorang';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Perubahan skill $skill yang diterima tidak dapat diselesaikan, karena skill berubah sementara itu. Usulan dikembalikan.';
  }

  @override
  String get workFeedOpenImprovement => 'Buka perbaikan';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan ditahan di batas penggunaan',
      one: '1 pesan ditahan di batas penggunaan',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Pesan ini dikirim saat orang yang diwakili run melanjutkannya. Jika tidak dilanjutkan dalam 7 hari setelah reset, pesan ditahan untuk orang tersebut.';

  @override
  String get wakeKindRuleFolded =>
      'Peristiwa lain dari pantauan yang sama menggantikannya.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Menunggu hal yang disiapkannya · memeriksa lagi pada $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Masukkan paling banyak $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Batasnya sekarang $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Dijadwalkan';

  @override
  String get scheduleWakeReasonWatch => 'Pantauan';

  @override
  String get scheduleWakeReasonLimitReset => 'Setelah batas penggunaan';

  @override
  String get scheduleWakeStatePending => 'Menunggu';

  @override
  String get scheduleWakeStateHeld => 'Ditahan';

  @override
  String get scheduleWakeStateClaimed => 'Memulai';

  @override
  String get scheduleWakeStateDelivered => 'Terkirim';

  @override
  String get scheduleWakeStateSkipped => 'Dilewati';

  @override
  String get scheduleWakeStateExpired => 'Kedaluwarsa';

  @override
  String get scheduleWakeStateCancelled => 'Dibatalkan';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'exit $code';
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
  String get scheduleWakesNone => 'Belum ada pengingat.';

  @override
  String get scheduleWakesOlder => 'Tampilkan yang lebih lama';

  @override
  String get improvementCandidateStaged =>
      'Skill yang diusulkan disimpan sebagai revisi terpisah. Mengevaluasinya tidak mengubah skill yang aktif; skill berubah hanya saat usulan diterima.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Ia lanjut saat hal yang ditunggunya tiba, atau memeriksa lagi pada $time jika tidak ada yang tiba.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Pesan yang ditahan jeda batas penggunaan tidak dapat dikirim secara manual selama menunggu.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Pesan yang ditahan jeda batas penggunaan tidak dapat dikirim secara manual selama menunggu. Batas direset pada $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Batas akan diatur ulang pada $time. Pesan ini dikirim saat orang yang diwakili run melanjutkannya.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Dari $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Dari orang lain';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Hanya orang yang menulis pesan yang ditahan dapat mengirimnya.';

  @override
  String get steeringRefusalNotYours =>
      'Pesan yang ditahan ini milik orang lain. Hanya orang yang menulisnya yang dapat mengirimnya.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'Dalam $pairedRuns run berpasangan',
      one: 'Dalam 1 run berpasangan',
    );
    return '$_temp0, perubahan menyelesaikan $candidateSolved dan skill saat ini menyelesaikan $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugas memburuk dengan perubahan.',
      one: '1 tugas memburuk dengan perubahan.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugas lebih mahal dengan perubahan.',
      one: '1 tugas lebih mahal dengan perubahan.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count run mengalami error harness.',
      one: '1 run mengalami error harness.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'Evaluasi tidak dijalankan sampai selesai.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Berakhir $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person menjeda jadwal untuk agen percakapan ini.',
      'other': '$person menjeda jadwal untuk $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Hanya orang yang memulai run pipeline ini yang dapat menyetujui penyelesaian tujuan ini.';

  @override
  String get goalCardObjective => 'Sasaran';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent dari $cap, termasuk setiap jadwal dalam rantainya.';
  }

  @override
  String get ccLoading => 'Memuat';

  @override
  String get ccProgress => 'Progres';

  @override
  String get ccBreadcrumb => 'Jejak navigasi';

  @override
  String get ccDialog => 'Dialog';

  @override
  String get ccResize => 'Ubah ukuran';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (belum diverifikasi)';
  }

  @override
  String prRowSelect(String title) {
    return 'Pilih $title';
  }

  @override
  String get prTableSelectAll => 'Pilih semua pull request';

  @override
  String get generalSectionWakes => 'Pengingat';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pengingat',
      one: '1 pengingat',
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
      other: '$count temuan',
      one: '1 temuan',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bug',
      one: '1 bug',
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
  String get documentsRecent => 'Terbaru';

  @override
  String get documentsMine => 'Dokumen saya';

  @override
  String get documentsSharedWithMe => 'Dibagikan dengan saya';

  @override
  String get documentsRecentlyDeleted => 'Baru dihapus';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Dokumen baru';

  @override
  String get documentsNewCanvas => 'Kanvas baru';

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
  String get documentShare => 'Bagikan';

  @override
  String get documentShareMenu => 'Bagikan…';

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
  String get documentDelete => 'Hapus';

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
  String get documentEditorPreview => 'Pratinjau';

  @override
  String get documentSaving => 'Menyimpan…';

  @override
  String get documentSaved => 'Tersimpan';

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
  String get documentCanvasToolDraw => 'Gambar';

  @override
  String get documentCanvasToolEraser => 'Penghapus';

  @override
  String get documentCanvasToolArrow => 'Panah';

  @override
  String get documentCanvasToolText => 'Teks';

  @override
  String get documentCanvasToolRectangle => 'Persegi panjang';

  @override
  String get documentCanvasToolEllipse => 'Elips';

  @override
  String get documentCanvasToolDiamond => 'Belah ketupat';

  @override
  String get documentCanvasToolLine => 'Garis';

  @override
  String get documentCanvasToolLaser => 'Penunjuk laser';

  @override
  String get documentCanvasToolFill => 'Isian';

  @override
  String get documentCanvasToolEmbed => 'Sematkan';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name terlalu besar. Kanvas menerima file hingga $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengunggah $count file',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file diunggah',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent dari $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Menunggu';

  @override
  String get documentCanvasUploadPaused => 'Dijeda';

  @override
  String get documentCanvasUploadPause => 'Jeda unggahan';

  @override
  String get documentCanvasUploadResume => 'Lanjutkan unggahan';

  @override
  String get documentCanvasUploadCancel => 'Batalkan unggahan';

  @override
  String get documentCanvasToolLock =>
      'Biarkan alat tetap aktif setelah menggambar';

  @override
  String get documentCanvasMoreTools => 'Alat lainnya';

  @override
  String get documentCanvasMoreActions => 'Tindakan lainnya';

  @override
  String get documentCanvasStyle => 'Gaya';

  @override
  String get documentCanvasOrder => 'Urutan';

  @override
  String get documentCanvasBringToFront => 'Bawa ke depan';

  @override
  String get documentCanvasBringForward => 'Maju satu';

  @override
  String get documentCanvasSendBackward => 'Mundur satu';

  @override
  String get documentCanvasSendToBack => 'Kirim ke belakang';

  @override
  String get documentCanvasAlign => 'Rata';

  @override
  String get documentCanvasAlignLeft => 'Rata kiri';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Pusatkan horizontal';

  @override
  String get documentCanvasAlignRight => 'Rata kanan';

  @override
  String get documentCanvasAlignTop => 'Rata atas';

  @override
  String get documentCanvasAlignCenterVertical => 'Pusatkan vertikal';

  @override
  String get documentCanvasAlignBottom => 'Rata bawah';

  @override
  String get documentCanvasDistributeHorizontal => 'Distribusikan horizontal';

  @override
  String get documentCanvasDistributeVertical => 'Distribusikan vertikal';

  @override
  String get documentCanvasGroup => 'Kelompokkan';

  @override
  String get documentCanvasUngroup => 'Pisahkan kelompok';

  @override
  String get documentCanvasLink => 'Tautan';

  @override
  String get documentCanvasLock => 'Kunci';

  @override
  String get documentCanvasUnlock => 'Buka kunci';

  @override
  String get documentCanvasStrokeColor => 'Warna garis';

  @override
  String get documentCanvasBackgroundColor => 'Warna latar';

  @override
  String get documentCanvasColorTransparent => 'Transparan';

  @override
  String get documentCanvasOpacity => 'Opasitas';

  @override
  String get documentCanvasSolid => 'Padat';

  @override
  String get documentCanvasStrokeWidth => 'Tebal garis';

  @override
  String get documentCanvasWidthThin => 'Tipis';

  @override
  String get documentCanvasWidthMedium => 'Sedang';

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
  String get documentCanvasEdges => 'Sudut';

  @override
  String get documentCanvasSharp => 'Tajam';

  @override
  String get documentCanvasRound => 'Bulat';

  @override
  String get documentCanvasArrowType => 'Jenis panah';

  @override
  String get documentCanvasArrowSharpElbow => 'Siku tajam';

  @override
  String get documentCanvasArrowheadStart => 'Ujung panah awal';

  @override
  String get documentCanvasArrowheadEnd => 'Ujung panah akhir';

  @override
  String get documentCanvasArrowheadNone => 'Tidak ada';

  @override
  String get documentCanvasArrowheadBar => 'Batang';

  @override
  String get documentCanvasArrowheadDot => 'Titik';

  @override
  String get documentCanvasArrowheadTriangle => 'Segitiga';

  @override
  String get documentCanvasFont => 'Font';

  @override
  String get documentCanvasFontNormal => 'Normal';

  @override
  String get documentCanvasFontCode => 'Kode';

  @override
  String get documentCanvasFontSize => 'Ukuran font';

  @override
  String get documentCanvasSizeSmall => 'Kecil';

  @override
  String get documentCanvasSizeMedium => 'Sedang';

  @override
  String get documentCanvasSizeLarge => 'Besar';

  @override
  String get documentCanvasSizeExtraLarge => 'Sangat besar';

  @override
  String get documentCanvasTextAlign => 'Perataan teks';

  @override
  String get documentCanvasTextAlignCenter => 'Rata tengah';

  @override
  String get documentCanvasTextAlignMiddle => 'Rata tengah vertikal';

  @override
  String get documentCanvasLinkEdit => 'Edit tautan';

  @override
  String get documentCanvasFindHint => 'Cari di kanvas';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current dari $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Tidak ada hasil';

  @override
  String get documentCanvasFindPrevious => 'Hasil sebelumnya';

  @override
  String get documentCanvasFindNext => 'Hasil berikutnya';

  @override
  String get documentCanvasMinimap => 'Peta mini';

  @override
  String get documentCanvasMinimapShow => 'Tampilkan peta mini';

  @override
  String get documentCanvasMinimapHide => 'Sembunyikan peta mini';

  @override
  String get documentCanvasExitZenMode => 'Keluar dari mode zen';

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
  String get documentRoleViewer => 'Pembaca';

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
      'Dokumen ini berubah di tempat lain saat Anda sedang menyunting. Pilih versi yang ingin disimpan.';

  @override
  String get documentConflictKeepMine => 'Simpan versi saya';

  @override
  String get documentConflictLoadLatest => 'Muat versi terbaru';

  @override
  String get documentSaveFailed => 'Belum disimpan';

  @override
  String documentBlockHeading(int level) {
    return 'Judul $level';
  }

  @override
  String get documentBlockCallout => 'Kotak catatan';

  @override
  String get documentImagesFileType => 'Gambar';

  @override
  String get documentIconFileText => 'Dokumen';

  @override
  String get documentIconWorkflow => 'Alur';

  @override
  String get documentIconRocket => 'Peluncuran';

  @override
  String get documentIconLayers => 'Arsitektur';

  @override
  String get documentIconCode => 'Kode';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Komputasi';

  @override
  String get documentIconNetwork => 'Jaringan';

  @override
  String get documentIconBug => 'Bug';

  @override
  String get documentIconShield => 'Keamanan';

  @override
  String get documentIconKeyRound => 'Kunci';

  @override
  String get documentIconCompass => 'Peta jalan';

  @override
  String get documentIconBookMarked => 'Panduan';

  @override
  String get documentIconNotebookText => 'Catatan';

  @override
  String get documentIconLightbulb => 'Ide';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Agen';

  @override
  String get documentIconTarget => 'Sasaran';

  @override
  String get documentIconFlag => 'Tonggak';

  @override
  String get documentIconFlame => 'Tren';

  @override
  String get documentIconTrophy => 'Prestasi';

  @override
  String get documentIconUsers => 'Tim';

  @override
  String get documentIconFolder => 'Koleksi';

  @override
  String get documentIconGlobe => 'Publik';

  @override
  String get triggerEventReviewBecameStale => 'Tinjauan kedaluwarsa';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Commit baru membatalkan validitas tinjauan PR aktif.';

  @override
  String get reviewSeverityCritical => 'Kritis';

  @override
  String get reviewSeverityMajor => 'Besar';

  @override
  String get reviewSeverityMinor => 'Kecil';

  @override
  String get reviewSeverityTrivial => 'Ringan';

  @override
  String get reviewSeverityInfo => 'Info';

  @override
  String get reviewVerdictShip => 'Setujui';

  @override
  String get reviewVerdictHold => 'Tahan';

  @override
  String get reviewVerdictBlock => 'Blokir';

  @override
  String get reviewSuggestedChange => 'Perubahan yang disarankan';

  @override
  String get reviewFilters => 'Filter';

  @override
  String get reviewClearFilters => 'Hapus';

  @override
  String get reviewFindingReply => 'Balas';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Fitur yang bisa dicoba sebelum selesai. Setiap fitur menjelaskan apa yang terjadi pada pekerjaan Anda saat fitur itu dimatikan.';

  @override
  String get settingsLabsEmptyTitle => 'Belum ada yang bisa dicoba';

  @override
  String get settingsLabsEmptyDescription =>
      'Fitur yang masih diuji akan muncul di sini dengan sakelarnya sendiri. Semua yang ada di versi ini sudah aktif untuk semua orang.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Pemeliharaan';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnostik dan privasi, cadangan, serta build yang dijalankan server ini.';

  @override
  String settingsChangedCount(int count) {
    return '$count diubah';
  }

  @override
  String get settingsRestoreDeviceDefaults => 'Pulihkan default perangkat';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Pulihkan default perangkat?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Pulihkan default';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Semua pengaturan di sini sudah berada di nilai default.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandboxing kembali aktif dengan backend yang dipilih otomatis, komputer tetap terjaga saat agen berjalan, dan logging dimatikan. Pelaporan crash dan berbagi diff tetap sesuai pengaturan Anda. Hanya perangkat ini yang berubah.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Ikon tray kembali ditampilkan, menutup jendela membuat aplikasi tetap berjalan, dan peluncuran saat login membuka jendela. Apakah aplikasi terbuka saat login tidak berubah. Hanya perangkat ini yang berubah.';

  @override
  String get settingsDesktopAppOnly => 'Tersedia di aplikasi desktop.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Pasang libmpv di komputer ini lalu mulai ulang aplikasi untuk memilih tempat suara diputar.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Browser menjalankan versi yang disajikan situs ini, jadi pembaruan datang saat situs diperbarui.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Pemblokiran konten bekerja di pembaca bawaan aplikasi desktop.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Pembaca bawaan tidak tersedia di sini. Artikel dibuka di browser Anda.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Aktifkan pemblokiran iklan dan pelacak untuk menggunakan daftar filter.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Aktifkan pemblokiran iklan dan pelacak untuk memilih situs tepercaya.';

  @override
  String get notificationsOffSoundReason =>
      'Aktifkan notifikasi untuk memilih suara.';

  @override
  String get notificationsOffScheduleReason =>
      'Aktifkan notifikasi untuk mengatur kapan notifikasi datang.';

  @override
  String get notificationsOffEventsReason =>
      'Aktifkan notifikasi untuk memilih peristiwa yang memberi tahu Anda.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted dari $total dibisukan';
  }

  @override
  String get notificationsQuietHoursWindow => 'Jam';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Mulai dan selesai, dalam format 24 jam.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Hanya admin workspace yang bisa mengundang anggota.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Tambahkan akun kedua untuk mengatur rotasi.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Aktifkan sandboxing untuk memilih backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request siap ditinjau';

  @override
  String get settingsPreviewSampleBody =>
      'Dua agen selesai dengan perubahannya dan semua pemeriksaan lolos.';

  @override
  String get settingsPreviewSampleCaption => 'Menunggu satu peninjau';

  @override
  String get settingsSearchHint => 'Cari pengaturan';

  @override
  String settingsSearchNoResults(String query) {
    return 'Tidak ada pengaturan yang cocok dengan “$query”.';
  }

  @override
  String get settingsSearchClear => 'Hapus pencarian';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Commit yang di-stage';

  @override
  String get scmMenuCommitAll => 'Commit semua';

  @override
  String get scmMenuUndoLastCommit => 'Batalkan commit terakhir';

  @override
  String get scmMenuAmend => 'Amend';

  @override
  String get scmMenuAmendStaged => 'Amend yang di-stage';

  @override
  String get scmMenuAmendAll => 'Amend semua';

  @override
  String get scmMenuCopyPatch => 'Salin sebagai patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Sinkronkan';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Cabang';

  @override
  String get scmMenuMerge => 'Merge…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Buat…';

  @override
  String get scmMenuRename => 'Ganti nama…';

  @override
  String get scmMenuDelete => 'Hapus…';

  @override
  String get scmMenuDeleteRemote => 'Hapus di remote…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (sertakan yang belum dilacak)';

  @override
  String get scmMenuStashStaged => 'Stash yang di-stage';

  @override
  String get scmMenuStashApplyLatest => 'Terapkan yang terbaru';

  @override
  String get scmMenuStashApply => 'Terapkan…';

  @override
  String get scmMenuStashPopLatest => 'Pop yang terbaru';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Hapus…';

  @override
  String get scmMenuStashDropAll => 'Hapus semua…';

  @override
  String get scmPickMergeBranch => 'Pilih cabang untuk di-merge';

  @override
  String get scmPickRebaseBranch => 'Pilih cabang tujuan rebase';

  @override
  String get scmRenameBranchTitle => 'Ganti nama cabang';

  @override
  String get scmPickDeleteBranch => 'Pilih cabang untuk dihapus';

  @override
  String get scmPickDeleteRemoteBranch => 'Pilih cabang remote untuk dihapus';

  @override
  String get scmCreateTagTitle => 'Buat tag';

  @override
  String get scmTagName => 'Nama tag';

  @override
  String get scmTagMessage => 'Pesan (opsional)';

  @override
  String get scmPickDeleteTag => 'Pilih tag untuk dihapus';

  @override
  String get scmPickDeleteRemoteTag => 'Pilih tag yang akan dihapus di remote';

  @override
  String get scmPickStashApply => 'Pilih stash untuk diterapkan';

  @override
  String get scmPickStashPop => 'Pilih stash untuk di-pop';

  @override
  String get scmPickStashDrop => 'Pilih stash untuk dihapus';

  @override
  String get scmNoStashes => 'Tidak ada stash';

  @override
  String get scmNothingToPick => 'Tidak ada yang bisa dipilih';

  @override
  String get scmDeleteUnmergedTitle => 'Hapus cabang yang belum di-merge?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ memiliki commit yang tidak ada di cabang lain. Menghapusnya akan menghilangkan commit tersebut.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Hapus cabang di remote?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ dihapus dari remote untuk semua orang.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Hapus tag di remote?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ dihapus dari remote untuk semua orang.';
  }

  @override
  String get scmDropStashTitle => 'Hapus stash?';

  @override
  String get scmDropStashBody => 'Perubahan di stash ini akan hilang.';

  @override
  String get scmDropAllStashesTitle => 'Hapus semua stash?';

  @override
  String get scmDropAllStashesBody =>
      'Perubahan di setiap stash pada checkout ini akan hilang.';

  @override
  String get scmDrop => 'Hapus';

  @override
  String get scmPulled => 'Pull selesai';

  @override
  String get scmUpToDate => 'Sudah yang terbaru';

  @override
  String get scmPullFailed => 'Pull gagal';

  @override
  String get scmFetched => 'Fetch selesai';

  @override
  String get scmCommitUndone => 'Commit terakhir dibatalkan';

  @override
  String scmMerged(String ref) {
    return 'Di-merge ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Di-rebase ke ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Diganti namanya menjadi ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return '⁨$branch⁩ dihapus';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return '⁨$branch⁩ dihapus di remote';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Tag ⁨$tag⁩ dibuat';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ dihapus';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ dihapus di remote';
  }

  @override
  String get scmStashed => 'Di-stash';

  @override
  String get scmStashApplied => 'Stash diterapkan';

  @override
  String get scmStashDropped => 'Stash dihapus';

  @override
  String get scmStashesDropped => 'Semua stash dihapus';

  @override
  String get scmStashConflict =>
      'Diterapkan dengan konflik. Selesaikan konfliknya di file. Stash tetap disimpan.';

  @override
  String get scmCommitMessageNeeded => 'Masukkan pesan commit terlebih dahulu';

  @override
  String get scmNoPatch => 'Tidak ada perubahan untuk disalin';

  @override
  String get scmActionFailed => 'Git tidak dapat melakukan itu';

  @override
  String get scmRefusalNoWorktree =>
      'Ruang ini tidak memiliki checkout repositori';

  @override
  String get scmRefusalDetached => 'Checkout cabang terlebih dahulu';

  @override
  String get scmRefusalInvalidName => 'Nama itu tidak valid';

  @override
  String get scmRefusalUnknownRef => 'Sudah tidak ada';

  @override
  String get scmRefusalExists => 'Nama itu sudah dipakai';

  @override
  String get scmRefusalDirty => 'Commit atau buang perubahan terlebih dahulu';

  @override
  String get scmRefusalConflict =>
      'Akan terjadi konflik, jadi tidak ada yang diubah';

  @override
  String get scmRefusalNothingToUndo =>
      'Tidak ada commit sebelumnya untuk dikembalikan';

  @override
  String get scmRefusalCurrentBranch => 'Pindah ke cabang lain terlebih dahulu';

  @override
  String get scmRefusalNotMerged =>
      'Cabang memiliki commit yang belum di-merge';

  @override
  String get scmRefusalDefaultBranch =>
      'Cabang default tidak dapat dihapus di sini';

  @override
  String get scmRefusalStackLayer => 'Cabang ini adalah bagian dari stack';

  @override
  String get scmRefusalNothingToStash => 'Tidak ada perubahan untuk di-stash';

  @override
  String get scmRefusalSharedStash => 'Stash tidak tersedia di checkout ini';

  @override
  String get scmRefusalTooLarge => 'Perubahannya terlalu besar untuk disalin';
}
