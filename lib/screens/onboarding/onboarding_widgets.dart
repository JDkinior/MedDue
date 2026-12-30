import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/theme/app_theme.dart';

/// Envoltura táctil con escala sutil en pointer-down (`0.975`) y háptico opcional.
/// Sigue la filosofía de respuesta inmediata (120ms `Curves.easeOut`).
class TactilePressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool enableHaptic;
  final double pressedScale;
  final BorderRadius? borderRadius;

  const TactilePressable({
    super.key,
    required this.child,
    this.onTap,
    this.enableHaptic = true,
    this.pressedScale = 0.975,
    this.borderRadius,
  });

  @override
  State<TactilePressable> createState() => _TactilePressableState();
}

class _TactilePressableState extends State<TactilePressable> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (_isPressed == value || !mounted) return;
    setState(() => _isPressed = value);
  }

  void _handleTap() {
    if (widget.onTap == null) return;
    if (widget.enableHaptic) {
      HapticFeedback.selectionClick();
    }
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    Widget content = widget.child;
    if (!disableAnimations) {
      content = AnimatedScale(
        scale: (enabled && _isPressed) ? widget.pressedScale : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: content,
      );
    }

    return Semantics(
      button: enabled,
      enabled: enabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => _setPressed(true) : null,
        onTapUp: enabled ? (_) => _setPressed(false) : null,
        onTapCancel: enabled ? () => _setPressed(false) : null,
        onTap: enabled ? _handleTap : null,
        child: content,
      ),
    );
  }
}

/// Entrada escalonada (staggered) respetando `disableAnimations` y sin `scale(0)`.
/// Usa `opacity: 0 -> 1`, `translateY` suave y `scale: 0.97 -> 1.0`.
class FadeSlideEntrance extends StatefulWidget {
  final Widget child;
  final int delayMs;
  final Duration duration;

  const FadeSlideEntrance({
    super.key,
    required this.child,
    this.delayMs = 0,
    this.duration = const Duration(milliseconds: 240),
  });

  @override
  State<FadeSlideEntrance> createState() => _FadeSlideEntranceState();
}

class _FadeSlideEntranceState extends State<FadeSlideEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _scaleAnimation = Tween<double>(
      begin: 0.97,
      end: 1.0,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    if (widget.delayMs > 0) {
      Future.delayed(Duration(milliseconds: widget.delayMs), () {
        if (mounted) _controller.forward();
      });
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion) {
      return RepaintBoundary(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: widget.child,
        ),
      );
    }

    return RepaintBoundary(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// Cabecera consistente por paso con título con tracking óptico negativo y
/// subtítulo claro.
class OnboardingStepHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color accentColor;
  final TextAlign textAlign;
  final bool onDarkBackground;

  const OnboardingStepHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    this.textAlign = TextAlign.center,
    this.onDarkBackground = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final align = textAlign == TextAlign.center
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    final titleColor = onDarkBackground
        ? (isDark ? const Color(0xFFF8FAFC) : Colors.white)
        : AppTheme.primaryTextColor;
    final subtitleColor = onDarkBackground
        ? (isDark
            ? const Color(0xFFE2E8F0).withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.86))
        : AppTheme.secondaryTextColor;

    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          title,
          textAlign: textAlign,
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            height: 1.15,
            color: titleColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          textAlign: textAlign,
          style: TextStyle(
            fontSize: 14,
            height: 1.4,
            color: subtitleColor,
          ),
        ),
      ],
    );
  }
}

/// Barra superior moderna con botón circular atrás/cerrar y puntos animados
/// centrados (interactivos cuando `allowStepJump` es true).
class OnboardingProgressHeader extends StatelessWidget {
  final int currentIndex;
  final int totalSteps;
  final Color accentColor;
  final bool showBackButton;
  final bool showCloseButton;
  final bool allowStepJump;
  final bool isBusy;
  final bool onDarkBackground;
  final VoidCallback? onBack;
  final VoidCallback? onClose;
  final ValueChanged<int>? onStepSelected;

  const OnboardingProgressHeader({
    super.key,
    required this.currentIndex,
    required this.totalSteps,
    required this.accentColor,
    required this.showBackButton,
    required this.showCloseButton,
    required this.allowStepJump,
    this.isBusy = false,
    this.onDarkBackground = true,
    this.onBack,
    this.onClose,
    this.onStepSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final buttonBg = onDarkBackground
        ? (isDark
            ? Colors.black.withValues(alpha: 0.24)
            : Colors.white.withValues(alpha: 0.16))
        : (isDark
            ? Colors.white.withValues(alpha: 0.08)
            : Colors.black.withValues(alpha: 0.045));
    final iconColor = onDarkBackground
        ? (isDark ? const Color(0xFFF8FAFC) : Colors.white)
        : AppTheme.primaryTextColor;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Row(
        children: [
          if (showBackButton)
            _HeaderIconButton(
              icon: HugeIcons.strokeRoundedArrowLeft01,
              tooltip: AppLocalizations.of(context)?.onbPrevStepTooltip ?? 'Paso anterior',
              backgroundColor: buttonBg,
              iconColor: iconColor,
              onPressed: isBusy ? null : onBack,
            )
          else if (showCloseButton)
            _HeaderIconButton(
              icon: HugeIcons.strokeRoundedCancel01,
              tooltip: AppLocalizations.of(context)?.onbCloseTooltip ?? 'Cerrar asistente',
              backgroundColor: buttonBg,
              iconColor: iconColor,
              onPressed: isBusy ? null : onClose,
            )
          else
            const SizedBox(width: 44, height: 44),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(totalSteps, (index) {
                final isCurrent = index == currentIndex;
                final isDone = index < currentIndex;
                final dotColor = onDarkBackground
                    ? (isCurrent
                        ? Colors.white
                        : (isDone
                            ? Colors.white.withValues(alpha: 0.62)
                            : Colors.white.withValues(alpha: 0.28)))
                    : (isCurrent
                        ? accentColor
                        : (isDone
                            ? accentColor.withValues(alpha: 0.42)
                            : accentColor.withValues(
                                alpha: isDark ? 0.22 : 0.16,
                              )));
                final dot = AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  width: isCurrent ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: dotColor,
                    borderRadius: BorderRadius.circular(99),
                  ),
                );

                return (allowStepJump && onStepSelected != null && !isBusy)
                    ? GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onStepSelected!(index);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 14,
                          ),
                          child: dot,
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 14,
                        ),
                        child: dot,
                      );
              }),
            ),
          ),
          const SizedBox(width: 12),
          const SizedBox(width: 44, height: 44),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final AppIconData icon;
  final String tooltip;
  final Color backgroundColor;
  final Color iconColor;
  final VoidCallback? onPressed;

  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.backgroundColor,
    required this.iconColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: TactilePressable(
        onTap: onPressed,
        pressedScale: 0.92,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
          ),
          child: AppIcon(
            icon: icon,
            size: 20,
            color: iconColor,
          ),
        ),
      ),
    );
  }
}

