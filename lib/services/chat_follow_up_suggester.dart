// lib/services/chat_follow_up_suggester.dart

/// Pure-Dart generator for contextual quick follow-up chips shown below
/// Midi's latest response in the chat.
class ChatFollowUpSuggester {
  ChatFollowUpSuggester._();

  static List<String> suggest({
    required String lastAssistantMessage,
    required bool isAnimalMode,
    required bool isCaregiverMode,
    bool isFamilyCaregiver = false,
    String? activeProfileName,
    bool hasPrescriptionCard = false,
    bool hasAdherenceChart = false,
    String languageCode = 'es',
  }) {
    final text = lastAssistantMessage.toLowerCase();
    final name = activeProfileName?.trim();
    final hasName = name != null && name.isNotEmpty;
    final lang = languageCode.trim().toLowerCase();
    final isEn = lang.startsWith('en');
    final isPt = lang.startsWith('pt');

    if (hasPrescriptionCard) {
      if (isAnimalMode) {
        if (isEn) {
          return <String>[
            hasName
                ? 'Is it safe for $name by weight?'
                : 'Any veterinary precautions?',
            'How should I give it?',
          ];
        }
        if (isPt) {
          return <String>[
            hasName
                ? 'É seguro para $name pelo peso?'
                : 'Há precauções veterinárias?',
            'Como devo administrar?',
          ];
        }
        return <String>[
          hasName
              ? '¿Es seguro para $name según su peso?'
              : '¿Tiene precauciones veterinarias?',
          '¿Cómo debo administrarlo?',
        ];
      }
      if (isEn) {
        return <String>[
          hasName
              ? 'Any interactions with $name\'s meds?'
              : 'Any interactions with my medications?',
          'How should I take it?',
        ];
      }
      if (isPt) {
        return <String>[
          hasName
              ? 'Há interações com os remédios de $name?'
              : 'Há interações com meus medicamentos?',
          'Como devo tomar?',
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
      if (isEn) {
        return const <String>[
          'Which doses have I missed?',
          'How can I improve my adherence?',
        ];
      }
      if (isPt) {
        return const <String>[
          'Quais doses eu perdi?',
          'Como melhorar minha adesão?',
        ];
      }
      return const <String>[
        '¿Qué dosis he omitido?',
        '¿Cómo mejorar mi adherencia?',
      ];
    }

    if (text.contains('interacci') ||
        text.contains('interact') ||
        text.contains('interaç') ||
        text.contains('tóxic') ||
        text.contains('toxico') ||
        text.contains('toxic') ||
        text.contains('peligr') ||
        text.contains('danger') ||
        text.contains('perig') ||
        text.contains('alergi') ||
        text.contains('allerg') ||
        text.contains('cuidado') ||
        text.contains('caution') ||
        text.contains('mortal') ||
        text.contains('fatal')) {
      if (isEn) {
        return <String>[
          isAnimalMode ? 'View pet treatments' : 'View active medications',
          'Which symptoms should I watch for?',
        ];
      }
      if (isPt) {
        return <String>[
          isAnimalMode ? 'Ver tratamentos dos pets' : 'Ver medicamentos ativos',
          'Quais sintomas devo observar?',
        ];
      }
      return <String>[
        isAnimalMode
            ? 'Ver tratamientos de mascotas'
            : 'Ver medicamentos activos',
        '¿Qué síntomas debo vigilar?',
      ];
    }

    if (text.contains('dosis') ||
        text.contains('dose') ||
        text.contains('pendiente') ||
        text.contains('pending') ||
        text.contains('pendente') ||
        text.contains('toca') ||
        text.contains('due') ||
        text.contains('horario') ||
        text.contains('horário') ||
        text.contains('schedul') ||
        text.contains('recordatorio') ||
        text.contains('remind') ||
        text.contains('lembret') ||
        text.contains('próxima') ||
        text.contains('proxima') ||
        text.contains('next dose')) {
      if (isEn) {
        return const <String>[
          'Mark dose as taken',
          'Snooze 30 minutes',
          'When does treatment end?',
        ];
      }
      if (isPt) {
        return const <String>[
          'Marcar dose como tomada',
          'Adiar 30 minutos',
          'Quando termina o tratamento?',
        ];
      }
      return const <String>[
        'Marcar dosis como tomada',
        'Aplazar 30 minutos',
        '¿Cuándo termina el tratamiento?',
      ];
    }

    if (text.contains('stock') ||
        text.contains('inventario') ||
        text.contains('inventory') ||
        text.contains('estoque') ||
        text.contains('quedan') ||
        text.contains('remaining') ||
        text.contains('restam') ||
        text.contains('caja') ||
        text.contains('box') ||
        text.contains('caixa')) {
      if (isEn) {
        return const <String>[
          'View my active treatments',
          'When does my treatment end?',
        ];
      }
      if (isPt) {
        return const <String>[
          'Ver meus tratamentos ativos',
          'Quando termina meu tratamento?',
        ];
      }
      return const <String>[
        'Ver mis tratamientos activos',
        '¿Cuándo termina mi tratamiento?',
      ];
    }

    if (isAnimalMode) {
      if (isEn) {
        return <String>[
          hasName
              ? 'Active treatments for $name'
              : 'View pet treatments',
          'Which foods are toxic?',
        ];
      }
      if (isPt) {
        return <String>[
          hasName
              ? 'Tratamentos ativos de $name'
              : 'Ver tratamentos dos pets',
          'Quais alimentos são tóxicos?',
        ];
      }
      return <String>[
        hasName
            ? 'Tratamientos activos de $name'
            : 'Ver tratamientos de mascotas',
        '¿Qué alimentos son tóxicos?',
      ];
    }

    if (isCaregiverMode) {
      if (isFamilyCaregiver) {
        if (isEn) {
          return const <String>[
            'Today\'s family doses',
            'Tips for home care routine',
          ];
        }
        if (isPt) {
          return const <String>[
            'Doses de hoje da família',
            'Dicas para rotina em casa',
          ];
        }
        return const <String>[
          'Dosis de hoy de mi familia',
          'Consejos para el cuidado en casa',
        ];
      }
      if (isEn) {
        return const <String>[
          'Today\'s doses by patient',
          'Remind me of the 5 rights',
        ];
      }
      if (isPt) {
        return const <String>[
          'Doses de hoje por paciente',
          'Lembrar os 5 certos',
        ];
      }
      return const <String>[
        'Dosis de hoy por paciente',
        'Recordar los 5 correctos',
      ];
    }

    if (isEn) {
      return const <String>[
        'What doses are due today?',
        'View my adherence report',
      ];
    }
    if (isPt) {
      return const <String>[
        'Quais doses tenho hoje?',
        'Ver meu relatório de adesão',
      ];
    }
    return const <String>[
      '¿Qué dosis me tocan hoy?',
      'Ver mi reporte de adherencia',
    ];
  }
}
