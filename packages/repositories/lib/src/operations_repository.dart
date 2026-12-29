import 'package:models/models.dart';
import 'package:supabase/supabase.dart';

import 'booking_repository.dart';
import 'customer_repository.dart';
import 'order_repository.dart';
import 'remote.dart';

/// Bookings, orders and customers as the panel handles them. Every rule is
/// checked by the server.
class OperationsRepository {
  const OperationsRepository(this._client, this._cache);

  static const pageSize = 30;
  static const _bookingColumns = '${BookingRepository.columns}, profiles(*)';

  final SupabaseClient _client;
  final OfflineCache _cache;

  // Bookings ------------------------------------------------------------------

  /// Those that start in the period, earliest first.
  Future<List<Booking>> bookings(DateTime from, DateTime to) async => [
    for (final row in await _cache.read(
      'panel.bookings.${from.toIso8601String()}.${to.difference(from).inDays}',
      () => _client
          .from('bookings')
          .select(_bookingColumns)
          .gte('starts_at', from.toUtc().toIso8601String())
          .lt('starts_at', to.toUtc().toIso8601String())
          .order('starts_at', ascending: true)
          .limit(1000),
      personal: true,
    ))
      Booking.fromJson(row),
  ];

  Future<List<Booking>> waitingBookings() async => [
    for (final row in await _cache.read(
      'panel.bookings.waiting',
      () => _client
          .from('bookings')
          .select(_bookingColumns)
          .eq('status', BookingStatus.pending.wireValue)
          .order('starts_at', ascending: true)
          .limit(100),
      personal: true,
    ))
      Booking.fromJson(row),
  ];

  Future<Booking?> booking(String id) async {
    final rows = await _cache.read(
      'panel.booking.$id',
      () => _client
          .from('bookings')
          .select(_bookingColumns)
          .eq('id', id)
          .order(
            'created_at',
            ascending: true,
            referencedTable: 'booking_status_history',
          ),
      personal: true,
    );
    return rows.isEmpty ? null : Booking.fromJson(rows.single);
  }

  Future<List<Booking>> bookingsOf(String profileId) => guard(() async {
    final rows = await _client
        .from('bookings')
        .select(_bookingColumns)
        .eq('profile_id', profileId)
        .order('starts_at')
        .limit(100);
    return rows.map(Booking.fromJson).toList();
  });

  Future<void> setBookingStatus(
    String id,
    BookingStatus status, {
    String? note,
  }) => guard(
    () => _client.rpc<void>(
      'set_booking_status',
      params: {
        'p_booking_id': id,
        'p_status': status.wireValue,
        'p_note': note,
      },
    ),
  );

  /// [amounts] is what was paid, by the booked service's id.
  Future<void> completeBooking({
    required String requestId,
    required String id,
    required Map<String, int> amounts,
    required bool useReward,
    required bool ignoreReward,
  }) => guard(
    () => _client.rpc<void>(
      'complete_booking',
      params: {
        'p_request_id': requestId,
        'p_booking_id': id,
        'p_amounts': amounts,
        'p_use_reward': useReward,
        'p_ignore_reward': ignoreReward,
      },
    ),
  );

  Future<void> proposeExtra({
    required String bookingId,
    required String name,
    required int price,
    String? note,
  }) => guard(
    () => _client.rpc<void>(
      'propose_extra',
      params: {
        'p_booking_id': bookingId,
        'p_name': name,
        'p_price': price,
        'p_note': note,
      },
    ),
  );

  Future<void> withdrawExtra(String id) =>
      guard(() => _client.rpc<void>('withdraw_extra', params: {'p_id': id}));

  // Reviews -------------------------------------------------------------------

  Future<List<Review>> reviews({int page = 0}) async => [
    for (final row in await _cache.read(
      'panel.reviews.$page',
      () => _client
          .from('reviews')
          .select('*, profiles(*)')
          .order('created_at')
          .range(page * pageSize, (page + 1) * pageSize - 1),
      personal: true,
    ))
      Review.fromJson(row),
  ];

  Future<Review?> reviewOf({String? bookingId, String? orderId}) =>
      guard(() async {
        final row = await _client
            .from('reviews')
            .select()
            .eq(
              bookingId == null ? 'order_id' : 'booking_id',
              bookingId ?? orderId!,
            )
            .maybeSingle();
        return row == null ? null : Review.fromJson(row);
      });

  // Orders --------------------------------------------------------------------

