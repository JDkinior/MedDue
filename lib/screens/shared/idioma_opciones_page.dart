import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/core/app_icons.dart';

class IdiomaOpcionesPage extends StatelessWidget {
  const IdiomaOpcionesPage({super.key});

  Widget _buildLanguageBadge(AppThemePalette palette, String code, bool isSelected) {
    return Text(
      code.toUpperCase(),
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.6,
        color: isSelected ? palette.primaryColor : palette.secondaryTextColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final preferenceNotifier = context.watch<PreferenceNotifier>();
    final currentCode = preferenceNotifier.languageCode;

    final title = l10n?.languageTitle ?? 'Idioma';

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(title),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: palette.primaryTextColor,
        ),
      ),
      body: preferenceNotifier.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ModernContentFade(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  SettingsSectionHeader(
                    title: l10n?.languageSectionInterface ?? 'Idioma de la interfaz',
                    topPadding: 0,
                  ),
                  SettingsRadioOptionCard(
                    title: l10n?.languageSystem ?? 'Automático (Sistema)',
                    subtitle: l10n?.languageSystemDesc ??
                        'Seguir automáticamente el idioma configurado en tu teléfono.',
                    icon: HugeIcons.strokeRoundedSunCloud01,
                    color: Colors.indigo,
                    isSelected: currentCode == 'system',
                    onTap: () => _changeLanguage(context, 'system'),
                  ),
                  SettingsRadioOptionCard(
                    title: l10n?.languageSpanish ?? 'Español',
                    subtitle: l10n?.languageSpanishDesc ?? 'Español (predeterminado)',
                    leadingWidget: _buildLanguageBadge(palette, 'es', currentCode == 'es'),
                    color: palette.primaryColor,
                    isSelected: currentCode == 'es',
                    onTap: () => _changeLanguage(context, 'es'),
                  ),
                  SettingsRadioOptionCard(
                    title: l10n?.languageEnglish ?? 'English',
                    subtitle: l10n?.languageEnglishDesc ?? 'Inglés (Estados Unidos / Internacional)',
                    leadingWidget: _buildLanguageBadge(palette, 'en', currentCode == 'en'),
                    color: palette.primaryColor,
                    isSelected: currentCode == 'en',
                    onTap: () => _changeLanguage(context, 'en'),
                  ),
                  SettingsRadioOptionCard(
                    title: l10n?.languagePortuguese ?? 'Português',
                    subtitle: l10n?.languagePortugueseDesc ?? 'Portugués (Brasil / Portugal)',
                    leadingWidget: _buildLanguageBadge(palette, 'pt', currentCode == 'pt'),
                    color: palette.primaryColor,
                    isSelected: currentCode == 'pt',
                    onTap: () => _changeLanguage(context, 'pt'),
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _changeLanguage(BuildContext context, String code) async {
    final notifier = context.read<PreferenceNotifier>();
    if (notifier.languageCode == code) return;
    await notifier.setLanguageCode(code);

    if (!context.mounted) return;
    // Resolve using the newly selected locale directly (MaterialApp has not
    // rebuilt yet in the current BuildContext frame).
    final nextL10n = resolveAppLocalizations(code);
    final msg = nextL10n.languageChangedSnackbar;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          backgroundColor: AppTheme.successColor,
          duration: const Duration(seconds: 2),
        ),
      );
  }
}
