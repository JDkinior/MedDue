import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/services/chat_follow_up_suggester.dart';
import 'package:meditime/services/gemini_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('ChatFollowUpSuggester', () {
    test('suggests interaction check when prescription card is present', () {
      final chips = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Confirma los datos extraídos.',
        isAnimalMode: false,
        isCaregiverMode: false,
        hasPrescriptionCard: true,
      );
      expect(chips.length, 2);
      expect(chips.first, contains('interacciones'));
    });

    test('adapts prescription card follow-ups for animal mode with profile', () {
      final chips = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Receta lista.',
        isAnimalMode: true,
        isCaregiverMode: false,
        activeProfileName: 'Max',
        hasPrescriptionCard: true,
      );
      expect(chips.first, contains('Max'));
      expect(chips.first, contains('peso'));
    });

    test('suggests missed dose check after adherence chart', () {
      final chips = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Aquí tienes tu reporte.',
        isAnimalMode: false,
        isCaregiverMode: false,
        hasAdherenceChart: true,
      );
      expect(chips, contains('¿Qué dosis he omitido?'));
    });

    test('suggests dose actions when message mentions pending doses', () {
      final chips = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Tu próxima dosis pendiente es a las 2:00 PM.',
        isAnimalMode: false,
        isCaregiverMode: false,
      );
      expect(chips, contains('Marcar dosis como tomada'));
      expect(chips, contains('Aplazar 30 minutos'));
    });

    test('suggests mode-aware defaults', () {
      final animal = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Con gusto te ayudo.',
        isAnimalMode: true,
        isCaregiverMode: false,
      );
      expect(animal, contains('¿Qué alimentos son tóxicos?'));

      final caregiver = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Con gusto te ayudo.',
        isAnimalMode: false,
        isCaregiverMode: true,
      );
      expect(caregiver, contains('Recordar los 5 correctos'));

      final personal = ChatFollowUpSuggester.suggest(
        lastAssistantMessage: 'Con gusto te ayudo.',
        isAnimalMode: false,
        isCaregiverMode: false,
      );
      expect(personal, contains('¿Qué dosis me tocan hoy?'));
    });
  });

  group('GeminiService.buildSystemPrompt responseStyle', () {
    test('appends concise directive for concise style', () {
      final prompt = GeminiService.buildSystemPrompt(
        responseStyle: 'concise',
      );
      expect(prompt, contains('ESTILO DE RESPUESTA: CONCISO'));
    });

    test('appends detailed directive for detailed style', () {
      final prompt = GeminiService.buildSystemPrompt(
        responseStyle: 'detailed',
      );
      expect(prompt, contains('ESTILO DE RESPUESTA: DETALLADO'));
    });

    test('omits style override for balanced default', () {
      final prompt = GeminiService.buildSystemPrompt(
        responseStyle: 'balanced',
      );
      expect(prompt, isNot(contains('ESTILO DE RESPUESTA:')));
    });
  });

  group('PreferenceNotifier midiResponseStyle', () {
    test('persists valid styles and falls back to balanced on invalid value', () async {
      SharedPreferences.setMockInitialValues({});
      final service = PreferenceService();
      final notifier = PreferenceNotifier(service);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(notifier.midiResponseStyle, 'balanced');

      await notifier.setMidiResponseStyle('concise');
      expect(notifier.midiResponseStyle, 'concise');
      expect(await service.getMidiResponseStyle(), 'concise');

      await notifier.setMidiResponseStyle('invalid_value');
      expect(notifier.midiResponseStyle, 'balanced');
      expect(await service.getMidiResponseStyle(), 'balanced');
    });
  });
}
