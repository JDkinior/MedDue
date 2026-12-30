import 'package:flutter_test/flutter_test.dart';
import 'package:meditime/services/neural_voice_selector.dart';
import 'package:meditime/services/voice_text_normalizer.dart';

void main() {
  group('VoiceTextNormalizer.normalizeForSpeech', () {
    test('strips markdown links, formatting, tables, and emojis', () {
      const input = '''
### Plan de hoy 💊
- **Amoxicilina** 500 mg [ver ficha](https://example.com/amox)
| Hora | Dosis |
| --- | --- |
| 08:00 | 1 tableta |
> Nota importante: toma agua.
''';

      final result = VoiceTextNormalizer.normalizeForSpeech(input, language: 'es');

      expect(result, isNot(contains('###')));
      expect(result, isNot(contains('**')));
      expect(result, isNot(contains('https://')));
      expect(result, isNot(contains('💊')));
      expect(result, isNot(contains('|')));
      expect(result, isNot(contains('---')));
      expect(result, contains('Amoxicilina 500 miligramos ver ficha'));
      expect(result, contains('Nota importante: toma agua.'));
    });

    test('expands Spanish medical abbreviations and dosage units', () {
      const input = 'Dr. López: administrar 500 mg VO c/8h, 1/2 ampolla IM y 2,5 ml IV en Hab. 4 (10 UI SC, 250 mcg).';
      final result = VoiceTextNormalizer.normalizeForSpeech(input, language: 'es');

      expect(result, contains('doctor López'));
      expect(result, contains('500 miligramos'));
      expect(result, contains('vía oral'));
      expect(result, contains('cada 8 horas'));
      expect(result, contains('media ampolla'));
      expect(result, contains('intramuscular'));
      expect(result, contains('2,5 mililitros'));
      expect(result, contains('intravenosa'));
      expect(result, contains('habitación 4'));
      expect(result, contains('10 unidades internacionales'));
      expect(result, contains('subcutánea'));
      expect(result, contains('250 microgramos'));
    });

    test('expands English and Portuguese units', () {
      expect(
        VoiceTextNormalizer.normalizeForSpeech('Take 250 mg and 5 ml.', language: 'en'),
        'Take 250 milligrams and 5 milliliters.',
      );
      expect(
        VoiceTextNormalizer.normalizeForSpeech('Tomar 250 mg e 5 ml.', language: 'pt'),
        'Tomar 250 miligramas e 5 mililitros.',
      );
    });
  });

  group('VoiceTextNormalizer.splitIntoSentences', () {
    test('preserves abbreviations and splits multiple sentences cleanly', () {
      const input =
          'El Dr. Martínez indicó reposo en la Hab. 3 durante dos días completos. '
          'Recuerda tomar tu medicamento con bastante agua y sin saltarte la toma nocturna.';

      final chunks = VoiceTextNormalizer.splitIntoSentences(
        input,
        maxChunkLength: 100,
      );

      expect(chunks.length, 2);
      expect(chunks.first, startsWith('El Dr. Martínez'));
      expect(chunks.first, contains('Hab. 3'));
      expect(chunks.last, startsWith('Recuerda tomar'));
    });

    test('keeps concise multi-sentence replies in one fluid chunk by default', () {
      const preview =
          'Hola, soy Midi, tu asistente de MedDue. '
          'Así suena mi voz para ayudarte con tus medicamentos.';

      final chunks = VoiceTextNormalizer.splitIntoSentences(preview);
      expect(chunks.length, 1);
    });

    test('splits oversized single sentence under maxChunkLength', () {
      final longSentence =
          'Debes tomar amoxicilina cada ocho horas, mantener hidratación constante, '
          'anotar cualquier efecto secundario importante, evitar bebidas alcohólicas, '
          'y consultar con tu médico si persiste la fiebre más de tres días consecutivos.';

      final chunks = VoiceTextNormalizer.splitIntoSentences(
        longSentence,
        maxChunkLength: 90,
      );

      expect(chunks.length, greaterThan(1));
      for (final chunk in chunks) {
        expect(chunk.length, lessThanOrEqualTo(90));
      }
    });
  });

  group('NeuralVoiceSelector', () {
    final sampleVoices = <Map<String, String>>[
      {'name': 'espeak-es', 'locale': 'es-ES', 'quality': 'low'},
      {'name': 'es-es-x-eef-local', 'locale': 'es-ES'},
      {'name': 'es-mx-x-sfb-network', 'locale': 'es-MX', 'network_required': 'true'},
      {'name': 'es-us-x-sfb-network', 'locale': 'es-US', 'network_required': 'true'},
      {'name': 'en-us-x-tpf-network', 'locale': 'en-US', 'network_required': 'true'},
      {'name': 'es-mx-x-sfb-network', 'locale': 'es-MX'}, // duplicate
    ];

    test('ranks curated neural network voices first and filters by language', () {
      final ranked = NeuralVoiceSelector.rankVoices(
        sampleVoices,
        languageCode: 'es',
      );

      expect(ranked.length, 4);
      expect(ranked.first.name, 'es-mx-x-sfb-network');
      expect(ranked.first.isNeural, isTrue);
      expect(ranked.first.isNetwork, isTrue);
      expect(ranked.first.displayName, 'Midi Natural');
      expect(ranked.first.regionLabel, 'México');
      expect(ranked.last.name, 'espeak-es');
      expect(ranked.last.isNeural, isFalse);
    });

    test('pickBestVoice respects preferred name when present', () {
      final ranked = NeuralVoiceSelector.rankVoices(
        sampleVoices,
        languageCode: 'es',
      );

      final picked = NeuralVoiceSelector.pickBestVoice(
        ranked,
        preferredName: 'es-us-x-sfb-network',
      );
      expect(picked?.name, 'es-us-x-sfb-network');

      final fallback = NeuralVoiceSelector.pickBestVoice(
        ranked,
        preferredName: 'nonexistent-voice',
      );
      expect(fallback?.name, 'es-mx-x-sfb-network');
    });

    test('pickBestOfflineFallback skips network voices', () {
      final ranked = NeuralVoiceSelector.rankVoices(
        sampleVoices,
        languageCode: 'es',
      );

      final offline = NeuralVoiceSelector.pickBestOfflineFallback(ranked);
      expect(offline, isNotNull);
      expect(offline!.isNetwork, isFalse);
      expect(offline.name, 'es-es-x-eef-local');
    });
  });
}
