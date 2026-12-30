import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:meditime/core/auth_error_l10n.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/screens/auth/register_page.dart';
import 'package:meditime/screens/medication/editar_tratamiento_page.dart';
import 'package:meditime/screens/shared/loading_screen.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/chat_follow_up_suggester.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/widgets/chat/midi_report_sheet.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAuthService extends Fake implements AuthService {}

Widget _localizedApp(
  Widget child, {
  Locale locale = const Locale('en'),
  PreferenceNotifier? pref,
}) {
  final content = MaterialApp(
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: child,
  );
  if (pref == null) return content;
  return ChangeNotifierProvider<PreferenceNotifier>.value(
    value: pref,
    child: content,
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

  testWidgets('LoadingScreen renders in English with no Spanish leaks',
      (tester) async {
    await tester.pumpWidget(_localizedApp(const LoadingScreen()));
    await tester.pump();

    expect(find.text('Loading user data...'), findsOneWidget);
    expect(find.textContaining('Cargando'), findsNothing);
  });

  testWidgets('RegisterPage legal footer renders in English', (tester) async {
    await tester.pumpWidget(
      Provider<AuthService>.value(
        value: _FakeAuthService(),
        child: _localizedApp(const RegisterPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.textContaining('By signing up', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('Terms of Use'), findsOneWidget);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(
      find.textContaining('Al registrarte', findRichText: true),
      findsNothing,
    );
    expect(find.text('Términos de Uso'), findsNothing);
    expect(find.text('Política de Privacidad'), findsNothing);
  });

  test('localizeAuthError translates AuthService errors into EN and PT', () {
    final en = resolveAppLocalizations('en');
    final pt = resolveAppLocalizations('pt');

    expect(
      localizeAuthError(
        en,
        'Inicio de sesión con Google cancelado o sin respuesta.',
      ),
      'Google sign-in was canceled or received no response.',
    );
    expect(
      localizeAuthError(
        pt,
        'Inicio de sesión con Google cancelado o sin respuesta.',
      ),
      'Login com o Google cancelado ou sem resposta.',
    );
    expect(
      localizeAuthError(en, 'No hay ninguna sesión activa.'),
      'There is no active session.',
    );
    expect(
      localizeAuthError(
        en,
        'Contraseña incorrecta. Por favor, verifica tus credenciales.',
      ),
      'Incorrect password. Please verify your credentials.',
    );
    expect(
      localizeAuthError(
        en,
        'Error al iniciar sesión: network-request-failed',
      ),
      'Error signing in: network-request-failed',
    );
    expect(
      localizeAuthError(
        en,
        'Error al eliminar la cuenta (requires-recent-login): Fallo de autenticación',
      ),
      'Error deleting account (requires-recent-login): Authentication failure',
    );
  });

  testWidgets('MidiReportSheet renders all labels and chips in English',
      (tester) async {
    await tester.pumpWidget(
      _localizedApp(
        const Scaffold(
          body: MidiReportSheet(
            userId: 'u1',
            midiMessage: 'Sample reply',
            userPrompt: 'Sample prompt',
            appMode: 'personal',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Report an issue with Midi'), findsOneWidget);
    expect(find.text('What went wrong?'), findsOneWidget);
    expect(find.text('Incorrect information'), findsOneWidget);
    expect(find.text('Dose / schedule error'), findsOneWidget);
    expect(find.text('Voice issue'), findsOneWidget);
    expect(find.text('App bug'), findsOneWidget);
    expect(find.text('Other'), findsOneWidget);
    expect(find.text('Additional details (optional)'), findsOneWidget);
    expect(find.text('Submit report'), findsOneWidget);
    expect(find.textContaining('Reportar error'), findsNothing);
    expect(find.textContaining('Información incorrecta'), findsNothing);
  });

  group('ChatFollowUpSuggester localization', () {
    test('returns English suggestions for modes and triggers', () {
      final rx = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Confirm details.',
        isAnimalMode: false,
        isCaregiverMode: false,
        hasPrescriptionCard: true,
        languageCode: 'en',
      );
      expect(rx.first, contains('interactions'));

      final petRx = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Ready.',
        isAnimalMode: true,
        isCaregiverMode: false,
        activeProfileName: 'Max',
        hasPrescriptionCard: true,
        languageCode: 'en',
      );
      expect(petRx.first, contains('Max'));
      expect(petRx.first, contains('weight'));

      final chart = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Here is your chart.',
        isAnimalMode: false,
        isCaregiverMode: false,
        hasAdherenceChart: true,
        languageCode: 'en',
      );
      expect(chart, contains('Which doses have I missed?'));

      final toxic = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'That medication can be toxic for cats.',
        isAnimalMode: true,
        isCaregiverMode: false,
        languageCode: 'en',
      );
      expect(toxic, contains('View pet treatments'));

      final dose = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Your next dose is pending at 2 PM.',
        isAnimalMode: false,
        isCaregiverMode: false,
        languageCode: 'en',
      );
      expect(dose, contains('Mark dose as taken'));
      expect(dose, contains('Snooze 30 minutes'));

      final stock = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'You have 3 pills remaining in your box.',
        isAnimalMode: false,
        isCaregiverMode: false,
        languageCode: 'en',
      );
      expect(stock, contains('When does my treatment end?'));

      final caregiver = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Happy to help.',
        isAnimalMode: false,
        isCaregiverMode: true,
        languageCode: 'en',
      );
      expect(caregiver, contains('Remind me of the 5 rights'));
    });

    test('returns Portuguese suggestions for defaults and triggers', () {
      final personal = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Posso ajudar.',
        isAnimalMode: false,
        isCaregiverMode: false,
        languageCode: 'pt',
      );
      expect(personal, contains('Quais doses tenho hoje?'));

      final caregiver = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Posso ajudar.',
        isAnimalMode: false,
        isCaregiverMode: true,
        languageCode: 'pt',
      );
      expect(caregiver, contains('Lembrar os 5 certos'));
    });
  });

  testWidgets('EditarTratamientoPage renders all sections in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    await tester.pump(const Duration(milliseconds: 50));

    final treatment = Tratamiento(
      id: 't1',
      nombreMedicamento: 'Ibuprofen',
      presentacion: 'Comprimidos',
      duracion: '7 días',
      cantidadActual: 10,
      cantidadTotalCaja: 20,
      dosisPorToma: 1,
      horaPrimeraDosis: const TimeOfDay(hour: 8, minute: 0),
      intervaloDosis: const Duration(hours: 8),
      prescriptionAlarmId: 101,
      fechaInicioTratamiento: DateTime(2026, 12, 30),
      fechaFinTratamiento: DateTime(2027, 1, 6),
    );

    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      _localizedApp(
        EditarTratamientoPage(tratamiento: treatment),
        pref: pref,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Edit Treatment'), findsOneWidget);
    expect(find.text('Medication'), findsOneWidget);
    expect(find.text('Medication name'), findsOneWidget);
    expect(find.text('Form'), findsOneWidget);
    expect(find.text('Doses & Schedule'), findsOneWidget);
    expect(find.text('3 doses/day'), findsOneWidget);
    expect(find.text('Dose per intake'), findsOneWidget);
    expect(find.text('Frequency between doses'), findsOneWidget);
    expect(find.text('Every 8 h'), findsOneWidget);
    expect(find.text('Other'), findsOneWidget);
    expect(find.text('Scheduled dose times'), findsOneWidget);
    expect(find.text('Tap to adjust'), findsOneWidget);
    expect(find.text('Dose 1'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Save Changes'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Treatment Duration'), findsOneWidget);
    expect(find.text('Continuous / indefinite treatment'), findsOneWidget);
    expect(find.text('Quantity'), findsOneWidget);
    expect(find.text('Unit'), findsOneWidget);
    expect(find.text('Days'), findsOneWidget);
    expect(find.textContaining('Ends on:'), findsOneWidget);
    expect(find.text('Inventory Tracking'), findsOneWidget);
    expect(find.text('Track inventory for this medication'), findsOneWidget);
    expect(find.text('Notes & Medical Instructions'), findsOneWidget);
    expect(find.text('Save Changes'), findsOneWidget);

    expect(find.text('Dosis y Horarios'), findsNothing);
    expect(find.text('Duración del Tratamiento'), findsNothing);
    expect(find.text('Control de Inventario'), findsNothing);
    expect(find.text('Guardar Cambios'), findsNothing);
  });
}
