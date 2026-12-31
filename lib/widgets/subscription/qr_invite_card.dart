import 'package:android_intent_plus/android_intent.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:qr/qr.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/profile_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/subscription_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/frosted_glass_bottom_sheet.dart';

/// Renderiza un código QR real de alta nitidez usando `package:qr`.
String _localizedTeamRole(AppLocalizations? l10n, String role) {
  if (l10n == null) return role;
  switch (role.trim()) {
    case 'Personal':
      return l10n.rolePersonal;
    case 'Familiar':
      return l10n.roleFamily;
    case 'Cuidador':
      return l10n.roleCaregiver;
    case 'Mascotas':
      return l10n.rolePets;
    case 'Veterinario':
      return l10n.roleVeterinarian;
    case 'Auxiliar':
      return l10n.roleAssistant;
    case 'Recepción':
      return l10n.roleReception;
    case 'Médico':
      return l10n.roleDoctor;
    case 'Enfermero/a':
      return l10n.roleNurse;
    case 'Coordinador':
      return l10n.roleCoordinator;
    default:
      return role;
  }
}

class QrCodeMatrixWidget extends StatelessWidget {
  final String data;
  final double size;
  final Color foregroundColor;
  final Color backgroundColor;

  const QrCodeMatrixWidget({
    super.key,
    required this.data,
    this.size = 180,
    this.foregroundColor = const Color(0xFF0F172A),
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final qrCode = QrCode.fromData(
      data: data,
      errorCorrectLevel: QrErrorCorrectLevel.M,
    );
    final qrImage = QrImage(qrCode);

    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _QrPainter(
            qrImage: qrImage,
            color: foregroundColor,
          ),
          size: Size.square(size - 28),
        ),
      ),
    );
  }
}

class _QrPainter extends CustomPainter {
  final QrImage qrImage;
  final Color color;

