import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/widgets/estado_vista.dart';
import 'package:meditime/enums/view_state.dart';
import 'package:meditime/widgets/reports/evolution_details_sheet.dart';
import 'package:meditime/widgets/reports/full_history_sheet.dart';
import 'package:meditime/widgets/reports/full_treatment_breakdown_sheet.dart';
import 'package:meditime/widgets/reports/streak_celebration_sheet.dart';
import 'package:meditime/widgets/subscription/qr_invite_card.dart';
import 'package:meditime/widgets/treatment_form/indefinite_treatment_info.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app(
  Widget child, {
  required PreferenceNotifier pref,
  SubscriptionNotifier? sub,
  Locale locale = const Locale('en'),
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<PreferenceNotifier>.value(value: pref),
      if (sub != null) ChangeNotifierProvider<SubscriptionNotifier>.value(value: sub),
    ],
    child: MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Scaffold(body: child),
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

  testWidgets('EvolutionDetailsSheet renders fully in English', (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    await tester.pump(const Duration(milliseconds: 50));

    final evolutionData = {
      'details': <Map<String, dynamic>>[
        {
          'label': 'Jul',
          'fullLabel': 'July 2026',
          'compliance': 69.0,
          'tomadas': 40,
          'programadas': 58,
          'omitidas': 15,
          'notificadas': 2,
          'aplazadas': 1,
        },
        {
          'label': 'Sep',
          'fullLabel': 'September 2026',
          'compliance': 0.0,
          'tomadas': 0,
          'programadas': 0,
          'omitidas': 0,
          'notificadas': 0,
          'aplazadas': 0,
        },
      ],
    };

    await tester.pumpWidget(
      _app(
        EvolutionDetailsSheet(
          tratamientos: const [],
          evolutionData: evolutionData,
          intervalName: 'All-Time',
        ),
        pref: pref,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Adherence Evolution'), findsOneWidget);
    expect(find.text('Compliance breakdown by period'), findsOneWidget);
    expect(find.text('Average'), findsOneWidget);
    expect(find.text('Highest'), findsOneWidget);
    expect(find.text('Lowest'), findsOneWidget);
    expect(find.text('Breakdown by date / period'), findsOneWidget);
    expect(find.text('40 of 58 doses taken'), findsOneWidget);
    expect(find.text('No doses'), findsOneWidget);
    expect(find.text('0 scheduled doses'), findsOneWidget);
    expect(find.textContaining('omitidas'), findsNothing);
    expect(find.textContaining('Evolución'), findsNothing);
  });

  testWidgets('FullHistorySheet renders filters, statuses, and dates in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    await tester.pump(const Duration(milliseconds: 50));

    final entries = <Map<String, dynamic>>[
      {
        'treatmentName': 'TROMICINA',
        'presentation': 'Jarabes',
        'time': DateTime(2026, 10, 30, 12, 14),
        'status': DoseStatus.notificada,
      },
      {
        'treatmentName': 'TROMICINA',
        'presentation': 'Jarabes',
        'time': DateTime(2026, 10, 29, 12, 14),
        'status': DoseStatus.tomada,
      },
      {
        'treatmentName': 'IVERMECTINA',
        'presentation': 'Gotas',
        'time': DateTime(2026, 10, 28, 8, 0),
        'status': DoseStatus.omitida,
      },
      {
        'treatmentName': 'ACETAMINOFEN',
        'presentation': 'Sobres',
        'time': DateTime(2026, 10, 27, 8, 0),
        'status': DoseStatus.aplazada,
      },
    ];

    await tester.pumpWidget(
      _app(
        FullHistorySheet(
          tratamientos: const [],
          rawEntries: entries,
        ),
        pref: pref,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Dose History'), findsOneWidget);
    expect(find.text('4 doses recorded'), findsOneWidget);
    expect(find.text('All'), findsWidgets);
    expect(find.text('Notified'), findsNWidgets(2));
    expect(find.text('Taken'), findsNWidgets(2));
    expect(find.text('Missed'), findsNWidgets(2));
    expect(find.text('Snoozed'), findsNWidgets(2));
    expect(find.text('Historial de tomas'), findsNothing);
    expect(find.text('Notificada'), findsNothing);
    expect(find.text('Tomada'), findsNothing);
  });

  testWidgets('FullTreatmentBreakdownSheet renders filters in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    await tester.pump(const Duration(milliseconds: 50));

    final now = DateTime.now();
    await tester.pumpWidget(
      _app(
        FullTreatmentBreakdownSheet(
          tratamientos: const [],
          dateRange: {
            'start': now.subtract(const Duration(days: 7)),
            'end': now,
          },
        ),
        pref: pref,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('0 treatments in this period'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('High (≥80%)'), findsOneWidget);
    expect(find.text('Medium (50-79%)'), findsOneWidget);
    expect(find.text('Low (<50%)'), findsOneWidget);
    expect(find.text('No treatments recorded with this filter.'), findsOneWidget);
  });

  testWidgets('StreakCelebrationSheet renders streak labels in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    await tester.pump(const Duration(milliseconds: 50));

    await tester.pumpWidget(
      _app(
        const StreakCelebrationSheet(racha: 5, tratamientos: []),
        pref: pref,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ACTIVE STREAK'), findsOneWidget);
    expect(find.text('5 DAYS'), findsOneWidget);
    expect(find.text('Consistency ignited!'), findsOneWidget);
    expect(find.text("This week's chain"), findsOneWidget);
    expect(find.textContaining('Flawless Week'), findsOneWidget);
    expect(find.text('CONTINUE!'), findsOneWidget);
    expect(find.text('¡CONTINUAR!'), findsNothing);
  });

  testWidgets('TeamAccessSheet localizes Veterinary role chips in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    final sub = SubscriptionNotifier();
    sub.setTestState(
      isPremium: true,
      tier: 'vet_clinic',
      planId: 'vet_clinic',
      maxSeats: 10,
      inviteCode: 'MD-TEST-1234',
    );
    await tester.pump(const Duration(milliseconds: 50));

    await tester.pumpWidget(
      _app(
        const TeamAccessSheet(),
        pref: pref,
        sub: sub,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Veterinarian'), findsOneWidget);
    expect(find.text('Assistant'), findsOneWidget);
    expect(find.text('Reception'), findsOneWidget);
    expect(find.text('Veterinario'), findsNothing);
    expect(find.text('Auxiliar'), findsNothing);
    expect(find.text('Recepción'), findsNothing);
  });

  testWidgets('IndefiniteTreatmentInfo & EstadoVista render in English',
      (tester) async {
    final pref = PreferenceNotifier(PreferenceService());
    await tester.pump(const Duration(milliseconds: 50));

    await tester.pumpWidget(
      _app(
        Column(
          children: [
            const IndefiniteTreatmentInfo(),
            EstadoVista(
              state: ViewState.error,
              onRetry: () {},
              child: const SizedBox.shrink(),
            ),
          ],
        ),
        pref: pref,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Indefinite Treatment'), findsOneWidget);
    expect(
      find.text('An unexpected error occurred. Please try again.'),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);
    expect(find.text('Tratamiento Indefinido'), findsNothing);
  });
}
