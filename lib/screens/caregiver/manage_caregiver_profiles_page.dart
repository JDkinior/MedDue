import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/screens/caregiver/add_edit_caregiver_profile_page.dart';
import 'package:meditime/core/subscription_guard.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/core/caregiver_l10n.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';

class ManageCaregiverProfilesPage extends StatefulWidget {
  final bool isAnimalMode;

  const ManageCaregiverProfilesPage({super.key, this.isAnimalMode = false});

  @override
  State<ManageCaregiverProfilesPage> createState() => _ManageCaregiverProfilesPageState();
}

class _ManageCaregiverProfilesPageState extends State<ManageCaregiverProfilesPage> {
  bool _isLoading = false;

  bool _getEffectiveAnimalMode() {
    return widget.isAnimalMode ||
        context.read<PreferenceNotifier>().isAnimalMode;
  }

  Future<void> _deleteProfile(String profileId, String profileName) async {
    final l10n = AppLocalizations.of(context);
    final isAnimal = _getEffectiveAnimalMode();
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const AppIcon(icon: HugeIcons.strokeRoundedAlert02, color: AppTheme.errorColor),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                isAnimal
                    ? (l10n?.cgDeletePetTitle ?? 'Eliminar Mascota')
                    : (l10n?.cgDeletePatientTitle ?? 'Eliminar Paciente'),
              ),
            ),
          ],
        ),
        content: Text(
          isAnimal
              ? (l10n?.cgDeletePetBody(profileName) ??
                  '¿Estás seguro de que deseas eliminar a "$profileName"?\n\nEsta acción borrará permanentemente sus medicamentos y tratamientos asociados.')
              : (l10n?.cgDeletePatientBody(profileName) ??
                  '¿Estás seguro de que deseas eliminar a "$profileName"?\n\nEsta acción borrará permanentemente sus medicamentos e historial asociados.'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n?.commonCancel ?? 'Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n?.commonDelete ?? 'Eliminar'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    setState(() => _isLoading = true);
    try {
      final userId = context.read<AuthService>().currentUser?.uid;
      if (userId == null) throw Exception('No se encontró el ID del usuario.');

      final caregiverNotifier = context.read<CaregiverNotifier>();
      final firestoreService = context.read<FirestoreService>();

      final profile = caregiverNotifier.managedProfiles.firstWhere((p) => p.id == profileId);
      final deletedMeds = await firestoreService.clearAllMedicamentos(userId, profile);
      for (final m in deletedMeds) {
        try {
          await NotificationService.revokeTreatmentLocally(userId, m.id);
        } catch (_) {}
        if (m.prescriptionAlarmId != 0) {
          try {
            await NotificationService.cancelTreatmentAlarms(
              m.prescriptionAlarmId,
              docId: m.id,
            );
          } catch (_) {}
        }
      }
      await firestoreService.deleteCaregiverProfile(userId, profileId);
      await caregiverNotifier.loadProfiles(userId);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isAnimal
                  ? (l10n?.cgDeletedPetSnack ?? 'Mascota eliminada exitosamente.')
                  : (l10n?.cgDeletedPatientSnack ??
                      'Paciente eliminado exitosamente.'),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.cgDeleteErrorSnack('$e') ?? 'Error al eliminar: $e',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _editProfile(CaregiverProfile profile) async {
    final isAnimal = _getEffectiveAnimalMode();
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditCaregiverProfilePage(
          initialProfile: profile,
          isAnimalMode: isAnimal,
        ),
      ),
    );
    if (mounted) {
      final userId = context.read<AuthService>().currentUser?.uid;
      if (userId != null) {
        await context.read<CaregiverNotifier>().loadProfiles(userId);
      }
    }
  }

  Future<void> _addProfile() async {
    final isAnimal = _getEffectiveAnimalMode();
    final canProceed = await SubscriptionGuard.canAddProfile(context, isAnimal: isAnimal);
    if (!canProceed || !mounted) return;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditCaregiverProfilePage(
          isAnimalMode: isAnimal,
        ),
      ),
    );
    if (mounted) {
      final userId = context.read<AuthService>().currentUser?.uid;
      if (userId != null) {
        await context.read<CaregiverNotifier>().loadProfiles(userId);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefNotifier = context.watch<PreferenceNotifier>();
    final caregiverNotifier = context.watch<CaregiverNotifier>();
    final isAnimal = widget.isAnimalMode ||
        prefNotifier.isAnimalMode;
    final isClinico = isAnimal ? prefNotifier.animalModeType == 'veterinaria' : caregiverNotifier.modeType == CaregiverModeType.clinico;

    // Si estamos en modo animales, mostramos perfiles de animales si existen; de lo contrario todos
    final allProfiles = caregiverNotifier.managedProfiles;
    final profiles = isAnimal
        ? allProfiles.where((p) => p.isAnimal).toList()
        : allProfiles.where((p) => !p.isAnimal).toList();

    final countTotal = profiles.length;
    final countWithRoom = profiles.where((p) => p.roomNumber != null && p.roomNumber!.isNotEmpty).length;
    final countWithMicrochip = profiles.where((p) => p.microchip != null && p.microchip!.isNotEmpty).length;
    final countLinked = profiles.where((p) => p.isExternalUser).length;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: ModernAppBar(
        child: AppBar(
          centerTitle: true,
          title: Text(
            isAnimal
                ? (l10n?.cgManagePetsTitle ?? 'Gestión de Mascotas / Pacientes')
                : (l10n?.cgManagePatientsTitle ?? 'Gestión de Pacientes'),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: AppTheme.primaryTextColor,
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addProfile,
        backgroundColor: AppTheme.primaryColor,
        icon: AppIcon(icon: isAnimal ? HugeIcons.strokeRoundedPawPrint : HugeIcons.strokeRoundedUserAdd01, color: Colors.white),
        label: Text(
          isAnimal
              ? (l10n?.cgAddPetButton ?? 'Agregar Mascota')
              : (l10n?.cgAddPatientButton ?? 'Agregar Paciente'),
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Stack(
        children: [
          ModernContentFade(
            height: 28,
            child: ListView(
              padding: const EdgeInsets.all(16.0),
            children: [
              // Dashboard Stats Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primaryColor.withValues(alpha: 0.12),
                      AppTheme.primaryColor.withValues(alpha: 0.04),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: (AppTheme.of(context).showCardBorder ||
                          AppTheme.of(context).highContrast)
                      ? Border.all(
                          color: AppTheme.primaryColor.withValues(alpha: 0.2),
                        )
                      : null,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            AppIcon(icon: isAnimal ? HugeIcons.strokeRoundedPawPrint : HugeIcons.strokeRoundedChartNoAxesColumn, color: AppTheme.primaryColor, size: 22),
                            const SizedBox(width: 8),
                            Text(
                              isAnimal
                                  ? (l10n?.cgSummaryPetsTitle ??
                                      'Resumen de Mascotas')
                                  : (l10n?.cgSummaryPatientsTitle ??
                                      'Resumen de Pacientes'),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryTextColor,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            isAnimal
                                ? (l10n?.cgModeBadgeAnimals ?? 'Modo Animales')
                                : (isClinico
                                    ? (l10n?.cgModeBadgeClinical ??
                                        'Modo Clínico')
                                    : (l10n?.cgModeBadgeFamily ??
                                        'Modo Familiar')),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildStatItem(l10n?.cgStatTotal ?? 'Total', countTotal.toString(), isAnimal ? HugeIcons.strokeRoundedPawPrint : HugeIcons.strokeRoundedUserGroup, Colors.blue),
                        if (isAnimal)
                          _buildStatItem(l10n?.cgStatMicrochip ?? 'Con Microchip', countWithMicrochip.toString(), HugeIcons.strokeRoundedQrCode, Colors.teal)
                        else if (isClinico)
                          _buildStatItem(l10n?.cgStatInRoom ?? 'En Habitación', countWithRoom.toString(), HugeIcons.strokeRoundedBed, Colors.amber.shade700)
                        else
                          _buildStatItem(l10n?.cgStatLinked ?? 'Vinculados', countLinked.toString(), HugeIcons.strokeRoundedLink01, Colors.teal),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              Text(
                isAnimal
                    ? (l10n?.cgListPetsTitle ?? 'Listado de Mascotas')
                    : (l10n?.cgListPatientsTitle ?? 'Listado de Pacientes'),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryTextColor,
                ),
              ),
              const SizedBox(height: 12),

              if (profiles.isEmpty)
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    border: (context.watch<PreferenceNotifier>().showCardBorder || context.watch<PreferenceNotifier>().highContrast)
                        ? Border.all(color: AppTheme.borderColor)
                        : null,
                  ),
                  child: Column(
                    children: [
                      AppIcon(
icon: isAnimal ? HugeIcons.strokeRoundedPawPrint : HugeIcons.strokeRoundedUserSearch01,
size: 56,
color: AppTheme.secondaryTextColor.withValues(alpha: 0.5),
),
                      const SizedBox(height: 12),
                      Text(
                        isAnimal
                            ? (l10n?.cgEmptyPetsTitle ??
                                'No tienes mascotas registradas')
                            : (l10n?.cgEmptyPatientsTitle ??
                                'No tienes pacientes registrados'),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isAnimal
                            ? (l10n?.cgEmptyPetsDesc ??
                                'Agrega a tus mascotas o pacientes veterinarios para gestionar sus medicamentos y dosis.')
                            : (l10n?.cgEmptyPatientsDesc ??
                                'Agrega pacientes familiares o de hospital para gestionar sus medicamentos.'),
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: AppTheme.secondaryTextColor),
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        onPressed: _addProfile,
                        icon: const AppIcon(icon: HugeIcons.strokeRoundedAdd01),
                        label: Text(
                          isAnimal
                              ? (l10n?.cgAddFirstPet ??
                                  'Agregar Primera Mascota')
                              : (l10n?.cgAddFirstPatient ??
                                  'Agregar Primer Paciente'),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primaryColor,
                          backgroundColor: (AppTheme.of(context).showCardBorder ||
                                  AppTheme.of(context).highContrast)
                              ? null
                              : AppTheme.primaryColor.withValues(alpha: 0.10),
                          side: (AppTheme.of(context).showCardBorder ||
                                  AppTheme.of(context).highContrast)
                              ? BorderSide(color: AppTheme.primaryColor)
                              : BorderSide.none,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: profiles.length,
                  itemBuilder: (context, index) {
                    final profile = profiles[index];
                    final hexColor = profile.colorHex.toUpperCase().replaceAll('#', '');
                    final color = Color(int.parse(hexColor.length == 6 ? 'FF$hexColor' : hexColor, radix: 16));

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: (context.watch<PreferenceNotifier>().showCardBorder || context.watch<PreferenceNotifier>().highContrast)
                            ? Border.all(color: AppTheme.borderColor)
                            : null,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.02),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: color.withValues(alpha: 0.2),
                                child: profile.isAnimal
                                    ? AppIcon(icon: HugeIcons.strokeRoundedPawPrint, color: color, size: 22)
                                    : Text(
                                        profile.name.isNotEmpty ? profile.name[0].toUpperCase() : '?',
                                        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18),
                                      ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      profile.name,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.primaryTextColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      profile.isAnimal
                                          ? [
                                              if (profile.species != null &&
                                                  profile.species!.isNotEmpty)
                                                CaregiverL10n.species(
                                                  l10n,
                                                  profile.species!,
                                                ),
                                              if (profile.breed != null &&
                                                  profile.breed!.isNotEmpty)
                                                profile.breed!,
                                              if (profile.relationship.isNotEmpty)
                                                CaregiverL10n.relationship(
                                                  l10n,
                                                  profile.relationship,
                                                ),
                                            ].join(' • ')
                                          : CaregiverL10n.relationship(
                                              l10n,
                                              profile.relationship,
                                            ),
                                      style: TextStyle(fontSize: 13, color: AppTheme.secondaryTextColor),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: AppIcon(icon: HugeIcons.strokeRoundedPencilEdit02, color: AppTheme.primaryColor),
                                tooltip: l10n?.commonEdit ?? 'Editar',
                                onPressed: () => _editProfile(profile),
                              ),
                              IconButton(
                                icon: const AppIcon(icon: HugeIcons.strokeRoundedDelete02, color: AppTheme.errorColor),
                                tooltip: l10n?.commonDelete ?? 'Eliminar',
                                onPressed: () => _deleteProfile(profile.id, profile.name),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              if (profile.species != null && profile.species!.isNotEmpty)
                                _buildBadge(HugeIcons.strokeRoundedPawPrint, CaregiverL10n.species(l10n, profile.species!), AppTheme.primaryColor),
                              if (profile.breed != null && profile.breed!.isNotEmpty)
                                _buildBadge(HugeIcons.strokeRoundedInformationCircle, profile.breed!, Colors.teal),
                              if (profile.weight != null)
                                _buildBadge(HugeIcons.strokeRoundedJusticeScale01, '${profile.weight} kg', Colors.purple),
                              if (profile.microchip != null && profile.microchip!.isNotEmpty)
                                _buildBadge(HugeIcons.strokeRoundedQrCode, l10n?.cgBadgeChip(profile.microchip!) ?? 'Chip: ${profile.microchip}', Colors.indigo),
                              if (profile.category != null && profile.category!.isNotEmpty)
                                _buildBadge(HugeIcons.strokeRoundedDashboardSquare01, CaregiverL10n.category(l10n, profile.category!), AppTheme.primaryColor),
                              if (profile.roomNumber != null && profile.roomNumber!.isNotEmpty)
                                _buildBadge(
                                  HugeIcons.strokeRoundedDoor01,
                                  profile.isAnimal
                                      ? (l10n?.cgBadgeBox(profile.roomNumber!) ?? 'Box: ${profile.roomNumber}')
                                      : (l10n?.cgBadgeRoom(profile.roomNumber!) ?? 'Hab: ${profile.roomNumber}'),
                                  Colors.amber.shade800,
                                ),
                              if (profile.bloodType != null && profile.bloodType!.isNotEmpty)
                                _buildBadge(HugeIcons.strokeRoundedBloodType, CaregiverL10n.bloodType(l10n, profile.bloodType!), AppTheme.errorColor),
                              if (profile.isExternalUser)
                                _buildBadge(HugeIcons.strokeRoundedLink01, l10n?.cgBadgeLinked ?? 'Vinculado', Colors.teal),
                              if (profile.allergies != null && profile.allergies!.isNotEmpty)
                                _buildBadge(HugeIcons.strokeRoundedAlert02, l10n?.cgBadgeAllergies(profile.allergies!) ?? 'Alergias: ${profile.allergies}', Colors.orange.shade800),
                              if (profile.notes != null && profile.notes!.isNotEmpty)
                                _buildBadge(HugeIcons.strokeRoundedNote01, l10n?.cgBadgeHasNotes ?? 'Con notas', Colors.blueGrey),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              const SizedBox(height: 80), // bottom space for FAB
            ],
          ),
        ),
          if (_isLoading)
            Container(
              color: Colors.black.withValues(alpha: 0.3),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, AppIconData icon, Color color) {
    return Expanded(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: AppIcon(icon: icon, color: color, size: 20),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryTextColor,
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.secondaryTextColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(AppIconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
        border: (AppTheme.of(context).showCardBorder ||
                AppTheme.of(context).highContrast)
            ? Border.all(color: color.withValues(alpha: 0.2))
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon: icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: color),
          ),
        ],
      ),
    );
  }
}