/// Tarjeta de selección táctil con sombra por capas, badges opcionales (`PRO`,
/// `"Recomendado"`) y un `footerWidget` desplegable con `AnimatedSize`.
class OnboardingOptionCard extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final AppIconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final bool isPro;
  final String? badgeText;
  final Widget? footerWidget;
  final bool compact;
  final bool onBlueCanvas;

  const OnboardingOptionCard({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    this.isPro = false,
    this.badgeText,
    this.footerWidget,
    this.compact = false,
    this.onBlueCanvas = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color baseSurface = onBlueCanvas
        ? (isDark
            ? const Color(0xFF0F172A).withValues(alpha: 0.92)
            : Colors.white.withValues(alpha: 0.96))
        : Theme.of(context).cardColor;
    final Color cardBg = isSelected
        ? Color.alphaBlend(
            color.withValues(alpha: isDark ? 0.18 : 0.08),
            onBlueCanvas
                ? (isDark ? const Color(0xFF0F172A) : Colors.white)
                : Theme.of(context).cardColor,
          )
        : baseSurface;
    final borderColor = isSelected
        ? color
        : (onBlueCanvas
            ? (isDark
                ? Colors.white.withValues(alpha: 0.10)
                : Colors.white.withValues(alpha: 0.65))
            : (isDark
                ? Colors.white.withValues(alpha: 0.08)
                : AppTheme.borderColor.withValues(alpha: 0.95)));
    final titleColor = onBlueCanvas
        ? (isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0B1C30))
        : AppTheme.primaryTextColor;
    final subtitleColor = onBlueCanvas
        ? (isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569))
        : AppTheme.secondaryTextColor;

    return TactilePressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.all(compact ? 14 : 16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: borderColor,
            width: isSelected ? 2.0 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: onBlueCanvas
                  ? const Color(0xFF001E5A)
                      .withValues(alpha: isDark ? 0.36 : 0.22)
                  : (isSelected
                      ? color.withValues(alpha: isDark ? 0.22 : 0.14)
                      : Colors.black.withValues(alpha: isDark ? 0.20 : 0.03)),
              blurRadius: isSelected ? 18 : 12,
              offset: Offset(0, isSelected ? 7 : 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  width: compact ? 42 : 46,
                  height: compact ? 42 : 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: color.withValues(
                      alpha: isSelected ? (isDark ? 0.28 : 0.18) : 0.12,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: AppIcon(
                    icon: icon,
                    color: color,
                    size: compact ? 21 : 23,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: compact ? 14 : 14.5,
                              fontWeight: FontWeight.w700,
                              color: titleColor,
                              letterSpacing: -0.2,
                            ),
                          ),
                          if (isPro)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF2563EB),
                                    Color(0xFF7C3AED),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: const Text(
                                'PRO',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            )
                          else if (badgeText != null && badgeText!.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: color.withValues(
                                  alpha: isDark ? 0.22 : 0.12,
                                ),
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                badgeText!,
                                style: TextStyle(
                                  color: color,
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: subtitleColor,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? color : Colors.transparent,
                    border: Border.all(
                      color: isSelected
                          ? color
                          : const Color(0xFF94A3B8),
                      width: 2,
                    ),
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    transitionBuilder: (child, anim) => ScaleTransition(
                      scale: Tween<double>(begin: 0.65, end: 1.0).animate(
                        CurvedAnimation(parent: anim, curve: Curves.easeOut),
                      ),
                      child: FadeTransition(opacity: anim, child: child),
                    ),
                    child: isSelected
                        ? const AppIcon(
                            key: ValueKey('checked'),
                            icon: HugeIcons.strokeRoundedTick02,
                            color: Colors.white,
                            size: 14,
                          )
                        : const SizedBox.shrink(key: ValueKey('unchecked')),
                  ),
                ),
              ],
            ),
            if (footerWidget != null)
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: isSelected
                    ? AnimatedOpacity(
                        opacity: 1,
                        duration: const Duration(milliseconds: 200),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: footerWidget!,
                        ),
                      )
                    : const SizedBox(width: double.infinity, height: 0),
              ),
          ],
        ),
      ),
    );
  }
}

/// Pantalla mostrada en la vista previa vertical simplificada de MedDue.
enum OnboardingPreviewScreen { recipes, calendar, adherence, reminders }

/// Vista previa vertical simplificada pero fiel al diseño real de MedDue.
/// Muestra una de las pantallas principales según [screen]:
/// - [OnboardingPreviewScreen.recipes]: Recetas (estilo Moderna/Clásica/Accesible).
/// - [OnboardingPreviewScreen.calendar]: Calendario (Semanal/Quincenal/Mensual).
/// - [OnboardingPreviewScreen.adherence]: Adherencia/Progreso (Claro/Oscuro/Sistema).
/// - [OnboardingPreviewScreen.reminders]: Alarmas y notificaciones (Alarma/Activo/Informativo).
class LiveInterfacePreviewCard extends StatelessWidget {
  final OnboardingPreviewScreen screen;
  final String themeMode; // 'light' | 'dark' | 'system'
  final String interfaceStyle; // 'modern' | 'classic' | 'simplified'
  final String calendarFormat; // 'weekly' | 'biweekly' | 'monthly'
  final Color accentColor;
  final String? userName;
  final DoseReminderMode reminderMode;
  final int snoozeDuration;
  final bool hideMedicineNameOnLockScreen;

  const LiveInterfacePreviewCard({
    super.key,
    required this.screen,
    required this.themeMode,
    required this.interfaceStyle,
    required this.calendarFormat,
    required this.accentColor,
    this.userName,
    this.reminderMode = DoseReminderMode.alarm,
    this.snoozeDuration = 10,
    this.hideMedicineNameOnLockScreen = false,
  });

  bool _resolveDark(BuildContext context) {
    if (themeMode == 'dark') return true;
    if (themeMode == 'light') return false;
    return Theme.of(context).brightness == Brightness.dark;
  }

