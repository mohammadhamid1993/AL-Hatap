import 'package:models/models.dart';
import 'package:supabase/supabase.dart';

import 'remote.dart';

class OrderRepository {
  const OrderRepository(this._client, this._cache);

  static const columns =
      '*, order_items(*, products(product_images(storage_path, sort_order))), '
      'order_delivery_details(*, governorates(*)), '
      'order_status_history(*)';

  final SupabaseClient _client;
  final OfflineCache _cache;

  Future<List<Governorate>> governorates() async => [
    for (final row in await _cache.read(
      'governorates',
      () => _client
          .from('governorates')
          .select()
          .eq('is_enabled', true)
          .order('sort_order', ascending: true),
    ))
      Governorate.fromJson(row),
  ];

  Future<bool> deliveryEnabled() async {
    final rows = await _cache.read(
      'delivery_settings',
      () => _client.from('delivery_settings').select(),
    );
    return DeliverySettings.fromJson(rows.single).isEnabled;
  }

  /// The server's own prices for this cart.
  Future<Quote> quote(
    List<CartLine> lines,
    FulfillmentMethod method, {
    String? governorateId,
    String? coupon,
  }) => guard(
    () async => Quote.fromJson(
      await _client.rpc<Json>(
        'quote_order',
        params: {
          'p_items': _items(lines),
          'p_fulfillment': method.wireValue,
          'p_governorate_id': governorateId,
          'p_coupon': coupon,
        },
      ),
    ),
  );

  /// Returns the new order's id. Fails with `price_changed` unless the total
  /// is still [expectedTotal]. Sending the same [requestId] again returns the
  /// same order.
  Future<String> create({
    required String requestId,
    required List<CartLine> lines,
    required FulfillmentMethod method,
    required int expectedTotal,
    DeliveryAddress? address,
    String? note,
    String? coupon,
  }) => guard(() async {
    final result = await _client.rpc<Json>(
      'create_order',
      params: {
        'p_request_id': requestId,
        'p_items': _items(lines),
        'p_fulfillment': method.wireValue,
        'p_expected_total': expectedTotal,
        'p_delivery': address?.toJson(),
        'p_note': note,
        'p_coupon': coupon,
      },
    );
    return result['id'] as String;
  });

  Future<List<Order>> mine(String profileId) async => [
    for (final row in await _cache.read(
      'orders',
      () => _client
          .from('orders')
          .select(columns)
          .eq('profile_id', profileId)
          .order('created_at')
          .order(
            'created_at',
            ascending: true,
            referencedTable: 'order_status_history',
          )
          .limit(100),
      personal: true,
    ))
      Order.fromJson(row),
  ];

  Future<void> cancel(String id) => guard(
    () => _client.rpc<void>('cancel_order', params: {'p_order_id': id}),
  );

  static List<Json> _items(List<CartLine> lines) => [
    for (final line in lines) line.toJson(),
  ];
}
