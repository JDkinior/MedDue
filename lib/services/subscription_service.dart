// lib/services/subscription_service.dart
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:meditime/core/constants.dart';
import 'package:meditime/models/subscription_plan.dart';

/// Service responsible for managing user subscriptions, tiers, multi-user seats,
/// QR invite codes, email invitations, and expiration.
class SubscriptionService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const String _codeChars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// Generates a readable, cryptographically random invite code: `MD-XXXX-XXXX`.
  static String generateInviteCode() {
    final random = Random.secure();
    String chunk(int len) => List.generate(
          len,
          (_) => _codeChars[random.nextInt(_codeChars.length)],
        ).join();
    return 'MD-${chunk(4)}-${chunk(4)}';
  }

  /// Builds the shareable HTTPS invite link for an invite code.
  static String buildInviteLink(String code) =>
      'https://meddue.app/invite/${code.trim().toUpperCase()}';

  /// Normalizes raw codes, `meddue://invite/MD-XXXX-XXXX`, or
  /// `https://meddue.app/invite/MD-XXXX-XXXX` payloads.
  static String normalizeInviteCode(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';

    final lower = trimmed.toLowerCase();
    if (lower.startsWith('http://') ||
        lower.startsWith('https://') ||
        lower.startsWith('meddue://')) {
      final parsed = Uri.tryParse(trimmed);
      if (parsed != null) {
        final nonEmptySegments =
            parsed.pathSegments.where((s) => s.trim().isNotEmpty).toList();
        if (nonEmptySegments.isNotEmpty) {
          return nonEmptySegments.last.trim().toUpperCase();
        }
      }
      final withoutQuery = trimmed.split('?').first.split('#').first;
      final parts = withoutQuery.split('/').where((p) => p.isNotEmpty).toList();
      if (parts.isNotEmpty) {
        return parts.last.trim().toUpperCase();
      }
    }

    return trimmed.toUpperCase();
  }

  /// Stream to listen to real-time changes in user's subscription.
  Stream<DocumentSnapshot<Map<String, dynamic>>> getSubscriptionStream(String userId) {
    return _db.collection(AppConstants.usersCollection).doc(userId).snapshots();
  }

  /// Updates the user's subscription status in Firestore.
  Future<void> updateSubscription({
    required String userId,
    required bool isPremium,
    String? tier, // 'monthly', 'annual', or 'free'
    DateTime? expiresAt,
    String? planId,
    int? maxSeats,
    String? organizationName,
    String? inviteCode,
    List<SubscriptionMember>? members,
    String? ownerUid,
    bool clearSharedFields = false,
  }) async {
    try {
      final Map<String, dynamic> updateData = {
        AppConstants.isPremiumField: isPremium,
        AppConstants.subscriptionTierField: tier,
        AppConstants.subscriptionExpiresAtField: expiresAt?.toIso8601String(),
      };

      if (planId != null) {
        updateData[AppConstants.subscriptionPlanIdField] = planId;
      }
      if (maxSeats != null) {
        updateData[AppConstants.subscriptionMaxSeatsField] = maxSeats;
      }
      if (organizationName != null) {
        updateData[AppConstants.subscriptionOrganizationNameField] = organizationName;
      }
      // Desactivar invitaciones anteriores si existían y el nuevo plan no usa o regenera código
    try {
      final oldInvites = await _db
          .collection(AppConstants.subscriptionInvitesCollection)
          .where('ownerUid', isEqualTo: userId)
          .get();
      for (final doc in oldInvites.docs) {
        await doc.reference.update({'active': false});
      }
    } catch (_) {}

    if (inviteCode != null) {
        updateData[AppConstants.subscriptionInviteCodeField] = inviteCode;
      }
      if (members != null) {
        updateData[AppConstants.subscriptionMembersField] =
            members.map((m) => m.toMap()).toList();
      }
      if (ownerUid != null) {
        updateData[AppConstants.subscriptionOwnerUidField] = ownerUid;
      }
      if (clearSharedFields) {
        updateData[AppConstants.subscriptionInviteCodeField] = null;
        updateData[AppConstants.subscriptionOrganizationNameField] = null;
        updateData[AppConstants.subscriptionOwnerUidField] = null;
      }

      await _db
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .set(updateData, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Error updating subscription in Firestore: $e');
      rethrow;
    }
  }

  /// Simulates/purchases a subscription plan for testing or integration.
  /// Returns the generated invite code if [maxSeats] > 1.
  Future<String?> activateSubscription(
    String userId, {
    required String tier,
    String planId = 'pro_personal',
    int maxSeats = 1,
    String? organizationName,
  }) async {
    final now = DateTime.now();
    final expiresAt = tier == 'annual'
        ? DateTime(now.year + 1, now.month, now.day)
        : DateTime(now.year, now.month + 1, now.day);

    final String? cleanOrg =
        (organizationName != null && organizationName.trim().isNotEmpty)
            ? organizationName.trim()
            : null;
    final String? inviteCode = maxSeats > 1 ? generateInviteCode() : null;

    // Preservar miembros existentes al reactivar o cambiar entre planes multiusuario
    List<SubscriptionMember>? membersToSave;
    if (maxSeats > 1) {
      try {
        final existingDoc =
            await _db.collection(AppConstants.usersCollection).doc(userId).get();
        final existingData = existingDoc.data();
        if (existingData != null &&
            existingData.containsKey(AppConstants.subscriptionMembersField)) {
          final rawMembers =
              existingData[AppConstants.subscriptionMembersField] as List<dynamic>?;
          membersToSave = (rawMembers ?? [])
              .whereType<Map>()
              .map((m) =>
                  SubscriptionMember.fromMap(Map<String, dynamic>.from(m)))
              .toList();
        } else {
          membersToSave = const [];
        }
      } catch (e) {
        debugPrint('Aviso leyendo miembros existentes en activateSubscription: $e');
        membersToSave = null;
      }
    }

    await updateSubscription(
      userId: userId,
      isPremium: true,
      tier: tier,
      expiresAt: expiresAt,
      planId: planId,
      maxSeats: maxSeats,
      organizationName: cleanOrg ?? '',
      inviteCode: inviteCode ?? '',
      members: membersToSave,
      ownerUid: '',
    );

    // Desactivar invitaciones anteriores si existían y el nuevo plan no usa o regenera código
    try {
      final oldInvites = await _db
          .collection(AppConstants.subscriptionInvitesCollection)
          .where('ownerUid', isEqualTo: userId)
          .get();
      for (final doc in oldInvites.docs) {
        await doc.reference.update({'active': false});
      }
    } catch (_) {}

    if (inviteCode != null) {
      await _db
          .collection(AppConstants.subscriptionInvitesCollection)
          .doc(inviteCode)
          .set({
        'ownerUid': userId,
        'planId': planId,
        'tier': tier,
        'maxSeats': maxSeats,
        'organizationName': cleanOrg,
        'expiresAt': expiresAt.toIso8601String(),
        'active': true,
        'createdAt': now.toIso8601String(),
      });
    }

    return inviteCode;
  }

  /// Adds an invited member by email to the owner's subscription.
  Future<List<SubscriptionMember>> inviteMemberByEmail({
    required String ownerUid,
    required String email,
    required String role,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (normalizedEmail.isEmpty || !normalizedEmail.contains('@')) {
      throw Exception('Ingresa un correo electrónico válido.');
    }

    final userDocRef = _db.collection(AppConstants.usersCollection).doc(ownerUid);
    final snapshot = await userDocRef.get();
    final data = snapshot.data() ?? <String, dynamic>{};

    final maxSeats = (data[AppConstants.subscriptionMaxSeatsField] as num?)?.toInt() ?? 1;
    final rawMembers = (data[AppConstants.subscriptionMembersField] as List<dynamic>?) ?? [];
    final members = rawMembers
        .whereType<Map>()
        .map((m) => SubscriptionMember.fromMap(Map<String, dynamic>.from(m)))
        .toList();

    if (members.any((m) => m.email == normalizedEmail)) {
      throw Exception('Este correo ya forma parte del plan.');
    }
    if (members.length >= (maxSeats - 1)) {
      throw Exception('Has alcanzado el límite de $maxSeats usuarios de tu plan.');
    }

    final newMember = SubscriptionMember(
      email: normalizedEmail,
      role: role,
      status: 'invited',
      invitedAt: DateTime.now(),
    );
    members.add(newMember);

    await userDocRef.set({
      AppConstants.subscriptionMembersField: members.map((m) => m.toMap()).toList(),
    }, SetOptions(merge: true));

    return members;
  }

  /// Removes a member by email from the owner's subscription.
  Future<List<SubscriptionMember>> removeMember({
    required String ownerUid,
    required String email,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final userDocRef = _db.collection(AppConstants.usersCollection).doc(ownerUid);
    final snapshot = await userDocRef.get();
    final data = snapshot.data() ?? <String, dynamic>{};

    final rawMembers = (data[AppConstants.subscriptionMembersField] as List<dynamic>?) ?? [];
    final members = rawMembers
        .whereType<Map>()
        .map((m) => SubscriptionMember.fromMap(Map<String, dynamic>.from(m)))
        .where((m) => m.email != normalizedEmail)
        .toList();

    await userDocRef.set({
      AppConstants.subscriptionMembersField: members.map((m) => m.toMap()).toList(),
    }, SetOptions(merge: true));

    return members;
  }

  /// Updates the family/organization name on the owner profile and active invite.
  Future<String> updateOrganizationName({
    required String ownerUid,
    required String newName,
    String? activeInviteCode,
  }) async {
    final cleanName = newName.trim();
    await _db.collection(AppConstants.usersCollection).doc(ownerUid).set({
      AppConstants.subscriptionOrganizationNameField: cleanName,
    }, SetOptions(merge: true));

    if (activeInviteCode != null && activeInviteCode.isNotEmpty) {
      try {
        await _db
            .collection(AppConstants.subscriptionInvitesCollection)
            .doc(activeInviteCode)
            .update({'organizationName': cleanName});
      } catch (e) {
        debugPrint('Aviso actualizando nombre en invitación activa: $e');
      }
    }

    return cleanName;
  }

  /// Updates an existing member's display name, role, or missed-dose alert settings.
  Future<List<SubscriptionMember>> updateMember({
    required String ownerUid,
    required String email,
    String? displayName,
    String? role,
    bool? alertOnMissedDose,
    int? missedDoseDelayMinutes,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final userDocRef = _db.collection(AppConstants.usersCollection).doc(ownerUid);
    final snapshot = await userDocRef.get();
    final data = snapshot.data() ?? <String, dynamic>{};

    final rawMembers =
        (data[AppConstants.subscriptionMembersField] as List<dynamic>?) ?? [];
    final members = rawMembers
        .whereType<Map>()
        .map((m) => SubscriptionMember.fromMap(Map<String, dynamic>.from(m)))
        .toList();

    final index = members.indexWhere((m) => m.email == normalizedEmail);
    if (index == -1) {
      throw Exception('No encontramos a ese miembro en el grupo.');
    }

    final current = members[index];
    final shouldClearDisplayName = displayName != null && displayName.trim().isEmpty;
    members[index] = current.copyWith(
      displayName: shouldClearDisplayName ? null : displayName?.trim(),
      clearDisplayName: shouldClearDisplayName,
      role: role ?? current.role,
      alertOnMissedDose: alertOnMissedDose ?? current.alertOnMissedDose,
      missedDoseDelayMinutes:
          missedDoseDelayMinutes ?? current.missedDoseDelayMinutes,
    );

    await userDocRef.set({
      AppConstants.subscriptionMembersField:
          members.map((m) => m.toMap()).toList(),
    }, SetOptions(merge: true));

    return members;
  }

  /// Allows a shared member to leave their current family/group plan.
  /// Attempts to remove the member from the owner's list (best-effort in case
  /// the invite code was already revoked), then resets the member's own plan to free.
  Future<void> leaveSharedPlan({
    required String userId,
    required String? userEmail,
    required String ownerUid,
  }) async {
    final normalizedEmail = (userEmail ?? '').trim().toLowerCase();
    final fallbackKey = 'usuario-$userId'.toLowerCase();

    try {
      final ownerRef = _db.collection(AppConstants.usersCollection).doc(ownerUid);
      final ownerSnap = await ownerRef.get();
      final ownerData = ownerSnap.data() ?? <String, dynamic>{};
      final rawMembers =
          (ownerData[AppConstants.subscriptionMembersField] as List<dynamic>?) ??
              [];
      final filtered = rawMembers
          .whereType<Map>()
          .map((m) => SubscriptionMember.fromMap(Map<String, dynamic>.from(m)))
          .where((m) {
        if (m.uid != null && m.uid == userId) {
          return false;
        }
        final memberEmail = m.email.toLowerCase();
        if (normalizedEmail.isNotEmpty && memberEmail == normalizedEmail) {
          return false;
        }
        if (memberEmail == fallbackKey) {
          return false;
        }
        return true;
      }).toList();

      await ownerRef.update({
        AppConstants.subscriptionMembersField:
            filtered.map((m) => m.toMap()).toList(),
      });
    } catch (e) {
      debugPrint('Aviso saliendo del grupo del titular (best-effort): $e');
    }

    // Limpiar también vínculo de cuidador en el propio documento del miembro
    try {
      final memberRef = _db.collection(AppConstants.usersCollection).doc(userId);
      final memberSnap = await memberRef.get();
      final memberData = memberSnap.data() ?? <String, dynamic>{};
      final Map<String, dynamic> cleanup = {
        'caregivers': FieldValue.arrayRemove([ownerUid]),
      };
      if (memberData['caregiverUid'] == ownerUid) {
        cleanup['caregiverUid'] = null;
      }
      await memberRef.set(cleanup, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Aviso limpiando vínculo de cuidador al salir del grupo: $e');
    }

    await updateSubscription(
      userId: userId,
      isPremium: false,
      tier: 'free',
      expiresAt: null,
      planId: 'pro_personal',
      maxSeats: 1,
      clearSharedFields: true,
    );
  }

  /// Completa el `uid` (y opcionalmente `displayName`) de un miembro existente
  /// que se unió antes de que el QR almacenara el UID.
  Future<List<SubscriptionMember>> backfillMemberUid({
    required String ownerUid,
    required String email,
    required String memberUid,
    String? displayName,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final userDocRef = _db.collection(AppConstants.usersCollection).doc(ownerUid);
    final snapshot = await userDocRef.get();
    final data = snapshot.data() ?? <String, dynamic>{};
    final rawMembers =
        (data[AppConstants.subscriptionMembersField] as List<dynamic>?) ?? [];
    final members = rawMembers
        .whereType<Map>()
        .map((m) => SubscriptionMember.fromMap(Map<String, dynamic>.from(m)))
        .toList();

    final index = members.indexWhere((m) => m.email == normalizedEmail);
    if (index == -1) return members;

    final current = members[index];
    final cleanName = displayName?.trim();
    members[index] = current.copyWith(
      uid: memberUid,
      displayName: (current.displayName == null || current.displayName!.isEmpty) &&
              cleanName != null &&
              cleanName.isNotEmpty
          ? cleanName
          : current.displayName,
    );

    await userDocRef.set({
      AppConstants.subscriptionMembersField:
          members.map((m) => m.toMap()).toList(),
    }, SetOptions(merge: true));

    return members;
  }

  /// Deactivates the previous invite code (if any) and generates a new one.
  Future<String> regenerateInviteCode({
    required String ownerUid,
    required String? oldCode,
    required String planId,
    required String tier,
    required int maxSeats,
    String? organizationName,
    DateTime? expiresAt,
  }) async {
    final newCode = generateInviteCode();
    if (oldCode != null && oldCode.isNotEmpty) {
      try {
        await _db
            .collection(AppConstants.subscriptionInvitesCollection)
            .doc(oldCode)
            .update({'active': false});
      } catch (e) {
        debugPrint('Aviso desactivando código anterior ($oldCode): $e');
      }
    }

    await _db
        .collection(AppConstants.subscriptionInvitesCollection)
        .doc(newCode)
        .set({
      'ownerUid': ownerUid,
      'planId': planId,
      'tier': tier,
      'maxSeats': maxSeats,
      'organizationName': organizationName,
      'expiresAt': expiresAt?.toIso8601String(),
      'active': true,
      'createdAt': DateTime.now().toIso8601String(),
    });

    await _db.collection(AppConstants.usersCollection).doc(ownerUid).set({
      AppConstants.subscriptionInviteCodeField: newCode,
    }, SetOptions(merge: true));

    return newCode;
  }

  /// Redeems an invite code (scanned from QR or entered manually) for [userId].
  /// Returns the display name of the joined organization or plan.
  Future<String> redeemInviteCode({
    required String userId,
    required String? userEmail,
    String? userDisplayName,
    required String rawCode,
  }) async {
    final code = normalizeInviteCode(rawCode);
    if (code.length < 6) {
      throw Exception('Código inválido. Verifica e intenta de nuevo.');
    }

    final inviteRef =
        _db.collection(AppConstants.subscriptionInvitesCollection).doc(code);
    final inviteDoc = await inviteRef.get();
    if (!inviteDoc.exists || inviteDoc.data() == null) {
      throw Exception('No encontramos una invitación activa con ese código.');
    }

    final inviteData = inviteDoc.data()!;
    final isActive = inviteData['active'] as bool? ?? false;
    if (!isActive) {
      throw Exception('Este código de invitación ya fue revocado o renovado.');
    }

    final ownerUid = inviteData['ownerUid'] as String? ?? '';
    if (ownerUid.isEmpty) {
      throw Exception('La invitación no es válida.');
    }
    if (ownerUid == userId) {
      throw Exception('Ya eres el titular de este plan.');
    }

    final expiresStr = inviteData['expiresAt'] as String?;
    final expiresAt = expiresStr != null ? DateTime.tryParse(expiresStr) : null;
    if (expiresAt != null && expiresAt.isBefore(DateTime.now())) {
      throw Exception('El plan asociado a este código ha expirado.');
    }

    final planId = inviteData['planId'] as String? ?? 'pro_family';
    final tier = inviteData['tier'] as String? ?? 'annual';
    final maxSeats = (inviteData['maxSeats'] as num?)?.toInt() ?? 5;
    final orgName = inviteData['organizationName'] as String?;
    final joinedPlan = SubscriptionPlans.byId(planId);

    String? resolvedName =
        (userDisplayName != null && userDisplayName.trim().isNotEmpty)
            ? userDisplayName.trim()
            : null;
    if (resolvedName == null) {
      try {
        final selfDoc =
            await _db.collection(AppConstants.usersCollection).doc(userId).get();
        final selfName = selfDoc.data()?['name'] as String?;
        if (selfName != null && selfName.trim().isNotEmpty) {
          resolvedName = selfName.trim();
        }
      } catch (_) {}
    }

    final ownerRef = _db.collection(AppConstants.usersCollection).doc(ownerUid);
    final ownerSnap = await ownerRef.get();
    final ownerData = ownerSnap.data() ?? <String, dynamic>{};
    final rawMembers =
        (ownerData[AppConstants.subscriptionMembersField] as List<dynamic>?) ?? [];
    final members = rawMembers
        .whereType<Map>()
        .map((m) => SubscriptionMember.fromMap(Map<String, dynamic>.from(m)))
        .toList();

    final normalizedEmail = (userEmail ?? '').trim().toLowerCase();
    final existingIdx = members.indexWhere(
      (m) =>
          (m.uid != null && m.uid == userId) ||
          (normalizedEmail.isNotEmpty && m.email == normalizedEmail),
    );

    if (existingIdx >= 0) {
      final current = members[existingIdx];
      members[existingIdx] = current.copyWith(
        uid: userId,
        status: 'active',
        displayName: (current.displayName != null &&
                current.displayName!.isNotEmpty)
            ? current.displayName
            : resolvedName,
      );
    } else {
      if (members.length >= (maxSeats - 1)) {
        throw Exception('Este plan ya completó todos sus cupos disponibles ($maxSeats).');
      }
      members.add(
        SubscriptionMember(
          uid: userId,
          email: normalizedEmail.isNotEmpty ? normalizedEmail : 'usuario-$userId',
          role: joinedPlan.defaultRoles.first,
          status: 'active',
          invitedAt: DateTime.now(),
          displayName: resolvedName,
          alertOnMissedDose: planId == SubscriptionPlans.proFamily.id,
        ),
      );
    }

    await ownerRef.set({
      AppConstants.subscriptionMembersField: members.map((m) => m.toMap()).toList(),
    }, SetOptions(merge: true));

    await updateSubscription(
      userId: userId,
      isPremium: true,
      tier: tier,
      expiresAt: expiresAt,
      planId: planId,
      maxSeats: maxSeats,
      organizationName: orgName ?? '',
      ownerUid: ownerUid,
      inviteCode: '',
    );

    // Vincular automáticamente al titular como cuidador del miembro que se une
    if (joinedPlan.canUseCaregiverMode) {
      try {
        await _db.collection(AppConstants.usersCollection).doc(userId).set({
          'caregiverUid': ownerUid,
          'caregivers': FieldValue.arrayUnion([ownerUid]),
        }, SetOptions(merge: true));
      } catch (e) {
        debugPrint('Aviso vinculando cuidador automáticamente al canjear QR: $e');
      }
    }

    if (orgName != null && orgName.trim().isNotEmpty) {
      return orgName.trim();
    }
    return joinedPlan.name;
  }

  /// Cancels or resets the subscription to Free tier and deactivates owned invites.
  Future<void> cancelSubscription(String userId) async {
    try {
      final oldInvites = await _db
          .collection(AppConstants.subscriptionInvitesCollection)
          .where('ownerUid', isEqualTo: userId)
          .get();
      for (final doc in oldInvites.docs) {
        await doc.reference.update({'active': false});
      }
    } catch (_) {}
    await updateSubscription(
      userId: userId,
      isPremium: false,
      tier: 'free',
      expiresAt: null,
      planId: 'pro_personal',
      maxSeats: 1,
      clearSharedFields: true,
    );
  }
}
