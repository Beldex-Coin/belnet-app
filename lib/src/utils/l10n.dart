import 'package:belnet_mobile/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

extension AppL10n on BuildContext {
  /// Translated text for the current language.
  ///
  /// Falls back to English when the app has no AppLocalizations delegate
  /// (GetMaterialApp in main.dart without localizationsDelegates, or a hot
  /// reload after adding them), instead of throwing
  /// "Null check operator used on a null value".
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ??
      lookupAppLocalizations(const Locale('en'));
}
