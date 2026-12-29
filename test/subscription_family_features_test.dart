import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/subscription_service.dart';

void main() {
  group('SubscriptionMember', () {
    test('serializes and deserializes displayName and missed-dose alert fields', () {
      final invitedAt = DateTime(2026, 12, 25, 10, 30);
      final member = SubscriptionMember(
        uid: 'uid-abuelo-123',
        email: 'Abuelo@Familia.com ',
        role: 'Familiar',
        status: 'active',
        invitedAt: invitedAt,
        displayName: ' Abuelo Carlos ',
        alertOnMissedDose: true,
        missedDoseDelayMinutes: 30,
      );

      final map = member.toMap();
      expect(map['uid'], 'uid-abuelo-123');
      expect(map['email'], 'abuelo@familia.com');
      expect(map['displayName'], 'Abuelo Carlos');
      expect(map['alertOnMissedDose'], isTrue);
      expect(map['missedDoseDelayMinutes'], 30);

      final restored = SubscriptionMember.fromMap(map);
      expect(restored.uid, 'uid-abuelo-123');
      expect(restored.email, 'abuelo@familia.com');
      expect(restored.displayName, 'Abuelo Carlos');
      expect(restored.alertOnMissedDose, isTrue);
      expect(restored.missedDoseDelayMinutes, 30);
      expect(restored.isActive, isTrue);
    });

    test('provides safe defaults for legacy Firestore maps', () {
      final legacy = SubscriptionMember.fromMap({
        'email': 'tio@familia.com',
        'role': 'Cuidador',
        'status': 'invited',
        'invitedAt': '2026-12-01T08:00:00.000',
      });

      expect(legacy.uid, isNull);
      expect(legacy.displayName, isNull);
      expect(legacy.alertOnMissedDose, isFalse);
      expect(legacy.missedDoseDelayMinutes, 15);
    });

    test('copyWith supports clearing displayName', () {
      final member = SubscriptionMember(
        email: 'abuela@familia.com',
        role: 'Familiar',
        status: 'active',
        invitedAt: DateTime(2026, 12, 20),
        displayName: 'Abuela Rosa',
        alertOnMissedDose: true,
        missedDoseDelayMinutes: 45,
      );

      final cleared = member.copyWith(clearDisplayName: true);
      expect(cleared.displayName, isNull);
      expect(cleared.alertOnMissedDose, isTrue);
      expect(cleared.missedDoseDelayMinutes, 45);
    });
  });

  group('SubscriptionService invite links', () {
    test('buildInviteLink returns normalized HTTPS invite URL', () {
      expect(
        SubscriptionService.buildInviteLink('md-1234-abcd'),
        'https://meddue.app/invite/MD-1234-ABCD',
      );
    });

    test('normalizeInviteCode supports HTTPS, HTTP, custom scheme, and raw code', () {
      expect(
        SubscriptionService.normalizeInviteCode('https://meddue.app/invite/MD-1234-ABCD'),
        'MD-1234-ABCD',
      );
      expect(
        SubscriptionService.normalizeInviteCode(
          'https://meddue.app/invite/md-1234-abcd/?utm_source=whatsapp',
        ),
        'MD-1234-ABCD',
      );
      expect(
        SubscriptionService.normalizeInviteCode('http://meddue.app/invite/md-9999-zz88'),
        'MD-9999-ZZ88',
      );
      expect(
        SubscriptionService.normalizeInviteCode('meddue://invite/MD-1234-ABCD'),
        'MD-1234-ABCD',
      );
      expect(
        SubscriptionService.normalizeInviteCode('  md-1234-abcd  '),
        'MD-1234-ABCD',
      );
    });
  });

  group('PreferenceService missed-dose caregiver alerts', () {
    test('persists alertOnMissedDose and delay minutes with safe defaults', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();

      expect(await prefs.getCaregiverAlertOnMissedDose(reload: false), isTrue);
      expect(await prefs.getCaregiverMissedDoseDelay(reload: false), 15);

      await prefs.saveCaregiverAlertOnMissedDose(false);
      await prefs.saveCaregiverMissedDoseDelay(5);

      expect(await prefs.getCaregiverAlertOnMissedDose(reload: false), isFalse);
      expect(await prefs.getCaregiverMissedDoseDelay(reload: false), 5);
    });
  });

  group('Plan capability matrix', () {
    test('SubscriptionPlans enforce strict mode boundaries per plan', () {
      expect(SubscriptionPlans.proPersonal.canUseAnimalHome, isTrue);
      expect(SubscriptionPlans.proPersonal.canUseAnimalClinic, isFalse);
      expect(SubscriptionPlans.proPersonal.canUseCaregiverMode, isFalse);

      expect(SubscriptionPlans.proFamily.canUseCaregiverFamiliar, isTrue);
      expect(SubscriptionPlans.proFamily.canUseCaregiverClinical, isFalse);
      expect(SubscriptionPlans.proFamily.canUseAnimalHome, isTrue);
      expect(SubscriptionPlans.proFamily.canUseAnimalClinic, isFalse);

      expect(SubscriptionPlans.vetClinic.canUseAnimalClinic, isTrue);
      expect(SubscriptionPlans.vetClinic.canUseAnimalHome, isTrue);
      expect(SubscriptionPlans.vetClinic.canUseCaregiverMode, isFalse);

      expect(SubscriptionPlans.clinicPro.canUseCaregiverClinical, isTrue);
      expect(SubscriptionPlans.clinicPro.canUseCaregiverFamiliar, isTrue);
      expect(SubscriptionPlans.clinicPro.canUseAnimalMode, isFalse);

      expect(SubscriptionPlans.hospitalEnterprise.canUseCaregiverClinical, isTrue);
      expect(SubscriptionPlans.hospitalEnterprise.canUseCaregiverFamiliar, isTrue);
      expect(SubscriptionPlans.hospitalEnterprise.canUseAnimalMode, isFalse);
    });

    test('SubscriptionNotifier gates capabilities when free or expired', () {
      final notifier = SubscriptionNotifier();

      notifier.setTestState(isPremium: false, planId: SubscriptionPlans.hospitalEnterprise.id);
      expect(notifier.canUseCaregiverMode, isFalse);
      expect(notifier.canUseCaregiverClinical, isFalse);
      expect(notifier.canUseAnimalMode, isFalse);

      notifier.setTestState(isPremium: true, planId: SubscriptionPlans.proFamily.id, maxSeats: 5);
      expect(notifier.canUseCaregiverMode, isTrue);
      expect(notifier.canUseCaregiverFamiliar, isTrue);
      expect(notifier.canUseCaregiverClinical, isFalse);
      expect(notifier.canUseAnimalHome, isTrue);
      expect(notifier.canUseAnimalClinic, isFalse);

      notifier.setTestState(isPremium: true, planId: SubscriptionPlans.vetClinic.id, maxSeats: 10);
      expect(notifier.canUseCaregiverMode, isFalse);
      expect(notifier.canUseAnimalClinic, isTrue);

      notifier.setTestState(isPremium: true, planId: SubscriptionPlans.clinicPro.id, maxSeats: 15);
      expect(notifier.canUseCaregiverClinical, isTrue);
      expect(notifier.canUseAnimalMode, isFalse);
    });
  });

  group('Shared workspace persistence', () {
    test('PreferenceService saves and clears workspace owner, multi-user flag, and last plan', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();

      expect(await prefs.getWorkspaceOwnerUid(reload: false), isNull);
      expect(await prefs.getIsMultiUserWorkspace(reload: false), isFalse);
      expect(await prefs.getLastAppliedPlanId(reload: false), isNull);

      await prefs.saveWorkspaceOwnerUid('owner-vet-1');
      await prefs.saveIsMultiUserWorkspace(true);
      await prefs.saveLastAppliedPlanId(SubscriptionPlans.vetClinic.id);

      expect(await prefs.getWorkspaceOwnerUid(reload: false), 'owner-vet-1');
      expect(await prefs.getIsMultiUserWorkspace(reload: false), isTrue);
      expect(
        await prefs.getLastAppliedPlanId(reload: false),
        SubscriptionPlans.vetClinic.id,
      );

      await prefs.saveWorkspaceOwnerUid(null);
      await prefs.saveIsMultiUserWorkspace(false);
      await prefs.saveLastAppliedPlanId('free');

      expect(await prefs.getWorkspaceOwnerUid(reload: false), isNull);
      expect(await prefs.getIsMultiUserWorkspace(reload: false), isFalse);
      expect(await prefs.getLastAppliedPlanId(reload: false), 'free');
    });

    test('FirestoreService.activeWorkspaceOwnerUid updates and clears cleanly', () {
      FirestoreService.activeWorkspaceOwnerUid = 'clinic-owner-99';
      expect(FirestoreService.activeWorkspaceOwnerUid, 'clinic-owner-99');

      FirestoreService.activeWorkspaceOwnerUid = null;
      expect(FirestoreService.activeWorkspaceOwnerUid, isNull);
    });

    test('PreferenceService.getHidePersonalProfile defaults to false and persists changes', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();

      expect(await prefs.getHidePersonalProfile(reload: false), isFalse);

      await prefs.saveHidePersonalProfile(true);
      expect(await prefs.getHidePersonalProfile(reload: false), isTrue);

      await prefs.saveHidePersonalProfile(false);
      expect(await prefs.getHidePersonalProfile(reload: false), isFalse);
    });
  });
}
