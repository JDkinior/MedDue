import 'package:flutter/material.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/system_settings_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/widget_service.dart';

class PreferenceNotifier extends ChangeNotifier {
  final PreferenceService _preferenceService;

  bool _isDisposed = false;
  int _mutationEpoch = 0;
  Future<void> _modeOpQueue = Future<void>.value();

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  DoseReminderMode _reminderMode = DoseReminderMode.automatic;
  DoseReminderMode get reminderMode => _reminderMode;

  bool _notificationModeActive = false;
  bool get notificationModeActive => _notificationModeActive;

  int _snoozeDuration = 10;
  int get snoozeDuration => _snoozeDuration;

  String _alarmSoundType = 'system_alarm';
  String get alarmSoundType => _alarmSoundType;

  String _alarmSoundTitle = 'Alarma del teléfono (Predeterminada)';
  String get alarmSoundTitle => _alarmSoundTitle;

  String? _alarmSoundUri = 'content://settings/system/alarm_alert';
  String? get alarmSoundUri => _alarmSoundUri;

  String? _alarmSoundResource;
  String? get alarmSoundResource => _alarmSoundResource;

  String _calendarFormat = 'weekly';
  String get calendarFormat => _calendarFormat;

  String _interfaceStyle = 'classic';
  String get interfaceStyle => _interfaceStyle;

  bool _enableScrollFade = true;
  bool get enableScrollFade => _enableScrollFade;

  String _themeMode = 'system';
  String get themeMode => _themeMode;

  String _languageCode = 'system';
  String get languageCode => _languageCode;

  Locale? get locale {
    if (_languageCode == 'system') return null;
    return Locale(_languageCode);
  }

  bool _highContrast = false;
  bool get highContrast => _highContrast;

  bool _largeText = false;
  bool get largeText => _largeText;

  bool _largeButtons = false;
  bool get largeButtons => _largeButtons;

  bool _simplifiedInterface = false;
  bool get simplifiedInterface => _simplifiedInterface;

  bool _showCardBorder = false;
  bool get showCardBorder => _showCardBorder;

  bool _hideMedicineNameOnLockScreen = false;
  bool get hideMedicineNameOnLockScreen => _hideMedicineNameOnLockScreen;

  bool _secureScreen = false;
  bool get secureScreen => _secureScreen;

  bool _isAnimalMode = false;
  bool get isAnimalMode => _isAnimalMode;

  String _animalModeType = 'individual';
  String get animalModeType => _animalModeType;

  String? _midiVoiceName;
  String? get midiVoiceName => _midiVoiceName;

  String? _midiVoiceLocale;
  String? get midiVoiceLocale => _midiVoiceLocale;

  double _midiVoiceSpeed = 1.0;
  double get midiVoiceSpeed => _midiVoiceSpeed;

  String _midiVoiceAutoRead = 'voice_only';
  String get midiVoiceAutoRead => _midiVoiceAutoRead;

  String _midiResponseStyle = 'balanced';
  String get midiResponseStyle => _midiResponseStyle;

  bool _voiceAlarmEnabled = false;
  bool get voiceAlarmEnabled => _voiceAlarmEnabled;

  bool _voiceAlarmIncludePatientName = true;
  bool get voiceAlarmIncludePatientName => _voiceAlarmIncludePatientName;

  bool _voiceAlarmIncludeDose = true;
  bool get voiceAlarmIncludeDose => _voiceAlarmIncludeDose;

  bool _voiceAlarmSpeakOnBanner = true;
  bool get voiceAlarmSpeakOnBanner => _voiceAlarmSpeakOnBanner;

  bool _voiceAlarmRepeat = true;
  bool get voiceAlarmRepeat => _voiceAlarmRepeat;

  int _voiceAlarmRepeatIntervalSeconds = 5;
  int get voiceAlarmRepeatIntervalSeconds => _voiceAlarmRepeatIntervalSeconds;

  bool _voiceAlarmIncludeLocation = true;
  bool get voiceAlarmIncludeLocation => _voiceAlarmIncludeLocation;

  String? _voiceAlarmVoiceName;
  String? get voiceAlarmVoiceName => _voiceAlarmVoiceName;

