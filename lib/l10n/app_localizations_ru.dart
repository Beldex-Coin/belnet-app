// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get welcomeTagline => 'Децентрализованная VPN от Beldex';

  @override
  String get welcomeDescription =>
      'Ваш трафик проходит через мастерноды Beldex, поэтому никто не сможет увидеть, куда вы направляетесь.';

  @override
  String get welcomeNext => 'Следующий';

  @override
  String get homeConnect => 'Соединять';

  @override
  String get homeAddExitNode => 'Добавить выходной узел';

  @override
  String get homeStatus => 'Статус';

  @override
  String get homeConnecting => 'Подключение';

  @override
  String get homeConnected => 'Подключено';

  @override
  String get homeDisconnected => 'Отключено';

  @override
  String get homeUpload => 'Загрузить';

  @override
  String get homeDownload => 'Скачать';

  @override
  String get homeFetchingCountry => 'Привлекательная страна…';

  @override
  String get homeDisconnectingEllipsis => 'Отключение…';

  @override
  String get homeYourLocation => 'Ваше местоположение';

  @override
  String get homeLocation => 'Расположение';

  @override
  String get homeVpnExitServer => 'VPN-сервер выхода';

  @override
  String get homeConnectButton => 'СОЕДИНЯТЬ';

  @override
  String get homeConnectingButton => 'ПОДКЛЮЧЕНИЕ';

  @override
  String get homeDisconnectButton => 'ОТКЛЮЧИТЬ';

  @override
  String get homeDisconnectingButton => 'ОТКЛЮЧЕНИЕ';

  @override
  String get homeSession => 'СЕССИЯ';

  @override
  String get homeDownloadLabel => 'СКАЧАТЬ';

  @override
  String get homeUploadLabel => 'ЗАГРУЗИТЬ';

  @override
  String get changeNodeTitle => 'Изменить узел';

  @override
  String get changeNodeBeldexNodes => 'Узлы Бельдекса';

  @override
  String get changeNodeContributorNodes => 'Узлы участников';

  @override
  String get changeNodeSwitched => 'Выходной узел успешно переключен.';

  @override
  String get changeNodeSwitchTitle => 'Узел коммутатора';

  @override
  String get changeNodeSwitchConfirm =>
      'Вы хотите переключиться на выбранный узел?';

  @override
  String get commonOk => 'ХОРОШО';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get addExitNodeTitle => 'Добавить выходной узел';

  @override
  String get addExitNodeExitNode => 'Выходной узел';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Выходной узел не должен быть пустым.';

  @override
  String get addExitNodeInvalid =>
      'Пожалуйста, введите действительный выходной узел.';

  @override
  String get addExitNodeInvalidDns =>
      'Пожалуйста, введите действительный DNS-адрес.';

  @override
  String get analyticsTitle => 'Аналитика';

  @override
  String get analyticsIpAddress => 'IP-адрес';

  @override
  String get analyticsMyIp => 'Мой IP-адрес';

  @override
  String get analyticsVpnIp => 'IP-адрес VPN';

  @override
  String get analyticsDownload => 'Скачать';

  @override
  String get analyticsUpload => 'Загрузить';

  @override
  String get analyticsMinuteAgo => 'Минуту назад';

  @override
  String get analyticsNow => 'Сейчас';

  @override
  String get analyticsLogs => 'Журналы';

  @override
  String get analyticsClear => 'Прозрачный';

  @override
  String get analyticsCopy => 'Копия';

  @override
  String get analyticsCopied => 'Скопировано';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsGeneral => 'Общий';

  @override
  String get settingsDarkTheme => 'Темная тема';

  @override
  String get settingsSplitTunneling => 'Разделение тоннелей';

  @override
  String get settingsOn => 'На';

  @override
  String get settingsOff => 'Выключенный';

  @override
  String get splitTunnelingSearchApps => 'Поиск приложений';

  @override
  String get splitTunnelingShowSystemApps => 'Показать системные приложения';

  @override
  String get splitTunnelingIncludedApps => 'Включенные приложения';

  @override
  String get splitTunnelingNoApps => 'Приложений с таким именем не найдено!';

  @override
  String get settingsAutoConnect => 'Автоматическое подключение';

  @override
  String get settingsAdBlocker => 'Блокировщик рекламы';

  @override
  String get adBlockerDescription =>
      'Блокировка рекламы и известных доменов отслеживания во всех приложениях, подключенных через BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Для включения или выключения блокировщика рекламы, пожалуйста, отключитесь от сети BelNet.';

  @override
  String get adBlockerChangeFailed =>
      'Не удалось изменить настройки блокировщика рекламы. Пожалуйста, попробуйте еще раз.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Функция «Частный DNS» в Android включена: отключите её в настройках Android, чтобы блокировать рекламу.';

  @override
  String get adBlockerDownloadingLists => 'Загрузка списков фильтров…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Базовый встроенный список ($domains) · полные списки загружаются при подключении к сети · нажмите, чтобы повторить попытку';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Активно · $blocked заблокировано · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Для активации повторно подключите BelNet · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Применяется при подключении BelNet · обновление, сбой';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Отключите блокировку вредоносных программ, чтобы включить блокировщик рекламы.';

  @override
  String get adBlockerAdsTrackers => 'реклама и трекеры';

  @override
  String get settingsBlockMalware => 'Блокировка вредоносного ПО';

  @override
  String get settingsBlockMalwareDescription =>
      'Блокировка вредоносных и сайтов для взрослых для приложений, подключенных через BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Для включения или выключения функции блокировки вредоносных программ, пожалуйста, отключите BelNet.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Не удалось изменить настройку блокировки вредоносных программ. Пожалуйста, попробуйте еще раз.';

  @override
  String get blockMalwareSitesLabel => 'вредоносные и фишинговые сайты';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Отключите блокировщик рекламы, чтобы включить блокировку вредоносных программ.';

  @override
  String get languageAppLanguage => 'Язык приложения';

  @override
  String get languageChoose => 'Выберите язык';

  @override
  String get languageSearchHint => 'Язык поиска';

  @override
  String get settingsInvitePeople => 'Пригласите людей';

  @override
  String get settingsReportIssue => 'Сообщить о проблеме';

  @override
  String get settingsAboutApp => 'О приложении';

  @override
  String get settingsAbout => 'О';

  @override
  String get aboutHeader => 'О КОМПАНИИ BELNET';

  @override
  String get aboutBody =>
      'О BelNet\n\nBelNet — это децентрализованный VPN-сервис, построенный на базе сети Beldex. BelNet dVPN использует мастерноды Beldex для маршрутизации вашего соединения.\n\nДля шифрования и маршрутизации ваших данных используется уникальный протокол луковой маршрутизации.\n\nЧто такое выходные узлы?\nВыходные узлы в сети Beldex позволяют вам просматривать интернет, не раскрывая свой IP-адрес. Они также скрывают ваше географическое местоположение.\n\nBelNet имеет несколько применений, и главными из них являются:\n\nРазблокировка контента: Некоторые веб-сайты могут быть заблокированы в вашем регионе. BelNet можно использовать для разблокировки этих веб-сайтов. Например, стриминговая платформа может быть ограничена в вашем регионе. С помощью BelNet вы можете разблокировать этот веб-сайт, оплатить стриминговый сервис и наслаждаться просмотром любимого контента!\n\nМаскировка вашего IP-адреса и местоположения: Веб-сайты, которые вы посещаете, видят только IP-адрес выходного узла, в то время как ваш IP-адрес остается скрытым. Ваша онлайн-активность также скрыта от вашего интернет-провайдера (ISP), оператора мобильной связи и даже любопытных регулирующих органов. Ваша активность в интернете остается по-настоящему анонимной!\n\nБезопасность: Вы защищены от хакеров и злоумышленников, пытающихся украсть вашу информацию. Поскольку все ваши данные остаются конфиденциальными во время просмотра веб-страниц, у злоумышленников практически нет возможности украсть вашу личную и конфиденциальную информацию.\n\nЗащита вашей личности: Маскировка вашего IP-адреса также защищает вашу личность в интернете. Ваша история просмотров, история покупок и любая финансовая информация доступны только вам. Это означает, что больше никаких файлов cookie, трекеров и релевантной рекламы, преследующей вас, где бы вы ни находились.\n\nБлокирует ли BelNet рекламу?\nBelNet dVPN включает в себя дополнительный блокировщик рекламы. При его включении он блокирует рекламу во время просмотра веб-страниц с помощью BelNet.\n\nBelNet также скрывает ваш IP-адрес, поэтому ваша история просмотров остается конфиденциальной для посещаемых вами сайтов и для третьих лиц. Если блокировщик рекламы отключен, вы все равно можете видеть рекламу, но она не будет основана на вашей истории просмотров.\n\nГде расположены текущие выходные узлы?\nВ настоящее время фонд Beldex поддерживает три активных выходных узла. Они расположены в Нидерландах (2) и Франции (1).\n\nМожно ли создать выходной узел?\nДа, любой может создать выходной узел. Полную документацию по созданию выходного узла можно найти на веб-сайте BelNet.\n\nТакже руководство по настройке можно найти в документации Beldex.\n\nУчастники, внесшие вклад в создание выходных узлов, будут вознаграждены, и их узел будет добавлен в приложение BelNet. Чтобы добавить свой выходной узел в приложение BelNet, свяжитесь с нами по адресу outreach@beldex.io.\n\nЧто такое MN-приложения?\nMN-приложения — это децентрализованные приложения, размещенные в сети BelNet.\n\nMN-приложения ориентированы на конфиденциальность и не собирают и не раскрывают никакой личной информации о пользователе.\n\nДоступ к ним возможен только при подключении к BelNet.\n\nНиже приведен пример MNApp, к которому можно получить доступ, включив BelNet:\nhttp://explorer.bdx/\n\nЧто такое имена BNS?\nBNS расшифровывается как Beldex Name Service (служба имен Beldex). Имена BNS — это удобочитаемые доменные имена в BelNet. BNS — это децентрализованная, не подверженная цензуре, неудержимая служба доменных имен.\n\nОна обладает множеством полезных функций. Например, имена BNS можно сопоставить с MN Apps, чтобы сделать их легко читаемыми и доступными.\n\nКоманда Beldex изучает возможность сопоставления имен BNS с идентификаторами BChat и адресом вашего кошелька, чтобы вы могли отправлять и получать сообщения, а также BDX, используя свое имя BNS.\n\nИмена BNS заканчиваются доменом верхнего уровня .bdx\n\nПример: yourname.bdx\n\nИспользование протоколов: BelNet использует несколько протоколов, разработанных проектами с открытым исходным кодом Tor, I2P и Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Не удалось загрузить загрузочный модуль сети — проверьте ваше соединение.';

  @override
  String get toastConnectFailed =>
      'Не удалось установить соединение с Belnet. Пожалуйста, попробуйте еще раз.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Выходной узел недействителен или недоступен. Переключение на выходной узел по умолчанию.';

  @override
  String get toastSwitchingDefault =>
      'Переключение на выходной узел по умолчанию';

  @override
  String get toastExitUnreachableReconnecting =>
      'Выходной узел недоступен, выполняется переподключение...';

  @override
  String get toastUnprecedentedTraffic =>
      'Беспрецедентный трафик на выходном узле. Пожалуйста, смените выходной узел и повторите попытку.';

  @override
  String get toastExitSwitchUnverified =>
      'Не удалось проверить переключение выходного узла.';

  @override
  String get toastNoInternet =>
      'Нет интернета. Убедитесь, что Wi-Fi/мобильные данные включены.';

  @override
  String get toastDisconnectToSelect =>
      'Пожалуйста, отключите текущий узел, чтобы выбрать новый узел.';

  @override
  String get toastNodeAlreadySelected =>
      'Этот узел уже выбран. Пожалуйста, выберите другой из списка.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Для изменения настроек раздельного туннелирования отключите текущий узел.';

  @override
  String get toastPrivateDnsProvider =>
      'В настройках Android Private DNS указан конкретный провайдер: отключите эту функцию в настройках Android, чтобы блокировка рекламы работала.';

  @override
  String get toastAdBlockerReconnect =>
      'Блокировщик рекламы включен. Переподключите BelNet, чтобы начать блокировать рекламу.';

  @override
  String get toastCheckingLists =>
      'Проверка списков фильтров на наличие обновлений…';

  @override
  String get toastLogsCleared => 'Журналы расчищены!';

  @override
  String get toastCopied => 'Скопировано в буфер обмена!';

  @override
  String get toastInvalidExitNode =>
      'Пожалуйста, введите действительный выходной узел.';

  @override
  String get errorNoInternetTitle => 'Нет подключения к интернету';

  @override
  String get errorNoInternetMessage =>
      'У вас нет подключения к интернету. Убедитесь, что Wi-Fi/мобильные данные включены.';

  @override
  String get errorBootstrapDownload =>
      'Не удалось загрузить загрузочный файл сети.';

  @override
  String get errorExitTunnelNotReady => 'Выездной тоннель не был готов.';

  @override
  String get errorServiceNotStarted => 'Не удалось запустить службу BelNet.';

  @override
  String get errorCouldNotConnect => 'Не удалось подключиться.';

  @override
  String mapIpVisible(String ip) {
    return 'Ваш IP-адрес $ip виден';
  }

  @override
  String get mapIpAddressVisible => 'Ваш IP-адрес виден.';

  @override
  String get mapLocationUnavailable => 'Местоположение недоступно';

  @override
  String get mapUnavailable => 'Карта недоступна';

  @override
  String get statusFailed => 'Неуспешный';

  @override
  String get statusNotProtected => 'Не защищено';

  @override
  String get statusExposed => 'Незащищенный';

  @override
  String get statusConnectionFailed => 'Соединение не удалось.';

  @override
  String get statusSelectedNotConnected => 'Выбрано, но не подключено';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Для активации доменов $n необходимо повторно подключить BelNet.';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Базовый встроенный список ($n доменов) · полные списки загружаются при подключении к сети · нажмите, чтобы повторить попытку · последнее обновление не удалось';
  }

  @override
  String get analyticsNoLogs => 'Журналы пока отсутствуют.';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Язык устройства ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Конфиденциальность и защита';

  @override
  String settingsBlockedThisSession(String count) {
    return 'Заблокировано за сеанс: $count';
  }

  @override
  String get settingsHops => 'Переходы';

  @override
  String get settingsHopsLiveSeePaths =>
      'Онлайн · ваши маршруты через мастерноды';

  @override
  String get settingsHopsLiveBuilding => 'Онлайн · строятся маршруты';

  @override
  String get settingsHopsDescription =>
      'Мастерноды, через которые идёт ваш трафик';

  @override
  String settingsShareMessage(String url) {
    return 'Привет! Я пользуюсь BelNet, чтобы конфиденциально пользоваться интернетом. Попробуй сам! Скачать: $url';
  }

  @override
  String get languageUseDevice => 'Использовать язык устройства';

  @override
  String get languageNoMatch => 'Подходящих языков нет';

  @override
  String get hopsLiveBadge => 'ОНЛАЙН';

  @override
  String get hopsLive => 'Онлайн';

  @override
  String get hopsSeePaths => 'Ваши маршруты через мастерноды';

  @override
  String get hopsPathsBeingBuilt => 'Маршруты создаются';

  @override
  String get hopsNotConnectedTitle => 'Не подключено';

  @override
  String get hopsNotConnectedText =>
      'Подключитесь, чтобы увидеть мастерноды, через которые идёт ваш трафик. Маршруты считываются из BelNet в реальном времени во время подключения и после него.';

  @override
  String get hopsFindingMasternodes => 'Поиск мастернод…';

  @override
  String get hopsReadingRoutes => 'Чтение маршрутов…';

  @override
  String get hopsRoutesUnavailable => 'Маршруты недоступны';

  @override
  String get hopsNotReported =>
      'BelNet сейчас не сообщил свои маршруты. Потяните вниз, чтобы повторить.';

  @override
  String get hopsPathsAppear =>
      'Маршруты появятся здесь, когда BelNet их создаст.';

  @override
  String get hopsTrafficUsesActive => 'Трафик идёт по активному маршруту';

  @override
  String get hopsUpdatedJustNow => 'обновлено только что';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'обновлено $seconds с назад';
  }

  @override
  String get hopsPullToRefresh => 'потяните для обновления';

  @override
  String get hopsPathsBuilt => 'Создано маршрутов';

  @override
  String get hopsReady => 'Готово';

  @override
  String get hopsHopsEach => 'Переходов в каждом';

  @override
  String get hopsActive => 'Активный';

  @override
  String get hopsStandby => 'Резерв';

  @override
  String get hopsBuilding => 'Создаётся';

  @override
  String hopsPath(int index) {
    return 'Маршрут $index';
  }

  @override
  String get hopsYourDevice => 'Ваше устройство';

  @override
  String get hopsTrafficEnters => 'Здесь трафик входит в туннель';

  @override
  String get hopsAddressNotReported => 'Адрес не сообщён';

  @override
  String hopsRelay(int number) {
    return 'Ретранслятор $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Выходной узел · здесь трафик выходит в интернет';

  @override
  String get hopsBelnetNetwork => 'Сеть BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'Конец маршрута · для связи с выходом и сервисами';
}
