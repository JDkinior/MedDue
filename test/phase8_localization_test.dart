import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/shared/datos_privacidad_page.dart';
import 'package:meditime/screens/shared/guia_optimizacion_page.dart';
import 'package:meditime/screens/shared/midi_opciones_page.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/neural_voice_selector.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/subscription_service.dart';
import 'package:meditime/widgets/reports/omission_analysis_sheet.dart';
import 'package:meditime/widgets/reports/treatment_accordion_card.dart';
import 'package:meditime/widgets/subscription/qr_invite_card.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAuth extends Fake implements AuthService {}

class _FakeFirestore extends Fake implements FirestoreService {}

class _FakeSubService extends Fake implements SubscriptionService {}

void main() {
  const sysChannel = MethodChannel('com.meditime.app/system_settings');
  const ttsChannel = MethodChannel('flutter_tts');

  setUpAll(() async {
    await initializeDateFormatting('en_US');
    await initializeDateFormatting('es_ES');
    await initializeDateFormatting('pt_BR');
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({'languageCode': 'en'});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(sysChannel, (call) async {
      switch (call.method) {
        case 'isIgnoringBatteryOptimizations':
          return true;
        case 'canScheduleExactAlarms':
          return true;
        case 'areNotificationsEnabled':
          return true;
        case 'canUseFullScreenIntent':
          return false;
        case 'getManufacturer':
          return 'Samsung';
        default:
          return true;
      }
    });
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(ttsChannel, (call) async {
      if (call.method == 'getVoices') {
        return <Map<String, String>>[
          {'name': 'en-us-x-tpf-network', 'locale': 'en-US'},
        ];
      }
      return 1;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(sysChannel, null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(ttsChannel, null);
  });

  Widget wrapEn(Widget child) {
    final prefService = PreferenceService();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PreferenceNotifier(prefService)..setLanguageCode('en'),
        ),
        ChangeNotifierProvider(
          create: (_) => CaregiverNotifier(prefService, _FakeFirestore()),
        ),
        ChangeNotifierProvider(create: (_) => SubscriptionNotifier()),
        Provider<AuthService>(create: (_) => _FakeAuth()),
        Provider<SubscriptionService>(create: (_) => _FakeSubService()),
      ],
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
  }

  testWidgets('RedeemInviteSheet renders fully in English', (tester) async {
    await tester.pumpWidget(wrapEn(const RedeemInviteSheet()));
    await tester.pumpAndSettle();

    expect(find.text('Join with a QR code'), findsOneWidget);
    expect(find.text('or enter the code manually'), findsOneWidget);
    expect(find.text('Activate access'), findsOneWidget);
    expect(find.text('o ingresa el código manualmente'), findsNothing);
    expect(find.text('Activar acceso'), findsNothing);
  });

  testWidgets('OmissionAnalysisSheet renders fully in English', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final t = Tratamiento(
      id: 't1',
      nombreMedicamento: 'Omeprazole',
      presentacion: 'Cápsulas',
      duracion: '10 días',
      horaPrimeraDosis: const TimeOfDay(hour: 8, minute: 0),
      intervaloDosis: const Duration(hours: 24),
      prescriptionAlarmId: 10,
      fechaInicioTratamiento: DateTime(2025, 8, 12),
      fechaFinTratamiento: DateTime(2025, 8, 22),
      doseStatus: {
        DateTime(2025, 8, 12, 8, 0).toIso8601String(): DoseStatus.omitida,
      },
    );

    await tester.pumpWidget(wrapEn(OmissionAnalysisSheet(tratamientos: [t])));
    await tester.pumpAndSettle();

    expect(find.text('Omission Analysis'), findsOneWidget);
    expect(find.text('Detected patterns and critical times'), findsOneWidget);
    expect(find.text('Distribution by time slot'), findsOneWidget);
    expect(find.text('Morning (6:00 - 12:00)'), findsOneWidget);
    expect(find.text('Most missed medications'), findsOneWidget);
    expect(find.text('1 time (100%)'), findsOneWidget);
    expect(find.text('Personalized recommendation'), findsOneWidget);
    expect(find.text('Análisis de omisiones'), findsNothing);
  });

  testWidgets('TreatmentAccordionCard renders localized presentation, dates, and stats in English',
      (tester) async {
    final t = Tratamiento(
      id: 't1',
      nombreMedicamento: 'Acetaminophen',
      presentacion: 'Sobres',
      duracion: '3 días',
      horaPrimeraDosis: const TimeOfDay(hour: 8, minute: 0),
      intervaloDosis: const Duration(hours: 8),
      prescriptionAlarmId: 20,
      fechaInicioTratamiento: DateTime(2025, 8, 12),
      fechaFinTratamiento: DateTime(2025, 8, 14),
    );

    await tester.pumpWidget(
      wrapEn(
        TreatmentAccordionCard(
          tratamiento: t,
          stats: const {
            'programadasPasadas': 10,
            'tomadas': 9,
            'omitidas': 1,
            'notificadas': 0,
            'aplazadas': 0,
          },
          isExpanded: true,
          onToggle: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sachets · Every 8h'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
    expect(find.text('End'), findsOneWidget);
    expect(find.text('Dose'), findsOneWidget);
    expect(find.text('Every 8 h'), findsOneWidget);
    expect(find.textContaining('Aug 2025'), findsWidgets);
    expect(find.text('Taken: 9'), findsOneWidget);
    expect(find.text('Skipped: 1'), findsOneWidget);
    expect(find.text('Notified: 0'), findsOneWidget);
    expect(find.text('Snoozed: 0'), findsOneWidget);
    expect(find.text('View full medication details'), findsOneWidget);
    expect(find.text('Sobres · Cada 8h'), findsNothing);
  });

  testWidgets('MidiOpcionesPage style & speed chips render in English', (tester) async {
    await tester.pumpWidget(wrapEn(const MidiOpcionesPage()));
    await tester.pumpAndSettle();

    expect(find.text('Concise'), findsOneWidget);
    expect(find.text('Ideal for voice'), findsOneWidget);
    expect(find.text('Balanced'), findsOneWidget);
    expect(find.text('Clear and natural'), findsOneWidget);
    expect(find.text('Detailed'), findsOneWidget);
    expect(find.text('More clinical'), findsOneWidget);
    expect(find.text('Speech speed'), findsOneWidget);
    expect(find.text('Natural'), findsOneWidget);
    expect(find.text('Neural HD'), findsOneWidget);
    expect(find.text('US'), findsOneWidget);
    expect(find.text('Velocidad de habla'), findsNothing);
    expect(find.text('Equilibrado'), findsNothing);
  });

  test('NeuralVoiceSelector localizes regionLabel across ES, EN, and PT', () {
    final voices = <Map<String, String>>[
      {'name': 'en-us-x-tpf-network', 'locale': 'en-US', 'network_required': 'true'},
      {'name': 'en-gb-x-gba-network', 'locale': 'en-GB', 'network_required': 'true'},
    ];
    final en = NeuralVoiceSelector.rankVoices(voices, languageCode: 'en');
    expect(en.first.regionLabel, 'US');
    expect(en.last.regionLabel, 'UK');

    final voicesEs = <Map<String, String>>[
      {'name': 'es-mx-x-sfb-network', 'locale': 'es-MX', 'network_required': 'true'},
      {'name': 'es-es-x-eef-network', 'locale': 'es-ES', 'network_required': 'true'},
    ];
    final esRanked = NeuralVoiceSelector.rankVoices(voicesEs, languageCode: 'es');
    expect(esRanked.first.regionLabel, 'México');
    expect(esRanked.last.regionLabel, 'España');

    final voicesPt = <Map<String, String>>[
      {'name': 'pt-br-x-pte-network', 'locale': 'pt-BR', 'network_required': 'true'},
    ];
    expect(NeuralVoiceSelector.rankVoices(voicesPt, languageCode: 'pt').first.regionLabel, 'Brasil');
  });

  testWidgets('GuiaOptimizacionPage renders fully in English', (tester) async {
    await tester.pumpWidget(wrapEn(const GuiaOptimizacionPage()));
    await tester.pumpAndSettle();

    expect(find.text('Alarm Optimization'), findsOneWidget);
    expect(find.text('Diagnostics & Permissions'), findsOneWidget);
    expect(find.text('Permissions & Battery Status'), findsOneWidget);
    expect(find.text('Needs Setup'), findsOneWidget);
    expect(find.text('System Shortcuts'), findsOneWidget);
    expect(find.text('Optimización de Alarmas'), findsNothing);
    expect(find.text('Diagnóstico y Permisos'), findsNothing);
  });

  testWidgets('DatosPrivacidadPage destructive confirmation dialogs render in English',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(wrapEn(const DatosPrivacidadPage()));
    await tester.pumpAndSettle();

    // 1. Clear medical history dialog
    await tester.tap(find.text('Delete medical history'));
    await tester.pumpAndSettle();
    expect(find.text('Delete medical history?'), findsOneWidget);
    expect(find.text('Delete All'), findsOneWidget);
    expect(find.text('¿Eliminar historial médico?'), findsNothing);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    // 2. Clear Midi chats dialog
    await tester.tap(find.text('Delete AI chat history'));
    await tester.pumpAndSettle();
    expect(find.text('Delete Midi chats?'), findsOneWidget);
    expect(find.text('¿Eliminar chats con Midi?'), findsNothing);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    // 3. Delete account dialog
    await tester.tap(find.text('Delete my account & personal data'));
    await tester.pumpAndSettle();
    expect(find.text('Delete account permanently?'), findsOneWidget);
    expect(find.text('Delete My Account'), findsOneWidget);
    expect(find.text('¿Eliminar cuenta permanentemente?'), findsNothing);
  });

  test('Custom alarm tones & plan short names resolve cleanly in EN and PT', () {
    final en = resolveAppLocalizations('en');
    final pt = resolveAppLocalizations('pt');
    expect(en.alarmCustomCampanaTitle, 'Medical Bell');
    expect(en.alarmCustomClasicaTitle, 'Classic Alarm');
    expect(en.alarmCustomDigitalTitle, 'Digital Pulse');
    expect(en.alarmCustomSuaveTitle, 'Soft Melody');
    expect(pt.alarmCustomCampanaTitle, 'Sino Médico');
    expect(en.planShortVet, 'Veterinary');
    expect(en.planShortClinic, 'Clinics');
    expect(en.planShortHospital, 'Hospitals');
  });
}
