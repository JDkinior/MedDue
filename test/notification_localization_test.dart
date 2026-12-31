import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/core/utils.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';

void main() {
  group('Notification Localization (ES / EN / PT)', () {
    const spanishLeaks = <String>[
      'aún no ha marcado',
      'Pasaron',
      'MedDue Dosis',
      'Alarma Despertador',
      'sin conexión',
      'Dosis pendiente',
      'Recordatorio Aplazado',
    ];

    for (final locale in const [Locale('es'), Locale('en'), Locale('pt')]) {
      test('all notif* keys are populated in ${locale.languageCode}', () async {
        final l10n = await AppLocalizations.delegate.load(locale);

        final values = <String>[
          l10n.notifChannelDosesName,
          l10n.notifChannelDosesDesc,
          l10n.notifChannelActiveName,
          l10n.notifChannelActiveDesc,
          l10n.notifChannelSnoozeName,
          l10n.notifChannelSnoozeDesc,
          l10n.notifChannelAlarmName,
          l10n.notifChannelAlarmDesc,
          l10n.notifSummaryDoses,
          l10n.notifSummaryAlarm,
          l10n.notifSummarySnoozed,
          l10n.notifMissedDefaultPet,
          l10n.notifMissedDefaultFamily,
          l10n.notifMissedAnimalTitle('Luna'),
          l10n.notifMissedHumanTitle('Juan David'),
          l10n.notifMissedAnimalBody(5, '18:01', 'Ibuprofeno', '100', 'Tablets'),
          l10n.notifMissedHumanBody(5, '18:01', 'Ibuprofeno', '100', 'Tablets'),
          l10n.notifMissedFallbackTitle('Ibuprofeno'),
          l10n.notifMissedFallbackBody,
          l10n.notifMissedFallbackProfileBody('Ibuprofeno'),
          l10n.notifFallbackMedName,
          l10n.notifEmergencyBody,
          l10n.notifSnoozeAlarmTitle,
          l10n.notifSnoozeReminderTitle,
          l10n.notifSnoozeBody('18:01'),
          l10n.notifFallbackTakeMed,
          l10n.notifFallbackGiveDoseTo('Juan David'),
          l10n.notifFallbackGiveDoseDetail('1', 'Tablets', 'Juan David'),
          l10n.notifFallbackConfirmDose,
          l10n.notifOfflineTitle,
          l10n.notifOfflineTaken,
          l10n.notifOfflineSkipped,
          l10n.notifOfflineSnoozed,
          l10n.notifOfflineProcessed,
          l10n.notifOfflineSyncLater('Done'),
          l10n.notifTestTitle,
          l10n.notifTestBody,
          l10n.notifTestCallbackTitle,
          l10n.notifTestCallbackBody,
          l10n.notifTestAction,
        ];

        for (final v in values) {
          expect(v.trim(), isNotEmpty);
        }

        if (locale.languageCode != 'es') {
          for (final v in values) {
            for (final leak in spanishLeaks) {
              expect(
                v,
                isNot(contains(leak)),
                reason:
                    'Found Spanish leak "$leak" in ${locale.languageCode} string "$v"',
              );
            }
          }
        }
      });
    }

    test('localizePresentationWithL10n translates common forms in EN and PT',
        () async {
      final en = await AppLocalizations.delegate.load(const Locale('en'));
      expect(
        AppUtils.localizePresentationWithL10n(en, 'Comprimidos'),
        en.presentationComprimidos,
      );
      expect(
        AppUtils.localizePresentationWithL10n(en, 'Cápsulas'),
        en.presentationCapsulas,
      );
      expect(
        AppUtils.localizePresentationWithL10n(en, 'Jarabes'),
        en.presentationJarabes,
      );
      expect(
        AppUtils.localizePresentationWithL10n(en, 'Gotas'),
        en.presentationGotas,
      );
      expect(
        AppUtils.localizePresentationWithL10n(en, 'Sobres'),
        en.presentationSobres,
      );
      expect(
        AppUtils.localizePresentationWithL10n(en, 'Tablets'),
        'Tablets',
      );

      final pt = await AppLocalizations.delegate.load(const Locale('pt'));
      expect(
        AppUtils.localizePresentationWithL10n(pt, 'Comprimidos'),
        pt.presentationComprimidos,
      );
      expect(
        AppUtils.localizePresentationWithL10n(pt, 'Cápsulas'),
        pt.presentationCapsulas,
      );
      expect(
        AppUtils.localizePresentationWithL10n(pt, 'Jarabes'),
        pt.presentationJarabes,
      );
      expect(
        AppUtils.localizePresentationWithL10n(pt, 'Gotas'),
        pt.presentationGotas,
      );
      expect(
        AppUtils.localizePresentationWithL10n(pt, 'Sobres'),
        pt.presentationSobres,
      );
    });
  });
}
