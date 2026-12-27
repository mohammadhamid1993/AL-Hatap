import 'package:core/core.dart';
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

class AdminAuthRepository {
  const AdminAuthRepository(this._client);

  final SupabaseClient _client;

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
