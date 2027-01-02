import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/system_settings_service.dart';
import 'package:meditime/services/alarm_sound_service.dart';
import 'package:meditime/services/voice_service.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/screens/alarm/alarm_ringing_page.dart';
import 'package:meditime/screens/shared/guia_optimizacion_page.dart';
import 'package:meditime/screens/subscription/subscription_page.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/core/voice_alarm_helper.dart';

class NotificacionesOpcionesPage extends StatefulWidget {
  const NotificacionesOpcionesPage({super.key});

  @override
  State<NotificacionesOpcionesPage> createState() => _NotificacionesOpcionesPageState();
}

class _NotificacionesOpcionesPageState extends State<NotificacionesOpcionesPage>
    with WidgetsBindingObserver {
  bool _isRescheduling = false;
  final List<int> _snoozeOptions = [1, 5, 10, 15, 20, 30];
  bool _isIgnoringBattery = true;
  bool _canScheduleExact = true;
  bool _notificationsEnabled = true;
  bool _canUseFullScreen = true;
  String? _activePreviewId;
  Timer? _previewResetTimer;
  FlutterTts? _alarmPreviewTts;
  bool _isVoicePreviewPlaying = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkSystemSettings();
  }

  @override
  void dispose() {
    _previewResetTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    AlarmSoundService.stopPreview();
    _alarmPreviewTts?.stop();
    _alarmPreviewTts = null;
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkSystemSettings();
    }
  }

  Future<void> _checkSystemSettings() async {
    try {
      final ignoring = await SystemSettingsService.isIgnoringBatteryOptimizations();
      final exact = await SystemSettingsService.canScheduleExactAlarms();
      final notifs = await SystemSettingsService.areNotificationsEnabled();
      final fullScreen = await SystemSettingsService.canUseFullScreenIntent();
      if (mounted) {
        setState(() {
          _isIgnoringBattery = ignoring;
          _canScheduleExact = exact;
          _notificationsEnabled = notifs;
          _canUseFullScreen = fullScreen;
        });
      }
    } catch (_) {}
  }

  bool get _allSystemPermissionsOk =>
      _isIgnoringBattery && _canScheduleExact && _notificationsEnabled && _canUseFullScreen;

  Future<void> _togglePreview(
    String id, {
    String? uri,
    String? resourceName,
    String? soundType,
  }) async {
    _previewResetTimer?.cancel();
    if (_activePreviewId == id) {
      await AlarmSoundService.stopPreview();
      if (mounted) setState(() => _activePreviewId = null);
    } else {
      if (mounted) setState(() => _activePreviewId = id);
      await AlarmSoundService.playPreview(
        uri: uri,
        resourceName: resourceName,
        soundType: soundType,
      );
      _previewResetTimer = Timer(const Duration(seconds: 5), () {
        if (mounted && _activePreviewId == id) {
          setState(() => _activePreviewId = null);
        }
      });
    }
  }

  void _openAlarmSoundModal(BuildContext context) {
    AlarmSoundService.stopPreview();
    setState(() => _activePreviewId = null);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const _AlarmToneSelectorSheet(),
    );
  }

  Future<void> _onReminderModeChanged(DoseReminderMode mode) async {
    if (_isRescheduling) return;
    final preferenceNotifier = context.read<PreferenceNotifier>();
    if (preferenceNotifier.reminderMode == mode) return;

    setState(() {
      _isRescheduling = true;
    });

    final authService = context.read<AuthService>();
    final user = authService.currentUser;

    try {
      await preferenceNotifier.setReminderMode(mode);

      if (user != null) {
        debugPrint("Preferencia de recordatorio cambiada a ${mode.name}. Reactivando alarmas...");
        await NotificationService.reactivateAlarmsForUser(user.uid);
        debugPrint("Alarmas reactivadas.");
      }

      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)?.notificationsModeUpdatedSnack ??
                    'Modo de recordatorio actualizado.',
              ),
              backgroundColor: AppTheme.successColor,
              duration: const Duration(seconds: 2),
            ),
          );

        if (mode == DoseReminderMode.alarm) {
          final canFullScreen =
              await SystemSettingsService.canUseFullScreenIntent();
          await _checkSystemSettings();
          if (!canFullScreen && mounted) {
            final palette = AppTheme.of(context);
            final dialogL10n = AppLocalizations.of(context);
            showDialog<void>(
              context: context,
              builder: (dialogContext) => AlertDialog(
                backgroundColor: palette.cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Row(
                  children: [
                    const AppIcon(
                      icon: HugeIcons.strokeRoundedFullscreen,
                      color: Colors.deepPurple,
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        dialogL10n?.fullScreenDialogTitle ??
                            'Activa pantalla completa',
                        style: TextStyle(
                          color: palette.primaryTextColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                content: Text(
                  dialogL10n?.fullScreenDialogBody ??
                      'Para que el Modo Alarma se abra a pantalla completa al sonar (y no como una notificación normal), autoriza el permiso de pantalla completa en los ajustes de Android.',
                  style: TextStyle(
                    color: palette.secondaryTextColor,
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: Text(dialogL10n?.fullScreenDialogLater ?? 'Más tarde'),
                  ),
                  FilledButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      SystemSettingsService.openFullScreenIntentSettings();
                    },
                    child: Text(dialogL10n?.fullScreenDialogEnable ?? 'Activar'),
                  ),
                ],
              ),
            );
          }
        }
      }
    } catch (e) {
      debugPrint("Error cambiando modo de recordatorio: $e");
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)?.notificationsModeReactivateError ??
                    'No se pudieron reactivar las alarmas. Intenta de nuevo.',
              ),
              backgroundColor: AppTheme.errorColor,
              duration: const Duration(seconds: 2),
            ),
          );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isRescheduling = false;
        });
      }
    }
  }

  Future<void> _onSnoozeDurationChanged(int? newDuration) async {
    if (newDuration == null) return;

    final preferenceNotifier = context.read<PreferenceNotifier>();
    await preferenceNotifier.setSnoozeDuration(newDuration);

    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)?.notificationsSnoozeSavedSnack('$newDuration') ??
                'Tiempo de aplazamiento guardado ($newDuration min).',
          ),
          backgroundColor: AppTheme.successColor,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _showCustomSnoozeDialog(BuildContext context) {
    final controller = TextEditingController();
    final l10n = AppLocalizations.of(context);
    final palette = AppTheme.of(context);
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: palette.cardColor,
          title: Text(
            l10n?.notificationsSnoozeCustomTitle ?? 'Tiempo personalizado',
            style: TextStyle(
              color: palette.primaryTextColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n?.notificationsSnoozeCustomPrompt ??
                    'Ingresa el tiempo de aplazamiento en minutos (1 a 120):',
                style: TextStyle(color: palette.secondaryTextColor, fontSize: 13),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                autofocus: true,
                style: TextStyle(color: palette.primaryTextColor),
                decoration: InputDecoration(
                  hintText: l10n?.notificationsSnoozeCustomHint ?? 'Ej. 8',
                  hintStyle: TextStyle(
                    color: palette.secondaryTextColor.withValues(alpha: 0.5),
                  ),
                  suffixText: 'min',
                  suffixStyle: TextStyle(color: palette.secondaryTextColor),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: (palette.showCardBorder || palette.highContrast)
                        ? BorderSide(color: palette.borderColor)
                        : BorderSide.none,
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: palette.primaryColor),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n?.commonCancel ?? 'Cancelar'),
            ),
            TextButton(
              onPressed: () {
                final text = controller.text.trim();
                final val = int.tryParse(text);
                if (val != null && val > 0 && val <= 120) {
                  Navigator.pop(dialogContext);
                  _onSnoozeDurationChanged(val);
                } else {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(
                          l10n?.notificationsSnoozeInvalidSnack ??
                              'Ingresa un número válido entre 1 y 120 minutos.',
                        ),
                        backgroundColor: AppTheme.errorColor,
                      ),
                    );
                }
              },
              child: Text(l10n?.commonSave ?? 'Guardar'),
            ),
          ],
        );
      },
    ).whenComplete(controller.dispose);
  }

  Future<void> _openAlarmTest(BuildContext context) async {
    await AlarmSoundService.stopPreview();
    if (mounted) {
      setState(() => _activePreviewId = null);
    }
    if (!context.mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AlarmRingingPage(
          userId: '',
          docId: '',
          doseTime: DateTime.now(),
          nombreMedicamento: 'Paracetamol 500mg',
          dosisPorToma: 1,
          presentacion: 'tableta',
          isTest: true,
        ),
      ),
    );
  }

  String _getModeDetailedDescription(
    DoseReminderMode mode,
    AppLocalizations? l10n,
  ) {
    switch (mode) {
      case DoseReminderMode.alarm:
        return l10n?.notificationsModeAlarmDesc ??
            'Modo Alarma (Recomendado): Suena en bucle continuo y enciende la pantalla completa como un despertador hasta que confirmes o aplaces la toma.';
      case DoseReminderMode.active:
        return l10n?.notificationsModeActiveDesc ??
            'Modo Activo: Muestra una notificación interactiva con sonido y botones rápidos para marcar la toma como Tomada, Omitida o Aplazada.';
      case DoseReminderMode.automatic:
        return l10n?.notificationsModeAutoDesc ??
            'Modo Informativo: Envía un aviso discreto a la hora programada y registra la toma automáticamente en tu agenda.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final preferenceNotifier = context.watch<PreferenceNotifier>();
    final currentMode = preferenceNotifier.reminderMode;

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.notificationsTitle ?? 'Notificaciones y Alarmas'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: palette.primaryTextColor,
        ),
      ),
      body: _isRescheduling
          ? const Center(child: CircularProgressIndicator())
          : ModernContentFade(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  SettingsSectionHeader(
                    title: l10n?.notificationsSectionMode ?? 'Modo de Recordatorio',
                    topPadding: 0,
                  ),

                  SettingsCardWrapper(
                    title: l10n?.notificationsCardManagementTitle ?? 'Gestión de tomas',
                    subtitle: l10n?.notificationsCardManagementSubtitle ??
                        'Selecciona entre aviso discreto, notificación interactiva o despertador.',
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SettingsVisualOptionCard(
                              title: l10n?.notificationsModeAuto ?? 'Informativo',
                              subtitle: l10n?.notificationsModeAutoSubtitle ?? 'Toma automática',
                              preview: _buildAutoModePreview(
                                isSelected: currentMode == DoseReminderMode.automatic,
                              ),
                              isSelected: currentMode == DoseReminderMode.automatic,
                              selectedColor: AppTheme.successColor,
                              onTap: _isRescheduling
                                  ? () {}
                                  : () => _onReminderModeChanged(DoseReminderMode.automatic),
                            ),
                            const SizedBox(width: 8),
                            SettingsVisualOptionCard(
                              title: l10n?.notificationsModeActive ?? 'Modo Activo',
                              subtitle: l10n?.notificationsModeActiveSubtitle ?? 'Con botones',
                              preview: _buildActiveModePreview(
                                isSelected: currentMode == DoseReminderMode.active,
                              ),
                              isSelected: currentMode == DoseReminderMode.active,
                              selectedColor: palette.primaryColor,
                              onTap: _isRescheduling
                                  ? () {}
                                  : () => _onReminderModeChanged(DoseReminderMode.active),
                            ),
                            const SizedBox(width: 8),
                            SettingsVisualOptionCard(
                              title: l10n?.notificationsModeAlarm ?? 'Modo Alarma',
                              subtitle: l10n?.notificationsModeAlarmSubtitle ?? 'Pantalla completa',
                              preview: _buildAlarmModePreview(
                                isSelected: currentMode == DoseReminderMode.alarm,
                              ),
                              isSelected: currentMode == DoseReminderMode.alarm,
                              selectedColor: AppTheme.errorColor,
                              onTap: _isRescheduling
                                  ? () {}
                                  : () => _onReminderModeChanged(DoseReminderMode.alarm),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: palette.surfaceColor,
                            borderRadius: BorderRadius.circular(12),
                            border: AppTheme.cardBorderOf(context),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppIcon(
icon: currentMode == DoseReminderMode.alarm
                                    ? HugeIcons.strokeRoundedAlarmClockCheck
                                    : (currentMode == DoseReminderMode.active
                                        ? HugeIcons.strokeRoundedNotification01
                                        : HugeIcons.strokeRoundedInformationCircle),
size: 18,
color: currentMode == DoseReminderMode.alarm
                                    ? AppTheme.errorColor
                                    : palette.primaryColor,
),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _getModeDetailedDescription(currentMode, l10n),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: palette.secondaryTextColor,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SettingsSectionHeader(
                    title: l10n?.notificationsSectionSoundSnoozeTest ??
                        'Sonido, Aplazamiento y Prueba',
                    topPadding: 8,
                  ),

                  _buildAlarmSoundCard(context, preferenceNotifier),

                  _buildVoiceAlarmCard(context, preferenceNotifier),

                  _buildAlarmStyleCard(context, preferenceNotifier),

                  _buildSnoozeCard(context, preferenceNotifier),

                  SettingsCardWrapper(
                    title: l10n?.notificationsLiveSimTitle ?? 'Simulación en Vivo',
                    subtitle: l10n?.notificationsLiveSimSubtitle ??
                        'Comprueba cómo se verá y sonará la pantalla completa del Modo Alarma en tu teléfono.',
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _openAlarmTest(context),
                        icon: const AppIcon(icon: HugeIcons.strokeRoundedAlarmClockCheck, size: 20),
                        label: Text(
                          l10n?.notificationsTestAlarmButton ?? 'Probar Modo Alarma Ahora',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: palette.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SettingsSectionHeader(
                    title: l10n?.notificationsSectionReliabilityPrivacy ??
                        'Fiabilidad del Sistema y Privacidad',
                    topPadding: 8,
                  ),

                  SettingsCardWrapper(
                    title: l10n?.notificationsReliabilityCardTitle ??
                        'Fiabilidad de Alarmas y Batería',
                    subtitle: l10n?.notificationsReliabilityCardSubtitle ??
                        'Verifica que Android autorice a MedDue a sonar puntualmente en segundo plano.',
                    trailingHeader: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _allSystemPermissionsOk
                            ? AppTheme.successColor.withValues(alpha: 0.12)
                            : Colors.amber.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _allSystemPermissionsOk
                            ? (l10n?.notificationsStatusOptimal ?? 'Óptimo')
                            : (l10n?.notificationsStatusReview ?? 'Revisar'),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: _allSystemPermissionsOk
                              ? AppTheme.successColor
                              : Colors.amber.shade800,
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: _allSystemPermissionsOk
                                ? const Color(0xFF10B981).withValues(alpha: 0.1)
                                : const Color(0xFFF59E0B).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(14),
                            border: (palette.showCardBorder || palette.highContrast)
                                ? Border.all(
                                    color: _allSystemPermissionsOk
                                        ? const Color(0xFF10B981).withValues(alpha: 0.3)
                                        : const Color(0xFFF59E0B).withValues(alpha: 0.3),
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              AppIcon(
icon: _allSystemPermissionsOk
                                    ? HugeIcons.strokeRoundedCheckmarkCircle02
                                    : HugeIcons.strokeRoundedAlert02,
color: _allSystemPermissionsOk
                                    ? const Color(0xFF10B981)
                                    : const Color(0xFFF59E0B),
size: 24,
),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _allSystemPermissionsOk
                                      ? (l10n?.notificationsPermissionsOk ??
                                          'Batería, notificaciones y alarmas exactas están correctamente autorizadas.')
                                      : (l10n?.notificationsPermissionsMissing ??
                                          'Faltan permisos clave o el ahorro de batería está activo, lo que podría retrasar o silenciar alarmas.'),
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: _allSystemPermissionsOk
                                        ? const Color(0xFF10B981)
                                        : const Color(0xFFF59E0B),
                                    height: 1.3,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              await Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const GuiaOptimizacionPage(),
                                ),
                              );
                              _checkSystemSettings();
                            },
                            icon: const AppIcon(icon: HugeIcons.strokeRoundedSettings02, size: 18),
                            label: Text(
                              l10n?.notificationsOpenOptimizationGuide ??
                                  'Abrir Guía de Optimización del Dispositivo',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: palette.primaryColor,
                              backgroundColor: (palette.showCardBorder || palette.highContrast)
                                  ? null
                                  : palette.primaryColor.withValues(alpha: 0.10),
                              side: (palette.showCardBorder || palette.highContrast)
                                  ? BorderSide(color: palette.primaryColor)
                                  : BorderSide.none,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SettingsSwitchTileCard(
                    title: l10n?.notificationsHideMedTitle ??
                        'Ocultar fármaco en pantalla bloqueada',
                    description: l10n?.notificationsHideMedSubtitle ??
                        'Oculta el nombre específico del medicamento en las notificaciones mientras el teléfono está bloqueado.',
                    value: preferenceNotifier.hideMedicineNameOnLockScreen,
                    icon: HugeIcons.strokeRoundedEyeOff,
                    activeColor: Colors.deepPurple,
                    onChanged: (bool value) async {
                      await preferenceNotifier.setHideMedicineNameOnLockScreen(value);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                value
                                    ? (l10n?.notificationsHideMedOnSnack ??
                                        'Nombre de medicamentos oculto en pantalla de bloqueo.')
                                    : (l10n?.notificationsHideMedOffSnack ??
                                        'Nombre de medicamentos visible en pantalla de bloqueo.'),
                              ),
                              backgroundColor: palette.primaryColor,
                              duration: const Duration(seconds: 2),
                            ),
                          );
                      }
                    },
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _toggleVoiceAlarmPreview(
    BuildContext context,
    PreferenceNotifier preferenceNotifier,
  ) async {
    if (_isVoicePreviewPlaying) {
      await _alarmPreviewTts?.stop();
      if (mounted) setState(() => _isVoicePreviewPlaying = false);
      return;
    }

    final langCode =
        Localizations.maybeLocaleOf(context)?.languageCode ?? 'es';
    await AlarmSoundService.stopPreview();
    if (mounted) {
      setState(() {
        _activePreviewId = null;
        _isVoicePreviewPlaying = true;
      });
    }

    final includeName = preferenceNotifier.voiceAlarmIncludePatientName;
    final includeDose = preferenceNotifier.voiceAlarmIncludeDose;
    final includeLocation = preferenceNotifier.voiceAlarmIncludeLocation;

    final lower = langCode.toLowerCase();
    final samplePhrase = buildVoiceAlarmPhrase(
      langCode: langCode,
      medicationName: lower.startsWith('en')
          ? 'Paracetamol 500 milligrams'
          : (lower.startsWith('pt')
              ? 'Paracetamol 500 miligramas'
              : 'Paracetamol 500 miligramos'),
      doseText: includeDose
          ? (lower.startsWith('en')
              ? '1 tablet'
              : (lower.startsWith('pt') ? '1 comprimido' : '1 tableta'))
          : null,
      personName: includeName ? (lower.startsWith('en') ? 'Maria' : 'María') : null,
      location: includeLocation ? '204' : null,
      isCaregiverPatient: false,
      isAnimal: false,
      hideMedName: false,
      includeLocation: includeLocation,
    );

    final tts = _alarmPreviewTts ?? FlutterTts();
    _alarmPreviewTts = tts;
    await configureAlarmTts(
      tts,
      langCode: langCode,
      voiceName: preferenceNotifier.voiceAlarmVoiceName ??
          preferenceNotifier.midiVoiceName,
      voiceLocale: preferenceNotifier.voiceAlarmVoiceLocale ??
          preferenceNotifier.midiVoiceLocale,
      speedMultiplier: preferenceNotifier.midiVoiceSpeed,
    );

    try {
      await tts.speak(samplePhrase);
    } finally {
      if (mounted) {
        setState(() => _isVoicePreviewPlaying = false);
      }
    }
  }

  Future<void> _openAlarmVoiceSelector(
    BuildContext context,
    PreferenceNotifier preferenceNotifier,
  ) async {
    final l10n = AppLocalizations.of(context);
    final palette = AppTheme.of(context);
    final langCode =
        Localizations.maybeLocaleOf(context)?.languageCode ?? 'es';
    final voiceService = VoiceService();
    await voiceService.updateLanguage(langCode);
    final voices = await voiceService.getAvailableVoices(forceRefresh: true);
    voiceService.dispose();

    if (!context.mounted) return;
    final currentVoiceName = preferenceNotifier.voiceAlarmVoiceName ??
        preferenceNotifier.midiVoiceName;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: palette.cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Text(
                l10n?.voiceAlarmVoiceTitle ?? 'Voz de la alarma',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: palette.primaryTextColor,
                ),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    ListTile(
                      leading: AppIcon(
                        icon: HugeIcons.strokeRoundedVolumeHigh,
                        color: currentVoiceName == null
                            ? palette.primaryColor
                            : palette.secondaryTextColor,
                        size: 20,
                      ),
                      title: Text(
                        l10n?.voiceAlarmVoiceSystemDefault ??
                            'Predeterminada del sistema',
                        style: TextStyle(
                          color: palette.primaryTextColor,
                          fontWeight: currentVoiceName == null
                              ? FontWeight.bold
                              : FontWeight.w500,
                        ),
                      ),
                      trailing: currentVoiceName == null
                          ? AppIcon(
                              icon: HugeIcons.strokeRoundedTick02,
                              color: palette.primaryColor,
                              size: 18,
                            )
                          : null,
                      onTap: () {
                        preferenceNotifier.setVoiceAlarmVoice(null, null);
                        Navigator.pop(sheetContext);
                      },
                    ),
                    for (final v in voices)
                      ListTile(
                        leading: AppIcon(
                          icon: HugeIcons.strokeRoundedVoice,
                          color: currentVoiceName == v.name
                              ? palette.primaryColor
                              : palette.secondaryTextColor,
                          size: 20,
                        ),
                        title: Text(
                          v.displayName,
                          style: TextStyle(
                            color: palette.primaryTextColor,
                            fontWeight: currentVoiceName == v.name
                                ? FontWeight.bold
                                : FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          v.locale,
                          style: TextStyle(
                            fontSize: 12,
                            color: palette.secondaryTextColor,
                          ),
                        ),
                        trailing: currentVoiceName == v.name
                            ? AppIcon(
                                icon: HugeIcons.strokeRoundedTick02,
                                color: palette.primaryColor,
                                size: 18,
                              )
                            : null,
                        onTap: () {
                          preferenceNotifier.setVoiceAlarmVoice(
                            v.name,
                            v.locale,
                          );
                          if (preferenceNotifier.midiVoiceName == null) {
                            preferenceNotifier.setMidiVoice(v.name, v.locale);
                          }
                          Navigator.pop(sheetContext);
                        },
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _buildVoiceAlarmCard(
    BuildContext context,
    PreferenceNotifier preferenceNotifier,
  ) {
    final l10n = AppLocalizations.of(context);
    final palette = AppTheme.of(context);
    final canUse = context.watch<SubscriptionNotifier>().canUseVoiceAlarm;

    if (!canUse) {
      return SettingsActionTileCard(
        title: l10n?.voiceAlarmCardTitle ?? 'Alarma con Voz',
        subtitle: l10n?.voiceAlarmProLockedSubtitle ??
            'Disponible en planes Pro y Familiar. Toca para ver planes.',
        icon: HugeIcons.strokeRoundedVoice,
        iconColor: palette.primaryColor,
        isPro: true,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SubscriptionPage()),
        ),
      );
    }

    final enabled = preferenceNotifier.voiceAlarmEnabled;
    final includeName = preferenceNotifier.voiceAlarmIncludePatientName;
    final includeDose = preferenceNotifier.voiceAlarmIncludeDose;
    final includeLocation = preferenceNotifier.voiceAlarmIncludeLocation;
    final speakOnBanner = preferenceNotifier.voiceAlarmSpeakOnBanner;
    final repeatEnabled = preferenceNotifier.voiceAlarmRepeat;
    final repeatIntervalSec =
        preferenceNotifier.voiceAlarmRepeatIntervalSeconds;

    return SettingsCardWrapper(
      title: l10n?.voiceAlarmCardTitle ?? 'Alarma con Voz',
      subtitle: l10n?.voiceAlarmCardSubtitle ??
          'Lee en voz alta el medicamento y la persona al sonar la alarma. Ideal para adultos mayores y familias.',
      child: Column(
        children: [
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(
              l10n?.voiceAlarmEnableTitle ?? 'Activar alarma hablada',
              style: TextStyle(
                color: palette.primaryTextColor,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            secondary: AppIcon(
              icon: HugeIcons.strokeRoundedVoice,
              color: enabled ? palette.primaryColor : palette.secondaryTextColor,
              size: 22,
            ),
            value: enabled,
            activeTrackColor: palette.primaryColor,
            onChanged: (val) => preferenceNotifier.setVoiceAlarmEnabled(val),
          ),
          if (enabled) ...[
            const Divider(height: 12),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n?.voiceAlarmIncludeNameTitle ??
                    'Decir nombre de la persona',
                style: TextStyle(
                  color: palette.primaryTextColor,
                  fontSize: 13.5,
                ),
              ),
              value: includeName,
              activeTrackColor: palette.primaryColor,
              onChanged: (val) =>
                  preferenceNotifier.setVoiceAlarmIncludePatientName(val),
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n?.voiceAlarmIncludeDoseTitle ?? 'Decir dosis a tomar',
                style: TextStyle(
                  color: palette.primaryTextColor,
                  fontSize: 13.5,
                ),
              ),
              value: includeDose,
              activeTrackColor: palette.primaryColor,
              onChanged: (val) =>
                  preferenceNotifier.setVoiceAlarmIncludeDose(val),
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n?.voiceAlarmIncludeLocationTitle ??
                    'Decir habitación / ubicación',
                style: TextStyle(
                  color: palette.primaryTextColor,
                  fontSize: 13.5,
                ),
              ),
              value: includeLocation,
              activeTrackColor: palette.primaryColor,
              onChanged: (val) =>
                  preferenceNotifier.setVoiceAlarmIncludeLocation(val),
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n?.voiceAlarmSpeakOnBannerTitle ??
                    'Hablar también en notificación flotante',
                style: TextStyle(
                  color: palette.primaryTextColor,
                  fontSize: 13.5,
                ),
              ),
              value: speakOnBanner,
              activeTrackColor: palette.primaryColor,
              onChanged: (val) =>
                  preferenceNotifier.setVoiceAlarmSpeakOnBanner(val),
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n?.voiceAlarmRepeatTitle ?? 'Repetir aviso de voz',
                style: TextStyle(
                  color: palette.primaryTextColor,
                  fontSize: 13.5,
                ),
              ),
              value: repeatEnabled,
              activeTrackColor: palette.primaryColor,
              onChanged: (val) => preferenceNotifier.setVoiceAlarmRepeat(val),
            ),
            if (repeatEnabled)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n?.voiceAlarmRepeatIntervalTitle ??
                          'Intervalo de repetición',
                      style: TextStyle(
                        color: palette.secondaryTextColor,
                        fontSize: 13,
                      ),
                    ),
                    DropdownButton<int>(
                      value: const [3, 5, 8, 10, 15].contains(repeatIntervalSec)
                          ? repeatIntervalSec
                          : 5,
                      underline: const SizedBox.shrink(),
                      dropdownColor: palette.cardColor,
                      style: TextStyle(
                        color: palette.primaryColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                      items: const [3, 5, 8, 10, 15]
                          .map(
                            (sec) => DropdownMenuItem<int>(
                              value: sec,
                              child: Text('${sec}s'),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          preferenceNotifier
                              .setVoiceAlarmRepeatIntervalSeconds(val);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: AppIcon(
                icon: HugeIcons.strokeRoundedVolumeHigh,
                color: palette.primaryColor,
                size: 20,
              ),
              title: Text(
                l10n?.voiceAlarmVoiceTitle ?? 'Voz de la alarma',
                style: TextStyle(
                  color: palette.primaryTextColor,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                preferenceNotifier.voiceAlarmVoiceName ??
                    preferenceNotifier.midiVoiceName ??
                    (l10n?.voiceAlarmVoiceSystemDefault ??
                        'Predeterminada del sistema'),
                style: TextStyle(
                  color: palette.secondaryTextColor,
                  fontSize: 12,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const AppIcon(
                icon: HugeIcons.strokeRoundedArrowRight01,
                size: 18,
                color: Colors.grey,
              ),
              onTap: () => _openAlarmVoiceSelector(context, preferenceNotifier),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () =>
                    _toggleVoiceAlarmPreview(context, preferenceNotifier),
                icon: AppIcon(
                  icon: _isVoicePreviewPlaying
                      ? HugeIcons.strokeRoundedStop
                      : HugeIcons.strokeRoundedVolumeHigh,
                  size: 18,
                  color: palette.primaryColor,
                ),
                label: Text(
                  _isVoicePreviewPlaying
                      ? (l10n?.voiceAlarmStopPreviewButton ?? 'Detener ejemplo')
                      : (l10n?.voiceAlarmPreviewButton ?? 'Escuchar ejemplo'),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: palette.primaryColor,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: palette.primaryColor.withValues(alpha: 0.35),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAlarmStyleCard(
    BuildContext context,
    PreferenceNotifier preferenceNotifier,
  ) {
    final l10n = AppLocalizations.of(context);
    final palette = AppTheme.of(context);
    final selectedColorKey = preferenceNotifier.alarmThemeColor;
    final animatedBg = preferenceNotifier.alarmAnimatedBackground;
    final photoPath = preferenceNotifier.alarmBackgroundImagePath;
    final hasPhoto = photoPath != null && File(photoPath).existsSync();

    const swatches = <MapEntry<String, Color>>[
      MapEntry('blue', Color(0xFF2563EB)),
      MapEntry('emerald', Color(0xFF10B981)),
      MapEntry('purple', Color(0xFF8B5CF6)),
      MapEntry('amber', Color(0xFFF59E0B)),
      MapEntry('rose', Color(0xFFF43F5E)),
      MapEntry('teal', Color(0xFF14B8A6)),
    ];

    return SettingsCardWrapper(
      title: l10n?.alarmStyleCardTitle ?? 'Apariencia de la Alarma',
      subtitle: l10n?.alarmStyleCardSubtitle ??
          'Personaliza el color, la animación del fondo o elige una foto propia.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n?.alarmStyleColorLabel ?? 'Color de acento',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: palette.primaryTextColor,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: swatches.map((entry) {
              final isSelected = selectedColorKey == entry.key;
              return GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  preferenceNotifier.setAlarmThemeColor(entry.key);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: entry.value,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.white : Colors.transparent,
                      width: 2.5,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: entry.value.withValues(alpha: 0.45),
                              blurRadius: 10,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                  child: isSelected
                      ? const Center(
                          child: AppIcon(
                            icon: HugeIcons.strokeRoundedTick02,
                            color: Colors.white,
                            size: 18,
                          ),
                        )
                      : null,
                ),
              );
            }).toList(),
          ),
          const Divider(height: 24),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(
              l10n?.alarmStyleAnimatedBgTitle ??
                  'Fondo degradado en movimiento',
              style: TextStyle(
                color: palette.primaryTextColor,
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            secondary: AppIcon(
              icon: HugeIcons.strokeRoundedSparkles,
              color: animatedBg
                  ? palette.primaryColor
                  : palette.secondaryTextColor,
              size: 20,
            ),
            value: animatedBg,
            activeTrackColor: palette.primaryColor,
            onChanged: (val) =>
                preferenceNotifier.setAlarmAnimatedBackground(val),
          ),
          const Divider(height: 16),
          Text(
            l10n?.alarmStyleCustomPhotoTitle ?? 'Foto de fondo personalizada',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: palette.primaryTextColor,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              if (hasPhoto) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(
                    File(photoPath),
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () async {
                    final picker = ImagePicker();
                    final picked = await picker.pickImage(
                      source: ImageSource.gallery,
                      maxWidth: 1600,
                      imageQuality: 85,
                    );
                    if (picked != null) {
                      await preferenceNotifier
                          .setAlarmBackgroundImagePath(picked.path);
                    }
                  },
                  icon: AppIcon(
                    icon: HugeIcons.strokeRoundedImage02,
                    size: 18,
                    color: palette.primaryColor,
                  ),
                  label: Text(
                    hasPhoto
                        ? (l10n?.alarmStyleChangePhoto ?? 'Cambiar foto')
                        : (l10n?.alarmStylePickPhoto ?? 'Elegir foto'),
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: palette.primaryColor,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: palette.primaryColor.withValues(alpha: 0.35),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              if (hasPhoto) ...[
                const SizedBox(width: 8),
                IconButton(
                  tooltip: l10n?.alarmStyleRemovePhoto ?? 'Quitar foto',
                  onPressed: () =>
                      preferenceNotifier.setAlarmBackgroundImagePath(null),
                  icon: const AppIcon(
                    icon: HugeIcons.strokeRoundedDelete02,
                    color: AppTheme.errorColor,
                    size: 20,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSnoozeCard(BuildContext context, PreferenceNotifier preferenceNotifier) {
    final l10n = AppLocalizations.of(context);
    final palette = AppTheme.of(context);
    final currentSnooze = preferenceNotifier.snoozeDuration;
    final List<int> displayOptions = List<int>.from(_snoozeOptions);
    if (!displayOptions.contains(currentSnooze)) {
      displayOptions.add(currentSnooze);
      displayOptions.sort();
    }

    final List<DropdownMenuItem<int>> dropdownItems = [
      for (final val in displayOptions)
        DropdownMenuItem<int>(
          value: val,
          child: Text('$val min'),
        ),
      DropdownMenuItem<int>(
        value: -1,
        child: Text(l10n?.notificationsSnoozeCustomOption ?? 'Personalizado...'),
      ),
    ];

    return SettingsActionTileCard(
      title: l10n?.notificationsSnoozeCardTitle ?? 'Tiempo de aplazamiento',
      subtitle: l10n?.notificationsSnoozeCardSubtitle ??
          'Minutos que esperará la alarma al pulsar "Posponer".',
      icon: HugeIcons.strokeRoundedNotificationSnooze01,
      iconColor: palette.primaryColor,
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        decoration: BoxDecoration(
          color: palette.surfaceColor,
          borderRadius: BorderRadius.circular(12),
          border: AppTheme.cardBorderOf(context),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: currentSnooze,
            dropdownColor: palette.cardColor,
            borderRadius: BorderRadius.circular(16),
            style: TextStyle(
              color: palette.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 13.5,
            ),
            icon: AppIcon(icon: HugeIcons.strokeRoundedArrowDown01, color: palette.primaryColor),
            items: dropdownItems,
            onChanged: (int? newValue) {
              if (newValue == -1) {
                _showCustomSnoozeDialog(context);
              } else {
                _onSnoozeDurationChanged(newValue);
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildActiveModePreview({required bool isSelected}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIcon(
icon: HugeIcons.strokeRoundedNotification01,
size: 15,
color: isSelected ? AppTheme.primaryColor : Colors.grey.shade500,
),
            const SizedBox(width: 3),
            Container(
              width: 26,
              height: 4,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.primaryColor.withValues(alpha: 0.4)
                    : Colors.grey.shade700.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 22,
              height: 8,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.primaryColor.withValues(alpha: 0.2)
                    : Colors.grey.shade700.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Center(
                child: Container(
                  width: 10,
                  height: 2,
                  color: isSelected ? AppTheme.primaryColor : Colors.grey.shade500,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Container(
              width: 22,
              height: 8,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.primaryColor.withValues(alpha: 0.2)
                    : Colors.grey.shade700.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Center(
                child: Container(
                  width: 10,
                  height: 2,
                  color: isSelected ? AppTheme.primaryColor : Colors.grey.shade500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAutoModePreview({required bool isSelected}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIcon(
icon: HugeIcons.strokeRoundedCheckmarkCircle02,
size: 15,
color: isSelected ? AppTheme.successColor : Colors.grey.shade500,
),
            const SizedBox(width: 4),
            Container(
              width: 26,
              height: 4,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.successColor.withValues(alpha: 0.4)
                    : Colors.grey.shade700.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          width: 38,
          height: 3,
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.successColor.withValues(alpha: 0.3)
                : Colors.grey.shade700.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(1.5),
          ),
        ),
      ],
    );
  }

  Widget _buildAlarmModePreview({required bool isSelected}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIcon(
icon: HugeIcons.strokeRoundedAlarmClockCheck,
size: 16,
color: isSelected ? AppTheme.errorColor : Colors.grey.shade500,
),
            const SizedBox(width: 3),
            AppIcon(
icon: HugeIcons.strokeRoundedAudioWave01,
size: 14,
color: isSelected ? AppTheme.primaryColor : Colors.grey.shade500,
),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          width: 38,
          height: 4,
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.errorColor.withValues(alpha: 0.4)
                : Colors.grey.shade700.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildAlarmSoundCard(
    BuildContext context,
    PreferenceNotifier preferenceNotifier,
  ) {
    final l10n = AppLocalizations.of(context);
    final palette = AppTheme.of(context);
    final soundTitle = preferenceNotifier.alarmSoundTitle;
    final soundType = preferenceNotifier.alarmSoundType;
    final soundUri = preferenceNotifier.alarmSoundUri;
    final soundResource = preferenceNotifier.alarmSoundResource;

    final isCustom = soundType == 'custom';
    final isPreviewPlaying = _activePreviewId == 'current_selected_tone';

    return SettingsCardWrapper(
      title: l10n?.notificationsAlarmSoundTitle ?? 'Tono y Sonido de Alarma',
      subtitle: l10n?.notificationsAlarmSoundSubtitle ??
          'Configura el sonido del Modo Alarma con tonos de tu teléfono o personalizados de MedDue.',
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _openAlarmSoundModal(context),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: palette.surfaceColor,
                  borderRadius: BorderRadius.circular(16),
                  border: AppTheme.cardBorderOf(context),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: palette.primaryColor.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: AppIcon(
icon: isCustom ? HugeIcons.strokeRoundedMusicNote01 : HugeIcons.strokeRoundedNotification01,
color: palette.primaryColor,
size: 22,
),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            soundTitle,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: palette.primaryTextColor,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: isCustom
                                      ? Colors.indigo.withValues(alpha: 0.12)
                                      : Colors.teal.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  isCustom
                                      ? (l10n?.notificationsAlarmToneCustomBadge ??
                                          'Personalizado MedDue')
                                      : (l10n?.notificationsAlarmTonePhoneBadge ??
                                          'Tono del Teléfono'),
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: isCustom ? Colors.indigo : Colors.teal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: isPreviewPlaying
                          ? (l10n?.notificationsStopPreviewTooltip ??
                              'Detener vista previa')
                          : (l10n?.notificationsPlayPreviewTooltip ??
                              'Escuchar tono'),
                      icon: AppIcon(
icon: isPreviewPlaying
                            ? HugeIcons.strokeRoundedStopCircle
                            : HugeIcons.strokeRoundedPlayCircle,
color: palette.primaryColor,
size: 34,
),
                      onPressed: () {
                        _togglePreview(
                          'current_selected_tone',
                          uri: soundUri,
                          resourceName: soundResource,
                          soundType: soundType,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _openAlarmSoundModal(context),
              icon: const AppIcon(icon: HugeIcons.strokeRoundedSlidersHorizontal, size: 18),
              label: Text(
                l10n?.notificationsChangeToneButton ?? 'Cambiar Tono de Alarma',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: palette.primaryColor,
                backgroundColor: (palette.showCardBorder || palette.highContrast)
                    ? null
                    : palette.primaryColor.withValues(alpha: 0.10),
                side: (palette.showCardBorder || palette.highContrast)
                    ? BorderSide(color: palette.primaryColor)
                    : BorderSide.none,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Hoja modal inferior para seleccionar y escuchar tonos de alarma.
class _AlarmToneSelectorSheet extends StatefulWidget {
  const _AlarmToneSelectorSheet();

  @override
  State<_AlarmToneSelectorSheet> createState() => _AlarmToneSelectorSheetState();
}

class _AlarmToneSelectorSheetState extends State<_AlarmToneSelectorSheet> {
  int _tabIndex = 0; // 0: Personalizados MedDue, 1: Tonos del teléfono
  String? _previewId;
  List<Map<String, String>> _phoneRingtones = [];
  bool _loadingPhoneRingtones = true;

  @override
  void initState() {
    super.initState();
    _loadPhoneRingtones();
  }

  @override
  void dispose() {
    AlarmSoundService.stopPreview();
    super.dispose();
  }

  Future<void> _loadPhoneRingtones() async {
    try {
      final list = await AlarmSoundService.getRingtones();
      if (mounted) {
        setState(() {
          _phoneRingtones = list;
          _loadingPhoneRingtones = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loadingPhoneRingtones = false;
        });
      }
    }
  }

  Future<void> _togglePreview(
    String id, {
    String? uri,
    String? resourceName,
    String? soundType,
  }) async {
    if (_previewId == id) {
      await AlarmSoundService.stopPreview();
      if (mounted) setState(() => _previewId = null);
    } else {
      if (mounted) setState(() => _previewId = id);
      await AlarmSoundService.playPreview(
        uri: uri,
        resourceName: resourceName,
        soundType: soundType,
      );
    }
  }

  Future<void> _selectTone({
    required String type,
    required String title,
    String? uri,
    String? resourceName,
  }) async {
    final notifier = context.read<PreferenceNotifier>();
    await notifier.setAlarmSound(
      type: type,
      title: title,
      uri: uri,
      resourceName: resourceName,
    );

    _togglePreview(
      type == 'custom' ? (resourceName ?? type) : (uri ?? type),
      uri: uri,
      resourceName: resourceName,
      soundType: type,
    );
  }

  Future<void> _openSystemPicker() async {
    final notifier = context.read<PreferenceNotifier>();
    final result = await AlarmSoundService.openRingtonePicker(
      currentUri: notifier.alarmSoundUri,
    );
    if (result != null && mounted) {
      final title = result['title'] ?? 'Tono del teléfono';
      final uri = result['uri'] ?? '';
      await notifier.setAlarmSound(
        type: 'phone_tone',
        title: title,
        uri: uri,
      );
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        Navigator.pop(context);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                l10n?.notificationsToneSelectedSnack(title) ??
                    'Tono de alarma seleccionado: $title',
              ),
              backgroundColor: AppTheme.of(context).primaryColor,
              duration: const Duration(seconds: 2),
            ),
          );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final preferenceNotifier = context.watch<PreferenceNotifier>();
    final l10n = AppLocalizations.of(context);
    final palette = AppTheme.of(context);
    final currentSoundType = preferenceNotifier.alarmSoundType;
    final currentResource = preferenceNotifier.alarmSoundResource;
    final currentUri = preferenceNotifier.alarmSoundUri;

    final isDark = palette.isDark;
    final sheetBg = palette.cardColor;

    return Container(
      decoration: BoxDecoration(
        color: sheetBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: AppTheme.cardBorderOf(context),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.82,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n?.alarmToneSheetTitle ?? 'Tono de Alarma',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: palette.primaryTextColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n?.alarmToneSheetSubtitle ??
                                'Elige cómo sonará tu teléfono en el Modo Alarma',
                            style: TextStyle(
                              fontSize: 12,
                              color: palette.secondaryTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const AppIcon(icon: HugeIcons.strokeRoundedCancel01),
                      onPressed: () {
                        AlarmSoundService.stopPreview();
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: palette.surfaceColor,
                    borderRadius: BorderRadius.circular(14),
                    border: AppTheme.cardBorderOf(context),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            AlarmSoundService.stopPreview();
                            setState(() {
                              _tabIndex = 0;
                              _previewId = null;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: _tabIndex == 0
                                  ? palette.primaryColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppIcon(
icon: HugeIcons.strokeRoundedSparkles,
size: 16,
color: _tabIndex == 0
                                      ? Colors.white
                                      : palette.secondaryTextColor,
),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    l10n?.alarmToneTabCustom(
                                          '${AlarmSoundOption.customTones.length}',
                                        ) ??
                                        'Personalizados (${AlarmSoundOption.customTones.length})',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: _tabIndex == 0
                                          ? Colors.white
                                          : palette.secondaryTextColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            AlarmSoundService.stopPreview();
                            setState(() {
                              _tabIndex = 1;
                              _previewId = null;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: _tabIndex == 1
                                  ? palette.primaryColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppIcon(
icon: HugeIcons.strokeRoundedSmartPhone01,
size: 16,
color: _tabIndex == 1
                                      ? Colors.white
                                      : palette.secondaryTextColor,
),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    l10n?.alarmToneTabPhone ?? 'Del Teléfono',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: _tabIndex == 1
                                          ? Colors.white
                                          : palette.secondaryTextColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              Flexible(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  children: _tabIndex == 0
                      ? _buildCustomTonesList(
                          currentSoundType: currentSoundType,
                          currentResource: currentResource,
                          l10n: l10n,
                          palette: palette,
                        )
                      : _buildPhoneTonesList(
                          currentSoundType: currentSoundType,
                          currentUri: currentUri,
                          l10n: l10n,
                          palette: palette,
                        ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      AlarmSoundService.stopPreview();
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: palette.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      l10n?.alarmToneDoneButton ?? 'Listo',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  (String, String) _localizedCustomTone(
    AlarmSoundOption tone,
    AppLocalizations? l10n,
  ) {
    switch (tone.id) {
      case 'custom_meditime_campana':
        return (
          l10n?.alarmCustomCampanaTitle ?? tone.title,
          l10n?.alarmCustomCampanaSubtitle ?? tone.subtitle,
        );
      case 'custom_meditime_clasica':
        return (
          l10n?.alarmCustomClasicaTitle ?? tone.title,
          l10n?.alarmCustomClasicaSubtitle ?? tone.subtitle,
        );
      case 'custom_meditime_digital':
        return (
          l10n?.alarmCustomDigitalTitle ?? tone.title,
          l10n?.alarmCustomDigitalSubtitle ?? tone.subtitle,
        );
      case 'custom_meditime_suave':
        return (
          l10n?.alarmCustomSuaveTitle ?? tone.title,
          l10n?.alarmCustomSuaveSubtitle ?? tone.subtitle,
        );
      default:
        return (tone.title, tone.subtitle);
    }
  }

  List<Widget> _buildCustomTonesList({
    required String currentSoundType,
    required String? currentResource,
    required AppLocalizations? l10n,
    required AppThemePalette palette,
  }) {
    return AlarmSoundOption.customTones.map((tone) {
      final isSelected =
          currentSoundType == 'custom' && currentResource == tone.resourceName;
      final isPlaying = _previewId == tone.resourceName;
      final (toneTitle, toneSubtitle) = _localizedCustomTone(tone, l10n);

      return _buildToneItemTile(
        title: toneTitle,
        subtitle: toneSubtitle,
        badgeText: 'MedDue',
        badgeColor: Colors.indigo,
        icon: HugeIcons.strokeRoundedMusicNote01,
        isSelected: isSelected,
        isPlaying: isPlaying,
        l10n: l10n,
        palette: palette,
        onTap: () {
          _selectTone(
            type: 'custom',
            title: toneTitle,
            resourceName: tone.resourceName,
          );
        },
        onPlayToggle: () {
          _togglePreview(
            tone.resourceName!,
            resourceName: tone.resourceName,
            soundType: 'custom',
          );
        },
      );
    }).toList();
  }

  List<Widget> _buildPhoneTonesList({
    required String currentSoundType,
    required String? currentUri,
    required AppLocalizations? l10n,
    required AppThemePalette palette,
  }) {
    final List<Widget> items = [];

    final defaultAlarmTitle = l10n?.notificationsDefaultPhoneAlarm ??
        'Alarma del teléfono (Predeterminada)';
    final isAlarmDefaultSelected = currentSoundType == 'system_alarm';
    final isAlarmDefaultPlaying = _previewId == 'system_alarm';
    items.add(
      _buildToneItemTile(
        title: defaultAlarmTitle,
        subtitle: l10n?.alarmToneDefaultSubtitle ??
            'Tono oficial de la alarma de tu reloj del sistema',
        badgeText: l10n?.alarmToneBadgeSystem ?? 'Sistema',
        badgeColor: Colors.teal,
        icon: HugeIcons.strokeRoundedAlarmClock,
        isSelected: isAlarmDefaultSelected,
        isPlaying: isAlarmDefaultPlaying,
        l10n: l10n,
        palette: palette,
        onTap: () {
          _selectTone(
            type: 'system_alarm',
            title: defaultAlarmTitle,
            uri: 'content://settings/system/alarm_alert',
          );
        },
        onPlayToggle: () {
          _togglePreview(
            'system_alarm',
            uri: 'content://settings/system/alarm_alert',
            soundType: 'system_alarm',
          );
        },
      ),
    );

    final ringtoneTitle = l10n?.alarmToneRingtoneTitle ??
        'Tono de llamada del teléfono';
    final isRingtoneDefaultSelected = currentSoundType == 'system_ringtone';
    final isRingtoneDefaultPlaying = _previewId == 'system_ringtone';
    items.add(
      _buildToneItemTile(
        title: ringtoneTitle,
        subtitle: l10n?.alarmToneRingtoneSubtitle ??
            'Tono asignado a las llamadas entrantes',
        badgeText: l10n?.alarmToneBadgeSystem ?? 'Sistema',
        badgeColor: Colors.teal,
        icon: HugeIcons.strokeRoundedNotification01,
        isSelected: isRingtoneDefaultSelected,
        isPlaying: isRingtoneDefaultPlaying,
        l10n: l10n,
        palette: palette,
        onTap: () {
          _selectTone(
            type: 'system_ringtone',
            title: ringtoneTitle,
            uri: 'content://settings/system/ringtone',
          );
        },
        onPlayToggle: () {
          _togglePreview(
            'system_ringtone',
            uri: 'content://settings/system/ringtone',
            soundType: 'system_ringtone',
          );
        },
      ),
    );

    items.add(
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: InkWell(
          onTap: _openSystemPicker,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: palette.primaryColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
              border: (palette.showCardBorder || palette.highContrast)
                  ? Border.all(
                      color: palette.primaryColor.withValues(alpha: 0.3),
                    )
                  : null,
            ),
            child: Row(
              children: [
                AppIcon(
icon: HugeIcons.strokeRoundedFolder01,
color: palette.primaryColor,
size: 22,
),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n?.alarmToneSystemPickerTitle ??
                            'Elegir en selector del teléfono...',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: palette.primaryColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n?.alarmToneSystemPickerSubtitle ??
                            'Explora todos los tonos y sonidos almacenados en tu dispositivo',
                        style: TextStyle(
                          fontSize: 11,
                          color: palette.secondaryTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
                AppIcon(
icon: HugeIcons.strokeRoundedArrowRight01,
color: palette.primaryColor,
size: 14,
),
              ],
            ),
          ),
        ),
      ),
    );

    if (_loadingPhoneRingtones) {
      items.add(
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
          ),
        ),
      );
    } else if (_phoneRingtones.isNotEmpty) {
      items.add(
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 6),
          child: Text(
            l10n?.alarmToneDetectedHeader ??
                'TONOS DETECTADOS EN TU DISPOSITIVO',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              color: palette.secondaryTextColor,
            ),
          ),
        ),
      );

      for (var r in _phoneRingtones) {
        final title = r['title'] ?? (l10n?.alarmToneBadgeSystem ?? 'Tono del sistema');
        final uri = r['uri'] ?? '';
        final isSelected = currentSoundType == 'phone_tone' && currentUri == uri;
        final isPlaying = _previewId == uri;

        items.add(
          _buildToneItemTile(
            title: title,
            subtitle: l10n?.alarmToneInstalledSubtitle ??
                'Tono instalado en el teléfono',
            badgeText: l10n?.alarmToneBadgeDevice ?? 'Dispositivo',
            badgeColor: Colors.blueGrey,
            icon: HugeIcons.strokeRoundedMusicNote01,
            isSelected: isSelected,
            isPlaying: isPlaying,
            l10n: l10n,
            palette: palette,
            onTap: () {
              _selectTone(
                type: 'phone_tone',
                title: title,
                uri: uri,
              );
            },
            onPlayToggle: () {
              _togglePreview(
                uri,
                uri: uri,
                soundType: 'phone_tone',
              );
            },
          ),
        );
      }
    }

    return items;
  }

  Widget _buildToneItemTile({
    required String title,
    required String subtitle,
    required String badgeText,
    required Color badgeColor,
    required AppIconData icon,
    required bool isSelected,
    required bool isPlaying,
    required AppLocalizations? l10n,
    required AppThemePalette palette,
    required VoidCallback onTap,
    required VoidCallback onPlayToggle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? palette.primaryColor.withValues(alpha: 0.06)
            : palette.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: (palette.showCardBorder || palette.highContrast)
            ? Border.all(
                color: isSelected
                    ? palette.primaryColor
                    : palette.borderColor.withValues(alpha: 0.6),
                width: isSelected ? 1.5 : 1,
              )
            : null,
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: isSelected
                ? palette.primaryColor.withValues(alpha: 0.15)
                : palette.borderColor.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: AppIcon(
icon: icon,
color: isSelected ? palette.primaryColor : palette.secondaryTextColor,
size: 20,
),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            color: isSelected ? palette.primaryColor : palette.primaryTextColor,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                badgeText,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: badgeColor,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: palette.secondaryTextColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: AppIcon(
icon: isPlaying
                    ? HugeIcons.strokeRoundedStopCircle
                    : HugeIcons.strokeRoundedPlayCircle,
color: isPlaying ? palette.primaryColor : palette.secondaryTextColor,
size: 26,
),
              tooltip: isPlaying
                  ? (l10n?.alarmToneStopTooltip ?? 'Detener')
                  : (l10n?.alarmTonePlayTooltip ?? 'Probar'),
              onPressed: onPlayToggle,
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? palette.primaryColor : Colors.transparent,
                border: Border.all(
                  color: isSelected ? palette.primaryColor : Colors.grey.shade400,
                  width: isSelected ? 0 : 2,
                ),
              ),
              child: isSelected
                  ? const AppIcon(
icon: HugeIcons.strokeRoundedTick02,
color: Colors.white,
size: 13,
)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
