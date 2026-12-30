// lib/services/midi_feedback_service.dart
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

enum MidiFeedbackCategory {
  incorrectInfo('incorrect_info', 'Información incorrecta'),
  doseError('dose_error', 'Error de dosis / horario'),
  voiceIssue('voice_issue', 'Problema de voz'),
  appBug('app_bug', 'Falla de la app'),
  other('other', 'Otro');

  const MidiFeedbackCategory(this.value, this.label);

  final String value;
  final String label;
}

class MidiFeedbackService {
  MidiFeedbackService._();

  static const String collectionName = 'midi_feedback_reports';

  static String _clampString(String input, int maxLength) {
    final trimmed = input.trim();
    if (trimmed.length <= maxLength) return trimmed;
    return trimmed.substring(0, maxLength);
  }

  /// Builds a validated Firestore payload matching `firestore.rules` strictly.
  static Map<String, dynamic> buildReportPayload({
    required String userId,
    required MidiFeedbackCategory category,
    required String midiMessage,
    String comment = '',
    String userPrompt = '',
    required String appMode,
    required String appVersion,
    required String platform,
  }) {
    final safeUserId = _clampString(userId, 128);
    final safeMidiMessage = _clampString(midiMessage, 2000);
    if (safeUserId.isEmpty) {
      throw ArgumentError('userId cannot be empty.');
    }
    if (safeMidiMessage.isEmpty) {
      throw ArgumentError('midiMessage cannot be empty.');
    }

    return <String, dynamic>{
      'userId': safeUserId,
      'category': category.value,
      'comment': _clampString(comment, 1000),
      'midiMessage': safeMidiMessage,
      'userPrompt': _clampString(userPrompt, 1000),
      'appMode': _clampString(appMode.isEmpty ? 'personal' : appMode, 40),
      'appVersion': _clampString(appVersion.isEmpty ? 'unknown' : appVersion, 40),
      'platform': _clampString(platform.isEmpty ? 'unknown' : platform, 30),
      'status': 'new',
    };
  }

  static String _currentPlatform() {
    if (kIsWeb) return 'web';
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    return Platform.operatingSystem;
  }

  /// Submits an error/feedback report for a Midi response to Firestore.
  static Future<void> submitReport({
    required String userId,
    required MidiFeedbackCategory category,
    required String midiMessage,
    String comment = '',
    String userPrompt = '',
    required String appMode,
  }) async {
    String version = 'unknown';
    try {
      final info = await PackageInfo.fromPlatform();
      version = info.buildNumber.isNotEmpty
          ? '${info.version}+${info.buildNumber}'
          : info.version;
    } catch (_) {}

    final payload = buildReportPayload(
      userId: userId,
      category: category,
      midiMessage: midiMessage,
      comment: comment,
      userPrompt: userPrompt,
      appMode: appMode,
      appVersion: version,
      platform: _currentPlatform(),
    );
    payload['createdAt'] = FieldValue.serverTimestamp();

    await FirebaseFirestore.instance.collection(collectionName).add(payload);
  }
}
