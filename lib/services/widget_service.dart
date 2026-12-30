// lib/services/widget_service.dart
import 'dart:convert';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/core/utils.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:meditime/firebase_options.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/screens/chat/chat_bot_screen.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/tratamiento_service.dart';

/// Callback estático invocado en segundo plano cuando el usuario interactúa
/// con los botones del Widget de Android ("Tomar", "Aplazar", "Omitir").
@pragma('vm:entry-point')
Future<void> homeWidgetBackgroundCallback(Uri? uri) async {
  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }
  if (uri == null) return;
  debugPrint('🤖 HomeWidget Callback recibido: $uri');

  final uriStr = uri.toString();
  String? docId = uri.queryParameters['docId'];
  String? doseTimeStr = uri.queryParameters['doseTime'];

  if (docId == null && uriStr.contains('docId=')) {
    final regExp = RegExp(r'docId=([^&]+)');
    final match = regExp.firstMatch(uriStr);
    docId = match?.group(1);
  }

  if (doseTimeStr == null && uriStr.contains('doseTime=')) {
    final regExp = RegExp(r'doseTime=([^&]+)');
    final match = regExp.firstMatch(uriStr);
    doseTimeStr = match?.group(1);
  }

  if (docId != null && doseTimeStr != null) {
    try {
      WidgetsFlutterBinding.ensureInitialized();
      DartPluginRegistrant.ensureInitialized();
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
      await NotificationService.initializeCore();
      await NotificationService.stopAlarmSound();

      final prefs = PreferenceService();
      final userId = await prefs.getCurrentUserId();
      if (userId == null || userId.isEmpty) return;

      final doseTime = DateTime.parse(Uri.decodeComponent(doseTimeStr));

      if (Firebase.apps.isEmpty) {
        try {
          await Firebase.initializeApp(
            options: DefaultFirebaseOptions.currentPlatform,
          ).timeout(const Duration(seconds: 2));
        } catch (_) {}
      }

      final firestoreService = FirestoreService();
      final langCode = await prefs.getLanguageCode();
      final l10n = resolveAppLocalizations(langCode);
      final resolved = await firestoreService.resolveMedicamentoWithProfile(
        userId,
        docId,
      );
      final profile = resolved?.profile;

      if (uriStr.contains('take_dose')) {
        await NotificationService.cancelSnoozeForTreatment(
          docId: docId,
          doseTime: doseTime,
        );
        await firestoreService.updateDoseStatus(
          userId,
          docId,
          doseTime,
          DoseStatus.tomada,
          profile,
        );
        final docRef = resolved?.docRef ??
            firestoreService.getMedicamentoDocRef(userId, docId, profile);
        try {
          final snap = await docRef.get(const GetOptions(source: Source.cache));
          if (snap.exists) {
            final t = Tratamiento.fromFirestore(
              snap as DocumentSnapshot<Map<String, dynamic>>,
            );
            await NotificationService.rescheduleNextPendingDose(
              t,
              userId,
              profile,
            );
          }
        } catch (_) {}
        await NotificationService.showSimpleNotification(
          id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
          title: l10n.widgetDoseTakenTitle,
          body: l10n.widgetDoseTakenBody,
        );
      } else if (uriStr.contains('postpone_dose')) {
        await firestoreService.updateDoseStatus(
          userId,
          docId,
          doseTime,
          DoseStatus.aplazada,
          profile,
        );
        final snoozeMinutes = await prefs.getSnoozeDuration();
        final payload =
            'active_notification|$userId|$docId|${doseTime.toIso8601String()}|${profile?.id ?? ""}';
        await NotificationService.snoozeNotification(
          NotificationService.getNotificationIdForDose(docId, doseTime),
          payload,
          doseTime,
          snoozeMinutes,
        );
        await NotificationService.showSimpleNotification(
          id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
          title: l10n.widgetDoseSnoozedTitle,
          body: l10n.widgetDoseSnoozedBody('$snoozeMinutes'),
        );
      } else if (uriStr.contains('skip_dose')) {
        await NotificationService.cancelSnoozeForTreatment(
          docId: docId,
          doseTime: doseTime,
        );
        await firestoreService.updateDoseStatus(
          userId,
          docId,
          doseTime,
          DoseStatus.omitida,
          profile,
        );
        final docRef = resolved?.docRef ??
            firestoreService.getMedicamentoDocRef(userId, docId, profile);
        try {
          final snap = await docRef.get(const GetOptions(source: Source.cache));
          if (snap.exists) {
            final t = Tratamiento.fromFirestore(
              snap as DocumentSnapshot<Map<String, dynamic>>,
            );
            await NotificationService.rescheduleNextPendingDose(
              t,
              userId,
              profile,
            );
          }
        } catch (_) {}
        await NotificationService.showSimpleNotification(
          id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
          title: l10n.widgetDoseSkippedTitle,
          body: l10n.widgetDoseSkippedBody,
        );
      }

      await WidgetService.updateWidgetData(userId: userId);
    } catch (e) {
      debugPrint('Error en callback de segundo plano de HomeWidget: $e');
    }
  }
}

