import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:meditime/services/neural_voice_selector.dart';
import 'package:meditime/services/voice_text_normalizer.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class VoiceService {
  final String _apiKey;
  final FlutterTts _flutterTts = FlutterTts();
  final AudioRecorder _audioRecorder = AudioRecorder();

  bool _isRecording = false;
  bool _isSpeaking = false;
  bool _isDisposed = false;
  bool _nativeTtsErrorOccurred = false;
  int _speakSessionId = 0;

  final String _whisperModel = 'whisper-large-v3-turbo';
  final String _whisperUrl =
      'https://api.groq.com/openai/v1/audio/transcriptions';

  String _currentLanguage = 'es';
  String? _preferredVoiceName;
  double _speedMultiplier = 1.0;

  Future<void>? _initFuture;
  List<MidiVoiceProfile> _availableVoices = const <MidiVoiceProfile>[];
  String? _lastVoicesLanguage;

  final ValueNotifier<bool> isSpeakingNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<String?> speakingMessageIdNotifier =
      ValueNotifier<String?>(null);
  final ValueNotifier<MidiVoiceProfile?> activeVoiceNotifier =
      ValueNotifier<MidiVoiceProfile?>(null);
  final ValueNotifier<double> recordingAmplitudeNotifier =
      ValueNotifier<double>(0.0);

  VoiceService({String? apiKey})
      : _apiKey = apiKey ?? const String.fromEnvironment('GROQ_API_KEY') {
    _initFuture = _initTts();
  }

  void Function()? onTtsComplete;

  bool get isRecording => _isRecording;
  bool get isSpeaking => _isSpeaking;
  List<MidiVoiceProfile> get availableVoices =>
      List<MidiVoiceProfile>.unmodifiable(_availableVoices);

  String get _defaultTtsLocale => _currentLanguage == 'pt'
      ? 'pt-BR'
      : (_currentLanguage == 'en' ? 'en-US' : 'es-MX');

  Future<void> ensureInitialized() async {
    _initFuture ??= _initTts();
    await _initFuture;
  }

  Future<void> _initTts() async {
    try {
      _flutterTts.setErrorHandler((_) {
        _nativeTtsErrorOccurred = true;
      });
      if (!kIsWeb && Platform.isAndroid) {
        await _selectGoogleTtsEngineIfAvailable();
      }
      await _flutterTts.awaitSpeakCompletion(true);
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setPitch(1.0);
      await _applySpeechRate();
      await _refreshVoicesAndSelectBest(forceRefresh: true);
    } catch (e) {
      assert(() {
        debugPrint('VoiceService TTS init warning: $e');
        return true;
      }());
      try {
        await _flutterTts.setLanguage(_defaultTtsLocale);
      } catch (_) {}
    }
  }

  Future<void> _selectGoogleTtsEngineIfAvailable() async {
    try {
      final defaultEngine = await _flutterTts.getDefaultEngine;
      if (defaultEngine?.toString().toLowerCase() == 'com.google.android.tts') {
        return;
      }
      final rawEngines = await _flutterTts.getEngines;
      if (rawEngines is List) {
        final hasGoogle = rawEngines.any(
          (engine) =>
              engine?.toString().toLowerCase() == 'com.google.android.tts',
        );
        if (hasGoogle) {
          await _flutterTts.setEngine('com.google.android.tts');
          // Give Android's TextToSpeech OnInitListener time to finish binding.
          await Future<void>.delayed(const Duration(milliseconds: 250));
        }
      }
    } catch (_) {
      // Keep default device engine if querying or switching fails.
    }
  }

  Future<void> _applySpeechRate() async {
    final baseRate = (!kIsWeb && Platform.isIOS) ? 0.52 : 0.50;
    final rate = (baseRate * _speedMultiplier).clamp(0.32, 0.72);
    try {
      await _flutterTts.setSpeechRate(rate);
    } catch (_) {}
  }

  Future<void> _refreshVoicesAndSelectBest({bool forceRefresh = false}) async {
    try {
      if (forceRefresh || _lastVoicesLanguage != _currentLanguage) {
        final raw = await _flutterTts.getVoices;
        final parsed = <Map<String, String>>[];
        if (raw is List) {
          for (final entry in raw) {
            if (entry is Map) {
              final map = <String, String>{};
              entry.forEach((k, v) {
                if (k != null && v != null) {
                  map[k.toString()] = v.toString();
                }
              });
              parsed.add(map);
            }
          }
        }
        _availableVoices = NeuralVoiceSelector.rankVoices(
          parsed,
          languageCode: _currentLanguage,
        );
        _lastVoicesLanguage = _currentLanguage;
      }

      await _applyCurrentSelectedVoice();
    } catch (_) {
      try {
        await _flutterTts.setLanguage(_defaultTtsLocale);
      } catch (_) {}
    }
  }

  Future<void> _applyCurrentSelectedVoice() async {
    final best = NeuralVoiceSelector.pickBestVoice(
      _availableVoices,
      preferredName: _preferredVoiceName,
    );
    if (best != null) {
      await _applyVoiceProfile(best);
    } else {
      if (!_isDisposed) {
        activeVoiceNotifier.value = null;
      }
      try {
        await _flutterTts.setLanguage(_defaultTtsLocale);
      } catch (_) {}
    }
  }

  Future<void> _applyVoiceProfile(MidiVoiceProfile profile) async {
    bool appliedVoice = false;
    try {
      await _flutterTts.setVoice(profile.toTtsVoiceMap());
      appliedVoice = true;
    } catch (_) {}
    if (!appliedVoice) {
      try {
        await _flutterTts.setLanguage(profile.locale);
      } catch (_) {}
    }
    if (!_isDisposed) {
      activeVoiceNotifier.value = profile;
    }
  }

  Future<void> updateLanguage(String languageCode) async {
    final normalized = _normalizeLanguageCode(languageCode);
    if (_currentLanguage == normalized && _initFuture != null) {
      await ensureInitialized();
      return;
    }
    _currentLanguage = normalized;
    await ensureInitialized();
    await _refreshVoicesAndSelectBest(forceRefresh: true);
  }

  Future<void> configure({
    String? languageCode,
    String? preferredVoiceName,
    double? speedMultiplier,
    bool updatePreferredVoice = false,
  }) async {
    bool languageChanged = false;
    if (languageCode != null) {
      final normalized = _normalizeLanguageCode(languageCode);
      if (normalized != _currentLanguage) {
        _currentLanguage = normalized;
        languageChanged = true;
      }
    }

    if (updatePreferredVoice) {
      _preferredVoiceName = (preferredVoiceName == null ||
              preferredVoiceName.trim().isEmpty)
          ? null
          : preferredVoiceName.trim();
    }

    if (speedMultiplier != null) {
      _speedMultiplier = speedMultiplier.clamp(0.7, 1.3);
    }

    await ensureInitialized();
    await _applySpeechRate();
    await _refreshVoicesAndSelectBest(forceRefresh: languageChanged);
  }

  Future<List<MidiVoiceProfile>> getAvailableVoices({
    bool forceRefresh = false,
  }) async {
    await ensureInitialized();
    if (forceRefresh ||
        _availableVoices.isEmpty ||
        _lastVoicesLanguage != _currentLanguage) {
      await _refreshVoicesAndSelectBest(forceRefresh: true);
    }
    return List<MidiVoiceProfile>.unmodifiable(_availableVoices);
  }

  Future<void> previewVoice(
    MidiVoiceProfile profile, {
    String? sampleText,
  }) async {
    if (_isDisposed) return;

    // Monotonic session token captured BEFORE any await so rapid taps cancel older previews cleanly.
    final sessionId = ++_speakSessionId;
    final previewId = '__preview__:${profile.name}';
    _setSpeakingState(true, previewId);

    try {
      await _flutterTts.stop();
    } catch (_) {}

    if (_isDisposed || sessionId != _speakSessionId) return;
    await ensureInitialized();
    if (_isDisposed || sessionId != _speakSessionId) return;

    await _applyVoiceProfile(profile);
    if (_isDisposed || sessionId != _speakSessionId) return;

    final text = sampleText ?? _defaultSampleText();
    await _speakChunks(
      text,
      sessionId: sessionId,
      messageId: previewId,
      invokeCompletionCallback: false,
      singleUtterance: true,
    );

    if (!_isDisposed &&
        sessionId == _speakSessionId &&
        _preferredVoiceName != profile.name) {
      await _applyCurrentSelectedVoice();
    }
  }

  String _defaultSampleText() {
    switch (_currentLanguage) {
      case 'en':
        return 'Hi, I am Midi, your MedDue assistant. This is how I sound when helping you manage your medications.';
      case 'pt':
        return 'Olá, eu sou Midi, seu assistente do MedDue. É assim que minha voz soa para ajudar com seus medicamentos.';
      default:
        return 'Hola, soy Midi, tu asistente de MedDue. Así suena mi voz para ayudarte con tus medicamentos.';
    }
  }

  String _normalizeLanguageCode(String languageCode) {
    final lower = languageCode.toLowerCase();
    if (lower.startsWith('pt')) return 'pt';
    if (lower.startsWith('en')) return 'en';
    return 'es';
  }

  // ─── Recording & Whisper STT ───

  StreamSubscription<Amplitude>? _amplitudeSub;
  Timer? _silenceTimer;
  void Function()? _onSilence;

  Future<String> startRecordingAndTranscribe({
    void Function()? onSilence,
  }) async {
    _onSilence = onSilence;
    await stopSpeaking();
    try {
      final hasPermission = await _audioRecorder.hasPermission();
      if (!hasPermission) {
        throw Exception('No se concedió permiso para acceder al micrófono.');
      }

      final tempDir = await getTemporaryDirectory();
      final filePath =
          '${tempDir.path}/meditime_voice_${DateTime.now().millisecondsSinceEpoch}.wav';

      const config = RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
      );

      await _audioRecorder.start(config, path: filePath);
      _isRecording = true;

      _amplitudeSub = _audioRecorder
          .onAmplitudeChanged(const Duration(milliseconds: 100))
          .listen((amp) {
        final normalized = ((amp.current + 55.0) / 45.0).clamp(0.08, 1.0);
        if (!_isDisposed) {
          recordingAmplitudeNotifier.value = normalized;
        }
        if (amp.current < -28.0) {
          _silenceTimer ??= Timer(const Duration(milliseconds: 1500), () {
            _onSilence?.call();
          });
        } else {
          _silenceTimer?.cancel();
          _silenceTimer = null;
        }
      });

      return filePath;
    } catch (e) {
      _isRecording = false;
      rethrow;
    }
  }

  void _cleanupSilenceDetection() {
    _silenceTimer?.cancel();
    _silenceTimer = null;
    _amplitudeSub?.cancel();
    _amplitudeSub = null;
    if (!_isDisposed) {
      recordingAmplitudeNotifier.value = 0.0;
    }
  }

  Future<void> cancelRecording() async {
    _cleanupSilenceDetection();
    final path = await _audioRecorder.stop();
    _isRecording = false;
    if (path != null) {
      try {
        final file = File(path);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (_) {}
    }
  }

  Future<String> stopRecordingAndTranscribe() async {
    _cleanupSilenceDetection();
    String? path;
    try {
      path = await _audioRecorder.stop();
      _isRecording = false;

      if (path == null || path.isEmpty) {
        throw Exception(
          'No se pudo obtener la ruta del archivo de audio grabado.',
        );
      }

      final file = File(path);
      if (!await file.exists()) {
        throw Exception('El archivo de audio grabado no existe: $path');
      }

      final request = http.MultipartRequest('POST', Uri.parse(_whisperUrl));
      request.headers['Authorization'] = 'Bearer $_apiKey';
      request.files.add(await http.MultipartFile.fromPath('file', path));
      request.fields['model'] = _whisperModel;
      request.fields['language'] = _currentLanguage;
      request.fields['response_format'] = 'json';

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode != 200) {
        throw Exception(
          'Error en la API de Whisper (${response.statusCode}): ${response.body}',
        );
      }

      final jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
      final transcribedText = jsonResponse['text'] as String? ?? '';

      try {
        await file.delete();
      } catch (_) {}

      return transcribedText;
    } catch (e) {
      _isRecording = false;
      if (path != null && path.isNotEmpty) {
        try {
          final file = File(path);
          if (await file.exists()) {
            await file.delete();
          }
        } catch (_) {}
      }
      rethrow;
    }
  }

  // ─── Neural TTS Playback ───

  Future<void> speak(String text, {String? messageId}) async {
    if (text.trim().isEmpty || _isDisposed) return;

    final sessionId = ++_speakSessionId;
    _setSpeakingState(true, messageId);

    await ensureInitialized();
    if (_isDisposed || sessionId != _speakSessionId) return;

    await _applyCurrentSelectedVoice();
    if (_isDisposed || sessionId != _speakSessionId) return;

    await _speakChunks(
      text,
      sessionId: sessionId,
      messageId: messageId,
      invokeCompletionCallback: true,
    );
  }

  Future<void> _speakChunks(
    String rawText, {
    required int sessionId,
    String? messageId,
    required bool invokeCompletionCallback,
    bool singleUtterance = false,
  }) async {
    final normalized = VoiceTextNormalizer.normalizeForSpeech(
      rawText,
      language: _currentLanguage,
    );
    final chunks = singleUtterance
        ? (normalized.isEmpty ? const <String>[] : <String>[normalized])
        : VoiceTextNormalizer.splitIntoSentences(
            normalized,
            maxChunkLength: 450,
          );
    if (chunks.isEmpty) {
      if (sessionId == _speakSessionId) {
        _setSpeakingState(false, null);
      }
      return;
    }

    try {
      await _flutterTts.stop();
    } catch (_) {}

    if (_isDisposed || sessionId != _speakSessionId) return;

    _setSpeakingState(true, messageId);
    bool completedNormally = true;
    bool fellBackOffline = false;

    try {
      for (final chunk in chunks) {
        if (_isDisposed || sessionId != _speakSessionId) {
          completedNormally = false;
          break;
        }
        _nativeTtsErrorOccurred = false;
        try {
          await _flutterTts.speak(chunk);
        } catch (_) {
          _nativeTtsErrorOccurred = true;
        }

        // CRITICAL: Never fall back or continue if user pressed stop/pause or started another voice!
        if (_isDisposed || sessionId != _speakSessionId) {
          completedNormally = false;
          break;
        }

        if (_nativeTtsErrorOccurred &&
            !fellBackOffline &&
            _isCurrentVoiceNetwork()) {
          fellBackOffline = await _tryOfflineFallback(chunk, sessionId);
        }
      }
    } finally {
      if (sessionId == _speakSessionId) {
        _setSpeakingState(false, null);
        if (completedNormally && invokeCompletionCallback && !_isDisposed) {
          onTtsComplete?.call();
        }
      }
    }
  }

  bool _isCurrentVoiceNetwork() => activeVoiceNotifier.value?.isNetwork == true;

  Future<bool> _tryOfflineFallback(String chunk, int sessionId) async {
    if (_isDisposed || sessionId != _speakSessionId) return false;
    final fallback = NeuralVoiceSelector.pickBestOfflineFallback(
      _availableVoices,
    );
    if (fallback == null) return false;
    await _applyVoiceProfile(fallback);
    if (_isDisposed || sessionId != _speakSessionId) return false;
    try {
      await _flutterTts.speak(chunk);
    } catch (_) {}
    return true;
  }

  void _setSpeakingState(bool speaking, String? messageId) {
    _isSpeaking = speaking;
    if (!_isDisposed) {
      isSpeakingNotifier.value = speaking;
      speakingMessageIdNotifier.value = speaking ? messageId : null;
    }
  }

  Future<void> stopSpeaking() async {
    _speakSessionId++;
    _setSpeakingState(false, null);
    try {
      await _flutterTts.stop();
    } catch (_) {}
  }

  Future<void> dispose() async {
    _isDisposed = true;
    _speakSessionId++;
    _cleanupSilenceDetection();

    try {
      if (_isRecording) {
        await _audioRecorder.stop();
        _isRecording = false;
      }
    } catch (_) {}

    try {
      await _flutterTts.stop();
    } catch (_) {}

    try {
      _audioRecorder.dispose();
    } catch (_) {}

    isSpeakingNotifier.dispose();
    speakingMessageIdNotifier.dispose();
    activeVoiceNotifier.dispose();
    recordingAmplitudeNotifier.dispose();
  }
}
