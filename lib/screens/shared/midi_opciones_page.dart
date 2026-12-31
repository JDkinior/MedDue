// lib/screens/shared/midi_opciones_page.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/services/neural_voice_selector.dart';
import 'package:meditime/services/voice_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';
import 'package:provider/provider.dart';

class MidiOpcionesPage extends StatefulWidget {
  const MidiOpcionesPage({super.key});

  @override
  State<MidiOpcionesPage> createState() => _MidiOpcionesPageState();
}

class _MidiOpcionesPageState extends State<MidiOpcionesPage> {
  final VoiceService _voiceService = VoiceService();
  List<MidiVoiceProfile> _voices = const <MidiVoiceProfile>[];
  bool _loadingVoices = true;
  String? _lastLoadedLanguageCode;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final lang = Provider.of<PreferenceNotifier>(context).languageCode;
    final effectiveLang = lang == 'system'
        ? (Localizations.maybeLocaleOf(context)?.languageCode ?? 'es')
        : lang;
    if (_lastLoadedLanguageCode != effectiveLang) {
      _lastLoadedLanguageCode = effectiveLang;
      Future.microtask(() => _initAndLoadVoices(effectiveLang));
    }
  }

  Future<void> _initAndLoadVoices(String effectiveLang) async {
    if (!mounted) return;
    if (!_loadingVoices) {
      setState(() => _loadingVoices = true);
    }
    try {
      final pref = context.read<PreferenceNotifier>();
      await _voiceService.configure(
        languageCode: effectiveLang,
        preferredVoiceName: pref.midiVoiceName,
        speedMultiplier: pref.midiVoiceSpeed,
        updatePreferredVoice: true,
      );
      final list = await _voiceService.getAvailableVoices();
      if (!mounted) return;
      setState(() {
        _voices = list.take(6).toList();
        _loadingVoices = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingVoices = false);
    }
  }

  @override
  void dispose() {
    _voiceService.dispose();
    super.dispose();
  }

  Future<void> _selectResponseStyle(
    PreferenceNotifier pref,
    String style,
  ) async {
    HapticFeedback.lightImpact();
    await pref.setMidiResponseStyle(style);
  }

  Future<void> _selectAutoRead(PreferenceNotifier pref, String mode) async {
    HapticFeedback.lightImpact();
    await pref.setMidiVoiceAutoRead(mode);
  }

  Future<void> _selectSpeed(PreferenceNotifier pref, double speed) async {
    HapticFeedback.lightImpact();
    await _voiceService.stopSpeaking();
    await pref.setMidiVoiceSpeed(speed);
    await _voiceService.configure(speedMultiplier: speed);
  }

  Future<void> _selectVoice(
    PreferenceNotifier pref,
    MidiVoiceProfile? voice,
  ) async {
    HapticFeedback.lightImpact();
    await _voiceService.stopSpeaking();
    await pref.setMidiVoice(voice?.name, voice?.locale);
    await _voiceService.configure(
      preferredVoiceName: voice?.name,
      updatePreferredVoice: true,
    );
  }

  Future<void> _togglePreview(MidiVoiceProfile profile) async {
    HapticFeedback.lightImpact();
    final previewId = '__preview__:${profile.name}';
    if (_voiceService.speakingMessageIdNotifier.value == previewId) {
      await _voiceService.stopSpeaking();
    } else {
      await _voiceService.previewVoice(profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final pref = context.watch<PreferenceNotifier>();
    final responseStyle = pref.midiResponseStyle;
    final autoReadMode = pref.midiVoiceAutoRead;
    final currentSpeed = pref.midiVoiceSpeed;
    final selectedVoiceName = pref.midiVoiceName;

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.midiOptionsTitle ?? 'Asistente IA (Midi)'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: palette.primaryTextColor,
        ),
      ),
      body: ModernContentFade(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            SettingsSectionHeader(
              title: l10n?.midiResponseStyleHeader ?? 'Estilo de respuesta',
              topPadding: 0,
            ),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: palette.cardColor,
                borderRadius: BorderRadius.circular(18),
                border: AppTheme.cardBorderOf(context),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n?.midiResponseStyleDesc ??
                        'Elige qué tan extensas quieres las respuestas de Midi.',
                    style: TextStyle(
                      fontSize: 13,
                      color: palette.secondaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _OptionChip(
                        label: l10n?.midiStyleConcise ?? 'Conciso',
                        sublabel: l10n?.midiStyleConciseSub ?? 'Ideal para voz',
                        isSelected: responseStyle == 'concise',
                        palette: palette,
                        onTap: () => _selectResponseStyle(pref, 'concise'),
                      ),
                      const SizedBox(width: 8),
                      _OptionChip(
                        label: l10n?.midiStyleBalanced ?? 'Equilibrado',
                        sublabel: l10n?.midiStyleBalancedSub ?? 'Claro y natural',
                        isSelected: responseStyle == 'balanced',
                        palette: palette,
                        onTap: () => _selectResponseStyle(pref, 'balanced'),
                      ),
                      const SizedBox(width: 8),
                      _OptionChip(
                        label: l10n?.midiStyleDetailed ?? 'Detallado',
                        sublabel: l10n?.midiStyleDetailedSub ?? 'Más clínico',
                        isSelected: responseStyle == 'detailed',
                        palette: palette,
                        onTap: () => _selectResponseStyle(pref, 'detailed'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SettingsSectionHeader(
              title: l10n?.midiVoiceSectionHeader ?? 'Voz neuronal y lectura',
              topPadding: 18,
            ),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: palette.cardColor,
                borderRadius: BorderRadius.circular(18),
                border: AppTheme.cardBorderOf(context),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n?.midiAutoReadLabel ?? 'Lectura automática',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: palette.primaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: palette.backgroundColor,
                      borderRadius: BorderRadius.circular(14),
                      border: AppTheme.cardBorderOf(context),
                    ),
                    child: Row(
                      children: [
                        _SegmentedOption(
                          label: l10n?.midiAutoReadVoiceOnly ?? 'Solo voz',
                          isSelected: autoReadMode == 'voice_only',
                          palette: palette,
                          onTap: () => _selectAutoRead(pref, 'voice_only'),
                        ),
                        _SegmentedOption(
                          label: l10n?.midiAutoReadAlways ?? 'Siempre',
                          isSelected: autoReadMode == 'always',
                          palette: palette,
                          onTap: () => _selectAutoRead(pref, 'always'),
                        ),
                        _SegmentedOption(
                          label: l10n?.midiAutoReadOff ?? 'Off',
                          isSelected: autoReadMode == 'off',
                          palette: palette,
                          onTap: () => _selectAutoRead(pref, 'off'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n?.midiSpeedLabel ?? 'Velocidad de habla',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: palette.primaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _OptionChip(
                        label: l10n?.midiSpeedCalm ?? 'Pausada',
                        sublabel: '0.85x',
                        isSelected: (currentSpeed - 0.85).abs() < 0.05,
                        palette: palette,
                        onTap: () => _selectSpeed(pref, 0.85),
                      ),
                      const SizedBox(width: 8),
                      _OptionChip(
                        label: l10n?.midiSpeedNatural ?? 'Natural',
                        sublabel: '1.0x',
                        isSelected: (currentSpeed - 1.0).abs() < 0.05,
                        palette: palette,
                        onTap: () => _selectSpeed(pref, 1.0),
                      ),
                      const SizedBox(width: 8),
                      _OptionChip(
                        label: l10n?.midiSpeedAgile ?? 'Ágil',
                        sublabel: '1.15x',
                        isSelected: (currentSpeed - 1.15).abs() < 0.05,
                        palette: palette,
                        onTap: () => _selectSpeed(pref, 1.15),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SettingsSectionHeader(
              title: l10n?.midiPreferredVoiceHeader ?? 'Voz neuronal preferida',
              topPadding: 18,
            ),
            _VoiceTile(
              title: l10n?.midiVoiceAutoTitle ?? 'Automática (Recomendada)',
              subtitle: l10n?.midiVoiceAutoSubtitle ?? 'Prioriza la mejor voz neuronal disponible',
              badgeText: l10n?.midiVoiceAutoBadge ?? 'Auto',
              isSelected: selectedVoiceName == null ||
                  (!_loadingVoices &&
                      !_voices.any((v) => v.name == selectedVoiceName)),
              palette: palette,
              onTap: () => _selectVoice(pref, null),
            ),
            const SizedBox(height: 8),
            if (_loadingVoices)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: palette.primaryColor,
                    ),
                  ),
                ),
              )
            else if (_voices.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: palette.cardColor,
                  borderRadius: BorderRadius.circular(14),
                  border: AppTheme.cardBorderOf(context),
                ),
                child: Text(
                  l10n?.midiVoiceEmpty ??
                      'No se detectaron voces adicionales en este dispositivo. Midi usará la voz predeterminada del sistema.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: palette.secondaryTextColor,
                    height: 1.35,
                  ),
                ),
              )
            else
              ValueListenableBuilder<String?>(
                valueListenable: _voiceService.speakingMessageIdNotifier,
                builder: (_, speakingId, __) {
                  return Column(
                    children: _voices.map((voice) {
                      final isSelected = selectedVoiceName == voice.name;
                      final isPreviewing =
                          speakingId == '__preview__:${voice.name}';
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _VoiceTile(
                          title: voice.displayName,
                          subtitle: voice.regionLabel,
                          badgeText: voice.isNeural
                              ? (l10n?.midiVoiceNeuralBadge ?? 'Neuronal HD')
                              : (l10n?.midiVoiceLocalBadge ?? 'Local'),
                          isNeuralBadge: voice.isNeural,
                          isSelected: isSelected,
                          isPreviewing: isPreviewing,
                          palette: palette,
                          onTap: () => _selectVoice(pref, voice),
                          onPreview: () => _togglePreview(voice),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _SegmentedOption extends StatelessWidget {
  const _SegmentedOption({
    required this.label,
    required this.isSelected,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final AppThemePalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? palette.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : palette.secondaryTextColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

class _OptionChip extends StatelessWidget {
  const _OptionChip({
    required this.label,
    required this.sublabel,
    required this.isSelected,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final String sublabel;
  final bool isSelected;
  final AppThemePalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? palette.primaryColor.withValues(alpha: 0.12)
                : palette.backgroundColor,
            borderRadius: BorderRadius.circular(14),
            border: (isSelected && (palette.showCardBorder || palette.highContrast))
                ? Border.all(color: palette.primaryColor, width: 1.5)
                : AppTheme.cardBorderOf(context),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: isSelected
                      ? palette.primaryColor
                      : palette.primaryTextColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                sublabel,
                style: TextStyle(
                  fontSize: 10.5,
                  color: isSelected
                      ? palette.primaryColor
                      : palette.secondaryTextColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VoiceTile extends StatelessWidget {
  const _VoiceTile({
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.isSelected,
    required this.palette,
    required this.onTap,
    this.isNeuralBadge = false,
    this.isPreviewing = false,
    this.onPreview,
  });

  final String title;
  final String subtitle;
  final String badgeText;
  final bool isNeuralBadge;
  final bool isSelected;
  final bool isPreviewing;
  final AppThemePalette palette;
  final VoidCallback onTap;
  final VoidCallback? onPreview;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? palette.primaryColor.withValues(alpha: 0.10)
              : palette.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: (isSelected && (palette.showCardBorder || palette.highContrast))
              ? Border.all(color: palette.primaryColor, width: 1.5)
              : AppTheme.cardBorderOf(context),
        ),
        child: Row(
          children: [
            AppIcon(
              icon: isSelected
                  ? HugeIcons.strokeRoundedCheckmarkBadge01
                  : HugeIcons.strokeRoundedVoice,
              size: 20,
              color: isSelected
                  ? palette.primaryColor
                  : palette.secondaryTextColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: palette.primaryTextColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isNeuralBadge
                              ? palette.primaryColor.withValues(alpha: 0.14)
                              : palette.borderColor.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          badgeText,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: isNeuralBadge
                                ? palette.primaryColor
                                : palette.secondaryTextColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: palette.secondaryTextColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (onPreview != null) ...[
              const SizedBox(width: 8),
              IconButton(
                onPressed: onPreview,
                tooltip: isPreviewing
                    ? (AppLocalizations.of(context)?.midiVoicePreviewStop ??
                        'Detener')
                    : (AppLocalizations.of(context)?.midiVoicePreviewPlay ??
                        'Probar voz'),
                style: IconButton.styleFrom(
                  minimumSize: const Size(44, 44),
                ),
                icon: AppIcon(
                  icon: isPreviewing
                      ? HugeIcons.strokeRoundedStopCircle
                      : HugeIcons.strokeRoundedPlayCircle,
                  size: 24,
                  color: palette.primaryColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
