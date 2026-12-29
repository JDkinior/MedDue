// lib/services/chat_follow_up_suggester.dart

/// Pure-Dart generator for contextual quick follow-up chips shown below
/// Midi's latest response in the chat.
class ChatFollowUpSuggester {
  ChatFollowUpSuggester._();

  static List<String> suggest({
    required String lastAssistantMessage,
    required bool isAnimalMode,
    required bool isCaregiverMode,
    String? activeProfileName,
    bool hasPrescriptionCard = false,
    bool hasAdherenceChart = false,
  }) {
    final text = lastAssistantMessage.toLowerCase();
    final name = activeProfileName?.trim();
    final hasName = name != null && name.isNotEmpty;

    if (hasPrescriptionCard) {
      if (isAnimalMode) {
        return <String>[
          hasName
              ? '¿Es seguro para $name según su peso?'
              : '¿Tiene precauciones veterinarias?',
          '¿Cómo debo administrarlo?',
        ];
      }
      return <String>[
        hasName
            ? '¿Tiene interacciones con los medicamentos de $name?'
            : '¿Tiene interacciones con mis medicamentos?',
        '¿Cómo debo tomarlo?',
      ];
    }

    if (hasAdherenceChart) {
      return const <String>[
        '¿Qué dosis he omitido?',
        '¿Cómo mejorar mi adherencia?',
      ];
    }

    if (text.contains('interacci') ||
        text.contains('tóxic') ||
        text.contains('toxico') ||
        text.contains('peligr') ||
        text.contains('alergi') ||
        text.contains('cuidado') ||
        text.contains('mortal')) {
      return <String>[
        isAnimalMode
            ? 'Ver tratamientos de mascotas'
            : 'Ver medicamentos activos',
        '¿Qué síntomas debo vigilar?',
      ];
    }

    if (text.contains('dosis') ||
        text.contains('pendiente') ||
        text.contains('toca') ||
        text.contains('horario') ||
        text.contains('recordatorio') ||
        text.contains('próxima') ||
        text.contains('proxima')) {
      return const <String>[
        'Marcar dosis como tomada',
        'Aplazar 30 minutos',
        '¿Cuándo termina el tratamiento?',
      ];
    }

    if (text.contains('stock') ||
        text.contains('inventario') ||
        text.contains('quedan') ||
        text.contains('caja')) {
      return const <String>[
        'Ver mis tratamientos activos',
        '¿Cuándo termina mi tratamiento?',
      ];
    }

    if (isAnimalMode) {
      return <String>[
        hasName
            ? 'Tratamientos activos de $name'
            : 'Ver tratamientos de mascotas',
        '¿Qué alimentos son tóxicos?',
      ];
    }

    if (isCaregiverMode) {
      return const <String>[
        'Dosis de hoy por paciente',
        'Recordar los 5 correctos',
      ];
    }

    return const <String>[
      '¿Qué dosis me tocan hoy?',
      'Ver mi reporte de adherencia',
    ];
  }
}
