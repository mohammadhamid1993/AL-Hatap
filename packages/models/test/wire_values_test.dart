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

  test('fromWire reverses wireValue and rejects unknown values', () {
    for (final status in BookingStatus.values) {
      expect(BookingStatus.fromWire(status.wireValue), status);
    }
    for (final status in OrderStatus.values) {
      expect(OrderStatus.fromWire(status.wireValue), status);
    }
    for (final method in FulfillmentMethod.values) {
      expect(FulfillmentMethod.fromWire(method.wireValue), method);
    }
    expect(() => OrderStatus.fromWire('shipped'), throwsStateError);
  });
}
