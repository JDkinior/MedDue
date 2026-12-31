import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/styled_text_field.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/core/caregiver_l10n.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';

class AddEditCaregiverProfilePage extends StatefulWidget {
  final CaregiverProfile? initialProfile;
  final bool isAnimalMode;

  const AddEditCaregiverProfilePage({
    super.key,
    this.initialProfile,
    this.isAnimalMode = false,
  });

  @override
  State<AddEditCaregiverProfilePage> createState() => _AddEditCaregiverProfilePageState();
}

class _AddEditCaregiverProfilePageState extends State<AddEditCaregiverProfilePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = false;

  // Tab 1: Vincular por Correo
  final _emailController = TextEditingController();

  // Tab 2: Perfil Local
  final _nameController = TextEditingController();
  final _relationshipController = TextEditingController();
  final _roomNumberController = TextEditingController();
  final _categoryController = TextEditingController();
  final _bloodTypeController = TextEditingController();
  final _allergiesController = TextEditingController();

  // Campos específicos de Animales / Veterinaria
  final _speciesController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();
  final _microchipController = TextEditingController();
  final _notesController = TextEditingController();

  final List<String> _presetColors = [
    '#15803D', // Verde Veterinario
    '#047857', // Esmeralda Oscuro
    '#4F46E5', // Indigo Suave
    '#F43F5E', // Rosa Coral
    '#10B981', // Verde Esmeralda
    '#F59E0B', // Ámbar Miel
    '#8B5CF6', // Violeta Lavanda
    '#0EA5E9', // Azul Celeste
    '#14B8A6', // Menta Turquesa
    '#F97316', // Terracota
  ];
  String _selectedColorHex = '#15803D';

  String? _selectedRelationship;
  String? _selectedBloodType;
  String? _selectedCategory;
  String? _selectedSpecies;

  final List<String> _bloodTypes = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-', 'No lo sé', 'Personalizado'];
  final List<String> _familyRelationships = ['Hijo/a', 'Padre/Madre', 'Abuelo/a', 'Pareja', 'Hermano/a', 'Personalizado'];
  final List<String> _clinicRelationships = ['Paciente', 'Residente', 'Personalizado'];
  final List<String> _animalRoleOptions = ['Mascota propia', 'Paciente en clínica', 'En observación', 'En adopción', 'Personalizado'];
  final List<String> _clinicCategories = ['Piso 1', 'Piso 2', 'Piso 3', 'Piso 4', 'Pabellón A', 'Pabellón B', 'Personalizado'];
  final List<String> _speciesOptions = [
    'Canino (Perro)',
    'Felino (Gato)',
    'Equino (Caballo)',
    'Bovino',
    'Ave',
    'Roedor / Conejo',
    'Porcino',
    'Exótico',
    'Personalizado',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    final p = widget.initialProfile;
    if (p != null) {
      _nameController.text = p.name;
      _roomNumberController.text = p.roomNumber ?? '';
      _allergiesController.text = p.allergies ?? '';
      _selectedColorHex = p.colorHex;

      if (_bloodTypes.contains(p.bloodType)) {
        _selectedBloodType = p.bloodType;
      } else if (p.bloodType != null && p.bloodType!.isNotEmpty) {
        _selectedBloodType = 'Personalizado';
        _bloodTypeController.text = p.bloodType!;
      }

      if (_familyRelationships.contains(p.relationship) || _clinicRelationships.contains(p.relationship) || _animalRoleOptions.contains(p.relationship)) {
        _selectedRelationship = p.relationship;
      } else if (p.relationship.isNotEmpty) {
        _selectedRelationship = 'Personalizado';
        _relationshipController.text = p.relationship;
      }

      if (_clinicCategories.contains(p.category)) {
        _selectedCategory = p.category;
      } else if (p.category != null && p.category!.isNotEmpty) {
        _selectedCategory = 'Personalizado';
        _categoryController.text = p.category!;
      }

      if (_speciesOptions.contains(p.species)) {
        _selectedSpecies = p.species;
      } else if (p.species != null && p.species!.isNotEmpty) {
        _selectedSpecies = 'Personalizado';
        _speciesController.text = p.species!;
      }

      _breedController.text = p.breed ?? '';
      _weightController.text = p.weight != null ? p.weight.toString() : '';
      _microchipController.text = p.microchip ?? '';
      _notesController.text = p.notes ?? '';
    } else {
      if (!widget.isAnimalMode) {
        _selectedColorHex = '#4F46E5';
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _emailController.dispose();
    _nameController.dispose();
    _relationshipController.dispose();
    _roomNumberController.dispose();
    _categoryController.dispose();
    _bloodTypeController.dispose();
    _allergiesController.dispose();
    _speciesController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    _microchipController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Color _colorFromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  InputDecoration _buildDropdownDecoration(String labelText, bool isDark) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: TextStyle(color: AppTheme.secondaryTextColor, fontSize: 14),
      filled: true,
      fillColor: isDark ? AppTheme.backgroundColor : const Color(0xFFF4F7FC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: (AppTheme.of(context).showCardBorder ||
                AppTheme.of(context).highContrast)
            ? BorderSide(color: AppTheme.borderColor)
            : BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppTheme.primaryColor, width: 2),
      ),
    );
  }

  Future<void> _submitLinkUser() async {
    final l10n = AppLocalizations.of(context);
    final email = _emailController.text.trim().toLowerCase();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n?.cgEmailRequiredSnack ??
                'Por favor ingresa un correo electrónico.',
          ),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final authService = context.read<AuthService>();
      final firestoreService = context.read<FirestoreService>();
      final caregiverNotifier = context.read<CaregiverNotifier>();
      final isAnimalMode = context.read<PreferenceNotifier>().isAnimalMode;
      final currentUser = authService.currentUser;

      if (currentUser == null) return;

      final querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                l10n?.cgUserNotFoundSnack ??
                    'No se encontró ningún usuario con ese correo.',
              ),
            ),
          );
        }
        return;
      }

      final targetUserDoc = querySnapshot.docs.first;
      final targetUserData = targetUserDoc.data();
      final targetUid = targetUserDoc.id;
      final targetName = targetUserData['name'] ?? targetUserData['firstName'] ?? 'Usuario Vinculado';

      if (targetUid == currentUser.uid) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                l10n?.cgCannotLinkSelfSnack ??
                    'No puedes vincularte a ti mismo.',
              ),
            ),
          );
        }
        return;
      }

      final profile = CaregiverProfile(
        id: targetUid,
        name: targetName,
        relationship: isAnimalMode ? 'Tutor Vinculado' : 'Familiar Vinculado',
        colorHex: _presetColors[0],
        isExternalUser: true,
        email: email,
        linkedUid: targetUid,
        isAnimal: isAnimalMode,
      );

      await firestoreService.saveCaregiverProfile(currentUser.uid, profile);
      await firestoreService.ensureCaregiverLink(currentUser.uid, targetUid);
      await caregiverNotifier.loadProfiles(currentUser.uid);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.cgUserLinkedSnack(targetName) ??
                  '¡Usuario $targetName vinculado con éxito!',
            ),
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.cgLinkErrorSnack('$e') ?? 'Error al vincular: $e',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _submitLocalUser() async {
    final l10n = AppLocalizations.of(context);
    final name = _nameController.text.trim();
    final prefNotifier = context.read<PreferenceNotifier>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final isAnimal = widget.isAnimalMode ||
        (widget.initialProfile?.isAnimal ?? false) ||
        prefNotifier.isAnimalMode;

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isAnimal
                ? (l10n?.cgPetNameRequiredSnack ??
                    'El nombre de la mascota es obligatorio.')
                : (l10n?.cgPatientNameRequiredSnack ??
                    'El nombre del paciente es obligatorio.'),
          ),
        ),
      );
      return;
    }

    final defaultRel = isAnimal ? 'Mascota' : 'Paciente';
    String relationship = _selectedRelationship ?? defaultRel;
    if (relationship == 'Personalizado') {
      relationship = _relationshipController.text.trim();
      if (relationship.isEmpty) relationship = defaultRel;
    }

    String? category = _selectedCategory;
    if (category == 'Personalizado') {
      category = _categoryController.text.trim();
    }

    String? bloodType = _selectedBloodType;
    if (bloodType == 'Personalizado') {
      bloodType = _bloodTypeController.text.trim();
    }

    String? species = _selectedSpecies;
    if (species == 'Personalizado') {
      species = _speciesController.text.trim();
    }

    setState(() => _isLoading = true);
    try {
      final authService = context.read<AuthService>();
      final firestoreService = context.read<FirestoreService>();
      final currentUser = authService.currentUser;

      if (currentUser == null) return;

      final id = widget.initialProfile?.id ?? DateTime.now().millisecondsSinceEpoch.toString();
      final profile = CaregiverProfile(
        id: id,
        name: name,
        relationship: relationship,
        colorHex: _selectedColorHex,
        isExternalUser: widget.initialProfile?.isExternalUser ?? false,
        email: widget.initialProfile?.email,
        linkedUid: widget.initialProfile?.linkedUid,
        roomNumber: _roomNumberController.text.trim().isEmpty ? null : _roomNumberController.text.trim(),
        category: category?.isEmpty ?? true ? null : category,
        bloodType: bloodType?.isEmpty ?? true ? null : bloodType,
        allergies: _allergiesController.text.trim().isEmpty ? null : _allergiesController.text.trim(),
        isAnimal: isAnimal,
        species: species?.isEmpty ?? true ? null : species,
        breed: _breedController.text.trim().isEmpty ? null : _breedController.text.trim(),
        weight: _weightController.text.trim().isEmpty ? null : _weightController.text.trim(),
        microchip: _microchipController.text.trim().isEmpty ? null : _microchipController.text.trim(),
        notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
      );

      await firestoreService.saveCaregiverProfile(currentUser.uid, profile);
      await caregiverNotifier.loadProfiles(currentUser.uid);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.initialProfile != null
                  ? (isAnimal
                      ? (l10n?.cgPetUpdatedSnack ??
                          '¡Mascota/Animal actualizada con éxito!')
                      : (l10n?.cgPatientUpdatedSnack ??
                          '¡Paciente actualizado con éxito!'))
                  : (isAnimal
                      ? (l10n?.cgPetAddedSnack ??
                          '¡Mascota/Animal agregada con éxito!')
                      : (l10n?.cgPatientAddedSnack ??
                          '¡Paciente agregado con éxito!')),
            ),
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n?.cgSaveErrorSnack('$e') ?? 'Error al guardar: $e'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefNotifier = context.watch<PreferenceNotifier>();
    final caregiverNotifier = context.watch<CaregiverNotifier>();
    final isAnimal = widget.isAnimalMode ||
        (widget.initialProfile?.isAnimal ?? false) ||
        prefNotifier.isAnimalMode;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isClinico = isAnimal ? prefNotifier.animalModeType == 'veterinaria' : caregiverNotifier.modeType == CaregiverModeType.clinico;
    final relationshipOptions = isAnimal
        ? _animalRoleOptions
        : (isClinico ? _clinicRelationships : _familyRelationships);

    final cardBg = Theme.of(context).cardColor;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: ModernAppBar(
        showFade: false,
        child: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor: cardBg,
          leading: IconButton(
            icon: AppIcon(icon: HugeIcons.strokeRoundedArrowLeft02, color: AppTheme.primaryTextColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            widget.initialProfile != null
                ? (isAnimal
                    ? (l10n?.cgEditPetTitle ?? 'Editar Mascota / Animal')
                    : (l10n?.cgEditPatientTitle ?? 'Editar Paciente'))
                : (isAnimal
                    ? (l10n?.cgAddPetPageTitle ?? 'Agregar Mascota / Animal')
                    : (l10n?.cgAddPatientButton ?? 'Agregar Paciente')),
            style: TextStyle(
              color: AppTheme.primaryTextColor,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (widget.initialProfile == null)
              Container(
                color: cardBg,
                child: TabBar(
                  controller: _tabController,
                  labelColor: AppTheme.primaryColor,
                  unselectedLabelColor: AppTheme.secondaryTextColor,
                  indicatorColor: AppTheme.primaryColor,
                  indicatorWeight: 3,
                  labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  tabs: [
                    Tab(
                      text: isAnimal
                          ? (l10n?.cgTabPetProfile ?? 'Perfil de Mascota')
                          : (l10n?.cgTabManagedProfile ?? 'Perfil Gestionado'),
                    ),
                    Tab(
                      text: isAnimal
                          ? (l10n?.cgTabLinkTutor ?? 'Vincular Tutor')
                          : (l10n?.cgTabLinkEmail ?? 'Vincular por Correo'),
                    ),
                  ],
                ),
              ),

            Expanded(
              child: widget.initialProfile != null
                  ? _buildLocalForm(isDark, isClinico, isAnimal, relationshipOptions)
                  : TabBarView(
                      controller: _tabController,
                      children: [
                        _buildLocalForm(isDark, isClinico, isAnimal, relationshipOptions),
                        _buildLinkUserForm(isDark),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLinkUserForm(bool isDark) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(24),
            border: (context.watch<PreferenceNotifier>().showCardBorder || context.watch<PreferenceNotifier>().highContrast)
                ? Border.all(color: AppTheme.borderColor)
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: AppIcon(icon: HugeIcons.strokeRoundedLink01, color: AppTheme.primaryColor, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n?.cgLinkExistingTitle ??
                              'Vincular Cuenta Existente',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryTextColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n?.cgLinkExistingSubtitle ??
                              'El usuario debe tener una cuenta registrada en MedDue',
                          style: TextStyle(fontSize: 12, color: AppTheme.secondaryTextColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              StyledTextField(
                controller: _emailController,
                labelText:
                    l10n?.cgLinkEmailLabel ?? 'Correo electrónico del usuario',
                hintText: l10n?.cgLinkEmailHint ?? 'ejemplo@correo.com',
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        SizedBox(
          height: 54,
          child: ElevatedButton(
            onPressed: _isLoading ? null : _submitLinkUser,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: _isLoading
                ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : Text(
                    l10n?.cgLinkUserButton ?? 'Vincular Usuario',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildLocalForm(bool isDark, bool isClinico, bool isAnimal, List<String> relationshipOptions) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // Section 1: General Info Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(24),
            border: (context.watch<PreferenceNotifier>().showCardBorder || context.watch<PreferenceNotifier>().highContrast)
                ? Border.all(color: AppTheme.borderColor)
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: AppIcon(
icon: isAnimal
                          ? HugeIcons.strokeRoundedPawPrint
                          : (isClinico ? HugeIcons.strokeRoundedBed : HugeIcons.strokeRoundedUser),
color: AppTheme.primaryColor,
size: 22,
),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    isAnimal
                        ? (l10n?.cgSectionPetInfo ?? 'Información de la Mascota')
                        : (l10n?.cgSectionMainInfo ?? 'Información Principal'),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryTextColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              StyledTextField(
                controller: _nameController,
                labelText: isAnimal
                    ? (l10n?.cgPetNameLabel ?? 'Nombre de la Mascota / Animal')
                    : (l10n?.cgPatientNameLabel ?? 'Nombre / Alias del Paciente'),
                hintText: isAnimal
                    ? (l10n?.cgPetNameHint ?? 'Ej: Max, Luna, Toby')
                    : (l10n?.cgPatientNameHint ?? 'Ej: Juan David'),
              ),
              const SizedBox(height: 20),

              if (isAnimal) ...[
                DropdownButtonFormField<String>(
                  dropdownColor: Theme.of(context).cardColor,
                  style: TextStyle(color: AppTheme.primaryTextColor, fontSize: 15),
                  decoration: _buildDropdownDecoration(
                    l10n?.cgSpeciesLabel ?? 'Especie',
                    isDark,
                  ),
                  initialValue: _selectedSpecies,
                  items: _speciesOptions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(CaregiverL10n.species(l10n, value)),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      _selectedSpecies = newValue;
                    });
                  },
                ),
                if (_selectedSpecies == 'Personalizado') ...[
                  const SizedBox(height: 16),
                  StyledTextField(
                    controller: _speciesController,
                    labelText: l10n?.cgSpecifySpeciesLabel ?? 'Especificar Especie',
                    hintText: l10n?.cgSpecifySpeciesHint ?? 'Ej: Hurón, Loro, Erizo',
                  ),
                ],
                const SizedBox(height: 20),

                StyledTextField(
                  controller: _breedController,
                  labelText: l10n?.cgBreedLabel ?? 'Raza / Cruce (Opcional)',
                  hintText: l10n?.cgBreedHint ?? 'Ej: Golden Retriever, Siamés, Mestizo',
                ),
                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: StyledTextField(
                        controller: _weightController,
                        labelText: l10n?.cgWeightLabel ?? 'Peso en kg (Opcional)',
                        hintText: l10n?.cgWeightHint ?? 'Ej: 14.5',
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StyledTextField(
                        controller: _microchipController,
                        labelText: l10n?.cgMicrochipLabel ?? 'Microchip / ID (Opcional)',
                        hintText: l10n?.cgMicrochipHint ?? 'Ej: 981098...',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],

              DropdownButtonFormField<String>(
                dropdownColor: Theme.of(context).cardColor,
                style: TextStyle(color: AppTheme.primaryTextColor, fontSize: 15),
                decoration: _buildDropdownDecoration(
                  isAnimal
                      ? (l10n?.cgRoleStatusLabel ?? 'Rol / Estado')
                      : (isClinico
                          ? (l10n?.cgRelationshipRoleLabel ?? 'Relación / Rol')
                          : (l10n?.cgFamilyRelationLabel ?? 'Relación Familiar')),
                  isDark,
                ),
                initialValue: _selectedRelationship,
                items: relationshipOptions.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(CaregiverL10n.relationship(l10n, value)),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedRelationship = newValue;
                  });
                },
              ),
              if (_selectedRelationship == 'Personalizado') ...[
                const SizedBox(height: 16),
                StyledTextField(
                  controller: _relationshipController,
                  labelText: l10n?.cgSpecifyRelLabel ?? 'Especificar Relación / Rol',
                  hintText: isAnimal
                      ? (l10n?.cgSpecifyRelHintAnimal ?? 'Ej: En acogida temporal')
                      : (l10n?.cgSpecifyRelHintHuman ?? 'Ej: Tío, Cuidador'),
                ),
              ],

              if (isClinico) ...[
                const SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  dropdownColor: Theme.of(context).cardColor,
                  style: TextStyle(color: AppTheme.primaryTextColor, fontSize: 15),
                  decoration: _buildDropdownDecoration(
                    isAnimal
                        ? (l10n?.cgVetAreaLabel ?? 'Área / Sala Veterinaria')
                        : (l10n?.cgCategoryFloorLabel ?? 'Categoría / Piso'),
                    isDark,
                  ),
                  initialValue: _selectedCategory,
                  items: _clinicCategories.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(CaregiverL10n.category(l10n, value)),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      _selectedCategory = newValue;
                    });
                  },
                ),
                if (_selectedCategory == 'Personalizado') ...[
                  const SizedBox(height: 16),
                  StyledTextField(
                    controller: _categoryController,
                    labelText: isAnimal
                        ? (l10n?.cgSpecifyAreaLabel ?? 'Especificar Área/Sala')
                        : (l10n?.cgSpecifyCategoryLabel ?? 'Especificar Categoría/Piso'),
                    hintText: isAnimal
                        ? (l10n?.cgSpecifyAreaHint ?? 'Ej: Quirófano, Hospitalización')
                        : (l10n?.cgSpecifyCategoryHint ?? 'Ej: Pabellón Sur, Terapia Intensiva'),
                  ),
                ],
                const SizedBox(height: 20),
                StyledTextField(
                  controller: _roomNumberController,
                  labelText: isAnimal
                      ? (l10n?.cgCageBoxLabel ?? 'Jaula / Box / Canil (Opcional)')
                      : (l10n?.cgRoomBedLabel ?? 'Habitación / Cama'),
                  hintText: isAnimal
                      ? (l10n?.cgCageBoxHint ?? 'Ej: Box 3, Jaula B')
                      : (l10n?.cgRoomBedHint ?? 'Ej: 204B'),
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Section 2: Medical Info Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(24),
            border: (context.watch<PreferenceNotifier>().showCardBorder || context.watch<PreferenceNotifier>().highContrast)
                ? Border.all(color: AppTheme.borderColor)
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: AppIcon(
icon: isAnimal ? HugeIcons.strokeRoundedBandage : HugeIcons.strokeRoundedFirstAidKit,
color: AppTheme.primaryColor,
size: 22,
),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    isAnimal
                        ? (l10n?.cgSectionVetInfo ??
                            'Información Veterinaria (Opcional)')
                        : (l10n?.cgSectionMedInfo ??
                            'Información Médica (Opcional)'),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryTextColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              if (!isAnimal) ...[
                DropdownButtonFormField<String>(
                  dropdownColor: Theme.of(context).cardColor,
                  style: TextStyle(color: AppTheme.primaryTextColor, fontSize: 15),
                  decoration: _buildDropdownDecoration(
                    l10n?.cgBloodTypeLabel ?? 'Tipo de Sangre',
                    isDark,
                  ),
                  initialValue: _selectedBloodType,
                  items: _bloodTypes.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(CaregiverL10n.bloodType(l10n, value)),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      _selectedBloodType = newValue;
                    });
                  },
                ),
                if (_selectedBloodType == 'Personalizado') ...[
                  const SizedBox(height: 16),
                  StyledTextField(
                    controller: _bloodTypeController,
                    labelText:
                        l10n?.cgSpecifyBloodLabel ?? 'Especificar Tipo de Sangre',
                    hintText: 'Ej: O+',
                  ),
                ],
                const SizedBox(height: 20),
              ],

              StyledTextField(
                controller: _allergiesController,
                labelText: isAnimal
                    ? (l10n?.cgAllergiesLabelAnimal ??
                        'Alergias o Contraindicaciones')
                    : (l10n?.cgAllergiesLabelHuman ??
                        'Alergias o Observaciones'),
                hintText: isAnimal
                    ? (l10n?.cgAllergiesHintAnimal ??
                        'Ej: Ivermectina, Alergia al pollo')
                    : (l10n?.cgAllergiesHintHuman ??
                        'Ej: Penicilina, Intolerancia a la lactosa'),
              ),

              if (isAnimal) ...[
                const SizedBox(height: 20),
                StyledTextField(
                  controller: _notesController,
                  labelText: l10n?.cgVetNotesLabel ??
                      'Notas Clínicas / Indicaciones del Veterinario',
                  hintText: l10n?.cgVetNotesHint ??
                      'Ej: No bañar por 10 días, suministrar pastillas con paté...',
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Section 3: Color Identifier Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(24),
            border: (context.watch<PreferenceNotifier>().showCardBorder || context.watch<PreferenceNotifier>().highContrast)
                ? Border.all(color: AppTheme.borderColor)
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: AppIcon(icon: HugeIcons.strokeRoundedPalette, color: AppTheme.primaryColor, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    l10n?.cgColorIdentifier ?? 'Color Identificador',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryTextColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: _presetColors.map((hex) {
                  final isSelected = _selectedColorHex == hex;
                  final color = _colorFromHex(hex);

                  return GestureDetector(
                    onTap: () => setState(() => _selectedColorHex = hex),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        boxShadow: [
                          if (isSelected)
                            BoxShadow(
                              color: color.withValues(alpha: 0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                        ],
                        border: isSelected
                            ? Border.all(color: isDark ? Colors.white : AppTheme.primaryTextColor, width: 3)
                            : null,
                      ),
                      child: isSelected
                          ? const AppIcon(icon: HugeIcons.strokeRoundedTick02, color: Colors.white, size: 22)
                          : null,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        // Save Button
        SizedBox(
          height: 54,
          child: ElevatedButton(
            onPressed: _isLoading ? null : _submitLocalUser,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: _isLoading
                ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : Text(
                    widget.initialProfile != null
                        ? (l10n?.cgSaveChanges ?? 'Guardar Cambios')
                        : (isAnimal
                            ? (l10n?.cgSavePet ?? 'Guardar Mascota')
                            : (l10n?.cgSavePatient ?? 'Guardar Paciente')),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
