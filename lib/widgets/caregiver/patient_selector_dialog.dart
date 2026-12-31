import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/screens/caregiver/manage_caregiver_profiles_page.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/core/caregiver_l10n.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';

class PatientSelectorDialog extends StatefulWidget {
  const PatientSelectorDialog({super.key});

  @override
  State<PatientSelectorDialog> createState() => _PatientSelectorDialogState();
}

class _PatientSelectorDialogState extends State<PatientSelectorDialog> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _isSortAscending = true;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _shortenName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.length > 1) {
      return '${parts[0]} ${parts[1]}';
    }
    return parts.isNotEmpty ? parts[0] : '';
  }

  @override
  Widget build(BuildContext context) {
    final caregiverNotifier = context.watch<CaregiverNotifier>();
    final preferenceNotifier = context.watch<PreferenceNotifier>();
    final subNotifier = context.watch<SubscriptionNotifier>();
    final isAnimalMode = preferenceNotifier.isAnimalMode;
    final showFamilyPetsSwitcher =
        subNotifier.canUseCaregiverFamiliar && subNotifier.canUseAnimalHome;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final showBorders =
        preferenceNotifier.showCardBorder || preferenceNotifier.highContrast;
    final isClinico = caregiverNotifier.modeType == CaregiverModeType.clinico;
    final profiles = isAnimalMode
        ? caregiverNotifier.managedProfiles.where((p) => p.isAnimal).toList()
        : caregiverNotifier.managedProfiles.where((p) => !p.isAnimal).toList();

    final filteredProfiles = profiles.where((p) {
      if (_searchQuery.isEmpty) return true;
      final nameMatches = p.name.toLowerCase().contains(_searchQuery);
      final roomMatches = p.roomNumber?.toLowerCase().contains(_searchQuery) ?? false;
      final speciesMatches = p.species?.toLowerCase().contains(_searchQuery) ?? false;
      final breedMatches = p.breed?.toLowerCase().contains(_searchQuery) ?? false;
      return nameMatches || roomMatches || speciesMatches || breedMatches;
    }).toList();

    filteredProfiles.sort((a, b) {
      final nameA = a.name.toLowerCase();
      final nameB = b.name.toLowerCase();
      return _isSortAscending ? nameA.compareTo(nameB) : nameB.compareTo(nameA);
    });

    final cardBg = isDark ? AppTheme.surfaceColor : Colors.white;
    final searchBg = isDark ? AppTheme.backgroundColor : const Color(0xFFF3F6FB);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 420, maxHeight: 620),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.12),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1-tap Familia / Mascotas switcher for Pro Familiar
              if (showFamilyPetsSwitcher)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: searchBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _WorkspaceSwitchPill(
                            label: AppLocalizations.of(context)?.selectorTabFamily ??
                                'Familia',
                            icon: HugeIcons.strokeRoundedUserGroup,
                            selected: !isAnimalMode,
                            accentColor: const Color(0xFF7C3AED),
                            onTap: () async {
                              if (!isAnimalMode) return;
                              await preferenceNotifier.setAnimalMode(
                                false,
                                manageAlarms: false,
                              );
                              await caregiverNotifier
                                  .setModeType(CaregiverModeType.familiar);
                              await caregiverNotifier
                                  .setCaregiverModeActive(true);
                              caregiverNotifier.ensureActiveProfileForMode(
                                isAnimalMode: false,
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: _WorkspaceSwitchPill(
                            label: AppLocalizations.of(context)?.selectorTabPets ??
                                'Mascotas',
                            icon: HugeIcons.strokeRoundedPawPrint,
                            selected: isAnimalMode,
                            accentColor: const Color(0xFF389E6A),
                            onTap: () async {
                              if (isAnimalMode) return;
                              await preferenceNotifier
                                  .setAnimalModeType('individual');
                              await preferenceNotifier.setAnimalMode(
                                true,
                                manageAlarms: false,
                              );
                              await caregiverNotifier
                                  .setModeType(CaregiverModeType.veterinario);
                              await caregiverNotifier.onAnimalModeToggled(true);
                              caregiverNotifier.ensureActiveProfileForMode(
                                isAnimalMode: true,
                                animalModeType: 'individual',
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Search Header Section
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        style: TextStyle(color: AppTheme.primaryTextColor, fontSize: 14),
                        decoration: InputDecoration(
                          hintText: isAnimalMode
                              ? (AppLocalizations.of(context)?.selectorSearchPetHint ??
                                  'Buscar mascota, especie o box...')
                              : (AppLocalizations.of(context)?.selectorSearchPatientHint ??
                                  'Buscar paciente o habitación...'),
                          hintStyle: TextStyle(color: AppTheme.secondaryTextColor.withValues(alpha: 0.6), fontSize: 13),
                          prefixIcon: AppIcon(icon: isAnimalMode ? HugeIcons.strokeRoundedPawPrint : HugeIcons.strokeRoundedSearch01, size: 20, color: AppTheme.primaryColor),
                          filled: true,
                          fillColor: searchBg,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: showBorders ? BorderSide(color: AppTheme.borderColor) : BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: showBorders ? BorderSide(color: AppTheme.borderColor) : BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: AppTheme.primaryColor.withValues(alpha: 0.5), width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: searchBg,
                        borderRadius: BorderRadius.circular(16),
                        border: showBorders ? Border.all(color: AppTheme.borderColor) : null,
                      ),
                      child: IconButton(
                        icon: AppIcon(
icon: _isSortAscending ? HugeIcons.strokeRoundedSortingAZ01 : HugeIcons.strokeRoundedArrowUpDown,
color: AppTheme.primaryColor,
size: 20,
),
                        tooltip: _isSortAscending ? 'Orden: A-Z (Toca para Z-A)' : 'Orden: Z-A (Toca para A-Z)',
                        onPressed: () {
                          setState(() {
                            _isSortAscending = !_isSortAscending;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    // Mi Perfil (Mis Recetas) Option - Visible en todos los modos salvo que el usuario lo oculte
                    if (!caregiverNotifier.hidePersonalProfile) ...[
                      InkWell(
                        onTap: () {
                          final userId = context.read<AuthService>().currentUser?.uid;
                          caregiverNotifier.setActiveProfileId(null, userId);
                          Navigator.pop(context);
                        },
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: caregiverNotifier.activeProfileId == null
                                ? (isDark ? AppTheme.primaryColor.withValues(alpha: 0.18) : const Color(0xFFEBF3FE))
                                : (isDark ? AppTheme.backgroundColor : const Color(0xFFFAFCFF)),
                            borderRadius: BorderRadius.circular(18),
                            border: showBorders
                                ? Border.all(
                                    color: caregiverNotifier.activeProfileId == null
                                        ? AppTheme.primaryColor.withValues(alpha: isDark ? 0.3 : 0.2)
                                        : AppTheme.borderColor,
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryColor.withValues(alpha: isDark ? 0.3 : 0.15),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: AppIcon(icon: HugeIcons.strokeRoundedUserCircle, color: AppTheme.primaryColor, size: 22),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)?.selectorMyProfileTitle ??
                                          'Mi Perfil (Mis Recetas)',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: caregiverNotifier.activeProfileId == null
                                            ? (isDark ? Colors.white : AppTheme.primaryColor)
                                            : AppTheme.primaryTextColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      AppLocalizations.of(context)?.selectorMyProfileSub ??
                                          'Mis medicamentos y recordatorios personales',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.secondaryTextColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (caregiverNotifier.activeProfileId == null)
                                AppIcon(icon: HugeIcons.strokeRoundedCheckmarkCircle02, color: AppTheme.primaryColor, size: 20),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],

                    // Vista General (Todos / Todas las mascotas) Option
                    InkWell(
                      onTap: () {
                        final userId = context.read<AuthService>().currentUser?.uid;
                        caregiverNotifier.setActiveProfileId('general', userId);
                        Navigator.pop(context);
                      },
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: caregiverNotifier.isGeneralMode
                              ? (isDark ? AppTheme.primaryColor.withValues(alpha: 0.18) : const Color(0xFFEBF3FE))
                              : (isDark ? AppTheme.backgroundColor : const Color(0xFFFAFCFF)),
                          borderRadius: BorderRadius.circular(18),
                          border: showBorders
                              ? Border.all(
                                  color: caregiverNotifier.isGeneralMode
                                      ? AppTheme.primaryColor.withValues(alpha: isDark ? 0.3 : 0.2)
                                      : AppTheme.borderColor,
                                )
                              : null,
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withValues(alpha: isDark ? 0.3 : 0.15),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: AppIcon(
icon: isAnimalMode ? HugeIcons.strokeRoundedPawPrint : HugeIcons.strokeRoundedGridView,
color: AppTheme.primaryColor,
size: 22,
),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isAnimalMode
                                        ? (AppLocalizations.of(context)?.selectorAllPetsTitle ??
                                            'Todas las mascotas')
                                        : (AppLocalizations.of(context)?.generalViewAll ??
                                            'Vista General (Todos)'),
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: caregiverNotifier.isGeneralMode
                                          ? (isDark ? Colors.white : AppTheme.primaryColor)
                                          : AppTheme.primaryTextColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    isAnimalMode
                                        ? (AppLocalizations.of(context)?.selectorAllPetsSub ??
                                            'Ver el plan de todas tus mascotas')
                                        : (AppLocalizations.of(context)?.selectorAllPatientsSub ??
                                            'Ver el plan de todos tus pacientes'),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.secondaryTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${profiles.length}',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                            ),
                            if (caregiverNotifier.isGeneralMode) ...[
                              const SizedBox(width: 8),
                              AppIcon(icon: HugeIcons.strokeRoundedCheckmarkCircle02, color: AppTheme.primaryColor, size: 20),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Section Title: PACIENTES
                    Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 8, right: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isAnimalMode
                                ? (AppLocalizations.of(context)?.selectorSectionPets ??
                                    'MASCOTAS Y ANIMALES')
                                : (AppLocalizations.of(context)?.selectorSectionPatients ??
                                    'PACIENTES'),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.secondaryTextColor.withValues(alpha: 0.7),
                              letterSpacing: 0.8,
                            ),
                          ),
                          Text(
                            _isSortAscending
                                ? (AppLocalizations.of(context)?.selectorSortAZ ??
                                    'Nombre (A-Z)')
                                : (AppLocalizations.of(context)?.selectorSortZA ??
                                    'Nombre (Z-A)'),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Patient List Items Card Container
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppTheme.backgroundColor : const Color(0xFFFAFCFF),
                        borderRadius: BorderRadius.circular(20),
                        border: (context.watch<PreferenceNotifier>().showCardBorder || context.watch<PreferenceNotifier>().highContrast)
                            ? Border.all(color: AppTheme.borderColor)
                            : null,
                      ),
                      child: Column(
                        children: [
                          if (filteredProfiles.isEmpty)
                            Padding(
                              padding: const EdgeInsets.all(24.0),
                              child: Text(
                                isAnimalMode
                                    ? (AppLocalizations.of(context)?.selectorNoPetsFound ??
                                        'No se encontraron mascotas')
                                    : (AppLocalizations.of(context)?.selectorNoPatientsFound ??
                                        'No se encontraron pacientes'),
                                style: TextStyle(color: AppTheme.secondaryTextColor, fontSize: 13),
                              ),
                            )
                          else
                            ...filteredProfiles.asMap().entries.map((entry) {
                              final index = entry.key;
                              final profile = entry.value;
                              final hexColor = profile.colorHex.toUpperCase().replaceAll('#', '');
                              final color = Color(int.parse(hexColor.length == 6 ? 'FF$hexColor' : hexColor, radix: 16));
                              final effectiveActive = caregiverNotifier.getEffectiveActiveProfile(isAnimalMode: isAnimalMode);
                              final isSelected = !caregiverNotifier.isGeneralMode && effectiveActive?.id == profile.id;

                              return Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      final userId = context.read<AuthService>().currentUser?.uid;
                                      caregiverNotifier.setActiveProfileId(profile.id, userId);
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? (isDark ? color.withValues(alpha: 0.15) : color.withValues(alpha: 0.08))
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: color.withValues(alpha: 0.12),
                                              borderRadius: BorderRadius.circular(14),
                                            ),
                                            child: AppIcon(
icon: (profile.isAnimal || isAnimalMode)
                                                  ? HugeIcons.strokeRoundedPawPrint
                                                  : (isClinico ? HugeIcons.strokeRoundedBed : HugeIcons.strokeRoundedUser),
color: color,
size: 20,
),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  _shortenName(profile.name),
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                    color: isSelected ? color : AppTheme.primaryTextColor,
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  (profile.isAnimal || isAnimalMode)
                                                      ? [
                                                          if (profile.species != null && profile.species!.isNotEmpty)
                                                            CaregiverL10n.species(
                                                              AppLocalizations.of(context),
                                                              profile.species!,
                                                            ),
                                                          if (profile.breed != null && profile.breed!.isNotEmpty) profile.breed!,
                                                          if (profile.roomNumber != null && profile.roomNumber!.isNotEmpty) 'Box ${profile.roomNumber}',
                                                          if ((profile.species == null || profile.species!.isEmpty) && profile.relationship.isNotEmpty)
                                                            CaregiverL10n.relationship(
                                                              AppLocalizations.of(context),
                                                              profile.relationship,
                                                            ),
                                                        ].join(' • ')
                                                      : (profile.roomNumber != null && profile.roomNumber!.isNotEmpty
                                                          ? (AppLocalizations.of(context)?.chatBannerRoomShort(profile.roomNumber!) ??
                                                              'Hab. ${profile.roomNumber}')
                                                          : CaregiverL10n.relationship(
                                                              AppLocalizations.of(context),
                                                              profile.relationship,
                                                            )),
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: AppTheme.secondaryTextColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (isSelected)
                                            AppIcon(
icon: HugeIcons.strokeRoundedCheckmarkCircle02,
color: color,
size: 20,
)
                                          else ...[
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: color.withValues(alpha: 0.1),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Text(
                                                AppLocalizations.of(context)?.selectorDosesToday ??
                                                    'Dosis hoy',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                  color: color,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            AppIcon(
icon: HugeIcons.strokeRoundedArrowRight01,
size: 18,
color: AppTheme.secondaryTextColor.withValues(alpha: 0.5),
),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (index < filteredProfiles.length - 1)
                                    Divider(height: 1, indent: 56, color: AppTheme.borderColor),
                                ],
                              );
                            }),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Gestionar Pacientes Card
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ManageCaregiverProfilesPage(isAnimalMode: isAnimalMode),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: isDark ? AppTheme.backgroundColor : const Color(0xFFFAFCFF),
                          borderRadius: BorderRadius.circular(18),
                          border: (context.watch<PreferenceNotifier>().showCardBorder || context.watch<PreferenceNotifier>().highContrast)
                              ? Border.all(color: AppTheme.borderColor)
                              : null,
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: AppIcon(
icon: isAnimalMode ? HugeIcons.strokeRoundedPawPrint : HugeIcons.strokeRoundedUserGroup,
color: AppTheme.primaryColor,
size: 20,
),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isAnimalMode
                                        ? (AppLocalizations.of(context)?.selectorManagePetsTitle ??
                                            'Gestionar mascotas y animales')
                                        : (AppLocalizations.of(context)?.selectorManagePatientsTitle ??
                                            'Gestionar pacientes'),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.primaryTextColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    isAnimalMode
                                        ? (AppLocalizations.of(context)?.selectorManagePetsSub ??
                                            'Agregar, editar o dar de alta mascotas')
                                        : (AppLocalizations.of(context)?.selectorManagePatientsSub ??
                                            'Agregar, editar o eliminar pacientes'),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.secondaryTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            AppIcon(
icon: HugeIcons.strokeRoundedArrowRight01,
size: 18,
color: AppTheme.secondaryTextColor.withValues(alpha: 0.5),
),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WorkspaceSwitchPill extends StatelessWidget {
  final String label;
  final AppIconData icon;
  final bool selected;
  final Color accentColor;
  final VoidCallback onTap;

  const _WorkspaceSwitchPill({
    required this.label,
    required this.icon,
    required this.selected,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(11),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
          decoration: BoxDecoration(
            color: selected
                ? (isDark ? accentColor.withValues(alpha: 0.24) : Colors.white)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isDark ? 0.24 : 0.06,
                      ),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(
                icon: icon,
                size: 16,
                color: selected ? accentColor : AppTheme.secondaryTextColor,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: selected ? accentColor : AppTheme.secondaryTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
