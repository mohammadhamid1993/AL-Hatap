import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'wireValue')
enum BookingStatus {
  pending('pending'),
  confirmed('confirmed'),
  inProgress('in_progress'),
  completed('completed'),
  cancelled('cancelled');

  const BookingStatus(this.wireValue);

  final String wireValue;

  bool get isFinal => this == completed || this == cancelled;
}
