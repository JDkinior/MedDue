import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/screens/onboarding/onboarding_widgets.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/theme/app_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('PreferenceNotifier.applyOnboardingSettings', () {
    test('persists and notifies all extended personalization settings',
        () async {
      final service = PreferenceService();
      final notifier = PreferenceNotifier(service);
      await notifier.loadPreferences();
      await Future<void>.delayed(Duration.zero);

      var notifications = 0;
      notifier.addListener(() => notifications++);

      await notifier.applyOnboardingSettings(
        reminderMode: DoseReminderMode.active,
        interfaceStyle: 'modern',
        simplifiedInterface: true,
        largeText: true,
        highContrast: true,
        largeButtons: true,
        themeMode: 'dark',
        calendarFormat: 'biweekly',
        snoozeDuration: 15,
        hideMedicineNameOnLockScreen: true,
        animalModeType: 'veterinaria',
      );

      expect(notifications, equals(1));
      expect(notifier.reminderMode, equals(DoseReminderMode.active));
      expect(notifier.notificationModeActive, isTrue);
      expect(notifier.interfaceStyle, equals('modern'));
      expect(notifier.simplifiedInterface, isTrue);
      expect(notifier.largeText, isTrue);
      expect(notifier.largeButtons, isTrue);
      expect(notifier.highContrast, isTrue);
      expect(notifier.themeMode, equals('dark'));
      expect(notifier.calendarFormat, equals('biweekly'));
      expect(notifier.snoozeDuration, equals(15));
      expect(notifier.hideMedicineNameOnLockScreen, isTrue);
      expect(notifier.animalModeType, equals('veterinaria'));

      // Verifica persistencia real en SharedPreferences
      expect(await service.getReminderMode(), equals(DoseReminderMode.active));
      expect(await service.getInterfaceStyle(), equals('modern'));
      expect(await service.getSimplifiedInterface(), isTrue);
      expect(await service.getLargeText(), isTrue);
      expect(await service.getLargeButtons(), isTrue);
      expect(await service.getHighContrast(), isTrue);
      expect(await service.getThemeMode(), equals('dark'));
      expect(await service.getCalendarFormat(), equals('biweekly'));
      expect(await service.getSnoozeDuration(), equals(15));
      expect(await service.getHideMedicineNameOnLockScreen(), isTrue);
      expect(await service.getAnimalModeType(), equals('veterinaria'));
    });

    test('normalizes legacy clinica animalModeType to veterinaria', () async {
      SharedPreferences.setMockInitialValues({
        'animal_mode_type': 'clinica',
      });
      final service = PreferenceService();
      expect(await service.getAnimalModeType(), equals('veterinaria'));
      await service.saveAnimalModeType('clinica');
      expect(await service.getAnimalModeType(), equals('veterinaria'));
    });

    test('remains backwards compatible when optional parameters are omitted',
        () async {
      final service = PreferenceService();
      final notifier = PreferenceNotifier(service);
      await notifier.loadPreferences();
      await notifier.setThemeMode('light');
      await notifier.setCalendarFormat('monthly');

      await notifier.applyOnboardingSettings(
        reminderMode: DoseReminderMode.alarm,
        interfaceStyle: 'classic',
        simplifiedInterface: false,
        largeText: false,
        highContrast: false,
      );

      expect(notifier.themeMode, equals('light'));
      expect(notifier.calendarFormat, equals('monthly'));
      expect(notifier.reminderMode, equals(DoseReminderMode.alarm));
      expect(notifier.interfaceStyle, equals('classic'));
      expect(notifier.simplifiedInterface, isFalse);
      expect(notifier.largeButtons, isFalse);
    });
  });

  group('Onboarding widgets Break UI & responsiveness', () {
    for (final brightness in [Brightness.light, Brightness.dark]) {
      testWidgets(
        'renders widgets cleanly at 320px width and 1.3x text scale (${brightness.name})',
        (tester) async {
          final isDark = brightness == Brightness.dark;
          AppTheme.updateThemeColors(isDark);

          tester.view.physicalSize = const Size(320, 800);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          int? jumpedStep;
          bool cardTapped = false;

          await tester.pumpWidget(
            MaterialApp(
              theme: isDark ? AppTheme.getDarkTheme() : AppTheme.getLightTheme(),
              home: MediaQuery(
                data: const MediaQueryData(
                  size: Size(320, 800),
                  textScaler: TextScaler.linear(1.3),
                ),
                child: Scaffold(
                  body: SingleChildScrollView(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        OnboardingProgressHeader(
                          currentIndex: 2,
                          totalSteps: 5,
                          accentColor: AppTheme.primaryColor,
                          showBackButton: true,
                          showCloseButton: false,
                          allowStepJump: true,
                          onBack: () {},
                          onStepSelected: (i) => jumpedStep = i,
                        ),
                        const SizedBox(height: 12),
                        const LiveInterfacePreviewCard(
                          screen: OnboardingPreviewScreen.recipes,
                          themeMode: 'light',
                          interfaceStyle: 'modern',
                          calendarFormat: 'weekly',
                          accentColor: Color(0xFF004AC6),
                          userName: 'Jorge',
                        ),
                        const SizedBox(height: 12),
                        const LiveInterfacePreviewCard(
                          screen: OnboardingPreviewScreen.calendar,
                          themeMode: 'light',
                          interfaceStyle: 'classic',
                          calendarFormat: 'monthly',
                          accentColor: Color(0xFF004AC6),
                        ),
                        const SizedBox(height: 12),
                        LiveInterfacePreviewCard(
                          screen: OnboardingPreviewScreen.adherence,
                          themeMode: isDark ? 'dark' : 'light',
                          interfaceStyle: 'modern',
                          calendarFormat: 'weekly',
                          accentColor: AppTheme.primaryColor,
                        ),
                        const SizedBox(height: 12),
                        const LiveInterfacePreviewCard(
                          screen: OnboardingPreviewScreen.reminders,
                          themeMode: 'dark',
                          interfaceStyle: 'modern',
                          calendarFormat: 'weekly',
                          accentColor: Color(0xFF004AC6),
                          reminderMode: DoseReminderMode.alarm,
                          snoozeDuration: 15,
                        ),
                        const SizedBox(height: 12),
                        OnboardingOptionCard(
                          isSelected: true,
                          onTap: () => cardTapped = true,
                          icon: HugeIcons.strokeRoundedShield01,
                          color: const Color(0xFF8B62D4),
                          isPro: true,
                          title: 'Soy Cuidador / Familiar',
                          subtitle:
                              'Gestiona las tomas de tus familiares o pacientes con perfiles separados.',
                          footerWidget: const Text(
                            'Familiar / Clínico',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 120,
                          child: CustomPaint(
                            painter: OnboardingWavesPainter(
                              animationValue: 0.35,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        PermissionStatusPill(
                          icon: HugeIcons.strokeRoundedNotification01,
                          title: 'Notificaciones',
                          subtitle:
                              'Recibe avisos puntuales para tus medicamentos.',
                          isGranted: false,
                          accentColor: AppTheme.primaryColor,
                          onEnable: () {},
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.text('3/5'), findsNothing);
          expect(find.text('Hola, Jorge'), findsOneWidget);
          expect(find.text('octubre de 2026'), findsOneWidget);
          expect(find.text('Tu desempeño general'), findsOneWidget);
          expect(find.text('Tomar Dosis'), findsOneWidget);
          expect(find.text('PRO'), findsOneWidget);
          expect(find.text('Familiar / Clínico'), findsOneWidget);
          expect(find.text('Notificaciones'), findsOneWidget);
          expect(
            find.text('Recibe avisos puntuales para tus medicamentos.'),
            findsOneWidget,
          );

          final caregiverFinder = find.text('Soy Cuidador / Familiar');
          await tester.ensureVisible(caregiverFinder);
          await tester.pumpAndSettle();
          await tester.tap(caregiverFinder);
          await tester.pumpAndSettle();
          expect(cardTapped, isTrue);

          // Verifica que tocar un segmento en OnboardingProgressHeader dispare onStepSelected
          final headerFinder = find.byType(OnboardingProgressHeader);
          await tester.ensureVisible(headerFinder);
          await tester.pumpAndSettle();
          final firstSegment = find.descendant(
            of: headerFinder,
            matching: find.byType(GestureDetector),
          );
          expect(firstSegment, findsWidgets);
          await tester.tap(firstSegment.at(1));
          await tester.pumpAndSettle();
          expect(jumpedStep, equals(0));
        },
      );
    }
  });
}
