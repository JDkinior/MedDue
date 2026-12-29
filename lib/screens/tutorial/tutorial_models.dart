import 'package:flutter/material.dart';
import 'package:meditime/core/app_icons.dart';

enum TutorialModuleId {
  core,
  caregiver,
  animals,
  pro,
}

enum TutorialIllustrationType {
  coreRecipes,
  coreCalendar,
  coreProgress,
  coreMidi,
  caregiverSelector,
  caregiverProfiles,
  caregiverMissedAlert,
  caregiverPersonalToggle,
  animalProfile,
  animalSwitchPersonal,
  animalTeamSync,
  animalMissedAlert,
  proUnlimitedWidgets,
  proMidiVoice,
  proPdfReports,
  proQrShare,
}

@immutable
class TutorialSlide {
  final String category;
  final String title;
  final String description;
  final List<String> bullets;
  final TutorialIllustrationType illustration;
  final Color accentColor;

  const TutorialSlide({
    required this.category,
    required this.title,
    required this.description,
    required this.bullets,
    required this.illustration,
    required this.accentColor,
  });
}

@immutable
class TutorialModule {
  final TutorialModuleId id;
  final String title;
  final String subtitle;
  final AppIconData icon;
  final Color accentColor;
  final Color secondaryColor;
  final List<TutorialSlide> slides;
  final String primaryActionLabel;

  const TutorialModule({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.secondaryColor,
    required this.slides,
    required this.primaryActionLabel,
  });
}

/// Catálogo centralizado de guías interactivas de MedDue.
class TutorialCatalog {
  TutorialCatalog._();

  static const Color _coreAccent = Color(0xFF2563EB);
  static const Color _coreSecondary = Color(0xFF6366F1);
  static const Color _caregiverAccent = Color(0xFF8B62D4);
  static const Color _caregiverSecondary = Color(0xFF6366F1);
  static const Color _animalAccent = Color(0xFF389E6A);
  static const Color _animalSecondary = Color(0xFF059669);
  static const Color _proAccent = Color(0xFF7C3AED);
  static const Color _proSecondary = Color(0xFF2563EB);

