import 'package:meditime/widgets/dose_options_sheet.dart';
// lib/screens/medication/receta_page.dart
import 'package:meditime/widgets/medication/receta_summary_card.dart';
import 'package:flutter/foundation.dart' show kReleaseMode, ValueListenable;
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/core/utils.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/tratamiento_service.dart';
import 'package:meditime/notifiers/profile_notifier.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:showcaseview/showcaseview.dart';
import 'agregar_receta_page.dart';
import 'detalle_receta_page.dart';
import 'package:meditime/widgets/container_transform_card.dart';
import 'package:meditime/widgets/estado_vista.dart';
import 'package:meditime/enums/view_state.dart';
import 'package:meditime/widgets/tutorial_tooltip.dart';
import 'package:meditime/core/subscription_guard.dart';
import 'package:meditime/services/gemini_service.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/pill_icon.dart';
import 'package:meditime/core/app_icons.dart';

class RecetaPage extends StatefulWidget {
  final GlobalKey? fabKey;
  final GlobalKey? summaryKey;
  final GlobalKey? dateKey;
  final ValueListenable<({String treatmentId, DateTime doseTime})?>?
  highlightedDoseListenable;
  final VoidCallback? onHighlightConsumed;

  const RecetaPage({
    super.key,
    this.fabKey,
    this.summaryKey,
    this.dateKey,
    this.highlightedDoseListenable,
    this.onHighlightConsumed,
  });

  @override
  State<RecetaPage> createState() => _RecetaPageState();
}

