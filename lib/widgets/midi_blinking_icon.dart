import 'dart:async';
import 'dart:math';
import 'dart:ui' show lerpDouble;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';

/// Variantes visuales y de contexto de Midi según el modo activo de la aplicación.
enum MidiVariant {
  /// Asistente personal estándar (azul clásico).
  personal,

  /// Asistente para cuidado familiar en casa (coral cálido).
  family,

  /// Asistente para gestión clínica de pacientes (índigo).
  patients,

  /// Asistente veterinario / modo mascotas (verde esmeralda).
  vet;

  /// Resuelve la variante activa de Midi leyendo los providers si están disponibles.
  static MidiVariant resolve(BuildContext context, {bool listen = false}) {
    bool isAnimal = false;
    bool isCaregiver = false;
    CaregiverModeType modeType = CaregiverModeType.familiar;

    try {
      isAnimal = listen
          ? context.select<PreferenceNotifier, bool>((p) => p.isAnimalMode)
          : context.read<PreferenceNotifier>().isAnimalMode;
    } on ProviderNotFoundException {
      isAnimal = false;
    }

    if (isAnimal) return MidiVariant.vet;

    try {
      if (listen) {
        isCaregiver = context
            .select<CaregiverNotifier, bool>((c) => c.isCaregiverModeActive);
        modeType = context
            .select<CaregiverNotifier, CaregiverModeType>((c) => c.modeType);
      } else {
        final cn = context.read<CaregiverNotifier>();
        isCaregiver = cn.isCaregiverModeActive;
        modeType = cn.modeType;
      }
    } on ProviderNotFoundException {
      isCaregiver = false;
    }

    if (!isCaregiver) return MidiVariant.personal;
    return modeType == CaregiverModeType.clinico
        ? MidiVariant.patients
        : MidiVariant.family;
  }

  /// Devuelve los Midis habilitados según el plan de suscripción del usuario.
  static List<MidiVariant> availableForPlan({
    required bool canUseFamily,
    required bool canUsePatients,
    required bool canUseVet,
    MidiVariant? alwaysInclude,
  }) {
    final result = <MidiVariant>[MidiVariant.personal];
    if (canUseFamily) result.add(MidiVariant.family);
    if (canUsePatients) result.add(MidiVariant.patients);
    if (canUseVet) result.add(MidiVariant.vet);
    if (alwaysInclude != null && !result.contains(alwaysInclude)) {
      result.add(alwaysInclude);
    }
    return result;
  }

  /// Paleta diagonal de 3 tonos para la esfera de Midi.
  MidiFacePalette get palette {
    switch (this) {
      case MidiVariant.personal:
        return const MidiFacePalette(
          highlight: Color(0xFF5AC3FA),
          mid: Color(0xFF33A1EB),
          deep: Color(0xFF396DA3),
          accent: Color(0xFF33A1EB),
        );
      case MidiVariant.family:
        return const MidiFacePalette(
          highlight: Color(0xFFFF9A76),
          mid: Color(0xFFEC6B56),
          deep: Color(0xFFB83B4B),
          accent: Color(0xFFEC6B56),
        );
      case MidiVariant.patients:
        return const MidiFacePalette(
          highlight: Color(0xFF9396FA),
          mid: Color(0xFF5B5CE6),
          deep: Color(0xFF3730A3),
          accent: Color(0xFF5B5CE6),
        );
      case MidiVariant.vet:
        return const MidiFacePalette(
          highlight: Color(0xFF5CE1A6),
          mid: Color(0xFF2EAD6B),
          deep: Color(0xFF1B6E4A),
          accent: Color(0xFF2EAD6B),
        );
    }
  }
}

/// Colores que componen la esfera degradada del avatar de Midi.
@immutable
class MidiFacePalette {
  const MidiFacePalette({
    required this.highlight,
    required this.mid,
    required this.deep,
    required this.accent,
  });

  final Color highlight;
  final Color mid;
  final Color deep;
  final Color accent;

