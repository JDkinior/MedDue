import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/shared/accesibilidad_page.dart';
import 'package:meditime/screens/shared/diseno_apariencia_page.dart';
import 'package:meditime/screens/shared/modo_animales_opciones_page.dart';
import 'package:meditime/screens/shared/modo_cuidador_opciones_page.dart';
import 'package:meditime/screens/shared/notificaciones_opciones_page.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/subscription_service.dart';
import 'package:meditime/services/tratamiento_service.dart';
import 'package:meditime/theme/app_theme.dart';

class _FakeFirestoreService extends Fake implements FirestoreService {
  final List<CaregiverProfile> profiles = [];
  final Map<String, List<Tratamiento>> treatmentsByProfile = {};

  @override
  Future<List<CaregiverProfile>> getCaregiverProfiles(String userId) async {
    return List.unmodifiable(profiles);
  }

  @override
  Stream<List<CaregiverProfile>> getCaregiverProfilesStream(String userId) {
    return Stream.value(List.unmodifiable(profiles));
  }

  @override
  Future<List<Tratamiento>> getMedicamentos(String userId, [CaregiverProfile? profile]) async {
    final key = profile?.id ?? 'personal';
    return List.unmodifiable(treatmentsByProfile[key] ?? const []);
  }

  @override
  Stream<List<Tratamiento>> getMedicamentosStream(String userId, [CaregiverProfile? profile]) {
    final key = profile?.id ?? 'personal';
    return Stream.value(List.unmodifiable(treatmentsByProfile[key] ?? const []));
  }
}

class _FakeSubscriptionService extends Fake implements SubscriptionService {}

