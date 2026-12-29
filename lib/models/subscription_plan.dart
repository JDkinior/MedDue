import 'package:flutter/material.dart';
import 'package:meditime/core/app_icons.dart';

/// Segmentos principales de suscripción en MedDue.
enum PlanSegment {
  personalFamily,
  enterprise,
}

/// Representa un usuario invitado o activo dentro de un plan multiusuario.
@immutable
class SubscriptionMember {
  final String? uid;
  final String email;
  final String role;
  final String status; // 'invited' | 'active'
  final DateTime invitedAt;
  final String? displayName;
  final bool alertOnMissedDose;
  final int missedDoseDelayMinutes;

  const SubscriptionMember({
    this.uid,
    required this.email,
    required this.role,
    required this.status,
    required this.invitedAt,
    this.displayName,
    this.alertOnMissedDose = false,
    this.missedDoseDelayMinutes = 15,
  });

  bool get isActive => status == 'active';

  Map<String, dynamic> toMap() => {
        if (uid != null && uid!.trim().isNotEmpty) 'uid': uid!.trim(),
        'email': email.trim().toLowerCase(),
        'role': role,
        'status': status,
        'invitedAt': invitedAt.toIso8601String(),
        if (displayName != null && displayName!.trim().isNotEmpty)
          'displayName': displayName!.trim(),
        'alertOnMissedDose': alertOnMissedDose,
        'missedDoseDelayMinutes': missedDoseDelayMinutes,
      };

  factory SubscriptionMember.fromMap(Map<String, dynamic> map) {
    final rawUid = map['uid'] as String?;
    final rawName = map['displayName'] as String?;
    return SubscriptionMember(
      uid: (rawUid != null && rawUid.trim().isNotEmpty) ? rawUid.trim() : null,
      email: (map['email'] as String? ?? '').trim().toLowerCase(),
      role: map['role'] as String? ?? 'Miembro',
      status: map['status'] as String? ?? 'invited',
      invitedAt: DateTime.tryParse(map['invitedAt'] as String? ?? '') ??
          DateTime.now(),
      displayName: (rawName != null && rawName.trim().isNotEmpty)
          ? rawName.trim()
          : null,
      alertOnMissedDose: map['alertOnMissedDose'] == true,
      missedDoseDelayMinutes:
          (map['missedDoseDelayMinutes'] as num?)?.toInt() ?? 15,
    );
  }

  SubscriptionMember copyWith({
    String? uid,
    String? email,
    String? role,
    String? status,
    DateTime? invitedAt,
    String? displayName,
    bool clearDisplayName = false,
    bool? alertOnMissedDose,
    int? missedDoseDelayMinutes,
  }) {
    return SubscriptionMember(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      role: role ?? this.role,
      status: status ?? this.status,
      invitedAt: invitedAt ?? this.invitedAt,
      displayName: clearDisplayName ? null : (displayName ?? this.displayName),
      alertOnMissedDose: alertOnMissedDose ?? this.alertOnMissedDose,
      missedDoseDelayMinutes:
          missedDoseDelayMinutes ?? this.missedDoseDelayMinutes,
    );
  }
}

/// Definición de un plan de suscripción MedDue Pro / Empresarial.
@immutable
class SubscriptionPlan {
  final String id;
  final String name;
  final String tagline;
  final PlanSegment segment;
  final String? badge;
  final int monthlyPriceCop;
  final int annualPriceCop;
  final int maxSeats;
  final Color accentColor;
  final Color secondaryColor;
  final AppIconData icon;
  final List<String> features;
  final bool supportsOrganizationName;
  final List<String> defaultRoles;
  final bool canUseCaregiverFamiliar;
  final bool canUseCaregiverClinical;
  final bool canUseAnimalHome;
  final bool canUseAnimalClinic;

