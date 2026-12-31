// lib/widgets/treatment_form/indefinite_treatment_info.dart
import 'package:flutter/material.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/core/app_icons.dart';

/// Widget informativo para tratamientos indefinidos
class IndefiniteTreatmentInfo extends StatelessWidget {
  const IndefiniteTreatmentInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.primaryColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: (palette.showCardBorder || palette.highContrast)
            ? Border.all(
                color: palette.primaryColor.withValues(alpha: 0.2),
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppIcon(
icon: HugeIcons.strokeRoundedInformationCircle,
color: palette.primaryColor,
size: 20,
),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n?.indefInfoTitle ?? 'Tratamiento Indefinido',
                      style: TextStyle(
                        color: palette.primaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n?.indefInfoBody ??
                          'Este tratamiento se ejecutará de forma continua hasta que lo marques como completado o lo elimines.',
                      style: TextStyle(
                        color: palette.primaryTextColor,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n?.indefInfoBullets ??
                          '• Las dosis se generan automáticamente según sea necesario\n'
                              '• Puedes pausar o detener el tratamiento en cualquier momento\n'
                              '• El calendario mostrará las dosis mes a mes para mejor rendimiento',
                      style: TextStyle(
                        color: palette.secondaryTextColor,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}