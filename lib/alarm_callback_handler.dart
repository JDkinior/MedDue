import 'dart:ui';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:intl/intl.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/core/utils.dart';
import 'package:meditime/core/voice_alarm_helper.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/tratamiento_service.dart';
import 'package:meditime/firebase_options.dart';

/// Punto de entrada para la ejecución de alarmas en segundo plano.
///
/// Esta función está marcada con `@pragma('vm:entry-point')`, lo que permite
/// que el sistema operativo Android la ejecute en un "Isolate" (hilo) separado,
/// incluso si la aplicación está completamente cerrada o el dispositivo no tiene internet.
///
/// [id] es el ID único de la alarma de `android_alarm_manager_plus`.
/// [params] es un mapa que contiene toda la información necesaria para procesar
/// la alarma, incluyendo los datos del tratamiento y del usuario. Esto es crucial
/// para permitir el funcionamiento 100% offline y mantener la rejilla de dosis exacta.
@pragma('vm:entry-point')
void alarmCallbackLogic(int id, Map<String, dynamic> params) async {
  // En modo release (producción), silenciar todos los logs en este isolate de fondo para evitar fuga de PII/PHI en Logcat
  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }

  debugPrint("🚨 INICIO alarmCallbackLogic (Offline-First / Zero-Drift) - ID: $id");
  debugPrint("Parámetros recibidos: ${params.keys.toList()}");

  try {
    // Asegura que los plugins estén registrados en el isolate de fondo (Android)
    DartPluginRegistrant.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();

    // 1. Inicializar el servicio de notificaciones de inmediato
    await NotificationService.initializeCore();

    final preferenceService = PreferenceService();
    await preferenceService.reload();

    final savedWorkspaceOwner = (params['workspaceOwnerUid'] as String?) ??
        await preferenceService.getWorkspaceOwnerUid(reload: false);
    FirestoreService.activeWorkspaceOwnerUid =
        (savedWorkspaceOwner != null && savedWorkspaceOwner.isNotEmpty)
            ? savedWorkspaceOwner
            : null;
    final bool isTeamWorkspace =
        (FirestoreService.activeWorkspaceOwnerUid != null) ||
            await preferenceService.getIsMultiUserWorkspace(reload: false);

    // 2. Extraer datos directamente del payload (100% offline)
    final userId = params['userId'] as String?;
    final docId = params['docId'] as String?;
    final doseTimeString = params['doseTime'] as String?;

    // Validaciones críticas
    if (userId == null || docId == null || doseTimeString == null) {
      debugPrint("ERROR: Parámetros críticos son null - userId: $userId, docId: $docId, doseTime: $doseTimeString");
      return;
    }

    final DateTime? parsedDoseTime = DateTime.tryParse(doseTimeString);
    if (parsedDoseTime == null) {
      debugPrint("ERROR: doseTime inválido en alarmCallbackLogic: $doseTimeString");
      return;
    }
    final DateTime rawDoseTime = parsedDoseTime;
    final String? canonicalDoseTimeStr = params['canonicalDoseTime'] as String?;
    final DateTime rawCanonicalTime = canonicalDoseTimeStr != null
        ? (DateTime.tryParse(canonicalDoseTimeStr) ?? rawDoseTime)
        : rawDoseTime;
    final bool isSnooze = params['isSnooze'] as bool? ?? false;
    final bool isMissedCheck = params['isMissedCheck'] as bool? ?? false;
    final int missedDelayMinutes =
        (params['missedDelayMinutes'] as num?)?.toInt() ?? 15;

    // Datos del tratamiento incluidos en el payload
    final nombreMedicamento = params['nombreMedicamento'] ?? 'Medicamento';
    final int rawInterval = (params['intervaloHoras'] as int?) ?? 8;
    final int intervaloHoras = rawInterval > 0 ? rawInterval : 8;
    final pacienteNombre = params['pacienteNombre'] as String?;
    final habitacion = params['habitacion'] as String?;
    final categoria = params['categoria'] as String?;
    final dosisPorToma = params['dosisPorToma'] ?? 1;
    final presentacion = params['presentacion'] as String? ?? 'dosis';
    final String? fechaFinStr = params['fechaFinTratamientoString'] as String?;
    final DateTime? fechaFinTratamiento =
        fechaFinStr != null ? DateTime.tryParse(fechaFinStr) : null;

    // 3. Leer modo de recordatorio (automático, activo o alarma)
    DoseReminderMode reminderMode = DoseReminderMode.automatic;
    try {
      reminderMode = await preferenceService.getReminderMode(reload: false);
    } catch (e) {
      debugPrint("ERROR leyendo preferencias: $e. Usando modo automático como default");
      reminderMode = DoseReminderMode.automatic;
    }

    // 4. Validación de usuario y revocación local (sin requerir internet)
    try {
      final currentUserId = await preferenceService.getCurrentUserId(reload: false);
      final isRevoked = await preferenceService.isTreatmentRevoked(userId, docId, reload: false);
      final int seriesId = (params['prescriptionAlarmId'] as int?) ?? 0;

      if (currentUserId == null || currentUserId != userId || isRevoked) {
        debugPrint(
          "Guard: Bloqueando notificación. currentUserId=$currentUserId, payloadUserId=$userId, revoked=$isRevoked",
        );
        if (seriesId != 0) {
          await NotificationService.cancelTreatmentAlarms(seriesId, docId: docId);
          debugPrint("Guard: Serie de alarmas cancelada para ID: $seriesId");
        }
        return;
      }

      // 4.1 Validación de Modo Cuidador / Modo Animales
      final profileId = params['profileId'] as String?;
      if (profileId != null && profileId.isNotEmpty) {
        bool isAnimal = params['isAnimal'] as bool? ?? await preferenceService.isAnimalProfile(profileId, reload: false);
        final isCaregiverModeActive = await preferenceService.getCaregiverModeActive(reload: false);
        final isAnimalModeActive = await preferenceService.getAnimalModeActive(reload: false);
        final notifyPatientDoses = await preferenceService.getCaregiverNotifyPatientDoses(reload: false);

        bool shouldBlock = false;
        String reason = '';

        if (isAnimal) {
          if (!isAnimalModeActive) {
            shouldBlock = true;
            reason = 'Modo Animales desactivado';
          }
        } else {
          if (!isCaregiverModeActive) {
            shouldBlock = true;
            reason = 'Modo Cuidador desactivado';
          }
        }

        if (!shouldBlock && !notifyPatientDoses) {
          shouldBlock = true;
          reason = 'Notificaciones de pacientes/animales desactivadas';
        }

        if (!shouldBlock && !isAnimalModeActive && !isCaregiverModeActive) {
          shouldBlock = true;
          reason = 'Modo Cuidador y Modo Animales desactivados';
        }

        if (shouldBlock) {
          debugPrint("Guard: Bloqueando alarma de perfil ($profileId, isAnimal=$isAnimal): $reason");
          if (seriesId != 0) {
            await NotificationService.cancelTreatmentAlarms(seriesId, docId: docId);
            debugPrint("Guard: Serie de alarmas cancelada para ID: $seriesId ($reason)");
          }
          return;
        }
      }
    } catch (e) {
      debugPrint("ERROR en guard de usuario/revocado/modo: $e");
    }

    // 4.2 Manejo de teléfono apagado durante varios ciclos:
    // Si la alarma se dispara con horas de retraso (>= 1 intervalo completo) porque el
    // teléfono estuvo apagado, avanzamos sobre la rejilla canónica hasta la última toma vencida
    // del ciclo actual y verificamos que el tratamiento no haya finalizado hace días.
    final now = DateTime.now();
    DateTime effectiveCanonicalTime = DateTime(
      rawCanonicalTime.year,
      rawCanonicalTime.month,
      rawCanonicalTime.day,
      rawCanonicalTime.hour,
      rawCanonicalTime.minute,
    );
    DateTime effectiveDoseTime = rawDoseTime;

    if (!isSnooze &&
        now.difference(effectiveCanonicalTime).inMinutes >= intervaloHoras * 60) {
      while (effectiveCanonicalTime
              .add(Duration(hours: intervaloHoras))
              .isBefore(now) &&
          (fechaFinTratamiento == null ||
              !effectiveCanonicalTime
                  .add(Duration(hours: intervaloHoras))
                  .isAfter(fechaFinTratamiento))) {
        effectiveCanonicalTime = effectiveCanonicalTime.add(
          Duration(hours: intervaloHoras),
        );
      }
      effectiveDoseTime = effectiveCanonicalTime;

      // Si incluso la última dosis del tratamiento quedó atrás por más de un intervalo completo,
      // el tratamiento ya concluyó mientras el dispositivo estaba apagado.
      if (fechaFinTratamiento != null &&
          now.isAfter(fechaFinTratamiento) &&
          now.difference(effectiveCanonicalTime).inMinutes >= intervaloHoras * 60) {
        debugPrint("Tratamiento ya finalizado mientras el dispositivo estuvo apagado. No se dispara alarma obsoleta.");
        return;
      }
    }

    final Map<String, dynamic> effectiveParams = {
      ...params,
      'doseTime': effectiveDoseTime.toIso8601String(),
      'canonicalDoseTime': effectiveCanonicalTime.toIso8601String(),
    };

    // 4.3 Verificar en el registro local si esta dosis ya fue tomada u omitida por adelantado
    final int toleranceMinutes = ((intervaloHoras * 60) ~/ 2).clamp(15, 180);
    try {
      final localStatuses = await preferenceService.getLocalDoseStatuses(userId, docId);
      bool alreadyCompleted = false;
      for (final entry in localStatuses.entries) {
        final dt = DateTime.tryParse(entry.key);
        if (dt != null &&
            (dt.difference(effectiveDoseTime).inMinutes.abs() <= toleranceMinutes ||
                dt.difference(effectiveCanonicalTime).inMinutes.abs() <= toleranceMinutes) &&
            (entry.value == 'tomada' || entry.value == 'omitida')) {
          alreadyCompleted = true;
          break;
        }
      }

      if (alreadyCompleted) {
        debugPrint("Guard: La dosis de las $effectiveDoseTime ya fue registrada como tomada/omitida. Se omite notificación y se asegura la siguiente.");
        if (!isSnooze && !isMissedCheck) {
          await _reprogramarSiguienteDosisOffline(effectiveParams, preferenceService);
        }
        return;
      }
    } catch (e) {
      debugPrint("Aviso verificando estado local previo en alarmCallbackLogic: $e");
    }

    final int notificationId = (params['currentNotificationId'] as int?) ??
        NotificationService.getNotificationIdForDose(docId, effectiveCanonicalTime);

    // Perfil de paciente/cuidador si aplica
    CaregiverProfile? dummyProfile;
    final profileId = params['profileId'] as String?;
    final bool isAnimalParam = params['isAnimal'] as bool? ?? false;
    final bool isExternalUserParam = params['isExternalUser'] as bool? ?? false;
    final bool isExternalHumanPatient = profileId != null &&
        profileId.isNotEmpty &&
        !isAnimalParam &&
        isExternalUserParam;
    if (profileId != null && profileId.isNotEmpty) {
      dummyProfile = CaregiverProfile(
        id: profileId,
        name: params['pacienteNombre'] as String? ?? '',
        relationship: 'dummy',
        colorHex: '#000000',
        isExternalUser: isExternalUserParam,
        linkedUid: params['linkedUid'] as String?,
        isAnimal: isAnimalParam,
      );
    }

    // Construcción de idioma y presentación localizada (disponible tanto para
    // alertas de seguimiento como para la notificación principal).
    final langCode = await preferenceService.getLanguageCode(reload: false);
    final l10n = resolveAppLocalizations(langCode);
    final localizedPresentation =
        AppUtils.localizePresentationWithL10n(l10n, presentacion);

    // 4.4 Si es una verificación de seguimiento ("dosis no marcada por familiar"),
    // comprobamos tanto local como en Firestore (si está online) antes de alertar al cuidador.
    if (isMissedCheck) {
      final stillEnabled = await preferenceService.getCaregiverAlertOnMissedDose(reload: true);
      if (!stillEnabled) {
        debugPrint("Guard: alertOnMissedDose desactivado. Se omite alerta de seguimiento.");
        return;
      }
      bool resolvedRemotely = false;
      if (dummyProfile != null) {
        try {
          if (Firebase.apps.isEmpty) {
            await Firebase.initializeApp(
              options: DefaultFirebaseOptions.currentPlatform,
            ).timeout(const Duration(seconds: 2));
          }
          final fs = FirestoreService();
          final docRef = fs.getMedicamentoDocRef(userId, docId, dummyProfile);
          DocumentSnapshot snap;
          try {
            snap = await docRef
                .get(const GetOptions(source: Source.server))
                .timeout(const Duration(milliseconds: 1500));
          } catch (_) {
            snap = await docRef.get().timeout(const Duration(milliseconds: 1500));
          }
          if (snap.exists && snap.data() != null) {
            final tratamiento = Tratamiento.fromFirestore(
              snap as DocumentSnapshot<Map<String, dynamic>>,
            );
            for (final entry in tratamiento.doseStatus.entries) {
              final dt = DateTime.tryParse(entry.key);
              if (dt != null &&
                  (dt.difference(effectiveDoseTime).inMinutes.abs() <=
                          toleranceMinutes ||
                      dt.difference(effectiveCanonicalTime).inMinutes.abs() <=
                          toleranceMinutes) &&
                  (entry.value == DoseStatus.tomada ||
                      entry.value == DoseStatus.omitida)) {
                resolvedRemotely = true;
                break;
              }
            }
          }
        } catch (e) {
          debugPrint("Aviso verificando estado remoto en seguimiento: $e");
        }
      }

      if (resolvedRemotely) {
        debugPrint(
          "Guard: Dosis de $pacienteNombre ya fue marcada remotamente. No se envía alerta de seguimiento.",
        );
        return;
      }

      final horaFormateada = DateFormat('HH:mm').format(effectiveDoseTime);
      final nombreDisplay =
          (pacienteNombre != null && pacienteNombre.isNotEmpty)
              ? pacienteNombre
              : (isAnimalParam
                  ? l10n.notifMissedDefaultPet
                  : l10n.notifMissedDefaultFamily);
      final followUpId = (notificationId ^ 0x4D495353) & 0x7FFFFFFF;
      final followUpTitle = isAnimalParam
          ? l10n.notifMissedAnimalTitle(nombreDisplay)
          : l10n.notifMissedHumanTitle(nombreDisplay);
      final followUpBody = isAnimalParam
          ? l10n.notifMissedAnimalBody(
              missedDelayMinutes,
              horaFormateada,
              nombreMedicamento,
              '$dosisPorToma',
              localizedPresentation,
            )
          : l10n.notifMissedHumanBody(
              missedDelayMinutes,
              horaFormateada,
              nombreMedicamento,
              '$dosisPorToma',
              localizedPresentation,
            );

      await NotificationService.showActiveNotification(
        id: followUpId,
        title: followUpTitle,
        body: followUpBody,
        payload:
            'active_notification|$userId|$docId|${effectiveDoseTime.toIso8601String()}|${profileId ?? ""}',
      );
      debugPrint("🔔 Notificación de seguimiento enviada al cuidador (ID: $followUpId)");
      return;
    }

    // Construcción de textos de notificación (respetando idioma, privacidad e includeLocation)
    final includeLocation = isAnimalParam
        ? await preferenceService.getAnimalIncludeLocation(reload: false)
        : await preferenceService.getCaregiverIncludeLocation(reload: false);
    final hideOnLockScreen =
        await preferenceService.getHideMedicineNameOnLockScreen(reload: false);

    String notificationTitle = hideOnLockScreen
        ? l10n.privacyHiddenMedTitle
        : l10n.alarmNotificationTitle(nombreMedicamento);
    String notificationBody = hideOnLockScreen
        ? l10n.privacyHiddenMedBody
        : l10n.alarmNotificationBodySelf;

    if (!hideOnLockScreen && pacienteNombre != null && pacienteNombre.isNotEmpty) {
      notificationTitle =
          l10n.alarmNotificationTitlePatient(nombreMedicamento, pacienteNombre);

      String body =
          l10n.alarmNotificationBodyDose('$dosisPorToma', localizedPresentation);

      if (includeLocation) {
        if (habitacion != null && habitacion.isNotEmpty) {
          final locLabel = isAnimalParam
              ? l10n.alarmLocationBox(habitacion)
              : l10n.alarmLocationRoom(habitacion);
          if (categoria != null && categoria.isNotEmpty) {
            body += ' $locLabel ($categoria).';
          } else {
            body += ' $locLabel.';
          }
        } else if (categoria != null && categoria.isNotEmpty) {
          body += ' ${l10n.alarmLocationCategory(categoria)}.';
        }
      }

      notificationBody = body;
    }

    // 5. DISPARAR NOTIFICACIÓN Y ALARMA DE FORMA INMEDIATA (CRÍTICO: ANTES DE CUALQUIER RED)
    final cleanMedName = nombreMedicamento.replaceAll('|', '-');
    final encodedMedName = Uri.encodeComponent(cleanMedName);
    final cleanPres = presentacion.replaceAll('|', '-');
    final cleanPacName = (pacienteNombre ?? "").replaceAll('|', '-');
    final cleanHab = (habitacion ?? "").replaceAll('|', '-');
    final activePayload =
        'active_notification|$userId|$docId|${effectiveDoseTime.toIso8601String()}|${profileId ?? ""}|$encodedMedName';

    if (reminderMode == DoseReminderMode.alarm) {
      debugPrint("🚨 Modo Alarma disparándose de inmediato para: $nombreMedicamento");

      final alarmPayload =
          'alarm_mode|$userId|$docId|${effectiveDoseTime.toIso8601String()}|$cleanMedName|$dosisPorToma|$cleanPres|$cleanPacName|$cleanHab|$notificationId|${profileId ?? ""}';

      try {
        await NotificationService.showAlarmModeNotification(
          id: notificationId,
          title: notificationTitle,
          body: notificationBody,
          payload: alarmPayload,
        );
      } catch (notifErr) {
        debugPrint("Fallo canal Modo Alarma ($notifErr); usando fallback simple.");
        await NotificationService.showSimpleNotification(
          id: notificationId,
          title: notificationTitle,
          body: notificationBody,
          payload: alarmPayload,
        );
      }
    } else if (reminderMode == DoseReminderMode.active) {
      debugPrint("🔔 Modo Activo disparándose de inmediato para: $nombreMedicamento");

      try {
        await NotificationService.showActiveNotification(
          id: notificationId,
          title: notificationTitle,
          body: notificationBody,
          payload: activePayload,
        );
      } catch (notifErr) {
        debugPrint("Fallo canal Modo Activo ($notifErr); usando fallback simple.");
        await NotificationService.showSimpleNotification(
          id: notificationId,
          title: notificationTitle,
          body: notificationBody,
          payload: activePayload,
        );
      }
    } else {
      debugPrint("✅ Modo Automático detectado para: $nombreMedicamento");

      await NotificationService.showSimpleNotification(
        id: notificationId,
        title: notificationTitle,
        body: hideOnLockScreen
            ? l10n.privacyHiddenMedBody
            : (pacienteNombre != null && pacienteNombre.isNotEmpty
                ? notificationBody
                : l10n.alarmNotificationBodyAuto('$intervaloHoras')),
        payload: activePayload,
      );
    }

    // Reproducir voz en segundo plano cuando la alarma se muestra como banner flotante
    if (reminderMode == DoseReminderMode.alarm ||
        reminderMode == DoseReminderMode.active) {
      try {
        final voiceEnabled =
            await preferenceService.getVoiceAlarmEnabled(reload: false);
        final speakOnBanner =
            await preferenceService.getVoiceAlarmSpeakOnBanner(reload: false);
        if (voiceEnabled && speakOnBanner) {
          final includeName = await preferenceService
              .getVoiceAlarmIncludePatientName(reload: false);
          final includeDose =
              await preferenceService.getVoiceAlarmIncludeDose(reload: false);
          final includeLocation = await preferenceService
              .getVoiceAlarmIncludeLocation(reload: false);
          final repeatEnabled =
              await preferenceService.getVoiceAlarmRepeat(reload: false);
          final repeatIntervalSec = await preferenceService
              .getVoiceAlarmRepeatIntervalSeconds(reload: false);
          final langCode = await preferenceService.getLanguageCode(reload: false);
          final resolvedLang = langCode == 'system'
              ? PlatformDispatcher.instance.locale.languageCode
              : langCode;
          final bool isAnimalBg = params['isAnimal'] as bool? ?? false;
          final bool isCaregiverPatient =
              pacienteNombre != null && pacienteNombre.trim().isNotEmpty;
          final String? personName = (includeName && isCaregiverPatient)
              ? pacienteNombre.trim()
              : null;
          final String? doseText = includeDose
              ? '$dosisPorToma ${AppUtils.localizePresentationWithL10n(l10n, presentacion)}'
              : null;

          final phrase = buildVoiceAlarmPhrase(
            langCode: resolvedLang,
            medicationName: nombreMedicamento,
            doseText: doseText,
            personName: personName,
            location: habitacion,
            isCaregiverPatient: isCaregiverPatient,
            isAnimal: isAnimalBg,
            hideMedName: hideOnLockScreen,
            includeLocation: includeLocation,
          );

          final alarmVoiceName =
              await preferenceService.getVoiceAlarmVoiceName(reload: false);
          final alarmVoiceLocale =
              await preferenceService.getVoiceAlarmVoiceLocale(reload: false);
          final midiVoiceName =
              await preferenceService.getMidiVoiceName(reload: false);
          final midiVoiceLocale =
              await preferenceService.getMidiVoiceLocale(reload: false);
          final midiVoiceSpeed =
              await preferenceService.getMidiVoiceSpeed(reload: false);
          final startEpoch = DateTime.now().millisecondsSinceEpoch;
          final maxRepeats = repeatEnabled ? 4 : 1;
          final tts = FlutterTts();
          try {
            await configureAlarmTts(
              tts,
              langCode: resolvedLang,
              voiceName: alarmVoiceName ?? midiVoiceName,
              voiceLocale: alarmVoiceLocale ?? midiVoiceLocale,
              speedMultiplier: midiVoiceSpeed,
            );
            for (int attempt = 0; attempt < maxRepeats; attempt++) {
              final stopEpoch =
                  await preferenceService.getVoiceAlarmStopEpoch(reload: true);
              if (stopEpoch >= startEpoch) break;
              await tts.speak(phrase);
              if (attempt + 1 < maxRepeats) {
                await Future<void>.delayed(
                  Duration(seconds: repeatIntervalSec),
                );
              }
            }
          } finally {
            try {
              await tts.stop();
            } catch (_) {}
          }
        }
      } catch (e) {
        debugPrint("Advertencia reproduciendo voz en banner: $e");
      }
    }

    // Nunca auto-marcar como tomada la dosis de un paciente externo vinculado
    // o de un perfil compartido en un espacio de trabajo multiusuario (familia/clínica/vet).
    final bool isManagedProfile = profileId != null && profileId.isNotEmpty;
    final bool deferRemoteAutoComplete =
        isExternalHumanPatient || (isManagedProfile && isTeamWorkspace);
    final statusToUpdate = (reminderMode == DoseReminderMode.automatic &&
            !deferRemoteAutoComplete)
        ? DoseStatus.tomada
        : DoseStatus.notificada;

    // 5.1 Guardar estado inmediatamente en almacenamiento local (<5ms, 100% offline)
    await preferenceService.saveLocalDoseStatus(
      userId: userId,
      docId: docId,
      doseTime: effectiveDoseTime,
      status: statusToUpdate.value,
      profileId: profileId,
      queueForSync: !deferRemoteAutoComplete,
      preventOverwriteCompleted: statusToUpdate == DoseStatus.notificada,
      toleranceMinutes: toleranceMinutes,
    );

    // 5.15 CRÍTICO (Deep Doze): Reprogramar de inmediato la siguiente dosis en modo offline
    // ANTES de cualquier llamada de red a Firebase/Firestore. Si Android suspende el isolate
    // tras ~10s de ventana Doze durante un timeout de red, la cadena de dosis NO se rompe.
    if (!isSnooze && !isMissedCheck) {
      await _reprogramarSiguienteDosisOffline(effectiveParams, preferenceService);
    }

    // 5.2 Programar verificación de seguimiento para el cuidador/equipo si la dosis
    // de un familiar, paciente o mascota no es marcada después del tiempo configurado.
    if (isManagedProfile &&
        !isMissedCheck &&
        !isSnooze &&
        (deferRemoteAutoComplete || reminderMode != DoseReminderMode.automatic)) {
      try {
        final shouldAlertMissed =
            await preferenceService.getCaregiverAlertOnMissedDose(reload: false);
        if (shouldAlertMissed) {
          final delayMins =
              await preferenceService.getCaregiverMissedDoseDelay(reload: false);
          final candidateTime =
              effectiveDoseTime.add(Duration(minutes: delayMins));
          final followUpTime = candidateTime.isAfter(DateTime.now())
              ? candidateTime
              : DateTime.now().add(Duration(minutes: delayMins));
          final int missedCheckAlarmId =
              (notificationId ^ 0x4D495353) & 0x7FFFFFFF;
          final missedParams = <String, dynamic>{
            ...effectiveParams,
            'isMissedCheck': true,
            'missedDelayMinutes': delayMins,
            'isSnooze': false,
          };
          await NotificationService.scheduleAlarmResilient(
            scheduleTime: followUpTime,
            alarmId: missedCheckAlarmId,
            params: missedParams,
            rescheduleOnReboot: true,
            fallbackTitle: l10n.notifMissedFallbackTitle(nombreMedicamento),
            fallbackBody: l10n.notifMissedFallbackBody,
            fallbackPayload:
                'active_notification|$userId|$docId|${effectiveDoseTime.toIso8601String()}|$profileId',
          );
          debugPrint(
            "⏰ Seguimiento de dosis no marcada programado para $followUpTime (ID: $missedCheckAlarmId)",
          );
        }
      } catch (e) {
        debugPrint("Aviso programando seguimiento de dosis no marcada: $e");
      }
    }

    // 6. SINCRONIZACIÓN ASÍNCRONA CON FIREBASE (NO BLOQUEANTE, CON TIMEOUT CORTO)
    // Si tiene éxito, actualiza Firestore y refina la alarma ya programada en el paso 5.15.
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        ).timeout(const Duration(seconds: 2));
      }

      final firestoreService = FirestoreService();

      if (!deferRemoteAutoComplete) {
        await firestoreService
            .updateDoseStatus(
              userId,
              docId,
              effectiveDoseTime,
              statusToUpdate,
              dummyProfile,
            )
            .timeout(const Duration(seconds: 2));

        debugPrint("Estado sincronizado en Firestore: $statusToUpdate");
      } else {
        debugPrint(
          "Omitiendo escritura automática en Firestore para perfil vinculado/compartido.",
        );
      }

      if (!isSnooze) {
        await _reprogramarSiguienteDosis(
          effectiveParams,
          userId,
          firestoreService,
          dummyProfile,
          effectiveCanonicalTime,
          preferenceService,
        );
      }
    } catch (syncError) {
      debugPrint("Sincronización en segundo plano omitida o en cola offline (la alarma offline ya está programada): $syncError");
    }

    debugPrint("FIN alarmCallbackLogic - ID: $id - SUCCESS");
  } catch (e) {
    debugPrint("ERROR CRÍTICO en alarmCallbackLogic: $e");

    // FALLBACK DE EMERGENCIA: Mostrar notificación básica y asegurar siguiente alarma
    try {
      String emergencyLang = 'system';
      try {
        emergencyLang =
            await PreferenceService().getLanguageCode(reload: false);
      } catch (_) {}
      final emergencyL10n = resolveAppLocalizations(emergencyLang);
      final notificationId = (params['currentNotificationId'] as int?) ?? Random().nextInt(100000);
      final nombreMedicamento = (params['nombreMedicamento'] as String?) ??
          emergencyL10n.notifFallbackMedName;

      await NotificationService.showSimpleNotification(
        id: notificationId,
        title: emergencyL10n.alarmNotificationTitle(nombreMedicamento),
        body: emergencyL10n.notifEmergencyBody,
      );
      await _reprogramarSiguienteDosisOffline(params, PreferenceService());
      debugPrint("Notificación de emergencia mostrada y siguiente alarma asegurada");
    } catch (emergencyError) {
      debugPrint("ERROR CRÍTICO mostrando notificación de emergencia: $emergencyError");
    }
  }
}

