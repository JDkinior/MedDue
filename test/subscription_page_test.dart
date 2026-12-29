import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/subscription/subscription_page.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/subscription_service.dart';
import 'package:meditime/widgets/subscription/qr_invite_card.dart';

class _FakeAuthService extends Fake implements AuthService {}

class _FakeSubscriptionService extends Fake implements SubscriptionService {}

Widget _buildTestApp({
  required SubscriptionNotifier notifier,
  double width = 412,
  double height = 915,
  double textScale = 1.0,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<SubscriptionNotifier>.value(value: notifier),
      Provider<AuthService>(create: (_) => _FakeAuthService()),
      Provider<SubscriptionService>(create: (_) => _FakeSubscriptionService()),
    ],
    child: MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(
          size: Size(width, height),
          textScaler: TextScaler.linear(textScale),
        ),
        child: const SubscriptionPage(),
      ),
    ),
  );
}

void main() {
  group('SubscriptionPage Redesign Tests', () {
    testWidgets('shows Personal & Family plans by default and switches to Enterprise', (tester) async {
      final notifier = SubscriptionNotifier();
      await tester.pumpWidget(_buildTestApp(notifier: notifier));
      await tester.pumpAndSettle();

      expect(find.text('MEDDUE PRO'), findsOneWidget);
      expect(find.text('Pro Personal'), findsOneWidget);
      expect(find.text('Pro Familiar'), findsOneWidget);
      expect(find.text('Veterinarias'), findsNothing);

      await tester.tap(find.text('Empresas'));
      await tester.pumpAndSettle();

      expect(find.text('Veterinarias'), findsOneWidget);
      expect(find.text('Clínicas'), findsOneWidget);
      expect(find.text('Hospitales'), findsOneWidget);
    });

    testWidgets('switches billing cycle between annual and monthly', (tester) async {
      final notifier = SubscriptionNotifier();
      await tester.pumpWidget(_buildTestApp(notifier: notifier));
      await tester.pumpAndSettle();

      // Default is Pro Family annual
      expect(find.text('Continuar · \$89.900 / año'), findsOneWidget);

      await tester.tap(find.text('Mensual'));
      await tester.pumpAndSettle();

      expect(find.text('Continuar · \$11.900 / mes'), findsOneWidget);
    });

    testWidgets('top bar has icon-only QR button and opens RedeemInviteSheet with explanation', (tester) async {
      final notifier = SubscriptionNotifier();
      await tester.pumpWidget(_buildTestApp(notifier: notifier));
      await tester.pumpAndSettle();

      expect(find.text('Canjear QR'), findsNothing);
      expect(find.text('¿Te invitaron con un QR o código? Activar aquí'), findsNothing);

      await tester.tap(find.byKey(const Key('redeem_qr_button')));
      await tester.pumpAndSettle();

      expect(find.byType(RedeemInviteSheet), findsOneWidget);
      expect(find.text('Únete con un código QR'), findsOneWidget);
      expect(find.textContaining('grupo familiar o una empresa'), findsOneWidget);
      expect(find.text('Escanear código QR'), findsOneWidget);
    });

    testWidgets('shows active multi-user team card and opens TeamAccessSheet with QR', (tester) async {
      final notifier = SubscriptionNotifier()
        ..setTestState(
          isPremium: true,
          tier: 'annual',
          planId: 'vet_clinic',
          maxSeats: 10,
          inviteCode: 'MD-7K9P-2X4M',
          organizationName: 'Veterinaria San Roque',
          members: [
            SubscriptionMember(
              email: 'dra.lopez@vet.com',
              role: 'Veterinario',
              status: 'active',
              invitedAt: DateTime(2026, 12, 20),
            ),
          ],
          expiresAt: DateTime(2027, 12, 20),
        );

      await tester.pumpWidget(_buildTestApp(notifier: notifier));
      await tester.pumpAndSettle();

      expect(find.text('ACTIVA'), findsOneWidget);
      expect(find.text('MedDue Veterinarias'), findsOneWidget);
      expect(find.text('Veterinaria San Roque'), findsOneWidget);
      expect(find.text('2 de 10 cupos utilizados'), findsOneWidget);

      await tester.tap(find.text('Acceso Multiusuario (QR y Correo)'));
      await tester.pumpAndSettle();

      expect(find.byType(TeamAccessSheet), findsOneWidget);
      expect(find.byType(QrCodeMatrixWidget), findsOneWidget);
      expect(find.text('MD-7K9P-2X4M'), findsOneWidget);
      expect(find.text('dra.lopez@vet.com'), findsOneWidget);
    });

    testWidgets('renders cleanly on narrow 320px screen with 1.2x text scale', (tester) async {
      tester.view.physicalSize = const Size(320, 720);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final notifier = SubscriptionNotifier();
      await tester.pumpWidget(_buildTestApp(
        notifier: notifier,
        width: 320,
        height: 720,
        textScale: 1.2,
      ));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });

  group('SubscriptionService invite code helpers', () {
    test('normalizes raw and deep-link QR invite codes', () {
      expect(
        SubscriptionService.normalizeInviteCode('  md-7k9p-2x4m  '),
        'MD-7K9P-2X4M',
      );
      expect(
        SubscriptionService.normalizeInviteCode('meddue://invite/MD-7K9P-2X4M'),
        'MD-7K9P-2X4M',
      );
    });
  });
}
