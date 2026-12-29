// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get welcomeTagline => 'VPN descentralizada da Beldex';

  @override
  String get welcomeDescription =>
      'Seu tráfego passa pelos Masternodes da Beldex, então ninguém consegue ver para onde você está indo.';

  @override
  String get welcomeNext => 'Próximo';

  @override
  String get homeConnect => 'Conectar';

  @override
  String get homeAddExitNode => 'Adicionar nó de saída';

  @override
  String get homeStatus => 'Status';

  @override
  String get homeConnecting => 'Conectando';

  @override
  String get homeConnected => 'Conectado';

  @override
  String get homeDisconnected => 'Desconectado';

  @override
  String get homeUpload => 'Carregar';

  @override
  String get homeDownload => 'Download';

  @override
  String get homeFetchingCountry => 'Buscando país…';

  @override
  String get homeDisconnectingEllipsis => 'Desconectando…';

  @override
  String get homeYourLocation => 'Sua localização';

  @override
  String get homeLocation => 'Localização';

  @override
  String get homeVpnExitServer => 'servidor de saída da VPN';

  @override
  String get homeConnectButton => 'CONECTAR';

  @override
  String get homeConnectingButton => 'CONECTANDO';

  @override
  String get homeDisconnectButton => 'DESCONECTAR';

  @override
  String get homeDisconnectingButton => 'DESCONECTAR';

  @override
  String get homeSession => 'SESSÃO';

  @override
  String get homeDownloadLabel => 'DOWNLOAD';

  @override
  String get homeUploadLabel => 'CARREGAR';

  @override
  String get changeNodeTitle => 'Alterar nó';

  @override
  String get changeNodeBeldexNodes => 'Nós Beldex';

  @override
  String get changeNodeContributorNodes => 'Nós Contribuidores';

  @override
  String get changeNodeSwitched => 'O nó de saída foi alterado com sucesso.';

  @override
  String get changeNodeSwitchTitle => 'Nó de comutação';

  @override
  String get changeNodeSwitchConfirm =>
      'Deseja trocar de nó com o nó selecionado?';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get addExitNodeTitle => 'Adicionar nó de saída';

  @override
  String get addExitNodeExitNode => 'Nó de saída';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'O nó de saída não deve estar vazio.';

  @override
  String get addExitNodeInvalid => 'Por favor, insira um nó de saída válido.';

  @override
  String get addExitNodeInvalidDns => 'Por favor, insira um DNS válido.';

  @override
  String get analyticsTitle => 'Análises';

  @override
  String get analyticsIpAddress => 'Endereço IP';

  @override
  String get analyticsMyIp => 'Meu IP';

  @override
  String get analyticsVpnIp => 'IP VPN';

  @override
  String get analyticsDownload => 'Download';

  @override
  String get analyticsUpload => 'Carregar';

  @override
  String get analyticsMinuteAgo => 'Há um minuto';

  @override
  String get analyticsNow => 'Agora';

  @override
  String get analyticsLogs => 'Registros';

  @override
  String get analyticsClear => 'Claro';

  @override
  String get analyticsCopy => 'Cópia';

  @override
  String get analyticsCopied => 'Copiado';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsGeneral => 'Em geral';

  @override
  String get settingsDarkTheme => 'Tema escuro';

  @override
  String get settingsSplitTunneling => 'Túneis divididos';

  @override
  String get settingsOn => 'Ativado';

  @override
  String get settingsOff => 'Desativado';

  @override
  String get splitTunnelingSearchApps => 'Aplicativos de busca';

  @override
  String get splitTunnelingShowSystemApps => 'Mostrar aplicativos do sistema';

  @override
  String get splitTunnelingIncludedApps => 'Aplicativos incluídos';

  @override
  String get splitTunnelingNoApps =>
      'Nenhum aplicativo encontrado com este nome!';

  @override
  String get settingsAutoConnect => 'Conexão automática';

  @override
  String get settingsAdBlocker => 'Bloqueador de anúncios';

  @override
  String get adBlockerDescription =>
      'Bloqueie anúncios e domínios de rastreamento conhecidos em aplicativos conectados através da BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Desconecte o BelNet para ativar ou desativar o bloqueador de anúncios.';

  @override
  String get adBlockerChangeFailed =>
      'Não foi possível alterar a configuração do bloqueador de anúncios. Tente novamente.';

  @override
  String get adBlockerPrivateDnsOn =>
      'O DNS privado do Android está ativado: desative-o nas configurações do Android para bloquear anúncios.';

  @override
  String get adBlockerDownloadingLists => 'Baixando listas de filtros…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Lista básica integrada ($domains) · download de listas completas quando online · toque para tentar novamente';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Ativo · $blocked bloqueado · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Reconecte o BelNet para ativar · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Aplica-se quando o BelNet está conectado · atualizado, falhou';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Desative o bloqueio de malware para ativar o bloqueador de anúncios.';

  @override
  String get adBlockerAdsTrackers => 'anúncios e rastreadores';

  @override
  String get settingsBlockMalware => 'Bloquear malware';

  @override
  String get settingsBlockMalwareDescription =>
      'Bloquear sites maliciosos e conteúdo adulto para aplicativos conectados através da BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Desconecte o BelNet para ativar ou desativar o bloqueio de malware.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Não foi possível alterar a configuração de bloqueio de malware. Tente novamente.';

  @override
  String get blockMalwareSitesLabel => 'sites maliciosos e de phishing';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Desative o bloqueador de anúncios para ativar o bloqueio de malware.';

  @override
  String get languageAppLanguage => 'Idioma do aplicativo';

  @override
  String get languageChoose => 'Selecione o idioma';

  @override
  String get languageSearchHint => 'Idioma de pesquisa';

  @override
  String get settingsInvitePeople => 'Convide pessoas';

  @override
  String get settingsReportIssue => 'Reportar um problema';

  @override
  String get settingsAboutApp => 'Sobre o aplicativo';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get aboutHeader => 'SOBRE A BELNET';

  @override
  String get aboutBody =>
      'Sobre a BelNet\n\nA BelNet é um serviço VPN descentralizado construído sobre a rede Beldex. A dVPN BelNet utiliza masternodes da Beldex para rotear sua conexão.\n\nUm protocolo de roteamento onion exclusivo é usado para criptografar e rotear seus dados.\n\nO que são nós de saída?\n\nOs nós de saída na rede Beldex ajudam você a navegar na internet sem expor seu endereço IP. Eles também ocultam sua localização geográfica.\n\nA BelNet tem diversas utilidades, sendo as principais:\n\nDesbloquear conteúdo: Certos sites podem estar bloqueados em sua região. A BelNet pode ser usada para desbloquear esses sites. Por exemplo, uma plataforma de streaming pode estar restrita em sua região. Com a BelNet, você pode desbloquear esse site, pagar pelo serviço de streaming e aproveitar o conteúdo que você adora!\n\nMascarar seu IP e localização: Os sites que você visita veem apenas o endereço IP do nó de saída, enquanto seu IP permanece oculto. Ele também fica oculto do seu provedor de serviços de internet (ISP), da sua operadora de celular e até mesmo de órgãos reguladores. Sua atividade online permanece verdadeiramente anônima! Segurança: Você está protegido contra hackers e agentes maliciosos que tentam roubar suas informações. Como todos os seus dados permanecem confidenciais enquanto você navega, há pouquíssima oportunidade para que pessoas mal-intencionadas roubem suas informações pessoais e confidenciais.\n\nProtege sua identidade: O mascaramento do seu IP também protege sua identidade online. Seu histórico de navegação, histórico de compras e quaisquer informações financeiras ficam disponíveis apenas para você. Isso significa que não haverá mais cookies, rastreadores e anúncios relevantes que o perseguem onde quer que você vá.\n\nO BelNet bloqueia anúncios?\n\nO BelNet dVPN inclui um bloqueador de anúncios opcional. Quando ativado, ele bloqueia anúncios enquanto você navega usando o BelNet.\n\nO BelNet também oculta seu endereço IP, para que seu histórico de navegação permaneça privado dos sites que você visita e de terceiros. Se o bloqueador de anúncios estiver desativado, você ainda poderá ver anúncios, mas eles não serão baseados no seu histórico de navegação.\n\nOnde estão localizados os nós de saída atuais?\n\nAtualmente, existem três nós de saída ativos mantidos pela Fundação Beldex. Eles estão localizados na Holanda (2) e na França (1).\n\nÉ possível configurar um nó de saída?\n\nSim, qualquer pessoa pode configurar um nó de saída. Consulte o site da BelNet para obter a documentação completa sobre como configurar um nó de saída.\n\nVocê também pode encontrar o guia de configuração na documentação da Beldex.\n\nOs colaboradores de nós de saída serão recompensados ​​e seus nós serão adicionados ao aplicativo BelNet. Para adicionar seu nó de saída ao aplicativo BelNet, entre em contato com outreach@beldex.io.\n\nO que são MN Apps?\n\nOs MN Apps são aplicativos descentralizados hospedados na BelNet.\n\nOs MN Apps são aplicativos focados em confidencialidade e não coletam nem revelam nenhuma informação pessoal sobre o usuário.\n\nEles só podem ser acessados ​​conectando-se à BelNet.\n\nAbaixo está um exemplo de MNApp que você pode acessar habilitando a BelNet:\nhttp://explorer.bdx/\n\nO que são Nomes BNS?\nBNS significa Beldex Name Service. Os nomes BNS são nomes de domínio legíveis por humanos na BelNet. O BNS é um serviço de nomes de domínio descentralizado, imparável e livre de censura.\n\nPossui muitas utilidades. Por exemplo, os nomes BNS podem ser mapeados para aplicativos MN para torná-los facilmente legíveis e localizáveis.\n\nA equipe da Beldex está pesquisando a possibilidade de mapear nomes BNS para IDs do BChat e para o endereço da sua carteira, para que você possa enviar e receber mensagens, bem como BDX, com seu nome BNS.\n\nOs nomes BNS terminam com o domínio de nível superior .bdx.\n\nExemplo: seunome.bdx\n\nCréditos: A BelNet utiliza diversos protocolos desenvolvidos pelos projetos de código aberto Tor, I2P e Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Não foi possível baixar o bootstrap da rede - verifique sua conexão.';

  @override
  String get toastConnectFailed =>
      'Não foi possível estabelecer a conexão Belnet. Tente novamente.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'O nó de saída é inválido ou inacessível. Alternando para o nó de saída padrão.';

  @override
  String get toastSwitchingDefault => 'Alternando para o nó de saída padrão';

  @override
  String get toastExitUnreachableReconnecting =>
      'Nó de saída inacessível, reconectando...';

  @override
  String get toastUnprecedentedTraffic =>
      'Tráfego sem precedentes no nó de saída. Por favor, altere o nó de saída e tente novamente.';

  @override
  String get toastExitSwitchUnverified =>
      'Não foi possível verificar a chave do nó de saída.';

  @override
  String get toastNoInternet =>
      'Sem internet. Certifique-se de que o Wi-Fi/dados móveis estejam ativados.';

  @override
  String get toastDisconnectToSelect =>
      'Desconecte o nó atual para selecionar o novo nó.';

  @override
  String get toastNodeAlreadySelected =>
      'Este nó já está selecionado. Selecione outro da lista.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Desconecte o nó atual para modificar as configurações de tunelamento dividido.';

  @override
  String get toastPrivateDnsProvider =>
      'O DNS privado do Android está configurado para usar um provedor: desative-o nas configurações do Android para que o bloqueio de anúncios funcione.';

  @override
  String get toastAdBlockerReconnect =>
      'O bloqueador de anúncios está ativado. Reconecte-se à BelNet para começar a bloquear anúncios.';

  @override
  String get toastCheckingLists =>
      'Verificando atualizações nas listas de filtros…';

  @override
  String get toastLogsCleared => 'Registros removidos!';

  @override
  String get toastCopied => 'Copiado para a área de transferência!';

  @override
  String get toastInvalidExitNode => 'Por favor, insira um nó de saída válido.';

  @override
  String get errorNoInternetTitle => 'Sem conexão com a internet';

  @override
  String get errorNoInternetMessage =>
      'Você não está conectado à internet. Certifique-se de que o Wi-Fi/dados móveis estejam ativados.';

  @override
  String get errorBootstrapDownload =>
      'Não foi possível baixar o arquivo de inicialização da rede.';

  @override
  String get errorExitTunnelNotReady => 'O túnel de saída não ficou pronto.';

  @override
  String get errorServiceNotStarted =>
      'Não foi possível iniciar o serviço BelNet.';

  @override
  String get errorCouldNotConnect => 'Não foi possível conectar';

  @override
  String mapIpVisible(String ip) {
    return 'Seu endereço IP $ip está visível';
  }

  @override
  String get mapIpAddressVisible => 'Seu endereço IP está visível.';

  @override
  String get mapLocationUnavailable => 'Localização indisponível';

  @override
  String get mapUnavailable => 'Mapa indisponível';

  @override
  String get statusFailed => 'Fracassado';

  @override
  String get statusNotProtected => 'Não protegido';

  @override
  String get statusExposed => 'Expor';

  @override
  String get statusConnectionFailed => 'Falha na conexão';

  @override
  String get statusSelectedNotConnected => 'Selecionado, não conectado';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Reconecte o BelNet para ativar os domínios $n';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Lista básica integrada ($n domínios) · download das listas completas quando online · toque para tentar novamente · última atualização falhou';
  }

  @override
  String get analyticsNoLogs => 'Ainda não há registros.';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Idioma do dispositivo ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privacidade e proteção';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count bloqueados nesta sessão';
  }

  @override
  String get settingsHops => 'Saltos';

  @override
  String get settingsHopsLiveSeePaths =>
      'Ao vivo · veja suas rotas de masternodes';

  @override
  String get settingsHopsLiveBuilding => 'Ao vivo · criando rotas';

  @override
  String get settingsHopsDescription =>
      'Masternodes pelos quais seu tráfego passa';

  @override
  String settingsShareMessage(String url) {
    return 'Oi! Estou usando o BelNet para navegar com privacidade. Experimente também! Baixe em $url';
  }

  @override
  String get languageUseDevice => 'Usar idioma do dispositivo';

  @override
  String get languageNoMatch => 'Nenhum idioma encontrado';

  @override
  String get hopsLiveBadge => 'AO VIVO';

  @override
  String get hopsLive => 'Ao vivo';

  @override
  String get hopsSeePaths => 'Veja suas rotas de masternodes';

  @override
  String get hopsPathsBeingBuilt => 'Rotas sendo criadas';

  @override
  String get hopsNotConnectedTitle => 'Não conectado';

  @override
  String get hopsNotConnectedText =>
      'Conecte-se para ver os masternodes pelos quais seu tráfego passa. As rotas são lidas ao vivo do BelNet durante a conexão e enquanto conectado.';

  @override
  String get hopsFindingMasternodes => 'Procurando masternodes…';

  @override
  String get hopsReadingRoutes => 'Lendo rotas…';

  @override
  String get hopsRoutesUnavailable => 'Rotas indisponíveis';

  @override
  String get hopsNotReported =>
      'O BelNet não informou suas rotas agora. Puxe para baixo para tentar novamente.';

  @override
  String get hopsPathsAppear =>
      'As rotas aparecem aqui conforme o BelNet as cria.';

  @override
  String get hopsTrafficUsesActive => 'O tráfego usa a rota Ativa';

  @override
  String get hopsUpdatedJustNow => 'atualizado agora';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'atualizado há $seconds s';
  }

  @override
  String get hopsPullToRefresh => 'puxe para atualizar';

  @override
  String get hopsPathsBuilt => 'Rotas criadas';

  @override
  String get hopsReady => 'Prontas';

  @override
  String get hopsHopsEach => 'Saltos por rota';

  @override
  String get hopsActive => 'Ativa';

  @override
  String get hopsStandby => 'Em espera';

  @override
  String get hopsBuilding => 'Criando';

  @override
  String hopsPath(int index) {
    return 'Rota $index';
  }

  @override
  String get hopsYourDevice => 'Seu dispositivo';

  @override
  String get hopsTrafficEnters => 'O tráfego entra no túnel aqui';

  @override
  String get hopsAddressNotReported => 'Endereço não informado';

  @override
  String hopsRelay(int number) {
    return 'Relé $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Nó de saída · o tráfego chega à internet aqui';

  @override
  String get hopsBelnetNetwork => 'Rede BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'Fim da rota · usada para chegar à saída e aos serviços';

  @override
  String get adBlockerTurnOnToDownload =>
      'Ative o bloqueador de anúncios para baixar as listas de filtros.';

  @override
  String get adBlockerStatBlocked => 'Anúncios e rastreadores\nbloqueados';

  @override
  String get adBlockerStatDomains => 'Domínios nas\nlistas de filtros';

  @override
  String get adBlockerStatDataSaved => 'Dados economizados\nnesta sessão';

  @override
  String get adBlockerFilterLists => 'Listas de filtros';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Listas de filtros ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Verificar atualizações';

  @override
  String get adBlockerListsInfo =>
      'As listas são baixadas uma vez e atualizadas automaticamente a cada 24 horas.';

  @override
  String get adBlockerBasicListFailed =>
      'Não foi possível baixar as listas de filtros · usando uma lista básica · toque em ⟳ para tentar novamente';

  @override
  String get adBlockerBasicListWaiting =>
      'Usando uma lista básica até as listas de filtros serem baixadas';

  @override
  String get adBlockerActiveProtecting =>
      'Ativo · protegendo os apps conectados';

  @override
  String get adBlockerReconnectToApply => 'Reconecte o BelNet para ativar';

  @override
  String get adBlockerOnWhenConnected =>
      'Ativado · protege os apps quando o BelNet está conectado';

  @override
  String get adBlockerSourceDownloading => 'Baixando…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Baixando… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'Aguardando';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domínios';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'atualizado $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'a última atualização falhou';

  @override
  String get adBlockerSourceFailed => 'Falha no download · tentará novamente';

  @override
  String get adBlockerSourceNotDownloaded => 'Ainda não baixado';

  @override
  String get timeJustNow => 'agora mesmo';

  @override
  String timeMinutesAgo(int n) {
    return 'há $n min';
  }

  @override
  String timeHoursAgo(int n) {
    return 'há $n h';
  }

  @override
  String timeDaysAgo(int n) {
    return 'há $n d';
  }

  @override
  String get homeProtection => 'PROTEÇÃO';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Por favor, desconecte o BelNet para ativar ou desativar $feature.';
  }

  @override
  String get commonRetry => 'Tentar novamente';

  @override
  String get exitNodeLoadFailed => 'Não foi possível carregar os nós de saída';
}
