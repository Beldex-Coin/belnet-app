// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get welcomeTagline => 'VPN แบบกระจายศูนย์โดย Beldex';

  @override
  String get welcomeDescription =>
      'การรับส่งข้อมูลของคุณจะส่งผ่าน Beldex Masternodes ดังนั้นจึงไม่มีใครสามารถเห็นได้ว่าคุณไปที่ไหนบ้าง';

  @override
  String get welcomeNext => 'ต่อไป';

  @override
  String get homeConnect => 'เชื่อมต่อ';

  @override
  String get homeAddExitNode => 'เพิ่มโหนดทางออก';

  @override
  String get homeStatus => 'สถานะ';

  @override
  String get homeConnecting => 'ก าลังเชื่อมต่อ';

  @override
  String get homeConnected => 'เชื่อมต่อแล้ว';

  @override
  String get homeDisconnected => 'ตัดการเชื่อมต่อ';

  @override
  String get homeUpload => 'อัปโหลด';

  @override
  String get homeDownload => 'ดาวน์โหลด';

  @override
  String get homeFetchingCountry => 'กำลังดึงข้อมูลประเทศ…';

  @override
  String get homeDisconnectingEllipsis => 'กำลังตัดการเชื่อมต่อ…';

  @override
  String get homeYourLocation => 'ตำแหน่งของคุณ';

  @override
  String get homeLocation => 'ที่ตั้ง';

  @override
  String get homeVpnExitServer => 'เซิร์ฟเวอร์ทางออก VPN';

  @override
  String get homeConnectButton => 'เชื่อมต่อ';

  @override
  String get homeConnectingButton => 'ก าลังเชื่อมต่อ';

  @override
  String get homeDisconnectButton => 'ตัดการเชื่อมต่อ';

  @override
  String get homeDisconnectingButton => 'การตัดการเชื่อมต่อ';

  @override
  String get homeSession => 'เซสชัน';

  @override
  String get homeDownloadLabel => 'ดาวน์โหลด';

  @override
  String get homeUploadLabel => 'อัปโหลด';

  @override
  String get changeNodeTitle => 'เปลี่ยนโหนด';

  @override
  String get changeNodeBeldexNodes => 'โหนดเบลเด็กซ์';

  @override
  String get changeNodeContributorNodes => 'โหนดผู้มีส่วนร่วม';

  @override
  String get changeNodeSwitched => 'การเปลี่ยนโหนดทางออกสำเร็จแล้ว';

  @override
  String get changeNodeSwitchTitle => 'สวิตช์โหนด';

  @override
  String get changeNodeSwitchConfirm =>
      'คุณต้องการสลับกับโหนดที่เลือกไว้หรือไม่?';

  @override
  String get commonOk => 'ตกลง';

  @override
  String get commonCancel => 'ยกเลิก';

  @override
  String get addExitNodeTitle => 'เพิ่มโหนดทางออก';

  @override
  String get addExitNodeExitNode => 'โหนดทางออก';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'โหนดทางออกต้องไม่ว่างเปล่า';

  @override
  String get addExitNodeInvalid => 'โปรดป้อนโหนดทางออกที่ถูกต้อง';

  @override
  String get addExitNodeInvalidDns => 'โปรดป้อน DNS ที่ถูกต้อง';

  @override
  String get analyticsTitle => 'การวิเคราะห์ข้อมูล';

  @override
  String get analyticsIpAddress => 'ที่อยู่ IP';

  @override
  String get analyticsMyIp => 'IP ของฉัน';

  @override
  String get analyticsVpnIp => 'IP VPN';

  @override
  String get analyticsDownload => 'ดาวน์โหลด';

  @override
  String get analyticsUpload => 'อัปโหลด';

  @override
  String get analyticsMinuteAgo => 'เมื่อสักครู่ที่แล้ว';

  @override
  String get analyticsNow => 'ตอนนี้';

  @override
  String get analyticsLogs => 'บันทึก';

  @override
  String get analyticsClear => 'ล้าง';

  @override
  String get analyticsCopy => 'สำเนา';

  @override
  String get analyticsCopied => 'คัดลอกแล้ว';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsGeneral => 'ทั่วไป';

  @override
  String get settingsDarkTheme => 'ธีมสีเข้ม';

  @override
  String get settingsSplitTunneling => 'การแยกอุโมงค์';

  @override
  String get settingsOn => 'เปิด';

  @override
  String get settingsOff => 'ปิด';

  @override
  String get splitTunnelingSearchApps => 'แอปค้นหา';

  @override
  String get splitTunnelingShowSystemApps => 'แสดงแอปพลิเคชันระบบ';

  @override
  String get splitTunnelingIncludedApps => 'แอปที่รวมอยู่';

  @override
  String get splitTunnelingNoApps => 'ไม่พบแอปพลิเคชันใดๆ สำหรับชื่อนี้!';

  @override
  String get settingsAutoConnect => 'เชื่อมต่ออัตโนมัติ';

  @override
  String get settingsAdBlocker => 'ตัวบล็อกโฆษณา';

  @override
  String get adBlockerDescription =>
      'บล็อกโฆษณาและโดเมนติดตามที่รู้จักในแอปต่างๆ ที่เชื่อมต่อผ่าน BelNet';

  @override
  String get adBlockerDisconnectFirst =>
      'โปรดตัดการเชื่อมต่อ BelNet เพื่อเปิดหรือปิดโปรแกรมบล็อกโฆษณา';

  @override
  String get adBlockerChangeFailed =>
      'ไม่สามารถเปลี่ยนการตั้งค่าตัวบล็อกโฆษณาได้ โปรดลองอีกครั้ง';

  @override
  String get adBlockerPrivateDnsOn =>
      'Android Private DNS เปิดใช้งานอยู่: ปิดใช้งานในตั้งค่า Android เพื่อบล็อกโฆษณา';

  @override
  String get adBlockerDownloadingLists => 'กำลังดาวน์โหลดรายการตัวกรอง…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'รายการพื้นฐานที่สร้างไว้แล้ว ($domains) · รายการทั้งหมดจะถูกดาวน์โหลดเมื่อออนไลน์ · แตะเพื่อลองใหม่อีกครั้ง';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'ใช้งานอยู่ · บล็อก $blocked รายการ · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'เชื่อมต่อ BelNet อีกครั้งเพื่อเปิดใช้งาน · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'ใช้ได้เมื่อเชื่อมต่อ BelNet แล้ว · อัปเดตแล้ว ล้มเหลว';

  @override
  String get adBlockerDisableMalwareFirst =>
      'ปิดใช้งานโปรแกรมบล็อกมัลแวร์เพื่อเปิดใช้งานโปรแกรมบล็อกโฆษณา';

  @override
  String get adBlockerAdsTrackers => 'โฆษณาและตัวติดตาม';

  @override
  String get settingsBlockMalware => 'บล็อกมัลแวร์';

  @override
  String get settingsBlockMalwareDescription =>
      'บล็อกเว็บไซต์ที่เป็นอันตรายและเว็บไซต์สำหรับผู้ใหญ่สำหรับแอปที่เชื่อมต่อผ่าน BelNet';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'โปรดตัดการเชื่อมต่อ BelNet เพื่อเปิดหรือปิดฟังก์ชันบล็อกมัลแวร์';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'ไม่สามารถเปลี่ยนการตั้งค่าการบล็อกมัลแวร์ได้ โปรดลองอีกครั้ง';

  @override
  String get blockMalwareSitesLabel =>
      'เว็บไซต์ที่เป็นอันตรายและเว็บไซต์หลอกลวง';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'ปิดใช้งานโปรแกรมบล็อกโฆษณาเพื่อเปิดใช้งานการบล็อกมัลแวร์';

  @override
  String get languageAppLanguage => 'ภาษาของแอป';

  @override
  String get languageChoose => 'เลือกภาษา';

  @override
  String get languageSearchHint => 'ค้นหาภาษา';

  @override
  String get settingsInvitePeople => 'เชิญผู้คน';

  @override
  String get settingsReportIssue => 'รายงานปัญหา';

  @override
  String get settingsAboutApp => 'เกี่ยวกับแอป';

  @override
  String get settingsAbout => 'เกี่ยวกับ';

  @override
  String get aboutHeader => 'เกี่ยวกับเบลเน็ต';

  @override
  String get aboutBody =>
      'เกี่ยวกับ BelNet\n\nBelNet คือบริการ VPN แบบกระจายศูนย์ที่สร้างขึ้นบนเครือข่าย Beldex dVPN ของ BelNet ใช้มาสเตอร์โนดของ Beldex ในการกำหนดเส้นทางการเชื่อมต่อของคุณ\n\nมีการใช้โปรโตคอลการกำหนดเส้นทางแบบ Onion ที่เป็นเอกลักษณ์เพื่อเข้ารหัสและกำหนดเส้นทางข้อมูลของคุณ\n\nโหนดทางออกคืออะไร?\nโหนดทางออกบนเครือข่าย Beldex ช่วยให้คุณท่องอินเทอร์เน็ตได้โดยไม่ต้องเปิดเผยที่อยู่ IP ของคุณ นอกจากนี้ยังซ่อนตำแหน่งทางภูมิศาสตร์ของคุณด้วย\n\nBelNet มีประโยชน์หลายอย่าง และที่สำคัญที่สุดคือ\n\nการปลดบล็อกเนื้อหา: เว็บไซต์บางแห่งอาจถูกบล็อกในภูมิภาคของคุณ BelNet สามารถใช้เพื่อปลดบล็อกเว็บไซต์เหล่านี้ได้ ตัวอย่างเช่น แพลตฟอร์มสตรีมมิ่งอาจถูกจำกัดในภูมิภาคของคุณ ด้วย BelNet คุณสามารถปลดบล็อกเว็บไซต์นี้ ชำระค่าบริการสตรีมมิ่ง และเพลิดเพลินกับการรับชมเนื้อหาที่คุณชื่นชอบได้!\n\nการปกปิด IP และตำแหน่งของคุณ: เว็บไซต์ที่คุณเยี่ยมชมจะเห็นเฉพาะที่อยู่ IP ของโหนดทางออกเท่านั้น ในขณะที่ IP ของคุณยังคงถูกซ่อนไว้ นอกจากนี้ยังซ่อน IP ของคุณจากผู้ให้บริการอินเทอร์เน็ต (ISP) ผู้ให้บริการเครือข่ายมือถือ และแม้แต่หน่วยงานกำกับดูแลที่คอยสอดส่อง กิจกรรมออนไลน์ของคุณจึงเป็นนิรนามอย่างแท้จริง!\n\nความปลอดภัย: คุณได้รับการปกป้องจากแฮกเกอร์และผู้ไม่ประสงค์ดีที่พยายามขโมยข้อมูลของคุณ เนื่องจากข้อมูลทั้งหมดเกี่ยวกับคุณยังคงเป็นความลับเมื่อคุณกำลังท่องเว็บ จึงมีโอกาสน้อยมากที่ผู้ไม่ประสงค์ดีจะขโมยข้อมูลส่วนบุคคลและข้อมูลที่เป็นความลับของคุณ\n\nปกป้องตัวตนของคุณ: การปกปิด IP ของคุณยังช่วยปกป้องตัวตนของคุณทางออนไลน์ ประวัติการท่องเว็บ ประวัติการซื้อ และข้อมูลทางการเงินใดๆ จะมีให้คุณเท่านั้น นั่นหมายความว่า จะไม่มีคุกกี้ ตัวติดตาม และโฆษณาที่เกี่ยวข้องที่ตามคุณไปทุกที่อีกต่อไป\n\nBelNet บล็อกโฆษณาหรือไม่?\nBelNet dVPN มีตัวบล็อกโฆษณาเสริม เมื่อคุณเปิดใช้งาน มันจะบล็อกโฆษณาขณะที่คุณท่องเว็บโดยใช้ BelNet\n\nBelNet ยังซ่อนที่อยู่ IP ของคุณ ดังนั้นประวัติการท่องเว็บของคุณจึงเป็นส่วนตัวจากเว็บไซต์ที่คุณเยี่ยมชมและจากบุคคลที่สาม หากปิดใช้งานตัวบล็อกโฆษณา คุณอาจยังคงเห็นโฆษณา แต่โฆษณาเหล่านั้นจะไม่ขึ้นอยู่กับประวัติการท่องเว็บของคุณ\n\nโหนดทางออกปัจจุบันอยู่ที่ไหน?\n\nปัจจุบันมีโหนดทางออกที่ใช้งานอยู่สามแห่งซึ่งดูแลโดยมูลนิธิ Beldex ตั้งอยู่ในประเทศเนเธอร์แลนด์ (2) และฝรั่งเศส (1)\n\nคุณสามารถตั้งค่าโหนดทางออกได้หรือไม่?\nได้ ทุกคนสามารถตั้งค่าโหนดทางออกได้ ตรวจสอบเว็บไซต์ BelNet สำหรับเอกสารฉบับสมบูรณ์เกี่ยวกับวิธีการตั้งค่าโหนดทางออก\n\nคุณยังสามารถค้นหาคู่มือการตั้งค่าได้ในเอกสารของ Beldex\n\nผู้มีส่วนร่วมในโหนดทางออกจะได้รับรางวัลและโหนดของพวกเขาจะถูกเพิ่มลงในแอป BelNet หากต้องการเพิ่มโหนดทางออกของคุณลงในแอป BelNet โปรดติดต่อ outreach@beldex.io\n\nแอป MN คืออะไร?\nแอป MN คือแอปพลิเคชันแบบกระจายศูนย์ที่โฮสต์บน BelNet\n\nแอป MN เป็นแอปพลิเคชันที่เน้นความเป็นส่วนตัวและไม่รวบรวมหรือเปิดเผยข้อมูลส่วนบุคคลใด ๆ เกี่ยวกับผู้ใช้\n\nสามารถเข้าถึงได้โดยการเชื่อมต่อกับ BelNet เท่านั้น\n\nด้านล่างนี้คือตัวอย่าง MNApp ที่คุณสามารถเข้าถึงได้โดยการเปิดใช้งาน BelNet:\nhttp://explorer.bdx/\n\nBNS Names คืออะไร?\nBNS ย่อมาจาก Beldex Name Service ชื่อ BNS คือชื่อโดเมนที่มนุษย์อ่านได้บน BelNet BNS เป็นบริการชื่อโดเมนแบบกระจายอำนาจ ปราศจากการเซ็นเซอร์ และไม่สามารถหยุดยั้งได้\n\nมีประโยชน์มากมาย ตัวอย่างเช่น ชื่อ BNS สามารถแมปกับ MN Apps เพื่อให้สามารถอ่านและค้นหาได้ง่าย\n\nทีม Beldex กำลังวิจัยความเป็นไปได้ในการแมปชื่อ BNS กับ BChat ID และที่อยู่กระเป๋าเงินของคุณ เพื่อให้คุณสามารถส่งและรับข้อความ รวมถึง BDX ด้วยชื่อ BNS ของคุณได้\n\nชื่อเครือข่าย BNS จะลงท้ายด้วยโดเมนระดับบนสุด .bdx\n\nตัวอย่าง: yourname.bdx\n\nเครดิต: BelNet ใช้โปรโตคอลหลายอย่างที่ออกแบบโดยโครงการโอเพนซอร์ส Tor, I2P และ Lokinet';

  @override
  String get toastBootstrapDownloadFailed =>
      'ไม่สามารถดาวน์โหลดโปรแกรมบูตเครือข่ายได้ โปรดตรวจสอบการเชื่อมต่อของคุณ';

  @override
  String get toastConnectFailed =>
      'ไม่สามารถสร้างการเชื่อมต่อ Belnet ได้ โปรดลองอีกครั้ง';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'โหนดทางออกไม่ถูกต้องหรือไม่สามารถเข้าถึงได้ กำลังเปลี่ยนไปใช้โหนดทางออกเริ่มต้น';

  @override
  String get toastSwitchingDefault => 'เปลี่ยนไปใช้ Exit Node เริ่มต้น';

  @override
  String get toastExitUnreachableReconnecting =>
      'ไม่สามารถเข้าถึงโหนดทางออกได้ กำลังเชื่อมต่อใหม่...';

  @override
  String get toastUnprecedentedTraffic =>
      'ปริมาณการรับส่งข้อมูลสูงผิดปกติบริเวณโหนดทางออก โปรดเปลี่ยนโหนดทางออกแล้วลองใหม่อีกครั้ง';

  @override
  String get toastExitSwitchUnverified =>
      'ไม่สามารถตรวจสอบการสลับโหนดทางออกได้';

  @override
  String get toastNoInternet =>
      'ไม่มีอินเทอร์เน็ต โปรดตรวจสอบให้แน่ใจว่าได้เปิดใช้งาน WiFi/ข้อมูลมือถือแล้ว';

  @override
  String get toastDisconnectToSelect =>
      'โปรดตัดการเชื่อมต่อโหนดปัจจุบันเพื่อเลือกโหนดใหม่';

  @override
  String get toastNodeAlreadySelected =>
      'โหนดนี้ถูกเลือกไว้แล้ว โปรดเลือกโหนดอื่นจากรายการ';

  @override
  String get toastDisconnectForSplitTunneling =>
      'โปรดตัดการเชื่อมต่อโหนดปัจจุบันเพื่อแก้ไขการตั้งค่าการแบ่งอุโมงค์ (split tunneling)';

  @override
  String get toastPrivateDnsProvider =>
      'Android Private DNS ถูกตั้งค่าไว้กับผู้ให้บริการรายใดรายหนึ่ง โปรดปิดใช้งานในตั้งค่า Android เพื่อให้การบล็อกโฆษณาทำงานได้';

  @override
  String get toastAdBlockerReconnect =>
      'โปรแกรมบล็อกโฆษณาเปิดอยู่ โปรดเชื่อมต่อ BelNet อีกครั้งเพื่อเริ่มบล็อกโฆษณา';

  @override
  String get toastCheckingLists => 'กำลังตรวจสอบรายการตัวกรองเพื่อดูการอัปเดต…';

  @override
  String get toastLogsCleared => 'ล้างบันทึกเรียบร้อยแล้ว!';

  @override
  String get toastCopied => 'คัดลอกไปยังคลิปบอร์ดแล้ว!';

  @override
  String get toastInvalidExitNode => 'โปรดป้อนหมายเลขออกที่ถูกต้อง';

  @override
  String get errorNoInternetTitle => 'ไม่มีการเชื่อมต่ออินเทอร์เน็ต';

  @override
  String get errorNoInternetMessage =>
      'คุณไม่ได้เชื่อมต่ออินเทอร์เน็ต โปรดตรวจสอบให้แน่ใจว่าได้เปิดใช้งาน Wi-Fi/ข้อมูลมือถือแล้ว';

  @override
  String get errorBootstrapDownload =>
      'ไม่สามารถดาวน์โหลด Network bootstrap ได้';

  @override
  String get errorExitTunnelNotReady => 'อุโมงค์ทางออกยังสร้างไม่เสร็จ';

  @override
  String get errorServiceNotStarted => 'ไม่สามารถเริ่มต้นบริการ BelNet ได้';

  @override
  String get errorCouldNotConnect => 'ไม่สามารถเชื่อมต่อได้';

  @override
  String mapIpVisible(String ip) {
    return 'ที่อยู่ IP ของคุณ $ip สามารถมองเห็นได้';
  }

  @override
  String get mapIpAddressVisible => 'ที่อยู่ IP ของคุณสามารถมองเห็นได้';

  @override
  String get mapLocationUnavailable => 'ไม่สามารถระบุตำแหน่งได้';

  @override
  String get mapUnavailable => 'แผนที่ไม่พร้อมใช้งาน';

  @override
  String get statusFailed => 'ล้มเหลว';

  @override
  String get statusNotProtected => 'ไม่ได้รับการคุ้มครอง';

  @override
  String get statusExposed => 'ถูกเปิดเผย';

  @override
  String get statusConnectionFailed => 'การเชื่อมต่อล้มเหลว';

  @override
  String get statusSelectedNotConnected => 'เลือกแล้ว แต่ไม่ได้เชื่อมต่อ';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'เชื่อมต่อ BelNet อีกครั้งเพื่อเปิดใช้งานโดเมน $n';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'รายการพื้นฐานในตัว (โดเมน $n โดเมน) · ดาวน์โหลดรายการทั้งหมดเมื่อออนไลน์ · แตะเพื่อลองใหม่ · การอัปเดตครั้งล่าสุดล้มเหลว';
  }

  @override
  String get analyticsNoLogs => 'ยังไม่มีบันทึกใดๆ';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String settingsDeviceLanguage(String language) {
    return 'ภาษาของอุปกรณ์ ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'ความเป็นส่วนตัวและการป้องกัน';

  @override
  String settingsBlockedThisSession(String count) {
    return 'บล็อกแล้ว $count รายการในเซสชันนี้';
  }

  @override
  String get settingsHops => 'ฮอป';

  @override
  String get settingsHopsLiveSeePaths => 'สด · ดูเส้นทางมาสเตอร์โหนดของคุณ';

  @override
  String get settingsHopsLiveBuilding => 'สด · กำลังสร้างเส้นทาง';

  @override
  String get settingsHopsDescription => 'มาสเตอร์โหนดที่ทราฟฟิกของคุณผ่าน';

  @override
  String settingsShareMessage(String url) {
    return 'สวัสดี ฉันใช้ BelNet เพื่อท่องเว็บอย่างเป็นส่วนตัว ลองใช้ดูสิ! ดาวน์โหลดได้ที่ $url';
  }

  @override
  String get languageUseDevice => 'ใช้ภาษาของอุปกรณ์';

  @override
  String get languageNoMatch => 'ไม่พบภาษาที่ตรงกัน';

  @override
  String get hopsLiveBadge => 'สด';

  @override
  String get hopsLive => 'สด';

  @override
  String get hopsSeePaths => 'ดูเส้นทางมาสเตอร์โหนดของคุณ';

  @override
  String get hopsPathsBeingBuilt => 'กำลังสร้างเส้นทาง';

  @override
  String get hopsNotConnectedTitle => 'ไม่ได้เชื่อมต่อ';

  @override
  String get hopsNotConnectedText =>
      'เชื่อมต่อเพื่อดูมาสเตอร์โหนดที่ทราฟฟิกของคุณผ่าน เส้นทางจะอ่านแบบสดจาก BelNet ขณะกำลังเชื่อมต่อและเมื่อเชื่อมต่อแล้ว';

  @override
  String get hopsFindingMasternodes => 'กำลังค้นหามาสเตอร์โหนด…';

  @override
  String get hopsReadingRoutes => 'กำลังอ่านเส้นทาง…';

  @override
  String get hopsRoutesUnavailable => 'เส้นทางไม่พร้อมใช้งาน';

  @override
  String get hopsNotReported =>
      'BelNet ไม่ได้รายงานเส้นทางเมื่อสักครู่ ดึงลงเพื่อลองอีกครั้ง';

  @override
  String get hopsPathsAppear => 'เส้นทางจะปรากฏที่นี่เมื่อ BelNet สร้างขึ้น';

  @override
  String get hopsTrafficUsesActive => 'ทราฟฟิกใช้เส้นทางที่ใช้งานอยู่';

  @override
  String get hopsUpdatedJustNow => 'อัปเดตเมื่อสักครู่';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'อัปเดตเมื่อ $seconds วินาทีที่แล้ว';
  }

  @override
  String get hopsPullToRefresh => 'ดึงเพื่อรีเฟรช';

  @override
  String get hopsPathsBuilt => 'เส้นทางที่สร้างแล้ว';

  @override
  String get hopsReady => 'พร้อม';

  @override
  String get hopsHopsEach => 'ฮอปต่อเส้นทาง';

  @override
  String get hopsActive => 'ใช้งานอยู่';

  @override
  String get hopsStandby => 'สแตนด์บาย';

  @override
  String get hopsBuilding => 'กำลังสร้าง';

  @override
  String hopsPath(int index) {
    return 'เส้นทาง $index';
  }

  @override
  String get hopsYourDevice => 'อุปกรณ์ของคุณ';

  @override
  String get hopsTrafficEnters => 'ทราฟฟิกเข้าสู่อุโมงค์ที่นี่';

  @override
  String get hopsAddressNotReported => 'ไม่ได้รายงานที่อยู่';

  @override
  String hopsRelay(int number) {
    return 'รีเลย์ $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'โหนดทางออก · ทราฟฟิกไปถึงอินเทอร์เน็ตที่นี่';

  @override
  String get hopsBelnetNetwork => 'เครือข่าย BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'ปลายเส้นทาง · ใช้เพื่อไปยังทางออกและบริการ';

  @override
  String get adBlockerTurnOnToDownload =>
      'เปิดตัวบล็อกโฆษณาเพื่อดาวน์โหลดรายการตัวกรอง';

  @override
  String get adBlockerStatBlocked => 'โฆษณาและตัวติดตาม\nที่บล็อก';

  @override
  String get adBlockerStatDomains => 'โดเมนใน\nรายการตัวกรอง';

  @override
  String get adBlockerStatDataSaved => 'ข้อมูลที่ประหยัด\nในเซสชันนี้';

  @override
  String get adBlockerFilterLists => 'รายการตัวกรอง';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'รายการตัวกรอง ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'ตรวจหาการอัปเดต';

  @override
  String get adBlockerListsInfo =>
      'รายการจะดาวน์โหลดครั้งเดียวและอัปเดตอัตโนมัติทุก 24 ชั่วโมง';

  @override
  String get adBlockerBasicListFailed =>
      'ดาวน์โหลดรายการตัวกรองไม่ได้ · กำลังใช้รายการพื้นฐาน · แตะ ⟳ เพื่อลองใหม่';

  @override
  String get adBlockerBasicListWaiting =>
      'กำลังใช้รายการพื้นฐานจนกว่าจะดาวน์โหลดรายการตัวกรองเสร็จ';

  @override
  String get adBlockerActiveProtecting => 'ใช้งานอยู่ · ปกป้องแอปที่เชื่อมต่อ';

  @override
  String get adBlockerReconnectToApply =>
      'เชื่อมต่อ BelNet ใหม่เพื่อเปิดใช้งาน';

  @override
  String get adBlockerOnWhenConnected =>
      'เปิด · ปกป้องแอปเมื่อเชื่อมต่อ BelNet';

  @override
  String get adBlockerSourceDownloading => 'กำลังดาวน์โหลด…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'กำลังดาวน์โหลด… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'กำลังรอ';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count โดเมน';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'อัปเดต$ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'การอัปเดตล่าสุดล้มเหลว';

  @override
  String get adBlockerSourceFailed => 'ดาวน์โหลดล้มเหลว · จะลองใหม่';

  @override
  String get adBlockerSourceNotDownloaded => 'ยังไม่ได้ดาวน์โหลด';

  @override
  String get timeJustNow => 'เมื่อสักครู่';

  @override
  String timeMinutesAgo(int n) {
    return '$n นาทีที่แล้ว';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n ชม. ที่แล้ว';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n วันที่แล้ว';
  }

  @override
  String get homeProtection => 'การป้องกัน';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'โปรดตัดการเชื่อมต่อ BelNet เพื่อเปิดหรือปิด$feature';
  }

  @override
  String get commonRetry => 'ลองอีกครั้ง';

  @override
  String get exitNodeLoadFailed => 'ไม่สามารถโหลดโหนดทางออกได้';
}