  const SubscriptionPlan({
    required this.id,
    required this.name,
    required this.tagline,
    required this.segment,
    this.badge,
    required this.monthlyPriceCop,
    required this.annualPriceCop,
    required this.maxSeats,
    required this.accentColor,
    required this.secondaryColor,
    required this.icon,
    required this.features,
    this.supportsOrganizationName = false,
    this.defaultRoles = const ['Familiar', 'Cuidador'],
    this.canUseCaregiverFamiliar = false,
    this.canUseCaregiverClinical = false,
    this.canUseAnimalHome = false,
    this.canUseAnimalClinic = false,
  });

  bool get isMultiUser => maxSeats > 1;
  bool get canUseCaregiverMode =>
      canUseCaregiverFamiliar || canUseCaregiverClinical;
  bool get canUseAnimalMode => canUseAnimalHome || canUseAnimalClinic;

  int get savingsPercent {
    final fullYear = monthlyPriceCop * 12;
    if (fullYear <= 0) return 0;
    return (((fullYear - annualPriceCop) / fullYear) * 100).round();
  }

  String formattedPrice(String tier) {
    final amount = tier == 'annual' ? annualPriceCop : monthlyPriceCop;
    return '\$${_formatCop(amount)}';
  }

  String monthlyEquivalentFormatted() {
    final perMonth = (annualPriceCop / 12).round();
    return '\$${_formatCop(perMonth)}/mes';
  }

  static String _formatCop(int amount) {
    final s = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final reverseIndex = s.length - i;
      buffer.write(s[i]);
      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write('.');
      }
    }
    return buffer.toString();
  }
}

/// Catálogo oficial de planes MedDue.
class SubscriptionPlans {
  SubscriptionPlans._();

  static const SubscriptionPlan proPersonal = SubscriptionPlan(
    id: 'pro_personal',
    name: 'MedDue Pro Personal',
    tagline: 'Todo el poder de MedDue para tu salud diaria sin límites.',
    segment: PlanSegment.personalFamily,
    monthlyPriceCop: 5900,
    annualPriceCop: 39900,
    maxSeats: 1,
    accentColor: Color(0xFF2563EB),
    secondaryColor: Color(0xFF6366F1),
    icon: HugeIcons.strokeRoundedCrown,
    canUseCaregiverFamiliar: false,
    canUseCaregiverClinical: false,
    canUseAnimalHome: true,
    canUseAnimalClinic: false,
    features: [
      'Tratamientos y medicamentos ilimitados',
      'Asistente Midi con voz e IA Pro',
      'Reportes clínicos de adherencia en PDF',
      'Modo Mascota en casa (uso individual)',
      'Widgets interactivos en pantalla de inicio',
    ],
    defaultRoles: ['Personal'],
  );

  static const SubscriptionPlan proFamily = SubscriptionPlan(
    id: 'pro_family',
    name: 'MedDue Pro Familiar',
    tagline: 'Comparte la cuenta con familiares o cuidadores mediante QR o correo.',
    segment: PlanSegment.personalFamily,
    badge: 'MÁS POPULAR',
    monthlyPriceCop: 11900,
    annualPriceCop: 89900,
    maxSeats: 5,
    accentColor: Color(0xFF7C3AED),
    secondaryColor: Color(0xFF2563EB),
    icon: HugeIcons.strokeRoundedUserGroup,
    supportsOrganizationName: true,
    canUseCaregiverFamiliar: true,
    canUseCaregiverClinical: false,
    canUseAnimalHome: true,
    canUseAnimalClinic: false,
    features: [
      'Hasta 5 usuarios vinculados por QR, enlace o correo',
      'Modo Cuidador Familiar y Mascotas en casa con alertas si olvidan una dosis',
      'Calendarios, dosis y alertas sincronizadas',
      'Reportes médicos en PDF e IA Midi con voz',
    ],
    defaultRoles: ['Familiar', 'Cuidador', 'Mascotas'],
  );

