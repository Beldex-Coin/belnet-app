import 'package:belnet_mobile/src/model/theme_set_provider.dart';
import 'package:belnet_mobile/src/utils/l10n.dart';
import 'package:belnet_mobile/src/providers/language_provider.dart';
import 'package:belnet_mobile/src/screens/ad_blocker_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:provider/provider.dart';

/// Settings → Language (design): search box, "Use device language" switch
/// and the list of languages with a check box each.
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  static const Color _green = Color(0xff00DC00);

  /// Selected language: bright green on dark, deeper green on light
  /// (design).
  static Color _accent(bool dark) =>
      dark ? const Color(0xff00DC00) : const Color(0xff00B400);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<AppLanguage> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return kAppLanguages;
    final ui = Localizations.localeOf(context).languageCode;
    return kAppLanguages
        .where((l) =>
            l.nativeName.toLowerCase().contains(q) ||
            l.englishName.toLowerCase().contains(q) ||
            LanguageProvider.nameIn(l, ui).toLowerCase().contains(q) ||
            l.code.toLowerCase().startsWith(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Provider.of<AppModel>(context).darkTheme;
    final lang = context.watch<LanguageProvider>();
    final t = context.l10n;
    final muted = dark ? const Color(0xff8D8D8D) : const Color(0xff6D6D6D);
    final text = dark ? const Color(0xffEBEBEB) : const Color(0xff222222);
    final divider = dark ? const Color(0xff2A2A2A) : const Color(0xffDCDCDC);
    final list = _filtered;
    final showDeviceRow = _query.trim().isEmpty;

    return Column(
      children: [
        // Search box.
        Container(
          height: 46,
          margin: const EdgeInsets.fromLTRB(10, 4, 10, 12),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          // Light (design): solid light-grey field with a soft border.
          decoration: BoxDecoration(
            color: dark
                ? Colors.white.withOpacity(0.04)
                : const Color(0xffDEDEDE),
            border: Border.all(
                color: dark ? const Color(0xff3A3A3A) : const Color(0xffC8C8C8),
                width: 0.8),
          ),
          child: Row(
            children: [
              Icon(Icons.search, size: 18, color: muted),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _search,
                  onChanged: (v) => setState(() => _query = v),
                  cursorColor: _green,
                  style: TextStyle(
                      fontFamily: 'Poppins', fontSize: 13, color: text),
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    hintText: t.languageSearchHint,
                    hintStyle: TextStyle(
                        fontFamily: 'Poppins', fontSize: 13, color: muted),
                  ),
                ),
              ),
              if (_query.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    _search.clear();
                    setState(() => _query = '');
                  },
                  child: Icon(Icons.close, size: 18, color: muted),
                ),
            ],
          ),
        ),
        // List panel (same glass panel as the other settings screens).
        Expanded(
          child: GlassContainer.clearGlass(
            height: double.infinity,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            blur: 5.0,
            // Light (design): near-white panel with a light grey border.
            color: dark
                ? const Color(0xff0B0B0B).withOpacity(0.8)
                : Colors.white.withOpacity(0.55),
            borderColor: dark
                ? const Color(0xffACACAC).withOpacity(0.6)
                : const Color(0xffCFCFCF),
            borderWidth: dark ? 0.2 : 0.8,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 6),
              itemCount: list.length + (showDeviceRow ? 1 : 0),
              separatorBuilder: (_, __) =>
                  Divider(height: 1, thickness: 0.6, color: divider),
              itemBuilder: (context, index) {
                if (showDeviceRow && index == 0) {
                  return _row(
                    title: t.languageUseDevice,
                    subtitle: LanguageProvider.deviceLanguageLabelIn(
                        Localizations.localeOf(context).languageCode),
                    titleColor: text,
                    muted: muted,
                    trailing: FlutterSwitch(
                      width: 38.0,
                      height: 22.0,
                      toggleSize: 17.0,
                      value: lang.useDeviceLanguage,
                      borderRadius: 30.0,
                      padding: 2.0,
                      activeToggleColor: _green,
                      inactiveToggleColor: const Color(0xff929492),
                      activeSwitchBorder: AdBlockerColors.switchBorder(dark),
                      inactiveSwitchBorder: AdBlockerColors.switchBorder(dark),
                      activeColor: AdBlockerColors.switchTrack(dark),
                      inactiveColor: AdBlockerColors.switchTrack(dark),
                      onToggle: lang.setUseDeviceLanguage,
                    ),
                    onTap: () =>
                        lang.setUseDeviceLanguage(!lang.useDeviceLanguage),
                  );
                }
                final l = list[index - (showDeviceRow ? 1 : 0)];
                // "Use device language" on: the list is read-only (greyed
                // out, no taps) and ticks the phone's language, or English
                // when the phone's language isn't in the list. Turn the
                // switch off to pick a language.
                final readOnly = lang.useDeviceLanguage;
                final checked = lang.effective.code == l.code;
                return Opacity(
                  opacity: readOnly ? 0.4 : 1,
                  child: _row(
                    title: l.nativeName,
                    // Name in the app's current language (CLDR), e.g.
                    // "Anglais" under "English" when the app is in French.
                    subtitle: LanguageProvider.nameIn(
                        l, Localizations.localeOf(context).languageCode),
                    titleColor: checked ? _accent(dark) : text,
                    muted: muted,
                    trailing: _CheckBox(checked: checked, dark: dark),
                    onTap: readOnly ? null : () => lang.select(l),
                  ),
                );
              },
            ),
          ),
        ),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(t.languageNoMatch,
                style: TextStyle(
                    fontFamily: 'Poppins', fontSize: 13, color: muted)),
          ),
      ],
    );
  }

  Widget _row({
    required String title,
    required String subtitle,
    required Color titleColor,
    required Color muted,
    required Widget trailing,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          color: titleColor)),
                  const SizedBox(height: 1),
                  Text(subtitle,
                      style: TextStyle(
                          fontFamily: 'Poppins', fontSize: 11, color: muted)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            trailing,
          ],
        ),
      ),
    );
  }
}

