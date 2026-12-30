import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/services/preference_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/services/subscription_service.dart';

class CaregiverNotifier extends ChangeNotifier {
  final PreferenceService _preferenceService;
  final FirestoreService _firestoreService;

  String? _currentUserId;
  bool _isCaregiverModeActive = false;
  CaregiverModeType _modeType = CaregiverModeType.familiar;
  String? _activeProfileId;
  List<CaregiverProfile> _managedProfiles = [];
  bool _isLoading = false;
  bool _notifyPatientDoses = true;
  bool _includeLocationInNotifications = true;
  bool _alertOnMissedDose = true;
  int _missedDoseDelayMinutes = 15;
  bool _hidePersonalProfile = false;
  final Map<String, StreamSubscription<List<Tratamiento>>>
      _externalTreatmentSubscriptions = {};
  final Map<String, String> _lastScheduledTreatmentFingerprints = {};
  StreamSubscription<List<CaregiverProfile>>? _profilesStreamSubscription;
  String? _profilesStreamOwnerKey;
  bool _isAnimalModeActiveCache = false;
  bool _isMultiUserWorkspace = false;
  String? _lastSyncedSubscriptionFingerprint;
  bool _isSyncingSubscription = false;
  ({
    String? userId,
    SubscriptionNotifier subscription,
    SubscriptionService subscriptionService,
    PreferenceNotifier preferenceNotifier,
  })? _pendingSubscriptionSync;
  bool _isDisposed = false;
  Future<void> _modeOpQueue = Future<void>.value();
  bool _preferencesLoaded = false;
  ({
    String? userId,
    SubscriptionNotifier subscription,
    SubscriptionService subscriptionService,
    PreferenceNotifier preferenceNotifier,
  })? _lastSubscriptionSyncContext;

  CaregiverNotifier(this._preferenceService, this._firestoreService) {
    _loadPreferences();
  }

  void _safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  Future<T> _enqueueModeOp<T>(Future<T> Function() action) {
    final prev = _modeOpQueue;
    final next = prev.then((_) => action());
    _modeOpQueue = next.then<void>((_) {}, onError: (_) {});
    return next;
  }

  bool get _isAnimalContext =>
      _isAnimalModeActiveCache || _modeType == CaregiverModeType.veterinario;

  /// True when the user enabled `hidePersonalProfile` while inside Caregiver or
  /// Animal mode, is not in General view, and has 0 managed profiles for that mode.
  bool isPersonalProfileHiddenWithNoProfiles({required bool isAnimalMode}) {
    if (!_hidePersonalProfile || _activeProfileId == 'general') return false;
    final matching = _managedProfiles
        .where((p) => isAnimalMode ? p.isAnimal : !p.isAnimal)
        .toList();
    return matching.isEmpty;
  }

  bool get isCaregiverModeActive => _isCaregiverModeActive;
  CaregiverModeType get modeType => _modeType;
  String? get activeProfileId => _activeProfileId;
  List<CaregiverProfile> get managedProfiles => _managedProfiles;
  bool get isLoading => _isLoading;
  bool get isGeneralMode => _activeProfileId == 'general';
  bool get notifyPatientDoses => _notifyPatientDoses;
  bool get includeLocationInNotifications => _includeLocationInNotifications;
  bool get alertOnMissedDose => _alertOnMissedDose;
  int get missedDoseDelayMinutes => _missedDoseDelayMinutes;
  bool get hidePersonalProfile => _hidePersonalProfile;

  CaregiverProfile? get activeProfile {
    if (_activeProfileId == null || _activeProfileId == 'general') return null;
    try {
      return _managedProfiles.firstWhere((p) => p.id == _activeProfileId);
    } catch (e) {
      return null;
    }
  }

  /// Retorna el perfil activo validando que pertenezca al modo actual (animal vs humano).
  /// Si [hidePersonalProfile] está en `false` (por defecto), devuelve `null` cuando
  /// el usuario selecciona "Mi Perfil (Mis Recetas)" en cualquier modo (incl. Veterinaria).
  CaregiverProfile? getEffectiveActiveProfile({required bool isAnimalMode}) {
    if (_activeProfileId == 'general') return null;
    if (_activeProfileId != null) {
      try {
        final p = _managedProfiles.firstWhere((p) => p.id == _activeProfileId);
        if (isAnimalMode && p.isAnimal) return p;
        if (!isAnimalMode && !p.isAnimal) return p;
      } catch (_) {}
    }
    if (_hidePersonalProfile) {
      final matching = _managedProfiles
          .where((p) => isAnimalMode ? p.isAnimal : !p.isAnimal)
          .toList();
      if (matching.isNotEmpty) {
        return matching.first;
      }
    }
    return null;
  }