/// Reprograma la siguiente dosis utilizando datos de Firestore (o su caché local),
/// garantizando que el cálculo parta estrictamente después de la ranura canónica actual.
Future<void> _reprogramarSiguienteDosis(
  Map<String, dynamic> params,
  String userId,
  FirestoreService firestoreService,
  CaregiverProfile? dummyProfile,
  DateTime currentCanonicalTime,
  PreferenceService preferenceService,
) async {
  try {
    final docId = params['docId'] as String?;
    if (docId == null) {
      await _reprogramarSiguienteDosisOffline(params, preferenceService);
      return;
    }
    final docRef = firestoreService.getMedicamentoDocRef(userId, docId, dummyProfile);
    DocumentSnapshot doc;
    try {
      doc = await docRef.get().timeout(const Duration(seconds: 2));
    } catch (_) {
      doc = await docRef.get(const GetOptions(source: Source.cache));
    }
    if (doc.exists) {
      final tratamiento = Tratamiento.fromFirestore(doc as DocumentSnapshot<Map<String, dynamic>>);
      final now = DateTime.now();
      // Garantizar que si Android disparó la alarma unos milisegundos antes de currentCanonicalTime,
      // la búsqueda de la siguiente dosis sea estrictamente posterior a currentCanonicalTime.
      final referenceTime = now.isAfter(currentCanonicalTime) ? now : currentCanonicalTime;
      await NotificationService.rescheduleNextPendingDose(
        tratamiento,
        userId,
        dummyProfile,
        referenceTime,
      );
      debugPrint("Siguiente dosis reprogramada con datos de Firestore/caché");
    } else {
      await _reprogramarSiguienteDosisOffline(params, preferenceService);
    }
  } catch (e) {
    debugPrint("ERROR reprogramando con Firebase: $e");
    await _reprogramarSiguienteDosisOffline(params, preferenceService);
  }
}

