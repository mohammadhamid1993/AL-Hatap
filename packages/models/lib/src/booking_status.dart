enum BookingStatus {
  pending('pending'),
  confirmed('confirmed'),
  inProgress('in_progress'),
  completed('completed'),
  cancelled('cancelled');

  const BookingStatus(this.wireValue);

  final String wireValue;

  static BookingStatus fromWire(String value) =>
      values.firstWhere((e) => e.wireValue == value);
}