  void clearActiveProfile() {
    _activeProfileId = null;
    if (_isAnimalContext) {
      _preferenceService.saveAnimalActiveProfile(null);
    } else {
      _preferenceService.saveCaregiverActiveProfile(null);
    }
    _safeNotify();
  }

  /// Limpia en memoria los perfiles gestionados y sub-opciones al cerrar sesión.
  void reset() {
    _cancelProfilesStream();
    _cancelExternalTreatmentStreams();
    FirestoreService.activeWorkspaceOwnerUid = null;
    _isMultiUserWorkspace = false;
    _isCaregiverModeActive = false;
    _modeType = CaregiverModeType.familiar;
    _isAnimalModeActiveCache = false;
    _notifyPatientDoses = true;
    _includeLocationInNotifications = true;
    _alertOnMissedDose = true;
    _missedDoseDelayMinutes = 15;
    _hidePersonalProfile = false;
    _lastSyncedSubscriptionFingerprint = null;
    _lastSubscriptionSyncContext = null;
    _pendingSubscriptionSync = null;
    _lastScheduledTreatmentFingerprints.clear();
    _currentUserId = null;
    _managedProfiles = [];
    _activeProfileId = null;
    _isLoading = false;
    _safeNotify();
  }

  void _cancelProfilesStream() {
    _profilesStreamSubscription?.cancel();
    _profilesStreamSubscription = null;
    _profilesStreamOwnerKey = null;
  }

  void _startProfilesStream(String userId) {
    if (userId.trim().isEmpty) {
      _cancelProfilesStream();
      return;
    }
    final ownerKey =
        '$userId|${FirestoreService.activeWorkspaceOwnerUid ?? userId}';
    if (_profilesStreamOwnerKey == ownerKey &&
        _profilesStreamSubscription != null) {
      return;
    }
    _cancelProfilesStream();
    _profilesStreamOwnerKey = ownerKey;
    _profilesStreamSubscription =
        _firestoreService.getCaregiverProfilesStream(userId).listen(
      (profiles) async {
        if (_isDisposed) return;
        _managedProfiles = profiles;
        final animalIds =
            profiles.where((p) => p.isAnimal).map((p) => p.id).toList();
        final caregiverIds =
            profiles.where((p) => !p.isAnimal).map((p) => p.id).toList();
        await _preferenceService.saveAnimalProfileIds(animalIds);
        await _preferenceService.saveCaregiverProfileIds(caregiverIds);
        if (_isDisposed) return;
        if (_activeProfileId != null &&
            _activeProfileId != 'general' &&
            activeProfile == null) {
          _activeProfileId = null;
          if (_isAnimalContext) {
            await _preferenceService.saveAnimalActiveProfile(null);
          } else {
            await _preferenceService.saveCaregiverActiveProfile(null);
          }
        }
        _safeNotify();
        _syncManagedTreatmentStreams();
      },
      onError: (e) {
        debugPrint('Error escuchando perfiles del espacio de trabajo: $e');
      },
    );
  }

  /// Activa inmediatamente el espacio de trabajo correspondiente al plan comprado
  /// o al plan al que el usuario se unió por QR/enlace.
  Future<void> activateWorkspaceForPlan({
    required SubscriptionPlan plan,
    required PreferenceNotifier preferenceNotifier,
    required String userId,
  }) async {
    if (userId.trim().isEmpty) return;
    _currentUserId = userId;
    _isMultiUserWorkspace = plan.isMultiUser;
    await _preferenceService.saveIsMultiUserWorkspace(_isMultiUserWorkspace);

    if (plan.canUseAnimalClinic) {
      // Veterinarias: activa automáticamente Modo Animales / Clínica Veterinaria
      if (_isCaregiverModeActive) {
        _isCaregiverModeActive = false;
        await _preferenceService.saveCaregiverModeActive(false);
        await NotificationService.deactivateCaregiverAlarms(
          userId: userId,
          profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
          firestoreService: _firestoreService,
        );
      }
      await preferenceNotifier.setAnimalModeType('veterinaria');
      await preferenceNotifier.setAnimalMode(true, manageAlarms: false);
      _isAnimalModeActiveCache = true;
      await setModeType(CaregiverModeType.veterinario);
      await loadProfiles(userId);
      ensureActiveProfileForMode(
        isAnimalMode: true,
        animalModeType: 'veterinaria',
      );
      await onAnimalModeToggled(true);
    } else if (plan.canUseCaregiverClinical) {
      // Clínicas / Hospitales: activa automáticamente Modo Cuidador Clínico
      if (preferenceNotifier.isAnimalMode) {
        await preferenceNotifier.setAnimalMode(false, manageAlarms: false);
        await onAnimalModeToggled(false);
      }
      _isAnimalModeActiveCache = false;
      await setModeType(CaregiverModeType.clinico);
      await setCaregiverModeActive(true);
      await loadProfiles(userId);
      ensureActiveProfileForMode(isAnimalMode: false);
    } else if (plan.canUseCaregiverFamiliar) {
      // Pro Familiar: activa automáticamente Modo Cuidador Familiar
      if (preferenceNotifier.isAnimalMode) {
        await preferenceNotifier.setAnimalMode(false, manageAlarms: false);
        await onAnimalModeToggled(false);
      }
      _isAnimalModeActiveCache = false;
      await setModeType(CaregiverModeType.familiar);
      await setCaregiverModeActive(true);
      await loadProfiles(userId);
      ensureActiveProfileForMode(isAnimalMode: false);
    } else {
      // Pro Personal: desactiva cuidador humano y ajusta animales a modo hogar si aplica
      _isAnimalModeActiveCache = preferenceNotifier.isAnimalMode;
      if (_isCaregiverModeActive) {
        await setCaregiverModeActive(false);
      }
      if (preferenceNotifier.isAnimalMode &&
          preferenceNotifier.animalModeType == 'veterinaria') {
        await preferenceNotifier.setAnimalModeType('individual');
      } else if (!preferenceNotifier.isAnimalMode &&
          _modeType == CaregiverModeType.veterinario) {
        await setModeType(CaregiverModeType.familiar);
      }
    }

    await _preferenceService.saveLastAppliedPlanId(plan.id);
    if (plan.canUseCaregiverMode || plan.canUseAnimalMode) {
      _startProfilesStream(userId);
    }
    _syncManagedTreatmentStreams();
  }

