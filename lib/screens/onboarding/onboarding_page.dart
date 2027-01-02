import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/core/legal_content.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/core/subscription_guard.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/profile_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/onboarding/onboarding_widgets.dart';
import 'package:meditime/screens/shared/legal_document_page.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/profile_cache_service.dart';
import 'package:meditime/services/storage_service.dart';
import 'package:meditime/services/system_settings_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/midi_blinking_icon.dart';

enum _OnboardingStep {
  welcome,
  profile,
  purpose,
  interfaceStyle,
  calendarView,
  themeMode,
  reminders,
  permissions,
  summary,
}

class OnboardingPage extends StatefulWidget {
  final User user;
  final VoidCallback onCompleted;
  final bool isReconfiguring;

  const OnboardingPage({
    super.key,
    required this.user,
    required this.onCompleted,
    this.isReconfiguring = false,
  });

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  static const Color _brandBlue = Color(0xFF004AC6);

  late final List<_OnboardingStep> _steps;
  late final AnimationController _waveController;
  bool _animationsDisabled = false;

  int _currentIndex = 0;
  int _navigationDirection = 1; // 1 = adelante, -1 = atrás

  // Paso: Bienvenida / Términos
  bool _acceptedTerms = false;

  // Paso: Perfil
  late final TextEditingController _nameController;
  File? _profileImage;
  bool _hasPickedNewImage = false;
  bool _removedPhoto = false;
  String? _photoUrl;
  final ImagePicker _picker = ImagePicker();

  // Paso: Propósito y sub-modo
  String _selectedPurpose = 'personal'; // 'personal' | 'cuidador' | 'animales'
  CaregiverModeType _selectedCaregiverType = CaregiverModeType.familiar;
  String _selectedAnimalModeType = 'individual'; // 'individual' | 'veterinaria'

  // Paso: Apariencia y comodidad (3 pantallas separadas)
  String _selectedThemeMode = 'system'; // 'system' | 'light' | 'dark'
  String _selectedInterfaceStyle = 'modern'; // 'modern' | 'classic' | 'simplified'
  String _selectedCalendarFormat = 'weekly'; // 'weekly' | 'biweekly' | 'monthly'

  // Paso: Alertas, privacidad y permisos
  DoseReminderMode _selectedReminderMode = DoseReminderMode.alarm;
  String _selectedAlarmThemeColor = 'blue';
  bool _selectedAlarmAnimatedBg = true;
  int _selectedSnoozeDuration = 10;
  List<int> _snoozeChoices = const [5, 10, 15, 30];
  bool _hideMedicineNameOnLockScreen = false;

  // Permisos del sistema (no bloqueante)
  bool _notificationsEnabled = true;
  bool _canScheduleExact = true;
  bool _isIgnoringBattery = true;
  bool _canUseFullScreen = true;
  bool _isRequestingPermissions = false;

  // Guardado
  bool _isSaving = false;

  _OnboardingStep get _currentStep => _steps[_currentIndex];

  bool get _isAndroid => !kIsWeb && Platform.isAndroid;

  bool get _hasMissingAlertPermissions {
    if (!_isAndroid) return false;
    final needsFullScreen = _selectedReminderMode == DoseReminderMode.alarm;
    return !_notificationsEnabled ||
        !_canScheduleExact ||
        !_isIgnoringBattery ||
        (needsFullScreen && !_canUseFullScreen);
  }

  // --- Paleta de superficies legibles sobre el fondo azul con ondas ---
  Color _surfaceColor(bool isDark) => isDark
      ? const Color(0xFF0F172A).withValues(alpha: 0.92)
      : Colors.white.withValues(alpha: 0.96);

