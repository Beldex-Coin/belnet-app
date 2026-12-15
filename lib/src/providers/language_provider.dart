import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One language offered in Settings → Language.
@immutable
class AppLanguage {
  const AppLanguage(this.code, this.nativeName, this.englishName);

  /// BCP-47 tag (e.g. 'pt-BR', 'zh-Hant').
  final String code;

  /// The language's name in that language (shown first).
  final String nativeName;

  /// The name in English (shown under it).
  final String englishName;

  String get languageCode => code.split('-').first;
}

/// Languages offered in the app, in the order shown.
const List<AppLanguage> kAppLanguages = [
  AppLanguage('en', 'English', 'English'),
  AppLanguage('es', 'Español', 'Spanish'),
  AppLanguage('ja', '日本語', 'Japanese'),
  AppLanguage('pt-BR', 'Português (Brasil)', 'Portuguese (Brazil)'),
  AppLanguage('de', 'Deutsch', 'German'),
  AppLanguage('tr', 'Türkçe', 'Turkish'),
  AppLanguage('ru', 'Русский', 'Russian'),
  AppLanguage('zh-Hans', '中文（简体）', 'Chinese (Simplified)'),
  AppLanguage('ko', '한국어', 'Korean'),
  AppLanguage('vi', 'Tiếng Việt', 'Vietnamese'),
  AppLanguage('ar', 'العربية', 'Arabic'),
  AppLanguage('fr', 'Français', 'French'),
  AppLanguage('it', 'Italiano', 'Italian'),
  AppLanguage('da', 'Dansk', 'Danish'),
  AppLanguage('nl', 'Nederlands', 'Dutch'),
  AppLanguage('fi', 'Suomi', 'Finnish'),
  AppLanguage('fil', 'Filipino', 'Filipino'),
  AppLanguage('id', 'Bahasa Indonesia', 'Indonesian'),
  AppLanguage('ms', 'Bahasa Melayu', 'Malay'),
  AppLanguage('th', 'ไทย', 'Thai'),
  AppLanguage('af', 'Afrikaans', 'Afrikaans'),
  AppLanguage('sw', 'Kiswahili', 'Swahili'),
  AppLanguage('pl', 'Polski', 'Polish'),
  AppLanguage('ro', 'Română', 'Romanian'),
  AppLanguage('uk', 'Українська', 'Ukrainian'),
  AppLanguage('sv', 'Svenska', 'Swedish'),
  AppLanguage('sl', 'Slovenščina', 'Slovenian'),
  AppLanguage('nb', 'Norsk', 'Norwegian'),
  AppLanguage('lt', 'Lietuvių', 'Lithuanian'),
  AppLanguage('el', 'Ελληνικά', 'Greek'),
  AppLanguage('et', 'Eesti', 'Estonian'),
  AppLanguage('cs', 'Čeština', 'Czech'),
  AppLanguage('hu', 'Magyar', 'Hungarian'),
  AppLanguage('he', 'עברית', 'Hebrew'),
  AppLanguage('bg', 'Български', 'Bulgarian'),
  AppLanguage('lv', 'Latviešu', 'Latvian'),
  AppLanguage('hr', 'Hrvatski', 'Croatian'),
  AppLanguage('is', 'Íslenska', 'Icelandic'),
  AppLanguage('eu', 'Euskara', 'Basque'),
  AppLanguage('ca', 'Català', 'Catalan'),
  AppLanguage('sk', 'Slovenčina', 'Slovak'),
  AppLanguage('cy', 'Cymraeg', 'Welsh'),
  AppLanguage('zh-Hant', '中文（繁體）', 'Chinese (Traditional)'),
  AppLanguage('zh-HK', '中文（香港）', 'Chinese (Hong Kong)'),
  AppLanguage('pt-PT', 'Português (Portugal)', 'Portuguese (Portugal)'),
  AppLanguage('sr', 'Српски', 'Serbian'),
  AppLanguage('hi', 'हिन्दी', 'Hindi'),
  AppLanguage('am', 'አማርኛ', 'Amharic'),
];

/// The app language chosen in Settings → Language (saved on the device).
///
/// Either "use device language" or one of [kAppLanguages]. The app's texts
/// are not translated yet; once translations exist, [effective] is the
/// language to load them for.
class LanguageProvider extends ChangeNotifier {
  LanguageProvider() {
    _load();
  }

  static const String _prefKey = 'app_language';
  static const String _deviceValue = 'device';

  // Fresh install (nothing saved yet): follow the phone's language.
  bool _useDevice = true;
  String _code = 'en';

  bool get useDeviceLanguage => _useDevice;

  /// The language picked in the list (also kept while "device" is on).
  AppLanguage get selected =>
      kAppLanguages.firstWhere((l) => l.code == _code,
          orElse: () => kAppLanguages.first);

  /// The language the app should use.
  AppLanguage get effective => _useDevice ? deviceLanguage : selected;

  /// Locale for MaterialApp. With "Use device language" on this is the
  /// phone's language matched to one in the list, or English when the
  /// phone's language isn't in the list.
  Locale get locale => toLocale(effective);

  static Locale toLocale(AppLanguage l) {
    final parts = l.code.split('-');
    if (parts.length == 1) return Locale(parts[0]);
    final second = parts[1];
    // 'zh-Hans' / 'zh-Hant' are scripts, 'pt-BR' / 'zh-HK' are regions.
    return second.length == 4
        ? Locale.fromSubtags(languageCode: parts[0], scriptCode: second)
        : Locale.fromSubtags(languageCode: parts[0], countryCode: second);
  }

