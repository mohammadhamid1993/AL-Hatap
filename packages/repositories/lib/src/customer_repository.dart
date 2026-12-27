import 'package:models/models.dart';
import 'package:supabase/supabase.dart';

import 'remote.dart';

/// The signed-in customer's profile, cars, loyalty and notifications.
class CustomerRepository {
  const CustomerRepository(this._client, this._cache);

  static const vehicleColumns = '*, vehicle_makes(*), vehicle_models(*)';

  final SupabaseClient _client;
  final OfflineCache _cache;

  Future<Profile> profile() async {
    final rows = await _cache.read(
      'profile',
      () => _client
          .from('profiles')
          .select()
          .eq('user_id', _client.auth.currentUser?.id ?? ''),
      personal: true,
    );
    return Profile.fromJson(rows.single);
  }

  Future<void> updateProfile({String? fullName, bool? marketingOptIn}) => guard(
    () => _client
        .from('profiles')
        .update({
          'full_name': ?fullName?.trim(),
          'marketing_opt_in': ?marketingOptIn,
        })
        .eq('user_id', _client.auth.currentUser!.id),
  );

  Future<List<Vehicle>> vehicles(String profileId) async => [
    for (final row in await _cache.read(
      'vehicles',
      () => _client
          .from('vehicles')
          .select(vehicleColumns)
          .eq('profile_id', profileId)
          .isFilter('deleted_at', null)
          .order('created_at', ascending: true),
      personal: true,
    ))
      Vehicle.fromJson(row),
  ];

  Future<void> addVehicle(VehicleDraft draft) =>
      guard(() => _client.from('vehicles').insert(draft.toJson()));

  Future<void> updateVehicle(String id, VehicleDraft draft) =>
      guard(() => _client.from('vehicles').update(draft.toJson()).eq('id', id));

  Future<void> deleteVehicle(String id) => guard(
    () => _client.rpc<void>('delete_vehicle', params: {'p_vehicle_id': id}),
  );

  /// Newest first; only one car's when [vehicleId] is given.
  Future<List<ServiceRecord>> serviceRecords(
    String profileId, {
    String? vehicleId,
  }) async => [
    for (final row in await _cache.read('service_records.$vehicleId', () {
      var query = _client
          .from('service_records')
          .select('*, vehicles($vehicleColumns)')
          .eq('profile_id', profileId)
          .isFilter('voided_at', null);
      if (vehicleId != null) query = query.eq('vehicle_id', vehicleId);
      return query.order('performed_at').limit(200);
    }, personal: true))
      ServiceRecord.fromJson(row),
  ];

  Future<LoyaltyStatus> loyalty(String profileId) async {
    final rows = await _cache.read(
      'loyalty',
      () async => [await fetchLoyalty(_client, profileId)],
      personal: true,
    );
    return LoyaltyStatus.fromJson(rows.single);
  }

  static Future<Json> fetchLoyalty(
    SupabaseClient client,
    String profileId,
  ) async {
    final (account, rewards, settings) = await (
      client
          .from('loyalty_accounts')
          .select()
          .eq('profile_id', profileId)
          .single(),
      client
          .from('loyalty_rewards')
          .select()
          .eq('profile_id', profileId)
          .neq('status', 'voided')
          .order('earned_at'),
      client.from('app_settings').select().single(),
    ).wait;
    return {
      'punches': account['punches'],
      'target': settings['loyalty_required_count'],
      'rewards': rewards,
    };
  }

  /// Null on success, otherwise the reason's code.
  Future<String?> redeemInvitation(String code) => guard(() async {
    final result = await _client.rpc<Json>(
      'redeem_invitation',
      params: {'p_code': code},
    );
    return result['ok'] == true ? null : result['error'] as String;
  });

  Future<List<AppNotification>> notifications(String profileId) async => [
    for (final row in await _cache.read(
      'notifications',
      () => _client
          .from('notifications')
          .select()
          .eq('profile_id', profileId)
          .order('created_at')
          .limit(100),
      personal: true,
    ))
      AppNotification.fromJson(row),
  ];

  Future<void> markNotificationsRead(String profileId) => guard(
    () => _client
        .from('notifications')
        .update({'read_at': DateTime.now().toUtc().toIso8601String()})
        .eq('profile_id', profileId)
        .isFilter('read_at', null),
  );
}
