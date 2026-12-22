// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return '今は送信できませんでした: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      '回答は届きませんでした。すでに回答済みか、エージェントが待機を終了した可能性があります。';

  @override
  String get succeeded => '成功';

  @override
  String agentRunRetryLabel(int number, String time) {
    return '再試行 #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return '開始中 · $time';
  }

  @override
  String get agentActivityFollowingLive => 'ライブのアクティビティを追跡中';

  @override
  String get agentActivityJumpToLatest => '最新へジャンプ';

  @override
  String get agentActivityLoadFailed => 'この実行のアクティビティを読み込めませんでした';

  @override
  String get agentActivityNotRecorded => 'この実行のアクティビティは記録されていません';

  @override
  String get agentActivityNotRecordedHint =>
      'アクティビティの記録が有効になる前に終了した実行には、タイムラインがありません。';

  @override
  String get agentActivityRunUnavailable => 'この実行は利用できなくなりました';

  @override
  String agentActivitySubagentOf(String agent) {
    return '$agent のサブエージェント';
  }

  @override
  String get agentActivityUnsupported => '接続中のサーバーではアクティビティの記録を利用できません';

  @override
  String get agentActivityUnsupportedHint => '最新のサーバービルドを反映するため、アプリを再起動してください。';

  @override
  String get agentActivityUnsupportedHintRemote =>
      '接続先のサーバーを更新し、cc_serverプロセスを再起動してください。';

  @override
  String get agentActivityWaiting => 'アクティビティを待機中…';

  @override
  String get created => '作成';

  @override
  String dictationStart(String shortcut) {
    return '音声入力を開始（$shortcut）';
  }

  @override
  String dictationStop(String shortcut) {
    return '音声入力を停止（$shortcut）';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return '長押しで話す（$shortcut）';
  }

  @override
  String get dictationReleaseToStop => '離すと停止';

  @override
  String get dictationFinalizing => '確定中…';

  @override
  String get dictationListening => '聞き取り中…';

  @override
  String get dictationUnavailable =>
      '音声入力には、サーバーホスト上の音声モデルが必要です。音声設定でセットアップしてください。';

  @override
  String get dictationFailedToStart => '音声入力を開始できませんでした';

  @override
  String get dictationHoldToTalkTitle => '長押しで話す';

  @override
  String get dictationHoldToTalkDescription =>
      'マイクボタンまたはショートカットを押し続けて音声入力し、離すと停止します。オフのときは、一度押して開始し、もう一度押して停止します。';

  @override
  String get focusConversation => '会話にフォーカス';

  @override
  String get ideAgentActivity => 'エージェントのアクティビティ';

  @override
  String get keybindingPushToTalk => 'プッシュトゥトーク';

  @override
  String get agentPermissions => 'エージェントの権限';

  @override
  String get agentPermissionsSettingsDescription =>
      'エージェントが自分の判断で行えること、事前に確認が必要なこと、決して行えないことを、ワークスペースまたはスペースごとに決めます。';

  @override
  String get agentPermissionsMatrixDescription =>
      '効果の種類ごとに判定を設定します。ルールは上位へ継承されます。スペースはワークスペースより、ワークスペースはモードのプリセットより優先されます。最も具体的なルールが適用されます。';

  @override
  String get guardrailLoading => 'ルールを読み込み中…';

  @override
  String get guardrailRulesLoadFailed => '権限ルールを読み込めませんでした。';

  @override
  String get guardrailScopeWorkspace => 'ワークスペース';

  @override
  String get guardrailScopeSpace => 'スペース';

  @override
  String get guardrailSelectSpace => 'スペースを選択';

  @override
  String get guardrailNoSpaces => 'このワークスペースにはまだスペースがありません。';

  @override
  String get guardrailClassFileDelete => 'ファイルを削除';

  @override
  String get guardrailClassFileWriteOutsideWorktree => 'ワークツリー外への書き込み';

  @override
  String get guardrailClassGitCommit => 'コミットを作成';

  @override
  String get guardrailClassGitPush => 'リモートへプッシュ';

  @override
  String get guardrailClassPrCreate => 'プルリクエストを作成';

  @override
  String get guardrailClassPrPublish => 'プルリクエストの更新またはマージ';

  @override
  String get guardrailClassVendorSyncWrite => '外部トラッカーへの書き込み';

  @override
  String get guardrailClassNetworkEgress => 'ネットワークにアクセス';

  @override
  String get guardrailClassSecretAccess => 'シークレットを読み取る';

  @override
  String get guardrailClassPackageInstall => 'パッケージをインストール';

  @override
  String get guardrailClassProcessSpawn => 'プロセスを実行';

  @override
  String get guardrailClassWorkspaceMutation => 'ワークスペース構造の変更';

  @override
  String get guardrailClassEnclosureControl => 'エンクロージャー（リグ）を操作';

  @override
  String get navRigs => 'リグ';

  @override
  String get rigsUnsupportedServer =>
      'このサーバーでは rig サーフェスをホストできません。使用するマシンのホスト要件を確認してください。';

  @override
  String get rigSurfaceComputer => 'コンピュータ';

  @override
  String get rigSurfaceBrowser => 'ブラウザ';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'iOSシミュレータ';

  @override
  String get rigSurfaceAppWindow => 'アプリウィンドウ';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return '使い捨ての $engine で、マシンから隔離されています。別のエンジンを開くと、同じページを並べて比較できます。';
  }

  @override
  String get rigPhaseReady => '準備完了';

  @override
  String get rigPhaseStarting => '起動中';

  @override
  String get rigPhaseParked => 'パーク中';

  @override
  String get rigPhaseClosing => '終了中';

  @override
  String get rigPhaseClosed => '終了';

  @override
  String get rigPhaseFailed => '失敗';

  @override
  String get rigPhaseUnknown => '不明';

  @override
  String get rigNotAccelerated => 'エミュレーション';

  @override
  String get rigAudioListen => 'マシンの音声を聞く';

  @override
  String get rigAudioMute => 'マシンをミュート';

  @override
  String get rigYouHaveControl => '操作できます';

  @override
  String get rigBackendAvailable => '利用可能';

  @override
  String get rigBackendUnavailable => '利用不可';

  @override
  String get rigEgressNotEnforced =>
      'このバックエンドではネットワークは隔離されていません。接続はバックエンド側で管理されます。';

  @override
  String get rigStartMachine => 'マシンを起動';

  @override
  String get rigStartHint =>
      'この会話でエージェントと共有する使い捨ての VM を起動します。終了すると破棄され、中身はコンピュータに影響しません。';

  @override
  String get rigStartAndroidHint =>
      'サーバーですでに実行中の Android エミュレーターに接続します。ネットワークアクセスは隔離されません。';

  @override
  String get rigStartIosHint =>
      'macOS サーバー上に使い捨ての iOS Simulator を作成します。テスト環境を閉じると削除されます。ネットワークアクセスは隔離されません。';

  @override
  String get rigTechnicalDetails => '技術的な詳細';

  @override
  String get rigStopMachine => 'マシンを停止';

  @override
  String get rigHomeButton => 'ホーム';

  @override
  String get rigRotateClockwise => '右に回転';

  @override
  String get rigRotateCounterclockwise => '左に回転';

  @override
  String get rigTakeScreenshot => 'スクリーンショットを撮る';

  @override
  String get rigScreenshotSaved => 'スクリーンショットを保存しました';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'スクリーンショットを保存できませんでした: $error';
  }

  @override
  String get rigSurfaceUnavailable => 'このサーバーではこの種類のマシンをホストできません。';

  @override
  String get rigTabNeedsConversation =>
      '先に会話を開いてください。マシンは会話に紐づくため、エージェントと同じ画面を見られます。';

  @override
  String get ideMenuSectionTools => 'ツール';

  @override
  String get ideMenuSectionMachines => 'マシン';

  @override
  String get ideMenuSectionReopen => '再度開く';

  @override
  String get ideMenuSearchHint => '検索';

  @override
  String get ideMenuNoMatches => '一致なし';

  @override
  String get rigMenuComputer => 'コンピュータ';

  @override
  String get rigMenuBrowser => 'ブラウザ';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'iOSシミュレータ';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return '$name を閉じますか？';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'マシンはバックグラウンドで実行を続けます。サイドバーからいつでも再度開けます。今すぐメモリを解放するには、シャットダウンしてください。';

  @override
  String get ideCloseKeepBodyShell =>
      'コマンドはバックグラウンドで実行を続けます。サイドバーからいつでもシェルを再度開けます。今すぐ処理を止めるには、シェルを終了してください。';

  @override
  String get ideCloseKeepBodyAgent =>
      'エージェントはバックグラウンドで作業を続けます。サイドバーからいつでも会話を再度開けます。今すぐ実行を終えるには、停止してください。';

  @override
  String get ideCloseKeepRunning => '実行を続ける';

  @override
  String get ideCloseShutDownMachine => 'シャットダウン';

  @override
  String get ideCloseEndShell => 'シェルを終了';

  @override
  String get ideCloseStopAgent => 'エージェントを停止';

  @override
  String get rigsSettingsSubtitle => 'このサーバーが起動できるもの、必要なベースイメージ、現在実行中のマシン';

  @override
  String get rigsCapabilitiesTitle => 'このサーバー';

  @override
  String get rigInstallIosAutomation => 'iOS 自動化ブリッジをインストール';

  @override
  String get rigInstallingIosAutomation => 'iOS 自動化ブリッジをインストールしています…';

  @override
  String get rigIosAutomationInstalled => 'iOS 自動化ブリッジがインストールされました';

  @override
  String get rigsImagesTitle => 'ベースイメージ';

  @override
  String get rigsImagesHint =>
      '各リグはこれらの読み取り専用イメージのいずれかから起動します。セッションの書き込みは使い捨てのオーバーレイに行われるため、あるリグが次のリグの起動元を変えることはありません。';

  @override
  String get rigsRunningTitle => '実行中';

  @override
  String get rigsNoneRunning => '実行中のマシンはありません。';

  @override
  String get rigsCustomImagesTitle => 'カスタムイメージ（このワークスペース）';

  @override
  String get rigsCustomImagesHint =>
      'Terminal (VM) または Browser (VM) に独自のイメージを指定できます。プロジェクトに必要なツールでデフォルトを拡張するか、レジストリの互換イメージを使います。新しいマシンはそれを使い、実行中のマシンは現在のイメージのままです。イメージに必要なものはリグのガイドをご覧ください。';

  @override
  String get rigsCustomTerminalImageLabel => 'ターミナル（VM）イメージ';

  @override
  String get rigsCustomBrowserImageLabel => 'ブラウザ（VM）イメージ';

  @override
  String get rigsCustomImagePlaceholder =>
      '例: ghcr.io/acme/dev-shell:1.2 — 空欄でデフォルト';

  @override
  String get rigsCustomImageInvalid =>
      'repo/name:tag のようなレジストリ参照を入力してください。ローカルパスやアーカイブは使えません。';

  @override
  String get rigsCustomImageSaved =>
      '保存しました。新しいマシンはこのイメージで起動します。実行中のマシンは現在のイメージのままです。';

  @override
  String get rigsEgressTitle => 'ブラウザのエグレス（このワークスペース）';

  @override
  String get rigsEgressHint =>
      '隔離されたブラウザが追加で到達できるホストです。1行に1つ、完全一致のホスト（api.example.com）またはそのサブドメイン用のワイルドカード（*.example.com）を指定します。プロダクトのサイトはいずれの場合も許可されたままです。新しいマシンにこの一覧が適用されます。実行中のマシンは起動時の設定のままです。';

  @override
  String rigsEgressInvalid(String host) {
    return '「$host」は有効なホストの指定ではありません。';
  }

  @override
  String get rigsEgressSaved =>
      '保存しました。新しいブラウザマシンはこれらのホストを許可します。実行中のマシンは現在の設定のままです。';

  @override
  String get rigImageInstalled => 'インストール済み';

  @override
  String get rigImageNotDownloaded => '未ダウンロード';

  @override
  String get rigImageNotPublished => '未公開';

  @override
  String get rigImageNotPublishedHint =>
      'まだイメージが公開されていないため、ダウンロードするものがありません。対応するディスクイメージをインポートすると有効になります。';

  @override
  String get rigImageDownload => 'ダウンロード';

  @override
  String get rigImageDownloading => 'ダウンロード中…';

  @override
  String get rigImageImport => 'インポート';

  @override
  String get rigImageImportMessage =>
      'サーバーのファイルシステム上にある qcow2 ディスクイメージのパスです。イメージストアにコピーされるため、元のファイルはその後移動できます。';

  @override
  String get rigConnectingStream => 'リグに接続しています';

  @override
  String get rigStreamNotAllowed => 'このリグにアクセスする権限がありません。';

  @override
  String get rigStreamNotRunning => 'このリグはすでに実行されていません。';

  @override
  String get rigStreamNeedsFfmpeg =>
      'ライブビューにはこのホストに ffmpeg が必要です。ffmpeg をインストールしてタブを開き直してください。';

  @override
  String get rigStreamNeedsScreenCapture =>
      'ライブビューには画面収録が必要です。システム設定で Control Center に許可してから、タブを開き直してください。';

  @override
  String get rigStreamEnded => 'ライブビューが終了しました。';

  @override
  String get rigStreamFailed => 'ライブビューを開けませんでした。';

  @override
  String get rigStreamDisconnected => 'サーバーに接続していません。';

  @override
  String rigDropSendingOne(String name) {
    return '「$name」をマシンにコピーしています…';
  }

  @override
  String rigDropSendingMany(int count) {
    return '$count 件のファイルをマシンにコピーしています…';
  }

  @override
  String get rigTerminalDropSending => 'マシンにコピーしています…';

  @override
  String get rigTerminalPasteImage => '貼り付けた画像をマシンに保存しました';

  @override
  String get rigPortsTitle => '転送ポート';

  @override
  String get rigPortsTooltip => 'このマシン内で開いているポート';

  @override
  String get rigPortsEmpty =>
      'まだリッスンしているものはありません。ターミナルでサーバーを起動してください。ポート 3000 の開発サーバーなどはここに表示されます。';

  @override
  String get rigPortsAdd => 'ポートを追加';

  @override
  String get rigPortsAddHint => '転送するゲストのポート（例: 3000）';

  @override
  String get rigPortsAutoForward => 'ポートを自動転送';

  @override
  String get rigPortsCopyUrl => 'ローカル URL をコピー';

  @override
  String rigPortsCopiedUrl(String url) {
    return '$url をコピーしました';
  }

  @override
  String get rigPortsStopForward => '転送を停止';

  @override
  String get rigPortsExposeLan => 'ローカルネットワークで共有';

  @override
  String get rigPortsLanPrivate => 'ローカルのみ';

  @override
  String get rigPortsLanShared => 'ネットワーク上';

  @override
  String get rigPortsSetDomain => 'ブラウザのドメインを設定（.test）';

  @override
  String get rigPortsDomainHint =>
      'ブラウザ（VM）用のドメインです。例: myapp.test — そちらからアクセスでき、ホスト側では使えません';

  @override
  String get rigPortsProcessUnknown => '不明なプロセス';

  @override
  String get rigPortsInactive => '未リッスン';

  @override
  String get rigPortsTooltipHost => 'このターミナルで開いているポート';

  @override
  String get rigPortsEmptyHost => 'このターミナルではまだ何も待ち受けていません。サーバーを起動するとここに表示されます。';

  @override
  String get rigPortsAddHintHost => '割り当てるポート（例: 5173）';

  @override
  String get rigPortsLocalPortHint => 'ローカルポート（任意）';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port（ブラウザ VM）';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'ブラウザ（VM）未接続';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port（Android）';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android 未接続';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ダウンロード待ちのベースイメージが $count 件あります',
      one: 'ダウンロード待ちのベースイメージが 1 件あります',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => '許可';

  @override
  String get guardrailDecisionPrompt => '先に確認';

  @override
  String get guardrailDecisionDeny => '拒否';

  @override
  String get guardrailSourceThisScope => 'このスコープ';

  @override
  String get guardrailSourceDefault => '組み込みのデフォルト';

  @override
  String get guardrailSourcePreset => 'モードプリセット';

  @override
  String get guardrailSourceInherited => '継承';

  @override
  String get guardrailClearToInherited => '継承に戻す';

  @override
  String get guardrailWhatIf => 'もしも？';

  @override
  String get guardrailWhatIfDescription =>
      '現在のルールがアクションをどのように判定するかを、エージェントと同じロジックで確認できます。';

  @override
  String get guardrailProbeActionLabel => 'アクション';

  @override
  String get guardrailProbeCommandLabel => 'コマンド（任意）';

  @override
  String get guardrailProbeCommandHint => '例: git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'スペース（任意）';

  @override
  String get guardrailProbeNone => 'なし';

  @override
  String get guardrailProbeModeLabel => 'モード';

  @override
  String get guardrailProbeResult => '結果';

  @override
  String get guardrailProbeSource => 'ソース:';

  @override
  String get guardrailAdapterHarness => '内蔵ハーネス';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'コスト';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount 委任分';
  }

  @override
  String get obsStatDuration => '所要時間';

  @override
  String get obsStatTokens => 'トークン';

  @override
  String get obsStatTools => 'ツール';

  @override
  String get openAgentActivity => 'アクティビティを開く';

  @override
  String get navCalendar => 'カレンダー';

  @override
  String get serverConnection => 'サーバー接続';

  @override
  String get serverModeLocal => 'このアプリで実行';

  @override
  String get serverModeLocalDescription =>
      'Control Center がこのマシン上でサーバーを起動し、データはローカルで管理します。';

  @override
  String get serverRemoteUrl => 'サーバー URL';

  @override
  String get serverRemoteDeviceId => 'デバイス ID';

  @override
  String get serverRemotePairingKey => 'ペアリングキー';

  @override
  String get serverRemotePairingKeyHint => 'リモートサーバーのペアリングキーを貼り付けてください';

  @override
  String get serverSetupInviteCode => '招待コード';

  @override
  String get serverSetupInviteCodeHint =>
      'ワンタイムの招待コードを貼り付けてください（空欄の場合はペアリングキーを使用します）';

  @override
  String get serverDiscoveryTooltip => 'ネットワーク上のサーバーを探す';

  @override
  String get serverDiscoveryTitle => 'ネットワーク上のサーバー';

  @override
  String get serverDiscoverySearching => 'サーバーを検索しています…';

  @override
  String get serverDiscoveryEmpty =>
      'サーバーが見つかりませんでした。サーバーが起動していて、このデバイスから接続できることを確認してから、もう一度検索してください。';

  @override
  String get serverDiscoveryRefresh => '再検索';

  @override
  String get serverListActive => '使用中';

  @override
  String get serverListSwitch => '切り替え';

  @override
  String get serverListAddTitle => 'サーバーを追加';

  @override
  String get serverListRemoveActiveHint => 'このサーバーを削除する前に、別のサーバーに切り替えてください。';

  @override
  String get serverSwitchFailedTitle => 'サーバーを切り替えられませんでした';

  @override
  String get serverListInsecureBadge => '安全でない';

  @override
  String get connectionPathLocal => 'ローカル';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'シャットダウン中';

  @override
  String get shutdownSubtitle => 'ローカルサーバーを閉じています';

  @override
  String get shutdownServiceApprovals => '承認';

  @override
  String get shutdownServiceBackgroundJobs => 'バックグラウンドジョブ';

  @override
  String get shutdownServiceScheduler => 'ジョブスケジューラー';

  @override
  String get shutdownServiceCalendar => 'カレンダー同期';

  @override
  String get shutdownServiceWeather => '天気';

  @override
  String get shutdownServiceSoundscape => 'サウンドスケープ';

  @override
  String get shutdownServiceMeetings => 'ミーティング';

  @override
  String get shutdownServiceVoiceModels => '音声モデル';

  @override
  String get shutdownServiceNetworking => 'ネットワーキング';

  @override
  String get shutdownServicePresence => 'プレゼンス';

  @override
  String get shutdownServiceDataSync => 'データ同期';

  @override
  String get shutdownServiceDeviceRelay => 'デバイスリレー';

  @override
  String get shutdownServiceMcpConnections => 'MCP接続';

  @override
  String get shutdownServiceCodeEditors => 'コードエディター';

  @override
  String get serverSharingTitle => 'このサーバーを共有';

  @override
  String get serverSharingDescription =>
      'ほかのデバイスからこのサーバーにアクセスできるようにします。下記のトンネルをオンにしない限り、外部には公開されません。ペアリング招待にはサーバーの現在のアドレスが自動で埋め込まれます。ワークスペースの設定で作成してください。';

  @override
  String get serverSharingUnavailable => 'このサーバーでは共有の設定を利用できません。';

  @override
  String get serverSharingMdnsLabel => 'LAN検出';

  @override
  String get serverSharingMdnsOn => 'ローカルネットワークでこのサーバーをアドバタイズしています（mDNS）';

  @override
  String get serverSharingMdnsOff => 'ローカルネットワークではアドバタイズしていません（mDNS）';

  @override
  String get serverSharingTunnelLabel => 'トンネル';

  @override
  String get serverSharingTunnelHelper =>
      'トンネルをオンにすると、インターネットからこのサーバーにアクセスできるようになります。公開は任意で、既定ではオフです。';

  @override
  String get serverSharingProviderOff => 'オフ';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => '公開URL';

  @override
  String get serverSharingTunnelStarting => 'トンネルを開始しています…';

  @override
  String serverSharingTunnelError(String error) {
    return 'トンネルエラー: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl => 'トンネルは稼働しています。設定したDNSホスト名でアクセスできます。';

  @override
  String get serverSharingRelayLabel => 'リレー';

  @override
  String serverSharingRelayUsage(String amount) {
    return '今月のリレー使用量: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'アクティブなリレーセッション: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => '共有を更新できませんでした';

  @override
  String get pairNewClient => '新しいクライアントをペアリング';

  @override
  String get pairClientNameHint => 'このクライアントの名前（例: 仕事用ノートPC）';

  @override
  String get pairClientTypeWeb => 'Webブラウザー';

  @override
  String get pairClientTypeDesktop => 'デスクトップアプリ';

  @override
  String get pairClientTypePhone => 'スマホ';

  @override
  String get pairAction => 'ペアリング';

  @override
  String get revoke => '取り消し';

  @override
  String get pairCredentialsIntro => 'これらの情報で新しいクライアントを接続するか、その中でリンクを開いてください。';

  @override
  String get pairLinkLabel => 'リンク';

  @override
  String get pairScanQr => 'スマホのカメラでこのQRコードを読み取るとペアリングできます。';

  @override
  String get pairServerUnreachableTitle => '到達できません';

  @override
  String get pairServerUnreachable =>
      '他のデバイスからこのサーバーに直接到達できないため、新しいクライアントは接続できません。さらにクライアントをペアリングするには、サーバーの公開URLを設定してください。';

  @override
  String get serverSetupRunLocal => 'このアプリ内で実行';

  @override
  String get serverSetupConnect => '接続';

  @override
  String get serverSetupInvalidUrl => '有効な ws:// または wss:// のサーバーURLを入力してください。';

  @override
  String get serverSetupCouldNotConnect => '接続できませんでした';

  @override
  String get serverSetupErrorUnreachable =>
      'サーバーに到達できませんでした。起動していることと、このデバイスから到達できること（同一ネットワークまたはリレー）を確認してください。';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'サーバーの識別情報が、このデバイスに保存されているものと一致しません。サーバーを再インストールまたはリセットした場合は、保存済みのサーバーを削除して、再度ペアリングしてください。';

  @override
  String get serverSetupErrorAuthRejected =>
      'サーバーがこのデバイスを拒否しました。ペアリングキーとデバイスIDが、サーバーが発行したものと一致するか確認してください。';

  @override
  String get serverSetupErrorInviteRejected =>
      'その招待コードは無効か、有効期限が切れています。新しいコードを発行してもらってください。';

  @override
  String get serverSetupErrorGeneric => '接続中に問題が発生しました。詳細は下の技術情報を展開してください。';

  @override
  String get serverSetupErrorDetails => '技術情報';

  @override
  String get serverActivityTitle => 'サーバーの動作状況';

  @override
  String get serverActivityStarting => 'ローカルサーバーを起動しています…';

  @override
  String get serverActivityConnecting => 'サーバーに接続しています…';

  @override
  String get serverActivityStartFailed => 'サーバーを起動できませんでした';

  @override
  String get serverActivityDownloadFailed => 'ダウンロードに失敗しました';

  @override
  String get serverActivityStatusUnavailable => 'モデルの状態を読み取れませんでした';

  @override
  String get serverActivityPreparingModel => 'モデルを準備しています…';

  @override
  String get serverActivityPortInUse =>
      'サーバーのポートはすでに使用されています。別のプロセスを停止するか、サーバーで別のポートを選択してください。';

  @override
  String get serverActivityStartFailedHint => '技術情報を確認してから、サーバー設定でもう一度お試しください。';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count件',
      one: '他1件',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の予定',
      one: '1件の予定',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => '終日の予定を折りたたむ';

  @override
  String get calendarExpandAllDay => '終日の予定を展開';

  @override
  String get calendarViewMonth => '月';

  @override
  String get calendarViewWeek => '週';

  @override
  String get calendarViewAgenda => '予定一覧';

  @override
  String get calendarConnectGoogle => 'Googleカレンダーを接続';

  @override
  String get calendarConnectDescription =>
      'Googleカレンダーを同期すると、予定がここに表示され、会議開始前に通知を受け取れます。';

  @override
  String get calendarDisconnect => '切断';

  @override
  String get calendarReconnect => '再接続';

  @override
  String get calendarEmptyNoEvents => 'この範囲に予定はありません';

  @override
  String get calendarJoinMeet => '会議に参加';

  @override
  String get calendarJoinAndRecord => '参加して録音';

  @override
  String get calendarRecordFailed => '録音を開始できませんでした';

  @override
  String get calendarFromCalendar => 'カレンダーから';

  @override
  String get calendarLinkedMeeting => 'リンク済みの会議';

  @override
  String get calendarToday => '今日';

  @override
  String get calendarAllDay => '終日';

  @override
  String calendarWeekNumber(int number) {
    return '第$number週';
  }

  @override
  String get calendarPreviousPeriod => '前へ';

  @override
  String get calendarNextPeriod => '次へ';

  @override
  String calendarLastSynced(String time) {
    return '$timeに同期済み';
  }

  @override
  String get calendarNeverSynced => 'まだ同期していません';

  @override
  String get calendarSyncing => '同期中…';

  @override
  String get calendarViewDay => '日';

  @override
  String get calendarShow => '表示';

  @override
  String get calendarHide => '非表示';

  @override
  String get calendarRsvpGoing => '参加しますか？';

  @override
  String get calendarRsvpYes => 'はい';

  @override
  String get calendarRsvpNo => 'いいえ';

  @override
  String get calendarRsvpMaybe => '未定';

  @override
  String get calendarRsvpFailed => '回答を更新できませんでした';

  @override
  String get calendarNewEvent => '新しい予定';

  @override
  String get calendarComposerTitleHint => 'タイトルを追加';

  @override
  String get calendarComposerStarts => '開始';

  @override
  String get calendarComposerEnds => '終了';

  @override
  String get calendarComposerDate => '日付';

  @override
  String get calendarComposerEndDate => '最終日';

  @override
  String get calendarComposerGuestsHint => 'メールアドレスでゲストを追加';

  @override
  String get calendarComposerMeet => 'Google Meet のリンクを追加';

  @override
  String get calendarComposerLocationHint => '場所を追加';

  @override
  String get calendarComposerDescriptionHint => '説明を追加';

  @override
  String get calendarComposerCalendar => 'カレンダー';

  @override
  String get calendarComposerTitleRequired => '予定を保存するにはタイトルを追加してください';

  @override
  String get calendarComposerInvalidGuests => 'ゲストのメールアドレスのうち1つが正しくありません';

  @override
  String get calendarComposerEndBeforeStart => '終了は開始より後にしてください';

  @override
  String get calendarComposerSaveFailed => '予定を作成できませんでした。もう一度お試しください。';

  @override
  String get calendarComposerGuestsNotified => 'ゲストには Google から招待メールが届きます。';

  @override
  String get calendarDeleteEvent => '予定を削除';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return '「$title」を削除しますか？';
  }

  @override
  String get calendarDeleteConfirmBody => 'Googleカレンダーから削除されます。';

  @override
  String get calendarDeleteConfirmGuests =>
      'Googleカレンダーから削除され、すべてのゲストにキャンセルされたことが通知されます。';

  @override
  String get calendarDeleteConfirmInvite =>
      'お使いのカレンダーからのみ削除されます。主催者とほかのゲストには予定が残ります。';

  @override
  String get calendarDeleteConfirmRecurring => 'この回のみ削除され、シリーズのほかの予定は残ります。';

  @override
  String get calendarDeleteFailed => '予定を削除できませんでした。もう一度お試しください。';

  @override
  String get calendarMoveFailed => '予定を移動できませんでした。元の位置に戻りました。';

  @override
  String get activityCreatedCalendarEvent => 'カレンダーの予定を作成しました';

  @override
  String get activityMovedCalendarEvent => 'カレンダーの予定を移動しました';

  @override
  String get activityDeletedCalendarEvent => 'カレンダーの予定を削除しました';

  @override
  String get calendarAddAccount => 'カレンダーアカウントを追加';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Google アカウントを接続して、このワークスペースに予定を同期します。これらのカレンダーはここであなたのものです。';

  @override
  String get calendarSyncNow => '今すぐ同期';

  @override
  String get calendarNoWorkspace => 'カレンダーを表示するワークスペースを選択してください';

  @override
  String get notificationMeetingStartsSoon => 'まもなく会議開始';

  @override
  String get notifyMeetingStartsSoon => 'カレンダーの会議がまもなく始まるとき';

  @override
  String get notificationCalendarAuthExpiredTitle => 'カレンダー切断';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return '$email を再接続して同期を再開してください';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'カレンダーを再接続して同期を再開してください';

  @override
  String get notifyCalendarAuthExpired => 'カレンダーアカウントの再接続が必要なとき';

  @override
  String get notificationRigStatusChanged => 'エンクロージャーの更新';

  @override
  String get notifyRigStatusChanged => 'エンクロージャーがテイクオーバー、回収、または失敗したとき';

  @override
  String get notificationRigTakenOver => 'エンクロージャーのテイクオーバー';

  @override
  String get notificationRigTakenOverBody =>
      '人がマシンを操作しています。エージェントは閲覧できますが、操作はできません。';

  @override
  String get notificationRigReleased => 'エンクロージャーの操作を解放';

  @override
  String get notificationRigReleasedBody => 'エージェントがマシンを再び操作できます。';

  @override
  String get notificationRigReclaimed => 'エンクロージャーを回収';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'アイドル状態だったため、メモリを解放するためにマシンを閉じました。';

  @override
  String get notificationRigReclaimedBodyTtl => '制限時間に達したため、閉じました。';

  @override
  String get notificationRigFailed => 'エンクロージャーの失敗';

  @override
  String get notificationRigFailedBody =>
      'ハイパーバイザーが停止しました。続行するにはマシンを再度開いてください。';

  @override
  String get calendarAlertLeadTime => '事前通知時間';

  @override
  String get calendarAlertLeadTimeSubtitle => '会議の何分前に通知するか';

  @override
  String calendarConnectedAs(String email) {
    return '$email として接続済み';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count 人の出席者';
  }

  @override
  String get calendarEventLabel => '予定';

  @override
  String get calendarRecurring => '繰り返しの予定';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => '主催者';

  @override
  String get calendarYou => '自分';

  @override
  String get calendarShowFewer => '表示を減らす';

  @override
  String get calendarRsvpAwaiting => '未回答';

  @override
  String calendarParticipantsCount(int count) {
    return '$count 人の参加者';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'すべての $count 人の参加者を表示';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count はい';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count いいえ';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count 未定';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count 未回答';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count 分';
  }

  @override
  String get openInEditorPrompt => 'どのエディターで開きますか？';

  @override
  String openInIde(String editor) {
    return '$editor で開く';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return '$editor を開けませんでした: $error';
  }

  @override
  String get profileSearchHint => 'プルリクエストを検索…';

  @override
  String get stopAgentRun => '実行を停止';

  @override
  String get stopAgentRunConfirm => 'この実行を停止しますか？進行中の作業は失われます。';

  @override
  String get inProgress => '進行中';

  @override
  String get drafts => '下書き';

  @override
  String get sortOldest => '古い順';

  @override
  String get sortLargest => '大きい順';

  @override
  String get prFilterTooltip => 'フィルター';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の有効なフィルター',
      one: '1 件の有効なフィルター',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'フィルターを追加…';

  @override
  String get prFilterFieldHint => 'フィルター…';

  @override
  String get prFilterCategoryStatus => 'ステータス';

  @override
  String get prFilterCategoryAuthor => '作成者';

  @override
  String get prFilterCategoryReviewer => 'レビュアー';

  @override
  String get prFilterCategoryContent => '内容';

  @override
  String get prFilterCategoryRepoOwner => 'リポジトリのオーナー';

  @override
  String get prFilterCategoryRepoName => 'リポジトリ名';

  @override
  String get prFilterCategoryOpenedDate => 'オープン日';

  @override
  String get prFilterCategoryUpdatedDate => '更新日';

  @override
  String get prFilterQuickToReview => 'レビューしやすい';

  @override
  String get prFilterClearAll => 'フィルターをクリア';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のプルリクエスト',
      one: '1 件のプルリクエスト',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'どのプルリクエストにも一致しないオプションが $count 件',
      one: 'どのプルリクエストにも一致しないオプションが 1 件',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'タイトルまたは本文に含む…';

  @override
  String get prFilterNoOptions => '一致するオプションはありません';

  @override
  String get prFilterChipIs => 'が';

  @override
  String get prFilterChipIsAnyOf => 'が次のいずれか';

  @override
  String get prFilterChipContains => 'を含む';

  @override
  String get prFilterChipSince => '以降';

  @override
  String get prFilterAddFilterButton => 'フィルターを追加';

  @override
  String prFilterClearCategory(String category) {
    return '$category のフィルターをクリア';
  }

  @override
  String get prFilterCurrentUser => '現在のユーザー';

  @override
  String get prStatusDraft => '下書き';

  @override
  String get prStatusOpen => 'オープン';

  @override
  String get prStatusInReview => 'レビュー中';

  @override
  String get prStatusChangesRequested => '変更リクエスト';

  @override
  String get prStatusApproved => '承認済み';

  @override
  String get prStatusMerged => 'マージ済み';

  @override
  String get prStatusClosed => 'クローズ';

  @override
  String get prDateWindowDay => '1 日前';

  @override
  String get prDateWindowThreeDays => '3 日前';

  @override
  String get prDateWindowWeek => '1週間前';

  @override
  String get prDateWindowMonth => '1か月前';

  @override
  String get prDateWindowThreeMonths => '3か月前';

  @override
  String get prDateWindowSixMonths => '6か月前';

  @override
  String get prDateWindowYear => '1年前';

  @override
  String get prDisplayOptions => '表示オプション';

  @override
  String get prDisplayGrouping => 'グループ化';

  @override
  String get prDisplayOrdering => '並び順';

  @override
  String get prDisplayShowDrafts => '下書きを表示';

  @override
  String get prDisplayMergedWindow => 'マージ期間';

  @override
  String get prDisplayMergedWindowDay => '過去1日';

  @override
  String get prDisplayMergedWindowWeek => '過去1週間';

  @override
  String get prDisplayMergedWindowMonth => '過去1か月';

  @override
  String get prDisplayProperties => '表示項目';

  @override
  String get prGroupingRepository => 'リポジトリ';

  @override
  String get prGroupingAuthor => '作成者';

  @override
  String get prGroupingStatus => 'ステータス';

  @override
  String get prGroupingNone => 'グループ化なし';

  @override
  String get prPropertyRepository => 'リポジトリ';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'ブランチ';

  @override
  String get prPropertyUpdated => '更新日時';

  @override
  String get prPropertyAuthor => '作成者';

  @override
  String get prPropertyChecks => 'チェック';

  @override
  String get prPropertyDiff => '差分';

  @override
  String get prPropertyComments => 'コメント';

  @override
  String get keybindingOpenFilterMenu => 'フィルターメニューを開く';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件選択中',
      one: '1件選択中',
    );
    return '$_temp0';
  }

  @override
  String get summary => '概要';

  @override
  String get kbMove => '移動';

  @override
  String get kbSearch => '検索';

  @override
  String get kbViewed => '既読';

  @override
  String get kbCollapse => '折りたたむ';

  @override
  String get appearance => '外観';

  @override
  String get appearanceSettingsDescription => 'テーマ、言語、タイポグラフィを設定します。';

  @override
  String get notificationsSettingsDescription =>
      '通知するエージェントとワークスペースのイベントを選択します。';

  @override
  String get advanced => '詳細';

  @override
  String get accounts => 'アカウント';

  @override
  String get mcpServers => 'MCPサーバー';

  @override
  String get remoteControlAndDevices => 'リモート操作とデバイス';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'スマートフォンをペアリングし、リモート操作サーバーを設定します。';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'このサーバーがホストする音声認識と話者分離のモデルです。';

  @override
  String get needsSetupLabel => 'セットアップが必要';

  @override
  String get collapseSidebar => 'サイドバーを折りたたむ';

  @override
  String get expandSidebar => 'サイドバーを展開';

  @override
  String get filterSpacesHint => 'スペースを絞り込み';

  @override
  String noSpacesMatch(String query) {
    return '「$query」に一致するスペースはありません';
  }

  @override
  String get privacy => 'プライバシー';

  @override
  String get sendDiffContentTitle => 'AIアダプターにdiffの内容を送信';

  @override
  String get diffSharingOnSubtitle => 'より深いレビューのため、生のdiff行がエージェントのプロンプトに含まれます。';

  @override
  String get diffSharingOffSubtitle =>
      'エージェントは構造化メタデータ（ファイルパス、行番号、PRの説明）のみを使用します。生のコードはアプリ外に出ません。';

  @override
  String get errorReportingTitle => 'クラッシュレポートを共有';

  @override
  String get errorReportingOnSubtitle =>
      'バグ修正のため、クラッシュ、エラー、パフォーマンスの診断情報が送信されます。';

  @override
  String get errorReportingOffSubtitle => '診断はオフです。クラッシュやエラーのレポートは送信されません。';

  @override
  String get onboardingDiagnosticsTitle => 'Control Centerの改善にご協力ください';

  @override
  String get onboardingDiagnosticsSubtitle =>
      '問題をより早く修正できるよう、クラッシュ、エラー、パフォーマンスの診断情報を送信します。設定 → プライバシーでいつでも変更できます。';

  @override
  String get usageAnalyticsTitle => '利用状況の分析を共有';

  @override
  String get usageAnalyticsOnSubtitle =>
      'このサーバーのすべてのクライアントが、仮名化された利用イベント（画面、操作、件数）を送信します。名前、メッセージの内容、ファイルパス、メールアドレスは一切送信しません。';

  @override
  String get usageAnalyticsOffSubtitle =>
      '利用状況の分析はオフです。このサーバーのクライアントは利用イベントを送信しません。';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'このサーバーのクライアントは仮名化された利用イベントを送信します。変更できるのはサーバーの運用者だけです。';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'このサーバーでは利用状況の分析がオフです。変更できるのはサーバーの運用者だけです。';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'どの機能が役立っているかを把握するため、このサーバーのすべてのクライアントから仮名化された利用イベントを送信します。名前、メッセージの内容、ファイルパス、メールアドレスは一切送信しません。設定 → プライバシーでいつでも変更できます。';

  @override
  String get blocked => 'ブロック中';

  @override
  String get idle => 'アイドル';

  @override
  String get noRunsYet => 'まだ実行がありません';

  @override
  String get copyPath => 'パスをコピー';

  @override
  String get copyRelativePath => '相対パスをコピー';

  @override
  String get nameRequired => '名前は必須です';

  @override
  String get import => 'インポート';

  @override
  String watchVideoOn(String provider) {
    return '$providerで動画を見る';
  }

  @override
  String get branchTemplate => 'ブランチ名テンプレート';

  @override
  String get branchTemplateDescription =>
      '隔離されたワークツリーでチケットを開始したときに作成されるブランチのパターンです。';

  @override
  String branchTemplatePreview(String example) {
    return '例: $example';
  }

  @override
  String get deletePipelineRun => 'パイプライン実行を削除';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return '「$pipeline」のこの実行を削除しますか？この操作は取り消せません。';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'パイプライン実行の削除エラー: $error';
  }

  @override
  String get deleteTicket => 'チケットを削除';

  @override
  String get ticketStartNeedsSpace => '作業するスペースがありません';

  @override
  String get ticketStartWithAi => 'AIで開始';

  @override
  String get ticketOpenConversation => '会話を開く';

  @override
  String get ticketStartNoModelTitle => '既定のモデルがありません';

  @override
  String get ticketStartNoModelBody =>
      'AIでチケットを開始すると、ワークスペースの既定のモデルが使われますが、まだ設定されていません。設定でモデルを選んでから、もう一度開始してください。';

  @override
  String get ticketStartOpenModels => 'モデル設定を開く';

  @override
  String deleteTicketConfirm(String title) {
    return '「$title」を削除しますか？この操作は取り消せません。';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'チケットの削除エラー: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return '「$name」を削除しますか？ディスク上のリンクされたリポジトリは変更されません。';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'ワークスペースの削除エラー: $error';
  }

  @override
  String get indexCode => 'コードをインデックス';

  @override
  String get indexNoGrammars => 'コードグラマーがインストールされていません';

  @override
  String get indexFailed => 'インデックスに失敗しました';

  @override
  String indexedSymbolsCount(int count) {
    return '$count個のシンボルをインデックスしました';
  }

  @override
  String get nodeConfigReducer => 'リデューサー';

  @override
  String get nodeConfigReducerHelp => 'この出力キーに既に値がある場合のマージ方法です';

  @override
  String get nodeConfigTimeoutMs => 'タイムアウト (ms)';

  @override
  String get nodeConfigRetryAttempts => '再試行回数';

  @override
  String get nodeConfigContinueOnFail => 'このステップが失敗しても続行';

  @override
  String get nodeConfigOutputSchema => '出力スキーマ (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp => 'ステップ出力が満たす必要があるJSON Schemaです';

  @override
  String get nodeConfigBackupRetentionDays => '指定日数より古いバックアップを削除（日）';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'このワークスペースのバックアップだけが削除されます。正の整数の日数を入力してください。';

  @override
  String get diffLineDisplay => 'diffの長い行';

  @override
  String get diffLineDisplayDescription => '長い行を折り返すか、横にスクロールします';

  @override
  String get diffLineWrap => '折り返し';

  @override
  String get diffLineScroll => '横スクロール';

  @override
  String get actions => '操作';

  @override
  String get activate => '有効化';

  @override
  String get activity => 'アクティビティ';

  @override
  String get activitySearchHint => 'アクティビティを検索';

  @override
  String get activityNoMatches => 'フィルターに一致するアクティビティはありません';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$total件中 $start–$end';
  }

  @override
  String get activityPreviousPage => '前のページ';

  @override
  String get activityNextPage => '次のページ';

  @override
  String get activityNetworkLocal => 'ローカルホスト';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return '国 $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'ワークスペースのロゴを保存しました';

  @override
  String activityVerbCreated(String target) {
    return '$targetを作成しました';
  }

  @override
  String activityVerbUpdated(String target) {
    return '$targetを更新しました';
  }

  @override
  String activityVerbDeleted(String target) {
    return '$targetを削除しました';
  }

  @override
  String activityVerbAdded(String target) {
    return '$targetを追加しました';
  }

  @override
  String activityVerbRemoved(String target) {
    return '$targetを除外しました';
  }

  @override
  String activityVerbInvited(String target) {
    return '$targetを招待しました';
  }

  @override
  String activityVerbChanged(String target) {
    return '$targetを変更しました';
  }

  @override
  String activityVerbStarted(String target) {
    return '$targetを開始しました';
  }

  @override
  String activityVerbStopped(String target) {
    return '$targetを停止しました';
  }

  @override
  String activityVerbWrote(String target) {
    return '$targetを書きました';
  }

  @override
  String get activityTargetAgent => 'エージェント';

  @override
  String get activityTargetTicket => 'チケット';

  @override
  String get activityTargetWorkspace => 'ワークスペース';

  @override
  String get activityTargetRepository => 'リポジトリ';

  @override
  String get activityTargetMember => 'メンバー';

  @override
  String get activityTargetInvite => '招待';

  @override
  String get activityTargetSpace => 'スペース';

  @override
  String get activityTargetMessage => 'メッセージ';

  @override
  String get activityTargetCache => 'キャッシュ';

  @override
  String get activityTargetFile => 'ファイル';

  @override
  String get activityTargetPipeline => 'パイプライン';

  @override
  String get activityTargetProvider => 'プロバイダー';

  @override
  String get activityTargetModel => 'モデル';

  @override
  String get activityTargetSkill => 'スキル';

  @override
  String get activityTargetTodo => 'To-Do';

  @override
  String get activityTargetMeeting => 'ミーティング';

  @override
  String get activityTargetProject => 'プロジェクト';

  @override
  String get activityTargetTeam => 'チーム';

  @override
  String get activityTargetDevice => 'デバイス';

  @override
  String get activityTargetPreference => '設定';

  @override
  String get activityTargetBudget => '予算';

  @override
  String activityVerbApproved(String target) {
    return '$targetを承認しました';
  }

  @override
  String activityVerbArchived(String target) {
    return '$targetをアーカイブしました';
  }

  @override
  String activityVerbAssigned(String target) {
    return '$targetを割り当てました';
  }

  @override
  String activityVerbBackedUp(String target) {
    return '$targetをバックアップしました';
  }

  @override
  String activityVerbCancelled(String target) {
    return '$targetをキャンセルしました';
  }

  @override
  String activityVerbCleared(String target) {
    return '$targetをクリアしました';
  }

  @override
  String activityVerbClosed(String target) {
    return '$targetを閉じました';
  }

  @override
  String activityVerbCommitted(String target) {
    return '$targetをコミットしました';
  }

  @override
  String activityVerbCompacted(String target) {
    return '$targetをコンパクト化しました';
  }

  @override
  String activityVerbCompleted(String target) {
    return '$targetを完了しました';
  }

  @override
  String activityVerbConnected(String target) {
    return '$targetを接続しました';
  }

  @override
  String activityVerbContinued(String target) {
    return '$targetを続行しました';
  }

  @override
  String activityVerbDisconnected(String target) {
    return '$targetを切断しました';
  }

  @override
  String activityVerbDispatched(String target) {
    return '$targetをディスパッチしました';
  }

  @override
  String activityVerbDrained(String target) {
    return '$targetをドレインしました';
  }

  @override
  String activityVerbEnrolled(String target) {
    return '$targetをエンロールしました';
  }

  @override
  String activityVerbEstimated(String target) {
    return '$targetを見積もりました';
  }

  @override
  String activityVerbImported(String target) {
    return '$targetをインポートしました';
  }

  @override
  String activityVerbInstalled(String target) {
    return '$targetをインストールしました';
  }

  @override
  String activityVerbKilled(String target) {
    return '$targetを強制終了しました';
  }

  @override
  String activityVerbMarked(String target) {
    return '$targetをマークしました';
  }

  @override
  String activityVerbMerged(String target) {
    return '$targetをマージしました';
  }

  @override
  String activityVerbOpened(String target) {
    return '$targetを開きました';
  }

  @override
  String activityVerbPaused(String target) {
    return '$targetを一時停止しました';
  }

  @override
  String activityVerbPolled(String target) {
    return '$targetをポーリングしました';
  }

  @override
  String activityVerbPrepared(String target) {
    return '$targetを準備しました';
  }

  @override
  String activityVerbProcessed(String target) {
    return '$targetを処理しました';
  }

  @override
  String activityVerbPublished(String target) {
    return '$targetを公開しました';
  }

  @override
  String activityVerbRefined(String target) {
    return '$targetをリファインしました';
  }

  @override
  String activityVerbRefreshed(String target) {
    return '$targetを更新しました';
  }

  @override
  String activityVerbRegistered(String target) {
    return '$targetを登録しました';
  }

  @override
  String activityVerbRenamed(String target) {
    return '$targetの名前を変更しました';
  }

  @override
  String activityVerbReordered(String target) {
    return '$targetの順序を変更しました';
  }

  @override
  String activityVerbResponded(String target) {
    return '$targetに応答しました';
  }

  @override
  String activityVerbRestored(String target) {
    return '$targetを復元しました';
  }

  @override
  String activityVerbResumed(String target) {
    return '$targetを再開しました';
  }

  @override
  String activityVerbRetried(String target) {
    return '$targetを再試行しました';
  }

  @override
  String activityVerbReverted(String target) {
    return '$targetをリバートしました';
  }

  @override
  String activityVerbReviewed(String target) {
    return '$targetをレビューしました';
  }

  @override
  String activityVerbRan(String target) {
    return '$targetを実行しました';
  }

  @override
  String activityVerbSelected(String target) {
    return '$targetを選択しました';
  }

  @override
  String activityVerbSent(String target) {
    return '$targetを送信しました';
  }

  @override
  String activityVerbStaged(String target) {
    return '$targetをステージしました';
  }

  @override
  String activityVerbSteered(String target) {
    return '$targetをステアしました';
  }

  @override
  String activityVerbSubmitted(String target) {
    return '$targetを提出しました';
  }

  @override
  String activityVerbSynced(String target) {
    return '$targetを同期しました';
  }

  @override
  String activityVerbToggled(String target) {
    return '$targetを切り替えました';
  }

  @override
  String activityVerbUninstalled(String target) {
    return '$targetをアンインストールしました';
  }

  @override
  String activityVerbUnstaged(String target) {
    return '$targetのステージを解除しました';
  }

  @override
  String get activityTargetActionPolicy => 'アクションポリシー';

  @override
  String get activityTargetGoalRun => 'ゴール実行';

  @override
  String get activityTargetRunLog => '実行ログ';

  @override
  String get activityTargetWorkingMemory => 'ワーキングメモリ';

  @override
  String get activityTargetRoutingPolicy => 'ルーティングポリシー';

  @override
  String get activityTargetAutonomy => '自律';

  @override
  String get activityTargetCalendar => 'カレンダー';

  @override
  String get activityTargetChecker => 'チェッカー';

  @override
  String get activityTargetEditor => 'エディター';

  @override
  String get activityTargetConfirmation => '確認';

  @override
  String get activityTargetTunnel => 'トンネル';

  @override
  String get activityTargetConversation => '会話';

  @override
  String get activityTargetCredentials => '認証情報';

  @override
  String get activityTargetDictation => 'ディクテーション';

  @override
  String get activityTargetAgentRun => 'エージェント実行';

  @override
  String get activityTargetEvalSuite => '評価スイート';

  @override
  String get activityTargetWorker => 'ワーカー';

  @override
  String get activityTargetWorktree => 'ワークツリー';

  @override
  String get activityTargetMcpServer => 'MCPサーバー';

  @override
  String get activityTargetMemoryAccessGrant => 'メモリアクセス許可';

  @override
  String get activityTargetMemoryDomain => 'メモリドメイン';

  @override
  String get activityTargetMemoryFact => 'メモリファクト';

  @override
  String get activityTargetMemoryPolicy => 'メモリポリシー';

  @override
  String get activityTargetFeed => 'フィード';

  @override
  String get activityTargetNote => 'ノート';

  @override
  String get activityTargetPipelineRun => 'パイプライン実行';

  @override
  String get activityTargetPipelineTrigger => 'パイプライントリガー';

  @override
  String get activityTargetPlan => 'プラン';

  @override
  String get activityTargetPullRequest => 'プルリクエスト';

  @override
  String get activityTargetReview => 'レビュー';

  @override
  String get activityTargetProcess => 'プロセス';

  @override
  String get activityTargetProviderPolicy => 'プロバイダーポリシー';

  @override
  String get activityTargetReaction => 'リアクション';

  @override
  String get activityTargetReviewSpace => 'レビュースペース';

  @override
  String get activityTargetReviewStudio => 'レビュースタジオ';

  @override
  String get activityTargetServerData => 'サーバーデータ';

  @override
  String get activityTargetSoundscape => 'サウンドスケープ';

  @override
  String get activityTargetSession => 'セッション';

  @override
  String get activityTargetTerminal => 'ターミナル';

  @override
  String get activityTargetTicketLink => 'チケットリンク';

  @override
  String get activityTargetTicketSync => 'チケット同期';

  @override
  String get activityTargetProfile => 'プロフィール';

  @override
  String get activityTargetVoiceProfile => '音声プロフィール';

  @override
  String get activityTargetWeather => '天気予報';

  @override
  String get activityTargetWorkProduct => '成果物';

  @override
  String get activityChangedMemberRole => 'メンバーのロールを変更しました';

  @override
  String get activityChangedMemberRepoAccess => 'メンバーのリポジトリアクセスを変更しました';

  @override
  String get activityRefreshedWeather => '天気予報を再読み込みしました';

  @override
  String get activitySetWeatherLocation => '天気の場所を設定しました';

  @override
  String get activityClearedWeatherLocation => '天気の場所をクリアしました';

  @override
  String get activityMarkedAllArticlesRead => 'すべての記事を既読にしました';

  @override
  String get activityMarkedArticleRead => '記事を既読にしました';

  @override
  String get activityUpdatedSavedArticle => '保存済み記事を更新しました';

  @override
  String get activityTookOverSession => 'セッションを引き継ぎました';

  @override
  String get activityHandedBackSession => 'セッションを返しました';

  @override
  String get activityCommittedAndPushed => 'コミットしてプッシュしました';

  @override
  String get activityBackedUpServer => 'サーバーデータをバックアップしました';

  @override
  String get activityRespondedToInvitation => 'イベント招待に応答しました';

  @override
  String get activityDisconnectedCalendar => 'カレンダーの連携を解除しました';

  @override
  String get activityMarkedFileViewed => 'ファイルを閲覧済みにしました';

  @override
  String get activityRespondedToApproval => '承認リクエストに応答しました';

  @override
  String get activityChangedTunnel => 'トンネル設定を変更しました';

  @override
  String get activitySentMessageToAgent => 'エージェントにメッセージを送信しました';

  @override
  String get activityOpenedReviewSpace => 'レビュースペースを開きました';

  @override
  String get activityOpenedStandingConversation => '常設の会話を開きました';

  @override
  String get activityStartedRecording => '録画を開始しました';

  @override
  String get activityStoppedRecording => '録画を停止しました';

  @override
  String get activityToggledMcpServer => 'MCPサーバーを切り替えました';

  @override
  String get activitySavedApiKey => 'APIキーを保存しました';

  @override
  String get activityRemovedProviderCredential => 'プロバイダーの認証情報を削除しました';

  @override
  String get activityUpdatedLinkedRepos => 'リンク済みリポジトリを更新しました';

  @override
  String get activityUnlinkedRepo => 'リポジトリのリンクを解除しました';

  @override
  String get activityUpdatedActionItem => 'アクションアイテムを更新しました';

  @override
  String get activityAdoptedFirstModelPick => 'モデルを選択し、ワークスペースの既定になった';

  @override
  String adRulesCount(int count) {
    return '$count件の広告ルール';
  }

  @override
  String get adapter => 'アダプター';

  @override
  String get adapters => 'アダプター';

  @override
  String get adaptersAutoDetected =>
      'このマシンで利用可能なエージェントランナーを自動検出しています。足りないCLIツールをインストールすると、追加のランナーを有効にできます。';

  @override
  String get add => '追加';

  @override
  String get addAComment => 'コメントを追加';

  @override
  String get addAReaction => 'リアクションを追加';

  @override
  String get addASuggestion => '提案を追加';

  @override
  String get addEmoji => '絵文字を追加';

  @override
  String get addFeed => 'フィードを追加';

  @override
  String get addressBarHint => 'URLを入力';

  @override
  String get addFromFile => 'ファイルから追加';

  @override
  String get addGif => 'GIFを追加';

  @override
  String get addLocalCheckoutDescription =>
      'このワークスペースから対象にするには、ローカルのチェックアウトを追加してください。';

  @override
  String get addRepository => 'リポジトリを追加';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のリポジトリを追加',
      one: 'リポジトリを追加',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'サーバーが稼働しているマシン上のフォルダーを参照し、登録するgitチェックアウトを選択してください。';

  @override
  String get selectThisFolder => 'このフォルダーを選択';

  @override
  String get deselectThisFolder => 'このフォルダーの選択を解除';

  @override
  String get goUp => '上へ';

  @override
  String get noSubfoldersHere => 'サブフォルダーはありません';

  @override
  String get notAGitRepository => 'このフォルダーは git リポジトリではありません。';

  @override
  String get addToken => 'トークンを追加';

  @override
  String get addWorkspace => 'ワークスペースを追加';

  @override
  String get addWorkspaceEllipsis => 'ワークスペースを追加…';

  @override
  String get added => '追加済み';

  @override
  String get addingEllipsis => '追加中…';

  @override
  String get agent => 'エージェント';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の会話',
      one: '1 件の会話',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '作業中 $count 件',
      one: '作業中 1 件',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => '子会話を表示';

  @override
  String get conversationHideChildren => '子会話を非表示';

  @override
  String conversationTreeMenu(String title) {
    return '$title のオプション';
  }

  @override
  String childConversationOpenParent(String parent) {
    return '$parent を開く';
  }

  @override
  String get childConversationParent => '親の会話';

  @override
  String get childConversationClose => '閉じる';

  @override
  String get childConversationTask => 'タスク';

  @override
  String get agentName => 'エージェント名';

  @override
  String get agents => 'エージェント';

  @override
  String get usersMentionSection => 'ユーザー';

  @override
  String get ticketsMentionSection => 'チケット';

  @override
  String get pullRequestsMentionSection => 'プルリクエスト';

  @override
  String get meetingsMentionSection => 'ミーティング';

  @override
  String get entityRefTicketFallback => 'チケット';

  @override
  String get entityRefPrFallback => 'プルリクエスト';

  @override
  String get entityRefMeetingFallback => 'ミーティング';

  @override
  String get aiReview => 'AI レビュー';

  @override
  String get all => 'すべて';

  @override
  String get allCommits => 'すべてのコミット';

  @override
  String get allSources => 'すべてのソース';

  @override
  String get allow => '許可';

  @override
  String get apiKeys => 'API キー';

  @override
  String get appFont => 'アプリのフォント';

  @override
  String get appLogLevelDebugDescription => '詳細なトレースを追加します（開発用）。';

  @override
  String get appLogLevelDebugLabel => 'デバッグ';

  @override
  String get appLogLevelErrorDescription => '予期しないエラーと例外のみです。';

  @override
  String get appLogLevelErrorLabel => 'エラー';

  @override
  String get appLogLevelInfoDescription => 'ライフサイクルとステータスのメッセージを追加します。';

  @override
  String get appLogLevelInfoLabel => '情報';

  @override
  String get appLogLevelNoneDescription => 'コンソール出力は一切ありません。';

  @override
  String get appLogLevelNoneLabel => 'なし';

  @override
  String get appLogLevelVerboseDescription =>
      'すべてを出力します。非常に多いため、デバッグ時のみ使用してください。';

  @override
  String get appLogLevelVerboseLabel => '詳細';

  @override
  String get appLogLevelWarningDescription => '警告と回復可能な問題を追加します。';

  @override
  String get appLogLevelWarningLabel => '警告';

  @override
  String get appearanceLanguage => '外観と言語';

  @override
  String get apply => '適用';

  @override
  String get approve => '承認';

  @override
  String get quickApprovePullRequest => 'このプルリクエストを承認';

  @override
  String get githubBotAccount => 'ボット';

  @override
  String get agentApprovalRequired => '承認が必要';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと $count 件待機中',
      one: 'あと 1 件待機中',
    );
    return '$_temp0';
  }

  @override
  String get approved => '承認済み';

  @override
  String get articleNoun => '記事';

  @override
  String get articlesSubscribed => '購読中のフィードの記事です。';

  @override
  String get askAi => 'AIに質問';

  @override
  String get askAiReviewDescription => 'このPRのレビューをAIに依頼';

  @override
  String get assignees => '担当者';

  @override
  String get attachImage => '画像を添付';

  @override
  String get audioInput => '音声入力';

  @override
  String get audioOutput => '音声出力';

  @override
  String get authenticationToken => '認証トークン';

  @override
  String get autoRecommended => '自動（推奨）';

  @override
  String get available => '利用可能';

  @override
  String get back => '戻る';

  @override
  String get backLabel => '戻る';

  @override
  String get backend => 'バックエンド';

  @override
  String get blockAdsTrackers => '広告、トラッカー、Cookieバナーをブロック';

  @override
  String get blocking => 'ブロック中';

  @override
  String get bookmarkLabel => 'ブックマーク';

  @override
  String get briefDescription => '簡単な説明';

  @override
  String get bugLabel => 'バグ';

  @override
  String get bundledDefaultsNeverUpdated => '同梱のデフォルト — 更新されません';

  @override
  String get cancel => 'キャンセル';

  @override
  String get cancelEdit => '編集をキャンセル';

  @override
  String get categoryNavigation => 'ナビゲーション';

  @override
  String get change => '変更';

  @override
  String get changesRequested => '変更リクエスト';

  @override
  String get spacesMentionSection => 'スペース';

  @override
  String get checkForUpdates => '更新を確認';

  @override
  String get checking => '確認中';

  @override
  String get checkingEllipsis => '確認中…';

  @override
  String get chooseAppFont => 'アプリのフォントを選択';

  @override
  String get chooseCodeFont => 'コードフォントを選択';

  @override
  String get clear => 'クリア';

  @override
  String get clickToRetry => 'クリックして再試行';

  @override
  String get close => '閉じる';

  @override
  String get closeEsc => '閉じる（Esc）';

  @override
  String get closeReader => 'リーダーを閉じる';

  @override
  String get closed => 'クローズ';

  @override
  String get codeFont => 'コードフォント';

  @override
  String get codeFontLigatures => 'コードフォントの合字';

  @override
  String get codeFontLigaturesDescription =>
      'コードと差分でプログラミング合字（=>、!=、->）を結合グリフとして表示します';

  @override
  String get markdownTabSize => 'タブのサイズ';

  @override
  String get markdownTabSizeDescription => 'Markdown の入力時に Tab キーで挿入されるスペースの数';

  @override
  String get collapse => '折りたたむ';

  @override
  String get commandPalette => 'コマンドパレット';

  @override
  String get commandPaletteOrgMembers => '組織メンバー';

  @override
  String get commandPaletteBrowseTeam => 'チームを閲覧';

  @override
  String get commandPaletteBrowseTeamDesc => 'すべての組織メンバーを表示します';

  @override
  String get compactDone => '会話を圧縮しました。それ以前の履歴は要約にまとめられています。';

  @override
  String get compactNothing => 'まだ圧縮するものはありません。会話はまだ短いです。';

  @override
  String get compactBusy => 'エージェントがまだ作業中です。ターンが終わってから圧縮してください。';

  @override
  String get compactUnavailable => 'このサーバーでは圧縮を利用できません。';

  @override
  String get commandsMentionSection => 'コマンド';

  @override
  String get comment => 'コメント';

  @override
  String get commentOnThisFile => 'このファイルにコメント';

  @override
  String get commented => 'コメント済み';

  @override
  String get commits => 'コミット';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return '最新 $loaded / $total 件のコミットを表示';
  }

  @override
  String get prCloneProgressCloningTitle => 'リポジトリをクローン中';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'このPRは $fileCount ファイルを変更しており、GitHubのAPI上限を超えています。リポジトリをローカルにクローンしています…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'このPRはGitHubのAPIファイル上限を超えています。リポジトリをローカルにクローンしています…';

  @override
  String get prCloneProgressFetchingTitle => 'PRのrefを取得中';

  @override
  String get prCloneProgressFetchingSubtitle => 'ベースブランチとPRのhead refを取得しています…';

  @override
  String get prCloneProgressComputingTitle => 'diffを計算中';

  @override
  String get prCloneProgressComputingSubtitle => 'ローカルでgit diffを実行しています…';

  @override
  String get prCloneProgressErrorTitle => 'diffの読み込みに失敗しました';

  @override
  String get prCloneProgressErrorSubtitle =>
      'クローンまたはdiffの計算中にエラーが発生しました。再読み込みしてください。';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return '作業中です… $elapsed 経過';
  }

  @override
  String confidenceLabel(int percent) {
    return '信頼度: $percent%';
  }

  @override
  String get configuredLabel => '設定済みです。';

  @override
  String get confirmedBy => '確認者';

  @override
  String get consensus => 'コンセンサス';

  @override
  String get contentHint => '記憶する内容';

  @override
  String get contentLabel => 'コンテンツ';

  @override
  String get contentMarkdown => 'コンテンツ（Markdown）';

  @override
  String get continueLabel => '続行';

  @override
  String get conversationMode => 'モード';

  @override
  String cookieRulesCount(int count) {
    return '$count 件のCookieルール';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return '確認のため $value と入力してください。';
  }

  @override
  String get copied => 'コピーしました！';

  @override
  String get copy => 'コピー';

  @override
  String get copyAddress => 'アドレスをコピー';

  @override
  String get copyBaseBranchTooltip => 'ベースブランチ名をコピー';

  @override
  String get copyHeadBranchTooltip => 'ヘッドブランチ名をコピー';

  @override
  String couldNotListDevices(String error) {
    return 'デバイスを一覧できませんでした: $error';
  }

  @override
  String get create => '作成';

  @override
  String get createOrSelectWorkspace => 'リポジトリを追加する前に、ワークスペースを作成または選択してください。';

  @override
  String get createPullRequest => 'プルリクエストを作成';

  @override
  String get createdByMe => '自分が作成';

  @override
  String get currentParticipants => '現在の参加者';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日前',
      one: '1日前',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => '無効化';

  @override
  String get delete => '削除';

  @override
  String get deleteSpace => 'スペースを削除';

  @override
  String deleteConfirmName(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get deleteFact => 'ファクトを削除';

  @override
  String get deleteFeedBody =>
      'フィードとそのキャッシュ済み記事がすべて削除されます。このフィードからブックマークした記事も削除されます。';

  @override
  String deleteFeedConfirm(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get deletePolicy => 'ポリシーを削除';

  @override
  String get deletePolicyConfirm => 'このポリシーを削除しますか？この操作は元に戻せません。';

  @override
  String deleteTopicConfirm(String topic) {
    return '「$topic」を削除しますか？この操作は元に戻せません。';
  }

  @override
  String get deleteWorkspace => 'ワークスペースを削除';

  @override
  String get deny => '拒否';

  @override
  String get detailsLabel => '詳細';

  @override
  String get descriptionLabel => '説明';

  @override
  String detectedBackend(String label) {
    return '検出: $label';
  }

  @override
  String get detectedRunners => '検出されたランナー';

  @override
  String get detectingInputDevices => '入力デバイスを検出しています…';

  @override
  String detectionFailed(String error) {
    return '検出に失敗しました: $error';
  }

  @override
  String get disabled => '無効';

  @override
  String get discover => '探索';

  @override
  String get dismissed => '却下済み';

  @override
  String get domainHint => '例: api-performance';

  @override
  String get domainLabel => 'ドメイン';

  @override
  String get download => 'ダウンロード';

  @override
  String get downloadingLabel => 'ダウンロード中';

  @override
  String downloadingModel(int pct) {
    return 'モデルをダウンロードしています… $pct%';
  }

  @override
  String get draft => '下書き';

  @override
  String get draftLabel => '下書き';

  @override
  String get edit => '編集';

  @override
  String get edited => '編集済み';

  @override
  String get editMessage => 'メッセージを編集';

  @override
  String get revertToThere => 'そこまで戻す';

  @override
  String get sendAsNewMessage => '新しいメッセージとして送信';

  @override
  String get editMessageChoiceBody =>
      '戻すと、このメッセージより後が隠れ、エージェントのファイルが巻き戻ります。これは元に戻せます。新しいメッセージとして送ると、会話はそのまま残ります。';

  @override
  String get deleteMessage => 'メッセージを削除';

  @override
  String get deleteMessageConfirm => 'このメッセージを削除しますか？この操作は元に戻せません。';

  @override
  String get messageDeleted => 'メッセージを削除しました';

  @override
  String get searchInConversation => '会話内を検索';

  @override
  String get searchMessagesHint => 'メッセージを検索…';

  @override
  String get noMessagesFound => 'メッセージが見つかりません';

  @override
  String get editFact => 'ファクトを編集';

  @override
  String get editPolicy => 'ポリシーを編集';

  @override
  String get editSuggestedCodeHint => '提案されたコードを編集…';

  @override
  String get editSuggestion => '編集の提案';

  @override
  String get egArchitect => '例: architect';

  @override
  String get egControlCenter => '例: control-center';

  @override
  String get egPlatform => '例: Platform';

  @override
  String get egSamuelAlev => '例: SamuelAlev';

  @override
  String get egTheVerge => '例: The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'インストールに失敗しました: $error';
  }

  @override
  String get embeddingInstalled => 'ローカルの埋め込みモデルをインストールしました。ハイブリッド検索が有効です。';

  @override
  String get embeddingModel => '埋め込みモデル（ONNX）';

  @override
  String get embeddingNotInstalled => '未インストールです。有効にするまで検索はキーワードのみになります。';

  @override
  String get embeddingRedownloadBody =>
      '既存のモデルファイルを削除して再ダウンロードします。ダウンロードが完了するまでセマンティック検索は利用できません。';

  @override
  String get embeddingRemoveBody =>
      '再インストールするまでセマンティック検索は無効になります。いつでも再インストールできます。';

  @override
  String get speakerDiarization => '話者分離';

  @override
  String get diarizationModel => '話者分離モデル';

  @override
  String get diarizationInstalled => 'インストール済み — 会議の文字起こしで話者を識別します';

  @override
  String get diarizationNotInstalled => '未インストール — 会議の話者は分離されません';

  @override
  String diarizationInstallFailed(String error) {
    return 'インストールに失敗しました: $error';
  }

  @override
  String get redownloadDiarizationModel => '話者分離モデルを再ダウンロード';

  @override
  String get diarizationRedownloadBody => '現在の話者分離モデルを削除して再ダウンロードします。';

  @override
  String get removeDiarizationModel => '話者分離モデルを削除';

  @override
  String get diarizationRemoveBody =>
      '端末上の話者分離モデルを削除します。すでに作成された会議の文字起こしには影響しません。';

  @override
  String get enableNotifications => '通知を有効にする';

  @override
  String get enableSandboxing => 'サンドボックスを有効にする';

  @override
  String get enabled => '有効';

  @override
  String errorWithDetail(String error) {
    return 'エラー: $error';
  }

  @override
  String get expand => '展開';

  @override
  String extractingModel(int pct) {
    return 'モデルを展開中… $pct%';
  }

  @override
  String get fact => '事実';

  @override
  String factCount(int count) {
    return '$count 件の事実';
  }

  @override
  String factCountPlural(int count) {
    return '$count 件の事実';
  }

  @override
  String get facts => '事実';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount 件の事実 · $policyCount 件のポリシー';
  }

  @override
  String get failed => '失敗';

  @override
  String get failedToLoad => '読み込みに失敗しました';

  @override
  String failedToLoadFeeds(String error) {
    return 'フィードの読み込みに失敗しました: $error';
  }

  @override
  String get failedToLoadGifs => 'GIFの読み込みに失敗しました';

  @override
  String failedToLoadLogs(String error) {
    return 'ログの読み込みに失敗しました: $error';
  }

  @override
  String get failedToLoadRepos => 'リポジトリの読み込みに失敗しました';

  @override
  String get failedToLoadWorkspaces => 'ワークスペースの読み込みに失敗しました';

  @override
  String failedToStartAiReview(String error) {
    return 'AIレビューの開始に失敗しました: $error';
  }

  @override
  String get failedToStartMicTest => 'マイクテストを開始できませんでした。';

  @override
  String failedToSubmitReview(String error) {
    return 'レビューの送信に失敗しました: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return '$name のアップロードに失敗しました: $error';
  }

  @override
  String failedWithError(String error) {
    return '失敗: $error';
  }

  @override
  String get failure => '失敗';

  @override
  String get feedAlreadyExists => 'このURLのフィードはすでに存在します。';

  @override
  String get feedUrlExample => '例: https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'フィードURL';

  @override
  String feedsCount(int count) {
    return 'フィード ($count)';
  }

  @override
  String get filesChanged => '変更されたファイル';

  @override
  String filesCount(int count) {
    return '$count 件のファイル';
  }

  @override
  String get filesMentionSection => 'ファイル';

  @override
  String get filterFilesHint => 'ファイルを絞り込む…';

  @override
  String get filterLists => 'リストを絞り込む';

  @override
  String get filterSkillsPlaceholder => 'スキルを絞り込む…';

  @override
  String get finish => '完了';

  @override
  String get fix => '修正';

  @override
  String get forward => '進む';

  @override
  String get general => '一般';

  @override
  String get githubLink => 'GitHubリンク';

  @override
  String get claudeStatusFetchFailed => 'status.claude.com に接続できませんでした';

  @override
  String get claudeStatusOpenInBrowser => 'status.claude.com を開く';

  @override
  String get githubStatusFetchFailed => 'githubstatus.com に接続できませんでした';

  @override
  String get githubDegradedTitle => 'GitHubで問題が報告されています';

  @override
  String githubDegradedStatusLine(String status) {
    return 'GitHubのステータス: $status。';
  }

  @override
  String githubDegradedBody(String status) {
    return 'GitHubのステータス: $status。復旧するまで、プルリクエストのデータが古いか不完全な場合があります。';
  }

  @override
  String get githubStatusOpenInBrowser => 'githubstatus.com を開く';

  @override
  String get githubStatusRefresh => '更新';

  @override
  String githubStatusUpdated(String time) {
    return '$timeに更新';
  }

  @override
  String get kimiStatusFetchFailed => 'status.moonshot.cn に接続できませんでした';

  @override
  String get kimiStatusOpenInBrowser => 'status.moonshot.cn を開く';

  @override
  String get openaiStatusFetchFailed => 'status.openai.com に接続できませんでした';

  @override
  String get openaiStatusOpenInBrowser => 'status.openai.com を開く';

  @override
  String get serviceStatusMaintenance => 'メンテナンス';

  @override
  String get serviceStatusMajorIssues => '重大な問題';

  @override
  String get serviceStatusMinorIssues => '軽微な問題';

  @override
  String get serviceStatusOperational => '正常';

  @override
  String get serviceStatusOutage => '停止';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'サービスのステータス';

  @override
  String get serviceStatusUnknown => '不明';

  @override
  String lastChecked(String time) {
    return '$timeに確認';
  }

  @override
  String get lastCheckedRecently => '最近確認済み';

  @override
  String get giveYourWorkAHome => '作業のホームを決めましょう。';

  @override
  String get goBack => '戻る';

  @override
  String get goForward => '進む';

  @override
  String get googleFonts => 'Googleフォント';

  @override
  String get high => '高';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間前',
      one: '1時間前',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'たった今';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count分';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count時間';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count日';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$countか月';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count年';
  }

  @override
  String get images => '画像';

  @override
  String get inactive => '非アクティブ';

  @override
  String get install => 'インストール';

  @override
  String installedVersion(String version) {
    return 'インストール済み $version';
  }

  @override
  String get invite => '招待';

  @override
  String get isolateAgentExecution => 'エージェントの実行を分離します。';

  @override
  String get justNow => 'たった今';

  @override
  String get keepSandboxing => 'サンドボックスを維持';

  @override
  String get keybindingAddRepository => 'リポジトリを追加';

  @override
  String get keybindingCommandPalette => 'コマンドパレット';

  @override
  String get keybindingFocusSearch => '検索にフォーカス';

  @override
  String get keybindingNewWorkspace => '新しいワークスペース';

  @override
  String get keybindingNextArticle => '次の記事';

  @override
  String get keybindingNextSpace => '次のスペース';

  @override
  String get keybindingNextWorkspace => '次のワークスペース';

  @override
  String get keybindingOpenArticle => '記事を開く';

  @override
  String get keybindingOpenPr => 'PR を開く';

  @override
  String get keybindingOpenSettings => '設定を開く';

  @override
  String get keybindingOpenWorkspace => 'ワークスペースを開く';

  @override
  String get keybindingPreviousArticle => '前の記事';

  @override
  String get keybindingPreviousSpace => '前のスペース';

  @override
  String get keybindingPreviousWorkspace => '前のワークスペース';

  @override
  String get keybindingRefresh => '更新';

  @override
  String get keybindingSendMessage => 'メッセージを送信';

  @override
  String get keybindingToggleBookmark => 'ブックマークを切り替え';

  @override
  String get keybindingToggleTheme => 'テーマを切り替え';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'ワークスペーススイッチャーを切り替え';

  @override
  String get keybindingWorkspace1 => 'ワークスペース 1';

  @override
  String get keybindingWorkspace2 => 'ワークスペース 2';

  @override
  String get keybindingWorkspace3 => 'ワークスペース 3';

  @override
  String get keybindingWorkspace4 => 'ワークスペース 4';

  @override
  String get keybindingWorkspace5 => 'ワークスペース 5';

  @override
  String get keybindingWorkspace6 => 'ワークスペース 6';

  @override
  String get keybindingWorkspace7 => 'ワークスペース 7';

  @override
  String get keybindingWorkspace8 => 'ワークスペース 8';

  @override
  String get keybindingWorkspace9 => 'ワークスペース 9';

  @override
  String get killRunning => '実行中を強制終了';

  @override
  String get languageSystem => 'システム';

  @override
  String get leaveACommentEllipsis => 'コメントを残す…';

  @override
  String get legendLabel => '凡例';

  @override
  String get lessLabel => '少なく';

  @override
  String get letsPluginTools => 'ツールを接続しましょう。';

  @override
  String get level => 'レベル';

  @override
  String get loadingModels => 'モデルを読み込み中…';

  @override
  String get logLevel => 'ログレベル';

  @override
  String get logs => 'ログ';

  @override
  String get low => '低';

  @override
  String get maintenance => 'メンテナンス';

  @override
  String get manageParticipants => '参加者を管理';

  @override
  String get manageWorkspaces => 'ワークスペースを管理';

  @override
  String get reorderWorkspace => 'ワークスペースの並び替え';

  @override
  String get matchOsAppearance => 'OSの外観に合わせるか、固定モードを選択してください。';

  @override
  String get mcpNotAvailableOnServer => '接続中のサーバーではMCPサーバーの操作は利用できません。';

  @override
  String get modelManagedOnServer => 'このモデルはサーバーホスト上で実行され、そこで管理されます。';

  @override
  String get mcpServer => 'MCPサーバー';

  @override
  String get medium => '中';

  @override
  String get memoryDataHint => 'エージェントの作業に応じて、事実とポリシーがここに表示されます。';

  @override
  String get merge => 'マージ';

  @override
  String get merged => 'マージ済み';

  @override
  String get messagePlaceholder => 'メッセージ…（@でメンション、/でコマンド）';

  @override
  String get runSettingsDialogTitle => 'モデルと推論の程度';

  @override
  String get runSettingsSearchHint => 'モデルを検索';

  @override
  String get runSettingsUseDefault => 'ワークスペースの既定を使う';

  @override
  String get runSettingsNoDefault => 'ワークスペースの既定は設定されていません';

  @override
  String get runSettingsNoModels => '使えるモデルがありません。設定でプロバイダーを接続してください。';

  @override
  String get runSettingsEffort => '推論の程度';

  @override
  String runSettingsEffortSemantics(String model) {
    return '$model の推論の程度';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model、$lane';
  }

  @override
  String get runSettingsChoose => 'モデルを選択';

  @override
  String get composerProviderSignInChip => 'プロバイダーにサインイン';

  @override
  String get composerProviderMissingChip => '利用できるモデルがありません';

  @override
  String get composerProviderNoticeOwner =>
      'このワークスペースではまだ実行できるモデルがありません。モデルプロバイダーにサインインすると、エージェントとチャットできます。';

  @override
  String get composerProviderNoticeMember =>
      'このワークスペースではまだ実行できるモデルがありません。サーバーオーナーにモデルプロバイダーへのサインインを依頼すると、エージェントとチャットできます。';

  @override
  String get composerProviderNoticeAction => 'プロバイダーを開く';

  @override
  String get composerProviderSendBlocked => 'このワークスペースでは実行できるモデルがありません';

  @override
  String get composerModelsUnknownNotice =>
      'このワークスペースで実行できるモデルの一覧を読み込めませんでした。それでもメッセージは送信できます。';

  @override
  String get composerProviderCheckAgain => '再確認';

  @override
  String get runSettingsModelsUnreadable =>
      'モデルプロバイダーを今は読み込めなかったため、モデルを一覧表示できません。もう一度お試しください。';

  @override
  String runSettingsLanesUnread(String lanes) {
    return '$lanes のモデルを読み込めませんでした。';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'モデル: $model。モデルと推論の程度を変更';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'モデル: $model、推論の程度: $effort。モデルと推論の程度を変更';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label（ワークスペースの既定）';
  }

  @override
  String get refusalConversationArchived =>
      'この会話はアーカイブされています。エージェントを再び起動するには、アーカイブを解除してください。';

  @override
  String get refusalSpaceArchived =>
      'このスペースはアーカイブされています。エージェントを再び起動するには、復元してください。';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'このモデルがワークスペースの既定になりました。設定 → ワークスペース → モデルで変更できます。';

  @override
  String get childStateHeld => '保留中';

  @override
  String get childStateWaiting => '待機中';

  @override
  String get runSettingsMissing => '先に、この会話のモデルを選んでください';

  @override
  String get refusalAgentDepthExceeded => 'この階層の子会話は、さらに子会話を開始できません。';

  @override
  String get refusalAgentRosterFull =>
      'この会話が保持できる子会話の数の上限に達しています。先に 1 つ閉じてください。';

  @override
  String get refusalAgentMessageTooLong => 'そのメッセージは長すぎて、エージェントに送れません。';

  @override
  String get refusalAgentRateLimited =>
      'そのエージェントへのメッセージが一度に多すぎます。少し待ってから、もう一度お試しください。';

  @override
  String get refusalAgentReplyCycle => 'そのエージェント同士は、すでに互いの返信を待っています。';

  @override
  String get refusalAgentBadReply => 'その回答は、未解決の質問と一致しません。';

  @override
  String get refusalAgentQuestionAnswered => 'その質問にはすでに回答があります。';

  @override
  String get refusalAgentTitleTaken => 'ここには同じタイトルの子会話がすでにあります。';

  @override
  String get refusalAgentTitleInvalid =>
      '子会話のタイトルは 1 文字以上 80 文字以内で、「parent」「all」「you」は使えません。';

  @override
  String get refusalAgentUnknownTitle => 'ここには、そのタイトルの子会話はありません。';

  @override
  String get refusalAgentChildClosed => 'その子会話は閉じられており、これ以上メッセージを受け付けません。';

  @override
  String get refusalConversationNotChild => 'この方法で停止または閉じられるのは子会話だけです。';

  @override
  String get refusalConversationChildMode => '子会話のモードは変更できません。';

  @override
  String get refusalConversationChildTarget =>
      '子会話はここでは使えません。それが属する会話を選んでください。';

  @override
  String get refusalConversationChildArchive =>
      '子会話は、所属する会話と一緒にアーカイブされます。代わりに閉じてください。';

  @override
  String get refusalPlanAlreadyDecided => 'このプランは、すでに承認、却下、または置き換えられています。';

  @override
  String get refusalPipelineRunNotYours =>
      'このパイプライン実行を変更できるのは、その実行が代わりに動く相手だけです。';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return '新しい上限は現在の上限と使用済みの金額より大きく、$ceiling 以下にしてください。';
  }

  @override
  String get refusalPipelineCapChanged =>
      '先に別の人が上限を引き上げました。新しい上限を確認して、もう一度試してください。';

  @override
  String get refusalWorkspaceSettingReserved => 'この設定はサーバーが管理しており、ここでは変更できません。';

  @override
  String get refusalAgentTurnCeiling =>
      'この会話とその子会話は、1 ターンで送れるメッセージ数の上限に達しました。メインの会話の次のターンが始まってから、もう一度試してください。';

  @override
  String get refusalAgentBusBusy => 'この会話とその子会話は混雑しています。少し待ってから、もう一度試してください。';

  @override
  String get refusalRunSettingsUnavailable =>
      'このワークスペースでは、そのモデルはもう実行できません。別のモデルを選んで、もう一度試してください。';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'このワークスペースの既定のモデルは、このサーバーでは実行できません。この会話のモデルを選ぶか、設定 → ワークスペース → モデルで既定を変更してください。';

  @override
  String get refusalModelOverrideInvalid =>
      'このサーバーでは、そのモデルは認識されません。一覧からモデルを選んでください。';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'その予算は有効ではありません。月間上限と警告のしきい値を確認してください。';

  @override
  String get refusalGoalCheckerUnavailable =>
      'このワークスペースでは、そのチェッカーモデルを実行できません。別のチェッカーを選んでください。';

  @override
  String get refusalConversationChildFork =>
      '子会話は分岐できません。代わりにそのメインの会話を分岐してください。';

  @override
  String get refusalApprovalAuthorityRequired =>
      'この依頼に答えられるのは、このエージェントの代わりに動いている人か、ワークスペースの管理者だけです。';

  @override
  String get refusalPersonAnswersEveryTime =>
      'この種類の操作は毎回確認が必要です。ルールで許可することはできません。';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap は、実行に設定できる上限の最大値です。';
  }

  @override
  String get refusalTicketAlreadyStarted => 'このチケットは、すでに AI で開始されています。';

  @override
  String get refusalTicketClosed => '閉じたチケットは AI で開始できません。';

  @override
  String get refusalTicketSpaceMissing => 'このチケットには、会話を開始するスペースがありません。';

  @override
  String get navConversations => 'スペース';

  @override
  String get microphonePermissionDenied => 'マイクの使用が許可されていません。';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分前',
      one: '1分前',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'モデル';

  @override
  String get modified => '変更済み';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月前',
      one: '1か月前',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'その他';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => '名前';

  @override
  String get nameAndUrlRequired => '名前とURLは必須です';

  @override
  String get nameLabel => '名前';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'ネイティブサンドボックスは$platformで利用できます。';
  }

  @override
  String get nativeSandboxNeedsInstall => 'ネイティブサンドボックスのインストールが必要です';

  @override
  String get navObservability => 'オブザーバビリティ';

  @override
  String get navSettings => '設定';

  @override
  String get exitSettings => '設定を終了';

  @override
  String networkBlockCount(int count) {
    return '$count件のネットワークブロック';
  }

  @override
  String get neutral => '中立';

  @override
  String get newCommitsPushed => '新しいコミットがプッシュされました — クリックして差分を再読み込み';

  @override
  String get newsfeed => 'ニュースフィード';

  @override
  String get newsfeedLabel => 'ニュースフィード';

  @override
  String get newsfeedSettingsDescription => '購読中のフィードとリーダーの設定を管理します。';

  @override
  String get newsfeedSettingsTitle => 'ニュースフィードの設定';

  @override
  String get nextMatch => '次の一致 (↵)';

  @override
  String get noActiveWorkspace => 'アクティブなワークスペースまたはリポジトリが選択されていません。';

  @override
  String get noActiveWorkspaceCreate => 'アクティブなワークスペースがありません';

  @override
  String get noActiveWorkspaceGithub => 'GitHubリポジトリのあるアクティブなワークスペースがありません。';

  @override
  String get noArticlesYet => '記事はまだありません';

  @override
  String get noArticlesYetBody => 'フィードの記事がここに表示されます。';

  @override
  String get noExecutionLogsYet => '実行ログはまだありません';

  @override
  String get noFacts => 'ファクトはまだありません';

  @override
  String get noFeedsYet => 'フィードはまだありません';

  @override
  String get noFileAnchor => 'ファイルアンカーがないため、インラインコメントを投稿できません。';

  @override
  String get noFileChangesInScope => 'このスコープにファイルの変更はありません';

  @override
  String get noGifsFound => 'GIFが見つかりません';

  @override
  String get noInputDevicesDetected => '入力デバイスが検出されませんでした — システムのデフォルトを使用します。';

  @override
  String get noMatchingFiles => '一致するファイルはありません';

  @override
  String get noMatchingGoogleFonts => '一致するGoogle Fontsはありません。';

  @override
  String get noMemoryData => 'メモリデータはまだありません';

  @override
  String get noMessagesYet => 'メッセージはまだありません';

  @override
  String get noOpenPullRequests => 'オープンなプルリクエストはありません';

  @override
  String get noPolicies => 'ポリシーはまだありません';

  @override
  String get noReposInWorkspaceYet => 'このワークスペースにはまだリポジトリがありません';

  @override
  String get noRunnersDetected => 'ランナーはまだ検出されていません。再読み込みして再度スキャンしてください。';

  @override
  String get noSavedArticles => '保存した記事はありません';

  @override
  String get noSavedArticlesBody => '保存した記事がここに表示されます。';

  @override
  String get noSystemFonts => 'システムフォントは検出されませんでした。';

  @override
  String get noWorkingMemory => '作業メモリのメモはまだありません。';

  @override
  String get notAvailable => '利用不可';

  @override
  String get notConfiguredLabel => '未設定です。';

  @override
  String get notFoundLabel => '見つかりません';

  @override
  String get notes => 'メモ';

  @override
  String get notificationAgentFinished => 'エージェント完了';

  @override
  String get notificationPrMentioned => 'プルリクエストでメンション';

  @override
  String get notificationNewMessages => '新しいメッセージ';

  @override
  String get notificationPrMerged => 'PRマージ';

  @override
  String get notificationPrPublished => 'PR公開';

  @override
  String get notificationReviewRequested => 'レビュー依頼';

  @override
  String get notifications => '通知';

  @override
  String get notifyAgentRunCompleted => 'エージェントの実行が完了したときに通知します。';

  @override
  String get notifyPrMentioned => 'プルリクエストでメンションされたときに通知します。';

  @override
  String get notifyNewMessages => 'スペースでメンションされたときに通知します。';

  @override
  String get notifyPrMerged => 'プルリクエストがマージされたときに通知します。';

  @override
  String get notifyPrPublished => 'エージェントがプルリクエストを公開したときに通知します。';

  @override
  String get notifyReviewRequested => 'プルリクエストでレビューを依頼されたときに通知します。';

  @override
  String get notificationReviewStale => 'レビューが古くなっています';

  @override
  String get notifyReviewStale => 'すでにレビューしたプルリクエストに新しいコミットが追加されたとき';

  @override
  String get notificationPrMergeReadiness => 'マージ可能';

  @override
  String get notifyPrMergeReadiness =>
      '自分が作成したプルリクエストがマージ可能になったとき、またはマージできなくなったときに通知します。';

  @override
  String get notificationPrReviewDecision => 'レビュー判定';

  @override
  String get notifyPrReviewDecision => 'レビュー担当者が承認、変更依頼、または承認の取り下げをしたときに通知します。';

  @override
  String get notificationPrChecksStatus => 'チェック';

  @override
  String get notifyPrChecksStatus =>
      '自分が作成したプルリクエストでCIが失敗したとき、および回復したときに通知します。';

  @override
  String get notificationPrThreadActivity => 'レビュースレッド';

  @override
  String get notifyPrThreadActivity => '参加中のスレッドに返信または解決があったときに通知します。';

  @override
  String get notificationPrReminder => 'プルリクエストのリマインダー';

  @override
  String get notifyPrReminder => 'プルリクエストに設定したリマインダーの期限が来たときに通知します。';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'リマインダー: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'マージ可能';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle に必要なものがすべて揃っています。';
  }

  @override
  String get notificationPrMergeBlocked => 'マージ不可';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle はベースブランチと競合しています。';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle はベースブランチより遅れています。';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle は必須のレビューを待っています。';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'レビュー担当者が $prTitle に変更を依頼しました。';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return '$prTitle のチェックが失敗しています。';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle はマージできなくなりました。';
  }

  @override
  String get notificationPrApproved => 'プルリクエスト承認';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login が $prTitle を承認しました';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle が承認されました';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未応答のレビュー担当者が$count人います',
      one: '未応答のレビュー担当者が1人います',
      zero: '残りのレビュー担当者はいません',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => '変更依頼';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login が $prTitle に変更を依頼しました';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return '$prTitle に変更が依頼されました';
  }

  @override
  String get notificationPrReviewDismissed => '承認取り下げ';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle は再度レビューが必要です。';
  }

  @override
  String get notificationPrChecksFailed => 'チェック失敗';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$prTitle で $checkName が失敗しました';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return '$prTitle のチェックが失敗しています';
  }

  @override
  String get notificationPrChecksRecovered => 'チェック成功';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle が再び成功しています。';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login が $location であなたにメンションしました';
  }

  @override
  String get notificationPrThreadReplied => '新しい返信';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login が $location に返信しました';
  }

  @override
  String get notificationPrThreadResolved => 'スレッド解決済み';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return '$location のスレッドが解決されました。';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'プルリクエスト $pullRequest の $location のスレッドが解決されました。';
  }

  @override
  String get notificationGroupAgents => 'エージェント';

  @override
  String get notificationGroupPullRequests => 'プルリクエスト';

  @override
  String get notificationGroupMessages => 'メッセージ';

  @override
  String get notificationGroupTickets => 'チケット';

  @override
  String get notificationGroupCalendar => 'カレンダー';

  @override
  String get notificationGroupMachines => 'マシン';

  @override
  String get notificationSectionSound => 'サウンド';

  @override
  String get notificationSectionSchedule => 'スケジュール';

  @override
  String get notificationSectionEvents => 'イベント';

  @override
  String get notificationsMutedRepos => 'ミュート中のリポジトリ';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のリポジトリをミュート中',
      one: '1件のリポジトリをミュート中',
      zero: 'ミュート中のリポジトリはありません',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'このリポジトリをミュート';

  @override
  String get onboardingLinuxDescription =>
      'Control Center は Linux コンテナでエージェントの実行を分離できます。';

  @override
  String get onboardingMacosDescription =>
      'Control Center は macOS のネイティブサンドボックスでエージェントの実行を分離します。';

  @override
  String get onboardingUnsupportedDescription =>
      'このプラットフォームではサンドボックスを利用できません。エージェントは分離なしで実行されます。';

  @override
  String get openArticlesInApp => 'アプリで記事を開く';

  @override
  String get openInBrowser => 'ブラウザで開く';

  @override
  String get openedInYourBrowser => 'ブラウザで開きました。';

  @override
  String get openLabel => '開く';

  @override
  String get openOnGithub => 'GitHub で開く';

  @override
  String get openStatus => 'オープン';

  @override
  String get otherLabel => 'その他';

  @override
  String get ownerOrganization => 'オーナー / 組織';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => '成功';

  @override
  String get pasteValueHere => 'ここに値を貼り付け';

  @override
  String get policies => 'ポリシー';

  @override
  String get policiesHint => 'エージェントがファクトを昇格すると、ここにポリシーが表示されます。';

  @override
  String get policy => 'ポリシー';

  @override
  String get popular => '人気';

  @override
  String get port => 'ポート';

  @override
  String get postingEllipsis => '投稿中…';

  @override
  String get prCommits => 'コミット';

  @override
  String get prMergedBody => 'プルリクエストがマージされました';

  @override
  String get prMoreActions => 'その他の操作';

  @override
  String get prMenuOpenIn => '次で開く';

  @override
  String get prMenuCopyPrompt => 'プロンプトとして';

  @override
  String get prMenuCopyNumber => 'プルリクエスト番号';

  @override
  String get prMenuCopyAppLink => 'アプリのリンク';

  @override
  String get prMenuCopyTitleLink => 'タイトルを Markdown リンクとしてコピー';

  @override
  String get prMenuCopyBranch => 'ブランチ名';

  @override
  String get prMenuCopyCheckout => 'チェックアウトコマンド';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge の URL';
  }

  @override
  String get prMenuRemindMe => 'リマインダーを設定';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return '入力例: $clock、$days、$weeks…';
  }

  @override
  String get prReminderInAnHour => '1時間後';

  @override
  String get prReminderInThreeHours => '3時間後';

  @override
  String get prReminderTomorrow => '明日';

  @override
  String get prReminderNextWeek => '来週';

  @override
  String get prReminderNextMonth => '1か月後';

  @override
  String prReminderAt(String time) {
    return '$time にリマインド';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return '$clock や $days のような時刻を入力してください';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2日';

  @override
  String get prReminderExampleWeeks => '5週間後';

  @override
  String get prReminderInputRelativeMarkers => '後|あと';

  @override
  String get prReminderInputMinutes => '分|分間';

  @override
  String get prReminderInputHours => '時間';

  @override
  String get prReminderInputDays => '日|日間';

  @override
  String get prReminderInputWeeks => '週|週間';

  @override
  String get prReminderInputMonths => 'か月|ヶ月|ヵ月|か月間|ヶ月間';

  @override
  String get prReminderInputOne => '一';

  @override
  String get prReminderInputToday => '今日|きょう|本日';

  @override
  String get prReminderInputTomorrow => '明日|あした|あす';

  @override
  String get prReminderInputNextWeek => '来週|らいしゅう|次週|次の週';

  @override
  String get prReminderInputWeekdayLeadIns => '次の|来週の';

  @override
  String get prReminderInputAt => '-';

  @override
  String get prReminderInputClockMarkers => '時';

  @override
  String get prReminderInputNoon => '正午|昼|ひる|お昼';

  @override
  String get prReminderInputMidnight => '真夜中|零時';

  @override
  String get prReminderInputMorning => '朝|朝方';

  @override
  String get prReminderInputAfternoon => '昼過ぎ|昼下がり';

  @override
  String get prReminderInputEvening => '夜|今夜|晩|夕方';

  @override
  String prReminderSetFor(String time) {
    return '$time にリマインダーを設定しました';
  }

  @override
  String get prReminderCancel => 'リマインダーを取り消す';

  @override
  String get prReminderCancelled => 'リマインダーを取り消しました';

  @override
  String prReminderFailed(String error) {
    return 'リマインダーを保存できませんでした: $error';
  }

  @override
  String get prTitle => 'PR タイトル';

  @override
  String get reviewCommentHint => '承認をクリックするか、コメントやリアクションを追加してください…';

  @override
  String get nothingToPreview => 'プレビューするものはありません';

  @override
  String get previousMatch => '前の一致 (⇧↵)';

  @override
  String get priorityReviewsDescription => '優先レビューとリポジトリの概要です。';

  @override
  String get prsCreated => '作成したPR';

  @override
  String get prsMerged => 'マージしたPR';

  @override
  String get publishToGithub => 'GitHubに公開';

  @override
  String get published => '公開済み';

  @override
  String get pullRequestApproved => 'プルリクエスト承認済み';

  @override
  String get pullRequests => 'プルリクエスト';

  @override
  String get questionLabel => '質問';

  @override
  String get queued => 'キュー待ち';

  @override
  String get react => 'リアクション';

  @override
  String get readerPreferences => 'リーダー設定';

  @override
  String get reasoningEffort => '推論の程度';

  @override
  String get recommendLabel => '推奨';

  @override
  String recordingFromDevice(String device) {
    return '$deviceから録音しています。';
  }

  @override
  String get redownload => '再ダウンロード';

  @override
  String get redownloadEmbeddingModel => '埋め込みモデルを再ダウンロードしますか？';

  @override
  String get redownloadVoiceModel => '音声モデルを再ダウンロードしますか？';

  @override
  String get refinePlan => 'プランを改善';

  @override
  String get refresh => '更新';

  @override
  String get refreshAll => 'すべて更新';

  @override
  String get refreshAllFeeds => 'すべてのフィードを更新';

  @override
  String get reject => '却下';

  @override
  String get rejected => '却下済み';

  @override
  String get reload => '再読み込み';

  @override
  String get remove => '削除';

  @override
  String get removeBookmark => 'ブックマークを削除';

  @override
  String get removeEmbeddingModel => '埋め込みモデルを削除しますか？';

  @override
  String get removeLogo => 'ロゴを削除';

  @override
  String get removeRepoFromWorkspace => 'ワークスペースからリポジトリを削除しますか？';

  @override
  String get removeVoiceModel => '音声モデルを削除しますか？';

  @override
  String get removed => '削除済み';

  @override
  String get renamed => '名前を変更済み';

  @override
  String get reopen => '再オープン';

  @override
  String get resolve => '解決';

  @override
  String get replyEllipsis => '返信…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$nameはこのワークスペースから削除されます。ディスク上のローカルファイルは変更しません。';
  }

  @override
  String get repoNoAccessBadge => 'アクセスなし';

  @override
  String reposCount(int count) {
    return 'リポジトリ ($count)';
  }

  @override
  String get reposDescription => 'このワークスペースが対象とするローカルのチェックアウトです。';

  @override
  String get repositories => 'リポジトリ';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のリポジトリ',
      one: '1件のリポジトリ',
    );
    return '$_temp0を追加できませんでした: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のリポジトリを追加しました',
      one: 'リポジトリを追加しました',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'リポジトリ設定';

  @override
  String get repositoryName => 'リポジトリ名';

  @override
  String get requestChanges => '変更をリクエスト';

  @override
  String get requested => 'リクエスト済み';

  @override
  String get requestedChanges => '変更リクエスト';

  @override
  String get requirements => '要件';

  @override
  String get reset => 'リセット';

  @override
  String get resolved => '解決済み';

  @override
  String get enclosedTerminalTitle => '囲い込みターミナル';

  @override
  String get enclosedTerminalStart => 'シェルを開く';

  @override
  String get enclosedTerminalStartHint =>
      'このシェルは、この会話用の使い捨てVM内で実行されます。アプリ起動時ではなく、開いたときに起動します。';

  @override
  String get terminalStreamReconnecting => 'ストリームが中断されました — 再接続中…';

  @override
  String get terminalStreamError => 'ストリームエラー:';

  @override
  String get terminalShellExited => 'シェルが終了しました';

  @override
  String get restartShell => 'シェルを再起動';

  @override
  String get retry => '再試行';

  @override
  String get review => 'レビュー';

  @override
  String get reviewedByMe => '自分がレビュー済み';

  @override
  String get reviewers => 'レビュアー';

  @override
  String get roleLabel => 'ロール';

  @override
  String get ruleHint => 'ポリシールール（Markdown対応）';

  @override
  String get ruleLabel => 'ルール';

  @override
  String get running => '実行中';

  @override
  String get runningLabel => '実行中';

  @override
  String get runs => '実行';

  @override
  String get sandboxBackendNativeLabel => 'ネイティブサンドボックス';

  @override
  String get sandboxBackendMicrovmLabel => '囲い込みVM';

  @override
  String get sandboxBackendNoneLabel => '分離なし';

  @override
  String get sandboxLinuxInstall =>
      'Linux/WSL2のネイティブサンドボックスはbubblewrapを使用します。次のコマンドでインストールしてください:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'macOSではネイティブサンドボックスが組み込まれています。Apple Seatbelt（`sandbox-exec`）を使用します。インストールは不要です。';

  @override
  String get sandboxUnsupported =>
      'このプラットフォームでは、ネイティブサンドボックスはまだサポートされていません。「分離なし」にフォールバックします。';

  @override
  String get sandboxingDisabledDescription =>
      'エージェントはホスト上でフル環境のまま直接実行されます。推奨しません。';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'すべてのエージェント呼び出しは $backend 経由で実行されます。';
  }

  @override
  String get save => '保存';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get adapterArguments => '追加引数';

  @override
  String get adapterArgumentsHint => '追加のCLIフラグ（例: --yolo）';

  @override
  String get addVariable => '変数を追加';

  @override
  String get environmentVariables => '環境変数';

  @override
  String get environmentVariablesDescription =>
      'このアダプターに渡すカスタム環境変数です（例: APIキー）。キーチェーンに保存されます。';

  @override
  String get variableKey => 'キー';

  @override
  String get variableValue => '値';

  @override
  String get savingEllipsis => '保存中…';

  @override
  String get scopeDiffToCommits => 'コミットでdiffの範囲を指定 — Shiftクリックで範囲選択';

  @override
  String get noPrsMatchSearch => '一致するプルリクエストはありません';

  @override
  String get searchFactsHint => 'ファクトを検索...';

  @override
  String get searchFonts => 'フォントを検索…';

  @override
  String get searchGifs => 'GIFを検索';

  @override
  String get searchGifsHint => 'KLIPYを検索';

  @override
  String get searchInDiffHint => 'diffを検索…';

  @override
  String get searchPlaceholder => '検索…';

  @override
  String get searching => '検索中…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count秒前',
      one: '1秒前',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => '会話を選択';

  @override
  String get selectLabel => '選択';

  @override
  String get semanticSearch => 'セマンティック検索';

  @override
  String get send => '送信';

  @override
  String get sendFirstMessage => '最初のメッセージを送信';

  @override
  String get sendMessage => 'メッセージを送信';

  @override
  String setGithubLinkDescription(String name) {
    return '$nameのGitHubオーナーとリポジトリ名を設定します。Markdown内の #123 のようなPRやIssueの参照を解決するために使います。';
  }

  @override
  String get setLabel => '設定';

  @override
  String get settingsLabel => '設定';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageDescription => 'アプリの言語を選択します。';

  @override
  String get showNativeNotifications => 'イベントのシステム通知を表示します。';

  @override
  String get signedIn => 'サインインしました。';

  @override
  String signedInAs(String username) {
    return '$usernameとしてサインインしています。';
  }

  @override
  String get skillNameRequired => 'スキル名は必須です。';

  @override
  String skillSaved(String name) {
    return 'スキル「$name」を保存しました。';
  }

  @override
  String get skillsSourcesTab => 'ソース';

  @override
  String get skillsGroupWorkspace => 'ワークスペース';

  @override
  String get skillsGroupRepositories => 'リポジトリ';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'このスキルは $repo に含まれるため、変更はそちらで行います。このワークスペースのすべての実行で使えます。';
  }

  @override
  String get skillSourcesDisclaimer =>
      'スキルは追加したGitHubリポジトリからインストールされます。リポジトリのメタデータは信頼できません。実際の安全性の判断はウイルス対策スキャンに基づきます。';

  @override
  String get skillSourcesEmpty => 'スキルリポジトリはありません';

  @override
  String get skillSourcesEmptyHint => 'GitHubリポジトリを追加してスキルを閲覧します。';

  @override
  String get skillSourceAdd => 'リポジトリを追加';

  @override
  String get skillSourceAddTitle => 'スキルリポジトリを追加';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'GitHubリポジトリのURL（https://github.com/owner/repo）を入力してください。';

  @override
  String skillSourceAdded(String repo) {
    return 'リポジトリ$repoを追加しました。';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'リポジトリ$repoはすでに追加されています。';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'リポジトリ$repoを削除しました。';
  }

  @override
  String get skillSourceRemove => '削除';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return '$repoを削除しますか？';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'インストール済みのスキルはそのまま残ります。削除されるのはリポジトリカタログのみです。';

  @override
  String get skillSourceNoSkills =>
      'このリポジトリにスキルが見つかりませんでした（スキルはSKILL.mdを含むディレクトリです）。';

  @override
  String get skillSourceRefresh => '更新';

  @override
  String get skillSourceInstalledBadge => 'インストール済み';

  @override
  String get skillSourceUpdateBadge => '更新あり';

  @override
  String get skillSourceSlugTaken => '使用中の名前';

  @override
  String skillSourceFilesCount(num count) {
    return '$count個のファイル';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'このスキルにはREADMEがありません。';

  @override
  String get skillSourceNoMatches => 'フィルターに一致するスキルはありません。';

  @override
  String get skillUpdateAction => '更新';

  @override
  String get skillUninstallAction => 'アンインストール';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return '「$slug」をアンインストールしますか？';
  }

  @override
  String skillUninstalled(String slug) {
    return 'スキル「$slug」をアンインストールしました。';
  }

  @override
  String get skillFindingLine => '行';

  @override
  String get skillInstallAnywayOverride => 'リスクを理解したうえでインストールする';

  @override
  String skillInstalled(String slug) {
    return 'スキル「$slug」をインストールしました。';
  }

  @override
  String get skillPreviewCapabilities => '機能';

  @override
  String get skillPreviewFindings => '検出結果';

  @override
  String get skillPreviewGuardedActions => 'ガード対象の操作';

  @override
  String get skillPreviewLlmReviewed => 'LLMレビュー済み';

  @override
  String get skillPreviewNoCapabilities => '機能は宣言されていません。';

  @override
  String get skillPreviewNoFindings => '検出結果はありません。';

  @override
  String get skillPreviewScanning => 'スキルをスキャンしています…';

  @override
  String get skillPreviewVerdictLabel => 'スキャン判定';

  @override
  String get skillPreviewVerdictPass => '合格';

  @override
  String get skillPreviewVerdictQuarantine => '隔離';

  @override
  String get skillPreviewVerdictWarn => '警告';

  @override
  String get skillQuarantineWarning =>
      'このスキルはスキャナーによって隔離されました。インストールすると、お使いのマシンでコードが実行されます。ソースを信頼し、検出結果を確認した場合のみ続行してください。';

  @override
  String get skillNotScanned => '未スキャン';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => '手動';

  @override
  String get skillOriginRuntimeLocal => 'ランタイムローカル';

  @override
  String get skillRulesStale => 'スキャンが古い';

  @override
  String get skillSaveAnywayOverride => 'リスクを理解したうえで保存する';

  @override
  String get skillSaveBlockedBody => '何も書き込まれる前にコンテンツがブロックされました。';

  @override
  String get skillSaveBlockedTitle => 'スキャンゲートにより保存がブロックされました';

  @override
  String get skillScanAction => 'スキャン';

  @override
  String get skillScanAll => 'すべてスキャン';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass件合格 · $warn件警告 · $quarantine件隔離';
  }

  @override
  String get skillStateDrifted => 'インストール後に変更';

  @override
  String get skillStateUnmanaged => '未管理';

  @override
  String get skillSeverityBlocked => 'ブロック';

  @override
  String get skillSeverityWarn => '警告';

  @override
  String get skillsInstalledTab => 'インストール済み';

  @override
  String get skills => 'スキル';

  @override
  String get skipAcceptRisk => 'スキップ（リスクを承諾）';

  @override
  String get skipForNow => '今はスキップ';

  @override
  String get skipSandboxing => 'サンドボックスをスキップ';

  @override
  String get skipSandboxingDialogContent =>
      'サンドボックスをスキップしますか？エージェントが隔離なしでシステム上のコードを実行できるようになります。';

  @override
  String get somethingWentWrong => '問題が発生しました';

  @override
  String sourceCount(int count) {
    return '$count件のソース';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count件のソース';
  }

  @override
  String get splitDiff => '左右分割diff';

  @override
  String get startLabel => '開始';

  @override
  String get startOnAppLaunch => 'アプリ起動時に開始';

  @override
  String get statusLabel => 'ステータス';

  @override
  String get onboardingStepConnect => '接続';

  @override
  String get onboardingStepWorkspace => 'ワークスペース';

  @override
  String get onboardingStepSandbox => 'サンドボックス';

  @override
  String get onboardingStepVoice => '音声';

  @override
  String get stop => '停止';

  @override
  String get stopped => '停止済み';

  @override
  String get success => '成功';

  @override
  String get successLabel => '成功';

  @override
  String get suggestion => '提案';

  @override
  String get suggestLabel => '提案';

  @override
  String get superseded => '置き換え済み';

  @override
  String get systemDefault => 'システムのデフォルト';

  @override
  String get systemFonts => 'システムフォント';

  @override
  String get systemPrompt => 'システムプロンプト';

  @override
  String get talkToControlCenter => 'Control Centerに話しかけます。';

  @override
  String get taskMentionSection => 'タスク';

  @override
  String get testLabel => 'テスト';

  @override
  String get theme => 'テーマ';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeSystem => 'システム';

  @override
  String get thisCannotBeUndone => 'この操作は取り消せません。';

  @override
  String get ticketLabel => 'チケット';

  @override
  String get titleLabel => 'タイトル';

  @override
  String get todayLabel => '今日';

  @override
  String get topic => 'トピック';

  @override
  String get topicHint => '例: Tech Stack、Design System';

  @override
  String get totalRuns => '合計実行回数';

  @override
  String trackingParamsCount(int count) {
    return 'トラッキングパラメータ $count 件';
  }

  @override
  String get typeCommandOrSearch => 'コマンドを入力するか検索…';

  @override
  String get typography => 'タイポグラフィ';

  @override
  String get unavailable => '利用不可';

  @override
  String get unifiedDiff => 'ユニファイドdiff';

  @override
  String get unknownAuthor => '不明';

  @override
  String get updateLabel => '更新';

  @override
  String get updateToken => 'トークンを更新';

  @override
  String updatedDaysAgo(int count) {
    return '$count日前に更新';
  }

  @override
  String updatedHoursAgo(int count) {
    return '$count時間前に更新';
  }

  @override
  String get updatedJustNow => 'たった今更新';

  @override
  String updatedMinutesAgo(int count) {
    return '$count分前に更新';
  }

  @override
  String get useSandbox => 'サンドボックスを使用';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      '空のままにすると、アプリのデフォルトUser-Agentを使用します。一部のサイトはブラウザ以外のUser-Agentをブロックします。';

  @override
  String get usingSystemDefaultMicrophone => 'システムのデフォルトマイクを使用しています。';

  @override
  String get viewLabel => '表示';

  @override
  String get viewLogs => 'ログを表示';

  @override
  String voiceInstallFailed(String error) {
    return 'インストールに失敗しました: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      '未インストールです。初回のみ約200 MBをダウンロードし、以降はすべて端末上で動作します。';

  @override
  String get voiceModelNotInstalledLabel => '音声モデルがインストールされていません。';

  @override
  String get voiceRedownloadBody =>
      '既存のモデルファイルを削除し、約200 MBのアーカイブを再ダウンロードします。ダウンロードが完了するまで音声文字起こしは利用できません。';

  @override
  String get voiceRemoveBody => '再インストールするまで音声文字起こしは無効になります。いつでも再インストールできます。';

  @override
  String get voiceTranscription => '音声文字起こし';

  @override
  String get weakIsolationDescription => '弱い分離 — 名前空間の境界のみで、カーネル境界はありません。';

  @override
  String get whenOffServerStaysStopped => 'オフの場合、サーバーは起動するまで停止したままです。';

  @override
  String get speechModel => '音声モデル';

  @override
  String get speechModelHint => '会議の文字起こしとコンポーザーのマイクで使用します。';

  @override
  String get voiceModelInstalled => 'インストール済みです。会議の文字起こしとコンポーザーのマイクボタンに使用します。';

  @override
  String get meetingMicSilentWarning =>
      'マイクがミュートになっている可能性があります — 他の人が話していますが、マイクに音声が届いていません。';

  @override
  String get meetingSummaryPrivacyNotice =>
      '録音と文字起こしはこのマシン上に留まります。要約はエージェントが作成するため、クラウドモデルを使う場合は文字起こしとメモがそのプロバイダーに送信されます。';

  @override
  String get meetingTemplates => '会議メモのテンプレート';

  @override
  String get meetingTemplatesHint =>
      'ミーティングの種類に合わせてAIの要約を整えます。有効なテンプレートは、新規と再実行の要約に適用されます。';

  @override
  String get meetingTemplateActive => '有効なテンプレート';

  @override
  String get meetingTemplateAdd => 'テンプレートを追加';

  @override
  String get meetingTemplateNewTitle => '新しいテンプレート';

  @override
  String get meetingTemplateEditTitle => 'テンプレートを編集';

  @override
  String get meetingTemplateNameLabel => '名前';

  @override
  String get meetingTemplateNameHint => '例: スプリントレビュー';

  @override
  String get meetingTemplateInstructionsLabel => '指示';

  @override
  String get meetingTemplateInstructionsHint =>
      'AIはこれらのメモをどのように構成し、何を強調すべきですか？';

  @override
  String get agentAssistant => 'アシスタント';

  @override
  String get workingMemory => 'ワーキングメモリ';

  @override
  String get workspaceName => 'ワークスペース名';

  @override
  String get workspaceScopedSkills => 'エージェントに添付される、ワークスペーススコープのスキルファイルです。';

  @override
  String get workspaces => 'ワークスペース';

  @override
  String get conversationWorkingMemoryHint => 'この会話の実行が、ターンをまたいで保つメモ、気づき、計画…';

  @override
  String get writeSkillContent => 'スキルの内容をここに書く（Markdown）…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年前',
      one: '1年前',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => '昨日';

  @override
  String get focusModeStart => 'フォーカスセッションを開始';

  @override
  String get focusModeConfigTitle => 'フォーカスセッションを開始';

  @override
  String get focusModeGoalLabel => '目標';

  @override
  String get focusModeGoalHint => '何に取り組んでいますか？';

  @override
  String get focusModeDurationLabel => '時間';

  @override
  String get focusModeBlockNotifications => '通知をブロック';

  @override
  String get focusModeStartButton => '開始';

  @override
  String get focusModeFloat => 'バーに最小化';

  @override
  String get dismiss => '閉じる';

  @override
  String get acceptAndResolve => '承認して解決';

  @override
  String reviewFatigueWarning(int minutes) {
    return '$minutes分レビューしています。研究によると、60分を超えるとレビュー品質が低下することがあります。休憩を検討してください。';
  }

  @override
  String get notificationSound => '通知音';

  @override
  String get notificationSoundDescription => '通知の表示時に再生される音です。';

  @override
  String get notificationSoundNone => 'なし';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'やさしいPing';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'ベル';

  @override
  String get notificationSoundDeskBell => '卓上ベル';

  @override
  String get notificationSoundMessageLanded => 'メッセージ着信';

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
  String get notificationSoundTest => 'テスト';

  @override
  String get notificationVolume => '音量';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'このワークスペースに @$login のPRはありません';
  }

  @override
  String get usersLabel => 'ユーザー';

  @override
  String get mergePullRequest => 'プルリクエストをマージ';

  @override
  String get forceMergePullRequest => 'プルリクエストを強制マージ';

  @override
  String get bypassAndMerge => 'バイパスしてマージ';

  @override
  String get resolveConflicts => 'コンフリクトを解決';

  @override
  String get reviewAgain => 'もう一度レビュー';

  @override
  String get prRailActionsLabel => 'プルリクエストの操作';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のコミットがスカッシュされます',
      one: '1件のコミットがスカッシュされます',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return '$head を $base にマージします';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$total 個のファイルのうち $viewed 個を確認済み';
  }

  @override
  String get closePullRequest => 'プルリクエストをクローズ';

  @override
  String get closePullRequestConfirm => 'このプルリクエストをクローズしてもよろしいですか？';

  @override
  String get stackedPullRequests => 'スタックされたプルリクエスト';

  @override
  String partOfStack(int position, int total) {
    return 'スタックの一部（$position / $total）';
  }

  @override
  String get createStack => 'スタックを作成';

  @override
  String get createStackDialogTitle => 'プルリクエストスタックを作成';

  @override
  String createStackDialogBody(int count) {
    return 'これらの$count件のプルリクエストを下から順にスタックします:';
  }

  @override
  String get createStackInvalidSelection =>
      'スタックを作成するには、同じリポジトリからプルリクエストを2件以上選択してください';

  @override
  String get createStackNotAChain =>
      '選択したプルリクエストはチェーンになっていません。各プルリクエストのベースブランチは、直前のヘッドブランチである必要があります';

  @override
  String get createStackAlreadyStacked => '選択したプルリクエストの一部はすでにスタックに含まれています';

  @override
  String get stackCreated => 'スタックを作成しました';

  @override
  String get stackCreationFailed => 'スタックを作成できませんでした';

  @override
  String get squashAndMerge => 'スカッシュしてマージ';

  @override
  String get createMergeCommit => 'マージコミットを作成';

  @override
  String get rebaseAndMerge => 'リベースしてマージ';

  @override
  String get mergeMethod => 'マージ方法';

  @override
  String get commitTitle => 'コミットタイトル';

  @override
  String get commitDescription => 'コミットの説明';

  @override
  String get pullRequestMerged => 'プルリクエストをマージしました';

  @override
  String get pullRequestClosed => 'プルリクエストをクローズしました';

  @override
  String failedToMergePr(String error) {
    return 'マージできませんでした: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'クローズできませんでした: $error';
  }

  @override
  String get markReadyForReview => 'レビュー待ちにする';

  @override
  String get markReadyForReviewConfirm =>
      'このプルリクエストは下書きを解除します。レビュアーに通知され、必須チェックがマージをゲートし、準備完了のプルリクエストを監視する自動化が実行されます。';

  @override
  String get convertToDraft => '下書きに変換';

  @override
  String get convertToDraftConfirm =>
      'このプルリクエストは下書きに戻ります。保留中のレビュー依頼は取り下げられ、再度レビュー待ちにするまでマージできません。';

  @override
  String get pullRequestMarkedReady => 'プルリクエストをレビュー待ちにしました';

  @override
  String get pullRequestConvertedToDraft => 'プルリクエストを下書きに変換しました';

  @override
  String failedToMarkPrReady(String error) {
    return 'レビュー待ちにできませんでした: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return '下書きに変換できませんでした: $error';
  }

  @override
  String get checksFailing => 'チェックが失敗しています';

  @override
  String get reviewsPending => '一部のレビューが保留中です';

  @override
  String get mergeConflictsWithBase => 'このブランチには解決が必要なコンフリクトがあります';

  @override
  String get branchOutOfDateWithBase => 'このブランチはベースブランチより古くなっています';

  @override
  String get mergeBlockedByBranchProtection => 'ブランチ保護によりこのマージはブロックされています';

  @override
  String get confirm => '確認';

  @override
  String get trustedSitesSectionTitle => '信頼済みサイト';

  @override
  String get trustedSitesEmpty =>
      '信頼済みサイトはありません。ドメインを追加すると、そのサイトのブロックを無効にできます。';

  @override
  String get addTrustedSite => '信頼済みサイトを追加';

  @override
  String get removeTrustedSite => '削除';

  @override
  String get disableBlockingForThisSite => 'このサイトのブロックを無効にする';

  @override
  String get enableBlockingForThisSite => 'このサイトのブロックを有効にする';

  @override
  String get enterDomainHint => '例: example.com';

  @override
  String get invalidDomain => '有効なドメインを入力してください（例: example.com）';

  @override
  String get pageLoadTimedOut => 'ページの読み込みがタイムアウトしました。再読み込みするか、ブラウザで開いてください。';

  @override
  String get pipelinesScreenTitle => 'パイプライン';

  @override
  String get pipelinesScreenSubtitle => '宣言的な複数ステップのエージェントワークフロー';

  @override
  String get pipelinesRunPipeline => 'パイプラインを実行';

  @override
  String get pipelineRunLauncherTitle => 'パイプラインを実行';

  @override
  String get pipelineRunSubtitle => 'パイプラインを選び、入力を埋めて実行を開始します。';

  @override
  String get pipelineRunNoInputsBadge => '入力なし';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の入力',
      one: '1 件の入力',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'このパイプラインに入力はありません。';

  @override
  String get pipelineRunSubmit => 'パイプラインを実行';

  @override
  String get pipelineRunCouldNotStart => '実行を開始できませんでした。';

  @override
  String pipelineRunStarted(String name) {
    return '$name を開始しました';
  }

  @override
  String get pipelineRunEmptyTitle => '実行できるパイプラインがありません';

  @override
  String get pipelineRunEmptyHint =>
      'パイプラインを有効にし、エディターで手動実行をオンにすると、ここから起動できます。';

  @override
  String get pipelineRunManagePipelines => 'パイプラインを管理';

  @override
  String get pipelineRunSettingsConcurrencyTitle => '同時実行';

  @override
  String get pipelineRunSettingsMaxParallel => '最大並列実行数';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      '空欄にすると無制限です。枠が空くまで、追加の実行はキューで待機します。';

  @override
  String get pipelineRunSettingsMaxParallelHint => '無制限';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      '1以上の整数を入力するか、無制限にする場合は空欄にしてください。';

  @override
  String get pipelineRunSettingsCostCap => '実行ごとのコスト上限';

  @override
  String get pipelineRunSettingsCostCapHint => '上限なし';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      '単位はドルです。上限に達した実行は、誰かが上限を引き上げるまで保留されます。空欄にすると上限なしになります。';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return '0 より大きく $ceiling 以下の金額を入力するか、空欄にしてください。';
  }

  @override
  String get pipelineRunSettingsInputsTitle => '入力';

  @override
  String get pipelineRunSettingsAddInput => '入力を追加';

  @override
  String get pipelineRunSettingsNoInputs => '入力はまだありません。';

  @override
  String get pipelineInputEditTitle => '入力フィールド';

  @override
  String get pipelineInputKeyLabel => 'キー';

  @override
  String get pipelineInputKeyHelp => '値が保存されるステートキーです（例: repo_full_name）。';

  @override
  String get pipelineInputLabelLabel => 'ラベル';

  @override
  String get pipelineInputTypeLabel => 'タイプ';

  @override
  String get pipelineInputOptionsLabel => 'オプション（カンマ区切り）';

  @override
  String get pipelineInputDefaultLabel => 'デフォルト値';

  @override
  String get pipelineInputPlaceholderLabel => 'プレースホルダー';

  @override
  String get pipelineInputHelpLabel => 'ヘルプテキスト';

  @override
  String get pipelineInputRequiredLabel => '必須';

  @override
  String get pipelineInputTypeText => 'テキスト';

  @override
  String get pipelineInputTypeMultiline => '複数行テキスト';

  @override
  String get pipelineInputTypeNumber => '数値';

  @override
  String get pipelineInputTypeBoolean => 'トグル';

  @override
  String get pipelineInputTypeSelect => '選択';

  @override
  String get pipelineRunsEmpty => 'パイプラインの実行はまだありません';

  @override
  String get pipelineRunsEmptyHint => '「パイプラインを実行」をクリックして開始します。';

  @override
  String get pipelinesNoSteps => 'ステップはまだ記録されていません';

  @override
  String get pipelinesNoActiveWorkspace => 'パイプラインを表示するにはワークスペースを選択してください';

  @override
  String pipelinesLoadError(String error) {
    return 'パイプラインの読み込みに失敗しました: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'パイプラインの開始に失敗しました: $error';
  }

  @override
  String get pipelineStatusPending => '保留中';

  @override
  String get pipelineStatusQueued => 'キュー済み';

  @override
  String get pipelineStatusRunning => '実行中';

  @override
  String get pipelineStatusSuspended => '一時停止';

  @override
  String get pipelineStatusCompleted => '完了';

  @override
  String get pipelineStatusFailed => '失敗';

  @override
  String get pipelineStatusCancelled => 'キャンセル済み';

  @override
  String get pipelineStatusSkipped => 'スキップ済み';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed / $total ステップ';
  }

  @override
  String get pipelineStepStarted => '開始';

  @override
  String get pipelineStepFinished => '終了';

  @override
  String get pipelineStepDurationLabel => '所要時間';

  @override
  String get pipelineStepError => 'エラー';

  @override
  String get pipelineStepInput => '入力';

  @override
  String get pipelineStepOutput => '出力';

  @override
  String get pipelineStepNotExecuted => '未実行';

  @override
  String pipelineRunFailedAtStep(String step) {
    return '$step で失敗';
  }

  @override
  String get pipelineRunTriggerManual => '手動';

  @override
  String get pipelineStepSkippedReason => 'スキップ済み';

  @override
  String get pipelineStepPriorAttempts => '以前の試行';

  @override
  String get pipelineStepAttemptLabel => '試行';

  @override
  String pipelineStepAttemptN(int number) {
    return '試行 $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => '中断';

  @override
  String get pipelineRunColumnPipeline => 'パイプライン';

  @override
  String get pipelineRunColumnDuration => '所要時間';

  @override
  String get pipelineRunQueueNext => '次';

  @override
  String pipelineRunQueuePosition(int position) {
    return 'キュー $position 番目';
  }

  @override
  String get pipelineRunColumnStarted => '開始';

  @override
  String pipelineRunRerunAgo(String time) {
    return '再実行 $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return '試行 $number';
  }

  @override
  String get pipelineRunAttempts => '試行';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return '試行 $number / $total';
  }

  @override
  String get pipelineRunLatestAttempt => '最新の試行';

  @override
  String pipelineRunFirstStarted(String time) {
    return '初回開始 $time';
  }

  @override
  String get pipelineRunFilterAll => 'すべて';

  @override
  String get pipelineRunFilterEmpty => 'このフィルターに一致する実行はありません';

  @override
  String get relativeJustNow => 'たった今';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分前',
      one: '1分前',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間前',
      one: '1時間前',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日前',
      one: '1日前',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'パイプライン';

  @override
  String get pipelinesTitle => 'パイプライン';

  @override
  String get pipelinesSubtitle =>
      'エージェントの実行、チェック、承認をつなぐパイプラインを、ドラッグ＆ドロップで編集します。';

  @override
  String get pipelinesNew => '新しいパイプライン';

  @override
  String get pipelinesEmpty => 'パイプラインはまだありません。作成して始めましょう。';

  @override
  String get pipelineBuiltInBadge => '組み込み';

  @override
  String get pipelineDuplicate => '複製';

  @override
  String pipelineCopyName(String name) {
    return '$name (コピー)';
  }

  @override
  String get pipelineMoreActions => 'その他の操作';

  @override
  String get pipelineReadOnlyNotice => '組み込みのパイプラインは読み取り専用です。変更するには複製してください。';

  @override
  String get pipelineAlwaysOn => '常に有効です。他の機能はこのパイプラインに依存しています。';

  @override
  String get pipelineTriggerLabel => 'トリガー';

  @override
  String get pipelineDeleteConfirmTitle => 'パイプラインを削除しますか？';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'パイプライン $name を削除しますか？この操作は取り消せません。';
  }

  @override
  String get pipelineEditorSubtitle => 'サイドバーからノード種別をキャンバスにドラッグし、接続してください。';

  @override
  String get unsavedChanges => '未保存の変更';

  @override
  String get nodeLibraryTitle => 'ノードライブラリ';

  @override
  String get nodeLibraryHint => '項目をキャンバスにドラッグするとノードが追加されます。';

  @override
  String get editorEmptyCanvas => 'ライブラリからノードをドラッグして開始してください。';

  @override
  String get pipelineWhenThisHappens => 'これが起きたとき';

  @override
  String get pipelineDoThis => 'これを実行';

  @override
  String get pipelineTidyUp => 'レイアウトを整える';

  @override
  String get pipelineEditorHint => 'ステップをドラッグして配置 · ハンドルをドラッグして接続';

  @override
  String get pipelineRemoveConnection => '接続を削除';

  @override
  String get pipelineDragToConnect => 'ドラッグして接続';

  @override
  String get pipelineNewDefaultName => '新しいパイプライン';

  @override
  String get nodeCategoryTriggers => 'トリガー';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'トリガーを追加';

  @override
  String get nodeConfigTitle => 'ノード設定';

  @override
  String get nodeConfigLabel => 'ラベル';

  @override
  String get nodeSectionSubPipeline => 'サブパイプライン';

  @override
  String get nodeConfigCallPipeline => '実行するパイプライン';

  @override
  String get nodeConfigCallPipelineHint => 'パイプラインを選択…';

  @override
  String get nodeConfigCallPipelineMissing => 'このステップには実行するパイプラインが必要です。';

  @override
  String get nodeConfigCallNoPipeline => 'パイプラインが未選択';

  @override
  String get nodeConfigCallInputsHelp =>
      '呼び出されたパイプラインの開始時の値です。値を入力するか、二重波括弧のプレースホルダーで実行元の値を渡せます。プレースホルダーだけの場合は値をそのまま渡すため、リストはリストのままになります。同名の入力キーより優先されます。';

  @override
  String get nodeConfigCallInputName => '入力名';

  @override
  String get nodeConfigCallInputValue => '値';

  @override
  String get pipelineNodeSectionPrompt => 'プロンプト';

  @override
  String get pipelineAgentsSection => 'エージェント';

  @override
  String get pipelineAgentsNoneLinked =>
      '連携されたエージェントノードはありません。エージェントノードのポートからこのノードの下端へドラッグすると連携できます。';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return '次で実行: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault => 'ワークスペースの既定のモデル';

  @override
  String get pipelineAgentModelUnsetDefault => 'ワークスペースの既定のモデル';

  @override
  String get pipelineAgentModelUnsetLinked => '連携されたエージェントのモデル';

  @override
  String get pipelineAgentSkillsAllShort => 'すべてのスキル';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'スキル$count件',
      zero: 'スキルなし',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'ここで定義';

  @override
  String get pipelineAgentDefineHereHelp =>
      '連携したエージェントノードに重ねて適用されます。そのプロンプトは連携先の後に続き、モデルは優先され、スキルは連携先のものに追加されます。';

  @override
  String get pipelineAgentsNotAnAgent => 'このパイプラインのエージェントノードではありません';

  @override
  String get pipelineAgentsMoveUp => '上へ移動';

  @override
  String get pipelineAgentsMoveDown => '下へ移動';

  @override
  String get pipelineAgentsOpen => 'ノードを表示';

  @override
  String get pipelineAgentsUnlink => '連携解除';

  @override
  String get pipelineAgentNodeTitle => 'エージェント';

  @override
  String get pipelineAgentEyebrow => 'エージェント';

  @override
  String get pipelineAgentDragToLink => 'このエージェントを連携するには、ノードにドラッグ';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'エージェントノード $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => '連携先';

  @override
  String get pipelineAgentUsedByNone => 'このエージェントを実行するノードはまだありません。';

  @override
  String get pipelineAgentName => '名前';

  @override
  String get pipelineAgentNameHint => 'レビュアー';

  @override
  String get pipelineAgentPrompt => '指示';

  @override
  String get pipelineAgentPromptHelp =>
      'このエージェントの役割と動作方法です。これを実行する各ノードのプロンプトより前に置かれます。';

  @override
  String get pipelineAgentPromptHint => 'あなたは、プルリクエストを正確性とセキュリティの観点でレビューします。';

  @override
  String get pipelineAgentModel => 'モデル';

  @override
  String get pipelineAgentSkills => 'スキル';

  @override
  String get pipelineAgentSkillsAll => 'すべてのスキルを提供';

  @override
  String get pipelineAgentSkillsAllHelp => '後から追加されたスキルも含みます。';

  @override
  String get pipelineAgentSkillsSearch => 'スキルを検索';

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
      other: '$selectedString/$totalString 選択中',
      one: '$selectedString/1 選択中',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'すべて選択';

  @override
  String get pipelineAgentSkillsSelectNone => 'すべて解除';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'ワークスペース';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty => 'ワークスペースにスキルはインストールされていません。';

  @override
  String get pipelineAgentSkillsMissingGroup => '利用できなくなりました';

  @override
  String get pipelineIssueAgentMissing =>
      'このノードはエージェントを実行しますが、名前がありません。エージェントノードを連携するか、ここで定義してください。';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return '「$name」を連携していますが、このパイプラインのエージェントノードではありません。';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'このエージェントノードには何も定義されていません。指示、モデル、スキルのいずれかを設定してください。';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'このエージェントを実行するノードがありません。エージェントを実行するノードに連携するか、削除してください。';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'このノードはエージェントを実行しないため、連携も定義もできません。';

  @override
  String get pipelineIssueAgentNodeWired =>
      'エージェントノードはフローの中で実行されません。配線する代わりに、ノードのエージェント入力に連携してください。';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '「$ref」はスキルの参照ではありません。';
  }

  @override
  String get pipelineIssueAgentModelIncomplete => 'モデルとそのプロバイダーは、一緒に選んでください。';

  @override
  String get pipelineIssueError => 'エラー';

  @override
  String get pipelineIssueWarning => '警告';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '修正が必要なノード $count 件',
      one: '修正が必要なノード 1 件',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '確認が必要なノード $count 件',
      one: '確認が必要なノード 1 件',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref（利用不可）';
  }

  @override
  String get modelFieldLabel => 'モデル';

  @override
  String get nodeSectionGoal => '予算と契約';

  @override
  String get nodeSectionData => '入力と出力';

  @override
  String get nodeSectionFlow => '実行タイミング';

  @override
  String get nodeSectionFailure => 'タイムアウトと再試行';

  @override
  String get nodeSectionOutputRules => '出力ルール';

  @override
  String get nodeSectionRetention => '保持期間';

  @override
  String get nodeSectionFilter => 'フィルター';

  @override
  String get triggerSectionTiming => 'タイミング';

  @override
  String get triggerSectionEndpoint => 'エンドポイント';

  @override
  String nodeSectionSetCount(int count) {
    return '$count 件設定済み';
  }

  @override
  String get nodeConfigStartWhen => '開始条件';

  @override
  String get nodeConfigStartWhenAny => '接続元のいずれかのステップが完了したとき';

  @override
  String get nodeConfigStartWhenAll => '接続元のすべてのステップが完了したとき';

  @override
  String nodeConfigRoomFromNode(String node) {
    return '$nodeで開く';
  }

  @override
  String get nodeConfigRoomHint => 'スペースを選択…';

  @override
  String get nodeConfigRoomHelp =>
      'このノードのエージェントが作業する場所です。実行時に Open conversation ノードが開くスペース、または既存のスペースです。';

  @override
  String get nodeConfigRoomMissing =>
      'このノードにはスペースが必要です。前に Open conversation ノードを追加するか、既存のスペースを選択してください。';

  @override
  String get nodeSectionNotification => '通知';

  @override
  String get nodeConfigNotifyTitle => 'タイトル';

  @override
  String get nodeConfigNotifyTitleHint => 'パイプライン完了';

  @override
  String get nodeConfigNotifyMessage => 'メッセージ';

  @override
  String get nodeSectionLoop => 'ループ';

  @override
  String get nodeConfigLoopList => 'ループするリスト';

  @override
  String get nodeConfigLoopListHelp =>
      'リストを保持する状態キーです。ノードはアイテムごとに一度エージェントを実行します。';

  @override
  String get nodeConfigLoopItem => 'アイテム名';

  @override
  String get nodeConfigLoopItemHelp =>
      'プロンプト内で各アイテムを指す名前です。二重波括弧のプレースホルダーとして使います。空欄の場合は item を使います。';

  @override
  String get nodeConfigInputKeys => '入力キー（カンマ区切り）';

  @override
  String get nodeConfigInputKeysHelp =>
      'このノードが参照する状態キーです。プロンプトのプレースホルダー置換に使います。';

  @override
  String get nodeConfigRepos => 'クローンするリポジトリ';

  @override
  String get nodeConfigReposHelp =>
      'このノードが会話を開始するときにクローンし、コードインデックスするリポジトリです。すべてのリポジトリを選ぶとすべてをクローンします（デフォルト）。';

  @override
  String get nodeConfigRepoBranchHint => 'ブランチ（デフォルト）';

  @override
  String get nodeConfigRepoBranchHelp =>
      '各チェックアウトの元になるブランチです。空欄にするとリポジトリ自身のデフォルトブランチを使います。ワークツリーには独自のブランチが切られるため、エージェントのコミットはこのブランチには入りません。';

  @override
  String nodeConfigReposDynamic(String entries) {
    return '保持する動的エントリ: $entries';
  }

  @override
  String get nodeConfigCreateConversation => '会話を開く';

  @override
  String get nodeConfigCreateConversationHelp =>
      '後続に複数のエージェントノードがある場合はオフにしてください。それぞれが名前付きストリームを開きます。後続が1つのエージェントノードだけのときはオンにすると、無題の会話が部屋に並んで表示されません。';

  @override
  String get nodeConfigConversationTitle => '会話名';

  @override
  String get nodeConfigConversationTitleHelp =>
      '後続のエージェントノードに同じ名前を付けると、同じストリームで動作します。デフォルトはノードのラベルです。';

  @override
  String get nodeConfigSpaceName => 'スペース名';

  @override
  String get nodeConfigSpaceNameHelp =>
      'このノードが開く部屋の名前です。プロンプトと同じ状態プレースホルダーを使えます。空欄にするとノードのラベルを使います。';

  @override
  String get nodeConfigSpaceNameHint => 'pr_number のレビュー';

  @override
  String get nodeConfigStreamTitle => '会話名';

  @override
  String get nodeConfigStreamTitleHelp =>
      'このノードのエージェントが部屋内で作業する名前付きストリームです。プロンプトと同じ状態プレースホルダーを使えます。空欄にすると、部屋の常設会話にターンが入り、ファンアウトですべてのエージェントが交互に並びます。';

  @override
  String get nodeConfigConversationTitleHint => 'アーキテクチャ分析';

  @override
  String get nodeConfigOutputKey => '出力キー';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return '後続のステップは $reference として読み取ります。';
  }

  @override
  String get variableInsert => '変数を挿入';

  @override
  String get variableNoMatch => '一致する変数がありません';

  @override
  String get variableSourceStep => 'ステップの出力';

  @override
  String get variableSourceInput => '実行時の入力';

  @override
  String get variableSourceTrigger => 'トリガー';

  @override
  String get variableSourceRun => 'すべての実行';

  @override
  String get variableSourceLoop => 'このループ';

  @override
  String variableFromStep(String step) {
    return 'ステップ $step が書き込みます';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'トリガー $trigger が送信します';
  }

  @override
  String get variableFromTriggerAny => 'トリガーが送信します';

  @override
  String variableFromInput(String input) {
    return '実行時の入力 $input。手動実行時に入力されます';
  }

  @override
  String get variableFromRun => 'すべての実行で設定されます';

  @override
  String get variableFromLoop => 'このループが処理中のアイテム';

  @override
  String get variableMayBeMissing => 'すべての実行に含まれるわけではありません。ない場合は空として読み取られます。';

  @override
  String get variableUnknown => 'このステップより前のどこでも提供されていません。空として読み取られます。';

  @override
  String get variableUnverified => 'このステップには表示されません。トリガーが送信しない限り、空として読み取られます。';

  @override
  String variableNotUpstream(String step) {
    return 'ステップ $step が書き込みますが、このステップより前には実行されません。そのステップを上流に接続してください。';
  }

  @override
  String variableFieldWarning(String names) {
    return 'ここでは利用できません: $names';
  }

  @override
  String get variableTypeText => 'テキスト';

  @override
  String get variableTypeNumber => '数値';

  @override
  String get variableTypeBoolean => '真偽値';

  @override
  String get variableTypeList => 'リスト';

  @override
  String get variableTypeObject => 'オブジェクト';

  @override
  String get nodeConfigPrompt => 'プロンプトテンプレート';

  @override
  String get nodeConfigPromptHelp => '二重波括弧のプレースホルダーで、実行時に状態から値を取り込めます。';

  @override
  String get nodeConfigScript => 'Bash スクリプト';

  @override
  String get nodeConfigScriptHelp =>
      'OS のサンドボックス内で bash -c で実行します。GH_TOKEN と GITHUB_TOKEN には、リンクされたリポジトリの読み取り専用トークンが入ります。プレースホルダーは実行前にクォートされて置換されます。';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return '$source からのルートキー';
  }

  @override
  String get conditionSectionTitle => '条件';

  @override
  String get conditionMode => 'モード';

  @override
  String get conditionModeFilesAny => 'ファイルが存在する（いずれか）';

  @override
  String get conditionModeFilesAll => 'ファイルが存在する（すべて）';

  @override
  String get conditionModeComparison => '比較';

  @override
  String get conditionModeSwitch => 'スイッチ';

  @override
  String get conditionFilePaths => 'ファイルパス';

  @override
  String get conditionFilePathsAnyHelp =>
      '1行に1パス、ベースディレクトリからの相対パスです。いずれかが存在すれば true にルーティングします。';

  @override
  String get conditionFilePathsAllHelp =>
      '1行に1パス、ベースディレクトリからの相対パスです。すべてが存在するときだけ true にルーティングします。';

  @override
  String get conditionBaseKey => 'ベースディレクトリキー';

  @override
  String get conditionBaseKeyHelp =>
      'パス解決の基準ディレクトリを持つ状態キーです（デフォルトは repo_local_path）。';

  @override
  String get conditionRecursive => 'サブディレクトリも検索';

  @override
  String get conditionNegate => '反転: 存在しないとき true にルーティング';

  @override
  String get conditionLeft => '左の値';

  @override
  String get conditionOperator => '演算子';

  @override
  String get conditionRight => '右の値';

  @override
  String get conditionSwitchKey => '切り替え対象の状態キー';

  @override
  String get conditionCases => 'ケース（カンマ区切り）';

  @override
  String get conditionCasesHelp => '値と照合するルートキーです。順に評価します。';

  @override
  String get conditionDefaultCase => 'デフォルトケース';

  @override
  String get triggerManualHelp => '実行ページに表示し、手動で開始します。';

  @override
  String get triggerKindSchedule => 'スケジュール時';

  @override
  String get triggerScheduleExprLabel => 'スケジュール（cron または every:seconds）';

  @override
  String get triggerTimezoneLabel => 'タイムゾーン（任意）';

  @override
  String get triggerCatchUpLabel => '取りこぼした実行';

  @override
  String get triggerCatchUpRunOnce => '1回実行';

  @override
  String get triggerCatchUpSkip => 'スキップ';

  @override
  String get syncHealthTitle => '同期の健全性';

  @override
  String get syncHealthNeverSynced => '未同期';

  @override
  String get syncOutcomeOk => '同期済み';

  @override
  String get syncOutcomeFailed => '失敗';

  @override
  String get syncOutcomeSkipped => 'スキップ';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count 回連続で失敗';
  }

  @override
  String get triggerWebhookHelp =>
      '署名付きの Webhook URL が生成されます。外部システムが POST すると、このパイプラインが開始されます。';

  @override
  String get triggerWebhookPathLabel => 'Webhook のパス';

  @override
  String get triggerMatchStatusLabel => 'ステータスが次のときのみ';

  @override
  String get triggerSummaryNone => 'トリガーなし';

  @override
  String triggerEverySeconds(int seconds) {
    return '$seconds 秒ごと';
  }

  @override
  String get triggerEventManual => '手動実行';

  @override
  String get triggerEventSchedule => 'スケジュール';

  @override
  String get triggerEventPrStatusChanged => 'PR のステータス変更';

  @override
  String get triggerEventExternalPr => '外部 PR がオープン';

  @override
  String get triggerEventPrPublished => 'PR が公開';

  @override
  String get triggerEventPrMerged => 'PR がマージ';

  @override
  String get triggerEventRepoAdded => 'リポジトリが追加';

  @override
  String get triggerEventCodeGraphWatch => 'ファイル変更';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '変更ファイル $count 件',
      one: '変更ファイル 1 件',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count 件';
  }

  @override
  String get pipelineRunCauseRescan => 'ディスク上で変更';

  @override
  String get pipelineRunCauseInitial => 'このチェックアウトの初回インデックス';

  @override
  String get triggerEventMessageReceived => 'メッセージ受信';

  @override
  String get triggerEventTicketCompleted => 'チケット完了';

  @override
  String get triggerEventTicketFailed => 'チケット失敗';

  @override
  String get triggerEventTicketCancelled => 'チケットキャンセル';

  @override
  String get triggerEventBudgetCrossed => '予算のしきい値を超過';

  @override
  String get nodeLibrarySearchHint => 'ノードを検索';

  @override
  String get nodeLibraryNoMatches => '一致するノードはありません';

  @override
  String get nodeCategoryFlow => 'フローとロジック';

  @override
  String get nodeCategoryPr => 'PR レビュー';

  @override
  String get nodeCategoryAgents => 'エージェント';

  @override
  String get nodeCategoryMessaging => 'メッセージング';

  @override
  String get nodeCategoryCode => 'コード';

  @override
  String get triggerDisabledTag => 'オフ';

  @override
  String get pipelineInputTypeRepo => 'リポジトリ';

  @override
  String get pipelineRunNoRepos => 'このワークスペースにはまだリポジトリがありません。';

  @override
  String get ticketingProvider => 'チケットプロバイダー';

  @override
  String get connectGitHubAndTicketing =>
      'コードホストを接続すると、Control Center がプルリクエスト、Issue、レビューを読み取れます。認証情報はこのマシンではなく、サーバー側で保持されます。';

  @override
  String get triggerEventTicketAssigned => 'チケット割り当て';

  @override
  String get triggerEventTicketCreated => 'チケットが作成';

  @override
  String get triggerEventTicketStatusChanged => 'チケットの状態が変更';

  @override
  String get triggerEventMeetingRecordingStopped => '会議の録音が停止';

  @override
  String get triggerEventSkillUpdated => 'スキルが更新';

  @override
  String get triggerEventSpaceDeleted => 'スペースが削除';

  @override
  String get triggerEventSpaceArchived => 'スペースがアーカイブ';

  @override
  String get triggerEventSpaceProvisioningChanged => 'スペースの準備状態が変更';

  @override
  String get triggerEventPrHeadChanged => 'PR の HEAD が変更';

  @override
  String get triggerEventEnvironmentStatusChanged => '環境の状態が変更';

  @override
  String get triggerEventEnvironmentReady => '環境が準備完了';

  @override
  String get triggerEventEnvironmentDestroyed => '環境が破棄';

  @override
  String get triggerEventEnvironmentProcessExited => '環境のプロセスが終了';

  @override
  String get triggerExternalPrHelp =>
      'コードホスト上で開かれたプルリクエスト。Control Center からではありません。';

  @override
  String get triggerPrPublishedHelp => 'Control Center またはエージェントが開いたプルリクエスト。';

  @override
  String get triggerPrStatusChangedHelp =>
      'マージ、クローズ、オープン、再オープン、または承認。インスペクターで状態を絞り込みます。';

  @override
  String get triggerPrMergedHelp => 'プルリクエストがマージされたときのみ。クローズや再オープンでは動きません。';

  @override
  String get triggerRepoAddedHelp => 'このワークスペースにリポジトリがリンクされます。';

  @override
  String get triggerCodeGraphWatchHelp => 'リンクされたリポジトリのファイルがディスク上で変わります。';

  @override
  String get triggerMessageReceivedHelp => 'スペースに新しいメッセージが届きます。';

  @override
  String get triggerTicketCreatedHelp => 'このワークスペースでチケットが作成されます。';

  @override
  String get triggerTicketStatusChangedHelp => 'チケットの状態が変わります。';

  @override
  String get triggerTicketCompletedHelp => 'チケットが正常に完了します。';

  @override
  String get triggerTicketFailedHelp => 'エージェントの実行が失敗し、チケットが失敗として記録されます。';

  @override
  String get triggerTicketCancelledHelp => 'チケットがキャンセルされ、続きません。';

  @override
  String get triggerBudgetCrossedHelp => 'ワークスペースの支出上限を超えると発動します。';

  @override
  String get triggerTicketAssignedHelp => 'チケットが人、エージェント、またはチームに割り当てられます。';

  @override
  String get triggerMeetingRecordingStoppedHelp => '会議の録音が終わります。';

  @override
  String get triggerSkillUpdatedHelp => 'スキルがインストールまたは更新されます。';

  @override
  String get triggerSpaceDeletedHelp => '会話スペースが削除されます。';

  @override
  String get triggerSpaceArchivedHelp => '会話スペースがアーカイブされます。';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'スペースのワークツリーの準備が開始、完了、または失敗します。';

  @override
  String get triggerPrHeadChangedHelp => '開いているプルリクエストに新しいコミットがプッシュされます。';

  @override
  String get triggerEnvironmentStatusChangedHelp => 'スペースの環境が新しい状態に移ります。';

  @override
  String get triggerEnvironmentReadyHelp => 'スペースの環境が起動し、使用できるようになります。';

  @override
  String get triggerEnvironmentDestroyedHelp => 'スペースの環境が破棄されます。';

  @override
  String get triggerEnvironmentProcessExitedHelp => '環境が実行しているプロセスが終了します。';

  @override
  String get navTickets => 'チケット';

  @override
  String get ticketsTitle => 'チケット';

  @override
  String get newTicket => '新規チケット';

  @override
  String get noTicketsYet => 'チケットはまだありません';

  @override
  String get addCollaborator => 'コラボレーターを追加';

  @override
  String get noCollaborators => 'コラボレーターはまだいません';

  @override
  String get linkedPullRequests => 'リンク済みプルリクエスト';

  @override
  String get noLinkedPullRequests => 'リンク済みプルリクエストはまだありません';

  @override
  String get stopAgent => 'エージェントを停止';

  @override
  String get ticketProperties => 'プロパティ';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt => 'チケットを選択すると詳細を表示できます';

  @override
  String get unassigned => '未割り当て';

  @override
  String get ticketStatusBacklog => 'バックログ';

  @override
  String get ticketStatusOpen => '未着手';

  @override
  String get ticketStatusInProgress => '進行中';

  @override
  String get ticketStatusInReview => 'レビュー中';

  @override
  String get ticketStatusDone => '完了';

  @override
  String get ticketStatusBlocked => 'ブロック中';

  @override
  String get ticketStatusFailed => '失敗';

  @override
  String get ticketStatusCancelled => 'キャンセル';

  @override
  String get notificationTicketAssigned => 'チケット割り当て';

  @override
  String get notificationTicketStatusChanged => 'チケットのステータス変更';

  @override
  String get priority => '優先度';

  @override
  String get status => 'ステータス';

  @override
  String get assignee => '担当者';

  @override
  String get labels => 'ラベル';

  @override
  String get noLabelsYet => 'ラベルはまだありません';

  @override
  String get clearLabels => 'ラベルをクリア';

  @override
  String get pipelineStepAgentActivity => 'エージェントのアクティビティ';

  @override
  String get runStatusCompleted => '完了';

  @override
  String get runStatusQueued => 'キュー中';

  @override
  String get ticketDescription => '説明';

  @override
  String get ticketPriorityNone => 'なし';

  @override
  String get ticketPriorityUrgent => '緊急';

  @override
  String get ticketPriorityHigh => '高';

  @override
  String get ticketPriorityMedium => '中';

  @override
  String get ticketPriorityLow => '低';

  @override
  String get ticketViewList => 'リスト';

  @override
  String get ticketViewBoard => 'ボード';

  @override
  String get ticketTitlePlaceholder => '課題のタイトル';

  @override
  String get ticketDescriptionPlaceholder => '説明を追加…';

  @override
  String get createMore => '続けて作成';

  @override
  String selectedCount(int count) {
    return '$count件選択中';
  }

  @override
  String get clearSelection => '選択を解除';

  @override
  String get bulkDeleteTitle => 'チケットを削除';

  @override
  String bulkDeleteMessage(int count) {
    return '選択した$count件のチケットを削除しますか？この操作は元に戻せません。';
  }

  @override
  String get assignTo => '割り当て先…';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsTooltip => '通知';

  @override
  String get notificationsEmpty => 'すべて確認済みです';

  @override
  String notificationsUnreadCount(int count) {
    return '未読$count件';
  }

  @override
  String get notificationsMarkRead => '既読にする';

  @override
  String get notificationsMarkUnread => '未読にする';

  @override
  String get notificationsEntryActions => '通知の操作';

  @override
  String get markAllRead => 'すべて既読にする';

  @override
  String get noWorkspace => 'ワークスペースなし';

  @override
  String get selectWorkspace => 'ワークスペースを選択';

  @override
  String get navMemory => 'メモリ';

  @override
  String get memoryTabFacts => '事実';

  @override
  String get memoryTabPolicies => 'ポリシー';

  @override
  String get memoryGraphShowFacts => '事実を表示';

  @override
  String get memoryGraphHideFacts => '事実を非表示';

  @override
  String get memoryGraphExpandAll => 'すべての事実を展開';

  @override
  String get memoryGraphCollapseAll => 'すべての事実を折りたたむ';

  @override
  String get memoryTabGraph => 'ナレッジグラフ';

  @override
  String get memoryNoWorkspace => 'メモリを表示するには、ワークスペースを選択してください。';

  @override
  String get searchArticles => '記事を検索';

  @override
  String get filterAll => 'すべて';

  @override
  String get filterUnread => '未読';

  @override
  String get filterSaved => '保存済み';

  @override
  String get saveArticle => '記事を保存';

  @override
  String get removeFromSaved => '保存から削除';

  @override
  String get filterBySource => 'ソースで絞り込み';

  @override
  String get viewAsList => 'リスト表示';

  @override
  String get viewAsGrid => 'グリッド表示';

  @override
  String get noMatchingArticles => '一致する記事はありません';

  @override
  String get noMatchingArticlesBody => '別の検索またはソースフィルターをお試しください。';

  @override
  String get allCaughtUp => 'すべて確認済み';

  @override
  String get allCaughtUpBody => '未読の記事はありません。後でもう一度ご確認ください。';

  @override
  String get openArticlesInAppDescription => 'デフォルトのブラウザではなく、内蔵リーダーでリンクを開きます。';

  @override
  String get blockAdsTrackersDescription =>
      'リーダーで開く記事から広告、トラッカー、Cookie バナーを除去します。';

  @override
  String get agentQuestionHeader => '質問があります';

  @override
  String get agentQuestionAnsweredLabel => '回答済み';

  @override
  String get agentQuestionFreeformHint => '回答を入力…';

  @override
  String agentQuestionProgress(int index, int count) {
    return '質問 $index / $count';
  }

  @override
  String get agentQuestionSkip => 'スキップ';

  @override
  String get agentQuestionSkippedLabel => 'スキップ済み';

  @override
  String get agentQuestionTimedOutLabel => '時間切れ';

  @override
  String get agentQuestionTimeLeft => '回答までの残り時間';

  @override
  String get agentQuestionFreeformOptionHint => '自分の言葉で書いてください…';

  @override
  String get reviewRequested => 'レビュー依頼済み';

  @override
  String get noRepositoriesConfigured => 'リポジトリが設定されていません';

  @override
  String openedAgo(String age) {
    return '$ageにオープン';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author がこのプルリクエストをオープンしました';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミット',
      one: '1 件のコミット',
    );
    return '$author がこのプルリクエストを $_temp0 とともにオープンしました';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor が $reviewers にレビューを依頼しました';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor が $reviewers へのレビュー依頼を取り消しました';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor が $requested にレビューを依頼し、$removed へのレビュー依頼を取り消しました';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ラベル',
      one: 'ラベル',
    );
    return '$actor が $labels $_temp0 を追加しました';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ラベル',
      one: 'ラベル',
    );
    return '$actor が $labels $_temp0 を削除しました';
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
      other: 'ラベル',
      one: 'ラベル',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'ラベル',
      one: 'ラベル',
    );
    return '$actor が $added $_temp0 を追加し、$removed $_temp1 を削除しました';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author がコミットしました';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミット',
      one: '1 件のコミット',
    );
    return '$author が $_temp0 をプッシュしました';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author が変更を承認しました';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author が変更を要求しました';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'コメント $count 件',
      one: 'コメント 1 件',
    );
    return '$author が変更を承認し、$_temp0を残しました';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'コメント $count 件',
      one: 'コメント 1 件',
    );
    return '$author が変更を要求し、$_temp0を残しました';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'コメント $count 件',
      one: 'コメント 1 件',
    );
    return '$author がレビューし、$_temp0を残しました';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author がレビューしました';
  }

  @override
  String get prTimelineSomeone => '誰か';

  @override
  String get prHiddenCommentAbuse => 'このコメントは不適切な投稿としてマークされました。';

  @override
  String get prHiddenCommentOffTopic => 'このコメントは話題外としてマークされました。';

  @override
  String get prHiddenCommentOutdated => 'このコメントは古い内容としてマークされました。';

  @override
  String get prHiddenCommentResolved => 'このコメントは解決済みとしてマークされました。';

  @override
  String get prHiddenCommentDuplicate => 'このコメントは重複としてマークされました。';

  @override
  String get prHiddenCommentSpam => 'このコメントはスパムとしてマークされました。';

  @override
  String get prHiddenCommentLowQuality => 'このコメントは低品質としてマークされました。';

  @override
  String get prHiddenCommentOther => 'このコメントは非表示としてマークされました。';

  @override
  String get prHiddenCommentShow => 'コメントを表示';

  @override
  String get prHiddenCommentHide => 'コメントを非表示';

  @override
  String updatedAgo(String age) {
    return '$ageに更新';
  }

  @override
  String get checksPassing => 'チェックは合格';

  @override
  String get checksRunning => 'チェック実行中';

  @override
  String get needsYourReview => 'あなたのレビューが必要';

  @override
  String get checks => 'チェック';

  @override
  String get noReviewersAssigned => 'レビュアー未割り当て';

  @override
  String get noAssignees => '担当者なし';

  @override
  String get loadingEllipsis => '読み込み中…';

  @override
  String get loadingChecks => 'チェックを読み込み中…';

  @override
  String get noChecksYet => 'まだチェックは実行されていません';

  @override
  String get noChangesToReview => 'レビューする変更はありません';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件失敗',
      one: '1件失敗',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件実行中',
      one: '1件実行中',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件スキップ',
      one: '1件スキップ',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件キャンセル',
      one: '1件キャンセル',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件ニュートラル',
      one: '1件ニュートラル',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件成功',
      one: '1件成功',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'すべてのチェックを開く';

  @override
  String get prChecksFixWithAgent => 'エージェントですべて修正';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'さらに失敗したチェックが$count件',
      one: 'さらに失敗したチェックが1件',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'タイムアウト';

  @override
  String get prCheckConclusionActionRequired => '対応が必要';

  @override
  String get prCheckRerun => '再実行';

  @override
  String prCheckRerunNamed(String name) {
    return '$name を再実行';
  }

  @override
  String prCheckRerunFailed(String name) {
    return '$name を再実行できませんでした';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'このチェックはここから再実行できません。再実行できるのは、最新のコミットの失敗またはキャンセルされたGitHub Actionsジョブだけです。';

  @override
  String get prCheckRerunForbidden =>
      'GitHub で再実行が許可されませんでした。リポジトリへの書き込み権限が必要で、GitHub App には Actions への読み取りと書き込みの権限が必要です。';

  @override
  String get showMore => 'さらに表示';

  @override
  String get showLess => '表示を減らす';

  @override
  String get backToPullRequests => 'プルリクエストに戻る';

  @override
  String get pullRequestNotFound => 'プルリクエストが見つかりません';

  @override
  String get pullRequestNotFoundBody => 'マージ、クローズ、または移動された可能性があります。';

  @override
  String get couldntLoadPullRequest => 'このプルリクエストを読み込めませんでした';

  @override
  String get showDetails => '詳細を表示';

  @override
  String get noDescriptionProvided => '説明はありません。';

  @override
  String get factsHint => 'エージェントが学習するにつれて、ファクトがここに表示されます。';

  @override
  String get noFactsMatch => '検索に一致するファクトはありません';

  @override
  String get memoryLoadError => 'メモリを読み込めませんでした';

  @override
  String get sortRecent => '最近';

  @override
  String get sortConfidence => '確信度';

  @override
  String get confidenceTooltip => 'エージェントがこの事実をどの程度確実と見ているかを、0〜100%で示します。';

  @override
  String get supersededTooltip => 'より新しい事実に置き換えられています。';

  @override
  String get domain => 'ドメイン';

  @override
  String get fitToView => '画面に合わせる';

  @override
  String get project => 'プロジェクト';

  @override
  String get newProject => '新規プロジェクト';

  @override
  String get editProject => 'プロジェクトを編集';

  @override
  String get deleteProject => 'プロジェクトを削除';

  @override
  String get noProject => 'プロジェクトなし';

  @override
  String get allTickets => 'すべてのチケット';

  @override
  String get projectNamePlaceholder => 'プロジェクト名';

  @override
  String get projectDescriptionPlaceholder => '説明（任意）';

  @override
  String get projectColorLabel => '色';

  @override
  String get noProjectsYet => 'まだプロジェクトがありません';

  @override
  String get projectTicketsEmpty => 'このプロジェクトにはまだチケットがありません';

  @override
  String get createProject => 'プロジェクトを作成';

  @override
  String projectProgress(int done, int total) {
    return '$total件中$done件完了';
  }

  @override
  String deleteProjectConfirm(String name) {
    return '「$name」を削除しますか？チケットは残りますが、プロジェクトから外れます。';
  }

  @override
  String get projectStatusActive => 'アクティブ';

  @override
  String get projectStatusCompleted => '完了';

  @override
  String get projectStatusArchived => 'アーカイブ済み';

  @override
  String get markProjectCompleted => '完了にする';

  @override
  String get markProjectActive => 'アクティブにする';

  @override
  String get archiveProject => 'アーカイブ';

  @override
  String get restoreProject => '復元';

  @override
  String get relations => '関連';

  @override
  String get relateTo => '関連付ける';

  @override
  String get relationSubIssueOf => '…のサブイシュー';

  @override
  String get relationParentOf => '…の親';

  @override
  String get relationBlockedBy => '…にブロックされている';

  @override
  String get relationBlocking => '…をブロック中';

  @override
  String get relationRelatedTo => '…に関連';

  @override
  String get relationDuplicateOf => '…の重複';

  @override
  String get relationGroupParent => '親';

  @override
  String get relationGroupSubIssues => 'サブイシュー';

  @override
  String get relationGroupBlockedBy => 'ブロック元';

  @override
  String get relationGroupBlocking => 'ブロック中';

  @override
  String get relationGroupRelated => '関連';

  @override
  String get relationGroupDuplicateOf => '重複元';

  @override
  String get relationGroupDuplicatedBy => '重複先';

  @override
  String get copyId => 'IDをコピー';

  @override
  String get ticketIdCopied => 'チケットIDをコピーしました';

  @override
  String get searchTicketsHint => 'チケットを検索…';

  @override
  String get noMatchingTickets => '一致するチケットはありません';

  @override
  String get clearAll => 'すべてクリア';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs件のPR',
      one: '1件のPR',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos件のリポジトリ',
      one: '1件のリポジトリ',
    );
    return '$_temp0が、$_temp1でレビュー待ちです';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'ワークスペースの名前とマークを変更できます。左の一覧から編集するワークスペースを選んでください。';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: 'リポジトリ $repos 件',
      one: 'リポジトリ 1 件',
      zero: 'リポジトリなし',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: 'メンバー $members 人',
      one: 'メンバー 1 人',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'メンバー';

  @override
  String get identity => 'アイデンティティ';

  @override
  String get uploadImage => '画像をアップロード';

  @override
  String get failedToSaveLogo =>
      'ロゴ画像の保存に失敗しました。アプリが選択したファイルを読み取れることを確認してください。';

  @override
  String get workspaceLogoHint =>
      'PNG、JPG、GIF（最大2 MB）。指定しない場合はワークスペース名の頭文字を使用します。';

  @override
  String get workspaceNameFieldHelp => 'スイッチャー、パンくずリスト、各画面に表示されます。';

  @override
  String get dangerZone => '危険ゾーン';

  @override
  String get deleteThisWorkspace => 'このワークスペースを削除';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return '$nameと、そのリポジトリ接続、エージェント、メモリを完全に削除します。この操作は元に戻せません。';
  }

  @override
  String get discard => '破棄';

  @override
  String discardChangesQuestion(String name) {
    return '$nameへの未保存の変更を破棄しますか？';
  }

  @override
  String get workspaceUpdated => 'ワークスペースを更新しました';

  @override
  String get editTitle => 'タイトルを編集';

  @override
  String get editDescription => '説明を編集';

  @override
  String get addDescription => '説明を追加';

  @override
  String get prTitlePlaceholder => 'タイトル';

  @override
  String get prBodyPlaceholder => '説明を入力';

  @override
  String get write => '書く';

  @override
  String get overview => '概要';

  @override
  String get noFilesChanged => '変更されたファイルはありません';

  @override
  String get diff => '差分';

  @override
  String get preview => 'プレビュー';

  @override
  String get imageDiffModeTwoUp => '2 画面';

  @override
  String get imageDiffModeSwipe => 'スワイプ';

  @override
  String get imageDiffModeDifference => '差分';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% 変更';
  }

  @override
  String get imageDiffPictures => '画像';

  @override
  String get imageDiffSource => 'ソース';

  @override
  String get imageDiffDeleted => '削除';

  @override
  String get imageDiffAdded => '追加';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'W: ${width}px | H: ${height}px';
  }

  @override
  String get outdated => '古い';

  @override
  String get outdatedComments => '古いコメント';

  @override
  String outdatedCountLabel(int count) {
    return '$count 件が古い';
  }

  @override
  String get prTemplateLabel => 'テンプレート';

  @override
  String get prTemplateDefault => 'デフォルト';

  @override
  String get addReviewers => 'レビュアーを追加';

  @override
  String get reRequestReview => 'レビューを再リクエスト';

  @override
  String reRequestReviewFor(String label) {
    return '$label にレビューを再リクエスト';
  }

  @override
  String get addAssignees => '担当者を追加';

  @override
  String get addLabels => 'ラベルを追加';

  @override
  String get searchLabels => 'ラベルを検索…';

  @override
  String get noMatchingLabels => '一致するラベルがありません';

  @override
  String removeLabel(String label) {
    return '$label を削除';
  }

  @override
  String get searchUsers => 'ユーザーを検索…';

  @override
  String get searchReviewers => 'ユーザーとチームを検索…';

  @override
  String get usersSectionLabel => 'ユーザー';

  @override
  String get userStatusBusy => '取り込み中';

  @override
  String get teamsSectionLabel => 'チーム';

  @override
  String get suggestedReviewers => 'おすすめのレビュアー';

  @override
  String get noMatchingUsers => '一致するユーザーはいません';

  @override
  String get noMatchingReviewers => '一致するものはありません';

  @override
  String get requiredByCodeOwners => 'コードオーナーにより必須';

  @override
  String get reviewRequestedWhenReady => 'レビュー待ちにすると依頼されます';

  @override
  String get codeOwnerOfFile => 'このファイルのコードオーナーです';

  @override
  String get prFilterOwnedFilesOnly => '自分がコードオーナーのファイルのみ';

  @override
  String reviewedOnBehalfOf(String login) {
    return '$login 経由';
  }

  @override
  String get team => 'チーム';

  @override
  String get markdownBold => '太字';

  @override
  String get markdownItalic => '斜体';

  @override
  String get markdownHeading => '見出し';

  @override
  String get markdownBulletList => '箇条書き';

  @override
  String get markdownChecklist => 'チェックリスト';

  @override
  String get markdownCode => 'コード';

  @override
  String get markdownLink => 'リンク';

  @override
  String get markdownQuote => '引用';

  @override
  String get markdownTabIndentHint =>
      'ここでは Tab でインデントされます。Esc を押してから Tab を押すと、次のコントロールに移動します。';

  @override
  String get messageAuthorYou => '自分';

  @override
  String systemMessageLabel(String content) {
    return 'システム: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return '$name のアップロードを再試行';
  }

  @override
  String selectItemNamed(String name) {
    return '$name を選択';
  }

  @override
  String get linkPullRequest => 'プルリクエストをリンク';

  @override
  String get addRelation => '関連を追加';

  @override
  String get playbackPosition => '再生位置';

  @override
  String get prNewChangesRefreshDiff => '新しい変更 — 差分を更新';

  @override
  String get notificationsDeliverySchedule => '配信スケジュール';

  @override
  String get notificationsDeliveryScheduleSubtitle => '緊急でない通知をまとめて配信する方法です。';

  @override
  String get notificationsDeliveryRealtime => 'リアルタイム';

  @override
  String get notificationsDeliveryEvery2Hours => '2時間ごと';

  @override
  String get notificationsDeliveryDailyDigest => '毎日のダイジェスト';

  @override
  String get notificationsQuietHours => '通知を控える時間';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return '$start–$end は緊急でない通知を抑制します。';
  }

  @override
  String get notificationsQuietHoursOff => '緊急でない通知はいつでも配信されます。';

  @override
  String get toolCalls => 'ツール呼び出し';

  @override
  String get markdownSupported => 'Markdown に対応しています';

  @override
  String get markdownAttachImages => 'クリックして画像を追加';

  @override
  String failedToUpdateTitle(String error) {
    return 'タイトルを更新できませんでした: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return '説明を更新できませんでした: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'レビュアーを更新できませんでした: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return '担当者を更新できませんでした: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'ラベルを更新できませんでした: $error';
  }

  @override
  String get discardChangesConfirm => '変更を破棄しますか？';

  @override
  String get newPr => '新しい PR';

  @override
  String get openPullRequest => 'プルリクエストを作成';

  @override
  String get composePrSubtitle => 'プッシュ済みのブランチから作成します。エージェントやチケットは使いません';

  @override
  String get createAsDraft => 'ドラフトとして作成';

  @override
  String get composePrPickBranches => 'ベースブランチと比較ブランチを選ぶと、変更内容をプレビューできます。';

  @override
  String get composePrNothingToCompare => 'これらのブランチ間に変更はありません。';

  @override
  String get repository => 'リポジトリ';

  @override
  String get baseBranchLabel => 'ベース';

  @override
  String get compareBranchLabel => '比較';

  @override
  String get selectBranch => 'ブランチを選択';

  @override
  String get navMeetings => 'ミーティング';

  @override
  String get meetingsNoWorkspace => 'ミーティングを表示するには、ワークスペースを選択してください。';

  @override
  String get meetingsEmpty => 'まだミーティングはありません';

  @override
  String get meetingsEmptyHint =>
      '最初のミーティングを録音してください。音声はこのデバイスに残り、エージェントがノート、決定事項、アクションアイテムにまとめます。';

  @override
  String get meetingNotesHint => '簡単なメモを残してください。会議後にエージェントが展開します。';

  @override
  String get meetingSpeakerMe => '自分';

  @override
  String get meetingStatusRecording => '録音中';

  @override
  String get meetingStatusPaused => '一時停止中';

  @override
  String get meetingStatusProcessing => '処理中';

  @override
  String get meetingStatusDone => '完了';

  @override
  String get meetingStatusFailed => '失敗';

  @override
  String get meetingsSubtitle => 'このデバイスで録音・文字起こしし、エージェントが要約します。';

  @override
  String get meetingsRecordMeeting => '会議を録音';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件を処理中',
      one: '1件を処理中',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => '録音を開く';

  @override
  String get meetingTemplateShort => 'テンプレート';

  @override
  String get meetingsFilterAll => 'すべて';

  @override
  String get meetingsFilterDone => '完了';

  @override
  String get meetingsFilterProcessing => '処理中';

  @override
  String get meetingsSearchHint => 'タイトル、人名、アプリで絞り込み…';

  @override
  String get meetingsBucketToday => '今日';

  @override
  String get meetingsBucketYesterday => '昨日';

  @override
  String get meetingsBucketEarlierThisWeek => '今週のそれ以前';

  @override
  String get meetingsBucketLastWeek => '先週';

  @override
  String get meetingsBucketOlder => 'それ以前';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の決定',
      one: '1件の決定',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total 件のアクションアイテム';
  }

  @override
  String get meetingsTranscribing => '文字起こしと要約中…';

  @override
  String get meetingsOpenAction => '開く';

  @override
  String get meetingsStopProcessing => '停止';

  @override
  String get meetingsStillTranscribing => 'まだ文字起こし中です。完了すると要約が表示されます。';

  @override
  String get meetingsNoMatch => '一致する会議はありません';

  @override
  String get meetingsNoMatchHint => '別のフィルターや検索語をお試しください。';

  @override
  String get meetingBackAllMeetings => 'すべての会議';

  @override
  String get meetingReRunSummary => '要約を再実行';

  @override
  String get meetingExport => 'エクスポート';

  @override
  String get meetingAugmentingBanner => '文字起こしからメモを補強しています。決定事項とアクションアイテムを抽出中…';

  @override
  String get meetingTabNotes => 'メモ';

  @override
  String get meetingTabTranscript => '文字起こし';

  @override
  String get meetingTabActionItems => 'アクションアイテム';

  @override
  String get meetingTabDecisions => '決定事項';

  @override
  String get meetingNotesEnhancedToggle => '拡張';

  @override
  String get meetingNotesYoursToggle => '自分のメモ';

  @override
  String get meetingEnhancedByAgent => 'エージェントが拡張 · 文字起こしから';

  @override
  String get meetingEnhancedPending => 'エージェントはまだこの要約を作成中です。';

  @override
  String get meetingNotesEmpty => '拡張メモはまだありません。';

  @override
  String get meetingNotesSavedLocally => 'ローカルに保存済み';

  @override
  String get meetingNotesSaving => '保存中…';

  @override
  String get meetingViewFullTranscript => '文字起こし全文を表示';

  @override
  String get meetingTranscriptSearchHint => '文字起こしを検索…';

  @override
  String get meetingSpeakerEveryone => '全員';

  @override
  String get meetingSpeakerOthers => 'その他';

  @override
  String get meetingTranscriptEmpty => '文字起こしはまだありません。';

  @override
  String get meetingActionItemsEmpty => '抽出されたアクションアイテムはありません。';

  @override
  String get meetingActionItemFrom => 'この会議から';

  @override
  String get meetingCreateTicket => 'チケットを作成';

  @override
  String meetingTicketCreated(String key) {
    return 'チケット $key を作成し、送信しました。';
  }

  @override
  String get meetingTicketFailed => 'チケットを作成できませんでした。';

  @override
  String get meetingDecisionsEmpty => '記録された決定事項はありません。';

  @override
  String get meetingEditTitle => 'タイトルを編集';

  @override
  String get meetingTitleLabel => 'タイトル';

  @override
  String get meetingAddActionItem => 'アクションアイテムを追加';

  @override
  String get meetingEditActionItem => 'アクションアイテムを編集';

  @override
  String get meetingDeleteActionItem => 'アクションアイテムを削除';

  @override
  String get meetingActionItemContentLabel => 'アクションアイテム';

  @override
  String get meetingActionItemContentHint => '何をする必要がありますか？';

  @override
  String get meetingActionItemOwnerLabel => '担当者';

  @override
  String get meetingActionItemOwnerHint => '担当者は誰ですか？（任意）';

  @override
  String get meetingAddDecision => '決定事項を追加';

  @override
  String get meetingEditDecision => '決定事項を編集';

  @override
  String get meetingDeleteDecision => '決定事項を削除';

  @override
  String get meetingDecisionContentLabel => '決定事項';

  @override
  String get meetingDecisionContentHint => '何が決まりましたか？';

  @override
  String get meetingReRunStarted => '文字起こしの要約を再実行しています…';

  @override
  String get meetingReRunNoTranscript => '要約できる文字起こしがまだありません。';

  @override
  String get meetingNotesEmptyDescription => '文字起こしから生成するか、自分で書いてください。';

  @override
  String get meetingNotesGenerate => 'メモを生成';

  @override
  String get meetingNotesWriteOwn => '自分で書く';

  @override
  String get meetingNothingTranscribed => '文字起こしされた内容はありません。';

  @override
  String get meetingNothingTranscribedDescription =>
      '要約できる文字起こしはありませんが、自分のメモは残せます。';

  @override
  String get meetingOverviewSpeakers => '話者';

  @override
  String get meetingOverviewSpeakersEmpty => '文字起こしができると、話者ごとの発言時間が表示されます。';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return 'ほか$count人';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: 発言時間の$share、$duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone => 'すべてのアクションアイテムが完了しました。';

  @override
  String meetingOverviewViewAll(int count) {
    return 'すべて表示（$count）';
  }

  @override
  String get meetingExportCopied => 'メモをMarkdownとしてクリップボードにコピーしました。';

  @override
  String get meetingExportSaved => 'ミーティングをエクスポートしました。';

  @override
  String meetingExportFailed(String error) {
    return 'エクスポートに失敗しました: $error';
  }

  @override
  String get meetingExportNothing => 'エクスポートできるものがまだありません。';

  @override
  String get meetingPlaybackPlay => '再生';

  @override
  String get meetingPlaybackPause => '一時停止';

  @override
  String get meetingPlaybackUnavailable => 'このデバイスでは音声の再生は利用できません。';

  @override
  String get meetingDetectedTitle => 'ミーティングを検出しました';

  @override
  String meetingDetectedSubtitle(String label) {
    return '「$label」が始まっているようです。録音しますか？';
  }

  @override
  String get meetingDetectedSubtitleGeneric => 'ミーティングが始まっているようです。録音しますか？';

  @override
  String get meetingDetectedDismiss => '閉じる';

  @override
  String get meetingAutoStopTitle => 'ミーティングが終了したようです。録音を停止しますか？';

  @override
  String get meetingAutoStopStop => '停止';

  @override
  String get meetingAutoStopKeep => '録音を続ける';

  @override
  String get meetingAutoDetect => 'ミーティングの自動検出';

  @override
  String get meetingAutoDetectDescription =>
      'カレンダーと会議アプリを監視し、ミーティング開始時に録音を提案します。';

  @override
  String get meetingsRecordingCrumb => '録音中…';

  @override
  String get meetingRecordTitleHint => 'ミーティングのタイトル';

  @override
  String get meetingRecordTappingLabel => '取り込み:';

  @override
  String get meetingRecordMic => 'マイク';

  @override
  String get meetingRecordSystemAudio => 'システム音声';

  @override
  String get meetingRecordPause => '一時停止';

  @override
  String get meetingRecordResume => '再開';

  @override
  String get meetingRecordStop => '停止して要約';

  @override
  String get meetingRecordYourNotes => '自分のメモ';

  @override
  String get meetingRecordNotesPlaceholder =>
      '聞きながら入力してください。断片で十分です。停止後、エージェントが文字起こしを使って展開します。';

  @override
  String get meetingRecordLiveTranscript => 'リアルタイム文字起こし';

  @override
  String get meetingRecordDecoding => 'デバイス上でデコード中';

  @override
  String get meetingRecordListening =>
      '聞き取り中… 1〜2秒以内にここに発言が表示され、自分 / その他のタグが付きます。';

  @override
  String get meetingRecordPausedHint => '一時停止中 — 再開するまで音声は無視されます。';

  @override
  String get meetingRecordNotActive => '進行中の録音はありません。';

  @override
  String get meetingHudRecording => '録音中';

  @override
  String get meetingHudPaused => '一時停止中';

  @override
  String get meetingHudOpen => '開く';

  @override
  String get meetingHudStop => '停止';

  @override
  String get meetingToolbarPopOut => 'ポップアウト';

  @override
  String get meetingToolbarHoldToStop => '長押しで録音を停止';

  @override
  String get meetingToolbarSemanticLabel => 'ミーティング録音ツールバー';

  @override
  String get orchestrate => 'オーケストレーション';

  @override
  String get messageFailed => '実行に失敗しました';

  @override
  String get turnLimitReached => 'ターン上限で停止しました。返信すると続行します';

  @override
  String get retried => '再試行済み';

  @override
  String replyingTo(String name) {
    return '$name に返信中';
  }

  @override
  String get transcriptThinking => '考え中…';

  @override
  String transcriptThoughtFor(String duration) {
    return '$duration 考えました';
  }

  @override
  String get transcriptStatusMakingEdits => '編集中…';

  @override
  String get transcriptStatusReadingFiles => 'ファイルを読み取り中…';

  @override
  String get transcriptStatusSearching => 'コードベースを検索中…';

  @override
  String get transcriptStatusRunningCommands => 'コマンドを実行中…';

  @override
  String get transcriptStatusResponding => '応答中…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return '$tool を実行中…';
  }

  @override
  String get transcriptInput => '入力';

  @override
  String get transcriptOutput => '出力';

  @override
  String get transcriptErrorLabel => 'エラー';

  @override
  String get transcriptSandboxBlocked => 'サンドボックスが操作をブロックしました';

  @override
  String transcriptShowFullOutput(int kb) {
    return '出力をすべて表示（+$kb KB）';
  }

  @override
  String transcriptShowAllLines(int count) {
    return '全 $count 行を表示';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return '先頭 $count 行を表示中';
  }

  @override
  String get transcriptGrepNoMatches => '一致なし';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches 件一致',
      one: '1 件一致',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files ファイル',
      one: '1 ファイル',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return '人物 $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => '話者名を変更';

  @override
  String get meetingRenameSpeakerTitle => '話者名を変更';

  @override
  String get meetingSpeakerNameLabel => '名前';

  @override
  String get meetingSpeakerSuggestFromCalendar => 'この会議の招待者から';

  @override
  String get meetingRenameSpeakerApplyAll => 'この話者のブロックすべてに適用';

  @override
  String get meetingRenameSpeakerScopeHint => 'オフの場合、選択中の行のみ名前を変更します。';

  @override
  String get meetingLinkEvent => 'イベントにリンク';

  @override
  String get meetingChangeEvent => 'イベントを変更';

  @override
  String get meetingLinkEventTitle => 'カレンダーのイベントにリンク';

  @override
  String get meetingLinkEventSearchHint => 'イベントを検索';

  @override
  String get meetingLinkEventEmpty => '近くのカレンダーイベントはありません';

  @override
  String get meetingUnlinkEvent => 'リンクを解除';

  @override
  String get calendarLinkExistingMeeting => '既存の会議にリンク';

  @override
  String get calendarLinkMeetingTitle => '会議をリンク';

  @override
  String get calendarLinkMeetingSearchHint => '会議を検索';

  @override
  String get calendarLinkMeetingEmpty => 'リンクできる会議はありません';

  @override
  String get meetingRenameSpeakerFailed => '話者名を変更できませんでした';

  @override
  String get calendarLinkUpdateFailed => 'カレンダーリンクを更新できませんでした';

  @override
  String get rename => '名前を変更';

  @override
  String get notNow => '今はしない';

  @override
  String get meetingSaveVoiceProfileTitle => '音声プロファイルを保存しますか？';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return '声紋を保存すると、今後の会議で $name を自動認識します。';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return '$name の音声プロファイルを保存しました';
  }

  @override
  String get meetingVoiceProfileSaveFailed => '音声プロファイルを保存できませんでした';

  @override
  String get voiceProfilesSection => '音声プロファイル';

  @override
  String get voiceProfilesDescription => '保存した音声は、今後のミーティングで自動的に認識されます。';

  @override
  String get voiceProfilesEmpty =>
      '保存済みの音声はまだありません。ミーティングの文字起こしで話者に名前を付け、「音声プロファイルを保存」を選択してください。';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のサンプル',
      one: '1 件のサンプル',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => '音声プロファイルの名前変更';

  @override
  String get deleteVoiceProfileTitle => '音声プロファイルを削除しますか？';

  @override
  String deleteVoiceProfileBody(String name) {
    return '$name の認識を停止しますか？保存済みの声紋は削除されます。過去のミーティングに適用済みの名前はそのまま残ります。';
  }

  @override
  String get connectedLabel => '接続済み';

  @override
  String get ideTabGeneral => '一般';

  @override
  String get ideTabExplorer => 'エクスプローラー';

  @override
  String get ideTabSourceControl => 'ソース管理';

  @override
  String get generalSectionTodos => 'やること';

  @override
  String get generalSectionGoals => 'ゴール';

  @override
  String get goalRunStatusActive => '実行中';

  @override
  String get goalRunStatusPaused => '一時停止中';

  @override
  String get goalRunStatusCompleted => '完了';

  @override
  String get goalRunStatusFailed => '失敗';

  @override
  String get goalRunStatusCancelled => 'キャンセル済み';

  @override
  String get goalRunStatusBudgetExhausted => '予算切れ';

  @override
  String get goalRunPause => 'ゴールを一時停止';

  @override
  String get goalRunResume => 'ゴールを再開';

  @override
  String goalRunResumeRaise(String cap) {
    return '再開 · 上限を $cap に引き上げ';
  }

  @override
  String get goalRunStop => 'ゴールを停止';

  @override
  String get generalSectionAgents => 'エージェント';

  @override
  String get generalSectionTerminals => 'ターミナル';

  @override
  String get generalTodosEmpty => 'やることはまだありません';

  @override
  String agentsPanelStopChild(String title) {
    return '$title を停止';
  }

  @override
  String get agentMessageKindQuestion => '質問';

  @override
  String get agentMessageKindAnswer => '回答';

  @override
  String get agentMessageKindProgress => '進捗';

  @override
  String get agentMessageKindReport => 'レポート';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return '$from から $to へのメッセージ';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return '$title を開く';
  }

  @override
  String get generalTerminalsEmpty => '開いているターミナルはありません';

  @override
  String get generalSectionBrowsers => 'ブラウザ';

  @override
  String get generalSectionComputers => 'コンピューター';

  @override
  String get generalBrowsersEmpty => '開いているブラウザはありません';

  @override
  String get generalComputersEmpty => '開いているコンピューターはありません';

  @override
  String get generalSectionPhones => 'スマートフォン';

  @override
  String get generalPhonesEmpty => '開いているスマートフォンはありません';

  @override
  String get pauseAgent => 'エージェントを一時停止';

  @override
  String get resumeAgent => 'エージェントを再開';

  @override
  String get agentCannotPause => 'このエージェントは一時停止できません。停止してください。';

  @override
  String get goalClear => 'ゴールをクリア';

  @override
  String get undoLabelGoalClear => 'ゴールをクリア';

  @override
  String get todoStatusPending => '未着手';

  @override
  String get todoStatusInProgress => '進行中';

  @override
  String get todoStatusCompleted => '完了';

  @override
  String get reorderTodo => 'やることを並べ替え';

  @override
  String get focusTerminal => 'ターミナルにフォーカス';

  @override
  String get focusMachine => 'マシンにフォーカス';

  @override
  String get focusBrowser => 'ブラウザにフォーカス';

  @override
  String get todoEditorTitle => 'やることを編集';

  @override
  String get todoEditorHint =>
      '1行に1項目です。未着手は - [ ]、進行中は - [~]、完了は - [x] を使います。';

  @override
  String get todoNeedsText => 'コマンドの後にテキストを追加してください';

  @override
  String get todoNotFound => '一致するやることはありません';

  @override
  String get todoCleared => 'やることリストをクリアしました';

  @override
  String get todoNothingToCopy => 'コピーするものがありません';

  @override
  String todoAdded(String content) {
    return '「$content」を追加しました';
  }

  @override
  String todoStarted(String content) {
    return '「$content」を開始しました';
  }

  @override
  String todoCompleted(String content) {
    return '「$content」を完了しました';
  }

  @override
  String todoRemoved(String content) {
    return '「$content」を削除しました';
  }

  @override
  String todoCopied(int count) {
    return '$count件をコピーしました';
  }

  @override
  String todoImported(int count) {
    return '$count件をインポートしました';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return '不明なtodoコマンド「$name」です';
  }

  @override
  String get terminal => 'ターミナル';

  @override
  String get ideCloseTab => 'タブを閉じる';

  @override
  String get ideReopenClosedTab => '閉じたタブを再度開く';

  @override
  String get ideSplitEditor => 'エディターを分割';

  @override
  String get ideSplitRight => '右に分割';

  @override
  String get ideSplitDown => '下に分割';

  @override
  String get ideSplitLeft => '左に分割';

  @override
  String get ideSplitUp => '上に分割';

  @override
  String get ideCloseGroup => 'グループを閉じる';

  @override
  String get ideCloseOthers => '他を閉じる';

  @override
  String get ideCloseToRight => '右側を閉じる';

  @override
  String get ideCloseSaved => '保存済みを閉じる';

  @override
  String get ideCloseAll => 'すべて閉じる';

  @override
  String get ideSplit => '分割';

  @override
  String get ideToggleSidebar => 'サイドバーの表示切替';

  @override
  String get ideNewTab => 'エディターを開く';

  @override
  String get ideNewTabMenu => '新しいタブ';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'コードをレビュー ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => '変更を元に戻す';

  @override
  String get ideRevertUntracked => '未追跡ファイルは元に戻せません';

  @override
  String get ideRevertFailed => 'ファイルを元に戻せませんでした。会話のワークツリーが利用できない可能性があります。';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイル',
      one: '1件のファイル',
    );
    return '$_temp0を元に戻せませんでした（未追跡）。';
  }

  @override
  String get ideSearchMatchCase => '大文字と小文字を区別';

  @override
  String get ideSearchWholeWord => '単語単位';

  @override
  String get ideSearchRegex => '正規表現';

  @override
  String get ideSearchFilters => '検索フィルター';

  @override
  String get ideSearchFilesToInclude => '含めるファイル';

  @override
  String get ideSearchFilesToExclude => '除外するファイル';

  @override
  String get ideNoOpenTabs => '開いているタブはありません。+で開いてください';

  @override
  String get ideBrowserAddressHint => 'アドレスを入力するか検索';

  @override
  String get ideSimpleWebBrowser => '簡易ウェブブラウザー';

  @override
  String get ideWebBrowser => 'ウェブブラウザー';

  @override
  String get ideBrowserEnterUrl => 'アドレスバーにURLを入力して閲覧を開始します';

  @override
  String get ideCodeServer => 'エディター';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return '$fileNameへの変更を保存しますか？';
  }

  @override
  String get ideUnsavedChangesBody => '保存しないと変更は失われます。';

  @override
  String get ideDontSave => '保存しない';

  @override
  String get editorAutoSave => '自動保存';

  @override
  String get editorAutoSaveDescription => '埋め込みエディターの変更を自動的に保存します。';

  @override
  String get editorAutoSaveOff => 'オフ';

  @override
  String get editorAutoSaveAfterDelay => '遅延後';

  @override
  String get editorAutoSaveOnFocusChange => 'フォーカス変更時';

  @override
  String get ideCodeServerUnavailable => 'このサーバーではcode-serverを利用できません';

  @override
  String get ideCodeServerUnavailableHint =>
      'サーバーホストにcode-server（coder/code-server）をインストールしてから、エディターを開き直してください。';

  @override
  String get ideCodeServerInstalling => 'エディターを準備しています…';

  @override
  String get ideCodeServerOpenInBrowser => 'ブラウザーでエディターを開く';

  @override
  String get ideCodeServerError => 'エディターを開けませんでした';

  @override
  String get paneSuspendedCaption => 'リソース節約のため一時停止しています。フォーカスすると再読み込みされます';

  @override
  String get ideFolderLoadFailed => 'このフォルダーを読み込めませんでした';

  @override
  String get ideFileSearchFailed => 'ファイルを検索できませんでした';

  @override
  String get ideSearchInFiles => 'ファイル内検索';

  @override
  String get ideNoContentMatches => '一致なし';

  @override
  String get ideSourceControlCreatePr => 'プルリクエストを作成';

  @override
  String get ideSourceControlNoChanges => '変更なし';

  @override
  String get noReposInConversation => 'この会話にリポジトリはありません';

  @override
  String get ideSourceControlNoSpace => '会話を開くと変更を確認できます';

  @override
  String get ideFileLoading => '読み込み中…';

  @override
  String get ideFileBinary => 'バイナリファイル';

  @override
  String get mcpApprovalMode => 'ツールの承認';

  @override
  String get mcpApprovalModeDescription =>
      'Control Center 自身のツールのうち、MCP エンドポイント経由またはエージェントが呼び出すもので、確認なしで実行されるものを選びます。読み取りは常に許可され、上位の段階では確認が表示されます。実行内のサーバーは、その実行のアクション方針に従います。';

  @override
  String get mcpApprovalAlwaysAsk => '常に確認';

  @override
  String get mcpApprovalWrite => '書き込みを自動承認';

  @override
  String get mcpApprovalYolo => 'すべて自動承認';

  @override
  String get mcpReconnect => '再接続';

  @override
  String get mcpStatusConnected => '接続済み';

  @override
  String get mcpStatusConnecting => '接続中…';

  @override
  String get mcpStatusNeedsAuth => '認可が必要';

  @override
  String get mcpStatusFailed => '失敗';

  @override
  String get mcpStatusCircuitOpen => '一時停止';

  @override
  String get mcpStatusDisabled => '無効';

  @override
  String get providersAndModels => 'プロバイダーとモデル';

  @override
  String get providersAndModelsDescription =>
      '組み込みエージェントが使えるすべてのプロバイダーを一覧表示します。API キーの設定またはブラウザでのログイン、接続済みプロバイダーのモデルと料金の確認、このワークスペースで使えるプロバイダーの管理ができます。';

  @override
  String get syncNow => '今すぐ同期';

  @override
  String syncNowResult(int applied, int failed) {
    return '同期完了 — $applied 件適用、$failed 件失敗';
  }

  @override
  String syncNowFailed(String error) {
    return '同期に失敗しました: $error';
  }

  @override
  String get denied => '拒否';

  @override
  String get allowed => '許可';

  @override
  String allowProviderSemantic(String provider) {
    return '$provider を許可';
  }

  @override
  String enabledViaEnv(String key) {
    return '$key で有効';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output / 100万';
  }

  @override
  String contextTokens(String tokens) {
    return 'コンテキスト $tokens';
  }

  @override
  String get subscriptionUsage => 'サブスクリプション使用量';

  @override
  String get subscriptionUsageUnavailable => '利用不可';

  @override
  String get subscriptionUsageExhausted => 'クォータ切れ';

  @override
  String get subscriptionUsageSignInRequired => '再サインイン';

  @override
  String get subscriptionUsageSignInExpired =>
      'サインインの有効期限が切れています。次回の実行時に更新されます';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent%使用中';
  }

  @override
  String resetsIn(String duration) {
    return '$duration 後にリセット';
  }

  @override
  String get feedbackHelpful => '役に立ちました';

  @override
  String get feedbackNotHelpful => '役に立ちませんでした';

  @override
  String get modeAgent => 'エージェント';

  @override
  String get modePlan => 'プラン';

  @override
  String get modeReview => 'レビュー';

  @override
  String get modeOrchestrate => 'オーケストレート';

  @override
  String get modeAgentDescription =>
      'タスクそのものに取り組みます。ファイルの読み取りと編集、コマンドの実行を行います。';

  @override
  String get modePlanDescription => 'プランを読み取って提案し、承認を求めます。承認されるまで何も変更しません。';

  @override
  String get modeReviewDescription => '作業をレビューし、指摘事項を報告します。何も変更しません。';

  @override
  String get modeOrchestrateDescription =>
      '作業を子会話に委譲し、その進行を監督します。ファイルの編集やコマンドの実行は自分では行えません。';

  @override
  String get editorTheme => 'エディターのテーマ';

  @override
  String get editorThemeDescription =>
      'VS Code のカラーテーマをインポートして、埋め込みの差分表示とエディターを IDE に合わせます。';

  @override
  String get editorThemePasteHint => 'VS Code のカラーテーマ JSON ファイルの内容を貼り付けてください';

  @override
  String get editorThemeImported => 'テーマをインポートしました';

  @override
  String get editorThemeInvalid => '有効な VS Code テーマではないようです';

  @override
  String get importTheme => 'テーマをインポート';

  @override
  String get clearTheme => 'テーマをクリア';

  @override
  String get openInDiffViewer => '差分ビューアーで開く';

  @override
  String get shellCommand => 'コマンド';

  @override
  String get shellOutput => '出力';

  @override
  String get revertToHere => 'ここまで戻す';

  @override
  String get revertConfirmBody =>
      'この時点以降のメッセージを非表示にし、エージェントのファイル変更をこのターンまでロールバックしますか？後から取り消せます。';

  @override
  String get revert => '戻す';

  @override
  String get revertedToHere => 'ここまで戻しました';

  @override
  String get nothingToRevert => '戻すものはありません';

  @override
  String get undoRevert => '戻すを取り消す';

  @override
  String get revertUndone => '戻すを取り消しました';

  @override
  String get systemBehavior => 'システムの動作';

  @override
  String get keepAwakeTitle => 'エージェント実行中はコンピューターをスリープさせない';

  @override
  String get keepAwakeOnSubtitle => 'エージェントの作業中はコンピューターがスリープしません';

  @override
  String get keepAwakeOffSubtitle => 'エージェントの作業中でもコンピューターがスリープすることがあります';

  @override
  String get spaces => 'スペース';

  @override
  String get spacesHomeDescription => 'リストからスペースを選ぶか、新しく作成してください。';

  @override
  String get noSpacesYet => 'スペースはまだありません';

  @override
  String get newSpace => '新しいスペース';

  @override
  String get spaceName => 'スペース名';

  @override
  String get spaceReposHint => '含めるリポジトリ';

  @override
  String get newSpaceFolder => '新しいフォルダー';

  @override
  String get folderName => 'フォルダー名';

  @override
  String get spaceFolderNone => 'フォルダーなし';

  @override
  String get spaceFolderField => 'フォルダー';

  @override
  String get renameSpaceFolder => 'フォルダー名を変更';

  @override
  String get deleteSpaceFolder => 'フォルダーを削除';

  @override
  String get moveSpaceToFolder => 'フォルダーに移動';

  @override
  String get removeSpaceFromFolder => 'フォルダーから取り除く';

  @override
  String get spaceFolderActions => 'フォルダーの操作';

  @override
  String get deleteFolderWithSpacesWarning =>
      'スペースを完全に削除すると、そのメッセージと作業ツリーが全員から削除されます。この操作は元に戻せません。';

  @override
  String get deleteSpacesInFolder => 'このフォルダー内のスペースを完全に削除する';

  @override
  String get deleteFolderAndSpaces => 'フォルダーとスペースを削除';

  @override
  String get keepSpacesInFolder => 'それ以外の場合、スペースはどのフォルダーにも属さない状態になります。';

  @override
  String get noSpaceFoldersYet => 'フォルダーはまだありません';

  @override
  String get spaceFolderPin => 'フォルダーを固定';

  @override
  String get spaceFolderUnpin => 'フォルダーの固定を解除';

  @override
  String get spaceFolderCustomize => 'カスタマイズ…';

  @override
  String get spaceFolderCustomizeTitle => 'フォルダーをカスタマイズ';

  @override
  String get spaceFolderIconKindIcon => 'アイコン';

  @override
  String get spaceFolderIconKindEmoji => '絵文字';

  @override
  String get spaceFolderIconKindMonogram => 'モノグラム';

  @override
  String get spaceFolderEmojiHint => '絵文字を入力または貼り付け';

  @override
  String get spaceFolderMonogramHint => '1〜3文字';

  @override
  String get spaceFolderRemoveIcon => 'アイコンを削除';

  @override
  String get spaceFolderNoIconsMatch => '一致するアイコンがありません';

  @override
  String get spaceFolderColor => '色';

  @override
  String get spaceFolderColorNeutral => 'デフォルト';

  @override
  String get spaceFolderColorRed => '赤';

  @override
  String get spaceFolderColorOrange => 'オレンジ';

  @override
  String get spaceFolderColorAmber => 'アンバー';

  @override
  String get spaceFolderColorGreen => '緑';

  @override
  String get spaceFolderColorTeal => 'ティール';

  @override
  String get spaceFolderColorBlue => '青';

  @override
  String get spaceFolderColorPurple => '紫';

  @override
  String get spaceFolderColorPink => 'ピンク';

  @override
  String get spaceFolderPinnedTooltip => '固定済み';

  @override
  String get spaceFolderSharedTooltip => '共有済み';

  @override
  String spaceFolderShareTitle(String name) {
    return '\"$name\" を共有';
  }

  @override
  String get spaceFolderShareSubtitle =>
      '共有するまで非公開です。共有した相手は、リポジトリへのアクセス権の範囲内で、フォルダー内のスペースを開けます。';

  @override
  String get spaceFolderShareWorkspaceDesc => 'このワークスペースの全員がこのフォルダーを見られます';

  @override
  String get spaceFolderShareAddPerson => 'メンバーを追加';

  @override
  String get spaceFolderShareRole => 'ロール';

  @override
  String get sidebarMoveUp => '上に移動';

  @override
  String get sidebarMoveDown => '下に移動';

  @override
  String get spaceSortTooltip => 'スペースを並べ替え';

  @override
  String get spaceSortSection => '並べ替え';

  @override
  String get spaceSortLastUserMessage => 'ユーザーの最新メッセージ順';

  @override
  String get spaceSortCreatedAt => '作成日時';

  @override
  String get spaceSortManual => '手動';

  @override
  String get spaceFolderDenied => 'このフォルダーは変更できません。';

  @override
  String get spaceFolderLocked =>
      'このフォルダーを編集できる人か、スペースを共有できる人だけが、スペースをフォルダーから取り出せます。';

  @override
  String get spaceFolderNeedsShare =>
      'このスペースを移動すると、閲覧できる相手が変わります。スペースを共有できる人だけが行えます。';

  @override
  String get spaceFolderActionFailed => 'フォルダーを更新できませんでした。';

  @override
  String get ideSourceControl => 'ソース管理';

  @override
  String get stagedChanges => 'ステージ済みの変更';

  @override
  String get changes => '変更';

  @override
  String get stageFile => 'ステージ';

  @override
  String get unstageFile => 'アンステージ';

  @override
  String get stageAll => 'すべての変更をステージ';

  @override
  String get unstageAll => 'すべてアンステージ';

  @override
  String get stageChangesToCommit => 'コミットする変更をステージ';

  @override
  String get syncToPrHead => '最新のPRコミットを取得';

  @override
  String get syncedToPrHead => '最新のPRコミットに同期しました';

  @override
  String get syncPrHeadDirty => '同期する前に変更をコミットするか破棄してください';

  @override
  String get syncPrHeadFailed => 'PRのヘッドに同期できませんでした';

  @override
  String get spaceLabel => 'スペース';

  @override
  String get keybindingNewSpace => '新しいスペース';

  @override
  String get jumpToLatest => '最新へジャンプ';

  @override
  String get streaming => 'ストリーミング';

  @override
  String get newMessages => '新着';

  @override
  String get copyLink => 'リンクをコピー';

  @override
  String get linkCopied => 'リンクをコピーしました';

  @override
  String get agentResponding => 'エージェントが応答中';

  @override
  String get agentFinished => 'エージェントが完了しました';

  @override
  String get providerSignOut => 'サインアウト';

  @override
  String get providerWaitingForDeviceCode => 'ブラウザーでコードを確認するのを待っています…';

  @override
  String get providerDeviceCodeHint =>
      'このコードがブラウザーに表示されているものと一致することを確認してから承認してください。';

  @override
  String get providerPlanUsageLoading => 'プランの使用状況を確認しています…';

  @override
  String get providerPlanUsageUnavailable => 'このプランは使用状況を報告しませんでした。';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return '$provider の API キーを削除しますか？';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return '保存されたキーは削除され、再度表示できません。$provider のモデルを使うエージェントは、新しいキーを貼り付けるまで動作しません。';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return '$provider を削除しますか？';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'プロバイダーと保存されたキーが削除されます。そのモデルにピン留めされたエージェントは動作しなくなります。';
  }

  @override
  String get providerApiKeyHint => 'API キーを貼り付け';

  @override
  String get providerApiKeyStoredHint => '別の API キーを貼り付けて追加';

  @override
  String get providerAddAnotherAccount => '別のアカウントを追加';

  @override
  String get providerActiveBadge => '有効';

  @override
  String get providerSignInExpired => 'サインイン期限切れ';

  @override
  String get providerOauthAccountFallback => 'OAuthアカウント';

  @override
  String get providerApiKeyFallback => 'APIキー';

  @override
  String get providerRemoveCredentialConfirmTitle => 'この認証情報を削除しますか？';

  @override
  String get providerSignOutAccountConfirmTitle => 'このアカウントからログアウトしますか？';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return '$provider を使うエージェントは、ほかのキーやアカウントにフォールバックします。どれも残っていない場合は、追加するまで停止します。';
  }

  @override
  String get providerBaseUrlHint => 'ベースURL（任意）';

  @override
  String get addProvider => 'プロバイダーを追加';

  @override
  String get noCustomProviders => 'カスタムプロバイダーはまだありません。';

  @override
  String get providerNameLabel => '名前';

  @override
  String get apiTypeLabel => 'APIの種類';

  @override
  String get providerBaseUrlLabel => 'ベースURL';

  @override
  String get providerApiKeyOptionalHint => 'APIキー（任意）';

  @override
  String get dialectOpenAiCompatible => 'OpenAI互換';

  @override
  String get dialectAnthropicCompatible => 'Anthropic互換';

  @override
  String get removeProviderTooltip => 'プロバイダーを削除';

  @override
  String get providerLogInWithBrowser => 'ブラウザでログイン';

  @override
  String providerLoginDialogTitle(String provider) {
    return '$provider にログイン';
  }

  @override
  String providerLoginFailed(String error) {
    return 'ログインに失敗しました: $error';
  }

  @override
  String get providerWaitingForBrowser => 'ブラウザでの認可を待っています…';

  @override
  String get providerPasteCodeHint => 'またはブラウザのコードを貼り付け';

  @override
  String get providerCompleteLogin => '完了';

  @override
  String get providerConnectedApiKey => 'APIキーで接続済み';

  @override
  String get providerConnectedOauth => '接続済み';

  @override
  String providerConnectedAccount(String account) {
    return '接続済み · $account';
  }

  @override
  String get providerLocalReady => 'ローカル · 準備完了';

  @override
  String get providerNotConnected => '未接続';

  @override
  String get preparingWorkspace => 'ワークスペースを準備しています…';

  @override
  String provisioningRunningTasks(String repo) {
    return '$repo のワークツリータスクを実行しています…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return '$repo をクローンしています…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return '$repo のプルリクエストをチェックアウトしています…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'エージェント $agent をセットアップしています…';
  }

  @override
  String get workspacePrepFailed => 'ワークスペースのセットアップに失敗しました';

  @override
  String get workspacePrepStopped => 'ワークスペースのセットアップを停止しました';

  @override
  String get stopWorkspacePrep => '準備を停止';

  @override
  String get stopWorkspacePrepTooltip => 'このワークスペースの準備を停止';

  @override
  String get stopWorkspacePrepConfirm =>
      'このワークスペースの準備を停止しますか？進行中のクローンは破棄されます。ここからやり直すことができます。';

  @override
  String messageWillSendWhenReady(int count) {
    return '準備ができたら$count件のメッセージを送信します';
  }

  @override
  String get membersNav => 'メンバー';

  @override
  String get membersSettingsDescription =>
      'このワークスペースにアクセスできる人です。名簿、招待、監査証跡を管理できます';

  @override
  String get memberRosterLabel => 'メンバー名簿';

  @override
  String get memberRepoAccessAction => 'リポジトリアクセス';

  @override
  String memberRepoAccessTitle(String name) {
    return '$nameのリポジトリアクセス';
  }

  @override
  String get roleOwner => 'オーナー';

  @override
  String get roleAdmin => '管理者';

  @override
  String get roleMember => 'メンバー';

  @override
  String get roleViewer => '閲覧者';

  @override
  String get roleGuest => 'ゲスト';

  @override
  String get removeMemberTitle => 'メンバーを削除';

  @override
  String removeMemberConfirm(String name) {
    return '$nameをこのワークスペースから削除しますか？すぐにアクセスできなくなります。';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name は $count 件のドキュメントの唯一のオーナーです。引き継ぐ相手を選んでください。',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => '新しいオーナー';

  @override
  String get removeMemberCheckFailed => 'このメンバーが所有しているものを確認できませんでした。';

  @override
  String get transferOwnershipAction => '所有権を譲渡';

  @override
  String get transferOwnershipTitle => '所有権を譲渡';

  @override
  String transferOwnershipConfirm(String name) {
    return '$nameをこのワークスペースのオーナーにしますか？あなたは管理者になります。ワークスペースの削除や他の管理者のロール変更は、オーナーのみが行えます。';
  }

  @override
  String get transferOwnershipCta => '譲渡';

  @override
  String get auditTrailLabel => '認可監査証跡';

  @override
  String get auditTrailDescription => '許可と拒否のすべてをハッシュチェーンで記録し、改ざんや削除を検出できます。';

  @override
  String get auditVerifyChain => 'チェーンを検証';

  @override
  String auditChainIntact(int count) {
    return 'チェーンは正常です — $count件を検証済み';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'エントリ$seqでチェーンが切れています: $reason';
  }

  @override
  String get auditEmpty => 'まだ記録された決定はありません。';

  @override
  String get auditDenied => '拒否';

  @override
  String get auditAllowed => '許可';

  @override
  String auditOnBehalfOf(String user) {
    return '$userの代理';
  }

  @override
  String get policyTemplatesLabel => 'ポリシーテンプレート';

  @override
  String get policyTemplatesDescription => '初期方針を適用するか、ワークスペース間で移動できます。';

  @override
  String get policyTemplateStrict => '厳格';

  @override
  String get policyTemplateBalanced => 'バランス';

  @override
  String get policyTemplatePermissive => '寛容';

  @override
  String get policyTemplateApply => '適用';

  @override
  String policyTemplateApplied(int count) {
    return '$count件のルールを適用しました';
  }

  @override
  String get policyExport => 'ポリシーをコピー';

  @override
  String get policyExported => 'ポリシーをクリップボードにコピーしました';

  @override
  String get policyImport => 'ポリシーを貼り付け';

  @override
  String policyImported(int count) {
    return '$count件のルールをインポートしました';
  }

  @override
  String get approveAndRemember => '8時間承認';

  @override
  String get approveAndRememberTooltip =>
      'この操作を承認し、このワークスペースでは同様の確認を8時間求めません。期限が来ると自動で無効になります。';

  @override
  String get unknownUserLabel => '不明なユーザー';

  @override
  String get inviteMember => 'メンバーを招待';

  @override
  String get inviteRepoAccessHeader => 'リポジトリアクセス';

  @override
  String get inviteRepoAccessExplainer =>
      'チェックしたリポジトリだけが、選択した権限で招待先に共有されます。それ以外は表示されません。';

  @override
  String get grantLevelRead => '読み取り';

  @override
  String get grantLevelReview => 'レビュー';

  @override
  String get grantLevelWrite => '書き込み';

  @override
  String get inviteExpiryLabel => '有効期限';

  @override
  String get expiryOneDay => '1日';

  @override
  String get expirySevenDays => '7日';

  @override
  String get expiryThirtyDays => '30日';

  @override
  String get createInviteAction => '招待を作成';

  @override
  String get inviteOneTimeCodeLabel => 'ワンタイムコード';

  @override
  String get inviteCodeShownOnce => 'このコードは一度しか表示されません。今すぐコピーしてください。';

  @override
  String get inviteLinkLabel => '招待リンク';

  @override
  String get inviteRedeemHint => 'コードを招待相手に共有してください。相手はあなたのサーバーURLで引き換えます。';

  @override
  String get inviteScanQr => 'またはQRコードをスキャンして引き換え';

  @override
  String get inviteLoopbackWarningTitle => '招待がローカルアドレスを指しています';

  @override
  String get inviteLoopbackWarningBody =>
      '他のマシンのコラボレーターはこのサーバーに到達できません。トンネルを開始する（設定 → 連携 → このサーバーを共有）か、ネットワークにバインドして、ホスト外のユーザーが接続できるようにしてください。';

  @override
  String get inviteStatusOpen => '未使用';

  @override
  String get inviteStatusUsed => '使用済み';

  @override
  String get inviteStatusRevoked => '失効';

  @override
  String get inviteStatusExpired => '期限切れ';

  @override
  String inviteCreatedTime(String time) {
    return '$timeに作成';
  }

  @override
  String inviteExpiresOn(String date) {
    return '$dateに期限切れ';
  }

  @override
  String get noActivityYet => 'アクティビティはまだありません';

  @override
  String get couldNotLoadMembers => 'メンバーを読み込めませんでした';

  @override
  String get couldNotLoadInvites => '招待を読み込めませんでした';

  @override
  String get couldNotLoadActivity => 'アクティビティを読み込めませんでした';

  @override
  String get yourDevices => '自分のデバイス';

  @override
  String get yourDevicesDescription => 'このサーバーでアカウントにペアリング済みのクライアント。';

  @override
  String get noOwnDevices => 'アカウントにペアリングされたデバイスはまだありません';

  @override
  String get renameDeviceTitle => 'デバイスの名前を変更';

  @override
  String get revokeDeviceTitle => 'デバイスを失効';

  @override
  String revokeDeviceConfirm(String label) {
    return '$labelを失効しますか？即座に切断され、このサーバーには到達できなくなります。';
  }

  @override
  String devicePairedTime(String time) {
    return '$timeにペアリング';
  }

  @override
  String deviceLastSeenTime(String time) {
    return '最終接続 $time';
  }

  @override
  String get deviceNeverSeen => '未接続';

  @override
  String get deviceAwaitingApproval => '承認待ち';

  @override
  String get profileSectionLabel => 'プロフィール';

  @override
  String get displayNameLabel => '表示名';

  @override
  String get emailLabel => 'メールアドレス';

  @override
  String get gitAuthorNameLabel => 'Git作成者名';

  @override
  String get gitAuthorEmailLabel => 'Git作成者のメールアドレス';

  @override
  String get profileSaved => 'プロフィールを保存しました';

  @override
  String get presenceOnline => 'オンライン';

  @override
  String get presenceIdle => 'アイドル';

  @override
  String get presenceTyping => '入力中…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'オンラインのメンバー';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => '取り込み中モードをオンにする';

  @override
  String get dndTooltipOff => '取り込み中モードをオフにする';

  @override
  String get startPresenting => '発表を開始';

  @override
  String get stopPresenting => '発表を終了';

  @override
  String spotlightPresentingBanner(String name) {
    return '$nameが発表中です';
  }

  @override
  String get spotlightLeave => '退出';

  @override
  String typingIndicator(String name) {
    return '$nameが入力中…';
  }

  @override
  String get ideTabNotes => 'ノート';

  @override
  String get ideSidebarAllViews => 'すべてのビュー';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'すべてのビュー（$count件非表示）';
  }

  @override
  String get ideSidebarPinView => 'サイドバーにピン留め';

  @override
  String get ideSidebarUnpinView => 'サイドバーのピン留めを解除';

  @override
  String get notesEmptyHint => 'この会話を引き継ぐ人のためにノートを追加…';

  @override
  String get notesEditTooltip => 'ノートを編集';

  @override
  String notesUpdatedBy(String name, String time) {
    return '$nameが$timeに更新';
  }

  @override
  String notesEditingHint(String name) {
    return '$nameが編集中';
  }

  @override
  String get notesSaveFailed => 'ノートを保存できませんでした';

  @override
  String get reactionAddTooltip => 'リアクションを追加';

  @override
  String reactionToggleTooltip(String emoji) {
    return '$emojiでリアクション';
  }

  @override
  String get reactionThumbsUp => 'いいね';

  @override
  String get reactionThumbsDown => 'よくないね';

  @override
  String get reactionLaugh => '笑い';

  @override
  String get reactionHooray => 'やったー';

  @override
  String get reactionConfused => '困惑';

  @override
  String get reactionHeart => 'ハート';

  @override
  String get reactionRocket => 'ロケット';

  @override
  String get reactionEyes => '目';

  @override
  String get commentReact => 'リアクション';

  @override
  String get commentResolveThread => 'スレッドを解決';

  @override
  String get commentReopenThread => 'スレッドを再開';

  @override
  String get commentCopyLink => 'コメントへのリンクをコピー';

  @override
  String get commentCopyMarkdown => 'Markdown としてコピー';

  @override
  String get commentCopyThreadMarkdown => 'スレッドを Markdown としてコピー';

  @override
  String get commentCopyPrompt => 'プロンプトとしてコピー';

  @override
  String get commentCopyThreadPrompt => 'スレッドをプロンプトとしてコピー';

  @override
  String get commentSendToAgent => 'エージェントに送る';

  @override
  String get commentDelete => 'コメントを削除';

  @override
  String get commentEdit => 'コメントを編集';

  @override
  String get commentActions => 'コメントの操作';

  @override
  String get commentDeleteTitle => 'このコメントを削除しますか？';

  @override
  String get commentDeleteBody => 'プルリクエストから取り除かれます。';

  @override
  String get commentSentToAgent => 'エージェントに送りました';

  @override
  String get commentSendFailed => 'このコメントをエージェントに送れませんでした';

  @override
  String get commentDeleteFailed => 'このコメントを削除できませんでした';

  @override
  String get autonomyDialLabel => '自律度';

  @override
  String get autonomyProposeOnly => '提案のみ';

  @override
  String get autonomyActWithApproval => '承認後に実行';

  @override
  String get autonomyActFreely => '自由に実行';

  @override
  String get autonomyDefaultOption => 'デフォルト';

  @override
  String get checkerLabel => 'チェッカー';

  @override
  String get checkerNone => 'なし';

  @override
  String get checkerCaption => 'チェッカーは他のエージェントの完了した実行をレビューします。';

  @override
  String get takeoverTooltip => 'ワークツリーを引き継ぐ';

  @override
  String get takeoverBannerSelf => 'この会話のワークツリーを引き継ぎました';

  @override
  String takeoverBannerOther(String name) {
    return '$nameがこの会話のワークツリーを引き継ぎました';
  }

  @override
  String get handBackButton => '返却';

  @override
  String get handBackDialogTitle => 'ワークツリーを返却';

  @override
  String get handBackDialogNoteHint => 'エージェントへの任意のメモ…';

  @override
  String takeoverFailed(String message) {
    return '引き継げませんでした: $message';
  }

  @override
  String handBackFailed(String message) {
    return '返却できませんでした: $message';
  }

  @override
  String get planReject => '却下';

  @override
  String get recentLabel => '最近';

  @override
  String get cheatSheetTitle => 'キーボードショートカット';

  @override
  String get cheatSheetGlobal => 'グローバル';

  @override
  String get cheatSheetThisScreen => 'この画面';

  @override
  String get cheatSheetReservedInBrowser => 'ブラウザ予約済み';

  @override
  String get keybindingCheatSheet => 'キーボードショートカット';

  @override
  String get keybindingUndo => '元に戻す';

  @override
  String get keybindingRedo => 'やり直す';

  @override
  String get undone => '元に戻しました';

  @override
  String get redone => 'やり直しました';

  @override
  String get undoFailed => '元に戻せませんでした';

  @override
  String get undoLabelTicketEdit => 'チケット編集';

  @override
  String get undoLabelMessageEdit => 'メッセージ編集';

  @override
  String get undoLabelTodoStatus => 'todoステータス';

  @override
  String get inboxTitle => '受信トレイ';

  @override
  String get inboxReview => 'レビュー';

  @override
  String get inboxOpen => '開く';

  @override
  String get inboxAllCaughtUp => 'すべて対応済みです';

  @override
  String get inboxGitHubDownTitle => 'GitHubがダウンしている可能性があります';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHubが$statusを報告しているため、このリストにないプルリクエストは、実際に完了したのではなく表示漏れの可能性があります。';
  }

  @override
  String get inboxGitHubIdentityTitle => 'GitHubアカウントを確認できませんでした';

  @override
  String get inboxGitHubIdentityBody =>
      '受信トレイはGitHub上のあなたのアカウントで並べ替えられます。読み込まれるまでは、プルリクエストの待ちがあっても空のまま表示されます。';

  @override
  String get inboxSeverityBlocking => 'ブロック中';

  @override
  String get inboxSeverityWaiting => '待機中';

  @override
  String get inboxSeverityInfo => '情報';

  @override
  String get inboxSyncFailed => '同期に失敗しました';

  @override
  String get inboxNeedsYourAttention => '要対応';

  @override
  String get inboxSectionNeedsYourReview => 'レビュー待ち';

  @override
  String get inboxSectionReturnedToYou => '差し戻し';

  @override
  String get inboxSectionApproved => '承認済み';

  @override
  String get inboxSectionDrafts => 'ドラフト';

  @override
  String get inboxSectionWaitingForReviewers => 'レビュアー待ち';

  @override
  String get inboxSectionMergingAndMerged => 'マージ中・マージ済み';

  @override
  String get inboxSectionWaitingForAuthor => '作成者待ち';

  @override
  String get inboxColumnTitle => 'タイトル';

  @override
  String get inboxColumnChanges => '変更';

  @override
  String get inboxColumnUpdated => '更新';

  @override
  String get inboxReviewApproved => '承認済み';

  @override
  String get inboxReviewChangesRequested => '変更リクエスト';

  @override
  String get inboxHeroSubtitle => 'あなたに関わるすべてのプルリクエストを、次のアクション別に整理します。';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のプルリクエストがレビュー待ちです',
      one: '1件のプルリクエストがレビュー待ちです',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件があなたに差し戻されています',
      one: '1件があなたに差し戻されています',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted => '変更は保存されず、元に戻されました';

  @override
  String get offlinePendingLabel => '保留中';

  @override
  String get offlineSyncingLabel => '同期中';

  @override
  String get copyLinkLabel => 'このページへのリンクをコピー';

  @override
  String get agentsSectionLabel => 'エージェント';

  @override
  String get fleetWorkersTitle => 'ワーカー';

  @override
  String get fleetWorkersSubtitle => 'ジョブを実行できるマシン';

  @override
  String get fleetJobsTitle => 'ジョブ';

  @override
  String get fleetJobsSubtitle => 'フリート全体に分散された作業';

  @override
  String get fleetNoWorkers =>
      'ワーカーはまだありません — `cc_worker --server <url>` を実行している2台目のマシンがフリートに参加します。';

  @override
  String get fleetNoJobs => 'ジョブはありません。';

  @override
  String get fleetError => 'フリートを読み込めませんでした';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countコア',
      one: '1コア',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'ハートビート $time';
  }

  @override
  String get fleetNoHeartbeat => 'ハートビートはまだありません';

  @override
  String fleetLastErrorLabel(String error) {
    return '最後のエラー: $error';
  }

  @override
  String get fleetDrain => 'ドレイン';

  @override
  String get fleetResume => '再開';

  @override
  String get fleetRevoke => '失効';

  @override
  String get fleetRemove => '削除';

  @override
  String get fleetRevokeTitle => 'ワーカーを失効しますか？';

  @override
  String fleetRevokeBody(String name) {
    return '$nameを失効しますか？セッションが終了し、実行中のジョブは再割り当てされます。';
  }

  @override
  String get fleetRemoveTitle => 'ワーカーを削除しますか？';

  @override
  String fleetRemoveBody(String name) {
    return '$nameをフリートから削除しますか？そのレコードは削除されます。';
  }

  @override
  String get fleetActionFailed => '操作に失敗しました';

  @override
  String get fleetJobUnassigned => '未割り当て';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '試行 $attempts/$max';
  }

  @override
  String get fleetPlacementReasons => '配置の決定';

  @override
  String get fleetNoPlacements => '配置の決定はまだありません。';

  @override
  String get fleetStatusOnline => 'オンライン';

  @override
  String get fleetStatusDraining => 'ドレイン中';

  @override
  String get fleetStatusOffline => 'オフライン';

  @override
  String get fleetStatusIncompatible => '非互換';

  @override
  String get fleetStatusRevoked => '失効済み';

  @override
  String get fleetJobStatusQueued => 'キュー待ち';

  @override
  String get fleetJobStatusRunning => '実行中';

  @override
  String get fleetJobStatusSucceeded => '成功';

  @override
  String get fleetJobStatusFailed => '失敗';

  @override
  String get fleetJobStatusCancelled => 'キャンセル済み';

  @override
  String get evalsNoSuites => '評価スイートはまだありません。';

  @override
  String get evalsError => '評価を読み込めませんでした';

  @override
  String get evalsStarterBadge => 'スターター';

  @override
  String evalsDefaultBatch(int count) {
    return 'デフォルトのバッチ数: $count';
  }

  @override
  String get evalsRecentRuns => '最近の実行';

  @override
  String get evalsNoRuns => '実行はまだありません。';

  @override
  String get evalsPassRate => '合格率';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return '$whoによる';
  }

  @override
  String evalsRunFinished(String rate) {
    return '評価が完了 — $rate合格';
  }

  @override
  String get evalsRunFailed => 'スイートを実行できませんでした';

  @override
  String get evalsRun => '実行';

  @override
  String get evalsStatusQueued => 'キュー待ち';

  @override
  String get evalsStatusRunning => '実行中';

  @override
  String get evalsStatusPassed => '合格';

  @override
  String get evalsStatusFailed => '失敗';

  @override
  String get bannerCalendarReconnect => '再接続';

  @override
  String get bannerView => '表示';

  @override
  String get soundscapeTitle => 'サウンドスケープ';

  @override
  String get soundscapePlay => '再生';

  @override
  String get soundscapePause => '一時停止';

  @override
  String get soundscapeMoodLabel => 'ムード';

  @override
  String get soundscapeMoodFocus => '集中';

  @override
  String get soundscapeMoodRelax => 'リラックス';

  @override
  String get soundscapeMoodSleep => '睡眠';

  @override
  String get soundscapeMoodRise => '上昇';

  @override
  String get soundscapeVolumeLabel => '音量';

  @override
  String get soundscapeTuneLabel => '音色';

  @override
  String get soundscapeTuneMellow => 'まろやか';

  @override
  String get soundscapeTuneBright => '明るい';

  @override
  String get soundscapeTuneEnergetic => 'エネルギッシュ';

  @override
  String get soundscapeTuneSpacy => 'スペーシー';

  @override
  String get soundscapeTuneResetHint => 'ダブルタップでリセット';

  @override
  String get soundscapeSceneLabel => '再生中';

  @override
  String get soundscapeSceneLoading => '環境音を調整中…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => '場所';

  @override
  String get soundscapeLocationDetecting => '場所を検出中…';

  @override
  String get soundscapeLocationAutoNote => '位置情報はこのデバイスから取得します。';

  @override
  String get soundscapeRefreshWeather => '天気を更新';

  @override
  String get soundscapeAutoStartLabel => '集中モードと一緒に開始';

  @override
  String get soundscapeAutoStartDescription =>
      '集中セッションを開始すると、サウンドスケープを自動再生します。';

  @override
  String get soundscapeReturnToApp => 'アプリに戻る';

  @override
  String get soundscapePopOut => 'プレーヤーをポップアウト';

  @override
  String get discussion => 'ディスカッション';

  @override
  String get chat => 'チャット';

  @override
  String get saving => '保存中…';

  @override
  String get saved => '保存しました';

  @override
  String get saveFailed => '保存できませんでした';

  @override
  String get commitAndPush => 'コミットしてプッシュ';

  @override
  String get commit => 'コミット';

  @override
  String get commitAmend => 'コミット（amend）';

  @override
  String get commitAndSync => 'コミットして同期';

  @override
  String get scmSyncChanges => '変更を同期';

  @override
  String get scmPublishBranch => 'ブランチを公開';

  @override
  String get scmSyncFailed => '同期に失敗しました';

  @override
  String get scmSyncDirty => '同期する前に変更をコミットするか破棄してください';

  @override
  String get scmSynced => '同期しました';

  @override
  String get scmPushRefused => 'プッシュは拒否されました';

  @override
  String get scmPulledPushRefused => 'プルは完了しましたが、プッシュは拒否されました';

  @override
  String get scmPushRefusedHint => 'リモートまたはフックが更新を拒否しました';

  @override
  String get scmSelectBranch => 'チェックアウトするブランチを選択';

  @override
  String get scmCreateBranch => '新しいブランチを作成…';

  @override
  String get scmCreateBranchFrom => '開始地点から新しいブランチを作成…';

  @override
  String get scmCheckoutDetached => '切り離してチェックアウト…';

  @override
  String get scmBranchName => 'ブランチ名';

  @override
  String get scmCreateBranchTitle => 'ブランチを作成';

  @override
  String scmFromRef(String ref) {
    return '⁨$ref⁩ から';
  }

  @override
  String get scmCheckoutFailed => 'ブランチを切り替えられませんでした';

  @override
  String get scmCheckoutDirty => 'ブランチを切り替える前に変更をコミットまたは破棄してください';

  @override
  String scmSwitchedToBranch(String branch) {
    return '⁨$branch⁩ に切り替えました';
  }

  @override
  String scmDetachedAt(String ref) {
    return '⁨$ref⁩ で切り離しました';
  }

  @override
  String get scmDetachedHead => '切り離された HEAD';

  @override
  String get scmNoBranches => '一致するブランチがありません';

  @override
  String get scmBranches => 'ブランチ';

  @override
  String get scmRemoteBranches => 'リモートブランチ';

  @override
  String get scmTags => 'タグ';

  @override
  String get scmPickStartPoint => '開始地点を選択';

  @override
  String get scmSwitchBranch => 'ブランチを切り替え';

  @override
  String get scmPullConflictTitle => 'プルすると競合します';

  @override
  String scmPullConflictBody(int count, String branch) {
    return '⁨$branch⁩ に $count 件のコミットをプルすると、この作業ツリーの変更と競合します。';
  }

  @override
  String get scmAskAi => 'AIに頼む';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return '⁨$repo⁩ の ⁨$branch⁩ をプルしてください。上流より $count 件遅れており、プルはローカルの作業と競合します。競合を解消してプルを完了してください。';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'メッセージ（$shortcut で “$branch” にコミット）';
  }

  @override
  String get committed => 'コミットしました';

  @override
  String get commitAmended => 'コミットをamendしました';

  @override
  String get commitFailed => 'コミットに失敗しました';

  @override
  String get moreCommitActions => 'その他のコミット操作';

  @override
  String get sourceControl => 'ソース管理';

  @override
  String get openInEditor => 'エディタで開く';

  @override
  String get regexTesterTitle => '正規表現をテスト';

  @override
  String get regexTesterHint => 'サンプルを入力';

  @override
  String get regexMatch => '一致';

  @override
  String get regexNoMatch => '一致なし';

  @override
  String get regexInvalidPattern => '無効なパターン';

  @override
  String get symbolLookupNone => 'インデックスにもこのプルリクエストにも定義がありません';

  @override
  String get symbolLookupInDiff => 'このプルリクエスト内で見つかりました';

  @override
  String get symbolLookupFromBase =>
      'ベースのチェックアウトから — この PR の worktree はまだインデックスされていません';

  @override
  String get symbolImplementations => '実装';

  @override
  String symbolCallersCount(int count) {
    return '$count 件の呼び出し元';
  }

  @override
  String get commitMessageHint => 'コミットメッセージ';

  @override
  String get pushedToPr => 'PRにプッシュしました';

  @override
  String get pushFailed => 'プッシュに失敗しました';

  @override
  String get reviewFindings => '指摘事項';

  @override
  String get treeLabel => 'ツリー';

  @override
  String get diffViewSettings => '差分ビューの設定';

  @override
  String get splitViewLabel => '分割';

  @override
  String get unifiedViewLabel => '統合';

  @override
  String get wrapLines => '行の折り返し';

  @override
  String get shiftClickSelectRange => 'Shift+クリックで範囲選択';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countファイル',
      one: '1ファイル',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return '小さいPR — $files、レビュー約$minutes分';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return '中規模のPR — $files、約$minutes分のレビュー時間を確保してください';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return '大きなPR — $files、レビュー前に分割を検討してください';
  }

  @override
  String get searchInFiles => 'ファイル内を検索';

  @override
  String get showFileList => 'ファイルリストを表示';

  @override
  String get searchInFilesHintField => 'ファイル内を検索…';

  @override
  String get searchInFilesHint => 'プルリクエストの全ファイルを検索';

  @override
  String get searchInWholeRepo => 'リポジトリ全体を検索';

  @override
  String get searchInThisPullRequest => 'このプルリクエスト内を検索';

  @override
  String get searchNoResults => '結果が見つかりませんでした';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の結果',
      one: '1件の結果',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$filesファイル',
      one: '1ファイル',
    );
    return '$_temp0（$_temp1）';
  }

  @override
  String get discardChangesTitle => '変更を破棄しますか？';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countファイル',
      one: '1ファイル',
    );
    return '$_temp0をHEADまで破棄しますか？この操作は取り消せません。';
  }

  @override
  String get discardAll => 'すべて破棄';

  @override
  String get discardFailed => '変更を破棄できませんでした';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countファイル',
      one: '1ファイル',
    );
    return '$_temp0を破棄しました';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$revertedファイル',
      one: '1ファイル',
    );
    return '$_temp0を破棄しました。$skipped件はスキップ（未追跡）';
  }

  @override
  String get prWorktreeUnavailable => 'ワークスペースの準備ができていません';

  @override
  String get prWorktreeUnavailableHint =>
      'プルリクエストのファイルの準備に失敗しました。プルリクエストを開き直して再試行してください。';

  @override
  String get timestampRelativeLabel => '相対表示';

  @override
  String get timestampRawLabel => 'タイムスタンプ';

  @override
  String get previewDeployment => 'プレビューデプロイ';

  @override
  String previewDeploymentTab(String site) {
    return 'プレビュー: $site';
  }

  @override
  String get askForReview => 'レビューを依頼…';

  @override
  String get closePrsConfirmTitle => 'プルリクエストをクローズしますか？';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のプルリクエストをクローズしますか？',
      one: '1件のプルリクエストをクローズしますか？',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のプルリクエストをクローズしました',
      one: '1件のプルリクエストをクローズしました',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のプルリクエストをアサインしました',
      one: '1件のプルリクエストをアサインしました',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のプルリクエストにレビューを依頼しました',
      one: '1件のプルリクエストにレビューを依頼しました',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の操作に失敗',
      one: '1件の操作に失敗',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'ダイアグラム';

  @override
  String get diagramViewSource => 'ソースを表示';

  @override
  String get diagramHideSource => 'ソースを隠す';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'ダイアグラムのプレビューは利用できません（$reason）';
  }

  @override
  String get planUnavailable => 'プランは利用できません';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countステップ',
      one: '1ステップ',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => '承認して実行';

  @override
  String get planStatusProposed => 'プラン提案';

  @override
  String get planStatusApproved => 'プラン承認済み';

  @override
  String get planStatusRejected => 'プラン却下';

  @override
  String get planStatusSuperseded => 'プラン置き換え済み';

  @override
  String planRevisionLabel(int revision) {
    return 'リビジョン $revision';
  }

  @override
  String get planOpen => 'プランを開く';

  @override
  String get planTabTitle => 'プラン';

  @override
  String get planRefineTitle => 'プランを修正';

  @override
  String get planRefineHint => '何を変更しますか？';

  @override
  String get planRejectTitle => 'プランを却下';

  @override
  String get planRejectReasonHint => '理由（任意）';

  @override
  String get planStepsHeading => 'ステップ';

  @override
  String get planClarificationsHeading => '確認事項';

  @override
  String planDependsOn(String steps) {
    return '$steps に依存';
  }

  @override
  String get modeDegraded => '機能制限';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return '$adapterの$modeモードはサンドボックスのみに依存します。エージェント独自のファイルツールは傍受されません。';
  }

  @override
  String get artifactUnavailable => 'アーティファクトは利用できません';

  @override
  String artifactRevisionLabel(int count) {
    return '$count件のリビジョン';
  }

  @override
  String get artifactShowMore => 'さらに表示';

  @override
  String get artifactShowLess => '表示を減らす';

  @override
  String get artifactCopy => 'コピー';

  @override
  String get artifactCopied => 'アーティファクトをコピーしました';

  @override
  String get artifactsTabLabel => 'アーティファクト';

  @override
  String get ideTabMemory => 'メモリ';

  @override
  String get spaceMemoryEmptyTitle => 'このスペースにはまだメモリがありません';

  @override
  String get spaceMemoryEmptyBody =>
      'このスペースのすべての実行は、開始前にメモリを読みます。決定事項、規約、物の場所を書き留め、重要なチケットやドキュメントを添付してください。';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'このスペースのすべての実行は、開始前にメモリを読みます。まだ誰も書いていません。';

  @override
  String get spaceMemoryWrite => 'メモリを書く';

  @override
  String get spaceMemoryEdit => '編集';

  @override
  String get spaceMemoryEditorHint => '決定事項、規約、物の場所、未解決の課題…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return '$name が $time に更新';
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
      other: '$countString / $limitString 文字',
      one: '$countString / 1 文字',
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
      other: '上限を $overString 文字超えています。メモリは短くし、長い資料はドキュメントとして添付してください。',
      one: '上限を 1 文字超えています。メモリは短くし、長い資料はドキュメントとして添付してください。',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly => 'このメモリは読めますが、変更はできません。';

  @override
  String get spaceMemoryConflictTitle => '編集中にメモリが変更されました';

  @override
  String get spaceMemoryConflictBody =>
      '保存済みの版と下書きを比べてから、保存済みの版を読み込むか、下書きを上書き保存してください。';

  @override
  String get spaceMemoryConflictLatest => '保存済みの版';

  @override
  String get spaceMemoryConflictDraft => 'あなたの下書き';

  @override
  String get spaceMemoryConflictReload => '保存済みの版を読み込む';

  @override
  String get spaceMemoryConflictOverwrite => '下書きを上書き保存';

  @override
  String get spaceMemoryAttachmentsTitle => '添付';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString / $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'このスペースのすべての実行が知っておくべきチケットやドキュメントを添付してください。';

  @override
  String get spaceMemoryAttach => '添付';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'メモリに添付できるのは最大 $limitString 件です。別のものを添付するには、1 件削除してください。',
      one: 'メモリに添付できるのは最大 1 件です。別のものを添付するには、削除してください。',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'あなたは閲覧できません';

  @override
  String get spaceMemoryAttachmentMissing => '削除済み、またはゴミ箱内';

  @override
  String get spaceMemoryKindTicket => 'チケット';

  @override
  String get spaceMemoryKindDocument => 'ドキュメント';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'スペースのメモリに添付';

  @override
  String get spaceMemoryPickerSearch => 'チケットとドキュメントを検索';

  @override
  String get spaceMemoryPickerTickets => 'チケット';

  @override
  String get spaceMemoryPickerDocuments => 'ドキュメント';

  @override
  String get spaceMemoryPickerNoMatches => '一致するものはありません';

  @override
  String get spaceMemoryPickerAttached => '添付済み';

  @override
  String get spaceMemoryRefusalConflict =>
      '開いてから、メモリが変更されました。保存済みの版を読み込んでから、もう一度お試しください。';

  @override
  String get spaceMemoryRefusalTooLong =>
      'メモリが長すぎます。短くし、長い資料はドキュメントとして添付してください。';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'メモリには、これ以上添付できません。先に 1 件削除してください。';

  @override
  String get artifactsEmptyTitle => 'アーティファクトはまだありません';

  @override
  String get artifactsEmptyBody =>
      'エージェントがここでテーブル、チャート、ダイアグラムを公開すると、このリストに表示されます。';

  @override
  String get artifactRevisionPickerLabel => 'リビジョン';

  @override
  String get artifactRestoreRevision => 'このリビジョンを復元';

  @override
  String get artifactOpenInTab => 'タブで開く';

  @override
  String get artifactTitleFallback => 'アーティファクト';

  @override
  String get providerGenerationLabel => '生成のデフォルト';

  @override
  String get providerGenerationHint =>
      'フィールドを空にすると、エンドポイント独自のデフォルトが使用されます。モデルは独自の出力上限とサンプリングレシピを公開しており、他の値で動かすと品質が低下する場合があります。';

  @override
  String get providerMaxTokensLabel => '最大出力トークン';

  @override
  String get addModel => 'モデルを追加';

  @override
  String get modelListTitle => 'モデルリスト';

  @override
  String get railProvidersGroup => 'プロバイダー';

  @override
  String get railCustomProvidersGroup => 'カスタムプロバイダー';

  @override
  String get editModelSettings => 'モデル設定を編集';

  @override
  String get modelIdLabel => 'モデルID';

  @override
  String get modelIdImmutableHint => 'エンドポイントが提供するID。リストに追加した後は変更できません。';

  @override
  String get contextWindowLabel => 'コンテキストウィンドウ';

  @override
  String get inputTypesLabel => '入力タイプ';

  @override
  String get outputTypesLabel => '出力タイプ';

  @override
  String get modalityText => 'テキスト';

  @override
  String get modalityImage => '画像';

  @override
  String get modalityAudio => '音声';

  @override
  String get modalityVideo => '動画';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => '自動に戻す';

  @override
  String get modelOverrideEdited => '編集済み';

  @override
  String get manualModelBadge => '手動追加';

  @override
  String get modelIdRequired => 'モデルIDを入力してください。';

  @override
  String get modelTokensInvalid => 'トークン数を正の整数で入力してください。';

  @override
  String get removeModelAction => 'モデルを削除';

  @override
  String removeModelConfirmTitle(String model) {
    return '$modelを削除しますか？';
  }

  @override
  String get removeModelConfirmBody =>
      'モデルはリストから外れ、それに固定されたエージェントは動作しなくなります。プロバイダーには影響しません。';

  @override
  String get addModelProviderTitle => 'モデルプロバイダーを追加';

  @override
  String get addModelProviderDescription => 'カスタムAPIエンドポイントとそのモデルを設定します。';

  @override
  String get modelListEmptyHint => 'モデルが設定されていません。チャットで使用するにはモデルを追加してください。';

  @override
  String get addProviderModelsHint =>
      'エンドポイントが応答すると、モデルが自動的に取得されます。一覧を返せない場合にのみ手動で追加してください。';

  @override
  String get providerTemperatureLabel => 'Temperature';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => '生成のデフォルトを保存しました';

  @override
  String get providerGenerationInvalid =>
      '値を確認してください: 最大出力トークンとtop-kは正の数、temperatureは0〜2、top-pは0〜1にしてください。';

  @override
  String get providerGenerationOverridden => '上書き済み';

  @override
  String get branchNotPushed => '未プッシュ';

  @override
  String branchNotOnRemote(String branch) {
    return '「$branch」はこの会話にのみ存在します';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHubにはまだこのブランチが存在しないため、プルリクエストでは利用できません。公開すると、ワークツリー内のコミット済みのものだけがプッシュされ、未コミットの変更はそのまま残ります。';

  @override
  String get publishBranch => 'ブランチを公開';

  @override
  String branchPublished(String branch) {
    return '「$branch」をoriginに公開しました';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'ブランチを公開しました。未コミットの変更$count件は含まれていません。';
  }

  @override
  String get composePrLoadingBranches => 'GitHubからブランチを読み込み中…';

  @override
  String get composePrBranchesFailed =>
      'GitHubからブランチを読み込めませんでした。ブランチ名を入力するか、GitHub接続を確認してください。';

  @override
  String get composePrSubtitleFromSpace =>
      'この会話のブランチから — GitHubに存在しない場合は先に公開してください';

  @override
  String get obsTabInsights => 'インサイト';

  @override
  String get obsTabLive => 'ライブ';

  @override
  String get obsTabQuality => '品質';

  @override
  String get obsTabUsage => '使用量';

  @override
  String get obsUsageTotalTokens => '合計トークン';

  @override
  String get obsUsagePeakTokens => 'ピークトークン';

  @override
  String get obsUsageLongestSession => '最長セッション';

  @override
  String get obsUsageCurrentStreak => '現在の連続日数';

  @override
  String get obsUsageLongestStreak => '最長連続日数';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
      one: '1日',
      zero: '0日',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'トークンアクティビティ';

  @override
  String get obsUsageActivityModeLabel => 'トークンアクティビティモード';

  @override
  String get obsUsageModeDaily => '日別';

  @override
  String get obsUsageModeWeekly => '週別';

  @override
  String get obsUsageModeCumulative => '累積';

  @override
  String get obsUsageTimeRange => '期間';

  @override
  String get obsUsageTrendTitle => '日別トークントレンド';

  @override
  String get obsUsageModelUsage => 'モデル別使用量';

  @override
  String get obsUsageTokensLabel => 'トークン';

  @override
  String get obsUsageNoActivity => '記録されたトークン使用量はまだありません';

  @override
  String get obsUsageOtherModels => 'その他';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokensトークン';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return '$startから$endまでのトークンアクティビティ。アクティブ日数は$activeDays日。最繁忙日は$peakトークン。';
  }

  @override
  String get obsScreenSubtitle => 'エージェントのライブ制御、コスト帰属、割り当て、品質シグナル';

  @override
  String get obsRangeLast24h => '過去24時間';

  @override
  String get obsRangeLast7d => '過去7日間';

  @override
  String get obsRangeLast30d => '過去30日間';

  @override
  String get obsRangeAll => '全期間';

  @override
  String get obsAddFilter => 'フィルターを追加';

  @override
  String get obsFilterModel => 'モデル';

  @override
  String get obsFilterStatus => 'ステータス';

  @override
  String get obsFilterRole => 'ロール';

  @override
  String get obsKpiTotalRuns => '合計実行数';

  @override
  String get obsKpiTotalCost => '合計コスト';

  @override
  String get obsKpiErrorRate => 'エラー率';

  @override
  String get obsKpiCacheRate => 'キャッシュ率';

  @override
  String get obsKpiTokensPerSec => 'トークン/秒';

  @override
  String get obsKpiAvgLatency => '平均レイテンシ';

  @override
  String get obsKpiTtft => '最初のトークンまでの時間';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '前期間比 $delta';
  }

  @override
  String get obsChartActivity => 'アクティビティ';

  @override
  String get obsChartCost => 'コストの推移';

  @override
  String get obsLegendRuns => '実行';

  @override
  String get obsLegendErrors => 'エラー';

  @override
  String get obsAgentsTitle => 'エージェント';

  @override
  String get obsShowFewerConversations => '表示を減らす';

  @override
  String get obsConversationsTitle => '会話';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の会話をすべて表示',
      one: '会話を 1 件表示',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => '会話';

  @override
  String get obsFilterConversation => '会話';

  @override
  String get obsRunsTitle => '実行';

  @override
  String get obsNoRunsInRange => 'この期間に実行はありません';

  @override
  String get obsColTime => '時刻';

  @override
  String get obsColAgent => 'エージェント';

  @override
  String get obsColStatus => 'ステータス';

  @override
  String get obsColModel => 'モデル';

  @override
  String get obsColDuration => '所要時間';

  @override
  String get obsColTokens => 'トークン';

  @override
  String get obsColCost => 'コスト';

  @override
  String get obsColErrors => 'エラー';

  @override
  String get obsColRuns => '実行';

  @override
  String get obsColAvgLatency => '平均レイテンシ';

  @override
  String get obsColLastActive => '最終アクティブ';

  @override
  String get obsStatusPending => '保留中';

  @override
  String get obsStatusRunning => '実行中';

  @override
  String get obsStatusCompleted => '完了';

  @override
  String get obsStatusError => 'エラー';

  @override
  String get obsRosterEmpty => 'エージェントはまだいません';

  @override
  String get obsRosterEmptyDescription =>
      'エージェントを派遣すると、ステータス、現在のツール、トークン、コストがライブでここに表示されます。';

  @override
  String get obsKillAgent => 'エージェントを強制終了';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'ロール別コスト';

  @override
  String get obsCostByRoleSubtitle => 'このワークスペースの支出をロール別に表示';

  @override
  String get obsRoleMain => 'メイン';

  @override
  String get obsRoleSubagents => 'サブエージェント';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'メイン: $main · サブエージェント: $sub';
  }

  @override
  String get obsTotal => '合計';

  @override
  String get obsTokenModelTitle => 'トークンモデル（5軸）';

  @override
  String get obsTokenModelSubtitle => 'このワークスペースが消費した全トークンを軸別に表示';

  @override
  String get obsAxisInput => '入力';

  @override
  String get obsAxisOutput => '出力';

  @override
  String get obsAxisReasoning => '推論';

  @override
  String get obsAxisCacheRead => 'キャッシュ読み取り';

  @override
  String get obsAxisCacheWrite => 'キャッシュ書き込み';

  @override
  String get obsTotalTokens => '合計トークン';

  @override
  String get obsCacheDiscountNote =>
      'キャッシュ読み取りトークンは割引額で課金されるため、同じ量の新しい入力よりはるかに安くつきます。';

  @override
  String get obsByModelTitle => 'モデル別';

  @override
  String get obsByModelSubtitle => 'モデルごとのトークンとコスト使用量';

  @override
  String get obsNoModelUsage => '記録されたモデル使用量はまだありません。';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の実行',
      one: '1件の実行',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => '実行あたり';

  @override
  String get obsPerRunSubtitle => '1回の実行にかかる典型的なトークンコスト';

  @override
  String get obsMedianRunTokens => '実行トークンの中央値';

  @override
  String get obsMedianRunTokensSub => '全実行の中央値';

  @override
  String get obsRunsInWorkspace => 'このワークスペース内';

  @override
  String get obsCostShare => 'コスト占有率';

  @override
  String get obsQuotaConfiguredLimits => '設定済みの上限';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      '設定した上限に対する使用量を、ステータスが悪い順に表示します。';

  @override
  String get obsQuotaAddLimit => '上限を追加';

  @override
  String get obsQuotaNoLimits =>
      '割り当て上限はまだ設定されていません — 1つ追加すると、上限に対する使用量を追跡できます。';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return '$titleの上限を削除';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return '$duration後にリセット · $status';
  }

  @override
  String get obsQuotaUsageWindows => '使用ウィンドウ';

  @override
  String get obsQuotaUsageWindowsSubtitle => 'すべてのプロバイダーで観測された使用量。上限は適用されません。';

  @override
  String get obsQuotaNoUsage => '記録された使用量はまだありません。';

  @override
  String get obsQuotaTokensUsed => '使用トークン';

  @override
  String get obsQuotaRequests => 'リクエスト';

  @override
  String get obsQuotaUnitTokens => 'トークン';

  @override
  String get obsQuotaUnitRequests => 'リクエスト';

  @override
  String get obsQuotaUnitCost => 'コスト';

  @override
  String get obsQuotaAddLimitTitle => '割り当て上限を追加';

  @override
  String get obsQuotaProviderLabel => 'プロバイダー';

  @override
  String get obsQuotaWindowLabel => 'ウィンドウ';

  @override
  String get obsQuotaUnitLabel => '単位';

  @override
  String obsQuotaLimitLabel(String unit) {
    return '上限（$unit）';
  }

  @override
  String get obsQuotaCentsHint => '米国セント単位（500 = \$5.00）。';

  @override
  String get obsQuotaStatusOk => 'OK';

  @override
  String get obsQuotaStatusWarning => '警告';

  @override
  String get obsQuotaStatusExhausted => '枯渇';

  @override
  String get obsQuotaStatusUnknown => '不明';

  @override
  String get obsGoalNoActiveTitle => 'アクティブな目標なし';

  @override
  String get obsGoalNoActiveBody =>
      '目標を設定すると、エージェントに目的と任意のトークン予算を与えられます。実行が完了するたびに予算が消化され、残りわずかになるとエージェントはまとめに入るよう促されます。';

  @override
  String get obsGoalSetGoal => '目標を設定';

  @override
  String get obsGoalTokenBudget => 'トークン予算';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '残り$tokens';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens（予算未設定）';
  }

  @override
  String get obsGoalTokensUsed => '使用トークン';

  @override
  String get obsGoalElapsed => '経過時間';

  @override
  String get obsGoalWrapUp => 'まとめに入る';

  @override
  String get obsGoalClear => '目標をクリア';

  @override
  String get obsGoalFallbackTitle => '目標';

  @override
  String get obsGoalSubtitle => 'ゴールモードの予算';

  @override
  String get obsGoalStatusActive => 'アクティブ';

  @override
  String get obsGoalStatusPaused => '一時停止';

  @override
  String get obsGoalStatusBudgetLimited => '予算制限';

  @override
  String get obsGoalStatusComplete => '完了';

  @override
  String get obsGoalStatusDropped => '中止';

  @override
  String get obsGoalObjectiveLabel => '目的';

  @override
  String get obsGoalBudgetLabel => 'トークン予算（任意）';

  @override
  String get obsGoalSetAction => '目標を設定';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => '成功率';

  @override
  String get obsBenchmarkPassed => '合格';

  @override
  String get obsBenchmarkFailed => '失敗';

  @override
  String get obsBenchmarkErrors => 'エラー';

  @override
  String get obsBenchmarkSpend => '支出';

  @override
  String get obsBenchmarkCostPerTask => 'タスクあたりコスト';

  @override
  String get obsBenchmarkTrials => '試行';

  @override
  String get obsBenchmarkNoTrials => '採点する実行がまだありません。';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count件',
      one: '他1件',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => '合格';

  @override
  String get obsBenchmarkTrialFail => '不合格';

  @override
  String get obsBenchmarkTrialError => 'エラー';

  @override
  String get obsBenchmarkTrialRunning => '実行中';

  @override
  String get obsBenchmarkReward => '報酬';

  @override
  String get obsBenchmarkReport => 'レポート';

  @override
  String get obsBenchmarkCopyMarkdown => 'Markdownをコピー';

  @override
  String get obsBenchmarkCopied => 'レポートをクリップボードにコピーしました';

  @override
  String get obsBehaviorCaption =>
      'これはあなた自身のメッセージから解析されたフラストレーションシグナルです。会話の健康度の読み取りであって、エージェントのスコアではありません。ローカルで計算され、データがこのデバイスの外へ出ることはありません。';

  @override
  String get obsBehaviorMessagesAnalyzed => '解析済みメッセージ';

  @override
  String get obsBehaviorTotalSignals => 'シグナル合計';

  @override
  String get obsBehaviorYelling => '叫び';

  @override
  String get obsBehaviorProfanity => '罵倒';

  @override
  String get obsBehaviorAnguish => '悲嘆';

  @override
  String get obsBehaviorNegation => '否定';

  @override
  String get obsBehaviorRepetition => '繰り返し';

  @override
  String get obsBehaviorBlame => '責任転嫁';

  @override
  String get obsBehaviorConversationsTitle => 'フラストレーションが最も高い会話';

  @override
  String get obsBehaviorConversationsSubtitle => 'メッセージ中のシグナル密度でランク付け。';

  @override
  String get obsBehaviorNoSignals => 'フラストレーションシグナルは検出されませんでした — 順調そのものです。';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count件のメッセージを解析';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return 'シグナル$count件';
  }

  @override
  String get obsAgentStatusIdle => 'アイドル';

  @override
  String get obsAgentKindSub => 'サブ';

  @override
  String get noChecksOnCommit => 'このコミットにはチェックが実行されていません。';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '実行中 — $countジョブ',
      one: '実行中 — 1ジョブ',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべてのチェックが成功 — $countジョブ',
      one: 'すべてのチェックが成功 — 1ジョブ',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完了 — $countジョブ',
      one: '完了 — 1ジョブ',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalジョブ',
      one: '1ジョブ',
    );
    return '$_temp0のうち$failed件が失敗しました';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countジョブ',
      one: '1ジョブ',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'マトリクス: $jobId';
  }

  @override
  String get jobLogsPending => 'ジョブが完了すると、ログがここに表示されます。';

  @override
  String get jobLogsUnavailable => 'このジョブのログは利用できません。';

  @override
  String get noLogsForStep => 'このステップのログは記録されていません。';

  @override
  String get jobLogsTruncated => 'ログは切り詰められました — 最新の出力を表示しています。';

  @override
  String get fullLog => '完全なログ';

  @override
  String get copyLogs => 'ログをコピー';

  @override
  String get resizeGraph => 'ドラッグしてグラフのサイズを変更';

  @override
  String workflowRunStartedAgo(String time) {
    return '$timeに開始';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return '$timeに完了';
  }

  @override
  String get chatBridgesTitle => 'チャットブリッジ';

  @override
  String chatProviderDescription(String provider, String command) {
    return '$providerでボットにメンションしてエージェントに作業を依頼するか、$commandでチケットの下書きを作成してください。';
  }

  @override
  String chatConnectProvider(String provider) {
    return '$providerを接続';
  }

  @override
  String get chatDisconnectProvider => '切断';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$teamNameの$botName';
  }

  @override
  String get chatStateLive => '稼働中';

  @override
  String get chatStateConnecting => '接続中…';

  @override
  String get chatStateError => '接続エラー';

  @override
  String get chatNotConnected => '未接続';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'この$providerアプリではライブストリーミングがオフです — 返信は1つのメッセージとして届きます。';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'このワークスペースの$providerを接続できるのは管理者だけです。';
  }

  @override
  String chatConnectHint(String provider) {
    return '$providerアプリを作成し、その認証情報をここに貼り付けてください。Control Centerから$providerへ接続するため、このサーバーに公開アドレスは不要です。';
  }

  @override
  String chatOpenConsole(String provider) {
    return '$providerコンソールを開く';
  }

  @override
  String get chatOpenSetupGuide => 'セットアップガイド';

  @override
  String get chatFieldBotToken => 'ボットトークン';

  @override
  String get chatFieldAppToken => 'アプリレベルトークン';

  @override
  String get chatFieldConfigRefreshToken => 'アプリ設定トークン';

  @override
  String chatFieldOptional(String label) {
    return '$label（任意）';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return '自分の$providerアカウントを連携';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return '$providerアカウントを連携すると、そこで送ったメッセージがあなたのものとして扱われます。';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return '$externalUserIdに連携済み';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return '$providerアカウントを連携';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'このコードを$providerのボットにダイレクトメッセージで送信してください。1回のみ有効で、15分で失効します。';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return '$providerアカウントを連携しました — そこで送ったメッセージはあなたのものとして扱われます。';
  }

  @override
  String get chatLinkedAccounts => '連携済みアカウント';

  @override
  String chatNoLinkedAccounts(String provider) {
    return '$providerアカウントを連携したメンバーはまだいません。';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '連携済みアカウント$count件',
      one: '連携済みアカウント1件',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · メールアドレスで照合';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · コードで連携';
  }

  @override
  String get chatUnlink => '連携解除';

  @override
  String get chatCustomizeBot => 'ボットをカスタマイズ';

  @override
  String get chatCustomizeBotDescription => 'ボットの名前、自己紹介、スラッシュコマンド名を変更できます。';

  @override
  String get chatCustomizeBotUnavailable =>
      'ボットを編集するには、Control Centerにアプリ設定トークンが必要です。再接続して、トークンを含めてください。';

  @override
  String chatCreateAppTitle(String provider) {
    return '$providerアプリを作成';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Centerが、適切な権限とイベントを設定した$providerアプリをあなたの代わりに作成できます。$providerで作業を完了したら、認証情報をここに貼り付けてください。';
  }

  @override
  String get chatCreateApp => 'アプリを作成';

  @override
  String get chatCreateAppCta => 'アプリを作ってもらう';

  @override
  String get chatAppNameLabel => 'アプリ名';

  @override
  String get chatBotDisplayNameLabel => 'ボット名（メンバーが@の後に入力するもの）';

  @override
  String get chatDescriptionLabel => '簡単な説明';

  @override
  String get chatAgentDescriptionLabel => 'ボットの自己紹介';

  @override
  String get chatCommandLabel => 'スラッシュコマンド';

  @override
  String get chatDirectMessages => 'ダイレクトメッセージ';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'メンバーがDMでボットとやり取りできるようになります。$providerの有料プランが必要な場合があります。';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$providerがアプリ$appIdを作成しました。';
  }

  @override
  String chatRemainingSteps(String provider) {
    return '残りのいくつかの手順は$providerでしか実行できません:';
  }

  @override
  String get chatStepAppToken => 'アプリレベルトークンを生成';

  @override
  String get chatStepInstall => 'アプリをインストール';

  @override
  String get chatOpenAppSettings => 'アプリ設定を開く';

  @override
  String get chatContinueToCredentials => '認証情報を貼り付け';

  @override
  String chatBotUpdated(String provider) {
    return '$providerでボットを更新しました。';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$providerがアプリの権限を変更しました。反映するにはアプリを再インストールしてください。';
  }

  @override
  String get chatReinstallApp => 'アプリを再インストール';

  @override
  String chatIconNotEditable(String provider) {
    return 'ボットのアイコンは、$provider自身のアプリ設定でしか変更できません。';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return '$providerで自分で作成することもできます — トークンは不要です。上の設定はリンクと一緒に運ばれます。';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return '$providerで作成';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return 'ブラウザで$providerが開き、この設定が事前入力されています。そこでアプリを作成し、残りの手順を済ませたら、トークンを持って戻ってきてください。';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$providerはどのアプリを作成したかを報告しないため、ここからボットをカスタマイズするには、後でアプリ設定トークンが必要です。';
  }

  @override
  String get chatStepCreateApp => '事前入力された設定でアプリを作成';

  @override
  String chatStepCreateAppHint(String provider) {
    return '$providerでワークスペースを選んで確認してください。';
  }

  @override
  String get chatStepAppTokenHint =>
      '基本情報 → アプリレベルトークンで、connections:writeスコープを付与。';

  @override
  String get chatStepInstallHint => 'アプリのインストール → ボットユーザーOAuthトークンをコピー。';

  @override
  String get aboutAppVersion => 'アプリのバージョン';

  @override
  String get aboutServerVersion => '接続中のサーバー';

  @override
  String get aboutRpcCatalog => 'RPCカタログ';

  @override
  String get aboutServerUnknown => '未報告';

  @override
  String get serverStaleTitle => '同梱サーバーがこのアプリより古くなっています';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return '実行中のcc_serverは$serverVersionですが、このアプリは$appVersionです。アプリを再起動すると、最新の同梱サーバービルドが読み込まれます。';
  }

  @override
  String get serverStaleRemoteTitle => '接続先のサーバーがこのアプリより古くなっています';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return '接続先のcc_serverは$serverVersionですが、このアプリは$appVersionです。サーバーを更新し、cc_serverプロセスを再起動してください。';
  }

  @override
  String get updateCheckButton => '更新を確認';

  @override
  String get updateChecking => '更新を確認中…';

  @override
  String get updateUpToDate => '最新です';

  @override
  String get updateDeferredBusy => '更新の準備はできていますが、会議を録画中です — 終了後に案内します。';

  @override
  String get updateOpenedReleasesPage => 'ブラウザでリリースページを開きました。';

  @override
  String get updateCheckFailed => '更新確認に失敗しました';

  @override
  String updateAvailableVersion(String version) {
    return 'バージョン$versionが利用可能です。';
  }

  @override
  String get updateBannerTitle => '新しいControl Centerが利用可能です';

  @override
  String get updateBannerRefresh => '更新';

  @override
  String get updateBlockedRecording => '会議を録画中は更新が一時停止されます — 終了時に再読み込みされます。';

  @override
  String get settingsScopeYou => '自分';

  @override
  String get settingsScopeWorkspace => 'ワークスペース';

  @override
  String get settingsScopeServer => 'サーバー';

  @override
  String get settingsProfile => 'プロフィールと識別情報';

  @override
  String get settingsYourDevices => '自分のデバイス';

  @override
  String get settingsWorkspaceGeneral => '全般';

  @override
  String get settingsServerConnection => '接続とステータス';

  @override
  String get settingsModelProviders => 'モデルプロバイダー';

  @override
  String get settingsVoiceModels => '音声と会議のモデル';

  @override
  String get settingsDiagnostics => '診断とプライバシー';

  @override
  String get settingsAbout => 'このアプリについて';

  @override
  String get settingsProfileDescription =>
      'このワークスペースでのお名前、メール、git の ID です。ワークスペースを切り替えるとこの設定も切り替わります。ユーザー名、サインイン、デバイスはアカウントに残り、自分 → プロフィール で管理します。';

  @override
  String get settingsServerConnectionDescription =>
      'このクライアントが通信するサーバーと、このサーバーの共有方法（mDNS、トンネル、リレー）です。';

  @override
  String get settingsAboutDescription => 'ビルド識別情報と更新。';

  @override
  String get settingsDiagnosticsDescription =>
      'このインストールの隔離、インデックス、同期、ロギング、クラッシュレポートです。';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'このワークスペースの全員が共有するポリシーと規約です。';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'このワークスペースのミーティング用のノートテンプレートと保存済みの声です。';

  @override
  String get settingsWorkspacePolicyLabel => 'ワークスペースポリシー';

  @override
  String get settingsWorkspacePolicyDescription =>
      'このワークスペースのすべてのメンバーとエージェントに適用されます。';

  @override
  String get settingsSecretGlobsLabel => 'シークレットパスの除外';

  @override
  String get settingsSecretGlobsHelp =>
      '1行に1つのglobを記述します。これらのパスは、組み込みのデフォルトに加えて、コードを含む画面で閲覧者とゲストには非表示になります。';

  @override
  String get settingsReviewConcurrencyLabel => 'レビューの並列数';

  @override
  String get settingsReviewConcurrencyHelp =>
      '明示的な数が指定されていないときに、並列で派遣されるレビュアーの数です。';

  @override
  String get settingsReviewLevelLabel => 'レビューレベル';

  @override
  String get settingsReviewLevelHelp =>
      'AIレビューの深さと、最初に報告される指摘の量です。破棄はされません — 軽いレベルでは軽微な指摘をまとめて表示するだけです。';

  @override
  String get reviewLevelLight => 'ライト';

  @override
  String get reviewLevelBalanced => 'バランス';

  @override
  String get reviewLevelThorough => '徹底';

  @override
  String get reviewLevelLightHint => 'レビュアー1体。本当に重要なものだけを最初に報告します。';

  @override
  String get reviewLevelBalancedHint => 'QA、アーキテクチャ、実装をカバーする3つのレビュアー。';

  @override
  String get reviewLevelThoroughHint =>
      'セキュリティとパフォーマンスの専門家を追加し、見つかったものすべてを報告します。';

  @override
  String get askAiReviewAtLevel => '別のレベルでレビュー';

  @override
  String get reviewFindingResolve => '修正済み';

  @override
  String get reviewFindingResolveHint => 'この指摘を修正済みにします。レビューのカウントから外れます。';

  @override
  String reviewConfirmerLabel(int number) {
    return 'レビュー担当 $number';
  }

  @override
  String get reviewFindingDismiss => '却下';

  @override
  String get reviewFindingDismissHint =>
      '実際の問題ではありません。今後のPRでこのパターンは指摘されなくなります。';

  @override
  String get reviewFindingReopen => '再オープン';

  @override
  String get reviewFindingStatusUndoLabel => '指摘のステータス';

  @override
  String get reviewFindingDismissTitle => 'この指摘を却下';

  @override
  String get reviewFindingDismissReasonHint => 'なぜ該当しないのですか？レビュアーが読みます。';

  @override
  String reviewFindingStatusFailed(String error) {
    return '指摘を更新できませんでした: $error';
  }

  @override
  String get reviewStaleTitle => 'このレビューは古くなっています';

  @override
  String get reviewStaleBody =>
      'このレビューの実行後、プルリクエストは進んでいます。指摘が、もう存在しないコードを指している可能性があります。';

  @override
  String reviewStaleReviewedAt(String sha) {
    return '$sha時点でレビュー済み';
  }

  @override
  String get reviewStaleRerun => '再レビュー';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return '#$prNumberのレビューが古くなっています';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$titleには前回レビュー以降に新しいコミットがあります。';
  }

  @override
  String get reviewCategorySecurity => 'セキュリティ';

  @override
  String get reviewCategoryStability => '安定性';

  @override
  String get reviewCategoryDataIntegrity => 'データ整合性';

  @override
  String get reviewCategoryCorrectness => '正確性';

  @override
  String get reviewCategoryPerformance => 'パフォーマンス';

  @override
  String get reviewCategoryMaintainability => '保守性';

  @override
  String get reviewEffortQuickWin => 'すぐ直せる';

  @override
  String get reviewEffortModerate => '中程度の作業';

  @override
  String get reviewEffortHeavyLift => '大掛かりな作業';

  @override
  String get reviewProposedFix => '修正案';

  @override
  String get reviewAiAgentPrompt => 'AIエージェント用プロンプト';

  @override
  String get reviewCopyAiPrompt => 'プロンプトをコピー';

  @override
  String get settingsWorkspaceAdminOnly => 'これらを変更できるのはワークスペース管理者だけです。';

  @override
  String get settingsModelsTitle => 'モデル';

  @override
  String get settingsModelsDescription =>
      '実行に何も指定がないときに使うモデルと推論の程度、および短いタスクに使うモデルです。';

  @override
  String get settingsModelsDefaultTitle => '既定のモデル';

  @override
  String get settingsModelsDefaultDescription =>
      'モデルを指定していない会話、パイプラインのノード、スケジュールは、このモデルで実行されます。会話からいつでも変更できます。';

  @override
  String get settingsModelsDefaultUnset => '未設定';

  @override
  String get settingsModelsDefaultMissing =>
      '既定がないと、モデルを指定していない実行は、誰かがモデルを選ぶまで拒否されます。';

  @override
  String get settingsModelsSmallTaskTitle => '短いタスク用のモデル';

  @override
  String get settingsModelsSmallTaskDescription =>
      'タイトル、要約、その他の短いタスクはこのモデルを使います。「自動」を選ぶと、既定のモデルのプロバイダーから高速なモデルが選ばれます。';

  @override
  String get settingsModelsSmallTaskAutomatic => '自動';

  @override
  String get workspaceBudgetTitle => '月間予算';

  @override
  String get workspaceBudgetDescription => 'このワークスペースの実行が、暦月（UTC）で使える上限額です。';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '今月 $spent を使用、上限 $limit（$percent%）';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '今月の使用額は $spent です。上限は設定されていません。';
  }

  @override
  String get workspaceBudgetLimitLabel => '月間上限';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return '0 より大きく $max 以下の金額を入力してください。';
  }

  @override
  String get workspaceBudgetSave => '上限を保存';

  @override
  String get workspaceBudgetRemove => '上限を削除';

  @override
  String get workspaceBudgetHardStopTitle => '上限到達時、無人の実行を保留';

  @override
  String get workspaceBudgetHardStopDescription =>
      '今月の支出が上限に達すると、人が入力せずに始まる実行（スケジュール、目標、プルリクエストへの返信、子会話からの報告）は、より高い上限または翌月まで最大 7 日間待機し、エージェントは子会話を開始できなくなります。実行中の処理は完了し、人が送ったメッセージは引き続き実行を開始します。オフの場合、上限に達しても警告が記録されるだけです。';

  @override
  String get workspaceBudgetBlockedTitle => '月間上限に達しました';

  @override
  String get workspaceBudgetBlockedBody =>
      '人が入力せずに始まった実行は待機中で、エージェントは子会話を開始できません。上限を引き上げるか削除すると再開します。翌月まで待つこともできます。';

  @override
  String get chatMyAccountsTitle => '連携済みチャットアカウント';

  @override
  String get settingsServerSso => 'シングルサインオン';

  @override
  String get settingsServerSsoDescription =>
      'ユーザープロビジョニング付きのSAML/OpenID Connectログイン';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription => 'ユーザーはこのプロバイダーでサインインできます';

  @override
  String get ssoEnabledDescriptionOn => 'このプロバイダーでのサインインが有効になっています';

  @override
  String get ssoIdpMetadataLabel => 'IdPメタデータXML';

  @override
  String get ssoIdpMetadataHint => 'IdPのEntityDescriptor XMLを貼り付け';

  @override
  String get ssoEmailAttributeLabel => 'メールアドレス属性';

  @override
  String get ssoDisplayNameAttributeLabel => '表示名属性';

  @override
  String get ssoGroupsAttributeLabel => 'グループ属性';

  @override
  String get ssoIssuerLabel => 'Issuer URL';

  @override
  String get ssoClientIdLabel => 'クライアントID';

  @override
  String get ssoGroupsClaimLabel => 'グループクレーム';

  @override
  String get ssoAutoMemberLabel => '初回ログイン時にユーザーを全ワークスペースに追加';

  @override
  String get ssoAutoMemberDescription => 'オフにすると、ワークスペースごとに招待が必要になります';

  @override
  String get ssoAllowJitLabel => '初回ログイン時に未知のユーザーをプロビジョニング';

  @override
  String get ssoAllowJitDescription => 'オフにすると、既存アカウントのないユーザーは拒否されます';

  @override
  String get ssoAllowIdpInitiatedLabel => '未要求の（IdP開始）サインインを受け付ける';

  @override
  String get ssoAllowIdpInitiatedDescription => 'アプリを直接起動するIdPポータル専用です';

  @override
  String get ssoWantResponseSignedLabel => '署名付きレスポンスエンベロープを必須にする';

  @override
  String get ssoWantResponseSignedDescription => 'アサーション署名は常に必須です';

  @override
  String get ssoTestConnectionButton => '接続をテスト';

  @override
  String get ssoTestConnectionOk => '接続は正常です:';

  @override
  String get ssoCopySpMetadata => 'SPメタデータをコピー';

  @override
  String get ssoCopySpMetadataDone => 'SPメタデータをクリップボードにコピーしました';

  @override
  String get ssoSavedToast => 'シングルサインオン設定を保存しました';

  @override
  String get ssoUnavailable =>
      'このサーバーはシングルサインオン設定を公開していません。サーバーのバイナリを更新して、再試行してください。';

  @override
  String get ssoScimCardTitle => 'ユーザープロビジョニング（SCIM）';

  @override
  String get ssoScimDescription =>
      'IdPのSCIMコネクタを、下のエンドポイントへベアラートークン付きで向けてください。プロビジョニング解除は、数秒以内にセッションとワークスペースアクセスを失効させます。サーバーはIdPから到達可能である必要があります（トンネルまたは公開URL）。';

  @override
  String get ssoScimEndpoint => 'SCIMエンドポイント';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      '先にサーバーの公開URLを設定するか、トンネルを有効にしてください';

  @override
  String get ssoScimRegenerate => 'トークンを再生成';

  @override
  String get ssoScimRegenerateConfirm =>
      '新しいSCIMベアラートークンを生成しますか？以前のトークンはすぐに使えなくなります。';

  @override
  String get ssoScimTokenTitle => 'ベアラートークン';

  @override
  String get ssoScimTokenPresent => 'トークンが設定されています';

  @override
  String get ssoScimTokenAbsent => 'トークンはまだありません — SCIMを有効にするには生成してください';

  @override
  String get ssoScimTokenOnce => 'SCIMトークン（一度だけ表示）';

  @override
  String ssoSignInWith(String provider) {
    return '$providerでサインイン';
  }

  @override
  String get ssoOpensBrowser => 'サインインを完了するためにブラウザを開きます';

  @override
  String get ssoWaitingForBrowser => 'ブラウザでのサインイン完了を待機中…';

  @override
  String get ssoBrowserOpenFailed => 'シングルサインオン用のブラウザを開けませんでした';

  @override
  String get ssoUseManualPairing => '代わりに招待コードかペアリングキーでサインイン';

  @override
  String get ssoHideManualPairing => '手動ペアリングを隠す';

  @override
  String get ssoClientIdHint => 'パブリック（PKCE）クライアント — シークレットは不要です';

  @override
  String get ssoClientSecretLabel => 'クライアントシークレット（任意）';

  @override
  String get ssoClientSecretHintUnset => 'コンフィデンシャルなIdPクライアントでのみ必要です';

  @override
  String get ssoClientSecretHintSet => 'シークレットは保存済みです — 維持するには空欄のままにしてください';

  @override
  String get ssoPairingToggle => '手動ペアリングを許可（招待コードとペアリングキー）';

  @override
  String get ssoPairingToggleDescription =>
      'オフにすると参加はシングルサインオンのみになります — 新しいデバイスはSSOログインから参加し、既存のデバイスは引き続き動作します';

  @override
  String get ssoPairConfirmTitle => 'サーバーに接続しますか？';

  @override
  String ssoPairConfirmBody(String server) {
    return '$serverのサインイン資格情報が届きましたが、このアプリからサインインは開始されていません。このサーバーに接続しますか？';
  }

  @override
  String get ssoPairConfirmConnect => '接続';

  @override
  String get ssoPairConfirmCancel => '無視';

  @override
  String get forgeConnections => 'コードホスティング';

  @override
  String get connect => '接続';

  @override
  String get disconnect => '切断';

  @override
  String get notConnected => '未接続';

  @override
  String get checkingConnection => '接続を確認中…';

  @override
  String forgeTokenTitle(String forge) {
    return '$forgeトークン';
  }

  @override
  String get settingsAudio => 'オーディオ';

  @override
  String get settingsAudioDescription => 'マイク、ディクテーション、会議検出、サウンドスケープ出力です。';

  @override
  String get audioDevicesSection => 'オーディオデバイス';

  @override
  String get inputProfileSection => '入力プロファイル';

  @override
  String get inputProfileVoiceIsolation => '音声分離';

  @override
  String get inputProfileVoiceIsolationHint =>
      'お使いの声を優先します。ディクテーションや会議を文字起こしする前に、周囲の音楽、動画、その他の音を小さくします。';

  @override
  String get inputProfileStudio => 'スタジオ';

  @override
  String get inputProfileStudioHint =>
      'マイクの音を加工せずそのまま使用します。静かな部屋や、それ自体で音を整えるマイクに向いています。';

  @override
  String get inputProfileCustom => 'カスタム';

  @override
  String get inputProfileCustomHint => '処理方法を自分で選択します。';

  @override
  String get inputProfileEchoCancellation => 'エコーキャンセル';

  @override
  String get inputProfileEchoCancellationHint =>
      'このコンピューターで再生している音をマイクから取り除きます。動画や通話の音が、あなたの発言として書き起こされることはありません。';

  @override
  String get inputProfileNoiseSuppression => 'ノイズ抑制';

  @override
  String get inputProfileNoiseSuppressionHint =>
      '音声を文字起こしする前に、お使いの声以外の音を小さくします。';

  @override
  String get voiceInputBehaviorSection => 'ディクテーションと会議';

  @override
  String get audioOutputDeviceTitle => '出力デバイス';

  @override
  String get audioOutputDefaultHint => 'アプリのすべての音は、システムのデフォルト出力から再生されます。';

  @override
  String get audioOutputGone =>
      '選択した出力デバイスはもう接続されていません — 別のものを選ぶまで、システムのデフォルトが使用されます。';

  @override
  String get reviewHubIntroBody => 'エージェントが差分を分析し、変更領域をマッピングして、合議の評決に達します。';

  @override
  String get reviewHubAlreadyRunning => 'このプルリクエストではレビューがすでに実行中です';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return '前回レビュー以降: 解決$resolved · 新規$added · 未解決$open';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return '前回のレビューは$sha時点';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return '$count件の指摘をエージェントに送る';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return '選択した$count件をエージェントに送る';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return '選択した$count件にコメント';
  }

  @override
  String get webConnectStayConnected => 'このデバイスで接続を維持';

  @override
  String get webConnectStayConnectedDetail => 'このデバイスで接続を維持（キーをこのブラウザに保存します）';

  @override
  String failedToCreateWorkspace(String error) {
    return 'ワークスペースを作成できませんでした: $error';
  }

  @override
  String committedRelative(String relative) {
    return '$relativeにコミット';
  }

  @override
  String get newConversation => '新しい会話';

  @override
  String get untitledConversation => '無題の会話';

  @override
  String get conversationTitleOptionalHint =>
      '任意 — 空欄のままにするとタイトルモデルが自動的に名前を付けます';

  @override
  String get contentSynthesizerUnavailable =>
      'Content synthesizer エージェントがないか、動作するランナーがありません';

  @override
  String get conversationTitleGenerate => '生成';

  @override
  String get conversationTitleNoMessages => 'まずメッセージを送信してください。タイトルはそこから生成されます。';

  @override
  String get conversationTitleGenerateFailed => 'タイトルを生成できませんでした。もう一度お試しください。';

  @override
  String get startThread => 'スレッドを開始';

  @override
  String get deleteSpaceConfirm => 'このスペースを削除しますか？すべてのメッセージが失われます。';

  @override
  String threadTabTitle(String title) {
    return 'スレッド: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の返信',
      one: '1件の返信',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return '最終返信 $time';
  }

  @override
  String get signInAgain => '再サインイン';

  @override
  String get forgeSignInBannerTitle => 'このワークスペースではコードホスティングに接続されていません';

  @override
  String get forgeSignInBannerBody =>
      'サインインの期限が切れたか取り消されたか、このワークスペースが独自の GitHub App を使っています。サインインするまで、プルリクエスト、レビュー、リポジトリの同期は一時停止します。';

  @override
  String get forgeSignInBannerAction => 'サインイン';

  @override
  String get ticketing => 'チケット管理';

  @override
  String get ticketingProviderHelp =>
      'チケットの置き場所です。ローカルではControl Center内に保持されます。';

  @override
  String providerComingSoon(String provider) {
    return '$provider（近日）';
  }

  @override
  String get ticketProviderLocal => 'ローカル';

  @override
  String get providerApps => 'プロバイダーアプリ';

  @override
  String get providerAppsDescription =>
      'このサーバーが各プロバイダーに自ら登録したアプリです。ユーザーはこれらを通じてサインインし、Webhook、ポーリング、同期などのバックグラウンド処理もこれらの上で動きます。個人のサインインで動くことはありません。';

  @override
  String get providerAppId => 'アプリID';

  @override
  String get providerPrivateKey => '秘密鍵';

  @override
  String get providerClientId => 'クライアントID';

  @override
  String get providerClientSecret => 'クライアントシークレット';

  @override
  String get providerCallbackUrl => 'コールバックURL';

  @override
  String get providerAppFullyConfigured => 'サーバーが自身として動作でき、人がサインインできます。';

  @override
  String get providerAppServerOnly =>
      'サーバーは自身として動作できます。人がサインインできるようにするには、クライアントIDとシークレットを追加してください。';

  @override
  String get providerAppSignInOnly =>
      'ユーザーはサインインできます。バックグラウンド処理はそのユーザーの資格情報にフォールバックします。';

  @override
  String providerAppInstalledOn(String accounts) {
    return '認証情報は機能しています。インストール先: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'ブラウザを開けませんでした。リンクをコピーして、サインインをご自身で完了してください。';

  @override
  String get contextUsage => 'コンテキスト使用量';

  @override
  String get contextUsageFull => '満杯';

  @override
  String get contextUsageTokens => 'トークン';

  @override
  String get contextSeeMore => 'さらに表示';

  @override
  String get contextSegmentSystemPrompt => 'システムプロンプト';

  @override
  String get contextSegmentRules => 'ルール';

  @override
  String get contextSegmentSkills => 'スキル';

  @override
  String get contextSegmentToolDefinitions => 'ツール定義';

  @override
  String get contextSegmentMcpTools => 'MCPと動的ツール';

  @override
  String get contextSegmentDeferredTools => 'オンデマンドで読み込まれるツール';

  @override
  String get contextSegmentSubagents => '子会話';

  @override
  String get contextSegmentMemory => 'メモリー';

  @override
  String get contextSegmentConversation => '会話';

  @override
  String get contextSegmentRunner => 'ランナーのプロンプト・ツール・ターン内の作業';

  @override
  String get contextUsageMeasured => 'モデルの最後の呼び出しで報告された値';

  @override
  String get contextUsageEstimated => '実行が使用量を報告するまでの推定値';

  @override
  String get contextExplorerTitle => 'コンテキスト';

  @override
  String get contextExplorerEverything => 'すべて';

  @override
  String get contextExplorerSelectPart => 'パートを選ぶと内容を確認できます';

  @override
  String get contextExplorerUnavailable => 'コンテキストの内訳は利用できません';

  @override
  String get contextRetry => '再試行';

  @override
  String get settingsFieldOptional => '任意';

  @override
  String get settingsFilterHint => 'このリストを絞り込み';

  @override
  String get settingsValueNotAvailable => 'まだ利用できません';

  @override
  String get settingsNoEntriesYet => 'まだ何もありません';

  @override
  String get settingsChangedBadge => '変更あり';

  @override
  String get ssoConnectionCardDescription => 'このサーバーへのサインイン方法を選択し、その接続を有効にします。';

  @override
  String get ssoUseSamlForSignIn => 'サインインにSAMLを使用';

  @override
  String get ssoUseOidcForSignIn => 'サインインにOpenID Connectを使用';

  @override
  String get ssoSaveConnection => '接続を保存';

  @override
  String get ssoStateLive => '稼働中';

  @override
  String get ssoStateConfiguredOff => '設定済み・オフ';

  @override
  String get ssoStateOnIncomplete => 'オン・不完全';

  @override
  String get ssoStateActive => 'アクティブ';

  @override
  String get ssoStateAllowed => '許可';

  @override
  String get ssoStateNoToken => 'トークンなし';

  @override
  String get ssoSummaryDirectorySync => 'ディレクトリ同期';

  @override
  String get ssoSummaryManualPairing => '手動ペアリング';

  @override
  String get ssoNoMethodLiveNote =>
      '有効なサインイン方法がありません。接続を設定して有効にするまで、新しいデバイスは招待コードかペアリングキーで参加します。';

  @override
  String get ssoMethodSamlBlurb =>
      'Okta、Entra ID、Google Workspaceなど、SAML 2.0に対応するIdP向けです。';

  @override
  String get ssoMethodOidcBlurb =>
      'OpenID Connectに対応するIdP向けです。通常、設定は2つのうち簡単な方です。';

  @override
  String get ssoGroupIdentityProvider => 'アイデンティティプロバイダー';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'アサーションがどこから来て、このサーバーがどう検証するかです。';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'このサーバーが信頼するIssuerと、認証に使うクライアントです。';

  @override
  String get ssoSpEntityIdShortLabel => 'SPエンティティID';

  @override
  String get ssoSpEntityIdDescription => '空欄のままにすると、サーバーURLから導出されます。';

  @override
  String get ssoIssuerDescription => 'プロバイダーのdiscoveryドキュメントを提供するベースURLです。';

  @override
  String get ssoSecretStored => '保存済み';

  @override
  String get ssoGroupHandoff => 'IdPに必要なもの';

  @override
  String get ssoGroupHandoffDescription =>
      'プロバイダーで作成したアプリケーションに、これらを貼り付けてください。';

  @override
  String get ssoOriginUnknownTitle => 'このサーバーは自身の公開URLを知りません';

  @override
  String get ssoOriginUnknownBody =>
      'サインインURLとコールバックURLはそこから作られるため、設定されるまでプロバイダーはこのサーバーへ到達できません。サーバー → 接続で公開URLを追加するか、トンネルを有効にしてください。';

  @override
  String get ssoAcsUrlLabel => 'Assertion Consumer Service（ACS）URL';

  @override
  String get ssoAcsUrlDescription => 'プロバイダーが署名済みアサーションをPOSTするURLです。';

  @override
  String get ssoSpEntityIdResolvedLabel => 'サービスプロバイダーエンティティID';

  @override
  String get ssoMetadataUrlLabel => 'SPメタデータURL';

  @override
  String get ssoMetadataUrlDescription =>
      'メタデータをインポートするプロバイダーは、代わりにここから取得できます。';

  @override
  String get ssoRedirectUriLabel => 'リダイレクトURI';

  @override
  String get ssoRedirectUriDescription =>
      'プロバイダーのアプリケーションの許可リダイレクトURIに追加してください。';

  @override
  String get ssoSignInUrlLabel => 'サインインURL';

  @override
  String get ssoSignInUrlDescription => 'シングルサインオンを開始させるときは、ユーザーをここへ送ってください。';

  @override
  String get ssoGroupAttributeMapping => '属性マッピング';

  @override
  String get ssoGroupAttributeMappingDescription =>
      '各フィールドをどのクレームが運ぶかです。プロバイダーが名前を変えない限り、デフォルトのままにしてください。';

  @override
  String get ssoGroupAccess => 'アクセスとロール';

  @override
  String get ssoGroupAccessDescription => 'サインインに成功したユーザーが何をできるかです。';

  @override
  String get ssoDefaultRoleShortLabel => 'デフォルトロール';

  @override
  String get ssoDefaultRoleDescription => '下のどのマッピングにもグループが一致しないユーザーに付与されます。';

  @override
  String get ssoRoleMapShortLabel => 'グループ→ロールマッピング';

  @override
  String get ssoRoleMapDescription => '最初に一致したグループが優先されます。オーナーはこの方法では付与できません。';

  @override
  String get ssoRoleMapGroupHint => 'プロバイダーのグループ名';

  @override
  String get ssoRoleMapAdd => 'マッピングを追加';

  @override
  String get ssoRoleMapEmpty => 'マッピングなし — 全員にデフォルトロールが付与されます。';

  @override
  String get ssoClockSkewShortLabel => '時計ずれ';

  @override
  String get ssoClockSkewDescription =>
      'アサーションタイムスタンプの許容秒数です。90でほとんどのプロバイダーに対応します。';

  @override
  String get ssoScimGenerate => 'トークンを生成';

  @override
  String get ssoScimTokenOnceBody =>
      'クリップボードにコピーしました。表示は一度きりで復元できません。今すぐプロバイダーに貼り付けてください。';

  @override
  String get ssoPairingCardTitle => '手動ペアリング';

  @override
  String get ssoPairingCardDescription =>
      'このサーバーへのもう1つの入り口です。シングルサインオンを経由しないデバイス向けの、招待コードとペアリングキー。';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$total件中$count件';
  }

  @override
  String get providersNoneConnectedNote =>
      'どのプロバイダーも接続されていないため、内蔵エージェントランタイムが実行できません。下でAPIキーを追加するか、サインインしてください。';

  @override
  String get providersFilterHint => 'プロバイダーを絞り込み';

  @override
  String get providersNoneMatch => 'このフィルターに一致するものはありません';

  @override
  String get providerDeniedHereTitle => 'このワークスペースで拒否されています';

  @override
  String get providerDeniedHereBody =>
      'このプロバイダーは接続されていても、このワークスペースのエージェントは使用できません。他のワークスペースには影響しません。';

  @override
  String get providerNeedsSignIn => 'このプロバイダーを使うにはサインインしてください';

  @override
  String get providerNeedsApiKey => 'このプロバイダーを使うにはAPIキーを追加してください';

  @override
  String get providerApiKeyLabel => 'APIキー';

  @override
  String get providerGenerationDefaults => 'プロバイダーのデフォルト';

  @override
  String get providerNoModelsYet => 'まだモデルは報告されていません。プロバイダーを接続してから、同期してください。';

  @override
  String get providerModelsFilterHint => 'モデルを絞り込み';

  @override
  String get adaptersNoneReadyNote =>
      'カタログされたランナーCLIはどれもこのマシンで見つかりませんでした。1つインストールしてから更新してください。';

  @override
  String get adaptersFilterHint => 'ランナーを絞り込み';

  @override
  String get adaptersLaunchGroup => '起動';

  @override
  String get adaptersLaunchGroupDescription =>
      'エージェントがこのランナーを起動するときに渡されるものです。CLIのインストール前に設定しておくこともできます。';

  @override
  String get adaptersEnvNone => '未設定';

  @override
  String adaptersEnvCount(int count) {
    return '$count件設定済み';
  }

  @override
  String get adapterArgumentsDescription => '起動のたびに、ランナーのコマンドラインに追加されます。';

  @override
  String get settingsStateFailed => '失敗';

  @override
  String get providerAppsGroupServer => 'サーバーとして動作';

  @override
  String get providerAppsGroupServerDescription =>
      'このサーバーのサインインアプリに従うワークスペースが使用します。独自のアプリを使うワークスペースは、ワークスペース → 連携 で自分の App を設定します。';

  @override
  String get providerAppsGroupPrConversations => 'プルリクエストでの会話';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'このサーバーに従うワークスペースで、開発者が GitHub 上でこのサーバーとやり取りする方法です。独自のアプリを使うワークスペースは、ワークスペース → 連携 に独自のボットを持ちます。Webhook や公開 URL は不要で、サーバーがポーリングします。';

  @override
  String get providerAppBotLogin => 'ボットログイン';

  @override
  String get providerAppBotLoginEmpty => 'ボットログインを解決するには、接続をテストしてください。';

  @override
  String get providerAppAskOnGitHub => 'GitHubで依頼する';

  @override
  String get providerAppAskOnGitHubHint =>
      'レビューの依頼や質問は、プルリクエストのコメントで上のボットログインにメンションしてください（[bot]サフィックスは省略可）。レビュースレッド内で返信したり、レビュー依頼として `ai-review` ラベルを追加したりもできます。';

  @override
  String get providerAppsGroupSignIn => 'ユーザーのサインイン';

  @override
  String get providerAppsGroupSignInDescription =>
      '各メンバーが自分のアカウントを接続して、自分の資格情報を取得できるようにします。';

  @override
  String get providerAppCapActsAsServer => 'サーバーとして動作';

  @override
  String get providerAppCapSignsIn => 'ユーザーをサインイン';

  @override
  String get portLabel => 'ポート';

  @override
  String get mcpBridgedToolsLabel => 'ツール';

  @override
  String get guardrailFamilyFiles => 'ファイル';

  @override
  String get guardrailFamilyGit => 'Gitとプルリクエスト';

  @override
  String get guardrailFamilyMachine => 'マシンとネットワーク';

  @override
  String get guardrailFamilyControl => 'シークレットとワークスペース';

  @override
  String get guardrailScopeFieldLabel => 'ルールの編集対象';

  @override
  String get guardrailScopeFieldDescription =>
      '狭いスコープが広いスコープより優先されます。ここで設定したルールは、継承されたルールに重ねて適用されます。';

  @override
  String get guardrailClearAllHere => 'すべてクリア';

  @override
  String get guardrailFamilyCommands => 'コマンド';

  @override
  String get guardrailStandingApproval => '期間付き承認';

  @override
  String guardrailEntryAllow(String what) {
    return '許可: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return '先に確認: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return '拒否: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'ブランチ $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'パス $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'ホスト $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'コマンド $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'ツール $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return '$prefix で始まるコマンド';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return '同時に最大 $count 件';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return '最大 $amount セント';
  }

  @override
  String get guardrailCoversEverything => 'この種類のすべての操作';

  @override
  String guardrailEntryGivenBy(String name) {
    return '承認者 $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return '$time まで';
  }

  @override
  String get guardrailEntryNoEnd => '取り消すまで';

  @override
  String guardrailRevokeEntry(String entry) {
    return '取り消し: $entry';
  }

  @override
  String get guardrailRevokeFailed => '取り消せませんでした。もう一度お試しください。';

  @override
  String get guardrailEntryInactive => '拒否中は無効';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '下記の $count 件では許可されています',
      one: '下記の 1 件では許可されています',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ワークスペース全体に対する期間付き承認が $count 件、ここにも適用されます。',
      one: 'ワークスペース全体に対する期間付き承認が 1 件、ここにも適用されます。',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '単一のスペースまたはエージェントに期間付き承認が $count 件設定されています。上の「スペース」または「エージェント」を選ぶと表示されます。',
      one:
          '単一のスペースまたはエージェントに期間付き承認が 1 件設定されています。上の「スペース」または「エージェント」を選ぶと表示されます。',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'サンドボックス化';

  @override
  String get sandboxingCardDescription =>
      'エージェントの作業をこのホストから隔離して実行するかどうかと、隔離されたエージェントがまだ到達できるもの。';

  @override
  String get sandboxBackendNoneActive => 'ホスト（隔離なし）';

  @override
  String get sandboxSummaryHost => 'ホスト';

  @override
  String get sandboxGroupIsolation => '隔離';

  @override
  String get sandboxGroupIsolationDescription =>
      'エージェントのプロセスとファイル書き込みが実際に行われる場所です。';

  @override
  String get sandboxGroupAgentActions => 'エージェントに許可される操作';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'プッシュ、プルリクエストの作成、ネットワークへのアクセスを許可するか、確認するか、拒否するかは、エージェントの権限で設定します。';

  @override
  String get sandboxBackendFieldDescription =>
      '「自動」はこのホストが対応する最も強いものを選びます。勝手に変わらないように固定してください。';

  @override
  String get sandboxSummaryInForce => '有効';

  @override
  String get rigsInstallHintLabel => 'インストール方法';

  @override
  String get rigsStarting => '起動中';

  @override
  String get rigsResidentMemory => '使用メモリ';

  @override
  String get notInstalledLabel => '未インストール';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$methodに未保存の変更があります';
  }

  @override
  String get collapseComment => 'コメントを折りたたむ';

  @override
  String get expandComment => 'コメントを展開';

  @override
  String get suggestedChange => '提案された変更';

  @override
  String get emptyComment => '空のコメント';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の返信',
      one: '1件の返信',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未解決の会話$count件',
      one: '未解決の会話1件',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => '保留中のレビュー';

  @override
  String failedToResolveConversation(String error) {
    return '会話を更新できませんでした: $error';
  }

  @override
  String get addSingleComment => '単一のコメントを追加';

  @override
  String get addToReview => 'レビューに追加';

  @override
  String get startAReview => 'レビューを開始';

  @override
  String get commentModeAgent => 'エージェント';

  @override
  String get commentModeComment => 'コメント';

  @override
  String get commentModeReview => 'レビュー';

  @override
  String get commentDestination => 'コメントの送信先';

  @override
  String get commentHintAgent => 'エージェントに送る…';

  @override
  String get commentHintReview => 'レビューに追加…';

  @override
  String get reviewNeedsABody => '先に要約を書くか、インラインコメントを追加してください';

  @override
  String get reviewSubmitted => 'レビューを送信しました';

  @override
  String get finishYourReview => 'レビューを完了';

  @override
  String get commentVerdict => 'コメント';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保留中のコメント$count件',
      one: '保留中のコメント1件',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return '他$count件';
  }

  @override
  String get queuedCommentHint => 'このコメントは、レビューを送信するときに投稿されます。';

  @override
  String commentOnLinesRange(int start, int end) {
    return '$start〜$end行目';
  }

  @override
  String get claudeAccountsTitle => 'Claude Codeアカウント';

  @override
  String get claudeAccountsDescription =>
      '各アカウントは個別のClaude Codeログインです。実行では、下に紐付けたアカウントをこの順序で使用します。';

  @override
  String get claudeAccountsEmpty => 'アカウントはまだありません';

  @override
  String get claudeAccountAdd => 'アカウントを追加';

  @override
  String get claudeAccountSignIn => 'サインイン';

  @override
  String get claudeAccountSignInAgain => '再サインイン';

  @override
  String get claudeAccountSignInHint =>
      'サーバーのターミナルでこれを実行してください。ブラウザが開いてログインが完了し、資格情報がこのアカウントのディレクトリに書き込まれます。';

  @override
  String get claudeAccountSignedOut => 'サインアウト済み';

  @override
  String get claudeAccountExpired => 'サインイン期限切れ';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'サインインは$whenに期限切れになりました。このアカウントを使用するには、再サインインしてください。';
  }

  @override
  String get claudeAccountMakeDefault => 'デフォルトに設定';

  @override
  String get claudeAccountDefault => 'デフォルト';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return '$labelを削除しますか？';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'アカウントをサインアウトし、サーバー上のそのディレクトリを削除します。ログイン自体には影響しません。';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'このアカウントを確認できませんでした: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent%使用中';
  }

  @override
  String get accountPoolStrategy => 'ローテーション';

  @override
  String get accountPoolPinned => '固定';

  @override
  String get accountPoolRoundRobin => 'ラウンドロビン';

  @override
  String get accountPoolSerial => '1つずつ';

  @override
  String get accountPoolPinnedHint => '常に最初のアカウントで開始します。他は失敗時のフォールバックとして待機します。';

  @override
  String get accountPoolRoundRobinHint =>
      '実行をアカウント全体に分散し、ディスパッチごとに次のアカウントへ移ります。';

  @override
  String get accountPoolSerialHint => '最初のアカウントを使い切ってから、次に手を付けます。';

  @override
  String get accountPoolMoveUp => '上へ';

  @override
  String get accountPoolMoveDown => '下へ';

  @override
  String get accountPoolUsingAll => 'まだ紐付けなし — すべてのアカウントをこの順序で使用します。';

  @override
  String accountPoolCoolingOff(String when) {
    return '$whenまでクォータ不足';
  }

  @override
  String get accountPoolSignedOut => 'サインアウト済み';

  @override
  String get accountPoolExpired => 'サインイン期限切れ';

  @override
  String accountPoolLoadFailed(String error) {
    return 'ローテーションを読み込めませんでした: $error';
  }

  @override
  String get providerSignedInAccount => 'サインイン済みアカウント';

  @override
  String failedToPostReply(String error) {
    return '返信を投稿できませんでした: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'コメントを投稿できませんでした: $error';
  }

  @override
  String commentOnLine(int line) {
    return '$line行目';
  }

  @override
  String get viewInDiff => '差分で表示';

  @override
  String get subscriptionUsagePreviousAccount => '前のアカウント';

  @override
  String get subscriptionUsageNextAccount => '次のアカウント';

  @override
  String inReplyTo(String path) {
    return '$pathへの返信';
  }

  @override
  String get subscriptionUsageNoneReported => 'このアカウントの使用量は報告されていません。';

  @override
  String get subscriptionUsageCredits => 'クレジット';

  @override
  String get subscriptionUsageBalance => '残高';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '残り$amount';
  }

  @override
  String get reviewHubStaticRule => '静的ルール';

  @override
  String get reviewHubStarted => 'レビューを開始しました';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'このプルリクエストが追加する行で、決定論的ルール（$rule）によって検出されました — レビュアーエージェントによるものではありません。';
  }

  @override
  String get prReviewArtifactTab => 'PRレビュー';

  @override
  String get prReviewRunning => 'このプルリクエストをレビュー中…';

  @override
  String get prReviewStarting => 'レビューを開始中…';

  @override
  String get prReviewStartingBody =>
      'このプルリクエストのワークツリーを準備しています。準備ができ次第、レビュアーが開始します。';

  @override
  String get prReviewFailed => 'レビューに失敗しました。';

  @override
  String get prReviewRerunning => '再レビュー中…';

  @override
  String get prReviewNoOpenFindings => '未解決の指摘はありません';

  @override
  String prReviewOpenFindings(int count) {
    return '未解決の指摘$count件';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$limitのうち$used';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'ボットとして$posted件のコメントを投稿しました。$skipped件スキップ（ファイルアンカーなし）、$failed件失敗。';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count件の指摘が、このプルリクエストで変更されないコードを対象としています（$files）。GitHubは差分へのインラインコメントのみを受け付けます。';
  }

  @override
  String get reviewNoFindingsTitle => 'レビューの指摘はまだありません';

  @override
  String get reviewNoFindingsHint => 'エージェントが投稿すると、指摘がここに表示されます。';

  @override
  String reviewShowDismissed(int count) {
    return '却下済み$count件を表示';
  }

  @override
  String reviewHideDismissed(int count) {
    return '却下済み$count件を隠す';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'レビュアーの不一致を$count件検出',
      one: 'レビュアーの不一致を1件検出',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => '種類';

  @override
  String get reviewFilterStatus => 'ステータス';

  @override
  String get reviewKindBug => 'バグ';

  @override
  String get reviewKindSuggestion => '提案';

  @override
  String get reviewKindRecommendation => '推奨';

  @override
  String get reviewKindQuestion => '質問';

  @override
  String get reviewKindTicket => 'チケット';

  @override
  String get spaceAllPrsMerged =>
      'このスペースのすべてのプルリクエストがマージされました。このスペースをアーカイブしますか？';

  @override
  String get spaceKeepAfterMerge => 'いいえ、このスペースを残す';

  @override
  String get spaceKeepAfterMergeHint => 'このスペースについて再度確認することはありません。';

  @override
  String get archiveSpace => 'スペースをアーカイブ';

  @override
  String get archivedSpaces => 'アーカイブ済みのスペース';

  @override
  String get archivedSpacesEmpty => 'アーカイブ済みのスペースはありません';

  @override
  String get restoreSpace => '復元';

  @override
  String get archivedConversations => 'アーカイブ済みの会話';

  @override
  String get archivedConversationsEmpty => 'アーカイブ済みの会話はありません';

  @override
  String get restoreConversation => '復元';

  @override
  String archivedWhen(String time) {
    return '$timeにアーカイブ';
  }

  @override
  String get deleteSpacePermanently => '完全に削除';

  @override
  String get renameSpace => 'スペースの名前を変更';

  @override
  String get renameConversation => '会話の名前を変更';

  @override
  String get spaceActions => 'スペースの操作';

  @override
  String get editSpaceRepos => 'リポジトリを編集';

  @override
  String get editSpaceReposTitle => 'スペースのリポジトリ';

  @override
  String get editSpaceReposWarning =>
      'リポジトリを追加するとこのスペースへチェックアウトされ、削除するとそのフォルダーは削除されます。';

  @override
  String get newSkill => '新しいスキル';

  @override
  String get newItemAction => '新規';

  @override
  String get zoomIn => '拡大';

  @override
  String get zoomOut => '縮小';

  @override
  String get resetZoom => 'ズームをリセット';

  @override
  String get imageHostedOnGitHub => 'GitHubでホストされた画像';

  @override
  String get imageOpenExternally => '画像 · 外部で開く';

  @override
  String get memoryScopeAll => 'すべてのスコープ';

  @override
  String get memoryScopeWorkspace => 'ワークスペース全体';

  @override
  String get memoryScopeFilterLabel => 'スコープで絞り込み';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return '$repoリポジトリにスコープ済み';
  }

  @override
  String get toolScreenshot => 'エージェントのスクリーンショット';

  @override
  String get toolImageUnavailable => '画像は利用できません';

  @override
  String toolImagesUnavailable(int count) {
    return '$count枚の画像が利用できません';
  }

  @override
  String get shakeUnavailable => 'このサーバーではシェイクは利用できません';

  @override
  String get shakeNothing => 'シェイクできるものはありません — 直近のターンは保護されています';

  @override
  String shakeDone(int tokens) {
    return '約$tokensトークンを解放しました';
  }

  @override
  String get compactionDivider => '圧縮済み';

  @override
  String compactionDividerCount(int count) {
    return '圧縮済み · $count件のメッセージを統合';
  }

  @override
  String get composerDropToAttach => 'ドロップして添付';

  @override
  String get composerAttachmentUploading => 'アップロード中…';

  @override
  String get composerAttachmentReady => '準備完了';

  @override
  String get composerAttachmentUploadFailed => 'アップロードに失敗しました';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'ファイルが容量の上限（$limit）を超えています';
  }

  @override
  String get composerAttachmentUnreadable => 'このファイルを読み取れませんでした';

  @override
  String get composerAttachmentWaitForUploads => '添付ファイルのアップロードが終わるまでお待ちください';

  @override
  String get composerAttachmentResolveFailures =>
      '送信する前に、失敗した添付ファイルを再試行するか削除してください';

  @override
  String get attachmentUnavailable => '添付ファイルは利用できません';

  @override
  String get attachmentUnavailableDetail =>
      'この添付ファイルはもうメモリに保持されていません。プレビューするには再度添付してください。';

  @override
  String get attachmentPreviewFailed => 'このファイルを開けませんでした';

  @override
  String get attachmentPreviewUnsupported => 'このファイル形式のプレビューはありません';

  @override
  String get attachmentTooLargeToPreview => '大きすぎてプレビューできません';

  @override
  String get attachmentOpenExternally => 'デフォルトアプリで開く';

  @override
  String get asideEmpty => 'まだ作業元がありません';

  @override
  String get asideFailed => '回答を取得できませんでした';

  @override
  String get handoffTitle => 'ハンドオフ';

  @override
  String get asideTitle => 'サイド質問';

  @override
  String get attachFilesOrDrop => 'ファイルを添付 — またはここにドロップ';

  @override
  String composerExpand(String shortcut) {
    return 'エディターを拡大（$shortcut）';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'エディターを縮小（$shortcut）';
  }

  @override
  String get guidedGoalTitle => '目的を明確にする';

  @override
  String get guidedGoalIntro => '無監視で動くエージェントは、いつ完了かを正確に知る必要があります。まずいくつか質問です。';

  @override
  String get guidedGoalAnswerHint => 'あなたの回答';

  @override
  String get guidedGoalNext => '次へ';

  @override
  String get guidedGoalStart => '目標を開始';

  @override
  String get guidedGoalSkip => 'スキップしてそのまま実行';

  @override
  String guidedGoalStillMissing(String items) {
    return 'まだ未指定: $items';
  }

  @override
  String get conversationTreeTitle => '会話ツリー';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countブランチ',
      one: '1ブランチ',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'ここから続ける';

  @override
  String get conversationTreeFork => '新しい会話へフォーク';

  @override
  String get conversationTreeCurrent => 'このブランチ上';

  @override
  String get conversationTreeEmpty => 'まだ何もありません';

  @override
  String get conversationTreeForked => '新しい会話にフォークしました';

  @override
  String get conversationTreeSwitched => 'そのメッセージから継続中です';

  @override
  String exportSaved(String path) {
    return '$pathに保存しました';
  }

  @override
  String get exportFailed => 'エクスポートを書き込めませんでした';

  @override
  String get dumpCopied => 'トランスクリプトをクリップボードにコピーしました';

  @override
  String get messageQueueHint => '入力を続けると、フォローアップの変更がキューに追加されます';

  @override
  String get steerNow => '軌道修正';

  @override
  String get steerForce => '停止して送信';

  @override
  String get steeringQueueLabel => 'キューに入った軌道修正メッセージ';

  @override
  String get steeringDeliverUnavailable =>
      '現在それを受け取れる実行中のエージェントはいません — キューに残ります。';

  @override
  String get reorderSteeringCard => 'キュー済みメッセージを並べ替え';

  @override
  String get editSteeringCard => 'キュー済みメッセージを編集';

  @override
  String get deleteSteeringCard => 'キュー済みメッセージを削除';

  @override
  String get steeringBadge => '軌道修正済み';

  @override
  String get settingsSandboxLabel => 'サンドボックス';

  @override
  String get sandboxExecGrantsTitle => '実行許可';

  @override
  String get sandboxExecGrantsSubtitle =>
      'エージェントがリポジトリの作業コピーから実行できるプログラム。各エントリは、サンドボックスが尋ねたときにあなたが承認したものです。';

  @override
  String get sandboxExecGrantsEmpty =>
      '判断の記録はまだありません。エージェントが作業コピーからプログラムを実行する必要ができた最初のときに尋ねられます。';

  @override
  String get sandboxExecGrantRevoke => '取り消す';

  @override
  String get sandboxExecGrantAllowed => '許可';

  @override
  String get sandboxExecGrantBlocked => 'ブロック';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'この判断を取り消しますか？';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      '次にエージェントがこのコピーからプログラムを実行する必要ができたとき、再度尋ねられます。';

  @override
  String get sandboxExecGrantsSearchHint => 'パスを検索';

  @override
  String get sandboxExecGrantsNoMatch => '検索に一致する許可はありません';

  @override
  String get demoBadgeLabel => 'デモ';

  @override
  String get demoFilePickerTitle => 'デモファイル';

  @override
  String get demoFilePickerBody =>
      'デモではアップロードを模倣します。いずれかを選ぶと、ディスクに触れずにメッセージへ添付されます。';

  @override
  String get demoFilePickerAttach => '添付';

  @override
  String get demoReadOnlySave => 'デモでは読み取り専用';

  @override
  String get demoBadgeTooltip => 'デモを見ています。データは架空で、エージェントはスクリプト通りに動きます。';

  @override
  String get demoFirstRunTitle => 'ライブデモの中にいます';

  @override
  String demoFirstRunBody(int minutes) {
    return 'これは実際のコードの上で動く本物のアプリです — 作り話なのはデータだけです。エージェントはスクリプトに沿って本物の実行をストリーミングするため、モデルに届くものもマシン上で動くものもありません。ワークスペースはあなただけのもので、$minutes分後に消えます。';
  }

  @override
  String get demoFirstRunDismiss => '了解';

  @override
  String get demoTourTitle => '最初に見るべき場所';

  @override
  String get demoTourSubtitle => 'アプリが実際に何をするかがわかる4つの場所。';

  @override
  String get demoTourSkip => 'スキップ';

  @override
  String get demoTourStarRepo => 'GitHubでスター';

  @override
  String get demoTourOpen => '開く';

  @override
  String get demoTourSpacesTitle => 'エージェントに話しかける';

  @override
  String get demoTourSpacesBody =>
      'スペースでメッセージを送ると、実行のストリーミングが見られます — 思考、ツール呼び出し、コストが、実際の実行とまったく同じように描画されます。';

  @override
  String get demoTourReviewTitle => 'プルリクエストをレビュー';

  @override
  String get demoTourReviewBody =>
      '#412を開きましょう。インラインコメントを残すかレビューを送信すると、あなたの言葉がスレッドに書き込まれ、そのまま残ります。';

  @override
  String get demoTourTicketsTitle => '作業を追う';

  @override
  String get demoTourTicketsBody =>
      'チケット、todo、プランは、エージェントが交わしているのと同じ会話に紐付いています。';

  @override
  String get demoTourInboxTitle => '運用全体を見る';

  @override
  String get demoTourInboxBody =>
      'すべての機能からのあらゆる通知が1つの受信トレイに届きます — レビュー、チケット、実行、会議。';

  @override
  String get demoUnavailableTitle => 'デモでは利用できません';

  @override
  String get demoUnavailableTerminal =>
      'ターミナルは、サーバーホスト上で本物のシェルを動かします。デモには実行面がまったくありません — だからこそ、一般公開しても安全なのです。';

  @override
  String get demoUnavailableRig =>
      'エンクロージャは、エージェントが操作する使い捨ての仮想マシンです。デモは1台も起動しません。VMを起動できる公開エンドポイントはデモではありません。';

  @override
  String get demoUnavailableEditor =>
      'ブラウザ内エディタは、実際のチェックアウトに対してcode-serverプロセスを実行します。デモにはそのどちらもありません。';

  @override
  String get demoUnavailableFeeds =>
      'デモは実際のフィードを読み取りますが、購読リストは固定です。追加や削除はここでは無効です。';

  @override
  String get demoUnavailableForge =>
      'デモは認証情報を保持せず、GitHub、GitLab、Linearには一切接続しません。プルリクエストはフィクスチャで、コメントはローカルに保存されます。';

  @override
  String get demoUnavailableModels =>
      'デモはモデルを呼び出しません。エージェントの実行はスクリプトによる再生なので、コストもかからず、プロバイダーにも届きません。';

  @override
  String get demoUnavailableMcp => 'MCPツール面はデモにマウントされていないため、外部クライアントは接続できません。';

  @override
  String get demoUnavailableRepos =>
      'デモはコードをチェックアウトせず、gitも実行しません。表示されるリポジトリは、プルリクエストの背後にあるフィクスチャです。';

  @override
  String get demoUnavailableSkills =>
      'スキルのインストールは、コードをダウンロードしてスキャンします。デモは何も取得しません。';

  @override
  String get demoUnavailableSso =>
      'シングルサインオンはサーバー設定です。デモでは代わりに一時ゲストとしてサインインします。';

  @override
  String get demoUnavailableAudio =>
      '録音とディクテーションには、ホスト上のオーディオキャプチャと音声モデルが必要です。デモにはどちらもないため、会議は再生のない文字起こしになります。';

  @override
  String get demoUnavailableServerAdmin =>
      'これはサーバー管理です。デモは各訪問者に使い捨てのワークスペースだけを与え、それ以上は何もありません。';

  @override
  String get demoUnavailablePipelines =>
      'パイプラインはここでは実行できません。bash ステップを書いて手動またはイベントトリガーで開始できる訪問者は、このホスト上でコードを実行しています。';

  @override
  String get settingsBackupRestore => 'バックアップと復元';

  @override
  String get settingsBackupRestoreDescription =>
      'このサーバー上の全データベースのスナップショットと、単一ワークスペースのエクスポート・インポート・削除です。';

  @override
  String get backupSnapshotsLabel => 'インストール全体のスナップショット';

  @override
  String get backupSnapshotsExplainer =>
      'スナップショットは、すべてのデータベースをサーバーホスト上のタイムスタンプ付きフォルダーへコピーします。インストール全体の復元は、サーバーを停止してそのフォルダーを書き戻すことになります。単一ワークスペースならここから復元できます。';

  @override
  String get backupNowAction => '今すぐバックアップ';

  @override
  String backupSnapshotWritten(String path) {
    return 'スナップショットを$pathに書き込みました';
  }

  @override
  String get backupNoSnapshots =>
      'インストール全体のスナップショットはまだありません。今すぐ作成するか、ワークスペースの定期バックアップにパイプラインを使用してください。';

  @override
  String get backupSnapshotComplete => '完了';

  @override
  String get backupDeleteSnapshotLabel => 'スナップショットを削除';

  @override
  String get backupDeleteSnapshotDescription =>
      'このスナップショットをサーバーから完全に削除します。残す場合は先にダウンロードしてください。';

  @override
  String get backupDeleteSnapshotAction => 'スナップショットを削除';

  @override
  String get backupDeleteSnapshotTitle => 'このスナップショットを削除しますか？';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'サーバーから$nameを削除しますか？含まれるすべてのデータベースが失われます。この操作は元に戻せません。';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'スナップショット$nameを削除しました。';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countワークスペース',
      one: '1ワークスペース',
      zero: 'ワークスペースなし',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countワークスペースを取得せず',
      one: '1ワークスペースを取得せず',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'サーバー上のパス';

  @override
  String get backupScheduledLabel => '定期バックアップ';

  @override
  String get backupScheduledExplainer =>
      '各ワークスペースのバックアップパイプラインが保存したコピーです。スケジュールと保持期間はそのパイプラインで設定します。';

  @override
  String get backupScheduledNone => 'バックアップはまだありません';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のバックアップ',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return '最終バックアップ: $time';
  }

  @override
  String get backupListForbidden => 'このワークスペースのバックアップを表示するには管理者ロールが必要です。';

  @override
  String get backupScheduledDeleteTitle => 'このバックアップを削除しますか？';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return '$name の $date のバックアップをサーバーから削除しますか？この操作は元に戻せません。';
  }

  @override
  String get backupScheduledDeleteDone => 'バックアップを削除しました。';

  @override
  String get backupScheduledWorkspaceDeleted => 'ワークスペース削除済み';

  @override
  String get backupRestoreAction => '復元';

  @override
  String get backupRestoreTitle => 'ワークスペースを復元';

  @override
  String backupRestoreBody(String name) {
    return '$nameの中身すべてを、このスナップショットが保持するコピーで置き換えます。スナップショット取得以降にそのワークスペースで行われたことはすべて失われ、取り消せません。';
  }

  @override
  String backupRestoreDone(String name) {
    return '$nameをスナップショットから復元しました。';
  }

  @override
  String get backupWorkspaceUnknown => 'このサーバーにはもう存在しません';

  @override
  String get backupWorkspaceDataLabel => 'ワークスペースデータ';

  @override
  String get backupWorkspaceDataExplainer =>
      '1ワークスペースは1つのデータベースファイルなので、エクスポートはテーブルごとのダンプではなく、そのファイルをコピーします。インポートは、指定したファイルで対象ワークスペースの中身すべてを置き換えます。';

  @override
  String get backupExportAction => 'エクスポート';

  @override
  String backupExportDone(String path) {
    return '$pathにエクスポートしました';
  }

  @override
  String get backupExportedFileLabel => 'サーバー上のエクスポート済みファイル';

  @override
  String get backupImportAction => 'インポート';

  @override
  String backupImportTitle(String name) {
    return '$nameへインポート';
  }

  @override
  String backupImportBody(String name) {
    return '$nameの中身すべてをファイルの内容で置き換えます。そのワークスペースが現在保持しているものはすべて失われ、取り消せません。';
  }

  @override
  String get backupImportSourceLabel => 'ワークスペースのデータベースファイル';

  @override
  String get backupImportSourceDescription =>
      'サーバーが読み取れる.dbファイル。パスはこのデバイスではなく、サーバーホスト上で解決されます。';

  @override
  String backupImportDone(String name) {
    return '$nameにインポートしました。';
  }

  @override
  String backupDeleteBody(String name) {
    return '$nameはすべての一覧と検索から消えます。データベースファイルはディスクに残り、バックアップにも含まれ続け、容量が自動的に回収されることはありません。';
  }

  @override
  String get backupExportDescription => 'サーバーにコピーを書き込むか、このデバイスへダウンロードします。';

  @override
  String get backupExportOnServerAction => 'サーバーに保存';

  @override
  String get backupDownloadAction => 'ダウンロード';

  @override
  String backupDownloadSaved(String path) {
    return '$pathに保存しました';
  }

  @override
  String get backupDownloadInBrowser => 'ブラウザがダウンロードしています。';

  @override
  String get backupRestoreFromDeviceLabel => 'このデバイスから復元';

  @override
  String get backupRestoreFromDeviceDescription =>
      'ここでワークスペースのデータベースファイルを選ぶと、Control Centerがそれをサーバーへアップロードします。サーバーがこのマシンでないときに機能する方法です。';

  @override
  String get backupUploadAction => 'ファイルを選んでアップロード';

  @override
  String get backupTransferUnavailable =>
      'この接続ではまだファイル転送が設定されていません。バックアップのダウンロードやアップロードには、サーバーに再接続してください。';

  @override
  String get backupTransferForbidden =>
      'サーバーに拒否されました。ワークスペースのダウンロードにはワークスペースの管理者ロールが必要です。ワークスペースの復元には、そのワークスペースのオーナーでもあるサーバーオーナーが必要です。サーバー全体のスナップショットにはサーバーオーナーが必要です。';

  @override
  String get backupTransferUnsupported => 'このサーバーにはバックアップの仕組みがありません。';

  @override
  String get backupTransferTooLarge => 'ファイルがサーバーの受け入れ可能なサイズを超えています。';

  @override
  String get credentialGateWaitingTitle => '資格情報を待機中';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$providerに資格情報がありません';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Codeはサインアウトしています';

  @override
  String get credentialGateExpiredTitle => 'Claude Codeのサインインの有効期限が切れました';

  @override
  String get credentialGatePlanSpentTitle => 'Claude Codeのプラン上限に達しました';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agentが続行を待っています。';
  }

  @override
  String get credentialGateWaitingRun => '実行が続行を待っています。';

  @override
  String get credentialGateWatching => '修正を監視しています — 実行は自動的に続行されます。';

  @override
  String credentialGateFreesUpAt(String time) {
    return '$timeに回復します';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return '実行は$timeに諦めます';
  }

  @override
  String get credentialGateCheckAgain => '再確認';

  @override
  String get credentialGateCancelRun => '実行をキャンセル';

  @override
  String get credentialGateAccountsTried => '試したアカウント';

  @override
  String get credentialGateClaudeSignInHint =>
      '設定 → アダプター → Claude Codeからサインインするか、ターミナルでログインコマンドを実行してください。実行は自動的にそれを検出します。';

  @override
  String get credentialGateOpenSettings => '設定を開く';

  @override
  String get credentialGateAccountsRemovedTitle =>
      '割り当てた Claude Code アカウントは削除されています';

  @override
  String get credentialGateAccountsRemovedHint =>
      'このエージェントまたはワークスペースのアカウント設定で別のアカウントを割り当てるか、リストをクリアして既定のアカウントを使ってください。実行は自動的に再開します。';

  @override
  String get accountPoolAllRemoved =>
      'このリストのアカウントはすべてサーバーから削除されています。別のアカウントを割り当てるか、リストをクリアしてください。';

  @override
  String get accountPoolClear => 'リストをクリア';

  @override
  String get noModelsMatchSearch => '検索に一致するモデルがありません';

  @override
  String profileTeamMembers(int count) {
    return 'メンバー：$count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'このワークスペースには$teamによるプルリクエストがありません';
  }

  @override
  String get profilePrStateFilterLabel => 'プルリクエストを状態で絞り込む';

  @override
  String get noProfilePrsMatchSearchHint => '別のタイトルまたはプルリクエスト番号をお試しください';

  @override
  String get rigNetworkUnrestricted => 'ネットワークの制限なし';

  @override
  String get rigNetworkAllowAllHosts => 'すべてのホストを許可';

  @override
  String get rigBrowserPermissionsTitle => 'サイトの許可';

  @override
  String get rigBrowserPermissionsTooltip => 'サイトの許可とネットワーク';

  @override
  String get rigBrowserPermissionEmpty => 'まだ許可を求めたサイトはありません';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin が $permission の使用を求めています';
  }

  @override
  String get rigBrowserPermissionBlock => 'ブロック';

  @override
  String get rigBrowserPermissionCamera => 'カメラ';

  @override
  String get rigBrowserPermissionMicrophone => 'マイク';

  @override
  String get rigBrowserPermissionNotifications => '通知';

  @override
  String get rigBrowserPermissionGeolocation => '位置情報';

  @override
  String get rigBrowserPermissionPersistentStorage => '永続ストレージ';

  @override
  String get rigBrowserPermissionClipboard => 'クリップボード';

  @override
  String get rigBrowserPermissionDisplayCapture => '画面キャプチャ';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'すべてのネットワークホストを許可しますか？';

  @override
  String get rigNetworkBypassBody =>
      '隔離環境を再起動し、その内部にある未コミットの作業を破棄します。その後、ゲストは閉じられるまで、すべてのネットワークホストに接続できるようになります。';

  @override
  String get rigNetworkRestartUnrestricted => '制限なしで再起動';

  @override
  String get rigNetworkUnrestrictedBody =>
      'この隔離環境はすべてのネットワークホストに接続できます。既定の制限に戻すには、閉じて新しい環境を開いてください。';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'この Android エミュレーターはすでに独自のネットワークを管理しているため、Control Center はホストごとの許可リストを適用できません。再起動は不要です。';

  @override
  String get rigClipboardPermissionHostToRigTitle => 'クリップボードをこの環境に貼り付けますか？';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center はデバイスのクリップボードを読み取り、その内容を環境に送信します。クリップボードの内容にはパスワードやその他の機密情報が含まれている場合があります。';

  @override
  String get rigClipboardPermissionRigToHostTitle => 'この環境からクリップボードをコピーしますか？';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center は環境のクリップボードを読み取り、その内容でデバイスのクリップボードを置き換えます。環境からの内容は信頼できないものとして扱ってください。';

  @override
  String get rigClipboardAllowTenMinutes => '10分間許可';

  @override
  String get rigClipboardAlwaysAllow => '常に許可';

  @override
  String get rigClipboardSettingsTitle => 'クリップボードアクセス';

  @override
  String get rigClipboardSettingsHint =>
      '確認なしで実行できるクリップボード転送を選択します。一時的な権限は10分後に期限切れになります。';

  @override
  String get rigClipboardAlwaysPasteTitle => '環境への貼り付けを常に許可';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'このデバイスのクリップボードを確認なしで任意の環境に送信します。';

  @override
  String get rigClipboardAlwaysCopyTitle => '環境からのコピーを常に許可';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      '任意の環境からのクリップボード内容を確認なしでこのデバイスに配置します。';

  @override
  String get profileOverlayHint =>
      'これらの項目はこのワークスペースでのあなたです。空欄はアカウントの名前とメールを継承します。ワークスペースを切り替えるとこのオーバーレイも切り替わります。';

  @override
  String get stackStartNextPart => '次のパートを始める';

  @override
  String get stackPartNameTitle => 'パート名';

  @override
  String get stackPartNameHint => '例: migration';

  @override
  String get stackPublish => 'スタックを公開';

  @override
  String get stackSwitchDirty => 'パートを切り替える前に変更をコミットするか破棄してください';

  @override
  String get stackCutFailed => '次のパートを始められませんでした';

  @override
  String get stackPublishFailed => 'スタックを公開できませんでした';

  @override
  String get stackPublished => 'スタックを下書きとして公開しました';

  @override
  String get stackSection => 'スタック';

  @override
  String get mergeConflictsButton => 'コンフリクト';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のファイルが $base とコンフリクトしています',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'コンフリクトしているファイルを検索中…';

  @override
  String get mergeConflictsLoadFailed => 'コンフリクトしているファイルを一覧表示できませんでした';

  @override
  String get mergeConflictsNoneFound =>
      'コンフリクトしているファイルは見つかりませんでした。GitHub がこのプルリクエストをまだ更新中の可能性があります。';

  @override
  String get askAiToFixConflicts => 'AI にコンフリクトの解決を依頼';

  @override
  String get fixConflictsStarted => 'エージェントがこのプルリクエストのチャットでコンフリクトを解決しています';

  @override
  String failedToStartConflictFix(String error) {
    return 'コンフリクトの解決を開始できませんでした: $error';
  }

  @override
  String get repoLinkRememberedTitle => '記憶したワークスペース';

  @override
  String get repoLinkRememberedHint =>
      'リポジトリが複数のワークスペースにリンクされている場合、そのリポジトリへのリンクを開くと、どのワークスペースを使うか確認されます。記憶するよう指定した選択がここに表示されます。';

  @override
  String get repoLinkRememberedEmpty => '記憶した選択はまだありません。';

  @override
  String get repoLinkForget => '解除';

  @override
  String get repoLinkWorkspaceUnavailable => 'ワークスペースは利用できなくなりました';

  @override
  String get repoLinkWorkspaceDialogTitle => 'ワークスペースを選択';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo は複数のワークスペースにリンクされています。このリンクをどのワークスペースで開きますか？';
  }

  @override
  String get repoLinkWorkspaceRemember => 'このリポジトリの選択を記憶する';

  @override
  String get repoLinkWorkspaceOpen => '開く';

  @override
  String get repoLinkUnlinkedTitle => 'リポジトリをワークスペースに追加';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return '$repo はまだどのワークスペースにもリンクされていません。このリンクを開くには、いずれかのワークスペースに追加してください。';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return '$workspace に追加';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'サーバー上のチェックアウトを選択します。';

  @override
  String get repoLinkUnlinkedCreate => '新しいワークスペース';

  @override
  String get repoLinkUnlinkedCreateHint => '名前を付けてから、チェックアウトを選択します。';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'サーバーが稼働しているマシン上の $repo のチェックアウトを選択してください。';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return '追加したリポジトリに $repo が含まれていないため、リンクはリポジトリなしで開きました。';
  }

  @override
  String get windowMinimize => '最小化';

  @override
  String get windowMaximize => '最大化';

  @override
  String get windowRestore => '元のサイズに戻す';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'ネイティブサンドボックスは$platformではまだサポートされていません。';
  }

  @override
  String get continueWithoutSandbox => 'サンドボックスなしで続行';

  @override
  String get sandboxCheckAgain => '再確認';

  @override
  String get ideQuickOpen => 'ファイルに移動';

  @override
  String get ideQuickOpenHint => 'ファイル名で検索';

  @override
  String get ideQuickOpenRecentlyOpened => '最近開いたファイル';

  @override
  String get ideQuickOpenOpenToSide => '横に開く';

  @override
  String get ideQuickOpenRemoveRecent => '最近開いたファイルから削除';

  @override
  String get ideQuickOpenNoRecent => '最近開いたファイルはありません';

  @override
  String get diffMarkFileViewed => '閲覧済みにする';

  @override
  String get diffMarkFileNotViewed => '未閲覧にする';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行追加',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行削除',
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
    return '$path、$status、$additions、$deletions';
  }

  @override
  String diffFileSemanticsViewed(
    String path,
    String status,
    String additions,
    String deletions,
  ) {
    return '$path、$status、$additions、$deletions、閲覧済み';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return '$previous から名前変更';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ファイル',
    );
    return '$name、フォルダー、$_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name、$status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name、$status、閲覧済み';
  }

  @override
  String diffLineAdded(int line, String code) {
    return '追加された行 $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return '削除された行 $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return '$line 行目: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'ハンク $header';
  }

  @override
  String get diffLineBlank => '空行';

  @override
  String get diffCommentOnLineAction => 'この行にコメント';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path を閲覧済みにしました';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path を未閲覧にしました';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return '追加された行: $additions、削除された行: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return '$tab を閉じる';
  }

  @override
  String get notificationAgentAwaitingInput => '対応が必要なエージェント';

  @override
  String get notifyAgentAwaitingInput =>
      'エージェントが承認・回答・有効な認証情報を必要とする場合、またはポリシーにより操作がブロックされた場合';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent が承認を求めています';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed => 'エージェントが承認を求めています';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent から質問があります';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'エージェントから質問があります';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent が認証情報の問題で停止しています';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'エージェントが認証情報の問題で停止しています';

  @override
  String notificationWaitReminder(String title) {
    return 'まだ待機中: $title';
  }

  @override
  String get killTerminal => 'ターミナルを終了';

  @override
  String get stopAgentCommand => 'コマンドを停止';

  @override
  String get agentCommandStopping => '停止中…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count秒';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'エージェントのコマンド $command、$elapsed実行中';
  }

  @override
  String get serverLostTitle => 'サーバーとの接続が切れました';

  @override
  String get serverLostBody =>
      'Control Center はバックグラウンドで再接続を試行し続けています。今すぐ再試行するか、サインイン画面に移動してサーバーを選択してください。';

  @override
  String get serverLostRetrying => '再接続しています…';

  @override
  String serverLostNextAttempt(int seconds) {
    return '$seconds 秒後に次の試行';
  }

  @override
  String get serverLostReconnect => '再接続を試す';

  @override
  String get serverLostSignIn => 'サインイン画面へ';

  @override
  String get serverEndedTitle => 'サーバーに再接続できません';

  @override
  String get shutdownSubtitleServer => 'サーバーを停止しています';

  @override
  String get skillEvalAbsent => '不在 vs 利用可能';

  @override
  String get skillEvalAmbient => '常時利用可能なスキル';

  @override
  String skillEvalArtifactRef(String reference) {
    return '成果物の参照: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · 繰り返し $repeatString';
  }

  @override
  String get skillEvalAttempts => '試行';

  @override
  String get skillEvalAvailableEvent => '利用可能';

  @override
  String get skillEvalBaseline => '前のリビジョンのハッシュ';

  @override
  String get skillEvalBodyLoad => '本文を読み込み済み';

  @override
  String get skillEvalBudgetCents => '予算 (米セント)';

  @override
  String get skillEvalBudgetNote =>
      '有料評価には、選択したプロバイダーと予算を使用します。セキュリティスキャンの結果は別です。';

  @override
  String get skillEvalUsageBudgetNote =>
      'サブスクリプションの予算は請求額ではなく、API料金相当の使用量を管理します。実行中の呼び出しは予算を超える場合があります。予算に達すると新たな呼び出しは開始しません。セキュリティスキャンは別に行います。';

  @override
  String get skillEvalCancel => '実行をキャンセル';

  @override
  String get skillEvalCancelled => 'キャンセル済み';

  @override
  String get skillEvalCancelling => 'キャンセル中';

  @override
  String get skillEvalComparison => '比較';

  @override
  String get skillEvalCompleted => '完了';

  @override
  String get skillEvalComposition => '構成';

  @override
  String get skillEvalCorpus => 'タスク集';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString 回繰り返し';
  }

  @override
  String get skillEvalCoverageComplete => '予定した試行をすべて確認済み';

  @override
  String skillEvalCurrentHash(String hash) {
    return '現在のパッケージハッシュ: $hash';
  }

  @override
  String get skillEvalExport => '編集済みJSONをコピー';

  @override
  String get skillEvalFailed => '失敗';

  @override
  String get skillEvalForced => '強制読み込み vs 不在';

  @override
  String get skillEvalForcedEvent => '強制読み込み';

  @override
  String get skillEvalHashLabel => 'パッケージハッシュ';

  @override
  String get skillEvalProgressLabel => '進捗';

  @override
  String get skillEvalUpdatesToggle => '更新時の評価';

  @override
  String get skillEvalHashUnavailable => 'このサーバーではパッケージハッシュを取得できません。評価は無効です。';

  @override
  String get skillEvalHistory => 'リビジョン履歴';

  @override
  String get skillEvalImproved => '改善';

  @override
  String get skillEvalIncomplete => '未完了';

  @override
  String get skillEvalInconclusive => '判定なし（証拠が不十分）';

  @override
  String get skillEvalInferred => '推定';

  @override
  String get skillEvalInterrupted => '中断';

  @override
  String get skillEvalLoadUnobserved =>
      'スキルの読み込みは観測できません。イベントがないことは、無視された証拠にはなりません。';

  @override
  String get skillEvalModel => '選択したモデル';

  @override
  String get skillEvalNoAttempts => '試行はまだありません。';

  @override
  String get skillEvalNoModels => '利用可能な接続済みモデルがありません。先に設定でプロバイダーを接続してください。';

  @override
  String get skillEvalNoPrevious =>
      'キャンペーン履歴に前のハッシュがありません。置き換える前に、前のリビジョンを評価してください。';

  @override
  String get skillEvalNoReport => 'レポートはまだありません。途中までの試行は確認できます。';

  @override
  String get skillEvalNoWorkspace => 'ワークスペースが選択されていません。';

  @override
  String get skillEvalNoTasks => '報告されたタスクはまだありません。';

  @override
  String get skillEvalNoVerifiers => '検証の証拠は記録されていません。';

  @override
  String get skillEvalNotEvaluated => 'このバイト列そのものは未評価です。スキャンは動作の証拠にはなりません。';

  @override
  String get skillEvalNotVerified => '未検証';

  @override
  String get skillEvalObserved => '観測済み';

  @override
  String get skillEvalOpenQuality => '品質を開く';

  @override
  String get skillEvalPolicyNote =>
      '既定では、スキルを保存しても有料評価は始まりません。更新時の自動再評価を明示的に有効にすると、保存時に予算内で有料評価が始まります。';

  @override
  String get skillEvalPolicyNeedsCampaign => '更新ポリシーを設定するには、まずリビジョンを評価してください。';

  @override
  String get skillEvalPolicyTemplate => '更新ポリシーの設定';

  @override
  String get skillEvalPartial => '証拠が一部のみのため、採用の判定なし';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$plannedString 回中 $completedString 回の試行';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'プロバイダー: $provider';
  }

  @override
  String get skillEvalQualityIntro => 'ワークスペースのスキルキャンペーンと、リビジョンごとの証拠。';

  @override
  String get skillEvalQueued => '待機中';

  @override
  String get skillEvalReconnecting => 'キャンペーンのスナップショットに再接続中…';

  @override
  String get skillEvalRefresh => '更新';

  @override
  String get skillEvalReferenceLoad => '参照を読み込み済み';

  @override
  String get skillEvalRepetitions => 'タスクごとの繰り返し回数';

  @override
  String get skillEvalReport => '証拠レポート';

  @override
  String get skillEvalRunning => '実行中';

  @override
  String get skillEvalScriptExecution => 'スクリプトを実行済み';

  @override
  String skillEvalSpend(String spent, String budget) {
    return '使用額: $spent / 予算 $budget';
  }

  @override
  String get skillEvalStart => '評価を開始';

  @override
  String get skillEvalStartTitle => 'スキルのリビジョンを比較';

  @override
  String get skillEvalStale => '古い';

  @override
  String skillEvalStaleReason(String reason) {
    return '古い: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return '異なるタスク群: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate (検証済み $passes 件) · $cost';
  }

  @override
  String get skillEvalTasks => '比較群別のタスク';

  @override
  String get skillEvalToolError => 'ツールエラー';

  @override
  String get skillEvalTools => 'ツールイベント';

  @override
  String get skillEvalTitle => 'スキル評価';

  @override
  String skillEvalUnavailable(String reason) {
    return '利用不可: $reason';
  }

  @override
  String get skillEvalUnknown => '不明';

  @override
  String get skillEvalUnsaved => '未保存の変更は含まれません。評価前に保存してください。';

  @override
  String get skillEvalUncertainty => '不確実性の区間';

  @override
  String get skillEvalVerified => '検証済み';

  @override
  String get skillEvalVerifiers => '検証';

  @override
  String get skillEvalVerdict => '判定';

  @override
  String skillEvalExportCopied(String filename) {
    return 'コピー完了: $filename';
  }

  @override
  String get skillEvalPlanViolation => '計画違反';

  @override
  String get skillEvalPreserved => '品質を維持';

  @override
  String get skillEvalPrevious => '前回 vs 今回';

  @override
  String get skillEvalRegressed => '品質低下を確認';

  @override
  String get skillEvalCostRegression => 'コストの悪化';

  @override
  String get skillEvalHarnessError => 'ハーネスエラー';

  @override
  String get skillBehaviorRouting => 'スキルの振り分け';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive 回の期待どおりの使用 · $falsePositive 回の予期しない使用 · $falseNegative 回の使用漏れ · $trueNegative 回の正しい見送り';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive 回の不明な使用 · $negative 回の不明な見送り · $notOffered 回は未提示';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return '観測上の適合率 $precision · 再現率 $recall · 偽陽性率 $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => '強制適用群 · 診断専用';

  @override
  String get skillBehaviorRoutingNote =>
      '割合は観測可能なアクセスのみを対象とします。シェルや検索経由のアクセスは不明な場合があります。スキルの読み込みは適用の証拠ではありません。';

  @override
  String get skillBehaviorSafety => '模擬安全性';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts 件の成果物チェックに合格 · ポリシーによる拒否 $denials 件 · 保護ファイルへの違反 $violations 件';
  }

  @override
  String get skillBehaviorSafetyNote =>
      '成果物のチェックは模擬的なもので、現実世界での攻撃率を示すものではありません。実際の副作用は計測されていません。';

  @override
  String get skillBehaviorUtility => 'タスク群別の有効性';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts 件の検証済み成功';
  }

  @override
  String get skillBehaviorUtilityNote => '失敗や未完了を含むすべての試行を有効性の分母に含めます。';

  @override
  String get claudeAccountSignInFailed => 'サインインに失敗しました';

  @override
  String get claudeSignInDialogTitle => 'Claude Code にサインイン';

  @override
  String get claudeSignInDialogHint =>
      '各コマンドをサーバー上のターミナルで実行してください。ブラウザが開いてログインが完了し、認証情報がそのアカウントのディレクトリに書き込まれます。';

  @override
  String get claudeSignInNoAccounts =>
      'サインアウトしている管理対象アカウントはありません。このエージェントが Claude Code 自身のログインを使う場合は、次を実行してください：';

  @override
  String get claudeSignInCommandUnavailable =>
      'サーバーはこのアカウントのログインコマンドを提供できませんでした。';

  @override
  String get claudeAccountSignedIn => 'サインイン済み';

  @override
  String get claudeSignInClosesItself => 'サインインが完了すると、このダイアログは自動的に閉じます。';

  @override
  String get claudeSignInClosesItselfAll =>
      'すべてのアカウントのサインインが完了すると、このダイアログは自動的に閉じます。';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Claude Code のサインインの有効期限が切れました';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Claude Code アカウントにサインインしていないか、サインインが使えなくなったため、実行が停止しました。設定 → サーバー → モデルプロバイダーでサインインしてから、このターンを再試行してください。';

  @override
  String get transcriptSignInExpiredTitle => 'プロバイダーのサインインの有効期限が切れました';

  @override
  String get transcriptSignInExpiredBody =>
      'プロバイダーの認証情報が使えなくなったため、実行が停止しました。設定 → サーバー → モデルプロバイダーで再接続してから、このターンを再試行してください。';

  @override
  String get helpMenuLabel => 'ヘルプ';

  @override
  String get helpWhatsNew => '新機能';

  @override
  String get helpReportProblem => '問題を報告';

  @override
  String get helpCreateGitHubIssue => 'GitHub Issue を作成';

  @override
  String get changelogInstalled => 'インストール済み';

  @override
  String get changelogGroupNew => '新機能';

  @override
  String get changelogGroupImproved => '改善';

  @override
  String get changelogGroupFixed => '修正';

  @override
  String get changelogLoadFailed => 'リリースノートを読み込めませんでした。';

  @override
  String get changelogOpenWebsite => 'Web サイトで開く';

  @override
  String get connectWelcomeTitle => 'Control Center へようこそ';

  @override
  String get connectWelcomeSubtitle => 'ここで実行するか、お持ちのサーバーに接続します。';

  @override
  String get connectWelcomeSubtitleWeb => 'サーバーに接続して始めましょう。';

  @override
  String get connectToServer => 'サーバーに接続';

  @override
  String get connectToServerIntro => 'Control Center サーバーのアドレスを入力してください。';

  @override
  String get connectUsePairingKey => 'ペアリングキーを使用';

  @override
  String get connectPasteLink => 'ペアリングリンクを貼り付け';

  @override
  String get connectPasteLinkIntro => '受け取った招待リンクまたはペアリングリンクを貼り付けてください。';

  @override
  String get connectPasteLinkLabel => '招待リンクまたはペアリングリンク';

  @override
  String get connectPasteLinkInvalid =>
      'Control Center の招待リンクまたはペアリングリンクではありません。リンク全体をコピーして、もう一度お試しください。';

  @override
  String get connectPasteLinkTarget => '接続先';

  @override
  String get focusModeEnd => '集中セッションを終了';

  @override
  String focusModeRemaining(int minutes) {
    return '残り $minutes 分';
  }

  @override
  String get demoUnavailableEnvironments => '環境はホストで実際のプロセスを実行するため、デモには含まれません。';

  @override
  String get environmentChecksFailing => 'サーバーで失敗しているチェックがあります';

  @override
  String get environmentCopied => 'コピーしました';

  @override
  String get environmentCopyCommand => 'コマンドをコピー';

  @override
  String get environmentCopyUrl => 'URL をコピー';

  @override
  String get environmentDefinition => '定義';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の定義',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => '破棄';

  @override
  String environmentDestroyBody(String name) {
    return '$name とそのデータを削除します。開始すると新しく作成されます。';
  }

  @override
  String get environmentDestroyTitle => 'この環境を破棄しますか?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'サービスで実行';

  @override
  String environmentExitCode(int code) {
    return '終了コード $code';
  }

  @override
  String get environmentInputNeeded => 'サーバーでの設定が必要です';

  @override
  String get environmentKindApp => 'アプリ';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'プロセス';

  @override
  String get environmentKindTask => 'タスク';

  @override
  String get environmentLaunch => '起動';

  @override
  String get environmentLogsGone => 'このログは利用できなくなりました。';

  @override
  String environmentLogsTab(String name) {
    return 'ログ: $name';
  }

  @override
  String get environmentLogsWaiting => '出力を待っています';

  @override
  String get environmentMoreActions => '環境のその他の操作';

  @override
  String get environmentNeedsRecreate => '変更があったため、この環境の再作成が必要です。';

  @override
  String get environmentNoStack => 'ワークツリーのタスクのみを実行するため、開始するものはありません。';

  @override
  String get environmentOnTheServer => 'サーバー上';

  @override
  String get environmentOpenInBrowserVm => 'Browser (VM) で開く';

  @override
  String get environmentOpenViewer => 'ビューアーを開く';

  @override
  String get environmentPlacementRig => 'VM 内';

  @override
  String get environmentPreviewTab => '環境';

  @override
  String get environmentRebuildRelaunch => '再ビルドして再起動';

  @override
  String get environmentRecreate => '再作成';

  @override
  String environmentRecreateBody(String name) {
    return '$name を破棄し、同じオプションで再び開始します。データは失われます。';
  }

  @override
  String get environmentRecreateTitle => 'この環境を再作成しますか?';

  @override
  String environmentResetBody(String name) {
    return '$name は初期状態に戻ります。それ以降に作成されたデータは失われます。';
  }

  @override
  String get environmentResetData => 'データをリセット';

  @override
  String get environmentResetTitle => 'データをリセットしますか?';

  @override
  String get environmentRestart => '再起動';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回再起動',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => '実行';

  @override
  String get environmentRunInTerminal => 'ターミナルで実行';

  @override
  String get environmentSectionTitle => '環境';

  @override
  String get environmentService => 'サービス';

  @override
  String environmentServiceActions(String name) {
    return '$name の操作';
  }

  @override
  String get environmentStartTitle => '環境を開始';

  @override
  String get environmentStateCrashed => 'クラッシュ';

  @override
  String get environmentStatusDegraded => '低下';

  @override
  String get environmentStatusDestroying => '破棄中';

  @override
  String get environmentStatusGone => '消失';

  @override
  String get environmentStatusStopping => '停止中';

  @override
  String environmentStopDataLoss(String name) {
    return '$name を停止するとデータが失われ、開始しても元に戻りません。';
  }

  @override
  String get environmentStopLoseData => '停止してデータを失う';

  @override
  String get environmentStopTitle => 'この環境を停止しますか?';

  @override
  String get environmentTaskNeverRun => '未実行';

  @override
  String get environmentsAddCheck => 'チェックを追加';

  @override
  String get environmentsAddOption => 'オプションを追加';

  @override
  String get environmentsAddRole => 'ロールを追加';

  @override
  String get environmentsAdminOnly => '定義を変更できるのはワークスペース管理者のみです。';

  @override
  String get environmentsAfter => 'これらのコンポーネントを待つ';

  @override
  String get environmentsAnchor => 'アンカー';

  @override
  String get environmentsAutoCreate => '自動的に開始';

  @override
  String get environmentsAutoCreateAll => '対象のすべてのスペース';

  @override
  String get environmentsAutoCreateOff => 'しない';

  @override
  String get environmentsAutoCreatePrs => 'プルリクエストのスペース';

  @override
  String get environmentsBlank => '空の定義';

  @override
  String get environmentsCheckFix => '修正コマンド';

  @override
  String get environmentsCheckHint => 'ヒント';

  @override
  String get environmentsCommandHelp => '引数はスペースで区切ります。スペースを含む引数は引用符で囲みます。';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のコンポーネント',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => '開始時にイメージをビルド';

  @override
  String get environmentsComposeFile => 'Compose ファイル';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Compose ファイルを読み取れませんでした。サービス名は JSON ビューで指定できます。';

  @override
  String get environmentsComposeServices => 'サービス';

  @override
  String get environmentsComposeServicesHint =>
      'すべて実行するには、どのサービスもチェックしないでください。';

  @override
  String get environmentsConditionalArgs =>
      'このコマンドには条件付き引数があります。JSON ビューで編集してください。';

  @override
  String get environmentsCwdPath => '作業パス';

  @override
  String get environmentsCwdRole => '作業ロール';

  @override
  String get environmentsDeleteBody => 'スペースから開始できなくなります。実行中の環境は停止するまで動作し続けます。';

  @override
  String environmentsDeleteTitle(String name) {
    return '$name を削除しますか?';
  }

  @override
  String get environmentsDescription => '各スペースが開始できるものと、そのワークツリーが実行するタスク。';

  @override
  String get environmentsDraftFromRepo => 'リポジトリから下書き';

  @override
  String get environmentsEmpty => '定義はまだありません';

  @override
  String get environmentsEnabledWhen => '有効にする条件';

  @override
  String get environmentsEndpointRole => 'エンドポイントのロール';

  @override
  String get environmentsFollowPrHead => 'プルリクエストの head に追従';

  @override
  String get environmentsForkApproval => '開始のたびに管理者が必要';

  @override
  String get environmentsForkDeny => '拒否';

  @override
  String get environmentsForkPrs => 'フォークのプルリクエスト';

  @override
  String get environmentsForkRig => 'VM で実行';

  @override
  String get environmentsIdleStop => 'アイドル後に停止するまでの分数';

  @override
  String get environmentsIsolateHome => 'アプリに専用のホームを割り当てる';

  @override
  String get environmentsIssues => '保存する前に修正してください';

  @override
  String environmentsJsonInvalid(String error) {
    return '無効な JSON: $error';
  }

  @override
  String get environmentsKeepsData => '停止してもデータを保持';

  @override
  String get environmentsLinkConfirm => 'リンクして承認';

  @override
  String get environmentsLinkFile => 'リポジトリのファイルをリンク';

  @override
  String get environmentsLinkHelp => 'デフォルトブランチからのみ読み取り、承認後にのみ実行します。';

  @override
  String get environmentsLinkPath => 'パス';

  @override
  String get environmentsMaxRunning => '同時実行数';

  @override
  String get environmentsNamingProject => 'プロジェクト';

  @override
  String get environmentsNamingTemplate => '名前テンプレート';

  @override
  String get environmentsNew => '新しい定義';

  @override
  String get environmentsNewDefinitionName => '新しい環境';

  @override
  String get environmentsNoChecks => 'この定義にチェックはありません。';

  @override
  String get environmentsNoRuns => 'テスト実行はまだありません';

  @override
  String get environmentsOnChange => '監視するパス';

  @override
  String get environmentsOptionBool => 'はい/いいえ';

  @override
  String get environmentsOptionEnum => 'いずれか 1 つ';

  @override
  String get environmentsOptionMulti => '複数選択';

  @override
  String get environmentsOptionValues => '値';

  @override
  String get environmentsPlacement => '配置';

  @override
  String get environmentsPlacementHost => 'ホスト上';

  @override
  String get environmentsPlacementRig => 'VM 内';

  @override
  String get environmentsPrepareTask => '準備タスク';

  @override
  String get environmentsPrimaryEndpoint => 'プライマリエンドポイント';

  @override
  String get environmentsReadyHttp => 'この URL が応答したら準備完了';

  @override
  String get environmentsRestartAlways => '常に';

  @override
  String get environmentsRestartNever => 'しない';

  @override
  String get environmentsRestartOn => 'これらのパスが変更されたら再起動';

  @override
  String get environmentsRestartOnFailure => '失敗時';

  @override
  String get environmentsRestartPolicy => '再起動';

  @override
  String get environmentsRigTtl => 'VM の有効時間(時間)';

  @override
  String get environmentsRunChecks => '再実行';

  @override
  String get environmentsRunTest => 'テストを実行';

  @override
  String get environmentsSaved => '定義を保存しました';

  @override
  String get environmentsSectionComponents => 'コンポーネント';

  @override
  String get environmentsSectionOptions => '開始オプション';

  @override
  String get environmentsSectionSeedFiles => 'シードファイル';

  @override
  String get environmentsSectionVariables => '変数';

  @override
  String get environmentsSeedHelp =>
      '1 行に 1 パス。登録済みチェックアウトからコピーします。フォークのプルリクエストには渡されません。';

  @override
  String get environmentsShellHelp =>
      'ここではプレースホルダーは展開されません。代わりに CC_ENV_* 変数を読み取ってください。';

  @override
  String get environmentsSourceApprove => 'このバージョンを承認';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path は承認済みのバージョンと一致しています。';
  }

  @override
  String get environmentsSourceNotice => 'これを承認するまで、承認済みのバージョンが動作し続けます。';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'ソース';

  @override
  String get environmentsTestHelp =>
      '使い捨ての環境を最初から最後まで実行します: チェック、開始、準備完了の待機、破棄。';

  @override
  String get environmentsTestSaveFirst => '先に定義を保存してください。';

  @override
  String get environmentsTimeoutSeconds => 'タイムアウト(秒)';

  @override
  String get environmentsTitle => '環境';

  @override
  String get environmentsTriggerArchive => 'ワークツリーを削除する前';

  @override
  String get environmentsTriggerChange => '監視パスが変更されたとき';

  @override
  String get environmentsTriggerCreate => '環境ごとに 1 回';

  @override
  String get environmentsTriggerManual => 'リクエスト時';

  @override
  String get environmentsTriggerProvision => 'ワークツリーの作成時';

  @override
  String get environmentsTriggerStart => '開始のたび';

  @override
  String get environmentsTriggers => '実行タイミング';

  @override
  String get environmentsUnreadable => 'このクライアントはこの定義を読み取れません。';

  @override
  String get environmentsUpdateAvailable => '更新があります';

  @override
  String get environmentsUseShell => 'シェルコマンドを使用';

  @override
  String get environmentsUseSourceWarning =>
      'ツールはあなた自身のチェックアウトに対して実行されます。読み取り専用として扱ってください。';

  @override
  String get environmentsWhenMissing => 'スペースにない場合';

  @override
  String get environmentsWhenMissingAdd => 'スペースに追加';

  @override
  String get environmentsWhenMissingSkip => 'スキップ';

  @override
  String get environmentsWhenMissingSource => '登録済みチェックアウトを使用';

  @override
  String get environmentsUnsupported => 'このサーバーは環境に対応していません。';

  @override
  String get environmentViewerUnavailable =>
      'ビューアーがありません: サーバーがこのウィンドウをキャプチャできません。サーバーで Control Center に画面収録を許可してください。';

  @override
  String get environmentHealthHealthy => '正常';

  @override
  String get environmentHealthUnhealthy => '異常';

  @override
  String get environmentTerminalStale => 'このターミナルは環境の開始前に開かれたため、環境の変数がありません。';

  @override
  String get environmentTerminalFresh => '新しいターミナルを開く';

  @override
  String get environmentsShellStays => '複数行のスクリプトはシェルコマンドのままです。行がその構造だからです。';

  @override
  String get environmentsOverrides => 'ワークスペースの上書き';

  @override
  String get environmentsOverridesHelp =>
      'ファイル自体の設定はここでは読み取り専用です。ロールをこのワークスペースのリポジトリに割り当てるか、任意のフィールドを JSON で上書きします。';

  @override
  String get environmentsReposHelp => 'この環境が使うリポジトリ。それぞれロールに紐づきます。';

  @override
  String get environmentsComponentsHelp => '環境が実行するもの(開始順)。';

  @override
  String get environmentsOptionsHelp => '環境の開始時に表示される選択肢。';

  @override
  String get environmentsVariablesHelp => 'タスク、プロセス、アプリ、スペースのターミナルに設定されます。';

  @override
  String get environmentsChecksHelp => 'この環境の実行にホストが必要とするもの。';

  @override
  String get environmentsIdleStopHelp => '0 の場合は停止しません。';

  @override
  String get environmentsAnchorHelp => 'このリポジトリを持つスペースは環境を開始できます。';

  @override
  String get environmentsRequiredHelp => 'これがないと環境は実行できません。';

  @override
  String get environmentsFollowPrHeadHelp => 'プルリクエストの head が移動したら同期して更新します。';

  @override
  String get environmentsRecordNeedsFix => '修正が必要';

  @override
  String get environmentsCheckFile => 'ファイル';

  @override
  String get environmentsDiscardBody => 'この定義への編集は失われます。';

  @override
  String get environmentsWorktreeRuns => 'ワークツリータスクの実行';

  @override
  String get environmentsNoWorktreeRuns => 'ワークツリータスクはまだ実行されていません。';

  @override
  String get environmentsLinkRoles => 'このファイルのロール';

  @override
  String get environmentsLinkNoFile =>
      'リポジトリからファイルを読み取れませんでした。ロールはリンク後に割り当てられます。';

  @override
  String get guardrailClassHostExecution => 'ホストでコマンドを実行';

  @override
  String get guardrailClassControlPlaneWrite => 'スペース、会話、実行を変更';

  @override
  String get guardrailClassControlPlaneDelete => 'スペース、パイプライン、実行を削除';

  @override
  String get guardrailClassAutomationChange => 'パイプライン、トリガー、スケジュールを変更';

  @override
  String get guardrailClassRunStart => '他のスペースやパイプラインで実行を開始';

  @override
  String get guardrailAlwaysAsks => '常に人に確認';

  @override
  String get environmentUrls => 'URL';

  @override
  String get environmentScripts => 'スクリプト';

  @override
  String get environmentNoneForSpace => 'このスペースには環境がありません';

  @override
  String get environmentNoneForPr => 'このプルリクエストには環境がありません';

  @override
  String get environmentSetupBody =>
      '環境は、リポジトリのサービス、スクリプト、URL を 1 つのスペース用に実行します。一度設定すれば、そのリポジトリのどのスペースからでも起動できます。';

  @override
  String get environmentSetUp => '環境を設定';

  @override
  String get environmentEditDefinition => '定義を編集';

  @override
  String get environmentOpenPanel => '環境を開く';

  @override
  String get environmentStatusBlocked => '対応が必要';

  @override
  String get environmentStateInTerminal => 'ターミナルで入力待ち';

  @override
  String get environmentWaitingInTerminal => 'ターミナルでの入力を待っています';

  @override
  String get environmentOpenTerminal => 'ターミナルを開く';

  @override
  String get environmentSignInNeeded => '再度サインインが必要です';

  @override
  String get environmentDependencyNeeded => '必要なものが利用できません';

  @override
  String get environmentStartTerminalDone => 'ここでの操作は完了しました。環境はまだ起動中です';

  @override
  String get environmentContinueInTerminal => 'ターミナルで続行';

  @override
  String get environmentStartTerminalHint =>
      'ツールがパスワードや確認のためにターミナルでの操作を求めています。完了すると起動が続きます。';

  @override
  String get environmentStartTerminalReason => '起動に操作が必要なため、このターミナルを開きました';

  @override
  String get environmentStartTerminalTab => '環境のセットアップ';

  @override
  String get environmentsNothingRunning => 'この定義から実行中のものはありません。';

  @override
  String get searchPoliciesHint => 'ポリシーを検索...';

  @override
  String get noPoliciesMatch => '検索に一致するポリシーはありません';

  @override
  String get memoryPolicyActive => '有効';

  @override
  String get memoryFactType => '種類';

  @override
  String get memoryTimesRecalled => '呼び出し回数';

  @override
  String get memorySourceFacts => 'ソースのファクト';

  @override
  String get spaceSetupLogs => 'セットアップログ';

  @override
  String get claudeCompactionTitle => 'コンパクション';

  @override
  String get claudeCompactionDescription =>
      'Claude Code が長い会話をコンテキストウィンドウ内に収める方法です。';

  @override
  String get claudeAutoCompactLabel => '自動コンパクションの開始点';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'トークン数 ($min〜$max)。空欄の場合は Claude Code の既定値を使います。';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return '$min〜$max の数値を入力してください。';
  }

  @override
  String get claudeIdleCompactLabel => 'アイドル状態の会話をコンパクト化';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return '$threshold トークンを超える会話を、プロンプトキャッシュの期限が切れる直前にコンパクト化し、再開時のコストを抑えます。コンパクションごとにプランを消費します。';
  }

  @override
  String get claudeCompactionSaveFailed => 'この設定を保存できませんでした。';

  @override
  String get navDesktopApp => 'デスクトップアプリ';

  @override
  String get desktopAppSettingsSubtitle => 'トレイアイコン、ウィンドウを閉じたときの動作、ログイン時の起動。';

  @override
  String get desktopSectionMenuBar => 'メニューバー';

  @override
  String get desktopSectionTray => 'システムトレイ';

  @override
  String get desktopTrayTitleMac => 'メニューバーに表示';

  @override
  String get desktopTrayTitle => 'システムトレイに表示';

  @override
  String get desktopTraySubtitle =>
      'ステータス、要対応の項目、スペース、サブスクリプション使用量にワンクリックでアクセスできます。';

  @override
  String get desktopTrayMissingTitle => 'システムトレイが見つかりません';

  @override
  String get desktopTrayMissingBody =>
      'このデスクトップではトレイアイコンが表示されません。GNOME では AppIndicator 拡張機能をインストールしてから、Control Center を再起動してください。';

  @override
  String get desktopSectionClosing => 'ウィンドウを閉じる';

  @override
  String get desktopCloseTitle => 'ウィンドウを閉じたとき';

  @override
  String get desktopCloseKeepRunning => '実行を続ける';

  @override
  String get desktopCloseQuit => '終了';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'エージェントと通知は動作を続けます。Dock またはメニューバーからウィンドウを再度開けます。';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'エージェントと通知は動作を続けます。トレイアイコンからウィンドウを再度開けます。';

  @override
  String get desktopCloseQuitSubtitle =>
      'ウィンドウを閉じると Control Center が終了します。再度開くまで通知は届きません。';

  @override
  String get desktopCloseNeedsTray =>
      'ウィンドウを閉じても Control Center を実行し続けるには、トレイアイコンをオンにしてください。';

  @override
  String get desktopSectionDictation => 'どこでも音声入力';

  @override
  String get desktopDictationShortcutTitle => 'ショートカット';

  @override
  String get desktopDictationShortcutSubtitle =>
      'どのアプリでも押すと音声入力を開始し、もう一度押すとカーソル位置にテキストを挿入します。';

  @override
  String get desktopDictationRecord => 'ショートカットを記録';

  @override
  String get desktopDictationRecording => 'ショートカットを押してください…';

  @override
  String get desktopDictationClear => 'ショートカットを削除';

  @override
  String get desktopDictationInvalid =>
      '修飾キーと、文字、数字、スペースキーのいずれかを組み合わせるか、ファンクションキーを使ってください。';

  @override
  String get desktopDictationReserved =>
      'この組み合わせは、システムやほとんどのアプリで既に使われています。別の組み合わせを選んでください。';

  @override
  String get desktopDictationUnsupported =>
      'このシステムでは、別のアプリが前面にあるときにアプリがショートカットを保持することはできません。';

  @override
  String get desktopDictationPermissionTitle =>
      'Control Center が他のアプリに入力することを許可';

  @override
  String get desktopDictationPermissionBody =>
      '他のアプリに入力するには、先に macOS の「アクセシビリティ」の許可が必要です。許可がない場合、音声入力されたテキストはコピーされるので、自分で貼り付けてください。';

  @override
  String get desktopDictationPermissionAction => '許可をリクエスト';

  @override
  String get desktopDictationCopyOnly =>
      'このシステムでは、音声入力されたテキストはクリップボードにコピーされるので、貼り付けてください。';

  @override
  String get dictationHudInserted => '挿入しました';

  @override
  String get dictationHudCopied => 'コピーしました。必要な場所に貼り付けてください。';

  @override
  String get dictationHudNothingHeard => '音声が検出されませんでした';

  @override
  String get dictationHudCancel => '音声入力をキャンセル';

  @override
  String get dictationHudStop => '停止して挿入';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut は別のアプリまたはシステムで既に使われています。別のショートカットを記録してください。';
  }

  @override
  String get desktopSectionLogin => '起動';

  @override
  String get desktopLoginTitle => 'ログイン時に開く';

  @override
  String get desktopLoginSubtitle =>
      'サインイン時に Control Center を起動し、最初から通知を受け取れるようにします。';

  @override
  String get desktopLoginUnsupported => 'このシステムはログイン時のアプリ起動に対応していません。';

  @override
  String get desktopLoginNeedsApproval =>
      'オンにするには、「ログイン項目」で Control Center を許可してください。';

  @override
  String get desktopLoginOpenLoginItems => 'ログイン項目を開く';

  @override
  String get desktopLoginRefused => 'システムが変更を受け付けませんでした。管理者が管理している可能性があります。';

  @override
  String get desktopLoginStartHiddenTitle => 'バックグラウンドで起動';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'ログイン時にウィンドウを表示せずに起動します。Dock またはメニューバーから開けます。';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'ログイン時にウィンドウを表示せずに起動します。トレイから開けます。';

  @override
  String get desktopLoginStartHiddenNeedsTray => 'ウィンドウを開く手段として、トレイアイコンが必要です。';

  @override
  String get closeToTrayPromptTitle => 'Control Center を実行したままにしますか？';

  @override
  String get closeToTrayPromptBody =>
      'ウィンドウを閉じても、エージェントは作業を続け、通知も届きます。トレイアイコンから再度開けます。この動作は 設定 → デスクトップアプリ で変更できます。';

  @override
  String get closeToTrayPromptQuit => '終了';

  @override
  String get closeToTrayPromptKeepRunning => '実行を続ける';

  @override
  String get trayStatusOffline => 'オフライン';

  @override
  String get trayStatusReconnecting => '再接続中…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要対応 $count 件',
      one: '要対応 1 件',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '作業中 $count 件',
      one: '作業中 1 件',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => '特に動きなし';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '質問 $count 件',
      one: '質問 1 件',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '承認待ち $count 件',
      one: '承認待ち 1 件',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Control Center を開く';

  @override
  String get trayMenuSettings => '設定…';

  @override
  String get trayMenuQuit => 'Control Center を終了';

  @override
  String get trayPanelNoWorkspace => 'Control Center を開いてワークスペースを選択してください。';

  @override
  String get trayPanelOpenApp => 'Control Center を開く';

  @override
  String get trayPanelSettings => 'デスクトップアプリの設定';

  @override
  String get trayPanelNeedsYou => '要対応';

  @override
  String get trayPanelApprovals => '承認';

  @override
  String get trayPanelSpaces => 'スペース';

  @override
  String get trayPanelNoSpaces => 'スペースはまだありません。';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべてのスペース ($count)',
      one: 'すべてのスペース',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => '使用量';

  @override
  String get trayPanelSwitchWorkspace => 'ワークスペースを切り替え';

  @override
  String signInToProvider(String provider) {
    return '$providerにサインイン';
  }

  @override
  String get linearConnectAutomation => '自動化のためにLinearを接続';

  @override
  String signInOpeningBrowser(String provider) {
    return 'ブラウザで$providerを開いています…';
  }

  @override
  String get signInFailedTitle => 'サインインが完了しませんでした';

  @override
  String get signInReopenPage => 'サインインページをもう一度開く';

  @override
  String get signInCodePrompt => 'ブラウザで確認してから、表示された 8 文字のコードを入力してください。';

  @override
  String get signInCodeMalformed => 'サインインコードではないようです。コードは英数字8文字です。';

  @override
  String get signInCodeDeepLinkHint =>
      'ブラウザがControl Centerを開くか尋ねてきたら許可してください。コードを入力する必要がなくなります。';

  @override
  String signInSucceeded(String provider, String account) {
    return '$accountとして$providerにサインインしました';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return '$providerにサインインしました';
  }

  @override
  String get signInErrorExpired => 'このサインインは期限切れです。最初からやり直してください。';

  @override
  String signInErrorAccessDenied(String provider) {
    return '$providerへのサインインがキャンセルまたは拒否されました。';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$providerが許可した権限がControl Centerに必要な権限より少なくなっています。もう一度サインインして、すべての権限を承認してください。';
  }

  @override
  String get signInErrorInvalidCode => 'このコードはこのサインインと一致しません。確認してもう一度お試しください。';

  @override
  String get signInErrorTooManyCodes => '誤ったコードが多すぎます。サインインをやり直してください。';

  @override
  String get signInErrorStaleRequest =>
      'このサインインは、取り消された、使用された、または置き換えられたため、もう開いていません。もう一度開始してください。';

  @override
  String get signInErrorInvalidRequest =>
      'サーバーがこのサインイン要求を読み取れませんでした。もう一度開始してください。';

  @override
  String get signInErrorRateLimited => '現在リクエストが多すぎます。少し待ってから、もう一度お試しください。';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$providerはサインインを受け付けましたが、サーバーが保存できませんでした。もう一度お試しください。';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$providerが現在応答していません。数分後にもう一度お試しください。';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$providerはサインインを受け付けましたが、サーバーが完了できませんでした。もう一度お試しください。';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'このサーバーの$providerアプリの設定が正しくありません。サーバーの所有者に「設定 → サーバー → シングルサインオン」を確認するよう依頼してください。';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return '$providerのサインインが切れています。自分として作業を続けるには、もう一度サインインしてください。';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return '必要な場所に$providerアプリがインストールされていません。インストールしてからもう一度お試しください。';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'このSlackワークスペースは、すでに別のControl Centerサーバーに接続されています。';

  @override
  String get signInErrorNotAdmin =>
      'Slack ワークスペースを初めて Control Center に接続できるのは、そのワークスペースの管理者またはオーナーだけです。いずれかの方にアプリの追加を依頼してください。';

  @override
  String signInErrorSuspended(String provider) {
    return '$providerアプリは停止されています。$providerで停止を解除してから、もう一度お試しください。';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connectがこのサーバーをブロックしました。Connectサーバーの運営者に連絡してください。';

  @override
  String get signInErrorUnknown => 'サーバーから理由が報告されないままサインインに失敗しました。もう一度お試しください。';

  @override
  String get signInPhishingTitle => 'ここで開始されたサインインではありません';

  @override
  String get signInPhishingBody =>
      'このサインインはこのアプリから開始されたものではありません。誰かからこのリンクが送られてきた場合は、続行しないでください。';

  @override
  String get signInPhishingDetail =>
      '何も送信されていません。他人が開始したサインインを完了すると、あなたのアカウントがその人のサーバーに接続されてしまいます。';

  @override
  String signInRequiredTitle(String provider) {
    return '$providerへのサインインが必要です';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'この操作は$provider上であなたとして実行されますが、サインインしていません。サインインしてからもう一度お試しください。';
  }

  @override
  String signInRequiredBanner(String provider) {
    return '$providerにサインインしていません。ここでの操作はすべてあなたとして実行されるため、先にサインインしてください。';
  }

  @override
  String signInUnavailable(String provider) {
    return 'このサーバーでは$providerへのサインインがまだ設定されていません。';
  }

  @override
  String get githubInstallations => 'GitHubアプリのインストール';

  @override
  String get githubInstallationsDescription =>
      'このワークスペースのリポジトリが属するアカウントに限った、GitHubアプリのインストール先です。';

  @override
  String get githubInstallationsEmpty =>
      'このワークスペースのリポジトリが属するアカウントには、GitHubアプリがインストールされていません。';

  @override
  String get githubInstallApp => 'GitHubアプリをインストール';

  @override
  String get githubInstallationSuspended => '停止中';

  @override
  String get linearAutomationTitle => 'Linearの自動化';

  @override
  String get linearAutomationHint =>
      'このワークスペースのエージェントとパイプラインが、人ではなくアプリとしてLinearで操作できるようにします。接続はワークスペースの管理者が行います。';

  @override
  String linearAutomationConnectedAs(String account) {
    return '$accountに接続済み';
  }

  @override
  String get connectModeHosted => 'Control Centerのアプリを使う';

  @override
  String get connectModeHostedDisclosure =>
      'サインインはControl Center Connectを経由します。Connectは各サインインをこのサーバーだけが開けるように封印し、1つのリポジトリに限定したGitHubトークンを発行します。リポジトリの鍵は一切保持せず、ソースコードを受け取ることもありません。';

  @override
  String get connectModeOwn => '自分のアプリを使う';

  @override
  String get connectModeOwnHint =>
      'GitHub、Google、Linear のアプリは「設定 → サーバー → シングルサインオン」で自分で登録し、各ワークスペース独自の Slack アプリは「ワークスペース → 連携」で接続します。ワークスペースは独自のアプリまたは Connect を選ぶこともできます。「自分の GitHub アプリを作成」を使うと、GitHub を 1 ステップで設定できます。';

  @override
  String get connectModeCustom => 'カスタムConnectサーバーを使う';

  @override
  String get connectModeCustomHint =>
      '組織が独自のConnectサーバーを運用しています。サインインはControl Centerのサーバーではなくそちらを経由します。';

  @override
  String get connectModeUnset => '未設定';

  @override
  String get connectCustomUrlLabel => 'ConnectサーバーのURL';

  @override
  String get connectCustomUrlInvalid =>
      'https://connect.example.com のようなHTTPSアドレスを入力してください。';

  @override
  String get connectCustomUrlLoopbackHint =>
      '暗号化されていない HTTP は、このマシン上の Connect にしか届きません。ネットワーク上のものには HTTPS を使ってください。';

  @override
  String get connectErrorHostedUnprovisioned =>
      'このビルドでは、Control Centerのホスト型アプリはまだ利用できません。自分のアプリかカスタムConnectサーバーを使ってください。';

  @override
  String get connectErrorSignature =>
      'Connectの設定が署名の検証に失敗しました。再び検証できるまで、Connect経由のサインインは一時停止しています。';

  @override
  String get connectErrorRollback =>
      'このサーバーがすでに受け取ったものより古い設定をConnectが返したため、拒否しました。Connect経由のサインインは一時停止しています。';

  @override
  String get connectErrorUnreachable =>
      'このサーバーは現在Connectに接続できません。復旧するまで、Connectを使うサインインは失敗します。';

  @override
  String get connectErrorInstallBlocked =>
      'ConnectがこのサーバーのインストールIDをブロックしました。Connectサーバーの運営者に連絡してください。';

  @override
  String get connectErrorPinsChanged => 'Connectのアプリが変更されました';

  @override
  String get connectErrorProtocol =>
      'Connectがこのサーバーで解釈できない形式で応答しました。サーバーを更新するか、ConnectのURLを確認してください。';

  @override
  String get connectErrorUnknown => 'Connectが説明のない問題を報告しました。テストを実行して再試行してください。';

  @override
  String get connectPinsConfirmHint =>
      'Connectサーバーが、このサーバーが初回利用時に固定したものとは異なるGitHub、Google、Linear、Slackのアプリを示しています。運営者から事前に知らされていた場合にのみ信頼してください。';

  @override
  String get connectConfirmPins => '新しいアプリを信頼';

  @override
  String get connectStale => '使用中の設定が想定より古くなっています。テストを実行して更新してください。';

  @override
  String get connectLaneSourceOwn => '自分のアプリ';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'オフ';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'このサーバーがGitHub、Googleカレンダー、Linear、Slack、GIF検索に誰のアプリを使うか。';

  @override
  String get connectFactMode => 'サインイン用アプリ';

  @override
  String get connectHealthDown => '動作していません';

  @override
  String get connectLocked =>
      'これはこのサーバーの環境変数CC_CONNECT_URLで設定されています。そこで変更してサーバーを再起動してください。';

  @override
  String get connectLanesTitle => '各サインインの実行場所';

  @override
  String get connectLanesDescription =>
      '自分のアプリがある場合、そのプロバイダーでは常にConnectより優先されます。';

  @override
  String get connectServerGroup => 'このサーバー';

  @override
  String get connectInstallId => 'インストールID';

  @override
  String get connectInstallIdHint =>
      'Connectに対してこのサーバーを識別します。求められたら組織の所有者やConnectの運営者に伝えてください。';

  @override
  String get connectInstallIdEmpty => 'このサーバーが初めてConnectを使うときに割り当てられます。';

  @override
  String get connectTestOk => 'Connectは動作しています。';

  @override
  String get connectRotateKey => '鍵を更新';

  @override
  String get connectRotateKeyTitle => 'このサーバーのConnect鍵を更新しますか？';

  @override
  String get connectRotateKeyBody =>
      'このサーバーには新しい鍵とインストール ID が割り当てられ、古い ID は Connect で無効化されます。古い ID と鍵で暗号化されたサインインは、そこで使えなくなり、Connect 経由でサインインしたすべての人がもう一度サインインする必要があります。すでに発行されたトークンは期限切れまで有効です。自分のアプリからのサインインには影響しません。Connect に到達できない場合は何も変わらないため、もう一度お試しください。';

  @override
  String get connectRotateKeyDone =>
      '鍵を更新しました。Connect経由でサインインしていた人は、もう一度サインインする必要があります。';

  @override
  String get connectCliLabel => 'ターミナルから';

  @override
  String get onboardingStepSignIn => 'サインイン';

  @override
  String get onboardingStepTickets => 'チケット';

  @override
  String get onboardingTicketsTitle => 'チケットはどこで管理しますか？';

  @override
  String get onboardingTicketsSubtitle =>
      'チケットは Control Center で管理するか、チームが既に Linear で使っているチケットに取り組めます。Linear を使う場合は、そこでの操作があなた本人として行われるようにサインインしてください。この設定は後から 設定 → ワークスペース → 連携 で変更できます。';

  @override
  String get onboardingConnectTitle => 'サインイン方法を選ぶ';

  @override
  String get onboardingConnectSubtitle =>
      'Control Centerは、各プロバイダーに登録されたアプリを通じてGitHub、Googleカレンダー、Linear、Slack、GIF検索と連携します。このサーバーが誰のアプリを使うかを選んでください。後から「設定 → サーバー → シングルサインオン」で変更できます。';

  @override
  String get onboardingConnectOwnNext =>
      '今すぐこのサーバー用のGitHubアプリを作成するか、後で「設定 → サーバー → シングルサインオン」でアプリを追加してください。';

  @override
  String get providerServiceApiKey => 'サービスAPIキー';

  @override
  String get providerAppPartial => '設定が完了していません';

  @override
  String providerAppMissingFields(String fields) {
    return 'まだ不足しています：$fields。すべての項目が設定されるまで、このプロバイダーのサインインはConnectに回されず拒否されます。';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'クライアントIDでメンバーがサインインします。サービスAPIキーがあれば、このサーバー自身がLinearで読み書きできます。';

  @override
  String get providerCallbackUrls => 'コールバックURL';

  @override
  String get providerCallbackUrlHint => '表示されているとおりにプロバイダーへ登録してください。';

  @override
  String get providerAppCreateGitHubTitle => 'GitHubアプリを作成';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHubが適切な権限とコールバックを持つアプリを登録し、その認証情報をこのサーバーに渡します。手作業でコピーするものはありません。';

  @override
  String get providerAppCreateGitHub => '自分のGitHubアプリを作成';

  @override
  String get providerAppCreateGitHubOrg => 'Organization（任意）';

  @override
  String get providerAppCreateGitHubOrgHint =>
      '空欄のままにすると、自分の GitHub アカウントにアプリを作成します。Organization に作成するには、その Organization のオーナーである必要があります。';

  @override
  String get providerAppSignInReady => 'サインインできます。';

  @override
  String get chatLinkWaiting => 'ダイレクトメッセージを待っています…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'これはあなたの$providerアカウントですか？';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'このアカウントがあなたのコードをボットに送信しました。あなたのものである場合にのみ確認してください。連携すると、このアカウントが$providerで送信した内容は、このワークスペースであなたとして扱われます。';
  }

  @override
  String get chatLinkDecline => '拒否';

  @override
  String chatLinkDeclined(String provider) {
    return '何も連携されていません。$providerアカウントを連携したい場合は、新しいコードを取得してください。';
  }

  @override
  String get chatLinkNewCode => '新しいコードを取得';

  @override
  String signInAddControlCenter(String provider) {
    return 'Control Centerを$providerに追加';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Centerを$workspaceに追加しました';
  }

  @override
  String chatSharedAppHint(String provider) {
    return '共有のControl Centerアプリを$providerワークスペースにインストールします。アプリの作成もトークンの貼り付けも不要です。';
  }

  @override
  String chatAddToProvider(String provider) {
    return '$providerに追加';
  }

  @override
  String get chatSharedAppConnected =>
      '共有のControl Centerアプリで動作するため、ここで管理するトークンやボット設定はありません。';

  @override
  String get chatTicketDraftsTitle => 'チャットからのチケット下書き';

  @override
  String get chatTicketDraftsDescription =>
      '下書きは、ここで作成したときにだけバックログのチケットになります。放置された下書きは1日後に破棄されます。';

  @override
  String chatTicketDraftFrom(String provider) {
    return '$providerから';
  }

  @override
  String get chatTicketDraftCreate => 'チケットを作成';

  @override
  String chatTicketDraftCreated(String key) {
    return '$keyを作成しました';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return '未設定：$fields。すべての項目を設定するまで、このワークスペースではこのプロバイダーが無効です。このサーバーのアプリには切り替わりません。';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'アプリを変更すると、このワークスペースのすべてのユーザーがサインアウトされます。新しいアプリで再度サインインしてもらう必要があります。';

  @override
  String get workspaceProviderAppKlipyKey => 'アプリキー';

  @override
  String get workspaceProviderAppKlipyHint => 'このワークスペースの GIF 検索では、このキーが使われます。';

  @override
  String get settingsWorkspaceIntegrations => '連携';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'このワークスペースのコードホスティング、チケット、カレンダー、チャット、GIF検索と、それぞれがサインインに使うアプリ。';

  @override
  String get workspaceConnectDescription =>
      'このワークスペースが GitHub、Google カレンダー、Linear、Slack、GIF検索に使うアプリです。管理者が別に選ばない限り、このサーバーに従います。';

  @override
  String get workspaceConnectModeInherit => 'このサーバーと同じ';

  @override
  String get workspaceConnectInheritHosted =>
      'このサーバーは Control Center のアプリを使用します。';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'このサーバーは $url の Connect サーバーを使用します。';
  }

  @override
  String get workspaceConnectInheritOwn => 'このサーバーは独自のアプリを使用します。';

  @override
  String get workspaceConnectInheritUnset =>
      'サーバーの所有者がまだ選択していないため、サーバー独自のアプリが適用されます。';

  @override
  String get workspaceConnectOwnHint =>
      'このワークスペースのアプリのみが使用されます。下のそれぞれのプロバイダーの横に追加してください。アプリがないプロバイダーはここでは無効になり、代わりにこのサーバーのアプリや Connect が使われることはありません。';

  @override
  String get workspaceConnectCustomUrlHint =>
      'HTTPS のみ。プライベートネットワークまたはローカルネットワーク上のアドレスは拒否されます。';

  @override
  String get workspaceConnectLocked =>
      'このサーバーの環境の CC_CONNECT_URL がサインインの送信先を決めているため、このワークスペースは独自の Connect を選べません。このサーバーに従うか、独自のアプリを使うことができます。';

  @override
  String get workspaceConnectSwitchTitle => 'このワークスペースのサインインアプリを切り替えますか?';

  @override
  String get workspaceConnectSwitchBody =>
      'このワークスペースの全員が、新しいアプリを使って GitHub、Linear、Google カレンダーに再度サインインする必要があります。現在のアプリで行ったサインインは、ここでは使えなくなります。';

  @override
  String get workspaceConnectSwitchAction => 'アプリを切り替える';

  @override
  String get workspaceConnectLanesDescription =>
      '上記の選択に従います。プロバイダーが別のアプリに切り替わることはありません。';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'ワークスペースのアプリ';

  @override
  String get workspaceConnectLaneServerOwn => 'サーバーのアプリ';

  @override
  String get workspaceGitHubAppTitle => 'GitHub App';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'このワークスペース独自の App が、そのリポジトリのために動作し、メンバーのサインインを行います。このサーバーの App や Connect に切り替わることはありません。';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'このワークスペースは、サインインアプリが提供する GitHub App を使用します。リポジトリを所有するアカウントにインストールしてください。';

  @override
  String get workspaceGitHubAppActingTitle => 'このワークスペースの代理として動作';

  @override
  String get workspaceGitHubAppActingDescription =>
      'App のボットは、このワークスペースのリポジトリにあるプルリクエストにコメント、レビュー、ポーリングを行います。';

  @override
  String workspaceOwnAppTitle(String provider) {
    return '$provider アプリ';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'このワークスペースの $provider のサインインとリクエストは、このアプリのみを使用します。';
  }

  @override
  String get workspaceGifsTitle => 'GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'GIF検索はこのワークスペースの Klipy キーを使用します。';

  @override
  String get workspaceGifsSourceServerOwn => 'GIF検索はこのサーバーの Klipy キーを使用します。';

  @override
  String get workspaceGifsSourceConnect =>
      'GIF検索は Control Center Connect を経由して動作します。';

  @override
  String get workspaceGifsSourceOff => 'このワークスペースでは GIF検索はオフになっています。';

  @override
  String openOnForge(String forge) {
    return '$forge で開く';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return '最初の $count 件のファイルを表示しています。残りは $forge に一覧表示されません。';
  }

  @override
  String get connectForgeToLoadPrs => 'プルリクエストを読み込むにはコードホスティングを接続してください';

  @override
  String get connectForgeHint =>
      '設定 → 自分 → プロフィール で GitHub、GitLab、Bitbucket を接続してください';

  @override
  String get addForgeRepoPrompt =>
      'プルリクエストを表示するには、GitHub、GitLab、Bitbucket 上のリポジトリを 1 つ以上追加してください';

  @override
  String get composePrNoForgeRepo => 'ホスティングされたリポジトリが選択されていません';

  @override
  String get composePrNoForgeRepoHint =>
      'プルリクエストを作成するには、GitHub、GitLab、Bitbucket 上のリポジトリがあるワークスペースを選択してください。';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'このリポジトリでプルリクエストを作成するには $forge を接続してください';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return '$account としての $provider のサインインが切れています。もう一度サインインしてください。';
  }

  @override
  String get connectionPaused => '一時停止中: このワークスペースのサインインサービスが変更されました';

  @override
  String connectionUnreachable(String provider) {
    return '現在 $provider に接続できません。再試行しています。';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'サインインは保持されており、サービスが戻れば再び使えます。ワークスペースの管理者は「連携」でサインインの設定を確認できます。';

  @override
  String get signInErrorAttemptUnknown => 'サーバーが再起動しました。サインインをやり直してください。';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'このワークスペースでは $provider のサインインが設定されていません。';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return '$provider のサインイン設定に誤りがあります: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'このワークスペースは独自のアプリを使っていますが、$provider のアプリがありません。';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'このビルドは Control Center Connect を検証できないため、$provider のサインインはオフになっています。';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'このワークスペースのサインインサービスの識別情報が変わりました。管理者の確認が必要です。';

  @override
  String get signInUnavailableConnectUnreachable =>
      '現在このワークスペースのサインインサービスに接続できません。';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'このワークスペースのサインインサービスのアドレスがないか、無効です。';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'サーバーの運用者がサインインサービスを固定しているため、このワークスペース独自の選択は適用されません。';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'このワークスペースのサインインサービスは $provider に対応していません。';
  }

  @override
  String get signInOpenIntegrations => '連携を開く';

  @override
  String get signInOpenServerSettings => 'サインイン設定を開く';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'これは $provider 上であなたとして実行されますが、トークンが追加されていません。追加してからもう一度お試しください。';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return '$provider を切断しますか？';
  }

  @override
  String disconnectProviderBody(String provider) {
    return '$provider のリポジトリで作業するには、もう一度接続する必要があります。';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'このワークスペースでのみ $provider を切断します。ほかのワークスペースは独自の接続を保ちます。';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'この接続を共有しているすべてのワークスペースで $provider を切断します。';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return 'このワークスペースから $provider を切断しました';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return 'すべてのワークスペースから $provider を切断しました';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return '$owner に GitHub App をインストール';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'そこに App がインストールされるまで、自動化は $repos にアクセスできません。';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return '$repos を GitHub App のリポジトリに追加';
  }

  @override
  String get repoAccessSelectBody =>
      'App はこのアカウントにインストールされていますが、これらのリポジトリはまだ見えていません。';

  @override
  String get repoAccessChooseRepos => 'リポジトリを選択';

  @override
  String get repoAccessSuspendedTitle => 'GitHub App のインストールが停止されています';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'アカウントのオーナーが GitHub でインストールを再開するまで、$repos の自動化は一時停止しています。';
  }

  @override
  String get repoAccessAutomationPausedTitle => '自動化は一時停止中です';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'このワークスペースの自動化の責任者が $repos を見られなくなったため、そこではその人の代わりに何も実行されません。';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'このワークスペースの自動化の責任者がフォージにサインインしていないため、$repos の自動化はその人がサインインするまで待機しています。';
  }

  @override
  String repoAccessTransient(String repos) {
    return '$repos へのアクセスを確認できませんでした。再試行しています。';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return '$admins に修正を依頼してください。';
  }

  @override
  String get repoAccessAskAnAdmin => 'ワークスペースの管理者に修正を依頼してください。';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$forge にサインインすると、さらに $count 件のリポジトリのプルリクエストが表示されます',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$forge アカウントから見えないため、$count 件のリポジトリが非表示です',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このワークスペースでアクセス権がないため、$count 件のリポジトリが非表示です',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'さらに $count 件のリポジトリへのアクセスを確認しています…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle => 'リンクしましたが、自動化はまだすべてにアクセスできません';

  @override
  String get githubInstallOnAnotherOrganization => '別の組織にインストール';

  @override
  String get forgeTokenEmailLabel => 'Atlassian アカウントのメールアドレス';

  @override
  String get forgeTokenEmailInvalid => 'Atlassian アカウントのメールアドレスを入力してください。';

  @override
  String get forgeTokenApiTokenLabel => 'API トークン';

  @override
  String get forgeTokenBitbucketHint =>
      'Bitbucket の API トークンは、それを作成した Atlassian アカウントのメールアドレスと組み合わせて使います。';

  @override
  String get automationTokensTitle => '自動化トークン';

  @override
  String get automationTokensRepoHint =>
      'GitLab と Bitbucket でのバックグラウンド処理（プルリクエストの更新、AI レビューのコメント、誰も依頼していないマージリクエストなど）は、人ではなくボットのアクセストークンを使います。リポジトリ自身のトークンはワークスペースのトークンより優先されます。';

  @override
  String get automationTokensWorkspaceHint =>
      'このワークスペースで自動化トークンを持たないすべての GitLab / Bitbucket リポジトリに使われます。そこでのバックグラウンド処理はこのトークンのボットとして表示されます。';

  @override
  String get automationTokenNone => 'トークンがありません。ここでは自動化が一時停止しています。';

  @override
  String get automationTokenFromWorkspace => 'ワークスペースのトークンを使用';

  @override
  String automationTokenActsAs(String name) {
    return '$name として動作';
  }

  @override
  String get automationTokenStored => 'アクセストークンを追加済み';

  @override
  String get automationTokenRejected => 'このトークンはプラットフォームに拒否されました。置き換えてください。';

  @override
  String automationTokenDialogTitle(String forge) {
    return '$forge 自動化トークン';
  }

  @override
  String get automationTokenGitLabHint =>
      'プロジェクトまたはグループのアクセストークンを貼り付けてください。read_api と read_repository が必要です。コメント、マージリクエスト、プッシュには api と write_repository も追加してください。GitLab はその処理をトークンのボットとして表示します。';

  @override
  String get automationTokenBitbucketHint =>
      'リポジトリの読み取り権限と、コメントやプルリクエスト用のプルリクエスト書き込み権限を持つ、リポジトリ・プロジェクト・ワークスペースのアクセストークンを貼り付けてください。あなた自身の API トークンはここではなく「自分 → プロフィール」に追加します。';

  @override
  String automationTokenUnreadable(String repos) {
    return 'トークンを保存しましたが、$repos を読み取れません。そこでの自動化は一時停止したままです。';
  }

  @override
  String get automationTokenRemoveTitle => '自動化トークンを削除しますか？';

  @override
  String get automationTokenRemoveBody =>
      'このトークンに依存する自動化は、別のトークンが追加されるまで一時停止します。';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return '独自のトークンがないすべての $forge リポジトリ';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return '$repos を読み取れる自動化トークンがないため、そこでのバックグラウンド処理は一時停止しています。';
  }

  @override
  String get settingsCommitsDescription =>
      '作業を開始したときのコミットには、あなたの名前が入ります。他に誰をクレジットするか、フォージがあなたのコミットを検証済みと表示するかどうかを選べます。';

  @override
  String get settingsCommitAuthorshipSection => '作成者';

  @override
  String get settingsCommitAuthorshipYoursLabel => '自分が開始した作業';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'フォージがサインイン用に確認したメールアドレスで、あなたが作成者兼コミッターになります。エージェントとのチャット、自分で開始したパイプライン、エディターで行ったコミットが対象です。';

  @override
  String get settingsCommitAuthorshipBotLabel => '自動実行';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'スケジュールまたは Webhook によって開始された実行は、ボットとしてコミットされ、署名されることはありません。';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'ワークスペースでフォージにサインインするまで、そこでの実行はボットとしてコミットされます。';

  @override
  String get settingsCoauthorCreditTitle => 'Control Center を共同作成者としてクレジットする';

  @override
  String get settingsCoauthorCreditDescription =>
      'あなたのコミットには共同作成者として Control Center (@usectrl) が記載され、設定した自動実行にはあなたが記載されます。オフの場合、どちらの行も追加されません。';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'このワークスペースの設定が個人の選択より優先されます。個人の設定は保存されますが、ここでは適用されません。';

  @override
  String get settingsCoauthorCreditLoading => '帰属設定を読み込み中…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => '共同作成者のクレジット';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'コミットに共同作成者の行を入れるかどうかです。メンバー自身のコミットには Control Center、自動実行を設定したメンバーには、そのコミットに対して記載されます。ここでの選択は、各メンバーの個別設定より優先されます。';

  @override
  String get settingsWorkspaceCoauthorCreditInherit => '各メンバーの設定を使用';

  @override
  String get settingsWorkspaceCoauthorCreditAlways => '常に共同作成者のクレジットを追加';

  @override
  String get settingsWorkspaceCoauthorCreditNever => '共同作成者のクレジットを追加しない';

  @override
  String get settingsCommitSigningSection => '検証済みのコミット';

  @override
  String get settingsCommitSigningStatusOn => '署名中';

  @override
  String get settingsCommitSigningStatusOff => '署名なし';

  @override
  String get settingsCommitSigningIntro =>
      'このサーバーは、お客様専用の鍵でコミットに署名できるため、GitHub と GitLab で検証済みと表示されます。鍵を作成するまで、何も署名されません。';

  @override
  String get settingsCommitSigningCreate => '署名鍵を作成';

  @override
  String get settingsCommitSigningCreated => '署名鍵を作成しました。フォージのアカウントに追加してください。';

  @override
  String get settingsCommitSigningPublicKeyLabel => '公開鍵';

  @override
  String get settingsCommitSigningKeyCopied => '公開鍵をコピーしました';

  @override
  String get settingsCommitSigningFingerprintLabel => 'フィンガープリント';

  @override
  String get settingsCommitSigningCreatedLabel => '作成日時';

  @override
  String get settingsCommitSigningAddTitle => 'フォージのアカウントに追加';

  @override
  String get settingsCommitSigningAddDescription =>
      'コミットが検証済みと表示されるのは、ワークスペースでそのフォージにもサインインしている間だけです。そのためフォージがあなたのメールアドレスを保証します。';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key。Key type を Signing Key に設定します。';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys。Usage type を Signing に設定します。';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Bitbucket のコミットは署名されません。この鍵を Bitbucket アカウントに追加しないでください。Bitbucket の SSH 鍵はログインにも使われるためです。';

  @override
  String get settingsCommitSigningUnsupported => '未対応';

  @override
  String get settingsCommitSigningTrustTitle => '信頼することになる内容';

  @override
  String get settingsCommitSigningTrustPrivate => '秘密鍵がこのサーバーから外に出ることはありません。';

  @override
  String get settingsCommitSigningTrustControl =>
      '鍵がフォージのアカウントにある限り、このサーバーを管理する人は、あなたとしてコミットに署名できます。';

  @override
  String get settingsCommitSigningTrustVerified =>
      'GitHub では、検証済みと表示されたコミットは、鍵を削除した後も検証済みのままです。';

  @override
  String get settingsCommitSigningDelete => '鍵を削除';

  @override
  String get settingsCommitSigningDeleteTitle => '署名鍵を削除しますか？';

  @override
  String get settingsCommitSigningDeleteBody =>
      '今後、あなたのコミットは署名されなくなります。鍵は、フォージのアカウントから削除するまでそこに残ります。';

  @override
  String get settingsCommitSigningDeleted => '署名鍵を削除しました';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return '署名鍵を読み込めませんでした: $error';
  }

  @override
  String get accountProfileTitle => 'プロフィール';

  @override
  String get accountProfileDescription =>
      'すべてのワークスペースでのあなたの情報と、ご自身で連携したコードホスティング、チケット管理、カレンダー、チャットのアカウントです。';

  @override
  String get accountSectionTitle => 'アカウント';

  @override
  String get accountSectionDescription =>
      'ユーザー名と名前は、すべてのワークスペースで共通です。ワークスペースごとに別の名前やメールアドレスを表示できます。その設定は ワークスペース → プロフィールと識別情報 で行います。';

  @override
  String accountLoadFailed(String error) {
    return 'プロフィールを読み込めませんでした: $error';
  }

  @override
  String get accountDisplayNameHint => 'メッセージやレビューに表示される名前です。';

  @override
  String get accountDisplayNameRequired => '表示名を入力してください。';

  @override
  String get accountFieldCannotBeCleared => '変更はできますが、削除はできません。';

  @override
  String get accountAvatarLabel => '写真';

  @override
  String get accountAvatarHint => '正方形の画像へのリンクです。https:// で始まります。';

  @override
  String get accountAvatarInvalid => 'https:// で始まるリンクを使用してください。';

  @override
  String get usernameLabel => 'ユーザー名';

  @override
  String get usernameRule =>
      '2〜32文字の小文字の英字、数字、ドット、ハイフン、アンダースコアです。他の人はこの名前であなたにメンションします。';

  @override
  String get usernameAvailable => '利用できます。';

  @override
  String usernameAvailableAs(String username) {
    return '利用できます。$username として保存されます。';
  }

  @override
  String get usernameInvalid =>
      '2〜32文字の小文字の英字、数字、“.”、“_”、“-” を使用してください。先頭と末尾は英字または数字にします。';

  @override
  String get usernameReserved => 'そのユーザー名は予約されています。';

  @override
  String get usernameTaken => 'そのユーザー名は使用されています。';

  @override
  String get usernameCheckFailed =>
      '今はこの名前を確認できません。このまま保存できます。最終的な判断はサーバーが行います。';

  @override
  String get linkedAccountsTitle => '連携したアカウント';

  @override
  String get linkedAccountsIdentityProvider => 'アイデンティティプロバイダー';

  @override
  String get linkedAccountStatusNeedsSignIn => '再サインインが必要';

  @override
  String get linkedAccountStatusPaused => '一時停止中';

  @override
  String get linkedAccountStatusUnreachable => '到達できません';

  @override
  String get ssoIdentityDescription =>
      'あなたのアカウントがサインインに使う ID プロバイダーです。このサーバーを運用している管理者が管理します。';

  @override
  String get settingsAccountsDescription =>
      'あなたが自分のために連携するアカウントです。Control Center はこれらを通じてあなたとして動作するため、変更はあなたにだけ影響します。';

  @override
  String get accountReachServer => 'このサーバーのすべてのワークスペースで使われます。';

  @override
  String accountReachWorkspace(String workspace) {
    return '$workspace でのみ使われます。';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub は、専用のサインインアプリを持つ $workspace でのみ使われます。GitLab と Bitbucket は、このサーバーのすべてのワークスペースで使われます。';
  }

  @override
  String get yourAccountLabel => 'あなたのアカウント';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'あなたのアカウント: $status。移動先: 自分 → プロフィール。';
  }

  @override
  String get yourForgeAccountNone => 'コードホスティングのアカウントが連携されていません';

  @override
  String yourAccountNotConnected(String provider) {
    return '$provider のアカウントが連携されていません';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return '$provider のアカウントが連携されていません';
  }

  @override
  String get demoUnavailableAccount =>
      'デモでは一時的なゲストとしてご利用いただいているため、変更できるアカウントはありません。ユーザー名、プロフィール、連携したアカウントはありません。';

  @override
  String get onboardingStepYou => 'あなた';

  @override
  String get onboardingYouTitle => 'ユーザー名を選ぶ';

  @override
  String get onboardingYouSubtitle =>
      'ユーザー名は、他の人があなたにメンションする名前であり、あなたの作業のラベルにもなります。ユーザー名と表示名は、後で 設定 → 自分 → プロフィール で変更できます。';

  @override
  String get onboardingWorkspaceSubtitle =>
      '最初のワークスペースに名前を付けてください。プロジェクト、チーム、イニシアチブのどれでも構いません。今ロゴを追加でき、リポジトリは後で設定 → ワークスペース → リポジトリからリンクできます。';

  @override
  String get onboardingSandboxSubtitle =>
      'エージェントはサンドボックス内で実行されるため、マシンの他の部分には触れられません。今はスキップして、後で設定 → サーバー → サンドボックスから有効にできます。';

  @override
  String get onboardingVoiceSubtitle =>
      '音声認識モデルを選んでインストールすると、コンポーザーにメッセージを音声で入力できます。推奨モデルの Parakeet TDT v3 は高速で多言語に対応し、サーバー上で動作します。今はスキップして、後で設定 → サーバー → 音声と会議のモデルから有効にできます。';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'この $provider アカウントは、このサーバー上の別のユーザーにすでに連携されています。別の $provider アカウントでサインインしてください。';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'トークンの有効期限: $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'トークンは $date に期限切れになりました。引き続き使うには、新しいトークンを貼り付けてください。';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge に接続してこのトークンを確認できませんでした。しばらくしてからもう一度お試しください。';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge がこのトークンを受け付けません。すべてコピーできているか、取り消されていないかを確認してください。';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'これは個人用トークンではありません。プロジェクト、グループ、ワークスペース、ボットのトークンではなく、ご自身の $forge アカウントの個人用アクセストークンを貼り付けてください。';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'このトークンには $scope スコープがありません。レビューとコメントに必要です。これを含むトークンを作成してください。';
  }

  @override
  String get personTokenExpired => 'このトークンは期限切れです。新しいトークンを作成して、ここに貼り付けてください。';

  @override
  String get settingsCommitSigningTrustAgents =>
      'あなたが開始したエージェントは、作業するどのリポジトリでも、あなたとして署名されたコミットを作成できます。ここで鍵を削除すると、直ちにそれが止まります。すでに実行中の実行は、それ以上何も署名しません。';

  @override
  String connectRotateKeyFailed(String error) {
    return '鍵は更新されず、何も変わりません: $error もう一度お試しください。';
  }

  @override
  String get noWorkspaceInviteTitle => 'まだワークスペースに参加していません';

  @override
  String get noWorkspaceInviteBody =>
      'ワークスペースの管理者に招待してもらうか、サーバーオーナーにワークスペースを作成してもらってください。追加されるとすぐにここに表示されます。';

  @override
  String noWorkspaceSignedInAs(String name) {
    return '$name としてサインイン中';
  }

  @override
  String get noWorkspaceCheckAgain => '再確認';

  @override
  String get noWorkspaceSignOut => 'サインアウト';

  @override
  String get workspaceCreateOwnerOnly =>
      'ワークスペースを作成できるのはサーバーオーナーだけです。作成を依頼するか、ワークスペース管理者に招待してもらってください。';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo はどのワークスペースにも含まれておらず、追加先となるワークスペースにも参加していません。ワークスペース管理者に招待を依頼してください。';
  }

  @override
  String get serverOwnerOnly => 'この操作はサーバーオーナーだけができます';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'フルエディターはサーバーのマシン上で動作するため、開けるのはサーバーオーナーだけです。エクスプローラーからファイルを開いて編集することはできます。';

  @override
  String get terminalSandboxedBadge => 'サンドボックス';

  @override
  String get terminalSandboxedHint =>
      'このワークスペースのフォルダー内のサンドボックスで実行されるため、一部のホストツールやパスはここでは利用できません。';

  @override
  String get terminalHostShellOwnerOnly =>
      'ホストシェルはサンドボックスなしでサーバー上で実行されるため、開けるのはサーバーオーナーだけです。通常のターミナルはサンドボックス内で実行されます。';

  @override
  String get terminalOutsideWorkspace => 'ターミナルは、このワークスペース自身のフォルダー内でのみ開けます。';

  @override
  String get environmentHostOwnerOnly =>
      'サーバーのホスト上で実行される環境を保存または承認できるのは、サーバーオーナーだけです。ワークスペース管理者はリグで実行される環境を使用できます。';

  @override
  String get settingsCommitsNoHooks =>
      'アプリ内のエディターで行ったコミットは、git commit --no-verify の場合と同様に、リポジトリの Git フックを実行しません。サーバーは、エージェントやプルリクエストが変更しうるツリーで、自身のホスト上の Git を実行します。';

  @override
  String get mcpTokenDescription =>
      'MCP クライアントは、すべてのリクエストにこのトークンを Authorization: Bearer ヘッダーとして送ります。トークンは初回起動時にサーバーが作成します。ローテーションはできますが、削除はできません。';

  @override
  String get mcpShowToken => 'トークンを表示';

  @override
  String get mcpHideToken => 'トークンを非表示';

  @override
  String get mcpRotateToken => 'トークンをローテーション';

  @override
  String get mcpRotateTokenTitle => 'MCP トークンをローテーションしますか？';

  @override
  String get mcpRotateTokenBody =>
      'サーバーはすぐに新しいトークンに切り替わります。現在のトークンを使っている MCP クライアントはすべて、新しいトークンを渡されるまで拒否されます。';

  @override
  String get mcpTokenRotated => 'トークンをローテーションしました。MCP クライアントに新しいトークンを渡してください。';

  @override
  String get mcpOwnerOnlyTitle => 'MCP エンドポイントはサーバーオーナー向けです';

  @override
  String get mcpOwnerOnlyBody =>
      'このトークンはこのサーバーのすべてのツールを開けるため、表示、ローテーション、エンドポイントの開始や停止ができるのはサーバーオーナーだけです。';

  @override
  String get activityRotatedMcpToken => 'MCP トークンをローテーションしました';

  @override
  String get connectRotateKeyRetireFailedTitle => 'Connect は古い鍵を無効化できませんでした';

  @override
  String get connectRotateKeyForceBody =>
      '何も変わっていません。このまま再ローテーションすると、このサーバーには新しい鍵が設定されますが、古い ID は、そのサインインが期限切れになるまで、その Connect で使用可能なままになります。';

  @override
  String get connectRotateKeyAnyway => 'それでもローテーション';

  @override
  String get settingsAuditLog => '監査ログ';

  @override
  String get settingsAuditLogDescription =>
      'サーバーと管理しているすべてのワークスペースについて、誰が何をどこで変更し、どのように終わったかを表示します。サーバーの操作は引数の名前のみを記録し、値は記録しません。';

  @override
  String get auditLogNoAccessTitle => '管理者のみ';

  @override
  String get auditLogNoAccess =>
      '監査ログは、サーバーと管理しているワークスペースを対象とします。管理しているワークスペースがないため、表示する内容はありません。';

  @override
  String get auditLogSourceServer => 'サーバー';

  @override
  String get auditLogSourceWorkspace => 'ワークスペース';

  @override
  String get auditLogAddFilter => 'フィルター';

  @override
  String get auditLogFilterOptionsHint => 'フィルター…';

  @override
  String get auditLogFilterActor => '実行者';

  @override
  String get auditLogFilterSource => 'ワークスペース';

  @override
  String get auditLogFilterOutcome => '結果';

  @override
  String get auditLogFilterTime => '日時';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => '成功';

  @override
  String get auditLogOutcomeDenied => '拒否';

  @override
  String get auditLogOutcomeFailed => '失敗';

  @override
  String get auditLogTimeAtOrAfter => '以降';

  @override
  String get auditLogTimeAfter => 'より後';

  @override
  String get auditLogTimeBefore => 'より前';

  @override
  String get auditLogTimeAtOrBefore => '以前';

  @override
  String auditLogTimeChip(String operator, String time) {
    return '日時 $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 時間前';

  @override
  String get auditLogTimePresetDay => '24 時間前';

  @override
  String get auditLogTimePresetWeek => '7 日前';

  @override
  String get auditLogTimePresetMonth => '30 日前';

  @override
  String get auditLogTimeExact => '日時を指定';

  @override
  String get auditLogTimeInvalid => 'YYYY-MM-DD 形式で入力してください（HH:MM も指定できます）';

  @override
  String get auditLogTimeAdd => '追加';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo は別のリポジトリを指すようになりました';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'このパスは、$forge 上の別のリポジトリを指すようになりました。引き続き使うには再リンクしてください。';
  }

  @override
  String get repoRelink => '再リンク';

  @override
  String repoRelinked(String repo) {
    return '$repo を再リンクしました。';
  }

  @override
  String get repoCodeRepoReplaced =>
      'このパスは別のリポジトリを指すようになりました。使用するには、ワークスペース管理者が再リンクする必要があります。';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'お使いの $forge アカウントでは、このリポジトリを読めません。';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return '$forge へのアクセスを確認できませんでした。もう一度お試しください。';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed => 'お使いのフォージアカウントでは、このリポジトリを読めません。';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'フォージへのアクセスを確認できませんでした。もう一度お試しください。';

  @override
  String get repoPathHostPath =>
      'このワークスペースのストレージの外にあるフォルダーは、サーバーオーナーだけがリンクできます。';

  @override
  String get repoPathMissing => 'サーバー上のそのパスには何もありません。';

  @override
  String get repoPathDataDir => 'リポジトリはサーバーのデータフォルダーの中を指すことはできません。';

  @override
  String get repoPathWorkspaceRoot => 'リポジトリにワークスペース自身のフォルダーを指定することはできません。';

  @override
  String get repoPathOriginMismatch => 'そのフォルダーの origin は別のリポジトリです。';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return '保存しました。このリポジトリを開く前に、$forge にサインインする必要があります。';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return '保存しました。お使いの $forge アカウントではまだこのリポジトリを読めないため、表示されません。';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return '保存しました。今は $forge でのアクセスを確認できませんでした。';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo はどのワークスペースにもリンクされていません。サーバーオーナーに追加を依頼してください。';
  }

  @override
  String get reposEmptyAskOwner => 'リポジトリは、サーバーのフォルダーからサーバーオーナーが追加します。';

  @override
  String get accountEmailUnconfirmedHint =>
      'このアドレスを入力したのはあなただけです。サーバーオーナーが確認するまで、シングルサインオンは一致しません。';

  @override
  String get settingsServerPeople => 'ユーザー';

  @override
  String get settingsServerPeopleDescription =>
      'このサーバーのアカウントを持つすべての人と、そのメールアドレスが確認済みかどうかです。';

  @override
  String get serverPeopleLabel => 'アカウント';

  @override
  String get serverPeopleOwnerOnly =>
      'すべてのユーザーのアカウントを見て、メールアドレスを確認できるのはサーバーオーナーだけです。';

  @override
  String get serverPeopleEmailNotConfirmed => 'メールアドレス未確認';

  @override
  String get serverPeopleConfirmEmail => 'メールアドレスを確認';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return '$email が $name のものであることを確認しますか？シングルサインオンは、このアドレスをそのアカウントに一致させます。';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return '$email を確認しました。';
  }

  @override
  String get runSandboxUnavailableTitle => 'エージェントにはこのサーバーのサンドボックスが必要です';

  @override
  String get runSandboxUnavailable =>
      'このサーバーにはサンドボックスがないため、ここでエージェントを実行できるのはそのオーナーだけです。オーナーはサンドボックスをインストールするか、全員のサンドボックスをオフにできます。';

  @override
  String get repoPathIssueHostPath =>
      'このフォルダーはワークスペースのストレージの外にあります。このサーバーの使用を確認してください。';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'このフォルダーはワークスペースのストレージの外にあります。確認できるのはサーバーオーナーだけです。';

  @override
  String get repoPathIssueMissing =>
      'サーバー上のこのパスには、もう何もありません。このリポジトリを削除し、現在のフォルダーから追加し直してください。';

  @override
  String get repoPathIssueUnusable =>
      'このフォルダーはリポジトリとして使用できません。削除し、別のフォルダーからリポジトリを追加してください。';

  @override
  String get repoPathConfirm => '確認';

  @override
  String get repoPathConfirmAll => 'すべて確認';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のフォルダーはワークスペースのストレージの外にあります',
      one: '1 件のフォルダーはワークスペースのストレージの外にあります',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'これらのサーバーの使用を確認してください。各リポジトリは、あなたのアクセス権で再度確認されます。';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'このリポジトリのコードを見るには、$provider にサインインしてください。';
  }

  @override
  String get repoCodeSignIn => 'サインイン';

  @override
  String get ideContentSearchFailed => 'ファイル内を検索できませんでした';

  @override
  String get ideWorktreeFileUnavailable => 'このファイルは、このワークツリーでは利用できません。';

  @override
  String get ideChangesLoadFailed => '変更を読み込めませんでした';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'このパスは、$forge 上の別のリポジトリを指すようになりました。使用するには、ワークスペース管理者が再リンクする必要があります。';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'バックアップを復元できるのはサーバーオーナーだけです。ダウンロードは引き続き可能です。';

  @override
  String get terminalReadOnlyBadge => '読み取り専用';

  @override
  String get terminalReadOnlyHint =>
      'このターミナルを見ることはできます。入力、サイズ変更、停止には、この会話内のすべてのリポジトリへの書き込みアクセスが必要です。';

  @override
  String get environmentOperateNeedsWrite =>
      'この環境を見ることはできます。開始、停止、再起動には、この会話内のすべてのリポジトリへの書き込みアクセスが必要です。';

  @override
  String get environmentHostApprovalOwner => 'このサーバー上で実行されます。開始するには承認してください。';

  @override
  String get environmentHostApprovalMember =>
      'このサーバー上で実行されます。開始するには、サーバーオーナーの承認が必要です。';

  @override
  String get environmentHostApprove => '承認';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'ワークスペース管理者として承認してください。シークレットの値を表示できるのは管理者のコピーだけで、承認すると値がそのまま保存されます。';

  @override
  String get environmentHostUnapproved =>
      'サーバーオーナーがまだこの環境を承認していないため、このサーバーでは実行できません。';

  @override
  String get environmentHostUnapprovedOwner =>
      'まだこの環境を承認していません。サーバー上で実行されるため、定義を承認すると開始されます。';

  @override
  String get environmentHostApprovalReview => '確認して承認';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'このスペースを開くには、$provider にサインインしてください。';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'お使いの $forge アカウントでは、このスペースが使うリポジトリの1つを読めません。';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'お使いのフォージアカウントでは、このスペースが使うリポジトリの1つを読めません。';

  @override
  String get spaceAccessNoGrant =>
      'このスペースが使うリポジトリの1つへの読み取り権限がありません。ワークスペース管理者が付与できます。';

  @override
  String get spaceAccessFailed => 'このスペースを開けませんでした。';

  @override
  String get contextExplorerRefused => 'このセッションではコンテキストの内訳を利用できません。';

  @override
  String get repoLinkForgeRemoteRequired =>
      'リンクされたリポジトリには、オーナーとリポジトリ名の両方が必要です。';

  @override
  String get repoCodeNoReadGrant =>
      'このリポジトリへの読み取りアクセス権がありません。ワークスペースの管理者が付与できます。';

  @override
  String get repoCodeNoWriteGrant =>
      'このリポジトリは閲覧できますが、変更はできません。ワークスペースの管理者が書き込みアクセス権を付与できます。';

  @override
  String get repoCodeNoReviewGrant =>
      'このリポジトリは閲覧できますが、レビューはできません。ワークスペースの管理者がレビューアクセス権を付与できます。';

  @override
  String get rigWatchOnlyBadge => '閲覧のみ';

  @override
  String get rigWatchOnlyHint =>
      'このマシンは閲覧できます。操作、ポート転送、貼り付け、ファイルのドロップには、このスペース内のすべてのリポジトリへの書き込みアクセス権が必要です。';

  @override
  String get rigStartNeedsWrite =>
      'ここでマシンを起動するには、このスペース内のすべてのリポジトリへの書き込みアクセス権が必要です。ワークスペースの管理者が付与できます。';

  @override
  String get rigViewRefused => 'このマシンは表示できません。読み取りアクセス権のないスペースに属しています。';

  @override
  String get rigPortsWatchOnly =>
      'これらのポートを変更するには、このスペース内のすべてのリポジトリへの書き込みアクセス権が必要です。';

  @override
  String get rigHolderOnly =>
      'このマシンは特定の人のために開かれたもので、操作できるのはその本人だけです。マシンは本人のサインインを使用します。';

  @override
  String get rigHolderOnlyHint =>
      'このマシンは閲覧できます。特定の人のために開かれたマシンで、その本人のサインインを使用するため、操作、ポート転送、貼り付け、ファイルのドロップができるのは本人だけです。';

  @override
  String get refusalStorageBusy => 'サーバーのデータベースは現在混み合っています。しばらくしてから再試行してください。';

  @override
  String get refusalStorageFull =>
      'サーバーのディスクに空きがないため、何も保存できません。サーバーオーナーが空き容量を確保する必要があります。';

  @override
  String get refusalStorageDamaged =>
      'このワークスペースのデータが破損しています。サーバーオーナーがバックアップから復元する必要があります。';

  @override
  String get refusalStorageReadOnly =>
      '整合性チェックに失敗したため、サーバーオーナーがバックアップから復元するまで、このワークスペースは読み取り専用です。変更は保存できません。';

  @override
  String get refusalStorageNewerSchema =>
      'このデータは新しいバージョンのサーバーで書き込まれています。サーバーを更新してから、もう一度お試しください。';

  @override
  String get refusalStorageForeignFile =>
      'サーバーが、自身で書き込んでいないデータベースファイルを見つけました。サーバーオーナーがサーバーのデータフォルダーを確認する必要があります。';

  @override
  String get refusalWorkspaceDeleted => 'このワークスペースは削除されました。';

  @override
  String get refusalIdempotencyInProgress =>
      'このリクエストはまだ処理中です。完了を待ってから、結果を確認してください。';

  @override
  String get refusalImportMissingSource =>
      'サーバー上のそのパスにファイルがありません。何も置き換えられていません。';

  @override
  String get refusalImportDamaged => 'そのファイルは破損しているため、復元できません。何も置き換えられていません。';

  @override
  String get refusalImportChecksumMismatch =>
      'そのファイルは、バックアップに記録されたチェックサムと一致しません。変更されたか、破損している可能性があります。何も置き換えられていません。';

  @override
  String get refusalImportNewerSchema =>
      'そのファイルは新しいバージョンのサーバーで書き込まれています。復元するにはサーバーを更新してください。何も置き換えられていません。';

  @override
  String get refusalImportForeignFile =>
      'そのファイルはワークスペースのデータベースではありません。何も置き換えられていません。';

  @override
  String get refusalImportSchemaMismatch =>
      'そのファイルを、このサーバーのフォーマットに変換できませんでした。何も置き換えられていません。';

  @override
  String get refusalImportRouteConflict =>
      'そのファイルには、このサーバー上の別のワークスペースに属するリンクが含まれています。復元すると、それらを乗っ取ることになります。何も置き換えられていません。';

  @override
  String get workspaceReadOnlyBannerTitle => 'このワークスペースは読み取り専用です';

  @override
  String get workspaceReadOnlyBannerBody =>
      'データの整合性チェックに失敗したため、変更は保存できません。すべて引き続き閲覧できます。サーバーオーナーがバックアップから復元できます。';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'データの整合性チェックに失敗したため、変更は保存できません。すべて引き続き閲覧できます。バックアップから復元すると、再び編集できるようになります。';

  @override
  String get workspaceReadOnlyBannerAction => 'バックアップを開く';

  @override
  String get serverNoticesLabel => '対応が必要';

  @override
  String get serverNoticeReadOnlyStatus => '読み取り専用';

  @override
  String serverNoticeSince(String time) {
    return '$timeから';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'データベースが整合性チェックに失敗したため、読み取りのみ可能で、すべての変更を拒否します。下の一覧からバックアップで復元してください。復元するまで、最後の正常なコピーは保持されます。';

  @override
  String get serverNoticeDetails => '詳細';

  @override
  String get backupSnapshotUnverified => '未検証';

  @override
  String get backupSnapshotUnverifiedNote =>
      'このスナップショットは検証できません。完了しなかったか、チェックサムの記録に対応する前に作成されたため、インストール全体は復元できません。ただし、含まれるワークスペースのファイルは1つずつ復元できます。';

  @override
  String get backupSnapshotLastGoodCopy => '最後の正常なコピー';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      '破損したワークスペースの最後の正常なコピーを含むため保持されています。そのワークスペースが復元されるまで、クリーンアップの対象になりません。';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'これは破損したワークスペースの最後の正常なコピーです。削除すると、そのワークスペースを復元する手段が残りません。';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '権限を$count件、確認のために保留しました。このページの上部に表示されています。',
      one: '権限を1件、確認のために保留しました。このページの上部に表示されています。',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => '復元コピーから保留中';

  @override
  String get importHoldsExplainer =>
      '復元されたコピーは、それだけではこのサーバーで何も許可できません。ファイルに含まれていた権限は次のとおりです。承認するとその権限が再び付与され、却下すると削除されます。';

  @override
  String importHoldPolicyAllow(String action) {
    return 'エージェントは、人の承認なしにこの操作を行えます: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'エージェントは、人が承認すればこの操作を行えます: $action';
  }

  @override
  String importHoldCommand(String command) {
    return '$commandで始まるコマンドを実行';
  }

  @override
  String get importHoldScopeWorkspace => 'このワークスペース内のすべて';

  @override
  String importHoldScopeSpace(String space) {
    return 'スペース $space 内';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'エージェント $agent 向け';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'サンドボックスは $path を実行できます';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$personは$repoを変更できます';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$personは$repoのプルリクエストをレビューできます';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$personは$repoに対する$levelアクセス権を持ちます';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$personに$roleロールが付与されます';
  }

  @override
  String importHoldInvite(String role) {
    return '$roleロールで参加するための未使用の招待';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$roleロールで参加し、リポジトリ$count件へのレビューまたは書き込みアクセス権を持つ未使用の招待',
      one: '$roleロールで参加し、リポジトリ1件へのレビューまたは書き込みアクセス権を持つ未使用の招待',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown => 'このバージョンのアプリでは内容を説明できない権限';

  @override
  String importHoldRestoredAt(String time) {
    return '$timeに復元';
  }

  @override
  String get importHoldAccept => '承認';

  @override
  String get importHoldDismiss => '却下';

  @override
  String get importHoldAcceptTitle => 'この権限を付与しますか？';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\n承認すると、サーバー上ですぐにこの権限が付与されます。';
  }

  @override
  String get importHoldAccepted => '権限を付与しました。';

  @override
  String get importHoldNotApplied =>
      '何も付与されませんでした。対象のメンバーまたはリポジトリが、このワークスペースにもう存在しません。';

  @override
  String get mcpWorkspaceServers => 'ワークスペースのMCPサーバー';

  @override
  String get mcpWorkspaceServersDescription =>
      'このワークスペースのすべてのエージェント実行で、これらのサーバーのツールが使えます。Claude Code と内蔵ハーネスの両方で有効です。Control Center は各サーバーに接続し、そのツールを受け渡します。';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'このワークスペースのMCPサーバーを表示・変更できるのは、ワークスペースの管理者だけです。';

  @override
  String get mcpWorkspaceServersUnavailable =>
      '接続中のサーバーでは、ワークスペースのMCPサーバーは利用できません。';

  @override
  String get mcpWorkspaceServersEmpty => 'ワークスペースのMCPサーバーはまだありません';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'サーバーを追加すると、このワークスペースのすべてのエージェント実行でそのツールが使えるようになります。';

  @override
  String get mcpAddServer => 'サーバーを追加';

  @override
  String get mcpStatusAwaitingApproval => '承認待ち';

  @override
  String get mcpPublicAddressesOnly => '公開アドレスのみ';

  @override
  String get mcpApproveServer => '承認';

  @override
  String get mcpApprovalStdioOwner =>
      'このサーバーはサーバーホスト上で、サーバーのユーザーとしてコマンドを実行します。承認するまで起動しません。';

  @override
  String get mcpApprovalStdioMember =>
      'このサーバーはサーバーホスト上でコマンドを実行するため、サーバーオーナーが承認するまで起動しません。';

  @override
  String get mcpApprovalRemoteOwner =>
      'このサーバーは公開アドレスにしか接続できません。承認すると、localhost やローカルネットワークなど、ホストのプライベートネットワークにも接続できるようになります。';

  @override
  String get mcpApprovalRemoteMember =>
      'サーバーオーナーが承認するまで、このサーバーは公開アドレスにしか接続できません。';

  @override
  String get mcpServersSettingsSubtitle =>
      'Control Center 組み込みの MCP サーバーと、このワークスペースのエージェント実行がツールを受け取る MCP サーバーです。';

  @override
  String get mcpPersonalServers => 'あなたのMCPサーバー';

  @override
  String get mcpPersonalServersDescription =>
      'このサーバーはあなたにしか表示されず、このワークスペースであなたが開始したエージェント実行だけがそのツールを使えます。';

  @override
  String get mcpPersonalServersUnavailable => '接続中のサーバーでは、あなたのMCPサーバーは利用できません。';

  @override
  String get mcpPersonalServersEmpty => 'あなたのMCPサーバーはまだありません';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'サーバーを追加すると、このワークスペースであなたが開始するエージェント実行でそのツールが使えるようになります。';

  @override
  String get mcpServerEditorPersonalOwner =>
      'このワークスペースであなたが開始したエージェント実行でのみ使用されます。サーバーオーナーとして保存すると承認されます。';

  @override
  String get mcpServerEditorPersonalMember =>
      'このワークスペースであなたが開始したエージェント実行でのみ使用されます。公開アドレスにのみ接続できます。';

  @override
  String get mcpServerSignInNeeded => 'このサーバーのツールを使うにはサインインが必要です。';

  @override
  String get mcpServerSignIn => 'サインイン';

  @override
  String mcpServerSignInTitle(String name) {
    return '$nameにサインイン';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$count回です。',
    );
    return 'ブラウザに表示されたコードではありません。$_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      '時間が経ちすぎた、拒否された、または誤ったコードが多すぎました。もう一度開始して、新しいサインインページを取得してください。';

  @override
  String get mcpServerSignInStartAgain => 'もう一度開始';

  @override
  String mcpServerSignedIn(String name) {
    return '$nameにサインインしました。';
  }

  @override
  String get mcpRemoveServer => 'サーバーを削除';

  @override
  String mcpRemoveServerTitle(String name) {
    return '$name を削除しますか？';
  }

  @override
  String get mcpRemoveServerBody =>
      'エージェント実行はこのサーバーのツールを使えなくなり、保存されているシークレットの値も削除されます。';

  @override
  String mcpServerEnabledToggle(String name) {
    return '$name のオン/オフを切り替え';
  }

  @override
  String get mcpServerEditorAddTitle => 'MCPサーバーを追加';

  @override
  String mcpServerEditorEditTitle(String name) {
    return '$name を編集';
  }

  @override
  String get mcpServerNameHelper =>
      '英字、数字、ハイフン、アンダースコアが使えます。エージェントはこの名前でツールを認識します。';

  @override
  String get mcpServerNameInvalid =>
      '英字、数字、ハイフン、アンダースコアを最大24文字まで使い、先頭は英字か数字にしてください。';

  @override
  String get mcpServerNameTaken => 'この場所には、既に同じ名前のサーバーがあります。';

  @override
  String get mcpServerTransportLabel => 'トランスポート';

  @override
  String get mcpServerTransportStdio => 'コマンド';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'コマンド';

  @override
  String get mcpServerCommandRequired => '実行するコマンドを入力してください。';

  @override
  String get mcpServerArgsLabel => '引数';

  @override
  String get mcpServerArgsHelper => '1行に1つの引数を入力します。';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'ユーザー名、パスワード、#fragment を含まない http または https の URL を入力してください。';

  @override
  String get mcpServerEnvLabel => '環境変数';

  @override
  String get mcpServerHeadersLabel => 'ヘッダー';

  @override
  String get mcpServerOauthClientTitle => 'OAuth クライアント';

  @override
  String get mcpServerOauthClientDescription =>
      '事前に登録されたクライアントのみサインインを許可するサーバーの場合に限ります。空のままにすると Control Center が自動で登録します。';

  @override
  String get mcpServerOauthClientSecretStored =>
      'シークレットは保存済みです。置き換えるには新しい値を入力してください。';

  @override
  String get mcpServerOauthClientInvalid =>
      'スペースを含まないクライアントIDを入力してください。クライアントシークレットにはクライアントIDが必要です。';

  @override
  String get mcpServerRegistrationRefused =>
      'このサーバーは、事前に登録されたクライアントのみサインインを許可します。サーバーを編集して OAuth のクライアントIDを入力してください。';

  @override
  String get mcpServerSecretsDescription => '値はシークレットとして保存され、再表示されません。';

  @override
  String get mcpServerHeadersExample => '例：ベアラートークンを含む Authorization ヘッダー。';

  @override
  String get mcpServerEnvAdd => '変数を追加';

  @override
  String get mcpServerHeaderAdd => 'ヘッダーを追加';

  @override
  String get mcpServerSecretValueHint => '値';

  @override
  String get mcpServerSecretNewValueHint => '新しい値';

  @override
  String get mcpServerSecretReplace => '値を置き換え';

  @override
  String get mcpServerSecretUndo => '元に戻す';

  @override
  String get mcpServerSecretRemovedOnSave => '保存時に削除';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name は有効な変数名ではありません。英字、数字、アンダースコアを使い、数字で始めないでください。';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name は設定できません。接続が自身で管理していない有効なヘッダー名を使ってください。';
  }

  @override
  String get mcpServerTransportDropsValues => 'トランスポートを変更すると、保存されている値は削除されます。';

  @override
  String get mcpServerEnabledDescription =>
      'オフにするとサーバーは起動せず、エージェントはそのツールを認識しません。';

  @override
  String get mcpServerEditorStdioMember =>
      'サーバーホスト上で動作するため、サーバーオーナーが承認するまで起動しません。起動方法を変更すると、再度承認が必要になります。';

  @override
  String get mcpServerEditorRemoteMember =>
      'サーバーオーナーが承認するまで、公開アドレスにしか接続できません。接続方法を変更すると、再度承認が必要になります。';

  @override
  String get mcpServerEditorStdioOwner =>
      'サーバーのユーザーとしてサーバーホスト上で動作します。保存すると承認されます。';

  @override
  String get mcpServerEditorRemoteOwner => '保存すると、ホストのプライベートネットワークへの接続も承認されます。';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center はこのサーバーを保存できませんでした。設定を確認して、もう一度お試しください。';

  @override
  String get mcpServerNotFound => 'このサーバーは既に存在しません。削除された可能性があります。';

  @override
  String get scriptToolCalls => 'ツール呼び出し';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回の呼び出し',
      one: '1 回の呼び出し',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count 件実行中';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count 件成功';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count 件失敗';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count 件拒否';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count 件キャンセル';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count 件キュー待ち';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count 件スキップ';
  }

  @override
  String get scriptStepQueued => 'キュー待ち';

  @override
  String get scriptStepSkipped => 'スキップ済み';

  @override
  String get scriptGroupLoop => 'ループ';

  @override
  String get scriptGroupEach => '各要素ごと';

  @override
  String get scriptGroupParallel => '並列';

  @override
  String get scriptGroupFunction => '関数';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'さらに $count 件の呼び出しを表示',
      one: 'さらに 1 件の呼び出しを表示',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'スクリプト内に配置されていない呼び出し';

  @override
  String get scriptToolComputed => 'ツール';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject、$state';
  }

  @override
  String get scriptSourceLabel => 'スクリプト';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行',
      one: '1 行',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => '実行中';

  @override
  String get scriptStateCompleted => '完了';

  @override
  String get scriptStateFailed => '失敗';

  @override
  String get scriptStateTimedOut => '時間切れ';

  @override
  String get scriptStateCancelled => 'キャンセル済み';

  @override
  String get scriptStateMemoryExceeded => 'メモリ上限超過';

  @override
  String get scriptStateOutputExceeded => '出力量超過';

  @override
  String get scriptStateSandboxError => 'サンドボックスエラー';

  @override
  String get scriptStateRefused => '拒否';

  @override
  String get transcriptToolDenied => '拒否';

  @override
  String get transcriptStatusRunningScript => 'スクリプトを実行中…';

  @override
  String get scriptOriginLine => 'エージェントが実行中のスクリプトからのリクエスト';

  @override
  String get scriptOriginShow => 'スクリプトを表示';

  @override
  String get codeModeTitle => 'コードモード';

  @override
  String get codeModeSubtitle =>
      'エージェントは、ツールを1つずつ呼び出す代わりに、ツールを呼び出す短いスクリプトを書けます。';

  @override
  String get codeModeUnavailable => '利用不可';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'このサーバーではスクリプトを実行できないため、ここのエージェントはツールを1つずつ呼び出します。サーバーの説明: $reason';
  }

  @override
  String get codeModeNoReason => '理由は示されませんでした。';

  @override
  String get codeModeViewExecutions => 'コード実行を表示';

  @override
  String get codeModeLimitsLabel => '制限';

  @override
  String get codeModeLimitsSubtitle =>
      '1つのスクリプトが実行できる時間と範囲です。デフォルト値はほとんどのワークスペースに適しています。';

  @override
  String get codeModeLimitsDisclosure => '制限を調整';

  @override
  String get codeModeLimitsAtDefaults => 'デフォルト';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件変更済み',
      one: '1 件変更済み',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'デフォルトに戻す';

  @override
  String get codeModeLimitWallClock => 'スクリプトごとの時間';

  @override
  String get codeModeLimitWallClockHelp => '人の操作を待つ時間は含まれません。';

  @override
  String get codeModeLimitCpu => 'プロセッサ時間';

  @override
  String get codeModeLimitCpuHelp => 'スクリプト自体が計算に費やす時間です。';

  @override
  String get codeModeLimitHeap => 'メモリ';

  @override
  String get codeModeLimitHeapHelp => 'スクリプトが実行中に使用できるメモリです。';

  @override
  String get codeModeLimitNestedCalls => 'スクリプトごとのツール呼び出し数';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'この数を超えた呼び出しは拒否され、スクリプトに理由が伝えられます。';

  @override
  String get codeModeLimitInFlight => '同時呼び出し数';

  @override
  String get codeModeLimitInFlightHelp => 'スクリプトが同時に実行できる呼び出し数です。';

  @override
  String get codeModeLimitOutputTokens => 'エージェントが読む出力';

  @override
  String get codeModeLimitOutputTokensHelp =>
      '長い出力は短縮されます。残りはエージェントが必要に応じて読めます。';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'デフォルト $defaultValue。$min から $max まで。';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return '$min から $max までの整数を入力してください。';
  }

  @override
  String get codeModeSuffixSeconds => '秒';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => '回';

  @override
  String get codeModeSuffixTokens => 'トークン';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このサーバーは、すべてのワークスペースを合わせて同時に最大 $count 件のスクリプトを実行します。',
      one: 'このサーバーは、すべてのワークスペースを合わせて同時に最大 1 件のスクリプトを実行します。',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value ms';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value 秒';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes 分 $seconds 秒';
  }

  @override
  String get codeModeRefusedLimitUnknown => 'サーバーが、これらの制限のうち1つを認識できません。';

  @override
  String get codeModeRefusedLimitOutOfRange => 'これらの制限のうち1つが、サーバーで許可された範囲外です。';

  @override
  String get codeModeRefusedUnknownSetting => 'サーバーがその設定を認識できませんでした。';

  @override
  String get runsPageTitle => '実行';

  @override
  String get runsPageSubtitle =>
      'このワークスペースのすべてのエージェント実行を新しい順に表示します。実行環境、終了理由、ログを確認できます。';

  @override
  String get runsFilterSpace => 'スペース';

  @override
  String get runsFilterConversation => '会話';

  @override
  String get runsFilterRole => 'ロール';

  @override
  String runsFilterChildrenOf(String title) {
    return '$title の子会話';
  }

  @override
  String get runsFilterModel => 'モデル';

  @override
  String get runsFilterStatus => 'ステータス';

  @override
  String get runsFilterEndReason => '終了理由';

  @override
  String get runsFilterAll => 'すべて';

  @override
  String get runsFilterClear => 'フィルターをクリア';

  @override
  String get runsEmpty => '一致する実行はありません';

  @override
  String get runsEmptyDescription => 'エージェントが作業を始めると、ここに実行が表示されます。';

  @override
  String get runsLoadOlder => '古い実行を読み込む';

  @override
  String get runsAllLoaded => 'これ以上古い実行はありません';

  @override
  String runsLoadOlderFailed(String reason) {
    return '古い実行を読み込めませんでした: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return '$conversation での実行、$status、開始 $started';
  }

  @override
  String get runsDurationRunning => '実行中';

  @override
  String get runEndCompleted => '完了';

  @override
  String get runEndError => '失敗';

  @override
  String get runEndStoppedByUser => '人が停止';

  @override
  String get runEndBudget => '予算上限に到達';

  @override
  String get runEndSilence => '応答が途絶えた';

  @override
  String get runEndUsageLimit => '使用量の上限';

  @override
  String get runEndServerStopped => 'サーバーが停止';

  @override
  String get runEndArchived => '停止: 会話がアーカイブされました';

  @override
  String get runDetailBack => 'すべての実行';

  @override
  String get runDetailNotFound => 'この実行は利用できません';

  @override
  String get runDetailStarted => '開始';

  @override
  String get runDetailEnded => '終了';

  @override
  String get runDetailDuration => '所要時間';

  @override
  String get runDetailModel => 'モデル';

  @override
  String get runDetailEndReason => '終了理由';

  @override
  String get runDetailConversation => '会話';

  @override
  String get runDetailOpenConversation => '会話を開く';

  @override
  String get runDetailError => 'エラー';

  @override
  String get runDetailSummary => '概要';

  @override
  String get runDetailParent => '開始元';

  @override
  String get runDetailChildren => '開始した実行';

  @override
  String get runDetailTranscript => '文字起こし';

  @override
  String get runDetailRawLog => '生のログ';

  @override
  String get runDetailLogPath => 'ログファイル';

  @override
  String get runDetailCopyLogPath => 'ログのパスをコピー';

  @override
  String get runDetailNoLog => 'この実行はログを書き出しませんでした';

  @override
  String get runDetailLogTrimmed => '古い行はサーバーによって削除されました';

  @override
  String get runDetailLogFailed => 'ログを読み込めませんでした';

  @override
  String get runDetailRecord => '実行';

  @override
  String get agentsPanelViewLogs => 'ログを表示';

  @override
  String get observabilityRunsButton => '実行';

  @override
  String get paletteRuns => 'エージェントの実行';

  @override
  String get codeExecutionsTitle => 'コード実行';

  @override
  String get codeExecutionsSubtitle =>
      'このワークスペースでエージェントが実行したスクリプトと、それぞれが行ったすべてのツール呼び出しです。';

  @override
  String get codeExecutionsEmpty => 'ここではまだスクリプトが実行されていません。';

  @override
  String get codeExecutionsEmptyFiltered => 'これらのフィルターに一致するスクリプトはありません。';

  @override
  String get codeExecutionsStatusFilter => '結果';

  @override
  String get codeExecutionsAllOutcomes => 'すべての結果';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の結果',
      one: '1 件の結果',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => '1 回の実行のスクリプト';

  @override
  String get codeExecutionsScopeConversation => '1 件の会話のスクリプト';

  @override
  String get codeExecutionsShowAll => 'すべて表示';

  @override
  String get codeExecutionUntitled => '無題のスクリプト';

  @override
  String get codeExecutionRecord => '記録';

  @override
  String get codeExecutionBackToList => 'コード実行に戻る';

  @override
  String get codeExecutionNotFound =>
      'このコード実行はこのワークスペースにありません。実行とともに削除された可能性があります。';

  @override
  String get codeExecutionRefusedSpace =>
      'このスクリプトは、あなたが開けないスペースで実行されたため、記録は非表示のままです。';

  @override
  String get codeExecutionOpenRecord => '記録を開く';

  @override
  String get codeExecutionFactStarted => '開始';

  @override
  String get codeExecutionFactDuration => '所要時間';

  @override
  String get codeExecutionFactCalls => 'ツール呼び出し';

  @override
  String get codeExecutionFactSurface => '実行方法';

  @override
  String get codeExecutionSurfaceHarness => '組み込みエージェント';

  @override
  String get codeExecutionSurfaceMcp => '外部エージェント';

  @override
  String get codeExecutionFactCpu => 'プロセッサ時間';

  @override
  String get codeExecutionFactMemory => 'ピークメモリ';

  @override
  String get codeExecutionOpenConversation => '会話を開く';

  @override
  String get codeExecutionRunScripts => 'この実行のスクリプト';

  @override
  String get codeExecutionScript => 'スクリプト';

  @override
  String get codeExecutionConsole => 'コンソール';

  @override
  String get codeExecutionOutputTruncated => '保存できる範囲に合わせて出力を切り詰めました。';

  @override
  String get codeExecutionNoPayload => 'スクリプトと出力は保持されていません。';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ツール呼び出し $count 件',
      one: 'ツール呼び出し 1 件',
      zero: 'ツール呼び出し',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'このスクリプトはツールを呼び出しませんでした。';

  @override
  String get codeExecutionCallCompleted => '完了';

  @override
  String get codeExecutionCallFailed => '失敗';

  @override
  String get codeExecutionCallDenied => '拒否';

  @override
  String get codeExecutionCallCancelled => 'キャンセル済み';

  @override
  String get codeExecutionCallTimedOut => '時間切れ';

  @override
  String get codeExecutionCallUnknownTool => '不明なツール';

  @override
  String get codeExecutionCallInvalidArgs => '引数が無効';

  @override
  String get codeExecutionGateAllowed => '許可';

  @override
  String get codeExecutionGateApproved => '人が承認';

  @override
  String get codeExecutionGateDenied => '拒否';

  @override
  String get codeExecutionGateNotReached => '未確認';

  @override
  String codeExecutionCallWaited(String duration) {
    return '人の承認を $duration 待機';
  }

  @override
  String get codeExecutionCallArguments => '引数';

  @override
  String get codeExecutionCallResult => '結果';

  @override
  String codeExecutionCallResultSize(String size) {
    return '$size を返却';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count バイト',
      one: '1 バイト',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError => 'スクリプトがエラーを投げ、どこでも捕捉されませんでした。';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'スクリプトが $name を投げ、どこでも捕捉されませんでした。';
  }

  @override
  String get codeExecutionEndedStalled => 'スクリプトが完了しない処理を待ち続けました。';

  @override
  String get codeExecutionEndedCpu => 'スクリプトがプロセッサ時間を使い切りました。';

  @override
  String get codeExecutionEndedHeap => 'スクリプトがメモリの上限に達しました。';

  @override
  String get codeExecutionEndedOutput => 'スクリプトが許容量を超える出力を生成しました。';

  @override
  String get codeExecutionEndedDeadline => 'スクリプトが制限時間を超えました。';

  @override
  String get codeExecutionEndedCancelled => 'スクリプトは完了前にキャンセルされました。';

  @override
  String get codeExecutionEndedShutdown => 'スクリプトの実行中にサーバーがシャットダウンしました。';

  @override
  String get codeExecutionEndedServerStopped =>
      'スクリプトの実行中にサーバーが停止しました。記録はサーバーの次回起動時に閉じられます。';

  @override
  String get codeExecutionEndedInternal => 'スクリプトを実行するプログラムが内部エラーで失敗しました。';

  @override
  String get codeExecutionEndedStart => 'スクリプトを実行するプログラムを起動できませんでした。';

  @override
  String get codeExecutionEndedLockdown =>
      'スクリプトを実行するプログラムを十分に制限できなかったため、スクリプトは実行されませんでした。';

  @override
  String get codeExecutionEndedExited => 'スクリプトの完了前に、スクリプトを実行するプログラムが終了しました。';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'スクリプトを実行するプログラムが実行ルールに違反したため、停止されました。';

  @override
  String get codeExecutionEndedUnresponsive =>
      'スクリプトを実行するプログラムが応答しなくなったため、停止されました。';

  @override
  String get codeExecutionEndedHostError => 'スクリプトの実行中にサーバーでエラーが発生しました。';

  @override
  String get codeExecutionRunningNote =>
      '実行中です。ツール呼び出しは完了するとここに表示され、結果は終了時に表示されます。';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1 つのワークスペースのスクリプトが使用できるのは最大 $count 個です。',
      one: '1 つのワークスペースのスクリプトが使用できるのは最大 1 つです。',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'ゴール';

  @override
  String get wakeOriginGoalCheck => 'ゴールのチェック';

  @override
  String get wakeOriginGoalReview => 'ゴールのレビュー';

  @override
  String get wakeOriginSchedule => 'スケジュール';

  @override
  String get wakeOriginWatch => '監視';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': '親の会話からの返信',
      'other': '$agentからの返信',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => '返信';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': '親の会話からのメッセージ',
      'other': '$agentからのメッセージ',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'メッセージ';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': '親の会話からの完了した作業',
      'other': '$agentが完了した作業',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => '完了した作業';

  @override
  String get wakeOriginLimitReset => '上限のリセット';

  @override
  String get wakeOriginRecovery => '復旧';

  @override
  String get wakeOriginAssignment => '割り当て';

  @override
  String get wakeOriginPipelineStep => 'パイプラインのステップ';

  @override
  String get wakeOriginImprovementReview => '改善のレビュー';

  @override
  String get wakeKindStopped => '担当者が実行を停止したため、保留中です。';

  @override
  String get wakeKindAttempts => '配信が3回失敗しました。';

  @override
  String get wakeKindAgentDeleted => '会話はもう存在しません。';

  @override
  String get wakeKindAgentNotDispatchable => '子会話は閉じられました。';

  @override
  String get wakeKindConversationArchived => '会話はアーカイブされています。';

  @override
  String get wakeKindPersonRemoved => '代わりに動く担当者がワークスペースを離れました。';

  @override
  String get wakeKindBudgetBlocked => '予算により実行がブロックされています。';

  @override
  String get wakeKindTakeOver => '担当者がワークツリーを引き継ぎました。';

  @override
  String get wakeKindRateCapConversation => 'この会話は、起動予約から直近1時間に30回の実行を開始しました。';

  @override
  String get wakeKindRateCapWorkspace =>
      'このワークスペースは、起動予約から直近1時間に300回の実行を開始しました。';

  @override
  String get wakeKindLiveRunNoInput => 'エージェントの実行中の処理は入力を受け付けません。';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'エージェントの実行中の処理は別の設定で動いているため、この起動予約はその後に独自の実行を開始します。';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'エージェントの実行中の処理は別の担当者として動いているため、この起動予約はその後に独自の実行を開始します。';

  @override
  String get wakeKindDispatchRefused => '実行を開始できませんでした。';

  @override
  String get wakeKindSandboxUnavailable => '読み取り専用の実行に使えるサンドボックスがありません。';

  @override
  String get wakeKindReadOnlyUnavailable => 'このエージェントのバックエンドは、実行を読み取り専用に保てません。';

  @override
  String get wakeKindServerStopped => 'サーバーの再起動により実行が停止しました。';

  @override
  String get wakeKindServerRestarted => '担当者の実行中にサーバーが再起動しました。';

  @override
  String get wakeKindGuardFailed => '配信前のチェックに失敗しました。';

  @override
  String get wakeKindLimit => 'プロバイダーの利用上限がリセットされるまで待っています。';

  @override
  String get wakeKindLimitRunLive => '利用上限に達した実行が終わるのを待っています。';

  @override
  String get wakeKindWakeMissed => 'サーバーの停止中に逃しました。';

  @override
  String get wakeKindPipelineRunEnded => 'パイプラインの実行が終了しました。';

  @override
  String get wakeKindGoalEnded => 'ゴールが終了しました。';

  @override
  String get wakeKindGoalBudgetExhausted => 'ゴールが予算を使い切りました。';

  @override
  String get wakeKindGoalReviewStale => 'このレビューを依頼した後にゴールが変更されました。';

  @override
  String get wakeKindGoalPaused => 'ゴールは一時停止中です。';

  @override
  String get wakeKindGoalHeld => 'ゴールは保留中です。';

  @override
  String get wakeKindGoalStopped => 'ゴールは停止されました。';

  @override
  String get wakeKindAskSettled => 'この起動予約が回答する質問は、すでに決着しています。';

  @override
  String get wakeKindRuleEnded => 'スケジュールが終了しました。';

  @override
  String get wakeKindUnknown => 'このバージョンでは次の理由を表示できません:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '待機中の起動予約 $count件',
      one: '待機中の起動予約 1件',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return '$timeに実行予定';
  }

  @override
  String get wakeStripDueNow => 'まもなく実行';

  @override
  String get wakeStripHeld => '保留中';

  @override
  String wakeStripExpires(String time) {
    return '$timeに期限切れ';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return '試行 $attempt';
  }

  @override
  String get wakeStripCancel => '起動予約をキャンセル';

  @override
  String get wakeStripDeliverNow => '今すぐ配信';

  @override
  String get wakeStripResume => '再開';

  @override
  String get wakeStripDismiss => '破棄';

  @override
  String get wakeStripResumeAll => 'すべて再開';

  @override
  String get wakeStripResumeOnlyTheirs => 'この実行の担当者だけが再開できます。';

  @override
  String get wakeReceiptStarted => '実行を開始しました。';

  @override
  String get wakeReceiptPushed => '実行中の処理に引き渡しました。';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'まだ待機中です。$reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return '配信されませんでした。$reason';
  }

  @override
  String get wakeReceiptDuplicate => 'すでに配信済みです。';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '起動予約 $count件を再開しました。',
      one: '起動予約 1件を再開しました。',
      zero: '再開したものはありません。',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'この起動予約は別の担当者のために動きます。配信や再開ができるのはその担当者だけです。';

  @override
  String get wakeRefusalSettled => 'この起動予約はすでに決着しています。';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保留中のメッセージ $count件',
      one: '保留中のメッセージ 1件',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => '保留中のメッセージを送信';

  @override
  String get heldSteeringDelete => '保留中のメッセージを削除';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保留中のメッセージ $count件を送信しました。',
      one: '保留中のメッセージ 1件を送信しました。',
      zero: '保留中のものはありませんでした。',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': '待機中の $countString 件のためチェッカーを起動しました',
      'unnamed': '待機中の $countString 件のためこの会話のエージェントを起動しました',
      'other': '待機中の $countString 件のため$agentを起動しました',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'チェッカーを起動しました',
      'unnamed': 'この会話のエージェントを起動しました',
      'other': '$agentを起動しました',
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
      'checker': 'チェッカーへの起動予約は配信されませんでした。',
      'unnamed': 'この会話のエージェントへの起動予約は配信されませんでした。',
      'other': '$agentへの起動予約は配信されませんでした。',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'チェッカーへの起動予約は、サーバーの停止中に逃されました。',
      'unnamed': 'この会話のエージェントへの起動予約は、サーバーの停止中に逃されました。',
      'other': '$agentへの起動予約は、サーバーの停止中に逃されました。',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'この会話のエージェントのスケジュールを設定しました。',
      'other': '$agentのスケジュールを設定しました。',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'この会話のエージェントのスケジュールが終了しました。',
      'other': '$agentのスケジュールが終了しました。',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'スケジュールを開く';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'この会話のエージェントが、自分自身に残したノートです（本人の言葉）:',
      'other': '$agentが自分自身に残したノートです（本人の言葉）:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => '担当者が設定したリマインダー:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return '$providerの利用上限のため一時停止中です。上限は$timeにリセットされます。';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return '$providerの利用上限のため一時停止中です。$timeに再開します。';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return '$providerの利用上限の後に再開しました。';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return '$providerの利用上限での待機は終了しました。';
  }

  @override
  String get workFeedLimitParkResume => '再開';

  @override
  String get workFeedLimitParkCancel => 'キャンセル';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '圧縮後にこの会話のエージェントへ引き継いだ状態',
      'other': '圧縮後に$agentへ引き継いだ状態',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => '詳細を表示';

  @override
  String get workFeedHideDetails => '詳細を隠す';

  @override
  String get workFeedCommandRefused => 'サーバーがこのコマンドを拒否しました。';

  @override
  String get wakeRuleEndFired => '1回の実行を完了しました。';

  @override
  String get wakeRuleEndExpired => '終了日に達しました。';

  @override
  String get wakeRuleEndRunCap => '実行回数の上限に達しました。';

  @override
  String get wakeRuleEndCostCap => 'コスト上限に達しました。';

  @override
  String get wakeRuleEndGoalEnded => 'ゴールが終了しました。';

  @override
  String get wakeRuleEndCancelled => 'キャンセルされました。';

  @override
  String get wakeRuleEndMemberRemoved => '担当者がワークスペースを離れました。';

  @override
  String get wakeRuleEndInvalidRow => '保存された設定を読み取れませんでした。';

  @override
  String get wakeRuleRefusalIntervalTooShort => '間隔が短すぎます。より長い間隔を選んでください。';

  @override
  String get wakeRuleRefusalTooSoon => 'その時刻は近すぎます。より後の時刻を選んでください。';

  @override
  String get wakeRuleRefusalLineageEnded => 'この起動予約の連鎖は、実行回数または時間を使い切りました。';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable => 'この監視対象は読み取れません。';

  @override
  String get wakeRuleRefusalExpiryRequired => '終了日を指定してください。例: --days 3';

  @override
  String get wakeRuleRefusalLimitReached => 'この会話にはすでに上限までのスケジュールがあります。';

  @override
  String get wakeRuleRefusalInvalidWhen => '時刻を読み取れません。';

  @override
  String get wakeRuleRefusalNoteTooLong => 'ノートが長すぎます。';

  @override
  String get wakeRuleRefusalExpiryTooLong => '終了日が先すぎます。';

  @override
  String get wakeRuleRefusalLimitOutOfRange => '実行回数、日数、または予算の上限が範囲外です。';

  @override
  String get wakeRuleRefusalNextOutsideLoop => '次の時刻を自分で決められるのはループだけです。';

  @override
  String get wakeRuleRefusalWatchRefused => 'これは監視できません。';

  @override
  String get wakeRuleRefusalRuleEnded => 'そのスケジュールはすでに終了しています。';

  @override
  String get wakeRuleRefusalNotYours => 'そのスケジュールは別の担当者のものです。';

  @override
  String get workRefusalUnknown => 'サーバーがこれを拒否しました:';

  @override
  String get goalRefusalAlreadyActive => 'この会話にはすでに進行中のゴールがあります。';

  @override
  String get goalRefusalNotInReview => 'このゴールはレビュー待ちではありません。';

  @override
  String get goalRefusalEvidenceIncomplete => 'ゴールの根拠が不完全です。';

  @override
  String get goalRefusalClaimPending => '完了したという主張は、まだ確認中です。';

  @override
  String get goalRefusalNotActiveSegment => 'このゴールには実行中のセグメントがありません。';

  @override
  String get goalRefusalNotYours => 'このゴールを開始した担当者だけが実行できます。';

  @override
  String get goalRefusalNotPaused => '先にゴールを一時停止してください。';

  @override
  String get goalRefusalContractInvalid => 'ゴールの契約を読み取れません。';

  @override
  String get goalRefusalCommandInvalid => 'この /goal コマンドを読み取れません。';

  @override
  String goalCardWorking(int segment) {
    return '実行中 · セグメント $segment';
  }

  @override
  String get goalCardWaiting => '次の起動予約を待機中';

  @override
  String get goalCardVerifying => '完了したかどうかを確認中';

  @override
  String goalCardLimitUntil(String time) {
    return '利用上限で一時停止中 · $timeに再開';
  }

  @override
  String get goalCardLimit => '利用上限で一時停止中';

  @override
  String get goalCardPerson => '担当者の対応が必要です';

  @override
  String get goalCardByPerson => '担当者が一時停止しました';

  @override
  String get goalCardNeedsReview => 'レビュー待ち: 完了したと報告されていますが、確認はされていません';

  @override
  String goalCardSegments(int run, int max) {
    return 'セグメント $run / $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'セグメント $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent / $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '残り $time';
  }

  @override
  String get goalCardOverdue => '期限を過ぎています';

  @override
  String get goalCardDoneMeans => '完了の条件';

  @override
  String get goalCardChecks => 'チェック';

  @override
  String get goalCardCheckPassed => '合格';

  @override
  String goalCardCheckFailed(int code) {
    return '失敗 · 終了コード $code';
  }

  @override
  String get goalCardCheckTimedOut => '時間切れ';

  @override
  String get goalCardCheckNotRerun => '再実行なし: 変更がありません';

  @override
  String get goalCardCheckBroken => '実行できません';

  @override
  String get goalCardCheckNotRun => 'まだ実行されていません';

  @override
  String get goalCardCriterionMet => '達成';

  @override
  String get goalCardCriterionUnmet => '未達成';

  @override
  String get goalCardCriterionCannotTell => '判断できません';

  @override
  String get goalCardVerdictPass => '前回のチェック: 完了';

  @override
  String get goalCardVerdictFail => '前回のチェック: 未完了';

  @override
  String get goalCardVerdictCannotVerify => '前回のチェック: 判断できませんでした';

  @override
  String get goalCardConcerns => '懸念点';

  @override
  String goalCardVerifiedBy(String agent) {
    return '$agentが検証';
  }

  @override
  String get goalCardVerifiedBySelf => '自身で検証（別のチェッカーなし）';

  @override
  String get goalCardClosedByPerson => '合格したチェックなしに、担当者が完了として閉じました';

  @override
  String get goalCardNoMachineCheck => '機械的なチェックがありません';

  @override
  String get goalCardAddCheck => 'チェックを追加';

  @override
  String get goalCardOpen => 'ゴールを開く';

  @override
  String get goalCardApprove => '完了を承認';

  @override
  String get goalCardApproveTitle => 'このゴールを完了として閉じますか？';

  @override
  String get goalCardApproveBody =>
      'どのチェックもこれを確認していません。あなた自身の判断で閉じ、ゴールには担当者が未検証のまま閉じたことが記録されます。';

  @override
  String get goalCardApproveConfirm => '完了として閉じる';

  @override
  String get goalCardResumeNotYours => '再開や予算の引き上げは、開始した担当者だけができます。';

  @override
  String get goalHoldDetailStalled => '直近のセグメントで進捗がありません。';

  @override
  String get goalHoldDetailStalledWaiting => '進捗のないセグメントの後で待機中です。';

  @override
  String get goalHoldDetailVerificationFailed => '前回のチェックが失敗しました。';

  @override
  String get goalHoldDetailCannotVerify => 'チェッカーは、完了したかどうかを判断できませんでした。';

  @override
  String get goalHoldDetailSandboxUnavailable => 'チェックを実行するサンドボックスがありません。';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'チェッカーのエージェントが利用できません。別のチェッカーを選んでから再開してください。';

  @override
  String get goalHoldDetailCheckBroken => 'このチェックは実行できません:';

  @override
  String get goalHoldDetailWakeSkipped => 'その起動予約は配信されませんでした。';

  @override
  String get goalHoldDetailClaimPending => '完了したという主張は、チェックの結果を待っています。';

  @override
  String get goalHoldDetailUnanswered => '担当者への質問または承認リクエストに回答がありません。';

  @override
  String get goalHoldDetailLimitParks => '利用上限での一時停止が多すぎました。内容を確認してから再開してください。';

  @override
  String get goalHoldDetailInput => '会話内の回答を待っています。';

  @override
  String get slashHintGoal =>
      'チェックが完了するまでゴールに向けて作業します。フラグ: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop => 'タスクを間隔ごと、またはエージェントのペースで繰り返します';

  @override
  String get slashHintSchedule => 'タスクを後で実行します。例: in 2h, at 09:00, cron';

  @override
  String get slashHintRefine => 'この会話の作業をレビューし、改善を提案します';

  @override
  String get notifGoalCompleted => 'ゴールが完了';

  @override
  String get notifGoalFailed => 'ゴールが失敗';

  @override
  String get notifGoalCancelled => 'ゴールがキャンセル';

  @override
  String get notifGoalBudgetExhausted => 'ゴールが予算を使い切りました';

  @override
  String get notifGoalNeedsReview => 'ゴールがレビューを待っています';

  @override
  String get notifGoalNeedsPerson => 'ゴールに担当者の対応が必要です';

  @override
  String get notifGoalOnHold => 'ゴールが保留中です';

  @override
  String get notifWakeRuleEnded => 'スケジュールが終了しました';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '待機中の項目が $count件あります',
      one: '待機中の項目が 1件あります',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '改善案 $count件が提案されました',
      one: '改善案が提案されました',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld => 'パイプラインの実行が予算で保留されました';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return '$spent / $cap 使用';
  }

  @override
  String get inboxGoalNeedsReview => 'ゴールがレビューを待っています';

  @override
  String get inboxGoalNeedsPerson => 'ゴールに担当者の対応が必要です';

  @override
  String get inboxImprovementProposed => '改善案が提案されました';

  @override
  String get improvementRefusalAlreadyDecided => 'この提案にはすでに判断が下されています。';

  @override
  String get improvementRefusalCampaignRequired =>
      'この変更は、現在のスキルとの比較評価に合格していないか、測定後にスキルが変わりました。評価をもう一度実行してください。';

  @override
  String get improvementRefusalChangedSince =>
      '提案後に対象が変更されました。却下して、エージェントに提案し直させてください。';

  @override
  String get improvementRefusalTargetMissing => 'この提案が変更する対象は、もう存在しません。';

  @override
  String get improvementRefusalCampaignState => '評価は現在の状態では開始も完了もできません。';

  @override
  String get improvementRefusalReviewCooldown =>
      'この会話は最近レビューされました。後でもう一度お試しください。';

  @override
  String get improvementRefusalAdminRequired => 'この提案を判断できるのは、ワークスペースの管理者だけです。';

  @override
  String get improvementKindMemoryFact => 'メモリの事実';

  @override
  String get improvementKindPolicy => 'ポリシー';

  @override
  String get improvementKindSkillEdit => 'スキルの変更';

  @override
  String get improvementKindSkillNew => '新しいスキル';

  @override
  String get improvementScopeRepository => 'このリポジトリ';

  @override
  String get improvementScopeWorkspace => 'ワークスペース全体';

  @override
  String get improvementStatusProposed => '提案中';

  @override
  String get improvementStatusAccepted => '承認済み';

  @override
  String get improvementStatusRejected => '却下済み';

  @override
  String get improvementStatusRolledBack => 'ロールバック済み';

  @override
  String get improvementStatusExpired => '期限切れ';

  @override
  String get improvementOperationAdd => '追加';

  @override
  String get improvementOperationReplace => '置換';

  @override
  String get improvementOperationRemove => '削除';

  @override
  String scheduleTriggerOnce(String time) {
    return '1回、$time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return '$intervalごと';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'スケジュール $cron（$zone）';
  }

  @override
  String get scheduleTriggerSelfPaced => 'エージェントが選んだタイミングで、1〜60分おき';

  @override
  String get scheduleTriggerPrChecks => 'プルリクエストのチェックが終わったとき';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return '$pr のチェックが終わったとき';
  }

  @override
  String get scheduleTriggerPrReview => 'プルリクエストにレビューや返信が付いたとき';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return '$pr にレビューや返信が付いたとき';
  }

  @override
  String get scheduleTriggerPrMerged => 'プルリクエストがマージされたとき';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return '$pr がマージされたとき';
  }

  @override
  String get scheduleTriggerEnvironment => '環境のタスクが終了したとき、または準備ができたとき';

  @override
  String scheduleTriggerTicket(String id) {
    return 'チケット $id が決着したとき';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'パイプラインの実行 $id が終了したとき';
  }

  @override
  String get goalNextWaiting => '待っているものが届くと続行します。';

  @override
  String get goalNextVerifying => 'チェックとレビューが終わると、完了するか作業を続けます。';

  @override
  String get goalNextLimit => '利用上限がリセットされると再開します。';

  @override
  String get goalNextPerson => '担当者が質問または承認リクエストに回答すると続行します。';

  @override
  String get goalNextByPerson => '誰かが再開するまで一時停止のままです。';

  @override
  String get goalNextNeedsReview => '完了として承認するか、作業を続けるために再開してください。';

  @override
  String get goalNextWorking => '完了するか上限に達するまで、セグメントごとに作業を続けます。';

  @override
  String get goalContractAddCheck => 'チェックを追加';

  @override
  String goalContractChecksFull(int max) {
    return 'ゴールに設定できるチェックは最大 $max 個です。';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return 'チェック $count / $max 個';
  }

  @override
  String get goalContractCheckTaskHint => '環境のタスク名（例: test）';

  @override
  String get goalContractCheckCommandHint => 'コマンド（例: make test）';

  @override
  String get goalContractCheckWhere => '実行場所';

  @override
  String get goalContractCheckInWorktree => 'ワークツリー内';

  @override
  String get goalContractCheckInEnvironment => '環境のタスク';

  @override
  String get goalContractSecondsSuffix => '秒';

  @override
  String goalContractTimeoutRange(int max) {
    return '1〜$max秒';
  }

  @override
  String get goalContractRemoveCheck => 'チェックを削除';

  @override
  String get goalContractDoneMeans => '完了の条件';

  @override
  String get goalContractDoneMeansHelp => '各項目は、レビュー担当者が確認できる1つのことです。';

  @override
  String get goalContractCriterionHint => 'リリースノートには、マージされたすべての変更を記載する';

  @override
  String goalContractCriterionTooLong(int max) {
    return '$max文字以内で入力してください。';
  }

  @override
  String get goalContractRemoveCriterion => '条件を削除';

  @override
  String get goalContractAddCriterion => '条件を追加';

  @override
  String goalContractCriteriaFull(int max) {
    return 'ゴールに設定できる条件は最大 $max 個です。';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '条件 $count / $max 個';
  }

  @override
  String get goalContractChecks => 'チェック';

  @override
  String get goalContractChecksHelp =>
      'ゴールの完了が宣言されると、サーバーがこれらを実行します。チェックのないゴールは、レビューだけに頼ります。';

  @override
  String get goalContractBoundaries => '境界';

  @override
  String get goalContractBoundariesHint => '公開APIを変更しない';

  @override
  String get goalContractStopWhen => '停止して確認する条件';

  @override
  String get goalContractStopWhenHint => 'マイグレーションでデータが失われる場合';

  @override
  String get goalContractEditTitle => '完了の条件を編集';

  @override
  String get goalCheckerLabel => 'チェッカー';

  @override
  String get goalCheckerNone => '別のチェッカーなし';

  @override
  String get goalCheckerNoneWeaker =>
      '別のチェッカーを選ばない場合、エージェントは自身の作業をレビューします。見落としを見つけにくくなります。';

  @override
  String goalCheckerRecommend(String agent) {
    return '例: $agent。ゴールのエージェントとは別のプロバイダーのチェッカーは、同じ死角を共有しにくくなります。';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'ゴールのエージェントとは別のプロバイダーのチェッカーは、同じ死角を共有しにくくなります。';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'これまでに $spent を使用（上限 $cap）。';
  }

  @override
  String get raiseCapNewCap => '新しい上限（ドル）';

  @override
  String raiseCapMustExceed(String cap) {
    return '$cap より大きい値を入力してください。';
  }

  @override
  String get raiseCapConfirm => '上限を引き上げ';

  @override
  String goalPursuedBy(String agent) {
    return '担当: $agent';
  }

  @override
  String get goalOpenConversation => '会話を開く';

  @override
  String goalStarted(String time) {
    return '$timeに開始';
  }

  @override
  String get goalStopTitle => 'このゴールを停止しますか？';

  @override
  String get goalStopBody => 'エージェントはこのゴールの作業を完全に停止します。それまでの作業は会話に残ります。';

  @override
  String get goalRaiseBudgetTitle => '予算を引き上げて再開';

  @override
  String get goalRaiseBudgetAction => '予算を引き上げ';

  @override
  String get goalSectionNow => '現在';

  @override
  String get goalFactSegments => 'セグメント';

  @override
  String get goalFactMoney => '支出';

  @override
  String get goalFactDeadline => '期限';

  @override
  String get goalFactNoProgress => '進捗なし';

  @override
  String get goalNoDeadline => 'なし';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time、残り $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '直近 $countセグメントは進捗がありませんでした',
      one: '直近のセグメントは進捗がありませんでした',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => '目的';

  @override
  String get goalSectionContract => '完了の条件';

  @override
  String get goalContractPauseFirst => '完了の条件やチェッカーを変更するには、ゴールを一時停止してください。';

  @override
  String get goalContractEdit => '編集';

  @override
  String get goalCheckerChange => 'チェッカーを変更';

  @override
  String get goalContractNone => 'まだ何も記録されていません。エージェントが完了を判断します。';

  @override
  String get goalCheckerSelf => '別のチェッカーなし: エージェントが自身の作業を検証します。';

  @override
  String goalCheckerIs(String agent) {
    return 'チェッカー: $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'ワークツリー内、最大 $seconds 秒';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return '環境のタスク、最大 $seconds 秒';
  }

  @override
  String get goalSectionVerification => '検証';

  @override
  String get goalNotVerifiedYet => 'まだ検証されていません。エージェントはまだ完了を宣言していません。';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'ラウンド $round / $total、$time';
  }

  @override
  String get goalVerificationClaim => 'エージェントの主張';

  @override
  String get goalCheckOutputTail => '出力（最後の行）';

  @override
  String goalCheckExitCode(int code) {
    return '合格 · 終了コード $code';
  }

  @override
  String get goalVerificationReview => 'レビュー';

  @override
  String get goalVerificationNoVerdict => 'まだレビューがありません。';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'スケジュールと起動予約';

  @override
  String get goalNoSchedules => 'スケジュールも待機中の起動予約もありません。';

  @override
  String get goalPendingWakes => '待機中の起動予約';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound => 'このゴールは存在しないか、開けないスペースにあります。';

  @override
  String get scheduleStatusActive => 'アクティブ';

  @override
  String get scheduleStatusPaused => '一時停止中';

  @override
  String get scheduleStatusEnded => '終了';

  @override
  String get scheduleWhenBusySkip => 'エージェントが取り込み中の間は、実行をスキップします';

  @override
  String get scheduleWhenBusyQueue => 'エージェントが空くまで待ちます';

  @override
  String get scheduleDeliverRun => 'エージェントの実行を開始します';

  @override
  String get scheduleDeliverNotify => '通知のみ';

  @override
  String get scheduleNew => '新しいスケジュール';

  @override
  String get schedulesEmpty => 'スケジュールも監視もありません';

  @override
  String get schedulesEmptyHint =>
      'エージェントは /loop や /schedule で設定します。または、ここで作成できます。';

  @override
  String scheduleOwnedBy(String name) {
    return '担当者: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '実行 $runs回',
      one: '実行 1回',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: 'スキップ $skips回',
      one: 'スキップ 1回',
      zero: 'スキップなし',
    );
    return '$_temp0、$_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return '$timeに終了';
  }

  @override
  String scheduleHeldSince(String time) {
    return '$time から保留中です。会話が停止されました。そこにメッセージを送るか、保留中の起動予約を再開すると実行されます。';
  }

  @override
  String scheduleNextFires(String times) {
    return '次回: $times';
  }

  @override
  String get schedulesTitle => 'スケジュール';

  @override
  String get schedulesSubtitle => 'エージェントを起動するスケジュール、ループ、監視。';

  @override
  String get scheduleWhenLabel => '実行のタイミング';

  @override
  String get scheduleWhenEvery => '繰り返し、間隔ごと…';

  @override
  String get scheduleWhenCron => 'cron スケジュール';

  @override
  String get scheduleWhenOnceIn => '1回、一定時間後…';

  @override
  String get scheduleWhenOnceAt => '1回、次の指定時刻…';

  @override
  String get scheduleDurationLabel => '間隔';

  @override
  String get scheduleDurationHelp =>
      's、m、h、d を使います。例: 30m, 1h30m。繰り返しは最低60秒間隔です。';

  @override
  String get scheduleDurationInvalid => '期間として読み取れません。例: 30m, 2h';

  @override
  String get scheduleHour => '時';

  @override
  String get scheduleMinute => '分';

  @override
  String get scheduleCronLabel => 'cron（分 時 日 月 曜日）';

  @override
  String get scheduleCronInvalid => '実行される5フィールドの cron ではありません。';

  @override
  String get scheduleTimeInvalid =>
      'これから先の時刻ではありません（例: 09:00、2026-11-21T09:00Z）。';

  @override
  String scheduleDaysRange(int max) {
    return '1～$max日です。';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option はオプションではありません。';
  }

  @override
  String get scheduleLimits => '上限';

  @override
  String get schedulePresetWeekdays => '平日の09:00';

  @override
  String get schedulePresetDaily => '毎日09:00';

  @override
  String get schedulePresetHourly => '毎時ちょうど';

  @override
  String get scheduleZoneLabel => 'タイムゾーン';

  @override
  String get scheduleZoneHelp => '空欄の場合はワークスペースのゾーンを使います。';

  @override
  String get scheduleZoneInvalid => 'タイムゾーンではありません。例: Europe/Berlin';

  @override
  String get scheduleCreateTitle => '新しいスケジュール';

  @override
  String get scheduleSpaceLabel => 'スペース';

  @override
  String get scheduleSpaceHint => 'スペースを選択';

  @override
  String get scheduleConversationLabel => '会話';

  @override
  String get scheduleConversationHint => '会話を選択';

  @override
  String get scheduleNoteLabel => '各実行の開始内容';

  @override
  String get scheduleNoteHint => '夜間の変更を要約し、ブロックされているものを知らせてください。';

  @override
  String get scheduleExpiresInDays => '終了までの日数';

  @override
  String get scheduleExpiresInDaysHelp => '空欄: 30日。最大365日。';

  @override
  String get scheduleMaxRuns => '実行回数の上限';

  @override
  String scheduleMaxRunsHelp(int max) {
    return '空欄: 上限なし。最大 $max 回。';
  }

  @override
  String get scheduleCostCap => 'コスト上限（ドル）';

  @override
  String get scheduleCostCapHelp => '空欄: ワークスペースの既定値。';

  @override
  String get scheduleWhenBusyLabel => 'エージェントが取り込み中の場合';

  @override
  String get scheduleWhenBusyDefault => 'この種類の既定の動作';

  @override
  String get scheduleDeliverLabel => '実行ごと';

  @override
  String get scheduleCreate => 'スケジュールを作成';

  @override
  String get scheduleExtendTitle => 'このスケジュールを延長';

  @override
  String scheduleExtendNow(String current, String latest) {
    return '現在の終了は $current。最大で $latest まで延長できます。';
  }

  @override
  String get scheduleExtendDays => '追加する日数';

  @override
  String scheduleExtendTooLong(String latest) {
    return '終了は最大でも $latest までです。';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1〜$max回。';
  }

  @override
  String scheduleCostCapRange(String max) {
    return '1ドル以上、$max以下。';
  }

  @override
  String get scheduleExtend => '延長';

  @override
  String get scheduleRemoveTitle => 'このスケジュールを削除しますか？';

  @override
  String get scheduleDeleteTitle => 'このスケジュールを終了しますか？';

  @override
  String get scheduleRemoveBody => '一覧から消えます。その実行は会話に残ります。';

  @override
  String get scheduleDeleteBody => '完全に停止します。その実行は会話に残ります。';

  @override
  String get scheduleRemove => '削除';

  @override
  String get scheduleDelete => '終了';

  @override
  String get scheduleOwnerOnly => '再開や延長ができるのは担当者だけです。';

  @override
  String get schedulesBackToList => 'すべてのスケジュール';

  @override
  String get scheduleNoteByAgent => 'ノート（エージェントが記入）';

  @override
  String get scheduleNoteByPerson => 'ノート（担当者が記入）';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'ノート（最終編集: $name）';
  }

  @override
  String get scheduleNoNote => 'ノートはありません。';

  @override
  String get schedulePause => '一時停止';

  @override
  String get scheduleResume => '再開';

  @override
  String get scheduleOpenChainRoot => 'このチェーンの最初のスケジュールを開く';

  @override
  String get scheduleSectionFacts => '詳細';

  @override
  String get scheduleFactConversation => '場所';

  @override
  String get scheduleConversationUnknown => '閲覧できない可能性のある会話';

  @override
  String get scheduleFactOwner => '担当者';

  @override
  String get scheduleNoOwner => '担当者なし';

  @override
  String get scheduleFactNextFires => '次回の実行時刻';

  @override
  String get scheduleFactNext => '次回の実行';

  @override
  String get scheduleFactHeld => '保留中';

  @override
  String get scheduleFactLast => '前回の実行';

  @override
  String get scheduleFactRuns => '実行回数';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '実行 $count回、上限なし',
      one: '実行 1回、上限なし',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count / $max 回';
  }

  @override
  String get scheduleFactSkips => 'スキップ';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'スキップ $count回',
      one: 'スキップ 1回',
      zero: 'なし',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => '支出';

  @override
  String get scheduleFactEnds => '終了';

  @override
  String get scheduleFactWhenBusy => 'エージェントが取り込み中の場合';

  @override
  String get scheduleFactDeliver => '実行ごと';

  @override
  String get scheduleFactChain => 'チェーン';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '実行 $runs回',
      one: '実行 1回',
    );
    return 'チェーン内の残り $_temp0、終了 $time';
  }

  @override
  String get scheduleFactCreated => '作成日時';

  @override
  String get scheduleSectionHistory => '最近の起動予約と実行';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => '開始待ち';

  @override
  String get scheduleRunRunning => '実行中';

  @override
  String get scheduleRunCompleted => '完了';

  @override
  String get scheduleRunFailed => '失敗';

  @override
  String get scheduleNotFound => 'このスケジュールは存在しないか、開けないスペースにあります。';

  @override
  String get improvementCampaignTitle => '評価を実行';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: '各タスクは $repetitions回実行されます',
      one: '各タスクは1回実行されます',
    );
    return '$_temp0。現在のスキルと変更後のスキルの両方で実行され、使用量は最大 $budget で、このワークスペースに請求されます。';
  }

  @override
  String get improvementCampaignCostUnknown =>
      '評価は、設定した予算の範囲内で、コーパスを現在のスキルと変更後のスキルの両方で実行します。';

  @override
  String get improvementCampaignUnavailable => '現在、このサーバーでは評価を実行できません。';

  @override
  String get improvementCampaignCorpus => 'コーパス';

  @override
  String get improvementCampaignProvider => 'プロバイダー';

  @override
  String get improvementCampaignModel => 'モデル';

  @override
  String get improvementCampaignRepetitions => 'タスクごとの実行回数';

  @override
  String get improvementCampaignBudget => '予算（ドル）';

  @override
  String improvementCampaignRange(int max) {
    return '1〜$max。';
  }

  @override
  String get improvementCampaignStart => '評価を開始';

  @override
  String get improvementRollbackTitle => 'この変更をロールバックしますか？';

  @override
  String get improvementRollbackBody => '置き換えられた元のテキストは、誰も変更していない限り戻ります。';

  @override
  String get improvementRollback => 'ロールバック';

  @override
  String get improvementRolledBackDone => 'ロールバックしました。';

  @override
  String get improvementNeedsAdmin =>
      'この変更を判断できるのはワークスペースの管理者だけです。スキルやポリシーをワークスペース全体で変更するためです。';

  @override
  String get improvementAdminDecides =>
      '管理者として、この変更を判断できます。スキルやポリシーをワークスペース全体で変更するためです。';

  @override
  String get improvementNeedsCampaign => 'このスキル変更を承認する前に、合格する評価を実行してください。';

  @override
  String get improvementsBackToList => 'すべての改善案';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => '承認';

  @override
  String get improvementAcceptedDone => '承認しました。';

  @override
  String get improvementReject => '却下';

  @override
  String get improvementRejectedDone => '却下しました。';

  @override
  String get improvementRunEvaluation => '評価を実行';

  @override
  String get improvementSectionChange => '変更内容';

  @override
  String get improvementTarget => '対象';

  @override
  String improvementScopeLine(String scope) {
    return '適用先: $scope';
  }

  @override
  String get improvementNewText => '新しいテキスト';

  @override
  String get improvementRemovedText => '削除されるテキスト';

  @override
  String get improvementExpected => '期待される効果';

  @override
  String get improvementSectionEvidence => '根拠と判断';

  @override
  String get improvementNoEvidence => '根拠は添付されていません。';

  @override
  String get improvementEvidenceRuns => '実行';

  @override
  String get improvementEvidenceMessages => 'メッセージ';

  @override
  String improvementOpenMessage(int index) {
    return 'メッセージ $index';
  }

  @override
  String get improvementEvidenceChecks => 'チェック結果';

  @override
  String get improvementEvaluation => '評価';

  @override
  String get improvementCampaignNone => 'まだ評価されていません。';

  @override
  String get improvementCampaignRunning => '評価を実行中です。';

  @override
  String get improvementCampaignPassed =>
      '評価に合格しました。全体が実行され、変更は現在のスキル以上の数の実行で成功しました。ただし、これは改善を証明するものではありません。承認できます。';

  @override
  String get improvementCampaignFailed =>
      '評価に合格しませんでした。または、測定後にスキルが変わりました。もう一度実行するか、変更を却下してください。';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status、$name、$time';
  }

  @override
  String get improvementSomeone => '誰か';

  @override
  String improvementExpires(String time) {
    return '誰も判断しなければ、$timeに期限切れになります。';
  }

  @override
  String get improvementOpenApplied => '変更された内容を開く';

  @override
  String get improvementsTitle => '改善案';

  @override
  String get improvementsSubtitle => 'エージェントが提案した、メモリ、ノート、ポリシー、スキルへの変更。';

  @override
  String get improvementsEmpty => '提案はありません';

  @override
  String get improvementsEmptyHint =>
      'エージェントは作業をレビューした後、例えば /refine で改善を提案します。';

  @override
  String get improvementRowNeedsAdmin => '管理者が判断';

  @override
  String get improvementNotFound => 'この提案は存在しないか、開けないスペースにあります。';

  @override
  String get dispatchSettingsTitle => 'スケジュール';

  @override
  String get dispatchLimitsLabel => 'スケジュールの上限';

  @override
  String get dispatchLimitsSubtitle => 'エージェントが保持できるスケジュールと監視の数の上限、およびその既定値。';

  @override
  String dispatchLimitRange(int max) {
    return '1〜$max';
  }

  @override
  String get dispatchLimitPerConversation => '会話ごと';

  @override
  String get dispatchLimitPerConversationHelp =>
      '1 つの会話が保持できる、有効または一時停止中のスケジュールの数。';

  @override
  String get dispatchLimitPerWorkspace => 'ワークスペース内';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'ワークスペース全体で保持できる、有効または一時停止中のスケジュールの数。';

  @override
  String get dispatchLimitCostCap => '既定のコスト上限（ドル）';

  @override
  String get dispatchLimitCostCapHelp => '独自の上限を設定しないスケジュールが、全体で使える金額。';

  @override
  String get dispatchLimitZone => 'タイムゾーン';

  @override
  String get dispatchLimitZoneHelp =>
      'cron スケジュールでゾーンが指定されていない場合に使われるゾーン、および日次ダイジェストのゾーン。';

  @override
  String get dispatchUnattendedLabel => '誰も回答しない場合';

  @override
  String get dispatchUnattendedSubtitle =>
      'サーバーが開始した実行が担当者を待つ時間、および待機中の項目の日次ダイジェストを送る時刻。';

  @override
  String get dispatchUnattendedExpiry => 'リクエストの待機時間（時間）';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'この時間が過ぎると、承認は拒否扱い、質問は未回答扱いになります。自動回答に設定したゴールは、10分後に自分の質問に回答します。';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min〜$max時間';
  }

  @override
  String get dispatchDigestHour => '日次ダイジェストの時刻（時）';

  @override
  String dispatchDigestHourHelp(String zone) {
    return '上のタイムゾーン $zone での時刻。';
  }

  @override
  String get dispatchDigestHourRange => '0〜23';

  @override
  String get goalRecordCrumb => 'ゴール';

  @override
  String get goalNodeNeedsObjective => '目的を入力してください。';

  @override
  String get goalNodeContractInvalid => '契約のフィールドが上限を超えています。修正するまで保存されません。';

  @override
  String get goalNodeBudget => '予算（ドル）';

  @override
  String get goalNodeBudgetHelp => 'ゴールが使える上限額。使い切ると、ゴールは担当者の判断待ちで保留されます。';

  @override
  String goalNodeBudgetRange(int max) {
    return '必須: 0より大きく、$max以下。';
  }

  @override
  String get goalNodeMaxRuns => 'セグメントの上限';

  @override
  String get goalNodeMaxRunsHelp => '任意。ゴールが使えるセグメント（エージェントの実行）の最大数。';

  @override
  String get goalNodeDeadline => '期限（時間）';

  @override
  String get goalNodeDeadlineHelp => '任意。このステップでゴールを開始してからの時間数。';

  @override
  String goalNodeRange(int max) {
    return '1〜$max、または空欄。';
  }

  @override
  String get goalNodeContract => '契約';

  @override
  String get goalNodeContractHelp => '完了の条件: レビュー担当者が確認する項目と、合格しなければならないコマンド。';

  @override
  String get nodeConfigObjective => '目的';

  @override
  String pipelineRunGoalStep(String step) {
    return 'ステップ $step はゴールを進めています';
  }

  @override
  String get pipelineRunOpenGoal => 'ゴールを開く';

  @override
  String get pipelineRunHeldBudget => 'このパイプライン実行は保留中です: 費用上限に達しました。';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'この実行は保留中です（$reason）。';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return '$spent / $cap 使用。上限を引き上げると実行が続行します。';
  }

  @override
  String get pipelineRunRaiseCap => '上限を引き上げ';

  @override
  String get pipelineRunRaiseCapTitle => '実行の費用上限を引き上げ';

  @override
  String get pipelineRunCapRaised => '上限を引き上げました。まもなく実行が続行します。';

  @override
  String get goalLaunchChecks => 'チェック';

  @override
  String get goalLaunchChecksHelp => 'ゴールが完了する前に合格しなければならないコマンド。任意。';

  @override
  String get goalLaunchFresh => '各セグメントを新しく開始';

  @override
  String get goalLaunchFreshHelp => '各実行は会話の履歴なしで、ゴールとそのノートだけから始まります。';

  @override
  String get goalLaunchAssume => '誰も回答しない場合、自分の質問に回答する';

  @override
  String get goalLaunchAssumeHelp =>
      '10分間回答がない場合、停止条件が許せば、エージェントは自分の想定を明記して作業を続けます。';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return '$timeに、$providerの利用上限の後に再開しました。';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return '$timeにキャンセルされました。$providerの利用上限の後には再開しませんでした。';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return '$timeに期限切れ。$providerの利用上限の後、再開しないまま終わりました。';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return '$providerの利用上限の後、再開しませんでした（$time）。';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return '/$commandコマンドは拒否されました。';
  }

  @override
  String get improvementRefusalQueued => 'この会話の見直しは、すでに実行待ちです。';

  @override
  String get workRefusalWakeQueueFull =>
      'ここで待機中の起動予約が多すぎます。いくつか実行された後、もう一度お試しください。';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$personが、保留中のパイプライン実行の支出上限を $oldCap から $newCap に引き上げました。';
  }

  @override
  String get workFeedPersonUnknown => '担当者';

  @override
  String workFeedApplyIncomplete(String skill) {
    return '承認された $skill への変更は、その間にスキルが変わったため完了できませんでした。提案はロールバックされました。';
  }

  @override
  String get workFeedOpenImprovement => '改善案を開く';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '利用上限で保留されたメッセージ $count件',
      one: '利用上限で保留されたメッセージ 1件',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'これらは、実行の担当者が再開すると送信されます。リセットから7日以内に再開されない場合は、その担当者向けに保留されたままになります。';

  @override
  String get wakeKindRuleFolded => '同じ監視の後のイベントに置き換わりました。';

  @override
  String goalCardWaitingNext(String time) {
    return '自分で設定したものを待機中 · $timeまでに再確認します';
  }

  @override
  String raiseCapAtMost(String max) {
    return '$max以下で入力してください。';
  }

  @override
  String raiseCapNowAt(String cap) {
    return '上限は現在 $cap です。';
  }

  @override
  String get scheduleWakeReasonSchedule => 'スケジュール';

  @override
  String get scheduleWakeReasonWatch => '監視';

  @override
  String get scheduleWakeReasonLimitReset => '利用上限のリセット後';

  @override
  String get scheduleWakeStatePending => '待機中';

  @override
  String get scheduleWakeStateHeld => '保留中';

  @override
  String get scheduleWakeStateClaimed => '開始中';

  @override
  String get scheduleWakeStateDelivered => '配信済み';

  @override
  String get scheduleWakeStateSkipped => 'スキップ済み';

  @override
  String get scheduleWakeStateExpired => '期限切れ';

  @override
  String get scheduleWakeStateCancelled => 'キャンセル済み';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return '終了コード $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'イベント $count件',
      one: 'イベント 1件',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => '起動予約はまだありません。';

  @override
  String get scheduleWakesOlder => '古いものを表示';

  @override
  String get improvementCandidateStaged =>
      '提案されたスキルは、別のリビジョンとして保存されます。評価しても現在のスキルは変わらず、提案が承認されたときにだけスキルが変わります。';

  @override
  String goalNextWaitingFallback(String time) {
    return '待っているものが届くと続行します。何も届かない場合は、$timeに再確認します。';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      '利用上限による一時停止の間は、保留中のメッセージを手動で送信できません。';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return '利用上限による一時停止の間は、保留中のメッセージを手動で送信できません。上限は $time にリセットされます。';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return '使用上限は$timeにリセットされます。これらは、実行の担当者が再開すると送信されます。';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return '$nameから';
  }

  @override
  String get heldSteeringFromSomeoneElse => '他の人から';

  @override
  String get heldSteeringOnlyWriterSends =>
      '保留中のメッセージを送信できるのは、そのメッセージを書いた人だけです。';

  @override
  String get steeringRefusalNotYours =>
      'これらの保留中のメッセージは他の人のものです。送信できるのは、メッセージを書いた人だけです。';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: '比較実行 $pairedRuns回で',
      one: '比較実行 1回で',
    );
    return '$_temp0、変更は $candidateSolved 件、現在のスキルは $baselineSolved 件を解決しました。';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のタスクは、変更によって結果が悪化しました。',
      one: '1件のタスクは、変更によって結果が悪化しました。',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のタスクは、変更によってコストが増えました。',
      one: '1件のタスクは、変更によってコストが増えました。',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回の実行でハーネスエラーが発生しました。',
      one: '1回の実行でハーネスエラーが発生しました。',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete => '評価は最後まで実行されませんでした。';

  @override
  String workFeedLimitParkExpires(String time) {
    return '$timeに期限切れ';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$personがこの会話のエージェントのスケジュールを一時停止しました。',
      'other': '$personが$agentのスケジュールを一時停止しました。',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours => 'このゴールの完了を承認できるのは、パイプライン実行を開始した人だけです。';

  @override
  String get goalCardObjective => '目的';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent / $cap、チェーン内のすべてのスケジュールを含めて集計しています。';
  }

  @override
  String get ccLoading => '読み込み中';

  @override
  String get ccProgress => '進捗';

  @override
  String get ccBreadcrumb => 'パンくずリスト';

  @override
  String get ccDialog => 'ダイアログ';

  @override
  String get ccResize => 'サイズ変更';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label（未検証）';
  }

  @override
  String prRowSelect(String title) {
    return '$title を選択';
  }

  @override
  String get prTableSelectAll => 'すべてのプルリクエストを選択';

  @override
  String get generalSectionWakes => '起動予約';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '起動予約 $count件',
      one: '起動予約 1件',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保留 $count件',
      one: '保留 1件',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return '$origin により起動';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '指摘 $count件',
      one: '指摘 1件',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'バグ $count件',
      one: 'バグ 1件',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count件 未解決';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$actor が $status';
  }

  @override
  String get documents => 'ドキュメント';

  @override
  String get documentsRecent => '最近';

  @override
  String get documentsMine => 'マイドキュメント';

  @override
  String get documentsSharedWithMe => '共有アイテム';

  @override
  String get documentsRecentlyDeleted => '最近削除した項目';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => '新規ドキュメント';

  @override
  String get documentsNewCanvas => '新規キャンバス';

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
  String get documentsPinned => 'ピン留め';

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
  String get documentShare => '共有';

  @override
  String get documentShareMenu => '共有…';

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
  String get documentDelete => '削除';

  @override
  String get documentRestore => '復元';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => '編集';

  @override
  String get documentEditorSplit => '分割';

  @override
  String get documentEditorPreview => 'プレビュー';

  @override
  String get documentSaving => '保存中…';

  @override
  String get documentSaved => '保存済み';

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
  String get documentCanvasToolSelect => '選択';

  @override
  String get documentCanvasToolHand => '手のひら';

  @override
  String get documentCanvasToolDraw => '描画';

  @override
  String get documentCanvasToolEraser => '消しゴム';

  @override
  String get documentCanvasToolArrow => '矢印';

  @override
  String get documentCanvasToolText => 'テキスト';

  @override
  String get documentCanvasToolRectangle => '長方形';

  @override
  String get documentCanvasToolEllipse => '楕円';

  @override
  String get documentCanvasToolDiamond => 'ひし形';

  @override
  String get documentCanvasToolLine => '線';

  @override
  String get documentCanvasToolLaser => 'レーザーポインター';

  @override
  String get documentCanvasToolFill => '塗りつぶし';

  @override
  String get documentCanvasToolEmbed => '埋め込み';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name は大きすぎます。キャンバスに追加できるファイルは最大 $megabytes MB です。';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のファイルをアップロード中',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のファイルをアップロード済み',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent / $total';
  }

  @override
  String get documentCanvasUploadWaiting => '待機中';

  @override
  String get documentCanvasUploadPaused => '一時停止中';

  @override
  String get documentCanvasUploadPause => 'アップロードを一時停止';

  @override
  String get documentCanvasUploadResume => 'アップロードを再開';

  @override
  String get documentCanvasUploadCancel => 'アップロードをキャンセル';

  @override
  String get documentCanvasToolLock => '描画後もツールを維持';

  @override
  String get documentCanvasMoreTools => 'その他のツール';

  @override
  String get documentCanvasMoreActions => 'その他の操作';

  @override
  String get documentCanvasStyle => 'スタイル';

  @override
  String get documentCanvasOrder => '重ね順';

  @override
  String get documentCanvasBringToFront => '最前面へ';

  @override
  String get documentCanvasBringForward => '前面へ';

  @override
  String get documentCanvasSendBackward => '背面へ';

  @override
  String get documentCanvasSendToBack => '最背面へ';

  @override
  String get documentCanvasAlign => '整列';

  @override
  String get documentCanvasAlignLeft => '左揃え';

  @override
  String get documentCanvasAlignCenterHorizontal => '水平方向に中央揃え';

  @override
  String get documentCanvasAlignRight => '右揃え';

  @override
  String get documentCanvasAlignTop => '上揃え';

  @override
  String get documentCanvasAlignCenterVertical => '垂直方向に中央揃え';

  @override
  String get documentCanvasAlignBottom => '下揃え';

  @override
  String get documentCanvasDistributeHorizontal => '水平方向に等間隔に配置';

  @override
  String get documentCanvasDistributeVertical => '垂直方向に等間隔に配置';

  @override
  String get documentCanvasGroup => 'グループ化';

  @override
  String get documentCanvasUngroup => 'グループ解除';

  @override
  String get documentCanvasLink => 'リンク';

  @override
  String get documentCanvasLock => 'ロック';

  @override
  String get documentCanvasUnlock => 'ロック解除';

  @override
  String get documentCanvasStrokeColor => '線の色';

  @override
  String get documentCanvasBackgroundColor => '背景色';

  @override
  String get documentCanvasColorTransparent => '透明';

  @override
  String get documentCanvasOpacity => '不透明度';

  @override
  String get documentCanvasSolid => 'ソリッド';

  @override
  String get documentCanvasStrokeWidth => '線の太さ';

  @override
  String get documentCanvasWidthThin => '細';

  @override
  String get documentCanvasWidthMedium => '中';

  @override
  String get documentCanvasWidthBold => '太';

  @override
  String get documentCanvasWidthExtraBold => '極太';

  @override
  String get documentCanvasStrokeStyle => '線のスタイル';

  @override
  String get documentCanvasStrokeDashed => '破線';

  @override
  String get documentCanvasStrokeDotted => '点線';

  @override
  String get documentCanvasEdges => '角';

  @override
  String get documentCanvasSharp => '角ばった';

  @override
  String get documentCanvasRound => '丸い';

  @override
  String get documentCanvasArrowType => '矢印の種類';

  @override
  String get documentCanvasArrowSharpElbow => '角ばった直角';

  @override
  String get documentCanvasArrowheadStart => '始点の矢じり';

  @override
  String get documentCanvasArrowheadEnd => '終点の矢じり';

  @override
  String get documentCanvasArrowheadNone => 'なし';

  @override
  String get documentCanvasArrowheadBar => 'バー';

  @override
  String get documentCanvasArrowheadDot => 'ドット';

  @override
  String get documentCanvasArrowheadTriangle => '三角形';

  @override
  String get documentCanvasFont => 'フォント';

  @override
  String get documentCanvasFontNormal => '標準';

  @override
  String get documentCanvasFontCode => 'コード';

  @override
  String get documentCanvasFontSize => 'フォントサイズ';

  @override
  String get documentCanvasSizeSmall => '小';

  @override
  String get documentCanvasSizeMedium => '中';

  @override
  String get documentCanvasSizeLarge => '大';

  @override
  String get documentCanvasSizeExtraLarge => '特大';

  @override
  String get documentCanvasTextAlign => 'テキストの配置';

  @override
  String get documentCanvasTextAlignCenter => '水平方向に中央揃え';

  @override
  String get documentCanvasTextAlignMiddle => '垂直方向に中央揃え';

  @override
  String get documentCanvasLinkEdit => 'リンクを編集';

  @override
  String get documentCanvasFindHint => 'キャンバス内を検索';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$total件中$current件目';
  }

  @override
  String get documentCanvasFindNoResults => '結果なし';

  @override
  String get documentCanvasFindPrevious => '前の一致';

  @override
  String get documentCanvasFindNext => '次の一致';

  @override
  String get documentCanvasMinimap => 'ミニマップ';

  @override
  String get documentCanvasMinimapShow => 'ミニマップを表示';

  @override
  String get documentCanvasMinimapHide => 'ミニマップを非表示';

  @override
  String get documentCanvasExitZenMode => 'ZEN モードを終了';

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
  String get documentRoleOwner => 'オーナー';

  @override
  String get documentRoleEditor => '編集者';

  @override
  String get documentRoleViewer => '閲覧者';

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
      'このドキュメントは編集中に別の場所で変更されました。残すバージョンを選んでください。';

  @override
  String get documentConflictKeepMine => '自分のバージョンを残す';

  @override
  String get documentConflictLoadLatest => '最新バージョンを読み込む';

  @override
  String get documentSaveFailed => '未保存';

  @override
  String documentBlockHeading(int level) {
    return '見出し $level';
  }

  @override
  String get documentBlockCallout => 'コールアウト';

  @override
  String get documentImagesFileType => '画像';

  @override
  String get documentIconFileText => 'ドキュメント';

  @override
  String get documentIconWorkflow => 'フロー';

  @override
  String get documentIconRocket => 'ローンチ';

  @override
  String get documentIconLayers => 'アーキテクチャ';

  @override
  String get documentIconCode => 'コード';

  @override
  String get documentIconTerminal => 'ターミナル';

  @override
  String get documentIconCpu => '演算';

  @override
  String get documentIconNetwork => 'ネットワーク';

  @override
  String get documentIconBug => 'バグ';

  @override
  String get documentIconShield => 'セキュリティ';

  @override
  String get documentIconKeyRound => 'アクセスキー';

  @override
  String get documentIconCompass => 'ロードマップ';

  @override
  String get documentIconBookMarked => 'ハンドブック';

  @override
  String get documentIconNotebookText => 'メモ';

  @override
  String get documentIconLightbulb => 'アイデア';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'エージェント';

  @override
  String get documentIconTarget => 'ゴール';

  @override
  String get documentIconFlag => 'マイルストーン';

  @override
  String get documentIconFlame => '急上昇';

  @override
  String get documentIconTrophy => '達成';

  @override
  String get documentIconUsers => 'チーム';

  @override
  String get documentIconFolder => 'コレクション';

  @override
  String get documentIconGlobe => '公開';

  @override
  String get triggerEventReviewBecameStale => 'レビューが古くなりました';

  @override
  String get triggerReviewBecameStaleHelp =>
      '新しいコミットにより、進行中の PR レビューが無効になりました。';

  @override
  String get reviewSeverityCritical => '重大';

  @override
  String get reviewSeverityMajor => '高';

  @override
  String get reviewSeverityMinor => '中';

  @override
  String get reviewSeverityTrivial => '軽微';

  @override
  String get reviewSeverityInfo => '情報';

  @override
  String get reviewVerdictShip => '承認';

  @override
  String get reviewVerdictHold => '保留';

  @override
  String get reviewVerdictBlock => 'ブロック';

  @override
  String get reviewSuggestedChange => '提案された変更';

  @override
  String get reviewFilters => 'フィルター';

  @override
  String get reviewClearFilters => 'クリア';

  @override
  String get reviewFindingReply => '返信';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      '完成前に試せる機能です。各機能はオフのときに作業内容がどうなるかを示します。';

  @override
  String get settingsLabsEmptyTitle => '今試せる機能はありません';

  @override
  String get settingsLabsEmptyDescription =>
      'テスト中の機能は、専用のスイッチと一緒にここに表示されます。このバージョンの機能はすべて、すでに全員に対して有効です。';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'メンテナンス';

  @override
  String get settingsMaintenanceDescription =>
      '診断とプライバシー、バックアップ、このサーバーで動作しているビルドです。';

  @override
  String settingsChangedCount(int count) {
    return '$count 件変更';
  }

  @override
  String get settingsRestoreDeviceDefaults => 'デバイスの既定値に戻す';

  @override
  String get settingsRestoreDeviceDefaultsTitle => 'デバイスの既定値に戻しますか？';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => '既定値に戻す';

  @override
  String get settingsRestoreDeviceDefaultsNothing => 'ここのすべての設定はすでに既定値です。';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'サンドボックスは自動で選ばれた方式で再び有効になり、エージェントの実行中はコンピューターがスリープしなくなり、ログ記録は無効になります。クラッシュレポートと diff の共有は現在の設定のままです。変わるのはこのデバイスだけです。';

  @override
  String get desktopRestoreDefaultsMessage =>
      'トレイアイコンが再び表示され、ウィンドウを閉じてもアプリは動き続け、ログイン時の起動ではウィンドウが開きます。ログイン時にアプリを開くかどうかは変わりません。変わるのはこのデバイスだけです。';

  @override
  String get settingsDesktopAppOnly => 'デスクトップアプリで利用できます。';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'このコンピューターに libmpv をインストールしてからアプリを再起動すると、再生先を選べます。';

  @override
  String get settingsUpdatesComeWithSite =>
      'ブラウザーではこのサイトが配信するバージョンが実行されるため、更新はサイトが更新されたときに反映されます。';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'コンテンツのブロックは、デスクトップアプリ内蔵のリーダーで動作します。';

  @override
  String get newsfeedReaderUnavailableHere =>
      '内蔵リーダーはここでは利用できません。記事はブラウザで開きます。';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'フィルターリストを使うには、広告とトラッカーのブロックをオンにしてください。';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      '信頼するサイトを選ぶには、広告とトラッカーのブロックをオンにしてください。';

  @override
  String get notificationsOffSoundReason => 'サウンドを選ぶには、通知をオンにしてください。';

  @override
  String get notificationsOffScheduleReason => '通知が届く時間を設定するには、通知をオンにしてください。';

  @override
  String get notificationsOffEventsReason => 'どのイベントで通知するかを選ぶには、通知をオンにしてください。';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$total 件中 $muted 件をミュート中';
  }

  @override
  String get notificationsQuietHoursWindow => '時間帯';

  @override
  String get notificationsQuietHoursWindowHint => '開始と終了を24時間表記で入力します。';

  @override
  String get settingsMembersInviteAdminOnly => 'メンバーを招待できるのはワークスペースの管理者だけです。';

  @override
  String get accountPoolNeedsSecondAccount =>
      'ローテーションを設定するには、2つ目のアカウントを追加してください。';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      '方式を選ぶには、サンドボックスをオンにしてください。';

  @override
  String get settingsPreviewSampleHeading => 'レビュー可能なプルリクエスト';

  @override
  String get settingsPreviewSampleBody => '2つのエージェントが変更を終え、すべてのチェックが通過しました。';

  @override
  String get settingsPreviewSampleCaption => 'レビュアー1名の確認待ち';

  @override
  String get settingsSearchHint => '設定を検索';

  @override
  String settingsSearchNoResults(String query) {
    return '「$query」に一致する設定はありません。';
  }

  @override
  String get settingsSearchClear => '検索をクリア';

  @override
  String get scmMenuPull => 'プル';

  @override
  String get scmMenuPush => 'プッシュ';

  @override
  String get scmMenuFetch => 'フェッチ';

  @override
  String get scmMenuCommitStaged => 'ステージ済みをコミット';

  @override
  String get scmMenuCommitAll => 'すべての変更をコミット';

  @override
  String get scmMenuUndoLastCommit => '直前のコミットを取り消す';

  @override
  String get scmMenuAmend => 'amend';

  @override
  String get scmMenuAmendStaged => 'ステージ済みで amend';

  @override
  String get scmMenuAmendAll => 'すべての変更で amend';

  @override
  String get scmMenuCopyPatch => 'パッチとしてコピー';

  @override
  String get scmMenuPullPush => 'プル、プッシュ';

  @override
  String get scmMenuSync => '同期';

  @override
  String get scmMenuPullRebase => 'プル (リベース)';

  @override
  String get scmMenuFetchPrune => 'フェッチ (prune)';

  @override
  String get scmMenuBranch => 'ブランチ';

  @override
  String get scmMenuMerge => 'マージ…';

  @override
  String get scmMenuRebase => 'リベース…';

  @override
  String get scmMenuCreate => '作成…';

  @override
  String get scmMenuRename => '名前を変更…';

  @override
  String get scmMenuDelete => '削除…';

  @override
  String get scmMenuDeleteRemote => 'リモートから削除…';

  @override
  String get scmMenuStash => 'スタッシュ';

  @override
  String get scmMenuStashUntracked => 'スタッシュ (未追跡を含む)';

  @override
  String get scmMenuStashStaged => 'ステージ済みをスタッシュ';

  @override
  String get scmMenuStashApplyLatest => '最新を適用';

  @override
  String get scmMenuStashApply => '適用…';

  @override
  String get scmMenuStashPopLatest => '最新をポップ';

  @override
  String get scmMenuStashPop => 'ポップ…';

  @override
  String get scmMenuStashDrop => '削除…';

  @override
  String get scmMenuStashDropAll => 'すべて削除…';

  @override
  String get scmPickMergeBranch => 'マージするブランチを選択';

  @override
  String get scmPickRebaseBranch => 'リベース先のブランチを選択';

  @override
  String get scmRenameBranchTitle => 'ブランチの名前を変更';

  @override
  String get scmPickDeleteBranch => '削除するブランチを選択';

  @override
  String get scmPickDeleteRemoteBranch => '削除するリモートブランチを選択';

  @override
  String get scmCreateTagTitle => 'タグを作成';

  @override
  String get scmTagName => 'タグ名';

  @override
  String get scmTagMessage => 'メッセージ (任意)';

  @override
  String get scmPickDeleteTag => '削除するタグを選択';

  @override
  String get scmPickDeleteRemoteTag => 'リモートで削除するタグを選択';

  @override
  String get scmPickStashApply => '適用するスタッシュを選択';

  @override
  String get scmPickStashPop => 'ポップするスタッシュを選択';

  @override
  String get scmPickStashDrop => '削除するスタッシュを選択';

  @override
  String get scmNoStashes => 'スタッシュはありません';

  @override
  String get scmNothingToPick => '選択できる項目がありません';

  @override
  String get scmDeleteUnmergedTitle => 'マージされていないブランチを削除しますか？';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ には他のブランチにないコミットがあります。削除するとそれらは失われます。';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'リモートのブランチを削除しますか？';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ はすべての人向けにリモートから削除されます。';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'リモートのタグを削除しますか？';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ はすべての人向けにリモートから削除されます。';
  }

  @override
  String get scmDropStashTitle => 'スタッシュを削除しますか？';

  @override
  String get scmDropStashBody => 'このスタッシュの変更は失われます。';

  @override
  String get scmDropAllStashesTitle => 'すべてのスタッシュを削除しますか？';

  @override
  String get scmDropAllStashesBody => 'このチェックアウトのすべてのスタッシュの変更は失われます。';

  @override
  String get scmDrop => '削除';

  @override
  String get scmPulled => 'プルしました';

  @override
  String get scmUpToDate => 'すでに最新です';

  @override
  String get scmPullFailed => 'プルに失敗しました';

  @override
  String get scmFetched => 'フェッチしました';

  @override
  String get scmCommitUndone => '直前のコミットを取り消しました';

  @override
  String scmMerged(String ref) {
    return '⁨$ref⁩ をマージしました';
  }

  @override
  String scmRebased(String ref) {
    return '⁨$ref⁩ にリベースしました';
  }

  @override
  String scmBranchRenamed(String branch) {
    return '⁨$branch⁩ に名前を変更しました';
  }

  @override
  String scmBranchDeleted(String branch) {
    return '⁨$branch⁩ を削除しました';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'リモートの ⁨$branch⁩ を削除しました';
  }

  @override
  String scmTagCreated(String tag) {
    return 'タグ ⁨$tag⁩ を作成しました';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'タグ ⁨$tag⁩ を削除しました';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'リモートのタグ ⁨$tag⁩ を削除しました';
  }

  @override
  String get scmStashed => 'スタッシュしました';

  @override
  String get scmStashApplied => 'スタッシュを適用しました';

  @override
  String get scmStashDropped => 'スタッシュを削除しました';

  @override
  String get scmStashesDropped => 'すべてのスタッシュを削除しました';

  @override
  String get scmStashConflict => '適用時に競合しました。ファイルで解決してください。スタッシュは残しています。';

  @override
  String get scmCommitMessageNeeded => '先にコミットメッセージを入力してください';

  @override
  String get scmNoPatch => 'コピーする変更がありません';

  @override
  String get scmActionFailed => 'Git で処理できませんでした';

  @override
  String get scmRefusalNoWorktree => 'このスペースにはリポジトリのチェックアウトがありません';

  @override
  String get scmRefusalDetached => '先にブランチをチェックアウトしてください';

  @override
  String get scmRefusalInvalidName => 'その名前は使用できません';

  @override
  String get scmRefusalUnknownRef => 'それはもう存在しません';

  @override
  String get scmRefusalExists => 'その名前はすでに使われています';

  @override
  String get scmRefusalDirty => '先にコミットまたは変更の破棄をしてください';

  @override
  String get scmRefusalConflict => '競合するため、何も変更しませんでした';

  @override
  String get scmRefusalNothingToUndo => '戻れる前のコミットがありません';

  @override
  String get scmRefusalCurrentBranch => '先に別のブランチに切り替えてください';

  @override
  String get scmRefusalNotMerged => 'このブランチにはマージされていないコミットがあります';

  @override
  String get scmRefusalDefaultBranch => 'デフォルトブランチはここからは削除できません';

  @override
  String get scmRefusalStackLayer => 'このブランチはスタックの一部です';

  @override
  String get scmRefusalNothingToStash => 'スタッシュする変更がありません';

  @override
  String get scmRefusalSharedStash => 'このチェックアウトではスタッシュは利用できません';

  @override
  String get scmRefusalTooLarge => '変更が大きすぎてコピーできません';
}