  String? _voiceAlarmVoiceLocale;
  String? get voiceAlarmVoiceLocale => _voiceAlarmVoiceLocale;

  String _alarmThemeColor = 'blue';
  String get alarmThemeColor => _alarmThemeColor;

  String? _alarmBackgroundImagePath;
  String? get alarmBackgroundImagePath => _alarmBackgroundImagePath;

  bool _alarmAnimatedBackground = true;
  bool get alarmAnimatedBackground => _alarmAnimatedBackground;

  ThemeMode get themeModeEnum {
    switch (_themeMode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  PreferenceNotifier(this._preferenceService) {
    loadPreferences();
  }

  void _safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  Future<T> _enqueueModeOp<T>(Future<T> Function() action) {
    final prev = _modeOpQueue;
    final next = prev.then((_) => action());
    _modeOpQueue = next.then<void>((_) {}, onError: (_) {});
    return next;
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  Future<void> loadPreferences() async {
    final startEpoch = _mutationEpoch;
    _isLoading = true;
    _safeNotify();

    await _preferenceService.reload();

    final reminderMode = await _preferenceService.getReminderMode(reload: false);
    final snoozeDuration = await _preferenceService.getSnoozeDuration(reload: false);
    final calendarFormat = await _preferenceService.getCalendarFormat(reload: false);
    final interfaceStyle = await _preferenceService.getInterfaceStyle(reload: false);
    final enableScrollFade = await _preferenceService.getEnableScrollFade(reload: false);
    final themeMode = await _preferenceService.getThemeMode(reload: false);
    final languageCode = await _preferenceService.getLanguageCode(reload: false);

    final highContrast = await _preferenceService.getHighContrast(reload: false);
    final largeText = await _preferenceService.getLargeText(reload: false);
    final largeButtons = await _preferenceService.getLargeButtons(reload: false);
    final simplifiedInterface = await _preferenceService.getSimplifiedInterface(reload: false);
    final showCardBorder = await _preferenceService.getShowCardBorder(reload: false);
    final hideMedicineNameOnLockScreen =
        await _preferenceService.getHideMedicineNameOnLockScreen(reload: false);
    final secureScreen = await _preferenceService.getSecureScreen(reload: false);
    final isAnimalMode = await _preferenceService.getAnimalModeActive(reload: false);
    final animalModeType = await _preferenceService.getAnimalModeType(reload: false);

    final alarmSoundType = await _preferenceService.getAlarmSoundType(reload: false);
    final alarmSoundTitle = await _preferenceService.getAlarmSoundTitle(reload: false);
    final alarmSoundUri = await _preferenceService.getAlarmSoundUri(reload: false);
    final alarmSoundResource = await _preferenceService.getAlarmSoundResource(reload: false);

    final midiVoiceName = await _preferenceService.getMidiVoiceName(reload: false);
    final midiVoiceLocale = await _preferenceService.getMidiVoiceLocale(reload: false);
    final midiVoiceSpeed = await _preferenceService.getMidiVoiceSpeed(reload: false);
    final midiVoiceAutoRead = await _preferenceService.getMidiVoiceAutoRead(reload: false);
    final midiResponseStyle = await _preferenceService.getMidiResponseStyle(reload: false);

    final voiceAlarmEnabled = await _preferenceService.getVoiceAlarmEnabled(reload: false);
    final voiceAlarmIncludePatientName =
        await _preferenceService.getVoiceAlarmIncludePatientName(reload: false);
    final voiceAlarmIncludeDose =
        await _preferenceService.getVoiceAlarmIncludeDose(reload: false);
    final voiceAlarmSpeakOnBanner =
        await _preferenceService.getVoiceAlarmSpeakOnBanner(reload: false);
    final voiceAlarmRepeat =
        await _preferenceService.getVoiceAlarmRepeat(reload: false);
    final voiceAlarmRepeatIntervalSeconds = await _preferenceService
        .getVoiceAlarmRepeatIntervalSeconds(reload: false);
    final voiceAlarmIncludeLocation =
        await _preferenceService.getVoiceAlarmIncludeLocation(reload: false);
    final voiceAlarmVoiceName =
        await _preferenceService.getVoiceAlarmVoiceName(reload: false);
    final voiceAlarmVoiceLocale =
        await _preferenceService.getVoiceAlarmVoiceLocale(reload: false);

    final alarmThemeColor =
        await _preferenceService.getAlarmThemeColor(reload: false);
    final alarmBackgroundImagePath =
        await _preferenceService.getAlarmBackgroundImagePath(reload: false);
    final alarmAnimatedBackground =
        await _preferenceService.getAlarmAnimatedBackground(reload: false);

    if (_isDisposed) return;

    // If any mutation ran concurrently while loading from disk, do not overwrite
    // the newer in-memory values with stale snapshot data.
    if (_mutationEpoch == startEpoch) {
      _reminderMode = reminderMode;
      _notificationModeActive = _reminderMode == DoseReminderMode.active;
      _snoozeDuration = snoozeDuration;
      _calendarFormat = calendarFormat;
      _interfaceStyle = interfaceStyle;
      _enableScrollFade = enableScrollFade;
      _themeMode = themeMode;
      _languageCode = languageCode;

      _highContrast = highContrast;
      _largeText = largeText;
      _largeButtons = largeButtons;
      _simplifiedInterface = simplifiedInterface;
      _showCardBorder = showCardBorder;
      _hideMedicineNameOnLockScreen = hideMedicineNameOnLockScreen;
      _secureScreen = secureScreen;
      if (_secureScreen) {
        try {
          await SystemSettingsService.setSecureScreen(true);
        } catch (_) {}
      }
      _isAnimalMode = isAnimalMode;
      _animalModeType = PreferenceService.normalizeAnimalModeType(animalModeType);

      _alarmSoundType = alarmSoundType;
      _alarmSoundTitle = alarmSoundTitle;
      _alarmSoundUri = alarmSoundUri;
      _alarmSoundResource = alarmSoundResource;

      _midiVoiceName = midiVoiceName;
      _midiVoiceLocale = midiVoiceLocale;
      _midiVoiceSpeed = midiVoiceSpeed;
      _midiVoiceAutoRead = midiVoiceAutoRead;
      _midiResponseStyle = midiResponseStyle;

      _voiceAlarmEnabled = voiceAlarmEnabled;
      _voiceAlarmIncludePatientName = voiceAlarmIncludePatientName;
      _voiceAlarmIncludeDose = voiceAlarmIncludeDose;
      _voiceAlarmSpeakOnBanner = voiceAlarmSpeakOnBanner;
      _voiceAlarmRepeat = voiceAlarmRepeat;
      _voiceAlarmRepeatIntervalSeconds = voiceAlarmRepeatIntervalSeconds;
      _voiceAlarmIncludeLocation = voiceAlarmIncludeLocation;
      _voiceAlarmVoiceName = voiceAlarmVoiceName;
      _voiceAlarmVoiceLocale = voiceAlarmVoiceLocale;

      _alarmThemeColor = alarmThemeColor;
      _alarmBackgroundImagePath = alarmBackgroundImagePath;
      _alarmAnimatedBackground = alarmAnimatedBackground;
    }

    _isLoading = false;
    _safeNotify();
  }

  Future<void> setAlarmSound({
    required String type,
    required String title,
    String? uri,
    String? resourceName,
  }) async {
    _mutationEpoch++;
    _alarmSoundType = type;
    _alarmSoundTitle = title;
    _alarmSoundUri = uri;
    _alarmSoundResource = resourceName;
    _safeNotify();

    await _preferenceService.saveAlarmSound(
      type: type,
      title: title,
      uri: uri,
      resourceName: resourceName,
    );

    try {
      await NotificationService.updateAlarmChannelSound(
        type: type,
        uri: uri,
        resourceName: resourceName,
      );
    } catch (_) {}
  }

  Future<void> setReminderMode(DoseReminderMode mode) async {
    if (_reminderMode == mode) return;
    _mutationEpoch++;
    _reminderMode = mode;
    _notificationModeActive = mode == DoseReminderMode.active;
    _safeNotify();
    await _preferenceService.saveReminderMode(mode);
  }

  Future<void> setNotificationModeActive(bool value) async {
    final newMode = value ? DoseReminderMode.active : DoseReminderMode.automatic;
    await setReminderMode(newMode);
  }

  Future<void> setSnoozeDuration(int duration) async {
    final clamped = duration.clamp(1, 240);
    if (_snoozeDuration == clamped) return;
    _mutationEpoch++;
    _snoozeDuration = clamped;
    _safeNotify();
    await _preferenceService.saveSnoozeDuration(clamped);
  }

  Future<void> setCalendarFormat(String format) async {
    final valid = (format == 'biweekly' || format == 'monthly') ? format : 'weekly';
    if (_calendarFormat == valid) return;
    _mutationEpoch++;
    _calendarFormat = valid;
    _safeNotify();
    await _preferenceService.saveCalendarFormat(valid);
  }

  Future<void> setInterfaceStyle(String style) async {
    final valid = style == 'modern' ? 'modern' : 'classic';
    if (_interfaceStyle == valid) return;
    _mutationEpoch++;
    _interfaceStyle = valid;
    _safeNotify();
    await _preferenceService.saveInterfaceStyle(valid);
  }

  Future<void> setEnableScrollFade(bool value) async {
    if (_enableScrollFade == value) return;
    _mutationEpoch++;
    _enableScrollFade = value;
    _safeNotify();
    await _preferenceService.saveEnableScrollFade(value);
  }

  Future<void> setThemeMode(String themeStr) async {
    final valid = (themeStr == 'light' || themeStr == 'dark') ? themeStr : 'system';
    if (_themeMode == valid) return;
    _mutationEpoch++;
    _themeMode = valid;
    _safeNotify();
    await _preferenceService.saveThemeMode(valid);
  }

  Future<void> setLanguageCode(String code) async {
    final valid = (code == 'es' || code == 'en' || code == 'pt') ? code : 'system';
    if (_languageCode == valid) return;
    _mutationEpoch++;
    _languageCode = valid;
    // Update default alarm title label when still using a default localized label
    bool updatedDefaultAlarmTitle = false;
    if (_alarmSoundType == 'system_alarm' &&
        (_alarmSoundTitle.isEmpty ||
            _alarmSoundTitle == 'Alarma del teléfono (Predeterminada)' ||
            _alarmSoundTitle == 'Phone Alarm (Default)' ||
            _alarmSoundTitle == 'Alarme do telefone (Padrão)')) {
      final l10n = resolveAppLocalizations(valid);
      _alarmSoundTitle = l10n.notificationsDefaultPhoneAlarm;
      updatedDefaultAlarmTitle = true;
    }
    _safeNotify();
    await _preferenceService.saveLanguageCode(valid);
    try {
      await NotificationService.refreshLocalizedChannels();
    } catch (_) {}
    if (updatedDefaultAlarmTitle) {
      await _preferenceService.saveAlarmSound(
        type: _alarmSoundType,
        title: _alarmSoundTitle,
        uri: _alarmSoundUri,
        resourceName: _alarmSoundResource,
      );
    }
    // Fire-and-forget so language UI feedback (e.g. snackbar) is never blocked
    // waiting for platform home-widget updates.
    WidgetService.updateWidgetData().catchError((_) {});
  }

  Future<void> setHighContrast(bool value) async {
    if (_highContrast == value) return;
    _mutationEpoch++;
    _highContrast = value;
    _safeNotify();
    await _preferenceService.saveHighContrast(value);
  }

  Future<void> setLargeText(bool value) async {
    if (_largeText == value) return;
    _mutationEpoch++;
    _largeText = value;
    _safeNotify();
    await _preferenceService.saveLargeText(value);
  }

  Future<void> setLargeButtons(bool value) async {
    if (_largeButtons == value) return;
    _mutationEpoch++;
    _largeButtons = value;
    _safeNotify();
    await _preferenceService.saveLargeButtons(value);
  }

  Future<void> setSimplifiedInterface(bool value) async {
    if (_simplifiedInterface == value) return;
    _mutationEpoch++;
    _simplifiedInterface = value;
    _safeNotify();
    await _preferenceService.saveSimplifiedInterface(value);
  }

  Future<void> setShowCardBorder(bool value) async {
    if (_showCardBorder == value) return;
    _mutationEpoch++;
    _showCardBorder = value;
    _safeNotify();
    await _preferenceService.saveShowCardBorder(value);
  }

  Future<void> setHideMedicineNameOnLockScreen(bool value) async {
    if (_hideMedicineNameOnLockScreen == value) return;
    _mutationEpoch++;
    _hideMedicineNameOnLockScreen = value;
    _safeNotify();
    await _preferenceService.saveHideMedicineNameOnLockScreen(value);
    try {
      await WidgetService.updateWidgetData();
    } catch (_) {}
  }

  /// Sets Android FLAG_SECURE screenshot protection.
  /// Returns `true` if persisted and applied successfully, `false` if the
  /// native platform rejected or failed the operation (in which case state is reverted).
  Future<bool> setSecureScreen(bool value) async {
    if (_secureScreen == value) return true;
    final previous = _secureScreen;
    _mutationEpoch++;
    _secureScreen = value;
    _safeNotify();

    bool applied = false;
    try {
      applied = await SystemSettingsService.setSecureScreen(value);
    } catch (_) {
      applied = false;
    }

    if (!applied) {
      _secureScreen = previous;
      _safeNotify();
      return false;
    }

    await _preferenceService.saveSecureScreen(value);
    return true;
  }

  Future<void> applyOnboardingSettings({
    required DoseReminderMode reminderMode,
    required String interfaceStyle,
    required bool simplifiedInterface,
    required bool largeText,
    required bool highContrast,
    bool? largeButtons,
    bool? showCardBorder,
    String? themeMode,
    String? calendarFormat,
    int? snoozeDuration,
    bool? hideMedicineNameOnLockScreen,
    String? animalModeType,
  }) async {
    _mutationEpoch++;
    final effectiveLargeButtons = largeButtons ?? simplifiedInterface;
    final previousHideName = _hideMedicineNameOnLockScreen;
    final normalizedAnimalType = animalModeType != null
        ? PreferenceService.normalizeAnimalModeType(animalModeType)
        : null;

    _reminderMode = reminderMode;
    _notificationModeActive = reminderMode == DoseReminderMode.active;
    _interfaceStyle = interfaceStyle == 'modern' ? 'modern' : 'classic';
    _simplifiedInterface = simplifiedInterface;
    _largeText = largeText;
    _largeButtons = effectiveLargeButtons;
    _highContrast = highContrast;
    if (showCardBorder != null) {
      _showCardBorder = showCardBorder;
    }
    if (themeMode != null) {
      _themeMode = (themeMode == 'light' || themeMode == 'dark') ? themeMode : 'system';
    }
    if (calendarFormat != null) {
      _calendarFormat =
          (calendarFormat == 'biweekly' || calendarFormat == 'monthly') ? calendarFormat : 'weekly';
    }
    if (snoozeDuration != null) {
      _snoozeDuration = snoozeDuration.clamp(1, 240);
    }
    if (hideMedicineNameOnLockScreen != null) {
      _hideMedicineNameOnLockScreen = hideMedicineNameOnLockScreen;
    }
    if (normalizedAnimalType != null) {
      _animalModeType = normalizedAnimalType;
    }
    _safeNotify();

    await _preferenceService.saveReminderMode(reminderMode);
    await _preferenceService.saveInterfaceStyle(_interfaceStyle);
    await _preferenceService.saveSimplifiedInterface(simplifiedInterface);
    await _preferenceService.saveLargeText(largeText);
    await _preferenceService.saveLargeButtons(effectiveLargeButtons);
    await _preferenceService.saveHighContrast(highContrast);
    if (showCardBorder != null) {
      await _preferenceService.saveShowCardBorder(showCardBorder);
    }
    if (themeMode != null) {
      await _preferenceService.saveThemeMode(_themeMode);
    }
    if (calendarFormat != null) {
      await _preferenceService.saveCalendarFormat(_calendarFormat);
    }
    if (snoozeDuration != null) {
      await _preferenceService.saveSnoozeDuration(_snoozeDuration);
    }
    if (hideMedicineNameOnLockScreen != null) {
      await _preferenceService
          .saveHideMedicineNameOnLockScreen(hideMedicineNameOnLockScreen);
      if (previousHideName != hideMedicineNameOnLockScreen) {
        try {
          await WidgetService.updateWidgetData();
        } catch (_) {}
      }
    }
    if (normalizedAnimalType != null) {
      await _preferenceService.saveAnimalModeType(normalizedAnimalType);
    }
  }

  Future<void> setAnimalMode(bool value, {bool manageAlarms = true}) {
    _mutationEpoch++;
    return _enqueueModeOp(() async {
      if (_isAnimalMode == value) return;
      _isAnimalMode = value;
      _safeNotify();

      final userId = await _preferenceService.getCurrentUserId(reload: false) ?? '';

      if (value) {
        // Strict mutual exclusivity: deactivate caregiver mode on disk.
        await _preferenceService.saveCaregiverModeActive(false);
        await _preferenceService.saveAnimalModeActive(true);
        if (manageAlarms && userId.isNotEmpty) {
          try {
            await NotificationService.deactivateCaregiverAlarms(userId: userId);
            final notifyAnimalDoses =
                await _preferenceService.getAnimalNotifyDoses(reload: false);
            if (notifyAnimalDoses) {
              await NotificationService.activateAnimalAlarms(userId: userId);
            }
          } catch (_) {}
        }
      } else {
        await _preferenceService.saveAnimalModeActive(false);
        if (manageAlarms && userId.isNotEmpty) {
          try {
            await NotificationService.deactivateAnimalAlarms(userId: userId);
          } catch (_) {}
        }
      }
      _safeNotify();
    });
  }

  Future<void> setAnimalModeType(String type) async {
    final normalized = PreferenceService.normalizeAnimalModeType(type);
    if (_animalModeType == normalized) return;
    _mutationEpoch++;
    _animalModeType = normalized;
    _safeNotify();
    await _preferenceService.saveAnimalModeType(normalized);
  }

  /// Resets session/plan modes on sign-out while preserving device preferences
  /// (brightness, language, contrast, style).
  void resetSessionModes({bool clearSecureScreen = false}) {
    _mutationEpoch++;
    _isAnimalMode = false;
    _animalModeType = 'individual';
    if (clearSecureScreen) {
      _secureScreen = false;
    }
    _safeNotify();
  }

  Future<void> setMidiVoice(String? name, String? locale) async {
    final normalizedName = (name == null || name.trim().isEmpty) ? null : name.trim();
    final normalizedLocale = (locale == null || locale.trim().isEmpty) ? null : locale.trim();
    if (_midiVoiceName == normalizedName && _midiVoiceLocale == normalizedLocale) return;
    _mutationEpoch++;
    _midiVoiceName = normalizedName;
    _midiVoiceLocale = normalizedLocale;
    _safeNotify();
    await _preferenceService.saveMidiVoice(normalizedName, normalizedLocale);
  }

  Future<void> setMidiVoiceSpeed(double speed) async {
    final clamped = speed.clamp(0.7, 1.3);
    if ((_midiVoiceSpeed - clamped).abs() < 0.001) return;
    _mutationEpoch++;
    _midiVoiceSpeed = clamped;
    _safeNotify();
    await _preferenceService.saveMidiVoiceSpeed(clamped);
  }

  Future<void> setMidiVoiceAutoRead(String mode) async {
    final valid = (mode == 'always' || mode == 'off') ? mode : 'voice_only';
    if (_midiVoiceAutoRead == valid) return;
    _mutationEpoch++;
    _midiVoiceAutoRead = valid;
    _safeNotify();
    await _preferenceService.saveMidiVoiceAutoRead(valid);
  }

  Future<void> setMidiResponseStyle(String style) async {
    final valid = (style == 'concise' || style == 'detailed') ? style : 'balanced';
    if (_midiResponseStyle == valid) return;
    _mutationEpoch++;
    _midiResponseStyle = valid;
    _safeNotify();
    await _preferenceService.saveMidiResponseStyle(valid);
  }

  Future<void> setVoiceAlarmEnabled(bool val) async {
    if (_voiceAlarmEnabled == val) return;
    _mutationEpoch++;
    _voiceAlarmEnabled = val;
    _safeNotify();
    await _preferenceService.saveVoiceAlarmEnabled(val);
  }

  Future<void> setVoiceAlarmIncludePatientName(bool val) async {
    if (_voiceAlarmIncludePatientName == val) return;
    _mutationEpoch++;
    _voiceAlarmIncludePatientName = val;
    _safeNotify();
    await _preferenceService.saveVoiceAlarmIncludePatientName(val);
  }

  Future<void> setVoiceAlarmIncludeDose(bool val) async {
    if (_voiceAlarmIncludeDose == val) return;
    _mutationEpoch++;
    _voiceAlarmIncludeDose = val;
    _safeNotify();
    await _preferenceService.saveVoiceAlarmIncludeDose(val);
  }

  Future<void> setVoiceAlarmSpeakOnBanner(bool val) async {
    if (_voiceAlarmSpeakOnBanner == val) return;
    _mutationEpoch++;
    _voiceAlarmSpeakOnBanner = val;
    _safeNotify();
    await _preferenceService.saveVoiceAlarmSpeakOnBanner(val);
  }

  Future<void> setVoiceAlarmRepeat(bool val) async {
    if (_voiceAlarmRepeat == val) return;
    _mutationEpoch++;
    _voiceAlarmRepeat = val;
    _safeNotify();
    await _preferenceService.saveVoiceAlarmRepeat(val);
  }

  Future<void> setVoiceAlarmRepeatIntervalSeconds(int seconds) async {
    final valid = const [3, 5, 8, 10, 15].contains(seconds) ? seconds : 5;
    if (_voiceAlarmRepeatIntervalSeconds == valid) return;
    _mutationEpoch++;
    _voiceAlarmRepeatIntervalSeconds = valid;
    _safeNotify();
    await _preferenceService.saveVoiceAlarmRepeatIntervalSeconds(valid);
  }

  Future<void> setVoiceAlarmIncludeLocation(bool val) async {
    if (_voiceAlarmIncludeLocation == val) return;
    _mutationEpoch++;
    _voiceAlarmIncludeLocation = val;
    _safeNotify();
    await _preferenceService.saveVoiceAlarmIncludeLocation(val);
  }

  Future<void> setVoiceAlarmVoice(String? name, String? locale) async {
    final normalizedName =
        (name == null || name.trim().isEmpty) ? null : name.trim();
    final normalizedLocale =
        (locale == null || locale.trim().isEmpty) ? null : locale.trim();
    if (_voiceAlarmVoiceName == normalizedName &&
        _voiceAlarmVoiceLocale == normalizedLocale) {
      return;
    }
    _mutationEpoch++;
    _voiceAlarmVoiceName = normalizedName;
    _voiceAlarmVoiceLocale = normalizedLocale;
    _safeNotify();
    await _preferenceService.saveVoiceAlarmVoice(
      normalizedName,
      normalizedLocale,
    );
  }

  Future<void> setAlarmThemeColor(String colorKey) async {
    final valid = const ['blue', 'emerald', 'purple', 'amber', 'rose', 'teal']
            .contains(colorKey)
        ? colorKey
        : 'blue';
    if (_alarmThemeColor == valid) return;
    _mutationEpoch++;
    _alarmThemeColor = valid;
    _safeNotify();
    await _preferenceService.saveAlarmThemeColor(valid);
  }

  Future<void> setAlarmBackgroundImagePath(String? path) async {
    final normalized = (path == null || path.trim().isEmpty) ? null : path.trim();
    if (_alarmBackgroundImagePath == normalized) return;
    _mutationEpoch++;
    _alarmBackgroundImagePath = normalized;
    _safeNotify();
    await _preferenceService.saveAlarmBackgroundImagePath(normalized);
  }

  Future<void> setAlarmAnimatedBackground(bool val) async {
    if (_alarmAnimatedBackground == val) return;
    _mutationEpoch++;
    _alarmAnimatedBackground = val;
    _safeNotify();
    await _preferenceService.saveAlarmAnimatedBackground(val);
  }
}
