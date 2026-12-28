import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'wireValue')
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

  bool get isFinal =>
      this == completed || this == rejected || this == cancelled;
}