  /// Newest first, in [statuses] only unless empty.
  Future<List<Order>> orders(
    List<OrderStatus> statuses, {
    int page = 0,
  }) async => [
    for (final row in await _cache.read(
      'panel.orders.${statuses.map((s) => s.wireValue).join('-')}.$page',
      () {
        var query = _client.from('orders').select(OrderRepository.columns);
        if (statuses.isNotEmpty) {
          query = query.inFilter('status', [
            for (final status in statuses) status.wireValue,
          ]);
        }
        return query
            .order('created_at')
            .range(page * pageSize, (page + 1) * pageSize - 1);
      },
      personal: true,
    ))
      Order.fromJson(row),
  ];

  Future<Order?> order(String id) async {
    final rows = await _cache.read(
      'panel.order.$id',
      () => _client
          .from('orders')
          .select(OrderRepository.columns)
          .eq('id', id)
          .order(
            'created_at',
            ascending: true,
            referencedTable: 'order_status_history',
          ),
      personal: true,
    );
    return rows.isEmpty ? null : Order.fromJson(rows.single);
  }

  Future<List<Order>> ordersOf(String profileId) => guard(() async {
    final rows = await _client
        .from('orders')
        .select(OrderRepository.columns)
        .eq('profile_id', profileId)
        .order('created_at')
        .limit(100);
    return rows.map(Order.fromJson).toList();
  });

  /// Fails with `insufficient_stock`, naming the products, when confirming more
  /// than there is.
  Future<void> setOrderStatus(
    String id,
    OrderStatus status, {
    String? reason,
  }) => guard(
    () => _client.rpc<void>(
      'set_order_status',
      params: {
        'p_order_id': id,
        'p_status': status.wireValue,
        'p_reason': reason,
      },
    ),
  );

  Future<void> setDeliveryFee(String orderId, int fee) => guard(
    () => _client.rpc<void>(
      'set_order_delivery_fee',
      params: {'p_order_id': orderId, 'p_fee': fee},
    ),
  );

  // Customers -----------------------------------------------------------------

  Future<List<Profile>> customers({
    String text = '',
    int page = 0,
  }) => guard(() async {
    var query = _client
        .from('profiles')
        .select()
        .isFilter('merged_into', null)
        .isFilter('deleted_at', null);
    final wanted = text.trim();
    if (wanted.isNotEmpty) {
      // Stored as +9647…, typed as 07….
      final digits = wanted
          .replaceAll(RegExp(r'\D'), '')
          .replaceFirst(RegExp('^(00964|964|0)'), '');
      query = digits.length >= 3
          ? query.like('phone', '%$digits%')
          : query.ilike(
              'full_name',
              '%${wanted.replaceAllMapped(RegExp(r'[\\%_]'), (m) => '\\${m[0]}')}%',
            );
    }
    final rows = await query
        .order('created_at')
        .range(page * pageSize, (page + 1) * pageSize - 1);
    return rows.map(Profile.fromJson).toList();
  });

  Future<Profile?> customer(String id) => guard(() async {
    final row = await _client
        .from('profiles')
        .select()
        .eq('id', id)
        .isFilter('deleted_at', null)
        .maybeSingle();
    return row == null ? null : Profile.fromJson(row);
  });

  Future<List<Vehicle>> vehiclesOf(String profileId) => guard(() async {
    final rows = await _client
        .from('vehicles')
        .select(CustomerRepository.vehicleColumns)
        .eq('profile_id', profileId)
        .isFilter('deleted_at', null)
        .order('created_at', ascending: true);
    return rows.map(Vehicle.fromJson).toList();
  });

  Future<void> addVehicle(String profileId, VehicleDraft draft) => guard(
    () => _client.from('vehicles').insert({
      'profile_id': profileId,
      ...draft.toJson(),
    }),
  );

  /// Newest first, with those later corrected.
  Future<List<ServiceRecord>> recordsOf(String profileId) => guard(() async {
    final rows = await _client
        .from('service_records')
        .select('*, vehicles(${CustomerRepository.vehicleColumns})')
        .eq('profile_id', profileId)
        .order('performed_at')
        .limit(200);
    return rows.map(ServiceRecord.fromJson).toList();
  });

  Future<LoyaltyStatus> loyaltyOf(String profileId) => guard(
    () async => LoyaltyStatus.fromJson(
      await CustomerRepository.fetchLoyalty(_client, profileId),
    ),
  );

  /// Fails with `account_exists` when the phone has an account, unless
  /// [allowExisting].
  Future<String> createCustomer({
    required String name,
    required String phone,
    bool allowExisting = false,
  }) => guard(
    () => _client.rpc<String>(
      'create_walk_in_customer',
      params: {
        'p_full_name': name,
        'p_phone': phone,
        'p_allow_existing_account': allowExisting,
      },
    ),
  );

