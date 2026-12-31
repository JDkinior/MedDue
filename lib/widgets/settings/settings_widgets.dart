import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/core/app_icons.dart';

/// Cabecera explicativa unificada para todas las páginas de Opciones.
/// Proporciona contexto claro sobre la función de la pantalla, un icono temático,
/// una insignia opcional de estado y soporte para un control principal (ej. Switch).
class SettingsPageHeader extends StatelessWidget {
  final String title;
  final String description;
  final AppIconData icon;
  final Color? color;
  final Color? accentColor;
  final String? statusBadge;
  final String? badgeText;
  final Color? statusBadgeColor;
  final Color? badgeColor;
  final Widget? trailing;
  final Widget? trailingControl;
  final Widget? bottomChild;

  const SettingsPageHeader({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    this.color,
    this.accentColor,
    this.statusBadge,
    this.badgeText,
    this.statusBadgeColor,
    this.badgeColor,
    this.trailing,
    this.trailingControl,
    this.bottomChild,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final isDark = palette.isDark;
    final prefNotifier = context.watch<PreferenceNotifier>();
    final hasBorder = prefNotifier.showCardBorder || prefNotifier.highContrast;
    final effectiveColor = color ?? accentColor ?? palette.primaryColor;
    final effectiveBadge = statusBadge ?? badgeText;
    final effectiveBadgeColor =
        statusBadgeColor ?? badgeColor ?? effectiveColor;
    final effectiveTrailing = trailing ?? trailingControl;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            effectiveColor.withValues(alpha: isDark ? 0.18 : 0.10),
            effectiveColor.withValues(alpha: isDark ? 0.08 : 0.03),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: hasBorder
            ? Border.all(
                color: effectiveColor.withValues(alpha: 0.45),
                width: 1.5,
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: effectiveColor.withValues(alpha: isDark ? 0.25 : 0.15),
                  shape: BoxShape.circle,
                ),
                child: AppIcon(
icon: icon,
color: effectiveColor,
size: 24,
),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: palette.primaryTextColor,
                              height: 1.2,
                            ),
                          ),
                        ),
                        if (effectiveBadge != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: effectiveBadgeColor
                                  .withValues(alpha: isDark ? 0.25 : 0.14),
                              borderRadius: BorderRadius.circular(12),
                              border: hasBorder
                                  ? Border.all(
                                      color: effectiveBadgeColor
                                          .withValues(alpha: 0.3),
                                    )
                                  : null,
                            ),
                            child: Text(
                              effectiveBadge,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: effectiveBadgeColor,
                              ),
                            ),
                          ),
                        ],
                        if (effectiveTrailing != null) ...[
                          const SizedBox(width: 8),
                          effectiveTrailing,
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 13,
                        color: palette.secondaryTextColor,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (bottomChild != null) ...[
            const SizedBox(height: 14),
            bottomChild!,
          ],
        ],
      ),
    );
  }
}

/// Encabezado de sección estándar para agrupar tarjetas de configuración.
class SettingsSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final AppIconData? icon;
  final bool isDestructive;
  final Widget? trailing;
  final double topPadding;

  const SettingsSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.isDestructive = false,
    this.trailing,
    this.topPadding = 6.0,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final titleColor =
        isDestructive ? AppTheme.errorColor : palette.primaryTextColor;

    return Padding(
      padding: EdgeInsets.only(left: 4, right: 4, top: topPadding, bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (icon != null) ...[
            AppIcon(
              icon: icon!,
              size: 18,
              color: isDestructive ? AppTheme.errorColor : palette.primaryColor,
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
                if (subtitle != null && subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: palette.secondaryTextColor,
                      height: 1.3,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 8),
            trailing!,
          ],
        ],
      ),
    );
  }
}

/// Contenedor de tarjeta unificado para bloques de opciones (como selectores visuales o vistas previas).
class SettingsCardWrapper extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final AppIconData? leadingIcon;
  final Color? iconColor;
  final Widget? trailingHeader;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  const SettingsCardWrapper({
    super.key,
    this.title,
    this.subtitle,
    this.leadingIcon,
    this.iconColor,
    this.trailingHeader,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.only(bottom: 14),
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final prefNotifier = context.watch<PreferenceNotifier>();
    final showBorder = prefNotifier.showCardBorder || prefNotifier.highContrast;
    final effectiveIconColor = iconColor ?? palette.primaryColor;

    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: palette.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: showBorder ? palette.borderColor : Colors.transparent,
          width: showBorder ? 1.2 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (leadingIcon != null) ...[
                  Container(
                    width: 38,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: effectiveIconColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: AppIcon(
                      icon: leadingIcon!,
                      color: effectiveIconColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title!,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: palette.primaryTextColor,
                        ),
                      ),
                      if (subtitle != null && subtitle!.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Text(
                          subtitle!,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: palette.secondaryTextColor,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailingHeader != null) ...[
                  const SizedBox(width: 8),
                  trailingHeader!,
                ],
              ],
            ),
            const SizedBox(height: 16),
          ],
          child,
        ],
      ),
    );
  }
}

