import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

export 'package:hugeicons/hugeicons.dart';

/// Type alias matching `HugeIcons.strokeRounded*` icon definitions.
typedef AppIconData = List<List<dynamic>>;

/// Drop-in wrapper around [HugeIcon] that:
/// 1. Wraps in `Center(widthFactor: 1.0, heightFactor: 1.0)` so tight parent
///    constraints (e.g., fixed-size circular buttons without `alignment`)
///    never stretch the SVG beyond its intended size.
/// 2. Defaults `size` to `null` so it inherits `IconTheme.of(context).size`
///    (falling back to `24.0`), matching Flutter's built-in `Icon` widget.
class AppIcon extends StatelessWidget {
  final AppIconData icon;
  final Color? color;
  final double? size;
  final double? strokeWidth;
  final bool matchTextDirection;

  const AppIcon({
    super.key,
    required this.icon,
    this.color,
    this.size,
    this.strokeWidth,
    this.matchTextDirection = false,
  });

  @override
  Widget build(BuildContext context) {
    final double effectiveSize = size ?? IconTheme.of(context).size ?? 24.0;
    return Center(
      widthFactor: 1.0,
      heightFactor: 1.0,
      child: HugeIcon(
        icon: icon,
        color: color,
        size: effectiveSize,
        strokeWidth: strokeWidth,
        matchTextDirection: matchTextDirection,
      ),
    );
  }
}
