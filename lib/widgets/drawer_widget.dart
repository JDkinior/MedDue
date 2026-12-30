import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:meditime/notifiers/profile_notifier.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/screens/shared/ayuda_page.dart';
import 'package:meditime/screens/shared/opciones_page.dart';
import 'package:meditime/screens/reports/reportes_page.dart';
import 'package:meditime/core/utils.dart';
import 'package:meditime/core/constants.dart';
import 'package:meditime/screens/chat/chat_bot_screen.dart';
import 'package:meditime/screens/profile/perfil_page.dart';
import 'package:meditime/screens/caregiver/manage_caregiver_profiles_page.dart';
import 'package:meditime/screens/shared/modo_cuidador_opciones_page.dart';
import 'package:meditime/screens/shared/modo_animales_opciones_page.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/subscription/subscription_page.dart';
import 'package:meditime/widgets/subscription/qr_invite_card.dart';
import 'package:meditime/widgets/profile_avatar.dart';
import 'package:meditime/widgets/frosted_drawer_backdrop.dart';
import 'package:meditime/core/app_icons.dart';

class CustomDrawer extends StatelessWidget {
  static final Future<PackageInfo> _packageInfoFuture = PackageInfo.fromPlatform();

  final VoidCallback onLogout;
  final VoidCallback? onStartTutorial;
  final ValueListenable<ui.Image?>? backdropImage;
  final VoidCallback? onRequestBackdropCapture;

  const CustomDrawer({
    super.key,
    required this.onLogout,
    this.onStartTutorial,
    this.backdropImage,
    this.onRequestBackdropCapture,
  });