  /// Desactiva todos los modos especializados y limpia el espacio de trabajo compartido
  /// al volver al plan gratuito o salir de una familia/equipo.
  Future<void> deactivateAllSpecializedModes({
    required PreferenceNotifier preferenceNotifier,
  }) async {
    _cancelProfilesStream();
    _cancelExternalTreatmentStreams();
    // Desactivar alarmas de cuidador/animales ANTES de limpiar activeWorkspaceOwnerUid
    // para que puedan resolver y cancelar correctamente los tratamientos del espacio compartido.
    if (_isCaregiverModeActive) {
      await setCaregiverModeActive(false);
    }
    if (preferenceNotifier.isAnimalMode) {
      await preferenceNotifier.setAnimalMode(false, manageAlarms: false);
      await onAnimalModeToggled(false);
    }
    if (preferenceNotifier.animalModeType != 'individual') {
      await preferenceNotifier.setAnimalModeType('individual');
    }
    if (_modeType != CaregiverModeType.familiar) {
      await setModeType(CaregiverModeType.familiar);
    }
    FirestoreService.activeWorkspaceOwnerUid = null;
    _isMultiUserWorkspace = false;
    _isAnimalModeActiveCache = false;
    await _preferenceService.saveWorkspaceOwnerUid(null);
    await _preferenceService.saveIsMultiUserWorkspace(false);
    await _preferenceService.saveLastAppliedPlanId('free');
  }

  void _cancelExternalTreatmentStreams() {
    for (final sub in _externalTreatmentSubscriptions.values) {
      sub.cancel();
    }
    _externalTreatmentSubscriptions.clear();
  }

  void _syncManagedTreatmentStreams() {
    final userId = _currentUserId;
    if (userId == null ||
        userId.isEmpty ||
        !_notifyPatientDoses ||
        (!_isCaregiverModeActive && !_isAnimalModeActiveCache)) {
      _cancelExternalTreatmentStreams();
      return;
    }

    final activeProfiles = _managedProfiles.where((p) {
      if (_isAnimalModeActiveCache) {
        return p.isAnimal;
      }
      if (_isCaregiverModeActive) {
        return !p.isAnimal;
      }
      return false;
    }).toList();
    final activeIds = activeProfiles.map((p) => p.id).toSet();

    final toRemove = _externalTreatmentSubscriptions.keys
        .where((id) => !activeIds.contains(id))
        .toList();
    for (final id in toRemove) {
      _externalTreatmentSubscriptions.remove(id)?.cancel();
    }

    for (final profile in activeProfiles) {
      if (_externalTreatmentSubscriptions.containsKey(profile.id)) continue;
      _externalTreatmentSubscriptions[profile.id] = _firestoreService
          .getMedicamentosStream(userId, profile)
          .listen(
        (treatments) {
          final now = DateTime.now();
          for (final t in treatments) {
            if (!t.fechaFinTratamiento.isAfter(now)) continue;
            final sortedStatuses = t.doseStatus.entries.toList()
              ..sort((a, b) => a.key.compareTo(b.key));
            final statusStr =
                sortedStatuses.map((e) => '${e.key}:${e.value.value}').join(',');
            final fp =
                '${profile.id}|${t.id}|${t.fechaInicioTratamiento.toIso8601String()}|'
                '${t.fechaFinTratamiento.toIso8601String()}|'
                '${t.horaPrimeraDosis.hour}:${t.horaPrimeraDosis.minute}|'
                '${t.intervaloDosis.inMinutes}|$statusStr';
            if (_lastScheduledTreatmentFingerprints[t.id] != fp) {
              _lastScheduledTreatmentFingerprints[t.id] = fp;
              NotificationService.rescheduleNextPendingDose(
                t,
                userId,
                profile,
              );
              if (_alertOnMissedDose) {
                NotificationService.scheduleMissedDoseFollowUpIfNeeded(
                  tratamiento: t,
                  userId: userId,
                  profile: profile,
                  delayMinutes: _missedDoseDelayMinutes,
                );
              }
            }
          }
        },
        onError: (e) {
          debugPrint(
            'Error escuchando tratamientos sincronizados de ${profile.name}: $e',
          );
        },
      );
    }
  }

