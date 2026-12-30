import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/shared/accesibilidad_page.dart';
import 'package:meditime/screens/shared/diseno_apariencia_page.dart';
import 'package:meditime/screens/shared/idioma_opciones_page.dart';
import 'package:meditime/screens/shared/midi_opciones_page.dart';
import 'package:meditime/screens/shared/modo_animales_opciones_page.dart';
import 'package:meditime/screens/shared/modo_cuidador_opciones_page.dart';
import 'package:meditime/screens/shared/opciones_page.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/frosted_glass_bottom_sheet.dart';
import 'package:meditime/widgets/primary_button.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';
import 'package:firebase_auth/firebase_auth.dart';

class _FakeAuthService extends Fake implements AuthService {
  @override
  User? get currentUser => null;
}

class _FakeFirestoreService extends Fake implements FirestoreService {}

Widget _wrap({
  required Widget child,
  required PreferenceNotifier pref,
  CaregiverNotifier? caregiver,
  SubscriptionNotifier? sub,
  Locale locale = const Locale('es'),
  bool dark = false,
  double textScale = 1.0,
}) {
  final effectiveCaregiver =
      caregiver ?? CaregiverNotifier(PreferenceService(), _FakeFirestoreService());
  final effectiveSub = sub ?? SubscriptionNotifier();
  final showBorder = pref.showCardBorder || pref.highContrast;
  final isModern = pref.interfaceStyle == 'modern';

  return MultiProvider(
    providers: [
      ChangeNotifierProvider<PreferenceNotifier>.value(value: pref),
      ChangeNotifierProvider<CaregiverNotifier>.value(value: effectiveCaregiver),
      ChangeNotifierProvider<SubscriptionNotifier>.value(value: effectiveSub),
      Provider<AuthService>.value(value: _FakeAuthService()),
    ],
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: dark
          ? AppTheme.getDarkTheme(
              highContrast: pref.highContrast,
              showCardBorder: showBorder,
              largeButtons: pref.largeButtons,
              isModern: isModern,
            )
          : AppTheme.getLightTheme(
              highContrast: pref.highContrast,
              showCardBorder: showBorder,
              largeButtons: pref.largeButtons,
              isModern: isModern,
            ),
      builder: (_, widget) => MediaQuery(
        data: MediaQueryData(
          size: const Size(360, 800),
          textScaler: TextScaler.linear(textScale),
        ),
        child: widget!,
      ),
      home: child,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('ARB 100% key parity across ES / EN / PT', () {
    test('all three ARB files contain identical non-metadata key sets', () {
      Map<String, dynamic> load(String path) =>
          jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

      final es = load('lib/l10n/app_es.arb');
      final en = load('lib/l10n/app_en.arb');
      final pt = load('lib/l10n/app_pt.arb');

      final esKeys = es.keys.where((k) => !k.startsWith('@')).toSet();
      final enKeys = en.keys.where((k) => !k.startsWith('@')).toSet();
      final ptKeys = pt.keys.where((k) => !k.startsWith('@')).toSet();

      expect(enKeys.difference(esKeys), isEmpty);
      expect(esKeys.difference(enKeys), isEmpty);
      expect(ptKeys.difference(esKeys), isEmpty);
      expect(esKeys.difference(ptKeys), isEmpty);
    });
  });

  group('Language switching & localized settings screens', () {
    testWidgets('IdiomaOpcionesPage shows confirmation snackbar in NEW language immediately',
        (tester) async {
      final pref = PreferenceNotifier(PreferenceService());
      await pref.loadPreferences();
      await tester.pumpWidget(_wrap(child: const IdiomaOpcionesPage(), pref: pref));
      await tester.pumpAndSettle();

      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();

      expect(pref.languageCode, 'en');
      expect(
        find.text(lookupAppLocalizations(const Locale('en')).languageChangedSnackbar),
        findsOneWidget,
      );
      expect(find.text('Idioma actualizado correctamente.'), findsNothing);
    });

    testWidgets('Settings pages render localized EN and PT headers without Spanish leftovers',
        (tester) async {
      final pref = PreferenceNotifier(PreferenceService());
      await pref.loadPreferences();
      await pref.setLanguageCode('en');

      for (final entry in <String, Widget>{
        'Accessibility': const AccesibilidadPage(),
        'Design & Appearance': const DisenoAparienciaPage(),
        'AI Assistant (Midi)': const MidiOpcionesPage(),
        'Caregiver Mode': const ModoCuidadorOpcionesPage(),
        'Animal Mode (Veterinary)': const ModoAnimalesOpcionesPage(),
      }.entries) {
        await tester.pumpWidget(
          _wrap(child: entry.value, pref: pref, locale: const Locale('en')),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));
        expect(find.text(entry.key), findsWidgets);
      }

      await tester.pumpWidget(
        _wrap(
          child: const AccesibilidadPage(),
          pref: pref,
          locale: const Locale('pt'),
        ),
      );
      await tester.pump();
      expect(find.text('Acessibilidade'), findsOneWidget);
      expect(find.text('Borda nos cartões'), findsOneWidget);
    });

    testWidgets('OpcionesPage hides Midi tile when simplifiedInterface is ON',
        (tester) async {
      final pref = PreferenceNotifier(PreferenceService());
      await pref.loadPreferences();
      await pref.setSimplifiedInterface(true);

      await tester.pumpWidget(_wrap(child: const OpcionesPage(), pref: pref));
      await tester.pumpAndSettle();

      expect(find.text('Asistente IA (Midi)'), findsNothing);

      await pref.setSimplifiedInterface(false);
      await tester.pumpAndSettle();
      expect(find.text('Asistente IA (Midi)'), findsOneWidget);
    });
  });

  group('showCardBorder, largeButtons, and largeText visual contracts', () {
    testWidgets('FrostedGlassBottomSheet keeps visible border in Modern mode when showCardBorder is ON',
        (tester) async {
      final pref = PreferenceNotifier(PreferenceService());
      await pref.loadPreferences();
      await pref.setInterfaceStyle('modern');
      await pref.setShowCardBorder(true);

      await tester.pumpWidget(
        _wrap(
          pref: pref,
          child: const Scaffold(
            body: FrostedGlassBottomSheet(child: Text('Sheet Body')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final container = tester.widget<Container>(
        find.descendant(
          of: find.byType(FrostedGlassBottomSheet),
          matching: find.byType(Container),
        ).first,
      );
      final decoration = container.decoration as BoxDecoration;
      final border = decoration.border as Border;
      expect(border.top.color, AppTheme.resolvePalette(isDark: false).borderColor);
    });

    testWidgets('SettingsVisualOptionCard omits unselected border when showCardBorder is OFF',
        (tester) async {
      final pref = PreferenceNotifier(PreferenceService());
      await pref.loadPreferences();
      await pref.setShowCardBorder(false);

      await tester.pumpWidget(
        _wrap(
          pref: pref,
          child: Scaffold(
            body: Row(
              children: [
                SettingsVisualOptionCard(
                  preview: const Icon(Icons.light_mode),
                  title: 'Light',
                  subtitle: 'Day',
                  isSelected: false,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final animContainer = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      final dec = animContainer.decoration as BoxDecoration;
      expect(dec.border, isNull);
    });

    testWidgets('PrimaryButton grows cleanly when largeButtons is ON',
        (tester) async {
      final pref = PreferenceNotifier(PreferenceService());
      await pref.loadPreferences();
      await pref.setLargeButtons(false);

      await tester.pumpWidget(
        _wrap(
          pref: pref,
          child: Scaffold(
            body: PrimaryButton(text: 'Continuar', onPressed: () {}),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final normalHeight = tester.getSize(find.byType(PrimaryButton)).height;

      await pref.setLargeButtons(true);
      await tester.pumpAndSettle();
      final largeHeight = tester.getSize(find.byType(PrimaryButton)).height;

      expect(largeHeight, greaterThan(normalHeight));
      expect(largeHeight, greaterThanOrEqualTo(64));
    });

    testWidgets('Settings screens have zero RenderFlex overflows at 1.3x textScale on 320px width',
        (tester) async {
      tester.view.physicalSize = const Size(320, 740);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final pref = PreferenceNotifier(PreferenceService());
      await pref.loadPreferences();
      await pref.setLargeText(true);
      await pref.setLargeButtons(true);
      await pref.setShowCardBorder(true);

      for (final screen in const [
        OpcionesPage(),
        AccesibilidadPage(),
        DisenoAparienciaPage(),
        IdiomaOpcionesPage(),
      ]) {
        await tester.pumpWidget(
          _wrap(child: screen, pref: pref, textScale: 1.3),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));
        expect(tester.takeException(), isNull);
      }
    });
  });
}
