import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/screens/tutorial/tutorial_guide_viewer_page.dart';
import 'package:meditime/screens/tutorial/tutorial_models.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/widgets/tutorial_tooltip.dart';
import 'package:firebase_auth/firebase_auth.dart';

class _FakeAuthService extends Fake implements AuthService {
  @override
  User? get currentUser => null;
}

void main() {
  group('Tutorial persistence & catalog', () {
    test('persists completed tutorial modules per user', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();

      expect(
        await prefs.hasTutorialModuleBeenCompleted('u1', 'caregiver'),
        isFalse,
      );

      await prefs.markTutorialModuleCompleted('u1', 'caregiver');
      await prefs.markTutorialModuleCompleted('u1', 'pro');

      expect(
        await prefs.hasTutorialModuleBeenCompleted('u1', 'caregiver'),
        isTrue,
      );
      expect(
        await prefs.hasTutorialModuleBeenCompleted('u1', 'animals'),
        isFalse,
      );
      expect(
        await prefs.getCompletedTutorialModules(
          'u1',
          ['core', 'caregiver', 'animals', 'pro'],
        ),
        {'caregiver', 'pro'},
      );
    });

    test('TutorialCatalog provides 4 modules with 4 slides each', () {
      final modules = TutorialCatalog.buildModules();
      expect(modules.length, 4);
      expect(
        modules.map((m) => m.id).toSet(),
        {
          TutorialModuleId.core,
          TutorialModuleId.caregiver,
          TutorialModuleId.animals,
          TutorialModuleId.pro,
        },
      );
      for (final m in modules) {
        expect(m.slides.length, 4);
      }
    });
  });

  group('TutorialTooltip responsiveness', () {
    for (final brightness in [Brightness.light, Brightness.dark]) {
      testWidgets(
        'renders cleanly at 320px and 1.3x text scale (${brightness.name})',
        (tester) async {
          await tester.binding.setSurfaceSize(const Size(320, 640));
          addTearDown(() => tester.binding.setSurfaceSize(null));

          await tester.pumpWidget(
            MaterialApp(
              theme: ThemeData(brightness: brightness),
              home: MediaQuery(
                data: const MediaQueryData(
                  size: Size(320, 640),
                  textScaler: TextScaler.linear(1.3),
                ),
                child: const Scaffold(
                  body: Center(
                    child: TutorialTooltip(
                      icon: HugeIcons.strokeRoundedShield01,
                      category: 'MODO CUIDADOR',
                      accentColor: Color(0xFF8B62D4),
                      title: 'Selector de Perfil y Pacientes',
                      description:
                          'Alterna rápidamente entre Mi Perfil, Vista General o cada familiar.',
                      stepNumber: 3,
                      totalSteps: 12,
                    ),
                  ),
                ),
              ),
            ),
          );

          await tester.pumpAndSettle();
          expect(find.text('MODO CUIDADOR'), findsOneWidget);
          expect(find.text('Siguiente'), findsOneWidget);
          expect(tester.takeException(), isNull);
        },
      );
    }
  });

  group('TutorialGuideViewerPage', () {
    testWidgets('advances through slides and shows ¡Entendido! on last slide',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 720));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final module = TutorialCatalog.byId(TutorialModuleId.animals);

      await tester.pumpWidget(
        Provider<AuthService>(
          create: (_) => _FakeAuthService(),
          child: MaterialApp(
            home: TutorialGuideViewerPage(module: module),
          ),
        ),
      );

      expect(find.text(module.slides.first.title), findsOneWidget);

      for (int i = 0; i < module.slides.length - 1; i++) {
        await tester.tap(find.text('Siguiente'));
        await tester.pumpAndSettle();
      }

      expect(find.text(module.slides.last.title), findsOneWidget);
      expect(find.text('¡Entendido!'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
