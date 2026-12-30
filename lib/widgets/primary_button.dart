// lib/widgets/primary_button.dart
import 'package:flutter/material.dart';
import 'package:meditime/theme/app_theme.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed; // Puede ser nulo para deshabilitar el botón
  final bool isLoading;
  final Gradient? gradient;
  final Color? color;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.gradient,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final largeButtons = AppTheme.largeButtonsOf(context);
    final minHeight = largeButtons ? 64.0 : 54.0;
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: minHeight,
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: Size(double.infinity, minHeight),
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          elevation: 0,
          disabledBackgroundColor: Colors.grey.shade400,
        ),
        onPressed: isLoading ? null : onPressed,
        child: Ink(
          decoration: BoxDecoration(
            gradient: (onPressed != null && !isLoading && color == null)
                ? (gradient ?? palette.buttonGradient)
                : null,
            borderRadius: BorderRadius.circular(22),
            color: (onPressed == null || isLoading)
                ? Colors.grey.shade400
                : color,
          ),
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(minHeight: minHeight),
            padding: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: largeButtons ? 14 : 12,
            ),
            child: Center(
              heightFactor: 1.0,
              child: isLoading
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  : Text(
                      text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: largeButtons ? 18 : 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}