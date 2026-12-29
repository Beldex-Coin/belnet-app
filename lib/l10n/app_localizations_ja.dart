// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get welcomeTagline => 'Beldexによる分散型VPN';

  @override
  String get welcomeDescription =>
      'あなたのトラフィックはBeldexマスターノードを経由するため、誰もあなたの移動先を見ることはできません。';

  @override
  String get welcomeNext => '次';

  @override
  String get homeConnect => '接続する';

  @override
  String get homeAddExitNode => '出口ノードを追加する';

  @override
  String get homeStatus => '状態';

  @override
  String get homeConnecting => '接続中';

  @override
  String get homeConnected => '接続済み';

  @override
  String get homeDisconnected => '接続が切断されました';

  @override
  String get homeUpload => 'アップロード';

  @override
  String get homeDownload => 'ダウンロード';

  @override
  String get homeFetchingCountry => '国を誘い込んでいます…';

  @override
  String get homeDisconnectingEllipsis => '接続を切断しています…';

  @override
  String get homeYourLocation => '現在地';

  @override
  String get homeLocation => '位置';

  @override
  String get homeVpnExitServer => 'VPN出口サーバー';

  @override
  String get homeConnectButton => '接続する';

  @override
  String get homeConnectingButton => '接続中';

  @override
  String get homeDisconnectButton => '接続を切断する';

  @override
  String get homeDisconnectingButton => '接続を切断しています';

  @override
  String get homeSession => 'セッション';

  @override
  String get homeDownloadLabel => 'ダウンロード';

  @override
  String get homeUploadLabel => 'アップロード';

  @override
  String get changeNodeTitle => 'ノードの変更';

  @override
  String get changeNodeBeldexNodes => 'ベルデックスノード';

  @override
  String get changeNodeContributorNodes => '貢献ノード';

  @override
  String get changeNodeSwitched => '出口ノードの切り替えに成功しました';

  @override
  String get changeNodeSwitchTitle => 'スイッチノード';

  @override
  String get changeNodeSwitchConfirm => '選択したノードと切り替えますか？';

  @override
  String get commonOk => 'わかりました';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get addExitNodeTitle => '出口ノードを追加する';

  @override
  String get addExitNodeExitNode => '出口ノード';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => '出口ノードは空であってはならない';

  @override
  String get addExitNodeInvalid => '有効な出口ノードを入力してください';

  @override
  String get addExitNodeInvalidDns => '有効なDNSを入力してください';

  @override
  String get analyticsTitle => '分析';

  @override
  String get analyticsIpAddress => 'IPアドレス';

  @override
  String get analyticsMyIp => '私のIPアドレス';

  @override
  String get analyticsVpnIp => 'VPN IP';

  @override
  String get analyticsDownload => 'ダウンロード';

  @override
  String get analyticsUpload => 'アップロード';

  @override
  String get analyticsMinuteAgo => '1分前';

  @override
  String get analyticsNow => '今';

  @override
  String get analyticsLogs => 'ログ';

  @override
  String get analyticsClear => 'クリア';

  @override
  String get analyticsCopy => 'コピー';

  @override
  String get analyticsCopied => 'コピーしました';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsGeneral => '一般的な';

  @override
  String get settingsDarkTheme => 'ダークテーマ';

  @override
  String get settingsSplitTunneling => 'スプリットトンネリング';

  @override
  String get settingsOn => 'オン';

  @override
  String get settingsOff => 'オフ';

  @override
  String get splitTunnelingSearchApps => '検索アプリ';

  @override
  String get splitTunnelingShowSystemApps => 'システムアプリを表示する';

  @override
  String get splitTunnelingIncludedApps => '含まれるアプリ';

  @override
  String get splitTunnelingNoApps => 'この名前のアプリは見つかりませんでした！';

  @override
  String get settingsAutoConnect => '自動接続';

  @override
  String get settingsAdBlocker => '広告ブロッカー';

  @override
  String get adBlockerDescription =>
      'BelNet経由で接続されたアプリ全体で、広告と既知のトラッキングドメインをブロックします。';

  @override
  String get adBlockerDisconnectFirst =>
      '広告ブロッカーのオン/オフを切り替えるには、BelNetの接続を切断してください。';

  @override
  String get adBlockerChangeFailed => '広告ブロッカーの設定を変更できませんでした。もう一度お試しください。';

  @override
  String get adBlockerPrivateDnsOn =>
      'AndroidのプライベートDNSが有効になっています。広告をブロックするには、Androidの設定でこれをオフにしてください。';

  @override
  String get adBlockerDownloadingLists => 'フィルターリストをダウンロードしています…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return '基本的な組み込みリスト（$domains） · オンライン時に完全なリストをダウンロード · タップして再試行';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'アクティブ · $blocked ブロック済み · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'BelNetに再接続して、$domainsを有効化します。';
  }

  @override
  String get adBlockerAppliesWhenConnected => 'BelNetが接続されているときに適用されます。更新済み、失敗';

  @override
  String get adBlockerDisableMalwareFirst => 'マルウェア対策を無効にして広告ブロッカーを有効にする';

  @override
  String get adBlockerAdsTrackers => '広告とトラッカー';

  @override
  String get settingsBlockMalware => 'マルウェアをブロック';

  @override
  String get settingsBlockMalwareDescription =>
      'BelNet経由で接続されたアプリから、悪質なウェブサイトやアダルトサイトをブロックします。';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'マルウェア対策機能をオン/オフにするには、BelNetの接続を切断してください。';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'マルウェアブロックの設定を変更できませんでした。もう一度お試しください。';

  @override
  String get blockMalwareSitesLabel => '悪意のあるサイトとフィッシングサイト';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'マルウェアをブロックするには、広告ブロッカーを無効にしてください。';

  @override
  String get languageAppLanguage => 'アプリの言語';

  @override
  String get languageChoose => '言語を選択してください';

  @override
  String get languageSearchHint => '検索言語';

  @override
  String get settingsInvitePeople => '人々を招待する';

  @override
  String get settingsReportIssue => '問題を報告する';

  @override
  String get settingsAboutApp => 'アプリについて';

  @override
  String get settingsAbout => 'について';

  @override
  String get aboutHeader => 'ベルネットについて';

  @override
  String get aboutBody =>
      'BelNetについて\n\nBelNetは、Beldexネットワーク上に構築された分散型VPNサービスです。BelNet dVPNは、Beldexマスターノードを利用して接続をルーティングします。\n\n独自のオニオンルーティングプロトコルを使用して、データの暗号化とルーティングを行います。\n\n出口ノードとは？\n\nBeldexネットワーク上の出口ノードは、IPアドレスを公開することなくインターネットを閲覧できるようにします。また、地理的な位置情報も隠します。\n\nBelNetには様々な用途があり、主な用途は以下のとおりです。\n\nコンテンツのブロック解除：お住まいの地域では、特定のウェブサイトがブロックされている場合があります。BelNetを使用すると、これらのウェブサイトのブロックを解除できます。例えば、ストリーミングプラットフォームがお住まいの地域で制限されている場合、BelNetを使用すれば、そのウェブサイトのブロックを解除し、ストリーミングサービスの料金を支払って、お気に入りのコンテンツを視聴できます。\n\nIPアドレスと位置情報の隠蔽：アクセスするウェブサイトには、出口ノードのIPアドレスのみが表示され、あなたのIPアドレスは隠蔽されます。インターネットサービスプロバイダ（ISP）、携帯電話事業者、さらには監視の厳しい規制当局からも、あなたのIPアドレスは隠されます。あなたのオンライン活動は完全に匿名です！\n\nセキュリティ：ハッカーや悪意のある攻撃者による情報窃盗から保護されます。閲覧中はあなたのデータはすべて機密情報として扱われるため、悪意のある者があなたの個人情報や機密情報を盗み出す機会はほとんどありません。\n\nプライバシー保護：IPアドレスを隠すことで、オンライン上のプライバシーも保護されます。閲覧履歴、購入履歴、金融情報はあなた以外には公開されません。つまり、どこにいてもあなたを追いかけるクッキー、トラッカー、関連広告はもう表示されません。\n\nBelNetは広告をブロックしますか？\n\nBelNet dVPNにはオプションの広告ブロッカーが搭載されています。これをオンにすると、BelNetを使用して閲覧中に広告がブロックされます。\n\nBelNetはIPアドレスも隠蔽するため、閲覧履歴はアクセスしたサイトや第三者から保護されます。広告ブロッカーをオフにすると広告が表示される場合がありますが、閲覧履歴に基づいた広告ではありません。\n\n現在の出口ノードはどこにありますか？\n\n現在、Beldex財団が管理するアクティブな出口ノードは3つあります。オランダ（2つ）とフランス（1つ）に設置されています。\n\n出口ノードを設置できますか？\n\nはい、誰でも出口ノードを設置できます。出口ノードの設置方法に関する詳細なドキュメントは、BelNetのウェブサイトをご覧ください。\n\nBeldexのドキュメントにも設定ガイドが掲載されています。\n\n出口ノードの貢献者には報酬が支払われ、ノードはBelNetアプリに追加されます。出口ノードをBelNetアプリに追加するには、outreach@beldex.ioまでご連絡ください。\n\nMNアプリとは何ですか？\n\nMNアプリは、BelNet上でホストされている分散型アプリケーションです。\n\nMNアプリは機密性を重視したアプリケーションであり、ユーザーの個人情報を収集したり、開示したりすることはありません。\n\nMNアプリは、BelNetに接続することでのみアクセスできます。\n\n以下は、BelNetを有効にすることでアクセスできるサンプルMNAppです。\nhttp://explorer.bdx/\n\nBNS名とは？\n\nBNSはBeldex Name Serviceの略です。BNS名は、BelNet上で人間が読みやすいドメイン名です。BNSは、検閲のない、分散型で、停止不可能なドメインネームサービスです。\n\nBNSには多くの便利な機能があります。例えば、BNS名をMNAppにマッピングすることで、MNAppを簡単に読みやすく、見つけやすくすることができます。\n\nBeldexチームは、BNS名をBChat IDとウォレットアドレスにマッピングする可能性を研究しています。これにより、BNS名を使ってメッセージやBDXを送受信できるようになります。\n\nBNS名は、トップレベルドメイン「.bdx」で終わります。\n\n例：yourname.bdx\n\nクレジット：BelNetは、オープンソースプロジェクトであるTor、I2P、Lokinetによって設計された複数のプロトコルを使用しています。';

  @override
  String get toastBootstrapDownloadFailed =>
      'ネットワークブートストラップをダウンロードできませんでした - 接続を確認してください';

  @override
  String get toastConnectFailed => 'Belnetへの接続を確立できませんでした。もう一度お試しください。';

  @override
  String get toastExitInvalidSwitchingDefault =>
      '出口ノードが無効または到達不能です。デフォルトの出口ノードに切り替えます。';

  @override
  String get toastSwitchingDefault => 'デフォルトの出口ノードに切り替えます';

  @override
  String get toastExitUnreachableReconnecting => '出口ノードに到達できません。再接続します...';

  @override
  String get toastUnprecedentedTraffic =>
      '出口ノードで前例のないトラフィックが発生しました。出口ノードを変更して再試行してください。';

  @override
  String get toastExitSwitchUnverified => '出口ノードの切り替えを確認できませんでした';

  @override
  String get toastNoInternet =>
      'インターネットに接続できません。Wi-Fiまたはモバイルデータがオンになっていることを確認してください。';

  @override
  String get toastDisconnectToSelect => '新しいノードを選択するには、現在のノードを切断してください。';

  @override
  String get toastNodeAlreadySelected =>
      'このノードは既に選択されています。リストから別のノードを選択してください。';

  @override
  String get toastDisconnectForSplitTunneling =>
      'スプリットトンネルの設定を変更するには、現在のノードを切断してください。';

  @override
  String get toastPrivateDnsProvider =>
      'AndroidのプライベートDNSはプロバイダに設定されています。広告ブロックを機能させるには、Androidの設定でこれを無効にしてください。';

  @override
  String get toastAdBlockerReconnect =>
      '広告ブロッカーが有効になっています。広告ブロックを開始するには、BelNetに再接続してください。';

  @override
  String get toastCheckingLists => 'フィルターリストの更新を確認しています…';

  @override
  String get toastLogsCleared => 'ログをクリアしました！';

  @override
  String get toastCopied => 'クリップボードにコピーしました！';

  @override
  String get toastInvalidExitNode => '有効な出口ノードを入力してください';

  @override
  String get errorNoInternetTitle => 'インターネット接続がありません';

  @override
  String get errorNoInternetMessage =>
      'インターネットに接続されていません。Wi-Fiまたはモバイルデータ通信がオンになっていることを確認してください。';

  @override
  String get errorBootstrapDownload => 'ネットワークブートストラップをダウンロードできませんでした';

  @override
  String get errorExitTunnelNotReady => '出口トンネルは準備が整わなかった';

  @override
  String get errorServiceNotStarted => 'BelNetサービスを開始できませんでした';

  @override
  String get errorCouldNotConnect => '接続できませんでした';

  @override
  String mapIpVisible(String ip) {
    return 'あなたのIPアドレス$ipは表示されています';
  }

  @override
  String get mapIpAddressVisible => 'あなたのIPアドレスは公開されています';

  @override
  String get mapLocationUnavailable => '場所が利用できません';

  @override
  String get mapUnavailable => '地図は利用できません';

  @override
  String get statusFailed => '失敗した';

  @override
  String get statusNotProtected => '保護されていません';

  @override
  String get statusExposed => '露出';

  @override
  String get statusConnectionFailed => '接続に失敗しました';

  @override
  String get statusSelectedNotConnected => '選択済み、未接続';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'BelNetを再接続して$n個のドメインをアクティブ化します';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return '基本的な組み込みリスト（$n個のドメイン）· オンライン時に完全なリストをダウンロード· タップして再試行· 最終更新に失敗しました';
  }

  @override
  String get analyticsNoLogs => 'ログはまだありません';

  @override
  String get settingsLanguage => '言語';

  @override
  String settingsDeviceLanguage(String language) {
    return '端末の言語（$language）';
  }

  @override
  String get settingsPrivacyProtection => 'プライバシーと保護';

  @override
  String settingsBlockedThisSession(String count) {
    return 'このセッションで$count件ブロック';
  }

  @override
  String get settingsHops => 'ホップ';

  @override
  String get settingsHopsLiveSeePaths => 'ライブ · マスターノードの経路を表示';

  @override
  String get settingsHopsLiveBuilding => 'ライブ · 経路を構築中';

  @override
  String get settingsHopsDescription => '通信が経由するマスターノード';

  @override
  String settingsShareMessage(String url) {
    return 'BelNetを使って、プライバシーを守りながらブラウジングしています。ぜひ試してみてください！ダウンロードはこちら：$url';
  }

  @override
  String get languageUseDevice => '端末の言語を使用';

  @override
  String get languageNoMatch => '一致する言語がありません';

  @override
  String get hopsLiveBadge => 'ライブ';

  @override
  String get hopsLive => 'ライブ';

  @override
  String get hopsSeePaths => 'マスターノードの経路を表示';

  @override
  String get hopsPathsBeingBuilt => '経路を構築中';

  @override
  String get hopsNotConnectedTitle => '未接続';

  @override
  String get hopsNotConnectedText =>
      '接続すると、トラフィックが経由するマスターノードが表示されます。経路は接続中および接続後に BelNet からリアルタイムで読み取られます。';

  @override
  String get hopsFindingMasternodes => 'マスターノードを検索中…';

  @override
  String get hopsReadingRoutes => '経路を読み込み中…';

  @override
  String get hopsRoutesUnavailable => '経路は利用できません';

  @override
  String get hopsNotReported => 'BelNet は先ほど経路を報告しませんでした。下に引いてもう一度お試しください。';

  @override
  String get hopsPathsAppear => 'BelNet が経路を構築すると、ここに表示されます。';

  @override
  String get hopsTrafficUsesActive => 'トラフィックはアクティブな経路を使用';

  @override
  String get hopsUpdatedJustNow => 'たった今更新';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return '$seconds 秒前に更新';
  }

  @override
  String get hopsPullToRefresh => '引いて更新';

  @override
  String get hopsPathsBuilt => '構築済みの経路';

  @override
  String get hopsReady => '準備完了';

  @override
  String get hopsHopsEach => '経路あたりのホップ';

  @override
  String get hopsActive => 'アクティブ';

  @override
  String get hopsStandby => 'スタンバイ';

  @override
  String get hopsBuilding => '構築中';

  @override
  String hopsPath(int index) {
    return '経路 $index';
  }

  @override
  String get hopsYourDevice => 'お使いのデバイス';

  @override
  String get hopsTrafficEnters => 'トラフィックはここでトンネルに入ります';

  @override
  String get hopsAddressNotReported => 'アドレス未報告';

  @override
  String hopsRelay(int number) {
    return 'リレー $number';
  }

  @override
  String get hopsExitNodeSubtitle => '出口ノード · トラフィックはここでインターネットに到達します';

  @override
  String get hopsBelnetNetwork => 'BelNet ネットワーク';

  @override
  String get hopsPathEndSubtitle => '経路の終点 · 出口やサービスへの到達に使用';

  @override
  String get adBlockerTurnOnToDownload =>
      'フィルターリストをダウンロードするには広告ブロッカーをオンにしてください。';

  @override
  String get adBlockerStatBlocked => 'ブロックした\n広告とトラッカー';

  @override
  String get adBlockerStatDomains => 'フィルターリストの\nドメイン';

  @override
  String get adBlockerStatDataSaved => 'このセッションで\n節約したデータ';

  @override
  String get adBlockerFilterLists => 'フィルターリスト';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'フィルターリスト ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'アップデートを確認';

  @override
  String get adBlockerListsInfo => 'リストは一度ダウンロードされ、24時間ごとに自動で更新されます。';

  @override
  String get adBlockerBasicListFailed =>
      'フィルターリストをダウンロードできませんでした · 基本リストを使用中 · ⟳ をタップして再試行';

  @override
  String get adBlockerBasicListWaiting => 'フィルターリストのダウンロードまで基本リストを使用中';

  @override
  String get adBlockerActiveProtecting => 'アクティブ · 接続中のアプリを保護しています';

  @override
  String get adBlockerReconnectToApply => '有効にするには BelNet に再接続してください';

  @override
  String get adBlockerOnWhenConnected => 'オン · BelNet 接続時にアプリを保護';

  @override
  String get adBlockerSourceDownloading => 'ダウンロード中…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'ダウンロード中… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => '待機中';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count ドメイン';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return '$agoに更新';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => '前回の更新に失敗';

  @override
  String get adBlockerSourceFailed => 'ダウンロード失敗 · 再試行します';

  @override
  String get adBlockerSourceNotDownloaded => '未ダウンロード';

  @override
  String get timeJustNow => 'たった今';

  @override
  String timeMinutesAgo(int n) {
    return '$n分前';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n時間前';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n日前';
  }

  @override
  String get homeProtection => '保護';

  @override
  String protectionDisconnectFirst(String feature) {
    return '$feature をオンまたはオフにするには BelNet を切断してください。';
  }

  @override
  String get commonRetry => '再試行';

  @override
  String get exitNodeLoadFailed => '出口ノードを読み込めませんでした';
}
