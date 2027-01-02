import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/screens/shared/accesibilidad_page.dart';
import 'package:meditime/screens/shared/diseno_apariencia_page.dart';
import 'package:meditime/screens/shared/notificaciones_opciones_page.dart';
import 'package:meditime/screens/shared/permisos_page.dart';
import 'package:meditime/screens/shared/datos_privacidad_page.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/onboarding/onboarding_page.dart';
import 'package:meditime/screens/shared/modo_cuidador_opciones_page.dart';
import 'package:meditime/screens/shared/modo_animales_opciones_page.dart';
import 'package:meditime/screens/subscription/subscription_page.dart';
import 'package:meditime/screens/shared/idioma_opciones_page.dart';
import 'package:meditime/screens/shared/midi_opciones_page.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/core/app_icons.dart';

class OpcionesPage extends StatelessWidget {
  const OpcionesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final sub = context.watch<SubscriptionNotifier>();

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.optionsTitle ?? 'Opciones'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: palette.primaryTextColor,
        ),
      ),
      body: ModernContentFade(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            SettingsSectionHeader(
              title: l10n?.optionsSectionGeneral ?? 'General y Personalización',
              topPadding: 0,
            ),
            SettingsActionTileCard(
              title: l10n?.optionsAppearance ?? 'Diseño y Apariencia',
              subtitle: l10n?.optionsAppearanceSubtitle ??
                  'Tema claro/oscuro, estilo de interfaz, calendario y efectos visuales.',
              icon: HugeIcons.strokeRoundedPalette,
              iconColor: Colors.amber.shade700,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DisenoAparienciaPage()),
              ),
            ),
            SettingsActionTileCard(
              title: l10n?.optionsAccessibility ?? 'Accesibilidad',
              subtitle: l10n?.optionsAccessibilitySubtitle ??
                  'Texto grande, botones amplios, alto contraste e interfaz simplificada.',
              icon: HugeIcons.strokeRoundedAccessibility,
              iconColor: palette.primaryColor,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AccesibilidadPage()),
              ),
            ),
            SettingsActionTileCard(
              title: l10n?.optionsLanguage ?? 'Idioma',
              subtitle: l10n?.optionsLanguageSubtitle ??
                  'Selecciona el idioma de los menús y recordatorios de la aplicación.',
              icon: HugeIcons.strokeRoundedGlobe02,
              iconColor: Colors.indigo,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const IdiomaOpcionesPage()),
              ),
            ),
            if (!context.select<PreferenceNotifier, bool>(
              (p) => p.simplifiedInterface,
            ))
              SettingsActionTileCard(
                title: l10n?.optionsMidiTitle ?? 'Asistente IA (Midi)',
                subtitle: l10n?.optionsMidiSubtitle ??
                    'Voz neuronal, lectura automática, velocidad y estilo de respuesta.',
                icon: HugeIcons.strokeRoundedVoice,
                iconColor: palette.primaryColor,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MidiOpcionesPage()),
                ),
              ),

            SettingsSectionHeader(
              title: l10n?.optionsSectionAlerts ?? 'Alertas y Privacidad',
              topPadding: 12,
            ),
            SettingsActionTileCard(
              title: l10n?.optionsNotifications ?? 'Notificaciones y Alarmas',
              subtitle: l10n?.optionsNotificationsSubtitle ??
                  'Modo de aviso, tono de alarma, aplazamiento y diagnóstico de batería.',
              icon: HugeIcons.strokeRoundedNotification01,
              iconColor: Colors.blue,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificacionesOpcionesPage()),
              ),
            ),
            SettingsActionTileCard(
              title: l10n?.optionsPermissions ?? 'Permisos',
              subtitle: l10n?.optionsPermissionsSubtitle ??
                  'Notificaciones, pantalla completa, alarmas exactas y batería siempre a la mano.',
              icon: HugeIcons.strokeRoundedShield01,
              iconColor: Colors.teal,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PermisosPage()),
              ),
            ),
            SettingsActionTileCard(
              title: l10n?.optionsPrivacy ?? 'Datos y Privacidad',
              subtitle: l10n?.optionsPrivacySubtitle ??
                  'Privacidad en pantalla, documentos legales y gestión de historial médico.',
              icon: HugeIcons.strokeRoundedSecurityCheck,
              iconColor: AppTheme.errorColor,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DatosPrivacidadPage()),
              ),
            ),

            SettingsSectionHeader(
              title: l10n?.optionsSectionModes ?? 'Modos Especializados',
              topPadding: 12,
            ),
            if (!sub.isPremium) ...[
              SettingsActionTileCard(
                title: l10n?.optionsCaregiver ?? 'Modo Cuidador',
                subtitle: l10n?.optionsCaregiverSubtitle ??
                    'Configura la gestión multi-perfil para familiares o sector clínico.',
                icon: HugeIcons.strokeRoundedShield01,
                iconColor: const Color(0xFF8B62D4),
                isPro: true,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ModoCuidadorOpcionesPage(),
                  ),
                ),
              ),
              SettingsActionTileCard(
                title: l10n?.optionsAnimals ?? 'Modo Animales (Veterinaria)',
                subtitle: l10n?.optionsAnimalsSubtitle ??
                    'Adapta la aplicación para mascotas en el hogar o clínica veterinaria.',
                icon: HugeIcons.strokeRoundedPawPrint,
                iconColor: const Color(0xFF389E6A),
                isPro: true,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ModoAnimalesOpcionesPage(),
                  ),
                ),
              ),
            ] else ...[
              if (sub.canUseCaregiverMode)
                SettingsActionTileCard(
                  title: sub.canUseCaregiverClinical
                      ? (l10n?.optionsCaregiverClinicalTitle ?? 'Modo Clínico / Hospitalario')
                      : (l10n?.optionsCaregiverFamilyTitle ?? 'Modo Cuidador Familiar'),
                  subtitle: sub.canUseCaregiverClinical
                      ? (l10n?.optionsCaregiverClinicalSubtitle ?? 'Alertas, pisos, camas y pacientes del equipo.')
                      : (l10n?.optionsCaregiverFamilySubtitle ?? 'Alertas y seguimiento de familiares o cuidadores.'),
                  icon: HugeIcons.strokeRoundedShield01,
                  iconColor: const Color(0xFF8B62D4),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ModoCuidadorOpcionesPage(),
                    ),
                  ),
                ),
              if (sub.canUseAnimalMode)
                SettingsActionTileCard(
                  title: sub.canUseAnimalClinic
                      ? (l10n?.optionsAnimalClinicTitle ?? 'Modo Veterinaria')
                      : (l10n?.optionsAnimalHomeTitle ?? 'Mascotas en casa'),
                  subtitle: sub.canUseAnimalClinic
                      ? (l10n?.optionsAnimalClinicSubtitle ?? 'Boxes, microchip y alertas del equipo veterinario.')
                      : (l10n?.optionsAnimalHomeSubtitle ?? 'Tratamientos y alertas para tus mascotas.'),
                  icon: HugeIcons.strokeRoundedPawPrint,
                  iconColor: const Color(0xFF389E6A),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ModoAnimalesOpcionesPage(),
                    ),
                  ),
                ),
              SettingsActionTileCard(
                title: l10n?.optionsPlanWorkspaceTitle ?? 'Plan y Espacio de Trabajo',
                subtitle: l10n?.optionsPlanWorkspaceSubtitle(sub.activePlan.name) ??
                    '${sub.activePlan.name} · Cambiar plan o gestionar equipo',
                icon: sub.activePlan.icon,
                iconColor: sub.activePlan.accentColor,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SubscriptionPage(),
                  ),
                ),
              ),
            ],

            Builder(
              builder: (ctx) {
                final user = ctx.watch<AuthService>().currentUser;
                if (user == null) return const SizedBox.shrink();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SettingsSectionHeader(
                      title: l10n?.optionsSectionGuided ?? 'Configuración Guiada',
                      topPadding: 12,
                    ),
                    SettingsActionTileCard(
                      title: l10n?.optionsPersonalizationWizard ?? 'Asistente de Personalización',
                      subtitle: l10n?.optionsPersonalizationWizardSubtitle ??
                          'Vuelve a ejecutar el recorrido guiado para ajustar tu perfil, propósito y estilo.',
                      icon: HugeIcons.strokeRoundedSparkles,
                      iconColor: Colors.deepPurple,
                      onTap: () {
                        final navigator = Navigator.of(context);
                        final messenger = ScaffoldMessenger.of(context);
                        navigator.push(
                          MaterialPageRoute(
                            builder: (_) => OnboardingPage(
                              user: user,
                              isReconfiguring: true,
                              onCompleted: () {
                                if (navigator.canPop()) {
                                  navigator.pop();
                                }
                                messenger
                                  ..hideCurrentSnackBar()
                                  ..showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        l10n?.optionsSettingsUpdatedSuccess ??
                                            'Configuración actualizada con éxito.',
                                      ),
                                      backgroundColor: palette.primaryColor,
                                    ),
                                  );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