/// Reprograma la siguiente dosis utilizando únicamente los datos pasados en [params] y el registro local,
/// manteniendo las tomas futuras estrictamente ancladas a la rejilla canónica (`horaPrimeraDosis + k * intervalo`).
Future<void> _reprogramarSiguienteDosisOffline(
  Map<String, dynamic> params,
  PreferenceService preferenceService,
) async {
  try {
    final doseTimeString = params['doseTime'] as String?;
    if (doseTimeString == null) {
      debugPrint("ERROR: doseTime es null en _reprogramarSiguienteDosisOffline");
      return;
    }

    final parsedDoseTime = DateTime.tryParse(doseTimeString);
    if (parsedDoseTime == null) {
      debugPrint("ERROR: doseTime inválido en _reprogramarSiguienteDosisOffline: $doseTimeString");
      return;
    }
    final doseTime = parsedDoseTime;
    final canonicalDoseTimeStr = params['canonicalDoseTime'] as String?;
    final canonicalDoseTime =
        canonicalDoseTimeStr != null ? DateTime.tryParse(canonicalDoseTimeStr) : null;
    final fechaInicioStr = params['fechaInicioTratamientoString'] as String?;
    final fechaInicio =
        fechaInicioStr != null ? DateTime.tryParse(fechaInicioStr) : null;
    final int? horaHour = params['horaPrimeraDosisHour'] as int?;
    final int? horaMinute = params['horaPrimeraDosisMinute'] as int?;
    final rawInterval = (params['intervaloHoras'] as int?) ?? 8;
    final intervaloHoras = rawInterval > 0 ? rawInterval : 8;
    final fechaFinTratamientoString = params['fechaFinTratamientoString'] as String?;
    final prescriptionAlarmId = (params['prescriptionAlarmId'] as int?) ?? 0;
    final userId = params['userId'] as String?;
    final docId = params['docId'] as String?;

    if (fechaFinTratamientoString == null || prescriptionAlarmId == 0) {
      debugPrint("Datos insuficientes para reprogramación offline - fechaFin: $fechaFinTratamientoString, alarmId: $prescriptionAlarmId");
      return;
    }

    final fechaFinTratamiento = DateTime.tryParse(fechaFinTratamientoString);
    if (fechaFinTratamiento == null) {
      debugPrint("ERROR: fechaFinTratamiento inválida en _reprogramarSiguienteDosisOffline: $fechaFinTratamientoString");
      return;
    }

    Map<String, DoseStatus>? localStatuses;
    if (userId != null && docId != null) {
      final rawLocal = await preferenceService.getLocalDoseStatuses(userId, docId);
      if (rawLocal.isNotEmpty) {
        localStatuses = rawLocal.map(
          (k, v) => MapEntry(k, DoseStatus.fromString(v)),
        );
      }
    }

    final DateTime? siguienteDosis = TratamientoService.computeNextCanonicalDoseOffline(
      doseTime: doseTime,
      canonicalDoseTime: canonicalDoseTime,
      fechaInicioTratamiento: fechaInicio,
      horaPrimeraDosisHour: horaHour,
      horaPrimeraDosisMinute: horaMinute,
      intervaloHoras: intervaloHoras,
      fechaFinTratamiento: fechaFinTratamiento,
      referenceNow: DateTime.now(),
      localDoseStatuses: localStatuses,
    );

    if (siguienteDosis != null) {
      final nextNotifId = docId != null
          ? NotificationService.getNotificationIdForDose(docId, siguienteDosis)
          : Random().nextInt(100000);
      final nextParams = <String, dynamic>{
        ...params,
        'doseTime': siguienteDosis.toIso8601String(),
        'canonicalDoseTime': siguienteDosis.toIso8601String(),
        'currentNotificationId': nextNotifId,
        'isSnooze': false,
        'isMissedCheck': false,
      }..remove('missedDelayMinutes');
      await NotificationService.scheduleOfflineAlarm(
        scheduleTime: siguienteDosis,
        alarmId: prescriptionAlarmId,
        params: nextParams,
      );
      debugPrint("Siguiente dosis reprogramada offline en rejilla exacta para: $siguienteDosis");
    } else {
      debugPrint("Tratamiento completado, no se reprograma más de forma offline");
    }
  } catch (e) {
    debugPrint("ERROR en reprogramación offline: $e");
  }
}
