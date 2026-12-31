import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:meditime/widgets/glass_surface.dart';
import 'package:meditime/widgets/frosted_drawer_backdrop.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/notifiers/profile_notifier.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/services/gemini_service.dart';
import 'package:meditime/services/subscription_service.dart';
import 'package:meditime/screens/medication/agregar_receta_page.dart';
import 'package:meditime/core/subscription_guard.dart';
import 'package:meditime/models/caregiver_profile.dart';

// Pantallas y Widgets
import 'package:meditime/screens/calendar/calendario_page.dart';
import 'package:meditime/screens/medication/receta_page.dart';
import 'package:meditime/screens/medication/general_caregiver_page.dart';
import 'package:meditime/screens/chat/chat_bot_screen.dart';
import 'package:meditime/screens/reports/progreso_page.dart';
import 'package:meditime/widgets/drawer_widget.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/tutorial_tooltip.dart';
import 'package:meditime/screens/tutorial/tutorial_hub_page.dart';
import 'package:meditime/widgets/midi_blinking_icon.dart';
import 'package:meditime/widgets/caregiver/patient_selector_dialog.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/core/app_icons.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  Object? _tabTransition;
  final _drawerOpen = ValueNotifier(false);
  final GlobalKey _drawerBackdropKey = GlobalKey();
  final ValueNotifier<ui.Image?> _drawerBackdropImage = ValueNotifier<ui.Image?>(null);
  bool _capturingBackdrop = false;
  final _recetaScroll = ValueNotifier(0.0);
  final _progressScroll = ValueNotifier(0.0);
  final _progressInterval = ValueNotifier(ProgresoInterval.semana);
  final ValueNotifier<int> _currentIndexNotifier = ValueNotifier<int>(0);
  final ValueNotifier<({String treatmentId, DateTime doseTime})?>
  _highlightedDoseNotifier =
      ValueNotifier<({String treatmentId, DateTime doseTime})?>(null);
  bool _isTutorialRunning = false;

  // Showcase keys (un step por funcionalidad clave)
  final GlobalKey _menuKey = GlobalKey();
  final GlobalKey _profileSelectorKey = GlobalKey();
  final GlobalKey _chatbotKey = GlobalKey();
  final GlobalKey _summaryKey = GlobalKey();
  final GlobalKey _dateKey = GlobalKey();
  final GlobalKey _classicFabKey = GlobalKey();
  final GlobalKey _modernFabKey = GlobalKey();
  final GlobalKey _calendarKey = GlobalKey();
  final GlobalKey _calendarViewKey = GlobalKey();
  final GlobalKey _progressKey = GlobalKey();
  final GlobalKey _progressRingKey = GlobalKey();
  final GlobalKey _progressTimelineKey = GlobalKey();
  final GlobalKey _classicBottomNavKey = GlobalKey();
  final GlobalKey _modernBottomNavKey = GlobalKey();

  // Contexto dentro del árbol de ShowCaseWidget para poder llamar startShowCase / dismiss
  BuildContext? _showcaseContext;

  // OverlayEntry para el botón "Saltar", siempre encima del overlay del showcase
  OverlayEntry? _skipOverlay;

  @override
  void initState() {
    super.initState();
    // Espera a que el primer frame se pinte (y _showcaseContext quede asignado)
    // antes de verificar si hay que mostrar el tutorial.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkFirstTimeTutorial();
    });
  }

  void _clearDrawerBackdrop() {
    final prev = _drawerBackdropImage.value;
    _drawerBackdropImage.value = null;
    prev?.dispose();
  }

  Future<void> _captureDrawerBackdrop() async {
    if (_capturingBackdrop) return;
    _capturingBackdrop = true;
    try {
      final image = await captureBlurredBackdrop(_drawerBackdropKey);
      if (!mounted) {
        image?.dispose();
        return;
      }
      final prev = _drawerBackdropImage.value;
      _drawerBackdropImage.value = image;
      prev?.dispose();
    } finally {
      _capturingBackdrop = false;
    }
  }

  @override
  void dispose() {
    _hideSkipButton();
    _pageController.dispose();
    _drawerOpen.dispose();
    _clearDrawerBackdrop();
    _drawerBackdropImage.dispose();
    _recetaScroll.dispose();
    _progressScroll.dispose();
    _progressInterval.dispose();
    _currentIndexNotifier.dispose();
    _highlightedDoseNotifier.dispose();
    super.dispose();
  }

  Future<void> _checkFirstTimeTutorial() async {
    if (!mounted) return;
    final userId = context.read<AuthService>().currentUser?.uid;
    if (userId == null) return;

    final shown = await PreferenceService().hasTutorialBeenShown(userId);
    if (!shown && mounted) {
      _startTutorial();
    }
  }

  List<GlobalKey> _tutorialKeys = [];

  int _stepNumberFor(GlobalKey key, int fallback) {
    final idx = _tutorialKeys.indexOf(key);
    return idx >= 0 ? idx + 1 : fallback;
  }

  int get _effectiveTotalSteps =>
      _tutorialKeys.isNotEmpty ? _tutorialKeys.length : 11;

  Future<void> _openTutorialHub() async {
    final shouldStartSpotlight = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const TutorialHubPage()),
    );
    if (shouldStartSpotlight == true && mounted) {
      await Future<void>.delayed(const Duration(milliseconds: 220));
      if (mounted) _startTutorial();
    }
  }

  void _startTutorial() {
    if (_showcaseContext == null || !mounted) return;

    final prefNotifier = context.read<PreferenceNotifier>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final isSimplified = prefNotifier.simplifiedInterface;
    final isModern = prefNotifier.interfaceStyle == 'modern';
    final isManagedModeActive =
        caregiverNotifier.isCaregiverModeActive || prefNotifier.isAnimalMode;
    final activeFabKey = isModern ? _modernFabKey : _classicFabKey;
    final activeBottomNavKey =
        isModern ? _modernBottomNavKey : _classicBottomNavKey;

    final keys = <GlobalKey>[
      _menuKey,
      if (isManagedModeActive) _profileSelectorKey,
      if (!isSimplified) _chatbotKey,
      _summaryKey,
      _dateKey,
      activeFabKey,
      _calendarKey,
      _calendarViewKey,
      _progressKey,
      _progressRingKey,
      _progressTimelineKey,
      activeBottomNavKey,
    ];

    setState(() {
      _isTutorialRunning = true;
      _tutorialKeys = keys;
    });

    ShowCaseWidget.of(_showcaseContext!).startShowCase(keys);
  }

  void _showSkipButton([GlobalKey? currentKey]) {
    if (!mounted) return;
    _hideSkipButton();
    final isChatbotStep = currentKey == _chatbotKey;
    _skipOverlay = OverlayEntry(
      builder:
          (ctx) => Positioned(
            top: MediaQuery.of(ctx).padding.top + 12,
            right: isChatbotStep ? null : 16,
            left: isChatbotStep ? 16 : null,
            child: Material(
              color: Colors.transparent,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A).withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.4),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: InkWell(
                  onTap: _skipTutorial,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppLocalizations.of(context)?.tutorialSkip ?? 'Saltar',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 13,
                            letterSpacing: 0.3,
                          ),
                        ),
                        const SizedBox(width: 4),
                        AppIcon(
icon: HugeIcons.strokeRoundedSkipForward,
color: Colors.white.withValues(alpha: 0.95),
size: 18,
),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
    );
    Overlay.of(context).insert(_skipOverlay!);
  }

  void _hideSkipButton() {
    _skipOverlay?.remove();
    _skipOverlay = null;
  }

  Future<void> _markTutorialDone() async {
    if (!mounted) return;
    final userId = context.read<AuthService>().currentUser?.uid;
    if (userId == null) return;
    await PreferenceService().markTutorialShown(userId);
    await PreferenceService().markTutorialModuleCompleted(userId, 'core');
  }

  void _skipTutorial() {
    if (_showcaseContext != null) {
      ShowCaseWidget.of(_showcaseContext!).dismiss();
    }
    setState(() => _isTutorialRunning = false);
    _hideSkipButton();
    _markTutorialDone();
  }

  Future<void> _onTabTapped(int index) async {
    final transition = Object();
    _tabTransition = transition;
    _currentIndexNotifier.value = index;
    try {
      if (MediaQuery.disableAnimationsOf(context)) {
        _pageController.jumpToPage(index);
      } else {
        await _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 280),
          curve: Curves.fastOutSlowIn,
        );
      }
    } finally {
      if (mounted && identical(_tabTransition, transition)) {
        _tabTransition = null;
        if (_pageController.hasClients) {
          final visibleIndex = _pageController.page?.round();
          if (visibleIndex != null) _currentIndexNotifier.value = visibleIndex;
        }
      }
    }
  }



  void _handleLogout() async {
    final authService = context.read<AuthService>();
    final profileNotifier = context.read<ProfileNotifier>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final preferenceNotifier = context.read<PreferenceNotifier>();
    final subscriptionNotifier = context.read<SubscriptionNotifier>();
    final subscriptionService = context.read<SubscriptionService>();
    final geminiService = context.read<GeminiService>();

    final result = await authService.signOut(profileNotifier: profileNotifier);
    caregiverNotifier.reset();
    preferenceNotifier.resetSessionModes();
    subscriptionNotifier.listenToUser(null, subscriptionService);
    geminiService.clearHistory();

    if (result.isFailure && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.error ?? 'Error al cerrar sesión')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final List<String> titles = [
      'MedDue',
      l10n?.appBarCalendar ?? 'Calendario',
      l10n?.navProgress ?? 'Progreso',
    ];

    return ShowCaseWidget(
      blurValue: 3.0,
      enableAutoScroll: true,
      scrollDuration: const Duration(milliseconds: 300),
      onStart: (index, key) {
        if (!_isTutorialRunning) {
          setState(() => _isTutorialRunning = true);
        }
        // Asegurar que el widget objetivo esté visible y centrado antes de mostrar el tooltip
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final targetContext = key.currentContext;
          if (targetContext != null) {
            try {
              Scrollable.ensureVisible(
                targetContext,
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                alignment: 0.35,
              );
            } catch (_) {}
          }
          Future.delayed(const Duration(milliseconds: 50), () {
            if (mounted && _isTutorialRunning) {
              _showSkipButton(key);
            }
          });
        });
      },
      onComplete: (index, key) {
        // Navegar a la página correcta reactivamente según la clave del tutorial
        if (key == _classicFabKey || key == _modernFabKey) {
          _pageController.jumpToPage(1);
          _currentIndexNotifier.value = 1;
        } else if (key == _calendarViewKey) {
          _pageController.jumpToPage(2);
          _currentIndexNotifier.value = 2;
        } else if (key == _progressTimelineKey) {
          _pageController.jumpToPage(0);
          _currentIndexNotifier.value = 0;
        }
      },
      onFinish: () {
        _pageController.jumpToPage(0);
        _currentIndexNotifier.value = 0;
        setState(() => _isTutorialRunning = false);
        _hideSkipButton();
        _markTutorialDone();
      },
      builder: (ctx) {
        // Guardamos este contexto (que sí está dentro del árbol de ShowCaseWidget)
        // para poder llamar startShowCase / dismiss desde métodos externos.
        _showcaseContext = ctx;

        final l10n = AppLocalizations.of(ctx);
        final preferenceNotifier = ctx.watch<PreferenceNotifier>();
        final isModern = preferenceNotifier.interfaceStyle == 'modern';
        final caregiverNotifier = ctx.watch<CaregiverNotifier>();
        final isAnimalMode = preferenceNotifier.isAnimalMode;
        final isCaregiverActive = caregiverNotifier.isCaregiverModeActive;
        final isManagedModeActive = isCaregiverActive || isAnimalMode;
        final activeProfile = caregiverNotifier.getEffectiveActiveProfile(isAnimalMode: isAnimalMode);
        final hasManagedBanner = isManagedModeActive && (caregiverNotifier.isGeneralMode || activeProfile != null);
        final isDark = Theme.of(context).brightness == Brightness.dark;

        final useToolbarInterval = isModern && !isManagedModeActive &&
            ctx.watch<AuthService>().currentUser != null;

        final scaffold = Scaffold(
          onDrawerChanged: (open) {
            _drawerOpen.value = open;
            if (!open) {
              _clearDrawerBackdrop();
            }
          },
          extendBody: isModern,
          extendBodyBehindAppBar: isModern,
          drawerScrimColor: isModern ? Colors.black.withValues(alpha: 0.35) : null,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: ValueListenableBuilder<int>(
              valueListenable: _currentIndexNotifier,
              builder: (context, currentIndex, _) {
                final showInterval = useToolbarInterval && currentIndex == 2;
                final shouldEncapsulate = !hasManagedBanner &&
                    (currentIndex == 0 ||
                        (currentIndex == 2 && useToolbarInterval));
                final ValueListenable<double> activeScrollProgress =
                    shouldEncapsulate
                        ? switch (currentIndex) {
                            0 => _recetaScroll,
                            2 => _progressScroll,
                            _ => const AlwaysStoppedAnimation<double>(0),
                          }
                        : const AlwaysStoppedAnimation<double>(0);
                return ModernAppBar(
                  encapsulateOnScroll: shouldEncapsulate,
                  keepTitleOnScroll: isManagedModeActive,
                  reserveControlSpace: true,
                  scrollProgress: activeScrollProgress,
                  fadeTitleInPlace: showInterval,
                  child: AppBar(
            centerTitle: true,
            title: isManagedModeActive
                ? Showcase.withWidget(
                    key: _profileSelectorKey,
                    height: 160,
                    width: 320,
                    disableDefaultTargetGestures: true,
                    container: TutorialTooltip(
                      icon: isAnimalMode
                          ? HugeIcons.strokeRoundedPawPrint
                          : HugeIcons.strokeRoundedUserGroup,
                      category: isAnimalMode
                          ? (l10n?.homeTipCatVet ?? 'VETERINARIA')
                          : (l10n?.homeTipCatCaregiver ?? 'MODO CUIDADOR'),
                      accentColor: isAnimalMode
                          ? const Color(0xFF389E6A)
                          : const Color(0xFF8B62D4),
                      title: isAnimalMode
                          ? (l10n?.homeTipPetsSelectorTitle ??
                              'Selector de Mascotas y Mi Perfil')
                          : (l10n?.homeTipPatientsSelectorTitle ??
                              'Selector de Perfil y Pacientes'),
                      description: isAnimalMode
                          ? (l10n?.homeTipPetsSelectorDesc ??
                              'Alterna con un toque entre tus mascotas, Vista General o Mi Perfil (Mis Recetas).')
                          : (l10n?.homeTipPatientsSelectorDesc ??
                              'Alterna con un toque entre Mi Perfil (Mis Recetas), Vista General o cada familiar/paciente.'),
                      stepNumber: _stepNumberFor(_profileSelectorKey, 2),
                      totalSteps: _effectiveTotalSteps,
                    ),
                    targetShapeBorder: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    targetPadding: const EdgeInsets.all(4),
                    child: ValueListenableBuilder<double>(
                      valueListenable: activeScrollProgress,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppIcon(
                              icon: caregiverNotifier.isGeneralMode
                                  ? (isAnimalMode ? HugeIcons.strokeRoundedPawPrint : HugeIcons.strokeRoundedGridView)
                                  : (activeProfile != null
                                      ? (activeProfile.isAnimal || isAnimalMode
                                          ? HugeIcons.strokeRoundedPawPrint
                                          : (caregiverNotifier.modeType == CaregiverModeType.clinico
                                              ? HugeIcons.strokeRoundedBed
                                              : HugeIcons.strokeRoundedUser))
                                      : (caregiverNotifier.hidePersonalProfile
                                          ? (isAnimalMode
                                              ? HugeIcons.strokeRoundedPawPrint
                                              : HugeIcons.strokeRoundedUser)
                                          : HugeIcons.strokeRoundedUserCircle)),
                              color: activeProfile != null
                                  ? Color(int.parse(activeProfile.colorHex.replaceFirst('#', 'FF'), radix: 16))
                                  : AppTheme.primaryColor,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                caregiverNotifier.isGeneralMode
                                    ? (isAnimalMode
                                        ? (l10n?.generalViewPets ?? 'Vista General (Mascotas)')
                                        : (l10n?.generalViewAll ?? 'Vista General (Todos)'))
                                    : (activeProfile != null
                                        ? activeProfile.name
                                        : (caregiverNotifier.hidePersonalProfile
                                            ? (isAnimalMode
                                                ? (l10n?.selectPet ?? 'Seleccionar Mascota')
                                                : (l10n?.selectPatient ?? 'Seleccionar Paciente'))
                                            : (l10n?.myProfile ?? 'Mi Perfil'))),
                                style: TextStyle(
                                  color: AppTheme.primaryTextColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 4),
                            AppIcon(
                              icon: HugeIcons.strokeRoundedArrowDown01,
                              color: AppTheme.primaryTextColor,
                              size: 22,
                            ),
                          ],
                        ),
                      ),
                      builder: (context, progress, child) {
                        final effectiveProgress =
                            isModern && shouldEncapsulate ? progress : 0.0;
                        final disableAnimations =
                            MediaQuery.disableAnimationsOf(context);
                        final useFrosted = !preferenceNotifier.highContrast &&
                            !disableAnimations;
                        final showBorder = preferenceNotifier.showCardBorder ||
                            preferenceNotifier.highContrast;
                        final pillRadius = BorderRadius.lerp(
                          BorderRadius.circular(12),
                          BorderRadius.circular(22),
                          effectiveProgress,
                        )!;
                        final targetSurface = useFrosted
                            ? (isDark
                                ? const Color(0xFF22242A)
                                    .withValues(alpha: 0.62)
                                : Colors.white.withValues(alpha: 0.72))
                            : ModernAppBar.controlSurface(isDark: isDark);
                        final restingShadow = BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        );
                        return DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: pillRadius,
                            boxShadow: [
                              BoxShadow.lerp(
                                restingShadow,
                                ModernAppBar.controlShadow(
                                  isDark: isDark,
                                  progress: 1,
                                ),
                                effectiveProgress,
                              )!,
                            ],
                          ),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: _drawerOpen,
                            builder: (_, drawerOpen, _) => GlassSurface(
                              useGlass: useFrosted && effectiveProgress > 0.05,
                              mode: GlassMode.lightBlur,
                              sigma: 10.0 * effectiveProgress,
                              borderRadius: pillRadius,
                              suspendBlur: drawerOpen,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Color.lerp(
                                    Theme.of(context).cardColor,
                                    targetSurface,
                                    effectiveProgress,
                                  ),
                                  borderRadius: pillRadius,
                                  border: showBorder
                                      ? Border.all(
                                          color: Color.lerp(
                                            AppTheme.borderColor,
                                            (isDark
                                                    ? Colors.white
                                                    : Colors.black)
                                                .withValues(
                                              alpha: isDark ? 0.22 : 0.14,
                                            ),
                                            effectiveProgress,
                                          )!,
                                        )
                                      : null,
                                ),
                                child: Material(
                                  type: MaterialType.transparency,
                                  child: InkWell(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) =>
                                            const PatientSelectorDialog(),
                                      );
                                    },
                                    borderRadius: pillRadius,
                                    child: child!,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                : Text(
                        isModern ? 'MedDue' : titles[currentIndex],
                        style: TextStyle(
                          color: AppTheme.primaryTextColor,
                          fontWeight: isModern ? FontWeight.w500 : (currentIndex == 0 ? FontWeight.w800 : FontWeight.bold),
                          fontSize: isModern ? 23 : 20,
                          letterSpacing: isModern ? -0.3 : (currentIndex == 0 ? -0.4 : -0.2),
                        ),
                  ),
            actions: [
              if (!preferenceNotifier.simplifiedInterface)
                Showcase.withWidget(
                  key: _chatbotKey,
                  height: 160,
                  width: 320,
                  disableDefaultTargetGestures: true,
                  container: TutorialTooltip(
                    icon: HugeIcons.strokeRoundedRobot01,
                    title: l10n?.tutorialStep2Title ?? 'Midi, tu Asistente Virtual',
                    description: l10n?.tutorialStep2Desc ?? 'Conoce a Midi, tu asistente inteligente. Chatea con él para resolver dudas sobre medicamentos, dosis, efectos secundarios e interacciones.',
                    stepNumber: 2,
                    totalSteps: 11,
                  ),
                  targetShapeBorder: const CircleBorder(),
                  targetPadding: const EdgeInsets.all(4),
                  child: IconButton(
                    icon: const MidiBlinkingIcon(size: 28),
                    onPressed: () {
                      Navigator.pushNamed(context, ChatBotScreen.routeName);
                    },
                  ),
                ),
            ],
            leading: Showcase.withWidget(
              key: _menuKey,
              height: 160,
              width: 320,
              disableDefaultTargetGestures: true,
              container: TutorialTooltip(
                icon: HugeIcons.strokeRoundedMenu01,
                title: l10n?.tutorialStep1Title ?? 'Menú Principal',
                description: l10n?.tutorialStep1Desc ?? 'Accede al menú lateral para ver tu Perfil, Reportes de Adherencia en PDF, gestionar Pacientes (Modo Cuidador) y ajustar Notificaciones.',
                stepNumber: 1,
                totalSteps: 11,
              ),
              targetShapeBorder: const CircleBorder(),
              targetPadding: const EdgeInsets.all(4),
              child: Builder(
                builder: (BuildContext context) {
                  return IconButton(
                    icon: const AppIcon(icon: HugeIcons.strokeRoundedMenu01),
                    onPressed: () async {
                      final scaffoldState = Scaffold.of(context);
                      _drawerOpen.value = true;
                      await _captureDrawerBackdrop();
                      if (context.mounted) {
                        scaffoldState.openDrawer();
                      }
                    },
                    color: AppTheme.secondaryTextColor,
                  );
                },
              ),
            ),
                  ),
                );
              },
            ),
          ),
        drawer: CustomDrawer(
            onLogout: _handleLogout,
            onStartTutorial: _openTutorialHub,
            backdropImage: _drawerBackdropImage,
            onRequestBackdropCapture: _captureDrawerBackdrop,
          ),
          body: RepaintBoundary(
            key: _drawerBackdropKey,
            child: Stack(
            children: [
              Column(
                children: [
                  if (isManagedModeActive && caregiverNotifier.isGeneralMode)
                    Container(
                      margin: EdgeInsets.only(
                        top: isModern ? (MediaQuery.paddingOf(context).top + kToolbarHeight) : 0,
                      ),
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                      color: AppTheme.primaryColor,
                      child: Text(
                        isAnimalMode
                            ? (l10n?.bannerGeneralAllPets ?? 'Vista General: Todas las mascotas')
                            : (l10n?.bannerGeneralAllPatients ?? 'Vista General: Todos los pacientes'),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                    )
                  else if (isManagedModeActive && activeProfile != null)
                    Container(
                      margin: EdgeInsets.only(
                        top: isModern ? (MediaQuery.paddingOf(context).top + kToolbarHeight) : 0,
                      ),
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                      color: Color(int.parse(activeProfile.colorHex.replaceFirst('#', 'FF'), radix: 16)),
                      child: Text(
                        isAnimalMode
                            ? (l10n?.bannerViewingPetTreatments(activeProfile.name) ?? 'Viendo tratamientos de: ${activeProfile.name}')
                            : (l10n?.bannerViewingPatientSchedule(activeProfile.name) ?? 'Viendo agenda médica de: ${activeProfile.name}'),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  Expanded(
                    child: PrimaryScrollController.none(
                      child: ValueListenableBuilder<bool>(
                        valueListenable: _drawerOpen,
                        builder: (_, drawerOpen, child) => TickerMode(
                          enabled: !drawerOpen,
                          child: child!,
                        ),
                        child: RepaintBoundary(
                          child: PageView(
                        physics: const PageScrollPhysics(parent: ClampingScrollPhysics()),
                        controller: _pageController,
                        onPageChanged: (index) {
                          // Al saltar dos pestañas, PageView también notifica
                          // la página intermedia durante la animación.
                          if (_tabTransition == null) {
                            _currentIndexNotifier.value = index;
                          }
                        },
                        children: [
                          ValueListenableBuilder<int>(
                            key: const PageStorageKey('receta-scroll'),
                            valueListenable: _currentIndexNotifier,
                            child: NotificationListener<ScrollNotification>(
                              onNotification: (notification) {
                                final metrics = notification.metrics;
                                if (notification.depth == 0 && metrics.axis == Axis.vertical) {
                                  _recetaScroll.value = (metrics.extentBefore / 36).clamp(0.0, 1.0);
                                }
                                return false;
                              },
                              child: AnimatedSwitcher(
                                duration:
                                    MediaQuery.disableAnimationsOf(context)
                                        ? Duration.zero
                                        : const Duration(milliseconds: 260),
                                reverseDuration:
                                    MediaQuery.disableAnimationsOf(context)
                                        ? Duration.zero
                                        : const Duration(milliseconds: 200),
                                switchInCurve: Curves.easeOutCubic,
                                switchOutCurve: Curves.easeOut,
                                transitionBuilder: (child, animation) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: ScaleTransition(
                                      scale: Tween<double>(
                                        begin: 0.965,
                                        end: 1.0,
                                      ).animate(animation),
                                      child: child,
                                    ),
                                  );
                                },
                                child: (isManagedModeActive &&
                                        caregiverNotifier.isGeneralMode)
                                    ? Padding(
                                        key: const ValueKey(
                                          'general_caregiver_view',
                                        ),
                                        padding: EdgeInsets.only(
                                          top: (isModern && !hasManagedBanner)
                                              ? (MediaQuery.paddingOf(context).top +
                                                  kToolbarHeight)
                                              : 0,
                                        ),
                                        child: GeneralCaregiverPage(
                                          onDoseSelected: (
                                            profile,
                                            tratamiento,
                                            doseTime,
                                          ) {
                                            HapticFeedback.lightImpact();
                                            _highlightedDoseNotifier.value = (
                                              treatmentId: tratamiento.id,
                                              doseTime: doseTime,
                                            );
                                            final userId =
                                                context
                                                    .read<AuthService>()
                                                    .currentUser
                                                    ?.uid;
                                            caregiverNotifier.setActiveProfileId(
                                              profile.id,
                                              userId,
                                            );
                                          },
                                        ),
                                      )
                                    : RecetaPage(
                                        key: const ValueKey('receta_view'),
                                        fabKey: isModern ? null : _classicFabKey,
                                        summaryKey: _summaryKey,
                                        dateKey: _dateKey,
                                        highlightedDoseListenable:
                                            _highlightedDoseNotifier,
                                        onHighlightConsumed: () {
                                          _highlightedDoseNotifier.value = null;
                                        },
                                      ),
                              ),
                            ),
                            builder: (_, currentIndex, child) => TickerMode(
                              enabled: currentIndex == 0,
                              child: child!,
                            ),
                          ),
                          ValueListenableBuilder<int>(
                            key: const PageStorageKey('calendario-scroll'),
                            valueListenable: _currentIndexNotifier,
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: (isModern && !hasManagedBanner) ? (MediaQuery.paddingOf(context).top + kToolbarHeight) : 0,
                              ),
                              child: ValueListenableBuilder<int>(
                                valueListenable: _currentIndexNotifier,
                                builder: (_, index, _) => CalendarioPage(
                                  calendarKey: _calendarKey,
                                  calendarViewKey: _calendarViewKey,
                                  isActive: index == 1,
                                ),
                              ),
                            ),
                            builder: (_, currentIndex, child) => TickerMode(
                              enabled: currentIndex == 1,
                              child: child!,
                            ),
                          ),
                          ValueListenableBuilder<int>(
                            key: const PageStorageKey('progreso-scroll'),
                            valueListenable: _currentIndexNotifier,
                            child: ModernContentFade(
                              enableTopFade: useToolbarInterval,
                              height: MediaQuery.paddingOf(context).top > 0
                                  ? MediaQuery.paddingOf(context).top + 6
                                  : 28,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  top: (isModern && !hasManagedBanner && !useToolbarInterval)
                                      ? MediaQuery.paddingOf(context).top + kToolbarHeight
                                      : 0,
                                ),
                                child: ValueListenableBuilder<ProgresoInterval>(
                                  valueListenable: _progressInterval,
                                  builder: (_, interval, _) => ProgresoPage(
                                    interval: interval,
                                    onIntervalChanged: (value) => _progressInterval.value = value,
                                    scrollProgress: _progressScroll,
                                    toolbarScrollInset: useToolbarInterval
                                        ? MediaQuery.paddingOf(context).top + kToolbarHeight
                                        : 0,
                                    progressRingKey: _progressRingKey,
                                    progressTimelineKey: _progressTimelineKey,
                                  ),
                                ),
                              ),
                            ),
                            builder: (_, currentIndex, child) => TickerMode(
                              enabled: currentIndex == 2,
                              child: child!,
                            ),
                          ),
                        ],
                      ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (isModern && preferenceNotifier.enableScrollFade)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 135,
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.0),
                            Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.10),
                            Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.30),
                            Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.65),
                            Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.90),
                          ],
                          stops: const [0.0, 0.25, 0.55, 0.80, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),
              if (useToolbarInterval)
                AnimatedBuilder(
                  animation: Listenable.merge([_pageController, _progressScroll]),
                  child: RepaintBoundary(
                    child: Material(
                      type: MaterialType.transparency,
                      child: ValueListenableBuilder<ProgresoInterval>(
                        valueListenable: _progressInterval,
                        builder: (_, interval, _) => ProgresoIntervalSelector(
                          interval: interval,
                          onChanged: (value) => _progressInterval.value = value,
                          floating: true,
                        ),
                      ),
                    ),
                  ),
                  builder: (context, child) {
                    if (!_pageController.hasClients ||
                        !_pageController.position.hasViewportDimension ||
                        !_pageController.position.hasContentDimensions) {
                      return const SizedBox.shrink();
                    }
                    final pageOffset = 2 - (_pageController.page ?? 0);
                    if (pageOffset.abs() >= 1) return const SizedBox.shrink();

                    final safeArea = MediaQuery.paddingOf(ctx);
                    final direction =
                        Directionality.of(context) == TextDirection.rtl ? -1 : 1;
                    final horizontalOffset =
                        pageOffset * _pageController.position.viewportDimension * direction;
                    final progress = _progressScroll.value;
                    final rightInset =
                        preferenceNotifier.simplifiedInterface ? 16.0 : 62.0;
                    final showBorder = preferenceNotifier.showCardBorder ||
                        preferenceNotifier.highContrast;
                    final useGlass = !preferenceNotifier.highContrast;
                    final islandRadius = BorderRadius.circular(30);
                    final targetSurface = useGlass
                        ? (isDark
                            ? const Color(0xFF22242A).withValues(alpha: 0.62)
                            : Colors.white.withValues(alpha: 0.72))
                        : ModernAppBar.controlSurface(isDark: isDark);
                    return Positioned(
                      top: safeArea.top + kToolbarHeight + 12 - 66 * progress,
                      left: safeArea.left + 16 + 46 * progress + horizontalOffset,
                      right: safeArea.right + 16 + (rightInset - 16) * progress - horizontalOffset,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: islandRadius,
                          boxShadow: [
                            BoxShadow.lerp(
                              BoxShadow(
                                color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                              ModernAppBar.controlShadow(isDark: isDark, progress: 1),
                              progress,
                            )!,
                          ],
                        ),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: _drawerOpen,
                          builder: (_, drawerOpen, _) => GlassSurface(
                            useGlass: useGlass && progress > 0.05,
                            mode: GlassMode.lightBlur,
                            borderRadius: islandRadius,
                            suspendBlur: drawerOpen,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Color.lerp(
                                  Theme.of(context).cardColor,
                                  targetSurface,
                                  progress,
                                ),
                                borderRadius: islandRadius,
                                border: showBorder
                                    ? Border.all(color: AppTheme.borderColor)
                                    : null,
                              ),
                              child: child!,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
          ),
          bottomNavigationBar: isModern
              ? SafeArea(
                  bottom: true,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12, top: 4),
                    child: Row(
                      children: [
                        // Left: Capsule navigation bar
                        Expanded(
                          child: Showcase.withWidget(
                            key: _modernBottomNavKey,
                            height: 160,
                            width: 320,
                            disableDefaultTargetGestures: true,
                            container: TutorialTooltip(
                              icon: HugeIcons.strokeRoundedNavigation03,
                              title: l10n?.tutorialStep11Title ?? 'Navegación Principal',
                              description: l10n?.tutorialStep11Desc ?? '¡Todo listo! Usa la barra inferior para moverte cómodamente entre Receta, Calendario y Mi Progreso.',
                              stepNumber: 11,
                              totalSteps: 11,
                            ),
                            targetShapeBorder: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            targetPadding: EdgeInsets.zero,
                            child: Builder(
                              builder: (context) {
                                final useGlass = !preferenceNotifier.highContrast;
                                final showBorder = preferenceNotifier.showCardBorder || preferenceNotifier.highContrast;
                                final navContent = Container(
                                  decoration: BoxDecoration(
                                    color: useGlass
                                        ? (isDark
                                            ? Theme.of(context).cardColor.withValues(alpha: 0.55)
                                            : Colors.white.withValues(alpha: 0.62))
                                        : Theme.of(context).cardColor,
                                    borderRadius: BorderRadius.circular(24),
                                    border: showBorder
                                        ? Border.all(color: AppTheme.borderColor, width: 1)
                                        : Border.all(
                                            color: isDark
                                                ? Colors.white.withValues(alpha: 0.12)
                                                : Colors.white.withValues(alpha: 0.45),
                                            width: 1,
                                          ),
                                  ),
                                  child: ValueListenableBuilder<int>(
                                    valueListenable: _currentIndexNotifier,
                                    builder: (context, currentIndex, _) {
                                      return BottomNavigationBar(
                                        onTap: _onTabTapped,
                                        currentIndex: currentIndex,
                                        selectedItemColor: AppTheme.primaryColor,
                                        unselectedItemColor:
                                            AppTheme.secondaryTextColor.withValues(alpha: 0.6),
                                        backgroundColor: Colors.transparent,
                                        elevation: 0,
                                        type: BottomNavigationBarType.fixed,
                                        showSelectedLabels: true,
                                        showUnselectedLabels: true,
                                        selectedFontSize: 11.5,
                                        unselectedFontSize: 11.5,
                                        selectedLabelStyle: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 11.5,
                                        ),
                                        unselectedLabelStyle: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 11.5,
                                        ),
                                        iconSize: 24,
                                        items: [
                                          BottomNavigationBarItem(
                                            icon: const AppIcon(icon: HugeIcons.strokeRoundedPill),
                                            activeIcon: const AppIcon(icon: HugeIcons.strokeRoundedPill),
                                            label: l10n?.navPrescription ?? 'Receta',
                                          ),
                                          BottomNavigationBarItem(
                                            icon: Showcase.withWidget(
                                              key: _calendarKey,
                                              height: 160,
                                              width: 320,
                                              disableDefaultTargetGestures: true,
                                              container: TutorialTooltip(
                                                icon: HugeIcons.strokeRoundedCalendar04,
                                                title: l10n?.tutorialStep6Title ?? 'Pestaña Calendario',
                                                description: l10n?.tutorialStep6Desc ?? 'Accede al Calendario interactivo para ver tu historial de tomas organizado día por día.',
                                                stepNumber: 6,
                                                totalSteps: 11,
                                              ),
                                              targetShapeBorder: const CircleBorder(),
                                              targetPadding: const EdgeInsets.all(4),
                                              child: AppIcon(
icon: currentIndex == 1
                                                    ? HugeIcons.strokeRoundedCalendar04
                                                    : HugeIcons.strokeRoundedCalendar04,
),
                                            ),
                                            label: l10n?.navCalendar ?? 'Calendario',
                                          ),
                                          BottomNavigationBarItem(
                                            icon: Showcase.withWidget(
                                              key: _progressKey,
                                              height: 160,
                                              width: 320,
                                              disableDefaultTargetGestures: true,
                                              container: TutorialTooltip(
                                                icon: HugeIcons.strokeRoundedPieChart01,
                                                title: l10n?.tutorialStep8Title ?? 'Pestaña Mi Progreso',
                                                description: l10n?.tutorialStep8Desc ?? 'Accede a la pestaña Progreso para analizar tus estadísticas de salud, cumplimiento acumulado y rachas.',
                                                stepNumber: 8,
                                                totalSteps: 11,
                                              ),
                                              targetShapeBorder: const CircleBorder(),
                                              targetPadding: const EdgeInsets.all(4),
                                              child: AppIcon(
icon: currentIndex == 2
                                                    ? HugeIcons.strokeRoundedPieChart01
                                                    : HugeIcons.strokeRoundedPieChart01,
),
                                            ),
                                            label: l10n?.navProgress ?? 'Progreso',
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                );

                                return ConstrainedBox(
                                  constraints: const BoxConstraints(minHeight: 64),
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(24),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: isDark ? 0.55 : 0.10),
                                          blurRadius: 18,
                                          spreadRadius: isDark ? 1 : 0,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: ValueListenableBuilder<bool>(
                                      valueListenable: _drawerOpen,
                                      builder: (_, drawerOpen, _) => GlassSurface(
                                        useGlass: useGlass,
                                        mode: GlassMode.lightBlur,
                                        borderRadius: BorderRadius.circular(24),
                                        suspendBlur: drawerOpen,
                                        child: navContent,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Right: Modern FAB
                        Showcase.withWidget(
                          key: _modernFabKey,
                          height: 160,
                          width: 320,
                          disableDefaultTargetGestures: true,
                          container: TutorialTooltip(
                            icon: HugeIcons.strokeRoundedAddCircle,
                            title: l10n?.tutorialStep5Title ?? 'Agregar Receta o Tratamiento',
                            description: l10n?.tutorialStep5Desc ?? 'Toca el botón + para registrar nuevos medicamentos, definir frecuencias de tomas y configurar recordatorios automáticos.',
                            stepNumber: 5,
                            totalSteps: 11,
                          ),
                          targetShapeBorder: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          targetPadding: const EdgeInsets.all(4),
                          child: InkWell(
                            onTap: () async {
                              final canProceed = await SubscriptionGuard.canAddTreatment(context);
                              if (!canProceed || !context.mounted) return;
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const AgregarRecetaPage(),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: isDark
                                        ? Colors.black.withValues(alpha: 0.50)
                                        : AppTheme.primaryColor.withValues(alpha: 0.28),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                  BoxShadow(
                                    color: AppTheme.primaryColor.withValues(alpha: isDark ? 0.40 : 0.25),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: const AppIcon(
icon: HugeIcons.strokeRoundedAdd01,
color: Colors.white,
size: 28,
),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : Showcase.withWidget(
                  key: _classicBottomNavKey,
                  height: 160,
                  width: 320,
                  disableDefaultTargetGestures: true,
                  container: TutorialTooltip(
                    icon: HugeIcons.strokeRoundedNavigation03,
                    title: l10n?.tutorialStep11Title ?? 'Navegación Principal',
                    description: l10n?.tutorialStep11Desc ?? '¡Todo listo! Usa la barra inferior para moverte cómodamente entre Receta, Calendario y Mi Progreso.',
                    stepNumber: 11,
                    totalSteps: 11,
                  ),
                  targetShapeBorder: const RoundedRectangleBorder(),
                  targetPadding: EdgeInsets.zero,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.backgroundColor,
                      border: (preferenceNotifier.showCardBorder || preferenceNotifier.highContrast)
                          ? Border(top: BorderSide(color: AppTheme.borderColor, width: 1))
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: isDark
                              ? Colors.black.withValues(alpha: 0.45)
                              : Colors.black.withValues(alpha: 0.04),
                          blurRadius: isDark ? 16 : 10,
                          offset: const Offset(0, -3),
                        ),
                      ],
                    ),
                    child: ValueListenableBuilder<int>(
                      valueListenable: _currentIndexNotifier,
                      builder: (context, currentIndex, _) {
                        return BottomNavigationBar(
                          onTap: _onTabTapped,
                          currentIndex: currentIndex,
                          selectedItemColor: AppTheme.primaryColor,
                          unselectedItemColor: AppTheme.secondaryTextColor.withValues(alpha: 0.6),
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          items: [
                            BottomNavigationBarItem(
                              icon: const AppIcon(icon: HugeIcons.strokeRoundedPill),
                              label: l10n?.navPrescription ?? 'Receta',
                            ),
                            BottomNavigationBarItem(
                              icon: Showcase.withWidget(
                                key: _calendarKey,
                                height: 160,
                                width: 320,
                                disableDefaultTargetGestures: true,
                                container: TutorialTooltip(
                                  icon: HugeIcons.strokeRoundedCalendar04,
                                  title: l10n?.tutorialStep6Title ?? 'Pestaña Calendario',
                                  description: l10n?.tutorialStep6Desc ?? 'Accede al Calendario interactivo para ver tu historial de tomas organizado día por día.',
                                  stepNumber: 6,
                                  totalSteps: 11,
                                ),
                                targetShapeBorder: const CircleBorder(),
                                targetPadding: const EdgeInsets.all(4),
                                child: const AppIcon(icon: HugeIcons.strokeRoundedCalendar04),
                              ),
                              label: l10n?.navCalendar ?? 'Calendario',
                            ),
                            BottomNavigationBarItem(
                              icon: Showcase.withWidget(
                                key: _progressKey,
                                height: 160,
                                width: 320,
                                disableDefaultTargetGestures: true,
                                container: TutorialTooltip(
                                  icon: HugeIcons.strokeRoundedPieChart01,
                                  title: l10n?.tutorialStep8Title ?? 'Pestaña Mi Progreso',
                                  description: l10n?.tutorialStep8Desc ?? 'Accede a la pestaña Progreso para analizar tus estadísticas de salud, cumplimiento acumulado y rachas.',
                                  stepNumber: 8,
                                  totalSteps: 11,
                                ),
                                targetShapeBorder: const CircleBorder(),
                                targetPadding: const EdgeInsets.all(4),
                                child: const AppIcon(icon: HugeIcons.strokeRoundedPieChart01),
                              ),
                              label: l10n?.navProgress ?? 'Progreso',
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
        );

        return scaffold;
      },
    );
  }
}

// --- LA CLASE REDUNDANTE NotificationPermissions SE HA ELIMINADO COMPLETAMENTE DE ESTE ARCHIVO ---
