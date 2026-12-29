import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/shared/diseno_apariencia_page.dart';
import 'package:meditime/screens/shared/opciones_page.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/theme/app_theme.dart';

class _FakeFirestoreService extends Fake implements FirestoreService {}

class _FakeAuthService extends Fake implements AuthService {
  @override
  User? get currentUser => null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppTheme.updateThemeColors(false);
  });

  group('Regresión: modo veterinario persistido con modo animales desactivado', () {
    test('CaregiverNotifier sanitiza modeType=veterinario a familiar cuando animal_mode_active es false', () async {
      SharedPreferences.setMockInitialValues({
        'animal_mode_active': false,
        'caregiver_mode_active': false,
        'caregiver_mode_type': 'veterinario',
      });

      final prefService = PreferenceService();
      final caregiverNotifier = CaregiverNotifier(prefService, _FakeFirestoreService());

      // Esperar a que _loadPreferences() termine
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(caregiverNotifier.modeType, CaregiverModeType.familiar);
      expect(await prefService.getCaregiverModeType(), 'familiar');

      // La paleta resuelta con isAnimalMode=false debe ser estándar azul
      final palette = AppTheme.resolvePalette(
        isDark: false,
        isAnimalMode: false,
        isCaregiverMode: caregiverNotifier.isCaregiverModeActive,
      );
      expect(palette.variant, AppThemeVariant.standard);
      expect(palette.primaryColor, const Color(0xFF004AC6));
    });

    test('CaregiverNotifier desactiva caregiver_mode_active si animal_mode_active también está activo', () async {
      SharedPreferences.setMockInitialValues({
        'animal_mode_active': true,
        'caregiver_mode_active': true,
        'caregiver_mode_type': 'veterinario',
      });

      final prefService = PreferenceService();
      final caregiverNotifier = CaregiverNotifier(prefService, _FakeFirestoreService());

      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(caregiverNotifier.isCaregiverModeActive, isFalse);
      expect(await prefService.getCaregiverModeActive(), isFalse);
      expect(caregiverNotifier.modeType, CaregiverModeType.veterinario);
    });
  });

  group('Transiciones de AppTheme y exclusividad mutua', () {
    test('Alterna limpiamente entre estándar, animal y cuidador', () {
      AppTheme.updateThemeColors(false, isAnimalMode: false, isCaregiverMode: false);
      expect(AppTheme.currentPalette.variant, AppThemeVariant.standard);
      expect(AppTheme.primaryColor, const Color(0xFF004AC6));

      AppTheme.updateThemeColors(false, isAnimalMode: true, isCaregiverMode: false);
      expect(AppTheme.currentPalette.variant, AppThemeVariant.animal);
      expect(AppTheme.primaryColor, const Color(0xFF389E6A));
      expect(AppTheme.currentIsCaregiverMode, isFalse);

      AppTheme.updateThemeColors(false, isAnimalMode: false, isCaregiverMode: true);
      expect(AppTheme.currentPalette.variant, AppThemeVariant.caregiver);
      expect(AppTheme.primaryColor, const Color(0xFF8B62D4));
      expect(AppTheme.currentIsAnimalMode, isFalse);
      expect(AppTheme.currentIsCaregiverMode, isTrue);

      // Si ambos llegan true, animal gana y cuidador se fuerza a false
      AppTheme.updateThemeColors(true, isAnimalMode: true, isCaregiverMode: true);
      expect(AppTheme.currentPalette.variant, AppThemeVariant.animal);
      expect(AppTheme.currentIsAnimalMode, isTrue);
      expect(AppTheme.currentIsCaregiverMode, isFalse);

      // Regreso limpio a estándar
      AppTheme.updateThemeColors(false, isAnimalMode: false, isCaregiverMode: false);
      expect(AppTheme.currentPalette.variant, AppThemeVariant.standard);
      expect(AppTheme.primaryColor, const Color(0xFF004AC6));
      expect(AppTheme.backgroundColor, const Color(0xFFF8F9FF));
    });

    test('getLightTheme y getDarkTheme son independientes de currentIsDark y del otro brillo', () {
      // Estado global en dark + animal
      AppTheme.updateThemeColors(true, isAnimalMode: true, isCaregiverMode: false);

      final lightStandard = AppTheme.getLightTheme(
        highContrast: false,
        isAnimalMode: false,
        isCaregiverMode: false,
      );
      expect(lightStandard.brightness, Brightness.light);
      expect(lightStandard.scaffoldBackgroundColor, const Color(0xFFF8F9FF));
      expect(lightStandard.extension<AppThemePalette>()!.variant, AppThemeVariant.standard);
      expect(lightStandard.extension<AppThemePalette>()!.primaryColor, const Color(0xFF004AC6));

      // Estado global en light + standard
      AppTheme.updateThemeColors(false, isAnimalMode: false, isCaregiverMode: false);

      final darkCaregiver = AppTheme.getDarkTheme(
        highContrast: false,
        isAnimalMode: false,
        isCaregiverMode: true,
      );
      expect(darkCaregiver.brightness, Brightness.dark);
      expect(darkCaregiver.scaffoldBackgroundColor, const Color(0xFF14111B));
      expect(darkCaregiver.extension<AppThemePalette>()!.variant, AppThemeVariant.caregiver);
      expect(darkCaregiver.extension<AppThemePalette>()!.primaryColor, const Color(0xFF8B62D4));
    });

    test('Alto contraste en claro y oscuro y retorno limpio al desactivar', () {
      AppTheme.updateThemeColors(false, highContrast: true, isAnimalMode: true);
      expect(AppTheme.backgroundColor, const Color(0xFFFFFFFF));
      expect(AppTheme.primaryTextColor, const Color(0xFF000000));
      expect(AppTheme.currentHighContrast, isTrue);

      AppTheme.updateThemeColors(true, highContrast: true, isCaregiverMode: true);
      expect(AppTheme.backgroundColor, const Color(0xFF000000));
      expect(AppTheme.primaryTextColor, const Color(0xFFFFFFFF));

      AppTheme.updateThemeColors(false, highContrast: false, isAnimalMode: false, isCaregiverMode: false);
      expect(AppTheme.currentHighContrast, isFalse);
      expect(AppTheme.backgroundColor, const Color(0xFFF8F9FF));
      expect(AppTheme.primaryTextColor, const Color(0xFF0B1C30));
    });
  });

  group('AppThemePalette ThemeExtension', () {
    test('Soporta igualdad, hashCode, copyWith y lerp', () {
      final standardLight = AppTheme.resolvePalette(isDark: false);
      final standardLightCopy = AppTheme.resolvePalette(isDark: false);
      final animalDark = AppTheme.resolvePalette(isDark: true, isAnimalMode: true);

      expect(standardLight, equals(standardLightCopy));
      expect(standardLight.hashCode, equals(standardLightCopy.hashCode));
      expect(standardLight == animalDark, isFalse);

      final overridden = standardLight.copyWith(primaryColor: const Color(0xFF123456));
      expect(overridden.primaryColor, const Color(0xFF123456));
      expect(overridden.backgroundColor, standardLight.backgroundColor);

      final lerpedStart = standardLight.lerp(animalDark, 0.0);
      expect(lerpedStart.primaryColor, standardLight.primaryColor);
      expect(lerpedStart.variant, AppThemeVariant.standard);

      final lerpedMid = standardLight.lerp(animalDark, 0.5);
      expect(
        lerpedMid.primaryColor,
        Color.lerp(standardLight.primaryColor, animalDark.primaryColor, 0.5),
      );
      expect(lerpedMid.variant, AppThemeVariant.animal);
      expect(lerpedMid.isDark, isTrue);

      final lerpedEnd = standardLight.lerp(animalDark, 1.0);
      expect(lerpedEnd.primaryColor, animalDark.primaryColor);
      expect(lerpedEnd.backgroundColor, animalDark.backgroundColor);
    });

    testWidgets('AppTheme.of(context) devuelve la paleta reactiva del ThemeData', (tester) async {
      late AppThemePalette captured;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.getLightTheme(isAnimalMode: true),
          home: Builder(
            builder: (context) {
              captured = AppTheme.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(captured.variant, AppThemeVariant.animal);
      expect(captured.primaryColor, const Color(0xFF389E6A));

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.getDarkTheme(
            isAnimalMode: false,
            isCaregiverMode: true,
          ),
          home: Builder(
            builder: (context) {
              captured = AppTheme.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(captured.variant, AppThemeVariant.caregiver);
      expect(captured.isDark, isTrue);
      expect(captured.primaryColor, const Color(0xFF8B62D4));
    });
  });

  group('Limpieza de sesión sin perder preferencias de dispositivo', () {
    test('clearSessionState limpia modos de cuenta pero preserva brillo, contraste y estilo', () async {
      SharedPreferences.setMockInitialValues({
        'theme_mode_string': 'dark',
        'high_contrast_active': true,
        'interface_style_string': 'modern',
        'caregiver_mode_active': true,
        'caregiver_mode_type': 'veterinario',
        'animal_mode_active': true,
        'animal_mode_type': 'veterinaria',
        'caregiver_active_profile': 'pet_1',
        'animal_active_profile': 'pet_1',
      });

      final prefService = PreferenceService();
      await prefService.clearSessionState();

      // Preferencias del dispositivo preservadas
      expect(await prefService.getThemeMode(), 'dark');
      expect(await prefService.getHighContrast(), isTrue);
      expect(await prefService.getInterfaceStyle(), 'modern');

      // Modos de cuenta/plan reseteados
      expect(await prefService.getCaregiverModeActive(), isFalse);
      expect(await prefService.getCaregiverModeType(), 'familiar');
      expect(await prefService.getAnimalModeActive(), isFalse);
      expect(await prefService.getAnimalModeType(), 'individual');
      expect(await prefService.getCaregiverActiveProfile(), isNull);
      expect(await prefService.getAnimalActiveProfile(), isNull);
    });

    test('CaregiverNotifier.reset y PreferenceNotifier.resetSessionModes limpian estado en memoria', () async {
      SharedPreferences.setMockInitialValues({
        'theme_mode_string': 'dark',
        'high_contrast_active': true,
        'interface_style_string': 'modern',
        'caregiver_mode_active': false,
        'caregiver_mode_type': 'veterinario',
        'animal_mode_active': true,
        'animal_mode_type': 'veterinaria',
      });

      final prefService = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefService);
      final caregiverNotifier = CaregiverNotifier(prefService, _FakeFirestoreService());

      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(prefNotifier.isAnimalMode, isTrue);
      expect(prefNotifier.animalModeType, 'veterinaria');
      expect(caregiverNotifier.modeType, CaregiverModeType.veterinario);

      caregiverNotifier.reset();
      prefNotifier.resetSessionModes();

      expect(caregiverNotifier.isCaregiverModeActive, isFalse);
      expect(caregiverNotifier.modeType, CaregiverModeType.familiar);
      expect(caregiverNotifier.activeProfileId, isNull);
      expect(caregiverNotifier.managedProfiles, isEmpty);

      expect(prefNotifier.isAnimalMode, isFalse);
      expect(prefNotifier.animalModeType, 'individual');
      // Preferencias del dispositivo intactas
      expect(prefNotifier.themeMode, 'dark');
      expect(prefNotifier.highContrast, isTrue);
      expect(prefNotifier.interfaceStyle, 'modern');
    });
  });

  group('Regresión UI: cambio en vivo Claro <-> Oscuro en Opciones y Diseño', () {
    testWidgets('Actualiza Scaffold, AppBar y const SettingsSectionHeader sin salir al menú principal', (tester) async {
      SharedPreferences.setMockInitialValues({
        'theme_mode_string': 'light',
        'interface_style_string': 'modern',
      });

      final prefService = PreferenceService();
      final prefNotifier = PreferenceNotifier(prefService);
      final caregiverNotifier = CaregiverNotifier(prefService, _FakeFirestoreService());
      final subscriptionNotifier = SubscriptionNotifier();

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<AuthService>.value(value: _FakeAuthService()),
            ChangeNotifierProvider<PreferenceNotifier>.value(value: prefNotifier),
            ChangeNotifierProvider<CaregiverNotifier>.value(value: caregiverNotifier),
            ChangeNotifierProvider<SubscriptionNotifier>.value(value: subscriptionNotifier),
          ],
          child: Selector2<PreferenceNotifier, CaregiverNotifier,
              ({String themeModeStr, ThemeMode themeModeEnum, bool highContrast, bool isAnimal, bool isCaregiver})>(
            selector: (_, pref, caregiver) => (
              themeModeStr: pref.themeMode,
              themeModeEnum: pref.themeModeEnum,
              highContrast: pref.highContrast,
              isAnimal: pref.isAnimalMode,
              isCaregiver: caregiver.isCaregiverModeActive && !pref.isAnimalMode,
            ),
            builder: (context, config, _) {
              final isDark = config.themeModeStr == 'dark' ||
                  (config.themeModeStr == 'system' &&
                      MediaQuery.platformBrightnessOf(context) == Brightness.dark);
              AppTheme.updateThemeColors(
                isDark,
                highContrast: config.highContrast,
                isAnimalMode: config.isAnimal,
                isCaregiverMode: config.isCaregiver,
              );
              return MaterialApp(
                theme: AppTheme.getLightTheme(
                  highContrast: config.highContrast,
                  isAnimalMode: config.isAnimal,
                  isCaregiverMode: config.isCaregiver,
                  isModern: true,
                ),
                darkTheme: AppTheme.getDarkTheme(
                  highContrast: config.highContrast,
                  isAnimalMode: config.isAnimal,
                  isCaregiverMode: config.isCaregiver,
                  isModern: true,
                ),
                themeMode: config.themeModeEnum,
                home: const OpcionesPage(),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Estado inicial Claro en OpcionesPage
      expect(tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor, const Color(0xFFF8F9FF));
      expect(tester.widget<Text>(find.text('General y Personalización')).style?.color, const Color(0xFF0B1C30));

      // Navegar a Diseño y Apariencia
      await tester.tap(find.text('Diseño y Apariencia'));
      await tester.pumpAndSettle();
      expect(find.byType(DisenoAparienciaPage), findsOneWidget);

      // Cambiar a Oscuro
      await tester.tap(find.text('Oscuro'));
      await tester.pumpAndSettle();

      // Verificar inmediatamente en DisenoAparienciaPage
      expect(tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor, const Color(0xFF111318));
      expect(tester.widget<Text>(find.text('Tema y Navegación')).style?.color, const Color(0xFFE2E2E9));

      // Volver a OpcionesPage (sin salir al menú principal)
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();
      expect(find.byType(OpcionesPage), findsOneWidget);

      // Verificar inmediatamente en OpcionesPage
      expect(tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor, const Color(0xFF111318));
      expect(tester.widget<AppBar>(find.byType(AppBar)).foregroundColor, const Color(0xFFE2E2E9));
      expect(tester.widget<Text>(find.text('General y Personalización')).style?.color, const Color(0xFFE2E2E9));

      // Volver a Diseño y Apariencia y cambiar a Claro
      await tester.tap(find.text('Diseño y Apariencia'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Claro'));
      await tester.pumpAndSettle();

      expect(tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor, const Color(0xFFF8F9FF));
      expect(tester.widget<Text>(find.text('Tema y Navegación')).style?.color, const Color(0xFF0B1C30));

      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();

      expect(tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor, const Color(0xFFF8F9FF));
      expect(tester.widget<AppBar>(find.byType(AppBar)).foregroundColor, const Color(0xFF0B1C30));
      expect(tester.widget<Text>(find.text('General y Personalización')).style?.color, const Color(0xFF0B1C30));
    });
  });
}
