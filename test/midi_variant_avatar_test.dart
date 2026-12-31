import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/widgets/midi_blinking_icon.dart';

void main() {
  group('MidiVariant & MidiFaceAvatar', () {
    test('personal, family, patients and vet variants have distinct palettes', () {
      final personal = MidiVariant.personal.palette;
      final family = MidiVariant.family.palette;
      final patients = MidiVariant.patients.palette;
      final vet = MidiVariant.vet.palette;

      expect(personal, isNot(equals(family)));
      expect(personal, isNot(equals(patients)));
      expect(personal, isNot(equals(vet)));
      expect(family, isNot(equals(patients)));
      expect(family, isNot(equals(vet)));
      expect(patients, isNot(equals(vet)));
      expect(family.accent, isNot(equals(patients.accent)));
      expect(patients.accent, isNot(equals(vet.accent)));
    });

    test('availableForPlan filters variants by subscription capabilities', () {
      expect(
        MidiVariant.availableForPlan(
          canUseFamily: false,
          canUsePatients: false,
          canUseVet: false,
        ),
        equals([MidiVariant.personal]),
      );
      expect(
        MidiVariant.availableForPlan(
          canUseFamily: true,
          canUsePatients: false,
          canUseVet: true,
        ),
        equals([MidiVariant.personal, MidiVariant.family, MidiVariant.vet]),
      );
      expect(
        MidiVariant.availableForPlan(
          canUseFamily: true,
          canUsePatients: true,
          canUseVet: true,
        ),
        equals([
          MidiVariant.personal,
          MidiVariant.family,
          MidiVariant.patients,
          MidiVariant.vet,
        ]),
      );
    });

    testWidgets('MidiFaceAvatar renders cleanly across variants and blink states',
        (tester) async {
      for (final variant in MidiVariant.values) {
        for (final blink in [0.0, 0.5, 1.0]) {
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: Center(
                  child: MidiFaceAvatar(
                    size: 48,
                    variant: variant,
                    blinkProgress: blink,
                  ),
                ),
              ),
            ),
          );
          expect(find.byType(MidiFaceAvatar), findsOneWidget);
          expect(tester.takeException(), isNull);
        }
      }
    });

    testWidgets(
        'MidiBlinkingIcon safely falls back to personal when no providers are mounted',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: MidiBlinkingIcon(size: 32),
            ),
          ),
        ),
      );
      expect(find.byType(MidiFaceAvatar), findsOneWidget);
      final avatar = tester.widget<MidiFaceAvatar>(find.byType(MidiFaceAvatar));
      expect(avatar.variant, MidiVariant.personal);
      expect(tester.takeException(), isNull);
    });

    testWidgets('MidiBlinkingIcon respects disableAnimations', (tester) async {
      await tester.pumpWidget(
        const MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: MaterialApp(
            home: Scaffold(
              body: Center(
                child: MidiBlinkingIcon(
                  size: 32,
                  variant: MidiVariant.vet,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 7));
      final avatar = tester.widget<MidiFaceAvatar>(find.byType(MidiFaceAvatar));
      expect(avatar.variant, MidiVariant.vet);
      expect(avatar.blinkProgress, 0.0);
    });

    testWidgets('Midi localized mode names exist in ES, EN and PT',
        (tester) async {
      final expected = <Locale, (String, String, String)>{
        const Locale('es'): ('Midi', 'Midi Pacientes', 'Midi Veterinario'),
        const Locale('en'): ('Midi', 'Midi Patients', 'Midi Vet'),
        const Locale('pt'): ('Midi', 'Midi Pacientes', 'Midi Veterinário'),
      };

      for (final entry in expected.entries) {
        final l10n = await AppLocalizations.delegate.load(entry.key);
        expect(l10n.chatMidiNamePersonal, entry.value.$1);
        expect(l10n.chatMidiNamePatients, entry.value.$2);
        expect(l10n.chatMidiNameVet, entry.value.$3);
        expect(l10n.chatHeaderOverviewPatients(4), contains('4'));
        expect(l10n.chatHeaderOverviewPets(2), contains('2'));
      }
    });
  });
}
