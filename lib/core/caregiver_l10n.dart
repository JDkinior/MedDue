import 'package:meditime/l10n/generated/app_localizations.dart';

/// Translates canonical Spanish values stored in Firestore for caregiver/pet
/// profiles into localized UI strings without altering stored records.
class CaregiverL10n {
  CaregiverL10n._();

  static String relationship(AppLocalizations? l10n, String value) {
    if (l10n == null) return value;
    switch (value.trim()) {
      case 'Hijo/a':
        return l10n.cgRelChild;
      case 'Padre/Madre':
        return l10n.cgRelParent;
      case 'Abuelo/a':
        return l10n.cgRelGrandparent;
      case 'Pareja':
        return l10n.cgRelPartner;
      case 'Hermano/a':
        return l10n.cgRelSibling;
      case 'Paciente':
        return l10n.cgRelPatient;
      case 'Residente':
        return l10n.cgRelResident;
      case 'Familiar Vinculado':
        return l10n.cgRelLinkedFamily;
      case 'Tutor Vinculado':
        return l10n.cgRelLinkedTutor;
      case 'Mascota propia':
        return l10n.cgRelOwnPet;
      case 'Paciente en clínica':
        return l10n.cgRelClinicPet;
      case 'En observación':
        return l10n.cgRelObservation;
      case 'En adopción':
        return l10n.cgRelAdoption;
      case 'Personalizado':
        return l10n.cgOptCustom;
      default:
        return value;
    }
  }

  static String category(AppLocalizations? l10n, String value) {
    if (l10n == null) return value;
    final trimmed = value.trim();
    if (trimmed == 'Personalizado') return l10n.cgOptCustom;
    final floorMatch = RegExp(r'^Piso\s+(\S+)$').firstMatch(trimmed);
    if (floorMatch != null) {
      return l10n.cgCatFloor(floorMatch.group(1)!);
    }
    final wingMatch = RegExp(r'^Pabellón\s+(\S+)$').firstMatch(trimmed);
    if (wingMatch != null) {
      return l10n.cgCatWing(wingMatch.group(1)!);
    }
    return value;
  }

  static String bloodType(AppLocalizations? l10n, String value) {
    if (l10n == null) return value;
    switch (value.trim()) {
      case 'No lo sé':
        return l10n.cgOptUnknown;
      case 'Personalizado':
        return l10n.cgOptCustom;
      default:
        return value;
    }
  }

  static String species(AppLocalizations? l10n, String value) {
    if (l10n == null) return value;
    switch (value.trim()) {
      case 'Canino (Perro)':
        return l10n.cgSpecDog;
      case 'Felino (Gato)':
        return l10n.cgSpecCat;
      case 'Equino (Caballo)':
        return l10n.cgSpecHorse;
      case 'Bovino':
        return l10n.cgSpecBovine;
      case 'Ave':
        return l10n.cgSpecBird;
      case 'Roedor / Conejo':
        return l10n.cgSpecRodent;
      case 'Porcino':
        return l10n.cgSpecPorcine;
      case 'Exótico':
        return l10n.cgSpecExotic;
      case 'Personalizado':
        return l10n.cgOptCustom;
      default:
        return value;
    }
  }
}
