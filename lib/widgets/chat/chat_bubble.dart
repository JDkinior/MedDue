import 'package:provider/provider.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
// lib/widgets/chat/chat_bubble.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/chat_message.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/markdown_message_body.dart';
import 'package:meditime/widgets/chat/animated_typing_dots.dart';
import 'package:meditime/widgets/chat/prescription_form_card.dart';
import 'package:meditime/widgets/chat/adherence_chart_card.dart';

class ChatBubble extends StatelessWidget {
  static const List<Color> chatGradient = <Color>[
    Color(0xFF004AC6),
    Color(0xFF1B6BF3),
  ];
  final ChatMessage message;
  final void Function(
    String name,
    String pres,
    int interval,
    int dosis,
    int duration,
    String notas,
    Map<String, dynamic> prescriptionData, {
    CaregiverProfile? targetProfile,
  })?
  onConfirmRecipe;

  final void Function()? onEdit;
  final bool isSpeaking;
  final VoidCallback? onToggleSpeak;
  final VoidCallback? onRegenerate;
  final VoidCallback? onReport;

  const ChatBubble({
    super.key,
    required this.message,
    this.onConfirmRecipe,
    this.onEdit,
    this.isSpeaking = false,
    this.onToggleSpeak,
    this.onRegenerate,
    this.onReport,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final isUser = message.isUser;
    final textColor = isUser ? Colors.white : palette.primaryTextColor;
    bool isModern = false;
    try {
      isModern = context.select<PreferenceNotifier, bool>(
        (p) => p.interfaceStyle == 'modern',
      );
    } catch (_) {}
    final highContrast = palette.highContrast;
    final useGlass = isModern && !highContrast;
    final isDark = palette.isDark;
    final assistantBorder = Border.all(
      color: useGlass
          ? (isDark ? Colors.white : Colors.black)
              .withValues(alpha: isDark ? 0.10 : 0.07)
          : palette.borderColor,
      width: highContrast ? 1.5 : 1.0,
    );

    final bool hasFooter = !message.isStreaming && message.text.isNotEmpty;

    Widget bubble = Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: hasFooter
            ? const EdgeInsets.only(top: 9, bottom: 2)
            : const EdgeInsets.symmetric(vertical: 9),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        constraints: BoxConstraints(
          maxWidth:
              isUser
                  ? MediaQuery.of(context).size.width * 0.78
                  : MediaQuery.of(context).size.width * 0.90,
        ),
        decoration: BoxDecoration(
          color: isUser
              ? null
              : (useGlass
                  ? (isDark
                      ? palette.cardColor.withValues(alpha: 0.72)
                      : Colors.white.withValues(alpha: 0.85))
                  : palette.cardColor),
          border: isUser ? null : assistantBorder,
          gradient: isUser
              ? const LinearGradient(
                  colors: ChatBubble.chatGradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          borderRadius:
              isUser
                  ? const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(4),
                  )
                  : const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                    bottomLeft: Radius.circular(4),
                  ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child:
            message.isStreaming && message.text.isEmpty
                ? const AnimatedTypingDots()
                : Column(
                  crossAxisAlignment:
                      isUser
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isUser)
                      RichText(
                        textScaler: MediaQuery.textScalerOf(context),
                        text: TextSpan(
                          children: _buildTextSpans(message.text, textColor),
                        ),
                      )
                    else
                      MarkdownMessageBody(
                        text: message.text,
                        textColor: textColor,
                      ),
                  ],
                ),
      ),
    );

    if (isUser && onEdit != null) {
      bubble = GestureDetector(onLongPress: onEdit, child: bubble);
    }

    if (hasFooter) {
      final palette = AppTheme.of(context);
      if (isUser) {
        bubble = Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            bubble,
            Padding(
              padding: const EdgeInsets.only(right: 6, top: 2, bottom: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _CopyMessageButton(textToCopy: message.text),
                  if (onEdit != null)
                    Tooltip(
                      message: AppLocalizations.of(context)?.commonEdit ?? 'Editar',
                      child: Semantics(
                        button: true,
                        label: AppLocalizations.of(context)?.chatBotEditMessageTitle ??
                            'Editar mensaje',
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            HapticFeedback.lightImpact();
                            onEdit!();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              Icons.edit_outlined,
                              size: 16,
                              color: palette.secondaryTextColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(width: 6),
                  Text(
                    DateFormat('h:mm a').format(message.timestamp),
                    style: TextStyle(
                      fontSize: 10.5,
                      color: palette.secondaryTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      } else {
        bubble = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            bubble,
            Padding(
              padding: const EdgeInsets.only(left: 6, top: 2, bottom: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('h:mm a').format(message.timestamp),
                    style: TextStyle(
                      fontSize: 10.5,
                      color: palette.secondaryTextColor,
                    ),
                  ),
                  if (onToggleSpeak != null) ...[
                    const SizedBox(width: 6),
                    Tooltip(
                      message: isSpeaking
                          ? (AppLocalizations.of(context)?.chatBubbleStopTooltip ??
                              'Detener')
                          : (AppLocalizations.of(context)?.chatBubbleListenTooltip ??
                              'Escuchar'),
                      child: Semantics(
                        button: true,
                        label: isSpeaking
                            ? (AppLocalizations.of(context)?.chatBubbleStopLabel ??
                                'Detener lectura de voz')
                            : (AppLocalizations.of(context)?.chatBubbleListenLabel ??
                                'Escuchar respuesta'),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            HapticFeedback.lightImpact();
                            onToggleSpeak!();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: AppIcon(
                              icon: isSpeaking
                                  ? HugeIcons.strokeRoundedStopCircle
                                  : HugeIcons.strokeRoundedAudioWave01,
                              size: 17,
                              color: isSpeaking
                                  ? palette.primaryColor
                                  : palette.secondaryTextColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                  _CopyMessageButton(textToCopy: message.text),
                  if (onRegenerate != null)
                    Tooltip(
                      message:
                          AppLocalizations.of(context)?.chatBubbleRegenerateTooltip ??
                              'Regenerar',
                      child: Semantics(
                        button: true,
                        label:
                            AppLocalizations.of(context)?.chatBubbleRegenerateLabel ??
                                'Regenerar respuesta',
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            HapticFeedback.lightImpact();
                            onRegenerate!();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: AppIcon(
                              icon: HugeIcons.strokeRoundedRefresh,
                              size: 16,
                              color: palette.secondaryTextColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (onReport != null)
                    Tooltip(
                      message:
                          AppLocalizations.of(context)?.chatBubbleReportTooltip ??
                              'Reportar error',
                      child: Semantics(
                        button: true,
                        label:
                            AppLocalizations.of(context)?.chatBubbleReportLabel ??
                                'Reportar error en respuesta',
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            HapticFeedback.lightImpact();
                            onReport!();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: AppIcon(
                              icon: HugeIcons.strokeRoundedFlag01,
                              size: 15.5,
                              color: palette.secondaryTextColor,
                            ),
                          ),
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

    if (message.prescriptionData != null || message.showAdherenceChart) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (message.text.isNotEmpty) bubble,
          if (message.prescriptionData != null && onConfirmRecipe != null)
            PrescriptionFormCard(
              prescriptionData: message.prescriptionData!,
              onSaved: (
                name,
                pres,
                interval,
                dosis,
                duration,
                notas, [
                targetProfile,
              ]) {
                onConfirmRecipe!(
                  name,
                  pres,
                  interval,
                  dosis,
                  duration,
                  notas,
                  message.prescriptionData!,
                  targetProfile: targetProfile,
                );
              },
            ),
          if (message.showAdherenceChart)
            AdherenceChartCard(arguments: message.adherenceChartData),
        ],
      );
    }

    return bubble;
  }

  List<TextSpan> _buildTextSpans(String text, Color baseColor) {
    final List<TextSpan> spans = [];
    final RegExp regExp = RegExp(r'\*\*(.*?)\*\*');
    int start = 0;

    for (final match in regExp.allMatches(text)) {
      if (match.start > start) {
        spans.add(
          TextSpan(
            text: text.substring(start, match.start),
            style: TextStyle(color: baseColor, fontSize: 15, height: 1.35),
          ),
        );
      }

      final boldText = match.group(1) ?? '';
      final isBrand = boldText.toLowerCase().contains('meddue') ||
          boldText.toLowerCase().contains('meditime');

      spans.add(
        TextSpan(
          text: boldText,
          style: TextStyle(
            color: isBrand ? AppTheme.primaryColor : baseColor,
            fontWeight: FontWeight.bold,
            fontSize: 15,
            height: 1.35,
          ),
        ),
      );

      start = match.end;
    }

    if (start < text.length) {
      spans.add(
        TextSpan(
          text: text.substring(start),
          style: TextStyle(color: baseColor, fontSize: 15, height: 1.35),
        ),
      );
    }

    return spans;
  }
}

class _CopyMessageButton extends StatefulWidget {
  const _CopyMessageButton({required this.textToCopy});

  final String textToCopy;

  @override
  State<_CopyMessageButton> createState() => _CopyMessageButtonState();
}

class _CopyMessageButtonState extends State<_CopyMessageButton> {
  bool _copied = false;

  Future<void> _copy() async {
    HapticFeedback.lightImpact();
    await Clipboard.setData(ClipboardData(text: widget.textToCopy));
    if (!mounted) return;
    setState(() => _copied = true);
    await Future.delayed(const Duration(milliseconds: 1600));
    if (!mounted) return;
    setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final color = _copied ? palette.primaryColor : palette.secondaryTextColor;
    return Tooltip(
      message: _copied
          ? (l10n?.chatBubbleCopiedTooltip ?? 'Copiado')
          : (l10n?.chatBubbleCopyTooltip ?? 'Copiar'),
      child: Semantics(
        button: true,
        label: _copied
            ? (l10n?.chatBubbleCopiedTooltip ?? 'Copiado')
            : (l10n?.chatBubbleCopyLabel ?? 'Copiar mensaje'),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: _copy,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Icon(
              _copied ? Icons.check_rounded : Icons.copy_rounded,
              size: 16,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