  String _obtenerSaludo(BuildContext context) {
    return AppUtils.getLocalizedGreeting(context);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    final profile = context.watch<ProfileNotifier>();
    final caregiver = context.watch<CaregiverNotifier>();
    final preferences = context.watch<PreferenceNotifier>();
    final subscription = context.watch<SubscriptionNotifier>();

    final nameParts = profile.userName?.split(' ');
    final displayName = nameParts?.take(2).join(' ') ?? AppConstants.defaultUserName;
    final profileImagePath = profile.profileImageUrl;

    final isCaregiverActive = caregiver.isCaregiverModeActive;
    final isAnimalActive = preferences.isAnimalMode;

    final headerBgColor = palette.backgroundColor;
    final sectionHeaderColor = palette.secondaryTextColor;
    final dividerColor = palette.borderColor;

    final themeIconColor = palette.drawerIconColor;
    final themeIconBgColor = palette.drawerIconBgColor;

    final isModern = preferences.interfaceStyle == 'modern';
    final highContrast = preferences.highContrast;
    final useGlass = isModern && !highContrast;

    final drawerBody = Container(
      decoration: BoxDecoration(
        color: useGlass ? Colors.transparent : palette.backgroundColor,
        border: useGlass
            ? Border(
                right: BorderSide(
                  color: (isDark ? Colors.white : Colors.black).withValues(alpha: isDark ? 0.12 : 0.08),
                  width: 1.0,
                ),
              )
            : null,
      ),
      child: Column(
              children: [
                // HEADER
                Container(
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).padding.top + 20,
                    left: 20,
                    right: 20,
                    bottom: 24,
                  ),
                  decoration: BoxDecoration(
                    color: useGlass
                        ? (isDark ? Colors.white.withValues(alpha: 0.03) : Colors.black.withValues(alpha: 0.02))
                        : headerBgColor,
                    border: Border(
                      bottom: BorderSide(
                        color: useGlass
                            ? (isDark ? Colors.white : Colors.black).withValues(alpha: isDark ? 0.08 : 0.06)
                            : dividerColor,
                        width: 1,
                      ),
                    ),
                  ),
            child: Row(
              children: [
                // Profile Image with instant local cache and smooth fallback
                ProfileAvatar(
                  radius: 34,
                  localImagePath: profile.localImagePath,
                  imageUrl: profileImagePath,
                  isAnimalMode: isAnimalActive,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _obtenerSaludo(context),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: palette.primaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        displayName,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: palette.secondaryTextColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (isAnimalActive) ...[
                        const SizedBox(height: 8),
                        // Animal Mode Chip Badge (soft sage green)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF163824) : const Color(0xFFEAF5ED),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppIcon(
icon: HugeIcons.strokeRoundedPawPrint,
size: 14,
color: isDark ? const Color(0xFF65C895) : const Color(0xFF389E6A),
),
                              const SizedBox(width: 5),
                              Text(
                                subscription.canUseAnimalClinic
                                    ? 'Veterinaria'
                                    : 'Mascotas',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? const Color(0xFF65C895) : const Color(0xFF389E6A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ] else if (isCaregiverActive) ...[
                        const SizedBox(height: 8),
                        // Caregiver Mode Chip Badge (soft creamy lavender)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF2E2242) : const Color(0xFFF3ECFA),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppIcon(
icon: HugeIcons.strokeRoundedShield01,
size: 14,
color: isDark ? const Color(0xFFBCA2F3) : const Color(0xFF8B62D4),
),
                              const SizedBox(width: 5),
                              Text(
                                caregiver.modeType == CaregiverModeType.clinico
                                    ? (subscription.subscriptionPlanId ==
                                            SubscriptionPlans
                                                .hospitalEnterprise.id
                                        ? 'Hospital'
                                        : 'Clínica')
                                    : 'Modo Familia',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? const Color(0xFFBCA2F3) : const Color(0xFF8B62D4),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),

          // LIST ITEMS
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                // PRINCIPAL SECTION
                _buildSectionHeader(l10n?.drawerSectionMain ?? 'PRINCIPAL', sectionHeaderColor),
                _DrawerTile(
                  icon: HugeIcons.strokeRoundedUser,
                  title: l10n?.drawerProfile ?? 'Mi Perfil',
                  subtitle: l10n?.drawerProfileSubtitle ?? 'Ver y editar tu información',
                  iconColor: themeIconColor,
                  iconBgColor: themeIconBgColor,
                  isDark: isDark,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PerfilPage()),
                    );
                  },
                ),
                _DrawerTile(
                  icon: subscription.isPremium
                      ? subscription.activePlan.icon
                      : HugeIcons.strokeRoundedSparkles,
                  title: subscription.isPremium
                      ? subscription.activePlan.name
                      : 'Obtener MedDue Pro',
                  subtitle: subscription.isPremium
                      ? (subscription.organizationName ??
                          (subscription.isSharedMember
                              ? 'Acceso compartido activo'
                              : (subscription.subscriptionTier == 'annual'
                                  ? 'Plan Anual Activo'
                                  : 'Plan Mensual Activo')))
                      : 'Tratamientos y reportes sin límites',
                  iconColor: subscription.isPremium
                      ? subscription.activePlan.accentColor
                      : const Color(0xFF7C3AED),
                  iconBgColor: subscription.isPremium
                      ? subscription.activePlan.accentColor
                          .withValues(alpha: isDark ? 0.22 : 0.12)
                      : (isDark
                          ? const Color(0xFF2E1065)
                          : const Color(0xFFF5F3FF)),
                  isDark: isDark,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SubscriptionPage(),
                      ),
                    );
                  },
                ),
                _DrawerTile(
                  icon: HugeIcons.strokeRoundedAnalyticsUp,
                  title: l10n?.drawerAdherenceReport ?? 'Reporte de Adherencia',
                  subtitle: l10n?.drawerAdherenceReportSubtitle ?? 'Estadísticas y reportes',
                  iconColor: themeIconColor,
                  iconBgColor: themeIconBgColor,
                  isDark: isDark,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ReportesPage()),
                    );
                  },
                ),
                _DrawerTile(
                  icon: HugeIcons.strokeRoundedSettings01,
                  title: l10n?.optionsTitle ?? 'Opciones',
                  subtitle: l10n?.drawerOptionsSubtitle ?? 'Ajustes de la aplicación',
                  iconColor: themeIconColor,
                  iconBgColor: themeIconBgColor,
                  isDark: isDark,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const OpcionesPage()),
                    );
                  },
                ),

                // ESPACIO DE TRABAJO DEL PLAN ACTIVO (unificado)
                if (subscription.isPremium) ...[
                  Divider(height: 24, thickness: 1, color: dividerColor),
                  if (subscription.subscriptionPlanId ==
                      SubscriptionPlans.vetClinic.id) ...[
                    _buildSectionHeader(
                      (subscription.organizationName ??
                              (l10n?.drawerSectionMyVet ?? 'MI VETERINARIA'))
                          .toUpperCase(),
                      sectionHeaderColor,
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedQrCode,
                      title: l10n?.drawerVetTeamTitle ??
                          'Equipo Veterinario (QR / Enlace)',
                      subtitle: subscription.isSharedMember
                          ? (l10n?.drawerVetTeamSubMember ??
                              'Ver plan compartido y salir')
                          : (l10n?.drawerVetTeamSubOwner ??
                              'Invita veterinarios o auxiliares'),
                      iconColor: const Color(0xFF059669),
                      iconBgColor: const Color(0xFF059669)
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        if (!subscription.isSharedMember) {
                          TeamAccessSheet.show(context);
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubscriptionPage(),
                            ),
                          );
                        }
                      },
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedPawPrint,
                      title: l10n?.drawerVetPatientsTitle ?? 'Pacientes Veterinarios',
                      subtitle: l10n?.drawerManageAnimalsSubtitle ?? 'Agregar, editar o dar de alta',
                      iconColor: const Color(0xFF059669),
                      iconBgColor: const Color(0xFF059669)
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () async {
                        final nav = Navigator.of(context);
                        nav.pop();
                        if (!preferences.isAnimalMode) {
                          if (caregiver.isCaregiverModeActive) {
                            await caregiver.setCaregiverModeActive(false);
                          }
                          await preferences.setAnimalModeType('veterinaria');
                          await preferences.setAnimalMode(true,
                              manageAlarms: false);
                          await caregiver
                              .setModeType(CaregiverModeType.veterinario);
                          await caregiver.onAnimalModeToggled(true);
                          caregiver.ensureActiveProfileForMode(
                            isAnimalMode: true,
                            animalModeType: 'veterinaria',
                          );
                        }
                        nav.push(
                          MaterialPageRoute(
                            builder: (_) => const ManageCaregiverProfilesPage(
                              isAnimalMode: true,
                            ),
                          ),
                        );
                      },
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedSlidersHorizontal,
                      title: l10n?.drawerVetAlertsTitle ?? 'Alertas y Ajustes Veterinarios',
                      subtitle: l10n?.drawerVetAlertsSubtitle ?? 'Avisos de dosis pendientes y boxes',
                      iconColor: const Color(0xFF059669),
                      iconBgColor: const Color(0xFF059669)
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ModoAnimalesOpcionesPage(),
                          ),
                        );
                      },
                    ),
                  ] else if (subscription.subscriptionPlanId ==
                      SubscriptionPlans.proFamily.id) ...[
                    _buildSectionHeader(
                      (subscription.organizationName ??
                              (l10n?.drawerSectionMyFamily ?? 'MI FAMILIA'))
                          .toUpperCase(),
                      sectionHeaderColor,
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedQrCode,
                      title: l10n?.drawerFamilyAccessTitle ?? 'Familia y Acceso (QR / Enlace)',
                      subtitle: subscription.isSharedMember
                          ? (l10n?.drawerFamilyAccessSubMember ?? 'Ver grupo familiar y salir')
                          : (l10n?.drawerFamilyAccessSubOwner ?? 'Invita familiares o edita alertas'),
                      iconColor: const Color(0xFF7C3AED),
                      iconBgColor: const Color(0xFF7C3AED)
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        if (!subscription.isSharedMember) {
                          TeamAccessSheet.show(context);
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubscriptionPage(),
                            ),
                          );
                        }
                      },
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedUserMultiple,
                      title: l10n?.drawerManageFamilyTitle ?? 'Gestionar Familiares',
                      subtitle: l10n?.drawerManageFamilySubtitle ?? 'Pacientes, cuidadores y vínculos',
                      iconColor: const Color(0xFF8B62D4),
                      iconBgColor: const Color(0xFF8B62D4)
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () async {
                        final nav = Navigator.of(context);
                        nav.pop();
                        if (preferences.isAnimalMode) {
                          await preferences.setAnimalMode(false,
                              manageAlarms: false);
                        }
                        if (!caregiver.isCaregiverModeActive) {
                          await caregiver
                              .setModeType(CaregiverModeType.familiar);
                          await caregiver.setCaregiverModeActive(true);
                        }
                        caregiver.ensureActiveProfileForMode(
                          isAnimalMode: false,
                        );
                        nav.push(
                          MaterialPageRoute(
                            builder: (_) => const ManageCaregiverProfilesPage(
                              isAnimalMode: false,
                            ),
                          ),
                        );
                      },
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedPawPrint,
                      title: l10n?.drawerHomePetsTitle ?? 'Mascotas en casa',
                      subtitle: l10n?.drawerHomePetsSubtitle ?? 'Cambiar a fichas de mascotas',
                      iconColor: const Color(0xFF389E6A),
                      iconBgColor: const Color(0xFF389E6A)
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () async {
                        final nav = Navigator.of(context);
                        nav.pop();
                        if (caregiver.isCaregiverModeActive) {
                          await caregiver.setCaregiverModeActive(false);
                        }
                        await preferences.setAnimalModeType('individual');
                        await preferences.setAnimalMode(true,
                            manageAlarms: false);
                        await caregiver
                            .setModeType(CaregiverModeType.veterinario);
                        await caregiver.onAnimalModeToggled(true);
                        caregiver.ensureActiveProfileForMode(
                          isAnimalMode: true,
                          animalModeType: 'individual',
                        );
                        nav.push(
                          MaterialPageRoute(
                            builder: (_) => const ManageCaregiverProfilesPage(
                              isAnimalMode: true,
                            ),
                          ),
                        );
                      },
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedSlidersHorizontal,
                      title: l10n?.drawerFamilyAlertsTitle ?? 'Alertas de Familia',
                      subtitle: l10n?.drawerFamilyAlertsSubtitle ?? 'Seguimiento si olvidan una dosis',
                      iconColor: const Color(0xFF8B62D4),
                      iconBgColor: const Color(0xFF8B62D4)
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ModoCuidadorOpcionesPage(),
                          ),
                        );
                      },
                    ),
                  ] else if (subscription.canUseCaregiverClinical) ...[
                    _buildSectionHeader(
                      (subscription.organizationName ??
                              (subscription.subscriptionPlanId ==
                                      SubscriptionPlans.hospitalEnterprise.id
                                  ? (l10n?.drawerSectionMyHospital ?? 'MI HOSPITAL')
                                  : (l10n?.drawerSectionMyClinic ?? 'MI CLÍNICA')))
                          .toUpperCase(),
                      sectionHeaderColor,
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedQrCode,
                      title: l10n?.drawerMedicalTeamTitle ?? 'Equipo Médico (QR / Enlace)',
                      subtitle: subscription.isSharedMember
                          ? (l10n?.drawerMedicalTeamSubMember ?? 'Ver equipo compartido y salir')
                          : (l10n?.drawerMedicalTeamSubOwner ?? 'Invita médicos o enfermeros/as'),
                      iconColor: subscription.activePlan.accentColor,
                      iconBgColor: subscription.activePlan.accentColor
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        if (!subscription.isSharedMember) {
                          TeamAccessSheet.show(context);
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubscriptionPage(),
                            ),
                          );
                        }
                      },
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedUserMultiple,
                      title: l10n?.drawerManagePatients ?? 'Gestionar Pacientes',
                      subtitle: l10n?.drawerManagePatientsSubtitle ?? 'Habitaciones, camas y tratamientos',
                      iconColor: subscription.activePlan.accentColor,
                      iconBgColor: subscription.activePlan.accentColor
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () async {
                        final nav = Navigator.of(context);
                        nav.pop();
                        if (preferences.isAnimalMode) {
                          await preferences.setAnimalMode(false,
                              manageAlarms: false);
                        }
                        if (!caregiver.isCaregiverModeActive ||
                            caregiver.modeType != CaregiverModeType.clinico) {
                          await caregiver
                              .setModeType(CaregiverModeType.clinico);
                          await caregiver.setCaregiverModeActive(true);
                        }
                        caregiver.ensureActiveProfileForMode(
                          isAnimalMode: false,
                        );
                        nav.push(
                          MaterialPageRoute(
                            builder: (_) => const ManageCaregiverProfilesPage(
                              isAnimalMode: false,
                            ),
                          ),
                        );
                      },
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedSlidersHorizontal,
                      title: l10n?.drawerClinicalAlertsTitle ?? 'Alertas y Ajustes Clínicos',
                      subtitle: l10n?.drawerClinicalAlertsSubtitle ?? 'Avisos de dosis pendientes y pisos',
                      iconColor: subscription.activePlan.accentColor,
                      iconBgColor: subscription.activePlan.accentColor
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ModoCuidadorOpcionesPage(),
                          ),
                        );
                      },
                    ),
                  ] else if (subscription.canUseAnimalHome) ...[
                    _buildSectionHeader(
                      l10n?.drawerSectionHomePet ?? 'MASCOTA EN CASA',
                      sectionHeaderColor,
                    ),
                    _DrawerTile(
                      icon: HugeIcons.strokeRoundedPawPrint,
                      title: l10n?.drawerMyPetTitle ?? 'Mi Mascota',
                      subtitle: l10n?.drawerMyPetSubtitle ?? 'Activa o configura tu mascota en casa',
                      iconColor: const Color(0xFF389E6A),
                      iconBgColor: const Color(0xFF389E6A)
                          .withValues(alpha: isDark ? 0.2 : 0.12),
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ModoAnimalesOpcionesPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ],

                Divider(height: 24, thickness: 1, color: dividerColor),

                // AYUDA SECTION
                _buildSectionHeader(l10n?.drawerSectionHelp ?? 'AYUDA', sectionHeaderColor),
                _DrawerTile(
                  icon: HugeIcons.strokeRoundedHelpCircle,
                  title: l10n?.drawerHelp ?? 'Ayuda',
                  subtitle: l10n?.drawerHelpSubtitle ?? 'Centro de ayuda y soporte',
                  iconColor: themeIconColor,
                  iconBgColor: themeIconBgColor,
                  isDark: isDark,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AyudaPage()),
                    );
                  },
                ),
                _DrawerTile(
                  icon: HugeIcons.strokeRoundedGraduationCap,
                  title: l10n?.drawerTutorial ?? 'Tutorial',
                  subtitle: l10n?.drawerTutorialGuidedSubtitle ??
                      'Recorrido guiado, modos y funciones Pro',
                  iconColor: themeIconColor,
                  iconBgColor: themeIconBgColor,
                  isDark: isDark,
                  onTap: () {
                    Navigator.pop(context);
                    if (onStartTutorial != null) {
                      onStartTutorial!();
                    }
                  },
                ),
                if (!preferences.simplifiedInterface)
                  _DrawerTile(
                    icon: HugeIcons.strokeRoundedRobot01,
                    title: l10n?.drawerChatbot ?? 'Chatbot MedDue',
                    subtitle: l10n?.drawerChatbotSubtitle ?? 'Asistente inteligente',
                    iconColor: themeIconColor,
                    iconBgColor: themeIconBgColor,
                    isDark: isDark,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, ChatBotScreen.routeName);
                    },
                  ),

                Divider(height: 24, thickness: 1, color: dividerColor),

                // SALIR
                _DrawerTile(
                  icon: HugeIcons.strokeRoundedLogout01,
                  title: l10n?.drawerLogout ?? 'Salir',
                  subtitle: l10n?.drawerLogoutSubtitle ?? 'Cerrar sesión',
                  iconColor: AppTheme.errorColor,
                  iconBgColor: isDark ? const Color(0xFF3D1B1F) : AppTheme.errorColor.withValues(alpha: 0.1),
                  titleColor: AppTheme.errorColor,
                  isDark: isDark,
                  onTap: onLogout,
                ),

                const SizedBox(height: 16),
                Center(
                  child: FutureBuilder<PackageInfo>(
                    future: _packageInfoFuture,
                    builder: (context, snapshot) {
                      final version = snapshot.hasData ? snapshot.data!.version : '2.40.0';
                      return Text(
                        'MedDue v$version',
                        style: TextStyle(
                          fontSize: 12,
                          color: palette.secondaryTextColor,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );

    final tintColor = isDark
        ? palette.backgroundColor.withValues(alpha: 0.70)
        : Colors.white.withValues(alpha: 0.76);
    final fallbackTintColor = isDark
        ? palette.backgroundColor.withValues(alpha: 0.90)
        : Colors.white.withValues(alpha: 0.92);

    return Drawer(
      backgroundColor: useGlass ? Colors.transparent : palette.backgroundColor,
      elevation: useGlass ? 0 : 16,
      child: FrostedDrawerBackdrop(
        useGlass: useGlass,
        backdropImage: backdropImage,
        onRequestCapture: onRequestBackdropCapture,
        tintColor: tintColor,
        fallbackTintColor: fallbackTintColor,
        child: drawerBody,
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 8, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: color,
        ),
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final AppIconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color iconBgColor;
  final Color? titleColor;
  final bool isDark;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.iconBgColor,
    this.titleColor,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final defaultTitleColor = palette.primaryTextColor;
    final subtitleColor = palette.secondaryTextColor;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: AppIcon(
icon: icon,
color: iconColor,
size: 22,
),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: titleColor ?? defaultTitleColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: subtitleColor,
                    ),
                  ),
                ],
              ),
            ),
            AppIcon(
icon: HugeIcons.strokeRoundedArrowRight01,
size: 20,
color: subtitleColor,
),
          ],
        ),
      ),
    );
  }
}
