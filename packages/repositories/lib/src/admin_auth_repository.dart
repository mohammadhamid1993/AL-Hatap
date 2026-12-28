import 'package:core/core.dart';
import 'package:models/models.dart';
import 'package:supabase/supabase.dart';

import 'remote.dart';

/// Where someone who signed in to the panel stands.
enum AdminAccess {
  /// Not an administrator.
  denied,

  /// Must link an authenticator app first.
  needsEnrolment,

  /// Must enter the authenticator app's code.
  needsCode,
  granted,
}

/// A new authenticator link, shown once.
class Enrolment {
  const Enrolment({
    required this.factorId,
    required this.uri,
    required this.secret,
  });

  final String factorId;

  /// What the QR code holds.
  final String uri;

  /// For typing by hand instead of scanning.
  final String secret;
}

/// What the signed-in person may do in the panel. Only for what to show: the
/// server checks every request.
class StaffRights {
  const StaffRights({
    required this.profileId,
    required this.isOwner,
    this.areas = const {},
  });

  final String? profileId;
  final bool isOwner;
  final Set<StaffArea> areas;

  bool can(StaffArea area) => isOwner || areas.contains(area);
}

class AdminAuthRepository {
  const AdminAuthRepository(this._client, this._cache);

  final SupabaseClient _client;
  final OfflineCache _cache;

  /// The server checks both facts again on every request. Without a connection,
  /// a session that already passed the second factor may see its saved data.
  Future<AdminAccess> access() async {
    try {
      return await _access();
    } on NetworkFailure {
      final level = _client.auth.mfa.getAuthenticatorAssuranceLevel();
      if (level.currentLevel == AuthenticatorAssuranceLevels.aal2) {
        return AdminAccess.granted;
      }
      rethrow;
    }
  }

  Future<AdminAccess> _access() => guard(() async {
    final status = await _client.rpc<Json>('my_admin_status');
    if (status['is_admin'] != true) return AdminAccess.denied;
    if (status['second_factor_passed'] == true) return AdminAccess.granted;
    final factors = await _client.auth.mfa.listFactors();
    return factors.totp.isEmpty
        ? AdminAccess.needsEnrolment
        : AdminAccess.needsCode;
  });

  Future<StaffRights> rights() async {
    final rows = await _cache.read(
      'panel.rights',
      () async => [await _client.rpc<Json>('my_admin_status')],
      personal: true,
    );
    final status = rows.single;
    final areas = StaffArea.values.asNameMap();
    return StaffRights(
      profileId: status['profile_id'] as String?,
      isOwner: status['is_owner'] == true,
      areas: {
        for (final name in status['permissions'] as List? ?? const [])
          ?areas[name],
      },
    );
  }

  Future<List<StaffMember>> staff() => guard(() async {
    final rows = await _client.rpc<List<dynamic>>('list_staff');
    return rows.cast<Json>().map(StaffMember.fromJson).toList();
  });

  /// Fails with `no_account_with_phone` until that person signs up in the
  /// customer app.
  Future<void> saveStaff({
    required String phone,
    required Set<StaffArea> areas,
    required bool isActive,
  }) => guard(
    () => _client.rpc<void>(
      'save_staff',
      params: {
        'p_phone': phone,
        'p_permissions': [for (final area in areas) area.name],
        'p_is_active': isActive,
      },
    ),
  );

  Future<void> removeStaff(String userId) => guard(
    () => _client.rpc<void>('remove_staff', params: {'p_user_id': userId}),
  );

  Future<List<AccountSession>> sessions() => guard(() async {
    final rows = await _client.rpc<List<dynamic>>('my_sessions');
    return rows.cast<Json>().map(AccountSession.fromJson).toList();
  });

  /// Ends one session, or all but this one.
  Future<void> endSessions([String? id]) =>
      guard(() => _client.rpc<void>('end_my_sessions', params: {'p_id': id}));

  /// What happened that the centre should know of, newest first.
  Future<List<AppNotification>> alerts(String profileId) => guard(() async {
    final rows = await _client
        .from('notifications')
        .select()
        .eq('profile_id', profileId)
        .eq('for_staff', true)
        .order('created_at')
        .limit(100);
    return rows.map(AppNotification.fromJson).toList();
  });

  Future<void> markAlertsRead(String profileId) => guard(
    () => _client
        .from('notifications')
        .update({'read_at': DateTime.now().toUtc().toIso8601String()})
        .eq('profile_id', profileId)
        .eq('for_staff', true)
        .isFilter('read_at', null),
  );

  Future<Enrolment> enrol() => guard(() async {
    // Links that were started and never finished.
    final factors = await _client.auth.mfa.listFactors();
    for (final factor in factors.all) {
      if (factor.status == FactorStatus.unverified) {
        await _client.auth.mfa.unenroll(factor.id);
      }
    }
    final result = await _client.auth.mfa.enroll(
      issuer: 'AL-HATAP',
      friendlyName: 'AL-HATAP ${DateTime.now().toUtc().toIso8601String()}',
    );
    return Enrolment(
      factorId: result.id,
      uri: result.totp!.uri,
      secret: result.totp!.secret,
    );
  });

  /// Without [factorId], checks the code against the linked app.
  Future<void> verify(String code, {String? factorId}) => guard(() async {
    final id = factorId ?? (await _client.auth.mfa.listFactors()).totp.first.id;
    await _client.auth.mfa.challengeAndVerify(factorId: id, code: code.trim());
  });
}
