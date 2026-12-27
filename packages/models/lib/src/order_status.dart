enum OrderStatus {
  pendingConfirmation('pending_confirmation'),
  preparing('preparing'),
  readyForPickup('ready_for_pickup'),
  outForDelivery('out_for_delivery'),
  completed('completed'),
  rejected('rejected'),
  cancelled('cancelled');

  const OrderStatus(this.wireValue);

  final String wireValue;

  static OrderStatus fromWire(String value) =>
      values.firstWhere((e) => e.wireValue == value);
}