class _FakeAuthService extends Fake implements AuthService {
  @override
  User? get currentUser => null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FirestoreService.activeWorkspaceOwnerUid = null;
    AppTheme.updateThemeColors(false);
  });

  group('1. Permutaciones de los 6 planes y cambios rápidos superpuestos', () {
    test('Recorrido completo Free -> ProPersonal -> ProFamily -> VetClinic -> ClinicPro -> Hospital -> Free', () async {
      final prefs = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefs);
      final fs = _FakeFirestoreService();
      final caregiverNotifier = CaregiverNotifier(prefs, fs);
      final subService = _FakeSubscriptionService();
      final subNotifier = SubscriptionNotifier();

      await Future<void>.delayed(const Duration(milliseconds: 30));

      Future<void> applyPlan({
        required bool isPremium,
        required String planId,
        int maxSeats = 1,
        String? ownerUid,
      }) async {
        subNotifier.setTestState(
          isPremium: isPremium,
          tier: isPremium ? 'annual' : 'free',
          planId: planId,
          maxSeats: maxSeats,
          ownerUid: ownerUid,
        );
        caregiverNotifier.onSubscriptionChanged(
          userId: 'u_stress',
          subscription: subNotifier,
          subscriptionService: subService,
          preferenceNotifier: prefNotifier,
        );
        await Future<void>.delayed(const Duration(milliseconds: 40));
      }

      // 1. Pro Personal -> solo personal, sin cuidador ni animal forzado
      await applyPlan(isPremium: true, planId: SubscriptionPlans.proPersonal.id);
      expect(caregiverNotifier.isCaregiverModeActive, isFalse);
      expect(prefNotifier.isAnimalMode, isFalse);
      expect(
        AppTheme.resolvePalette(
          isDark: false,
          isAnimalMode: prefNotifier.isAnimalMode,
          isCaregiverMode: caregiverNotifier.isCaregiverModeActive,
        ).variant,
        AppThemeVariant.standard,
      );

      // 2. Pro Familiar -> activa Modo Cuidador Familiar (morado)
      await applyPlan(isPremium: true, planId: SubscriptionPlans.proFamily.id, maxSeats: 5);
      expect(caregiverNotifier.isCaregiverModeActive, isTrue);
      expect(caregiverNotifier.modeType, CaregiverModeType.familiar);
      expect(prefNotifier.isAnimalMode, isFalse);
      expect(
        AppTheme.resolvePalette(
          isDark: false,
          isAnimalMode: prefNotifier.isAnimalMode,
          isCaregiverMode: caregiverNotifier.isCaregiverModeActive,
        ).variant,
        AppThemeVariant.caregiver,
      );

      // 3. Veterinarias -> desactiva Cuidador y activa Modo Animales Clínica (verde)
      await applyPlan(
        isPremium: true,
        planId: SubscriptionPlans.vetClinic.id,
        maxSeats: 10,
        ownerUid: 'owner_vet',
      );
      expect(caregiverNotifier.isCaregiverModeActive, isFalse);
      expect(prefNotifier.isAnimalMode, isTrue);
      expect(prefNotifier.animalModeType, 'veterinaria');
      expect(caregiverNotifier.modeType, CaregiverModeType.veterinario);
      expect(FirestoreService.activeWorkspaceOwnerUid, 'owner_vet');
      expect(
        AppTheme.resolvePalette(
          isDark: false,
          isAnimalMode: prefNotifier.isAnimalMode,
          isCaregiverMode: caregiverNotifier.isCaregiverModeActive,
        ).variant,
        AppThemeVariant.animal,
      );

      // 4. Clínicas -> desactiva Animal (y sanitiza veterinario) y activa Cuidador Clínico (morado)
      await applyPlan(
        isPremium: true,
        planId: SubscriptionPlans.clinicPro.id,
        maxSeats: 15,
        ownerUid: 'owner_clinic',
      );
      expect(prefNotifier.isAnimalMode, isFalse);
      expect(caregiverNotifier.isCaregiverModeActive, isTrue);
      expect(caregiverNotifier.modeType, CaregiverModeType.clinico);
      expect(FirestoreService.activeWorkspaceOwnerUid, 'owner_clinic');

      // 5. Hospitales -> mantiene Cuidador Clínico
      await applyPlan(
        isPremium: true,
        planId: SubscriptionPlans.hospitalEnterprise.id,
        maxSeats: 50,
        ownerUid: 'owner_hosp',
      );
      expect(prefNotifier.isAnimalMode, isFalse);
      expect(caregiverNotifier.isCaregiverModeActive, isTrue);
      expect(caregiverNotifier.modeType, CaregiverModeType.clinico);
      expect(FirestoreService.activeWorkspaceOwnerUid, 'owner_hosp');

      // 6. Volver a Free -> limpia todos los modos y workspace, vuelve a azul estándar
      await applyPlan(isPremium: false, planId: 'pro_personal');
      expect(prefNotifier.isAnimalMode, isFalse);
      expect(caregiverNotifier.isCaregiverModeActive, isFalse);
      expect(caregiverNotifier.modeType, CaregiverModeType.familiar);
      expect(FirestoreService.activeWorkspaceOwnerUid, isNull);
      expect(
        AppTheme.resolvePalette(
          isDark: false,
          isAnimalMode: prefNotifier.isAnimalMode,
          isCaregiverMode: caregiverNotifier.isCaregiverModeActive,
        ).variant,
        AppThemeVariant.standard,
      );
    });

    test('Cambios rápidos concurrentes de plan nunca descartan el último plan', () async {
      final prefs = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefs);
      final fs = _FakeFirestoreService();
      final caregiverNotifier = CaregiverNotifier(prefs, fs);
      final subService = _FakeSubscriptionService();
      final subNotifier = SubscriptionNotifier();

      await Future<void>.delayed(const Duration(milliseconds: 30));

      // Disparar 5 cambios en ráfaga sin await intermedio
      final rapidPlans = [
        (isPremium: true, planId: SubscriptionPlans.proFamily.id, maxSeats: 5),
        (isPremium: true, planId: SubscriptionPlans.vetClinic.id, maxSeats: 10),
        (isPremium: false, planId: 'pro_personal', maxSeats: 1),
        (isPremium: true, planId: SubscriptionPlans.clinicPro.id, maxSeats: 15),
        (isPremium: true, planId: SubscriptionPlans.vetClinic.id, maxSeats: 10),
      ];

      for (final p in rapidPlans) {
        subNotifier.setTestState(
          isPremium: p.isPremium,
          tier: p.isPremium ? 'annual' : 'free',
          planId: p.planId,
          maxSeats: p.maxSeats,
        );
        caregiverNotifier.onSubscriptionChanged(
          userId: 'u_burst',
          subscription: subNotifier,
          subscriptionService: subService,
          preferenceNotifier: prefNotifier,
        );
      }

      await Future<void>.delayed(const Duration(milliseconds: 120));

      // Debe ganar estrictamente el último plan (vet_clinic)
      expect(prefNotifier.isAnimalMode, isTrue);
      expect(prefNotifier.animalModeType, 'veterinaria');
      expect(caregiverNotifier.isCaregiverModeActive, isFalse);
      expect(caregiverNotifier.modeType, CaregiverModeType.veterinario);
    });
  });

  group('2. Matriz de modos x recordatorios y aislamiento de sesión', () {
    test('Todos los modos de recordatorio persisten y alternan sin romper modos activos', () async {
      final prefs = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefs);
      final caregiverNotifier = CaregiverNotifier(prefs, _FakeFirestoreService());

      await Future<void>.delayed(const Duration(milliseconds: 30));

      for (final mode in DoseReminderMode.values) {
        await prefNotifier.setReminderMode(mode);
        expect(prefNotifier.reminderMode, mode);
        expect(await prefs.getReminderMode(), mode);
        expect(
          prefNotifier.notificationModeActive,
          mode == DoseReminderMode.active,
        );
      }

      // Activar cuidador y luego animal -> exclusividad mutua en preferencias y en memoria
      await caregiverNotifier.setCaregiverModeActive(true);
      expect(caregiverNotifier.isCaregiverModeActive, isTrue);
      expect(await prefs.getAnimalModeActive(), isFalse);

      await prefNotifier.setAnimalMode(true, manageAlarms: false);
      await caregiverNotifier.onAnimalModeToggled(true);
      expect(prefNotifier.isAnimalMode, isTrue);
      expect(caregiverNotifier.isCaregiverModeActive, isFalse);
      expect(await prefs.getCaregiverModeActive(), isFalse);

      // Logout limpia modos de cuenta pero conserva reminderMode del dispositivo
      await prefs.clearSessionState();
      caregiverNotifier.reset();
      prefNotifier.resetSessionModes();

      expect(prefNotifier.isAnimalMode, isFalse);
      expect(caregiverNotifier.isCaregiverModeActive, isFalse);
      expect(caregiverNotifier.modeType, CaregiverModeType.familiar);
      expect(await prefs.getReminderMode(), DoseReminderMode.alarm);
    });
  });

  group('3. Concurrencia extrema en PreferenceService (sin corrupción JSON ni pérdida)', () {
    test('20 escrituras simultáneas en cache, ledger, cola offline e IDs de alarma', () async {
      final prefs = PreferenceService();
      final baseTime = DateTime(2026, 12, 28, 8, 0);

      // 20 tratamientos concurrentes en cache de horarios
      await Future.wait(
        List.generate(20, (i) {
          return prefs.saveTreatmentScheduleCache({
            'userId': 'u_conc',
            'docId': 'doc_$i',
            'prescriptionAlarmId': 1000 + i,
            'doseTime': baseTime.add(Duration(minutes: i)).toIso8601String(),
          });
        }),
      );

      final allCaches = await prefs.getAllTreatmentScheduleCachesForUser('u_conc');
      expect(allCaches.length, 20);

      // 20 estados locales y acciones offline concurrentes para el mismo tratamiento
      await Future.wait(
        List.generate(20, (i) {
          return prefs.saveLocalDoseStatus(
            userId: 'u_conc',
            docId: 'shared_doc',
            doseTime: baseTime.add(Duration(hours: i * 4)),
            status: 'tomada',
            queueForSync: true,
            toleranceMinutes: 30,
          );
        }),
      );

      final statuses = await prefs.getLocalDoseStatuses('u_conc', 'shared_doc');
      final pending = await prefs.getPendingOfflineDoseActions();
      expect(statuses.length, 20);
      expect(pending.length, 20);

      // 20 IDs de alarma de cuidador y animal concurrentes
      await Future.wait([
        ...List.generate(20, (i) => prefs.addCaregiverAlarmId(5000 + i)),
        ...List.generate(20, (i) => prefs.addAnimalAlarmId(6000 + i)),
      ]);

      expect((await prefs.getCaregiverAlarmIds()).length, 20);
      expect((await prefs.getAnimalAlarmIds()).length, 20);
    });
  });

  group('4. Condiciones adversas de rejilla, payloads y navegación', () {
    test('Maneja intervalos inválidos (0 y negativos) y apagón de 72 horas sin deriva ni cuelgues', () {
      final start = DateTime(2026, 12, 25, 8, 0);
      final end = DateTime(2026, 12, 31, 20, 0);

      // Intervalo 0 y negativo deben caer de forma segura al default de 8h sin bucle infinito
      final zeroNext = TratamientoService.computeNextCanonicalDoseOffline(
        doseTime: start,
        intervaloHoras: 0,
        fechaFinTratamiento: end,
        referenceNow: DateTime(2026, 12, 25, 9, 0),
      );
      expect(zeroNext, DateTime(2026, 12, 25, 16, 0));

      final negNext = TratamientoService.computeNextCanonicalDoseOffline(
        doseTime: start,
        intervaloHoras: -6,
        fechaFinTratamiento: end,
        referenceNow: DateTime(2026, 12, 25, 9, 0),
      );
      expect(negNext, DateTime(2026, 12, 25, 16, 0));

      // Apagón de 72 horas (25 dic 08:00 -> 28 dic 14:25)
      final afterOutage = TratamientoService.computeNextCanonicalDoseOffline(
        doseTime: DateTime(2026, 12, 25, 8, 17), // venía de snooze
        fechaInicioTratamiento: start,
        horaPrimeraDosisHour: 8,
        horaPrimeraDosisMinute: 0,
        intervaloHoras: 8,
        fechaFinTratamiento: end,
        referenceNow: DateTime(2026, 12, 28, 14, 25),
      );
      expect(afterOutage, DateTime(2026, 12, 28, 16, 0));
    });

    test('shouldAllowNotificationNavigation bloquea otra cuenta, tratamientos revocados y dosis ya tomadas', () async {
      final prefs = PreferenceService();
      await prefs.saveCurrentUserId('user_A');

      // Otra cuenta
      expect(
        await NotificationService.shouldAllowNotificationNavigation(
          userId: 'user_B',
          docId: 'doc_1',
          preferenceService: prefs,
        ),
        isFalse,
      );

      // Tratamiento revocado
      await prefs.addRevokedTreatment('user_A', 'doc_revoked');
      expect(
        await NotificationService.shouldAllowNotificationNavigation(
          userId: 'user_A',
          docId: 'doc_revoked',
          preferenceService: prefs,
        ),
        isFalse,
      );

      // Dosis ya tomada localmente
      final now = DateTime.now();
      final doseTime = DateTime(now.year, now.month, now.day, 8, 0);
      await prefs.saveLocalDoseStatus(
        userId: 'user_A',
        docId: 'doc_taken',
        doseTime: doseTime,
        status: 'tomada',
      );
      expect(
        await NotificationService.shouldAllowNotificationNavigation(
          userId: 'user_A',
          docId: 'doc_taken',
          doseTime: doseTime.add(const Duration(minutes: 10)),
          preferenceService: prefs,
        ),
        isFalse,
      );

      // Dosis válida pendiente
      expect(
        await NotificationService.shouldAllowNotificationNavigation(
          userId: 'user_A',
          docId: 'doc_ok',
          doseTime: doseTime,
          preferenceService: prefs,
        ),
        isTrue,
      );
    });

    test('scheduleAlarmResilient no lanza excepción aun sin canal nativo disponible', () async {
      final ok = await NotificationService.scheduleAlarmResilient(
        scheduleTime: DateTime.now().add(const Duration(minutes: 5)),
        alarmId: 999123,
        params: {'userId': 'u_1', 'docId': 'd_1'},
      );
      expect(ok, isFalse);
    });
  });

  group('5. Estrés UI mid-flow (pulsaciones rápidas en Opciones y Modos)', () {
    testWidgets('Alternar rápidamente Informativo -> Modo Activo -> Modo Alarma no bloquea NotificacionesOpcionesPage', (tester) async {
      SharedPreferences.setMockInitialValues({
        'theme_mode_string': 'dark',
        'interface_style_string': 'modern',
      });

      final prefs = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefs);
      final caregiverNotifier = CaregiverNotifier(prefs, _FakeFirestoreService());
      final subNotifier = SubscriptionNotifier();

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<AuthService>.value(value: _FakeAuthService()),
            ChangeNotifierProvider<PreferenceNotifier>.value(value: prefNotifier),
            ChangeNotifierProvider<CaregiverNotifier>.value(value: caregiverNotifier),
            ChangeNotifierProvider<SubscriptionNotifier>.value(value: subNotifier),
          ],
          child: Selector<PreferenceNotifier, ThemeMode>(
            selector: (_, p) => p.themeModeEnum,
            builder: (_, themeMode, __) => MaterialApp(
              theme: AppTheme.getLightTheme(isModern: true),
              darkTheme: AppTheme.getDarkTheme(isModern: true),
              themeMode: themeMode,
              home: const NotificacionesOpcionesPage(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Modo Activo'));
      await tester.pumpAndSettle();
      expect(prefNotifier.reminderMode, DoseReminderMode.active);

      await tester.tap(find.text('Modo Alarma'));
      await tester.pumpAndSettle();
      expect(prefNotifier.reminderMode, DoseReminderMode.alarm);

      await tester.tap(find.text('Informativo'));
      await tester.pumpAndSettle();
      expect(prefNotifier.reminderMode, DoseReminderMode.automatic);

      // No quedó atrapado en spinner infinito
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('Todas las páginas de configuración renderizan sin excepciones en modo oscuro y alto contraste', (tester) async {
      SharedPreferences.setMockInitialValues({
        'theme_mode_string': 'dark',
        'high_contrast_active': true,
      });

      final prefs = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefs);
      final caregiverNotifier = CaregiverNotifier(prefs, _FakeFirestoreService());
      final subNotifier = SubscriptionNotifier()
        ..setTestState(
          isPremium: true,
          planId: SubscriptionPlans.vetClinic.id,
          maxSeats: 10,
        );

      final pages = <Widget>[
        const DisenoAparienciaPage(),
        const AccesibilidadPage(),
        const ModoAnimalesOpcionesPage(),
        const ModoCuidadorOpcionesPage(),
        const NotificacionesOpcionesPage(),
      ];

      for (final page in pages) {
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider<AuthService>.value(value: _FakeAuthService()),
              ChangeNotifierProvider<PreferenceNotifier>.value(value: prefNotifier),
              ChangeNotifierProvider<CaregiverNotifier>.value(value: caregiverNotifier),
              ChangeNotifierProvider<SubscriptionNotifier>.value(value: subNotifier),
            ],
            child: MaterialApp(
              theme: AppTheme.getDarkTheme(highContrast: true, isModern: true),
              home: page,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  });
}
