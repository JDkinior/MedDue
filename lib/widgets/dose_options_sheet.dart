import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/core/utils.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/screens/medication/editar_tratamiento_page.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/frosted_glass_bottom_sheet.dart';

/// Muestra el bottom sheet con las opciones completas para una dosis:
/// marcar como tomada, omitida, aplazar, editar (solo esta dosis o tratamiento
/// completo) y eliminar tratamiento.
void showDoseOptionsSheet(
  BuildContext context, {
  required Tratamiento tratamiento,
  required DateTime doseTime,
  required DoseStatus status,
  CaregiverProfile? profile,
}) {
  final authService = Provider.of<AuthService>(context, listen: false);
  final firestoreService = Provider.of<FirestoreService>(
    context,
    listen: false,
  );
  final preferenceNotifier = Provider.of<PreferenceNotifier>(
    context,
    listen: false,
  );
  final user = authService.currentUser;
  if (user == null) return;

  final scaffoldMessenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final palette = AppTheme.of(context);
  final showBorders = palette.showCardBorder || palette.highContrast;

  Widget buildDeferOption(BuildContext ctx, int minutes, String label) {
    return InkWell(
      onTap: () => Navigator.pop(ctx, minutes),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withValues(alpha: showBorders ? 0.05 : 0.10),
          border: showBorders
              ? Border.all(
                  color: AppTheme.primaryColor.withValues(alpha: 0.15),
                )
              : null,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.35),
    builder: (BuildContext sheetCtx) {
      final isDark = Theme.of(sheetCtx).brightness == Brightness.dark;
      return FrostedGlassBottomSheet(
        padding: EdgeInsets.only(
          top: 8,
          left: 20,
          right: 20,
          bottom: MediaQuery.of(sheetCtx).padding.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Drag Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
                margin: const EdgeInsets.only(bottom: 20),
              ),
            ),
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: AppIcon(
                    icon: HugeIcons.strokeRoundedFirstAidKit,
                    color: AppTheme.primaryColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n?.doseOptionsTitle ?? 'Opciones de la Dosis',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${tratamiento.nombreMedicamento} • ${AppUtils.formatDoseTime(doseTime)}',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.secondaryTextColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Section 1: Main Completion Action
            if (status != DoseStatus.tomada) ...[
              InkWell(
                onTap: () async {
                  Navigator.of(sheetCtx).pop();
                  await NotificationService.cancelSnoozeForTreatment(
                    prescriptionAlarmId: tratamiento.prescriptionAlarmId,
                    docId: tratamiento.id,
                    doseTime: doseTime,
                  );
                  final inventoryResult = await firestoreService
                      .updateDoseStatus(
                        user.uid,
                        tratamiento.id,
                        doseTime,
                        DoseStatus.tomada,
                        profile,
                      );
                  await NotificationService.rescheduleNextPendingDose(
                    tratamiento,
                    user.uid,
                    profile,
                  );
                  if (inventoryResult?.stockBajo == true) {
                    scaffoldMessenger.showSnackBar(
                      SnackBar(
                        content: Text(
                          l10n?.lowStockWarning(
                                inventoryResult!.dosisRestantes,
                              ) ??
                              'Stock bajo: te quedan ${inventoryResult!.dosisRestantes} dosis',
                        ),
                      ),
                    );
                  } else {
                    scaffoldMessenger.showSnackBar(
                      SnackBar(
                        content: Text(
                          l10n?.doseMarkedTaken ??
                              'Dosis marcada como tomada.',
                        ),
                      ),
                    );
                  }
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.successColor.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: showBorders
                        ? Border.all(
                            color: AppTheme.successColor.withValues(alpha: 0.2),
                          )
                        : null,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.successColor.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const AppIcon(
                          icon: HugeIcons.strokeRoundedTick02,
                          color: AppTheme.successColor,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n?.markAsTaken ?? 'Marcar como tomada',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.successColor,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n?.markAsTakenDesc ??
                                  'Descuenta del inventario automáticamente',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.secondaryTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Section 2: Quick Adjustments Group
            Material(
              color: isDark ? AppTheme.surfaceColor : const Color(0xFFF4F6F9),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: showBorders
                      ? Border.all(
                          color:
                              isDark
                                  ? AppTheme.borderColor
                                  : const Color(0xFFE5E9F0),
                        )
                      : null,
                ),
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      leading: CircleAvatar(
                        backgroundColor:
                            isDark
                                ? AppTheme.errorColor.withValues(alpha: 0.1)
                                : const Color(0xFFE8ECF2),
                        child: const AppIcon(
                          icon: HugeIcons.strokeRoundedCancel01,
                          color: AppTheme.errorColor,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        l10n?.markAsSkipped ?? 'Marcar como omitida',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryTextColor,
                        ),
                      ),
                      subtitle: Text(
                        l10n?.markAsSkippedDesc ??
                            'No descontará inventario pero registrará la omisión',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.secondaryTextColor,
                        ),
                      ),
                      onTap: () async {
                        Navigator.of(sheetCtx).pop();
                        await NotificationService.cancelSnoozeForTreatment(
                          prescriptionAlarmId: tratamiento.prescriptionAlarmId,
                          docId: tratamiento.id,
                          doseTime: doseTime,
                        );
                        await firestoreService.updateDoseStatus(
                          user.uid,
                          tratamiento.id,
                          doseTime,
                          DoseStatus.omitida,
                          profile,
                        );
                        await NotificationService.rescheduleNextPendingDose(
                          tratamiento,
                          user.uid,
                          profile,
                        );
                        scaffoldMessenger.showSnackBar(
                          SnackBar(
                            content: Text(
                              l10n?.doseMarkedSkipped ??
                                  'Dosis marcada como omitida.',
                            ),
                          ),
                        );
                      },
                    ),
                    Divider(
                      height: 1,
                      color:
                          isDark
                              ? AppTheme.borderColor
                              : const Color(0xFFEAECEF),
                    ),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      leading: CircleAvatar(
                        backgroundColor:
                            isDark
                                ? Colors.orange.withValues(alpha: 0.1)
                                : const Color(0xFFE8ECF2),
                        child: const AppIcon(
                          icon: HugeIcons.strokeRoundedNotificationSnooze01,
                          color: Colors.orange,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        l10n?.deferDose ?? 'Aplazar dosis',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryTextColor,
                        ),
                      ),
                      subtitle: Text(
                        l10n?.deferDoseDesc ??
                            'Pospone la toma 10, 15, 30 o 60 minutos',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.secondaryTextColor,
                        ),
                      ),
                      onTap: () async {
                        Navigator.of(sheetCtx).pop();
                        final minutes = await showModalBottomSheet<int>(
                          context: context,
                          backgroundColor: Colors.transparent,
                          barrierColor: Colors.black.withValues(alpha: 0.35),
                          builder:
                              (ctx) => FrostedGlassBottomSheet(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Center(
                                      child: Container(
                                        width: 40,
                                        height: 4,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[300],
                                          borderRadius: BorderRadius.circular(
                                            2,
                                          ),
                                        ),
                                        margin: const EdgeInsets.only(
                                          bottom: 20,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      l10n?.deferDose ?? 'Aplazar dosis',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.primaryTextColor,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      l10n?.deferSelectTime ??
                                          'Selecciona cuánto tiempo deseas posponer la toma:',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: AppTheme.secondaryTextColor,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 20),
                                    GridView.count(
                                      crossAxisCount: 2,
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      mainAxisSpacing: 12,
                                      crossAxisSpacing: 12,
                                      childAspectRatio: 2.2,
                                      children: [
                                        for (final mins in <int>{
                                          preferenceNotifier.snoozeDuration,
                                          10,
                                          15,
                                          30,
                                          60,
                                        }.take(4))
                                          buildDeferOption(
                                            ctx,
                                            mins,
                                            mins == 60
                                                ? (l10n?.deferPlusOneHour ??
                                                    '+1 hora')
                                                : (l10n?.deferPlusMinutes(
                                                      mins,
                                                    ) ??
                                                    '+$mins min'),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                  ],
                                ),
                              ),
                        );

                        if (minutes != null) {
                          final newDoseTime = doseTime.add(
                            Duration(minutes: minutes),
                          );
                          await NotificationService.cancelSnoozeForTreatment(
                            prescriptionAlarmId:
                                tratamiento.prescriptionAlarmId,
                            docId: tratamiento.id,
                            doseTime: doseTime,
                          );
                          final updatedTratamiento = await firestoreService
                              .deferOrMoveSingleDose(
                                userId: user.uid,
                                docId: tratamiento.id,
                                oldDoseTime: doseTime,
                                newDoseTime: newDoseTime,
                                newStatus: DoseStatus.aplazada,
                                profile: profile,
                              );
                          await NotificationService.rescheduleNextPendingDose(
                            updatedTratamiento ?? tratamiento,
                            user.uid,
                            profile,
                          );
                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text(
                                l10n?.doseDeferredMinutes(minutes) ??
                                    'Dosis aplazada por $minutes minutos.',
                              ),
                            ),
                          );
                        }
                      },
                    ),
                    Divider(
                      height: 1,
                      color:
                          isDark
                              ? AppTheme.borderColor
                              : const Color(0xFFEAECEF),
                    ),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      leading: CircleAvatar(
                        backgroundColor:
                            isDark
                                ? AppTheme.primaryColor.withValues(alpha: 0.1)
                                : const Color(0xFFE8ECF2),
                        child: AppIcon(
                          icon: HugeIcons.strokeRoundedPencilEdit02,
                          color: AppTheme.primaryColor,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        l10n?.editTreatment ?? 'Editar tratamiento',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryTextColor,
                        ),
                      ),
                      subtitle: Text(
                        l10n?.editTreatmentDesc ??
                            'Modificar solo esta dosis o el tratamiento completo',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.secondaryTextColor,
                        ),
                      ),
                      onTap: () {
                        Navigator.of(sheetCtx).pop();
                        _showEditOptionsDialog(
                          context: context,
                          tratamiento: tratamiento,
                          doseTime: doseTime,
                          activeProfile: profile,
                          user: user,
                          scaffoldMessenger: scaffoldMessenger,
                          firestoreService: firestoreService,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Section 3: Destructive Action
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              tileColor: AppTheme.errorColor.withValues(alpha: 0.08),
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.errorColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const AppIcon(
                  icon: HugeIcons.strokeRoundedDelete02,
                  color: AppTheme.errorColor,
                  size: 20,
                ),
              ),
              title: Text(
                l10n?.deleteTreatment ?? 'Eliminar tratamiento',
                style: const TextStyle(
                  color: AppTheme.errorColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                l10n?.deleteTreatmentDesc ??
                    'Remueve este tratamiento y todas sus alarmas',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppTheme.errorColor,
                ),
              ),
              onTap: () async {
                Navigator.of(sheetCtx).pop();
                showDialog(
                  context: context,
                  builder: (BuildContext dialogCtx) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      title: Text(
                        l10n?.confirmDeleteTitle ?? 'Confirmar eliminación',
                        style: const TextStyle(
                          color: AppTheme.errorColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      content: Text(
                        l10n?.confirmDeleteMessage ??
                            '¿Estás seguro de que deseas eliminar este tratamiento?',
                      ),
                      actions: <Widget>[
                        TextButton(
                          child: Text(l10n?.cancel ?? 'Cancelar'),
                          onPressed: () {
                            Navigator.of(dialogCtx).pop();
                          },
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: AppTheme.errorColor,
                          ),
                          child: Text(l10n?.commonDelete ?? 'Eliminar'),
                          onPressed: () async {
                            Navigator.of(dialogCtx).pop();
                            await NotificationService.revokeTreatmentLocally(
                              user.uid,
                              tratamiento.id,
                            );
                            await NotificationService.cancelTreatmentAlarms(
                              tratamiento.prescriptionAlarmId,
                              docId: tratamiento.id,
                            );
                            await firestoreService.deleteTratamiento(
                              user.uid,
                              tratamiento.id,
                              profile,
                            );
                            scaffoldMessenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  l10n?.treatmentDeleted ??
                                      'Tratamiento eliminado.',
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      );
    },
  );
}

void _showEditOptionsDialog({
  required BuildContext context,
  required Tratamiento tratamiento,
  required DateTime doseTime,
  CaregiverProfile? activeProfile,
  required dynamic user,
  required ScaffoldMessengerState scaffoldMessenger,
  required FirestoreService firestoreService,
}) async {
  final l10n = AppLocalizations.of(context);
  final palette = AppTheme.of(context);
  final showBorders = palette.showCardBorder || palette.highContrast;
  final formattedDoseTime = AppUtils.formatDoseTime(doseTime);
  final option = await showModalBottomSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.35),
    builder:
        (BuildContext sheetCtx) => FrostedGlassBottomSheet(
          padding: EdgeInsets.only(
            top: 12,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(sheetCtx).padding.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
                margin: const EdgeInsets.only(bottom: 18),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: AppIcon(
                      icon: HugeIcons.strokeRoundedNoteEdit,
                      color: AppTheme.primaryColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n?.whatToEdit ?? '¿Qué deseas editar?',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryTextColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${tratamiento.nombreMedicamento} • $formattedDoseTime',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.secondaryTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Material(
                color: AppTheme.surfaceColor,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: showBorders ? Border.all(color: AppTheme.borderColor) : null,
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                        ),
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.primaryColor.withValues(
                            alpha: 0.1,
                          ),
                          child: AppIcon(
                            icon: HugeIcons.strokeRoundedCalendar04,
                            color: AppTheme.primaryColor,
                            size: 20,
                          ),
                        ),
                        title: Text(
                          l10n?.editSingleDose ?? 'Editar solo esta dosis',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primaryTextColor,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Text(
                          l10n?.editSingleDoseDesc(formattedDoseTime) ??
                              'Cambiar la hora programada para esta toma ($formattedDoseTime)',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppTheme.secondaryTextColor,
                          ),
                        ),
                        trailing: const AppIcon(
                          icon: HugeIcons.strokeRoundedArrowRight01,
                          size: 20,
                        ),
                        onTap: () => Navigator.of(sheetCtx).pop('single_dose'),
                      ),
                      Divider(height: 1, color: AppTheme.borderColor),
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            bottom: Radius.circular(16),
                          ),
                        ),
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.primaryColor.withValues(
                            alpha: 0.1,
                          ),
                          child: AppIcon(
                            icon: HugeIcons.strokeRoundedPill,
                            color: AppTheme.primaryColor,
                            size: 20,
                          ),
                        ),
                        title: Text(
                          l10n?.editFullTreatment ??
                              'Editar tratamiento completo',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primaryTextColor,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Text(
                          l10n?.editFullTreatmentDesc ??
                              'Modificar medicamento, horarios, duración e inventario',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppTheme.secondaryTextColor,
                          ),
                        ),
                        trailing: const AppIcon(
                          icon: HugeIcons.strokeRoundedArrowRight01,
                          size: 20,
                        ),
                        onTap:
                            () => Navigator.of(sheetCtx).pop('full_treatment'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
  );

  if (option == 'single_dose') {
    if (!context.mounted) return;
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(doseTime),
    );
    if (pickedTime != null) {
      final newDoseTime = DateTime(
        doseTime.year,
        doseTime.month,
        doseTime.day,
        pickedTime.hour,
        pickedTime.minute,
      );
      await NotificationService.cancelSnoozeForTreatment(
        prescriptionAlarmId: tratamiento.prescriptionAlarmId,
        docId: tratamiento.id,
        doseTime: doseTime,
      );
      final updatedTratamiento = await firestoreService.deferOrMoveSingleDose(
        userId: user.uid,
        docId: tratamiento.id,
        oldDoseTime: doseTime,
        newDoseTime: newDoseTime,
        profile: activeProfile,
      );
      await NotificationService.rescheduleNextPendingDose(
        updatedTratamiento ?? tratamiento,
        user.uid,
        activeProfile,
      );
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text(
            l10n?.doseTimeChanged ?? 'Hora de la dosis modificada.',
          ),
        ),
      );
    }
  } else if (option == 'full_treatment') {
    if (!context.mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder:
            (_) => EditarTratamientoPage(
              tratamiento: tratamiento,
              profile: activeProfile,
            ),
      ),
    );
  }
}
