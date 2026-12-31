import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/screens/caregiver/manage_caregiver_profiles_page.dart';
import 'package:meditime/screens/tutorial/tutorial_guide_viewer_page.dart';
import 'package:meditime/screens/tutorial/tutorial_models.dart';
import 'package:meditime/core/subscription_guard.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/core/app_icons.dart';

class ModoCuidadorOpcionesPage extends StatelessWidget {
  const ModoCuidadorOpcionesPage({super.key});

  static const Color _caregiverAccent = Color(0xFF8B62D4);

  Future<void> _toggleCaregiverMode(
    BuildContext context,
    PreferenceNotifier preferenceNotifier,
    CaregiverNotifier caregiverNotifier,
    bool val,
  ) async {
    if (val) {
      final canProceed = await SubscriptionGuard.canActivateCaregiverMode(context);
      if (!canProceed || !context.mounted) return;

      final hadAnimalMode = preferenceNotifier.isAnimalMode;
      final subNotifier = context.read<SubscriptionNotifier>();
      if (hadAnimalMode) {
        // Avoid double alarm deactivation: setCaregiverModeActive handles it once.
        await preferenceNotifier.setAnimalMode(false, manageAlarms: false);
      }
      if (subNotifier.activePlan.segment == PlanSegment.enterprise &&
          subNotifier.canUseCaregiverClinical) {
        await caregiverNotifier.setModeType(CaregiverModeType.clinico);
      } else if (!subNotifier.canUseCaregiverClinical ||
          caregiverNotifier.modeType == CaregiverModeType.veterinario) {
        await caregiverNotifier.setModeType(CaregiverModeType.familiar);
      }
      await caregiverNotifier.setCaregiverModeActive(true);
      caregiverNotifier.ensureActiveProfileForMode(isAnimalMode: false);

      if (context.mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                hadAnimalMode
                    ? (l10n?.caregiverModeActivatedReplacedSnack ??
                        'Modo Cuidador activado (Modo Animales desactivado).')
                    : (l10n?.caregiverModeActivatedSnack ??
                        'Modo Cuidador activado.'),
              ),
              backgroundColor: _caregiverAccent,
              duration: const Duration(seconds: 2),
            ),
          );
      }
    } else {
      await caregiverNotifier.setCaregiverModeActive(false);
      if (context.mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                l10n?.caregiverModeDeactivatedSnack ??
                    'Modo Cuidador desactivado.',
              ),
              duration: const Duration(seconds: 2),
            ),
          );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final preferenceNotifier = context.watch<PreferenceNotifier>();
    final caregiverNotifier = context.watch<CaregiverNotifier>();
    final subNotifier = context.watch<SubscriptionNotifier>();
    final isActive = caregiverNotifier.isCaregiverModeActive;
    final humanPatientsCount =
        caregiverNotifier.managedProfiles.where((p) => !p.isAnimal).length;

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.caregiverModeTitle ?? 'Modo Cuidador'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: palette.primaryTextColor,
          actions: [
            IconButton(
              tooltip: l10n?.caregiverGuideTooltip ?? 'Guía de Modo Cuidador',
              icon: const AppIcon(icon: HugeIcons.strokeRoundedGraduationCap),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TutorialGuideViewerPage(
                      module: TutorialCatalog.byId(
                        TutorialModuleId.caregiver,
                        languageCode: Localizations.localeOf(context).languageCode,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: ModernContentFade(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            SettingsSwitchTileCard(
              title: l10n?.caregiverModeToggleTitle ?? 'Activar Modo Cuidador',
              description: l10n?.caregiverModeToggleDesc ??
                  'Habilita la gestión multi-perfil y recordatorios consolidados para familiares o pacientes.',
              icon: HugeIcons.strokeRoundedShield01,
              activeColor: _caregiverAccent,
              value: isActive,
              onChanged: (val) => _toggleCaregiverMode(
                context,
                preferenceNotifier,
                caregiverNotifier,
                val,
              ),
            ),

            if (!isActive)
              _buildInactiveFeatureOverview(
                context,
                palette,
                preferenceNotifier,
                caregiverNotifier,
              ),

            if (isActive) ...[
              SettingsSectionHeader(
                title: l10n?.caregiverSectionType ?? 'Modalidad de Cuidado',
                topPadding: 0,
              ),
              SettingsRadioOptionCard(
                title: l10n?.caregiverTypeFamilyTitle ?? 'Cuidador Familiar',
                subtitle: l10n?.caregiverTypeFamilySubtitle ??
                    'Ideal para organizar las tomas de padres, hijos, abuelos u otros familiares en casa.',
                icon: HugeIcons.strokeRoundedUserGroup,
                color: _caregiverAccent,
                isSelected: caregiverNotifier.modeType == CaregiverModeType.familiar,
                onTap: () => caregiverNotifier.setModeType(CaregiverModeType.familiar),
              ),
              SettingsRadioOptionCard(
                title: l10n?.caregiverTypeClinicalTitle ??
                    'Cuidador Clínico / Hospitalario',
                subtitle: l10n?.caregiverTypeClinicalSubtitle ??
                    'Habilita campos clínicos adicionales como piso, número de habitación/cama y grupo sanguíneo.',
                icon: HugeIcons.strokeRoundedHospital01,
                color: _caregiverAccent,
                isSelected: caregiverNotifier.modeType == CaregiverModeType.clinico,
                isLocked: !subNotifier.canUseCaregiverClinical,
                badgeText: subNotifier.canUseCaregiverClinical
                    ? null
                    : (l10n?.caregiverClinicPlanBadge ??
                        'Clínicas / Hospitales'),
                onTap: () async {
                  if (!subNotifier.canUseCaregiverClinical) {
                    final allowed =
                        await SubscriptionGuard.canSelectCaregiverClinical(context);
                    if (!allowed || !context.mounted) return;
                  }
                  caregiverNotifier.setModeType(CaregiverModeType.clinico);
                },
              ),

              SettingsSectionHeader(
                title: l10n?.caregiverSectionAlerts ??
                    'Alertas y Notificaciones de Pacientes',
                topPadding: 12,
              ),
              SettingsSwitchTileCard(
                title: l10n?.caregiverAlertDosesTitle ??
                    'Recibir alertas de tomas de pacientes',
                description: l10n?.caregiverAlertDosesDesc ??
                    'Activa las alarmas y notificaciones programadas para los tratamientos de todos tus pacientes gestionados.',
                value: caregiverNotifier.notifyPatientDoses,
                icon: HugeIcons.strokeRoundedNotification01,
                activeColor: _caregiverAccent,
                onChanged: (val) => caregiverNotifier.setNotifyPatientDoses(val),
              ),
              SettingsSwitchTileCard(
                title: l10n?.caregiverIncludeLocationTitle ??
                    'Mostrar habitación y ubicación en avisos',
                description: l10n?.caregiverIncludeLocationDesc ??
                    'Incluye el número de habitación, cama o piso del paciente directamente en el texto de la alerta.',
                value: caregiverNotifier.includeLocationInNotifications,
                enabled: caregiverNotifier.notifyPatientDoses,
                icon: HugeIcons.strokeRoundedLocation01,
                activeColor: _caregiverAccent,
                onChanged: (val) => caregiverNotifier.setIncludeLocationInNotifications(val),
              ),
              SettingsSwitchTileCard(
                title: l10n?.caregiverMissedDoseTitle ??
                    'Avisarme si no toma su dosis',
                description: l10n?.caregiverMissedDoseDesc ??
                    'Si tu familiar no marca su toma a tiempo, te enviaremos una notificación para que puedas marcarla o recordarle.',
                value: caregiverNotifier.alertOnMissedDose,
                enabled: caregiverNotifier.notifyPatientDoses,
                icon: HugeIcons.strokeRoundedAlert02,
                activeColor: _caregiverAccent,
                onChanged: (val) {
                  HapticFeedback.lightImpact();
                  caregiverNotifier.setAlertOnMissedDose(val);
                },
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: (caregiverNotifier.notifyPatientDoses &&
                        caregiverNotifier.alertOnMissedDose)
                    ? Padding(
                        padding: const EdgeInsets.fromLTRB(4, 2, 4, 8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: _caregiverAccent.withValues(alpha: 0.07),
                            borderRadius: BorderRadius.circular(16),
                            border: (palette.showCardBorder || palette.highContrast)
                                ? Border.all(
                                    color: _caregiverAccent.withValues(alpha: 0.2),
                                  )
                                : null,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n?.animalNotifyAfterLabel ??
                                    'Avisarme después de:',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: palette.primaryTextColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: const [5, 15, 30, 45, 60].map((mins) {
                                  return _MissedDoseDelayChip(
                                    minutes: mins,
                                    selected: caregiverNotifier
                                            .missedDoseDelayMinutes ==
                                        mins,
                                    accentColor: _caregiverAccent,
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      caregiverNotifier
                                          .setMissedDoseDelayMinutes(mins);
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),

              SettingsSectionHeader(
                title: l10n?.caregiverSectionDirectory ??
                    'Directorio de Pacientes',
                topPadding: 12,
              ),
              SettingsSwitchTileCard(
                title: l10n?.caregiverHidePersonalTitle ??
                    'Ocultar "Mi Perfil" (solo pacientes)',
                description: l10n?.caregiverHidePersonalDesc ??
                    'Desactivado por defecto para mantener siempre tus recetas personales accesibles. Actívalo si prefieres usar la app solo para pacientes.',
                value: caregiverNotifier.hidePersonalProfile,
                icon: HugeIcons.strokeRoundedUserCircle,
                activeColor: _caregiverAccent,
                onChanged: (val) {
                  HapticFeedback.lightImpact();
                  caregiverNotifier.setHidePersonalProfile(
                    val,
                    isAnimalMode: false,
                  );
                },
              ),
              SettingsActionTileCard(
                title: l10n?.drawerManagePatients ?? 'Gestionar Pacientes',
                subtitle: humanPatientsCount == 1
                    ? (l10n?.caregiverPatientsCountOne ??
                        '1 paciente registrado en tu directorio.')
                    : (l10n?.caregiverPatientsCountMany('$humanPatientsCount') ??
                        '$humanPatientsCount pacientes registrados en tu directorio.'),
                icon: HugeIcons.strokeRoundedUserGroup,
                iconColor: _caregiverAccent,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ManageCaregiverProfilesPage(
                        isAnimalMode: false,
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInactiveFeatureOverview(
    BuildContext context,
    AppThemePalette palette,
    PreferenceNotifier preferenceNotifier,
    CaregiverNotifier caregiverNotifier,
  ) {
    final l10n = AppLocalizations.of(context);
    return SettingsCardWrapper(
      title: l10n?.caregiverOverviewTitle ?? '¿Qué incluye el Modo Cuidador?',
      subtitle: l10n?.caregiverOverviewSubtitle ??
          'Diseñado para familiares y profesionales de enfermería o geriatría.',
      child: Column(
        children: [
          _buildFeatureBullet(
            palette: palette,
            icon: HugeIcons.strokeRoundedUserSwitch,
            title: l10n?.caregiverBullet1Title ??
                'Selector rápido de paciente en Inicio',
            subtitle: l10n?.caregiverBullet1Subtitle ??
                'Cambia entre los tratamientos de cada familiar o paciente con un solo toque.',
          ),
          const SizedBox(height: 12),
          _buildFeatureBullet(
            palette: palette,
            icon: HugeIcons.strokeRoundedNotification01,
            title: l10n?.caregiverBullet2Title ??
                'Alarmas identificadas por paciente',
            subtitle: l10n?.caregiverBullet2Subtitle ??
                'Cada recordatorio indica claramente a quién corresponde la dosis y su habitación.',
          ),
          const SizedBox(height: 12),
          _buildFeatureBullet(
            palette: palette,
            icon: HugeIcons.strokeRoundedQrCodeScan,
            title: l10n?.caregiverBullet3Title ??
                'Perfiles locales o vinculados por invitación',
            subtitle: l10n?.caregiverBullet3Subtitle ??
                'Crea fichas en tu teléfono o sincroniza en tiempo real con la cuenta del paciente.',
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _toggleCaregiverMode(
                context,
                preferenceNotifier,
                caregiverNotifier,
                true,
              ),
              icon: const AppIcon(icon: HugeIcons.strokeRoundedShield01, size: 20),
              label: Text(
                l10n?.caregiverActivateButton ?? 'Activar Modo Cuidador',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _caregiverAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureBullet({
    required AppThemePalette palette,
    required AppIconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _caregiverAccent.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: AppIcon(icon: icon, color: _caregiverAccent, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.bold,
                  color: palette.primaryTextColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: palette.secondaryTextColor,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MissedDoseDelayChip extends StatelessWidget {
  final int minutes;
  final bool selected;
  final Color accentColor;
  final VoidCallback onTap;

  const _MissedDoseDelayChip({
    required this.minutes,
    required this.selected,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    return ChoiceChip(
      label: Text('$minutes min'),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: accentColor.withValues(alpha: 0.18),
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
        color: selected ? accentColor : palette.secondaryTextColor,
      ),
      side: (palette.showCardBorder || palette.highContrast)
          ? BorderSide(
              color: selected
                  ? accentColor
                  : palette.secondaryTextColor.withValues(alpha: 0.25),
            )
          : BorderSide.none,
    );
  }
}
