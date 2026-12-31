import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:meditime/core/constants.dart';
import 'package:meditime/notifiers/preference_notifier.dart';

/// Semantic theme variant driven by the active app mode.
enum AppThemeVariant {
  standard,
  animal,
  caregiver;

  /// Resolves the active variant with strict mutual exclusivity.
  static AppThemeVariant resolve({
    required bool isAnimalMode,
    required bool isCaregiverMode,
  }) {
    if (isAnimalMode) return AppThemeVariant.animal;
    if (isCaregiverMode) return AppThemeVariant.caregiver;
    return AppThemeVariant.standard;
  }
}

/// Immutable design-token extension registered on [ThemeData].
///
/// Widgets should prefer `AppTheme.of(context)` so they rebuild automatically
/// when the active brightness, contrast, or mode variant changes (even inside
/// `AutomaticKeepAliveClientMixin` subtrees).
@immutable
class AppThemePalette extends ThemeExtension<AppThemePalette> {
  final bool isDark;
  final bool highContrast;
  final bool showCardBorder;
  final bool largeButtons;
  final AppThemeVariant variant;

  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final Color primaryTextColor;
  final Color secondaryTextColor;
  final Color surfaceColor;
  final Color cardColor;
  final Color borderColor;

  final LinearGradient primaryGradient;
  final LinearGradient headerGradient;
  final LinearGradient buttonGradient;
  final List<BoxShadow> cardShadow;

  final Color drawerIconColor;
  final Color drawerIconBgColor;

  const AppThemePalette({
    required this.isDark,
    required this.highContrast,
    this.showCardBorder = false,
    this.largeButtons = false,
    required this.variant,
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.primaryTextColor,
    required this.secondaryTextColor,
    required this.surfaceColor,
    required this.cardColor,
    required this.borderColor,
    required this.primaryGradient,
    required this.headerGradient,
    required this.buttonGradient,
    required this.cardShadow,
    required this.drawerIconColor,
    required this.drawerIconBgColor,
  });

  bool get isAnimalMode => variant == AppThemeVariant.animal;
  bool get isCaregiverMode => variant == AppThemeVariant.caregiver;

  @override
  AppThemePalette copyWith({
    bool? isDark,
    bool? highContrast,
    bool? showCardBorder,
    bool? largeButtons,
    AppThemeVariant? variant,
    Color? primaryColor,
    Color? secondaryColor,
    Color? backgroundColor,
    Color? primaryTextColor,
    Color? secondaryTextColor,
    Color? surfaceColor,
    Color? cardColor,
    Color? borderColor,
    LinearGradient? primaryGradient,
    LinearGradient? headerGradient,
    LinearGradient? buttonGradient,
    List<BoxShadow>? cardShadow,
    Color? drawerIconColor,
    Color? drawerIconBgColor,
  }) {
    return AppThemePalette(
      isDark: isDark ?? this.isDark,
      highContrast: highContrast ?? this.highContrast,
      showCardBorder: showCardBorder ?? this.showCardBorder,
      largeButtons: largeButtons ?? this.largeButtons,
      variant: variant ?? this.variant,
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      primaryTextColor: primaryTextColor ?? this.primaryTextColor,
      secondaryTextColor: secondaryTextColor ?? this.secondaryTextColor,
      surfaceColor: surfaceColor ?? this.surfaceColor,
      cardColor: cardColor ?? this.cardColor,
      borderColor: borderColor ?? this.borderColor,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      headerGradient: headerGradient ?? this.headerGradient,
      buttonGradient: buttonGradient ?? this.buttonGradient,
      cardShadow: cardShadow ?? this.cardShadow,
      drawerIconColor: drawerIconColor ?? this.drawerIconColor,
      drawerIconBgColor: drawerIconBgColor ?? this.drawerIconBgColor,
    );
  }