/// Tarjeta unificada con interruptor (Switch) para activar o desactivar preferencias.
class SettingsSwitchTileCard extends StatelessWidget {
  final String title;
  final String description;
  final AppIconData icon;
  final Color? iconColor;
  final Color? activeColor;
  final bool value;
  final bool enabled;
  final ValueChanged<bool>? onChanged;
  final EdgeInsetsGeometry margin;

  const SettingsSwitchTileCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    this.iconColor,
    this.activeColor,
    required this.value,
    this.enabled = true,
    required this.onChanged,
    this.margin = const EdgeInsets.only(bottom: 12),
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final prefNotifier = context.watch<PreferenceNotifier>();
    final showBorder = prefNotifier.showCardBorder || prefNotifier.highContrast;
    final effectiveColor = activeColor ?? iconColor ?? palette.primaryColor;
    final isEnabled = enabled && onChanged != null;

    return Opacity(
      opacity: isEnabled ? 1.0 : 0.55,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: margin,
        decoration: BoxDecoration(
          color: palette.cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: showBorder ? palette.borderColor : Colors.transparent,
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.025),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          child: SwitchListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            secondary: Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: value
                    ? effectiveColor.withValues(alpha: 0.14)
                    : Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest
                        .withValues(alpha: 0.45),
                shape: BoxShape.circle,
              ),
              child: AppIcon(
icon: icon,
color: value ? effectiveColor : palette.secondaryTextColor,
size: 22,
),
            ),
            title: Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: palette.primaryTextColor,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(
                description,
                style: TextStyle(
                  fontSize: 12.5,
                  color: palette.secondaryTextColor,
                  height: 1.35,
                ),
              ),
            ),
            value: value,
            activeThumbColor: effectiveColor,
            onChanged: isEnabled ? onChanged : null,
          ),
        ),
      ),
    );
  }
}

