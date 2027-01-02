import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/screens/shared/guia_optimizacion_page.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/system_settings_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';

class PermisosPage extends StatefulWidget {
  const PermisosPage({super.key});

  @override
  State<PermisosPage> createState() => _PermisosPageState();
}

class _PermisosPageState extends State<PermisosPage>
    with WidgetsBindingObserver {
  bool _isLoading = true;
  bool _notificationsEnabled = true;
  bool _canScheduleExactAlarms = true;
  bool _canUseFullScreenIntent = true;
  bool _isIgnoringBattery = true;
  String _manufacturer = 'Android';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshPermissions();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshPermissions();
    }
  }

  Future<void> _refreshPermissions() async {
    try {
      final notifs = await SystemSettingsService.areNotificationsEnabled();
      final exact = await SystemSettingsService.canScheduleExactAlarms();
      final fullScreen = await SystemSettingsService.canUseFullScreenIntent();
      final battery = await SystemSettingsService.isIgnoringBatteryOptimizations();
      final brand = await SystemSettingsService.getManufacturer();
      if (!mounted) return;
      setState(() {
        _notificationsEnabled = notifs;
        _canScheduleExactAlarms = exact;
        _canUseFullScreenIntent = fullScreen;
        _isIgnoringBattery = battery;
        _manufacturer = brand;
        _isLoading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  int get _activeCount => [
        _notificationsEnabled,
        _canScheduleExactAlarms,
        _canUseFullScreenIntent,
        _isIgnoringBattery,
      ].where((e) => e).length;

  bool get _allOk => _activeCount == 4;

  bool get _isSamsung => _manufacturer.toLowerCase().contains('samsung');

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final isAlarmMode =
        context.watch<PreferenceNotifier>().reminderMode == DoseReminderMode.alarm;

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.optionsPermissions ?? 'Permisos'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: palette.primaryTextColor,
          actions: [
            IconButton(
              icon: AppIcon(
                icon: HugeIcons.strokeRoundedRefresh,
                color: palette.primaryColor,
              ),
              tooltip: l10n?.permissionsRefreshTooltip ?? 'Actualizar estado',
              onPressed: () {
                HapticFeedback.lightImpact();
                setState(() => _isLoading = true);
                _refreshPermissions();
              },
            ),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ModernContentFade(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  _buildSummaryCard(palette, l10n),
                  const SizedBox(height: 8),
                  SettingsSectionHeader(
                    title: l10n?.permissionsSectionAlarms ??
                        'Alarmas y Notificaciones',
                    topPadding: 8,
                  ),
                  SettingsCardWrapper(
                    title: l10n?.permissionsLiveStatusTitle ??
                        'Estado en tiempo real',
                    subtitle: l10n?.permissionsLiveStatusSubtitle ??
                        'Toca cualquier permiso para abrir directamente los ajustes de Android.',
                    child: Column(
                      children: [
                        _buildPermissionTile(
                          palette: palette,
                          l10n: l10n,
                          icon: HugeIcons.strokeRoundedNotification01,
                          iconColor: Colors.blue,
                          title: l10n?.permissionsNotificationsTitle ??
                              'Notificaciones',
                          subtitle: _notificationsEnabled
                              ? (l10n?.permissionsNotificationsOn ??
                                  'Activas y autorizadas')
                              : (l10n?.permissionsNotificationsOff ??
                                  'Desactivadas. No recibirás recordatorios.'),
                          isEnabled: _notificationsEnabled,
                          onTap: () =>
                              SystemSettingsService.openNotificationSettings(),
                        ),
                        const Divider(height: 20, thickness: 0.6),
                        _buildPermissionTile(
                          palette: palette,
                          l10n: l10n,
                          icon: HugeIcons.strokeRoundedAlarmClockCheck,
                          iconColor: Colors.indigo,
                          title: l10n?.permissionsExactAlarmsTitle ??
                              'Alarmas exactas',
                          subtitle: _canScheduleExactAlarms
                              ? (l10n?.permissionsExactAlarmsOn ??
                                  'Permitido. Sonará al minuto exacto.')
                              : (l10n?.permissionsExactAlarmsOff ??
                                  'Restringido. Android puede retrasar avisos.'),
                          isEnabled: _canScheduleExactAlarms,
                          onTap: () =>
                              SystemSettingsService.openExactAlarmSettings(),
                        ),
                        const Divider(height: 20, thickness: 0.6),
                        _buildPermissionTile(
                          palette: palette,
                          l10n: l10n,
                          icon: HugeIcons.strokeRoundedFullscreen,
                          iconColor: Colors.deepPurple,
                          title: l10n?.permissionsFullScreenTitle ??
                              'Pantalla completa',
                          badgeText: isAlarmMode
                              ? (l10n?.permissionsFullScreenBadge ??
                                  'Modo Alarma')
                              : null,
                          subtitle: _canUseFullScreenIntent
                              ? (l10n?.permissionsFullScreenOn ??
                                  'Autorizado. La alarma encenderá la pantalla.')
                              : (l10n?.permissionsFullScreenOff ??
                                  'Desactivado. Solo mostrará una notificación normal.'),
                          isEnabled: _canUseFullScreenIntent,
                          onTap: () => SystemSettingsService
                              .openFullScreenIntentSettings(),
                        ),
                        const Divider(height: 20, thickness: 0.6),
                        _buildPermissionTile(
                          palette: palette,
                          l10n: l10n,
                          icon: HugeIcons.strokeRoundedBatteryCharging01,
                          iconColor: AppTheme.successColor,
                          title: l10n?.permissionsBatteryTitle ??
                              'Batería sin restricciones',
                          subtitle: _isIgnoringBattery
                              ? (l10n?.permissionsBatteryOn ??
                                  'Óptimo. Sin ahorro de energía en segundo plano.')
                              : (l10n?.permissionsBatteryOff ??
                                  'Optimizada. El sistema puede suspender alarmas.'),
                          isEnabled: _isIgnoringBattery,
                          onTap: () => SystemSettingsService
                              .openBatteryOptimizationSettings(),
                        ),
                      ],
                    ),
                  ),
                  if (_isSamsung) ...[
                    SettingsSectionHeader(
                      title: l10n?.permissionsSamsungNoteTitle ??
                          'Nota para Samsung (One UI)',
                      topPadding: 8,
                    ),
                    SettingsCardWrapper(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.amber.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: AppIcon(
                              icon: HugeIcons.strokeRoundedInformationCircle,
                              color: Colors.amber.shade800,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              l10n?.permissionsSamsungNoteBody ??
                                  'Samsung One UI puede revocar "Pantalla completa" o volver a restringir la batería tras actualizar/reinstalar la app o ponerla en suspensión. En "Información de la app" desactiva "Gestionar app si no se usa" y añade MedDue a "Aplicaciones nunca suspendidas".',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: palette.secondaryTextColor,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  SettingsSectionHeader(
                    title: l10n?.permissionsSectionOther ??
                        'Otros Permisos y Sistema',
                    topPadding: 8,
                  ),
                  SettingsActionTileCard(
                    title: l10n?.permissionsAutoStartTitle(_manufacturer) ??
                        'Inicio automático / Batería ($_manufacturer)',
                    subtitle: l10n?.permissionsAutoStartSubtitle ??
                        'Permite que MedDue siga activo tras reiniciar o limpiar memoria.',
                    icon: HugeIcons.strokeRoundedPower,
                    iconColor: Colors.orange,
                    onTap: () => SystemSettingsService.openAutoStartSettings(),
                  ),
                  SettingsActionTileCard(
                    title: l10n?.permissionsAppInfoTitle ??
                        'Información de la app y permisos',
                    subtitle: l10n?.permissionsAppInfoSubtitle ??
                        'Cámara (QR), micrófono (Midi), ubicación (farmacias) y suspensión.',
                    icon: HugeIcons.strokeRoundedSettings01,
                    iconColor: Colors.teal,
                    onTap: () => SystemSettingsService.openAppDetailsSettings(),
                  ),
                  SettingsActionTileCard(
                    title: l10n?.permissionsGuideTitle ??
                        'Guía de optimización por marca',
                    subtitle: l10n?.permissionsGuideSubtitle ??
                        'Pasos detallados para evitar que Android silencie tus alarmas.',
                    icon: HugeIcons.strokeRoundedSmartPhone01,
                    iconColor: palette.primaryColor,
                    onTap: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const GuiaOptimizacionPage(),
                        ),
                      );
                      _refreshPermissions();
                    },
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSummaryCard(AppThemePalette palette, AppLocalizations? l10n) {
    final color = _allOk ? AppTheme.successColor : const Color(0xFFF59E0B);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(18),
        border: (palette.showCardBorder || palette.highContrast)
            ? Border.all(color: color.withValues(alpha: 0.35))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: AppIcon(
                icon: _allOk
                    ? HugeIcons.strokeRoundedCheckmarkCircle02
                    : HugeIcons.strokeRoundedAlert02,
                color: color,
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _allOk
                      ? (l10n?.permissionsSummaryReady('$_activeCount') ??
                          'Todo listo ($_activeCount de 4 activos)')
                      : (l10n?.permissionsSummaryPending('$_activeCount') ??
                          '$_activeCount de 4 permisos activos'),
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: palette.primaryTextColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _allOk
                      ? (l10n?.permissionsSummaryReadySubtitle ??
                          'MedDue puede sonar con pantalla completa y sin interrupciones.')
                      : (l10n?.permissionsSummaryPendingSubtitle ??
                          'Activa los permisos pendientes para asegurar tus alarmas.'),
                  style: TextStyle(
                    fontSize: 12.5,
                    color: palette.secondaryTextColor,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionTile({
    required AppThemePalette palette,
    required AppLocalizations? l10n,
    required AppIconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required bool isEnabled,
    required VoidCallback onTap,
    String? badgeText,
  }) {
    final statusColor =
        isEnabled ? AppTheme.successColor : const Color(0xFFF59E0B);

    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: AppIcon(
                  icon: icon,
                  color: iconColor,
                  size: 20,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: palette.primaryTextColor,
                        ),
                      ),
                      if (badgeText != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: palette.primaryColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            badgeText,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: palette.primaryColor,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: isEnabled
                          ? palette.secondaryTextColor
                          : Colors.amber.shade800,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                isEnabled
                    ? (l10n?.permissionsStatusActive ?? 'Activo')
                    : (l10n?.permissionsStatusEnable ?? 'Activar'),
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  color: statusColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