/// Servicio encargado de la comunicación entre MediTime y los Widgets nativos de Android.
class WidgetService {
  static const String androidDoseWidget = 'MediTimeDoseWidgetProvider';
  static const String androidQuickWidget = 'MediTimeQuickWidgetProvider';
  static const String androidMiniWidget = 'MediTimeMiniWidgetProvider';
  static const String androidMidiWidget = 'MediTimeMidiWidgetProvider';

  /// Registra los callbacks de interactividad en segundo plano con HomeWidget.
  static Future<void> initialize() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await HomeWidget.registerInteractivityCallback(
        homeWidgetBackgroundCallback,
      );
    } catch (e) {
      debugPrint('Error al registrar callback de HomeWidget: $e');
    }
  }

  /// Limpia la información del Widget al cerrar sesión o eliminar la cuenta para evitar fuga de datos médicos.
  static Future<void> clearWidgetData() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      final langCode = await PreferenceService().getLanguageCode();
      final l10n = resolveAppLocalizations(langCode);
      await HomeWidget.saveWidgetData<String>(
        'next_dose_med_name',
        l10n.widgetAllCaughtUp,
      );
      await HomeWidget.saveWidgetData<String>('next_dose_time', '--:--');
      await HomeWidget.saveWidgetData<String>(
        'next_dose_detail',
        l10n.widgetLoginToSeeDoses,
      );
      await HomeWidget.saveWidgetData<String>('next_dose_doc_id', '');
      await HomeWidget.saveWidgetData<String>('next_dose_iso_time', '');
      await HomeWidget.saveWidgetData<String>('next_dose_presentation', '');
      await HomeWidget.saveWidgetData<String>(
        'widget_summary',
        l10n.widgetTodaySummary('0', '0'),
      );
      await HomeWidget.saveWidgetData<String>(
        'widget_short_count',
        l10n.widgetTodayShort('0', '0'),
      );
      await HomeWidget.saveWidgetData<String>(
        'widget_mini_count',
        '0/0',
      );
      await HomeWidget.saveWidgetData<String>('pending_doses_json', '[]');
      await HomeWidget.updateWidget(androidName: androidDoseWidget);
      await HomeWidget.updateWidget(androidName: androidQuickWidget);
      await HomeWidget.updateWidget(androidName: androidMiniWidget);
      await HomeWidget.updateWidget(androidName: androidMidiWidget);
    } catch (e) {
      debugPrint('Error limpiando datos de HomeWidget: $e');
    }
  }

  /// Recalcula y envía la información actualizada de las dosis del día a los Widgets nativos.
  static Future<void> updateWidgetData({
    String? userId,
    List<Tratamiento>? tratamientos,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      final prefService = PreferenceService();
      final activeUserId =
          userId ?? await prefService.getCurrentUserId();
      if (activeUserId == null || activeUserId.isEmpty) {
        await clearWidgetData();
        return;
      }

      final langCode = await prefService.getLanguageCode();
      final l10n = resolveAppLocalizations(langCode);
      final hideMedName = await prefService.getHideMedicineNameOnLockScreen(
        reload: false,
      );

      List<Tratamiento> list = tratamientos ?? [];
      if (list.isEmpty) {
        final firestoreService = FirestoreService();
        list = await firestoreService.getMedicamentos(activeUserId);
      }

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final startOfToday = today;
      final endOfToday = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

      int tomadasHoy = 0;
      int totalHoy = 0;

      final List<({Tratamiento tratamiento, DateTime effectiveTime})>
      pendingDoses = [];

      for (final t in list) {
        if (t.intervaloDosis.inMinutes <= 0) continue;

        final finDelDiaTratamiento = DateTime(
          t.fechaFinTratamiento.year,
          t.fechaFinTratamiento.month,
          t.fechaFinTratamiento.day,
          23,
          59,
          59,
          999,
        );
        if (finDelDiaTratamiento.isBefore(today)) continue;

        final int tolerance = t.doseMatchToleranceMinutes;
        final dosisHoy = TratamientoService.generarDosisEnRango(
          t,
          startOfToday,
          endOfToday,
        );

        for (final current in dosisHoy) {
          totalHoy++;
          DoseStatus status = DoseStatus.pendiente;
          DateTime effectiveTime = current;

          for (final entry in t.doseStatus.entries) {
            final dt = DateTime.tryParse(entry.key);
            if (dt != null && dt.difference(current).inMinutes.abs() <= tolerance) {
              status = entry.value;
              effectiveTime = dt;
              break;
            }
          }

          if (status == DoseStatus.tomada) {
            tomadasHoy++;
          } else if (status != DoseStatus.omitida) {
            pendingDoses.add((tratamiento: t, effectiveTime: effectiveTime));
          }
        }
      }

      pendingDoses.sort((a, b) => a.effectiveTime.compareTo(b.effectiveTime));

      final List<Map<String, String>> serializedDoses = pendingDoses
          .map((item) {
            final t = item.tratamiento;
            final time = item.effectiveTime;
            final displayMedName = hideMedName
                ? l10n.widgetScheduledMedication
                : t.nombreMedicamento;
            return <String, String>{
              'docId': t.id,
              'medName': displayMedName,
              'time': AppUtils.formatDoseTime(time),
              'detail': '${t.dosisPorToma} ${t.presentacion}',
              'presentation': t.presentacion,
              'isoTime': time.toIso8601String(),
            };
          })
          .toList();

      await HomeWidget.saveWidgetData<String>(
        'pending_doses_json',
        jsonEncode(serializedDoses),
      );

      final proximaTratamiento =
          pendingDoses.isNotEmpty ? pendingDoses.first.tratamiento : null;
      final proximaFechaDosis =
          pendingDoses.isNotEmpty ? pendingDoses.first.effectiveTime : null;

      if (proximaTratamiento != null && proximaFechaDosis != null) {
        final formattedTime = AppUtils.formatDoseTime(proximaFechaDosis);
        final displayMedName = hideMedName
            ? l10n.widgetScheduledMedication
            : proximaTratamiento.nombreMedicamento;

        await HomeWidget.saveWidgetData<String>(
          'next_dose_med_name',
          displayMedName,
        );
        await HomeWidget.saveWidgetData<String>(
          'next_dose_time',
          formattedTime,
        );
        await HomeWidget.saveWidgetData<String>(
          'next_dose_detail',
          '${proximaTratamiento.dosisPorToma} ${proximaTratamiento.presentacion}',
        );
        await HomeWidget.saveWidgetData<String>(
          'next_dose_doc_id',
          proximaTratamiento.id,
        );
        await HomeWidget.saveWidgetData<String>(
          'next_dose_iso_time',
          proximaFechaDosis.toIso8601String(),
        );
        await HomeWidget.saveWidgetData<String>(
          'next_dose_presentation',
          proximaTratamiento.presentacion,
        );
      } else {
        await HomeWidget.saveWidgetData<String>(
          'next_dose_med_name',
          l10n.widgetAllCaughtUp,
        );
        await HomeWidget.saveWidgetData<String>('next_dose_time', '--:--');
        await HomeWidget.saveWidgetData<String>(
          'next_dose_detail',
          l10n.widgetNoPendingToday,
        );
        await HomeWidget.saveWidgetData<String>('next_dose_doc_id', '');
        await HomeWidget.saveWidgetData<String>('next_dose_iso_time', '');
      }

      await HomeWidget.saveWidgetData<String>(
        'widget_summary',
        l10n.widgetTodaySummary('$tomadasHoy', '$totalHoy'),
      );
      await HomeWidget.saveWidgetData<String>(
        'widget_short_count',
        l10n.widgetTodayShort('$tomadasHoy', '$totalHoy'),
      );
      await HomeWidget.saveWidgetData<String>(
        'widget_mini_count',
        '$tomadasHoy/$totalHoy',
      );

      // Enviar señal de actualización a Android RemoteViews
      await HomeWidget.updateWidget(androidName: androidDoseWidget);
      await HomeWidget.updateWidget(androidName: androidQuickWidget);
      await HomeWidget.updateWidget(androidName: androidMiniWidget);
      await HomeWidget.updateWidget(androidName: androidMidiWidget);
    } catch (e) {
      debugPrint('Error actualizando datos de HomeWidget: $e');
    }
  }

  /// Verifica si la app fue abierta desde el Widget (ej. al pulsar "Asistente Midi").
  static Future<void> handleWidgetLaunch(BuildContext context) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      final uri = await HomeWidget.initiallyLaunchedFromHomeWidget();
      if (uri != null &&
          (uri.host == 'midi_chat' || uri.path.contains('midi_chat'))) {
        if (context.mounted) {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const ChatBotScreen()));
        }
      }
    } catch (e) {
      debugPrint('Error procesando el inicio desde HomeWidget: $e');
    }
  }
}
