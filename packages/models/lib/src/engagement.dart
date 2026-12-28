import 'package:freezed_annotation/freezed_annotation.dart';

import 'people.dart';

part 'engagement.freezed.dart';
part 'engagement.g.dart';

/// When a car's engine oil is due again. Made by the server from the last
/// recorded change. Days are calendar days in Baghdad.
@freezed
abstract class OilReminder with _$OilReminder {
  const factory OilReminder({
    required String id,
    String? vehicleId,
    required DateTime changedOn,
    required DateTime dueOn,
    required bool isEnabled,

    /// Null when the change was recorded without a car.
    @JsonKey(name: 'vehicles') Vehicle? vehicle,
  }) = _OilReminder;

  const OilReminder._();

  factory OilReminder.fromJson(Map<String, dynamic> json) =>
      _$OilReminderFromJson(json);

  /// Below zero once it is late.
  int daysLeft(DateTime today) => _days(today, dueOn);

  /// How much of the time between two changes has passed, from 0 to 1.
  double progress(DateTime today) =>
      (_days(changedOn, today) / _days(changedOn, dueOn)).clamp(0, 1);

  static int _days(DateTime from, DateTime to) => DateTime.utc(
    to.year,
    to.month,
    to.day,
  ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;
}

/// What a customer thought of a finished booking or order.
@freezed
abstract class Review with _$Review {
  const factory Review({
    required String id,
    String? bookingId,
    String? orderId,
    required int rating,
    String? comment,
    required DateTime createdAt,

    /// Loaded for the panel only.
    @JsonKey(name: 'profiles') Profile? customer,
  }) = _Review;

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
}

/// A discount code for store orders: [percent] off, or [amount] off.
@freezed
abstract class Coupon with _$Coupon {
  const factory Coupon({
    required String id,
    required String code,
    int? percent,
    int? amount,

    /// The most a percentage takes off.
    int? maxDiscount,
    @Default(0) int minSubtotal,
    required DateTime startsAt,
    DateTime? endsAt,

    /// Null means without a limit.
    int? maxUses,
    @Default(1) int maxUsesPerCustomer,
    @Default(true) bool isActive,

    /// Orders that use it now. Read only.
    @JsonKey(includeToJson: false) @Default(0) int uses,
  }) = _Coupon;

  factory Coupon.fromJson(Map<String, dynamic> json) => _$CouponFromJson(json);
}
