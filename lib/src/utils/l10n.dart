import 'package:belnet_mobile/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

extension AppL10n on BuildContext {
  /// Translated text for the current language.
  ///
  /// Falls back to English when the app has no AppLocalizations delegate
  /// (GetMaterialApp in main.dart without localizationsDelegates, or a hot
  /// reload after adding them), instead of throwing
  /// "Null check operator used on a null value".
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ??
      appL10n;
}

/// Translated text where no BuildContext is at hand (providers, the VPN
/// controller, toasts): the app's current language (Get.locale), English
/// when that language has no translations.
AppLocalizations get appL10n {
  final ctx = Get.context;
  if (ctx != null) {
    final l = Localizations.of<AppLocalizations>(ctx, AppLocalizations);
    if (l != null) return l;
  }
  final locale = Get.locale;
  if (locale != null) {
    try {
      return lookupAppLocalizations(Locale(locale.languageCode));
    } catch (_) {}
  }
  return lookupAppLocalizations(const Locale('en'));
}

/// The English texts (template ARB), e.g. to keep a button as wide as in
/// the English design.
final AppLocalizations englishL10n = lookupAppLocalizations(const Locale('en'));
