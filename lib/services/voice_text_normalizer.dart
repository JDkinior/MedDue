// lib/services/voice_text_normalizer.dart

/// Pure-Dart utility that prepares assistant responses for natural neural TTS
/// playback by removing markdown/emojis, expanding medical abbreviations, and
/// splitting long text into fluid sentence chunks.
class VoiceTextNormalizer {
  VoiceTextNormalizer._();

  static final RegExp _markdownLinkRegex = RegExp(r'\[([^\]]+)\]\([^)]+\)');
  static final RegExp _bareUrlRegex = RegExp(r'https?://\S+');
  static final RegExp _headingRegex = RegExp(r'^\s*#{1,6}\s+', multiLine: true);
  static final RegExp _blockquoteRegex = RegExp(r'^\s*>\s?', multiLine: true);
  static final RegExp _tableSeparatorRegex = RegExp(
    r'^\s*\|?\s*:?-{2,}:?\s*(\|\s*:?-{2,}:?\s*)+\|?\s*$',
    multiLine: true,
  );
  static final RegExp _bulletRegex = RegExp(r'^\s*[-*•]\s+', multiLine: true);
  static final RegExp _pipeRegex = RegExp(r'\s*\|\s*');
  static final RegExp _emojiRegex = RegExp(
    r'[\u{1F600}-\u{1F64F}'
    r'\u{1F300}-\u{1F5FF}'
    r'\u{1F680}-\u{1F6FF}'
    r'\u{1F1E0}-\u{1F1FF}'
    r'\u{2600}-\u{26FF}'
    r'\u{2700}-\u{27BF}'
    r'\u{FE00}-\u{FE0F}'
    r'\u{1F900}-\u{1F9FF}'
    r'\u{1FA00}-\u{1FA6F}'
    r'\u{1FA70}-\u{1FAFF}'
    r'\u{200D}'
    r'\u{20E3}'
    r'\u{E0020}-\u{E007F}]',
    unicode: true,
  );
  static final RegExp _newlineRegex = RegExp(r'\r?\n+');
  static final RegExp _duplicatePunctRegex = RegExp(r'([.!?])\s*[.,;]+');
  static final RegExp _commaPeriodRegex = RegExp(r',\s*\.');
  static final RegExp _multiCommaRegex = RegExp(r'(?:,\s*){2,}');
  static final RegExp _multiSpaceRegex = RegExp(r'\s{2,}');

  static final Set<String> _nonBreakingAbbreviations = <String>{
    'dr.',
    'dra.',
    'sr.',
    'sra.',
    'hab.',
    'etc.',
    'p.ej.',
    'ej.',
    'vol.',
    'núm.',
    'num.',
  };

  /// Cleans markdown, emojis, and expands medical abbreviations/units so
  /// neural voices pronounce instructions clearly and naturally.
  static String normalizeForSpeech(String text, {String language = 'es'}) {
    if (text.trim().isEmpty) return '';

    final lang = _normalizeLang(language);
    String out = text;

    // Preserve link labels while removing URLs.
    out = out.replaceAllMapped(_markdownLinkRegex, (m) => m.group(1) ?? '');
    out = out.replaceAll(_bareUrlRegex, '');

    // Strip markdown formatting markers.
    out = out.replaceAll(_tableSeparatorRegex, '');
    out = out.replaceAll(_headingRegex, '');
    out = out.replaceAll(_blockquoteRegex, '');
    out = out.replaceAll(_bulletRegex, ', ');
    out = out.replaceAll(_pipeRegex, ', ');
    out = out.replaceAll('**', '');
    out = out.replaceAll('__', '');
    out = out.replaceAll('`', '');
    out = out.replaceAll('*', '');
    out = out.replaceAll('_', ' ');

    // Remove emojis.
    out = out.replaceAll(_emojiRegex, '');

    // Expand medical abbreviations and dosage units per language.
    out = _expandMedicalTerms(out, lang);

    // Smooth line breaks into natural pauses without double punctuation.
    out = out.replaceAll(_newlineRegex, '. ');
    out = out.replaceAll(_commaPeriodRegex, '. ');
    out = out.replaceAllMapped(_duplicatePunctRegex, (m) => '${m.group(1)} ');
    out = out.replaceAll(_multiCommaRegex, ', ');
    out = out.replaceAll(_multiSpaceRegex, ' ');

    // Clean leading stray punctuation (e.g., from initial bullets).
    out = out.replaceFirst(RegExp(r'^[,.;:\s]+'), '');

    return out.trim();
  }

