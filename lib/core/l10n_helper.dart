import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';

/// Resolves the effective supported [Locale] (`es`, `en`, `pt`) for a saved
/// language preference code (`'system'`, `'es'`, `'en'`, `'pt'`, or `null`).
Locale resolveEffectiveLocale(String? languageCode) {
  final normalized = (languageCode ?? 'system').trim().toLowerCase();
  if (normalized == 'en' || normalized == 'es' || normalized == 'pt') {
    return Locale(normalized);
  }
  final deviceCode =
      PlatformDispatcher.instance.locale.languageCode.toLowerCase();
  if (deviceCode == 'en' || deviceCode == 'es' || deviceCode == 'pt') {
    return Locale(deviceCode);
  }
  return const Locale('es');
}

/// Resolves an [AppLocalizations] instance without requiring a [BuildContext]
/// (useful for snackbars right after changing locale, background isolates,
/// notifications, and home-screen widgets).
AppLocalizations resolveAppLocalizations(String? languageCode) {
  return lookupAppLocalizations(resolveEffectiveLocale(languageCode));
}

/// Resolves the `intl` date locale string (`es_ES`, `en_US`, `pt_BR`) from a
/// [BuildContext] or explicit [languageCode].
String resolveDateLocale(BuildContext? context, {String? languageCode}) {
  String code;
  if (languageCode != null && languageCode.trim().isNotEmpty) {
    code = resolveEffectiveLocale(languageCode).languageCode;
  } else if (context != null) {
    code = Localizations.maybeLocaleOf(context)?.languageCode.toLowerCase() ??
        resolveEffectiveLocale(null).languageCode;
  } else {
    code = resolveEffectiveLocale(null).languageCode;
  }

  switch (code) {
    case 'en':
      return 'en_US';
    case 'pt':
      return 'pt_BR';
    case 'es':
    default:
      return 'es_ES';
  }
}
