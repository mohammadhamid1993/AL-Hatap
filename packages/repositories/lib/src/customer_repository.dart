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

  /// The next due first.
  Future<List<OilReminder>> oilReminders(String profileId) async => [
    for (final row in await _cache.read(
      'oil_reminders',
      () => _client
          .from('oil_reminders')
          .select('*, vehicles($vehicleColumns)')
          .eq('profile_id', profileId)
          .order('due_on', ascending: true),
      personal: true,
    ))
      OilReminder.fromJson(row),
  ];

  /// [dueOn] is a calendar day in Baghdad.
  Future<void> setOilReminder(
    String id, {
    required DateTime dueOn,
    required bool isEnabled,
  }) => guard(
    () => _client.rpc<void>(
      'set_oil_reminder',
      params: {
        'p_id': id,
        'p_due_on': dueOn.toIso8601String().substring(0, 10),
        'p_is_enabled': isEnabled,
      },
    ),
  );

  Future<List<Review>> reviews(String profileId) async => [
    for (final row in await _cache.read(
      'reviews',
      () => _client.from('reviews').select().eq('profile_id', profileId),
      personal: true,
    ))
      Review.fromJson(row),
  ];

  /// Of a finished booking or order, one of the two.
  Future<void> submitReview({
    required int rating,
    String? comment,
    String? bookingId,
    String? orderId,
  }) => guard(
    () => _client.rpc<void>(
      'submit_review',
      params: {
        'p_rating': rating,
        'p_comment': comment,
        'p_booking_id': bookingId,
        'p_order_id': orderId,
      },
    ),
  );

  /// Ids of the saved products, newest first.
  Future<List<String>> favorites(String profileId) async => [
    for (final row in await _cache.read(
      'favorites',
      () => _client
          .from('favorites')
          .select('product_id')
          .eq('profile_id', profileId)
          .order('created_at'),
      personal: true,
    ))
      row['product_id'] as String,
  ];

  Future<void> setFavorite(
    String profileId,
    String productId, {
    required bool saved,
  }) => guard(() async {
    if (saved) {
      await _client
          .from('favorites')
          .upsert(
            {'profile_id': profileId, 'product_id': productId},
            ignoreDuplicates: true,
            onConflict: 'profile_id,product_id',
          );
    } else {
      await _client
          .from('favorites')
          .delete()
          .eq('profile_id', profileId)
          .eq('product_id', productId);
    }
  });

  /// Sends this person a notification and returns its id.
  Future<String> sendTestPush() =>
      guard(() => _client.rpc<String>('send_test_push'));

  /// What became of [sendTestPush]. Null while it is on its way.
  Future<({bool sent, String? error})?> testPushResult(String id) =>
      guard(() async {
        final result = await _client.rpc<Json?>(
          'test_push_result',
          params: {'p_id': id},
        );
        return switch (result?['status']) {
          'accepted' || 'delivered' => (sent: true, error: null),
          'failed' => (sent: false, error: result!['error'] as String?),
          _ => null,
        };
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
