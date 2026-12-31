// lib/widgets/estado_vista.dart

import 'package:flutter/material.dart';
import 'package:meditime/enums/view_state.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/widgets/primary_button.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/core/app_icons.dart';

class EstadoVista extends StatelessWidget {
  /// El estado actual de la vista (cargando, éxito, error, vacío).
  final ViewState state;

  /// El widget que se mostrará cuando el estado sea `success`.
  final Widget child;

  /// Mensaje a mostrar en el estado de error.
  final String errorMessage;

  /// Mensaje a mostrar en el estado vacío.
  final String emptyMessage;

  /// Callback que se ejecuta cuando el usuario presiona el botón de reintentar.
  final VoidCallback? onRetry;

  const EstadoVista({
    super.key,
    required this.state,
    required this.child,
    this.errorMessage = 'Ocurrió un error inesperado. Por favor, intenta de nuevo.',
    this.emptyMessage = 'No se encontraron datos.',
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    switch (state) {
      case ViewState.loading:
        return Center(
          child: CircularProgressIndicator(
            color: palette.primaryColor,
          ),
        );
      case ViewState.error:
        return _buildMessageUI(
          context,
          palette: palette,
          icon: HugeIcons.strokeRoundedAlertCircle,
          iconColor: AppTheme.errorColor,
          message: errorMessage ==
                  'Ocurrió un error inesperado. Por favor, intenta de nuevo.'
              ? (l10n?.stateErrorGeneric ?? errorMessage)
              : errorMessage,
          showRetryButton: true,
        );
      case ViewState.empty:
        return _buildMessageUI(
          context,
          palette: palette,
          icon: HugeIcons.strokeRoundedInbox,
          iconColor: palette.secondaryTextColor.withValues(alpha: 0.6),
          message: emptyMessage == 'No se encontraron datos.'
              ? (l10n?.stateEmptyGeneric ?? emptyMessage)
              : emptyMessage,
        );
      case ViewState.success:
        return child;
      }
  }

  /// Construye la interfaz para los estados de error y vacío.
  Widget _buildMessageUI(BuildContext context, {
    required AppThemePalette palette,
    required AppIconData icon,
    required Color iconColor,
    required String message,
    bool showRetryButton = false,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIcon(icon: icon, size: 80, color: iconColor),
            const SizedBox(height: 24),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: palette.secondaryTextColor),
            ),
            if (showRetryButton && onRetry != null) ...[
              const SizedBox(height: 32),
              PrimaryButton(
                text: AppLocalizations.of(context)?.pharmRetry ?? 'Reintentar',
                onPressed: onRetry!,
              ),
            ]
          ],
        ),
      ),
    );
  }
}