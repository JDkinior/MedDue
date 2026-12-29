import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Captura el contenido detrás del Drawer una sola vez en baja resolución y
/// lo pre-difumina fuera del loop de renderizado usando `saveLayer`, logrando
/// un efecto frosted glass real y cremoso a 60/120 FPS sin `BackdropFilter`.
Future<ui.Image?> captureBlurredBackdrop(
  GlobalKey boundaryKey, {
  double pixelRatio = 0.22,
  double blurSigma = 5.5,
}) async {
  // Esperar al fin del frame actual para evitar `debugNeedsPaint == true`
  // sin acceder a propiedades exclusivas de modo debug.
  await WidgetsBinding.instance.endOfFrame;

  final renderObject = boundaryKey.currentContext?.findRenderObject();
  if (renderObject is! RenderRepaintBoundary) return null;

  ui.Image? rawImage;
  try {
    rawImage = await renderObject.toImage(pixelRatio: pixelRatio);
    final width = rawImage.width;
    final height = rawImage.height;
    if (width <= 0 || height <= 0) {
      rawImage.dispose();
      return null;
    }

    final bounds = Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble());
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, bounds);

    canvas.saveLayer(
      bounds,
      Paint()
        ..imageFilter = ui.ImageFilter.blur(
          sigmaX: blurSigma,
          sigmaY: blurSigma,
          tileMode: TileMode.mirror,
        ),
    );
    canvas.drawImage(
      rawImage,
      Offset.zero,
      Paint()..filterQuality = FilterQuality.high,
    );
    canvas.restore();

    final picture = recorder.endRecording();
    final blurred = await picture.toImage(width, height);
    picture.dispose();
    rawImage.dispose();
    return blurred;
  } catch (e) {
    debugPrint('FrostedDrawerBackdrop capture failed: $e');
    rawImage?.dispose();
    return null;
  }
}

/// Fondo frosted glass pre-horneado para Drawers.
/// Mantiene la imagen de fondo alineada con la pantalla mientras el Drawer se
/// desliza, eliminando por completo los saltos/cortes de `BackdropFilter`.
class FrostedDrawerBackdrop extends StatefulWidget {
  final ValueListenable<ui.Image?>? backdropImage;
  final VoidCallback? onRequestCapture;
  final bool useGlass;
  final Color tintColor;
  final Color fallbackTintColor;
  final Widget child;

  const FrostedDrawerBackdrop({
    super.key,
    required this.useGlass,
    required this.tintColor,
    required this.fallbackTintColor,
    required this.child,
    this.backdropImage,
    this.onRequestCapture,
  });

  @override
  State<FrostedDrawerBackdrop> createState() => _FrostedDrawerBackdropState();
}

class _FrostedDrawerBackdropState extends State<FrostedDrawerBackdrop> {
  @override
  void initState() {
    super.initState();
    if (widget.useGlass && widget.backdropImage?.value == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onRequestCapture?.call();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.useGlass) {
      return widget.child;
    }

    final screenSize = MediaQuery.sizeOf(context);
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final baseColor = Theme.of(context).scaffoldBackgroundColor;
    final listenable = widget.backdropImage;

    return ClipRect(
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          if (listenable != null)
            Positioned.fill(
              child: ValueListenableBuilder<ui.Image?>(
                valueListenable: listenable,
                builder: (_, image, __) {
                  if (image == null) {
                    return ColoredBox(color: widget.fallbackTintColor);
                  }
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      CustomPaint(
                        painter: _StaticBlurredBackdropPainter(
                          image: image,
                          screenSize: screenSize,
                          devicePixelRatio: dpr,
                          baseColor: baseColor,
                        ),
                      ),
                      ColoredBox(color: widget.tintColor),
                    ],
                  );
                },
              ),
            )
          else
            Positioned.fill(
              child: ColoredBox(color: widget.fallbackTintColor),
            ),
          RepaintBoundary(child: widget.child),
        ],
      ),
    );
  }
}

class _StaticBlurredBackdropPainter extends CustomPainter {
  final ui.Image image;
  final Size screenSize;
  final double devicePixelRatio;
  final Color baseColor;

  const _StaticBlurredBackdropPainter({
    required this.image,
    required this.screenSize,
    required this.devicePixelRatio,
    required this.baseColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = baseColor,
    );

    final matrix = canvas.getTransform();
    final tx = matrix[12] / (devicePixelRatio == 0 ? 1.0 : devicePixelRatio);
    final ty = matrix[13] / (devicePixelRatio == 0 ? 1.0 : devicePixelRatio);

    final src = Rect.fromLTWH(
      0,
      0,
      image.width.toDouble(),
      image.height.toDouble(),
    );
    final dst = Rect.fromLTWH(
      -tx,
      -ty,
      screenSize.width,
      screenSize.height,
    );
    final paint = Paint()..filterQuality = FilterQuality.high;
    canvas.drawImageRect(image, src, dst, paint);
  }

  @override
  bool shouldRepaint(covariant _StaticBlurredBackdropPainter oldDelegate) =>
      oldDelegate.image != image ||
      oldDelegate.screenSize != screenSize ||
      oldDelegate.devicePixelRatio != devicePixelRatio ||
      oldDelegate.baseColor != baseColor;
}
