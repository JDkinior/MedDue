import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';

class AccesibilidadPage extends StatefulWidget {
  const AccesibilidadPage({super.key});

  @override
  State<AccesibilidadPage> createState() => _AccesibilidadPageState();
}

class _AccesibilidadPageState extends State<AccesibilidadPage> {
  int _getActiveCount(PreferenceNotifier notifier) {
    int activeCount = 0;
    if (notifier.highContrast) activeCount++;
    if (notifier.largeText) activeCount++;
    if (notifier.largeButtons) activeCount++;
    if (notifier.showCardBorder) activeCount++;
    if (notifier.simplifiedInterface) activeCount++;
    return activeCount;
  }

  Future<void> _toggleSeniorPreset(PreferenceNotifier notifier, bool enableAll) async {
    await notifier.setHighContrast(enableAll);
    await notifier.setLargeText(enableAll);
    await notifier.setLargeButtons(enableAll);
    await notifier.setShowCardBorder(enableAll);
    await notifier.setSimplifiedInterface(enableAll);

    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            enableAll
                ? (l10n?.accessibilitySeniorEnabledSnack ?? 'Modo Adulto Mayor completo activado.')
                : (l10n?.accessibilitySeniorRestoredSnack ?? 'Ajustes de accesibilidad restaurados al modo estándar.'),
          ),
          backgroundColor: enableAll ? AppTheme.successColor : AppTheme.of(context).primaryColor,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final preferenceNotifier = context.watch<PreferenceNotifier>();
    final activeCount = _getActiveCount(preferenceNotifier);
    final allActive = activeCount == 5;

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.accessibilityTitle ?? 'Accesibilidad'),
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
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor:
                            allActive ? palette.secondaryTextColor : palette.primaryColor,
                        side: BorderSide(
                          color: allActive
                              ? palette.borderColor
                              : palette.primaryColor.withValues(alpha: 0.45),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: AppIcon(
icon: allActive ? HugeIcons.strokeRoundedRotateLeft01 : HugeIcons.strokeRoundedMagicWand01,
size: 18,
),
                      label: Text(
                        allActive
                            ? (l10n?.accessibilitySeniorRestore ?? 'Restaurar vista estándar')
                            : (l10n?.accessibilitySeniorEnable ?? 'Activar todas las ayudas (Modo Adulto Mayor)'),
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () => _toggleSeniorPreset(preferenceNotifier, !allActive),
                    ),
                  ),

                  SettingsSectionHeader(
                    title: l10n?.accessibilitySectionReadability ?? 'Legibilidad y Contraste',
                    topPadding: 4,
                  ),
                  SettingsSwitchTileCard(
                    title: l10n?.accessibilityLargeTextTitle ?? 'Texto Grande',
                    description: l10n?.accessibilityLargeTextDesc ??
                        'Aumenta el tamaño global de las letras para facilitar la lectura sin forzar la vista.',
                    value: preferenceNotifier.largeText,
                    onChanged: (val) => preferenceNotifier.setLargeText(val),
                    icon: HugeIcons.strokeRoundedTextFont,
                  ),
                  SettingsSwitchTileCard(
                    title: l10n?.accessibilityHighContrastTitle ?? 'Alto Contraste',
                    description: l10n?.accessibilityHighContrastDesc ??
                        'Refuerza el contraste de colores, textos y bordes para máxima claridad visual.',
                    value: preferenceNotifier.highContrast,
                    onChanged: (val) => preferenceNotifier.setHighContrast(val),
                    icon: HugeIcons.strokeRoundedContrast,
                  ),
                  SettingsSwitchTileCard(
                    title: l10n?.accessibilityCardBorderTitle ?? 'Borde en tarjetas',
                    description: l10n?.accessibilityCardBorderDesc ??
                        'Dibuja un contorno definido alrededor de todas las tarjetas y bloques de información.',
                    value: preferenceNotifier.showCardBorder,
                    onChanged: (val) => preferenceNotifier.setShowCardBorder(val),
                    icon: HugeIcons.strokeRoundedSquare,
                  ),

                  SettingsSectionHeader(
                    title: l10n?.accessibilitySectionInteraction ?? 'Interacción y Simplicidad',
                    topPadding: 12,
                  ),
                  SettingsSwitchTileCard(
                    title: l10n?.accessibilityLargeButtonsTitle ?? 'Botones Grandes',
                    description: l10n?.accessibilityLargeButtonsDesc ??
                        'Expande la altura de los botones principales (mín. 56 px) para tocarlos con mayor precisión.',
                    value: preferenceNotifier.largeButtons,
                    onChanged: (val) => preferenceNotifier.setLargeButtons(val),
                    icon: HugeIcons.strokeRoundedCursorPointer01,
                  ),
                  SettingsSwitchTileCard(
                    title: l10n?.accessibilitySimplifiedTitle ?? 'Interfaz Simplificada',
                    description: l10n?.accessibilitySimplifiedDesc ??
                        'Oculta detalles secundarios y deja únicamente lo esencial: tus medicamentos y tus tomas.',
                    value: preferenceNotifier.simplifiedInterface,
                    onChanged: (val) => preferenceNotifier.setSimplifiedInterface(val),
                    icon: HugeIcons.strokeRoundedSoapDispenserDroplet,
                  ),
                ],
              ),
            ),
    );
  }
}