  @override
  AppThemePalette lerp(ThemeExtension<AppThemePalette>? other, double t) {
    if (other is! AppThemePalette) return this;
    return AppThemePalette(
      isDark: t < 0.5 ? isDark : other.isDark,
      highContrast: t < 0.5 ? highContrast : other.highContrast,
      showCardBorder: t < 0.5 ? showCardBorder : other.showCardBorder,
      largeButtons: t < 0.5 ? largeButtons : other.largeButtons,
      variant: t < 0.5 ? variant : other.variant,
      primaryColor: Color.lerp(primaryColor, other.primaryColor, t) ?? other.primaryColor,
      secondaryColor: Color.lerp(secondaryColor, other.secondaryColor, t) ?? other.secondaryColor,
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t) ?? other.backgroundColor,
      primaryTextColor: Color.lerp(primaryTextColor, other.primaryTextColor, t) ?? other.primaryTextColor,
      secondaryTextColor: Color.lerp(secondaryTextColor, other.secondaryTextColor, t) ?? other.secondaryTextColor,
      surfaceColor: Color.lerp(surfaceColor, other.surfaceColor, t) ?? other.surfaceColor,
      cardColor: Color.lerp(cardColor, other.cardColor, t) ?? other.cardColor,
      borderColor: Color.lerp(borderColor, other.borderColor, t) ?? other.borderColor,
      primaryGradient: LinearGradient.lerp(primaryGradient, other.primaryGradient, t) ?? other.primaryGradient,
      headerGradient: LinearGradient.lerp(headerGradient, other.headerGradient, t) ?? other.headerGradient,
      buttonGradient: LinearGradient.lerp(buttonGradient, other.buttonGradient, t) ?? other.buttonGradient,
      cardShadow: BoxShadow.lerpList(cardShadow, other.cardShadow, t) ?? other.cardShadow,
      drawerIconColor: Color.lerp(drawerIconColor, other.drawerIconColor, t) ?? other.drawerIconColor,
      drawerIconBgColor: Color.lerp(drawerIconBgColor, other.drawerIconBgColor, t) ?? other.drawerIconBgColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AppThemePalette &&
        isDark == other.isDark &&
        highContrast == other.highContrast &&
        showCardBorder == other.showCardBorder &&
        largeButtons == other.largeButtons &&
        variant == other.variant &&
        primaryColor == other.primaryColor &&
        secondaryColor == other.secondaryColor &&
        backgroundColor == other.backgroundColor &&
        primaryTextColor == other.primaryTextColor &&
        secondaryTextColor == other.secondaryTextColor &&
        surfaceColor == other.surfaceColor &&
        cardColor == other.cardColor &&
        borderColor == other.borderColor &&
        primaryGradient == other.primaryGradient &&
        headerGradient == other.headerGradient &&
        buttonGradient == other.buttonGradient &&
        listEquals(cardShadow, other.cardShadow) &&
        drawerIconColor == other.drawerIconColor &&
        drawerIconBgColor == other.drawerIconBgColor;
  }

  @override
  int get hashCode => Object.hash(
        isDark,
        highContrast,
        showCardBorder,
        largeButtons,
        variant,
        primaryColor,
        secondaryColor,
        backgroundColor,
        primaryTextColor,
        secondaryTextColor,
        surfaceColor,
        cardColor,
        borderColor,
        primaryGradient,
        headerGradient,
        buttonGradient,
        Object.hashAll(cardShadow),
        drawerIconColor,
        drawerIconBgColor,
      );
}

/// Enhanced application theme with better organization and consistency.
///
/// This class provides a centralized theme configuration for the entire application,
/// ensuring consistent styling across all screens and components.
class AppTheme {
  // Private constructor to prevent instantiation
  AppTheme._();

  // -------------------
  // Color Palette
  // -------------------

  static AppThemePalette _currentPalette = resolvePalette(isDark: false);

  /// Returns the currently cached global palette.
  static AppThemePalette get currentPalette => _currentPalette;

  /// Returns the reactive [AppThemePalette] attached to the nearest [Theme],
  /// falling back to [currentPalette] if none is registered.
  static AppThemePalette of(BuildContext context) =>
      Theme.of(context).extension<AppThemePalette>() ?? _currentPalette;

