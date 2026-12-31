import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/models/caregiver_profile.dart';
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

class ModoAnimalesOpcionesPage extends StatefulWidget {
  const ModoAnimalesOpcionesPage({super.key});

  @override
  State<ModoAnimalesOpcionesPage> createState() => _ModoAnimalesOpcionesPageState();
}

class _ModoAnimalesOpcionesPageState extends State<ModoAnimalesOpcionesPage> {
  static const Color _animalAccent = Color(0xFF389E6A);

  Future<void> _toggleAnimalMode(
    BuildContext context,
    PreferenceNotifier preferenceNotifier,
    CaregiverNotifier caregiverNotifier,
    bool val,
    String animalModeType,
  ) async {
    if (val) {
      final canProceed = await SubscriptionGuard.canActivateAnimalMode(context);
      if (!canProceed || !context.mounted) return;

      final hadCaregiverMode = caregiverNotifier.isCaregiverModeActive;
      final subNotifier = context.read<SubscriptionNotifier>();
      if (hadCaregiverMode) {
        await caregiverNotifier.setCaregiverModeActive(false);
      }

      final effectiveAnimalModeType =
          subNotifier.canUseAnimalClinic ? 'veterinaria' : 'individual';
      if (animalModeType != effectiveAnimalModeType) {
        await preferenceNotifier.setAnimalModeType(effectiveAnimalModeType);
      }

      // manageAlarms: false porque caregiverNotifier.onAnimalModeToggled(true)
      // gestiona la desactivación/activación usando la caché de perfiles.
      await preferenceNotifier.setAnimalMode(true, manageAlarms: false);
      await caregiverNotifier.setModeType(CaregiverModeType.veterinario);
      caregiverNotifier.ensureActiveProfileForMode(
        isAnimalMode: true,
        animalModeType: effectiveAnimalModeType,
      );
      await caregiverNotifier.onAnimalModeToggled(true);

      if (context.mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                hadCaregiverMode
                    ? (l10n?.animalModeActivatedReplacedSnack ??
                        'Modo Animales activado (Modo Cuidador desactivado).')
                    : (l10n?.animalModeActivatedSnack ??
                        'Modo Animales activado.'),
              ),
              backgroundColor: _animalAccent,
              duration: const Duration(seconds: 2),
            ),
          );
      }
    } else {
      await preferenceNotifier.setAnimalMode(false, manageAlarms: false);
      await caregiverNotifier.setModeType(CaregiverModeType.familiar);
      caregiverNotifier.clearActiveProfile();
      await caregiverNotifier.onAnimalModeToggled(false);

      if (context.mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                l10n?.animalModeDeactivatedSnack ??
                    'Modo Animales desactivado.',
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
    final isAnimalActive = preferenceNotifier.isAnimalMode;
    final animalModeType = preferenceNotifier.animalModeType;

    // Contar estrictamente perfiles de animales para no mezclar con pacientes humanos
    final animalProfilesCount =
        caregiverNotifier.managedProfiles.where((p) => p.isAnimal).length;

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.animalModeTitle ?? 'Modo Animales (Veterinaria)'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: palette.primaryTextColor,
          actions: [
            IconButton(
              tooltip: l10n?.animalGuideTooltip ?? 'Guía de Modo Animales',
              icon: const AppIcon(icon: HugeIcons.strokeRoundedGraduationCap),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TutorialGuideViewerPage(
                      module: TutorialCatalog.byId(
                        TutorialModuleId.animals,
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
              title: l10n?.animalModeToggleTitle ?? 'Activar Modo Animales (Veterinaria)',
              description: l10n?.animalModeToggleDesc ??
                  'Adapta la interfaz, recordatorios y fichas para mascotas del hogar o pacientes veterinarios.',
              icon: HugeIcons.strokeRoundedPawPrint,
              activeColor: _animalAccent,
              value: isAnimalActive,
              onChanged: (val) => _toggleAnimalMode(
                context,
                preferenceNotifier,
                caregiverNotifier,
                val,
                animalModeType,
              ),
            ),

            if (!isAnimalActive)
              _buildInactiveFeatureOverview(
                context,
                palette,
                preferenceNotifier,
                caregiverNotifier,
                animalModeType,
              ),

            if (isAnimalActive) ...[
              SettingsSectionHeader(
                title: l10n?.animalSectionType ?? 'Modalidad de Cuidado Animal',
                topPadding: 0,
              ),
              SettingsRadioOptionCard(
                title: l10n?.animalTypeHomeTitle ?? 'Mascota Individual / Hogar',
                subtitle: l10n?.animalTypeHomeSubtitle ??
                    'Para tutores de mascotas en tratamiento doméstico (ficha simplificada con especie, raza y peso).',
                icon: HugeIcons.strokeRoundedHome01,
                color: _animalAccent,
                isSelected: animalModeType == 'individual',
                onTap: () async {
                  await preferenceNotifier.setAnimalModeType('individual');
                  caregiverNotifier.ensureActiveProfileForMode(
                    isAnimalMode: true,
                    animalModeType: 'individual',
                  );
                },
              ),
              SettingsRadioOptionCard(
                title: l10n?.animalTypeClinicTitle ??
                    'Clínica Veterinaria / Multi-Animales',
                subtitle: l10n?.animalTypeClinicSubtitle ??
                    'Para veterinarias, hospitalización o refugios con múltiples animales, jaulas/boxes y microchip.',
                icon: HugeIcons.strokeRoundedHospital01,
                color: _animalAccent,
                isSelected: animalModeType == 'veterinaria',
                isLocked: !subNotifier.canUseAnimalClinic,
                badgeText: subNotifier.canUseAnimalClinic
                    ? null
                    : (l10n?.animalVetPlanBadge ?? 'Plan Veterinarias'),
                onTap: () async {
                  if (!subNotifier.canUseAnimalClinic) {
                    final allowed =
                        await SubscriptionGuard.canSelectAnimalClinic(context);
                    if (!allowed || !context.mounted) return;
                  }
                  await preferenceNotifier.setAnimalModeType('veterinaria');
                  caregiverNotifier.ensureActiveProfileForMode(
                    isAnimalMode: true,
                    animalModeType: 'veterinaria',
                  );
                },
              ),

              SettingsSectionHeader(
                title: l10n?.animalSectionAlerts ??
                    'Notificaciones y Alertas Veterinarias',
                topPadding: 12,
              ),
              SettingsSwitchTileCard(
                title: l10n?.animalAlertDosesTitle ??
                    'Alertas de medicamentos de animales',
                description: l10n?.animalAlertDosesDesc ??
                    'Recibir alarmas y recordatorios programados para las tomas de tus mascotas o pacientes veterinarios.',
                value: caregiverNotifier.notifyPatientDoses,
                icon: HugeIcons.strokeRoundedNotification01,
                activeColor: _animalAccent,
                onChanged: (val) => caregiverNotifier.setNotifyPatientDoses(val),
              ),
              SettingsSwitchTileCard(
                title: l10n?.animalIncludeLocationTitle ??
                    'Incluir jaula, box o especie en la alerta',
                description: l10n?.animalIncludeLocationDesc ??
                    'Muestra la ubicación (jaula, canil, box) o la especie del animal directamente en la notificación.',
                value: caregiverNotifier.includeLocationInNotifications,
                enabled: caregiverNotifier.notifyPatientDoses,
                icon: HugeIcons.strokeRoundedDoor01,
                activeColor: _animalAccent,
                onChanged: (val) => caregiverNotifier.setIncludeLocationInNotifications(val),
              ),
              SettingsSwitchTileCard(
                title: l10n?.animalMissedDoseTitle ??
                    'Avisarme si no se administró la dosis',
                description: l10n?.animalMissedDoseDesc ??
                    'Si nadie marca la toma de una mascota o paciente a tiempo, recibirás una alerta para confirmar o aplicarla.',
                value: caregiverNotifier.alertOnMissedDose,
                enabled: caregiverNotifier.notifyPatientDoses,
                icon: HugeIcons.strokeRoundedAlert02,
                activeColor: _animalAccent,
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
                            color: _animalAccent.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(16),
                            border: (palette.showCardBorder || palette.highContrast)
                                ? Border.all(
                                    color: _animalAccent.withValues(alpha: 0.22),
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
                                  final selected =
                                      caregiverNotifier.missedDoseDelayMinutes ==
                                          mins;
                                  return ChoiceChip(
                                    label: Text('$mins min'),
                                    selected: selected,
                                    onSelected: (_) {
                                      HapticFeedback.selectionClick();
                                      caregiverNotifier
                                          .setMissedDoseDelayMinutes(mins);
                                    },
                                    selectedColor:
                                        _animalAccent.withValues(alpha: 0.18),
                                    labelStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: selected
                                          ? FontWeight.w800
                                          : FontWeight.w600,
                                      color: selected
                                          ? _animalAccent
                                          : palette.secondaryTextColor,
                                    ),
                                    side: (palette.showCardBorder || palette.highContrast)
                                        ? BorderSide(
                                            color: selected
                                                ? _animalAccent
                                                : palette.secondaryTextColor
                                                    .withValues(alpha: 0.25),
                                          )
                                        : BorderSide.none,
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
                title: l10n?.animalSectionRecords ??
                    'Fichas de Mascotas y Pacientes',
                topPadding: 12,
              ),
              SettingsSwitchTileCard(
                title: l10n?.animalHidePersonalTitle ??
                    'Ocultar "Mi Perfil" (solo mascotas/pacientes)',
                description: l10n?.animalHidePersonalDesc ??
                    'Desactivado por defecto para mantener siempre tus recetas personales accesibles. Actívalo si prefieres usar la app exclusivamente en modo veterinario.',
                value: caregiverNotifier.hidePersonalProfile,
                icon: HugeIcons.strokeRoundedUserCircle,
                activeColor: _animalAccent,
                onChanged: (val) {
                  HapticFeedback.lightImpact();
                  caregiverNotifier.setHidePersonalProfile(
                    val,
                    isAnimalMode: true,
                  );
                },
              ),
              SettingsActionTileCard(
                title: animalModeType == 'individual'
                    ? (l10n?.animalYourPetRecordTitle ?? 'Ficha de tu Mascota')
                    : (l10n?.animalManageRecordsTitle ??
                        'Gestionar Mascotas y Pacientes'),
                subtitle: animalModeType == 'individual'
                    ? (animalProfilesCount > 0
                        ? (l10n?.animalPetsConfiguredCount(
                              '$animalProfilesCount',
                            ) ??
                            '$animalProfilesCount mascota(s) configurada(s) en tu cuenta.')
                        : (l10n?.animalCreatePetPrompt ??
                            'Crea la ficha de tu mascota para registrar sus medicamentos.'))
                    : (animalProfilesCount == 1
                        ? (l10n?.animalVetCountOne ??
                            '1 animal registrado en tu directorio veterinario.')
                        : (l10n?.animalVetCountMany('$animalProfilesCount') ??
                            '$animalProfilesCount animales registrados en tu directorio veterinario.')),
                icon: HugeIcons.strokeRoundedPawPrint,
                iconColor: _animalAccent,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const ManageCaregiverProfilesPage(isAnimalMode: true),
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
    String animalModeType,
  ) {
    final l10n = AppLocalizations.of(context);
    return SettingsCardWrapper(
      title: l10n?.animalOverviewTitle ?? '¿Qué incluye el Modo Animales?',
      subtitle: l10n?.animalOverviewSubtitle ??
          'Pensado tanto para tutores de mascotas en casa como para clínicas veterinarias.',
      child: Column(
        children: [
          _buildFeatureBullet(
            palette: palette,
            icon: HugeIcons.strokeRoundedPawPrint,
            title: l10n?.animalBullet1Title ??
                'Fichas adaptadas por especie, raza y peso',
            subtitle: l10n?.animalBullet1Subtitle ??
                'Registra perros, gatos, aves, exóticos y lleva el control exacto de sus dosis por peso.',
          ),
          const SizedBox(height: 12),
          _buildFeatureBullet(
            palette: palette,
            icon: HugeIcons.strokeRoundedPalette,
            title: l10n?.animalBullet2Title ?? 'Tema visual verde veterinario',
            subtitle: l10n?.animalBullet2Subtitle ??
                'La interfaz se transforma con iconografía y acentos verdes para distinguirla al instante.',
          ),
          const SizedBox(height: 12),
          _buildFeatureBullet(
            palette: palette,
            icon: HugeIcons.strokeRoundedHospital01,
            title: l10n?.animalBullet3Title ??
                'Modo Hogar o Clínica Veterinaria',
            subtitle: l10n?.animalBullet3Subtitle ??
                'Elige entre una vista simple para tu mascota o gestión multi-animal con jaulas y boxes.',
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _toggleAnimalMode(
                context,
                preferenceNotifier,
                caregiverNotifier,
                true,
                animalModeType,
              ),
              icon: const AppIcon(icon: HugeIcons.strokeRoundedPawPrint, size: 20),
              label: Text(
                l10n?.animalActivateButton ?? 'Activar Modo Animales',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _animalAccent,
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
            color: _animalAccent.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: AppIcon(icon: icon, color: _animalAccent, size: 18),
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
