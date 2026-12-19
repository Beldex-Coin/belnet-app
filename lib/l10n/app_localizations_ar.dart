// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get welcomeTagline => 'شبكة VPN لامركزية من Beldex';

  @override
  String get welcomeDescription =>
      'تمر حركة مرور البيانات الخاصة بك عبر عقد Beldex الرئيسية، لذلك لا يمكن لأحد أن يرى إلى أين تذهب';

  @override
  String get welcomeNext => 'التالي';

  @override
  String get homeConnect => 'يتصل';

  @override
  String get homeAddExitNode => 'أضف عقدة خروج';

  @override
  String get homeStatus => 'حالة';

  @override
  String get homeConnecting => 'الاتصال';

  @override
  String get homeConnected => 'متصل';

  @override
  String get homeDisconnected => 'غير متصل';

  @override
  String get homeUpload => 'رفع';

  @override
  String get homeDownload => 'تحميل';

  @override
  String get homeFetchingCountry => 'بلد جذاب...';

  @override
  String get homeDisconnectingEllipsis => 'جارٍ قطع الاتصال...';

  @override
  String get homeYourLocation => 'موقعك';

  @override
  String get homeLocation => 'موقع';

  @override
  String get homeVpnExitServer => 'خادم خروج VPN';

  @override
  String get homeConnectButton => 'يتصل';

  @override
  String get homeConnectingButton => 'التواصل';

  @override
  String get homeDisconnectButton => 'قطع الاتصال';

  @override
  String get homeDisconnectingButton => 'قطع الاتصال';

  @override
  String get homeSession => 'حصة';

  @override
  String get homeDownloadLabel => 'تحميل';

  @override
  String get homeUploadLabel => 'رفع';

  @override
  String get changeNodeTitle => 'تغيير العقدة';

  @override
  String get changeNodeBeldexNodes => 'عقد بيلدكس';

  @override
  String get changeNodeContributorNodes => 'عقد المساهمين';

  @override
  String get changeNodeSwitched => 'تم تبديل عقدة الخروج بنجاح';

  @override
  String get changeNodeSwitchTitle => 'عقدة التبديل';

  @override
  String get changeNodeSwitchConfirm => 'هل تريد التبديل مع العقدة المحددة؟';

  @override
  String get commonOk => 'نعم';

  @override
  String get commonCancel => 'يلغي';

  @override
  String get addExitNodeTitle => 'أضف عقدة خروج';

  @override
  String get addExitNodeExitNode => 'عقدة الخروج';

  @override
  String get addExitNodeDns => 'نظام أسماء النطاقات (DNS)';

  @override
  String get addExitNodeEmpty => 'يجب ألا تكون عقدة الخروج فارغة';

  @override
  String get addExitNodeInvalid => 'الرجاء إدخال عقدة خروج صالحة';

  @override
  String get addExitNodeInvalidDns => 'يرجى إدخال نظام أسماء نطاقات (DNS) صالح';

  @override
  String get analyticsTitle => 'التحليلات';

  @override
  String get analyticsIpAddress => 'عنوان IP';

  @override
  String get analyticsMyIp => 'عنوان IP الخاص بي';

  @override
  String get analyticsVpnIp => 'عنوان IP الخاص بشبكة VPN';

  @override
  String get analyticsDownload => 'تحميل';

  @override
  String get analyticsUpload => 'رفع';

  @override
  String get analyticsMinuteAgo => 'قبل دقيقة';

  @override
  String get analyticsNow => 'الآن';

  @override
  String get analyticsLogs => 'سجلات';

  @override
  String get analyticsClear => 'واضح';

  @override
  String get analyticsCopy => 'ينسخ';

  @override
  String get analyticsCopied => 'تم النسخ';

  @override
  String get settingsTitle => 'إعدادات';

  @override
  String get settingsGeneral => 'عام';

  @override
  String get settingsDarkTheme => 'الوضع الداكن';

  @override
  String get settingsSplitTunneling => 'النفق المنفصل';

  @override
  String get settingsOn => 'مفعّل';

  @override
  String get settingsOff => 'متوقف';

  @override
  String get splitTunnelingSearchApps => 'تطبيقات البحث';

  @override
  String get splitTunnelingShowSystemApps => 'عرض تطبيقات النظام';

  @override
  String get splitTunnelingIncludedApps => 'التطبيقات المضمنة';

  @override
  String get splitTunnelingNoApps => 'لم يتم العثور على أي تطبيقات بهذا الاسم!';

  @override
  String get settingsAutoConnect => 'الاتصال التلقائي';

  @override
  String get settingsAdBlocker => 'مانع الإعلانات';

  @override
  String get adBlockerDescription =>
      'حظر الإعلانات ومواقع التتبع المعروفة عبر التطبيقات المتصلة من خلال BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'يرجى فصل خدمة BelNet لتشغيل أو إيقاف مانع الإعلانات.';

  @override
  String get adBlockerChangeFailed =>
      'تعذر تغيير إعدادات مانع الإعلانات. يرجى المحاولة مرة أخرى.';

  @override
  String get adBlockerPrivateDnsOn =>
      'نظام أسماء النطاقات الخاص بنظام Android مُفعّل: قم بإيقاف تشغيله في إعدادات Android حتى يتم حظر الإعلانات';

  @override
  String get adBlockerDownloadingLists => 'جارٍ تنزيل قوائم التصفية...';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'قائمة أساسية مدمجة ($domains) · تنزيل القوائم الكاملة عند الاتصال بالإنترنت · انقر لإعادة المحاولة';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'نشط · تم حظر $blocked · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'أعد الاتصال بشبكة BelNet لتفعيل $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'ينطبق عند الاتصال بشبكة BelNet · تم التحديث، فشل';

  @override
  String get adBlockerDisableMalwareFirst =>
      'قم بتعطيل البرامج الضارة لحظر الإعلانات لتمكين مانع الإعلانات';

  @override
  String get adBlockerAdsTrackers => 'الإعلانات والمتتبعات';

  @override
  String get settingsBlockMalware => 'حظر البرامج الضارة';

  @override
  String get settingsBlockMalwareDescription =>
      'قم بحظر المواقع الإلكترونية الضارة والمخصصة للبالغين للتطبيقات المتصلة عبر شبكة BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'يرجى فصل خدمة BelNet لتشغيل أو إيقاف حظر البرامج الضارة.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'تعذر تغيير إعداد حظر البرامج الضارة. يرجى المحاولة مرة أخرى.';

  @override
  String get blockMalwareSitesLabel =>
      'المواقع الخبيثة ومواقع التصيد الاحتيالي';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'قم بتعطيل مانع الإعلانات لتمكين حظر البرامج الضارة';

  @override
  String get languageAppLanguage => 'لغة التطبيق';

  @override
  String get languageChoose => 'اختر اللغة';

  @override
  String get languageSearchHint => 'لغة البحث';

  @override
  String get settingsInvitePeople => 'ادعُ الناس';

  @override
  String get settingsReportIssue => 'الإبلاغ عن مشكلة';

  @override
  String get settingsAboutApp => 'حول التطبيق';

  @override
  String get settingsAbout => 'عن';

  @override
  String get aboutHeader => 'نبذة عن بيلنت';

  @override
  String get aboutBody =>
      'نبذة عن BelNet\n\nBelNet هي خدمة VPN لامركزية مبنية على شبكة Beldex. تستخدم BelNet dVPN عقد Beldex الرئيسية لتوجيه اتصالك.\n\nيتم استخدام بروتوكول توجيه البصل الفريد لتشفير بياناتك وتوجيهها.\n\nما هي عقد الخروج؟\n\nتساعدك عقد الخروج على شبكة Beldex في تصفح الإنترنت دون الكشف عن عنوان IP الخاص بك، كما أنها تخفي موقعك الجغرافي.\n\nلـ BelNet استخدامات عديدة، من أهمها:\n\nفتح المحتوى المحظور: قد تكون بعض المواقع الإلكترونية محظورة في منطقتك. يمكن استخدام BelNet لفتح هذه المواقع. على سبيل المثال، قد تكون منصة بث محظورة في منطقتك. مع BelNet، يمكنك فتح هذا الموقع، والاشتراك في خدمة البث، والاستمتاع بمشاهدة المحتوى الذي تحبه!\n\nإخفاء عنوان IP وموقعك: لا ترى المواقع التي تزورها سوى عنوان IP الخاص بعقدة الخروج، بينما يبقى عنوان IP الخاص بك مخفيًا. كما أنه مخفي عن مزود خدمة الإنترنت (ISP) ومشغل شبكة الهاتف المحمول، وحتى عن الجهات التنظيمية المتطفلة. نشاطك على الإنترنت يبقى مجهول الهوية تمامًا!\n\nالأمان: أنت محمي من المتسللين والجهات الخبيثة التي تحاول سرقة معلوماتك. نظرًا لأن جميع بياناتك تبقى سرية أثناء تصفحك للإنترنت، فإن فرص الجهات الخبيثة في سرقة معلوماتك الشخصية والسرية ضئيلة للغاية.\n\nحماية هويتك: إخفاء عنوان IP الخاص بك يحمي هويتك على الإنترنت أيضًا. سجل تصفحك، وسجل مشترياتك، وأي معلومات مالية متاحة لك وحدك. هذا يعني أنه لن تظهر لك ملفات تعريف الارتباط، أو أدوات التتبع، أو الإعلانات المزعجة أينما كنت.\n\nهل يحجب BelNet الإعلانات؟\n\nيتضمن BelNet dVPN مانع إعلانات اختياريًا. عند تفعيله، يحجب الإعلانات أثناء تصفحك باستخدام BelNet.\n\nيخفي BelNet أيضًا عنوان IP الخاص بك، لذا يبقى سجل تصفحك خاصًا بالمواقع التي تزورها وبالجهات الخارجية. إذا كان مانع الإعلانات معطلاً، فقد ترى إعلانات، لكنها لن تكون مبنية على سجل تصفحك.\n\nأين تقع نقاط الخروج الحالية؟ توجد حاليًا ثلاث عقد خروج نشطة تديرها مؤسسة Beldex. تقع اثنتان منها في هولندا وواحدة في فرنسا.\n\nهل يُمكن إنشاء عقدة خروج؟\n\nنعم، يُمكن لأي شخص إنشاء عقدة خروج. يُرجى مراجعة موقع BelNet الإلكتروني للاطلاع على التوثيق الكامل لكيفية إنشاء عقدة خروج.\n\nكما يُمكنكم العثور على دليل الإعداد ضمن وثائق Beldex.\n\nسيتم مكافأة المساهمين في عقد الخروج، وستُضاف عقدتهم إلى تطبيق BelNet. لإضافة عقدة الخروج الخاصة بكم إلى تطبيق BelNet، يُرجى التواصل عبر البريد الإلكتروني outreach@beldex.io.\n\nما هي تطبيقات MN؟\n\nتطبيقات MN هي تطبيقات لامركزية مُستضافة على BelNet.\n\nتُركز تطبيقات MN على الحفاظ على سرية المعلومات، ولا تجمع أو تكشف أي معلومات شخصية عن المستخدم.\n\nلا يُمكن الوصول إليها إلا من خلال الاتصال بشبكة BelNet.\n\nفيما يلي مثال لتطبيق MNApp يمكنك الوصول إليه بتفعيل BelNet:\n\nhttp://explorer.bdx/\n\nما هي أسماء BNS؟\n\nBNS اختصار لخدمة أسماء Beldex. أسماء BNS هي أسماء نطاقات سهلة القراءة على BelNet. BNS خدمة أسماء نطاقات لا مركزية وخالية من الرقابة، ولا يمكن إيقافها.\n\nتتمتع بالعديد من الميزات. على سبيل المثال، يمكن ربط أسماء BNS بتطبيقات MN لتسهيل قراءتها واكتشافها.\n\nيبحث فريق Beldex إمكانية ربط أسماء BNS بمعرفات BChat وعنوان محفظتك، بحيث يمكنك إرسال واستقبال الرسائل، بالإضافة إلى BDX، باستخدام اسم BNS الخاص بك.\n\nتنتهي أسماء BNS بنطاق المستوى الأعلى .bdx\n\nمثال: yourname.bdx\n\nشكر وتقدير: يستخدم BelNet العديد من البروتوكولات التي صممتها مشاريع المصادر المفتوحة Tor وI2P وLokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'تعذر تنزيل برنامج التمهيد عبر الشبكة - تحقق من اتصالك';

  @override
  String get toastConnectFailed =>
      'تعذر إنشاء اتصال Belnet. يرجى المحاولة مرة أخرى.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'عقدة الخروج غير صالحة أو غير قابلة للوصول. جارٍ التبديل إلى عقدة الخروج الافتراضية.';

  @override
  String get toastSwitchingDefault => 'التبديل إلى عقدة الخروج الافتراضية';

  @override
  String get toastExitUnreachableReconnecting =>
      'تعذر الوصول إلى عقدة الخروج، جارٍ إعادة الاتصال...';

  @override
  String get toastUnprecedentedTraffic =>
      'ازدحام مروري غير مسبوق مع عقدة الخروج. يرجى تغيير عقدة الخروج وإعادة المحاولة.';

  @override
  String get toastExitSwitchUnverified => 'تعذر التحقق من مفتاح عقدة الخروج';

  @override
  String get toastNoInternet =>
      'لا يوجد اتصال بالإنترنت. تأكد من تشغيل الواي فاي/بيانات الهاتف المحمول.';

  @override
  String get toastDisconnectToSelect =>
      'يرجى فصل العقدة الحالية لتحديد العقدة الجديدة';

  @override
  String get toastNodeAlreadySelected =>
      'هذه العقدة محددة بالفعل. يرجى تحديد عقدة أخرى من القائمة.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'يرجى فصل العقدة الحالية لتعديل إعدادات النفق المنقسم.';

  @override
  String get toastPrivateDnsProvider =>
      'تم ضبط نظام أسماء النطاقات الخاص بنظام Android على مزود خدمة: قم بإيقاف تشغيله في إعدادات Android لكي يعمل حظر الإعلانات.';

  @override
  String get toastAdBlockerReconnect =>
      'تم تفعيل مانع الإعلانات. أعد الاتصال بشبكة BelNet لبدء حجب الإعلانات.';

  @override
  String get toastCheckingLists =>
      'جارٍ التحقق من قوائم التصفية بحثًا عن التحديثات...';

  @override
  String get toastLogsCleared => 'تم مسح السجلات!';

  @override
  String get toastCopied => 'تم نسخها إلى الحافظة!';

  @override
  String get toastInvalidExitNode => 'يرجى إدخال عقدة خروج صالحة';

  @override
  String get errorNoInternetTitle => 'لا يوجد اتصال بالإنترنت';

  @override
  String get errorNoInternetMessage =>
      'أنت غير متصل بالإنترنت. تأكد من تشغيل الواي فاي/بيانات الهاتف المحمول.';

  @override
  String get errorBootstrapDownload => 'تعذر تنزيل برنامج تشغيل الشبكة';

  @override
  String get errorExitTunnelNotReady => 'لم يصبح نفق الخروج جاهزاً';

  @override
  String get errorServiceNotStarted => 'تعذر بدء خدمة BelNet';

  @override
  String get errorCouldNotConnect => 'تعذر الاتصال';

  @override
  String mapIpVisible(String ip) {
    return 'عنوان IP الخاص بك $ip مرئي';
  }

  @override
  String get mapIpAddressVisible => 'عنوان IP الخاص بك مرئي';

  @override
  String get mapLocationUnavailable => 'الموقع غير متاح';

  @override
  String get mapUnavailable => 'الخريطة غير متوفرة';

  @override
  String get statusFailed => 'فشل';

  @override
  String get statusNotProtected => 'غير محمي';

  @override
  String get statusExposed => 'مُعرض ل';

  @override
  String get statusConnectionFailed => 'فشل الاتصال';

  @override
  String get statusSelectedNotConnected => 'تم التحديد، غير متصل';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'أعد الاتصال بشبكة BelNet لتفعيل نطاقات $n';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'قائمة أساسية مدمجة (عددها $n نطاقًا) · تنزيل القوائم الكاملة عند الاتصال بالإنترنت · انقر لإعادة المحاولة · فشل آخر تحديث';
  }

  @override
  String get analyticsNoLogs => 'لا توجد سجلات حتى الآن';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String settingsDeviceLanguage(String language) {
    return 'لغة الجهاز ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'الخصوصية والحماية';

  @override
  String settingsBlockedThisSession(String count) {
    return 'تم حظر $count في هذه الجلسة';
  }

  @override
  String get settingsHops => 'القفزات';

  @override
  String get settingsHopsLiveSeePaths =>
      'مباشر · شاهد مساراتك عبر العقد الرئيسية';

  @override
  String get settingsHopsLiveBuilding => 'مباشر · جارٍ إنشاء المسارات';

  @override
  String get settingsHopsDescription =>
      'العقد الرئيسية التي تمر عبرها حركة بياناتك';

  @override
  String settingsShareMessage(String url) {
    return 'مرحبًا، أستخدم BelNet لتصفح الإنترنت بسرية. جرّبه بنفسك! حمّله من $url';
  }

  @override
  String get languageUseDevice => 'استخدام لغة الجهاز';

  @override
  String get languageNoMatch => 'لا توجد لغة مطابقة';

  @override
  String get hopsLiveBadge => 'مباشر';

  @override
  String get hopsLive => 'مباشر';

  @override
  String get hopsSeePaths => 'شاهد مساراتك عبر العقد الرئيسية';

  @override
  String get hopsPathsBeingBuilt => 'جارٍ إنشاء المسارات';

  @override
  String get hopsNotConnectedTitle => 'غير متصل';

  @override
  String get hopsNotConnectedText =>
      'اتصل لترى العقد الرئيسية التي تمر عبرها حركة بياناتك. تُقرأ المسارات مباشرة من BelNet أثناء الاتصال وبعده.';

  @override
  String get hopsFindingMasternodes => 'جارٍ البحث عن العقد الرئيسية…';

  @override
  String get hopsReadingRoutes => 'جارٍ قراءة المسارات…';

  @override
  String get hopsRoutesUnavailable => 'المسارات غير متاحة';

  @override
  String get hopsNotReported =>
      'لم يُبلغ BelNet عن مساراته الآن. اسحب للأسفل للمحاولة مرة أخرى.';

  @override
  String get hopsPathsAppear => 'تظهر المسارات هنا عندما ينشئها BelNet.';

  @override
  String get hopsTrafficUsesActive => 'تستخدم حركة البيانات المسار النشط';

  @override
  String get hopsUpdatedJustNow => 'تم التحديث الآن';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'تم التحديث قبل $seconds ث';
  }

  @override
  String get hopsPullToRefresh => 'اسحب للتحديث';

  @override
  String get hopsPathsBuilt => 'المسارات المنشأة';

  @override
  String get hopsReady => 'جاهزة';

  @override
  String get hopsHopsEach => 'القفزات لكل مسار';

  @override
  String get hopsActive => 'نشط';

  @override
  String get hopsStandby => 'في وضع الاستعداد';

  @override
  String get hopsBuilding => 'قيد الإنشاء';

  @override
  String hopsPath(int index) {
    return 'المسار $index';
  }

  @override
  String get hopsYourDevice => 'جهازك';

  @override
  String get hopsTrafficEnters => 'تدخل حركة البيانات النفق هنا';

  @override
  String get hopsAddressNotReported => 'لم يُبلَّغ عن العنوان';

  @override
  String hopsRelay(int number) {
    return 'المرحّل $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'عقدة الخروج · تصل حركة البيانات إلى الإنترنت هنا';

  @override
  String get hopsBelnetNetwork => 'شبكة BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'نهاية المسار · تُستخدم للوصول إلى المخرج والخدمات';

  @override
  String get adBlockerTurnOnToDownload =>
      'شغّل مانع الإعلانات لتنزيل قوائم التصفية.';

  @override
  String get adBlockerStatBlocked => 'الإعلانات والمتتبعات\nالمحظورة';

  @override
  String get adBlockerStatDomains => 'النطاقات في\nقوائم التصفية';

  @override
  String get adBlockerStatDataSaved => 'البيانات الموفّرة\nفي هذه الجلسة';

  @override
  String get adBlockerFilterLists => 'قوائم التصفية';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'قوائم التصفية ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'التحقق من التحديثات';

  @override
  String get adBlockerListsInfo =>
      'تُنزَّل القوائم مرة واحدة وتُحدَّث تلقائيًا كل 24 ساعة.';

  @override
  String get adBlockerBasicListFailed =>
      'تعذّر تنزيل قوائم التصفية · يتم استخدام قائمة أساسية · اضغط ⟳ لإعادة المحاولة';

  @override
  String get adBlockerBasicListWaiting =>
      'يتم استخدام قائمة أساسية حتى يكتمل تنزيل قوائم التصفية';

  @override
  String get adBlockerActiveProtecting => 'نشط · يحمي التطبيقات المتصلة';

  @override
  String get adBlockerReconnectToApply => 'أعد الاتصال بـ BelNet للتفعيل';

  @override
  String get adBlockerOnWhenConnected =>
      'مفعّل · يحمي التطبيقات عند اتصال BelNet';

  @override
  String get adBlockerSourceDownloading => 'جارٍ التنزيل…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'جارٍ التنزيل… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'في الانتظار';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count نطاق';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'تم التحديث $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'فشل آخر تحديث';

  @override
  String get adBlockerSourceFailed => 'فشل التنزيل · ستتم إعادة المحاولة';

  @override
  String get adBlockerSourceNotDownloaded => 'لم يُنزَّل بعد';

  @override
  String get timeJustNow => 'الآن';

  @override
  String timeMinutesAgo(int n) {
    return 'قبل $n د';
  }

  @override
  String timeHoursAgo(int n) {
    return 'قبل $n س';
  }

  @override
  String timeDaysAgo(int n) {
    return 'قبل $n يوم';
  }

  @override
  String get homeProtection => 'الحماية';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'يرجى قطع اتصال BelNet لتشغيل $feature أو إيقافه.';
  }

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get exitNodeLoadFailed => 'تعذر تحميل عقد الخروج';
}
