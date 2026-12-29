import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Ghost Treatment Alarm Guard & Session Cleanup Tests', () {
    test('shouldAllowNotificationNavigation blocks null or different userId', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();

      // currentUserId is null
      expect(
        await NotificationService.shouldAllowNotificationNavigation(
          userId: 'user_a',
          docId: 'doc_1',
          preferenceService: prefs,
        ),
        isFalse,
      );

      // Logged in as user_b, payload belongs to user_a
      await prefs.saveCurrentUserId('user_b');
      expect(
        await NotificationService.shouldAllowNotificationNavigation(
          userId: 'user_a',
          docId: 'doc_1',
          preferenceService: prefs,
        ),
        isFalse,
      );
    });

    test('shouldAllowNotificationNavigation blocks revoked treatments', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();
      await prefs.saveCurrentUserId('user_a');
      await prefs.addRevokedTreatment('user_a', 'doc_deleted');

      expect(
        await NotificationService.shouldAllowNotificationNavigation(
          userId: 'user_a',
          docId: 'doc_deleted',
          preferenceService: prefs,
        ),
        isFalse,
      );
    });

    test('shouldAllowNotificationNavigation blocks locally completed doses', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();
      final now = DateTime.now();
      final doseTime = DateTime(now.year, now.month, now.day, 19, 0);

      await prefs.saveCurrentUserId('user_a');
      await prefs.saveLocalDoseStatus(
        userId: 'user_a',
        docId: 'doc_1',
        doseTime: doseTime,
        status: 'tomada',
      );

      expect(
        await NotificationService.shouldAllowNotificationNavigation(
          userId: 'user_a',
          docId: 'doc_1',
          doseTime: doseTime,
          preferenceService: prefs,
        ),
        isFalse,
      );
    });

    test('shouldAllowNotificationNavigation allows valid pending dose for active user', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();
      final now = DateTime.now();
      final doseTime = DateTime(now.year, now.month, now.day, 19, 0);

      await prefs.saveCurrentUserId('user_a');
      expect(
        await NotificationService.shouldAllowNotificationNavigation(
          userId: 'user_a',
          docId: 'doc_valid',
          doseTime: doseTime,
          preferenceService: prefs,
        ),
        isTrue,
      );
    });

    test('addRevokedTreatment clears schedule cache, local statuses, and pending offline actions', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();
      final now = DateTime.now();
      final doseTime = DateTime(now.year, now.month, now.day, 8, 0);

      await prefs.saveTreatmentScheduleCache({
        'userId': 'user_a',
        'docId': 'doc_1',
        'prescriptionAlarmId': 12345,
      });
      await prefs.saveTreatmentScheduleCache({
        'userId': 'user_a',
        'docId': 'doc_other',
        'prescriptionAlarmId': 67890,
      });
      await prefs.saveLocalDoseStatus(
        userId: 'user_a',
        docId: 'doc_1',
        doseTime: doseTime,
        status: 'notificada',
        queueForSync: true,
      );
      await prefs.enqueueOfflineDoseAction(
        userId: 'user_a',
        docId: 'doc_other',
        doseTimeIso: doseTime.toIso8601String(),
        status: 'tomada',
      );

      await prefs.addRevokedTreatment('user_a', 'doc_1');

      expect(await prefs.isTreatmentRevoked('user_a', 'doc_1'), isTrue);
      expect(await prefs.getTreatmentScheduleCache('user_a', 'doc_1'), isNull);
      expect(await prefs.getTreatmentScheduleCache('user_a', 'doc_other'), isNotNull);
      expect(await prefs.getLocalDoseStatuses('user_a', 'doc_1'), isEmpty);

      final pending = await prefs.getPendingOfflineDoseActions();
      expect(pending.length, 1);
      expect(pending.first['docId'], 'doc_other');
    });

    test('clearSessionState clears cross-account keys while preserving revocations and onboarding', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferenceService();

      await prefs.saveWorkspaceOwnerUid('owner_123');
      await prefs.saveIsMultiUserWorkspace(true);
      await prefs.saveCaregiverActiveProfile('prof_1');
      await prefs.saveAnimalActiveProfile('pet_1');
      await prefs.saveCaregiverProfileIds(['prof_1']);
      await prefs.saveAnimalProfileIds(['pet_1']);
      await prefs.saveLastAppliedPlanId('pro');
      await prefs.saveCachedAiTips(
        fingerprint: 'fp_1',
        tips: [
          {'title': 't', 'content': 'c'}
        ],
      );
      await prefs.addRevokedTreatment('user_a', 'doc_deleted');
      await prefs.saveOnboardingCompleted('user_a', true);

      await prefs.clearSessionState();

      expect(await prefs.getWorkspaceOwnerUid(), isNull);
      expect(await prefs.getIsMultiUserWorkspace(), isFalse);
      expect(await prefs.getCaregiverActiveProfile(), isNull);
      expect(await prefs.getAnimalActiveProfile(), isNull);
      expect(await prefs.getCaregiverProfileIds(), isEmpty);
      expect(await prefs.getAnimalProfileIds(), isEmpty);
      expect(await prefs.getLastAppliedPlanId(), isNull);
      expect(await prefs.getCachedAiTips(currentFingerprint: 'fp_1'), isNull);
      // Preserved:
      expect(await prefs.isTreatmentRevoked('user_a', 'doc_deleted'), isTrue);
      expect(await prefs.hasCompletedOnboarding('user_a'), isTrue);
    });
  });
}