class _RecetaPageState extends State<RecetaPage>
    with AutomaticKeepAliveClientMixin, SingleTickerProviderStateMixin {
  @override
  bool get wantKeepAlive => true;

  DateTime _selectedDate = DateTime.now();
  late final AnimationController _highlightController;
  late final Animation<double> _highlightIntensity;
  ({String treatmentId, DateTime doseTime})? _activeHighlightTarget;
  final GlobalKey _highlightedDoseKey = GlobalKey();
  bool _highlightTriggered = false;

  @override
  void initState() {
    super.initState();
    _highlightController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1450),
    );
    _highlightIntensity = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 18,
      ),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 47),
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 35,
      ),
    ]).animate(_highlightController);
    _highlightController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _activeHighlightTarget = null;
        _highlightTriggered = false;
        widget.onHighlightConsumed?.call();
        if (mounted) setState(() {});
      }
    });
    widget.highlightedDoseListenable?.addListener(_onHighlightedDoseChanged);
    _applyHighlightTarget(
      widget.highlightedDoseListenable?.value,
      notify: false,
    );
  }

  @override
  void didUpdateWidget(RecetaPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.highlightedDoseListenable !=
        widget.highlightedDoseListenable) {
      oldWidget.highlightedDoseListenable?.removeListener(
        _onHighlightedDoseChanged,
      );
      widget.highlightedDoseListenable?.addListener(_onHighlightedDoseChanged);
      _applyHighlightTarget(widget.highlightedDoseListenable?.value);
    }
  }

  @override
  void dispose() {
    widget.highlightedDoseListenable?.removeListener(_onHighlightedDoseChanged);
    _highlightController.dispose();
    super.dispose();
  }

  void _onHighlightedDoseChanged() {
    _applyHighlightTarget(widget.highlightedDoseListenable?.value);
  }

  void _applyHighlightTarget(
    ({String treatmentId, DateTime doseTime})? target, {
    bool notify = true,
  }) {
    if (target == null) return;
    _activeHighlightTarget = target;
    _highlightTriggered = false;
    _selectedDate = DateTime(
      target.doseTime.year,
      target.doseTime.month,
      target.doseTime.day,
    );
    if (notify && mounted) {
      setState(() {});
    }
  }
  List<Map<String, String>> _aiTips = [];
  bool _isLoadingAiTips = false;
  int _tipsRequestEpoch = 0;
  String _lastTipsCacheKey = '';
  String _lastTipsLangCode = '';
  Stream<List<Tratamiento>>? _medicamentosStream;
  String? _lastStreamKey;

  String _normalizeLangCode(String code) {
    final lower = code.trim().toLowerCase();
    if (lower.startsWith('en')) return 'en';
    if (lower.startsWith('pt')) return 'pt';
    return 'es';
  }

  Future<void> _fetchAiTipsIfNeeded({
    required List<Tratamiento> treatments,
    required int pendingCount,
    required int takenCount,
    required double adherenceRate,
    required bool isPremium,
    bool isAnimalMode = false,
    CaregiverModeType? caregiverModeType,
    CaregiverProfile? caregiverProfile,
    bool isCaregiverActive = false,
    String languageCode = 'es',
  }) async {
    if (!isPremium) return;

    final normalizedLang = _normalizeLangCode(languageCode);

    // Fingerprint based on active treatments, profile, mode and normalized language
    final sortedMeds =
        treatments.map((t) => '${t.id}_${t.nombreMedicamento}').toList()
          ..sort();
    final profileKey = caregiverProfile?.id ?? 'main_user';
    final modeKey =
        isAnimalMode
            ? 'animal'
            : (isCaregiverActive
                ? (caregiverModeType?.name ?? 'caregiver')
                : 'personal');
    final fingerprint =
        '${profileKey}_${modeKey}_${sortedMeds.join('|')}_${normalizedLang}_${DateTime.now().day}';

    // Si cambió el perfil, modo, tratamientos o idioma, invalidar inmediatamente
    // cualquier petición en vuelo y limpiar los tips anteriores.
    if (fingerprint != _lastTipsCacheKey) {
      _tipsRequestEpoch++;
      _lastTipsCacheKey = fingerprint;
      _lastTipsLangCode = normalizedLang;
      _isLoadingAiTips = false;
      _aiTips = [];
    } else if (_aiTips.isNotEmpty) {
      return;
    }
    if (_isLoadingAiTips) return;

    final requestEpoch = _tipsRequestEpoch;
    final requestFingerprint = fingerprint;
    final prefService = context.read<PreferenceService>();
    final geminiService = context.read<GeminiService>();

    // 1. Check persistent disk cache first (TTL 12 hours)
    final cachedTips = await prefService.getCachedAiTips(
      currentFingerprint: requestFingerprint,
      maxAge: const Duration(hours: 12),
    );

    if (!mounted ||
        requestEpoch != _tipsRequestEpoch ||
        requestFingerprint != _lastTipsCacheKey) {
      return;
    }

    if (cachedTips != null && cachedTips.isNotEmpty) {
      setState(() {
        _aiTips = cachedTips;
        _lastTipsLangCode = normalizedLang;
      });
      return; // ZERO NETWORK REQUESTS! Reuses cached tips for this exact language/context.
    }

    // 2. If no cache, populate with instant clinical heuristics in the active language
    final fallbackTips = geminiService.getFallbackTips(
      treatments: treatments,
      pendingCount: pendingCount,
      takenCount: takenCount,
      adherenceRate: adherenceRate,
      isAnimalMode: isAnimalMode,
      caregiverModeType: caregiverModeType,
      profile: caregiverProfile,
      language: normalizedLang,
    );

    if (_aiTips.isEmpty && mounted) {
      setState(() {
        _aiTips = fallbackTips;
        _lastTipsLangCode = normalizedLang;
      });
    }

    // 3. Fetch fresh tips from API with epoch guard so stale language responses are discarded
    _isLoadingAiTips = true;
    try {
      final freshTips = await geminiService.generateTreatmentTips(
        treatments: treatments,
        pendingCount: pendingCount,
        takenCount: takenCount,
        adherenceRate: adherenceRate,
        isAnimalMode: isAnimalMode,
        caregiverModeType: caregiverModeType,
        profile: caregiverProfile,
        language: normalizedLang,
      );

      if (!mounted ||
          requestEpoch != _tipsRequestEpoch ||
          requestFingerprint != _lastTipsCacheKey) {
        return;
      }

      if (freshTips.isNotEmpty) {
        setState(() {
          _aiTips = freshTips;
          _lastTipsLangCode = normalizedLang;
        });
        // Save to persistent storage for 12 hours
        await prefService.saveCachedAiTips(
          fingerprint: requestFingerprint,
          tips: freshTips,
        );
      }
    } catch (e) {
      if (!kReleaseMode) debugPrint('Error or offline fetching AI tips: $e');
      if (mounted &&
          requestEpoch == _tipsRequestEpoch &&
          requestFingerprint == _lastTipsCacheKey &&
          _aiTips.isEmpty) {
        setState(() {
          _aiTips = fallbackTips;
          _lastTipsLangCode = normalizedLang;
        });
      }
    } finally {
      if (requestEpoch == _tipsRequestEpoch) {
        _isLoadingAiTips = false;
      }
    }
  }

  bool _esHoy(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  List<Map<String, dynamic>> _obtenerDosisDelDia(
    List<Tratamiento> todosLosTratamientos,
    DateTime date,
  ) {
    final List<Map<String, dynamic>> hoyDosis = [];
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59, 999);

    for (var tratamiento in todosLosTratamientos) {
      // 1. Recopilar todas las dosis explícitamente registradas en doseStatus para este día
      final List<DateTime> recordedTimes = [];
      tratamiento.doseStatus.forEach((key, status) {
        final parsedTime = DateTime.tryParse(key);
        if (parsedTime != null &&
            !parsedTime.isBefore(startOfDay) &&
            !parsedTime.isAfter(endOfDay)) {
          recordedTimes.add(parsedTime);
          hoyDosis.add({
            'tratamiento': tratamiento,
            'doseTime': parsedTime,
            'status': status,
          });
        }
      });

      recordedTimes.sort();

      // 2. Generar dosis programadas del día y agregar aquellas que no tienen registro asociado
      final dosisCalculadas = TratamientoService.generarDosisEnRango(
        tratamiento,
        startOfDay,
        endOfDay,
      );
      final intervaloMinutos =
          tratamiento.intervaloDosis.inMinutes > 0
              ? tratamiento.intervaloDosis.inMinutes
              : 240;
      final maxToleranceMinutes = (intervaloMinutos / 2).clamp(30.0, 180.0);

      int recIdx = 0;
      final int recLen = recordedTimes.length;

      for (var doseTime in dosisCalculadas) {
        while (recIdx < recLen &&
            doseTime.difference(recordedTimes[recIdx]).inMinutes >
                maxToleranceMinutes) {
          recIdx++;
        }

        bool isRecorded = false;
        int checkIdx = recIdx;
        while (checkIdx < recLen) {
          final diffMinutes =
              recordedTimes[checkIdx].difference(doseTime).inMinutes;
          if (diffMinutes.abs() <= maxToleranceMinutes) {
            isRecorded = true;
            break;
          }
          if (diffMinutes > maxToleranceMinutes) {
            break;
          }
          checkIdx++;
        }

        if (!isRecorded) {
          final key = doseTime.toIso8601String();
          final status = tratamiento.doseStatus[key] ?? DoseStatus.pendiente;
          hoyDosis.add({
            'tratamiento': tratamiento,
            'doseTime': doseTime,
            'status': status,
          });
        }
      }
    }

    hoyDosis.sort(
      (a, b) =>
          (a['doseTime'] as DateTime).compareTo(b['doseTime'] as DateTime),
    );
    return hoyDosis;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final authService = context.watch<AuthService>();
    final firestoreService = context.watch<FirestoreService>();
    final profile = context.watch<ProfileNotifier>();
    final preferenceNotifier = context.watch<PreferenceNotifier>();
    final caregiverNotifier = context.watch<CaregiverNotifier>();
    final isModern = preferenceNotifier.interfaceStyle == 'modern';
    final user = authService.currentUser;
    final isAnimal = preferenceNotifier.isAnimalMode;
    final isManagedMode = caregiverNotifier.isCaregiverModeActive || isAnimal;
    final activeProfile =
        isManagedMode
            ? caregiverNotifier.getEffectiveActiveProfile(
              isAnimalMode: isAnimal,
            )
            : null;
    final hasManagedBanner = isManagedMode && (caregiverNotifier.isGeneralMode || activeProfile != null);
    final l10n = AppLocalizations.of(context);

    if (user == null) {
      return Scaffold(
        body: Center(
          child: Text(
            l10n?.loginToViewPrescriptions ??
                'Inicia sesión para ver tus recetas.',
          ),
        ),
      );
    }

    final nameParts = profile.userName?.split(' ');
    final firstName = nameParts?.first ?? 'Usuario';

    // Formatear fecha seleccionada según idioma activo
    final langCode = Localizations.localeOf(context).languageCode;
    final datePattern = langCode == 'en' ? 'EEEE, MMMM d' : "EEEE, d 'de' MMMM";
    final localeString =
        langCode == 'en' ? 'en_US' : (langCode == 'pt' ? 'pt_BR' : 'es_ES');
    final rawDate = DateFormat(datePattern, localeString).format(_selectedDate);
    final formattedDate =
        rawDate.isNotEmpty
            ? (rawDate.substring(0, 1).toUpperCase() + rawDate.substring(1))
            : rawDate;

    final isHiddenEmpty = isManagedMode &&
        caregiverNotifier.isPersonalProfileHiddenWithNoProfiles(
          isAnimalMode: isAnimal,
        );
    if (isHiddenEmpty) {
      return EstadoVista(
        state: ViewState.empty,
        emptyMessage: isAnimal
            ? (l10n?.emptyHiddenPersonalAnimals ??
                'Tu perfil personal está oculto. Agrega una mascota para comenzar.')
            : (l10n?.emptyHiddenPersonalCaregiver ??
                'Tu perfil personal está oculto. Agrega un paciente o familiar para comenzar.'),
        child: const SizedBox.shrink(),
      );
    }

    final streamKey =
        '${user.uid}_${activeProfile?.id ?? 'personal'}_${isAnimal}_${caregiverNotifier.isGeneralMode}';
    if (_medicamentosStream == null || _lastStreamKey != streamKey) {
      _lastStreamKey = streamKey;
      _medicamentosStream = firestoreService.getMedicamentosStream(user.uid, activeProfile);
    }

    final content = StreamBuilder<List<Tratamiento>>(
        key: ValueKey(streamKey),
        initialData: firestoreService.getCachedMedicamentos(
          user.uid,
          activeProfile,
        ),
        stream: _medicamentosStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const EstadoVista(
              state: ViewState.loading,
              child: SizedBox.shrink(),
            );
          }
          if (snapshot.hasError) {
            if (!kReleaseMode) debugPrint("Error loading recetas stream: ${snapshot.error}");
            return EstadoVista(
              state: ViewState.error,
              errorMessage:
                  l10n?.errorLoadingPrescriptions ??
                  'Ocurrió un error al cargar las recetas.',
              onRetry: () async {
                firestoreService.clearMedicamentosCache(
                  user.uid,
                  activeProfile,
                );
                if (activeProfile != null &&
                    activeProfile.isExternalUser &&
                    activeProfile.linkedUid != null) {
                  await firestoreService.ensureCaregiverLink(
                    user.uid,
                    activeProfile.linkedUid!,
                  );
                }
                if (mounted) {
                  setState(() {
                    _lastStreamKey = null;
                  });
                }
              },
              child: const SizedBox.shrink(),
            );
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return EstadoVista(
              state: ViewState.empty,
              emptyMessage:
                  l10n?.noPrescriptionsYet ??
                  'Aún no has agregado ninguna receta. ¡Añade una para empezar!',
              child: const SizedBox.shrink(),
            );
          }

          final todosLosTratamientos = snapshot.data!;
          final hoyDosis = _obtenerDosisDelDia(
            todosLosTratamientos,
            _selectedDate,
          );

          // Calcular estadísticas del día seleccionado
          final tomadasHoy =
          hoyDosis.where((d) => d['status'] == DoseStatus.tomada).length;
          final pendientesHoy =
              hoyDosis
                  .where(
                    (d) =>
                        d['status'] == DoseStatus.pendiente ||
                        d['status'] == DoseStatus.notificada ||
                        d['status'] == DoseStatus.aplazada,
                  )
                  .length;

          final now = DateTime.now();
          final dosisPasadasHoy =
              hoyDosis
                  .where((d) => (d['doseTime'] as DateTime).isBefore(now))
                  .length;
          final divisorAdherencia =
              dosisPasadasHoy > tomadasHoy ? dosisPasadasHoy : tomadasHoy;
          final adherenciaHoy =
              divisorAdherencia > 0
                  ? (tomadasHoy / divisorAdherencia) * 100
                  : 0.0;

          // Date Pill widget (Clickable)
          Widget datePill = GestureDetector(
            onTap: () async {
              final DateTime? picked = await showDatePicker(
                context: context,
                initialDate: _selectedDate,
                firstDate: DateTime.now().subtract(const Duration(days: 365)),
                lastDate: DateTime.now().add(const Duration(days: 365)),
                locale: Localizations.localeOf(context),
                builder: (context, child) {
                  final isDark =
                      Theme.of(context).brightness == Brightness.dark;
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme:
                          isDark
                              ? ColorScheme.dark(
                                primary: AppTheme.primaryColor,
                                onPrimary: Colors.white,
                                surface: Theme.of(context).cardColor,
                                onSurface: AppTheme.primaryTextColor,
                              )
                              : ColorScheme.light(
                                primary: AppTheme.primaryColor,
                                onPrimary: Colors.white,
                                surface: Theme.of(context).cardColor,
                                onSurface: AppTheme.primaryTextColor,
                              ),
                      dialogTheme: DialogThemeData(
                        backgroundColor: Theme.of(context).cardColor,
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (picked != null && picked != _selectedDate) {
                setState(() {
                  _selectedDate = picked;
                });
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.surfaceColor,
                borderRadius: BorderRadius.circular(20),
                border:
                    (context.watch<PreferenceNotifier>().showCardBorder ||
                            context.watch<PreferenceNotifier>().highContrast)
                        ? Border.all(color: AppTheme.borderColor)
                        : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formattedDate,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryTextColor,
                    ),
                  ),
                  const SizedBox(width: 6),
                  AppIcon(
icon: HugeIcons.strokeRoundedCalendar04,
size: 14,
color: AppTheme.primaryColor,
),
                ],
              ),
            ),
          );

          // Filtrar estrictamente solo tratamientos activos (excluyendo historial médico y finalizados)
          final tratamientosActivos =
              todosLosTratamientos.where((t) => t.isActivo).toList();
          final tratamientosVigentes =
              tratamientosActivos.isNotEmpty
                  ? tratamientosActivos
                  : todosLosTratamientos.where((t) => !t.isFinalizado).toList();

          final isPremium = context.watch<SubscriptionNotifier>().isPremium;
          if (isPremium) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _fetchAiTipsIfNeeded(
                treatments: tratamientosVigentes,
                pendingCount: pendientesHoy,
                takenCount: tomadasHoy,
                adherenceRate: adherenciaHoy,
                isPremium: isPremium,
                isAnimalMode: isAnimal,
                caregiverModeType: caregiverNotifier.modeType,
                caregiverProfile: activeProfile,
                isCaregiverActive: caregiverNotifier.isCaregiverModeActive,
                languageCode: langCode,
              );
            });
          }

          final normalizedLang = _normalizeLangCode(langCode);
          final tipsMatchLanguage =
              _lastTipsLangCode == normalizedLang && _aiTips.isNotEmpty;
          final effectiveTips =
              tipsMatchLanguage
                  ? _aiTips
                  : context.read<GeminiService>().getFallbackTips(
                    treatments: tratamientosVigentes,
                    pendingCount: pendientesHoy,
                    takenCount: tomadasHoy,
                    adherenceRate: adherenciaHoy,
                    isAnimalMode: isAnimal,
                    caregiverModeType: caregiverNotifier.modeType,
                    profile: activeProfile,
                    language: normalizedLang,
                  );

          final Widget summaryCard = _RecetaSummaryCard(
            key: const PageStorageKey('receta_summary_card'),
            selectedDate: _selectedDate,
            pendientesHoy: pendientesHoy,
            tomadasHoy: tomadasHoy,
            adherenciaHoy: adherenciaHoy,
            isPremium: isPremium,
            effectiveTips: effectiveTips,
            l10n: l10n,
          );

          final double totalAppBarPadding = MediaQuery.paddingOf(context).top;
          final double rawStatusBarHeight =
              (totalAppBarPadding - kToolbarHeight).clamp(0.0, 60.0);
          final double topListPadding = isModern
              ? (hasManagedBanner
                  ? 16.0
                  : (totalAppBarPadding + 14.0))
              : 16.0;

          return ModernContentFade(
            height: rawStatusBarHeight > 0 ? (rawStatusBarHeight + 6.0) : 28.0,
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.only(
                    left: 20.0,
                    right: 20.0,
                    top: topListPadding,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header/Saludo Section
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n?.helloUser(firstName) ?? 'Hola, $firstName',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryTextColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _esHoy(_selectedDate)
                                  ? (l10n?.planForToday ??
                                      'Aquí está tu plan para hoy')
                                  : (l10n?.planForDay ??
                                      'Aquí está tu plan para este día'),
                              style: TextStyle(
                                fontSize: 15,
                                color: AppTheme.secondaryTextColor,
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Date Pill (Clickable) wrapped with Showcase
                            widget.dateKey != null
                                ? Showcase.withWidget(
                                  key: widget.dateKey!,
                                  height: 160,
                                  width: 320,
                                  disableDefaultTargetGestures: true,
                                  container: TutorialTooltip(
                                    icon: HugeIcons.strokeRoundedCalendar04,
                                    title:
                                        l10n?.tutorialStep4Title ??
                                        'Selector de Fechas',
                                    description:
                                        l10n?.tutorialStep4Desc ??
                                        'Navega en el tiempo: toca la fecha para planificar o registrar medicamentos de días anteriores o futuros.',
                                    stepNumber: 4,
                                    totalSteps: 11,
                                  ),
                                  targetShapeBorder: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  targetPadding: const EdgeInsets.all(4),
                                  child: datePill,
                                )
                                : datePill,
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Resumen de hoy Card wrapped with Showcase
                        widget.summaryKey != null
                            ? Showcase.withWidget(
                              key: widget.summaryKey!,
                              height: 160,
                              width: 320,
                              disableDefaultTargetGestures: true,
                              container: TutorialTooltip(
                                icon: HugeIcons.strokeRoundedChartNoAxesColumn,
                                title:
                                    l10n?.tutorialStep3Title ??
                                    'Resumen Diario',
                                description:
                                    l10n?.tutorialStep3Desc ??
                                    'Monitorea tu nivel de adherencia hoy y visualiza de un vistazo las dosis pendientes y tomadas del día.',
                                stepNumber: 3,
                                totalSteps: 11,
                              ),
                              targetShapeBorder: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              targetPadding: const EdgeInsets.all(4),
                              child: summaryCard,
                            )
                            : summaryCard,
                        const SizedBox(height: 32),

                        // Timeline Title
                        Text(
                          _esHoy(_selectedDate)
                              ? (l10n?.upcomingDoses ?? 'Próximas dosis')
                              : (l10n?.dosesOfTheDay ?? 'Dosis del día'),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Timeline List
                if (hoyDosis.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 20.0,
                        right: 20.0,
                        bottom: isModern
                            ? MediaQuery.paddingOf(context).bottom
                            : 16.0,
                      ),
                      child: Center(
                        child: EstadoVista(
                          state: ViewState.empty,
                          emptyMessage:
                              _esHoy(_selectedDate)
                                  ? (l10n?.noDosesToday ??
                                      'No tienes dosis programadas para hoy.')
                                  : (l10n?.noDosesDay ??
                                      'No tienes dosis programadas para este día.'),
                          child: const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: EdgeInsets.only(
                      left: 20.0,
                      right: 20.0,
                      top: 16.0,
                      bottom: isModern ? 100.0 : 16.0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        children: List.generate(hoyDosis.length, (index) {
                          final dose = hoyDosis[index];
                          final isFirst = index == 0;
                          final isLast = index == hoyDosis.length - 1;
                          return _buildTimelineRow(
                            dose,
                            isFirst,
                            isLast,
                            activeProfile,
                          );
                        }),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      );

    if (isModern) {
      return content;
    }

    return Scaffold(
      body: content,
      floatingActionButton: _buildFab(context),
    );
  }

  Widget _buildTimelineRow(
    Map<String, dynamic> dose,
    bool isFirst,
    bool isLast, [
    CaregiverProfile? activeProfile,
  ]) {
    final Tratamiento tratamiento = dose['tratamiento'];
    final DateTime doseTime = dose['doseTime'];
    final DoseStatus status = dose['status'];
    final timeStr = AppUtils.formatDoseTime(doseTime);

    final l10n = AppLocalizations.of(context);
    Color nodeColor = Colors.grey.shade300;
    Widget nodeWidget = Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(shape: BoxShape.circle, color: nodeColor),
    );
    final isPast = doseTime.isBefore(DateTime.now());

    if (status == DoseStatus.tomada) {
      nodeColor = AppTheme.successColor;
      nodeWidget = Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(shape: BoxShape.circle, color: nodeColor),
        child: const AppIcon(icon: HugeIcons.strokeRoundedTick02, color: Colors.white, size: 14),
      );
    } else if (status == DoseStatus.omitida) {
      nodeColor = AppTheme.errorColor;
      nodeWidget = Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(shape: BoxShape.circle, color: nodeColor),
        child: const AppIcon(icon: HugeIcons.strokeRoundedCancel01, color: Colors.white, size: 14),
      );
    } else if (status == DoseStatus.aplazada) {
      nodeColor = Colors.orange;
      nodeWidget = Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.orange,
        ),
        child: const AppIcon(
icon: HugeIcons.strokeRoundedClock02,
color: Colors.white,
size: 14,
),
      );
    } else if (status == DoseStatus.notificada ||
        (status == DoseStatus.pendiente && isPast)) {
      nodeColor = Colors.amber;
      nodeWidget = Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(shape: BoxShape.circle, color: nodeColor),
        child: const AppIcon(icon: HugeIcons.strokeRoundedNotification01, color: Colors.white, size: 14),
      );
    } else {
      nodeColor = const Color(0xFFC3C6D7);
      nodeWidget = Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: nodeColor, width: 2),
        ),
      );
    }

    final target = _activeHighlightTarget;
    final isHighlighted =
        target != null &&
        tratamiento.id == target.treatmentId &&
        doseTime.difference(target.doseTime).inMinutes.abs() <= 1;

    if (isHighlighted && !_highlightTriggered) {
      _highlightTriggered = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final ctx = _highlightedDoseKey.currentContext;
        if (ctx != null) {
          Scrollable.ensureVisible(
            ctx,
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutCubic,
            alignment: 0.45,
          );
        }
        if (MediaQuery.disableAnimationsOf(context)) {
          _activeHighlightTarget = null;
          _highlightTriggered = false;
          widget.onHighlightConsumed?.call();
          setState(() {});
        } else {
          _highlightController.forward(from: 0.0);
        }
      });
    }

    final Widget doseCard = ContainerTransformCard<void>(
                openBuilder:
                    (context, _) => DetalleRecetaPage(
                      tratamiento: tratamiento,
                      horaDosis: doseTime,
                      profile: activeProfile,
                    ),
                closedBuilder: (context, openContainer) {
                  final localizedPres = AppUtils.localizePresentation(
                    context,
                    tratamiento.presentacion,
                  );
                  final dosePresentationText =
                      tratamiento.dosisPorToma > 0
                          ? '${tratamiento.dosisPorToma} $localizedPres'
                          : localizedPres;
                  final localizedFreq =
                      tratamiento.intervaloDosis.inHours == 1
                          ? (l10n?.everyHourSingle ?? 'Cada hora')
                          : (l10n?.everyHours(
                                tratamiento.intervaloDosis.inHours,
                              ) ??
                              'Cada ${tratamiento.intervaloDosis.inHours} horas');

                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Main Card Content (Opens Detail Screen)
                        Expanded(
                          child: InkWell(
                            onTap: openContainer,
                            borderRadius: const BorderRadius.horizontal(
                              left: Radius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 16,
                                right: 4,
                                top: 22,
                                bottom: 22,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Left Column: Time & Frequency
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        timeStr,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: AppUtils.getDoseStatusColor(
                                            status,
                                            isPast: isPast,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          AppIcon(
icon: HugeIcons.strokeRoundedClock01,
size: 13,
color: AppTheme.secondaryTextColor,
),
                                          const SizedBox(width: 4),
                                          Text(
                                            localizedFreq,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color:
                                                  AppTheme.secondaryTextColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  // Subtle Vertical Divider
                                  Container(
                                    height: 42,
                                    width: 1,
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    color: AppTheme.secondaryTextColor
                                        .withValues(alpha: 0.18),
                                  ),

                                  // Right Column: Medication Name & Presentation
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          tratamiento.nombreMedicamento,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                            color: AppTheme.primaryTextColor,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            MedicationPresentationIcon(
                                              presentation:
                                                  tratamiento.presentacion,
                                              size: 13,
                                              color:
                                                  AppTheme.secondaryTextColor,
                                            ),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                dosePresentationText,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color:
                                                      AppTheme
                                                          .secondaryTextColor,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Entire Right Strip (Opens Dose Options Dialog)
                        InkWell(
                          onTap:
                              () => showDoseOptionsSheet(
                                context,
                                tratamiento: tratamiento,
                                doseTime: doseTime,
                                status: status,
                                profile: activeProfile,
                              ),
                          borderRadius: const BorderRadius.horizontal(
                            right: Radius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 6.0,
                              right: 14.0,
                            ),
                            child: Center(
                              child: AppIcon(
icon: HugeIcons.strokeRoundedMoreVertical,
color: AppTheme.secondaryTextColor,
),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );

    final Color highlightColor =
        activeProfile != null
            ? Color(
              int.parse(
                activeProfile.colorHex.replaceFirst('#', 'FF'),
                radix: 16,
              ),
            )
            : AppTheme.primaryColor;

    final Widget renderedCard =
        isHighlighted
            ? RepaintBoundary(
              child: AnimatedBuilder(
                animation: _highlightIntensity,
                child: doseCard,
                builder: (context, child) {
                  final intensity = _highlightIntensity.value;
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow:
                          intensity > 0.01
                              ? [
                                BoxShadow(
                                  color: highlightColor.withValues(
                                    alpha: 0.35 * intensity,
                                  ),
                                  blurRadius: 16 * intensity,
                                  spreadRadius: 1 * intensity,
                                ),
                              ]
                              : null,
                    ),
                    child: Stack(
                      children: [
                        child!,
                        Positioned.fill(
                          child: IgnorePointer(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: highlightColor.withValues(
                                  alpha: 0.14 * intensity,
                                ),
                                border: Border.all(
                                  color: highlightColor.withValues(
                                    alpha: 0.85 * intensity,
                                  ),
                                  width: 2.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            )
            : doseCard;

    return IntrinsicHeight(
      key: isHighlighted ? _highlightedDoseKey : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline indicator (Left)
          SizedBox(
            width: 24,
            child: Column(
              children: [
                if (isFirst)
                  const SizedBox(height: 22)
                else
                  Container(
                    width: 2,
                    height: 22,
                    color: const Color(0xFFC3C6D7).withValues(alpha: 0.4),
                  ),
                nodeWidget,
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: const Color(0xFFC3C6D7).withValues(alpha: 0.4),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),

          // Dose Card (Right)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: renderedCard,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFab(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final fab = FloatingActionButton(
      onPressed: () async {
        final canProceed = await SubscriptionGuard.canAddTreatment(context);
        if (!canProceed || !context.mounted) return;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AgregarRecetaPage()),
        );
      },
      tooltip: l10n?.tutorialStep5Title ?? 'Agregar Medicamento',
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: AppTheme.primaryColor,
      heroTag: 'uniqueTag1',
      child: const AppIcon(icon: HugeIcons.strokeRoundedAdd01, color: Colors.white, size: 28),
    );

    if (widget.fabKey != null) {
      return Showcase.withWidget(
        key: widget.fabKey!,
        height: 160,
        width: 320,
        disableDefaultTargetGestures: true,
        container: TutorialTooltip(
          icon: HugeIcons.strokeRoundedAddCircle,
          title: l10n?.tutorialStep5Title ?? 'Agregar Receta o Tratamiento',
          description:
              l10n?.tutorialStep5Desc ??
              'Toca el botón + para registrar nuevos medicamentos, definir frecuencias de tomas y configurar recordatorios automáticos.',
          stepNumber: 5,
          totalSteps: 11,
        ),
        targetShapeBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        targetPadding: const EdgeInsets.all(4),
        child: fab,
      );
    }
    return fab;
  }
}

typedef _RecetaSummaryCard = RecetaSummaryCard;
