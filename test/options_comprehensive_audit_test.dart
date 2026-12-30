import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/core/stream_cache.dart';
import 'package:meditime/core/stream_utils.dart';
import 'package:meditime/core/utils.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/notifiers/calendar_notifier.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/lazy_treatment_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/subscription_service.dart';

class _FakeFirestoreService extends Fake implements FirestoreService {
  @override
  Stream<List<CaregiverProfile>> getCaregiverProfilesStream(String userId) {
    return Stream<List<CaregiverProfile>>.value(const []);
  }

  @override
  Future<List<CaregiverProfile>> getCaregiverProfiles(String userId) async {
    return const [];
  }
}

class _FakeLazyTreatmentService extends Fake implements LazyTreatmentService {
  @override
  void clearCache() {}
}

class _FakeSubscriptionService extends Fake implements SubscriptionService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Options comprehensive persistence & validation', () {
    test('toggles every preference ON/OFF and persists across reload', () async {
      final service = PreferenceService();
      final notifier = PreferenceNotifier(service);
      await notifier.loadPreferences();

      await notifier.setThemeMode('dark');
      await notifier.setInterfaceStyle('modern');
      await notifier.setEnableScrollFade(false);
      await notifier.setCalendarFormat('monthly');
      await notifier.setLanguageCode('pt');
      await notifier.setHighContrast(true);
      await notifier.setLargeText(true);
      await notifier.setLargeButtons(true);
      await notifier.setShowCardBorder(true);
      await notifier.setSimplifiedInterface(true);
      await notifier.setReminderMode(DoseReminderMode.alarm);
      await notifier.setSnoozeDuration(25);
      await notifier.setHideMedicineNameOnLockScreen(true);
      await notifier.setMidiVoiceSpeed(1.2);
      await notifier.setMidiVoiceAutoRead('always');
      await notifier.setMidiResponseStyle('concise');
      await notifier.setMidiVoice('pt-br-neural', 'pt-BR');
      await notifier.setAnimalModeType('clinica'); // legacy alias

      final reloaded = PreferenceNotifier(service);
      await reloaded.loadPreferences();

      expect(reloaded.themeMode, 'dark');
      expect(reloaded.interfaceStyle, 'modern');
      expect(reloaded.enableScrollFade, isFalse);
      expect(reloaded.calendarFormat, 'monthly');
      expect(reloaded.languageCode, 'pt');
      expect(reloaded.highContrast, isTrue);
      expect(reloaded.largeText, isTrue);
      expect(reloaded.largeButtons, isTrue);
      expect(reloaded.showCardBorder, isTrue);
      expect(reloaded.simplifiedInterface, isTrue);
      expect(reloaded.reminderMode, DoseReminderMode.alarm);
      expect(reloaded.snoozeDuration, 25);
      expect(reloaded.hideMedicineNameOnLockScreen, isTrue);
      expect(reloaded.midiVoiceSpeed, closeTo(1.2, 0.001));
      expect(reloaded.midiVoiceAutoRead, 'always');
      expect(reloaded.midiResponseStyle, 'concise');
      expect(reloaded.midiVoiceName, 'pt-br-neural');
      expect(reloaded.midiVoiceLocale, 'pt-BR');
      expect(reloaded.animalModeType, 'veterinaria');
      expect(reloaded.alarmSoundTitle, 'Alarme do telefone (Padrão)');
    });

    test('rapidly toggles Caregiver and Animal modes without split-brain', () async {
      final service = PreferenceService();
      final prefNotifier = PreferenceNotifier(service);
      final caregiverNotifier = CaregiverNotifier(service, _FakeFirestoreService());
      await prefNotifier.loadPreferences();
      await Future<void>.delayed(const Duration(milliseconds: 30));

      final ops = <Future<void>>[];
      for (var i = 0; i < 15; i++) {
        ops.add(prefNotifier.setAnimalMode(i.isEven, manageAlarms: false));
        ops.add(caregiverNotifier.setCaregiverModeActive(i.isOdd));
      }
      await Future.wait(ops);

      final animalDisk = await service.getAnimalModeActive();
      final caregiverDisk = await service.getCaregiverModeActive();
      expect(animalDisk && caregiverDisk, isFalse);
    });

    test('loadPreferences does not overwrite concurrent newer mutation', () async {
      final service = PreferenceService();
      await service.saveLanguageCode('es');
      await service.saveShowCardBorder(false);

      final notifier = PreferenceNotifier(service);
      final loadFuture = notifier.loadPreferences();
      await notifier.setLanguageCode('en');
      await notifier.setShowCardBorder(true);
      await loadFuture;

      expect(notifier.languageCode, 'en');
      expect(notifier.showCardBorder, isTrue);
    });

    test('disposing notifiers mid-flight throws zero errors', () async {
      final service = PreferenceService();
      final prefNotifier = PreferenceNotifier(service);
      final caregiverNotifier = CaregiverNotifier(service, _FakeFirestoreService());
      final calendarNotifier = CalendarNotifier(
        _FakeLazyTreatmentService(),
        _FakeFirestoreService(),
      );

      final f1 = prefNotifier.setHighContrast(true);
      final f2 = caregiverNotifier.setIncludeLocationInNotifications(false);
      prefNotifier.dispose();
      caregiverNotifier.dispose();
      calendarNotifier.dispose();

      await Future.wait([f1, f2]);
    });
  });

  group('Caregiver & Animal sub-preferences separation and startup race', () {
    test('separates animal and caregiver includeLocation & notifyDoses keys', () async {
      final service = PreferenceService();
      final caregiver = CaregiverNotifier(service, _FakeFirestoreService());
      await Future<void>.delayed(const Duration(milliseconds: 30));

      await caregiver.setCaregiverModeActive(true);
      await caregiver.setIncludeLocationInNotifications(false);
      await caregiver.setNotifyPatientDoses(false);

      expect(await service.getCaregiverIncludeLocation(), isFalse);
      expect(await service.getCaregiverNotifyPatientDoses(), isFalse);
      expect(await service.getAnimalIncludeLocation(), isTrue);
      expect(await service.getAnimalNotifyDoses(), isTrue);

      await caregiver.onAnimalModeToggled(true);
      expect(caregiver.includeLocationInNotifications, isTrue);
      expect(caregiver.notifyPatientDoses, isTrue);

      await caregiver.setIncludeLocationInNotifications(false);
      expect(await service.getAnimalIncludeLocation(), isFalse);
    });

    test('hidePersonalProfile with 0 profiles flags empty state instead of falling back', () async {
      final service = PreferenceService();
      final caregiver = CaregiverNotifier(service, _FakeFirestoreService());
      await Future<void>.delayed(const Duration(milliseconds: 30));

      await caregiver.setHidePersonalProfile(true, isAnimalMode: true);
      expect(
        caregiver.isPersonalProfileHiddenWithNoProfiles(isAnimalMode: true),
        isTrue,
      );
      expect(
        caregiver.isPersonalProfileHiddenWithNoProfiles(isAnimalMode: false),
        isTrue,
      );
    });

    test('CaregiverNotifier enforces downgrade even if onSubscriptionChanged ran before load', () async {
      SharedPreferences.setMockInitialValues({
        'caregiver_mode_active': true,
        'animal_mode_active': false,
        'last_applied_plan_id': 'free',
      });
      final service = PreferenceService();
      final prefNotifier = PreferenceNotifier(service);
      final caregiver = CaregiverNotifier(service, _FakeFirestoreService());
      final sub = SubscriptionNotifier()..setTestState(isPremium: false);

      // Call immediately before _loadPreferences completes
      caregiver.onSubscriptionChanged(
        userId: 'u1',
        subscription: sub,
        subscriptionService: _FakeSubscriptionService(),
        preferenceNotifier: prefNotifier,
      );

      await Future<void>.delayed(const Duration(milliseconds: 120));
      expect(caregiver.isCaregiverModeActive, isFalse);
    });
  });

  group('Notification payload parsing & stream resilience', () {
    test('parseNotificationPayload preserves med name and profileId separately', () {
      const activePayload =
          'active_notification|user1|doc1|2026-01-01T08:00:00|profile_42|Amoxicilina%20500mg';
      final parsedActive = NotificationService.parseNotificationPayload(activePayload);
      expect(parsedActive.userId, 'user1');
      expect(parsedActive.docId, 'doc1');
      expect(parsedActive.profileId, 'profile_42');
      expect(parsedActive.nombreMedicamento, 'Amoxicilina 500mg');

      const legacyPayload =
          'active_notification|user1|doc1|2026-01-01T08:00:00|profile_99';
      final parsedLegacy = NotificationService.parseNotificationPayload(
        legacyPayload,
        cachedParams: {'nombreMedicamento': 'Losartán 50mg'},
      );
      expect(parsedLegacy.profileId, 'profile_99');
      expect(parsedLegacy.nombreMedicamento, 'Losartán 50mg');
    });

    test('StreamCache cancels upstream subscription when last listener cancels', () async {
      var cancelled = false;
      final cache = StreamCache<String, int>();
      final controller = StreamController<int>(
        onCancel: () {
          cancelled = true;
        },
      );

      final stream = cache.getStream('k1', () => controller.stream);
      // Before subscribing, no upstream listener is leaked
      expect(cache.cacheSize, 0);

      final sub = stream.listen((_) {});
      expect(cache.cacheSize, 1);

      await sub.cancel();
      await Future<void>.delayed(Duration.zero);
      expect(cancelled, isTrue);
      expect(cache.cacheSize, 0);
    });

    test('combineLatestLists survives individual stream errors without hanging', () async {
      final c1 = StreamController<List<String>>();
      final c2 = StreamController<List<String>>();

      final emitted = <List<List<String>>>[];
      final sub = combineLatestLists([c1.stream, c2.stream]).listen(emitted.add);

      c1.add(['a']);
      c2.addError(Exception('boom'));
      await Future<void>.delayed(Duration.zero);

      expect(emitted.length, 1);
      expect(emitted.first, [
        ['a'],
        <String>[],
      ]);

      await sub.cancel();
      await c1.close();
      await c2.close();
    });
  });

  group('Localization helper & Portuguese validation', () {
    test('resolveAppLocalizations and resolveDateLocale cover es, en, pt', () {
      expect(resolveAppLocalizations('es').optionsLanguage, 'Idioma');
      expect(resolveAppLocalizations('en').optionsLanguage, 'Language');
      expect(resolveAppLocalizations('pt').accessibilityTitle, 'Acessibilidade');

      expect(resolveDateLocale(null, languageCode: 'es'), 'es_ES');
      expect(resolveDateLocale(null, languageCode: 'en'), 'en_US');
      expect(resolveDateLocale(null, languageCode: 'pt'), 'pt_BR');
    });

    test('AppUtils.isValidName accepts Portuguese diacritics', () {
      expect(AppUtils.isValidName('João Conceição'), isTrue);
      expect(AppUtils.isValidName('Andréa Müller'), isTrue);
      expect(AppUtils.isValidName('Inês Açucena'), isTrue);
    });
  });
}
