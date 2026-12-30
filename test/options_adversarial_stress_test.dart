import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/screens/alarm/alarm_ringing_page.dart';
import 'package:meditime/screens/calendar/calendario_page.dart';
import 'package:meditime/screens/reports/reportes_page.dart';
import 'package:meditime/screens/shared/localizador_farmacias_page.dart';
import 'package:meditime/screens/shared/notificaciones_opciones_page.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';

class _FakeUser extends Fake implements User {
  @override
  String get uid => 'stress-user-1';
}

class _FakeAuth extends Fake implements AuthService {
  @override
  User get currentUser => _FakeUser();
}

class _MultiProfileFirestore extends Fake implements FirestoreService {
  final Map<String, List<Tratamiento>> byProfile;
  final List<CaregiverProfile> profiles;
  _MultiProfileFirestore(this.byProfile, {this.profiles = const []});

  @override
  Future<List<CaregiverProfile>> getCaregiverProfiles(String userId) async =>
      profiles;

  @override
  Future<List<Tratamiento>> getMedicamentos(
    String userId, [
    CaregiverProfile? profile,
  ]) async {
    final key = profile?.id ?? 'self';
    return byProfile[key] ?? const [];
  }

  @override
  Stream<List<Tratamiento>> getMedicamentosStream(
    String userId, [
    CaregiverProfile? profile,
  ]) {
    final key = profile?.id ?? 'self';
    return Stream.value(byProfile[key] ?? const []);
  }

  @override
  List<Tratamiento> getCachedMedicamentos(
    String userId, [
    CaregiverProfile? profile,
  ]) {
    final key = profile?.id ?? 'self';
    return byProfile[key] ?? const [];
  }
}

Tratamiento _makeTreatment(String id, String name) {
  final now = DateTime.now();
  return Tratamiento(
    id: id,
    nombreMedicamento: name,
    dosisPorToma: 1,
    presentacion: 'tableta',
    duracion: '12 días',
    fechaInicioTratamiento: now.subtract(const Duration(days: 2)),
    fechaFinTratamiento: now.add(const Duration(days: 10)),
    intervaloDosis: const Duration(hours: 12),
    horaPrimeraDosis: const TimeOfDay(hour: 8, minute: 0),
    prescriptionAlarmId: id.hashCode.abs(),
    cantidadActual: 20,
    cantidadTotalCaja: 30,
    notas: '',
  );
}

