import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/profile_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/caregiver/add_edit_caregiver_profile_page.dart';
import 'package:meditime/screens/caregiver/manage_caregiver_profiles_page.dart';
import 'package:meditime/screens/onboarding/onboarding_page.dart';
import 'package:meditime/screens/tutorial/tutorial_guide_viewer_page.dart';
import 'package:meditime/screens/tutorial/tutorial_models.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/storage_service.dart';
import 'package:meditime/services/subscription_service.dart';
import 'package:meditime/widgets/subscription/qr_invite_card.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAuth extends Fake implements AuthService {
  @override
  User? get currentUser => null;
}

class _FakeUser extends Fake implements User {
  @override
  String get uid => 'u-test-en';
  @override
  String? get displayName => 'Alex';
  @override
  String? get photoURL => null;
}

class _FakeFirestore extends Fake implements FirestoreService {
  final List<CaregiverProfile> profiles;
  _FakeFirestore([this.profiles = const []]);

  @override
  Future<List<CaregiverProfile>> getCaregiverProfiles(String userId) async =>
      profiles;
}

class _FakeSubService extends Fake implements SubscriptionService {}

class _FakeStorage extends Fake implements StorageService {}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'languageCode': 'en'});
  });

  Widget wrapEn(
    Widget child, {
    List<CaregiverProfile> profiles = const [],
    SubscriptionNotifier? subNotifier,
    CaregiverNotifier? caregiverNotifier,
    PreferenceNotifier? prefNotifier,
  }) {
    final prefService = PreferenceService();
    final firestore = _FakeFirestore(profiles);
    final pref = prefNotifier ?? (PreferenceNotifier(prefService)..setLanguageCode('en'));
    final cg = caregiverNotifier ?? CaregiverNotifier(prefService, firestore);
    final sub = subNotifier ?? SubscriptionNotifier();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<PreferenceNotifier>.value(value: pref),
        ChangeNotifierProvider<CaregiverNotifier>.value(value: cg),
        ChangeNotifierProvider<SubscriptionNotifier>.value(value: sub),
        ChangeNotifierProvider<ProfileNotifier>(create: (_) => ProfileNotifier()),
        Provider<AuthService>(create: (_) => _FakeAuth()),
        Provider<FirestoreService>.value(value: firestore),
        Provider<SubscriptionService>(create: (_) => _FakeSubService()),
        Provider<StorageService>(create: (_) => _FakeStorage()),
      ],
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    );
  }

  test('ES summary keys no longer contain Portuguese words', () {
    final es = resolveAppLocalizations('es');
    expect(es.onboardingSummaryReminders, 'Recordatorios');
    expect(es.onboardingSummaryUser, 'Usuario');
  });

  testWidgets('TutorialGuideViewerPage renders Skip and Animal card in English', (tester) async {
    final modules = TutorialCatalog.buildModules(languageCode: 'en');
    final animalModule = modules.firstWhere((m) => m.id == TutorialModuleId.animals);

    await tester.pumpWidget(wrapEn(TutorialGuideViewerPage(module: animalModule)));
    await tester.pumpAndSettle();

    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Saltar'), findsNothing);
    expect(find.text('Michi · Feline'), findsOneWidget);
    expect(find.text('4.2 kg · Box 3 · Active chip'), findsOneWidget);
    expect(find.text('Michi · Felino'), findsNothing);
    expect(find.text('4.2 kg · Box 3 · Chip activo'), findsNothing);
  });

  testWidgets('TeamAccessSheet renders fully in English', (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final sub = SubscriptionNotifier()
      ..setTestState(
        isPremium: true,
        tier: 'monthly',
        planId: 'pro_family',
        maxSeats: 5,
        expiresAt: DateTime(2027, 12, 1),
      );

    await tester.pumpWidget(
      wrapEn(
        const Scaffold(body: TeamAccessSheet()),
        subNotifier: sub,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Team & Shared Access'), findsOneWidget);
    expect(find.text('MedDue Pro Family'), findsOneWidget);
    expect(find.text('Plan seats'), findsOneWidget);
    expect(find.text('1 of 5 users'), findsOneWidget);
    expect(find.text('Linked members (0)'), findsOneWidget);
    expect(find.text('Copy code'), findsOneWidget);
    expect(find.text('Copy link'), findsOneWidget);
    expect(find.text('Share invite'), findsOneWidget);
    expect(find.text('Invite by email'), findsOneWidget);
    expect(find.text('Add'), findsOneWidget);
    expect(find.text('Equipo y acceso compartido'), findsNothing);
    expect(find.text('Cupos del plan'), findsNothing);
    expect(find.text('Copiar código'), findsNothing);
    expect(find.text('Compartir invitación'), findsNothing);
  });

  testWidgets('ManageCaregiverProfilesPage renders patient list and badges in English',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final profiles = [
      CaregiverProfile(
        id: 'p1',
        name: 'Juan David',
        relationship: 'Familiar Vinculado',
        colorHex: '#4F46E5',
        isExternalUser: true,
      ),
      CaregiverProfile(
        id: 'p2',
        name: 'Johel',
        relationship: 'Paciente',
        colorHex: '#10B981',
        isExternalUser: false,
        category: 'Piso 2',
        roomNumber: '206b',
        bloodType: 'O-',
      ),
    ];
    final prefService = PreferenceService();
    final cg = CaregiverNotifier(prefService, _FakeFirestore(profiles));
    await cg.loadProfiles('u-test-en');

    await tester.pumpWidget(
      wrapEn(
        const ManageCaregiverProfilesPage(),
        profiles: profiles,
        caregiverNotifier: cg,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Patient Management'), findsOneWidget);
    expect(find.text('Patient Summary'), findsOneWidget);
    expect(find.text('Family Mode'), findsOneWidget);
    expect(find.text('Linked'), findsWidgets);
    expect(find.text('Patient List'), findsOneWidget);
    expect(find.text('Linked Family Member'), findsOneWidget);
    expect(find.text('Patient'), findsOneWidget);
    expect(find.text('Floor 2'), findsOneWidget);
    expect(find.text('Room: 206b'), findsOneWidget);
    expect(find.text('Add Patient'), findsOneWidget);
    expect(find.text('Gestión de Pacientes'), findsNothing);
    expect(find.text('Listado de Pacientes'), findsNothing);
    expect(find.text('Familiar Vinculado'), findsNothing);
    expect(find.text('Piso 2'), findsNothing);
    expect(find.text('Hab: 206b'), findsNothing);
  });

  testWidgets('AddEditCaregiverProfilePage renders both tabs in English', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(wrapEn(const AddEditCaregiverProfilePage()));
    await tester.pumpAndSettle();

    expect(find.text('Add Patient'), findsOneWidget);
    expect(find.text('Managed Profile'), findsOneWidget);
    expect(find.text('Link by Email'), findsOneWidget);
    expect(find.text('Main Information'), findsOneWidget);
    expect(find.text('Patient Name / Alias'), findsOneWidget);
    expect(find.text('Medical Information (Optional)'), findsOneWidget);
    expect(find.text('Identifier Color'), findsOneWidget);
    expect(find.text('Save Patient'), findsOneWidget);
    expect(find.text('Perfil Gestionado'), findsNothing);
    expect(find.text('Información Principal'), findsNothing);

    // Switch to Link by Email tab
    await tester.tap(find.text('Link by Email'));
    await tester.pumpAndSettle();
    expect(find.text('Link Existing Account'), findsOneWidget);
    expect(find.text('User email address'), findsOneWidget);
    expect(find.text('Link User'), findsOneWidget);
    expect(find.text('Vincular Cuenta Existente'), findsNothing);
    expect(find.text('Vincular Usuario'), findsNothing);
  });

  testWidgets('OnboardingPage walks through personalization & preview steps in English',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final sub = SubscriptionNotifier()
      ..setTestState(
        isPremium: true,
        tier: 'annual',
        planId: 'pro_family',
        maxSeats: 5,
        expiresAt: DateTime(2027, 12, 1),
      );

    await tester.pumpWidget(
      wrapEn(
        MediaQuery(
          data: const MediaQueryData(
            size: Size(800, 1800),
            disableAnimations: true,
          ),
          child: OnboardingPage(
            user: _FakeUser(),
            onCompleted: () {},
            isReconfiguring: true,
          ),
        ),
        subNotifier: sub,
      ),
    );
    await tester.pumpAndSettle();

    // Step 1: Profile
    expect(find.text('What should we call you?'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 2: Purpose
    expect(find.text('How will you use MedDue?'), findsOneWidget);
    expect(find.text('For me (Personal)'), findsOneWidget);
    expect(find.text("I'm a Caregiver / Family"), findsOneWidget);
    expect(find.text('Pets & Animals'), findsOneWidget);
    expect(find.text('¿Para qué usarás MedDue?'), findsNothing);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 3: Interface Style + phone mockup
    expect(find.text('Choose your visual style'), findsOneWidget);
    expect(find.text('Modern'), findsOneWidget);
    expect(find.text('Classic'), findsOneWidget);
    expect(find.text('Accessible'), findsOneWidget);
    expect(find.text('Day summary'), findsOneWidget);
    expect(find.text("Today's doses"), findsOneWidget);
    expect(find.text('Elige tu estilo visual'), findsNothing);
    expect(find.text('Resumen del día'), findsNothing);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 4: Calendar view + phone mockup
    expect(find.text('Calendar view'), findsOneWidget);
    expect(find.text('Weekly'), findsOneWidget);
    expect(find.text('2 Weeks'), findsOneWidget);
    expect(find.text('Monthly'), findsOneWidget);
    expect(find.text('October 2026'), findsOneWidget);
    expect(find.text("Today's medications"), findsOneWidget);
    expect(find.text('Vista de calendario'), findsNothing);
    expect(find.text('octubre de 2026'), findsNothing);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 5: Theme mode + phone mockup
    expect(find.text('Screen theme'), findsOneWidget);
    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
    expect(find.text('System'), findsOneWidget);
    expect(find.text('Your overall performance'), findsOneWidget);
    expect(find.text('Tema de pantalla'), findsNothing);
    expect(find.text('Tu desempeño general'), findsNothing);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 6: Reminders + phone mockup
    expect(find.text('How should we remind you?'), findsOneWidget);
    expect(find.text('Alarm'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Passive'), findsOneWidget);
    expect(find.text('Snooze:'), findsOneWidget);
    expect(find.text('Hide names on lock screen'), findsOneWidget);
    expect(find.text('¿Cómo quieres tus avisos?'), findsNothing);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 7: Permissions
    expect(find.text('Enable key permissions'), findsOneWidget);
    expect(find.text('Activa los permisos clave'), findsNothing);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 8: Summary
    expect(find.text('All set, Alex!'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Purpose'), findsOneWidget);
    expect(find.text('Style'), findsOneWidget);
    expect(find.text('Calendar'), findsOneWidget);
    expect(find.text('Theme'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Permissions'), findsOneWidget);
    expect(find.text('Save changes'), findsOneWidget);
  });
}