  /// Sincroniza límites del plan activo y crea/actualiza automáticamente los
  /// perfiles vinculados en Modo Cuidador a partir de `subscriptionMembers`.
  /// Seguro para llamar desde `ChangeNotifierProxyProvider.update` (se ejecuta
  /// en un microtask para no invocar `notifyListeners()` de forma síncrona).
  void onSubscriptionChanged({
    required String? userId,
    required SubscriptionNotifier subscription,
    required SubscriptionService subscriptionService,
    required PreferenceNotifier preferenceNotifier,
  }) {
    _lastSubscriptionSyncContext = (
      userId: userId,
      subscription: subscription,
      subscriptionService: subscriptionService,
      preferenceNotifier: preferenceNotifier,
    );
    final membersFp = subscription.members
        .map((m) =>
            '${m.uid ?? ''}|${m.email}|${m.displayName ?? ''}|${m.role}|${m.status}')
        .join(';');
    final fp =
        '${userId ?? ''}|${subscription.isPremium}|${subscription.subscriptionPlanId}|'
        '${subscription.isSharedMember}|${subscription.ownerUid ?? ''}|$_preferencesLoaded|$membersFp';
    if (fp == _lastSyncedSubscriptionFingerprint) return;
    _lastSyncedSubscriptionFingerprint = fp;

    Future.microtask(
      () async {
        if (_isDisposed) return;
        await _applySubscriptionSync(
          userId: userId,
          subscription: subscription,
          subscriptionService: subscriptionService,
          preferenceNotifier: preferenceNotifier,
        );
      },
    );
  }

  Future<void> _applySubscriptionSync({
    required String? userId,
    required SubscriptionNotifier subscription,
    required SubscriptionService subscriptionService,
    required PreferenceNotifier preferenceNotifier,
  }) async {
    if (_isSyncingSubscription) {
      _pendingSubscriptionSync = (
        userId: userId,
        subscription: subscription,
        subscriptionService: subscriptionService,
        preferenceNotifier: preferenceNotifier,
      );
      return;
    }
    _isSyncingSubscription = true;
    try {
      ({
        String? userId,
        SubscriptionNotifier subscription,
        SubscriptionService subscriptionService,
        PreferenceNotifier preferenceNotifier,
      })? next = (
        userId: userId,
        subscription: subscription,
        subscriptionService: subscriptionService,
        preferenceNotifier: preferenceNotifier,
      );

      while (next != null) {
        final req = next;
        _pendingSubscriptionSync = null;
        await _executeSubscriptionSync(
          userId: req.userId,
          subscription: req.subscription,
          subscriptionService: req.subscriptionService,
          preferenceNotifier: req.preferenceNotifier,
        );
        next = _pendingSubscriptionSync;
      }
    } finally {
      _isSyncingSubscription = false;
    }
  }