  const _QrPainter({
    required this.qrImage,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final count = qrImage.moduleCount;
    if (count == 0) return;

    final cellSize = size.width / count;
    final paint = Paint()
      ..color = color
      ..isAntiAlias = true
      ..style = PaintingStyle.fill;

    final radius = Radius.circular(cellSize * 0.28);

    for (int y = 0; y < count; y++) {
      for (int x = 0; x < count; x++) {
        if (qrImage.isDark(y, x)) {
          final rect = Rect.fromLTWH(
            x * cellSize,
            y * cellSize,
            cellSize * 0.94,
            cellSize * 0.94,
          );
          canvas.drawRRect(RRect.fromRectAndRadius(rect, radius), paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _QrPainter oldDelegate) =>
      oldDelegate.qrImage != qrImage || oldDelegate.color != color;
}

/// Hoja modal para gestionar usuarios compartidos (código QR, enlace y correo).
class TeamAccessSheet extends StatefulWidget {
  const TeamAccessSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.40),
      builder: (_) => const TeamAccessSheet(),
    );
  }

  @override
  State<TeamAccessSheet> createState() => _TeamAccessSheetState();
}

class _TeamAccessSheetState extends State<TeamAccessSheet> {
  final TextEditingController _emailController = TextEditingController();
  late String _selectedRole;
  bool _isSubmitting = false;
  bool _isRegenerating = false;

  @override
  void initState() {
    super.initState();
    final sub = context.read<SubscriptionNotifier>();
    _selectedRole = sub.activePlan.defaultRoles.first;
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _copyCode(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    HapticFeedback.lightImpact();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context)?.qrCodeCopiedSnack(code) ??
              'Código $code copiado al portapapeles',
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _copyLink(String inviteLink) async {
    await Clipboard.setData(ClipboardData(text: inviteLink));
    HapticFeedback.lightImpact();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context)?.qrLinkCopiedSnack ??
              'Enlace de invitación copiado al portapapeles',
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  String _localizedPlanFullName(SubscriptionPlan plan, AppLocalizations? l10n) {
    if (l10n == null) return plan.name;
    return switch (plan.id) {
      'pro_personal' => l10n.planFullPersonal,
      'pro_family' => l10n.planFullFamily,
      'vet_clinic' => l10n.planFullVet,
      'clinic_pro' => l10n.planFullClinic,
      'hospital_enterprise' => l10n.planFullHospital,
      _ => plan.name,
    };
  }

  Future<void> _shareInvite({
    required String code,
    required String inviteLink,
    required String groupName,
  }) async {
    final l10n = AppLocalizations.of(context);
    final shareText = l10n?.qrShareMessageBody(groupName, inviteLink, code) ??
        '¡Únete a mi plan $groupName en MedDue! 🎉\n\n'
            'Abre o copia este enlace en MedDue Pro:\n$inviteLink\n\n'
            'O ingresa el código: $code';
    HapticFeedback.lightImpact();

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        final intent = AndroidIntent(
          action: 'android.intent.action.SEND',
          type: 'text/plain',
          arguments: <String, dynamic>{
            'android.intent.extra.TEXT': shareText,
            'android.intent.extra.SUBJECT':
                l10n?.qrShareSubject(groupName) ??
                    'Invitación a $groupName en MedDue',
          },
        );
        await intent.launch();
        return;
      } catch (e) {
        debugPrint('Aviso lanzando share intent nativo: $e');
      }
    }

    await Clipboard.setData(ClipboardData(text: shareText));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context)?.qrShareCopiedSnack ??
              'Enlace de invitación copiado para compartir',
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _showEditOrganizationNameDialog(
    SubscriptionNotifier sub,
  ) async {
    final l10n = AppLocalizations.of(context);
    final user = context.read<AuthService>().currentUser;
    if (user == null) return;

    final subService = context.read<SubscriptionService>();
    final messenger = ScaffoldMessenger.of(context);
    final controller = TextEditingController(
      text: sub.organizationName ?? '',
    );
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final label = sub.activePlan.id == SubscriptionPlans.proFamily.id
        ? (l10n?.qrFamilyNameDialogTitle ?? 'Nombre de la familia')
        : (l10n?.qrOrgNameDialogTitle ?? 'Nombre del equipo / organización');

    final newName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF151C2C) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : const Color(0xFF0F172A),
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            hintText: sub.activePlan.id == SubscriptionPlans.proFamily.id
                ? (l10n?.qrFamilyNameHint ?? 'Ej: Familia Pérez')
                : (l10n?.qrOrgNameHint ?? 'Ej: Clínica San Rafael'),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n?.commonCancel ?? 'Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: sub.activePlan.accentColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text(l10n?.commonSave ?? 'Guardar'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (newName == null || !mounted) return;
    HapticFeedback.lightImpact();
    try {
      await sub.updateOrganizationName(
        ownerUid: user.uid,
        newName: newName,
        service: subService,
      );
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              newName.isEmpty
                  ? (l10n?.qrOrgNameResetSnack ??
                      'Nombre restablecido al predeterminado del plan')
                  : (l10n?.qrOrgNameUpdatedSnack(newName) ??
                      'Nombre actualizado a "$newName"'),
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n?.qrOrgNameErrorSnack('$e') ??
                  'No se pudo actualizar el nombre: $e',
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _showEditMemberDialog(
    SubscriptionNotifier sub,
    SubscriptionMember member,
  ) async {
    final l10n = AppLocalizations.of(context);
    final user = context.read<AuthService>().currentUser;
    if (user == null) return;

    final subService = context.read<SubscriptionService>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final firestoreService = context.read<FirestoreService>();
    final messenger = ScaffoldMessenger.of(context);
    final nameController = TextEditingController(
      text: member.displayName ?? '',
    );
    String selectedRole = sub.activePlan.defaultRoles.contains(member.role)
        ? member.role
        : sub.activePlan.defaultRoles.first;
    bool alertOnMissed = member.alertOnMissedDose;
    int delayMinutes = member.missedDoseDelayMinutes;
    const delayOptions = [5, 15, 30, 45, 60];

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final isDark = Theme.of(ctx).brightness == Brightness.dark;
          final plan = sub.activePlan;
          return AlertDialog(
            backgroundColor: isDark ? const Color(0xFF151C2C) : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n?.qrEditMemberTitle ?? 'Editar miembro',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  member.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? const Color(0xFF94A3B8)
                        : const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n?.qrMemberNameLabel ?? 'Nombre o apodo',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: isDark
                          ? const Color(0xFFCBD5E1)
                          : const Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: nameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      hintText: l10n?.qrMemberNameHint ?? 'Ej: Abuelo Carlos',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 11,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n?.qrMemberRoleLabel ?? 'Rol en el grupo',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: isDark
                          ? const Color(0xFFCBD5E1)
                          : const Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: plan.defaultRoles.map((role) {
                      final selected = selectedRole == role;
                      return ChoiceChip(
                        label: Text(_localizedTeamRole(l10n, role)),
                        selected: selected,
                        onSelected: (_) {
                          HapticFeedback.selectionClick();
                          setDialogState(() => selectedRole = role);
                        },
                        selectedColor: plan.accentColor.withValues(alpha: 0.16),
                        labelStyle: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              selected ? FontWeight.w800 : FontWeight.w500,
                          color: selected
                              ? plan.accentColor
                              : (isDark
                                  ? const Color(0xFFCBD5E1)
                                  : const Color(0xFF475569)),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: alertOnMissed
                            ? const Color(0xFFD97706).withValues(alpha: 0.5)
                            : (isDark
                                ? const Color(0xFF334155)
                                : const Color(0xFFE2E8F0)),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n?.qrMissedAlertTitle ??
                                        'Avisarme si no toma su dosis',
                                    style: TextStyle(
                                      fontSize: 12.8,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? Colors.white
                                          : const Color(0xFF0F172A),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n?.qrMissedAlertDesc ??
                                        'Recibe una notificación si pasa el tiempo y no marca su toma, para recordarle o marcarla tú.',
                                    style: TextStyle(
                                      fontSize: 11.2,
                                      height: 1.25,
                                      color: isDark
                                          ? const Color(0xFF94A3B8)
                                          : const Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Switch.adaptive(
                              value: alertOnMissed,
                              activeTrackColor: const Color(0xFFD97706),
                              onChanged: (val) {
                                HapticFeedback.lightImpact();
                                setDialogState(() => alertOnMissed = val);
                              },
                            ),
                          ],
                        ),
                        if (alertOnMissed) ...[
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: delayOptions.map((mins) {
                              final selected = delayMinutes == mins;
                              return ChoiceChip(
                                label: Text('$mins min'),
                                selected: selected,
                                onSelected: (_) {
                                  HapticFeedback.selectionClick();
                                  setDialogState(() => delayMinutes = mins);
                                },
                                selectedColor: const Color(0xFFD97706)
                                    .withValues(alpha: 0.18),
                                labelStyle: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: selected
                                      ? FontWeight.w800
                                      : FontWeight.w600,
                                  color: selected
                                      ? const Color(0xFFD97706)
                                      : (isDark
                                          ? const Color(0xFFCBD5E1)
                                          : const Color(0xFF475569)),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n?.commonCancel ?? 'Cancelar'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: plan.accentColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n?.commonSave ?? 'Guardar'),
              ),
            ],
          );
        },
      ),
    );

    final editedName = nameController.text.trim();
    nameController.dispose();

    if (confirmed != true || !mounted) return;
    HapticFeedback.lightImpact();
    try {
      await sub.updateMember(
        ownerUid: user.uid,
        email: member.email,
        displayName: editedName,
        role: selectedRole,
        alertOnMissedDose: alertOnMissed,
        missedDoseDelayMinutes: delayMinutes,
        service: subService,
      );
      if (alertOnMissed) {
        await caregiverNotifier.setAlertOnMissedDose(true);
        await caregiverNotifier.setMissedDoseDelayMinutes(delayMinutes);
      }

      // Mantener sincronizado el perfil vinculado en Modo Cuidador
      CaregiverProfile? linkedProfile;
      for (final p in caregiverNotifier.managedProfiles) {
        if ((member.uid != null &&
                (p.id == member.uid || p.linkedUid == member.uid)) ||
            (p.isExternalUser &&
                p.email?.toLowerCase() == member.email.toLowerCase())) {
          linkedProfile = p;
          break;
        }
      }
      if (linkedProfile != null) {
        final effectiveName = editedName.isNotEmpty
            ? editedName
            : (linkedProfile.name.isNotEmpty
                ? linkedProfile.name
                : member.email.split('@').first);
        await firestoreService.saveCaregiverProfile(
          user.uid,
          CaregiverProfile(
            id: linkedProfile.id,
            name: effectiveName,
            relationship: selectedRole,
            colorHex: linkedProfile.colorHex,
            isExternalUser: true,
            email: linkedProfile.email ?? member.email,
            linkedUid: linkedProfile.linkedUid ?? member.uid,
            roomNumber: linkedProfile.roomNumber,
            category: linkedProfile.category,
            bloodType: linkedProfile.bloodType,
            allergies: linkedProfile.allergies,
            notes: linkedProfile.notes,
            isAnimal: false,
          ),
        );
        await caregiverNotifier.loadProfiles(user.uid);
      }
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n?.qrMemberUpdatedSnack ?? 'Miembro actualizado correctamente',
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFF059669),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n?.qrMemberUpdateErrorSnack('$e') ??
                  'No se pudo actualizar el miembro: $e',
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _handleInvite() async {
    final l10n = AppLocalizations.of(context);
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n?.qrInvalidEmailSnack ?? 'Ingresa un correo electrónico válido.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final user = context.read<AuthService>().currentUser;
    if (user == null) return;

    final subNotifier = context.read<SubscriptionNotifier>();
    final subService = context.read<SubscriptionService>();

    setState(() => _isSubmitting = true);
    HapticFeedback.lightImpact();
    try {
      await subNotifier.inviteMember(
        ownerUid: user.uid,
        email: email,
        role: _selectedRole,
        service: subService,
      );
      _emailController.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.qrInviteRegisteredSnack(email) ??
                  'Invitación registrada para $email',
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFF059669),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceFirst('Exception: ', '')),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _handleRemove(SubscriptionMember member) async {
    final l10n = AppLocalizations.of(context);
    final user = context.read<AuthService>().currentUser;
    if (user == null) return;

    final displayLabel =
        (member.displayName != null && member.displayName!.isNotEmpty)
            ? member.displayName!
            : member.email;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n?.qrRemoveMemberTitle(displayLabel) ??
              '¿Quitar a $displayLabel del grupo?',
        ),
        content: Text(
          l10n?.qrRemoveMemberBody ??
              'Esta persona perderá el acceso compartido a MedDue Pro hasta que vuelva a ser invitada.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n?.commonCancel ?? 'Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n?.qrRemoveButton ?? 'Quitar'),
          ),
        ],
      ),
    );
    if (confirm != true || !mounted) return;

