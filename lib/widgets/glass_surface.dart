import 'dart:ui';
import 'package:flutter/material.dart';

/// Modos de renderizado para superficies translúcidas con efecto cristal.
enum GlassMode {
  /// Superficies grandes sin blur (solo recorte y aislamiento de capa).
  fastTranslucent,

  /// Menú desplegable (Drawer) con difuminado real desde el primer frame
  /// (sigma 7, TileMode.mirror) y RepaintBoundary interno para no invalidar
  /// la capa GPU al hacer scroll o tocar ítems.
  drawerBlur,

  /// Modales (BottomSheet, Dialog). Omite BackdropFilter durante la animación
  /// de entrada/salida de la ruta y lo activa únicamente al estabilizarse.
  deferredBlur,

  /// Barras pequeñas y fijas (AppBar, barra inferior, compositor).
  /// Aplica un blur ligero (sigma 7) o lo omite si reduceMotion está activo.
  lightBlur,
}

/// Contenedor centralizado para superficies translúcidas y frosted glass.
/// Optimiza el uso de [BackdropFilter] con sigma reducido, [TileMode.mirror]
/// y un [RepaintBoundary] interno para aislar los repaints del contenido.
class GlassSurface extends StatelessWidget {
  final Widget child;
  final bool useGlass;
  final GlassMode mode;
  final BorderRadius? borderRadius;
  final double? sigma;
  final bool reduceMotion;
  final bool suspendBlur;

  const GlassSurface({
    super.key,
    required this.child,
    required this.useGlass,
    this.mode = GlassMode.lightBlur,
    this.borderRadius,
    this.sigma,
    this.reduceMotion = false,
    this.suspendBlur = false,
  });

  Widget _clip(Widget target) {
    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: target);
    }
    return ClipRect(child: target);
  }

  Widget _buildBlurred(Widget innerChild, double effectiveSigma) {
    return RepaintBoundary(
      child: _clip(
        BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: effectiveSigma,
            sigmaY: effectiveSigma,
            tileMode: TileMode.mirror,
          ),
          child: RepaintBoundary(child: innerChild),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!useGlass) {
      return borderRadius != null
          ? ClipRRect(borderRadius: borderRadius!, child: child)
          : child;
    }

    final disableAnimations =
        reduceMotion || MediaQuery.disableAnimationsOf(context);

    if (mode == GlassMode.fastTranslucent ||
        suspendBlur ||
        disableAnimations) {
      return RepaintBoundary(child: _clip(child));
    }

    if (mode == GlassMode.drawerBlur) {
      return _buildBlurred(child, sigma ?? 7.0);
    }

    if (mode == GlassMode.deferredBlur) {
      final routeAnimation = ModalRoute.of(context)?.animation;
      final effectiveSigma = sigma ?? 8.0;

      if (routeAnimation == null) {
        return _buildBlurred(child, effectiveSigma);
      }

      return AnimatedBuilder(
        animation: routeAnimation,
        child: child,
        builder: (context, innerChild) {
          final status = routeAnimation.status;
          final isAnimating = status == AnimationStatus.forward ||
              status == AnimationStatus.reverse;

          if (isAnimating) {
            return RepaintBoundary(child: _clip(innerChild!));
          }

          return _buildBlurred(innerChild!, effectiveSigma);
        },
      );
    }

    // GlassMode.lightBlur
    return _buildBlurred(child, sigma ?? 7.0);
  }
}