  /// Reactive check for whether cards, sheets, and dialogs should display borders.
  /// Respects both `showCardBorder` and `highContrast` from either `AppThemePalette`
  /// or `PreferenceNotifier` (safe when only one is mounted in tests).
  static bool showCardBorderOf(BuildContext context) {
    final palette = of(context);
    bool fromPrefs = false;
    try {
      fromPrefs = context.select<PreferenceNotifier, bool>(
        (p) => p.showCardBorder || p.highContrast,
      );
    } catch (_) {}
    return palette.showCardBorder || palette.highContrast || fromPrefs;
  }

  /// Reactive check for whether enlarged touch targets are enabled.
  static bool largeButtonsOf(BuildContext context) {
    final palette = of(context);
    bool fromPrefs = false;
    try {
      fromPrefs = context.select<PreferenceNotifier, bool>((p) => p.largeButtons);
    } catch (_) {}
    return palette.largeButtons || fromPrefs;
  }

  /// Standardized border for cards/tiles across the entire app.
  static Border? cardBorderOf(BuildContext context) {
    if (!showCardBorderOf(context)) return null;
    final palette = of(context);
    return Border.all(
      color: palette.borderColor,
      width: palette.highContrast ? 1.5 : 1.0,
    );
  }

  /// Standardized [BorderSide] for cards/dialogs.
  static BorderSide cardBorderSideOf(BuildContext context) {
    if (!showCardBorderOf(context)) return BorderSide.none;
    final palette = of(context);
    return BorderSide(
      color: palette.borderColor,
      width: palette.highContrast ? 1.5 : 1.0,
    );
  }

  /// Standardized border color for frosted-glass or classic bottom sheets & dialogs.
  /// Guarantees `showCardBorder` / `highContrast` remain clearly visible even in
  /// Modern frosted-glass mode.
  static Color sheetBorderColorOf(BuildContext context, {required bool useGlass}) {
    final palette = of(context);
    if (showCardBorderOf(context)) {
      return palette.borderColor;
    }
    if (useGlass) {
      return palette.isDark
          ? Colors.white.withValues(alpha: 0.14)
          : Colors.white.withValues(alpha: 0.55);
    }
    return Colors.transparent;
  }

