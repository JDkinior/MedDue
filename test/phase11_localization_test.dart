import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/shared/ayuda_page.dart';
import 'package:meditime/screens/shared/instrucciones_page.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/widgets/caregiver/patient_selector_dialog.dart';
import 'package:meditime/widgets/chat/adherence_chart_card.dart';
import 'package:meditime/widgets/chat/prescription_form_card.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAuth extends Fake implements AuthService {
  @override
  get currentUser => null;
}

class _FakeFirestore extends Fake implements FirestoreService {}

Widget _localizedApp(
  Widget child, {
  Locale locale = const Locale('en'),
  required PreferenceNotifier pref,
  CaregiverNotifier? caregiver,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<PreferenceNotifier>.value(value: pref),
      if (caregiver != null)
        ChangeNotifierProvider<CaregiverNotifier>.value(value: caregiver),
      ChangeNotifierProvider<SubscriptionNotifier>.value(
        value: SubscriptionNotifier(),
      ),
      Provider<AuthService>.value(value: _FakeAuth()),
      Provider<FirestoreService>.value(value: _FakeFirestore()),
    ],
    child: MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: child,
    ),
  );
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en_US');
    await initializeDateFormatting('es_ES');
    await initializeDateFormatting('pt_BR');
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({'languageCode': 'en'});
  });

  testWidgets('InstruccionesPage renders all 6 steps in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    await tester.pump(const Duration(milliseconds: 50));

    await tester.pumpWidget(
      _localizedApp(const InstruccionesPage(), pref: pref),
    );
    await tester.pumpAndSettle();

    expect(find.text('How to use the app?'), findsOneWidget);
    expect(find.text('Step 1: Enter user details'), findsOneWidget);
    expect(find.text('Step 2: Add the medication'), findsOneWidget);
    expect(find.text('Step 3: Select the dose time'), findsOneWidget);
    expect(find.text('Step 4: Choose the number of doses'), findsOneWidget);
    expect(find.text('Step 5: Review and confirm'), findsOneWidget);
    expect(find.text('Step 6: Add the prescription'), findsOneWidget);
    expect(find.textContaining('Paso 1'), findsNothing);
    expect(find.textContaining('¿Cómo usar'), findsNothing);
  });

  testWidgets('AyudaPage renders Interactive Tutorials card in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    await tester.pump(const Duration(milliseconds: 50));

    await tester.pumpWidget(
      _localizedApp(const AyudaPage(), pref: pref),
    );
    await tester.pumpAndSettle();

    expect(find.text('Interactive Tutorials & Guides'), findsOneWidget);
    expect(
      find.textContaining('Caregiver Mode, Veterinary Mode'),
      findsOneWidget,
    );
    expect(find.text('Tutoriales y Guías Interactivas'), findsNothing);
  });

  testWidgets('PatientSelectorDialog renders caregiver labels in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    final caregiver = CaregiverNotifier(PreferenceService(), _FakeFirestore());
    await tester.pump(const Duration(milliseconds: 50));
    await caregiver.setCaregiverModeActive(true);

    await tester.pumpWidget(
      _localizedApp(
        const Scaffold(body: PatientSelectorDialog()),
        pref: pref,
        caregiver: caregiver,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('My Profile (My Prescriptions)'), findsOneWidget);
    expect(find.text('PATIENTS'), findsOneWidget);
    expect(find.text('Name (A-Z)'), findsOneWidget);
    expect(find.text('Manage patients'), findsOneWidget);
    expect(find.text('Add, edit, or remove patients'), findsOneWidget);
    expect(find.textContaining('Buscar paciente'), findsNothing);
    expect(find.text('Gestionar pacientes'), findsNothing);
  });

  testWidgets('PrescriptionFormCard renders extracted fields in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    final caregiver = CaregiverNotifier(PreferenceService(), _FakeFirestore());
    await tester.pump(const Duration(milliseconds: 50));
    await caregiver.setCaregiverModeActive(true);

    await tester.pumpWidget(
      _localizedApp(
        Scaffold(
          body: SingleChildScrollView(
            child: PrescriptionFormCard(
              prescriptionData: {
                'nombreMedicamento': 'Amoxicillin',
                'presentacion': 'Cápsulas',
                'dosisPorToma': 1,
                'intervaloDosis': 8,
                'duracion': 7,
                'notas': 'With food',
                'isSaved': false,
              },
              onSaved: (
                String name,
                String pres,
                int interval,
                int dosis,
                int duration,
                String notas, [
                CaregiverProfile? targetProfile,
              ]) {},
            ),
          ),
        ),
        pref: pref,
        caregiver: caregiver,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Extracted Prescription Data'), findsOneWidget);
    expect(find.text('Assigned patient'), findsOneWidget);
    expect(find.text('Medication Name'), findsOneWidget);
    expect(find.text('Form'), findsOneWidget);
    expect(find.text('Dose per intake'), findsOneWidget);
    expect(find.text('Interval (hours)'), findsOneWidget);
    expect(find.text('Duration (days)'), findsOneWidget);
    expect(find.text('Additional notes'), findsOneWidget);
    expect(find.text('Confirm & Save'), findsOneWidget);
    expect(find.text('Datos Extraídos de la Receta'), findsNothing);
    expect(find.text('Confirmar y Guardar'), findsNothing);
  });

  testWidgets('AdherenceChartCard renders logged-out prompt in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    await tester.pump(const Duration(milliseconds: 50));

    await tester.pumpWidget(
      _localizedApp(
        const Scaffold(body: AdherenceChartCard()),
        pref: pref,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sign in to view your progress.'), findsOneWidget);
    expect(find.textContaining('Inicia sesión'), findsNothing);
  });
}