  /// The phone's language mapped to one we offer (English if not offered).
  static AppLanguage get deviceLanguage {
    final l = PlatformDispatcher.instance.locale;
    final tag = [
      l.languageCode,
      if (l.scriptCode != null) l.scriptCode!,
      if (l.countryCode != null && l.countryCode!.isNotEmpty) l.countryCode!,
    ].join('-');
    for (final candidate in [
      tag,
      '${l.languageCode}-${l.countryCode ?? ''}',
      '${l.languageCode}-${l.scriptCode ?? ''}',
      l.languageCode,
    ]) {
      for (final lang in kAppLanguages) {
        if (lang.code.toLowerCase() == candidate.toLowerCase()) return lang;
      }
    }
    if (l.languageCode == 'zh') {
      return kAppLanguages.firstWhere((x) => x.code == 'zh-Hans');
    }
    if (l.languageCode == 'pt') {
      return kAppLanguages.firstWhere((x) => x.code == 'pt-BR');
    }
    if (l.languageCode == 'no' || l.languageCode == 'nn') {
      return kAppLanguages.firstWhere((x) => x.code == 'nb');
    }
    if (l.languageCode == 'tl') {
      return kAppLanguages.firstWhere((x) => x.code == 'fil');
    }
    return kAppLanguages.first;
  }

  /// The phone's language as shown under "Use device language",
  /// e.g. "English (India)".
  static String get deviceLanguageLabel {
    final l = PlatformDispatcher.instance.locale;
    final lang = kAppLanguages
        .where((x) => x.languageCode == l.languageCode)
        .map((x) => x.englishName.split(' (').first)
        .firstOrNull;
    final name = lang ?? l.languageCode;
    final country = _countryNames[l.countryCode] ?? l.countryCode;
    return country == null || country.isEmpty ? name : '$name ($country)';
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final v = prefs.getString(_prefKey);
      if (v == null || v == _deviceValue) {
        // Fresh install, or "Use device language" left on.
        _useDevice = true;
      } else if (kAppLanguages.any((l) => l.code == v)) {
        // A language picked in the list: keep using it on every launch.
        // (Before, _useDevice stayed at its default true here, so the app
        // went back to the phone's language after a restart.)
        _code = v;
        _useDevice = false;
      }
      notifyListeners();
      _applyLocale();
    } catch (_) {}
  }

  /// GetMaterialApp keeps its own copy of the locale (Get.locale) and does
  /// not pick up a new `locale:` value on rebuild, so the screens stayed in
  /// the old language. Tell GetX directly; it rebuilds the app.
  void _applyLocale() {
    try {
      Get.updateLocale(locale);
    } catch (_) {}
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefKey, _useDevice ? _deviceValue : _code);
    } catch (_) {}
  }

  void setUseDeviceLanguage(bool value) {
    if (_useDevice == value) return;
    // Turning it off keeps the language on screen: the phone's language
    // becomes the ticked one in the list.
    if (!value) _code = deviceLanguage.code;
    _useDevice = value;
    notifyListeners();
    _applyLocale();
    _save();
  }

  /// Picks a language from the list (turns "device language" off).
  void select(AppLanguage language) {
    if (!_useDevice && _code == language.code) return;
    _code = language.code;
    _useDevice = false;
    notifyListeners();
    _applyLocale();
    _save();
  }
}

const Map<String, String> _countryNames = {
  'IN': 'India',
  'US': 'United States',
  'GB': 'United Kingdom',
  'AU': 'Australia',
  'CA': 'Canada',
  'NZ': 'New Zealand',
  'IE': 'Ireland',
  'SG': 'Singapore',
  'ZA': 'South Africa',
  'PH': 'Philippines',
  'NG': 'Nigeria',
  'KE': 'Kenya',
  'PK': 'Pakistan',
  'BD': 'Bangladesh',
  'LK': 'Sri Lanka',
  'MY': 'Malaysia',
  'ID': 'Indonesia',
  'TH': 'Thailand',
  'VN': 'Vietnam',
  'JP': 'Japan',
  'KR': 'South Korea',
  'CN': 'China',
  'TW': 'Taiwan',
  'HK': 'Hong Kong',
  'ES': 'Spain',
  'MX': 'Mexico',
  'AR': 'Argentina',
  'CO': 'Colombia',
  'CL': 'Chile',
  'PE': 'Peru',
  'BR': 'Brazil',
  'PT': 'Portugal',
  'FR': 'France',
  'BE': 'Belgium',
  'CH': 'Switzerland',
  'DE': 'Germany',
  'AT': 'Austria',
  'IT': 'Italy',
  'NL': 'Netherlands',
  'DK': 'Denmark',
  'SE': 'Sweden',
  'NO': 'Norway',
  'FI': 'Finland',
  'IS': 'Iceland',
  'PL': 'Poland',
  'CZ': 'Czechia',
  'SK': 'Slovakia',
  'HU': 'Hungary',
  'RO': 'Romania',
  'BG': 'Bulgaria',
  'GR': 'Greece',
  'TR': 'Türkiye',
  'RU': 'Russia',
  'UA': 'Ukraine',
  'RS': 'Serbia',
  'HR': 'Croatia',
  'SI': 'Slovenia',
  'LT': 'Lithuania',
  'LV': 'Latvia',
  'EE': 'Estonia',
  'IL': 'Israel',
  'SA': 'Saudi Arabia',
  'AE': 'United Arab Emirates',
  'EG': 'Egypt',
  'ET': 'Ethiopia',
  'TZ': 'Tanzania',
};