  /// Pure, deterministic palette factory for any brightness/contrast/mode combination.
  static AppThemePalette resolvePalette({
    required bool isDark,
    bool highContrast = false,
    bool showCardBorder = false,
    bool largeButtons = false,
    bool isAnimalMode = false,
    bool isCaregiverMode = false,
  }) {
    final variant = AppThemeVariant.resolve(
      isAnimalMode: isAnimalMode,
      isCaregiverMode: isCaregiverMode,
    );

    final Color resolvedPrimary;
    final Color resolvedSecondary;
    final Color primaryGradientEnd;
    final Color headerGradientEnd;
    final Color buttonGradientStart;

    switch (variant) {
      case AppThemeVariant.animal:
        resolvedPrimary = const Color(0xFF389E6A); // Verde salvia suave / crema menta
        resolvedSecondary = const Color(0xFF52B788);
        primaryGradientEnd = const Color(0xFF58BA8B);
        headerGradientEnd = const Color(0xFF4DB080);
        buttonGradientStart = const Color(0xFF52B788);
      case AppThemeVariant.caregiver:
        resolvedPrimary = const Color(0xFF8B62D4); // Morado lavanda suave / crema lila
        resolvedSecondary = const Color(0xFFA582E2);
        primaryGradientEnd = const Color(0xFFA685E2);
        headerGradientEnd = const Color(0xFF9D7AE0);
        buttonGradientStart = const Color(0xFFA582E2);
      case AppThemeVariant.standard:
        resolvedPrimary = const Color(0xFF004AC6); // Azul institucional
        resolvedSecondary = const Color(0xFF006C49);
        primaryGradientEnd = const Color(0xFF2563EB);
        headerGradientEnd = const Color(0xFF2563EB);
        buttonGradientStart = const Color.fromARGB(255, 73, 194, 255);
    }

    final Color resolvedBackground;
    final Color resolvedPrimaryText;
    final Color resolvedSecondaryText;
    final Color resolvedSurface;
    final Color resolvedCard;
    final Color resolvedBorder;

    if (highContrast) {
      resolvedBackground = isDark ? const Color(0xFF000000) : const Color(0xFFFFFFFF);
      resolvedPrimaryText = isDark ? const Color(0xFFFFFFFF) : const Color(0xFF000000);
      resolvedSecondaryText = isDark ? const Color(0xFFCCCCCC) : const Color(0xFF333333);
      resolvedSurface = isDark ? const Color(0xFF16181F) : const Color(0xFFF0F0F0);
      resolvedCard = isDark ? const Color(0xFF1F232D) : const Color(0xFFFFFFFF);
      resolvedBorder = isDark ? const Color(0xFF444444) : const Color(0xFFBBBBBB);
    } else {
      switch (variant) {
        case AppThemeVariant.animal:
          resolvedBackground = isDark ? const Color(0xFF101713) : const Color(0xFFF9FAF5);
          resolvedPrimaryText = isDark ? const Color(0xFFE8EFEA) : const Color(0xFF1B3124);
          resolvedSecondaryText = isDark ? const Color(0xFF98ACA0) : const Color(0xFF536E5D);
          resolvedSurface = isDark ? const Color(0xFF17231B) : const Color(0xFFEFF5ED);
          resolvedCard = isDark ? const Color(0xFF1F2E24) : Colors.white;
          resolvedBorder = isDark ? const Color(0xFF2C3E33) : const Color(0xFFDFECE1);
        case AppThemeVariant.caregiver:
          resolvedBackground = isDark ? const Color(0xFF14111B) : const Color(0xFFFAF8F5);
          resolvedPrimaryText = isDark ? const Color(0xFFF3EEF9) : const Color(0xFF281E35);
          resolvedSecondaryText = isDark ? const Color(0xFFADA2BD) : const Color(0xFF645576);
          resolvedSurface = isDark ? const Color(0xFF1D1825) : const Color(0xFFF4EEF8);
          resolvedCard = isDark ? const Color(0xFF262031) : Colors.white;
          resolvedBorder = isDark ? const Color(0xFF3A314A) : const Color(0xFFEAE2F3);
        case AppThemeVariant.standard:
          resolvedBackground = isDark ? const Color(0xFF111318) : const Color(0xFFF8F9FF);
          resolvedPrimaryText = isDark ? const Color(0xFFE2E2E9) : const Color(0xFF0B1C30);
          resolvedSecondaryText = isDark ? const Color(0xFF9093A5) : const Color(0xFF434655);
          resolvedSurface = isDark ? const Color(0xFF191C24) : const Color(0xFFEFF4FF);
          resolvedCard = isDark ? const Color(0xFF1F232D) : Colors.white;
          resolvedBorder = isDark ? const Color(0xFF2E3342) : const Color(0xFFEFF3F9);
      }
    }

    final Color resolvedDrawerIconColor;
    final Color resolvedDrawerIconBgColor;
    switch (variant) {
      case AppThemeVariant.animal:
        resolvedDrawerIconColor = isDark ? const Color(0xFF65C895) : resolvedPrimary;
        resolvedDrawerIconBgColor = isDark ? const Color(0xFF163824) : const Color(0xFFEAF5ED);
      case AppThemeVariant.caregiver:
        resolvedDrawerIconColor = isDark ? const Color(0xFFBCA2F3) : resolvedPrimary;
        resolvedDrawerIconBgColor = isDark ? const Color(0xFF2E2242) : const Color(0xFFF3ECFA);
      case AppThemeVariant.standard:
        resolvedDrawerIconColor = isDark ? const Color(0xFF60A5FA) : resolvedPrimary;
        resolvedDrawerIconBgColor = isDark ? const Color(0xFF1E2D4A) : const Color(0xFFEFF6FF);
    }

    final resolvedShadow = [
      BoxShadow(
        color: isDark ? Colors.black.withValues(alpha: 0.32) : const Color(0x0A000000),
        blurRadius: isDark ? 10 : 15,
        spreadRadius: 0,
        offset: const Offset(0, 4),
      ),
    ];

    return AppThemePalette(
      isDark: isDark,
      highContrast: highContrast,
      showCardBorder: showCardBorder || highContrast,
      largeButtons: largeButtons,
      variant: variant,
      primaryColor: resolvedPrimary,
      secondaryColor: resolvedSecondary,
      backgroundColor: resolvedBackground,
      primaryTextColor: resolvedPrimaryText,
      secondaryTextColor: resolvedSecondaryText,
      surfaceColor: resolvedSurface,
      cardColor: resolvedCard,
      borderColor: resolvedBorder,
      primaryGradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [resolvedPrimary, primaryGradientEnd],
      ),
      headerGradient: LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [resolvedPrimary, headerGradientEnd],
      ),
      buttonGradient: LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [buttonGradientStart, resolvedPrimary],
      ),
      cardShadow: resolvedShadow,
      drawerIconColor: resolvedDrawerIconColor,
      drawerIconBgColor: resolvedDrawerIconBgColor,
    );
  }

  /// Primary color for active elements.
  static Color primaryColor = _currentPalette.primaryColor;

  /// Secondary color for secondary active elements.
  static Color secondaryColor = _currentPalette.secondaryColor;

  /// Main background color for most screens.
  static Color backgroundColor = _currentPalette.backgroundColor;

  /// Color for success states (green).
  static const Color successColor = Color(0xFF10B981);

  /// Color for error/warning states (red).
  static const Color errorColor = Colors.red;

  /// Color for informational elements.
  static const Color infoColor = Color(0xFF2563EB);

  /// Text colors
  static Color primaryTextColor = _currentPalette.primaryTextColor;
  static Color secondaryTextColor = _currentPalette.secondaryTextColor;
  static const Color whiteTextColor = Colors.white;

  /// Surface colors
  static Color surfaceColor = _currentPalette.surfaceColor;
  static Color cardColor = _currentPalette.cardColor;
  static Color borderColor = _currentPalette.borderColor;

  /// Track current theme mode state
  static bool currentIsDark = false;
  static bool currentHighContrast = false;
  static bool currentIsAnimalMode = false;
  static bool currentIsCaregiverMode = false;

  /// Updates static colors to match light or dark mode, high contrast, animal mode, and caregiver mode.
  static void updateThemeColors(
    bool isDark, {
    bool highContrast = false,
    bool isAnimalMode = false,
    bool isCaregiverMode = false,
  }) {
    final effectiveCaregiverMode = isCaregiverMode && !isAnimalMode;
    final palette = resolvePalette(
      isDark: isDark,
      highContrast: highContrast,
      isAnimalMode: isAnimalMode,
      isCaregiverMode: effectiveCaregiverMode,
    );

    _currentPalette = palette;
    currentIsDark = isDark;
    currentHighContrast = highContrast;
    currentIsAnimalMode = isAnimalMode;
    currentIsCaregiverMode = effectiveCaregiverMode;

    primaryColor = palette.primaryColor;
    secondaryColor = palette.secondaryColor;
    backgroundColor = palette.backgroundColor;
    primaryTextColor = palette.primaryTextColor;
    secondaryTextColor = palette.secondaryTextColor;
    surfaceColor = palette.surfaceColor;
    cardColor = palette.cardColor;
    borderColor = palette.borderColor;
  }

  // -------------------
  // Gradients
  // -------------------

  /// Primary gradient used throughout the app
  static LinearGradient get primaryGradient => _currentPalette.primaryGradient;

  /// Header gradient for app bars and headers
  static LinearGradient get headerGradient => _currentPalette.headerGradient;

  /// Button gradient used for primary buttons, adapting to the active theme mode
  static LinearGradient get buttonGradient => _currentPalette.buttonGradient;

  // -------------------
  // Shadows and Borders
  // -------------------

  /// Standard card shadow used throughout the application.
  static List<BoxShadow> get cardShadow => _currentPalette.cardShadow;

  /// Light shadow for subtle elevation
  static const List<BoxShadow> lightShadow = [
    BoxShadow(
      color: Color(0x05000000), // ~2% Black
      blurRadius: 6,
      spreadRadius: 0,
      offset: Offset(0, 2),
    ),
  ];

  /// Border radius values
  static const double defaultBorderRadius = AppConstants.defaultBorderRadius;
  static const double smallBorderRadius = AppConstants.smallBorderRadius;

  // -------------------
  // Text Styles
  // -------------------

  /// Page title style
  static TextStyle get pageTitleStyle => TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: secondaryColor,
  );

  /// Section title style
  static TextStyle get sectionTitleStyle => TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  /// Body text style
  static const TextStyle bodyTextStyle = TextStyle(
    fontSize: 16,
  );

  /// Subtitle text style
  static const TextStyle subtitleTextStyle = TextStyle(
    fontSize: 14,
  );

  /// Button text style
  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: whiteTextColor,
  );

  /// Caption text style
  static const TextStyle captionTextStyle = TextStyle(
    fontSize: 12,
  );

  /// Drawer header text styles
  static const TextStyle drawerGreetingStyle = TextStyle(
    color: whiteTextColor,
    fontSize: 23,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle drawerNameStyle = TextStyle(
    color: whiteTextColor,
    fontSize: 20,
  );

  // -------------------
  // Component Themes
  // -------------------

  static InputDecorationTheme _buildInputDecorationTheme(
    AppThemePalette palette, {
    bool showCardBorder = false,
  }) {
    final showBorder = showCardBorder || palette.highContrast;
    final idleSide = showBorder
        ? BorderSide(
            color: palette.borderColor,
            width: palette.highContrast ? 1.5 : 1.0,
          )
        : BorderSide.none;
    return InputDecorationTheme(
      filled: true,
      fillColor: palette.surfaceColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(defaultBorderRadius),
        borderSide: idleSide,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(defaultBorderRadius),
        borderSide: idleSide,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(defaultBorderRadius),
        borderSide: BorderSide(color: palette.primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(defaultBorderRadius),
        borderSide: const BorderSide(color: errorColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: 14,
      ),
    );
  }

  static ElevatedButtonThemeData _buildElevatedButtonTheme(
    AppThemePalette palette, {
    bool largeButtons = false,
  }) =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: largeButtons ? const Size(64, 60) : const Size(48, 48),
          backgroundColor: palette.primaryColor,
          foregroundColor: whiteTextColor,
          textStyle: buttonTextStyle.copyWith(fontSize: largeButtons ? 18 : 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(defaultBorderRadius),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: largeButtons ? 24 : AppConstants.largePadding,
            vertical: largeButtons ? 16 : 14,
          ),
        ),
      );

  static OutlinedButtonThemeData _buildOutlinedButtonTheme(
    AppThemePalette palette, {
    bool largeButtons = false,
  }) {
    final showBorders = palette.showCardBorder || palette.highContrast;
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: largeButtons ? const Size(64, 56) : const Size(48, 48),
        foregroundColor: palette.primaryColor,
        backgroundColor: showBorders
            ? null
            : palette.primaryColor.withValues(
                alpha: palette.isDark ? 0.14 : 0.08,
              ),
        side: showBorders
            ? BorderSide(
                color: palette.highContrast
                    ? palette.borderColor
                    : palette.primaryColor.withValues(alpha: 0.45),
                width: palette.highContrast ? 1.5 : 1.0,
              )
            : BorderSide.none,
        textStyle: buttonTextStyle.copyWith(
          fontSize: largeButtons ? 17 : 15,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: largeButtons ? 20 : 16,
          vertical: largeButtons ? 14 : 12,
        ),
      ),
    );
  }

  static TextButtonThemeData _buildTextButtonTheme(
    AppThemePalette palette, {
    bool largeButtons = false,
  }) =>
      TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: largeButtons ? const Size(64, 52) : const Size(48, 44),
          foregroundColor: palette.primaryColor,
          textStyle: TextStyle(
            fontSize: largeButtons ? 17 : 15,
            fontWeight: FontWeight.w600,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: largeButtons ? 16 : 12,
            vertical: largeButtons ? 12 : 8,
          ),
        ),
      );

  static FilledButtonThemeData _buildFilledButtonTheme(
    AppThemePalette palette, {
    bool largeButtons = false,
  }) =>
      FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: largeButtons ? const Size(64, 56) : const Size(48, 48),
          textStyle: buttonTextStyle.copyWith(fontSize: largeButtons ? 17 : 15),
          padding: EdgeInsets.symmetric(
            horizontal: largeButtons ? 20 : 16,
            vertical: largeButtons ? 14 : 12,
          ),
        ),
      );

  static IconButtonThemeData _buildIconButtonTheme({bool largeButtons = false}) =>
      IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: largeButtons ? const Size(52, 52) : const Size(44, 44),
          iconSize: largeButtons ? 28 : 24,
        ),
      );

  static CardThemeData _buildCardTheme(
    AppThemePalette palette, {
    bool showCardBorder = false,
  }) =>
      CardThemeData(
        color: palette.cardColor,
        shadowColor: const Color.fromARGB(40, 0, 0, 0),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          side: showCardBorder ? BorderSide(color: palette.borderColor, width: 1) : BorderSide.none,
        ),
      );

  static AppBarTheme _buildAppBarTheme(
    AppThemePalette palette, {
    bool isModern = false,
  }) =>
      AppBarTheme(
        backgroundColor: palette.backgroundColor,
        foregroundColor: palette.primaryTextColor,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: isModern ? 0.0 : null,
        surfaceTintColor: isModern ? Colors.transparent : null,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: palette.isDark ? Brightness.light : Brightness.dark,
          statusBarBrightness: palette.isDark ? Brightness.dark : Brightness.light,
          systemNavigationBarColor: palette.backgroundColor,
          systemNavigationBarIconBrightness: palette.isDark ? Brightness.light : Brightness.dark,
          systemNavigationBarDividerColor: Colors.transparent,
          systemNavigationBarContrastEnforced: false,
        ),
        titleTextStyle: TextStyle(
          color: palette.primaryTextColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      );

  static TextTheme _buildTextTheme(AppThemePalette palette) => TextTheme(
        headlineLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: palette.secondaryColor,
        ),
        headlineMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: palette.primaryColor,
        ),
        bodyLarge: bodyTextStyle,
        bodyMedium: subtitleTextStyle,
        labelLarge: buttonTextStyle,
        bodySmall: captionTextStyle,
      );

  /// Input decoration theme
  static InputDecorationTheme get inputDecorationTheme =>
      _buildInputDecorationTheme(_currentPalette);

  /// Elevated button theme
  static ElevatedButtonThemeData getElevatedButtonTheme({bool largeButtons = false}) =>
      _buildElevatedButtonTheme(_currentPalette, largeButtons: largeButtons);

  /// Card theme
  static CardThemeData getCardTheme({bool showCardBorder = false}) =>
      _buildCardTheme(_currentPalette, showCardBorder: showCardBorder);

  /// App bar theme
  static AppBarTheme get appBarTheme => _buildAppBarTheme(_currentPalette);

  // -------------------
  // Main Theme Data
  // -------------------

  static ThemeData _buildThemeData(
    AppThemePalette palette, {
    required bool largeButtons,
    required bool showCardBorder,
    required bool isModern,
  }) {
    final brightness = palette.isDark ? Brightness.dark : Brightness.light;
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      cardColor: palette.cardColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: palette.primaryColor,
        surface: palette.backgroundColor,
        surfaceContainer: palette.cardColor,
        surfaceContainerHigh: palette.cardColor,
        error: errorColor,
        brightness: brightness,
      ),
      scaffoldBackgroundColor: palette.backgroundColor,
      drawerTheme: DrawerThemeData(
        backgroundColor: palette.backgroundColor,
        surfaceTintColor: Colors.transparent,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.cardColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: (showCardBorder || palette.highContrast)
              ? BorderSide(
                  color: palette.borderColor,
                  width: palette.highContrast ? 1.5 : 1.0,
                )
              : BorderSide.none,
        ),
      ),
      appBarTheme: _buildAppBarTheme(palette, isModern: isModern),
      inputDecorationTheme: _buildInputDecorationTheme(
        palette,
        showCardBorder: showCardBorder,
      ),
      elevatedButtonTheme: _buildElevatedButtonTheme(
        palette,
        largeButtons: largeButtons,
      ),
      outlinedButtonTheme: _buildOutlinedButtonTheme(
        palette,
        largeButtons: largeButtons,
      ),
      textButtonTheme: _buildTextButtonTheme(
        palette,
        largeButtons: largeButtons,
      ),
      filledButtonTheme: _buildFilledButtonTheme(
        palette,
        largeButtons: largeButtons,
      ),
      iconButtonTheme: _buildIconButtonTheme(largeButtons: largeButtons),
      floatingActionButtonTheme: largeButtons
          ? const FloatingActionButtonThemeData(
              sizeConstraints: BoxConstraints.tightFor(width: 68, height: 68),
              iconSize: 32,
            )
          : null,
      cardTheme: _buildCardTheme(
        palette,
        showCardBorder: showCardBorder,
      ),
      textTheme: _buildTextTheme(palette),
      extensions: [palette],
    );
  }

  /// Light theme configuration (always uses light palette, independent of [currentIsDark]).
  static ThemeData getLightTheme({
    bool largeButtons = false,
    bool showCardBorder = false,
    bool isModern = false,
    bool? highContrast,
    bool? isAnimalMode,
    bool? isCaregiverMode,
  }) {
    final palette = resolvePalette(
      isDark: false,
      highContrast: highContrast ?? currentHighContrast,
      showCardBorder: showCardBorder,
      largeButtons: largeButtons,
      isAnimalMode: isAnimalMode ?? currentIsAnimalMode,
      isCaregiverMode: isCaregiverMode ?? currentIsCaregiverMode,
    );
    return _buildThemeData(
      palette,
      largeButtons: largeButtons,
      showCardBorder: showCardBorder,
      isModern: isModern,
    );
  }

  /// Dark theme configuration (always uses dark palette, independent of [currentIsDark]).
  static ThemeData getDarkTheme({
    bool largeButtons = false,
    bool showCardBorder = false,
    bool isModern = false,
    bool? highContrast,
    bool? isAnimalMode,
    bool? isCaregiverMode,
  }) {
    final palette = resolvePalette(
      isDark: true,
      highContrast: highContrast ?? currentHighContrast,
      showCardBorder: showCardBorder,
      largeButtons: largeButtons,
      isAnimalMode: isAnimalMode ?? currentIsAnimalMode,
      isCaregiverMode: isCaregiverMode ?? currentIsCaregiverMode,
    );
    return _buildThemeData(
      palette,
      largeButtons: largeButtons,
      showCardBorder: showCardBorder,
      isModern: isModern,
    );
  }
}

