import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/screens/caregiver/manage_caregiver_profiles_page.dart';
import 'package:meditime/screens/subscription/subscription_page.dart';
import 'package:meditime/screens/tutorial/tutorial_guide_viewer_page.dart';
import 'package:meditime/screens/tutorial/tutorial_models.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';

/// Centro de Tutoriales y Guías contextuales de MedDue.
///
/// Devuelve `true` si el usuario decide lanzar el recorrido interactivo
/// Spotlight directamente sobre la pantalla principal.
class TutorialHubPage extends StatefulWidget {
  const TutorialHubPage({super.key});

  @override
  State<TutorialHubPage> createState() => _TutorialHubPageState();
}

class _TutorialHubPageState extends State<TutorialHubPage> {
  Set<String> _completedModules = {};
  bool _loadingProgress = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final userId = context.read<AuthService>().currentUser?.uid;
    if (userId == null || userId.isEmpty) {
      if (mounted) setState(() => _loadingProgress = false);
      return;
    }
    final ids = TutorialModuleId.values.map((e) => e.name).toList();
    final completed = await PreferenceService().getCompletedTutorialModules(
      userId,
      ids,
    );
    if (mounted) {
      setState(() {
        _completedModules = completed;
        _loadingProgress = false;
      });
    }
  }

  List<TutorialModule> _orderedModules({
    required bool isAnimalMode,
    required bool isCaregiverActive,
    required SubscriptionNotifier sub,
    required String languageCode,
  }) {
    final all = TutorialCatalog.buildModules(languageCode: languageCode);
    final core = all.firstWhere((m) => m.id == TutorialModuleId.core);
    final caregiver = all.firstWhere((m) => m.id == TutorialModuleId.caregiver);
    final animals = all.firstWhere((m) => m.id == TutorialModuleId.animals);
    final pro = all.firstWhere((m) => m.id == TutorialModuleId.pro);

    if (isAnimalMode || sub.canUseAnimalClinic) {
      return [animals, core, caregiver, pro];
    }
    if (isCaregiverActive || sub.canUseCaregiverMode) {
      return [caregiver, core, animals, pro];
    }
    return [core, caregiver, animals, pro];
  }

  Future<void> _openModule(
    TutorialModule module,
    SubscriptionNotifier sub,
  ) async {
    HapticFeedback.lightImpact();
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);

    VoidCallback? cta;
    String? ctaLabel;

    switch (module.id) {
      case TutorialModuleId.core:
        ctaLabel = l10n?.tutorialCtaStartTour ?? 'Iniciar recorrido en pantalla';
        cta = () {
          navigator.pop(true);
          navigator.pop(true);
        };
        break;
      case TutorialModuleId.caregiver:
        if (sub.canUseCaregiverMode) {
          ctaLabel = l10n?.tutorialCtaManagePatients ?? 'Gestionar Pacientes';
          cta = () {
            navigator.pop(true);
            navigator.push(
              MaterialPageRoute(
                builder: (_) =>
                    const ManageCaregiverProfilesPage(isAnimalMode: false),
              ),
            );
          };
        } else {
          ctaLabel =
              l10n?.tutorialCtaViewProFamily ?? 'Ver MedDue Pro Familiar';
          cta = () {
            navigator.pop(true);
            navigator.push(
              MaterialPageRoute(
                builder: (_) => SubscriptionPage(
                  sourceFeature: l10n?.tutorialCtaSourceCaregiver ??
                      'el Modo Cuidador Familiar y alertas',
                  initialSegment: PlanSegment.personalFamily,
                  initialPlanId: SubscriptionPlans.proFamily.id,
                  openCatalogDirectly: true,
                ),
              ),
            );
          };
        }
        break;
      case TutorialModuleId.animals:
        if (sub.canUseAnimalMode) {
          ctaLabel = l10n?.tutorialCtaManagePets ?? 'Gestionar Mascotas';
          cta = () {
            navigator.pop(true);
            navigator.push(
              MaterialPageRoute(
                builder: (_) =>
                    const ManageCaregiverProfilesPage(isAnimalMode: true),
              ),
            );
          };
        } else {
          ctaLabel =
              l10n?.tutorialCtaViewPetPlans ?? 'Ver Planes con Mascotas';
          cta = () {
            navigator.pop(true);
            navigator.push(
              MaterialPageRoute(
                builder: (_) => SubscriptionPage(
                  sourceFeature: l10n?.tutorialCtaSourceAnimal ??
                      'el Modo Mascotas y Veterinaria',
                  initialSegment: PlanSegment.enterprise,
                  initialPlanId: SubscriptionPlans.vetClinic.id,
                  openCatalogDirectly: true,
                ),
              ),
            );
          };
        }
        break;
      case TutorialModuleId.pro:
        ctaLabel = sub.isPremium
            ? (l10n?.tutorialCtaManageMyPlan ?? 'Gestionar mi plan')
            : (l10n?.tutorialCtaExplorePro ?? 'Explorar MedDue Pro');
        cta = () {
          navigator.pop(true);
          navigator.push(
            MaterialPageRoute(builder: (_) => const SubscriptionPage()),
          );
        };
        break;
    }

    await navigator.push<bool>(
      MaterialPageRoute(
        builder: (_) => TutorialGuideViewerPage(
          module: module,
          onPrimaryAction: cta,
          primaryActionLabelOverride: ctaLabel,
        ),
      ),
    );
    if (mounted) {
      await _loadProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sub = context.watch<SubscriptionNotifier>();
    final caregiver = context.watch<CaregiverNotifier>();
    final prefs = context.watch<PreferenceNotifier>();
    final l10n = AppLocalizations.of(context);
    final langCode = Localizations.localeOf(context).languageCode;

    final modules = _orderedModules(
      isAnimalMode: prefs.isAnimalMode,
      isCaregiverActive: caregiver.isCaregiverModeActive,
      sub: sub,
      languageCode: langCode,
    );
    final completedCount = _completedModules.length;
    final progress = (completedCount / modules.length).clamp(0.0, 1.0);
    final heroAccent = AppTheme.primaryColor;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.tutorialHubTitle ?? 'Tutoriales y Guías'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: AppTheme.primaryTextColor,
        ),
      ),
      body: ModernContentFade(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            // Hero card de recorrido interactivo en vivo
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    heroAccent,
                    heroAccent.withValues(alpha: 0.78),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: heroAccent.withValues(alpha: isDark ? 0.30 : 0.22),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.20),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          sub.isPremium
                              ? sub.activePlan.name
                              : (l10n?.tutorialFreePlanBadge ?? 'Plan Gratuito'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      if (!_loadingProgress)
                        Text(
                          l10n?.tutorialGuidesCompleted(
                                '$completedCount',
                                '${modules.length}',
                              ) ??
                              '$completedCount de ${modules.length} guías completadas',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.90),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n?.tutorialHeroTitle ??
                        'Aprende a sacar el máximo provecho de MedDue',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: _loadingProgress ? 0 : progress,
                      minHeight: 6,
                      backgroundColor: Colors.white.withValues(alpha: 0.22),
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        Navigator.pop(context, true);
                      },
                      icon: AppIcon(
                        icon: HugeIcons.strokeRoundedGraduationCap,
                        size: 18,
                        color: heroAccent,
                      ),
                      label: Text(
                        l10n?.tutorialStartTourButton ??
                            'Iniciar recorrido en pantalla',
                        style: TextStyle(
                          color: heroAccent,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: heroAccent,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 10),
              child: Text(
                l10n?.tutorialGuidesByFeature ?? 'Guías por funcionalidad',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.primaryTextColor,
                ),
              ),
            ),

            ...modules.map((module) {
              final isCompleted = _completedModules.contains(module.id.name);
              final isActiveInPlan = switch (module.id) {
                TutorialModuleId.core => false,
                TutorialModuleId.caregiver =>
                  sub.canUseCaregiverMode || caregiver.isCaregiverModeActive,
                TutorialModuleId.animals =>
                  sub.canUseAnimalMode || prefs.isAnimalMode,
                TutorialModuleId.pro => sub.isPremium,
              };
              final isLockedPro = !sub.isPremium &&
                  (module.id == TutorialModuleId.caregiver ||
                      module.id == TutorialModuleId.animals ||
                      module.id == TutorialModuleId.pro);

              String? badgeText;
              Color badgeColor = module.accentColor;
              if (isCompleted) {
                badgeText = l10n?.tutorialBadgeCompleted ?? 'Completado';
                badgeColor = const Color(0xFF059669);
              } else if (isActiveInPlan) {
                badgeText =
                    l10n?.tutorialBadgeActiveInPlan ?? 'Activo en tu plan';
                badgeColor = module.accentColor;
              } else if (isLockedPro) {
                badgeText = 'Pro';
                badgeColor = const Color(0xFF7C3AED);
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Material(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    onTap: () => _openModule(module, sub),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: (AppTheme.of(context).showCardBorder ||
                                AppTheme.of(context).highContrast)
                            ? Border.all(
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.08)
                                    : Colors.black.withValues(alpha: 0.05),
                              )
                            : null,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: module.accentColor.withValues(
                                alpha: isDark ? 0.22 : 0.12,
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: AppIcon(
                              icon: module.icon,
                              size: 24,
                              color: module.accentColor,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 4,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      module.title,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: AppTheme.primaryTextColor,
                                      ),
                                    ),
                                    if (badgeText != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 7,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: badgeColor.withValues(
                                            alpha: isDark ? 0.22 : 0.12,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          badgeText,
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: badgeColor,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  module.subtitle,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    height: 1.32,
                                    color: AppTheme.secondaryTextColor,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  l10n?.tutorialStepsCount(
                                        '${module.slides.length}',
                                      ) ??
                                      '${module.slides.length} pasos',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: module.accentColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          AppIcon(
                            icon: HugeIcons.strokeRoundedArrowRight01,
                            size: 18,
                            color: AppTheme.secondaryTextColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