/// Square check box of the design: green with a black tick when selected,
/// grey outline otherwise.
class _CheckBox extends StatelessWidget {
  const _CheckBox({required this.checked, required this.dark});

  final bool checked;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        color: checked ? _LanguageScreenState._accent(dark) : Colors.transparent,
        border: Border.all(
          color: checked
              ? _LanguageScreenState._accent(dark)
              : (dark ? const Color(0xff8D8D8D) : const Color(0xff6D6D6D)),
          width: 1.2,
        ),
      ),
      // Black tick on dark, white tick on light (design).
      child: checked
          ? Icon(Icons.check,
              size: 14,
              color: dark ? const Color(0xff0B0B0B) : Colors.white)
          : null,
    );
  }
}

/// Settings row that opens the Language screen; shows the current language.
class LanguageSettingsRow extends StatelessWidget {
  const LanguageSettingsRow({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Provider.of<AppModel>(context).darkTheme;
    final lang = context.watch<LanguageProvider>();
    final t = context.l10n;
    final current = lang.useDeviceLanguage
        ? t.settingsDeviceLanguage(lang.effective.nativeName)
        : lang.selected.nativeName;
    return GestureDetector(
      onTap: onTap,
      child: GlassContainer.clearGlass(
        height: 60,
        width: double.infinity,
        blur: 20.0,
        color: dark
            ? Colors.grey.shade600.withOpacity(0.06)
            : Colors.grey.withOpacity(0.2),
        borderColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Icon(Icons.language,
                size: 22, color: dark ? Colors.white : const Color(0xff222222)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.settingsLanguage,
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 14)),
                  Text(current,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          color: Color(0xff8D8D8D))),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: SvgPicture.asset(
                  'assets/images/dark_theme/arrow_settings.svg',
                  color: dark ? Colors.white : const Color(0xff4D4D4D)),
            ),
          ],
        ),
      ),
    );
  }
}
