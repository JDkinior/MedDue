import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/core/app_icons.dart';

class DisenoAparienciaPage extends StatefulWidget {
  const DisenoAparienciaPage({super.key});

  @override
  State<DisenoAparienciaPage> createState() => _DisenoAparienciaPageState();
}

class _DisenoAparienciaPageState extends State<DisenoAparienciaPage> {
  void _showFeedback(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppTheme.successColor,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Future<void> _onThemeModeChanged(String newValue) async {
    final preferenceNotifier = context.read<PreferenceNotifier>();
    final l10n = AppLocalizations.of(context);
    if (preferenceNotifier.themeMode == newValue) return;
    await preferenceNotifier.setThemeMode(newValue);
    _showFeedback(l10n?.appearanceThemeSaved ?? 'Tema guardado.');
  }

  Future<void> _onCalendarFormatChanged(String? newValue) async {
    if (newValue == null) return;
    final preferenceNotifier = context.read<PreferenceNotifier>();
    final l10n = AppLocalizations.of(context);
    if (preferenceNotifier.calendarFormat == newValue) return;
    await preferenceNotifier.setCalendarFormat(newValue);
    _showFeedback(l10n?.appearanceCalendarSaved ?? 'Diseño de calendario guardado.');
  }

  Future<void> _onInterfaceStyleChanged(String? newValue) async {
    if (newValue == null) return;
    final preferenceNotifier = context.read<PreferenceNotifier>();
    final l10n = AppLocalizations.of(context);
    if (preferenceNotifier.interfaceStyle == newValue) return;
    await preferenceNotifier.setInterfaceStyle(newValue);
    _showFeedback(l10n?.appearanceInterfaceSaved ?? 'Estilo de navegación guardado.');
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final preferenceNotifier = context.watch<PreferenceNotifier>();

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.appearanceTitle ?? 'Diseño y Apariencia'),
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
                    title: l10n?.appearanceSectionThemeNav ?? 'Tema y Navegación',
                    topPadding: 0,
                  ),

                  SettingsCardWrapper(
                    title: l10n?.appearanceScreenModeTitle ?? 'Modo de pantalla',
                    subtitle: l10n?.appearanceScreenModeSubtitle ??
                        'Adapta el brillo de la aplicación al día, la noche o tu teléfono.',
                    child: Row(
                      children: [
                        SettingsVisualOptionCard(
                          title: l10n?.appearanceThemeLight ?? 'Claro',
                          subtitle: l10n?.appearanceThemeLightDesc ?? 'Modo diurno',
                          preview: const AppIcon(
icon: HugeIcons.strokeRoundedSun03,
color: Colors.orange,
size: 28,
),
                          isSelected: preferenceNotifier.themeMode == 'light',
                          onTap: () => _onThemeModeChanged('light'),
                        ),
                        const SizedBox(width: 10),
                        SettingsVisualOptionCard(
                          title: l10n?.appearanceThemeDark ?? 'Oscuro',
                          subtitle: l10n?.appearanceThemeDarkDesc ?? 'Modo nocturno',
                          preview: const AppIcon(
icon: HugeIcons.strokeRoundedMoon02,
color: Colors.amber,
size: 28,
),
                          isSelected: preferenceNotifier.themeMode == 'dark',
                          onTap: () => _onThemeModeChanged('dark'),
                        ),
                        const SizedBox(width: 10),
                        SettingsVisualOptionCard(
                          title: l10n?.appearanceThemeSystem ?? 'Sistema',
                          subtitle: l10n?.appearanceThemeSystemDesc ?? 'Automático',
                          preview: const AppIcon(
icon: HugeIcons.strokeRoundedSunCloud01,
color: Colors.blue,
size: 28,
),
                          isSelected: preferenceNotifier.themeMode == 'system',
                          onTap: () => _onThemeModeChanged('system'),
                        ),
                      ],
                    ),
                  ),

                  SettingsCardWrapper(
                    title: l10n?.appearanceNavStyleTitle ?? 'Estilo de navegación',
                    subtitle: l10n?.appearanceNavStyleSubtitle ??
                        'Selecciona el diseño de la barra inferior y cabeceras.',
                    child: Row(
                      children: [
                        SettingsVisualOptionCard(
                          title: l10n?.appearanceNavClassic ?? 'Clásica',
                          subtitle: l10n?.appearanceNavClassicDesc ?? 'Barra tradicional',
                          preview: _buildClassicPreview(
                            palette: palette,
                            isSelected: preferenceNotifier.interfaceStyle == 'classic',
                          ),
                          isSelected: preferenceNotifier.interfaceStyle == 'classic',
                          onTap: () => _onInterfaceStyleChanged('classic'),
                        ),
                        const SizedBox(width: 12),
                        SettingsVisualOptionCard(
                          title: l10n?.appearanceNavModern ?? 'Moderna',
                          subtitle: l10n?.appearanceNavModernDesc ?? 'Cápsula flotante',
                          preview: _buildModernPreview(
                            palette: palette,
                            isSelected: preferenceNotifier.interfaceStyle == 'modern',
                          ),
                          isSelected: preferenceNotifier.interfaceStyle == 'modern',
                          onTap: () => _onInterfaceStyleChanged('modern'),
                        ),
                      ],
                    ),
                  ),

