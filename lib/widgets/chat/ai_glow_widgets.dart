import 'dart:math';

import 'package:flutter/material.dart';

/// Wraps a rounded input container with a luminous, unbroken AI gradient border
/// that rotates smoothly around pill-shaped inputs when [triggerCount] increments,
/// then gracefully fades out.
///
/// Uses an aspect-ratio-corrected [SweepGradient] drawn in a single unbroken
/// `drawRRect` stroke (no segmented overlaps or dotted artifacts, and no angular
/// pinching along wide straight edges).
/// At rest (opacity == 0), painting is a no-op for zero idle overhead.
/// Respects [MediaQuery.disableAnimationsOf].
class AiGlowBorder extends StatefulWidget {
  final Widget child;
  final BorderRadius borderRadius;
  final int triggerCount;
  final bool enabled;
  final Duration duration;
  final double strokeWidth;

  const AiGlowBorder({
    super.key,
    required this.child,
    required this.borderRadius,
    required this.triggerCount,
    this.enabled = true,
    this.duration = const Duration(milliseconds: 1800),
    this.strokeWidth = 1.8,
  });

  @override
  State<AiGlowBorder> createState() => _AiGlowBorderState();
}

class _AiGlowBorderState extends State<AiGlowBorder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _disableAnimations = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
      value: 0.0,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (_disableAnimations && (_controller.isAnimating || _controller.value != 0.0)) {
      _controller.stop();
      _controller.value = 0.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant AiGlowBorder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
    if (!widget.enabled) {
      if (_controller.isAnimating || _controller.value != 0.0) {
        _controller.stop();
        _controller.value = 0.0;
      }
      return;
    }
    if (widget.triggerCount != oldWidget.triggerCount && !_disableAnimations) {
      _controller.forward(from: 0.0);
    }
  }

  double _computeOpacity(double t) {
    if (t <= 0.0 || t >= 1.0) return 0.0;
    if (t < 0.15) {
      return Curves.easeOutCubic.transform(t / 0.15);
    }
    if (t <= 0.65) {
      return 1.0;
    }
    return 1.0 - Curves.easeOutCubic.transform((t - 0.65) / 0.35);
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        child: widget.child,
        builder: (context, child) {
          final t = _controller.value;
          final opacity = widget.enabled ? _computeOpacity(t) : 0.0;
          final radians = Curves.easeOutSine.transform(t) * 2.5 * pi;
          return CustomPaint(
            foregroundPainter: _AiGlowBorderPainter(
              borderRadius: widget.borderRadius,
              radians: radians,
              opacity: opacity,
              strokeWidth: widget.strokeWidth,
            ),
            child: child,
          );
        },
      ),
    );
  }
}

class _EllipticalSweepTransform extends GradientTransform {
  final double radians;

  const _EllipticalSweepTransform(this.radians);

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    final minSide = min(bounds.width, bounds.height);
    if (minSide <= 0) return null;
    final cx = bounds.center.dx;
    final cy = bounds.center.dy;
    final sx = bounds.width / minSide;
    final sy = bounds.height / minSide;
    return Matrix4.translationValues(cx, cy, 0.0) *
        Matrix4.diagonal3Values(sx, sy, 1.0) *
        Matrix4.rotationZ(radians) *
        Matrix4.translationValues(-cx, -cy, 0.0);
  }
}

class _AiGlowBorderPainter extends CustomPainter {
  final BorderRadius borderRadius;
  final double radians;
  final double opacity;
  final double strokeWidth;

  const _AiGlowBorderPainter({
    required this.borderRadius,
    required this.radians,
    required this.opacity,
    required this.strokeWidth,
  });

  List<Color> _buildColors(double scale) {
    return [
      const Color(0xFF38BDF8).withValues(alpha: 0.35 * scale),
      const Color(0xFF3B82F6).withValues(alpha: 0.95 * scale),
      const Color(0xFF8B5CF6).withValues(alpha: 1.00 * scale),
      const Color(0xFFD946EF).withValues(alpha: 0.92 * scale),
      const Color(0xFF06B6D4).withValues(alpha: 0.85 * scale),
      const Color(0xFF38BDF8).withValues(alpha: 0.35 * scale),
    ];
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (opacity <= 0.001 || size.isEmpty) return;

    final rect = Offset.zero & size;
    final inset = strokeWidth / 2;
    final rrect = borderRadius.toRRect(rect).deflate(inset);
    final transform = _EllipticalSweepTransform(radians);

    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth + 2.4
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.5)
      ..shader = SweepGradient(
        transform: transform,
        colors: _buildColors(opacity * 0.36),
      ).createShader(rect);
    canvas.drawRRect(rrect, glowPaint);

    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..shader = SweepGradient(
        transform: transform,
        colors: _buildColors(opacity),
      ).createShader(rect);
    canvas.drawRRect(rrect, borderPaint);
  }

  @override
  bool shouldRepaint(covariant _AiGlowBorderPainter oldDelegate) {
    return oldDelegate.radians != radians ||
        oldDelegate.opacity != opacity ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.borderRadius != borderRadius;
  }
}
