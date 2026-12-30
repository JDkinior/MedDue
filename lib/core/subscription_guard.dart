// lib/core/subscription_guard.dart
import 'package:flutter/material.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/screens/subscription/subscription_page.dart';

/// Centralized guard for checking feature access and gating in MediTime.
class SubscriptionGuard {
  SubscriptionGuard._();

  /// Checks if the user can add a new treatment.
  /// If limit is reached, opens SubscriptionPage and returns false.
  static Future<bool> canAddTreatment(BuildContext context) async {
    final subNotifier = context.read<SubscriptionNotifier>();
    if (subNotifier.isPremium) return true;

    final authService = context.read<AuthService>();
    final firestoreService = context.read<FirestoreService>();
    final userId = authService.currentUser?.uid;
    if (userId == null) return true;

    List<Tratamiento>? treatments = firestoreService.getCachedMedicamentos(userId);
    if (treatments == null || treatments.isEmpty) {
      try {
        treatments = await firestoreService
            .getMedicamentosStream(userId)
            .first
            .timeout(const Duration(seconds: 2));
      } catch (_) {
        return true;
      }
    }

    final now = DateTime.now();
    final activeCount = treatments.where((t) => t.fechaFinTratamiento.isAfter(now)).length;

    if (!subNotifier.canAddTreatment(activeCount)) {
      if (context.mounted) {
        final l10n = AppLocalizations.of(context);
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SubscriptionPage(
              sourceFeature: l10n?.guardMoreTreatments ??
                  'más de 3 tratamientos a la vez',
            ),
          ),
        );
      }
      return false;
    }
    return true;
  }

  /// Checks if the user can add a caregiver / animal profile.
  /// If limit is reached, opens SubscriptionPage and returns false.
  static Future<bool> canAddProfile(BuildContext context, {bool isAnimal = false}) async {
    final subNotifier = context.read<SubscriptionNotifier>();
    final hasModeAccess =
        isAnimal ? subNotifier.canUseAnimalMode : subNotifier.canUseCaregiverMode;
    if (hasModeAccess) return true;

    final caregiverNotifier = context.read<CaregiverNotifier>();
    final currentCount = caregiverNotifier.managedProfiles.length;

    if (subNotifier.isPremium || !subNotifier.canAddCaregiverProfile(currentCount)) {
      if (context.mounted) {
        final l10n = AppLocalizations.of(context);
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SubscriptionPage(
              sourceFeature: isAnimal
                  ? (l10n?.guardPetProfiles ??
                      'perfiles de mascotas (Pro Personal, Familiar o Veterinarias)')
                  : (l10n?.guardPatientProfiles ??
                      'perfiles de pacientes (Pro Familiar, Clínicas u Hospitales)'),
              initialSegment: PlanSegment.personalFamily,
              initialPlanId: isAnimal
                  ? SubscriptionPlans.proPersonal.id
                  : SubscriptionPlans.proFamily.id,
              openCatalogDirectly: true,
            ),
          ),
        );
      }
      return false;
    }
    return true;
  }

  /// Checks if the user can export PDF reports.
  /// If not premium, opens SubscriptionPage and returns false.
  static Future<bool> canExportPdf(BuildContext context) async {
    final subNotifier = context.read<SubscriptionNotifier>();
    if (subNotifier.canExportPdf) return true;

    if (context.mounted) {
      final l10n = AppLocalizations.of(context);
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SubscriptionPage(
            sourceFeature: l10n?.guardExportPdf ??
                'la exportación de reportes en PDF para el médico',
          ),
        ),
      );
    }
    return false;
  }

  /// Checks if the user can use voice assistant.
  /// If not premium, opens SubscriptionPage and returns false.
  static Future<bool> canUseVoiceAssistant(BuildContext context) async {
    final subNotifier = context.read<SubscriptionNotifier>();
    if (subNotifier.canUseVoiceAssistant) return true;

    if (context.mounted) {
      final l10n = AppLocalizations.of(context);
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SubscriptionPage(
            sourceFeature: l10n?.guardVoiceAssistant ??
                'el asistente por voz con Inteligencia Artificial',
          ),
        ),
      );
    }
    return false;
  }

  /// Checks if the user can activate Caregiver Mode.
  /// If current plan does not include it, opens SubscriptionPage targeting Familiar/Enterprise.
  static Future<bool> canActivateCaregiverMode(BuildContext context) async {
    final subNotifier = context.read<SubscriptionNotifier>();
    if (subNotifier.canUseCaregiverMode) return true;

    if (context.mounted) {
      final l10n = AppLocalizations.of(context);
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SubscriptionPage(
            sourceFeature: l10n?.guardCaregiverMode ??
                'el Modo Cuidador (planes Familiar, Clínicas u Hospitales)',
            initialSegment: PlanSegment.personalFamily,
            initialPlanId: SubscriptionPlans.proFamily.id,
            openCatalogDirectly: true,
          ),
        ),
      );
    }
    return false;
  }

  /// Checks if the user can use Clinical / Hospital caregiver sub-mode.
  static Future<bool> canSelectCaregiverClinical(BuildContext context) async {
    final subNotifier = context.read<SubscriptionNotifier>();
    if (subNotifier.canUseCaregiverClinical) return true;

    if (context.mounted) {
      final l10n = AppLocalizations.of(context);
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SubscriptionPage(
            sourceFeature: l10n?.guardCaregiverClinical ??
                'el Modo Cuidador Clínico / Hospitalario',
            initialSegment: PlanSegment.enterprise,
            initialPlanId: SubscriptionPlans.clinicPro.id,
            openCatalogDirectly: true,
          ),
        ),
      );
    }
    return false;
  }

  /// Checks if the user can activate Animal Mode.
  /// If current plan does not include it, opens SubscriptionPage targeting Personal/Vet.
  static Future<bool> canActivateAnimalMode(BuildContext context) async {
    final subNotifier = context.read<SubscriptionNotifier>();
    if (subNotifier.canUseAnimalMode) return true;

    if (context.mounted) {
      final l10n = AppLocalizations.of(context);
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SubscriptionPage(
            sourceFeature: l10n?.guardAnimalMode ??
                'el Modo Animales (Pro Personal, Familiar o Veterinarias)',
            initialSegment: PlanSegment.personalFamily,
            initialPlanId: SubscriptionPlans.proPersonal.id,
            openCatalogDirectly: true,
          ),
        ),
      );
    }
    return false;
  }

  /// Checks if the user can use Veterinary Clinic multi-animal sub-mode.
  static Future<bool> canSelectAnimalClinic(BuildContext context) async {
    final subNotifier = context.read<SubscriptionNotifier>();
    if (subNotifier.canUseAnimalClinic) return true;

    if (context.mounted) {
      final l10n = AppLocalizations.of(context);
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SubscriptionPage(
            sourceFeature: l10n?.guardAnimalClinic ??
                'el Modo Clínica Veterinaria',
            initialSegment: PlanSegment.enterprise,
            initialPlanId: SubscriptionPlans.vetClinic.id,
            openCatalogDirectly: true,
          ),
        ),
      );
    }
    return false;
  }
}