  Future<void> _executeSubscriptionSync({
    required String? userId,
    required SubscriptionNotifier subscription,
    required SubscriptionService subscriptionService,
    required PreferenceNotifier preferenceNotifier,
  }) async {
    try {
      // 0. Sincronizar puntero del espacio de trabajo compartido (dueño del equipo/familia)
      final sharedOwner = (subscription.isPremium &&
              subscription.isSharedMember &&
              subscription.isMultiUserPlan)
          ? subscription.ownerUid
          : null;
      final workspaceChanged =
          FirestoreService.activeWorkspaceOwnerUid != sharedOwner;
      FirestoreService.activeWorkspaceOwnerUid = sharedOwner;
      _isMultiUserWorkspace =
          subscription.isPremium && subscription.isMultiUserPlan;
      await _preferenceService.saveWorkspaceOwnerUid(sharedOwner);
      await _preferenceService.saveIsMultiUserWorkspace(_isMultiUserWorkspace);

      // 1. Activación automática del espacio de trabajo cuando cambia el plan
      final currentPlanKey =
          subscription.isPremium ? subscription.subscriptionPlanId : 'free';
      final lastAppliedPlanId =
          await _preferenceService.getLastAppliedPlanId(reload: false);

      if (_preferencesLoaded &&
          userId != null &&
          userId.isNotEmpty &&
          lastAppliedPlanId != currentPlanKey) {
        if (subscription.isPremium) {
          await activateWorkspaceForPlan(
            plan: subscription.activePlan,
            preferenceNotifier: preferenceNotifier,
            userId: userId,
          );
        } else {
          await deactivateAllSpecializedModes(
            preferenceNotifier: preferenceNotifier,
          );
        }
      } else if (_preferencesLoaded && userId != null && userId.isNotEmpty) {
        if (_isCaregiverModeActive && !subscription.canUseCaregiverMode) {
          await setCaregiverModeActive(false);
        } else if (_isCaregiverModeActive &&
            _modeType == CaregiverModeType.clinico &&
            !subscription.canUseCaregiverClinical) {
          await setModeType(CaregiverModeType.familiar);
        }

        if (preferenceNotifier.isAnimalMode && !subscription.canUseAnimalMode) {
          await preferenceNotifier.setAnimalMode(false, manageAlarms: false);
          await onAnimalModeToggled(false);
        } else if (preferenceNotifier.isAnimalMode &&
            preferenceNotifier.animalModeType == 'veterinaria' &&
            !subscription.canUseAnimalClinic) {
          await preferenceNotifier.setAnimalModeType('individual');
        } else if (!preferenceNotifier.isAnimalMode &&
            _modeType == CaregiverModeType.veterinario) {
          await setModeType(CaregiverModeType.familiar);
        }
      }

      if (workspaceChanged && userId != null && userId.isNotEmpty) {
        await loadProfiles(userId);
        if (subscription.canUseCaregiverMode || subscription.canUseAnimalMode) {
          _startProfilesStream(userId);
        }
      } else if (userId != null &&
          userId.isNotEmpty &&
          (subscription.canUseCaregiverMode || subscription.canUseAnimalMode)) {
        _startProfilesStream(userId);
      }

      // 2. Auto-sincronizar miembros activos del plan con Modo Cuidador
      if (userId != null &&
          userId.isNotEmpty &&
          !subscription.isSharedMember &&
          subscription.canUseCaregiverMode) {
        if (_currentUserId != userId) {
          await loadProfiles(userId);
        }

        bool profilesChanged = false;
        for (final member in subscription.members) {
          if (!member.isActive) continue;

          String? memberUid = member.uid;
          String? resolvedName = member.displayName;

          if ((memberUid == null || memberUid.isEmpty) &&
              member.email.contains('@')) {
            try {
              final query = await FirebaseFirestore.instance
                  .collection('users')
                  .where('email', isEqualTo: member.email.toLowerCase())
                  .limit(1)
                  .get();
              if (query.docs.isNotEmpty) {
                final doc = query.docs.first;
                memberUid = doc.id;
                if (resolvedName == null || resolvedName.trim().isEmpty) {
                  final remoteName = doc.data()['name'] as String?;
                  if (remoteName != null && remoteName.trim().isNotEmpty) {
                    resolvedName = remoteName.trim();
                  }
                }
                await subscription.backfillMemberUid(
                  ownerUid: userId,
                  email: member.email,
                  memberUid: memberUid,
                  displayName: resolvedName,
                  service: subscriptionService,
                );
              }
            } catch (e) {
              debugPrint(
                'Aviso buscando UID para miembro ${member.email}: $e',
              );
            }
          }

          if (memberUid == null || memberUid.isEmpty || memberUid == userId) {
            continue;
          }

          final displayName = (resolvedName != null &&
                  resolvedName.trim().isNotEmpty)
              ? resolvedName.trim()
              : member.email.split('@').first;

          CaregiverProfile? existing;
          for (final p in _managedProfiles) {
            if (p.id == memberUid || p.linkedUid == memberUid) {
              existing = p;
              break;
            }
          }

          if (existing == null) {
            final newProfile = CaregiverProfile(
              id: memberUid,
              name: displayName,
              relationship: member.role,
              colorHex: '#4F46E5',
              isExternalUser: true,
              email: member.email,
              linkedUid: memberUid,
              isAnimal: false,
            );
            await _firestoreService.saveCaregiverProfile(userId, newProfile);
            await _firestoreService.ensureCaregiverLink(userId, memberUid);
            profilesChanged = true;
          } else if (existing.name != displayName ||
              existing.relationship != member.role) {
            final updatedProfile = CaregiverProfile(
              id: existing.id,
              name: displayName,
              relationship: member.role,
              colorHex: existing.colorHex,
              isExternalUser: true,
              email: member.email,
              linkedUid: memberUid,
              roomNumber: existing.roomNumber,
              category: existing.category,
              bloodType: existing.bloodType,
              allergies: existing.allergies,
              notes: existing.notes,
              isAnimal: false,
            );
            await _firestoreService.saveCaregiverProfile(userId, updatedProfile);
            profilesChanged = true;
          }
        }

        if (profilesChanged) {
          await loadProfiles(userId);
        } else {
          _syncManagedTreatmentStreams();
        }
      }
    } catch (e) {
      debugPrint('Aviso sincronizando suscripción con Modo Cuidador: $e');
    }
  }