                  SettingsSectionHeader(
                    title: l10n?.appearanceSectionLayout ?? 'Distribución y Efectos',
                    topPadding: 8,
                  ),

                  SettingsCardWrapper(
                    title: l10n?.appearanceCalendarViewTitle ?? 'Vista de calendario',
                    subtitle: l10n?.appearanceCalendarViewSubtitle ??
                        'Elige cuántos días visualizar simultáneamente en el Calendario.',
                    child: Row(
                      children: [
                        _buildCalendarOptionCard(
                          palette: palette,
                          preferenceNotifier: preferenceNotifier,
                          id: 'weekly',
                          title: l10n?.appearanceCalendarWeekly ?? 'Semanal',
                          subtitle: l10n?.appearanceCalendarWeeklyDesc ?? '1 fila',
                          previewRows: 1,
                        ),
                        const SizedBox(width: 10),
                        _buildCalendarOptionCard(
                          palette: palette,
                          preferenceNotifier: preferenceNotifier,
                          id: 'biweekly',
                          title: l10n?.appearanceCalendarBiweekly ?? 'Quincenal',
                          subtitle: l10n?.appearanceCalendarBiweeklyDesc ?? '2 filas',
                          previewRows: 2,
                        ),
                        const SizedBox(width: 10),
                        _buildCalendarOptionCard(
                          palette: palette,
                          preferenceNotifier: preferenceNotifier,
                          id: 'monthly',
                          title: l10n?.appearanceCalendarMonthly ?? 'Mensual',
                          subtitle: l10n?.appearanceCalendarMonthlyDesc ?? 'Completo',
                          previewRows: 4,
                        ),
                      ],
                    ),
                  ),

                  SettingsSwitchTileCard(
                    title: l10n?.appearanceScrollFadeTitle ?? 'Difuminado suave al hacer scroll',
                    description: preferenceNotifier.interfaceStyle == 'modern'
                        ? (l10n?.appearanceScrollFadeDescModern ??
                            'Atenúa suavemente los extremos superior e inferior de las listas para evitar cortes abruptos.')
                        : (l10n?.appearanceScrollFadeDescClassic ??
                            'Atenúa los extremos al desplazarse (este efecto es visible cuando usas el estilo de navegación Moderna).'),
                    value: preferenceNotifier.enableScrollFade,
                    icon: HugeIcons.strokeRoundedColors,
                    activeColor: palette.primaryColor,
                    onChanged: (val) async {
                      final loc = AppLocalizations.of(context);
                      await preferenceNotifier.setEnableScrollFade(val);
                      if (!mounted) return;
                      _showFeedback(
                        val
                            ? (loc?.appearanceScrollFadeEnabledSnack ?? 'Difuminado de scroll activado.')
                            : (loc?.appearanceScrollFadeDisabledSnack ?? 'Difuminado de scroll desactivado.'),
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildCalendarOptionCard({
    required AppThemePalette palette,
    required PreferenceNotifier preferenceNotifier,
    required String id,
    required String title,
    required String subtitle,
    required int previewRows,
  }) {
    final isSelected = preferenceNotifier.calendarFormat == id;

    final preview = Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(previewRows, (r) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(7, (c) {
            final isToday = r == 0 && c == 3;
            return Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isToday
                    ? palette.primaryColor
                    : (isSelected
                        ? palette.primaryColor.withValues(alpha: 0.3)
                        : Colors.grey.shade500),
              ),
            );
          }),
        );
      }),
    );

    return SettingsVisualOptionCard(
      preview: preview,
      title: title,
      subtitle: subtitle,
      isSelected: isSelected,
      onTap: () => _onCalendarFormatChanged(id),
    );
  }

  Widget _buildClassicPreview({
    required AppThemePalette palette,
    required bool isSelected,
  }) {
    return Container(
      width: 80,
      height: 16,
      decoration: BoxDecoration(
        color: isSelected
            ? palette.primaryColor.withValues(alpha: 0.1)
            : Colors.grey.shade700.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          3,
          (index) => Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? palette.primaryColor : Colors.grey.shade500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernPreview({
    required AppThemePalette palette,
    required bool isSelected,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 55,
          height: 16,
          decoration: BoxDecoration(
            color: isSelected
                ? palette.primaryColor.withValues(alpha: 0.1)
                : Colors.grey.shade700.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              3,
              (index) => Container(
                width: 3,
                height: 3,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? palette.primaryColor : Colors.grey.shade500,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: palette.primaryColor,
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Center(
            child: AppIcon(icon: HugeIcons.strokeRoundedAdd01, size: 10, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
