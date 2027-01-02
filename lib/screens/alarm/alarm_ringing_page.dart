import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/system_settings_service.dart';
import 'package:meditime/services/alarm_sound_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/core/utils.dart';
import 'package:meditime/core/voice_alarm_helper.dart';
import 'package:meditime/widgets/pill_icon.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';

class AlarmRingingPage extends StatefulWidget {
  final String userId;
  final String docId;
  final DateTime doseTime;
  final String nombreMedicamento;
  final int dosisPorToma;
  final String presentacion;
  final String? pacienteNombre;
  final String? habitacion;
  final String? categoria;
  final int? notificationId;
  final bool isTest;
  final String? profileId;
  final bool isAnimal;
  final String? species;

  const AlarmRingingPage({
    super.key,
    required this.userId,
    required this.docId,
    required this.doseTime,
    required this.nombreMedicamento,
    this.dosisPorToma = 1,
    this.presentacion = 'dosis',
    this.pacienteNombre,
    this.habitacion,
    this.categoria,
    this.notificationId,
    this.isTest = false,
    this.profileId,
    this.isAnimal = false,
    this.species,
  });

  @override
  State<AlarmRingingPage> createState() => _AlarmRingingPageState();
}

class _AlarmRingingPageState extends State<AlarmRingingPage>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _entranceController;
  late AnimationController _bgController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _fadeIn;
  late Animation<double> _scaleIn;

  Timer? _clockTimer;
  DateTime _now = DateTime.now();
  int _snoozeMinutes = 10;
  bool _hideMedName = false;
  bool _revealMedName = false;
  bool _includeLocation = true;
  bool _isProcessing = false;
  bool _actionCompleted = false;
  String _alarmThemeColor = 'blue';
  String? _alarmBackgroundImagePath;
  FlutterTts? _alarmTts;
  bool _isVoiceLoopCancelled = false;

  @override
  void initState() {
    super.initState();
    
    // Activar visibilidad sobre la pantalla de bloqueo y encender pantalla
    SystemSettingsService.setLockScreenVisibility(true);

    // Coordinate audio fallback safely: AlarmSoundService ignores duplicate calls
    // if already playing, and ensures real alarms are never silent when fallback
    // notifications triggered without channel audio.
    AlarmSoundService.startAlarm();
    
    // Cargar preferencias de aplazamiento y privacidad
    _loadAlarmPreferences();

    // Actualizar reloj cada segundo
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {
          _now = DateTime.now();
        });
      }
    });

    // Control de animación de pulso y aura luminosa
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.94, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 0.22, end: 0.60).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Animación de entrada sutil (Emil Kowalski: sin scale(0), curve easeOutCubic)
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    )..forward();

    _fadeIn = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    );

    _scaleIn = Tween<double>(begin: 0.94, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
    );

    // Animación lenta y fluida de los degradados del fondo
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);
  }

  Future<void> _loadAlarmPreferences() async {
    try {
      final prefs = PreferenceService();
      final mins = await prefs.getSnoozeDuration();
      final hideName = await prefs.getHideMedicineNameOnLockScreen(reload: false);
      final includeLoc = widget.isAnimal
          ? await prefs.getAnimalIncludeLocation(reload: false)
          : await prefs.getCaregiverIncludeLocation(reload: false);
      final voiceAlarmEnabled = await prefs.getVoiceAlarmEnabled(reload: false);
      final includePatientName =
          await prefs.getVoiceAlarmIncludePatientName(reload: false);
      final includeDose = await prefs.getVoiceAlarmIncludeDose(reload: false);
      final includeVoiceLocation =
          await prefs.getVoiceAlarmIncludeLocation(reload: false);
      final repeatVoice = await prefs.getVoiceAlarmRepeat(reload: false);
      final repeatIntervalSec =
          await prefs.getVoiceAlarmRepeatIntervalSeconds(reload: false);
      final alarmVoiceName =
          await prefs.getVoiceAlarmVoiceName(reload: false);
      final alarmVoiceLocale =
          await prefs.getVoiceAlarmVoiceLocale(reload: false);
      final voiceName = await prefs.getMidiVoiceName(reload: false);
      final voiceLocale = await prefs.getMidiVoiceLocale(reload: false);
      final voiceSpeed = await prefs.getMidiVoiceSpeed(reload: false);
      final themeColor = await prefs.getAlarmThemeColor(reload: false);
      final bgImagePath = await prefs.getAlarmBackgroundImagePath(reload: false);
      final animatedBg = await prefs.getAlarmAnimatedBackground(reload: false);
      if (mounted) {
        setState(() {
          _snoozeMinutes = mins;
          _hideMedName = hideName;
          _includeLocation = includeLoc;
          _alarmThemeColor = themeColor;
          _alarmBackgroundImagePath = bgImagePath;
        });

        if (!animatedBg && _bgController.isAnimating) {
          _bgController.stop();
        } else if (animatedBg && !_bgController.isAnimating) {
          _bgController.repeat(reverse: true);
        }

        final canUseVoiceAlarm =
            context.read<SubscriptionNotifier>().canUseVoiceAlarm;
        if (voiceAlarmEnabled && canUseVoiceAlarm && !_isVoiceLoopCancelled) {
          unawaited(_startVoiceAlarmLoop(
            includePatientName: includePatientName,
            includeDose: includeDose,
            includeLocation: includeVoiceLocation,
            repeatEnabled: repeatVoice,
            repeatIntervalSeconds: repeatIntervalSec,
            hideMedName: hideName,
            preferredVoiceName: alarmVoiceName ?? voiceName,
            preferredVoiceLocale: alarmVoiceLocale ?? voiceLocale,
            speedMultiplier: voiceSpeed,
          ));
        }
      }
    } catch (_) {}
  }

  Future<void> _startVoiceAlarmLoop({
    required bool includePatientName,
    required bool includeDose,
    required bool includeLocation,
    required bool repeatEnabled,
    required int repeatIntervalSeconds,
    required bool hideMedName,
    String? preferredVoiceName,
    String? preferredVoiceLocale,
    double speedMultiplier = 1.0,
  }) async {
    if (_isVoiceLoopCancelled || !mounted || _isProcessing) return;
    await PreferenceService().markVoiceAlarmStopped();
    await AlarmSoundService.stopBackgroundVoice();
    if (_isVoiceLoopCancelled || !mounted || _isProcessing) return;

    final langCode =
        Localizations.maybeLocaleOf(context)?.languageCode ?? 'es';
    final bool isCaregiverPatient = widget.pacienteNombre != null &&
        widget.pacienteNombre!.trim().isNotEmpty;
    String? personName;
    if (includePatientName) {
      if (isCaregiverPatient) {
        personName = widget.pacienteNombre!.trim();
      } else {
        final displayName =
            context.read<AuthService>().currentUser?.displayName?.trim();
        if (displayName != null && displayName.isNotEmpty) {
          personName = displayName.split(' ').first;
        }
      }
    }

    final doseText = includeDose
        ? '${widget.dosisPorToma} ${AppUtils.localizePresentation(context, widget.presentacion)}'
        : null;

    final phrase = buildVoiceAlarmPhrase(
      langCode: langCode,
      medicationName: widget.nombreMedicamento,
      doseText: doseText,
      personName: personName,
      location: widget.habitacion,
      isCaregiverPatient: isCaregiverPatient,
      isAnimal: widget.isAnimal,
      hideMedName: hideMedName,
      includeLocation: includeLocation && _includeLocation,
    );

    final tts = FlutterTts();
    _alarmTts = tts;
    await configureAlarmTts(
      tts,
      langCode: langCode,
      voiceName: preferredVoiceName,
      voiceLocale: preferredVoiceLocale,
      speedMultiplier: speedMultiplier,
    );

    while (!_isVoiceLoopCancelled && mounted && !_isProcessing) {
      try {
        await tts.speak(phrase);
      } catch (e) {
        debugPrint('Error en alarma con voz: $e');
        break;
      }
      if (!repeatEnabled || _isVoiceLoopCancelled || !mounted || _isProcessing) {
        break;
      }
      await Future<void>.delayed(Duration(seconds: repeatIntervalSeconds));
    }
  }

  @override
  void dispose() {
    _isVoiceLoopCancelled = true;
    AlarmSoundService.stopBackgroundVoice();
    _alarmTts?.stop();
    _alarmTts = null;
    AlarmSoundService.stopAlarm();
    if (widget.notificationId != null) {
      NotificationService.cancelFlutterLocalNotificationById(
        widget.notificationId!,
      );
    } else {
      NotificationService.cancelAllAlarmNotifications();
    }
    SystemSettingsService.setLockScreenVisibility(false);
    _clockTimer?.cancel();
    _pulseController.dispose();
    _entranceController.dispose();
    _bgController.dispose();
    super.dispose();
  }

  Future<void> _stopAlarmAndExit(Future<void> Function() onDone) async {
    if (_isProcessing) return;
    _isVoiceLoopCancelled = true;
    setState(() {
      _isProcessing = true;
    });

    try {
      await AlarmSoundService.stopBackgroundVoice();
      await _alarmTts?.stop();
    } catch (_) {}

    // CRÍTICO: Detener sonido de alarma inmediatamente en todos los componentes
    try {
      await AlarmSoundService.stopAlarm();
    } catch (e) {
      debugPrint('Error deteniendo alarma: $e');
    }

    if (widget.notificationId != null) {
      try {
        await NotificationService.cancelFlutterLocalNotificationById(
          widget.notificationId!,
        );
      } catch (e) {
        debugPrint('Error cancelando notificación: $e');
      }
    } else {
      try {
        await NotificationService.cancelAllAlarmNotifications();
      } catch (e) {
        debugPrint('Error cancelando notificaciones de alarma: $e');
      }
    }

    // Ejecutar lógica de negocio (Firestore, etc.) con protección de errores
    try {
      await onDone();
    } catch (e) {
      debugPrint('Error en lógica de negocio post-alarma: $e');
    }

    // CRÍTICO: Siempre cerrar la página, incluso si onDone() falló
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _handleTomar() async {
    setState(() {
      _actionCompleted = true;
    });

    await _stopAlarmAndExit(() async {
      if (!widget.isTest && widget.userId.isNotEmpty && widget.docId.isNotEmpty) {
        try {
          await NotificationService.cancelSnoozeForTreatment(
            docId: widget.docId,
            doseTime: widget.doseTime,
          );
          final firestoreService = FirestoreService();
          final resolved = await firestoreService.resolveMedicamentoWithProfile(
            widget.userId,
            widget.docId,
            profileId: widget.profileId,
          );
          final profile = resolved?.profile;

          await firestoreService.updateDoseStatus(
            widget.userId,
            widget.docId,
            widget.doseTime,
            DoseStatus.tomada,
            profile,
          );

          // Reprogramar siguiente dosis con soporte offline
          final docRef = resolved?.docRef ??
              firestoreService.getMedicamentoDocRef(
                widget.userId,
                widget.docId,
                profile,
              );
          DocumentSnapshot docSnap;
          try {
            docSnap = await docRef.get().timeout(const Duration(seconds: 2));
          } catch (_) {
            docSnap = await docRef.get(const GetOptions(source: Source.cache));
          }
          if (docSnap.exists) {
            final tratamiento = Tratamiento.fromFirestore(
              docSnap as DocumentSnapshot<Map<String, dynamic>>,
            );
            await NotificationService.rescheduleNextPendingDose(
              tratamiento,
              widget.userId,
              profile,
            );
          }
        } catch (e) {
          debugPrint('Error al registrar dosis tomada: $e');
        }
      }
    });
  }

  Future<void> _handleAplazar() async {
    await _stopAlarmAndExit(() async {
      if (!widget.isTest && widget.userId.isNotEmpty && widget.docId.isNotEmpty) {
        try {
          final firestoreService = FirestoreService();
          final resolved = await firestoreService.resolveMedicamentoWithProfile(
            widget.userId,
            widget.docId,
            profileId: widget.profileId,
          );
          final profile = resolved?.profile;
          final docRef = resolved?.docRef ??
              firestoreService.getMedicamentoDocRef(
                widget.userId,
                widget.docId,
                profile,
              );
          DocumentSnapshot docSnap;
          try {
            docSnap = await docRef.get().timeout(const Duration(seconds: 2));
          } catch (_) {
            docSnap = await docRef.get(const GetOptions(source: Source.cache));
          }
          if (!docSnap.exists) {
            await NotificationService.revokeTreatmentLocally(
              widget.userId,
              widget.docId,
            );
            return;
          }

          await firestoreService.updateDoseStatus(
            widget.userId,
            widget.docId,
            widget.doseTime,
            DoseStatus.aplazada,
            profile,
          );

          final cleanMed = widget.nombreMedicamento.replaceAll('|', '-');
          final cleanPres = widget.presentacion.replaceAll('|', '-');
          final cleanPac = (widget.pacienteNombre ?? "").replaceAll('|', '-');
          final cleanHab = (widget.habitacion ?? "").replaceAll('|', '-');
          final payload =
              'alarm_mode|${widget.userId}|${widget.docId}|${widget.doseTime.toIso8601String()}|$cleanMed|${widget.dosisPorToma}|$cleanPres|$cleanPac|$cleanHab|${widget.notificationId ?? 99999}|${widget.profileId ?? ""}';

          await NotificationService.snoozeNotification(
            widget.notificationId ?? 99999,
            payload,
            widget.doseTime,
            _snoozeMinutes,
          );
        } catch (e) {
          debugPrint('Error al aplazar alarma: $e');
        }
      }
    });
  }

  Future<void> _handleOmitir() async {
    await _stopAlarmAndExit(() async {
      if (!widget.isTest && widget.userId.isNotEmpty && widget.docId.isNotEmpty) {
        try {
          await NotificationService.cancelSnoozeForTreatment(
            docId: widget.docId,
            doseTime: widget.doseTime,
          );
          final firestoreService = FirestoreService();
          final resolved = await firestoreService.resolveMedicamentoWithProfile(
            widget.userId,
            widget.docId,
            profileId: widget.profileId,
          );
          final profile = resolved?.profile;

          await firestoreService.updateDoseStatus(
            widget.userId,
            widget.docId,
            widget.doseTime,
            DoseStatus.omitida,
            profile,
          );

          final docRef = resolved?.docRef ??
              firestoreService.getMedicamentoDocRef(
                widget.userId,
                widget.docId,
                profile,
              );
          DocumentSnapshot docSnap;
          try {
            docSnap = await docRef.get().timeout(const Duration(seconds: 2));
          } catch (_) {
            docSnap = await docRef.get(const GetOptions(source: Source.cache));
          }
          if (docSnap.exists) {
            final tratamiento = Tratamiento.fromFirestore(
              docSnap as DocumentSnapshot<Map<String, dynamic>>,
            );
            await NotificationService.rescheduleNextPendingDose(
              tratamiento,
              widget.userId,
              profile,
            );
          }
        } catch (e) {
          debugPrint('Error al omitir dosis: $e');
        }
      }
    });
  }

  Color _resolveAccentColor() {
    switch (_alarmThemeColor) {
      case 'emerald':
        return const Color(0xFF10B981);
      case 'purple':
        return const Color(0xFF8B5CF6);
      case 'amber':
        return const Color(0xFFF59E0B);
      case 'rose':
        return const Color(0xFFF43F5E);
      case 'teal':
        return const Color(0xFF14B8A6);
      case 'blue':
      default:
        return const Color(0xFF2563EB);
    }
  }

  String _buildModePatientHeadline(AppLocalizations l10n) {
    final parts = <String>[widget.pacienteNombre!.trim()];
    if (widget.isAnimal &&
        widget.species != null &&
        widget.species!.trim().isNotEmpty) {
      parts.add(widget.species!.trim());
    }
    if (_includeLocation &&
        widget.habitacion != null &&
        widget.habitacion!.trim().isNotEmpty) {
      parts.add(
        widget.isAnimal
            ? l10n.alarmLocationBoxShort(widget.habitacion!.trim())
            : l10n.alarmLocationRoomShort(widget.habitacion!.trim()),
      );
    }
    return parts.join(' • ');
  }

  @override
  Widget build(BuildContext context) {
    final dateLocale = resolveDateLocale(context);
    final l10n = resolveAppLocalizations(Localizations.maybeLocaleOf(context)?.languageCode);
    final formattedTime = DateFormat('hh:mm', dateLocale).format(_now);
    final formattedPeriod = DateFormat('a', dateLocale).format(_now).toUpperCase();
    final formattedDate = DateFormat.MMMMEEEEd(dateLocale).format(_now);
    final showMasked = _hideMedName && !_revealMedName;

    final bool hasPatient =
        widget.pacienteNombre != null && widget.pacienteNombre!.isNotEmpty;
    final hasCustomPhoto = _alarmBackgroundImagePath != null &&
        File(_alarmBackgroundImagePath!).existsSync();
    final Color accentColor = _resolveAccentColor();
    final Color accentDark =
        Color.lerp(accentColor, const Color(0xFF05070D), 0.72)!;
    final Color badgeAccent = widget.isAnimal
        ? const Color(0xFF34D399)
        : (hasPatient ? const Color(0xFFA78BFA) : accentColor);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          _isVoiceLoopCancelled = true;
          await _alarmTts?.stop();
          // CRÍTICO: Detener alarma antes de salir para evitar sonido huérfano
          await AlarmSoundService.stopAlarm();
          if (widget.notificationId != null) {
            await NotificationService.cancelFlutterLocalNotificationById(
              widget.notificationId!,
            );
          } else {
            await NotificationService.cancelAllAlarmNotifications();
          }
          if (context.mounted) {
            Navigator.of(context).pop();
          }
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF060913),
        body: Stack(
          fit: StackFit.expand,
          children: [
            // Fondo personalizado (foto) o degradado animado en movimiento
            if (hasCustomPhoto) ...[
              Image.file(
                File(_alarmBackgroundImagePath!),
                fit: BoxFit.cover,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.58),
                      Colors.black.withValues(alpha: 0.72),
                      Colors.black.withValues(alpha: 0.82),
                    ],
                  ),
                ),
              ),
            ] else
              RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _bgController,
                  builder: (context, _) {
                    final t = _bgController.value * 2 * math.pi;
                    final dx1 = math.sin(t) * 0.35;
                    final dy1 = math.cos(t * 0.8) * 0.25 - 0.3;
                    final dx2 = math.cos(t * 0.9) * 0.4;
                    final dy2 = math.sin(t) * 0.28 + 0.45;
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              center: Alignment(dx1, dy1),
                              radius: 1.3,
                              colors: [
                                accentDark,
                                const Color(0xFF0A1020),
                                const Color(0xFF05070D),
                              ],
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: Alignment(dx2, dy2),
                                radius: 0.95,
                                colors: [
                                  accentColor.withValues(alpha: 0.22),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: Alignment(-dx1 * 0.9, -dy2 * 0.6),
                                radius: 0.85,
                                colors: [
                                  badgeAccent.withValues(alpha: 0.14),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            SafeArea(
              child: FadeTransition(
                opacity: _fadeIn,
                child: ScaleTransition(
                  scale: _scaleIn,
                  child: LayoutBuilder(
                    builder: (context, constraints) => SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: (constraints.maxHeight - 32)
                              .clamp(0.0, double.infinity),
                        ),
                        child: IntrinsicHeight(
                          child: Column(
                            children: [
                              const Spacer(flex: 2),

                              // Reloj digital moderno con cifras tabulares
                              Column(
                                children: [
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.baseline,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Text(
                                          formattedTime,
                                          style: const TextStyle(
                                            fontSize: 78,
                                            fontWeight: FontWeight.w800,
                                            color: Colors.white,
                                            letterSpacing: -3,
                                            height: 1.0,
                                            fontFeatures: [
                                              FontFeature.tabularFigures(),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          formattedPeriod,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF93C5FD),
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    formattedDate[0].toUpperCase() +
                                        formattedDate.substring(1),
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      color:
                                          Colors.white.withValues(alpha: 0.65),
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                ],
                              ),

                              const Spacer(flex: 2),

                              // Avatar pulsante optimizado en RepaintBoundary
                              RepaintBoundary(
                                child: AnimatedBuilder(
                                  animation: _pulseController,
                                  builder: (context, child) {
                                    return SizedBox(
                                      width: 196,
                                      height: 196,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            width: 178 * _pulseAnimation.value,
                                            height: 178 * _pulseAnimation.value,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: accentColor.withValues(
                                                alpha: (1.0 -
                                                        _glowAnimation.value) *
                                                    0.14,
                                              ),
                                              border: Border.all(
                                                color: Colors.white.withValues(
                                                  alpha: 0.06,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: 138 * _pulseAnimation.value,
                                            height: 138 * _pulseAnimation.value,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: accentColor.withValues(
                                                alpha: (1.0 -
                                                        _glowAnimation.value) *
                                                    0.26,
                                              ),
                                            ),
                                          ),
                                          child!,
                                        ],
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 100,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color.lerp(
                                              accentColor, Colors.white, 0.18)!,
                                          Color.lerp(
                                              accentColor, Colors.black, 0.22)!,
                                        ],
                                      ),
                                      border: Border.all(
                                        color: Colors.white
                                            .withValues(alpha: 0.25),
                                        width: 1.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: accentColor.withValues(
                                            alpha: 0.45,
                                          ),
                                          blurRadius: 32,
                                          spreadRadius: 4,
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: MedicationPresentationIcon(
                                        presentation: widget.presentacion,
                                        size: 46,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              const Spacer(flex: 2),

                              // Información del medicamento y modo (Normal / Cuidador / Animal) sin contenedores
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Column(
                                  children: [
                                    if (hasPatient && !showMasked) ...[
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          AppIcon(
                                            icon: widget.isAnimal
                                                ? HugeIcons
                                                    .strokeRoundedPawPrint
                                                : HugeIcons.strokeRoundedUser,
                                            size: 16,
                                            color: badgeAccent,
                                          ),
                                          const SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              _buildModePatientHeadline(l10n),
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                                color: badgeAccent,
                                                letterSpacing: 0.2,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                    ],
                                    Text(
                                      showMasked
                                          ? l10n.privacyHiddenMedTitle
                                          : widget.nombreMedicamento,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        letterSpacing: -0.4,
                                      ),
                                    ),
                                    if (!showMasked &&
                                        widget.categoria != null &&
                                        widget.categoria!.trim().isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        widget.categoria!.trim(),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white
                                              .withValues(alpha: 0.7),
                                        ),
                                      ),
                                    ],
                                    if (_hideMedName) ...[
                                      const SizedBox(height: 6),
                                      TextButton.icon(
                                        onPressed: () {
                                          HapticFeedback.selectionClick();
                                          setState(() => _revealMedName =
                                              !_revealMedName);
                                        },
                                        icon: AppIcon(
                                          icon: showMasked
                                              ? HugeIcons.strokeRoundedView
                                              : HugeIcons.strokeRoundedEyeOff,
                                          size: 16,
                                          color: const Color(0xFF93C5FD),
                                        ),
                                        label: Text(
                                          showMasked
                                              ? l10n.alarmRevealMedName
                                              : l10n.alarmHideMedName,
                                          style: const TextStyle(
                                            color: Color(0xFF93C5FD),
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ],
                                    if (!showMasked) ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        l10n.alarmDoseBadge(
                                          '${widget.dosisPorToma}',
                                          AppUtils.localizePresentation(
                                            context,
                                            widget.presentacion,
                                          ),
                                        ),
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Color.lerp(
                                            accentColor,
                                            Colors.white,
                                            0.55,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),

                              const Spacer(flex: 2),

                              // Zona de acciones táctiles modernas
                              if (_actionCompleted)
                                Padding(
                                  padding: const EdgeInsets.all(24.0),
                                  child: Column(
                                    children: [
                                      const AppIcon(
                                        icon: HugeIcons
                                            .strokeRoundedCheckmarkCircle02,
                                        color: Color(0xFF10B981),
                                        size: 52,
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        AppLocalizations.of(context)
                                                ?.alarmDoseRecorded ??
                                            '¡Dosis registrada!',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 19,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              else ...[
                                // Botón principal: TOMAR
                                ConstrainedBox(
                                  constraints: BoxConstraints(
                                    minWidth: double.infinity,
                                    minHeight: AppTheme.largeButtonsOf(context)
                                        ? 66
                                        : 60,
                                  ),
                                  child: ElevatedButton.icon(
                                    onPressed: _isProcessing
                                        ? null
                                        : () {
                                            HapticFeedback.mediumImpact();
                                            _handleTomar();
                                          },
                                    icon: const AppIcon(
                                      icon: HugeIcons
                                          .strokeRoundedCheckmarkCircle01,
                                      size: 24,
                                      color: Colors.white,
                                    ),
                                    label: Text(
                                      l10n.alarmActionTake,
                                      style: TextStyle(
                                        fontSize:
                                            AppTheme.largeButtonsOf(context)
                                                ? 18.5
                                                : 17.5,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF10B981),
                                      foregroundColor: Colors.white,
                                      elevation: 8,
                                      shadowColor: const Color(0xFF10B981)
                                          .withValues(alpha: 0.45),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // Acciones secundarias: APLAZAR y OMITIR
                                Row(
                                  children: [
                                    Expanded(
                                      child: ConstrainedBox(
                                        constraints: BoxConstraints(
                                          minHeight:
                                              AppTheme.largeButtonsOf(context)
                                                  ? 56
                                                  : 52,
                                        ),
                                        child: OutlinedButton.icon(
                                          onPressed: _isProcessing
                                              ? null
                                              : () {
                                                  HapticFeedback.lightImpact();
                                                  _handleAplazar();
                                                },
                                          icon: const AppIcon(
                                            icon: HugeIcons
                                                .strokeRoundedNotificationSnooze01,
                                            size: 18,
                                            color: Color(0xFFFCD34D),
                                          ),
                                          label: Text(
                                            l10n.alarmActionSnooze(
                                              '$_snoozeMinutes',
                                            ),
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFFFCD34D),
                                            ),
                                          ),
                                          style: OutlinedButton.styleFrom(
                                            side: BorderSide(
                                              color: const Color(0xFFFBBF24)
                                                  .withValues(alpha: 0.32),
                                              width: 1.1,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            backgroundColor:
                                                const Color(0xFFFBBF24)
                                                    .withValues(alpha: 0.10),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: ConstrainedBox(
                                        constraints: BoxConstraints(
                                          minHeight:
                                              AppTheme.largeButtonsOf(context)
                                                  ? 56
                                                  : 52,
                                        ),
                                        child: OutlinedButton.icon(
                                          onPressed: _isProcessing
                                              ? null
                                              : () {
                                                  HapticFeedback.lightImpact();
                                                  _handleOmitir();
                                                },
                                          icon: const AppIcon(
                                            icon:
                                                HugeIcons.strokeRoundedCancel01,
                                            size: 18,
                                            color: Color(0xFFFCA5A5),
                                          ),
                                          label: Text(
                                            l10n.alarmActionSkip,
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFFFCA5A5),
                                            ),
                                          ),
                                          style: OutlinedButton.styleFrom(
                                            side: BorderSide(
                                              color: const Color(0xFFF87171)
                                                  .withValues(alpha: 0.32),
                                              width: 1.1,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            backgroundColor:
                                                const Color(0xFFF87171)
                                                    .withValues(alpha: 0.10),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],

                              const Spacer(flex: 1),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
