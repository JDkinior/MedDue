import 'package:flutter/material.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/theme/app_theme.dart';

/// Tooltip moderno y adaptable para el recorrido interactivo (Spotlight) de MedDue.
///
/// Sigue la filosofía de diseño Apple / Emil Kowalski:
/// - Superficie limpia que respeta modo claro y oscuro.
/// - Indicador de progreso con puntos compactos (sin saturar).
/// - Color de acento contextual según el modo activo (Personal, Cuidador o Veterinaria).
class TutorialTooltip extends StatelessWidget {
  final AppIconData icon;
  final String title;
  final String description;
  final int stepNumber;
  final int totalSteps;
  final String? category;
  final Color? accentColor;

  const TutorialTooltip({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.stepNumber,
    this.totalSteps = 8,
    this.category,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = palette.isDark;
    final effectiveAccent = accentColor ?? palette.primaryColor;
    final surfaceColor = palette.cardColor;
    final borderColor = palette.borderColor;
    final titleColor = palette.primaryTextColor;
    final bodyColor = palette.secondaryTextColor;
    final isLastStep = stepNumber >= totalSteps;

    // Evitar desbordamientos si totalSteps es grande en pantallas de 320px
    final double dotGap = totalSteps > 9 ? 3 : 4;
    final double inactiveDotWidth = totalSteps > 9 ? 4 : 5;
    final double activeDotWidth = totalSteps > 9 ? 13 : 16;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: Container(
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: borderColor.withValues(alpha: palette.highContrast ? 1.0 : (isDark ? 0.85 : 0.7)),
            width: palette.highContrast ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.42 : 0.14),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
            BoxShadow(
              color: effectiveAccent.withValues(alpha: isDark ? 0.18 : 0.10),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cabecera: icono suave + categoría opcional + título
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: effectiveAccent.withValues(
                      alpha: isDark ? 0.22 : 0.12,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AppIcon(
                    icon: icon,
                    color: effectiveAccent,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (category != null && category!.trim().isNotEmpty) ...[
                        Text(
                          category!.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                            color: effectiveAccent,
                          ),
                        ),
                        const SizedBox(height: 2),
                      ],
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.2,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Descripción clara y legible
            Text(
              description,
              style: TextStyle(
                color: bodyColor,
                fontSize: 13.2,
                height: 1.45,
                letterSpacing: 0.05,
              ),
            ),
            const SizedBox(height: 16),

            // Pie: puntos de progreso compactos + acción Siguiente / ¡Listo!
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: dotGap,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: List.generate(totalSteps, (index) {
                      final isActive = index + 1 == stepNumber;
                      final isDone = index + 1 < stepNumber;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        width: isActive ? activeDotWidth : inactiveDotWidth,
                        height: 5,
                        decoration: BoxDecoration(
                          color: isActive
                              ? effectiveAccent
                              : effectiveAccent.withValues(
                                  alpha: isDone ? 0.45 : 0.18,
                                ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: effectiveAccent.withValues(
                      alpha: isDark ? 0.22 : 0.10,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isLastStep
                            ? (l10n?.commonDone ?? '¡Listo!')
                            : (l10n?.commonNext ?? 'Siguiente'),
                        style: TextStyle(
                          color: effectiveAccent,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 3),
                      AppIcon(
                        icon: isLastStep
                            ? HugeIcons.strokeRoundedTick02
                            : HugeIcons.strokeRoundedArrowRight01,
                        color: effectiveAccent,
                        size: 13,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