  static List<TutorialModule> buildModules() {
    return const [
      TutorialModule(
        id: TutorialModuleId.core,
        title: 'Recorrido Esencial',
        subtitle: 'Recetas, calendario, progreso y asistente Midi.',
        icon: HugeIcons.strokeRoundedBookOpen01,
        accentColor: _coreAccent,
        secondaryColor: _coreSecondary,
        primaryActionLabel: 'Iniciar recorrido en pantalla',
        slides: [
          TutorialSlide(
            category: 'Recetas',
            title: 'Tu agenda diaria de recetas',
            description:
                'Registra tus tratamientos con dosis, horarios e inventario automático. Confirma cada toma desde Inicio o directo en la notificación.',
            bullets: [
              'Alertas automáticas, activas o en modo alarma.',
              'Control de stock restante para saber cuándo reponer.',
              'Historial claro por día y medicamento.',
            ],
            illustration: TutorialIllustrationType.coreRecipes,
            accentColor: _coreAccent,
          ),
          TutorialSlide(
            category: 'Calendario',
            title: 'Calendario y vista de horarios',
            description:
                'Alterna entre vista semanal y mensual para anticipar tus próximas dosis y revisar con facilidad días anteriores.',
            bullets: [
              'Indicadores visuales de tomas tomadas, omitidas o pendientes.',
              'Cambia de día con un toque para editar o confirmar.',
            ],
            illustration: TutorialIllustrationType.coreCalendar,
            accentColor: _coreAccent,
          ),
          TutorialSlide(
            category: 'Progreso',
            title: 'Adherencia y rachas',
            description:
                'Sigue tu porcentaje de cumplimiento, tu racha actual y los horarios en los que más necesitas reforzar tus recordatorios.',
            bullets: [
              'Filtros por semana, mes, año o historial completo.',
              'Resumen visual de tomas a tiempo, omitidas y aplazadas.',
            ],
            illustration: TutorialIllustrationType.coreProgress,
            accentColor: _coreAccent,
          ),
          TutorialSlide(
            category: 'Asistente IA',
            title: 'Midi, tu asistente inteligente',
            description:
                'Resuelve dudas sobre tus medicamentos, horarios, efectos secundarios o recordatorios en cualquier momento.',
            bullets: [
              'Disponible desde el botón superior en Inicio.',
              'Con MedDue Pro incluye respuestas y dictado por voz.',
            ],
            illustration: TutorialIllustrationType.coreMidi,
            accentColor: _coreSecondary,
          ),
        ],
      ),
      TutorialModule(
        id: TutorialModuleId.caregiver,
        title: 'Modo Cuidador y Familia',
        subtitle: 'Pacientes, vínculos por QR y alertas si olvidan una dosis.',
        icon: HugeIcons.strokeRoundedShield01,
        accentColor: _caregiverAccent,
        secondaryColor: _caregiverSecondary,
        primaryActionLabel: 'Gestionar Pacientes',
        slides: [
          TutorialSlide(
            category: 'Selector',
            title: 'Cambia de persona en un toque',
            description:
                'Desde la barra superior alterna entre Mi Perfil, Vista General (Todos) o la agenda individual de cada familiar o paciente.',
            bullets: [
              'Vista General reúne todas las tomas del día en un solo lugar.',
              'Cada perfil tiene su color e historial independiente.',
            ],
            illustration: TutorialIllustrationType.caregiverSelector,
            accentColor: _caregiverAccent,
          ),
          TutorialSlide(
            category: 'Vínculos',
            title: 'Fichas locales o cuentas vinculadas',
            description:
                'Crea fichas locales en tu teléfono o vincula cuentas reales mediante QR, enlace o correo. En Clínicas y Hospitales agrega pisos, habitaciones y camas.',
            bullets: [
              'Edita apodos (ej. "Abuelo Carlos"), roles y notas médicas.',
              'Sincronización en vivo entre titular y familiares unidos.',
            ],
            illustration: TutorialIllustrationType.caregiverProfiles,
            accentColor: _caregiverAccent,
          ),
          TutorialSlide(
            category: 'Alertas',
            title: 'Aviso si no marca su dosis',
            description:
                'Si un familiar no marca su toma tras 5, 15, 30, 45 o 60 minutos, recibirás una notificación interactiva para recordarle o marcarla tú.',
            bullets: [
              'Configurable globalmente o por cada miembro.',
              'Botones rápidos: Tomar, Omitir o Aplazar.',
            ],
            illustration: TutorialIllustrationType.caregiverMissedAlert,
            accentColor: Color(0xFFD97706),
          ),
          TutorialSlide(
            category: 'Mi Perfil',
            title: 'Tus recetas siempre accesibles',
            description:
                'Por defecto Mi Perfil (Mis Recetas) sigue visible en la app. Si usas un teléfono solo para pacientes, puedes ocultarlo desde configuración.',
            bullets: [
              'Activable o desactivable cuando quieras.',
              'Nunca pierdes tus propios tratamientos ni recordatorios.',
            ],
            illustration: TutorialIllustrationType.caregiverPersonalToggle,
            accentColor: _caregiverSecondary,
          ),
        ],
      ),
      TutorialModule(
        id: TutorialModuleId.animals,
        title: 'Modo Mascotas y Veterinaria',
        subtitle: 'Fichas por especie, equipo vet y alertas de dosis.',
        icon: HugeIcons.strokeRoundedPawPrint,
        accentColor: _animalAccent,
        secondaryColor: _animalSecondary,
        primaryActionLabel: 'Gestionar Mascotas',
        slides: [
          TutorialSlide(
            category: 'Fichas',
            title: 'Fichas veterinarias completas',
            description:
                'Registra especie, raza, peso, microchip y box o jaula (en plan Veterinarias) con un tema visual verde pensado para distinguirlas al instante.',
            bullets: [
              'Ideal para perros, gatos, aves y exóticos.',
              'En Pro Personal o Familiar puedes llevar tus mascotas en casa.',
            ],
            illustration: TutorialIllustrationType.animalProfile,
            accentColor: _animalAccent,
          ),
          TutorialSlide(
            category: 'Flexibilidad',
            title: 'Alterna entre Mascotas y tus recetas',
            description:
                'Usa el selector superior para ver tus mascotas o volver a Mi Perfil (Mis Recetas). En Pro Familiar cambia con un toque entre Familia y Mascotas.',
            bullets: [
              'Mi Perfil está visible por defecto en modo Veterinario.',
              'Puedes ocultarlo si el dispositivo es exclusivo de la clínica.',
            ],
            illustration: TutorialIllustrationType.animalSwitchPersonal,
            accentColor: _animalSecondary,
          ),
          TutorialSlide(
            category: 'Equipo Vet',
            title: 'Directorio compartido en tiempo real',
            description:
                'En MedDue Veterinarias todo el equipo (veterinarios, auxiliares y recepción) comparte los mismos pacientes y tratamientos en vivo.',
            bullets: [
              'Invita al equipo con QR o enlace desde el menú lateral.',
              'Cada cambio de dosis se sincroniza automáticamente.',
            ],
            illustration: TutorialIllustrationType.animalTeamSync,
            accentColor: _animalAccent,
          ),
          TutorialSlide(
            category: 'Seguimiento',
            title: 'Alertas de dosis pendientes',
            description:
                'Activa el seguimiento de 5 a 60 minutos para recibir un aviso si nadie confirmó la toma de una mascota o paciente veterinario.',
            bullets: [
              'Evita duplicar o saltar dosis entre turnos.',
              'Confirma al instante desde la notificación.',
            ],
            illustration: TutorialIllustrationType.animalMissedAlert,
            accentColor: Color(0xFFD97706),
          ),
        ],
      ),
      TutorialModule(
        id: TutorialModuleId.pro,
        title: 'Beneficios MedDue Pro',
        subtitle: 'IA con voz, reportes PDF, widgets y planes compartidos.',
        icon: HugeIcons.strokeRoundedCrown,
        accentColor: _proAccent,
        secondaryColor: _proSecondary,
        primaryActionLabel: 'Explorar MedDue Pro',
        slides: [
          TutorialSlide(
            category: 'Sin límites',
            title: 'Tratamientos y widgets en inicio',
            description:
                'Registra todos los tratamientos y perfiles que necesites, y añade widgets interactivos a tu pantalla de inicio para confirmar dosis sin abrir la app.',
            bullets: [
              'Sin tope de recetas activas ni perfiles.',
              'Acceso directo a próximas tomas y asistente Midi.',
            ],
            illustration: TutorialIllustrationType.proUnlimitedWidgets,
            accentColor: _proAccent,
          ),
          TutorialSlide(
            category: 'Midi Voz',
            title: 'Asistente Midi IA con voz',
            description:
                'Habla directamente con Midi para resolver dudas, revisar tus recetas activas y recibir explicaciones claras en audio.',
            bullets: [
              'Respuestas adaptadas a tu modo (Personal, Cuidador o Vet).',
              'Ahorra tiempo escribiendo menos.',
            ],
            illustration: TutorialIllustrationType.proMidiVoice,
            accentColor: _proSecondary,
          ),
          TutorialSlide(
            category: 'Reportes',
            title: 'Reportes médicos en PDF',
            description:
                'Genera informes estructurados de adherencia, dosis omitidas y evolución para compartir fácilmente con tu médico o veterinario.',
            bullets: [
              'Exportación lista para imprimir o enviar por WhatsApp.',
              'Disponible para cada perfil o mascota.',
            ],
            illustration: TutorialIllustrationType.proPdfReports,
            accentColor: Color(0xFF0284C7),
          ),
          TutorialSlide(
            category: 'Equipos',
            title: 'Comparte por QR, enlace o correo',
            description:
                'Invita hasta 5 familiares o de 10 a 50 profesionales en Veterinarias, Clínicas u Hospitales. Administra nombres, roles y alertas por miembro.',
            bullets: [
              'Regenera el QR cuando necesites revocar accesos previos.',
              'Los miembros pueden salir del grupo en cualquier momento.',
            ],
            illustration: TutorialIllustrationType.proQrShare,
            accentColor: _proAccent,
          ),
        ],
      ),
    ];
  }

  static TutorialModule byId(TutorialModuleId id) {
    return buildModules().firstWhere((m) => m.id == id);
  }
}