  String get _firstName {
    final trimmed = (userName ?? '').trim();
    if (trimmed.isEmpty) return 'Jorge';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  int get _calendarRows {
    switch (calendarFormat) {
      case 'biweekly':
        return 2;
      case 'monthly':
        return 4;
      default:
        return 1;
    }
  }

  int get _activeNavIndex {
    switch (screen) {
      case OnboardingPreviewScreen.recipes:
        return 0;
      case OnboardingPreviewScreen.calendar:
        return 1;
      case OnboardingPreviewScreen.adherence:
      case OnboardingPreviewScreen.reminders:
        return 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final previewDark = _resolveDark(context);
    final isSimplified = interfaceStyle == 'simplified';
    final isModern = interfaceStyle == 'modern';
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final bgColor = previewDark
        ? (isSimplified ? const Color(0xFF000000) : const Color(0xFF111318))
        : (isSimplified ? const Color(0xFFFFFFFF) : const Color(0xFFF6F8FF));
    final cardColor = previewDark
        ? (isSimplified ? const Color(0xFF1A1D24) : const Color(0xFF1E222D))
        : Colors.white;
    final textColor =
        previewDark ? const Color(0xFFF1F5F9) : const Color(0xFF0B1C30);
    final mutedColor =
        previewDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final borderColor = previewDark
        ? (isSimplified
            ? Colors.white.withValues(alpha: 0.42)
            : Colors.white.withValues(alpha: 0.08))
        : (isSimplified
            ? Colors.black.withValues(alpha: 0.30)
            : Colors.black.withValues(alpha: 0.06));

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 186),
        child: AspectRatio(
          aspectRatio: 0.54,
          child: AnimatedContainer(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.28),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: MediaQuery(
                // Mantiene las proporciones gráficas del mini-teléfono incluso con fuentes grandes del sistema
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.noScaling,
                ),
                child: AnimatedSwitcher(
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 220),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeOutCubic,
                  child: screen == OnboardingPreviewScreen.reminders
                      ? KeyedSubtree(
                          key: const ValueKey('reminders_frame'),
                          child: _buildRemindersPreviewFrame(
                            l10n: l10n,
                            previewDark: previewDark,
                            disableAnimations: disableAnimations,
                          ),
                        )
                      : KeyedSubtree(
                          key: const ValueKey('app_frame'),
                          child: Column(
                            children: [
                              // Cámara frontal circular (punch-hole)
                          Padding(
                            padding: const EdgeInsets.only(top: 6, bottom: 2),
                            child: Container(
                              width: 7.5,
                              height: 7.5,
                              decoration: BoxDecoration(
                                color: previewDark
                                    ? const Color(0xFF2A3040)
                                    : const Color(0xFF0F172A),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),

                          // AppBar fiel de MedDue
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          _MiniMenuIcon(color: textColor.withValues(alpha: 0.8)),
                          Expanded(
                            child: Text(
                              'MedDue',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: textColor,
                                letterSpacing: -0.2,
                              ),
                            ),
                          ),
                          Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  accentColor.withValues(alpha: 0.85),
                                  accentColor,
                                ],
                              ),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 2,
                                    height: 2,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 2),
                                  Container(
                                    width: 2,
                                    height: 2,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Cuerpo de la pantalla + barra inferior superpuesta (Moderna / Clásica / Accesible)
                    Expanded(
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(
                                10,
                                2,
                                10,
                                isModern ? 34 : 30,
                              ),
                              child: AnimatedSwitcher(
                                duration: disableAnimations
                                    ? Duration.zero
                                    : const Duration(milliseconds: 220),
                                child: KeyedSubtree(
                                  key: ValueKey(
                                    '${screen.name}_${interfaceStyle}_${calendarFormat}_$previewDark',
                                  ),
                                  child: _buildScreenBody(
                                    l10n: l10n,
                                    previewDark: previewDark,
                                    isModern: isModern,
                                    isSimplified: isSimplified,
                                    cardColor: cardColor,
                                    textColor: textColor,
                                    mutedColor: mutedColor,
                                    borderColor: borderColor,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Barra inferior fiel (Moderna cápsula + '+', Clásica/Accesible acoplada + FAB arriba)
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: _MiniMedDueBottomBar(
                              isModern: isModern,
                              isSimplified: isSimplified,
                              previewDark: previewDark,
                              activeIndex: _activeNavIndex,
                              accentColor: accentColor,
                              cardColor: cardColor,
                              mutedColor: mutedColor,
                              borderColor: borderColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScreenBody({
    required AppLocalizations? l10n,
    required bool previewDark,
    required bool isModern,
    required bool isSimplified,
    required Color cardColor,
    required Color textColor,
    required Color mutedColor,
    required Color borderColor,
  }) {
    switch (screen) {
      case OnboardingPreviewScreen.recipes:
        return _buildRecipesScreen(
          l10n: l10n,
          previewDark: previewDark,
          isSimplified: isSimplified,
          cardColor: cardColor,
          textColor: textColor,
          mutedColor: mutedColor,
          borderColor: borderColor,
        );
      case OnboardingPreviewScreen.calendar:
        return _buildCalendarScreen(
          l10n: l10n,
          previewDark: previewDark,
          isSimplified: isSimplified,
          cardColor: cardColor,
          textColor: textColor,
          mutedColor: mutedColor,
          borderColor: borderColor,
        );
      case OnboardingPreviewScreen.adherence:
      case OnboardingPreviewScreen.reminders:
        return _buildAdherenceScreen(
          l10n: l10n,
          previewDark: previewDark,
          isSimplified: isSimplified,
          cardColor: cardColor,
          textColor: textColor,
          mutedColor: mutedColor,
          borderColor: borderColor,
        );
    }
  }

  // --- 4. MODO DE RECORDATORIO (ALARMA / ACTIVO / INFORMATIVO) ---
  Widget _buildRemindersPreviewFrame({
    required AppLocalizations? l10n,
    required bool previewDark,
    required bool disableAnimations,
  }) {
    final isAlarm = reminderMode == DoseReminderMode.alarm;
    final medicineTitle = hideMedicineNameOnLockScreen
        ? (l10n?.onbMockHiddenTitle ?? 'Medicamento programado')
        : 'Ivermectina';
    final medicineDetail = hideMedicineNameOnLockScreen
        ? (l10n?.onbMockHiddenSub ?? 'Oculto por privacidad')
        : (l10n?.onbMockMedDetail ?? '1 tableta • Hora de tu toma');

    final BoxDecoration bgDecoration;
    if (isAlarm) {
      bgDecoration = const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.3),
          radius: 1.1,
          colors: [
            Color(0xFF132042),
            Color(0xFF090D16),
            Color(0xFF05070B),
          ],
        ),
      );
    } else {
      bgDecoration = BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: previewDark
              ? const [Color(0xFF0F172A), Color(0xFF1E293B)]
              : const [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
        ),
      );
    }

    return AnimatedContainer(
      duration:
          disableAnimations ? Duration.zero : const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      width: double.infinity,
      height: double.infinity,
      decoration: bgDecoration,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 2),
            child: Container(
              width: 7.5,
              height: 7.5,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.45),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
              child: KeyedSubtree(
                key: ValueKey(
                  '${reminderMode.name}_${snoozeDuration}_$hideMedicineNameOnLockScreen',
                ),
                child: isAlarm
                    ? _buildAlarmRingingPreview(
                        l10n: l10n,
                        title: medicineTitle,
                        detail: medicineDetail,
                      )
                    : _buildLockScreenNotificationPreview(
                        l10n: l10n,
                        isInteractive: reminderMode == DoseReminderMode.active,
                        title: medicineTitle,
                        detail: medicineDetail,
                        previewDark: previewDark,
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlarmRingingPreview({
    required AppLocalizations? l10n,
    required String title,
    required String detail,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
      child: Column(
        children: [
          const SizedBox(height: 6),
          Text(
            l10n?.onbMockAlarmBanner ?? 'ALARMA DE MEDICAMENTO',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 5.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: const Color(0xFF93C5FD).withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '08:00',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.8,
              height: 1.0,
            ),
          ),
          const Spacer(),
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF2563EB).withValues(alpha: 0.18),
            ),
            child: Center(
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF2563EB), Color(0xFF004AC6)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2563EB).withValues(alpha: 0.45),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const AppIcon(
                  icon: HugeIcons.strokeRoundedAlarmClockCheck,
                  size: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            detail,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 6.5,
              color: const Color(0xFFCBD5E1).withValues(alpha: 0.85),
            ),
          ),
          const Spacer(),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF10B981),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF10B981).withValues(alpha: 0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Text(
              l10n?.onbMockTakeDose ?? 'Tomar Dosis',
              style: const TextStyle(
                fontSize: 8.5,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 6.5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    l10n?.onbMockSnoozeBtn(snoozeDuration) ??
                        'Aplazar ${snoozeDuration}m',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 6.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 6.5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    l10n?.tutorialIllusActionSkip ?? 'Omitir',
                    style: TextStyle(
                      fontSize: 6.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white.withValues(alpha: 0.78),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLockScreenNotificationPreview({
    required AppLocalizations? l10n,
    required bool isInteractive,
    required String title,
    required String detail,
    required bool previewDark,
  }) {
    final cardBg = previewDark
        ? const Color(0xFF1E293B).withValues(alpha: 0.92)
        : Colors.white.withValues(alpha: 0.95);
    final cardTitleColor =
        previewDark ? const Color(0xFFF1F5F9) : const Color(0xFF0B1C30);
    final cardSubtitleColor =
        previewDark ? const Color(0xFF94A3B8) : const Color(0xFF475569);

    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 18, 10, 12),
      child: Column(
        children: [
          Text(
            l10n?.onbMockSampleDateShort ?? 'Jue, 22 de octubre',
            style: TextStyle(
              fontSize: 7.2,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            '08:00',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -1.0,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8.5),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(13),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.20),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 15,
                      height: 15,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(4.5),
                      ),
                      child: AppIcon(
                        icon: isInteractive
                            ? HugeIcons.strokeRoundedNotification01
                            : HugeIcons.strokeRoundedInformationCircle,
                        size: 9,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        'MedDue',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 6.5,
                          fontWeight: FontWeight.w700,
                          color: cardSubtitleColor,
                        ),
                      ),
                    ),
                    Text(
                      l10n?.onbMockNow ?? 'ahora',
                      style: TextStyle(
                        fontSize: 5.5,
                        color: cardSubtitleColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 8.2,
                    fontWeight: FontWeight.w800,
                    color: cardTitleColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  detail,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 6.4,
                    color: cardSubtitleColor,
                    height: 1.25,
                  ),
                ),
                if (isInteractive) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981)
                                .withValues(alpha: previewDark ? 0.25 : 0.14),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            l10n?.tutorialIllusActionTake ?? 'Tomar',
                            style: const TextStyle(
                              fontSize: 5.6,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF10B981),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: accentColor.withValues(
                              alpha: previewDark ? 0.26 : 0.12,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '+${snoozeDuration}m',
                            style: TextStyle(
                              fontSize: 5.6,
                              fontWeight: FontWeight.w800,
                              color: accentColor,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: cardSubtitleColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            l10n?.tutorialIllusActionSkip ?? 'Omitir',
                            style: TextStyle(
                              fontSize: 5.6,
                              fontWeight: FontWeight.w700,
                              color: cardSubtitleColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const Spacer(),
          Container(
            width: 36,
            height: 2.5,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        ],
      ),
    );
  }

  // --- 1. RECETAS PAGE ---
  Widget _buildRecipesScreen({
    required AppLocalizations? l10n,
    required bool previewDark,
    required bool isSimplified,
    required Color cardColor,
    required Color textColor,
    required Color mutedColor,
    required Color borderColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n?.onbProfileGreeting(_firstName) ?? 'Hola, $_firstName',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: isSimplified ? 13 : 12,
            fontWeight: FontWeight.w800,
            color: textColor,
            letterSpacing: -0.3,
          ),
        ),
        Text(
          l10n?.onbMockPlanToday ?? 'Aquí está tu plan para este día',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: isSimplified ? 7.2 : 6.5,
            color: mutedColor,
          ),
        ),
        const SizedBox(height: 5),

        // Pill de fecha
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: previewDark ? 0.22 : 0.08),
            borderRadius: BorderRadius.circular(99),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n?.onbMockSampleDate ?? 'Jueves, 22 de oct',
                style: TextStyle(
                  fontSize: 6.2,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
              const SizedBox(width: 3),
              AppIcon(
                icon: HugeIcons.strokeRoundedCalendar04,
                size: 6,
                color: accentColor,
              ),
            ],
          ),
        ),
        const SizedBox(height: 7),

        // Tarjeta azul "Resumen del día"
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(9, 7, 9, 6),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                accentColor,
                accentColor.withValues(alpha: 0.80),
              ],
            ),
            borderRadius: BorderRadius.circular(11),
            boxShadow: [
              BoxShadow(
                color: accentColor.withValues(alpha: 0.25),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n?.onbMockDaySummary ?? 'Resumen del día',
                style: const TextStyle(
                  fontSize: 6.8,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: _MiniStatColumn(
                        value: '4',
                        label: l10n?.onbMockStatPend ?? 'PEND.',
                      ),
                    ),
                  ),
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: _MiniStatColumn(
                        value: '2',
                        label: l10n?.onbMockStatTaken ?? 'TOMADAS',
                      ),
                    ),
                  ),
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: _MiniStatColumn(
                        value: '33%',
                        label: l10n?.onbMockStatAdh ?? 'ADHER.',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _MiniWhiteDot(active: false),
                  const SizedBox(width: 3),
                  _MiniWhiteDot(active: true),
                  const SizedBox(width: 3),
                  _MiniWhiteDot(active: false),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        Text(
          l10n?.onbMockDosesOfDay ?? 'Dosis del día',
          style: TextStyle(
            fontSize: isSimplified ? 9 : 8,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
        const SizedBox(height: 5),

        // Timeline de dosis
        Expanded(
          child: Column(
            children: [
              _MiniTimelineDoseRow(
                dotColor: const Color(0xFF10B981),
                dotIcon: HugeIcons.strokeRoundedTick02,
                time: '12:17 a.m.',
                name: 'Ivermectina',
                detail: l10n?.onbMockDoseDetail1 ?? 'Cada 8h • 1 Emulsión',
                cardColor: cardColor,
                textColor: textColor,
                mutedColor: mutedColor,
                borderColor: borderColor,
                isSimplified: isSimplified,
              ),
              SizedBox(height: isSimplified ? 7 : 5),
              _MiniTimelineDoseRow(
                dotColor: const Color(0xFF10B981),
                dotIcon: HugeIcons.strokeRoundedTick02,
                time: '05:47 a.m.',
                name: 'Acetaminofén',
                detail: l10n?.onbMockDoseDetail2 ?? 'Cada 8h • 1 Sobre',
                cardColor: cardColor,
                textColor: textColor,
                mutedColor: mutedColor,
                borderColor: borderColor,
                isSimplified: isSimplified,
              ),
              if (!isSimplified) ...[
                const SizedBox(height: 5),
                _MiniTimelineDoseRow(
                  dotColor: const Color(0xFFF59E0B),
                  dotIcon: HugeIcons.strokeRoundedNotification01,
                  time: '08:16 a.m.',
                  name: 'Ivermectina',
                  detail: l10n?.onbMockDoseDetail1 ?? 'Cada 8h • 1 Emulsión',
                  cardColor: cardColor,
                  textColor: textColor,
                  mutedColor: mutedColor,
                  borderColor: borderColor,
                  isSimplified: false,
                  showLineBelow: false,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  // --- 2. CALENDARIO PAGE ---
  Widget _buildCalendarScreen({
    required AppLocalizations? l10n,
    required bool previewDark,
    required bool isSimplified,
    required Color cardColor,
    required Color textColor,
    required Color mutedColor,
    required Color borderColor,
  }) {
    final rows = _calendarRows;
    final isEn = l10n?.localeName.startsWith('en') ?? false;
    final isPt = l10n?.localeName.startsWith('pt') ?? false;
    final dayLabels = isEn
        ? ['S', 'M', 'T', 'W', 'T', 'F', 'S']
        : (isPt
            ? ['D', 'S', 'T', 'Q', 'Q', 'S', 'S']
            : ['D', 'L', 'M', 'M', 'J', 'V', 'S']);
    final dayTints = <Color>[
      const Color(0xFF10B981),
      const Color(0xFFEF4444),
      const Color(0xFFEF4444),
      const Color(0xFFEF4444),
      const Color(0xFFF59E0B),
      accentColor,
      const Color(0xFF10B981),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tarjeta de calendario
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(7, 6, 7, 5),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSimplified ? borderColor : Colors.transparent,
              width: 0.9,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: previewDark ? 0.24 : 0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppIcon(
                    icon: HugeIcons.strokeRoundedArrowLeft01,
                    size: 8,
                    color: mutedColor,
                  ),
                  Flexible(
                    child: Text(
                      l10n?.onbMockSampleMonth ?? 'octubre de 2026',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 7.2,
                        fontWeight: FontWeight.w800,
                        color: textColor,
                      ),
                    ),
                  ),
                  AppIcon(
                    icon: HugeIcons.strokeRoundedArrowRight01,
                    size: 8,
                    color: mutedColor,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: dayLabels
                    .map(
                      (d) => Text(
                        d,
                        style: TextStyle(
                          fontSize: 5.5,
                          fontWeight: FontWeight.w600,
                          color: mutedColor,
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 3),
              ...List.generate(rows, (r) {
                return Padding(
                  padding: EdgeInsets.only(top: r == 0 ? 0 : 3),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(7, (c) {
                      final isToday = r == 0 && c == 5;
                      final tint = dayTints[(c + r * 2) % dayTints.length];
                      final dayNum = 18 + (r * 7 + c);
                      return Container(
                        width: 15,
                        height: 15,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isToday
                              ? accentColor
                              : tint.withValues(
                                  alpha: previewDark ? 0.24 : 0.16,
                                ),
                          borderRadius: BorderRadius.circular(4.5),
                        ),
                        child: Text(
                          '${dayNum > 31 ? dayNum - 31 : dayNum}',
                          style: TextStyle(
                            fontSize: 5.6,
                            fontWeight: FontWeight.w700,
                            color: isToday ? Colors.white : tint,
                          ),
                        ),
                      );
                    }),
                  ),
                );
              }),
              const SizedBox(height: 4),
              Container(
                width: 18,
                height: 2,
                decoration: BoxDecoration(
                  color: mutedColor.withValues(alpha: 0.30),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),

        // Resumen del día con barra de progreso
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(6.5),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: isSimplified ? borderColor : Colors.transparent,
              width: 0.8,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      l10n?.onbMockDaySummary ?? 'Resumen del día',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 6.2,
                        fontWeight: FontWeight.w800,
                        color: textColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      l10n?.onbMockDoseProgress ?? '3 de 5 dosis',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 5.6,
                        color: mutedColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: SizedBox(
                  height: 3.5,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Container(color: mutedColor.withValues(alpha: 0.16)),
                      FractionallySizedBox(
                        widthFactor: 0.60,
                        child: Container(color: accentColor),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),

        Text(
          l10n?.onbMockMedsOfDay ?? 'Medicamentos del día',
          style: TextStyle(
            fontSize: 7.4,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
        const SizedBox(height: 4),

        Expanded(
          child: Column(
            children: [
              _MiniTimelineDoseRow(
                dotColor: const Color(0xFF10B981),
                dotIcon: HugeIcons.strokeRoundedTick02,
                time: '12:17 a.m.',
                name: 'Ivermectina',
                detail: l10n?.onbMockDoseDetail1 ?? 'Cada 8h • 1 Emulsión',
                cardColor: cardColor,
                textColor: textColor,
                mutedColor: mutedColor,
                borderColor: borderColor,
                isSimplified: isSimplified,
              ),
              if (rows <= 2) ...[
                const SizedBox(height: 5),
                _MiniTimelineDoseRow(
                  dotColor: const Color(0xFFEF4444),
                  dotIcon: HugeIcons.strokeRoundedCancel01,
                  time: '02:47 a.m.',
                  name: 'Acetaminofén',
                  detail: l10n?.onbMockDoseDetail2 ?? 'Cada 8h • 1 Sobre',
                  cardColor: cardColor,
                  textColor: textColor,
                  mutedColor: mutedColor,
                  borderColor: borderColor,
                  isSimplified: isSimplified,
                  showLineBelow: false,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  // --- 3. ADHERENCIA / PROGRESO PAGE ---
  Widget _buildAdherenceScreen({
    required AppLocalizations? l10n,
    required bool previewDark,
    required bool isSimplified,
    required Color cardColor,
    required Color textColor,
    required Color mutedColor,
    required Color borderColor,
  }) {
    final allLabel = l10n?.onbMockIntAll ?? 'Todo';
    final intervals = [
      l10n?.onbMockIntWeek ?? 'Sem',
      l10n?.onbMockIntMonth ?? 'Mes',
      l10n?.onbMockIntYear ?? 'Año',
      allLabel,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Selector de intervalo en píldora
        Container(
          padding: const EdgeInsets.all(2.5),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(
              color: isSimplified ? borderColor : Colors.transparent,
              width: 0.8,
            ),
          ),
          child: Row(
            children: intervals.map((label) {
              final active = label == allLabel;
              return Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: active ? accentColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 5.8,
                      fontWeight: FontWeight.w700,
                      color: active ? Colors.white : mutedColor,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 6),

        // Tarjeta "Tu desempeño general" con anillo multi-segmento
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(7.5),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSimplified ? borderColor : Colors.transparent,
              width: 0.8,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n?.onbMockOverallPerf ?? 'Tu desempeño general',
                style: TextStyle(
                  fontSize: 7.1,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  SizedBox(
                    width: 48,
                    height: 48,
                    child: CustomPaint(
                      painter: _MiniMultiSegmentRingPainter(
                        trackColor: mutedColor.withValues(alpha: 0.14),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '63%',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                color: textColor,
                              ),
                            ),
                            Text(
                              l10n?.onbMockStatAdh ?? 'Adher.',
                              style: TextStyle(
                                fontSize: 4.8,
                                color: mutedColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n?.onbMockDoseRatio ?? '211 / 337 dosis',
                          style: TextStyle(
                            fontSize: 7.2,
                            fontWeight: FontWeight.w800,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n?.onbMockOnTimeDesc ?? 'Dosis tomadas a tiempo',
                          style: TextStyle(
                            fontSize: 5.2,
                            color: mutedColor,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(
                              alpha: previewDark ? 0.24 : 0.10,
                            ),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            l10n?.onbMockClinicalGoal ?? 'Meta clínica: 80%',
                            style: TextStyle(
                              fontSize: 5.1,
                              fontWeight: FontWeight.w700,
                              color: accentColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),

        // Cuadrícula 2x2 compacta (fiel a ProgresoPage)
        Row(
          children: [
            Expanded(
              child: _MiniMetricTile(
                title: l10n?.reportsTakenDoses ?? 'Tomadas',
                value: '211',
                caption: l10n?.onbMockCapTaken ?? '63% a tiempo',
                color: const Color(0xFF10B981),
                icon: HugeIcons.strokeRoundedCheckmarkCircle01,
                previewDark: previewDark,
                cardColor: cardColor,
                textColor: textColor,
                borderColor: borderColor,
                isSimplified: isSimplified,
              ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: _MiniMetricTile(
                title: l10n?.reportsSkippedDoses ?? 'Omitidas',
                value: '111',
                caption: l10n?.onbMockCapMissed ?? '33% sin tomar',
                color: const Color(0xFFEF4444),
                icon: HugeIcons.strokeRoundedCancel01,
                previewDark: previewDark,
                cardColor: cardColor,
                textColor: textColor,
                borderColor: borderColor,
                isSimplified: isSimplified,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Expanded(
              child: _MiniMetricTile(
                title: l10n?.reportsSnoozedDoses ?? 'Aplazadas',
                value: '2',
                caption: l10n?.onbMockCapSnoozed ?? 'Pospuestas',
                color: const Color(0xFFF59E0B),
                icon: HugeIcons.strokeRoundedAlarmClock,
                previewDark: previewDark,
                cardColor: cardColor,
                textColor: textColor,
                borderColor: borderColor,
                isSimplified: isSimplified,
              ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: _MiniMetricTile(
                title: l10n?.reportsNotifiedDoses ?? 'Notificadas',
                value: '13',
                caption: l10n?.onbMockCapNotified ?? 'Por confirmar',
                color: const Color(0xFFEAB308),
                icon: HugeIcons.strokeRoundedNotification01,
                previewDark: previewDark,
                cardColor: cardColor,
                textColor: textColor,
                borderColor: borderColor,
                isSimplified: isSimplified,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),

        // 3ra fila fiel: Racha (izquierda) + Olvidos matutinos (derecha)
        Flexible(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4.5),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        cardColor,
                        const Color(0xFFF97316).withValues(
                          alpha: previewDark ? 0.16 : 0.09,
                        ),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(10),
                    border: isSimplified
                        ? Border.all(color: borderColor, width: 0.8)
                        : null,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: previewDark ? 0.20 : 0.03,
                        ),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 14,
                        height: 14,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF97316)
                              .withValues(alpha: previewDark ? 0.24 : 0.14),
                          borderRadius: BorderRadius.circular(4.5),
                        ),
                        child: const AppIcon(
                          icon: HugeIcons.strokeRoundedSparkles,
                          size: 8,
                          color: Color(0xFFF97316),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n?.onbMockZeroDays ?? '0 días',
                            style: TextStyle(
                              fontSize: 7.5,
                              fontWeight: FontWeight.w800,
                              color: textColor,
                            ),
                          ),
                          Text(
                            l10n?.onbMockNoStreak ?? 'Sin racha',
                            style: TextStyle(
                              fontSize: 4.5,
                              color: mutedColor,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: List.generate(
                          6,
                          (_) => Expanded(
                            child: Container(
                              height: 2,
                              margin: const EdgeInsets.only(right: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF97316)
                                    .withValues(alpha: 0.28),
                                borderRadius: BorderRadius.circular(99),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                flex: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4.5),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        cardColor,
                        const Color(0xFFEF4444).withValues(
                          alpha: previewDark ? 0.14 : 0.08,
                        ),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(10),
                    border: isSimplified
                        ? Border.all(color: borderColor, width: 0.8)
                        : null,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: previewDark ? 0.20 : 0.03,
                        ),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 14,
                            height: 14,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444).withValues(
                                alpha: previewDark ? 0.24 : 0.14,
                              ),
                              borderRadius: BorderRadius.circular(4.5),
                            ),
                            child: const AppIcon(
                              icon: HugeIcons.strokeRoundedInformationCircle,
                              size: 8,
                              color: Color(0xFFEF4444),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              l10n?.onbMockMorningMiss ?? 'Olvidos matutinos',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 5.5,
                                fontWeight: FontWeight.w800,
                                color: textColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FractionallySizedBox(
                            widthFactor: 0.92,
                            child: Container(
                              height: 2.5,
                              decoration: BoxDecoration(
                                color: mutedColor.withValues(alpha: 0.30),
                                borderRadius: BorderRadius.circular(99),
                              ),
                            ),
                          ),
                          const SizedBox(height: 2.5),
                          FractionallySizedBox(
                            widthFactor: 0.68,
                            child: Container(
                              height: 2.5,
                              decoration: BoxDecoration(
                                color: mutedColor.withValues(alpha: 0.22),
                                borderRadius: BorderRadius.circular(99),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        l10n?.onbMockViewAnalysis ?? 'Ver análisis →',
                        style: const TextStyle(
                          fontSize: 4.6,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MiniMenuIcon extends StatelessWidget {
  final Color color;
  const _MiniMenuIcon({required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(width: 10, height: 1.4, color: color),
        const SizedBox(height: 2),
        Container(width: 10, height: 1.4, color: color),
        const SizedBox(height: 2),
        Container(width: 7, height: 1.4, color: color),
      ],
    );
  }
}

class _MiniStatColumn extends StatelessWidget {
  final String value;
  final String label;
  const _MiniStatColumn({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 4.5,
            fontWeight: FontWeight.w600,
            color: Colors.white.withValues(alpha: 0.78),
          ),
        ),
      ],
    );
  }
}

class _MiniWhiteDot extends StatelessWidget {
  final bool active;
  const _MiniWhiteDot({required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: active ? 7 : 3,
      height: 2.5,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: active ? 1.0 : 0.45),
        borderRadius: BorderRadius.circular(99),
      ),
    );
  }
}

class _MiniTimelineDoseRow extends StatelessWidget {
  final Color dotColor;
  final AppIconData dotIcon;
  final String time;
  final String name;
  final String detail;
  final Color cardColor;
  final Color textColor;
  final Color mutedColor;
  final Color borderColor;
  final bool isSimplified;
  final bool showLineBelow;

  const _MiniTimelineDoseRow({
    required this.dotColor,
    required this.dotIcon,
    required this.time,
    required this.name,
    required this.detail,
    required this.cardColor,
    required this.textColor,
    required this.mutedColor,
    required this.borderColor,
    required this.isSimplified,
    this.showLineBelow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 11,
              height: 11,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
              child: AppIcon(
                icon: dotIcon,
                size: 6.5,
                color: Colors.white,
              ),
            ),
            if (showLineBelow)
              Container(
                width: 1,
                height: isSimplified ? 22 : 16,
                color: mutedColor.withValues(alpha: 0.25),
              ),
          ],
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 7,
              vertical: isSimplified ? 8 : 6,
            ),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(isSimplified ? 10 : 9),
              border: Border.all(
                color: isSimplified ? borderColor : Colors.transparent,
                width: isSimplified ? 1.0 : 0.6,
              ),
            ),
            child: Row(
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        time,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: isSimplified ? 7.0 : 6.2,
                          fontWeight: FontWeight.w800,
                          color: dotColor,
                        ),
                      ),
                      Text(
                        '8h',
                        style: TextStyle(
                          fontSize: 4.8,
                          color: mutedColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 0.8,
                  height: 14,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  color: mutedColor.withValues(alpha: 0.18),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: isSimplified ? 7.2 : 6.4,
                          fontWeight: FontWeight.w800,
                          color: textColor,
                        ),
                      ),
                      Text(
                        detail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 4.8,
                          color: mutedColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MiniMetricTile extends StatelessWidget {
  final String title;
  final String value;
  final String caption;
  final Color color;
  final AppIconData icon;
  final bool previewDark;
  final Color cardColor;
  final Color textColor;
  final Color borderColor;
  final bool isSimplified;

  const _MiniMetricTile({
    required this.title,
    required this.value,
    required this.caption,
    required this.color,
    required this.icon,
    required this.previewDark,
    required this.cardColor,
    required this.textColor,
    required this.borderColor,
    required this.isSimplified,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(7, 5, 7, 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            cardColor,
            color.withValues(alpha: previewDark ? 0.16 : 0.09),
          ],
        ),
        borderRadius: BorderRadius.circular(10),
        border: isSimplified ? Border.all(color: borderColor, width: 0.8) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: previewDark ? 0.20 : 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 5.5,
                    fontWeight: FontWeight.w700,
                    color: textColor.withValues(alpha: 0.82),
                  ),
                ),
              ),
              Container(
                width: 14,
                height: 14,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: previewDark ? 0.24 : 0.15),
                  borderRadius: BorderRadius.circular(4.5),
                ),
                child: AppIcon(icon: icon, size: 8, color: color),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
              color: textColor,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 1.5),
          Text(
            caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 4.8,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniMedDueBottomBar extends StatelessWidget {
  final bool isModern;
  final bool isSimplified;
  final bool previewDark;
  final int activeIndex;
  final Color accentColor;
  final Color cardColor;
  final Color mutedColor;
  final Color borderColor;

  const _MiniMedDueBottomBar({
    required this.isModern,
    required this.isSimplified,
    required this.previewDark,
    required this.activeIndex,
    required this.accentColor,
    required this.cardColor,
    required this.mutedColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final navItems = [
      (HugeIcons.strokeRoundedPill, l10n?.onbMockNavRx ?? 'Receta'),
      (HugeIcons.strokeRoundedCalendar04, l10n?.onbMockNavCal ?? 'Cal.'),
      (HugeIcons.strokeRoundedPieChart01, l10n?.onbMockNavProg ?? 'Prog.'),
    ];

    if (isModern) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 24,
                decoration: BoxDecoration(
                  color: cardColor.withValues(alpha: previewDark ? 0.96 : 0.98),
                  borderRadius: BorderRadius.circular(99),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.14),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(navItems.length, (i) {
                    final active = i == activeIndex;
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppIcon(
                          icon: navItems[i].$1,
                          size: 8.5,
                          color: active ? accentColor : mutedColor,
                        ),
                        Text(
                          navItems[i].$2,
                          style: TextStyle(
                            fontSize: 4.5,
                            fontWeight:
                                active ? FontWeight.w800 : FontWeight.w600,
                            color: active ? accentColor : mutedColor,
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(width: 5),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: accentColor.withValues(alpha: 0.35),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const AppIcon(
                icon: HugeIcons.strokeRoundedAdd01,
                size: 12,
                color: Colors.white,
              ),
            ),
          ],
        ),
      );
    }

    // Clásica / Accesible: barra acoplada abajo + botón '+' flotando encima a la derecha
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 8, bottom: 5),
            child: Container(
              width: isSimplified ? 27 : 23,
              height: isSimplified ? 27 : 23,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: accentColor.withValues(alpha: 0.35),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: AppIcon(
                icon: HugeIcons.strokeRoundedAdd01,
                size: isSimplified ? 14 : 12,
                color: Colors.white,
              ),
            ),
          ),
        ),
        Container(
          height: isSimplified ? 27 : 24,
          decoration: BoxDecoration(
            color: cardColor,
            border: Border(
              top: BorderSide(
                color: isSimplified
                    ? borderColor
                    : mutedColor.withValues(alpha: 0.14),
                width: isSimplified ? 1.0 : 0.7,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(navItems.length, (i) {
              final active = i == activeIndex;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(
                    icon: navItems[i].$1,
                    size: isSimplified ? 10 : 8.5,
                    color: active ? accentColor : mutedColor,
                  ),
                  Text(
                    navItems[i].$2,
                    style: TextStyle(
                      fontSize: isSimplified ? 5.0 : 4.5,
                      fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                      color: active ? accentColor : mutedColor,
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _MiniMultiSegmentRingPainter extends CustomPainter {
  final Color trackColor;

  _MiniMultiSegmentRingPainter({required this.trackColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final strokeWidth = math.max(4.0, size.shortestSide * 0.13);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    // Segmentos: Tomadas (verde), Omitidas (rojo), Aplazadas (naranja), Notificadas (amarillo)
    final segments = <(double, Color)>[
      (0.54, const Color(0xFF10B981)),
      (0.06, const Color(0xFFF59E0B)),
      (0.05, const Color(0xFFEAB308)),
      (0.28, const Color(0xFFEF4444)),
    ];

    double startAngle = -math.pi / 2;
    const gap = 0.10;
    for (final seg in segments) {
      final sweep = (2 * math.pi * seg.$1) - gap;
      if (sweep <= 0) continue;
      final paint = Paint()
        ..color = seg.$2
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(rect, startAngle, sweep, false, paint);
      startAngle += sweep + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _MiniMultiSegmentRingPainter oldDelegate) {
    return oldDelegate.trackColor != trackColor;
  }
}

/// Fila compacta para verificar/activar un permiso crítico de alertas.
class PermissionStatusPill extends StatelessWidget {
  final AppIconData icon;
  final String title;
  final String? subtitle;
  final bool isGranted;
  final Color accentColor;
  final VoidCallback onEnable;

  const PermissionStatusPill({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.isGranted,
    required this.accentColor,
    required this.onEnable,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final stateColor = isGranted ? AppTheme.successColor : Colors.amber.shade700;
    final titleColor =
        isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0B1C30);
    final subtitleColor =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: stateColor.withValues(alpha: isDark ? 0.20 : 0.12),
              borderRadius: BorderRadius.circular(11),
            ),
            child: AppIcon(icon: icon, size: 19, color: stateColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                  ),
                ),
                if (subtitle != null && subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      height: 1.3,
                      color: subtitleColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (isGranted)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppTheme.successColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(99),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppIcon(
                    icon: HugeIcons.strokeRoundedTick02,
                    size: 12,
                    color: AppTheme.successColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    AppLocalizations.of(context)?.onbPermPillReady ?? 'Listo',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.successColor,
                    ),
                  ),
                ],
              ),
            )
          else
            TactilePressable(
              onTap: onEnable,
              pressedScale: 0.94,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6.5),
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  AppLocalizations.of(context)?.onbPermPillEnable ?? 'Activar',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Especificación inmutable de una onda senoidal para [OnboardingWavesPainter].
class _WaveSpec {
  final double yFraction;
  final double amplitude;
  final double wavelengthFactor;
  final double phaseOffset;
  final double speedMultiplier;
  final bool reverse;
  final Paint paint;

  const _WaveSpec({
    required this.yFraction,
    required this.amplitude,
    required this.wavelengthFactor,
    required this.phaseOffset,
    required this.speedMultiplier,
    required this.reverse,
    required this.paint,
  });
}

/// CustomPainter de pantalla completa con 10 ondas senoidales fluidas, más
/// juntas y visibles, agrupadas en dos bandas armónicas con 2 cintas rellenas
/// suaves para dar profundidad moderna sin distraer la lectura.
class OnboardingWavesPainter extends CustomPainter {
  final double animationValue;

  OnboardingWavesPainter({required this.animationValue});

  static final Paint _ribbonPaint1 = Paint()
    ..color = Colors.white.withValues(alpha: 0.045)
    ..style = PaintingStyle.fill;

  static final Paint _ribbonPaint2 = Paint()
    ..color = Colors.white.withValues(alpha: 0.035)
    ..style = PaintingStyle.fill;

  static final List<_WaveSpec> _waves = [
    // Banda media-alta (5 ondas muy próximas entre 0.22 y 0.42)
    _WaveSpec(
      yFraction: 0.22,
      amplitude: 11.0,
      wavelengthFactor: 1.35,
      phaseOffset: 0.0,
      speedMultiplier: 1.0,
      reverse: false,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.11)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    ),
    _WaveSpec(
      yFraction: 0.27,
      amplitude: 14.0,
      wavelengthFactor: 1.05,
      phaseOffset: math.pi / 4,
      speedMultiplier: 1.0,
      reverse: true,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.16)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    ),
    _WaveSpec(
      yFraction: 0.32,
      amplitude: 16.0,
      wavelengthFactor: 1.25,
      phaseOffset: math.pi / 2,
      speedMultiplier: 1.0,
      reverse: false,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    ),
    _WaveSpec(
      yFraction: 0.37,
      amplitude: 12.0,
      wavelengthFactor: 0.88,
      phaseOffset: math.pi * 0.85,
      speedMultiplier: 1.0,
      reverse: true,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.13)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    ),
    _WaveSpec(
      yFraction: 0.42,
      amplitude: 9.0,
      wavelengthFactor: 0.75,
      phaseOffset: math.pi / 3,
      speedMultiplier: 2.0,
      reverse: false,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.09)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    ),

    // Banda media-baja (5 ondas muy próximas entre 0.56 y 0.82)
    _WaveSpec(
      yFraction: 0.56,
      amplitude: 12.0,
      wavelengthFactor: 1.40,
      phaseOffset: math.pi / 5,
      speedMultiplier: 1.0,
      reverse: true,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.12)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    ),
    _WaveSpec(
      yFraction: 0.62,
      amplitude: 17.0,
      wavelengthFactor: 1.15,
      phaseOffset: math.pi / 2.2,
      speedMultiplier: 1.0,
      reverse: false,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.21)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.8,
    ),
    _WaveSpec(
      yFraction: 0.69,
      amplitude: 14.0,
      wavelengthFactor: 0.92,
      phaseOffset: math.pi,
      speedMultiplier: 1.0,
      reverse: true,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.17)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.1,
    ),
    _WaveSpec(
      yFraction: 0.75,
      amplitude: 15.0,
      wavelengthFactor: 1.45,
      phaseOffset: -math.pi / 4,
      speedMultiplier: 1.0,
      reverse: false,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.14)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    ),
    _WaveSpec(
      yFraction: 0.82,
      amplitude: 10.0,
      wavelengthFactor: 0.80,
      phaseOffset: math.pi / 6,
      speedMultiplier: 2.0,
      reverse: true,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.10)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    ),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    final animRadians = animationValue * 2 * math.pi;
    final ribbon1 = Path();
    final ribbon2 = Path();

    // 2 cintas suaves cerradas hacia el borde inferior para dar volumen
    _buildRibbonPath(
      path: ribbon1,
      size: size,
      yOffset: size.height * 0.34,
      amplitude: 18.0,
      wavelength: size.width * 1.25,
      phase: animRadians + math.pi / 6,
    );
    canvas.drawPath(ribbon1, _ribbonPaint1);

    _buildRibbonPath(
      path: ribbon2,
      size: size,
      yOffset: size.height * 0.64,
      amplitude: 20.0,
      wavelength: size.width * 1.1,
      phase: -animRadians + math.pi / 3,
    );
    canvas.drawPath(ribbon2, _ribbonPaint2);

    // 10 trazos de onda senoidal
    for (final wave in _waves) {
      final path = Path();
      final yOffset = size.height * wave.yFraction;
      final wavelength = size.width * wave.wavelengthFactor;
      final direction = wave.reverse ? -1.0 : 1.0;
      final dynamicPhase = animRadians * wave.speedMultiplier * direction;

      for (double x = 0; x <= size.width; x += 6) {
        final y = yOffset +
            math.sin(
                  ((x / wavelength) * 2 * math.pi) +
                      dynamicPhase +
                      wave.phaseOffset,
                ) *
                wave.amplitude;
        if (x == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, wave.paint);
    }
  }

  void _buildRibbonPath({
    required Path path,
    required Size size,
    required double yOffset,
    required double amplitude,
    required double wavelength,
    required double phase,
  }) {
    path.moveTo(0, size.height);
    for (double x = 0; x <= size.width; x += 6) {
      final y = yOffset +
          math.sin(((x / wavelength) * 2 * math.pi) + phase) * amplitude;
      path.lineTo(x, y);
    }
    path.lineTo(size.width, size.height);
    path.close();
  }

  @override
  bool shouldRepaint(covariant OnboardingWavesPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
