// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get welcomeTagline => 'VPN descentralizada de Beldex';

  @override
  String get welcomeDescription =>
      'Tu tráfico pasa por los Masternodes de Beldex, así que nadie puede ver adónde vas.';

  @override
  String get welcomeNext => 'Próximo';

  @override
  String get homeConnect => 'Conectar';

  @override
  String get homeAddExitNode => 'Agregar nodo de salida';

  @override
  String get homeStatus => 'Estado';

  @override
  String get homeConnecting => 'Conectando';

  @override
  String get homeConnected => 'Conectado';

  @override
  String get homeDisconnected => 'Desconectado';

  @override
  String get homeUpload => 'Subir';

  @override
  String get homeDownload => 'Descargar';

  @override
  String get homeFetchingCountry => 'Un país encantador…';

  @override
  String get homeDisconnectingEllipsis => 'Desconectando…';

  @override
  String get homeYourLocation => 'Tu ubicación';

  @override
  String get homeLocation => 'Ubicación';

  @override
  String get homeVpnExitServer => 'Servidor de salida VPN';

  @override
  String get homeConnectButton => 'CONECTAR';

  @override
  String get homeConnectingButton => 'CONECTANDO';

  @override
  String get homeDisconnectButton => 'DESCONECTAR';

  @override
  String get homeDisconnectingButton => 'DESCONECTANDO';

  @override
  String get homeSession => 'SESIÓN';

  @override
  String get homeDownloadLabel => 'DESCARGAR';

  @override
  String get homeUploadLabel => 'SUBIR';

  @override
  String get changeNodeTitle => 'Cambiar nodo';

  @override
  String get changeNodeBeldexNodes => 'Nodos de Beldex';

  @override
  String get changeNodeContributorNodes => 'Nodos de colaboradores';

  @override
  String get changeNodeSwitched => 'El nodo de salida se cambió correctamente.';

  @override
  String get changeNodeSwitchTitle => 'Nodo de conmutación';

  @override
  String get changeNodeSwitchConfirm =>
      '¿Desea intercambiar con el nodo seleccionado?';

  @override
  String get commonOk => 'DE ACUERDO';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get addExitNodeTitle => 'Agregar nodo de salida';

  @override
  String get addExitNodeExitNode => 'Nodo de salida';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'El nodo de salida no debe estar vacío.';

  @override
  String get addExitNodeInvalid => 'Introduzca un nodo de salida válido.';

  @override
  String get addExitNodeInvalidDns => 'Por favor, introduzca un DNS válido.';

  @override
  String get analyticsTitle => 'Analítica';

  @override
  String get analyticsIpAddress => 'Dirección IP';

  @override
  String get analyticsMyIp => 'Mi IP';

  @override
  String get analyticsVpnIp => 'IP de VPN';

  @override
  String get analyticsDownload => 'Descargar';

  @override
  String get analyticsUpload => 'Subir';

  @override
  String get analyticsMinuteAgo => 'Hace un minuto';

  @override
  String get analyticsNow => 'Ahora';

  @override
  String get analyticsLogs => 'Registros';

  @override
  String get analyticsClear => 'Claro';

  @override
  String get analyticsCopy => 'Copiar';

  @override
  String get analyticsCopied => 'Copiado';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsDarkTheme => 'Tema oscuro';

  @override
  String get settingsSplitTunneling => 'Túnel dividido';

  @override
  String get settingsOn => 'Activado';

  @override
  String get settingsOff => 'Desactivado';

  @override
  String get splitTunnelingSearchApps => 'Buscar aplicaciones';

  @override
  String get splitTunnelingShowSystemApps => 'Mostrar aplicaciones del sistema';

  @override
  String get splitTunnelingIncludedApps => 'Aplicaciones incluidas';

  @override
  String get splitTunnelingNoApps =>
      '¡No se encontraron aplicaciones con este nombre!';

  @override
  String get settingsAutoConnect => 'Conexión automática';

  @override
  String get settingsAdBlocker => 'Bloqueador de anuncios';

  @override
  String get adBlockerDescription =>
      'Bloquea la publicidad y los dominios de seguimiento conocidos en las aplicaciones conectadas a través de BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Desconecta BelNet para activar o desactivar el bloqueador de anuncios.';

  @override
  String get adBlockerChangeFailed =>
      'No se pudo cambiar la configuración del bloqueador de anuncios. Inténtalo de nuevo.';

  @override
  String get adBlockerPrivateDnsOn =>
      'El DNS privado de Android está activado: desactívalo en la configuración de Android para que se puedan bloquear los anuncios.';

  @override
  String get adBlockerDownloadingLists => 'Descargando listas de filtros…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Lista básica integrada ($domains) · Descarga de listas completas cuando estés en línea · Toca para reintentar';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Activo · $blocked bloqueado · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Vuelva a conectar BelNet para activar · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Se aplica cuando BelNet está conectado · actualizado, fallido';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Desactive el bloqueo de malware para activar el bloqueador de anuncios.';

  @override
  String get adBlockerAdsTrackers => 'anuncios y rastreadores';

  @override
  String get settingsBlockMalware => 'Bloquear malware';

  @override
  String get settingsBlockMalwareDescription =>
      'Bloquea los sitios web maliciosos y para adultos en las aplicaciones conectadas a través de BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Desconecte BelNet para activar o desactivar el bloqueo de malware.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'No se pudo cambiar la configuración de Bloqueo de malware. Inténtelo de nuevo.';

  @override
  String get blockMalwareSitesLabel => 'sitios maliciosos y de phishing';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Desactive el bloqueador de anuncios para habilitar el bloqueo de malware.';

  @override
  String get languageAppLanguage => 'Idioma de la aplicación';

  @override
  String get languageChoose => 'Seleccionar idioma';

  @override
  String get languageSearchHint => 'Idioma de búsqueda';

  @override
  String get settingsInvitePeople => 'Invitar a la gente';

  @override
  String get settingsReportIssue => 'Informar de un problema';

  @override
  String get settingsAboutApp => 'Acerca de la aplicación';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get aboutHeader => 'SOBRE BELNET';

  @override
  String get aboutBody =>
      'Acerca de BelNet\n\nBelNet es un servicio VPN descentralizado basado en la red Beldex. La VPN descentralizada de BelNet utiliza los nodos maestros de Beldex para enrutar tu conexión.\n\nSe utiliza un protocolo de enrutamiento cebolla único para cifrar y enrutar tus datos.\n\n¿Qué son los nodos de salida?\nLos nodos de salida en la red Beldex te permiten navegar por internet sin exponer tu dirección IP. También ocultan tu ubicación geográfica.\n\nBelNet tiene varias utilidades, entre las que destacan:\n\nDesbloqueo de contenido: Algunos sitios web pueden estar bloqueados en tu región. BelNet puede ayudarte a desbloquearlos. Por ejemplo, una plataforma de streaming puede estar restringida en tu región. Con BelNet, puedes desbloquear este sitio web, pagar por el servicio de streaming y disfrutar del contenido que te gusta.\n\nOcultación de tu IP y ubicación: Los sitios web que visitas solo ven la dirección IP del nodo de salida, mientras que tu IP permanece oculta. También permanece oculto para tu proveedor de servicios de internet (ISP), operador de telefonía móvil e incluso para los organismos reguladores. ¡Tu actividad en línea es totalmente anónima!\n\nSeguridad: Estás protegido de hackers y personas malintencionadas que intentan robar tu información. Dado que todos tus datos permanecen confidenciales mientras navegas, las oportunidades para que personas malintencionadas roben tu información personal y confidencial son mínimas.\n\nProtege tu identidad: Enmascarar tu IP también protege tu identidad en línea. Tu historial de navegación, historial de compras y cualquier información financiera solo están disponibles para ti. Esto significa que no habrá más cookies, rastreadores ni anuncios relevantes que te persigan sin importar a dónde vayas.\n\n¿BelNet bloquea los anuncios?\n\nBelNet dVPN incluye un bloqueador de anuncios opcional. Al activarlo, bloquea los anuncios mientras navegas con BelNet.\n\nBelNet también oculta tu dirección IP, por lo que tu historial de navegación permanece privado para los sitios que visitas y para terceros. Si el bloqueador de anuncios está desactivado, es posible que sigas viendo anuncios, pero no estarán basados ​​en tu historial de navegación.\n\n¿Dónde se encuentran los nodos de salida actuales?\n\nActualmente, la fundación Beldex mantiene tres nodos de salida activos. Se encuentran en los Países Bajos (2) y Francia (1).\n\n¿Se puede configurar un nodo de salida?\n\nSí, cualquiera puede configurar un nodo de salida. Consulta el sitio web de BelNet para obtener la documentación completa sobre cómo configurar un nodo de salida.\n\nTambién puedes encontrar la guía de configuración en la documentación de Beldex.\n\nLos colaboradores de nodos de salida recibirán una recompensa y su nodo se añadirá a la aplicación BelNet. Para añadir tu nodo de salida a la aplicación BelNet, ponte en contacto con outreach@beldex.io.\n\n¿Qué son las aplicaciones MN?\n\nLas aplicaciones MN son aplicaciones descentralizadas alojadas en BelNet.\n\nLas aplicaciones MN se centran en la confidencialidad y no recopilan ni revelan información personal del usuario.\n\nSolo se puede acceder a ellas conectándose a BelNet.\n\nA continuación, se muestra un ejemplo de MNApp al que puede acceder activando BelNet:\nhttp://explorer.bdx/\n\n¿Qué son los nombres BNS?\n\nBNS significa Servicio de Nombres de Beldex. Los nombres BNS son nombres de dominio legibles para humanos en BelNet. BNS es un servicio de nombres de dominio descentralizado, imparable y libre de censura.\n\nTiene muchas utilidades. Por ejemplo, los nombres BNS se pueden asignar a las MNApps para que sean fáciles de leer y encontrar.\n\nEl equipo de Beldex está investigando la posibilidad de asignar nombres BNS a los ID de BChat y a la dirección de su billetera para que pueda enviar y recibir mensajes, así como BDX, con su nombre BNS.\n\nLos nombres BNS terminan con el dominio de nivel superior .bdx\n\nEjemplo: tunombre.bdx\n\nCréditos: BelNet utiliza varios protocolos diseñados por los proyectos de código abierto Tor, I2P y Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'No se pudo descargar el arranque de red; compruebe su conexión.';

  @override
  String get toastConnectFailed =>
      'No se pudo establecer la conexión con Belnet. Inténtelo de nuevo.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'El nodo de salida no es válido o es inaccesible. Cambiando al nodo de salida predeterminado.';

  @override
  String get toastSwitchingDefault =>
      'Cambiando al nodo de salida predeterminado';

  @override
  String get toastExitUnreachableReconnecting =>
      'Nodo de salida inaccesible, reconectando...';

  @override
  String get toastUnprecedentedTraffic =>
      'Tráfico sin precedentes con el nodo de salida. Cambie el nodo de salida e inténtelo de nuevo.';

  @override
  String get toastExitSwitchUnverified =>
      'No se pudo verificar el interruptor del nodo de salida.';

  @override
  String get toastNoInternet =>
      'Sin conexión a Internet. Asegúrate de que el WiFi/datos móviles estén activados.';

  @override
  String get toastDisconnectToSelect =>
      'Desconecte el nodo actual para seleccionar el nuevo nodo.';

  @override
  String get toastNodeAlreadySelected =>
      'Este nodo ya está seleccionado. Seleccione otro de la lista.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Desconecte el nodo actual para modificar la configuración de tunelización dividida.';

  @override
  String get toastPrivateDnsProvider =>
      'El DNS privado de Android está configurado con un proveedor: desactívelo en la configuración de Android para que funcione el bloqueo de anuncios.';

  @override
  String get toastAdBlockerReconnect =>
      'El bloqueador de anuncios está activado. Vuelve a conectar BelNet para empezar a bloquear los anuncios.';

  @override
  String get toastCheckingLists =>
      'Comprobando si hay actualizaciones en las listas de filtros…';

  @override
  String get toastLogsCleared => '¡Registros despejados!';

  @override
  String get toastCopied => '¡Copiado al portapapeles!';

  @override
  String get toastInvalidExitNode => 'Introduzca un nodo de salida válido.';

  @override
  String get errorNoInternetTitle => 'Sin conexión a internet';

  @override
  String get errorNoInternetMessage =>
      'No estás conectado a internet. Asegúrate de que el WiFi o los datos móviles estén activados.';

  @override
  String get errorBootstrapDownload =>
      'No se pudo descargar el arranque de red.';

  @override
  String get errorExitTunnelNotReady => 'El túnel de salida no estaba listo.';

  @override
  String get errorServiceNotStarted => 'No se pudo iniciar el servicio BelNet.';

  @override
  String get errorCouldNotConnect => 'No se pudo conectar';

  @override
  String mapIpVisible(String ip) {
    return 'Tu dirección IP $ip es visible';
  }

  @override
  String get mapIpAddressVisible => 'Tu dirección IP es visible';

  @override
  String get mapLocationUnavailable => 'Ubicación no disponible';

  @override
  String get mapUnavailable => 'Mapa no disponible';

  @override
  String get statusFailed => 'Fallido';

  @override
  String get statusNotProtected => 'No protegido';

  @override
  String get statusExposed => 'Expuesto';

  @override
  String get statusConnectionFailed => 'Falló la conexión';

  @override
  String get statusSelectedNotConnected => 'Seleccionado, no conectado';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Vuelva a conectar BelNet para activar $n dominios';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Lista básica integrada ($n dominios) · Descarga de listas completas cuando esté en línea · Toca para reintentar · Última actualización fallida';
  }

  @override
  String get analyticsNoLogs => 'Aún no hay registros';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Idioma del dispositivo ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privacidad y protección';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count bloqueados en esta sesión';
  }

  @override
  String get settingsHops => 'Saltos';

  @override
  String get settingsHopsLiveSeePaths =>
      'En vivo · mira tus rutas de masternodes';

  @override
  String get settingsHopsLiveBuilding => 'En vivo · creando rutas';

  @override
  String get settingsHopsDescription =>
      'Masternodes por los que pasa tu tráfico';

  @override
  String settingsShareMessage(String url) {
    return '¡Hola! Uso BelNet para navegar de forma confidencial. ¡Pruébalo tú mismo! Descárgalo en $url';
  }

  @override
  String get languageUseDevice => 'Usar el idioma del dispositivo';

  @override
  String get languageNoMatch => 'Ningún idioma coincide';

  @override
  String get hopsLiveBadge => 'EN VIVO';

  @override
  String get hopsLive => 'En vivo';

  @override
  String get hopsSeePaths => 'Mira tus rutas de masternodes';

  @override
  String get hopsPathsBeingBuilt => 'Rutas en construcción';

  @override
  String get hopsNotConnectedTitle => 'No conectado';

  @override
  String get hopsNotConnectedText =>
      'Conéctate para ver los masternodes por los que pasa tu tráfico. Las rutas se leen en vivo desde BelNet mientras se conecta y está conectado.';

  @override
  String get hopsFindingMasternodes => 'Buscando masternodes…';

  @override
  String get hopsReadingRoutes => 'Leyendo rutas…';

  @override
  String get hopsRoutesUnavailable => 'Rutas no disponibles';

  @override
  String get hopsNotReported =>
      'BelNet no informó sus rutas en este momento. Desliza hacia abajo para intentarlo de nuevo.';

  @override
  String get hopsPathsAppear =>
      'Las rutas aparecen aquí a medida que BelNet las construye.';

  @override
  String get hopsTrafficUsesActive => 'El tráfico usa la ruta Activa';

  @override
  String get hopsUpdatedJustNow => 'actualizado ahora mismo';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'actualizado hace $seconds s';
  }

  @override
  String get hopsPullToRefresh => 'desliza para actualizar';

  @override
  String get hopsPathsBuilt => 'Rutas creadas';

  @override
  String get hopsReady => 'Preparadas';

  @override
  String get hopsHopsEach => 'Saltos por ruta';

  @override
  String get hopsActive => 'Activa';

  @override
  String get hopsStandby => 'En espera';

  @override
  String get hopsBuilding => 'Creando';

  @override
  String hopsPath(int index) {
    return 'Ruta $index';
  }

  @override
  String get hopsYourDevice => 'Tu dispositivo';

  @override
  String get hopsTrafficEnters => 'El tráfico entra en el túnel aquí';

  @override
  String get hopsAddressNotReported => 'Dirección no informada';

  @override
  String hopsRelay(int number) {
    return 'Relé $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Nodo de salida · el tráfico llega a internet aquí';

  @override
  String get hopsBelnetNetwork => 'Red BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'Fin de la ruta · se usa para llegar a la salida y a los servicios';

  @override
  String get adBlockerTurnOnToDownload =>
      'Activa el bloqueador de anuncios para descargar sus listas de filtros.';

  @override
  String get adBlockerStatBlocked => 'Anuncios y rastreadores\nbloqueados';

  @override
  String get adBlockerStatDomains => 'Dominios en\nlistas de filtros';

  @override
  String get adBlockerStatDataSaved => 'Datos ahorrados\nen esta sesión';

  @override
  String get adBlockerFilterLists => 'Listas de filtros';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Listas de filtros ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Buscar actualizaciones';

  @override
  String get adBlockerListsInfo =>
      'Las listas se descargan una vez y se actualizan automáticamente cada 24 horas.';

  @override
  String get adBlockerBasicListFailed =>
      'No se pudieron descargar las listas de filtros · usando una lista básica · toca ⟳ para reintentar';

  @override
  String get adBlockerBasicListWaiting =>
      'Usando una lista básica hasta que se descarguen las listas de filtros';

  @override
  String get adBlockerActiveProtecting =>
      'Activo · protegiendo las apps conectadas';

  @override
  String get adBlockerReconnectToApply =>
      'Vuelve a conectar BelNet para activar';

  @override
  String get adBlockerOnWhenConnected =>
      'Activado · protege las apps cuando BelNet está conectado';

  @override
  String get adBlockerSourceDownloading => 'Descargando…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Descargando… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'En espera';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count dominios';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'actualizado $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'la última actualización falló';

  @override
  String get adBlockerSourceFailed => 'Error de descarga · se reintentará';

  @override
  String get adBlockerSourceNotDownloaded => 'Aún no descargado';

  @override
  String get timeJustNow => 'justo ahora';

  @override
  String timeMinutesAgo(int n) {
    return 'hace $n min';
  }

  @override
  String timeHoursAgo(int n) {
    return 'hace $n h';
  }

  @override
  String timeDaysAgo(int n) {
    return 'hace $n d';
  }

  @override
  String get homeProtection => 'PROTECCIÓN';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Por favor, desconecta BelNet para activar o desactivar $feature.';
  }

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get exitNodeLoadFailed => 'No se pudieron cargar los nodos de salida';
}