  void ensureActiveProfileForMode({required bool isAnimalMode, String animalModeType = 'individual'}) {
    if (_activeProfileId == 'general') return;

    final relevantProfiles = isAnimalMode
        ? _managedProfiles.where((p) => p.isAnimal).toList()
        : _managedProfiles.where((p) => !p.isAnimal).toList();

    if (_activeProfileId == null) {
      if (_hidePersonalProfile && relevantProfiles.isNotEmpty) {
        _activeProfileId = relevantProfiles.first.id;
        if (isAnimalMode) {
          _preferenceService.saveAnimalActiveProfile(_activeProfileId);
        } else {
          _preferenceService.saveCaregiverActiveProfile(_activeProfileId);
        }
        _safeNotify();
      }
      return;
    }

    final current = activeProfile;
    final isCurrentValid =
        current != null && (isAnimalMode ? current.isAnimal : !current.isAnimal);

    if (!isCurrentValid) {
      _activeProfileId = (_hidePersonalProfile && relevantProfiles.isNotEmpty)
          ? relevantProfiles.first.id
          : null;
      if (isAnimalMode) {
        _preferenceService.saveAnimalActiveProfile(_activeProfileId);
      } else {
        _preferenceService.saveCaregiverActiveProfile(_activeProfileId);
      }
      _safeNotify();
    }
  }

  Future<void> _loadPreferences() async {
    await _preferenceService.reload();
    if (_isDisposed) return;
    _isCaregiverModeActive = await _preferenceService.getCaregiverModeActive(reload: false);
    _isAnimalModeActiveCache = await _preferenceService.getAnimalModeActive(reload: false);
    _isMultiUserWorkspace = await _preferenceService.getIsMultiUserWorkspace(reload: false);
    final savedWorkspaceOwner = await _preferenceService.getWorkspaceOwnerUid(reload: false);
    if (savedWorkspaceOwner != null && savedWorkspaceOwner.isNotEmpty) {
      FirestoreService.activeWorkspaceOwnerUid = savedWorkspaceOwner;
    }
    final typeStr = await _preferenceService.getCaregiverModeType(reload: false);
    _modeType = typeStr == 'clinico'
        ? CaregiverModeType.clinico
        : (typeStr == 'veterinario' ? CaregiverModeType.veterinario : CaregiverModeType.familiar);
    if (_isAnimalModeActiveCache && _isCaregiverModeActive) {
      _isCaregiverModeActive = false;
      await _preferenceService.saveCaregiverModeActive(false);
    }
    if (!_isAnimalModeActiveCache && _modeType == CaregiverModeType.veterinario) {
      _modeType = CaregiverModeType.familiar;
      await _preferenceService.saveCaregiverModeType('familiar');
    }
    if (_isAnimalModeActiveCache) {
      _activeProfileId = await _preferenceService.getAnimalActiveProfile(reload: false) ??
          await _preferenceService.getCaregiverActiveProfile(reload: false);
      _notifyPatientDoses = await _preferenceService.getAnimalNotifyDoses(reload: false);
      _includeLocationInNotifications = await _preferenceService.getAnimalIncludeLocation(reload: false);
    } else {
      _activeProfileId = await _preferenceService.getCaregiverActiveProfile(reload: false);
      _notifyPatientDoses = await _preferenceService.getCaregiverNotifyPatientDoses(reload: false);
      _includeLocationInNotifications = await _preferenceService.getCaregiverIncludeLocation(reload: false);
    }
    _alertOnMissedDose = await _preferenceService.getCaregiverAlertOnMissedDose(reload: false);
    _missedDoseDelayMinutes = await _preferenceService.getCaregiverMissedDoseDelay(reload: false);
    _hidePersonalProfile = await _preferenceService.getHidePersonalProfile(reload: false);
    _preferencesLoaded = true;
    if (_isDisposed) return;
    _safeNotify();
    _syncManagedTreatmentStreams();

    // Re-run entitlement/downgrade enforcement if onSubscriptionChanged ran
    // before preferences finished loading from disk.
    final pendingCtx = _lastSubscriptionSyncContext;
    if (pendingCtx != null) {
      onSubscriptionChanged(
        userId: pendingCtx.userId,
        subscription: pendingCtx.subscription,
        subscriptionService: pendingCtx.subscriptionService,
        preferenceNotifier: pendingCtx.preferenceNotifier,
      );
    }
  }

