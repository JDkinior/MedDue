// lib/widgets/reports/animated_progress_widgets.dart
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:meditime/models/tratamiento.dart';

/// Displays a numeric value that smoothly counts/morphs to new targets
/// using tabular figures so digits never jitter horizontally.
///
/// First mount renders [value] immediately (no 0-flicker). Subsequent
/// updates interruptibly interpolate from the current displayed value.
class AnimatedMetricNumber extends StatelessWidget {
  final double value;
  final String Function(double value) formatter;
  final TextStyle? style;
  final Duration duration;
  final Curve curve;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;

  const AnimatedMetricNumber({
    super.key,
    required this.value,
    required this.formatter,
    this.style,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeOutCubic,
    this.maxLines,
    this.overflow,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final effectiveDuration = disableAnimations ? Duration.zero : duration;
    final baseStyle = style ?? DefaultTextStyle.of(context).style;
    final existingFeatures = baseStyle.fontFeatures;
    final mergedFeatures = existingFeatures == null || existingFeatures.isEmpty
        ? const [ui.FontFeature.tabularFigures()]
        : [
            ...existingFeatures,
            if (!existingFeatures.any((f) => f.feature == 'tnum'))
              const ui.FontFeature.tabularFigures(),
          ];
    final effectiveStyle = baseStyle.copyWith(fontFeatures: mergedFeatures);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: value, end: value),
      duration: effectiveDuration,
      curve: curve,
      builder: (context, animatedValue, _) {
        return Text(
          formatter(animatedValue),
          style: effectiveStyle,
          maxLines: maxLines,
          overflow: overflow,
          textAlign: textAlign,
        );
      },
    );
  }
}

class RingSegment {
  final double value;
  final Color color;
  final DoseStatus? status;
  final bool isSelected;
  final bool isDimmed;
  final double presence;

  const RingSegment({
    required this.value,
    required this.color,
    this.status,
    this.isSelected = false,
    this.isDimmed = false,
    this.presence = 1.0,
  });
}

class SegmentRingPainter extends CustomPainter {
  final List<RingSegment> segments;
  final Color trackColor;

  SegmentRingPainter({
    required this.segments,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const strokeWidth = 12.0;
    final radius = (size.width - strokeWidth) / 2;

    // Background track ring
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    final validSegments =
        segments.where((s) => s.value > 0 && s.presence > 0.001).toList();
    if (validSegments.isEmpty) return;

    final double total = validSegments.fold(0.0, (sum, s) => sum + s.value);
    if (total <= 0) return;

    final n = validSegments.length;

    if (n == 1) {
      final seg = validSegments.first;
      final presence = seg.presence.clamp(0.0, 1.0);
      if (seg.isSelected) {
        final glowPaint = Paint()
          ..color = seg.color.withValues(alpha: 0.22 * presence)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth + 2.5
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0)
          ..strokeCap = StrokeCap.round;

        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius),
          -pi / 2,
          2 * pi,
          false,
          glowPaint,
        );
      }

      final Color paintColor = seg.isDimmed
          ? seg.color.withValues(alpha: 0.32 * presence)
          : seg.color.withValues(alpha: seg.color.a * presence);
      final double segStroke = seg.isSelected
          ? strokeWidth + 1.2
          : (seg.isDimmed ? strokeWidth - 0.5 : strokeWidth);

      final paint = Paint()
        ..color = paintColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = segStroke
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        2 * pi,
        false,
        paint,
      );
      return;
    }

    // Gap angle to ensure distinct rounded caps; scales down smoothly with presence
    final capRadiusAngle = (strokeWidth / 2) / radius;
    final gapAngle = (2 * capRadiusAngle) + 0.08;
    final totalGap = validSegments.fold(
      0.0,
      (sum, s) => sum + gapAngle * s.presence.clamp(0.0, 1.0),
    );
    final availableAngle = ((2 * pi) - totalGap).clamp(0.0, 2 * pi);

    double currentAngle = -pi / 2;

    for (final seg in validSegments) {
      final presence = seg.presence.clamp(0.0, 1.0);
      final segGap = gapAngle * presence;
      final fraction = seg.value / total;
      final minSweep = 0.02 * presence;
      final sweepAngle = (fraction * availableAngle).clamp(minSweep, availableAngle);

      if (seg.isSelected) {
        final glowPaint = Paint()
          ..color = seg.color.withValues(alpha: 0.22 * presence)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth + 2.5
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0)
          ..strokeCap = StrokeCap.round;

        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius),
          currentAngle + (segGap / 2),
          sweepAngle,
          false,
          glowPaint,
        );
      }

      final Color paintColor = seg.isDimmed
          ? seg.color.withValues(alpha: 0.32 * presence)
          : seg.color.withValues(alpha: seg.color.a * presence);

      final double segStroke = seg.isSelected
          ? strokeWidth + 1.2
          : (seg.isDimmed ? strokeWidth - 0.5 : strokeWidth);

      final segmentPaint = Paint()
        ..color = paintColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = segStroke
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        currentAngle + (segGap / 2),
        sweepAngle,
        false,
        segmentPaint,
      );

      currentAngle += sweepAngle + segGap;
    }
  }

  @override
  bool shouldRepaint(covariant SegmentRingPainter oldDelegate) {
    if (oldDelegate.segments.length != segments.length ||
        oldDelegate.trackColor != trackColor) {
      return true;
    }
    for (int i = 0; i < segments.length; i++) {
      if (oldDelegate.segments[i].value != segments[i].value ||
          oldDelegate.segments[i].color != segments[i].color ||
          oldDelegate.segments[i].isSelected != segments[i].isSelected ||
          oldDelegate.segments[i].isDimmed != segments[i].isDimmed ||
          oldDelegate.segments[i].presence != segments[i].presence) {
        return true;
      }
    }
    return false;
  }
}