  static MidiFacePalette lerp(
    MidiFacePalette a,
    MidiFacePalette b,
    double t,
  ) {
    return MidiFacePalette(
      highlight: Color.lerp(a.highlight, b.highlight, t) ?? b.highlight,
      mid: Color.lerp(a.mid, b.mid, t) ?? b.mid,
      deep: Color.lerp(a.deep, b.deep, t) ?? b.deep,
      accent: Color.lerp(a.accent, b.accent, t) ?? b.accent,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MidiFacePalette &&
          highlight == other.highlight &&
          mid == other.mid &&
          deep == other.deep &&
          accent == other.accent;

  @override
  int get hashCode => Object.hash(highlight, mid, deep, accent);
}

/// Avatar vectorial de Midi con la misma geometría del ícono original
/// (`midi_open.png` / `midi_blink.png`), transición suave entre variantes
/// de color y parpadeo animado fluido.
class MidiFaceAvatar extends StatefulWidget {
  const MidiFaceAvatar({
    super.key,
    required this.size,
    this.variant = MidiVariant.personal,
    this.blinkProgress = 0.0,
  });

  final double size;
  final MidiVariant variant;

  /// Progreso del parpadeo: `0.0` ojos abiertos, `1.0` ojos cerrados.
  final double blinkProgress;

  @override
  State<MidiFaceAvatar> createState() => _MidiFaceAvatarState();
}

class _MidiFaceAvatarState extends State<MidiFaceAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _colorController;
  late MidiFacePalette _fromPalette;
  late MidiFacePalette _toPalette;

  @override
  void initState() {
    super.initState();
    _fromPalette = widget.variant.palette;
    _toPalette = widget.variant.palette;
    _colorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
      value: 1.0,
    );
  }

  @override
  void didUpdateWidget(MidiFaceAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.variant != widget.variant) {
      final disableAnimations = MediaQuery.disableAnimationsOf(context);
      _fromPalette = MidiFacePalette.lerp(
        _fromPalette,
        _toPalette,
        Curves.easeOutCubic.transform(_colorController.value),
      );
      _toPalette = widget.variant.palette;
      if (disableAnimations) {
        _colorController.value = 1.0;
      } else {
        _colorController.forward(from: 0.0);
      }
    }
  }

  @override
  void dispose() {
    _colorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _colorController,
        builder: (_, __) {
          final palette = MidiFacePalette.lerp(
            _fromPalette,
            _toPalette,
            Curves.easeOutCubic.transform(_colorController.value),
          );
          return CustomPaint(
            size: Size.square(widget.size),
            painter: MidiFacePainter(
              palette: palette,
              blinkProgress: widget.blinkProgress,
            ),
          );
        },
      ),
    );
  }
}

/// Painter vectorial que dibuja la esfera, los ojos píldora y la sonrisa de Midi.
class MidiFacePainter extends CustomPainter {
  const MidiFacePainter({
    required this.palette,
    required this.blinkProgress,
  });

  final MidiFacePalette palette;
  final double blinkProgress;

