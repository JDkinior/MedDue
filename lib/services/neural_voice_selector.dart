// lib/services/neural_voice_selector.dart

/// Friendly representation of a TTS voice ranked for naturalness in MedDue.
class MidiVoiceProfile {
  const MidiVoiceProfile({
    required this.name,
    required this.locale,
    required this.displayName,
    required this.regionLabel,
    required this.isNeural,
    required this.isNetwork,
    required this.qualityScore,
  });

  final String name;
  final String locale;
  final String displayName;
  final String regionLabel;
  final bool isNeural;
  final bool isNetwork;
  final int qualityScore;

  Map<String, String> toTtsVoiceMap() => <String, String>{
        'name': name,
        'locale': locale,
      };
}

/// Pure-Dart voice ranking engine that favors modern neural/network/HD voices
/// (Google Speech Services / Apple Enhanced / Siri) and demotes robotic engines.
class NeuralVoiceSelector {
  NeuralVoiceSelector._();

  static const Map<String, List<String>> _curatedPatterns =
      <String, List<String>>{
    'es': <String>[
      'es-us-x-sfb-network',
      'es-mx-x-sfb-network',
      'es-us-x-esc-network',
      'es-us-x-esd-network',
      'es-es-x-eef-network',
      'es-es-x-eed-network',
      'paulina',
      'monica',
      'dalia',
      'paloma',
      'elena',
    ],
    'en': <String>[
      'en-us-x-tpf-network',
      'en-us-x-sfg-network',
      'en-us-x-iob-network',
      'en-gb-x-gba-network',
      'samantha',
      'ava',
      'zoe',
    ],
    'pt': <String>[
      'pt-br-x-pte-network',
      'pt-br-x-ptd-network',
      'luciana',
      'francisca',
    ],
  };

  static const List<String> _displayNamesEs = <String>[
    'Midi Natural',
    'Midi Cálida',
    'Midi Serena',
    'Midi Clara',
    'Midi Suave',
    'Midi Expresiva',
    'Midi Amable',
    'Midi Precisa',
  ];

  static const List<String> _displayNamesEn = <String>[
    'Midi Natural',
    'Midi Warm',
    'Midi Calm',
    'Midi Clear',
    'Midi Soft',
    'Midi Expressive',
    'Midi Friendly',
    'Midi Crisp',
  ];

  static const List<String> _displayNamesPt = <String>[
    'Midi Natural',
    'Midi Calma',
    'Midi Serena',
    'Midi Clara',
    'Midi Suave',
    'Midi Expressiva',
    'Midi Amigável',
    'Midi Precisa',
  ];

  static List<MidiVoiceProfile> rankVoices(
    List<Map<String, String>> rawVoices, {
    required String languageCode,
  }) {
    final lang = _normalizeLang(languageCode);
    final curated = _curatedPatterns[lang] ?? const <String>[];
    final seenNames = <String>{};
    final scored = <_ScoredVoice>[];

    for (final raw in rawVoices) {
      final name = (raw['name'] ?? '').trim();
      final rawLocale = (raw['locale'] ?? '').trim();
      if (name.isEmpty || rawLocale.isEmpty) continue;

      final normalizedLocale = rawLocale.replaceAll('_', '-').toLowerCase();
      if (normalizedLocale != lang && !normalizedLocale.startsWith('$lang-')) {
        continue;
      }

      final lowerName = name.toLowerCase();
      if (!seenNames.add(lowerName)) continue;

      final quality = (raw['quality'] ?? '').toLowerCase();
      final networkRequired = (raw['network_required'] ?? '').toLowerCase();

      final isNetwork = lowerName.contains('-network') ||
          lowerName.contains('network') ||
          networkRequired == 'true';

      final isRobotic = lowerName.contains('espeak') ||
          lowerName.contains('pico') ||
          lowerName.contains('compact') ||
          lowerName.contains('svox') ||
          quality == 'low' ||
          quality == 'very_low';

      final hasNeuralHint = lowerName.contains('neural') ||
          lowerName.contains('wavenet') ||
          lowerName.contains('journey') ||
          lowerName.contains('studio') ||
          lowerName.contains('chirp') ||
          lowerName.contains('natural') ||
          lowerName.contains('enhanced') ||
          lowerName.contains('premium') ||
          lowerName.contains('siri') ||
          lowerName.contains('hd') ||
          quality.contains('high') ||
          quality.contains('very_high');

      final isNeural = !isRobotic && (isNetwork || hasNeuralHint);

      int score = 50;

      if (curated.any((pattern) => lowerName.contains(pattern))) {
        score += 120;
      }

      if (isNetwork) {
        score += 85;
      } else if (isNeural) {
        score += 65;
      }

      score += _localeBonus(normalizedLocale, lang);

      if (isRobotic) {
        score -= 80;
      }

      if (lowerName.contains('-local') && !isNetwork) {
        score -= 15;
      }

      scored.add(
        _ScoredVoice(
          name: name,
          locale: rawLocale.replaceAll('_', '-'),
          normalizedLocale: normalizedLocale,
          isNeural: isNeural,
          isNetwork: isNetwork,
          qualityScore: score,
        ),
      );
    }

    scored.sort((a, b) {
      final scoreCmp = b.qualityScore.compareTo(a.qualityScore);
      if (scoreCmp != 0) return scoreCmp;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });

    final palette = lang == 'en'
        ? _displayNamesEn
        : (lang == 'pt' ? _displayNamesPt : _displayNamesEs);

    return List<MidiVoiceProfile>.generate(scored.length, (index) {
      final v = scored[index];
      final displayName = index < palette.length
          ? palette[index]
          : 'Midi ${index + 1}';
      return MidiVoiceProfile(
        name: v.name,
        locale: v.locale,
        displayName: displayName,
        regionLabel: _regionLabel(v.normalizedLocale, lang),
        isNeural: v.isNeural,
        isNetwork: v.isNetwork,
        qualityScore: v.qualityScore,
      );
    });
  }

