// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get welcomeTagline => 'Beldex의 탈중앙화 VPN';

  @override
  String get welcomeDescription =>
      '사용자의 트래픽은 Beldex 마스터노드를 통해 이동하므로, 사용자가 어디로 가는지 아무도 알 수 없습니다.';

  @override
  String get welcomeNext => '다음';

  @override
  String get homeConnect => '연결하다';

  @override
  String get homeAddExitNode => '종료 노드를 추가합니다';

  @override
  String get homeStatus => '상태';

  @override
  String get homeConnecting => '연결 중';

  @override
  String get homeConnected => '연결됨';

  @override
  String get homeDisconnected => '연결이 끊어졌습니다';

  @override
  String get homeUpload => '업로드';

  @override
  String get homeDownload => '다운로드';

  @override
  String get homeFetchingCountry => '매력적인 시골 풍경…';

  @override
  String get homeDisconnectingEllipsis => '연결을 해제하는 중…';

  @override
  String get homeYourLocation => '현재 위치';

  @override
  String get homeLocation => '위치';

  @override
  String get homeVpnExitServer => 'VPN 종료 서버';

  @override
  String get homeConnectButton => '연결하다';

  @override
  String get homeConnectingButton => '연결 중';

  @override
  String get homeDisconnectButton => '연결 끊기';

  @override
  String get homeDisconnectingButton => '연결 해제';

  @override
  String get homeSession => '세션';

  @override
  String get homeDownloadLabel => '다운로드';

  @override
  String get homeUploadLabel => '업로드';

  @override
  String get changeNodeTitle => '노드 변경';

  @override
  String get changeNodeBeldexNodes => '벨덱스 노드';

  @override
  String get changeNodeContributorNodes => '기여자 노드';

  @override
  String get changeNodeSwitched => '종료 노드가 성공적으로 전환되었습니다.';

  @override
  String get changeNodeSwitchTitle => '스위치 노드';

  @override
  String get changeNodeSwitchConfirm => '선택한 노드로 전환하시겠습니까?';

  @override
  String get commonOk => '확인';

  @override
  String get commonCancel => '취소';

  @override
  String get addExitNodeTitle => '종료 노드를 추가합니다';

  @override
  String get addExitNodeExitNode => '종료 노드';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => '종료 노드는 비어 있으면 안 됩니다.';

  @override
  String get addExitNodeInvalid => '유효한 종료 노드를 입력하십시오.';

  @override
  String get addExitNodeInvalidDns => '유효한 DNS를 입력하세요.';

  @override
  String get analyticsTitle => '분석';

  @override
  String get analyticsIpAddress => 'IP 주소';

  @override
  String get analyticsMyIp => '내 IP';

  @override
  String get analyticsVpnIp => 'VPN IP';

  @override
  String get analyticsDownload => '다운로드';

  @override
  String get analyticsUpload => '업로드';

  @override
  String get analyticsMinuteAgo => '1분 전';

  @override
  String get analyticsNow => '지금';

  @override
  String get analyticsLogs => '로그';

  @override
  String get analyticsClear => '분명한';

  @override
  String get analyticsCopy => '복사';

  @override
  String get analyticsCopied => '복사됨';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsGeneral => '일반적인';

  @override
  String get settingsDarkTheme => '다크 테마';

  @override
  String get settingsSplitTunneling => '분할 터널링';

  @override
  String get settingsOn => '켜짐';

  @override
  String get settingsOff => '꺼짐';

  @override
  String get splitTunnelingSearchApps => '앱 검색';

  @override
  String get splitTunnelingShowSystemApps => '시스템 앱 표시';

  @override
  String get splitTunnelingIncludedApps => '포함된 앱';

  @override
  String get splitTunnelingNoApps => '이 이름으로 된 앱을 찾을 수 없습니다!';

  @override
  String get settingsAutoConnect => '자동 연결';

  @override
  String get settingsAdBlocker => '광고 차단기';

  @override
  String get adBlockerDescription =>
      'BelNet을 통해 연결된 앱 전반에서 광고 및 알려진 추적 도메인을 차단합니다.';

  @override
  String get adBlockerDisconnectFirst => '광고 차단 기능을 켜거나 끄려면 BelNet 연결을 해제하십시오.';

  @override
  String get adBlockerChangeFailed => '광고 차단 설정을 변경할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Android 개인 DNS가 켜져 있습니다. 광고 차단을 위해 Android 설정에서 개인 DNS를 끄세요.';

  @override
  String get adBlockerDownloadingLists => '필터 목록 다운로드 중…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return '기본 내장 목록($domains) · 전체 목록은 온라인 상태일 때 다운로드 · 탭하여 다시 시도';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return '활성 · $blocked개 차단됨 · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'BelNet을 다시 연결하여 활성화하세요 · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected => 'BelNet 연결 시 적용됨 · 업데이트됨, 실패';

  @override
  String get adBlockerDisableMalwareFirst =>
      '광고 차단을 활성화하려면 악성코드 차단 기능을 비활성화하세요.';

  @override
  String get adBlockerAdsTrackers => '광고 및 추적기';

  @override
  String get settingsBlockMalware => '악성코드 차단';

  @override
  String get settingsBlockMalwareDescription =>
      'BelNet을 통해 연결된 앱에 대해 악성 및 성인 웹사이트를 차단합니다.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      '악성코드 차단 기능을 켜거나 끄려면 BelNet 연결을 해제하십시오.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      '악성코드 차단 설정을 변경하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get blockMalwareSitesLabel => '악성 및 피싱 사이트';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      '광고 차단 기능을 비활성화하여 악성코드 차단을 활성화하세요.';

  @override
  String get languageAppLanguage => '앱 언어';

  @override
  String get languageChoose => '언어를 선택하세요';

  @override
  String get languageSearchHint => '검색 언어';

  @override
  String get settingsInvitePeople => '사람들을 초대하세요';

  @override
  String get settingsReportIssue => '문제 신고하기';

  @override
  String get settingsAboutApp => '앱 소개';

  @override
  String get settingsAbout => '에 대한';

  @override
  String get aboutHeader => '벨넷 소개';

  @override
  String get aboutBody =>
      'BelNet 소개\n\nBelNet은 Beldex 네트워크 기반의 탈중앙화 VPN 서비스입니다. BelNet dVPN은 Beldex 마스터노드를 활용하여 연결을 라우팅합니다.\n\n고유한 Onion 라우팅 프로토콜을 사용하여 데이터를 암호화하고 라우팅합니다.\n\n엑시트 노드란 무엇인가요?\nBeldex 네트워크의 엑시트 노드는 IP 주소를 노출하지 않고 인터넷을 탐색할 수 있도록 도와줍니다. 또한 사용자의 지리적 위치를 숨겨줍니다.\n\nBelNet은 다양한 용도로 사용되며, 주요 용도는 다음과 같습니다.\n\n콘텐츠 차단 해제: 특정 웹사이트가 지역에서 차단될 수 있습니다. BelNet을 사용하면 이러한 웹사이트의 차단을 해제할 수 있습니다. 예를 들어, 스트리밍 플랫폼이 지역에서 제한될 수 있습니다. BelNet을 사용하면 해당 웹사이트의 차단을 해제하고 스트리밍 서비스를 결제하여 좋아하는 콘텐츠를 시청할 수 있습니다!\n\nIP 주소 및 위치 숨기기: 방문하는 웹사이트는 엑시트 노드의 IP 주소만 볼 수 있으며, 사용자의 IP 주소는 숨겨집니다. 또한 인터넷 서비스 제공업체(ISP), 이동통신사, 심지어 규제 기관에서도 사용자의 IP 주소를 확인할 수 없습니다. 온라인 활동은 완벽하게 익명으로 유지됩니다!\n\n보안: 해커와 악의적인 공격자로부터 정보를 보호받을 수 있습니다. 웹 브라우징 중 모든 데이터는 기밀로 유지되므로 악의적인 공격자가 개인 정보 및 기밀 정보를 빼돌릴 기회가 거의 없습니다.\n\n신원 보호: IP 주소를 숨겨 온라인 신원을 보호합니다. 검색 기록, 구매 내역, 금융 정보 등은 본인만 확인할 수 있습니다. 즉, 어디를 가든 쿠키, 추적기, 관련 광고에 시달리지 않아도 됩니다.\n\nBelNet은 광고를 차단하나요?\nBelNet dVPN에는 선택적 광고 차단 기능이 포함되어 있습니다. 이 기능을 켜면 BelNet을 사용하여 웹 서핑을 하는 동안 광고가 차단됩니다.\n\nBelNet은 IP 주소를 숨기므로 방문한 사이트와 제3자에게 검색 기록이 노출되지 않습니다. 광고 차단 기능이 꺼져 있어도 광고가 표시될 수 있지만, 검색 기록을 기반으로 한 광고는 아닙니다.\n\n현재 종료 노드는 어디에 있나요?\n\n현재 Beldex 재단에서 관리하는 활성 출구 노드는 세 개이며, 네덜란드(2개)와 프랑스(1개)에 위치해 있습니다.\n\n출구 노드를 설정할 수 있나요?\n네, 누구나 출구 노드를 설정할 수 있습니다. 출구 노드 설정 방법에 대한 자세한 내용은 BelNet 웹사이트를 참조하세요.\n\nBeldex 문서에서도 설정 가이드를 찾을 수 있습니다.\n\n출구 노드 기여자에게는 보상이 지급되며, 해당 노드는 BelNet 앱에 추가됩니다. 출구 노드를 BelNet 앱에 추가하려면 outreach@beldex.io로 문의하세요.\n\nMN 앱이란 무엇인가요?\nMN 앱은 BelNet에서 호스팅되는 탈중앙화 애플리케이션입니다.\n\nMN 앱은 개인 정보 보호를 최우선으로 하는 애플리케이션으로, 사용자의 개인 정보를 수집하거나 공개하지 않습니다.\n\nMN 앱은 BelNet에 연결해야만 접근할 수 있습니다.\n\n아래는 BelNet을 활성화하면 접속할 수 있는 MNApp의 예시입니다.\nhttp://explorer.bdx/\n\nBNS 이름이란 무엇인가요?\nBNS는 Beldex Name Service의 약자입니다. BNS 이름은 BelNet에서 사람이 읽을 수 있는 도메인 이름입니다. BNS는 검열이 없고, 탈중앙화되어 있으며, 중단할 수 없는 도메인 이름 서비스입니다.\n\nBNS는 다양한 용도로 사용됩니다. 예를 들어, BNS 이름을 MN 앱에 매핑하여 앱을 쉽게 읽고 검색할 수 있도록 할 수 있습니다.\n\nBeldex 팀은 BNS 이름을 BChat ID 및 지갑 주소에 매핑하여 BNS 이름을 사용하여 메시지와 BDX를 주고받을 수 있도록 하는 방안을 연구하고 있습니다.\n\nBNS 이름은 최상위 도메인인 .bdx로 끝납니다.\n\n예: yourname.bdx\n\n참고: BelNet은 오픈 소스 프로젝트인 Tor, I2P, Lokinet에서 개발한 여러 프로토콜을 사용합니다.';

  @override
  String get toastBootstrapDownloadFailed =>
      '네트워크 부트스트랩을 다운로드할 수 없습니다. 연결 상태를 확인하세요.';

  @override
  String get toastConnectFailed => '벨넷 연결을 설정할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      '종료 노드가 유효하지 않거나 연결할 수 없습니다. 기본 종료 노드로 전환합니다.';

  @override
  String get toastSwitchingDefault => '기본 종료 노드로 전환 중';

  @override
  String get toastExitUnreachableReconnecting =>
      '종료 노드에 연결할 수 없습니다. 다시 연결 중입니다...';

  @override
  String get toastUnprecedentedTraffic =>
      '종료 노드에 전례 없는 트래픽이 발생했습니다. 종료 노드를 변경하고 다시 시도하십시오.';

  @override
  String get toastExitSwitchUnverified => '종료 노드 전환을 확인할 수 없습니다.';

  @override
  String get toastNoInternet => '인터넷이 안 됩니다. Wi-Fi 또는 모바일 데이터가 켜져 있는지 확인하세요.';

  @override
  String get toastDisconnectToSelect => '새 노드를 선택하려면 현재 노드의 연결을 해제하십시오.';

  @override
  String get toastNodeAlreadySelected => '이 노드는 이미 선택되었습니다. 목록에서 다른 노드를 선택하세요.';

  @override
  String get toastDisconnectForSplitTunneling =>
      '분할 터널링 설정을 변경하려면 현재 노드의 연결을 해제하십시오.';

  @override
  String get toastPrivateDnsProvider =>
      'Android 개인 DNS가 제공업체로 설정되어 있습니다. 광고 차단 기능이 제대로 작동하려면 Android 설정에서 개인 DNS 설정을 해제하세요.';

  @override
  String get toastAdBlockerReconnect =>
      '광고 차단 기능이 켜져 있습니다. 광고 차단을 시작하려면 BelNet에 다시 연결하세요.';

  @override
  String get toastCheckingLists => '필터 목록 업데이트를 확인하는 중…';

  @override
  String get toastLogsCleared => '로그가 삭제되었습니다!';

  @override
  String get toastCopied => '클립보드에 복사되었습니다!';

  @override
  String get toastInvalidExitNode => '유효한 종료 노드를 입력하십시오.';

  @override
  String get errorNoInternetTitle => '인터넷 연결 안 됨';

  @override
  String get errorNoInternetMessage =>
      '인터넷에 연결되어 있지 않습니다. Wi-Fi 또는 모바일 데이터가 켜져 있는지 확인하세요.';

  @override
  String get errorBootstrapDownload => '네트워크 부트스트랩을 다운로드할 수 없습니다.';

  @override
  String get errorExitTunnelNotReady => '출구 터널이 준비되지 않았습니다.';

  @override
  String get errorServiceNotStarted => 'BelNet 서비스를 시작할 수 없습니다.';

  @override
  String get errorCouldNotConnect => '연결할 수 없습니다';

  @override
  String mapIpVisible(String ip) {
    return '귀하의 IP 주소 $ip가 표시됩니다.';
  }

  @override
  String get mapIpAddressVisible => '귀하의 IP 주소가 표시됩니다.';

  @override
  String get mapLocationUnavailable => '위치 정보 없음';

  @override
  String get mapUnavailable => '지도를 사용할 수 없습니다';

  @override
  String get statusFailed => '실패한';

  @override
  String get statusNotProtected => '보호되지 않음';

  @override
  String get statusExposed => '노출된';

  @override
  String get statusConnectionFailed => '연결 실패';

  @override
  String get statusSelectedNotConnected => '선택됨, 연결되지 않음';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'BelNet을 다시 연결하여 $n개 도메인을 활성화하세요.';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return '기본 내장 목록($n개 도메인) · 전체 목록은 온라인 상태일 때 다운로드 · 탭하여 다시 시도 · 마지막 업데이트 실패';
  }

  @override
  String get analyticsNoLogs => '아직 로그가 없습니다.';

  @override
  String get settingsLanguage => '언어';

  @override
  String settingsDeviceLanguage(String language) {
    return '기기 언어($language)';
  }

  @override
  String get settingsPrivacyProtection => '개인정보 및 보호';

  @override
  String settingsBlockedThisSession(String count) {
    return '이번 세션에서 $count개 차단됨';
  }

  @override
  String get settingsHops => '홉';

  @override
  String get settingsHopsLiveSeePaths => '실시간 · 마스터노드 경로 보기';

  @override
  String get settingsHopsLiveBuilding => '실시간 · 경로 생성 중';

  @override
  String get settingsHopsDescription => '트래픽이 거쳐 가는 마스터노드';

  @override
  String settingsShareMessage(String url) {
    return '안녕하세요! BelNet으로 인터넷을 비공개로 이용하고 있어요. 직접 사용해 보세요! 다운로드: $url';
  }

  @override
  String get languageUseDevice => '기기 언어 사용';

  @override
  String get languageNoMatch => '일치하는 언어가 없습니다';

  @override
  String get hopsLiveBadge => '실시간';

  @override
  String get hopsLive => '실시간';

  @override
  String get hopsSeePaths => '마스터노드 경로 보기';

  @override
  String get hopsPathsBeingBuilt => '경로 생성 중';

  @override
  String get hopsNotConnectedTitle => '연결되지 않음';

  @override
  String get hopsNotConnectedText =>
      '연결하면 트래픽이 거쳐 가는 마스터노드를 볼 수 있습니다. 경로는 연결 중과 연결된 동안 BelNet에서 실시간으로 읽어옵니다.';

  @override
  String get hopsFindingMasternodes => '마스터노드 찾는 중…';

  @override
  String get hopsReadingRoutes => '경로 읽는 중…';

  @override
  String get hopsRoutesUnavailable => '경로를 사용할 수 없음';

  @override
  String get hopsNotReported => 'BelNet이 방금 경로를 알려주지 않았습니다. 아래로 당겨 다시 시도하세요.';

  @override
  String get hopsPathsAppear => 'BelNet이 경로를 만들면 여기에 표시됩니다.';

  @override
  String get hopsTrafficUsesActive => '트래픽은 활성 경로를 사용합니다';

  @override
  String get hopsUpdatedJustNow => '방금 업데이트됨';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return '$seconds초 전 업데이트됨';
  }

  @override
  String get hopsPullToRefresh => '당겨서 새로고침';

  @override
  String get hopsPathsBuilt => '생성된 경로';

  @override
  String get hopsReady => '준비됨';

  @override
  String get hopsHopsEach => '경로당 홉 수';

  @override
  String get hopsActive => '활성';

  @override
  String get hopsStandby => '대기';

  @override
  String get hopsBuilding => '생성 중';

  @override
  String hopsPath(int index) {
    return '경로 $index';
  }

  @override
  String get hopsYourDevice => '내 기기';

  @override
  String get hopsTrafficEnters => '트래픽이 여기서 터널로 들어갑니다';

  @override
  String get hopsAddressNotReported => '주소가 보고되지 않음';

  @override
  String hopsRelay(int number) {
    return '릴레이 $number';
  }

  @override
  String get hopsExitNodeSubtitle => '종료 노드 · 트래픽이 여기서 인터넷에 도달합니다';

  @override
  String get hopsBelnetNetwork => 'BelNet 네트워크';

  @override
  String get hopsPathEndSubtitle => '경로 끝 · 출구와 서비스에 도달하는 데 사용됨';

  @override
  String get adBlockerTurnOnToDownload => '필터 목록을 다운로드하려면 광고 차단기를 켜세요.';

  @override
  String get adBlockerStatBlocked => '차단된\n광고 및 추적기';

  @override
  String get adBlockerStatDomains => '필터 목록의\n도메인';

  @override
  String get adBlockerStatDataSaved => '이번 세션에서\n절약한 데이터';

  @override
  String get adBlockerFilterLists => '필터 목록';

  @override
  String adBlockerFilterListsCount(int count) {
    return '필터 목록 ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => '업데이트 확인';

  @override
  String get adBlockerListsInfo => '목록은 한 번 다운로드되며 24시간마다 자동으로 업데이트됩니다.';

  @override
  String get adBlockerBasicListFailed =>
      '필터 목록을 다운로드할 수 없음 · 기본 목록 사용 중 · ⟳을 눌러 다시 시도';

  @override
  String get adBlockerBasicListWaiting => '필터 목록이 다운로드될 때까지 기본 목록 사용 중';

  @override
  String get adBlockerActiveProtecting => '활성 · 연결된 앱을 보호하는 중';

  @override
  String get adBlockerReconnectToApply => '활성화하려면 BelNet에 다시 연결하세요';

  @override
  String get adBlockerOnWhenConnected => '켜짐 · BelNet 연결 시 앱 보호';

  @override
  String get adBlockerSourceDownloading => '다운로드 중…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return '다운로드 중… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => '대기 중';

  @override
  String adBlockerSourceDomains(String count) {
    return '도메인 $count개';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return '$ago 업데이트됨';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => '마지막 업데이트 실패';

  @override
  String get adBlockerSourceFailed => '다운로드 실패 · 다시 시도합니다';

  @override
  String get adBlockerSourceNotDownloaded => '아직 다운로드되지 않음';

  @override
  String get timeJustNow => '방금';

  @override
  String timeMinutesAgo(int n) {
    return '$n분 전';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n시간 전';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n일 전';
  }

  @override
  String get homeProtection => '보호';

  @override
  String protectionDisconnectFirst(String feature) {
    return '$feature을(를) 켜거나 끄려면 BelNet 연결을 해제해 주세요.';
  }

  @override
  String get commonRetry => '다시 시도';

  @override
  String get exitNodeLoadFailed => '출구 노드를 불러올 수 없습니다';
}
