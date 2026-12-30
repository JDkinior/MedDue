import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/notifiers/profile_notifier.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/core/legal_content.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/widgets/settings/settings_widgets.dart';
import 'legal_document_page.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/services/gemini_service.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';

class DatosPrivacidadPage extends StatefulWidget {
  const DatosPrivacidadPage({super.key});

  @override
  State<DatosPrivacidadPage> createState() => _DatosPrivacidadPageState();
}

class _DatosPrivacidadPageState extends State<DatosPrivacidadPage> {
  bool _isLoading = false;

  Future<void> _clearMedicationHistory() async {
    final l10n = AppLocalizations.of(context);
    final authService = context.read<AuthService>();
    final firestoreService = context.read<FirestoreService>();
    final subNotifier = context.read<SubscriptionNotifier>();
    final user = authService.currentUser;

    if (user == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // 1. Eliminar medicamentos del perfil personal del usuario
      final eliminados = await firestoreService.clearAllMedicamentos(user.uid);

      // 2. Eliminar medicamentos de perfiles locales gestionados SOLO si es titular
      // (nunca permitir que un miembro compartido borre todo el espacio de la clínica/familia)
      if (!subNotifier.isSharedMember) {
        final profiles = await firestoreService.getCaregiverProfiles(user.uid);
        for (final p in profiles) {
          if (!p.isExternalUser) {
            final profEliminados = await firestoreService.clearAllMedicamentos(
              user.uid,
              p,
            );
            eliminados.addAll(profEliminados);
          }
        }
      }

      for (Tratamiento t in eliminados) {
        await NotificationService.revokeTreatmentLocally(user.uid, t.id);
        await NotificationService.cancelTreatmentAlarms(
          t.prescriptionAlarmId,
          docId: t.id,
        );
      }

      // 3. Cancelar cualquier notificación activa remanente en la bandeja del sistema
      await NotificationService.cancelAllAlarmNotifications();

      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                l10n?.privacyHistoryDeletedSnack ??
                    'Historial de medicamentos eliminado con éxito.',
              ),
              backgroundColor: AppTheme.successColor,
              duration: const Duration(seconds: 3),
            ),
          );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                l10n?.privacyHistoryDeleteErrorSnack('$e') ??
                    'Error al eliminar historial: $e',
              ),
              backgroundColor: AppTheme.errorColor,
              duration: const Duration(seconds: 3),
            ),
          );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _confirmClearHistory(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Row(
            children: [
              const AppIcon(icon: HugeIcons.strokeRoundedAlert02, color: AppTheme.errorColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n?.privacyClearHistoryDialogTitle ??
                      '¿Eliminar historial médico?',
                ),
              ),
            ],
          ),
          content: Text(
            l10n?.privacyClearHistoryDialogBody ??
                'Esta acción eliminará de forma permanente todos tus medicamentos registrados y sus recordatorios programados. Esta acción no se puede deshacer.\n\n¿Deseas continuar?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n?.commonCancel ?? 'Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                _clearMedicationHistory();
              },
              style: TextButton.styleFrom(foregroundColor: AppTheme.errorColor),
              child: Text(l10n?.privacyDeleteAllButton ?? 'Eliminar Todo'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _clearChatHistory() async {
    final l10n = AppLocalizations.of(context);
    final authService = context.read<AuthService>();
    final firestoreService = context.read<FirestoreService>();
    final user = authService.currentUser;

    if (user == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await firestoreService.clearAllChatSessions(user.uid);
      if (mounted) {
        try {
          context.read<GeminiService>().clearHistory();
        } catch (_) {}
      }

      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                l10n?.privacyChatsDeletedSnack ??
                    'Historial de chats con Midi eliminado con éxito.',
              ),
              backgroundColor: AppTheme.successColor,
              duration: const Duration(seconds: 3),
            ),
          );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                l10n?.privacyChatsDeleteErrorSnack('$e') ??
                    'Error al eliminar chats: $e',
              ),
              backgroundColor: AppTheme.errorColor,
              duration: const Duration(seconds: 3),
            ),
          );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _confirmClearChatHistory(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Row(
            children: [
              const AppIcon(icon: HugeIcons.strokeRoundedAlert02, color: AppTheme.errorColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n?.privacyClearChatsDialogTitle ??
                      '¿Eliminar chats con Midi?',
                ),
              ),
            ],
          ),
          content: Text(
            l10n?.privacyClearChatsDialogBody ??
                'Esta acción eliminará de forma permanente todo tu historial de conversaciones con el asistente Midi. Esta acción no se puede deshacer.\n\n¿Deseas continuar?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n?.commonCancel ?? 'Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                _clearChatHistory();
              },
              style: TextButton.styleFrom(foregroundColor: AppTheme.errorColor),
              child: Text(l10n?.privacyDeleteAllButton ?? 'Eliminar Todo'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _handleDeleteAccount({
    String? password,
    bool reauthenticated = false,
  }) async {
    final l10n = AppLocalizations.of(context);
    final authService = context.read<AuthService>();
    final profileNotifier = context.read<ProfileNotifier>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final preferenceNotifier = context.read<PreferenceNotifier>();
    final subscriptionNotifier = context.read<SubscriptionNotifier>();
    final geminiService = context.read<GeminiService>();

    setState(() => _isLoading = true);

    final result = await authService.deleteAccount(
      profileNotifier: profileNotifier,
      currentPassword: password,
      reauthenticated: reauthenticated,
    );

    if (!mounted) return;

    if (result.isSuccess) {
      caregiverNotifier.reset();
      preferenceNotifier.resetSessionModes(clearSecureScreen: true);
      subscriptionNotifier.listenToUser(null, context.read());
      geminiService.clearHistory();
      setState(() => _isLoading = false);
      Navigator.of(context).popUntil((route) => route.isFirst);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              l10n?.privacyAccountDeletedSnack ??
                  'Tu cuenta y todos tus datos fueron eliminados correctamente.',
            ),
            backgroundColor: AppTheme.successColor,
            duration: const Duration(seconds: 4),
          ),
        );
      return;
    }

    setState(() => _isLoading = false);

    if (result.error == 'REQUIRES_RECENT_LOGIN') {
      if (authService.isGoogleUser) {
        _promptGoogleReauth();
      } else {
        _promptPasswordReauth();
      }
    } else {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              result.error ??
                  (l10n?.privacyAccountDeleteErrorFallback ??
                      'Error al eliminar la cuenta.'),
            ),
            backgroundColor: AppTheme.errorColor,
          ),
        );
    }
  }

  void _promptGoogleReauth() async {
    final l10n = AppLocalizations.of(context);
    final authService = context.read<AuthService>();
    final reauthResult = await authService.reauthenticateWithGoogle();
    if (!mounted) return;
    if (reauthResult.isSuccess) {
      _handleDeleteAccount(reauthenticated: true);
    } else {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              reauthResult.error ??
                  (l10n?.privacyGoogleReauthErrorFallback ??
                      'Error al reautenticar con Google.'),
            ),
            backgroundColor: AppTheme.errorColor,
          ),
        );
    }
  }

  void _promptPasswordReauth() {
    final l10n = AppLocalizations.of(context);
    final passwordController = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(l10n?.privacyReauthTitle ?? 'Confirma tu contraseña'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n?.privacyReauthBody ??
                  'Por motivos de seguridad, introduce tu contraseña actual para confirmar la eliminación definitiva de tu cuenta:',
              style: const TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n?.privacyReauthPasswordLabel ?? 'Contraseña',
                border: const OutlineInputBorder(),
                prefixIcon: const AppIcon(icon: HugeIcons.strokeRoundedSquareLock02),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(l10n?.commonCancel ?? 'Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.errorColor),
            onPressed: () {
              final pwd = passwordController.text.trim();
              Navigator.pop(dialogCtx);
              if (pwd.isNotEmpty) {
                _handleDeleteAccount(password: pwd);
              }
            },
            child: Text(
              l10n?.privacyReauthConfirmButton ?? 'Confirmar Eliminación',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    ).whenComplete(passwordController.dispose);
  }

  void _confirmDeleteAccount(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Row(
            children: [
              const AppIcon(icon: HugeIcons.strokeRoundedAlert02, color: AppTheme.errorColor, size: 28),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n?.privacyDeleteAccountDialogTitle ??
                      '¿Eliminar cuenta permanentemente?',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          content: Text(
            l10n?.privacyDeleteAccountDialogBody ??
                'Esta acción es definitiva e IRREVERSIBLE.\n\nSe eliminarán permanentemente de la base de datos de MedDue:\n• Tu cuenta y credenciales de acceso\n• Todos tus tratamientos y recordatorios\n• Tus perfiles de cuidadores o mascotas gestionados\n• Tu historial médico y de consultas con Midi\n\n¿Estás seguro de que deseas continuar?',
            style: const TextStyle(fontSize: 13.5, height: 1.4),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n?.commonCancel ?? 'Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                _handleDeleteAccount();
              },
              style: TextButton.styleFrom(
                foregroundColor: AppTheme.errorColor,
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
              child: Text(
                l10n?.privacyDeleteMyAccountButton ?? 'Eliminar Mi Cuenta',
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pref = context.watch<PreferenceNotifier>();
    final palette = AppTheme.of(context);

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          title: Text(l10n?.privacyTitle ?? 'Datos y Privacidad'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: palette.primaryTextColor,
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ModernContentFade(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  SettingsSectionHeader(
                    title: l10n?.privacySectionScreen ?? 'Privacidad en Pantalla',
                    topPadding: 0,
                  ),
                  SettingsSwitchTileCard(
                    title: l10n?.privacySecureScreenTitle ?? 'Protección contra capturas',
                    description: l10n?.privacySecureScreenDesc ??
                        'Bloquea capturas de pantalla y oculta la vista previa de MedDue al cambiar entre aplicaciones.',
                    value: pref.secureScreen,
                    icon: HugeIcons.strokeRoundedSecurityCheck,
                    activeColor: palette.primaryColor,
                    onChanged: (bool value) async {
                      final ok = await context
                          .read<PreferenceNotifier>()
                          .setSecureScreen(value);
                      if (!context.mounted) return;
                      final p = AppTheme.of(context);
                      final loc = AppLocalizations.of(context);
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text(
                              !ok
                                  ? (loc?.privacySecureScreenFailedSnack ??
                                      'No se pudo cambiar la protección de pantalla en este dispositivo.')
                                  : (value
                                      ? (loc?.privacySecureScreenEnabledSnack ??
                                          'Protección de pantalla activada (Anti-captura).')
                                      : (loc?.privacySecureScreenDisabledSnack ??
                                          'Protección de pantalla desactivada.')),
                            ),
                            backgroundColor:
                                ok ? p.primaryColor : AppTheme.errorColor,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                    },
                  ),
                  SettingsSwitchTileCard(
                    title: l10n?.privacyHideMedTitle ?? 'Ocultar fármaco en pantalla bloqueada',
                    description: l10n?.privacyHideMedDesc ??
                        'Oculta el nombre específico del medicamento en las notificaciones mientras el teléfono está bloqueado.',
                    value: pref.hideMedicineNameOnLockScreen,
                    icon: HugeIcons.strokeRoundedEyeOff,
                    activeColor: Colors.deepPurple,
                    onChanged: (bool value) async {
                      await context
                          .read<PreferenceNotifier>()
                          .setHideMedicineNameOnLockScreen(value);
                      if (!context.mounted) return;
                      final loc = AppLocalizations.of(context);
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text(
                              value
                                  ? (loc?.privacyHideMedEnabledSnack ??
                                      'Nombre de medicamentos oculto en pantalla de bloqueo.')
                                  : (loc?.privacyHideMedDisabledSnack ??
                                      'Nombre de medicamentos visible en pantalla de bloqueo.'),
                            ),
                            backgroundColor: AppTheme.of(context).primaryColor,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                    },
                  ),

                  SettingsSectionHeader(
                    title: l10n?.privacySectionLegal ?? 'Documentación Legal y Transparencia',
                    topPadding: 12,
                  ),
                  SettingsActionTileCard(
                    title: l10n?.privacyLegalTitle ?? 'Términos y Política de Privacidad',
                    subtitle: l10n?.privacyLegalSubtitle(LegalContent.version) ??
                        'Documentos vigentes (v${LegalContent.version}). Conforme a Google Play Health Apps y RGPD.',
                    icon: HugeIcons.strokeRoundedCheckmarkBadge01,
                    iconColor: palette.primaryColor,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LegalDocumentPage(initialTabIndex: 1),
                        ),
                      );
                    },
                  ),

                  SettingsSectionHeader(
                    title: l10n?.privacySectionData ?? 'Gestión y Eliminación de Datos',
                    isDestructive: true,
                    topPadding: 12,
                  ),
                  SettingsActionTileCard(
                    title: l10n?.privacyClearHistoryTitle ?? 'Eliminar historial médico',
                    subtitle: l10n?.privacyClearHistorySubtitle ??
                        'Borra permanentemente todos tus tratamientos registrados y cancela sus alarmas.',
                    icon: HugeIcons.strokeRoundedDelete02,
                    iconColor: AppTheme.errorColor,
                    isDestructive: true,
                    onTap: () => _confirmClearHistory(context),
                  ),
                  SettingsActionTileCard(
                    title: l10n?.privacyClearChatsTitle ?? 'Eliminar historial de chats con IA',
                    subtitle: l10n?.privacyClearChatsSubtitle ??
                        'Borra todas las conversaciones guardadas con el asistente Midi.',
                    icon: HugeIcons.strokeRoundedMessage01,
                    iconColor: AppTheme.errorColor,
                    isDestructive: true,
                    onTap: () => _confirmClearChatHistory(context),
                  ),
                  SettingsActionTileCard(
                    title: l10n?.privacyDeleteAccountTitle ?? 'Eliminar mi cuenta y datos personales',
                    subtitle: l10n?.privacyDeleteAccountSubtitle ??
                        'Elimina de forma irreversible tu cuenta, perfiles gestionados y toda tu información.',
                    icon: HugeIcons.strokeRoundedUserBlock01,
                    iconColor: AppTheme.errorColor,
                    isDestructive: true,
                    onTap: () => _confirmDeleteAccount(context),
                  ),
                ],
              ),
            ),
    );
  }
}
