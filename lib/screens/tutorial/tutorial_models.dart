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

  static List<TutorialModule> buildModules({String languageCode = 'es'}) {
    if (languageCode.startsWith('en')) return _buildModulesEn();
    if (languageCode.startsWith('pt')) return _buildModulesPt();
    return _buildModulesEs();
  }

  static List<TutorialModule> _buildModulesEs() {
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

  static TutorialModule byId(
    TutorialModuleId id, {
    String languageCode = 'es',
  }) {
    return buildModules(languageCode: languageCode).firstWhere((m) => m.id == id);
  }

  static List<TutorialModule> _buildModulesEn() {
    return const [
      TutorialModule(
        id: TutorialModuleId.core,
        title: 'Essential Tour',
        subtitle: 'Prescriptions, calendar, progress, and Midi assistant.',
        icon: HugeIcons.strokeRoundedBookOpen01,
        accentColor: _coreAccent,
        secondaryColor: _coreSecondary,
        primaryActionLabel: 'Start interactive tour',
        slides: [
          TutorialSlide(
            category: 'Prescriptions',
            title: 'Your daily prescription schedule',
            description:
                'Log treatments with doses, times, and automatic inventory. Confirm each dose from Home or right from the notification.',
            bullets: [
              'Informational, active, or full-screen alarm reminders.',
              'Remaining stock tracking so you know when to refill.',
              'Clear daily history grouped by medication.',
            ],
            illustration: TutorialIllustrationType.coreRecipes,
            accentColor: _coreAccent,
          ),
          TutorialSlide(
            category: 'Calendar',
            title: 'Calendar and schedule views',
            description:
                'Switch between weekly, biweekly, and monthly views to anticipate upcoming doses and review past days easily.',
            bullets: [
              'Visual indicators for taken, skipped, or pending doses.',
              'Tap any day to edit or confirm entries.',
            ],
            illustration: TutorialIllustrationType.coreCalendar,
            accentColor: _coreAccent,
          ),
          TutorialSlide(
            category: 'Progress',
            title: 'Adherence and streaks',
            description:
                'Track your completion rate, current streak, and the times where your reminders need the most attention.',
            bullets: [
              'Filter by week, month, year, or all time.',
              'Visual summary of on-time, skipped, and snoozed doses.',
            ],
            illustration: TutorialIllustrationType.coreProgress,
            accentColor: _coreAccent,
          ),
          TutorialSlide(
            category: 'AI Assistant',
            title: 'Midi, your smart assistant',
            description:
                'Get answers about your medications, schedules, side effects, or reminders anytime.',
            bullets: [
              'Available from the top button on Home.',
              'With MedDue Pro, includes voice responses and dictation.',
            ],
            illustration: TutorialIllustrationType.coreMidi,
            accentColor: _coreSecondary,
          ),
        ],
      ),
      TutorialModule(
        id: TutorialModuleId.caregiver,
        title: 'Caregiver & Family Mode',
        subtitle: 'Patients, QR links, and alerts if a dose is missed.',
        icon: HugeIcons.strokeRoundedShield01,
        accentColor: _caregiverAccent,
        secondaryColor: _caregiverSecondary,
        primaryActionLabel: 'Manage Patients',
        slides: [
          TutorialSlide(
            category: 'Selector',
            title: 'Switch profiles in one tap',
            description:
                'From the top bar, toggle between My Profile, General View (All), or each family member or patient schedule.',
            bullets: [
              'General View gathers every dose of the day in one place.',
              'Each profile keeps its own color and independent history.',
            ],
            illustration: TutorialIllustrationType.caregiverSelector,
            accentColor: _caregiverAccent,
          ),
          TutorialSlide(
            category: 'Links',
            title: 'Local profiles or linked accounts',
            description:
                'Create local profiles on your phone or link real accounts via QR, invite link, or email. Clinics & Hospitals add floors, rooms, and beds.',
            bullets: [
              'Customize nicknames (e.g., "Grandpa Carlos"), roles, and medical notes.',
              'Live sync between owner and joined family members.',
            ],
            illustration: TutorialIllustrationType.caregiverProfiles,
            accentColor: _caregiverAccent,
          ),
          TutorialSlide(
            category: 'Alerts',
            title: 'Follow-up if a dose is missed',
            description:
                'If a member does not confirm their dose after 5, 15, 30, 45, or 60 minutes, you receive an interactive alert to remind them or log it.',
            bullets: [
              'Configurable globally or per member.',
              'Quick actions: Take, Skip, or Snooze.',
            ],
            illustration: TutorialIllustrationType.caregiverMissedAlert,
            accentColor: Color(0xFFD97706),
          ),
          TutorialSlide(
            category: 'My Profile',
            title: 'Your prescriptions stay accessible',
            description:
                'By default My Profile (My Prescriptions) remains visible. If this phone is only for patients, you can hide it in settings.',
            bullets: [
              'Toggle on or off whenever you need.',
              'You never lose your own treatments or reminders.',
            ],
            illustration: TutorialIllustrationType.caregiverPersonalToggle,
            accentColor: _caregiverSecondary,
          ),
        ],
      ),
      TutorialModule(
        id: TutorialModuleId.animals,
        title: 'Pets & Veterinary Mode',
        subtitle: 'Species profiles, vet team sync, and dose alerts.',
        icon: HugeIcons.strokeRoundedPawPrint,
        accentColor: _animalAccent,
        secondaryColor: _animalSecondary,
        primaryActionLabel: 'Manage Pets',
        slides: [
          TutorialSlide(
            category: 'Profiles',
            title: 'Complete veterinary records',
            description:
                'Track species, breed, weight, microchip, and box or cage (on Vet plans) with a distinct green theme for instant clarity.',
            bullets: [
              'Ideal for dogs, cats, birds, and exotic pets.',
              'On Pro Personal or Family you can manage pets at home.',
            ],
            illustration: TutorialIllustrationType.animalProfile,
            accentColor: _animalAccent,
          ),
          TutorialSlide(
            category: 'Flexibility',
            title: 'Switch between Pets and your prescriptions',
            description:
                'Use the top selector to view pets or return to My Profile. On Pro Family switch between Family and Pets in one tap.',
            bullets: [
              'My Profile is visible by default in Veterinary mode.',
              'Hide it anytime if the device is dedicated to the clinic.',
            ],
            illustration: TutorialIllustrationType.animalSwitchPersonal,
            accentColor: _animalSecondary,
          ),
          TutorialSlide(
            category: 'Vet Team',
            title: 'Shared real-time directory',
            description:
                'In MedDue Veterinary, the whole team (vets, assistants, and reception) shares the same patients and treatments live.',
            bullets: [
              'Invite teammates via QR or link from the side menu.',
              'Every dose update syncs automatically.',
            ],
            illustration: TutorialIllustrationType.animalTeamSync,
            accentColor: _animalAccent,
          ),
          TutorialSlide(
            category: 'Follow-up',
            title: 'Pending dose alerts',
            description:
                'Enable 5 to 60 minute follow-up alerts so you are notified if nobody confirmed a pet or veterinary patient dose.',
            bullets: [
              'Avoid duplicating or skipping doses across shifts.',
              'Confirm instantly from the notification.',
            ],
            illustration: TutorialIllustrationType.animalMissedAlert,
            accentColor: Color(0xFFD97706),
          ),
        ],
      ),
      TutorialModule(
        id: TutorialModuleId.pro,
        title: 'MedDue Pro Benefits',
        subtitle: 'Voice AI, PDF reports, widgets, and shared plans.',
        icon: HugeIcons.strokeRoundedCrown,
        accentColor: _proAccent,
        secondaryColor: _proSecondary,
        primaryActionLabel: 'Explore MedDue Pro',
        slides: [
          TutorialSlide(
            category: 'Unlimited',
            title: 'Treatments and home widgets',
            description:
                'Add as many treatments and profiles as you need, plus interactive home-screen widgets to log doses without opening the app.',
            bullets: [
              'No cap on active prescriptions or profiles.',
              'Quick access to upcoming doses and Midi assistant.',
            ],
            illustration: TutorialIllustrationType.proUnlimitedWidgets,
            accentColor: _proAccent,
          ),
          TutorialSlide(
            category: 'Midi Voice',
            title: 'Voice-enabled Midi AI',
            description:
                'Talk directly with Midi to resolve questions, check active prescriptions, and hear clear audio explanations.',
            bullets: [
              'Tailored responses for Personal, Caregiver, or Vet mode.',
              'Save time by typing less.',
            ],
            illustration: TutorialIllustrationType.proMidiVoice,
            accentColor: _proSecondary,
          ),
          TutorialSlide(
            category: 'Reports',
            title: 'PDF medical reports',
            description:
                'Generate structured adherence, missed-dose, and evolution reports ready to share with your doctor or veterinarian.',
            bullets: [
              'Ready to print or share via messaging apps.',
              'Available for each profile or pet.',
            ],
            illustration: TutorialIllustrationType.proPdfReports,
            accentColor: Color(0xFF0284C7),
          ),
          TutorialSlide(
            category: 'Teams',
            title: 'Share via QR, link, or email',
            description:
                'Invite up to 5 family members or 10 to 50 staff members in Veterinary, Clinic, or Hospital plans. Manage names, roles, and alerts.',
            bullets: [
              'Regenerate the QR code whenever you need to revoke previous invites.',
              'Members can leave the group at any time.',
            ],
            illustration: TutorialIllustrationType.proQrShare,
            accentColor: _proAccent,
          ),
        ],
      ),
    ];
  }

  static List<TutorialModule> _buildModulesPt() {
    return const [
      TutorialModule(
        id: TutorialModuleId.core,
        title: 'Tour Essencial',
        subtitle: 'Receitas, calendário, progresso e assistente Midi.',
        icon: HugeIcons.strokeRoundedBookOpen01,
        accentColor: _coreAccent,
        secondaryColor: _coreSecondary,
        primaryActionLabel: 'Iniciar tour na tela',
        slides: [
          TutorialSlide(
            category: 'Receitas',
            title: 'Sua agenda diária de receitas',
            description:
                'Cadastre tratamentos com doses, horários e estoque automático. Confirme cada dose na tela inicial ou pela notificação.',
            bullets: [
              'Lembretes informativos, ativos ou em modo alarme.',
              'Controle de estoque restante para saber quando repor.',
              'Histórico claro por dia e medicamento.',
            ],
            illustration: TutorialIllustrationType.coreRecipes,
            accentColor: _coreAccent,
          ),
          TutorialSlide(
            category: 'Calendário',
            title: 'Calendário e visualização de horários',
            description:
                'Alterne entre visão semanal, quinzenal e mensal para antecipar próximas doses e revisar dias anteriores.',
            bullets: [
              'Indicadores visuais de doses tomadas, ignoradas ou pendentes.',
              'Toque em qualquer dia para editar ou confirmar.',
            ],
            illustration: TutorialIllustrationType.coreCalendar,
            accentColor: _coreAccent,
          ),
          TutorialSlide(
            category: 'Progresso',
            title: 'Adesão e sequências',
            description:
                'Acompanhe sua taxa de cumprimento, sequência atual e horários em que precisa reforçar os lembretes.',
            bullets: [
              'Filtros por semana, mês, ano ou histórico completo.',
              'Resumo visual de doses no horário, ignoradas e adiadas.',
            ],
            illustration: TutorialIllustrationType.coreProgress,
            accentColor: _coreAccent,
          ),
          TutorialSlide(
            category: 'Assistente IA',
            title: 'Midi, seu assistente inteligente',
            description:
                'Tire dúvidas sobre medicamentos, horários, efeitos colaterais ou lembretes a qualquer momento.',
            bullets: [
              'Disponível pelo botão superior na tela inicial.',
              'Com o MedDue Pro inclui respostas e ditado por voz.',
            ],
            illustration: TutorialIllustrationType.coreMidi,
            accentColor: _coreSecondary,
          ),
        ],
      ),
      TutorialModule(
        id: TutorialModuleId.caregiver,
        title: 'Modo Cuidador e Família',
        subtitle: 'Pacientes, vínculos por QR e alertas de doses esquecidas.',
        icon: HugeIcons.strokeRoundedShield01,
        accentColor: _caregiverAccent,
        secondaryColor: _caregiverSecondary,
        primaryActionLabel: 'Gerenciar Pacientes',
        slides: [
          TutorialSlide(
            category: 'Seletor',
            title: 'Troque de pessoa em um toque',
            description:
                'Na barra superior alterne entre Meu Perfil, Visão Geral (Todos) ou a agenda individual de cada familiar ou paciente.',
            bullets: [
              'A Visão Geral reúne todas as doses do dia em um só lugar.',
              'Cada perfil tem cor e histórico independentes.',
            ],
            illustration: TutorialIllustrationType.caregiverSelector,
            accentColor: _caregiverAccent,
          ),
          TutorialSlide(
            category: 'Vínculos',
            title: 'Perfis locais ou contas vinculadas',
            description:
                'Crie perfis locais no celular ou vincule contas reais via QR, link ou e-mail. Clínicas e Hospitais adicionam andares, quartos e leitos.',
            bullets: [
              'Personalize apelidos (ex.: "Vovô Carlos"), funções e notas médicas.',
              'Sincronização ao vivo entre titular e membros.',
            ],
            illustration: TutorialIllustrationType.caregiverProfiles,
            accentColor: _caregiverAccent,
          ),
          TutorialSlide(
            category: 'Alertas',
            title: 'Aviso se não confirmar a dose',
            description:
                'Se um familiar não confirmar a dose após 5, 15, 30, 45 ou 60 minutos, você recebe um alerta interativo para lembrar ou registrar.',
            bullets: [
              'Configurável globalmente ou por membro.',
              'Ações rápidas: Tomar, Ignorar ou Adiar.',
            ],
            illustration: TutorialIllustrationType.caregiverMissedAlert,
            accentColor: Color(0xFFD97706),
          ),
          TutorialSlide(
            category: 'Meu Perfil',
            title: 'Suas receitas sempre acessíveis',
            description:
                'Por padrão Meu Perfil (Minhas Receitas) permanece visível. Se usar o celular só para pacientes, pode ocultá-lo nas configurações.',
            bullets: [
              'Ative ou desative quando quiser.',
              'Você nunca perde seus próprios tratamentos.',
            ],
            illustration: TutorialIllustrationType.caregiverPersonalToggle,
            accentColor: _caregiverSecondary,
          ),
        ],
      ),
      TutorialModule(
        id: TutorialModuleId.animals,
        title: 'Modo Pets e Veterinária',
        subtitle: 'Perfis por espécie, equipe vet e alertas de dose.',
        icon: HugeIcons.strokeRoundedPawPrint,
        accentColor: _animalAccent,
        secondaryColor: _animalSecondary,
        primaryActionLabel: 'Gerenciar Pets',
        slides: [
          TutorialSlide(
            category: 'Perfis',
            title: 'Fichas veterinárias completas',
            description:
                'Registre espécie, raça, peso, microchip e box ou gaiola (no plano Veterinárias) com tema verde para identificação imediata.',
            bullets: [
              'Ideal para cães, gatos, aves e pets exóticos.',
              'No Pro Pessoal ou Família gerencie seus pets em casa.',
            ],
            illustration: TutorialIllustrationType.animalProfile,
            accentColor: _animalAccent,
          ),
          TutorialSlide(
            category: 'Flexibilidade',
            title: 'Alterne entre Pets e suas receitas',
            description:
                'Use o seletor superior para ver seus pets ou voltar para Meu Perfil. No Pro Família alterne entre Família e Pets em um toque.',
            bullets: [
              'Meu Perfil fica visível por padrão no modo Veterinário.',
              'Oculte quando o aparelho for exclusivo da clínica.',
            ],
            illustration: TutorialIllustrationType.animalSwitchPersonal,
            accentColor: _animalSecondary,
          ),
          TutorialSlide(
            category: 'Equipe Vet',
            title: 'Diretório compartilhado em tempo real',
            description:
                'No MedDue Veterinárias toda a equipe (veterinários, auxiliares e recepção) compartilha os mesmos pacientes ao vivo.',
            bullets: [
              'Convide a equipe via QR ou link pelo menu lateral.',
              'Cada atualização de dose sincroniza automaticamente.',
            ],
            illustration: TutorialIllustrationType.animalTeamSync,
            accentColor: _animalAccent,
          ),
          TutorialSlide(
            category: 'Acompanhamento',
            title: 'Alertas de doses pendentes',
            description:
                'Ative o acompanhamento de 5 a 60 minutos para receber um aviso se ninguém confirmou a dose de um pet ou paciente.',
            bullets: [
              'Evita duplicar ou pular doses entre turnos.',
              'Confirme direto pela notificação.',
            ],
            illustration: TutorialIllustrationType.animalMissedAlert,
            accentColor: Color(0xFFD97706),
          ),
        ],
      ),
      TutorialModule(
        id: TutorialModuleId.pro,
        title: 'Benefícios MedDue Pro',
        subtitle: 'IA por voz, relatórios PDF, widgets e planos compartilhados.',
        icon: HugeIcons.strokeRoundedCrown,
        accentColor: _proAccent,
        secondaryColor: _proSecondary,
        primaryActionLabel: 'Explorar MedDue Pro',
        slides: [
          TutorialSlide(
            category: 'Sem limites',
            title: 'Tratamentos e widgets na tela inicial',
            description:
                'Adicione quantos tratamentos e perfis precisar e use widgets interativos para confirmar doses sem abrir o app.',
            bullets: [
              'Sem limite de receitas ativas ou perfis.',
              'Acesso rápido às próximas doses e ao Midi.',
            ],
            illustration: TutorialIllustrationType.proUnlimitedWidgets,
            accentColor: _proAccent,
          ),
          TutorialSlide(
            category: 'Midi Voz',
            title: 'Assistente Midi IA com voz',
            description:
                'Fale diretamente com o Midi para tirar dúvidas, revisar receitas ativas e ouvir explicações claras em áudio.',
            bullets: [
              'Respostas adaptadas ao modo Pessoal, Cuidador ou Vet.',
              'Economize tempo digitando menos.',
            ],
            illustration: TutorialIllustrationType.proMidiVoice,
            accentColor: _proSecondary,
          ),
          TutorialSlide(
            category: 'Relatórios',
            title: 'Relatórios médicos em PDF',
            description:
                'Gere relatórios estruturados de adesão, doses ignoradas e evolução para compartilhar com seu médico ou veterinário.',
            bullets: [
              'Pronto para imprimir ou enviar por WhatsApp.',
              'Disponível para cada perfil ou pet.',
            ],
            illustration: TutorialIllustrationType.proPdfReports,
            accentColor: Color(0xFF0284C7),
          ),
          TutorialSlide(
            category: 'Equipes',
            title: 'Compartilhe por QR, link ou e-mail',
            description:
                'Convide até 5 familiares ou de 10 a 50 profissionais em planos Veterinárias, Clínicas ou Hospitais.',
            bullets: [
              'Regenere o QR sempre que precisar revogar convites anteriores.',
              'Membros podem sair do grupo a qualquer momento.',
            ],
            illustration: TutorialIllustrationType.proQrShare,
            accentColor: _proAccent,
          ),
        ],
      ),
    ];
  }
}