  /// Work done without a booking. Fails with `reward_available` when the
  /// customer has a free oil change, unless it is used or ignored.
  Future<void> recordVisit({
    required String requestId,
    required String profileId,
    required String serviceId,
    required int amountPaid,
    String? vehicleId,
    required bool useReward,
    required bool ignoreReward,
  }) => guard(
    () => _client.rpc<void>(
      'record_visit',
      params: {
        'p_request_id': requestId,
        'p_profile_id': profileId,
        'p_service_id': serviceId,
        'p_amount_paid': amountPaid,
        'p_vehicle_id': vehicleId,
        'p_use_reward': useReward,
        'p_ignore_reward': ignoreReward,
      },
    ),
  );

  Future<void> voidRecord(String id, String reason) => guard(
    () => _client.rpc<void>(
      'void_service_record',
      params: {'p_record_id': id, 'p_reason': reason},
    ),
  );

  Future<IssuedCode> invite(String profileId) => guard(
    () async => IssuedCode.fromJson(
      await _client.rpc<Json>(
        'create_invitation',
        params: {'p_profile_id': profileId},
      ),
    ),
  );

  Future<void> setBlocked(String profileId, {required bool blocked}) => guard(
    () => _client.rpc<void>(
      'set_customer_blocked',
      params: {'p_profile_id': profileId, 'p_blocked': blocked},
    ),
  );

  Future<void> deleteCustomer(String profileId, String reason) => guard(
    () => _client.rpc<void>(
      'delete_customer',
      params: {'p_profile_id': profileId, 'p_reason': reason},
    ),
  );

  // Password help -------------------------------------------------------------

  /// Those still open, oldest first.
  Future<List<ResetRequest>> resetRequests() => guard(() async {
    final rows = await _client
        .from('password_reset_requests')
        .select('id, phone, status, expires_at, created_at')
        .inFilter('status', ['pending', 'issued'])
        .order('created_at', ascending: true);
    return rows.map(ResetRequest.fromJson).toList();
  });

  Future<IssuedCode> issueReset(String requestId) => guard(
    () async => IssuedCode.fromJson(
      await _client.rpc<Json>(
        'issue_password_reset',
        params: {'p_request_id': requestId},
      ),
    ),
  );

  Future<void> rejectReset(String requestId) => guard(
    () => _client.rpc<void>(
      'reject_password_reset',
      params: {'p_request_id': requestId},
    ),
  );

  // Notifications -------------------------------------------------------------

  /// Newest first.
  Future<List<SentNotification>> sentNotifications({int page = 0}) =>
      guard(() async {
        final rows = await _client
            .from('notifications')
            .select(
              '*, profiles(*), notification_logs(attempt, status, error_code)',
            )
            .eq('for_staff', false)
            .order('created_at')
            .order('id')
            .order('attempt', referencedTable: 'notification_logs')
            .range(page * pageSize, (page + 1) * pageSize - 1);
        return rows.map(SentNotification.fromJson).toList();
      });

  /// What the centre wrote and sent, newest first.
  Future<List<Broadcast>> broadcasts() => guard(() async {
    final rows = await _client.rpc<List<dynamic>>('list_broadcasts');
    return [
      for (final row in rows) Broadcast.fromJson(row as Map<String, dynamic>),
    ];
  });

  Future<BroadcastPreview> previewBroadcast(
    BroadcastKind kind,
    Audience audience,
  ) => guard(
    () async => BroadcastPreview.fromJson(
      await _client.rpc<Map<String, dynamic>>(
        'preview_broadcast',
        params: {'p_kind': kind.name, 'p_audience': audience.toJson()},
      ),
    ),
  );

  /// Returns how many customers were told. [entityId] is the offer, product or
  /// service it opens; a greeting has none.
  Future<int> sendBroadcast({
    required String requestId,
    required BroadcastKind kind,
    required String title,
    required String body,
    required Audience audience,
    String? entityId,
  }) => guard(
    () => _client.rpc<int>(
      'send_broadcast',
      params: {
        'p_request_id': requestId,
        'p_kind': kind.name,
        'p_title': title,
        'p_body': body,
        'p_audience': audience.toJson(),
        'p_entity_id': entityId,
      },
    ),
  );

  Future<void> resendNotification(String id) => guard(
    () => _client.rpc<void>(
      'resend_notification',
      params: {'p_notification_id': id},
    ),
  );
}
