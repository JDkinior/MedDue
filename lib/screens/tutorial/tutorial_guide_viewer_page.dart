import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/screens/tutorial/tutorial_models.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/theme/app_theme.dart';

/// Visor interactivo deslizable para cada módulo de tutorial de MedDue.
class TutorialGuideViewerPage extends StatefulWidget {
  final TutorialModule module;
  final VoidCallback? onPrimaryAction;
  final String? primaryActionLabelOverride;

  const TutorialGuideViewerPage({
    super.key,
    required this.module,
    this.onPrimaryAction,
    this.primaryActionLabelOverride,
  });

  @override
  State<TutorialGuideViewerPage> createState() =>
      _TutorialGuideViewerPageState();
}

class _TutorialGuideViewerPageState extends State<TutorialGuideViewerPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _markedCompleted = false;

  int get _totalPages => widget.module.slides.length;
  bool get _isLastPage => _currentPage >= _totalPages - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _markCompletedIfNeeded() async {
    if (_markedCompleted) return;
    _markedCompleted = true;
    final userId = context.read<AuthService>().currentUser?.uid;
    if (userId != null && userId.isNotEmpty) {
      await PreferenceService().markTutorialModuleCompleted(
        userId,
        widget.module.id.name,
      );
    }
  }

  void _goToPage(int index) {
    if (index < 0 || index >= _totalPages) return;
    HapticFeedback.selectionClick();
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _finish() async {
    HapticFeedback.lightImpact();
    await _markCompletedIfNeeded();
    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> _handlePrimaryAction() async {
    HapticFeedback.lightImpact();
    await _markCompletedIfNeeded();
    if (!mounted) return;
    final action = widget.onPrimaryAction;
    if (action != null) {
      action();
    } else {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor =
        isDark ? const Color(0xFF0A0E17) : const Color(0xFFF8FAFC);
    final activeSlide = widget.module.slides[_currentPage];
    final accent = activeSlide.accentColor;

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // Halo radial suave que acompaña el color del paso actual
          Positioned(
            top: -120,
            left: -40,
            right: -40,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              height: 300,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 0.9,
                  colors: [
                    accent.withValues(alpha: isDark ? 0.22 : 0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Top bar: cerrar, puntos de progreso, saltar
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context, _markedCompleted),
                        tooltip: AppLocalizations.of(context)?.tutorialGuideCloseTooltip ?? 'Cerrar guía',
                        icon: AppIcon(
                          icon: HugeIcons.strokeRoundedCancel01,
                          size: 22,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF0F172A),
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_totalPages, (index) {
                            final isActive = index == _currentPage;
                            final isDone = index < _currentPage;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeOutCubic,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 3),
                              width: isActive ? 22 : 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: isActive
                                    ? accent
                                    : accent.withValues(
                                        alpha: isDone ? 0.45 : 0.20,
                                      ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            );
                          }),
                        ),
                      ),
                      TextButton(
                        onPressed: _finish,
                        child: Text(
                          AppLocalizations.of(context)?.tutorialSkip ?? 'Saltar',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? const Color(0xFF94A3B8)
                                : const Color(0xFF64748B),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Contenido deslizable
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    physics: const ClampingScrollPhysics(),
                    itemCount: _totalPages,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                      if (index == _totalPages - 1) {
                        _markCompletedIfNeeded();
                      }
                    },
                    itemBuilder: (context, index) {
                      final slide = widget.module.slides[index];
                      return SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                        child: _TutorialSlideView(
                          slide: slide,
                          isDark: isDark,
                        ),
                      );
                    },
                  ),
                ),

                // Barra inferior fija
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (_isLastPage && widget.onPrimaryAction != null) ...[
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: AppTheme.largeButtonsOf(context) ? 56 : 48,
                          ),
                          child: ElevatedButton.icon(
                            onPressed: _handlePrimaryAction,
                            icon: const AppIcon(
                              icon: HugeIcons.strokeRoundedArrowRight01,
                              size: 18,
                              color: Colors.white,
                            ),
                            label: Text(
                              widget.primaryActionLabelOverride ??
                                  widget.module.primaryActionLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accent,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (_currentPage > 0)
                            Flexible(
                              child: TextButton.icon(
                                onPressed: () => _goToPage(_currentPage - 1),
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 10,
                                  ),
                                ),
                                icon: AppIcon(
                                  icon: HugeIcons.strokeRoundedArrowLeft01,
                                  size: 16,
                                  color: AppTheme.of(context).secondaryTextColor,
                                ),
                                label: Text(
                                  AppLocalizations.of(context)?.tutorialGuidePrevious ?? 'Anterior',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.of(context).secondaryTextColor,
                                  ),
                                ),
                              ),
                            )
                          else
                            const SizedBox(width: 8),
                          const SizedBox(width: 8),
                          Flexible(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: AppTheme.largeButtonsOf(context) ? 54 : 46,
                              ),
                              child: ElevatedButton.icon(
                                onPressed: _isLastPage
                                    ? _finish
                                    : () => _goToPage(_currentPage + 1),
                                icon: AppIcon(
                                  icon: _isLastPage
                                      ? HugeIcons.strokeRoundedTick02
                                      : HugeIcons.strokeRoundedArrowRight01,
                                  size: 16,
                                  color: _isLastPage &&
                                          widget.onPrimaryAction != null
                                      ? AppTheme.of(context).primaryTextColor
                                      : Colors.white,
                                ),
                                label: Text(
                                  _isLastPage
                                      ? (AppLocalizations.of(context)?.tutorialGuideGotIt ?? '¡Entendido!')
                                      : (AppLocalizations.of(context)?.commonNext ?? 'Siguiente'),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: _isLastPage &&
                                            widget.onPrimaryAction != null
                                        ? AppTheme.of(context).primaryTextColor
                                        : Colors.white,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _isLastPage &&
                                          widget.onPrimaryAction != null
                                      ? AppTheme.of(context).surfaceColor
                                      : accent,
                                  foregroundColor: _isLastPage &&
                                          widget.onPrimaryAction != null
                                      ? AppTheme.of(context).primaryTextColor
                                      : Colors.white,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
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
        ],
      ),
    );
  }
}

