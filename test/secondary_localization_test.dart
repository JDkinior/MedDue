import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/core/legal_content.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/shared/legal_document_page.dart';
import 'package:meditime/screens/shared/modo_animales_opciones_page.dart';
import 'package:meditime/screens/subscription/subscription_page.dart';
import 'package:meditime/screens/tutorial/tutorial_hub_page.dart';
import 'package:meditime/screens/tutorial/tutorial_models.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/subscription_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAuth extends Fake implements AuthService {
  @override
  User? get currentUser => null;
}

class _FakeSubService extends Fake implements SubscriptionService {}

class _FakeFirestore extends Fake implements FirestoreService {}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('LegalContent returns 10 translated sections for es, en, and pt', () {
    final termsEs = LegalContent.termsOfServiceFor('es');
    final termsEn = LegalContent.termsOfServiceFor('en');
    final termsPt = LegalContent.termsOfServiceFor('pt');
    expect(termsEs.length, 10);
    expect(termsEn.length, 10);
    expect(termsPt.length, 10);
    expect(termsEn.first.title, isNot(equals(termsEs.first.title)));
    expect(termsPt.first.title, isNot(equals(termsEs.first.title)));

    final privEs = LegalContent.privacyPolicyFor('es');
    final privEn = LegalContent.privacyPolicyFor('en');
    final privPt = LegalContent.privacyPolicyFor('pt');
    expect(privEs.length, 10);
    expect(privEn.length, 10);
    expect(privPt.length, 10);
    expect(privEn.first.title, isNot(equals(privEs.first.title)));
    expect(privPt.first.title, isNot(equals(privEs.first.title)));

    expect(LegalContent.lastUpdatedFor('en'), 'October 11, 2026');
    expect(LegalContent.lastUpdatedFor('pt'), '11 de Outubro de 2026');
  });

  test('TutorialCatalog returns 4 modules and 16 slides per language', () {
    final es = TutorialCatalog.buildModules(languageCode: 'es');
    final en = TutorialCatalog.buildModules(languageCode: 'en');
    final pt = TutorialCatalog.buildModules(languageCode: 'pt');

    expect(es.length, 4);
    expect(en.length, 4);
    expect(pt.length, 4);
    expect(es.expand((m) => m.slides).length, 16);
    expect(en.expand((m) => m.slides).length, 16);
    expect(pt.expand((m) => m.slides).length, 16);

    expect(en.first.title, 'Essential Tour');
    expect(pt.first.title, 'Tour Essencial');
    expect(es.first.title, 'Recorrido Esencial');
    expect(en.first.slides.first.title, isNot(equals(es.first.slides.first.title)));
    expect(pt.first.slides.first.title, isNot(equals(es.first.slides.first.title)));
  });

  testWidgets('LegalDocumentPage renders localized headers in EN and PT', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PreferenceNotifier(PreferenceService()),
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LegalDocumentPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Legal & Privacy'), findsOneWidget);
    expect(find.text('Terms of Use'), findsOneWidget);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Marco Legal y Privacidad'), findsNothing);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PreferenceNotifier(PreferenceService()),
        child: const MaterialApp(
          locale: Locale('pt'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LegalDocumentPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Termos Legais e Privacidade'), findsOneWidget);
    expect(find.text('Termos de Uso'), findsOneWidget);
    expect(find.text('Política de Privacidade'), findsOneWidget);
  });

  testWidgets('SubscriptionPage catalog & active views render in English without Spanish leaks', (tester) async {
    final notifier = SubscriptionNotifier();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SubscriptionNotifier>.value(value: notifier),
          Provider<AuthService>(create: (_) => _FakeAuth()),
          Provider<SubscriptionService>(create: (_) => _FakeSubService()),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SubscriptionPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Your health, without limits'), findsOneWidget);
    expect(find.text('Business'), findsOneWidget);
    expect(find.text('Monthly'), findsOneWidget);
    expect(find.text('Choose your plan'), findsOneWidget);
    expect(find.text('1 user'), findsOneWidget);
    expect(find.text('Up to 5 users linked via QR, link, or email'), findsOneWidget);
    expect(find.textContaining('Continue ·'), findsOneWidget);
    expect(find.text('Tu salud, sin límites'), findsNothing);
    expect(find.text('Elige tu plan'), findsNothing);
    expect(find.text('Empresas'), findsNothing);
    expect(find.text('Mensual'), findsNothing);
    expect(find.text('Precios en COP · Cancela cuando quieras'), findsNothing);

    notifier.setTestState(
      isPremium: true,
      tier: 'annual',
      planId: 'pro_personal',
      maxSeats: 1,
      expiresAt: DateTime(2027, 12, 26),
    );
    await tester.pumpAndSettle();

    expect(find.text('ACTIVE'), findsOneWidget);
    expect(find.text('Change or upgrade plan'), findsOneWidget);
    expect(find.text('Switch to free plan'), findsOneWidget);
    expect(find.text('ACTIVA'), findsNothing);
    expect(find.text('Cambiar o mejorar de plan'), findsNothing);
    expect(find.text('Volver al plan gratuito'), findsNothing);
  });

  testWidgets('TutorialHubPage renders in Portuguese without Spanish leaks', (tester) async {
    final prefService = PreferenceService();
    final firestore = _FakeFirestore();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => PreferenceNotifier(prefService)),
          ChangeNotifierProvider(create: (_) => CaregiverNotifier(prefService, firestore)),
          ChangeNotifierProvider(create: (_) => SubscriptionNotifier()),
          Provider<AuthService>(create: (_) => _FakeAuth()),
        ],
        child: const MaterialApp(
          locale: Locale('pt'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TutorialHubPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tutoriais e Guias'), findsOneWidget);
    expect(find.text('Aprenda a aproveitar ao máximo o MedDue'), findsOneWidget);
    expect(find.text('Iniciar tour na tela'), findsOneWidget);
    expect(find.text('Guias por funcionalidade'), findsOneWidget);
    expect(find.text('4 passos'), findsWidgets);
    expect(find.text('Aprende a sacar el máximo provecho de MedDue'), findsNothing);
    expect(find.text('Iniciar recorrido en pantalla'), findsNothing);
    expect(find.text('Guías por funcionalidad'), findsNothing);
  });

  testWidgets('ModoAnimalesOpcionesPage inactive overview renders in English without Spanish leaks', (tester) async {
    final prefService = PreferenceService();
    final firestore = _FakeFirestore();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => PreferenceNotifier(prefService)),
          ChangeNotifierProvider(create: (_) => CaregiverNotifier(prefService, firestore)),
          ChangeNotifierProvider(create: (_) => SubscriptionNotifier()),
          Provider<AuthService>(create: (_) => _FakeAuth()),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ModoAnimalesOpcionesPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('What does Animal Mode include?'), findsOneWidget);
    expect(find.text('Veterinary green visual theme'), findsOneWidget);
    expect(find.text('Home or Veterinary Clinic Mode'), findsOneWidget);
    expect(find.text('¿Qué incluye el Modo Animales?'), findsNothing);
    expect(find.text('Activar Modo Animales'), findsNothing);
  });

  test('PDF report & adherence suggestion headers resolve cleanly in EN and PT', () {
    final en = resolveAppLocalizations('en');
    final pt = resolveAppLocalizations('pt');
    final es = resolveAppLocalizations('es');

    expect(en.pdfReportTitle, 'Adherence Report');
    expect(pt.pdfReportTitle, 'Relatório de Adesão');
    expect(es.pdfReportTitle, 'Reporte de Adherencia');
    expect(en.reportsOverallTitle, 'Your overall adherence');
    expect(pt.reportsOverallTitle, 'Sua adesão geral');
    expect(en.reportsSuggestionWatchTitle, 'Watch your schedule');
    expect(pt.reportsSuggestionWatchTitle, 'Atenção aos horários');
    expect(en.drawerSectionHomePet, 'HOME PET');
    expect(pt.drawerSectionHomePet, 'PET EM CASA');
  });
}