  Color _cardTitleColor(bool isDark) =>
      isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0B1C30);

  Color _cardSubtitleColor(bool isDark) =>
      isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569);

  Color _cardDividerColor(bool isDark) =>
      isDark ? Colors.white.withValues(alpha: 0.10) : const Color(0xFFE2E8F0);

  List<BoxShadow> _cardShadow(bool isDark) => [
        BoxShadow(
          color: Colors.black.withValues(alpha: isDark ? 0.34 : 0.16),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];

  Color get _purposeStrongColor {
    switch (_selectedPurpose) {
      case 'cuidador':
        return const Color(0xFF6D42C2);
      case 'animales':
        return const Color(0xFF227A4E);
      default:
        return _brandBlue;
    }
  }

  LinearGradient _backgroundGradient(bool isDark) {
    final List<Color> colors;
    switch (_selectedPurpose) {
      case 'cuidador':
        colors = isDark
            ? const [Color(0xFF4C2B8F), Color(0xFF6B46B8)]
            : const [Color(0xFF6D42C2), Color(0xFF8B62D4)];
        break;
      case 'animales':
        colors = isDark
            ? const [Color(0xFF165736), Color(0xFF26784F)]
            : const [Color(0xFF227A4E), Color(0xFF389E6A)];
        break;
      default:
        colors = isDark
            ? const [Color(0xFF00328C), Color(0xFF1945B5)]
            : const [Color(0xFF004AC6), Color(0xFF2563EB)];
        break;
    }
    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: colors,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _steps = widget.isReconfiguring
        ? const [
            _OnboardingStep.profile,
            _OnboardingStep.purpose,
            _OnboardingStep.interfaceStyle,
            _OnboardingStep.calendarView,
            _OnboardingStep.themeMode,
            _OnboardingStep.reminders,
            _OnboardingStep.permissions,
            _OnboardingStep.summary,
          ]
        : const [
            _OnboardingStep.welcome,
            _OnboardingStep.profile,
            _OnboardingStep.purpose,
            _OnboardingStep.interfaceStyle,
            _OnboardingStep.calendarView,
            _OnboardingStep.themeMode,
            _OnboardingStep.reminders,
            _OnboardingStep.permissions,
            _OnboardingStep.summary,
          ];

    _acceptedTerms = widget.isReconfiguring;
    _nameController = TextEditingController(text: widget.user.displayName ?? '');
    _photoUrl = widget.user.photoURL;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadExistingConfiguration();
      _checkSystemPermissions();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disabled = MediaQuery.disableAnimationsOf(context);
    if (disabled != _animationsDisabled) {
      _animationsDisabled = disabled;
      if (disabled) {
        _waveController.stop();
      } else if (!_waveController.isAnimating) {
        _waveController.repeat();
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _waveController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (!_animationsDisabled && !_waveController.isAnimating) {
        _waveController.repeat();
      }
      _checkSystemPermissions();
    } else if (_waveController.isAnimating) {
      _waveController.stop();
    }
  }

  Future<void> _requestSystemPermissions() async {
    if (_isRequestingPermissions) return;
    setState(() => _isRequestingPermissions = true);
    try {
      await NotificationService.requestAllNecessaryPermissions();
      await _checkSystemPermissions();
    } catch (_) {
      // Fallback silencioso en entornos sin canal nativo
    } finally {
      if (mounted) {
        setState(() => _isRequestingPermissions = false);
      }
    }
  }

  Future<void> _handleEnableNotifications() async {
    await _requestSystemPermissions();
    if (!_isAndroid || !mounted) return;
    if (!_notificationsEnabled) {
      await SystemSettingsService.openNotificationSettings();
    }
  }

  Future<void> _checkSystemPermissions() async {
    if (!_isAndroid) return;
    try {
      final results = await Future.wait<bool>([
        SystemSettingsService.areNotificationsEnabled(),
        SystemSettingsService.canScheduleExactAlarms(),
        SystemSettingsService.isIgnoringBatteryOptimizations(),
        SystemSettingsService.canUseFullScreenIntent(),
      ]);
      if (!mounted) return;
      setState(() {
        _notificationsEnabled = results[0];
        _canScheduleExact = results[1];
        _isIgnoringBattery = results[2];
        _canUseFullScreen = results[3];
      });
    } catch (_) {
      // Silencioso en entornos sin canal nativo (tests / desktop)
    }
  }

  void _loadExistingConfiguration() {
    final profileNotifier = context.read<ProfileNotifier>();
    final prefNotifier = context.read<PreferenceNotifier>();
    final caregiverNotifier = context.read<CaregiverNotifier>();

    final currentName = profileNotifier.userName;
    if (currentName != null && currentName.trim().isNotEmpty) {
      _nameController.text = currentName;
    }

    final currentUrl = profileNotifier.profileImageUrl;
    if (currentUrl != null && currentUrl.isNotEmpty) {
      _photoUrl = currentUrl;
    }

    final localPath = profileNotifier.localImagePath;
    if (localPath != null && localPath.isNotEmpty) {
      final f = File(localPath);
      if (f.existsSync()) {
        _profileImage = f;
      }
    }

    final existingSnooze = prefNotifier.snoozeDuration;
    final baseChoices = <int>{5, 10, 15, 30, existingSnooze}.toList()..sort();

    setState(() {
      _snoozeChoices = baseChoices;
      _selectedSnoozeDuration = existingSnooze;
      _selectedThemeMode = prefNotifier.themeMode;
      _selectedCalendarFormat = prefNotifier.calendarFormat;
      _hideMedicineNameOnLockScreen = prefNotifier.hideMedicineNameOnLockScreen;
      _selectedAnimalModeType =
          PreferenceService.normalizeAnimalModeType(prefNotifier.animalModeType);
      _selectedCaregiverType =
          caregiverNotifier.modeType == CaregiverModeType.clinico
              ? CaregiverModeType.clinico
              : CaregiverModeType.familiar;

      if (widget.isReconfiguring) {
        _acceptedTerms = true;
        if (prefNotifier.isAnimalMode) {
          _selectedPurpose = 'animales';
        } else if (caregiverNotifier.isCaregiverModeActive) {
          _selectedPurpose = 'cuidador';
        } else {
          _selectedPurpose = 'personal';
        }

        if (prefNotifier.simplifiedInterface) {
          _selectedInterfaceStyle = 'simplified';
        } else {
          _selectedInterfaceStyle = prefNotifier.interfaceStyle;
        }

        _selectedReminderMode = prefNotifier.reminderMode;
        _selectedAlarmThemeColor = prefNotifier.alarmThemeColor;
        _selectedAlarmAnimatedBg = prefNotifier.alarmAnimatedBackground;
      } else {
        // Primer inicio: valores modernos recomendados por defecto
        _selectedInterfaceStyle = 'modern';
        _selectedReminderMode = DoseReminderMode.alarm;
      }
    });
  }

  Color _accentColorFor(String purpose, bool isDark) {
    switch (purpose) {
      case 'cuidador':
        return isDark ? const Color(0xFFBCA2F3) : const Color(0xFF7C3AED);
      case 'animales':
        return isDark ? const Color(0xFF65C895) : const Color(0xFF2E8B57);
      default:
        return isDark ? const Color(0xFF60A5FA) : _brandBlue;
    }
  }

  void _nextStep() {
    FocusScope.of(context).unfocus();
    if (_currentIndex < _steps.length - 1) {
      setState(() {
        _navigationDirection = 1;
        _currentIndex++;
      });
    }
  }

  void _previousStep() {
    FocusScope.of(context).unfocus();
    if (_currentIndex > 0) {
      setState(() {
        _navigationDirection = -1;
        _currentIndex--;
      });
    }
  }

  void _goToStep(_OnboardingStep step) {
    FocusScope.of(context).unfocus();
    final targetIndex = _steps.indexOf(step);
    if (targetIndex == -1 || targetIndex == _currentIndex) return;
    setState(() {
      _navigationDirection = targetIndex > _currentIndex ? 1 : -1;
      _currentIndex = targetIndex;
    });
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(
        source: source,
        maxWidth: 600,
        maxHeight: 600,
        imageQuality: 80,
      );
      if (picked != null && mounted) {
        setState(() {
          _profileImage = File(picked.path);
          _hasPickedNewImage = true;
          _removedPhoto = false;
        });
      }
    } catch (e) {
      debugPrint('Error seleccionando imagen: $e');
    }
  }

  void _showImageSourceDialog() {
    final l10n = AppLocalizations.of(context);
    final isDark = _effectiveIsDark(context);
    final accent = _accentColorFor(_selectedPurpose, isDark);

    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 38,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryTextColor.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                leading: Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AppIcon(
                    icon: HugeIcons.strokeRoundedCamera01,
                    color: accent,
                    size: 20,
                  ),
                ),
                title: Text(
                  l10n?.onboardingTakePhoto ?? 'Tomar foto con la cámara',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                leading: Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AppIcon(
                    icon: HugeIcons.strokeRoundedImage01,
                    color: accent,
                    size: 20,
                  ),
                ),
                title: Text(
                  l10n?.onboardingChooseGallery ?? 'Elegir de la galería',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickImage(ImageSource.gallery);
                },
              ),
              if (_hasPickedNewImage ||
                  (_profileImage != null) ||
                  (_photoUrl != null && _photoUrl!.isNotEmpty))
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  leading: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: AppTheme.errorColor.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const AppIcon(
                      icon: HugeIcons.strokeRoundedDelete02,
                      color: AppTheme.errorColor,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    l10n?.onbRemovePhoto ?? 'Quitar foto',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.errorColor,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() {
                      _profileImage = null;
                      _hasPickedNewImage = false;
                      _photoUrl = null;
                      _removedPhoto = true;
                    });
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openLegalSheet(int initialTabIndex) async {
    final accepted = await LegalDocumentPage.showAsModalSheet(
      context,
      initialTabIndex: initialTabIndex,
      showAcceptButton: true,
    );
    if (accepted == true && mounted) {
      HapticFeedback.selectionClick();
      setState(() => _acceptedTerms = true);
    }
  }

  Future<void> _completeOnboarding() async {
    if (_isSaving) return;
    final l10n = AppLocalizations.of(context);
    final storageService = context.read<StorageService>();
    final firestoreService = context.read<FirestoreService>();
    final profileNotifier = context.read<ProfileNotifier>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final preferenceNotifier = context.read<PreferenceNotifier>();
    final subscriptionNotifier = context.read<SubscriptionNotifier>();
    final messenger = ScaffoldMessenger.of(context);
    final previousReminderMode = preferenceNotifier.reminderMode;

    setState(() => _isSaving = true);

    try {
      final userId = widget.user.uid;
      final enteredName = _nameController.text.trim();
      final effectiveName = enteredName.isNotEmpty
          ? enteredName
          : (widget.user.displayName?.isNotEmpty == true
              ? widget.user.displayName!
              : 'Usuario');

      // 1. Subir imagen si se tomó una foto nueva
      String? finalImageUrl = _removedPhoto ? null : _photoUrl;
      String? localCachedPath = _removedPhoto ? null : _profileImage?.path;
      if (_hasPickedNewImage && _profileImage != null) {
        try {
          final cached =
              await ProfileCacheService().saveLocalImage(userId, _profileImage!);
          if (cached != null) {
            localCachedPath = cached.path;
          }
          finalImageUrl =
              await storageService.uploadProfileImage(userId, _profileImage!);
        } catch (e) {
          debugPrint(
            'Advertencia: No se pudo subir imagen a Cloudinary en onboarding: $e',
          );
        }
      }

      // 2. Guardar perfil en Firestore con aceptación legal vinculante
      final nowIso = DateTime.now().toIso8601String();
      await firestoreService.saveUserProfile(userId, {
        'name': effectiveName,
        if (finalImageUrl != null && finalImageUrl.isNotEmpty)
          'profileImage': finalImageUrl
        else if (_removedPhoto)
          'profileImage': '',
        'onboardingCompleted': true,
        'termsAccepted': true,
        'termsAcceptedAt': nowIso,
        'termsAcceptedVersion': LegalContent.version,
        'appPurpose': _selectedPurpose,
        'updatedAt': nowIso,
      });

      // 3. Actualizar ProfileNotifier
      if (mounted) {
        profileNotifier.updateProfile(
          newName: effectiveName,
          newImageUrl: finalImageUrl,
          newLocalImagePath: localCachedPath,
          userId: userId,
        );
      }

      // 4. Configurar Modo Cuidador o Modo Animales según el propósito seleccionado
      final isCaregiver = _selectedPurpose == 'cuidador';
      final isAnimal = _selectedPurpose == 'animales';

      String effectiveAnimalTypeForSave = 'individual';
      if (isCaregiver && subscriptionNotifier.canUseCaregiverMode) {
        if (preferenceNotifier.isAnimalMode) {
          await preferenceNotifier.setAnimalMode(false, manageAlarms: false);
          await caregiverNotifier.onAnimalModeToggled(false);
        }
        final effectiveCaregiverType = subscriptionNotifier.canUseCaregiverClinical
            ? _selectedCaregiverType
            : CaregiverModeType.familiar;
        await caregiverNotifier.setModeType(effectiveCaregiverType);
        await caregiverNotifier.setCaregiverModeActive(true);
        caregiverNotifier.ensureActiveProfileForMode(isAnimalMode: false);
      } else if (isAnimal && subscriptionNotifier.canUseAnimalMode) {
        if (caregiverNotifier.isCaregiverModeActive) {
          await caregiverNotifier.setCaregiverModeActive(false);
        }
        effectiveAnimalTypeForSave = subscriptionNotifier.canUseAnimalClinic
            ? PreferenceService.normalizeAnimalModeType(_selectedAnimalModeType)
            : 'individual';
        await preferenceNotifier.setAnimalModeType(effectiveAnimalTypeForSave);
        await preferenceNotifier.setAnimalMode(true, manageAlarms: false);
        await caregiverNotifier.setModeType(CaregiverModeType.veterinario);
        caregiverNotifier.ensureActiveProfileForMode(
          isAnimalMode: true,
          animalModeType: effectiveAnimalTypeForSave,
        );
        await caregiverNotifier.onAnimalModeToggled(true);
      } else {
        // Personal (o sin suscripción activa para modos Pro)
        if (caregiverNotifier.isCaregiverModeActive) {
          await caregiverNotifier.setCaregiverModeActive(false);
        }
        if (preferenceNotifier.isAnimalMode) {
          await preferenceNotifier.setAnimalMode(false, manageAlarms: false);
          await caregiverNotifier.onAnimalModeToggled(false);
        }
        if (caregiverNotifier.modeType == CaregiverModeType.veterinario) {
          await caregiverNotifier.setModeType(CaregiverModeType.familiar);
        }
        caregiverNotifier.clearActiveProfile();
      }

      // 5. Configurar Preferencias de Interfaz, Tema, Calendario y Recordatorios
      final isSimplified = _selectedInterfaceStyle == 'simplified';
      final styleToSave = isSimplified ? 'classic' : _selectedInterfaceStyle;

      await preferenceNotifier.applyOnboardingSettings(
        reminderMode: _selectedReminderMode,
        interfaceStyle: styleToSave,
        simplifiedInterface: isSimplified,
        largeText: isSimplified,
        largeButtons: isSimplified,
        highContrast: isSimplified,
        showCardBorder: isSimplified ? true : null,
        themeMode: _selectedThemeMode,
        calendarFormat: _selectedCalendarFormat,
        snoozeDuration: _selectedSnoozeDuration,
        hideMedicineNameOnLockScreen: _hideMedicineNameOnLockScreen,
        animalModeType: effectiveAnimalTypeForSave,
      );
      await preferenceNotifier.setAlarmThemeColor(_selectedAlarmThemeColor);
      await preferenceNotifier
          .setAlarmAnimatedBackground(_selectedAlarmAnimatedBg);

      // Si cambió el modo de recordatorio y ya tenía medicamentos activos, reprogramar alarmas
      if (previousReminderMode != _selectedReminderMode && userId.isNotEmpty) {
        await NotificationService.reactivateAlarmsForUser(userId);
      }

      // 6. Marcar onboarding y términos como completados en almacenamiento local
      final pref = PreferenceService();
      await pref.saveOnboardingCompleted(userId, true);
      await pref.saveTermsAccepted(
        userId,
        accepted: true,
        version: LegalContent.version,
      );

      // 7. Feedback háptico de éxito
      HapticFeedback.mediumImpact();
    } catch (e) {
      debugPrint('Error completando onboarding: $e');
      if (mounted) {
        setState(() => _isSaving = false);
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n?.onboardingSaveError('$e') ??
                  'Error al guardar configuración: $e',
            ),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
      return;
    }

    // 8. Navegar fuera del try/catch de guardado para evitar falsos errores
    try {
      widget.onCompleted();
    } catch (e) {
      debugPrint('Error en onCompleted de onboarding: $e');
      if (mounted) {
        setState(() => _isSaving = false);
        if (widget.isReconfiguring) {
          Navigator.of(context).maybePop();
        }
      }
    }
  }

  bool _effectiveIsDark(BuildContext context) {
    if (_selectedThemeMode == 'dark') return true;
    if (_selectedThemeMode == 'light') return false;
    return MediaQuery.platformBrightnessOf(context) == Brightness.dark;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = _effectiveIsDark(context);
    final targetAccent = _accentColorFor(_selectedPurpose, isDark);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final prefs = context.read<PreferenceNotifier>();
    final effectiveTheme = isDark
        ? AppTheme.getDarkTheme(
            highContrast: prefs.highContrast,
            largeButtons: prefs.largeButtons,
            showCardBorder: _selectedInterfaceStyle == 'simplified'
                ? true
                : prefs.showCardBorder,
            isModern: _selectedInterfaceStyle == 'modern',
            isAnimalMode: _selectedPurpose == 'animals',
            isCaregiverMode: _selectedPurpose == 'caregiver',
          ).copyWith(brightness: Brightness.dark)
        : AppTheme.getLightTheme(
            highContrast: prefs.highContrast,
            largeButtons: prefs.largeButtons,
            showCardBorder: _selectedInterfaceStyle == 'simplified'
                ? true
                : prefs.showCardBorder,
            isModern: _selectedInterfaceStyle == 'modern',
            isAnimalMode: _selectedPurpose == 'animals',
            isCaregiverMode: _selectedPurpose == 'caregiver',
          ).copyWith(brightness: Brightness.light);

    return PopScope(
      canPop: widget.isReconfiguring && !_isSaving,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: AnimatedTheme(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          data: effectiveTheme,
          child: TweenAnimationBuilder<Color?>(
          tween: ColorTween(end: targetAccent),
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          builder: (context, animatedColor, _) {
            final accentColor = animatedColor ?? targetAccent;

            return AnimatedContainer(
              duration: disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 360),
              curve: Curves.easeOutCubic,
              decoration: BoxDecoration(
                gradient: _backgroundGradient(isDark),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: RepaintBoundary(
                      child: AnimatedBuilder(
                        animation: _waveController,
                        builder: (context, _) {
                          return CustomPaint(
                            painter: OnboardingWavesPainter(
                              animationValue: _waveController.value,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Scaffold(
                    backgroundColor: Colors.transparent,
                    body: SafeArea(
                      child: Column(
                        children: [
                          OnboardingProgressHeader(
                            currentIndex: _currentIndex,
                            totalSteps: _steps.length,
                            accentColor: accentColor,
                            onDarkBackground: true,
                            showBackButton: _currentIndex > 0,
                            showCloseButton:
                                widget.isReconfiguring && _currentIndex == 0,
                            allowStepJump: widget.isReconfiguring,
                            isBusy: _isSaving,
                            onBack: _previousStep,
                            onClose: () => Navigator.of(context).maybePop(),
                            onStepSelected: (index) {
                              if (index >= 0 && index < _steps.length) {
                                _goToStep(_steps[index]);
                              }
                            },
                          ),
                          Expanded(
                            child: RepaintBoundary(
                              child: AnimatedSwitcher(
                                duration: disableAnimations
                                    ? const Duration(milliseconds: 140)
                                    : const Duration(milliseconds: 300),
                                switchInCurve: Curves.linear,
                                switchOutCurve: Curves.linear,
                                transitionBuilder: (
                                  Widget child,
                                  Animation<double> animation,
                                ) {
                                  final Object stepKey =
                                      _isPreviewStep(_currentStep)
                                          ? 'preview_stage'
                                          : _currentStep;
                                  return _buildSequentialTransition(
                                    child: child,
                                    animation: animation,
                                    activeKey: ValueKey<Object>(stepKey),
                                    disableAnimations: disableAnimations,
                                    slideDistance: 0.06,
                                  );
                                },
                                child: KeyedSubtree(
                                  key: ValueKey<Object>(
                                    _isPreviewStep(_currentStep)
                                        ? 'preview_stage'
                                        : _currentStep,
                                  ),
                                  child:
                                      _buildCurrentStep(isDark, accentColor),
                                ),
                              ),
                            ),
                          ),
                          _buildBottomControls(isDark, accentColor),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
          ),
        ),
      ),
    );
  }

  bool _isPreviewStep(_OnboardingStep step) {
    return step == _OnboardingStep.interfaceStyle ||
        step == _OnboardingStep.calendarView ||
        step == _OnboardingStep.themeMode ||
        step == _OnboardingStep.reminders;
  }

  OnboardingPreviewScreen _previewScreenFor(_OnboardingStep step) {
    switch (step) {
      case _OnboardingStep.calendarView:
        return OnboardingPreviewScreen.calendar;
      case _OnboardingStep.themeMode:
        return OnboardingPreviewScreen.adherence;
      case _OnboardingStep.reminders:
        return OnboardingPreviewScreen.reminders;
      default:
        return OnboardingPreviewScreen.recipes;
    }
  }

  Widget _buildCurrentStep(bool isDark, Color accentColor) {
    if (_isPreviewStep(_currentStep)) {
      return _buildPersistentPreviewStage(isDark, accentColor);
    }
    switch (_currentStep) {
      case _OnboardingStep.welcome:
        return _buildWelcomeStep(isDark, accentColor);
      case _OnboardingStep.profile:
        return _buildProfileStep(isDark, accentColor);
      case _OnboardingStep.purpose:
        return _buildPurposeStep(isDark, accentColor);
      case _OnboardingStep.permissions:
        return _buildPermissionsStep(isDark, accentColor);
      case _OnboardingStep.summary:
        return _buildSummaryStep(isDark, accentColor);
      default:
        return _buildPersistentPreviewStage(isDark, accentColor);
    }
  }

  // --- PASO: BIENVENIDA Y TÉRMINOS ---
  Widget _buildWelcomeStep(bool isDark, Color accentColor) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      child: Column(
        children: [
          FadeSlideEntrance(
            delayMs: 0,
            child: Container(
              width: 108,
              height: 108,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.24),
                    Colors.white.withValues(alpha: 0.04),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF001E5A).withValues(alpha: 0.25),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Center(child: MidiBlinkingIcon(size: 72)),
            ),
          ),
          const SizedBox(height: 18),
          FadeSlideEntrance(
            delayMs: 40,
            child: OnboardingStepHeader(
              accentColor: accentColor,
              onDarkBackground: true,
              title: l10n?.onbWelcomeHeading ?? 'Bienvenido a MedDue',
              subtitle: l10n?.onbWelcomeSub ??
                  'Tu asistente inteligente para no olvidar ninguna toma y cuidar de los tuyos.',
            ),
          ),
          const SizedBox(height: 22),

          // 3 pilares en tarjeta limpia de alto contraste
          FadeSlideEntrance(
            delayMs: 80,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: _surfaceColor(isDark),
                borderRadius: BorderRadius.circular(22),
                boxShadow: _cardShadow(isDark),
              ),
              child: Column(
                children: [
                  _buildCompactPillarRow(
                    isDark: isDark,
                    icon: HugeIcons.strokeRoundedAlarmClockCheck,
                    color: isDark ? const Color(0xFF818CF8) : Colors.indigo,
                    title: l10n?.onbPillar1Title ?? 'Puntualidad sin internet',
                    subtitle: l10n?.onbPillar1Sub ??
                        'Alarmas exactas incluso sin señal o en modo avión.',
                  ),
                  Divider(height: 1, color: _cardDividerColor(isDark)),
                  _buildCompactPillarRow(
                    isDark: isDark,
                    icon: HugeIcons.strokeRoundedShield01,
                    color: AppTheme.successColor,
                    title: l10n?.onbPillar2Title ?? 'Privacidad médica blindada',
                    subtitle: l10n?.onbPillar2Sub ??
                        'Tus tratamientos y recetas están protegidos y aislados.',
                  ),
                  Divider(height: 1, color: _cardDividerColor(isDark)),
                  _buildCompactPillarRow(
                    isDark: isDark,
                    icon: HugeIcons.strokeRoundedUserGroup,
                    color: isDark ? const Color(0xFF2DD4BF) : Colors.teal,
                    title: l10n?.onbPillar3Title ?? 'Personal, cuidador y mascotas',
                    subtitle: l10n?.onbPillar3Sub ??
                        'Gestiona tus tomas o las de tus seres queridos en un solo lugar.',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 14),

          // Aviso médico cálido de alto contraste
          FadeSlideEntrance(
            delayMs: 120,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF2B2110)
                    : const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.amber.withValues(alpha: isDark ? 0.35 : 0.50),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppIcon(
                    icon: HugeIcons.strokeRoundedMedicalFile,
                    color: isDark
                        ? const Color(0xFFFCD34D)
                        : Colors.amber.shade800,
                    size: 19,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n?.onbMedicalNotice ??
                          'Aviso médico: MedDue es una herramienta de recordatorio y registro. No es un dispositivo médico ni sustituye el criterio de tu médico tratante.',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: isDark
                            ? const Color(0xFFFDE68A)
                            : const Color(0xFF78350F),
                        height: 1.35,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Enlaces a documentos legales en pills translúcidos blancos
          FadeSlideEntrance(
            delayMs: 160,
            child: Row(
              children: [
                Expanded(
                  child: TactilePressable(
                    onTap: () => _openLegalSheet(0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 11,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.34),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const AppIcon(
                            icon: HugeIcons.strokeRoundedFile02,
                            size: 15,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              l10n?.onbTermsPill ?? 'Términos de Uso',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TactilePressable(
                    onTap: () => _openLegalSheet(1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 11,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.34),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const AppIcon(
                            icon: HugeIcons.strokeRoundedShield01,
                            size: 15,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              l10n?.onbPrivacyPill ?? 'Privacidad',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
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

          const SizedBox(height: 12),

          // Tarjeta de aceptación táctil
          FadeSlideEntrance(
            delayMs: 200,
            child: TactilePressable(
              onTap: () => setState(() => _acceptedTerms = !_acceptedTerms),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: _surfaceColor(isDark),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _acceptedTerms
                        ? accentColor
                        : (isDark
                            ? Colors.white.withValues(alpha: 0.14)
                            : Colors.white.withValues(alpha: 0.7)),
                    width: _acceptedTerms ? 2.0 : 1.0,
                  ),
                  boxShadow: _cardShadow(isDark),
                ),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color:
                            _acceptedTerms ? accentColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(
                          color: _acceptedTerms
                              ? accentColor
                              : const Color(0xFF94A3B8),
                          width: 2,
                        ),
                      ),
                      child: _acceptedTerms
                          ? const AppIcon(
                              icon: HugeIcons.strokeRoundedTick02,
                              size: 14,
                              color: Colors.white,
                            )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: RichText(
                        textScaler: MediaQuery.textScalerOf(context),
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 12.2,
                            color: _cardTitleColor(isDark),
                            height: 1.35,
                          ),
                          children: [
                            TextSpan(text: l10n?.onbAcceptPrefix ?? 'He leído y acepto los '),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.baseline,
                              baseline: TextBaseline.alphabetic,
                              child: GestureDetector(
                                onTap: () => _openLegalSheet(0),
                                child: Text(
                                  l10n?.onbAcceptTermsLink ?? 'Términos de Servicio',
                                  style: TextStyle(
                                    fontSize: 12.2,
                                    fontWeight: FontWeight.w700,
                                    color: accentColor,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                            TextSpan(text: l10n?.onbAcceptAnd ?? ' y la '),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.baseline,
                              baseline: TextBaseline.alphabetic,
                              child: GestureDetector(
                                onTap: () => _openLegalSheet(1),
                                child: Text(
                                  l10n?.onbAcceptPrivacyLink ?? 'Política de Privacidad',
                                  style: TextStyle(
                                    fontSize: 12.2,
                                    fontWeight: FontWeight.w700,
                                    color: accentColor,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                            TextSpan(text: l10n?.onbAcceptSuffix ?? ' de MedDue.'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),
          FadeSlideEntrance(
            delayMs: 240,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIcon(
                  icon: HugeIcons.strokeRoundedSquareLock02,
                  size: 13,
                  color: Colors.white.withValues(alpha: 0.80),
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    l10n?.onbTrustFooter ??
                        'Google Play • RGPD • Sin venta de datos médicos',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10.5,
                      color: Colors.white.withValues(alpha: 0.80),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactPillarRow({
    required bool isDark,
    required AppIconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: isDark ? 0.18 : 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: AppIcon(icon: icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: _cardTitleColor(isDark),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: _cardSubtitleColor(isDark),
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

  // --- PASO: IDENTIDAD (NOMBRE Y FOTO) ---
  Widget _buildProfileStep(bool isDark, Color accentColor) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        children: [
          FadeSlideEntrance(
            delayMs: 0,
            child: OnboardingStepHeader(
              accentColor: accentColor,
              onDarkBackground: true,
              title: AppLocalizations.of(context)?.onbNameTitle ??
                  '¿Cómo te gustaría que te llamemos?',
              subtitle: AppLocalizations.of(context)?.onbNameSubtitle ??
                  'Personalizaremos tus recordatorios, reportes y los saludos de tu asistente.',
            ),
          ),
          const SizedBox(height: 28),

          FadeSlideEntrance(
            delayMs: 40,
            child: Column(
              children: [
                TactilePressable(
                  onTap: _showImageSourceDialog,
                  pressedScale: 0.96,
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      _buildUserAvatarWidget(
                        size: 116,
                        borderWidth: 3.0,
                      ),
                      Container(
                        width: 38,
                        height: 38,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _purposeStrongColor,
                            width: 2.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.24),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: AppIcon(
                          icon: HugeIcons.strokeRoundedCamera01,
                          size: 17,
                          color: _purposeStrongColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _nameController,
                  builder: (context, value, _) {
                    final trimmed = value.text.trim();
                    final greeting = trimmed.isEmpty
                        ? (AppLocalizations.of(context)?.onbProfileEmpty ??
                            'Tu perfil en MedDue')
                        : (AppLocalizations.of(context)?.onbProfileGreeting(trimmed) ??
                            'Hola, $trimmed');
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      child: Container(
                        key: ValueKey(greeting),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          greeting,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          FadeSlideEntrance(
            delayMs: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 8),
                  child: Text(
                    AppLocalizations.of(context)?.onbNameLabel ?? 'Nombre o apodo',
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                TextFormField(
                  controller: _nameController,
                  textInputAction: TextInputAction.done,
                  style: TextStyle(
                    color: _cardTitleColor(isDark),
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: AppLocalizations.of(context)?.onboardingNameHint ?? 'Ej. Juan Pérez',
                    hintStyle: TextStyle(
                      color: _cardSubtitleColor(isDark).withValues(alpha: 0.7),
                      fontWeight: FontWeight.w500,
                    ),
                    filled: true,
                    fillColor: _surfaceColor(isDark),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: Colors.white.withValues(
                          alpha: isDark ? 0.12 : 0.70,
                        ),
                        width: 1.2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: const BorderSide(
                        color: Colors.white,
                        width: 2.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          FadeSlideEntrance(
            delayMs: 120,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppLocalizations.of(context)?.onbNameGoogleHint ??
                    'Si iniciaste con Google, precargamos tu nombre automáticamente.',
                style: TextStyle(
                  fontSize: 11.5,
                  color: Colors.white.withValues(alpha: 0.80),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserAvatarWidget({
    required double size,
    double borderWidth = 2.8,
  }) {
    final hasFile = _profileImage != null && !_removedPhoto;
    final hasUrl = _photoUrl != null && _photoUrl!.isNotEmpty && !_removedPhoto;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.16),
        border: Border.all(color: Colors.white, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF001E5A).withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
        image: hasFile
            ? DecorationImage(
                image: FileImage(_profileImage!),
                fit: BoxFit.cover,
              )
            : (hasUrl
                ? DecorationImage(
                    image: NetworkImage(_photoUrl!),
                    fit: BoxFit.cover,
                  )
                : null),
      ),
      child: (!hasFile && !hasUrl)
          ? AppIcon(
              icon: HugeIcons.strokeRoundedUser,
              size: size * 0.48,
              color: Colors.white,
            )
          : null,
    );
  }

  // --- PASO: PROPÓSITO Y SUB-MODO ---
  Widget _buildPurposeStep(bool isDark, Color accentColor) {
    final l10n = AppLocalizations.of(context);
    final personalColor =
        isDark ? const Color(0xFF60A5FA) : _brandBlue;
    final caregiverColor =
        isDark ? const Color(0xFFBCA2F3) : const Color(0xFF7C3AED);
    final animalColor =
        isDark ? const Color(0xFF65C895) : const Color(0xFF2E8B57);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        children: [
          FadeSlideEntrance(
            delayMs: 0,
            child: OnboardingStepHeader(
              accentColor: accentColor,
              onDarkBackground: true,
              title: l10n?.onbPurposeHeaderTitle ?? '¿Para qué usarás MedDue?',
              subtitle: l10n?.onbPurposeHeaderSub ??
                  'Adaptaremos los colores, la pantalla principal y las funciones a tu día a día.',
            ),
          ),
          const SizedBox(height: 24),

          FadeSlideEntrance(
            delayMs: 40,
            child: OnboardingOptionCard(
              isSelected: _selectedPurpose == 'personal',
              onTap: () => setState(() => _selectedPurpose = 'personal'),
              icon: HugeIcons.strokeRoundedUser,
              color: personalColor,
              title: l10n?.onbPurposePersonalTitle ?? 'Para mí (Uso Personal)',
              subtitle: l10n?.onbPurposePersonalSub ??
                  'Registra tus propios medicamentos, recetas y sigue tu adherencia diaria.',
            ),
          ),
          const SizedBox(height: 12),

          FadeSlideEntrance(
            delayMs: 80,
            child: OnboardingOptionCard(
              isSelected: _selectedPurpose == 'cuidador',
              isPro: true,
              onTap: () async {
                final canProceed =
                    await SubscriptionGuard.canActivateCaregiverMode(context);
                if (canProceed && mounted) {
                  setState(() => _selectedPurpose = 'cuidador');
                }
              },
              icon: HugeIcons.strokeRoundedShield01,
              color: caregiverColor,
              title: l10n?.onbPurposeCaregiverTitle ?? 'Soy Cuidador / Familiar',
              subtitle: l10n?.onbPurposeCaregiverSub ??
                  'Gestiona las tomas de tus padres, hijos o pacientes en perfiles separados.',
              footerWidget: _buildSubModeSelector<CaregiverModeType>(
                isDark: isDark,
                label: l10n?.onbCareTypeLabel ?? 'Tipo de cuidado',
                accentColor: caregiverColor,
                selected: _selectedCaregiverType,
                options: [
                  _SubModeOption(
                    value: CaregiverModeType.familiar,
                    label: l10n?.onbCareTypeFamily ?? 'Familiar',
                    icon: HugeIcons.strokeRoundedHome01,
                  ),
                  _SubModeOption(
                    value: CaregiverModeType.clinico,
                    label: l10n?.onbCareTypeClinical ?? 'Clínico',
                    icon: HugeIcons.strokeRoundedHospital01,
                  ),
                ],
                onChanged: (val) =>
                    setState(() => _selectedCaregiverType = val),
              ),
            ),
          ),
          const SizedBox(height: 12),

          FadeSlideEntrance(
            delayMs: 120,
            child: OnboardingOptionCard(
              isSelected: _selectedPurpose == 'animales',
              isPro: true,
              onTap: () async {
                final canProceed =
                    await SubscriptionGuard.canActivateAnimalMode(context);
                if (canProceed && mounted) {
                  setState(() => _selectedPurpose = 'animales');
                }
              },
              icon: HugeIcons.strokeRoundedPawPrint,
              color: animalColor,
              title: l10n?.onbPurposeAnimalTitle ?? 'Mascotas y Animales',
              subtitle: l10n?.onbPurposeAnimalSub ??
                  'Controla dosis, vacunas y tratamientos veterinarios de forma dedicada.',
              footerWidget: _buildSubModeSelector<String>(
                isDark: isDark,
                label: l10n?.onbAnimalModeLabel ?? 'Modalidad',
                accentColor: animalColor,
                selected: _selectedAnimalModeType,
                options: [
                  _SubModeOption(
                    value: 'individual',
                    label: l10n?.onbAnimalModeHome ?? 'Hogar',
                    icon: HugeIcons.strokeRoundedPawPrint,
                  ),
                  _SubModeOption(
                    value: 'veterinaria',
                    label: l10n?.onbAnimalModeVet ?? 'Veterinaria',
                    icon: HugeIcons.strokeRoundedClinic,
                  ),
                ],
                onChanged: (val) =>
                    setState(() => _selectedAnimalModeType = val),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubModeSelector<T>({
    required bool isDark,
    required String label,
    required Color accentColor,
    required T selected,
    required List<_SubModeOption<T>> options,
    required ValueChanged<T> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(
          height: 1,
          color: accentColor.withValues(alpha: 0.22),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: _cardSubtitleColor(isDark),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: options.map((opt) {
            final isActive = opt.value == selected;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: opt == options.last ? 0 : 8,
                ),
                child: TactilePressable(
                  onTap: () => onChanged(opt.value),
                  pressedScale: 0.96,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? accentColor
                          : (isDark
                              ? Colors.white.withValues(alpha: 0.08)
                              : Colors.black.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (opt.icon != null) ...[
                          AppIcon(
                            icon: opt.icon!,
                            size: 15,
                            color: isActive
                                ? Colors.white
                                : _cardTitleColor(isDark),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Flexible(
                          child: Text(
                            opt.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: isActive
                                  ? Colors.white
                                  : _cardTitleColor(isDark),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // --- ESCENARIO PERSISTENTE CON TELÉFONO FIJO (ESTILO / CALENDARIO / TEMA / ALERTAS) ---
  // --- ESCENARIO PERSISTENTE: CABECERA + TELÉFONO + 3 BOTONES FIJOS ---
  /// Transición estrictamente secuencial: el elemento saliente desaparece por
  /// completo (0% opacidad) antes de que el entrante comience a aparecer.
  Widget _buildSequentialTransition({
    required Widget child,
    required Animation<double> animation,
    required Key activeKey,
    required bool disableAnimations,
    double slideDistance = 0.16,
  }) {
    if (disableAnimations) {
      return FadeTransition(opacity: animation, child: child);
    }
    final isIncoming = child.key == activeKey;
    final fadeAnim = CurvedAnimation(
      parent: animation,
      curve: isIncoming
          ? const Interval(0.50, 1.0, curve: Curves.easeOut)
          : const Interval(0.60, 1.0, curve: Curves.easeIn),
    );
    final slideTween = Tween<Offset>(
      begin: isIncoming
          ? Offset(slideDistance * _navigationDirection, 0)
          : Offset(-slideDistance * _navigationDirection, 0),
      end: Offset.zero,
    );
    return FadeTransition(
      opacity: fadeAnim,
      child: SlideTransition(
        position: slideTween.animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
        ),
        child: child,
      ),
    );
  }

  Widget _buildSlideFadeTextTransition({
    required Widget child,
    required Animation<double> animation,
    required Key activeKey,
    required bool disableAnimations,
  }) {
    return _buildSequentialTransition(
      child: child,
      animation: animation,
      activeKey: activeKey,
      disableAnimations: disableAnimations,
      slideDistance: 0.18,
    );
  }

  Widget _buildPersistentPreviewStage(bool isDark, Color accentColor) {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final headerData = _previewHeaderFor(_currentStep);
    final activeStepKey = ValueKey(_currentStep);

    return LayoutBuilder(
      builder: (context, constraints) {
        final minHeight =
            (constraints.maxHeight - 16).clamp(0.0, double.infinity);
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: minHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. Cabecera fija en altura con desplazamiento y fade sin solapamiento
                SizedBox(
                  height: 82,
                  width: double.infinity,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: AnimatedSwitcher(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 260),
                      switchInCurve: Curves.linear,
                      switchOutCurve: Curves.linear,
                      transitionBuilder: (child, animation) =>
                          _buildSlideFadeTextTransition(
                        child: child,
                        animation: animation,
                        activeKey: activeStepKey,
                        disableAnimations: disableAnimations,
                      ),
                      layoutBuilder: (currentChild, previousChildren) => Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ...previousChildren,
                          if (currentChild != null) currentChild,
                        ],
                      ),
                      child: KeyedSubtree(
                        key: activeStepKey,
                        child: OnboardingStepHeader(
                          accentColor: accentColor,
                          onDarkBackground: true,
                          title: headerData.$1,
                          subtitle: headerData.$2,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // 2. Teléfono persistente: siempre en la misma posición y tamaño
                LiveInterfacePreviewCard(
                  screen: _previewScreenFor(_currentStep),
                  themeMode: _selectedThemeMode,
                  interfaceStyle: _selectedInterfaceStyle,
                  calendarFormat: _selectedCalendarFormat,
                  accentColor: accentColor,
                  userName: _nameController.text.trim(),
                  reminderMode: _selectedReminderMode,
                  snoozeDuration: _selectedSnoozeDuration,
                  hideMedicineNameOnLockScreen: _hideMedicineNameOnLockScreen,
                ),
                const SizedBox(height: 22),

                // 3. 3 botones persistentes: permanecen fijos, solo cambian iconos y etiquetas
                _buildPersistentChoiceRow(isDark, accentColor),
                const SizedBox(height: 12),

                // 4. Descripción / controles extra debajo con altura mínima fija y transición limpia
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 112),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: AnimatedSwitcher(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 260),
                      switchInCurve: Curves.linear,
                      switchOutCurve: Curves.linear,
                      transitionBuilder: (child, animation) =>
                          _buildSlideFadeTextTransition(
                        child: child,
                        animation: animation,
                        activeKey: activeStepKey,
                        disableAnimations: disableAnimations,
                      ),
                      layoutBuilder: (currentChild, previousChildren) => Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ...previousChildren,
                          if (currentChild != null) currentChild,
                        ],
                      ),
                      child: KeyedSubtree(
                        key: activeStepKey,
                        child: _buildPreviewDetailsFor(
                          _currentStep,
                          isDark,
                          accentColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPersistentChoiceRow(bool isDark, Color accentColor) {
    final l10n = AppLocalizations.of(context);
    switch (_currentStep) {
      case _OnboardingStep.calendarView:
        return _buildCompactChoiceRow<String>(
          isDark: isDark,
          selected: _selectedCalendarFormat,
          options: [
            _CompactChoiceOption(
              value: 'weekly',
              label: l10n?.onbCalWeekly ?? 'Semanal',
              icon: HugeIcons.strokeRoundedCalendar04,
              color: accentColor,
            ),
            _CompactChoiceOption(
              value: 'biweekly',
              label: l10n?.onbCalBiweekly ?? 'Quincenal',
              icon: HugeIcons.strokeRoundedCalendar04,
              color: isDark ? const Color(0xFF60A5FA) : Colors.indigo,
            ),
            _CompactChoiceOption(
              value: 'monthly',
              label: l10n?.onbCalMonthly ?? 'Mensual',
              icon: HugeIcons.strokeRoundedCalendar04,
              color: isDark ? const Color(0xFF2DD4BF) : Colors.teal,
            ),
          ],
          onChanged: (val) => setState(() => _selectedCalendarFormat = val),
        );
      case _OnboardingStep.themeMode:
        return _buildCompactChoiceRow<String>(
          isDark: isDark,
          selected: _selectedThemeMode,
          options: [
            _CompactChoiceOption(
              value: 'light',
              label: l10n?.onbThemeLight ?? 'Claro',
              icon: HugeIcons.strokeRoundedSun03,
              color: Colors.amber.shade800,
            ),
            _CompactChoiceOption(
              value: 'dark',
              label: l10n?.onbThemeDark ?? 'Oscuro',
              icon: HugeIcons.strokeRoundedMoon02,
              color: isDark ? const Color(0xFF818CF8) : Colors.indigo,
            ),
            _CompactChoiceOption(
              value: 'system',
              label: l10n?.onbThemeSystem ?? 'Sistema',
              icon: HugeIcons.strokeRoundedSunCloud01,
              color: accentColor,
            ),
          ],
          onChanged: (val) => setState(() => _selectedThemeMode = val),
        );
      case _OnboardingStep.reminders:
        return _buildCompactChoiceRow<DoseReminderMode>(
          isDark: isDark,
          selected: _selectedReminderMode,
          options: [
            _CompactChoiceOption(
              value: DoseReminderMode.alarm,
              label: l10n?.onbRemAlarm ?? 'Alarma',
              icon: HugeIcons.strokeRoundedAlarmClockCheck,
              color: AppTheme.errorColor,
            ),
            _CompactChoiceOption(
              value: DoseReminderMode.active,
              label: l10n?.onbRemActive ?? 'Activo',
              icon: HugeIcons.strokeRoundedNotification01,
              color: isDark ? const Color(0xFF60A5FA) : Colors.blue,
            ),
            _CompactChoiceOption(
              value: DoseReminderMode.automatic,
              label: l10n?.onbRemInfo ?? 'Informativo',
              icon: HugeIcons.strokeRoundedInformationCircle,
              color: isDark ? const Color(0xFF2DD4BF) : Colors.teal,
            ),
          ],
          onChanged: (val) => setState(() => _selectedReminderMode = val),
        );
      default:
        return _buildCompactChoiceRow<String>(
          isDark: isDark,
          selected: _selectedInterfaceStyle,
          options: [
            _CompactChoiceOption(
              value: 'modern',
              label: l10n?.onbStyleModern ?? 'Moderna',
              icon: HugeIcons.strokeRoundedSparkles,
              color: Colors.amber.shade800,
            ),
            _CompactChoiceOption(
              value: 'classic',
              label: l10n?.onbStyleClassic ?? 'Clásica',
              icon: HugeIcons.strokeRoundedDashboardSquare01,
              color: accentColor,
            ),
            _CompactChoiceOption(
              value: 'simplified',
              label: l10n?.onbStyleAccessible ?? 'Accesible',
              icon: HugeIcons.strokeRoundedAccessibility,
              color: isDark ? const Color(0xFF4ADE80) : Colors.green.shade700,
            ),
          ],
          onChanged: (val) => setState(() => _selectedInterfaceStyle = val),
        );
    }
  }

  (String, String) _previewHeaderFor(_OnboardingStep step) {
    final l10n = AppLocalizations.of(context);
    switch (step) {
      case _OnboardingStep.calendarView:
        return (
          l10n?.onbCalHeaderTitle ?? 'Vista de calendario',
          l10n?.onbCalHeaderSub ??
              'Elige cuántos días ver a la vez en tu calendario de tomas.',
        );
      case _OnboardingStep.themeMode:
        return (
          l10n?.onbThemeHeaderTitle ?? 'Tema de pantalla',
          l10n?.onbThemeHeaderSub ??
              'Ajusta el brillo de MedDue según tu preferencia o la hora del día.',
        );
      case _OnboardingStep.reminders:
        return (
          l10n?.onbRemHeaderTitle ?? '¿Cómo quieres tus avisos?',
          l10n?.onbRemHeaderSub ??
              'Elige la intensidad de alerta para tus tomas.',
        );
      default:
        return (
          l10n?.onbStyleHeaderTitle ?? 'Elige tu estilo visual',
          l10n?.onbStyleHeaderSub ??
              'Así se verá tu pantalla de Recetas y la barra de navegación.',
        );
    }
  }

  Widget _buildPreviewDetailsFor(
    _OnboardingStep step,
    bool isDark,
    Color accentColor,
  ) {
    final l10n = AppLocalizations.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    switch (step) {
      case _OnboardingStep.calendarView:
        final desc = _selectedCalendarFormat == 'weekly'
            ? (l10n?.onbCalWeeklyDesc ??
                'Muestra 1 semana y deja más espacio para tus dosis.')
            : (_selectedCalendarFormat == 'biweekly'
                ? (l10n?.onbCalBiweeklyDesc ??
                    'Muestra 2 semanas seguidas para planificar mejor.')
                : (l10n?.onbCalMonthlyDesc ??
                    'Vista completa del mes con estados por cada día.'));
        return _buildAnimatedDescription(
          activeKey: ValueKey('cal_$_selectedCalendarFormat'),
          text: desc,
          disableAnimations: disableAnimations,
        );
      case _OnboardingStep.themeMode:
        final desc = _selectedThemeMode == 'light'
            ? (l10n?.onbThemeLightDesc ??
                'Superficies luminosas y frescas para usar de día.')
            : (_selectedThemeMode == 'dark'
                ? (l10n?.onbThemeDarkDesc ??
                    'Descansa la vista en ambientes con poca luz.')
                : (l10n?.onbThemeSystemDesc ??
                    'Sigue el modo claro u oscuro configurado en tu móvil.'));
        return _buildAnimatedDescription(
          activeKey: ValueKey('theme_$_selectedThemeMode'),
          text: desc,
          disableAnimations: disableAnimations,
        );
      case _OnboardingStep.reminders:
        return _buildRemindersDetails(isDark, accentColor, disableAnimations);
      default:
        final desc = _selectedInterfaceStyle == 'modern'
            ? (l10n?.onbStyleModernDesc ??
                'Barra flotante tipo cápsula y botón + integrado.')
            : (_selectedInterfaceStyle == 'classic'
                ? (l10n?.onbStyleClassicDesc ??
                    'Barra inferior sólida y botón + sobre la derecha.')
                : (l10n?.onbStyleAccessibleDesc ??
                    'Máxima legibilidad y confort táctil para uso diario sencillo.'));
        return SizedBox(
          height: 60,
          width: double.infinity,
          child: Align(
            alignment: Alignment.topCenter,
            child: AnimatedSwitcher(
              duration: disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 200),
              layoutBuilder: (currentChild, previousChildren) => Stack(
                alignment: Alignment.topCenter,
                children: [
                  ...previousChildren,
                  if (currentChild != null) currentChild,
                ],
              ),
              child: Column(
                key: ValueKey('style_$_selectedInterfaceStyle'),
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    desc,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.2,
                      color: Colors.white.withValues(alpha: 0.88),
                      height: 1.35,
                    ),
                  ),
                  if (_selectedInterfaceStyle == 'simplified') ...[
                    const SizedBox(height: 8),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _buildMiniTag(l10n?.onbTagLargeText ?? 'Texto grande', Colors.white, true),
                        _buildMiniTag(l10n?.onbTagLargeButtons ?? 'Botones amplios', Colors.white, true),
                        _buildMiniTag(l10n?.onbTagHighContrast ?? 'Alto contraste', Colors.white, true),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
    }
  }

  Widget _buildAnimatedDescription({
    required Key activeKey,
    required String text,
    required bool disableAnimations,
  }) {
    return SizedBox(
      height: 44,
      width: double.infinity,
      child: Align(
        alignment: Alignment.topCenter,
        child: AnimatedSwitcher(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 200),
          layoutBuilder: (currentChild, previousChildren) => Stack(
            alignment: Alignment.topCenter,
            children: [
              ...previousChildren,
              if (currentChild != null) currentChild,
            ],
          ),
          child: Text(
            text,
            key: activeKey,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.2,
              color: Colors.white.withValues(alpha: 0.88),
              height: 1.35,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRemindersDetails(
    bool isDark,
    Color accentColor,
    bool disableAnimations,
  ) {
    final l10n = AppLocalizations.of(context);
    final reminderDescription = _selectedReminderMode == DoseReminderMode.alarm
        ? (l10n?.onbRemAlarmDesc ??
            'Suena en bucle como despertador y enciende la pantalla.')
        : (_selectedReminderMode == DoseReminderMode.active
            ? (l10n?.onbRemActiveDesc ??
                'Notificación interactiva para Tomar, Omitir o Aplazar.')
            : (l10n?.onbRemInfoDesc ??
                'Aviso discreto ideal si ya tienes una rutina fija diaria.'));

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 28,
          width: double.infinity,
          child: Align(
            alignment: Alignment.topCenter,
            child: AnimatedSwitcher(
              duration: disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 180),
              layoutBuilder: (currentChild, previousChildren) => Stack(
                alignment: Alignment.topCenter,
                children: [
                  ...previousChildren,
                  if (currentChild != null) currentChild,
                ],
              ),
              child: Text(
                reminderDescription,
                key: ValueKey('rem_$_selectedReminderMode'),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withValues(alpha: 0.88),
                  height: 1.25,
                ),
              ),
            ),
          ),
        ),
        if (_selectedReminderMode == DoseReminderMode.alarm) ...[
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const <MapEntry<String, Color>>[
              MapEntry('blue', Color(0xFF2563EB)),
              MapEntry('emerald', Color(0xFF10B981)),
              MapEntry('purple', Color(0xFF8B5CF6)),
              MapEntry('amber', Color(0xFFF59E0B)),
              MapEntry('rose', Color(0xFFF43F5E)),
              MapEntry('teal', Color(0xFF14B8A6)),
            ].map((entry) {
              final isSelected = _selectedAlarmThemeColor == entry.key;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: GestureDetector(
                  onTap: () {
                    setState(() => _selectedAlarmThemeColor = entry.key);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: entry.value,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.white : Colors.white24,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: isSelected
                        ? const Center(
                            child: AppIcon(
                              icon: HugeIcons.strokeRoundedTick02,
                              color: Colors.white,
                              size: 13,
                            ),
                          )
                        : null,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 2),
          SwitchListTile.adaptive(
            dense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 4),
            title: Text(
              l10n?.alarmStyleAnimatedBgTitle ??
                  'Fondo degradado en movimiento',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
            value: _selectedAlarmAnimatedBg,
            activeTrackColor: accentColor,
            onChanged: (val) => setState(() => _selectedAlarmAnimatedBg = val),
          ),
        ],
        const SizedBox(height: 6),
        Row(
          children: [
            const AppIcon(
              icon: HugeIcons.strokeRoundedTimer01,
              size: 14,
              color: Colors.white,
            ),
            const SizedBox(width: 6),
            Text(
              l10n?.onbSnoozeLabel ?? 'Aplazar:',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _snoozeChoices.map((minutes) {
                    final isSelected = _selectedSnoozeDuration == minutes;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: TactilePressable(
                        onTap: () =>
                            setState(() => _selectedSnoozeDuration = minutes),
                        pressedScale: 0.94,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOutCubic,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 5.5,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (isDark
                                    ? const Color(0xFF0F172A)
                                    : Colors.white)
                                : (isDark
                                    ? Colors.black.withValues(alpha: 0.24)
                                    : Colors.white.withValues(alpha: 0.16)),
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(
                              color: isSelected
                                  ? (isDark ? accentColor : Colors.white)
                                  : Colors.white
                                      .withValues(alpha: isDark ? 0.16 : 0.28),
                            ),
                          ),
                          child: Text(
                            '${minutes}m',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? (isDark
                                      ? const Color(0xFFF8FAFC)
                                      : _purposeStrongColor)
                                  : (isDark
                                      ? const Color(0xFFE2E8F0)
                                      : Colors.white),
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: _surfaceColor(isDark),
            borderRadius: BorderRadius.circular(16),
            boxShadow: _cardShadow(isDark),
          ),
          child: Row(
            children: [
              AppIcon(
                icon: _hideMedicineNameOnLockScreen
                    ? HugeIcons.strokeRoundedEyeOff
                    : HugeIcons.strokeRoundedPhoneLock,
                size: 18,
                color: accentColor,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n?.onbHideNamesOnLock ?? 'Ocultar nombres en bloqueo',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: _cardTitleColor(isDark),
                  ),
                ),
              ),
              Switch.adaptive(
                value: _hideMedicineNameOnLockScreen,
                activeTrackColor: accentColor,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                onChanged: (val) {
                  HapticFeedback.selectionClick();
                  setState(() => _hideMedicineNameOnLockScreen = val);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompactChoiceRow<T>({
    required bool isDark,
    required T selected,
    required List<_CompactChoiceOption<T>> options,
    required ValueChanged<T> onChanged,
  }) {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Row(
      children: options.asMap().entries.map((entry) {
        final index = entry.key;
        final opt = entry.value;
        final isSelected = opt.value == selected;
        final isLast = index == options.length - 1;
        final cardBg = isSelected
            ? (isDark ? const Color(0xFF0F172A) : Colors.white)
            : (isDark
                ? Colors.black.withValues(alpha: 0.24)
                : Colors.white.withValues(alpha: 0.18));
        final titleColor = isSelected
            ? (isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0B1C30))
            : (isDark ? const Color(0xFFE2E8F0) : Colors.white);
        final iconBg = isSelected
            ? opt.color.withValues(alpha: isDark ? 0.26 : 0.14)
            : (isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.white.withValues(alpha: 0.16));
        final iconColor = isSelected
            ? opt.color
            : (isDark ? const Color(0xFFE2E8F0) : Colors.white);

        return Expanded(
          key: ValueKey('choice_slot_$index'),
          child: Padding(
            padding: EdgeInsets.only(right: isLast ? 0 : 10),
            child: TactilePressable(
              onTap: () => onChanged(opt.value),
              pressedScale: 0.96,
              child: AnimatedContainer(
                duration: disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                height: 86,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isSelected
                        ? (isDark ? opt.color : Colors.white)
                        : Colors.white.withValues(alpha: 0.24),
                    width: isSelected ? 2.0 : 1.0,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.20),
                            blurRadius: 14,
                            offset: const Offset(0, 5),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 200),
                      width: 34,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: iconBg,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: AnimatedSwitcher(
                        duration: disableAnimations
                            ? Duration.zero
                            : const Duration(milliseconds: 220),
                        switchInCurve: Curves.linear,
                        switchOutCurve: Curves.linear,
                        transitionBuilder: (child, animation) {
                          final activeIconKey =
                              ValueKey('${_currentStep.name}_${index}_icon');
                          final isIncoming = child.key == activeIconKey;
                          final fadeAnim = CurvedAnimation(
                            parent: animation,
                            curve: isIncoming
                                ? const Interval(0.50, 1.0, curve: Curves.easeOut)
                                : const Interval(0.60, 1.0, curve: Curves.easeIn),
                          );
                          return FadeTransition(
                            opacity: fadeAnim,
                            child: ScaleTransition(
                              scale: Tween<double>(begin: 0.84, end: 1.0)
                                  .animate(
                                CurvedAnimation(
                                  parent: fadeAnim,
                                  curve: Curves.easeOut,
                                ),
                              ),
                              child: child,
                            ),
                          );
                        },
                        child: AppIcon(
                          key: ValueKey('${_currentStep.name}_${index}_icon'),
                          icon: opt.icon,
                          size: 18,
                          color: iconColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 7),
                    AnimatedSwitcher(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 220),
                      switchInCurve: Curves.linear,
                      switchOutCurve: Curves.linear,
                      transitionBuilder: (child, animation) {
                        final activeTextKey =
                            ValueKey('${opt.label}_$isSelected');
                        final isIncoming = child.key == activeTextKey;
                        final fadeAnim = CurvedAnimation(
                          parent: animation,
                          curve: isIncoming
                              ? const Interval(0.50, 1.0, curve: Curves.easeOut)
                              : const Interval(0.60, 1.0, curve: Curves.easeIn),
                        );
                        return FadeTransition(opacity: fadeAnim, child: child);
                      },
                      child: Text(
                        opt.label,
                        key: ValueKey('${opt.label}_$isSelected'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12.2,
                          fontWeight:
                              isSelected ? FontWeight.w800 : FontWeight.w600,
                          color: titleColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMiniTag(String text, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.22 : 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }


  // --- PASO: ALERTAS, PRIVACIDAD Y PERMISOS ---

  Widget _buildPermissionsStep(bool isDark, Color accentColor) {
    final l10n = AppLocalizations.of(context);
    final allGranted = !_hasMissingAlertPermissions;
    final needsFullScreen = _selectedReminderMode == DoseReminderMode.alarm;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeSlideEntrance(
            delayMs: 0,
            child: OnboardingStepHeader(
              accentColor: accentColor,
              onDarkBackground: true,
              title: l10n?.onbPermHeaderTitle ?? 'Activa los permisos clave',
              subtitle: l10n?.onbPermHeaderSub ??
                  'Para que tus recordatorios suenen puntuales incluso con el teléfono bloqueado.',
            ),
          ),
          const SizedBox(height: 20),

          // Tarjeta de estado general / solicitud rápida
          FadeSlideEntrance(
            delayMs: 40,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _surfaceColor(isDark),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: allGranted
                      ? AppTheme.successColor.withValues(alpha: 0.45)
                      : Colors.white.withValues(alpha: isDark ? 0.14 : 0.7),
                ),
                boxShadow: _cardShadow(isDark),
              ),
              child: allGranted
                  ? Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color:
                                AppTheme.successColor.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                          child: const AppIcon(
                            icon: HugeIcons.strokeRoundedCheckmarkCircle01,
                            size: 22,
                            color: AppTheme.successColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n?.onbPermAllReadyTitle ??
                                    'Todo listo para avisarte a tiempo',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: _cardTitleColor(isDark),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n?.onbPermAllReadySub ??
                                    'Tus notificaciones y alarmas están configuradas correctamente.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _cardSubtitleColor(isDark),
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: accentColor.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: AppIcon(
                                icon: HugeIcons.strokeRoundedShield01,
                                size: 20,
                                color: accentColor,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n?.onbPermQuickTitle ??
                                        'Configuración rápida',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: _cardTitleColor(isDark),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n?.onbPermQuickSub ??
                                        'Concede los avisos básicos en un toque antes de ajustar opciones del sistema.',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: _cardSubtitleColor(isDark),
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TactilePressable(
                          onTap: _isRequestingPermissions
                              ? null
                              : _requestSystemPermissions,
                          pressedScale: 0.97,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: accentColor,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: _isRequestingPermissions
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    l10n?.onbPermRequestBtn ??
                                        'Solicitar permisos del sistema',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),

          const SizedBox(height: 14),

          if (_isAndroid) ...[
            FadeSlideEntrance(
              delayMs: 80,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _surfaceColor(isDark),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: _cardShadow(isDark),
                ),
                child: Column(
                  children: [
                    PermissionStatusPill(
                      icon: HugeIcons.strokeRoundedNotification01,
                      title: l10n?.onbPermNotifTitle ?? 'Notificaciones',
                      subtitle: l10n?.onbPermNotifSub ??
                          'Recibe avisos puntuales y botones rápidos para tus tomas.',
                      isGranted: _notificationsEnabled,
                      accentColor: accentColor,
                      onEnable: _handleEnableNotifications,
                    ),
                    Divider(height: 1, color: _cardDividerColor(isDark)),
                    PermissionStatusPill(
                      icon: HugeIcons.strokeRoundedAlarmClock,
                      title: l10n?.onbPermExactTitle ?? 'Alarmas exactas',
                      subtitle: l10n?.onbPermExactSub ??
                          'Suena en el minuto exacto sin retrasos del sistema.',
                      isGranted: _canScheduleExact,
                      accentColor: accentColor,
                      onEnable: SystemSettingsService.openExactAlarmSettings,
                    ),
                    Divider(height: 1, color: _cardDividerColor(isDark)),
                    PermissionStatusPill(
                      icon: HugeIcons.strokeRoundedBatteryCharging01,
                      title: l10n?.onbPermBatteryTitle ??
                          'Batería sin restricciones',
                      subtitle: l10n?.onbPermBatterySub ??
                          'Evita que el teléfono silencie MedDue en segundo plano.',
                      isGranted: _isIgnoringBattery,
                      accentColor: accentColor,
                      onEnable:
                          SystemSettingsService.openBatteryOptimizationSettings,
                    ),
                    if (needsFullScreen || !_canUseFullScreen) ...[
                      Divider(height: 1, color: _cardDividerColor(isDark)),
                      PermissionStatusPill(
                        icon: HugeIcons.strokeRoundedFullscreen,
                        title: l10n?.onbPermFullTitle ??
                            'Avisos a pantalla completa',
                        subtitle: l10n?.onbPermFullSub ??
                            'Enciende la pantalla como un despertador cuando llega una toma.',
                        isGranted: _canUseFullScreen,
                        accentColor: accentColor,
                        onEnable:
                            SystemSettingsService.openFullScreenIntentSettings,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ] else ...[
            FadeSlideEntrance(
              delayMs: 80,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _surfaceColor(isDark),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: _cardShadow(isDark),
                ),
                child: PermissionStatusPill(
                  icon: HugeIcons.strokeRoundedNotification01,
                  title: l10n?.onbPermNotifTitle ?? 'Notificaciones',
                  subtitle: l10n?.onbPermNotifSubIos ??
                      'Recibe avisos puntuales y recordatorios de tus medicamentos.',
                  isGranted: _notificationsEnabled,
                  accentColor: accentColor,
                  onEnable: _requestSystemPermissions,
                ),
              ),
            ),
          ],

          const SizedBox(height: 14),
          FadeSlideEntrance(
            delayMs: 120,
            child: Center(
              child: Text(
                l10n?.onbPermLaterHint ??
                    'Puedes continuar y ajustarlos más tarde desde Opciones.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11.5,
                  color: Colors.white.withValues(alpha: 0.80),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- PASO: RESUMEN INTERACTIVO ---
  Widget _buildSummaryStep(bool isDark, Color accentColor) {
    final l10n = AppLocalizations.of(context);
    final entered = _nameController.text.trim();
    final displayName = entered.isNotEmpty
        ? entered
        : (widget.user.displayName?.isNotEmpty == true
            ? widget.user.displayName!
            : (l10n?.onboardingDefaultFriend ?? 'Amigo'));

    final purposeLabel = _selectedPurpose == 'personal'
        ? (l10n?.onboardingSummaryValPersonal ?? 'Uso Personal')
        : (_selectedPurpose == 'cuidador'
            ? '${l10n?.onbSummaryCaregiverPrefix ?? 'Cuidador'} • ${_selectedCaregiverType == CaregiverModeType.clinico ? (l10n?.onbCareTypeClinical ?? 'Clínico') : (l10n?.onbCareTypeFamily ?? 'Familiar')}'
            : '${l10n?.onbSummaryAnimalsPrefix ?? 'Animales'} • ${_selectedAnimalModeType == 'veterinaria' ? (l10n?.onbAnimalModeVet ?? 'Veterinaria') : (l10n?.onbAnimalModeHome ?? 'Hogar')}');

    final themeLabel = _selectedThemeMode == 'light'
        ? (l10n?.onbThemeLight ?? 'Claro')
        : (_selectedThemeMode == 'dark'
            ? (l10n?.onbThemeDark ?? 'Oscuro')
            : (l10n?.onbThemeSystem ?? 'Sistema'));
    final styleLabel = _selectedInterfaceStyle == 'modern'
        ? (l10n?.onbStyleModern ?? 'Moderna')
        : (_selectedInterfaceStyle == 'classic'
            ? (l10n?.onbStyleClassic ?? 'Clásica')
            : (l10n?.onbStyleAccessible ?? 'Accesible'));
    final calendarLabel = _selectedCalendarFormat == 'weekly'
        ? (l10n?.onbCalWeekly ?? 'Semanal')
        : (_selectedCalendarFormat == 'biweekly'
            ? (l10n?.onbCalBiweekly ?? 'Quincenal')
            : (l10n?.onbCalMonthly ?? 'Mensual'));

    final reminderLabel = _selectedReminderMode == DoseReminderMode.alarm
        ? (l10n?.onbRemAlarm ?? 'Alarma')
        : (_selectedReminderMode == DoseReminderMode.active
            ? (l10n?.onbRemActive ?? 'Activo')
            : (l10n?.onbRemInfo ?? 'Informativo'));
    final privacyLabel = _hideMedicineNameOnLockScreen
        ? (l10n?.onbSummaryPrivate ?? 'Privado')
        : (l10n?.onbSummaryVisible ?? 'Visible');

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
      child: Column(
        children: [
          FadeSlideEntrance(
            delayMs: 0,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    _buildUserAvatarWidget(
                      size: 88,
                      borderWidth: 2.8,
                    ),
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppTheme.successColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _purposeStrongColor,
                          width: 2.5,
                        ),
                      ),
                      child: const AppIcon(
                        icon: HugeIcons.strokeRoundedTick02,
                        size: 14,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                OnboardingStepHeader(
                  accentColor: accentColor,
                  onDarkBackground: true,
                  title: l10n?.onbSummaryGreeting(displayName) ??
                      '¡Todo listo, $displayName!',
                  subtitle: l10n?.onbSummarySub ??
                      'Toca cualquier fila si quieres ajustar un detalle antes de guardar.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          FadeSlideEntrance(
            delayMs: 60,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: _surfaceColor(isDark),
                borderRadius: BorderRadius.circular(22),
                boxShadow: _cardShadow(isDark),
              ),
              child: Column(
                children: [
                  _buildSummaryActionRow(
                    isDark: isDark,
                    accentColor: accentColor,
                    icon: HugeIcons.strokeRoundedUser,
                    label: l10n?.onbSummaryRowProfile ?? 'Perfil',
                    value: displayName,
                    onTap: () => _goToStep(_OnboardingStep.profile),
                  ),
                  Divider(height: 1, color: _cardDividerColor(isDark)),
                  _buildSummaryActionRow(
                    isDark: isDark,
                    accentColor: accentColor,
                    icon: _selectedPurpose == 'animales'
                        ? HugeIcons.strokeRoundedPawPrint
                        : (_selectedPurpose == 'cuidador'
                            ? HugeIcons.strokeRoundedShield01
                            : HugeIcons.strokeRoundedUser),
                    label: l10n?.onbSummaryRowPurpose ?? 'Propósito',
                    value: purposeLabel,
                    onTap: () => _goToStep(_OnboardingStep.purpose),
                  ),
                  Divider(height: 1, color: _cardDividerColor(isDark)),
                  _buildSummaryActionRow(
                    isDark: isDark,
                    accentColor: accentColor,
                    icon: HugeIcons.strokeRoundedDashboardSquare01,
                    label: l10n?.onbSummaryRowStyle ?? 'Estilo',
                    value: styleLabel,
                    onTap: () => _goToStep(_OnboardingStep.interfaceStyle),
                  ),
                  Divider(height: 1, color: _cardDividerColor(isDark)),
                  _buildSummaryActionRow(
                    isDark: isDark,
                    accentColor: accentColor,
                    icon: HugeIcons.strokeRoundedCalendar04,
                    label: l10n?.onbSummaryRowCalendar ?? 'Calendario',
                    value: calendarLabel,
                    onTap: () => _goToStep(_OnboardingStep.calendarView),
                  ),
                  Divider(height: 1, color: _cardDividerColor(isDark)),
                  _buildSummaryActionRow(
                    isDark: isDark,
                    accentColor: accentColor,
                    icon: HugeIcons.strokeRoundedPalette,
                    label: l10n?.onbSummaryRowTheme ?? 'Tema',
                    value: themeLabel,
                    onTap: () => _goToStep(_OnboardingStep.themeMode),
                  ),
                  Divider(height: 1, color: _cardDividerColor(isDark)),
                  _buildSummaryActionRow(
                    isDark: isDark,
                    accentColor: accentColor,
                    icon: HugeIcons.strokeRoundedAlarmClock,
                    label: l10n?.onbSummaryRowAlerts ?? 'Alertas',
                    value:
                        '$reminderLabel • ${_selectedSnoozeDuration}m • $privacyLabel',
                    onTap: () => _goToStep(_OnboardingStep.reminders),
                  ),
                  Divider(height: 1, color: _cardDividerColor(isDark)),
                  _buildSummaryActionRow(
                    isDark: isDark,
                    accentColor: accentColor,
                    icon: HugeIcons.strokeRoundedShield01,
                    label: l10n?.onbSummaryRowPerms ?? 'Permisos',
                    value: _hasMissingAlertPermissions
                        ? (l10n?.onbSummaryPermsPending ??
                            'Pendientes por activar')
                        : (l10n?.onbSummaryPermsActive ?? 'Todos activos'),
                    onTap: () => _goToStep(_OnboardingStep.permissions),
                  ),
                ],
              ),
            ),
          ),

          if (_hasMissingAlertPermissions) ...[
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delayMs: 120,
              child: TactilePressable(
                onTap: () => _goToStep(_OnboardingStep.permissions),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF2B2110)
                        : const Color(0xFFFFFBEB),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.amber.withValues(alpha: isDark ? 0.35 : 0.5),
                    ),
                  ),
                  child: Row(
                    children: [
                      AppIcon(
                        icon: HugeIcons.strokeRoundedAlert02,
                        size: 18,
                        color: isDark
                            ? const Color(0xFFFCD34D)
                            : Colors.amber.shade800,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n?.onbSummaryPermWarn ??
                              'Hay permisos de alerta pendientes. Toca aquí para activarlos cuando quieras.',
                          style: TextStyle(
                            fontSize: 11.8,
                            color: isDark
                                ? const Color(0xFFFDE68A)
                                : const Color(0xFF78350F),
                            height: 1.3,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      AppIcon(
                        icon: HugeIcons.strokeRoundedArrowRight01,
                        size: 16,
                        color: isDark
                            ? const Color(0xFFFCD34D)
                            : Colors.amber.shade800,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSummaryActionRow({
    required bool isDark,
    required Color accentColor,
    required AppIconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return TactilePressable(
      onTap: onTap,
      pressedScale: 0.985,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: isDark ? 0.20 : 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: AppIcon(icon: icon, size: 18, color: accentColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: _cardSubtitleColor(isDark),
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    value,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: _cardTitleColor(isDark),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            AppIcon(
              icon: HugeIcons.strokeRoundedArrowRight01,
              size: 17,
              color: _cardSubtitleColor(isDark).withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    );
  }

  // --- CONTROLES INFERIORES (CTA ALTO CONTRASTE EN CLARO Y OSCURO) ---
  Widget _buildBottomControls(bool isDark, Color accentColor) {
    final isLastStep = _currentIndex == _steps.length - 1;
    final isDisabled =
        (_currentStep == _OnboardingStep.welcome && !_acceptedTerms) ||
            _isSaving;

    final String label = isLastStep
        ? (widget.isReconfiguring
            ? (AppLocalizations.of(context)?.onbSaveChanges ?? 'Guardar cambios')
            : (AppLocalizations.of(context)?.onbStartUsing ??
                'Comenzar a usar MedDue'))
        : (AppLocalizations.of(context)?.onbContinue ?? 'Continuar');
    final Color ctaBg = isDark
        ? ((isDisabled && !_isSaving)
            ? const Color(0xFF0F172A).withValues(alpha: 0.45)
            : const Color(0xFF0F172A))
        : ((isDisabled && !_isSaving)
            ? Colors.white.withValues(alpha: 0.30)
            : Colors.white);
    final Color fgColor = isDark
        ? (isDisabled
            ? Colors.white.withValues(alpha: 0.45)
            : const Color(0xFFF8FAFC))
        : (isDisabled
            ? Colors.white.withValues(alpha: 0.78)
            : _purposeStrongColor);

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 16),
      child: TactilePressable(
        onTap: isDisabled
            ? null
            : (isLastStep ? _completeOnboarding : _nextStep),
        pressedScale: 0.98,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          width: double.infinity,
          height: 58,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: ctaBg,
            borderRadius: BorderRadius.circular(20),
            border: isDark
                ? Border.all(
                    color: Colors.white.withValues(alpha: isDisabled ? 0.08 : 0.18),
                  )
                : null,
            boxShadow: (isDisabled && !_isSaving)
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.36 : 0.22),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
          ),
          child: _isSaving
              ? SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.6,
                    color: fgColor,
                  ),
                )
              : Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: fgColor,
                  ),
                ),
        ),
      ),
    );
  }
}

class _SubModeOption<T> {
  final T value;
  final String label;
  final AppIconData? icon;

  const _SubModeOption({
    required this.value,
    required this.label,
    this.icon,
  });
}

class _CompactChoiceOption<T> {
  final T value;
  final String label;
  final AppIconData icon;
  final Color color;

  const _CompactChoiceOption({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });
}