class _TutorialSlideView extends StatelessWidget {
  final TutorialSlide slide;
  final bool isDark;

  const _TutorialSlideView({
    required this.slide,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final titleColor = palette.primaryTextColor;
    final bodyColor = palette.secondaryTextColor;
    final cardBg = palette.cardColor;
    final cardBorder = palette.borderColor.withValues(
      alpha: palette.highContrast ? 1.0 : (isDark ? 0.8 : 0.65),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Ilustración visual nativa
        _TutorialIllustrationCard(
          type: slide.illustration,
          accentColor: slide.accentColor,
          isDark: isDark,
        ),
        const SizedBox(height: 22),

        // Categoría pill
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: slide.accentColor.withValues(alpha: isDark ? 0.22 : 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              slide.category.toUpperCase(),
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.0,
                color: slide.accentColor,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),

        // Título
        Text(
          slide.title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
            height: 1.18,
            color: titleColor,
          ),
        ),
        const SizedBox(height: 10),

        // Descripción
        Text(
          slide.description,
          style: TextStyle(
            fontSize: 14,
            height: 1.48,
            color: bodyColor,
          ),
        ),
        const SizedBox(height: 18),

        // Puntos clave
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(18),
            border: (AppTheme.of(context).showCardBorder ||
                    AppTheme.of(context).highContrast)
                ? Border.all(color: cardBorder)
                : null,
          ),
          child: Column(
            children: slide.bullets.map((bullet) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 2),
                      width: 20,
                      height: 20,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: slide.accentColor
                            .withValues(alpha: isDark ? 0.22 : 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: AppIcon(
                        icon: HugeIcons.strokeRoundedTick02,
                        size: 12,
                        color: slide.accentColor,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        bullet,
                        style: TextStyle(
                          fontSize: 13.2,
                          height: 1.38,
                          color: isDark
                              ? const Color(0xFFE2E8F0)
                              : const Color(0xFF334155),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _TutorialIllustrationCard extends StatelessWidget {
  final TutorialIllustrationType type;
  final Color accentColor;
  final bool isDark;

  const _TutorialIllustrationCard({
    required this.type,
    required this.accentColor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isDark ? const Color(0xFF131A2A) : Colors.white;
    final border = accentColor.withValues(alpha: isDark ? 0.30 : 0.18);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accentColor.withValues(alpha: isDark ? 0.20 : 0.10),
            bg,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: (AppTheme.of(context).showCardBorder ||
                AppTheme.of(context).highContrast)
            ? Border.all(color: border)
            : null,
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: isDark ? 0.16 : 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final titleColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final subColor =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final innerBg = isDark ? const Color(0xFF1E293B) : Colors.white;

    switch (type) {
      case TutorialIllustrationType.coreRecipes:
        return Column(
          children: [
            _miniDoseRow(
              innerBg: innerBg,
              titleColor: titleColor,
              subColor: subColor,
              time: '08:00 a.m.',
              name: l10n?.tutorialIllusCoreLosartan ?? 'Losartán 50 mg',
              status: l10n?.doseStatusTaken ?? 'Tomada',
              statusColor: const Color(0xFF059669),
            ),
            const SizedBox(height: 8),
            _miniDoseRow(
              innerBg: innerBg,
              titleColor: titleColor,
              subColor: subColor,
              time: '02:00 p.m.',
              name: l10n?.tutorialIllusCoreVitaminD ?? 'Vitamina D3',
              status: l10n?.doseStatusPending ?? 'Pendiente',
              statusColor: accentColor,
            ),
          ],
        );

      case TutorialIllustrationType.coreCalendar:
        final isEn = l10n?.localeName.startsWith('en') ?? false;
        final isPt = l10n?.localeName.startsWith('pt') ?? false;
        final days = isEn
            ? ['M', 'T', 'W', 'T', 'F', 'S', 'S']
            : (isPt
                ? ['S', 'T', 'Q', 'Q', 'S', 'S', 'D']
                : ['L', 'M', 'X', 'J', 'V', 'S', 'D']);
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: days.asMap().entries.map((e) {
                final selected = e.key == 4;
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: selected ? accentColor : innerBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(
                          e.value,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: selected ? Colors.white : subColor,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${22 + e.key}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: selected ? Colors.white : titleColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            _miniBadgeRow(
              innerBg: innerBg,
              icon: HugeIcons.strokeRoundedCalendar01,
              text: l10n?.tutorialIllusCoreCalendarSync ??
                  'Vista semanal y mensual sincronizada',
              color: accentColor,
              titleColor: titleColor,
            ),
          ],
        );

      case TutorialIllustrationType.coreProgress:
        return Row(
          children: [
            Container(
              width: 72,
              height: 72,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF059669), width: 7),
              ),
              child: Text(
                '92%',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: titleColor,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n?.tutorialIllusCoreOptimalAdh ?? 'Adherencia óptima',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n?.tutorialIllusCoreStreak ??
                        'Racha de 14 días sin olvidar tus tomas.',
                    style: TextStyle(fontSize: 12, color: subColor),
                  ),
                ],
              ),
            ),
          ],
        );

      case TutorialIllustrationType.coreMidi:
        return _miniBadgeRow(
          innerBg: innerBg,
          icon: HugeIcons.strokeRoundedRobot01,
          text: l10n?.tutorialIllusCoreMidiQ ??
              '“¿Puedo tomar este medicamento con el desayuno?”',
          color: accentColor,
          titleColor: titleColor,
        );

      case TutorialIllustrationType.caregiverSelector:
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: innerBg,
                borderRadius: BorderRadius.circular(20),
                border: (AppTheme.of(context).showCardBorder ||
                        AppTheme.of(context).highContrast)
                    ? Border.all(color: accentColor.withValues(alpha: 0.35))
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(
                    icon: HugeIcons.strokeRoundedUserCircle,
                    size: 18,
                    color: accentColor,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      l10n?.tutorialIllusCaregiverGrandpa ?? 'Abuelo Carlos',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: titleColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  AppIcon(
                    icon: HugeIcons.strokeRoundedArrowRight01,
                    size: 14,
                    color: subColor,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              alignment: WrapAlignment.center,
              children: [
                _chip(
                  l10n?.tutorialIllusCaregiverMyProfile ?? 'Mi Perfil',
                  accentColor,
                  innerBg,
                  titleColor,
                  false,
                ),
                _chip(
                  l10n?.tutorialIllusCaregiverAll ?? 'Todos',
                  accentColor,
                  innerBg,
                  titleColor,
                  false,
                ),
                _chip(
                  l10n?.tutorialIllusCaregiverShortName ?? 'Abuelo',
                  accentColor,
                  innerBg,
                  titleColor,
                  true,
                ),
              ],
            ),
          ],
        );

      case TutorialIllustrationType.caregiverProfiles:
        return Column(
          children: [
            _miniBadgeRow(
              innerBg: innerBg,
              icon: HugeIcons.strokeRoundedUserGroup,
              text: l10n?.tutorialIllusCaregiverLinked ??
                  'Abuelo Carlos · Familiar vinculado',
              color: accentColor,
              titleColor: titleColor,
            ),
            const SizedBox(height: 8),
            _miniBadgeRow(
              innerBg: innerBg,
              icon: HugeIcons.strokeRoundedQrCode,
              text: l10n?.tutorialIllusCaregiverLiveQr ??
                  'Vinculado en vivo por QR o enlace',
              color: const Color(0xFF0D9488),
              titleColor: titleColor,
            ),
          ],
        );

      case TutorialIllustrationType.caregiverMissedAlert:
      case TutorialIllustrationType.animalMissedAlert:
        final msg = type == TutorialIllustrationType.animalMissedAlert
            ? (l10n?.tutorialIllusAnimalAlert ?? '⚠️ Dosis pendiente para Michi')
            : (l10n?.tutorialIllusCaregiverAlert ??
                '⚠️ Abuelo Carlos aún no marcó su dosis');
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: innerBg,
            borderRadius: BorderRadius.circular(16),
            border: (AppTheme.of(context).showCardBorder ||
                    AppTheme.of(context).highContrast)
                ? Border.all(
                    color: const Color(0xFFD97706).withValues(alpha: 0.45),
                  )
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                msg,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n?.tutorialIllusAlertDelay ??
                    'Pasaron 5 min. Puedes marcarla o avisarle.',
                style: TextStyle(fontSize: 11.5, color: subColor),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _chip(l10n?.tutorialIllusActionTake ?? 'Tomar', const Color(0xFF059669), innerBg, titleColor, true),
                  _chip(l10n?.tutorialIllusActionSkip ?? 'Omitir', const Color(0xFFEF4444), innerBg, titleColor, false),
                  _chip(l10n?.tutorialIllusActionSnooze ?? 'Aplazar', const Color(0xFFD97706), innerBg, titleColor, false),
                ],
              ),
            ],
          ),
        );

      case TutorialIllustrationType.caregiverPersonalToggle:
        return _miniBadgeRow(
          innerBg: innerBg,
          icon: HugeIcons.strokeRoundedUserCircle,
          text: l10n?.tutorialIllusHideMyProfile ??
              'Ocultar "Mi Perfil": Desactivado (tus recetas siguen visibles)',
          color: accentColor,
          titleColor: titleColor,
        );

      case TutorialIllustrationType.animalProfile:
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: innerBg,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: accentColor.withValues(alpha: 0.16),
                child: AppIcon(
                  icon: HugeIcons.strokeRoundedPawPrint,
                  color: accentColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n?.tutorialIllusAnimalCardTitle ?? 'Michi · Felino',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n?.tutorialIllusAnimalCardSub ??
                          '4.2 kg · Box 3 · Chip activo',
                      style: TextStyle(fontSize: 12, color: subColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );

      case TutorialIllustrationType.animalSwitchPersonal:
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            _chip(l10n?.tutorialIllusFamilyChip ?? 'Familia', const Color(0xFF7C3AED), innerBg, titleColor, false),
            _chip(l10n?.tutorialIllusPetsChip ?? 'Mascotas', accentColor, innerBg, titleColor, true),
            _chip(l10n?.tutorialIllusCaregiverMyProfile ?? 'Mi Perfil', const Color(0xFF2563EB), innerBg, titleColor, false),
          ],
        );

      case TutorialIllustrationType.animalTeamSync:
        return _miniBadgeRow(
          innerBg: innerBg,
          icon: HugeIcons.strokeRoundedUserGroup,
          text: l10n?.tutorialIllusVetTeamSync ??
              'Equipo Veterinario sincronizado en tiempo real',
          color: accentColor,
          titleColor: titleColor,
        );

      case TutorialIllustrationType.proUnlimitedWidgets:
        return Column(
          children: [
            _miniBadgeRow(
              innerBg: innerBg,
              icon: HugeIcons.strokeRoundedCrown,
              text: l10n?.tutorialIllusProUnlimited ??
                  'Recetas y perfiles ilimitados',
              color: accentColor,
              titleColor: titleColor,
            ),
            const SizedBox(height: 8),
            _miniBadgeRow(
              innerBg: innerBg,
              icon: HugeIcons.strokeRoundedTick02,
              text: l10n?.tutorialIllusProWidgets ??
                  'Widgets interactivos en inicio',
              color: const Color(0xFF059669),
              titleColor: titleColor,
            ),
          ],
        );

      case TutorialIllustrationType.proMidiVoice:
        return _miniBadgeRow(
          innerBg: innerBg,
          icon: HugeIcons.strokeRoundedSparkles,
          text: l10n?.tutorialIllusProMidiVoice ??
              'Asistente Midi IA con voz en tiempo real',
          color: accentColor,
          titleColor: titleColor,
        );

      case TutorialIllustrationType.proPdfReports:
        return _miniBadgeRow(
          innerBg: innerBg,
          icon: HugeIcons.strokeRoundedFile02,
          text: l10n?.tutorialIllusProPdfReady ??
              'Informe clínico de adherencia listo en PDF',
          color: accentColor,
          titleColor: titleColor,
        );

      case TutorialIllustrationType.proQrShare:
        return Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: innerBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: AppIcon(
                icon: HugeIcons.strokeRoundedQrCode,
                size: 32,
                color: accentColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n?.tutorialIllusProShareTitle ??
                        'Comparte por QR o enlace',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    l10n?.tutorialIllusProShareSub ??
                        'Hasta 5 familiares o 50 miembros de equipo.',
                    style: TextStyle(fontSize: 11.8, color: subColor),
                  ),
                ],
              ),
            ),
          ],
        );
    }
  }

  Widget _miniDoseRow({
    required Color innerBg,
    required Color titleColor,
    required Color subColor,
    required String time,
    required String name,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: innerBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Text(
            time,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: statusColor,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: titleColor,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniBadgeRow({
    required Color innerBg,
    required AppIconData icon,
    required String text,
    required Color color,
    required Color titleColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: innerBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: AppIcon(icon: icon, size: 18, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: titleColor,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(
    String label,
    Color color,
    Color innerBg,
    Color titleColor,
    bool selected,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: selected ? color : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: selected ? Colors.white : color,
        ),
      ),
    );
  }
}
