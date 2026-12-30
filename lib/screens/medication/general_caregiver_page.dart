import 'package:meditime/core/stream_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/tratamiento_service.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/widgets/estado_vista.dart';
import 'package:meditime/enums/view_state.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/core/caregiver_l10n.dart';
import 'package:meditime/core/l10n_helper.dart';
import 'package:meditime/core/utils.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/services/notification_service.dart';

class GeneralCaregiverPage extends StatefulWidget {
  const GeneralCaregiverPage({super.key});

  @override
  State<GeneralCaregiverPage> createState() => _GeneralCaregiverPageState();
}

class _GeneralCaregiverPageState extends State<GeneralCaregiverPage> {
  String _shortenName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.length > 1) {
      return '${parts[0]} ${parts[1]}';
    }
    return parts.isNotEmpty ? parts[0] : '';
  }

  DateTime _selectedDate = DateTime.now();
  String _selectedCategory = 'Todos';
  Stream<List<List<Map<String, dynamic>>>>? _combinedStream;
  List<CaregiverProfile>? _lastProfiles;

  bool _esHoy(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  void _updateStreamIfNeeded(String userId, List<CaregiverProfile> profiles, FirestoreService firestoreService) {
    if (_lastProfiles != null && _lastProfiles!.length == profiles.length && _combinedStream != null) {
      bool same = true;
      for (int i = 0; i < profiles.length; i++) {
        if (_lastProfiles![i].id != profiles[i].id) {
          same = false;
          break;
        }
      }
      if (same) return; // Same profiles, no need to recreate stream
    }

    _lastProfiles = List.from(profiles);
    if (profiles.isEmpty) {
      _combinedStream = null;
      return;
    }

    List<Stream<List<Map<String, dynamic>>>> streams = profiles.map((profile) {
      return firestoreService.getMedicamentosStream(userId, profile).map((tratamientos) {
        return tratamientos.map((t) => {
          'tratamiento': t,
          'profile': profile,
        }).toList();
      });
    }).toList();

    _combinedStream = combineLatestLists(streams);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppTheme.of(context);
    final preferenceNotifier = context.watch<PreferenceNotifier>();
    final isModern = preferenceNotifier.interfaceStyle == 'modern';
    final authService = context.watch<AuthService>();
    final firestoreService = context.watch<FirestoreService>();
    final caregiverNotifier = context.watch<CaregiverNotifier>();
    final l10n = AppLocalizations.of(context);
    final dateLocale = resolveDateLocale(context);
    final user = authService.currentUser;
    final isAnimal = preferenceNotifier.isAnimalMode;
    final profiles = isAnimal
        ? caregiverNotifier.managedProfiles.where((p) => p.isAnimal).toList()
        : caregiverNotifier.managedProfiles.where((p) => !p.isAnimal).toList();

    if (user == null) {
      return Scaffold(
        body: Center(
          child: Text(
            l10n?.genCgLoginRequired ?? 'Inicia sesión para ver las recetas.',
          ),
        ),
      );
    }

    if (profiles.isEmpty) {
      return EstadoVista(
        state: ViewState.empty,
        emptyMessage: isAnimal
            ? (l10n?.genCgEmptyPets ??
                'No tienes mascotas registradas. Agrega una desde el selector.')
            : (l10n?.genCgEmptyPatients ??
                'No tienes pacientes asignados. Agrega uno desde el menú desplegable.'),
        child: const SizedBox.shrink(),
      );
    }

    // Formatear fecha seleccionada
    final rawDate = DateFormat.MMMMEEEEd(dateLocale).format(_selectedDate);
    final formattedDate = rawDate.substring(0, 1).toUpperCase() + rawDate.substring(1);

    _updateStreamIfNeeded(user.uid, profiles, firestoreService);

    return Scaffold(
      backgroundColor: palette.backgroundColor,
      body: StreamBuilder<List<List<Map<String, dynamic>>>>(
        stream: _combinedStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
            return const EstadoVista(state: ViewState.loading, child: SizedBox.shrink());
          }
          if (snapshot.hasError) {
            debugPrint("Error loading general caregiver stream: ${snapshot.error}");
            return EstadoVista(
              state: ViewState.error,
              errorMessage: l10n?.genCgLoadError ??
                  'Ocurrió un error al cargar las recetas.',
              onRetry: () async {
                firestoreService.clearMedicamentosCache();
                for (final p in profiles) {
                  if (p.isExternalUser && p.linkedUid != null) {
                    await firestoreService.ensureCaregiverLink(user.uid, p.linkedUid!);
                  }
                }
                _lastProfiles = null;
                if (mounted) setState(() {});
              },
              child: const SizedBox.shrink(),
            );
          }
          if (!snapshot.hasData) {
            return EstadoVista(
              state: ViewState.empty,
              emptyMessage: l10n?.genCgNoData ?? 'No hay datos disponibles.',
              child: const SizedBox.shrink(),
            );
          }

          final List<Map<String, dynamic>> allItems = snapshot.data!.expand((x) => x).toList();
          final hoyDosis = _obtenerDosisDelDia(allItems, _selectedDate);

          Widget datePill = GestureDetector(
            onTap: () async {
              final DateTime? picked = await showDatePicker(
                context: context,
                initialDate: _selectedDate,
                firstDate: DateTime.now().subtract(const Duration(days: 365)),
                lastDate: DateTime.now().add(const Duration(days: 365)),
                locale: Localizations.localeOf(context),
              );
              if (picked != null && picked != _selectedDate) {
                setState(() {
                  _selectedDate = picked;
                });
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: palette.surfaceColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFC3C6D7).withValues(alpha: 0.3)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formattedDate,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: palette.secondaryTextColor,
                    ),
                  ),
                  const SizedBox(width: 6),
                  AppIcon(
icon: HugeIcons.strokeRoundedCalendar04,
size: 14,
color: palette.secondaryTextColor,
),
                ],
              ),
            ),
          );

          return ModernContentFade(
            height: 28,
            child: ListView(
              padding: EdgeInsets.only(
                left: 20.0,
                right: 20.0,
                top: 16.0,
                bottom: isModern ? 100.0 : 16.0,
              ),
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n?.genCgTitle ?? 'Vista General',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: palette.primaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isAnimal
                        ? (l10n?.genCgSubtitlePets ??
                            'Tratamientos de todas las mascotas')
                        : (l10n?.genCgSubtitlePatients ??
                            'Medicamentos de todos los pacientes'),
                    style: TextStyle(
                      fontSize: 15,
                      color: palette.secondaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  datePill,
                  const SizedBox(height: 16),
                  _buildCategoryFilter(profiles, palette),
                ],
              ),
              const SizedBox(height: 24),
              
              Text(
                _esHoy(_selectedDate)
                    ? (isAnimal
                        ? (l10n?.genCgUpcomingPets ??
                            'Próximas dosis (Todas las mascotas)')
                        : (l10n?.genCgUpcomingAll ?? 'Próximas dosis (Todos)'))
                    : (isAnimal
                        ? (l10n?.genCgDayPets ??
                            'Dosis del día (Todas las mascotas)')
                        : (l10n?.genCgDayAll ?? 'Dosis del día (Todos)')),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: palette.primaryTextColor,
                ),
              ),
              const SizedBox(height: 16),

              if (hoyDosis.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32.0),
                    child: Text(
                      _esHoy(_selectedDate)
                          ? (isAnimal
                              ? (l10n?.genCgNoDosesTodayPets ??
                                  'No hay dosis programadas para hoy en ninguna mascota.')
                              : (l10n?.genCgNoDosesTodayPatients ??
                                  'No hay dosis programadas para hoy en ningún paciente.'))
                          : (isAnimal
                              ? (l10n?.genCgNoDosesDayPets ??
                                  'No hay dosis programadas para este día en ninguna mascota.')
                              : (l10n?.genCgNoDosesDayPatients ??
                                  'No hay dosis programadas para este día en ningún paciente.')),
                      style: TextStyle(color: palette.secondaryTextColor),
                    ),
                  ),
                )
              else
                Column(
                  children: List.generate(hoyDosis.length, (index) {
                    final dose = hoyDosis[index];
                    final isFirst = index == 0;
                    final isLast = index == hoyDosis.length - 1;
                    return _buildTimelineRow(dose, isFirst, isLast, palette);
                  }),
                ),
            ],
          ),
        );
      },
      ),
    );
  }

  Widget _buildCategoryFilter(List<CaregiverProfile> profiles, AppThemePalette palette) {
    // Extract unique categories
    final Set<String> categories = {'Todos'};
    for (var p in profiles) {
      if (p.category != null && p.category!.isNotEmpty) {
        categories.add(p.category!);
      }
    }
    
    // Si solo existe 'Todos', no mostramos los filtros
    if (categories.length == 1) return const SizedBox.shrink();
    
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((cat) {
          final isSelected = _selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(cat),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    _selectedCategory = cat;
                  });
                }
              },
              selectedColor: palette.primaryColor.withValues(alpha: 0.2),
              backgroundColor: palette.surfaceColor,
              labelStyle: TextStyle(
                color: isSelected ? palette.primaryColor : palette.secondaryTextColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              side: BorderSide(
                color: isSelected ? palette.primaryColor : palette.borderColor,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  List<Map<String, dynamic>> _obtenerDosisDelDia(List<Map<String, dynamic>> allItems, DateTime date) {
    final List<Map<String, dynamic>> hoyDosis = [];
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59, 999);

    for (var item in allItems) {
      final Tratamiento tratamiento = item['tratamiento'];
      final CaregiverProfile profile = item['profile'];
      
      // Aplicar filtro de categoría
      if (_selectedCategory != 'Todos') {
        if (profile.category != _selectedCategory) {
          continue; // Saltar si no coincide la categoría
        }
      }
      
      // 1. Recopilar todas las dosis explícitamente registradas en doseStatus para este día
      final List<DateTime> recordedTimes = [];
      tratamiento.doseStatus.forEach((dateString, status) {
        final parsedTime = DateTime.tryParse(dateString);
        if (parsedTime != null &&
            !parsedTime.isBefore(startOfDay) &&
            !parsedTime.isAfter(endOfDay)) {
          recordedTimes.add(parsedTime);
          hoyDosis.add({
            'tratamiento': tratamiento,
            'profile': profile,
            'doseTime': parsedTime,
            'status': status,
          });
        }
      });

      recordedTimes.sort();

      // 2. Generar dosis programadas del día y agregar aquellas que no tienen registro asociado
      final dosisCalculadas = TratamientoService.generarDosisEnRango(tratamiento, startOfDay, endOfDay);
      final intervaloMinutos = tratamiento.intervaloDosis.inMinutes > 0 ? tratamiento.intervaloDosis.inMinutes : 240;
      final maxToleranceMinutes = (intervaloMinutos / 2).clamp(30.0, 180.0);

      int recIdx = 0;
      final int recLen = recordedTimes.length;

      for (var doseTime in dosisCalculadas) {
        while (recIdx < recLen && doseTime.difference(recordedTimes[recIdx]).inMinutes > maxToleranceMinutes) {
          recIdx++;
        }

        bool isRecorded = false;
        int checkIdx = recIdx;
        while (checkIdx < recLen) {
          final diffMinutes = recordedTimes[checkIdx].difference(doseTime).inMinutes;
          if (diffMinutes.abs() <= maxToleranceMinutes) {
            isRecorded = true;
            break;
          }
          if (diffMinutes > maxToleranceMinutes) {
            break;
          }
          checkIdx++;
        }

        if (!isRecorded) {
          final key = doseTime.toIso8601String();
          final status = tratamiento.doseStatus[key] ?? DoseStatus.pendiente;
          hoyDosis.add({
            'tratamiento': tratamiento,
            'profile': profile,
            'doseTime': doseTime,
            'status': status,
          });
        }
      }
    }

    hoyDosis.sort((a, b) => (a['doseTime'] as DateTime).compareTo(b['doseTime'] as DateTime));
    return hoyDosis;
  }

  Widget _buildTimelineRow(Map<String, dynamic> doseInfo, bool isFirst, bool isLast, AppThemePalette palette) {
    final Tratamiento tratamiento = doseInfo['tratamiento'];
    final CaregiverProfile profile = doseInfo['profile'];
    final DateTime doseTime = doseInfo['doseTime'];
    final DoseStatus status = doseInfo['status'];
    
    final bool isCompleted = status == DoseStatus.tomada;
    final bool isOmitted = status == DoseStatus.omitida;
    final bool isSkipped = status == DoseStatus.aplazada;
    final bool isNotified = status == DoseStatus.notificada;
    final bool isPast = doseTime.isBefore(DateTime.now()) && !isCompleted && !isOmitted;
    
    Color statusColor;
    if (isCompleted) {
      statusColor = AppTheme.successColor;
    } else if (isOmitted) {
      statusColor = Colors.grey;
    } else if (isPast || isSkipped) {
      statusColor = Colors.orange;
    } else if (isNotified) {
      statusColor = palette.primaryColor;
    } else {
      statusColor = const Color(0xFFC3C6D7);
    }
    
    final patientColor = Color(int.parse(profile.colorHex.replaceFirst('#', 'FF'), radix: 16));

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 60,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  DateFormat('hh:mm').format(doseTime),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: palette.primaryTextColor,
                  ),
                ),
                Text(
                  DateFormat('a').format(doseTime),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: palette.secondaryTextColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 20,
            child: Column(
              children: [
                Container(
                  width: 2,
                  height: 20,
                  color: isFirst ? Colors.transparent : palette.borderColor,
                ),
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isCompleted ? statusColor : Colors.white,
                      width: 2,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 2,
                    color: isLast ? Colors.transparent : palette.borderColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: GestureDetector(
                onTap: () {
                  if (status == DoseStatus.pendiente || status == DoseStatus.notificada || status == DoseStatus.aplazada) {
                    _showMarkAsTakenDialog(context, tratamiento, profile, doseTime);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isCompleted ? AppTheme.successColor.withValues(alpha: 0.05) : palette.cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: (context.watch<PreferenceNotifier>().showCardBorder || context.watch<PreferenceNotifier>().highContrast)
                        ? Border.all(color: isCompleted ? AppTheme.successColor.withValues(alpha: 0.3) : palette.borderColor)
                        : null,
                    boxShadow: palette.cardShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tratamiento.nombreMedicamento,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isCompleted ? AppTheme.successColor : palette.primaryTextColor,
                          decoration: isOmitted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        AppLocalizations.of(context)?.genCgDoseLine(
                              tratamiento.dosisPorToma,
                              AppUtils.localizePresentation(
                                context,
                                tratamiento.presentacion,
                              ),
                            ) ??
                            'Dosis: ${tratamiento.dosisPorToma} ${tratamiento.presentacion}',
                        style: TextStyle(
                          fontSize: 13,
                          color: palette.secondaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: patientColor.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: patientColor.withValues(alpha: 0.2)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AppIcon(icon: HugeIcons.strokeRoundedUser, size: 12, color: patientColor),
                                const SizedBox(width: 4),
                                Text(
                                  _shortenName(profile.name),
                                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: patientColor),
                                ),
                              ],
                            ),
                          ),
                          if (profile.roomNumber != null)
                            _buildBadge(
                              palette,
                              HugeIcons.strokeRoundedBed,
                              AppLocalizations.of(context)
                                      ?.chatBannerRoomShort(profile.roomNumber!) ??
                                  'Hab: ${profile.roomNumber}',
                            ),
                          if (profile.bloodType != null)
                            _buildBadge(
                              palette,
                              HugeIcons.strokeRoundedBloodType,
                              CaregiverL10n.bloodType(
                                AppLocalizations.of(context),
                                profile.bloodType!,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(AppThemePalette palette, AppIconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: palette.primaryColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: palette.primaryColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon: icon, size: 12, color: palette.primaryColor),
          const SizedBox(width: 4),
          Text(text, style: TextStyle(fontSize: 11, color: palette.primaryColor, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  void _showMarkAsTakenDialog(BuildContext context, Tratamiento tratamiento, CaregiverProfile profile, DateTime doseTime) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(l10n?.genCgConfirmDoseTitle ?? 'Confirmar dosis'),
          content: Text(
            l10n?.genCgConfirmDoseBody(
                  tratamiento.nombreMedicamento,
                  profile.name,
                ) ??
                '¿Marcar la dosis de ${tratamiento.nombreMedicamento} de ${profile.name} como tomada?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n?.commonCancel ?? 'Cancelar'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(ctx);
                final authService = context.read<AuthService>();
                final firestoreService = context.read<FirestoreService>();
                if (authService.currentUser != null) {
                  final uid = authService.currentUser!.uid;
                  await firestoreService.updateDoseStatus(
                    uid,
                    tratamiento.id,
                    doseTime,
                    DoseStatus.tomada,
                    profile,
                  );
                  await NotificationService.cancelSnoozeForTreatment(
                    prescriptionAlarmId: tratamiento.prescriptionAlarmId,
                    docId: tratamiento.id,
                    doseTime: doseTime,
                  );
                  await NotificationService.rescheduleNextPendingDose(
                    tratamiento,
                    uid,
                    profile,
                  );
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          l10n?.genCgDoseMarkedTaken ??
                              'Dosis marcada como tomada.',
                        ),
                      ),
                    );
                  }
                }
              },
              child: Text(
                l10n?.genCgMarkAsTakenBtn ?? 'Marcar como tomada',
              ),
            ),
          ],
        );
      }
    );
  }
}
