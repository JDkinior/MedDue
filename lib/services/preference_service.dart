import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meditime/services/system_settings_service.dart';

/// Modos de recordatorio para la gestión de tomas de medicamentos.
enum DoseReminderMode {
  /// Notificación informativa breve. La toma se marca como tomada automáticamente.
  automatic,

  /// Notificación interactiva estándar con botones de acción (Tomar, Omitir, Aplazar).
  active,

  /// Alarma sonora continua (tono en bucle y vibración) con pantalla completa interactiva.
  alarm;

  static DoseReminderMode fromString(String? val) {
    switch (val) {
      case 'active':
        return DoseReminderMode.active;
      case 'alarm':
        return DoseReminderMode.alarm;
      case 'automatic':
      default:
        return DoseReminderMode.automatic;
    }
  }

  String toValue() {
    switch (this) {
      case DoseReminderMode.active:
        return 'active';
      case DoseReminderMode.alarm:
        return 'alarm';
      case DoseReminderMode.automatic:
        return 'automatic';
    }
  }
}

class PreferenceService {
  static const String _reminderModeKey = 'reminder_mode_type';
  static const String _notificationModeKey = 'notification_mode_active';
  static const String _snoozeDurationKey = 'snooze_duration_minutes';
  static const String _currentUserIdKey = 'current_user_id';
  static const String _revokedTreatmentsKey = 'revoked_treatments'; // String list of "userId|docId"
  static const String _tutorialShownPrefix = 'tutorial_shown_';
  static const String _tutorialModulePrefix = 'tutorial_module_completed_';
  static const String _calendarFormatKey = 'calendar_format_string';
  static const String _interfaceStyleKey = 'interface_style_string';
  static const String _themeModeKey = 'theme_mode_string';
  static const String _languageCodeKey = 'app_language_code';

  // Alarm Sound keys
  static const String _alarmSoundTypeKey = 'alarm_sound_type';
  static const String _alarmSoundTitleKey = 'alarm_sound_title';
  static const String _alarmSoundUriKey = 'alarm_sound_uri';
  static const String _alarmSoundResourceKey = 'alarm_sound_resource';

  // Accessibility keys
  static const String _highContrastKey = 'high_contrast_active';
  static const String _largeTextKey = 'large_text_active';
  static const String _largeButtonsKey = 'large_buttons_active';
  static const String _simplifiedInterfaceKey = 'simplified_interface_active';
  static const String _showCardBorderKey = 'show_card_border_active';
  static const String _enableScrollFadeKey = 'enable_scroll_fade_active';

  // Caregiver Mode keys
  static const String _caregiverModeActiveKey = 'caregiver_mode_active';
  static const String _caregiverModeTypeKey = 'caregiver_mode_type';
  static const String _caregiverActiveProfileKey = 'caregiver_active_profile';
  static const String _caregiverNotifyPatientDosesKey = 'caregiver_notify_patient_doses';
  static const String _caregiverIncludeLocationKey = 'caregiver_include_location';
  static const String _caregiverAlertOnMissedDoseKey = 'caregiver_alert_on_missed_dose';
  static const String _caregiverMissedDoseDelayKey = 'caregiver_missed_dose_delay_minutes';
  static const String _hidePersonalProfileKey = 'caregiver_hide_personal_profile';

  // Privacy keys
  static const String _hideMedicineNameOnLockScreenKey = 'hide_medicine_name_on_lock_screen';
  static const String _secureScreenKey = 'secure_screen_active';

  // Animal / Veterinary Mode keys
  static const String _animalModeActiveKey = 'animal_mode_active';
  static const String _lastAlarmChannelIdKey = 'last_alarm_channel_id';

  // Midi Voice Assistant keys
  static const String _midiVoiceNameKey = 'midi_voice_name';
  static const String _midiVoiceLocaleKey = 'midi_voice_locale';
  static const String _midiVoiceSpeedKey = 'midi_voice_speed';
  static const String _midiVoiceAutoReadKey = 'midi_voice_auto_read';
  static const String _midiResponseStyleKey = 'midi_response_style';

  // Voice Alarm keys (Pro / Familiar)
  static const String _voiceAlarmEnabledKey = 'voice_alarm_enabled';
  static const String _voiceAlarmIncludePatientNameKey =
      'voice_alarm_include_patient_name';
  static const String _voiceAlarmIncludeDoseKey = 'voice_alarm_include_dose';
  static const String _voiceAlarmSpeakOnBannerKey =
      'voice_alarm_speak_on_banner';
  static const String _voiceAlarmRepeatKey = 'voice_alarm_repeat';
  static const String _voiceAlarmRepeatIntervalSecondsKey =
      'voice_alarm_repeat_interval_seconds';
  static const String _voiceAlarmIncludeLocationKey =
      'voice_alarm_include_location';
  static const String _voiceAlarmVoiceNameKey = 'voice_alarm_voice_name';
  static const String _voiceAlarmVoiceLocaleKey = 'voice_alarm_voice_locale';
  static const String _voiceAlarmStopEpochKey = 'voice_alarm_stop_epoch';

  // Alarm Appearance keys
  static const String _alarmThemeColorKey = 'alarm_theme_color';
  static const String _alarmBackgroundImagePathKey =
      'alarm_background_image_path';
  static const String _alarmAnimatedBackgroundKey =
      'alarm_animated_background';
  static const String _animalModeTypeKey = 'animal_mode_type';
  static const String _animalActiveProfileKey = 'animal_active_profile';
  static const String _animalNotifyDosesKey = 'animal_notify_doses';
  static const String _animalIncludeLocationKey = 'animal_include_location';

  // Shared Workspace keys
  static const String _workspaceOwnerUidKey = 'subscription_workspace_owner_uid';
  static const String _isMultiUserWorkspaceKey = 'subscription_is_multi_user_workspace';
  static const String _lastAppliedPlanIdKey = 'subscription_last_applied_plan_id';

  // Onboarding & Terms keys
  static const String _onboardingCompletedPrefix = 'onboarding_completed_';
  static const String _termsAcceptedPrefix = 'terms_accepted_';
  static const String _termsAcceptedAtPrefix = 'terms_accepted_at_';
  static const String _termsAcceptedVersionPrefix = 'terms_accepted_version_';

  // Profile cache keys
  static const String _cachedUserNameKey = 'cached_user_name';
  static const String _cachedProfileImageUrlKey = 'cached_profile_image_url';
  static const String _cachedProfileLocalPathKey = 'cached_profile_local_path';

