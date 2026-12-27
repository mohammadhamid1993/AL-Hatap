import 'package:json_annotation/json_annotation.dart';

/// How a whole cart is handed over; a cart never mixes the two.
@JsonEnum(valueField: 'wireValue')
enum FulfillmentMethod {
  delivery('delivery'),
  pickup('pickup');

  const FulfillmentMethod(this.wireValue);

  final String wireValue;
}