  static MidiVoiceProfile? pickBestVoice(
    List<MidiVoiceProfile> ranked, {
    String? preferredName,
  }) {
    if (ranked.isEmpty) return null;
    if (preferredName != null && preferredName.trim().isNotEmpty) {
      final target = preferredName.trim().toLowerCase();
      for (final voice in ranked) {
        if (voice.name.toLowerCase() == target) return voice;
      }
    }
    return ranked.first;
  }

  static MidiVoiceProfile? pickBestOfflineFallback(
    List<MidiVoiceProfile> ranked,
  ) {
    if (ranked.isEmpty) return null;
    for (final voice in ranked) {
      if (!voice.isNetwork) return voice;
    }
    return ranked.first;
  }

  static String _normalizeLang(String languageCode) {
    final lower = languageCode.toLowerCase();
    if (lower.startsWith('en')) return 'en';
    if (lower.startsWith('pt')) return 'pt';
    return 'es';
  }

  static int _localeBonus(String locale, String lang) {
    if (lang == 'es') {
      if (locale.startsWith('es-mx')) return 35;
      if (locale.startsWith('es-us') ||
          locale.startsWith('es-419') ||
          locale.startsWith('es-co')) {
        return 30;
      }
      if (locale.startsWith('es-es')) return 20;
      if (locale.startsWith('es-')) return 15;
      return 10;
    }
    if (lang == 'en') {
      if (locale.startsWith('en-us')) return 35;
      if (locale.startsWith('en-gb')) return 25;
      return 10;
    }
    if (lang == 'pt') {
      if (locale.startsWith('pt-br')) return 35;
      if (locale.startsWith('pt-pt')) return 20;
      return 10;
    }
    return 10;
  }

  static String _regionLabel(String locale, String lang) {
    final isEn = lang == 'en';
    final isPt = lang == 'pt';
    if (locale.startsWith('es-mx')) return isEn ? 'Mexico' : 'México';
    if (locale.startsWith('es-us') || locale.startsWith('es-419')) {
      return isEn ? 'Latin America' : (isPt ? 'América Latina' : 'Latinoamérica');
    }
    if (locale.startsWith('es-es')) {
      return isEn ? 'Spain' : (isPt ? 'Espanha' : 'España');
    }
    if (locale.startsWith('es-co')) return 'Colombia';
    if (locale.startsWith('es-ar')) return 'Argentina';
    if (locale.startsWith('es-cl')) return 'Chile';
    if (locale.startsWith('es-pe')) return isEn ? 'Peru' : 'Perú';
    if (locale.startsWith('en-us')) {
      return isEn ? 'US' : (isPt ? 'EUA' : 'EE. UU.');
    }
    if (locale.startsWith('en-gb')) {
      return isEn ? 'UK' : 'Reino Unido';
    }
    if (locale.startsWith('en-au')) {
      return isEn ? 'Australia' : 'Austrália';
    }
    if (locale.startsWith('pt-br')) {
      return isEn ? 'Brazil' : 'Brasil';
    }
    if (locale.startsWith('pt-pt')) return 'Portugal';
    if (lang == 'en') return 'English';
    if (lang == 'pt') return 'Português';
    return 'Español';
  }
}

class _ScoredVoice {
  const _ScoredVoice({
    required this.name,
    required this.locale,
    required this.normalizedLocale,
    required this.isNeural,
    required this.isNetwork,
    required this.qualityScore,
  });

  final String name;
  final String locale;
  final String normalizedLocale;
  final bool isNeural;
  final bool isNetwork;
  final int qualityScore;
}