  Future<void> loadProfiles(String userId) async {
    if (userId.trim().isEmpty) {
      reset();
      return;
    }
    _currentUserId = userId;
    _isLoading = true;
    notifyListeners();
    try {
      _managedProfiles = await _firestoreService.getCaregiverProfiles(userId);

      // Guardar IDs clasificados en SharedPreferences para uso offline y guards del isolate
      final animalIds = _managedProfiles.where((p) => p.isAnimal).map((p) => p.id).toList();
      final caregiverIds = _managedProfiles.where((p) => !p.isAnimal).map((p) => p.id).toList();
      await _preferenceService.saveAnimalProfileIds(animalIds);
      await _preferenceService.saveCaregiverProfileIds(caregiverIds);

      // Auto-asegurar permisos y consistencia para perfiles vinculados por correo
      for (final p in _managedProfiles) {
        if (p.isExternalUser && p.linkedUid != null) {
          _firestoreService.ensureCaregiverLink(userId, p.linkedUid!);
        }
      }
      // Validate if the active profile still exists
      if (_activeProfileId != null && _activeProfileId != 'general' && activeProfile == null) {
        _activeProfileId = null;
        if (_isAnimalContext) {
          await _preferenceService.saveAnimalActiveProfile(null);
        } else {
          await _preferenceService.saveCaregiverActiveProfile(null);
        }
      }
    } catch (e) {
      debugPrint("Error loading caregiver profiles: $e");
    } finally {
      _isLoading = false;
      _safeNotify();
      _syncManagedTreatmentStreams();
    }
  }

  Future<void> setCaregiverModeActive(bool isActive) => _enqueueModeOp(() async {
    _isCaregiverModeActive = isActive;
    await _preferenceService.saveCaregiverModeActive(isActive);
    final userId = _currentUserId ?? await _preferenceService.getCurrentUserId(reload: false) ?? '';

    if (isActive) {
      _isAnimalModeActiveCache = false;
      // Exclusividad mutua: desactiva modo animales en persistencia
      await _preferenceService.saveAnimalModeActive(false);
      _notifyPatientDoses = await _preferenceService.getCaregiverNotifyPatientDoses(reload: false);
      _includeLocationInNotifications = await _preferenceService.getCaregiverIncludeLocation(reload: false);
      _activeProfileId = await _preferenceService.getCaregiverActiveProfile(reload: false);

      if (userId.isNotEmpty) {
        try {
          await NotificationService.deactivateAnimalAlarms(
            userId: userId,
            profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
            firestoreService: _firestoreService,
          );
          if (_notifyPatientDoses) {
            await NotificationService.activateCaregiverAlarms(
              userId: userId,
              profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
              firestoreService: _firestoreService,
            );
          }
        } catch (_) {}
      }
    } else {
      _activeProfileId = null;
      await _preferenceService.saveCaregiverActiveProfile(null);

      if (userId.isNotEmpty) {
        try {
          await NotificationService.deactivateCaregiverAlarms(
            userId: userId,
            profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
            firestoreService: _firestoreService,
          );
        } catch (_) {}
      }
    }
    _safeNotify();
    _syncManagedTreatmentStreams();
  });

  /// Gestiona la activación y desactivación de alarmas cuando se conmuta el Modo Animales.
  Future<void> onAnimalModeToggled(bool isActive) => _enqueueModeOp(() async {
    _isAnimalModeActiveCache = isActive;
    final userId = _currentUserId ?? await _preferenceService.getCurrentUserId(reload: false) ?? '';
    if (isActive) {
      if (_isCaregiverModeActive) {
        _isCaregiverModeActive = false;
        await _preferenceService.saveCaregiverModeActive(false);
      }
      _notifyPatientDoses = await _preferenceService.getAnimalNotifyDoses(reload: false);
      _includeLocationInNotifications = await _preferenceService.getAnimalIncludeLocation(reload: false);
      _activeProfileId = await _preferenceService.getAnimalActiveProfile(reload: false);
      _safeNotify();
      if (userId.isNotEmpty) {
        try {
          await NotificationService.deactivateCaregiverAlarms(
            userId: userId,
            profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
            firestoreService: _firestoreService,
          );
          if (_notifyPatientDoses) {
            await NotificationService.activateAnimalAlarms(
              userId: userId,
              profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
              firestoreService: _firestoreService,
            );
          }
        } catch (_) {}
      }
    } else {
      if (_modeType == CaregiverModeType.veterinario) {
        _modeType = CaregiverModeType.familiar;
        await _preferenceService.saveCaregiverModeType('familiar');
      }
      _activeProfileId = null;
      await _preferenceService.saveAnimalActiveProfile(null);
      _safeNotify();
      if (userId.isNotEmpty) {
        try {
          await NotificationService.deactivateAnimalAlarms(
            userId: userId,
            profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
            firestoreService: _firestoreService,
          );
        } catch (_) {}
      }
    }
    _syncManagedTreatmentStreams();
  });

