// lib/notifiers/subscription_notifier.dart
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:meditime/core/constants.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/models/usuario.dart';
import 'package:meditime/services/subscription_service.dart';

/// Notifier that manages the user's subscription state, multi-user team seats,
/// QR invite codes, and feature gating.
class SubscriptionNotifier extends ChangeNotifier {
  bool _isPremium = false;
  String? _subscriptionTier = 'free';
  DateTime? _subscriptionExpiresAt;
  String _subscriptionPlanId = 'pro_personal';
  int _maxSeats = 1;
  String? _inviteCode;
  String? _organizationName;
  String? _ownerUid;
  List<SubscriptionMember> _members = const [];
  bool _isLoading = false;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _subscriptionStream;

  // Maximum active treatments allowed for free users
  static const int freeTreatmentsLimit = 3;
  // Maximum caregiver/animal profiles allowed for free users (0 additional or 1)
  static const int freeProfilesLimit = 1;

  bool get isPremium {
    if (!_isPremium) return false;
    if (_subscriptionExpiresAt != null &&
        _subscriptionExpiresAt!.isBefore(DateTime.now())) {
      return false; // Expired
    }
    return true;
  }

  String? get subscriptionTier => _subscriptionTier;
  DateTime? get subscriptionExpiresAt => _subscriptionExpiresAt;
  String get subscriptionPlanId => _subscriptionPlanId;
  int get maxSeats => _maxSeats;
  String? get inviteCode =>
      (_inviteCode != null && _inviteCode!.isNotEmpty) ? _inviteCode : null;
  String? get organizationName =>
      (_organizationName != null && _organizationName!.isNotEmpty)
          ? _organizationName
          : null;
  String? get ownerUid =>
      (_ownerUid != null && _ownerUid!.isNotEmpty) ? _ownerUid : null;
  List<SubscriptionMember> get members => List.unmodifiable(_members);
  bool get isSharedMember => ownerUid != null;
  bool get isMultiUserPlan => _maxSeats > 1;
  SubscriptionPlan get activePlan => SubscriptionPlans.byId(_subscriptionPlanId);
  bool get isLoading => _isLoading;

  /// Business logic gates
  bool canAddTreatment(int currentActiveTreatmentsCount) {
    if (isPremium) return true;
    return currentActiveTreatmentsCount < freeTreatmentsLimit;
  }

  bool canAddCaregiverProfile(int currentProfilesCount) {
    if (isPremium) return true;
    return currentProfilesCount < freeProfilesLimit;
  }

  bool get canExportPdf => isPremium;
  bool get canUseVoiceAssistant => isPremium;
  bool get canUseVoiceAlarm => isPremium;
  bool get canUseHomeWidgets => isPremium;

  // Plan-aware mode capabilities
  bool get canUseCaregiverMode => isPremium && activePlan.canUseCaregiverMode;
  bool get canUseCaregiverFamiliar =>
      isPremium && activePlan.canUseCaregiverFamiliar;
  bool get canUseCaregiverClinical =>
      isPremium && activePlan.canUseCaregiverClinical;
  bool get canUseAnimalMode => isPremium && activePlan.canUseAnimalMode;
  bool get canUseAnimalHome => isPremium && activePlan.canUseAnimalHome;
  bool get canUseAnimalClinic => isPremium && activePlan.canUseAnimalClinic;

  /// Helper for widget/unit tests to configure state without Firestore.
  @visibleForTesting
  void setTestState({
    bool isPremium = false,
    String? tier = 'free',
    String planId = 'pro_personal',
    int maxSeats = 1,
    String? inviteCode,
    String? organizationName,
    String? ownerUid,
    List<SubscriptionMember> members = const [],
    DateTime? expiresAt,
  }) {
    _isPremium = isPremium;
    _subscriptionTier = tier;
    _subscriptionPlanId = planId;
    _maxSeats = maxSeats;
    _inviteCode = inviteCode;
    _organizationName = organizationName;
    _ownerUid = ownerUid;
    _members = List<SubscriptionMember>.from(members);
    _subscriptionExpiresAt = expiresAt;
    _isLoading = false;
    notifyListeners();
  }