// -------------------
// Legacy Constants (for backward compatibility)
// -------------------

/// @deprecated Use AppTheme.primaryColor instead
Color get kPrimaryColor => AppTheme.primaryColor;

/// @deprecated Use AppTheme.secondaryColor instead
Color get kSecondaryColor => AppTheme.secondaryColor;

/// @deprecated Use AppTheme.backgroundColor instead
Color get kBackgroundColor => AppTheme.backgroundColor;

/// @deprecated Use AppTheme.successColor instead
const kSuccessColor = AppTheme.successColor;

/// @deprecated Use AppTheme.errorColor instead
const kErrorColor = AppTheme.errorColor;

/// @deprecated Use AppTheme.infoColor instead
const kInfoColor = AppTheme.infoColor;

/// @deprecated Use AppTheme.cardShadow instead
List<BoxShadow> get kCustomBoxShadow => AppTheme.cardShadow;

/// @deprecated Use AppTheme.pageTitleStyle instead
TextStyle get kPageTitleStyle => AppTheme.pageTitleStyle;

/// @deprecated Use AppTheme.sectionTitleStyle instead
TextStyle get kSectionTitleStyle => AppTheme.sectionTitleStyle;

/// @deprecated Use AppTheme.bodyTextStyle instead
const TextStyle kBodyTextStyle = AppTheme.bodyTextStyle;

/// @deprecated Use AppTheme.subtitleTextStyle instead
const TextStyle kSubtitleTextStyle = AppTheme.subtitleTextStyle;