/// Tarjeta de acción o navegación unificada (para abrir sub-páginas, diálogos o selectores).
class SettingsActionTileCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final AppIconData icon;
  final Color? iconColor;
  final VoidCallback? onTap;
  final Widget? trailing;
  final String? statusBadge;
  final Color? statusBadgeColor;
  final bool isPro;
  final bool isDestructive;
  final EdgeInsetsGeometry margin;

  const SettingsActionTileCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.iconColor,
    this.onTap,
    this.trailing,
    this.statusBadge,
    this.statusBadgeColor,
    this.isPro = false,
    this.isDestructive = false,
    this.margin = const EdgeInsets.only(bottom: 12),
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final prefNotifier = context.watch<PreferenceNotifier>();
    final showBorder = prefNotifier.showCardBorder || prefNotifier.highContrast;
    final effectiveIconColor = isDestructive
        ? AppTheme.errorColor
        : (iconColor ?? palette.primaryColor);
    final effectiveBadgeColor = statusBadgeColor ?? effectiveIconColor;

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: palette.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDestructive && showBorder
              ? AppTheme.errorColor.withValues(alpha: 0.35)
              : (showBorder ? palette.borderColor : Colors.transparent),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: effectiveIconColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: AppIcon(
icon: icon,
color: effectiveIconColor,
size: 22,
),
                ),
                const SizedBox(width: 14),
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
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: isDestructive
                                    ? AppTheme.errorColor
                                    : palette.primaryTextColor,
                              ),
                            ),
                          ),
                          if (isPro) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2.5,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF2563EB),
                                    Color(0xFF7C3AED),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'PRO',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                          if (statusBadge != null &&
                              statusBadge!.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2.5,
                              ),
                              decoration: BoxDecoration(
                                color: effectiveBadgeColor.withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                statusBadge!,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.bold,
                                  color: effectiveBadgeColor,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: palette.secondaryTextColor,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                trailing ??
                    AppIcon(
icon: HugeIcons.strokeRoundedArrowRight01,
color: isDestructive
                          ? AppTheme.errorColor.withValues(alpha: 0.7)
                          : palette.secondaryTextColor,
),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Tarjeta de selección única tipo radio unificada (usada en Idioma, Modo Cuidador, Modo Animales).
class SettingsRadioOptionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? description;
  final AppIconData? icon;
  final Widget? leadingWidget;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? color;
  final Color? activeColor;
  final EdgeInsetsGeometry margin;
  final String? badgeText;
  final bool isLocked;

  const SettingsRadioOptionCard({
    super.key,
    required this.title,
    this.subtitle,
    this.description,
    this.icon,
    this.leadingWidget,
    required this.isSelected,
    required this.onTap,
    this.color,
    this.activeColor,
    this.margin = const EdgeInsets.only(bottom: 12),
    this.badgeText,
    this.isLocked = false,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final prefNotifier = context.watch<PreferenceNotifier>();
    final showBorder = prefNotifier.showCardBorder || prefNotifier.highContrast;
    final effectiveColor = color ?? activeColor ?? palette.primaryColor;
    final effectiveSubtitle = subtitle ?? description ?? '';

    return Container(
      margin: margin,
      child: Material(
        color: Colors.transparent,
        child: Semantics(
          button: true,
          selected: isSelected,
          label: '$title, $effectiveSubtitle',
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: isSelected
                    ? effectiveColor.withValues(alpha: 0.04)
                    : palette.cardColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isSelected
                      ? effectiveColor
                      : (showBorder
                          ? palette.borderColor
                          : Colors.transparent),
                  width: isSelected ? 2.0 : 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.025),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? effectiveColor.withValues(alpha: 0.14)
                          : Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest
                              .withValues(alpha: 0.45),
                      shape: BoxShape.circle,
                    ),
                    child: leadingWidget ??
                        AppIcon(
icon: icon ?? HugeIcons.strokeRoundedCheckmarkCircle01,
color: isSelected
                              ? effectiveColor
                              : palette.secondaryTextColor,
size: 22,
),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Opacity(
                      opacity: isLocked ? 0.72 : 1.0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? effectiveColor
                                      : palette.primaryTextColor,
                                ),
                              ),
                              if (badgeText != null && badgeText!.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: effectiveColor.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    badgeText!,
                                    style: TextStyle(
                                      fontSize: 10.2,
                                      fontWeight: FontWeight.w800,
                                      color: effectiveColor,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          if (effectiveSubtitle.isNotEmpty) ...[
                            const SizedBox(height: 3),
                            Text(
                              effectiveSubtitle,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: palette.secondaryTextColor,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  if (isLocked)
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: effectiveColor.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: AppIcon(
                        icon: HugeIcons.strokeRoundedCrown,
                        color: effectiveColor,
                        size: 15,
                      ),
                    )
                  else
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected ? effectiveColor : Colors.transparent,
                        border: Border.all(
                          color: isSelected
                              ? effectiveColor
                              : Colors.grey.shade400,
                          width: 2,
                        ),
                      ),
                      child: isSelected
                          ? const AppIcon(
                              icon: HugeIcons.strokeRoundedTick02,
                              color: Colors.white,
                              size: 15,
                            )
                          : null,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Tarjeta visual en cuadrícula (2 o 3 columnas) para opciones con vista previa gráfica.
class SettingsVisualOptionCard extends StatelessWidget {
  final Widget preview;
  final String title;
  final String subtitle;
  final bool isSelected;
  final Color? selectedColor;
  final VoidCallback onTap;

  const SettingsVisualOptionCard({
    super.key,
    required this.preview,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    this.selectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final showCardBorder = AppTheme.showCardBorderOf(context);
    final effectiveColor = selectedColor ?? palette.primaryColor;
    final cardBorder = isSelected
        ? Border.all(color: effectiveColor, width: 2)
        : (showCardBorder
            ? Border.all(
                color: palette.borderColor,
                width: palette.highContrast ? 1.5 : 1.0,
              )
            : null);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? effectiveColor.withValues(alpha: 0.05)
                : palette.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: cardBorder,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 46,
                child: Center(child: preview),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13.5,
                  color:
                      isSelected ? effectiveColor : palette.primaryTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 10.5,
                  color: palette.secondaryTextColor,
                  height: 1.15,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),
              Container(
                width: 19,
                height: 19,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? effectiveColor : Colors.transparent,
                  border: Border.all(
                    color: isSelected ? effectiveColor : Colors.grey.shade400,
                    width: isSelected ? 0 : 2,
                  ),
                ),
                child: isSelected
                    ? const AppIcon(
icon: HugeIcons.strokeRoundedTick02,
color: Colors.white,
size: 12,
)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
