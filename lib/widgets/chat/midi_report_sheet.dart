// lib/widgets/chat/midi_report_sheet.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/services/midi_feedback_service.dart';
import 'package:meditime/theme/app_theme.dart';

class MidiReportSheet extends StatefulWidget {
  const MidiReportSheet({
    super.key,
    required this.userId,
    required this.midiMessage,
    required this.userPrompt,
    required this.appMode,
  });

  final String userId;
  final String midiMessage;
  final String userPrompt;
  final String appMode;

  static Future<bool?> show(
    BuildContext context, {
    required String userId,
    required String midiMessage,
    required String userPrompt,
    required String appMode,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MidiReportSheet(
        userId: userId,
        midiMessage: midiMessage,
        userPrompt: userPrompt,
        appMode: appMode,
      ),
    );
  }

  @override
  State<MidiReportSheet> createState() => _MidiReportSheetState();
}

class _MidiReportSheetState extends State<MidiReportSheet> {
  final TextEditingController _commentController = TextEditingController();
  MidiFeedbackCategory _selectedCategory = MidiFeedbackCategory.incorrectInfo;
  bool _isSubmitting = false;
  String? _errorText;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;
    HapticFeedback.lightImpact();
    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });

    try {
      await MidiFeedbackService.submitReport(
        userId: widget.userId,
        category: _selectedCategory,
        midiMessage: widget.midiMessage,
        comment: _commentController.text,
        userPrompt: widget.userPrompt,
        appMode: widget.appMode,
      );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorText =
            'No se pudo enviar el reporte. Verifica tu conexión e inténtalo de nuevo.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        decoration: BoxDecoration(
          color: palette.cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.14),
              blurRadius: 24,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: palette.borderColor.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.errorColor.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: const AppIcon(
                        icon: HugeIcons.strokeRoundedFlag01,
                        color: AppTheme.errorColor,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Reportar error en Midi',
                            style: TextStyle(
                              fontSize: 17.5,
                              fontWeight: FontWeight.w700,
                              color: palette.primaryTextColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Tu reporte nos ayuda a mejorar la precisión y seguridad.',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: palette.secondaryTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  '¿Qué salió mal?',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: palette.primaryTextColor,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: MidiFeedbackCategory.values.map((category) {
                    final selected = _selectedCategory == category;
                    return ChoiceChip(
                      label: Text(
                        category.label,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: selected
                              ? palette.primaryColor
                              : palette.primaryTextColor,
                        ),
                      ),
                      selected: selected,
                      showCheckmark: false,
                      selectedColor:
                          palette.primaryColor.withValues(alpha: 0.14),
                      backgroundColor: palette.backgroundColor,
                      side: BorderSide(
                        color: selected
                            ? palette.primaryColor
                            : palette.borderColor.withValues(alpha: 0.65),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      onSelected: (_) {
                        HapticFeedback.lightImpact();
                        setState(() => _selectedCategory = category);
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                Text(
                  'Detalles adicionales (opcional)',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: palette.primaryTextColor,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _commentController,
                  maxLines: 3,
                  maxLength: 500,
                  textCapitalization: TextCapitalization.sentences,
                  style: TextStyle(
                    color: palette.primaryTextColor,
                    fontSize: 14,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Describe brevemente qué ocurrió o qué esperabas...',
                    hintStyle: TextStyle(
                      color: palette.secondaryTextColor.withValues(alpha: 0.7),
                      fontSize: 13.5,
                    ),
                    filled: true,
                    fillColor: palette.backgroundColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                        color: palette.borderColor.withValues(alpha: 0.6),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                        color: palette.borderColor.withValues(alpha: 0.6),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                        color: palette.primaryColor,
                        width: 1.4,
                      ),
                    ),
                  ),
                ),
                if (_errorText != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    _errorText!,
                    style: const TextStyle(
                      color: AppTheme.errorColor,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: palette.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: _isSubmitting ? null : _submit,
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Enviar reporte',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
