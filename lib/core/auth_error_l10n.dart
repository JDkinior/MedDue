import 'package:meditime/l10n/generated/app_localizations.dart';

/// Translates canonical Spanish error messages emitted by [AuthService] into
/// the active [AppLocalizations] language without changing the service contract.
String localizeAuthError(AppLocalizations? l10n, String raw) {
  if (l10n == null) return raw;
  final trimmed = raw.trim();

  if (trimmed == 'No hay ninguna sesión activa.') {
    return l10n.authNoActiveSession;
  }
  if (trimmed == 'Inicio de sesión con Google cancelado o sin respuesta.') {
    return l10n.authGoogleCancelled;
  }
  if (trimmed == 'Reautenticación con Google cancelada.') {
    return l10n.authGoogleReauthCancelled;
  }
  if (trimmed.startsWith('No se pudo obtener el token de Google.')) {
    return l10n.authGoogleNoToken;
  }
  if (trimmed.startsWith('Google Sign-In rechazado (Error 10')) {
    return l10n.authGoogleDevError;
  }
  if (trimmed.startsWith('Contraseña incorrecta. Por favor, verifica')) {
    return l10n.authWrongPasswordReauth;
  }

  const signInPrefix = 'Error al iniciar sesión: ';
  if (trimmed.startsWith(signInPrefix)) {
    return l10n.authSignInError(trimmed.substring(signInPrefix.length));
  }
  const signUpPrefix = 'Error al crear la cuenta: ';
  if (trimmed.startsWith(signUpPrefix)) {
    return l10n.authSignUpError(trimmed.substring(signUpPrefix.length));
  }
  const signOutPrefix = 'Error al cerrar sesión: ';
  if (trimmed.startsWith(signOutPrefix)) {
    return l10n.authSignOutError(trimmed.substring(signOutPrefix.length));
  }
  const reauthPrefix = 'Error de reautenticación con Google: ';
  if (trimmed.startsWith(reauthPrefix)) {
    return l10n.authGoogleReauthError(trimmed.substring(reauthPrefix.length));
  }
  const googleSignInPrefix = 'Error al iniciar sesión con Google: ';
  if (trimmed.startsWith(googleSignInPrefix)) {
    return l10n.authGoogleSignInError(
      trimmed.substring(googleSignInPrefix.length),
    );
  }
  const deletePrefix = 'Error al eliminar la cuenta: ';
  if (trimmed.startsWith(deletePrefix)) {
    return l10n.authDeleteAccountError(trimmed.substring(deletePrefix.length));
  }
  final deleteCodeMatch = RegExp(
    r'^Error al eliminar la cuenta \(([^)]+)\):\s*(.*)$',
  ).firstMatch(trimmed);
  if (deleteCodeMatch != null) {
    final code = deleteCodeMatch.group(1) ?? '';
    final msg = deleteCodeMatch.group(2) ?? '';
    return l10n.authDeleteAccountCodeError(
      code,
      msg == 'Fallo de autenticación' ? l10n.authGenericFailure : msg,
    );
  }
  if (trimmed.startsWith('FirebaseAuth (') &&
      trimmed.endsWith('Error de autenticación con Google')) {
    return trimmed.replaceFirst(
      'Error de autenticación con Google',
      l10n.authGoogleAuthError,
    );
  }
  if (trimmed.startsWith('Google Sign-In (') &&
      trimmed.endsWith('Error de plataforma')) {
    return trimmed.replaceFirst(
      'Error de plataforma',
      l10n.authGenericPlatformError,
    );
  }

  return raw;
}