  /// Initializes listening to user's subscription in Firestore
  void listenToUser(String? userId, SubscriptionService service) {
    _subscriptionStream?.cancel();
    _subscriptionStream = null;

    if (userId == null) {
      _resetLocalState();
      notifyListeners();
      return;
    }

    _subscriptionStream = service.getSubscriptionStream(userId).listen((doc) {
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        _isPremium = data[AppConstants.isPremiumField] as bool? ?? false;
        _subscriptionTier =
            data[AppConstants.subscriptionTierField] as String? ?? 'free';
        _subscriptionPlanId =
            data[AppConstants.subscriptionPlanIdField] as String? ?? 'pro_personal';
        _maxSeats =
            (data[AppConstants.subscriptionMaxSeatsField] as num?)?.toInt() ?? 1;
        _inviteCode = data[AppConstants.subscriptionInviteCodeField] as String?;
        _organizationName =
            data[AppConstants.subscriptionOrganizationNameField] as String?;
        _ownerUid = data[AppConstants.subscriptionOwnerUidField] as String?;

        final rawMembers =
            (data[AppConstants.subscriptionMembersField] as List<dynamic>?) ?? [];
        _members = rawMembers
            .whereType<Map>()
            .map((m) => SubscriptionMember.fromMap(Map<String, dynamic>.from(m)))
            .toList();

        final expiresStr =
            data[AppConstants.subscriptionExpiresAtField] as String?;
        if (expiresStr != null && expiresStr.isNotEmpty) {
          _subscriptionExpiresAt = DateTime.tryParse(expiresStr);
        } else {
          _subscriptionExpiresAt = null;
        }
      } else {
        _resetLocalState();
      }
      notifyListeners();
    }, onError: (err) {
      debugPrint('Error in subscription stream: $err');
    });
  }

  void _resetLocalState() {
    _isPremium = false;
    _subscriptionTier = 'free';
    _subscriptionExpiresAt = null;
    _subscriptionPlanId = 'pro_personal';
    _maxSeats = 1;
    _inviteCode = null;
    _organizationName = null;
    _ownerUid = null;
    _members = const [];
  }

  /// Updates state directly from a loaded Usuario object
  void updateFromUser(Usuario? user) {
    if (user == null) {
      _resetLocalState();
    } else {
      _isPremium = user.isPremium;
      _subscriptionTier = user.subscriptionTier ?? 'free';
      _subscriptionExpiresAt = user.subscriptionExpiresAt;
    }
    notifyListeners();
  }

  /// Activates a plan (personal, family, or enterprise).
  Future<void> activateSubscription({
    required String userId,
    required String tier,
    required SubscriptionService service,
    String planId = 'pro_personal',
    int maxSeats = 1,
    String? organizationName,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final code = await service.activateSubscription(
        userId,
        tier: tier,
        planId: planId,
        maxSeats: maxSeats,
        organizationName: organizationName,
      );
      _isPremium = true;
      _subscriptionTier = tier;
      _subscriptionPlanId = planId;
      _maxSeats = maxSeats;
      _organizationName =
          (organizationName != null && organizationName.trim().isNotEmpty)
              ? organizationName.trim()
              : null;
      _inviteCode = code;
      _ownerUid = null;
      if (maxSeats <= 1) {
        _members = const [];
      }
      final now = DateTime.now();
      _subscriptionExpiresAt = tier == 'annual'
          ? DateTime(now.year + 1, now.month, now.day)
          : DateTime(now.year, now.month + 1, now.day);
    } catch (e) {
      debugPrint('Error activating subscription: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> inviteMember({
    required String ownerUid,
    required String email,
    required String role,
    required SubscriptionService service,
  }) async {
    final updated = await service.inviteMemberByEmail(
      ownerUid: ownerUid,
      email: email,
      role: role,
    );
    _members = updated;
    notifyListeners();
  }

  Future<void> removeMember({
    required String ownerUid,
    required String email,
    required SubscriptionService service,
  }) async {
    final updated = await service.removeMember(
      ownerUid: ownerUid,
      email: email,
    );
    _members = updated;
    notifyListeners();
  }

  Future<void> updateOrganizationName({
    required String ownerUid,
    required String newName,
    required SubscriptionService service,
  }) async {
    final saved = await service.updateOrganizationName(
      ownerUid: ownerUid,
      newName: newName,
      activeInviteCode: inviteCode,
    );
    _organizationName = saved.isEmpty ? null : saved;
    notifyListeners();
  }

  Future<void> updateMember({
    required String ownerUid,
    required String email,
    String? displayName,
    String? role,
    bool? alertOnMissedDose,
    int? missedDoseDelayMinutes,
    required SubscriptionService service,
  }) async {
    final updated = await service.updateMember(
      ownerUid: ownerUid,
      email: email,
      displayName: displayName,
      role: role,
      alertOnMissedDose: alertOnMissedDose,
      missedDoseDelayMinutes: missedDoseDelayMinutes,
    );
    _members = updated;
    notifyListeners();
  }

  Future<void> leaveSharedPlan({
    required String userId,
    required String? userEmail,
    required SubscriptionService service,
  }) async {
    final currentOwnerUid = ownerUid;
    if (currentOwnerUid == null || currentOwnerUid.isEmpty) return;

    _isLoading = true;
    notifyListeners();
    try {
      await service.leaveSharedPlan(
        userId: userId,
        userEmail: userEmail,
        ownerUid: currentOwnerUid,
      );
      _resetLocalState();
    } catch (e) {
      debugPrint('Error leaving shared plan: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String> regenerateInviteCode({
    required String ownerUid,
    required SubscriptionService service,
  }) async {
    final newCode = await service.regenerateInviteCode(
      ownerUid: ownerUid,
      oldCode: inviteCode,
      planId: _subscriptionPlanId,
      tier: _subscriptionTier ?? 'annual',
      maxSeats: _maxSeats,
      organizationName: organizationName,
      expiresAt: _subscriptionExpiresAt,
    );
    _inviteCode = newCode;
    notifyListeners();
    return newCode;
  }

  Future<void> backfillMemberUid({
    required String ownerUid,
    required String email,
    required String memberUid,
    String? displayName,
    required SubscriptionService service,
  }) async {
    final updated = await service.backfillMemberUid(
      ownerUid: ownerUid,
      email: email,
      memberUid: memberUid,
      displayName: displayName,
    );
    _members = updated;
    notifyListeners();
  }

  Future<String> redeemInviteCode({
    required String userId,
    required String? userEmail,
    String? userDisplayName,
    required String rawCode,
    required SubscriptionService service,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      final joinedName = await service.redeemInviteCode(
        userId: userId,
        userEmail: userEmail,
        userDisplayName: userDisplayName,
        rawCode: rawCode,
      );
      // Hidratar inmediatamente el estado local antes de devolver para que
      // la pantalla que canjeó el QR pueda activar el espacio de trabajo al instante.
      try {
        final doc = await FirebaseFirestore.instance
            .collection(AppConstants.usersCollection)
            .doc(userId)
            .get();
        if (doc.exists && doc.data() != null) {
          final data = doc.data()!;
          _isPremium = data[AppConstants.isPremiumField] as bool? ?? true;
          _subscriptionTier =
              data[AppConstants.subscriptionTierField] as String? ?? 'annual';
          _subscriptionPlanId =
              data[AppConstants.subscriptionPlanIdField] as String? ??
                  'pro_family';
          _maxSeats =
              (data[AppConstants.subscriptionMaxSeatsField] as num?)?.toInt() ??
                  5;
          _organizationName =
              data[AppConstants.subscriptionOrganizationNameField] as String?;
          _ownerUid = data[AppConstants.subscriptionOwnerUidField] as String?;
          final expiresStr =
              data[AppConstants.subscriptionExpiresAtField] as String?;
          _subscriptionExpiresAt =
              (expiresStr != null && expiresStr.isNotEmpty)
                  ? DateTime.tryParse(expiresStr)
                  : null;
        }
      } catch (e) {
        debugPrint('Aviso hidratando suscripción tras canjear QR: $e');
      }
      return joinedName;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Cancels plan
  Future<void> cancelSubscription({
    required String userId,
    required SubscriptionService service,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      await service.cancelSubscription(userId);
      _resetLocalState();
    } catch (e) {
      debugPrint('Error cancelling subscription: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subscriptionStream?.cancel();
    super.dispose();
  }
}
