import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/system_settings_service.dart';
import 'package:meditime/services/alarm_sound_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/core/utils.dart';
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
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;

  Timer? _clockTimer;
  DateTime _now = DateTime.now();
  int _snoozeMinutes = 10;
  bool _hideMedName = false;
  bool _revealMedName = false;
  bool _includeLocation = true;
  bool _isProcessing = false;
  bool _actionCompleted = false;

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
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 0.25, end: 0.65).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  Future<void> _loadAlarmPreferences() async {
    try {
      final prefs = PreferenceService();
      final mins = await prefs.getSnoozeDuration();
      final hideName = await prefs.getHideMedicineNameOnLockScreen(reload: false);
      final includeLoc = widget.isAnimal
          ? await prefs.getAnimalIncludeLocation(reload: false)
          : await prefs.getCaregiverIncludeLocation(reload: false);
      if (mounted) {
        setState(() {
          _snoozeMinutes = mins;
          _hideMedName = hideName;
          _includeLocation = includeLoc;
        });
      }
    } catch (_) {}
  }

  @override
  void dispose() {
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
    super.dispose();
  }

  Future<void> _stopAlarmAndExit(Future<void> Function() onDone) async {
    if (_isProcessing) return;
    setState(() {
      _isProcessing = true;
    });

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

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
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
        backgroundColor: const Color(0xFF090D16),
        body: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.3),
              radius: 1.2,
              colors: [
                Color(0xFF132042),
                Color(0xFF090D16),
                Color(0xFF05070B),
              ],
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - 32).clamp(0.0, double.infinity),
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                children: [
                  // Encabezado superior
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppTheme.primaryColor.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const AppIcon(
icon: HugeIcons.strokeRoundedAlarmClockCheck,
color: Color(0xFF60A5FA),
size: 16,
),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                widget.isTest
                                    ? l10n.alarmRingingTestBadge
                                    : l10n.alarmRingingBadge,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Color(0xFF93C5FD),
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const Spacer(flex: 1),

                  // Reloj digital grande
                  Column(
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              formattedTime,
                              style: const TextStyle(
                                fontSize: 68,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: -2,
                                height: 1.0,
                              ),
                            ),
                            const SizedBox(width: 8),
                          Text(
                            formattedPeriod,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF93C5FD),
                            ),
                          ),
                        ],
                      ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        formattedDate[0].toUpperCase() +
                            formattedDate.substring(1),
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withValues(alpha: 0.65),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(flex: 2),

                  // Avatar pulsante con ondas de sonido
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      return Stack(
                        alignment: Alignment.center,
                        children: [
                          // Onda exterior
                          Container(
                            width: 170 * _pulseAnimation.value,
                            height: 170 * _pulseAnimation.value,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.primaryColor.withValues(alpha: 
                                (1.0 - _glowAnimation.value) * 0.15,
                              ),
                            ),
                          ),
                          // Onda interior
                          Container(
                            width: 140 * _pulseAnimation.value,
                            height: 140 * _pulseAnimation.value,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.primaryColor.withValues(alpha: 
                                (1.0 - _glowAnimation.value) * 0.28,
                              ),
                            ),
                          ),
                          // Círculo central con icono
                          Container(
                            width: 104,
                            height: 104,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF2563EB),
                                  Color(0xFF004AC6),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF2563EB).withValues(alpha: 
                                    _glowAnimation.value,
                                  ),
                                  blurRadius: 30,
                                  spreadRadius: 6,
                                ),
                              ],
                            ),
                            child: const Center(
                              child: AppIcon(
icon: HugeIcons.strokeRoundedMedicine02,
size: 52,
color: Colors.white,
),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const Spacer(flex: 2),

                  // Tarjeta informativa del medicamento
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.07),
                      borderRadius: BorderRadius.circular(24),
                      border: AppTheme.showCardBorderOf(context)
                          ? Border.all(
                              color: Colors.white.withValues(alpha: 0.45),
                              width: 1.2,
                            )
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          showMasked
                              ? l10n.privacyHiddenMedTitle
                              : widget.nombreMedicamento,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.2,
                          ),
                        ),
                        if (_hideMedName) ...[
                          const SizedBox(height: 6),
                          TextButton.icon(
                            onPressed: () {
                              setState(() => _revealMedName = !_revealMedName);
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
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2563EB).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              l10n.alarmDoseBadge(
                                '${widget.dosisPorToma}',
                                AppUtils.localizePresentation(
                                  context,
                                  widget.presentacion,
                                ),
                              ),
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF93C5FD),
                              ),
                            ),
                          ),
                        ],
                        if (hasPatient && !showMasked) ...[
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.06),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AppIcon(
                                  icon: widget.isAnimal
                                      ? HugeIcons.strokeRoundedPawPrint
                                      : HugeIcons.strokeRoundedUser,
                                  size: 14,
                                  color: const Color(0xFFCBD5E1),
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    '${widget.pacienteNombre}${(_includeLocation && widget.habitacion != null && widget.habitacion!.isNotEmpty) ? ' • ${widget.isAnimal ? l10n.alarmLocationBoxShort(widget.habitacion!) : l10n.alarmLocationRoomShort(widget.habitacion!)}' : ''}',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFFCBD5E1),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const Spacer(flex: 2),

                  // Botones de acción táctil
                  if (_actionCompleted)
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          const AppIcon(
                            icon: HugeIcons.strokeRoundedCheckmarkCircle02,
                            color: Color(0xFF10B981),
                            size: 48,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppLocalizations.of(context)?.alarmDoseRecorded ??
                                '¡Dosis registrada!',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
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
                        minHeight: AppTheme.largeButtonsOf(context) ? 64 : 58,
                      ),
                      child: ElevatedButton.icon(
                        onPressed: _isProcessing ? null : _handleTomar,
                        icon: const AppIcon(
                          icon: HugeIcons.strokeRoundedCheckmarkCircle01,
                          size: 24,
                          color: Colors.white,
                        ),
                        label: Text(
                          l10n.alarmActionTake,
                          style: TextStyle(
                            fontSize: AppTheme.largeButtonsOf(context) ? 18 : 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.4,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          foregroundColor: Colors.white,
                          elevation: 6,
                          shadowColor: const Color(0xFF10B981).withValues(alpha: 0.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Fila de botones secundarios: APLAZAR y OMITIR
                    Row(
                      children: [
                        Expanded(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: AppTheme.largeButtonsOf(context) ? 56 : 48,
                            ),
                            child: OutlinedButton.icon(
                              onPressed: _isProcessing ? null : _handleAplazar,
                              icon: const AppIcon(
                                icon: HugeIcons.strokeRoundedNotificationSnooze01,
                                size: 18,
                                color: Color(0xFFFBBF24),
                              ),
                              label: Text(
                                l10n.alarmActionSnooze('$_snoozeMinutes'),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFFBBF24),
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color:
                                      const Color(0xFFFBBF24).withValues(alpha: 0.4),
                                  width: 1.2,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                backgroundColor:
                                    const Color(0xFFFBBF24).withValues(alpha: 0.08),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: AppTheme.largeButtonsOf(context) ? 56 : 48,
                            ),
                            child: OutlinedButton.icon(
                              onPressed: _isProcessing ? null : _handleOmitir,
                              icon: const AppIcon(
                                icon: HugeIcons.strokeRoundedCancel01,
                                size: 18,
                                color: Color(0xFFF87171),
                              ),
                              label: Text(
                                l10n.alarmActionSkip,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFF87171),
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color:
                                      const Color(0xFFF87171).withValues(alpha: 0.4),
                                  width: 1.2,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                backgroundColor:
                                    const Color(0xFFF87171).withValues(alpha: 0.08),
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
    );
  }
}
