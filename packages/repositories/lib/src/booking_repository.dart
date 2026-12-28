import 'package:models/models.dart';
import 'package:supabase/supabase.dart';

import 'customer_repository.dart';
import 'remote.dart';

class BookingRepository {
  const BookingRepository(this._client, this._cache);

  static const columns =
      '*, vehicles(${CustomerRepository.vehicleColumns}), '
      'booking_services(*, services(service_images(storage_path, sort_order))), '
      'booking_status_history(*), booking_extras(*)';

  final SupabaseClient _client;
  final OfflineCache _cache;

  Future<BookingSettings> settings() async {
    final rows = await _cache.read(
      'booking_settings',
      () => _client.from('booking_settings').select(),
    );
    return BookingSettings.fromJson(rows.single);
  }

  Future<List<BusinessHours>> businessHours() async => [
    for (final row in await _cache.read(
      'business_hours',
      () => _client
          .from('business_hours')
          .select()
          .order('weekday', ascending: true)
          .order('opens_at', ascending: true),
    ))
      BusinessHours.fromJson(row),
  ];

  /// Times that are free right now. [day] is a calendar day in Baghdad.
  Future<List<DateTime>> availableSlots(
    DateTime day,
    List<String> serviceIds,
  ) => _times('get_available_slots', {
    'p_date': day.toIso8601String().substring(0, 10),
    'p_service_ids': serviceIds,
  });

  /// Returns the new booking's id. Sending the same [requestId] again returns
  /// the same booking.
  Future<String> create({
    required String requestId,
    required String vehicleId,
    required List<String> serviceIds,
    required DateTime startsAt,
    required bool useReward,
    String? note,
  }) => guard(() async {
    final result = await _client.rpc<Json>(
      'create_booking',
      params: {
        'p_request_id': requestId,
        'p_vehicle_id': vehicleId,
        'p_service_ids': serviceIds,
        'p_starts_at': startsAt.toUtc().toIso8601String(),
        'p_use_reward': useReward,
        'p_note': note,
      },
    );
    return result['id'] as String;
  });

  Future<List<Booking>> mine(String profileId) async => [
    for (final row in await _cache.read(
      'bookings',
      () => _client
          .from('bookings')
          .select(columns)
          .eq('profile_id', profileId)
          .order('starts_at')
          .order(
            'created_at',
            ascending: true,
            referencedTable: 'booking_status_history',
          )
          .limit(100),
      personal: true,
    ))
      Booking.fromJson(row),
  ];

  /// The nearest free times for this work, soonest first.
  Future<List<DateTime>> nextSlots(List<String> serviceIds, {int limit = 3}) =>
      _times('get_next_slots', {'p_service_ids': serviceIds, 'p_limit': limit});

  /// Where a booking can be moved to on [day], a calendar day in Baghdad.
  Future<List<DateTime>> rescheduleSlots(String id, DateTime day) => _times(
    'get_reschedule_slots',
    {'p_booking_id': id, 'p_date': day.toIso8601String().substring(0, 10)},
  );

  Future<void> reschedule(String id, DateTime startsAt) => guard(
    () => _client.rpc<void>(
      'reschedule_booking',
      params: {
        'p_booking_id': id,
        'p_starts_at': startsAt.toUtc().toIso8601String(),
      },
    ),
  );

  Future<void> answerExtra(String id, {required bool accept}) => guard(
    () => _client.rpc<void>(
      'answer_extra',
      params: {'p_id': id, 'p_accept': accept},
    ),
  );

  Future<List<DateTime>> _times(String function, Json params) => guard(
    () async {
      final slots = await _client.rpc<List<dynamic>>(function, params: params);
      return [for (final slot in slots) DateTime.parse(slot as String).toUtc()];
    },
  );

  Future<void> cancel(String id) => guard(
    () => _client.rpc<void>('cancel_booking', params: {'p_booking_id': id}),
  );
}