  static const SubscriptionPlan vetClinic = SubscriptionPlan(
    id: 'vet_clinic',
    name: 'MedDue Veterinarias',
    tagline: 'Control integral de tratamientos veterinarios para clínicas y equipos.',
    segment: PlanSegment.enterprise,
    badge: 'VETERINARIAS',
    monthlyPriceCop: 49900,
    annualPriceCop: 449000,
    maxSeats: 10,
    accentColor: Color(0xFF059669),
    secondaryColor: Color(0xFF10B981),
    icon: HugeIcons.strokeRoundedPawPrint,
    supportsOrganizationName: true,
    canUseCaregiverFamiliar: false,
    canUseCaregiverClinical: false,
    canUseAnimalHome: true,
    canUseAnimalClinic: true,
    features: [
      'Hasta 10 veterinarios/auxiliares vía QR o correo',
      'Modo Animales avanzado multi-especie ilimitado',
      'Protocolos y alertas farmacológicas con IA',
      'Exportación PDF de seguimiento para tutores',
    ],
    defaultRoles: ['Veterinario', 'Auxiliar', 'Recepción'],
  );

  static const SubscriptionPlan clinicPro = SubscriptionPlan(
    id: 'clinic_pro',
    name: 'MedDue Clínicas',
    tagline: 'Coordinación terapéutica para consultorios, EPS y atención domiciliaria.',
    segment: PlanSegment.enterprise,
    badge: 'CLÍNICAS',
    monthlyPriceCop: 79900,
    annualPriceCop: 699000,
    maxSeats: 15,
    accentColor: Color(0xFF0284C7),
    secondaryColor: Color(0xFF2563EB),
    icon: HugeIcons.strokeRoundedClinic,
    supportsOrganizationName: true,
    canUseCaregiverFamiliar: true,
    canUseCaregiverClinical: true,
    canUseAnimalHome: false,
    canUseAnimalClinic: false,
    features: [
      'Hasta 15 profesionales conectados con QR o correo',
      'Gestión multi-paciente con perfiles y alertas',
      'Asistente clínico Midi IA Pro con voz',
      'Reportes PDF estructurados de adherencia',
    ],
    defaultRoles: ['Médico', 'Enfermero/a', 'Cuidador'],
  );

  static const SubscriptionPlan hospitalEnterprise = SubscriptionPlan(
    id: 'hospital_enterprise',
    name: 'MedDue Hospitales',
    tagline: 'Escala institucional para hospitales, fundaciones y redes de salud.',
    segment: PlanSegment.enterprise,
    badge: 'HOSPITALES',
    monthlyPriceCop: 199900,
    annualPriceCop: 1799000,
    maxSeats: 50,
    accentColor: Color(0xFFD97706),
    secondaryColor: Color(0xFF4F46E5),
    icon: HugeIcons.strokeRoundedHospital01,
    supportsOrganizationName: true,
    canUseCaregiverFamiliar: true,
    canUseCaregiverClinical: true,
    canUseAnimalHome: false,
    canUseAnimalClinic: false,
    features: [
      'Hasta 50 usuarios con código QR y gestión de roles',
      'Panel de equipo centralizado y revocación rápida',
      'Tratamientos, pacientes y reportes PDF sin límite',
      'Soporte prioritario y acompañamiento institucional',
    ],
    defaultRoles: ['Médico', 'Enfermero/a', 'Coordinador'],
  );

  static const List<SubscriptionPlan> all = [
    proPersonal,
    proFamily,
    vetClinic,
    clinicPro,
    hospitalEnterprise,
  ];

  static List<SubscriptionPlan> bySegment(PlanSegment segment) {
    return all.where((plan) => plan.segment == segment).toList();
  }

  static SubscriptionPlan byId(String? id) {
    if (id == null || id.isEmpty) return proPersonal;
    for (final plan in all) {
      if (plan.id == id) return plan;
    }
    return proPersonal;
  }
}
