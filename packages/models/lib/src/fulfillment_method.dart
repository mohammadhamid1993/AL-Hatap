/// How a whole cart is handed over; a cart never mixes the two.
enum FulfillmentMethod {
  delivery('delivery'),
  pickup('pickup');

  const FulfillmentMethod(this.wireValue);

  final String wireValue;

  static FulfillmentMethod fromWire(String value) =>
      values.firstWhere((e) => e.wireValue == value);
}