  /// Splits normalized text into natural sentence chunks suitable for
  /// low-latency streaming playback via `flutter_tts`.
  static List<String> splitIntoSentences(
    String text, {
    int maxChunkLength = 450,
  }) {
    final cleaned = text.replaceAll(_multiSpaceRegex, ' ').trim();
    if (cleaned.isEmpty) return const <String>[];

    // First pass: split on sentence-ending punctuation while respecting common
    // medical/title abbreviations.
    final rawSentences = <String>[];
    final buffer = StringBuffer();
    final chars = cleaned;

    for (int i = 0; i < chars.length; i++) {
      final ch = chars[i];
      buffer.write(ch);

      final isBoundaryChar = ch == '.' || ch == '!' || ch == '?';
      if (!isBoundaryChar) continue;

      final isEnd = i == chars.length - 1;
      final nextIsSpace = !isEnd && RegExp(r'\s').hasMatch(chars[i + 1]);
      if (!isEnd && !nextIsSpace) continue;

      if (ch == '.') {
        final current = buffer.toString().trimRight();
        final lastWordMatch = RegExp(r'([^\s]+)$').firstMatch(current);
        final lastWord = lastWordMatch?.group(1)?.toLowerCase() ?? '';
        if (_nonBreakingAbbreviations.contains(lastWord)) {
          continue;
        }
      }

      final sentence = buffer.toString().trim();
      if (sentence.isNotEmpty) {
        rawSentences.add(sentence);
      }
      buffer.clear();
    }

    final tail = buffer.toString().trim();
    if (tail.isNotEmpty) {
      rawSentences.add(tail);
    }

    // Second pass: break any oversized sentence on clause boundaries or spaces.
    final sizedChunks = <String>[];
    for (final sentence in rawSentences) {
      if (sentence.length <= maxChunkLength) {
        sizedChunks.add(sentence);
      } else {
        sizedChunks.addAll(_splitLongSentence(sentence, maxChunkLength));
      }
    }

    // Third pass: merge consecutive sentences while total stays under maxChunkLength
    // so short/medium replies play smoothly without artificial pauses.
    final merged = <String>[];
    for (final chunk in sizedChunks) {
      if (merged.isEmpty) {
        merged.add(chunk);
        continue;
      }

      final prev = merged.last;
      if (prev.length + 1 + chunk.length <= maxChunkLength) {
        merged[merged.length - 1] = '$prev $chunk';
      } else {
        merged.add(chunk);
      }
    }

    return merged;
  }

  static List<String> _splitLongSentence(String sentence, int maxChunkLength) {
    final result = <String>[];
    String remaining = sentence.trim();

    while (remaining.length > maxChunkLength) {
      final window = remaining.substring(0, maxChunkLength);

      // Prefer splitting after a semicolon or comma.
      int splitAt = window.lastIndexOf('; ');
      if (splitAt < maxChunkLength ~/ 3) {
        splitAt = window.lastIndexOf(', ');
      }
      if (splitAt >= maxChunkLength ~/ 3) {
        final piece = remaining.substring(0, splitAt + 1).trim();
        if (piece.isNotEmpty) result.add(piece);
        remaining = remaining.substring(splitAt + 2).trim();
        continue;
      }

      // Fallback: split on whitespace.
      final lastSpace = window.lastIndexOf(' ');
      if (lastSpace > 0) {
        final piece = remaining.substring(0, lastSpace).trim();
        if (piece.isNotEmpty) result.add(piece);
        remaining = remaining.substring(lastSpace + 1).trim();
      } else {
        result.add(remaining.substring(0, maxChunkLength));
        remaining = remaining.substring(maxChunkLength).trim();
      }
    }

    if (remaining.isNotEmpty) {
      result.add(remaining);
    }

    return result;
  }

  static String _normalizeLang(String language) {
    final lower = language.toLowerCase();
    if (lower.startsWith('en')) return 'en';
    if (lower.startsWith('pt')) return 'pt';
    return 'es';
  }

  static String _expandMedicalTerms(String text, String lang) {
    String out = text;

    if (lang == 'es') {
      out = out.replaceAllMapped(
        RegExp(r'\bc/\s*(\d+)\s*(?:h|hr|hrs|horas?)\b', caseSensitive: false),
        (m) => 'cada ${m.group(1)} horas',
      );
      out = out.replaceAllMapped(
        RegExp(r'\bcada\s+(\d+)\s*(?:h|hr|hrs)\b', caseSensitive: false),
        (m) => 'cada ${m.group(1)} horas',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*mg\b', caseSensitive: false),
        (m) => '${m.group(1)} miligramos',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*ml\b', caseSensitive: false),
        (m) => '${m.group(1)} mililitros',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*(?:mcg|µg|ug)\b', caseSensitive: false),
        (m) => '${m.group(1)} microgramos',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*g\b'),
        (m) => '${m.group(1)} gramos',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*UI\b'),
        (m) => '${m.group(1)} unidades internacionales',
      );
      out = out.replaceAll(RegExp(r'\bVO\b'), 'vía oral');
      out = out.replaceAll(RegExp(r'\bIM\b'), 'intramuscular');
      out = out.replaceAll(RegExp(r'\bIV\b'), 'intravenosa');
      out = out.replaceAll(RegExp(r'\bSC\b'), 'subcutánea');
      out = out.replaceAll(RegExp(r'\bHab\.\s*'), 'habitación ');
      out = out.replaceAll(RegExp(r'\bDra\.\s*'), 'doctora ');
      out = out.replaceAll(RegExp(r'\bDr\.\s*'), 'doctor ');
      out = out.replaceAll(RegExp(r'\b1/2\b'), 'media');
      out = out.replaceAll(RegExp(r'\b1/4\b'), 'un cuarto');
    } else if (lang == 'en') {
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*mg\b', caseSensitive: false),
        (m) => '${m.group(1)} milligrams',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*ml\b', caseSensitive: false),
        (m) => '${m.group(1)} milliliters',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*(?:mcg|µg|ug)\b', caseSensitive: false),
        (m) => '${m.group(1)} micrograms',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*g\b'),
        (m) => '${m.group(1)} grams',
      );
    } else if (lang == 'pt') {
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*mg\b', caseSensitive: false),
        (m) => '${m.group(1)} miligramas',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*ml\b', caseSensitive: false),
        (m) => '${m.group(1)} mililitros',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*(?:mcg|µg|ug)\b', caseSensitive: false),
        (m) => '${m.group(1)} microgramas',
      );
      out = out.replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*g\b'),
        (m) => '${m.group(1)} gramas',
      );
    }

    return out;
  }
}
