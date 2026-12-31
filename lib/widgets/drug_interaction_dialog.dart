import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/widgets/glass_surface.dart';
import 'package:meditime/core/app_icons.dart';

/// Diálogo estético para advertir al usuario sobre interacciones farmacológicas detectadas por IA.
class DrugInteractionDialog extends StatelessWidget {
  const DrugInteractionDialog({
    super.key,
    required this.warningMessage,
  });

  final String warningMessage;

  /// Muestra el diálogo de interacción farmacológica y retorna true si el usuario decide continuar.
  static Future<bool> show(
    BuildContext context, {
    required String warningMessage,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.40),
      builder: (context) => DrugInteractionDialog(warningMessage: warningMessage),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final pref = context.watch<PreferenceNotifier>();
    final isModern = pref.interfaceStyle == 'modern';
    final highContrast = pref.highContrast;
    final useGlass = isModern && !highContrast;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final palette = AppTheme.of(context);
    final showBorders = palette.showCardBorder || palette.highContrast;
    final borderColor = AppTheme.sheetBorderColorOf(context, useGlass: useGlass);

    final dialogContent = Container(
            decoration: BoxDecoration(
              color: useGlass
                  ? (isDark
                      ? palette.cardColor.withValues(alpha: 0.78)
                      : Colors.white.withValues(alpha: 0.85))
                  : palette.cardColor,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: borderColor,
                width: highContrast ? 1.5 : 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.12),
                  blurRadius: 28,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: AppIcon(
icon: HugeIcons.strokeRoundedAlert02,
color: Colors.amber.shade900,
size: 26,
),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      l10n?.drugInteractionTitle ?? 'Interacción Detectada ⚠️',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: AppTheme.primaryTextColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? Colors.amber.shade900.withValues(alpha: 0.25) : Colors.amber.shade50.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(16),
                  border: showBorders
                      ? Border.all(
                          color: isDark ? Colors.amber.withValues(alpha: 0.35) : Colors.amber.shade200,
                          width: 1,
                        )
                      : null,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppIcon(
icon: HugeIcons.strokeRoundedInformationCircle,
color: isDark ? Colors.amber.shade300 : Colors.amber.shade900,
size: 20,
),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        warningMessage,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isDark ? Colors.amber.shade200 : Colors.amber.shade900,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n?.drugInteractionDisclaimer ??
                    'Te recomendamos consultar con tu médico o farmacéutico antes de iniciar ambos tratamientos de manera simultánea.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.secondaryTextColor,
                  fontStyle: FontStyle.italic,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 24),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      l10n?.drugInteractionReview ?? 'Revisar / Modificar',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: showBorders
                          ? null
                          : (isDark
                              ? Colors.white.withValues(alpha: 0.06)
                              : Colors.black.withValues(alpha: 0.05)),
                      side: showBorders
                          ? BorderSide(color: AppTheme.borderColor)
                          : BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      l10n?.drugInteractionContinueAnyway ?? 'Continuar de todos modos',
                      style: TextStyle(
                        color: AppTheme.secondaryTextColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
      ),
      elevation: useGlass ? 0 : 8,
      backgroundColor: Colors.transparent,
      child: GlassSurface(
        useGlass: useGlass,
        mode: GlassMode.deferredBlur,
        borderRadius: BorderRadius.circular(28),
        child: dialogContent,
      ),
    );
  }
}