  static const Color _eyeColor = Color(0xFF1A1A1A);
  static const Color _mouthColor = Color(0xFFF6F6F4);

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = s / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // 1. Esfera con iluminación diagonal suave igual al diseño original
    final spherePaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.52, -0.58),
        radius: 1.42,
        colors: [
          palette.highlight,
          palette.mid,
          palette.deep,
        ],
        stops: const [0.0, 0.48, 1.0],
      ).createShader(rect);
    canvas.drawCircle(center, radius, spherePaint);

    // 2. Ojos tipo píldora con interpolación suave al parpadear
    final t = blinkProgress.clamp(0.0, 1.0);
    final eyeW = lerpDouble(s * 0.115, s * 0.155, t)!;
    final eyeH = lerpDouble(s * 0.180, s * 0.062, t)!;
    final eyeOffsetX = s * 0.182;
    final eyeCenterY = center.dy + lerpDouble(s * 0.002, s * 0.018, t)!;
    final eyeRadius = Radius.circular(min(eyeW, eyeH) / 2);

    final eyePaint = Paint()
      ..color = _eyeColor
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(center.dx - eyeOffsetX, eyeCenterY),
          width: eyeW,
          height: eyeH,
        ),
        eyeRadius,
      ),
      eyePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(center.dx + eyeOffsetX, eyeCenterY),
          width: eyeW,
          height: eyeH,
        ),
        eyeRadius,
      ),
      eyePaint,
    );

    // 3. Sonrisa en media elipse blanca (forma exacta del avatar original)
    final mouthW = s * 0.235;
    final mouthH = s * 0.098;
    final mouthTop = center.dy + s * 0.145;
    final mouthRect = Rect.fromLTWH(
      center.dx - mouthW / 2,
      mouthTop,
      mouthW,
      mouthH,
    );

    final mouthPath = Path()
      ..moveTo(mouthRect.left, mouthRect.top)
      ..lineTo(mouthRect.right, mouthRect.top)
      ..quadraticBezierTo(
        mouthRect.right - mouthW * 0.06,
        mouthRect.bottom,
        center.dx,
        mouthRect.bottom,
      )
      ..quadraticBezierTo(
        mouthRect.left + mouthW * 0.06,
        mouthRect.bottom,
        mouthRect.left,
        mouthRect.top,
      )
      ..close();

    final mouthPaint = Paint()
      ..color = _mouthColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(mouthPath, mouthPaint);
  }

  @override
  bool shouldRepaint(covariant MidiFacePainter oldDelegate) {
    return oldDelegate.palette != palette ||
        (oldDelegate.blinkProgress - blinkProgress).abs() > 0.001;
  }
}

/// Ícono animado de Midi que parpadea suavemente y adapta su color al modo activo
/// (personal, pacientes o veterinario) sin depender de imágenes rasterizadas.
class MidiBlinkingIcon extends StatefulWidget {
  final double size;

  /// Si se omite, detecta automáticamente el modo activo usando los providers.
  final MidiVariant? variant;

  const MidiBlinkingIcon({
    super.key,
    this.size = 28,
    this.variant,
  });

  @override
  State<MidiBlinkingIcon> createState() => _MidiBlinkingIconState();
}

class _MidiBlinkingIconState extends State<MidiBlinkingIcon>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late final AnimationController _blinkController;
  Timer? _blinkTimer;
  final Random _random = Random();
  bool _disableAnimations = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 90),
      reverseDuration: const Duration(milliseconds: 110),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disabled = MediaQuery.disableAnimationsOf(context);
    _disableAnimations = disabled;
    if (disabled) {
      _blinkTimer?.cancel();
      _blinkTimer = null;
      _blinkController.value = 0.0;
    } else if (_blinkTimer == null || !_blinkTimer!.isActive) {
      _scheduleBlink();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _blinkTimer?.cancel();
      _blinkTimer = null;
    } else if (!_disableAnimations &&
        (_blinkTimer == null || !_blinkTimer!.isActive)) {
      _scheduleBlink();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _blinkTimer?.cancel();
    _blinkController.dispose();
    super.dispose();
  }

  void _scheduleBlink() {
    _blinkTimer?.cancel();
    if (_disableAnimations) return;
    final waitMs = 2200 + _random.nextInt(3800);
    _blinkTimer = Timer(Duration(milliseconds: waitMs), () async {
      if (!mounted || _disableAnimations) return;
      await _blinkController.forward();
      if (!mounted) return;
      await Future<void>.delayed(const Duration(milliseconds: 45));
      if (!mounted) return;
      await _blinkController.reverse();
      if (!mounted) return;
      _scheduleBlink();
    });
  }

  @override
  Widget build(BuildContext context) {
    final effectiveVariant =
        widget.variant ?? MidiVariant.resolve(context, listen: true);

    return AnimatedBuilder(
      animation: _blinkController,
      builder: (_, __) {
        return MidiFaceAvatar(
          size: widget.size,
          variant: effectiveVariant,
          blinkProgress: Curves.easeOutCubic.transform(_blinkController.value),
        );
      },
    );
  }
}
