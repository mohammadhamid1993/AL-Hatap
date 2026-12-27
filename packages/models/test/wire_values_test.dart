import 'package:models/models.dart';
import 'package:test/test.dart';

void main() {
  // These strings will be stored in the database: changing one is a migration.
  test('wire values are stable', () {
    expect(BookingStatus.values.map((e) => e.wireValue), [
      'pending',
      'confirmed',
      'in_progress',
      'completed',
      'cancelled',
    ]);
    expect(OrderStatus.values.map((e) => e.wireValue), [
      'pending_confirmation',
      'preparing',
      'ready_for_pickup',
      'out_for_delivery',
      'completed',
      'rejected',
      'cancelled',
    ]);
    expect(FulfillmentMethod.values.map((e) => e.wireValue), [
      'delivery',
      'pickup',
    ]);
  });

  test('an order is read as the API sends it', () {
    final order = Order.fromJson({
      'id': 'o1',
      'order_number': 1001,
      'profile_id': 'p1',
      'customer_name': null,
      'customer_phone': null,
      'fulfillment': 'delivery',
      'status': 'out_for_delivery',
      'subtotal': 20000,
      'delivery_fee': 5000,
      'total': 25000,
      'created_at': '2026-12-27T10:00:00+00:00',
      'order_items': [
        {
          'id': 'i1',
          'product_id': 'x',
          'name_ar': 'فلتر',
          'name_en': null,
          'unit_price': 10000,
          'quantity': 2,
          'line_total': 20000,
        },
      ],
      'order_delivery_details': {
        'latitude': 33.3,
        'longitude': 44,
        'governorates': {'id': 'g', 'name_ar': 'بغداد', 'name_en': 'Baghdad'},
      },
      'order_status_history': [
        {
          'status': 'pending_confirmation',
          'created_at': '2026-12-27T10:00:00+00:00',
        },
      ],
    });

    expect(order.status, OrderStatus.outForDelivery);
    expect(order.items.single.lineTotal, 20000);
    expect(order.delivery!.longitude, 44.0);
    expect(order.delivery!.governorate!.nameEn, 'Baghdad');
    expect(order.createdAt.isUtc, isTrue);
  });

  test('loyalty counts down and offers only unused rewards', () {
    final status = LoyaltyStatus(
      punches: 7,
      target: 9,
      rewards: [
        for (final s in RewardStatus.values)
          LoyaltyReward(id: s.name, status: s, earnedAt: DateTime(2026)),
      ],
    );
    expect(status.remaining, 2);
    expect(status.availableRewards, 1);
    // The administrator may lower the target below what is collected.
    expect(status.copyWith(target: 5).remaining, 0);
  });
}