void main() {
  const alarmChannel = MethodChannel(
    'dev.fluttercommunity.plus/android_alarm_manager',
    JSONMethodCodec(),
  );
  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(alarmChannel, (MethodCall call) async => true);
  });
  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(alarmChannel, null);
  });

  testWidgets(
    'CalendarioPage reacts live when calendarFormat changes in PreferenceNotifier',
    (tester) async {
      SharedPreferences.setMockInitialValues({'calendar_format_string': 'weekly'});
      final prefService = PreferenceService();
      final firestore = _MultiProfileFirestore({});
      final prefNotifier = PreferenceNotifier(prefService);
      final caregiverNotifier = CaregiverNotifier(prefService, firestore);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<PreferenceService>.value(value: prefService),
            Provider<AuthService>(create: (_) => _FakeAuth()),
            Provider<FirestoreService>.value(value: firestore),
            ChangeNotifierProvider.value(value: prefNotifier),
            ChangeNotifierProvider.value(value: caregiverNotifier),
          ],
          child: const MaterialApp(
            locale: Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: CalendarioPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      TableCalendar<Map<String, dynamic>> cal() =>
          tester.widget(find.byType(TableCalendar<Map<String, dynamic>>));

      expect(cal().calendarFormat, CalendarFormat.week);

      await prefNotifier.setCalendarFormat('monthly');
      await tester.pumpAndSettle();
      expect(cal().calendarFormat, CalendarFormat.month);

      await prefNotifier.setCalendarFormat('biweekly');
      await tester.pumpAndSettle();
      expect(cal().calendarFormat, CalendarFormat.twoWeeks);
    },
  );

  testWidgets(
    'AlarmRingingPage masks medication name when hideMedicineNameOnLockScreen is ON and reveals on tap',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'hide_medicine_name_on_lock_screen': true,
        'language_code': 'en',
        'include_location_in_notifications': true,
        'animal_include_location': true,
      });
      final prefService = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefService);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<PreferenceService>.value(value: prefService),
            ChangeNotifierProvider.value(value: prefNotifier),
          ],
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AlarmRingingPage(
              userId: 'u1',
              docId: 'd1',
              doseTime: DateTime(2026, 12, 30, 8, 30),
              nombreMedicamento: 'Amoxicillin Secret 500mg',
              dosisPorToma: 2,
              presentacion: 'tableta',
              isTest: true,
              isAnimal: true,
              habitacion: 'Kennel 4',
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Secret name hidden initially
      expect(find.text('Amoxicillin Secret 500mg'), findsNothing);
      expect(find.textContaining('Show name'), findsOneWidget);

      // Tap to reveal (use finite pump since AlarmRingingPage pulse repeats forever)
      await tester.tap(find.textContaining('Show name'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.text('Amoxicillin Secret 500mg'), findsOneWidget);
      expect(find.textContaining('Hide name'), findsOneWidget);
    },
  );

  testWidgets(
    'ReportesPage aggregates all caregiver profiles when isGeneralMode is active',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'caregiver_mode_active': true,
        'caregiver_active_profile': 'general',
      });
      final prefService = PreferenceService();
      final p1 = CaregiverProfile(
        id: 'p1',
        name: 'Mom',
        relationship: 'Mother',
        colorHex: '#2563EB',
        isExternalUser: false,
      );
      final p2 = CaregiverProfile(
        id: 'p2',
        name: 'Dad',
        relationship: 'Father',
        colorHex: '#10B981',
        isExternalUser: false,
      );
      final firestore = _MultiProfileFirestore(
        {
          'p1': [_makeTreatment('t1', 'Metformin Alpha')],
          'p2': [_makeTreatment('t2', 'Losartan Beta')],
        },
        profiles: [p1, p2],
      );
      final prefNotifier = PreferenceNotifier(prefService);
      final caregiverNotifier = CaregiverNotifier(prefService, firestore);
      await caregiverNotifier.loadProfiles('stress-user-1');
      await caregiverNotifier.setCaregiverModeActive(true);
      await caregiverNotifier.setActiveProfileId('general');
      expect(caregiverNotifier.isGeneralMode, isTrue);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<PreferenceService>.value(value: prefService),
            Provider<AuthService>(create: (_) => _FakeAuth()),
            Provider<FirestoreService>.value(value: firestore),
            ChangeNotifierProvider.value(value: prefNotifier),
            ChangeNotifierProvider.value(value: caregiverNotifier),
          ],
          child: const MaterialApp(
            locale: Locale('es'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ReportesPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // General mode combines both patients' treatments into report breakdown
      final reportScroll = find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .first;
      await tester.scrollUntilVisible(
        find.textContaining('Metformin Alpha'),
        300,
        scrollable: reportScroll,
      );
      expect(find.textContaining('Metformin Alpha'), findsWidgets);
      await tester.scrollUntilVisible(
        find.textContaining('Losartan Beta'),
        300,
        scrollable: reportScroll,
      );
      expect(find.textContaining('Losartan Beta'), findsWidgets);
    },
  );

  testWidgets(
    'NotificacionesOpcionesPage renders in English without core Spanish leaks at 320px 1.3x',
    (tester) async {
      tester.view.physicalSize = const Size(320, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      SharedPreferences.setMockInitialValues({'language_code': 'en'});
      final prefService = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefService);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<PreferenceService>.value(value: prefService),
            Provider<AuthService>(create: (_) => _FakeAuth()),
            ChangeNotifierProvider.value(value: prefNotifier),
          ],
          child: MaterialApp(
            locale: const Locale('en'),
            theme: AppTheme.getDarkTheme(
              highContrast: true,
              largeButtons: true,
              showCardBorder: true,
            ),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: const TextScaler.linear(1.3),
              ),
              child: child!,
            ),
            home: const NotificacionesOpcionesPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Notifications & Alarms'), findsOneWidget);
      expect(find.text('Dose management'), findsOneWidget);
      expect(find.text('Gestión de tomas'), findsNothing);
      expect(find.text('Tiempo de aplazamiento'), findsNothing);
      expect(find.text('Simulación en Vivo'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'LocalizadorFarmaciasPage renders cleanly in Dark High Contrast mode',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'theme_mode': 'dark',
        'high_contrast': true,
        'show_card_border': true,
      });
      final prefService = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefService);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<PreferenceService>.value(value: prefService),
            ChangeNotifierProvider.value(value: prefNotifier),
          ],
          child: MaterialApp(
            locale: const Locale('en'),
            theme: AppTheme.getDarkTheme(
              highContrast: true,
              showCardBorder: true,
            ),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const LocalizadorFarmaciasPage(),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    },
  );
}