/// Smoothly morphs a [SegmentRingPainter] when segment values, colors,
/// selection states, or segment membership change.
///
/// Interruptible mid-flight: rapid updates snapshot the currently
/// interpolated segments and tween cleanly to the new target.
class AnimatedSegmentRing extends StatefulWidget {
  final List<RingSegment> segments;
  final Color trackColor;
  final GlobalKey? repaintKey;
  final double size;
  final Duration duration;
  final Curve curve;

  const AnimatedSegmentRing({
    super.key,
    required this.segments,
    required this.trackColor,
    this.repaintKey,
    this.size = 105,
    this.duration = const Duration(milliseconds: 320),
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<AnimatedSegmentRing> createState() => _AnimatedSegmentRingState();
}

class _AnimatedSegmentRingState extends State<AnimatedSegmentRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late CurvedAnimation _animation;
  late List<RingSegment> _fromSegments;
  late List<RingSegment> _toSegments;
  bool _disableAnimations = false;

  @override
  void initState() {
    super.initState();
    _fromSegments = List<RingSegment>.from(widget.segments);
    _toSegments = List<RingSegment>.from(widget.segments);
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
      value: 1.0,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _disableAnimations = MediaQuery.disableAnimationsOf(context);
  }

  @override
  void dispose() {
    _animation.dispose();
    _controller.dispose();
    super.dispose();
  }

  bool _segmentsDiffer(List<RingSegment> a, List<RingSegment> b) {
    if (a.length != b.length) return true;
    for (int i = 0; i < a.length; i++) {
      if (a[i].value != b[i].value ||
          a[i].color != b[i].color ||
          a[i].status != b[i].status ||
          a[i].isSelected != b[i].isSelected ||
          a[i].isDimmed != b[i].isDimmed ||
          a[i].presence != b[i].presence) {
        return true;
      }
    }
    return false;
  }

  static int _statusOrder(DoseStatus status) {
    switch (status) {
      case DoseStatus.tomada:
        return 0;
      case DoseStatus.aplazada:
        return 1;
      case DoseStatus.notificada:
        return 2;
      case DoseStatus.omitida:
        return 3;
      case DoseStatus.pendiente:
        return 4;
    }
  }

  List<String> _orderedKeys(
    Map<String, RingSegment> fromMap,
    Map<String, RingSegment> toMap,
  ) {
    final allKeys = <String>{...fromMap.keys, ...toMap.keys};
    final allHaveStatus = allKeys.every((k) {
      final seg = toMap[k] ?? fromMap[k];
      return seg?.status != null;
    });

    if (allHaveStatus) {
      final sorted = allKeys.toList()
        ..sort((a, b) {
          final segA = toMap[a] ?? fromMap[a]!;
          final segB = toMap[b] ?? fromMap[b]!;
          return _statusOrder(segA.status!).compareTo(_statusOrder(segB.status!));
        });
      return sorted;
    }

    // Preserve relative order from `from` and interleave new keys from `to`
    // at their target neighbor positions instead of dumping departing keys at the end.
    final result = <String>[...fromMap.keys];
    final toKeys = toMap.keys.toList();
    for (int i = 0; i < toKeys.length; i++) {
      final key = toKeys[i];
      if (result.contains(key)) continue;
      int insertAt = result.length;
      for (int j = i + 1; j < toKeys.length; j++) {
        final nextIdx = result.indexOf(toKeys[j]);
        if (nextIdx != -1) {
          insertAt = nextIdx;
          break;
        }
      }
      result.insert(insertAt, key);
    }
    return result;
  }

  Map<String, RingSegment> _keyedSegments(List<RingSegment> list) {
    final map = <String, RingSegment>{};
    final counts = <String, int>{};
    for (final seg in list) {
      final base = seg.status != null
          ? 'status_${seg.status!.name}'
          : 'color_${seg.color.toARGB32()}';
      final count = counts[base] ?? 0;
      counts[base] = count + 1;
      final key = count == 0 ? base : '${base}_$count';
      map[key] = seg;
    }
    return map;
  }

  List<RingSegment> _interpolate(
    List<RingSegment> from,
    List<RingSegment> to,
    double t,
  ) {
    if (t >= 1.0) return to;
    if (t <= 0.0) return from;

    final fromMap = _keyedSegments(from);
    final toMap = _keyedSegments(to);

    final fromTotal = from.fold(0.0, (sum, seg) => sum + (seg.value > 0 ? seg.value : 0.0));
    final toTotal = to.fold(0.0, (sum, seg) => sum + (seg.value > 0 ? seg.value : 0.0));

    final keys = _orderedKeys(fromMap, toMap);

    final result = <RingSegment>[];
    for (final key in keys) {
      final a = fromMap[key];
      final b = toMap[key];
      final aFrac = (a != null && fromTotal > 0) ? (a.value / fromTotal) : 0.0;
      final bFrac = (b != null && toTotal > 0) ? (b.value / toTotal) : 0.0;

      if (a != null && b != null) {
        final v = ui.lerpDouble(aFrac, bFrac, t) ?? bFrac;
        final p = (ui.lerpDouble(a.presence, b.presence, t) ?? b.presence).clamp(0.0, 1.0);
        if (v > 0.0005 && p > 0.005) {
          result.add(RingSegment(
            value: v,
            color: Color.lerp(a.color, b.color, t) ?? b.color,
            status: b.status,
            isSelected: b.isSelected,
            isDimmed: b.isDimmed,
            presence: p,
          ));
        }
      } else if (a != null) {
        // Disappearing segment shrinks and fades in place.
        final v = ui.lerpDouble(aFrac, 0.0, t) ?? 0.0;
        final p = (ui.lerpDouble(a.presence, 0.0, t) ?? 0.0).clamp(0.0, 1.0);
        if (v > 0.0005 && p > 0.005) {
          result.add(RingSegment(
            value: v,
            color: a.color,
            status: a.status,
            isSelected: a.isSelected,
            isDimmed: a.isDimmed,
            presence: p,
          ));
        }
      } else if (b != null) {
        // Appearing segment grows and fades in at its canonical position.
        final v = ui.lerpDouble(0.0, bFrac, t) ?? bFrac;
        final p = (ui.lerpDouble(0.0, b.presence, t) ?? b.presence).clamp(0.0, 1.0);
        if (v > 0.0005 && p > 0.005) {
          result.add(RingSegment(
            value: v,
            color: b.color,
            status: b.status,
            isSelected: b.isSelected,
            isDimmed: b.isDimmed,
            presence: p,
          ));
        }
      }
    }
    return result;
  }

  @override
  void didUpdateWidget(covariant AnimatedSegmentRing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.curve != widget.curve) {
      _animation.dispose();
      _animation = CurvedAnimation(parent: _controller, curve: widget.curve);
    }
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
    if (_segmentsDiffer(_toSegments, widget.segments)) {
      _fromSegments = _interpolate(_fromSegments, _toSegments, _animation.value);
      _toSegments = List<RingSegment>.from(widget.segments);
      if (_disableAnimations) {
        _controller.value = 1.0;
      } else {
        _controller.forward(from: 0.0);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: RepaintBoundary(
        key: widget.repaintKey,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, _) {
            final current = _interpolate(
              _fromSegments,
              _toSegments,
              _animation.value,
            );
            return CustomPaint(
              painter: SegmentRingPainter(
                segments: current,
                trackColor: widget.trackColor,
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Smoothly animates a multi-segment horizontal progress bar between
/// dose distributions (taken, missed, notified, snoozed).
class AnimatedSegmentedBar extends StatefulWidget {
  final int tomadas;
  final int omitidas;
  final int notificadas;
  final int aplazadas;
  final int programadas;
  final Color trackColor;
  final Color takenColor;
  final Color missedColor;
  final Color notifiedColor;
  final Color snoozedColor;
  final double height;
  final Duration duration;
  final Curve curve;

  const AnimatedSegmentedBar({
    super.key,
    required this.tomadas,
    required this.omitidas,
    required this.notificadas,
    required this.aplazadas,
    required this.programadas,
    required this.trackColor,
    required this.takenColor,
    required this.missedColor,
    required this.notifiedColor,
    required this.snoozedColor,
    this.height = 6.5,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<AnimatedSegmentedBar> createState() => _AnimatedSegmentedBarState();
}

class _AnimatedSegmentedBarState extends State<AnimatedSegmentedBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late CurvedAnimation _animation;
  late List<double> _fromFractions;
  late List<double> _toFractions;
  bool _disableAnimations = false;

  List<double> _computeFractions(AnimatedSegmentedBar w) {
    final total = w.programadas > 0
        ? w.programadas
        : (w.tomadas + w.omitidas + w.notificadas + w.aplazadas);
    if (total <= 0) return const [0.0, 0.0, 0.0, 0.0];
    return [
      (w.tomadas / total).clamp(0.0, 1.0),
      (w.omitidas / total).clamp(0.0, 1.0),
      (w.notificadas / total).clamp(0.0, 1.0),
      (w.aplazadas / total).clamp(0.0, 1.0),
    ];
  }

  List<double> _currentFractions(double t) {
    return List<double>.generate(
      4,
      (i) => ui.lerpDouble(_fromFractions[i], _toFractions[i], t) ?? _toFractions[i],
    );
  }

  @override
  void initState() {
    super.initState();
    _fromFractions = _computeFractions(widget);
    _toFractions = _fromFractions;
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
      value: 1.0,
    );
    _animation = CurvedAnimation(parent: _controller, curve: widget.curve);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _disableAnimations = MediaQuery.disableAnimationsOf(context);
  }

  @override
  void dispose() {
    _animation.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant AnimatedSegmentedBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
    if (oldWidget.curve != widget.curve) {
      _animation.dispose();
      _animation = CurvedAnimation(parent: _controller, curve: widget.curve);
    }
    final next = _computeFractions(widget);
    bool changed = false;
    for (int i = 0; i < 4; i++) {
      if ((next[i] - _toFractions[i]).abs() > 0.0001) {
        changed = true;
        break;
      }
    }
    if (changed) {
      _fromFractions = _currentFractions(_animation.value);
      _toFractions = next;
      if (_disableAnimations) {
        _controller.value = 1.0;
      } else {
        _controller.forward(from: 0.0);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, _) {
            return CustomPaint(
              painter: _SegmentedBarPainter(
                fractions: _currentFractions(_animation.value),
                colors: [
                  widget.takenColor,
                  widget.missedColor,
                  widget.notifiedColor,
                  widget.snoozedColor,
                ],
                trackColor: widget.trackColor,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SegmentedBarPainter extends CustomPainter {
  final List<double> fractions;
  final List<Color> colors;
  final Color trackColor;

  _SegmentedBarPainter({
    required this.fractions,
    required this.colors,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final radius = Radius.circular(size.height / 2);
    final trackRect = RRect.fromRectAndRadius(Offset.zero & size, radius);
    canvas.drawRRect(trackRect, Paint()..color = trackColor);

    final activeIndices = <int>[];
    for (int i = 0; i < fractions.length; i++) {
      if (fractions[i] > 0.001) activeIndices.add(i);
    }
    if (activeIndices.isEmpty) return;

    canvas.save();
    canvas.clipRRect(trackRect);

    const gap = 1.5;
    double x = 0.0;
    for (int k = 0; k < activeIndices.length; k++) {
      final i = activeIndices[k];
      final rawWidth = fractions[i] * size.width;
      final isLast = k == activeIndices.length - 1;
      final drawWidth = (isLast ? rawWidth : (rawWidth - gap)).clamp(0.0, size.width - x);
      if (drawWidth > 0.0) {
        final rect = Rect.fromLTWH(x, 0, drawWidth, size.height);
        final segRadius = isLast ? radius : Radius.zero;
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            rect,
            topLeft: k == 0 ? radius : Radius.zero,
            bottomLeft: k == 0 ? radius : Radius.zero,
            topRight: segRadius,
            bottomRight: segRadius,
          ),
          Paint()..color = colors[i],
        );
      }
      x += rawWidth;
      if (x >= size.width) break;
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SegmentedBarPainter oldDelegate) {
    if (oldDelegate.trackColor != trackColor) return true;
    for (int i = 0; i < fractions.length; i++) {
      if (oldDelegate.fractions[i] != fractions[i] ||
          oldDelegate.colors[i] != colors[i]) {
        return true;
      }
    }
    return false;
  }
}