  Future<void> setModeType(CaregiverModeType type) async {
    _modeType = type;
    String typeStr;
    switch (type) {
      case CaregiverModeType.clinico:
        typeStr = 'clinico';
        break;
      case CaregiverModeType.veterinario:
        typeStr = 'veterinario';
        break;
      case CaregiverModeType.familiar:
        typeStr = 'familiar';
        break;
    }
    await _preferenceService.saveCaregiverModeType(typeStr);
    _safeNotify();
  }

  Future<void> setActiveProfileId(String? profileId, [String? currentUserId]) async {
    _activeProfileId = profileId;
    if (_isAnimalContext) {
      await _preferenceService.saveAnimalActiveProfile(profileId);
    } else {
      await _preferenceService.saveCaregiverActiveProfile(profileId);
    }
    final effectiveUid = currentUserId ?? _currentUserId;
    if (effectiveUid != null &&
        effectiveUid.isNotEmpty &&
        activeProfile != null &&
        activeProfile!.isExternalUser &&
        activeProfile!.linkedUid != null) {
      _firestoreService.ensureCaregiverLink(effectiveUid, activeProfile!.linkedUid!);
    }
    _safeNotify();
  }

  Future<void> setNotifyPatientDoses(bool val) => _enqueueModeOp(() async {
    _notifyPatientDoses = val;
    if (_isAnimalContext) {
      await _preferenceService.saveAnimalNotifyDoses(val);
    } else {
      await _preferenceService.saveCaregiverNotifyPatientDoses(val);
    }
    final userId = _currentUserId ?? await _preferenceService.getCurrentUserId(reload: false) ?? '';

    if (userId.isNotEmpty) {
      try {
        if (!val) {
          if (_isCaregiverModeActive) {
            await NotificationService.deactivateCaregiverAlarms(
              userId: userId,
              profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
              firestoreService: _firestoreService,
            );
          }
          final isAnimalActive = await _preferenceService.getAnimalModeActive(reload: false);
          if (isAnimalActive) {
            await NotificationService.deactivateAnimalAlarms(
              userId: userId,
              profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
              firestoreService: _firestoreService,
            );
          }
        } else {
          if (_isCaregiverModeActive) {
            await NotificationService.activateCaregiverAlarms(
              userId: userId,
              profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
              firestoreService: _firestoreService,
            );
          }
          final isAnimalActive = await _preferenceService.getAnimalModeActive(reload: false);
          if (isAnimalActive) {
            await NotificationService.activateAnimalAlarms(
              userId: userId,
              profiles: _managedProfiles.isNotEmpty ? _managedProfiles : null,
              firestoreService: _firestoreService,
            );
          }
        }
      } catch (_) {}
    }
    _safeNotify();
    _syncManagedTreatmentStreams();
  });

  Future<void> setIncludeLocationInNotifications(bool val) async {
    _includeLocationInNotifications = val;
    if (_isAnimalContext) {
      await _preferenceService.saveAnimalIncludeLocation(val);
    } else {
      await _preferenceService.saveCaregiverIncludeLocation(val);
    }
    _safeNotify();
  }

  Future<void> setAlertOnMissedDose(bool val) => _enqueueModeOp(() async {
    _alertOnMissedDose = val;
    await _preferenceService.saveCaregiverAlertOnMissedDose(val);
    if (!val) {
      NotificationService.clearOverdueFollowUpTracking();
      try {
        await NotificationService.cancelAllMissedDoseCheckAlarms(
          profiles: _managedProfiles,
        );
      } catch (_) {}
    }
    _lastScheduledTreatmentFingerprints.clear();
    _cancelExternalTreatmentStreams();
    _syncManagedTreatmentStreams();
    _safeNotify();
  });

  Future<void> setMissedDoseDelayMinutes(int minutes) async {
    _missedDoseDelayMinutes = minutes;
    await _preferenceService.saveCaregiverMissedDoseDelay(minutes);
    NotificationService.clearOverdueFollowUpTracking();
    _lastScheduledTreatmentFingerprints.clear();
    _cancelExternalTreatmentStreams();
    _syncManagedTreatmentStreams();
    _safeNotify();
  }

  Future<void> setHidePersonalProfile(
    bool val, {
    required bool isAnimalMode,
  }) async {
    _hidePersonalProfile = val;
    await _preferenceService.saveHidePersonalProfile(val);
    if (val && _activeProfileId == null) {
      ensureActiveProfileForMode(isAnimalMode: isAnimalMode);
    }
    _safeNotify();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _cancelProfilesStream();
    _cancelExternalTreatmentStreams();
    super.dispose();
  }
}
