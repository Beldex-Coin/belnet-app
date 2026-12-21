import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding, WidgetsBindingObserver;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:belnet_mobile/src/utils/language_names.dart';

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

/// Languages offered in the app, in the order shown: English and the 20
/// languages with translations (lib/l10n/app_*.arb) in this release.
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
];

/// The app language chosen in Settings → Language (saved on the device).
///
/// Either "use device language" or one of [kAppLanguages]. The app's texts
/// are not translated yet; once translations exist, [effective] is the
/// language to load them for.
class LanguageProvider extends ChangeNotifier with WidgetsBindingObserver {
  LanguageProvider() {
    // Saved choice read in main() before runApp (preload), so the very
    // first frame already has the right language and GetX starts with it.
    if (_preloaded != null) {
      _apply(_preloaded!);
    } else {
      _load();
    }
    WidgetsBinding.instance.addObserver(this);
    // GetMaterialApp copies the locale once (Get.locale); make sure it
    // holds the chosen one after the first frame too.
    WidgetsBinding.instance.addPostFrameCallback((_) => _applyLocale());
  }

  static String? _preloaded;

  /// Reads the saved language before runApp (call after
  /// WidgetsFlutterBinding.ensureInitialized()).
  static Future<void> preload() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _preloaded = prefs.getString(_prefKey) ?? _deviceValue;
    } catch (_) {}
  }

  void _apply(String v) {
    if (v == _deviceValue) {
      _useDevice = true;
    } else if (kAppLanguages.any((l) => l.code == v)) {
      _code = v;
      _useDevice = false;
    }
  }

  /// The phone's language was changed in Android settings while the app
  /// was running. With "Use device language" on, follow it; with a
  /// language picked in the list, keep that one (GetX would otherwise
  /// switch to the new system language).
  @override
  void didChangeLocales(List<Locale>? locales) {
    notifyListeners();
    _applyLocale();
    WidgetsBinding.instance.addPostFrameCallback((_) => _applyLocale());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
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
    if (l.languageCode == 'tl') {
      return kAppLanguages.firstWhere((x) => x.code == 'fil');
    }
    return kAppLanguages.first;
  }

  /// [l]'s name in the app language [ui] (e.g. "Anglais" for English
  /// when the app is in French), from CLDR; English name otherwise.
  static String nameIn(AppLanguage l, String ui) =>
      languageNameIn(ui, l.code) ?? l.englishName;

  /// The phone's language as shown under "Use device language", in the
  /// app language [ui], without the phone's region: a phone set to
  /// Italian with the region India shows "Italian", not "Italian (India)".
  /// When the app has that language, its name is the one in the list
  /// ("Portuguese (Brazil)", "Chinese (Simplified)").
  static String deviceLanguageLabelIn(String ui) {
    final l = PlatformDispatcher.instance.locale;
    final mapped = deviceLanguage;
    final offered = mapped.languageCode == l.languageCode ||
        (l.languageCode == 'tl' && mapped.code == 'fil');
    if (offered) return nameIn(mapped, ui);
    return baseLanguageNameIn(ui, l.languageCode) ?? l.languageCode;
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      // Fresh install (nothing saved) or "Use device language" left on ->
      // device; a language picked in the list -> that language, on every
      // launch.
      _apply(prefs.getString(_prefKey) ?? _deviceValue);
      notifyListeners();
      _applyLocale();
      WidgetsBinding.instance.addPostFrameCallback((_) => _applyLocale());
    } catch (_) {}
  }

  /// GetMaterialApp keeps its own copy of the locale (Get.locale) and does
  /// not pick up a new `locale:` value on rebuild, so the screens stayed in
  /// the old language. Tell GetX directly; it rebuilds the app.
  void _applyLocale() {
    final wanted = locale;
    try {
      if (Get.locale != wanted) Get.updateLocale(wanted);
    } catch (_) {
      // GetX not ready yet (before the first frame): try once it is.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        try {
          if (Get.locale != locale) Get.updateLocale(locale);
        } catch (_) {}
      });
    }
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
