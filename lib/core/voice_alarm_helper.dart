import 'package:flutter_tts/flutter_tts.dart';

/// Configures a [FlutterTts] instance identically across the background banner,
/// full-screen alarm, and Settings preview so they always sound the same.
Future<void> configureAlarmTts(
  FlutterTts tts, {
  required String langCode,
  String? voiceName,
  String? voiceLocale,
  double speedMultiplier = 1.0,
}) async {
  final lower = langCode.toLowerCase();
  final defaultLocale = lower.startsWith('en')
      ? 'en-US'
      : (lower.startsWith('pt') ? 'pt-BR' : 'es-MX');
  try {
    await tts.setLanguage(defaultLocale);
  } catch (_) {}
  if (voiceName != null &&
      voiceName.trim().isNotEmpty &&
      voiceLocale != null &&
      voiceLocale.trim().isNotEmpty) {
    try {
      await tts.setVoice({
        'name': voiceName.trim(),
        'locale': voiceLocale.trim(),
      });
    } catch (_) {}
  }
  try {
    await tts.setVolume(1.0);
    await tts.setSpeechRate((0.50 * speedMultiplier).clamp(0.32, 0.72));
    await tts.awaitSpeakCompletion(true);
  } catch (_) {}
}

/// Builds the localized spoken phrase for MedDue's Voice Alarm.
///
/// Correctly distinguishes between:
/// - **Personal mode** (`!isCaregiverPatient && !isAnimal`): greets the user.
/// - **Caregiver / Family / Clinical mode** (`isCaregiverPatient && !isAnimal`):
///   instructs the caregiver to give the medication to the patient (never
///   greeting the caregiver by the patient's name).
/// - **Animal / Veterinary mode** (`isAnimal`): instructs the user to give the
///   medication to the pet, including box/location when enabled.
String buildVoiceAlarmPhrase({
  required String langCode,
  required String medicationName,
  required String? doseText,
  required String? personName,
  required String? location,
  required bool isCaregiverPatient,
  required bool isAnimal,
  required bool hideMedName,
  required bool includeLocation,
}) {
  final lower = langCode.toLowerCase();
  final cleanName =
      (personName != null && personName.trim().isNotEmpty) ? personName.trim() : null;
  final cleanDose =
      (doseText != null && doseText.trim().isNotEmpty) ? doseText.trim() : null;
  final cleanLoc = (includeLocation && location != null && location.trim().isNotEmpty)
      ? location.trim()
      : null;

  final String locPhrase;
  if (cleanLoc == null) {
    locPhrase = '';
  } else if (lower.startsWith('en')) {
    locPhrase = isAnimal ? ', in box $cleanLoc' : ', in room $cleanLoc';
  } else if (lower.startsWith('pt')) {
    locPhrase = isAnimal ? ', no box $cleanLoc' : ', no quarto $cleanLoc';
  } else {
    locPhrase = isAnimal ? ', en box $cleanLoc' : ', en habitación $cleanLoc';
  }

  // Caregiver / Family / Clinical / Animal mode: always tell the user to GIVE it
  // to the patient or pet instead of greeting the user by that person's name.
  if ((isCaregiverPatient || isAnimal) && cleanName != null) {
    if (lower.startsWith('en')) {
      if (hideMedName) {
        return 'It is time for $cleanName\'s medication$locPhrase.';
      }
      return 'It is time to give $medicationName${cleanDose != null ? ', $cleanDose,' : ''} to $cleanName$locPhrase.';
    }
    if (lower.startsWith('pt')) {
      if (hideMedName) {
        return 'Está na hora do medicamento de $cleanName$locPhrase.';
      }
      return 'Está na hora de dar $medicationName${cleanDose != null ? ', $cleanDose,' : ''} para $cleanName$locPhrase.';
    }
    if (hideMedName) {
      return 'Es hora del medicamento de $cleanName$locPhrase.';
    }
    return 'Es hora de darle $medicationName${cleanDose != null ? ', $cleanDose,' : ''} a $cleanName$locPhrase.';
  }

  // Personal mode
  if (lower.startsWith('en')) {
    if (hideMedName) {
      return cleanName != null
          ? 'Hello $cleanName, it is time for your medication$locPhrase.'
          : 'It is time for your medication$locPhrase.';
    }
    return '${cleanName != null ? 'Hello $cleanName, it' : 'It'} is time to take $medicationName${cleanDose != null ? ', $cleanDose' : ''}$locPhrase.';
  }
  if (lower.startsWith('pt')) {
    if (hideMedName) {
      return cleanName != null
          ? 'Olá $cleanName, está na hora do seu medicamento$locPhrase.'
          : 'Está na hora do seu medicamento$locPhrase.';
    }
    return '${cleanName != null ? 'Olá $cleanName, está' : 'Está'} na hora de tomar $medicationName${cleanDose != null ? ', $cleanDose' : ''}$locPhrase.';
  }
  if (hideMedName) {
    return cleanName != null
        ? 'Hola $cleanName, es hora de tu medicamento$locPhrase.'
        : 'Es hora de tu medicamento$locPhrase.';
  }
  return '${cleanName != null ? 'Hola $cleanName, es' : 'Es'} hora de tomar $medicationName${cleanDose != null ? ', $cleanDose' : ''}$locPhrase.';
}