  // Animal & Caregiver Profile & Alarm tracking keys
  static const String _animalProfileIdsKey = 'animal_profile_ids';
  static const String _caregiverProfileIdsKey = 'caregiver_profile_ids';
  static const String _caregiverAlarmIdsKey = 'caregiver_alarm_ids';
  static const String _animalAlarmIdsKey = 'animal_alarm_ids';

  // Serializa operaciones read-modify-write sobre SharedPreferences para evitar
  // pérdida de entradas o corrupción JSON cuando varias alarmas coinciden al mismo minuto.
  static Future<void> _writeLock = Future<void>.value();

  static Future<T> _synchronized<T>(Future<T> Function() action) {
    final previous = _writeLock;
    final resultFuture = previous.then((_) => action());
    _writeLock = resultFuture.then<void>((_) {}, onError: (_) {});
    return resultFuture;
  }

  /// Recarga una sola vez el estado en disco de SharedPreferences (útil para lecturas por lotes o en isolates de fondo).
  Future<void> reload() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
  }

  // Offline resilience: Local dose statuses, pending sync actions, and schedule cache
  static const String _localDoseStatusPrefix = 'local_dose_status_';
  static const String _pendingOfflineActionsKey = 'pending_offline_dose_actions';
  static const String _treatmentScheduleCacheKey = 'treatment_schedule_cache_map';

  Future<void> saveThemeMode(String themeStr) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeModeKey, themeStr);
  }

  Future<String> getThemeMode({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_themeModeKey) ?? 'system';
  }

  Future<void> saveLanguageCode(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageCodeKey, code);
  }

  Future<String> getLanguageCode({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_languageCodeKey) ?? 'system';
  }

  Future<void> saveInterfaceStyle(String style) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_interfaceStyleKey, style);
  }

  Future<String> getInterfaceStyle({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_interfaceStyleKey) ?? 'classic';
  }

  Future<void> saveEnableScrollFade(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enableScrollFadeKey, value);
  }

  Future<bool> getEnableScrollFade({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_enableScrollFadeKey) ?? true;
  }

  Future<void> saveCalendarFormat(String format) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_calendarFormatKey, format);
  }

  Future<String> getCalendarFormat({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_calendarFormatKey) ?? 'weekly';
  }

  Future<void> saveReminderMode(DoseReminderMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_reminderModeKey, mode.toValue());
    // Mantener sincronizado el valor legacy para retrocompatibilidad
    await prefs.setBool(_notificationModeKey, mode == DoseReminderMode.active);
  }

  Future<DoseReminderMode> getReminderMode({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final modeStr = prefs.getString(_reminderModeKey);
    if (modeStr != null && modeStr.isNotEmpty) {
      return DoseReminderMode.fromString(modeStr);
    }
    // Fallback a la clave legacy booleana si existe
    final legacyActive = prefs.getBool(_notificationModeKey);
    if (legacyActive != null) {
      return legacyActive ? DoseReminderMode.active : DoseReminderMode.automatic;
    }
    return DoseReminderMode.automatic;
  }

  Future<void> saveNotificationMode(bool isActive) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notificationModeKey, isActive);
    await prefs.setString(
      _reminderModeKey,
      isActive ? DoseReminderMode.active.toValue() : DoseReminderMode.automatic.toValue(),
    );
  }

  // --- INICIO DE LA MODIFICACIÓN ---
  Future<bool> getNotificationMode({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();

    // 1. Forzamos la recarga de los datos desde el disco.
    // Esto es crucial para que el proceso en segundo plano obtenga el valor más reciente.
    if (reload) await prefs.reload();

    // 2. Si se guardó el nuevo modo, revisamos si es 'active'
    final modeStr = prefs.getString(_reminderModeKey);
    if (modeStr != null) {
      return modeStr == DoseReminderMode.active.toValue();
    }

    // 3. De lo contrario leemos el valor legacy
    return prefs.getBool(_notificationModeKey) ?? false;
  }

  Future<void> saveSnoozeDuration(int minutes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_snoozeDurationKey, minutes);
  }

  /// Obtiene la duración de aplazamiento guardada.
  /// Devuelve `10` minutos por defecto si no se ha guardado nada.
  Future<int> getSnoozeDuration({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getInt(_snoozeDurationKey) ?? 10;
  }

  Future<void> saveAlarmSound({
    required String type,
    required String title,
    String? uri,
    String? resourceName,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_alarmSoundTypeKey, type);
    await prefs.setString(_alarmSoundTitleKey, title);
    if (uri != null && uri.isNotEmpty) {
      await prefs.setString(_alarmSoundUriKey, uri);
    } else {
      await prefs.remove(_alarmSoundUriKey);
    }
    if (resourceName != null && resourceName.isNotEmpty) {
      await prefs.setString(_alarmSoundResourceKey, resourceName);
    } else {
      await prefs.remove(_alarmSoundResourceKey);
    }
  }

  Future<String> getAlarmSoundType({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_alarmSoundTypeKey) ?? 'system_alarm';
  }

  Future<String> getAlarmSoundTitle({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_alarmSoundTitleKey) ?? 'Alarma del teléfono (Predeterminada)';
  }

  Future<String?> getAlarmSoundUri({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final type = prefs.getString(_alarmSoundTypeKey) ?? 'system_alarm';
    if (type == 'custom') {
      return null;
    }
    return prefs.getString(_alarmSoundUriKey) ?? 'content://settings/system/alarm_alert';
  }

  Future<String?> getAlarmSoundResource({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_alarmSoundResourceKey);
  }

  // --- Accesibilidad ---
  Future<void> saveHighContrast(bool isActive) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_highContrastKey, isActive);
  }

  Future<bool> getHighContrast({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_highContrastKey) ?? false;
  }

  Future<void> saveLargeText(bool isActive) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_largeTextKey, isActive);
  }

  Future<bool> getLargeText({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_largeTextKey) ?? false;
  }

  Future<void> saveLargeButtons(bool isActive) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_largeButtonsKey, isActive);
  }

  Future<bool> getLargeButtons({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_largeButtonsKey) ?? false;
  }

  Future<void> saveSimplifiedInterface(bool isActive) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_simplifiedInterfaceKey, isActive);
  }

  Future<bool> getSimplifiedInterface({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_simplifiedInterfaceKey) ?? false;
  }

  Future<void> saveShowCardBorder(bool isActive) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_showCardBorderKey, isActive);
  }

  Future<bool> getShowCardBorder({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_showCardBorderKey) ?? false;
  }

  // --- Sesión de usuario actual ---
  Future<void> saveCurrentUserId(String? userId) async {
    final prefs = await SharedPreferences.getInstance();
    if (userId == null) {
      await prefs.remove(_currentUserIdKey);
    } else {
      await prefs.setString(_currentUserIdKey, userId);
    }
  }

  Future<String?> getCurrentUserId({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_currentUserIdKey);
  }

  Future<void> clearCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserIdKey);
  }

  // --- Tratamientos revocados localmente (para cortar callbacks offline) ---
  Future<void> addRevokedTreatment(String userId, String docId) => _synchronized(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final key = '$userId|$docId';
    final list = (prefs.getStringList(_revokedTreatmentsKey) ?? <String>[]).toSet();
    list.add(key);
    await prefs.setStringList(_revokedTreatmentsKey, list.toList());
    await _removeTreatmentScheduleCacheUnlocked(prefs, userId, docId);
    await prefs.remove(_doseLedgerKey(userId, docId));
    await _removePendingOfflineDoseActionsForTreatmentUnlocked(prefs, userId, docId);
  });

  Future<void> removeRevokedTreatment(String userId, String docId) => _synchronized(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final key = '$userId|$docId';
    final list = (prefs.getStringList(_revokedTreatmentsKey) ?? <String>[]).toSet();
    list.remove(key);
    await prefs.setStringList(_revokedTreatmentsKey, list.toList());
  });

  Future<bool> isTreatmentRevoked(String userId, String docId, {bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final key = '$userId|$docId';
    final list = prefs.getStringList(_revokedTreatmentsKey) ?? <String>[];
    return list.contains(key);
  }

  Future<void> clearRevokedTreatments() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_revokedTreatmentsKey);
  }

  // --- Tutorial de bienvenida (por usuario) ---
  Future<bool> hasTutorialBeenShown(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('$_tutorialShownPrefix$userId') ?? false;
  }

  Future<void> markTutorialShown(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_tutorialShownPrefix$userId', true);
  }

  // --- Tutoriales modulares (por usuario y módulo) ---
  Future<bool> hasTutorialModuleBeenCompleted(
    String userId,
    String moduleId,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('$_tutorialModulePrefix${userId}_$moduleId') ?? false;
  }

  Future<void> markTutorialModuleCompleted(
    String userId,
    String moduleId,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_tutorialModulePrefix${userId}_$moduleId', true);
  }

  Future<Set<String>> getCompletedTutorialModules(
    String userId,
    List<String> moduleIds,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final completed = <String>{};
    for (final id in moduleIds) {
      if (prefs.getBool('$_tutorialModulePrefix${userId}_$id') == true) {
        completed.add(id);
      }
    }
    return completed;
  }

  // --- Caregiver Mode ---
  Future<void> saveCaregiverModeActive(bool isActive) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_caregiverModeActiveKey, isActive);
  }

  Future<bool> getCaregiverModeActive({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_caregiverModeActiveKey) ?? false;
  }

  Future<void> saveCaregiverModeType(String type) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_caregiverModeTypeKey, type);
  }

  Future<String> getCaregiverModeType({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_caregiverModeTypeKey) ?? 'familiar';
  }

  Future<void> saveCaregiverActiveProfile(String? profileId) async {
    final prefs = await SharedPreferences.getInstance();
    if (profileId == null) {
      await prefs.remove(_caregiverActiveProfileKey);
    } else {
      await prefs.setString(_caregiverActiveProfileKey, profileId);
    }
  }

  Future<String?> getCaregiverActiveProfile({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_caregiverActiveProfileKey);
  }

  Future<void> saveCaregiverNotifyPatientDoses(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_caregiverNotifyPatientDosesKey, val);
  }

  Future<bool> getCaregiverNotifyPatientDoses({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_caregiverNotifyPatientDosesKey) ?? true;
  }

  Future<void> saveCaregiverIncludeLocation(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_caregiverIncludeLocationKey, val);
  }

  Future<bool> getCaregiverIncludeLocation({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_caregiverIncludeLocationKey) ?? true;
  }

  Future<void> saveCaregiverAlertOnMissedDose(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_caregiverAlertOnMissedDoseKey, val);
  }

  Future<bool> getCaregiverAlertOnMissedDose({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_caregiverAlertOnMissedDoseKey) ?? true;
  }

  Future<void> saveCaregiverMissedDoseDelay(int minutes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_caregiverMissedDoseDelayKey, minutes);
  }

  Future<int> getCaregiverMissedDoseDelay({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getInt(_caregiverMissedDoseDelayKey) ?? 15;
  }

  Future<void> saveHidePersonalProfile(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hidePersonalProfileKey, val);
  }

  /// Por defecto `false` para que "Mi Perfil (Mis Recetas)" siempre esté disponible
  /// al inicio en todos los modos, incluyendo Cuidador y Veterinaria.
  Future<bool> getHidePersonalProfile({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_hidePersonalProfileKey) ?? false;
  }

  Future<void> saveHideMedicineNameOnLockScreen(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hideMedicineNameOnLockScreenKey, val);
  }

  Future<bool> getHideMedicineNameOnLockScreen({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_hideMedicineNameOnLockScreenKey) ?? false;
  }

  Future<void> saveVoiceAlarmEnabled(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_voiceAlarmEnabledKey, val);
  }

  Future<bool> getVoiceAlarmEnabled({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_voiceAlarmEnabledKey) ?? false;
  }

  Future<void> saveVoiceAlarmIncludePatientName(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_voiceAlarmIncludePatientNameKey, val);
  }

  Future<bool> getVoiceAlarmIncludePatientName({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_voiceAlarmIncludePatientNameKey) ?? true;
  }

  Future<void> saveVoiceAlarmIncludeDose(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_voiceAlarmIncludeDoseKey, val);
  }

  Future<bool> getVoiceAlarmIncludeDose({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_voiceAlarmIncludeDoseKey) ?? true;
  }

  Future<void> saveVoiceAlarmSpeakOnBanner(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_voiceAlarmSpeakOnBannerKey, val);
  }

  Future<bool> getVoiceAlarmSpeakOnBanner({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_voiceAlarmSpeakOnBannerKey) ?? true;
  }

  Future<void> saveVoiceAlarmRepeat(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_voiceAlarmRepeatKey, val);
  }

  Future<bool> getVoiceAlarmRepeat({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_voiceAlarmRepeatKey) ?? true;
  }

  Future<void> saveVoiceAlarmRepeatIntervalSeconds(int seconds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_voiceAlarmRepeatIntervalSecondsKey, seconds);
  }

  Future<int> getVoiceAlarmRepeatIntervalSeconds({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getInt(_voiceAlarmRepeatIntervalSecondsKey) ?? 5;
  }

  Future<void> saveVoiceAlarmIncludeLocation(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_voiceAlarmIncludeLocationKey, val);
  }

  Future<bool> getVoiceAlarmIncludeLocation({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_voiceAlarmIncludeLocationKey) ?? true;
  }

  Future<void> saveVoiceAlarmVoice(String? name, String? locale) async {
    final prefs = await SharedPreferences.getInstance();
    if (name == null || name.trim().isEmpty) {
      await prefs.remove(_voiceAlarmVoiceNameKey);
      await prefs.remove(_voiceAlarmVoiceLocaleKey);
    } else {
      await prefs.setString(_voiceAlarmVoiceNameKey, name.trim());
      if (locale != null && locale.trim().isNotEmpty) {
        await prefs.setString(_voiceAlarmVoiceLocaleKey, locale.trim());
      } else {
        await prefs.remove(_voiceAlarmVoiceLocaleKey);
      }
    }
  }

  Future<String?> getVoiceAlarmVoiceName({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final val = prefs.getString(_voiceAlarmVoiceNameKey);
    return (val == null || val.trim().isEmpty) ? null : val.trim();
  }

  Future<String?> getVoiceAlarmVoiceLocale({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final val = prefs.getString(_voiceAlarmVoiceLocaleKey);
    return (val == null || val.trim().isEmpty) ? null : val.trim();
  }

  Future<void> markVoiceAlarmStopped() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _voiceAlarmStopEpochKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Future<int> getVoiceAlarmStopEpoch({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getInt(_voiceAlarmStopEpochKey) ?? 0;
  }

  Future<void> saveAlarmThemeColor(String colorKey) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_alarmThemeColorKey, colorKey);
  }

  Future<String> getAlarmThemeColor({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_alarmThemeColorKey) ?? 'blue';
  }

  Future<void> saveAlarmBackgroundImagePath(String? path) async {
    final prefs = await SharedPreferences.getInstance();
    if (path == null || path.trim().isEmpty) {
      await prefs.remove(_alarmBackgroundImagePathKey);
    } else {
      await prefs.setString(_alarmBackgroundImagePathKey, path.trim());
    }
  }

  Future<String?> getAlarmBackgroundImagePath({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final val = prefs.getString(_alarmBackgroundImagePathKey);
    return (val == null || val.trim().isEmpty) ? null : val.trim();
  }

  Future<void> saveAlarmAnimatedBackground(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_alarmAnimatedBackgroundKey, val);
  }

  Future<bool> getAlarmAnimatedBackground({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_alarmAnimatedBackgroundKey) ?? true;
  }

  Future<void> saveSecureScreen(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_secureScreenKey, val);
  }

  Future<bool> getSecureScreen({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_secureScreenKey) ?? false;
  }

  Future<void> saveOnboardingCompleted(String userId, bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_onboardingCompletedPrefix$userId', val);
  }

  Future<bool> hasCompletedOnboarding(String userId, {bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool('$_onboardingCompletedPrefix$userId') ?? false;
  }

  Future<void> saveTermsAccepted(
    String userId, {
    required bool accepted,
    String version = '2.41.0',
    DateTime? timestamp,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_termsAcceptedPrefix$userId', accepted);
    if (accepted) {
      final timeStr = (timestamp ?? DateTime.now()).toIso8601String();
      await prefs.setString('$_termsAcceptedAtPrefix$userId', timeStr);
      await prefs.setString('$_termsAcceptedVersionPrefix$userId', version);
    }
  }

  Future<bool> hasAcceptedTerms(String userId, {bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool('$_termsAcceptedPrefix$userId') ?? false;
  }

  Future<String?> getTermsAcceptedAt(String userId, {bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString('$_termsAcceptedAtPrefix$userId');
  }

  Future<String?> getTermsAcceptedVersion(String userId, {bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString('$_termsAcceptedVersionPrefix$userId');
  }

  // --- Animal / Veterinary Mode ---
  Future<void> saveAnimalModeActive(bool isActive) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_animalModeActiveKey, isActive);
  }

  Future<bool> getAnimalModeActive({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_animalModeActiveKey) ?? false;
  }

  static String normalizeAnimalModeType(String? type) {
    final normalized = (type ?? 'individual').trim().toLowerCase();
    if (normalized == 'clinica' || normalized == 'veterinaria') {
      return 'veterinaria';
    }
    return 'individual';
  }

  Future<void> saveAnimalModeType(String type) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_animalModeTypeKey, normalizeAnimalModeType(type));
  }

  Future<String> getAnimalModeType({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return normalizeAnimalModeType(prefs.getString(_animalModeTypeKey));
  }

  Future<void> saveAnimalActiveProfile(String? profileId) async {
    final prefs = await SharedPreferences.getInstance();
    if (profileId == null) {
      await prefs.remove(_animalActiveProfileKey);
    } else {
      await prefs.setString(_animalActiveProfileKey, profileId);
    }
  }

  Future<String?> getAnimalActiveProfile({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_animalActiveProfileKey);
  }

  Future<void> saveAnimalNotifyDoses(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_animalNotifyDosesKey, val);
  }

  Future<bool> getAnimalNotifyDoses({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_animalNotifyDosesKey) ?? true;
  }

  Future<void> saveLastAlarmChannelId(String? channelId) async {
    final prefs = await SharedPreferences.getInstance();
    if (channelId == null || channelId.isEmpty) {
      await prefs.remove(_lastAlarmChannelIdKey);
    } else {
      await prefs.setString(_lastAlarmChannelIdKey, channelId);
    }
  }

  Future<String?> getLastAlarmChannelId({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_lastAlarmChannelIdKey);
  }

  Future<void> saveAnimalIncludeLocation(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_animalIncludeLocationKey, val);
  }

  Future<bool> getAnimalIncludeLocation({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_animalIncludeLocationKey) ?? true;
  }

  // --- Shared Workspace / Plan sync persistence ---
  Future<void> saveWorkspaceOwnerUid(String? ownerUid) async {
    final prefs = await SharedPreferences.getInstance();
    if (ownerUid == null || ownerUid.trim().isEmpty) {
      await prefs.remove(_workspaceOwnerUidKey);
    } else {
      await prefs.setString(_workspaceOwnerUidKey, ownerUid.trim());
    }
  }

  Future<String?> getWorkspaceOwnerUid({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final val = prefs.getString(_workspaceOwnerUidKey);
    return (val != null && val.trim().isNotEmpty) ? val.trim() : null;
  }

  Future<void> saveIsMultiUserWorkspace(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isMultiUserWorkspaceKey, value);
  }

  Future<bool> getIsMultiUserWorkspace({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getBool(_isMultiUserWorkspaceKey) ?? false;
  }

  Future<void> saveLastAppliedPlanId(String? planId) async {
    final prefs = await SharedPreferences.getInstance();
    if (planId == null || planId.trim().isEmpty) {
      await prefs.remove(_lastAppliedPlanIdKey);
    } else {
      await prefs.setString(_lastAppliedPlanIdKey, planId.trim());
    }
  }

  Future<String?> getLastAppliedPlanId({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final val = prefs.getString(_lastAppliedPlanIdKey);
    return (val != null && val.trim().isNotEmpty) ? val.trim() : null;
  }

  // --- AI Treatment Tips Cache ---
  static const String _cachedAiTipsKey = 'cached_ai_tips_json';
  static const String _cachedAiTipsFingerprintKey = 'cached_ai_tips_fingerprint';
  static const String _cachedAiTipsTimestampKey = 'cached_ai_tips_timestamp';

  Future<void> saveCachedAiTips({
    required String fingerprint,
    required List<Map<String, String>> tips,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = jsonEncode(tips);
      final now = DateTime.now().millisecondsSinceEpoch;
      // Guardar tanto en el slot global como en el slot específico por fingerprint/perfil
      await prefs.setString(_cachedAiTipsKey, jsonStr);
      await prefs.setString(_cachedAiTipsFingerprintKey, fingerprint);
      await prefs.setInt(_cachedAiTipsTimestampKey, now);

      final hashedKey = 'ai_tips_${fingerprint.hashCode}';
      await prefs.setString('${_cachedAiTipsKey}_$hashedKey', jsonStr);
      await prefs.setString('${_cachedAiTipsFingerprintKey}_$hashedKey', fingerprint);
      await prefs.setInt('${_cachedAiTipsTimestampKey}_$hashedKey', now);
    } catch (_) {}
  }

  Future<List<Map<String, String>>?> getCachedAiTips({
    required String currentFingerprint,
    Duration maxAge = const Duration(hours: 12),
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final hashedKey = 'ai_tips_${currentFingerprint.hashCode}';

      // 1. Intentar slot específico del perfil/modo
      String? savedFingerprint = prefs.getString('${_cachedAiTipsFingerprintKey}_$hashedKey');
      int? savedTimestamp = prefs.getInt('${_cachedAiTipsTimestampKey}_$hashedKey');
      String? savedJson = prefs.getString('${_cachedAiTipsKey}_$hashedKey');

      // 2. Si no existe, revisar slot global
      if (savedJson == null || savedFingerprint == null || savedTimestamp == null) {
        savedFingerprint = prefs.getString(_cachedAiTipsFingerprintKey);
        savedTimestamp = prefs.getInt(_cachedAiTipsTimestampKey);
        savedJson = prefs.getString(_cachedAiTipsKey);
      }

      if (savedJson == null || savedFingerprint == null || savedTimestamp == null) {
        return null;
      }

      if (savedFingerprint != currentFingerprint) {
        return null;
      }

      final age = DateTime.now().millisecondsSinceEpoch - savedTimestamp;
      if (age > maxAge.inMilliseconds) {
        return null;
      }

      final decoded = jsonDecode(savedJson);
      if (decoded is List) {
        final List<Map<String, String>> result = [];
        for (var item in decoded) {
          if (item is Map) {
            result.add({
              'title': item['title']?.toString() ?? '',
              'content': item['content']?.toString() ?? '',
              'isAi': item['isAi']?.toString() ?? 'true',
            });
          }
        }
        if (result.isNotEmpty) return result;
      }
    } catch (_) {}
    return null;
  }

  Future<void> saveUserProfileCache({
    String? name,
    String? imageUrl,
    String? localImagePath,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (name != null) await prefs.setString(_cachedUserNameKey, name);
      if (imageUrl != null) await prefs.setString(_cachedProfileImageUrlKey, imageUrl);
      if (localImagePath != null) await prefs.setString(_cachedProfileLocalPathKey, localImagePath);
    } catch (_) {}
  }

  Future<Map<String, String?>> getUserProfileCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return {
        'name': prefs.getString(_cachedUserNameKey),
        'imageUrl': prefs.getString(_cachedProfileImageUrlKey),
        'localImagePath': prefs.getString(_cachedProfileLocalPathKey),
      };
    } catch (_) {
      return {'name': null, 'imageUrl': null, 'localImagePath': null};
    }
  }

  Future<void> clearUserProfileCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_cachedUserNameKey);
      await prefs.remove(_cachedProfileImageUrlKey);
      await prefs.remove(_cachedProfileLocalPathKey);
    } catch (_) {}
  }

  /// Limpia claves de sesión que no deben filtrarse entre cuentas al cerrar sesión,
  /// preservando preferencias del dispositivo, flags por usuario (onboarding/términos)
  /// y la lista `_revokedTreatmentsKey`.
  Future<void> clearSessionState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keysToRemove = <String>{
        _workspaceOwnerUidKey,
        _isMultiUserWorkspaceKey,
        _lastAppliedPlanIdKey,
        _caregiverModeActiveKey,
        _caregiverModeTypeKey,
        _caregiverNotifyPatientDosesKey,
        _caregiverIncludeLocationKey,
        _caregiverAlertOnMissedDoseKey,
        _caregiverMissedDoseDelayKey,
        _hidePersonalProfileKey,
        _animalModeActiveKey,
        _animalModeTypeKey,
        _animalNotifyDosesKey,
        _animalIncludeLocationKey,
        _caregiverActiveProfileKey,
        _animalActiveProfileKey,
        _caregiverProfileIdsKey,
        _animalProfileIdsKey,
        _cachedAiTipsKey,
        _cachedAiTipsFingerprintKey,
        _cachedAiTipsTimestampKey,
      };
      for (final key in prefs.getKeys().toList()) {
        if (keysToRemove.contains(key) ||
            key.startsWith(_cachedAiTipsKey) ||
            key.startsWith(_cachedAiTipsFingerprintKey) ||
            key.startsWith(_cachedAiTipsTimestampKey)) {
          await prefs.remove(key);
        }
      }
    } catch (_) {}
  }

  /// Limpia absolutamente todos los datos locales asociados a un usuario eliminado (Derecho al Olvido / RGPD).
  Future<void> clearAllUserData(String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keysToRemove = <String>{
        _currentUserIdKey,
        _revokedTreatmentsKey,
        _cachedUserNameKey,
        _cachedProfileImageUrlKey,
        _cachedProfileLocalPathKey,
        _cachedAiTipsKey,
        _cachedAiTipsFingerprintKey,
        _cachedAiTipsTimestampKey,
        _caregiverModeActiveKey,
        _caregiverModeTypeKey,
        _caregiverNotifyPatientDosesKey,
        _caregiverIncludeLocationKey,
        _caregiverAlertOnMissedDoseKey,
        _caregiverMissedDoseDelayKey,
        _hidePersonalProfileKey,
        _animalModeActiveKey,
        _animalModeTypeKey,
        _animalNotifyDosesKey,
        _animalIncludeLocationKey,
        _caregiverActiveProfileKey,
        _animalActiveProfileKey,
        _caregiverProfileIdsKey,
        _animalProfileIdsKey,
        _caregiverAlarmIdsKey,
        _animalAlarmIdsKey,
        _secureScreenKey,
        _workspaceOwnerUidKey,
        _isMultiUserWorkspaceKey,
        _lastAppliedPlanIdKey,
        '$_onboardingCompletedPrefix$userId',
        '$_termsAcceptedPrefix$userId',
        '$_termsAcceptedAtPrefix$userId',
        '$_termsAcceptedVersionPrefix$userId',
        '$_tutorialShownPrefix$userId',
      };

      for (final key in prefs.getKeys().toList()) {
        if (keysToRemove.contains(key) ||
            key.startsWith(_cachedAiTipsKey) ||
            key.startsWith(_cachedAiTipsFingerprintKey) ||
            key.startsWith(_cachedAiTipsTimestampKey) ||
            key.contains(userId)) {
          await prefs.remove(key);
        }
      }
      try {
        await SystemSettingsService.setSecureScreen(false);
      } catch (_) {}
    } catch (_) {}
  }

  // --- Profile categorization & Alarm ID tracking ---
  Future<void> saveAnimalProfileIds(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_animalProfileIdsKey, ids);
  }

  Future<List<String>> getAnimalProfileIds({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getStringList(_animalProfileIdsKey) ?? [];
  }

  Future<bool> isAnimalProfile(String profileId, {bool reload = true}) async {
    final ids = await getAnimalProfileIds(reload: reload);
    return ids.contains(profileId);
  }

  Future<void> saveCaregiverProfileIds(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_caregiverProfileIdsKey, ids);
  }

  Future<List<String>> getCaregiverProfileIds({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getStringList(_caregiverProfileIdsKey) ?? [];
  }

  Future<bool> isCaregiverProfile(String profileId, {bool reload = true}) async {
    final ids = await getCaregiverProfileIds(reload: reload);
    return ids.contains(profileId);
  }

  // --- Caregiver Alarm IDs ---
  Future<void> saveCaregiverAlarmIds(List<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_caregiverAlarmIdsKey, ids.map((e) => e.toString()).toList());
  }

  Future<List<int>> getCaregiverAlarmIds({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final list = prefs.getStringList(_caregiverAlarmIdsKey) ?? [];
    return list.map((e) => int.tryParse(e)).whereType<int>().toList();
  }

  Future<void> addCaregiverAlarmId(int id) => _synchronized(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final list = prefs.getStringList(_caregiverAlarmIdsKey) ?? [];
    final ids = list.map((e) => int.tryParse(e)).whereType<int>().toList();
    if (!ids.contains(id)) {
      ids.add(id);
      await prefs.setStringList(_caregiverAlarmIdsKey, ids.map((e) => e.toString()).toList());
    }
  });

  Future<void> removeCaregiverAlarmId(int id) => _synchronized(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final list = prefs.getStringList(_caregiverAlarmIdsKey) ?? [];
    final ids = list.map((e) => int.tryParse(e)).whereType<int>().toList();
    if (ids.remove(id)) {
      await prefs.setStringList(_caregiverAlarmIdsKey, ids.map((e) => e.toString()).toList());
    }
  });

  Future<void> clearCaregiverAlarmIds() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_caregiverAlarmIdsKey);
  }

  // --- Animal Alarm IDs ---
  Future<void> saveAnimalAlarmIds(List<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_animalAlarmIdsKey, ids.map((e) => e.toString()).toList());
  }

  Future<List<int>> getAnimalAlarmIds({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final list = prefs.getStringList(_animalAlarmIdsKey) ?? [];
    return list.map((e) => int.tryParse(e)).whereType<int>().toList();
  }

  Future<void> addAnimalAlarmId(int id) => _synchronized(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final list = prefs.getStringList(_animalAlarmIdsKey) ?? [];
    final ids = list.map((e) => int.tryParse(e)).whereType<int>().toList();
    if (!ids.contains(id)) {
      ids.add(id);
      await prefs.setStringList(_animalAlarmIdsKey, ids.map((e) => e.toString()).toList());
    }
  });

  Future<void> removeAnimalAlarmId(int id) => _synchronized(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final list = prefs.getStringList(_animalAlarmIdsKey) ?? [];
    final ids = list.map((e) => int.tryParse(e)).whereType<int>().toList();
    if (ids.remove(id)) {
      await prefs.setStringList(_animalAlarmIdsKey, ids.map((e) => e.toString()).toList());
    }
  });

  Future<void> clearAnimalAlarmIds() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_animalAlarmIdsKey);
  }

  // --- Offline Dose Status Ledger & Pending Sync Queue ---

  String _doseLedgerKey(String userId, String docId) =>
      '$_localDoseStatusPrefix${userId}_$docId';

  /// Guarda inmediatamente en almacenamiento local el estado de una dosis.
  /// Si [preventOverwriteCompleted] es true y la dosis ya estaba marcada como
  /// 'tomada' u 'omitida' (dentro de la tolerancia), no se sobrescribe con 'notificada'.
  Future<bool> saveLocalDoseStatus({
    required String userId,
    required String docId,
    required DateTime doseTime,
    required String status,
    String? profileId,
    bool queueForSync = false,
    bool preventOverwriteCompleted = false,
    int toleranceMinutes = 60,
  }) => _synchronized(() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final key = _doseLedgerKey(userId, docId);
      final rawJson = prefs.getString(key);
      final Map<String, String> ledger = {};
      if (rawJson != null && rawJson.isNotEmpty) {
        final decoded = jsonDecode(rawJson);
        if (decoded is Map) {
          decoded.forEach((k, v) {
            if (k is String && v != null) {
              ledger[k] = v.toString();
            }
          });
        }
      }

      String targetIso = doseTime.toIso8601String();
      for (final existingIso in ledger.keys) {
        final dt = DateTime.tryParse(existingIso);
        if (dt != null && dt.difference(doseTime).inMinutes.abs() <= toleranceMinutes) {
          targetIso = existingIso;
          break;
        }
      }

      final previousStatus = ledger[targetIso];
      if (preventOverwriteCompleted &&
          (previousStatus == 'tomada' || previousStatus == 'omitida')) {
        return false;
      }

      ledger[targetIso] = status;

      // Podar entradas muy antiguas (> 14 días) para mantener el mapa ligero
      final cutoff = DateTime.now().subtract(const Duration(days: 14));
      ledger.removeWhere((iso, _) {
        final dt = DateTime.tryParse(iso);
        return dt != null && dt.isBefore(cutoff);
      });

      await prefs.setString(key, jsonEncode(ledger));

      if (queueForSync) {
        await _enqueueOfflineDoseActionUnlocked(
          prefs,
          userId: userId,
          docId: docId,
          doseTimeIso: targetIso,
          status: status,
          profileId: profileId,
        );
      }
      return true;
    } catch (_) {
      return false;
    }
  });

  /// Obtiene el mapa de estados de dosis guardados localmente para un tratamiento.
  Future<Map<String, String>> getLocalDoseStatuses(String userId, String docId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final rawJson = prefs.getString(_doseLedgerKey(userId, docId));
      if (rawJson == null || rawJson.isEmpty) return {};
      final decoded = jsonDecode(rawJson);
      if (decoded is Map) {
        return decoded.map((k, v) => MapEntry(k.toString(), v.toString()));
      }
    } catch (_) {}
    return {};
  }

  /// Reemplaza una clave de dosis local (ej. al aplazar o editar una sola toma).
  Future<void> replaceLocalDoseKey({
    required String userId,
    required String docId,
    required DateTime oldDoseTime,
    required DateTime newDoseTime,
    required String status,
  }) => _synchronized(() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final key = _doseLedgerKey(userId, docId);
      final rawJson = prefs.getString(key);
      final Map<String, String> map = {};
      if (rawJson != null && rawJson.isNotEmpty) {
        final decoded = jsonDecode(rawJson);
        if (decoded is Map) {
          decoded.forEach((k, v) {
            map[k.toString()] = v.toString();
          });
        }
      }
      map.remove(oldDoseTime.toIso8601String());
      map[newDoseTime.toIso8601String()] = status;
      await prefs.setString(key, jsonEncode(map));
    } catch (_) {}
  });

  Future<void> clearLocalDoseStatusesForTreatment(String userId, String docId) => _synchronized(() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_doseLedgerKey(userId, docId));
    } catch (_) {}
  });

  Future<void> _enqueueOfflineDoseActionUnlocked(
    SharedPreferences prefs, {
    required String userId,
    required String docId,
    required String doseTimeIso,
    required String status,
    String? profileId,
  }) async {
    final rawList = prefs.getString(_pendingOfflineActionsKey);
    final List<Map<String, dynamic>> queue = [];
    if (rawList != null && rawList.isNotEmpty) {
      final decoded = jsonDecode(rawList);
      if (decoded is List) {
        for (final item in decoded) {
          if (item is Map) {
            queue.add(Map<String, dynamic>.from(item));
          }
        }
      }
    }

    final existingIdx = queue.indexWhere(
      (item) =>
          item['userId'] == userId &&
          item['docId'] == docId &&
          item['doseTimeIso'] == doseTimeIso,
    );

    final entry = <String, dynamic>{
      'userId': userId,
      'docId': docId,
      'doseTimeIso': doseTimeIso,
      'status': status,
      'profileId': profileId,
      'timestamp': DateTime.now().toIso8601String(),
    };

    if (existingIdx >= 0) {
      queue[existingIdx] = entry;
    } else {
      queue.add(entry);
    }

    await prefs.setString(_pendingOfflineActionsKey, jsonEncode(queue));
  }

  /// Encola una acción de dosis realizada offline para sincronizarla con Firestore.
  Future<void> enqueueOfflineDoseAction({
    required String userId,
    required String docId,
    required String doseTimeIso,
    required String status,
    String? profileId,
  }) => _synchronized(() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      await _enqueueOfflineDoseActionUnlocked(
        prefs,
        userId: userId,
        docId: docId,
        doseTimeIso: doseTimeIso,
        status: status,
        profileId: profileId,
      );
    } catch (_) {}
  });

  Future<List<Map<String, dynamic>>> getPendingOfflineDoseActions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final rawList = prefs.getString(_pendingOfflineActionsKey);
      if (rawList == null || rawList.isEmpty) return [];
      final decoded = jsonDecode(rawList);
      if (decoded is List) {
        return decoded
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      }
    } catch (_) {}
    return [];
  }

  Future<void> removePendingOfflineDoseAction({
    required String userId,
    required String docId,
    required String doseTimeIso,
  }) => _synchronized(() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final rawList = prefs.getString(_pendingOfflineActionsKey);
      if (rawList == null || rawList.isEmpty) return;
      final decoded = jsonDecode(rawList);
      if (decoded is! List) return;
      final queue = decoded
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
      queue.removeWhere(
        (item) =>
            item['userId'] == userId &&
            item['docId'] == docId &&
            item['doseTimeIso'] == doseTimeIso,
      );
      await prefs.setString(_pendingOfflineActionsKey, jsonEncode(queue));
    } catch (_) {}
  });

  Future<void> _removePendingOfflineDoseActionsForTreatmentUnlocked(
    SharedPreferences prefs,
    String userId,
    String docId,
  ) async {
    final rawList = prefs.getString(_pendingOfflineActionsKey);
    if (rawList == null || rawList.isEmpty) return;
    final decoded = jsonDecode(rawList);
    if (decoded is! List) return;
    final queue = decoded
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
    final initialLength = queue.length;
    queue.removeWhere(
      (item) => item['userId'] == userId && item['docId'] == docId,
    );
    if (queue.length != initialLength) {
      await prefs.setString(_pendingOfflineActionsKey, jsonEncode(queue));
    }
  }

  /// Elimina todas las acciones offline pendientes asociadas a un tratamiento específico.
  Future<void> removePendingOfflineDoseActionsForTreatment(
    String userId,
    String docId,
  ) => _synchronized(() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      await _removePendingOfflineDoseActionsForTreatmentUnlocked(prefs, userId, docId);
    } catch (_) {}
  });

  // --- Caché Local de Horarios de Tratamientos (Respaldo Offline y Post-Reinicio) ---

  Future<void> saveTreatmentScheduleCache(Map<String, dynamic> params) => _synchronized(() async {
    try {
      final userId = params['userId'] as String?;
      final docId = params['docId'] as String?;
      if (userId == null || docId == null) return;

      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final rawMap = prefs.getString(_treatmentScheduleCacheKey);
      final Map<String, dynamic> allSchedules = {};
      if (rawMap != null && rawMap.isNotEmpty) {
        final decoded = jsonDecode(rawMap);
        if (decoded is Map) {
          allSchedules.addAll(Map<String, dynamic>.from(decoded));
        }
      }

      allSchedules['$userId|$docId'] = params;
      await prefs.setString(_treatmentScheduleCacheKey, jsonEncode(allSchedules));
    } catch (_) {}
  });

  Future<Map<String, dynamic>?> getTreatmentScheduleCache(
    String userId,
    String docId,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final rawMap = prefs.getString(_treatmentScheduleCacheKey);
      if (rawMap == null || rawMap.isEmpty) return null;
      final decoded = jsonDecode(rawMap);
      if (decoded is Map) {
        final item = decoded['$userId|$docId'];
        if (item is Map) {
          return Map<String, dynamic>.from(item);
        }
      }
    } catch (_) {}
    return null;
  }

  /// Retorna todas las entradas de horarios cacheados en el dispositivo (de todas las cuentas),
  /// útil para cancelar alarmas huérfanas al cerrar sesión o cambiar de cuenta.
  Future<List<Map<String, dynamic>>> getAllTreatmentScheduleCaches() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final rawMap = prefs.getString(_treatmentScheduleCacheKey);
      if (rawMap == null || rawMap.isEmpty) return [];
      final decoded = jsonDecode(rawMap);
      if (decoded is Map) {
        final List<Map<String, dynamic>> result = [];
        decoded.forEach((_, value) {
          if (value is Map) {
            result.add(Map<String, dynamic>.from(value));
          }
        });
        return result;
      }
    } catch (_) {}
    return [];
  }

  Future<List<Map<String, dynamic>>> getAllTreatmentScheduleCachesForUser(
    String userId,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final rawMap = prefs.getString(_treatmentScheduleCacheKey);
      if (rawMap == null || rawMap.isEmpty) return [];
      final decoded = jsonDecode(rawMap);
      if (decoded is Map) {
        final List<Map<String, dynamic>> result = [];
        decoded.forEach((key, value) {
          if (key.toString().startsWith('$userId|') && value is Map) {
            result.add(Map<String, dynamic>.from(value));
          }
        });
        return result;
      }
    } catch (_) {}
    return [];
  }

  Future<void> _removeTreatmentScheduleCacheUnlocked(
    SharedPreferences prefs,
    String userId,
    String docId,
  ) async {
    final rawMap = prefs.getString(_treatmentScheduleCacheKey);
    if (rawMap == null || rawMap.isEmpty) return;
    final decoded = jsonDecode(rawMap);
    if (decoded is Map) {
      final map = Map<String, dynamic>.from(decoded);
      if (map.remove('$userId|$docId') != null) {
        await prefs.setString(_treatmentScheduleCacheKey, jsonEncode(map));
      }
    }
  }

  Future<void> removeTreatmentScheduleCache(String userId, String docId) => _synchronized(() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      await _removeTreatmentScheduleCacheUnlocked(prefs, userId, docId);
    } catch (_) {}
  });

  // --- Midi Voice Preferences ---
  Future<void> saveMidiVoice(String? name, String? locale) async {
    final prefs = await SharedPreferences.getInstance();
    if (name == null || name.trim().isEmpty) {
      await prefs.remove(_midiVoiceNameKey);
    } else {
      await prefs.setString(_midiVoiceNameKey, name.trim());
    }
    if (locale == null || locale.trim().isEmpty) {
      await prefs.remove(_midiVoiceLocaleKey);
    } else {
      await prefs.setString(_midiVoiceLocaleKey, locale.trim());
    }
  }

  Future<String?> getMidiVoiceName({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_midiVoiceNameKey);
  }

  Future<String?> getMidiVoiceLocale({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    return prefs.getString(_midiVoiceLocaleKey);
  }

  Future<void> saveMidiVoiceSpeed(double speed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_midiVoiceSpeedKey, speed.clamp(0.7, 1.3));
  }

  Future<double> getMidiVoiceSpeed({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final value = prefs.getDouble(_midiVoiceSpeedKey);
    if (value == null) return 1.0;
    return value.clamp(0.7, 1.3);
  }

  Future<void> saveMidiVoiceAutoRead(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    final valid = (mode == 'always' || mode == 'off') ? mode : 'voice_only';
    await prefs.setString(_midiVoiceAutoReadKey, valid);
  }

  Future<String> getMidiVoiceAutoRead({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final value = prefs.getString(_midiVoiceAutoReadKey);
    if (value == 'always' || value == 'off' || value == 'voice_only') {
      return value!;
    }
    return 'voice_only';
  }

  Future<void> saveMidiResponseStyle(String style) async {
    final prefs = await SharedPreferences.getInstance();
    final valid = (style == 'concise' || style == 'detailed') ? style : 'balanced';
    await prefs.setString(_midiResponseStyleKey, valid);
  }

  Future<String> getMidiResponseStyle({bool reload = true}) async {
    final prefs = await SharedPreferences.getInstance();
    if (reload) await prefs.reload();
    final value = prefs.getString(_midiResponseStyleKey);
    if (value == 'concise' || value == 'detailed' || value == 'balanced') {
      return value!;
    }
    return 'balanced';
  }
}
