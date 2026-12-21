// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get welcomeTagline => 'VPN decentralizzata di Beldex';

  @override
  String get welcomeDescription =>
      'Il tuo traffico passa attraverso i Masternode di Beldex, quindi nessuno può vedere dove vai.';

  @override
  String get welcomeNext => 'Prossimo';

  @override
  String get homeConnect => 'Collegare';

  @override
  String get homeAddExitNode => 'Aggiungi nodo di uscita';

  @override
  String get homeStatus => 'Stato';

  @override
  String get homeConnecting => 'Connessione in corso';

  @override
  String get homeConnected => 'Connesso';

  @override
  String get homeDisconnected => 'Disconnesso';

  @override
  String get homeUpload => 'Caricamento';

  @override
  String get homeDownload => 'Scaricamento';

  @override
  String get homeFetchingCountry => 'Paese affascinante…';

  @override
  String get homeDisconnectingEllipsis => 'Disconnessione in corso…';

  @override
  String get homeYourLocation => 'La tua posizione';

  @override
  String get homeLocation => 'Posizione';

  @override
  String get homeVpnExitServer => 'server di uscita VPN';

  @override
  String get homeConnectButton => 'COLLEGARE';

  @override
  String get homeConnectingButton => 'CONNESSIONE IN CORSO';

  @override
  String get homeDisconnectButton => 'DISCONNESSO';

  @override
  String get homeDisconnectingButton => 'DISCONNESSIONE IN CORSO';

  @override
  String get homeSession => 'SESSIONE';

  @override
  String get homeDownloadLabel => 'SCARICAMENTO';

  @override
  String get homeUploadLabel => 'CARICAMENTO';

  @override
  String get changeNodeTitle => 'Cambia nodo';

  @override
  String get changeNodeBeldexNodes => 'Nodi Beldex';

  @override
  String get changeNodeContributorNodes => 'Nodi contributori';

  @override
  String get changeNodeSwitched =>
      'Passaggio del nodo di uscita avvenuto con successo.';

  @override
  String get changeNodeSwitchTitle => 'Nodo di commutazione';

  @override
  String get changeNodeSwitchConfirm => 'Desideri passare al nodo selezionato?';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Cancellare';

  @override
  String get addExitNodeTitle => 'Aggiungi nodo di uscita';

  @override
  String get addExitNodeExitNode => 'Nodo di uscita';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Il nodo di uscita non deve essere vuoto';

  @override
  String get addExitNodeInvalid => 'Inserisci un nodo di uscita valido';

  @override
  String get addExitNodeInvalidDns => 'Inserisci un DNS valido';

  @override
  String get analyticsTitle => 'Analisi';

  @override
  String get analyticsIpAddress => 'Indirizzo IP';

  @override
  String get analyticsMyIp => 'Il mio IP';

  @override
  String get analyticsVpnIp => 'IP VPN';

  @override
  String get analyticsDownload => 'Scaricamento';

  @override
  String get analyticsUpload => 'Caricamento';

  @override
  String get analyticsMinuteAgo => 'Un minuto fa';

  @override
  String get analyticsNow => 'Ora';

  @override
  String get analyticsLogs => 'Registri';

  @override
  String get analyticsClear => 'Chiaro';

  @override
  String get analyticsCopy => 'Copia';

  @override
  String get analyticsCopied => 'Copiato';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsGeneral => 'Generale';

  @override
  String get settingsDarkTheme => 'Tema scuro';

  @override
  String get settingsSplitTunneling => 'Split Tunneling';

  @override
  String get settingsOn => 'Attivo';

  @override
  String get settingsOff => 'Disattivo';

  @override
  String get splitTunnelingSearchApps => 'App di ricerca';

  @override
  String get splitTunnelingShowSystemApps => 'Mostra le app di sistema';

  @override
  String get splitTunnelingIncludedApps => 'Applicazioni incluse';

  @override
  String get splitTunnelingNoApps => 'Nessuna app trovata con questo nome!';

  @override
  String get settingsAutoConnect => 'Connessione automatica';

  @override
  String get settingsAdBlocker => 'Blocco annunci';

  @override
  String get adBlockerDescription =>
      'Blocca gli annunci pubblicitari e i domini di tracciamento noti su tutte le app connesse tramite BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Per attivare o disattivare il blocco degli annunci, disconnetti BelNet.';

  @override
  String get adBlockerChangeFailed =>
      'Impossibile modificare le impostazioni di Ad Blocker. Riprova.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Il DNS privato di Android è attivo: disattivalo nelle impostazioni di Android per bloccare gli annunci pubblicitari.';

  @override
  String get adBlockerDownloadingLists =>
      'Download degli elenchi di filtri in corso…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Elenco base integrato ($domains) · Scarica gli elenchi completi quando sei online · Tocca per riprovare';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Attivi · $blocked bloccati · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Riconnetti BelNet per attivare · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Si applica quando BelNet è connesso · aggiornato, non riuscito';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Disabilita il blocco malware per abilitare il blocco annunci.';

  @override
  String get adBlockerAdsTrackers => 'annunci e tracker';

  @override
  String get settingsBlockMalware => 'Blocca malware';

  @override
  String get settingsBlockMalwareDescription =>
      'Blocca i siti web dannosi e per adulti per le app connesse tramite BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Per attivare o disattivare il blocco malware, disconnetti BelNet.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Impossibile modificare l\'impostazione di blocco del malware. Riprova.';

  @override
  String get blockMalwareSitesLabel => 'siti dannosi e di phishing';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Disabilita Ad Blocker per abilitare il blocco malware';

  @override
  String get languageAppLanguage => 'Lingua dell\'app';

  @override
  String get languageChoose => 'Scegli la lingua';

  @override
  String get languageSearchHint => 'Lingua di ricerca';

  @override
  String get settingsInvitePeople => 'Invita le persone';

  @override
  String get settingsReportIssue => 'Segnala un problema';

  @override
  String get settingsAboutApp => 'Informazioni sull\'app';

  @override
  String get settingsAbout => 'Di';

  @override
  String get aboutHeader => 'INFORMAZIONI SU BELNET';

  @override
  String get aboutBody =>
      'Informazioni su BelNet\n\nBelNet è un servizio VPN decentralizzato basato sulla rete Beldex. La dVPN BelNet utilizza i masternode Beldex per instradare la tua connessione.\n\nUn protocollo di routing a cipolla unico viene utilizzato per crittografare e instradare i tuoi dati.\n\nCosa sono i nodi di uscita?\nI nodi di uscita sulla rete Beldex ti aiutano a navigare in internet senza esporre il tuo indirizzo IP. Inoltre, nascondono la tua posizione geografica.\n\nBelNet ha diversi utilizzi, tra cui i principali sono:\n\nSblocco di contenuti: alcuni siti web potrebbero essere bloccati nella tua regione. BelNet può essere utilizzato per sbloccarli. Ad esempio, una piattaforma di streaming potrebbe essere soggetta a restrizioni nella tua regione. Con BelNet, puoi sbloccare questo sito web, pagare l\'abbonamento al servizio di streaming e goderti i contenuti che ami!\n\nMascheramento di IP e posizione: i siti web che visiti vedono solo l\'indirizzo IP del nodo di uscita, mentre il tuo IP rimane nascosto. È inoltre nascosto al tuo provider di servizi internet (ISP), all\'operatore di rete mobile e persino alle autorità di controllo. La tua attività online rimane veramente anonima!\n\nSicurezza: sei protetto da hacker e malintenzionati che tentano di rubare le tue informazioni. Poiché tutti i tuoi dati rimangono riservati durante la navigazione, le possibilità per i malintenzionati di sottrarre le tue informazioni personali e riservate sono minime.\n\nProtegge la tua identità: mascherare il tuo IP protegge anche la tua identità online. La cronologia di navigazione, la cronologia degli acquisti e qualsiasi informazione finanziaria sono accessibili solo a te. Ciò significa che non dovrai più utilizzare cookie, tracker o annunci pubblicitari inappropriati ovunque tu vada.\n\nBelNet blocca gli annunci pubblicitari?\nLa VPN BelNet include un blocco annunci opzionale. Attivandolo, blocca gli annunci pubblicitari durante la navigazione con BelNet.\n\nBelNet nasconde anche il tuo indirizzo IP, in modo che la tua cronologia di navigazione rimanga privata sia per i siti che visiti sia per terze parti. Se il blocco annunci è disattivato, potresti comunque visualizzare annunci pubblicitari, ma non saranno basati sulla tua cronologia di navigazione.\n\nDove si trovano attualmente i nodi di uscita?\n\nAttualmente, la fondazione Beldex gestisce tre nodi di uscita attivi, situati nei Paesi Bassi (2) e in Francia (1).\n\nÈ possibile configurare un nodo di uscita?\n\nSì, chiunque può configurare un nodo di uscita. Consulta il sito web di BelNet per la documentazione completa su come configurare un nodo di uscita.\n\nPuoi trovare la guida alla configurazione anche nella sezione Documenti di Beldex.\n\nI contributori ai nodi di uscita riceveranno una ricompensa e il loro nodo verrà aggiunto all\'app BelNet. Per aggiungere il tuo nodo di uscita all\'app BelNet, contatta outreach@beldex.io.\n\nCosa sono le MN App?\n\nLe MN App sono applicazioni decentralizzate ospitate su BelNet.\n\nLe MN App sono applicazioni incentrate sulla riservatezza e non raccolgono né divulgano alcuna informazione personale sull\'utente.\n\nÈ possibile accedervi solo connettendosi a BelNet.\n\nDi seguito è riportato un esempio di MNApp a cui è possibile accedere abilitando BelNet:\nhttp://explorer.bdx/\n\nCosa sono i nomi BNS?\nBNS sta per Beldex Name Service. I nomi BNS sono nomi di dominio leggibili dall\'uomo su BelNet. BNS è un servizio di nomi di dominio decentralizzato, inarrestabile e privo di censura.\n\nOffre numerose utilità. Ad esempio, i nomi BNS possono essere mappati alle MNApp per renderle facilmente leggibili e reperibili.\n\nIl team di Beldex sta studiando la possibilità di mappare i nomi BNS agli ID di BChat e all\'indirizzo del tuo wallet, in modo da poter inviare e ricevere messaggi e BDX con il tuo nome BNS.\n\nI nomi BNS terminano con il dominio di primo livello .bdx.\n\nEsempio: yourname.bdx\n\nCrediti: BelNet utilizza diversi protocolli progettati dai progetti open source Tor, I2P e Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Impossibile scaricare il bootstrap di rete: controlla la tua connessione.';

  @override
  String get toastConnectFailed =>
      'Impossibile stabilire la connessione Belnet. Riprova.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Il nodo di uscita non è valido o non è raggiungibile. Passaggio al nodo di uscita predefinito.';

  @override
  String get toastSwitchingDefault => 'Passaggio al nodo di uscita predefinito';

  @override
  String get toastExitUnreachableReconnecting =>
      'Nodo di uscita irraggiungibile, tentativo di riconnessione in corso...';

  @override
  String get toastUnprecedentedTraffic =>
      'Traffico senza precedenti con il nodo di uscita. Si prega di cambiare il nodo di uscita e riprovare.';

  @override
  String get toastExitSwitchUnverified =>
      'Impossibile verificare lo switch del nodo di uscita.';

  @override
  String get toastNoInternet =>
      'Nessuna connessione Internet. Assicurati che il Wi-Fi/i dati mobili siano attivi.';

  @override
  String get toastDisconnectToSelect =>
      'Disconnetti il ​​nodo corrente per selezionare il nuovo nodo';

  @override
  String get toastNodeAlreadySelected =>
      'Questo nodo è già selezionato. Selezionane un altro dall\'elenco.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Per modificare le impostazioni di split tunneling, disconnetti il ​​nodo corrente.';

  @override
  String get toastPrivateDnsProvider =>
      'Il DNS privato di Android è impostato su un provider: disattivalo nelle impostazioni di Android affinché il blocco degli annunci funzioni.';

  @override
  String get toastAdBlockerReconnect =>
      'Ad Blocker è attivo. Riconnetti BelNet per iniziare a bloccare gli annunci.';

  @override
  String get toastCheckingLists =>
      'Controllo degli elenchi dei filtri per eventuali aggiornamenti…';

  @override
  String get toastLogsCleared => 'Registri svuotati!';

  @override
  String get toastCopied => 'Copiato negli appunti!';

  @override
  String get toastInvalidExitNode => 'Inserisci un nodo di uscita valido';

  @override
  String get errorNoInternetTitle => 'Nessuna connessione internet';

  @override
  String get errorNoInternetMessage =>
      'Non sei connesso a Internet. Assicurati che il Wi-Fi o i dati mobili siano attivi.';

  @override
  String get errorBootstrapDownload =>
      'Impossibile scaricare il bootstrap di rete.';

  @override
  String get errorExitTunnelNotReady => 'Il tunnel di uscita non era pronto';

  @override
  String get errorServiceNotStarted =>
      'Impossibile avviare il servizio BelNet.';

  @override
  String get errorCouldNotConnect => 'Impossibile connettersi';

  @override
  String mapIpVisible(String ip) {
    return 'Il tuo indirizzo IP $ip è visibile';
  }

  @override
  String get mapIpAddressVisible => 'Il tuo indirizzo IP è visibile';

  @override
  String get mapLocationUnavailable => 'Posizione non disponibile';

  @override
  String get mapUnavailable => 'Mappa non disponibile';

  @override
  String get statusFailed => 'Fallito';

  @override
  String get statusNotProtected => 'Non protetto';

  @override
  String get statusExposed => 'Esposto';

  @override
  String get statusConnectionFailed => 'Connessione fallita';

  @override
  String get statusSelectedNotConnected => 'Selezionato, non connesso';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Riconnetti BelNet per attivare · $n domini';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Elenco base integrato ($n domini) · Scarica gli elenchi completi quando sei online · Tocca per riprovare · Ultimo aggiornamento non riuscito';
  }

  @override
  String get analyticsNoLogs => 'Nessun registro ancora disponibile';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Lingua del dispositivo ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privacy e protezione';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count bloccati in questa sessione';
  }

  @override
  String get settingsHops => 'Salti';

  @override
  String get settingsHopsLiveSeePaths =>
      'Live · vedi i percorsi dei masternode';

  @override
  String get settingsHopsLiveBuilding => 'Live · percorsi in costruzione';

  @override
  String get settingsHopsDescription =>
      'Masternode attraverso cui passa il tuo traffico';

  @override
  String settingsShareMessage(String url) {
    return 'Ciao, uso BelNet per navigare in modo riservato. Provalo anche tu! Scaricalo da $url';
  }

  @override
  String get languageUseDevice => 'Usa la lingua del dispositivo';

  @override
  String get languageNoMatch => 'Nessuna lingua corrispondente';

  @override
  String get hopsLiveBadge => 'LIVE';

  @override
  String get hopsLive => 'Live';

  @override
  String get hopsSeePaths => 'Vedi i percorsi dei masternode';

  @override
  String get hopsPathsBeingBuilt => 'Percorsi in costruzione';

  @override
  String get hopsNotConnectedTitle => 'Non connesso';

  @override
  String get hopsNotConnectedText =>
      'Connettiti per vedere i masternode attraverso cui passa il tuo traffico. I percorsi vengono letti in tempo reale da BelNet durante la connessione e quando sei connesso.';

  @override
  String get hopsFindingMasternodes => 'Ricerca dei masternode…';

  @override
  String get hopsReadingRoutes => 'Lettura dei percorsi…';

  @override
  String get hopsRoutesUnavailable => 'Percorsi non disponibili';

  @override
  String get hopsNotReported =>
      'BelNet non ha comunicato i suoi percorsi in questo momento. Trascina verso il basso per riprovare.';

  @override
  String get hopsPathsAppear =>
      'I percorsi appaiono qui man mano che BelNet li costruisce.';

  @override
  String get hopsTrafficUsesActive => 'Il traffico usa il percorso Attivo';

  @override
  String get hopsUpdatedJustNow => 'aggiornato ora';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'aggiornato $seconds s fa';
  }

  @override
  String get hopsPullToRefresh => 'trascina per aggiornare';

  @override
  String get hopsPathsBuilt => 'Percorsi creati';

  @override
  String get hopsReady => 'Pronti';

  @override
  String get hopsHopsEach => 'Salti per percorso';

  @override
  String get hopsActive => 'Attivo';

  @override
  String get hopsStandby => 'In standby';

  @override
  String get hopsBuilding => 'In costruzione';

  @override
  String hopsPath(int index) {
    return 'Percorso $index';
  }

  @override
  String get hopsYourDevice => 'Il tuo dispositivo';

  @override
  String get hopsTrafficEnters => 'Qui il traffico entra nel tunnel';

  @override
  String get hopsAddressNotReported => 'Indirizzo non comunicato';

  @override
  String hopsRelay(int number) {
    return 'Relay $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Nodo di uscita · qui il traffico raggiunge internet';

  @override
  String get hopsBelnetNetwork => 'Rete BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'Fine del percorso · usato per raggiungere l\'uscita e i servizi';

  @override
  String get adBlockerTurnOnToDownload =>
      'Attiva il blocco annunci per scaricare i suoi elenchi di filtri.';

  @override
  String get adBlockerStatBlocked => 'Annunci e tracker\nbloccati';

  @override
  String get adBlockerStatDomains => 'Domini negli\nelenchi di filtri';

  @override
  String get adBlockerStatDataSaved => 'Dati risparmiati\nin questa sessione';

  @override
  String get adBlockerFilterLists => 'Elenchi di filtri';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Elenchi di filtri ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Controlla aggiornamenti';

  @override
  String get adBlockerListsInfo =>
      'Gli elenchi vengono scaricati una volta e aggiornati automaticamente ogni 24 ore.';

  @override
  String get adBlockerBasicListFailed =>
      'Impossibile scaricare gli elenchi di filtri · in uso un elenco base · tocca ⟳ per riprovare';

  @override
  String get adBlockerBasicListWaiting =>
      'In uso un elenco base finché gli elenchi di filtri non vengono scaricati';

  @override
  String get adBlockerActiveProtecting => 'Attivo · protegge le app connesse';

  @override
  String get adBlockerReconnectToApply => 'Riconnetti BelNet per attivare';

  @override
  String get adBlockerOnWhenConnected =>
      'Attivo · protegge le app quando BelNet è connesso';

  @override
  String get adBlockerSourceDownloading => 'Download in corso…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Download in corso… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'In attesa';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domini';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'aggiornato $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed =>
      'ultimo aggiornamento non riuscito';

  @override
  String get adBlockerSourceFailed => 'Download non riuscito · verrà ritentato';

  @override
  String get adBlockerSourceNotDownloaded => 'Non ancora scaricato';

  @override
  String get timeJustNow => 'proprio ora';

  @override
  String timeMinutesAgo(int n) {
    return '$n min fa';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n h fa';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n g fa';
  }

  @override
  String get homeProtection => 'PROTEZIONE';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Per favore, disconnetti BelNet per attivare o disattivare $feature.';
  }

  @override
  String get commonRetry => 'Riprova';

  @override
  String get exitNodeLoadFailed => 'Impossibile caricare i nodi di uscita';
}
