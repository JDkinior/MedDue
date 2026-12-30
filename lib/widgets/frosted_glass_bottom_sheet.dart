import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/glass_surface.dart';

/// Contenedor estilizado con efecto frosted glass (cristal esmerilado translúcido con blur)
/// para hojas modales inferiores (Bottom Sheets).
class FrostedGlassBottomSheet extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;

  const FrostedGlassBottomSheet({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = 28.0,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final isModern = _isModern(context);
    final highContrast = palette.highContrast;
    final useGlass = isModern && !highContrast;
    final isDark = palette.isDark;
    final borderColor = AppTheme.sheetBorderColorOf(context, useGlass: useGlass);

    final content = Container(
      decoration: BoxDecoration(
        color: useGlass
            ? (isDark
                ? palette.cardColor.withValues(alpha: 0.78)
                : Colors.white.withValues(alpha: 0.85))
            : palette.cardColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(borderRadius)),
        border: Border.all(
          color: borderColor,
          width: highContrast ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.40 : 0.10),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: padding,
      child: child,
    );

    return GlassSurface(
      useGlass: useGlass,
      mode: GlassMode.deferredBlur,
      borderRadius: BorderRadius.vertical(top: Radius.circular(borderRadius)),
      child: content,
    );
  }

  bool _isModern(BuildContext context) {
    try {
      return context.select<PreferenceNotifier, bool>(
        (p) => p.interfaceStyle == 'modern',
      );
    } catch (_) {
      return false;
    }
  }
}