    final subNotifier = context.read<SubscriptionNotifier>();
    final subService = context.read<SubscriptionService>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final firestoreService = context.read<FirestoreService>();
    final messenger = ScaffoldMessenger.of(context);
    HapticFeedback.lightImpact();
    try {
      await subNotifier.removeMember(
        ownerUid: user.uid,
        email: member.email,
        service: subService,
      );

      // Eliminar también su perfil vinculado en Modo Cuidador si existe
      final matching = caregiverNotifier.managedProfiles.where((p) =>
          p.isExternalUser &&
          ((member.uid != null &&
                  (p.id == member.uid || p.linkedUid == member.uid)) ||
              (p.email?.toLowerCase() == member.email.toLowerCase()))).toList();
      if (matching.isNotEmpty) {
        for (final profile in matching) {
          try {
            await firestoreService.deleteCaregiverProfile(user.uid, profile.id);
          } catch (_) {}
        }
        await caregiverNotifier.loadProfiles(user.uid);
      }
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n?.qrMemberRemovedSnack(displayLabel) ??
                  '$displayLabel fue removido del grupo',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n?.qrMemberRemoveErrorSnack('$e') ??
                  'No se pudo quitar al usuario: $e',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _handleRegenerate() async {
    final l10n = AppLocalizations.of(context);
    final user = context.read<AuthService>().currentUser;
    if (user == null) return;

    final subNotifier = context.read<SubscriptionNotifier>();
    final subService = context.read<SubscriptionService>();

    setState(() => _isRegenerating = true);
    HapticFeedback.lightImpact();
    try {
      await subNotifier.regenerateInviteCode(
        ownerUid: user.uid,
        service: subService,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.qrRegeneratedSnack ??
                  'Nuevo código QR generado. El anterior fue desactivado.',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.qrRegenerateErrorSnack('$e') ??
                  'Error al regenerar código: $e',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isRegenerating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sub = context.watch<SubscriptionNotifier>();
    final pref = context.watch<PreferenceNotifier>();
    final showBorders = pref.showCardBorder || pref.highContrast;
    final plan = sub.activePlan;
    final inviteCode = sub.inviteCode ?? 'MD-PRO-TEAM';
    final inviteLink = SubscriptionService.buildInviteLink(inviteCode);
    final groupName = sub.organizationName ?? _localizedPlanFullName(plan, l10n);
    final qrPayload = 'meddue://invite/$inviteCode';
    final usedSeats = 1 + sub.members.length;
    final maxSeats = sub.maxSeats;
    final progress = (usedSeats / maxSeats).clamp(0.0, 1.0);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.88,
        ),
        child: FrostedGlassBottomSheet(
          borderRadius: 28,
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Drag handle
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: (isDark ? Colors.white : Colors.black)
                          .withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [plan.accentColor, plan.secondaryColor],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const AppIcon(
                        icon: HugeIcons.strokeRoundedQrCode,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n?.qrTeamSheetTitle ??
                                'Equipo y acceso compartido',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF0F172A),
                            ),
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  groupName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: isDark
                                        ? const Color(0xFF94A3B8)
                                        : const Color(0xFF64748B),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              InkWell(
                                onTap: () =>
                                    _showEditOrganizationNameDialog(sub),
                                borderRadius: BorderRadius.circular(10),
                                child: Padding(
                                  padding: const EdgeInsets.all(4),
                                  child: AppIcon(
                                    icon: HugeIcons.strokeRoundedPencilEdit02,
                                    size: 14,
                                    color: plan.accentColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: AppIcon(
                        icon: HugeIcons.strokeRoundedCancel01,
                        size: 22,
                        color: isDark
                            ? const Color(0xFF94A3B8)
                            : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Seats progress bar
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: (isDark ? Colors.white : plan.accentColor)
                        .withValues(alpha: isDark ? 0.05 : 0.06),
                    borderRadius: BorderRadius.circular(16),
                    border: showBorders
                        ? Border.all(
                            color: plan.accentColor.withValues(alpha: 0.2),
                          )
                        : null,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n?.qrPlanSeatsTitle ?? 'Cupos del plan',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF0F172A),
                            ),
                          ),
                          Text(
                            l10n?.qrPlanSeatsCount(usedSeats, maxSeats) ??
                                '$usedSeats de $maxSeats usuarios',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: plan.accentColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 7,
                          backgroundColor: (isDark ? Colors.white : Colors.black)
                              .withValues(alpha: 0.08),
                          valueColor:
                              AlwaysStoppedAnimation<Color>(plan.accentColor),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Linked members section (prominent right below seats bar)
                Text(
                  l10n?.qrLinkedMembersTitle(sub.members.length) ??
                      'Miembros vinculados (${sub.members.length})',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 8),
                if (sub.members.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF1E293B).withValues(alpha: 0.6)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                      border: showBorders
                          ? Border.all(
                              color: isDark
                                  ? const Color(0xFF334155)
                                  : const Color(0xFFE2E8F0),
                            )
                          : null,
                    ),
                    child: Text(
                      plan.canUseCaregiverMode
                          ? (l10n?.qrEmptyMembersCaregiver ??
                              'Aún no hay miembros unidos. Cuando escaneen tu QR aparecerán aquí y en Modo Cuidador automáticamente.')
                          : (l10n?.qrEmptyMembersSimple ??
                              'Aún no hay miembros unidos. Cuando escaneen tu QR aparecerán aquí.'),
                      style: TextStyle(
                        fontSize: 12.2,
                        height: 1.35,
                        color: isDark
                            ? const Color(0xFF94A3B8)
                            : const Color(0xFF64748B),
                      ),
                    ),
                  )
                else
                  ...sub.members.map(
                    (member) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF1E293B)
                            : const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14),
                        border: showBorders
                            ? Border.all(
                                color: isDark
                                    ? const Color(0xFF334155)
                                    : const Color(0xFFE2E8F0),
                              )
                            : null,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 17,
                            backgroundColor:
                                plan.accentColor.withValues(alpha: 0.14),
                            child: AppIcon(
                              icon: HugeIcons.strokeRoundedUser,
                              size: 16,
                              color: plan.accentColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  (member.displayName != null &&
                                          member.displayName!.isNotEmpty)
                                      ? member.displayName!
                                      : member.email,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF0F172A),
                                  ),
                                ),
                                if (member.displayName != null &&
                                    member.displayName!.isNotEmpty)
                                  Text(
                                    member.email,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: isDark
                                          ? const Color(0xFF94A3B8)
                                          : const Color(0xFF64748B),
                                    ),
                                  ),
                                const SizedBox(height: 2),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      '${_localizedTeamRole(l10n, member.role)} · ${member.isActive ? (l10n?.qrMemberStatusActive ?? 'Activo') : (l10n?.qrMemberStatusInvited ?? 'Invitado')}',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: member.isActive
                                            ? const Color(0xFF059669)
                                            : (isDark
                                                ? const Color(0xFF94A3B8)
                                                : const Color(0xFF64748B)),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    if (plan.canUseCaregiverMode &&
                                        member.isActive)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF0D9488)
                                              .withValues(alpha: 0.14),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          l10n?.qrCaregiverModeBadge ??
                                              'Modo Cuidador',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFF0D9488),
                                          ),
                                        ),
                                      ),
                                    if (member.alertOnMissedDose)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFD97706)
                                              .withValues(alpha: 0.14),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const AppIcon(
                                              icon: HugeIcons
                                                  .strokeRoundedAlert02,
                                              size: 11,
                                              color: Color(0xFFD97706),
                                            ),
                                            const SizedBox(width: 3),
                                            Text(
                                              l10n?.qrAlertDelayBadge(
                                                      member.missedDoseDelayMinutes) ??
                                                  'Alerta +${member.missedDoseDelayMinutes}m',
                                              style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFFD97706),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _showEditMemberDialog(sub, member),
                            tooltip:
                                l10n?.qrEditMemberTooltip ?? 'Editar miembro',
                            icon: AppIcon(
                              icon: HugeIcons.strokeRoundedPencilEdit02,
                              size: 18,
                              color: plan.accentColor,
                            ),
                          ),
                          IconButton(
                            onPressed: () => _handleRemove(member),
                            tooltip:
                                l10n?.qrRemoveAccessTooltip ?? 'Quitar acceso',
                            icon: AppIcon(
                              icon: HugeIcons.strokeRoundedDelete02,
                              size: 18,
                              color: AppTheme.errorColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 18),

                // QR Card
                Center(
                  child: QrCodeMatrixWidget(
                    data: qrPayload,
                    size: 186,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n?.qrScanInstruction ??
                      'Pide a tu equipo o familia escanear este QR o ingresar el código en MedDue Pro.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark
                        ? const Color(0xFF94A3B8)
                        : const Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 12),

                // Code + Shareable Link card
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF1E293B)
                        : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(16),
                    border: showBorders
                        ? Border.all(
                            color: isDark
                                ? const Color(0xFF334155)
                                : const Color(0xFFE2E8F0),
                          )
                        : null,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  inviteCode,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.2,
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF0F172A),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  inviteLink,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: isDark
                                        ? const Color(0xFF94A3B8)
                                        : const Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed:
                                _isRegenerating ? null : _handleRegenerate,
                            tooltip:
                                l10n?.qrRegenerateTooltip ?? 'Regenerar código QR',
                            icon: _isRegenerating
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : AppIcon(
                                    icon: HugeIcons.strokeRoundedRefresh,
                                    size: 18,
                                    color: isDark
                                        ? const Color(0xFF94A3B8)
                                        : const Color(0xFF475569),
                                  ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => _copyCode(inviteCode),
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                backgroundColor: isDark
                                    ? Colors.white.withValues(alpha: 0.06)
                                    : Colors.black.withValues(alpha: 0.05),
                                side: showBorders
                                    ? BorderSide(
                                        color: isDark
                                            ? const Color(0xFF475569)
                                            : const Color(0xFFCBD5E1),
                                      )
                                    : BorderSide.none,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                l10n?.qrCopyCodeButton ?? 'Copiar código',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? Colors.white
                                      : const Color(0xFF0F172A),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _copyLink(inviteLink),
                              icon: AppIcon(
                                icon: HugeIcons.strokeRoundedLink01,
                                size: 15,
                                color: plan.accentColor,
                              ),
                              label: Text(
                                l10n?.qrCopyLinkButton ?? 'Copiar enlace',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: plan.accentColor,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                backgroundColor:
                                    plan.accentColor.withValues(alpha: 0.12),
                                side: showBorders
                                    ? BorderSide(
                                        color: plan.accentColor
                                            .withValues(alpha: 0.45),
                                      )
                                    : BorderSide.none,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 44,
                        child: ElevatedButton.icon(
                          onPressed: () => _shareInvite(
                            code: inviteCode,
                            inviteLink: inviteLink,
                            groupName: groupName,
                          ),
                          icon: const AppIcon(
                            icon: HugeIcons.strokeRoundedShare01,
                            size: 17,
                            color: Colors.white,
                          ),
                          label: Text(
                            l10n?.qrShareInviteButton ?? 'Compartir invitación',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: plan.accentColor,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Invite by email section
                Text(
                  l10n?.qrInviteByEmailHeader ??
                      'Invitar por correo electrónico',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: plan.defaultRoles.map((role) {
                    final selected = _selectedRole == role;
                    return ChoiceChip(
                      label: Text(_localizedTeamRole(l10n, role)),
                      selected: selected,
                      onSelected: (_) => setState(() => _selectedRole = role),
                      backgroundColor: isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFF1F5F9),
                      selectedColor: plan.accentColor.withValues(alpha: 0.16),
                      labelStyle: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            selected ? FontWeight.w800 : FontWeight.w500,
                        color: selected
                            ? plan.accentColor
                            : (isDark
                                ? const Color(0xFFCBD5E1)
                                : const Color(0xFF475569)),
                      ),
                      side: showBorders
                          ? BorderSide(
                              color: selected
                                  ? plan.accentColor
                                  : (isDark
                                      ? const Color(0xFF334155)
                                      : const Color(0xFFE2E8F0)),
                            )
                          : BorderSide.none,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: l10n?.qrEmailHint ?? 'correo@clinica.com',
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(12),
                            child: AppIcon(
                              icon: HugeIcons.strokeRoundedMail01,
                              size: 18,
                              color: isDark
                                  ? const Color(0xFF94A3B8)
                                  : const Color(0xFF64748B),
                            ),
                          ),
                          filled: true,
                          fillColor: isDark
                              ? const Color(0xFF1E293B)
                              : const Color(0xFFF8FAFC),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: showBorders
                                ? BorderSide(
                                    color: isDark
                                        ? const Color(0xFF334155)
                                        : const Color(0xFFE2E8F0),
                                  )
                                : BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: showBorders
                                ? BorderSide(
                                    color: isDark
                                        ? const Color(0xFF334155)
                                        : const Color(0xFFE2E8F0),
                                  )
                                : BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                              color: plan.accentColor.withValues(alpha: 0.5),
                              width: 1.4,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _handleInvite,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: plan.accentColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        child: _isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                l10n?.qrAddMemberButton ?? 'Agregar',
                                style: const TextStyle(fontWeight: FontWeight.w800),
                              ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Pantalla de escáner QR real usando `mobile_scanner`.
class QrScannerPage extends StatefulWidget {
  const QrScannerPage({super.key});

  @override
  State<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends State<QrScannerPage> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  bool _hasPopped = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_hasPopped) return;
    for (final barcode in capture.barcodes) {
      final raw = barcode.rawValue?.trim();
      if (raw != null && raw.isNotEmpty) {
        _hasPopped = true;
        HapticFeedback.mediumImpact();
        Navigator.pop(context, raw);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
          ),
          // Visor central limpio
          IgnorePointer(
            child: Center(
              child: Container(
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.92),
                    width: 2.5,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ScannerCircleButton(
                        icon: HugeIcons.strokeRoundedCancel01,
                        tooltip: AppLocalizations.of(context)?.qrScannerCloseTooltip ?? 'Cerrar escáner',
                        onPressed: () => Navigator.pop(context),
                      ),
                      _ScannerCircleButton(
                        icon: HugeIcons.strokeRoundedFlash,
                        tooltip: AppLocalizations.of(context)?.qrScannerTorchTooltip ?? 'Linterna',
                        onPressed: () => _controller.toggleTorch(),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.64),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      AppLocalizations.of(context)?.qrScannerHint ??
                          'Apunta al código QR de tu familia, clínica, veterinaria u hospital para activar tu acceso.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.5,
                        height: 1.35,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScannerCircleButton extends StatelessWidget {
  final AppIconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _ScannerCircleButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        icon: AppIcon(icon: icon, color: Colors.white, size: 22),
      ),
    );
  }
}

/// Hoja modal para unirse a un plan Familiar, Clínica, Veterinaria u Hospital
/// escaneando un código QR o ingresando el código de invitación.
class RedeemInviteSheet extends StatefulWidget {
  const RedeemInviteSheet({super.key});

  static Future<bool?> show(BuildContext context) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => const RedeemInviteSheet(),
    );
  }

  @override
  State<RedeemInviteSheet> createState() => _RedeemInviteSheetState();
}

class _RedeemInviteSheetState extends State<RedeemInviteSheet> {
  final TextEditingController _codeController = TextEditingController();
  bool _isRedeeming = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _openScanner() async {
    HapticFeedback.lightImpact();
    final scanned = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const QrScannerPage()),
    );
    if (scanned == null || scanned.trim().isEmpty || !mounted) return;
    _codeController.text = scanned.trim();
    await _handleRedeem();
  }

  Future<void> _handleRedeem() async {
    final l10n = AppLocalizations.of(context);
    final rawCode = _codeController.text.trim();
    if (rawCode.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n?.qrCodeEmptySnack ??
                'Escanea un QR o ingresa el código de invitación.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final user = context.read<AuthService>().currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n?.qrLoginRequiredSnack ??
                'Inicia sesión para activar tu acceso compartido.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final subNotifier = context.read<SubscriptionNotifier>();
    final subService = context.read<SubscriptionService>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final prefNotifier = context.read<PreferenceNotifier>();
    final profileName = context.read<ProfileNotifier>().userName;

    setState(() => _isRedeeming = true);
    HapticFeedback.mediumImpact();
    try {
      final joinedName = await subNotifier.redeemInviteCode(
        userId: user.uid,
        userEmail: user.email,
        userDisplayName: profileName ?? user.displayName,
        rawCode: rawCode,
        service: subService,
      );
      if (subNotifier.isSharedMember && subNotifier.isMultiUserPlan) {
        FirestoreService.activeWorkspaceOwnerUid = subNotifier.ownerUid;
      }
      await caregiverNotifier.activateWorkspaceForPlan(
        plan: subNotifier.activePlan,
        preferenceNotifier: prefNotifier,
        userId: user.uid,
      );
      if (mounted) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.qrAccessActivatedSnack(joinedName) ??
                  'Acceso activado en $joinedName',
            ),
            backgroundColor: const Color(0xFF059669),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceFirst('Exception: ', '')),
            backgroundColor: AppTheme.errorColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isRedeeming = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final primaryBtnBg = isDark ? Colors.white : const Color(0xFF0F172A);
    final primaryBtnFg = isDark ? const Color(0xFF0F172A) : Colors.white;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: FrostedGlassBottomSheet(
        borderRadius: 28,
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: (isDark ? Colors.white : Colors.black)
                      .withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: (isDark ? Colors.white : Colors.black)
                        .withValues(alpha: isDark ? 0.08 : 0.05),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: AppIcon(
                    icon: HugeIcons.strokeRoundedQrCodeScan,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                    size: 21,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)?.qrJoinWithCodeTitle ??
                            'Únete con un código QR',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.2,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppLocalizations.of(context)?.qrJoinWithCodeDesc ??
                            'Escanea el QR o ingresa el código de invitación para activar tu acceso dentro de un grupo familiar o una empresa (hospital, clínica o veterinaria).',
                        style: TextStyle(
                          fontSize: 12.8,
                          height: 1.38,
                          color: isDark
                              ? const Color(0xFF94A3B8)
                              : const Color(0xFF475569),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _isRedeeming ? null : _openScanner,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBtnBg,
                  foregroundColor: primaryBtnFg,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: AppIcon(
                  icon: HugeIcons.strokeRoundedCamera01,
                  size: 18,
                  color: primaryBtnFg,
                ),
                label: Text(
                  AppLocalizations.of(context)?.qrScanCodeButton ??
                      'Escanear código QR',
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: (isDark ? Colors.white : Colors.black)
                        .withValues(alpha: 0.1),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    AppLocalizations.of(context)?.qrOrEnterManually ??
                        'o ingresa el código manualmente',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: isDark
                          ? const Color(0xFF64748B)
                          : const Color(0xFF94A3B8),
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: (isDark ? Colors.white : Colors.black)
                        .withValues(alpha: 0.1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _codeController,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                hintText: 'MD-7K9P-2X4M',
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: AppIcon(
                    icon: HugeIcons.strokeRoundedQrCode,
                    size: 18,
                    color: isDark
                        ? const Color(0xFF94A3B8)
                        : const Color(0xFF64748B),
                  ),
                ),
                filled: true,
                fillColor: isDark
                    ? const Color(0xFF1A2234)
                    : const Color(0xFFF8FAFC),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: isDark
                        ? const Color(0xFF2D384F)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: isDark
                        ? const Color(0xFF2D384F)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 46,
              child: OutlinedButton(
                onPressed: _isRedeeming ? null : _handleRedeem,
                style: OutlinedButton.styleFrom(
                  foregroundColor:
                      isDark ? Colors.white : const Color(0xFF0F172A),
                  side: BorderSide(
                    color: (isDark ? Colors.white : Colors.black)
                        .withValues(alpha: isDark ? 0.18 : 0.14),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: _isRedeeming
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        AppLocalizations.of(context)?.qrActivateAccessButton ??
                            'Activar acceso',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
